---
name: 'Connected open neighbourhoods'
order: 5
status: lean
lean: TopologyByExample.VerticalBernstein.section_local
---
## Statement

The section $Y_S$ is locally connected if and only if $S$ is locally connected.

## Proof

*From the base to the section.* Around $(a,v)$ take products of a
connected open neighbourhood of $a$ in $S$ with a ball about $v$ in
$\mathbb C^2$. The intersections with the section form an open
neighbourhood base. They are [connected](connectedness.md) since the
[fibre traces](balls.md) are connected and [nonempty](fibres.md).

*From the section to the base.* Project the connected open neighbourhoods
at any point over $a$. By [openness and continuity](projection.md) their
images form a base of connected open neighbourhoods at $a$. $\blacksquare$
