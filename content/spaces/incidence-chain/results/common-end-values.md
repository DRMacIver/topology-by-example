---
name: Equal values at the ends
order: 2
status: lean
lean: TopologyByExample.IncidenceChain.same_ends
---
## Statement

Every continuous real-valued function on the [incidence chain](../index.md)
takes the same value at the two ends.

## Proof

Let $f$ be continuous. For each integer $i$ put $x_n=(i,n)$ and take
open neighbourhoods $W_n$ of $x_n$ on which $|f-f(x_n)|<1/(n+1)$.

By the [neighbourhood intersection result](meeting-neighbourhoods.md),
for all but countably many vertices $y$ of heights $i-1,i,i+1$ every
neighbourhood of $y$ meets all but finitely many $W_n$. It follows that
$f(x_n)\to f(y)$. Indeed, intersect $W_n$ with a neighbourhood on which
$|f-f(y)|<\varepsilon/2$ and take $n$ so large that $1/(n+1)<\varepsilon/2$.

Thus $f$ has a common value on all but countably many vertices at these
three heights. Consecutive triples overlap in uncountably many vertices,
so this value is independent of $i$. Both ends are in the closure of its
level set, which is closed. $\blacksquare$
