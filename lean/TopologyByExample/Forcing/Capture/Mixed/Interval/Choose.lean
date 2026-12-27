/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Extension
public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Hits

/-!
# Choosing a reduction in an elementary submodel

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

/-- Being a reduction is a bounded assertion about the two orders. -/
theorem pure_reduces (a b c d e f : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ∀ r ∈ ρ a, ZFSet.pair r (ρ e) ∈ ρ b →
      ∃ s ∈ ρ c, ZFSet.pair s r ∈ ρ d ∧ ZFSet.pair s (ρ f) ∈ ρ d :=
  PureDelta0.ball a ((PureDelta0.pair_mem 0 (e+1) (b+1)).imp
    (PureDelta0.bex (c+1) ((PureDelta0.pair_mem 0 1 (d+2)).and
      (PureDelta0.pair_mem 0 (f+2) (d+2)))))

/-- The projection of a condition belongs to every model containing the data. -/
theorem model_shadow (hk : Model V θ K) (hp : P.P ∈ K) (hl : P.le ∈ K)
    (hq : Q.P ∈ K) (ho : Q.le ∈ K) (hx : x ∈ K) : shadow P Q x ∈ K := by
  have he : shadow P Q x = ZFSet.sep (fun p ↦ Reduces P Q p x) P.P :=
    ZFSet.ext fun _ ↦ by rw [mem_shadow, ZFSet.mem_sep]
  rw [he]
  exact hk.sep hp (pure_reduces 1 2 3 4 0 5) [P.P, P.le, Q.P, Q.le, x]
    (by simp [hp, hl, hq, ho, hx]) (fun _ _ ↦ Iff.rfl)

variable {P Q : ForcingPoset M.carrier}

/-- If a master condition forces that a projected family is met, we
can choose a member within the model and retain a strengthening of
the prefix as a reduction. -/
theorem choose_in_model (hk : Model M.carrier θ K) (hp : P.P ∈ K) (hl : P.le ∈ K)
    (hq : Q.P ∈ K) (ho : Q.le ∈ K) (c : Cut P Q)
    (hm : IsNGenericIn M.carrier P K p) (ha : A ∈ K) (hc : p ∈ cover P Q A) :
    ∃ a ∈ A, a ∈ K ∧ ∃ r, P.Le r p ∧ r ∈ shadow P Q a := by
  let B := ZFSet.sep (fun r ↦ ∃ a ∈ A, Reduces P Q r a) P.P
  have hb : B ∈ K :=
    hk.sep hp (PureDelta0.bex 5 (pure_reduces 2 3 4 5 1 0)) [P.P, P.le, Q.P, Q.le, A]
      (by simp [hp, hl, hq, ho, ha]) (fun _ _ ↦ Iff.rfl)
  obtain ⟨G, hg, hpg⟩ := exists_generic M P hm.1
  obtain ⟨a, haa, r, hr, hs⟩ := c.choose hg (hk.trans ha) ⟨_, hpg, hc⟩
  obtain ⟨q, hqg, hq'⟩ := master_hit hk hp hl hg hm hpg hb
    ⟨_, hr, ZFSet.mem_sep.mpr ⟨hg.subset hr, _, haa, (mem_shadow.mp hs).2⟩⟩
  obtain ⟨hqb, hqk⟩ := ZFSet.mem_inter.mp hq'
  obtain ⟨y, hyk, hya, hy⟩ := hk.witness ha (pure_reduces 1 2 3 4 5 0)
    [P.P, P.le, Q.P, Q.le, q] (by simp [hp, hl, hq, ho, hqk])
    (P := fun y ↦ Reduces P Q q y) (fun _ _ ↦ Iff.rfl) (ZFSet.mem_sep.mp hqb).2
  obtain ⟨u, hu, hup, huq⟩ := hg.directed hpg hqg
  exact ⟨_, hya, hyk, _, hup, mem_shadow.mpr ⟨hg.subset hu, hy.mono huq⟩⟩

end TopologyByExample.Forcing.CaptureMixed
