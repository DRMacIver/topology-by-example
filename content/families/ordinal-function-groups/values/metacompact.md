---
property: metacompact
value: true
when: [closed-real]
status: lean
lean: TopologyByExample.OrdinalFunction.target_metacompact
lean_proof: 'TopologyByExample.OrdinalFunction.target_metacompact α G h_closed_real'
---
*Real functions.* Given an open cover of $H_\alpha(\mathbb R)$,
take an [open refinement](../results/sigma-cover.md) in point-finite
layers $\mathcal V_j$. Put
$U_n=\bigcup_{j\le n}\bigcup\mathcal V_j$. For each function $g$ let
$r(g)$ be the least $n$ with $g\in U_n$.

For $\varepsilon>0$ take [finitely many cuts](../results/jumps.md)
separating all pairs on which $g$ differs by at least
$\varepsilon$. Let $T(g,\varepsilon)$ be the open neighbourhood
requiring $f$ to be within $\varepsilon$ of $g$ at $0$ and at both
$i,i+1$ for every selected cut $i$. For $s\le t$ and
$f\in T(g,\varepsilon)$,
$$
|g(s)-g(t)|\le\sup_{u,v\in[s,t]}|f(u)-f(v)|+4\varepsilon.
$$
Indeed, if $[s,t)$ contains no selected cut, the left side is
less than $\varepsilon$. Otherwise take its first and last selected
cuts $i,j$. Then $g(s)$ is within $\varepsilon$ of $g(i)$ and
$g(t)$ within $\varepsilon$ of $g(j+1)$. Comparing with $f$ at
$i,j+1$ gives the bound.

*Point-finite shrinking.* Define
$$
W_n=U_n\cap\bigcup_{r(g)=n}T(g,1/(n+1)).
$$
Each $g$ belongs to $W_{r(g)}$. If some $f$ belongs to infinitely
many $W_n$, take strictly increasing indices $n_k$ and corresponding
centres $g_k$ with $r(g_k)=n_k$. The bound with $s=0$, together with
the test at zero and boundedness of $f$, bounds all $g_k$ uniformly.
By compactness of a product of closed bounded intervals they have
a pointwise cluster point $h$ in $\mathbb R^K$ belonging to the
closure of every tail. At each $s\le t$ the bound passes to $h$
with error zero. Continuity of $f$ gives arbitrarily small
oscillation in convex neighbourhoods of each point, so $h$ is
continuous. Some $U_m$ contains $h$ and must meet every tail of
the $g_k$, contradicting $r(g_k)\to\infty$.

Thus the open sets $W_n\cap V$ with $V\in\mathcal V_j$ and $j\le n$
cover the group and refine the original cover. A point belongs to
only finitely many $W_n$ and for each such $n$ to only finitely
many $V$ in the first $n+1$ layers.

*Closed targets.* A closed embedding of $G$ into $\mathbb R$
induces a closed embedding on function spaces by postcomposition.
Its image is given by the closed condition that every value lie
in the image of $G$. The conclusion follows by
[closed heredity](../../../theorems/closed-subspace-metacompact.md).
In particular this applies to any discrete $G$ here, since
separability makes it countable and it embeds as a subset of
$\mathbb N\subseteq\mathbb R$. $\blacksquare$
