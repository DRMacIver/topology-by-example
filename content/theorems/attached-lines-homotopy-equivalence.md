---
name: 'Attaching lines preserves homotopy type'
kind: general
concerns:
  operators: [attached-lines]
status: lean
lean: TopologyByExample.AttachedLines.homotopyEquiv
---
## Statement

Every space $X$ is homotopy equivalent to its space with
[attached lines](../operators/attached-lines.md) $L(X)$.

## Proof

Use the [zero section](attached-lines-zero-section.md) $i(x)=(x,0)$
and the projection $r(x,t)=x$. We have $ri=1_X$. The formula
$H((x,t),s)=(x,st)$ gives a homotopy from $ir$ to the identity on $L(X)$.

To check continuity, give $C([0,1],L(X))$ the compact-open topology.
The map sending $(x,t)$ to the path $s\mapsto (x,st)$ is continuous
on the zero section and on each line, since on these pieces the
corresponding maps of two variables are continuous. It is therefore
continuous on $L(X)$ by the definition of its topology. Evaluation is
continuous because the interval is locally compact Hausdorff, proving
continuity of $H$. $\blacksquare$
