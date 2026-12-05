---
name: Separable regular spaces have weight at most $\mathfrak{c}$
kind: implication
hypotheses:
- separable
- regular
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.separable_regular_weightAtMostContinuum
---
## Statement

Every [separable](../properties/separable.md) [regular](../properties/regular.md) space has [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md).

## Proof

Let $D \subseteq X$ be countable and dense. For every open set $U$ and $x \in U$, regularity gives an open neighbourhood $V$ of $x$ with $\overline{V} \subseteq U$. Since $D$ is dense and $V$ is open, $\overline{V \cap D} = \overline{V}$, so $x \in \operatorname{int}(\overline{V \cap D}) \subseteq \overline{V} \subseteq U$. Hence $\{\operatorname{int}(\overline{S}) : S \subseteq D\}$ is a basis of cardinality at most $|\mathcal{P}(D)| \le 2^{\aleph_0} = \mathfrak{c}$. $\blacksquare$
