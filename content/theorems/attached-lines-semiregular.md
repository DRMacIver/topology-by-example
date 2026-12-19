---
name: Attaching lines gives a semiregular space
kind: transfer
operator: attached-lines
clauses:
  - [result.semiregular]
status: lean
lean: TopologyByExample.AttachedLines.semiregular
---
## Statement

For every space $X$, the space with
[attached lines](../operators/attached-lines.md) $L(X)$ is
[semiregular](../properties/semiregular.md).

## Proof

Let $p\in U$ with $U$ open in $L(X)$. Write
$U_x=\{t:(x,t)\in U\}$ for the trace on the line at $x$,
and similarly for other sets. We find an open neighbourhood $V$ of
$p$ such that $\overline{V_x}\subseteq U_x$ for every $x$.

*Off the zero section.* If $p=(x,t)$ with $t\ne 0$, choose an open
interval about $t$ whose closure lies in $U_x\setminus\{0\}$.
Take this interval on the line at $x$ and no points on any other line.

*On the zero section.* For each $x$ such that $(x,0)\in U$, take an
open interval about $0$ whose closure lies in $U_x$. Use the empty
set on all remaining lines. The resulting set $V$ is open since it
has the same trace on the zero section as $U$.

For $t\ne 0$, if $(x,t)\in\overline V$ then $t\in\overline{V_x}$,
since every open interval about $t$ avoiding $0$ is open on its own
in $L(X)$. Thus the open trace of $\operatorname{int}\overline V$
on the line at $x$ lies in $\overline{V_x}$ except possibly at $0$.
The nonzero points are dense in this trace, so the entire trace lies
in $\overline{V_x}\subseteq U_x$. Hence
$\operatorname{int}\overline V\subseteq U$, as required by the
[neighbourhood criterion](../properties/semiregular.md). $\blacksquare$
