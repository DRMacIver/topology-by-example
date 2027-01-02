---
name: 'Both transversal dichotomies from generated ideals on countable subspaces'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.dichotomies_of_generated
---
## Statement

Let $X$ be a space. For $x\in D\subseteq X$ let
$\mathcal C_{x,D}$ consist of the subsets of $D$ converging to
$x$, so every neighbourhood of $x$ misses only finitely many
points of each such set.

Suppose that for every $x\in X$ and every countable $D\subseteq X$
containing $x$, at least one of $\mathcal C_{x,D}$ and its
[orthogonal](transversal-single-ideal.md) $\mathcal C_{x,D}^\perp$
belongs to the [class $\mathcal G$ generated from finite-set ideals](transversal-generated-separation.md).
The choice may depend on $x$ and $D$.

Then $X$ satisfies both the
[full](../properties/full-transversal-dichotomy.md) and the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

Fix a countable subspace $D$ and $x\in D$. Write $\mathcal C$ for
$\mathcal C_{x,D}$ and $\mathcal J$ for the subsets of $D$ missing
some neighbourhood of $x$. By [testing against complements of
neighbourhoods](transversal-separated-pair.md), $\mathcal C=\mathcal J^\perp$.

Every family $\mathcal H$ lies in its double orthogonal by symmetry
of intersection. Taking orthogonals reverses inclusions, so
$\mathcal H^{\perp\perp\perp}\subseteq\mathcal H^\perp$. Applying
the double orthogonal inclusion to $\mathcal H^\perp$ gives equality.
Hence $\mathcal C^{\perp\perp}=\mathcal C$.

If $\mathcal C\in\mathcal G$, the
[separation theorem for generated ideals](transversal-generated-separation.md)
gives countably many separators for $\mathcal C,\mathcal C^\perp$.
If $\mathcal C^\perp\in\mathcal G$, the same theorem separates
$\mathcal C^\perp$ from $\mathcal C^{\perp\perp}=\mathcal C$. Taking
complements in $D$ puts the pair in the required order.

Since $\mathcal J\subseteq\mathcal C^\perp$, the same family separates
$\mathcal C$ from $\mathcal J$. The
[network criterion for a pair](transversal-separated-pair.md)
gives a countable $cs^*$-network at $x$ on $D$. Its traces on $D$
work in the subspace, since open neighbourhoods there are traces
of open neighbourhoods in $X$ and convergence to $x$ agrees in
both spaces for subsets of $D$.

Every countable subspace therefore has countable $cs^*$-character.
The [countable subspace criterion](transversal-network-tests.md)
gives both dichotomies. $\blacksquare$
