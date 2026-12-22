---
name: Parametrising the homeomorphisms of a sum by clopen sets
kind: general
concerns: {properties: [finite-homeomorphism-group, countable-homeomorphism-group], operators: [sum]}
status: lean
lean: TopologyByExample.IndependentProjection.exists_surjection_of_traces
---
## Statement

Write $H(W)$ for the group of self-homeomorphisms of $W$. In the
[sum](../operators/sum.md) $Z=X\sqcup Y$, let
$$
\mathcal T=\{h^{-1}(X):h\in H(Z)\}.
$$
There is a surjection
$$
\mathcal T\times H(X)\times H(Y)\longrightarrow H(Z).
$$

## Proof

For each $T\in\mathcal T$ choose $r_T$ with $r_T^{-1}(X)=T$. Send
$(T,f,g)$ to $(f\sqcup g)\circ r_T$.

Given $h\in H(Z)$ take $T=h^{-1}(X)$. Then $h\circ r_T^{-1}$ maps
$X$ onto $X$, since $r_T^{-1}$ sends $X$ onto $T$ and $h$ sends
$T$ onto $X$. It therefore maps the complement $Y$ onto $Y$ as well.
Its restrictions $f$ and $g$ to the two summands give the desired
preimage $(T,f,g)$ of $h$. $\blacksquare$
