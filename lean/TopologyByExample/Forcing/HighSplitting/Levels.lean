/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.HighSplitting.Family
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Small levels and distinct branches

Under the continuum hypothesis every level of the tree given by a relation has size at most `ℵ₁`.
For a generic relation distinct rows are distinct branches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- CH bounds all levels of the tree determined by a relation. -/
theorem smallLevels_of_ch (hch : CHIn M) {A R : ZFSet.{u}} (ha : A ∈ M) (hr : R ∈ M) :
    SmallLevels M A (aleph1In M) R := by
  intro β hβ
  have ht := TransitiveModel.trans (M := M)
  have hβM := ht aleph1In_mem hβ
  have hw := TransitiveModel.omega_mem (M := M)
  have hp := TransitiveModel.powersetIn_mem hβM
  have hi := hasInjectionIn_powersetIn_of_hasInjectionIn hβM hw
    (isCountableIn_of_mem_aleph1In hβ)
  refine ⟨_, hp, hasInjectionIn_trans hp (TransitiveModel.powersetIn_mem hw)
    aleph1In_mem hi hch, fun a h ↦ ?_⟩
  have hd : Definable1 M (fun i ↦ ZFSet.pair a i ∈ R) :=
    ((Delta0Pred.pair_mem_const ht TransitiveModel.nonempty hr 0 1).spec (ht ha h)).toDefinable
  exact ⟨ZFSet.sep _ β, (TransitiveModel.mem_powersetIn hβM).mpr
    ⟨TransitiveModel.sep_mem_of_definable hd hβM, ZFSet.sep_subset⟩,
    fun _ hi ↦ ⟨fun hs ↦ (ZFSet.mem_sep.mp hs).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hi, h⟩⟩⟩

private theorem fresh_level {A p : ZFSet.{u}} (ha : A ∈ M)
    (hp : p ∈ (addOmega1Poset M A ha).P) :
    ∃ i ∈ aleph1In M, ∀ a : ZFSet.{u}, ZFSet.pair a i ∉ dom p := by
  obtain ⟨hpM, hs, _, hc⟩ := (mem_addOmega1Poset_P ha).mp hp
  have ht := TransitiveModel.trans (M := M)
  have hm := dom_mem hpM
  have split (z) (hz : z ∈ dom p) :
      ∃ a ∈ A, ∃ i ∈ aleph1In M, z = ZFSet.pair a i := by
    obtain ⟨v, hv⟩ := mem_dom.mp hz
    exact ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hs hv)).1
  have hu := TransitiveModel.sUnion_mem hm
  have huc : IsCountableIn M (ZFSet.sUnion (dom p)) := by
    refine isCountableIn_sUnion_of_isCountableIn hm hc (fun z hz ↦ ?_)
    obtain ⟨a, hA, i, hi, rfl⟩ := split z hz
    exact isCountableIn_upair (TransitiveModel.singleton_mem (ht ha hA))
      (TransitiveModel.upair_mem (ht ha hA) (ht aleph1In_mem hi))
  have hc' : IsCountableIn M (ZFSet.sUnion (ZFSet.sUnion (dom p))) := by
    refine isCountableIn_sUnion_of_isCountableIn hu huc (fun u hu ↦ ?_)
    obtain ⟨z, hz, huz⟩ := ZFSet.mem_sUnion.mp hu
    obtain ⟨a, hA, i, hi, rfl⟩ := split z hz
    rcases ZFSet.mem_pair.mp huz with rfl | rfl
    · exact isCountableIn_singleton (ht ha hA)
    · exact isCountableIn_upair (ht ha hA) (ht aleph1In_mem hi)
  by_contra! h
  refine not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem
    (TransitiveModel.sUnion_mem hu) ?_ hc')
  intro i hi
  obtain ⟨a, h⟩ := h i hi
  exact snd_mem_sUnion_sUnion h

