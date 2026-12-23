---
value: false
status: lean
lean: TopologyByExample.IsolatedLimitCopies.not_kRothberger
---
Suppose that $X$ is $k$-Rothberger. Since $\infty\in S\setminus Z$, the
[theorem on covers](../../theorems/copies-with-limit-compact-covers.md) shows that $Z=J\sqcup T$ is ω-Rothberger. So $Z$
[is Rothberger](../../theorems/omega-rothberger-implies-rothberger.md). The map $f\colon Z\to[0,1]$ that is the identity
on $J$ and $0$ on $T$ is continuous for the Euclidean topology and surjective. So $[0,1]$ is Rothberger too.

This is false. For $n\in\mathbb N$ let $\mathcal U_n$ consist of all open subsets of $[0,1]$ of Lebesgue measure at most
$4^{-n-1}$. This is an open cover. Any choice of one member of each $\mathcal U_n$ gives sets of total measure at most
$\frac13$, which do not cover $[0,1]$. $\blacksquare$
