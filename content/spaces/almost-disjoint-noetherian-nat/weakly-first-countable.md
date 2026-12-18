---
value: false
status: lean
lean: TopologyByExample.AlmostDisjointNoetherianNat.not_weak
---
Suppose there is a decreasing weak base $V_n(p)$. Enumerate these sets
as $W_0,W_1,\ldots$. For an infinite binary sequence $b$ write $B_b$
for its branch of finite prefixes. Record, at each position $i$, the
bit $b(i)$ and whether $W_i$ misses $B_b$.

Some $b$ is not determined by any finite initial record. Otherwise each
sequence would be identified by a finite record, and there are only
countably many such records. For each $k$ choose $b_k\ne b$ agreeing
with the record of $b$ through position $k$.

Let $C=B_b\cup\bigcup_k B_{b_k}$. For $p\notin C$ some $V_n(p)=W_i$
misses $B_b$, since that branch is closed. The same $W_i$ misses every
$B_{b_k}$ with $k\ge i$. The finitely many earlier branches have closed
union, so by increasing $n$ we can miss them too. The weak base test
makes $C$ closed.

All the sequences start with the same bit, so $C$ omits the one-letter
word with the other bit. Yet it contains infinitely many entire
branches, since the $b_k$ agree with $b$ for longer and longer intervals
without equalling it. This is impossible for a proper closed set, because
distinct branches have finite intersection. $\blacksquare$
