---
name: Motions act doubly transitively
order: 1
status: lean
lean: TopologyByExample.PeriodicMotion.Space.motions_pairs
---
## Statement

Let $x\ne y$ and $u\ne v$ be points of $X$. There is a motion $g$ with $gx=u$
and $gy=v$.

## Proof

*Observations.* We use three facts about the observations.

1. For each $x\in V$ and all sufficiently large $n$ we have $\mu_{2n}(x)=0$, since $\mu_{2n}(x)$
   is a coordinate of $x$ at level $2n$.
2. If $x\ne 0$, then $\mu_m(x)\ne 0$ for some $m$. If $I=\mathbb N$, this
   holds since the numbers $\mu_m(x)$ are the coordinates of $x$. Let $I=\mathbb N\times\mathbb R$. If $x$ has a nonzero
   coordinate at some $(l,a)$ with $a\ne 0$, take a member $W$ of the base that
   contains $(l,a)$ and no other index of a nonzero coordinate of $x$. There are
   infinitely many $k$ with $l_k=l$ and $W_k=W$. For one such $k$ the vector $x$
   has no coordinate at level $2k+1$, and then $\mu_{2k+1}(x)=x_{(l,a)}$.
   Otherwise $x$ has nonzero coordinates only on test axes, and if $x_{(m,0)}\ne 0$
   then $\mu_m(x)=x_{(m,0)}$.
3. If $\mu_m(v)=0$, then the *shear* $x\mapsto x+\mu_m(x)v$ is a linear map in
   $G$. It is bijective with inverse $x\mapsto x-\mu_m(x)v$. The displacements of
   the basis vectors are $0$ and possibly $v$, since $\mu_m(e_i)\in\{0,1\}$, and
   $\mu_m$ vanishes on basis vectors of sufficiently high level. The kernel of $\mu_m$ is fixed.

*Moving a vector to a test axis.* Let $x\ne 0$ and $\mu_n(x)=0$. We find a
product of shears taking $x$ to $t_n$. Choose $m$ with $\mu_m(x)\ne 0$, so
that $m\ne n$. The shear $y\mapsto y+\mu_m(y)\mu_m(x)^{-1}t_n$ takes $x$ to
$x+t_n$. The shear $y\mapsto y-\mu_n(y)x$ takes $x+t_n$ to $t_n$, since
$\mu_n(x+t_n)=1$.

*The affine case.* All translations belong to $G$. Choose $n$ with
$\mu_n(y-x)=\mu_n(v-u)=0$, and linear motions $g,h$ with $g(y-x)=t_n$ and
$h(v-u)=t_n$. Then $z\mapsto u+h^{-1}g(z-x)$ takes $x$ to $u$ and $y$ to $v$.

*The projective case.* Let $x=[x']$ and $u=[u']$. Choose $n$ with
$\mu_n(x')=\mu_n(u')=0$ and linear motions $g,h$ with $gx=hu=[t_n]$. Then
$gy\ne[t_n]$ and $hv\ne[t_n]$. It is therefore enough to do the following. Given a line
$[w]\ne[t_n]$, show that for every sufficiently large even $m$ there is a motion
fixing $[t_n]$ and taking $[w]$ to $[t_m]$. Applying this to $gy$ and $hv$
with the same $m$ gives motions $a,b$, and $(bh)^{-1}ag$ is as required.

Take $m\ne n$ with $\mu_m(w)=0$. The vector $w-\mu_n(w)t_n$ is nonzero, so some
$\mu_i$ does not vanish on it. Since $\mu_n$ vanishes on it, $i\ne n$, and hence
$\mu_i(w)\ne 0$. Also $i\ne m$. The shears
$y\mapsto y+\mu_i(y)\mu_i(w)^{-1}t_m$ and $y\mapsto y-\mu_m(y)w$ fix $t_n$, and
applied in this order they take $w$ to $w+t_m$ and then to $t_m$. $\blacksquare$
