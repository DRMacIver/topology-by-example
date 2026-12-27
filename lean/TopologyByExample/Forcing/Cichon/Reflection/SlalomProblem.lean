/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.FiniteCharts
public import TopologyByExample.Forcing.Cichon.Reflection.ProblemSyntax
public import TopologyByExample.Forcing.Cichon.Reflection.Sequences
public import TopologyByExample.Forcing.Model.Elements

/-!
# The first-order localization problem

A slalom in the model is a sequence of subsets of ω, each admitting an
internal injection into the successor of its index. This description
does not refer to an enumeration of finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet PartitionForcing Preparation Cichon

/-- Admissible values at one position of an internal slalom. -/
def fitsWidth (N : Set ZFSet.{u}) (n z : ZFSet.{u}) : Prop :=
  (∀ k ∈ z, k ∈ omega) ∧ ∃ b ∈ omega, b = insert n n ∧ HasInjectionIn N z b

/-- At all sufficiently large coordinates the real belongs to the chosen finite set. -/
def captured (N : Set ZFSet.{u}) (f g : ZFSet.{u}) : Prop :=
  ∃ d ∈ omega, ∀ n ∈ omega, d ⊆ n →
    ∃ k ∈ omega, ∃ z ∈ N, pair n k ∈ f ∧ pair n z ∈ g ∧ k ∈ z

/-- Localization on the actual sequences of finite sets of the model. -/
def slalomProblem (N : Set ZFSet.{u}) : GraphProblem.{u} :=
  ⟨IsFunc omega omega, Sequence N (fitsWidth N), captured N⟩

theorem slalom_syntax : ProblemSyntax.{u} slalomProblem := by
  have hw (n z : ℕ) : Expresses.{u} (fun N ρ => fitsWidth N (ρ n) (ρ z)) :=
    (Expresses.forall_mem z (Expresses.nat 0)).and
      ((Expresses.of_delta (PureDelta0.isSucc (n + 1) 0)).and
        (Expresses.of_pure (PureFormula.hasInjectionIn (z + 1) 0))).exists_nat
  refine ⟨fun i => Expresses.baire i, Expresses.sequence hw, fun f g => ?_⟩
  open PureDelta0 in
  exact ((Expresses.of_delta (subset 1 0)).imp
    ((Expresses.of_delta ((pair_mem 2 1 (f + 4)).and
      ((pair_mem 2 0 (g + 4)).and (mem 1 0)))).exists_set.exists_nat)).forall_nat.exists_nat

namespace Slalom

/-- A table of finite sets used by the ambient Boolean names. -/
def value (n k : ℕ) : ZFSet.{u} := finiteCodes zfNat (slalom n k).val

theorem table_fixed : Fixed (Sequence.table value.{u}) :=
  Sequence.table_fixed fun _ _ => finiteCodes_fixed Fixed.nat _

variable {N : Set ZFSet.{u}} [TransitiveModel N]

theorem fitsWidth_iff {z : ZFSet.{u}} (hz : z ∈ N) (n : ℕ) :
    fitsWidth N (zfNat n) z ↔ (∀ k ∈ z, k ∈ omega) ∧ size z ≤ ↑(n + 1) := by
  have hi := hasInjectionIn_iff_size hz (TransitiveModel.zfNat_mem (n + 1))
    (by rw [size_zfNat]; exact ENat.natCast_ne_top _)
  rw [size_zfNat] at hi
  refine and_congr_right fun _ => ⟨?_, ?_⟩
  · rintro ⟨_, _, rfl, hm⟩
    exact hi.mp hm
  · exact fun hm => ⟨_, zfNat_mem_omega (n + 1), rfl, hi.mpr hm⟩

theorem value_mem (n k : ℕ) : value n k ∈ N := finiteCodes_mem TransitiveModel.zfNat_mem _

theorem fits (n k : ℕ) : fitsWidth N (zfNat n) (value n k) := by
  refine (fitsWidth_iff (value_mem n k) n).mpr ⟨?_, ?_⟩
  · intro z hz
    obtain ⟨i, _, rfl⟩ := mem_finiteCodes.mp hz
    exact zfNat_mem_omega _
  · rw [value, size_finiteCodes zfNat_injective]
    exact_mod_cast (slalom n k).property

theorem onto (n : ℕ) (z : ZFSet.{u}) (hz : z ∈ N) (h : fitsWidth N (zfNat n) z) :
    ∃ k, value n k = z := by
  obtain ⟨ha, hb⟩ := (fitsWidth_iff hz n).mp h
  obtain ⟨a, rfl⟩ := finiteCodes_onto zfNat_injective (size_ne_top_of_le hb)
    fun i hi => (mem_omega_iff.mp (ha i hi)).imp fun _ h => h.symm
  rw [size_finiteCodes zfNat_injective] at hb
  obtain ⟨k, hk⟩ := slalom_onto n ⟨a, by exact_mod_cast hb⟩
  exact ⟨k, congrArg (fun s : SlalomPiece n => finiteCodes zfNat s.val) hk⟩

theorem captured_iff {f g s : ZFSet.{u}} {x y : ℕ → ℕ} (hx : ReadsReal f x)
    (hy : ReadsReal g y) (hs : Sequence.Decodes N (Sequence.table value) g s) :
    captured N f s ↔ Localized x y := by
  obtain ⟨Y, _, hS⟩ := hs.1
  constructor
  · rintro ⟨d, hd, h⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hd
    refine ⟨m, fun n hn => ?_⟩
    obtain ⟨k, hk, z, _, hf, hz, he⟩ :=
      h _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
    obtain rfl := (hS.2 _ (zfNat_mem_omega n)).unique (hs.at_index hy n) hz
    rw [(hx n i).mp hf]
    exact (mem_finiteCodes_iff zfNat_injective _).mp he
  · rintro ⟨m, h⟩
    refine ⟨_, zfNat_mem_omega m, fun n hn hmn => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, zfNat_mem_omega (x n), _, value_mem n (y n), (hx n _).mpr rfl,
      hs.at_index hy n, (mem_finiteCodes_iff zfNat_injective _).mpr (h n (zfNat_subset_iff.mp hmn))⟩

theorem certified (h : Sequence.table value ∈ N) :
    Certified N (relation 0) (slalomProblem N) :=
  ⟨_, _, coordinates_eq, Sequence.coordinates h fits onto, by
    rintro f _ g _ _ _ s _ rfl hs x y hx hy
    exact captured_iff hx hy hs⟩

end Slalom

end TopologyByExample.Forcing.Reflection
