/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.BlockColours
public import TopologyByExample.Forcing.Internal.Reals.BlockPartition
public import TopologyByExample.Forcing.Internal.Reals.SlowReals
import TopologyByExample.Forcing.BorelConjecture.CodedFunctions
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A slow real with long blocks for many bounds

Colour each interval of a partition by its index in the splitting set. This gives
long intervals of both colours for every member of the prescribed small family.
Our partition also makes the resulting binary sequence change slowly enough for
the single bound that we want to defeat on the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Mp

open TransitiveModel BorelIn

variable {M : Set ZFSet.{u}} [TransitiveModel M]
variable {L h c x I T f : ZFSet.{u}}

private def Coloured (L c x : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, apply L i ⊆ m → m ∈ apply L (insert i i) →
    (apply x m = zfNat 1 ↔ i ∈ c)

private theorem exists_coloured (hL : L ∈ omegaFunsIn M) (hp : IsBlockPartition L h)
    (hc : c ∈ powersetIn M ZFSet.omega) : ∃ x ∈ cantorRealsIn M, Coloured L c x := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h2 := trans hw (zfNat_mem_omega 2)
  have hcM := ((mem_powersetIn hw).mp hc).1
  have hLM := (mem_omegaFunsIn.mp hL).1
  let P := fun m ↦ ∃ i ∈ ZFSet.omega, i ∈ c ∧ apply L i ⊆ m ∧ m ∈ apply L (insert i i)
  obtain ⟨x, hx, hxf, hx'⟩ := exists_selector_of_definable hw h2
    (P := fun m b ↦ b = zfNat 1 ↔ P m) (by unfold P; zfdef) fun m hm ↦ by
      by_cases h : P m
      · exact ⟨_, zfNat_one_mem_two, iff_of_true rfl h⟩
      · exact ⟨_, zero_mem_two, iff_of_false
          (fun he ↦ Nat.zero_ne_one (zfNat_injective (show zfNat.{u} 0 = zfNat 1 from he))) h⟩
  refine ⟨x, mem_cantorRealsIn.mpr ⟨hx, hxf⟩, fun i hi m hm him hmi ↦
    (hx' m hm).trans ⟨?_, fun h ↦ ⟨i, hi, h, him, hmi⟩⟩⟩
  rintro ⟨j, hj, hjc, hjm, hmj⟩
  obtain rfl := hp.unique hL hi hj hm him hmi hjm hmj
  exact hjc

private theorem bit_eq {a b : ZFSet.{u}} (ha : a ∈ zfNat 2) (hb : b ∈ zfNat 2)
    (h : a = zfNat 1 ↔ b = zfNat 1) : a = b := by
  by_cases he : a = zfNat 1
  · exact he.trans (h.mp he).symm
  exact ((mem_zfNat_two_iff.mp ha).resolve_right he).trans
    ((mem_zfNat_two_iff.mp hb).resolve_right (he ∘ h.mpr)).symm

private theorem slow_of_coloured (hL : L ∈ omegaFunsIn M) (hp : IsBlockPartition L h)
    (hx : x ∈ cantorRealsIn M) (hc : Coloured L c x) : Slow x h := by
  obtain ⟨l, rfl, -⟩ := exists_code_in hL
  have h0 : l 0 = 0 := zfNat_injective.{u} ((apply_code l 0).symm.trans hp.1)
  have hbit {n} (hn : n ∈ ZFSet.omega) := apply_mem_codomain (mem_cantorRealsIn.mp hx).2 hn
  rintro n hn k hk hbound j hj i hi hni ⟨hij, hjk⟩
  have hjw := isOrdinal_omega.isTransitive _ hk hj
  have hiw := isOrdinal_omega.isTransitive _ hjw hi
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjw
  obtain ⟨r, hr, hr'⟩ := exists_block h0 hp.strict j
  have hrw := zfNat_mem_omega.{u} r
  have hl : apply (code l) (zfNat r) ⊆ zfNat.{u} j := by
    rw [apply_code, zfNat_subset_iff]
    exact hr
  have hl' : zfNat j ∈ apply (BorelIn.code.{u} l) (zfNat (r + 1)) := by
    rw [apply_code, zfNat_mem_iff]
    exact hr'
  have hbj := hc _ hrw _ hjw hl hl'
  have hlo := isOrdinal_omega.mem (apply_mem_codomain (isFunc_code l) (ZFSet.omega_succ hrw))
  have hor := isOrdinal_omega.mem (apply_mem_codomain (isFunc_code l) hrw)
  rcases (isOrdinal_omega.mem hiw).mem_or_subset hor with hir | hri
  · have hy := (hp.2 _ hrw).2 n hn (hni.trans (hor.isTransitive _ hir))
    have hk' := hlo.isTransitive _ hy hbound
    have hbk := hc _ hrw _ hk (hl.trans ((isOrdinal_omega.mem hk).isTransitive _ hj)) hk'
    exact hjk (bit_eq (hbit hjw) (hbit hk) (hbj.trans hbk.symm))
  · have hbi := hc _ hrw _ hiw hri (hlo.isTransitive _ hl' hi)
    exact hij (bit_eq (hbit hiw) (hbit hjw) (hbi.trans hbj.symm))

private theorem long_of_coloured (hL : L ∈ omegaFunsIn M) (hp : IsBlockPartition L h)
    (hx : x ∈ cantorRealsIn M) (hc : Coloured L c x)
    (hfit : ∀ b ∈ zfNat.{u} 2, ∀ k ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega,
      k ⊆ i ∧ Fits L f i ∧ (b = zfNat 1 ↔ i ∈ c)) : LongBlocks x f := by
  intro b hb m hm
  obtain ⟨i, hi, hmi, hfit, hbi⟩ := hfit b hb m hm
  have hLf := (mem_omegaFunsIn.mp hL).2
  have hn := apply_mem_codomain hLf hi
  have hle : i ⊆ apply L i := by
    obtain ⟨l, rfl, -⟩ := exists_code_in hL
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    rw [apply_code, zfNat_subset_iff]
    exact hp.strict.id_le i
  have he (k) (hk : k ∈ apply L (insert i i)) (hle : apply L i ⊆ k) : apply x k = b := by
    have hkw := isOrdinal_omega.isTransitive _ (apply_mem_codomain hLf (ZFSet.omega_succ hi)) hk
    exact bit_eq (apply_mem_codomain (mem_cantorRealsIn.mp hx).2 hkw) hb
      ((hc i hi k hkw hle hk).trans hbi.symm)
  exact ⟨_, hn, hmi.trans hle, he _ (hp.2 _ hi).1 (fun _ h ↦ h), fun k hk ↦ he k (hfit hk)⟩

/-- The model contains a single real changing slowly for `h`, with long constant
blocks of both colours for every bound in a small family. -/
theorem exists_slow_for_family (hd : ¬ DominatingLe M I)
    (hr : ¬ ReapingLe M (ZFSet.prod I ZFSet.omega)) (hI : I ∈ M) (hT : T ∈ M)
    (hTf : ZFSet.IsFunc I (omegaFunsIn M) T) (hh : h ∈ omegaFunsIn M) :
    ∃ x ∈ cantorRealsIn M, Slow x h ∧ ∀ ξ ∈ I, LongBlocks x (apply T ξ) := by
  obtain ⟨L, hL, hp, hfit⟩ := exists_partition hd hI hT hTf hh
  have hLM := (mem_omegaFunsIn.mp hL).1
  obtain ⟨c, hc, hc'⟩ := exists_two_colours hr hI
    (P := fun ξ i ↦ Fits L (apply T ξ) i) (by unfold Fits; zfdef) hfit
  obtain ⟨x, hx, hcx⟩ := exists_coloured hL hp hc
  exact ⟨x, hx, slow_of_coloured hL hp hx hcx,
    fun ξ hξ ↦ long_of_coloured hL hp hx hcx (hc' ξ hξ)⟩

end TopologyByExample.Forcing.Internal.Mp
