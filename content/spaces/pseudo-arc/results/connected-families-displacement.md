---
name: A displacement bound forces coverage of large subcontinua
status: lean
lean: TopologyByExample.PseudoArcConstruction.covers_of_displacement
---
## Statement

Let $T$ be connected and let $H:T\times P\to P$ be continuous,
where $P$ is the pseudo-arc. Write $H_c(x)=H(c,x)$ and suppose
$H_a$ is the identity for some $a\in T$. If
$d(x,H_c(x))\le r$ for every $c\in T$ and every $x$ in a
subcontinuum $B$ of diameter greater than $r$, then
$B\subseteq H_c(B)$ for all $c\in T$.

## Proof

The union of the graphs restricted to $B$ lies in the closed set
of pairs at distance at most $r$. Its closure therefore misses a
pair in $B\times B$. Apply the [graph criterion](connected-families-graphs.md).
$\blacksquare$
