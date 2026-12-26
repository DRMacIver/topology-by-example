---
name: "Attaching lines and the D-space property"
kind: transfer
operator: attached-lines
rule: iff-all
property: van-douwen-d-space
status: lean
lean: TopologyByExample.AttachedLines.vanDouwenDSpace_iff
---
## Statement

The space $L(X)$ with [attached lines](../operators/attached-lines.md)
is a [D-space](../properties/van-douwen-d-space.md) if and only if $X$ is.

## Proof

*If $X$ is a D-space.* Let $N$ be a neighbourhood
assignment on $L(X)$. Restrict to the zero section and take a closed
discrete kernel $D$ there. Put $U=\bigcup_{d\in D}N(d)$.
This open set contains the entire zero section.

On each line use the trace of $N$ at nonzero heights and the trace
of $U$ at zero. The real line is a
[D-space](second-countable-t1-implies-van-douwen-d-space.md).
Choose a closed discrete kernel on each line. Keep its nonzero points
and add them to $D$. The assigned sets cover, since the discarded
origins were used only to cover points of $U$.

Every subset of the resulting kernel has closed trace on the zero
section and on each line. On a line its trace lies in the union of
the line kernel with the origin, a closed discrete set. The two
closed-trace tests give closedness in $L(X)$, so the kernel is closed
discrete.

*If $L(X)$ is a D-space.* The [zero section](attached-lines-zero-section.md) is closed, so the
conclusion follows by [closed heredity](closed-subspace-van-douwen-d-space.md). $\blacksquare$
