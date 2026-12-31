/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialMasks.Graph
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.Theorems.SigmaPowers

/-!
# Normality of countably compact graph groups

If the ambient closures of two closed sets meet above a point of the
compact metrizable base, the closures of the two sections over that point
already meet. The sections lie in a translate of the Σ-product, where
disjoint closed sets have disjoint closures in the full product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SequentialMasks

open RowForms Masks

private abbrev S := ↥(sigmaProduct OmegaOne (Multiplicative F))

variable {χ : Family}

private def baseValue (χ : Family) (x : K) : Y := fun i ↦ χ i x

private def sigmaVal (u : S) : Y := u.val

private def pad (χ : Family) (x : K) (u : S) : group χ :=
  ⟨(x, baseValue χ x + sigmaVal u), by
    have hu : {i | sigmaVal u i ≠ 0}.Countable := u.property
    apply hu.mono
    intro i hi he
    exact hi (by simp [he, baseValue])⟩

private theorem continuous_pad (χ : Family) (x : K) : Continuous (pad χ x) := by
  have hu : Continuous sigmaVal := continuous_subtypeVal
  exact (continuous_const.prodMk (continuous_const.add hu)).subtype_mk _

private theorem section_closure [CountablyCompactSpace (group χ)] {A : Set (group χ)}
    (ha : IsClosed A) {p : P} (hp : p ∈ closure (Subtype.val '' A)) :
    p.2 - baseValue χ p.1 ∈ closure (sigmaVal '' (pad χ p.1 ⁻¹' A)) := by
  apply mem_closure_iff.mpr
  intro U ho hu
  obtain ⟨V, hv, hc, hs⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hu)
  let shift (z : P) := z.2 - baseValue χ p.1
  have ht : Continuous shift := continuous_snd.sub continuous_const
  let C : Set (group χ) := A ∩ (shift ∘ Subtype.val) ⁻¹' V
  have hC : IsClosed C := ha.inter (hc.preimage (ht.comp continuous_subtypeVal))
  let f (z : group χ) := z.val.1
  have hf : Continuous f := continuous_fst.comp continuous_subtypeVal
  have hm : p.1 ∈ f '' C := by
    rw [← (hC.isCountablyCompact.image hf).isCompact.isClosed.closure_eq]
    apply mem_closure_iff_nhds.mpr
    intro W hw
    have he : Prod.fst ⁻¹' W ∩ shift ⁻¹' V ∈ 𝓝 p :=
      inter_mem ((continuous_fst.tendsto _) hw) ((ht.tendsto _) hv)
    obtain ⟨_, ⟨h₁,h₂⟩, z, hz, rfl⟩ := mem_closure_iff_nhds.mp hp _ he
    exact ⟨_, h₁, z, ⟨hz,h₂⟩, rfl⟩
  obtain ⟨z, ⟨hz,hzv⟩, he⟩ := hm
  have hu' : {i | shift z.val i ≠ 0}.Countable := by
    have h : {i | z.val.2 i ≠ χ i z.val.1}.Countable := z.property
    have he' : z.val.1 = p.1 := he
    rw [he'] at h
    simpa only [shift, Pi.sub_apply, baseValue, sub_ne_zero] using h
  let u : S := ⟨shift z.val, hu'⟩
  have hpad : pad χ p.1 u = z := by
    apply Subtype.ext
    apply Prod.ext
    · exact he.symm
    · change baseValue χ p.1 + (z.val.2 - baseValue χ p.1) = z.val.2
      exact add_sub_cancel _ _
  exact ⟨_, hs hzv, u, show pad χ p.1 u ∈ A by rwa [hpad], rfl⟩

theorem normal_graph (χ : Family) [CountablyCompactSpace (group χ)] : NormalSpace (group χ) := by
  refine ⟨fun A B ha hb hab ↦ ?_⟩
  have hd : Disjoint (closure (Subtype.val '' A)) (closure (Subtype.val '' B)) := by
    rw [disjoint_left]
    intro p hp hq
    have : TopologicalSpace.MetrizableSpace (Multiplicative F) :=
      (inferInstance : TopologicalSpace.MetrizableSpace F)
    have h := SigmaPowers.disjoint_closure (ha.preimage (continuous_pad χ p.1))
      (hb.preimage (continuous_pad χ p.1)) (hab.preimage _)
    exact disjoint_left.mp h (section_closure ha hp) (section_closure hb hq)
  exact ((normal_separation isClosed_closure isClosed_closure hd).preimage
    continuous_subtypeVal).mono (fun _ h ↦ subset_closure (mem_image_of_mem _ h))
      (fun _ h ↦ subset_closure (mem_image_of_mem _ h))

/-- A countably compact normal sequential group need not be Fréchet under CH. -/
theorem op1501_not_of_ch (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ ArhangelskiiTkachenkoGroups1.At476NormalCountablyCompactSequentialGroupFrechet := by
  obtain ⟨χ, hχ⟩ := exists_good hCH
  have := compact_graph hχ
  intro h
  exact not_frechet hχ (h (Multiplicative (group χ)) inferInstance
    (inferInstance : T2Space (group χ)) (normal_graph χ) (compact_graph hχ) (sequential hχ))

/-- The same example also answers the version without normality under CH. -/
theorem op0858_not_of_ch (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ ArhangelskiiTkachenkoGroups1.At476CountablyCompactSequentialGroupFrechet :=
  fun h ↦ op1501_not_of_ch hCH fun G _ _ ht h2 _ ↦ h G ht h2

/-- Under CH there is a Hausdorff group of sequential order two. -/
theorem op0483_of_ch (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    TopologicalGroups.ShibakovZfcGroupSequentialOrderTwo := by
  obtain ⟨χ, hχ⟩ := exists_good hCH
  exact ⟨Multiplicative (group χ), inferInstance, inferInstance, inferInstance,
    (inferInstance : T2Space (group χ)), sequential hχ, order_two hχ, not_frechet hχ⟩

end TopologyByExample.OpenProblems.Resolved.SequentialMasks
