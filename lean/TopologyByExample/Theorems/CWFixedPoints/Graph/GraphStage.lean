/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Graph.Reserve
public import TopologyByExample.Theorems.CWFixedPoints.Graph.GraphPlan
public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Finish
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The initial graph and all later cells

A vertex assigned to a cell contributes one. Each edge has one terminal
crossing contributing minus one to its recipient. A finite family of
additional pairs realizes every correction permitted by a shared interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Tower

variable {X : Type} [TopologicalSpace X] [T2Space X] {n : ℕ} (T : Tower X n)
  (G : EdgeSpace (T.stage 0).carrier)

theorem graph_plan
    (hv : ∀ v, ∃ i, (T.stage 0).incl (G.vertex v) ∈ range (T.wall i))
    (he : ∀ e, ∀ r < (1 : ℝ), ∃ i, ∃ x ∈ reach (T.edge G e) (T.wall i), r < x) :
    ∃ q : Fin n → ℤ, ∀ P : Pairs (T.shared G), ∃ Q : Plan (T.stage 0).incl T.accepts,
      Q.Realized ∧ ∀ i, Q.charge i = q i + P.charge i := by
  choose v hv using hv
  obtain ⟨r, hr, hr'⟩ := T.reserve G
  choose d x hx hx' using fun e ↦ he e r hr
  choose A ha hq hd using fun e ↦ crossing_last (hx e) (hx' e)
  refine ⟨fun i ↦ (∑ a, unitCharge (v a) i) + (∑ e, if d e = i then (-1 : ℤ) else 0),
    fun P ↦ ?_⟩
  obtain ⟨f, B, hb, hq', hneg, hpos, hdis⟩ := T.choose_pairs G hr' P
  have hsep (e : G.E) (a : P.Key) : Disjoint (A e).zone (B a).zone :=
    disjoint_left.mpr fun _ hu hw ↦ (lt_asymm (ha _ hu) (hb _ hw))
  let L : G.Layout (G.E ⊕ P.Key) :=
    { edge := Sum.elim id f
      pair := Sum.elim A B
      separate := by
        rintro (e | a) (e' | b) h h'
        · exact (h' (congrArg Sum.inl h)).elim
        · exact hsep e b
        · exact (hsep e' a).symm
        exact hdis (fun he ↦ h' (congrArg Sum.inr he))
      terminal := fun e ↦ ⟨.inl e, rfl, hq e⟩ }
  have hc (a : G.E ⊕ P.Key) (h : (L.pair a).q < 1) : a ∈ range Sum.inr := by
    rcases a with e | b
    · exact (h.ne (hq e)).elim
    exact mem_range_self _
  obtain ⟨Q, hQ, h⟩ := L.assign (T.stage 0).incl T.accepts v (Sum.elim d P.loss)
    P.gain Sum.inr Sum.inr_injective hq' hc (fun a ↦ T.accepts_const _ (hv a)) (by
      rintro (e | a)
      · exact hd e
      exact hneg a) hpos
  refine ⟨Q, hQ, fun i ↦ ?_⟩
  rw [h, Fintype.sum_sum_type, Pairs.charge, Finset.sum_sub_distrib]
  have hneg' : (∑ a, if P.loss a = i then (-1 : ℤ) else 0) =
      -(∑ a, unitCharge (P.loss a) i) := by
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun a _ ↦ ?_
    by_cases ha : P.loss a = i <;> simp [ha, unitCharge]
  simp only [Sum.elim_inl, Sum.elim_inr]
  change (∑ a, unitCharge (v a) i) +
    (((∑ e, if d e = i then (-1 : ℤ) else 0) +
      ∑ a, if P.loss a = i then (-1 : ℤ) else 0) + ∑ a, unitCharge (P.gain a) i) = _
  rw [hneg']
  abel

/-- The union of a graph and a connected family of high cells of total
Euler characteristic zero lacks the fixed point property. -/
theorem graph_motion
    (hv : ∀ v, ∃ i, (T.stage 0).incl (G.vertex v) ∈ range (T.wall i))
    (he : ∀ e, ∀ r < (1 : ℝ), ∃ i, ∃ x ∈ reach (T.edge G e) (T.wall i), r < x)
    (hc : ∀ i j, Relation.EqvGen (fun i j ↦ T.linked i j ∨ T.shared G i j) i j)
    (hχ : EulerCharacteristicZeroSpace (T.stage n).carrier) :
    ¬ FixedPointProperty (T.stage n).carrier := by
  obtain ⟨q, hq⟩ := T.graph_plan G hv he
  exact T.finish (T.shared G) (T.shared_symm G) hc q hq hχ

assert_standard_axioms graph_motion

end TopologyByExample.FixedPointIndex.Tower
