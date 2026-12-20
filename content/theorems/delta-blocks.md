---
name: Three lower limits from blocks of coordinates
kind: general
status: lean
lean: TopologyByExample.DeltaExample.delta
concerns: {spaces: [cantor-set]}
---
## Statement

Identify points of $2^{\mathbb N}$ with their supports.
Fix the standard pairing bijection $(n,k)\mapsto\langle n,k\rangle$
from $\mathbb N^2$ to $\mathbb N$, with $\langle n,k\rangle\ge k$.
For a strictly increasing sequence $b$ of natural numbers put
$$
I_{n,k}(b)=[b_j,b_{j+1})\cap\mathbb N,\qquad j=\langle n,k\rangle.
$$
Say that a set $a$ misses the blocks of $b$ if, for all but finitely
many $n$, it misses $I_{n,k}(b)$ for all but finitely many $k$.

Suppose that for each $b$, all sufficiently late terms of a family
$(a_\xi)_{\xi<\omega_1}$ miss the blocks of $b$. Then
$$
X=[\mathbb N]^{<\omega}\cup\{a_\xi:\xi<\omega_1\}
$$
has the [Gerlits–Nagy $\delta$ property](gerlits-nagy-delta.md).

## Proof

Fix an open $\omega$-cover of $X$ and a countable ordinal $\alpha$.
Exhaust the finite sets and the $a_\xi$ for $\xi<\alpha$ together by
increasing finite families $E_i$. For each $i$ choose a cover member
$U_i$ containing $E_i$ and every subset of $[0,i)$.
There is $m_i>i$ such that every point of $X$ disjoint from $[i,m_i)$
belongs to $U_i$. Indeed, about each of the finitely many subsets of
$[0,i)$ choose a cylinder inside $U_i$ relative to $X$ and take a
common bound on their coordinates.

Put $b_0=0$ and $b_{j+1}=m_{b_j}$. The double lower limit
$$
V_\alpha=\liminf_n\liminf_k U_{b_{\langle n,k\rangle}}
$$
contains every member of $\bigcup_i E_i$ and every point missing the
blocks of $b$. Hence there is $\gamma_\alpha\ge\alpha$ such that it
contains all $a_\xi$ with $\xi\ge\gamma_\alpha$.

Starting at $\alpha_0=0$, take $\alpha_{i+1}=\gamma_{\alpha_i}$.
An ordinal $\xi$ below some $\alpha_i$ lies below every later one.
Otherwise it is at least every $\gamma_{\alpha_i}$. In both cases
$a_\xi$ belongs to all sufficiently late $V_{\alpha_i}$. Thus
$\liminf_i V_{\alpha_i}=X$. $\blacksquare$
