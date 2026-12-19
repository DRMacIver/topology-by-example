---
name: Attached lines with a common endpoint over the rationals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RationalTails.Space
  module: TopologyByExample.Spaces.RationalTails
forms:
  subject: the attached lines with a common endpoint over the rationals
---
## Definition

Start with the space $Y=L(\mathbb{R})$ obtained by
[attaching a line](../../operators/attached-lines.md) at every point
of the real line. Write $L_x=\{x\}\times\mathbb{R}$ for the line at
$x$, with origin $(x,0)$. The zero section consists of all these
origins.

Adjoin a point $p$ to obtain $X$. A set $U\subseteq X$ is open if
$U\cap Y$ is open in $Y$ and, whenever $p\in U$, both of the following
conditions hold.

* There is a dense open set $W\subseteq\mathbb{R}$ such that
  $L_x\subseteq U$ for every $x\in W$.
* For every rational $r$ there is a real $c_r$ such that
  $\{r\}\times(c_r,\infty)\subseteq U$.

These conditions are preserved by finite intersections since finite
intersections of dense open sets are dense and one can take the
maximum of finitely many bounds on each rational line. An arbitrary
union containing $p$ inherits the two conditions from any member
containing $p$.

## Description

The space is [semi-Hausdorff](semi-hausdorff.md) and
[$k_2$-Hausdorff](k2-hausdorff.md), and has
[unique sequential limits](unique-sequential-limits.md). It is
[locally injectively path connected](locally-injectively-path-connected.md).
The distinction between an injective path and an arc occurs at $p$.
Every neighbourhood of $p$ contains an origin over an irrational
number, and [no arc joins such an origin to $p$](locally-arc-connected.md).
