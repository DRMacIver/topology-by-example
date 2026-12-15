---
name: A space that is Dieudonné complete and pseudocompact is compact
kind: implication
hypotheses:
- dieudonne-complete
- pseudocompact
conclusion: compact
status: lean
lean: TopologyByExample.ForbiddenTriples.f9_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f9_1 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is Dieudonné complete](../properties/dieudonne-complete.md) and [is pseudocompact](../properties/pseudocompact.md), then $X$ [is compact](../properties/compact.md).

## Proof

Fix a complete uniformity inducing the topology of $X$. For an entourage
$E$ write $E[x]=\{y : (x,y)\in E\}$.

*Finite covers by uniform neighbourhoods.* We show that for every $E$
finitely many sets $E[x]$ cover $X$. Otherwise choose $x_n$ recursively
outside $\bigcup_{i<n} E[x_i]$. Choose a symmetric entourage $U$ with
$U\circ U\circ U\circ U\subseteq E$, by applying the uniformity axiom
for composition twice and intersecting with the inverse relation.
Each $U[x]$ is a neighbourhood of $x$ and meets at most one of the sets
$U[x_n]$. Indeed, if it met $U[x_i]$ and $U[x_j]$ with $i<j$, the two
intersection points and $x$ would give a chain of four $U$-related
steps from $x_i$ to $x_j$, contrary to $x_j\notin E[x_i]$.

The interiors of the sets $U[x_n]$ therefore form an infinite locally
finite family of nonempty open sets. Yet $X$ is
[completely regular by Dieudonné completeness](dieudonne-complete-implies-completely-regular.md)
and pseudocompact, so
[every such family is finite](pseudocompact-locally-finite-open.md).

*Compactness.* If an open cover had no finite subcover, the complements
of its members would generate a proper filter. Extend it to a maximal
proper filter $\mathcal F$ by Zorn's lemma, since the union of a nonempty
chain of proper filters is a proper filter. Every finite cover of $X$
has a member in $\mathcal F$. Indeed, each set outside $\mathcal F$ is
disjoint from some member of $\mathcal F$ by maximality, so finitely
many such sets miss a nonempty intersection of filter members.

For each entourage $E$ choose a symmetric entourage $V$ with
$V\circ V\subseteq E$. A finite cover by sets $V[x]$ gives one such
set in $\mathcal F$, and $V[x]\times V[x]\subseteq E$. Thus
$\mathcal F$ is Cauchy and converges by completeness. A member of the
original open cover containing a limit belongs to $\mathcal F$ along
with its complement, a contradiction. $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is not compact and is Dieudonné complete.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not compact and is pseudocompact.
* [The circle](../spaces/circle/index.md) is Dieudonné complete and is pseudocompact.
