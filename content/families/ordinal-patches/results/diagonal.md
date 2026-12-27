---
name: 'Testing the diagonal by labels'
order: 8
status: lean
lean: TopologyByExample.OrdinalPatches.System.labelled_iff
---
## Statement

The space $X(K)$ has a [$G_\delta$-diagonal](../../../properties/gdelta-diagonal.md)
if and only if some [table of labels](../index.md) gives
independent neighbourhoods.

## Proof

*A table gives a diagonal.* For each $i$ take the union of
$V\times V$ over all open sets $V$ independent at $i$.
The union is open and contains the diagonal because independent
neighbourhoods can be shrunk to open ones. If $\beta<\alpha$,
choose $i$ with $f_i(\alpha)=\beta$. No open set independent
at $i$ contains both points. The intersection of the unions
over $i$ is therefore the diagonal.

*A diagonal gives a table.* Write the diagonal as
$\bigcap_n W_n$ with each $W_n$ open. List $[0,\alpha]$ as
$e_j(\alpha)$ with $\alpha$ repeated infinitely often.
Index the labels by pairs $(j,n)$ and put
$$
f_{j,n}(\alpha)=
\begin{cases}
e_j(\alpha)&\text{if }(\alpha,e_j(\alpha))\notin W_n,\\
\alpha&\text{otherwise}.
\end{cases}
$$
Every predecessor survives for some $n$ and all occurrences
of $\alpha$ survive. Around each point choose an open $V$
with $V\times V\subseteq W_n$. No two distinct points in $V$
can be linked by $f_{j,n}$. $\blacksquare$
