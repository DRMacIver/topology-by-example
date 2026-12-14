---
value: false
status: lean
lean: TopologyByExample.SatV1.hofmannLawson_not_sigmaCompactSpace
---
Write the space as a subspace of $[0,1]\times(0,1)$, the second factor carrying the topology whose proper open sets
are the lower rays, and let $\pi$ be the projection to $[0,1]$. Every fibre of $\pi$ is dense in $(0,1)$, being
either the rationals or the irrationals.

*No compact set meets every fibre over an interval $[c,d]$ with $c<d$ rational.* Let $K$ be compact. Each nonempty
fibre of $K$ has a greatest height $h(x)$, and for each rational $q$ the set $F_q=\pi(K\cap\{y\ge q\})$ is
closed. The height $h(x)$ is rational exactly when $x$ has a greatest rational $q$ with $x\in F_q$. The diagonal
set used to define the space is built so that for the parameter $(c,d,(F_q)_q)$ some $x\in[c,d]$ lies in the
diagonal set exactly when $h(x)$ is not rational. But $x$ lies in the diagonal set exactly when the points of
the space over $x$ have rational height. So if $K$ met the fibre over $x$ we would have a contradiction.

Now suppose the space were the union of compact sets $K_n$. The sets $\pi(K_n)$ are compact, hence closed, and
cover $[0,1]$ because every fibre is nonempty. By the Baire category theorem one of them contains an interval, and
so a rational interval $[c,d]$ with $c<d$. Then $K_n$ meets every fibre over $[c,d]$, contradicting the
previous paragraph. $\blacksquare$
