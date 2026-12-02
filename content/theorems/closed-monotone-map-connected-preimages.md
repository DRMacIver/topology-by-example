---
name: Connected preimages under closed maps
kind: general
status: lean
lean: TopologyByExample.isPreconnected_preimage_of_connectedFibers
references:
- source: nadler-continuum-theory
  locator: 8.46, p. 137
---
## Statement

Let $f:X\to Y$ be a closed map whose fibres are connected. If $S\subseteq f(X)$
is connected, then $f^{-1}(S)$ is connected. The empty set counts as connected.

## Proof

Suppose closed sets $U,V\subseteq X$ cover $f^{-1}(S)$ and each meets it.
Their closed images cover $S$ and each meets $S$. Connectedness gives
$y\in S\cap f(U)\cap f(V)$. The connected fibre $f^{-1}(y)$ lies in
$U\cup V$ and meets both sets, so it meets $U\cap V$. Thus
$f^{-1}(S)\cap U\cap V$ is nonempty. This closed-set criterion proves
connectedness of $f^{-1}(S)$. $\blacksquare$
