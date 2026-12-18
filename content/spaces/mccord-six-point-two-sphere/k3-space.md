---
value: false
status: lean
lean: TopologyByExample.McCordSixPointTwoSphere.not_k3Space
---
## Proof

Every finite Hausdorff space is discrete, so for any compact Hausdorff subspace $K \subseteq X$, the preimage $K \cap \{a_2^-\}$ is closed in $K$. However, $\{a_2^-\}$ is not closed in $X$: its complement contains $a_0^-$ while $a_0^- \le a_2^-$, so $X \setminus \{a_2^-\}$ is not an upper set. Therefore $X$ is not a k₃-space. $\blacksquare$
