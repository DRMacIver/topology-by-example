---
value: true
status: lean
lean: TopologyByExample.LongCircle.injectivelyPathConnectedSpace
---
Define $f : L \to M^*$ by sending the least point $0$ of the long ray $L$ to $\infty$ and fixing
every point of $M = L \setminus \{0\}$. Then $f$ is a bijection. It is continuous: on the open
subspace $M \subseteq L$ it is the open inclusion $M \hookrightarrow M^*$, and at $0$ the preimage
of a basic neighbourhood $N(a, b)$ of $\infty$ contains the open ray $\{x \in L : x < a\}$.

Given two distinct points $u, v \in M^*$, let $x = f^{-1}(u)$ and $y = f^{-1}(v)$ in $L$. By the
result that [every nondegenerate closed interval of $L$ is homeomorphic to $I$](../long-ray/results/closed-intervals-arcs.md),
there is an arc $\gamma : I \to L$ joining $x$ to $y$. The composite $f \circ \gamma : I \to M^*$
is a continuous injection joining $u$ to $v$. Since $I$ is compact and $M^*$ is
[Hausdorff](../../theorems/one-point-compactification-t2.md), $f \circ \gamma$ is a topological
embedding, hence an arc in $M^*$ from $u$ to $v$. $\blacksquare$
