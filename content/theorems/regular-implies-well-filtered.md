---
name: Every regular space is well-filtered
kind: implication
hypotheses: [regular]
conclusion: well-filtered
status: lean
lean: TopologyByExample.regular_wellFilteredSpace
---
## Statement

Every [regular](../properties/regular.md) topological space is [well-filtered](../properties/well-filtered.md).

## Proof

Let $X$ be a regular space. First, every compact saturated set $K \subseteq X$ is closed: if $x \notin K$, then since $K$ is saturated there is an open set $V \supseteq K$ with $x \notin V$. By regularity, each $y \in K$ has an open neighbourhood $W_y$ with $\overline{W_y} \subseteq V$. By compactness, finitely many $W_{y_1}, \dots, W_{y_n}$ cover $K$, so $F = \bigcup_{i=1}^n \overline{W_{y_i}}$ is a closed set with $K \subseteq F \subseteq V$ and $x \notin F$.

Now let $\mathcal{K}$ be a nonempty filtered family of compact saturated sets and $U$ an open set with $\bigcap \mathcal{K} \subseteq U$. If no $K \in \mathcal{K}$ satisfies $K \subseteq U$, then the family $\{K \setminus U : K \in \mathcal{K}\}$ consists of nonempty closed sets and has the finite intersection property (by filteredness of $\mathcal{K}$). Fixing $K_0 \in \mathcal{K}$, compactness of $K_0$ gives a point $x \in K_0 \cap \bigcap_{K \in \mathcal{K}} (K \setminus U) = (\bigcap \mathcal{K}) \setminus U$, contradicting $\bigcap \mathcal{K} \subseteq U$. $\blacksquare$
