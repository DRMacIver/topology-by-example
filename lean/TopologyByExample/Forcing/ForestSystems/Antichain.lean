/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.Operations
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Souslin.Antichains
import TopologyByExample.Forcing.Souslin.Levels

/-!
# The generic antichain of the system forcing

Root antichains increase under strengthening. Their generic union meets the complement of every
countable set of the ground, since a condition can be grown by adding a single point to its root.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel CccPrecaliber

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R p q x : ZFSet.{u}}

/-- A member of the antichain at the root of a system. -/
def InRoot (p x : ZFSet.{u}) : Prop := ∃ E a, Nd p 0 E a ∧ x ∈ a

/-- A root member stays in the root of each stronger system. -/
theorem InRoot.mono (hx : InRoot p x) (hp : IsSys T R p) (hq : IsSys T R q)
    (h : Below q p) : InRoot q x := by
  obtain ⟨E, a, hn, hx⟩ := hx
  obtain ⟨F, b, hr, -⟩ := hq.root
  obtain ⟨i, E', a', hn', ht⟩ := h.2 0 F b hr
  obtain ⟨E₀, a₀, hn₀, ha⟩ := hp.exists_pred (Nat.zero_le i) hn'
  obtain ⟨E₁, a₁, _, he⟩ := hp.root
  obtain ⟨rfl, rfl⟩ := he _ _ hn
  obtain ⟨rfl, rfl⟩ := he _ _ hn₀
  have hxa : x ∈ a' := (ha.2 _ (hp.mem hn hx)).mpr hx
  exact ⟨F, b, hr, (ht.2.2 _ (hn'.inDom (hp.mem hn' hxa))).mpr hxa⟩

private theorem definable_inRoot : Definable2 V InRoot := by
  have h : Definable2 V (fun p x ↦ ∃ E ∈ V, ∃ a ∈ V, Nd p 0 E a ∧ x ∈ a) := by
    unfold Nd
    have h0 : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
    zfdef
  exact h.of_iff fun env henv ↦ ⟨fun ⟨E, _, a, _, hn, hx⟩ ↦ ⟨E, a, hn, hx⟩,
    fun ⟨E, a, hn, hx⟩ ↦ ⟨E, (hn.mem_model (henv 0)).1, a,
      (hn.mem_model (henv 0)).2, hn, hx⟩⟩

