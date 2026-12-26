/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Theorems.TinyBundle047

/-!
# The open colouring axiom at `ℵ₁` and the bounding number

Todorčević's Open Colouring Axiom for sets of reals of size `ℵ₁` implies `ℵ₁ < 𝔟`. The theorem is
due to Todorčević (*Partition Problems in Topology*, Chapter 8).

If `𝔟 = ℵ₁`, take an unbounded family `f α`, `α < ω₁`, of increasing functions, strictly increasing
modulo finite sets. Colour a pair open when the two functions are incomparable in the pointwise
order. An uncountable set of pairwise comparable functions is increasing at every coordinate, hence
bounded at every coordinate. An uncountable set of pairwise incomparable functions is impossible
too: let `g` be a member of the family above a countable dense part `D`, and pass to uncountably
many `h` with `g k ≤ h k` for all `k ≥ n` and with one restriction to `n`. At the first coordinate
`m` at which these `h` are unbounded, some `d ∈ D` agrees with uncountably many of them below `m`,
and a member with a large value at `m` is pointwise above `d`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set

namespace TopologyByExample

open CardinalCharacteristics

namespace OpenColouringBounding

variable {f : OmegaOne → ℕ → ℕ}

/-- An uncountable set of countable ordinals is cofinal. -/
private theorem exists_gt_of_uncountable {Z : Set OmegaOne} (hZ : ¬Z.Countable) (a : OmegaOne) :
    ∃ b ∈ Z, a < b := by
  by_contra! h
  exact hZ ((OmegaOne.countable_Iic a).mono fun b hb ↦ h b hb)

/-- An uncountable part of an unbounded scale is not bounded at every coordinate. -/
private theorem exists_unbounded_coordinate
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) (hu : IsUnbounded (range f))
    {Z : Set OmegaOne} (hZ : ¬Z.Countable) : ∃ m, ∀ k, ∃ a ∈ Z, k < f a m := by
  by_contra! h
  choose g hg using h
  refine hu ⟨g, ?_⟩
  rintro _ ⟨a, rfl⟩
  obtain ⟨b, hb, hab⟩ := exists_gt_of_uncountable hZ a
  exact (hi a b hab).mono fun n hn ↦ hn.le.trans (hg n b hb)

/-- An uncountable part of an unbounded scale contains two incomparable functions. -/
private theorem exists_incomparable
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) (hu : IsUnbounded (range f))
    {Z : Set OmegaOne} (hZ : ¬Z.Countable) :
    ∃ a ∈ Z, ∃ b ∈ Z, a < b ∧ ¬f a ≤ f b := by
  by_contra! h
  obtain ⟨m, hm⟩ := exists_unbounded_coordinate hi hu hZ
  choose a ha hk using hm
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  obtain ⟨b, hb, hcb⟩ := exists_gt_of_uncountable hZ c
  have hab : a (f b m) < b := (hc (mem_range_self _)).trans_lt hcb
  exact (hk (f b m)).not_ge (h _ (ha _) b hb hab m)

/-- An uncountable part of an unbounded scale of increasing functions contains two comparable
functions. -/
private theorem exists_comparable (hm : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) (hu : IsUnbounded (range f))
    {Z : Set OmegaOne} (hZ : ¬Z.Countable) : ∃ a ∈ Z, ∃ b ∈ Z, a < b ∧ f a ≤ f b := by
  classical
  -- A countable set of indices realising all restrictions of members to initial segments.
  let r (n : ℕ) (a : OmegaOne) : Fin n → ℕ := fun i ↦ f a i
  have hD (p : Σ n, Fin n → ℕ) : ∃ d, p.2 ∈ r p.1 '' Z → d ∈ Z ∧ r p.1 d = p.2 := by
    by_cases hp : p.2 ∈ r p.1 '' Z
    · obtain ⟨d, hd⟩ := hp
      exact ⟨d, fun _ ↦ hd⟩
    · exact ⟨Classical.choice inferInstance, fun h ↦ (hp h).elim⟩
  choose d hd using hD
  obtain ⟨e, he⟩ := OmegaOne.bddAbove_of_countable (countable_range d)
  -- Uncountably many members are above `f e` from `n` on, with one restriction to `n`.
  let P (p : Σ n, Fin n → ℕ) : Set OmegaOne :=
    {a ∈ Z | e < a ∧ (∀ k ≥ p.1, f e k < f a k) ∧ r p.1 a = p.2}
  obtain ⟨p, hp⟩ : ∃ p, ¬(P p).Countable := by
    by_contra! h
    refine hZ (((countable_iUnion h).union (OmegaOne.countable_Iic e)).mono fun a ha ↦ ?_)
    by_cases hea : e < a
    · obtain ⟨n, hn⟩ := eventually_atTop.mp (hi e a hea)
      exact Or.inl (mem_iUnion.mpr ⟨⟨n, r n a⟩, ha, hea, hn, rfl⟩)
    · exact Or.inr (not_lt.mp hea)
  -- The first coordinate at which they are unbounded.
  have hex := exists_unbounded_coordinate hi hu hp
  let m := Nat.find hex
  have hmu : ∀ k, ∃ a ∈ P p, k < f a m := Nat.find_spec hex
  have hnm : p.1 ≤ m := by
    by_contra! h
    obtain ⟨a, ha, hka⟩ := hmu (p.2 ⟨m, h⟩)
    exact hka.ne (congrFun ha.2.2.2 ⟨m, h⟩).symm
  have hb : ∀ i : Fin m, ∃ k, ∀ a ∈ P p, f a i ≤ k := fun i ↦ by
    simpa only [not_forall, not_exists, not_and, not_lt] using Nat.find_min hex i.isLt
  choose B hB using hb
  -- One restriction to `m` is shared by members unbounded at `m`.
  obtain ⟨s, hs⟩ : ∃ s : Fin m → ℕ, ∀ k, ∃ a ∈ P p, r m a = s ∧ k < f a m := by
    by_contra! h
    choose K hK using h
    let S : Finset (Fin m → ℕ) := Fintype.piFinset fun i ↦ Finset.range (B i + 1)
    obtain ⟨a, ha, hka⟩ := hmu (S.sup K)
    have haS : r m a ∈ S := Fintype.mem_piFinset.mpr fun i ↦
      Finset.mem_range.mpr (Nat.lt_succ_of_le (hB i a ha))
    exact hka.not_ge ((hK _ a ha rfl).trans (Finset.le_sup haS))
  obtain ⟨a₀, ha₀, has, -⟩ := hs 0
  obtain ⟨hdZ, hds⟩ := hd ⟨m, s⟩ ⟨a₀, ha₀.1, has⟩
  let c := d ⟨m, s⟩
  have hce : c ≤ e := he (mem_range_self _)
  obtain ⟨l, hl⟩ : ∃ l, ∀ k ≥ l, f c k ≤ f e k := by
    rcases hce.eq_or_lt with h | h
    · exact ⟨0, fun k _ ↦ (congrArg (f · k) h).le⟩
    · exact eventually_atTop.mp ((hi c e h).mono fun _ h ↦ h.le)
  obtain ⟨a, ha, hra, hla⟩ := hs (f c l)
  refine ⟨c, hdZ, a, ha.1, hce.trans_lt ha.2.1, fun k ↦ ?_⟩
  rcases lt_or_ge k m with hk | hk
  · exact (congrFun (hds.trans hra.symm) ⟨k, hk⟩).le
  rcases le_total k l with hkl | hkl
  · exact ((hm c).monotone hkl).trans (hla.le.trans ((hm a).monotone hk))
  · exact (hl k hkl).trans (ha.2.2.1 k (hnm.trans hk)).le

