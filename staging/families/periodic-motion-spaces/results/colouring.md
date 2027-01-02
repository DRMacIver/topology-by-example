---
name: Colourings with a test set
order: 5
status: lean
lean: TopologyByExample.PeriodicMotion.Space.exists_test_colouring
---
## Statement

There are a point $p\in X$, a [rich colouring](../index.md) $c=(c_1,c_2)$ of $X$
and a set $S\subseteq X$ with the following properties.

1. Every neighbourhood of $p$ in the coarse topology of $c$ contains all but
   finitely many points of $S$.
2. For every motion $g$ we have $c_2(gx)=0$ for all but finitely many $x\in S$.
3. If $x\in\{p\}\cup S$, then $c_2(x)=0$.
4. For every motion $g\ne 1$ there is $x\in S$ with $c_2(gx)=2$.
5. If the basis is uncountable, then every countable subset of $X$ is disjoint
   from some set that is open and dense in the coarse topology.

## Proof

*Notation.* The *height* of a nonzero vector $x$ is $n+1$, where $n$ is the
highest level of an index $i$ with $x_i\ne 0$, and the height of $0$ is $0$.
Proportional vectors have the same height, which gives the height of a line.
Put $p=0$ in the affine case and $p=[t_0]$ in the projective case. Let
$\widehat\Gamma$ be the group $\widehat G$ in the affine case, and the group of
linear maps in $\widehat G$ in the projective case. It contains $\Gamma$ and
acts on $X$. For $x\in V$ write $\langle x\rangle$ for $x$ in the affine case and for
$[x]$ in the projective case, where $x\ne 0$ is assumed. Then
$g\langle x\rangle=\langle gx\rangle$ for $g\in\widehat\Gamma$.

*Step 1: reading finite tables.* Let $B\subseteq K$ be finite with $0\in B$, and
let $n\ge 0$. Say that $g\in\widehat G$ *fits* $(B,n)$ if $g(0)$ and the
displacements $d_g(t_0),\dots,d_g(t_n)$ have height at most $n$ and all their
coordinates in $B$. We claim that there is a vector $s=\sum_{i\le n}a_it_i$ with
$a_n\ne 0$ such that, for all $g,h\in\widehat G$ that fit $(B,n)$,

* the vector $g(s)$ has coordinate $a_n$ on $t_n$ and coordinate $0$ at every
  other index of level at least $n$, and
* if $g(s)=h(s)$, then $g(0)=h(0)$ and $d_g(t_i)=d_h(t_i)$ for all $i\le n$.

