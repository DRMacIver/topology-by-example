---
name: Separable countable dense homogeneous spaces with abelian homeomorphism group are countable
kind: implication
hypotheses: [separable, countable-dense-homogeneous, abelian-homeomorphism-group]
conclusion: countable
status: lean
lean: TopologyByExample.HomeoGroups.separable_cdh_abelian_countable
---
## Statement

Every [separable](../properties/separable.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space with [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) is [countable](../properties/countable.md).

## Proof

Fix a countable dense set $D$ and a homeomorphism $f$. The set $E = \bigcup_{n \geq 0} f^n(D)$ is countable and dense, with $f(E) \subseteq E$. Choose a homeomorphism $g$ with $g(E) = D$. Commutativity gives $f(D) = g(f(E)) \subseteq D$.

For any point $x$, some homeomorphism carries $D$ onto $D \cup \{x\}$. The inclusion just proved forces $x \in D$, so $D$ is the entire space. $\blacksquare$
