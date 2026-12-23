/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Spec
public import TopologyByExample.Forcing.PartitionForcing.NewPoint
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Width
import all TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Families of closed sets after the iteration

In the model obtained by the iteration, every family of `ℵ₁` closed sets such that each point
lies in only countably many of them, and such that all of them are nowhere dense in some perfect
set, omits a point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel

/-- Point-countable families of `ℵ₁` closed sets, nowhere dense in some perfect set, do not cover
Cantor space. -/
def Avoiding (W : Set ZFSet.{u}) [TransitiveModel W] : Prop :=
  ∀ R ∈ W, PointCountable W (aleph1In W) R → (∃ T, IsThin W (aleph1In W) R T) →
    ∃ y ∈ W, IsPoint y ∧ ∀ i ∈ aleph1In W, ¬RowBranch R i y

variable {M : CTM.{u}} {b : ZFSet.{u}} (hb : b ∈ M.carrier) {G : Set ZFSet.{u}}

/-- The part of a filter below the index `α`. -/
def upTo {S : CSIterSpec M (aleph2In M.carrier)} (α : ZFSet.{u}) (G : Set ZFSet.{u}) :
    Set ZFSet.{u} := {p | p ∈ csIterP M S α ∧ p ∈ G}

/-- The part of a generic filter below an index is generic for that stage. -/
theorem generic_upTo {S : CSIterSpec M (aleph2In M.carrier)}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) :
    IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hα)) (upTo (S := S) α G) :=
  csIter_generic_restrict S _ (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hα) hG

/-- The extension at an intermediate stage is contained in the final model. -/
theorem upTo_subset {S : CSIterSpec M (aleph2In M.carrier)}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) :
    (M.extend _ (generic_upTo hG hα)).carrier ⊆ (M.extend _ hG).carrier := by
  have h := (csIterInclEmbedding M S (ZFSet.mem_insert_of_mem _ hα)
    (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hα)).genericExtension_subset G
  rw [csIterInclEmbedding_preimage] at h
  exact h

/-- The final model contains an extension of the model at stage `α` by the iterand. -/
theorem exists_step {S : CSIterSpec M (aleph2In M.carrier)}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) :
    ∃ H, ∃ hH : IsGeneric ((csIterStageQ M S hα).eval (generic_upTo hG hα)) H,
      ((M.extend _ (generic_upTo hG hα)).extend _ hH).carrier ⊆ (M.extend _ hG).carrier := by
  have hs : insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hα
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hs
  have hJ := generic_upTo hG hs
  let s : CSIterSucc.Stage := ⟨M, _, S, α, hα, hi, _, hJ⟩
  have hk : s.K = upTo (S := S) α G := by
    refine Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
    exact csIterP_mono S s.index_mem (csIter_mem_M S hi) s.lo_subset h.1
  obtain ⟨H, hH, h, -⟩ := split_full s (generic_upTo hG hα) hk rfl
  exact ⟨H, hH, h ▸ upTo_subset hG hs⟩

