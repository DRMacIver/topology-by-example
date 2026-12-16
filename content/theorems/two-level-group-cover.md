---
name: 'A regular covering of a two-level space'
kind: general
concerns:
  properties: [alexandrov, locally-finite, finitely-generated-fundamental-group]
  spaces: [countable-two-level-space]
status: lean
lean: TopologyByExample.TwoTops.Cover.covering
---
## Statement

For a group $G$, let $X_G$ have points $a,b$ and $p_i$ for $i\in G$.
Declare $a,b$ isolated, with $\{p_i,a,b\}$ a least open neighbourhood
at $p_i$. Let $E_G$ have isolated points $a_g,b_g$ and further points
$p_{i,g}$ with least open neighbourhoods
$$\{p_{i,g},a_g,b_{gi}\},\qquad i,g\in G.$$
In both spaces the sets containing the indicated neighbourhood of each
of their points form a topology. Forgetting the last index defines
a covering $E_G\to X_G$ whose fibres are the orbits of a free action
of $G$ by left translation of that index.

## Proof

For either isolated point of $X_G$ the claim is immediate. The inverse
image of $\{p_i,a,b\}$ is the disjoint union, over $g$, of the displayed
three-point neighbourhoods. Indeed, $g\mapsto gi$ is a bijection.
Each of these neighbourhoods maps homeomorphically to $\{p_i,a,b\}$.
Left multiplication permutes the sheets, since $h(gi)=(hg)i$, and acts
freely and transitively on each fibre. $\blacksquare$
