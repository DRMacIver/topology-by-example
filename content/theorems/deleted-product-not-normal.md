---
name: A product with one point removed that is neither normal nor countably paracompact
kind: general
status: lean
lean: TopologyByExample.not_normalSpace_and_not_countablyParacompactSpace_compl_singleton_prod
concerns:
  properties: [normal, countably-paracompact]
references:
  - {source: steen-seebach-2e, locator: "Example 89, p. 108", note: "the argument for normality, for the Dieudonné plank"}
---
## Statement

Let $X$ be a [T₁](../properties/t1.md) space and $Y$ a [Hausdorff](../properties/t2.md) space.
Let $p \in X$ be a point such that any countably many neighbourhoods of $p$ have a common point
other than $p$, and let $y_0, y_1, y_2, \dots$ be distinct points of $Y$ converging to a point
$q$, with $y_n \ne q$ for every $n$. Then the subspace
$$D = (X \times Y) \setminus \{(p, q)\}$$
of $X \times Y$ is neither [normal](../properties/normal.md) nor
[countably paracompact](../properties/countably-paracompact.md).

## Proof

Two continuous maps into $D$ are used throughout. For $y \ne q$ the map $r_y(x) = (x, y)$ from
$X$ to $D$ is continuous, since $(x, y) \ne (p, q)$ for every $x$. For $x \ne p$ the map
$c_x(y) = (x, y)$ from $Y$ to $D$ is continuous for the same reason.

*The key step.* Let $W_0, W_1, W_2, \dots$ be open subsets of $D$ with $(p, y_n) \in W_n$ for
every $n$. Then there is a point $x \ne p$ of $X$ with $(x, y_n) \in W_n$ for every $n$. Indeed,
$r_{y_n}^{-1}(W_n)$ is an open set of $X$ containing $p$, hence a neighbourhood of $p$, and by the
hypothesis on $p$ these countably many neighbourhoods have a common point $x \ne p$. Moreover the
points $(x, y_n) = c_x(y_n)$ converge to $(x, q) = c_x(q)$ in $D$, since $c_x$ is continuous.

*$D$ is not normal.* Let $A = \{(x, q) : x \ne p\}$ and $B = \{(p, y) : y \ne q\}$. They are
disjoint, and closed in $D$: they are the traces on $D$ of $X \times \{q\}$ and $\{p\} \times Y$,
which are closed in $X \times Y$ because points of $X$ and of $Y$ are closed. Let $U \supseteq A$
and $V \supseteq B$ be open in $D$; we show that they meet. Each point $(p, y_n)$ lies in $B$, so
in $V$. By the key step, applied with $W_n = V$, there is $x \ne p$ with $(x, y_n) \in V$ for every
$n$, and $(x, y_n) \to (x, q)$. As $(x, q) \in A \subseteq U$ and $U$ is open, $(x, y_n) \in U$
for some $n$. So $U \cap V \ne \emptyset$, and $A$ and $B$ have no disjoint neighbourhoods.

*$D$ is not countably paracompact.* For each $n$ let
$F_n = \{(p, y_m) : m \ge n\}$. The set $K_n = \{q\} \cup \{y_m : m \ge n\}$ is compact, since a
convergent sequence together with its limit is compact, so it is closed in the Hausdorff space
$Y$; hence $\{p\} \times K_n$ is closed in $X \times Y$, and its trace on $D$, which is $F_n$, is
closed in $D$. The sets decrease, $F_0 \supseteq F_1 \supseteq \cdots$. Their intersection is
empty: a common point would be $(p, y_m)$ for some $m$ (it is not $(p, q)$, which is not in $D$),
and it would lie in $F_{m+1}$, so $y_m = y_k$ for some $k \ge m + 1$, contradicting that the
$y_k$ are distinct.

Suppose that $D$ is countably paracompact. By the theorem on
[decreasing closed sets with empty intersection in a countably paracompact space](countably-paracompact-decreasing-closed-sets.md),
there are open sets $G_0 \supseteq G_1 \supseteq \cdots$ of $D$ with $F_n \subseteq G_n$ for every
$n$ and $\bigcap_n \overline{G_n} = \emptyset$. Since $(p, y_n) \in F_n \subseteq G_n$, the key
step gives $x \ne p$ with $(x, y_m) \in G_m$ for every $m$ and $(x, y_m) \to (x, q)$. For each
$n$, the points $(x, y_m)$ with $m \ge n$ lie in $G_m \subseteq G_n$, so their limit $(x, q)$ lies
in $\overline{G_n}$. Thus $(x, q) \in \bigcap_n \overline{G_n}$, a contradiction. $\blacksquare$

The hypothesis on $p$ holds in three classical cases. In the
[closed ordinal space](../spaces/omega-one-plus-one/index.md) $[0, \omega_1]$, with $p = \omega_1$:
each neighbourhood of $\omega_1$ contains all countable ordinals above some countable ordinal, and
countably many countable ordinals [have an upper bound](../spaces/omega-one/results/countable-sets-bounded.md)
below $\omega_1$. In a [fortissimo space](../families/fortissimo-spaces/index.md) on an uncountable
set, with $p$ the added point: each neighbourhood of $p$ omits countably many points, so countably
many omit countably many in all. In a [Fort space](../families/fort-spaces/index.md) on an
uncountable set, with $p$ the added point: each neighbourhood of $p$ omits finitely many points.
With $Y = [0, \omega]$ and $q = \omega$ they give, in turn, the
[deleted Tychonoff plank](../spaces/deleted-tychonoff-plank/index.md), the
[deleted Dieudonné plank](../spaces/deleted-dieudonne-plank/index.md) (from the fortissimo space on
$\omega_1$) and the [Thomas plank](../spaces/thomas-plank/index.md) (from the Fort space on
$\mathbb{R}$), each the product with its corner removed.
