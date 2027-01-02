---
name: Homeomorphisms have finitely many displacements
order: 2
status: lean
lean: TopologyByExample.PeriodicBooleanGroup.PuncturedDenseOpen.finite_displacements
when: [nonempty-deletion]
---
## Statement

Let $F$ be nonempty, and let $e$ be a homeomorphism of $Y$ with the group topology. Then the set $\{e(y)-y:y\in Y\}$ is finite.

## Proof

We use the notation and the properties (A) to (G) of the [definition](../index.md). Write $0_r=(0,r)$ for $r\in H$.

### The homeomorphisms of the group

Steps 1 to 4 show that $\{g(x)-x:x\in X\}$ is finite for every homeomorphism $g$ of $X$.

*Step 1: interpolation. Every infinite set $A\subseteq K$ contains a sequence $(x_n)$ of distinct points such that for every sequence $(t_n)$ in $\mathbb F$
there is a continuous $f:K\to\mathbb F$ with $f(x_n)=t_n$ for all $n$.* An infinite subset of a vector space over $\mathbb F$ contains
an infinite linearly independent set, as finite sets span finite subspaces.

- Suppose that the projection of $A$ to $R$ is infinite. Choose $x_n=(d_n,r_n)\in A$ with linearly independent $r_n$. Given $(t_n)$, for every
  $j$ there is a linear $l$ with $l(r_n)=t_n-b_j(d_n)$ for all $n$. By (B) some coordinate $y\mapsto\phi(y)_j$ takes the value $t_n$ at
  $x_n$ for all $n$.
- Otherwise there are $r\in R$ and linearly independent $d_n\in D$ with $x_n=(d_n,r)\in A$. Given $(t_n)$, let $l\in D^*$ satisfy $l(d_n)=t_n$. It is
  a finite sum of elements $b_j$. The sum of the corresponding functions $y\mapsto\phi(y)_j-c_j(r)$ is continuous and takes the value $t_n$ at $x_n$.

*Step 2: surjections. Let $a:X\to\mathbb F^{\mathbb N}$ be continuous with dense image. Then $a(\{0\}\times H)=\mathbb F^{\mathbb N}$.* Let $z\in\mathbb F^{\mathbb N}$. For every $n$ there are $x_n\in X$ such that $a(x_n)$ agrees with $z$ on $\{0,\dots,n\}$, and a finite set $J_n\subseteq J$ such that $a(y)$ agrees with $z$ on $\{0,\dots,n\}$ for
all $y\in X$ for which $\phi(y)$ agrees with $\phi(x_n)$ on $J_n$. As $\mathbb F^J$ is compact, the sequence $(\phi(x_n))$ has a cluster point $p\in\mathbb F^J$. The union $L$ of the sets $J_n$ is countable. By (C) there is $r\in H$ such that $\phi(0_r)$ agrees with $p$ on $L$.

We show that $a(0_r)=z$. Let $i\in\mathbb N$. There is a finite set $U\subseteq J$ such that $a(y)_i=a(0_r)_i$ for all $y\in X$ for which $\phi(y)$ agrees with
$\phi(0_r)$ on $U$. Choose $n\ge i$ such that $\phi(x_n)$ agrees with $p$ on $U$. On $U\cap J_n$ both
$\phi(x_n)$ and $\phi(0_r)$ agree with $p$. So by (C) there is $q\in H$ such that $\phi(0_q)$ agrees with $\phi(x_n)$ on $J_n$ and with
$\phi(0_r)$ on $U$. Hence $z_i=a(0_q)_i=a(0_r)_i$.

*Step 3: small images. Let $g:X\to K$ be continuous with $|g(\{0\}\times H)|<\kappa$. Then $g(X)$ is finite.* Suppose that $g(X)$ is infinite, and let
$x_n\in g(X)$ be as in Step 1. Let
$(s_n)$ be a dense sequence in $\mathbb F^{\mathbb N}$. For each $i\in\mathbb N$ choose a continuous $f_i:K\to\mathbb F$ with $f_i(x_n)=(s_n)_i$ for all $n$. The map
$y\mapsto(f_i(g(y)))_{i\in\mathbb N}$ from $X$ to $\mathbb F^{\mathbb N}$ is continuous, and its image contains all $s_n$. By Step 2 it maps $\{0\}\times H$ onto $\mathbb F^{\mathbb N}$.
This map factors through $g$, so $|g(\{0\}\times H)|\ge|\mathbb F^{\mathbb N}|=\kappa$, a contradiction.

