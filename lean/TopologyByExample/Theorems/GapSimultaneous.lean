/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GapFilterScale
public import TopologyByExample.Theorems.GapThinning
import Mathlib.Order.Filter.Finite
import Mathlib.Order.Interval.Finset.Nat

/-!
# Simultaneous thinning of positive approximations

The set and the subsequence are common to every sequence. The time
at which containment begins may vary with the sequence. For the scale
filter choose one increasing bound g on the convergence times and on
the cutoffs for a pseudointersection. A gap from m through g (g m)
then combines both estimates at the common index g m.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.GapFilter

open CardinalCharacteristics
open scoped Cardinal

/-- A common lower set and a common subsequence work eventually for
each sequence approaching the same filter member. -/
def Simultaneous (F : Filter ℕ) (ι : Type) : Prop :=
  ∀ B ∈ F, ∀ A : ι → ℕ → Set ℕ, (∀ i n, A i n ∈ F) →
    (∀ i, ∀ k ∈ B, ∀ᶠ n in atTop, k ∈ A i n) →
    ∃ C ∈ F, ∃ j : ℕ → ℕ, StrictMono j ∧ ∀ i, ∀ᶠ m in atTop, C ⊆ A i (j m)

section

variable {F : Filter ℕ} {B : BoundingIndex → Set ℕ}

