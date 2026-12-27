/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Maximum.Models
public import TopologyByExample.Forcing.Cichon.Reflection.AllTies
public import TopologyByExample.Forcing.Cichon.Reflection.SectionTransfer
public import TopologyByExample.Forcing.Collapse.CH

/-!
# A forcing step for every pattern

In a ground with a sufficiently small continuum the ccc construction
handles all the patterns directly. The all-equal pattern is also available
by a countably closed step over any nonconstant diagram. Strictness of
that extension follows from uniqueness of the diagram, even though it
adds no real.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Cichon Thinning Filter

/-- Ground sets used to compare the two representations of each ideal. -/
def HasTables (M : Set ZFSet.{u}) : Prop :=
  Sequence.table Clopen.value ∈ M ∧ Cylinder.table ∈ M

theorem HasTables.mono {M N : Set ZFSet.{u}} (h : HasTables M) (hs : M ⊆ N) :
    HasTables N :=
  ⟨hs h.1, hs h.2⟩

theorem HasTables.charts {M : Set ZFSet.{u}} [TransitiveModel M] (h : HasTables M) :
    HasCharts M :=
  HasCharts.of_tables h.1 h.2

theorem eventually_tables : ∀ᶠ s : Hull.{u} in hulls, HasTables s.model.carrier := by
  filter_upwards [Clopen.table_fixed, Cylinder.table_fixed] with s hn hm
  exact ⟨hn.2 ▸ s.mem_model hn.1, hm.2 ▸ s.mem_model hm.1⟩

/-- A forcing step with the prescribed internal cardinals and pattern of gaps. -/
structure DiagramStep (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (v : Fin 10 → ZFSet.{u}) (e : Pattern 4) : Prop where
  /-- The two tables are present already in the ground. -/
  tables : HasTables M.carrier
  /-- All names will refer to ground cardinals. -/
  cardinals : ∀ i, v i ∈ M.carrier ∧ IsCardinalIn M.carrier (v i)
  /-- The requested inequalities and equalities hold among those cardinals. -/
  gaps : Gaps v e
  /-- All generics give proper extensions and realise the same exact values. -/
  extensions : M.ForcesStrict P (fun N => ExactIn N.carrier v)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {v : Fin 10 → ZFSet.{u}} {e : Pattern 4}

theorem DiagramStep.pattern (h : DiagramStep M P v e) :
    M.ForcesStrict P (fun N => HasTables N.carrier ∧ PatternIn N.carrier e) := by
  intro G hg
  obtain ⟨hs, hv⟩ := h.extensions G hg
  exact ⟨hs, h.tables.mono hs.1, v, hv, h.gaps⟩

theorem admissible_step (he : Pattern.Admissible.{u} e) :
    ∀ᶠ s in hulls, ∃ P : ForcingPoset s.model.carrier, HasCCC s.model.carrier P ∧
      DiagramStep s.model P (entries s (Pattern.targets e he)) e := by
  filter_upwards [eventually_tables, maximum_ctm (Pattern.targets e he),
    eventually_gaps (Pattern.matches_targets e he)] with s ht h hg
  obtain ⟨hv, P, hp, hx⟩ := h
  refine ⟨P, hp, ht, hv, hg, fun G hG => ?_⟩
  exact ⟨(hx G hG).1.strict (subset_genericExtension _ hG.one_mem), (hx G hG).2⟩

private theorem strict_of_different {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] {e f : Pattern 4} (h : M ⊆ N) (he : PatternIn M e)
    (hf : PatternIn N f) (hne : e ≠ f) : M ⊂ N := by
  refine ⟨h, fun hs => ?_⟩
  have heq := h.antisymm hs
  subst N
  exact hne (he.unique hf)

/-- The old first uncountable cardinal names every new value. No real is added. -/
theorem collapse_step (ht : HasTables M.carrier) (he : PatternIn M.carrier e)
    (hne : e ≠ ⊥) :
    DiagramStep M (collapsePoset M.carrier) (fun _ => aleph1In M.carrier) ⊥ := by
  refine ⟨ht, fun _ => ⟨aleph1In_mem, isCardinalIn_aleph1In⟩, fun _ => rfl, fun G hg => ?_⟩
  have hr := SameReals.of_sigma_closed M collapsePoset_isSigmaClosed hg
  have hc := collapsePoset_CH M hg
  have hv := hr.all_equal hc he
  have ha : aleph1In (M.extend (collapsePoset M.carrier) hg).carrier = aleph1In M.carrier :=
    sigmaClosed_aleph1In_eq M _ collapsePoset_isSigmaClosed hg
  rw [ha] at hv
  exact ⟨strict_of_different hr.subset he (hr.all_ties hc he) hne, hv⟩

/-- The countably closed alternative is available with no ambient
hypothesis on the continuum. Its ground has all inequalities strict. -/
theorem collapse_over_maximum :
    ∃ M : CTM.{u}, PatternIn M.carrier ⊤ ∧
      DiagramStep M (collapsePoset M.carrier) (fun _ => aleph1In M.carrier) ⊥ := by
  have ha : Pattern.Admissible.{u} (⊤ : Pattern 4) := Or.inl ⟨0, rfl⟩
  obtain ⟨s, P, _, h⟩ := (admissible_step ha).exists
  obtain ⟨G, hg, _⟩ := exists_generic s.model P P.one_mem_P
  obtain ⟨_, ht, hp⟩ := h.pattern G hg
  exact ⟨s.model.extend P hg, hp, collapse_step ht hp (fun he => by
    have hh : true = false := congrFun he 0
    contradiction)⟩

/-- The disjunction records the chain condition actually needed in each case. -/
theorem diagram_step (e : Pattern 4) :
    ∃ (M : CTM.{u}) (P : ForcingPoset M.carrier) (v : Fin 10 → ZFSet.{u}),
      (HasCCC M.carrier P ∨ IsSigmaClosed M.carrier P) ∧ DiagramStep M P v e := by
  by_cases ha : Pattern.Admissible.{u} e
  · obtain ⟨s, P, hc, h⟩ := (admissible_step ha).exists
    exact ⟨s.model, P, _, Or.inl hc, h⟩
  have he : e = ⊥ := funext fun i =>
    Bool.eq_false_iff.mpr (fun hi => ha (Or.inl ⟨i, hi⟩))
  subst e
  obtain ⟨M, _, h⟩ := collapse_over_maximum.{u}
  exact ⟨M, _, _, Or.inr collapsePoset_isSigmaClosed, h⟩

end TopologyByExample.Forcing.Reflection
