/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Instances.Irrational

/-!
# A regularly submetrizable Moore space

At each node place one vertex for every irrational number. Between a node
and a child labelled by a natural number and a rational, insert isolated
edges joining suitable pairs of vertices. The natural number measures
closeness at the parent end. At the child end use the distance from the
parent's irrational number to the child's rational label. In a separate
metrizable topology each vertex has closed stars. A Baire category
argument transmits lower bounds for continuous functions down the levels,
preventing complete regularity at an extra point above all the levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.MooreTails

open HoustonAndNadlerContinua

noncomputable section

private def radius (k : ℕ) : ℝ := 1 / ((k : ℝ) + 1)

private theorem small {ε : ℝ} (h : 0 < ε) : ∃ k, radius k < ε :=
  ((tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds h))).exists

private theorem anti : Antitone radius := by
  intro i j h
  exact one_div_le_one_div_of_le (by positivity) (by gcongr)

private abbrev Label := (range ((↑) : ℚ → ℝ))ᶜ

@[ext] private structure Node where
  n : ℕ
  key : ℕ → ℕ
  tag : ℕ → ℚ
  below : ∀ i, i < n → key i = 0
  low : ∀ i, i ≤ n → tag i = 0

@[ext] private structure Vertex where
  a : Node
  x : ↥Label

private def Vertex.label (v : Vertex) (i : ℕ) : ℝ :=
  if i = v.a.n then v.x else (v.a.tag i : ℝ)

@[ext] private structure Edge where
  c : Vertex
  p : Vertex
  level : p.a.n = c.a.n + 1
  key : ∀ i, p.a.n ≤ i → c.a.key i = p.a.key i
  label : ∀ i, p.a.n < i → c.label i = p.label i
  near : |p.x.val - (c.a.tag p.a.n : ℝ)| ≤ radius (c.a.key c.a.n)

private def Edge.gap (e : Edge) : ℝ := |e.p.x.val - (e.c.a.tag e.p.a.n : ℝ)|

private theorem Edge.pos (e : Edge) : 0 < e.gap :=
  abs_pos.mpr (sub_ne_zero.mpr (fun h ↦ e.p.x.property ⟨_, h.symm⟩))

private inductive Space
  | pt (v : Vertex)
  | link (e : Edge)
  | pole

open Space

private def star (k : ℕ) : Space → Set Space
  | pole => {z | match z with
    | pole => True
    | pt v => k < v.a.n
    | link e => k ≤ e.c.a.n}
  | pt v => {z | match z with
    | pole => False
    | pt w => w = v
    | link e => (e.c = v ∧ e.gap ≤ radius k) ∨ (e.p = v ∧ k ≤ e.c.a.key e.c.a.n)}
  | link e => {link e}

private theorem self (z : Space) (k : ℕ) : z ∈ star k z := by
  cases z <;> simp [star]

private theorem nested {k l : ℕ} (h : k ≤ l) (z : Space) : star l z ⊆ star k z := by
  match z with
  | pole =>
    rintro (_ | _ | _) hz <;> simp [star] at * <;> omega
  | pt v =>
    rintro (w | e | _) hz
    · exact hz
    · rcases hz with ⟨he, hh⟩ | ⟨he, hh⟩
      · exact Or.inl ⟨he, hh.trans (anti h)⟩
      · exact Or.inr ⟨he, h.trans hh⟩
    · exact hz
  | link _ => exact Subset.rfl

private instance fine : TopologicalSpace Space where
  IsOpen S := ∀ z ∈ S, ∃ k, star k z ⊆ S
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter _ _ hs ht := by
    intro z hz
    obtain ⟨k, hk⟩ := hs z hz.1
    obtain ⟨l, hl⟩ := ht z hz.2
    exact ⟨max k l, subset_inter ((nested (le_max_left k l) z).trans hk)
      ((nested (le_max_right k l) z).trans hl)⟩
  isOpen_sUnion _ hs := by
    rintro z ⟨S, hS, hz⟩
    obtain ⟨k, hk⟩ := hs S hS z hz
    exact ⟨k, hk.trans (subset_sUnion_of_mem hS)⟩

