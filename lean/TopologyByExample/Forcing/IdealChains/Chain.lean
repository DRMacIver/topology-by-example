/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IdealChains.Run
public import TopologyByExample.Forcing.NoNewReals.ChainMaster
import TopologyByExample.Forcing.NoNewReals.TreeChain

/-!
# The order for directed ideals is proper over chains

Induct on the rank of the chain, allowing one external promise with room at the
initial condition. In a model in the chain, the induction hypothesis for its
predecessors serves in place of the density argument in a single step. The mask
for the external promise works throughout the construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees.IdealChains

open TransitiveModel PPointLimit TreePoset


variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {θ U A W p q K B T N F Y x S : ZFSet.{u}}

open NoNewReals (Gen IsChain pureDelta0_gen ChainProper)

private theorem gen_mono (h : Gen (idealConds V) N q) (hp : CondLe p q) :
    Gen (idealConds V) N p :=
  fun D hD hDs hd r hr hrp ↦ h D hD hDs hd r hr (hrp.trans hp)

/-- In a chain without a last member, the finite domain of any mask is an element
of some submodel arbitrarily far up the chain. -/
private theorem exists_above (hT : IsChain V θ T) (hP : ∀ N ∈ T, idealConds V ∈ N)
    (hno : ∀ N ∈ T, ∃ K ∈ T, N ∈ K) (hN : N ∈ T) (hB : Mask V (ZFSet.sUnion T) B) :
    ∃ K ∈ T, N ∈ K ∧ dom B ∈ K := by
  have aux (A : Set ZFSet.{u}) (hf : A.Finite) (hs : ∀ I ∈ A, I ∈ dom B) :
      ∃ K ∈ T, N ∈ K ∧ ∀ I ∈ A, I ∈ K := by
    induction A, hf using Set.Finite.induction_on with
    | empty =>
      obtain ⟨K, hK, hNK⟩ := hno _ hN
      exact ⟨K, hK, hNK, fun _ h ↦ h.elim⟩
    | @insert I A _ _ ih =>
      obtain ⟨K, hK, hNK, ha⟩ := ih fun _ h ↦ hs _ (Set.mem_insert_of_mem _ h)
      obtain ⟨a, hIa⟩ := mem_dom.mp (hs _ (Set.mem_insert I A))
      obtain ⟨L, hL, h⟩ := ZFSet.mem_sUnion.mp (hB.sub hIa)
      obtain ⟨J, hJ, hKJ, hLJ⟩ := hT.exists_common hno hK hL
      have hKJ' := hT.subset hK hJ hKJ
      refine ⟨J, hJ, hKJ' hNK, fun I' hi ↦ ?_⟩
      rcases Set.mem_insert_iff.mp hi with rfl | hi
      · exact hT.subset hL hJ hLJ ((hT.model _ hL).unpair h).1
      · exact hKJ' (ha _ hi)
  obtain ⟨K, hK, hNK, ha⟩ := aux _ hB.finite fun _ h ↦ h
  exact ⟨K, hK, hNK, (hT.model _ hK).finite_mem (hP _ hK) hB.finite ha⟩

