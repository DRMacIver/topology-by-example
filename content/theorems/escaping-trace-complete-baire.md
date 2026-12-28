---
name: 'The Baire property from a complete development'
kind: general
concerns:
  properties: [regular, developable, baire]
status: lean
lean: TopologyByExample.EscapingTraces.IsCompleteDevelopment.baire
---
## Statement

A [regular](../properties/regular.md) space with a
[complete development](escaping-trace-ultrafilter.md) is
[Baire](../properties/baire.md).

## Proof

Let $D_n$ be dense open sets. Starting with any nonempty open $V_0$,
choose $x_n\in V_n\cap D_n$ and a level $n$ cover member $U_n$
through $x_n$. By regularity there is an open $V_{n+1}$ through
$x_n$ with closure in $V_n\cap D_n\cap U_n$.
Completeness gives a point in every $\overline{V_{n+1}}$.
It belongs to $V_0\cap\bigcap_n D_n$, proving density. $\blacksquare$
