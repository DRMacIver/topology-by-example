/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.DeltaSetSpaceRank
import TopologyByExample.Operators.PairSelection
import Mathlib.Order.Zorn

/-!
# Families of closed sets in compact Δ-spaces and σ-discrete spaces

If every member admits a refinement avoiding any prescribed point,
first make the system pointwise minimal while keeping the original
inclusions. Any open set meeting a member then contains a refinement.
We can use this to avoid each discrete layer, or each closed sublevel
of a suitable natural-valued function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.CompactRefinements

variable {X ι : Type*} [TopologicalSpace X] [CompactSpace X] (C : ι → Set X)

private def Admissible (D : ι → Set X) : Prop :=
  (∀ i, IsClosed (D i) ∧ (D i).Nonempty ∧ D i ⊆ C i) ∧
    ∀ i j, C j ⊆ C i → D j ⊆ D i

private theorem minimal (hc : ∀ i, IsClosed (C i)) (hn : ∀ i, (C i).Nonempty) :
    ∃ D, Admissible C D ∧ ∀ i U, IsOpen U → (U ∩ D i).Nonempty →
      ∃ j, D j ⊆ D i ∧ D j ⊆ U := by
  classical
  let A := {D | Admissible C D}
  have h : C ∈ A := ⟨fun i ↦ ⟨hc i, hn i, Subset.rfl⟩, fun _ _ hs ↦ hs⟩
  obtain ⟨D, -, hd, hmin⟩ := zorn_ge_nonempty₀ A (by
    intro S hs hch B hb
    have : Nonempty S := ⟨⟨B, hb⟩⟩
    let E (i : ι) := ⋂ F : S, F.val i
    refine ⟨E, ⟨fun i ↦ ?_, fun i j hji x hx ↦ ?_⟩, ?_⟩
    · refine ⟨isClosed_iInter fun F ↦ ((hs F.property).1 i).1, ?_,
        (iInter_subset (fun F : S ↦ F.val i) ⟨B, hb⟩).trans ((hs hb).1 i).2.2⟩
      refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        (fun F : S ↦ F.val i) ?_ (fun F ↦ ((hs F.property).1 i).2.1)
        (fun F ↦ ((hs F.property).1 i).1.isCompact) fun F ↦ ((hs F.property).1 i).1
      intro F G
      rcases hch.total F.property G.property with hfg | hgf
      · exact ⟨G, hfg i, Subset.rfl⟩
      exact ⟨F, Subset.rfl, hgf i⟩
    · exact mem_iInter.mpr fun F ↦ (hs F.property).2 i j hji (mem_iInter.mp hx F)
    · exact fun F hf i ↦ iInter_subset (fun G : S ↦ G.val i) ⟨F, hf⟩) C h
  refine ⟨D, hd, fun i U hu hint ↦ ?_⟩
  by_contra hnone
  let E (j : ι) := if C j ⊆ C i then D j ∩ Uᶜ else D j
  have hle (j) : E j ⊆ D j := by unfold E; split <;> simp
  have he : E ∈ A := by
    refine ⟨fun j ↦ ⟨?_, ?_, (hle j).trans (hd.1 j).2.2⟩, fun j k hkj ↦ ?_⟩
    · unfold E
      split
      · exact (hd.1 j).1.inter hu.isClosed_compl
      exact (hd.1 j).1
    · unfold E
      split
      next hji =>
        by_contra h
        exact hnone ⟨j, hd.2 i j hji, fun x hx ↦ by_contra fun h' ↦ h ⟨x, hx, h'⟩⟩
      exact (hd.1 j).2.1
    · by_cases hji : C j ⊆ C i
      · rw [show E j = _ from ite_eq_left hji, show E k = _ from ite_eq_left (hkj.trans hji)]
        exact inter_subset_inter_left _ (hd.2 j k hkj)
      rw [show E j = _ from ite_eq_right hji]
      exact (hle k).trans (hd.2 j k hkj)
  obtain ⟨x, hx, hx'⟩ := hint
  have he' : x ∈ E i := hmin he hle i hx'
  rw [show E i = _ from ite_eq_left (Subset.rfl : C i ⊆ C i)] at he'
  exact he'.2 hx

omit [CompactSpace X] in
private theorem avoid_finite (D : ι → Set X) (hd : Admissible C D)
    (ha : ∀ i x, ∃ j, C j ⊆ C i ∧ x ∉ C j)
    {F : Set X} (hf : F.Finite) (i : ι) : ∃ j, D j ⊆ D i ∧ Disjoint (D j) F := by
  induction F, hf using Set.Finite.induction_on generalizing i with
  | empty => exact ⟨i, Subset.rfl, disjoint_empty _⟩
  | @insert x F _ _ ih =>
    obtain ⟨j, hj, hdis⟩ := ih i
    obtain ⟨k, hk, hn⟩ := ha j x
    have hs := hd.2 j k hk
    exact ⟨k, hs.trans hj, disjoint_insert_right.mpr
      ⟨fun hx ↦ hn ((hd.1 k).2.2 hx), hdis.mono_left hs⟩⟩

