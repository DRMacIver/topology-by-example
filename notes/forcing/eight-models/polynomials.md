# Bounded degree polynomials in signs

This and the next three notes give the modification for
$\mathfrak s=\aleph_1$. We want a family of $\aleph_1$ sign sequences
such that for every infinite subset of $\omega$ some sequence takes
both signs infinitely often on it. We will preserve a stronger
inequality through the iteration. It has to work for averages over
many possible letters of a tree, since restricting a fan to a single
letter would lose the [coding property](coding.md).

Here we prove the analytic facts and give the transfer operation for
one ultrafilter. The [labels](labels.md) specify which signs to use,
[the finite intersection proof](signs.md) shows that we can impose
the requirements on the ultrafilters, and
[the iteration proof](transfer.md) uses the operation at limits.

## The inequality

On a set of variables $I$ take square-free real polynomials in signs
$z_a\in\{-1,1\}$, $a\in I$. Write $z_L=\prod_{a\in L}z_a$ and
$[L]F$ for the coefficient at $z_L$. In products reduce $z_a^2=1$.
The constant $[\varnothing]F$ is the expectation for independent fair
signs. We allow countable supports, degree at most a fixed integer $d$,
and require a uniform sup norm bound on restrictions to finite sets
of variables. Restriction to $A$ keeps the monomials with $L\subseteq A$,
equivalently setting the other variables to zero in the multilinear
extension.

For a sign assignment $c$ and a model supplying the test sequences
the assertion we need is
$$
 \tag{5}
 \limsup_n\big(F_n(c)-[\varnothing]F_n\big)\ge0
$$
for all sequences in the model with uniformly bounded degree and
sup norm and
$$
 \tag{6}
 \sup_{L\ne\varnothing}\ \sum_n |[L]F_n|<\infty.
$$
The signs themselves are external to the model. Applying (5) to the
variables on a sequence of distinct integers and to their negatives
gives the splitting conclusion for that sequence. The role of (6)
is that a fixed bound can be tested by inequalities on finite signed
sums. Pure truth preserves finite conjunctions.

## Two estimates

First, finite-variable restrictions converge uniformly over the signs.
Second, in bounded degree and bounded sup norm,
$$
 \tag{7}
 \max_L |[L]F|\longrightarrow 0
 \quad\Longrightarrow\quad
 \|F\|_2\longrightarrow 0
$$
uniformly in the variable sets, with the norm for independent signs.
We prove both.

For a finite polynomial of degree at most $d$, the real cube
$[-1,1]^I$ has the same sup norm as the signs, by multilinearity.
Each homogeneous part has sup norm bounded by a constant depending
only on $d$ times that norm, by interpolating $F(tx)$ at $d+1$
fixed values of $t\in[-1,1]$. The symmetric multilinear form for
a part of degree $r>0$ has the same kind of bound on $r$ copies of
the real cube. Indeed the polarization formula averages the values
at $\sum_{a=1}^r\pm x_a$ with the product of the signs as weight,
divided by $r!$, and homogeneity costs at most $r^r$. Expanding
complex inputs into real and imaginary parts now bounds each
homogeneous polynomial on the complex unit polydisc by a constant
depending only on $d$ times the original bound. Also
$$
 \sup_{x\in[-1,1]^I}\sum_a|\partial_aF(x)|\le C_d\|F\|_\infty.
$$
Indeed the sum at $x$ is a directional derivative in a direction
of sup norm at most one. Use the multilinear forms with one slot
occupied by this direction.

To prove uniform convergence induct on $d$. Terms touching any fixed
finite set are uniformly convergent by induction, by grouping according
to the precise nonempty intersection of the monomial with this set.
The lower degree coefficient polynomials on the remaining variables
satisfy the same bound by averaging over the fixed signs with the
corresponding sign product. If convergence failed there would therefore
be a fixed $\eta>0$ and disjoint finite blocks on each of which the
nonconstant restriction has norm at least $\eta$. Indeed, for every
finite set of previous variables, differences between sufficiently
large restrictions have arbitrarily small contribution from monomials
touching those variables. A large difference then requires one of
the two restrictions on the remaining variables to have a large
nonconstant part.

