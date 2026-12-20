/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle027
import all TopologyByExample.Theorems.LeafBundle027

/-!
# Bounding the cardinality of a space with a Gδ diagonal

For each ordered pair of distinct points, choose a member of the diagonal
sequence missing the pair. A monochromatic sequence has no accumulation point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.PiBounds

open CardinalFunctions.SuccessorStages

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Countable extent and a Gδ diagonal bound cardinality by the continuum. -/
theorem extent_diagonal (hd : IsGδ (diagonal X))
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : #X ≤ 𝔠 := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · simp only [mk_eq_zero, zero_le]
  by_contra hn
  obtain ⟨W, ho, hw⟩ := hd.eq_iInter_nat
  have miss (x y : X) (hne : x ≠ y) : ∃ n, (x, y) ∉ W n := by
    by_contra! h
    exact hne (show (x, y) ∈ diagonal X from hw.symm ▸ mem_iInter.mpr h)
  have small (z : X) (n : ℕ) : ∃ U ∈ 𝓝 z, U ×ˢ U ⊆ W n := by
    have hz : (z, z) ∈ ⋂ k, W k := hw ▸ (show (z, z) ∈ diagonal X from rfl)
    obtain ⟨U, hu, V, hv, hs⟩ := mem_nhds_prod_iff.mp ((ho n).mem_nhds (mem_iInter.mp hz n))
    exact ⟨U ∩ V, inter_mem hu hv, fun _ h ↦ hs ⟨h.1.1, h.2.2⟩⟩
  choose! k hk using miss
  let c (x y : X) : ℕ × ℕ := (k x y, 0)
  obtain ⟨x, y, -, hc⟩ := pattern c hn
  let I := Stage (ℵ₀ : Cardinal.{u})
  have hi : Function.Injective x := by
    intro i j he
    exact le_antisymm (not_lt.mp (fun h ↦ (hc _ _ h).1 he.symm))
      (not_lt.mp (fun h ↦ (hc _ _ h).1 he))
  let A (n : ℕ) := {i : I | k (x i) y = n}
  have ha (n : ℕ) : (A n).Countable := by
    suffices (x '' A n).Countable from countable_of_injective_of_countable_image hi.injOn this
    by_contra h
    obtain ⟨z, hz⟩ := he _ h
    rw [accPt_principal_iff_nhdsWithin, ← mem_closure_iff_nhdsWithin_neBot] at hz
    obtain ⟨U, hu, hs⟩ := small z n
    obtain ⟨_, hui, ⟨i, hai, rfl⟩, hne⟩ := mem_closure_iff_nhds.mp hz U hu
    obtain ⟨V, hv, ht⟩ := small z (k (x i) z)
    obtain ⟨_, ⟨huj, hvj⟩, ⟨j, haj, rfl⟩, -⟩ :=
      mem_closure_iff_nhds.mp hz _ (inter_mem hu hv)
    have hbad (a b : I) (ha : a ∈ A n) (hab : a < b) (hua : x a ∈ U) (hub : x b ∈ U) :
        False := by
      have hk' : k (x a) (x b) = n := (congrArg Prod.fst (hc _ _ hab).2).trans ha
      exact hk _ _ (hc _ _ hab).1 (hk'.symm ▸ hs ⟨hua, hub⟩)
    rcases lt_trichotomy i j with hij | rfl | hij
    · exact hbad _ _ hai hij hui huj
    · exact hk _ _ (show x i ≠ z from hne) (ht ⟨hvj, mem_of_mem_nhds hv⟩)
    · exact hbad _ _ haj hij huj hui
  have hall : (univ : Set I).Countable := (countable_iUnion ha).mono fun i _ ↦
    mem_iUnion.mpr ⟨k (x i) y, rfl⟩
  have hle := le_aleph0_iff_set_countable.mpr hall
  rw [mk_univ, cardinal_stage] at hle
  exact (Order.lt_succ _).not_ge hle

end TopologyByExample.PiBounds
