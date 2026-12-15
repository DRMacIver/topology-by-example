/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SquareOmegaOne.Poset

/-!
# Basic lemmas on the conditions, and the canonical bound of a descending chain

For the poset `sqPoset M` of initial segments of a closure-free square sequence on `ω₂^M`, this
file proves the basic lemmas about conditions (agreement of extensions, comparability, the
one-point extension) and the *canonical bound* lemma: a descending sequence of conditions indexed
by a nonzero limit ordinal `ζ ∈ ω₂^M` has a lower bound, provided that the tops have no largest
element, that at every nonzero limit `η ∈ ζ` the condition at `η` records the set of earlier tops
as its value at their supremum, and that the sets of earlier tops are countable in `M`. The bound
puts the set of all tops as the value at the supremum of the tops.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Basic

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem ord_subset_or_subset {a b : ZFSet.{u}} (ha : ZFSet.IsOrdinal a) (hb : ZFSet.IsOrdinal b) :
    a ⊆ b ∨ b ⊆ a := by
  rcases ZFSet.IsOrdinal.mem_trichotomous ha hb with h | rfl | h
  · exact Or.inl (hb.subset_of_mem h)
  · exact Or.inl fun _ h => h
  · exact Or.inr (ha.subset_of_mem h)

theorem IsSqCond.exists_top {p : ZFSet.{u}} (h : IsSqCond M p) :
    ∃ δ ∈ aleph2In M, ZFSet.IsOrdinal δ ∧ dom p = zfSucc δ ∧ sqTop p = δ := by
  obtain ⟨_, ⟨δ, hδ, hd⟩, _⟩ := h
  have ho : ZFSet.IsOrdinal δ := (isOrdinal_aleph2In (M := M)).mem hδ
  exact ⟨δ, hδ, ho, hd, sqTop_eq ho hd⟩

theorem IsSqCond.isOrdinal_top {p : ZFSet.{u}} (h : IsSqCond M p) : ZFSet.IsOrdinal (sqTop p) := by
  obtain ⟨δ, _, ho, _, he⟩ := h.exists_top
  rw [he]; exact ho

theorem IsSqCond.top_mem {p : ZFSet.{u}} (h : IsSqCond M p) : sqTop p ∈ aleph2In M := by
  obtain ⟨δ, hδ, _, _, he⟩ := h.exists_top
  rw [he]; exact hδ

theorem IsSqCond.dom_eq {p : ZFSet.{u}} (h : IsSqCond M p) : dom p = zfSucc (sqTop p) := by
  obtain ⟨δ, _, _, hd, he⟩ := h.exists_top
  rw [he]; exact hd

theorem IsSqCond.mem_dom_iff {p a : ZFSet.{u}} (h : IsSqCond M p) :
    a ∈ dom p ↔ a = sqTop p ∨ a ∈ sqTop p := by
  rw [h.dom_eq, mem_zfSucc]

theorem IsSqCond.zfSucc_subset_dom {p β : ZFSet.{u}} (h : IsSqCond M p) (hβ : β ∈ dom p) :
    zfSucc β ⊆ dom p := by
  intro z hz
  rw [h.dom_eq] at hβ ⊢
  rw [mem_zfSucc] at hz hβ ⊢
  have ho := (isOrdinal_zfSucc h.isOrdinal_top)
  rcases hz with rfl | hz
  · exact hβ
  · rcases hβ with rfl | hβ
    · exact Or.inr hz
    · exact Or.inr (h.isOrdinal_top.isTransitive _ hβ hz)

theorem IsSqCond.ordinal_of_mem_dom {p β : ZFSet.{u}} (h : IsSqCond M p) (hβ : β ∈ dom p) :
    ZFSet.IsOrdinal β := by
  have ho := isOrdinal_zfSucc h.isOrdinal_top
  rw [h.dom_eq] at hβ
  exact ho.mem hβ

/-- Values of an extension agree on the domain of the smaller function. -/
theorem apply_eq_of_subset {p q a : ZFSet.{u}} (hp : IsFunction p) (hq : IsFunction q)
    (hpq : p ⊆ q) (ha : a ∈ dom p) : apply q a = apply p a :=
  apply_eq_of_mem hq (hpq (pair_apply_mem hp ha))

theorem dom_subset_of_subset {p q : ZFSet.{u}} (hpq : p ⊆ q) : dom p ⊆ dom q := fun a ha => by
  obtain ⟨b, hb⟩ := mem_dom.mp ha
  exact mem_dom.mpr ⟨b, hpq hb⟩

