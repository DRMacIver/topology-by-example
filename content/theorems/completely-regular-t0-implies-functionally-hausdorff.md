---
name: Completely regular T₀ spaces are functionally Hausdorff
kind: implication
hypotheses: [completely-regular, t0]
conclusion: functionally-hausdorff
status: lean
lean: TopologyByExample.functionallyHausdorffSpace_of_completelyRegularSpace_of_t0Space
cross_ids:
  pi-base: [T000114, T000151]
---
## Statement

Every [completely regular](../properties/completely-regular.md)
[T₀](../properties/t0.md) space is
[functionally Hausdorff](../properties/functionally-hausdorff.md): for any two
distinct points $x$ and $y$ there is a continuous function $f : X \to [0, 1]$ with
$f(x) = 0$ and $f(y) = 1$.

## Proof

Let $X$ be completely regular and T₀, and let $x \ne y$. Since $X$ is T₀, some open
set $W$ contains exactly one of the two points.

*If $x \in W$ and $y \notin W$.* The set $F = X \setminus W$ is closed, contains $y$
and does not contain $x$. By complete regularity there is a continuous
$f : X \to [0, 1]$ with $f(x) = 0$ and $f = 1$ on $F$, in particular $f(y) = 1$.

*If $y \in W$ and $x \notin W$.* Exchanging the roles of $x$ and $y$ in the previous
case gives a continuous $g : X \to [0, 1]$ with $g(y) = 0$ and $g(x) = 1$, and
$f = 1 - g$ is continuous with $f(x) = 0$ and $f(y) = 1$. $\blacksquare$