/-- If a target has room outside every countable set, every condition can be strengthened
so its root contains a point of the target. -/
theorem IsThinTree.exists_root_meeting (ht : IsThinTree V T R) {target : ZFSet.{u} → Prop}
    (hroom : ∀ Q ∈ V, IsCountableIn V Q → ∀ F : Set ZFSet.{u}, F.Finite →
      (∀ y ∈ F, y ∈ T) → ∃ x ∈ T, x ∉ Q ∧ target x ∧
        ∀ y ∈ F, ZFSet.pair x y ∉ R ∧ ZFSet.pair y x ∉ R)
    (hp : p ∈ (sysPoset ht.mem ht.rel_mem).P) :
    ∃ q, (sysPoset ht.mem ht.rel_mem).Le q p ∧ ∃ x ∈ T, target x ∧ InRoot q x := by
  obtain ⟨hpV, hpS⟩ := (mem_conds ht.mem).mp hp
  obtain ⟨i, -, hn⟩ := hpS.exists_normFrom 1 0
  obtain ⟨E, a, hd⟩ := hpS.exists_nd i
  have hdV := dm_mem ht.mem hpV
  obtain ⟨x, hx, hout, htarget, hfree⟩ := hroom (dm T p) hdV
    (isCountableIn_dm ht.mem hpV hpS) {y | y ∈ a}
    ((hpS.fin hd).subset (hpS.mem hd)) (fun _ hy ↦ hpS.sub hd (hpS.mem hd hy))
  have hxV := TransitiveModel.trans ht.mem hx
  have hxnew : ¬ InDom p x := fun h ↦ hout ((mem_dm hpS).mpr h)
  let X := ZFSet.sep (fun y ↦ ZFSet.pair y x ∈ R ∧ y ∉ dm T p) T
  have hX : X ∈ V := by
    have hR := ht.rel_mem
    exact sep_mem_of_definable (by zfdef) ht.mem
  have hxX : x ∈ X := ZFSet.mem_sep.mpr
    ⟨hx, ht.refl x hx, fun h ↦ hxnew ((mem_dm hpS).mp h)⟩
  have hXc : IsCountableIn V X := by
    have hP : ZFSet.sep (fun y ↦ ZFSet.pair y x ∈ R) T ∈ V := by
      have hR := ht.rel_mem
      exact sep_mem_of_definable (by zfdef) ht.mem
    exact isCountableIn_of_subset hX hP (fun _ hy ↦ ZFSet.mem_sep.mpr
      ⟨(ZFSet.mem_sep.mp hy).1, (ZFSet.mem_sep.mp hy).2.1⟩) (ht.below x hx)
  have hdwn : ∀ y ∈ X, ∀ z ∈ T, ZFSet.pair z y ∈ R → InDom p z ∨ z ∈ X := by
    intro y hy z hz hzy
    by_cases hz' : InDom p z
    · exact .inl hz'
    · exact .inr (ZFSet.mem_sep.mpr ⟨hz,
        ht.trans z hz y (ZFSet.mem_sep.mp hy).1 x hx hzy (ZFSet.mem_sep.mp hy).2.1,
        fun h ↦ hz' ((mem_dm hpS).mp h)⟩)
  have hsingle : ({x} : ZFSet.{u}) ⊆ X := fun y hy ↦ (ZFSet.mem_singleton.mp hy).symm ▸ hxX
  have hfin : {y | y ∈ ({x} : ZFSet.{u})}.Finite := by
    exact (Set.finite_singleton x).subset fun _ hy ↦ Set.mem_singleton_iff.mpr
      (ZFSet.mem_singleton.mp hy)
  obtain ⟨q, hqV, e, hg, hf, he, -⟩ := exists_grown ht.mem ht.rel_mem hpV hpS hd hX hXc
    ZFSet.sep_subset (fun _ hy h ↦ (ZFSet.mem_sep.mp hy).2.2 ((mem_dm hpS).mpr h))
    hdwn (singleton_mem hxV) hfin hsingle (singleton_mem hxV) (fun _ h ↦ h)
    (fun y hy z hz _ ↦ (ZFSet.mem_singleton.mp hy).trans (ZFSet.mem_singleton.mp hz).symm)
    (fun y hy z hz ↦ (ZFSet.mem_singleton.mp hz).symm ▸ (hfree y hy).2) 0
  have hcard : {y | y ∈ ({x} : ZFSet.{u})}.encard ≤ 1 := by simp [ZFSet.mem_singleton]
  exact ⟨q, sysPoset_le.mpr ⟨(mem_conds ht.mem).mpr ⟨hqV, hg.isSys hpS hd hf hcard hn⟩,
    hp, hg.below hpS hd hf hcard hn⟩, x, hx, htarget,
    _, _, hg.nd_root hd hpS, ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))⟩

/-- Below any condition one can put in the root a point outside the prescribed countable set. -/
theorem IsRoomy.exists_root_outside (ht : IsRoomy V T R) {Q : ZFSet.{u}}
    (hQ : Q ∈ V) (hc : IsCountableIn V Q) (hp : p ∈ (sysPoset ht.mem ht.rel_mem).P) :
    ∃ q, (sysPoset ht.mem ht.rel_mem).Le q p ∧ ∃ x ∈ T, x ∉ Q ∧ InRoot q x := by
  refine ht.toIsThinTree.exists_root_meeting (target := fun x ↦ x ∉ Q) ?_ hp
  intro D hD hDc F hF hsub
  obtain ⟨x, hx, hout, hfree⟩ := ht.room (Q ∪ D) (union_mem hQ hD)
    (isCountableIn_union hQ hD hc hDc) F hF hsub
  exact ⟨x, hx, fun h ↦ hout (ZFSet.mem_union.mpr (.inr h)),
    fun h ↦ hout (ZFSet.mem_union.mpr (.inl h)), hfree⟩

