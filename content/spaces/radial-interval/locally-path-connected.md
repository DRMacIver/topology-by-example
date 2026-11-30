---
value: true
status: lean
lean: instance
---
By [the description of $X$ as a wedge](results/wedge.md), $X$ is homeomorphic to a quotient of
$\mathbb{R} \times D$, $D$ discrete. The real line is locally path connected, and so is the
discrete space $D$, its singletons forming a base of path connected open sets; so
$\mathbb{R} \times D$ is locally path connected, by the theorem that
[a product of two nonempty spaces is locally path connected if and only if both factors are](../../theorems/product-locally-path-connected.md).
A quotient of a locally path connected space is locally path
connected: if $U$ is open in the quotient and $C$ is a path component of
$U$, then the preimage of $C$ is a union of path components of the (open) preimage of $U$, which
are open, so $C$ is open. $\blacksquare$
