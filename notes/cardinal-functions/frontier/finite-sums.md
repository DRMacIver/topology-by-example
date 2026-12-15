# The position of the continuum

Write a profile in the order ℵ₀, 𝔠, c, d, w, L, χ, |X| with ranks starting
at zero and no skipped ranks. Here c denotes cellularity. We first drop 𝔠,
retaining ℵ₀ and all six invariants. The inequalities c ≤ d ≤ w,
L ≤ w, χ ≤ w, d ≤ |X|, L ≤ |X| and w ≤ max(|X|,χ) leave 384 orders.
Lean's dense6List counts these and mem_dense6List_of_valid puts any valid
order on the list.

## The construction below the continuum

For the desired levels use the first seven infinite cardinals. Assume ℵ_ω ≤ 𝔠.
Prescribe any one of these 384 orders. Use the following summands.

* For d use the final-segment refinement on d points of the Cantor set. The
  uncountable densities in use are all successors. For d = ℵ₀ take the
  countable discrete space. Either way this gives (ℵ₀,d,d,ℵ₀,ℵ₀,d).
* For c use an Alexandroff duplicate of a c-point subspace of the Cantor set.
  This gives (c,c,c,ℵ₀,ℵ₀,c).
* For L take the Niemytzki example (ℵ₀,ℵ₀,L,L,ℵ₀,L).
* For χ use the countable dense subspace of a cube
  (ℵ₀,ℵ₀,χ,ℵ₀,χ,ℵ₀).
* For m = min(w,|X|) use the Sorgenfrey example (ℵ₀,ℵ₀,m,ℵ₀,ℵ₀,m).
* For |X| use a subspace of the Cantor set of the required size.

Take their disjoint sum. Each entry is at most the target by the displayed
constraints. In the weight coordinate we have max(m,χ) = w. Each other
target is attained by its own summand. Under this hypothesis every weak order
allowed by the inequalities occurs. This argument was checked on all 384
orders by the kernel computation Coverage.recipe_check. The implication
under ℵ_ω ≤ 𝔠 is Coverage.below_iff. The actual examples all lie strictly
below 𝔠.

## At the continuum

When the continuum is the largest level and d = 𝔠, the inequalities
imply w = |X| = 𝔠. A single space with countable cellularity, Lindelöf
degree and character and the other three coordinates equal to 𝔠
therefore suffices. We may raise the three small coordinates independently
by the duplicate, Niemytzki and countable dense examples. The finite labels
construction in the companion note is the proposed ZFC choice.

## Verification policy

The witnesses provide a positive implication. In particular no proof of
the consistency of a hypothesis by itself proves that a first-order
realisation sentence is consistent. The certificates use the existing
distinction between faithful consistency statements about a hypothesis
and topological implications formalised in Lean.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
