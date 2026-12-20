---
value: false
status: lean
lean: TopologyByExample.SplitCompactum.not_pseudo
---
The set $N$ is [dense](countable-pi-weight.md) and omits the image of
any free ultrafilter. We show that $N$ is radially closed.

No ordinary sequence in $N$ converges to a point of $R$. A finite range
is closed since $K$ is [Hausdorff](t2.md). For an infinite range let
$B=\{n:p_n\text{ occurs in the sequence}\}$. Some $C_A$ splits $B$
by construction, so the $A$-coordinate takes both values infinitely often
and cannot converge.

If a transfinite sequence in $N$ converged to a point of $R$, then each
$p_n$ would be absent beyond some index, since its complement is open.
These countably many indices cannot have an upper bound, which would
leave no possible value for the terms beyond it. Their successive finite
maxima therefore give a cofinal ordinary sequence of indices, contradicting
the preceding argument. $\blacksquare$
