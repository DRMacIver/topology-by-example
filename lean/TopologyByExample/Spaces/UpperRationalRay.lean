/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Spaces.LongRationalRay
import Mathlib.Order.Hom.Lex

/-!
# The upper topology on a long sum of copies of the rationals

Within an open final ray, two points lie in a bounded open interval. Such intervals
have rational order type, so translations in an interval chart extend by the identity.
Every countable subset is bounded above. Shifting each rational block upwards
gives a fixed-point-free homeomorphism specialising to the identity, while its
inverse does not specialise to the identity. In the second example the blocks of
the long rational ray have least points, and a countable limit of those points
can always be chosen fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Prod.Lex

namespace TopologyByExample.UpperRationalRay

section Motions

variable {Y : Type} [LinearOrder Y] [TopologicalSpace Y] [IsUpper Y]

private theorem continuous_orderIso (e : Y ≃o Y) : Continuous e := by
  rw [IsUpper.isTopologicalBasis_insert_univ_subbasis.continuous_iff]
  rintro _ (rfl | ⟨a, rfl⟩)
  · exact isOpen_univ
  have h : e ⁻¹' (Iic a)ᶜ = (Iic (e.symm a))ᶜ := by
    ext x
    exact not_congr (e.le_symm_apply.symm)
  rw [h]
  exact isClosed_Iic.isOpen_compl

private def liftOrder (e : Y ≃o Y) : Y ≃ₜ Y :=
  ⟨e.toEquiv, continuous_orderIso e, continuous_orderIso e.symm⟩

variable [DenselyOrdered Y] [NoMinOrder Y] [NoMaxOrder Y]

