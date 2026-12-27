/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.RowReading
public import TopologyByExample.Forcing.Capture.Signs.Germs.Intervals
public import TopologyByExample.Forcing.Capture.Signs.Projections.ReindexProjection

/-!
# Polynomial projections of a row at designated cuts

It suffices to choose one projection from a common upper cut to each
designated cut. Any projection between two such cuts gives exactly
the chosen lower evaluation, by composition on actual labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program.RowData

open TransitiveModel Walsh ForcingPoset CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j f δ o Y E Z : ZFSet.{u}} {T : RowData M} {I : C.Iter f i} {J : C.Iter f j}
  {K : C.Iter f δ} {L : LabelPlan K o Y E} {D : ZFSet.{u} → Prop} {d : ℕ} {c : ℝ}

/-- The readings at the indicated cuts are all projections of one upper family.
Its chosen list of labels may differ from the one in the arrays at the top. -/
structure Projected (T : RowData M) (L : LabelPlan K o Y E) (D : ZFSet.{u} → Prop)
    (d : ℕ) (c : ℝ) : Prop where
  lower : ∀ i, D i → o ⊆ i
  reading : ∀ {i} (I : C.Iter f i), D i → i ⊆ δ → T.Reading I Y d c
  common : ∃ j, ∃ J : C.Iter f j, ∃ he : j ⊆ δ, ∃ v F,
    ∀ {i} (I : C.Iter f i) (hi : D i) (h : i ⊆ δ), ∃ hij : i ⊆ j,
      ∀ x : I.augmented.Generics, Nonempty
        (Projection (L.projection I J (lower _ hi) hij he).map x v F
          ((reading I hi h).labels x) (T.tests I x))

namespace Projected

variable (B : T.Projected L D d c)

/-- Compare an arbitrary projection from the upper designated cut with
the prescribed row at the lower one. -/
theorem agree (hi : D i) (hj : D j) (h : i ⊆ j) (he : j ⊆ δ)
    (x : I.augmented.Generics) {u : ℕ ↪ ZFSet.{u}} {G : ℕ → Series ℕ}
    (p : Projection (L.projection I J (B.lower _ hi) h he).map x
      (B.reading J hj he).labels (T.tests J) u G) (n : ℕ) :
    T.scores Z n I x = value (G n) (assignment Z ∘ u) := by
  obtain ⟨k, N, hk, v, F, hp⟩ := B.common
  have hie : i ⊆ δ := fun _ e ↦ he (h e)
  obtain ⟨hik, hi'⟩ := hp I hi hie
  obtain ⟨hjk, hj'⟩ := hp J hj he
  obtain ⟨q⟩ := hi' x
  let a := L.projection I J (B.lower _ hi) h he
  let b := L.projection J N (B.lower _ hj) hjk hk
  let r := L.projection I N (B.lower _ hi) hik hk
  have eq := q.of_comp (fun y ↦ Classical.choice (hj' y)) p
    (L.hom_comp I J N (B.lower _ hi) h hjk hk) (fun z ↦ a.coherent b r z x) n
  rw [(B.reading I hi hie).score_eq, ← value_carry, ← value_carry, eq]

/-- A projection on any interval computes all the prescribed scores. -/
theorem interval (hi : D i) (hj : D j) (h : i ⊆ j) (he : j ⊆ δ) (x : I.augmented.Generics) :
    ∃ u G, Nonempty (Projection (L.projection I J (B.lower _ hi) h he).map x
      (B.reading J hj he).labels (T.tests J) u G) ∧
      ∀ Z n, T.scores Z n I x = value (G n) (assignment Z ∘ u) := by
  obtain ⟨u, G, ⟨p⟩⟩ := (B.reading J hj he).project
    (L.projection I J (B.lower _ hi) h he).map x
  exact ⟨u, G, ⟨p⟩, fun _ n ↦ B.agree hi hj h he x p n⟩

end Projected

end TopologyByExample.Forcing.CaptureSmall.Program.RowData
