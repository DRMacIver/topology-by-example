---
name: 'Forcing the row bounds principle from lists closed under countable sections'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.System.principle
---
## Statement

Let $M$ be a countable transitive model of ZFC and $\kappa=\omega_2^M$.
In $M$ take $b:\omega\to\kappa$ with $b(j)=j$ and
$e:\kappa\times\omega\to\kappa$. Suppose they satisfy the
[list conditions](alpha-scheduled-bounds.md) in $M$. Thus
$e_s(k)=e(s,k)<s$ whenever $\omega\le s<\kappa$, and for each
$u:\omega\to\kappa$ in $M$ we have $u[\omega]\subseteq e_s[\omega]$
for arbitrarily large $s<\kappa$. Suppose also that $e$ has the
[closure property](alpha-bounds-closure.md) in $M$.

If $G$ is [generic](../glossary/forcing.md) over $M$ for the
[comparison forcing](alpha-bounds-forcing.md) $P(e)$, then $M[G]$
satisfies the [row bounds principle](alpha-scheduled-bounds.md).

## Proof

The comparison forcing has the
[countable chain condition](alpha-bounds-ccc.md), so it preserves
cardinals. In particular $\omega_2^{M[G]}=\kappa$. The old maps
$b,e$ are still maps on the required domains, $b$ is injective
and all the inequalities $e_s(k)<s$ outside its range persist.
The [coverage of sequence ranges](alpha-bounds-covers.md)
persists even for new sequences.

The closure property in $M$ gives
[upper bounds for all functions in $M[G]$](alpha-bounds-delays.md)
using the same $b,e$. Thus both list conditions and the bound
condition hold together in the extension. $\blacksquare$
