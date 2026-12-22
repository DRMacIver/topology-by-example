---
name: Neighbourhood bases in spaces of dyadic step functions
kind: general
status: lean
lean: TopologyByExample.DyadicSteps.isOpen_near_and_nhds_basis
concerns:
  operators: [dyadic-step-functions]
---
## Statement

Let $f$ be a point of the [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$. For a family $U=(U_x)_{x\in X}$ of open subsets of $X$ and for $r\in\mathbb R$ let
$$N(f,U,r)=\{g\in S(X):\lambda\{t:g(t)\in U_{f(t)}\}>r\}.$$
Every set $N(f,U,r)$ is open. The sets $N(f,U,r)$ such that $r<1$ and $x\in U_x$ for all $x\in X$ form a neighbourhood base at $f$.

## Proof

Let $D_g=\{t:g(t)\in U_{f(t)}\}$. If $f$ is constant on the dyadic intervals $I_1,\dots,I_m$ of level $n$, with values $x_1,\dots,x_m$, then $D_g$ is the union of the disjoint dyadic sets $I_i\cap g^{-1}(U_{x_i})$.

*The sets are open.* Let $g\in N(f,U,r)$, let $a_i=\lambda(I_i\cap g^{-1}(U_{x_i}))$ and let $\delta=(\lambda(D_g)-r)/m>0$. The set $\bigcap_iM(I_i,U_{x_i},a_i-\delta)$ is open and contains $g$. If $h$ belongs to it, then $\lambda(D_h)>\sum_ia_i-m\delta=r$. So this set is contained in $N(f,U,r)$.

*The sets with $r<1$ and $x\in U_x$ for all $x$ form a base at $f$.* They contain $f$, since $D_f=[0,1)$. It is enough to find such a set inside each generating set that contains $f$, and inside the intersection of two sets $N(f,U,r)$ and $N(f,V,s)$. The intersection contains $N(f,W,q)$ with $W_x=U_x\cap V_x$ and $q=\max(r,s)$. Let $f\in M(C,V,r)$. Put $U_x=V$ if $x\in V$ and $U_x=X$ otherwise, and let $\varepsilon=\lambda(C\cap f^{-1}(V))-r>0$. If $g\in N(f,U,1-\varepsilon)$, then $g(t)\in V$ for all $t\in C\cap f^{-1}(V)$ outside a set of measure less than $\varepsilon$. So $\lambda(C\cap g^{-1}(V))>r$. $\blacksquare$
