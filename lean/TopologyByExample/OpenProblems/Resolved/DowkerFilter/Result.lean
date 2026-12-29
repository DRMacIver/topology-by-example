/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Realize
public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Filter
public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Model
import TopologyByExample.Forcing.Cardinals.Regular

/-!
# A Dowker filter from a matrix of directed relations

For a singleton block, the variable target mode gives witnesses
above every bound in ω₂. For arbitrary blocks, the fixed target mode
gives the required simultaneous tests. This supplies all the directed
relations needed to generate the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.DowkerFilter.Internal

open Set Function Cardinal TransitiveModel FarRelationRows CantorTree

variable {I S : Type} {L F : ZFSet.{0}}
  (c : UniverseCode I L) (r : UniverseCode S (aleph2In V))

theorem bound {A : Set S} (ha : #A ≤ ℵ₁) :
    ∃ z : S, ∀ x ∈ A, r.enc x ∈ r.enc z := by
  obtain ⟨b, hb, hs⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2
    (mem_univ _) (r.subsetCode_subset A) (r.small_iff.mpr ha)
  obtain ⟨z, rfl⟩ := (r.mem_iff _).mp hb
  exact ⟨z, fun x hx ↦ hs (r.enc_mem.mpr hx)⟩

theorem positive (hm : Many V L (aleph2In V) F) : Positive (edge c r F) univ := by
  intro H hh B hb
  obtain ⟨z, hz⟩ := bound r hb
  obtain ⟨E, he, h⟩ := realize c r hm (D := {z}) (small_countable (countable_singleton _))
    (H := fun _ ↦ H) (fun _ ↦ hh)
  specialize h ∅ countable_empty _ (r.mem z) (zfNat 0) (zfNat_mem_iff.mpr (by decide))
  have hrob : ∀ C : Set ((I × S) × S), C.Countable →
      ∃ x ∈ ({z} : Set S), ∃ y : S, Allow (zfNat 0) (r.enc z) (r.enc y) ∧
        ∀ p ∈ arrows H y ∪ arrows ∅ x, flip p ∉ arrows H y ∪ arrows ∅ x ∧
          Fresh E p ∧ Fresh C p := by
    intro C hc
    let T := (vertices E ∪ vertices C) ∪ Prod.snd '' H
    have ht : #T ≤ ℵ₁ := small_union
      (small_union (vertices_small he) (vertices_small (small_countable hc)))
      (small_countable (hh.image _))
    obtain ⟨y, hy⟩ := bound r (A := {z} ∪ T)
      (small_union (small_countable (countable_singleton _)) ht)
    have hyt : y ∉ T := fun ha ↦ ZFSet.mem_irrefl _ (hy y (.inr ha))
    have ha : ∀ l ∈ H, l.2 ≠ y := fun l hl heq ↦ hyt (.inr ⟨l, hl, heq⟩)
    have hn := no_reverse (B := ∅) (x := z) ha (by simp) (by simp)
    refine ⟨z, rfl, y, .inr ⟨rfl, hy z (.inl rfl)⟩, fun p hp ↦ ⟨hn p hp, ?_⟩⟩
    rcases hp with ⟨l, -, rfl⟩ | ⟨l, hl, -⟩
    · exact ⟨fresh_vertex fun h ↦ hyt (.inl (.inl h)), fresh_vertex fun h ↦ hyt (.inl (.inr h))⟩
    · exact (notMem_empty _ hl).elim
  obtain ⟨x, -, y, hy, h', -⟩ := h hrob
  refine ⟨y, mem_univ _, fun ha ↦ ?_, h'⟩
  rcases hy with heq | ⟨-, hzy⟩
  · exact ZFSet.mem_irrefl _ ((r.inj heq) ▸ hz y ha)
  · exact ZFSet.mem_asymm hzy (hz y ha)

/-- The decoded directed graphs satisfy the combinatorial hypotheses. -/
theorem rich (hf : IsFunction F) (hm : Many V L (aleph2In V) F) : Rich (edge c r F) := by
  refine ⟨asymmetric c r hf, positive c r hm, fun D hd H hh ↦ ?_⟩
  obtain ⟨E, he, h⟩ := realize c r hm hd (fun x ↦ (hh x).countable)
  refine ⟨E, he, fun y B hb hrob ↦ ?_⟩
  obtain ⟨x, hx, z, hz, hxy, hyx⟩ := h B hb.countable _ (r.mem y) (zfNat 1)
    (zfNat_mem_iff.mpr (by decide)) fun C hc ↦ by
      obtain ⟨x, hx, h⟩ := hrob C hc
      exact ⟨x, hx, y, .inl rfl, h⟩
  have hzy := r.inj (hz.resolve_right fun h ↦ zfNat_one_ne_empty h.1)
  exact ⟨x, hx, hzy ▸ hxy, hyx⟩

/-- TBE-OP-0955, the consistent existence of a Dowker filter. -/
theorem op955 (h : MatrixIn V) :
    OpenProblems.Opit1SetTheoretic.RudinDowkerFilterConjecture := by
  obtain ⟨L, -, hi, F, -, hf, hm⟩ := h
  obtain ⟨I, ⟨c⟩⟩ := UniverseCode.exists_type L
  obtain ⟨S, ⟨r⟩⟩ := UniverseCode.exists_type (aleph2In V)
  apply (rich c r hf hm).filter
  rw [hasInjectionIn_univ_iff, r.pow.card_eq, c.card_eq, mk_set] at hi
  exact hi

end TopologyByExample.Forcing.DowkerFilter.Internal
