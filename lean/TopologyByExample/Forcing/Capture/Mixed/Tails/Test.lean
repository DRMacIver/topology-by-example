/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Conclusion
public import TopologyByExample.Forcing.Capture.Mixed.Walk.Orders

/-!
# Membership on the model names at the endpoint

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

namespace Walk

variable (w : Walk Λ X)

/-- If the endpoint is short then every one of the models
already has cuts cofinal in it. -/
theorem short_eq (hs : Short w.full.carrier w.i) : w.endCut = w.i := by
  have h := (short_iff (w.history.guide.ccc w.hi) w.hg (trans Λ.mem w.hi) w.s.ord).mp hs
  have he := short_sup (w.s.chain.model _ (w.s.member 0)) (w.params _ (w.s.member 0)).2 w.s.ord h
  refine ZFSet.ext fun _ ↦ ⟨fun a ↦ w.s.le a, fun hj ↦ ?_⟩
  rw [← he] at hj
  obtain ⟨k, hk, hjk⟩ := ZFSet.mem_sUnion.mp hj
  exact w.s.ordinal.mem_trans hjk (w.s.bound (w.s.member 0) hk)

/-- The horizontal prefix supports the model in both cofinality cases. -/
theorem supports (hk : K ∈ w.T) : Supports (Λ.hor w.index) (Λ.hor w.hi) w.θ K := by
  have h := w.history.guide
  have hm := w.s.chain.model _ hk
  obtain ⟨hx, hi⟩ := w.params K hk
  by_cases hs : Short w.full.carrier w.i
  · refine ⟨Λ.cut w.index w.hi w.s.le, h.ccc w.hi, h.knows hm hx w.hi hi, ?_⟩
    have he (j) (hj : j ∈ Λ.δ) (hji : j = w.i) : Λ.hor hj = Λ.hor w.hi := by subst j; rfl
    rw [he _ w.index (w.short_eq hs)]
    exact fun _ hp _ ↦ hp
  exact h.supports h.unions w.hg w.s.limit hs hm hx hi w.index w.s.le (w.s.bound hk)

/-- The earlier world contains the ground model. -/
theorem ground : M.carrier ⊆ w.world.carrier := subset_genericExtension _ w.here.one_mem

/-- A single relation serving every member of the tower. Only
pairs of names in a common model need to be decided. -/
theorem membership :
    ∃ R ∈ w.world.carrier, ∀ K ∈ w.T, ∀ a ∈ names (Λ.hor w.hi) K, ∀ b ∈ names (Λ.hor w.hi) K,
      ZFSet.pair a b ∈ R ↔ val w.G a ∈ val w.G b := by
  let P := Λ.hor w.index
  let Q := Λ.hor w.hi
  let B := names Q (ZFSet.sUnion w.T)
  have hb : B ∈ M.carrier := name_set _ (sUnion_mem w.s.chain.mem)
  have sub {K} (hk : K ∈ w.T) : names Q K ⊆ B :=
    fun _ h ↦ mem_names.mpr ⟨ZFSet.mem_sUnion.mpr ⟨_, hk, (mem_names.mp h).1⟩,
      (mem_names.mp h).2⟩
  obtain ⟨F, hf, he⟩ := forcing_table Q hb
  have hf' := w.ground hf
  have hz : residual P Q (part P w.G) ∈ w.world.carrier := residual_mem Q w.here
  let R a b := ∃ q ∈ residual P Q (part P w.G), ZFSet.pair (ZFSet.pair a b) q ∈ F
  have hd : Definable2 w.world.carrier R := by unfold R; zfdef
  refine ⟨_, pairSep_mem hd (w.ground hb) (w.ground hb), fun K hk a ha b hb ↦ ?_⟩
  rw [pair_mem_pairSep, and_iff_right (sub hk ha), and_iff_right (sub hk hb),
    (w.supports hk).test w.hg ha hb]
  exact exists_congr fun q ↦ and_congr_right fun hq ↦
    he _ (sub hk ha) _ (sub hk hb) _ (ZFSet.mem_sep.mp hq).1

end Walk

end TopologyByExample.Forcing.CaptureMixed
