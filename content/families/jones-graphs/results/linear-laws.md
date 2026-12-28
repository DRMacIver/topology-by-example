---
name: 'A finite obstruction to prescribing graph symmetries'
order: 39
status: lean
lean: TopologyByExample.JonesAdditive.Row.failed
---
## Statement

A *motion* is a plane map
$$
H(x,y)=(h(x),h'(x)y+b(x))
$$
where $h$ is a real analytic homeomorphism of the line with positive
derivative and $b$ is continuous. It is a homeomorphism, since one
can recover $x$ by $h^{-1}$ and then solve for $y$ continuously.

Consider the following *laws* on a function $f\colon\mathbb R\to\mathbb R$.

* Additivity requires $f(x)+f(y)=f(x+y)$.
* Prescribing a point $(a,c)$ requires $f(a)=c$.
* Invariance under a motion requires $f(h(x))=h'(x)f(x)+b(x)$ for
  every $x$. This says precisely that the motion preserves the graph.

A system is *solvable* if some $f$ satisfies all its laws.
We describe finite tests on a system $A$ with one further law $L$.
A *schema* on $n$ coordinates is a finite list of equations.
Each equation specifies a law of $A$ or the place for $L$, and a
triple of indices $i,j,l$ from the $n$ coordinates, allowing repetitions.
For a coordinate tuple $z$ and a tuple of heights $v$, the corresponding
condition on $z$ and residual $R(z,v)$ are as follows.

| Law | Coordinate condition | Residual |
| --- | --- | --- |
| Additivity | $z_i+z_j=z_l$ | $v_i+v_j-v_l$ |
| Point $(a,c)$ | $z_i=a$ | $v_i-c$ |
| Motion $H$ | $z_j=h(z_i)$ | $v_j-h'(z_i)v_i-b(z_i)$ |

An *obstruction* is a tuple $z$ satisfying all coordinate conditions
and a tuple of real coefficients $\lambda$ such that
$$
\sum_r\lambda_r R_r(z,v)=1
$$
for every $v$, where $r$ ranges over the equations.

If $A\cup\{L\}$ is unsolvable then some schema has an obstruction
with the entries of $z$ pairwise distinct.

## Proof

*Linear dependence.* In the free real vector space on symbols
$e_x$ for $x\in\mathbb R$ and a further symbol $e_*$, write each
residual at actual inputs as a vector. Replace the height at $x$
by $e_x$ and the constant one by $e_*$. Use every instance of
every law at inputs satisfying its coordinate condition.

If $e_*$ were outside the span of these vectors, a linear functional
could be chosen to vanish on them and take value one at $e_*$, by
extending a basis. Its values on the $e_x$ would give a solution.
Thus $e_*$ is a finite linear combination of the vectors.

*Encoding.* List the distinct inputs occurring in this combination
as $z$ and use their indices in the schema. For unused entries of
a triple repeat an input. Assigning arbitrary heights $v$ to these
distinct inputs and evaluating the linear combination gives the
required identity. $\blacksquare$
