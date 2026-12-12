/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.OrderTopology

/-!
# Orbits on the closed long ray of length continuum successor

The points strictly below the top with uncountable left cofinality form a
well-ordered set cofinal below the top. There are no points with uncountable
right coinitiality. Hence every homeomorphism is increasing and fixes each of
the indicated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal Prod.Lex

namespace TopologyByExample.ClosedLongRayCPlus

open ClosedOrdinalCPlus

private theorem large_interval (a : CPlus) :
    ∃ b : CPlus, ¬(Ioo a b).Countable := by
  have ht : #ℝ ≤ #(Ioi a) := by
    rw [mk_real]
    by_contra! h
    apply CPlus.not_card_le_continuum
    rw [← mk_univ, ← Iic_union_Ioi (a := a)]
    exact (mk_union_le _ _).trans ((add_le_add (CPlus.card_Iic_le_continuum a) h.le).trans_eq
      (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le))
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp ht
  let f := Subtype.val ∘ e
  have hi : Function.Injective f := Subtype.val_injective.comp e.injective
  obtain ⟨c, hc⟩ := CPlus.bddAbove_of_card_le_continuum
    ((Cardinal.mk_range_le (f := f)).trans_eq Cardinal.mk_real)
  obtain ⟨b, hb⟩ := exists_gt c
  refine ⟨b, fun h ↦ ?_⟩
  have hs : range f ⊆ Ioo a b := by
    rintro _ ⟨x, rfl⟩
    exact ⟨(e x).property, (hc (mem_range_self _)).trans_lt hb⟩
  have hm := Cardinal.mk_le_aleph0_iff.mpr (h.mono hs).to_subtype
  have hh : #ℝ ≤ #(range f) := Cardinal.mk_le_of_injective
    (f := Set.rangeFactorization f) (fun _ _ h ↦ hi (congrArg (fun z : range f ↦ z.val) h))
  rw [Cardinal.mk_real] at hh
  replace hm := hh.trans hm
  exact Cardinal.aleph0_lt_continuum.not_ge hm

