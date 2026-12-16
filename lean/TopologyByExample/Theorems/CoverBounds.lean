/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.Door

/-!
# Bounds for open covers

A finite-dimensional hyperconnected space cannot contain an infinite
closed discrete subset. On the other hand, the descending chain condition
on open sets gives a uniform bound for finite subcovers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A finite-dimensional hyperconnected space has countable extent. -/
theorem countableExtent_of_preirreducible_finiteDimensional [PreirreducibleSpace X]
    [FiniteDimensionalSpace X] :
    ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  classical
  apply countableExtent_iff.2
  intro D hcD hdD
  suffices D.Finite from this.countable
  by_contra h
  let : Infinite D := infinite_coe_iff.mpr h
  have hcl {s : Set X} (hs : s ⊆ D) : IsClosed s := by
    refine (isClosed_and_isDiscrete_iff_forall_not_accPt.mpr fun x hx ↦ ?_).1
    exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hcD, hdD⟩ x
      (hx.mono (principal_mono.mpr hs))
  obtain ⟨n, hd⟩ := FiniteDimensionalSpace.out (X := X)
  let e : Fin (n + 2) ↪ X :=
    (Fin.valEmbedding.trans (Infinite.natEmbedding D)).trans (Function.Embedding.subtype _)
  let U := fun i ↦ (e '' ({i}ᶜ : Set (Fin (n + 2))))ᶜ
  have hU (i) : IsOpen (U i) := (hcl (by
    rintro _ ⟨j, _, rfl⟩
    exact (Infinite.natEmbedding D j.val).property)).isOpen_compl
  have hm (i) : e i ∈ U i := by simp [U]
  have hc : (⋃ i, U i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ range e
    · obtain ⟨i, rfl⟩ := hx
      exact mem_iUnion.mpr ⟨i, hm i⟩
    · exact mem_iUnion.mpr ⟨0, fun ⟨i, _, hi⟩ ↦ hx ⟨i, hi⟩⟩
  obtain ⟨V, ho, hs, hv, hord⟩ := hd _ U hU hc
  have hn (i) : (V i).Nonempty := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ (e i) : e i ∈ ⋃ j, V j)
    have : i = j := by
      by_contra hne
      exact hs j hj ⟨i, hne, rfl⟩
    exact ⟨e i, this.symm ▸ hj⟩
  have hi (s : Finset (Fin (n + 2))) : (⋂ i ∈ s, V i).Nonempty := by
    induction s using Finset.induction_on with
    | empty => simpa using (show (univ : Set X).Nonempty from ⟨e 0, trivial⟩)
    | @insert i s _ ih =>
      rw [Finset.set_biInter_insert]
      exact nonempty_preirreducible_inter (ho i)
        (isOpen_biInter_finset fun j _ ↦ ho j) (hn i) ih
  obtain ⟨x, hx⟩ := hi Finset.univ
  have hall : {i | x ∈ V i} = univ :=
    eq_univ_of_forall fun i ↦ mem_iInter₂.mp hx i (Finset.mem_univ i)
  have hbound := hord x
  rw [hall, ncard_univ, Nat.card_fin] at hbound
  omega

