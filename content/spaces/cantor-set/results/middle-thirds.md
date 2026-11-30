---
name: Homeomorphic to the middle-thirds set
status: lean
lean: TopologyByExample.CantorSet.nonempty_homeomorph_cantorSet
order: 1
---
## Statement

Let $K = \bigcap_n K_n \subseteq \mathbb{R}$, where $K_0 = [0, 1]$ and $K_{n+1}$ is
obtained from $K_n$, a union of $2^n$ disjoint closed intervals of length $3^{-n}$,
by removing the open middle third of each. Then $C$ is homeomorphic to $K$ (with the
subspace topology of $\mathbb{R}$).

## Proof

Define $\varphi : C \to \mathbb{R}$ by $\varphi(x) = \sum_{n \ge 0} 2 x_n / 3^{n+1}$.

*$\varphi$ is continuous.* If $x$ and $y$ agree in their first $m$ coordinates,
then $|\varphi(x) - \varphi(y)| \le \sum_{n \ge m} 2/3^{n+1} = 3^{-m}$. Every
neighbourhood of $x$ contains the basic set $N_{(x_0, \dots, x_{m-1})}$ for a
suitable $m$, so $\varphi$ is continuous.

*$\varphi$ maps $C$ into $K$.* By induction on $n$, the intervals of $K_n$ are the
intervals $[a, a + 3^{-n}]$ with $a = \sum_{k < n} 2 s_k / 3^{k+1}$ for a sequence
$s = (s_0, \dots, s_{n-1})$ of zeros and ones: removing the middle third of
$[a, a + 3^{-n}]$ leaves $[a, a + 3^{-n-1}]$ and $[a + 2 \cdot 3^{-n-1}, a + 3^{-n}]$,
which correspond to $s_n = 0$ and $s_n = 1$. For $x \in C$ and each $n$, the
number $\varphi(x)$ lies in the interval of $K_n$ given by $(x_0, \dots, x_{n-1})$,
since the remaining terms of the sum lie between $0$ and $3^{-n}$. So
$\varphi(x) \in K$.

*$\varphi$ is a bijection onto $K$.* If $x \ne y$, let $m$ be the first index with
$x_m \ne y_m$. Then $\varphi(x)$ and $\varphi(y)$ lie in the two distinct intervals
of $K_{m+1}$ inside the interval of $K_m$ given by $(x_0, \dots, x_{m-1})$, which
are disjoint; so $\varphi(x) \ne \varphi(y)$. Conversely, let $t \in K$. For each
$n$ the point $t$ lies in exactly one interval of $K_n$, given by a sequence
$s^{(n)}$ of length $n$, and since these intervals are nested, each $s^{(n+1)}$
extends $s^{(n)}$. Let $x$ be the infinite sequence they define. Then $\varphi(x)$
and $t$ lie in the same interval of $K_n$ for every $n$, so
$|\varphi(x) - t| \le 3^{-n}$ for all $n$, and $\varphi(x) = t$.

*Conclusion.* So $\varphi$ is a continuous bijection from $C$ onto $K$. The space
$C$ is [compact](../../../theorems/countable-power-compact.md) and $K$ is Hausdorff,
so $\varphi$ is a closed map onto $K$, and hence a homeomorphism. $\blacksquare$
