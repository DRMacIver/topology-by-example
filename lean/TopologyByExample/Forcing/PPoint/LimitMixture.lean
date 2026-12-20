/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitBranch
public import TopologyByExample.Forcing.PPoint.LimitMasterMap
import TopologyByExample.Forcing.Iteration.Mix

/-!
# Mixing the branchwise masters and recording their labels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {A f g θ N F q' n v a : ZFSet.{u}}

theorem le_prefix_of_proj (hb : k ⊆ β) (hv : v ∈ (P S hβ).P)
    (ha : (P S hk).Le (restrict v k) a) : (P S hβ).Le v a :=
  (csIter_le_restrict_self S hk hβ hb hv).trans (lift_le hβ hb ha)

theorem splice_predense (hkl : k ⊆ l) (hd : IsPredenseBelow (P S hk) A q)
    (hv : v ∈ (P S hl).P) (hq : (P S hk).Le (restrict v k) q) :
    ∃ w, (P S hl).Le w v ∧ ∃ a ∈ A, (P S hk).Le (restrict w k) a := by
  obtain ⟨a, ha, b, hb, hbv, hba⟩ := hd _ hq
  obtain ⟨-, he, hw, -⟩ := csIterConcat_props S hk hl hkl hb hv hbv
  exact ⟨_, hw, a, ha, he.symm ▸ hba⟩