/-- The generic union of root antichains is an antichain meeting each definable target that
has room outside every countable set. -/
theorem IsThinTree.exists_generic_antichain_meeting {M : CTM.{u}} (ht : IsThinTree M.carrier T R)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sysPoset ht.mem ht.rel_mem) G) :
    ∃ A ∈ (M.extend _ hG).carrier, A ⊆ T ∧
      (∀ x ∈ A, ∀ y ∈ A, ZFSet.pair x y ∈ R → x = y) ∧
      ∀ target : ZFSet.{u} → Prop, Definable1 M.carrier target →
        (∀ Q ∈ M.carrier, IsCountableIn M.carrier Q → ∀ F : Set ZFSet.{u}, F.Finite →
          (∀ y ∈ F, y ∈ T) → ∃ x ∈ T, x ∉ Q ∧ target x ∧
            ∀ y ∈ F, ZFSet.pair x y ∉ R ∧ ZFSet.pair y x ∉ R) →
        ∃ x ∈ A, target x := by
  let P := sysPoset ht.mem ht.rel_mem
  let g := genericSet P G
  let A := ZFSet.sep (fun x ↦ ∃ p ∈ g, InRoot p x) T
  have hg : g ∈ (M.extend P hG).carrier := genericSet_mem_genericExtension P hG.toIsFilter
  have hs := subset_genericExtension P hG.one_mem
  have hroot : Definable2 (M.extend P hG).carrier InRoot := definable_inRoot
  have hA : A ∈ (M.extend P hG).carrier :=
    sep_mem_of_definable (by zfdef [hroot]) (hs ht.mem)
  have hm {x : ZFSet.{u}} : x ∈ A ↔ x ∈ T ∧ ∃ p ∈ G, InRoot p x := by
    rw [ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ ⟨fun ⟨p, hp, hx⟩ ↦
      ⟨p, (mem_genericSet hG.subset).mp hp, hx⟩, fun ⟨p, hp, hx⟩ ↦
      ⟨p, (mem_genericSet hG.subset).mpr hp, hx⟩⟩
  refine ⟨A, hA, ZFSet.sep_subset, ?_, ?_⟩
  · intro x hx y hy hxy
    obtain ⟨-, p, hpG, hxp⟩ := hm.mp hx
    obtain ⟨-, q, hqG, hyq⟩ := hm.mp hy
    obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
    have hsys (s : ZFSet.{u}) (hs : s ∈ G) : IsSys T R s :=
      ((mem_conds ht.mem).mp (hG.subset hs)).2
    have hsr := hsys r hrG
    obtain ⟨E, a, he, hxa⟩ := hxp.mono (hsys p hpG) hsr (sysPoset_le.mp hrp).2.2
    obtain ⟨F, b, hf, hyb⟩ := hyq.mono (hsys q hqG) hsr (sysPoset_le.mp hrq).2.2
    obtain ⟨D, c, _, root⟩ := hsr.root
    obtain ⟨rfl, rfl⟩ := root _ _ he
    obtain ⟨rfl, rfl⟩ := root _ _ hf
    exact hsr.anti he x hxa y hyb hxy
  · intro target htarget hroom
    let task (p : ZFSet.{u}) := ∃ x ∈ T, target x ∧ InRoot p x
    have hdef : Definable1 M.carrier task := by
      have hT := ht.mem
      have hroot : Definable2 M.carrier InRoot := definable_inRoot
      unfold task
      zfdef [hroot, htarget]
    obtain ⟨p, hpG, ⟨x, hx, htarget, hxp⟩, -⟩ :=
      hG.meets_definable_denseBelow hG.one_mem hdef fun p hp _ ↦ by
        obtain ⟨q, hqp, hq⟩ := ht.exists_root_meeting hroom hp
        exact ⟨q, hqp.mem_left, hqp, hq⟩
    exact ⟨x, hm.mpr ⟨hx, p, hpG, hxp⟩, htarget⟩

/-- The generic union of root antichains is an antichain meeting the complement of each
countable set from the ground model. -/
theorem IsRoomy.exists_generic_antichain {M : CTM.{u}} (ht : IsRoomy M.carrier T R)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sysPoset ht.mem ht.rel_mem) G) :
    ∃ A ∈ (M.extend _ hG).carrier, A ⊆ T ∧
      (∀ x ∈ A, ∀ y ∈ A, ZFSet.pair x y ∈ R → x = y) ∧
      ∀ Q ∈ M.carrier, IsCountableIn M.carrier Q → ∃ x ∈ A, x ∉ Q := by
  obtain ⟨A, hA, hsub, hanti, hfresh⟩ := ht.toIsThinTree.exists_generic_antichain_meeting hG
  refine ⟨A, hA, hsub, hanti, fun Q hQ hc ↦ hfresh (fun x ↦ x ∉ Q) (by zfdef) ?_⟩
  intro D hD hDc F hF hsub
  obtain ⟨x, hx, hout, hfree⟩ := ht.room (Q ∪ D) (union_mem hQ hD)
    (isCountableIn_union hQ hD hc hDc) F hF hsub
  exact ⟨x, hx, fun h ↦ hout (ZFSet.mem_union.mpr (.inr h)),
    fun h ↦ hout (ZFSet.mem_union.mpr (.inl h)), hfree⟩

