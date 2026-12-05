---
value: true
status: lean
lean: TopologyByExample.DispersionCantorChain.stronglyConnectedSpace
---
## Proof

Let $f : X \to \mathbb{R}$ be continuous. We show by induction on $m$ that $f(\ell_{m, c}) = f(p)$ for all $m \in \mathbb{N}$ and $c \in C$.

*Base step ($m = 0$).* Suppose $f(\ell_{0, c}) \ne f(p)$ for some $c \in C$. Since $\mathbb{R}$ is Hausdorff, there exist disjoint open subsets $U, V \subseteq X$ with $\ell_{0, c} \in U$ and $p \in V$. The set $\{c' \in C : \ell_{0, c'} \in U\}$ is a nonempty open subset of $C$, hence infinite (as $C$ is T₁ with no isolated points), whereas $\{c' \in C : \ell_{0, c'} \notin V\}$ is finite by condition 2. Choosing $c'$ in the former outside the latter gives $\ell_{0, c'} \in U \cap V$, contradicting disjointness. Thus $f(\ell_{0, c}) = f(p)$ for every $c \in C$.

*Inductive step.* Fix $n \in \mathbb{N}$ and $c \in C$. Any open neighbourhood $U$ of $\ell_{2n+1, c}$ admits an open neighbourhood $W \subseteq C$ of $c$ such that $\ell_{2n, c'} \in U$ and $\ell_{2n+2, c'} \in U$ for every $c' \in W \setminus \{c\}$. For any open neighbourhood $V$ of $\ell_{2n, c}$, the set $W \cap \{c' \in C : \ell_{2n, c'} \in V\}$ is an open neighbourhood of $c$ in $C$; since $C$ has no isolated points, it contains some $c' \ne c$, giving $\ell_{2n, c'} \in U \cap V$. Because $\mathbb{R}$ is Hausdorff, it follows that $f(\ell_{2n+1, c}) = f(\ell_{2n, c})$. The same argument on layer $2n + 2$ yields $f(\ell_{2n+2, c}) = f(\ell_{2n+1, c})$.

By induction, $f(x) = f(p)$ for all $x \in X$, so $X$ is strongly connected. $\blacksquare$
