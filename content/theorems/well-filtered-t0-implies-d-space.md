---
name: 'Well-filtered T₀ spaces are $d$-spaces'
kind: implication
hypotheses: [t0, well-filtered]
conclusion: d-space
status: lean
lean: TopologyByExample.dSpace_of_wellFilteredSpace
---
## Statement

Every [T₀](../properties/t0.md) [well-filtered](../properties/well-filtered.md) space is a [$d$-space](../properties/d-space.md).

## Proof

Let $X$ be T₀ and well-filtered, and let $D \subseteq X$ be nonempty and directed under the specialisation order $\le_\tau$. Each principal upper set $\uparrow d = \{z \in X : d \le_\tau z\}$ ($d \in D$) is compact and saturated, and directedness of $D$ makes $\mathcal{K} = \{\uparrow d : d \in D\}$ a nonempty filtered family. Because $d \in (\uparrow d) \cap \overline{D}$, no member of $\mathcal{K}$ is contained in the open set $X \setminus \overline{D}$. By well-filteredness, $\bigcap \mathcal{K} \not\subseteq X \setminus \overline{D}$, so there exists $s \in \overline{D} \cap \bigcap_{d \in D} \uparrow d$. Then $s$ is an upper bound of $D$. For any upper bound $u$ of $D$, we have $D \subseteq \overline{\{u\}}$ and therefore $s \in \overline{D} \subseteq \overline{\{u\}}$, so $s \le_\tau u$. Thus $s$ is the least upper bound of $D$ and $s \in \overline{D}$. $\blacksquare$
