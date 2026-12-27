---
name: Realisation preserves composition of monotone maps
kind: general
concerns: {properties: [cw-complex, compact]}
status: lean
lean: TopologyByExample.McCord.Realization.map_comp
---
## Statement

Let $P,Q,R$ be finite partially ordered sets and $f:P\to Q$,
$g:Q\to R$ monotone maps. For $w\in|P|$ define $|f|(w)$ by
$$
|f|(w)_b=\sum_{a:\,f(a)=b}w_a.
$$
Here $|P|$ is the realisation of the order complex, the space of
nonnegative weights of sum one on $P$ supported on a chain.
Then $|g\circ f|=|g|\circ|f|$ as continuous maps.

## Proof

Summing over fibres preserves nonnegativity and the total mass.
The positive support is exactly the image of the positive support,
which is a chain by monotonicity. Each output coordinate is a
finite sum of continuous functions. At $c\in R$, summing first
over the fibres of $f$ and then over $g^{-1}(c)$ counts $w_a$
once if $g(f(a))=c$, and zero times otherwise. $\blacksquare$
