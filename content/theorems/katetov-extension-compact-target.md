---
name: Extending maps into compact spaces across a Katětov extension
kind: general
concerns:
  operators: [katetov-extension]
  properties: [compact]
status: lean
lean: TopologyByExample.KatetovExtension.extend_compact
---
## Statement

Every continuous map $f\colon X\to Y$ to a [compact](../properties/compact.md)
space extends continuously to the
[Katětov extension](../operators/katetov-extension.md) of $X$.

## Proof

For each added trace $p$ choose a representing ultrafilter $\mathcal F_p$.
By compactness the image ultrafilter $f_*(\mathcal F_p)$ has a limit
$y_p$. Choose one and put $g(p)=y_p$, keeping $g=f$ on $X$.

For any open $V\subseteq Y$, the set $g^{-1}(V)$ has open trace
$f^{-1}(V)$ on $X$. Whenever $g(p)\in V$, convergence gives
$f^{-1}(V)\in\mathcal F_p$. Being open, $f^{-1}(V)$ therefore belongs
to $p$. This is precisely the condition for $g^{-1}(V)$ to be open.
$\blacksquare$
