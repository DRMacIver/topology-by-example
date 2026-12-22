/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle021
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# A compact parameter space with a concentrated set of labels

The base compactifies the ultrafilters on a discrete continuum with countable
support. Every neighbourhood of infinity misses only countably many principal
ultrafilters, while no infinite closed set is as small as the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open Cardinal hiding univ
open scoped OnePoint

namespace TopologyByExample.CylinderHeights

/-- Ultrafilters with a countable support. -/
abbrev Supported := {p : Ultrafilter ℝ // ∃ D ∈ p, D.Countable}

instance : LocallyCompactSpace Supported := by
  refine IsOpen.locallyCompactSpace (s := {p : Ultrafilter ℝ | ∃ D ∈ p, D.Countable}) ?_
  apply isOpen_iff_forall_mem_open.mpr
  rintro p ⟨D, hd, hc⟩
  exact ⟨_, fun _ h ↦ ⟨D, h, hc⟩, ultrafilter_isOpen_basic D, hd⟩

/-- The horizontal compactification. -/
abbrev Labels := OnePoint Supported

/-- Principal points of the horizontal compactification. -/
def label (x : ℝ) : Labels :=
  ↑(⟨pure x, {x}, by simp, countable_singleton _⟩ : Supported)

/-- Labels of the cylinders kept intact. -/
def active : Set Labels := insert ∞ (range label)

theorem active_uncountable : ¬active.Countable := by
  have hi : Function.Injective label := fun x y h ↦
    Ultrafilter.pure_injective (congrArg Subtype.val (OnePoint.coe_injective h))
  intro h
  have hc := (h.mono (subset_insert ∞ (range label))).preimage hi
  rw [preimage_range] at hc
  exact not_countable_univ hc

theorem active_small : #active ≤ 𝔠 := by
  let f (i : Option ℝ) : Labels := i.elim ∞ label
  have h : active ⊆ range f := by
    rintro _ (rfl | ⟨x, rfl⟩)
    · exact ⟨none, rfl⟩
    exact ⟨some x, rfl⟩
  exact ((mk_le_mk_of_subset h).trans mk_range_le).trans_eq (by
    rw [mk_option, mk_real, add_one_eq aleph0_le_continuum])

/-- A neighbourhood of infinity omits just countably many active labels. -/
theorem concentrated {U : Set Labels} (hu : IsOpen U) (hp : ∞ ∈ U) :
    (active \ U).Countable := by
  have hk := ((OnePoint.isOpen_iff_of_mem hp).mp hu).2
  choose D hd hc using fun x : Supported ↦ x.property
  let O (x : Supported) := {y : Supported | D x ∈ y.val}
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover O
    (fun x ↦ (ultrafilter_isOpen_basic _).preimage continuous_subtypeVal)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hd x⟩)
  have hD := F.finite_toSet.countable.biUnion (t := fun x _ ↦ D x) fun x _ ↦ hc x
  refine (hD.image label).mono ?_
  rintro _ ⟨rfl | ⟨t, rfl⟩, h⟩
  · exact (h hp).elim
  let y : Supported := ⟨pure t, {t}, by simp, countable_singleton _⟩
  obtain ⟨x, hx, hm⟩ := mem_iUnion₂.mp (hf (a := y) h)
  exact ⟨t, mem_iUnion₂.mpr ⟨x, hx, hm⟩, rfl⟩

private theorem big_beta {E : Set (Ultrafilter ℕ)} (hc : IsClosed E) (hi : E.Infinite) :
    2 ^ 𝔠 ≤ #E := by
  obtain ⟨f, hf⟩ := StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed hi hc
  have h := mk_le_of_injective hf.injective
  rwa [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0] at h

private theorem patch {D : Set ℝ} (hd : D.Countable) :
    IsCompact {x : Supported | D ∈ x.val} := by
  rw [IsEmbedding.subtypeVal.isCompact_iff]
  have h : (Subtype.val : Supported → _) '' {x : Supported | D ∈ x.val} =
      {p : Ultrafilter ℝ | D ∈ p} := by
    ext p
    exact ⟨by rintro ⟨q, hq, rfl⟩; exact hq, fun h ↦ ⟨⟨p, D, h, hd⟩, h, rfl⟩⟩
  rw [h]
  exact (ultrafilter_isClosed_basic D).isCompact

