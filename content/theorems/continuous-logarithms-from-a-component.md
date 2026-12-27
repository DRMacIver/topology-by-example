---
name: Continuous logarithms from a component containing the branch cut preimage
kind: general
concerns:
  properties: [compact, connected, t2]
status: lean
lean: TopologyByExample.HasContinuousLog.of_component
---
## Statement

Let $C$ be a connected component of a compact Hausdorff space $X$,
and let $f:X\to\mathbb C$ be continuous. Suppose $f$ avoids the
nonpositive real axis outside $C$ and has a continuous logarithm
on $C$. Then $f$ has a continuous logarithm on $X$.

## Proof

The component is closed and $X$ is
[normal](compact-t2-implies-normal.md). By the Tietze extension
theorem, extend the real and imaginary parts of the given logarithm
to obtain a continuous function $u:X\to\mathbb C$. The ratio
$f/\exp u$ equals $1$ on $C$, so it takes values in the right open
half-plane on a neighbourhood $U$ of $C$.

The component $C$ is the
[intersection of the clopen neighbourhoods](compact-t2-component-quasi-component.md)
of any of its points. Taking $U$ open, compactness of $X\setminus U$
gives a finite intersection $A$ of these neighbourhoods with
$C\subseteq A\subseteq U$. Use the logarithm
$u+\operatorname{Log}(f/\exp u)$ on $A$ and $\operatorname{Log} f$
on its complement, with $\operatorname{Log}$ the principal
logarithm. Both pieces are clopen, so the resulting logarithm is
continuous. $\blacksquare$
