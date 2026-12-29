/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Tight
public import TopologyByExample.Forcing.Submodels.CountableModel
public import TopologyByExample.Forcing.Cardinals.CountableSubsets

/-!
# Reflecting a family of finite sets to an initial segment

For each earlier ordinal the rectangle cover gives a countable
subfamily escaping the finite unions below that ordinal. Take a small
elementary submodel closed under these choices and under witnesses for
when a member of the family is first available. At the supremum of its
ordinals below the stage in question, the members in the submodel
still escape. If the supremum is the whole stage we are already done.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B d H : ZFSet.{u}}

private theorem parameter (ha : A ∈ V) (hb : B ∈ V) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Definable2 V R) (h : ∀ a ∈ A, ∃ b ∈ B, R a b) :
    ∃ t ∈ V, ∀ θ K, Model V θ K → t ∈ K → B ∈ K →
      ∀ a ∈ A, a ∈ K → ∃ b ∈ B, b ∈ K ∧ R a b := by
  let T := ZFSet.sep (fun p ↦ ∃ a ∈ A, ∃ b ∈ B, p = ZFSet.pair a b ∧ R a b) (ZFSet.prod A B)
  have ht : T ∈ V := sep_mem_of_definable (by zfdef [hr]) (prod_mem ha hb)
  refine ⟨T, ht, fun θ K hK htK hbK a haA haK ↦ ?_⟩
  obtain ⟨b, hb, hab⟩ := h a haA
  have hp : ZFSet.pair a b ∈ T := ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨haA, hb⟩, a, haA, b, hb, rfl, hab⟩
  obtain ⟨c, hc, hm⟩ := hK.pick (hK.section_mem hbK htK haK) ⟨b, ZFSet.mem_sep.mpr ⟨hb, hp⟩⟩
  obtain ⟨hcb, hcp⟩ := ZFSet.mem_sep.mp hm
  obtain ⟨_, a', _, b', _, he, hab⟩ := ZFSet.mem_sep.mp hcp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨c, hcb, hc, hab⟩

private theorem initial {θ K : ZFSet.{u}} (hm : Model V θ K) (hd : d ∈ K)
    (hl : IsLimitOrdinal d) :
    ∃ b, IsLimitOrdinal b ∧ b ⊆ d ∧ (∀ x ∈ d, x ∈ K → x ∈ b) ∧
      ∀ x ∈ b, ∃ y ∈ d, y ∈ K ∧ x ∈ y := by
  let b := ZFSet.sUnion (d ∩ K)
  have ho : b.IsOrdinal := isOrdinal_sUnion fun _ h ↦ hl.1.mem (ZFSet.mem_inter.mp h).1
  have hs : b ⊆ d := by
    intro x hx
    obtain ⟨y, hy, hxy⟩ := ZFSet.mem_sUnion.mp hx
    exact hl.1.isTransitive _ (ZFSet.mem_inter.mp hy).1 hxy
  have up (x) (hx : x ∈ d) (hxK : x ∈ K) : x ∈ b := by
    obtain ⟨y, hyK, hy, hxy⟩ := hm.witness hd (P := fun y ↦ x ∈ y)
      (PureDelta0.mem 1 0) [x] (by simp [hxK]) (fun _ _ ↦ Iff.rfl)
      ⟨_, hl.2.2 x hx, ZFSet.mem_insert _ _⟩
    exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_inter.mpr ⟨hy, hyK⟩, hxy⟩
  have above (x) (hx : x ∈ b) : ∃ y ∈ d, y ∈ K ∧ x ∈ y := by
    obtain ⟨y, hy, hxy⟩ := ZFSet.mem_sUnion.mp hx
    exact ⟨_, (ZFSet.mem_inter.mp hy).1, (ZFSet.mem_inter.mp hy).2, hxy⟩
  refine ⟨b, ⟨ho, ?_, ?_⟩, hs, up, above⟩
  · obtain ⟨x, hxK, hx⟩ := hm.pick hd ((ZFSet.eq_empty_or_nonempty d).resolve_left hl.2.1)
    exact fun he ↦ ZFSet.notMem_empty x (he ▸ up _ hx hxK)
  intro x hx
  obtain ⟨y, hy, hyK, hxy⟩ := above x hx
  refine (ZFSet.isOrdinal_succ (ho.mem hx)).mem_of_subset_of_mem ho ?_ (up _ hy hyK)
  intro a ha
  rcases ZFSet.mem_insert_iff.mp ha with rfl | ha
  · exact hxy
  exact (hl.1.mem hy).isTransitive _ hxy ha

