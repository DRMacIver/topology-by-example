/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Realcompact punctures and countable families of maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PuncturedRealcompact

noncomputable section

variable {X : Type*} [TopologicalSpace X]

/-- If countably many continuous maps moving x approximate the identity
pointwise and the punctured space is realcompact, x is a Gδ point. -/
theorem point [T2Space X] {x : X} (hq : RealcompactSpace ({x}ᶜ : Set X))
    {ι : Type*} {B : Set ι} (hb : B.Countable) (L' : Filter ι) [L'.NeBot] (hl : B ∈ L')
    (R : ι → X → X) (ho : ∀ z ∈ B, ContinuousAt (R z) x)
    (hm : ∀ z ∈ B, R z x ≠ x) (ht : ∀ y, Tendsto (fun z => R z y) L' (𝓝 y)) :
    IsGδ ({x} : Set X) := by
  classical
  by_contra hn
  let Q := ({x}ᶜ : Set X)
  let p : Q → X := Subtype.val
  let L := comap p (𝓝 x)
  let F := countableGenerate L.sets
  have hx : Tendsto p F (𝓝 x) :=
    tendsto_iff_comap.mpr fun _ h => CountableGenerateSets.basic h
  have hF : F.NeBot := by
    refine ⟨fun h => hn ?_⟩
    have hem : ∅ ∈ F := by rw [h]; simp
    obtain ⟨S, hs, hsc, he⟩ := mem_countableGenerate_iff.mp hem
    let := hsc.to_subtype
    have hp (s : S) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ p ⁻¹' U ⊆ s.val := by
      obtain ⟨V, hv, hvs⟩ := mem_comap.mp (show s.val ∈ L from hs s.property)
      obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
      exact ⟨U, ho, hx, (preimage_mono hu).trans hvs⟩
    choose U ho hu hp' using hp
    have hd : ({x} : Set X) = ⋂ s : S, U s := by
      refine Subset.antisymm (singleton_subset_iff.mpr (mem_iInter.mpr hu)) ?_
      intro y hy
      by_contra h
      exact he (show (⟨y, h⟩ : Q) ∈ ⋂₀ S from mem_sInter.mpr
        fun s hs => hp' ⟨s, hs⟩ (mem_iInter.mp hy ⟨s, hs⟩))
    rw [hd]
    exact IsGδ.iInter_of_isOpen ho
  have constLim (u : Q → ℝ) (r : ℝ) (h : Tendsto u F (𝓝 r)) :
      ∀ᶠ y in F, u y = r := by
    obtain ⟨T, ho, hc, he⟩ := IsGδ.singleton r
    change u ⁻¹' {r} ∈ F
    rw [he, preimage_sInter]
    exact (countable_bInter_mem hc).mpr fun s hs =>
      h ((ho _ hs).mem_nhds (mem_sInter.mp (he ▸ mem_singleton r) s hs))
  have ev (f : C(Q, ℝ)) : ∃ r : ℝ, ∀ᶠ y in F, f y = r := by
    let g : X → ℝ := fun z => if h : z ∈ Q then f ⟨z, h⟩ else 0
    have hp (y : Q) : g (p y) = f y := dite_eq_left y.property
    have og : IsOpen Q := isClosed_singleton.isOpen_compl
    have hg (z : X) (hz : z ∈ Q) : ContinuousAt g z := by
      change ContinuousAt g (p ⟨z, hz⟩)
      apply og.isOpenEmbedding_subtypeVal.continuousAt_iff.mp
      change ContinuousAt (g ∘ p) _
      rw [show g ∘ p = ⇑f from funext hp]
      exact f.continuous.continuousAt
    have hgood : ∀ᶠ y in F, ∀ z ∈ B, g (R z (p y)) = g (R z x) := by
      refine (eventually_countable_ball hb).mpr fun z hz => ?_
      have hz' : R z x ∈ Q := hm z hz
      exact constLim _ _ ((hg _ hz').tendsto.comp ((ho z hz).tendsto.comp hx))
    have hlim (y : Q) : Tendsto (fun z => g (R z (p y))) L' (𝓝 (f y)) := by
      rw [← hp]
      exact (hg _ y.property).tendsto.comp (ht _)
    obtain ⟨a, ha⟩ := hgood.exists
    refine ⟨f a, hgood.mono ?_⟩
    intro y hy
    apply tendsto_nhds_unique_of_eventuallyEq (hlim y) (hlim a)
    exact (show ∀ᶠ z in L', z ∈ B from hl).mono fun z hz => (hy z hz).trans (ha z hz).symm
  choose l hl using ev
  have lim : Tendsto (realEvaluation (X := Q)) F (𝓝 l) :=
    tendsto_pi_nhds.mpr fun f => tendsto_const_nhds.congr' ((hl f).mono fun _ h => Eq.symm h)
  have hQ : RealcompactSpace Q := hq
  have he := hQ.isClosedEmbedding_realEvaluation
  obtain ⟨y, rfl⟩ := he.isClosed_range.mem_of_tendsto lim
    (Eventually.of_forall fun y => mem_range_self y)
  have hy : Tendsto (@id Q) F (𝓝 y) := he.tendsto_nhds_iff.mpr lim
  exact y.property (tendsto_nhds_unique ((continuous_subtypeVal.tendsto y).comp hy) hx)

/-- In a group, translate the accumulation of a countable set to give a
family of maps moving every point and tending pointwise to the identity. -/
theorem gdelta [AdmitsTopologicalGroupStructure X] [HereditarilyRealcompactSpace X]
    (h : ¬ CountableSetsClosed X) : ∀ x : X, IsGδ ({x} : Set X) := by
  have : RealcompactSpace X := realcompact_of_hereditary
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  have ex : ∃ B : Set X, B.Countable ∧ ¬ IsClosed B := by
    by_contra! hh
    exact h ⟨hh⟩
  obtain ⟨B, hb, hn⟩ := ex
  obtain ⟨v, hv, hnv⟩ := not_subset.mp (mt isClosed_of_closure_subset hn)
  have : (𝓝[B] v).NeBot := mem_closure_iff_nhdsWithin_neBot.mp hv
  intro x
  refine point (HereditarilyRealcompactSpace.out _) hb (𝓝[B] v) self_mem_nhdsWithin
    (fun z y => z / v * y) (fun z _ => (continuous_const_mul _).continuousAt) ?_ ?_
  · intro z hz he
    exact hnv (div_eq_one.mp (mul_right_cancel (he.trans (one_mul x).symm)) ▸ hz)
  · intro y
    have he : v / v * y = y := by simp only [div_self', one_mul]
    exact (((continuous_id.div' continuous_const).mul continuous_const).tendsto' v y he).mono_left
      nhdsWithin_le_nhds

end

end TopologyByExample.PuncturedRealcompact
