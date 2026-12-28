---
name: The cross section bounds the dimension of a half-cylinder remainder from below
kind: general
concerns: {properties: [compact, t2, finite-dimensional, dim-at-most-one]}
status: lean
lean: TopologyByExample.HalfCylinder.coveringDimLe_section
---
## Statement

Let $K$ be compact Hausdorff, $H(K)=[0,\infty)\times K$ and
$R(K)=\beta H(K)\setminus H(K)$ its
[Stone–Čech remainder](../glossary/stone-cech-compactification.md).
If $R(K)$ has [covering dimension](../properties/finite-dimensional.md)
at most $n$, then $K$ has covering dimension at most $n$.

## Proof

Extend the projection onto $K$ to $\pi:\beta H(K)\to K$. Given a
finite open cover $(U_i)$ of $K$, shrink the traces of $\pi^{-1}(U_i)$
on $R(K)$ to an open cover $(V_i)$ of multiplicity at most $n+1$.
By normality of the [compact remainder](half-cylinder-compact.md)
shrink once more to an open cover $(T_i)$ with
$\overline{T_i}\subseteq V_i$.

The remainder is closed, so the closures of the $T_i$ are closed
in $\beta H(K)$. Their multiplicity is still at most $n+1$.
[Expand these closures](normal-open-swelling.md) to open sets
$W_i\subseteq\pi^{-1}(U_i)$ in $\beta H(K)$ with the same bound.

The complement of $\bigcup_i W_i$ is a compact subset of $H(K)$,
so its first coordinate is bounded above. For sufficiently large $t$,
the entire section $\{t\}\times K$ lies in $\bigcup_i W_i$.
Pulling the $W_i$ back by $x\mapsto(t,x)$ gives the required shrinking
of $(U_i)$, since $\pi(t,x)=x$. $\blacksquare$
