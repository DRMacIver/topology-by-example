---
name: Concentration of a bounding scale
kind: general
status: lean
lean: TopologyByExample.ScaleSets.concentrated_withFiniteSupport
references:
- source: tsaban-2017-selection
  locator: Lemma 2.10
- source: tsaban-zdomskyy-2010-scales
  locator: Theorem 2.20
---
## Statement

For subsets $A,Q\subseteq2^{\mathbb N}$ and a cardinal $\kappa$, say that $A$ is *$\kappa$-concentrated on $Q$* if every open $U\subseteq2^{\mathbb N}$ containing $Q$ satisfies $|A\setminus U|<\kappa$.

Let $(f_\alpha)_{\alpha<\mathfrak b}$ be a [$\mathfrak b$-scale](bounding-scales.md), identify each function with its range in $2^{\mathbb N}$, and put
$$A=[\mathbb N]^{<\omega}\cup\{\operatorname{range}(f_\alpha):\alpha<\mathfrak b\}.$$
Then $A$ is $\mathfrak b$-concentrated on $Q=[\mathbb N]^{<\omega}$.

## Proof

Let $U$ be open and contain $Q$.
Its complement is compact and disjoint from $Q$, so the [compact support bound](compact-support-bounds.md) gives a function $g$ pointwise bounding the increasing enumerations of its members.
Choose $\alpha$ with $f_\alpha\not\leq^*g$, using unboundedness of the scale.
No $\operatorname{range}(f_\beta)$ with $\beta\geq\alpha$ can lie outside $U$.
Otherwise $f_\beta\leq g$ pointwise, while $f_\alpha\leq^*f_\beta$, contradicting the choice of $\alpha$.
Thus $A\setminus U$ contains only scale points with indices below $\alpha$, and has size less than $\mathfrak b$. $\blacksquare$
