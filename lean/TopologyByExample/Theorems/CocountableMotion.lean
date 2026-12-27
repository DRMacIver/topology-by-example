/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoarseningGlobal
public import TopologyByExample.Theorems.SparseTwin091
import TopologyByExample.Theorems.CountableDeletionTransfer

/-!
# Moving points after cocountable coarsening

Homeomorphisms descend through the global coarsening. To move two points
within a surviving open set, use transitivity of supported homeomorphisms
on connected open sets of the original space. For a product of two connected
nontrivial Tychonoff spaces, deletion of any countable subset leaves a dense
connected union of coordinate lines.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countably many points cannot disconnect a product of two nontrivial
connected Tychonoff spaces. No closedness of the deleted set is needed. -/
theorem isPreconnected_of_countable_compl_prod [CompletelyRegularSpace X] [T1Space X]
    [CompletelyRegularSpace Y] [T1Space Y] [PreconnectedSpace X] [PreconnectedSpace Y]
    [Nontrivial X] [Nontrivial Y] {S : Set (X × Y)} (hs : Sᶜ.Countable) :
    IsPreconnected S := by
  obtain ⟨x₀, x₁, hxx⟩ := exists_pair_ne X
  obtain ⟨y₀, y₁, hyy⟩ := exists_pair_ne Y
  obtain ⟨a, ha⟩ : ∃ a, a ∉ Prod.fst '' Sᶜ := by
    by_contra! h
    exact CountableDeletionTransfer.notCountableOfPreconnected hxx isOpen_univ univ_nonempty
      ((hs.image Prod.fst).mono fun x _ ↦ h x)
  let T := (Prod.snd '' Sᶜ)ᶜ
  let V := range fun y : Y ↦ (a, y)
  let H (t : T) := range fun x : X ↦ (x, t.val)
  have hv : IsPreconnected V := isPreconnected_range (continuous_const.prodMk continuous_id)
  have hc : IsPreconnected (⋃ t : T, V ∪ H t) := by
    refine isPreconnected_iUnion ⟨(a, y₀), mem_iInter.mpr fun _ ↦ Or.inl ⟨y₀, rfl⟩⟩ fun t ↦ ?_
    exact hv.union (a, t.val) ⟨t.val, rfl⟩ ⟨a, rfl⟩
      (isPreconnected_range (continuous_id.prodMk continuous_const))
  refine hc.subset_closure (iUnion_subset fun t ↦ union_subset ?_ ?_) ?_
  · rintro _ ⟨y, rfl⟩
    exact not_not.mp fun h ↦ ha ⟨(a, y), h, rfl⟩
  · rintro _ ⟨x, rfl⟩
    exact not_not.mp fun h ↦ t.property ⟨(x, t.val), h, rfl⟩
  rintro ⟨x, y⟩ _
  apply mem_closure_iff.mpr
  intro U hu hxy
  let D := (fun b : Y ↦ (x, b)) ⁻¹' U
  have hd : IsOpen D := hu.preimage (continuous_const.prodMk continuous_id)
  obtain ⟨t, ht, ht'⟩ : ∃ t ∈ D, t ∈ T := by
    by_contra! h
    exact CountableDeletionTransfer.notCountableOfPreconnected hyy hd ⟨y, hxy⟩
      ((hs.image Prod.snd).mono fun b hb ↦ not_not.mp (h b hb))
  exact ⟨(x, t), ht, mem_iUnion.mpr ⟨⟨t, ht'⟩, Or.inr ⟨x, rfl⟩⟩⟩

namespace CocountableOpens

/-- An injective continuous map descends to the coarsenings since the inverse
image of every countable set remains countable. -/
theorem continuous_descend {f : X → Y} (hf : Continuous f) (hi : Function.Injective f) :
    Continuous (fun x : CocountableOpens X ↦ of (f x.val)) := by
  refine continuous_def.mpr fun U hu ↦ ⟨hu.1.preimage hf, ?_⟩
  rintro ⟨x, hx⟩
  rw [← preimage_compl]
  exact (hu.2 ⟨_, hx⟩).preimage (of.injective.comp (hi.comp of.symm.injective))

/-- Any homeomorphism of the original spaces survives coarsening. -/
def congr (e : X ≃ₜ Y) : CocountableOpens X ≃ₜ CocountableOpens Y where
  toEquiv := of.symm.trans (e.toEquiv.trans of)
  continuous_toFun := continuous_descend e.continuous e.injective
  continuous_invFun := continuous_descend e.symm.continuous e.symm.injective

open OpenProblems.Solutions.Sweep29HTwoHomogeneous in
/-- Every nonempty open set in the coarsening supports transitive motion whenever
the original space is strongly locally homogeneous and countable closed sets do
not disconnect it. -/
theorem stronglyLocallyHomogeneous [StronglyLocallyHomogeneousSpace X]
    (h : ∀ U : Set X, IsOpen U → Uᶜ.Countable → IsPreconnected U) :
    StronglyLocallyHomogeneousSpace (CocountableOpens X) := by
  refine ⟨fun x U hu hx ↦ ⟨U, hu, hx, Subset.rfl, fun a ha b hb ↦ ?_⟩⟩
  have hc : (of ⁻¹' U : Set X)ᶜ.Countable := (hu.2 ⟨x, hx⟩).preimage of.injective
  obtain ⟨e, he, hfix⟩ := exists_supported_of_isPreconnected
    localBump_of_stronglyLocallyHomogeneous hu.1 (h _ hu.1 hc)
    (show a.val ∈ of ⁻¹' U from ha) (show b.val ∈ of ⁻¹' U from hb)
  exact ⟨congr e, congrArg of he, fun z hz ↦ congrArg of (hfix z.val hz)⟩

end CocountableOpens

end TopologyByExample
