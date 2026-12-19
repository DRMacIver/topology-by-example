/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.PPointDiagonal
public import TopologyByExample.Forcing.Miller.PPointDense

/-!
# Pruning the Miller fusion to cover one ultrafilter set

A state is safe when every bit in the chosen set is covered already or is
promised by its approximation. The simultaneous diagonalization allows
unboundedly many safe transitions covering all the required earlier bits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerPPoint

open PPointLimit

variable {U X T C D b A R m : ZFSet.{u}} {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Each required bit belongs to the current approximation or has been decided. -/
def Safe (U D b A R : ZFSet.{u}) : Prop :=
  ∃ B ∈ U, ZFSet.pair R B ∈ b ∧ ∀ i ∈ A, ZFSet.pair R i ∈ D ∨ i ∈ B

theorem definable_safe (hu : U ∈ M) (hd : D ∈ M) (hb : b ∈ M) (ha : A ∈ M) :
    Definable1 M (Safe U D b A) :=
  DefinablePred.bex_const trans hu
    ((Delta0Pred.pair_mem_const trans nonempty hb 1 0).toDefinable.and
      (DefinablePred.ball_const trans ha
        ((Delta0Pred.pair_mem_const trans nonempty hd 2 0).toDefinable.or
          (DefinablePred.mem nonempty 0 1))))

/-- Retain only transitions which decide the required bits below the stem length. -/
def Retain (D A : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (R k V : ZFSet.{u}) : Prop :=
  E R k V ∧ ∃ r ∈ R, IsMillerStem R r ∧ Covers D V A (dom r)

theorem definable_retain (hd : D ∈ M) (ha : A ∈ M) (he : Definable3 M E) :
    Definable3 M (Retain D A E) :=
  he.and (DefinablePred.bex trans 0 ((DefinablePred.millerStem 1 0).and
    (DefinablePred.ball_const trans ha ((PureDelta0.mem_dom 0 1).toDefinablePred.imp
      (Delta0Pred.pair_mem_const trans nonempty hd 4 0).toDefinable))))

theorem next_safe (hd : Table (millerPoset M) D) (hF : ZFSet.IsFunc X U b)
    (h : Family M T C E) (ha : A ⊆ ZFSet.omega) (hr : R ∈ C) (hs : Safe U D b A R)
    (hf : ∃ Y ∈ U, Frequent U C D b E R Y ∧ AlmostSubset A Y) (hm : m ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, m ∈ k ∧ ∃ V ∈ C, Safe U D b A V ∧ Retain D A E R k V := by
  obtain ⟨r, hr'⟩ := (h.tree hr).exists_stem
  obtain ⟨Y, -, hy, N, hN, htail⟩ := hf
  have hL := union_mem_of_isOrdinal isOrdinal_omega (ZFSet.omega_succ hm)
    (union_mem_of_isOrdinal isOrdinal_omega (ZFSet.omega_succ hN)
      (finSeqs_dom_mem_omega ((h.tree hr).2.1 hr'.1)))
  obtain ⟨n, hn, hl, B', hb', ⟨k, hk, hnk, V, hv, he, ⟨B, -, hp, hcov⟩, hp'⟩, hB⟩ := hy _ hL
  have hmn : m ∈ n := hl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)))
  have hNn : N ∈ n := hl (ZFSet.mem_union.mpr
    (.inr (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)))))
  have hdn : dom r ⊆ n := fun _ hi ↦ hl (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr hi))))
  have hvr := millerPoset_le_iff.mpr ⟨h.tree hv, h.tree hr, (h.step he).1⟩
  obtain ⟨B₀, -, hp₀, hs⟩ := hs
  have hEq : B₀ = B := (apply_eq_of_mem (isFunction_of_isFunc hF) hp₀).symm.trans
    (apply_eq_of_mem (isFunction_of_isFunc hF) hp)
  subst B₀
  have hc : Covers D V A n := by
    intro i hi hin
    exact (hs i hi).elim (hd.mono hvr) (fun hb ↦ hcov i hb hin)
  refine ⟨k, hk, hnk hmn, V, hv, ⟨B', hb', hp', ?_⟩, he, r, hr'.1, hr',
    fun i hi hir ↦ hc i hi (hdn hir)⟩
  intro i hi
  rcases (isOrdinal_omega.mem (ha hi)).mem_trichotomous (isOrdinal_omega.mem hn) with h | h | h
  · exact .inl (hc i hi h)
  · subst i
    exact .inr (hB _ (htail _ hi hNn) (fun _ hx ↦ hx))
  have hni := (isOrdinal_omega.mem (ha hi)).isTransitive _ h
  exact .inr (hB _ (htail _ hi (hni hNn)) hni)

/-- A convergent family yields a fusion deciding the same colour
densely for all bits in an ultrafilter set. -/
theorem prune (hu : IsPPointIn M U) (hd : Table (millerPoset M) D)
    (hb : b ∈ M) (hF : ZFSet.IsFunc X U b) (hcx : C ⊆ X) (he : Definable3 M E)
    (h : Family M T C E) (hconv : Converges C D b E) :
    ∃ q, (millerPoset M).Le q T ∧ ∃ A ∈ U, ∀ i ∈ A,
      ∀ V, (millerPoset M).Le V q → ∃ W, (millerPoset M).Le W V ∧ ZFSet.pair W i ∈ D := by
  obtain ⟨A, ha, hroot, hsim⟩ := simultaneous hu hd.mem hb hF hcx he h hconv
  have ha' := hu.mem_model ha
  let Y := ZFSet.sep (Safe U D b A) C
  have hy : Y ∈ M := sep_mem_of_definable (definable_safe hu.mem hd.mem hb ha') h.internal
  have ht : T ∈ Y := ZFSet.mem_sep.mpr ⟨h.root, _, apply_mem_codomain hF (hcx h.root),
    pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hcx h.root),
    fun _ hi ↦ .inr (hroot hi)⟩
  obtain ⟨C', h', hsub, hcl⟩ := reachable hy ht (fun _ hr ↦ h.tree (ZFSet.mem_sep.mp hr).1)
    (definable_retain hd.mem ha' he) (fun _ _ _ hf ↦ h.step hf.1)
    (fun _ _ _ _ hf hf' ↦ h.det hf.1 hf'.1)
  have hbr : Branching C' (Retain D A E) := by
    intro R hr m hm
    obtain ⟨hr', hs⟩ := ZFSet.mem_sep.mp (hsub hr)
    obtain ⟨k, hk, hl, V, hv, hs', hret⟩ := next_safe hd hF h (hu.subset ha)
      hr' hs (hsim _ hr') hm
    exact ⟨k, hk, hl, V, hcl _ hr _ hk _ (ZFSet.mem_sep.mpr ⟨hv, hs'⟩) hret, hret⟩
  refine ⟨fusion T C', millerPoset_le_iff.mpr ⟨h'.fused hbr, h.tree h.root, ZFSet.sep_subset⟩,
    A, ha, h'.dense hd (hu.subset ha) ?_⟩
  intro R hr k _ V _ hf r hs
  obtain ⟨-, s, -, hs', hc⟩ := hf
  rw [hs.unique (h'.tree hr).2.1 hs']
  exact hc

end MillerPPoint

end TopologyByExample.Forcing
