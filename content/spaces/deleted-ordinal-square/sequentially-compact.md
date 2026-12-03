---
value: true
status: lean
lean: instance
---
## Proof

The closed ordinal space $W$ is compact and linearly orderable, so it is
[sequentially compact](../../theorems/linearly-orderable-countably-compact-implies-sequentially-compact.md).
Hence the full square $W \times W$ is
[sequentially compact](../../theorems/product-sequentially-compact.md).

Given any sequence in $\Omega$, pass to a subsequence that converges in $W \times W$ to a point
$p$. Since the range of the sequence is countable, the argument for
[ω-boundedness](omega-bounded.md) places the entire sequence inside
$K_\alpha = ([0, \alpha] \times W) \cup (W \times [0, \alpha]) \subseteq \Omega$ for some
$\alpha < \omega_1$. Because $K_\alpha$ is closed in $W \times W$, the limit $p$ lies in
$K_\alpha$ and therefore in $\Omega$, so the subsequence converges in $\Omega$. $\blacksquare$
