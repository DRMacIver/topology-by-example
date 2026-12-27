/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Hereditary
public import TopologyByExample.Forcing.PartitionForcing.NewPoint
public import TopologyByExample.Forcing.PartitionForcing.Spec
public import TopologyByExample.Forcing.ProperIteration.Stages
import TopologyByExample.Forcing.Iteration.Iterand.SmallNames
import TopologyByExample.Forcing.Souslin.Levels

/-!
# Families of closed sets after the iteration

Consider a countable support iteration of length `ω₂` with small conditions. If the forcings with
thin trees for all families of closed sets coded by small sets are used at arbitrarily late stages,
then in the last model every family of `ℵ₁` closed sets such that each point lies in only countably
many of them, and such that all of them are nowhere dense in some perfect set, omits a point. The
other iterands are arbitrary. In particular this holds for the iteration of the forcings with thin
trees alone.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel
open ProperIteration (upTo generic_upTo upTo_subset exists_step iter_aleph1 exists_stage_of_subset)

/-- Point-countable families of `ℵ₁` closed sets, nowhere dense in some perfect set, do not cover
Cantor space. -/
def Avoiding (W : Set ZFSet.{u}) [TransitiveModel W] : Prop :=
  ∀ R ∈ W, PointCountable W (aleph1In W) R → (∃ T, IsThin W (aleph1In W) R T) →
    ∃ y ∈ W, IsPoint y ∧ ∀ i ∈ aleph1In W, ¬RowBranch R i y

/-- The constant function with value `∅` is a point of Cantor space in each model. -/
theorem exists_point {N : Set ZFSet.{u}} [TransitiveModel N] : ∃ y, y ∈ N ∧ IsPoint y := by
  have hw := omega_mem (M := N)
  refine ⟨ZFSet.prod ZFSet.omega (zfNat 1), prod_mem hw (trans hw (zfNat_mem_omega 1)),
    fun z hz ↦ ?_, fun n hn ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_insert _ _⟩,
      fun y hy ↦ ?_⟩⟩
  · obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_insert_of_mem _ hy⟩
  · exact (ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp hy).2).resolve_right
      (ZFSet.notMem_empty y)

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

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {S : CSIterSpec M (aleph2In M.carrier)}

