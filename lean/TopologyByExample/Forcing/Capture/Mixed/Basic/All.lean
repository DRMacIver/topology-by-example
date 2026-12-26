/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.Next

/-!
# Existence of the mixed iteration at all cuts

First prove that the orders and complete inclusions are defined.
The preservation theorems can then be proved separately.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ κ : ZFSet.{u}}


namespace Layout

variable {L : Layout M}

/-- The limit clause as seen in an actual extension. -/
def LimitTest {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G) (x : ZFSet.{u}) :=
  finish.test (L.world hg).carrier x (val G (L.previousNames i))
    (val G (check ∅ i)) (val G (check ∅ ∅))

/-- The label is available in the current universe. -/
theorem cut_mem {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G) : i ∈ (L.world hg).carrier :=
  subset_genericExtension _ hg.one_mem (trans L.mem hi)

/-- At a limit the earlier orders determine the next order in this universe. -/
theorem limit_test {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G) (hl : Limit i)
    (s : Line (L.world hg).carrier i (val G (L.previousNames i))) :
    LimitTest hg x ↔ x = record (s.result hl.1 (cut_mem hg)) := by
  unfold LimitTest
  rw [val_check (L.empty hg), val_check (L.empty hg)]
  exact s.finish_iff _ _

/-- Earlier valid stages in a common universe. -/
theorem earlier {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G)
    (ih : ∀ j, ∀ hj : j ∈ i, L.Valid (L.ord.mem_trans hj hi)) :
    Line (L.world hg).carrier i (val G (L.previousNames i)) :=
  L.line hg fun _ hj ↦ (ih _ hj).transfer ((L.ord.mem hi).subset_of_mem hj) hg

/-- Every limit is valid, and the specified order is live there. -/
theorem at_limit {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G) (hl : Limit i)
    (ih : ∀ j, ∀ hj : j ∈ i, L.Valid (L.ord.mem_trans hj hi)) :
    L.Live G i ((earlier hg ih).result hl.1 (cut_mem hg)) := by
  have hm := trans L.mem hi
  have h := limit L.recipe L.horizontal L.patterns hm hl (L.read hi)
  let s := earlier hg ih
  refine ⟨s.result_stage _ _, ?_, ?_⟩
  · refine h.value (L.code_mem hi) (L.previous_name hi) (check_name (L.top hi) hm)
      (check_name (L.top hi) (empty_mem _)) ?_ hg (fun _ _ ↦ (limit_test hg hl s).mp)
    intro J hj
    let t := earlier hj ih
    exact ⟨_, record_mem (t.result hl.1 (cut_mem hj)), (limit_test hj hl t).mpr rfl⟩
  intro j hj
  exact ⟨_, (L.previous_value (L.empty hg) hj).symm.trans (s.code hj), s.toResult _ _ hj⟩

/-- The order at the first horizontal cut. -/
theorem at_zero (L : Layout M) (hg : ∅ ∈ G) :
    L.Live G ∅ (start V) := by
  refine ⟨start_stage, ?_, fun j hj ↦ (ZFSet.notMem_empty j hj).elim⟩
  unfold code
  rw [CaptureStages.zero, val_check hg]
  rfl

/-- All the order names work in every extension at their construction cut. -/
theorem valid (L : Layout M) (hi : i ∈ L.δ) : L.Valid hi := by
  induction i using ZFSet.inductionOn with
  | h i ih =>
    rcases CaptureStages.split (L.ord.mem hi) with rfl | ⟨j, rfl, -⟩ | hl
    · exact fun G hg ↦ ⟨_, L.at_zero (L.empty hg)⟩
    · have h := ZFSet.mem_insert j j
      exact (ih j h (L.ord.mem_trans h hi)).advance hi
    exact fun G hg ↦ ⟨_, at_limit hg hl fun _ hj ↦ ih _ hj _⟩

variable (L : Layout M)

/-- The vertical forcing in the horizontal extension at its cut. -/
def order {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G) :
    ForcingPoset (L.world hg).carrier := (L.valid hi G hg).choose

/-- The corresponding complete inclusions. -/
theorem live {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G) :
    L.Live G i (L.order hg) := (L.valid hi G hg).choose_spec

/-- The vertical forcing at an earlier cut, read in this extension. -/
def old {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G)
    (hj : j ∈ L.δ) (hs : j ⊆ i) : ForcingPoset (L.world hg).carrier :=
  ((L.valid hj).transfer hs hg).choose

/-- The earlier order interpreted in the larger world. -/
theorem old_live {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G) (hj : j ∈ L.δ) (hs : j ⊆ i) :
    L.Live G j (L.old hg hj hs) := ((L.valid hj).transfer hs hg).choose_spec

/-- The earlier order agrees literally with the order in its own world. -/
theorem old_eq {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G) (hj : j ∈ L.δ) (hs : j ⊆ i) :
    L.old hg hj hs = later (W := (L.world hg).carrier)
      (L.order ((L.cut hj hi hs).generic hg)) ((L.cut hj hi hs).extension G) :=
  record_inj ((L.old_live hg hj hs).code.symm.trans
    ((L.value hj hi hs G).symm.trans (L.live ((L.cut hj hi hs).generic hg)).code))

end Layout

end TopologyByExample.Forcing.CaptureMixed
