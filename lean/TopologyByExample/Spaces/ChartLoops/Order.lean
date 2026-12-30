/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartLoops.Cover
public import TopologyByExample.Spaces.LeafBundle002
public import Mathlib.Order.Extension.Well

/-!
# Ordering the lower charts in Rudin's construction

Use any well-order extending the dependency relation. Then the
horizontal coordinate of a lower point in a chart is at most the
index of the chart in this order. The central fibre is precisely
the part of a new chart outside the earlier union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

namespace Rudin

open RudinManifold RudinManifold.Panel

/-- Use a separate copy of the coordinate interval, ordered by the
construction, for indexing the charts. -/
def Stage : Type := I

/-- The index corresponding to a coordinate. -/
def stage : I ≃ Stage := Equiv.refl _

instance : LinearOrder Stage := @WellFounded.wellOrderExtension I Req.Prior Req.prior_wf

instance : WellFoundedLT Stage :=
  @WellFounded.wellOrderExtension.wellFounded_lt I Req.Prior Req.prior_wf

instance : Infinite Stage := by
  have : Infinite I := (Ioo_infinite (α := ℝ) (a := 0) (b := 1) zero_lt_one).to_subtype
  exact Infinite.of_injective stage stage.injective

/-- The index of a direct dependency is strictly smaller. -/
theorem stage_lt {x a : I} (h : Req.Prior x a) : stage x < stage a := by
  have : WellFounded Req.Prior := Req.prior_wf
  exact Prod.Lex.left _ _ (WellFounded.rank_lt_of_rel h)

/-- Return to ordinary coordinates when evaluating a chart. -/
def key : WithBot Stage → Option I
  | ⊥ => none
  | (i : Stage) => some (stage.symm i)

/-- Data common to both Rudin atlases. The topology of X can differ
from the original topology on the two squares. -/
structure Atlas (X : Type) [TopologicalSpace X] where
  /-- Identification of the underlying set. -/
  raw : X ≃ Space
  /-- Vertical panels of the charts. -/
  face : Option I → Panel
  /-- All charts are open embeddings. -/
  embedding : ∀ i, IsOpenEmbedding (raw.symm ∘ run (face i))
  /-- In particular the set of lower coordinates in each chart is countable. -/
  good : ∀ i, Good (face i)
  /-- The first chart is the ordinary upper square. -/
  root : face none = sheet none
  /-- A chart uses the whole central fibre with its original coordinate. -/
  central : ∀ a, face (some a) a = (true, id)
  /-- All lower fibres away from the centre are inherited from dependencies. -/
  previous : ∀ a x, x ∈ supp (face (some a)) → x ≠ a →
    ∃ b, Req.Prior b a ∧ x ∈ supp (face (some b))

namespace Atlas

variable {X : Type} [TopologicalSpace X] (A : Atlas X)

/-- Parametrisation in the reordered cover. -/
def chart (i : WithBot Stage) : D → X := A.raw.symm ∘ run (A.face (key i))

/-- The reordered charts remain open embeddings. -/
theorem open_chart (i : WithBot Stage) : IsOpenEmbedding (A.chart i) := A.embedding _

/-- The root chart is the ordinary upper square. -/
theorem upper (d : D) : A.chart ⊥ d = A.raw.symm (incl false d) := by
  change A.raw.symm (run (A.face none) d) = _
  rw [A.root]
  rfl

/-- Every lower fibre is represented in the chart indexed by its coordinate. -/
theorem lower (x y : I) :
    A.chart (stage x) (x, y) = A.raw.symm (incl true (x, y)) := by
  change A.raw.symm (run (A.face (some x)) (x, y)) = _
  simp only [run, A.central]
  rfl

/-- All points occur in some chart. -/
theorem covers (z : X) : ∃ i, z ∈ range (A.chart i) := by
  obtain ⟨⟨_ | _, x, y⟩, rfl⟩ := A.raw.symm.surjective z
  · exact ⟨⊥, _, A.upper _⟩
  exact ⟨stage x, _, A.lower x y⟩

/-- A lower fibre in a chart has index at most that of the chart. -/
theorem order {a x : I} (h : x ∈ supp (A.face (some a))) : stage x ≤ stage a := by
  induction a using Req.prior_wf.induction with
  | h a ih =>
    by_cases he : x = a
    · exact (congrArg stage he).le
    obtain ⟨b, hb, hx⟩ := A.previous a x h he
    exact (ih b hb hx).trans (stage_lt hb).le

/-- The central fibre is disjoint from every strictly earlier chart. -/
theorem fresh {i : Stage} (y : I) {j : WithBot Stage} (hj : j < i) :
    A.chart i (stage.symm i, y) ∉ range (A.chart j) := by
  obtain ⟨x, rfl⟩ := stage.surjective i
  rintro ⟨⟨a, t⟩, he⟩
  change A.chart j (a, t) = A.chart (stage x) (x, y) at he
  rw [A.lower] at he
  have h : run (A.face (key j)) (a, t) = incl true (x, y) := A.raw.symm.injective he
  have h₁ : a = x := congrArg (fun z ↦ z.pos.1) h
  subst a
  have h₂ : (A.face (key j) x).1 = true := congrArg Space.below h
  clear h he
  induction j using WithBot.recBotCoe with
  | bot =>
    change (A.face none x).1 = true at h₂
    rw [A.root] at h₂
    exact Bool.false_ne_true h₂
  | coe j =>
    have hm := A.order (a := stage.symm j) (x := x) h₂
    rw [stage.apply_symm_apply] at hm
    exact (WithBot.coe_lt_coe.mp hj).not_ge hm

/-- An upper point in any chart is already in the initial chart. -/
theorem mem_root {i : WithBot Stage} {x : I} (h : (A.face (key i) x).1 = false)
    (y : I) : A.chart i (x, y) ∈ range (A.chart ⊥) := by
  refine ⟨(x, (A.face (key i) x).2 y), ?_⟩
  rw [A.upper]
  simp only [chart, Function.comp_apply, run, h]

/-- All of the new chart except its central fibre is already covered. -/
theorem old {i : Stage} {x : I} (h : x ≠ stage.symm i) (y : I) :
    A.chart i (x, y) ∈ ⋃ j < (i : WithBot Stage), range (A.chart j) := by
  cases ht : (A.face (key i) x).1 with
  | false =>
    exact mem_iUnion₂.mpr ⟨⊥, WithBot.bot_lt_coe i, A.mem_root ht y⟩
  | true =>
    have hl := A.order (a := stage.symm i) (x := x) ht
    have hn : stage x ≠ stage (stage.symm i) := stage.injective.ne h
    have hj := hl.lt_of_ne hn
    rw [stage.apply_symm_apply] at hj
    refine mem_iUnion₂.mpr ⟨stage x, WithBot.coe_lt_coe.mpr hj,
      (x, (A.face (key i) x).2 y), ?_⟩
    rw [A.lower]
    simp only [chart, Function.comp_apply, run, ht]

end Atlas

end Rudin

end TopologyByExample.ChartLoops
