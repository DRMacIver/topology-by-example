---
name: 'Any point of Baire space is coded by a pair which avoids a given meagre set along with its sum'
kind: general
concerns:
  properties: [baire, omega-menger, projectively-menger]
  operators: [product]
status: lean
lean: TopologyByExample.NodecOrbit.pair_code
---
## Statement

Write $a\oplus b$ for the bitwise exclusive or of natural numbers and give
[Baire space](../spaces/baire-space/index.md) $P=\mathbb N^{\mathbb N}$ the
Boolean group operation $\oplus$ acting in each coordinate. Let
$\pi:\mathbb N^2\to\mathbb N$ be the bijection with $\pi(a,b)=b^2+a$ for $a<b$
and $\pi(a,b)=a^2+a+b$ for $a\geq b$, and let $p(j)$ be the first coordinate of
$\pi^{-1}(j)$. Put
$$
\beta(a)=\max_{i\leq a}(a\oplus i),\qquad
c(a,d)=
\begin{cases}
p(d)&d>\beta(a),\\
p(a)&d\leq\beta(a),
\end{cases}
$$
and define the *pair code* $C:P^2\to P$ by $C(x,y)(n)=c(x(n),y(n))$.

* The map $C$ is continuous.
* We have $C(x,y)(n)\leq\max(x(n),y(n))$ for all $x,y\in P$ and $n\in\mathbb N$.
* For any $f\in P$ and any meagre $M\subseteq P$ there are $x,y\in P$ with
  $C(x,y)=f$ and $x,y,x\oplus y\notin M$.

## Proof

Each coordinate of $C(x,y)$ depends on one coordinate of $x$ and one of $y$,
so $C$ is continuous. We have $\pi(a,b)\geq\max(a,b)$ and hence $p(j)\leq j$,
which gives the bound. Also $a\leq\beta(a)$, taking $i=0$.

Each level set $L_m=c^{-1}(m)$ projects onto $\mathbb N$ under
each of $(a,d)\mapsto a,d,a\oplus d$.

* Given $a$, take $d=\pi(m,\beta(a)+1)$.
* Given $d$, take $a=\pi(m,d)$. Then $d\leq a\leq\beta(a)$.
* Given $i$, take $a=\pi(m,i)$ and $d=a\oplus i$. Since $i\leq a$,
  we have $d\leq\beta(a)$.

Thus on $\prod_n L_{f(n)}$ all three coordinatewise maps are
continuous open surjections onto $P$. Indeed, images of basic
cylinders have only finitely many restricted coordinates. The
preimage of $M$ under each map is meagre, since the preimage
of each closed nowhere dense set is closed nowhere dense. The
product of these nonempty discrete spaces is completely metrizable,
so the Baire theorem gives a pair outside all three preimages. $\blacksquare$
