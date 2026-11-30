---
name: No sequence of reals converges to $\infty$
status: lean
lean: TopologyByExample.RealsCocountablePoint.not_tendsto_ofReal_infty
order: 2
---
## Statement

No sequence $(x_n)$ of real numbers converges to $\infty$ in $X$.

## Proof

We first show: *if $C \subseteq \mathbb{R}$ is countable and Euclidean closed, then
$X \setminus C$ is an open set containing $\infty$.* Its real part $\mathbb{R} \setminus C$ is
Euclidean open, and its complement $C$ in $\mathbb{R}$ is countable.

Suppose that $x_n \to \infty$. The arctangent maps $\mathbb{R}$ injectively and continuously into
the compact interval $[-\pi/2, \pi/2]$, so some subsequence $(\arctan x_{n_k})$ converges to a point
$L \in [-\pi/2, \pi/2]$. The set $T = \{L\} \cup \{\arctan x_{n_k} : k \in \mathbb{N}\}$ is closed,
as it consists of a convergent sequence and its limit, and it is countable. Its preimage
$C = \{x \in \mathbb{R} : \arctan x \in T\}$ is Euclidean closed, by continuity, and countable, by
injectivity, and it contains every $x_{n_k}$. By the first paragraph $X \setminus C$ is a
neighbourhood of $\infty$, so $x_{n_k} \notin C$ for all large $k$, since the subsequence also
converges to $\infty$. This contradicts $x_{n_k} \in C$. $\blacksquare$
