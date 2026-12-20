---
value: true
status: lean
lean: instance
---
For each $r$ the map $x\mapsto(x,r)$ from $C$ to $X$ is continuous.
The preimage of $[V]$ is $V$ for $r=\ast$ and
$V\cap f_n^{-1}(V)$ for $r=n$. Each $f_n$ is continuous because
in each coordinate it is a projection or a projection followed by
the interchange of $0$ and $1$. The cube $C$ is compact by
[Tychonoff's theorem](../../theorems/tychonoff.md), so each layer
is compact as a [continuous image](../../theorems/continuous-image-compact.md)
of $C$.

The sets $K_m=L_\ast\cup\bigcup_{n\le m}L_n$ are finite unions of
compact sets. Every compact subset of $X$ lies in some $K_m$ since
it [meets only finitely many layers](results/finite-layers.md).
$\blacksquare$

In particular the space is
[Markov $k$-Rothberger](../../theorems/hemicompact-implies-markov-k-rothberger.md).
