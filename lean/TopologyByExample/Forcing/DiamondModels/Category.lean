/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Rows.Preserved
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Unpredictable.Extend

/-!
# Functions of the ground model which meet dense sets of a later model

A countable support iteration of proper row preserving posets does not make the functions of the
ground model a meagre set: for countably many dense sets of finite sequences in the last model
there is a function in the ground model which meets all of them. This is the preservation of
families which catch rows, for the rows consisting of the extensions of a finite sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel PPointLimit IndexedRows
open LaverHitting.Successor (stage)
open RowHitting (MeetsAll)

section Ground

variable {V : Set ZFSet.{u}} [TransitiveModel V] {i D : ZFSet.{u}}

/-- The pairs of a finite sequence and the code of an extension. -/
private noncomputable def rows (i : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun s k ↦ ∃ t ∈ finSeqs ZFSet.omega, s ⊆ t ∧ ZFSet.pair t k ∈ i)
    (finSeqs ZFSet.omega) ZFSet.omega

/-- The sets of codes of initial segments of a function. -/
private noncomputable def branches (V : Set ZFSet.{u}) [TransitiveModel V] (i : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun b ↦ ∃ c ∈ powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega),
    ZFSet.IsFunc ZFSet.omega ZFSet.omega c ∧ ∀ k ∈ b, ∃ t ∈ finSeqs ZFSet.omega,
      ZFSet.pair t k ∈ i ∧ t ⊆ c) (powersetIn V ZFSet.omega)

