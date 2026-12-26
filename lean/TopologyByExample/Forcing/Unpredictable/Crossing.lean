/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.Extension
import all TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.PPoint.LimitMaster
import TopologyByExample.Forcing.Unpredictable.Trace

/-!
# Twins which are separated at a stage above a submodel

Suppose that at each limit stage `d` there is a condition `t` with domain `{d}` and an involution
of the generic filters for the stage `d + 1` which fixes the filter for the stage `d` and maps no
filter containing `t` to a filter containing `t`. Let `N` be a countable elementary submodel, let
`x ∈ N` be a stage and let `d < x` be a limit stage above all members of `N` below `x`. Then two
generic filters for a later stage in `N` can be found which have the same generic filter at the
stage `d`, prescribed up to one condition, and contain the same conditions of `N`, while exactly
one of them contains `t`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit ProperIteration LaverHitting.Successor

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {T d x α θ N p q t : ZFSet.{u}}

/-- The condition `t` at the stage `d` is moved off itself by an involution of the generic filters
which fixes the earlier coordinates. -/
@[expose] def IsSwapped (S : CSIterSpec M κ) (hd : d ∈ κ) (hs : insert d d ∈ insert κ κ)
    (t : ZFSet.{u}) : Prop :=
  t ∈ (P S hs).P ∧ d ∈ dom t ∧ restrict t d = ∅ ∧ ∃ F : Flip (P S hs),
    ∀ A, IsGeneric (P S hs) A →
      upTo S (ZFSet.mem_insert_of_mem κ hd) (F.map A) =
        upTo S (ZFSet.mem_insert_of_mem κ hd) A ∧ (t ∈ A → t ∉ F.map A)

/-- The set `T` assigns to each limit stage one condition which is moved off itself. -/
structure SwapSystem (S : CSIterSpec M κ) (T : ZFSet.{u}) : Prop where
  mem : T ∈ M.carrier
  stage : ∀ d t, ZFSet.pair d t ∈ T → d ∈ κ ∧ t ∈ csIterP M S (insert d d)
  unique : ∀ d t t', ZFSet.pair d t ∈ T → ZFSet.pair d t' ∈ T → t = t'
  swap : ∀ d (hd : d ∈ κ) (hs : insert d d ∈ insert κ κ), d ≠ ∅ → (∀ c ∈ d, insert c c ∈ d) →
    ∃ t, ZFSet.pair d t ∈ T ∧ IsSwapped S hd hs t

/-- A condition of the submodel at the stage `x` belongs to the stage `d`. -/
private theorem mem_stage (H : Model M.carrier θ N) {hx : x ∈ insert κ κ} {hd : d ∈ insert κ κ}
    (hN : ∀ y ∈ N, y ∈ x → y ∈ d) (hpN : p ∈ N) (hp : p ∈ (P S hx).P) :
    p ∈ (P S hd).P ∧ restrict p d = p := by
  have hS := (mem_csIterP S hx).mp hp
  have hs := elemSubmodel_dom_subset H.mem H.regular H.omega H.elem hpN (H.trans hpN) hS.2.2.2.1
  have h := CSIter.restrict_self hS.2.1 fun z hz ↦ hN z (hs hz) (hS.2.2.1 hz)
  exact ⟨h ▸ res_mem hd hp, h⟩

