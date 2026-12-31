---
name: Where a continuous function can be nonzero
order: 9
status: lean
lean: TopologyByExample.LabelledCylinders.countable_support
---
## Statement

If $f:X\to\mathbb R$ is continuous and vanishes on infinitely many
first-letter cylinders $D_a$, it vanishes on all but countably many
of them.

## Proof

Choose distinct letters $a_j$ with $f=0$ on $D_{a_j}$. Suppose there
were uncountably many first letters of words $d$ with $f(d)\ne 0$.
At each such word some cylinder $[d]_m$ satisfies $|f|>1/N$ throughout
for a positive integer $N$. There are only countably many pairs $m,N$,
so fix one pair that works for words with uncountably many first letters.

Choose a [sparse sequence](sparse-sequence.md) of such words. Interleave
them with the constant words of letters $a_j$, putting these constant
words at odd indices. The first letters are still distinct. Each label
occurs in at most one of the constant words, so the interleaved sequence
is sparse too.

Use it as the centres of a [prescribed row](prescribed.md) $r$ splitting
at $0$, with constant lengths $m+1$. On each odd cell $f$ vanishes,
so continuity at $p_r$ gives $f(p_r)=0$, as every neighbourhood
contains a tail. On each even cell $|f|>1/N$, contradicting continuity
there. $\blacksquare$
