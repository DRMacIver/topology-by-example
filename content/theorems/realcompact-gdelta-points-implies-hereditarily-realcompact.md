---
name: 'Hereditary realcompactness from singleton intersections'
kind: implication
hypotheses: [realcompact, gdelta-points]
conclusion: hereditarily-realcompact
status: lean
lean: TopologyByExample.MartinPower.hereditary_realcompact
---
## Statement

Every [realcompact](../properties/realcompact.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) is
[hereditarily realcompact](../properties/hereditarily-realcompact.md).

## Proof

Let $Z\subseteq X$. By the [evaluation criterion](realcompact-evaluation-criterion.md)
it suffices to show that every ultrafilter on $Z$ along which all
continuous real functions on $Z$ have finite limits converges in
$Z$. Indeed, any point in the closure of the evaluation image is
the limit of the image of such an ultrafilter. The evaluation map
is an embedding since $Z$ is a subspace of a product of real lines.

Restrict continuous real functions on $X$ to $Z$. Realcompactness
of $X$ now gives a limit $x\in X$ for the ultrafilter. Write
$\{x\}=\bigcap_n U_n$ with $U_n$ open. By complete regularity
choose continuous $f_n:X\to[0,1]$ vanishing at $x$ and equal to
$1$ outside $U_n$. Then $f=(f_n)_n$ has $x$ as its unique zero.

If $x\notin Z$, the reciprocal of the distance from $f(z)$ to
zero in a compatible metric on the countable cube is continuous
on $Z$ and tends to infinity along the ultrafilter. This
contradicts the finite limit assumption. Thus $x\in Z$, giving
the required convergence. $\blacksquare$
