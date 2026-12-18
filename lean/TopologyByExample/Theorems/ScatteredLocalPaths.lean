/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
import TopologyByExample.Theorems.PolishSpacesExclusionsV3
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Local paths in scattered first-countable spaces

If the set of failures of local path connectedness has an isolated point, paths
through a decreasing connected neighbourhood basis can be concatenated to reach it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem join_ray_end {U : Set X} {x : X} (hx : x ∈ U) {γ : ℝ → X}
    (hc : Continuous γ) (ht : Tendsto γ atTop (𝓝 x))
    (hm : ∀ t : ℝ, 0 ≤ t → γ t ∈ U) : JoinedIn U x (γ 1) := by
  let f : ℝ → X := fun t ↦ if t = 0 then x else γ t⁻¹
  refine JoinedIn.ofLine (f := f) ?_ (by simp [f]) (by simp [f]) ?_
  · intro t _
    by_cases h : t = 0
    · subst t
      apply ContinuousWithinAt.mono _ (show unitInterval ⊆ Ici (0 : ℝ) from fun _ u ↦ u.1)
      rw [← continuousWithinAt_Ioi_iff_Ici, ContinuousWithinAt, show f 0 = x by simp [f]]
      apply (ht.comp tendsto_inv_nhdsGT_zero).congr'
      filter_upwards [self_mem_nhdsWithin] with s hs
      exact (ite_eq_right (ne_of_gt hs) : f s = γ s⁻¹).symm
    · have hcont : ContinuousAt (fun u : ℝ ↦ γ u⁻¹) t :=
        hc.continuousAt.comp (continuousAt_inv₀ h)
      apply ContinuousAt.continuousWithinAt
      apply hcont.congr
      filter_upwards [isOpen_ne.mem_nhds h] with s hs
      exact (ite_eq_right hs : f s = γ s⁻¹).symm
  · rintro _ ⟨t, ht, rfl⟩
    by_cases h : t = 0
    · simpa [f, h] using hx
    rw [show f t = γ t⁻¹ from ite_eq_right h]
    exact hm _ (inv_nonneg.mpr ht.1)

private theorem join_shrinking_paths {U : Set X} {x : X} (hx : x ∈ U)
    {V : ℕ → Set X} (hV : ∀ n, V n ⊆ U)
    (hs : ∀ W ∈ 𝓝 x, ∀ᶠ n in atTop, V n ⊆ W)
    {a : ℕ → X} (ha : ∀ n, JoinedIn (V n) (a n) (a (n + 1))) :
    ∃ n, JoinedIn U x (a n) := by
  let p := fun n ↦ (ha n).somePath
  obtain ⟨γ, hc, hg⟩ := PolishSpaces.exists_concatenated_ray p
  have hp (n : ℕ) : range (p n) ⊆ V n := by
    rintro _ ⟨t, rfl⟩
    exact (ha n).somePath_mem t
  have hm (t : ℝ) (ht : 0 ≤ t) : γ t ∈ V ⌊t⌋₊ := hp _ (hg t ht)
  have ht : Tendsto γ atTop (𝓝 x) := by
    intro W hw
    change ∀ᶠ t in atTop, γ t ∈ W
    filter_upwards [eventually_ge_atTop (0 : ℝ),
      (tendsto_nat_floor_atTop (α := ℝ)).eventually (hs W hw)]
      with t ht htw using htw (hm t ht)
  refine ⟨⌊(1 : ℝ)⌋₊, (join_ray_end hx hc ht (fun t ht ↦ hV _ (hm t ht))).trans ?_⟩
  have : PathConnectedSpace unitInterval :=
    isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  exact ((isPathConnected_range (p _).continuous).joinedIn _ (hg 1 zero_le_one) _
    ⟨0, (p _).source⟩).mono ((hp _).trans (hV _))

private def localPathsAt (x : X) : Prop :=
  ∀ U : Set X, IsOpen U → x ∈ U → pathComponentIn U x ∈ 𝓝 x

