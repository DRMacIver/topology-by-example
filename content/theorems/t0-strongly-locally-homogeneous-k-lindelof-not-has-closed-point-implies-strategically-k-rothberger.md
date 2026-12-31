---
name: T₀ strongly locally homogeneous k-Lindelöf spaces without closed points are strategically k-Rothberger
kind: implication
hypotheses:
  - t0
  - strongly-locally-homogeneous
  - k-lindelof
  - ~has-closed-point
conclusion: strategically-k-rothberger
status: lean
lean: TopologyByExample.winsCompactOneHistory_of_t0_slh_kLindelof_not_hasClosedPoint
lean_proof: "@TopologyByExample.winsCompactOneHistory_of_t0_slh_kLindelof_not_hasClosedPoint _ _ inferInstance inferInstance h3 h4"
---
## Statement

Every [T₀](../properties/t0.md), [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md), [$k$-Lindelöf](../properties/k-lindelof.md) space with [no closed point](../properties/has-closed-point.md) is [strategically $k$-Rothberger](../properties/strategically-k-rothberger.md).

## Proof

If $X$ is empty, then there are no $k$-covers of $X$ (since the empty set equals $X$ and is excluded from a $k$-cover), so the second player wins vacuously. Assume therefore that $X$ is nonempty.

Write $x \le y$ for the reverse of the [specialisation order](../glossary/specialisation-preorder.md) ($y \in \overline{\{x\}}$, equivalently that every open neighbourhood of $y$ contains $x$). Because $X$ is T₀, $\le$ is a partial order. Because $X$ has no closed point, for every $x \in X$ there exists $z \ne x$ with $z \in \overline{\{x\}}$.

For each $z \in X$, set $L(z) = \{w \in X : z \in \overline{\{w\}}\}$. Then $L(z)$ is compact: any open cover of $L(z)$ contains a set $O$ with $z \in O$, and by definition of the specialisation order every $w \in L(z)$ belongs to $O$.

We show that every $x \in X$ lies in $\operatorname{int}(L(z))$ for some $z \in X$. Pick $z \ne x$ with $z \in \overline{\{x\}}$. By T₀, $x \notin \overline{\{z\}}$, so $W = X \setminus \overline{\{z\}}$ is an open neighbourhood of $x$. By strong local homogeneity, there exists an open set $U$ with $x \in U \subseteq W$ (in particular $z \notin U$) such that for every $b \in U$ there is an autohomeomorphism $h$ of $X$ with $h(x) = b$ and $h$ equal to the identity outside $U$ (so $h(z) = z$). By continuity of $h$, we have $z = h(z) \in h(\overline{\{x\}}) \subseteq \overline{\{h(x)\}} = \overline{\{b\}}$, so $b \in L(z)$. Thus $x \in U \subseteq \operatorname{int}(L(z))$.

Next, for every finite subset $F \subseteq X$, the union $\bigcup_{z \in F} L(z)$ is a proper subset of $X$. If $F = \emptyset$, this holds because $X$ is nonempty. Otherwise, let $m \in F$ be a maximal element of $F$ under $\le$ (no $z \in F \setminus \{m\}$ satisfies $m \le z$), and choose $y \ne m$ with $y \in \overline{\{m\}}$. If $y \in L(z)$ for some $z \in F$, then $z \in \overline{\{y\}} \subseteq \overline{\{m\}}$, so $m \le z$; by maximality of $m$ in $F$, $z = m$, giving both $m \in \overline{\{y\}}$ and $y \in \overline{\{m\}}$, contradicting T₀.

Now consider the family $\mathcal{U} = \{\bigcup_{z \in F} \operatorname{int}(L(z)) : F \subseteq X \text{ finite}\}$. It is nonempty (taking $F = \emptyset$), consists of proper open subsets of $X$, and covers every compact subset $K \subseteq X$ (since $\{\operatorname{int}(L(z)) : z \in X\}$ is an open cover of $X$ and thus admits a finite subcover of $K$). Hence $\mathcal{U}$ is a $k$-cover of $X$.

By $k$-Lindelöfness, $\mathcal{U}$ has a countable $k$-subcover, which is nonempty (it must contain a set covering $\emptyset$); enumerate it (with repetitions if finite) as $(v_n)_{n \in \mathbb{N}}$, where $v_n = \bigcup_{z \in F_n} \operatorname{int}(L(z))$ for a finite set $F_n \subseteq X$. Set $K_n = \bigcup_{z \in F_n} L(z)$. Each $K_n$ is a finite union of compact sets and hence compact, and every compact subset $C \subseteq X$ is contained in some $v_n \subseteq K_n$. On turn $n$, given a $k$-cover $\mathcal{U}_n$ of $X$, the second player selects a member $U_n \in \mathcal{U}_n$ containing $K_n$. Every compact subset $C \subseteq X$ lies in some $K_n \subseteq U_n$, so $\{U_n : n \in \mathbb{N}\}$ is a $k$-cover of $X$, and the second player wins (without even consulting prior moves). $\blacksquare$
