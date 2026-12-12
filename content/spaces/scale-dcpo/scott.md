---
value: true
status: lean
lean: instance
---
By the [directed supremum calculation](d-space.md), opens are upper
sets and meet any directed set whose supremum they contain.

Conversely let a Scott open set $U$ contain $p=p_{b,m}$. If $U$ is
not a neighbourhood of $p$, choose $y_n\notin U$ with $y_n(k)\le p(k)$
for $k<n$. Choose $j$ so that $g_j$ eventually dominates
$$
k\longmapsto\max\bigl(\{f_b(k)+1\}\cup\{y_i(k):i\le k\}\bigr).
$$
The stage $a$ assigned $((b,m),j)$ must follow $b$. Indeed $f_a$ is
eventually strictly above $f_b$, which rules out $a=b$ and contradicts
the choice of $f_b$ if $a<b$.

Since $p$ eventually equals $f_b$, this task produces a chain with
supremum $p$. By Scott openness and upperness, all sufficiently late
$p_{a,n}$ belong to $U$. For large enough $n$, every coordinate
of $y_n$ is at most the corresponding value of $p_{a,n}$. This follows
from the choice of $y_n$ below $n$ and that of $g_j$ from $n$ onwards.
Upperness in the reverse order gives $y_n\in U$, a contradiction.
$\blacksquare$
