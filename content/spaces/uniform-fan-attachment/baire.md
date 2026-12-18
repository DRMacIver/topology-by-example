---
value: false
status: lean
lean: TopologyByExample.UltrafilterAttachment.uniform_not_baireSpace
---
For $n\in\mathbb N$ let $C_n=\omega_1\times\{n\}\subseteq A$ and $G_n=X\setminus C_n$. The set $C_n$ is not in
$\mathcal F$, since the tail $\omega_1\times\{m:m>n\}$ is in $\mathcal F$ and disjoint from it. Hence
$A\setminus C_n\in\mathcal F$ and $G_n=(A\setminus C_n)\cup D$ is open. It is dense: by the definition of the
topology, a nonempty open set of $X$ that meets $A\cup K$ meets $A$ in a member of $\mathcal F$, which meets the
member $A\setminus C_n$ of $\mathcal F$; any other nonempty open set lies in $D$ and so is contained in $G_n$. But
$\bigcap_nG_n=D$ is disjoint from the nonempty open set $A$, so it is not dense. Thus $X$ is not a Baire space.
$\blacksquare$
