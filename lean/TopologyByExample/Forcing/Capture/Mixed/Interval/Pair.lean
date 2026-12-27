/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Context.Model
public import TopologyByExample.Forcing.Capture.Mixed.Lift.Dense
public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Hits
public import TopologyByExample.Forcing.Capture.Mixed.Transition.Step

/-!
# Master conditions for the tagged two-step order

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

open CaptureLift CaptureNoNew

variable {P : ForcingPoset M.carrier} {R : ForcedPosetData M P} {t₀ : Presented R i}

/-- Genericity over the smaller model and then over its lift gives
genericity for the combined order. -/
theorem two_meets (h : Tagged t₀ θ K) (hk : Knows P θ K)
    (hj : IsGeneric t₀.poset J) (hg : IsGeneric P (part P J))
    (hf : NoNewReals.GenFor P K (part P J))
    (hs : Meets (R.eval hg) (genericSubmodel P K (part P J)) (secondFilter t₀ J)) :
    Meets t₀.poset K J := by
  intro D hd _ hv
  let X := ZFSet.sep (fun σ ↦ val (part P J) σ ∈ secondFilter t₀ J) (NoNewReals.names P K)
  have hm : ∀ E ∈ genericSubmodel P K (part P J), E ⊆ (R.eval hg).P →
      (R.eval hg).IsDense E → ∃ σ ∈ X, val (part P J) σ ∈ E := by
    intro E he hu hd'
    obtain ⟨y, hy, hy'⟩ := hs E he hu hd'
    obtain ⟨hye, hyk⟩ := ZFSet.mem_inter.mp hy'
    obtain ⟨σ, hσ, hn, rfl⟩ := (mem_genericSubmodel_iff P hg.one_mem).mp hyk
    exact ⟨_, ZFSet.mem_sep.mpr ⟨NoNewReals.mem_names.mpr ⟨hσ, hn⟩, hy⟩, hye⟩
  obtain ⟨d, hdk, hdd, a, ha, -, b, -, hl, σ, hσ, he⟩ :=
    h.lift hk.points hk.order hk.pow hg hf hd hv ZFSet.sep_subset hm
  have hb := (tagged_iff t₀).mp hl.mem_left
  have ht := (active_tag t₀ hj hg hb).mpr ⟨ha, he.symm ▸ (ZFSet.mem_sep.mp hσ).2⟩
  exact ⟨_, hj.upward ht hl.mem_right hl, ZFSet.mem_inter.mpr ⟨hdd, hdk⟩⟩

/-- Combine the master prefix with a forced master in the second forcing. -/
theorem tag_master (h : Tagged t₀ θ K) (hk : Knows P θ K) (hn : Normal P)
    (ha : ZFSet.pair p σ ∈ twoStepP M P R) (hp : IsNGenericIn M.carrier P K p)
    (hf : ∀ G, ∀ hg : IsGeneric P G, p ∈ G →
      IsNGenericIn (M.extend P hg).carrier (R.eval hg) (genericSubmodel P K G) (val G σ)) :
    IsNGenericIn M.carrier t₀.poset K (ZFSet.pair i (ZFSet.pair p σ)) := by
  refine (master_iff h.model.elem.1 (t₀.tag ha)).mpr fun J hj hJ ↦ ?_
  have hg := (CaptureLift.cut t₀ hn).generic hj
  obtain ⟨hpg, hs⟩ := (active_tag t₀ hj hg ha).mp hJ
  have hm := hf _ hg hpg
  exact two_meets h hk hj hg ⟨_, hpg, hp⟩
    ((master_iff (M := M.extend _ hg) (genericSubmodel_mem P hk.elem.1 hg) hm.1).mp
      hm _ (second_generic t₀ hj hg) hs)

end TopologyByExample.Forcing.CaptureMixed
