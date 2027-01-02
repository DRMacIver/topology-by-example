---
name: 'Testing for a countable $k$-network by the ideals at individual points'
kind: general
concerns:
  properties: [countable, frechet-urysohn, t1, countable-k-network]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.countableKNetwork_iff_single_avoiding
---
## Statement

Let $X$ be a [countable](../properties/countable.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md)
[T₁](../properties/t1.md) space. For each $x\in X$ put
$$
 \mathcal J_x=\{B\subseteq X\setminus\{x\}\mid x\notin\overline B\}.
$$

Then $X$ has a [countable $k$-network](../properties/countable-k-network.md)
if and only if each ideal $\mathcal J_x$ is
[countably separated](transversal-single-ideal.md).

## Proof

*From the ideals to a $k$-network.* Membership in $\mathcal J_x$
means missing some neighbourhood of $x$. Apply the
[criterion off the limit point](transversal-punctured-network.md)
with $D=X\setminus\{x\}$. It gives a countable $cs^*$-network at
$x$ on $D$.

The same family works at $x$ on all of $X$. From any infinite set
converging to $x$, deleting $x$ leaves an infinite converging set
in $D$. Thus $X$ has [countable $cs^*$-character](transversal-network-tests.md)
and hence, since $X$ is countable,
[a countable $k$-network](transversal-countable-networks.md).

*From a $k$-network to the ideals.* A countable $k$-network
[gives a countable $cs^*$-network at each point](countable-k-network-cs-star.md).
At $x$ this works in particular for infinite converging sets
contained in $X\setminus\{x\}$. The
[criterion off the limit point](transversal-punctured-network.md)
therefore gives countable separation of $\mathcal J_x$. $\blacksquare$
