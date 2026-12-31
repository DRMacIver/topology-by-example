/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.BitNames
public import TopologyByExample.Forcing.RandomEscape.Fixed

/-!
# Singleton conditions prescribing a random bit

Each row of a constant tree name is empty or contains only the empty
condition. Thus the singleton conditions for the first bit are fixed
away from the changed coordinate and exchanged at that coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
The common tree measure was applied by Codex (OpenAI's AI model) under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel

/-- The chosen labels of the constant names for the bit trees of the iteration. -/
def BitSpec {M : CTM.{u}} (b : Book M) (I : ZFSet.{u}) : Prop :=
  ∀ i ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega, ∀ v ∈ zfNat 2,
    let ξ := apply I (ZFSet.pair i (ZFSet.pair n v))
    ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
      ZFSet.pair ξ (fsRndConstName (rndBitTree n v)) ∈ apply b.e i

/-- The singleton condition prescribing value `v` for the first bit at stage `i`. -/
def tag (I i v : ZFSet.{u}) : ZFSet.{u} :=
  {ZFSet.pair i (apply I (ZFSet.pair i (ZFSet.pair (zfNat 0) v)))}

variable {M : CTM.{u}} {b : Book M} {I α i v w : ZFSet.{u}}

/-- A tag is a condition at every stage containing its coordinate. -/
theorem tag_mem (h : BitSpec b I) (ha : Stage M α) (hi : i ∈ α) (hv : v ∈ zfNat 2) :
    tag I i v ∈ fsDomain M.carrier α := by
  let ξ := apply I (ZFSet.pair i (ZFSet.pair (zfNat 0) v))
  have hξ : ξ ∈ aleph1In M.carrier := (h i (ha.sub hi) _ (zfNat_mem_omega 0) v hv).1
  have him := trans ha.mem hi
  have hd : dom (tag I i v) = {i} := by
    ext j
    rw [mem_dom, ZFSet.mem_singleton]
    exact ⟨fun ⟨_, hj⟩ ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hj)).1,
      fun he ↦ ⟨ξ, ZFSet.mem_singleton.mpr (congrArg (fun j ↦ ZFSet.pair j ξ) he)⟩⟩
  refine (mem_fsDomain ha.mem).mpr ⟨singleton_mem (pair_mem him (trans aleph1In_mem hξ)),
    ?_, ⟨?_, ?_⟩, ?_⟩
  · intro z hz
    obtain rfl := ZFSet.mem_singleton.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hξ⟩
  · exact fun z hz ↦ ⟨i, ξ, ZFSet.mem_singleton.mp hz⟩
  · intro j x y hx hy
    exact (ZFSet.pair_inj.mp ((ZFSet.mem_singleton.mp hx).trans
      (ZFSet.mem_singleton.mp hy).symm)).2
  rw [hd]
  exact isFiniteIn_insert him (empty_mem M.carrier) isFiniteIn_empty

private theorem const_row {s A T p : ZFSet.{u}} (h : ZFSet.pair s A ∈ fsRndConstName T) :
    p ∈ A ↔ s ∈ T ∧ p = ∅ := by
  obtain ⟨_, t, _, ⟨ht, he⟩ | ⟨ht, he⟩⟩ := ZFSet.mem_sep.mp h
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    simp only [ZFSet.mem_singleton, ht, true_and]
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  simp only [ZFSet.notMem_empty, ht, false_and]

namespace Change

private theorem tag_moves (c : Change M) (h : BitSpec c.toBook I)
    (hi : i ∈ aleph2In M.carrier) (hv : v ∈ zfNat 2) (hw : w ∈ zfNat 2)
    (ht : ∀ s ∈ rndBinSeqs, s ∈ rndBitTree (zfNat 0) v →
      twist c.atStage i s ∈ rndBitTree (zfNat 0) w) :
    Moves c.e c.atStage flipGraph c.rel (tag I i v) (tag I i w) := by
  intro j x hx
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hx)
  obtain ⟨_, hv0, htv⟩ := h j hi _ (zfNat_mem_omega 0) v hv
  obtain ⟨_, hw0, htw⟩ := h j hi _ (zfNat_mem_omega 0) w hw
  have hf := isFunction_of_isFunc (c.stage j hi).2.2.1
  refine ⟨_, mem_ran.mpr ⟨j, ZFSet.mem_singleton.mpr rfl⟩, ZFSet.mem_singleton.mpr rfl,
    label_of_rows hi hv0 hw0 ?_⟩
  rw [apply_eq_of_mem hf htv, apply_eq_of_mem hf htw]
  intro s A hA t B hB hst p hp
  obtain ⟨hs, rfl⟩ := (const_row hA).mp hp
  have hs' := (ZFSet.mem_sep.mp hs).1
  refine ⟨∅, (const_row hB).mpr ⟨?_, rfl⟩, ?_⟩
  · rw [(relabel_iff hs').mp hst]
    exact ht s hs' hs
  have ha : Stage M c.atStage := ZFSet.mem_insert_of_mem _ c.index
  exact c.fixes_before ha (ZFSet.mem_irrefl _) (empty_mem_fsDomain ha.mem)

private theorem tag_links (c : Change M) (h : BitSpec c.toBook I)
    (hi : i ∈ aleph2In M.carrier) (hv : v ∈ zfNat 2) (hw : w ∈ zfNat 2)
    (ht : ∀ s ∈ rndBinSeqs, s ∈ rndBitTree (zfNat 0) v ↔
      twist c.atStage i s ∈ rndBitTree (zfNat 0) w) :
    c.Links (tag I i v) (tag I i w) := by
  have ha : Stage M (aleph2In M.carrier) := ZFSet.mem_insert _ _
  refine of_moves (tag_mem h ha hi hv) (tag_mem h ha hi hw)
    (c.tag_moves h hi hv hw fun s hs ↦ (ht s hs).mp) (c.tag_moves h hi hw hv ?_)
  intro s hs hs'
  apply (ht _ (twist_mem hs)).mpr
  rwa [twist_twist hs]

/-- Changing one coordinate fixes the bit conditions at every other coordinate. -/
theorem tag_fixed (c : Change M) (h : BitSpec c.toBook I)
    (hi : i ∈ aleph2In M.carrier) (hne : i ≠ c.atStage) (hv : v ∈ zfNat 2) :
    c.Links (tag I i v) (tag I i v) := by
  refine c.tag_links h hi hv hv ?_
  intro s _
  simp only [twist, hne, ↓reduceIte]

/-- At the changed coordinate the zero tag can be matched with the one tag. -/
theorem tag_flip (c : Change M) (h : BitSpec c.toBook I) :
    c.Links (tag I c.atStage (zfNat 0)) (tag I c.atStage (zfNat 1)) := by
  refine c.tag_links h c.index (mem_zfNat_two.mpr (.inl rfl)) (mem_zfNat_two.mpr (.inr rfl)) ?_
  intro s hs
  simpa only [twist, ↓reduceIte] using flip_bit hs (zfNat 0)

end Change

end TopologyByExample.Forcing.RandomEscape
