/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.SizeThreeGapResolutions

/-!
# Uncountably many copies of a hereditarily paracompact space

Hereditary paracompactness and sequential discreteness pass to a disjoint
union of copies. A countable dispersion set of an uncountable union misses
an entire summand, which must therefore be totally disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined

variable {I X : Type} [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace X]

private theorem copies_paracompact [HereditarilyParacompactSpace X] :
    HereditarilyParacompactSpace (I × X) := by
  refine ⟨fun S ↦ ⟨fun ι U ho hc ↦ ?_⟩⟩
  let F (i : I) : Set S := {z | z.val.1 = i}
  have hopen (i : I) : IsOpen (F i) :=
    (isOpen_discrete ({i} : Set I)).preimage (continuous_fst.comp continuous_subtypeVal)
  have hpar (i : I) : ParacompactSpace (F i) := by
    let f : F i → X := fun z ↦ z.val.val.2
    have hf : IsEmbedding f := by
      refine IsEmbedding.of_comp (continuous_snd.comp
        (continuous_subtypeVal.comp continuous_subtypeVal))
        (show Continuous (fun x : X ↦ (i, x)) from continuous_const.prodMk continuous_id) ?_
      have he : (fun x : X ↦ (i, x)) ∘ f = Subtype.val ∘ Subtype.val := by
        funext z
        exact Prod.ext (Eq.symm z.prop) rfl
      rw [he]
      exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
    exact hf.toHomeomorph.paracompactSpace_iff.mpr (HereditarilyParacompactSpace.out _)
  choose V hv hcov hlf hsub using fun i : I ↦
    precise_refinement (fun j ↦ (Subtype.val : F i → S) ⁻¹' U j)
      (fun j ↦ (ho j).preimage continuous_subtypeVal)
      (by rw [← preimage_iUnion, hc, preimage_univ])
  let W (j : ι) := ⋃ i, Subtype.val '' V i j
  refine ⟨ι, W, fun j ↦ isOpen_iUnion fun i ↦
    (hopen i).isOpenEmbedding_subtypeVal.isOpenMap _ (hv i j), ?_, ?_, ?_⟩
  · apply iUnion_eq_univ_iff.mpr
    intro z
    obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp (hcov z.val.1) ⟨z, rfl⟩
    exact ⟨j, mem_iUnion.mpr ⟨_, _, hj, rfl⟩⟩
  · intro z
    let i := z.val.1
    obtain ⟨A, ha, hfin⟩ := hlf i ⟨z, rfl⟩
    refine ⟨Subtype.val '' A, (hopen i).isOpenEmbedding_subtypeVal.isOpenMap.image_mem_nhds ha,
      hfin.subset ?_⟩
    rintro j ⟨_, hw, a, ha', rfl⟩
    obtain ⟨k, b, hb, he⟩ := mem_iUnion.mp hw
    have hki : k = i := (Eq.symm b.prop).trans ((congrArg (fun s : S ↦ s.val.1) he).trans a.prop)
    subst k
    exact ⟨a, (show b = a from Subtype.ext he) ▸ hb, ha'⟩
  · intro j
    refine ⟨j, ?_⟩
    intro z hz
    obtain ⟨i, a, ha, rfl⟩ := mem_iUnion.mp hz
    exact hsub i j ha

private theorem copies_sequentiallyDiscrete [SequentiallyDiscreteSpace X] :
    SequentiallyDiscreteSpace (I × X) := by
  refine ⟨fun u p ht ↦ ?_⟩
  have h₁ : ∀ᶠ n in atTop, (u n).1 = p.1 :=
    ((continuous_fst.tendsto p).comp ht).eventually
      ((isOpen_discrete ({p.1} : Set I)).eventually_mem (mem_singleton _))
  have h₂ := SequentiallyDiscreteSpace.eventually_eq_of_tendsto (Prod.snd ∘ u) p.2
    ((continuous_snd.tendsto p).comp ht)
  exact (h₁.and h₂).mono fun _ h ↦ Prod.ext h.1 h.2

/-- For sequentially discrete hereditarily paracompact spaces, a failure
of total disconnectedness yields a failure of countable dispersion. -/
public theorem op10638_iff_op10095 : Curated100Frontier10638 ↔ Curated100Frontier10095 := by
  constructor
  · rintro ⟨X, t, hp, hs, hn⟩
    exact ⟨X, t, hp, hs, fun _ ↦ hn inferInstance⟩
  · rintro ⟨X, t, hp, hs, hn⟩
    let : TopologicalSpace ℝ := ⊥
    have : DiscreteTopology ℝ := ⟨rfl⟩
    exact ⟨ℝ × X, inferInstance, copies_paracompact, copies_sequentiallyDiscrete,
      SizeThreeGapResolutions.not_hasCountableDispersionSet_prod_left (not_countable (α := ℝ)) hn⟩

end TopologyByExample.OpenProblems.Resolved
