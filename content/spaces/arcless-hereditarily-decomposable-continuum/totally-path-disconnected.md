---
value: true
status: lean
lean: instance
---
We show first by induction on $n$ that $D_n$ meets every nondegenerate subcontinuum of $X_n$.

*Base case $n = 0$.* Every nondegenerate subcontinuum of $X_0 = I$ is a closed interval $[u, v]$ with $u < v$, which contains a rational point of $D_0 = I \cap \mathbb{Q}$.

*Inductive step.* Assume that $D_n$ meets every nondegenerate subcontinuum of $X_n$, and let $C \subseteq X_{n+1}$ be a nondegenerate subcontinuum. Its continuous image $p_n(C)$ is a subcontinuum of $X_n$, hence either a singleton or nondegenerate.

If $p_n(C) = \{x\}$, then the fibre $p_n^{-1}(x)$ must contain at least two points, so $x \in D_n$ and $C$ is a nondegenerate subcontinuum of the inserted interval $p_n^{-1}(x) \cong [-1, 1]$; its set of heights is a nondegenerate closed subinterval of $[-1, 1]$ and therefore contains a rational number, so $C$ meets $D_{n+1}$.

If $p_n(C)$ is nondegenerate, then by the inductive hypothesis $p_n(C)$ contains some $a \in D_n$. Consider the continuous map $\pi_a : X_{n+1} \to R_a(X_n)$, $(x, u) \mapsto (x, u(a))$, into the single-point [radial sine resolution](../../theorems/sine-resolution-atomicity.md) $R_a(X_n)$ at $a$. Because $p_n(C)$ is nondegenerate and contains $a$, the compact connected set $\pi_a(C)$ meets both the fibre over $a$ and its complement. By the [sine-fibre crossing property](../../theorems/sine-resolution-atomicity.md), $\pi_a(C)$ contains the entire fibre over $a$ in $R_a(X_n)$. Because every other coordinate $u(b)$ ($b \in D_n \setminus \{a\}$) is uniquely determined over $a$, it follows that $C$ contains the entire inserted interval $p_n^{-1}(a)$ and in particular meets $D_{n+1}$.

*Paths in each stage.* Let $\gamma : I \to X_{n+1}$ be a path. Suppose for contradiction that $p_n \circ \gamma$ is nonconstant. Its image $p_n(\gamma(I))$ is then a nondegenerate subcontinuum of $X_n$, so it contains some $a \in D_n$, say $p_n(\gamma(t_0)) = a$ for some $t_0 \in I$. Composing $\gamma$ with $\pi_a : X_{n+1} \to R_a(X_n)$ yields a path in $R_a(X_n)$ that lies in the inserted fibre over $a$ at time $t_0$. Applying the [path obstruction](../../theorems/sine-resolution-path-obstruction.md) to the two subpaths obtained by restricting to $[t_0, 1]$ and reversing $[0, t_0]$ forces $p_n(\gamma(t)) = a$ for all $t \in I$, a contradiction. Thus $p_n \circ \gamma$ is constant for every path $\gamma$ in $X_{n+1}$.

*Paths in $M$.* For any path $\gamma : I \to M$, its $n$-th coordinate path $\gamma_n : I \to X_n$ equals $p_n \circ \gamma_{n+1}$, where $\gamma_{n+1} : I \to X_{n+1}$ is continuous. By the preceding step, every $\gamma_n$ is constant, so $\gamma$ itself is constant. Hence every path component of $M$ is a singleton, and $M$ is totally path-disconnected. $\blacksquare$
