/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Interval.Basic
public import TopologyByExample.Forcing.Capture.Mixed.Interval.Choose
public import TopologyByExample.Forcing.Capture.Mixed.Masters.Bounded

/-!
# Passing a tower requirement through a complete cut

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages
open NoNewReals (IsChain)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

variable {P Q R : ForcingPoset M.carrier}

/-- Advance the prefix, keeping a specified condition in the
longer order compatible with the new generic. -/
theorem Interval.next (h : Interval P Q T) (c : Cut P Q) (d : Cut Q R)
    (ht : IsChain M.carrier θ T) (hne : ∃ K, K ∈ T)
    (hk : ∀ K ∈ T, Knows P θ K ∧ Knows Q θ K ∧ Knows R θ K)
    (hx : ∀ K ∈ T, x ∈ K) (hm : p ∈ masters P T) (hs : p ∈ shadow P R x) :
    ∃ q ∈ masters Q T, Q.Le q p ∧ q ∈ shadow Q R x := by
  obtain ⟨K, hK, hmin⟩ := first_model ht hne
  obtain ⟨ha, hb, he⟩ := hk K hK
  have hA := model_shadow ha.toModel hb.points hb.order he.points he.order (hx K hK)
  rw [← c.project_shadow d] at hs
  obtain ⟨a, haa, hak, r, hr, hr'⟩ := choose_in_model ha.toModel ha.points ha.order
    hb.points hb.order c ((mem_masters.mp hm).2 K hK) hA hs
  obtain ⟨q, hq, hqr, hqa⟩ := h.strengthen (mem_shadow.mp haa).1
    (fun N hn ↦ hmin N hn hak) ((masters_value _ _).down hr hm) hr'
  exact ⟨_, hq, hqr.trans (c.mono hr), (d.principal _).down hqa haa⟩

/-- Two adjacent intervals compose. -/
theorem Interval.trans (h : Interval P Q T) (g : Interval Q R T)
    (c : Cut P Q) (d : Cut Q R) (ht : IsChain M.carrier θ T)
    (hk : ∀ K ∈ T, Knows P θ K ∧ Knows Q θ K ∧ Knows R θ K) :
    Interval P R T := by
  by_cases he : ∃ K, K ∈ T
  · refine interval_of_strengthening (c.trans d) fun x hx hv p hm hs ↦ ?_
    obtain ⟨q, hq, hqp, hq'⟩ := h.next c d ht he hk hv hm hs
    obtain ⟨r, hr, hrq, hrx⟩ := g.strengthen hx hv hq hq'
    exact ⟨_, hr, hrq.trans (d.mono hqp), hrx⟩
  exact interval_empty (c.trans d) he

/-- Reflect the set of successful final conditions into a larger
model containing the earlier tower. -/
theorem model_targets (hk : Model V θ K) {U : ForcingPoset V} (hu : U.P ∈ K)
    (hl : U.le ∈ K) (ht : T ∈ K) (hx : x ∈ K) :
    masters U T ∩ shadow U U x ∈ K := by
  have he : masters U T ∈ K := by
    refine hk.sep hu (PureDelta0.ball 3 (CaptureMarks.pure_predense 2 3 0 1))
      [U.P, U.le, T] (by simp [hu, hl, ht]) ?_
    exact fun _ _ ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦ CaptureMarks.predense_iff
  have hf := model_shadow hk hu hl hu hl hx
  have eq : masters U T ∩ shadow U U x =
      ZFSet.sep (fun p ↦ p ∈ shadow U U x) (masters U T) :=
    ZFSet.ext fun _ ↦ by rw [ZFSet.mem_inter, ZFSet.mem_sep]
  rw [eq]
  exact hk.sep he (PureDelta0.mem 0 1) [shadow U U x] (by simp [hf]) (fun _ _ ↦ Iff.rfl)

/-- Consume the part of the tower that lies inside the next model.
The new final condition can be chosen in that model. -/
theorem Interval.thin (h : Interval P Q T) (c : Cut P Q) (hn : Normal Q)
    (hp : Knows P θ K) (hq : Knows Q θ K) (ht : T ∈ K)
    (hx : x ∈ Q.P) (hk : x ∈ K) (hv : ∀ N ∈ T, x ∈ N)
    (hm : p ∈ masters P T) (hu : IsNGenericIn M.carrier P K p)
    (hs : p ∈ shadow P Q x) :
    ∃ y ∈ masters Q T, y ∈ K ∧ Q.Le y x ∧ ∃ r, P.Le r p ∧ r ∈ shadow P Q y := by
  obtain ⟨y, hy, hyk, hr⟩ := choose_in_model hp.toModel hp.points hp.order hq.points hq.order c
    hu (model_targets hq.toModel hq.points hq.order ht hk)
    (h _ hx hv (ZFSet.mem_inter.mpr ⟨hm, hs⟩))
  exact ⟨_, (ZFSet.mem_inter.mp hy).1, hyk,
    hn ((below_iff hx).mpr (ZFSet.mem_inter.mp hy).2), hr⟩

end TopologyByExample.Forcing.CaptureMixed
