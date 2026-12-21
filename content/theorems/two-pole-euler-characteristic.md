---
name: Euler characteristic of a two-pole extension
kind: general
concerns: {properties: [euler-characteristic-zero], operators: [two-pole-extension]}
status: lean
lean: TopologyByExample.TwoPoleExtension.hasEuler
---
## Statement

Suppose the total rational homology of $X$ is finite-dimensional
and its Euler characteristic is $z$. The
[two-pole extension](../operators/two-pole-extension.md) $S(X)$
also has finite-dimensional total rational homology, and
$\chi(S(X))=2-z$.

## Proof

The two open sets obtained by deleting one pole at a time are
[contractible](open-extension-contractible.md). Their intersection
is [homeomorphic to $X$](two-pole-extension-open-embedding.md).
The rational Mayer–Vietoris sequence gives finite-dimensional homology
in each degree of the union and vanishing in all sufficiently high
degrees. Taking alternating sums in the exact sequence gives
$\chi(S(X))=1+1-\chi(X)$. $\blacksquare$
