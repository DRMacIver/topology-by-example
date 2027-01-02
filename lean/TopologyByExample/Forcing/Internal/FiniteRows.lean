/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.ForcedRows
public import TopologyByExample.Forcing.Symmetric.HighFinite

/-!
# Forcing rows while refuting countable choice

Changing only the support size retains eight tests by agreement alone,
Al by the countable-union principle, and failure of Hp by failure of
Choice. All four other ground counterexamples persist as well. For
the one-sided comparisons we ask for evidence of ground failure
before treating the predicted answer as an equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Internal

namespace Internal

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]

/-- When is the lower comparison enough to determine the truth value? -/
def Principle.decided (M : Set ZFSet.{u}) [TransitiveZF M] : Principle → Prop
  | .L => ¬ Internal.L M
  | .N => ¬ Internal.N M
  | .I => ¬ Internal.I M
  | .F => ¬ Internal.F M
  | _ => True

/-- The lower comparison determines this entry for either sign. -/
def Test.decided (M : Set ZFSet.{u}) [TransitiveZF M] : Test → Prop
  | .yes c | .no c => c.decided M

namespace LowerComparison

theorem descend (h : LowerComparison M N) (c : Principle) : c.holds N → c.holds M := by
  cases c with
  | L => exact h.l_down
  | N => exact h.n_down
  | I => exact h.i_down
  | F => exact h.f_down
  | Hp => exact fun hn ↦ (h.not_hp hn).elim
  | K => exact h.k.mp
  | T => exact h.t.mp
  | A => exact h.a.mp
  | B => exact h.b.mp
  | J => exact h.j.mp
  | V => exact h.v.mp
  | Mp => exact h.mp.mp
  | Al => exact h.al.mp
  | Tr => exact h.tr.mp

theorem reading (h : LowerComparison M N) {c : Principle} (hd : c.decided M) :
    c.holds N ↔ Comparison.predicted M c := by
  cases c with
  | Hp => exact iff_false_intro h.not_hp
  | K => exact h.k
  | T => exact h.t
  | A => exact h.a
  | B => exact h.b
  | J => exact h.j
  | V => exact h.v
  | Mp => exact h.mp
  | Al => exact h.al
  | Tr => exact h.tr
  | L => exact ⟨h.l_down, fun h ↦ (hd h).elim⟩
  | N => exact ⟨h.n_down, fun h ↦ (hd h).elim⟩
  | I => exact ⟨h.i_down, fun h ↦ (hd h).elim⟩
  | F => exact ⟨h.f_down, fun h ↦ (hd h).elim⟩

theorem test (h : LowerComparison M N) {t : Test} (hd : t.decided M) :
    t.holds N ↔ t.matchesAt (Comparison.predicted M) := by
  cases t with
  | yes c => exact h.reading (c := c) hd
  | no c => exact not_congr (h.reading (c := c) hd)

theorem row (h : LowerComparison M N) {r : Row} (hd : ∀ t ∈ r, t.decided M) :
    r.holds N ↔ ∀ t ∈ r, t.matchesAt (Comparison.predicted M) :=
  forall₂_congr fun t ht ↦ h.test (hd t ht)

end LowerComparison
end Internal

namespace Symmetric.High.FiniteSupport

variable {M : CTM.{u}} {κ : InfiniteCardinalIn M.carrier} {p : ZFSet.{u}}

theorem comparison (hb : LargeEnough κ) {G : Set ZFSet.{u}} (hg : IsGeneric (forcing κ) G) :
    LowerComparison M.carrier (model κ hg).carrier :=
  LowerComparison.of_agreement (e := agreement κ hg)
    (Agreement.protects_of_parts piBound_mem ⟨powersetIn_mem piBound_mem, κ.val,
      mem_cardSuccIn_of_isOrdinal κ.mem κ.card.1, hb⟩) (unions κ hg) (not_choice κ hg)

theorem force_failure (hb : LargeEnough κ) (hp : p ∈ (forcing κ).P)
    {c : Principle} (hn : ¬ c.holds M.carrier) : (system κ).Forces p c.statement.not := by
  apply System.force M hp
  exact fun _ hg _ ↦ mt ((comparison hb hg).descend c) hn

theorem forces_principle (hb : LargeEnough κ) (hp : p ∈ (forcing κ).P)
    (c : Principle) (hd : c.decided M.carrier) :
    (system κ).Forces p c.statement ↔ Comparison.predicted M.carrier c :=
  System.forces_iff_of_uniform M hp fun _ hg _ ↦ (comparison hb hg).reading hd

theorem forces_test (hb : LargeEnough κ) (hp : p ∈ (forcing κ).P)
    (t : Test) (hd : t.decided M.carrier) :
    (system κ).Forces p t.statement ↔ t.matchesAt (Comparison.predicted M.carrier) :=
  System.forces_iff_of_uniform M hp fun _ hg _ ↦ (comparison hb hg).test hd

theorem forces_row (hb : LargeEnough κ) (hp : p ∈ (forcing κ).P)
    (r : Row) (hd : ∀ t ∈ r, t.decided M.carrier) :
    (system κ).Forces p r.statement ↔ ∀ t ∈ r, t.matchesAt (Comparison.predicted M.carrier) :=
  System.forces_iff_of_uniform M hp fun _ hg _ ↦ (comparison hb hg).row hd

end Symmetric.High.FiniteSupport

end TopologyByExample.Forcing
