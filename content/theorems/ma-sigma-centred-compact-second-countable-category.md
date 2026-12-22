---
name: 'Under $\mathsf{MA}(\sigma\text{-centred})$, fewer than $\mathfrak c$ nowhere dense closed sets do not cover a compact metrizable space'
kind: general
status: lean
axioms: [martins-axiom-sigma-centred]
lean: TopologyByExample.exists_notMem_of_martinsAxiomSigmaCentred
concerns:
  properties: [compact, t2, second-countable]
---
## Statement

Assume [Martin’s axiom for $\sigma$-centred posets](../axioms/martins-axiom-sigma-centred.md). Let $B$ be a nonempty
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [second countable](../properties/second-countable.md) space, and let
$(F_i)_{i \in \Lambda}$ be a family of closed subsets of $B$ with empty interior, where $|\Lambda| < \mathfrak c$. Then
$\bigcup_{i \in \Lambda} F_i \neq B$.

## Proof

Fix a countable base of nonempty open sets for $B$, and let $P$ be this base, ordered so that $V$ extends $U$ when
$V \subseteq U$. A one-element subset of $P$ is centred, so the countable poset $P$ is $\sigma$-centred. For $i \in \Lambda$ put

$$D_i = \{U \in P : \overline U \cap F_i = \emptyset\}.$$

If $U \in D_i$ and $V \subseteq U$, then $V \in D_i$. Given $U \in P$, the set $U$ is not contained in $F_i$, so there is a point
$b \in U \setminus F_i$. By regularity there is $V \in P$ with $b \in V$ and $\overline V \subseteq U \setminus F_i$. Then $V \in D_i$
extends $U$. So the sets $D_i$ are open dense in $P$, and there are fewer than $\mathfrak c$ of them.

Let $G \subseteq P$ be a filter meeting every $D_i$. The sets $\overline U$, $U \in G$, are nonempty and compact, and any two of them
contain a third. So there is a point $b$ in all of them. For each $i$ there is $U \in G \cap D_i$, and
$b \in \overline U$ gives $b \notin F_i$. $\blacksquare$