/-- The extension at each stage of a proper iteration has the same `ω₁` as the ground model. -/
theorem iter_aleph1 {S : CSIterSpec M (aleph2In M.carrier)} (hS : CSIterAllProper M S)
    {α : ZFSet.{u}} (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {K : Set ZFSet.{u}} (hK : IsGeneric (csIterPoset M S hα) K) :
    aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
  proper_preserves_aleph1 M _ (csIter_isProper_of_shelahIH S hα
    (csIter_shelah_extension S hS hα)) hK

/-- A set of nodes of size at most `ℵ₁` in the final model is coded by a small set. -/
theorem exists_smallName (hCH : CHIn M.carrier) (hG : IsGeneric (iter M hb) G) {X Z : ZFSet.{u}}
    (hZ : Z ∈ M.carrier) (hZs : Z ⊆ Small M.carrier)
    (hZ1 : HasInjectionIn M.carrier Z (aleph1In M.carrier))
    (hX : X ∈ (M.extend _ hG).carrier) :
    ∃ E ∈ Small M.carrier, ∃ α ∈ aleph2In M.carrier, ∀ β ∈ aleph2In M.carrier, α ⊆ β →
      ∀ z ∈ Z, z ∈ X ↔ ∃ p ∈ upTo (S := spec M hb) β G, ZFSet.pair p z ∈ E := by
  let P := iter M hb
  have hP := P.P_mem
  have hcc := iter_cc M hb hCH
  have hPs := small_conditions (spec M hb) hcc (fun _ _ _ ↦ rfl) _ (ZFSet.mem_insert _ _)
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  obtain ⟨τ, hτ, hτn, rfl⟩ := hX
  obtain ⟨F, hF, -, hFv⟩ := ccc_nice_antichain_map M P hZ hτ hτn
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hZ (antichainsIn_mem P)).mp hF
  have hFn := isFunction_of_isFunc hFf
  have hFa {z} (hz : z ∈ Z) : ZFSet.pair z (apply F z) ∈ F :=
    pair_apply_mem hFn ((dom_eq_of_isFunc hFf).symm ▸ hz)
  have hanti {z} (hz : z ∈ Z) := (mem_antichainsIn P).mp (apply_mem_codomain hFf hz)
  let U := ZFSet.sUnion (ran F)
  have hU : U ∈ M.carrier := sUnion_mem (ran_mem hFM)
  have hUi {p} : p ∈ U ↔ ∃ z ∈ Z, p ∈ apply F z := by
    constructor
    · intro hp
      obtain ⟨A, hA, hp⟩ := ZFSet.mem_sUnion.mp hp
      obtain ⟨z, hz⟩ := mem_ran.mp hA
      exact ⟨z, (ZFSet.pair_mem_prod.mp (hFf.1 hz)).1, (apply_eq_of_mem hFn hz).symm ▸ hp⟩
    · exact fun ⟨z, hz, hp⟩ ↦ ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨z, hFa hz⟩, hp⟩
  have hUP : U ⊆ P.P := fun p hp ↦ by
    obtain ⟨z, hz, hp⟩ := hUi.mp hp
    exact (hanti hz).2.1 hp
  have hU1 : HasInjectionIn M.carrier U (aleph1In M.carrier) :=
    hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
      hZ hZ1 hFM hFn (dom_eq_of_isFunc hFf) fun z hz ↦ hcc _ (hanti hz).1 (hanti hz).2
  obtain ⟨α, hα, hUα⟩ := csIter_exists_stage_containing (spec M hb) hU hUP hU1
  let E := ZFSet.pairSep (fun p z ↦ ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ p ∈ A) U Z
  have hr := ran_mem hFM
  have hE : E ∈ M.carrier := pairSep_mem (by zfdef) hU hZ
  have hEi {p z} : ZFSet.pair p z ∈ E ↔ z ∈ Z ∧ p ∈ apply F z := by
    constructor
    · intro h
      obtain ⟨_, -, _, hz, he, A, -, hA, hp⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hz, (apply_eq_of_mem hFn hA).symm ▸ hp⟩
    · exact fun ⟨hz, hp⟩ ↦ ZFSet.mem_pairSep.mpr
        ⟨p, hUi.mpr ⟨z, hz, hp⟩, z, hz, rfl, _, mem_ran.mpr ⟨z, hFa hz⟩, hFa hz, hp⟩
  have hprod := prod_mem hU hZ
  have hEs : E ⊆ ZFSet.prod U Z := fun x hx ↦ by
    obtain ⟨p, hp, z, hz, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hz⟩
  refine ⟨E, small_of_subset hE (fun x hx ↦ ?_) ?_, α, hα, fun β hβ hαβ z hz ↦ ?_⟩
  · obtain ⟨p, hp, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hEs hx)
    exact small_pair (hPs (hUP hp)) (hZs hz)
  · exact hasInjectionIn_trans hE hprod h1 (hasInjectionIn_of_subset hE hEs)
      (hasInjectionIn_trans hprod (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hU hZ h1 h1 hU1 hZ1)
        (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
  · rw [hFv z hz G hG]
    constructor
    · rintro ⟨p, hp, hpG⟩
      exact ⟨p, ⟨csIterP_mono _ (trans h2 hα) (trans h2 hβ) hαβ (hUα (hUi.mpr ⟨z, hz, hp⟩)), hpG⟩,
        hEi.mpr ⟨hz, hp⟩⟩
    · rintro ⟨p, ⟨-, hpG⟩, hp⟩
      exact ⟨p, (hEi.mp hp).2, hpG⟩

/-- Point-countability passes to a smaller model with the same `ω₁`. -/
theorem PointCountable.down {N W : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel W]
    (hNW : N ⊆ W) (h1 : aleph1In W = aleph1In N) {R R' : ZFSet.{u}}
    (he : ∀ i ∈ aleph1In N, ∀ t ∈ rndBinSeqs.{u}, ZFSet.pair i t ∈ R' ↔ ZFSet.pair i t ∈ R)
    (h : PointCountable W (aleph1In W) R) : PointCountable N (aleph1In N) R' := by
  rw [h1] at h
  have hrow {i x} (hi : i ∈ aleph1In N) : RowBranch R' i x ↔ RowBranch R i x :=
    forall₂_congr fun t ht ↦ imp_congr_right fun _ ↦ he i hi t ht
  refine ⟨fun i hi t ht s hs hst hit ↦ (he i hi s hs).mpr
    (h.1 i hi t ht s hs hst ((he i hi t ht).mp hit)), fun x hx hxp ↦ ?_⟩
  obtain ⟨e, heW, hef, hcov⟩ := h.2 x (hNW hx) hxp
  obtain ⟨γ, hγ, hb⟩ := exists_countable_bound (N := W) (I := ZFSet.omega.{u}) omega_mem
    (hasInjectionIn_of_subset omega_mem fun _ h ↦ h) (R := fun n i ↦ ZFSet.pair n i ∈ e)
    (by zfdef) (fun n hn ↦ by
      obtain ⟨i, hi, -⟩ := hef.2 n hn
      exact ⟨i, h1 ▸ (ZFSet.pair_mem_prod.mp (hef.1 hi)).2, hi⟩)
  rw [h1] at hγ
  have h1N := aleph1In_mem (M := N)
  have hγN := trans h1N hγ
  have hs : insert γ γ ∈ aleph1In N := isLimitOrdinal_aleph1In.2.2 γ hγ
  obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn (insert_mem hγN hγN) omega_mem
    (ZFSet.mem_insert γ γ) (isCountableIn_of_mem_aleph1In hs)
  refine ⟨f, hf, ⟨fun z hz ↦ ?_, hff.2⟩, fun i hi hix ↦ ?_⟩
  · obtain ⟨n, hn, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive _ hs hi⟩
  · obtain ⟨n, hn, hni⟩ := hcov i hi ((hrow hi).mp hix)
    obtain ⟨j, hj, hnj⟩ := hb n hn
    obtain rfl := (isFunction_of_isFunc hef).2 _ _ _ hnj hni
    exact hfs j (ZFSet.mem_insert_of_mem _ hj)

/-- The iteration whose bookkeeping takes all small values arbitrarily late gives a model in which
point-countable families omit points. -/
theorem iter_avoiding (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (Small M.carrier) b)
    (hbs : ∀ x ∈ Small M.carrier, ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier,
      α ⊆ β ∧ ZFSet.pair β x ∈ b) (hG : IsGeneric (iter M hb) G) :
    Avoiding (M.extend _ hG).carrier := by
  intro R hR hc ⟨T, hT⟩
  let W := (M.extend _ hG).carrier
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have h1W : aleph1In W = aleph1In M.carrier :=
    iter_aleph1 (spec_proper M hb) (ZFSet.mem_insert _ _) hG
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hsub : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  have hBf : (finSeqs ZFSet.omega.{u}) ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hB1 : HasInjectionIn M.carrier rndBinSeqs.{u} (aleph1In M.carrier) :=
    hasInjectionIn_trans hB hBf h1 (hasInjectionIn_of_subset hB rndBinSeqs_subset_finSeqs)
      (hasInjectionIn_trans hBf omega_mem h1 isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset omega_mem hsub))
  have hBs : rndBinSeqs.{u} ⊆ Small M.carrier := fun t ht ↦ small_trans
    (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 omega_small)
    (rndBinSeqs_subset_finSeqs ht)
  have hZ := prod_mem h1 hB
  have hZ1 : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) rndBinSeqs.{u})
      (aleph1In M.carrier) :=
    hasInjectionIn_trans hZ (prod_mem h1 h1) h1 (hasInjectionIn_prod_map h1 hB h1 h1
      (hasInjectionIn_of_subset h1 fun _ h ↦ h) hB1)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)
  obtain ⟨E, hE, α, hα, hER⟩ := exists_smallName hb hCH hG hZ (fun z hz ↦ by
    obtain ⟨i, hi, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
    exact small_pair (ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi)) (hBs ht)) hZ1 hR
  obtain ⟨E', hE', α', hα', hET⟩ := exists_smallName hb hCH hG hB hBs hB1 hT.1.1
  obtain ⟨δ, hδ, hαδ, hαδ'⟩ : ∃ δ ∈ aleph2In M.carrier, α ⊆ δ ∧ α' ⊆ δ := by
    have ho := isOrdinal_aleph2In (M := M.carrier)
    rcases (ho.mem hα).mem_trichotomous (ho.mem hα') with h | rfl | h
    · exact ⟨α', hα', (ho.mem hα').isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨α, hα, fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨α, hα, fun _ h ↦ h, (ho.mem hα).isTransitive _ h⟩
  obtain ⟨β, hβ, hδβ, hbβ⟩ := hbs E hE δ hδ
  have hαβ : α ⊆ β := fun _ h ↦ hδβ (hαδ h)
  have hαβ' : α' ⊆ β := fun _ h ↦ hδβ (hαδ' h)
  have hβM : β ∈ M.carrier := trans h2 hβ
  have hK := generic_upTo hG hβ
  let P := csIterPoset M (spec M hb) (ZFSet.mem_insert_of_mem _ hβ)
  let K := upTo (S := spec M hb) β G
  let N := (M.extend P hK).carrier
  have hNW : N ⊆ W := upTo_subset hG hβ
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have h1N : aleph1In N = aleph1In M.carrier := iter_aleph1 (spec_proper M hb) _ hK
  have hen : entry b β = E := entry_eq (isFunction_of_isFunc hbf) hbβ
  have hgK {p} : p ∈ genericSet P K ↔ p ∈ K := mem_genericSet hK.subset
  let R' := family M P b β K
  have hR' : ∀ i ∈ aleph1In N, ∀ t ∈ rndBinSeqs.{u}, ZFSet.pair i t ∈ R' ↔
      ZFSet.pair i t ∈ R := fun i hi t ht ↦ by
    have hi' : i ∈ aleph1In M.carrier := h1N ▸ hi
    refine (pair_mem_decode hi' ht).trans ?_
    rw [hen, hER β hβ hαβ _ (ZFSet.pair_mem_prod.mpr ⟨hi', ht⟩)]
    exact exists_congr fun p ↦ and_congr_left fun _ ↦ hgK
  have hc' : PointCountable N (aleph1In N) R' := hc.down hNW (h1W.trans h1N.symm) hR'
  have hTN : T ∈ N := by
    have hE'N : E' ∈ N := hMN (trans small_mem hE')
    have hgN : genericSet P K ∈ N := genericSet_mem_genericExtension _ hK.toIsFilter
    have : T = ZFSet.sep (fun t ↦ ∃ p ∈ genericSet P K, ZFSet.pair p t ∈ E') rndBinSeqs.{u} := by
      ext t
      rw [ZFSet.mem_sep]
      constructor
      · intro ht
        obtain ⟨p, hp, h⟩ := (hET β hβ hαβ' t (hT.1.2.1 ht)).mp ht
        exact ⟨hT.1.2.1 ht, p, hgK.mpr hp, h⟩
      · rintro ⟨ht, p, hp, h⟩
        exact (hET β hβ hαβ' t ht).mpr ⟨p, hgK.mp hp, h⟩
    rw [this]
    exact sep_mem_of_definable (by zfdef) rndBinSeqs_mem
  have hT' : IsThin N (aleph1In N) R' T := by
    refine ⟨⟨hTN, hT.1.2⟩, fun i hi t ht ↦ ?_⟩
    obtain ⟨s, hs, hts, h⟩ := hT.2 i ((h1W.trans h1N.symm) ▸ hi) t ht
    exact ⟨s, hs, hts, fun h' ↦ h ((hR' i hi s (hT.1.2.1 hs)).mp h')⟩
  obtain ⟨H, hH, hsubW⟩ := exists_step hG hβ
  have hev := stage_eval M hb hβ hK
  revert hH
  rw [hev]
  intro hH hsubW
  rw [h1N] at hc' hT'
  obtain ⟨y, hy, hyp, hyn⟩ := exists_new_point (M.extend P hK) _ _ hc' hT' hH
  refine ⟨y, hsubW hy, hyp, fun i hi hr ↦ ?_⟩
  have hi' : i ∈ aleph1In M.carrier := h1W ▸ hi
  exact hyn i hi' fun t ht hty ↦ (hR' i (h1N.symm ▸ hi') t ht).mpr (hr t ht hty)

end TopologyByExample.Forcing.PartitionForcing
