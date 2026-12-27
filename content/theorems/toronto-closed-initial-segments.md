---
name: A well-order on a Toronto space with closed initial segments in proper closed sets
kind: general
concerns: {properties: [toronto, has-isolated-point]}
status: lean
lean: TopologyByExample.TorontoSpace.exists_rank
---
## Statement

Let $X$ be a [Toronto space](../properties/toronto.md) without
[isolated points](../properties/has-isolated-point.md), of infinite
regular cardinality $\kappa$. Suppose $2^\mu<2^\kappa$ for every
cardinal $\mu<\kappa$.

There is a bijection $r:X\to\kappa$, with $\kappa$ viewed as its
initial ordinal, such that
$$
F\cap\{x:r(x)<\alpha\}
$$
is closed for every proper closed $F\subset X$ and every
$\alpha<\kappa$.

## Proof

Choose distinct points $x_\alpha$ for $\alpha<\kappa$ by transfinite
recursion. At stage $\alpha$ let $A$ consist of the points already
chosen. Avoid $A$ and the closures of all nondense subsets of $A$.
This is possible because $|A|<\kappa$ and the
[union of the parts of these closures outside $A$](toronto-closures-of-nondense-subsets.md)
has cardinality less than $\kappa$.

Write $Y=\{x_\alpha:\alpha<\kappa\}$. Suppose $C$ is proper closed in
$Y$. The set $B=C\cap\{x_\beta:\beta<\alpha\}$ has closure in $Y$
contained in $C$, so it is nondense in $X$. No $x_\gamma$ with
$\gamma\ge\alpha$ lies in its closure by construction. Thus $B$ is
closed in $Y$.

The Toronto property gives a homeomorphism $f:X\to Y$ since
$|Y|=\kappa$. Put $r(x)=\alpha$ when $f(x)=x_\alpha$. Applying the
preceding argument to $C=f[F]$ gives the assertion. $\blacksquare$
