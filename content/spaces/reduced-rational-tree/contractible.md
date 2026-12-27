---
value: true
status: lean
lean: TopologyByExample.Homeomorph.contractibleSpace_iff
lean_proof: >-
  (TopologyByExample.Homeomorph.contractibleSpace_iff TopologyByExample.RationalTree.quotientHomeomorph).mpr inferInstance
---
Let $o_k$ have level $k$ and all labels zero. For $x=(n,a)$ take the
largest integer $k\le 0$ with $k<n$ and $a_i=0$ for $i\le k$. Such
integers exist by finite support. Put $m(x)=o_k$.

On $S(n,a,\mathbb Q)$ this largest integer can only increase. Every
neighbourhood of $o_k$ contains all its descendants, so $m$ maps that
entire sector into every neighbourhood of $m(x)$. Thus $m$ is continuous.

Both $x$ and $o_0$ are descendants of $m(x)$. If $f$ denotes the identity
or the constant map with value $o_0$, set $H(t,x)=f(x)$ for $t<1$ and
$H(1,x)=m(x)$. For any open set $V$ we have
$m^{-1}(V)\subseteq f^{-1}(V)$, so
$$
H^{-1}(V)=([0,1)\times f^{-1}(V))\cup([0,1]\times m^{-1}(V))
$$
is open. Following the first homotopy by the reverse of the second
contracts the tree. $\blacksquare$
