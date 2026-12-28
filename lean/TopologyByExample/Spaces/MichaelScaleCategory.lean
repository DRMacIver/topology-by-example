/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleCrowded
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Spaces.WideDiscreteBaire

/-!
# The Baire property of powers with dense isolated points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MichaelScale

open MichaelModification ScaleSets

/-- A product of copies of a space with a dense discrete subspace is Baire. -/
theorem dense_power {X : Type} [TopologicalSpace X] {D : Set X} (I : Type)
    (hd : Dense D) (hi : IsDiscrete D) : BaireSpace (I → X) := by
  have := isDiscrete_iff_discreteTopology.mp hi
  have : StronglyChoquetSpace (I → D) := WideDiscrete.strong
  have : BaireSpace (I → D) := StronglyChoquetSpace.baire
  have he : DenseRange (Subtype.val : D → X) := by simpa [DenseRange] using hd
  exact baireSpace_of_isInducing_of_denseRange
    (IsInducing.piMap fun _ : I ↦ IsInducing.subtypeVal)
    (DenseRange.piMap fun _ ↦ he)

/-- Every power of the version with dense codes is Baire. -/
theorem baire (s : Scale) (I : Type) (hd : Dense s.family.codes) :
    BaireSpace (I → s.Space) := by
  have he : Dense (s.family.codes \ finiteSupport) := by
    exact hd.mono fun x hx ↦ ⟨hx, disjoint_left.mp s.family.disjoint hx⟩
  exact dense_power I (dense_isolated he) (discrete_of_subset Subset.rfl)

/-- In a Baire modification the countable core has empty interior. -/
theorem dense_of_baire (s : Scale) [BaireSpace s.Space] : Dense s.family.codes := by
  have : T2Space s.Space := hausdorff
  have hp := LayerBases.perfectSpace_of_dense core_dense
  have hc : Dense (⋂ p ∈ s.core, ({p}ᶜ : Set s.Space)) := by
    refine dense_biInter_of_isOpen (fun _ _ ↦ isOpen_compl_singleton)
      s.countable_core (fun p h ↦ dense_compl_singleton_iff_not_open.mpr fun ho ↦ ?_)
    let x : finiteSupport := ⟨out p, h⟩
    have he : (keep s.family.codes : finiteSupport → _) ⁻¹' {p} = {x} := by
      ext y
      change keep s.family.codes y = p ↔ y = x
      exact ⟨fun h ↦ Subtype.ext (congrArg out h), by rintro rfl; exact injective_out rfl⟩
    have hnot := dense_compl_singleton_iff_not_open.mp (dense_compl_singleton x)
    exact hnot (he ▸ ho.preimage closedEmbedding_keep.continuous)
  refine dense_iff_inter_open.mpr fun U ho hu ↦ ?_
  obtain ⟨x, hx, hd⟩ := core_dense.inter_open_nonempty _ ho hu
  obtain ⟨p, hp, h⟩ := hc.inter_open_nonempty _ (ho.preimage continuous_out)
    ⟨keep s.family.codes ⟨x, hd⟩, hx⟩
  exact ⟨out p, hp, (MichaelModification.mem p).resolve_left fun h' ↦
    mem_iInter₂.mp h p h' rfl⟩

/-- The category test is the same for all nonempty powers. -/
theorem baire_iff (s : Scale) (I : Type) [Nonempty I] :
    BaireSpace (I → s.Space) ↔ Dense s.family.codes :=
  ⟨fun h ↦ by
    have : BaireSpace s.Space := Classical.byContradiction fun hn ↦
      WideDiscrete.not_baire hn h
    exact dense_of_baire s, baire s I⟩

/-- The thin version misses every code containing zero, and fails the test. -/
theorem thin_not_dense : ¬Dense thinScale.family.codes := by
  intro h
  let U : Set (ℕ → Bool) := {x | x 0 = true}
  have ho : IsOpen U := (isOpen_discrete {true}).preimage
    (show Continuous (fun x : ℕ → Bool ↦ x 0) from continuous_apply 0)
  obtain ⟨_, hx, hc⟩ := h.inter_open_nonempty _ ho ⟨fun _ ↦ true, rfl⟩
  exact thin_omits hc hx

end TopologyByExample.MichaelScale
