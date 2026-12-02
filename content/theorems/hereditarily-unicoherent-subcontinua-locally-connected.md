---
name: Local connectedness of hereditarily unicoherent subcontinua
kind: general
status: lean
lean: TopologyByExample.HereditarilyUnicoherentSpace.locallyConnectedSpace_subtype
references:
- source: nadler-continuum-theory
  locator: 10.4–10.5, pp. 167–168
---
## Statement

Every compact connected subset of a compact Hausdorff locally connected
[hereditarily unicoherent](hereditary-unicoherence-inverse-limits.md) space
is locally connected.

## Proof

Let $K$ be such a subset, let $x\in K$, and let $U$ be a neighbourhood of
$x$ in $K$. Choose an ambient neighbourhood $V$ of $x$ with $K\cap V\subseteq U$.
Regularity and local connectedness provide a connected open neighbourhood
$W$ of $x$ with $\overline W\subseteq V$. Hereditary unicoherence makes
$K\cap\overline W$ connected. It is a neighbourhood of $x$ in $K$ because
it contains $K\cap W$, and it lies in $U$. Hence each point of $K$ has a
basis of connected neighbourhoods, which is equivalent to local connectedness.
For empty $K$ the assertion is immediate. $\blacksquare$
