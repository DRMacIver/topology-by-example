---
name: 'Locally pseudometrizable $k_{\omega,1}$-spaces are Baire spaces'
kind: implication
hypotheses: [k-omega-1-space, locally-pseudometrizable]
conclusion: baire
status: lean
lean: TopologyByExample.SatK.baireSpace_of_kOmega
---
## Statement

Every [locally pseudometrizable](../properties/locally-pseudometrizable.md)
[$k_{\omega,1}$-space](../properties/k-omega-1-space.md) is a [Baire space](../properties/baire.md).

## Proof

Let $X$ be locally pseudometrizable and a $k_{\omega,1}$-space, with an increasing sequence of compact
sets $K_n$ covering $X$ such that a set is closed as soon as its trace on each $K_n$ is closed. By the
[theorem on weakly locally compact locally pseudometrizable spaces](locally-pseudometrizable-weakly-locally-compact-implies-baire.md)
it is enough to show that $X$ is weakly locally compact.

Let $q \colon X \to X_0$ be the quotient onto the Kolmogorov quotient, which identifies topologically
indistinguishable points. The map $q$ is open and surjective, and the preimage of a compact set is
compact, because open sets of $X$ are saturated. The space $X_0$ is again a $k_{\omega,1}$-space with
the sets $q(K_n)$: if a set $B \subseteq X_0$ has closed trace on each $q(K_n)$, then $q^{-1}(B)$ has
closed trace on each $K_n$, so it is closed, and since it is saturated, $B$ is closed. A locally
pseudometrizable space is $R_0$, so $X_0$ is $T_1$.

In a $T_1$ $k_{\omega,1}$-space every compact set lies in some $q(K_n)$: if a compact set $C$ were
contained in no stage, choose $x_n \in C \setminus q(K_n)$; each tail $\{x_n : n \ge m\}$ meets every
stage in a finite set, hence has closed trace on every stage and is closed, and the complements of the
tails form an increasing open cover of $C$ without a finite subcover. So $X_0$ is hemicompact, with
the stages $L_n = q(K_n)$. Pulling back, the compact sets $q^{-1}(L_n)$ show that $X$ is hemicompact:
a compact $A \subseteq X$ has compact image $q(A)$, which lies in some $L_n$, so $A \subseteq q^{-1}(L_n)$.

Finally, $X$ is first countable, being locally pseudometrizable, and a first countable hemicompact
space is [weakly locally compact](first-countable-hemicompact-implies-weakly-locally-compact.md).
$\blacksquare$
