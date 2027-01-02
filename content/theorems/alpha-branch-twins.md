---
name: 'Homeomorphic labels for the second and third $\alpha$ gaps'
kind: general
concerns:
  properties: [alpha-1-5, alpha-2, alpha-3, pseudonormal, completely-normal, compact, t2]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.twins
---
## Statement

Let $T,Y\subseteq 2^{\mathbb N}$ each have size at least the
[bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$, and suppose $T$ is a
[$\lambda'$-set](alpha-branch-lambda.md).
Write $K(U)$ for the [one-point compactification](../operators/one-point-compactification.md)
of the Ψ-space of the branches of $U$. There are **homeomorphic**
sets $X,Z$ of binary sequences, each of size $\mathfrak b$, with
the following properties.

* The [Ψ-spaces](../families/psi-spaces/index.md) of their branches
  are [pseudonormal](../properties/pseudonormal.md).
* The compactification $K(X)$ has [$\alpha_2$](../properties/alpha-2.md)
  and fails [$\alpha_{1.5}$](../properties/alpha-1-5.md).
* The compactification $K(Z)$ has [$\alpha_3$](../properties/alpha-3.md)
  and fails $\alpha_2$.
* If $Y$ is a [$Q$-set](psi-branches-normal.md), both
  compactifications are [completely normal](../properties/completely-normal.md).

## Proof

Fix distinct points $x_i$ of $T$ for $i<\mathfrak b$, and
distinct $y_i$ of $Y$.
Choose an [unbounded family](bounding-scales.md) of strictly increasing
functions $f_i:\mathbb N\to\mathbb N$ of the same size. Form $X$
by interleaving the bits of
$$
\bigl(x_i,y_i,\mathbf 1_{\operatorname{ran}(f_i)}\bigr).
$$

Projection onto the first coordinate is an ambient continuous map
$\pi$ injective on $X$. This suffices for $X$ to be a $\lambda'$-set.
Given a countable $C$ in the ambient space, separate $\pi[C]$ from
$\pi[X]\setminus\pi[C]$ by a $G_\delta$. Pull it back and remove
the countably many points of $X\setminus C$ lying over $\pi[C]$.
Thus $K(X)$ has $\alpha_2$. On the third coordinate, increasing
enumeration of the support continuously produces the unbounded
family $\{f_i\}$. This [rules out $\alpha_{1.5}$](alpha-branch-borel.md).

Apply the [relabelling construction](alpha-branch-relabelling.md)
to this continuous unbounded map. It gives a homeomorphic copy $Z$
with $K(Z)$ failing $\alpha_2$. All branch compactifications have
[$\alpha_3$](alpha-branch-classification.md), and both label sets
are $\lambda$-sets, giving the two pseudonormal punctures.

Finally, if $Y$ is a $Q$-set, the second projection
is injective on $X$, so every subset of $X$ is the preimage of a
relative $G_\delta$. This makes both $X$ and $Z$ $Q$-sets, precisely
the [complete normality criterion](alpha-branch-normal-size.md).
$\blacksquare$

For the conclusions without complete normality, one may always
take $Y=T$. To obtain complete normality one may choose the
$\lambda'$-set and the $Q$-set independently.
