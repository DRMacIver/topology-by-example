---
property: frechet-urysohn
value: true
status: lean
lean: TopologyByExample.SparseCube.Model.frechet
lean_proof: '(TopologyByExample.IdealPoint.Ranked.family.functionModel G).frechet'
---
In difference coordinates take $x\in\overline A$. After choosing
$a_0,\ldots,a_{n-1}$ in $A$, choose $a_n$ within $1/(n+1)$ of
$x$ on the first $n$ entries of fixed enumerations of the supports
of $x,a_0,\ldots,a_{n-1}$. Each coordinate occurring in these
countable supports is tested eventually, while the others are zero.
Hence $a_n\to x$. $\blacksquare$
