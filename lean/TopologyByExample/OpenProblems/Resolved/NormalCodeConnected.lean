/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalCodeFibres
public import TopologyByExample.OpenProblems.Resolved.NormalCodeClean

/-!
# Connectedness of the real coordinate construction

A proposed clopen partition supplies a neighbourhood assignment on the whole space.
The generic points see it as a partition by two open sets on the real parameter space.
Both sides are seen by retaining two finite sets of coordinates in the model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces.Plain

variable (s : System (cfg False))

/-- Use all real inputs at base indices and all positive inputs at positive indices. -/
def input (i : Idx) (t : ℝ) : Value :=
  match s.rule i with
  | .pos _ => (Real.exp t, none)
  | _ => (t, none)

private theorem parameter (i : Idx) (v : Value) :
    ∃ t, s.raw i (input s i t) = s.raw i v := by
  unfold System.raw input
  cases e : s.rule i with
  | pos U =>
    refine ⟨Real.log (positive v.1), ?_⟩
    rw [Real.exp_log (positive_pos _)]
    exact Prod.ext (ite_eq_left (positive_pos _)) rfl
  | sep f => exact (no_sep s i f e).elim
  | _ => exact ⟨v.1, rfl⟩

private theorem params {R : Box} (hf : R.Finite) {x} (hx : x ∈ cell s.k R) :
    ∃ p : Param, ∀ i, Checks R i (s.raw i (input s i (p i))) := by
  choose v hv using s.possible id hf hx
  choose p hp using fun i => parameter s i (v i)
  exact ⟨p, fun i => by rw [hp]; exact hv i⟩

namespace Probe

variable {s} {V : Assign} (d : Probe s V)

/-- The generic point representing a parameter vector. -/
def point (p : Param) : Pt :=
  (d.rich (fun i => input s i (p i)) ∅ countable_empty).choose

/-- The point chosen for each parameter vector is generic. -/
theorem generic (p : Param) : d.point p ∈ d.G :=
  (d.rich (fun i => input s i (p i)) ∅ countable_empty).choose_spec.1

/-- The chosen point has the required inputs on the model. -/
theorem free_point (p : Param) {i : Idx} (hi : i ∈ d.M) :
    free i (d.point p) = input s i (p i) :=
  (d.rich (fun i => input s i (p i)) ∅ countable_empty).choose_spec.2.2 i hi

private theorem past (p q : Param) {i : Idx} (hi : i ∈ d.M) (he : EqOn p q (Iic i)) :
    s.k i (d.point p) = s.k i (d.point q) := by
  apply d.agree (d.generic p) (d.generic q) i hi
  intro j hj hji
  rw [d.free_point p hj, d.free_point q hj, he hji]

private theorem line (p : Param) {i : Idx} (hi : i ∈ d.M) :
    Continuous (fun t => (s.k i (d.point (update p i t))).1) := by
  classical
  have hv := s.valid i
  cases e : s.rule i <;> rw [e] at hv
  case base y =>
    convert continuous_id (X := ℝ) using 1
    funext t
    rw [s.value, d.free_point _ hi, e]
    simp [evaluate, input, e, d.clear _ (d.generic _) i hi y hv]
  case pos U =>
    have he (t : ℝ) : d.point (update p i t) ∈ U ↔ d.point p ∈ U := by
      have h (j : Idx) (hj : j ∈ d.M) (hlt : j < i) :
          s.k j (d.point (update p i t)) = s.k j (d.point p) := by
        apply d.past _ _ hj
        exact fun _ hk => update_of_ne (lt_of_le_of_lt hk hlt).ne _ _
      exact ⟨d.lock _ hi _ e _ (d.generic _) _ (d.generic _) h,
        d.lock _ hi _ e _ (d.generic _) _ (d.generic _) fun j hj hj' => (h j hj hj').symm⟩
    by_cases hx : d.point p ∈ U
    · convert Real.continuous_exp using 1
      funext t
      rw [s.value, d.free_point _ hi, e]
      simp [evaluate, input, e, (he t).mpr hx, positive, Real.exp_pos]
    · convert continuous_const (y := (0 : ℝ)) using 1
      funext t
      rw [s.value, e]
      simp [evaluate, mt (he t).mp hx]
  case sep => exact hv.1.elim
  case cut => exact hv.1.elim

open Classical in
/-- The real outputs visible to the model. -/
def observer : Observer where
  out p i := if i ∈ d.M then (s.k i (d.point p)).1 else 0
  past p q i he := by
    split
    next hi => exact congrArg Prod.fst (d.past p q hi he)
    · rfl
  cont p i := by
    by_cases hi : i ∈ d.M
    · simpa only [ite_eq_left hi] using d.line p hi
    · simp only [ite_eq_right hi]
      exact continuous_const

