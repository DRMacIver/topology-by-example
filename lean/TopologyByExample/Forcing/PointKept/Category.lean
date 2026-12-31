/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Supply
public import TopologyByExample.Forcing.RandomGuess.Uniformity
import TopologyByExample.Forcing.MeasuredModel.Family
import TopologyByExample.Forcing.PointKept.Choose

/-!
# A small covering by nowhere dense sets from narrow tests

Given a real `z` in the extension, use its blocks starting at `m` as singleton tests. A
ground point `x` avoiding the tests has initial segments which eventually disagree with
these blocks. This puts `z` in a nowhere dense set given by `x` and the starting index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionTight PPointLimit RandomGuess RandomGuess.IsGround
open CreatureQSet MeasuredModel MeasuredQSet Filter SuppliedRates

private theorem tree_of_covers {𝒱 𝒩 : Set (Set ℕ)} (h𝒱 : ArithClosed 𝒱) (h𝒩 : ArithClosed 𝒩)
    {x z : ℕ → Bool} (hx : Ar 𝒱 fun i ↦ x i = true) (hz : Ar 𝒩 fun i ↦ z i = true)
    (h : Covers 𝒩 Num.k x) :
    ∃ T : Set Str, (Ar 𝒱 fun s ↦ s ∈ T) ∧ (∀ s, ∃ t, s <+: t ∧ t ∉ T) ∧ ∀ k, seg z k ∈ T := by
  let S (m : ℕ) : Set Str := {(seg z (m + Num.k m)).drop m}
  have hS : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ S p.1 := by
    obtain ⟨E, hE, he⟩ : ∃ E : ℕ × Str → Prop, Ar 𝒩 E ∧
        ∀ m s, seg z (m + Num.k m) = s ↔ E (m, s) :=
      ⟨_, ar_seg_eq h𝒩 hz (l := fun m ↦ m + Num.k m) (by arith h𝒩 [Num.primrec_k']),
        fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒩 fun p : ℕ × Str ↦ ∃ s, E (p.1, s) ∧ p.2 = s.drop p.1 := by arith h𝒩 [hE]
    exact this.of_iff fun p ↦ by simp [S, ← he]
  obtain ⟨r, hr⟩ := eventually_atTop.mp (h.avoid h𝒩 (ar_isTest_of h𝒩 (ar_lengths h𝒩)) hS
    (narrow_two_pow 0) (by simp [S]) (.of_forall fun m ↦ by simp [S]))
  let T : Set Str := {s | ∀ m, r ≤ m → m + Num.k m ≤ s.length →
    seg x (Num.k m) ≠ (s.take (m + Num.k m)).drop m}
  refine ⟨T, ?_, fun s ↦ ?_, fun l m hm hl ↦ ?_⟩
  · obtain ⟨E, hE, he⟩ : ∃ E : ℕ × Str → Prop, Ar 𝒱 E ∧
        ∀ m s, seg x (Num.k m) = s ↔ E (m, s) :=
      ⟨_, ar_seg_eq h𝒱 hx (ar_lengths h𝒱), fun _ _ ↦ Iff.rfl⟩
    simp only [T, Set.mem_ofPred_eq, ne_eq, he]
    arith h𝒱 [hE, Num.primrec_k']
  · let u := s ++ List.replicate r false
    have hu : r ≤ u.length := by simp [u]
    refine ⟨u ++ seg x (Num.k u.length), ?_, fun ht ↦ ?_⟩
    · exact ⟨List.replicate r false ++ seg x (Num.k u.length), by simp [u, List.append_assoc]⟩
    have he : (u ++ seg x (Num.k u.length)).length = u.length + Num.k u.length := by simp
    refine ht u.length hu he.ge ?_
    rw [← he, List.take_length, List.drop_left]
  · rw [length_seg] at hl
    rw [FairBits.take_seg hl]
    exact hr m hm

/-- Ground points avoiding narrow tests over suitable submodels give a covering by
`ℵ₁` nowhere dense sets. -/
theorem meagreCovering_of_supplied {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {ι r : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}
    (h : IsGround V ι r U) (hVW : V ⊆ W) (h1 : aleph1In V = aleph1In W)
    (hs : SuppliedR W (systemsOf V U) (rates Num.k)) :
    MeagreCoveringEqAleph1In W := by
  apply meagreCoveringEqAleph1In_of_trees h hVW h1
  intro z hz
  have hZ : natSet.{u} {i | z i = true} ∈ W := natSet_mem hz
  obtain ⟨θ, hθ, hθr, hθ1, N, hN, hxN, _, ⟨δ, hδ, rfl⟩, -, -, hg⟩ :=
    hs _ (pair_mem hZ primSet_mem)
  have hm : Model W θ N := ⟨hθ, hθr, hθ1, hN⟩
  obtain ⟨hzN, hp⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hxN
  have ha : ArithModel W θ N := ⟨hm, hp⟩
  have hA := ha.arithClosed
  exact tree_of_covers arithClosed_reals hA (ar_mem (h.ptY_mem hδ))
    (show Ar (reals N) fun i ↦ z i = true from ar_mem (show {i | z i = true} ∈ reals N from hzN))
    ((goodR_iff_covers ha (ar_isTest_of hA (ar_lengths hA))).mp hg)

end TopologyByExample.Forcing.PointKept
