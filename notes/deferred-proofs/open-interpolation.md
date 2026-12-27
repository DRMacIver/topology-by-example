# TBE-OP-2838. Local interpolation on the circle

Target `TopologyByExample.OpenProblems.Opit2Ch38To55.GrahamHareKornerEveryI0SetIsI0OfOpen`.
I checked Graham–Hare, Colloq. Math. 127 (2012), 1–15, DOI 10.4064/cm127-1-1,
§2.3, p. 5. They restate the connected case with the same conclusion and cite
Graham–Hare–Ramsey, Union problems for I0 sets, Acta Sci. Math. (Szeged) 75
(2009), 175–195. A corrigendum to Lemma 3.4 is in 76 (2010), 487–488.
The original article and corrigendum have public abstracts but the university
repository restricts both full texts to its own network. This is an independent
argument, using only compactness, Baire, complex arithmetic and absolutely
convergent series.

## Notation and elementary approximation

Write [z](n) = z^n. A polynomial is a finite family of complex multiples of these,
with mass the sum of absolute coefficients, bounding every value in modulus.
Call S contained in E character-approximable at V if there is a fixed C so that
for every z in the circle, [z] on S can be approximated uniformly with arbitrary
accuracy by polynomials with points in V and mass at most C. Call this property
Char(S,V). It is enough for every unit-bounded function on S to admit one-step
approximation with error ≤ 1/2 and mass ≤ K. Iterating on scaled residuals gives
arbitrary accuracy with mass ≤2K. Later we will also take the infinite sum of
these steps on E.

## Gluing character approximations

For every neighborhood V of 1 choose a neighborhood W of 1 with the following
property, independent of S,T. Char(S,W) and Char(T,W) imply Char(S∪T,V).
Here is the argument. Choose a small arc R around 1 with room inside V.
There is N such that every z is t^N with t in R by the argument parametrization
of the circle. Choose W containing 1 so small that R times W^N lies in V.
(Equivalently, work with balls and triangle inequalities. If the ball of radius
2r around 1 lies in V and t is in the ball R of radius r, take W of radius
r/(N+1).)

Induct on k up to N to approximate [t^k] on S∪T, allowing support in R W^k
and a mass bound C_k. Base polynomial one. If Q approximates [t^k] on S∪T,
choose L supported in W approximating [t^k] on S and M supported in W
approximating [t] on T. Use

    Q' = [t] L + (Q-L) M.

Its mass is at most C_S + (C_k+C_S) C_T and its support is allowed
(take W ⊆ R). On S the error is bounded by η + 2η C_T and on T by
η + (C_k+C_S)η if each approximation had error ≤η. The errors can therefore
be made as small as desired. No uniform bound on N as V shrinks is needed.

By iterating, for each fixed finite index set I there is a W chosen in advance
so that arbitrary unions of I pieces having Char at W have Char at V. In
particular every finite subset has Char at every neighborhood of 1, since
each singleton admits exact constant interpolation.

## The number of pieces is independent of the neighborhood

Use the given I₀ property. Each additive character of ℤ is [z] with z its
value at 1. Write D for the closed unit disk. For each m,K in ℕ, consider functions
in D^E approximated on E with error ≤1/8 by m terms, coefficients in the closed
ball of radius K. This set is compact as a projection of a closed subset
of the compact product parametrizing the function, coefficients and points.
The sets cover D^E. By Baire some m,K give nonempty interior O. Fix them.

First obtain a global uniform bound for accuracy 1/4 on E. There are a fixed
function h in O and finite F ⊆ E such that every function in D^E agreeing on F
with h is in O. For a given target f of norm ≤1 replace f by h on F and use the
m terms, with mass ≤ mK. Correct the difference on F by a linear combination
of fixed approximants to the singleton indicators to accuracy 1/(16(|F|+1)),
using I₀. Coefficients of that combination have modulus ≤2, so the total
added error is ≤1/8 and the added mass is bounded independently of f.

Choose a finite δ-net J on the circle with mKδ ≤ 1/8. Reserve the fixed number
|J|^m of pieces for the tail and one piece for finite exceptions. Given a
neighborhood V of 1, use the preceding gluing lemma to prescribe a sufficiently
small W in advance. Cover the compact parameter space of m circle points
by finitely many closed boxes c_j W' with W' a compact neighborhood of 1
inside W. Refine the compact approximation set by requiring the points
to lie in one such box. Their union contains the open set O. By Baire one
refinement has nonempty interior. Hence there is a finite F' ⊆ E outside which
all unit-bounded targets admit the m-term approximation, now with points
x_j satisfying x_j/c_j in W for the same centers c_j for all targets.

Partition E minus F' according to the tuple in J^m approximating the m
numbers c_j^n at n. On the cell with tuple d, replace the points by x_j/c_j
and the coefficients by their products with d_j. Every resulting point
lies in W. The extra error is ≤mKδ and the mass ≤mK. Each cell has arbitrary
character approximation at W by iteration. Glue the finite exception set and
these cells to obtain Char(E,V).

## Exact interpolation

Replace each atom of a global 1/4-approximant of mass ≤K' by a V polynomial
approximating that character to accuracy 1/(4(K'+1)) on E and of mass ≤C.
The result has mass ≤K'C and error ≤1/2. For an open U containing w, take
V=w⁻¹U and apply the approximation to f(n)/w^n before multiplying by [w].
This gives one-step interpolation on U. Iterate on scaled residuals of f.
The terms of the kth correction have total mass ≤ M K'C 2⁻ᵏ where M>0
bounds f. Adjoin a dummy zero term at every step, with point w. The disjoint
union of these finite index sets is countably infinite. Reindex by ℕ using
any bijection. Absolute summability is preserved, and the pointwise sums
equal f since grouping by stage leaves exponentially small residuals.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
