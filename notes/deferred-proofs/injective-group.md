# TBE-OP-4423. An injective group that fails FSIN

The present catalogue entry is
`TopologyByExample.OpenProblems.Opit2Ch38To55.BouziadTroallicInjectiveGroupIsFsin`.
Companion TBE-OP-4576 (bounded groups) is already resolved separately. The
preprint of Peng, Xie and Yang, [arXiv:2611.01802v1](https://arxiv.org/abs/2611.01802v1),
Theorems A/B, §§2.3–4 and Propositions 5.2 and 5.3, uses a Hilbert-ball theorem, measure
algebra and probability coupling. The following elementary variant avoids new Banach
space theory and replaces those extension results by direct metric arguments.

## Averaging and the two probability groups

An average E is a linear form on real-valued functions taking constants to themselves
and preserving nonnegativity for bounded functions. All inequalities below concern
bounded functions. Existence of pointwise ultralimits of averages on the bounded
functions follows by compactness of real closed intervals. Extend linearly to all
functions by the algebraic vector space extension theorem, without asserting any
positivity for unbounded functions. Apply this to the uniform grids of mesh 1/n in
the interval, obtaining probability t for the event r<t. Add a fair independent
bit to this random variable. On the space V of streams of such seeds, iterate this
average over finitely many coordinates, using an arbitrary fixed stream afterward,
then take an ultralimit. This produces an average agreeing with finite iterated
averages on each finite-prefix function. In particular the head seed can be averaged
independently of the tail, and any prescribed bit flips preserve the averages.

A horizontal space U has an average P and a sequence of independent uniform variables
u_i (only their finite threshold laws matter). Examples are V itself and V×V with
iterated averaging, using the first factor to supply u_i. On U×V write E for the
iterated average, horizontal after vertical. Consider all [0,1]-valued functions h
depending on only a finite vertical prefix, with arbitrary horizontal dependence.
Use the distance d(h,g) = E |h-g| and complete. Call the resulting metric space C.
The indicators, with symmetric difference and the same distance, yield a commutative
group whose metric completion B is a Boolean group isometrically included in C.

## Uniform extension of fractional functions

The loss L(h,g) = E (h-g)² extends continuously to C×C because changing either
argument changes it by at most twice its distance. We have d² ≤ L ≤ d by averaging
the square of |h-g| minus its mean. The midpoint operation extends too, and
L(mid(h,g),z) = (L(h,z)+L(g,z))/2 - L(h,g)/4.

Given a uniformly continuous map f from a subset A of any uniform space X into C,
choose symmetric entourages U_n with U_0 universal, U_{n+1} cubed inside U_n,
and d(f(a),f(b)) ≤ 2⁻ⁿ on U_n. The path pseudometric on X arising from the infimum
of 2⁻ⁿ over U_n containing a pair has pseudodistance at least half this infimum by
the existing metrization lemma. Hence a uniformly continuous pseudometric ρ
dominates d(f(a),f(b)) on A. For each x minimize over h in C

    D(x,h) = sup_{a∈A} ( L(h,f(a)) - ρ(x,a) ).

Use a constant extension if A is empty. Otherwise this supremum is finite. It is
2-Lipschitz in h and 1-Lipschitz in x. The midpoint identity gives a deficit of
at least d(h,g)²/4. Every minimizing sequence is Cauchy, so the minimum is attained
and unique. For ρ-nearby x,y compare both minimizers at x to see that their squared
distance is at most 4ρ(x,y). At an anchor a, f(a) attains zero and is the minimizer.
This proves the required uniform extension without a Hilbert space theorem.

## Rounding on finite vertical cylinders

Let E_n h average over the unknown vertical tail after the first n seeds. It depends
on those n seeds and retains U. Its products with prefix functions average as for h.
F_n h is the indicator that the real part of the next seed is smaller than E_n h.
For each fixed horizontal variable, F_n is 1-Lipschitz in the averaged absolute
difference, by nested thresholds. Write D_n(h)(u) for the vertical mean square
error, decreasing in n by the projection identity. Set

    A(h) = E h(1-h),     a_i(h) = E (E_i h - E_{i-1} h)²   (i≥1).

The a_i sum to at most one, and their tail above n is P D_n. For h,g with
d(h,g) small the sum of |a_i(h)-a_i(g)| is uniformly small. Indeed use the
difference of squares, the projection identity also for h-g, and
|xy| ≤ η x² + y²/η with x the sum of the two increments. The sum is bounded by
4η + d(h,g)/η. Also A is 1-Lipschitz.

For A(h)>0 select the last index i≤the prefix length with

    u_i < p_i(h) = min(1, a_i(h)/A(h)²),

defaulting to 0. At larger indices the probability is zero, so any longer finite
bound gives the same answer. For A=0 select the full prefix length instead.
Return the indicator R(h) obtained by rounding at the selected level. Whenever
A(h),A(g) ≥ θ>0, the probability of different selections is bounded by
the sum of |p_i(h)-p_i(g)|, at most
θ⁻² ∑|a_i(h)-a_i(g)| + 2θ⁻⁴ d(h,g). When selections agree use the vertical
Lipschitz estimate at that common index and then average horizontally.

To control the remaining points let N be least with P D_N ≤ A. If A=0 the
selected-level error is zero. If N>0 then ∑_{i≥N}a_i = P D_{N-1} > A.
The probability of selecting below N is exactly the product of rejections for
i≥N. This is at most 1/(1+∑_{i≥N}a_i/A²) ≤ A since 1-min(1,x) ≤ 1/(1+x).
For selections ≥N monotonicity on each fiber gives D_selected ≤ D_N.
Thus P D_selected ≤ 2A. The triangle inequality through E_n h, the identity
E_vertical |E_n h-F_n h| = 2 E_vertical ((E_n h)(1-E_n h)), and
|h-E_n h| ≤ η + (h-E_n h)²/η give

    d(h,R(h)) ≤ η + 2A/η + 6A  for every η>0.

This proves uniform continuity near A=0 and shows R fixes all indicators in the
completion. Its extension to C is the needed uniform retraction. In particular B
is an injective uniform space. This varying cutoff replaces the separate splicing
argument of the source and the independent last-success test replaces the
exponential coupling.

## The topological group

Let B be as above with U=V, and let A be the same construction using U=V×V.
The group of sequences B^ℕ acts on A by flipping the bit of vertical seed i
when the horizontal point belongs to the indicator b_i. First do this on finite
cylinders from B. These maps preserve the distance in A by the flip law, and
depend continuously on b when evaluated on any finite cylinder a. Indeed change
in a prefix of length n is bounded by the sum of the first n changes in b.
By density these automorphisms extend and give a continuous isometric action of
B^ℕ on A. Take G = A ⋊ B^ℕ with product topology. Its left uniformity is exactly
the product of the invariant uniformities, so G is injective componentwise.

Write q_n for the event of a true nth vertical bit, and c_n for the element of
B^ℕ flipping that bit unconditionally and no others. Then c_n→1. Its action sends
q_n to the complement and fixes every q_m for m≠n. The complement has distance
1 to q_n and ≥1/2 to every other q_m by the triangle inequality and symmetry.
The distance of the A-coordinate of the inverse to the set of q_m is bounded
and right uniformly continuous. At (q_n,1) it is zero and at (q_n,c_n) it is
at least 1/2 although the left differences tend to 1. This is exactly the failure
of the catalogue's handedness of FSIN.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
