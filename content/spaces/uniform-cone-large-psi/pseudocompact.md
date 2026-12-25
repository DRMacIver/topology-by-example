---
value: true
status: lean
lean: TopologyByExample.UniformConeLargePsi.pseudocompactSpace
---
We first show that $Y$ is pseudocompact. Let $f : Y \to \mathbb{R}$ be continuous. If $f$ were unbounded above on $D$, we could choose a sequence $(d_n)_{n \in \mathbb{N}}$ in $D$ with $f(d_n) > n$ for every $n$. Its range $B = \{d_n : n \in \mathbb{N}\}$ is countably infinite, so by maximality of $\mathcal{A}$ there exists $A \in \mathcal{A}$ with $A \cap B$ infinite. The open neighbourhood $U = \{y \in Y : f(y) < f(p_A) + 1\}$ of $p_A$ omits only finitely many elements of $A$, yet only finitely many $n$ satisfy $n \le f(p_A) + 1$, giving $d_n \in A \cap B$ with $f(d_n) > n > f(p_A) + 1$ and $d_n \in U$, a contradiction. Because $D$ is dense in $Y$, the upper bound of $f$ on $D$ bounds $f$ on all of $Y$; applying the same argument to $-f$ bounds $f$ below, so $Y$ is pseudocompact.

Because the [uniform-height cone preserves pseudocompactness](../../theorems/uniform-cone-pseudocompact.md), $X = C_u(Y)$ is pseudocompact. $\blacksquare$
