/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Potentials

/-!
# Two independent circle maps on the adjacency quotient

Select all the forward edges of one cycle at a time. If an integral combination
of the resulting circle maps admitted a real angle, it would differ from the
corresponding combination of the assigned local angles by a locally constant
multiple of a full turn. On a selected cycle that error changes by the same
amount on each forward step. Its maximum level is clopen and saturated within
each vertex cylinder, so a forward step is possible there. The change is thus
nonpositive. Applying the same argument to the negative error makes it zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Real

namespace Test

/-- The forward edges on the given cycle. -/
def forward (b : Bool) (i j : graph.V) : Prop :=
  ∃ k : Fin 8, i = node b k ∧ j = node b (k + 1)

theorem forward_iff (b c : Bool) (i : Fin 8) :
    forward b (node c i) (node c (i + 1)) ↔ b = c := by
  constructor
  · rintro ⟨k, h, -⟩
    exact (congrArg Prod.fst (Option.some.inj h)).symm
  · rintro rfl
    exact ⟨i, rfl, rfl⟩

theorem not_backward (b c : Bool) (i : Fin 8) :
    ¬forward b (node c (i + 1)) (node c i) := by
  rintro ⟨k, h, h'⟩
  have h₁ : i + 1 = k := congrArg Prod.snd (Option.some.inj h)
  have h₂ : i = k + 1 := congrArg Prod.snd (Option.some.inj h')
  exact (show ∀ i : Fin 8, i ≠ (i + 1) + 1 from by decide) i (by rwa [h₁])

theorem node_ne_next (c : Bool) (i : Fin 8) : node c i ≠ node c (i + 1) :=
  fun h ↦ (show ∀ i : Fin 8, i ≠ i + 1 from by decide) i (congrArg Prod.snd (Option.some.inj h))

end Test

/-- A continuous function taking values in the kernel of the circle exponential
has clopen fibers. -/
theorem angle_clopen {W : Type} [TopologicalSpace W] {v : W → ℝ}
    (hv : Continuous v) (he : ∀ x, Circle.exp (v x) = 1) (r : ℝ) :
    IsClopen {x | v x = r} := by
  refine ⟨isClosed_eq hv continuous_const, isOpen_iff_mem_nhds.mpr ?_⟩
  intro x hx
  change v x = r at hx
  subst r
  let a := v x - π
  let b := v x + π
  have h : v x ∈ Ioo a b := ⟨sub_lt_self _ pi_pos, lt_add_of_pos_right _ pi_pos⟩
  have hi := Circle.exp_injOn_Ico (a := a) (b := b) (by dsimp [a, b]; linarith)
  filter_upwards [(isOpen_Ioo.preimage hv).mem_nhds h] with y hy
  exact hi (Ioo_subset_Ico_self hy) (Ioo_subset_Ico_self h) ((he y).trans (he x).symm)

namespace CoverTower

variable {T : Tower} (C : CoverTower T) {n : ℕ} (f : CEpi (T.obj n) Test.graph)

/-- On every edge directed forwards around a cycle the difference has fixed value. -/
def Increment (c : Bool) (v : C.seq.Point → ℝ) (d : ℝ) : Prop :=
  ∀ i : Fin 8, ∀ x ∈ C.sheet f (Test.node c i), ∀ y ∈ C.sheet f (Test.node c (i + 1)),
    C.seq.Adj x y → v y - v x = d

theorem increment_nonpos {c : Bool} {v : C.seq.Point → ℝ} {d : ℝ} (hv : Continuous v)
    (he : ∀ x, Circle.exp (v x) = 1)
    (hs : ∀ x y, C.seq.Adj x y → C.label f x = C.label f y → v x = v y)
    (hd : C.Increment f c v d) : d ≤ 0 := by
  let U := fun i ↦ C.sheet f (Test.node c i)
  have hc : IsClosed (⋃ i, U i) :=
    isClosed_iUnion_of_finite fun _ ↦ (C.sheet_clopen f _).isClosed
  have hn : (⋃ i, U i).Nonempty :=
    (C.sheet_nonempty f (Test.node c 0)).mono (subset_iUnion U 0)
  obtain ⟨w, hw, hm⟩ := hc.isCompact.exists_isMaxOn hn hv.continuousOn
  obtain ⟨i, hi⟩ := mem_iUnion.mp hw
  have ha : Test.graph.adj (Test.node c i) (Test.node c (i + 1)) :=
    ⟨rfl, Or.inr (Or.inl rfl)⟩
  have hstable (x : C.seq.Point) (hx : x ∈ U i) (y : C.seq.Point) (hy : y ∈ U i)
      (hxy : C.seq.Adj x y) : v x = v w ↔ v y = v w := by
    change C.label f x = Test.node c i at hx
    change C.label f y = Test.node c i at hy
    rw [hs x y hxy (hx.trans hy.symm)]
  obtain ⟨x, hx, hxw, y, hy, hxy⟩ := C.sheet_hit f ha (angle_clopen hv he (v w))
    ⟨w, hi, rfl⟩ hstable
  change v x = v w at hxw
  rw [← hd i x hx y hy hxy, hxw, sub_nonpos]
  exact hm (mem_iUnion.mpr ⟨i + 1, hy⟩)

theorem increment_zero {c : Bool} {v : C.seq.Point → ℝ} {d : ℝ} (hv : Continuous v)
    (he : ∀ x, Circle.exp (v x) = 1)
    (hs : ∀ x y, C.seq.Adj x y → C.label f x = C.label f y → v x = v y)
    (hd : C.Increment f c v d) : d = 0 := by
  refine le_antisymm (C.increment_nonpos f hv he hs hd) ?_
  apply neg_nonpos.mp
  refine C.increment_nonpos f (c := c) (v := fun x ↦ -v x) hv.neg
    (fun x ↦ by simp [Circle.exp_neg, he x]) (fun x y h k ↦ congrArg Neg.neg (hs x y h k)) ?_
  intro i x hx y hy h
  rw [← hd i x hx y hy h]
  ring

variable {X : Type} [TopologicalSpace X] [T2Space X] [NormalSpace X]
  (hT : T.Generic) (q : C.seq.Point → X) (hq : IsQuotientMap q)
  (he : ∀ x y, q x = q y ↔ C.seq.Adj x y)

include hT hq he in
/-- A circle map recording a full turn on every forward edge of one cycle. -/
theorem cycle_map (b : Bool) :
    ∃ (u : C.seq.Point → ℝ) (g : X → Circle), Continuous u ∧ Continuous g ∧
      (∀ x, g (q x) = Circle.exp (u x)) ∧
      (∀ x y, C.seq.Adj x y → C.label f x = C.label f y → u x = u y) ∧
      ∀ c, C.Increment f c u (if b = c then -(2 * π) else 0) := by
  classical
  obtain ⟨u, g, hu, hg, hue, hs, hd⟩ := C.edge_angles f q hT hq he (Test.forward b)
  refine ⟨u, g, hu, hg, hue, hs, ?_⟩
  intro c i x hx y hy h
  change C.label f x = Test.node c i at hx
  change C.label f y = Test.node c (i + 1) at hy
  have hn : C.label f x ≠ C.label f y := by rw [hx, hy]; exact Test.node_ne_next _ _
  have h' : C.seq.Adj y x := fun n ↦ (C.seq.obj n).symm (h n)
  rw [hd y x h' hn.symm, hd x y h hn, hx, hy]
  by_cases hbc : b = c <;> simp [Test.not_backward, Test.forward_iff, hbc]

/-- The two cycle maps are independent modulo maps with real angles. -/
theorem exists_independent (hT : T.Generic) (h0 : Subsingleton (T.obj 0).V)
    (q : C.seq.Point → X) (hq : IsQuotientMap q) (he : ∀ x y, q x = q y ↔ C.seq.Adj x y) :
    ∃ g h : X → Circle, Continuous g ∧ Continuous h ∧
      ∀ a b : ℤ, ∀ F : X → ℝ, Continuous F →
        (∀ x, Circle.exp (F x) = g x ^ a * h x ^ b) → a = 0 ∧ b = 0 := by
  obtain ⟨m, ⟨φ⟩⟩ := Tower.test_graph hT h0 Test.graph
  obtain ⟨u, g, hu, hg, hue, hus, hud⟩ := C.cycle_map φ hT q hq he false
  obtain ⟨v, h, hv, hh, hve, hvs, hvd⟩ := C.cycle_map φ hT q hq he true
  refine ⟨g, h, hg, hh, ?_⟩
  intro a b F hF hfe
  let z (x : C.seq.Point) := F (q x) - (a • u x + b • v x)
  have hz : Continuous z := (hF.comp hq.continuous).sub
    ((hu.const_smul a).add (hv.const_smul b))
  have hez (x : C.seq.Point) : Circle.exp (z x) = 1 := by
    simp only [z, Circle.exp_sub, hfe, hue, hve, Circle.exp_add, Circle.exp_zsmul, div_self']
  have hzs (x y : C.seq.Point) (hxy : C.seq.Adj x y) (hl : C.label φ x = C.label φ y) :
      z x = z y := by simp [z, hus x y hxy hl, hvs x y hxy hl, (he x y).mpr hxy]
  have hzd (c : Bool) : a • (if false = c then -(2 * π) else 0) +
      b • (if true = c then -(2 * π) else 0) = (0 : ℝ) := by
    apply neg_eq_zero.mp
    apply C.increment_zero φ (c := c) hz hez hzs
    intro i x hx y hy hxy
    rw [← hud c i x hx y hy hxy, ← hvd c i x hx y hy hxy]
    simp only [z, (he x y).mpr hxy, smul_sub]
    abel
  have hp : -(2 * π) ≠ 0 := neg_ne_zero.mpr (by positivity)
  constructor
  · simpa [zsmul_eq_mul, hp] using hzd false
  · simpa [zsmul_eq_mul, hp] using hzd true

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