private theorem mem_rows {s k : ZFSet.{u}} : ZFSet.pair s k ∈ rows i ↔ s ∈ finSeqs ZFSet.omega ∧
    k ∈ ZFSet.omega ∧ ∃ t ∈ finSeqs ZFSet.omega, s ⊆ t ∧ ZFSet.pair t k ∈ i := by
  rw [rows, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨s', hs, k', hk, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hs, hk, h⟩
  · exact fun ⟨hs, hk, h⟩ ↦ ⟨s, hs, k, hk, rfl, h⟩

private theorem rows_subset : rows i ⊆ ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega := fun z hz ↦ by
  obtain ⟨s, hs, k, hk, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hs, hk⟩

private theorem rows_mem (hi : i ∈ V) : rows i ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hF := finSeqs_mem_of_mem hw
  exact pairSep_mem (by zfdef) hF hw

private theorem branches_mem (hi : i ∈ V) : branches V i ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hF := finSeqs_mem_of_mem hw
  have hP := powersetIn_mem (prod_mem hw hw)
  have hQ := powersetIn_mem hw
  have hd : Definable1 V (ZFSet.IsFunc ZFSet.omega ZFSet.omega) := by zfdef
  exact sep_mem_of_definable (by zfdef [hd]) hQ

private theorem catches (hi : i ∈ V) :
    CatchesRows V ZFSet.omega (finSeqs ZFSet.omega) (rows i) (branches V i) := by
  intro D hD hDs
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hF := finSeqs_mem_of_mem hw
  let R (k s u : ZFSet.{u}) := s ⊆ u ∧ dom s ∈ dom u ∧ ∃ t ∈ finSeqs ZFSet.omega, s ⊆ t ∧ t ⊆ u ∧
    ∃ m ∈ ZFSet.omega, ZFSet.pair t m ∈ i ∧ ZFSet.pair k m ∈ D
  obtain ⟨f, hf, hff, -, hR⟩ := exists_sequence_of_definable hF empty_mem_finSeqs_omega
    (R := R) (by unfold R; zfdef) fun k hk s hs ↦ by
      obtain ⟨m, hm, hsm, hkm⟩ := hDs k hk s hs
      obtain ⟨-, -, t, ht, hst, htm⟩ := mem_rows.mp hsm
      have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_zero
      refine ⟨_, snoc_mem_finSeqs ht h0, hst.trans (subset_snoc _ _), ?_, t, ht, hst,
        subset_snoc _ _, m, hm, htm, hkm⟩
      rw [dom_snoc ht h0]
      have hdt := finSeqs_dom_mem_omega ht
      have hds := finSeqs_dom_mem_omega hs
      rcases (isOrdinal_omega.mem hds).mem_trichotomous (isOrdinal_omega.mem hdt) with h | h | h
      · exact ZFSet.mem_insert_of_mem _ h
      · exact h ▸ ZFSet.mem_insert _ _
      · obtain ⟨v, hv⟩ := mem_dom.mp h
        exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨v, hst hv⟩)).elim
  have hfA (n : ℕ) : apply f (zfNat n) ∈ finSeqs ZFSet.omega :=
    apply_mem_codomain hff (zfNat_mem_omega n)
  have hR' (n : ℕ) : R (zfNat n) (apply f (zfNat n)) (apply f (zfNat (n + 1))) :=
    hR _ (zfNat_mem_omega n)
  have hmono {m n : ℕ} (h : m ≤ n) : apply f (zfNat m) ⊆ apply f (zfNat n) := by
    induction h with
    | refl => exact fun _ h ↦ h
    | step _ ih => exact ih.trans (hR' _).1
  have hlen (n : ℕ) : zfNat n ⊆ dom (apply f (zfNat n)) := by
    induction n with
    | zero => exact fun z hz ↦ (ZFSet.notMem_empty z hz).elim
    | succ n ih =>
      intro z hz
      have ho := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hfA (n + 1)))
      rcases ZFSet.mem_insert_iff.mp (hz : z ∈ insert (zfNat n) (zfNat n)) with rfl | hz
      · have h1 := (isOrdinal_omega.mem (finSeqs_dom_mem_omega (hfA n)))
        rcases (isOrdinal_omega.mem (zfNat_mem_omega n)).mem_trichotomous h1 with h | h | h
        · exact ho.isTransitive.mem_trans h (hR' n).2.1
        · exact h ▸ (hR' n).2.1
        · exact (ZFSet.mem_irrefl _ (ih h)).elim
      · exact ho.isTransitive.mem_trans (ih hz) (hR' n).2.1
  let c := ZFSet.sUnion (ran f)
  have hmc {z : ZFSet.{u}} : z ∈ c ↔ ∃ n : ℕ, z ∈ apply f (zfNat n) := by
    rw [ZFSet.mem_sUnion]
    have hfn := isFunction_of_isFunc hff
    constructor
    · rintro ⟨s, hs, hz⟩
      obtain ⟨k, hk⟩ := mem_ran.mp hs
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hff.1 hk)).1
      exact ⟨n, (apply_eq_of_mem hfn hk).symm ▸ hz⟩
    · rintro ⟨n, hn⟩
      exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem hfn
        ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)⟩, hn⟩
  have hcM : c ∈ V := sUnion_mem (ran_mem hf)
  have hcf : ZFSet.IsFunc ZFSet.omega ZFSet.omega c := by
    have hfs (n : ℕ) := finSeqs_isFunc_dom (hfA n)
    refine ⟨fun z hz ↦ ?_, fun k hk ↦ ?_⟩
    · obtain ⟨n, hn⟩ := hmc.mp hz
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((hfs n).1 hn)
      exact ZFSet.pair_mem_prod.mpr
        ⟨isOrdinal_omega.isTransitive.mem_trans ha (finSeqs_dom_mem_omega (hfA n)), hb⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨v, hv⟩ := mem_dom.mp (hlen (n + 1) (ZFSet.mem_insert (zfNat n) (zfNat n)))
      refine ⟨v, hmc.mpr ⟨_, hv⟩, fun v' hv' ↦ ?_⟩
      obtain ⟨m, hm⟩ := hmc.mp hv'
      exact (isFunction_of_isFunc (hfs (max m (n + 1)))).2 _ _ _ (hmono (le_max_left _ _) hm)
        (hmono (le_max_right _ _) hv)
  let b := ZFSet.sep (fun k ↦ ∃ t ∈ finSeqs ZFSet.omega, ZFSet.pair t k ∈ i ∧ t ⊆ c) ZFSet.omega
  have hb : b ∈ V := sep_mem_of_definable (by zfdef) hw
  refine ⟨b, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hw).mpr ⟨hb, ZFSet.sep_subset⟩, c,
    (mem_powersetIn (prod_mem hw hw)).mpr ⟨hcM, hcf.1⟩, hcf, fun k hk ↦ (ZFSet.mem_sep.mp hk).2⟩,
    fun n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨-, -, t, ht, -, htu, m, hm, htm, hD⟩ := hR' n
  exact ⟨m, hm, hD, ZFSet.mem_sep.mpr ⟨hm, t, ht, htm, fun z hz ↦ hmc.mpr ⟨_, htu hz⟩⟩⟩

