/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Masters.High
public import TopologyByExample.Forcing.Capture.Mixed.Masters.Reflection

/-!
# Reflecting earlier parts of a tower

Inside a member of a tower find a condition which is a master for
all the earlier models containing the starting condition. Only a cut
of the prescribed protections is needed for this reflection.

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

open NoNewReals (IsChain)

/-- The induction statement for a chain. -/
def ChainTask (P : ForcingPoset V) (ha : A ∈ V) (θ T : ZFSet.{u}) :=
  IsChain V θ T → (∀ K ∈ T, conditions P A ∈ K) →
  ∀ γ ∈ aleph1In V, (∀ K ∈ T, Model.height V K ⊆ γ) →
  ∀ p ∈ conditions P A, (∀ K ∈ T, p ∈ K) → Short p γ →
  ∀ B ∈ fins V, Level B γ → Clear p B →
    ∃ q, (poset P ha).Le q p ∧ Short q γ ∧ Clear q B ∧ ∀ K ∈ T, Master (poset P ha) P K q

/-- The step of finding a common master in a later member of the chain. -/
def Earlier (P : ForcingPoset V) (ha : A ∈ V) (T γ : ZFSet.{u}) :=
  ∀ K ∈ T, ∀ p ∈ conditions P A, p ∈ K → ∀ B ∈ fins V, Level B γ → Clear p B →
    ∃ q ∈ K, (poset P ha).Le q p ∧ Clear q B ∧
      ∀ L ∈ T, L ∈ K → p ∈ L → Master (poset P ha) P L q

/-- The induction hypothesis gives the step inside each model. -/
theorem earlier_of_induction {ha : A ∈ V} (ht : IsChain V θ T)
    (hc : ∀ K ∈ T, conditions P A ∈ K) (hγ : γ ∈ aleph1In V)
    (hh : ∀ K ∈ T, Model.height V K ⊆ γ)
    (ih : ∀ T', ZFSet.rank T' < ZFSet.rank T → ChainTask P ha θ T') :
    Earlier P ha T γ := by
  intro K hK p hp hpk B hb hl hf
  have hk := ht.model K hK
  have hk' := ht.coherent K hK
  let U := ZFSet.sep (fun L ↦ p ∈ L) (T ∩ K)
  have hu {L} : L ∈ U ↔ (L ∈ T ∧ L ∈ K) ∧ p ∈ L := by rw [ZFSet.mem_sep, ZFSet.mem_inter]
  have huk : U ∈ K := hk.sep hk' (PureDelta0.mem 1 0) [p] (by simpa using hpk)
    fun _ _ ↦ Iff.rfl
  have hr : ZFSet.rank U < ZFSet.rank T := lt_of_le_of_lt
    (ZFSet.rank_mono fun _ h ↦ (hu.mp h).1.2) (ZFSet.rank_lt_of_mem hK)
  have hU : IsChain V θ U := (ht.below hK).containing (trans (conditions_mem P ha) hp)
  let X := ZFSet.sep (fun q ↦ ∀ L ∈ U, Master (poset P ha) P L q) (conditions P A)
  have hx : X ∈ K := master_set_mem hk (hc _ hK) (parameters hk hp hpk) huk
  obtain ⟨α, hαk, hα, hαU, hpa⟩ := hk.witness (hk.aleph1 hpk)
    (P := fun α ↦ (∀ L ∈ U, ∀ x ∈ L, x ∈ aleph1In V → x ∈ α) ∧ Short p α)
    ((PureDelta0.ball 1 (.ball 0 ((PureDelta0.mem 0 4).imp (PureDelta0.mem 0 2)))).and
      (pure_short 3 0)) [U, aleph1In V, p] (by simp [huk, hk.aleph1 hpk, hpk])
    (fun _ _ ↦ Iff.rfl)
    ⟨_, hk.height_mem, fun L hL _ hx hx' ↦ mem_height
      (ht.subset (hu.mp hL).1.1 hK (hu.mp hL).1.2 hx) hx',
      short_of_model ha hk hp hpk hk.height_mem fun _ h ↦ h⟩
  obtain ⟨q, hqx, hqk, hqp, hfb⟩ :=
    reflect_clear ha hk hpk hx ZFSet.sep_subset hαk (hh _ hK (mem_height hαk hα)) hγ
      hb hl hf fun s hs hsl hsc ↦ by
        obtain ⟨q, hq, hqs, hqc, hq'⟩ := ih U hr hU
          (fun _ h ↦ hc _ (hu.mp h).1.1) _ hα
          (fun _ h _ hx ↦ hαU _ h _ (ZFSet.mem_inter.mp hx).1 (ZFSet.mem_inter.mp hx).2)
          _ hp (fun _ h ↦ (hu.mp h).2) hpa s hs hsl hsc
        exact ⟨_, ZFSet.mem_sep.mpr ⟨hq.mem_left, hq'⟩, (poset_le.mp hq).2.2, hqs, hqc⟩
  obtain ⟨hq, hq'⟩ := ZFSet.mem_sep.mp hqx
  exact ⟨q, hqk, poset_le.mpr ⟨hq, hp, hqp⟩, hfb, fun _ hL hLK hpL ↦
    hq' _ (hu.mpr ⟨⟨hL, hLK⟩, hpL⟩)⟩

end TopologyByExample.Forcing.CaptureMarks
