/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.TupleChoice

/-!
# Sequential closure relative to a set of tuples

Limits are simultaneous ground limits. We test eventual membership
along infinite sets of indices, so changing an initial segment of
a witnessing sequence has no effect.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- Eventual membership of a sequence along the retained indices. -/
def EventuallyIn (f B C : ZFSet.{u}) :=
  ∃ n ∈ ZFSet.omega, ∀ k ∈ B, n ∈ k → apply f k ∈ C

/-- Closure under all fixed ground limits landing in E. -/
def Closed (W E C : ZFSet.{u}) :=
  ∀ f ∈ D.strings W, ∀ B ∈ Indices.pool V, ∀ z ∈ E, D.Joint W f B z →
    EventuallyIn f B C → z ∈ C

/-- The intersection test defining sequential closure in E from U ∩ E. -/
def Spans (W E U z : ZFSet.{u}) :=
  ∀ C ∈ powersetIn V (D.tuples W), D.Closed W E C → (∀ x ∈ E, x ∈ U → x ∈ C) → z ∈ C

/-- The relative sequential closure. -/
def hull (W E U : ZFSet.{u}) := ZFSet.sep (D.Spans W E U) E

/-- The subset test defining the closure. -/
theorem mem_hull : z ∈ D.hull W X U ↔ z ∈ X ∧ D.Spans W X U z := ZFSet.mem_sep

/-- A smaller ambient set allows fewer limits. -/
theorem closed_sub {C : ZFSet.{u}} (hc : D.Closed W X C) (hs : Y ⊆ X) : D.Closed W Y C :=
  fun f hf B hb z hz ↦ hc f hf B hb z (hs hz)

/-- Definability of eventual membership. -/
theorem def_eventually : Definable3 V EventuallyIn := by
  unfold EventuallyIn
  zfdef [Deck.def_apply (V := V)]
  exact fun _ ha _ hb ↦ apply_mem ha hb

/-- Definability of closedness, uniformly in the ambient set. -/
theorem closed_def (hw : W ∈ V) : Definable2 V (D.Closed W) := by
  have hf : D.strings W ∈ V := funsIn_mem omega_mem (funsIn_mem hw D.names)
  have hi : Indices.pool V ∈ V := Indices.pool_mem
  unfold Closed
  zfdef [def_eventually (V := V), D.def_joint hw]

/-- Definability of the closure test. -/
theorem spans_def (hw : W ∈ V) : Definable3 V (D.Spans W) := by
  have hp : powersetIn V (D.tuples W) ∈ V := powersetIn_mem (funsIn_mem hw D.names)
  unfold Spans
  zfdef [D.closed_def hw]

/-- The closure is a ground set. -/
theorem hull_mem (hw : W ∈ V) (hx : X ∈ V) (hu : U ∈ V) : D.hull W X U ∈ V :=
  sep_mem_of_definable (by zfdef [D.spans_def hw]) hx

/-- The closure contains the starting points. -/
theorem hull_start (hx : x ∈ X) (hu : x ∈ U) : x ∈ D.hull W X U :=
  D.mem_hull.mpr ⟨hx, fun _ _ _ hs ↦ hs x hx hu⟩

/-- The closure is monotone in both sets. -/
theorem hull_mono (hxy : X ⊆ Y) (hua : U ⊆ A) : D.hull W X U ⊆ D.hull W Y A := by
  intro z hz
  obtain ⟨hx, h⟩ := D.mem_hull.mp hz
  exact D.mem_hull.mpr ⟨hxy hx, fun C hc hclosed hs ↦
    h C hc (D.closed_sub hclosed hxy) fun y hy hu ↦ hs y (hxy hy) (hua hu)⟩

/-- The resulting set is relatively closed. -/
theorem hull_closed : D.Closed W X (D.hull W X U) := by
  rintro f hf B hb z hz h ⟨n, hn, he⟩
  refine D.mem_hull.mpr ⟨hz, fun C hc hclosed hs ↦ hclosed f hf B hb z hz h ⟨n, hn, ?_⟩⟩
  exact fun k hk hnk ↦ (D.mem_hull.mp (he k hk hnk)).2 C hc hclosed hs

/-- The minimality property within the ground model. -/
theorem hull_le (hw : W ∈ V) (hy : Y ∈ V) (hs : Y ⊆ D.tuples W)
    (hc : D.Closed W X Y) (hu : ∀ x ∈ X, x ∈ U → x ∈ Y) : D.hull W X U ⊆ Y :=
  fun _ h ↦ (D.mem_hull.mp h).2 Y ((mem_powersetIn (funsIn_mem hw D.names)).mpr ⟨hy, hs⟩) hc hu

end Chart

end TopologyByExample.Forcing.LevelSelection
