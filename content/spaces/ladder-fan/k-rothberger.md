---
value: true
status: lean
lean: TopologyByExample.LadderFan.kRothberger
---
Let $(\mathcal U_n)_{n\in\mathbb N}$ be a sequence of $k$-covers. Each
$K_\alpha=R_\alpha\cup\{\alpha,p\}$ is compact, since any open set
containing $p$ covers all but finitely many of its points. For each $n$
and each finite $F\subseteq\omega_1$, choose $W(n,F)\in\mathcal U_n$
containing $\{p\}\cup\bigcup_{\alpha\in F}K_\alpha$.

Each $W(n,F)$ misses only countably many points by the
[choice of the family](index.md). For each $\beta<\omega_1$ choose
$f(\beta)<\omega_1$ strictly above all the ordinals missed by any
$W(n,F)$ with $F\subseteq[0,\beta]$. There are only countably many
such pairs $(n,F)$. Take a nonzero limit $\delta<\omega_1$ with
$R_\delta=\varnothing$ and $f[\delta]\subseteq\delta$.

Exhaust $\delta$ by increasing nonempty finite sets $F_n$ and choose
$V_n=W(n,F_n)$. Every ordinal missed by $V_n$ is below
$f(\max F_n)<\delta$. For $\alpha<\delta$ we have $K_\alpha\subseteq V_n$
eventually. Thus every point belongs to all but finitely many $V_n$.
Moreover, for each $\alpha$, eventually $R_\alpha\subseteq V_n$.
For $\alpha>\delta$ this follows because $R_\alpha\cap\delta$ is finite.

If a compact set $K$ lay in none of the $V_n$, choose $x_n\in K\setminus V_n$.
The range of this sequence consists of isolated points and meets each
$R_\alpha$ only finitely. It is therefore closed and discrete, hence finite
by compactness. Eventually $V_n$ contains this entire finite set, a
contradiction. $\blacksquare$
