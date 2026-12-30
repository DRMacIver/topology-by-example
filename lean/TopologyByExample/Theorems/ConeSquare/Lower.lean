/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart02
import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SingularHomologyHurewicz

/-!
# Putting vertices below an acyclic finite space

In the upper-set topology of a finite order, suppose an acyclic subspace
lies above all the remaining points. Adding the first lower point makes
a contractible space. Each subsequent addition of a minimal point uses
an open cover by its principal upper set and its complement. Van Kampen
gives simple connectivity, and Mayer–Vietoris gives acyclicity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open CWComplexes

private theorem acyclic_union {X : Type*} [TopologicalSpace X] [SimplyConnectedSpace X]
    {U V : Set X} (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (hU : AcyclicSpace U) (hV : AcyclicSpace V) (hi : AcyclicSpace (U ∩ V : Set X)) :
    AcyclicSpace X := by
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  match n with
  | 0 => exact (Nat.not_succ_le_zero _ hn).elim
  | 1 => exact simplyConnected_trivialFirstHomology.out
  | n + 2 =>
    have := hi.vanish (n + 1) (Nat.succ_pos _)
    have := hU.vanish (n + 2) hn
    have := hV.vanish (n + 2) hn
    have hz (z : SingularHomology ℤ X (n + 2)) : z = 0 := by
      obtain ⟨w, hw⟩ := (mayerVietoris_exact_right ℤ hu hv hc (n + 1) z).mp
        (Subsingleton.elim _ _)
      rw [← hw, Subsingleton.elim w 0, map_zero]
    exact ⟨fun x y ↦ (hz x).trans (hz y).symm⟩

section

variable {X : Type*} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
    [Finite X] {A : Set X}

private theorem below_aux (ha : AcyclicSpace A) (hl : ∀ x ∉ A, ∀ y ∈ A, x < y)
    (S : Set X) (hs : A ⊆ S) :
    AcyclicSpace S ∧ ((∃ x ∈ S, x ∉ A) → SimplyConnectedSpace S) := by
  induction S using WellFoundedLT.induction with
  | ind S ih =>
    by_cases he : S ⊆ A
    · exact ⟨(Subset.antisymm he hs).symm ▸ ha, by
        rintro ⟨x, hx, h⟩
        exact (h (he hx)).elim⟩
    obtain ⟨x, hx, hn⟩ := not_subset.mp he
    obtain ⟨a, hax, hmin⟩ := exists_minimal_le_of_wellFoundedLT (· ∈ S) x hx
    let p : S := ⟨a, hmin.1⟩
    have hp : a ∉ A := fun h ↦ (hl _ hn _ h).not_ge hax
    by_cases hleast : ∀ q : S, p ≤ q
    · have : ContractibleSpace S := FinitePoset.contractibleSpace_of_forall_specializes p
        (fun q ↦ Topology.IsUpperSet.specializes_iff_le.mpr (hleast q))
      exact ⟨contractible_acyclic, fun _ ↦ contractible_simplyConnected⟩
    obtain ⟨q, hq⟩ := not_forall.mp hleast
    let U : Set S := Ici p
    let V : Set S := {p}ᶜ
    have hu : IsOpen U := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici _)
    have hv : IsOpen V := by
      refine Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun b d hbd hb hdp ↦ hb ?_
      change d = p at hdp
      subst d
      exact le_antisymm hbd (hmin.2 b.property hbd)
    have hc : U ∪ V = univ := eq_univ_of_forall fun b ↦
      or_iff_not_imp_right.mpr fun h ↦ (not_not.mp (show ¬ b ≠ p from h)).ge
    have hA (y : X) (hy : y ∈ A) : (⟨y, hs hy⟩ : S) ∈ U ∩ V := by
      have hlt : p < (⟨y, hs hy⟩ : S) := hl a hp y hy
      exact ⟨hlt.le, hlt.ne'⟩
    have smaller (W : Set S) (h₁ : U ∩ V ⊆ W) (h₂ : W ⊆ V) :
        AcyclicSpace W ∧ ((∃ b ∈ W, b.val ∉ A) → SimplyConnectedSpace W) := by
      have ht : Subtype.val '' W < S := by
        refine ⟨?_, fun h ↦ ?_⟩
        · rintro _ ⟨b, -, rfl⟩
          exact b.property
        · obtain ⟨b, hb, he⟩ := h p.property
          exact h₂ hb (Subtype.ext he)
      obtain ⟨ha', hs'⟩ := ih _ ht (fun y hy ↦ ⟨⟨y, hs hy⟩, h₁ (hA y hy), rfl⟩)
      let e := IsEmbedding.subtypeVal.homeomorphImage W
      refine ⟨(Homeomorph.acyclicSpace_iff e).mpr ha', ?_⟩
      rintro ⟨b, hb, h⟩
      exact (Homeomorph.simplyConnectedSpace_iff e).mpr (hs' ⟨b.val, ⟨b, hb, rfl⟩, h⟩)
    have hi := (smaller (U ∩ V) Subset.rfl inter_subset_right).1
    obtain ⟨hV, hsV⟩ := smaller V inter_subset_right Subset.rfl
    have : ContractibleSpace U := FinitePoset.contractibleSpace_Ici p
    have : SimplyConnectedSpace U := contractible_simplyConnected
    have : SimplyConnectedSpace V := hsV ⟨q, fun h ↦ hq (Eq.ge h),
      fun h ↦ hq (hA q.val h).1⟩
    have := hi.pathConnected
    have hsS := CWManifolds.simplyConnected_of_open_simplyConnected_cover hu hv hc
    exact ⟨acyclic_union hu hv hc contractible_acyclic hV hi, fun _ ↦ hsS⟩

/-- Adding any nonempty finite order below an acyclic finite order gives
an acyclic, simply connected space in the upper-set topology. -/
theorem below_acyclic (ha : AcyclicSpace A) (hl : ∀ x ∉ A, ∀ y ∈ A, x < y)
    (hne : ∃ x, x ∉ A) : AcyclicSpace X ∧ SimplyConnectedSpace X := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨hu, hs⟩ := below_aux ha hl univ (subset_univ _)
  exact ⟨(Homeomorph.acyclicSpace_iff (Homeomorph.Set.univ X)).mp hu,
    (Homeomorph.simplyConnectedSpace_iff (Homeomorph.Set.univ X)).mp
      (hs ⟨x, mem_univ _, hx⟩)⟩

end

end TopologyByExample.ConeSquare
