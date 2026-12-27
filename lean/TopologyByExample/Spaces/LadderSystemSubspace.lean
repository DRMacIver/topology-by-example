/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemIsolatedComplement
public import TopologyByExample.Spaces.LadderSystemTopology
public import TopologyByExample.Spaces.LadderSystemCuts

/-!
# Metrizing subspaces by disjoint ladder tails

A subspace only needs to separate the parts of its remaining
ladders that it still contains.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Data

open Set Topology TopologicalSpace Space

variable {I N : Type} {A : Data I N}

/-- The retained tips as points of a subspace. -/
def retained (Y : Set A.Space) : Set Y := Subtype.val ⁻¹' A.tips

/-- The indices of the tips in the subspace. -/
def labels (Y : Set A.Space) : Set I := tip ⁻¹' Y

/-- No retained node belongs to two selected tails with distinct retained tips. -/
def CutsWithin (Y : Set A.Space) (f : I → ℕ) : Prop :=
  ∀ i ∈ labels Y, ∀ j ∈ labels Y, ∀ p ∈ Y, p ∈ A.basic i (f i) → p ∈ A.basic j (f j) → i = j

variable {Y : Set A.Space} {f : I → ℕ}

theorem isClosed_retained (Y : Set A.Space) : IsClosed (retained Y) :=
  A.isClosed_tips.preimage continuous_subtypeVal

theorem isDiscrete_retained (Y : Set A.Space) : IsDiscrete (retained Y) :=
  A.isDiscrete_tips.preimage continuous_subtypeVal.continuousOn Subtype.val_injective

theorem isOpen_singleton_of_not_retained (y : Y) (hy : y ∉ retained Y) :
    IsOpen ({y} : Set Y) := by
  have ho : IsOpen ({y.val} : Set A.Space) := by
    rcases y with ⟨i | u, _⟩
    · exact (hy (A.tip_mem_tips i)).elim
    exact A.isOpen_node u
  refine isOpen_induced_iff.mpr ⟨_, ho, ?_⟩
  ext z
  exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val (mem_singleton_iff.mp h)⟩

theorem Cuts.within (h : A.Cuts (labels Y) f) : CutsWithin Y f := by
  intro i hi j hj p _ hp hq
  exact Classical.byContradiction fun hn ↦ disjoint_left.mp (h.disjoint hi hj hn) hp hq

theorem CutsWithin.pointCountable (h : CutsWithin Y f) : HasPointCountableBase Y := by
  have pick (d : retained Y) : ∃ i, d.val.val = tip i := by
    obtain ⟨i, hi⟩ := d.property
    exact ⟨i, hi.symm⟩
  choose i hi using pick
  have lab (d : retained Y) : i d ∈ labels Y :=
    show tip (i d) ∈ Y from hi d ▸ d.val.property
  let U (d : retained Y) := (Subtype.val : Y → A.Space) ⁻¹' A.basic (i d) (f (i d))
  refine pointCountable_of_expansion isOpen_singleton_of_not_retained U
    (fun _ ↦ (A.isOpen_basic _ _).preimage continuous_subtypeVal) ?_ ?_
  · intro d
    change d.val.val ∈ A.basic _ _
    rw [hi d]
    exact rfl
  intro d e hne
  apply disjoint_left.mpr
  intro p hp hq
  have he := h _ (lab d) _ (lab e) _ p.property hp hq
  exact hne (Subtype.ext (Subtype.ext ((hi d).trans ((congrArg tip he).trans (hi e).symm))))

theorem cutsWithin_of_collectionwiseHausdorff (h : CollectionwiseHausdorffSpace Y) :
    ∃ f, CutsWithin Y f := by
  obtain ⟨U, hu, hm, hd⟩ := h.expand _ (isClosed_retained Y) (isDiscrete_retained Y)
  let d (i : I) (hi : i ∈ labels Y) : retained Y := ⟨⟨tip i, hi⟩, A.tip_mem_tips i⟩
  have choice (i : I) : ∃ k, ∀ hi : i ∈ labels Y,
      Subtype.val ⁻¹' A.basic i k ⊆ U (d i hi) := by
    by_cases hi : i ∈ labels Y
    · obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (hu (d i hi))
      have hp := hm (d i hi)
      rw [← he] at hp
      obtain ⟨k, hk⟩ := basic_of_open hw (show tip i ∈ W from hp)
      exact ⟨k, fun _ ↦ (preimage_mono hk).trans_eq he⟩
    exact ⟨0, fun h ↦ (hi h).elim⟩
  choose g hg using choice
  refine ⟨g, fun i hi j hj p hp hu hv ↦ ?_⟩
  have he : d i hi = d j hj := by
    by_contra hn
    exact disjoint_left.mp (hd hn) (hg _ hi (a := ⟨p, hp⟩) hu) (hg _ hj hv)
  exact tip.inj (congrArg (fun z : retained Y ↦ z.val.val) he)

end TopologyByExample.LadderSystems.Data
