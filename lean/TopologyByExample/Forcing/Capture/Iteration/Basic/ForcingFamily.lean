/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.NameGraphs
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Formula

/-!
# Definable families of forcing orders

One can choose a sequence of names by recursion even when successive
names are interpreted in different forcing extensions. The key is to
work with names for subsets of a common set of labels. We characterize
the correctness of one row by a definable predicate on the preceding
table, the current index and the proposed relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureIteration

/-- A definable family of forcings with a common top element and condition bound. -/
structure ForcingFamily (V : Set ZFSet.{u}) [TransitiveModel V] (D : ZFSet.{u}) where
  /-- The order for each index. -/
  poset : ∀ i, i ∈ D → ForcingPoset V
  /-- Definability of the condition sets and orders together. -/
  graph : Definable3 V fun i A l ↦ ∃ h : i ∈ D, A = (poset i h).P ∧ l = (poset i h).le
  /-- A common set containing the conditions. -/
  bound : ZFSet.{u}
  bound_mem : bound ∈ V
  sub : ∀ i, ∀ h : i ∈ D, (poset i h).P ⊆ bound
  /-- A common top element. -/
  one : ZFSet.{u}
  one_mem : one ∈ V
  top : ∀ i, ∀ h : i ∈ D, (poset i h).one = one

namespace ForcingFamily

open ForcingPoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {D T Z i B R : ZFSet.{u}} {α : Requirement.{u}}

/-- The space of relations that can be chosen at a stage of the recursion. -/
def rows (Q : ForcingFamily V D) (T : ZFSet.{u}) :=
  powersetIn V (ZFSet.prod Q.bound T)

theorem rows_mem (Q : ForcingFamily V D) (ht : T ∈ V) : Q.rows T ∈ V :=
  powersetIn_mem (prod_mem Q.bound_mem ht)

/-- A row is accepted in every extension by the forcing at this index.
The new row, the index with its fixed parameters, the earlier ground
table and the generic are available to the test in the extension. -/
def Accepts (Q : ForcingFamily M.carrier D) (α : Requirement.{u}) (T Z : ZFSet.{u})
    (hi : i ∈ D) (B R : ZFSet.{u}) : Prop :=
  ∀ G, ∀ hg : IsGeneric (Q.poset i hi) G,
    α.test (M.extend _ hg).carrier ((Q.poset i hi).readRelation G T R)
      (ZFSet.pair i Z) B (genericSet (Q.poset i hi) G)

/-- The ground predicate for testing a candidate row. -/
def Step (Q : ForcingFamily V D) (α : Requirement.{u}) (T Z i B R : ZFSet.{u}) : Prop :=
  ∃ A ∈ V, ∃ l ∈ V, (∃ h : i ∈ D, A = (Q.poset i h).P ∧ l = (Q.poset i h).le) ∧
    ∃ g ∈ V, GenericGraph V Q.one A g ∧ ∃ n ∈ V, RelationGraph V Q.one T A R n ∧
      α.Forced V A l Q.one n (check Q.one (ZFSet.pair i Z)) (check Q.one B) g

private theorem checkAt {x : (ℕ → ZFSet.{u}) → ZFSet.{u}} {o : ZFSet.{u}} (ho : o ∈ V)
    (hx : DefTerm V x) : DefTerm V (fun ρ ↦ check o (x ρ)) :=
  .app1 ((definable2_check ho).reindex (fun | 0 => 1 | _ => 0) |>.of_iff fun _ _ ↦ Iff.rfl)
    (fun _ h ↦ check_mem ho h) hx

theorem step_def (Q : ForcingFamily V D) (α : Requirement.{u}) (ht : T ∈ V) (hz : Z ∈ V) :
    Definable3 V (Q.Step α T Z) := by
  unfold Step
  zfdef [Q.graph, genericGraph_def Q.one_mem, relationGraph_def Q.one_mem ht]
  exact α.forced_term (.var 3) (.var 2) (.const Q.one_mem) (.var 0)
    (checkAt Q.one_mem (.pair (.var 4) (.const hz))) (checkAt Q.one_mem (.var 5)) (.var 1)

/-- The forcing predicate agrees with the direct test in every generic extension. -/
theorem step_iff (Q : ForcingFamily M.carrier D) (ht : T ∈ M.carrier) (hz : Z ∈ M.carrier)
    (hi : i ∈ M.carrier) (hi' : i ∈ D) (hb : B ∈ M.carrier) (hr : R ∈ M.carrier) :
    Q.Step α T Z i B R ↔ Q.Accepts α T Z hi' B R := by
  let P := Q.poset i hi'
  have hn : CaptureIteration.Name P (P.relationName T R) :=
    ⟨P.relationName_mem ht hr, P.isName_relationName T R⟩
  have hg : CaptureIteration.Name P (gDot P.P P.one) := ⟨gDot_mem P, isName_gDot P.one_mem_P⟩
  have hc {x : ZFSet.{u}} (hx : x ∈ M.carrier) : CaptureIteration.Name P (check P.one x) :=
    ⟨check_mem P.one_mem hx, isName_check P.one_mem_P x⟩
  have h : α.Forced M.carrier P.P P.le P.one (P.relationName T R)
      (check P.one (ZFSet.pair i Z)) (check P.one B) (gDot P.P P.one) ↔
        Q.Accepts α T Z hi' B R := by
    rw [α.forced_iff hn (hc (pair_mem hi hz)) (hc hb) hg P.one_mem_P]
    refine forall₂_congr fun G hG ↦ ?_
    rw [val_relationName hG, val_check hG.one_mem, val_check hG.one_mem,
      val_gDot hG.toIsFilter]
    exact ⟨fun h ↦ h hG.one_mem, fun h _ ↦ h⟩
  rw [← h, Step, ← Q.top i hi']
  constructor
  · rintro ⟨_, -, _, -, ⟨_, rfl, rfl⟩, g, hg', hgg, n, hn', hnn, h⟩
    rwa [(genericGraph_iff (P := P) hg').mp hgg,
      (relationGraph_iff (P := P) ht hr hn').mp hnn] at h
  exact fun h ↦ ⟨_, P.P_mem, _, P.le_mem, ⟨hi', rfl, rfl⟩, _, hg.mem,
    (genericGraph_iff (P := P) hg.mem).mpr rfl, _, hn.mem,
    (relationGraph_iff (P := P) ht hr hn.mem).mpr rfl, h⟩

end ForcingFamily

end TopologyByExample.Forcing
