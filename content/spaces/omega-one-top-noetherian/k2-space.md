---
value: false
status: lean
lean: TopologyByExample.OmegaOneTopNoetherian.not_k2
---
The singleton $\{\omega_1\}$ is not open. We show that its preimage
under every continuous $f:K\to X$ with $K$ compact Hausdorff is open.

Suppose $f(x)=\omega_1$ and no neighbourhood of $x$ maps entirely to
$\omega_1$. Choose $y_0$ with $f(y_0)<\omega_1$. Given $y_n$, take a
closed neighbourhood $L_n$ of $x$ on which $f$ is strictly greater than
$f(y_n)$. This is possible by regularity, since the ray starting at
$f(y_n)+1$ is open. Choose $y_{n+1}$ in $L_0\cap\cdots\cap L_n$
with $f(y_{n+1})<\omega_1$.

By compactness the sequence has a cluster point $y$. It belongs to
every $L_n$, so $f(y)>f(y_n)$ for all $n$. If $f(y)$ is countable,
the open ray starting at $f(y)$ misses every $f(y_n)$. If
$f(y)=\omega_1$, take a ray starting strictly above a countable
upper bound of all $f(y_n)$. In either case this contradicts
continuity at $y$. $\blacksquare$
