/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Proper

/-!
# Dense requirements for ordinal copies

To impose a neighbourhood requirement at a given height, put its code
in the tag of a new top label. To make the predecessors of a given
label eventually know one of its codes, tag a fresh predecessor with
that code. If no such predecessor can be inserted, the requirement is
vacuous. Addressing each possible height separately ensures the filter
meets every requirement even for labels added late in the play.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

namespace Guide

variable {Y : Type} [TopologicalSpace Y] [CountablyCompactSpace Y] {D : Guide Y}

open Token

namespace Chain

/-- An extension adding a new top label at arbitrarily large height,
carrying a specified tag. -/
theorem high (p : D.Chain) (δ : OmegaOne) (t : Token Y) :
    ∃ q : D.Chain, p ≤ q ∧ ∃ b ∈ q.val, δ < b.ht ∧ t ∈ b.tag := by
  classical
  let s := insert (rank δ) p.atoms
  let M : D.Support :=
    { val := (gameRules D).hull s ∅
      count := (gameRules D).count (p.finite_atoms.countable.insert _) countable_empty
      closed := fun _ hs hf _ h ↦ (gameRules D).closed s hs hf (Or.inl h) }
  have hs : s ⊆ M.val := (gameRules D).seed s ∅
  let b : D.Label := ⟨M, {t}⟩
  obtain ⟨q, hq, hb⟩ := p.top b ((subset_insert _ _).trans hs)
  exact ⟨q, hq, b, hb, M.lt_height (hs (mem_insert _ _)), Finset.mem_singleton_self _⟩

/-- Tests imposed on all subsequent insertions immediately below a label. -/
def guards (p : D.Chain) (a : D.Label) (P : D.Label → Prop) : Prop :=
  ∀ q : D.Chain, p ≤ q → ∀ b ∈ q.val, b ∉ p.val → p.before b a → P b

theorem guards_mono {p q : D.Chain} {a : D.Label} {P : D.Label → Prop}
    (hg : p.guards a P) (ha : a ∈ p.val) (h : p ≤ q) : q.guards a P := by
  intro r hr b hb hn he
  exact hg _ (h.trans hr) b hb (fun h' ↦ hn (h.1 h'))
    ⟨ha, he.2.1, fun c hc ↦ he.2.2 c (h.1 hc)⟩

theorem guard_basis {p : D.Chain} {a : D.Label} (_ha : a ∈ p.val) (i : OmegaOne) :
    ∃ q : D.Chain, p ≤ q ∧ q.guards a (fun b ↦ b.x ∈ a.base.basis i) := by
  obtain ⟨q, hq, c, hc, he, ht⟩ := p.high a.ht (set (a.base.basis i))
  obtain ⟨ho, hm⟩ := a.base.basis_spec.1 i
  exact ⟨q, hq, fun _ hr b hb hn hl ↦ hr.2 b hb hn a hl c hc he.le _ ht ho hm⟩

