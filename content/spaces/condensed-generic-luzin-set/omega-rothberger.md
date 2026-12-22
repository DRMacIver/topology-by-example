---
value: true
status: lean
lean: TopologyByExample.CondensedGenericLuzin.omegaRothberger
lean_proof: TopologyByExample.CondensedGenericLuzin.omegaRothberger required_pos_ch
---
If $x\in H\setminus C$, then some open $V\ni x$ meets $H$ in a countable set, and $V$ contains no point of $C$. So $C$
is closed in $H$. Since $H$ is [ω-Rothberger](../generic-luzin-set/omega-rothberger.md), it is enough
to pass the property to a closed subspace.

Let $(\mathcal U_n)$ be a sequence of $\omega$-covers of $C$. For $U\in\mathcal U_n$ put $U'=U\cup(H\setminus C)$, which is open in $H$ and
proper. These sets form an $\omega$-cover of $H$. Choose $U_n\in\mathcal U_n$ such that every finite subset of $H$ lies in some
$U_n'$. Then every finite subset of $C$ lies in some $U_n$. $\blacksquare$
