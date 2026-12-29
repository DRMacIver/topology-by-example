/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Club.Formula
public import TopologyByExample.Forcing.MarkedTree.Club.Generic
public import TopologyByExample.Forcing.MarkedTree.Club.Stable
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Scheduling the marked club step

Each stage reads a set of countable ordinals from the current table and
filter. The finite club forcing preserves the reflection requirement and
provides a covering club on the original ordinal, so the conclusion passes
to any later extension in which that ordinal is again the first uncountable
ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree.Club

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {T c g : ZFSet.{u}}

local notation "κ" => aleph1In V

/-- The ordinal, natural numbers, finite supports and ground tables. -/
def parameters (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 2 => aleph1In V
  | 3 => ZFSet.omega
  | 4 => finSubsetsIn V (ZFSet.prod (aleph1In V) (aleph1In V))
  | 5 => ProperIteration.limits (aleph1In V)
  | 6 => tree (aleph1In V) T
  | 7 => marks (aleph1In V) T
  | _ => ∅

theorem form_iff (hT : T ∈ V) (hW : V ⊆ W) (hc : c ∈ W) (hg : g ∈ W) (x y : ZFSet.{u}) :
    Formula.form (Iterand.assign (parameters V T) c g x y) ↔
      (poset (hW aleph1In_mem) (hW hT)
        (target_mem (hW aleph1In_mem) (read_mem (hW aleph1In_mem) hc hg))).Le x y := by
  have hs (p : ZFSet.{u}) :
      p ∈ finSubsetsIn V (ZFSet.prod κ κ) ∧
        Formula.Test κ ZFSet.omega (ProperIteration.limits κ) c g (tree κ T) (marks κ T) p ↔
        Cond κ T (target κ (read κ c g)) p := by
    rw [Formula.test_iff isOrdinal_aleph1In, mem_finSubsetsIn_iff (prod_mem aleph1In_mem
      aleph1In_mem)]
    exact ⟨fun h ↦ ⟨h.1.1, h.1.2, h.2⟩, fun h ↦ ⟨⟨h.sub, h.fin⟩, h.good⟩⟩
  exact (and_congr (hs x) (and_congr_left' (hs y))).trans (le_iff _ _ _).symm

/-- The finite club step for the given family of labels. -/
def described (hT : T ∈ V) : Iterand.Described V where
  form _ := Formula.form
  par := parameters V T
  X := ZFSet.prod κ κ
  one := ∅
  pure := Formula.pure_form.toPureFormula
  par_mem i := by
    unfold parameters
    split
    exacts [aleph1In_mem, omega_mem, finSubsetsIn_mem (prod_mem aleph1In_mem aleph1In_mem),
      ProperIteration.limits_mem aleph1In_mem, tree_mem aleph1In_mem hT,
      marks_mem aleph1In_mem hT, empty_mem _]
  X_mem := prod_mem aleph1In_mem aleph1In_mem
  one_mem := empty_mem _
  one_subset := ZFSet.empty_subset _
  poset _ _ hW _ _ hc hg := poset (hW aleph1In_mem) (hW hT)
    (target_mem (hW aleph1In_mem) (read_mem (hW aleph1In_mem) hc hg))
  poset_one _ _ _ _ _ _ _ := rfl
  poset_subset _ _ _ _ _ _ _ _ hp := ((mem_poset _ _ _).mp hp).sub
  form_iff _ _ hW _ _ hc hg x _ y _ := form_iff hT hW hc hg x y

private theorem stable_of_eq {α Y : ZFSet.{u}} (hα : α ∈ W) (he : aleph1In W = α)
    (hT : T ∈ W) (ht : Labels α T) (hY : Y ∈ W) :
    Stable T (poset hα hT (target_mem hα hY)) := by
  subst α
  exact stable_poset hT ht hY

/-- Stability of the marked club iterand at stages preserving the first
uncountable ordinal. -/
theorem stable (hT : T ∈ V) (ht : Labels κ T) {N : CTM.{u}} (hN : V ⊆ N.carrier)
    (h1 : aleph1In N.carrier = κ) (hc : c ∈ N.carrier) (hg : g ∈ N.carrier) :
    Stable T ((described hT).poset N.carrier hN hc hg) :=
  stable_of_eq (hN aleph1In_mem) h1 (hN hT) ht (read_mem (hN aleph1In_mem) hc hg)

/-- The covering club supplied by the stage. The target is exactly the
interpretation of the bookkeeping table `c` by the filter `g`. -/
theorem exists_club (hT : T ∈ V) (ht : Labels κ T) {N : CTM.{u}} (hN : V ⊆ N.carrier)
    (_h1 : aleph1In N.carrier = κ) (hc : c ∈ N.carrier) (hg : g ∈ N.carrier)
    (H : Set ZFSet.{u}) (hH : IsGeneric ((described hT).poset N.carrier hN hc hg) H) :
    ∃ D ∈ (N.extend _ hH).carrier, IsClubInAt κ D ∧
      Covers T (ZFSet.sep (fun i ↦ ∃ p ∈ g, ZFSet.pair p i ∈ c) κ) D :=
  generic_club (hN aleph1In_mem) (hN hT) (read_mem (hN aleph1In_mem) hc hg)
    isLimitOrdinal_aleph1In ht hH
    (subset_genericExtension _ hH.one_mem (hN aleph1In_mem))
    (genericSet_mem_genericExtension _ hH.toIsFilter)

assert_standard_axioms stable
assert_standard_axioms exists_club

end TopologyByExample.Forcing.MarkedTree.Club
