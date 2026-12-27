---
property: almost-hereditarily-lindelof
value: true
status: lean
lean: TopologyByExample.ThinDeletion.almost_hereditary
when: [hereditarily-lindelof]
---
Replace each refined open set $U$ by the ordinary open set
$\operatorname{int}\overline{\operatorname{int} U}$. This contains
$U$ by the [characterization of the refined opens](../results/alpha-class.md)
and lies in its refined closure by the
[closure formula](../results/alpha-class.md). Countably many
of these ordinary open sets cover their union. The corresponding
refined closures cover the original union. $\blacksquare$
