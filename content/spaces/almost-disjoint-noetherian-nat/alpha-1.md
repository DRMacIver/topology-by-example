---
value: false
status: lean
lean: TopologyByExample.AlmostDisjointNoetherianNat.not_alpha_one
---
Number the positions of a binary word starting at zero. Let $x$ be the
one-letter word $0$. For each $n$, let $S_n$ consist of all finite words
ending at the first $1$ strictly after position $n$. In other words,
the final position $k$ satisfies $k>n$, the bit there is $1$, and the
bits at positions $n<j<k$ are all $0$.

Each $S_n$ is countably infinite and meets each branch in at most one word.
Thus it meets every proper closed set in finitely many words, and in
particular converges to $x$.

Suppose $A$ contains all but finitely many words of each $S_n$. Choose $b_n$
bounding the lengths of the words of $S_n \setminus A$. Starting with
$u_0=0$, put $u_{i+1}=u_i+b_{u_i}+1$. Form the infinite binary string
whose ones occur exactly at the positions $u_i$. The prefix ending at
$u_{i+1}$ belongs to $S_{u_i}$ and is too long to be among the exceptions,
so it belongs to $A$.

The resulting branch is closed and misses $x$ because the string begins
with $1$. Its complement is therefore a neighbourhood of $x$ that misses
infinitely many words of $A$. This rules out convergence of $A$ to $x$.
$\blacksquare$
