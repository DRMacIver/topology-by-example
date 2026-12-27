/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.OpenProblems.Resolved.CutPointOrder
import TopologyByExample.OpenProblems.Resolved.Filtrations
import TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart02
import TopologyByExample.Theorems.CountableDispersionSet
import Mathlib.Tactic

/-!
# Cut-point spaces with the countable chain condition under Martin's axiom

Martin's axiom for `ℵ₁` dense sets implies that every cut-point space with the countable chain
condition has a countable dispersion set, that is, a countable set with totally disconnected
complement.

Suppose not. Then there are pairs `(x α, y α)`, `α < ω₁`, of distinct closed points such that no
earlier point separates `x α` from `y α` in the order of the cut-point space. By Martin's axiom, an
uncountable subset of a preordered set with the countable chain condition has an uncountable subset
of pairwise compatible elements. Compatible points of the order are comparable, so we may assume
that the points `y α` form a chain. If uncountably many pairs are comparable, a second application,
to the open sets of the points between `x α` and `y α`, gives a decreasing sequence of length `ω₁`.
If uncountably many pairs are incomparable, then the points `x α` contain such a sequence. Neither
is possible in a space with the countable chain condition.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CutPointDispersion

variable {X : Type} [TopologicalSpace X] {p₀ : X} {c : Cuts p₀}

/-- The closed points ordered by the cuts, larger points being further from the base point. -/
def Order (c : Cuts p₀) : Type := c.Pt

/-- A closed point together with everything beyond it. -/
def beyond (c : Cuts p₀) (p : c.Pt) : Set X := insert p.val (c.B p)

instance : Preorder (Order c) where
  le p q := beyond c q ⊆ beyond c p
  le_refl p := Subset.refl (beyond c p)
  le_trans p q r h h' := Subset.trans (a := beyond c r) (b := beyond c q) h' h

