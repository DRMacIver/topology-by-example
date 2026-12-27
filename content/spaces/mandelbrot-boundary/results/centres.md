---
name: 'Accumulation of centres'
status: lean
lean: TopologyByExample.derivedSet_quadraticCentres
order: 2
---
## Statement

Let $P$ be the set of *centres*, the parameters $c$ for which $f_c^n(0)=0$
for some $n>0$. The set of accumulation points of $P$ in the plane is exactly $B$.

## Proof

*Accumulation implies membership in $B$.* Each centre belongs to the interior of $M$.
Indeed a critical return is superattracting, so a small disc about zero is carried
strictly inside itself by the return map, also for nearby parameters.
Fix a centre of period $p$ in an interior component $V$. On $V$ the holomorphic maps
$c\mapsto f_c^{pn}(0)$ are uniformly bounded by the
[escape test](../../mandelbrot-set/results/escape-test.md). Near the chosen centre
they converge by contraction. Vitali's theorem gives convergence throughout $V$.
At another centre in $V$ the sequence is periodic, so it must be constant, equal
to zero. Hence every centre of $V$ solves $f_c^p(0)=0$, a nonzero polynomial equation.
Only finitely many occur there. This excludes accumulation in the open interior,
and closedness of $M$ excludes it outside $M$.

*Membership in $B$ implies accumulation.* Suppose a disc around $b\in B$ contains no
centre. Shrink it to avoid zero. For $n\ge2$ the holomorphic functions
$f_c^n(0)/c$ omit $0$ and $1$ there. Indeed $f_c^n(0)=c$ implies $f_c^{n-1}(0)=0$.
Their values at $b$ are bounded. Schottky's theorem therefore bounds them uniformly
on a smaller disc, making $b$ interior to $M$. This contradiction proves that every
neighbourhood meets $P$, and $b$ itself cannot be a centre. $\blacksquare$
