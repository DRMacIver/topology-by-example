/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Collapse.Aleph
public import TopologyByExample.Forcing.Cichon.InternalCategory.Laws
public import TopologyByExample.Forcing.Cichon.InternalNull.Laws
public import TopologyByExample.Forcing.Cichon.Maximum.Exact

/-!
# Transferring the full diagram to every generic

The comparison map sends each cardinal in the target to its initial
ordinal in the collapsed ground. Hence the same ordinal parameters work
for every generic. The construction also remembers the original pattern
without reference to the comparison map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Filter

open Reflection Thinning Cardinal

/-- Send the ten requested entries to the collapsed model. -/
def entries (s : Hull.{u}) (p : Targets.{u} 4) (i : Fin 10) : ZFSet.{u} :=
  s.size (p.entry i.val)

variable {p : Targets.{u} 4}

/-- Every component of the target is an internal cardinal of the ground. -/
theorem eventually_entries (p : Targets.{u} 4) :
    ∀ᶠ s in hulls, ∀ i, entries s p i ∈ s.model.carrier ∧
      IsCardinalIn s.model.carrier (entries s p i) := by
  refine eventually_countable_forall.mpr fun i => ?_
  filter_upwards [eventually_cardinal (p.entry i.val)] with s hs using ⟨s.mem_model hs.1, hs.2⟩

theorem eventually_gaps {e : Pattern 4} (hp : p.Matches e) :
    ∀ᶠ s in hulls, Gaps (entries s p) e := by
  refine eventually_countable_forall.mpr fun i => ?_
  filter_upwards [eventually_mem (p.entry i.val).ord.toZFSet] with s hs
  specialize hp i
  split <;> rename_i he
  · rw [ite_eq_left he] at hp
    exact (s.size_mem_iff hs).mpr hp
  · rw [ite_eq_right he] at hp
    exact congrArg s.size hp

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]

/-- Compute all ten entries and the two dependent values at once. -/
theorem Forces.reflect_exact (h : Forces B p) (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, ExactIn t.N (entries t.s p) := by
  filter_upwards [eventually_frame eventually_aleph, reflect_null h hc, reflect_meagre h hc,
    reflect_minimum (h.left 2) hc (interprets_rel 2).dual,
    reflect_minimum (h.right 2) hc (interprets_rel 2),
    reflect_minimum h.reals hc interprets_eq] with t ha hn hm hb hd he
  refine ⟨?_, hn.internal, hm.internal, hn.laws, hm.laws, hn.add, hn.cov,
    minimum_unbounded_iff.mp hb, hm.add,
    hm.non, hm.cov, minimum_dominating_iff.mp hd, hm.cof, hn.non, hn.cof,
    minimum_continuum_iff.mp he⟩
  have ha₁ := (ha 1).2.2 _ t.ccc _ t.generic
  rw [Nat.cast_one] at ha₁
  exact ha₁

/-- No projection of the result onto a particular sample of generics is needed. -/
theorem Forces.all_generics (h : Forces B p) (hc : BooleanCCC B) :
    ∀ᶠ s in hulls, ∀ P : ForcingPoset s.model.carrier,
      Restriction s (BooleanForcing.poset B) P → HasCCC s.model.carrier P →
        ∀ G, ∀ hG : IsGeneric P G, ExactIn (s.model.extend P hG).carrier (entries s p) := by
  filter_upwards [eventually_all_generics (h.reflect_exact hc)] with s hs P hr hp G hG
  obtain ⟨_, _, he⟩ := hs P hr hp G hG
  exact he

end TopologyByExample.Forcing.Cichon
