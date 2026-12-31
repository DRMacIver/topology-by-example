---
value: true
status: lean
lean: TopologyByExample.Alpha.NoethTower.network
---
Give $j[D]$ the subspace topology from $K$. The inverse map
$j[D]\to D\subset X$ is continuous. Indeed, for each block $F=F(p,A)$
at $p=(\delta,u)$, all but finitely many nodes of $F$ map under $j$
into each neighbourhood of $u$, by
[convergence in the auxiliary coordinates](noetherian.md).
Thus $j[F]\cup\{u\}$ is compact in $K$. Its trace on $j[D]$ is
exactly $j[F]$, since $F$ includes any node $x$ with $j(x)=u$.
This proves closedness of the preimages of the blocks, and the
singleton tests are immediate.

The images of a countable base of $j[D]$, together with
$\{\infty\}$, form a countable network.
$\blacksquare$
