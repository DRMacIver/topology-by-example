---
value: false
status: lean
lean: TopologyByExample.OpenRationalAxis.not_cozeroComplemented
---
## Proof

The second coordinate is continuous, so $H=\{(x,y):y\ne0\}$ is a
cozero set. Every point outside $A$ has its usual neighbourhood base,
so lies in $\overline H$. A cozero set $V$ disjoint from $H$ must
therefore lie in $A$. If $H\cup V$ were dense it would meet $A$, so
$V$ would be nonempty.

Write $V=\{p:f(p)\ne0\}$ with $f$ continuous. Choose $p\in V$ and
$0<\varepsilon<|f(p)|$. Then $\{q:|f(q)|>\varepsilon\}$ is nonempty
and open and has closure in $V\subseteq A$. But
[no such set exists](quasi-regular.md). $\blacksquare$