/-- In the last model each subset of a set of `ℵ₁` small sets of the ground model is given by a
small set of pairs and the generic filters of all late stages. -/
theorem exists_smallName_of_small
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ Small M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {X Z : ZFSet.{u}}
    (hZ : Z ∈ M.carrier) (hZs : Z ⊆ Small M.carrier)
    (hZ1 : HasInjectionIn M.carrier Z (aleph1In M.carrier))
    (hX : X ∈ (M.extend _ hG).carrier) :
    ∃ E ∈ Small M.carrier, (∅ ∉ E ∧ {∅} ∉ E) ∧
      ∃ α ∈ aleph2In M.carrier, ∀ β ∈ aleph2In M.carrier, α ⊆ β →
        ∀ z ∈ Z, z ∈ X ↔ ∃ p ∈ upTo (S := S) β G, ZFSet.pair p z ∈ E := by
  let P := csIterPoset M S (ZFSet.mem_insert _ _)
  have hP := P.P_mem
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
  obtain ⟨α, hα, hUα⟩ := csIter_exists_stage_containing S hU hUP hU1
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
  have hs {p z : ZFSet.{u}} : ({p} : ZFSet.{u}) ∈ ZFSet.pair p z := ZFSet.mem_pair.mpr (.inl rfl)
  refine ⟨E, small_of_subset hE (fun x hx ↦ ?_) ?_, ⟨fun h ↦ ?_, fun h ↦ ?_⟩, α, hα,
    fun β hβ hαβ z hz ↦ ?_⟩
  · obtain ⟨p, hp, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hEs hx)
    exact small_pair (hPs (hUP hp)) (hZs hz)
  · exact hasInjectionIn_trans hE hprod h1 (hasInjectionIn_of_subset hE hEs)
      (hasInjectionIn_trans hprod (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hU hZ h1 h1 hU1 hZ1)
        (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
  · obtain ⟨p, -, z, -, he⟩ := ZFSet.mem_prod.mp (hEs h)
    exact ZFSet.notMem_empty _ (he ▸ hs)
  · obtain ⟨p, -, z, -, he⟩ := ZFSet.mem_prod.mp (hEs h)
    have h' : ({p} : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := he ▸ hs
    exact ZFSet.notMem_empty _ (ZFSet.mem_singleton.mp h' ▸ ZFSet.mem_singleton.mpr rfl)
  · rw [hFv z hz G hG]
    constructor
    · rintro ⟨p, hp, hpG⟩
      exact ⟨p, ⟨csIterP_mono _ (trans h2 hα) (trans h2 hβ) hαβ (hUα (hUi.mpr ⟨z, hz, hp⟩)), hpG⟩,
        hEi.mpr ⟨hz, hp⟩⟩
    · rintro ⟨p, ⟨-, hpG⟩, hp⟩
      exact ⟨p, (hEi.mp hp).2, hpG⟩

/-- A point-countable family of closed sets with a thin tree in the last model has these properties
in the models of all late stages. -/
theorem exists_stage_of_isThin (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {R T : ZFSet.{u}}
    (hc : PointCountable (M.extend _ hG).carrier (aleph1In (M.extend _ hG).carrier) R)
    (hT : IsThin (M.extend _ hG).carrier (aleph1In (M.extend _ hG).carrier) R T) :
    ∃ α ∈ aleph2In M.carrier, ∀ β (hβ : β ∈ aleph2In M.carrier), α ⊆ β → ∀ R' : ZFSet.{u},
      (∀ i ∈ aleph1In M.carrier, ∀ t ∈ rndBinSeqs.{u},
        ZFSet.pair i t ∈ R' ↔ ZFSet.pair i t ∈ R) →
      PointCountable (M.extend _ (generic_upTo hG hβ)).carrier (aleph1In M.carrier) R' ∧
        IsThin (M.extend _ (generic_upTo hG hβ)).carrier (aleph1In M.carrier) R' T := by
  have h1W := iter_aleph1 hprop (ZFSet.mem_insert _ _) hG
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨α, hα, h⟩ := exists_stage_of_subset hcc hG rndBinSeqs_mem (hasInjectionIn_trans
    rndBinSeqs_mem hω aleph1In_mem isCountableIn_rndBinSeqs
      (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1))) hT.1.1 hT.1.2.1
  refine ⟨α, hα, fun β hβ hαβ R' hR ↦ ?_⟩
  have h1N := iter_aleph1 hprop (ZFSet.mem_insert_of_mem _ hβ) (generic_upTo hG hβ)
  refine ⟨h1N ▸ hc.down (upTo_subset hG hβ) (h1W.trans h1N.symm) (h1N.symm ▸ hR),
    ⟨h β hβ hαβ, hT.1.2⟩, fun i hi t ht ↦ ?_⟩
  obtain ⟨s, hs, hts, hn⟩ := hT.2 i (h1W.symm ▸ hi) t ht
  exact ⟨s, hs, hts, fun h' ↦ hn ((hR i hi s (hT.1.2.1 hs)).mp h')⟩

/-- **Bookkeeping for families of closed sets.** Let an iteration of length `ω₂` have small
conditions. Suppose that for each small set `c` there are arbitrarily late stages at which the
iterand adds a generic filter for the forcing with thin trees for the family coded by `c` and the
generic filter of the stage. Then point-countable families omit points in the last model. The
iterands are otherwise arbitrary. -/
theorem avoiding_of_thinPoset (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ Small M.carrier)
    (hst : ∀ c ∈ Small M.carrier, c ≠ ∅ → ∅ ∉ c → {∅} ∉ c → ∀ α ∈ aleph2In M.carrier,
      ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, α ⊆ β ∧
        ∀ K (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K)
          (h1 : aleph1In M.carrier ∈ (M.extend _ hK).carrier)
          (hR : decode (aleph1In M.carrier) c (genericSet (csIterPoset M S
            (ZFSet.mem_insert_of_mem _ hβ)) K) ∈ (M.extend _ hK).carrier) H
          (hH : IsGeneric ((csIterStageQ M S hβ).eval hK) H),
          ∃ H', ∃ hH' : IsGeneric (thinPoset (M.extend _ hK).carrier h1 hR) H',
            ((M.extend _ hK).extend _ hH').carrier ⊆ ((M.extend _ hK).extend _ hH).carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    Avoiding (M.extend _ hG).carrier := by
  intro R hR hc ⟨T, hT⟩
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have h1W := iter_aleph1 hprop (ZFSet.mem_insert _ _) hG
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  have hBs : rndBinSeqs.{u} ⊆ Small M.carrier := fun t ht ↦ small_trans
    (finSeqs_mem_heredCardLtIn h2 aleph2_regular omega_mem_aleph2 omega_small)
    (rndBinSeqs_subset_finSeqs ht)
  obtain ⟨c, hcs, ⟨h0, h0'⟩, α, hα, hcR⟩ := exists_smallName_of_small hcc hPs hG
    (prod_mem h1 hB) (fun z hz ↦ by
      obtain ⟨i, hi, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
      exact small_pair (ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi)) (hBs ht))
    (hasInjectionIn_trans (prod_mem h1 hB) (prod_mem h1 h1) h1 (hasInjectionIn_prod_map h1 hB h1 h1
      (hasInjectionIn_of_subset h1 fun _ h ↦ h) (hasInjectionIn_trans hB hω h1
        isCountableIn_rndBinSeqs (hasInjectionIn_of_subset hω hsub)))
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)) hR
  by_cases hne : c = ∅
  · -- the family is empty
    obtain ⟨y, hy, hyp⟩ := exists_point (N := (M.extend _ hG).carrier)
    refine ⟨y, hy, hyp, fun i hi hr ↦ ?_⟩
    obtain ⟨p, -, hp⟩ := (hcR α hα (fun _ h ↦ h) _ (ZFSet.pair_mem_prod.mpr
      ⟨h1W ▸ hi, empty_mem_rndBinSeqs⟩)).mp (hr ∅ empty_mem_rndBinSeqs (ZFSet.empty_subset _))
    exact ZFSet.notMem_empty _ (hne ▸ hp)
  obtain ⟨α', hα', hstage⟩ := exists_stage_of_isThin hprop hcc hG hc hT
  obtain ⟨δ, hδ, hαδ, hαδ'⟩ : ∃ δ ∈ aleph2In M.carrier, α ⊆ δ ∧ α' ⊆ δ := by
    have ho := isOrdinal_aleph2In (M := M.carrier)
    rcases (ho.mem hα).mem_trichotomous (ho.mem hα') with h | rfl | h
    · exact ⟨α', hα', (ho.mem hα').isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨α, hα, fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨α, hα, fun _ h ↦ h, (ho.mem hα).isTransitive _ h⟩
  obtain ⟨β, hβ, hδβ, htask⟩ := hst c hcs hne h0 h0' δ hδ
  have hK := generic_upTo hG hβ
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hRR (i) (hi : i ∈ aleph1In M.carrier) (t) (ht : t ∈ rndBinSeqs.{u}) :
      ZFSet.pair i t ∈ decode (aleph1In M.carrier) c
        (genericSet (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) (upTo (S := S) β G)) ↔
      ZFSet.pair i t ∈ R := by
    rw [pair_mem_decode hi ht, hcR β hβ (hαδ.trans hδβ) _ (ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩)]
    exact exists_congr fun p ↦ and_congr_left' (mem_genericSet hK.subset)
  obtain ⟨hc', hT'⟩ := hstage β hβ (hαδ'.trans hδβ) _ hRR
  obtain ⟨H, hH, hsubW⟩ := exists_step hG hβ
  have hR' := decode_mem (hMN h1) (hMN (trans small_mem hcs))
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨H', hH', hsubH⟩ := htask _ hK (hMN h1) hR' H hH
  obtain ⟨y, hy, hyp, hyn⟩ := exists_new_point _ _ hR' hc' hT' hH'
  refine ⟨y, hsubW (hsubH hy), hyp, fun i hi hr ↦ hyn i (h1W ▸ hi) fun t ht hty ↦ ?_⟩
  exact (hRR i (h1W ▸ hi) t ht).mpr (hr t ht hty)

variable {b : ZFSet.{u}} (hb : b ∈ M.carrier)

include hb in
/-- **Bookkeeping in mixed iterations.** Let the bookkeeping function take all small values
arbitrarily late. If an iteration with small conditions uses the forcing with thin trees at all
stages where the bookkeeping gives a nonempty set, then point-countable families omit points in the
last model. The other iterands are arbitrary. -/
theorem avoiding_of_stages (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ Small M.carrier)
    (hst : ∀ β (hβ : β ∈ aleph2In M.carrier), entry b β ≠ ∅ → ∀ K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K),
        (csIterStageQ M S hβ).eval hK = stagePoset M _ hK hb (trans aleph2In_mem hβ))
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (Small M.carrier) b)
    (hbs : ∀ x ∈ Small M.carrier, ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier,
      α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    Avoiding (M.extend _ hG).carrier := by
  refine avoiding_of_thinPoset hprop hcc hPs (fun c hc hne _ _ α hα ↦ ?_) hG
  obtain ⟨β, hβ, hαβ, hbβ⟩ := hbs c hc α hα
  obtain rfl := entry_eq (isFunction_of_isFunc hbf) hbβ
  refine ⟨β, hβ, hαβ, fun K hK _ _ ↦ ?_⟩
  rw [hst β hβ hne K hK]
  exact fun H hH ↦ ⟨H, hH, subset_rfl⟩

/-- The iteration whose bookkeeping takes all small values arbitrarily late gives a model in which
point-countable families omit points. -/
theorem iter_avoiding (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (Small M.carrier) b)
    (hbs : ∀ x ∈ Small M.carrier, ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier,
      α ⊆ β ∧ ZFSet.pair β x ∈ b) (hG : IsGeneric (iter M hb) G) :
    Avoiding (M.extend _ hG).carrier :=
  avoiding_of_stages hb (spec_proper M hb) (iter_cc M hb hCH)
    (Iterand.small_conditions_of_stage _ (iter_cc M hb hCH)
      (fun _ _ hc hs ↦ Iterand.small_niceName hc hs) _ (ZFSet.mem_insert _ _))
    (fun _ hβ _ _ hK ↦ stage_eval M hb hβ hK) hbf hbs hG

end TopologyByExample.Forcing.PartitionForcing
