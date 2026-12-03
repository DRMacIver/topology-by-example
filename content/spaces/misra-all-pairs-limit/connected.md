---
value: true
status: lean
lean: instance
---
## Proof

Let $f : X_\omega \to \mathbb{R}$ be continuous. Every continuous real-valued function on $E_0$ [takes equal values at its two apices](../../theorems/misra-e0-apex-identification.md).

For any $n \in \mathbb{N}$ and any $x, y \in X_n$, the copy of $E_0$ attached along $(x, y)$ in $X_{n+1}$ maps continuously into $X_\omega$ via $j_{n+1}$, sending $a$ to $j_{n+1}(i_n(x)) = j_n(x)$ and $b$ to $j_{n+1}(i_n(y)) = j_n(y)$. Composing with $f$ yields a continuous function on $E_0$, so $f(j_n(x)) = f(j_n(y))$.

Any two points $z, w \in X_\omega$ can be written as $z = j_m(x)$ and $w = j_k(y)$ for some $m, k \in \mathbb{N}$; pushing both forward along the bonding maps to stage $n = \max(m, k)$ represents them at a common finite stage, where $f$ agrees on them. Thus $f$ is constant on $X_\omega$. Since $X_\omega$ is nonempty and [every nonempty space on which every continuous real-valued function is constant is connected](../../theorems/strongly-connected-implies-connected.md), $X_\omega$ is connected. $\blacksquare$
