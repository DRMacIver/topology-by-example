/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerPoints.Missing
public import TopologyByExample.Forcing.MartinAxiom.Statement

/-!
# Avoiding a small family of partial selectors

Under Martin's axiom for ℵ₁ dense sets, a family of at most ℵ₁ partial
selectors closed under taking tails is eventually avoided by some set
meeting every row. It is dense to add a tail of any given selector.
Using the finiteness of each row, one can omit the entire union of
the conditions in a filter meeting these dense sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TowerPoints

open TransitiveModel RowHitting PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {e Γ : ZFSet.{u}}

private def ContainsTail (H F : ZFSet.{u}) : Prop :=
  ∃ j ∈ ZFSet.omega, ∃ K ∈ F, ∀ i ∈ H, i ∉ j → i ∈ K

variable (h : Rows e) (he : e ∈ V) (hΓ : Γ ∈ V)

private theorem dense_tail (hs : ∀ H ∈ Γ, Sparse e H)
    (ht : ∀ H ∈ Γ, ∀ j ∈ ZFSet.omega, H \ j ∈ Γ) :
    ∀ H ∈ Γ, ∀ F ∈ (missingPoset h he hΓ).P,
      ∃ G, (missingPoset h he hΓ).Le G F ∧ ContainsTail H G := by
  intro H hH F hF
  obtain ⟨hf, hL⟩ := (mem_missing h he hΓ).mp hF
  obtain ⟨k, hk⟩ := ENat.ne_top_iff_exists.mp
    (Set.encard_ne_top_iff.mpr (finite_of_mem_finSubsetsIn hΓ hf))
  obtain ⟨j, hj, hcut⟩ := h.exists_cut k
  have hK := insert_mem_finSubsetsIn hΓ (ht H hH j hj) hf
  refine ⟨insert (H \ j) F, ForcingPoset.ofExtension_le.mpr ⟨(mem_missing h he hΓ).mpr
    ⟨hK, leaves_iff.mpr fun n ↦ ?_⟩, hF, fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩,
    j, hj, _, ZFSet.mem_insert _ _, fun _ hi hn ↦ ZFSet.mem_sdiff.mpr ⟨hi, hn⟩⟩
  by_cases hn : n < k
  · obtain ⟨i, hi, hiF⟩ := leaves_iff.mp hL n
    refine ⟨i, hi, fun K hK hiK ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hK with rfl | hK
    · exact (ZFSet.mem_sdiff.mp hiK).2 (hcut n hn i hi)
    exact hiF _ hK hiK
  refine h.missing (fun _ ha ↦ hs _ (subset_of_mem_finSubsetsIn hΓ hK ha)) ?_
  refine lt_of_le_of_lt (Set.encard_le_encard (show {x | x ∈ insert (H \ j) F} ⊆
    insert (H \ j) {x | x ∈ F} from fun _ hx ↦ ZFSet.mem_insert_iff.mp hx)) ?_
  refine lt_of_le_of_lt (Set.encard_insert_le _ _) ?_
  rw [← hk]
  exact_mod_cast (show k + 1 < n + 2 by omega)

private theorem leaves_union {G : ZFSet.{u}} (hsub : G ⊆ (missingPoset h he hΓ).P)
    (ho : (missingPoset h he hΓ).one ∈ G)
    (hd : ∀ p ∈ G, ∀ q ∈ G, ∃ r ∈ G,
      (missingPoset h he hΓ).Le r p ∧ (missingPoset h he hΓ).Le r q) :
    MeetsSet e (ZFSet.sep (fun i ↦ ∀ F ∈ G, ∀ H ∈ F, i ∉ H) ZFSet.omega) := by
  refine ⟨ZFSet.sep_subset, fun m hm ↦ ?_⟩
  by_contra hno
  have hc (S : Set ZFSet.{u}) (hf : S.Finite) :
      S ⊆ row e m → ∃ F ∈ G, ∀ i ∈ S, ∃ H ∈ F, i ∈ H := by
    induction S, hf using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨_, ho, fun i hi ↦ hi.elim⟩
    | @insert i S _ _ ih =>
      intro hS
      have hi := hS (Set.mem_insert _ _)
      have hb : ¬∀ F ∈ G, ∀ H ∈ F, i ∉ H :=
        fun ha ↦ hno ⟨i, ZFSet.mem_sep.mpr ⟨hi.1, ha⟩, hi.2⟩
      push Not at hb
      obtain ⟨F, hF, H, hH, hiH⟩ := hb
      obtain ⟨K, hK, hcov⟩ := ih ((Set.subset_insert _ _).trans hS)
      obtain ⟨L, hL, hLF, hLK⟩ := hd F hF K hK
      refine ⟨L, hL, Set.forall_mem_insert.mpr ⟨⟨H,
        (ForcingPoset.ofExtension_le.mp hLF).2.2 hH, hiH⟩, fun a ha ↦ ?_⟩⟩
      obtain ⟨B, hB, haB⟩ := hcov a ha
      exact ⟨B, (ForcingPoset.ofExtension_le.mp hLK).2.2 hB, haB⟩
  obtain ⟨F, hF, hcov⟩ := hc _ (h.finite m hm) Set.Subset.rfl
  obtain ⟨i, hi, hmi, hiF⟩ := ((mem_missing h he hΓ).mp (hsub hF)).2 m hm
  obtain ⟨H, hH, hiH⟩ := hcov i ⟨hi, hmi⟩
  exact hiF H hH hiH

include h he hΓ in
/-- Under Martin's axiom, a small family closed under tails can be avoided eventually. -/
theorem Rows.exists_avoiding (hs : ∀ H ∈ Γ, Sparse e H)
    (ht : ∀ H ∈ Γ, ∀ j ∈ ZFSet.omega, H \ j ∈ Γ)
    (hi : HasInjectionIn V Γ (aleph1In V)) (hma : MartinAxiomAleph1In V) :
    ∃ t ∈ V, MeetsSet e t ∧ ∀ H ∈ Γ, ∃ j ∈ ZFSet.omega, ∀ i ∈ H, i ∈ t → i ∈ j := by
  let P := missingPoset h he hΓ
  have h1 := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  have hf : HasFiltersFor V P (aleph1In V) := hma P (missing_hasCCC h he hΓ hs)
    (hasInjectionIn_trans P.P_mem (finSubsetsIn_mem hΓ) h1
      (hasInjectionIn_of_subset P.P_mem ZFSet.sep_subset)
      (hasInjectionIn_finSubsetsIn hΓ h1 isCardinalIn_aleph1In omega_subset_aleph1In hi))
  obtain ⟨G, hG, hg, ho, -, hd, hm⟩ := hf.exists_filter h1 hΓ hi (R := ContainsTail)
    (by unfold ContainsTail; zfdef) (dense_tail h he hΓ hs ht)
  refine ⟨_, sep_mem_of_definable ?_ hw, leaves_union h he hΓ hg ho hd, fun H hH ↦ ?_⟩
  · zfdef
  obtain ⟨F, hF, j, hj, K, hK, h⟩ := hm H hH
  exact ⟨j, hj, fun i hi hit ↦ Classical.byContradiction fun hn ↦
    (ZFSet.mem_sep.mp hit).2 F hF K hK (h i hi hn)⟩

end TopologyByExample.Forcing.TowerPoints
