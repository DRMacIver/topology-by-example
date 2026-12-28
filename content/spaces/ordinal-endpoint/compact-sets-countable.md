---
value: true
status: lean
lean: TopologyByExample.OrdinalEndpoint.compactSetsCountable
---
## Proof

Let $K$ be compact. Remove from $K$ the open set consisting of $p$
and all the isolated ordinals. The remainder is a compact subset of
$\omega_1$, hence bounded by some $\alpha$.

The remaining question is how many ordinals of $K$ can lie above
$\alpha$. They form a closed set in $\omega_1$, since $K$ is closed
and $[0,\alpha]$ is open. They are all isolated. If there were
infinitely many, a countably infinite subset would have
[compact closure in $\omega_1$](../omega-one/omega-bounded.md)
contained in this discrete set, an impossibility. Thus $K$ lies
in the countable set $[0,\alpha]\cup\{p\}$ apart from finitely many
points. $\blacksquare$
