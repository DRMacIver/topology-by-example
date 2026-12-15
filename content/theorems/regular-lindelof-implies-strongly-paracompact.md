---
name: Regular Lindelöf spaces are strongly paracompact
kind: implication
hypotheses: [regular, lindelof]
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.SatV1.stronglyParacompactSpace_of_regular_lindelof
---
## Statement

Every [regular](../properties/regular.md) [Lindelöf](../properties/lindelof.md) space is
[strongly paracompact](../properties/strongly-paracompact.md): every open cover has a star-finite open
refinement.

## Proof

A regular Lindelöf space is normal. Let $\mathcal U$ be an open cover. For each point $x$ choose $u\in\mathcal U$
containing $x$, a closed neighbourhood $N$ of $x$ inside $u$ (regularity), and, by Urysohn's lemma, a continuous
function $g:X\to[0,1]$ equal to $1$ on $N$ and to $0$ outside $u$. Then $g=1$ on the open set $\operatorname{int}N\ni x$
and $\{g>0\}\subseteq u$. By the Lindelöf property countably many of the sets $\operatorname{int}N$ cover $X$;
write $f_0,f_1,\dots$ for the corresponding functions and $V_0,V_1,\dots$ for the open sets on which they equal $1$.

For a natural number $c$ let $Z_c$ be the set of $x$ for which $n+1\le c\,f_n(x)$ for some $n$. Since $f_n\le 1$ only
the finitely many indices $n<c$ matter, so $Z_c$ is closed. Clearly $Z_c\subseteq Z_d$ for $c\le d$, and $Z_0=\varnothing$.
Every $x$ lies in some $Z_c$, since $x\in V_m$ gives $x\in Z_{m+1}$. Put
$$A_{j,n}=\{x : n+1<(j+2)f_n(x)\}\setminus Z_j .$$
Each $A_{j,n}$ is open and lies in $\{f_n>0\}$, hence in a member of $\mathcal U$.

*The sets cover $X$.* Given $x$, let $c$ be least with $x\in Z_c$; then $c\ge1$, and with $j=c-1$ we have $x\notin Z_j$.
Since $x\in Z_{j+1}$ there is $n$ with $n+1\le (j+1)f_n(x)<(j+2)f_n(x)$ (note $f_n(x)>0$), so $x\in A_{j,n}$.

*Star-finiteness.* If $j+2\le k$ then $A_{j,n}\cap A_{k,m}=\varnothing$: a point of $A_{j,n}$ satisfies
$n+1<(j+2)f_n$, so it lies in $Z_{j+2}\subseteq Z_k$, which is removed from $A_{k,m}$. A nonempty $A_{k,m}$ has $m\le k$
because $m+1<(k+2)f_m\le k+2$. So $A_{j,n}$ meets only sets $A_{k,m}$ with $k\le j+1$ and $m\le k$, which are finitely
many. $\blacksquare$
