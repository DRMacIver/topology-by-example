---
name: Quasi-sobriety from maximal points in well-filtered spaces
kind: implication
hypotheses: [no-infinite-discrete-subspace, well-filtered]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.quasiSober_of_wellFiltered
---
## Statement

Every [well-filtered](../properties/well-filtered.md) space with
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [quasi-sober](../properties/quasi-sober.md).

## Proof

Let $F$ be a nonempty irreducible closed set in $X$. If each member
of a filtered family of compact saturated sets meets $F$, their
intersection meets $F$ by [well-filteredness](../properties/well-filtered.md)
applied to $X\setminus F$.

Let $M$ consist of the maximal points of $F$ in the
[specialisation preorder](../glossary/specialisation-preorder.md).
Thus $x\in F$ lies in $M$ if $x\leq_\tau y$ with $y\in F$ implies
$y\leq_\tau x$. Every $x\in F$ lies below a point of $M$. Indeed, for
a nonempty chain in $F$ above $x$, the principal upper sets of its
members are filtered and saturated. Each is compact, since any open
set containing its generating point covers it. Their intersection
therefore meets $F$, giving an upper bound in $F$. Zorn's lemma for
preorders gives the required maximal point. In particular, every open
set meeting $F$ meets $M$, since open sets are upward closed.

The specialisation preorder on $M$ is the restriction of that on $X$
and is symmetric by maximality. Thus $M$ is [R₀](../properties/r0.md).
[Every discrete subspace of $M$ is finite](no-infinite-discrete-subspace-hereditary.md),
so $M$ is
[Noetherian](no-infinite-discrete-subspace-r0-imply-noetherian.md).
In particular [every subset of $M$ is compact](../properties/noetherian.md).

For each open set $U$ meeting $F$, let $K_U$ be the saturation of
$U\cap M$. Then $U\cap M\subseteq K_U\subseteq U$, so $K_U$ meets
$F$. Given an open cover of $K_U$, finitely many members cover
$U\cap M$. Their union is open and hence covers $K_U$, proving its
compactness.

If $U$ and $V$ both meet $F$, so does $U\cap V$. Otherwise $F$ would
be the union of its proper closed subsets $F\setminus U$ and
$F\setminus V$. The family of the $K_U$ contains $K_X$ and is filtered,
since $K_{U\cap V}\subseteq K_U\cap K_V$.

There is therefore a point $p\in F$ common to all the $K_U$.
Every open set meeting $F$ contains $p$, so $F\subseteq\overline{\{p\}}$.
The reverse inclusion follows since $F$ is closed. $\blacksquare$
