---
property: locally-contractible
value: true
status: lean
lean: TopologyByExample.localContractible_filledJuliaSet_iff
when: [locally-connected]
lean_proof: '(TopologyByExample.localContractible_filledJuliaSet_iff c).mpr h_locally_connected'
---
The [plane retraction](../results/retract.md) has connected fibres.
For $x\in K_c$ take an open disc $D$ about $x$ and let $V$ be the
component of $x$ in $U=D\cap r^{-1}(D)$. Then $r(V)\subset V$, since
$r(V)$ is a connected subset of $U$ containing $x$.

The complement of $U$ is connected. It consists of $\mathbb C\setminus D$
and the fibres over points of $K_c\setminus D$, each of which meets
$\mathbb C\setminus D$ at its fixed point. Each other component of $U$
has closure meeting the complement of $U$, so adding all such components
keeps the union connected. Thus $V$ is a bounded simply connected domain,
homeomorphic to a disc by the Riemann mapping theorem.
Its trace on $K_c$ is an open neighbourhood of $x$ in $K_c$ and a retract
of $V$, hence contractible. $\blacksquare$
