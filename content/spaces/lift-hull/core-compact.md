---
value: true
status: lean
lean: instance
---
Given $x\in U(a,L,P)$, choose $h(x)<b<\min(a,1)$. We show
$U(b,L,P)\ll U(a,L,P)$ using the
[ultrafilter test](../../theorems/way-below-open-ultrafilter.md).

Let $p$ be a free ultrafilter containing $U(b,L,P)$.
Choose a rational $q$ between $b$ and $\min(a,1)$. Among the
[distinct limits of $p$ at height $q$](results/higher-limits.md),
take one outside $P$ and every $A\in L$. This is possible since
only countably many points have been forbidden at this step.
The chosen limit belongs to no $D(A)$ for $A\in L$, because
$p$ misses all the corresponding hulls. Thus it lies in $U(a,L,P)$.
Shrinking a basic neighbourhood in this way works inside every open
neighbourhood of $x$. $\blacksquare$
