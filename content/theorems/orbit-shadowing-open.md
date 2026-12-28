---
name: 'Shadowing an approximate orbit by lifting backwards'
kind: general
concerns: {properties: [compact, connected]}
status: lean
lean: TopologyByExample.exists_shadowing_orbit
---
## Statement

Let $f:X\to X$ be continuous and open on a proper metric space, so closed
balls are compact. Let $K$ be compact with $f^{-1}(K)\subseteq K$.
Suppose $0<r<R$, every open ball of radius $R$ is connected and a sequence
$(s_n)$ satisfies, for every $n$,
$$
K\cap\overline B(s_n,r)\ne\varnothing,\qquad
d(s_{n+1},f(s_n))<R-r,\qquad
d(y,s_n)=r\ \Longrightarrow\ d(f(y),f(s_n))\ge R.
$$
Here $\overline B$ denotes a closed metric ball. Then some $x\in K$ satisfies
$d(f^n(x),s_n)\le r$ for every $n$.

## Proof

The ball $B(f(s_n),R)$ is covered by the disjoint open sets
$f(B(s_n,r))$ and $X\setminus f(\overline B(s_n,r))$.
Indeed the closed ball has compact image, and a point of that image in
the target ball cannot come from the sphere of radius $r$. The first open
set contains $f(s_n)$, so connectedness puts the entire target ball in it.

Set $T_n=K\cap\overline B(s_n,r)$. Every point of $T_{n+1}$ lies in the
target ball by the triangle inequality. It has a preimage in $B(s_n,r)$,
which must belong to $K$. Thus $T_{n+1}\subseteq f(T_n)$.
Apply [compact orbit selection](orbit-selection-compact.md). $\blacksquare$
