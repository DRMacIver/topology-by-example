---
name: 'Extracting a sequence using countably many neighbourhoods in a radial space'
kind: general
concerns:
  properties: [radial]
status: lean
lean: TopologyByExample.Alpha.RadialGroup.sequence
---
## Statement

In a [radial](../properties/radial.md) space let $x\in\overline A$.
Suppose $x$ has neighbourhoods $V_0,V_1,\ldots$ with
$A\cap\bigcap_n V_n=\varnothing$. Then a sequence of points of $A$
converges to $x$.

## Proof

Take a transfinite sequence $(a_\xi)_{\xi<\kappa}$ in $A$ converging
to $x$. For each $n$ choose $\xi_n<\kappa$ such that every term from
$\xi_n$ onwards belongs to $V_n$. Every $\xi<\kappa$ is strictly below
some $\xi_n$, since otherwise $a_\xi\in\bigcap_n V_n$. Thus
$\eta_n=\max_{i\le n}\xi_i$ is a nondecreasing cofinal sequence of
indices and $a_{\eta_n}\to x$. $\blacksquare$