private theorem op {S : Set Space} : IsOpen S ↔ ∀ z ∈ S, ∃ k, star k z ⊆ S := Iff.rfl

private theorem open_star (k : ℕ) (z : Space) : IsOpen (star k z) := by
  apply op.mpr
  rintro (v | e | _) hz
  · cases z with
    | pt w => exact ⟨k, (show v = w from hz) ▸ Subset.rfl⟩
    | link _ => cases hz
    | pole =>
      refine ⟨k, ?_⟩
      rintro (w | e | _) hw
      · exact (show w = v from hw).symm ▸ hz
      · have hv : k < v.a.n := hz
        change k ≤ e.c.a.n
        have := e.level
        rcases hw with ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> omega
      · cases hw
  · exact ⟨0, singleton_subset_iff.mpr hz⟩
  · cases z with
    | pole => exact ⟨k, Subset.rfl⟩
    | _ => cases hz

private theorem dev : ∃ 𝒢 : ℕ → Set (Set Space),
    (∀ n, (∀ U ∈ 𝒢 n, IsOpen U) ∧ ⋃₀ 𝒢 n = univ) ∧
    (∀ x U, IsOpen U → x ∈ U → ∃ n, starPoint x (𝒢 n) ⊆ U) := by
  refine ⟨fun k ↦ range (star k), fun k ↦ ⟨forall_mem_range.mpr (open_star k),
    eq_univ_of_forall fun z ↦ mem_sUnion.mpr ⟨_, mem_range_self z, self z k⟩⟩, ?_⟩
  intro z U ho hz
  obtain ⟨k, hk⟩ := op.mp ho z hz
  suffices h : ∃ l ≥ k, ∀ w, z ∈ star l w → w = z by
    obtain ⟨l, hl, hw⟩ := h
    refine ⟨l, ?_⟩
    rintro x ⟨_, ⟨⟨w, rfl⟩, he⟩, hx⟩
    exact hk (nested hl z ((hw w he) ▸ hx))
  cases z with
  | pole =>
    refine ⟨k, le_rfl, ?_⟩
    rintro (_ | _ | _) h <;> simp_all [star]
  | pt v =>
    refine ⟨max k v.a.n, le_max_left _ _, ?_⟩
    rintro (_ | _ | _) h <;> simp [star] at *; grind
  | link e =>
    obtain ⟨m, hm⟩ := small e.pos
    let l := k + e.c.a.n + e.c.a.key e.c.a.n + m + 1
    have ha : radius l < e.gap := (anti (show m ≤ l by unfold l; omega)).trans_lt hm
    refine ⟨l, by unfold l; omega, ?_⟩
    rintro (v | w | _) h
    · rcases h with ⟨_, he⟩ | ⟨_, he⟩
      · exact absurd he ha.not_ge
      · unfold l at he
        omega
    · exact (show link e = link w from h).symm
    · change l ≤ e.c.a.n at h
      unfold l at h
      omega

/-! ## Metrizable coordinates -/

private def stamp (v : Vertex) (i j : ℕ) : ℝ × ℝ :=
  if v.a.n ≤ i ∧ v.a.key i = j then (1, v.label i) else 0

private theorem on_stamp (v : Vertex) {i : ℕ} (hi : v.a.n ≤ i) :
    stamp v i (v.a.key i) = (1, v.label i) := ite_eq_left ⟨hi, rfl⟩

private theorem off_stamp (v : Vertex) {i : ℕ} (hi : i < v.a.n) (j : ℕ) :
    stamp v i j = 0 := ite_eq_right (fun h ↦ hi.not_ge h.1)

private theorem own (v : Vertex) :
    stamp v v.a.n (v.a.key v.a.n) = (1, v.x.val) := by
  simp [on_stamp v le_rfl, Vertex.label]

