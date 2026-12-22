/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KnasterQuotientLindelof
public import TopologyByExample.Theorems.OpenProblemSpacesMainClosures
public import TopologyByExample.Theorems.Consolidated.OkunevProduct
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Spaces.FiniteBooleanPower

/-!
# Quotient fans with labels in Moore's L-space times the rationals

Countable tightness reduces the product problem to countably many labels.
On those labels only countably many circle coordinates can vary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions

namespace TopologyByExample.MooreRationalFan

/-- A countably tight subspace of a product of first-countable spaces with
countable supports remains Fréchet–Urysohn after multiplying by a first-countable space. -/
theorem prod_of_support {X Y T ι : Type*} [TopologicalSpace X] [CountablyTightSpace X]
    [TopologicalSpace T] [FirstCountableTopology T]
    [TopologicalSpace Y] [FirstCountableTopology Y]
    {w : X → ι → T} (hind : IsInducing w) (base : T)
    (supp : X → Set ι) (hs : ∀ z, (supp z).Countable)
    (zero : ∀ z i, i ∉ supp z → w z i = base) :
    FrechetUrysohnSpace (X × Y) := by
  have ht : CountablyTightSpace (X × Y) :=
    OpenProblems.Solutions.OkunevProduct.countablyTightSpace_prod_of_firstCountable
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨B, hBA, hb, h⟩ := ht.out A x hx
  let J := ⋃ z ∈ insert x B, supp z.1
  have hJ : J.Countable := (hb.insert x).biUnion fun z _ ↦ hs z.1
  have : Countable J := hJ.to_subtype
  let f (z : X × Y) := ((fun i : J ↦ w z.1 i), z.2)
  have hf : Continuous f :=
    (continuous_pi fun i : J ↦ (continuous_apply i.val).comp
      (hind.continuous.comp continuous_fst)).prodMk continuous_snd
  obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp
    (image_closure_subset_closure_image hf (mem_image_of_mem f h))
  choose u hu he using fun n ↦ (show ∃ z ∈ B, f z = v n from hv n)
  have lim : Tendsto (f ∘ u) atTop (𝓝 (f x)) := (show f ∘ u = v from funext he).symm ▸ ht
  refine ⟨u, fun n ↦ hBA (hu n), ?_⟩
  have hs : Tendsto (fun n ↦ (u n).2) atTop (𝓝 x.2) :=
    (continuous_snd.tendsto (f x)).comp lim
  suffices Tendsto (fun n ↦ (u n).1) atTop (𝓝 x.1) from
    this.prodMk_nhds hs
  rw [hind.tendsto_nhds_iff, tendsto_pi_nhds]
  intro i
  by_cases hi : i ∈ J
  · exact (tendsto_pi_nhds.mp ((continuous_fst.tendsto (f x)).comp lim)) ⟨i, hi⟩
  have hz (z : X × Y) (h : z ∈ insert x B) : w z.1 i = base :=
    zero _ _ fun e ↦ hi (mem_biUnion h e)
  change Tendsto (fun n ↦ w (u n).1 i) atTop (𝓝 (w x.1 i))
  rw [hz x (mem_insert _ _)]
  rw [show (fun n ↦ w (u n).1 i) = fun _ ↦ base from funext fun n ↦ hz _ (Or.inr (hu n))]
  exact tendsto_const_nhds

/-- A Fréchet–Urysohn product with the fan gives a Fréchet–Urysohn quotient. -/
theorem quotient {X : Type*} [TopologicalSpace X]
    [FrechetUrysohnSpace (X × KnasterKuratowskiFan)] :
    FrechetUrysohnSpace (KnasterQuotient.Space X) := by
  let q := Collapse.mk (KnasterQuotient.fibre X)
  have hc : IsClosed (KnasterQuotient.fibre X) :=
    isClosed_singleton.preimage continuous_snd
  refine ⟨fun s y hy ↦ ?_⟩
  have he : q '' (q ⁻¹' s) = s := image_preimage_eq s Collapse.surjective_mk
  obtain ⟨x,hx,rfl⟩ := (Collapse.isClosedMap_mk hc).closure_image_subset
    (q ⁻¹' s) (show y ∈ closure (q '' (q ⁻¹' s)) by rwa [he])
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hx
  exact ⟨q ∘ u, hu, Collapse.continuous_mk.continuousAt.tendsto.comp ht⟩

/-- Products with first-countable factors are still Fréchet–Urysohn. -/
theorem prod {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y] :
    FrechetUrysohnSpace (MooreZfcLSpace × Y) := by
  let := OpenProblemSpacesMainClosures.mooreZfcLSpace_frechetUrysohn
  have : CountablyTightSpace MooreZfcLSpace := CompactHausdorff.sequential_countablyTight
  let c := MooreLSpace.osc OmegaOne.coherentSeq MooreLSpace.lowerTrace
  let w : MooreZfcLSpace → OmegaOne → AddCircle (1 : ℝ) := MooreLSpace.embed mooreZ c
  have hind : IsInducing w := ⟨rfl⟩
  exact prod_of_support hind 0 (fun z ↦ Iio z.toΩ) (fun _ ↦ OmegaOne.countable_Iio _)
    (fun y i h ↦ by simp [w, MooreLSpace.embed, MooreLSpace.point, show ¬ i < y.toΩ from h])

/-- The quotient fan over the product of Moore's L-space and the rationals. -/
abbrev Space := KnasterQuotient.Space (MooreZfcLSpace × ℚ)

/-- The closed quotient map allows a convergent sequence to be found upstairs. -/
theorem frechet : FrechetUrysohnSpace Space := by
  let X := MooreZfcLSpace × ℚ
  have : FrechetUrysohnSpace (X × KnasterKuratowskiFan) :=
    (Homeomorph.frechetUrysohnSpace_iff (Homeomorph.prodAssoc _ _ _)).mpr prod
  exact quotient

open SigmaProductCantorCube

/-- Quotient fans labelled by finite subsets of an arbitrary index set. -/
theorem finiteLabels {ι : Type} :
    FrechetUrysohnSpace (KnasterQuotient.Space (SigmaProduct ι)) := by
  have : CountablyTightSpace (SigmaProduct ι) := CompactHausdorff.sequential_countablyTight
  have : FrechetUrysohnSpace (SigmaProduct ι × KnasterKuratowskiFan) :=
    prod_of_support (w := fun z : SigmaProduct ι ↦ z.val) IsInducing.subtypeVal false
      (fun z ↦ {i | z.val i = true}) (fun z ↦ z.property.countable)
      (fun z i h ↦ Bool.eq_false_iff.mpr h)
  exact quotient

end TopologyByExample.MooreRationalFan