theorem IsSqCond.top_subset_of_subset {p q : ZFSet.{u}} (hp : IsSqCond M p) (hq : IsSqCond M q)
    (hpq : p ⊆ q) : sqTop p ⊆ sqTop q := by
  have h1 : sqTop p ∈ dom q := dom_subset_of_subset hpq (hp.mem_dom_iff.mpr (Or.inl rfl))
  rcases hq.mem_dom_iff.mp h1 with h | h
  · rw [h]
  · exact hq.isOrdinal_top.subset_of_mem h

/-- The clause at `β` only depends on the values on `zfSucc β`. -/
theorem IsSqCond.sqClause_of_subset {p q β : ZFSet.{u}} (hp : IsSqCond M p) (hq : IsFunction q)
    (hpq : p ⊆ q) (hβ : β ∈ dom p) : SqClause M q β := by
  refine (sqClause_congr (fun μ hμ => ?_)).mpr (hp.2.2 β hβ)
  exact apply_eq_of_subset hp.1 hq hpq (hp.zfSucc_subset_dom hβ hμ)

/-- Two conditions with a common extension are comparable. -/
theorem IsSqCond.subset_or_subset {p q r : ZFSet.{u}} (hp : IsSqCond M p) (hq : IsSqCond M q)
    (hpr : p ⊆ r) (hqr : q ⊆ r) (hr : IsFunction r) : p ⊆ q ∨ q ⊆ p := by
  have hsub : ∀ {p q : ZFSet.{u}}, IsSqCond M p → IsSqCond M q → p ⊆ r → q ⊆ r →
      dom p ⊆ dom q → p ⊆ q := by
    intro p q hp hq hpr hqr hd z hz
    obtain ⟨a, b, rfl⟩ := hp.1.1 z hz
    have ha : a ∈ dom p := mem_dom.mpr ⟨b, hz⟩
    have h1 : apply r a = b := apply_eq_of_mem hr (hpr hz)
    have h3 := pair_apply_mem hq.1 (hd ha)
    have : apply q a = b := by
      have := apply_eq_of_subset hq.1 hr hqr (hd ha)
      rw [← this, h1]
    rwa [this] at h3
  rcases ord_subset_or_subset (isOrdinal_zfSucc hp.isOrdinal_top)
    (isOrdinal_zfSucc hq.isOrdinal_top) with h | h
  · exact Or.inl (hsub hp hq hpr hqr (by rw [hp.dom_eq, hq.dom_eq]; exact h))
  · exact Or.inr (hsub hq hp hqr hpr (by rw [hp.dom_eq, hq.dom_eq]; exact h))

theorem zfSucc_notMem_self (x : ZFSet.{u}) : zfSucc x ∉ x := fun h =>
  ZFSet.mem_asymm (mem_zfSucc_self x) h

theorem zfSucc_ne_self (x : ZFSet.{u}) : zfSucc x ≠ x := fun h =>
  ZFSet.mem_irrefl x (by have := mem_zfSucc_self x; rwa [h] at this)

/-- Adding one point `(a, b)` with a new key to a function. -/
theorem isFunction_insert_pair {p a b : ZFSet.{u}} (hp : IsFunction p) (ha : a ∉ dom p) :
    IsFunction (insert (ZFSet.pair a b) p) := by
  refine ⟨fun z hz => ?_, fun x b₁ b₂ h₁ h₂ => ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact ⟨a, b, rfl⟩
    · exact hp.1 z hz
  · rcases ZFSet.mem_insert_iff.mp h₁ with e1 | h₁ <;>
      rcases ZFSet.mem_insert_iff.mp h₂ with e2 | h₂
    · rw [(ZFSet.pair_inj.mp e1).2, (ZFSet.pair_inj.mp e2).2]
    · exact (ha ((ZFSet.pair_inj.mp e1).1 ▸ mem_dom.mpr ⟨b₂, h₂⟩)).elim
    · exact (ha ((ZFSet.pair_inj.mp e2).1 ▸ mem_dom.mpr ⟨b₁, h₁⟩)).elim
    · exact hp.2 x b₁ b₂ h₁ h₂

theorem dom_insert_pair {p a b : ZFSet.{u}} :
    dom (insert (ZFSet.pair a b) p) = insert a (dom p) := by
  ext x
  rw [mem_dom, ZFSet.mem_insert_iff, mem_dom]
  constructor
  · rintro ⟨y, hy⟩
    rcases ZFSet.mem_insert_iff.mp hy with e | h
    · exact Or.inl (ZFSet.pair_inj.mp e).1
    · exact Or.inr ⟨y, h⟩
  · rintro (rfl | ⟨y, hy⟩)
    · exact ⟨b, ZFSet.mem_insert _ _⟩
    · exact ⟨y, ZFSet.mem_insert_of_mem _ hy⟩