private theorem eq_node {v w : Vertex} (hn : v.a.n = w.a.n)
    (h : ∀ i ≥ v.a.n, ∀ j, stamp v i j = stamp w i j) : v = w := by
  have same (i : ℕ) (hi : v.a.n ≤ i) :
      v.a.key i = w.a.key i ∧ v.label i = w.label i := by
    have he := h i hi (v.a.key i)
    rw [on_stamp v hi] at he
    unfold stamp at he
    split at he
    · rename_i hc
      exact ⟨hc.2.symm, congrArg Prod.snd he⟩
    · exact absurd (congrArg Prod.fst he) one_ne_zero
  ext i
  · exact hn
  · by_cases hi : v.a.n ≤ i
    · exact (same i hi).1
    · rw [v.a.below _ (by omega), w.a.below _ (by omega)]
  · by_cases hi : i ≤ v.a.n
    · rw [v.a.low _ hi, w.a.low _ (by omega)]
    · have hh := (same i (by omega)).2
      simpa [Vertex.label, show i ≠ v.a.n by omega, show i ≠ w.a.n by omega] using hh
  · have hh := (same v.a.n le_rfl).2
    simpa [Vertex.label, hn] using hh

private theorem approx (e : Edge) {i : ℕ} (hi : e.p.a.n ≤ i) (j : ℕ) :
    dist (stamp e.p i j) (stamp e.c i j) ≤ e.gap := by
  have hc : e.c.a.n ≤ i := by have := e.level; omega
  simp only [stamp, hc, hi, e.key i hi, true_and]
  split
  · rw [Prod.dist_eq, dist_self, max_le_iff]
    refine ⟨e.pos.le, ?_⟩
    rcases hi.eq_or_lt with rfl | h
    · have hne : e.p.a.n ≠ e.c.a.n := by have := e.level; omega
      simp [Real.dist_eq, Vertex.label, hne, Edge.gap]
    · rw [e.label _ h, dist_self]
      exact e.pos.le
  · rw [dist_self]
    exact e.pos.le

private def record : Space → Bool → ℕ → ℕ → ℝ × ℝ
  | pole, _, _, _ => 0
  | pt v, _, i, j => stamp v i j
  | link e, b, i, j =>
    if b = true ∧ e.p.a.n ≤ i then stamp e.p i j else stamp e.c i j

private theorem child (e : Edge) (i j : ℕ) : record (link e) false i j = stamp e.c i j := by
  simp [record]

private theorem parent (e : Edge) {i : ℕ} (hi : e.p.a.n ≤ i) (j : ℕ) :
    record (link e) true i j = stamp e.p i j := ite_eq_left ⟨rfl, hi⟩

private theorem at_child (e : Edge) (b : Bool) (i j : ℕ) :
    dist (record (link e) b i j) (stamp e.c i j) ≤ e.gap := by
  simp only [record]
  split
  · rename_i h
    exact approx _ h.2 j
  · rw [dist_self]
    exact e.pos.le

private theorem at_parent (e : Edge) (b : Bool) (i j : ℕ) (hj : j < e.c.a.key e.c.a.n) :
    dist (record (link e) b i j) (stamp e.p i j) ≤ e.gap := by
  simp only [record]
  split
  · rw [dist_self]
    exact e.pos.le
  by_cases hi : e.p.a.n ≤ i
  · rw [dist_comm]
    exact approx _ hi j
  have hc : stamp e.c i j = 0 := by
    apply ite_eq_right
    rintro ⟨hc, he⟩
    have h : i = e.c.a.n := by have := e.level; omega
    exact hj.ne (h ▸ he).symm
  rw [hc, off_stamp _ (lt_of_not_ge hi), dist_self]
  exact e.pos.le

