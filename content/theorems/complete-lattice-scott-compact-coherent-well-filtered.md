---
name: Scott spaces of complete lattices are compact, coherent and well-filtered
kind: general
status: lean
lean: TopologyByExample.ScottCompleteLattice.compact_coherent_wellFiltered
concerns:
  properties: [scott, compact, coherent, well-filtered]
references:
  - {source: miao-xi-li-zhao-2023-countable-lattice, locator: "Proof of Theorem 3.5 in the preprint", note: "Uses the well-filteredness and coherence of complete lattices."}
---
## Statement

Every complete lattice with its [Scott topology](../properties/scott.md)
is [compact](../properties/compact.md), [coherent](../properties/coherent.md)
and [well-filtered](../properties/well-filtered.md).

## Proof

Write $X$ for the lattice. Every open neighbourhood of the least element
is the whole space, proving compactness. The specialisation order is the
given order, since the closure of each singleton $\{x\}$ is $\downarrow x$.
In particular, saturated sets are upper sets.

**An open set of joins.** For a compact set $K$ and a Scott-open set $U$,
put
$$
V(K,U)=\{x\in X:\ x\vee y\in U\text{ for every }y\in K\}.
$$
This upper set is Scott open. Indeed, for fixed $y$ the map $x\mapsto x\vee y$
is monotone and preserves nonempty directed suprema. If a nonempty directed
set $D$ has supremum in $V(K,U)$, the open sets
$$
\{y\in X:d\vee y\in U\},\qquad d\in D,
$$
cover $K$. They are directed by inclusion, so one covers $K$. The corresponding
$d$ belongs to $V(K,U)$.

**Coherence.** Let $K,L$ be compact upper sets and cover $K\cap L$ by
open sets. Let $\mathcal U$ consist of the finite unions of members of
the cover, including the empty union. For each $x\in K$ and $y\in L$ we
have $x\vee y\in K\cap L$. Thus for fixed $x$ the sets
$\{y:x\vee y\in U\}$ for $U\in\mathcal U$ form a directed open cover
of $L$. Some member covers $L$, so $x$ lies in the corresponding $V(L,U)$.
These latter sets form a directed open cover of $K$. Hence
$K\subseteq V(L,U)$ for a single $U\in\mathcal U$. Taking $x=y$ gives
$K\cap L\subseteq U$.

**Well-filteredness.** Let $\mathcal K$ be a nonempty filtered family of
compact upper sets. Suppose each of them meets a closed set $F$. Choose
a minimal closed subset $C\subseteq F$ meeting every member. This is
possible by Zorn's lemma, since the intersection of any nonempty chain
of such closed sets still meets each $K\in\mathcal K$ by compactness of $K$.

For $K\in\mathcal K$, the closed set
$$
X\setminus V(K,X\setminus C)
=\{z:\text{some }y\in K\text{ satisfies }z\vee y\in C\}
$$
is contained in $C$ because $C$ is lower. It meets every $L\in\mathcal K$,
since filteredness gives a point in $C\cap K\cap L$ and we can take
$z=y$ equal to that point. Minimality forces this closed set to equal $C$.

Choose a maximal element $x$ of $C$, again by Zorn's lemma since $C$ is
nonempty and closed under nonempty directed suprema. For each $K$ there
is $y\in K$ with $x\vee y\in C$. Maximality gives $y\leq x$, so $x\in K$.
Thus $\bigcap\mathcal K$ meets $F$, as required. In fact $\downarrow x$
also meets every member of $\mathcal K$, so minimality gives $C=\downarrow x$.
$\blacksquare$
