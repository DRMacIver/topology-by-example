---
name: Adjoining points with finitely many exceptions
kind: general
concerns: {properties: [alster, productively-lindelof, powerfully-lindelof, lindelof-square]}
status: lean
lean: TopologyByExample.LindelofProductAgreement.of_leaf_extension
---
## Statement

Suppose $X$ is a closed subspace of $Y$, and $Y=X\cup s[D]$
for maps $s:D\to Y$ and $r:D\to X$. Assume that for each open $U\subseteq Y$
and each $x\in U\cap X$ there is an open neighbourhood $V$ of $x$ in $X$
contained in $U$ such that $s(d)\in U$ for all but finitely many
$d\in r^{-1}[V]$. Then $X$ and $Y$ agree on each of the
[four covering conditions](lindelof-products-proper-surjections.md)
of being Alster, being productively Lindelöf, being powerfully Lindelöf,
and having a Lindelöf square.

## Proof

*From $X$ to $Y$.* Give $D$ the discrete topology and form
$K=D\cup\{\infty\}$ by giving $\infty$ the cofinite neighbourhoods.
The space $K$ is compact. Consider
$$
Z=(X\times\{\infty\})\cup\bigcup_{d\in D}
\left(\overline{\{r(d)\}}\times\{d\}\right).
$$
This set is closed in $X\times K$ since its complement is a union of
open rectangles, one for each $d$. The projection $Z\to X$ is closed
with compact fibres by compactness of $K$. Thus each of the four conditions
on $X$ passes to $Z$ by the [proper surjection theorem](lindelof-products-proper-surjections.md).

Define a surjection $q:Z\to Y$ by $q(x,\infty)=x$ and $q(x,d)=s(d)$.
It is constant on each open column above a $d\in D$. For an open
neighbourhood $U$ of $x$ in $Y$ take $V$ as in the hypothesis and let
$F$ be the finite set of exceptions. The set
$Z\cap(V\times(K\setminus F))$ is a neighbourhood of $(x,\infty)$
mapped into $U$. Indeed, $V$ can meet $\overline{\{r(d)\}}$ only when
$r(d)\in V$. Thus $q$ is continuous. The
[continuous image theorems](lindelof-products-proper-surjections.md)
give the result on $Y$.

*From $Y$ to $X$.* The inclusion is closed with compact fibres.
Apply the [proper preimage theorems](lindelof-products-proper-surjections.md). $\blacksquare$
