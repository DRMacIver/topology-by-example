/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Retract
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Uniform

/-!
# A common subdivision depth for homology representatives

A finite basis of each homology group bounds the support of every chosen representative
in that degree. When homology vanishes in high degrees, one subdivision depth suffices
to make all chosen representatives small.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter

namespace TopologyByExample.Lefschetz

/-- In finite-dimensional, bounded homology, sufficiently many subdivisions make
all chosen representatives small. -/
theorem uniform_rep {X : Type*} [MetricSpace X] [CompactSpace X] {d : ℕ} {δ : ℝ}
    (A : Retraction X) (hd : 0 < δ) (hf : ∀ n, Module.Finite ℚ (SingularHomology ℚ X n))
    (hv : ∀ n, d < n → Subsingleton (SingularHomology ℚ X n)) :
    ∀ᶠ k : ℕ in atTop, ∀ n z,
      ∀ t ∈ (((sdSingular ℚ X n) ^ k) (A.rep n z)).support,
        ∃ x, Set.range t ⊆ Metric.ball x δ := by
  classical
  let (n : ℕ) : Module.Finite ℚ (SingularHomology ℚ X n) := hf n
  let b (n : ℕ) := Module.finBasis ℚ (SingularHomology ℚ X n)
  let B (n : ℕ) := (A.rep n).comp (b n).repr.symm.toLinearMap
  let support (n : ℕ) : Finset (Simplex X n) :=
    Finset.univ.biUnion fun i => (A.rep n (b n i)).support
  have hsupport (n : ℕ) (z : SingularHomology ℚ X n) : (A.rep n z).support ⊆ support n := by
    intro t ht
    have ht' : t ∈ (B n ((b n).repr z)).support := by simpa [B] using ht
    obtain ⟨i, _, hi⟩ := mem_image_support (B n) ht'
    exact Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ _, by simpa [B, vec] using hi⟩
  have hsmall : ∀ᶠ k : ℕ in atTop, ∀ n ∈ Finset.range (d + 1),
      ∀ c : Ch X n, c.support ⊆ support n →
        ∀ t ∈ (((sdSingular ℚ X n) ^ k) c).support, ∃ x, Set.range t ⊆ Metric.ball x δ :=
    ((Finset.range (d + 1)).finite_toSet.eventually_all).mpr fun n _ =>
      eventually_small_on hd (support n)
  filter_upwards [hsmall] with k hk n z t ht
  by_cases hn : n ≤ d
  · exact hk n (Finset.mem_range.mpr (Nat.lt_succ_of_le hn)) _ (hsupport n z) t ht
  · let : Subsingleton (SingularHomology ℚ X n) := hv n (Nat.lt_of_not_ge hn)
    have hz : z = 0 := Subsingleton.elim _ _
    simp [hz] at ht

end TopologyByExample.Lefschetz
