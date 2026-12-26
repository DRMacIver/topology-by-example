/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.SmallCode
public import TopologyByExample.Forcing.HitSystems.Steps
import TopologyByExample.Forcing.HitSystems.Tree
import TopologyByExample.Forcing.OstaszewskiFull.Tree
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreePoset.Generic
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Generic extensions by small conditions

Suppose that the conditions of `Q'` code some conditions of `Q`, that the codes have the same order,
and that each condition `q` of `Q` has a thin version `x` with a code: every extension of `x` is
compatible with `q`, and `x` is stronger than all the coded conditions above `q`. Then each generic
extension by `Q'` is a generic extension by `Q`.

This applies to the poset of countable antichains and promises, and to the codes of the conditions
whose promises have at most `ℵ₁` elements. So the poset of codes destroys all Souslin trees, and it
keeps full systems of neighbourhoods.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.SmallTrees

open TransitiveModel PPointLimit TreePoset ProperIteration

variable {M : CTM.{u}} {Q Q' : ForcingPoset M.carrier} {e x y q E E' : ZFSet.{u}}

section Definable

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P L g e : ZFSet.{u}}

private theorem lift_mem (hP : P ∈ V) (hL : L ∈ V) (hg : g ∈ V) (he : e ∈ V) :
    ZFSet.sep (fun q ↦ ∃ E ∈ g, ∃ x ∈ P, ZFSet.pair E x ∈ e ∧ ∀ r ∈ P, ZFSet.pair r x ∈ L →
      ∃ s ∈ P, ZFSet.pair s r ∈ L ∧ ZFSet.pair s q ∈ L) P ∈ V :=
  sep_mem_of_definable (by zfdef) hP

private theorem codes_mem (hP : P ∈ V) (hg : g ∈ V) (he : e ∈ V) :
    ZFSet.sep (fun E ↦ ∃ x ∈ g, ZFSet.pair E x ∈ e) P ∈ V :=
  sep_mem_of_definable (by zfdef) hP

end Definable

