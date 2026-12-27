---
name: 'A small analytic adjustment at one point'
order: 33
status: lean
lean: TopologyByExample.BernsteinGroup.near
---
## Statement

Say that a real function has *bound* $\varepsilon$ if it is
$\varepsilon$-Lipschitz and has a holomorphic extension of modulus
at most $\varepsilon$ on the strip $|\operatorname{Im}z|<1/2$.

Let $h$ be a homeomorphism of $\mathbb R$, let $S\subseteq\mathbb R$
be finite, let $x\notin S$ and let $\varepsilon>0$. For all $(u,v)$
in a neighbourhood of $(x,h(x))$, one has $u\notin S$ and there
is a function $f$ of bound $\varepsilon$ vanishing on $S$ with
$h(u)+f(u)=v$.

## Proof

Take
$$
p(t)=\prod_{a\in S}\left(1-\frac1{1+(t-a)^2}\right).
$$
The empty product is $1$. The real zero set of $p$ is $S$.
On the strip the real part of $1+(z-a)^2$ exceeds $3/4$, so each
factor is holomorphic and bounded there. Each factor is Lipschitz on
the real line by its bounded derivative. Hence the finite product has
some finite bound $C>0$.

Near $(x,h(x))$ the coefficient $\delta=(v-h(u))/p(u)$ is defined,
continuous and arbitrarily small. Shrink the neighbourhood so that
$|\delta|C\le\varepsilon$. Then $f=\delta p$ has all the required
properties. $\blacksquare$
