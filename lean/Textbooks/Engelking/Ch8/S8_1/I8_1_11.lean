import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_10
open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u}

/-- The whole space is a member of a uniformity. -/
private lemma univ_mem_of_isUniformity {U : Set (Set (X × X))} (hU : IsUniformity U) :
    (univ : Set (X × X)) ∈ U := by
  obtain ⟨V, hV⟩ := hU.nonempty
  refine hU.up V hV univ ⟨subset_univ _, ?_⟩ (subset_univ _)
  ext p
  simp [SetRel.inv]

/-- Given `S ∈ 𝒰`, there is `W ∈ 𝒰` with `3W ⊆ S`, using (U3) twice. -/
private lemma exists_relPow_three_subset {U : Set (Set (X × X))} (hU : IsUniformity U)
    (S : Set (X × X)) (hS : S ∈ U) : ∃ W ∈ U, relPow W 3 ⊆ S := by
  obtain ⟨Z, hZ, hZS⟩ := hU.comp S hS
  obtain ⟨Y, hY, hYZ⟩ := hU.comp Z hZ
  refine ⟨Y ∩ Z, hU.inter Y hY Z hZ, ?_⟩
  have h3 : relPow (Y ∩ Z) 3 = SetRel.comp (SetRel.comp (Y ∩ Z) (Y ∩ Z)) (Y ∩ Z) := rfl
  rw [h3]
  calc SetRel.comp (SetRel.comp (Y ∩ Z) (Y ∩ Z)) (Y ∩ Z)
      ⊆ SetRel.comp Z (Y ∩ Z) :=
        SetRel.comp_subset_comp ((SetRel.comp_subset_comp inter_subset_left inter_subset_left).trans
          hYZ) subset_rfl
    _ ⊆ SetRel.comp Z Z := SetRel.comp_subset_comp subset_rfl inter_subset_right
    _ ⊆ S := hZS

/-- A sequence of entourages: `V₀ = X × X`, `V₁ = V`, and `V_{n+2} = g (V_{n+1})`. -/
private def ladderSeq (g : Set (X × X) → Set (X × X)) (V : Set (X × X)) : ℕ → Set (X × X)
  | 0 => univ
  | 1 => V
  | n + 2 => g (ladderSeq g V (n + 1))

private lemma ladderSeq_mem {U : Set (Set (X × X))} (hU : IsUniformity U)
    (g : Set (X × X) → Set (X × X)) (hgU : ∀ S ∈ U, g S ∈ U) (V : Set (X × X)) (hV : V ∈ U)
    (i : ℕ) : ladderSeq g V i ∈ U := by
  induction i with
  | zero => exact univ_mem_of_isUniformity hU
  | succ n ih =>
    cases n with
    | zero => exact hV
    | succ m => exact hgU _ ih

end Helpers

/-- Engelking 8.1.11. Given a uniformity `𝒰` on a set `X` and a member `V ∈ 𝒰`, there is a pseudometric
`ρ` on `X` that is uniform with respect to `𝒰` and whose set of pairs at distance less than `1` lies in `V`. -/
theorem exists_isUniformPseudometric_setOf_lt_one_subset_of_mem {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U) (V : Set (X × X)) (hV : V ∈ U) :
    ∃ ρ : X → X → ℝ, IsUniformPseudometric U ρ ∧ {p : X × X | ρ p.1 p.2 < 1} ⊆ V := by
  have key : ∀ S ∈ U, ∃ W, W ∈ U ∧ relPow W 3 ⊆ S := fun S hS => by
    obtain ⟨W, hW, h⟩ := exists_relPow_three_subset hU S hS
    exact ⟨W, hW, h⟩
  choose! g hgU hgS using key
  have hstep : ∀ i : ℕ, 1 ≤ i → relPow (ladderSeq g V (i + 1)) 3 ⊆ ladderSeq g V i := by
    intro i hi
    obtain ⟨n, rfl⟩ : ∃ n, i = n + 1 := ⟨i - 1, by omega⟩
    cases n with
    | zero => exact hgS V hV
    | succ m => exact hgS _ (ladderSeq_mem hU g hgU V hV (m + 2))
  obtain ⟨ρ₀, hρ₀, hbd⟩ :=
    exists_pseudometric_of_entourage_seq U hU (ladderSeq g V) (ladderSeq_mem hU g hgU V hV) rfl hstep
  obtain ⟨h0, hnn, hsym, htri⟩ := hρ₀
  refine ⟨fun x y => 2 * ρ₀ x y, ?_, ?_⟩
  · refine ⟨⟨fun x => ?_, fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩, fun ε hε => ?_⟩
    · show 2 * ρ₀ x x = 0
      rw [h0 x]
      ring
    · show 0 ≤ 2 * ρ₀ x y
      exact mul_nonneg (by norm_num) (hnn x y)
    · show 2 * ρ₀ x y = 2 * ρ₀ y x
      rw [hsym x y]
    · show 2 * ρ₀ x z ≤ 2 * ρ₀ x y + 2 * ρ₀ y z
      linarith [htri x y z]
    · obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (1 / ε) (by norm_num : (1 : ℝ) < 2)
      refine ⟨ladderSeq g V (n + 1), ladderSeq_mem hU g hgU V hV (n + 1), fun x y hxy => ?_⟩
      have hB : ρ₀ x y ≤ 1 / (2 : ℝ) ^ (n + 1) := (hbd (n + 1) (by omega)).2 hxy
      have hlt : 1 / (2 : ℝ) ^ n < ε := (one_div_lt hε (by positivity)).mp hn
      have e : 2 * (1 / (2 : ℝ) ^ (n + 1)) = 1 / (2 : ℝ) ^ n := by
        rw [pow_succ]
        field_simp
      show 2 * ρ₀ x y < ε
      linarith [mul_le_mul_of_nonneg_left hB (show (0 : ℝ) ≤ 2 by norm_num)]
  · intro p hp
    have hp2 : 2 * ρ₀ p.1 p.2 < 1 := hp
    have hp' : ρ₀ p.1 p.2 < 1 / (2 : ℝ) ^ 1 := by
      norm_num
      linarith
    exact (hbd 1 le_rfl).1 hp'

end Engelking