private theorem reductions (hd : d ∈ V) (hH : H ∈ V) (hl : IsLimitOrdinal d)
    (hlow : Lower d H) (hs : ∀ x ∈ d, ∃ c ∈ V, Special x H c)
    (hA : A ∈ V) (ha : Petals d A) (he : Escapes d H A) :
    ∃ t ∈ V, ∀ θ K, Model V θ K → t ∈ K → cntSubsetsIn V A ∈ K →
      ∀ x ∈ d, x ∈ K → Escapes x H (A ∩ K) := by
  let R (x B : ZFSet.{u}) := ∀ F ∈ finSubsetsIn V d, F ⊆ x → ∃ a ∈ B, ∀ t ∈ a, ¬ Hit H F t
  have hfin := finSubsetsIn_mem hd
  have hr : Definable2 V R := by unfold R Hit; zfdef
  have h (x) (hx : x ∈ d) : ∃ B ∈ cntSubsetsIn V A, R x B := by
    obtain ⟨c, hc, hsp⟩ := hs x hx
    obtain ⟨B, hb, hba, hbc, hbe⟩ := hsp.reduce (trans hd hx) hc (hl.1.mem hx)
      (hl.1.isTransitive _ hx) hlow hA ha he
    exact ⟨B, (mem_cntSubsetsIn hA).mpr ⟨hb, hba, hbc⟩, fun F hf hfx ↦
      hbe F hfx (finite_of_mem_finSubsetsIn hd hf)⟩
  obtain ⟨t, ht, ht'⟩ := parameter hd (cntSubsetsIn_mem hA) hr h
  refine ⟨t, ht, fun θ K hm htK hcK x hx hxK F hf hff ↦ ?_⟩
  obtain ⟨B, hb, hbK, hrb⟩ := ht' θ K hm htK hcK x hx hxK
  obtain ⟨-, hba, hbc⟩ := (mem_cntSubsetsIn hA).mp hb
  obtain ⟨a, ham, hmiss⟩ := hrb F (mem_finSubsetsIn_of_finite hd hff
    (hf.trans (hl.1.isTransitive _ hx))) hf
  exact ⟨a, ZFSet.mem_inter.mpr ⟨hba ham, hm.countable_subset hbK hbc ham⟩, hmiss⟩

/-- A countable family escaping on a limit prefix where all its members are available. -/
theorem reflect (hd : d ∈ V) (hH : H ∈ V) (hl : IsLimitOrdinal d)
    (hlow : Lower d H) (hs : ∀ x ∈ d, ∃ c ∈ V, Special x H c)
    (hA : A ∈ V) (ha : Petals d A) (he : Escapes d H A)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 V R)
    (h : ∀ a ∈ A, ∃ x ∈ d, R a x) :
    ∃ b, IsLimitOrdinal b ∧ b ⊆ d ∧ ∃ B ∈ V, B ⊆ A ∧ IsCountableIn V B ∧ Escapes b H B ∧
      ∀ a ∈ B, ∃ x ∈ b, R a x := by
  obtain ⟨r, hrm, hp⟩ := parameter hA hd hr h
  obtain ⟨t, ht, hq⟩ := reductions hd hH hl hlow hs hA ha he
  obtain ⟨z, hz, hw⟩ := exists_parameter (V := V) (xs := [d, cntSubsetsIn V A, r, t])
    (by simp [hd, cntSubsetsIn_mem hA, hrm, ht])
  obtain ⟨θ, K, hm, hzK⟩ := exists_model (singleton_mem hz) (isCountableIn_singleton hz)
  have hk := hw θ K hm (hzK (ZFSet.mem_singleton.mpr rfl))
  have hdK := hk d (by simp)
  obtain ⟨b, hb, hbd, hup, habove⟩ := initial hm hdK hl
  have hc := isCountableIn_of_subset (inter_mem hA hm.elem.1) hm.elem.1
    (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hm.elem.2.1
  refine ⟨b, hb, hbd, A ∩ K, inter_mem hA hm.elem.1, fun _ h ↦ (ZFSet.mem_inter.mp h).1,
    hc, ?_, ?_⟩
  · intro F hf hfin
    have hfm := mem_of_mem_finSubsetsIn hd (mem_finSubsetsIn_of_finite hd hfin (hf.trans hbd))
    obtain ⟨x, hx, hfx⟩ := exists_bound_finite_subset_limit hb.1 hb.2.1 hb.2.2 hf
      (isFiniteIn_of_finite hfm hfin)
    obtain ⟨y, hy, hyK, hxy⟩ := habove _ hx
    exact hq θ K hm (hk t (by simp)) (hk _ (by simp)) y hy hyK F
      (hfx.trans ((hl.1.mem hy).isTransitive _ hxy)) hfin
  intro a ham
  obtain ⟨haA, haK⟩ := ZFSet.mem_inter.mp ham
  obtain ⟨x, hx, hxK, hrx⟩ := hp θ K hm (hk _ (by simp)) hdK a haA haK
  exact ⟨x, hup _ hx hxK, hrx⟩

end TopologyByExample.Forcing.DowCompacta
