/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Sheets

/-!
# A threshold for weak separation in consecutive powers

For any neighbourhood assignment along a family of size 𝔟 in the nth power, two distinct
indices give mutual membership. The next power has a closed discrete set of size 𝔟.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Cardinal Order Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.TodorcevicPairs

/-- A space is weakly separated if it has an open neighbourhood assignment such that no
two distinct points lie in one another's assigned neighbourhoods. -/
def WeaklySeparated (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ U : X → Set X, (∀ x, IsOpen (U x) ∧ x ∈ U x) ∧
    ∀ x y, x ≠ y → x ∉ U y ∨ y ∉ U x

namespace Threshold

local notation "Γ" => BoundingIndex
attribute [local instance] Scale.nonempty

variable {n : ℕ}

private theorem spare (c : Fin n → Fin (n + 1)) :
    ∃ d : Fin (n + 1), ∀ i, c i ≠ d := by
  by_contra! h
  have h' := Fintype.card_le_of_surjective c h
  simp only [Fintype.card_fin] at h'
  exact (Nat.lt_succ_self n).not_ge h'

private theorem enumerate {m : ℕ} {F : Finset Γ} (h : F.card = m) :
    ∃ z : Fin m → Γ, ∀ a ∈ F, ∃ k, z k = a := by
  let e := Finset.equivFinOfCardEq h
  exact ⟨fun k ↦ (e.symm k).val, fun a ha ↦
    ⟨e ⟨a, ha⟩, congrArg Subtype.val (e.symm_apply_apply ⟨a, ha⟩)⟩⟩

/-- On the nth power every neighbourhood assignment indexed by 𝔟 has a mutual pair.
The family need not be injectively indexed. -/
theorem mutual_pair (x : Γ → Fin n → Space n) (U : Γ → Set (Fin n → Space n))
    (hU : ∀ a, U a ∈ 𝓝 (x a)) :
    ∃ a b, a ≠ b ∧ x a ∈ U b ∧ x b ∈ U a := by
  classical
  choose F hF using fun a ↦ finite_power_tests inducing (hU a)
  obtain ⟨t, _, ht, ⟨A, m⟩, ht'⟩ := stabilize Scale.uncountable_cof IsCofinal.univ
    (fun a ↦ ((F a).toLeft, (F a).toRight.card))
  choose! z hz using fun a ha ↦ enumerate (show (F a).toRight.card = m from
    congrArg Prod.snd (ht' a ha))
  let key (a : Γ) :=
    ((fun i ↦ (x a i).sheet), fun i (j : A) ↦ read (x a i) (.inl j.val))
  obtain ⟨s, hst, hs, ⟨c, v⟩, hc⟩ := stabilize Scale.uncountable_cof ht key
  obtain ⟨d, hd⟩ := spare c
  have he (a : Γ) (ha : a ∈ s) (i : Fin n) : (x a i).sheet = c i :=
    congrFun (congrArg Prod.fst (hc a ha)) i
  have hv (a : Γ) (ha : a ∈ s) (i : Fin n) (j : ℕ) (hj : j ∈ A) :
      read (x a i) (.inl j) = v i ⟨j, hj⟩ :=
    congrFun (congrFun (congrArg Prod.snd (hc a ha)) i) ⟨j, hj⟩
  let y (a : Γ) : Fin n ⊕ Fin m → Γ := Sum.elim (fun i ↦ (x a i).rank) (z a)
  have hit (a : Γ) (ha : a ∈ s) (b : Γ) (hb : b ∈ s)
      (h : ∀ i k, Scale.shade d.val (x a i).rank (z b k) =
        Scale.shade d.val (x b i).rank (z b k)) : x a ∈ U b := by
    apply hF b
    rintro i (j | w) hj
    · have hj' : j ∈ A := by
        rw [← show (F b).toLeft = A from congrArg Prod.fst (ht' b (hst hb))]
        exact Finset.mem_toLeft.mpr hj
      exact (hv a ha i j hj').trans (hv b hb i j hj').symm
    · obtain ⟨k, rfl⟩ := hz b (hst hb) w (Finset.mem_toRight.mpr hj)
      have hne (r : Γ) (hr : r ∈ s) : (x r i).sheet ≠ d := (he r hr i).trans_ne (hd i)
      rw [read, read, test_of_spare _ _ (hne a ha), test_of_spare _ _ (hne b hb),
        h i k, he a ha, he b hb]
  obtain ⟨a, ha, b, hb, hne, h⟩ := Scale.matching hs y d.val
  refine ⟨a, b, hne, hit a ha b hb (fun i k ↦ (h (.inl i) (.inr k)).2),
    hit b hb a ha (fun i k ↦ ?_)⟩
  rw [Scale.shade_comm, Scale.shade_comm _ (x a i).rank]
  exact (h (.inr k) (.inl i)).1

/-- Every weakly separated subspace of the lower power is smaller than 𝔟. -/
theorem small {S : Set (Fin n → Space n)} (hS : WeaklySeparated S) :
    #S < boundingNumber := by
  by_contra! h
  have hle : #Γ ≤ #S := cardinal_boundingIndex.le.trans h
  let e : Γ ↪ S := Classical.choice hle
  obtain ⟨V, hv, hs⟩ := hS
  choose U hU he using fun a ↦ isOpen_induced_iff.mp (hv (e a)).1
  have hm (a : Γ) : U a ∈ 𝓝 (e a).val := by
    apply (hU a).mem_nhds
    change e a ∈ Subtype.val ⁻¹' U a
    rw [he]
    exact (hv _).2
  obtain ⟨a, b, hne, ha, hb⟩ := mutual_pair (fun a ↦ (e a).val) U hm
  change e a ∈ Subtype.val ⁻¹' U b at ha
  change e b ∈ Subtype.val ⁻¹' U a at hb
  rw [he] at ha hb
  exact (hs _ _ (e.injective.ne hne)).elim (fun h ↦ h ha) (fun h ↦ h hb)

/-- Todorčević's consecutive powers theorem, including all n greater than one. -/
theorem exists_space (n : ℕ) :
    ∃ (X : Type) (_ : TopologicalSpace X), #X = boundingNumber ∧ T2Space X ∧
      ZeroDimensionalSpace X ∧
      (∀ S : Set (Fin n → X), WeaklySeparated S → #S < boundingNumber) ∧
      ∃ D : Set (Fin (n + 1) → X), #D = boundingNumber ∧ IsClosed D ∧ IsDiscrete D :=
  ⟨Space n, inferInstance, cardinality n, inferInstance, inferInstance, fun _ ↦ small,
    diagonal n, cardinality_diagonal n, isClosed_diagonal n, isDiscrete_diagonal n⟩

end Threshold

end TopologyByExample.TodorcevicPairs