private theorem cont : Continuous record := by
  refine continuous_pi fun b ↦ continuous_pi fun i ↦ continuous_pi fun j ↦
    continuous_iff_continuousAt.mpr fun z ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  obtain ⟨k, hk⟩ := small hε
  let l := i + j + k + 1
  have hle : radius l < ε := (anti (show k ≤ l by unfold l; omega)).trans_lt hk
  filter_upwards [(open_star l z).mem_nhds (self z l)] with y hy
  cases z with
  | pole =>
    have hil : i < l := by unfold l; omega
    have hz : record y b i j = 0 := by
      cases y with
      | pole => rfl
      | pt v => exact off_stamp v (hil.trans (show l < v.a.n from hy)) j
      | link e =>
        have hi : i < e.c.a.n := hil.trans_le (show l ≤ e.c.a.n from hy)
        have hp : i < e.p.a.n := by have := e.level; omega
        simp [record, hp.not_ge, off_stamp _ hi]
    simpa only [hz, show record pole b i j = 0 from rfl, dist_self] using hε
  | link e =>
    obtain rfl : y = link e := hy
    simpa using hε
  | pt v =>
    cases y with
    | pole => cases hy
    | pt w =>
      obtain rfl : w = v := hy
      simpa using hε
    | link e =>
      rcases hy with ⟨rfl, hg⟩ | ⟨rfl, hj⟩
      · exact (at_child e b i j).trans_lt (hg.trans_lt hle)
      · exact (at_parent e b i j (by unfold l at hj; omega)).trans_lt
          (e.near.trans_lt ((anti hj).trans_lt hle))

private theorem find_level {v : Vertex} {i j : ℕ} {x : ↥Label}
    (h : stamp v i j = (1, x.val)) : i = v.a.n := by
  by_contra hn
  unfold stamp at h
  split at h
  · have he : v.label i = x.val := congrArg Prod.snd h
    exact x.property ⟨v.a.tag i, by simpa [Vertex.label, hn] using he⟩
  · exact absurd (congrArg Prod.fst h) zero_ne_one

private theorem same_node {v w : Vertex}
    (h : ∀ i ≥ v.a.n, ∀ j, stamp w i j = stamp v i j) : w = v := by
  have hn := find_level ((h _ le_rfl _).trans (own v))
  exact (eq_node hn fun i hi j ↦ (h i hi j).symm).symm

private theorem read_left {z : Space} {v : Vertex}
    (h : ∀ i ≥ v.a.n, ∀ j, record z false i j = stamp v i j) :
    z = pt v ∨ ∃ e, z = link e ∧ e.c = v := by
  cases z with
  | pole => exact absurd (congrArg Prod.fst ((h _ le_rfl _).trans (own v))) zero_ne_one
  | pt w => exact Or.inl (congrArg pt (same_node h))
  | link e =>
    exact Or.inr ⟨e, rfl, same_node fun i hi j ↦ (child e i j).symm.trans (h i hi j)⟩

private theorem read_right {z : Space} {v : Vertex}
    (h : ∀ i ≥ v.a.n, ∀ j, record z true i j = stamp v i j) :
    z = pt v ∨ ∃ e, z = link e ∧ e.p = v := by
  cases z with
  | pole => exact absurd (congrArg Prod.fst ((h _ le_rfl _).trans (own v))) zero_ne_one
  | pt w => exact Or.inl (congrArg pt (same_node h))
  | link e =>
    by_cases hn : e.p.a.n ≤ v.a.n
    · exact Or.inr ⟨e, rfl, same_node fun i hi j ↦
        (parent e (hn.trans hi) j).symm.trans (h i hi j)⟩
    have hl : v.a.n ≤ e.p.a.n := (lt_of_not_ge hn).le
    have he := (h e.p.a.n hl _).symm.trans ((parent e le_rfl _).trans (own e.p))
    exact absurd (find_level he).le hn

