---
name: Connectedness of Katětov extensions
kind: transfer
operator: katetov-extension
rule: iff-all
property: connected
status: lean
lean: TopologyByExample.KatetovExtension.connected_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$ is
[connected](../properties/connected.md) if and only if $X$ is.

## Proof

For each added point $p$ choose a representing ultrafilter $\mathcal F_p$.
Given $S\subseteq X$, put
$$
E(S)=S\cup\{p:S\in\mathcal F_p\}.
$$
This operation preserves finite unions, finite intersections and
complements by the ultrafilter laws. It takes open sets to open sets
by the definition of the topology.

In fact $E(S)$ is connected if and only if $S$ is. Every neighbourhood of
$p\in E(S)\setminus S$ contains an open set about $p$ whose trace on $X$
belongs to $\mathcal F_p$, so meets $S$. Thus $S$ is dense in $E(S)$
and connectedness passes from $S$ to $E(S)$. Conversely, if open sets
$U,V$ in $X$ separate $S$, then $E(U),E(V)$ separate $E(S)$ by the
finite set operations above.

Take $S=X$ to obtain the assertion. $\blacksquare$
