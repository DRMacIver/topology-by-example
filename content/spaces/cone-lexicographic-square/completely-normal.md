---
value: false
status: lean
lean: TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
---
Suppose that $K$ is completely normal. Then so is $Z = L \times [0, 1)$, by the
theorem that
[if a one-point compactification is completely normal, so is the space](../../theorems/one-point-compactification-completely-normal.md).
The square $L$ is not perfectly normal, since
[Lindelöf perfectly normal spaces are hereditarily Lindelöf](../../theorems/lindelof-perfectly-normal-implies-hereditarily-lindelof.md),
and $L$ is Lindelöf, being compact, but
[does not satisfy the countable chain condition](../lexicographic-square/countable-chain-condition.md),
which every [hereditarily Lindelöf space satisfies](../../theorems/hereditarily-lindelof-implies-countable-chain-condition.md).
The space $[0, 1)$ is T₁, and the sequence $2^{-n}$, $n \ge 1$, converges in it to
$0$ and never equals $0$. So $Z$ is not completely normal, by
[Katětov's theorem](../../theorems/katetov-product-not-completely-normal.md) that
the product of a space that is not perfectly normal with a T₁ space with a
nontrivial convergent sequence is not completely normal. $\blacksquare$
