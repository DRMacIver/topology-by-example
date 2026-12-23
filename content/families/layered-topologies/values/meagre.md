---
property: second-category
when: [no-maximal]
value: false
status: lean
lean: TopologyByExample.Layered.meagre
lean_proof: "not_not_intro TopologyByExample.Layered.meagre"
---
We show that each layer $X_p$ is nowhere dense in $X_\ell$. Its closure is contained in the union of the layers $X_q$ with $q\le p$, since a neighbourhood $X_{\ge q}$ of a point of $X_q$ meets $X_p$ only if $q\le p$. Suppose that the
closure contains a nonempty set $U\cap X_{\ge q}$ with $U$ open in $X$ and $U\cap X_q\ne\varnothing$. Then $q\le p$. Choose $r>p$. The set $U\cap X_r$ is nonempty and contained in the closure of $X_p$, so $r\le p$, a contradiction.

Since $P$ is countable, $X_\ell$ is the union of countably many nowhere dense sets. $\blacksquare$