/-- Mix the countable range of master conditions, preserving
N-genericity and comparison with the new labels. -/
theorem mix_masters (hkl : k ⊆ l) (hlb : l ⊆ β)
    (hproper : CSIterAllProper M S) (hm : Model M.carrier θ N)
    (hp : TransitiveModel.powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hpn : (P S hβ).P ∈ N) (hln : (P S hβ).le ∈ N)
    (hkn : k ∈ N) (hln' : l ∈ N)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (hl : l ∈ insert κ κ)
    (hA : A ∈ M.carrier) (ha : (P S hk).IsAntichain A) (hd : IsPredenseBelow (P S hk) A q)
    (hlow : ∀ a ∈ A, (P S hk).Le a q)
    (hf : f ∈ M.carrier) (hF : ZFSet.IsFunc A (P S hβ).P f)
    (hn : ∀ a ∈ A, apply f a ∈ N) (hres : ∀ a ∈ A, (P S hβ).Le a (restrict (apply f a) k)) :
    ∃ q', IsNGenericIn M.carrier (P S hl) N q' ∧ restrict q' k = q ∧
      ∀ v, (P S hl).Le v q' → ∀ a ∈ A, (P S hl).Le v a →
        (P S hl).Le v (restrict (apply f a) l) := by
  obtain ⟨g, hg, hG, hc, hmaster⟩ := master_map hproper hm hp hpn hln hkl hlb
    hkn hln' hq hl hA hf hF hn
  obtain ⟨q', hq', he, hbranch⟩ := csIter_mix S hk hl hkl hq.1 hA ha hd hlow
    hg hG hc (fun _ h ↦ (hmaster _ h).1)
  refine ⟨q', ⟨hq', ?_⟩, he, ?_⟩
  · intro D hdn hds hdd v hv
    have hvq := csIter_le_restrict S hk hl hv
    rw [he] at hvq
    obtain ⟨w, hwv, a, ha, hwa⟩ := splice_predense hkl hd hv.mem_left hvq
    have hwe := hbranch w (hwv.trans hv) a ha hwa
    obtain ⟨d, hd, u, hu, huw, hud⟩ := (hmaster a ha).2.1.2 D hdn hds hdd w hwe
    exact ⟨d, hd, u, hu, huw.trans hwv, hud⟩
  intro v hv a ha' hva
  have hvk := proj_le hk hva (ha.1 ha')
  have has := (csIter_le_iff_of_mem S hk hβ (fun _ h ↦ hlb (hkl h)) (ha.1 ha')
    (res_mem hk (show apply f a ∈ (P S hβ).P from apply_mem_codomain hF ha'))).mp (hres a ha')
  apply (hmaster a ha').2.2 v hv.mem_left (hbranch v hv a ha' hvk)
  rw [restrict_restrict_of_subset hkl]
  exact hva.trans (lift_le hl hkl has)

/-- Record the new label on all later prefixes below the corresponding
member of the antichain. -/
theorem record_labels (hkl : k ⊆ l) (hlb : l ⊆ β)
    (hq : q ∈ (P S hk).P) (hq' : q' ∈ (P S hl).P) (he : restrict q' k = q)
    (hA : A ∈ M.carrier) (ha : (P S hk).IsAntichain A) (hd : IsPredenseBelow (P S hk) A q)
    (hf : f ∈ M.carrier) (hF : ZFSet.IsFunc A (P S hβ).P f)
    (hnext : ∀ a ∈ A, Next (P S hβ) D B N p k l n q F a (apply f a))
    (hbranch : ∀ v, (P S hl).Le v q' → ∀ a ∈ A, (P S hl).Le v a →
        (P S hl).Le v (restrict (apply f a) l)) :
    ∃ F' ∈ TransitiveModel.powersetIn M.carrier (ZFSet.prod (P S hβ).P (P S hβ).P),
      Valid (P S hβ) D B N p l n q' F' ∧ Progress (P S hβ) k l q F q' F' := by
  let L := P S hl
  let Q := P S hβ
  have hkb : k ⊆ β := fun _ h ↦ hlb (hkl h)
  let R (v s) := L.Le v q' ∧ ∃ a ∈ A, L.Le v a ∧ ZFSet.pair a s ∈ f
  let F' := ZFSet.pairSep R L.P Q.P
  have ht := M.model.trans
  have hn := TransitiveModel.nonempty (M := M.carrier)
  have hr : Definable2 M.carrier R :=
    (((L.delta0_le 1 0).spec (ht L.P_mem hq')).and
      (Delta0Pred.bex_const ht hA ((L.delta0_le 1 0).and
        (Delta0Pred.pair_mem_const ht hn hf 0 2)))).toDefinable
  have hm : F' ∈ M.carrier := TransitiveModel.pairSep_mem hr L.P_mem Q.P_mem
  have hs : F' ⊆ ZFSet.prod Q.P Q.P := by
    intro z hz
    obtain ⟨v, -, s, hs, rfl, hv, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨(lift_le hβ hlb hv).mem_left, hs⟩
  have hpair {v a} (hv : L.Le v q') (ha : a ∈ A) (hva : L.Le v a) :
      ZFSet.pair v (apply f a) ∈ F' :=
    ZFSet.mem_pairSep.mpr ⟨v, hv.mem_left, _, apply_mem_codomain hF ha, rfl, hv, a, ha, hva,
      pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ ha)⟩
  have hunpack {v s} (h : ZFSet.pair v s ∈ F') :
      L.Le v q' ∧ ∃ a ∈ A, L.Le v a ∧ apply f a = s := by
    obtain ⟨u, -, r, -, he, hv, a, ha, hua, har⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hv, a, ha, hua, apply_eq_of_mem (isFunction_of_isFunc hF) har⟩
  refine ⟨F', (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem Q.P_mem Q.P_mem)).mpr
    ⟨hm, hs⟩, ⟨?_, ?_, ?_⟩, ?_⟩
  · apply (dense_iff hl hlb hq').mpr
    intro v hv
    have hvq := csIter_le_restrict S hk hl hv
    rw [he] at hvq
    obtain ⟨w, hw, a, ha, hwa⟩ := splice_predense hkl hd hv.mem_left hvq
    exact ⟨w, hw, _, apply_mem_codomain hF ha, hpair (hw.trans hv) ha
      (le_prefix_of_proj hkl hw.mem_left hwa)⟩
  · intro t _ s _ hts v _ r _ hvr htv
    obtain ⟨-, a, ha', hta, rfl⟩ := hunpack hts
    obtain ⟨-, b, hb, hvb, rfl⟩ := hunpack hvr
    obtain ⟨w, -, hwt, hwv⟩ := htv
    have hwa := proj_le hk (hwt.trans (lift_le hβ hlb hta)) (ha.1 ha')
    have hwb := proj_le hk (hwv.trans (lift_le hβ hlb hvb)) (ha.1 hb)
    by_cases h : a = b
    · rw [h]
    exact (ha.2 a ha' b hb h ⟨_, hwa.mem_left, hwa, hwb⟩).elim
  · intro v _ s _ hvs
    obtain ⟨hv, a, ha', hva, rfl⟩ := hunpack hvs
    obtain ⟨-, -, hn, hp, hc, hh, -⟩ := hnext a ha'
    exact ⟨lift_le hβ hlb (hbranch v hv a ha' hva), hn, hp, hc, hh⟩
  apply (dense_iff hk hkb hq).mpr
  intro x hx
  obtain ⟨a, ha', t, -, htx, hta⟩ := hd x hx
  obtain ⟨-, -, -, hsp, -, -, b, hb, r, hr, hab, hbe, hbr, hsr⟩ := hnext a ha'
  refine ⟨t, htx, b, hb, r, hr, _, hsp.mem_left, (lift_le hβ hkb hta).trans hab,
    hbe, hbr, hsr, ?_⟩
  intro v hv he hvq hvt
  have hv' := (prefix_iff (S := S) (hβ := hβ) hl hlb).mpr ⟨hv, he⟩
  exact hpair ((csIter_le_iff_of_mem S hl hβ hlb hv' hq').mp hvq) ha'
    (((csIter_le_iff_of_mem S hl hβ hlb hv' (lift_le hl hkl hta).mem_left).mp hvt).trans
      (lift_le hl hkl hta))

end TopologyByExample.Forcing.PPointLimit
