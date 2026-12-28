/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinPatterns
public import TopologyByExample.Theorems.SigmaStabilityNetworks

/-!
# Small networks on arrays using a prescribed set of cells

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open Cardinals

variable {I J L : Type} {κ : Cardinal.{0}}

/-- For an infinite bound, passing to the finite subsets preserves the bound. -/
theorem finite_patterns (hk : ℵ₀ ≤ κ) {S : Set L} (hs : #S ≤ κ) :
    #{T : Set L | T.Finite ∧ T ⊆ S} ≤ κ := by
  classical
  let B := {T : Set L | T.Finite ∧ T ⊆ S}
  let g (T : B) : Finset S := (T.property.1.preimage (Subtype.val_injective.injOn)).toFinset
  have he (T : B) : Subtype.val '' (g T : Set S) = T.val := by
    rw [show (g T : Set S) = Subtype.val ⁻¹' T.val from Set.Finite.coe_toFinset _,
      image_preimage_eq_inter_range, Subtype.range_coe, inter_eq_self_of_subset_left T.property.2]
  have hi : Function.Injective g := by
    intro T U h
    exact Subtype.ext ((he T).symm.trans (by rw [h, he]))
  exact (mk_le_of_injective hi).trans ((mk_le_of_surjective List.toFinset_surjective).trans
    ((mk_list_le_max S).trans (max_le hk hs)))

/-- A subspace confined to a common set of at most κ cells has a network of size at most κ,
obtained by specifying the full pattern on finitely many rows. -/
theorem network_cells [Countable J] (hk : ℵ₀ ≤ κ) {S : Set (J × I)} (hs : #S ≤ κ)
    {V : Set (Power I J)} (hv : ∀ x ∈ V, cells x ⊆ S) :
    networkWeight V ≤ κ := by
  let B := {T : Set (J × I) | T.Finite ∧ T ⊆ S}
  let N (t : Finset J × B) := {x : V | pattern x.val t.1 = t.2.val}
  refine (networkWeight_le_iff hk).mpr ⟨range N, ?_, mk_range_le.trans ?_⟩
  · intro x U ho hu
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
    obtain ⟨R, A, _, hr⟩ := small (hw.mem_nhds hu)
    let T : B := ⟨pattern x.val R, pattern_finite _ _, fun _ h ↦ hv _ x.property h.2⟩
    refine ⟨N (R, T), mem_range_self _, rfl, fun y hy ↦ hr ?_⟩
    change pattern y.val R = pattern x.val R at hy
    intro j hj a _
    have h := Set.ext_iff.mp hy (j, a)
    exact ⟨fun ha ↦ (h.mp ⟨hj, ha⟩).2, fun ha ↦ (h.mpr ⟨hj, ha⟩).2⟩
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le hk ((mk_le_aleph0).trans hk) (finite_patterns hk hs)

/-- The columns in which a row can be nonzero. -/
def onColumns (J : Type) (A : Set I) : Set (Power I J) :=
  {x | ∀ j, (x j).val ⊆ A}

theorem network_columns (J : Type) [Countable J] (hk : ℵ₀ ≤ κ) {A : Set I} (ha : #A ≤ κ) :
    networkWeight (onColumns J A) ≤ κ := by
  apply network_cells hk (S := (univ : Set J) ×ˢ A)
  · rw [mk_setProd]
    exact mul_le_of_le hk ((mk_le_aleph0).trans hk) ha
  exact fun x hx p hp ↦ ⟨mem_univ _, hx _ hp⟩

end TopologyByExample.Leptin
