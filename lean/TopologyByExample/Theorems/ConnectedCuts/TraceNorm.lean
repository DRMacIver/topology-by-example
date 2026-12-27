/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ClopenCountable
public import TopologyByExample.Theorems.ConnectedCuts.ClopenPieces
public import TopologyByExample.Theorems.ConnectedCuts.SeparatePorts
public import TopologyByExample.Theorems.ConnectedCuts.TraceCover

/-!
# Countable clopen algebras for separated ports in the norm cover

An infinite clopen partition would allow one to prescribe a sequence of
clopen pieces defeating every fixed norm test arbitrarily late. All their
subunions would still be clopen. This contradicts the Baire bound on
unions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open scoped Function

theorem exists_late_test {a : ℕ → Coordinate} (ha : Injective a)
    {e : ℕ → Window × ℕ} (he : Surjective e) (W : Window) (k : ℕ) :
    ∃ n ≥ k, (e n).1 = W ∧ (a n).val ∉ W.val := by
  let D := (Subtype.val ∘ a) ⁻¹' (W.val : Set V)
  have hd : D.Finite := W.property.preimage (Subtype.val_injective.comp ha).injOn
  obtain ⟨m, hm⟩ := ((hd.union (finite_Iio k)).image (Prod.snd ∘ e)).exists_notMem
  obtain ⟨n, hn⟩ := he (W, m)
  have ht : n ∉ D ∪ Iio k :=
    fun h ↦ hm ⟨n, h, congrArg Prod.snd hn⟩
  exact ⟨n, le_of_not_gt (fun h ↦ ht (.inr h)), congrArg Prod.fst hn, fun h ↦ ht (.inl h)⟩

variable {X : Type*} [TopologicalSpace X] [SecondCountableTopology X] {p : Coordinate → X}

theorem countable_clopens_of_norm (hp : Separates p)
    (hits : ∀ C : Set X, IsClopen C → C.Nonempty → (p ⁻¹' C).Nonempty)
    (h : ∀ U : Set X, IsClopen U → mark (p ⁻¹' U) ∈ covered) :
    {U : Set X | IsClopen U}.Countable := by
  by_contra hn
  obtain ⟨C, hc, hne, hd, hX⟩ := exists_clopen_partition hn
  choose a ha using fun i ↦ hits _ (hc i) (hne i)
  have hi : Injective a := by
    intro i j he
    by_contra hij
    exact Set.disjoint_left.mp (hd hij) (ha i)
      (show p (a i) ∈ C j by rw [he]; exact ha j)
  obtain ⟨e, he⟩ := exists_surjective_nat (Window × ℕ)
  choose U hu hs hn using fun i ↦ hp.exists_piece (a i) (hc i) (ha i) (e i).1
  let A := fun i ↦ p ⁻¹' U i
  have had : Pairwise (Disjoint on A) := fun i j hij ↦ Set.disjoint_left.mpr
    fun _ h₁ h₂ ↦ Set.disjoint_left.mp (hd hij) (hs i h₁) (hs j h₂)
  have hcov : ∀ J : Set ℕ, mark (⋃ i ∈ J, A i) ∈ covered := by
    intro J
    simpa only [A, Set.preimage_iUnion] using h _ (clopen_pieces hc hd hX hu hs J)
  obtain ⟨W, k, hw⟩ := norm_tail had hcov
  obtain ⟨i, hk, he', ha'⟩ := exists_late_test hi he W k
  have hh := hn i (by rw [he']; exact ha')
  rw [he'] at hh
  exact zero_ne_one ((congrFun (hw i hk) (a i).val).symm.trans hh)

end TopologyByExample.ConnectedCuts.Boolean
