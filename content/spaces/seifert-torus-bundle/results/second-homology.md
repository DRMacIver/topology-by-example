---
name: An element of order two in second homology
order: 3
status: lean
lean: TopologyByExample.SeifertTorus.second_torsion
---
## Statement

The integral singular homology group $H_2(X;\mathbb Z)$ contains
an element of order two.

## Proof

Write $e_i$ for the $i$th coordinate vector. In the
[fundamental group](fundamental-group.md)
$D=L\rtimes_\rho\Gamma$, put
$$
x=(e_1-e_0,1),\qquad y=(e_2-e_0,1),\qquad t=(0,a^2b).
$$
The translations $x$ and $y$ commute. The permutation $\alpha^2\beta$
fixes $0$ and interchanges $1$ and $2$, so $txt^{-1}=y$ and
$tyt^{-1}=x$.

For $d=(\ell,g)\in D$ put $\sigma_d=\rho(g)$ and reduce $\ell$
modulo two to obtain $v(d)\in\mathbb F_2^7$. The product law gives
$v(dd')=v(d)+\sigma_dv(d')$. Use the
[sign cocycle](../../../theorems/permutation-sign-cocycle.md)
$$
 c(d,d')=B(v(d),\sigma_dv(d'))+Q_{\sigma_d}(v(d')).
$$
It satisfies $c(d,1)=0$. On two translations the permutation is
the identity, so only the term
$B(u,w)=\sum_{i<j}u_iw_j$ remains. The supports of $v(x)$ and
$v(y)$ are $\{0,1\}$ and $\{0,2\}$. In the order $x,y$ there
are two contributing pairs, $(0,2)$ and $(1,2)$. In the order
$y,x$ there is just $(0,1)$. Thus $c(x,y)=0$ and $c(y,x)=1$.

Since $X$ is [path connected](../path-connected.md) and
[aspherical](../aspherical.md), the
[criterion for a commuting pair interchanged by conjugation](../../../theorems/aspherical-swapped-pair-torsion.md)
gives the required class. $\blacksquare$
