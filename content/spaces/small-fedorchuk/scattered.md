---
value: false
status: lean
lean: TopologyByExample.DispersionFedorchukMainClosures.SmallFedorchukClosures.not_scatteredSpace
lean_proof: "TopologyByExample.DispersionFedorchukMainClosures.SmallFedorchukClosures.not_scatteredSpace required_pos_diamond"
---
The infinite countably compact space has a nonisolated point.
If it were scattered, some point $q$ would be isolated among the
nonisolated points. Choose a clopen neighbourhood $V$ of $q$ containing
no other nonisolated point. For every open neighbourhood $W$ of $q$,
the closed discrete set $V\setminus W$ is countably compact and hence
finite. Since $V$ is infinite, an injective sequence in $V\setminus\{q\}$
would converge to $q$, contradicting [anticompactness](anticompact.md).
$\blacksquare$
