---
value: true
status: lean
lean: TopologyByExample.Sphere.locallyInjectivelyPathConnectedSpace
---
Let $x \in S^2$ and let $U \subseteq S^2$ be an open neighbourhood of $x$. Stereographic projection from the antipodal point $-x$ gives a homeomorphism $\sigma_{-x} : S^2 \setminus \{-x\} \to \mathbb{R}^2$. Because $U \setminus \{-x\}$ is an open neighbourhood of $x$ in $S^2 \setminus \{-x\}$, its image $\sigma_{-x}(U \setminus \{-x\})$ is an open neighbourhood of $\sigma_{-x}(x)$ in $\mathbb{R}^2$ and therefore contains an open disc $D$ centred at $\sigma_{-x}(x)$. Since $D$ is convex, it is [injectively path connected](../../theorems/star-convex-implies-injectively-path-connected.md) (any two distinct points are joined by a straight line segment). Its homeomorphic preimage $\sigma_{-x}^{-1}(D)$ is then an injectively path connected open neighbourhood of $x$ contained in $U$. $\blacksquare$