end OpenColouringBounding

open OpenColouringBounding in
/-- Todorčević's theorem: the open colouring axiom for sets of reals of size `ℵ₁` implies
`ℵ₁ < 𝔟`. -/
theorem aleph_one_lt_boundingNumber_of_ocaAleph1 (h : SetTheory.OCAAleph1) :
    ℵ₁ < boundingNumber := by
  refine aleph_one_le_boundingNumber.lt_of_ne fun hb ↦ ?_
  obtain ⟨f, hm, hi, hu⟩ := exists_omegaOne_bounding_scale hb.symm
  have hne {a b : OmegaOne} (hab : a < b) : ¬f b ≤ f a := fun hle ↦
    ((hi a b hab).exists).elim fun n hn ↦ hn.not_ge (hle n)
  have hinj : Function.Injective f := fun a b he ↦ by
    rcases lt_trichotomy a b with hab | hab | hab
    · exact (hne hab he.ge).elim
    · exact hab
    · exact (hne hab he.le).elim
  let U : Set ((ℕ → ℕ) × (ℕ → ℕ)) := {p | ∃ n, p.1 n < p.2 n}
  have hU : IsOpen U := by
    simp only [U, ofPred_exists]
    exact isOpen_iUnion fun n ↦ isOpen_lt ((continuous_apply n).comp continuous_fst)
      ((continuous_apply n).comp continuous_snd)
  have huncountable {S : Set (ℕ → ℕ)} (hS : ¬(S ∩ range f).Countable) :
      ¬(f ⁻¹' S).Countable := fun hc ↦ hS (by
    rw [← image_preimage_eq_inter_range]
    exact hc.image f)
  rcases h (range f) (mk_range_le.trans OrdinalCardinalities.omegaOne.le) (U ∩ Prod.swap ⁻¹' U)
      (hU.inter (hU.preimage continuous_swap)) (fun x y hxy ↦ ⟨hxy.2, hxy.1⟩) with
    ⟨H, hHX, hH, hhom⟩ | ⟨C, hcov, hhom⟩
  · obtain ⟨a, ha, b, hb, hab, hle⟩ :=
      exists_comparable hm hi hu (huncountable (inter_eq_left.mpr hHX ▸ hH))
    obtain ⟨n, hn⟩ := (hhom (f a) ha (f b) hb (hinj.ne hab.ne)).2
    exact hn.not_ge (hle n)
  · obtain ⟨n, hn⟩ : ∃ n, ¬(C n ∩ range f).Countable := by
      by_contra! hc
      have hr : (range f).Countable := (countable_iUnion hc).mono fun x hx ↦ by
        obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov hx)
        exact mem_iUnion.mpr ⟨n, hn, hx⟩
      exact not_countable_univ (preimage_range f ▸ hr.preimage hinj)
    obtain ⟨a, ha, b, hb, hab, hle⟩ := exists_incomparable hi hu (huncountable hn)
    refine hhom n (f a) ha (f b) hb (hinj.ne hab.ne) ⟨?_, ?_⟩
    · exact (hi a b hab).exists
    · simpa only [Pi.le_def, not_forall, not_le] using! hle

/-- The open colouring axiom at `ℵ₁` refutes the continuum hypothesis. -/
theorem aleph_one_lt_continuum_of_ocaAleph1 (h : SetTheory.OCAAleph1) :
    ℵ₁ < continuum.{0} :=
  (aleph_one_lt_boundingNumber_of_ocaAleph1 h).trans_le boundingNumber_le_continuum

end TopologyByExample
