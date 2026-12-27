/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.GDeltaModification
import TopologyByExample.Theorems.SparseTwin058

/-!
# Maps of Gδ modifications

Inducing maps and embeddings remain so under Gδ modification.
A binary product of modifications is canonically homeomorphic
to the modification of the product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.GDeltaModification

variable {X Y : Type*}

/-- The same underlying function between the modified sets. -/
@[expose] def liftMap (f : X → Y) (p : GDeltaModification X) : GDeltaModification Y :=
  mk (f p.val)

/-- Lifting a surjection gives a surjection. -/
theorem surjective_liftMap {f : X → Y} (hs : Surjective f) : Surjective (liftMap f) :=
  fun y ↦ by
    obtain ⟨x, he⟩ := hs y.val
    exact ⟨mk x, injective he⟩

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- The modified topology on an induced space is still induced. -/
theorem inducing {f : X → Y} (hf : IsInducing f) : IsInducing (liftMap f) := by
  refine isInducing_iff_nhds.mpr fun p ↦ le_antisymm
    ((continuous_map hf.continuous).tendsto p).le_comap ?_
  intro S hs
  obtain ⟨U, hu, ho, hp⟩ := mem_nhds_iff.mp hs
  obtain ⟨G, hg, hx, he⟩ := isOpen_iff.mp ho p hp
  obtain ⟨V, hv, rfl⟩ := hg.eq_iInter_nat
  choose W hw heq using fun n ↦ hf.isOpen_iff.mp (hv n)
  have ha : f p.val ∈ ⋂ n, W n := mem_iInter.mpr fun n ↦
    show p.val ∈ f ⁻¹' W n from (heq n).symm.subset (mem_iInter.mp hx n)
  refine Filter.mem_comap.mpr
    ⟨_, (isOpen_preimage (IsGδ.iInter fun n ↦ (hw n).isGδ)).mem_nhds ha, fun z hz ↦ hu (he ?_)⟩
  exact mem_iInter.mpr fun n ↦ (heq n).subset
    (mem_iInter.mp (show f z.val ∈ ⋂ n, W n from hz) n)

/-- Every embedding induces an embedding. -/
theorem embedding {f : X → Y} (hf : IsEmbedding f) : IsEmbedding (liftMap f) :=
  ⟨inducing hf.isInducing, fun _ _ h ↦ injective (hf.injective (congrArg val h))⟩

omit [TopologicalSpace X] in
/-- The range of the lifted subtype inclusion. -/
theorem range_subtypeVal (S : Set X) :
    range (liftMap (Subtype.val : S → X)) = val ⁻¹' S := by
  ext x
  exact ⟨by rintro ⟨p, rfl⟩; exact p.val.property,
    fun hx ↦ ⟨mk ⟨x.val, hx⟩, rfl⟩⟩

/-- The Gδ modification commutes with binary products. -/
def prodHomeomorph (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] :
    GDeltaModification (X × Y) ≃ₜ GDeltaModification X × GDeltaModification Y where
  toFun p := (liftMap Prod.fst p, liftMap Prod.snd p)
  invFun p := mk (p.1.val, p.2.val)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_map continuous_fst).prodMk (continuous_map continuous_snd)
  continuous_invFun := lift
    ((continuous_val.comp continuous_fst).prodMk (continuous_val.comp continuous_snd))

end TopologyByExample.GDeltaModification
