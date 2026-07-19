with card as (
select *
from PC_FIVETRAN_DB.GOOGLE_SHEETS.STS_2_FACT_CARD
)

, character as (
select * 
from 
    PC_FIVETRAN_DB.GOOGLE_SHEETS.STS_2_CHARACTER
)

, card_stat as (
select *
from 
    PC_FIVETRAN_DB.GOOGLE_SHEETS.STS_2_DIM_CARD_STAT
)

, card_type as (
select *
from 
    PC_FIVETRAN_DB.GOOGLE_SHEETS.STS_2_DIM_CARD_TYPE
)

, card_effect as (
select *
from 
    PC_FIVETRAN_DB.GOOGLE_SHEETS.STS_2_DIM_CARD_EFFECT
)


, final as (

-- key

card.id as card_id,

-- descriptive values
card.name as card_name,
character.character as character_name,
card_type.card_type,
card_stat.damage,
card_stat.block,
card_stat.draw,
card_stat.energy_gain,
card_effect.target_type,
card_effect.exhaust,
card_effect.retain,
card_effect.ethereal,
card_effect.applies_poison,
card_effect.applies_vulnerable,
card_effect.applies_weak

from
    card c
left join character ch
    on ch.id = c.character_id
left join card_type ct 
    on ct.card_id = c.card_id
left join card_stat cs
    on cs.card_id = c.card_id
left join card_effect ce
    on ce.card_id = c.card_id


-- data warehouse values (for slow changing dimensions)

--dw_created_at,
--dw_updated_at


select * from final