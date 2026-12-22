---
value: false
status: lean
lean: TopologyByExample.RigidPoset.not_eulerZero
---
Each of the three chains has a greatest point, which is isolated and lies in every nonempty open
set, so the chain
[is contractible](../../theorems/hyperconnected-isolated-point-implies-contractible.md). Hence
their disjoint union $Y$ has Euler characteristic $3$.

Let $r$ send $q_1$ to $q_0$ and fix the other points. It preserves the order, so it is continuous,
and it retracts the space onto $Y\cup\{p,q_0\}$, a copy of the
[two-pole extension](../../operators/two-pole-extension.md) $S(Y)$. Put $H(t,x)=x$ for $t<1$ and
$H(1,x)=r(x)$. If $U$ is open then $r^{-1}(U)\subseteq U$, since $r(x)\le x$. So
$$
H^{-1}(U)=([0,1]\times r^{-1}(U))\cup([0,1)\times U)
$$
is open. Thus $r$ is homotopic to the identity, and it is a homotopy equivalence onto $S(Y)$. The
[two-pole formula](../../theorems/two-pole-euler-characteristic.md) gives $\chi=2-3=-1$.
$\blacksquare$
