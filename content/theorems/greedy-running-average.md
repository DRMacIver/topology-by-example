---
name: Running averages of greedy zero-one sequences
kind: general
status: lean
lean: TopologyByExample.GreedyAverage.tendsto_div
---
## Statement

Let $(s_n)_{n\in\mathbb N}$ be a sequence of real numbers converging to $t$,
where $0\le t\le1$. Let $(S_n)_{n\in\mathbb N}$ be a sequence of real numbers
and $N\in\mathbb N$ such that, for every $n\ge N$,
$$S_{n+1}=\begin{cases}S_n+1&\text{if }S_n\le n\,s_n,\\S_n&\text{otherwise.}\end{cases}$$
Then $S_n/n\to t$ as $n\to\infty$.

## Proof

We show that for every $c>t$ there is a constant $D$ with $S_n\le cn+D$ for all
large $n$, and that for every $c<t$ there is a constant $D$ with $S_n\ge cn-D$
for all large $n$. Dividing by $n$ gives $\limsup S_n/n\le c$ for every $c>t$
and $\liminf S_n/n\ge c$ for every $c<t$, so $S_n/n\to t$.

*Upper bound.* Let $c>t$; then $c>0$. Choose $K\ge N$ with $s_n<c$ for every
$n\ge K$, and put $D=\max\{1,S_K-cK\}$. We show $S_n\le cn+D$ for every $n\ge K$
by induction. It holds at $n=K$. Let $n\ge K$ with $S_n\le cn+D$. If
$S_n\le n\,s_n$, then
$$S_{n+1}=S_n+1\le n\,s_n+1\le cn+1\le c(n+1)+D,$$
using $n\ge0$, then $c>0$ and $D\ge1$. Otherwise
$S_{n+1}=S_n\le cn+D\le c(n+1)+D$, using $c>0$.

*Lower bound.* Let $c<t$; then $c<1$. Choose $K\ge N$ with $s_n>c$ for every
$n\ge K$, and put $D=\max\{1,cK-S_K\}$. We show $S_n\ge cn-D$ for every $n\ge K$
by induction. It holds at $n=K$. Let $n\ge K$ with $S_n\ge cn-D$. If
$S_n\le n\,s_n$, then
$$S_{n+1}=S_n+1\ge cn-D+1\ge c(n+1)-D,$$
using $c<1$. Otherwise
$$S_{n+1}=S_n>n\,s_n\ge cn\ge c(n+1)-D,$$
using $n\ge0$, then $c<1\le D$. $\blacksquare$

When $S_n$ is the number of ones among the terms $b_0,\ldots,b_{n-1}$ of a
sequence of zeros and ones, the hypothesis says that for $n\ge\max\{N,1\}$ the
term $b_n$ is one exactly when the proportion $S_n/n$ of ones before it is at
most the target $s_n$.
