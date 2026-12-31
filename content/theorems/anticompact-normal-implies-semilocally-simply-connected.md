---
name: Anticompact normal spaces are semilocally simply connected
kind: implication
hypotheses: [anticompact, normal]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.semilocallySimplyConnected_of_anticompact_of_normal
---
## Statement

Every [anticompact](../properties/anticompact.md) [normal](../properties/normal.md) space is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

Take any point $x \in X$ and any loop $p : [0,1] \to X$ based at $x$. Its image $F = p([0,1])$ is nonempty (it contains $x$), compact and hence finite, as well as connected. We first show that there exists a point $z \in X$ with $z \in \bigcap_{a \in F} \overline{\{a\}}$. Since $\{x\}$ is a nonempty subset of $F$ with $\overline{\{x\}}$ nonempty, we may choose a nonempty subset $S \subseteq F$ of maximum cardinality such that the closed set $K = \bigcap_{a \in S} \overline{\{a\}}$ is nonempty, and fix $z \in K$. If $S \neq F$, then the two nonempty closed sets
$$U = \bigcup_{a \in S} \overline{\{a\}} \qquad\text{and}\qquad V = \bigcup_{b \in F \setminus S} \overline{\{b\}}$$
cover $F$, so connectedness of $F$ yields a point $w \in F \cap U \cap V$. Then $w \in \overline{\{a_0\}} \cap \overline{\{b\}}$ for some $a_0 \in S$ and $b \in F \setminus S$. If $K$ and $\overline{\{b\}}$ were disjoint, normality would separate them by disjoint open sets $W_1 \supseteq K$ and $W_2 \supseteq \overline{\{b\}}$. Since $z \in K \subseteq W_1$ and $z \in \overline{\{a_0\}}$, we have $a_0 \in W_1$; since $w \in \overline{\{a_0\}} \cap \overline{\{b\}} \subseteq W_2$, we also have $a_0 \in W_2$, contradicting $W_1 \cap W_2 = \emptyset$. Therefore $K \cap \overline{\{b\}} \neq \emptyset$, contradicting the maximality of $S$. Hence $S = F$, giving $z \in \bigcap_{a \in F} \overline{\{a\}}$.

Reparametrise $p$ to a homotopic loop $p'$ based at $x$ that equals $x$ on $[0, 1/2] \cup [3/4, 1]$ and still takes values in $F$. Define $q : [0,1] \to X$ to be $z$ on $[1/2, 3/4]$ and $x$ elsewhere. Since $z \in \overline{\{a\}}$ for every $a \in F$, every open neighbourhood of $z$ contains all of $F$, so both the step homotopy from $p'$ to $q$ (switching values on $[1/2, 1] \times [1/2, 3/4]$) and the step homotopy from $q$ to the constant loop at $x$ (switching on $[0, 1/2] \times [1/2, 3/4]$) are continuous. Thus $p$ is nullhomotopic in the open neighbourhood $X$ of $x$. $\blacksquare$
