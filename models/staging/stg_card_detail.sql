with card as (

    select
        CARD_ID,
        CARD_NAME,
        CHARACTER_ID

    from {{ source('fivetran_google_sheets', 'STS_2_FACT_CARD') }}

),

character as (

    select
        CHARACTER_ID,
        CHARACTER as CHARACTER_NAME

    from {{ source('fivetran_google_sheets', 'STS_2_DIM_CHARACTER') }}

),

card_type as (

    select
        CARD_ID,
        TYPE as CARD_TYPE

    from {{ source('fivetran_google_sheets', 'STS_2_DIM_CARD_TYPE') }}

),

card_stat as (

    select
        CARD_ID,
        DAMAGE,
        BLOCK,
        DRAW,
        ENERGY_GAIN

    from {{ source('fivetran_google_sheets', 'STS_2_DIM_CARD_STAT') }}

),

card_effect as (

    select
        CARD_ID,
        TARGET_TYPE,
        EXHAUST,
        RETAIN,
        ETHEREAL,
        APPLIES_POISON,
        APPLIES_VULNERABLE,
        APPLIES_WEAK

    from {{ source('fivetran_google_sheets', 'STS_2_DIM_CARD_EFFECT') }}

),

final as (

    select
        -- key
        c.CARD_ID as card_id,

        -- descriptive values
        c.CARD_NAME as card_name,
        ch.CHARACTER_NAME as character_name,
        ct.CARD_TYPE as card_type,

        -- card stats
        cs.DAMAGE as damage,
        cs.BLOCK as block,
        cs.DRAW as draw,
        cs.ENERGY_GAIN as energy_gain,

        -- card effects
        ce.TARGET_TYPE as target_type,
        ce.EXHAUST as exhaust,
        ce.RETAIN as retain,
        ce.ETHEREAL as ethereal,
        ce.APPLIES_POISON as applies_poison,
        ce.APPLIES_VULNERABLE as applies_vulnerable,
        ce.APPLIES_WEAK as applies_weak

    from card as c

    left join character as ch
        on ch.CHARACTER_ID = c.CHARACTER_ID

    left join card_type as ct
        on ct.CARD_ID = c.CARD_ID

    left join card_stat as cs
        on cs.CARD_ID = c.CARD_ID

    left join card_effect as ce
        on ce.CARD_ID = c.CARD_ID

)

select *
from final