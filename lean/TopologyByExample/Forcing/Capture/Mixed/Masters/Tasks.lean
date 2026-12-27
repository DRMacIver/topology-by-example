/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Protection
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Schedule
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Thin
public import TopologyByExample.Forcing.Capture.Mixed.Masters.Product

/-!
# A countable schedule for a single model

For each pattern trace meet each dense set of the product at a
condition in the submodel with the pattern component in that trace.
A countable covering list of full traces suffices.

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

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- Product predensity can be imposed by a countable schedule in one model. -/
theorem product_schedule (h : Sound P A) (hf : Quiet P) (hk : Model M.carrier θ K)
    (hp : Parameters P A K) (hx : X ∈ M.carrier)
    (hb : ∀ B ∈ b3FinSubsetsIn M.carrier X, Paths M.carrier A K (Model.height M.carrier K) B) :
    ∃ D, Schedule M.carrier (conditions P A ∩ K) X D ∧
      ∀ ⦃p B Q⦄, Run M.carrier (conditions P A ∩ K) X D p B Q →
        ProductTrace (poset P h.mem) P K Q := by
  obtain ⟨U, hu, hc, hh, hg⟩ := traces h hf hk hp
  let R := prodPoset (poset P h.mem) P
  have hr := R.P_mem
  have hkv := hk.elem.1
  let S i q (_ : ZFSet.{u}) := ∃ D ∈ K, ∃ g ∈ U, i = ZFSet.pair D g ∧
    (D ⊆ R.P → R.IsDense D → ∃ v ∈ K, ZFSet.pair q v ∈ D ∧ ∃ u ∈ g, P.Le u v)
  have hd : Definable3 M.carrier S := by
    unfold S ForcingPoset.IsDense
    zfdef [definable_le R, definable_le P]
  have hn := inter_mem (conditions_mem P h.mem) hkv
  obtain ⟨D, hd', hs⟩ := schedule hn hx (prod_mem hkv hu)
      (isCountableIn_prod hkv hu hk.elem.2.1 hc) hd fun i hi p hp B hB hb' ↦ by
    obtain ⟨D, hdk, g, hgu, rfl⟩ := ZFSet.mem_prod.mp hi
    by_cases hD : D ⊆ R.P ∧ R.IsDense D
    · obtain ⟨hpc, hpk⟩ := ZFSet.mem_inter.mp hp
      obtain ⟨a, F, rfl⟩ := unpack hpc
      obtain ⟨b, H, hqk, hqp, hqB, v, hv, hvd, u, -, hug, huv⟩ :=
        free_extension h hk hdk hD.1 hD.2 ((pack_mem h.mem).mp hpc) hpk (hh g hgu)
          (hb B hB) (clear_pack.mp hb')
      exact ⟨_, ZFSet.mem_inter.mpr ⟨hqp.mem_left, hqk⟩, (poset_le.mp hqp).2.2,
        B, hB, fun _ h ↦ h, clear_pack.mpr hqB, _, hdk, _, hgu, rfl,
        fun _ _ ↦ ⟨_, hv, hvd, _, hug, huv⟩⟩
    exact ⟨_, hp, hb'.refl, _, hB, fun _ h ↦ h, hb', _, hdk, _, hgu,
      rfl, fun hs hd ↦ (hD ⟨hs, hd⟩).elim⟩
  refine ⟨_, hd', fun _ _ _ hQ D hdk hsub hd w hw ↦ ?_⟩
  obtain ⟨G, hG, hwg⟩ := exists_generic M P hw
  obtain ⟨g, hgu, hg'⟩ := hg G hG
  obtain ⟨q, hq, -, _, -, ⟨_, -, _, -, he, hh⟩, -⟩ :=
    hs hQ _ (ZFSet.pair_mem_prod.mpr ⟨hdk, hgu⟩) _ hQ.start
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨v, hv, hvd, u, hug, huv⟩ := hh hsub hd
  obtain ⟨r, hr, hrw, hru⟩ := hG.directed hwg (hg' _ hug)
  exact ⟨_, hq, _, hv, hvd, _, hG.subset hr, hrw, hru.trans huv⟩

end TopologyByExample.Forcing.CaptureMarks