end Ground

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {G : Set ZFSet.{u}}

/-- The stage zero adds nothing. -/
private theorem carrier_zero (h0 : ∅ ∈ insert κ κ) {K : Set ZFSet.{u}}
    (hK : IsGeneric (P S h0) K) : (M.extend _ hK).carrier = M.carrier := by
  refine Set.Subset.antisymm ?_ (subset_genericExtension _ hK.one_mem)
  refine genericExtension_subset_of_mem _ hK.subset (fun _ h ↦ h) ?_
  have h1 (p : ZFSet.{u}) (hp : p ∈ (P S h0).P) : p = ∅ := by
    have h := ((mem_csIterP S h0).mp hp).2
    refine (ZFSet.eq_empty p).mpr fun z hz ↦ ?_
    obtain ⟨a, v, rfl⟩ := h.1.1 z hz
    exact ZFSet.notMem_empty a (h.2.1 (mem_dom.mpr ⟨v, hz⟩))
  have h2 : genericSet (P S h0) K = (P S h0).P := by
    ext p
    rw [mem_genericSet hK.subset]
    refine ⟨fun h ↦ hK.subset h, fun hp ↦ ?_⟩
    rw [h1 p hp, ← h1 _ (hK.subset hK.one_mem)]
    exact hK.one_mem
  exact h2 ▸ (P S h0).P_mem

