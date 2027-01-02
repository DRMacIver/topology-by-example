---
value: true
status: lean
lean: TopologyByExample.PeriodicBooleanGroup.Space.torsionHomeomorphismGroup
---
We use the notation and the properties (A) to (D) of the [definition](index.md). Write $0_r=(0,r)$ for $r\in H$.

*Step 1: interpolation. Every infinite set $A\subseteq K$ contains a sequence $(x_n)$ such that for every sequence $(t_n)$ in $\mathbb F$
there is a continuous $f:K\to\mathbb F$ with $f(x_n)=t_n$ for all $n$.* An infinite subset of a vector space over $\mathbb F$ contains
an infinite linearly independent set, as finite sets span finite subspaces.

- Suppose that the projection of $A$ to $R$ is infinite. Choose $x_n=(d_n,r_n)\in A$ with linearly independent $r_n$. Given $(t_n)$, for every
  $j$ there is a linear $l$ with $l(r_n)=t_n-b_j(d_n)$ for all $n$. By (B) some coordinate $y\mapsto\phi(y)_j$ takes the value $t_n$ at
  $x_n$ for all $n$.
- Otherwise there are $r\in R$ and linearly independent $d_n\in D$ with $x_n=(d_n,r)\in A$. Given $(t_n)$, let $l\in D^*$ satisfy $l(d_n)=t_n$. It is
  a finite sum of elements $b_j$. The sum of the corresponding functions $y\mapsto\phi(y)_j-c_j(r)$ is continuous and takes the value $t_n$ at $x_n$.

*Step 2: surjections. Let $a:X\to\mathbb F^I$ be continuous with dense image. Then $a(\{0\}\times H)=\mathbb F^I$.* Let $z\in\mathbb F^I$. For every finite
$s\subseteq I$ there are $x_s\in X$ such that $a(x_s)$ agrees with $z$ on $s$, and a finite set $J_s\subseteq J$ such that $a(y)$ agrees with $z$ on $s$ for
all $y\in X$ for which $\phi(y)$ agrees with $\phi(x_s)$ on $J_s$. The union $W$ of the sets $J_s$ has at most $\mathfrak c$ elements. As
$\mathbb F^J$ is compact, there is $p\in\mathbb F^J$ such that for every neighbourhood $N$ of $p$ and every finite $s_0\subseteq I$ there is a finite $s\supseteq s_0$ with
$\phi(x_s)\in N$. By (C) there is $r\in H$ such that $\phi(0_r)$ agrees with $p$ on $W$.

We show that $a(0_r)=z$. Let $i\in I$. There is a finite set $V\subseteq J$ such that $a(y)_i=a(0_r)_i$ for all $y\in X$ for which $\phi(y)$ agrees with
$\phi(0_r)$ on $V$. Choose a finite $s\subseteq I$ with $i\in s$ such that $\phi(x_s)$ agrees with $p$ on $V$. On $V\cap J_s$ both
$\phi(x_s)$ and $\phi(0_r)$ agree with $p$. So by (C) there is $r'\in H$ such that $\phi(0_{r'})$ agrees with $\phi(x_s)$ on $J_s$ and with
$\phi(0_r)$ on $V$. Hence $z_i=a(0_{r'})_i=a(0_r)_i$.

*Step 3: small images. Let $g:X\to K$ be continuous with $|g(\{0\}\times H)|<\kappa$. Then $g(X)$ is finite.* Suppose that $g(X)$ is infinite, and let
$x_n\in g(X)$ be as in Step 1. As $|I|=\mathfrak c$, the product $\mathbb F^I$ [is separable](../cantor-cube-continuum/separable.md). Let
$(s_n)$ be a dense sequence in it. For each $i\in I$ choose a continuous $f_i:K\to\mathbb F$ with $f_i(x_n)=(s_n)_i$ for all $n$. The map
$y\mapsto(f_i(g(y)))_{i\in I}$ from $X$ to $\mathbb F^I$ is continuous, and its image contains all $s_n$. By Step 2 it maps $\{0\}\times H$ onto $\mathbb F^I$.
This map factors through $g$, so $|g(\{0\}\times H)|\ge|\mathbb F^I|=2^{\mathfrak c}=\kappa$, a contradiction.

*Step 4: displacements. Let $e$ be a homeomorphism of $X$. Then $g(x)=e(x)-x$ takes only finitely many values.* Let $u(d)=e(d,0)$ for $d\in D$. As
$D\times\{0\}$ is dense in $X$, for $r\in H$ the point $e(0_r)$ is the limit of $u(d)$ as $(d,0)$ tends to $0_r$. So $f_u(r)$ is the second component of
$e(0_r)$, and $f_u(H)\subseteq H$. Let $S$ be as in (D).

- Let $H_1$ be the set of all $r\in H$ with $f_u(r)\in S$. Then $e(0_r)\in D\times S$ for $r\in H_1$. As $e$ is injective, $|H_1|\le|D\times S|<\kappa$.
- For $r\in H\setminus H_1$ we have $f_u(r)+r\in S$, which is the second component of $g(0_r)$. So $g(0_r)\in D\times S$.

Hence $|g(\{0\}\times H)|<\kappa$, and $g(X)$ is finite by Step 3.

*Step 5: conclusion.* The finite set $g(X)$ generates a finite subgroup $E$ of $X$, as all elements of $X$ have order at most two. For every $x\in X$ the
homeomorphism $e$ maps the coset $x+E$ into itself, since $e(y)\in y+E$ for all $y$. Being injective, it permutes the $|E|$ elements of the coset. So
$e^{|E|!}$ is the identity. $\blacksquare$
