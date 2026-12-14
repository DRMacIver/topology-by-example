/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6663.Puncture
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
import TopologyByExample.OpenProblems.Solutions.ShelahOpen.FreeSet

/-!
# Neighborhoods of the unit vectors in the puncture

Each row has countably many distinguished unit vectors. A choice of basic neighborhoods of
all of them uses only countably many other rows. Hajnal's free set lemma lets us choose one
row per level so that the chosen neighborhoods impose compatible requirements. This prevents
both normality and countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6663.Puncture

open RigidCubeQuotient RigidCellLabels

/-- Choose a sequence of rows so no selected row occurs among the coordinates used at
another selected row. -/
private theorem free_rows (F : CellIndex → ℕ → Finset Coord) :
    ∃ r : ℕ → CellIndex, ∀ n m, n ≠ m → Sum.inl (r m, m) ∉ F (r n) n := by
  let labelOf : Coord → CellIndex := Sum.elim Prod.fst Sigma.fst
  let H (a : CellIndex) := ⋃ n, labelOf '' (F a n : Set Coord)
  have hc (a : CellIndex) : #(H a) ≤ ℵ₀ := mk_le_aleph0_iff.mpr
    (countable_iUnion fun n ↦ (F a n).countable_toSet.image labelOf).to_subtype
  obtain ⟨S, hS, hfree⟩ := Hajnal.regular_free_subset (I := ℝ) H ℵ₀ (Order.succ 𝔠)
    le_rfl (by rw [mk_real]; exact aleph0_lt_continuum)
    (by rw [mk_real]; exact Order.lt_succ _)
    (isRegular_succ aleph0_le_continuum) (Order.succ_le_of_lt continuum_lt_index) hc
  have : Infinite S := infinite_iff.mpr
    (aleph0_le_continuum.trans ((Order.lt_succ _).le.trans_eq hS.symm))
  let f := Infinite.natEmbedding S
  refine ⟨fun n ↦ (f n).val, fun n m hnm hm ↦ ?_⟩
  exact hfree (f n).property (f m).property
    (fun he ↦ hnm (f.injective (Subtype.ext he)))
    (mem_iUnion.mpr ⟨n, ⟨_, hm, rfl⟩⟩)

/-- If the nth open set contains the nth level, these open sets have a common point. -/
private theorem common_point (G : ℕ → Set X) (ho : ∀ n, IsOpen (G n))
    (hg : ∀ a n, point (a, n) ∈ G n) : ∃ x, ∀ n, x ∈ G n := by
  classical
  let U (n : ℕ) := endpoints.proj ⁻¹' (Subtype.val '' G n)
  have hu (n : ℕ) : IsOpen (U n) :=
    (isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal _ (ho n)).preimage
      endpoints.continuous_proj
  have hbas (a : CellIndex) (n : ℕ) :
      ∃ F : Finset Coord, ∀ x : Coord → unitInterval,
        (∀ i ∈ F, x i = spike (a, n) i) → x ∈ U n := by
    obtain ⟨F, V, hv, hsub⟩ := isOpen_pi_iff.mp (hu n) (spike (a, n)) ⟨_, hg a n, rfl⟩
    exact ⟨F, fun x hx ↦ hsub fun i hi ↦ (hx i hi).symm ▸ (hv i hi).2⟩
  choose F hF using hbas
  obtain ⟨r, hr⟩ := free_rows F
  let x (i : Coord) : unitInterval := if ∃ m, i = .inl (r m, m) then 1 else 0
  have hx (n : ℕ) : x ∈ U n := by
    apply hF (r n) n
    intro i hi
    by_cases h : i = .inl (r n, n)
    · simp [x, spike, h]
    · have he : ¬∃ m, i = .inl (r m, m) := by
        rintro ⟨m, rfl⟩
        exact hr n m (fun e ↦ h (e ▸ rfl)) hi
      simp [x, he, spike, h]
  obtain ⟨z, _, hz⟩ := hx 0
  refine ⟨z, fun n ↦ ?_⟩
  obtain ⟨w, hw, he⟩ := hx n
  exact (show w = z from Subtype.ext (he.trans hz.symm)) ▸ hw

/-- The zeroth level cannot be separated from the other levels. -/
theorem no_normal : ¬NormalSpace X := by
  intro h
  let S := {s : CellIndex × ℕ | s.2 = 0}
  have hd : Disjoint (point '' S) (point '' Sᶜ) := by
    apply disjoint_left.mpr
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, he⟩
    exact hb (point_injective he ▸ ha)
  obtain ⟨U, V, hu, hv, hU, hV, huv⟩ :=
    normal_separation (closed_points S) (closed_points Sᶜ) hd
  let G (n : ℕ) := if n = 0 then U else V
  have ho (n : ℕ) : IsOpen (G n) := by unfold G; split <;> assumption
  have hg (a : CellIndex) (n : ℕ) : point (a, n) ∈ G n := by
    unfold G
    split
    · exact hU (mem_image_of_mem point ‹n = 0›)
    · exact hV (mem_image_of_mem point ‹n ≠ 0›)
  obtain ⟨x, hx⟩ := common_point G ho hg
  exact disjoint_left.mp huv (show x ∈ U from hx 0) (show x ∈ V from hx 1)

/-- The tails of the levels form a decreasing sequence of closed sets with empty intersection
for which every choice of open supersets has nonempty intersection. -/
theorem no_countablyMeta : ¬CountablyMetacompactSpace X := by
  intro h
  let F (n : ℕ) := point '' {s : CellIndex × ℕ | n ≤ s.2}
  have hm : Antitone F := fun _ _ hnm ↦ image_mono fun _ hs ↦ hnm.trans hs
  have he : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨s, _, rfl⟩ := mem_iInter.mp hx 0
    obtain ⟨t, ht, hts⟩ := mem_iInter.mp hx (s.2 + 1)
    obtain rfl := point_injective hts
    exact Nat.not_succ_le_self _ ht
  obtain ⟨G, ho, hg, hG⟩ := exists_open_supersets_of_countablyMetacompactSpace
    F (fun n ↦ closed_points _) hm he
  obtain ⟨x, hx⟩ := common_point G ho (fun a n ↦ hg n ⟨(a, n), le_refl n, rfl⟩)
  exact eq_empty_iff_forall_notMem.mp hG x (mem_iInter.mpr hx)

end TopologyByExample.OpenProblems.Solutions.TbeOp6663.Puncture
