/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Preserve.Test
public import TopologyByExample.Forcing.Capture.Mixed.Masters.NoNew

/-!
# Ordinary and product masters when the right factor stays ccc

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages CaptureMarks

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

variable {P Q : ForcingPoset M.carrier}

/-- The vertical generic cuts a dense product set down to a dense
set of patterns. -/
theorem pattern_dense (hg : IsGeneric P G) (hd : D ∈ M.carrier)
    (hv : (prodPoset P Q).IsDense D) (ht : t ∈ Q.P) :
    ∃ v ∈ Q.P, Q.Le v t ∧ ∃ p ∈ G, ZFSet.pair p v ∈ D := by
  have hq := Q.P_mem
  have htv := trans hq ht
  have h : Definable1 M.carrier fun p ↦ ∃ v ∈ Q.P, Q.Le v t ∧ ZFSet.pair p v ∈ D := by
    zfdef [definable_le Q]
  obtain ⟨p, hp, ⟨v, hv', hvt, hpv⟩, -⟩ := hg.meets_definable_denseBelow hg.one_mem h
    fun q hq _ ↦ by
      obtain ⟨r, hr, hrq⟩ := hv _ (ZFSet.pair_mem_prod.mpr ⟨hq, ht⟩)
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hrq.mem_left
      exact ⟨_, hx, (prodPoset_le_iff.mp hrq).1, _, hy, (prodPoset_le_iff.mp hrq).2, hr⟩
  exact ⟨_, hv', hvt, _, hp, hpv⟩

/-- An ordinary master is a product master when the pattern order
stays ccc. -/
theorem Knows.joint (hk : Knows P θ K) (h₁ : PreservesOne P) (hc : Keeps P Q)
    (hq : Q.P ∈ K) (hl : Q.le ∈ K) (hm : IsNGenericIn M.carrier P K p) : Master P Q K p := by
  refine ⟨hm, fun w hw ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hm.1, hw⟩, fun D hd _ hv z hz ↦ ?_⟩⟩
  obtain ⟨r, hr, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz.mem_left
  obtain ⟨G, hg, hrg⟩ := exists_generic M P hr
  have hpg := hg.upward hrg hm.1 (prodPoset_le_iff.mp hz).1
  have hu := NoNewReals.model_extend hg (h₁ _ hg) hk.toModel hk.points hk.order hk.pow hm hpg
  let Z := later Q (W := (M.extend P hg).carrier) (subset_genericExtension P hg.one_mem)
  let E := ZFSet.sep (fun v ↦ ∃ x ∈ genericSet P G, ZFSet.pair x v ∈ D) Q.P
  have he : E ∈ genericSubmodel P K G :=
    hu.sep (hk.sub hg hq) (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3))
      [genericSet P G, D] (by simp [hk.filter hg, hk.sub hg hd]) (fun _ _ ↦ Iff.rfl)
  have hde : Z.IsDense E := by
    intro a ha
    obtain ⟨b, hb, hba, x, hx, hxb⟩ := pattern_dense hg (hk.toModel.trans hd) hv ha
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hb, _, (mem_genericSet hg.subset).mpr hx, hxb⟩, hba⟩
  obtain ⟨v, hv', htv⟩ := (ccc_master (hc G hg) hu (hk.sub hg hq) (hk.sub hg hl) ht).2
    E he ZFSet.sep_subset hde t (.refl ht)
  obtain ⟨hve, hvk⟩ := ZFSet.mem_inter.mp hv'
  obtain ⟨hvt, he'⟩ := ZFSet.mem_sep.mp hve
  obtain ⟨x, hxk, hx, hxd⟩ := hu.witness (hk.filter hg)
    (PureDelta0.pair_mem 0 1 2) [v, D] (by simp [hvk, hk.sub hg hd])
    (P := fun x ↦ ZFSet.pair x v ∈ D) (fun _ _ ↦ Iff.rfl) he'
  have hxg := (mem_genericSet hg.subset).mp hx
  have hmk := hk.toModel.pair (hk.ground hg hm hpg hk.points hxk (hg.subset hxg))
    (hk.ground hg hm hpg hq hvk hvt)
  obtain ⟨y, hy, hyr, hyx⟩ := hg.directed hrg hxg
  obtain ⟨u, hu, hut, huv⟩ := htv
  exact ⟨_, ZFSet.mem_inter.mpr ⟨hxd, hmk⟩, _,
    ZFSet.pair_mem_prod.mpr ⟨hg.subset hy, hu⟩, prodPoset_le_iff.mpr ⟨hyr, hut⟩,
      prodPoset_le_iff.mpr ⟨hyx, huv⟩⟩

/-- Simultaneous marking preserves the chain condition of the guide order. -/
theorem marking_keeps (h : Sound P A) (hf : Quiet P) : Keeps (poset P h.mem) P := by
  apply JointMasters.keeps
  intro E he p hp
  let R := poset P h.mem
  obtain ⟨θ, K, hk, hs⟩ := exists_model_list (V := M.carrier) [R.P, R.le, P.P, P.le, E, p]
    (by simp [R.P_mem, R.le_mem, P.P_mem, P.le_mem, he, trans R.P_mem hp])
  obtain ⟨q, hl, hm, -⟩ :=
    h.master hf hk hp (hs p (by simp)) paths_empty (empty_mem _) (clear_empty hp)
  exact ⟨_, _, hk, hs R.P (by simp), hs R.le (by simp), hs P.P (by simp), hs P.le (by simp),
    hs E (by simp), _, hl, hm⟩

end TopologyByExample.Forcing.CaptureMixed
