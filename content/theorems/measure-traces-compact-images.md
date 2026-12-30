---
name: 'Compact neighbourhood images in a measure refinement'
kind: general
concerns:
  properties: [strongly-choquet, submetrizable]
status: lean
lean: TopologyByExample.MeasureInterval.measurable_subspace
---
## Statement

Let $Y$ be a subspace of a [measure refinement](measure-traces-closures.md).
Suppose that $Y$ is Lebesgue measurable as a subset of the real line.
Every point of $Y$ has a neighbourhood base in $Y$ consisting of
sets compact in the Euclidean topology. Consequently $Y$ is
[strongly Choquet](../properties/strongly-choquet.md).

## Proof

*Compact approximation.* Let $A$ be Lebesgue measurable with
$x\in A$ and $A\in p_x$, where $p_x$ is the
[point ultrafilter](measure-traces-density.md).
Choose a Borel subset of $A$ agreeing with $A$ off a null set,
adjoin $x$, and intersect with $[x-1,x+1]$. The resulting set $B$
is still accepted, since $p_x$ ignores null changes and accepts
ordinary neighbourhoods of $x$.

Let $\delta_n=1/(n+1)$ and choose positive $\varepsilon_n$ with
$\sum_n\varepsilon_n\leq 1$. By inner regularity take compact
$C_n\subseteq B$ with $\lambda(B\setminus C_n)<\varepsilon_n\delta_n^2$.
Put
$$
K=\bigcap_n\bigl(C_n\cup[x-\delta_n,x+\delta_n]\bigr).
$$
This compact set contains $x$ and lies in $B$, since each point
other than $x$ eventually lies outside the shrinking intervals.
Inside $[x-r,x+r]$ only terms with $\delta_n<r$ contribute to
$B\setminus K$. Their errors sum to at most $r^2$, so the error
has density zero at $x$. Hence $K\in p_x$.

*Refining a neighbourhood.* Take $x\in Y$ and a basic neighbourhood
$Y\cap U^*$ of $x$. If $Y\notin p_x$, then $x$ is isolated in $Y$.
Indeed $p_x$ rejects a Borel hull $H$ of $Y$ since it differs from
$Y$ by a null set. The relative neighbourhood $Y\setminus H^*$ is
[null and discrete](measure-traces-null.md), so $\{x\}$ works.

Otherwise the set $A=Y\cap U^*$ contains $x$, is measurable and is
accepted by $p_x$. To see this, the set of all real $t$ accepting
$U$ agrees with $U$ off a null set, and $p_x$ accepts $Y$ and $U$.
Choose $K\subseteq A$ as above. Then $K$ is a neighbourhood in
$Y$ since it contains $Y\cap K^*$, which contains $x$. Here
$K^*\subseteq K$ because $K$ is Euclidean closed and each $p_t$
converges to $t$ in the Euclidean topology.

The [compact image criterion](compact-images-strongly-choquet.md)
now applies to the injection $Y\to\mathbb R$. $\blacksquare$
