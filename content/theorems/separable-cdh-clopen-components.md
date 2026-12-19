---
name: Nontrivial components of separable countable dense homogeneous spaces are clopen
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous]
status: lean
lean: TopologyByExample.HomogeneousCut.isClopen_component
references:
  - {source: hevessy-2024-cdh, locator: 'Lemma 2.4', note: 'The component and homogeneity results are attributed there to Fitzpatrick and Lauer.'}
---
## Statement

In a separable [countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space every component with at least two points is clopen.

## Proof

Let $C$ be such a component. For any $x\in C$ fix a different point
$p\in C$. Every homeomorphism fixing $p$ preserves $C$. Hence
$C\setminus\{p\}$ is [open](separable-cdh-finite-invariant.md)
and contains $x$. Thus $C$ is open, and components are always closed. $\blacksquare$
