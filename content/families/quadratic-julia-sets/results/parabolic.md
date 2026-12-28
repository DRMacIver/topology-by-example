---
name: 'Parabolic periodic points lie on the Julia set'
status: lean
lean: TopologyByExample.mem_juliaSet_of_isOfFinOrder_deriv
order: 22
---
## Statement

Let $p\ge1$ and $f_c^p(z)=z$. If $(f_c^p)'(z)$ is a root of unity,
then $z\in J_c$.

## Proof

Replace the return map by a positive power $F$ so that $F'(z)=1$.
It is a polynomial of degree greater than one. By the Leau–Fatou flower
theorem an orbit of $F$ converges to $z$ without ever reaching it.

The periodic point $z$ lies in $K_c$. If it were interior, the iterates
of $F$ would be uniformly bounded on a disc about $z$. On the tail of
the convergent orbit these iterates converge pointwise to $z$. Since
this tail has a limit point in the disc, Vitali's theorem gives locally
uniform convergence to the constant $z$. The derivatives at $z$ would
converge to zero, whereas they all equal one. $\blacksquare$
