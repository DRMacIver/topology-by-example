---
value: true
status: lean
lean: TopologyByExample.rationals_sierpinski_semiregular
---
Write $p$ for the point of attachment and $q$ for the new isolated
point. The retraction $r$ sending $q$ to $p$ is continuous.

Let $U$ be an open neighbourhood of a rational point $x$. Choose a
closed rational neighbourhood $K$ of $x$ inside $U$. Then $r^{-1}(K)$
is a closed neighbourhood of $x$ contained in $U$, because every open
set containing $p$ contains $q$. The interior of this closed
neighbourhood is regular open.

Finally $\{q\}$ is itself regular open. Its closure lies in
$r^{-1}(\{p\})=\{p,q\}$, whose interior omits $p$ because $p$ is
not isolated among the rationals. $\blacksquare$
