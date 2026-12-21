---
value: true
status: lean
lean: TopologyByExample.TaggedChain.sober
---
## Proof

A nonempty irreducible closed set $C$ meeting $T$ contains $L$, and
its trace on $T$ is all of $T$ or an initial segment ending at some
$n\in\mathbb N$. Its generic point is respectively $\top$ or $n$.

Otherwise $C$ lies in $L$. If it meets $K$, then $C\cap K$ is
irreducible and dense in $C$, being a nonempty relatively open
subset. Its closure in the [ordinal layers](../ordinal-layers/quasi-sober.md)
has a generic point. This point belongs to $K$ because $K$ is open
in the ordinal layers and meets that closure. Its closure in $K$
is $C\cap K$, so its closure in $X$ is $C$.

If $C$ consists entirely of tags, any $a_x$ in $C$ is isolated
there by $K\cup\{a_x\}$. If there is none, $C$ lies in the discrete
subspace $B$. In either case an isolated point of $C$ is generic
since every nonempty relatively open subset of $C$ is dense.
$\blacksquare$