/-- Local motions of an upper topology with countable initial segments. -/
theorem local_motions (hc : ∀ b : Y, (Iio b).Countable) :
    StronglyLocallyHomogeneousSpace Y := by
  classical
  refine ⟨fun x U hu hx ↦ ?_⟩
  obtain ⟨a, ha, hU⟩ : ∃ a, a < x ∧ Ioi a ⊆ U := by
    rcases IsUpper.exists_Ioi_subset_of_mem_nhds (hu.mem_nhds hx) with h | rfl
    · exact h
    obtain ⟨a, ha⟩ := exists_lt x
    exact ⟨a, ha, subset_univ _⟩
  refine ⟨Ioi a, isOpen_Ioi, ha, hU, fun p hp q hq ↦ ?_⟩
  obtain ⟨b, hb⟩ := exists_gt (max p q)
  have hp' : p ∈ Ioo a b := ⟨hp, (le_max_left p q).trans_lt hb⟩
  have hq' : q ∈ Ioo a b := ⟨hq, (le_max_right p q).trans_lt hb⟩
  have : Nonempty (Ioo a b) := ⟨⟨p, hp'⟩⟩
  have : Countable (Ioo a b) := ((hc b).mono Ioo_subset_Iio_self).to_subtype
  let e := (Order.iso_of_countable_dense (Ioo a b) ℚ).some
  let g := e.trans ((OrderIso.addRight (e ⟨q, hq'⟩ - e ⟨p, hp'⟩)).trans e.symm)
  have hg : g ⟨p, hp'⟩ = ⟨q, hq'⟩ := by simp [g]
  let f := Equiv.Perm.ofSubtype g.toEquiv
  have inside (u) (h : u ∈ Ioo a b) : f u = g ⟨u, h⟩ :=
    Equiv.Perm.ofSubtype_apply_of_mem _ h
  have outside (u) (h : u ∉ Ioo a b) : f u = u :=
    Equiv.Perm.ofSubtype_apply_of_not_mem _ h
  have mono : StrictMono f := by
    intro u v huv
    by_cases h : u ∈ Ioo a b
    · rw [inside u h]
      by_cases k : v ∈ Ioo a b
      · rw [inside v k]
        exact g.strictMono (show (⟨u, h⟩ : Ioo a b) < ⟨v, k⟩ from huv)
      rw [outside v k]
      exact (g ⟨u, h⟩).property.2.trans_le (le_of_not_gt fun hv ↦ k ⟨h.1.trans huv, hv⟩)
    rw [outside u h]
    by_cases k : v ∈ Ioo a b
    · rw [inside v k]
      exact (le_of_not_gt fun hu ↦ h ⟨hu, huv.trans k.2⟩).trans_lt (g ⟨v, k⟩).property.1
    rwa [outside v k]
  refine ⟨liftOrder ⟨f, mono.le_iff_le⟩, ?_, fun z hz ↦ outside z fun h ↦ hz h.1⟩
  change f p = q
  rw [inside p hp', hg]

end Motions

/-- The lexicographic sum of rational blocks with the upper topology. -/
abbrev X := WithUpper (OmegaOne ×ₗ ℚ)

private def step : X ≃o X :=
  prodLexCongr (OrderIso.refl OmegaOne) (OrderIso.addRight (1 : ℚ))

private theorem up (x : X) : x < step x := by
  let p := ofLex (WithUpper.ofUpper x)
  change toLex p < toLex (p.1, p.2 + 1)
  exact toLex_lt_toLex.mpr (.inr ⟨rfl, lt_add_one _⟩)

local instance : NoMaxOrder X := ⟨fun x ↦ ⟨_, up x⟩⟩

local instance : NoMinOrder X :=
  ⟨fun x ↦ ⟨step.symm x, by simpa using up (step.symm x)⟩⟩

local instance : DenselyOrdered X := inferInstanceAs (DenselyOrdered (OmegaOne ×ₗ ℚ))

theorem slh : StronglyLocallyHomogeneousSpace X := by
  apply local_motions
  intro b
  let α := (ofLex (WithUpper.ofUpper b)).1
  have : Countable (Iic α) := (OmegaOne.countable_Iic α).to_subtype
  let f (p : Iic α × ℚ) : X := WithUpper.toUpper (toLex (p.1.val, p.2))
  apply (countable_range f).mono
  intro z hz
  have h := (toLex_le_toLex'.1 (show WithUpper.ofUpper z ≤ WithUpper.ofUpper b from hz.le)).1
  exact ⟨(⟨_, h⟩, (ofLex (WithUpper.ofUpper z)).2), rfl⟩

theorem not_separable : ¬SeparableSpace X := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable
    (hc.image fun x : X ↦ (ofLex (WithUpper.ofUpper x)).1)
  let b : X := WithUpper.toUpper (toLex (Order.succ β, (0 : ℚ)))
  obtain ⟨x, hx, hb⟩ := hd.exists_mem_open isOpen_Ioi ⟨_, up b⟩
  have hlt : x < b := toLex_lt_toLex.mpr
    (.inl ((hβ (mem_image_of_mem _ hx)).trans_lt (Order.lt_succ β)))
  exact hlt.asymm hb

theorem not_compact : ¬CompactSpace X := by
  rw [IsUpper.compactSpace_iff]
  rintro (he | ⟨x, hx⟩)
  · exact not_isEmpty_of_nonempty X he
  exact (up x).not_ge (by simpa using step.monotone (hx (step.symm x)))

theorem not_hfpp : ¬HomeomorphismFixedPointProperty X := by
  intro h
  obtain ⟨x, hx⟩ := h.out (liftOrder step)
  exact (up x).ne' hx

theorem not_t1 : ¬T1Space X := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have hs : step x ⤳ x := IsUpper.specializes_iff.mpr (up x).le
  exact (up x).ne' (specializes_iff_eq.mp hs)

private theorem failure {Z : Type} [LinearOrder Z] [TopologicalSpace Z] [IsUpper Z] (g : Z ≃o Z)
    (hup : ∀ y, y ≤ g y) {x : Z} (hlt : x < g x) : ¬CompactOpenHomeoGroup Z := by
  intro h
  let : TopologicalSpace (Z ≃ₜ Z) := compactOpenHomeoTopology Z
  have hi : IsInducing (Homeomorph.toContinuousMap : (Z ≃ₜ Z) → C(Z, Z)) := ⟨rfl⟩
  have hp (f g : Z ≃ₜ Z) : f ⤳ g ↔ ∀ x, f x ⤳ g x := by
    rw [← hi.specializes_iff, ← ContinuousMap.specializes_coe, specializes_pi]
    rfl
  have hs : liftOrder g ⤳ Homeomorph.refl Z :=
    (hp _ _).mpr fun x ↦ IsUpper.specializes_iff.mpr (hup x)
  have he : g.symm (g x) ⤳ g x :=
    (hp _ _).mp (hs.map CompactOpenHomeoGroup.continuous_symm) (g x)
  rw [g.symm_apply_apply, IsUpper.specializes_iff] at he
  exact hlt.not_ge he

theorem bad : ¬CompactOpenHomeoGroup X := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  exact failure step (fun y ↦ (up y).le) (up x)

namespace WithLimits

open LongRationalRay Filter

/-- A rational line followed by the long rational ray, with the upper topology. -/
abbrev Y := WithUpper (ℚ ⊕ₗ LongRationalRay)

private def left (q : ℚ) : Y := WithUpper.toUpper (toLex (Sum.inl q))

private def right (z : LongRationalRay) : Y := WithUpper.toUpper (toLex (Sum.inr z))

private def marker (α : OmegaOne) := right (embOmegaOne α)

private theorem strict : StrictMono marker :=
  fun _ _ h ↦ Sum.Lex.inr_lt_inr_iff.mpr (embOmegaOne_strictMono h)

private theorem parts (x : Y) : (∃ q, x = left q) ∨ ∃ z, x = right z := by
  obtain ⟨t, rfl⟩ := WithUpper.toUpper.surjective x
  obtain ⟨q | z, rfl⟩ := toLex.surjective t
  · exact .inl ⟨q, rfl⟩
  · exact .inr ⟨z, rfl⟩

private theorem small (x : Y) : (Iio x).Countable := by
  rcases parts x with ⟨q, rfl⟩ | ⟨z, rfl⟩
  · apply (countable_range left).mono
    intro y hy
    rcases parts y with ⟨r, rfl⟩ | ⟨z, rfl⟩
    · exact mem_range_self _
    exact False.elim ((lt_asymm (show left q < right z from Sum.Lex.inl_lt_inr q z)) hy)
  apply ((countable_range left).union ((countable_Iio z).image right)).mono
  intro y hy
  rcases parts y with ⟨r, rfl⟩ | ⟨v, rfl⟩
  · exact .inl (mem_range_self _)
  exact .inr (mem_image_of_mem _ (Sum.Lex.inr_lt_inr_iff.mp hy))

private theorem bounded {s : Set Y} (hs : s.Countable) : ∃ α, ∀ x ∈ s, x < marker α := by
  have hr : Injective right := fun _ _ h ↦ Sum.inr.inj
    (toLex.injective (WithUpper.toUpper.injective h))
  obtain ⟨β, hb⟩ := OmegaOne.bddAbove_of_countable
    ((hs.preimage hr).image fun z ↦ (ofLex z).1)
  refine ⟨Order.succ β, fun x hx ↦ ?_⟩
  rcases parts x with ⟨q, rfl⟩ | ⟨z, rfl⟩
  · exact Sum.Lex.inl_lt_inr q _
  exact Sum.Lex.inr_lt_inr_iff.mpr (toLex_lt_toLex.mpr
    (.inl ((hb (mem_image_of_mem _ hx)).trans_lt (Order.lt_succ β))))

local instance : NoMinOrder Y := inferInstanceAs (NoMinOrder (ℚ ⊕ₗ LongRationalRay))

local instance : NoMaxOrder Y := by
  constructor
  intro x
  obtain ⟨α, hα⟩ := bounded (countable_singleton x)
  exact ⟨_, hα x rfl⟩

theorem slh : StronglyLocallyHomogeneousSpace Y := by
  have : DenselyOrdered Y := inferInstanceAs (DenselyOrdered (ℚ ⊕ₗ LongRationalRay))
  exact local_motions small

theorem not_separable : ¬SeparableSpace Y := by
  intro h
  obtain ⟨s, hs, hd⟩ := exists_countable_dense Y
  obtain ⟨α, hα⟩ := bounded hs
  obtain ⟨x, hx, hl⟩ := hd.exists_mem_open isOpen_Ioi
    (show (Ioi (marker α)).Nonempty from nonempty_Ioi)
  exact (hα x hx).asymm hl

theorem not_compact : ¬CompactSpace Y := by
  rw [IsUpper.compactSpace_iff]
  rintro (he | ⟨x, hx⟩)
  · exact he.false (left 0)
  obtain ⟨y, hy⟩ := exists_lt x
  exact hy.not_ge (hx y)

theorem not_t1 : ¬T1Space Y := by
  intro h
  obtain ⟨x, hx⟩ := exists_lt (left 0)
  exact hx.ne' (specializes_iff_eq.mp (IsUpper.specializes_iff.mpr hx.le))

theorem fixed : HomeomorphismFixedPointProperty Y := by
  refine ⟨fun h ↦ ?_⟩
  have step' (α : OmegaOne) : ∃ β, α < β ∧ ∀ z < marker α,
      h z < marker β ∧ h.symm z < marker β := by
    have hc := small (marker α)
    obtain ⟨β, hb⟩ := bounded (((hc.image h).union (hc.image h.symm)).insert (marker α))
    refine ⟨β, strict.lt_iff_lt.mp (hb _ (mem_insert _ _)), fun z hz ↦ ?_⟩
    exact ⟨hb _ (mem_insert_of_mem _ (.inl (mem_image_of_mem _ hz))),
      hb _ (mem_insert_of_mem _ (.inr (mem_image_of_mem _ hz)))⟩
  choose f hf hg using step'
  let a : ℕ → OmegaOne := fun n ↦ Nat.rec ⊥ (fun _ d ↦ f d) n
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ hf (a n)
  have hb := OmegaOne.bddAbove_of_countable (countable_range a)
  let p := marker (⨆ n, a n)
  have hlt (n : ℕ) : marker (a n) < p :=
    strict ((hf (a n)).trans_le (le_ciSup hb (n + 1)))
  have hpres (z : Y) (hz : z < p) : h z < p ∧ h.symm z < p := by
    have hex : ∃ n, z < marker (a n) := by
      rcases parts z with ⟨q, rfl⟩ | ⟨v, rfl⟩
      · exact ⟨0, Sum.Lex.inl_lt_inr q _⟩
      have ht : Tendsto (fun n ↦ embOmegaOne (a n)) atTop (𝓝 (embOmegaOne (⨆ n, a n))) :=
        isEmbedding_embOmegaOne.continuous.continuousAt.tendsto.comp
          (tendsto_atTop_ciSup ha.monotone hb)
      have hv : v < embOmegaOne (⨆ n, a n) := Sum.Lex.inr_lt_inr_iff.mp hz
      obtain ⟨n, hn⟩ := (ht.eventually (Ioi_mem_nhds hv)).exists
      exact ⟨n, Sum.Lex.inr_lt_inr_iff.mpr hn⟩
    obtain ⟨n, hn⟩ := hex
    obtain ⟨h₁, h₂⟩ := hg (a n) z hn
    exact ⟨h₁.trans (hlt (n + 1)), h₂.trans (hlt (n + 1))⟩
  refine ⟨p, le_antisymm (le_of_not_gt fun hh ↦ ?_) (le_of_not_gt fun hh ↦ ?_)⟩
  · have hle : h.symm p ≤ p := by
      simpa using IsUpper.specializes_iff.mp
        ((IsUpper.specializes_iff.mpr hh.le).map h.symm.continuous)
    have hne : h.symm p ≠ p := fun he ↦ hh.ne (h.symm_apply_eq.mp he)
    simpa using (hpres _ (hle.lt_of_ne hne)).1
  · simpa using (hpres _ hh).2

theorem bad : ¬CompactOpenHomeoGroup Y := by
  let g : Y ≃o Y := OrderIso.sumLexCongr (OrderIso.addRight (1 : ℚ)) (OrderIso.refl _)
  refine failure g ?_ (x := left 0) (Sum.Lex.inl_lt_inl_iff.mpr (lt_add_one (0 : ℚ)))
  intro y
  rcases parts y with ⟨q, rfl⟩ | ⟨z, rfl⟩
  · exact (Sum.Lex.inl_lt_inl_iff.mpr (lt_add_one q)).le
  exact le_rfl

end WithLimits

end TopologyByExample.UpperRationalRay
