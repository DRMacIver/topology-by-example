---
value: true
status: lean
lean: instance
---
## Proof

The closed ordinal space $W$ is compact and linearly orderable, so it is
[sequentially compact](../../theorems/linearly-orderable-countably-compact-implies-sequentially-compact.md).
Hence $W\times W$ is
[sequentially compact](../../theorems/product-sequentially-compact.md).
Given a sequence in $\Omega$, choose a subsequence converging in the whole square.
The [bounded-strip argument](omega-bounded.md) puts the original sequence in
some compact set $K_\alpha\subseteq\Omega$. This set is closed in the whole
square, so the subsequential limit belongs to $K_\alpha$ and therefore to
$\Omega$. $\blacksquare$