Thin to blocks with a common positive degree $r$ having evaluations
of magnitude at least $\eta/d$. Multiply the inputs on each block
by a complex phase to make these homogeneous evaluations positive.
On the union of finitely many blocks multiply each block again by
an independent uniform $r$th root of unity. Mixed terms of degree
$r$ have mean zero and the individual block contributions add.
This contradicts the uniform complex bound as the number of blocks
increases. This proves convergence, in particular the existence of
$F(c)$ at every assignment. Norms and coefficients may be computed
from the finite restrictions.

For (7) use the inequality $\|G\|_2\le 3^d\|G\|_1$ in degree at most
$d$. For completeness, induction on the number of signs gives
$\|G\|_4\le 3^{d/2}\|G\|_2$. Write $G=A+zB$ at the last sign. The
fourth moment is $\mathbb E(A^4+6A^2B^2+B^4)$. Apply Cauchy–Schwarz
and the inductive bounds in degrees $d,d-1$ to bound it by
$3^{2d}(\|A\|_2^2+\|B\|_2^2)^2$. Constants give the base case.
Interpolation of the first and fourth norms gives the stated
inequality. Integrating the derivative estimate now gives
$$
 \sum_a\|\partial_a F\|_2\le C'_d\|F\|_\infty.
$$
For sup norm at most one the squared coefficients of all terms
touching a variable with $\|\partial_aF\|_2<\delta$ sum to at most
$\delta C'_d$, by summing the squared derivative norms there.
At most $C'_d/\delta$ variables remain, so only a bounded number
of other terms, including the constant. This proves (7) first
for finite restrictions and then in general.

A useful consequence of (5) is that for any sequence from the model,
uniformly bounded in degree and norm and converging coefficientwise
to $F$,
$$
 \tag{8}
 \limsup_n F_n(c)\ge F(c).
$$
The coefficientwise limit has the same bounds on finite restrictions.
Subtract it and work in the model. Thin the sequence so that at the
$k$th choice every previously marked coefficient has magnitude
$\le 2^{-k}$. Mark the finitely many now exceeding $2^{-k}$, finite
by Parseval. Each coefficient is marked at most once, so the resulting
subsequence satisfies (6). Its constants tend to zero. This proves
(8), also giving (5) without (6) when each nonconstant coefficient
tends to zero, by subtracting the constants.

## Transferring a polynomial through an ultrafilter

Use $D$ for an ultrafilter of [one of the three kinds](guides.md).
Think of a field $F_s$ as a name at that Boolean algebra, with
countable support of possible variables, uniform degree and sup norm
bounds. At a countable alphabet $s$ is a letter, at a Souslin tree
we can use a common countable level for a countable collection of
data, and at a vertex algebra $s$ is a tuple with Borel readings.
Assertions about $s$ hold modulo $D$ if their Boolean values belong
to $D$. A real-valued bounded field has a unique $D$-limit by compactness,
using finite partitions into small intervals. Changes on a set of
Boolean value zero do not affect any of these conventions.

A *germ* of a variable-valued map $a(s)$ means its equivalence class
under equality modulo $D$. Suppose we have an injective labelling
$\Lambda_D$ of germs by output variables, fixing constant germs.
The input variables are among the output variables. Only the
specified admissible inputs will be used. For distinct germ labels
$\lambda_1,\ldots,\lambda_r$ with representatives $a_1,\ldots,a_r$
define
$$
 \tag{9}
 [\{\lambda_1,\ldots,\lambda_r\}]K_D F
   =\lim_D [\{a_1(s),\ldots,a_r(s)\}]F_s.
$$
Use the same rule for the empty set, and zero for monomials not
represented. This is well defined by finite intersections, including
distinctness of the representatives on a set in $D$.

