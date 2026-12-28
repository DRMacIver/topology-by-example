---
name: 'Hereditary normality and the cube of a compact Hausdorff space'
kind: general
concerns: {properties: [compact, t2, metrizable, completely-normal]}
status: lean
lean: TopologyByExample.SplitPower.not_complete
---
## Statement

Let $X$ be a compact Hausdorff space that is
[not metrizable](../properties/metrizable.md). If $I$ has at least
three elements then $X^I$ is not
[completely normal](../properties/completely-normal.md).

## Proof

It suffices to treat $X^2\times X$, since repeating coordinates
embeds this cube in $X^I$ and
[complete normality passes to subspaces](subspace-completely-normal.md).
The factor $X$ is infinite. Choose a countably infinite subset,
a limit point $p$ of it by compactness, and delete $p$ from the
subset to obtain a countable set $D$ with $p\in\overline D\setminus D$.

Write $\Delta$ for the diagonal in $X^2$. The sets
$\Delta\times D$ and $(X^2\setminus\Delta)\times\{p\}$ are
separated, since neither meets the closure of the other. If
the cube were completely normal, take disjoint open
neighbourhoods $U,V$ of these sets. For each $d\in D$ the
section $U_d=\{x\in X^2:(x,d)\in U\}$ is open and contains
$\Delta$. For each $x\notin\Delta$, the neighbourhood $V$ of
$(x,p)$ contains $(x,d)$ for some $d\in D$, so $x\notin U_d$.
This makes $\Delta$ a $G_\delta$, contrary to
[Šneider’s theorem](sneider-compact-t2-gdelta-diagonal-metrizable.md). $\blacksquare$
