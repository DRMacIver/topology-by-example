---
value: true
status: lean
lean: instance
---
Every bonding projection $p_n : X_{n+1} \to X_n$ is surjective and has connected fibres: over each $a \in D_n$ the fibre is the inserted interval $p_n^{-1}(a) \cong [-1, 1]$, and over each $x \in X_n \setminus D_n$ the fibre is a singleton. Because $X_{n+1}$ is compact and $X_n$ is Hausdorff, $p_n$ is also a closed map, so [connected sets have connected preimages](../../theorems/closed-monotone-map-connected-preimages.md) under $p_n$.

Starting from the nonempty connected space $X_0 = I$, induction gives that every stage $X_n$ is nonempty and connected. Hence their [inverse limit $M$ is nonempty and connected](../../theorems/sequential-inverse-limit-connected.md). $\blacksquare$
