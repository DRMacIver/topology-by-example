/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Tails.Tasks
public import TopologyByExample.Forcing.Capture.Mixed.Walk.Move
public import TopologyByExample.Forcing.Capture.Mixed.Walk.Solve

/-!
# Applying the earlier tower assertion within the next model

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

open NoNewReals (names mem_names)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}
  {Λ : Layout M}

namespace Layout

/-- With the endpoint and its generic fixed, the tower assertion
for one specified ground tower, at every allowable starting cut. -/
def OnTower {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G) (T : ZFSet.{u}) :=
  ∀ a ∈ i, ∀ ha : a ∈ Λ.δ, ∀ hs : a ⊆ i, (∀ K ∈ T, a ∈ K) →
    Interval (Λ.old hg ha hs) (Λ.order hg) (family (Λ.hor hi) G T)

end Layout

/-- An assertion for shorter towers, measured by rank. -/
def Shorter {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G) (X θ T : ZFSet.{u}) :=
  ∀ S : ZFSet.{u}, S.rank < T.rank →
    IsChain M.carrier θ S → (∀ K ∈ S, X ⊆ K ∧ i ∈ K) → Layout.OnTower hg S

namespace Walk

variable (w : Walk Λ X)

/-- At every rung we pass an initial segment of what remains. -/
theorem segment (n : ℕ) : IsChain M.carrier w.θ (w.passed n) :=
  (w.s.tail_chain n).below (w.s.next n)

/-- Each such segment is strictly shorter than the original tower. -/
theorem smaller (n : ℕ) : (w.passed n).rank < w.T.rank :=
  (ZFSet.rank_lt_of_mem ((w.s.tail_chain n).coherent _ (w.s.next n))).trans
    (ZFSet.rank_lt_of_mem (w.s.member (n+1)))

/-- The earlier induction hypothesis allows the next model to choose
a label that is a master for all models left behind. -/
theorem progress_finish (ih : Shorter w.hg X w.θ w.T) : w.Progress w.finish := by
  refine w.progress fun n x hx p hp ↦ ?_
  have hsub : w.passed n ⊆ w.s.tail n := fun _ h ↦ (ZFSet.mem_inter.mp h).1
  have ht := w.segment n
  have hh := ih _ (w.smaller n) ht (fun K hk ↦ w.params K (ZFSet.mem_sep.mp (hsub hk)).1)
    _ (w.earlier n) (w.rung n) (w.large n) (fun _ hk ↦ w.s.inside (hsub hk))
  have hk := w.s.member (n+1)
  have hm := w.s.chain.model _ hk
  obtain ⟨hu, hi⟩ := w.params _ hk
  have hb := w.history.guide.knows hm hu w.hi hi
  have hf : w.lifted (w.passed n) ∈ w.front (n+1) :=
    family_mem w.hg hm hb.points hb.top ((w.s.tail_chain n).coherent _ (w.s.next n)) ht.countable
  have hv := family_mono (Λ.hor w.hi) w.G hsub
  have hn : w.front (n+1) ∈ w.lifted (w.s.tail n) :=
    (lifts_family _ _ _ _).mpr ⟨_, w.s.next n, rfl⟩
  have hc := w.common hp.1
  obtain ⟨y, hy, hyk, hyx, hy'⟩ := hh.thin (w.far_cut n) (Λ.live w.hg).normal
    (w.knows_old hk (w.s.inside (w.s.next n))) (w.knows hk) hf hx (hc _ hn)
    (fun _ h ↦ hc _ (hv h)) (masters_anti _ hv hp.2.1) ((mem_masters.mp hp.2.1).2 _ hn) hp.2.2
  refine ⟨_, hyk, hyx, fun K hK ↦ ?_, hy'⟩
  exact (mem_masters.mp hy).2 _ ((lifts_family _ _ _ _).mpr ⟨_, hK, rfl⟩)

/-- Every model occurs in a completed segment. -/
theorem occurs (hc : ∀ K ∈ w.T, ∃ n, K ∈ w.s.ν (n + 1)) (hk : K ∈ w.T) :
    ∃ n, K ∈ w.passed n := by
  classical
  have h := hc K hk
  refine ⟨Nat.find h, ZFSet.mem_inter.mpr ⟨?_, Nat.find_spec h⟩⟩
  cases he : Nat.find h with
  | zero => rwa [w.s.initial]
  | succ n =>
    refine ZFSet.mem_sep.mpr ⟨hk, ?_⟩
    rcases w.s.chain.total K hk _ (w.s.member (n+1)) with h' | h'
    · exact (Nat.find_min h (m := n) (by rw [he]; exact Nat.lt_succ_self _) h').elim
    exact h'

/-- At a tower with no last member, one fused condition takes
care of all the segments. -/
theorem finish_all (ih : Shorter w.hg X w.θ w.T)
    (hc : ∀ K ∈ w.T, ∃ n, K ∈ w.s.ν (n + 1))
    (ha : w.a ∈ Λ.δ) (hs : w.a ⊆ w.i) :
    Interval (Λ.old w.hg ha hs) w.Q (w.lifted w.T) := by
  have c := between (Λ.old_live w.hg ha hs) (Λ.live w.hg) ha w.hi hs
  refine interval_of_strengthening c fun x hx hk p hm hr ↦ ?_
  obtain ⟨d, hd, hdx, h⟩ := w.solve w.internal (w.progress_finish ih) ha hs hx hk hm hr
  refine ⟨_, mem_masters.mpr ⟨hd.mem_left, fun N hn ↦ ?_⟩, hd, hdx⟩
  obtain ⟨K, hK, rfl⟩ := (lifts_family _ _ _ _).mp hn
  obtain ⟨n, hkn⟩ := w.occurs hc hK
  refine ⟨hd.mem_left, fun D hD hsub hden u hu ↦ ?_⟩
  obtain ⟨y, hy, r, -, hru, hry⟩ := h n _ hu
  obtain ⟨a, ha', v, hv, hvr, hva⟩ := (hy K hkn).2 _ hD hsub hden r hry
  exact ⟨_, ha', _, hv, hvr.trans hru, hva⟩

end Walk

end TopologyByExample.Forcing.CaptureMixed
