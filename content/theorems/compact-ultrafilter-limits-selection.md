---
name: 'Fréchet–Urysohn and $\alpha_3$ from compact sets of limits'
kind: general
concerns:
  properties: [hereditarily-lindelof, hereditarily-paracompact, sigma-locally-finite-network, alpha-3, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.CapturesLimits.selection
---
## Statement

Suppose that for every ultrafilter $p$ converging to $x$ there are
decreasing compact sets $K_n\in p$ such that for each open
neighbourhood $W$ of $x$, all the limits of $p$ in some $K_n$ lie
in $W$.

Then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md) and
has [$\alpha_3$](../properties/alpha-3.md) if it satisfies any of
the following conditions.

* It is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).
* It has a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md).
* It is [hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

*Hereditarily Lindelöf compact subspaces.* Under the first condition
each compact subspace is hereditarily Lindelöf. This holds under the
second condition too. The network restricts to each compact subspace,
where it gives a [countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md)
and hence [hereditary Lindelöfness](countable-network-implies-hereditarily-lindelof.md).

Take $D=X$ in the [countable base lemma](compact-ultrafilter-limits-countable-base.md).
For $x\in\overline S$ choose an ultrafilter $p$ containing $S$ and
converging to $x$. From the resulting decreasing sets $B_j\in p$
choose $u_j\in S\cap B_j$. Then $u_j\to x$. The same lemma also
gives [$\alpha_3$](alpha-3-countable-ultrafilter-test.md).

*Hereditarily paracompact spaces.* For $\alpha_3$ it suffices to
consider $p$ containing a countable set $C$. Its closure $D$ is
separable and hereditarily paracompact, so
[hereditarily Lindelöf](ccc-hereditarily-paracompact-implies-hereditarily-lindelof.md).
Apply the countable base lemma with this $D$. For arbitrary $S$ the
[point-finite refinement argument](compact-ultrafilter-limits-paracompact.md)
gives Fréchet selection. $\blacksquare$
