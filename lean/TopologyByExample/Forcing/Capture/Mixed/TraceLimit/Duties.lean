/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.Cofinality
public import TopologyByExample.Forcing.Capture.Mixed.TraceStep.Earlier

/-!
# Locating the dense traces

At uncountable cofinality the boundedness assertion supplies the
model conditions and dense traces at a smaller cut. At countable
cofinality that cut is the endpoint, and taking intersections with
the lifted model gives the same conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open NoNewReals (Tower)
open NoNewReals.Tower (seg mem_seg)

variable {Λ : Layout M}

open CaptureStages CaptureIteration

variable {O : ZFSet.{u}}

/-- The dense traces on a countable model form an internal countable set. -/
theorem dense_traces (P : ForcingPoset V) (hk : K ∈ V) (hc : IsCountableIn V K) :
    ∃ Z ∈ V, IsCountableIn V Z ∧
      ∀ z, z ∈ Z ↔ ∃ D ∈ K, D ⊆ P.P ∧ P.IsDense D ∧ z = D ∩ K := by
  let A := ZFSet.sep (fun D ↦ D ⊆ P.P ∧ P.IsDense D) K
  have hp := P.P_mem
  have ha : A ∈ V := sep_mem_of_definable (by
    unfold ForcingPoset.IsDense
    zfdef [definable_le P]) hk
  have hA := isCountableIn_of_subset ha hk ZFSet.sep_subset hc
  have h : Definable2 V fun D z ↦ ∀ p ∈ V, p ∈ z ↔ p ∈ D ∧ p ∈ K := by zfdef
  have hd : Definable2 V fun D z ↦ z = D ∩ K := by
    refine h.of_iff fun ρ hρ ↦ ?_
    beta_reduce
    rw [internal_ext (hρ 1) (inter_mem (hρ 0) hk)]
    exact forall_congr' fun _ ↦ forall_congr' fun _ ↦ iff_congr Iff.rfl ZFSet.mem_inter.symm
  obtain ⟨Z, hz, hh, he⟩ := NoNewReals.exists_countable_image hd ha hA fun D hD ↦
    ⟨_, ⟨inter_mem (trans ha hD) hk, rfl⟩, fun _ h ↦ h.2⟩
  refine ⟨_, hz, hh, fun z ↦ (he z).trans ⟨?_, ?_⟩⟩
  · rintro ⟨-, D, hD, rfl⟩
    obtain ⟨hd, hs, hv⟩ := ZFSet.mem_sep.mp hD
    exact ⟨_, hd, hs, hv, rfl⟩
  rintro ⟨D, hd, hs, hv, rfl⟩
  exact ⟨inter_mem (trans hk hd) hk, _, ZFSet.mem_sep.mpr ⟨hd, hs, hv⟩, rfl⟩

/-- The data needed for limit conditions are available at the supremum
of the model cuts. -/
theorem duties {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G) (hl : Limit i)
    (h : Bundle Λ X θ θ' K n) (hik : i ∈ K) (hb : Λ.Bounded X hi)
    (hσ : σ ∈ Λ.δ) (hs : σ ⊆ i) (hc : K ∩ i ⊆ σ) (he : ZFSet.sUnion (K ∩ i) = σ) :
    let N := Λ.view hg K
    let P := Λ.order hg
    let U := Λ.old hg hσ hs
    let W := (Λ.world ((Λ.cut hσ hi hs).generic hg)).carrier
    P.P ∩ N ∈ W ∧ P.P ∩ N ⊆ U.P ∧
      ∃ Z ∈ W, IsCountableIn W Z ∧
        ∀ z, z ∈ Z ↔ ∃ D ∈ N, D ⊆ P.P ∧ P.IsDense D ∧ z = D ∩ N := by
  by_cases hv : Short (Λ.world hg).carrier i
  swap
  · exact hb _ hg hl hv _ _ h.model h.sub hik σ hσ hs hc
  have h' := (short_iff (h.base.ccc hi) hg (trans Λ.mem hi) (Λ.ord.mem hi)).mp hv
  have hσi : σ = i := he.symm.trans (short_sup h.model hik (Λ.ord.mem hi) h')
  clear he
  subst σ
  have hw : (Λ.world hg).carrier ⊆ (Λ.world ((Λ.cut hi hi hs).generic hg)).carrier := by
    change genericExtension M.carrier (Λ.hor hi).P G ⊆
      genericExtension M.carrier (Λ.hor hi).P (part (Λ.hor hi) G)
    rw [part_self hg.toIsFilter]
  have hm := h.lift_model hg hik
  obtain ⟨Z, hz, hh, he⟩ := dense_traces (Λ.order hg) hm.elem.1 hm.elem.2.1
  refine ⟨hw (inter_mem (Λ.order hg).P_mem hm.elem.1), ?_, _, hw hz,
    HasInjectionIn.in_larger_model hh hw, he⟩
  rw [old_here hg hs]
  exact fun _ h ↦ (ZFSet.mem_inter.mp h).1

end TopologyByExample.Forcing.CaptureNoNew
