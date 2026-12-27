/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.RuleStamp
public import TopologyByExample.Forcing.Square.Closure

/-!
# Internal guides carrying their own certificates

Extending the graph of the guide by its data at the first uncountable
ordinal keeps the entire witness in the model. Reading the original
levels just amounts to restricting the graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Levels

open Germ Program CaptureGuides CaptureVertices CaptureFrame Filter

variable {Ω π D I α β γ δ ε i j k f g h x y z E Q r w c s t a L : ZFSet.{u}} {P : Size.{u}}
  {R : ZFSet.{u} → Prop}

open Diagram

variable {C D' E' Q' c' q e d n m : ZFSet.{u}} {N : Device.{u}}

variable {W Y Z U A v l : ZFSet.{u}}

open Rule

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {b J T R : ZFSet.{u}} {J₀ : Size.{u}} {Mask : Columns.{u}}

theorem signed_level (h : Signed N S B U Ω π w q J R) (hα : α ∈ Ω) :
    apply (restrict R Ω) α = apply R α :=
  apply_restrict (isFunction_of_isFunc h.1)
    (by rw [dom_eq_of_isFunc h.1]; exact ZFSet.mem_insert_of_mem _ hα) hα

theorem certified (K : Context V S X B Ω π P I) (hmv : M ⊆ V)
    (hL : AddsLists M V S B P) (hC : C ∈ states V S B Ω π P)
    (hq : q ∈ V) (hn : N.Correct q) (hJ : J ∈ V) (hw : w ∈ V)
    (hw' : IsInjection (aleph1In V) X w)
    (h₀ : Reserve V P J₀ Mask) (h₁ : Selects V (language K.frame) J₀ Mask) :
    ∃ R ∈ V, Family V S B Ω π P (restrict R Ω) ∧ HasLists M V S B Ω (restrict R Ω) ∧
      Contains S (restrict R Ω) C ∧ Signed N S B (aleph1In V) Ω π w q J R := by
  obtain ⟨D, r, s, E, Q, c, b, H, hl, hd, hr, hs, ha, hcm, hcf, hcs, hb, hbc, h⟩ :=
    guide K hmv hL hC hq hn hJ hw hw' h₀ h₁
  let T := stamp (indices S B Ω) r s E Q c b
  have ht : T ∈ V := stamp_mem hs.mem hr.graph hs.graph ha.eq_mem ha.fix_mem hcm hb
  have hg : Stamped N S B (aleph1In V) Ω π w q J D T :=
    (stamped_iff ht hr.mem hn).mpr ⟨_, _, _, _, _, _, rfl, hr, hs, ha, hcm, hcf, hcs, hb, hbc, h⟩
  let R := insert (ZFSet.pair (aleph1In V) T) D
  have hf := isFunction_of_isFunc H.func
  have hdom := dom_eq_of_isFunc H.func
  have hh : aleph1In V ∉ Ω := fun e ↦ ZFSet.mem_irrefl _ (K.levels.small e)
  have hn' : aleph1In V ∉ dom D := hdom.symm ▸ hh
  have hcut : restrict R Ω = D := by
    ext p
    constructor
    · intro hp
      obtain ⟨hp, x, hx, y, rfl⟩ := mem_restrict.mp hp
      exact (ZFSet.mem_insert_iff.mp hp).resolve_left fun he ↦
        hh ((ZFSet.pair_inj.mp he).1 ▸ hx)
    intro hp
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (H.func.1 hp)
    exact pair_mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hp, hx⟩
  have hf' : IsFunction R := isFunction_insert_pair hf hn'
  have hdom' : dom R = insert (aleph1In V) Ω := by
    change dom (insert (ZFSet.pair (aleph1In V) T) D) = _
    rw [dom_insert_pair, hdom]
  refine ⟨R, insert_mem (pair_mem aleph1In_mem ht) H.mem, ?_⟩
  rw [hcut]
  refine ⟨H, hl, hd, hdom' ▸ hf'.isFunc_dom_ran, ?_⟩
  rwa [hcut, show apply R (aleph1In V) = T from apply_insert_pair_self hf hn']

end Levels

end TopologyByExample.Forcing.CaptureSmall
