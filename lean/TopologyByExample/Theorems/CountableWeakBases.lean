/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaNetworkLimits
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.WeakBases
import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Tactic.TypeStar

/-!
# Countable weak bases on local patches

In a countable weakly first countable space the saturations of the basic
sets form a k-network. On a locally countable space we can use this on
open neighbourhoods and lift local convergence properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X]

/-- The saturations of the weak base sets form a countable k-network. -/
theorem countableKNetwork [Countable X] [h : Weak X] : CountableKNetwork X := by
  obtain ⟨B, hr, ha, ho⟩ := h.out
  let N (i : X × ℕ) := saturation (B i.1 i.2)
  refine ⟨range N, countable_range _, fun K hk U hu hsub ↦ ?_⟩
  rcases K.eq_empty_or_nonempty with rfl | ⟨p, hp⟩
  · exact ⟨∅, empty_subset _, finite_empty, empty_subset _, by simp⟩
  choose k hk' using fun x : U ↦ (ho U).mp hu x.val x.property
  let W (x : U) := saturation (B x.val (k x))
  have hwu (x : U) : W x ⊆ U := sInter_subset_of_mem ⟨hu, hk' x⟩
  have : Nonempty U := ⟨⟨p, hsub hp⟩⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat U
  let V (n : ℕ) := W '' (f '' Iic n)
  by_cases hcov : ∃ n, K ⊆ ⋃₀ V n
  · obtain ⟨n, hn⟩ := hcov
    refine ⟨V n, ?_, ((finite_Iic n).image f).image W, hn, sUnion_subset ?_⟩
    · rintro _ ⟨x, _, rfl⟩
      exact ⟨(x.val, k x), rfl⟩
    rintro _ ⟨x, _, rfl⟩
    exact hwu x
  push Not at hcov
  choose y hy hn using fun n ↦ not_subset.mp (hcov n)
  have avoid (x : U) : ∃ i, ∀ j ≥ i, ∀ z ∈ B x.val (k x), z ∉ closure ({y j} : Set X) := by
    obtain ⟨i, hi⟩ := hf x
    refine ⟨i, fun j hij z hz he ↦ hn j (mem_sUnion.mpr ⟨W x,
      mem_image_of_mem W ⟨i, hij, hi⟩, mem_saturation_iff.mpr ⟨z, hz, he⟩⟩)⟩
  let G (n : ℕ) := {x ∈ U | ∀ j ≥ n, x ∉ closure ({y j} : Set X)}
  have hg (n) : IsOpen (G n) := by
    apply (ho _).mpr
    rintro x ⟨hx, he⟩
    let a : U := ⟨x, hx⟩
    obtain ⟨i, hi⟩ := avoid a
    let C := ⋃ j ∈ Ico n i, closure ({y j} : Set X)
    have hc : IsClosed C := (finite_Ico n i).isClosed_biUnion fun _ _ ↦ isClosed_closure
    have hxc : x ∈ Cᶜ := by
      intro h
      obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp h
      exact he j hj.1 hx
    obtain ⟨m, hm⟩ := (ho _).mp hc.isOpen_compl _ hxc
    refine ⟨max m (k a), fun z hz ↦ ⟨hk' a (ha x (le_max_right _ _) hz), fun j hj ↦ ?_⟩⟩
    rcases lt_or_ge j i with hji | hji
    · exact fun h ↦ hm (ha x (le_max_left _ _) hz) (mem_iUnion₂.mpr ⟨j, ⟨hj, hji⟩, h⟩)
    exact hi j hji z (ha x (le_max_right _ _) hz)
  have hcover : K ⊆ ⋃ i, G i := by
    intro x hx
    let a : U := ⟨x, hsub hx⟩
    obtain ⟨i, hi⟩ := avoid a
    exact mem_iUnion.mpr ⟨i, a.property, fun j hj ↦ hi _ hj x (hr _ _)⟩
  have hm : Monotone G := fun _ _ h _ hx ↦ ⟨hx.1, fun _ hj ↦ hx.2 _ (h.trans hj)⟩
  obtain ⟨i, hi⟩ := hk.elim_directed_cover G hg hcover hm.directed_le
  exact ((hi (hy i)).2 i le_rfl (subset_closure rfl)).elim

