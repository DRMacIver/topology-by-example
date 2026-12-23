/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BooleanReflection.LevyResult
public import TopologyByExample.Wip.BooleanRenumber.Countable
public import TopologyByExample.Wip.BooleanRenumber.Successor

/-!
# Renumbering by the collapse to the first uncountable cardinal

A partial function on ω₁ is bounded there exactly when its domain is
countable. This identifies the collapse used for CH with a special case
of the general collapse. If θ absorbs countable powers, the collapse of
θ to ω₁ has size at most θ. Thus it sends each old finite successor
of θ to the corresponding successor of ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection.Levy

universe u

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A θ : ZFSet.{u}}

theorem countable_conditions (ha : A ∈ M) :
    conditions M (aleph1In M) A = cntPartialFunsIn M (aleph1In M) A := by
  ext p
  rw [mem_conditions aleph1In_mem ha, mem_cntPartialFunsIn aleph1In_mem ha]
  refine and_congr_right fun hp => and_congr_right fun hs => and_congr_right fun _ => ?_
  constructor
  · rintro ⟨β, hb, he⟩
    have hd : dom p ⊆ β := by
      intro i hi
      obtain ⟨a, h⟩ := mem_dom.mp hi
      obtain ⟨hi', ha'⟩ := pair_mem_prod.mp (hs h)
      exact he i hi' a ha' h
    exact isCountableIn_of_hasInjectionIn (dom_mem hp) (trans aleph1In_mem hb)
      (hasInjectionIn_of_subset (dom_mem hp) hd) (isCountableIn_of_mem_aleph1In hb)
  · intro hd
    have hi : dom p ⊆ aleph1In M := by
      intro i h
      obtain ⟨_, h⟩ := mem_dom.mp h
      exact (pair_mem_prod.mp (hs h)).1
    obtain ⟨β, hb, he⟩ := exists_bound_of_isCountableIn_aleph1 (dom_mem hp) hi hd
    exact ⟨β, hb, fun i _ a _ h => he i (mem_dom.mpr ⟨a, h⟩)⟩

private theorem poset_ext {P Q : ForcingPoset M} (hp : P.P = Q.P)
    (ho : P.one = Q.one) (he : ∀ x y, P.Le x y ↔ Q.Le x y) : P = Q := by
  have hl : P.le = Q.le := by
    ext z
    constructor
    · intro hz
      obtain ⟨x, _, y, _, rfl⟩ := mem_prod.mp (P.le_subset hz)
      exact (he x y).mp hz
    · intro hz
      obtain ⟨x, _, y, _, rfl⟩ := mem_prod.mp (Q.le_subset hz)
      exact (he x y).mpr hz
  cases P
  cases Q
  exact ForcingPoset.mk.injEq .. |>.mpr ⟨hp, hl, ho⟩

/-- The original countably closed CH forcing is literally the special case
of the general collapse with target the old internal powerset of ω. -/
theorem poset_eq_collapsePoset (M : Set ZFSet.{u}) [TransitiveModel M] :
    poset (aleph1In_mem (M := M)) isRegularCardinalIn_aleph1In (powersetIn_mem omega_mem) =
      collapsePoset M := by
  have ha := powersetIn_mem (M := M) omega_mem
  have he : conditions M (aleph1In M) (powersetIn M omega) = (collapsePoset M).P :=
    countable_conditions ha
  refine poset_ext he rfl fun _ _ => ?_
  rw [le_iff, he, collapsePoset_le_iff]

theorem size_aleph1 (ht : θ ∈ M) (hc : IsCardinalIn M θ) (hw : omega ∈ θ)
    (hp : HasInjectionIn M (funsIn M omega θ) θ) (ha : A ∈ M) (hi : HasInjectionIn M A θ) :
    HasInjectionIn M (poset aleph1In_mem isRegularCardinalIn_aleph1In ha).P θ := by
  have hle : aleph1In M ⊆ θ := by
    rcases (isOrdinal_aleph1In (M := M)).mem_trichotomous hc.1 with h | h | h
    · exact hc.1.isTransitive _ h
    · rw [h]
    · exact (hc.2 _ hw (isCountableIn_of_mem_aleph1In h)).elim
  change HasInjectionIn M (conditions M (aleph1In M) A) θ
  rw [countable_conditions ha]
  exact countable_partials_size ht hc (hc.1.isTransitive _ hw) hp aleph1In_mem ha
    (hasInjectionIn_of_subset aleph1In_mem hle) hi

/-- The case collapsing θ itself. The forcing is both small and countably
closed. Each ordinal in the successor sequence is identified exactly. -/
theorem renumber_aleph1 (M : CTM.{u}) {θ : ZFSet.{u}} (ht : θ ∈ M.carrier)
    (hc : IsCardinalIn M.carrier θ) (hw : omega ∈ θ)
    (hp : HasInjectionIn M.carrier (funsIn M.carrier omega θ) θ) :
    let Q := poset aleph1In_mem isRegularCardinalIn_aleph1In ht
    IsSigmaClosed M.carrier Q ∧ HasInjectionIn M.carrier Q.P θ ∧
      ∀ G, ∀ hg : IsGeneric Q G, let N := (M.extend Q hg).carrier
        SameReals M.carrier N ∧ aleph1In N = aleph1In M.carrier ∧
        HasInjectionIn N θ (aleph1In N) ∧
        ∀ n : ℕ, (cardSuccIn M.carrier)^[n + 1] θ = alephNatIn N (n + 2) := by
  let Q := poset aleph1In_mem isRegularCardinalIn_aleph1In ht
  have hs := size_aleph1 ht hc hw hp ht (hasInjectionIn_refl ht)
  have hq := (closed aleph1In_mem isRegularCardinalIn_aleph1In ht).sigma omega_mem_aleph1In
  refine ⟨hq, hs, fun G hg => ?_⟩
  have h₁ := sigmaClosed_aleph1In_eq M Q hq hg
  have hi : HasInjectionIn (M.extend Q hg).carrier θ (aleph1In (M.extend Q hg).carrier) := by
    rw [h₁]
    exact injection aleph1In_mem isRegularCardinalIn_aleph1In ht hg
  exact ⟨SameReals.of_sigma_closed M hq hg, h₁, hi, renumber M Q ht hc hw hs hg h₁ hi⟩

end TopologyByExample.Forcing.Reflection.Levy