private theorem patch_large {D : Set ℝ} (hd : D.Countable)
    {E : Set Supported} (he : IsCompact E) (hi : E.Infinite) (hs : ∀ x ∈ E, D ∈ x.val) :
    2 ^ 𝔠 ≤ #E := by
  obtain ⟨f, hf⟩ := countable_iff_exists_injOn.mp hd
  let g (x : Supported) := x.val.map f
  have hg : Continuous g := by
    apply ultrafilterBasis_is_basis.continuous_iff.mpr
    rintro _ ⟨A, rfl⟩
    exact (ultrafilter_isOpen_basic (f ⁻¹' A)).preimage continuous_subtypeVal
  have inj : InjOn g E := by
    intro p hp q hq eq
    symm
    apply Subtype.ext
    apply Ultrafilter.eq_of_le
    intro A ha
    have h : f '' (A ∩ D) ∈ g p :=
      Ultrafilter.mem_map.mpr (Filter.mem_of_superset (Filter.inter_mem ha (hs p hp))
        (subset_preimage_image _ _))
    rw [eq] at h
    refine Filter.mem_of_superset (Filter.inter_mem (Ultrafilter.mem_map.mp h) (hs q hq)) ?_
    rintro z ⟨⟨y, hy, he⟩, hz⟩
    exact hf hy.2 hz he ▸ hy.1
  exact (big_beta (he.image hg).isClosed (hi.image inj)).trans mk_image_le

/-- Infinite closed sets in the compactification are too large to consist
of active labels. -/
theorem labels_large {E : Set Labels} (he : IsClosed E) (hi : E.Infinite) :
    2 ^ 𝔠 ≤ #E := by
  let C : Set Supported := (↑) ⁻¹' E
  have hC : C.Infinite := by
    intro h
    refine hi (((h.image ((↑) : Supported → Labels)).insert ∞).subset ?_)
    rintro (_ | x) hx
    · exact Or.inl rfl
    exact Or.inr ⟨x, hx, rfl⟩
  obtain ⟨T, ht, htc, hti⟩ := hC.exists_subset_countable_infinite
  choose D hd hc using fun x : Supported ↦ x.property
  let A := ⋃ x ∈ T, D x
  have ha : A.Countable := htc.biUnion fun x _ ↦ hc x
  let P := {x : Supported | A ∈ x.val} ∩ C
  have hp : IsCompact P := (patch ha).inter_right
    (he.preimage OnePoint.continuous_coe)
  have hi' : P.Infinite := hti.mono fun x hx ↦
    ⟨Filter.mem_of_superset (hd x) (subset_biUnion_of_mem hx), ht hx⟩
  have h := patch_large ha hp hi' fun x hx ↦ hx.1
  exact h.trans (mk_le_of_injective (f := fun x : P ↦ (⟨↑x.val, x.property.2⟩ : E))
    fun _ _ e ↦ Subtype.ext (OnePoint.coe_injective (congrArg Subtype.val e)))

/-- The base of the lower strip. -/
abbrev Base := Labels × Ultrafilter ℕ

/-- A compact projection must have finitely many points outside the intact cylinders. -/
def Bad (E : Set Base) : Prop := {z ∈ E | z.1 ∉ active}.Infinite

theorem large_bad {E : Set Base} (he : IsClosed E) (hb : Bad E) :
    2 ^ 𝔠 ≤ #{z ∈ E | z.1 ∉ active} := by
  by_cases h : (Prod.fst '' E).Finite
  · by_contra hlt
    apply hb
    have hf (x) (hx : x ∈ Prod.fst '' E \ active) :
        ((Prod.mk x : Ultrafilter ℕ → Base) ⁻¹' E).Finite := by
      by_contra hn
      have ht := big_beta (he.preimage (continuous_const.prodMk continuous_id)) hn
      exact hlt (ht.trans (mk_le_of_injective
        (f := fun y : (Prod.mk x : Ultrafilter ℕ → Base) ⁻¹' E ↦
          (⟨(x, y.val), y.property, hx.2⟩ : {z ∈ E | z.1 ∉ active}))
        fun _ _ eq ↦ Subtype.ext (congrArg (Prod.snd ∘ Subtype.val) eq)))
    refine (h.sdiff.biUnion (t := fun x ↦ Prod.mk x '' (Prod.mk x ⁻¹' E)) fun x hx ↦
      (hf x hx).image _).subset ?_
    rintro ⟨x, y⟩ hy
    exact mem_iUnion₂.mpr ⟨x, ⟨mem_image_of_mem _ hy.1, hy.2⟩, y, hy.1, rfl⟩
  have ht := labels_large (he.isCompact.image continuous_fst).isClosed h
  have hlt := active_small.trans_lt ((cantor 𝔠).trans_le ht)
  rw [← mk_sdiff_eq_left h hlt] at ht
  refine ht.trans ((mk_le_mk_of_subset (t := Prod.fst '' {z ∈ E | z.1 ∉ active}) ?_).trans
    mk_image_le)
  rintro _ ⟨⟨z, hz, rfl⟩, hx⟩
  exact ⟨z, ⟨hz, hx⟩, rfl⟩

private abbrev Code := Option (ℕ → ℝ)

private def network : Code → Set Labels
  | none => {∞}
  | some f => (↑) '' {x : Supported | range f ∈ x.val}

private theorem network_refines {U : Set Labels} (hu : IsOpen U) {x} (hx : x ∈ U) :
    ∃ i, x ∈ network i ∧ network i ⊆ U := by
  cases x with
  | none => exact ⟨none, rfl, singleton_subset_iff.mpr hx⟩
  | some x =>
    obtain ⟨_, ⟨_, ⟨D, rfl⟩, rfl⟩, hm, hs⟩ :=
      (ultrafilterBasis_is_basis.induced (Subtype.val : Supported → _)).exists_subset_of_mem_open
        (show x ∈ ((↑) : Supported → Labels) ⁻¹' U from hx) (hu.preimage OnePoint.continuous_coe)
    obtain ⟨C, hc, hf⟩ := x.property
    have ht : C ∩ D ∈ x.val := Filter.inter_mem hc hm
    obtain ⟨f, he⟩ := (hf.mono (inter_subset_left (t := D))).exists_eq_range
      (Filter.nonempty_of_mem ht)
    refine ⟨some f, ⟨x, by change range f ∈ x.val; rwa [← he], rfl⟩, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact hs (a := y) (Filter.mem_of_superset hy (he ▸ inter_subset_right))

theorem closeds_bound : #(Closeds Base) ≤ 2 ^ 𝔠 := by
  let I := Code × Set ℕ
  let P (i : I) := network i.1 ×ˢ {p : Ultrafilter ℕ | i.2 ∈ p}
  let f (C : Closeds Base) := {i | P i ⊆ C.carrierᶜ}
  have sub (C D) (he : f C = f D) : C.carrierᶜ ⊆ D.carrierᶜ := by
    rintro ⟨x, y⟩ h
    obtain ⟨U, V, hu, hv, hx, hy, hs⟩ := isOpen_prod_iff.mp C.isClosed.isOpen_compl x y h
    obtain ⟨i, hi, hix⟩ := network_refines hu hx
    obtain ⟨_, ⟨A, rfl⟩, ha, hay⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hy hv
    have h' : (i, A) ∈ f C := fun _ hz ↦ hs ⟨hix hz.1, hay hz.2⟩
    rw [he] at h'
    exact h' ⟨hi, ha⟩
  have hi : Function.Injective f := fun C D h ↦
    Closeds.ext (compl_injective (Subset.antisymm (sub C D h) (sub D C h.symm)))
  refine (mk_le_of_injective hi).trans_eq ?_
  simp only [I, Code, mk_set, mk_prod, mk_option, mk_arrow, lift_id, mk_real, mk_nat,
    continuum_power_aleph0, add_one_eq aleph0_le_continuum, two_power_aleph0,
    mul_eq_self aleph0_le_continuum]

end TopologyByExample.CylinderHeights
