/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Flow.Fusion
public import TopologyByExample.Forcing.Capture.Mixed.Walk.Values

/-!
# The common fusion scheme for both limit arguments

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages
open NoNewReals (IsChain)

open CaptureNoNew

open CaptureFlow

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}
  {Λ : Layout M}

namespace Walk

variable (w : Walk Λ X)

variable {task : ℕ → ZFSet.{u} → Prop}

/-- The task at each step is visible in the smaller universe. -/
def InternalTask (task : ℕ → ZFSet.{u} → Prop) :=
  ∃ R, Definable2 w.world.carrier R ∧ ∀ n, ∀ y ∈ w.P.P, R (zfNat n) y ↔ task n y

/-- The progress assertion is proved in the full universe. -/
def Progress (task : ℕ → ZFSet.{u} → Prop) :=
  ∀ n, ∀ x ∈ w.Q.P, ∀ p, w.ready n x p →
    ∃ y, w.Q.Le y x ∧ task n y ∧ ∃ q, (w.far (n+1)).Le q p ∧ w.ready (n+1) y q

/-- Moves are descending in the smaller order. -/
def move (task : ℕ → ZFSet.{u} → Prop) (n : ℕ) (x y : ZFSet.{u}) := w.P.Le y x ∧ task n y

/-- The move relation has an internal code. -/
theorem moves (ht : w.InternalTask task) :
    Stored w.world.carrier fun n x y ↦ x ∈ w.P.P ∧ y ∈ w.P.P ∧ w.move task n x y := by
  obtain ⟨R, hr, he⟩ := ht
  have hd : Definable3 w.world.carrier fun k x y ↦ w.P.Le y x ∧ R k y := by
    zfdef [hr, definable_le w.P]
  refine store_triples w.P.P_mem w.P.P_mem (fun _ _ _ h ↦ ⟨h.1, h.2.1⟩) hd
    fun n x hx y hy ↦ ?_
  rw [he _ _ hy, and_iff_right hx, and_iff_right hy]
  rfl

/-- Pull back a label in the relevant model to the earlier order. -/
theorem label (hx : x ∈ w.Q.P) (hk : x ∈ w.front n) : x ∈ w.P.P := by
  have he : x ∈ w.seen (w.s.ν n) := ZFSet.mem_inter.mpr ⟨hx, hk⟩
  rw [w.visible (w.s.member n)] at he
  exact (ZFSet.mem_inter.mp he).1

/-- The progress assertion gives the required inequalities in the
direct union below the supremum. -/
theorem advance (hp : w.Progress task) {B : ForcingPoset w.world.carrier}
    (hc : ∀ n, Cut (w.near n) B) (n : ℕ) (hx : x ∈ w.P.P) (hb : p ∈ w.value n x) :
    ∃ y ∈ w.P.P, w.move task n x y ∧ ∃ q ∈ w.value (n+1) y, B.Le q p := by
  obtain ⟨y, hy, ht, q, hq, hq'⟩ := hp n _ (w.cut.sub hx) p ((w.ready_iff hx).mp hb)
  have hv := w.label hy.mem_left hq'.1
  refine ⟨_, hv, ⟨(w.cut.le hv hx).mp hy, ht⟩,
    _, (w.ready_iff hv).mpr hq', (hc (n+1)).mono ?_⟩
  rw [w.same] at hq
  exact hq

/-- The supremum is a short limit, so all the coherent threads
through the indicated sequence of cuts are represented. -/
theorem inverse : ∃ B : ForcingPoset w.world.carrier, ∃ D, Inverse B w.P D ∧
    (∀ n, Earlier (w.near n) B D) ∧ ∀ R, Earlier R B D → ∃ n, Cut R (w.near n) := by
  have hp := fun j hj ↦ Λ.valid (Λ.ord.mem_trans (show j ∈ w.endCut from hj) w.index)
  let t := Layout.earlier w.here hp
  have hl := w.s.ladder.limit w.s.ordinal
  have he : w.P = t.result hl.1 (Layout.cut_mem w.here) :=
    record_inj ((Λ.live w.here).code.symm.trans (Layout.at_limit w.here hl hp).code)
  have hu : Short w.world.carrier w.endCut :=
    (short_iff (w.history.guide.ccc w.index) w.here (trans Λ.mem w.index) w.s.ordinal).mpr
      (w.s.ladder.short w.s.ordinal)
  have ho (n) : w.near n = t.order (w.s.ladder.mem n) :=
    record_inj ((Λ.old_live w.here (w.rung n) (w.small n)).code.symm.trans
      ((Λ.previous_value (Λ.empty w.here) (w.s.ladder.mem n)).symm.trans
        (t.code (w.s.ladder.mem n))))
  refine ⟨t.direct hl.1, dom (ran (val (part (Λ.hor w.index) w.G) (Λ.previousNames w.endCut))),
    ?_, ?_, ?_⟩
  · rw [he]
    exact t.inverse _ _ hu
  · intro n
    rw [ho]
    exact t.earlier _ _
  intro R hr
  obtain ⟨k, hk, hk'⟩ := t.carriers.mp hr.index
  obtain ⟨n, hkn⟩ := w.s.ladder.cofinal _ hk
  refine ⟨n, ?_⟩
  rw [ho]
  refine nested hr.toCut (t.toDirect hl.1 (w.s.ladder.mem n)) ?_
  rw [hk']
  exact (t.cut hk _ ((t.ord.mem (w.s.ladder.mem n)).subset_of_mem hkn)).sub

/-- Fusion with the specified tasks. -/
theorem fuse (ht : w.InternalTask task) (hp : w.Progress task)
    (hx : x ∈ w.P.P) (hb : p ∈ w.value 0 x) :
    ∃ d S, Fusion w.P w.P.P w.near w.value (w.move task) x p d S := by
  obtain ⟨B, D, hg, he, hc⟩ := w.inverse
  have hv : Scheme B D w.P.P w.near w.value (w.move task) :=
    ⟨w.P.P_mem, he, w.near_step, hc, w.carriers, w.choices, w.moves ht,
      fun n x _ ↦ w.regular n x, fun n _ hx _ hb ↦
        w.advance hp (fun n ↦ (he n).toCut) n hx hb⟩
  exact hv.fuse hg hx hb

end Walk

end TopologyByExample.Forcing.CaptureMixed
