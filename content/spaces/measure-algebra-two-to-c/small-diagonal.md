---
value: false
status: lean
lean: TopologyByExample.MeasureAlgebraTwoToC.not_smallDiagonal
---
On the product probability space let $\tau_i$ reverse the bit at
coordinate $i$ and leave all the other bits unchanged. Each $\tau_i$
preserves the product measure, since reversing a fair coin preserves
its distribution. Inverse image therefore gives an automorphism
$\sigma_i$ of the measure algebra.

Fix a point $p$ of the Stone space, viewed as a Boolean homomorphism
to $\{0,1\}$. The points $p_i=p\circ\sigma_i$ are distinct. Indeed, on
the class of the cylinder $\{\omega:\omega(i)=1\}$, the value of $p_i$
is opposite to that of $p$, while all other $p_j$ agree with $p$.

Every measurable set is fixed by all but countably many $\tau_i$.
The sets with this property form a $\sigma$-algebra, since taking
complements preserves the exceptional indices and taking a countable
union adds at most a countable union of exceptional sets. All
single-coordinate cylinders have the property, and they generate the
product $\sigma$-algebra.

Thus on each element of the measure algebra all but countably many $p_i$
agree with $p$. Each basic neighbourhood of $p$ contains all but
countably many $p_i$. This uncountable family contradicts the
[convergence criterion for small diagonals](../../theorems/small-diagonal-cocountable-limits.md).
$\blacksquare$
