---
name: 'Additive Bernstein groups with analytic matches'
order: 36
axioms: [ch]
status: lean
lean: TopologyByExample.BernsteinGroup.extends_group
---
## Statement

Assume [CH](../../../axioms/ch.md). Every countable subset $B$ of
$\mathbb R$ lies in a Bernstein additive subgroup $X$ of $\mathbb R$
with the following property. For any two countable subsets $D,E$
of $X$ dense in the real line, there is a real analytic homeomorphism
of the line with real analytic inverse carrying $X$ onto itself and
$D$ onto $E$.

## Proof

List all uncountable closed subsets of the line and all pairs
of countable dense subsets, each in a list of length $\omega_1$,
allowing repetitions. Such lists exist because closed sets are
determined by countable families of basic open sets, countable
sequences of reals have cardinality $\mathfrak c$, and CH holds.

*The construction.* Start with the rational span of $B$ as subgroup
$H$, an empty forbidden set $Y$ and an empty family $G$ of real analytic
functions. At each countable stage these three objects are countable,
$H$ misses $Y$, and every member of $G$ takes $H$ into $H$.

For the current closed set $F$, [adjoin a point](adjoining.md) of $F$
to $H$. The enlarged $H$ is still countable, so choose a point of $F$
outside it and add that point to $Y$.
For the current pair $(D,E)$, if any point of $D\cup E$ lies outside
$H$, put such a point into $Y$. Otherwise use the
[matching construction](analytic-match.md) and enlarge $H$ as there.
Add the resulting homeomorphism and its inverse to $G$.

*Unions.* Take unions at limits. Every finite request for closure
under subtraction or application of an earlier map occurs together
at one stage. The invariants therefore persist, and at countable
limit stages the three unions are still countable.
The final subgroup $X$ meets each listed closed set and omits at least
one of its points. For every pair contained in $X$ the exclusion case
was impossible, so a match and its inverse both preserve $X$. $\blacksquare$
