---
name: Concentration of Luzin sets
order: 10
when: [dense-retained]
status: lean
lean: TopologyByExample.MichaelModification.concentrated_of_luzin
---
## Statement

If $D$ is dense in $X$ and $L$ is a [Luzin set](luzin.md) in $X$,
then $L$ is concentrated on $D$.

## Proof

Every open neighbourhood of $D$ in $X$ is dense. Its complement
is closed with empty interior and hence meagre. It meets $L$ in
only countably many points. $\blacksquare$
