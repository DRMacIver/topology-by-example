---
name: Every Katětov extension is quasi-H-closed
kind: transfer
operator: katetov-extension
clauses:
  - [result.quasi-h-closed]
status: lean
lean: TopologyByExample.KatetovExtension.quasiHClosed
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of any
space is [quasi-H-closed](../properties/quasi-h-closed.md).

## Proof

Let $\mathcal F$ be an ultrafilter on $\kappa(X)$. Take the traces
on $X$ of the open members of $\mathcal F$, together with all dense
open subsets of $X$. This family has the finite intersection property.
Indeed, a finite intersection of open members of $\mathcal F$ meets
$X$ in a nonempty open set by [density](katetov-extension-dense.md).
It therefore meets any finite intersection of dense open subsets of $X$.

Extend the family to an ultrafilter $\mathcal G$ on $X$.
If its open trace is free, take $y$ to be the corresponding added point.
Otherwise take $y\in X$ with every open neighbourhood in $\mathcal G$.
In both cases, for every open neighbourhood $U$ of $y$ in $\kappa(X)$
we have $U\cap X\in\mathcal G$.

Were $\overline U$ missing from $\mathcal F$, its open complement
would belong to $\mathcal F$. The trace of this complement would
belong to $\mathcal G$, contradicting $U\cap X\in\mathcal G$.
Thus $y$ is a $\theta$-limit of $\mathcal F$.
Apply the [ultrafilter criterion](quasi-h-closed-ultrafilters.md).
$\blacksquare$
