---
value: true
status: lean
lean: TopologyByExample.PairedMoore.frechetUrysohnSpace
---
Each summand is embedded in $(\mathbb R/\mathbb Z)^{\omega_1}$, and the image of the point $\beta$ vanishes at all
coordinates $\alpha\ge\beta$. So the summand is a subspace of the set $\Sigma$ of all points of the power having only
countably many nonzero coordinates. We show that $\Sigma$ is Fréchet–Urysohn. This property passes to subspaces and to
topological sums.

Let $A\subseteq\Sigma$ and $x\in\overline A$. Choose $a_0,a_1,\dots\in A$ recursively. For $y\in\Sigma$ fix an enumeration
of the countable set of its nonzero coordinates. Let $F_n$ consist of the first $n+1$ entries in the enumerations for
$x,a_0,\dots,a_{n-1}$. Choose $a_n\in A$ whose distance from $x$ is less than $\frac1{n+1}$ at each coordinate in $F_n$. A
coordinate at which $x$ or some $a_k$ is nonzero belongs to $F_n$ for all large $n$, so the sequence converges to $x$ there.
At all other coordinates every $a_n$ and $x$ are zero. Hence $a_n\to x$. $\blacksquare$
