---
name: Decomposition into twenty copies
status: lean
lean: TopologyByExample.MengerCurve.self_similar
---
## Statement

The Menger curve satisfies $M=\bigcup_{d\in D} f_d(M)$.

## Proof

Each $f_d(M)$ lies in every $M_{n+1}$, hence in $M$.
Conversely, if $x\in M$, for every $n$ there is a $d\in D$ with
$x\in f_d(M_n)$. Since $D$ is finite, one such $d$ works for
arbitrarily large $n$. The sets $M_n$ are decreasing, so $3x-d$
lies in all of them. Thus $x\in f_d(M)$. $\blacksquare$
