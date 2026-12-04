---
name: Biconnected spaces with unique sequential limits are totally path disconnected
kind: implication
hypotheses: [biconnected, unique-sequential-limits]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.totallyPathDisconnectedSpace_of_biconnectedSpace_of_uniqueSequentialLimitsSpace
---
## Statement

Every [biconnected](../properties/biconnected.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md) is
[totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Suppose for contradiction that $\gamma : [0, 1] \to X$ is a continuous path with
$\gamma(0) \neq \gamma(1)$ in a biconnected space $X$ with unique sequential limits.
Consider the equivalence relation $R = \{(s, t) \in [0, 1]^2 : \gamma(s) = \gamma(t)\}$
and let $\pi : [0, 1] \to Q = [0, 1]/R$ be the quotient map, so $\gamma$ factors as
$\gamma = f \circ \pi$ for a continuous injection $f : Q \to X$.

Because $[0, 1]^2$ is metrisable, $R$ is closed if it is sequentially closed. If
$(s_n, t_n) \in R$ converges to $(s, t)$, then $\gamma(s_n) = \gamma(t_n)$ converges
to both $\gamma(s)$ and $\gamma(t)$, whence $\gamma(s) = \gamma(t)$ since $X$ has
unique sequential limits. Thus $R$ is closed in $[0, 1]^2$. For any closed set
$C \subseteq [0, 1]$, its saturation $\pi^{-1}(\pi(C))$ is the second projection of
the compact set $R \cap (C \times [0, 1])$ and is therefore closed in $[0, 1]$. Hence
$\pi$ is a closed quotient map.

Because $[0, 1]$ is normal and $\pi$ is a closed surjection with closed point
preimages, the quotient $Q$ is Hausdorff: disjoint closed fibres $\pi^{-1}(a)$ and
$\pi^{-1}(b)$ have disjoint open neighbourhoods $U, V \subseteq [0, 1]$, whose
saturated open cores $Q \setminus \pi([0, 1] \setminus U)$ and
$Q \setminus \pi([0, 1] \setminus V)$ separate $a$ and $b$. Since $Q = \pi([0, 1])$
is connected and $\pi(0) \neq \pi(1)$, the nonconstant continuous map
$\pi : [0, 1] \to Q$ implies that the Hausdorff space $Q$ is not biconnected. Thus
$Q$ contains two disjoint nondegenerate connected subsets $A$ and $B$. Because $f$
is continuous and injective, $f(A)$ and $f(B)$ are disjoint nondegenerate connected
subsets of $X$, contradicting that $X$ is biconnected. $\blacksquare$
