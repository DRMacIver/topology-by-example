/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.StrictLift
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# Strong Fréchet selection through proper maps in products

A proper surjection with first-countable fibres from a Hausdorff
space preserves and reflects strong Fréchet selection after taking
a product with an arbitrary space. Only the first coordinate needs
the Hausdorff hypothesis. The maps themselves are closed under
countable products.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

/-- The maps through which we compare strong Fréchet selection. -/
structure FirstFibres {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop where
  /-- Properness. -/
  proper : IsProperMap f
  /-- No point of the second space is omitted. -/
  onto : Surjective f
  /-- Every fibre is first countable as a subspace. -/
  first : ∀ y, FirstCountableTopology (f ⁻¹' {y})

namespace FirstFibres

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z] {f : X → Y}

/-- For the lift only the coordinate acted on by the proper map needs
to be Hausdorff. -/
theorem lift [T2Space X] (h : FirstFibres f) (hs : StronglyFrechetUrysohn (Y × Z)) :
    StronglyFrechetUrysohn (X × Z) := by
  rintro A ⟨x, z⟩ hd ha
  obtain ⟨V, hv, hm, hh, ht⟩ := Fibres.control h.proper.isClosedMap
    (h.proper.isCompact_preimage isCompact_singleton) (h.first (f x)) rfl
  let B (n) := Prod.map f (id : Z → Z) '' (A n ∩ Prod.fst ⁻¹' V n)
  have hb : Antitone B := fun _ _ he ↦
    image_mono (inter_subset_inter (hd he) (preimage_mono (hh he)))
  have hc (n) : (f x, z) ∈ closure (B n) := by
    have hw : (x, z) ∈ closure (A n ∩ Prod.fst ⁻¹' V n) :=
      mem_closure_iff_nhds.mpr fun U hu ↦ by
        obtain ⟨p, hp, hp'⟩ := mem_closure_iff_nhds.mp (ha n) _
          (inter_mem hu (continuous_fst.continuousAt.preimage_mem_nhds ((hv n).mem_nhds (hm n))))
        exact ⟨p, hp.1, hp', hp.2⟩
    exact mem_closure_image (h.proper.continuous.prodMap continuous_id).continuousAt hw
  obtain ⟨b, he, hu⟩ := hs B _ hb hc
  choose a ha heq using he
  have ht' : Tendsto (Prod.map f id ∘ a) atTop (𝓝 (f x, z)) :=
    hu.congr' (.of_forall fun n ↦ (heq n).symm)
  exact ⟨a, fun n ↦ (ha n).1, (ht (fun n ↦ (a n).1) ht'.fst_nhds
    (fun n ↦ (ha n).2)).prodMk_nhds ht'.snd_nhds⟩

/-- The partner can be held fixed in both directions. -/
theorem product_iff [T2Space X] (h : FirstFibres f) (Z : Type*) [TopologicalSpace Z] :
    StronglyFrechetUrysohn (X × Z) ↔ StronglyFrechetUrysohn (Y × Z) :=
  ⟨fun hs ↦ hs.proper_image (h.proper.prodMap isProperMap_id)
    (h.onto.prodMap surjective_id), h.lift⟩

/-- Countable products of these maps are again of this kind. -/
theorem pi {I : Type*} [Countable I] {P Q : I → Type*} [∀ i, TopologicalSpace (P i)]
    [∀ i, TopologicalSpace (Q i)] {g : ∀ i, P i → Q i}
    (h : ∀ i, FirstFibres (g i)) : FirstFibres (fun (p : ∀ i, P i) i ↦ g i (p i)) := by
  refine ⟨IsProperMap.pi_map (fun i ↦ (h i).proper), fun q ↦ ?_, fun q ↦ ?_⟩
  · choose p hp using fun i ↦ (h i).onto (q i)
    exact ⟨p, funext hp⟩
  let F (i) := g i ⁻¹' {q i}
  have : ∀ i, FirstCountableTopology (F i) := fun i ↦ (h i).first _
  let E := (fun (p : ∀ i, P i) i ↦ g i (p i)) ⁻¹' {q}
  let e (x : E) (i) : F i := ⟨x.val i, congrFun (show (fun j ↦ g j (x.val j)) = q
    from x.property) i⟩
  have hi := IsEmbedding.piMap (f := fun i ↦ (Subtype.val : F i → P i))
    fun _ ↦ IsEmbedding.subtypeVal
  have he : IsEmbedding e := hi.of_comp_iff.mp IsEmbedding.subtypeVal
  exact he.isInducing.firstCountableTopology

end FirstFibres

end TopologyByExample.Alpha
