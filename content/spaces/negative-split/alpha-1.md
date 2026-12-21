---
value: true
status: lean
lean: TopologyByExample.NegativeSplit.alpha
---
## Proof

Let the countably infinite sets $S_n$ converge to $x$. A singleton
neighbourhood is impossible, so $x\in R$. Each $S_n$ meets $N$
in only finitely many points, since an enumeration of an infinite
intersection would [converge to $x$ from $N$](pseudoradial.md).

Put $D=\bigcup_n(S_n\setminus N)$. Only countably many different
traces on $D$ occur among the $V_i$ containing $x$, by the
[coordinate trace argument for the splitting compactum](../split-compactum/results/second-countable-closure.md).
Choose one representative for each trace and exhaust this family by
increasing finite families $\mathcal V_n$.
Form
$$
A=\bigcup_n\left((S_n\setminus N)\cap\bigcap\mathcal V_n\right),
$$
where an empty intersection denotes $X$. This discards only finitely
many points of each $S_n$, so $A$ is countably infinite. For each
$V_i$ containing $x$, all sufficiently late terms of the union lie
in $V_i$ because its representative has the same trace on $D$.
Each earlier term contributes only finitely many points outside
$V_i$. Thus $A$ converges to $x$. $\blacksquare$
