---
value: true
status: lean
lean: TopologyByExample.OpcRationals.frechet
---
At rational points use first countability in the open rational subspace.
If $\infty\in A$ use the constant sequence. Suppose then that
$A\subseteq\mathbb Q$ and $\infty\in\overline A$. The closure of $A$
in $\mathbb Q$ cannot be compact, since its complement in the enlarged
space would be a neighbourhood of $\infty$ missing $A$.

In that metric closure choose a sequence $v_n$ with no convergent
subsequence. Pick $u_n\in A$ with $|u_n-v_n|<1/(n+1)$. Each compact
subset of $\mathbb Q$ contains only finitely many terms of $(u_n)$,
since otherwise a convergent subsequence there would give a convergent
subsequence of $(v_n)$ with the same limit. Thus $u_n\to\infty$. $\blacksquare$
