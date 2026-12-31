/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Permutations
public import TopologyByExample.Forcing.TowerAutomorphisms.PermTower
import TopologyByExample.Forcing.FilledTowers.Martin
import TopologyByExample.Forcing.TowerAutomorphisms.Permutations

/-!
# The nontrivial automorphism given by tower forcings at some stages

If a finite support iteration of length `ω₂` uses tower forcings at cofinally many stages,
then the permutations of these stages form a coherent tower, whatever the other
iterands are. So the last model contains a nontrivial automorphism of the sets of natural numbers
modulo finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel IndependentSplitting PartitionTight Tower

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {G : Set ZFSet.{u}} {β ζ : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- For each function `g` of the extension by the stages before `ζ`, the permutation `f` of the
stage `ζ` satisfies `g (f i) < i` for infinitely many `i`. -/
theorem exists_small (ok : D.Ok N.carrier) (ht : IsTower D B) (hζT : ζ ∈ D.T) (hβ : D.Prev ζ β)
    {g : ℕ → ℕ} (hg : {n : ℕ | g n.unpair.1 = n.unpair.2} ∈
      reals (St hG (B.index_lt (ok.T_sub hζT)))) (m : ℕ) :
    ∃ i, m ≤ i ∧ ∃ y, tow D G ζ i y ∧ g y < i := by
  have hA := arithClosed_reals (V := St hG (B.index_lt (ok.T_sub hζT)))
  obtain ⟨Q, hQ, hQg⟩ := exists_ar_pair hA (R := fun i j ↦ g i = j) hg
  obtain ⟨f, hf⟩ := exists_perm ok ht hG hβ.1
  obtain ⟨l, ⟨p, hpl, hmp, z, hz, hzp⟩, -, hl⟩ := exists_stem hG ok ht hζT hβ
    (R := fun l ↦ ∃ p : ℕ × ℕ, p ∈ l ∧ m ≤ p.1 ∧ ∃ z : ℕ, Q (p.2, z) ∧ z < p.1)
    (by arith hA [hQ]) m fun n _ hn _ ↦ by
      refine ⟨Set.univ, Set.infinite_univ, fun j ↦ g (f j), fun C l i j y _ _ h3 h4 _ h6 _ h8 h9 _ ↦
        ⟨(i, y), h8, by omega, g y, (hQg _ _).mpr rfl, ?_⟩⟩
      rwa [← (hf j y).mp h9]
  exact ⟨p.1, hmp, p.2, hl _ _ hpl, (hQg _ _).mp hz ▸ hzp⟩

/-- A cofinal set of tower stages produces a coherent tower of permutations. -/
theorem exists_permTower_of_cofinal (hT : ∀ β ∈ aleph2In N.carrier, ∃ ζ ∈ D.T, β ∈ ζ)
    (ok : D.Ok N.carrier)
    (hD : D.Full N.carrier) (ht : IsTower D B) :
    ∃ f W, PermTower (N.extend _ hG).carrier D.T f W := by
  classical
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  choose! f hf using fun ζ (hζ : ζ ∈ D.T) ↦ exists_perm ok ht hG hζ
  have hord := isOrdinal_aleph2In (M := N.carrier)
  obtain ⟨P, hP, hPt⟩ := exists_definable_tow ok B.index_top hG
  -- each set of natural numbers belongs to an extension by the stages before some `ζ`
  have hst {x : Set ℕ} (hx : x ∈ reals (N.extend _ hG).carrier) : ∃ (ζ : ZFSet.{u}) (hζ : ζ ∈ D.T),
      ∃ β, D.Prev ζ β ∧ x ∈ reals (St hG (B.index_lt (ok.T_sub hζ))) := by
    obtain ⟨γ, hγ, -, h⟩ := exists_stage_reals hG hx
      (omega_subset_alephNatIn 2 (zfNat_mem_omega 0))
    obtain ⟨ζ, hζ, β, hγβ, hβ⟩ := exists_prev_above_of_cofinal hT ok.T_sub hγ
    refine ⟨ζ, hζ, β, hβ, st_mono hG (B.index_lt (ok.T_sub hζ)) (B.index_succ hγ)
      (fun z hz ↦ ?_) h⟩
    have hζo := hord.mem (ok.T_sub hζ)
    have hγζ := hζo.mem_trans hγβ hβ.2.1
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    exacts [hγζ, hζo.mem_trans hz hγζ]
  have hsucc {ζ : ZFSet.{u}} (hζ : ζ ∈ D.T) {x : Set ℕ}
      (h : x ∈ reals (St hG (B.index_lt (ok.T_sub hζ)))) :
      x ∈ reals (St hG (B.index_succ (ok.T_sub hζ))) :=
    st_mono hG (B.index_succ (ok.T_sub hζ)) (B.index_lt (ok.T_sub hζ))
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) h
  refine ⟨f, fun ζ ↦ {x | ∃ hζ : ζ ∈ D.T, x ∈ reals (St hG (B.index_succ (ok.T_sub hζ)))},
    hsub ok.T_mem, fun ζ hζ ζ' hζ' ↦
      (hord.mem (ok.T_sub hζ)).mem_trichotomous (hord.mem (ok.T_sub hζ')),
    ⟨P, hP, fun ζ hζ i j ↦ (hPt ζ i j).trans (hf ζ hζ i j)⟩, fun ζ hζ ↦ ?_, fun ζ hζ x ⟨_, hx⟩ ↦ ?_,
    fun ζ hζ ↦ ⟨hζ, ?_⟩, fun ζ hζ ζ' hζ' hlt x ⟨_, hx⟩ ↦ ?_, fun x hx ↦ ?_, fun g hg ↦ ?_⟩
  · have := arithClosed_reals (V := St hG (B.index_succ (ok.T_sub hζ)))
    simpa [hζ] using this
  · have hi := B.index_succ (ok.T_sub hζ)
    exact Book.extend_mono B.index_top hi (B.index_subset hi) hG (res_gen hG hi) hx
  · have := tow_mem_stage hG ok (B.index_succ (ok.T_sub hζ)) (ZFSet.mem_insert ζ ζ)
    simpa only [hf ζ hζ] using this
  · obtain ⟨n, hn⟩ := coherent hG ok hD ht hζ hζ' hlt hx
    exact ⟨n, fun i hi ↦ hn i hi _ _ ((hf ζ' hζ' _ _).mpr rfl)
      ((hf ζ hζ _ _).mpr ((f ζ).apply_symm_apply _))⟩
  · obtain ⟨ζ, hζ, -, -, h⟩ := hst hx
    exact ⟨ζ, hζ, hζ, hsucc hζ h⟩
  · obtain ⟨ζ, hζ, β, hβ, h⟩ := hst hg
    refine ⟨ζ, hζ, ⟨hζ, hsucc hζ h⟩, fun m ↦ ?_⟩
    obtain ⟨i, hi, y, hy, hlt⟩ := exists_small hG ok ht hζ hβ h m
    exact ⟨i, hi, (hf _ hζ i y).mp hy ▸ hlt⟩

/-- Tower forcings at the stages which are not successors give a coherent tower of
permutations. -/
theorem exists_permTower (hT : D.T = limitStages N.carrier) (ok : D.Ok N.carrier)
    (hD : D.Full N.carrier) (ht : IsTower D B) :
    ∃ f W, PermTower (N.extend _ hG).carrier D.T f W :=
  exists_permTower_of_cofinal hG (by rw [hT]; exact fun _ ↦ exists_limitStage_above) ok hD ht

/-- Tower forcings at cofinally many stages give a nontrivial automorphism in the final model. -/
theorem nontrivialAutomorphismIn_of_cofinal (hT : ∀ β ∈ aleph2In N.carrier, ∃ ζ ∈ D.T, β ∈ ζ)
    (ok : D.Ok N.carrier) (hD : D.Full N.carrier) (ht : IsTower D B) :
    NontrivialAutomorphismIn (N.extend _ hG).carrier :=
  let ⟨_, _, h⟩ := exists_permTower_of_cofinal hG hT ok hD ht
  h.nontrivialAutomorphismIn

/-- If tower forcings are used at all stages which are not successors, then in the last model some
automorphism of the subsets of `ω` modulo finite sets is not given by a self-map of `ω`. -/
theorem nontrivialAutomorphismIn (hT : D.T = limitStages N.carrier) (ok : D.Ok N.carrier)
    (hD : D.Full N.carrier) (ht : IsTower D B) :
    NontrivialAutomorphismIn (N.extend _ hG).carrier :=
  let ⟨_, _, h⟩ := exists_permTower hG hT ok hD ht
  h.nontrivialAutomorphismIn

end TopologyByExample.Forcing.MixedTower
