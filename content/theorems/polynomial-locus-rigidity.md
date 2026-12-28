---
name: 'A boundary inclusion determines both polynomials'
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.Unicritical.HasMonicGrowth.frontier_subset_iff
---
## Statement

Fix an integer $d\ge2$ and complex polynomials $A,B,P,Q$.
For $A_0=A$ and $A_{n+1}=A_n^d+P$ let $L(P,A)$ be the
set of complex $t$ for which $(A_n(t))$ is bounded. Define $L(Q,B)$
in the same way. Suppose $A,B$ are monic of the same positive degree
$r$, and $P,Q$ have degree less than $dr$, allowing zero polynomials.
Then
$$
 \partial L(P,A)\subseteq L(Q,B)\quad\Longleftrightarrow\quad
 P=Q\ \text{ and }\ A=B.
$$

## Proof

Suppose the inclusion holds. The [escape test and leading coefficient
bound](polynomial-locus-leading-coefficients.md) show that the
coefficients leading the nonzero differences $A_n-B_n$ are uniformly
bounded. Indeed all the $|A_n|$ and $|B_n|$ are bounded on the first
boundary by $\max(2,|P|,|Q|)$, a bounded function there.

For $n\ge1$, $A_n$ and $B_n$ are monic of degree $s=d^nr$.
In the identity
$$
 A_{n+1}-B_{n+1}=(A_n-B_n)\sum_{j=0}^{d-1}A_n^{d-1-j}B_n^j+P-Q
$$
the sum has degree $(d-1)s$ and leading coefficient $d$. If
$A_n-B_n$ is nonzero, the product has degree at least $s$,
strictly higher than that of $P-Q$. Thus the leading coefficient
of the difference multiplies by $d$ at each subsequent step.
Boundedness rules this out.

Now $A_1=B_1$ and $A_2=B_2$ give $P=Q$ and then $A^d=B^d$.
Monicity gives $A=B$. Conversely, equal data give equal closed loci.

Two applications are [comparison of marks](../families/marked-mandelbrot-sets/results/comparison.md)
and [recovery of a quadratic parameter](../families/quadratic-julia-sets/results/containment.md). $\blacksquare$
