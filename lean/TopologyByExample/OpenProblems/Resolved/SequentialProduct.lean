/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Spaces.VaughanSpace
import TopologyByExample.Theorems.SparseTwin008

/-!
# A nonsequential product of Hausdorff sequential countably compact spaces

Collapse disjoint closed sets of Vaughan's space in two separate quotients. The
image of the space in the product is sequentially closed by sequential compactness.
If this image were closed for every pair of disjoint closed sets, disjoint open
neighbourhoods of those sets would follow by pulling a rectangle back from the
product. This would contradict nonnormality of Vaughan's space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SequentialProduct

open QagtPartQ3 Collapse

variable {X : Type} [TopologicalSpace X]

private theorem hausdorff [T3Space X] {A : Set X} (ha : IsClosed A) :
    T2Space (Collapse A) := by
  have sep (x y : X) (hx : x ∉ A) (hne : mk A x ≠ mk A y) :
      Disjoint (𝓝 (mk A x)) (𝓝 (mk A y)) := by
    have hx' : x ∈ (insert y A)ᶜ := fun h ↦
      h.elim (fun e ↦ hne (congrArg (mk A) e)) hx
    have hcl : IsClosed (insert y A) := isClosed_singleton.union ha
    obtain ⟨B, hb, hc, hs⟩ := exists_mem_nhds_isClosed_subset
      (hcl.isOpen_compl.mem_nhds hx')
    have hab : A ⊆ Bᶜ := fun z hz hz' ↦ hs hz' (mem_insert_of_mem y hz)
    have hu : IsOpen (mk A '' interior B) :=
      isOpen_image_mk isOpen_interior fun z hz hz' ↦ (hab hz' (interior_subset hz)).elim
    have hv : IsOpen (mk A '' Bᶜ) := isOpen_image_mk hc.isOpen_compl fun _ _ _ ↦ hab
    have hy : y ∈ Bᶜ := fun hy ↦ hs hy (mem_insert _ _)
    refine Filter.disjoint_iff.mpr ⟨_, hu.mem_nhds
      (mem_image_of_mem _ (mem_interior_iff_mem_nhds.mpr hb)), _,
      hv.mem_nhds (mem_image_of_mem _ hy), ?_⟩
    apply disjoint_left.mpr
    rintro _ ⟨z, hz, rfl⟩ hz'
    have : z ∈ mk A ⁻¹' (mk A '' Bᶜ) := hz'
    rw [preimage_image_mk_of_subset hab] at this
    exact this (interior_subset hz)
  refine t2Space_iff_disjoint_nhds.mpr fun u v huv ↦ ?_
  obtain ⟨x, rfl⟩ := surjective_mk u
  obtain ⟨y, rfl⟩ := surjective_mk v
  by_cases hx : x ∈ A
  · exact (sep y x (fun hy ↦ huv (mk_eq_mk_of_mem hx hy)) (Ne.symm huv)).symm
  exact sep x y hx huv

private theorem cOmega [CountablyCompactSpace X] (A : Set X) :
    IsCOmegaSpace (Collapse A) := by
  have hc : IsCountablyCompact (univ : Set (Collapse A)) := by
    simpa [image_univ, surjective_mk.range_eq] using
      (CountablyCompactSpace.isCountablyCompact_univ.image (continuous_mk (A := A)))
  refine ⟨fun _ ↦ univ, fun _ ↦ isCountablyCompact_iff_countablyCompactSpace.mp hc,
    iUnion_const _, fun F hf ↦ ?_⟩
  exact isClosed_induced_iff.mp (hf 0) |>.elim fun G hG ↦ by
    have he : G = F := by
      ext y
      exact Set.ext_iff.mp hG.2 (⟨y, trivial⟩ : (univ : Set (Collapse A)))
    exact he ▸ hG.1

private theorem closed_range {Y : Type} [TopologicalSpace Y] [SequentialSpace Y] [T2Space Y]
    [SeqCompactSpace X] {f : X → Y} (hc : Continuous f) : IsClosed (range f) := by
  refine IsSeqClosed.isClosed ?_
  intro u y hu hy
  choose v hv using hu
  obtain ⟨x, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq v
  have he : f ∘ (v ∘ φ) = u ∘ φ := funext fun i ↦ hv (φ i)
  exact ⟨x, tendsto_nhds_unique ((hc.tendsto x).comp ht)
    (he.symm ▸ hy.comp hφ.tendsto_atTop)⟩

private theorem normal [T3Space X] [SequentialSpace X] [SeqCompactSpace X]
    (h : HrusakShibakovSequentialCOmegaFiniteProducts) : NormalSpace X := by
  refine ⟨fun A B ha hb hd ↦ ?_⟩
  rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha'⟩
  · exact ⟨∅, univ, isOpen_empty, isOpen_univ, Subset.rfl, subset_univ _, empty_disjoint _⟩
  rcases B.eq_empty_or_nonempty with rfl | ⟨b, hb'⟩
  · exact ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, Subset.rfl, disjoint_empty _⟩
  have := hausdorff ha
  have := hausdorff hb
  have := (h (Collapse A) (Collapse B) inferInstance inferInstance inferInstance inferInstance
    (cOmega A) (cOmega B)).1
  let f := fun x ↦ (mk A x, mk B x)
  have hc : Continuous f := continuous_mk.prodMk continuous_mk
  have hn : (mk A a, mk B b) ∈ (range f)ᶜ := by
    rintro ⟨x, hx⟩
    exact hd.notMem_of_mem_left (mem_of_mk_eq_mk_of_mem (congrArg Prod.fst hx) ha')
      (mem_of_mk_eq_mk_of_mem (congrArg Prod.snd hx) hb')
  obtain ⟨U, V, hu, hv, hau, hbv, hs⟩ :=
    isOpen_prod_iff.mp (closed_range hc).isOpen_compl _ _ hn
  refine ⟨mk A ⁻¹' U, mk B ⁻¹' V, hu.preimage continuous_mk, hv.preimage continuous_mk,
    fun x hx ↦ ?_, fun x hx ↦ ?_, disjoint_left.mpr fun x hx hy ↦ ?_⟩
  · rwa [mem_preimage, mk_eq_mk_of_mem hx ha']
  · rwa [mem_preimage, mk_eq_mk_of_mem hx hb']
  · exact hs (show f x ∈ U ×ˢ V from ⟨hx, hy⟩) (mem_range_self x)

/-- TBE-OP-1840. Even two countably compact factors can fail. -/
public theorem not_op1840 : ¬ HrusakShibakovSequentialCOmegaFiniteProducts :=
  fun h ↦ VaughanSpace.not_normalSpace (normal h)

end TopologyByExample.OpenProblems.Resolved.SequentialProduct
