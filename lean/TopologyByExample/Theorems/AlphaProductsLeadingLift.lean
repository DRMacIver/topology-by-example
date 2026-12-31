/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoLeadingTest

/-!
# Label maps on dense subspaces of countable powers

Fix a point of a dense set in a power of a leading-index group. We can
realize finitely many prescribed upward steps from this point simultaneously.
When the labels vary continuously with a parameter having one exceptional
point, the realizations can be chosen continuously, with exact labels on
finitely many specified coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha.Leading

variable {X : Type*} [TopologicalSpace X] [T1Space X] {r : X}
  {e : ℕ ≃ {x : X // x ≠ r}} {I : Type*}

/-- Realize a finite list of leading indices inside any dense set. -/
theorem simultaneous_dense_steps {D : Set (I → Group e)} (hd : Dense D) (x : I → Group e)
    (q : I → ℕ) {L : Set I} (hL : L.Finite) :
    ∃ y : D, ∀ i ∈ L, Step (x i) (y.val i) (q i) := by
  let U (i : I) := {y : Group e | Step (x i) y (q i)}
  have ho (i : I) : IsOpen (U i) := by
    refine isOpen_iff_mem_nhds.mpr fun y (hy : Step (x i) y (q i)) ↦ ?_
    filter_upwards [stable hy.ne.symm] with z hz using (hz.2 _).mpr hy
  choose y _ hy using fun i ↦ dense_step dense_univ (x i) (q i)
  have hop : IsOpen (⋂ i ∈ L, (fun z : I → Group e ↦ z i) ⁻¹' U i) :=
    hL.isOpen_biInter fun i _ ↦ (ho i).preimage (continuous_apply i)
  obtain ⟨z, hz, hm⟩ := hd.inter_open_nonempty _ hop
    ⟨y, mem_iInter₂.mpr fun i _ ↦ hy i⟩
  exact ⟨⟨z, hm⟩, mem_iInter₂.mp hz⟩

variable {Z : Type*} [TopologicalSpace Z] [T1Space Z] [Countable Z] [Countable I]

/-- A family of labels lifts continuously into any dense subspace of the
power. One can insist on agreement on a finite set of coordinates for all
parameters, and on every other coordinate for cofinitely many parameters. -/
theorem lift_labels {D : Set (I → Group e)} (hd : Dense D) (x : D)
    (o : Z) (ho : ∀ z : Z, z ≠ o → IsOpen {z}) (u : I → Z → X)
    (hu : ∀ i, Continuous (u i)) (hr : ∀ i z, u i z = r ↔ z = o)
    {F : Set I} (hf : F.Finite) :
    ∃ s : Z → D, Continuous s ∧ s o = x ∧
      ∀ i ∈ F, ∀ z, label (x.val i) ((s z).val i) = u i z := by
  classical
  obtain ⟨a, ha⟩ := Countable.exists_injective_nat I
  obtain ⟨b, hb⟩ := Countable.exists_injective_nat Z
  let L (z : Z) := F ∪ a ⁻¹' Iic (b z)
  have hL (z) : (L z).Finite := hf.union ((finite_Iic _).preimage ha.injOn)
  let q (z : Z) (i : I) := if h : u i z = r then 0 else e.symm ⟨u i z, h⟩
  choose y hy using fun z ↦ simultaneous_dense_steps hd x.val (q z) (hL z)
  let s (z : Z) := if z = o then x else y z
  have hs : s o = x := ite_eq_left rfl
  have hstep (i : I) (z : Z) (hz : z ≠ o) (hi : i ∈ L z) :
      Step (x.val i) ((s z).val i) (q z i) ∧ (e (q z i)).val = u i z := by
    refine ⟨by simpa only [s, ite_eq_right hz] using hy z i hi, ?_⟩
    simp only [q, dite_eq_right (mt (hr i z).mp hz), e.apply_symm_apply]
  refine ⟨s, ?_, hs, fun i hi z ↦ ?_⟩
  · refine IsInducing.subtypeVal.continuous_iff.mpr (continuous_pi fun i ↦
      continuous_iff_continuousAt.mpr fun z ↦ ?_)
    by_cases hz : z = o
    · subst z
      apply tendsto_def.mpr
      intro V hv
      change V ∈ 𝓝 ((s o).val i) at hv
      rw [hs] at hv
      obtain ⟨U, hu', hsub⟩ := basic_inside hv
      have he : (b ⁻¹' Iio (a i) \ {o}).Finite :=
        ((finite_Iio _).preimage hb.injOn).sdiff
      have hn : (b ⁻¹' Iio (a i) \ {o})ᶜ ∈ 𝓝 o :=
        he.isClosed.isOpen_compl.mem_nhds (fun h ↦ h.2 rfl)
      have hU : U ∈ 𝓝 (u i o) := by rwa [(hr i o).mpr rfl]
      filter_upwards [hn, (hu i).continuousAt.preimage_mem_nhds hU] with w hw hw'
      change (s w).val i ∈ V
      apply hsub
      by_cases hwo : w = o
      · rw [hwo, hs]
        exact self_mem _ _
      have hii : a i ≤ b w := le_of_not_gt fun h ↦ hw ⟨h, hwo⟩
      obtain ⟨ht, ht'⟩ := hstep i w hwo (.inr hii)
      exact .inr ⟨_, ht' ▸ (show u i w ∈ U from hw'), ht⟩
    exact tendsto_def.mpr fun V hv ↦ mem_of_superset ((ho z hz).mem_nhds rfl)
      (singleton_subset_iff.mpr (show (s z).val i ∈ V from mem_of_mem_nhds hv))
  by_cases hz : z = o
  · rw [hz, hs, label_self, (hr i o).mpr rfl]
  obtain ⟨ht, ht'⟩ := hstep i z hz (.inl hi)
  exact ht.label_eq.trans ht'

end TopologyByExample.Alpha.Leading
