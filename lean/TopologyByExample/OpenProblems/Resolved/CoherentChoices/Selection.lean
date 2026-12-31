/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoherentChoices.Strategy

/-!
# A choice for a single coherent sequence under PFA

Of the two orientations of a coherent sequence, there is one for which no member of
a uniform filter base is covered by countably many thin sets and a countable remainder.
The corresponding forcing can add points of each base member arbitrarily high.
At the same time it can forbid further points of the prescribed colour on any
fixed initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function PaperOmegaStar

namespace TopologyByExample.OpenProblems.Resolved.CoherentChoices

open TopologyByExample.SetTheory

variable {E : W → Set W} {X Y B : Set W}

/-- The set escapes countably many thin sets, even after removing a countable remainder. -/
def Substantial (E : W → Set W) (B : Set W) : Prop :=
  ∀ S : Set (Set W), S.Countable → (∀ Y ∈ S, Thin E Y) →
    ∀ T : Set W, T.Countable → ∃ x ∈ B, x ∉ T ∧ ∀ Y ∈ S, x ∉ Y

theorem Thin.inter_compl (hX : Thin E X) (hY : Thin (fun β ↦ (E β)ᶜ) Y) :
    (X ∩ Y).Finite := by
  by_contra hn
  obtain ⟨Z, hZ, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hn
  obtain ⟨β, hβ⟩ := omegaOne_countable_bdd _ hc
  apply hi
  apply ((hX β).union (hY β)).subset
  intro x hx
  by_cases he : x ∈ E β
  · exact .inr ⟨⟨(hZ hx).2, hβ hx⟩, fun h ↦ h he⟩
  · exact .inl ⟨⟨(hZ hx).1, hβ hx⟩, he⟩