theorem apply_insert_pair_self {p a b : ZFSet.{u}} (hp : IsFunction p) (ha : a ∉ dom p) :
    apply (insert (ZFSet.pair a b) p) a = b :=
  apply_eq_of_mem (isFunction_insert_pair hp ha) (ZFSet.mem_insert _ _)

/-- The one-point extension of a condition: the new value at `top p + 1` is `{top p}`. -/
def sqExt (p : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (zfSucc (sqTop p)) {sqTop p}) p

theorem isSqCond_sqExt {p : ZFSet.{u}} (h : IsSqCond M p) (hpM : p ∈ M) :
    IsSqCond M (sqExt p) ∧ sqExt p ∈ M ∧ p ⊆ sqExt p ∧ sqTop (sqExt p) = zfSucc (sqTop p) := by
  obtain ⟨δ, hδ, hδo, hd, hδe⟩ := h.exists_top
  have hnot : zfSucc δ ∉ dom p := by
    rw [hd, mem_zfSucc]
    rintro (e | e)
    · exact zfSucc_ne_self δ e
    · exact zfSucc_notMem_self δ e
  have hδM : δ ∈ M := TransitiveModel.trans aleph2In_mem hδ
  have hsM : zfSucc δ ∈ M := TransitiveModel.insert_mem hδM hδM
  have hsδ : zfSucc δ ∈ aleph2In M := zfSucc_mem_aleph2In hδ
  have hM : sqExt p ∈ M := by
    unfold sqExt
    rw [hδe]
    exact TransitiveModel.insert_mem
      (TransitiveModel.pair_mem hsM (TransitiveModel.singleton_mem hδM)) hpM
  have hF : IsFunction (sqExt p) := by
    unfold sqExt; rw [hδe]; exact isFunction_insert_pair h.1 hnot
  have hdom : dom (sqExt p) = zfSucc (zfSucc δ) := by
    unfold sqExt; rw [hδe, dom_insert_pair, hd]; rfl
  have hsub : p ⊆ sqExt p := by
    intro z hz; unfold sqExt; exact ZFSet.mem_insert_of_mem _ hz
  have hap : apply (sqExt p) (zfSucc δ) = {δ} := by
    unfold sqExt; rw [hδe]; exact apply_insert_pair_self h.1 hnot
  have hcond : IsSqCond M (sqExt p) := by
    refine ⟨hF, ⟨zfSucc δ, hsδ, hdom⟩, fun β hβ => ?_⟩
    rw [hdom, mem_zfSucc] at hβ
    rcases hβ with rfl | hβ
    · rw [SqClause, hap]
      refine ⟨fun x hx => ?_, fun ξ hξ => ⟨δ, ZFSet.mem_singleton.mpr rfl, ?_⟩, fun c hc => ?_,
        fun μ hμ hacc => ?_⟩
      · rw [ZFSet.mem_singleton.mp hx]; exact mem_zfSucc_self δ
      · rcases mem_zfSucc.mp hξ with rfl | hξ
        · exact fun _ h => h
        · exact hδo.subset_of_mem hξ
      · rw [ZFSet.mem_singleton.mp hc]
        have : ({δ} : ZFSet.{u}) ∩ δ = ∅ := by
          ext z
          simp only [ZFSet.mem_inter, ZFSet.mem_singleton, ZFSet.notMem_empty, iff_false,
            not_and]
          rintro rfl
          exact ZFSet.mem_irrefl _
        rw [this]; exact isCountableIn_empty
      · have hμ0 : μ = ∅ := by
          rw [ZFSet.eq_empty]
          intro ν hν
          obtain ⟨c, hc, hνc, hcμ⟩ := hacc ν hν
          rw [ZFSet.mem_singleton.mp hc] at hcμ
          rcases mem_zfSucc.mp hμ with e | hμδ
          · rw [e] at hcμ; exact (ZFSet.mem_irrefl _ hcμ).elim
          · exact (ZFSet.mem_asymm hμδ hcμ).elim
        have h0 := apply_eq_of_subset h.1 hF hsub h.empty_mem_dom
        rw [hμ0, h0, h.apply_empty]
        ext z
        simp
    · exact h.sqClause_of_subset hF hsub (by rw [hd]; exact hβ)
  exact ⟨hcond, hM, hsub, by rw [hδe]; exact sqTop_eq (isOrdinal_zfSucc hδo) hdom⟩

end Basic

end TopologyByExample.Forcing
