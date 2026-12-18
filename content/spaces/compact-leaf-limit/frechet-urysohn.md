---
value: true
status: lean
lean: instance
---
The open duplicate is
[first countable](../../theorems/alexandroff-duplicate-first-countable.md).
Suppose $p\in\overline S\setminus S$ and let $A=\{q:o(q)\in S\}$.
No compact subset of $\mathbb Q$ contains $A$, since its corresponding
basic neighbourhood at $p$ would miss $S$.

The closure of $A$ in $\mathbb Q$ is thus a noncompact metric space.
Take a sequence $(x_n)$ in it with no convergent subsequence and choose
$q_n\in A$ within $1/(n+1)$ of $x_n$. If infinitely many $q_n$ belonged
to a compact subset of $\mathbb Q$, some subsequence would converge
there, as would the corresponding subsequence of $(x_n)$. Thus
$o(q_n)$ eventually belongs to every $B_K$ and converges to $p$.
$\blacksquare$
