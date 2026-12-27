---
property: frechet-urysohn
value: true
status: lean
lean: TopologyByExample.SparseCube.Model.frechet
lean_proof: '(TopologyByExample.RankedSupports.Mixed.model k).frechet'
---
Let $x\in\overline A$. Choose $a_n\in A$ matching $x$ on the
first $n$ coordinates in enumerations of its support and of
the supports of the earlier $a_i$. Each coordinate appearing in
any of these supports is eventually matched forever, and all
others stay zero. Thus $a_n\to x$. $\blacksquare$