private theorem local_alphaOne
    (h : ∀ x : X, ∃ U ∈ 𝓝 x, Alpha.Space .one U) : Alpha.Space .one X := by
  constructor
  intro x S hs _
  obtain ⟨U, hu, ha⟩ := h x
  let p : U := ⟨x, mem_of_mem_nhds hu⟩
  let f := (Subtype.val : U → X)
  let T (n : ℕ) := f ⁻¹' S n
  have hi : Function.Injective f := Subtype.val_injective
  have ht (n) : (T n).Countable ∧ (T n).Infinite ∧ Alpha.Converges p (T n) := by
    refine ⟨(hs n).1.preimage hi, Set.Infinite.of_image f ?_, fun V hv ↦ ?_⟩
    · refine ((hs n).2.1.sdiff ((hs n).2.2 _ hu)).mono fun y hy ↦ ?_
      have hyU : y ∈ U := by by_contra hn; exact hy.2 ⟨hy.1, hn⟩
      exact ⟨⟨y, hyU⟩, hy.1, rfl⟩
    rw [nhds_subtype] at hv
    obtain ⟨W, hw, hsub⟩ := mem_comap.mp hv
    exact (((hs n).2.2 _ hw).preimage hi.injOn).subset fun _ hy ↦
      ⟨hy.1, fun h ↦ hy.2 (hsub h)⟩
  obtain ⟨A, hA, hc, hin, hconv, hcap⟩ := ha.out p T ht (by simp)
  refine ⟨f '' A, image_subset_iff.mpr ?_, hc.image _, hin.image hi.injOn, ?_, ?_⟩
  · rw [preimage_iUnion]
    exact hA
  · intro V hv
    refine ((hconv _ (continuous_subtypeVal.continuousAt.preimage_mem_nhds hv)).image f).subset ?_
    rintro _ ⟨⟨z, hz, rfl⟩, h⟩
    exact ⟨z, ⟨hz, h⟩, rfl⟩
  intro n
  refine (((hs n).2.2 _ hu).union ((hcap n).image f)).subset ?_
  rintro y ⟨hy, hyA⟩
  by_cases hyU : y ∈ U
  · exact .inr ⟨⟨y, hyU⟩, ⟨hy, fun h ↦ hyA (mem_image_of_mem f h)⟩, rfl⟩
  exact .inl ⟨hy, hyU⟩

private theorem local_firstCountable
    (h : ∀ x : X, ∃ U ∈ 𝓝 x, FirstCountableTopology U) : FirstCountableTopology X where
  nhds_generated_countable x := by
    obtain ⟨U, hu, hU⟩ := h x
    rw [← nhdsWithin_eq_nhds.mpr hu, nhdsWithin_eq_map_subtypeVal (mem_of_mem_nhds hu)]
    infer_instance

variable [Weak X] [LocallyCountableSpace X] [Alpha.Space .four X]

private theorem countable_patch (x : X) :
    ∃ U ∈ 𝓝 x, Alpha.Space .four U ∧ SigmaLocallyFiniteKNetwork U := by
  obtain ⟨H, hx, hc⟩ := LocallyCountableSpace.out x
  have : Countable (interior H) := (hc.mono interior_subset).to_subtype
  have : Weak (interior H) :=
    weak_of_openEmbedding isOpen_interior.isOpenEmbedding_subtypeVal inferInstance
  have := countableKNetwork (X := interior H)
  exact ⟨interior H, interior_mem_nhds.mpr hx, Alpha.of_embedding IsEmbedding.subtypeVal,
    SigmaLocallyFiniteKNetwork.of_countable⟩

/-- In a locally countable weakly first countable space, α₄ gives α₁. -/
theorem alphaOne_of_locallyCountable : Alpha.Space .one X := by
  apply local_alphaOne
  intro x
  obtain ⟨U, hu, hU, hw⟩ := countable_patch x
  exact ⟨U, hu, SigmaLocallyFiniteKNetwork.alphaOne⟩

/-- Under the Fréchet–Urysohn and α₄ conditions, weak first countability
on locally countable spaces gives first countability. -/
theorem firstCountable_of_locallyCountable [FrechetUrysohnSpace X] :
    FirstCountableTopology X := by
  apply local_firstCountable
  intro x
  obtain ⟨U, hu, hU, hw⟩ := countable_patch x
  exact ⟨U, hu, SigmaLocallyFiniteKNetwork.firstCountable⟩

end TopologyByExample.RadialMore.Weak
