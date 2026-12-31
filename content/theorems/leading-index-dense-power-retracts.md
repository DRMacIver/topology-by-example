---
name: 'Lifting retracts of the label square into dense subspaces of powers'
kind: general
concerns:
  properties: [countable, t1, almost-discrete, homogeneous]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Leading.dense_power_section
---
## Statement

Let $G$ be a [leading-index group](../families/leading-index-groups/index.md)
with [$T_1$](../properties/t1.md) label space $X$ and root $r$.
Suppose a countable $T_1$ space $Z$ is a retract of $X^2$ via
continuous maps
$$
z\longmapsto (u(z),v(z)),\qquad g:X^2\longrightarrow Z
$$
with $g(u(z),v(z))=z$. Suppose all points of $Z$ other than $o$
are isolated and
$$
u^{-1}(\{r\})=v^{-1}(\{r\})=\{o\}.
$$

Let $I$ be countable with at least two elements, $D$ dense in $G^I$
and $a\in D$. Then $Z$ is a retract of $D$ with $o$ mapped to $a$.

## Proof

Fix distinct coordinates $i,j\in I$. Prescribe $u$ on coordinate $i$
and $v$ on all the others. Use the
[continuous choice of labels](leading-index-dense-power-lifts.md)
with $F=\{i,j\}$ to obtain a continuous map $s:Z\to D$ with
$s(o)=a$. The labels of $s(z)$ relative to $a$ in the chosen two
coordinates are exactly $u(z),v(z)$.

Reading the labels in those coordinates gives a continuous map
$D\to X^2$. Indeed, at the centre of each coordinate the inverse image
of a neighbourhood $U$ of $r$ contains the corresponding basic
neighbourhood. Elsewhere the label is locally constant by the
[finite prefix argument](../families/leading-index-groups/values/zero-dimensional.md).
Following this map by $g$ gives a continuous left inverse of $s$.
$\blacksquare$
