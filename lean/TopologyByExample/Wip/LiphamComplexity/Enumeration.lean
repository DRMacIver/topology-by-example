/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Regions
import Mathlib.Tactic.Choose

/-!
# Coanalytic codes for moving countable cuts

A real codes each eligible point and there are countably many such codes per cut.
Joint evaluation of an arbitrary colouring at a varying point is not used in
the coanalytic test. Only after taking ranks do we quantify over the colourings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

local instance : PolishSpace Colouring := {}

namespace Region

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z] [T2Space X]

/-- A single point witnesses failure of the constraints, also with a varying enumeration. -/
theorem coanalytic_allows [PolishSpace Z] (r : Region X)
    (hx : AnalyticSet (univ : Set X)) {d : ℕ → Z → r.sites} (hd : ∀ n, Continuous (d n))
    {U V : Set (Z × X)} (hu : IsOpen U) (hv : IsOpen V) :
    AnalyticSet {z | r.Allows (range fun n ↦ (d n z).val)
      {x | (z, x) ∈ U} {x | (z, x) ∈ V}}ᶜ := by
  obtain ⟨x, -⟩ := r.left_ne
  obtain ⟨g, hg, hgr⟩ := parametrise hx ⟨x, mem_univ _⟩
  borelize (Z × (ℕ → ℕ))
  let f (t : Z × (ℕ → ℕ)) := (t.1, g t.2)
  have hf : Continuous f := continuous_fst.prodMk (hg.comp continuous_snd)
  let D := ⋃ n, {t : Z × (ℕ → ℕ) | (d n t.1).val = g t.2}
  have hD : MeasurableSet D := MeasurableSet.iUnion fun n ↦
    (isClosed_eq ((continuous_subtypeVal.comp (hd n)).comp continuous_fst)
      (hg.comp continuous_snd)).measurableSet
  let L := (fun t : Z × (ℕ → ℕ) ↦ g t.2) ⁻¹' r.left
  let R := (fun t : Z × (ℕ → ℕ) ↦ g t.2) ⁻¹' r.right
  have hl : MeasurableSet L := (r.left_open.preimage (hg.comp continuous_snd)).measurableSet
  have hr : MeasurableSet R := (r.right_open.preimage (hg.comp continuous_snd)).measurableSet
  have hU := (hu.preimage hf).measurableSet
  have hV := (hv.preimage hf).measurableSet
  let T := (Lᶜ ∪ f ⁻¹' U) ∩ ((Rᶜ ∪ f ⁻¹' V) ∩
    ((f ⁻¹' U ∩ f ⁻¹' V)ᶜ ∩ (f ⁻¹' U ∪ f ⁻¹' V ∪ D)))
  have hm : MeasurableSet T := (hl.compl.union hU).inter ((hr.compl.union hV).inter
    ((hU.inter hV).compl.inter ((hU.union hV).union hD)))
  suffices he : {z | r.Allows (range fun n ↦ (d n z).val)
      {x | (z, x) ∈ U} {x | (z, x) ∈ V}}ᶜ = Prod.fst '' Tᶜ from
    he.symm ▸ hm.compl.analyticSet.image_of_continuous continuous_fst
  ext z
  simp only [mem_compl_iff, mem_ofPred_eq, mem_image, Prod.exists, T,
    mem_inter_iff, mem_union, mem_preimage, L, R, f, D, mem_iUnion]
  constructor
  · intro hn
    by_contra h
    have hall (y : X) : (y ∉ r.left ∨ (z, y) ∈ U) ∧ (y ∉ r.right ∨ (z, y) ∈ V) ∧
        ¬ ((z, y) ∈ U ∧ (z, y) ∈ V) ∧
        (((z, y) ∈ U ∨ (z, y) ∈ V) ∨ ∃ n, (d n z).val = y) := by
      obtain ⟨t, rfl⟩ := range_eq_univ.mp hgr y
      by_contra hn'
      exact h ⟨z, t, hn', rfl⟩
    exact hn ⟨fun y hy ↦ (hall y).1.resolve_left (not_not.mpr hy),
      fun y hy ↦ (hall y).2.1.resolve_left (not_not.mpr hy),
      disjoint_left.mpr fun y h₁ h₂ ↦ (hall y).2.2.1 ⟨h₁, h₂⟩,
      fun y hy ↦ (hall y).2.2.2.resolve_left hy⟩
  · rintro ⟨_, t, ht, rfl⟩ h
    exact ht ⟨or_iff_not_imp_left.mpr fun hy ↦ h.1 (not_not.mp hy),
      or_iff_not_imp_left.mpr fun hy ↦ h.2.1 (not_not.mp hy),
      fun hh ↦ disjoint_left.mp h.2.2.1 hh.1 hh.2,
      or_iff_not_imp_left.mpr fun h' ↦ h.2.2.2 h'⟩

