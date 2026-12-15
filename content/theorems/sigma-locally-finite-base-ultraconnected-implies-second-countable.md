---
name: Ultraconnected spaces with a σ-locally finite base are second countable
kind: implication
hypotheses: [sigma-locally-finite-base, ultraconnected]
conclusion: second-countable
status: lean
lean: TopologyByExample.LocalBaseBounds.secondCountable
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) space with a [σ-locally finite base](../properties/sigma-locally-finite-base.md) is [second countable](../properties/second-countable.md).

## Proof

Let $\mathcal{B} = \bigcup_n \mathcal{B}_n$ be a base with each $\mathcal{B}_n$ locally finite. If $X$ is empty it is second countable; otherwise fix $p \in X$. We show that $\mathcal{B}$ has only countably many nonempty members, which then form a countable base.

Let $\mathcal{P}$ be the set of members of $\mathcal{B}$ containing $p$. A locally finite family has only finitely many members containing a given point, so $\mathcal{P}$ is countable.

Let $s \in \mathcal{B}_n$ be nonempty, with $y \in s$. Since $X$ is [ultraconnected](../properties/ultraconnected.md), some point $z$ lies in $\overline{\{p\}} \cap \overline{\{y\}}$. As $\mathcal{B}_n$ is locally finite, $z$ has a neighbourhood meeting only finitely many members of $\mathcal{B}_n$, and it contains some $u \in \mathcal{B}$ with $z \in u$. The open set $u$ contains $z$, a point of the closures of $\{p\}$ and of $\{y\}$, so $p \in u$ and $y \in u$. Hence $u \in \mathcal{P}$, $u$ meets only finitely many members of $\mathcal{B}_n$, and $u$ meets $s$.

So every nonempty member of $\mathcal{B}_n$ meets some $u \in \mathcal{P}$ that meets only finitely many members of $\mathcal{B}_n$. For each $n$ and each of the countably many $u \in \mathcal{P}$ there are only finitely many such members, so $\mathcal{B}_n$ has countably many nonempty members, and so does $\mathcal{B}$. $\blacksquare$
