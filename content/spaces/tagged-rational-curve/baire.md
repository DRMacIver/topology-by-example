---
value: true
status: lean
lean: TopologyByExample.TaggedRationalCurve.baire
---
## Proof

*Claim: $N$ is a Baire space.* Let $(U_n)_{n\ge0}$ be dense open subsets of $N$, let $U\subseteq N$ be open and nonempty, and let $q_0,q_1,\dots$ be an enumeration of $\mathbb Q$. We construct finite sets $F_0\subseteq F_1\subseteq\cdots$ of indices and compact intervals $I_j^n$ of positive length for $j\in F_n$ such that, for all $n\ge0$,

* $I_j^{n+1}\subseteq I_j^n$ for $j\in F_n$;
* the set $C_n=\{x\in N:x_j\in I_j^n\text{ for all }j\in F_n\}$ satisfies $C_0\subseteq U$ and $C_{n+1}\subseteq U_n$;
* $q_0,\dots,q_n\notin I_j^{n+1}$ for all $j\in F_{n+1}$.

Every nonempty open subset of $N$ contains a point of $N_0$, since a rational coordinate can be replaced by a nearby irrational number. Given $F_n$ and the intervals $I_j^n$, the points $x\in N$ with $x_j$ in the interior of $I_j^n$ for $j\in F_n$ form a nonempty open set, which meets the dense open set $U_n$. So we can choose a point $p\in N_0\cap U_n$ with $p_j$ in the interior of $I_j^n$ for $j\in F_n$, and a box around $p$ contained in $U_n$. Let $F_{n+1}$ consist of $F_n$ and the finitely many indices restricted by this box. As the numbers $p_j$ are irrational, sufficiently short compact intervals $I_j^{n+1}$ centred at $p_j$ have the required properties. The first step is similar.

For $j\in\bigcup_nF_n$ choose $x_j$ in the intersection of the intervals $I_j^n$ with $j\in F_n$. For every other $j$ put $x_j=\sqrt2$. If $j\in F_m$ and $n\ge m$, then $x_j\in I_j^{n+1}$, so $x_j\notin\{q_0,\dots,q_n\}$. So every $x_j$ is irrational, and only countably many differ from $\sqrt2$. Hence $x\in N$, and $x\in C_n$ for all $n$. Therefore $x$ belongs to $U$ and to every $U_n$, which proves the claim.

Let $(W_n)$ be dense open subsets of $X$ and let $W\subseteq X$ be open and nonempty. As $N$ is open, the sets $W_n\cap N$ are dense and open in $N$. If $W$ meets $N$, then $W\cap N$ contains a point of $\bigcap_nW_n$ by the claim. Otherwise $W$ contains neither $\omega$ nor any $\ell_x$, so it contains an isolated point, and this point belongs to every dense set. $\blacksquare$
