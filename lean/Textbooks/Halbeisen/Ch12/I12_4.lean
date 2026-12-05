/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.4: Carlson's Lemma

The item asserts that, for a fixed Ramsey partition-family `C`, every colouring of the finite partitions with
`n` blocks by `r` colours is monochromatic on the star-neighbourhood `(S₀, Xbar)^(n)*` of some infinite partition
`Xbar` in `C` lying in a given dual Ellentuck neighbourhood `(S₀, X₀)^ω` with `|S₀| = n`. The statement uses the
glossary notions `IsRamseyPartitionFamily`, `dualEllentuckNbhd`, `dualEllentuckStarNbhd` and `IsCDense`, and the
colouring is a total function on finite partitions whose values on `(ω)^(n)` are the only ones that matter. The
standing pair `(S₀, X₀)` of the notation is an explicit hypothesis, `IsDualEllentuckPair S₀ X₀`.

The item's statement reads "and `X ∈ 𝒞`" after the dual Ellentuck neighbourhood, with `X` appearing nowhere else.
The clause is read as `X₀ ∈ 𝒞`, the membership of the neighbourhood's own partition `X₀` in the family, and is
stated as the hypothesis `hX₀`; the conclusion forces it anyway, since `𝒞` is closed under refinement. Three
claims of the proof are stated as separate theorems, in the setting of the proof: the remark that some colour
class is dense in a neighbourhood, Claim 1, and the extension step left to the reader as Claim 4*. In Claim 4* the
book's density levels are corrected to the levels of the sets they concern (see its docstring).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.4. Carlson's Lemma: for a Ramsey partition-family `C`, an `r`-colouring of the finite partitions
with `n` blocks, and a dual Ellentuck neighbourhood `(S₀, X₀)^ω` with `|S₀| = n` and `X₀ ∈ 𝒞`, some infinite
partition `Xbar` in `C` and in `(S₀, X₀)^ω` has a monochromatic star-neighbourhood `(S₀, Xbar)^(n)*`. -/
theorem carlson_lemma (C : Set (Set (Set ℕ))) (hC : IsRamseyPartitionFamily C)
    (r n : ℕ) (hr : 0 < r) (hn : 0 < n) (colour : Set (Set ℕ) → Fin r)
    (S₀ X₀ : Set (Set ℕ)) (hS₀ : IsDualEllentuckPair S₀ X₀) (hcard : S₀.encard = (n : ℕ∞)) (hX₀ : X₀ ∈ C) :
    ∃ Xbar ∈ dualEllentuckNbhd S₀ X₀ ∩ C, ∃ c : Fin r, ∀ U ∈ dualEllentuckStarNbhd S₀ Xbar n, colour U = c := by
  sorry

/-- Halbeisen 12.4 (within the proof, unnumbered: colour_class_dense). In the setting of the lemma (so with
`X₀ ∈ 𝒞`), for every colouring of the finite partitions with `n` blocks by `r` colours, some colour `c` and some
`X'` in `(S₀, X₀)^ω ∩ 𝒞` make the set of `n`-block partitions of that colour `𝒞`-dense in `(S₀, X')^(n)*`. -/
theorem exists_colour_class_dense (C : Set (Set (Set ℕ))) (hC : IsRamseyPartitionFamily C)
    (r n : ℕ) (hr : 0 < r) (hn : 0 < n) (colour : Set (Set ℕ) → Fin r)
    (S₀ X₀ : Set (Set ℕ)) (hS₀ : IsDualEllentuckPair S₀ X₀) (hcard : S₀.encard = (n : ℕ∞)) (hX₀ : X₀ ∈ C) :
    ∃ c : Fin r, ∃ X' ∈ dualEllentuckNbhd S₀ X₀ ∩ C,
      IsCDense C S₀ X' n {U | U ∈ omegaFiniteNBlocks n ∧ colour U = c} := by
  sorry