theorem guard_token {p : D.Chain} {a : D.Label} (ha : a ∈ p.val)
    {t : Token Y} (ht : t ∈ a.base.val) :
    ∃ q : D.Chain, p ≤ q ∧ q.guards a (fun b ↦ t ∈ b.base.val) := by
  classical
  by_cases h : p.guards a (fun b ↦ t ∈ b.base.val)
  · exact ⟨p, le_rfl, h⟩
  unfold guards at h
  push Not at h
  obtain ⟨r, hr, b, hb, hn, he, _⟩ := h
  let c : D.Label := ⟨b.base, {t}⟩
  have hgt (d) (hd : d ∈ p.val) (h : c.ht < d.ht) : c.atoms ⊆ d.base.val := by
    have h₁ := r.nested b hb d (hr.1 hd) h
    have h₂ : t ∈ d.base.val := upper_atoms ha ⟨hd, he.2.2 _ hd h⟩ ht
    have hsub : c.atoms ⊆ insert t b.atoms := by
      intro u hu
      rcases hu with hu | hu | hu | hu
      · exact Or.inr (Or.inl hu)
      · exact Or.inr (Or.inr (Or.inl hu))
      · exact Or.inr (Or.inr (Or.inr (Or.inl hu)))
      · exact Or.inl (Finset.mem_singleton.mp hu)
    exact hsub.trans (insert_subset h₂ h₁)
  have hne (d) (hd : d ∈ p.val) : c.ht ≠ d.ht :=
    fun hh ↦ hn ((r.uniq (hr.1 hd) hb hh.symm) ▸ hd)
  let q : D.Chain :=
    { val := insert c p.val
      finite := p.finite.insert _
      uniq := by
        rintro d (rfl | hd) e (rfl | he) h
        · rfl
        · exact (hne _ he h).elim
        · exact (hne _ hd h.symm).elim
        · exact p.uniq hd he h
      nested := by
        rintro d (rfl | hd) e (rfl | he) h
        · exact (lt_irrefl _ h).elim
        · exact hgt _ he h
        · exact r.nested d (hr.1 hd) b hb h
        · exact p.nested d hd e he h }
  have hq : p ≤ q := by
    refine ⟨subset_insert _ _, ?_⟩
    intro d hd hm e hh
    have hd' : d = c := hd.resolve_right hm
    subst d
    exact hr.2 b hb hn e hh
  refine ⟨q, hq, ?_⟩
  intro w hw d hd hn hd'
  have hc : c ∈ q.val := mem_insert _ _
  have hcd : c.ht < d.ht := by
    rcases lt_trichotomy c.ht d.ht with hl | h | hg
    · exact hl
    · exact (hn ((w.uniq (hw.1 hc) hd h) ▸ hc)).elim
    · exact (he.2.1.not_ge (hd'.2.2 c hc hg)).elim
  exact w.nested c (hw.1 hc) d hd hcd (mem_insert_of_mem _
    (mem_insert_of_mem _ (mem_insert_of_mem _ (Finset.mem_singleton_self _))))

/-- A density requirement for a specified height, token and open test. -/
def request (D : Guide Y) (F : OmegaOne → Set Y) (δ : OmegaOne) (n : ℕ) (i : OmegaOne) :
    Set D.Chain :=
  {p | (∃ b ∈ p.val, δ < b.ht ∧ set (F δ) ∈ b.tag) ∧
    ((∀ q, p ≤ q → ∀ a ∈ q.val, a.ht ≠ δ) ∨
    ∃ a ∈ p.val, a.ht = δ ∧ p.guards a (fun b ↦ a.base.codes n ∈ b.base.val) ∧
      p.guards a (fun b ↦ b.x ∈ a.base.basis i))}

theorem request_cofinal (D : Guide Y) (F : OmegaOne → Set Y) (δ : OmegaOne) (n : ℕ) (i : OmegaOne) :
    IsCofinal (request D F δ n i) := by
  intro p
  obtain ⟨q, hq, b, hb, hlt, htag⟩ := p.high δ (set (F δ))
  by_cases h : ∀ r, q ≤ r → ∀ a ∈ r.val, a.ht ≠ δ
  · exact ⟨q, ⟨⟨b, hb, hlt, htag⟩, Or.inl h⟩, hq⟩
  push Not at h
  obtain ⟨r, hr, a, ha, he⟩ := h
  obtain ⟨s, hs, h₁⟩ := guard_basis ha i
  have hm : a.base.codes n ∈ a.base.val := a.base.range_codes ▸ mem_range_self n
  obtain ⟨u, hu, h₂⟩ := guard_token (hs.1 ha) hm
  exact ⟨u, ⟨⟨b, hu.1 (hs.1 (hr.1 hb)), hlt, htag⟩, Or.inr
    ⟨a, hu.1 (hs.1 ha), he, h₂, guards_mono h₁ (hs.1 ha) hu⟩⟩,
    hq.trans (hr.trans (hs.trans hu))⟩

open Cardinal Ordinal

/-- The family of dense sets to be met. -/
def requests (D : Guide Y) (F : OmegaOne → Set Y) : Set (Set D.Chain) :=
  range fun t : OmegaOne × ℕ × OmegaOne ↦ request D F t.1 t.2.1 t.2.2

theorem exists_generic (hp : PFA) (D : Guide Y) (F : OmegaOne → Set Y) :
    ∃ G : Set D.Chain, IsGenericFilter (requests D F) G := by
  apply (pfa_iff_cofinal.mp hp) _ (isProper D)
  · rintro _ ⟨t, rfl⟩
    exact request_cofinal D F _ _ _
  · have h : #OmegaOne = ℵ₁ := by
      change #(ω₁ : Ordinal.{0}).ToType = _
      rw [mk_toType, card_omega]
    refine mk_range_le.trans ?_
    rw [mk_prod, mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.lift_id, h, mk_nat,
      aleph0_mul_eq aleph0_lt_aleph_one.le, mul_eq_self aleph0_lt_aleph_one.le]

end Chain

end Guide

end TopologyByExample.OrdinalCopies