private theorem injective : Function.Injective record := by
  suffices h : ∀ z w : Space, record z = record w → w ≠ pole → z = w by
    intro z w he
    by_cases hw : w = pole
    · by_cases hz : z = pole
      · exact hz.trans hw.symm
      · exact (h w z he.symm hz).symm
    · exact h z w he hw
  rintro z (v | e | _) he hw
  · have hl := read_left (z := z) (v := v) (by rw [he]; exact fun _ _ _ ↦ rfl)
    have hr := read_right (z := z) (v := v) (by rw [he]; exact fun _ _ _ ↦ rfl)
    rcases hl with h | ⟨e, rfl, rfl⟩
    · exact h
    rcases hr with h | ⟨e', h, he'⟩
    · exact h
    cases h
    have hh := e.level
    rw [he'] at hh
    omega
  · have hl := read_left (z := z) (v := e.c) (by rw [he]; exact fun i _ j ↦ child e i j)
    have hr := read_right (z := z) (v := e.p) (by rw [he]; exact fun _ h j ↦ parent e h j)
    rcases hl with rfl | ⟨d, rfl, hc⟩
    · rcases hr with h | ⟨_, h, _⟩
      · have hn := e.level
        rw [Space.pt.inj h] at hn
        omega
      · cases h
    rcases hr with h | ⟨d', h, hp⟩
    · cases h
    cases h
    exact congrArg link (Edge.ext hc hp)
  · exact (hw rfl).elim

private abbrev coarse := TopologicalSpace.induced record inferInstance

private theorem metr : @MetrizableSpace Space coarse := by
  let := coarse
  exact (show IsEmbedding record from ⟨⟨rfl⟩, injective⟩).metrizableSpace

private theorem coarser : fine ≤ coarse := continuous_iff_le_induced.mp cont

private theorem eval_cont (b : Bool) (i j : ℕ) :
    @Continuous Space _ coarse _ (fun z ↦ record z b i j) := by
  let := coarse
  have h : Continuous record := continuous_induced_dom
  exact (continuous_apply j).comp ((continuous_apply i).comp ((continuous_apply b).comp h))

private theorem read_gap (e : Edge) :
    dist (record (link e) true e.p.a.n (e.p.a.key e.p.a.n))
      (record (link e) false e.p.a.n (e.p.a.key e.p.a.n)) = e.gap := by
  have hc : e.c.a.n < e.p.a.n := by have := e.level; omega
  rw [parent _ le_rfl, child, own, ← e.key _ le_rfl, on_stamp _ hc.le]
  simp [Prod.dist_eq, Real.dist_eq, Vertex.label, hc.ne', Edge.gap, abs_nonneg]

private theorem closed_incoming (v : Vertex) (k : ℕ) :
    IsClosed[coarse] (insert (pt v) {z | ∃ e, z = link e ∧ e.c = v ∧ e.gap ≤ radius k}) := by
  let := coarse
  let S := insert (pt v) {z | ∃ e, z = link e ∧ e.c = v ∧ e.gap ≤ radius k}
  apply isClosed_of_closure_subset
  intro z hz
  have he (i : ℕ) (_ : v.a.n ≤ i) (j : ℕ) : record z false i j = stamp v i j := by
    refine closure_minimal (s := S) ?_ (isClosed_eq (eval_cont false i j)
      (continuous_const (y := stamp v i j))) hz
    rintro _ (rfl | ⟨e, rfl, rfl, _⟩)
    · rfl
    · exact child e i j
  rcases read_left he with h | ⟨e, rfl, rfl⟩
  · exact Or.inl h
  refine Or.inr ⟨e, rfl, rfl, ?_⟩
  rw [← read_gap]
  let i := e.p.a.n
  let j := e.p.a.key i
  refine closure_minimal (s := S) ?_ (isClosed_le
    ((eval_cont true i j).dist (eval_cont false i j)) continuous_const) hz
  rintro _ (rfl | ⟨d, rfl, _, hd⟩)
  · change dist (stamp _ i j) (stamp _ i j) ≤ radius k
    rw [dist_self]
    unfold radius
    positivity
  · change dist (record (link d) true i j) (record (link d) false i j) ≤ radius k
    simpa only [child] using (at_child d true i j).trans hd

private theorem closed_outgoing (v : Vertex) (k : ℕ) :
    IsClosed[coarse] (insert (pt v)
      {z | ∃ e, z = link e ∧ e.p = v ∧ k ≤ e.c.a.key e.c.a.n}) := by
  let := coarse
  let S := insert (pt v) {z | ∃ e, z = link e ∧ e.p = v ∧ k ≤ e.c.a.key e.c.a.n}
  apply isClosed_of_closure_subset
  intro z hz
  have he (i : ℕ) (hi : v.a.n ≤ i) (j : ℕ) : record z true i j = stamp v i j := by
    refine closure_minimal (s := S) ?_ (isClosed_eq (eval_cont true i j)
      (continuous_const (y := stamp v i j))) hz
    rintro _ (rfl | ⟨e, rfl, rfl, _⟩)
    · rfl
    · exact parent e hi j
  rcases read_right he with h | ⟨e, rfl, rfl⟩
  · exact Or.inl h
  refine Or.inr ⟨e, rfl, rfl, ?_⟩
  by_contra! hl
  let i := e.c.a.n
  let j := e.c.a.key i
  have hzero : record (link e) false i j = 0 := by
    refine closure_minimal (s := S) ?_ (isClosed_eq (eval_cont false i j) continuous_const) hz
    rintro _ (rfl | ⟨d, rfl, hd, hk⟩)
    · exact off_stamp e.p (by unfold i; have := e.level; omega) j
    · change record (link d) false i j = 0
      rw [child]
      have hh : d.c.a.n = i := by
        have ha := d.level
        rw [hd] at ha
        unfold i
        have := e.level
        omega
      apply ite_eq_right
      rw [hh] at hk
      exact fun h ↦ hl.not_ge (hk.trans_eq h.2)
  rw [child, own] at hzero
  exact one_ne_zero (congrArg Prod.fst hzero)

private theorem closed_vertex (v : Vertex) (k : ℕ) : IsClosed[coarse] (star k (pt v)) := by
  let := coarse
  convert (closed_incoming v k).union (closed_outgoing v k) using 1
  ext z
  cases z <;> simp [star]

private theorem smaller (k : ℕ) (z : Space) :
    @closure _ coarse (star (k+1) z) ⊆ star k z := by
  let := coarse
  have := metr
  cases z with
  | pt v => exact closure_minimal (nested (Nat.le_succ k) _) (closed_vertex v k)
  | link e => exact closure_minimal Subset.rfl (isClosed_singleton (x := link e))
  | pole =>
    intro w hw
    have hzero (i : ℕ) (hi : i ≤ k) (j : ℕ) : record w false i j = 0 := by
      refine closure_minimal (s := star (k+1) pole) ?_
        (isClosed_eq (eval_cont false i j) continuous_const) hw
      rintro (v | e | _) hy
      · exact off_stamp _ (hi.trans_lt ((Nat.lt_succ_self _).trans
          (show k+1 < v.a.n from hy))) _
      · exact (child e _ _).trans (off_stamp _ (hi.trans_lt
          (show k < e.c.a.n from hy)) _)
      · rfl
    cases w with
    | pole => trivial
    | pt v =>
      change k < v.a.n
      by_contra! hn
      exact one_ne_zero (congrArg Prod.fst ((own v).symm.trans (hzero v.a.n hn _)))
    | link e =>
      change k ≤ e.c.a.n
      by_contra! hn
      exact one_ne_zero (congrArg Prod.fst
        ((own e.c).symm.trans ((child e _ _).symm.trans (hzero _ hn.le _))))

private theorem moore : IsMooreSpace Space := by
  have thick (S : Set Space) : S ⊆ @closure _ coarse S ∧
      IsClosed[coarse] (@closure _ coarse S) := by
    let := coarse
    exact ⟨subset_closure, isClosed_closure⟩
  have reg : RegularSpace Space := by
    apply RegularSpace.of_exists_mem_nhds_isClosed_subset
    intro z S hS
    obtain ⟨U, hu, ho, hz⟩ := mem_nhds_iff.mp hS
    obtain ⟨k, hk⟩ := op.mp ho z hz
    refine ⟨@closure _ coarse (star (k+1) z), ?_, IsClosed.mono (thick _).2 coarser,
      (smaller k z).trans (hk.trans hu)⟩
    exact mem_of_superset ((open_star _ _).mem_nhds (self _ _)) (thick _).1
  have tc : @T1Space Space coarse := by
    let := coarse
    have := metr
    infer_instance
  exact ⟨reg, ⟨fun x ↦ IsClosed.mono (tc.t1 x) coarser⟩, dev⟩

private theorem submetric : IsRegularlySubmetrizable Space := by
  refine ⟨coarse, coarser, metr, ?_⟩
  intro z O ho hz
  obtain ⟨k, hk⟩ := op.mp ho z hz
  exact ⟨_, open_star (k+1) z, self z _, (smaller k z).trans hk⟩

/-! ## The obstruction at the pole -/

/-- A countable cover of the irrationals has a member accumulating at a rational. -/
private theorem rational_limit (A : ℕ → Set ℝ) (h : Label ⊆ ⋃ k, A k) :
    ∃ (k : ℕ) (q : ℚ), (q : ℝ) ∈ closure (A k) := by
  have hd : Dense (⋃ k, interior (closure (A k))) :=
    IsGδ.setOfPred_irrational.dense_iUnion_interior_of_closed dense_irrational
      (fun _ ↦ isClosed_closure) (h.trans (iUnion_mono fun _ ↦ subset_closure))
  obtain ⟨_, hx⟩ := hd.nonempty
  obtain ⟨k, hk⟩ := mem_iUnion.mp hx
  obtain ⟨_, hq, ⟨q, rfl⟩⟩ :=
    (Rat.denseRange_cast (𝕜 := ℝ)).inter_open_nonempty _ isOpen_interior ⟨_, hk⟩
  exact ⟨k, q, interior_subset hq⟩

private def descend (a : Node) (n : ℕ) (h : a.n = n + 1) (k : ℕ) (q : ℚ) : Node where
  n := n
  key i := if i = n then k else a.key i
  tag i := if i = a.n then q else a.tag i
  below i hi := by rw [ite_eq_right hi.ne, a.below i (by omega)]
  low i hi := by rw [ite_eq_right (show i ≠ a.n by omega), a.low i (by omega)]

private def bridge {a : Node} {n : ℕ} (h : a.n = n + 1) (k : ℕ) (q : ℚ)
    (x y : ↥Label) (hx : |x.val - (q : ℝ)| ≤ radius k) : Edge where
  c := ⟨descend a n h k q, y⟩
  p := ⟨a, x⟩
  level := h
  key i hi := by
    change a.n ≤ i at hi
    exact ite_eq_right (show i ≠ n by omega)
  label i hi := by
    change a.n < i at hi
    simp [Vertex.label, descend, hi.ne', show i ≠ n by omega]
  near := by simpa [descend] using hx

private theorem lower (f : Space → ℝ) (hf : Continuous f) (a : Node)
    (r : ℝ) (hr : r < 1) (hv : ∀ x : ↥Label, f (pt ⟨a, x⟩) ≤ r)
    {n : ℕ} (hn : a.n = n + 1) :
    ∃ (b : Node) (s : ℝ), b.n = n ∧ s < 1 ∧ ∀ x : ↥Label, f (pt ⟨b, x⟩) ≤ s := by
  obtain ⟨s, hs, hs'⟩ := exists_between hr
  let A (k : ℕ) := {u : ℝ | ∃ hu : u ∈ Label, ∀ z ∈ star k (pt ⟨a, ⟨u, hu⟩⟩), f z < s}
  have cover : Label ⊆ ⋃ k, A k := by
    intro u hu
    obtain ⟨k, hk⟩ := op.mp (isOpen_Iio.preimage hf) (pt ⟨a, ⟨u, hu⟩⟩) ((hv _).trans_lt hs)
    exact mem_iUnion.mpr ⟨k, hu, fun _ hz ↦ hk hz⟩
  obtain ⟨k, q, hq⟩ := rational_limit A cover
  let b := descend a n hn k q
  refine ⟨b, s, rfl, hs', fun y ↦ ?_⟩
  by_contra! hbad
  obtain ⟨m, hm⟩ := op.mp (isOpen_Ioi.preimage hf) (pt ⟨b, y⟩) hbad
  obtain ⟨x, ⟨hx, hx'⟩, hd⟩ := Metric.mem_closure_iff.mp hq
    (min (radius k) (radius m)) (by unfold radius; positivity)
  rw [dist_comm, Real.dist_eq, lt_min_iff] at hd
  let e := bridge hn k q ⟨x, hx⟩ y hd.1.le
  have hlo : f (link e) < s := hx' _ (Or.inr ⟨rfl, by simp [e, bridge, descend]⟩)
  have hhi : s < f (link e) := hm (show link e ∈ star m (pt ⟨b, y⟩) from
    Or.inl ⟨rfl, by simpa [e, Edge.gap, bridge, descend] using hd.2.le⟩)
  exact hlo.not_ge hhi.le

private theorem descend_to_base (f : Space → ℝ) (hf : Continuous f)
    (n : ℕ) (a : Node) (hn : a.n = n) (r : ℝ) (hr : r < 1)
    (hv : ∀ x : ↥Label, f (pt ⟨a, x⟩) ≤ r) :
    ∃ v : Vertex, v.a.n = 0 ∧ f (pt v) < 1 := by
  induction n generalizing a r with
  | zero =>
    obtain ⟨x, hx⟩ := dense_irrational.nonempty
    exact ⟨⟨a, ⟨x, hx⟩⟩, hn, (hv _).trans_lt hr⟩
  | succ n ih =>
    obtain ⟨b, s, hb, hs, hv'⟩ := lower f hf a r hr hv hn
    exact ih b hb s hs hv'

private theorem not_regularly_separated : ¬ CompletelyRegularSpace Space := by
  intro h
  obtain ⟨g, hg, hp, hzero⟩ := completelyRegularSpace_iff_isOpen.mp h pole (star 0 pole)
    (open_star _ _) (self _ _)
  let f : Space → ℝ := fun z ↦ (g z).val
  have hf : Continuous f := continuous_subtypeVal.comp hg
  obtain ⟨k, hk⟩ := op.mp (isOpen_Iio.preimage hf) pole
    (show f pole < 1/2 by simp [f, hp])
  let a : Node := ⟨k+1, fun _ ↦ 0, fun _ ↦ 0, fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩
  have hv (x : ↥Label) : f (pt ⟨a, x⟩) ≤ 1/2 :=
    le_of_lt (hk (show pt ⟨a, x⟩ ∈ star k pole from Nat.lt_succ_self _))
  obtain ⟨v, hn, hv'⟩ := descend_to_base f hf (k+1) a rfl _ (by norm_num) hv
  have he : g (pt v) = 1 := hzero (show pt v ∈ (star 0 pole)ᶜ from by simp [star, hn])
  simp [f, he] at hv'

/-- Cook's Problem 87, TBE-OP-3317. The universal assertion fails. -/
public theorem not_op3317 : ¬ CookRegularlySubmetrizableMooreCompletelyRegular := by
  intro h
  have := h Space moore submetric
  exact not_regularly_separated inferInstance

end

end TopologyByExample.OpenProblems.Resolved.MooreTails
