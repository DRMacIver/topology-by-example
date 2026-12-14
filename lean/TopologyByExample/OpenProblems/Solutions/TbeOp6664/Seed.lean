/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Recursion
import TopologyByExample.OpenProblems.Solutions.CompactAbelian.SeparableQuotientDense

/-!
# A countable family with monochromatic dense traces

Give each coordinate countably many independent indices. If one colour
misses a finite pattern, the other colour still realises arbitrary patterns
above the finite set of levels involved. This allows a choice of levels
using natural numbers, independently for each colouring.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

private theorem independent_rows :
    ∃ rows : ℕ → ℕ × Coordinate → ℕ,
      ∀ F : Finset (ℕ × Coordinate), ∀ t : ℕ × Coordinate → ℕ,
      ∃ n, ∀ j ∈ F, rows n j = t j := by
  classical
  have hc : #(ℕ × Coordinate) ≤ #(ℕ → Bool) := by
    rw [mk_prod, lift_id, lift_id, mk_nat, cardinal_coordinate]
    simp
  obtain ⟨e⟩ := hc
  have : SeparableSpace (ℕ × Coordinate → ℕ) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨rows, hd⟩ := exists_dense_seq (ℕ × Coordinate → ℕ)
  refine ⟨rows, fun F t ↦ ?_⟩
  let U (i : ℕ × Coordinate) : Set ℕ := {t i}
  obtain ⟨n, hn⟩ := hd.exists_mem_open
    (isOpen_set_pi (s := U) F.finite_toSet fun _ _ ↦ isOpen_discrete _)
    ⟨t, fun _ _ ↦ rfl⟩
  exact ⟨n, hn⟩

private theorem colour_tail (rows : ℕ → ℕ × Coordinate → ℕ)
    (hi : ∀ F : Finset (ℕ × Coordinate), ∀ t : ℕ × Coordinate → ℕ,
      ∃ n, ∀ j ∈ F, rows n j = t j)
    (A : Set ℕ) :
    ∃ (m : ℕ) (c : Prop), ∀ F : Finset (ℕ × Coordinate),
      (∀ j ∈ F, m ≤ j.1) → ∀ t : ℕ × Coordinate → ℕ,
      ∃ n, (n ∈ A ↔ c) ∧ ∀ j ∈ F, rows n j = t j := by
  classical
  by_cases h : ∀ F : Finset (ℕ × Coordinate), ∀ t : ℕ × Coordinate → ℕ,
      ∃ n ∈ A, ∀ j ∈ F, rows n j = t j
  · refine ⟨0, True, fun F _ t ↦ ?_⟩
    obtain ⟨n, hn, hn'⟩ := h F t
    exact ⟨n, iff_true_intro hn, hn'⟩
  push Not at h
  obtain ⟨E, s, h⟩ := h
  refine ⟨E.sup Prod.fst + 1, False, fun F hF t ↦ ?_⟩
  obtain ⟨n, hn⟩ := hi (E ∪ F) (fun j ↦ if j ∈ E then s j else t j)
  refine ⟨n, iff_false_intro ?_, ?_⟩
  · intro hA
    obtain ⟨j, hj, hne⟩ := h n hA
    exact hne ((hn j (Finset.mem_union_left _ hj)).trans (ite_eq_left hj))
  · intro j hj
    have hnE : j ∉ E := fun hmem ↦
      (Nat.not_succ_le_self _) ((hF j hj).trans (Finset.le_sup (f := Prod.fst) hmem))
    exact (hn j (Finset.mem_union_right _ hj)).trans (ite_eq_right hnE)

/-- Each colouring constrains one coordinate and leaves the higher levels free. -/
theorem choose_levels :
    ∃ (m : Coordinate → ℕ) (c : Coordinate → Prop) (tag : ℕ → Coordinate → ℕ),
      (∀ F : Finset Coordinate, ∀ t : Coordinate → ℕ, ∃ n, ∀ j ∈ F, tag n j = t j) ∧
      ∀ i, ∀ F : Finset Coordinate, (∀ j ∈ F, m i ≤ m j) → ∀ t : Coordinate → ℕ,
        ∃ n, (n ∈ i.1 ↔ c i) ∧ ∀ j ∈ F, tag n j = t j := by
  classical
  obtain ⟨rows, hr⟩ := independent_rows
  choose m c hs using fun i : Coordinate ↦ colour_tail rows hr i.1
  let g (i : Coordinate) := (m i, i)
  refine ⟨m, c, fun n i ↦ rows n (g i), ?_, ?_⟩
  · intro F t
    obtain ⟨n, hn⟩ := hr (F.image g) (t ∘ Prod.snd)
    exact ⟨n, fun _ hj ↦ hn _ (Finset.mem_image_of_mem g hj)⟩
  · intro i F hF t
    have h : ∀ j ∈ F.image g, m i ≤ j.1 := by
      intro j hj
      obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hj
      exact hF k hk
    obtain ⟨n, hc, hn⟩ := hs i _ h (t ∘ Prod.snd)
    exact ⟨n, hc, fun _ hj ↦ hn _ (Finset.mem_image_of_mem g hj)⟩

variable {X : Type} [TopologicalSpace X] [AddCommGroup X] [Module ℚ X]

