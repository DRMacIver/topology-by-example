---
name: Layered pairings on dense subspaces
kind: general
status: lean
lean: TopologyByExample.LayeredPairing.exists_dense
---
## Statement

Let $X$ be a nonempty regular Hausdorff space without isolated points. Suppose that the following conditions hold.

- $|X|=2^{\mathfrak c}$, and $X$ has a base with at most $\mathfrak c$ elements.
- The space $X$ is not [countably tight](../properties/countable-tightness.md).
- For any injective sequences $a,b:\mathbb N\to X$ and any set $F\subseteq X$ with $|F|<2^{\mathfrak c}$ there is a [free ultrafilter](../glossary/filter-and-ultrafilter.md) on $\mathbb N$ along which $a$ and $b$ converge to points of $X\setminus F$.

Let $P$ be a countable set, let $o\in P$, and let $\kappa$ be one of the cardinals $\mathfrak c$ and $2^{\mathfrak c}$. Then there are a dense subspace $Y$ of $X$ with $|Y|=\kappa$ and a [layered pairing](../glossary/layered-pairing.md) $(\sigma,\ell)$ of $Y$ with labels in $P$ for which the following holds. There are a set $A\subseteq Y$ and a point $x\in\overline A$ such that $x$ is not in the closure of any countable subset of $A$, and $\sigma(y)=y$ and $\ell(y)=o$ for all $y\in A\cup\{x\}$. The closures are taken in $Y$.

## Proof

Fix a base $\mathcal W$ of $X$ with $|\mathcal W|\le\mathfrak c$. Since $X$ is not countably tight, there are $E\subseteq X$ and $x\in\overline E$ such that $x$ is not in the closure of a countable subset of $E$. Let $H$ be the union of the closures of all countable subsets of $E$. A countable subset of $H$ is contained in the closure of a countable subset of $E$. So $H$ contains the closures of its countable subsets, and $x\in\overline H\setminus H$. Choose a point of $W\cap H$ for every $W\in\mathcal W$ that meets $H$, and let $A$ be the set of these points. Then $|A|\le\mathfrak c$ and $x\in\overline A$, but the closure of a countable subset of $A$ is contained in $H$ and does not contain $x$.

By the [existence theorem](layered-pairing-existence.md) there is a layered pairing of $X$ for which all points of $A\cup\{x\}$ are fixed and have the label $o$. For $\kappa=2^{\mathfrak c}$ let $Y=X$. For $\kappa=\mathfrak c$ let $D$ be the union of $A\cup\{x\}$, a set of $\mathfrak c$ points and a set that contains a point of every nonempty member of $\mathcal W$. Then $|D|=\mathfrak c$ and $D$ is dense. There is a set $Y\supseteq D$ with $|Y|=\mathfrak c$ [on which the layered pairing induces a layered pairing](layered-pairing-small-subspaces.md). In the subspace $Y$ the point $x$ is still in the closure of $A$ but not in the closure of a countable subset of $A$. $\blacksquare$
