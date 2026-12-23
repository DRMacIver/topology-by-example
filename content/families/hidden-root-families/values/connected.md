---
property: connected
value: true
status: lean
lean: instance
---
We show more. Let $F\subseteq T$ be finite, let $A_t\subseteq[0,1]$ be nonempty, open and connected for $t\in F$, and let $U$ be the set of all points of $X$ with $s_t\in A_t$ for all $t\in F$. Let $p\in P$. Then the set of all points of $U$ with labels $\ge p$ is connected in the layered topology. For $F=\varnothing$ and $p=\bot$ this set is the whole space.

By the theorem on [connected open sets in layered topologies](../../../theorems/layered-topology-connected-open-sets.md) it is enough to show that for every $q\in P$ the set $U_q$ of all points of $U$ with label $q$ is connected in the topology of $X$. Let $X_q$ be the set of all points of $X$ with label $q$. By the [extension property](../index.md) the maps $s_t$ map $X_q$ onto a dense subset of $[0,1]^T$. We apply the theorem on [connected open sets in dense subspaces of powers](../../../theorems/dense-subspace-power-connected-sets.md) to $X_q$ and its open subset $U_q$. Let $J\subseteq T$ be countable, and let $\Phi$ be the set of all $f\in[0,1]^T$ with $f(t)\in A_t$ for all $t\in F$. This set is a product of connected sets, so it is connected, and it contains the images of all points of $U_q$. Let $f\in\Phi$. By the [extension property](../index.md) there is a point with label $q$ for which $s_t=f(t)$ for all $t\in J\cup F$. This point belongs to $U_q$. So the conditions of the theorem hold. $\blacksquare$
