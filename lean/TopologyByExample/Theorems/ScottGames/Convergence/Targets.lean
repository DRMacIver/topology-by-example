/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Convergence.Smyth
public import TopologyByExample.Theorems.ScottGames.Expanded.Equivalence

/-!
# Smyth sequentiality is another equivalent question

Even for first-countable complete lattices with a first-countable ccc
Corson patch, countable tightness of the Smyth powerdomain has exactly
the strength of the universal W sobriety statement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame

open Columns SequentialScott.Tokens CorsonCcc

namespace Tower

variable {H : CoverFamilies}

/-- At height one, omit one specified root entry. -/
def noLabel (H : CoverFamilies) (a : OmegaOne) : Set (Space H) :=
  band (system H) 1 {code (root, a)}

/-- The test target has no root entry at all. -/
def unlabelled (H : CoverFamilies) : Set (Space H) := ⋂ a, noLabel H a

theorem label_closed (H : CoverFamilies) (a : OmegaOne) :
    IsClosed ((Patch.val : K H → Space H) ⁻¹' noLabel H a) := by
  refine Patch.closed (compact_band (stable H) (by simp) (by simp) _) ?_
  refine isSaturated_iff_forall_specLE.mpr fun x hx y hy ↦ ?_
  have hxy := FirstCountableScott.specLE_iff_le.mp hy
  exact ⟨hx.1.trans hxy.1, fun b hb hm ↦ hx.2 b hb (hxy.2 hm)⟩

theorem compact_unlabelled (H : CoverFamilies) : IsCompact (unlabelled H) := by
  let p := Patch.val (X := Space H)
  have he : Function.Surjective p := fun x ↦ ⟨⟨x⟩, rfl⟩
  have hc : IsClosed (p ⁻¹' unlabelled H) := by
    rw [unlabelled, preimage_iInter]
    exact isClosed_iInter (label_closed H)
  rw [← image_preimage_eq (unlabelled H) he]
  exact hc.isCompact.image Patch.continuous_val

theorem full_label (H : CoverFamilies) (a b : OmegaOne) :
    full H b ∈ noLabel H a ↔ a ≠ b := by
  simp [noLabel, band, full, root, assign]

/-- All but finitely many full trees belong to any neighbourhood of the target. -/
theorem cofinite_full {U : Set (Space H)} (hu : U ∈ 𝓝ˢ (unlabelled H)) :
    {a : OmegaOne | full H a ∉ U}.Finite := by
  obtain ⟨V, hv, ho, he⟩ := mem_nhdsSet.mp hu
  let p := Patch.val (X := Space H)
  let D a := (p ⁻¹' noLabel H a)ᶜ
  have hc := (ho.preimage (Patch.continuous_val (X := Space H))).isClosed_compl.isCompact
  have hs : (p ⁻¹' V)ᶜ ⊆ ⋃ a, D a := by
    intro y hy
    by_contra h
    exact hy (he (mem_iInter.mpr fun a ↦ by_contra fun hn ↦ h (mem_iUnion.mpr ⟨a, hn⟩)))
  obtain ⟨F, hf⟩ := hc.elim_finite_subcover D (fun a ↦ (label_closed H a).isOpen_compl) hs
  refine F.finite_toSet.subset fun a ha ↦ ?_
  have hm : (⟨full H a⟩ : K H) ∈ (p ⁻¹' V)ᶜ := fun h ↦ ha (hv h)
  obtain ⟨b, hb, h⟩ := mem_iUnion₂.mp (hf hm)
  have heq : b = a := by_contra fun h' ↦ h ((full_label H b a).mpr h')
  exact heq ▸ hb

theorem uncountable_outer (H : CoverFamilies) :
    ¬(𝓝ˢ (unlabelled H)).IsCountablyGenerated := by
  intro h
  obtain ⟨U, hu⟩ := (𝓝ˢ (unlabelled H)).exists_antitone_basis
  apply not_countable_univ (α := OmegaOne)
  apply (countable_iUnion fun n ↦ (cofinite_full (hu.mem n)).countable).mono
  intro a _
  let b := code (root, a)
  have hs : unlabelled H ⊆ miss (system H) b := fun _ hx ↦
    (mem_iInter.mp hx a).2 b (Finset.mem_singleton_self _)
  obtain ⟨n, -, hn⟩ := hu.toHasBasis.mem_iff.mp (mem_nhdsSet.mpr
    ⟨_, Subset.rfl, open_miss _ _, hs⟩)
  refine mem_iUnion.mpr ⟨n, fun hm ↦ ?_⟩
  have he : full H a ∈ noLabel H a :=
    ⟨by simp [full], fun z hz ↦ Finset.mem_singleton.mp hz |>.symm ▸ hn hm⟩
  exact (full_label H a a).mp he rfl

theorem targets (H : CoverFamilies) : CompactTargets (Space H) :=
  fun _ hk ↦ Patch.corson hk

theorem smyth_not_tight (H : CoverFamilies) :
    ¬CountablyTightSpace (SmythPowerdomain (Space H)) :=
  fun ht ↦ uncountable_outer H (Convergence.outer_of_tight _ (compact_unlabelled H) ht)

theorem smyth_not_sequential (H : CoverFamilies) :
    ¬SequentialSpace (SmythPowerdomain (Space H)) :=
  fun _ ↦ smyth_not_tight H CompactHausdorff.sequential_countablyTight

end Tower

namespace Convergence

/-- A compact-target W hypothesis on the original space, and an ordinary
countability property on its Smyth powerdomain. -/
theorem smyth_equivalence :
    Sobriety ↔ ∀ (X : Type) [TopologicalSpace X] [ScottTopologySpace X]
      [LocallyCompactSpace X], CompactTargets X → FirstCountableTopology (SmythPowerdomain X) := by
  constructor
  · intro h X _ _ _ ht
    have := coreCompactSpace_of_locallyCompactSpace (X := X)
    exact smyth_of_outer fun K hk ↦ WAnchors.outer_iff.mp h X K hk (ht K hk)
  intro h
  apply equivalences.2.2.2.2.2.2.2.mpr
  rintro ⟨H⟩
  have := h _ (Tower.targets H)
  exact Tower.smyth_not_sequential H inferInstance

/-- Strengthening the hypotheses and asking only for countable tightness
leaves the universal statement unchanged. -/
theorem smyth_lattice_iff :
    Sobriety ↔ ∀ (X : Type) [CompleteLattice X] [TopologicalSpace X] [IsScott X univ]
      [LocallyCompactSpace X] [FirstCountableTopology X]
      [CorsonCompactSpace (Patch X)] [FirstCountableTopology (Patch X)],
      TopologicalCcc (Patch X) → CountablyTightSpace (SmythPowerdomain X) := by
  constructor
  · intro h X _ _ _ _ _ _ _ _
    have : ScottTopologySpace X := FirstCountableScott.scottTopologySpace
    have := smyth_equivalence.mp h X fun _ hk ↦ Patch.corson hk
    exact CompactHausdorff.sequential_countablyTight
  intro h
  apply equivalences.2.2.2.2.2.2.2.mpr
  rintro ⟨H⟩
  exact Tower.smyth_not_tight H (h _ (Tower.patch_ccc H))

end Convergence

end TopologyByExample.ScottGame
