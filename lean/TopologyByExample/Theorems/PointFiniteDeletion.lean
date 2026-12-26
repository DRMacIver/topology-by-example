/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
import Mathlib.Topology.Baire.Lemmas

/-!
# A point-finite obstruction for refinements by countable deletions

Suppose countable sets are closed in a Baire space without isolated points,
and open neighbourhoods can be obtained locally from a coarser separable
T₁ topology by deleting countably many points. Choose a countable set dense
for the coarser topology. Give each of its points an open neighbourhood.
The union of the neighbourhoods remains dense after any finite omission.
Baire's theorem thus puts some point in infinitely many of them. Since the
chosen countable set is closed and discrete, this rules out metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem point_finite_expansion [CountableSetsClosed X] [h : MetacompactSpace X]
    {D : Set X} (hd : D.Countable) :
    ∃ V : D → Set X, (∀ d, IsOpen (V d)) ∧ (∀ d, d.val ∈ V d) ∧
      ∀ x, {d | x ∈ V d}.Finite := by
  let U (x : X) := (D \ {x})ᶜ
  have ho : ∀ V ∈ range U, IsOpen V := by
    rintro _ ⟨x, rfl⟩
    exact (CountableSetsClosed.out _ (hd.mono sdiff_subset)).isOpen_compl
  have hc : ⋃₀ range U = univ := eq_univ_of_forall fun x ↦
    mem_sUnion.mpr ⟨_, mem_range_self x, fun hx ↦ hx.2 rfl⟩
  obtain ⟨R, hr, he, hp, hs⟩ := h.pointFinite_refinement (range U) ho hc
  have pick (d : D) : ∃ V : R, d.val ∈ V.val := by
    obtain ⟨v, hv, hm⟩ := mem_sUnion.mp (show d.val ∈ ⋃₀ R by rw [he]; trivial)
    exact ⟨⟨v, hv⟩, hm⟩
  choose g hg using pick
  have hi : Function.Injective g := by
    intro a b hab
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hs _ (g a).prop
    have ha : a.val = x := not_not.mp fun hn ↦ hx (hg a) ⟨a.prop, hn⟩
    rw [hab] at hx
    have hb : b.val = x := not_not.mp fun hn ↦ hx (hg b) ⟨b.prop, hn⟩
    exact Subtype.ext (ha.trans hb.symm)
  exact ⟨fun d ↦ (g d).val, fun d ↦ hr _ (g d).prop, hg, fun x ↦ (hp x).preimage hi.injOn⟩

private theorem open_uncountable [CountableSetsClosed X] (hn : ¬HasIsolatedPoint X)
    {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ U) : ¬U.Countable := by
  intro hc
  have h : IsClosed (U \ {x}) := CountableSetsClosed.out _ (hc.mono sdiff_subset)
  apply hn
  refine ⟨x, ?_⟩
  have he : U \ (U \ {x}) = {x} := by
    ext y
    by_cases hy : y = x <;> simp [hy, hx]
  exact he ▸ ho.sdiff h

/-- Countable deletions from a coarser separable topology obstruct a
point-finite refinement when the resulting space is crowded and Baire. -/
public theorem not_metacompact_of_countable_deletions [CountableSetsClosed X]
    [BaireSpace X] [Nonempty X] [SeparableSpace Y] [T1Space Y] (hn : ¬HasIsolatedPoint X)
    {f : X → Y} (hf : Continuous f) (hi : Function.Injective f) (hs : Function.Surjective f)
    (ho : ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V : Set Y,
      IsOpen V ∧ f x ∈ V ∧ (f ⁻¹' V \ U).Countable) : ¬MetacompactSpace X := by
  intro _
  obtain ⟨A, ha, hd⟩ := exists_countable_dense Y
  let D := f ⁻¹' A
  have hD : D.Countable := ha.preimage hi
  have hfd : Dense (f '' D) := by rwa [show f '' D = A from image_preimage_eq A hs]
  obtain ⟨V, hv, hm, hp⟩ := point_finite_expansion hD
  let W (F : Finset D) := ⋃ d ∉ F, V d
  have hw (F : Finset D) : IsOpen (W F) :=
    isOpen_iUnion fun d ↦ isOpen_iUnion fun _ ↦ hv d
  have hwd (F : Finset D) : Dense (W F) := by
    refine dense_iff_inter_open.mpr fun U hu hU ↦ ?_
    obtain ⟨x, hx⟩ := hU
    obtain ⟨O, hO, hfx, hc⟩ := ho U hu x hx
    let T := (f ∘ Subtype.val) '' (F : Set D)
    have ht : T.Finite := F.finite_toSet.image _
    have hnsub : ¬O ⊆ T := fun h ↦ open_uncountable hn (hO.preimage hf)
      (show x ∈ f ⁻¹' O from hfx) ((ht.countable.mono h).preimage hi)
    obtain ⟨_, ⟨hy, hy'⟩, d, hD', rfl⟩ := hfd.inter_open_nonempty _
      (hO.sdiff ht.isClosed) (not_subset.mp hnsub)
    let z : D := ⟨d, hD'⟩
    have hz : z ∉ F := fun h ↦ hy' ⟨z, h, rfl⟩
    have hlarge := open_uncountable hn ((hv z).inter (hO.preimage hf)) ⟨hm z, hy⟩
    by_contra he
    apply hlarge
    apply hc.mono
    intro y h
    refine ⟨h.2, fun hyU ↦ ?_⟩
    exact he ⟨y, hyU, mem_iUnion₂.mpr ⟨z, hz, h.1⟩⟩
  have := hD.to_subtype
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen hw hwd).nonempty
  obtain ⟨d, hd, hx⟩ := mem_iUnion₂.mp (mem_iInter.mp hx (hp x).toFinset)
  exact hd ((hp x).mem_toFinset.mpr hx)

end TopologyByExample
