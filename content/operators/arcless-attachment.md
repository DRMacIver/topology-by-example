---
name: Arcless attachment
arity: 1
lean: TopologyByExample.ArclessAttachmentOp {arg1}
notation: '\mathcal{A}({arg1})'
phrase: the arcless attachment of {arg1}
---
## Definition

The **arcless attachment** $\mathcal A(X)$ adds a copy of a fixed
rigid continuum $T$ at each term of a dense sequence in $X$. We first
describe $T$.

In a [pseudo-arc](../spaces/pseudo-arc/index.md) $P$ choose a point $o$
and a dense sequence of distinct marks $m_k$ avoiding $o$. Use the
bijection $c:\mathbb N^2\to\mathbb N$ given by $c(i,k)=k^2+i$ if
$i<k$ and $c(i,k)=i^2+i+k$ otherwise. Start with copy $0$ of $P$.
For $b=c(i,k)$ attach $b+1$ new copies by their points $o$ to the
mark $m_k$ in copy $i$. Use consecutive indices for these copies,
starting at $1+b(b+1)/2$. The parent $i$ precedes all its children.

More precisely, $T$ is the subspace of $P^{\mathbb N}$ consisting of
tuples $t$ satisfying the following two conditions. If $n$ is a child
of $i$ attached at $m_k$ and $t_n\ne o$, then $t_i=m_k$. Among the
children of any one parent at most one coordinate differs from $o$.
Thus $T$ includes the limits along infinite branches. Choose distinct
points $r_n$ of $T$ with connected complements, as in the
[rigidity argument](../theorems/arcless-attachment-rigidity.md).

Given a dense sequence $(x_i)$ in $X$, put $d_{c(i,k)}=x_i$ for every
$i,k$. In $X\times T^{\mathbb N}$ take the **core** $X\times\{r\}$
together with the **leaves**
$$
L_n=\{(d_n,t):t_j=r_j\text{ for all }j\ne n\}.
$$
Their union, with the subspace topology, is $\mathcal A(X)$. When $X$
has no dense sequence put $\mathcal A(X)=X$.

## Description

For nondegenerate Polish $X$, each leaf meets the core in a single
point. Repetition makes the core recognisable by its topology. Distinct
roots prevent the leaves from being interchanged. The resulting space
is [rigid](../theorems/arcless-attachment-rigidity.md) and has the
[fixed-point property](../theorems/arcless-attachment-fixed-points.md)
exactly when $X$ does.
