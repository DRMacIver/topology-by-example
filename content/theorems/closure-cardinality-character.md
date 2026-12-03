---
name: Closure cardinality from local character
kind: general
status: lean
lean: TopologyByExample.CardinalFunctions.cardinal_closure_le_power
references:
  - {source: juhasz-1980-cardinal, locator: '§2, cardinal bounds involving local bases', note: 'The proof here uses nets indexed by finite subsets of the character bound.'}
---
## Statement

Let $S$ be a subset of a [Hausdorff](../properties/t2.md) space $X$, and let $\kappa$ be an infinite cardinal. If the [local character](local-character-bases.md) of every point of $\overline{S}$ is at most $\kappa$, then
$$|\overline{S}| \le |S|^\kappa.$$

## Proof

If $S$ is empty, then $\overline{S} = \emptyset$ and the inequality holds. Otherwise, for each $x \in \overline{S}$ choose a local base $(U_i^x)_{i < \kappa}$ at $x$, repeating members if necessary. For each finite subset $a \subseteq \kappa$, choose a point $f_x(a) \in S \cap \bigcap_{i \in a} U_i^x$; such a point exists because the finite intersection is a neighbourhood of $x \in \overline{S}$ (and $S$ is nonempty when $a = \emptyset$).

Order the set $[\kappa]^{<\omega}$ of finite subsets of $\kappa$ by inclusion. Then the net $f_x$ converges to $x$: for any neighbourhood $V$ of $x$, choose $i < \kappa$ with $U_i^x \subseteq V$; every finite $a \subseteq \kappa$ containing $i$ then satisfies $f_x(a) \in U_i^x \subseteq V$. Because $X$ is Hausdorff, a net has at most one limit, so the map $x \mapsto f_x$ is injective. Since $\kappa$ is infinite, $|[\kappa]^{<\omega}| = \kappa$, giving at most $|S|^\kappa$ functions $[\kappa]^{<\omega} \to S$ and hence $|\overline{S}| \le |S|^\kappa$. $\blacksquare$
