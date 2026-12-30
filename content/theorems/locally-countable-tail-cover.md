---
name: An increasing cover from ordinal tails in a countable base
kind: general
concerns: {properties: [locally-countable, second-countable]}
status: lean
lean: TopologyByExample.UltrafilterRows.tail_cover
---
## Statement

Let $X$ be [locally countable](../properties/locally-countable.md) and
let $e:X\to Y$ be any function into a [second-countable](../properties/second-countable.md)
space. There is an increasing open cover $(U_\alpha)_{\alpha<\omega_1}$
of $X$ such that for each $\alpha$ the set
$$
\{x:e(x)\notin\overline{e[X\setminus U_\alpha]}\}
$$
is countable.

## Proof

Fix a countable base of $Y$. For each basic set $V$ with uncountable
preimage, choose distinct points $x^V_\xi$ of $e^{-1}[V]$ for
$\xi<\omega_1$. Distinctness is needed only within each sequence.
Put
$$
D_\alpha=\{x^V_\xi:\xi\geq\alpha,\ V\text{ as above}\},
\qquad U_\alpha=X\setminus\overline{D_\alpha}.
$$
The sets $U_\alpha$ are open and increasing. A countable neighbourhood
meets the sequences at only countably many indices altogether, so it
misses some $D_\alpha$. This proves the cover assertion.

If $e(x)$ lies outside $\overline{e[X\setminus U_\alpha]}$, choose a
basic neighbourhood there missing that closed set. It must have
countable preimage, since otherwise $x^V_\alpha$ would witness an
intersection. Only countably many $x$ lie in any of these small
preimages together. $\blacksquare$
