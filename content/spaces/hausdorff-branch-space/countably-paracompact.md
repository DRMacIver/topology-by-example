---
value: false
status: lean
lean: TopologyByExample.HausdorffBranchSpace.not_countablyParacompactSpace
---
Let $a$ and $F_m$ be as in the [proof that the space is not regular](regular.md). The sets $F_m$ are closed and decreasing. If $d$ were in all of them, then $c(d)=c(a)$ and $d>a$, but $c$ is injective. So $\bigcap_mF_m=\varnothing$.

If the space were countably paracompact, there would be open sets $G_m\supseteq F_m$ with $\bigcap_m\overline{G_m}=\varnothing$, by the theorem on [decreasing closed sets in countably paracompact spaces](../../theorems/countably-paracompact-decreasing-closed-sets.md). By the same proof $a\in\overline{G_m}$ for every open $G_m\supseteq F_m$, a contradiction. $\blacksquare$
