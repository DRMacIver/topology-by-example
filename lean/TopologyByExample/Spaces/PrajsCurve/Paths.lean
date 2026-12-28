/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.Spaces.PrajsCurve.Realization
import Mathlib.Tactic.Linarith

/-!
# Arcs in the charged limit

The walk refinement theorem produces paths, by assigning an interval
of time to each step and subdividing its interval at the next stage.
The path property works for every tower.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PrajsCurve

/-! ## A closed timed trace of a walk

Give both endpoints of each step its entire closed time interval. At a shared
endpoint of two intervals all the indicated states are in a single closed star.
-/

section

open Set Function Filter TopologicalSpace Topology

namespace Walk

variable {G : Graph} {x y z : G}

/-- The relation of possible states to times for a walk on a closed interval. -/
def trace {x y : G} (w : Walk x y) (c : Charge G) (a b : ℝ) : Set (ℝ × State G) :=
  match w with
  | .step _ => Icc a b ×ˢ {⟨x, c⟩, ⟨y, c + cost x y⟩}
  | .join u v =>
    u.trace c a ((a + b) / 2) ∪ v.trace (c + u.charge) ((a + b) / 2) b

theorem trace_step (h : G.edge x y) (c : Charge G) (a b : ℝ) :
    (step h).trace c a b = Icc a b ×ˢ {⟨x, c⟩, ⟨y, c + cost x y⟩} := rfl

theorem trace_join (u : Walk x y) (v : Walk y z) (c : Charge G) (a b : ℝ) :
    (u.join v).trace c a b =
      u.trace c a ((a + b) / 2) ∪ v.trace (c + u.charge) ((a + b) / 2) b := rfl

variable {c : Charge G} {a b t : ℝ} {r s : State G}

theorem trace_closed (w : Walk x y) (c : Charge G) (a b : ℝ) : IsClosed (w.trace c a b) := by
  induction w generalizing c a b with
  | step => exact isClosed_Icc.prod (isClosed_discrete _)
  | join u v ih ih' => exact (ih _ _ _).union (ih' _ _ _)

theorem trace_bounds {w : Walk x y} (h : (t, s) ∈ w.trace c a b) : t ∈ Icc a b := by
  induction w generalizing c a b with
  | step => exact h.1
  | join u v ih ih' =>
    rw [trace_join] at h
    rcases h with h | h
    · obtain ⟨h₁, h₂⟩ := ih h
      exact ⟨h₁, by linarith⟩
    obtain ⟨h₁, h₂⟩ := ih' h
    exact ⟨by linarith, h₂⟩

theorem trace_source (w : Walk x y) (c : Charge G) (hab : a < b) :
    (a, (⟨x, c⟩ : State G)) ∈ w.trace c a b := by
  induction w generalizing a b with
  | step => exact ⟨left_mem_Icc.mpr hab.le, Or.inl rfl⟩
  | join u v ih _ =>
    rw [trace_join]
    exact mem_union_left _ (ih (by linarith))

theorem trace_target (w : Walk x y) (c : Charge G) (hab : a < b) :
    (b, (⟨y, c + w.charge⟩ : State G)) ∈ w.trace c a b := by
  induction w generalizing c a b with
  | step => exact ⟨right_mem_Icc.mpr hab.le, Or.inr rfl⟩
  | join u v _ ih =>
    rw [trace_join, charge_join, ← add_assoc]
    exact mem_union_right _ (ih _ (by linarith))

theorem trace_covers (w : Walk x y) (c : Charge G) (ht : t ∈ Icc a b) :
    ∃ s, (t, s) ∈ w.trace c a b := by
  induction w generalizing c a b with
  | step => exact ⟨_, ht, Or.inl rfl⟩
  | join u v ih ih' =>
    rw [trace_join]
    rcases le_total t ((a + b) / 2) with h | h
    · obtain ⟨s, hs⟩ := ih c ⟨ht.1, h⟩
      exact ⟨s, mem_union_left _ hs⟩
    obtain ⟨s, hs⟩ := ih' (c + u.charge) ⟨h, ht.2⟩
    exact ⟨s, mem_union_right _ hs⟩

