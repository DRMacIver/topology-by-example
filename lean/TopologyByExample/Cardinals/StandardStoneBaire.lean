/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Attaching Baire space to the chosen free ultrafilter

Basic neighbourhoods on Baire space are accompanied by an ultrafilter
member. For a network, one can keep the two families separate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter TopologicalSpace UltrafilterBaireExtension

private theorem trace (U : Set UltrafilterBaireExtension) (ho : IsOpen U)
    (hn : U.Nonempty) : nat ⁻¹' U ∈ hyperfilter ℕ :=
  (ho.resolve_left hn.ne_empty).1

private def joinOpen (A : Set ℕ) (V : Set (ℕ → ℕ)) := nat '' A ∪ seq '' V

private theorem isOpen_joinOpen {A : Set ℕ} (ha : A ∈ hyperfilter ℕ)
    {V : Set (ℕ → ℕ)} (hv : IsOpen V) : IsOpen (joinOpen A V) := by
  refine Or.inr ⟨mem_of_superset ha fun n hn ↦ Or.inl (mem_image_of_mem nat hn), ?_⟩
  have he : UltrafilterBaireExtension.seq ⁻¹' joinOpen A V = V := by ext; simp [joinOpen]
  rwa [he]

private theorem open_nat (A : Set ℕ) (ha : A ∈ hyperfilter ℕ) : IsOpen (nat '' A) := by
  simpa [joinOpen] using isOpen_joinOpen ha (isOpen_empty (X := ℕ → ℕ))

theorem ultraBaire_size : #UltrafilterBaireExtension = 𝔠 := by
  have he : #(ℕ → ℕ) = 𝔠 := by
    rw [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]
  refine le_antisymm ?_ (he.ge.trans (mk_le_of_injective seq_injective))
  have hs : Set.univ ⊆ range nat ∪ range seq := by
    rintro (n | x) _
    exacts [Or.inl (mem_range_self n), Or.inr (mem_range_self x)]
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hs).trans ((mk_union_le _ _).trans
    ((add_le_add (mk_range_le.trans (mk_nat.trans_le aleph0_le_continuum))
      (mk_range_le.trans_eq he)).trans_eq (add_eq_self aleph0_le_continuum)))

theorem ultraBaire_piCharacter : hyperCharacter ≤ piCharacter UltrafilterBaireExtension :=
  ultraCharacter_le_piCharacter_of_trace hyperfilter_le_cofinite nat_injective open_nat
    (fun U ho hn _ ↦ trace U ho hn)

private theorem baire_basis :
    ∃ B : Set (Set (ℕ → ℕ)), IsTopologicalBasis B ∧ #B ≤ ℵ₀ :=
  (weight_le_iff le_rfl).mp (weight_eq_aleph0_iff.mpr inferInstance).le

