/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MixedPowersDetection
public import TopologyByExample.Theorems.MixedPowersPadding
public import TopologyByExample.Theorems.MixedPowersProducts

/-!
# Prescribing all mixed products of a finite family of Boolean groups

Every upper set of multiplicity vectors omitting zero is realised by a single
family of Hausdorff ω-bounded Boolean groups. The tightness is the third
successor of the continuum on that upper set and the second successor on all
other nonempty finite products. This determines every infinite product as well.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal
open TopologyByExample.Cardinals

namespace TopologyByExample.MixedPowers
open OpenProblems OpenProblems.Solutions.TbeOp0838
open OpenProblems.Solutions.PowerPadding (Cube padded_omegaBounded)

variable {I : Type} [Finite I] {V : I → Type} [∀ i, AddCommGroup (V i)]

/-- An ω-bounded nontrivial Hausdorff Boolean group. -/
def IsOmegaBoundedBoolean (Y : Type) [AddCommGroup Y] [TopologicalSpace Y] : Prop :=
  IsTopologicalAddGroup Y ∧ T2Space Y ∧ Nontrivial Y ∧ (∀ x : Y, x + x = 0) ∧
    ∀ A : Set Y, A.Countable → IsCompact (closure A)

/-- Each observed group, after padding by an uncountable cube, has all the
required group and compactness properties. -/
theorem good_group {A : Type} [AddCommGroup A] (d : Index → Index → A) :
    IsOmegaBoundedBoolean (G d × Cube M) := by
  refine ⟨inferInstance, inferInstance, inferInstance, ?_, padded_omegaBounded (omegaBounded d)⟩
  have bit : ∀ b : ZMod 2, b + b = 0 := by decide
  intro y
  exact Prod.ext (Subtype.ext (funext fun i ↦ bit (y.1.val i))) (funext fun i ↦ bit (y.2 i))

open Classical in
/-- The detection condition alone determines the padded tightness. -/
theorem detection_value [∀ i, Countable (V i)]
    (q : unitInterval → ((i : I) → V i)) {c : Index → Index → unitInterval}
    (hc : Patterns c) {a : I → ℕ} (ha : a ≠ 0) :
    topTightness ((i : I) → Fin (a i) → G (fields q c i) × Cube M) =
      if Detects a (range q) then L else M := by
  rw [padded_tightness large_M ha]
  split
  · rename_i hd
    rw [show topTightness ((i : I) → Fin (a i) → G (fields q c i)) = L from
      tightness_eq q c a hd, max_eq_right (Order.lt_succ M).le]
  · exact max_eq_left (tightness_le q c a hc ‹_›)

open Classical in
/-- Every upper set of nonzero multiplicities is realised exactly on all
nonempty finite products of a single family. -/
theorem exists_groups {U : Set (I → ℕ)} (hu : IsUpperSet U) (hz : 0 ∉ U) :
    ∃ (Y : I → Type) (_ : ∀ i, AddCommGroup (Y i)) (_ : ∀ i, TopologicalSpace (Y i)),
      (∀ i, IsOmegaBoundedBoolean (Y i)) ∧
      ∀ a : I → ℕ, a ≠ 0 → topTightness ((i : I) → Fin (a i) → Y i) =
        if a ∈ U then L else M := by
  let T := {a | Minimal (· ∈ U) a}
  let n (t : T) := t.val
  obtain ⟨hT, hb⟩ := finite_basis hu
  have : Finite ↥T := hT.to_subtype
  have hn : ∀ t, n t ≠ 0 := fun t h ↦ hz (h ▸ (show n t ∈ U from t.property.1))
  obtain ⟨q, hq⟩ := exists_decode (alphabet_nonempty n hn) (to_countable _)
  obtain ⟨c, hc⟩ := exists_patterns
  refine ⟨fun i ↦ G (fields q c i) × Cube M, inferInstance, inferInstance,
    fun i ↦ good_group _, fun a ha ↦ ?_⟩
  have he : Detects a (range q) ↔ a ∈ U := by
    rw [hq, detects_iff]
    exact (hb a).symm
  exact (detection_value q hc ha).trans (if_congr he rfl rfl)

open Classical in
/-- The same family simultaneously realises all nonempty products, with only
the size of the index set contributing an additional lower bound. -/
theorem exists_groups_all_products {U : Set (I → ℕ)} (hu : IsUpperSet U) (hz : 0 ∉ U) :
    ∃ (Y : I → Type) (_ : ∀ i, AddCommGroup (Y i)) (_ : ∀ i, TopologicalSpace (Y i)),
      (∀ i, IsOmegaBoundedBoolean (Y i)) ∧
      (∀ a : I → ℕ, a ≠ 0 → topTightness ((i : I) → Fin (a i) → Y i) =
        if a ∈ U then L else M) ∧
      ∀ (J : Type) [Nonempty J] (f : J → I), topTightness ((j : J) → Y (f j)) =
        max (#J) (if Hits U f then L else M) := by
  obtain ⟨Y, g, t, hy, ht⟩ := exists_groups hu hz
  refine ⟨Y, g, t, hy, ht, fun J _ f ↦ ?_⟩
  have : ∀ i, T2Space (Y i) := fun i ↦ (hy i).2.1
  have : ∀ i, Nontrivial (Y i) := fun i ↦ (hy i).2.2.1
  have he (a : I → ℕ) (ha : a ≠ 0) :
      tightness ((i : I) → Fin (a i) → Y i) = if a ∈ U then L else M := by
    change max ℵ₀ (topTightness _) = _
    rw [ht a ha]
    apply max_eq_right
    split
    · exact large_L.le
    · exact large_M.le
  have h := product_threshold Y U large_M.le (Order.lt_succ M).le he f
  have hl : ℵ₀ < tightness ((j : J) → Y (f j)) := by
    rw [h]
    refine lt_of_lt_of_le ?_ (le_max_right _ _)
    split
    · exact large_L
    · exact large_M
  exact (max_eq_right ((lt_max_iff.mp hl).resolve_left (lt_irrefl _)).le).symm.trans h

end TopologyByExample.MixedPowers
