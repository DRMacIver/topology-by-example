---
name: 'Dense subspaces of countable powers of leading-index groups have the fan tightness of the full power'
kind: general
concerns:
  properties: [countable, t1, countable-fan-tightness, countable-strong-fan-tightness]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Leading.dense_power_fan_iff
---
## Statement

Let $G$ be a [leading-index group](../families/leading-index-groups/index.md)
with [$T_1$](../properties/t1.md) label space $X$ and root $r$.
For any countable $I$ and dense $D\subseteq G^I$, the space $D$
has [countable fan tightness](../properties/countable-fan-tightness.md)
if and only if $G^I$ does. The same holds for
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Both properties are [hereditary](fan-tightness-hereditary.md).
For the converse suppose $I$ is nonempty and $r$ is nonisolated.
The empty product is a singleton, and for an isolated root the group
is discrete, so its countable powers are
[first countable](countable-power-first-countable.md) and satisfy
[even the strong form](first-countable-implies-countable-strong-fan-tightness.md).

Let $x\in\overline{A_n}$ in $G^I$ for all $n$, and fix $a\in D$.
The *mark* of a point $t$ of $G$ relative to a point $c$ is $r$ if $t=c$,
the label of the step from $c$ to $t$ if $t$ is above $c$, and $e(0)$
otherwise. The marks near $r$
[determine the neighbourhoods of $c$](leading-index-power-coordinates.md).
Write $m_i(z)$ for the mark of $z_i$ relative to $x_i$, and $m'_i(y)$
for the mark of $y_i$ relative to $a_i$. Choose increasing finite sets $L_n$ covering $I$.
Let $B_n$ consist of the points $y\in D\setminus\{a\}$ for which
some $z\in A_n$ satisfies
$$
 i\in L_n,\quad m_i(z)\ne r
 \quad\Longrightarrow\quad m'_i(y)=m_i(z).
$$

We claim that $a\in\overline{B_n}$. A basic test at $a$ requires
$m'_i(y)\in U_i$ for $i$ in a finite set $F$, with each $U_i$ a
neighbourhood of $r$. Choose $z\in A_n$ with $m_i(z)\in U_i$ on
$F$. Prescribe upward steps of $y$ from $a$ on $F\cup L_n$.
Use label $m_i(z)$ when this differs from $r$. Otherwise use any
nonroot label in $U_i$ on $F$ or any nonroot label off $F$.
These conditions give a nonempty open cylinder, which meets $D$
away from $a$ by density and
[the absence of isolated points](../families/leading-index-groups/results/no-isolated.md).
This proves the claim.

Make the required finite selections from the $B_n$ so their union
accumulates at $a$, taking one per row in the strong case. For each
selected $y$ choose a witnessing $z\in A_n$. Consider any basic test
at $x$ with finite coordinate set $F$ and root neighbourhoods $U_i$.
Choose $N$ so that $F\subseteq L_N$. The selected points from rows
$n<N$ form a finite set missing $a$, so the corresponding test at
$a$ is still met by some selected $y$ in a row $n\ge N$. Its witness
$z$ passes the test at $x$, since each mark is either $r$ or agrees
with the corresponding mark of $y$. Thus $x$ belongs to the closure
of the selected witnesses.
$\blacksquare$
