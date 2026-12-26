/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.BinaryPieces
public import TopologyByExample.Forcing.Cichon.Reflection.RelationSyntax

/-!
# First-order null sections

A section consists of the points visiting infinitely many of the clopens
in an internal sequence with the prescribed dyadic bounds. Testing a
Baire real uses the binary sequence recording which of its entries are
nonzero. The canonical table of small clopens is a chart in every model
containing it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet Preparation Preparation.Random Cichon

/-- Does the given initial segment of the nonzero entries equal w? -/
def agreesBits (g m w : ZFSet.{u}) : Prop :=
  ∀ i ∈ m, i ∈ w ↔ pair i ∅ ∉ g

/-- Test a Baire real against one clopen. -/
def inClopen (N : Set ZFSet.{u}) (g z : ZFSet.{u}) : Prop :=
  ∃ m ∈ omega, ∃ W ∈ N, z = pair m W ∧ ∃ w ∈ W, agreesBits g m w

/-- The point g visits infinitely many of the clopens in f. -/
def visitsIn (N : Set ZFSet.{u}) (f g : ZFSet.{u}) : Prop :=
  ∀ d ∈ omega, ∃ n ∈ omega, d ⊆ n ∧
    ∃ z ∈ N, pair n z ∈ f ∧ inClopen N g z

/-- Base for the four problems of null sets. The objects on the left
are actual sequences of small clopens in the transitive model. -/
def nullProblem (N : Set ZFSet.{u}) : GraphProblem.{u} :=
  ⟨Sequence N (smallClopen N), IsFunc omega omega, visitsIn N⟩

theorem agreesBits_syntax (g m w : ℕ) :
    Expresses.{u} (fun _ ρ => agreesBits (ρ g) (ρ m) (ρ w)) := by
  have h : Expresses.{u} (fun N ρ => ∃ z ∈ N, z = ∅ ∧
      ∀ i ∈ ρ m, i ∈ ρ w ↔ pair i z ∉ ρ g) :=
    ((Expresses.of_delta (PureDelta0.isEmpty 0)).and
      (Expresses.forall_mem (m + 1) ((Expresses.of_delta (PureDelta0.mem 0 (w + 2))).iff
        (Expresses.of_delta (PureDelta0.pair_mem 0 1 (g + 2))).not))).exists_set
  refine h.of_iff fun N _ _ _ _ => ⟨?_, ?_⟩
  · rintro ⟨_, _, rfl, he⟩
    exact he
  · exact fun he => ⟨_, TransitiveModel.empty_mem N, rfl, he⟩

theorem inClopen_syntax (g z : ℕ) :
    Expresses.{u} (fun N ρ => inClopen N (ρ g) (ρ z)) :=
  ((Expresses.of_delta (PureDelta0.isPair 1 0 (z + 2))).and
    (Expresses.exists_mem 0 (agreesBits_syntax (g + 3) 2 0))).exists_set.exists_nat

theorem null_syntax : ProblemSyntax.{u} nullProblem :=
  ⟨Expresses.sequence smallClopen_syntax, fun i => Expresses.baire i,
    fun f g => ((Expresses.of_delta (PureDelta0.subset 1 0)).and
      ((Expresses.of_delta (PureDelta0.pair_mem 1 0 (f + 3))).and
        (inClopen_syntax (g + 3) 0)).exists_set).exists_nat.forall_nat⟩

namespace Clopen

variable {f g s : ZFSet.{u}} {x y : ℕ → ℕ}

theorem agreesBits_iff (hy : ReadsReal g y) {m : ℕ} (w : Fin m → Bool) :
    agreesBits g (zfNat m) (word w) ↔ (fun i : Fin m => bits y i) = w := by
  have he (i : Fin m) : (zfNat.{u} i.val ∈ word w ↔ pair (zfNat i.val) ∅ ∉ g) ↔
      bits y i.val = w i := by
    rw [word_mem_iff, show (pair (zfNat i.val) ∅ ∈ g) ↔ y i.val = 0 from hy i.val 0,
      show (bits y i.val = w i) ↔ (bits y i.val ↔ w i) from Bool.eq_iff_iff]
    simp only [bits, decide_eq_true_eq, ne_eq]
    exact iff_comm
  constructor
  · intro h
    exact funext fun i => (he i).mp (h _ (zfNat_mem_iff.mpr i.isLt))
  · intro h j hj
    obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp hj
    exact (he ⟨i, hi⟩).mpr (congrFun h ⟨i, hi⟩)

variable {N : Set ZFSet.{u}} [TransitiveModel N]

theorem inClopen_iff (hy : ReadsReal g y) (n k : ℕ) :
    inClopen N g (value n k) ↔ bits y ∈ region (piece n k).val := by
  let c := (piece n k).val
  constructor
  · rintro ⟨m, _, W, _, he, w, hw, h⟩
    obtain ⟨rfl, rfl⟩ := pair_inj.mp he
    obtain ⟨v, hv, rfl⟩ := mem_finiteCodes.mp hw
    change (fun i : Fin c.1 => bits y i) ∈ c.2
    rwa [(agreesBits_iff hy v).mp h]
  · intro h
    exact ⟨_, zfNat_mem_omega c.1, _, finiteCodes_mem word_mem c.2, rfl, _,
      mem_finiteCodes.mpr ⟨_, h, rfl⟩, (agreesBits_iff hy _).mpr rfl⟩

theorem visitsIn_iff (hx : ReadsReal f x) (hy : ReadsReal g y)
    (hs : Sequence.Decodes N (Sequence.table value) f s) :
    visitsIn N s g ↔ Visits x (bits y) := by
  obtain ⟨_, _, hS⟩ := hs.1
  constructor
  · intro h d
    obtain ⟨n, hn, hdn, z, _, hz, he⟩ := h _ (zfNat_mem_omega d)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain rfl := (hS.2 _ (zfNat_mem_omega n)).unique (hs.at_index hx n) hz
    exact ⟨n, zfNat_subset_iff.mp hdn, (inClopen_iff hy n (x n)).mp he⟩
  · intro h d hd
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    obtain ⟨n, hn, he⟩ := h d
    exact ⟨_, zfNat_mem_omega n, zfNat_subset_iff.mpr hn, _, value_mem _ _,
      hs.at_index hx n, (inClopen_iff hy n (x n)).mpr he⟩

theorem certified (h : Sequence.table value ∈ N) :
    Certified N (fun x y => Visits x (bits y)) (nullProblem N) :=
  ⟨_, _, Sequence.coordinates h small onto, coordinates_eq, by
    rintro f _ g _ s _ _ _ hs rfl x y hx hy
    exact visitsIn_iff hx hy hs⟩

end Clopen

end TopologyByExample.Forcing.Reflection
