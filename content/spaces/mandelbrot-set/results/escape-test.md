---
name: 'A uniform escape test'
status: lean
lean: TopologyByExample.mem_mandelbrotSet_iff
order: 1
---
## Statement

For $c\in\mathbb C$, $c\in M$ if and only if $|f_c^n(0)|\le2$ for every $n\ge0$.

## Proof

*Boundedness from the test.* The bound $2$ suffices in the definition.

*Necessity.* If $|c|>2$, the first iterate has modulus $|c|$. For $|z|\ge |c|$,
$$
|f_c(z)|\ge |z|^2-|c|\ge (|c|-1)|z|.
$$
The critical orbit is then unbounded. If $|c|\le2$ and an iterate has modulus $R>2$,
every $|z|\ge R$ satisfies $|f_c(z)|\ge(R-1)|z|$, again giving escape. $\blacksquare$
