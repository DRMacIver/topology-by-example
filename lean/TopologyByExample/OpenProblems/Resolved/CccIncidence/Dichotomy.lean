/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Point
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Generic

/-!
# The one-step ladder dichotomy

For every tall coordinate the generic union is unbounded, and each
of its countable subsets is almost contained in a ground ladder term.
Otherwise a ground unbounded set is orthogonal to every term. This is
the simultaneous dichotomy of Eisworth, Nyikos and Shelah, §2 of
*Gently killing S-spaces*, expressed directly for the generating ladders.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Ladder

variable {M : CTM.{u}} (T : Ladder M.carrier) {i : ZFSet.{u}}
  {G : Set ZFSet.{u}} (hg : IsGeneric T.poset G)

include hg

/-- The generic extension has the same countable ordinals. -/
theorem aleph1_eq : aleph1In (M.extend T.poset hg).carrier = aleph1In M.carrier :=
  proper_preserves_aleph1 M _ T.proper hg

/-- An unbounded set almost covered on every countable subset. -/
theorem positive (hi : i ∈ T.I) (ht : T.Tall i) :
    ∃ B ∈ (M.extend T.poset hg).carrier, B ⊆ aleph1In M.carrier ∧
      (∀ α ∈ aleph1In M.carrier, ∃ x ∈ B, α ∈ x) ∧
      ∀ a ∈ (M.extend T.poset hg).carrier, a ⊆ B → IsCountableIn (M.extend T.poset hg).carrier a →
        ∃ δ ∈ aleph1In M.carrier, ∃ e ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
          ∀ x ∈ a, x ∈ e ∨ T.Has i δ x := by
  have := M.model
  let N := (M.extend T.poset hg).carrier
  have : TransitiveModel N := (M.extend T.poset hg).model
  have hm : M.carrier ⊆ N := subset_genericExtension _ hg.one_mem
  have hiv := trans T.labels hi
  have hin := hm hiv
  let g := genericSet T.poset G
  have hv : g ∈ N := genericSet_mem_genericExtension T.poset hg.toIsFilter
  have hgg {p : ZFSet.{u}} : p ∈ g ↔ p ∈ G := mem_genericSet hg.subset
  let B := ZFSet.sep (fun x ↦ ∃ p ∈ g, ZFSet.pair i x ∈ p) (aleph1In M.carrier)
  have hb : B ∈ N := sep_mem_of_definable (by zfdef) (hm aleph1In_mem)
  refine ⟨B, hb, ZFSet.sep_subset, ?_, ?_⟩
  · intro α ha
    have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
    have hav := trans ho ha
    have hd : Definable1 M.carrier (fun p ↦ ∃ x ∈ aleph1In M.carrier,
        α ∈ x ∧ ZFSet.pair i x ∈ p) := by zfdef
    obtain ⟨p, hp, ⟨x, hx, hax, hxp⟩, -⟩ := hg.meets_definable_denseBelow hg.one_mem hd
      fun q hq _ ↦ by
        obtain ⟨x, hx, hax, hle⟩ := T.new_point hi ht hq ha
        exact ⟨_, hle.mem_left, hle, x, hx, hax, ZFSet.mem_insert _ _⟩
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, p, hgg.mpr hp, hxp⟩, hax⟩
  intro a ha hs hc
  have hf : IsCountableIn N (ZFSet.prod {i} a) :=
    isCountableIn_prod (singleton_mem hin) ha (isCountableIn_singleton hin) hc
  obtain ⟨p, hp, hsub⟩ := capture (S := T.scheme.system) T.total hg
    (prod_mem (singleton_mem hin) ha) hf fun t ht ↦ by
      obtain ⟨j, hj, x, hx, rfl⟩ := ZFSet.mem_prod.mp ht
      obtain rfl := ZFSet.mem_singleton.mp hj
      obtain ⟨-, p, hp, hxp⟩ := ZFSet.mem_sep.mp (hs hx)
      exact ⟨p, hgg.mp hp, hxp⟩
  obtain ⟨δ, hd, e, he, h⟩ := T.coordinate (hg.subset hp) hi
  exact ⟨δ, hd, e, he, fun x hx ↦ h x (ZFSet.mem_sep.mp (hs hx)).1
    (hsub (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hx⟩))⟩

/-- Simultaneously at every coordinate, either a ground orthogonal set exists or
the generic extension has an unbounded set of which every countable part is small. -/
theorem dichotomy (hi : i ∈ T.I) :
    (∃ B ∈ M.carrier, B ⊆ aleph1In M.carrier ∧
      (∀ α ∈ aleph1In M.carrier, ∃ x ∈ B, α ∈ x) ∧
      ∀ δ ∈ aleph1In M.carrier, ∃ e ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
        ∀ x ∈ B, T.Has i δ x → x ∈ e) ∨
    (∃ B ∈ (M.extend T.poset hg).carrier, B ⊆ aleph1In M.carrier ∧
      (∀ α ∈ aleph1In M.carrier, ∃ x ∈ B, α ∈ x) ∧
      ∀ a ∈ (M.extend T.poset hg).carrier, a ⊆ B → IsCountableIn (M.extend T.poset hg).carrier a →
        ∃ δ ∈ aleph1In M.carrier, ∃ e ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
          ∀ x ∈ a, x ∈ e ∨ T.Has i δ x) := by
  by_cases ht : T.Tall i
  · exact .inr (T.positive hg hi ht)
  unfold Tall at ht
  push Not at ht
  exact .inl ht

end Ladder

end TopologyByExample.Forcing.ENS
