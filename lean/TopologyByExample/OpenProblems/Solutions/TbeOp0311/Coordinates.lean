/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0311.Parameter

/-!
# Successive choices of group coordinates

Well order a family of continuous homomorphisms to compact metric groups.
The parameters at each coordinate lie in the image of the common kernel of
the earlier homomorphisms. Choose a section of the possible next values,
then multiply by the parameter at this coordinate. The section is evaluated
on parameters truncated just before this coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace Set Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0311

variable {I : Type} [LinearOrder I] {G : Type} [Group G] [TopologicalSpace G]
    {M : I → Type} [∀ i, Group (M i)] [∀ i, MetricSpace (M i)]
    (q : ∀ i, G →* M i)

/-- Possible values at one coordinate when all its predecessors are trivial. -/
def layer (i : I) : Set (M i) := q i '' {g | ∀ j < i, q j g = 1}

/-- For a compact set of possible lifts, realizing every closed initial segment
suffices to realize all the coordinates at once. -/
theorem realize {K : Set G} (hk : IsCompact K) (hn : K.Nonempty)
    (hq : ∀ i, Continuous (q i)) (S : Set I) (a : ∀ j : S, M j)
    (hp : ∀ j : S, ∃ g ∈ K, ∀ l : S, l ≤ j → q l g = a l) :
    ∃ g ∈ K, ∀ j : S, q j g = a j := by
  let C (j : S) := {g | q j g = a j}
  have hc (j : S) : IsClosed (C j) := isClosed_eq (hq j) continuous_const
  have hf (u : Finset S) : (K ∩ ⋂ i ∈ u, C i).Nonempty := by
    rcases u.eq_empty_or_nonempty with rfl | h
    · simpa using hn
    obtain ⟨x, hx, he⟩ := hp (u.max' h)
    exact ⟨x, hx, mem_iInter₂.mpr fun j hj => he j (u.le_max' j hj)⟩
  obtain ⟨x, hx, hx'⟩ := hk.inter_iInter_nonempty C hc hf
  exact ⟨x, hx, mem_iInter.mp hx'⟩

/-- Replacing this and later coordinates by their base points preserves finite support. -/
def truncate {D : I → Type} (e : ∀ i, D i) (i : I) (p : Param e) : Param e :=
  ⟨fun j => if j < i then p.val j else e j, p.property.subset fun j hj => by
    change (if j < i then p.val j else e j) ≠ e j at hj
    split at hj
    · exact hj
    · contradiction⟩

theorem continuous_truncate {D : I → Type} [∀ i, MetricSpace (D i)]
    (e : ∀ i, D i) (i : I) : Continuous (truncate e i) := by
  apply IsEmbedding.subtypeVal.continuous_iff.mpr
  refine continuous_pi fun j => ?_
  change Continuous (fun p : Param e => if j < i then p.val j else e j)
  by_cases h : j < i
  · simpa [h] using
      (show Continuous (fun p : Param e => p.val j) from
        (continuous_apply j).comp continuous_subtypeVal)
  · simpa [h] using (continuous_const : Continuous fun _ : Param e => e j)

theorem truncate_congr {D : I → Type} (e : ∀ i, D i) (i : I) (p t : Param e)
    (h : ∀ j < i, p.val j = t.val j) : truncate e i p = truncate e i t := by
  apply Subtype.ext
  funext j
  by_cases hj : j < i
  · simp [truncate, hj, h j hj]
  · simp [truncate, hj]

variable [IsTopologicalGroup G] [CompactSpace G] [∀ i, CompactSpace (M i)]

private theorem choose_next (hq : ∀ i, Continuous (q i))
    {P : Type} [TopologicalSpace P] [ZeroDimensionalSpace P] [LindelofSpace P]
    (i : I) (a : P → ∀ j : Iio i, M j) (ha : Continuous a)
    (hr : ∀ p, ∃ g, ∀ j : Iio i, q j g = a p j) :
    ∃ s : C(P, M i), ∀ p, ∃ g, (∀ j : Iio i, q j g = a p j) ∧ q i g = s p := by
  let b (g : G) (j : Iio i) := q j g
  have hb : Continuous b := continuous_pi fun j => hq j
  let R (p : P) (m : M i) := ∃ g, b g = a p ∧ q i g = m
  have hn (p) : ∃ m, R p m := by
    obtain ⟨g, hg⟩ := hr p
    exact ⟨_, g, funext hg, rfl⟩
  have hc (p) : IsClosed {m | R p m} :=
    ((isClosed_eq hb (continuous_const (y := a p))).isCompact.image (hq i)).isClosed
  have ho (U : Set (M i)) (hU : IsOpen U) : IsOpen {p | ∃ m ∈ U, R p m} := by
    let W := {x : G | ∃ y, q i y ∈ U ∧ b y = b x}
    have hW : IsOpen W := by
      apply isOpen_iff_mem_nhds.mpr
      rintro x ⟨y, hy, he⟩
      let k := x⁻¹ * y
      have ht : Continuous (fun z : G => q i (z * k)) :=
        (hq i).comp (continuous_id.mul continuous_const)
      have hv : q i (x * k) ∈ U := by simpa [k] using hy
      filter_upwards [(hU.preimage ht).mem_nhds hv] with z hz
      refine ⟨z * k, hz, funext fun j => ?_⟩
      have hj : q j y = q j x := congrFun he j
      simp [b, k, hj]
    have he : {p | ∃ m ∈ U, R p m} = a ⁻¹' (b '' Wᶜ)ᶜ := by
      ext p
      constructor
      · rintro ⟨_, hm, y, hy, rfl⟩ ⟨z, hz, hz'⟩
        exact hz ⟨y, hm, hy.trans hz'.symm⟩
      · intro hp
        obtain ⟨g, hg⟩ := hr p
        have hw : g ∈ W := by
          by_contra h
          exact hp ⟨g, h, funext hg⟩
        obtain ⟨y, hy, he⟩ := hw
        exact ⟨_, hy, y, he.trans (funext hg), rfl⟩
    rw [he]
    exact (hW.isClosed_compl.isCompact.image hb).isClosed.isOpen_compl.preimage ha
  obtain ⟨s, hs, h⟩ := selection R hn hc ho
  refine ⟨⟨s, hs⟩, fun p => ?_⟩
  obtain ⟨g, hg, hg'⟩ := h p
  exact ⟨g, congrFun hg, hg'⟩

variable [∀ i, IsTopologicalGroup (M i)]

/-- Jointly realize the triangular coordinate formulas. The sections need only
be continuous on the parameter space. -/
theorem triangular [WellFoundedLT I] (hq : ∀ i, Continuous (q i))
    (D : ∀ i, Set (M i)) [∀ i, Countable (D i)] (e : ∀ i, D i)
    (hd : ∀ i, D i ⊆ layer q i) :
    ∃ (f : Param e → G) (s : ∀ i, C(Param e, M i)),
      ∀ p i, q i (f p) = s i (truncate e i p) * (p.val i).val := by
  classical
  let A (i : I) := C(Param e, M i)
  let B (i : I) := ∀ j, j < i → A j
  let a (i : I) (t : B i) (p : Param e) (j : Iio i) :=
    t j j.property (truncate e j p) * (p.val j).val
  have ha (i) (t : B i) : Continuous (a i t) :=
    continuous_pi fun j => ((t j j.property).continuous.comp (continuous_truncate e j)).mul
      (continuous_subtypeVal.comp ((continuous_apply j.val).comp continuous_subtypeVal))
  let valid (i : I) (t : B i) := ∀ p, ∃ g, ∀ j : Iio i, q j g = a i t p j
  have step (i) (t : B i) : ∃ u : A i, valid i t →
      ∀ p, ∃ g, (∀ j : Iio i, q j g = a i t p j) ∧ q i g = u p := by
    by_cases h : valid i t
    · obtain ⟨u, hu⟩ := choose_next q hq i (a i t) (ha i t) h
      exact ⟨u, fun _ => hu⟩
    · exact ⟨ContinuousMap.const _ 1, fun h' => (h h').elim⟩
  choose F hF using step
  let s : ∀ i, A i := wellFounded_lt.fix (C := A) F
  let value (p : Param e) (i : I) := s i (truncate e i p) * (p.val i).val
  have lift (i : I) : ∀ p, ∃ g, ∀ j ≤ i, q j g = value p j := by
    refine wellFounded_lt.induction (C := fun i => ∀ p, ∃ g, ∀ j ≤ i, q j g = value p j) i ?_
    intro i ih p
    let t : B i := fun j _ => s j
    have hv : valid i t := by
      intro r
      obtain ⟨g, -, hg⟩ := realize q isCompact_univ univ_nonempty hq (Iio i) (a i t r)
        (fun j => by
          obtain ⟨g, hg⟩ := ih j j.property r
          exact ⟨g, mem_univ _, fun l hl => hg l hl⟩)
      exact ⟨g, hg⟩
    obtain ⟨g, hg, hg'⟩ := hF i t hv (truncate e i p)
    obtain ⟨k, hk, hk'⟩ := hd i (p.val i).property
    refine ⟨g * k, fun j hj => ?_⟩
    rw [map_mul]
    rcases hj.eq_or_lt with rfl | hji
    · have hs : s j = F j t := wellFounded_lt.fix_eq (C := A) F j
      unfold value
      rw [hg', hk', hs]
    · have hr : truncate e j (truncate e i p) = truncate e j p :=
        truncate_congr e j _ _ fun l hl => by simp [truncate, hl.trans hji]
      have he : q j g = s j (truncate e j (truncate e i p)) *
          ((truncate e i p).val j).val := hg ⟨j, hji⟩
      have hp : (truncate e i p).val j = p.val j := by simp [truncate, hji]
      rw [he, hr, hp, hk j hji, mul_one]
  have full (p) : ∃ g, ∀ j, q j g = value p j := by
    obtain ⟨g, -, hg⟩ := realize q isCompact_univ univ_nonempty hq univ
      (fun j => value p j) (fun i => by
        obtain ⟨x, hx⟩ := lift i p
        exact ⟨x, mem_univ _, fun j hj => hx j hj⟩)
    exact ⟨g, fun j => hg ⟨j, mem_univ _⟩⟩
  choose f hf using full
  exact ⟨f, s, hf⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0311
