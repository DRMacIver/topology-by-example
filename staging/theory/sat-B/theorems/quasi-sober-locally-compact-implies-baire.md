---
name: Quasi-sober locally compact spaces are Baire
kind: implication
hypotheses: [quasi-sober, locally-compact]
conclusion: baire
status: lean
lean: TopologyByExample.SatB.baire_of_quasiSober_locallyCompact
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md) [locally compact](../properties/locally-compact.md) space is
[Baire](../properties/baire.md).

## Proof

Let $X$ be quasi-sober and locally compact, and let $q : X \to X_0$ be the map onto its Kolmogorov quotient. The
map $q$ is continuous, surjective and open, and every open set $U$ of $X$ satisfies $q^{-1}(q(U)) = U$.

As in the proof that quasi-sober core-compact spaces are locally compact, $X_0$ is quasi-sober, hence sober, and
therefore [well-filtered](../properties/well-filtered.md). It is also locally compact: if $n$ is a neighbourhood
of $q(x)$, then $q^{-1}(n)$ is a neighbourhood of $x$, so it contains a compact neighbourhood $s$ of $x$, and $q(s)$
is a compact neighbourhood of $q(x)$ inside $n$, because $q$ is open. A locally compact well-filtered space is
Baire, so $X_0$ is Baire.

Now let $(f_n)$ be dense open subsets of $X$. The sets $q(f_n)$ are open, and dense because $q$ is a continuous
surjection. By the Baire property of $X_0$, the set $\bigcap_n q(f_n)$ is dense. The preimage of a dense set under
an open map is dense, and since each $f_n$ is saturated,
$q^{-1}\bigl(\bigcap_n q(f_n)\bigr) = \bigcap_n f_n$. So $\bigcap_n f_n$ is dense, and $X$ is Baire. $\blacksquare$
