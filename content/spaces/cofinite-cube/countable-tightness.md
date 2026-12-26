---
value: false
status: lean
lean: TopologyByExample.CofiniteCube.not_countablyTight
---
## Proof

The cube is a product of copies of $C$, which is a [T₁](../../properties/t1.md)
space with more than one point. The index set $J$ is uncountable, since every
test occurs once for each real number and $(\{0\},\{1\},\varnothing)$ is a test.
The [tightness of such a product](../../theorems/tightness-of-arbitrary-products.md)
is at least $|J|$, so it is uncountable.

Explicitly, fix distinct $u,v\in C$. The constant function with value $v$
lies in the closure of the set of finite modifications of the constant
function with value $u$, but not in the closure of any countable subset
of it. $\blacksquare$
