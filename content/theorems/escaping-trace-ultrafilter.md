---
name: 'An ultrafilter test for complete developments'
kind: general
concerns:
  properties: [developable]
status: lean
lean: TopologyByExample.EscapingTraces.IsCompleteDevelopment.converges
---
## Statement

A *complete development* of $X$ is a [development](../properties/developable.md)
$(\mathcal G_n)$ with the following additional property.
If $C_n$ are decreasing nonempty closed sets with each $C_n$ inside
some member of $\mathcal G_n$, then $\bigcap_n C_n$ is nonempty.

Given a complete development, an ultrafilter $p$ on $X$ converges
provided that for each $n$ some $V_n\in p$ has closure inside a
member $U_n$ of $\mathcal G_n$.

## Proof

Put $C_n=\overline{\bigcap_{m\le n} V_m}$.
These closed sets decrease, are nonempty by the filter property
and lie in $U_n$. Completeness gives $x\in\bigcap_n C_n$.
The star of $x$ at level $n$ contains $U_n$, which belongs to $p$.
Since these stars form a neighbourhood base, $p$ converges to $x$. $\blacksquare$