We have $g(s)=s+\sum_{i\le n}a_id_g(t_i)+g(0)$, and the last two terms have
height at most $n$, which gives the first part whatever the $a_i$ are. For the second part it is enough
that $(b,b_0,\dots,b_n)\mapsto b+\sum_{i\le n}a_ib_i$ be injective on
$B^{n+2}$, since this can be applied to each coordinate. Choose $a_0,\dots,a_n$
one after another. If the map is injective with values in a finite set $B'$ before $a_i$ is chosen, it
remains injective with $a_ib_i$ added unless
$a_i(b_i-b_i')=b''-b'$ for some $b_i\ne b_i'$ in $B$ and $b',b''\in B'$. This
excludes finitely many values of $a_i$. Since $K$ is infinite, a nonzero value remains.

*Step 2: encodings.* Choose finite sets
$\{0\}\subseteq B_0\subseteq B_1\subseteq\cdots$ with union $K$, and for each odd
$n$ a vector $s_n$ as in Step 1 for $(B_n,n)$. Say that $g$ *fits* $n$ if it fits $(B_n,n)$.
Each $g\in\widehat G$ fits all sufficiently large $n$, because it has only finitely many
displacements on the basis. The identity fits every $n$. Put
$$
S=\{\langle s_n\rangle:n\text{ odd}\}.
$$
An *encoding* is a point $g\langle s_n\rangle$ with $n$ odd and
$g\in\widehat\Gamma$ fitting $n$. It has height $n+1$. If
$g\langle s_n\rangle=h\langle s_m\rangle$ are two such representations, then
$n=m$ by the heights. In the projective case the vectors $g(s_n)$ and $h(s_n)$ are
proportional with the same nonzero coordinate on $t_n$, so they are equal in
both cases. Hence $g$ and $h$ have the same value at $0$ and the same
displacements of $t_0,\dots,t_n$. In particular $gp=hp$. This permits the
definition of a map $T:X\to X$ by $T(g\langle s_n\rangle)=gp$ at encodings and
$T(x)=x$ at all other points.

If $g$ fits $n$, then $g(0)$ has height at most $n$. In the projective
case $gp$ is the line of $t_0+d_g(t_0)$, which also has height at most $n$. So $T$
strictly lowers the height of every encoding. Every encoding has height at least $2$ and $p$ has
height at most $1$, so $p$ is not an encoding.

*Step 3: marks.* Say that $g\in\widehat\Gamma$ is *seen* at $n$ if $g$ fits $n$
and $g(0)$, $d_g(t_0),\dots,d_g(t_n)$ are not all zero. Let $M$ be the set of the
encodings $g\langle s_n\rangle$ for which $n$ is the first odd number at which
$g$ is seen. Whether $g$ fits or is seen at some $m\le n$ depends only on
$g(0),d_g(t_0),\dots,d_g(t_n)$. By Step 2 it follows that, for any $g$ fitting $n$,
the encoding $g\langle s_n\rangle$ is in $M$ exactly when $n$ is the first odd number at which $g$ is
seen. This has three consequences.

* For each $g$ there are only finitely many odd $n$ with $g\langle s_n\rangle\in M$:
  finitely many that $g$ does not fit, and at most one more.
* No point of $\{p\}\cup S$ is in $M$, since the identity is never seen and $p$ is
  not an encoding.
* For each motion $g\in\Gamma$ with $g\ne 1$ there is an odd $n$ with
  $g\langle s_n\rangle\in M$.

For the last one we must show that $g$ is seen at some $n$. As $g$ fits all large
$n$, otherwise $g(0)=0$ and $d_g(t_n)=0$ for all $n$. If $I=\mathbb N$, then $g=1$.
If $I=\mathbb N\times\mathbb R$, the linear part of $g$ fixes the common kernel
of some observations $\mu_m$ with $m\in E$ and $E$ finite. For each $x\in V$ the vector
$x-\sum_{m\in E}\mu_m(x)t_m$ is in this kernel, and the sum is fixed as well. So
$g$ fixes $x$, and again $g=1$.

*Step 4: the basic colouring.* We define a colouring $b=(b_1,b_2)$ of $X$ with $b(p)=(0,0)$
whose pattern points $\langle x+e_i\rangle$ below are not encodings. In each case $x$ has
height at most the level of $i$, so that $x+e_i$ has coordinate $1$ at $i$ and no other nonzero
coordinate at the level of $i$ or above. Thus $\langle x+e_i\rangle$ determines
$i$ and $x$.

Let $I=\mathbb N$. There are countably many triples $(E,f,m)$ of a finite set
$E\subseteq V$, a map $f:E\to\{0,1,2\}^2$ and $m\in\mathbb N$. List them as $(E_r,f_r,m_r)$ and choose
$1\le k_0<k_1<\cdots$ with $k_r\ge m_r$ and $2k_r$ at least the height of every vector in $E_r$.
Put $b(\langle x+e_{2k_r}\rangle)=f_r(x)$ for $x\in E_r$, and give all other
points the colour $(0,0)$. The coloured points have odd height, and encodings have even
height.

Let $I=\mathbb N\times\mathbb R$. The set $V$ has the cardinality $\mathfrak c$
of the continuum, and so has the set of maps $V\to\{0,1,2\}^2$ that are $(0,0)$ outside a finite
set. Let $a\mapsto\delta_a$ map $\mathbb R\setminus\{0\}$ onto this set of maps.
Put $b(\langle x+e_{(n,a)}\rangle)=\delta_a(x)$ for $a\ne 0$, $n\ge 1$ and $x$ of
height at most $n$, and give all other points the colour $(0,0)$. The vector
$x+e_{(n,a)}$ has its highest nonzero coordinate off the test axes, so it does not
give an encoding.

*Step 5: the colouring.* Define $c_1$ by recursion on the height, putting
$c_1(x)=b_1(x)$ if $T(x)=x$ and $c_1(x)=c_1(T(x))$ otherwise. Put
$$
c_2(x)=\begin{cases}2&\text{if }x\in M,\\ b_2(x)&\text{if }T(x)=x,\\
0&\text{for the remaining encodings }x.\end{cases}
$$
So $c=b$ at all points that are not encodings.

*The colouring is rich.* Let $F\subseteq\Gamma$ and $s\subseteq X$ be finite and
$f:F\to\{0,1,2\}^2$. For distinct $g,h\in F$ the set $\{x\in V:gx=hx\}$ is empty or a
proper affine subspace. Finitely many proper affine subspaces do not cover a
vector space over an infinite field, so there is $x\in V$ for which the vectors
$gx$, $g\in F$, are distinct. If $I=\mathbb N$, there are infinitely many
$k$ with $b(\langle gx+e_{2k}\rangle)=f(g)$ for all $g\in F$. For large $k$
every $g\in F$ satisfies $g(x+e_{2k})=gx+e_{2k}$, and $\langle x+e_{2k}\rangle\notin s$. Then
$\langle x+e_{2k}\rangle$ is as required. If
$I=\mathbb N\times\mathbb R$, choose $a\ne 0$ with $\delta_a(gx)=f(g)$ for all
$g\in F$. For large $n$ the point $\langle x+e_{(n,a)}\rangle$ is as required for the same
reasons.

*Properties 1–4.* Let $F\subseteq\Gamma$ be finite. For all but finitely many odd
$n$, every $g\in F$ fits $n$, and then $T(g\langle s_n\rangle)=gp$ and
$c_1(g\langle s_n\rangle)=c_1(gp)$. Hence $\langle s_n\rangle\in N_F(p)$, which
proves 1. Also, for each motion $g$ and all but finitely many $n$ the point $g\langle s_n\rangle$ is an
encoding outside $M$, which proves 2. Since $p$ is not an encoding,
$c(p)=b(p)=(0,0)$, and the points of $S$ are encodings outside $M$. This proves 3. Property 4 is the
last consequence in Step 3.

*Property 5.* Let $I=\mathbb N\times\mathbb R$. For nonzero real numbers $a,u$
let $\sigma_{au}$ be the linear map that exchanges $e_{(0,a)}$ and $e_{(0,u)}$ and fixes
the other basis vectors. It is in $\widehat\Gamma$, and it fixes all $t_n$.

*Claim: $T(\sigma_{au}x)=\sigma_{au}T(x)$ for all $x\in X$.* Write $\sigma=\sigma_{au}$. If
$g\in\widehat\Gamma$, then $(\sigma g)(0)=\sigma(g(0))$ and
$d_{\sigma g}(t_i)=\sigma(d_g(t_i))$. The map $\sigma$ changes neither heights nor the set of
coordinates of a vector, so $\sigma g$ fits $n$ whenever $g$ does. Thus
$\sigma$ maps encodings to encodings and
$T(\sigma g\langle s_n\rangle)=\sigma gp$. Since $\sigma^2=1$, it also maps
the other points to points that are not encodings.

*Claim: for each $x\in X$ and $a\ne 0$, the colour $c_1(\sigma_{au}x)$ is the same for
all but finitely many $u$.* If $T(x)\ne x$, then
$c_1(\sigma_{au}x)=c_1(\sigma_{au}T(x))$ by the previous claim, and $T(x)$ has smaller
height. By induction on the height we may assume that $T(x)=x$. Then
$c_1(\sigma_{au}x)=b_1(\sigma_{au}x)$. The point $0$ is fixed in the affine case, so let $x=\langle y\rangle$ with $y\ne 0$. If
$y_{(0,a)}=0$, then $\sigma_{au}$ fixes $y$ for all but finitely many $u$. Suppose that
$y_{(0,a)}\ne 0$. We show that $b(\sigma_{au}x)=(0,0)$ for all but finitely many $u$.
If $u$ is an exception, then $\sigma_{au}y$ is, up to a scalar factor in the projective case, of the form $z+e_{(n,v)}$ with $n\ge 1$ and
$\delta_v(z)\ne(0,0)$. The index $(n,v)$ has level at least $1$, so $y_{(n,v)}\ne 0$.
This leaves finitely many $v$ and hence finitely many $z$. On the other hand
$\sigma_{au}y$ has a nonzero coordinate at $(0,u)$, so $z_{(0,u)}\ne 0$. This leaves
finitely many $u$.

*Shears.* For $u\ne 0$ let $h_u(x)=x+x_{(0,0)}e_{(0,u)}$. This is the shear of $\mu_0$ and
$e_{(0,u)}$, which is a [motion](double-transitivity.md) in both cases, and different $u$ give different
motions. We show that for each $x\in X$ the colour $c_1(h_ux)$ is the same for all
but finitely many $u$. If $x=0$ in the affine case, then $h_ux=0$ for all $u$. Let
$x=\langle y\rangle$ with $y\ne 0$, and choose $a\ne 0$ with $y_{(0,a)}=0$. If $u$ is such that
$y_{(0,u)}=0$, then $h_uy=\sigma_{au}h_ay$. So the assertion follows from the
last claim for the point $h_ax$.

*The open dense set.* Let $D\subseteq X$ be countable. For $x\in D$ remove the
finitely many exceptional $u$ of the last paragraph. The set $Q$ of all
numbers removed is countable. Let $U$ be the set of the points $y\in X$ for which there are nonzero
$u,v\notin Q$ with $c_1(h_uy)=0$ and $c_1(h_vy)=1$. If $y\in U$, then
$N_{\{h_u,h_v\}}(y)\subseteq U$, so $U$ is open in the coarse topology. It is
disjoint from $D$, since for $x\in D$ the colour $c_1(h_ux)$ is the same for all $u\notin Q$.
To see that it is dense, let $x\in X$ and let $F\subseteq\Gamma$ be finite. Choose distinct nonzero
$u,v\notin Q$ with $h_u,h_v\notin F$. Since $c$ is rich, there is $y$ with
$c(gy)=c(gx)$ for $g\in F$, $c_1(h_uy)=0$ and $c_1(h_vy)=1$. Then
$y\in N_F(x)\cap U$. $\blacksquare$
