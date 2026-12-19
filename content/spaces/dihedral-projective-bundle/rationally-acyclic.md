---
value: true
status: lean
lean: TopologyByExample.CWDihedral.rational
---
The quotient is path connected as a continuous image of the nonempty
path connected product. Write $q:S^2\times R\times R\to B$ for the double cover. Since
$R$ is [rationally acyclic](../real-projective-plane/rationally-acyclic.md),
the Künneth formula makes projection onto $S^2$ an isomorphism in
rational homology. Its inverse is induced by $x\mapsto(x,a,a)$
for any $a\in R$. Composing this section with $q$ factors through
$R$, so $q_*$ vanishes in positive degrees. The transfer sends each
singular simplex to the sum of its two lifts. This commutes with the
boundary since the lifts of each face are precisely the corresponding
faces of the lifts. Hence $q_*$ composed with transfer is multiplication
by two. Thus the positive rational
homology of $B$ vanishes. $\blacksquare$
