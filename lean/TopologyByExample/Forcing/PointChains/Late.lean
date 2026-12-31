/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Avoid
import TopologyByExample.Forcing.FreePoints.FamilyNames
import TopologyByExample.Forcing.SymmetricSystems.Operations

/-!
# Small names valid at all sufficiently late stages

Given a small relation recording which conditions put each ground
element into the desired set, take the pairs of canonical names and
conditions from the first prefix where the relation gives the correct
answer. This is an ordinary name, still small, with the same value at
all later prefixes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel Iterand
open PartitionForcing (exists_smallName_of_small small_mem small_trans small_pair small_check)
open PartitionPromise (small_of_relation)
open SymmetricSystems (card_hered)

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {X Z : ZFSet.{u}}

/-- A single small name for a subset of a small ground set, valid at
all sufficiently late stages. -/
theorem exists_late_name (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (hZ : Z ∈ PartitionForcing.Small M.carrier)
    (hX : X ∈ (M.extend _ hG).carrier) (hXZ : X ⊆ Z) :
    ∃ τ ∈ PartitionForcing.Small M.carrier, ∃ α ∈ aleph2In M.carrier,
      ∀ β ∈ aleph2In M.carrier, α ⊆ β →
        IsName (csIterP M S β) τ ∧ val (upTo (S := S) β G) τ = X := by
  have hZM := trans small_mem hZ
  obtain ⟨E, hE, -, α, hα, hv⟩ := exists_smallName_of_small hcc hs hG hZM
    (fun _ hz ↦ small_trans hZ hz) (card_hered hZ) hX
  have hEM := trans small_mem hE
  have hαM := trans aleph2In_mem hα
  have hP := csIterP_mem S hαM
  have h0 := empty_mem M.carrier
  let τ := ZFSet.pairSep (fun t p ↦ ∃ z ∈ Z, t = check ∅ z ∧ ZFSet.pair p z ∈ E)
    (checkN Z) (csIterP M S α)
  have hτ : τ ∈ M.carrier :=
    pairSep_mem (by zfdef [definable2_check h0]) (checkN_mem hZM) hP
  have hm {a} (ha : a ∈ τ) : ∃ p ∈ csIterP M S α, ∃ z ∈ Z,
      a = ZFSet.pair (check ∅ z) p ∧ ZFSet.pair p z ∈ E := by
    obtain ⟨_, -, p, hp, rfl, z, hz, rfl, he⟩ := ZFSet.mem_pairSep.mp ha
    exact ⟨p, hp, z, hz, rfl, he⟩
  refine ⟨τ, small_of_relation hτ ?_ hE (R := fun x y ↦ ∃ p ∈ csIterP M S α, ∃ z ∈ Z,
    x = ZFSet.pair (check ∅ z) p ∧ y = ZFSet.pair p z) (by zfdef [definable2_check h0]) ?_ ?_,
    α, hα, fun β hβ hαβ ↦ ?_⟩
  · intro a ha
    obtain ⟨p, hp, z, hz, rfl, -⟩ := hm ha
    exact small_pair (small_check (small_trans hZ hz))
      (hs (csIterP_mono S hαM aleph2In_mem (isOrdinal_aleph2In.isTransitive _ hα) hp))
  · intro a ha
    obtain ⟨p, hp, z, hz, rfl, he⟩ := hm ha
    exact ⟨_, he, p, hp, z, hz, rfl, rfl⟩
  · rintro _ _ _ _ _ ⟨p, -, z, -, rfl, rfl⟩ ⟨q, -, w, -, rfl, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl
  have hle := csIterP_mono S hαM (trans aleph2In_mem hβ) hαβ
  have hβ₀ : ∅ ∈ csIterP M S β :=
    (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)).one_mem_P
  have hg₀ : ∅ ∈ upTo (S := S) β G := (generic_upTo hG hβ).one_mem
  refine ⟨isName_iff.mpr fun a ha ↦ ?_, ZFSet.ext fun x ↦ ?_⟩
  · obtain ⟨p, hp, z, -, rfl, -⟩ := hm ha
    exact ⟨_, p, rfl, hle hp, isName_check hβ₀ z⟩
  rw [mem_val]
  constructor
  · rintro ⟨t, p, h, hp, rfl⟩
    obtain ⟨q, hq, z, hz, he, hqz⟩ := hm h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [val_check hg₀]
    exact (hv α hα (fun _ h ↦ h) z hz).mpr ⟨_, ⟨hq, hp.2⟩, hqz⟩
  · intro hx
    obtain ⟨p, ⟨hp, hpg⟩, hpz⟩ := (hv α hα (fun _ h ↦ h) x (hXZ hx)).mp hx
    exact ⟨check ∅ x, p, pair_mem_pairSep.mpr ⟨mem_checkN.mpr ⟨x, hXZ hx, rfl⟩, hp,
      x, hXZ hx, rfl, hpz⟩, ⟨hle hp, hpg⟩, val_check hg₀ x⟩

end TopologyByExample.Forcing.ProperIteration
