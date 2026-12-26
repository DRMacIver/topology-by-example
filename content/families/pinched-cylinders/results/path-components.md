---
name: Path components over a totally separated space
order: 5
when: [totally-separated]
status: lean
lean: TopologyByExample.PinchedCylinder.joined_iff
---
## Statement

Let $X$ be totally separated. There is a path from $[x,s]$ to $[y,t]$ if and only if $x=y$ or both $x$ and $y$ occur in the sequence $d$.

## Proof

*Joining points of the same line or of two marked lines.* Each vertical line is path connected, being the continuous image of the real line. Consecutive marked lines meet at the point $[d_n,n]=[d_{n+1},n]$. Thus the union of all marked lines is path connected.

*A path cannot leave an unmarked line.* Suppose $x\ne y$ and, reversing the path if necessary, that $x$ does not occur in $d$. Height is continuous by the quotient topology. The image of a path is compact, so there is a natural number $N$ strictly above all heights on the path. By total separation there is a clopen set $U$ containing $x$ and missing $y,d_0,\ldots,d_N$. Indeed, intersect finitely many clopen sets, one excluding each of those points.

The images of $U\times\mathbb R$ and $(X\setminus U)\times\mathbb R$ under $q$ are [closed](closed-projection.md) and cover $P(d)$. They cannot meet below $N$, since the identifications at heights $n<N$ have both representatives outside $U\times\mathbb R$. These two closed sets would therefore separate the path, which is impossible. $\blacksquare$