private theorem observed (p : Param) {i : Idx} (hi : i ∈ d.M) :
    (d.observer.out p i, none) = s.k i (d.point p) :=
  Prod.ext (ite_eq_left hi) (no_labels s i _).symm

/-- A safe box on model coordinates is met by a generic point. -/
theorem meet {R : Box} (hf : R.Finite) (hr : s.Safe R) {x} (hx : x ∈ cell s.k R)
    (hd : dom R ⊆ d.M) : ∃ p, d.point p ∈ cell s.k R := by
  obtain ⟨p, hp⟩ := params s hf hx
  refine ⟨p, s.lift hr _ ?_⟩
  intro i t ht
  have hi := hd (mem_dom ht)
  right
  refine ⟨d.clear _ (d.generic _) _ hi, ?_⟩
  rw [d.free_point p hi]
  exact hp i t ht

/-- Any union of classes of a monochromatic assignment is open in the parameter sense. -/
theorem pull (U : Set Pt) (hu : ∀ x y z, y ∈ V 0 x → z ∈ V 0 x → y ∈ U → z ∈ U) :
    d.observer.OpenAt d.M (d.point ⁻¹' U) := by
  intro p hp
  obtain ⟨R, hf, hd, hx, y, hy, hz⟩ := d.track 0 _ (d.generic p)
  obtain ⟨v, hv⟩ := params s hf hx
  refine ⟨dom R, hf.image _, hd, fun i => {a | Checks R i (a, none)}, v, fun i hi =>
    ⟨checks_open hf i, ?_⟩, fun q hq => hu y _ _ hy (hz _ (d.generic q) ?_) hp⟩
  · change Checks R i (d.observer.out p i, none)
    rw [d.observed p (hd hi)]
    exact hx i
  · intro i t ht
    have hi := hd (mem_dom ht)
    rcases hq i (mem_dom ht) with h | h
    · left
      rw [← d.observed q hi]
      exact h t ht
    · right
      rw [d.free_point q hi, h]
      exact hv i t ht

end Probe

/-- The system without closure or discrete separation instructions is connected. -/
theorem connected : @ConnectedSpace Pt s.space := by
  classical
  let := s.space
  refine connectedSpace_iff_clopen.mpr ⟨inferInstance, ?_⟩
  intro U hu
  by_contra! h
  obtain ⟨x, hx⟩ := h.1
  obtain ⟨z, hz⟩ := nonempty_compl.mpr h.2
  obtain ⟨R, hr, _, hm, ha, hs⟩ := s.refine_open id (D := univ)
    (fun _ _ _ _ => mem_univ _) hu.2 hx
  obtain ⟨T, ht, _, hm', ha', hs'⟩ := s.refine_open id (D := univ)
    (fun _ _ _ _ => mem_univ _) hu.1.isOpen_compl hz
  let V : Assign := fun _ y => if y ∈ U then U else Uᶜ
  have ho (n : ℕ) (y : Pt) : IsOpen (V n y) := by
    unfold V
    split
    · exact hu.2
    · exact hu.1.isOpen_compl
  have hv (n : ℕ) (y : Pt) : y ∈ V n y := by by_cases h : y ∈ U <;> simp [V, h]
  obtain ⟨d, hd⟩ := probe s V ho hv (dom R ∪ dom T)
    (((hr.image _).union (ht.image _)).countable)
  obtain ⟨p, hp⟩ := d.meet hr ha hm (subset_union_left.trans hd)
  obtain ⟨q, hq⟩ := d.meet ht ha' hm' (subset_union_right.trans hd)
  have he (a y w : Pt) (hy : y ∈ V 0 a) (hw : w ∈ V 0 a) : y ∈ U ↔ w ∈ U := by
    by_cases e : a ∈ U
    · exact iff_of_true (by simpa [V, e] using hy) (by simpa [V, e] using hw)
    · exact iff_of_false (by simpa [V, e] using hy) (by simpa [V, e] using hw)
  obtain ⟨r, ⟨h1, h2⟩, _⟩ := d.observer.join d.count _ _
    (d.pull U fun a y w hy hw => (he a y w hy hw).mp)
    (d.pull Uᶜ fun a y w hy hw => mt (he a y w hy hw).mpr)
    (fun r => em (d.point r ∈ U))
    ∅ (fun _ _ _ h => h.elim) p (hs hp) q (hs' hq) (eqOn_empty _ _)
  exact h2 h1

end TopologyByExample.OpenProblems.Resolved.CodedSpaces.Plain
