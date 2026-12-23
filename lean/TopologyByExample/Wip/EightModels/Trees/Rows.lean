/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Ultrafilter
public import TopologyByExample.Wip.EightModels.Trees.Localization
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Covering the rows of an array

The property of an ultrafilter that bounded arrays given by tests have lists for all parameters is
used here without parameters. It implies that almost all rows of each bounded array of the model
are contained in one narrow slalom. This is the hypothesis under which the forcing with trees
guided by the ultrafilter has the localization property.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Forcing.EightModels RandomGuess PartitionForcing
  CreatureQSet Encodable IndependentSplitting

open PartitionTight hiding mark

variable {V N : Set ZFSet.{u}} [TransitiveModel N] {U K H : ZFSet.{u}}

/-- One of finitely many sets which cover `ω` belongs to the ultrafilter. -/
private theorem exists_mem_of_cover (hK : IsUltrafilterIn N K) {X : ℕ → Set ℕ}
    (hX : ∀ e, X e ∈ reals N) (n : ℕ) (hc : ∀ k, ∃ e < n, k ∈ X e) : ∃ e, natSet (X e) ∈ K := by
  by_contra! h
  have key (m : ℕ) : ∃ A ∈ K, ∀ e < m, ∀ k : ℕ, zfNat k ∈ A → k ∉ X e := by
    induction m with
    | zero =>
      obtain ⟨A, hA⟩ := exists_mem_ultrafilter hK
      exact ⟨A, hA, fun e he ↦ (Nat.not_lt_zero _ he).elim⟩
    | succ m ih =>
      obtain ⟨A, hA, ih⟩ := ih
      refine ⟨_, hK.inter _ hA _ ((hK.ultra _ (hX m) (natSet_subset _)).resolve_left (h m)),
        fun e he k hk ↦ ?_⟩
      obtain ⟨hk, hk'⟩ := ZFSet.mem_inter.mp hk
      rcases Nat.lt_succ_iff_lt_or_eq.mp he with he | rfl
      · exact ih e he k hk
      · exact fun h ↦ (ZFSet.mem_sdiff.mp hk').2 (zfNat_mem_natSet.mpr h)
  obtain ⟨A, hA, hA'⟩ := key n
  obtain ⟨j, hj, -, hjA⟩ := hK.often A hA ∅ ZFSet.omega_zero
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨e, he, hje⟩ := hc j
  exact hA' e he j hjA hje

/-- **Almost all rows are contained in one slalom.** -/
theorem coversRows_of_hasLists (hVN : V ⊆ N) (hU : IsSpace N U) (hK : IsUltrafilterIn N K)
    (hL : HasLists V N U K) {r a : ℕ} (ha : a ≠ 0)
    (hH : ∀ j m : ℕ, ZFSet.pair (zfNat j) (zfNat m) ∈ H → m = tower r (mark j)) :
    CoversRows N K H fun j ↦ width a j + 1 := by
  refine coversRows_of_limit fun g hg hgf hgb ↦ ?_
  have hω := omega_mem (M := N)
  have hKN := hK.mem
  obtain ⟨φ, hφ, hφ'⟩ := exists_graph_of_primrec (V := N) (f := Nat.pair) Primrec₂.natPair
  let D : Set ℕ := {n | ZFSet.pair (ZFSet.pair (zfNat n.unpair.2) (zfNat n.unpair.1.unpair.1))
    (zfNat n.unpair.1.unpair.2) ∈ g}
  have hD : D ∈ reals N := by
    refine mem_reals (P := fun n ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ e ∈ ZFSet.omega.{u},
      ∃ k ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair j e) m ∈ φ ∧
        ZFSet.pair (ZFSet.pair m k) n ∈ φ ∧ ZFSet.pair (ZFSet.pair k j) e ∈ g) (by zfdef)
      fun n ↦ ?_
    simp only [exists_omega, hφ', D, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨j, e, k, _, rfl, rfl, h⟩
      simpa using h
    · exact fun h ↦ ⟨_, _, _, _, rfl, by simp, h⟩
  have hDg (j e k : ℕ) : Nat.pair (Nat.pair j e) k ∈ D ↔
      ZFSet.pair (ZFSet.pair (zfNat k) (zfNat j)) (zfNat e) ∈ g := by simp [D]
  have hval (k j : ℕ) : ∃ e : ℕ, ZFSet.pair (ZFSet.pair (zfNat k) (zfNat j)) (zfNat e) ∈ g := by
    obtain ⟨e, he, -⟩ := hgf.2 _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, zfNat_mem_omega j⟩)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgf.1 he)).2
    exact ⟨n, he⟩
  have huniq {k j e e' : ℕ} (h : ZFSet.pair (ZFSet.pair (zfNat k) (zfNat j)) (zfNat e) ∈ g)
      (h' : ZFSet.pair (ZFSet.pair (zfNat k) (zfNat j)) (zfNat e') ∈ g) : e = e' :=
    Forcing.zfNat_injective ((isFunction_of_isFunc hgf).2 _ _ _ h h')
  have hbd {k j e : ℕ} (h : ZFSet.pair (ZFSet.pair (zfNat k) (zfNat j)) (zfNat e) ∈ g) :
      e < tower r (mark j) := by
    obtain ⟨m, hm, hjm, he⟩ := hgb _ _ _ h
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact hH j m hjm ▸ zfNat_mem_iff.mp he
  have hR : (fun (_ : List (Pt U)) n ↦ n ∈ D) ∈ Tests N U := by
    simpa [Bor] using bor_real hU hD
  obtain ⟨S, hS, hSK⟩ := hL r a ha _ hR (fun _ j k ↦ by
      obtain ⟨e, he⟩ := hval k j
      exact ⟨e, (hDg _ _ _).mpr he, fun e' he' ↦ huniq ((hDg _ _ _).mp he') he⟩)
    fun _ j e k h ↦ hbd ((hDg _ _ _).mp h)
  let X (j e : ℕ) : Set ℕ := {k | Nat.pair (Nat.pair j e) k ∈ D}
  have hX (j e : ℕ) : X j e ∈ reals N := by
    refine mem_reals (P := fun k ↦ ZFSet.pair (ZFSet.pair k (zfNat j)) (zfNat e) ∈ g) (by
      have h₁ : zfNat.{u} j ∈ N := trans hω (zfNat_mem_omega j)
      have h₂ : zfNat.{u} e ∈ N := trans hω (zfNat_mem_omega e)
      zfdef) fun k ↦ (hDg j e k).symm
  have hXm (j e k : ℕ) : zfNat k ∈ natSet (X j e) ↔
      ZFSet.pair (ZFSet.pair (zfNat k) (zfNat j)) (zfNat e) ∈ g :=
    (zfNat_mem_natSet (S := X j e)).trans (hDg j e k)
  let f := ZFSet.pairSep (fun j e ↦ ∃ A ∈ K, ∀ k ∈ A, ZFSet.pair (ZFSet.pair k j) e ∈ g)
    ZFSet.omega ZFSet.omega
  have hf (j e : ℕ) : ZFSet.pair (zfNat j) (zfNat e) ∈ f ↔ natSet (X j e) ∈ K := by
    simp only [f, pair_mem_pairSep, zfNat_mem_omega, true_and]
    constructor
    · rintro ⟨A, hA, h⟩
      refine hK.upward A hA _ (hX j e) (natSet_subset _) fun k hk ↦ ?_
      have hk' := h k hk
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp
        (ZFSet.pair_mem_prod.mp (hgf.1 hk')).1).1
      exact (hXm j e k).mpr hk'
    · refine fun h ↦ ⟨_, h, fun k hk ↦ ?_⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hk)
      exact (hXm j e k).mp hk
  refine ⟨f, pairSep_mem (by zfdef) hω hω, ⟨pairSep_subset, fun j hj ↦ ?_⟩, S,
    ⟨hVN hS.mem, hS.sub, hS.bound⟩, _, hSK [], fun k hk j v hv ↦ ?_⟩
  · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨e, he⟩ := exists_mem_of_cover hK (hX j) (tower r (mark j)) fun k ↦
      let ⟨e, he⟩ := hval k j
      ⟨e, hbd he, (hDg _ _ _).mpr he⟩
    refine ⟨zfNat e, (hf j e).mpr he, fun e' he' ↦ ?_⟩
    obtain ⟨e', rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (pairSep_subset he')).2
    obtain ⟨k, hk, -, hkA⟩ := hK.often _ (hK.inter _ he _ ((hf j e').mp he')) ∅ ZFSet.omega_zero
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hkA
    exact congrArg zfNat (huniq ((hXm j e' k).mp h₂) ((hXm j e k).mp h₁))
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hk)
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_mem_prod.mp (hgf.1 hv)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp h₁).2
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp h₂
    exact ((zfNat_mem_natSet.mp hk : _) j v ((hDg j v k).mpr hv)).imp_left (hf j v).mpr

end TopologyByExample.EightModels.Trees