open SetTheory in
/-- An uncountable family of closed points contains an uncountable family of pairwise comparable
points. -/
theorem exists_chain (hMA : MartinsAxiomKappa ℵ₁) (hX : Ccc X) {I : Type} {S : Set I}
    (hS : ¬ S.Countable) {w : I → c.Pt} (hw : InjOn w S) :
    ∃ E ⊆ S, ¬ E.Countable ∧ ∀ a ∈ E, ∀ b ∈ E, a ≠ b →
      (w a).val ∈ c.B (w b) ∨ (w b).val ∈ c.B (w a) := by
  have hccc : CCC (Order c) := fun A hA ↦ hX.countable (O := fun p : c.Pt ↦ c.B p)
    (fun p _ ↦ ⟨c.isOpen_B p, c.nonempty p⟩) fun p hp q hq hne ↦ disjoint_left.mpr fun x hx hx' ↦ by
      refine hA p hp q hq hne ?_
      rcases Cuts.comparable hne (Or.inr hx) (Or.inr hx') with h | h
      · have hsub : beyond c q ⊆ beyond c p := (Cuts.B_subset h).trans (subset_insert _ _)
        exact ⟨q, hsub, le_refl (α := Order c) q⟩
      · have hsub : beyond c p ⊆ beyond c q := (Cuts.B_subset h).trans (subset_insert _ _)
        exact ⟨p, le_refl (α := Order c) p, hsub⟩
  obtain ⟨B, hBS, hB, hcomp⟩ := Solutions.AgySetTheoryWave4Katowice.hasPropertyK_of_maAlephOne hMA
    (Order c) hccc (w '' S) fun h ↦ hS (countable_of_injective_of_countable_image hw h)
  refine ⟨S ∩ w ⁻¹' B, inter_subset_left, fun h ↦ hB ((h.image w).mono fun p hp ↦ ?_),
    fun a ha b hb hab ↦ ?_⟩
  · obtain ⟨a, ha, rfl⟩ := hBS hp
    exact ⟨a, ⟨ha, hp⟩, rfl⟩
  · obtain ⟨r, har, hbr⟩ := hcomp (w a) ha.2 (w b) hb.2
    exact (Cuts.comparable (fun h ↦ hab (hw ha.1 hb.1 h)) (har (Or.inl rfl))
      (hbr (Or.inl rfl))).symm

/-- A family of indices with nonempty open sets, larger indices having smaller sets. -/
def Family {I : Type} (E : Set I) (_ : I → Set X) : Type := E

/-- The set with a given index. -/
def Family.set {I : Type} {E : Set I} {O : I → Set X} (a : Family E O) : Set X :=
  O (Subtype.val (p := (· ∈ E)) a)

instance {I : Type} {E : Set I} {O : I → Set X} : Preorder (Family E O) where
  le a b := b.set ⊆ a.set
  le_refl a := Subset.refl a.set
  le_trans a b d h h' := Subset.trans (a := d.set) (b := b.set) h' h

open SetTheory in
/-- An uncountable family of nonempty open sets any two of which are disjoint or nested contains an
uncountable family of sets that meet each other. -/
theorem exists_linked (hMA : MartinsAxiomKappa ℵ₁) (hX : Ccc X) {I : Type} {E : Set I}
    (hE : ¬ E.Countable) {O : I → Set X} (hO : ∀ a ∈ E, IsOpen (O a) ∧ (O a).Nonempty)
    (hn : ∀ a ∈ E, ∀ b ∈ E, (O a ∩ O b).Nonempty → O a ⊆ O b ∨ O b ⊆ O a) :
    ∃ F ⊆ E, ¬ F.Countable ∧ ∀ a ∈ F, ∀ b ∈ F, (O a ∩ O b).Nonempty := by
  have hccc : CCC (Family E O) := fun A hA ↦ hX.countable (O := fun a : E ↦ O a.val)
    (fun a _ ↦ hO a.val a.property) fun a ha b hb hne ↦ by
      by_contra hd
      refine hA a ha b hb hne ?_
      rcases hn a.val a.property b.val b.property (not_disjoint_iff_nonempty_inter.mp hd) with h | h
      exacts [⟨a, le_refl (α := Family E O) a, h⟩, ⟨b, h, le_refl (α := Family E O) b⟩]
  obtain ⟨F, -, hF, hcomp⟩ := Solutions.AgySetTheoryWave4Katowice.hasPropertyK_of_maAlephOne hMA
    (Family E O) hccc univ fun h ↦ hE (countable_coe_iff.mp (countable_univ_iff.mp h))
  refine ⟨(Subtype.val : E → I) '' F, ?_, fun h ↦ hF ?_, ?_⟩
  · rintro _ ⟨a, _, rfl⟩
    exact a.property
  · exact countable_of_injective_of_countable_image (Subtype.val_injective.injOn) h
  · rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨r, har, hbr⟩ := hcomp a ha b hb
    obtain ⟨x, hx⟩ := (hO r.val r.property).2
    exact ⟨x, har hx, hbr hx⟩

section Sequence

variable [PreconnectedSpace X] {I : Type} [LinearOrder I] [WellFoundedLT I]

/-- The pair with index `a` is not separated by the points with smaller index. -/
structure Unseparated (S : Set I) (u v : I → c.Pt) : Prop where
  uu : ∀ a ∈ S, ∀ b ∈ S, b < a → u b ≠ u a
  uv : ∀ a ∈ S, ∀ b ∈ S, b < a → u b ≠ v a
  vu : ∀ a ∈ S, ∀ b ∈ S, b < a → v b ≠ u a
  vv : ∀ a ∈ S, ∀ b ∈ S, b < a → v b ≠ v a
  left : ∀ a ∈ S, ∀ b ∈ S, b < a → ((u a).val ∈ c.B (u b) ↔ (v a).val ∈ c.B (u b))
  right : ∀ a ∈ S, ∀ b ∈ S, b < a → ((u a).val ∈ c.B (v b) ↔ (v a).val ∈ c.B (v b))

omit [PreconnectedSpace X] [WellFoundedLT I] in
theorem Unseparated.mono {S S' : Set I} {u v : I → c.Pt} (h : Unseparated S u v) (hS : S' ⊆ S) :
    Unseparated S' u v :=
  ⟨fun a ha b hb ↦ h.uu a (hS ha) b (hS hb), fun a ha b hb ↦ h.uv a (hS ha) b (hS hb),
    fun a ha b hb ↦ h.vu a (hS ha) b (hS hb), fun a ha b hb ↦ h.vv a (hS ha) b (hS hb),
    fun a ha b hb ↦ h.left a (hS ha) b (hS hb), fun a ha b hb ↦ h.right a (hS ha) b (hS hb)⟩

omit [PreconnectedSpace X] [WellFoundedLT I] in
theorem Unseparated.swap {S : Set I} {u v : I → c.Pt} (h : Unseparated S u v) :
    Unseparated S v u :=
  ⟨h.vv, h.vu, h.uv, h.uu, fun a ha b hb hab ↦ (h.right a ha b hb hab).symm,
    fun a ha b hb hab ↦ (h.left a ha b hb hab).symm⟩

omit [PreconnectedSpace X] [WellFoundedLT I] in
theorem injOn_of_lt {S : Set I} {w : I → c.Pt} (h : ∀ a ∈ S, ∀ b ∈ S, b < a → w b ≠ w a) :
    InjOn w S := fun a ha b hb hab ↦ by
  by_contra hne
  rcases lt_or_gt_of_ne hne with h' | h'
  exacts [h b hb a ha h' hab, h a ha b hb h' hab.symm]

/-- Only countably many of the pairs are comparable. -/
theorem countable_of_comparable (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hX : Ccc X)
    (hI : ∀ a : I, (Iic a).Countable) {S : Set I} {u v : I → c.Pt} (h : Unseparated S u v)
    (huv : ∀ a ∈ S, (v a).val ∈ c.B (u a)) : S.Countable := by
  by_contra hS
  obtain ⟨E, hES, hE, hch⟩ := exists_chain hMA hX hS (injOn_of_lt h.vv)
  have key : ∀ a ∈ E, ∀ b ∈ E, b < a → Disjoint (c.gap (u a) (v a)) (c.gap (u b) (v b)) ∨
      (c.gap (u a) (v a) ⊆ c.gap (u b) (v b) ∧ (v b).val ∈ c.B (v a)) := by
    intro a ha b hb hab
    rcases hch a ha b hb hab.ne' with hv | hv
    · left
      have hu := (h.right a (hES ha) b (hES hb) hab).mpr hv
      exact disjoint_left.mpr fun x hx hx' ↦ disjoint_left.mp (c.disjoint (v b)) hx'.2
        (Cuts.B_subset hu (Or.inr hx.1))
    · rcases Cuts.comparable (h.uv a (hES ha) b (hES hb) hab) (Or.inr (huv b (hES hb)))
        (Or.inr hv) with hu | hu
      · right
        have hu' := (h.left a (hES ha) b (hES hb) hab).mpr hu
        exact ⟨fun x hx ↦ ⟨Cuts.B_subset hu' (Or.inr hx.1), Cuts.A_subset hv (Or.inr hx.2)⟩, hv⟩
      · left
        exact disjoint_left.mpr fun x hx hx' ↦ disjoint_left.mp (c.disjoint (v a)) hx.2
          (Cuts.B_subset hu (Or.inr hx'.1))
  obtain ⟨F, hFE, hF, hl⟩ := exists_linked hMA hX hE (O := fun a ↦ c.gap (u a) (v a))
    (fun a ha ↦ ⟨Cuts.isOpen_gap _ _, Cuts.gap_nonempty (huv a (hES ha))⟩) fun a ha b hb hne ↦ by
      rcases lt_trichotomy a b with hab | rfl | hab
      · exact ((key b hb a ha hab).resolve_left
          fun hd ↦ (not_disjoint_iff_nonempty_inter.mpr hne) hd.symm).1 |> Or.inr
      · exact Or.inl subset_rfl
      · exact ((key a ha b hb hab).resolve_left
          fun hd ↦ (not_disjoint_iff_nonempty_inter.mpr hne) hd).1 |> Or.inl
  exact hF (c.countable_of_decreasing hX hI fun a ha b hb hab ↦
    ((key a (hFE ha) b (hFE hb) hab).resolve_left
      (not_disjoint_iff_nonempty_inter.mpr (hl a ha b hb))).2)

/-- Only countably many of the pairs are incomparable. -/
theorem countable_of_incomparable (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hX : Ccc X)
    (hI : ∀ a : I, (Iic a).Countable) {S : Set I} {u v : I → c.Pt} (h : Unseparated S u v)
    (hne : ∀ a ∈ S, u a ≠ v a) (huv : ∀ a ∈ S, (v a).val ∉ c.B (u a) ∧ (u a).val ∉ c.B (v a)) :
    S.Countable := by
  by_contra hS
  obtain ⟨E, hES, hE, hch⟩ := exists_chain hMA hX hS (injOn_of_lt h.vv)
  obtain ⟨F, hFE, hF, hch'⟩ := exists_chain hMA hX hE
    (injOn_of_lt fun a ha b hb ↦ h.uu a (hES ha) b (hES hb))
  refine hF (c.countable_of_decreasing hX hI (w := u) fun a ha b hb hab ↦ ?_)
  refine (hch' a ha b hb hab.ne').resolve_left fun hu ↦ ?_
  have haS := hES (hFE ha)
  have hbS := hES (hFE hb)
  have hv := (h.left a haS b hbS hab).mp hu
  rcases hch a (hFE ha) b (hFE hb) hab.ne' with hv' | hv'
  · rcases Cuts.comparable (hne b hbS) (Or.inr hv) (Or.inr hv') with h' | h'
    exacts [(huv b hbS).1 h', (huv b hbS).2 h']
  · exact (huv b hbS).1 (Cuts.B_subset hv (Or.inr hv'))

end Sequence

/-- Under Martin's axiom for `ℵ₁` dense sets, every cut-point space with the countable chain
condition has a countable dispersion set. -/
public theorem hasCountableDispersionSet (hMA : SetTheory.MartinsAxiomKappa ℵ₁) [CutPointSpace X]
    (hX : Ccc X) : HasCountableDispersionSet X := by
  classical
  by_contra hno
  obtain ⟨p₀⟩ : Nonempty X := inferInstance
  obtain ⟨c⟩ := exists_cuts p₀
  let N : Set X := {p | IsOpen ({p} : Set X)}
  have hN : N.Countable := hX.countable (O := fun p ↦ {p}) (fun p hp ↦ ⟨hp, singleton_nonempty p⟩)
    fun p _ q _ hne ↦ disjoint_singleton.mpr hne
  let I := (ℵ₁ : Cardinal.{0}).ord.ToType
  have hIio : ∀ a : I, (Iio a).Countable := fun a ↦ by
    have := ExtentResolvability.mk_Iio_toType a
    rw [← le_aleph0_iff_set_countable]
    exact Order.lt_succ_iff.mp (by rwa [succ_aleph0])
  have hI : ∀ a : I, (Iic a).Countable := fun a ↦ by
    rw [← insert_Iio]
    exact (hIio a).insert a
  have hpair : ∀ D : Set X, D.Countable → ∃ p : c.Pt × c.Pt, p.1 ≠ p.2 ∧ p.1.val ∉ D ∧ p.2.val ∉ D ∧
      ∀ z : c.Pt, z.val ∈ D → (p.1.val ∈ c.B z ↔ p.2.val ∈ c.B z) := by
    intro D hD
    have hD' : (insert p₀ (N ∪ D)).Countable := (hN.union hD).insert p₀
    have h : ¬ IsTotallyDisconnected (insert p₀ (N ∪ D))ᶜ := fun h ↦ hno ⟨_, hD', h⟩
    simp only [IsTotallyDisconnected, Set.Subsingleton, not_forall] at h
    obtain ⟨C, hCD, hC, x, hx, y, hy, hxy⟩ := h
    have hpt : ∀ z ∈ C, z ≠ p₀ ∧ IsClosed ({z} : Set X) := fun z hz ↦
      ⟨fun h ↦ hCD hz (Or.inl h), (CutPointSpace.open_or_closed z).resolve_left fun h ↦
        hCD hz (Or.inr (Or.inl h))⟩
    refine ⟨(⟨x, hpt x hx⟩, ⟨y, hpt y hy⟩), fun h ↦ hxy (congrArg Subtype.val h),
      fun h ↦ hCD hx (Or.inr (Or.inr h)), fun h ↦ hCD hy (Or.inr (Or.inr h)), fun z hz ↦ ?_⟩
    rcases Cuts.side (p := z) hC fun h ↦ hCD h (Or.inr (Or.inr hz)) with h | h
    · exact iff_of_false (disjoint_left.mp (c.disjoint z) (h hx))
        (disjoint_left.mp (c.disjoint z) (h hy))
    · exact iff_of_true (h hx) (h hy)
  have : Nonempty (c.Pt × c.Pt) := ⟨(hpair ∅ countable_empty).choose⟩
  obtain ⟨F, hF⟩ := ExtentResolvability.exists_recursion (ι := I) (β := c.Pt × c.Pt)
    (fun a G p ↦ p.1 ≠ p.2 ∧ ∀ b < a, (G b).1 ≠ p.1 ∧ (G b).1 ≠ p.2 ∧ (G b).2 ≠ p.1 ∧
      (G b).2 ≠ p.2 ∧ (p.1.val ∈ c.B (G b).1 ↔ p.2.val ∈ c.B (G b).1) ∧
      (p.1.val ∈ c.B (G b).2 ↔ p.2.val ∈ c.B (G b).2))
    (fun a G G' h p hp ↦ ⟨hp.1, fun b hb ↦ by rw [← h b hb]; exact hp.2 b hb⟩)
    (fun a G _ ↦ by
      obtain ⟨p, hne, h1, h2, h⟩ := hpair ((fun b ↦ (G b).1.val) '' Iio a ∪
        (fun b ↦ (G b).2.val) '' Iio a) (((hIio a).image _).union ((hIio a).image _))
      have hm1 : ∀ b < a, (G b).1.val ∈ (fun b ↦ (G b).1.val) '' Iio a ∪
        (fun b ↦ (G b).2.val) '' Iio a := fun b hb ↦ Or.inl ⟨b, hb, rfl⟩
      have hm2 : ∀ b < a, (G b).2.val ∈ (fun b ↦ (G b).1.val) '' Iio a ∪
        (fun b ↦ (G b).2.val) '' Iio a := fun b hb ↦ Or.inr ⟨b, hb, rfl⟩
      exact ⟨p, hne, fun b hb ↦ ⟨fun h' ↦ h1 (h' ▸ hm1 b hb), fun h' ↦ h2 (h' ▸ hm1 b hb),
        fun h' ↦ h1 (h' ▸ hm2 b hb), fun h' ↦ h2 (h' ▸ hm2 b hb), h _ (hm1 b hb), h _ (hm2 b hb)⟩⟩)
  have hU : Unseparated (univ : Set I) (fun a ↦ (F a).1) (fun a ↦ (F a).2) :=
    ⟨fun a _ b _ h ↦ ((hF a).2 b h).1, fun a _ b _ h ↦ ((hF a).2 b h).2.1,
      fun a _ b _ h ↦ ((hF a).2 b h).2.2.1, fun a _ b _ h ↦ ((hF a).2 b h).2.2.2.1,
      fun a _ b _ h ↦ ((hF a).2 b h).2.2.2.2.1, fun a _ b _ h ↦ ((hF a).2 b h).2.2.2.2.2⟩
  have h1 : {a | (F a).2.val ∈ c.B (F a).1}.Countable :=
    countable_of_comparable hMA hX hI (hU.mono (subset_univ _)) fun a ha ↦ ha
  have h2 : {a | (F a).1.val ∈ c.B (F a).2}.Countable :=
    countable_of_comparable hMA hX hI (hU.swap.mono (subset_univ _)) fun a ha ↦ ha
  have h3 : {a | (F a).2.val ∉ c.B (F a).1 ∧ (F a).1.val ∉ c.B (F a).2}.Countable :=
    countable_of_incomparable hMA hX hI (hU.mono (subset_univ _)) (fun a _ ↦ (hF a).1)
      fun a ha ↦ ha
  have h : (univ : Set I).Countable := ((h1.union h2).union h3).mono fun a _ ↦ by
    by_cases ha : (F a).2.val ∈ c.B (F a).1
    · exact Or.inl (Or.inl ha)
    · by_cases hb : (F a).1.val ∈ c.B (F a).2
      exacts [Or.inl (Or.inr hb), Or.inr ⟨ha, hb⟩]
  rw [countable_univ_iff, ← mk_le_aleph0_iff, mk_ord_toType] at h
  exact h.not_gt aleph0_lt_aleph_one

/-- Under Martin's axiom for `ℵ₁` dense sets there is no cut-point space with the countable chain
condition and without a countable dispersion set. -/
public theorem op11335_not_of_ma (hMA : SetTheory.MartinsAxiomKappa ℵ₁) :
    ¬ FrontierMined.RankedTriple0353 := by
  rintro ⟨X, _, hccc, _, hno⟩
  exact hno (hasCountableDispersionSet hMA hccc)

end TopologyByExample.OpenProblems.Resolved.CutPointDispersion