/-- Assign a bit at one fresh coordinate of a condition. -/
theorem insert_bit {A p z b : ZFSet.{u}} (ha : A ∈ M)
    (hp : p ∈ (addOmega1Poset M A ha).P) (hz : z ∈ ZFSet.prod A (aleph1In M))
    (hf : z ∉ dom p) (hb : b ∈ zfNat 2) :
    insert (ZFSet.pair z b) p ∈ (addOmega1Poset M A ha).P := by
  obtain ⟨hpM, hs, hn, hc⟩ := (mem_addOmega1Poset_P ha).mp hp
  have ht := TransitiveModel.trans (M := M)
  have hzm := ht (TransitiveModel.prod_mem ha aleph1In_mem) hz
  have hbm := ht (ht TransitiveModel.omega_mem (zfNat_mem_omega 2)) hb
  refine (mem_addOmega1Poset_P ha).mpr
    ⟨TransitiveModel.insert_mem (TransitiveModel.pair_mem hzm hbm) hpM,
      fun u hu ↦ ?_, ⟨fun u hu ↦ ?_, fun x y y' h h' ↦ ?_⟩, ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hu with rfl | h
    · exact ZFSet.pair_mem_prod.mpr ⟨hz, hb⟩
    exact hs h
  · rcases ZFSet.mem_insert_iff.mp hu with rfl | h
    · exact ⟨_, _, rfl⟩
    exact hn.1 _ h
  · rcases ZFSet.mem_insert_iff.mp h with h | h <;>
      rcases ZFSet.mem_insert_iff.mp h' with h' | h'
    · exact (ZFSet.pair_inj.mp (h.trans h'.symm)).2
    · exact (hf ((ZFSet.pair_inj.mp h).1 ▸ mem_dom.mpr ⟨_, h'⟩)).elim
    · exact (hf ((ZFSet.pair_inj.mp h').1 ▸ mem_dom.mpr ⟨_, h⟩)).elim
    exact hn.2 _ _ _ h h'
  · have he : dom (insert (ZFSet.pair z b) p) = insert z (dom p) := by
      ext x
      simp only [mem_dom, ZFSet.mem_insert_iff, ZFSet.pair_inj, exists_or]
      simp
    rw [he]
    exact isCountableIn_insert hzm (dom_mem hpM) hc

private theorem bit_definable {a : ZFSet.{u}} (ha : a ∈ M) (n : ℕ) :
    Definable2 M (fun i p ↦ ZFSet.pair (ZFSet.pair a i) (zfNat n) ∈ p) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have hnm := ht TransitiveModel.omega_mem (zfNat_mem_omega n)
  have hd := DefinablePred.ex
    (((Delta0Pred.isPair ht hn 0 2 1).spec ha).toDefinable.and
      ((Delta0Pred.pair_mem ht hn 1 0 3).spec hnm).toDefinable)
  refine hd.of_iff fun ρ hρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h,
    fun h ↦ ⟨_, TransitiveModel.pair_mem ha (hρ 0), rfl, h⟩⟩

/-- Distinct rows of the generic relation are different branches. -/
theorem separated_of_generic {A R : ZFSet.{u}} (ha : A ∈ M) {G : Set ZFSet.{u}}
    (hg : IsGeneric (addOmega1Poset M A ha) G)
    (hr : ∀ z ∈ ZFSet.prod A (aleph1In M), z ∈ R ↔
      ∃ p ∈ G, ZFSet.pair z (zfNat 1) ∈ p) : Separated A (aleph1In M) R := by
  intro a hA b hB he
  by_contra hne
  let P := addOmega1Poset M A ha
  let splits (p : ZFSet.{u}) := ∃ i ∈ aleph1In M,
    ZFSet.pair (ZFSet.pair a i) (zfNat 1) ∈ p ∧ ZFSet.pair (ZFSet.pair b i) (zfNat 0) ∈ p
  let D := ZFSet.sep splits P.P
  have ht := TransitiveModel.trans (M := M)
  have hdef : Definable1 M splits :=
    (DefinablePred.bex_const ht aleph1In_mem
      ((bit_definable (ht ha hA) 1).and (bit_definable (ht ha hB) 0))).of_iff fun _ _ ↦ by
        simp only [splits, envCons_zero, envCons_succ]
  have hd : D ∈ M := TransitiveModel.sep_mem_of_definable hdef P.P_mem
  have hD : P.IsDense D := by
    intro p hp
    obtain ⟨i, hi, hf⟩ := fresh_level ha hp
    let q := insert (ZFSet.pair (ZFSet.pair a i) (zfNat 1)) p
    have hq : q ∈ P.P := insert_bit ha hp (ZFSet.pair_mem_prod.mpr ⟨hA, hi⟩)
      (hf a) (zfNat_mem_iff.mpr (by decide))
    have hb : ZFSet.pair b i ∉ dom q := by
      intro h
      obtain ⟨v, hv⟩ := mem_dom.mp h
      rcases ZFSet.mem_insert_iff.mp hv with h | h
      · exact hne (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).1).1.symm
      exact hf b (mem_dom.mpr ⟨v, h⟩)
    have hw := insert_bit ha hq (ZFSet.pair_mem_prod.mpr ⟨hB, hi⟩)
      hb (zfNat_mem_iff.mpr (show 0 < 2 by decide))
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hw, i, hi,
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _), ZFSet.mem_insert _ _⟩,
      (addOmega1Poset_le_iff ha).mpr ⟨hw, hp, fun _ h ↦
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ h)⟩⟩
  obtain ⟨p, hpg, hpd⟩ := hg.meets_dense D hd hD
  obtain ⟨_, i, hi, h₁, h₀⟩ := ZFSet.mem_sep.mp hpd
  have haR := (hr _ (ZFSet.pair_mem_prod.mpr ⟨hA, hi⟩)).mpr ⟨p, hpg, h₁⟩
  obtain ⟨q, hqg, hq⟩ := (hr _ (ZFSet.pair_mem_prod.mpr ⟨hB, hi⟩)).mp ((he i hi).mp haR)
  obtain ⟨u, hu, hup, huq⟩ := hg.directed hpg hqg
  have fn := ((mem_addOmega1Poset_P ha).mp (hg.subset hu)).2.2.1
  exact Nat.one_ne_zero (zfNat_injective (fn.2 _ _ _
    (((addOmega1Poset_le_iff ha).mp huq).2.2 hq) (((addOmega1Poset_le_iff ha).mp hup).2.2 h₀)))

assert_standard_axioms smallLevels_of_ch
assert_standard_axioms separated_of_generic

end TopologyByExample.Forcing.Singular
