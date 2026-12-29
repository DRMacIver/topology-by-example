/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.LaverTasks
import TopologyByExample.Forcing.LaverHitting.Elementary

/-!
# Laver forcing keeps systems which are hit by single points

Let a condition of Laver forcing force a set of countable ordinals to be unbounded for a dense and
countably compact system of neighbourhoods on `ω₁`. A point is a pure limit at a node if for each
of its neighbourhoods some condition with this node as its stem forces that members of the
neighbourhood can always be put into the set. By countable compactness, a node has pure limits
outside a given finite union of sets of the system if infinitely many of its successors have them.
Pruning gives such limits at every stem. So the pure limits at a stem are unbounded, and they reach
all neighbourhoods of all late points. A fusion over a countable elementary submodel, which treats
countably many neighbourhoods of points beyond the submodel, settles the set.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit TreePoset LaverHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A D U s t c : ZFSet.{u}}

/-- A point is a pure limit if each of its neighbourhoods admits a pure extension. -/
private def PureLim (V : Set ZFSet.{u}) [TransitiveModel V] (T A D U t x : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, LaverHit V A D (Near T) U t x n

private theorem definable_pureLim (hT : T ∈ V) (hA : A ∈ V) (hD : D ∈ V) (hU : IsLaverTree V U) :
    Definable2 V (PureLim V T A D U) := by
  have hp := definable_laverHit hA hD (definable_near hT) hU
  have hw := omega_mem (M := V)
  unfold PureLim
  zfdef [hp]

private theorem exists_pureLim_of_succ (h : IsDenseSystemIn V T) (hc : IsCompactIn V T)
    (hT : T ∈ V) (hA : A ∈ V) (hD : IsFamily (laverPoset V) A D) (hU : IsLaverTree V U)
    (ht : t ∈ U) (hcc : c ∈ codes V)
    (hi : ∀ i ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, i ∈ k ∧ snoc t k ∈ U ∧
      ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ PureLim V T A D U (snoc t k) x) :
    ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ PureLim V T A D U t x := by
  let R (k b : ZFSet.{u}) := ∃ v ∈ U, v = snoc t k ∧ PureLim V T A D U v b
  have hsn : Definable2 V fun k v ↦ v = snoc t k :=
    (AgreementNode.delta0_snoc (trans hU.1 ht) 0 1).toDefinable
  have hpl := definable_pureLim hT hA hD.mem hU
  have hUV := hU.1
  have hR : Definable2 V R := by unfold R; zfdef [hsn, hpl]
  obtain ⟨x, hx, hcx, hlim⟩ := h.exists_cluster hc hT hcc hR fun i hi' ↦ by
    obtain ⟨k, hk, hik, hu, x, hx, hcx, hl⟩ := hi i hi'
    exact ⟨k, hk, hik, x, hx, hcx, _, hu, rfl, hl⟩
  refine ⟨x, hx, hcx, fun n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  refine LaverHit.of_succ hA hD (definable_near hT) (trans aleph1In_mem hx)
    (trans omega_mem hn) hU ht fun i hi ↦ ?_
  obtain ⟨k, hk, hik, b, -, ⟨-, hv, rfl, hl⟩, m, hm⟩ := hlim n i hi
  obtain ⟨S, hS, hst, hp⟩ := hl _ (zfNat_mem_omega m)
  exact ⟨k, hk, hik, hv, S, hS, hst, hp.wide fun _ _ h y hy ↦ hm y (h y hy)⟩

private theorem exists_pureLim (h : IsDenseSystemIn V T) (hc : IsCompactIn V T)
    (hT : T ∈ V) (hA : A ∈ V) (hAs : A ⊆ finSets V) (hA1 : ∀ F ∈ A, {x | x ∈ F}.encard ≤ 1)
    (hD : IsFamily (laverPoset V) A D) (hl : ∀ q ∈ laverP V, LateFam T (laverPoset V) A D q)
    (hU : IsLaverTree V U) (hs : IsLaverStem U s) (hcc : c ∈ codes V) :
    ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ PureLim V T A D U s x := by
  let Good (t : ZFSet.{u}) := ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ PureLim V T A D U t x
  have hW := aleph1In_mem (M := V)
  have hcV := trans codes_mem hcc
  have hpl := definable_pureLim hT hA hD.mem hU
  have hcov := definable_cov hT
  refine laver_good_stem hU hs (Good := Good) (by unfold Good; zfdef [hcov, hpl])
    (fun _ ht ↦ exists_pureLim_of_succ h hc hT hA hD hU ht hcc) fun R hR ↦ ?_
  obtain ⟨S, hS, hSR, F, hF, hcF, hSF⟩ := hl R hR.mem_left R hR.mem_left (.refl hR.mem_left) c hcc
  obtain ⟨x, hx, hcx, hFx⟩ := h.exists_point (hAs hF) (hA1 F hF) hcc hcF
  exact ⟨S, hSR, fun t ht ↦ ⟨x, hx, hcx, fun n hn ↦
    ⟨S, hS, ⟨hSR.trans hR, ht⟩, .of_mem hD hF hSF fun y hy ↦ hFx y hy ▸ h.2.1 x hx n hn⟩⟩⟩

/-- **Preservation.** Laver forcing keeps systems which are hit by single points. -/
theorem isHitIn_laver {M : CTM.{u}} (hT : T ∈ M.carrier) (h : IsDenseSystemIn M.carrier T)
    (hf : IsHitIn 1 M.carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric (laverPoset M.carrier) G) :
    IsHitIn 1 (M.extend _ hG).carrier T := by
  refine isHitIn_extend_of_late hG (proper_preserves_aleph1 M _ laverPoset_isProper hG) hT
    fun _ hA hAs hA1 _ hD hl _ hp ↦ settle_laver h hT hA hD (definable_near hT)
      (fun hF h hw y hy ↦ hw y ((mem_finSets.mp (hAs hF)).1 hy) (h y hy)) ?_ hp
  intro U hU s hs
  have hsV := trans hU.1 hs.1
  have hd := definable_laverHit hA hD.mem (definable_near hT) hU
  refine hf.late_of_responses h (hd.app (.const hsV) (.var 0) (.var 1)) ?_ fun _ hc ↦
    exists_pureLim h (h.isCompactIn_of_hit le_rfl hf) hT hA hAs hA1 hD hl hU hs hc
  rintro _ _ _ _ ⟨S, hS, hst, hp⟩ hw
  exact ⟨S, hS, hst, hp.wide fun _ _ h y hy ↦ hw y (h y hy)⟩

end TopologyByExample.Forcing.SubOstaszewski
