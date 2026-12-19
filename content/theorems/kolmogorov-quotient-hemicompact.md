---
name: Hemicompactness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: hemicompact
status: lean
lean: TopologyByExample.QuotientCoverTests.hemicompact_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [hemicompact](../properties/hemicompact.md) if and only if $X$ is.

## Proof

Let $q:X\to Q$ be the quotient map. Images of compact sets are compact
by continuity. Inverse images of compact sets are also compact. Indeed,
an open cover of $q^{-1}(K)$ maps to an open cover of $K$, and any
finite subcover there gives a finite subcover here because open sets
are unions of fibres of $q$.

If $(K_n)$ is cofinal among compact subsets of $X$, then for every
compact $C\subseteq Q$ we have $q^{-1}(C)\subseteq K_n$ for some $n$,
whence $C\subseteq q(K_n)$. Conversely, if $(L_n)$ is cofinal among
compact subsets of $Q$, every compact $A\subseteq X$ has $q(A)\subseteq L_n$
for some $n$, so $A\subseteq q^{-1}(L_n)$. $\blacksquare$
