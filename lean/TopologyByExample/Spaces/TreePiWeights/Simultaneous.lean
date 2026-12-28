/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TreePiWeights.Basic
public import TopologyByExample.Theorems.Katowice
public import TopologyByExample.Theorems.SparseTwin009

/-!
# Simultaneous refinement by finite intersections from countable initial segments

If the dominating number is ℵ₁, a countable product of filters with bases of size at most
ℵ₁ has a family of ℵ₁ simultaneous refinements. Each coordinate uses only a finite intersection
of members of a countable initial segment of its base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.TreePiWeights

open Cardinal CardinalCharacteristics PaperOmegaStar

/-- Eventual domination with a variable finite correction gives pointwise domination. -/
theorem pointwise_dominating (I : Type) [Countable I] :
    ∃ H : Set (I → ℕ), #H ≤ dominatingNumber ∧ ∀ f : I → ℕ, ∃ h ∈ H, f ≤ h := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  obtain ⟨F, hd, hm⟩ := exists_dominating_cardinal_eq
  let s (p : ℕ × F) (i : I) := max p.1 (p.2.val (e i))
  refine ⟨range s, mk_range_le.trans ?_, fun f ↦ ?_⟩
  · have h := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
    rw [mk_prod, lift_id, lift_id, mk_nat, hm, aleph0_mul_eq h]
  let g := extend e f (fun _ ↦ 0)
  obtain ⟨u, hu, hgu⟩ := hd g
  obtain ⟨n, hn⟩ := eventually_atTop.mp hgu
  refine ⟨_, mem_range_self ((Finset.range n).sup g, ⟨u, hu⟩), fun i ↦ ?_⟩
  have heq : g (e i) = f i := he.extend_apply _ _ _
  rw [← heq]
  rcases lt_or_ge (e i) n with h | h
  · exact le_max_of_le_left (Finset.le_sup (f := g) (Finset.mem_range.mpr h))
  exact le_max_of_le_right (hn _ h)

variable {α I : Type}

private theorem enumerate {F : Filter α} (h : SmallBase F ℵ₁) :
    ∃ b : OmegaOne → Set α, (∀ δ, b δ ∈ F) ∧ ∀ A ∈ F, ∃ δ, b δ ⊆ A := by
  obtain ⟨B, hb, hm, hr⟩ := h
  obtain ⟨s, hs, _⟩ := hr _ univ_mem
  have : Nonempty B := ⟨s, hs⟩
  obtain ⟨e⟩ := (Cardinal.le_def B OmegaOne).mp (by rw [mk_ord_toType]; exact hb)
  refine ⟨fun δ ↦ (invFun e δ).val, fun _ ↦ hm _ (invFun e _).property, fun A hA ↦ ?_⟩
  obtain ⟨t, ht, hu⟩ := hr A hA
  exact ⟨e ⟨t, ht⟩, by dsimp only; rw [leftInverse_invFun e.injective _]; exact hu⟩

private theorem list_initial (γ : OmegaOne) :
    ∃ e : ℕ → OmegaOne, ∀ δ, δ < γ → ∃ n, e n = δ := by
  have : Countable (Iic γ) := omegaOne_iic_countable γ
  have : Nonempty (Iic γ) := ⟨γ, mem_Iic.mpr le_rfl⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Iic γ)
  refine ⟨fun n ↦ (e n).val, fun δ hδ ↦ ?_⟩
  obtain ⟨n, hn⟩ := he ⟨δ, mem_Iic.mpr hδ.le⟩
  exact ⟨n, congrArg Subtype.val hn⟩

/-- Simultaneous coordinatewise refinements of a countable family of filter members. -/
theorem simultaneous [Countable I] (hd : dominatingNumber ≤ ℵ₁)
    (F : I → Filter α) (hb : ∀ i, SmallBase (F i) ℵ₁) :
    ∃ B : Set (I → Set α), #B ≤ ℵ₁ ∧ (∀ b ∈ B, ∀ i, b i ∈ F i) ∧
      ∀ A : I → Set α, (∀ i, A i ∈ F i) → ∃ b ∈ B, ∀ i, b i ⊆ A i := by
  choose s hs hr using fun i ↦ enumerate (hb i)
  choose e he using list_initial
  obtain ⟨H, hm, hp⟩ := pointwise_dominating I
  let b (p : OmegaOne × H) (i : I) :=
    ⋂ n ∈ Finset.range (p.2.val i + 1), s i (e p.1 n)
  refine ⟨range b, mk_range_le.trans ?_, ?_, ?_⟩
  · rw [mk_prod, lift_id, lift_id, mk_ord_toType]
    exact (mul_le_mul' le_rfl (hm.trans hd)).trans (mul_eq_self aleph0_lt_aleph_one.le).le
  · rintro _ ⟨p, rfl⟩ i
    exact (biInter_finset_mem _).mpr fun _ _ ↦ hs _ _
  intro A hA
  choose δ hδ using fun i ↦ hr i _ (hA i)
  obtain ⟨γ, hγ⟩ := omegaOne_countable_bdd _ (countable_range δ)
  choose n hn using fun i ↦ he γ (δ i) (hγ (mem_range_self i))
  obtain ⟨h, hh, hnh⟩ := hp n
  refine ⟨_, mem_range_self (γ, ⟨h, hh⟩), fun i ↦ ?_⟩
  refine Subset.trans (iInter₂_subset (n i) (Finset.mem_range.mpr
    (Nat.lt_succ_of_le (hnh i)))) ?_
  rw [hn]
  exact hδ i

end TopologyByExample.TreePiWeights
