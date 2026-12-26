/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.Step
import TopologyByExample.Forcing.Iteration.Mix

/-!
# Extending master conditions which keep one set

The sets in a restricted class can be kept by a countable support iteration although other sets are
lost. We consider a fixed name for a set of natural numbers, and state the extension property of
master conditions for this name only. The submodels contain a given parameter. We mix master
conditions and carry out one step of the fusion for limit stages.

The argument follows the proof for all sets of natural numbers in `SouslinFree/Countable`, which
adapts the proof for the hitting sets of the Laver model written by Codex (OpenAI's AI model) under
the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RowHitting.At

open IndexedRows
open PPointLimit TransitiveModel

/-- The conditional extension property for a fixed name `τ` of a set of natural numbers and for
submodels which contain the parameter `c`. -/
@[expose] def ExtendsAt (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (E c τ : ZFSet.{u}) {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : Prop :=
  ∀ {θ N β q p : ZFSet.{u}},
    θ ∈ M.carrier → IsRegularCardinalIn M.carrier θ → aleph1In M.carrier ∈ θ →
    TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ →
    IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ) →
    csIterP M spec α ∈ N → csIterLe M spec α ∈ N → c ∈ N →
    (hβ : β ∈ insert κ κ) → β ⊆ α → β ∈ N → Rows ZFSet.omega spec hβ N E →
    q ∈ (csIterPoset M spec hβ).P → IsNGenericIn M.carrier (csIterPoset M spec hβ) N q →
    τ ∈ M.carrier → IsName (csIterPoset M spec hβ).P τ →
    HitAt ZFSet.omega M (csIterPoset M spec hβ) N E τ q →
    p ∈ N → p ∈ (csIterPoset M spec hα).P →
    ∃ r, PPointLimit.Master (csIterPoset M spec hα) N β q p r ∧
      HitAt ZFSet.omega M (csIterPoset M spec hα) N E τ r

section Mix

open PPointLimit TransitiveModel
open LaverHitting (Reads reads_later name_later)

variable {M : CTM.{u}} {κ k l β θ τ X N E A c f q : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}

private theorem guard_map (ih : ExtendsAt M S E c τ hl)
    (hm : Model M.carrier θ N)
    (hp : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hpn : (P S hβ).P ∈ N) (hln : (P S hβ).le ∈ N) (hcN : c ∈ N)
    (hkl : k ⊆ l) (hlb : l ⊆ β) (hkn : k ∈ N) (hln' : l ∈ N)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (ht : τ ∈ M.carrier)
    (hn : IsName (P S hk).P τ) (hE : Rows ZFSet.omega S hk N E)
    (hh : HitAt ZFSet.omega M (P S hk) N E τ q)
    (hx : X ∈ M.carrier) (hread : Reads (P S hl) X τ)
    (hA : A ∈ M.carrier) (hf : f ∈ M.carrier)
    (hF : ZFSet.IsFunc A (P S hβ).P f) (hlabel : ∀ a ∈ A, apply f a ∈ N) :
    ∃ g ∈ M.carrier, ZFSet.IsFunc A (P S hl).P g ∧ IsCountableIn M.carrier (ran g) ∧
      ∀ a ∈ A, Master (P S hl) N k q (restrict (apply f a) l) (apply g a) ∧
        Guard ZFSet.omega (P S hl) N E X (apply g a) := by
  obtain ⟨hP, hL, hPow⟩ :=
    csIter_reflect_stage S hm.mem hm.regular hβ hp hm.elem hpn hln hl hlb hln'
  have hd := def_master (P S hl) hm.elem.1 (hm.trans hkn)
    (M.model.trans (P S hk).P_mem hq.1) (hm.trans hln')
  have hd' : Definable2 M.carrier (fun s e ↦
      Master (P S hl) N k q (restrict s l) e ∧ Guard ZFSet.omega (P S hl) N E X e) :=
    hd.and ((definable_guard (P S hl) omega_mem hm.elem.1 (hm.trans hE.mem) hx).reindex (fun _ ↦ 1))
  have hs : ran f ⊆ N := by
    intro s h
    obtain ⟨a, ha⟩ := mem_ran.mp h
    rw [← apply_eq_of_mem (isFunction_of_isFunc hF) ha]
    exact hlabel _ (ZFSet.pair_mem_prod.mp (hF.1 ha)).1
  have hc := isCountableIn_of_subset (ran_mem hf) hm.elem.1 hs hm.elem.2.1
  obtain ⟨w, hw, hW, hmaster⟩ := exists_selector_of_definable (ran_mem hf) (P S hl).P_mem hd'
    fun s hsr ↦ by
      obtain ⟨a, ha⟩ := mem_ran.mp hsr
      obtain ⟨e, he, hit⟩ := ih hm.mem hm.regular hm.large hPow hm.elem hP hL hcN hk hkl hkn
        hE hq.1 hq ht hn hh (hm.restrict_mem (hs hsr) hln')
        (res_mem hl (show s ∈ (P S hβ).P from (ZFSet.pair_mem_prod.mp (hF.1 ha)).2))
      exact ⟨e, he.2.1.1, he, hit.guard hm hP rfl omega_mem (hm.trans hE.mem) hread⟩
  have hfn := isFunction_of_isFunc hF
  have hfr : ZFSet.IsFunc A (ran f) f := (dom_eq_of_isFunc hF) ▸ hfn.isFunc_dom_ran
  let g := compFunc A (ran f) (P S hl).P f w
  have hg : g ∈ M.carrier := compFunc_mem hA (ran_mem hf) (P S hl).P_mem hf hw
  have hG : ZFSet.IsFunc A (P S hl).P g := isFunc_compFunc hfr hW
  have hwr := countable_ran_of_isFunction hw (isFunction_of_isFunc hW)
    ((dom_eq_of_isFunc hW).symm ▸ hc)
  have hgr : ran g ⊆ ran w := by
    intro e he
    obtain ⟨a, ha⟩ := mem_ran.mp he
    obtain ⟨-, -, s, -, -, hw⟩ := pair_mem_compFunc.mp ha
    exact mem_ran.mpr ⟨s, hw⟩
  refine ⟨g, hg, hG, isCountableIn_of_subset (ran_mem hg) (ran_mem hw) hgr hwr,
    fun a ha ↦ ?_⟩
  have hav := apply_mem_codomain hfr ha
  have he : apply g a = apply w (apply f a) :=
    apply_eq_of_mem (isFunction_of_isFunc hG) (pair_mem_compFunc.mpr
      ⟨ha, apply_mem_codomain hW hav, _, hav,
        pair_apply_mem hfn ((dom_eq_of_isFunc hF).symm ▸ ha),
        pair_apply_mem (isFunction_of_isFunc hW) ((dom_eq_of_isFunc hW).symm ▸ hav)⟩)
  rw [he]
  exact hmaster _ hav

/-- Advance from k to l using an antichain of prefixes carrying labels in N. -/
theorem mix_guard (ih : ExtendsAt M S E c τ hl)
    (hm : Model M.carrier θ N)
    (hp : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hpn : (P S hβ).P ∈ N) (hln : (P S hβ).le ∈ N) (hcN : c ∈ N)
    (hkl : k ⊆ l) (hlb : l ⊆ β) (hkn : k ∈ N) (hln' : l ∈ N)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (ht : τ ∈ M.carrier)
    (hn : IsName (P S hk).P τ) (hE : Rows ZFSet.omega S hk N E)
    (hh : HitAt ZFSet.omega M (P S hk) N E τ q)
    (hx : X ∈ M.carrier) (hread : Reads (P S hl) X τ)
    (hA : A ∈ M.carrier) (ha : (P S hk).IsAntichain A) (hd : IsPredenseBelow (P S hk) A q)
    (hlow : ∀ a ∈ A, (P S hk).Le a q)
    (hf : f ∈ M.carrier) (hF : ZFSet.IsFunc A (P S hβ).P f)
    (hlabel : ∀ a ∈ A, apply f a ∈ N) (hres : ∀ a ∈ A, (P S hβ).Le a (restrict (apply f a) k)) :
    ∃ q', IsNGenericIn M.carrier (P S hl) N q' ∧ Guard ZFSet.omega (P S hl) N E X q' ∧
      restrict q' k = q ∧
      ∀ v, (P S hl).Le v q' → ∀ a ∈ A, (P S hl).Le v a →
        (P S hl).Le v (restrict (apply f a) l) := by
  obtain ⟨g, hg, hG, hc, hmaster⟩ := guard_map ih hm hp hpn hln hcN hkl hlb hkn hln'
    hq ht hn hE hh hx hread hA hf hF hlabel
  obtain ⟨q', hq', he, hbranch⟩ := csIter_mix S hk hl hkl hq.1 hA ha hd hlow
    hg hG hc (fun _ h ↦ (hmaster _ h).1.1)
  have hcase (v) (hv : (P S hl).Le v q') :
      ∃ w, (P S hl).Le w v ∧ ∃ a ∈ A, (P S hl).Le w (apply g a) := by
    have hvq := csIter_le_restrict S hk hl hv
    rw [he] at hvq
    obtain ⟨w, hwv, a, ha', hwa⟩ := splice_predense hkl hd hv.mem_left hvq
    exact ⟨w, hwv, a, ha', hbranch w (hwv.trans hv) a ha' hwa⟩
  refine ⟨q', ⟨hq', ?_⟩, ?_, he, ?_⟩
  · intro D hdn hds hdd v hv
    obtain ⟨w, hwv, a, ha', hwe⟩ := hcase v hv
    obtain ⟨d, hd', u, hu, huw, hud⟩ := (hmaster a ha').1.2.1.2 D hdn hds hdd w hwe
    exact ⟨d, hd', u, hu, huw.trans hwv, hud⟩
  · intro D hdn hu v _ hv
    obtain ⟨w, hwv, a, ha', hwe⟩ := hcase v hv
    obtain ⟨u, hu', huw, hj⟩ := (hmaster a ha').2 D hdn hu w hwv.mem_left hwe
    exact ⟨u, hu', huw.trans hwv, hj⟩
  intro v hv a ha' hva
  have hvk := proj_le hk hva (ha.1 ha')
  have has := (csIter_le_iff_of_mem S hk hβ (fun _ h ↦ hlb (hkl h)) (ha.1 ha')
    (res_mem hk (show apply f a ∈ (P S hβ).P from apply_mem_codomain hF ha'))).mp (hres a ha')
  apply (hmaster a ha').1.2.2 v hv.mem_left (hbranch v hv a ha' hvk)
  rw [restrict_restrict_of_subset hkl]
  exact hva.trans (lift_le hl hkl has)

end Mix

section Fusion

open PPointLimit.Setup
open LaverHitting (Reads)

variable {N E X w e q q' F F' : ZFSet.{u}}
  {M : CTM.{u}} {κ β θ τ c : ZFSet.{u}} {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ}

/-- All parameters of one fusion, including the enumeration of requirements. -/
structure Plan (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ)
    (θ N w e c τ E X : ZFSet.{u}) : Prop where
  model : Model M.carrier θ N
  power : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ
  carrier : (P S hβ).P ∈ N
  order : (P S hβ).le ∈ N
  param : c ∈ N
  mem : w ∈ M.carrier
  func : ZFSet.IsFunc ZFSet.omega (N ∩ β) w
  inc : ∀ i : ℕ, stage w i ∈ stage w (i+1)
  cof : ∀ γ ∈ N, γ ∈ β → ∃ i : ℕ, γ ∈ stage w i
  enum_mem : e ∈ M.carrier
  enum : IsSurjection ZFSet.omega N e
  name_mem : τ ∈ M.carrier
  table_mem : X ∈ M.carrier
  names : ∀ k (hk : k ∈ insert κ κ), stage w 0 ⊆ k → IsName (P S hk).P τ
  rows : ∀ k (hk : k ∈ insert κ κ), stage w 0 ⊆ k → Rows ZFSet.omega S hk N E
  reads : ∀ k (hk : k ∈ insert κ κ), stage w 0 ⊆ k → Reads (P S hk) X τ
  earlier : ∀ l (hl : l ∈ insert κ κ), l ∈ β → ExtendsAt M S E c τ hl

namespace Plan

variable (H : Plan S hβ θ N w e c τ E X)

include H

theorem info (i : ℕ) : stage w i ∈ N ∧ stage w i ∈ β :=
  ZFSet.mem_inter.mp (apply_mem_codomain H.func (zfNat_mem_omega i))

theorem index (i : ℕ) : stage w i ∈ insert κ κ :=
  ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hβ (H.info i).2)

theorem sub (i : ℕ) : stage w i ⊆ β :=
  (csIter_isOrdinal S hβ).isTransitive _ (H.info i).2

theorem grow (i : ℕ) : stage w i ⊆ stage w (i+1) :=
  ((csIter_isOrdinal S hβ).mem (H.info (i+1)).2).isTransitive _ (H.inc i)

theorem mono {i j : ℕ} (hij : i ≤ j) : stage w i ⊆ stage w j := by
  induction hij with
  | refl => exact fun _ h ↦ h
  | @step j _ ih => exact fun _ h ↦ H.grow j (ih h)

theorem entry (i : ℕ) : ZFSet.pair (zfNat i) (stage w i) ∈ w :=
  pair_apply_mem (isFunction_of_isFunc H.func) ((dom_eq_of_isFunc H.func).symm ▸ zfNat_mem_omega i)

theorem step (i : ℕ) (hq : IsNGenericIn M.carrier (P S (H.index i)) N q)
    (hg : Guard ZFSet.omega (P S (H.index i)) N E X q)
    (hf : F ∈ Pool S hβ) (hv : Valid (P S hβ) ∅ ∅ N ∅ (stage w i) (zfNat i) q F) :
    ∃ q' ∈ (P S hβ).P, ∃ F' ∈ Pool S hβ,
      AdvanceHit ZFSet.omega S hβ N E X w e (zfNat i) q F q' F' := by
  let D := apply e (zfNat i)
  have hd : D ∈ N := apply_mem_codomain H.enum.1 (zfNat_mem_omega i)
  have hD := H.model.trans hd
  have ht := M.model.trans
  have h0 := empty_mem M.carrier
  have hE := H.rows _ (H.index i) (H.mono (Nat.zero_le _))
  have hEm := H.model.trans hE.mem
  have hqM := ht (P S (H.index i)).P_mem hq.1
  have hn := def_next (P S hβ) h0 h0 H.model.elem.1 h0 (csIter_mem_M S (H.index i))
    (csIter_mem_M S (H.index (i+1))) (ht omega_mem (zfNat_mem_omega (i+1)))
    hqM (ht (pool_mem S hβ) hf)
  have hu := (def_useful (P S hβ) omega_mem hEm H.table_mem).spec hD
  have hdef : Definable2 M.carrier (fun t s ↦ Next (P S hβ) ∅ ∅ N ∅ (stage w i)
      (stage w (i+1)) (zfNat (i+1)) q F t s ∧ Useful ZFSet.omega (P S hβ) E X D t s) := hn.and hu
  obtain ⟨hK, hKl, hpow⟩ := csIter_reflect_stage S H.model.mem H.model.regular hβ H.power
    H.model.elem H.carrier H.order (H.index i) (H.sub i) (H.info i).1
  obtain ⟨A, hA, ha, hden, hlow, f, hf, hF, hn⟩ :=
    labelled_antichain hdef (P S hβ).P_mem hq.1 fun _ hx ↦
      next_useful H.model (H.sub i) (H.sub (i+1)) (H.index (i+1)) (H.info i).1
        H.carrier H.order hK hKl hd hq hE hg hv hx
  have hh := hg.hitAt H.model hpow hK hKl rfl hE.index hE.mem hE.full hE.sub H.table_mem
    (H.reads _ (H.index i) (H.mono (Nat.zero_le _)))
  obtain ⟨u, he, hg', heq, hb⟩ := mix_guard (H.earlier _ (H.index (i+1)) (H.info (i+1)).2)
    H.model H.power H.carrier H.order H.param (H.grow i) (H.sub (i+1)) (H.info i).1 (H.info (i+1)).1
    hq H.name_mem (H.names _ (H.index i) (H.mono (Nat.zero_le _))) hE hh H.table_mem
    (H.reads _ (H.index (i+1)) (H.mono (Nat.zero_le _))) hA ha hden hlow hf hF
    (fun a h ↦ (hn a h).1.2.2.1) (fun a h ↦ (hn a h).1.2.1)
  obtain ⟨F', hf', hv', hprog, hrec⟩ := record_useful (H.grow i) (H.sub (i+1)) hq.1 he.1 heq
    hA ha hden hf hF hn hb
  have hep := ((prefix_iff (S := S) (hβ := hβ) (H.index (i+1)) (H.sub _)).mp he.1).1
  exact ⟨u, hep, F', hf', ⟨_, zfNat_mem_omega (i+1), rfl, _, (H.info i).2, H.entry i,
    _, (H.info (i+1)).2, H.entry (i+1), heq.symm, ⟨_, he⟩, hv', hprog⟩,
    ⟨_, (H.info (i+1)).2, H.entry (i+1), _, hg'⟩, D, hd, pair_apply_mem
      (isFunction_of_isFunc H.enum.1) ((dom_eq_of_isFunc H.enum.1).symm ▸ zfNat_mem_omega i), hrec⟩

theorem unpack (i : ℕ) (h : AdvanceHit ZFSet.omega S hβ N E X w e (zfNat i) q F q' F') :
    restrict q' (stage w i) = q ∧ IsNGenericIn M.carrier (P S (H.index (i+1))) N q' ∧
      Guard ZFSet.omega (P S (H.index (i+1))) N E X q' ∧
      Valid (P S hβ) ∅ ∅ N ∅ (stage w (i+1)) (zfNat (i+1)) q' F' ∧
      Progress (P S hβ) (stage w i) (stage w (i+1)) q F q' F' ∧
      Recorded ZFSet.omega (P S hβ) E X (apply e (zfNat i)) F' := by
  obtain ⟨⟨m, -, rfl, k, -, hk, l, -, hl, heq, ⟨_, hg⟩, hv, hp⟩,
    ⟨l', _, hl', _, hg'⟩, D, _, hd, hr⟩ := h
  have he₁ : stage w i = k := apply_eq_of_mem (isFunction_of_isFunc H.func) hk
  have he₂ : stage w (i+1) = l := apply_eq_of_mem (isFunction_of_isFunc H.func) hl
  have he₃ : stage w (i+1) = l' := apply_eq_of_mem (isFunction_of_isFunc H.func) hl'
  have he₄ := apply_eq_of_mem (isFunction_of_isFunc H.enum.1) hd
  subst k l l' D
  exact ⟨heq.symm, hg, hg', hv, hp, hr⟩

end Plan

end Fusion

end TopologyByExample.Forcing.RowHitting.At