/-- In one coordinate we can prescribe the trace even when lifting generators
to the full product. -/
def SeedLaw (f : X → ℝ) : Prop :=
  ∀ (E : Set ℕ) (U : ℕ → Set X), (∀ n, IsOpen (U n)) →
    (∀ n, ∃ p ∈ U n, n ∈ E → f p = 0) →
    ∃ v : ℕ → X, (∀ n, v n ∈ U n) ∧ (∀ n ∈ E, f (v n) = 0) ∧
      ∀ (x : ℕ → Coordinate → X) (p : (Coordinate → X) →ₗ[ℚ] X),
        (∀ n, p (x n) = v n) → ∀ y ∈ Submodule.span ℚ (range x), f (p y) = 0 →
        ∃ n ∈ E, x n = y

/-- A seed fulfilling all monochromatic trace and density conditions. -/
theorem SeedLaw.exists_dense [SecondCountableTopology X] {f : X → ℝ} (h : SeedLaw f) :
    ∃ (d : ℕ → Coordinate → X) (m : Coordinate → ℕ), DenseRange d ∧
      Trace f d (Submodule.span ℚ (range d)) ∧ WallDense f d m := by
  classical
  obtain ⟨m, c, tag, htag, hcol⟩ := choose_levels
  obtain ⟨B, hc, he, hb⟩ := exists_countable_basis X
  obtain ⟨W, hw, -⟩ := hb.exists_subset_of_mem_open (mem_univ (0 : X)) isOpen_univ
  obtain ⟨b, rfl⟩ := hc.exists_eq_range ⟨W, hw⟩
  have hsmall {x : X} {U : Set X} (hx : x ∈ U) (ho : IsOpen U) :
      ∃ j, x ∈ b j ∧ b j ⊆ U := by
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hb.exists_subset_of_mem_open hx ho
    exact ⟨j, hj⟩
  let U (i : Coordinate) (n : ℕ) := b (tag n i)
  let E (i : Coordinate) := {n | (n ∈ i.1 ↔ c i) ∧ ∃ p ∈ U i n, f p = 0}
  have ho (i : Coordinate) (n : ℕ) : IsOpen (U i n) := hb.isOpen (mem_range_self _)
  have hp (i : Coordinate) (n : ℕ) : ∃ p ∈ U i n, n ∈ E i → f p = 0 := by
    by_cases hn : n ∈ E i
    · obtain ⟨p, hu, hz⟩ := hn.2
      exact ⟨p, hu, fun _ ↦ hz⟩
    · have hne : (U i n).Nonempty := ne_empty_iff_nonempty.mp fun h' ↦ he ⟨_, h'⟩
      obtain ⟨p, hu⟩ := hne
      exact ⟨p, hu, fun h' ↦ (hn h').elim⟩
  choose v hv hvz hspan using fun i ↦ h (E i) (U i) (ho i) (hp i)
  let d (n : ℕ) (i : Coordinate) := v i n
  have hd (n : ℕ) (i : Coordinate) {j : ℕ} (hj : tag n i = j) : d n i ∈ b j :=
    hj ▸ (show d n i ∈ b (tag n i) from hv i n)
  refine ⟨d, m, ?_, ?_, ?_⟩
  · rw [DenseRange, dense_iff_inter_open]
    rintro V hV ⟨x, hx⟩
    obtain ⟨F, R, hR, hsub⟩ := isOpen_pi_iff.mp hV x hx
    choose! t ht using fun j hj ↦ hsmall (hR j hj).2 (hR j hj).1
    obtain ⟨n, hn⟩ := htag F t
    exact ⟨d n, hsub fun j hj ↦ (ht j hj).2 (hd _ _ (hn j hj)), mem_range_self _⟩
  · intro i
    refine ⟨c i, fun x hx hx' ↦ ?_⟩
    obtain ⟨n, hn, heq⟩ := hspan i d (LinearMap.proj i) (fun _ ↦ rfl) x hx hx'
    exact ⟨n, heq, hn.1⟩
  · rintro i J hi hJ O hO ⟨p, hp, hp'⟩ V hV ⟨z, hz⟩
    obtain ⟨k, hk, hk'⟩ := hsmall hp hO
    obtain ⟨F, R, hR, hsub⟩ := isOpen_pi_iff.mp hV z hz
    choose! t ht using fun j hj ↦ hsmall (hR j hj).2 (hR j hj).1
    let s (j : Coordinate) := if hj : j ∈ J then t ⟨j, hj⟩ else k
    let A := insert i (F.image Subtype.val)
    have hA : ∀ j ∈ A, m i ≤ m j := by
      intro j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact le_rfl
      obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hj
      exact hJ _ x.prop
    obtain ⟨n, hn, hn'⟩ := hcol i A hA s
    have hni : tag n i = k := by simpa [s, hi] using hn' i (Finset.mem_insert_self _ _)
    have hE : n ∈ E i :=
      ⟨hn, p, show p ∈ b (tag n i) from hni.symm ▸ hk, hp'⟩
    refine ⟨n, hk' (hd n i hni), hvz i n hE, hsub fun j hj ↦ ?_⟩
    refine (ht j hj).2 (hd n j.val ?_)
    simpa [s, j.prop] using
      hn' j.val (Finset.mem_insert_of_mem (Finset.mem_image_of_mem Subtype.val hj))

end TopologyByExample.BiconnectedGroups
