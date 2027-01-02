---
name: 'Changing the two outer row ideals independently'
kind: general
concerns:
  properties: [countable, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.adjust
---
## Statement

Suppose some point [displays $(B,H,T)$](alpha-triple-tests.md).
Let $C\subseteq B$ have the form
[$\mathcal B(F)$](alpha-row-restrictions.md) for some family of
functions $F$, and let $J$ be an [ideal](transversal-single-ideal.md)
containing $T$.

There is a countable Hausdorff [almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space whose
nonisolated point displays $(C,H,J)$.

## Proof

The [bounded restriction construction](alpha-row-restrictions.md)
displays $(C,C,C)$. [Interleave](alpha-triple-interleave.md) this
triple with the given one. Since $C\subseteq B\subseteq H\subseteq T$,
the intersection in the first coordinate gives $C$ and the two
joins leave $H$ and $T$ unchanged. Take a
[choice presentation](alpha-row-choices.md) of $(C,H,T)$,
[enlarge its hit ideal](alpha-row-enlargement.md) to $J$ and
realise the resulting presentation. $\blacksquare$

## Two ideals given by bounds

For any nested ideals $B\subseteq H\subseteq T$ the display exists
if $B$ and $H$ both have the form $\mathcal B(F)$, possibly for
different families $F$. Start with $(H,H,H)$ and change its outer
ideals to $B$ and $T$. In particular, the first two ideals can be
any nested [Fréchet ideals](transversal-single-ideal.md), since
every orthogonal [has the required form](alpha-row-restrictions.md).
$\blacksquare$
