---
name: 'Compact Hausdorff spaces are retracts of spectral spaces'
kind: general
concerns: {operators: [prime-open-filters], properties: [compact, t2, spectral]}
status: lean
lean: TopologyByExample.OpenSpectrum.retraction
---
## Statement

Each compact Hausdorff space $X$ is a retract of the
[space of prime filters of its open sets](../operators/prime-open-filters.md).

## Proof

Map $x$ to its prime filter $i(x)$ of open neighbourhoods.
The preimage of $D(U)$ is $U$, so $i$ is continuous.

Every prime filter $p$ contains $i(x)$ for some $x$. Otherwise
each point has an open neighbourhood outside $p$, giving a finite
cover by sets outside $p$, contrary to primality. Disjoint
neighbourhoods of distinct points show that $x$ is unique.
Write $r(p)=x$, so $r(i(x))=x$.

For $U$ open about $r(p)$, take an open neighbourhood $V$ there
with $\overline V\subseteq U$. Then $p\in D(V)$ and
$r(D(V))\subseteq\overline V$, since for every $q\in D(V)$
each open neighbourhood of $r(q)$ belongs to $q$ and hence meets $V$.
This proves continuity of $r$. $\blacksquare$
