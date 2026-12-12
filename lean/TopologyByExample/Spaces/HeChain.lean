/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeTopology
public import Mathlib.Topology.Instances.Rat

/-!
# Chains at increasing heights

We use construction (III) of Zhengmao He's *A locally compact dcpo is not
Scott sober*. The chain points can have the same heights as their associated
parameter points, since the trace bound accommodates both markers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology

namespace TopologyByExample.HeDcpo

open He

private theorem chain_plan (z : HeDcpo) {t : ℕ → ℚ} (ht : StrictMono t)
    (hl : ∀ n, t n < z.ht) (hu : Tendsto t atTop (𝓝 z.ht)) (v : ∀ n, Param (t n))
    (hv : ∀ n, (v n).E ⊆ Ici z) :
    ∃ a, Plan a t (fun n ↦ Ici z ∪ (fun j ↦ (v j).x) '' Ici n) := by
  let y := fun n ↦ (v n).x
  obtain ⟨a,ha⟩ := later fun n ↦ max z.rk (y n).rk
  have hy (j) : (y j).ht = t j := (v j).label.height
  have htail {w : HeDcpo} (hw : ∀ n, w ∈ Ici z ∪ y '' Ici n) : z ≤ w := by
    rcases hw 0 with h|⟨j,_,rfl⟩
    · exact h
    rcases hw (j+1) with h|⟨k,hk,he⟩
    · exact h
    have heq := ht.injective ((hy k).symm.trans ((congrArg HeDcpo.ht he).trans (hy j)))
    exact (Nat.not_succ_le_self _ (heq ▸ hk)).elim
  refine ⟨a,⟨fun n ↦ (∅,n),fun _ _ h ↦ (Prod.mk.inj h).2,fun _ _ h ↦ h.elim⟩,
    ht.monotone, fun i j hij ↦ union_subset_union_right _ (image_mono (Ici_subset_Ici.mpr hij)),
    ?_, ?_, ?_, ?_, ?_⟩
  · rintro i w w' h (hw|⟨j,hj,rfl⟩)
    · exact Or.inl (le_trans hw h)
    rcases ((v j).label.cone _).mp h with rfl|he
    · exact Or.inr ⟨j,hj,rfl⟩
    exact Or.inl (hv j he)
  · rintro i w (hw|⟨j,_,rfl⟩)
    · exact (rk_anti hw).trans_lt (lt_of_le_of_lt (le_max_left _ _) (ha 0))
    · exact lt_of_le_of_lt (le_max_right _ _) (ha j)
  · rintro i w (hw|⟨j,hj,rfl⟩)
    · exact (hl i).le.trans (ht_mono hw)
    · exact (ht.monotone hj).trans_eq (hy j).symm
  · intro n c
    by_cases hc : ∃ j, t j = c.1
    · obtain ⟨j,hj⟩ := hc
      have hsize := (Finset.card_union_le (Γ a c.2.1 c.2.2) (Γ (y j).rk c.2.1 c.2.2)).trans
        (Nat.add_le_add (marker_le a c) (marker_le (y j).rk c))
      refine ⟨_, hsize.trans (le_trans ?_ (width_mono (p_lt (t n)).le _)),
        fun _ _ _ ↦ Finset.subset_union_left, ?_⟩
      · have := margin (t n) c
        omega
      rintro w (hw|⟨k,_,rfl⟩) he
      · exact ((hl j).not_ge (by rw [hj,← he]; exact ht_mono hw)).elim
      · obtain rfl := ht.injective ((hy k).symm.trans (he.trans hj.symm))
        exact Finset.subset_union_right
    · obtain ⟨S,hs,hb⟩ := z.cone c
      refine ⟨S, hs.trans (width_mono ((gap (hl n)).trans (p_lt _)).le _),
        fun j _ he ↦ (hc ⟨j,he⟩).elim, ?_⟩
      rintro w (hw|⟨k,_,rfl⟩) he
      · exact hb w hw he
      · exact (hc ⟨k,(hy k).symm.trans he⟩).elim
  · intro D hn _
    by_cases hb : BddAbove D
    · let m := sSup D
      have hm : IsGreatest D m := ⟨Nat.sSup_mem hn hb, fun _ h ↦ le_csSup hb h⟩
      exact Or.inl ⟨m,hm.isLUB,fun _ h ↦ h _ hm.1,fun _ h ↦ ⟨_,hm.1,h⟩⟩
    refine Or.inr ⟨z,fun j hj ↦ hb ⟨j,fun _ h ↦ hj _ h⟩,
      fun _ _ ↦ Or.inl (le_refl z),fun w hw ↦ htail ?_, ?_⟩
    · intro n
      obtain ⟨j,hj,hnj⟩ := not_bddAbove_iff.mp hb n
      exact (union_subset_union_right _ (image_mono (Ici_subset_Ici.mpr hnj.le))) (hw j hj)
    · intro r hr
      obtain ⟨n,hn⟩ := eventually_atTop.mp ((tendsto_order.mp hu).1 r hr)
      obtain ⟨j,hj,hnj⟩ := not_bddAbove_iff.mp hb n
      exact ⟨j,hj,hn _ hnj.le⟩

/-- An open neighbourhood of z contains a whole level of parameter points whose
strict upper sets lie above z. -/
theorem lower_level {U : Set HeDcpo} (ho : IsOpen U) {z} (hz : z ∈ U) :
    ∃ s < z.ht, ∀ v : Param s, v.E ⊆ Ici z → v.x ∈ U := by
  by_contra! hbad
  obtain ⟨t,ht,hl,hu⟩ := exists_seq_strictMono_tendsto z.ht
  choose v hv hout using fun n ↦ hbad (t n) (hl n)
  obtain ⟨a,b⟩ := chain_plan z ht hl hu v hv
  obtain ⟨x,hx⟩ := b.realize
  have hm : Monotone x := fun i j hij ↦ (hx.up _ _).mpr (Or.inl ⟨j,hij,rfl⟩)
  have hd : DirectedOn (· ≤ ·) (range x) := by
    rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩
    exact ⟨_,mem_range_self (max i j),hm (le_max_left _ _),hm (le_max_right _ _)⟩
  have hs : IsLUB (range x) z := by
    constructor
    · rintro _ ⟨i,rfl⟩
      exact (hx.up _ _).mpr (Or.inr (Or.inl (le_refl z)))
    · intro w hw
      have he : z.ht ≤ w.ht := by
        apply le_of_tendsto hu
        exact Eventually.of_forall fun i ↦ (hx.height i).symm.le.trans
          (ht_mono (hw (mem_range_self i)))
      rcases (hx.up _ _).mp (hw (mem_range_self 0)) with ⟨j,_,rfl⟩|hw'|⟨j,_,rfl⟩
      · exact ((hl j).not_ge (he.trans_eq (hx.height _))).elim
      · exact hw'
      · exact ((hl j).not_ge (he.trans_eq (v j).label.height)).elim
  obtain ⟨_,⟨i,rfl⟩,hi⟩ := ho.2 _ (range_nonempty _) hd _ hs hz
  exact hout i (ho.1 ((hx.up _ _).mpr
    (Or.inr (Or.inr ⟨i,le_refl i,rfl⟩))) hi)

end TopologyByExample.HeDcpo
