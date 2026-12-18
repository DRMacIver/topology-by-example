---
name: Regular open sets in a double lower Vietoris extension
kind: transfer
operator: double-lower
clauses:
  - [result.semiregular]
status: lean
lean: TopologyByExample.DoubleLower.semiregular
---
## Statement

Every [double lower Vietoris extension](../operators/double-lower.md)
is semiregular.

## Proof

Write $f:X\to Y$ for the embedding into a sheet. Each sheet is
[semiregular](private-extension-basis.md). Since each is open, taking
the trace there commutes with closure and interior.

A regular open set in one sheet is regular open in the extension.
Indeed its closure misses the other sheet, so the interior of its
closure contains no base point. These sets give a basis off the base.

At a base point $x$ consider a neighbourhood with open traces
$U,V_0,V_1$. Write $U=f^{-1}(T)$ for $T$ open in $Y$. Choose a regular
open neighbourhood $V$ of $f(x)$ inside $T\cap V_0\cap V_1$.
Use $V$ on each sheet and $f^{-1}(V)$ on the base. This gives an open
neighbourhood inside the original one. The interior of its closure
still has trace $V$ on each sheet, so its base trace is contained in
$f^{-1}(V)$. This proves regular openness. $\blacksquare$
