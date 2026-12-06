---
value: true
status: lean
lean: TopologyByExample.CompactUltrafilterDoubledCantor.stronglyConnectedSpace
---
## Proof

Let $f : X \to \mathbb{R}$ be continuous. Because $\mathbb{R}$ is Hausdorff, any two points of $X$ whose open neighbourhoods always intersect must have the same value under $f$.

For any $n \in \mathbb{N}$, any open neighbourhood of $n$ and any open neighbourhood of $0 \in \mathbb{N}$ meet $\mathbb{N}$ in members of $\mathcal{F}$, hence intersect; thus $f(n) = f(0)$. Any open neighbourhood of $\infty$ is cofinite in $\mathbb{N}$ (hence in $\mathcal{F}$), so it meets every open neighbourhood of $0$, giving $f(\infty) = f(0)$. For every $c \in C$, any open neighbourhood of $d(c)$ meets $\mathbb{N}$ in a member of $\mathcal{F}$, so it meets every open neighbourhood of $0$, giving $f(d(c)) = f(0)$. Finally, any open neighbourhood of $b(c)$ and any open neighbourhood of $d(c)$ correspond to open neighbourhoods $W_1, W_2 \subseteq C$ of $c$; since $C$ has no isolated points, $W_1 \cap W_2$ contains some $c' \ne c$, and then $b(c')$ lies in both neighbourhoods, giving $f(b(c)) = f(d(c)) = f(0)$. Thus $f$ is constant on $X$. $\blacksquare$