/-- Every extension of `x` is compatible with `q`. -/
@[expose] def Ensures {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (x q : ZFSet.{u}) : Prop :=
  ∀ r ∈ Q.P, Q.Le r x → ∃ s ∈ Q.P, Q.Le s r ∧ Q.Le s q

/-- The relation `e` shows that `Q'` consists of codes for conditions of `Q`, and that each
condition of `Q` has a thin version with a code. -/
structure IsThinning (Q Q' : ForcingPoset M.carrier) (e : ZFSet.{u}) : Prop where
  mem : e ∈ M.carrier
  sub : e ⊆ ZFSet.prod Q'.P Q.P
  total : ∀ E ∈ Q'.P, ∃ x, ZFSet.pair E x ∈ e
  one : ZFSet.pair Q'.one Q.one ∈ e
  le_iff : ∀ E x E' x', ZFSet.pair E x ∈ e → ZFSet.pair E' x' ∈ e → (Q'.Le E E' ↔ Q.Le x x')
  thin : ∀ q ∈ Q.P, ∃ E x, ZFSet.pair E x ∈ e ∧ Ensures Q x q ∧
    ∀ E' x', ZFSet.pair E' x' ∈ e → Q.Le q x' → Q.Le x x'

namespace IsThinning

variable (h : IsThinning Q Q' e) {H : Set ZFSet.{u}} (hH : IsGeneric Q' H)
include h

private theorem mem_P (hx : ZFSet.pair E x ∈ e) : E ∈ Q'.P ∧ x ∈ Q.P :=
  ZFSet.pair_mem_prod.mp (h.sub hx)

/-- The conditions of `Q` which are ensured by the coded conditions of a filter. -/
@[expose] def lift (Q : ForcingPoset M.carrier) (e : ZFSet.{u}) (H : Set ZFSet.{u}) :
    Set ZFSet.{u} :=
  {q | q ∈ Q.P ∧ ∃ E ∈ H, ∃ x, ZFSet.pair E x ∈ e ∧ Ensures Q x q}

include hH in
/-- A dense definable property holds for a condition ensured by the filter. -/
private theorem exists_of_dense {A : ZFSet.{u} → Prop} (hA : Definable1 M.carrier A)
    (hE : E ∈ H) (hx : ZFSet.pair E x ∈ e)
    (hd : ∀ q ∈ Q.P, Q.Le q x → ∃ d ∈ Q.P, Q.Le d q ∧ A d) :
    ∃ E' ∈ H, Q'.Le E' E ∧ ∃ y, ZFSet.pair E' y ∈ e ∧ ∃ d ∈ Q.P, A d ∧ Ensures Q y d := by
  have hP := Q.P_mem
  have hL := Q.le_mem
  have he := h.mem
  obtain ⟨E', hE', ⟨y, hy, hye, d, hdP, hAd, hdy⟩, hle⟩ := hH.meets_definable_denseBelow
    (Q := fun E ↦ ∃ y ∈ Q.P, ZFSet.pair E y ∈ e ∧ ∃ d ∈ Q.P, A d ∧ Ensures Q y d) hE (by
      unfold Ensures ForcingPoset.Le
      zfdef [hA]) fun E₁ hE₁ hle ↦ by
    obtain ⟨x₁, hx₁⟩ := h.total E₁ hE₁
    obtain ⟨d, hdP, hdx, hAd⟩ := hd x₁ (h.mem_P hx₁).2 ((h.le_iff _ _ _ _ hx₁ hx).mp hle)
    obtain ⟨E₂, x₂, hx₂, hen, hth⟩ := h.thin d hdP
    exact ⟨E₂, (h.mem_P hx₂).1, (h.le_iff _ _ _ _ hx₂ hx₁).mpr (hth _ _ hx₁ hdx), x₂,
      (h.mem_P hx₂).2, hx₂, d, hdP, hAd, hen⟩
  exact ⟨E', hE', hle, y, hye, d, hdP, hAd, hdy⟩

omit h in
private theorem Ensures.trans_le (hx : Ensures Q x q) (hy : Q.Le y x) : Ensures Q y q :=
  fun r hr hry ↦ hx r hr (Q.le_trans hry hy)

omit h in
private theorem Ensures.weaken (hx : Ensures Q x q) (hy : Q.Le q y) : Ensures Q x y :=
  fun r hr hry ↦ (hx r hr hry).imp fun _ h ↦ ⟨h.1, h.2.1, Q.le_trans h.2.2 hy⟩

include hH in
/-- **Lifting generic filters.** -/
theorem isGeneric_lift : IsGeneric Q (lift Q e H) where
  subset := fun _ h ↦ h.1
  one_mem := ⟨Q.one_mem_P, _, hH.one_mem, _, h.one, fun r hr _ ↦
    ⟨r, hr, Q.le_refl r hr, Q.le_one r hr⟩⟩
  upward := fun p q ⟨_, E, hE, x, hx, he⟩ hq hle ↦ ⟨hq, E, hE, x, hx, Ensures.weaken he hle⟩
  directed := fun p q ⟨_, E₁, hE₁, x₁, hx₁, he₁⟩ ⟨_, E₂, hE₂, x₂, hx₂, he₂⟩ ↦ by
    obtain ⟨E, hE, hl₁, hl₂⟩ := hH.directed hE₁ hE₂
    obtain ⟨x, hx⟩ := h.total E (hH.subset hE)
    have he₁ := Ensures.trans_le he₁ ((h.le_iff _ _ _ _ hx hx₁).mp hl₁)
    have he₂ := Ensures.trans_le he₂ ((h.le_iff _ _ _ _ hx hx₂).mp hl₂)
    have hL := Q.le_mem
    by_cases hpq : p ∈ M.carrier ∧ q ∈ M.carrier
    swap
    · exact (hpq ⟨trans Q.P_mem ‹p ∈ Q.P›, trans Q.P_mem ‹q ∈ Q.P›⟩).elim
    obtain ⟨hp, hq⟩ := hpq
    obtain ⟨E', hE', -, y, hy, d, hd, ⟨hdp, hdq⟩, hen⟩ := h.exists_of_dense hH
      (A := fun d ↦ ZFSet.pair d p ∈ Q.le ∧ ZFSet.pair d q ∈ Q.le) (by zfdef) hE hx
      fun r hr hrx ↦ by
        obtain ⟨s, hs, hsr, hsp⟩ := he₁ r hr hrx
        obtain ⟨t, ht, hts, htq⟩ := he₂ s hs (Q.le_trans hsr hrx)
        exact ⟨t, ht, Q.le_trans hts hsr, Q.le_trans hts hsp, htq⟩
    exact ⟨d, ⟨hd, E', hE', y, hy, hen⟩, hdp, hdq⟩
  meets_dense := fun D hD hd ↦ by
    obtain ⟨E', hE', -, y, hy, d, hdP, hdD, hen⟩ := h.exists_of_dense hH
      (A := fun d ↦ d ∈ D) (by zfdef) hH.one_mem h.one fun q hq _ ↦ by
        obtain ⟨d, hdD, hdq⟩ := hd q hq
        exact ⟨d, hdq.mem_left, hdq, hdD⟩
    exact ⟨d, ⟨hdP, E', hE', y, hy, hen⟩, hdD⟩

include hH in
/-- A code belongs to the filter exactly if its condition is ensured by the filter. -/
theorem mem_iff (hx : ZFSet.pair E x ∈ e) : E ∈ H ↔ x ∈ lift Q e H := by
  obtain ⟨hEP, hxP⟩ := h.mem_P hx
  refine ⟨fun hE ↦ ⟨hxP, E, hE, x, hx, fun r hr hrx ↦ ⟨r, hr, Q.le_refl r hr, hrx⟩⟩, ?_⟩
  rintro ⟨-, E₁, hE₁, x₁, hx₁, hen⟩
  have hL := Q.le_mem
  have hxM := trans Q.P_mem hxP
  have hP := Q.P_mem
  obtain ⟨E', hE', -, y, hy, d, hd, hdx, hed⟩ := h.exists_of_dense hH
    (A := fun d ↦ ZFSet.pair d x ∈ Q.le) (by zfdef) hE₁ hx₁ fun r hr hrx ↦ hen r hr hrx
  obtain ⟨E₂, hE₂, ⟨y₂, hy₂, hye₂, hyx⟩, -⟩ := hH.meets_definable_denseBelow
    (Q := fun E ↦ ∃ y ∈ Q.P, ZFSet.pair E y ∈ e ∧ ZFSet.pair y x ∈ Q.le) hE' (by
      have he := h.mem
      zfdef) fun E₃ hE₃ hle ↦ by
    obtain ⟨x₃, hx₃⟩ := h.total E₃ hE₃
    obtain ⟨s, hs, hsx, hsd⟩ := hed x₃ (h.mem_P hx₃).2 ((h.le_iff _ _ _ _ hx₃ hy).mp hle)
    obtain ⟨E₄, x₄, hx₄, -, hth⟩ := h.thin s hs
    exact ⟨E₄, (h.mem_P hx₄).1, (h.le_iff _ _ _ _ hx₄ hx₃).mpr (hth _ _ hx₃ hsx), x₄,
      (h.mem_P hx₄).2, hx₄, hth _ _ hx (Q.le_trans hsd hdx)⟩
  exact hH.upward hE₂ hEP ((h.le_iff _ _ _ _ hye₂ hx).mpr hyx)

/-- **Thin versions give the same generic extensions.** -/
theorem exists_extend : ∃ G, ∃ hG : IsGeneric Q G, M.extend Q hG = M.extend Q' hH := by
  have hG := h.isGeneric_lift hH
  refine ⟨_, hG, ?_⟩
  have hs : (M.extend Q hG).carrier = (M.extend Q' hH).carrier := by
    have hP := Q.P_mem
    have hL := Q.le_mem
    have he := h.mem
    have hP' := Q'.P_mem
    refine Set.Subset.antisymm
      (genericExtension_subset_of_mem Q hG.subset (subset_genericExtension Q' hH.one_mem) ?_)
      (genericExtension_subset_of_mem Q' hH.subset (subset_genericExtension Q hG.one_mem) ?_)
    · have hMN := subset_genericExtension Q' hH.one_mem
      have hg : genericSet Q' H ∈ (M.extend Q' hH).carrier :=
        genericSet_mem_genericExtension _ hH.toIsFilter
      replace hP := hMN hP
      replace hL := hMN hL
      replace he := hMN he
      have : genericSet Q (lift Q e H) = ZFSet.sep (fun q ↦ ∃ E ∈ genericSet Q' H, ∃ x ∈ Q.P,
          ZFSet.pair E x ∈ e ∧ ∀ r ∈ Q.P, ZFSet.pair r x ∈ Q.le →
            ∃ s ∈ Q.P, ZFSet.pair s r ∈ Q.le ∧ ZFSet.pair s q ∈ Q.le) Q.P := by
        ext q
        rw [mem_genericSet hG.subset, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ ⟨fun ⟨E, hE, x, hx, h'⟩ ↦
          ⟨E, (mem_genericSet hH.subset).mpr hE, x, (h.mem_P hx).2, hx, h'⟩,
          fun ⟨E, hE, x, _, hx, h'⟩ ↦ ⟨E, (mem_genericSet hH.subset).mp hE, x, hx, h'⟩⟩
      exact this ▸ lift_mem hP hL hg he
    · have hMN := subset_genericExtension Q hG.one_mem
      have hg : genericSet Q (lift Q e H) ∈ (M.extend Q hG).carrier :=
        genericSet_mem_genericExtension _ hG.toIsFilter
      replace hP' := hMN hP'
      replace he := hMN he
      have : genericSet Q' H = ZFSet.sep (fun E ↦ ∃ x ∈ genericSet Q (lift Q e H),
          ZFSet.pair E x ∈ e) Q'.P := by
        ext E
        rw [mem_genericSet hH.subset, ZFSet.mem_sep]
        constructor
        · intro hE
          obtain ⟨x, hx⟩ := h.total E (hH.subset hE)
          exact ⟨hH.subset hE, x, (mem_genericSet hG.subset).mpr ((h.mem_iff hH hx).mp hE), hx⟩
        · rintro ⟨-, x, hxG, hx⟩
          exact (h.mem_iff hH hx).mpr ((mem_genericSet hG.subset).mp hxG)
      exact this ▸ codes_mem hP' hg he
  revert hs
  generalize M.extend Q hG = A
  generalize M.extend Q' hH = B
  obtain ⟨A, hA, hA'⟩ := A
  obtain ⟨B, hB, hB'⟩ := B
  rintro (rfl : A = B)
  rfl

end IsThinning

/-! ### Codes of small conditions -/

/-- The poset of codes consists of codes for thin versions of the conditions. -/
theorem isThinning_codedPoset : IsThinning (treePoset M.carrier) (codedPoset M.carrier)
    (ZFSet.pairSep (Codes M.carrier) (codeConds M.carrier) (conds M.carrier)) := by
  have hsub {x} (hx : x ∈ conds' M.carrier) : x ∈ conds M.carrier := (ZFSet.mem_inter.mp hx).1
  have hs {E x} (h : ZFSet.pair E x ∈
      ZFSet.pairSep (Codes M.carrier) (codeConds M.carrier) (conds M.carrier)) :
      E ∈ codeConds M.carrier ∧ Codes M.carrier E x ∧ x ∈ conds' M.carrier := by
    obtain ⟨hE, -, h⟩ := pair_mem_sep.mp h
    obtain ⟨-, -, y, hy, h'⟩ := mem_codeConds.mp hE
    exact ⟨hE, h, h.unique h' ▸ hy⟩
  have hle {p q} (hp : p ∈ conds' M.carrier) (hq : q ∈ conds' M.carrier) :
      (smallPoset M.carrier).Le p q ↔ (treePoset M.carrier).Le p q :=
    small_le_iff.trans ⟨fun h ↦ pair_mem_sep.mpr ⟨hsub hp, hsub hq, h.2.2⟩,
      fun h ↦ ⟨hp, hq, (pair_mem_sep.mp h).2.2⟩⟩
  refine ⟨pairSep_mem definable_codes codeConds_mem conds_mem, fun z hz ↦ ?_, fun E hE ↦ ?_, ?_,
    fun E x E' x' hx hx' ↦ ?_, fun q hq ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨-, -, y, hy, h'⟩ := mem_codeConds.mp hE
    exact ⟨y, pair_mem_sep.mpr ⟨hE, hsub hy, h'⟩⟩
  · exact pair_mem_sep.mpr ⟨(codedPoset M.carrier).one_mem_P, one_mem_conds, codes_empty⟩
  · obtain ⟨hE, h, hc⟩ := hs hx
    obtain ⟨hE', h', hc'⟩ := hs hx'
    exact (coded_le_iff hE hE' h h').trans (hle hc hc')
  · obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hq
    obtain ⟨G, hG, hkeep, hthin⟩ := exists_thin hq
    obtain ⟨E, hE, hEb, h⟩ := exists_code_cond hG
    refine ⟨E, _, pair_mem_sep.mpr ⟨mem_codeConds.mpr ⟨hE, hEb, _, hG, h⟩, hsub hG, h⟩,
      fun r hr hrx ↦ ?_, fun E' x' hx' hle' ↦ ?_⟩
    · obtain ⟨b, K, rfl⟩ := exists_of_mem_conds hr
      obtain ⟨hab, hGK⟩ := condLe_pair.mp (pair_mem_sep.mp hrx).2.2
      have hs := compatible_of_thin hq hthin hr hGK
      exact ⟨_, hs, pair_mem_sep.mpr ⟨hs, hr, condLe_pair.mpr ⟨fun _ h ↦ h,
        fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩⟩, pair_mem_sep.mpr ⟨hs, hq,
          condLe_pair.mpr ⟨hab, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩⟩
    · obtain ⟨-, -, hc'⟩ := hs hx'
      obtain ⟨c, K, rfl⟩ := exists_of_mem_conds (hsub hc')
      obtain ⟨hca, hKF⟩ := condLe_pair.mp (pair_mem_sep.mp hle').2.2
      exact pair_mem_sep.mpr ⟨hsub hG, hsub hc', condLe_pair.mpr ⟨hca, fun Z hZ ↦
        hkeep Z (hKF hZ) ((pair_mem_conds'.mp hc').2 Z hZ)⟩⟩

private theorem transfer {A B : CTM.{u}} (h : A = B) (Φ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    Prop) (hA : Φ A.carrier) : Φ B.carrier := by
  subst h
  exact hA

/-- **The poset of codes destroys all Souslin trees.** -/
theorem destroysSouslinTrees_codedPoset : DestroysSouslinTrees M (codedPoset M.carrier) := by
  intro H hH T hT hS
  obtain ⟨G, hG, he⟩ := isThinning_codedPoset.exists_extend hH
  exact transfer he (fun V _ ↦ ¬ IsBinarySouslinTreeIn V T) (destroysSouslinTrees M G hG T hT hS)

open SubOstaszewski

/-- **The poset of codes keeps full systems of neighbourhoods.** -/
theorem isFullIn_codedPoset {T : ZFSet.{u}} (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T) (hf : IsFullIn M.carrier T) {H : Set ZFSet.{u}}
    (hH : IsGeneric (codedPoset M.carrier) H) : IsFullIn (M.extend _ hH).carrier T := by
  obtain ⟨G, hG, he⟩ := isThinning_codedPoset.exists_extend hH
  exact transfer he (fun V _ ↦ IsFullIn V T) (isFullIn_treePoset hT h hf hG)

/-- The poset of codes keeps systems with hits. -/
theorem keepsHit_codedPoset {w : ℕ∞} : KeepsHit w M (codedPoset M.carrier) := by
  intro T hT hd hf H hH
  obtain ⟨G, hG, he⟩ := isThinning_codedPoset.exists_extend hH
  exact transfer he (fun V _ ↦ IsHitIn w V T) (isHitIn_treePoset hT hd hf hG)

end TopologyByExample.Forcing.PartitionForcing.SmallTrees
