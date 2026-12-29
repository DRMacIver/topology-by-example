/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Poset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Numbering partial orders

Record a copy of the order on a small set of labels together
with a partial assignment of labels at points. Two conditions
realizing the same record agree on the labelled part.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TallOrder

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The relation A on D represents the order p via the numbering f. -/
def Table (D p f A : ZFSet.{u}) : Prop :=
  IsInjection (dom p) D f ∧ ∀ i ∈ D, ∀ j ∈ D, Rel A i j ↔
    ∃ x ∈ dom p, ∃ y ∈ dom p, apply f x = i ∧ apply f y = j ∧ Rel p x y

variable {D K p q f g A x y : ZFSet.{u}}

theorem make_table (hd : D ∈ M) (hp : p ∈ M) (hf : f ∈ M) (hi : IsInjection (dom p) D f) :
    ∃ A ∈ powersetIn M (prod D D), Table D p f A := by
  let R (i j) := ∃ x ∈ dom p, ∃ y ∈ dom p, apply f x = i ∧ apply f y = j ∧ Rel p x y
  have hR : Definable2 M R := by unfold R Rel; zfdef
  refine ⟨ZFSet.pairSep R D D, (mem_powersetIn (prod_mem hd hd)).mpr
    ⟨pairSep_mem hR hd hd, ?_⟩, hi, fun i hi j hj ↦ ?_⟩
  · intro z hz
    obtain ⟨a, ha, b, hb, rfl, _⟩ := mem_pairSep.mp hz
    exact pair_mem_prod.mpr ⟨ha, hb⟩
  exact ⟨fun h ↦ (pair_mem_pairSep.mp h).2.2, fun h ↦ pair_mem_pairSep.mpr ⟨hi, hj, h⟩⟩

theorem Table.iff (t : Table D p f A) (hx : x ∈ dom p) (hy : y ∈ dom p) :
    Rel A (apply f x) (apply f y) ↔ Rel p x y := by
  rw [t.2 _ (apply_mem_codomain t.1.1 hx) _ (apply_mem_codomain t.1.1 hy)]
  refine ⟨?_, fun h ↦ ⟨x, hx, y, hy, rfl, rfl, h⟩⟩
  rintro ⟨a, ha, b, hb, h, e, h'⟩
  rwa [t.1.apply_inj ha hx h, t.1.apply_inj hb hy e] at h'

theorem Table.matching (t : Table D p f A) (r : Table D q g A) (hp : Shape K p)
    (hx : x ∈ dom p) : ∃ y ∈ dom q, apply g y = apply f x := by
  have h := apply_mem_codomain t.1.1 hx
  obtain ⟨y, hy, _, _, he, _⟩ := (r.2 _ h _ h).mp ((t.iff hx hx).mpr (hp.refl hx))
  exact ⟨y, hy, he⟩

theorem function_union (t : Table D p f A) (r : Table D q g A)
    (h : ∀ x ∈ dom p, x ∈ dom q → apply f x = apply g x) : IsFunction (f ∪ g) := by
  have hf := isFunction_of_isFunc t.1.1
  have hg := isFunction_of_isFunc r.1.1
  have same {x y z} (e : pair x y ∈ f) (e' : pair x z ∈ g) : y = z := by
    have hx := h x (pair_mem_prod.mp (t.1.1.1 e)).1 (pair_mem_prod.mp (r.1.1.1 e')).1
    rwa [apply_eq_of_mem hf e, apply_eq_of_mem hg e'] at hx
  refine ⟨fun z hz ↦ (mem_union.mp hz).elim (hf.1 z) (hg.1 z), fun a b d hb hd ↦ ?_⟩
  rcases mem_union.mp hb with h₁ | h₁ <;> rcases mem_union.mp hd with h₂ | h₂
  · exact hf.2 a b d h₁ h₂
  · exact same h₁ h₂
  · exact (same h₂ h₁).symm
  exact hg.2 a b d h₁ h₂

/-- Two copies of the same labelled order. The part common to the two
supports comes before all the new points in the second copy. -/
structure Copies (K p q A k : ZFSet.{u}) : Prop where
  first : Shape K p
  second : Shape K q
  cut : ∀ x ∈ dom p, ∀ y ∈ dom q, y ∉ dom p → x ∈ y
  left : ∀ x ∈ dom p, ∀ y ∈ dom p, Rel A (apply k x) (apply k y) ↔ Rel p x y
  right : ∀ x ∈ dom q, ∀ y ∈ dom q, Rel A (apply k x) (apply k y) ↔ Rel q x y
  toLeft : ∀ y ∈ dom q, ∃ x ∈ dom p, apply k x = apply k y
  toRight : ∀ x ∈ dom p, ∃ y ∈ dom q, apply k y = apply k x

theorem Table.copies (t : Table D p f A) (r : Table D q g A) (hp : Shape K p)
    (hq : Shape K q) (hs : ∀ x ∈ dom p, ∀ y ∈ dom q, y ∉ dom p → x ∈ y)
    (h : ∀ x ∈ dom p, x ∈ dom q → apply f x = apply g x) : Copies K p q A (f ∪ g) := by
  have hu := function_union t r h
  have hl (x) (hx : x ∈ dom p) : apply (f ∪ g) x = apply f x :=
    apply_eq_of_mem hu (mem_union.mpr (.inl (pair_apply_mem_of_isFunc t.1.1 hx)))
  have hr (y) (hy : y ∈ dom q) : apply (f ∪ g) y = apply g y :=
    apply_eq_of_mem hu (mem_union.mpr (.inr (pair_apply_mem_of_isFunc r.1.1 hy)))
  refine ⟨hp, hq, hs, fun x hx y hy ↦ ?_, fun x hx y hy ↦ ?_, fun y hy ↦ ?_, fun x hx ↦ ?_⟩
  · rw [hl x hx, hl y hy, t.iff hx hy]
  · rw [hr x hx, hr y hy, r.iff hx hy]
  · obtain ⟨x, hx, he⟩ := r.matching t hq hy
    exact ⟨x, hx, by rw [hl x hx, hr y hy, he]⟩
  obtain ⟨y, hy, he⟩ := t.matching r hp hx
  exact ⟨y, hy, by rw [hl x hx, hr y hy, he]⟩

end TopologyByExample.Forcing.TallOrder