theorem valid_end (w : Walk x y) {o : G} (h : State.Valid o ⟨x, c⟩) :
    State.Valid o ⟨y, c + w.charge⟩ := by
  obtain ⟨u, hu⟩ := (show ∃ u : Walk o x, u.charge = c from h)
  exact ⟨u.join w, congrArg (· + w.charge) hu⟩

theorem trace_valid {w : Walk x y} {o : G} (h : State.Valid o ⟨x, c⟩)
    (hs : (t, s) ∈ w.trace c a b) : State.Valid o s := by
  induction w generalizing c a b with
  | step e =>
    rw [trace_step] at hs
    rcases hs.2 with h' | h'
    · exact (show s = _ from h').symm ▸ h
    exact (show s = _ from h').symm ▸ (step e).valid_end h
  | join u v ih ih' =>
    rw [trace_join] at hs
    exact hs.elim (ih h) (ih' (u.valid_end h))

theorem trace_first_adj {w : Walk x y} (hab : a < b) (hs : (a, s) ∈ w.trace c a b) :
    State.Adj ⟨x, c⟩ s := by
  induction w generalizing a b with
  | step e =>
    rw [trace_step] at hs
    rcases hs.2 with h | h
    · exact (show s = _ from h).symm ▸ State.adj_self _
    exact (show s = _ from h).symm ▸ (show State.Adj _ _ from ⟨e, rfl⟩)
  | join u v ih _ =>
    rw [trace_join] at hs
    rcases hs with h | h
    · exact ih (by linarith) h
    linarith [(trace_bounds h).1]

theorem trace_last_adj {w : Walk x y} (hab : a < b) (hs : (b, s) ∈ w.trace c a b) :
    State.Adj ⟨y, c + w.charge⟩ s := by
  induction w generalizing c a b with
  | step e =>
    rw [trace_step] at hs
    rcases hs.2 with h | h
    · apply State.Adj.symm
      exact (show s = _ from h).symm ▸ (show State.Adj _ _ from ⟨e, rfl⟩)
    exact (show s = _ from h).symm ▸ State.adj_self _
  | join u v _ ih =>
    rw [trace_join] at hs
    rw [charge_join, ← add_assoc]
    rcases hs with h | h
    · linarith [(trace_bounds h).2]
    exact ih (by linarith) h

private theorem trace_join_adj {v : Walk y z} {u : Walk x y}
    (hab : a < b) (hr : (t, r) ∈ u.trace c a ((a + b) / 2))
    (hs : (t, s) ∈ v.trace (c + u.charge) ((a + b) / 2) b) :
    ∃ w, State.Adj w r ∧ State.Adj w s := by
  obtain rfl := le_antisymm (trace_bounds hr).2 (trace_bounds hs).1
  exact ⟨_, trace_last_adj (by linarith) hr, trace_first_adj (by linarith) hs⟩

theorem trace_star {w : Walk x y} (hab : a < b) (hr : (t, r) ∈ w.trace c a b)
    (hs : (t, s) ∈ w.trace c a b) : ∃ v, State.Adj v r ∧ State.Adj v s := by
  induction w generalizing c a b with
  | @step x y e =>
    rw [trace_step] at hr hs
    have h (u : State G) (hu : u ∈ ({⟨x, c⟩, ⟨y, c + cost x y⟩} : Set (State G))) :
        State.Adj ⟨x, c⟩ u := by
      simp only [mem_insert_iff, mem_singleton_iff] at hu
      rcases hu with rfl | rfl
      · exact State.adj_self _
      exact ⟨e, rfl⟩
    exact ⟨_, h _ hr.2, h _ hs.2⟩
  | join u v ih ih' =>
    rw [trace_join] at hr hs
    rcases hr with hr | hr <;> rcases hs with hs | hs
    · exact ih (by linarith) hr hs
    · exact trace_join_adj hab hr hs
    · obtain ⟨w, h, k⟩ := trace_join_adj hab hs hr
      exact ⟨w, k, h⟩
    exact ih' (by linarith) hr hs

end Walk

end

/-! ## Projection of the timed walks

When a parent step is subdivided, every state in a child interval projects
to one of the two endpoint states of the parent step.
-/

section

open Set Function Filter TopologicalSpace Topology

variable {G H : Graph} {p : H → G} {x y : H} {i j : G} {a b t : ℝ}
  {w : Walk x y} {c : Charge H} {s : State H}

theorem Walk.Inside.trace_pair (h : w.Inside (p ⁻¹' {i, j}))
    (hs : (t, s) ∈ w.trace c a b) :
    p s.pos ∈ ({i, j} : Set G) ∧ push p s.charge = push p c + cost (p x) (p s.pos) := by
  induction w generalizing c a b with
  | @step x y e =>
    rw [Walk.trace_step] at hs
    have h' := hs.2
    simp only [mem_insert_iff, mem_singleton_iff] at h'
    change s = _ ∨ s = _ at h'
    rcases h' with rfl | rfl
    · refine ⟨h.1, ?_⟩
      change push p c = push p c + cost (p x) (p x)
      rw [cost_self, add_zero]
    exact ⟨h.2, rfl⟩
  | join u v ih ih' =>
    rw [Walk.trace_join] at hs
    rcases hs with hs | hs
    · exact ih h.1 hs
    obtain ⟨he, hk⟩ := ih' h.2 hs
    refine ⟨he, ?_⟩
    rw [hk, push_add, h.1.charge_pair, add_assoc, cost_pair (a := i)
      (b := j) (mem_preimage.mp h.1.left) (mem_preimage.mp h.1.right) he]

theorem Expands.trace {u : Walk i j} (h : Expands p u w) (hs : (t, s) ∈ w.trace c a b) :
    (t, s.map p) ∈ u.trace (push p c) a b := by
  induction h generalizing c a b with
  | @step i j e x y w hx hy hi hr =>
    obtain ⟨h, he⟩ := hi.trace_pair hs
    rw [hx] at he
    rw [Walk.trace_step]
    refine ⟨Walk.trace_bounds hs, ?_⟩
    rcases (show p s.pos = i ∨ p s.pos = j from h) with h | h
    · rw [h, cost_self, add_zero] at he
      exact .inl (State.ext h he)
    rw [h] at he
    exact .inr (State.ext h he)
  | join h _ ih ih' =>
    rw [Walk.trace_join] at hs ⊢
    rcases hs with hs | hs
    · exact mem_union_left _ (ih hs)
    have e := ih' hs
    rw [push_add, h.charge] at e
    exact mem_union_right _ e

end

/-! ## Path connectedness of the covering realization

Choose a full walk between the two indicated states at every level, each
obtained by refining the previous walk. The closed time relations have a
common solution at each parameter and any two solutions are adjacent.
-/

section

open Set Function Filter TopologicalSpace Topology

namespace Tower

variable {T : Tower} (x y : T.Raw)

/-- A full walk connecting the specified states at one level. -/
def Trip (n : ℕ) := {w : Walk (T.read n x).pos (T.read n y).pos //
    w.Full ∧ w.charge = (T.read n y).charge + (T.read n x).charge}

theorem trip_exists (n : ℕ) : Nonempty (Trip x y n) := by
  obtain ⟨u, hu⟩ := (T.read_valid n y).shift (T.read_valid n x)
  obtain ⟨v, hv, e⟩ := Walk.full_charge (T.conn n) u
  exact ⟨⟨v, hv, e.trans hu⟩⟩

theorem trip_next (n : ℕ) (w : Trip x y n) :
    ∃ v : Trip x y (n + 1), Expands (T.down n) w.val v.val := by
  obtain ⟨v⟩ := trip_exists x y (n + 1)
  have e (z : T.Raw) :
      push (T.down n) (T.read (n + 1) z).charge = (T.read n z).charge :=
    congrArg State.charge (T.read_down n z)
  have hp : push (T.down n) v.val.charge = w.val.charge := by
    rw [w.property.2, v.property.2, push_add, e, e]
  obtain ⟨u, hu, he⟩ := Expands.prescribe (T.epi n) w.property.1
    (congrArg State.pos (T.read_down n x)) (congrArg State.pos (T.read_down n y)) v.val hp
  exact ⟨⟨u, hu.full (T.epi n) w.property.1, he.trans v.property.2⟩, hu⟩

variable {x y}

/-- A single closed requirement on time and thread. -/
def atTime {n : ℕ} (w : Trip x y n) (t : unitInterval) (z : T.Raw) : Prop :=
  (t.val, T.read n z) ∈ w.val.trace (T.read n x).charge 0 1

theorem closed_atTime {n : ℕ} (w : Trip x y n) :
    IsClosed {p : unitInterval × T.Raw | atTime w p.1 p.2} :=
  (w.val.trace_closed _ _ _).preimage
    ((continuous_subtypeVal.comp continuous_fst).prodMk ((T.read_cont n).comp continuous_snd))

theorem exists_atTime {n : ℕ} (w : Trip x y n) (t : unitInterval) :
    ∃ z : T.Raw, atTime w t z := by
  obtain ⟨s, hs⟩ := w.val.trace_covers (T.read n x).charge t.property
  have hv := Walk.trace_valid (o := T.root n) (T.read_valid n x) hs
  obtain ⟨z, hz⟩ := T.realizes hv
  refine ⟨z, ?_⟩
  rw [atTime, show T.read n z = s from hz]
  exact hs

theorem atTime_down {n : ℕ} {w : Trip x y n} {v : Trip x y (n + 1)}
    (h : Expands (T.down n) w.val v.val) (t : unitInterval) (z : T.Raw)
    (hv : atTime v t z) : atTime w t z := by
  have e := h.trace hv
  have e' : push (T.down n) (T.read (n + 1) x).charge = (T.read n x).charge :=
    congrArg State.charge (T.read_down n x)
  rw [T.read_down n z, e'] at e
  exact e

theorem atTime_unique (w : ∀ n, Trip x y n) {t : unitInterval} {a b : T.Raw}
    (ha : ∀ n, atTime (w n) t a) (hb : ∀ n, atTime (w n) t b) :
    T.point a = T.point b := by
  apply T.point_eq.mpr
  intro n
  obtain ⟨z, hz, he⟩ := Walk.trace_star zero_lt_one (ha (n + 1)) (hb (n + 1))
  rw [← T.read_down n a, ← T.read_down n b]
  exact State.two_steps (T.tight n) (T.epi n) hz he

theorem atTime_zero {n : ℕ} (w : Trip x y n) : atTime w 0 x :=
  w.val.trace_source _ zero_lt_one

theorem atTime_one {n : ℕ} (w : Trip x y n) : atTime w 1 y := by
  have h := w.val.trace_target (T.read n x).charge (show (0 : ℝ) < 1 from zero_lt_one)
  rw [w.property.2, ← add_assoc, cancelMiddle] at h
  exact h

theorem joined_points (x y : T.Raw) : Joined (T.point x) (T.point y) := by
  obtain ⟨z⟩ := trip_exists x y 0
  obtain ⟨w, -, hw⟩ := choose_steps (A := Trip x y)
    (fun n u v ↦ Expands (T.down n) u.val v.val) (trip_next x y) z
  let R (t : unitInterval) (a : T.Raw) := ∀ n, atTime (w n) t a
  have hc : IsClosed {z : unitInterval × T.Raw | R z.1 z.2} := by
    simp only [R, ofPred_forall]
    exact isClosed_iInter fun n ↦ closed_atTime (w n)
  have hs (t) : ∃ a, R t a :=
    choose_nested (fun n ↦ atTime (w n) t)
      (fun n ↦ (closed_atTime (w n)).preimage (continuous_const.prodMk continuous_id))
      (fun n ↦ atTime_down (hw n) t) (fun n ↦ exists_atTime (w n) t)
  obtain ⟨f, hf, he⟩ := map_of_relation (R := R) hc continuous_id T.point_cont surjective_id hs
    (fun s t _ _ h h' e ↦ atTime_unique w ((show s = t from e) ▸ h) h')
  exact ⟨⟨⟨f, hf⟩, he (fun n ↦ atTime_zero (w n)), he (fun n ↦ atTime_one (w n))⟩⟩

instance (T : Tower) : PathConnectedSpace T.Space where
  nonempty := ⟨T.point T.base⟩
  joined a b := by
    obtain ⟨x, rfl⟩ := T.point_surj a
    obtain ⟨y, rfl⟩ := T.point_surj b
    exact joined_points x y

end Tower

end

end TopologyByExample.PrajsCurve
