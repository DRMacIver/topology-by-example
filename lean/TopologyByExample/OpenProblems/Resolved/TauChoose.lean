/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GammaTau

/-!
# γ-covers inside τ-covers

For second countable Hausdorff spaces `S₁(Τ, Τ)` is equivalent to `S₁(Γ, Γ)` together with the
statement that every open τ-cover contains a γ-cover, and `S₁(Ω, Τ)` is equivalent to the
Gerlits–Nagy property `S₁(Ω, Γ)`. Both components of the first equivalence pass to countable
unions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.TauSelections

open SelectionPrinciples

variable {X : Type}

/-- A sequence of indices with finite fibres along which `Y` is eventually covered gives a
γ-part. -/
theorem gammaPart_of_sequence {ι : Type} {U : ι → Set X} {Y : Set X} (a : ℕ → ι)
    (hf : ∀ m, {j | a j = m}.Finite) (h : ∀ y ∈ Y, {j | y ∉ U (a j)}.Finite) :
    HasGammaPart U Y := by
  refine ⟨range a, fun hfin ↦ ?_, fun y hy ↦ ((h y hy).image a).subset ?_⟩
  · refine infinite_univ (α := ℕ) ((hfin.preimage' fun b _ ↦ hf b).subset fun j _ ↦ ?_)
    exact mem_range_self j
  · rintro _ ⟨⟨j, rfl⟩, hj⟩
    exact mem_image_of_mem a hj

/-- A γ-part of a sequence can be enumerated increasingly. -/
theorem HasGammaPart.exists_strictMono {U : ℕ → Set X} (h : HasGammaPart U univ) :
    ∃ ν : ℕ → ℕ, StrictMono ν ∧ ∀ x, ∀ᶠ m in atTop, x ∈ U (ν m) := by
  obtain ⟨A, hA, hf⟩ := h
  have hν : StrictMono (Nat.nth (· ∈ A)) := Nat.nth_strictMono hA
  refine ⟨_, hν, fun x ↦ ?_⟩
  have hfin := (hf x (mem_univ x)).preimage hν.injective.injOn
  rw [← Nat.cofinite_eq_atTop]
  exact hfin.subset fun m hm ↦ ⟨Nat.nth_mem_of_infinite hA m, hm⟩

variable [TopologicalSpace X]

/-- Every sequence of open sets forming a τ-family has a γ-part. -/
def TauChoose (X : Type) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → IsTauFamily U → HasGammaPart U univ

/-- In second countable Hausdorff spaces with `S₁(Τ, Τ)` every open τ-family has a γ-part. -/
theorem tauChoose_of_tauTau [T2Space X] [SecondCountableTopology X]
    (h : SelectionS1 (tauCovers X) (tauCovers X)) : TauChoose X := by
  intro U ho hU
  by_contra hn
  have hX : Nonempty X := by
    by_contra hne
    rw [not_nonempty_iff] at hne
    exact hn ⟨univ, infinite_univ, fun y ↦ (hne.false y).elim⟩
  obtain ⟨C, D, hC, hD, hCD, hcC, hcD⟩ := hU.exists_disjoint_coinitial hn
  let Z : Bool → Set X := fun b ↦ bif b then C else D
  have hZo (b) : IsOpen (Z b) := by cases b <;> assumption
  have hZc (b) : IsCoinitial U (Z b) := by cases b <;> assumption
  have hZd (b) : Disjoint (Z (!b)) (Z b) := by
    cases b
    · exact hCD
    · exact hCD.symm
  let e : Set ℕ := ⋃ b, {n | Z b ⊆ U n}
  have he : e.Finite := finite_iUnion fun b ↦ by
    by_contra hi
    exact hn ((hZc b).gammaPart ⟨_, hi, fun y hy ↦ finite_empty.subset fun n hs ↦ hs.2 (hs.1 hy)⟩)
  have hout (p : Bool × {n // n ∉ e}) : ∃ x, x ∉ U p.2 ∪ Z p.1 := by
    have hs : ¬Z (!p.1) ⊆ U p.2 := fun hs ↦ p.2.property (mem_iUnion.mpr ⟨_, hs⟩)
    obtain ⟨x, hx, hxU⟩ := not_subset.mp hs
    exact ⟨x, fun hc ↦ hc.elim hxU fun hz ↦ (hZd p.1).le_bot ⟨hx, hz⟩⟩
  choose x hx using hout
  obtain ⟨z, hz⟩ := hU.exists_lower hn (countable_range x)
  let M : Set ℕ := {m | z ∈ U m ∧ m ∉ e}
  let W (b : Bool) (m : M) : Set X := U m ∪ Z b
  have hWf (b) (E : Set X) : {m | W b m = E}.Finite := by
    rcases {m | W b m = E}.eq_empty_or_nonempty with h0 | ⟨n, rfl⟩
    · exact h0 ▸ finite_empty
    · refine ((hz _ (mem_range_self (b, ⟨n, n.property.2⟩))).preimage
        Subtype.val_injective.injOn).subset fun m hm ↦ ⟨m.property.1, fun hxm ↦ ?_⟩
      have hxm' : x (b, ⟨n, n.property.2⟩) ∈ W b m := Or.inl hxm
      rw [hm] at hxm'
      exact hx (b, ⟨n, n.property.2⟩) hxm'
  have hWt (b) : IsTauFamily (W b) := by
    refine ⟨fun y hfin ↦ ?_, fun y y' ↦ ?_⟩
    · refine ((hU.inter_infinite y z).sdiff he) ((hfin.image Subtype.val).subset fun m hm ↦ ?_)
      exact ⟨⟨m, hm.1.1, hm.2⟩, Or.inl hm.1.2, rfl⟩
    · by_cases hy : y ∈ Z b
      · refine Or.inr (finite_empty.subset fun m hm ↦ hm.2 (Or.inr hy))
      by_cases hy' : y' ∈ Z b
      · refine Or.inl (finite_empty.subset fun m hm ↦ hm.2 (Or.inr hy'))
      refine (hU.2 y y').imp (fun hs ↦ ?_) fun hs ↦ ?_
      · exact (hs.preimage Subtype.val_injective.injOn).subset fun m hm ↦
          ⟨hm.1.resolve_right hy, fun hc ↦ hm.2 (Or.inl hc)⟩
      · exact (hs.preimage Subtype.val_injective.injOn).subset fun m hm ↦
          ⟨hm.1.resolve_right hy', fun hc ↦ hm.2 (Or.inl hc)⟩
  have hWr (b) : range (W b) ∈ tauCovers X := by
    refine range_mem_tauCovers (hWf b) (fun m ↦ (ho m).union (hZo b)) (fun m hm ↦ ?_) (hWt b)
    exact hx (b, ⟨m, m.property.2⟩) (hm ▸ mem_univ _ : x (b, ⟨m, m.property.2⟩) ∈ W b m)
  obtain ⟨V, hV, hVτ, hVf⟩ := exists_selection_finite_fibres (ι := ℕ ⊕ ℕ)
    (U := Sum.elim (fun _ ↦ range (W true)) fun _ ↦ range (W false)) h
    (fun _ hU _ hD ↦ tauCovers_sdiff hU hD)
    (by rintro (j | j) <;> exact hWr _) (by rintro (j | j) <;> exact countable_range _)
  have hτ : IsTauFamily V := isTauFamily_of_range hVf hVτ
  choose a ha using fun j ↦ hV (Sum.inl j)
  choose c hc using fun j ↦ hV (Sum.inr j)
  have hfinal (b : Bool) (V' : ℕ → Set X) (a : ℕ → M) (ha : ∀ j, W b (a j) = V' j)
      (hV' : ∀ E, {j | V' j = E}.Finite) (hy : ∀ y ∈ Z (!b), {j | y ∉ V' j}.Finite) : False := by
    refine hn ((hZc (!b)).gammaPart (gammaPart_of_sequence (fun j ↦ (a j : ℕ)) (fun m ↦ ?_)
      fun y hyZ ↦ (hy y hyZ).subset fun j hj ↦ ?_))
    · refine (hV' (U m ∪ Z b)).subset fun j hj ↦ ?_
      rw [mem_ofPred_eq] at hj ⊢
      rw [← ha j, ← hj]
    · rw [mem_ofPred_eq, ← ha j]
      exact fun hm ↦ hm.elim hj fun hzb ↦ (hZd b).le_bot ⟨hyZ, hzb⟩
  have hsum : V = Sum.elim (fun j ↦ V (Sum.inl j)) fun j ↦ V (Sum.inr j) :=
    (Sum.elim_comp_inl_inr V).symm
  rcases separation (hsum ▸ hτ) (C := C) (D := D) (fun j ↦ by rw [← ha j]; exact subset_union_right)
      (fun j ↦ by rw [← hc j]; exact subset_union_right) with hs | hs
  · exact hfinal true _ a ha (fun E ↦ (hVf E).preimage Sum.inl_injective.injOn) hs
  · exact hfinal false _ c hc (fun E ↦ (hVf E).preimage Sum.inr_injective.injOn) hs

/-- If every open τ-family has a γ-part, every τ-cover contains a sequence of members eventually
containing each point. -/
theorem TauChoose.exists_sequence [LindelofSpace X] (h : TauChoose X) {U : Set (Set X)}
    (hU : U ∈ tauCovers X) :
    ∃ G : ℕ → Set X, (∀ m, G m ∈ U) ∧ ∀ x, ∀ᶠ m in atTop, x ∈ G m := by
  obtain ⟨V, hVU, hV, hc⟩ := tauCovers_countable hU
  have hX : Nonempty X := hU.1.toIsCover.nonempty_type
  have hi : V.Infinite := (hV.2.1 hX.some).mono (sep_subset _ _)
  have : Countable V := hc.to_subtype
  have : Infinite V := hi.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ V) := nonempty_equiv_of_countable
  have hr : range (fun n ↦ (e n : Set X)) = V := by
    rw [show (fun n ↦ (e n : Set X)) = Subtype.val ∘ e from rfl, e.surjective.range_comp,
      Subtype.range_coe]
  have ht : IsTauFamily fun n ↦ (e n : Set X) :=
    isTauFamily_of_range (fun E ↦ Set.Subsingleton.finite fun i hi j hj ↦
      e.injective (Subtype.val_injective (hi.trans hj.symm))) (by rwa [hr])
  obtain ⟨ν, -, hν⟩ := (h _ (fun n ↦ hV.1.isOpen _ (e n).property) ht).exists_strictMono
  exact ⟨fun m ↦ e (ν m), fun m ↦ hVU (e _).property, hν⟩

/-- Indexed γ-selections and γ-parts of τ-families give `S₁(Τ, Γ)`. -/
theorem tauGamma_of [LindelofSpace X] (h : SelectsOn (univ : Set X)) (hc : TauChoose X) :
    SelectionS1 (tauCovers X) (gammaCovers X) := by
  intro U hU
  choose G hG hGe using fun n ↦ hc.exists_sequence (hU n)
  obtain ⟨g, hg⟩ := h G (fun n m ↦ (hU n).1.isOpen _ (hG n m)) fun x n ↦ hGe n x
  exact ⟨fun n ↦ G n (g n), fun n ↦ hG n _, range_mem_gammaCovers_of_eventually _
    (fun n ↦ (hU n).1.isOpen _ (hG n _)) (fun n hn ↦ (hU n).1.not_univ (hn ▸ hG n _))
    fun x ↦ hg x (mem_univ x)⟩

/-- The components of `S₁(Τ, Τ)`. -/
theorem tauTau_iff [T2Space X] [SecondCountableTopology X] :
    SelectionS1 (tauCovers X) (tauCovers X) ↔ SelectsOn (univ : Set X) ∧ TauChoose X :=
  ⟨fun h ↦ ⟨selectsOn_univ_of_gammaTau (selectionS1_mono h gammaCovers_subset_tauCovers subset_rfl),
    tauChoose_of_tauTau h⟩,
    fun h ↦ selectionS1_mono (tauGamma_of h.1 h.2) subset_rfl gammaCovers_subset_tauCovers⟩

/-- `S₁(Τ, Τ)` and `S₁(Τ, Γ)` coincide. -/
theorem tauTau_iff_tauGamma [T2Space X] [SecondCountableTopology X] :
    SelectionS1 (tauCovers X) (tauCovers X) ↔ SelectionS1 (tauCovers X) (gammaCovers X) :=
  ⟨fun h ↦ tauGamma_of (tauTau_iff.mp h).1 (tauTau_iff.mp h).2,
    fun h ↦ selectionS1_mono h subset_rfl gammaCovers_subset_tauCovers⟩

/-- `S₁(Ω, Τ)` and the Gerlits–Nagy property coincide. -/
theorem omegaTau_iff_omegaGamma [T2Space X] [SecondCountableTopology X] :
    SelectionS1 (omegaCovers X) (tauCovers X) ↔ SelectionS1 (omegaCovers X) (gammaCovers X) := by
  refine ⟨fun h ↦ ?_, fun h ↦ selectionS1_mono h subset_rfl gammaCovers_subset_tauCovers⟩
  obtain ⟨-, hc⟩ := tauTau_iff.mp (selectionS1_mono h tauCovers_subset_omegaCovers subset_rfl)
  refine selectionS1_of_omegaGamma fun U hU ↦ ?_
  obtain ⟨V, hV, hVτ⟩ := h (fun _ ↦ U) fun _ ↦ hU
  obtain ⟨G, hG, hGe⟩ := hc.exists_sequence hVτ
  have hGU (m) : G m ∈ U := range_subset_iff.mpr hV (hG m)
  exact ⟨range G, range_subset_iff.mpr hGU, range_mem_gammaCovers_of_eventually G
    (fun m ↦ hU.1.isOpen _ (hGU m)) (fun m hm ↦ hU.1.not_univ (hm ▸ hGU m)) hGe⟩

/-- γ-parts of τ-families pass from countably many continuous images to the whole space. -/
theorem tauChoose_of_pieces {κ : Type} [Countable κ] {A : κ → Type}
    [∀ k, TopologicalSpace (A k)] (f : ∀ k, A k → X) (hf : ∀ k, Continuous (f k))
    (hc : ∀ x, ∃ k a, f k a = x) (h : ∀ k, TauChoose (A k)) : TauChoose X := by
  intro U ho hU
  by_contra hn
  have hu : ⋃ k, range (f k) = univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hc x)
  have hex : ∃ k, IsCoinitial U (range (f k)) := by
    by_contra! hk
    refine hU.not_coinitial_iUnion (Y := fun k ↦ range (f k)) hn hk ?_
    rw [hu]
    exact fun x ↦ ⟨x, mem_univ x, by simp⟩
  obtain ⟨k, hk⟩ := hex
  obtain ⟨B, hB, hBf⟩ := h k _ (fun n ↦ (ho n).preimage (hf k)) (hU.preimage (f k))
  refine hn (hk.gammaPart ⟨B, hB, ?_⟩)
  rintro _ ⟨a, rfl⟩
  exact hBf a (mem_univ a)

/-- `S₁(Τ, Τ)` passes from countably many continuous images to the whole space. -/
theorem tauTau_of_pieces [T2Space X] [SecondCountableTopology X] {κ : Type} [Countable κ]
    {A : κ → Type} [∀ k, TopologicalSpace (A k)] [∀ k, T2Space (A k)]
    [∀ k, SecondCountableTopology (A k)] (f : ∀ k, A k → X) (hf : ∀ k, Continuous (f k))
    (hc : ∀ x, ∃ k a, f k a = x) (h : ∀ k, SelectionS1 (tauCovers (A k)) (tauCovers (A k))) :
    SelectionS1 (tauCovers X) (tauCovers X) :=
  tauTau_iff.mpr ⟨selectsOn_of_pieces f hf hc fun k ↦ (tauTau_iff.mp (h k)).1,
    tauChoose_of_pieces f hf hc fun k ↦ (tauTau_iff.mp (h k)).2⟩

end TopologyByExample.OpenProblems.Resolved.TauSelections
