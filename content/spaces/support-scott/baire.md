---
value: false
status: lean
lean: TopologyByExample.SupportScott.not_baire
---
Let $U_m=\{x\in X:A_m(x)=\{c_m(o)\}\}$. This set is open since
every support contains $o$, so $B_m(x)\subseteq U_m$ for $x\in U_m$.
It contains all sufficiently late positive atoms, which
[converge to every point](well-filtered.md). Hence $U_m$ is dense.
A point in every $U_m$ would agree with $o$ at every depth and so
equal the excluded tree $o$. Thus these dense open sets have empty
intersection. $\blacksquare$