/-- The system forcing on the side nodes destroys the given Souslin tree in every model
containing the extension with the same `ω₁` as the ground. -/
theorem not_isBinarySouslinTreeIn_sysPoset {M : CTM.{u}} (hTM : T ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier T)
    {G : Set ZFSet.{u}} (hG : IsGeneric
      (sysPoset (isRoomy_sideNodes hTM hT).mem (isRoomy_sideNodes hTM hT).rel_mem) G)
    {N : Set ZFSet.{u}} [TransitiveModel N] (hN : (M.extend _ hG).carrier ⊆ N)
    (h1 : aleph1In N = aleph1In M.carrier) : ¬ IsBinarySouslinTreeIn N T := by
  intro hTN
  obtain ⟨A, hA, hAS, hanti, hfresh⟩ := (isRoomy_sideNodes hTM hT).exists_generic_antichain hG
  have hAT : A ⊆ T := fun _ h ↦ sideNodes_subset (hAS h)
  have hAc : IsCountableIn N A := hTN.2.2.2.2.2 A (hN hA) hAT fun x hx y hy hne hxy ↦
    hne (hanti x hx y hy (pair_mem_inclusionOn.mpr ⟨hAS hx, hAS hy, hxy⟩))
  obtain ⟨α, hα, hb⟩ := exists_countable_bound (hN hA) hAc
    (R := fun a β ↦ dom a = β)
    ((pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    fun a ha ↦ ⟨_, hTN.isOrdinal_dom (hAT ha), rfl⟩
  have hα' : α ∈ aleph1In M.carrier := h1 ▸ hα
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph1In_mem hα'
  let Q := ZFSet.sep (fun t ↦ dom t ∈ α) T
  have hQM : Q ∈ M.carrier := sep_mem_of_definable (by zfdef) hTM
  obtain ⟨x, hx, hxQ⟩ := hfresh Q hQM (isCountableIn_treeBelow hTM hT hα')
  obtain ⟨_, hγ, rfl⟩ := hb x hx
  exact hxQ (ZFSet.mem_sep.mpr ⟨hAT hx, hγ⟩)

assert_standard_axioms IsThinTree.exists_root_meeting
assert_standard_axioms IsThinTree.exists_generic_antichain_meeting
assert_standard_axioms IsRoomy.exists_generic_antichain
assert_standard_axioms not_isBinarySouslinTreeIn_sysPoset

end TopologyByExample.Forcing.CompactLSpaces
