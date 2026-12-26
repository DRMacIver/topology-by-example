/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.TinyBundle003
public import Mathlib.SetTheory.Cardinal.SchroederBernstein
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# The range of a selection in Novák's construction

Let `P` be a set of nonprincipal ultrafilters on `ℕ` which is disjoint from its image under the
involution of Novák's construction. If distinct points of `P` can be assigned to the countably
infinite sets of the enumeration, each eligible for its set, then `P` is the range of a selection.
Conversely each point `z` of `P` is eligible for the set consisting of the principal ultrafilters
and the image of `z`, and the relational form of the Schröder–Bernstein theorem applies.

We also carry out a recursion of length `2 ^ 𝔠` which adds countably many points at each stage and
keeps a relation between all pairs of points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal
open TopologyByExample.NovakAccumulation TopologyByExample.NovakInvolution

namespace TopologyByExample.OpenProblems.Resolved.NovakMatching

/-- The stages of the recursion. -/
abbrev Stage : Type := NovakRecursion.Index κ

/-- The image of a nonprincipal ultrafilter under the involution is nonprincipal. -/
theorem extension_notMem_principals {u : Ultrafilter ℕ} (h : u ∉ principals) :
    extension u ∉ principals := by
  rintro ⟨n, hn⟩
  exact h ⟨swap n, by rw [← extension_pure, hn, extension_involutive]⟩

/-- A set of nonprincipal ultrafilters disjoint from its image is the range of a selection when
distinct eligible points can be chosen in it. -/
theorem exists_selection {P : Set (Ultrafilter ℕ)} (hP : ∀ p ∈ P, p ∉ principals)
    (hd : ∀ p ∈ P, ∀ q ∈ P, p ≠ extension q) {f : Stage → Ultrafilter ℕ}
    (hf : Function.Injective f) (hfP : ∀ a, f a ∈ P) (he : ∀ a, f a ∈ eligible (enumeration a)) :
    ∃ g, Cardinals.Standard.NovakSelection g ∧ range g = P := by
  let e : P → Stage := fun p ↦ enumeration.symm
    (adjoin ⟨extension p.val, extension_notMem_principals (hP _ p.property)⟩)
  have hinj : Function.Injective e := by
    intro p q h
    have h1 := congrArg Subtype.val (adjoin_injective (enumeration.symm.injective h))
    exact Subtype.ext (extension_involutive.injective h1)
  have hmem (p : P) : p.val ∈ eligible (enumeration (e p)) := by
    have h1 : (enumeration (e p)).val = insert (extension p.val) principals := by
      simp only [e, Equiv.apply_symm_apply]
      rfl
    refine ⟨?_, ?_⟩
    · rw [h1]
      exact closure_mono (subset_insert _ _) (denseRange_pure p.val)
    · rw [h1]
      rintro ((h | h) | h)
      · exact extension_ne _ h.symm
      · exact hP _ p.property h
      · exact hP _ p.property h
  obtain ⟨g, hg, hge⟩ := Function.Embedding.schroeder_bernstein_of_rel
    (f := fun a ↦ (⟨f a, hfP a⟩ : P)) (fun a b h ↦ hf (congrArg Subtype.val h)) hinj
    (fun a p ↦ p.val ∈ eligible (enumeration a)) he hmem
  refine ⟨fun a ↦ (g a).val, ⟨Subtype.val_injective.comp hg.1, hge, ?_⟩, ?_⟩
  · refine disjoint_left.mpr ?_
    rintro _ ⟨a, rfl⟩ ⟨_, ⟨b, rfl⟩, h⟩
    exact hd _ (g a).property _ (g b).property h.symm
  · ext p
    constructor
    · rintro ⟨a, rfl⟩
      exact (g a).property
    · intro hp
      obtain ⟨a, ha⟩ := hg.2 ⟨p, hp⟩
      exact ⟨a, congrArg Subtype.val ha⟩

section Recursion

variable {X : Type} {rel : X → X → Prop} {B : Set X} {Req : Stage → Set X → Set X → Prop}

/-- The points available before a stage. -/
def before (B : Set X) (Z : Stage → Set X) (a : Stage) : Set X := B ∪ ⋃ b ∈ Iio a, Z b

/-- The points added at an earlier stage are available. -/
theorem mem_before {Z : Stage → Set X} {a b : Stage} (h : b < a) {x : X} (hx : x ∈ Z b) :
    x ∈ before B Z a := Or.inr (mem_biUnion (mem_Iio.mpr h) hx)