/-- Halbeisen 12.4 (within the proof, Claim 1). In the setting of the proof, where the set `D₀ ⊆ (ω)^(n)` is
`𝒞`-dense in `(S₀, X₀)^(n)*`, there are `Z₀` in `(S₀, X₀)^ω ∩ 𝒞` and `Stilde` in `(S₀, Z₀)^(<ω)*` such that for
every `S` in `(Stilde, Z₀)^(<ω)*` some member of `D₀` lies in `(S₀, S)^n`. -/
theorem exists_coarsening_hitting_D0 (C : Set (Set (Set ℕ))) (hC : IsRamseyPartitionFamily C)
    (n : ℕ) (hn : 0 < n) (S₀ X₀ : Set (Set ℕ)) (hS₀ : IsDualEllentuckPair S₀ X₀)
    (hcard : S₀.encard = (n : ℕ∞)) (hX₀ : X₀ ∈ C)
    (D₀ : Set (Set (Set ℕ))) (hD₀n : D₀ ⊆ omegaFiniteNBlocks n) (hD₀ : IsCDense C S₀ X₀ n D₀) :
    ∃ Z₀ ∈ dualEllentuckNbhd S₀ X₀ ∩ C, ∃ Stilde ∈ dualEllentuckStarNbhdLt S₀ Z₀,
      ∀ S ∈ dualEllentuckStarNbhdLt Stilde Z₀, (finiteBlockSet S₀ S n ∩ D₀).Nonempty := by
  sorry

/-- Halbeisen 12.4 (within the proof, Claim 4*, left to the reader). In the setting of the proof (`D₀ ⊆ (ω)^(n)`
is `𝒞`-dense in `(S₀, X₀)^(n)*`), let `U` lie in `(S₀, X₀)^(n+i)*` with `(S₀, U)^n ⊆ D₀`, and let `Y` lie in
`(U*, X₀)^ω ∩ 𝒞` be such that the partitions `T` of `(U, Y)^(n+i+1)*` with `(S₀, T)^n ⊆ D₀` are `𝒞`-dense in
`(U, Y)^(n+i+1)*`. Then there are `U'` in `(U*, Y)^(n+i+1)*` and `X` in `(U'*, Y)^ω ∩ 𝒞` such that the analogous set
of `(U', X)^(n+i+2)*` is `𝒞`-dense in `(U', X)^(n+i+2)*` and `(S₀, U')^n ⊆ D₀`. The book's statement takes both
densities at the level `(n+1)*`, which agrees with the levels of the sets only for `i = 0` (Claim 4); each density
is taken here at the level of the set it concerns, as in the proof's sets `E_{i+1}`. -/
theorem exists_extension_step (C : Set (Set (Set ℕ))) (hC : IsRamseyPartitionFamily C)
    (n i : ℕ) (hn : 0 < n) (S₀ X₀ : Set (Set ℕ)) (hS₀ : IsDualEllentuckPair S₀ X₀)
    (hcard : S₀.encard = (n : ℕ∞)) (hX₀ : X₀ ∈ C)
    (D₀ : Set (Set (Set ℕ))) (hD₀n : D₀ ⊆ omegaFiniteNBlocks n) (hD₀ : IsCDense C S₀ X₀ n D₀)
    (U Y : Set (Set ℕ))
    (hU : U ∈ dualEllentuckStarNbhd S₀ X₀ (n + i)) (hUD : ∀ V ∈ finiteBlockSet S₀ U n, V ∈ D₀)
    (hY : Y ∈ dualEllentuckNbhd (partitionStar U) X₀ ∩ C)
    (hdense : IsCDense C U Y (n + i + 1)
      {T | T ∈ dualEllentuckStarNbhd U Y (n + i + 1) ∧ ∀ V ∈ finiteBlockSet S₀ T n, V ∈ D₀}) :
    ∃ U' ∈ dualEllentuckStarNbhd (partitionStar U) Y (n + i + 1),
      ∃ X ∈ dualEllentuckNbhd (partitionStar U') Y ∩ C,
        IsCDense C U' X (n + i + 2)
          {T | T ∈ dualEllentuckStarNbhd U' X (n + i + 2) ∧ ∀ V ∈ finiteBlockSet S₀ T n, V ∈ D₀} ∧
        ∀ V ∈ finiteBlockSet S₀ U' n, V ∈ D₀ := by
  sorry

end Halbeisen
