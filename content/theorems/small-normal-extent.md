---
name: Closed discrete sets in small separable normal spaces and Q-sets
kind: general
status: lean
lean: TopologyByExample.smallNormalExtent_iff
concerns:
  properties: [separable, first-countable, locally-compact, normal, t2, countable-extent]
---
## Statement

Every [separable](../properties/separable.md) [first countable](../properties/first-countable.md) [locally compact](../properties/locally-compact.md) [normal](../properties/normal.md) [Hausdorff](../properties/t2.md) space of size at most $\aleph_1$ has [countable extent](../properties/countable-extent.md) if and only if Cantor space $2^\omega$ has no uncountable $Q$-set.

A $Q$-set is a subset $Q$ of $2^\omega$ every subset of which is a countable union of sets closed in $Q$.

## Proof

*From a closed discrete set to a $Q$-set.* Let $D$ be an uncountable closed discrete set in a separable first countable normal Hausdorff space $X$. The space is [Fréchet–Urysohn](first-countable-implies-frechet-urysohn.md), so there is a set $Q\subseteq 2^\omega$ of cardinality $|D|$ [every subset of which is a $G_\delta$ in $Q$](closed-discrete-q.md). Taking complements in $Q$, every subset is also a countable union of sets closed in $Q$.

*From a $Q$-set to a closed discrete set.* An uncountable $Q$-set contains a $Q$-set $Q$ of size $\aleph_1$, since the property passes to subsets. Use the [Cantor-tree Mrówka construction](../spaces/mrowka-qset/index.md) with this $Q$. Its nodes $2^{<\omega}$ are isolated and its tips are the elements of $Q$. A basic neighbourhood of $q\in Q$ consists of $q$ and the prefixes $q\upharpoonright n$ for all $n$ beyond a fixed cutoff. The nodes are countable and dense. The tips form an uncountable closed discrete set. These basic neighbourhoods are compact convergent sequences with their limits. Distinct branches share only finitely many nodes. Thus the space is first countable, locally compact and Hausdorff.

In fact the space is [completely normal](../properties/completely-normal.md). Suppose $A,B$ are subsets each missing the closure of the other. Write $A\cap Q=\bigcup_n(F_n\cap Q)$ with each $F_n$ closed in Cantor space. For each tip in $A$ choose a basic neighbourhood disjoint from $B$. Let $U_n$ be the union of the chosen neighbourhoods for tips in $F_n\cap Q$. Its closure misses $B$. Indeed it misses the isolated nodes of $B$, and each tip in $B$ has a prefix whose cylinder misses $F_n$, so a whole tail of its branch misses $U_n$. Adding the open set of isolated nodes in $A$ gives a countable open cover of $A$ by sets whose closures miss $B$.

Exchanging the roles of $A$ and $B$ gives such a cover of $B$. Enumerate the two covers as $(U_n)$ and $(V_n)$. The unions of $U_n\setminus\bigcup_{i\le n}\overline{V_i}$ and of $V_n\setminus\bigcup_{i\le n}\overline{U_i}$ are disjoint open neighbourhoods of $A$ and $B$. In particular the space is normal, completing the construction. $\blacksquare$
