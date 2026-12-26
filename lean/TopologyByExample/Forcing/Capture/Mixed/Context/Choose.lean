/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Context.Model
public import TopologyByExample.Forcing.TreePoset.Params

/-!
# Choosing parameters for all the horizontal extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}


namespace Layout

variable {L : Layout M}

/-- Knowledge of the horizontal order follows from the index and table. -/
theorem knows_at {hi : i ∈ L.δ} (h : Height L α) (hk : Model M.carrier θ K)
    (he : L.E ∈ K) (hb : bound M.carrier α ∈ K) (hi' : i ∈ K) :
    Knows (L.hor hi) θ K := by
  have ha : record (L.hor hi) ∈ K := L.read hi ▸ model_apply hk he hi'
  obtain ⟨hp, hl, ht⟩ := model_record hk ha
  exact ⟨hk, hp, hl, ht,
    hk.hered (model_power hk hp hb (power_sub (hk.trans hp) h.mem h.ord (h.hor hi)))⟩

/-- Room for sets of binary relations in the horizontal extension. -/
theorem pairs_at {hi : i ∈ L.δ} (h : Height L α) (hc : HasCCC M.carrier (L.hor hi))
    (hg : IsGeneric (L.hor hi) G) (hm : Model (L.world hg).carrier θ K)
    (hb : bound (L.world hg).carrier α ∈ K) :
    binPairs (L.world hg).carrier ∈ K ∧
      powersetIn (L.world hg).carrier (binPairs (L.world hg).carrier) ∈
        heredCardLtIn (L.world hg).carrier θ := by
  have hr : (ZFSet.prod (aleph1In (L.world hg).carrier) (zfNat 2)).rank < α.rank := by
    rw [ccc_aleph1In_eq M _ hc hg]
    exact h.pairs
  have hv := model_prod_mem hm (hm.aleph1 hb)
    (hm.countable_subset (hm.omega_mem hb) isCountableIn_omega (zfNat_mem_omega 2))
  have ha := subset_genericExtension _ hg.one_mem h.mem
  have ht := model_power hm hv hb (power_sub (hm.trans hv) ha h.ord hr)
  exact ⟨ht, hm.hered (model_power hm ht hb (double_sub (hm.trans hv) ha h.ord hr))⟩

/-- The ground power set used to read relations on names for conditions. -/
def reservoir (V : Set ZFSet.{u}) [TransitiveModel V] (α : ZFSet.{u}) :=
  powersetIn V (ZFSet.prod (vStageIn V α) (vStageIn V α))

/-- A context with enough room for names for subsets of old orders. -/
structure Access (L : Layout M) (X : ZFSet.{u}) : Prop extends L.Context X where
  /-- One ground set suffices to contain the relations used at every cut. -/
  space : ∃ α, Height L α ∧ reservoir M.carrier α ∈ X

/-- A common context exists as soon as the horizontal orders are ccc. -/
theorem context (L : Layout M) (hc : ∀ {i} (hi : i ∈ L.δ), HasCCC M.carrier (L.hor hi)) :
    ∃ X, L.Access X := by
  obtain ⟨α, ha⟩ := height L
  obtain ⟨F, hf, hs⟩ := supplies L ha.mem
  have hr : reservoir M.carrier α ∈ M.carrier :=
    powersetIn_mem (prod_mem (vStageIn_mem ha.mem) (vStageIn_mem ha.mem))
  obtain ⟨X, hx, ht, hX⟩ := parameters (V := M.carrier)
    [L.δ, L.E, L.T, L.names, F, bound M.carrier α, reservoir M.carrier α]
    (by simp [L.mem, L.horizontal, L.patterns, L.names_mem, hf, bound_mem ha.mem, hr])
  have hn {θ K i} (hk : Model M.carrier θ K) (hu : X ⊆ K) (hi : i ∈ L.δ) (hik : i ∈ K) :
      Knows (L.hor hi) θ K :=
    knows_at ha hk (hu (hX _ (by simp))) (hu (hX _ (by simp))) hik
  refine ⟨X, ⟨hx, ht, hc, ?_, ?_, ?_, ?_, ?_, ?_⟩, α, ha, hX _ (by simp)⟩
  · intro i hi G hg θ K hk hu hik
    exact (hn hk hu hi hik).lift (hc hi) hg
  · intro i hi G hg θ K hk hu hik
    exact (hn hk hu hi hik).sub hg
  · intro i hi G hg θ K hk hu hik
    exact pairs_at ha (hc hi) hg ((hn hk hu hi hik).lift (hc hi) hg)
      (hs.view hg hk hik (hu (hX _ (by simp))) ha.mem ha.ord)
  · intro i hi G hg θ K hk hu hik j hj hjk hji P hp
    have h := vertical_data ha hg hk (hu (hX _ (by simp))) ((hn hk hu hi hik).lift (hc hi) hg)
      (hs.view hg hk hik (hu (hX _ (by simp))) ha.mem ha.ord) hj hjk hji hp
    exact ⟨h.points, h.order, h.top, h.pow⟩
  · intro θ K hk hu i hi hik
    have h := hn hk hu hi hik
    exact ⟨h.points, h.order, h.top, h.pow⟩
  · intro K hu
    exact ⟨hu (hX _ (by simp)), hu (hX _ (by simp)), hu (hX _ (by simp)), hu (hX _ (by simp))⟩

end Layout

end TopologyByExample.Forcing.CaptureMixed