/-- Sets thin for opposite colours have finite intersection, so two countable covers of
opposite colours cannot both cover members of a uniform filter base. -/
theorem choose_colour (E : W → Set W) {U : Set (Set W)}
    (hu : ∀ X ∈ U, ∀ Y ∈ U, ¬ (X ∩ Y).Countable) :
    (∀ B ∈ U, Substantial E B) ∨ ∀ B ∈ U, Substantial (fun β ↦ (E β)ᶜ) B := by
  by_contra! hn
  obtain ⟨⟨X, hx, hx'⟩, Y, hy, hy'⟩ := hn
  unfold Substantial at hx' hy'
  push Not at hx' hy'
  obtain ⟨S, hs, ht, T, hc, hX⟩ := hx'
  obtain ⟨S', hs', ht', T', hc', hY⟩ := hy'
  have h : (⋃ A ∈ S, ⋃ B ∈ S', A ∩ B).Countable :=
    hs.biUnion fun A ha ↦ hs'.biUnion fun B hb ↦
      ((ht A ha).inter_compl (ht' B hb)).countable
  apply hu X hx Y hy
  apply ((hc.union hc').union h).mono
  rintro x ⟨h₁, h₂⟩
  apply or_iff_not_imp_left.mpr
  rw [mem_union, not_or]
  rintro ⟨h₃, h₄⟩
  obtain ⟨A, ha, hA⟩ := hX x h₁ h₃
  obtain ⟨B, hb, hB⟩ := hY x h₂ h₄
  exact mem_iUnion₂.mpr ⟨A, ha, mem_iUnion₂.mpr ⟨B, hb, hA, hB⟩⟩

/-- Avoid a countable list of families of bad singletons. -/
theorem Substantial.avoid (hB : Substantial E B) (hE : Coheres E)
    {H : Set Family} (hH : H.Countable) {T : Set W} (hT : T.Countable) :
    ∃ x ∈ B, x ∉ T ∧ ∀ A ∈ H, Tame E A → Tame E (residual A {x}) := by
  let f (A : Family) := {x : W | {x} ∈ bad E A}
  let S := f '' {A ∈ H | Tame E A}
  have ht : ∀ Y ∈ S, Thin E Y := by
    rintro _ ⟨A, ⟨_, ha⟩, rfl⟩
    exact (ha.bad hE).thin_singletons
  obtain ⟨x, hx, hx', h⟩ := hB S ((hH.mono (sep_subset _ _)).image _) ht T hT
  refine ⟨x, hx, hx', fun A ha hA ↦ ?_⟩
  exact Classical.byContradiction (h (f A) (mem_image_of_mem _ ⟨ha, hA⟩))

/-- Every substantial set can be hit above every prescribed bound. -/
theorem Substantial.add (hB : Substantial E B) (hE : Coheres E) (β : W) (p : Cond E) :
    ∃ q : Cond E, p ≤ q ∧ ∃ x ∈ q.stem, x ∈ B ∧ β < x := by
  obtain ⟨x, hx, ht, h⟩ := hB.avoid hE (countable_record p)
    ((omegaOne_iic_countable β).union p.stem.finite_toSet.countable)
  rw [mem_union, not_or] at ht
  have ha := h p.promises (mem_insert _ _) p.tame
  have hv : Preserves E (insert x p.stem) p.labels := by
    intro N hN A hA hT
    have hm : residual A (outside N p.stem) ∈ record p :=
      mem_insert_of_mem _ (.inr (mem_iUnion₂.mpr ⟨N, hN,
        mem_insert_of_mem _ (.inr (mem_image_of_mem _ hA))⟩))
    have hv := h _ hm (p.valid N hN A hA hT)
    rw [residual_residual] at hv
    apply hv.residual_of_subset
    intro y hy
    simp only [mem_outside, Finset.mem_insert, Finset.mem_union, Finset.mem_singleton] at hy ⊢
    tauto
  refine ⟨⟨insert x p.stem, _, p.labels, ha, p.chain, hv⟩,
    ⟨Finset.subset_insert _ _, Finset.Subset.refl _, ?_⟩,
    x, Finset.mem_insert_self _ _, hx, lt_of_not_ge ht.1⟩
  have he : insert x p.stem \ p.stem = ({x} : Finset W) := by
    ext y
    simp only [Finset.mem_sdiff, Finset.mem_insert, Finset.mem_singleton]
    have hx' : x ∉ p.stem := ht.2
    grind
  change residual p.promises (insert x p.stem \ p.stem) ⊆ residual p.promises {x}
  rw [he]

/-- PFA supplies a set meeting every given substantial set uncountably and having
only finitely many prescribed-colour points on each initial segment. -/
theorem select (h : PFA) (hE : Coheres E) {U : Set (Set W)} (hU : #U ≤ ℵ₁)
    (hu : ∀ B ∈ U, Substantial E B) :
    ∃ X : Set W, (∀ B ∈ U, ¬ (B ∩ X).Countable) ∧ ∀ β, (X ∩ (Iio β ∩ E β)).Finite := by
  let d (β : W) := {p : Cond E | forbid E β ⊆ p.promises}
  let e (a : U × W) := {p : Cond E | ∃ x ∈ p.stem, x ∈ a.1.val ∧ a.2 < x}
  let D := range d ∪ range e
  have hd : ∀ S ∈ D, IsCofinal S := by
    rintro _ (⟨β, rfl⟩ | ⟨⟨B, β⟩, rfl⟩) p
    · obtain ⟨q, hpq, hq⟩ := p.add_promises (hE.tame_forbid β)
      exact ⟨q, hq, hpq⟩
    · obtain ⟨q, hpq, hq⟩ := (hu _ B.property).add hE β p
      exact ⟨q, hq, hpq⟩
  have hcard : #D ≤ ℵ₁ := by
    have hw : #W = ℵ₁ := mk_ord_toType _
    have he : #(U × W) ≤ ℵ₁ := by
      rw [mk_prod, lift_id, lift_id, hw]
      exact (mul_le_mul' hU le_rfl).trans_eq (mul_eq_self (aleph0_le_aleph 1))
    exact (mk_union_le _ _).trans ((add_le_add (mk_range_le.trans hw.le)
      (mk_range_le.trans he)).trans_eq (add_eq_self (aleph0_le_aleph 1)))
  obtain ⟨G, ⟨_, hG, _⟩, hm⟩ := pfa_iff_cofinal.mp h _ (isProper_cond hE) D hd hcard
  let X := ⋃ p ∈ G, (p.stem : Set W)
  refine ⟨X, fun B hB hc ↦ ?_, fun β ↦ ?_⟩
  · obtain ⟨β, hβ⟩ := omegaOne_countable_bdd _ hc
    obtain ⟨p, hp, x, hx, hxb, hlt⟩ := hm (e (⟨B, hB⟩, β)) (.inr (mem_range_self _))
    exact hlt.not_ge (le_of_lt (hβ ⟨hxb, mem_iUnion₂.mpr ⟨p, hp, hx⟩⟩))
  · obtain ⟨p, hp, hpd⟩ := hm (d β) (.inl (mem_range_self _))
    apply p.stem.finite_toSet.subset
    rintro x ⟨hx, hxb⟩
    obtain ⟨q, hq, hxq⟩ := mem_iUnion₂.mp hx
    obtain ⟨r, _, hpr, hqr⟩ := hG p hp q hq
    exact Cond.omits hpr (hpd (mem_image_of_mem _ hxb)) (hqr.1 hxq)

end TopologyByExample.OpenProblems.Resolved.CoherentChoices
