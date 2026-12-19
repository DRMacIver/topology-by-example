---
name: A clopen cover characterisation of the Reznichenko property of pointwise convergence
kind: general
concerns:
  properties: [zero-dimensional, t1, reznichenko, metrizable, omega-choose-groupable]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.reznichenko_iff_clopen
references:
  - source: simon-tsaban-2006-pytkeev
    locator: Theorem 19, (1) and (3)
    note: The real-valued case
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md)
and [$T_1$](../properties/t1.md), and let $Y$ be a
[metrizable](../properties/metrizable.md) space with at least two points.
The [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has the [Reznichenko property](../properties/reznichenko.md)
if and only if every clopen $\omega$-cover of $X$ contains a
[groupable ω-subcover](../properties/omega-choose-groupable.md).

## Proof

[Two-valued functions](pointwise-reznichenko-clopen-necessity.md)
give necessity. For sufficiency, assume the grouping condition.
If $X$ is finite, $C_p(X,Y)$ is a subspace of a finite product of
metrizable spaces, hence first countable and $T_1$. It therefore
[has the Reznichenko property](frechet-urysohn-t1-implies-reznichenko.md).

Suppose now that $X$ is infinite. It is
[ω-Lindelöf](clopen-grouping-omega-lindelof.md), hence
[Lindelöf](omega-lindelof-implies-lindelof.md) and
[ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md).
It is Hausdorff since a clopen neighbourhood can separate any two
distinct points. Choose [pairwise disjoint nonempty open sets](infinite-hausdorff-disjoint-open-sequence.md)
$E_n$ and points $z_n\in E_n$.

Fix a compatible metric $d$ on $Y$ and take $f\in\overline A\setminus A$
in the function space. By [countable tightness](pointwise-function-space-countable-tightness.md)
we may take $A$ countable. Give its members distinct natural number
ranks $r(g)$ and put $\varepsilon_n=1/(n+1)$.

For $g\in A$ and $n\le r(g)$, use
[clopen interpolation](ultraparacompact-clopen-interpolation.md)
to choose a clopen $U_{gn}$ with
$$
\{x:d(g(x),f(x))\le\varepsilon_n/2\}\setminus E_n
\ \subseteq\ U_{gn}\ \subseteq\
\{x:d(g(x),f(x))<\varepsilon_n\}\setminus\{z_n\}.
$$
The left side is closed, the right side is open and $z_n\in E_n$
ensures the inclusion between them.

These proper clopen sets form an $\omega$-cover. Given a finite
$F\subseteq X$, choose $n$ with $F\cap E_n=\varnothing$. We can
discard the finitely many functions of rank below $n$ and still have
$f$ in the closure, since $f$ is outside $A$ and the function space
is $T_1$. Hence some remaining $g$ approximates $f$ within
$\varepsilon_n/2$ on $F$, giving $F\subseteq U_{gn}$.

Take a groupable $\omega$-subcover. Choose a single label $(g,n)$
for each selected set, then replace each label in a block by its
function $g$. Each $g$ occurs in finitely many blocks since it has
at most $r(g)+1$ labels. Recursively pass to a subsequence of
pairwise disjoint blocks of functions by skipping past all occurrences
of the finitely many functions already used.

A basic neighbourhood of $f$ can be met by approximating within
$\varepsilon_N$ on a finite set $F$ for some $N$. For every sufficiently
late block there is a chosen $U_{gn}$ containing
$F\cup\{z_0,\ldots,z_{N-1}\}$. Since $z_n\notin U_{gn}$ we have
$n\ge N$, so $g$ belongs to the neighbourhood. This proves the
Reznichenko property. $\blacksquare$