/-- **Separated twins.** -/
theorem exists_separated (hAll : AllPic S) (hI : Invariant S ∅) (H : Model M.carrier θ N)
    (hpow : powersetIn M.carrier (P S (ZFSet.mem_insert κ κ)).P ∈ heredCardLtIn M.carrier θ)
    (hP : (P S (ZFSet.mem_insert κ κ)).P ∈ N) (hL : (P S (ZFSet.mem_insert κ κ)).le ∈ N)
    (hd : d ∈ κ) (hs : insert d d ∈ insert κ κ) (hx : x ∈ κ) (hdx : d ∈ x)
    (hdl : ∀ c ∈ x, insert c c ∈ x) (hxN : x ∈ N) (hN : ∀ y ∈ N, y ∈ x → y ∈ d) (hα : α ∈ κ)
    (hxα : x ⊆ α) (hαN : α ∈ N) (ht : IsSwapped S hd hs t)
    (hq : IsNGenericIn M.carrier (P S (ZFSet.mem_insert κ κ)) N q)
    (hpN : p ∈ N) (hp : p ∈ (P S (ZFSet.mem_insert_of_mem κ hα)).P)
    (hqp : (P S (ZFSet.mem_insert κ κ)).Le q p) {K : Set ZFSet.{u}}
    (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hd)) K) (hqK : restrict q d ∈ K) :
    ∃ A A', IsGeneric (P S (ZFSet.mem_insert_of_mem κ hα)) A ∧
      IsGeneric (P S (ZFSet.mem_insert_of_mem κ hα)) A' ∧
      carrier S (ZFSet.mem_insert_of_mem κ hα) A = carrier S (ZFSet.mem_insert_of_mem κ hα) A' ∧
      upTo S (ZFSet.mem_insert_of_mem κ hd) A = K ∧
      upTo S (ZFSet.mem_insert_of_mem κ hd) A' = K ∧ p ∈ A ∧ t ∈ A ∧ t ∉ A' ∧
      (∀ v ∈ N, v ∈ (P S (ZFSet.mem_insert_of_mem κ hα)).P → (v ∈ A ↔ v ∈ A')) ∧
      ∃ r ∈ A, IsNGenericIn M.carrier (P S (ZFSet.mem_insert_of_mem κ hα)) N r := by
  have := M.model
  have hκ := ZFSet.mem_insert κ κ
  have hdi := ZFSet.mem_insert_of_mem κ hd
  have hxi := ZFSet.mem_insert_of_mem κ hx
  have hαi := ZFSet.mem_insert_of_mem κ hα
  have hκo := S.κ_ord
  have hxo := hκo.mem hx
  have hdx' := hxo.isTransitive d hdx
  have hxκ := hκo.isTransitive x hx
  have hακ := hκo.isTransitive α hα
  have hXx : insert d d ⊆ x := hxo.isTransitive _ (hdl d hdx)
  obtain ⟨htP, htd, ht0, F, hF⟩ := ht
  have hqP := hq.1
  have hqd := res_mem hdi hqP
  let τ := apply t d
  have hdd := ZFSet.mem_insert d d
  have hpair : ZFSet.pair (restrict q d) τ ∈ twoStepP M (csIterPoset M S hdi)
      (csIterStageQ M S hd) := by
    obtain ⟨h1, h2⟩ := ((mem_csIterP S hs).mp htP).2.2.2.2 d hdd htd
    rw [ht0] at h2
    exact mem_twoStepP.mpr ⟨hqd, h1, h2.mono ((P S hdi).le_one _ hqd)⟩
  obtain ⟨hsP, hsd, hsa⟩ := csIter_succ_insert S hd hs hpair
  set s := insert (ZFSet.pair d τ) (restrict q d) with hsdef
  have hsd' : d ∈ dom s := mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩
  have hst (A) (hA : IsGeneric (P S hs) A) (hsA : s ∈ A) : t ∈ A := by
    refine (mem_succ_iff hd hA htP).mpr ⟨?_, fun _ ↦ ?_⟩
    · rw [ht0]
      exact (upTo_generic hdi subset_succ hA).one_mem
    · have := ((mem_succ_iff hd hA hsP).mp hsA).2 hsd'
      rwa [hsa] at this
  have hsx := mem_mono hxi hXx hsP
  have hqx := csIter_restrict_isNGeneric S H.mem H.regular H.elem hκ hxi hxκ hP hxN hqP hq
  obtain ⟨hPx, hLx, -⟩ := csIter_reflect_stage S H.mem H.regular hκ hpow H.elem hP hL hxi hxκ hxN
  have hsg : IsNGenericIn M.carrier (P S hxi) N s := by
    refine ⟨hsx, fun D hD hDs hDd w hw ↦ ?_⟩
    obtain ⟨A, hA, hwA⟩ := exists_generic M (P S hxi) hw.mem_left
    have hsA := hA.upward hwA hsx hw
    have h1 : restrict q d ∈ upTo S hdi A := hsd ▸ restrict_mem_generic hdi hdx' hA hsA
    obtain ⟨B, hB, hqB, hBA⟩ := exists_generic_extending hdx' (upTo_generic hdi hdx' hA) hqx.1
      (by rwa [restrict_restrict_of_subset hdx'])
    obtain ⟨a, haD, haN, haB⟩ := meets_of_condition H hB hqB hqx hD hDs hDd
    have h2 := restrict_mem_generic hdi hdx' hB haB
    rw [(mem_stage (hd := hdi) H hN haN (hDs haD)).2, hBA] at h2
    obtain ⟨r, hr, hr1, hr2⟩ := hA.directed hwA h2.2
    exact ⟨a, ZFSet.mem_inter.mpr ⟨haD, haN⟩, r, hA.subset hr, hr1, hr2⟩
  have hsF : Follows S hs F hxi N s := fun A A' hA _ v hvN hvA ↦ by
    obtain ⟨hv, hvd⟩ := mem_stage (hd := hdi) H hN hvN (hA.left.subset hvA)
    have h1 : v ∈ upTo S hdi A := ⟨hv, hvA⟩
    rw [← upTo_upTo (hb := hs) subset_succ,
      ← (hF _ (upTo_generic hs hXx hA.left)).1, ← hA.base, upTo_upTo subset_succ] at h1
    exact h1.2
  obtain ⟨hPα, hLα, hpowα⟩ :=
    csIter_reflect_stage S H.mem H.regular hκ hpow H.elem hP hL hαi hακ hαN
  have hsp : (P S hxi).Le s (restrict p x) := by
    obtain ⟨h1, h2⟩ := mem_stage (x := x) (hx := hxi) (hd := hdi) H hN (H.restrict_mem hpN hxN)
      (res_mem hxi hp)
    rw [restrict_restrict_of_subset hdx'] at h2
    rw [← h2]
    have h3 : (P S hdi).Le (restrict q d) (restrict p d) := csIter_le_restrict S hdi hκ hqp
    have h4 : (P S hxi).Le s (restrict s d) :=
      csIter_le_restrict_self S hdi hxi hdx' hsx
    rw [hsd] at h4
    exact h4.trans (lift_le hxi hdx' h3)
  have hIX : Invariant S (insert d d) := fun c hc _ ↦ hI c hc (ZFSet.notMem_empty c)
  obtain ⟨r, hr, hrx, hrg, hrF, hrp⟩ := exists_follows hAll hIX hs F H hα (hc := hxi) hXx hxα hαN
    hxN hpowα hPα hLα hsg hsF hpN hp hsp
  obtain ⟨B, hB, hsB, hBK⟩ := exists_generic_extending (hb := hs) subset_succ hK hsP
    (hsd.symm ▸ hqK)
  have hXα := hXx.trans hxα
  obtain ⟨A, hA, hrA, hAB⟩ := exists_generic_extending (hb := hαi) hXα hB hr (by
    rw [← restrict_restrict_of_subset hXx, hrx, res_self (hk := hs) hsP]
    exact hsB)
  obtain ⟨A', hT⟩ := exists_twin hIX hs F α hαi hXα A hA
  have htB := hst B hB hsB
  have htα := mem_mono hαi hXα htP
  refine ⟨A, A', hA, hT.right, hT.carrier, ?_, ?_, hrp A hA hrA, ?_, fun h ↦ ?_,
    fun v hv hvP ↦ hrF.iff H hPα hLα hrg hT hrA hv hvP, r, hrA, hrg⟩
  · rw [← upTo_upTo (hb := hs) subset_succ, hAB, hBK]
  · rw [← upTo_upTo (hb := hs) subset_succ, hT.base, hAB, (hF B hB).1, hBK]
  · exact (hAB ▸ htB : t ∈ upTo S hs A).2
  · have h1 : t ∈ upTo S hs A' := ⟨htP, h⟩
    rw [hT.base, hAB] at h1
    exact (hF B hB).2 htB h1

end TopologyByExample.Forcing.Unpredictable
