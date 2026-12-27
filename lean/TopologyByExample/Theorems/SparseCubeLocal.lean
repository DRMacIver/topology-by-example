/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeSize
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Local bases and compact sets in sparse powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.SparseCube

open Cardinals Sapirovskii

namespace Model

variable {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Zero Y]
    (M : Model X D Y) [Nontrivial Y]

include M in
/-- Each member of a local π-base can restrict only finitely many coordinates. -/
theorem local_pi [T1Space Y] [SecondCountableTopology Y] (hd : #D = 𝔠) (x : X) :
    localPiCharacter X x = 𝔠 := by
  apply le_antisymm
  · have h : localPiCharacter X x ≤ piCharacter X :=
      (le_ciSup bddAbove_of_small x).trans (le_max_right _ _)
    exact h.trans ((piCharacter_le_character _).trans
      ((character_le_weight _).trans (M.weight_le hd)))
  rw [localPiCharacter_eq_topPiCharacterAt]
  apply le_topPiCharacterAt_iff.mpr
  intro B hB
  choose K hk using fun U : B ↦ M.free (hB.1 _ U.property).1 (hB.1 _ U.property).2
  have hs : (univ : Set D) ⊆ ⋃ U : B, (↑(K U) : Set D) := by
    intro d _
    obtain ⟨v, hv⟩ := exists_ne (M.f x d)
    have ho : IsOpen {z | M.f z d ≠ v} :=
      isClosed_singleton.isOpen_compl.preimage (M.eval d)
    obtain ⟨U, hu, hsub⟩ := hB.2 _ ho hv.symm
    apply mem_iUnion.mpr
    refine ⟨⟨U, hu⟩, ?_⟩
    by_contra hn
    obtain ⟨y, hy, he⟩ := hk ⟨U, hu⟩ d hn v
    exact hsub hy he
  have hl := (mk_le_mk_of_subset hs).trans (mk_iUnion_le _)
  rw [mk_univ, hd] at hl
  have hω : ℵ₀ ≤ max ℵ₀ #B := le_max_left _ _
  have hk' : (⨆ U : B, #(↑(K U) : Set D)) ≤ ℵ₀ :=
    ciSup_le' fun U ↦ le_aleph0_iff_set_countable.mpr (K U).countable_toSet
  have h := hl.trans ((mul_le_mul' (le_max_right _ _) (hk'.trans hω)).trans_eq (mul_eq_self hω))
  exact (le_max_iff.mp h).resolve_left aleph0_lt_continuum.not_ge

include M in
/-- In particular there is no countable local π-base. -/
theorem not_pi [T1Space Y] [SecondCountableTopology Y] (hd : #D = 𝔠) :
    ¬CountablePiCharacter X := by
  intro h
  obtain ⟨x, _⟩ := M.origin
  have he := topPiCharacterAt_le_aleph0_iff.mpr (h.out x)
  rw [← localPiCharacter_eq_topPiCharacterAt, M.local_pi hd] at he
  exact aleph0_lt_continuum.not_ge he

include M in
/-- No countable intersection of open sets isolates zero. -/
theorem not_gdelta [Uncountable D] : ¬∀ x : X, IsGδ ({x} : Set X) := by
  classical
  intro h
  obtain ⟨x, hx⟩ := M.origin
  obtain ⟨U, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp (h x)
  have hu (n) : x ∈ U n := mem_iInter.mp (he ▸ mem_singleton x) n
  choose F hf using fun n ↦ M.control (ho n) (hu n)
  obtain ⟨d, _, hd⟩ := not_subset.mp fun h ↦
    not_countable_univ ((countable_iUnion fun n ↦ (F n).countable_toSet).mono h)
  obtain ⟨v, hv⟩ := exists_ne (0 : Y)
  let a : D → Y := update 0 d v
  have hs : support a ⊆ {d} := by
    intro i hi
    by_contra hn
    exact hi (update_of_ne hn _ _)
  obtain ⟨y, hy⟩ := M.finite a ((finite_singleton _).subset hs)
  have hi : y ∈ ⋂ n, U n := by
    refine mem_iInter.mpr fun n ↦ hf n y ?_
    rw [hy, hx]
    exact fun i h ↦ update_of_ne (ne_of_mem_of_not_mem (mem_iUnion.mpr ⟨n, h⟩) hd) _ _
  have hxy : y = x := mem_singleton_iff.mp (he.symm ▸ hi)
  rw [hxy, hx] at hy
  exact hv ((update_self _ _ _).symm.trans (congrFun hy.symm d))

include M in
/-- A compact set with interior would have a point of uncountable support
in its compact image. -/
theorem nowhere [Uncountable D] [T2Space Y] : NowhereLocallyCompactSpace X := by
  classical
  constructor
  intro K hk
  rw [eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨F, hf⟩ := M.control isOpen_interior hx
  obtain ⟨v, hv⟩ := exists_ne (0 : Y)
  let y (i : D) := if i ∈ F then M.f x i else v
  have hy : y ∈ M.f '' K := by
    rw [← (hk.image M.embedding.continuous).isClosed.closure_eq]
    apply mem_closure_iff.mpr
    intro U ho hu
    obtain ⟨G, V, hV, hs⟩ := isOpen_pi_iff.mp ho _ hu
    obtain ⟨z, hz⟩ := M.realize y (F ∪ G)
    refine ⟨_, hs ?_, z, interior_subset (hf z ?_), rfl⟩
    · intro i hi
      rw [hz (Finset.mem_union_right _ hi)]
      exact (hV i hi).2
    · exact fun i hi ↦ (hz (Finset.mem_union_left _ hi)).trans (ite_eq_left hi)
  obtain ⟨z, _, hz⟩ := hy
  apply not_countable_univ ((F.countable_toSet.union (M.small z)).mono ?_)
  intro i _
  by_cases hi : i ∈ F
  · exact .inl hi
  exact .inr (((congrFun hz i).trans (ite_eq_right hi)).trans_ne hv)

end Model

end TopologyByExample.SparseCube