private theorem ArtinianSpace.subcover_bound [h : ArtinianSpace X] (A : Opens X) :
    ∃ n : ℕ, ∀ (m : ℕ) (U : Fin m → Set X), (∀ i, IsOpen (U i)) →
      (∀ x ∈ A, ∃ i, x ∈ U i) → ∃ I : Finset (Fin m), I.card ≤ n ∧
        ∀ x ∈ A, ∃ i ∈ I, x ∈ U i := by
  classical
  induction A using h.induction with
  | ind A ih =>
    by_cases hs : ∃ B C : Opens X, B < A ∧ C < A ∧ A ≤ B ⊔ C
    · obtain ⟨B, C, hb, hc, he⟩ := hs
      obtain ⟨b, hb'⟩ := ih B hb
      obtain ⟨c, hc'⟩ := ih C hc
      refine ⟨b + c, fun m U ho hv ↦ ?_⟩
      obtain ⟨I, hi, hi'⟩ := hb' m U ho fun x hx ↦ hv x (hb.le hx)
      obtain ⟨J, hj, hj'⟩ := hc' m U ho fun x hx ↦ hv x (hc.le hx)
      refine ⟨I ∪ J, (Finset.card_union_le _ _).trans (Nat.add_le_add hi hj), fun x hx ↦ ?_⟩
      rcases show x ∈ B ∨ x ∈ C from he hx with hB | hC
      · obtain ⟨i, hI, hu⟩ := hi' x hB
        exact ⟨i, Finset.mem_union_left _ hI, hu⟩
      obtain ⟨j, hJ, hu⟩ := hj' x hC
      exact ⟨j, Finset.mem_union_right _ hJ, hu⟩
    refine ⟨1, fun m U ho hv ↦ ?_⟩
    suffices ∀ J : Finset (Fin m), (∀ x ∈ A, ∃ i ∈ J, x ∈ U i) →
        ∃ I : Finset (Fin m), I.card ≤ 1 ∧ ∀ x ∈ A, ∃ i ∈ I, x ∈ U i by
      exact this Finset.univ fun x hx ↦ (hv x hx).imp fun i hi ↦ ⟨Finset.mem_univ _, hi⟩
    intro J
    induction J using Finset.induction_on with
    | empty => exact fun he ↦ ⟨∅, by simp, he⟩
    | @insert i J _ ihJ =>
      intro he
      by_cases hi : ∀ x ∈ A, x ∈ U i
      · exact ⟨{i}, by simp, fun x hx ↦ ⟨i, by simp, hi x hx⟩⟩
      apply ihJ
      by_contra hJ
      let B : Opens X := ⟨U i, ho i⟩
      let C : Opens X := ⟨⋃ j ∈ J, U j, isOpen_biUnion fun j _ ↦ ho j⟩
      refine hs ⟨A ⊓ B, A ⊓ C, lt_of_le_not_ge inf_le_left ?_,
        lt_of_le_not_ge inf_le_left ?_, fun x hx ↦ ?_⟩
      · exact fun h ↦ hi fun x hx ↦ (h hx).2
      · intro h
        apply hJ
        intro x hx
        obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (h hx).2
        exact ⟨i, hi, hu⟩
      obtain ⟨j, hj, hu⟩ := he x hx
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact Or.inl ⟨hx, hu⟩
      exact Or.inr ⟨hx, mem_iUnion₂.mpr ⟨j, hj, hu⟩⟩

/-- The descending chain condition bounds the covering dimension. -/
theorem ArtinianSpace.finiteDimensional [ArtinianSpace X] : FiniteDimensionalSpace X := by
  classical
  obtain ⟨n, h⟩ := subcover_bound (⊤ : Opens X)
  refine ⟨n, fun m U ho he ↦ ?_⟩
  obtain ⟨I, hi, hv⟩ := h m U ho fun x _ ↦ mem_iUnion.mp (he.symm ▸ mem_univ x)
  let V := fun i ↦ if i ∈ I then U i else ∅
  refine ⟨V, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · by_cases h : i ∈ I <;> simp [V, h, ho i]
  · by_cases h : i ∈ I <;> simp [V, h]
  · obtain ⟨i, hI, hx⟩ := hv x trivial
    exact mem_iUnion.mpr ⟨i, by simpa [V, hI]⟩
  have hsub : {i | x ∈ V i} ⊆ (I : Set (Fin m)) := by
    intro i hx
    by_contra hi
    simp [V, show i ∉ I from hi] at hx
  exact (ncard_le_ncard hsub).trans (by simpa using hi.trans (Nat.le_succ n))

end TopologyByExample
