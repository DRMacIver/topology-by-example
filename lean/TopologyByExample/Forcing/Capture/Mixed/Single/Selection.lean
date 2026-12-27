/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Context.Model
public import TopologyByExample.Forcing.Capture.Mixed.Interval.Choose
public import TopologyByExample.Forcing.Capture.Mixed.Masters.Reflection
public import TopologyByExample.Forcing.Capture.Mixed.Single.Product

/-!
# Meeting one task inside the model

Let `P` be the order at an earlier cut, `Q` the order at a later one and `U` the pattern order.

* `product_pick`: let `p` be a master condition over `K` for the product of `P` and `U`, and a
  reduction of some `x ∈ K`. For each dense subset of the product of `Q` and `U` in `K` there is
  `y ≤ x` in `K` which meets it with a pattern compatible with a given one, and some `r ≤ p` is a
  reduction of `y`.
* `product_basic`: a condition which is generic over `K` for the product with the weakest pattern is
  generic over `K`.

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

open CaptureMarks (Quiet Master product_relation_mem)
open CapturePatterns (prod_compat)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}
  {Λ : Layout M}
  {U : ForcingPoset V}

variable {P Q U : ForcingPoset M.carrier}

/-- A product master at an earlier cut can meet a task in the
model while retaining a reduction at that cut. -/
theorem product_pick (c : Cut P Q) (hk : Knows P θ K) (hq : Knows Q θ K)
    (hu : U.P ∈ K) (hl : U.le ∈ K) (hd : D ∈ K) (hD : (prodPoset Q U).IsDense D)
    (hx : x ∈ K) (hm : Master P U K p) (ht : t ∈ U.P) (hs : p ∈ shadow P Q x) :
    ∃ y ∈ K, Q.Le y x ∧ (∃ v ∈ K, v ∈ U.P ∧ ZFSet.pair y v ∈ D ∩ K ∧ U.Compat t v) ∧
      ∃ r, P.Le r p ∧ r ∈ shadow P Q y := by
  let A := ZFSet.sep (fun z ↦ ∃ y ∈ Q.P, ∃ v ∈ U.P, z = ZFSet.pair y v ∧ Q.Le y x) D
  have ha : A ∈ K := by
    refine hk.toModel.sep hd (PureDelta0.bex 1 (PureDelta0.bex 3
      ((PureDelta0.isPair 1 0 2).and (PureDelta0.pair_mem 1 5 6))))
      [Q.P, U.P, x, Q.le] (by simp [hq.points, hu, hx, hq.order]) (fun _ _ ↦ Iff.rfl)
  obtain ⟨z, hz, hzk, r, hr, hrs⟩ := choose_in_model hk.toModel
    (model_prod_mem hk.toModel hk.points hu)
    (product_relation_mem hk.toModel hk.points hk.order hu hl)
    (model_prod_mem hk.toModel hq.points hu)
    (product_relation_mem hk.toModel hq.points hq.order hu hl)
    (product_cut c U) (hm.product _ ht) ha (product_cover hD ht hs)
  obtain ⟨hzD, y, hy, v, hv, rfl, hl⟩ := ZFSet.mem_sep.mp hz
  obtain ⟨hyk, hvk⟩ := hk.toModel.unpair hzk
  obtain ⟨r, -, u, -, rfl⟩ := ZFSet.mem_prod.mp hr.mem_left
  obtain ⟨hrp, hut⟩ := prodPoset_le_iff.mp hr
  obtain ⟨hr', w, hw, hwu, hwv⟩ := product_shadow hrs
  exact ⟨_, hyk, hl, ⟨_, hvk, hv, ZFSet.mem_inter.mpr ⟨hzD, hzk⟩, _, hw, hwu.trans hut, hwv⟩,
    _, hrp, hr'⟩

/-- Genericity for the product implies ordinary genericity. -/
theorem product_basic (hk : Model V θ K) {P U : ForcingPoset V}
    (hu : U.P ∈ K) (hp : p ∈ P.P)
    (h : IsNGenericIn V (prodPoset P U) K (ZFSet.pair p U.one)) : IsNGenericIn V P K p := by
  refine ⟨hp, fun D hd hs hv r hr ↦ ?_⟩
  have hsub : ZFSet.prod D U.P ⊆ (prodPoset P U).P := by
    intro z hz
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hs ha, hb⟩
  have hden : (prodPoset P U).IsDense (ZFSet.prod D U.P) := by
    intro z hz
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨x, hx, hxa⟩ := hv a ha
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hx, hb⟩, prodPoset_le_iff.mpr ⟨hxa, .refl hb⟩⟩
  obtain ⟨z, hz, hh⟩ := h.2 _ (model_prod_mem hk hd hu) hsub hden _
    (prodPoset_le_iff.mpr ⟨hr, .refl U.one_mem_P⟩)
  obtain ⟨hd', hk'⟩ := ZFSet.mem_inter.mp hz
  obtain ⟨x, hx, b, _, rfl⟩ := ZFSet.mem_prod.mp hd'
  exact ⟨_, ZFSet.mem_inter.mpr ⟨hx, (hk.unpair hk').1⟩, (of_prod_compat hh).1⟩

end TopologyByExample.Forcing.CaptureMixed