private theorem large_cofinality (a : CPlus) :
    ∃ b : CPlus, a < b ∧ ∀ S : Set CPlus, S ⊆ Iio b → S.Countable →
      ∃ c < b, ∀ d ∈ S, d < c := by
  let L := {b : CPlus | ¬(Ioo a b).Countable}
  have hL : L.Nonempty := large_interval a
  let b := wellFounded_lt.min L hL
  have hb : ¬(Ioo a b).Countable := wellFounded_lt.min_mem L hL
  have hab : a < b := by
    by_contra! h
    exact hb (by rw [Ioo_eq_empty_of_le h]; exact countable_empty)
  refine ⟨b, hab, fun S hs hc ↦ ?_⟩
  by_contra! h
  have hm : (⋃ d ∈ S, Ioc a d).Countable := by
    apply hc.biUnion
    intro d hd
    have hd' : (Ioo a d).Countable := by
      by_contra hn
      exact wellFounded_lt.not_lt_min L (x := d) hn (hs hd : d < b)
    exact (hd'.insert d).mono fun y hy ↦ hy.2.eq_or_lt.imp_right (fun hl ↦ ⟨hy.1, hl⟩)
  apply hb
  refine hm.mono fun y hy ↦ ?_
  obtain ⟨d, hd, hyd⟩ := h y hy.2
  exact mem_iUnion₂.mpr ⟨d, hd, hy.1, hyd⟩

private def start (a : CPlus) : Space := (toLex (a, icoZero) : LongRayCPlus)

private theorem start_strict : StrictMono start :=
  fun _ _ h ↦ WithTop.coe_lt_coe.mpr (toLex_lt_toLex.mpr (.inl h))

private def exceptional : Set Space :=
  {x | x < ⊤ ∧ ∀ S : Set Space, S ⊆ Iio x → S.Countable → ∃ y < x, ∀ z ∈ S, z < y}

private theorem exceptional_above (a : CPlus) : ∃ b > a, start b ∈ exceptional := by
  obtain ⟨b, hb, h⟩ := large_cofinality a
  refine ⟨b, hb, WithTop.coe_lt_top _, fun S hs hc ↦ ?_⟩
  let T : Set LongRayCPlus := WithTop.some ⁻¹' S
  let f := fun p : LongRayCPlus ↦ (ofLex p).1
  have ht : f '' T ⊆ Iio b := by
    rintro _ ⟨p, hp, rfl⟩
    obtain ⟨⟨u, v⟩, rfl⟩ := toLex.surjective p
    rcases toLex_lt_toLex.mp (WithTop.coe_lt_coe.mp (hs hp : _ < start b)) with hl | he
    · exact hl
    exact ((icoZero_le v).not_gt he.2).elim
  obtain ⟨c, hcb, hsc⟩ := h _ ht ((hc.preimage WithTop.coe_injective).image _)
  refine ⟨start c, start_strict hcb, fun z hz ↦ ?_⟩
  obtain ⟨p, rfl⟩ := WithTop.ne_top_iff_exists.mp
    (show z ≠ ⊤ from (hs hz : z < start b).ne_top)
  exact WithTop.coe_lt_coe.mpr (toLex_lt_toLex.mpr (.inl (hsc _ (mem_image_of_mem f hz))))

private theorem exceptional_start {x : Space} (hx : x ∈ exceptional) :
    ∃ a, start a = x := by
  obtain ⟨p, rfl⟩ := WithTop.ne_top_iff_exists.mp hx.1.ne
  obtain ⟨⟨a, t⟩, rfl⟩ := toLex.surjective p
  rcases (icoZero_le t).eq_or_lt with rfl | h
  · exact ⟨a, rfl⟩
  obtain ⟨S, hs, hc, hd⟩ := exists_countable_cofinal_Iio t
  let f := fun u : Ico (0 : ℝ) 1 ↦ ((toLex (a, u) : LongRayCPlus) : Space)
  have hf : StrictMono f :=
    fun _ _ h ↦ WithTop.coe_lt_coe.mpr (toLex_lt_toLex.mpr (.inr ⟨rfl, h⟩))
  obtain ⟨y, hy, hS⟩ := hx.2 (f '' S) (image_subset_iff.mpr fun _ hu ↦ hf (hs hu))
    (hc.image _)
  obtain ⟨q, rfl⟩ := WithTop.ne_top_iff_exists.mp (ne_top_of_lt hy)
  obtain ⟨⟨b, v⟩, rfl⟩ := toLex.surjective q
  rcases toLex_lt_toLex.mp (WithTop.coe_lt_coe.mp hy) with hl | ⟨rfl, hv⟩
  · obtain ⟨u, hu, _⟩ := hd _ h
    apply ((hS _ (mem_image_of_mem f hu)).not_ge ?_).elim
    exact WithTop.coe_le_coe.mpr (toLex_le_toLex.mpr (.inl hl))
  obtain ⟨u, hu, hle⟩ := hd _ hv
  exact ((hS _ (mem_image_of_mem f hu)).not_ge (hf.monotone hle)).elim

private theorem right_countable {x : Space} (hx : x < ⊤) :
    ∃ S ⊆ Ioi x, S.Countable ∧ ∀ y > x, ∃ z ∈ S, z ≤ y := by
  obtain ⟨p, rfl⟩ := WithTop.ne_top_iff_exists.mp hx.ne
  obtain ⟨⟨a, t⟩, rfl⟩ := toLex.surjective p
  obtain ⟨S, hs, hc, hd⟩ := exists_countable_coinitial_Ioi t
  let f := fun u : Ico (0 : ℝ) 1 ↦ ((toLex (a, u) : LongRayCPlus) : Space)
  have hf : StrictMono f :=
    fun _ _ h ↦ WithTop.coe_lt_coe.mpr (toLex_lt_toLex.mpr (.inr ⟨rfl, h⟩))
  refine ⟨f '' S, image_subset_iff.mpr (fun _ hu ↦ hf (hs hu)), hc.image _, fun y hy ↦ ?_⟩
  obtain ⟨w, hw⟩ := exists_gt t
  obtain ⟨u, hu, _⟩ := hd _ hw
  cases y using WithTop.recTopCoe with
  | top => exact ⟨_, mem_image_of_mem f hu, le_top⟩
  | coe q =>
    obtain ⟨⟨b, v⟩, rfl⟩ := toLex.surjective q
    rcases toLex_lt_toLex.mp (WithTop.coe_lt_coe.mp hy) with hl | ⟨rfl, hv⟩
    · refine ⟨_, mem_image_of_mem f hu, WithTop.coe_le_coe.mpr ?_⟩
      exact toLex_le_toLex.mpr (.inl hl)
    obtain ⟨z, hz, hle⟩ := hd _ hv
    exact ⟨_, mem_image_of_mem f hz, hf.monotone hle⟩

private theorem increasing (e : Space ≃ₜ Space) : StrictMono e := by
  refine (e.continuous.strictMono_of_inj e.injective).resolve_right fun he ↦ ?_
  obtain ⟨b, hb, h⟩ := exceptional_above ⊥
  obtain ⟨S, hs, hc, hd⟩ := right_countable (lt_of_lt_of_le (he (start_strict hb)) le_top)
  obtain ⟨y, hy, hS⟩ := h.2 (e ⁻¹' S)
    (fun _ hu ↦ he.lt_iff_gt.mp (hs hu)) (hc.preimage e.injective)
  obtain ⟨z, hz, hle⟩ := hd _ (he hy)
  have hm : e.symm z ∈ e ⁻¹' S := by simpa using hz
  exact (he (hS _ hm)).not_ge (by simpa using hle)

private theorem maps_exceptional (e : Space ≃ₜ Space) : MapsTo e exceptional exceptional := by
  intro x hx
  have he := increasing e
  refine ⟨(he hx.1).trans_le le_top, fun S hs hc ↦ ?_⟩
  obtain ⟨y, hy, hS⟩ := hx.2 (e ⁻¹' S)
    (fun _ hu ↦ he.lt_iff_lt.mp (hs hu)) (hc.preimage e.injective)
  refine ⟨e y, he hy, fun z hz ↦ ?_⟩
  simpa using he (hS (e.symm z) (by simpa))

private theorem exceptional_fixed (e : Space ≃ₜ Space) {x : Space} (hx : x ∈ exceptional) :
    e x = x := by
  choose idx hi using fun p : exceptional ↦ exceptional_start p.property
  have hm : StrictMono idx := by
    intro p q hpq
    rw [← start_strict.lt_iff_lt, hi p, hi q]
    exact hpq
  have := hm.wellFoundedLT
  have bound (f : Space ≃ₜ Space) (z : Space) (hz : z ∈ exceptional) : z ≤ f z := by
    let g := fun p : exceptional ↦ (⟨f p, maps_exceptional f p.property⟩ : exceptional)
    have hg : StrictMono g := fun _ _ h ↦ increasing f h
    exact hg.le_apply (x := ⟨z, hz⟩)
  exact le_antisymm (by simpa using bound e.symm (e x) (maps_exceptional e hx)) (bound e x hx)

/-- The unbounded well-ordered family of points with uncountable left
cofinality gives infinitely many singleton orbits. -/
theorem not_finitelyManyOrbits : ¬ FinitelyManyOrbitsSpace Space := by
  intro h
  obtain ⟨S, hs, hr⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  have hsub : exceptional ⊆ S := by
    intro x hx
    obtain ⟨y, hy, e, rfl⟩ := hr x
    have hh := exceptional_fixed e.symm hx
    rw [e.symm_apply_apply] at hh
    exact hh ▸ hy
  obtain ⟨a, ha⟩ := ((hs.subset hsub).preimage start_strict.injective.injOn).bddAbove
  obtain ⟨b, hb, hb'⟩ := exceptional_above a
  exact hb.not_ge (ha hb')

end TopologyByExample.ClosedLongRayCPlus
