---
name: 'Homeomorphisms of the refinement'
order: 16
when: [regular, large-open-sets]
status: lean
lean: TopologyByExample.CountableDeletion.lift_surjective
---
## Statement

Suppose $X$ is regular and every nonempty open subset of $X$ is
uncountable. Then $X$ and $X'$ have exactly the same self-homeomorphisms.

## Proof

*From $X$ to $X'$.* This direction holds for every space. The
preimage of a basic open set $V\setminus C$ under a homeomorphism
$f$ of $X$ is $f^{-1}V\setminus f^{-1}C$, again basic since $f$ is
injective and $C$ is countable. The same applies to $f^{-1}$.

*From $X'$ to $X$.* If $f$ is a homeomorphism of $X'$, both $f$ and
its inverse are continuous as maps $X'\to X$, by composition with
the identity. As $X$ is regular, they are
[continuous on $X$](continuous-maps.md). $\blacksquare$