Every finite restriction on represented output variables is a limit
of the corresponding relabelled finite restrictions. Thus $K_D$
preserves linear combinations, degree bounds, sup norm bounds,
bounds on absolute nonconstant coefficients, and the constant
coefficient by its scalar limit. In particular all the bounds apply
if required just modulo $D$. A uniform norm bound on every finite
restriction implies countable support, since for each positive
threshold there are boundedly many coefficients above it by Parseval.
For use with parameters, all nonzero coefficients can be found from
a countable list of maps. For each integer $m>0$ list the input
monomials of magnitude at least $1/m$, padding up to the uniform
finite bound. A nonzero output can be found in one of these lists
at a $D$-fixed position, taking the threshold below its magnitude.
Fix the length and ordering of its variables modulo $D$ too. With
countable input enumerations this is a Borel procedure given Borel
germ labelling and the limit operator $\Phi$. Scalar limits use
countably many finite tests.

## Commuting with evaluation

Here is what we require of an external assignment $c$ for fields
in the model. Use the actual ultrafilter for the external tests,
extending the internal decisions.

* For all variable maps $a$ in the model,
  $\lim_D c(a(s))=c(\Lambda_D(a))$.
* For all uniformly bounded fields $R_s$ of bounded degree in the
  model with $\lim_D\max_L|[L]R_s|=0$, require
  $\lim_D R_s(c)=0$.

Then for every such bounded field $F_s$ in the model, without the
small-coefficient hypothesis,
$$
 \tag{10}
 \lim_D F_s(c)=(K_D F)(c).
$$
This assertion does not require a countable intersection in $D$.

To prove it, let $F'=K_D F$. In the model choose increasing finite
sets $A_k$ covering its support, including all variables of monomials
of absolute coefficient at least $1/(2k)$ for $k\ge1$. Choose
representatives $a_\lambda$ for the labels occurring. Consider the
following test at $s$.

1. The representatives on $A_k$ are distinct.
2. The restriction of $F_s$ to these representatives, relabelled,
   differs from $F'|A_k$ in sup norm by at most $1/k$.
3. Each coefficient of $F_s$ outside this restriction has magnitude
   at most $1/k$.

For each $k$ the test holds modulo $D$. The first two parts follow
from (9). If the last failed modulo $D$, select an offending monomial
on the failure set, fixing the length and choosing its variables
in order. Its germ monomial has absolute coefficient at least $1/k$
by (9) and involves a variable outside $A_k$, a contradiction.

Let $k(s)$ be the supremum of the successful indices, zero if
none. This is an internal field and tends to infinity modulo $D$.
At a finite positive $k(s)$ separate the indicated restriction and
the remaining polynomial. At zero use the whole field as remainder.
At infinity use zero remainder. Indeed unboundedly many successes at
this $s$ give distinct representatives for the whole support, exact
agreement of each coefficient, and no nonzero coefficient outside
these representatives. Uniform convergence then identifies the input
with the relabelling of $F'$.

The remainder has bounded sup norm and degree and maximum coefficient
tending to zero modulo $D$. Its evaluation has limit zero. On the
other part, approximate $F'$ uniformly by a fixed finite restriction.
All later restrictions have the same approximation bound, by
contractivity of restriction. On these finitely many labels the
representative signs agree with the output signs modulo $D$.
The error $1/k(s)$ tends to zero, so (10) follows. The argument
requires representative signs to agree simultaneously only on this
last fixed finite set.

In using (10) over $N_i(x)$, make the lists, success tests and
remainder field inside that model. The Boolean value of each
fixed success test belongs to the lifted filter there, so its
reading belongs to the actual filter by the trace assertion.
The small-coefficient tests on the one internal remainder field
transfer the same way. The two external requirements apply to
precisely these fields and maps. Norm bounds of finite restrictions
are absolute, so the uniform approximation is valid also at the
external assignment. This argument uses no enumeration of germs
outside the model.


This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
