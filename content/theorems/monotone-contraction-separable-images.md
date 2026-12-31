---
name: 'Countable approximation of a separately continuous contraction'
kind: general
concerns:
  properties: [monotonically-normal, countable-chain-condition, connected, separable]
status: lean
lean: TopologyByExample.MonotoneContraction.separable_image
---
## Statement

Let $X$ be [monotonically normal](../properties/monotonically-normal.md),
let $Y$ satisfy the
[countable chain condition](../properties/countable-chain-condition.md),
and let $I$ be [connected](../properties/connected.md) and
[separable](../properties/separable.md). Suppose $H:I\times Y\to X$
is separately continuous and $H_b$ is constant with value $q$ for some
$b\in I$, where $H_t(y)=H(t,y)$. Then the image of $H$ is contained
in the closure of a countable subset of $X$.

## Proof

Let $m$ be the monotone normality operator. Choose a countable dense
set $T\subseteq I$. Fix $a\in T$, write $e=H_a$, and consider each
$f=H_t$ for $t\in T$.

For each $y$ with $e(y)\ne f(y)$, take disjoint open neighbourhoods
$P_y,Q_y$ of these two points respectively. Form the open
neighbourhood
$$
R_y=e^{-1}(m(e(y),P_y))\cap
    f^{-1}(m(f(y),m(f(y),Q_y))).
$$
By the countable chain condition, countably many $R_y$ have union dense
in the full union. Indeed, take a maximal disjoint family of nonempty
open sets each contained in some $R_y$, and select one such $R_y$ for
each member.

Collect $q$ and the points $e(y),f(y)$ for the chosen $y$ across
all pairs of times into a countable set $D$. We claim that
$e(Y)\subseteq\overline D$. Take $x$ with $e(x)\ne q$ and an open
neighbourhood $U$ of $e(x)$. There is $t\in T$ such that
$$
f(x)\ne e(x),\qquad f(x)\in U\cap m(e(x),U).
$$
Otherwise, by density the map $t\mapsto H_t(x)$ never meets this open
neighbourhood away from $e(x)$. The preimage of $\{e(x)\}$ would be
nonempty, proper and clopen.

For this pair of times the open neighbourhood
$$
e^{-1}(m(e(x),U))\cap f^{-1}(m(f(x),U))
$$
of $x$ meets some chosen $R_y$, since $x\in R_x$. At a point $z$
of intersection, $e(z),f(z)$ test $e(y),f(y)$ in the sense of the
[pair of tests lemma](monotone-contraction-pair-tests.md). Applying
that lemma with $r=e(x)$ and $s=f(x)$ shows that $U$ contains $e(y)$
or $f(y)$. Thus $U$ meets $D$.

This proves the claim for every $a\in T$. Continuity in the parameter
and density of $T$ now give $H(I\times Y)\subseteq\overline D$.
$\blacksquare$
