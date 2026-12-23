/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Permutations

/-!
# The nontrivial automorphism given by the tower

The iteration of tower forcings adds a coherent tower of permutations. For each function `g` of an
earlier stage, the next permutation `f` satisfies `g (f i) < i` for infinitely many `i`. So the last
model contains a nontrivial automorphism of the sets of natural numbers modulo finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel IndependentSplitting PartitionTight

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {G : Set ZFSet.{u}} {β : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- **The next permutation escapes.** For each function `g` of the stage `β + 1`, the permutation
`f` added next satisfies `g (f i) < i` for infinitely many `i`. -/
theorem exists_small (ok : D.Ok N.carrier) (ht : IsTower D B) (hβ : β ∈ aleph2In N.carrier)
    {g : ℕ → ℕ}
    (hg : {n : ℕ | g n.unpair.1 = n.unpair.2} ∈ reals (St hG (B.index_succ hβ))) (m : ℕ) :
    ∃ i, m ≤ i ∧ ∃ y, tow D G (insert β β) i y ∧ g y < i := by
  have hA := arithClosed_reals (V := St hG (B.index_succ hβ))
  obtain ⟨Q, hQ, hQg⟩ := exists_ar_pair hA (R := fun i j ↦ g i = j) hg
  obtain ⟨f, hf⟩ := exists_perm ok ht hG hβ
  obtain ⟨l, ⟨p, hpl, hmp, z, hz, hzp⟩, -, hl⟩ := exists_stem hG ok ht hβ
    (R := fun l ↦ ∃ p : ℕ × ℕ, p ∈ l ∧ m ≤ p.1 ∧ ∃ z : ℕ, Q (p.2, z) ∧ z < p.1)
    (by arith hA [hQ]) m fun n _ hn _ ↦ by
      refine ⟨Set.univ, Set.infinite_univ, fun j ↦ g (f j), fun C l i j y _ _ h3 h4 _ h6 _ h8 h9 _ ↦
        ⟨(i, y), h8, by omega, g y, (hQg _ _).mpr rfl, ?_⟩⟩
      rwa [← (hf j y).mp h9]
  exact ⟨p.1, hmp, p.2, hl _ _ hpl, (hQg _ _).mp hz ▸ hzp⟩

/-- **The iteration of tower forcings gives a coherent tower of permutations.** -/
theorem exists_permTower (ok : D.Ok N.carrier) (hD : D.Full N.carrier) (ht : IsTower D B) :
    ∃ f W, PermTower (N.extend _ hG).carrier (aleph2In N.carrier) f W := by
  classical
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  choose! f hf using fun ζ (hζ : ζ ∈ aleph2In N.carrier) ↦ exists_perm ok ht hG hζ
  have hord := isOrdinal_aleph2In (M := N.carrier)
  obtain ⟨P, hP, hPt⟩ := exists_definable_tow ok B.index_top hG
  refine ⟨f, fun ζ ↦ {x | ∃ hζ : ζ ∈ aleph2In N.carrier, x ∈ reals (St hG (B.index_succ hζ))},
    hsub aleph2In_mem, fun ζ hζ ζ' hζ' ↦ (hord.mem hζ).mem_trichotomous (hord.mem hζ'),
    ⟨P, hP, fun ζ hζ i j ↦ (hPt ζ i j).trans (hf ζ hζ i j)⟩, fun ζ hζ ↦ ?_, fun ζ hζ x ⟨_, hx⟩ ↦ ?_,
    fun ζ hζ ↦ ⟨hζ, ?_⟩, fun ζ hζ ζ' hζ' hlt x ⟨_, hx⟩ ↦ ?_, fun x hx ↦ ?_, fun g hg ↦ ?_⟩
  · have := arithClosed_reals (V := St hG (B.index_succ hζ))
    simpa [hζ] using this
  · exact Book.extend_mono B.index_top (B.index_succ hζ) (B.index_subset (B.index_succ hζ)) hG
      (res_gen hG _) hx
  · have := tow_mem_stage hG ok (B.index_succ hζ) (ZFSet.mem_insert ζ ζ)
    simpa only [hf ζ hζ] using this
  · obtain ⟨n, hn⟩ := coherent hG ok hD ht hζ hζ' hlt hx
    exact ⟨n, fun i hi ↦ hn i hi _ _ ((hf ζ' hζ' _ _).mpr rfl)
      ((hf ζ hζ _ _).mpr ((f ζ).apply_symm_apply _))⟩
  · obtain ⟨ζ, hζ, -, h⟩ := exists_stage_reals hG hx
      (omega_subset_alephNatIn 2 (zfNat_mem_omega 0))
    exact ⟨ζ, hζ, hζ, h⟩
  · obtain ⟨β, hβ, -, h⟩ := exists_stage_reals hG hg
      (omega_subset_alephNatIn 2 (zfNat_mem_omega 0))
    have hζ := succ_mem_aleph2In hβ
    refine ⟨insert β β, hζ, ⟨hζ, ?_⟩, fun m ↦ ?_⟩
    · exact st_mono hG (B.index_succ hζ) (B.index_succ hβ)
        (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) h
    · obtain ⟨i, hi, y, hy, hlt⟩ := exists_small hG ok ht hβ h m
      exact ⟨i, hi, (hf _ hζ i y).mp hy ▸ hlt⟩

/-- **A nontrivial automorphism.** In the last model of the iteration of tower forcings some
automorphism of the subsets of `ω` modulo finite sets is not given by a self-map of `ω`. -/
theorem nontrivialAutomorphismIn_tower (ok : D.Ok N.carrier) (hD : D.Full N.carrier)
    (ht : IsTower D B) : NontrivialAutomorphismIn (N.extend _ hG).carrier :=
  let ⟨_, _, h⟩ := exists_permTower hG ok hD ht
  h.nontrivialAutomorphismIn

end TopologyByExample.Forcing.Tower
