---
name: Finite fundamental groups of quasi-sober R₀ nodec spaces
kind: implication
hypotheses: [nodec, quasi-sober, r0]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.NodecSpace.finite_pi1_of_quasiSober
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md)
[$R_0$](../properties/r0.md) [nodec](../properties/nodec.md)
space has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

The image of any loop is compact and connected, so it is
[indiscrete](nodec-quasi-sober-r0-compact-connected.md).
Contract the loop instantly to the constant loop at its basepoint.
This gives a continuous homotopy because every map into the image
is continuous. Thus every fundamental group is trivial.
$\blacksquare$
