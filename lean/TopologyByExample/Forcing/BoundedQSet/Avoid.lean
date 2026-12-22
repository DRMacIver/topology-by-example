/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Iterate
public import TopologyByExample.Forcing.PartitionForcing.Avoid
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.NewPoint
import TopologyByExample.Forcing.PartitionForcing.Rows
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.PartitionForcing.Width
import all TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Internal.Selector

/-!
# Point-countable families in the iteration with two kinds of tasks

If the bookkeeping takes all small values arbitrarily late, then in the final model of the
iteration point-countable families of `ℵ₁` closed sets omit points. In particular Cantor space is
not a union of `ℵ₁` disjoint nonempty closed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing

variable {M : CTM.{u}} (D : Ground M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)
  {G : Set ZFSet.{u}}

/-- A set of nodes of size at most `ℵ₁` in the final model is coded by a small set. -/
theorem exists_smallName (hCH : CHIn M.carrier) (hG : IsGeneric (iter M D hb) G) {X Z : ZFSet.{u}}
    (hZ : Z ∈ M.carrier) (hZs : Z ⊆ PartitionForcing.Small M.carrier)
    (hZ1 : HasInjectionIn M.carrier Z (aleph1In M.carrier))
    (hX : X ∈ (M.extend _ hG).carrier) :
    ∃ E ∈ PartitionForcing.Small M.carrier, ∅ ∉ E ∧
      ∃ α ∈ aleph2In M.carrier, ∀ β ∈ aleph2In M.carrier, α ⊆ β →
      ∀ z ∈ Z, z ∈ X ↔ ∃ p ∈ upTo (S := spec M D hb) β G, ZFSet.pair p z ∈ E := by
  let P := iter M D hb
  have hP := P.P_mem
  have hcc := iter_cc M D hb hCH
  have hPs := small_conditions (spec M D hb) hcc (fun _ _ _ ↦ rfl) _ (ZFSet.mem_insert _ _)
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
  obtain ⟨α, hα, hUα⟩ := csIter_exists_stage_containing (spec M D hb) hU hUP hU1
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
  have hE0 : ∅ ∉ E := fun h0 ↦ by
    obtain ⟨p, -, z, -, h⟩ := ZFSet.mem_prod.mp (hEs h0)
    have : ({p} : ZFSet.{u}) ∈ ZFSet.pair p z := ZFSet.mem_pair.mpr (.inl rfl)
    exact ZFSet.notMem_empty _ (h ▸ this)
  refine ⟨E, small_of_subset hE (fun x hx ↦ ?_) ?_, hE0, α, hα, fun β hβ hαβ z hz ↦ ?_⟩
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

