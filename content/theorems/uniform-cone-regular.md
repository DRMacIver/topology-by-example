---
name: Uniform-height cones preserve regularity
kind: transfer
operator: uniform-cone
rule: all-implies
property: regular
lean: instance
status: lean
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over a [regular](../properties/regular.md) space is regular.

## Proof

We show that every point of $C_u(X)$ has a neighbourhood base of closed sets. At the apex $v$, any open neighbourhood contains $\{v\} \cup (X \times (0, \varepsilon))$ for some $\varepsilon > 0$; this contains the closed neighbourhood $\{v\} \cup (X \times (0, \varepsilon/2]) = h^{-1}([0, \varepsilon/2])$ of $v$, which is closed because the height function $h$ is continuous.

At a positive-height point $(x, t) \in X \times (0, 1]$, any open neighbourhood contains a product $U \times J$ where $U \subseteq X$ is an open neighbourhood of $x$ and $J$ is an open neighbourhood of $t$ in $(0, 1]$ bounded away from $0$. By regularity of $X$ and $(0, 1]$, choose a closed neighbourhood $F$ of $x$ in $X$ with $F \subseteq U$ and a closed interval $[c, d] \subseteq J$ with $c > 0$ that is a neighbourhood of $t$ in $(0, 1]$. Then $F \times [c, d]$ is a neighbourhood of $(x, t)$ contained in $U \times J$. It is closed in $C_u(X)$ because its complement in $X \times (0, 1]$ is open and its complement contains the open strip $\{v\} \cup (X \times (0, c))$ around $v$. $\blacksquare$