*Step 4: displacements. Let $g$ be a homeomorphism of $X$. Then $g(x)-x$ takes only finitely many values.* Let $h(d)=g(d,0)$ for $d\in D$. As
$D\times\{0\}$ is dense in $X$, for $r\in H$ the point $g(0_r)$ is the limit of $h(d)$ as $(d,0)$ tends to $0_r$. So $f_h(r)$ is the second component of
$g(0_r)$, and $f_h(H)\subseteq H$. Let $S$ be as in (D).

- Let $H_1$ be the set of all $r\in H$ with $f_h(r)\in S$. Then $g(0_r)\in D\times S$ for $r\in H_1$. As $g$ is injective, $|H_1|\le|D\times S|<\kappa$.
- For $r\in H\setminus H_1$ we have $f_h(r)+r\in S$, which is the second component of $g(0_r)-0_r$. So $g(0_r)-0_r\in D\times S$.

Hence $g(x)-x$ takes fewer than $\kappa$ values on $\{0\}\times H$, and by Step 3 only finitely many on $X$.

### The homeomorphisms of the punctured group

Let $e$ be a homeomorphism of $Y$ with the group topology, and let $\delta(y)=e(y)-y$ for $y\in Y$.

*Step 5. If $x\in Y$ and $e(x)\ne x$, then $\delta$ is constant on a neighbourhood of $x$.* The set $Y$ is open in $X$. So there are disjoint clopen sets $A$ and $B$ of $X$ with $x\in A\subseteq Y$ and $e(x)\in B\subseteq Y$. The sets $A'=A\cap e^{-1}(B)$ and $B'=e(A)\cap B$ are clopen in $X$, and $e$ maps $A'$ onto $B'$. Let $g$ exchange $A'$ and
$B'$ by $e$ and $e^{-1}$ and fix all other points of $X$. This is a homeomorphism of $X$. By Step 4 the continuous function $g(z)-z$ takes only finitely many values, so it is constant on a neighbourhood of $x$. On $A'$ it is equal to $\delta$.

*Step 6. If $x\in Y$ and $e(x)=x$, then $\delta$ vanishes on a neighbourhood of $x$.* By (G) there are $a\ne x$ and a homeomorphism $k$ of $Y$ with $k(x)=a$. We apply Step 5 to $k$ and to $k\circ e$. For all $z$ near $x$ we have $k(z)=z+(a-x)$ and $k(e(z))=z+(a-x)$. For $z$ near $x$ also $e(z)$ is near $x$, and so $k(e(z))=e(z)+(a-x)$. Hence $e(z)=z$.

*Step 7. For every $p\in X\setminus Y$ there is a neighbourhood $M$ of $p$ in $X$ such that $\delta$ is constant on $M\cap Y$.* Suppose not. By Steps 5 and 6 $\delta$ is locally constant. So we can choose by recursion finite sets $\varnothing=S_0\subseteq S_1\subseteq\cdots$ of elements of $J$ and points $x_n,y_n\in Y$ such that

- $\phi(x_n)$ and $\phi(y_n)$ agree with $\phi(p)$ on $S_n$, and $\delta(x_n)\ne\delta(y_n)$;
- $\delta(z)=\delta(x_n)$ for all $z\in Y$ for which $\phi(z)$ agrees with $\phi(x_n)$ on $S_{n+1}$, and the same holds for $y_n$.

By (E) there is $t\in Y$ such that $\phi(t)$ agrees with $\phi(p)$ on $L=\bigcup_nS_n$. There is a finite set $U\subseteq J$ such that $\delta(z)=\delta(t)$ for all $z\in Y$ for which $\phi(z)$ agrees with $\phi(t)$ on $U$. Choose $n$ with $U\cap L\subseteq S_n$. On $U\cap S_{n+1}\subseteq S_n$ both $\phi(x_n)$ and $\phi(t)$ agree with $\phi(p)$. So by (E)
there is $z\in Y$ such that $\phi(z)$ agrees with $\phi(x_n)$ on $S_{n+1}$ and with $\phi(t)$ on $U$. Hence $\delta(x_n)=\delta(z)=\delta(t)$. In the same way $\delta(y_n)=\delta(t)$. This is a contradiction.

*Step 8: extension. The map $e$ extends to a homeomorphism of $X$.* By (E) every neighbourhood of a point of $X$ contains points of $Y$, so $Y$ is dense in $X$. By Steps 5 to 7 $\delta$ extends to a locally constant function $\bar\delta$ on $X$. So $\bar e(x)=x+\bar\delta(x)$ is a continuous map $X\to X$ that extends $e$. In the same way $e^{-1}$ extends to a continuous map $X\to X$. The compositions of the two maps
are the identity on the dense set $Y$, and hence on $X$.

By Step 4 the displacement of $\bar e$ takes only finitely many values, and it extends $\delta$. $\blacksquare$