/-- **The functions of the ground model meet countably many dense sets of the last model.** -/
theorem exists_ground_function (hproper : CSIterAllProper M S)
    (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      RowPreserving (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (P S (ZFSet.mem_insert κ κ)) G) {I D : ZFSet.{u}}
    (hI : I ∈ (M.extend _ hG).carrier) (hIc : IsCountableIn (M.extend _ hG).carrier I)
    (hD : D ∈ (M.extend _ hG).carrier) (hd : ∀ a ∈ I, ∀ s ∈ finSeqs ZFSet.omega,
      ∃ t ∈ finSeqs ZFSet.omega, ZFSet.pair a t ∈ D ∧ s ⊆ t) :
    ∃ c ∈ M.carrier, ZFSet.IsFunc ZFSet.omega ZFSet.omega c ∧
      ∀ a ∈ I, ∃ s ∈ finSeqs ZFSet.omega, ZFSet.pair a s ∈ D ∧ s ⊆ c := by
  have h0 : ∅ ∈ insert κ κ := Unpredictable.zero_mem S
  have hsub : (∅ : ZFSet.{u}) ⊆ κ := fun z hz ↦ (ZFSet.notMem_empty z hz).elim
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hA := finSeqs_mem_of_mem hw
  obtain ⟨i, hi, hii⟩ : IsCountableIn M.carrier (finSeqs ZFSet.omega) := isCountableIn_finSeqs_omega
  have hK := csIter_generic_restrict S h0 (ZFSet.mem_insert κ κ) hsub hG
  have he := carrier_zero h0 hK
  have hW : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hmap {s : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega) : ∃ k ∈ ZFSet.omega,
      ZFSet.pair s k ∈ i := by
    obtain ⟨k, hk, -⟩ := hii.1.2 s hs
    exact ⟨k, (ZFSet.pair_mem_prod.mp (hii.1.1 hk)).2, hk⟩
  have hcatch : CatchesRows (M.extend _ hG).carrier ZFSet.omega (finSeqs ZFSet.omega) (rows i)
      (branches M.carrier i) := by
    refine CatchesRows.preserved hproper hlim hrow h0 (ZFSet.mem_insert κ κ) hsub hA hG
      (he.symm ▸ rows_mem hi) ⟨rows_subset, fun s hs ↦ ?_⟩ (he.symm ▸ branches_mem hi)
      (he.symm ▸ catches hi)
    obtain ⟨k, hk, hsk⟩ := hmap hs
    exact ⟨k, hk, mem_rows.mpr ⟨hs, hk, s, hs, fun _ h ↦ h, hsk⟩⟩
  obtain ⟨j, hj, hji⟩ := hIc
  have hwW := hW hw
  have hAW := hW hA
  have hiW := hW hi
  let E := ZFSet.pairSep (fun n k ↦ ∀ a ∈ I, ZFSet.pair a n ∈ j →
    ∃ s ∈ finSeqs ZFSet.omega, ZFSet.pair a s ∈ D ∧ ZFSet.pair s k ∈ i) ZFSet.omega ZFSet.omega
  have hE : E ∈ (M.extend _ hG).carrier := pairSep_mem (by zfdef) hwW hwW
  have hinj {a a' n : ZFSet.{u}} (ha : a ∈ I) (ha' : a' ∈ I) (h : ZFSet.pair a n ∈ j)
      (h' : ZFSet.pair a' n ∈ j) : a = a' :=
    hji.2 _ ha _ ha' n (ZFSet.pair_mem_prod.mp (hji.1.1 h)).2 h h'
  obtain ⟨b, hb, hbm⟩ := hcatch E hE fun n hn s hs ↦ by
    by_cases h : ∃ a ∈ I, ZFSet.pair a n ∈ j
    · obtain ⟨a, ha, han⟩ := h
      obtain ⟨t, ht, htD, hst⟩ := hd a ha s hs
      obtain ⟨k, hk, htk⟩ := hmap ht
      exact ⟨k, hk, mem_rows.mpr ⟨hs, hk, t, ht, hst, htk⟩, ZFSet.mem_pairSep.mpr
        ⟨n, hn, k, hk, rfl, fun a' ha' h' ↦ ⟨t, ht, hinj ha ha' han h' ▸ htD, htk⟩⟩⟩
    · obtain ⟨k, hk, hsk⟩ := hmap hs
      exact ⟨k, hk, mem_rows.mpr ⟨hs, hk, s, hs, fun _ h ↦ h, hsk⟩, ZFSet.mem_pairSep.mpr
        ⟨n, hn, k, hk, rfl, fun a' ha' h' ↦ (h ⟨a', ha', h'⟩).elim⟩⟩
  obtain ⟨-, c, hc, hcf, hbc⟩ := ZFSet.mem_sep.mp hb
  refine ⟨c, ((mem_powersetIn (prod_mem hw hw)).mp hc).1, hcf, fun a ha ↦ ?_⟩
  obtain ⟨n, hn, -⟩ := hji.1.2 a ha
  obtain ⟨k, hk, hkE, hkb⟩ := hbm n (ZFSet.pair_mem_prod.mp (hji.1.1 hn)).2
  obtain ⟨n', -, k', -, he', h⟩ := ZFSet.mem_pairSep.mp hkE
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  obtain ⟨s, hs, hsD, hsk⟩ := h a ha hn
  obtain ⟨t, ht, htk, htc⟩ := hbc k hkb
  exact ⟨s, hs, hsD, hii.2 _ hs _ ht k hk hsk htk ▸ htc⟩


end TopologyByExample.Forcing.DiamondModels
