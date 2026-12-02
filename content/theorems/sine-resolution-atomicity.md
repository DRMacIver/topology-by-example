---
name: Subcontinua crossing a sine fibre contain the fibre
kind: general
status: lean
lean: TopologyByExample.SineInsertion.fiber_subset_of_crossing
references:
  - {source: nadler-continuum-theory, locator: "2.27, pp. 28–30 (sine-insertion method)"}
---
## Statement

For a metric space $X$ and $p\in X$, define the *radial sine resolution*
$$R_p(X)=\{(x,t)\in X\times[-1,1]:x=p\text{ or }t=\sin(1/d(x,p))\},$$
with the product subspace topology. Let $\pi(x,t)=x$.
If a compact connected subset $C$ of $R_p(X)$ meets both
$\pi^{-1}(p)$ and its complement, then it contains all of $\pi^{-1}(p)$.

## Proof

Choose points of $C$ whose projections are $p$ and $b\ne p$.
The continuous function $(x,t)\mapsto d(x,p)$ has connected image on $C$,
so its image contains $[0,d(b,p)]$.
Fix $s\in[-1,1]$ and $\varepsilon>0$. There is
$0<r<\min\{\varepsilon,d(b,p)\}$ such that $\sin(1/r)=s$.
Indeed, sufficiently large values of
$\arcsin(s)+2k\pi$ are positive and have reciprocals this small.
Some $(x,t)\in C$ has $d(x,p)=r$, and its height is necessarily $t=s$.
Its product distance from $(p,s)$ is $r<\varepsilon$.
Thus $(p,s)$ lies in the closure of the compact set $C$, and hence in $C$.
$\blacksquare$
