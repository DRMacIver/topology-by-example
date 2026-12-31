---
name: Countable paracompactness from closed specialisations under PFA
kind: general
concerns:
  properties: [collectionwise-hausdorff, separable, k1-space, k-lindelof, countable-fan-tightness, countably-paracompact]
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.countablyParacompact
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Let $X$ be a [separable](../properties/separable.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$k_1$-space](../properties/k1-space.md) that is
[$k$-Lindelöf](../properties/k-lindelof.md) and has
[countable fan tightness](../properties/countable-fan-tightness.md).
Suppose each point specialises to a closed point and every closed
countably compact subset is compact.
Then $X$ is [countably paracompact](../properties/countably-paracompact.md).

## Proof

For any closed discrete set $E$, every point $z$ has an open
neighbourhood whose closure meets $E$ in at most one point. Indeed,
adjoin a closed specialisation of $z$ to $E$. The resulting set is
closed discrete. In a disjoint open expansion the neighbourhood of
this specialisation contains $z$ and its closure misses every other
member of $E$. By a finite subcover, each compact set therefore has
an open neighbourhood whose closure meets $E$ only finitely.

Consequently every compact set $K$ has compact closure. Otherwise
its closure would admit a countable cover by ambient open sets with
no finite subcover. Outside each initial segment choose a point of
$\overline K$ and then a closed specialisation, still in $\overline K$
and still uncovered. These closed points form an infinite closed
discrete set, since every point has a neighbourhood missing all late
terms. This contradicts the preceding paragraph.

Let $F_n$ be decreasing closed sets with empty intersection. We claim
each $p$ has an open neighbourhood whose closure misses some $F_n$.
Suppose this fails and fix a countable dense set $D$. Every open
neighbourhood of $p$ meets every open set containing some $F_n$,
and their intersection meets $D$. These sets together with $D$
therefore extend to an [ultrafilter](../glossary/filter-and-ultrafilter.md)
$q$. For each $A\in q$ its closure meets every $F_n$, since otherwise
$X\setminus\overline A$ would belong to $q$.

Let $T$ be the intersection of all open neighbourhoods of $p$.
It is compact, since a single open set covering $p$ covers $T$.
So $\overline T$ is compact and misses some $F_n$. It follows that
$B=D\setminus T$ belongs to $q$. Take $A\cap B$ as the sample for
each $A\in q$ in the [two ultrafilter tests](bisequential-compact-tests.md).

For a nonempty countable family enumerate its sets as $A_i$, allowing
repetitions, and write $S_n=B\cap\bigcap_{i\le n}A_i$.

* **Compact sets.** Each $S_n$ belongs to $q$, so
  $p\in\overline{S_n}$. Choose finite $D_n\subseteq S_n$ with
  $p\in\overline{\bigcup_n D_n}$. If each compact set missed some
  $S_n$, then $\bigcup_n D_n$ would meet each compact set finitely
  and hence be locally finite, by the first step of the
  [relative compactness argument](compact-finite-p-ideal-dichotomy.md) in $k_1$-spaces.
  But any finite subset of $B$ can be avoided by a neighbourhood
  of $p$. Thus a compact set meets every $S_n$, hence every sample.
* **Open sets.** Choose a closed point $y_n$ in
  $\overline{S_n}\cap F_n$ by taking a closed specialisation.
  These points form a closed discrete set, with each value occurring
  only finitely often, since every point has a neighbourhood missing
  all late terms. Thus each compact set has an open neighbourhood
  whose closure misses all late $y_n$. Take countably many such
  neighbourhoods still covering every compact set by a single member.
  Each of them misses a point of every $S_i$, since it misses a
  point of $S_n$ for all sufficiently large $n$.

These tests are incompatible under PFA, proving the claim.

As $X$ is Lindelöf, take a countable cover by such open neighbourhoods
$U_i$ with $\overline{U_i}\cap F_{m(i)}=\varnothing$. The decreasing
open sets
$$
V_n=X\setminus\bigcup_{\substack{i\le n\\m(i)\le n}}\overline{U_i}
$$
contain $F_n$ and their closures have empty intersection. In particular,
given an open cover $G_0,G_1,\ldots$, apply this construction to
$F_n=X\setminus\bigcup_{i\le n}G_i$. Then $G_0$ together with
$G_{n+1}\cap V_n$ for $n\ge0$ is a locally finite open refinement
covering $X$, as seen by taking the first $G_i$ containing each
point. $\blacksquare$
