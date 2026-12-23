---
property: has-countable-dispersion-set
value: false
status: lean
lean: TopologyByExample.HiddenValues.Tree.not_hasCountableDispersionSet
---
Let $D$ be a countable set of points, let $q\in P$, and let $Y$ be the set of all points with label $q$ that do not belong to $D$. The layered topology and the topology of $X$ induce the same topology on $Y$. Let $J\subseteq T$ be countable and $f\in[0,1]^T$. Choose some $i\in T\setminus J$ and a number $c\in[0,1]$ that is different from the values of $s_i$ at the points of $D$. By the [extension property](../index.md) there is a point with label $q$ for which $s_t=f(t)$ for all $t\in J$ and $s_i=c$. It belongs to $Y$. So the maps $s_t$ map $Y$ onto a dense subset of $[0,1]^T$, and the theorem on [connected open sets in dense subspaces of powers](../../../theorems/dense-subspace-power-connected-sets.md) for $\Phi=[0,1]^T$ shows that $Y$ is connected. The same argument shows that $Y$ has more than one point. So the complement of $D$ is not totally disconnected. $\blacksquare$
