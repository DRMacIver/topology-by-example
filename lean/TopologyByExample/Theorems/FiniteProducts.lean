/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Baire.Lemmas

/-!
# Products of finite spaces

Every product of finite spaces, over any index set, is a Baire space
(`TopologyByExample.baireSpace_pi_of_finite`) and is coherent
(`TopologyByExample.coherentSpace_pi_of_finite`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample

/-! ### The Baire property -/

section Baire

/-- A decreasing sequence of nonempty subsets of a finite type has nonempty intersection. -/
theorem nonempty_iInter_of_antitone_of_finite {α : Type*} [Finite α] {s : ℕ → Set α}
    (hs : Antitone s) (hne : ∀ n, (s n).Nonempty) : (⋂ n, s n).Nonempty := by
  by_contra h
  rw [not_nonempty_iff_eq_empty, iInter_eq_empty_iff] at h
  choose N hN using h
  have := Fintype.ofFinite α
  obtain ⟨x, hx⟩ := hne (Finset.univ.sup N)
  exact hN x (hs (Finset.le_sup (Finset.mem_univ x)) hx)

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- Every nonempty open set of a product contains a nonempty open box. -/
theorem exists_univ_pi_subset {U : Set (∀ i, Z i)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ B : ∀ i, Set (Z i), IsOpen (univ.pi B) ∧ (univ.pi B).Nonempty ∧ univ.pi B ⊆ U := by
  classical
  obtain ⟨x, hx⟩ := hne
  obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.1 hU x hx
  refine ⟨fun i ↦ if i ∈ (I : Set ι) then u i else univ, ?_, ⟨x, fun i _ ↦ ?_⟩, ?_⟩
  · rw [univ_pi_ite]
    exact isOpen_set_pi I.finite_toSet fun i hi ↦ (hu i hi).1
  · by_cases hi : i ∈ (I : Set ι)
    · simpa [hi] using (hu i hi).2
    · simp [hi]
  · rwa [univ_pi_ite]

/-- A product of finite spaces is a Baire space: a decreasing sequence of nonempty open boxes
meeting the dense open sets in turn has, in each coordinate, a decreasing sequence of nonempty
finite sets, and a point chosen in each of their intersections lies in all the boxes. -/
theorem baireSpace_pi_of_finite [∀ i, Finite (Z i)] : BaireSpace (∀ i, Z i) := by
  refine ⟨fun D hDo hDd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro O hO hOne
  let S := {A : ∀ i, Set (Z i) // IsOpen (univ.pi A) ∧ (univ.pi A).Nonempty}
  choose B hBo hBne hBsub using
    fun (U : Set (∀ i, Z i)) (hU : IsOpen U) (hne : U.Nonempty) ↦ exists_univ_pi_subset hU hne
  let next : ℕ → S → S := fun n A ↦
    ⟨B _ (A.property.1.inter (hDo n)) ((hDd n).inter_open_nonempty _ A.property.1 A.property.2),
      hBo _ _ _, hBne _ _ _⟩
  let seq : ℕ → S := fun n ↦ Nat.rec ⟨B O hO hOne, hBo _ _ _, hBne _ _ _⟩ next n
  have hsucc : ∀ n, univ.pi (seq (n + 1)).val ⊆ univ.pi (seq n).val ∩ D n := fun n ↦
    hBsub _ _ _
  have hzero : univ.pi (seq 0).val ⊆ O := hBsub _ _ _
  have hcoord : ∀ n i, (seq (n + 1)).val i ⊆ (seq n).val i := fun n ↦
    ((univ_pi_subset_univ_pi_iff.1 ((hsucc n).trans inter_subset_left)).resolve_right
      fun ⟨i, hi⟩ ↦ by
        have := (seq (n + 1)).property.2
        rw [univ_pi_eq_empty hi] at this
        exact not_nonempty_empty this)
  have hy : ∀ i, (⋂ n, (seq n).val i).Nonempty := fun i ↦
    nonempty_iInter_of_antitone_of_finite (antitone_nat_of_succ_le fun n ↦ hcoord n i)
      fun n ↦ univ_pi_nonempty_iff.1 (seq n).property.2 i
  choose y hy using hy
  have hmem : ∀ n, y ∈ univ.pi (seq n).val := fun n i _ ↦ mem_iInter.1 (hy i) n
  exact ⟨y, hzero (hmem 0), mem_iInter.2 fun n ↦ ((hsucc n) (hmem (n + 1))).2⟩

end Baire

/-! ### Coherence -/

section Coherent

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- In a product, let `z` be the coordinatewise limit of an ultrafilter `F` (each coordinate
image of `F` is principal at `z i`). Then `z` lies in every compact saturated set `K` in `F`: an
open set containing `K` contains finitely many basic neighbourhoods covering `K`, one of which
lies in `F`, and so contains `z`. -/
theorem mem_of_isCompact_of_isSaturated {K : Set (∀ i, Z i)} (hK : IsCompact K)
    (hS : IsSaturated K) (F : Ultrafilter (∀ i, Z i)) (hF : K ∈ F) {z : ∀ i, Z i}
    (hz : ∀ i, F.map (eval i) = pure (z i)) : z ∈ K := by
  rw [← hS]
  rintro U ⟨hU, hKU⟩
  have hcyl : ∀ x ∈ K, ∃ I : Set ι, I.Finite ∧ ∃ t : ∀ i, Set (Z i),
      (∀ i, t i ∈ 𝓝 (x i)) ∧ I.pi t ⊆ U := fun x hx ↦ by
    have := hU.mem_nhds (hKU hx)
    rw [nhds_pi, Filter.mem_pi] at this
    exact this
  choose! I hI t ht hIU using hcyl
  obtain ⟨s, hsK, hKs⟩ := hK.elim_nhds_subcover (fun x ↦ (I x).pi (t x))
    fun x hx ↦ set_pi_mem_nhds (hI x hx) fun i _ ↦ ht x hx i
  have hmem : (⋃ x ∈ (s : Set (∀ i, Z i)), (I x).pi (t x)) ∈ F :=
    Filter.mem_of_superset hF (by simpa using hKs)
  obtain ⟨x, hxs, hxF⟩ := (Ultrafilter.finite_biUnion_mem_iff s.finite_toSet).1 hmem
  refine hIU x (hsK x hxs) fun i hi ↦ ?_
  have : t x i ∈ F.map (eval i) :=
    Ultrafilter.mem_map.2 (Filter.mem_of_superset hxF fun w hw ↦ hw i hi)
  rw [hz i] at this
  exact this

/-- A product of finite spaces is coherent: an ultrafilter containing the intersection of two
compact saturated sets converges to its coordinatewise limit, which lies in both. -/
theorem coherentSpace_pi_of_finite [∀ i, Finite (Z i)] : CoherentSpace (∀ i, Z i) := by
  refine ⟨fun K₁ K₂ h₁ s₁ h₂ s₂ ↦ isCompact_iff_ultrafilter_le_nhds.2 fun F hF ↦ ?_⟩
  have hF' : K₁ ∩ K₂ ∈ F := le_principal_iff.1 hF
  choose z hz using fun i ↦ (F.map (eval i)).eq_pure_of_finite
  refine ⟨z, ⟨mem_of_isCompact_of_isSaturated h₁ s₁ F (Filter.mem_of_superset hF'
    inter_subset_left) hz, mem_of_isCompact_of_isSaturated h₂ s₂ F (Filter.mem_of_superset hF'
    inter_subset_right) hz⟩, ?_⟩
  rw [nhds_pi, Filter.le_pi]
  intro i
  have : (F.map (eval i) : Filter (Z i)) = pure (z i) := congrArg _ (hz i)
  rw [Tendsto, ← Ultrafilter.coe_map, this]
  exact pure_le_nhds _

end Coherent

end TopologyByExample
