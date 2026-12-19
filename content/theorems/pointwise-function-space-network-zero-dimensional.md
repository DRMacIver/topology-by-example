---
name: Countable networks on zero-dimensional domains from evaluation
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.zero-dimensional, ~arg2.t1, ~arg2.second-countable, ~result.countable-network, arg1.countable-network, arg2.subsingleton]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.network_of_zeroDimensional
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md) and
let $Y$ be a [second countable](../properties/second-countable.md)
[$T_1$ space](../properties/t1.md) with at least two points.
If the [pointwise function space](../operators/pointwise-function-space.md)
$E=C_p(X,Y)$ has a [countable network](../properties/countable-network.md),
then so does $X$.

## Proof

By the [network construction](pointwise-function-space-countable-network.md),
$C_p(E,Y)$ has a countable network. The evaluation map
$e\colon X\to C_p(E,Y)$ given by $e(x)(f)=f(x)$ is continuous since
each coordinate $f$ is continuous.

Choose distinct $a,b\in Y$. For each clopen $U\subseteq X$, the
function $f$ equal to $a$ on $U$ and $b$ off $U$ belongs to $E$.
The inverse image under $e$ of the open set of functions $g$ with
$g(f)\ne b$ is exactly $U$. Since clopens form a base, inverse
images of the network members form a countable network on $X$.
$\blacksquare$
