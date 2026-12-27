---
name: 'Adjoining a match of countable dense sets'
order: 19
status: lean
lean: TopologyByExample.VerticalBernstein.adjoin_matches
---
## Statement

In the [group extension result](adjoining.md), if $P$ contains two
countable dense subsets $D,E$ of $V$ then one may adjoin a motion
sending $D$ onto $E$.

## Proof

Use unrestricted motions, an empty initial table and legal pairs
in $D\times E$. Require that each $x\in D$ is sent into $E$ and
each $y\in E$ is sent back into $D$. A recorded pair already
enforces the corresponding requirements. At a fresh input or
output use [interpolation](interpolation.md) to reach a nearby
point of the other dense set. Finitely many used points can be
avoided since $V$ has no isolated points. Record the pair.
Apply the extension result to these countably many requirements. $\blacksquare$
