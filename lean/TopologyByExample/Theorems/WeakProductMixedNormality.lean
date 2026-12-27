/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductCountable
public import TopologyByExample.Theorems.WeakProductPunctures

/-!
# Changing centres in products with two kinds of distinguished points

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} [Infinite I]

theorem markers_of_countable_basis {Y : Type} [TopologicalSpace Y] [RegularSpace Y] (p : Y)
    [(𝓝 p).IsCountablyGenerated] : Nonempty (Markers p I) := by
  obtain ⟨U, -, hb⟩ := (nhds_basis_opens p).exists_antitone_subbasis
  let e := Infinite.natEmbedding I
  apply (countable_markers p).some.shrink
  refine ⟨U ∘ Function.invFun e, fun _ ↦ hb.mem _, fun V hv ↦ ?_⟩
  obtain ⟨k, hk⟩ := hb.mem_iff.mp hv
  exact ⟨e k, by simpa only [Function.comp_apply, Function.leftInverse_invFun e.injective k]⟩

variable {X : I → Type} [∀ i, TopologicalSpace (X i)] [∀ i, T3Space (X i)]
variable [∀ i, Nontrivial (X i)] {a b : ∀ i, X i}

theorem transfer_mixed
    (h : ∀ i, (𝓝 (b i)).IsCountablyGenerated ∨
      CompactSpace (X i) ∧ Based (b i) I ∧ MetacompactSpace ↥({b i}ᶜ : Set (X i)))
    (hn : NormalSpace (Space a)) : NormalSpace (Space b) := by
  have hm (i) : Nonempty (Markers (b i) I) := by
    rcases h i with hc | ⟨hc, hd⟩
    · exact markers_of_countable_basis _
    exact Markers.compact_iff.mpr hd
  exact transfer le_rfl (fun i ↦ (hm i).some) hn

end TopologyByExample.WeakProduct