private theorem component_adheres {V : Set X} {x a : X}
    (ho : IsOpen V) (hc : IsPreconnected V) (hx : x ∈ V) (ha : a ∈ V)
    (hg : ∀ y ∈ V, y ≠ x → localPathsAt y) (hn : ¬JoinedIn V x a) :
    x ∈ closure (pathComponentIn V a) := by
  let C := pathComponentIn V a
  have hC : IsOpen C := by
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    have hj : JoinedIn V a y := hy
    have hne : y ≠ x := by rintro rfl; exact hn hj.symm
    exact mem_of_superset (hg y hj.target_mem hne V ho hj.target_mem)
      (fun _ hz ↦ hj.trans hz)
  by_contra h
  have hcover : V ⊆ C ∪ (closure C)ᶜ := by
    intro y hy
    by_cases he : y = x
    · exact Or.inr (he.symm ▸ h)
    apply or_iff_not_imp_right.mpr
    intro hny
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff_nhds.mp (not_not.mp hny)
      _ (hg y hy he V ho hy)
    exact (show JoinedIn V a z from hz').trans (show JoinedIn V y z from hz).symm
  obtain ⟨z, _, hz, hz'⟩ := hc C (closure C)ᶜ hC isClosed_closure.isOpen_compl hcover
    ⟨a, ha, mem_pathComponentIn_self ha⟩ ⟨x, hx, h⟩
  exact hz' (subset_closure hz)

private theorem localPathsAt_of_punctured [FirstCountableTopology X] [LocallyConnectedSpace X]
    {x : X} {W : Set X} (hw : W ∈ 𝓝 x)
    (hg : ∀ y ∈ W, y ≠ x → localPathsAt y) : localPathsAt x := by
  intro U hu hx
  obtain ⟨V, hv, hb⟩ := ((LocallyConnectedSpace.open_connected_basis x).restrict_subset
    (inter_mem (hu.mem_nhds hx) hw)).exists_antitone_subbasis
  have hsub (n : ℕ) : V n ⊆ U := (hv n).2.trans inter_subset_left
  refine mem_of_superset ((hv 0).1.1.mem_nhds (hv 0).1.2.1) ?_
  intro y hy
  change JoinedIn U x y
  by_contra hn
  let A (n : ℕ) := {z : X // z ∈ V n ∧ ¬JoinedIn U x z}
  have step (n : ℕ) (a : A n) : ∃ b : A (n + 1), JoinedIn (V n) a.val b.val := by
    have had := component_adheres (hv n).1.1 (hv n).1.2.2.isPreconnected
      (hv n).1.2.1 a.property.1 (fun z hz ↦ hg z ((hv n).2 hz).2)
      (fun hj ↦ a.property.2 (hj.mono (hsub n)))
    obtain ⟨z, hz, hj⟩ := mem_closure_iff.mp had _ (hv (n + 1)).1.1 (hv (n + 1)).1.2.1
    change JoinedIn (V n) a.val z at hj
    exact ⟨⟨z, hz, fun h ↦ a.property.2 (h.trans (hj.symm.mono (hsub n)))⟩, hj⟩
  let a : ∀ n, A n := Nat.rec ⟨y, hy, hn⟩ (fun n z ↦ (step n z).choose)
  obtain ⟨n, hn⟩ := join_shrinking_paths (a := fun n ↦ (a n).val) hx hsub
    (fun _ h ↦ hb.eventually_subset h) (fun n ↦ (step n (a n)).choose_spec)
  exact (a n).property.2 hn

/-- A scattered first-countable locally connected space is locally path connected. -/
theorem locallyPathConnectedSpace_of_scattered_firstCountable_locallyConnected
    [ScatteredSpace X] [FirstCountableTopology X] [LocallyConnectedSpace X] :
    LocallyPathConnectedSpace X := by
  let B := {x : X | ¬localPathsAt x}
  have hp : Preperfect B := by
    rw [preperfect_iff_nhds]
    intro x hx W hw
    by_contra hn
    apply hx
    apply localPathsAt_of_punctured hw
    intro y hy hne
    exact Classical.byContradiction fun h ↦ hn ⟨y, ⟨hy, h⟩, hne⟩
  have he := ScatteredSpace.eq_empty_of_preperfect B hp
  apply locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr
  intro x
  exact Classical.byContradiction fun h ↦ (eq_empty_iff_forall_notMem.mp he x) h

end TopologyByExample
