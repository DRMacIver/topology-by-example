/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CohenNames
public import TopologyByExample.Forcing.Logic.ForcingLeastBit

/-!
# Reading the bits of a Cohen real

A positive entry gives forced membership and a negative one
precludes it at every extension. The same lemmas give pairwise
distinctness and reals attaining every possible least set bit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace BinaryCohen

open MembershipModel ForcingOrder

noncomputable section

variable {p q : Condition} {i j k n : Nat} {x : system.Name}

theorem active (p : Condition) (x : system.Name) (i : Nat) :
    system.entries.active p x (real i) ↔ ∃ k, num k = x ∧ p.bit i k = some true := by
  constructor
  · rintro ⟨q, e, hq⟩
    obtain ⟨k, he, hb⟩ := (edge_column i x.val q).mp e
    exact ⟨k, Subtype.ext he, hq _ _ _ hb⟩
  rintro ⟨k, rfl, h⟩
  exact ⟨p, (edge_column i _ p).mpr ⟨k, rfl, h⟩, order.refl _⟩

theorem bit_one (h : p.bit i k = some true) : system.model.mem p (num k) (real i) :=
  ((active _ _ _).mpr ⟨k, rfl, h⟩).mem

theorem bit_zero (h : p.bit i k = some false) : ¬system.model.mem p (num k) (real i) := by
  intro hm
  obtain ⟨q, hq, x, hx, he⟩ := system.entries.represent hm
  obtain ⟨n, rfl, hb⟩ := (active q x i).mp hx
  obtain rfl := num_eq he
  have h' := hq _ _ _ h
  rw [hb] at h'
  cases h'

theorem distinct (hne : i ≠ j) : ¬system.model.eq p (real i) (real j) := by
  intro he
  obtain ⟨q, hq, k, hi, hj⟩ := p.distinguish hne
  exact bit_zero hj ((bit_one hi).right (he.mono hq))

theorem real_subset (p : Condition) (i : Nat) :
    Included.forcing system.model p (real i) omega := by
  apply Included.forcing_iff.mpr
  intro q _ x hx
  apply system.entries.by_entries (system.model.regular_mem x omega) hx
  intro r _ y hy he
  obtain ⟨n, rfl, _⟩ := (active r y i).mp hy
  exact (num_mem r n).left he.symm

theorem subset (hx : system.model.mem p x reals) : Included.forcing system.model p x omega :=
  (Included.forcing.regular _ x omega).of_dense
    ((Symmetries.read_range invariant hx).map fun q _ ⟨i, he⟩ =>
      (real_subset q i).subst he.symm (system.model.eq_refl _ _))

theorem least (hn : p.bit i n = some true) (hk : ∀ k < n, p.bit i k = some false) :
    LeastBit.forcing system.model p (num n) (real i) := by
  refine ⟨bit_one hn, ?_⟩
  intro x q hq hx r hr hm
  obtain ⟨s, hs, k, hkn, he⟩ := (ground.read_lt (hx.mono hr)).exists
  have h := order.trans hs (order.trans hr hq) _ _ _ (hk k hkn)
  exact bit_zero h ((hm.mono hs).left he)

theorem every_least (hx : system.model.mem p x omega) :
    order.DenseBelow p (fun q => ∃ y, system.model.mem q y reals ∧
      LeastBit.forcing system.model q x y) := by
  apply (ground.read hx).bind
  rintro q _ ⟨n, he⟩ r hr
  obtain ⟨s, hs, i, hn, hk⟩ := Condition.column r n
  exact ⟨s, hs, real i, real_mem s i,
    (least hn hk).subst (he.symm.mono (order.trans hs hr)) (system.model.eq_refl _ _)⟩

end

end BinaryCohen

end TopologyByExample.Forcing
