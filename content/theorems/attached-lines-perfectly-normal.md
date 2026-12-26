---
name: "Perfect normality after attaching lines"
kind: transfer
operator: attached-lines
rule: iff-all
property: perfectly-normal
status: lean
lean: TopologyByExample.AttachedLines.perfectlyNormalSpace_iff
---
## Statement

The space $L(X)$ with [attached lines](../operators/attached-lines.md)
is [perfectly normal](../properties/perfectly-normal.md) if and only if $X$ is.

## Proof

*If $X$ is perfectly normal.* [Normality passes to the attachment](attached-lines-normal.md).
For a closed $F\subseteq L(X)$, write its trace on the zero section as
$\bigcap_n W_n$ with $W_n$ open in $X$. On the line at $x$, write the
trace enlarged by the origin as $\bigcap_n U_{x,n}$ with $U_{x,n}$ open
in $\mathbb R$.

Take the set $V_n$ with trace $U_{x,n}$ on each line, deleting its
origin exactly when $x\notin W_n$. Its line traces are open, and its
zero-section trace is $W_n$, so $V_n$ is open. Now $F=\bigcap_n V_n$.

*If $L(X)$ is perfectly normal.* Perfect normality passes to the zero section by heredity. $\blacksquare$
