/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Model
public import TopologyByExample.Forcing.Poset.Product

/-!
# Meeting product dense sets

Product predensity witnessed along the series suffices for both
ordinary and product genericity of a lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

variable {Q : ZFSet.{u}} {L₀ : ForcingPoset V}

/-- Product predensity witnessed by conditions in a given series and
pattern conditions in the specified submodel. -/
def ProductTrace (R P : ForcingPoset V) (K Q : ZFSet.{u}) :=
  ∀ D ∈ K, D ⊆ (prodPoset R P).P → (prodPoset R P).IsDense D →
    ∀ w ∈ P.P, ∃ q ∈ Q, ∃ v ∈ K, ZFSet.pair q v ∈ D ∧ P.Compat w v

/-- The product requirement also meets ordinary dense sets. -/
theorem ProductTrace.full (h : ProductTrace L₀ P K Q) (hk : Model V θ K)
    (hp : P.P ∈ K) (hs : Q ⊆ K) : Full L₀ K {x | x ∈ Q} := by
  intro D hd hsub hd'
  have hsub' : ZFSet.prod D P.P ⊆ (prodPoset L₀ P).P := by
    intro x hx
    obtain ⟨q, hq, v, hv, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hsub hq, hv⟩
  have hh : (prodPoset L₀ P).IsDense (ZFSet.prod D P.P) := by
    intro x hx
    obtain ⟨q, hq, v, hv, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨r, hr, hrq⟩ := hd' q hq
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hr, hv⟩, prodPoset_le_iff.mpr
      ⟨hrq, P.le_refl _ hv⟩⟩
  obtain ⟨q, hq, v, -, hqv, -⟩ := h _ (model_prod_mem hk hd hp) hsub' hh P.one P.one_mem_P
  exact ⟨_, (ZFSet.pair_mem_prod.mp hqv).1, hs hq, hq⟩

/-- A lower bound for the series paired with any pattern condition
is generic on the product. -/
theorem ProductTrace.generic (h : ProductTrace L₀ P K Q) (hk : Model V θ K)
    (hs : Q ⊆ K) (hp : p ∈ L₀.P) (hle : ∀ q ∈ Q, L₀.Le p q) (hw : w ∈ P.P) :
    IsNGenericIn V (prodPoset L₀ P) K (ZFSet.pair p w) := by
  refine ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hw⟩, fun D hd hs' hd' x hx ↦ ?_⟩
  obtain ⟨q, hq, v, hv, rfl⟩ := ZFSet.mem_prod.mp hx.mem_left
  obtain ⟨r, hr, u, hu, hh, t, ht, htv, htu⟩ := h _ hd hs' hd' v hv
  exact ⟨_, ZFSet.mem_inter.mpr ⟨hh, hk.pair (hs hr) hu⟩, ZFSet.pair q t,
    ZFSet.pair_mem_prod.mpr ⟨hq, ht⟩, prodPoset_le_iff.mpr ⟨L₀.le_refl _ hq, htv⟩,
    prodPoset_le_iff.mpr ⟨(prodPoset_le_iff.mp hx).1.trans (hle _ hr), htu⟩⟩

/-- A lower bound for a full trace is generic. -/
theorem generic_of_full (h : Full P K {x | x ∈ Q}) (hp : p ∈ P.P)
    (hle : ∀ q ∈ Q, P.Le p q) : IsNGenericIn V P K p := by
  refine ⟨hp, fun D hd hs hh r hr ↦ ?_⟩
  obtain ⟨q, hq, hk, hq'⟩ := h _ hd hs hh
  exact ⟨_, ZFSet.mem_inter.mpr ⟨hq, hk⟩, ForcingPoset.Compat.of_le (hr.trans (hle _ hq'))⟩

end TopologyByExample.Forcing.CaptureMarks
