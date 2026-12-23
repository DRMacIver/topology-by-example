---
name: Boolean functions on a free ultrafilter in Cantor space
construction:
  operator: pointwise-function-space
  args: [free-ultrafilter-in-cantor-space, finite-discrete]
conditions:
  - {condition: nonempty, status: lean, lean: "⟨⟨ContinuousMap.const _ default⟩⟩"}
lean:
  type: TopologyByExample.PointwiseFunctionSpace (TopologyByExample.ReznichenkoUltrafilter.Space (Filter.hyperfilter ℕ)) Bool
  module: TopologyByExample.Theorems.ReznichenkoUltrafilter
forms:
  subject: the Boolean function space on the free ultrafilter in Cantor space
---
## Definition

Let $X$ be [a free ultrafilter in Cantor space](../free-ultrafilter-in-cantor-space/index.md).
The space $C_p(X,2)$ consists of the continuous maps to the
[two-point discrete space](../finite-discrete/index.md). A basic
neighbourhood fixes the values on a finite subset of $X$.

## Description

Identify a function with the clopen set on which it takes value $1$.
The empty set lies in the closure of the family
$\{\{x\in X:i\notin x\}:i\in\mathbb N\}$. For finitely many members
of the ultrafilter, a common index $i$ makes the corresponding
clopen set miss all of them. Nevertheless the family gives an
[obstruction to the Reznichenko property](reznichenko.md).
