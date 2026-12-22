---
value: false
status: lean
lean: TopologyByExample.SemilatticeSeedCompletions.cofinitePowerSetReals_not_weightAtMostContinuum
---
Suppose $\mathcal{B}$ is a base of cardinality at most $\mathfrak{c}$, and let $\mathcal{B}_+$ be the family of nonempty sets in $\mathcal{B}$. Since the space is $T_1$ and nontrivial, for every point $x$ there is a distinct point $y$ and some $U \in \mathcal{B}_+$ with $y \in U \subseteq X \setminus \{x\}$, so $x \in X \setminus U$. Each complement $X \setminus U$ ($U \in \mathcal{B}_+$) is finite, so $X = \bigcup_{U \in \mathcal{B}_+} (X \setminus U)$ has cardinality at most $|\mathcal{B}_+| \cdot \aleph_0 \le \mathfrak{c} \cdot \aleph_0 = \mathfrak{c}$. This contradicts $|X| = |\mathcal{P}(\mathbb{R})| = 2^{\mathfrak{c}} > \mathfrak{c}$. $\blacksquare$
