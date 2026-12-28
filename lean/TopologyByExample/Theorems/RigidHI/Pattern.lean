/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IndecomposableAvoidance
public import Mathlib.Data.Set.Card

/-!
# Finite groups of marks on different composants

Mark n+1 points in the n-th basic open set, from a composant
different from each of the others already used. The group sizes
will identify the groups under any symmetry.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

/-- One group of each positive finite size. -/
abbrev Index := Σ n : ℕ, Fin (n + 1)

/-- The marks in the group of size `n + 1`. -/
def group (n : ℕ) : Set Index := range (Sigma.mk n)

theorem mem_group {i : Index} {n : ℕ} : i ∈ group n ↔ i.1 = n := by
  obtain ⟨m, i⟩ := i
  constructor
  · rintro ⟨_, h⟩
    exact congrArg Sigma.fst h.symm
  · change m = n → _
    rintro rfl
    exact ⟨i, rfl⟩

theorem finite_group (n : ℕ) : (group n).Finite := finite_range _

theorem size_group (n : ℕ) : (group n).ncard = n + 1 := by
  rw [group, ncard_range_of_injective sigma_mk_injective, Nat.card_fin]

variable {B : Type*} [TopologicalSpace B]

/-- Marks in the same composant form one group and every open
patch contains a whole group. -/
structure Pattern (a : Index → B) : Prop where
  same : ∀ i j, a j ∈ composant (a i) ↔ i.1 = j.1
  wide : ∀ U : Set B, IsOpen U → U.Nonempty → ∃ n, ∀ i : Index, i.1 = n → a i ∈ U

variable [CompactSpace B] [T2Space B] [SecondCountableTopology B]
  [ConnectedSpace B] [Nontrivial B]

theorem many_in_open (h : IndecomposableSpace B) (x : B) {U : Set B}
    (hu : IsOpen U) (hne : U.Nonempty) : (composant x ∩ U).Infinite := by
  intro hf
  obtain ⟨y, hy, hy'⟩ := h.exists_new_composant (countable_singleton x) hu hne
  obtain ⟨z, hz, hzu, hz'⟩ := (dense_composant x).exists_mem_open
    (hu.sdiff hf.isClosed) ⟨y, hy, fun he ↦ hy' x rfl he.1⟩
  exact hz' ⟨hz, hzu⟩

theorem separate_composants (h : IndecomposableSpace B) :
    ∃ b : ℕ → B, ∀ m n, b n ∈ composant (b m) → m = n := by
  have : Infinite h.Composants := ⟨fun _ ↦ h.not_countable_composants inferInstance⟩
  let e := Infinite.natEmbedding h.Composants
  refine ⟨fun n ↦ Quotient.out (e n), fun m n hm ↦ e.injective ?_⟩
  exact (Quotient.out_eq (e m)).symm.trans ((Quotient.sound hm).trans (Quotient.out_eq (e n)))

theorem pattern_exists (h : IndecomposableSpace B) :
    ∃ a : Index → B, Injective a ∧ Pattern a := by
  obtain ⟨x⟩ := (inferInstance : Nonempty B)
  obtain ⟨V, hv, -⟩ := (isBasis_countableBasis B).exists_subset_of_mem_open
    (mem_univ x) isOpen_univ
  obtain ⟨U, hu⟩ := (countable_countableBasis B).exists_eq_range ⟨V, hv⟩
  have hb (n : ℕ) : U n ∈ countableBasis B := hu.symm ▸ mem_range_self n
  obtain ⟨b, hd⟩ := separate_composants h
  let e (n : ℕ) := Set.Infinite.natEmbedding _ (many_in_open h (b n)
    (isOpen_of_mem_countableBasis (hb n)) (nonempty_of_mem_countableBasis (hb n)))
  let a : Index → B := fun i ↦ (e i.1 i.2.val).val
  have ha (i : Index) : a i ∈ composant (b i.1) := (e _ _).property.1
  have hs (i j : Index) : a j ∈ composant (a i) ↔ i.1 = j.1 := by
    constructor
    · intro he
      exact hd _ _ (h.mem_composant_trans (ha i)
        (h.mem_composant_trans he (mem_composant_symm (ha j))))
    · intro he
      exact h.mem_composant_trans (mem_composant_symm (ha i)) (he.symm ▸ ha j)
  refine ⟨a, ?_, hs, ?_⟩
  · rintro ⟨m, i⟩ ⟨n, j⟩ he
    have hmn : m = n := (hs ⟨m, i⟩ ⟨n, j⟩).mp (he ▸ mem_composant_self _)
    subst n
    exact congrArg (Sigma.mk m) (Fin.ext ((e m).injective (Subtype.ext he)))
  · rintro W hw ⟨y, hy⟩
    obtain ⟨T, ht, -, htw⟩ := (isBasis_countableBasis B).exists_subset_of_mem_open hy hw
    obtain ⟨n, rfl⟩ := show T ∈ range U from hu ▸ ht
    refine ⟨n, fun i hi ↦ htw ?_⟩
    subst n
    exact (e _ _).property.2

end TopologyByExample.RigidHI
