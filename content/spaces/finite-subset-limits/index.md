---
name: Coded limits of finite subsets
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.FiniteSubsetOrder.CodedLimits.nonempty}
lean:
  type: TopologyByExample.FiniteSubsetOrder.CodedLimits
  module: TopologyByExample.Spaces.FiniteSubsetOrder.Examples
forms:
  subject: the space of coded limits of finite subsets
---
## Definition

Let $I$, the group $G$, the sets $D_{ab}\subseteq G$ and the ordered set
$G\times\{0,1,2,3\}$ be as in the
[countably generated finite-subset order](../finite-subset-order/index.md). So $G$ consists of
the finite sets of left elements $i^-$ and right elements $i^+$ for $i\in I$, and $+$ is
symmetric difference. The set $I$ has cardinality $\kappa=2^{2^{\mathfrak c}}$, and
$|G|=\kappa=\kappa^{\aleph_0}$. Choose countable sets $A_i\subseteq G$ for $i\in I$ so that each
countable subset of $G$, including $\varnothing$, equals $A_i$ for uncountably many $i$. This is
possible since there are $\kappa$ countable subsets of $G$ and $\kappa\cdot\kappa=\kappa$. Define
the set of *labels*
$$
S=\{x\in G:\text{there is }i^-\in x\text{ with }x\setminus\{i^-\}\in A_i\}.
$$
Fix also a countably infinite set $J\subseteq I$.

The space $X$ consists of the ordered set $G\times\{0,1,2,3\}$ and a further point $\hat x$ for
each $x\in G$. A set $U\subseteq X$ is open if the following three conditions hold.

1. If $p\in U$ and $p\le q$ in the ordered set, then $q\in U$.
2. If $(x,0)\in U$, there is a countable $N\subseteq I$ with $N\cap J$ finite such that
   $(y,0)\in U$ for every $y$ with the same left elements as $x$ and the same right elements
   $n^+$ with $n\in N$.
3. If $(g,2)\in U$, then $\widehat{g+s}\in U$ for all but finitely many $s\in S$.

These sets form a topology. For an intersection take the union of the two sets $N$ and of the
two finite exceptional sets, and for a union use the data of one member containing the point.

## Description

Every subset of $\{\hat x:x\in G\}$ is open. Each $\{\hat x\}$ is also closed, as its complement
satisfies the three conditions. The points of level $3$ are isolated as well.

*The order is recovered from the topology.* We show that the set of points of the ordered set
below or equal to a given $p=(z,b)$ is closed. Conditions 1 and 3 hold for its complement. For
condition 2, let $(x,0)\not\le p$. This says that $x+z\notin D_{0b}$, where
$D_{00}=\{\varnothing\}$. Let $N$ consist of the $n$ with $n^+\in x+z$. If $y$ agrees with $x$
as in condition 2, then $x+z\subseteq y+z$. The set $D_{0b}$ contains all subsets of its
members, so $y+z\notin D_{0b}$. Together with condition 1, this shows that $q$ lies in the
closure of $p$ if and only if $q\le p$, for points $p,q$ of the ordered set.

The [homeomorphisms](torsion-homeomorphism-group.md) are translations by elements of $G$ up to
finitely many of the points $\hat x$. The space is not [radial](radial.md),
[locally connected](locally-connected.md), [meta-Lindelöf](meta-lindelof.md) or
[weakly Lindelöf](weakly-lindelof.md). The points $\hat x$ accumulate at the ordered set in the
following strong sense.

*Every infinite set $E\subseteq G$ and open set $U$ containing the ordered set satisfy
$\hat e\in U$ for some $e\in E$.* Take a countably infinite $M\subseteq E$ and an $i$ with
$A_i=M$ such that $i^-$ belongs to no member of $M$. Then $\{i^-\}+e\in S$ for each $e\in M$.
Condition 3 for $g=\{i^-\}$ gives $\hat e\in U$ for all but finitely many $e\in M$.

*Columns.* For $x\in G$, let $K_x$ consist of all points $\hat y$ and all points $q$ of the
ordered set such that $(y,0)\le q$ for some $y$ with the same left elements as $x$. This set is
open, with $N=\varnothing$ in condition 2. It contains $(x,a)$ for every $a$, and it contains
$(y,0)$ only if $y$ and $x$ have the same left elements.
