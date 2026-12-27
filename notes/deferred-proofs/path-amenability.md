# Path group amenability

TBE-OP-0674 in Opit2Ch38To55 uses the group of continuous paths in the
identity component of the orthogonal group on real Euclidean 3-space.
A mean is a positive normalized linear functional on bounded right
uniformly continuous real functions invariant under left translation.
Checked V. Pestov, arXiv:2008.00344, §2 Corollary 6 (pp. 5–6), the
deduction from Malliavin and Malliavin via asymptotic invariance of
nonlinear Wiener measure.

The proof below uses finite walks. We checked the statement and deduction in
Pestov, without relying on the argument in the 1992 paper.

## Detailed finite proof

Work first in a compact metric group K with bi-invariant metric, whose
nearby points can be joined by a Lipschitz arc contained in a small ball
about the starting point. More precisely for any d>0 there is r>0 such
that points less than r apart have a Lipschitz arc of diameter from the
starting point at most d. The following arguments only use bounded real
functions and finite products of Borel probability measures.

1. A walk through n+1 values v_0,…,v_n with steps smaller than r has a
Lipschitz interpolant. Take arcs extended constantly outside [0,1], and
on each subinterval [i/n,(i+1)/n] use the ith arc with parameter nt-i.
In particular continuous paths can be uniformly approximated by Lipschitz
paths, by taking a sufficiently fine mesh and using uniform continuity.
For uniform estimates it suffices that the interpolant remain d-close to
v_i on the ith interval, including its endpoints.

2. Put Ω=K^(n+1), with product Haar probability. A sample ω gives values
v_0=ω_0, v_{i+1}=ω_{i+1}v_i. Round each v_i to a member of a fixed
countable dense set within r/8 using the first point that works. This
gives a measurable ℕ-valued code in each coordinate. Pick for every code
a path interpolating the rounded tuple as above when possible, arbitrary
otherwise. Every bounded function on the path group then has a bounded
measurable pullback by this selector s because the code space is countable.
If the increments except the initial one have displacement ≤r/2, every
selected path stays within d+r/8 of each left endpoint value throughout
its interval. Take r≤d to keep this ≤2d.

3. Use the density ψ(ω)² relative to Haar product, where
ψ(ω)=∏_{i=1}^n φ(ω_i) for a nonnegative radial Lipschitz cutoff supported
at distance ≤r/4 from 1 and normalized to ∫φ²=1. For instance, normalize
max(0,r/4-dist(x,1)) by its nonzero root-mean-square. All ψ are continuous.
The mean of F at this mesh and scale is ∫ψ²(F∘s). These are positive
normalized linear averages and are bounded whenever F is bounded.

4. A translating Lipschitz path a of constant L gives a permutation of Ω
by ω_i↦a_i ω_i (a_{i-1})⁻¹, with a_i=a(i/n) and a_{-1}=1. This permutation
σ preserves product Haar probability and changes each v_i to a_i v_i.
Radiality and bi-invariance imply |φ∘σ_i-φ|≤C L/n at i>0, C the Lipschitz
constant of φ. The initial factor is constant 1. Each affinity
I_i=∫φ_i(φ_i∘σ_i) is in [0,1] since 2(1-I_i)=∫(φ_i-φ_i∘σ_i)². The product
integral formula gives
 ∫(ψ-ψ∘σ)²=2(1-∏I_i) ≤ 2∑(1-I_i) ≤ (n+1)(C L/n)².
For |F|≤M the difference between ∫ψ²(F∘s∘σ) and ∫ψ²(F∘s) is therefore
at most M times a quantity tending to 0 in n for fixed d,a. Indeed by
measure preservation subtract ∫(ψ∘σ)²(F∘s∘σ) and use
 t |u²-v²| ≤ (u-v)² + t²(u²+v²)
for any fixed t>0, with t chosen small and then n large.

5. On the support of ψ all noninitial increments are at most r/4 from 1.
Taking n large, the transformed increments are at most r/2 from 1.
Hence a⋅s(ω) and s(σ(ω)) are within 4d+L/n uniformly on [0,1].
For each fixed left translation g choose a Lipschitz approximation a
within d of g. The same estimate with d added holds for g⋅s(ω).
Right uniform continuity gives ∫ψ²(F(g⋅s(ω))-F(s(σ(ω)))) small.
This holds for all sufficiently small d and then for all sufficiently large
n, depending on d. Take a common ultralimit of the averages along this
iterated filter to obtain a positive normalized left-invariant mean.

6. Orthogonal group geometry. Give the group of all linear isometries of
a finite-dimensional real inner product space its operator distance. This
metric is bi-invariant and induces the strong topology by compactness
(the unit sphere condition is closed and the operator norms are bounded).
For T near 1 with ||T-I||<1 and 0≤t≤1, put
 A_t x = (1+t)x + (1-t)T x,   B_t x = (1-t)x + (1+t)T x.
The equal squared norms follow by expansion. Since ||A_t x||≥||x||,
A_t is injective and hence bijective in finite dimension. The isometry
P_t satisfying P_t A_t x=B_t x starts at I and ends at T.
For y=A_t x, ||P_t y-y|| ≤ 2||T-I|| ||y||. Also
 ||P_s y-P_t y|| ≤ ||A_t x-A_s x||+||B_s x-B_t x||
                 ≤ 2|s-t| ||T-I|| ||y||.
This supplies the small Lipschitz arcs. Their images are in the identity
component. Translate them to arbitrary pairs by group multiplication.
Finally transport the resulting mean along the given presentation of the
path group. The problem only asks for dimension 3.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