private theorem avoid_layers [Nonempty ι] (D : ι → Set X) (hd : Admissible C D)
    {A : ℕ → Set X} (hcov : (⋃ n, A n) = univ)
    (ha : ∀ n i, ∃ j, D j ⊆ D i ∧ Disjoint (D j) (A n)) : False := by
  let p : ℕ → ι := Nat.rec (Classical.arbitrary ι) fun n i ↦ (ha n i).choose
  have hs (n : ℕ) : D (p (n + 1)) ⊆ D (p n) ∧ Disjoint (D (p (n + 1))) (A n) :=
    (ha n (p n)).choose_spec
  have hm : Antitone (D ∘ p) := antitone_nat_of_succ_le fun n ↦ (hs n).1
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (D ∘ p) hm.directed_ge (fun n ↦ (hd.1 _).2.1) (fun n ↦ (hd.1 _).1.isCompact)
    (fun n ↦ (hd.1 _).1)
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov.symm.subset (mem_univ x))
  exact disjoint_left.mp (hs n).2 (mem_iInter.mp hx (n + 1)) hn

/-- A nonempty countable family of nonempty closed subsets has a member
whose refinements within the family have a common point. -/
private theorem no_system [Countable ι] [Nonempty ι]
    (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X)
    (hc : ∀ i, IsClosed (C i)) (hn : ∀ i, (C i).Nonempty)
    (ha : ∀ i x, ∃ j, C j ⊆ C i ∧ x ∉ C j) : False := by
  classical
  obtain ⟨D, hd, hshrink⟩ := minimal C hc hn
  rcases h with h | h
  · have hi (i : ι) : (D i).Infinite := by
      intro hf
      obtain ⟨j, hj, hj'⟩ := avoid_finite C D hd ha hf i
      obtain ⟨x, hx⟩ := (hd.1 j).2.1
      exact disjoint_left.mp hj' hx (hj hx)
    obtain ⟨p, hp, hmem⟩ := exists_injective_mem_of_infinite
      (A := fun v : ι × ℕ ↦ D v.1) fun v ↦ hi v.1
    let f := Function.extend p Prod.snd (fun _ ↦ 0)
    obtain ⟨g, hg, hg'⟩ := DeltaSetSpace.iff_majorants.mp h f
    let A (n : ℕ) := {x | g x ≤ n}
    have hcov : (⋃ n, A n) = univ :=
      eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨g x, le_refl (g x)⟩
    refine avoid_layers C D hd hcov fun n i ↦ ?_
    have hp' : p (i, n+1) ∉ A n := by
      intro hle
      have he : f (p (i, n+1)) = n+1 := hp.extend_apply Prod.snd (fun _ ↦ 0) _
      exact Nat.not_succ_le_self n (he.symm.le.trans ((hg _).trans hle))
    obtain ⟨j, hj, hs⟩ := hshrink i _ (hg' n).isOpen_compl ⟨_, hp', hmem (i, n+1)⟩
    exact ⟨j, hj, disjoint_left.mpr fun _ hx ↦ hs hx⟩
  · obtain ⟨A, he, hiso⟩ := h.out
    refine avoid_layers C D hd he fun n i ↦ ?_
    by_cases h : Disjoint (D i) (A n)
    · exact ⟨i, Subset.rfl, h⟩
    obtain ⟨x, hx, hx'⟩ := not_disjoint_iff.mp h
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hiso n) x hx'
    have hxu : x ∈ U := (he.symm.subset (mem_singleton x)).1
    obtain ⟨j, hj, hs⟩ := hshrink i _ hu ⟨x, hxu, hx⟩
    obtain ⟨k, hk, hdis⟩ := avoid_finite C D hd ha (finite_singleton x) j
    exact ⟨k, hk.trans hj, disjoint_left.mpr fun y hy hy' ↦
      disjoint_left.mp hdis hy (he.subset ⟨hs (hk hy), hy'⟩)⟩

/-- Some member of every nonempty family of nonempty closed sets has a
point common to all its refinements within the family. -/
theorem no_family [Nonempty ι] (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X)
    (hc : ∀ i, IsClosed (C i)) (hn : ∀ i, (C i).Nonempty)
    (ha : ∀ i x, ∃ j, C j ⊆ C i ∧ x ∉ C j) : False := by
  classical
  have step (i : ι) : ∃ g : ℕ → ι, ∀ x, ∃ n, C (g n) ⊆ C i ∧ x ∉ C (g n) := by
    choose f hf hx using ha i
    let U (x : X) := (C (f x))ᶜ
    obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U
      (fun _ ↦ (hc _).isOpen_compl) (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
    obtain ⟨x, -⟩ := hn i
    obtain ⟨a, ha', -⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    have : Nonempty (↥s) := ⟨⟨a, ha'⟩⟩
    obtain ⟨e, he⟩ := exists_surjective_nat (↥s)
    refine ⟨fun n ↦ f (e n), fun y ↦ ?_⟩
    obtain ⟨b, hb, h⟩ := mem_iUnion₂.mp (hs (mem_univ y))
    obtain ⟨n, hn'⟩ := he ⟨b, hb⟩
    refine ⟨n, hf _, ?_⟩
    change y ∉ C (f (e n))
    rw [hn']
    exact h
  choose g hg using step
  let p (s : List ℕ) : ι := s.foldr (fun n j ↦ g j n) (Classical.arbitrary ι)
  refine no_system (C ∘ p) h (fun _ ↦ hc _) (fun _ ↦ hn _) fun s x ↦ ?_
  obtain ⟨n, hn'⟩ := hg (p s) x
  exact ⟨n :: s, hn'⟩

end TopologyByExample.CompactRefinements
