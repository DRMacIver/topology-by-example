---
name: 'Choosing the blocks'
order: 2
status: lean
lean: TopologyByExample.PengWuPowers.blocks_exist
---
## Statement

For each $n\geq 0$ there are rows $a_\xi>\xi$ followed by $n+1$ columns
$b_{\xi,j}$, all before the next row, such that
$\max_{j\leq n} w_{b_{\eta,j}}(a_\xi)\geq1$ whenever $\xi\leq\eta$.

## Proof

Put $\delta=1/(4(n+1))$. For each row $a$ use Kronecker’s theorem
to choose an integer $p\geq0$ with all $\{pt_{a,r}\}$ in
$$
 \left(\frac{1}{n+1},\frac{1+\delta}{n+1}\right).
$$
There are no frequency conditions for $n=0$. On an unbounded set
$X\subseteq\omega_1$ fix the same $p$ and put all the $s_b$ for
$b\in X$ in one half-open interval of length $\delta$. Both choices
use the fact that a countable union of bounded sets is bounded.

Use [consecutive oscillations](consecutive.md) of length $np+1$ in
$X$. On the resulting unbounded set of rows we can choose arbitrarily
high blocks, taking columns numbered $0,p,\ldots,np$. At an earlier
row $a$ their counts differ from the first by $jp$. For each $r$ at
most one of the $n+1$ fractional parts in the block lies in $[0,\delta)$.
Indeed, for $i<j$ the phase difference, after removal of an integer,
is $(j-i)\{pt_{a,r}\}+s_{b_j}-s_{b_i}$. It lies strictly between
$\delta$ and $1-\delta$ by the bounds above.

Some column therefore avoids $[0,\delta)$ at all $n$ frequencies.
Each summand in that column is at least $-1/\delta$. Its vertical
shift exceeds $1+n/\delta$, giving the desired inequality. Recursively
choose each row above its index and all preceding blocks, and then a
block beyond that row. $\blacksquare$
