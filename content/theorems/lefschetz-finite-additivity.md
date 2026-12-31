---
name: Distributing the Lefschetz number over the fixed set
kind: general
concerns: {properties: [compact, cw-complex, fixed-point-property]}
status: lean
lean: TopologyByExample.Lefschetz.exists_index
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[CW-complex](../properties/cw-complex.md). There is an assignment
$I(U,f)\in\mathbb Q$ to every subset $U\subseteq X$ and every
continuous map $f\colon X\to X$ with the following properties.

- $I(X,f)$ is the [Lefschetz number](lefschetz-local-additivity.md) $L(f)$.
- For disjoint $U,V$ we have $I(U\cup V,f)=I(U,f)+I(V,f)$.
- If $f$ has no fixed point in $U$, then $I(U,f)=0$.
- If $f$ and $g$ have the same fixed points in $U$ and agree on a
  neighbourhood of each of those points, then $I(U,f)=I(U,g)$.

The subsets need not be open or closed. The assertion is one of
existence. It gives neither uniqueness nor countable additivity.

## Proof

At $x\in X$ consider all functions $t$ from continuous self-maps to
$\mathbb Q$ such that $t(f)=0$ when $f(x)\ne x$, and $t(f)=t(g)$
when $f$ and $g$ agree near $x$. Call such a function a test at $x$.
Form the rational vector $v(f)$ with coordinates $t(f)$ indexed by
all pairs $(x,t)$.

We first show that every finite relation
$\sum_i a_i v(f_i)=0$ implies $\sum_i a_i L(f_i)=0$.
Fix $x$. Choose an open neighbourhood $U_x$ so small that each
$f_i$ moving $x$ carries $U_x$ off itself, and any two $f_i$ agreeing
near $x$ agree on $U_x$. For a singular simplex $\sigma$ in $U_x$
and a simplex $\tau$ meeting $U_x$, the coefficient of $\tau$ in
$(f_i)_\#\sigma$ depends only on the germ of $f_i$ at $x$ and is
zero when $f_i$ moves $x$. On this finite family the coefficient
therefore agrees with a test at $x$. Extend it by zero on all other
germs.

It follows that $\sum_i a_i(f_i)_\#$ sends each simplex in $U_x$ to
a chain supported off $U_x$. The [finite approximation and trace
argument](lefschetz-local-additivity.md) now applies to this weighted
sum, giving $\sum_i a_i L(f_i)=0$.

Consequently $v(f)\mapsto L(f)$ defines a linear functional on the
span of the vectors $v(f)$. Extend it to a linear functional $\ell$
on the whole product of the coordinate spaces by extending a basis.
For $U\subseteq X$ set
$$
I(U,f)=\ell\bigl((\mathbf 1_U(x)t(f))_{x,t}\bigr).
$$
The first two properties follow from the choice and linearity of $\ell$.
The other two follow coordinate by coordinate from the definition of a
test. $\blacksquare$