/-- A base decreasing modulo finite sets along the initial ordinal of 𝔟 supplies
pseudointersections in the filter for every family of size less than 𝔟. -/
theorem pseudo_of_scale_of_cardinal_lt (hb : ∀ a, B a ∈ F)
    (hd : ∀ a b, a ≤ b → ∀ᶠ n in atTop, n ∈ B b → n ∈ B a)
    (hc : ∀ A ∈ F, ∃ a, ∀ᶠ n in atTop, n ∈ B a → n ∈ A)
    {ι : Type} (hi : #ι < boundingNumber) (A : ι → Set ℕ) (hA : ∀ i, A i ∈ F) :
    ∃ C ∈ F, ∀ i, ∀ᶠ m in atTop, m ∈ C → m ∈ A i := by
  choose f hf using fun i ↦ hc (A i) (hA i)
  have hs : #(range f) < Order.cof BoundingIndex := by
    unfold BoundingIndex
    rw [Ordinal.cof_toType]
    exact Cardinal.mk_range_le.trans_lt (hi.trans_le isRegular_boundingNumber.le_cof_ord)
  have hn : ¬ IsCofinal (range f) := fun h ↦ hs.not_ge (Order.cof_le h)
  obtain ⟨a, ha⟩ := not_isCofinal_iff.mp hn
  refine ⟨B a, hb a, fun i ↦ ?_⟩
  filter_upwards [hd (f i) a (ha _ (mem_range_self i)).le, hf i] with m h h' hm
  exact h' (h hm)

/-- In particular every sequence of filter members has a pseudointersection in the filter. -/
theorem pseudo_of_scale (hb : ∀ a, B a ∈ F)
    (hd : ∀ a b, a ≤ b → ∀ᶠ n in atTop, n ∈ B b → n ∈ B a)
    (hc : ∀ A ∈ F, ∃ a, ∀ᶠ n in atTop, n ∈ B a → n ∈ A) :
    ∀ A : ℕ → Set ℕ, (∀ n, A n ∈ F) → ∃ C ∈ F, ∀ n, ∀ᶠ m in atTop, m ∈ C → m ∈ A n :=
  pseudo_of_scale_of_cardinal_lt hb hd hc (Cardinal.mk_nat.trans_lt aleph0_lt_boundingNumber)

end

/-- A decreasing base modulo finite sets of length 𝔟 and the gap property
give simultaneous thinning for every family of size less than 𝔟. -/
theorem simultaneous_of_scale {F : Filter ℕ} {B : BoundingIndex → Set ℕ}
    (hb : ∀ a, B a ∈ F)
    (hd : ∀ a b, a ≤ b → ∀ᶠ n in atTop, n ∈ B b → n ∈ B a)
    (hc : ∀ A ∈ F, ∃ a, ∀ᶠ n in atTop, n ∈ B a → n ∈ A) (hg : Gaps F)
    {ι : Type} (hι : #ι < boundingNumber) : Simultaneous F ι := by
  intro D hD A hA hpos
  have hprod : #(ι × ℕ) < boundingNumber := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_nat]
    exact Cardinal.mul_lt_of_lt aleph0_lt_boundingNumber.le hι aleph0_lt_boundingNumber
  obtain ⟨C, hC, hp⟩ := pseudo_of_scale_of_cardinal_lt hb hd hc hprod
    (fun p ↦ A p.1 p.2) (fun p ↦ hA p.1 p.2)
  have control (i : ι) (m : ℕ) : ∀ᶠ n in atTop,
      (∀ k ∈ Iio m, k ∈ D → k ∈ A i n) ∧ (n ∈ C → n ∈ A i m) := by
    refine Eventually.and ?_ (hp (i, m))
    refine (eventually_all_finite (finite_Iio m)).mpr fun k _ ↦ ?_
    by_cases hk : k ∈ D
    · exact (hpos i k hk).mono fun _ h _ ↦ h
    exact Eventually.of_forall fun _ h ↦ (hk h).elim
  choose t ht using fun i m ↦ eventually_atTop.mp (control i m)
  obtain ⟨f, hf⟩ := isEventuallyBounded_of_cardinal_lt
    (F := range t) (Cardinal.mk_range_le.trans_lt hι)
  obtain ⟨g, hmono, hfg⟩ := exists_strictMono_majorant f
  have he (i : ι) : ∀ᶠ m in atTop, t i m ≤ g m := by
    filter_upwards [hf _ (mem_range_self i)] with m hm
    exact hm.trans (hfg m)
  obtain ⟨E, hE, hgap⟩ := hg (fun m ↦ g (g m))
  obtain ⟨φ, hφ, hdis⟩ := extraction_of_frequently_atTop (frequently_atTop.mpr hgap)
  refine ⟨D ∩ C ∩ E, inter_mem (inter_mem hD hC) hE, g ∘ φ, hmono.comp hφ, fun i ↦ ?_⟩
  filter_upwards [hφ.tendsto_atTop.eventually (he i),
    (hmono.comp hφ).tendsto_atTop.eventually (he i)] with n hn hn'
  rintro k ⟨⟨hkD, hkC⟩, hkE⟩
  rcases lt_or_ge k (φ n) with hlt | hle
  · exact (ht i (φ n) _ hn).1 k hlt hkD
  have hlarge : g (g (φ n)) < k :=
    lt_of_not_ge fun h ↦ disjoint_left.mp (hdis n) hkE ⟨hle, h⟩
  exact (ht i (g (φ n)) k (hn'.trans hlarge.le)).2 hkC

/-- No proper filter containing the cofinite sets admits simultaneous
thinning for a family indexed by a set of size at least 𝔟. -/
theorem lt_bounding_of_simultaneous {F : Filter ℕ} {ι : Type}
    (hf : CofiniteBasis F) (hs : Simultaneous F ι) : #ι < boundingNumber := by
  by_contra! h
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (cardinal_boundingIndex.trans_le h)
  obtain ⟨f, hm, _, hu⟩ := exists_bounding_scale
  let u := Function.extend e f (fun _ ↦ 0)
  have he (a : BoundingIndex) : u (e a) = f a := e.injective.extend_apply _ _ a
  obtain ⟨C, hc, j, hj, hsub⟩ := hs univ univ_mem (fun i n ↦ (Icc n (u i n))ᶜ)
    (fun _ _ ↦ hf.2 (finite_Icc _ _).compl_mem_cofinite)
    (fun _ k _ ↦ (eventually_gt_atTop k).mono fun _ hn h ↦ hn.not_ge h.1)
  have : F.NeBot := hf.1
  have hex (m : ℕ) : ∃ t ∈ C, j m ≤ t := by
    have ht : Ici (j m) ∈ F := hf.2 (by rw [Nat.cofinite_eq_atTop]; exact Ici_mem_atTop _)
    exact Filter.nonempty_of_mem (inter_mem hc ht)
  choose g hg hge using hex
  apply hu
  refine ⟨g, ?_⟩
  rintro _ ⟨a, rfl⟩
  filter_upwards [hsub (e a)] with m hC
  rw [he] at hC
  have hlt : f a (j m) < g m := lt_of_not_ge fun h ↦ hC (hg m) ⟨hge m, h⟩
  exact ((hm a).monotone (hj.id_le m)).trans hlt.le

/-- Below the dominating number, a single Menger filter admits simultaneous
thinning for precisely the families of size less than the bounding number. -/
theorem exists_sharp_thinning (h : boundingNumber < dominatingNumber) :
    ∃ F : Filter ℕ, CofiniteBasis F ∧ Gaps F ∧ Menger F ∧ Thinning F ∧
      ∀ ι : Type, Simultaneous F ι ↔ #ι < boundingNumber := by
  obtain ⟨F, hf, hg, hm, B, hb, hd, hc⟩ := exists_menger_filter_with_scale h
  have hp : HasPseudointersections F := pseudo_of_scale hb hd hc
  exact ⟨F, hf, hg, hm, hp.thinning hg, fun _ ↦
    ⟨lt_bounding_of_simultaneous hf, simultaneous_of_scale hb hd hc hg⟩⟩

end TopologyByExample.GapFilter
