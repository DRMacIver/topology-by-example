---
name: 'Rational translates of a set of positive outer measure'
kind: general
concerns:
  properties: [separable, density-at-most-c]
status: lean
lean: TopologyByExample.MeasureInterval.saturation_dense
---
## Statement

Let $A\subseteq\mathbb R$ have positive outer measure.
Then $A+\mathbb Q$ meets every Lebesgue measurable set of positive measure.
Consequently, in the [measure refinement](measure-traces-closures.md)
$X$ of a Lebesgue measurable set of finite measure,
$X\cap(A+\mathbb Q)$ is dense.

## Proof

Let $B$ be a measurable set of positive measure and put
$C=B+\mathbb Q$. Suppose $C^c$ had positive measure. By Fubini's
theorem there is a $t$ for which $F=\{y\in C^c:t+y\in C\}$ has
positive measure. By Steinhaus's theorem $F-F$ contains a
neighbourhood of zero, so $C-C^c\supseteq t+(F-F)$ contains an
interval. But $C-C^c$ contains no rational, since $C$ is invariant
under rational translations.
Thus $C$ is conull. Some $a\in A$ belongs to $C$, say $a=b+q$
with $b\in B$ and $q\in\mathbb Q$. Then $b\in B\cap(A+\mathbb Q)$.

In the refinement every nonempty open set is
[measurable on the line](measure-traces-measurable-subspaces.md)
and has [positive measure](measure-traces-null.md).
Apply the first part to each such open set. $\blacksquare$
