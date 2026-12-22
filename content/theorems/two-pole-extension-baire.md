---
name: A two-pole extension is Baire iff the space is
kind: transfer
operator: two-pole-extension
rule: iff-all
property: baire
status: lean
lean: TopologyByExample.TwoPoleExtension.baireSpace_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ is
[Baire](../properties/baire.md) if and only if $X$ is Baire.

## Proof

If $X$ is empty, then $X$ is vacuously Baire and $S(X)$ is the two-point discrete space,
which is Baire. Otherwise $X$ is nonempty, so
[$X$ is open in $S(X)$](two-pole-extension-open-embedding.md) and dense in $S(X)$ (since
every open set containing a pole contains all of $X$).

*If $X$ is Baire.* Let $(U_n)$ be a sequence of dense open subsets of $S(X)$. For each
$n$, $U_n \cap X$ is open in $X$ and meets every nonempty open set of $X$, hence is dense
in $X$. Thus $\bigcap_n (U_n \cap X)$ is dense in $X$, and therefore $\bigcap_n U_n$
meets every nonempty open set of $S(X)$.

*If $S(X)$ is Baire.* Let $(U_n)$ be a sequence of dense open subsets of $X$. Each $U_n$
is open in $S(X)$ and meets every nonempty open set of $S(X)$, hence is dense in $S(X)$.
Then $\bigcap_n U_n$ is dense in $S(X)$ and therefore meets every nonempty open set of
$X$. $\blacksquare$