/-- A simultaneous master preserving one further promise. -/
private theorem exists_master (hT : IsChain V θ T) (hP : ∀ N ∈ T, idealConds V ∈ N)
    (hp : ZFSet.pair x S ∈ idealConds V) (hpT : ∀ N ∈ T, ZFSet.pair x S ∈ N)
    (hFY : ZFSet.pair F Y ∈ promises V) (hh : Holds V x F Y) :
    ∃ b G, ZFSet.pair b G ∈ idealConds V ∧ CondLe (ZFSet.pair b G) (ZFSet.pair x S) ∧
      Holds V b F Y ∧ ∀ N ∈ T, Gen (idealConds V) N (ZFSet.pair b G) := by
  induction hρ : ZFSet.rank T using WellFoundedLT.induction generalizing T x S F Y with
  | ind ρ ih =>
  subst hρ
  have step {K U x S B} (hK : K ∈ T) (hKU : K ⊆ U) (hp : ZFSet.pair x S ∈ idealConds V)
      (hpK : ZFSet.pair x S ∈ K) (hb : Mask V U B) (hd : dom B ∈ K) :
      ∃ q ∈ idealConds V, q ∈ K ∧ CondLe q (ZFSet.pair x S) ∧ Avoids q (ZFSet.pair x S) B ∧
        ∀ L ∈ T, L ∈ K → ZFSet.pair x S ∈ L → Gen (idealConds V) L q := by
    have hm := hT.model K hK
    have hPK := hP K hK
    let T' := ZFSet.sep (fun L ↦ ZFSet.pair x S ∈ L) (T ∩ K)
    have ht {L} : L ∈ T' ↔ (L ∈ T ∧ L ∈ K) ∧ ZFSet.pair x S ∈ L := by
      rw [ZFSet.mem_sep, ZFSet.mem_inter]
    have hT'K : T' ∈ K := hm.sep (hT.coherent K hK) (PureDelta0.mem 1 0) [ZFSet.pair x S]
      (by simpa using hpK) fun _ _ ↦ Iff.rfl
    let D := ZFSet.sep (fun q ↦ ∀ L ∈ T', Gen (idealConds V) L q) (idealConds V)
    have hD : D ∈ K := hm.sep hPK (PureDelta0.ball 1 (pureDelta0_gen 3 0 1)) [T', idealConds V]
      (by simp [hT'K, hPK]) fun _ _ ↦ Iff.rfl
    have hT' : IsChain V θ T' := (hT.below hK).containing (trans idealConds_mem hp)
    obtain ⟨q, hqD, hqK, hle, ha⟩ := hb.step hm hKU hPK hd hp hpK hD fun Y hy hr ↦ by
      obtain ⟨b, G, hq, hle, hh, hg⟩ := ih _ (lt_of_le_of_lt (ZFSet.rank_mono
        fun _ hL ↦ (ht.mp hL).1.2) (ZFSet.rank_lt_of_mem hK)) hT'
        (fun L hL ↦ hP L (ht.mp hL).1.1) hp (fun L hL ↦ (ht.mp hL).2) hy hr rfl
      exact ⟨b, G, ZFSet.mem_sep.mpr ⟨hq, hg⟩, hle, hh⟩
    exact ⟨q, ZFSet.sep_subset hqD, hqK, hle, ha, fun L hL hLK hpL ↦
      (ZFSet.mem_sep.mp hqD).2 L (ht.mpr ⟨⟨hL, hLK⟩, hpL⟩)⟩
  by_cases hne : ∃ N, N ∈ T
  swap
  · exact ⟨x, S, hp, condLe_pair.mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩, hh,
      fun N hN ↦ (hne ⟨N, hN⟩).elim⟩
  by_cases hno : ∀ N ∈ T, ∃ K ∈ T, N ∈ K
  · have hsub {K} (hK : K ∈ T) : K ⊆ ZFSet.sUnion T :=
      fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨_, hK, h⟩
    have hU : Covered V (ZFSet.sUnion T) := by
      refine ⟨sUnion_mem hT.mem, isCountableIn_sUnion_of_isCountableIn hT.mem hT.countable
        fun N hN ↦ (hT.model N hN).elem.2.1, fun p hp ↦ ?_⟩
      obtain ⟨K, hK, h⟩ := ZFSet.mem_sUnion.mp hp
      exact ⟨θ, K, hT.model K hK, hP K hK, hsub hK, h⟩
    let A := ZFSet.sep (fun q ↦ ∀ K ∈ T, q ∈ K ∨ Gen (idealConds V) K q)
      (idealConds V ∩ ZFSet.sUnion T)
    have hA : A ∈ V := sep_mem_of_definable (((PureDelta0.ball 1 ((PureDelta0.mem 1 0).or
      (pureDelta0_gen 3 0 1))).toDefinable1 (M := V) [T, idealConds V]
        (by simp [hT.mem, idealConds_mem])).of_iff fun _ _ ↦ Iff.rfl)
      (inter_mem idealConds_mem hU.mem)
    have ha {q} : q ∈ A ↔ (q ∈ idealConds V ∧ q ∈ ZFSet.sUnion T) ∧
        ∀ K ∈ T, q ∈ K ∨ Gen (idealConds V) K q := by
      rw [ZFSet.mem_sep, ZFSet.mem_inter]
    obtain ⟨N, hN⟩ := hne
    obtain ⟨B, hB, hpr⟩ := exists_mask hU.mem hU.countable hp hFY hh
    obtain ⟨X, Z, hq, hX, hle, hav, hg⟩ := exists_limit hU hA
      (fun _ h ↦ (ha.mp h).1.1) (fun _ h ↦ (ha.mp h).1.2) hT.mem hT.countable
      (H := fun K q ↦ Gen (idealConds V) K q)
      (((pureDelta0_gen 2 0 1).toDefinable2 (M := V) [idealConds V]
        (by simp [idealConds_mem])).of_iff fun _ _ ↦ Iff.rfl)
      (fun K hK p hp C hc ↦ by
        obtain ⟨⟨hpc, hpu⟩, hpg⟩ := ha.mp hp
        obtain ⟨N, hN, hpN⟩ := ZFSet.mem_sUnion.mp hpu
        obtain ⟨J, hJ, hKJ, hNJ⟩ := hT.exists_common hno hK hN
        obtain ⟨L, hL, hJL, hd⟩ := exists_above hT hP hno hJ hc
        have hJL' := hT.subset hJ hL hJL
        obtain ⟨a, F, rfl⟩ := exists_of_mem_idealConds hpc
        obtain ⟨q, hqc, hqL, hqp, hqB, hqg⟩ := step hL (hsub hL) hpc
          (hJL' (hT.subset hN hJ hNJ hpN)) hc hd
        have hg (N) (hN : N ∈ T) (hNL : N ∈ L) : Gen (idealConds V) N q :=
          (hpg N hN).elim (hqg N hN hNL) fun h ↦ gen_mono h hqp
        refine ⟨q, ha.mpr ⟨⟨hqc, hsub hL hqL⟩, fun N hN ↦ ?_⟩, hqp, hqB, hg K hK (hJL' hKJ)⟩
        rcases hT.total N hN L hL with h | rfl | h
        exacts [.inr (hg N hN h), .inl hqL, .inl (hT.subset hL hN h hqL)])
      (ha.mpr ⟨⟨hp, hsub hN (hpT _ hN)⟩, fun K hK ↦ .inl (hpT K hK)⟩) hB
    refine ⟨X, Z, hq, hle, holds_of_protects hpr hFY hX (avoids_pair.mp hav), fun N hN ↦ ?_⟩
    obtain ⟨_, -, hle, h⟩ := hg N hN
    exact gen_mono h hle
  · push Not at hno
    obtain ⟨K, hK, hmax⟩ := hno
    have hm := hT.model K hK
    have hPK := hP K hK
    have hU := covered_of_model hm hPK
    obtain ⟨B, hB, hpr⟩ := exists_mask hU.mem hU.countable hp hFY hh
    obtain ⟨p, hpc, hpK, hpp, hpB, hpg⟩ := step hK (fun _ h ↦ h) hp (hpT K hK) hB
      (hB.dom_mem hm hPK)
    obtain ⟨a, F, rfl⟩ := exists_of_mem_idealConds hpc
    obtain ⟨X, Z, hq, hX, hle, hav, hg⟩ := exists_limit hU (inter_mem idealConds_mem hU.mem)
      (fun _ h ↦ (ZFSet.mem_inter.mp h).1) (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hU.mem
      hU.countable definable_meets (step_meets hm hPK) (ZFSet.mem_inter.mpr ⟨hpc, hpK⟩) hB
    refine ⟨X, Z, hq, hle.trans hpp, holds_of_protects hpr hFY hX (fun z hz hb ↦
      avoids_pair.mp hpB z (avoids_pair.mp hav z hz hb) hb), fun N hN ↦ ?_⟩
    rcases hT.total N hN K hK with h | rfl | h
    · exact gen_mono (hpg _ hN h (hpT _ hN)) hle
    · intro D hD hDs hd r hr hrq
      obtain ⟨q, hqA, hqq, hqD⟩ := hg D hD
      have hqD' := hqD (fun _ h ↦ hDs _ h) fun x hx ↦ by
        obtain ⟨d, h, hdx⟩ := hd x hx
        exact ⟨d, h, idealPoset_le_iff.mpr ⟨hDs d h, hx, hdx⟩⟩
      obtain ⟨x', S', rfl⟩ := exists_of_mem_idealConds hr
      exact ⟨q, hqD', (ZFSet.mem_inter.mp hqA).2, _, hr,
        condLe_pair.mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩, hrq.trans hqq⟩
    · exact (hmax N hN h).elim

/-- Simultaneous properness over coherent countable chains. -/
theorem chainProper : ChainProper (idealPoset V) := by
  constructor
  · intro p q h h'
    obtain ⟨hp, hq, h⟩ := idealPoset_le_iff.mp h
    obtain ⟨-, -, h'⟩ := idealPoset_le_iff.mp h'
    obtain ⟨a, F, rfl⟩ := exists_of_mem_idealConds hp
    obtain ⟨b, G, rfl⟩ := exists_of_mem_idealConds hq
    obtain ⟨h₁, h₂⟩ := condLe_pair.mp h
    obtain ⟨h₃, h₄⟩ := condLe_pair.mp h'
    rw [h₁.antisymm h₃, h₂.antisymm h₄]
  intro θ T p hT _ hP hp hpT
  obtain ⟨x, S, rfl⟩ := exists_of_mem_idealConds hp
  have hs : (∅ : ZFSet.{u}) ⊆ goods V := ZFSet.empty_subset _
  have ht : ZFSet.pair ∅ (ctbl V (points V)) ∈ promises V :=
    pair_mem_promises.mpr ⟨⟨hs, by simp⟩, ctbl_mem points_mem, fun _ h ↦ h⟩
  have hr : Holds V x ∅ (ctbl V (points V)) := by
    intro z hz
    refine ⟨z, ctbl_of_product hs (empty_mem V) hz, fun a ha ↦ ?_, .of_subset fun _ h ↦ h⟩
    obtain ⟨_, h, -⟩ := ZFSet.mem_prod.mp (ZFSet.mem_inter.mp ha).2
    exact (ZFSet.notMem_empty _ h).elim
  obtain ⟨b, G, hq, hle, -, hg⟩ := exists_master hT hP hp hpT ht hr
  refine ⟨_, idealPoset_le_iff.mpr ⟨hq, hp, hle⟩, fun N hN ↦ ⟨hq, fun D hD hDs hd r hr ↦ ?_⟩⟩
  obtain ⟨hrP, -, hrq⟩ := idealPoset_le_iff.mp hr
  obtain ⟨d, hdD, hdN, s, hsc, h₁, h₂⟩ := hg N hN D hD (fun _ h ↦ hDs h) (fun x hx ↦ by
    obtain ⟨d, hd, hdx⟩ := hd x hx
    exact ⟨d, hd, (idealPoset_le_iff.mp hdx).2.2⟩) r hrP hrq
  exact ⟨d, ZFSet.mem_inter.mpr ⟨hdD, hdN⟩, s, hsc, idealPoset_le_iff.mpr ⟨hsc, hrP, h₁⟩,
    idealPoset_le_iff.mpr ⟨hsc, hDs hdD, h₂⟩⟩

end TopologyByExample.Forcing.RandomTrees.IdealChains