theorem ultraBaire_networkWeight : networkWeight UltrafilterBaireExtension ≤ ℵ₀ := by
  obtain ⟨B, hb, hc⟩ := baire_basis
  let N := range (fun n ↦ ({nat n} : Set UltrafilterBaireExtension)) ∪ Set.image seq '' B
  refine (networkWeight_le_iff le_rfl).mpr
    ⟨N, ?_, le_aleph0_iff_set_countable.mpr ((countable_range _).union
      ((le_aleph0_iff_set_countable.mp hc).image _))⟩
  rintro (n | x) U ho hx
  · exact ⟨_, Or.inl (mem_range_self n), mem_singleton _, singleton_subset_iff.mpr hx⟩
  obtain ⟨V, hv, hm, hs⟩ := hb.exists_subset_of_mem_open
    (show x ∈ UltrafilterBaireExtension.seq ⁻¹' U from hx)
        (ho.resolve_left (nonempty_of_mem hx).ne_empty).2
  exact ⟨_, Or.inr (mem_image_of_mem _ hv), mem_image_of_mem _ hm, image_subset_iff.mpr hs⟩

theorem ultraBaire_weight : weight UltrafilterBaireExtension ≤ hyperCharacter := by
  have hk := aleph0_le_hyperCharacter
  obtain ⟨B, hb, hc⟩ := baire_basis
  obtain ⟨C, hm, hr, hd⟩ := (ultraCharacter_le_iff (hyperfilter ℕ)).mp (le_refl hyperCharacter)
  let W := fun p : (ℕ × C) × (insert (∅ : Set (ℕ → ℕ)) B : Set (Set (ℕ → ℕ))) ↦
    joinOpen (insert p.1.1 p.1.2.val) p.2.val
  refine (weight_le_iff hk).mpr ⟨range W, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,
    mk_range_le.trans ?_⟩
  · rintro _ ⟨⟨⟨n, b⟩, ⟨V, hV⟩⟩, rfl⟩
    apply isOpen_joinOpen (mem_of_superset (hm _ b.property) (subset_insert n _))
    exact hV.elim (fun h ↦ h.symm ▸ isOpen_empty) (fun h ↦ hb.isOpen h)
  · intro x U hx ho
    have hu := trace U ho ⟨x, hx⟩
    obtain ⟨A, ha, hs⟩ := hr _ hu
    cases x with
    | nat n =>
      refine ⟨_, mem_range_self ((n, (⟨A, ha⟩ : C)), ⟨∅, mem_insert _ _⟩),
        Or.inl (mem_image_of_mem _ (mem_insert _ _)), ?_⟩
      exact union_subset (image_subset_iff.mpr (insert_subset hx hs)) (by simp)
    | seq y =>
      obtain ⟨V, hV, hy, hv⟩ := hb.exists_subset_of_mem_open
        (show y ∈ UltrafilterBaireExtension.seq ⁻¹' U from hx)
        (ho.resolve_left (nonempty_of_mem hx).ne_empty).2
      obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem hu
      refine ⟨_, mem_range_self ((n, (⟨A, ha⟩ : C)), ⟨V, mem_insert_of_mem _ hV⟩),
        Or.inr (mem_image_of_mem _ hy), ?_⟩
      exact union_subset (image_subset_iff.mpr (insert_subset hn hs)) (image_subset_iff.mpr hv)
  simp only [mk_prod, lift_id]
  have he := le_aleph0_iff_set_countable.mpr
    ((le_aleph0_iff_set_countable.mp hc).insert (∅ : Set (ℕ → ℕ)))
  exact (mul_le_mul' ((mul_le_mul' (mk_nat.trans_le hk) hd).trans_eq (mul_eq_self hk))
    (he.trans hk)).trans_eq (mul_eq_self hk)

theorem ultraBaire_pseudocharacter : pseudocharacter UltrafilterBaireExtension ≤ ℵ₀ := by
  rw [pseudocharacter_le_iff le_rfl]
  intro x
  let T (i : ℕ) := ({i}ᶜ : Set ℕ)
  have ht (i : ℕ) : T i ∈ hyperfilter ℕ :=
    hyperfilter_le_cofinite (finite_singleton i).compl_mem_cofinite
  cases x with
  | nat n =>
    let V := fun i ↦ nat '' insert n (T i)
    refine ⟨range V, ?_, ?_, mk_range_le.trans_eq mk_nat⟩
    · rintro _ ⟨i, rfl⟩
      exact open_nat _ (mem_of_superset (ht i) (subset_insert _ _))
    rw [sInter_range]
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr
      (mem_iInter.mpr fun i ↦ mem_image_of_mem _ (mem_insert _ _)))
    rintro (m | f) h
    · simpa [V, T] using mem_iInter.mp h m
    simpa [V] using mem_iInter.mp h 0
  | seq f =>
    let V := fun i ↦ joinOpen (T i) {g | g i = f i}
    refine ⟨range V, ?_, ?_, mk_range_le.trans_eq mk_nat⟩
    · rintro _ ⟨i, rfl⟩
      exact isOpen_joinOpen (ht i)
        ((isOpen_discrete ({f i} : Set ℕ)).preimage (continuous_apply (A := fun _ : ℕ ↦ ℕ) i))
    rw [sInter_range]
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr
      (mem_iInter.mpr fun i ↦ Or.inr (mem_image_of_mem _ rfl)))
    rintro (m | g) h
    · simpa [V, T, joinOpen] using mem_iInter.mp h m
    exact congrArg UltrafilterBaireExtension.seq
      (funext fun i ↦ by simpa [V, joinOpen] using mem_iInter.mp h i)

assert_standard_axioms ultraBaire_weight
assert_standard_axioms ultraBaire_networkWeight
assert_standard_axioms ultraBaire_pseudocharacter

end TopologyByExample.Cardinals.Standard
