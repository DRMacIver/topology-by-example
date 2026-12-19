---
name: Surjective local homeomorphisms between discrete remainders
kind: general
concerns:
  operators: [discrete-remainder]
status: lean
lean: TopologyByExample.DiscreteRemainder.exists_surjective_localHomeomorph_iff
---
## Statement

For infinite $X$ and $Y$ there exists a surjective local homeomorphism
$X^*\to Y^*$ of [discrete remainders](../operators/discrete-remainder.md)
if and only if $|X|=|Y|$. A map is a *local homeomorphism* if every
point has an open neighbourhood mapped homeomorphically onto an open set.

## Proof

*Equal cardinalities give a surjective local homeomorphism.* A bijection
from $X$ to $Y$ [induces a homeomorphism](discrete-remainder-injection.md)
of the remainders.

*Surjectivity forces equal cardinalities.* For each free ultrafilter
$p$ write $m(p)=\min\{|A|:A\in p\}$. A local homeomorphism
[preserves this minimum](discrete-remainder-local-invariance.md).
If it is onto, the set of values of $m$ is the same in both remainders.
Its [maximum](discrete-remainder-maximum.md) is $|X|$ in the first and
$|Y|$ in the second since both sets are infinite. $\blacksquare$
