---
name: The inverse limit is a dendrite
status: lean
lean: TopologyByExample.UniversalDendriteConstruction.nondegenerate_dendrite
references:
  - {source: nadler-continuum-theory, locator: "10.36–10.37, pp. 180–185"}
---
## Statement

The universal dendrite $D_\omega$ is a nondegenerate dendrite.

## Proof

A continuous surjection between topological spaces is *monotone* if each of
its fibres is connected. The initial interval $X_0 = I$ is a dendrite, and
[attaching an interval at one point preserves this property](../../../theorems/interval-attachment-dendrites.md),
so every stage $X_n$ is a dendrite. Each bonding projection
$f_n : X_{n+1} \to X_n$ is a continuous surjection whose fibre at $p_n$ is
the newly attached interval $\{p_n\} \times I$ and whose other fibres are
singletons, so $f_n$ is monotone.

The [inverse limit of dendrites with monotone bonding maps](../../../theorems/monotone-inverse-limit-dendrites.md)
is a dendrite. The retained inclusion $\iota_0 : I \to D_\omega$ is
injective, since projection onto the $0$-th coordinate is its left inverse.
Consequently $D_\omega$ is nondegenerate. $\blacksquare$
