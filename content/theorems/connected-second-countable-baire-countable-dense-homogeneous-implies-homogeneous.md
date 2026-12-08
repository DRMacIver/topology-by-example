---
name: Every connected second-countable Baire countable-dense-homogeneous space is homogeneous
kind: implication
hypotheses: [connected, second-countable, baire, countable-dense-homogeneous]
conclusion: homogeneous
status: lean
lean: TopologyByExample.PolishSpaces.connected_secondCountable_baire_countableDenseHomogeneous_homogeneous
---
## Statement

Every [connected](../properties/connected.md) [second-countable](../properties/second-countable.md)
[Baire](../properties/baire.md)
[countable-dense-homogeneous](../properties/countable-dense-homogeneous.md) space is
[homogeneous](../properties/homogeneous.md).

## Proof

Fix a countable dense set $D_0 \subseteq X$. For each $z \in X$, the set $D_0 \cup \{z\}$ is
countable and dense, so an autohomeomorphism carries $D_0 \cup \{z\}$ onto $D_0$ and hence places
$z$ in the homeomorphism orbit of some $d \in D_0$. Thus $X$ is covered by countably many orbit
closures $\overline{O(d)}$. Because $X$ is Baire, some orbit $O = O(d)$ has closure with nonempty
interior $V = \operatorname{int}(\overline{O})$. The union $U$ of all autohomeomorphic images of
$V$ is open and satisfies $O \subseteq U \subseteq \overline{O}$.

Using second countability, choose countable dense subsets $D_1 \subseteq O$ and
$D_2 \subseteq X \setminus \overline{O}$, so that $D = D_1 \cup D_2$ is countable and dense in $X$.
For any $z \in \overline{O}$, an autohomeomorphism $h$ carrying $D \cup \{z\}$ onto $D$ preserves
$\overline{O}$, so $h(z) \in D \cap \overline{O} = D_1 \subseteq O$, whence $z \in O$. Therefore
$O = U = \overline{O}$ is nonempty and clopen. Connectedness forces $O = X$, so $X$ is homogeneous.
$\blacksquare$
