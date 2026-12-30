---
name: Quasi-regular spaces with half-line charts have nonabelian homeomorphism groups
kind: implication
hypotheses: [locally-half-line, quasi-regular]
conclusion: ~abelian-homeomorphism-group
conditions: [nonempty]
status: lean
lean: TopologyByExample.HalfLineBridges.Bends.not_abelian
---
## Statement

Every nonempty [quasi-regular](../properties/quasi-regular.md) space
[locally a Euclidean half-line](../properties/locally-half-line.md)
has a [nonabelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

Take a closed interval $[a,b]$ inside an open line as in the
[theorem on homeomorphisms supported in an interval](half-line-quasi-regular-small-support.md).
Choose $a<u<p<v<w<b$. First use the interval $[a,b]$ to move $u$ to
$v$ by a homeomorphism $f$. Then use $[p,b]$ to move $v$ to $w$ by
a homeomorphism $g$ fixing $u$. The composites differ at $u$ since
$g(f(u))=w$ and $f(g(u))=v$. $\blacksquare$