/-- The iteration whose bookkeeping takes all small values arbitrarily late gives a model in which
point-countable families omit points. -/
theorem iter_avoiding (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier,
      α ⊆ β ∧ ZFSet.pair β x ∈ b) (hG : IsGeneric (iter M D hb) G) :
    Avoiding (M.extend _ hG).carrier := by
  intro R hR hc ⟨T, hT⟩
  let W := (M.extend _ hG).carrier
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have h1W : aleph1In W = aleph1In M.carrier :=
    iter_aleph1 (spec_proper M D hb) (ZFSet.mem_insert _ _) hG
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hsub : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  have hBf : (finSeqs ZFSet.omega.{u}) ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hB1 : HasInjectionIn M.carrier rndBinSeqs.{u} (aleph1In M.carrier) :=
    hasInjectionIn_trans hB hBf h1 (hasInjectionIn_of_subset hB rndBinSeqs_subset_finSeqs)
      (hasInjectionIn_trans hBf omega_mem h1 isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset omega_mem hsub))
  have hBs : rndBinSeqs.{u} ⊆ PartitionForcing.Small M.carrier := fun t ht ↦ small_trans
    (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 omega_small)
    (rndBinSeqs_subset_finSeqs ht)
  have hZ := prod_mem h1 hB
  have hZ1 : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) rndBinSeqs.{u})
      (aleph1In M.carrier) :=
    hasInjectionIn_trans hZ (prod_mem h1 h1) h1 (hasInjectionIn_prod_map h1 hB h1 h1
      (hasInjectionIn_of_subset h1 fun _ h ↦ h) hB1)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)
  obtain ⟨E, hE, hE0, α, hα, hER⟩ := exists_smallName D hb hCH hG hZ (fun z hz ↦ by
    obtain ⟨i, hi, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
    exact small_pair (ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi)) (hBs ht)) hZ1 hR
  obtain ⟨E', hE', -, α', hα', hET⟩ := exists_smallName D hb hCH hG hB hBs hB1 hT.1.1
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
  let P := csIterPoset M (spec M D hb) (ZFSet.mem_insert_of_mem _ hβ)
  let K := upTo (S := spec M D hb) β G
  let N := (M.extend P hK).carrier
  have hNW : N ⊆ W := upTo_subset hG hβ
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have h1N : aleph1In N = aleph1In M.carrier := iter_aleph1 (spec_proper M D hb) _ hK
  have hen : entry b β = E := entry_eq (isFunction_of_isFunc hbf) hbβ
  have hgK {p} : p ∈ genericSet P K ↔ p ∈ K := mem_genericSet hK.subset
  let R' := decode (aleph1In M.carrier) (entry b β) (genericSet P K)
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
  have hev := (stage_eval M D hb hβ hK).trans (mixPoset_thin (hen.symm ▸ hE0))
  revert hH
  rw [hev]
  intro hH hsubW
  rw [h1N] at hc' hT'
  obtain ⟨y, hy, hyp, hyn⟩ := exists_new_point (M.extend P hK) _ _ hc' hT' hH
  refine ⟨y, hsubW hy, hyp, fun i hi hr ↦ ?_⟩
  have hi' : i ∈ aleph1In M.carrier := h1W ▸ hi
  exact hyn i hi' fun t ht hty ↦ (hR' i (h1N.symm ▸ hi') t ht).mpr (hr t ht hty)

/-- Cantor space has no partition into `ℵ₁` closed sets if point-countable families omit points. -/
theorem not_closedPartitionIn_of_avoiding {W : Set ZFSet.{u}} [TransitiveModel W]
    (h : Avoiding W) : ¬ClosedPartitionIn W := by
  intro hP
  obtain ⟨R, T, hRT⟩ := exists_partitions hP
  have h1 := aleph1In_mem (M := W)
  have hB := rndBinSeqs_mem (M := W)
  have hR := hRT.mem
  let R' := ZFSet.pairSep (fun i t ↦ ∀ s ∈ rndBinSeqs.{u}, s ⊆ t → ZFSet.pair i s ∈ R)
    (aleph1In W) rndBinSeqs.{u}
  have hR' : R' ∈ W := pairSep_mem (by zfdef) h1 hB
  have hRi {i t} : ZFSet.pair i t ∈ R' ↔ i ∈ aleph1In W ∧ t ∈ rndBinSeqs.{u} ∧
      ∀ s ∈ rndBinSeqs.{u}, s ⊆ t → ZFSet.pair i s ∈ R := by
    constructor
    · intro h
      obtain ⟨_, hi, _, ht, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hi, ht, h⟩
    · exact fun ⟨hi, ht, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨i, hi, t, ht, rfl, h⟩
  have hrow {i x} (h : RowBranch R' i x) : RowBranch R i x := fun t ht htx ↦
    (hRi.mp (h t ht htx)).2.2 t ht fun _ h ↦ h
  have hrow' {i x} (hi : i ∈ aleph1In W) (h : RowBranch R i x) : RowBranch R' i x :=
    fun t ht htx ↦ hRi.mpr ⟨hi, ht, fun s hs hst ↦ h s hs fun _ hz ↦ htx (hst hz)⟩
  have hpc : PointCountable W (aleph1In W) R' := by
    refine ⟨fun i hi t ht s hs hst hit ↦ ?_, fun x hx hxp ↦ ?_⟩
    · exact hRi.mpr ⟨hi, hs, fun r hr hrs ↦ (hRi.mp hit).2.2 r hr fun _ hz ↦ hst (hrs hz)⟩
    · obtain ⟨i, hi, hix⟩ := hRT.cover x hx hxp
      refine ⟨ZFSet.prod ZFSet.omega {i}, prod_mem omega_mem (singleton_mem (trans h1 hi)),
        ⟨fun z hz ↦ ?_, fun n hn ↦ ⟨i, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
          fun k hk ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hk).2⟩⟩, fun k _ hk ↦ ?_⟩
      · obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hk ▸ hi⟩
      · obtain rfl := hRT.uniq x hx hxp _ _ hix (hrow hk)
        exact ⟨∅, ZFSet.omega_zero, ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.omega_zero, ZFSet.mem_singleton.mpr rfl⟩⟩
  obtain ⟨y, hy, hyp, hn⟩ := h R' hR' hpc ⟨T, hRT.thin.1, fun i hi t ht ↦ by
    obtain ⟨s, hs, hts, hsR⟩ := hRT.thin.2 i hi t ht
    exact ⟨s, hs, hts, fun h ↦ hsR ((hRi.mp h).2.2 s (hRi.mp h).2.1 fun _ h ↦ h)⟩⟩
  obtain ⟨i, hi, hiy⟩ := hRT.cover y hy hyp
  exact hn i hi (hrow' hi hiy)

end TopologyByExample.Forcing.BoundedQSet
