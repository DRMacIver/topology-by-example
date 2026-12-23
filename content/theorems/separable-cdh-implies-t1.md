---
name: Separable countable dense homogeneous spaces are T₁
kind: implication
hypotheses: [separable, countable-dense-homogeneous]
conclusion: t1
status: lean
lean: TopologyByExample.t1_of_separable_cdh
---
## Statement

Every [separable](../properties/separable.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space is [T₁](../properties/t1.md).

## Proof

Let $X$ be separable and countable dense homogeneous.

*Claim: every singleton in $X$ has finite closure.* Fix a countable dense subset $D \subseteq X$ and an injection $r \colon D \to \mathbb{N}$. Let
$$E = \{y \in D : \text{for every } z \in D \text{ with } y \in \overline{\{z\}},\ r(y) \le r(z)\}.$$
For any nonempty open set $U \subseteq X$, the intersection $U \cap D$ is nonempty; pick $y \in U \cap D$ minimising $r(y)$. If $z \in D$ satisfies $y \in \overline{\{z\}}$, then every open neighbourhood of $y$ contains $z$, so $z \in U \cap D$ and hence $r(y) \le r(z)$. Thus $y \in U \cap E$, showing that $E$ is a countable dense subset of $X$.

Suppose for contradiction that some $x \in X$ has infinite $\overline{\{x\}}$, and pick a countably infinite subset $S \subseteq \overline{\{x\}}$. Then $S \cup D \cup \{x\}$ is countable and dense, so countable dense homogeneity yields an autohomeomorphism $f$ of $X$ taking $S \cup D \cup \{x\}$ onto $E$. In particular, $f(x) \in E$ and $f(S) \subseteq E$. For every $y \in S$, continuity of $f$ gives $f(y) \in \overline{\{f(x)\}}$, and since $f(y), f(x) \in E$, we have $r(f(y)) \le r(f(x))$. This injects the infinite set $S$ into $\{0, 1, \dots, r(f(x))\}$, a contradiction.

Now let $x, y \in X$ with $y \in \overline{\{x\}}$. Take a countable dense set $D \subseteq X$ and put $E = \bigcup_{z \in D} \overline{\{z\}}$. By the claim, $E$ is countable and dense. Put $S = (D \setminus \{y\}) \cup \{x\}$. Every nonempty open set $U$ meets $D$ at some point $a$; if $a = y$ then $x \in U$ since $y \in \overline{\{x\}}$, so in either case $U$ meets $S$. Thus $S$ is countable and dense. Let $f$ be an autohomeomorphism taking $S$ onto $E$. Then $f(x) \in E$, so $f(x) \in \overline{\{z\}}$ for some $z \in D$. Since $f(y) \in \overline{\{f(x)\}} \subseteq \overline{\{z\}}$, we have $f(y) \in E = f(S)$, hence $y \in S$. By definition of $S$, this forces $y = x$. Therefore every singleton in $X$ is closed. $\blacksquare$
