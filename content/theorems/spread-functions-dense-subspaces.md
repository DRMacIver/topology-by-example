---
name: 'Dense subspaces of cardinality $\mathfrak c$ with spread functions'
kind: general
concerns:
  properties: [extremally-disconnected, compact, weight-at-most-c, countable-tightness]
status: lean
lean: TopologyByExample.LayerBases.exists_small_labelling
---
## Statement

Let $K$ be an infinite [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [extremally disconnected](../properties/extremally-disconnected.md) space of [weight at most $\mathfrak c$](../properties/weight-at-most-c.md). There are a function $\ell:K\to\mathbb Z$ and a dense set $Y\subseteq K$ of cardinality $\mathfrak c$ such that
every infinite subset of $Y$ has, for each $n\in\mathbb Z$, an accumulation point $y\in Y$ with $\ell(y)=n$, and such that the subspace $Y$ is not [countably tight](../properties/countable-tightness.md).

## Proof

*Infinite subsets of $K$ have $2^{\mathfrak c}$ accumulation points.* An infinite set contains a countably infinite one, so let $S\subseteq K$ be countably infinite. As $K$ is extremally disconnected, it is an [F-space](extremally-disconnected-implies-f-space.md): disjoint cozero sets have disjoint closures. The closed subspace $\overline S$ is an F-space too. Indeed, let $f$ and $g$ be continuous real functions on $\overline S$ whose cozero sets are disjoint. By Tietze's theorem $|f|-|g|$ extends to a continuous function $h$ on $K$. The disjoint cozero sets $\{h>0\}$ and $\{h<0\}$ of $K$ contain those of $f$ and $g$, and their closures are disjoint. So the infinite compact Hausdorff space $\overline S$
[contains a copy of $\beta\mathbb N$](f-space-compact-t2-infinite-implies-contains-beta-nat.md) and has [at least $2^{\mathfrak c}$ points](contains-beta-nat-implies-not-cardinality-less-than-2-to-c.md). All points of $\overline S$ outside the countable set $S$ are accumulation points of $S$, so there are at least $2^{\mathfrak c}$ of these. As $K$ is Hausdorff and has weight at most $\mathfrak c$, it has [at most $2^{\mathfrak c}$ points](weight-at-most-c-t0-implies-cardinality-at-most-2-to-c.md). So the number is exactly $2^{\mathfrak c}$, and $|K|=2^{\mathfrak c}$.

*Construction of $\ell$.* There are $(2^{\mathfrak c})^{\aleph_0}=2^{\mathfrak c}$ pairs $(S,n)$ consisting of a countably infinite subset $S$ of $K$ and an integer $n$. Well-order the pairs in type $2^{\mathfrak c}$, and by recursion choose for each pair an accumulation point $x_{S,n}$ of $S$ different from all points chosen before. This is possible, because fewer than $2^{\mathfrak c}$ points have been chosen before and $S$ has $2^{\mathfrak c}$ accumulation points.
Put $\ell(x_{S,n})=n$, and $\ell(x)=0$ for all other points.

*Construction of $Y$.* The space $K$ [contains a copy of $\beta\mathbb N$](f-space-compact-t2-infinite-implies-contains-beta-nat.md) and is therefore [not countably tight](contains-beta-nat-implies-not-countable-tightness.md). Hence there is a set $A$ with a point $p$ in its closure which is not in the closure of any countable subset of $A$. Let $H$ be the union of the closures of the countable subsets of $A$. Then
$A\subseteq H$ and $p\in\overline H\setminus H$. Moreover, $H$ contains the closure of each of its countable subsets: if $C\subseteq H$ is countable, then each $c\in C$ is in the closure of a countable set $A_c\subseteq A$, and $\overline C$ is contained in the closure of the countable set $\bigcup_{c\in C}A_c$.

Let $\mathcal B$ be a base of $K$ with $|\mathcal B|\le\mathfrak c$. Let $Y_0$ be a set of cardinality $\mathfrak c$ which contains $p$, a point of each nonempty $B\in\mathcal B$, and a point of $B\cap H$ whenever this set is nonempty. Enlarge it in $\omega_1$ steps. At each successor step add the points $x_{S,n}$ for all $n\in\mathbb Z$ and all countably infinite
subsets $S$ of the set obtained so far, of which there are at most $\mathfrak c^{\aleph_0}=\mathfrak c$. Take unions at limit steps. Let $Y$ be the union of all stages. Then $Y$ is dense, and $|Y|=\mathfrak c$ because $\aleph_1\le\mathfrak c$. An infinite subset of $Y$ contains a countably infinite set $S$. As $\omega_1$ has uncountable cofinality, $S$ is contained in some stage. So $Y$ contains the accumulation points $x_{S,n}$ of $S$, and $\ell(x_{S,n})=n$.

*The space $Y$ is not countably tight.* The point $p$ belongs to $Y$. Each $B\in\mathcal B$ containing $p$ meets $H$, since $p\in\overline H$, and so $Y_0$ contains a point of $B\cap H$. Thus $p$ is in the closure of $Y\cap H$. The closure of a countable subset of $Y\cap H$ is contained in $H$, so it does not contain $p$. $\blacksquare$
