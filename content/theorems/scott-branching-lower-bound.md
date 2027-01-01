---
name: A common lower bound preserving countably many choices of successors
kind: general
concerns:
  properties: [locally-compact, scott]
status: lean
lean: TopologyByExample.ScottBranching.select_countable
references:
  - {source: he-zhang-2026-scott, locator: "Lemma 4.1 and Theorem 4.13", note: "The subsequence lower bound and the use of countable ordinals."}
---
## Statement

Let $X$ be [locally compact](../properties/locally-compact.md) with
the [Scott topology](../properties/scott.md). Write $\le$ for its
[specialisation preorder](../glossary/specialisation-preorder.md).
Let $K\subseteq U\subseteq X$ with $K$ compact and $U$ open.

For each $i$ in a set $J$ let $p_i\in K$, and let
$R_0(i)\supseteq R_1(i)\supseteq\cdots$ be nonempty subsets of $J$.
Assume that whenever $j\in R_n(i)$, some $R_m(j)$ is contained in
$R_n(i)$.

For any $i_0\in J$ and $n_0\in\mathbb N$ there are a point $x\in U$
and a nonempty countable set $A\subseteq R_{n_0}(i_0)$ such that
$$
x\le p_i\quad(i\in A),\qquad
A\cap R_n(i)\ne\varnothing\quad(i\in A,\ n\in\mathbb N).
$$

## Proof

The aim is to meet the successor requirements even after restricting
to indices whose points have a common lower bound. We first meet the
requirements up to each countable ordinal, allowing the lower bound
to vary. Compactness will give a single lower bound at the end.

We may take $J$ countable. Starting with $i_0$, at each of countably
many steps adjoin one member of every $R_n(i)$ for every index $i$
included so far. Intersecting the successor sets with the resulting
countable set preserves both assumptions.

*Lower bounds for sequences.* We use the
[subsequence lower bound argument](coherent-scott-chains.md), which
only needs the Scott topology. If $a_k$ lie in a compact subset of
an open set $V$, some point of $V$ lies below infinitely many $a_k$.
Indeed, otherwise the increasing upper sets
$$
V_m=\{x\in V : x\not\le a_k\text{ for all }k\ge m\}
$$
cover $V$. If a directed set has supremum in $V_m$, it has a member
in $V$. This member is below only finitely many $a_k$. For each such
$k\ge m$ some member of the directed set is not below $a_k$.
An upper bound in the directed set for these finitely many members
and the original one belongs to $V_m$. Thus $V_m$ is open.
Compactness puts all $a_k$ in one $V_m$, contrary to $a_m\notin V_m$.

*The ordinal induction.* For each $x\in X$ and each
[countable ordinal](../glossary/ordinal-and-cofinality.md) $\alpha$
define $S_\alpha(x)$ recursively. An index $i$ belongs to $S_\alpha(x)$
if $x\le p_i$ and
$$
R_n(i)\cap S_\beta(x)\ne\varnothing
\qquad(\beta<\alpha,\ n\in\mathbb N).
$$
Membership persists on decreasing the ordinal or replacing $x$ by
a smaller point, by induction.

We claim that for every open $V$ containing $K$, every $R_n(i)$
meets $S_\alpha(x)$ for some $x\in V$. For $\alpha=0$, take any
$j\in R_n(i)$ and put $x=p_j$. For $\alpha>0$, assume the assertion
for smaller ordinals and all such $V$. Choose compact $T,L$ with
$$
K\subseteq\operatorname{int}T,\qquad
T\subseteq\operatorname{int}L,\qquad L\subseteq V.
$$
Each enlargement is possible by covering the smaller compact set by
finitely many interiors of compact neighbourhoods inside the given open set.

Fix $R_n(i)$. Suppose some $a\in R_n(i)$ has the following property.
For every $\beta<\alpha$ and every $m$ there are
$$
b\in R_m(a)\cap S_\beta(z),\quad z\in T,\quad
w\in L,\quad w\le p_a,\quad w\le z.
$$
Choose these witnesses for $m=0,1,\ldots$ and a nondecreasing sequence
$\beta_m<\alpha$ cofinal below $\alpha$. Take successive maxima of
an enumeration with repetitions of the ordinals below $\alpha$.
Some $x\in V$ lies below infinitely many of the resulting $w_m$.
Then $x\le p_a$, and the corresponding $b_m$ belong to
$R_m(a)\cap S_{\beta_m}(x)$. Decreasing the precision $m$ and the
ordinal as needed gives $a\in S_\alpha(x)$.

If there were no such $a$, fix for each $a\in R_n(i)$ a failed
pair $(\beta(a),m(a))$. Start with $R_n(i)$ as the current set.
Choose $a_k$ in the current set and $z_k\in T$ with
$a_k\in S_{\gamma_k}(z_k)$, where $\gamma_k$ is the maximum of $0$
and the finitely many earlier $\beta(a_j)$. This uses the induction
hypothesis in $\operatorname{int}T$. Replace the current set by
$R_l(a_k)$ contained in it, taking $l\ge m(a_k)$ by the assumptions
on successors. For $j<k$ we then have
$$
a_k\in R_{m(a_j)}(a_j)\cap S_{\beta(a_j)}(z_k).
$$
A common lower bound of $z_j,z_k$ in $L$ would also be below
$p_{a_j}$, contradicting the failure at $a_j$. Applying the
subsequence lower bound to $(z_k)$ in $T\subseteq\operatorname{int}L$
gives such a pair. This proves the claim.

*Meeting all the requirements.* Choose compact $P$ with
$K\subseteq\operatorname{int}P\subseteq P\subseteq U$.
Say a finite $F\subseteq J$ *fits at* $\alpha$ if
$F\subseteq S_\alpha(x)$ for some $x\in P$.
For each finite set that ever fails to fit, pick one countable
ordinal at which it fails. There are countably many finite sets,
so the chosen ordinals have a countable upper bound $\delta$.
Any finite set fitting at $\delta$ therefore fits at every
countable ordinal.

By the claim in $\operatorname{int}P$, some $j\in R_{n_0}(i_0)$
has $\{j\}$ fitting at $\delta$. Start with this singleton.
At step $k$ take a witness to the current finite set fitting at
$\delta+1$. For each of its members $i$, adjoin one index in
$R_k(i)$ belonging to $S_\delta(x)$ for that same witness $x$.
The enlarged set fits at $\delta$, so the process continues.

The union $D$ of the finite sets meets every $R_n(i)$ for $i\in D$,
since the successor sets decrease. Every finite subset of $D$ fits
at $\delta$, so the closed sets $\overline{\{p_i\}}$ for $i\in D$
have the finite intersection property in $P$. Any point $x$ of
their intersection in $P$ lies below every $p_i$ with $i\in D$.
Put $A=D\cap R_{n_0}(i_0)$. It contains $j$. For each $i\in A$
some $R_m(i)$ is contained in $R_{n_0}(i_0)$, so $D$ meets
$R_{\max(m,n)}(i)$ inside $A$ for every $n$. $\blacksquare$