/-- Fewer than `2 ^ 𝔠` points are available at each stage. -/
theorem mk_before_lt (hB : #B < κ) {Z : Stage → Set X} (hZ : ∀ a, (Z a).Countable) (a : Stage) :
    #(before B Z a) < κ := by
  refine (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_kappa.le hB ?_)
  rw [biUnion_eq_iUnion]
  refine (mk_iUnion_le _).trans_lt ?_
  refine mul_lt_of_lt aleph0_lt_kappa.le (NovakRecursion.cardinal_initial κ a) ?_
  refine (ciSup_le' fun b ↦ ?_).trans_lt aleph0_lt_kappa
  exact le_aleph0_iff_set_countable.mpr (hZ _)

/-- **Recursion of length `2 ^ 𝔠`.** If a set of fewer than `2 ^ 𝔠` related points can always be
enlarged by countably many points so as to meet the requirement of a stage, then all the
requirements can be met in turn. -/
theorem exists_stages (hB : #B < κ) (hrel : ∀ x ∈ B, ∀ y ∈ B, rel x y)
    (hstep : ∀ a R, B ⊆ R → #R < κ → (∀ x ∈ R, ∀ y ∈ R, rel x y) → ∃ Z : Set X, Z.Countable ∧
      (∀ x ∈ R ∪ Z, ∀ y ∈ R ∪ Z, rel x y) ∧ Req a R Z) :
    ∃ Z : Stage → Set X, (∀ a, Req a (before B Z a) (Z a)) ∧
      ∀ x ∈ B ∪ ⋃ a, Z a, ∀ y ∈ B ∪ ⋃ a, Z a, rel x y := by
  classical
  let next (a : Stage) (R : Set X) : Set X :=
    if h : ∃ Z : Set X, Z.Countable ∧ (∀ x ∈ R ∪ Z, ∀ y ∈ R ∪ Z, rel x y) ∧ Req a R Z
      then h.choose else ∅
  let Z : Stage → Set X :=
    wellFounded_lt.fix fun a old ↦ next a (B ∪ ⋃ (b : Stage) (h : b ∈ Iio a), old b h)
  have hZ (a : Stage) : Z a = next a (before B Z a) := wellFounded_lt.fix_eq _ a
  have hc (a : Stage) : (Z a).Countable := by
    rw [hZ]
    by_cases h : ∃ Y : Set X, Y.Countable ∧
        (∀ x ∈ before B Z a ∪ Y, ∀ y ∈ before B Z a ∪ Y, rel x y) ∧ Req a (before B Z a) Y
    · simp only [next, dite_eq_left h]
      exact h.choose_spec.1
    · simp only [next, dite_eq_right h, countable_empty]
  have key (a : Stage) : (∀ x ∈ before B Z a ∪ Z a, ∀ y ∈ before B Z a ∪ Z a, rel x y) ∧
      Req a (before B Z a) (Z a) := by
    induction a using WellFoundedLT.induction with | ind a ih
    have h1 : ∀ x ∈ before B Z a, ∀ y ∈ before B Z a, rel x y := by
      have hup {b c : Stage} (hbc : b ≤ c) {x : X} (hx : x ∈ Z b) : x ∈ before B Z c ∪ Z c := by
        rcases hbc.eq_or_lt with rfl | h
        · exact Or.inr hx
        · exact Or.inl (Or.inr (mem_biUnion h hx))
      rintro x (hx | hx) y (hy | hy)
      · exact hrel x hx y hy
      · obtain ⟨c, hc, hy⟩ := mem_iUnion₂.mp hy
        exact (ih c hc).1 x (Or.inl (Or.inl hx)) y (Or.inr hy)
      · obtain ⟨b, hb, hx⟩ := mem_iUnion₂.mp hx
        exact (ih b hb).1 x (Or.inr hx) y (Or.inl (Or.inl hy))
      · obtain ⟨b, hb, hx⟩ := mem_iUnion₂.mp hx
        obtain ⟨c, hc, hy⟩ := mem_iUnion₂.mp hy
        rcases le_total b c with h | h
        · exact (ih c hc).1 x (hup h hx) y (Or.inr hy)
        · exact (ih b hb).1 x (Or.inr hx) y (hup h hy)
    have h := hstep a (before B Z a) subset_union_left (mk_before_lt hB hc a) h1
    have h2 : next a (before B Z a) = h.choose := dite_eq_left h
    rw [hZ a, h2]
    exact h.choose_spec.2
  refine ⟨Z, fun a ↦ (key a).2, ?_⟩
  have hup {b c : Stage} (hbc : b ≤ c) {x : X} (hx : x ∈ Z b) : x ∈ before B Z c ∪ Z c := by
    rcases hbc.eq_or_lt with rfl | h
    · exact Or.inr hx
    · exact Or.inl (Or.inr (mem_biUnion h hx))
  rintro x (hx | hx) y (hy | hy)
  · exact hrel x hx y hy
  · obtain ⟨c, hy⟩ := mem_iUnion.mp hy
    exact (key c).1 x (Or.inl (Or.inl hx)) y (Or.inr hy)
  · obtain ⟨b, hx⟩ := mem_iUnion.mp hx
    exact (key b).1 x (Or.inr hx) y (Or.inl (Or.inl hy))
  · obtain ⟨b, hx⟩ := mem_iUnion.mp hx
    obtain ⟨c, hy⟩ := mem_iUnion.mp hy
    rcases le_total b c with h | h
    · exact (key c).1 x (hup h hx) y (Or.inr hy)
    · exact (key b).1 x (Or.inr hx) y (hup h hy)

end Recursion

/-- Every countable set of stages is bounded. -/
theorem exists_forall_lt {ι : Type} [Countable ι] (f : ι → Stage) : ∃ a, ∀ i, f i < a := by
  have h : ¬ IsCofinal (range f) := by
    intro h
    have h1 := Order.cof_le h
    have h2 : Order.cof Stage = κ.ord.cof := by
      rw [← Ordinal.cof_type, Ordinal.type_toType]
    have h3 : continuum < κ.ord.cof := lt_cof_ord_power aleph0_le_continuum one_lt_two
    have h4 : #(range f) ≤ ℵ₀ := le_aleph0_iff_set_countable.mpr (countable_range f)
    exact ((h3.trans_eq h2.symm).trans_le (h1.trans h4)).not_ge aleph0_le_continuum
  obtain ⟨a, ha⟩ := not_isCofinal_iff.mp h
  exact ⟨a, fun i ↦ ha _ (mem_range_self i)⟩

/-- A listing in which each of at most `2 ^ 𝔠` objects occurs after every stage. -/
theorem exists_listing {T : Type} [Nonempty T] (hT : #T ≤ κ) :
    ∃ e : Stage → T, ∀ t a, ∃ b, a < b ∧ e b = t := by
  have hS : #Stage = κ := mk_ord_toType κ
  obtain ⟨φ⟩ : Nonempty (T × Stage ↪ Stage) := by
    rw [← Cardinal.le_def, mk_prod, lift_id, lift_id, hS]
    exact (mul_le_mul_left hT κ).trans (mul_eq_self aleph0_lt_kappa.le).le
  classical
  obtain ⟨t₀⟩ := ‹Nonempty T›
  let e : Stage → T := fun b ↦ if h : ∃ p, φ p = b then h.choose.1 else t₀
  have he (p : T × Stage) : e (φ p) = p.1 := by
    have h : ∃ q, φ q = φ p := ⟨p, rfl⟩
    have h1 : e (φ p) = h.choose.1 := dite_eq_left h
    rw [h1, φ.injective h.choose_spec]
  refine ⟨e, fun t a ↦ ?_⟩
  by_contra! h
  have h1 (b : Stage) : φ (t, b) ≤ a := le_of_not_gt fun hab ↦ h _ hab (he _)
  have h2 : #Stage ≤ #(Iic a) := mk_le_of_injective (f := fun b ↦ (⟨φ (t, b), h1 b⟩ : Iic a))
    fun b c hbc ↦ congrArg Prod.snd (φ.injective (congrArg Subtype.val hbc))
  have h3 : #(Iic a) < κ := by
    rw [← Iio_union_right]
    refine (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_kappa.le
      (NovakRecursion.cardinal_initial κ a) ?_)
    rw [mk_singleton]
    exact one_lt_aleph0.trans aleph0_lt_kappa
  exact (h2.trans_lt h3).ne hS

end TopologyByExample.OpenProblems.Resolved.NovakMatching
