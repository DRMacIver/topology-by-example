/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Model
public import TopologyByExample.Forcing.RandomBorel.HitThin
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.RandomBorel.HitLaver
import all TopologyByExample.Forcing.ProperPreservation.Iterate

/-!
# Sparse hit relations in the Laver model

Consider a countable support iteration of length `ω₂` in which all iterands have the Laver property,
and Laver forcing is used cofinally often. A hit relation on `ω₁` belongs to the model of a stage at
which a Laver real is added. Each function of the last model below this real is captured by a narrow
slalom of the next stage. So if the relation is sparse, then the function hits all but countably
many `ξ` only finitely often. This property of the last model is stronger than Borel's conjecture in
that one value may hit the members in a way which depends on the level, and members which are hit by
the same value need not agree at a coordinate.

The arguments adapt those for sparse agreement, which adapt the ones for the Laver model written by
Codex (OpenAI's AI model) under the direction of David R. MacIver. This file was written by Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverHits

open TransitiveModel PPointLimit PartitionForcing ProperIteration ProperPreservation

/-- The member of a family of hit relations with the index `a`. -/
@[expose] def member (w F a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ZFSet.pair a z ∈ F) (ZFSet.prod ZFSet.omega (ZFSet.prod w
    (ZFSet.prod ZFSet.omega ZFSet.omega)))

theorem member_mem {N : Set ZFSet.{u}} [TransitiveModel N] {w F a : ZFSet.{u}} (hw : w ∈ N)
    (hF : F ∈ N) (ha : a ∈ N) : member w F a ∈ N :=
  sep_mem_of_definable (by zfdef)
    (prod_mem omega_mem (prod_mem hw (prod_mem omega_mem omega_mem)))

/-- For each family of `ℵ₁` sparse hit relations on `ω₁` there is a fast sequence of coordinates
such that, for each member of the family, every sequence of smaller values hits all but countably
many `ξ < ω₁` only finitely often. -/
@[expose] def HitAvoidanceIn (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∀ F ∈ N, F ⊆ ZFSet.prod (aleph1In N)
      (ZFSet.prod ZFSet.omega (ZFSet.prod (aleph1In N) (ZFSet.prod ZFSet.omega ZFSet.omega))) →
    (∀ a ∈ aleph1In N, IsSparse (member (aleph1In N) F a) (aleph1In N)) →
    ∀ b ∈ omegaFunsIn N, ∃ f ∈ omegaFunsIn N, EventuallyLe b f ∧
      ∀ a ∈ aleph1In N, ∀ g ∈ omegaFunsIn N, ∃ C ∈ N, C ⊆ aleph1In N ∧
      HasInjectionIn N C ZFSet.omega ∧ ∀ ξ ∈ aleph1In N, ξ ∉ C → ∃ m ∈ ZFSet.omega,
        ∀ n ∈ ZFSet.omega, m ⊆ n → apply g n ⊆ apply f n →
          ¬ Hits (member (aleph1In N) F a) n ξ (apply f n) (apply g n)

/-- The poset adds a dominating sequence of coordinates which avoids each sparse hit relation of
the ground model, for slaloms of ground-model width. -/
@[expose] def AddsHitAvoiding (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ K (hK : IsGeneric Q K), ∃ r ∈ omegaFunsIn (N.extend Q hK).carrier,
    (∀ b ∈ omegaFunsIn N.carrier, EventuallyLe b r) ∧
    ∀ H ∈ N.carrier, ∀ X ∈ N.carrier, IsSparse H X →
      ∀ A ∈ (N.extend Q hK).carrier, IsFunction A → dom A = ZFSet.omega →
        ∀ w ∈ omegaFunsIn N.carrier,
        (∀ n ∈ ZFSet.omega, apply A n ⊆ insert (apply r n) (apply r n) ∧
          HasInjectionIn (N.extend Q hK).carrier (apply A n) (apply w n)) →
        ∃ C ∈ N.carrier, C ⊆ X ∧ HasInjectionIn N.carrier C ZFSet.omega ∧
          ∀ x ∈ X, x ∉ C → ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
            ∀ i ∈ ZFSet.omega, Hits H n x (apply r n) i → i ∉ apply A n

/-- The Laver real avoids sparse hit relations. -/
theorem addsHitAvoiding_laver (N : CTM.{u}) : AddsHitAvoiding N (laverPoset N.carrier) :=
  fun _ hK ↦ ⟨_, laverReal_mem_omegaFunsIn N hK,
    fun _ hb ↦ laverReal_dominates_ground N hK hb, fun _ hH _ hX hs _ hA ha hd _ hw hsl ↦
    avoid N hK hH hs hX hA ha hd hw hsl⟩

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **Avoidance after an iteration.** If all iterands have the Laver property and sequences which
avoid hit relations are added cofinally often, then the last model avoids sparse hit relations. -/
theorem hitAvoidanceIn_of_allLaver (hS : AllLaver S) (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hav : Cofinally S AddsHitAvoiding)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    HitAvoidanceIn (M.extend _ hG).carrier := by
  intro H hH hHs hsp b hb
  rw [iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG] at hHs hsp ⊢
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hw1 : HasInjectionIn M.carrier ZFSet.omega (aleph1In M.carrier) :=
    hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1)
  have h11 : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (aleph1In M.carrier) :=
    hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  have hstep {a b : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
      (hai : HasInjectionIn M.carrier a (aleph1In M.carrier))
      (hbi : HasInjectionIn M.carrier b (aleph1In M.carrier)) :
      HasInjectionIn M.carrier (ZFSet.prod a b) (aleph1In M.carrier) :=
    hasInjectionIn_trans (prod_mem ha hb) (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map ha hb h1 h1 hai hbi) h11
  have hww := prod_mem hw hw
  have h1ww := prod_mem h1 hww
  have hiw := hstep hw hw hw1 hw1
  have hi := hstep hw h1ww hw1 (hstep h1 hww (hasInjectionIn_refl h1) hiw)
  obtain ⟨α₁, hα₁, hαH⟩ := exists_stage_of_subset (hAll.aleph2CC hCH) hG
    (prod_mem h1 (prod_mem hw h1ww))
    (hstep h1 (prod_mem hw h1ww) (hasInjectionIn_refl h1) hi) hH hHs
  obtain ⟨hbN, hbf⟩ := mem_omegaFunsIn.mp hb
  obtain ⟨α₂, hα₂, hαb⟩ := exists_stage_of_subset (hAll.aleph2CC hCH) hG hww hiw hbN hbf.1
  obtain ⟨α, hα, h1α, h2α⟩ : ∃ α ∈ aleph2In M.carrier, α₁ ⊆ α ∧ α₂ ⊆ α := by
    have ho := isLimitOrdinal_aleph2In (M := M.carrier) |>.1
    rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hα₁) (ho.mem hα₂) with h | rfl | h
    · exact ⟨_, hα₂, (ho.mem hα₂).isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨_, hα₂, fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨_, hα₁, fun _ h ↦ h, (ho.mem hα₁).isTransitive _ h⟩
  obtain ⟨β, hβ, hαβ, hΦ⟩ := hav α hα
  have hsβ : insert β β ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hβ
  have hd := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hsβ
  have hdk := csIter_subset_kappa S hd
  have hJ := csIter_generic_restrict S hd (ZFSet.mem_insert _ _) hdk hG
  obtain ⟨hK, L, hL, he⟩ := exists_split_restrict (S := S) hβ hd hJ
  have hHK := hαH β hβ (h1α.trans hαβ)
  have hbK := hαb β hβ (h2α.trans hαβ)
  rw [extend_congr (generic_upTo hG hβ) hK (Set.ext fun p ↦ ⟨fun h ↦ ⟨h.1,
    csIterP_mono S (trans aleph2In_mem hβ) (trans aleph2In_mem hsβ)
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) h.1, h.2⟩, fun h ↦ ⟨h.1, h.2.2⟩⟩)] at hHK hbK
  have hloc := laver_iteration hAll.proper hS _ (ZFSet.mem_insert _ _) _ hd hdk G hG
  have hle := restrict_extension_subset (S := S) (hd := hd) (hk := ZFSet.mem_insert _ _) hdk hG
  rw [he] at hloc hle
  obtain ⟨r, hr, hdom, hr'⟩ := hΦ hβ _ hK L hL
  obtain ⟨w, hw', hsl⟩ := Localizes.exists_slalom (L := M.carrier)
    (V := ((M.extend _ hK).extend _ hL).carrier) (W := (M.extend _ hG).carrier) hle hloc
  obtain ⟨hwM, hwf⟩ := mem_omegaFunsIn.mp hw'
  obtain ⟨hrN, hrf⟩ := mem_omegaFunsIn.mp hr
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hin : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    (subset_genericExtension _ hL.one_mem).trans hle
  refine ⟨r, mem_omegaFunsIn.mpr ⟨hle hrN, hrf⟩, hdom b (mem_omegaFunsIn.mpr ⟨hbK, hbf⟩),
    fun a ha g hg ↦ ?_⟩
  obtain ⟨A, hA, hAf, hAd, hsl⟩ := hsl r hr g hg
  obtain ⟨C, hC, hCs, ⟨i, hi, hi'⟩, h⟩ := hr' _
    (member_mem (hMK h1) hHK (hMK (trans h1 ha))) _ (hMK h1) (hsp a ha)
    A hA hAf hAd w (mem_omegaFunsIn.mpr ⟨hMK hwM, hwf⟩)
    fun n hn ↦ ⟨(hsl n hn).1, (hsl n hn).2.1⟩
  refine ⟨C, hin hC, hCs, ⟨i, hin hi, hi'⟩, fun x hx hxC ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := h x hx hxC
  exact ⟨m, hm, fun n hn hmn hgr hh ↦ h n hn hmn _
    (apply_mem_codomain (mem_omegaFunsIn.mp hg).2 hn) hh ((hsl n hn).2.2 hgr)⟩

/-- The Laver iterand avoids sparse hit relations. -/
theorem supplies_laver_addsHitAvoiding : Supplies (laverIterSpec M) AddsHitAvoiding :=
  supplies_laver.mono fun _ _ h ↦ h ▸ addsHitAvoiding_laver _

/-- **The Laver model avoids sparse hit relations.** -/
theorem hitAvoidanceIn_laver (hCH : CHIn M.carrier) (hG : IsGeneric (laverIterPoset M) G) :
    HitAvoidanceIn (M.extend (laverIterPoset M) hG).carrier :=
  hitAvoidanceIn_of_allLaver (S := laverIterSpec M) supplies_laver_hasLaverProperty.stage
    allPic_laver hCH (fun α hα ↦ ⟨α, hα, fun _ h ↦ h, fun hβ ↦
      supplies_laver_addsHitAvoiding.stage α hβ⟩) hG

end TopologyByExample.Forcing.LaverHits