omit [T2Space X] in
theorem Allows.nonempty {r : Region X} {U V S : Set X}
    (h : r.Allows S U V) (hu : IsOpen U) (hv : IsOpen V)
    (hx : IsPreconnected (univ : Set X)) : S.Nonempty := by
  by_contra! hn
  have hcov : (univ : Set X) ⊆ U ∪ V := fun x _ ↦ by
    by_contra hh
    exact (show S.Nonempty from ⟨x, h.2.2.2 hh⟩).ne_empty hn
  obtain ⟨l, hl⟩ := r.left_ne
  obtain ⟨s, hs⟩ := r.right_ne
  obtain ⟨_, -, h₁, h₂⟩ := hx U V hu hv hcov
    ⟨l, mem_univ _, h.1 hl⟩ ⟨s, mem_univ _, h.2.1 hs⟩
  exact disjoint_left.mp h.2.2.1 h₁ h₂

private abbrev Code := (ℕ → (ℕ → ℕ)) × Colouring × Colouring

local instance : PolishSpace ((ℕ → (ℕ → ℕ)) × Colouring × Colouring) := {}

/-- The colourings admitting a countable monochromatic cut in a given region
are covered by ℵ₁ meagre sets, even with an uncountable analytic set of sites. -/
theorem cover_colours [SecondCountableTopology X] (r : Region X) (b : Bool)
    (hx : ∀ F : Set X, F.Finite → F ⊆ r.sites → IsPreconnected Fᶜ)
    (ht : AnalyticSet (univ : Set X)) (hs : AnalyticSet r.sites) :
    ∃ M : OmegaOne → Set (X → Bool), (∀ α, IsMeagre (M α)) ∧ r.colours b ⊆ ⋃ α, M α := by
  have hc := hx ∅ finite_empty (empty_subset _)
  rw [compl_empty] at hc
  rcases r.sites.eq_empty_or_nonempty with hem | hne
  · refine ⟨fun _ ↦ ∅, fun _ ↦ IsMeagre.empty, ?_⟩
    rintro c ⟨S, U, V, -, hS, -, hu, hv, ha⟩
    exact ((ha.nonempty hu hv hc).mono hS).ne_empty.elim hem
  obtain ⟨g, hg, hgr⟩ := parametrise hs hne
  let d (n : ℕ) (t : Code) : r.sites := ⟨g (t.1 n), hgr.subset (mem_range_self _)⟩
  have hd (n : ℕ) : Continuous (d n) :=
    (hg.comp ((continuous_apply n).comp continuous_fst)).subtype_mk _
  obtain ⟨x, -⟩ := r.left_ne
  obtain ⟨E, he, ha⟩ := Anchors.opens_code x
  let U := (fun t : Code × X ↦ (t.1.2.1, t.2)) ⁻¹' E
  let V := (fun t : Code × X ↦ (t.1.2.2, t.2)) ⁻¹' E
  have hu : IsOpen U := he.preimage (continuous_fst.snd.fst.prodMk continuous_snd)
  have hv : IsOpen V := he.preimage (continuous_fst.snd.snd.prodMk continuous_snd)
  obtain ⟨A, hA, hA'⟩ := Rank.cover (r.coanalytic_allows ht hd hu hv)
  refine ⟨fun α ↦ {c : X → Bool | ∃ z ∈ A α, ∀ n, c (d n z).val = b},
    fun α ↦ r.analytic_masks_meagre b hx hd hu hv (hA α)
      (fun z hz ↦ (iUnion_subset_iff.mp hA'.subset α) hz), ?_⟩
  rintro c ⟨S, L, R, hS, hsub, hmono, hl, hr, hab⟩
  obtain ⟨l, rfl⟩ := ha L hl
  obtain ⟨s, rfl⟩ := ha R hr
  obtain ⟨u, rfl⟩ := hS.exists_eq_range (hab.nonempty hl hr hc)
  choose v hv' using fun n ↦ hgr.symm.subset (hsub (mem_range_self n))
  let t : Code := (v, l, s)
  have ht' : (fun n ↦ (d n t).val) = u := funext hv'
  have hmem : t ∈ ⋃ α, A α := by
    rw [hA']
    change r.Allows (range fun n ↦ (d n t).val) _ _
    rwa [ht']
  obtain ⟨α, hα⟩ := mem_iUnion.mp hmem
  exact mem_iUnion.mpr ⟨α, t, hα, fun n ↦ hmono _ ⟨n, (hv' n).symm⟩⟩

end Region
end TopologyByExample.LiphamComplexity
