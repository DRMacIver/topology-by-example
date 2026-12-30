---
name: A Jones bound from countable paracompactness and countable π-character
kind: implication
hypotheses: [countably-paracompact, countable-chain-condition, countable-pi-character]
conclusion: ~closed-discrete-continuum
status: lean
lean: TopologyByExample.JonesPiCharacter.no_continuum_paracompact
---
## Statement

A [countably paracompact](../properties/countably-paracompact.md)
space satisfying the [countable chain condition](../properties/countable-chain-condition.md)
and having [countable π-character](../properties/countable-pi-character.md)
has no [closed discrete subset of size continuum](../properties/closed-discrete-continuum.md).

## Proof

Suppose $D$ is closed and discrete of size $\mathfrak c$. Choose the
[family of closed sets](ccc-local-pi-bases-closed-traces.md) $\mathcal K$
for $D$. Assign each sequence $s=(K_n)_n$ in $\mathcal K$ a distinct
point $d_s\in D$, possible since $\mathfrak c^{\aleph_0}=\mathfrak c$.
Define $\varphi(d_s)$ to be the least $n$ with $d_s\notin K_n$, or zero
if there is no such $n$. Set $\varphi=0$ on unassigned points.

The closed sets $F_n=\{d\in D:n\le\varphi(d)\}$ decrease to the empty
set. By [countable paracompactness](countably-paracompact-decreasing-closed-sets.md),
there are open $U_n\supseteq F_n$ whose closures have empty intersection.
Take $K_n\in\mathcal K$ with $D\cap U_n\subseteq K_n\subseteq\overline{U_n}$.
For this sequence $s$, the point $d_s$ misses some $K_n$.
At $m=\varphi(d_s)$ this gives $d_s\notin K_m$, yet
$d_s\in F_m\subseteq D\cap U_m\subseteq K_m$. $\blacksquare$
