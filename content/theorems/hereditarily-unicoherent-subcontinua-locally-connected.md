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

Every compact connected subset of a compact [Hausdorff](../properties/t2.md)
[locally connected](../properties/locally-connected.md)
[hereditarily unicoherent](hereditary-unicoherence-inverse-limits.md) space
is locally connected.

## Proof

Let $K \subseteq X$ be compact and connected. If $K$ is empty, it is vacuously
locally connected. Otherwise, let $x \in K$ and let $U$ be a neighbourhood of
$x$ in $K$. Choose an open neighbourhood $V$ of $x$ in $X$ with
$K \cap V \subseteq U$. Because $X$ is compact Hausdorff (hence regular) and
locally connected, there is a connected open neighbourhood $W$ of $x$ in $X$
with $\overline{W} \subseteq V$.

Then $\overline{W}$ is compact (being closed in the compact space $X$) and
connected (being the closure of the connected set $W$), so hereditary
unicoherence makes $K \cap \overline{W}$ connected. Moreover,
$K \cap \overline{W}$ is a neighbourhood of $x$ in $K$ because it contains
$K \cap W$, and $K \cap \overline{W} \subseteq K \cap V \subseteq U$. Thus
every point of $K$ has a neighbourhood base of connected sets, so $K$ is
locally connected. $\blacksquare$
