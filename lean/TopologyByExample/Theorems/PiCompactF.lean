/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.WeakPPoints
import TopologyByExample.Theorems.StoneCechClosedCopies
import TopologyByExample.Theorems.UltrafilterCardinalities

/-!
# Nonhomogeneity of infinite compact Hausdorff F-spaces

Prescribing the row projection in a linked matrix construction supplies a
weak P-point outside the images of a fixed ultrafilter on the naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal TopologicalSpace Filter

namespace TopologyByExample.ZeroSetFSpace

open LinkedFilters LinkedMatrix SpecialPoints

private theorem project (v : Ultrafilter ℕ) :
    ∃ p : StoneCechRemainder, IsWeakPPoint p ∧ ∃ g : ℕ → ℕ, p.val.map g = v := by
  let F := (v : Filter ℕ).bind fun r ↦ Filter.map (Prod.mk r) (cofinite : Filter Node)
  have hi : Independent rowEntry F univ := by
    intro p _
    apply frequently_mem_iff_neBot.mp
    apply frequently_iff_forall_eventually_exists_and.mpr
    intro W hw
    change ∀ᶠ r in (v : Filter ℕ), (Prod.mk r ⁻¹' {z | W z})ᶜ.Finite at hw
    obtain ⟨r, hr⟩ := hw.exists
    obtain ⟨z, hz, h⟩ := ((row_pattern_infinite r p.columns p.rows p.degree
      p.admissible).sdiff hr).nonempty
    exact ⟨(r, z), hz, not_not.mp h⟩
  obtain ⟨u, hu, hok⟩ := exists_ok_ultrafilter rowEntry
    (fun x y _ _ h ↦ rowEntry_mono x y h) row_finite_excess_intersection F hi cardinal_index
  let e : Ground ≃ ℕ := Classical.choice (Cardinal.eq.mp
    ((mk_eq_aleph0 Ground).trans mk_nat.symm))
  have hf : (u.map e : Filter ℕ) ≤ cofinite := by
    intro S hs
    change e ⁻¹' S ∈ u
    apply hu
    change ∀ᶠ r in (v : Filter ℕ), ((e ∘ Prod.mk r) ⁻¹' S)ᶜ.Finite
    refine Eventually.of_forall fun r ↦ ?_
    exact (mem_cofinite.mp hs).preimage (e.injective.comp
      (fun _ _ h ↦ (Prod.mk.inj h).2 : Function.Injective (Prod.mk r : Node → Ground))).injOn
  let p : StoneCechRemainder := ⟨u.map e, by
    rintro ⟨n, hn⟩
    have h := hf (finite_singleton n).compl_mem_cofinite
    rw [← hn] at h
    simp at h⟩
  have : Uncountable Index := aleph0_lt_mk_iff.mp
    (by rw [cardinal_index]; exact aleph0_lt_continuum)
  have hp : IsOKPoint Index p := (hok.map_equiv e).isOKPoint
  refine ⟨p, hp.isWeakPPoint, Prod.fst ∘ e.symm, ?_⟩
  apply Ultrafilter.coe_le_coe.mp
  intro S hs
  change e ⁻¹' ((Prod.fst ∘ e.symm) ⁻¹' S) ∈ u
  apply hu
  change ∀ᶠ r in (v : Filter ℕ), ∀ᶠ z in (cofinite : Filter Node), (e.symm (e (r,z))).1 ∈ S
  exact (show ∀ᶠ r in (v : Filter ℕ), r ∈ S from hs).mono fun r hr ↦
    Eventually.of_forall fun z ↦ by simpa using hr

private theorem different (q : StoneCechRemainder) :
    ∃ p : StoneCechRemainder, IsWeakPPoint p ∧ ∀ f : ℕ → ℕ, q.val.map f ≠ p.val := by
  by_contra! h
  have hs : Function.Surjective (fun f : ℕ → ℕ ↦ q.val.map f) := by
    intro v
    obtain ⟨p, hp, g, rfl⟩ := project v
    obtain ⟨f, hf⟩ := h p hp
    exact ⟨g ∘ f, (Ultrafilter.map_map q.val f g).symm.trans (congrArg (Ultrafilter.map g) hf)⟩
  have hle := mk_le_of_surjective hs
  rw [UltrafilterCardinalities.stoneCech, mk_arrow, lift_id, mk_nat] at hle
  exact (cantor 𝔠).not_ge (hle.trans aleph0_power_aleph0.le)

variable {X : Type*} [TopologicalSpace X]

private def points (e : Ultrafilter ℕ → X) := range (fun i : ℕ ↦ e (pure i))

private theorem outside {q : StoneCechRemainder} (hq : IsWeakPPoint q)
    {f : Ultrafilter ℕ → X} (hf : IsEmbedding f) {A : Set X} (ha : A.Countable)
    (hz : f q.val ∉ A) (hp : f q.val ∉ closure (A ∩ points f)) :
    f q.val ∉ closure (A ∩ range f) := by
  let g (u : StoneCechRemainder) := f u.val
  have hg : IsEmbedding g := hf.comp IsEmbedding.subtypeVal
  have hh := hq (g ⁻¹' A) (ha.preimage hg.injective) hz
  rw [hg.closure_eq_preimage_closure_image] at hh
  have hs : A ∩ range f ⊆ (A ∩ points f) ∪ g '' (g ⁻¹' A) := by
    rintro _ ⟨hx, t, rfl⟩
    by_cases ht : t ∈ range (pure : ℕ → Ultrafilter ℕ)
    · obtain ⟨i, rfl⟩ := ht
      exact .inl ⟨hx, i, rfl⟩
    exact .inr ⟨⟨t, ht⟩, hx, rfl⟩
  intro hc
  have := closure_mono hs hc
  rw [closure_union] at this
  exact hh (this.resolve_left hp)

private theorem common [T2Space X] {p q : StoneCechRemainder}
    (h : ∀ f : ℕ → ℕ, q.val.map f ≠ p.val)
    {f g : Ultrafilter ℕ → X} (hf : IsEmbedding f) (hg : IsEmbedding g)
    (he : f p.val = g q.val) : g q.val ∉ closure (points f ∩ points g) := by
  classical
  let S := {n : ℕ | g (pure n) ∈ points f}
  choose! k hk using fun n (hn : n ∈ S) ↦ show ∃ m : ℕ, f (pure m) = g (pure n) from hn
  have ht : EqOn (f ∘ Ultrafilter.map k) g ((pure : ℕ → Ultrafilter ℕ) '' S) := by
    rintro _ ⟨n, hn, rfl⟩
    rw [Function.comp_apply, Ultrafilter.map_pure]
    exact hk n hn
  have hs : points f ∩ points g ⊆ g '' ((pure : ℕ → Ultrafilter ℕ) '' S) := by
    rintro _ ⟨hx, n, rfl⟩
    exact ⟨pure n, ⟨n, hx, rfl⟩, rfl⟩
  intro hz
  apply h k
  apply hf.injective
  rw [he]
  apply ht.closure (hf.continuous.comp (StoneCechNaturals.continuous_map_nat k)) hg.continuous
  rw [hg.closure_eq_preimage_closure_image]
  exact closure_mono hs hz

private theorem bump [CompletelyRegularSpace X] {A B : Set X} (ha : A.Countable)
    (hb : IsClosed B) :
    ∃ k : C(X, ℝ), (∀ x ∈ A \ B, k x ≠ 0) ∧ ∀ x ∈ B, k x = 0 := by
  have := (ha.mono (sdiff_subset (s := A) (t := B))).to_subtype
  have aux (x : ↥(A \ B)) : ∃ U : Set X, IsCozero U ∧ x.val ∈ U ∧ Disjoint U B := by
    obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular x.val B hb x.property.2
    let k : C(X, ℝ) := ⟨fun y ↦ (f y : ℝ) - 1, (continuous_subtypeVal.comp hf).sub continuous_const⟩
    refine ⟨_, cozero_ne k, by simp [k, h0], disjoint_left.mpr fun y hy hy' ↦ hy ?_⟩
    have he : f y = 1 := h1 hy'
    simp [k, he]
  choose U hu hx hd using aux
  obtain ⟨k, hk⟩ := cozero_repr (isCozero_sUnion (countable_range U)
    (by rintro _ ⟨x, rfl⟩; exact hu x))
  refine ⟨k, fun x h ↦ ?_, fun x h ↦ ?_⟩
  · exact (Set.ext_iff.mp hk x).mpr ⟨_, mem_range_self _, hx ⟨x, h⟩⟩
  by_contra hn
  obtain ⟨_, ⟨y, rfl⟩, hy⟩ := (Set.ext_iff.mp hk x).mp hn
  exact disjoint_left.mp (hd y) hy h

private theorem avoid [CompactSpace X] [T2Space X] {p q : StoneCechRemainder}
    (hq : IsWeakPPoint q) {f g : Ultrafilter ℕ → X} (hf : IsEmbedding f) (hg : IsEmbedding g)
    (he : f p.val = g q.val) (h : g q.val ∉ closure (points f ∩ points g)) :
    f p.val ∈ closure (points f \ range g) := by
  have hz : g q.val ∉ points f := by
    rintro ⟨i, hi⟩
    exact p.property ⟨i, hf.injective (hi.trans he.symm)⟩
  have hout := outside hq hg (countable_range _) hz h
  rw [← he] at hout
  have hd : f p.val ∈ closure (points f) := by
    have hs := image_closure_subset_closure_image hf.continuous
      (mem_image_of_mem f (denseRange_pure p.val))
    rwa [← range_comp] at hs
  have hs : points f ⊆ (points f \ range g) ∪ (points f ∩ range g) := by grind
  have := closure_mono hs hd
  rw [closure_union] at this
  exact this.resolve_right hout

private theorem incompatible [CompactSpace X] [T2Space X] [FSpace X]
    {p q : StoneCechRemainder} (hp : IsWeakPPoint p) (hq : IsWeakPPoint q)
    (h : ∀ f : ℕ → ℕ, q.val.map f ≠ p.val)
    {f g : Ultrafilter ℕ → X} (hf : IsEmbedding f) (hg : IsEmbedding g)
    (he : f p.val = g q.val) : False := by
  have hc := common h hf hg he
  have hx := avoid hq hf hg he hc
  rw [← he, inter_comm] at hc
  have hy := avoid hp hg hf he.symm hc
  rw [← he] at hy
  obtain ⟨a, ha, ha'⟩ := bump (A := points f) (countable_range _)
    (isCompact_range hg.continuous).isClosed
  obtain ⟨b, hb, hb'⟩ := bump (A := points g) (countable_range _)
    (isCompact_range hf.continuous).isClosed
  let c : C(X, ℝ) := ⟨fun x ↦ max (|a x| - |b x|) 0,
    (a.continuous.abs.sub b.continuous.abs).max continuous_const⟩
  let d : C(X, ℝ) := ⟨fun x ↦ max (|b x| - |a x|) 0,
    (b.continuous.abs.sub a.continuous.abs).max continuous_const⟩
  have hd : Disjoint {x | c x ≠ 0} {x | d x ≠ 0} := by
    refine disjoint_left.mpr fun x hc hd ↦ ?_
    rcases le_total |a x| |b x| with h | h
    · exact hc (max_eq_right (sub_nonpos.mpr h))
    exact hd (max_eq_right (sub_nonpos.mpr h))
  refine disjoint_left.mp (FSpace.out c d hd) (closure_mono ?_ hx) (closure_mono ?_ hy)
  · rintro _ ⟨⟨n, rfl⟩, hn⟩
    have h := ha _ ⟨⟨n, rfl⟩, hn⟩
    have he := hb' _ (mem_range_self (pure n))
    change c (f (pure n)) ≠ 0
    simp [c, he, h]
  · rintro _ ⟨⟨n, rfl⟩, hn⟩
    have h := hb _ ⟨⟨n, rfl⟩, hn⟩
    have he := ha' _ (mem_range_self (pure n))
    change d (g (pure n)) ≠ 0
    simp [d, he, h]

/-- Two weak P-points of different types obstruct homogeneity. -/
theorem not_homogeneous [CompactSpace X] [T2Space X] [ZeroSetFSpace X] (h : ¬Finite X) :
    ¬HomogeneousSpace X := by
  intro hh
  have : FSpace X := zeroSetF_fSpace
  obtain ⟨f, hf⟩ := (CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat h).out
  obtain ⟨p, hp, hn⟩ := different weakNonPPoint
  obtain ⟨e, he⟩ := hh.out (f weakNonPPoint.val) (f p.val)
  exact incompatible hp weakNonPPoint_isWeakPPoint hn hf (e.isEmbedding.comp hf) he.symm

end TopologyByExample.ZeroSetFSpace
