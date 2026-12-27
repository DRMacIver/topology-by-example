---
name: The γ-property and Boolean pointwise convergence
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.zero-dimensional, ~arg2.metrizable, ~result.frechet-urysohn, arg1.gamma-space, arg2.subsingleton]
  - [~arg1.zero-dimensional, ~arg2.metrizable, ~arg1.gamma-space, result.frechet-urysohn, arg2.subsingleton]
lean_proof: >-
  ⟨TopologyByExample.PointwiseFunctionSpace.gamma_or_subsingleton,
   fun _ _ h ↦ Or.inl (TopologyByExample.PointwiseFunctionSpace.frechet_of_gerlitsNagy
   (TopologyByExample.SelectionPrinciples.selectionS1_of_omegaGamma h))⟩
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.frechet_iff_gerlitsNagy_of_zeroDimensional
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md).
For any [metrizable](../properties/metrizable.md)
space $Y$ with at least two points, including the discrete two-point space,
the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md)
if and only if $X$ has the [selection property](gamma-cover-diagonal-selection.md)
$S_1(\Omega,\Gamma)$.

## Proof

*The covering property.* Suppose $C_p(X,Y)$ is Fréchet–Urysohn and take an open
[$\omega$-cover](gamma-and-omega-covers.md) $\mathcal U$. Choose
distinct $a,b\in Y$. By [clopen interpolation](pointwise-function-space-omega-zero-dimensional.md),
the constant $a$ is in the closure of the continuous functions equal
to $b$ outside some cover member. Choose a sequence $g_n$ of such
functions converging to $a$ and corresponding cover members $U_n$.
Each $x$ eventually belongs to $U_n$, since $g_n(x)$ eventually differs
from $b$. The range of the sequence $U_n$ is infinite, since if it were
finite some proper member would recur infinitely often. Thus it is a
$\gamma$-subcover. The [single-cover criterion](gamma-cover-diagonal-selection.md)
gives $S_1(\Omega,\Gamma)$.

*The Fréchet–Urysohn property.* Suppose $X$ has this selection property. Fix a compatible
metric $d$ on $Y$ and $f\in\overline A$ in $C_p(X,Y)$. For $n\ge 1$
the open sets
$$
\{x:d(g(x),f(x))<1/n\},\qquad g\in A,
$$
contain every finite subset in some member. For each $n$, form a
sequence of such sets eventually containing every point. Either repeat
the whole space if available, or take distinct members of a
$\gamma$-subcover. The [diagonal selection theorem](gamma-cover-diagonal-selection.md)
now gives one set from each sequence so that each point eventually lies
in the chosen sets. The corresponding $g_n\in A$ converge pointwise
to $f$. $\blacksquare$
