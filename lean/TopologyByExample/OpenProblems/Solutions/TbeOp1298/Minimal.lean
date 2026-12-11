/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.DiscreteSubset

/-!
# Minimal infinite closed sets in complementary topologies

A nonempty family of subsets of a countable set closed under decreasing countable
intersections has an inclusion-minimal member. For complementary topologies,
a minimal infinite closed set for one topology is discrete for the other.
Following Section 3 of Tkachenko, Tkachuk, Wilson and Yaschenko,
*No submaximal topology on a countable set is T₁-complementary*,
these facts exclude a complement on a suitable crowded Hausdorff space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1298.Minimal

/-- A nonempty family of subsets of a countable set, closed under decreasing
countable intersections, has an inclusion-minimal member. -/
theorem exists_minimal {X : Type*} [Countable X] [Nonempty X] {P : Set X → Prop}
    (start : ∃ F, P F)
    (limits : ∀ E : ℕ → Set X, Antitone E → (∀ n, P (E n)) → P (⋂ n, E n)) :
    ∃ F, P F ∧ ∀ A ⊆ F, P A → F ⊆ A := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat X
  obtain ⟨A, hA⟩ := start
  let next (n : ℕ) (a : Set X) := if h : ∃ b ⊆ a, P b ∧ e n ∉ b then h.choose else a
  have hn (n : ℕ) (a : Set X) (ha : P a) : next n a ⊆ a ∧ P (next n a) := by
    dsimp only [next]
    split
    next h => exact ⟨h.choose_spec.1, h.choose_spec.2.1⟩
    next _ => exact ⟨Subset.rfl, ha⟩
  let E : ℕ → Set X := Nat.rec A next
  have hE : ∀ n, P (E n) := by
    intro n
    induction n with
    | zero => exact hA
    | succ n ih => exact (hn n (E n) ih).2
  have hd : Antitone E := antitone_nat_of_succ_le fun n => (hn n (E n) (hE n)).1
  refine ⟨⋂ n, E n, limits E hd hE, ?_⟩
  intro B hB hPB x hx
  obtain ⟨n, rfl⟩ := he x
  by_contra hb
  have can : ∃ b ⊆ E n, P b ∧ e n ∉ b :=
    ⟨B, hB.trans (iInter_subset E n), hPB, hb⟩
  have hmem : e n ∈ next n (E n) := mem_iInter.mp hx (n+1)
  simp only [next, dite_eq_left can] at hmem
  exact can.choose_spec.2.2 hmem

/-- The meet being discrete separates a point by one neighborhood in each topology. -/
private theorem transversal {X : Type*} [t : TopologicalSpace X] (mu : TopologicalSpace X)
    (hd : @DiscreteTopology X (t ⊓ mu)) (x : X) :
    ∃ U V : Set X, @IsOpen X t U ∧ @IsOpen X mu V ∧ x ∈ U ∧ x ∈ V ∧ U ∩ V ⊆ {x} := by
  let : TopologicalSpace X := t
  have h : ({x} : Set X) ∈ @nhds X (t ⊓ mu) x := @mem_nhds_discrete X (t ⊓ mu) hd _ _ |>.mpr rfl
  rw [@nhds_inf X t mu x] at h
  obtain ⟨A, hA, B, hB, hsub⟩ := mem_inf_iff_superset.mp h
  obtain ⟨U, hUA, hoU, hxU⟩ := mem_nhds_iff.mp hA
  obtain ⟨V, hVB, hoV, hxV⟩ := @mem_nhds_iff X mu x B |>.mp hB
  exact ⟨U, V, hoU, hoV, hxU, hxV, (inter_subset_inter hUA hVB).trans hsub⟩

/-- A minimal infinite closed set in one topology is discrete in a transverse T₁ topology. -/
theorem minimal_discrete {X : Type*} [t : TopologicalSpace X] [T1Space X] (mu : TopologicalSpace X)
    (hd : @DiscreteTopology X (t ⊓ mu)) {F : Set X} (hc : @IsClosed X mu F)
    (hmin : ∀ A ⊆ F, @IsClosed X mu A → A.Infinite → F ⊆ A) :
    @DiscreteTopology F (@instTopologicalSpaceSubtype X _ t) := by
  let : TopologicalSpace X := t
  classical
  apply isDiscrete_iff_discreteTopology.mp
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  obtain ⟨U, V, hoU, hoV, hxU, hxV, hsep⟩ := transversal (t := t) mu hd x
  have small : (F \ V).Finite := by
    by_contra hs
    have hcl : @IsClosed X mu (F \ V) := by
      let : TopologicalSpace X := mu
      exact hc.sdiff hoV
    exact (hmin (F \ V) sdiff_subset hcl hs hx).2 hxV
  refine ⟨U \ (F \ V), hoU.sdiff small.isClosed, ?_⟩
  apply Subset.antisymm
  · rintro y ⟨⟨hyU, hy⟩, hyF⟩
    exact hsep ⟨hyU, by_contra fun hv => hy ⟨hyF, hv⟩⟩
  · exact singleton_subset_iff.mpr ⟨⟨hxU, fun h => h.2 hxV⟩, hx⟩

/-- An infinite countable crowded Hausdorff space in which discrete subsets are closed has
no T₁-complement, provided decreasing sequences of infinite closed sets of a putative
complement have infinite intersection. -/
theorem no_complement {X : Type} [t : TopologicalSpace X] [T1Space X] [Infinite X] [Countable X]
    (crowd : ∀ x : X, ¬ IsOpen ({x} : Set X))
    (discClosed : ∀ D : Set X, DiscreteTopology D → IsClosed D)
    (mu : TopologicalSpace X) (hd : @DiscreteTopology X (t ⊓ mu))
    (common : ∀ D : Set X, @IsClosed X t D → @IsClosed X mu D → D = univ ∨ D.Finite)
    (limits : ∀ E : ℕ → Set X, Antitone E → (∀ n, @IsClosed X mu (E n)) →
      (∀ n, (E n).Infinite) → (⋂ n, E n).Infinite) : False := by
  let : TopologicalSpace X := t
  classical
  obtain ⟨F, ⟨hc, hi⟩, hm⟩ := exists_minimal
    (P := fun A : Set X => @IsClosed X mu A ∧ A.Infinite)
    ⟨univ, @isClosed_univ X mu, infinite_univ⟩ (fun E hE he =>
      ⟨by let : TopologicalSpace X := mu; exact isClosed_iInter fun n => (he n).1,
        limits E hE (fun n => (he n).1) (fun n => (he n).2)⟩)
  have hD := minimal_discrete (t := t) mu hd hc fun A hA hAC hAI => hm A hA ⟨hAC, hAI⟩
  obtain rfl := (common F (discClosed F hD) hc).resolve_right hi
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨U, hU, hx⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp
    (isDiscrete_iff_discreteTopology.mpr hD) x (mem_univ x)
  rw [inter_univ] at hx
  exact crowd x (hx ▸ hU)

/-- The closed-set form of the common-open-sets condition for a T₁-complement. -/
theorem common_closed {X : Type*} (t mu : TopologicalSpace X)
    (common : ∀ U : Set X, (@IsOpen X t U ∧ @IsOpen X mu U) ↔ (U = ∅ ∨ Uᶜ.Finite))
    (D : Set X) (ht : @IsClosed X t D) (hm : @IsClosed X mu D) :
    D = univ ∨ D.Finite := by
  simpa using (common Dᶜ).mp ⟨ht.isOpen_compl, hm.isOpen_compl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1298.Minimal
