---
name: Strict Fréchet–Urysohn selection for developable targets
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.gamma-space, ~arg2.developable, result.strictly-frechet-urysohn]
lean_proof: >-
  fun h _ ↦ TopologyByExample.PointwiseFunctionSpace.strict_of_gerlitsNagy
    (TopologyByExample.SelectionPrinciples.selectionS1_of_omegaGamma h)
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.strict_of_gerlitsNagy
---
## Statement

Let $X$ satisfy [$S_1(\Omega,\Gamma)$](gamma-cover-diagonal-selection.md)
and let $Y$ be [developable](../properties/developable.md). Then the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [strictly Fréchet–Urysohn](strict-frechet-induced.md).

## Proof

Let $(\mathcal V_k)$ be a development of $Y$ and suppose
$f\in\overline{A_n}$ for every $n$. For $g\in A_n$ put
$$
U_{n,g}=\bigcap_{k\le n}\bigcup_{V\in\mathcal V_k}
           \bigl(f^{-1}(V)\cap g^{-1}(V)\bigr).
$$
These sets are open. For a finite $F\subseteq X$, at each $x\in F$
choose a member of each of the first $n+1$ covers containing $f(x)$.
Some $g\in A_n$ takes its value at each $x\in F$ in the corresponding
intersection, so $F\subseteq U_{n,g}$.

By [labelled selection](gamma-indexed-open-families.md) choose $g_n$
so that each $x$ eventually lies in $U_{n,g_n}$. For any neighbourhood
of $f(x)$ choose $k$ so that the star of $f(x)$ in $\mathcal V_k$
lies in that neighbourhood. Eventually $n\ge k$ and $g_n(x)$ lies in
the star. Thus $g_n\to f$ pointwise. $\blacksquare$
