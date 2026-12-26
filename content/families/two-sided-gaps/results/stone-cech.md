---
name: The Stone–Čech remainder
order: 7
status: lean
lean: TopologyByExample.TwoSidedGap.Data.stoneCech_remainder_iff
---
## Statement

The Stone–Čech remainder $\beta X\setminus X$ has exactly one point if
and only if the layers capture every infinite subset of $\mathbb N$.

## Proof

*If the layers capture every infinite set.* The space is
[$T_1$](../values/t1.md) and [zero-dimensional](../values/zero-dimensional.md),
hence [completely regular](../../../theorems/zero-dimensional-implies-completely-regular.md).
Apply the result on [Hausdorff compactifications](remainders.md) to $\beta X$.

*If the remainder has one point.* Failure of [capture](capture.md) gives
an infinite closed set $D$ of isolated natural points. The two clopen
sets $D$ and $X\setminus D$ are both noncompact. The former is infinite
discrete, and the latter contains a [closed copy of $\omega_1$](ordinal-sides.md).
Each closure in $\beta X$ therefore meets the remainder, since otherwise
that piece would itself be compact. The characteristic function of $D$
extends continuously to $\beta X$ with values in $\{0,1\}$. The two closures
lie in different fibres, contradicting the assumption that the remainder
has one point. $\blacksquare$
