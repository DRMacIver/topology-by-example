---
name: The space of oscillating supports
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.OscillatingSupports.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.OscillatingSupports.nontrivial}
lean:
  type: TopologyByExample.OscillatingSupports.Space
  module: TopologyByExample.Spaces.OscillatingSupports
forms:
  subject: the space of oscillating supports
references:
  - source: tsaban-2026-d-space-v4
    locator: 'Announcement 6.1, Section 6'
    note: 'Tsaban announces the same existence result using Moore’s colouring, with a proof outline. The oscillating-support construction uses coded labels and changes confined locally to finitely many ranks. Announcement 6.2 additionally announces a Lindelöf countable power, which is not established by the cited construction.'
---
## Definition

Let $C=2^{\mathbb N\times 2\times\mathbb N}$ be Cantor space and
$I=\omega_1\times C$. A label $a=(\alpha,q)$ has rank $r(a)=\alpha$
and code $q$. We admit labels by recursion on their rank, assigning
to each admitted $a$ a point $x_a$ of $2^I$. The space $X$ is the
subspace consisting of these points. Different labels may give the
same point.

List all clopen sets of $C$ as $(B_n)_{n\in\mathbb N}$. Each is a
finite union of basic cylinders by compactness. Take pairwise disjoint
nonempty open sets $U_n$ in the circle $\mathbb R/\mathbb Z$. Use the
points $p_\gamma$ of [Moore's L-space](../moore-zfc-l-space/index.md)
to define functions $b_\gamma\colon I\to 2$ by
$$
b_\gamma(\beta,t)=1
\quad\Longleftrightarrow\quad
\exists n\ \bigl(p_\gamma(\beta)\in U_n\ \text{and}\ t\in B_n\bigr).
$$

At rank $\alpha$ let $D_\alpha$ consist of the admitted labels of
strictly lower rank. Fix an injection $j_\alpha\colon\alpha\to\mathbb N$.
The code $q$ of $a=(\alpha,q)$ specifies the value $i\in 2$ at
$d=(\beta,t)\in D_\alpha$ if
$$
t\in\bigcup\{B_n:q(j_\alpha(\beta),i,n)=1\}.
$$
Exactly one value must be specified at each such $d$. Write $x_a(d)$
for this value and put $x_a(d)=0$ off $D_\alpha$.

Admit $a$ if it meets this coding requirement and there is some
$\gamma\geq\alpha$ with the following property. For every
$e\in D_\alpha$ there are finite sets $K\subseteq D_\alpha$ and
$T\subseteq\omega_1$ such that
$$
d\in D_\alpha,\quad r(d)\notin T,\quad x_d|_K=x_e|_K
\quad\Longrightarrow\quad x_a(d)=b_\gamma(d).
$$
Thus near each earlier point the changes to $b_\gamma$ involve only
finitely many ranks.

At a fixed earlier rank the coded values are continuous in the
column code $t$ on the subspace of admitted codes. Conversely any
such choice of continuous Boolean functions at the earlier ranks
can be encoded. For each bit list the basic clopen sets whose
intersection with the admitted codes lies in its inverse image.
In the other direction, for fixed $\alpha$ and fixed coordinate
$d$, the value $x_{(\alpha,q)}(d)$ is also continuous in the
admitted codes $q$. Each bit on $D_\alpha$ is witnessed by one
entry of $q$, and outside $D_\alpha$ the value is constant.

## Description

The space is [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md)
and [hereditarily Lindelöf](hereditarily-lindelof.md), hence
[perfectly normal](../../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md).
It is [not a D-space](van-douwen-d-space.md).
