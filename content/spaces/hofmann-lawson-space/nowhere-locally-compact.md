---
value: true
status: lean
lean: TopologyByExample.HofmannLawsonSpace.nowhereLocallyCompact
---
Suppose that a compact set $K$ has nonempty interior. Then there are rationals $0\le c<d\le1$ and a number $b>0$
such that $K$ contains all points $(x,y)$ of the space with $x\in[c,d]$ and $y<b$. For $q\in\mathbb Q$ let $F_q$ be the
set of first coordinates of points $(x,y)\in K$ with $y\ge q$. The points with $y\ge q$ form a closed set, so $F_q$ is a
continuous image of a compact set and is closed in $\mathbb R$. Choose $x\in[c,d]$ for $c$, $d$ and
$(F_q)_{q\in\mathbb Q}$ as in the definition of $S$.

The fibre of $K$ over $x$ is nonempty and compact. Its second coordinates have a greatest element $h$. Otherwise the
sets $\{(x',y):y<h'\}$, where $h'$ is a second coordinate in the fibre, would cover it without a finite subcover. For
rational $q$ we have $x\in F_q$ if and only if $q\le h$. So there is a greatest $q$ with $x\in F_q$ if and only if $h$ is
rational. By the choice of $x$, this means that $x\in S$ if and only if $h\notin\mathbb Q$. But $(x,h)$ is a point of the
space, so $x\in S$ if and only if $h\in\mathbb Q$, a contradiction. $\blacksquare$
