---
property: separable
value: true
when: [single, small]
status: lean
lean: TopologyByExample.BinaryChevron.separable
---
Assign a distinct infinite binary string $s_i$ to each $i\in I$.
For each $n\in\mathbb N$ and each map $g:\{0,1\}^n\to\{0,1\}$ take the
full branch with bit $g(s_i|_n)$ at $i$, where $s_i|_n$ denotes the
first $n$ bits. These countably many branches realise every finite
assignment, since for any finite set of coordinates some $n$ makes
their initial strings pairwise distinct.

Adjoin the [countably many finite nodes](../results/finite-nodes.md).
For $x$ of infinite domain and a basic neighbourhood $N(x,F)$ choose
$j\in D_x\setminus F$. Some chosen branch agrees with $x$ on $F$ and
disagrees at $j$. It belongs to $N(x,F)$, since it cannot extend $x$.
Thus the countable set is dense. $\blacksquare$
