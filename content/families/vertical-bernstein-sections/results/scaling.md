---
name: 'A single multiplier'
order: 26
status: lean
lean: TopologyByExample.VerticalBernstein.Complete.scaled
when: [controlled]
---
## Statement

For a [complete triple](construction.md) with $X=P$, each
self-homeomorphism $h$ of $Y$ satisfies $z(h(x))=cz(x)$ for every
$x\in Y$ and some fixed $c\in\mathbb C\setminus\{0\}$.

## Proof

The [motion](rigidity.md) inducing $h$ maps $X$ and $Y$ onto
themselves, so it preserves $X\cap B$. This set is
[dense in $B$](fibres.md). By continuity the motion maps $B$
into $B$, so its first coordinate cannot vary there. Admissibility
forces it to be vertical. $\blacksquare$
