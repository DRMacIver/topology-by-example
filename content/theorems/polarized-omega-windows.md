---
name: 'Polarized partitions from finite selections and splitting'
kind: general
concerns:
  properties: [omega-menger, omega-lindelof]
status: lean
lean: TopologyByExample.PolarizedCovers.sufficient
---
## Statement

Every [$\omega$-Menger](../properties/omega-menger.md) space that
[splits finite blocks](polarized-omega-covers.md) has the polarized
partition relation for $\omega$-covers.

## Proof

Given two $\omega$-covers $\mathcal U,\mathcal V$ and a finite coloring
$c$ of their product, pass to
[countable $\omega$-subcovers](omega-menger-implies-omega-lindelof.md).
We construct finite blocks so that pairs from different blocks have
one of two colors, then split the blocks.

*Choosing the colors.* On $\mathcal U$ take an ultrafilter $p$
containing the cone $\{U\in\mathcal U:F\subseteq U\}$ for each finite
$F\subseteq X$. Such cones have the finite intersection property,
since a finite union of finite sets is finite. Choose $q$ similarly
on $\mathcal V$. Take the two colors
$$
a=\lim_{U\to p}\lim_{V\to q}c(U,V),
\qquad b=\lim_{V\to q}\lim_{U\to p}c(U,V).
$$
In a finite set of colors, an ultrafilter limit is just the color
whose class belongs to the ultrafilter. Retain the $p$-large family
of rows with inner limit $a$ and the $q$-large family of columns
with inner limit $b$.

*Finite restrictions.* Exhaust the retained rows and columns by
increasing finite families $P_j$ and $Q_j$, respectively. Put
$$
\begin{aligned}
A(i,j)&=\{U\in P_j:c(U,V)=b\text{ for all }V\in Q_i\},\\
B(i,j)&=\{V\in Q_j:c(U,V)=a\text{ for all }U\in P_i\},\\
W(i,j)&=\{U\cap V:U\in A(i,j),\ V\in B(i,j)\}.
\end{aligned}
$$
For fixed $i$ the union of the $A(i,j)$ over $j$ belongs to $p$,
since we imposed only finitely many conditions from retained columns.
Likewise the union of the $B(i,j)$ belongs to $q$. Given a finite
$F$, each union therefore has a member containing $F$. Take $j$
large enough for both witnesses. Thus $\bigcup_j W(i,j)$ is an
$\omega$-cover. The windows $W(i,j)$ grow when $i$ decreases or
$j$ increases.

*Choosing successive windows.* Apply the $\omega$-Menger property
to the covers
$$
\mathcal D_i=\{S\cap T:S\in W(i,j),\ T\in W(j,k)
              \text{ for some }j,k\}.
$$
They are $\omega$-covers by applying the preceding observation twice.
For each selected member fix witnesses $j,k,S,T$. Let $h(i)$ bound
the finitely many $k$ used in inning $i$, taking zero if none are used.
Choose $0=m_0<m_1<\cdots$ with $h(i)\le m_{n+1}$ whenever $i<m_n$.

The finite blocks $\mathcal M_n=W(m_n,m_{n+1})$ together form an
$\omega$-cover. Indeed, for any choice $S\cap T$ from $\mathcal D_i$
take $n$ with $m_n\le i<m_{n+1}$. If $j\le m_{n+1}$, then
$S\in\mathcal M_n$. Otherwise $T\in\mathcal M_{n+1}$, since
$k\le h(i)\le m_{n+2}$.

*Separating the two sides.* Split the blocks at a set $I$ of indices.
Use the rows $A(m_n,m_{n+1})$ for $n\in I$ and the columns
$B(m_n,m_{n+1})$ for $n\notin I$. Both unions are $\omega$-covers,
since each finite set lies in an intersection from a block on each
side. For any cross pair the indices differ. If the row comes
first the color is $a$ by the condition on the column, and if the
column comes first it is $b$ by the condition on the row. $\blacksquare$
