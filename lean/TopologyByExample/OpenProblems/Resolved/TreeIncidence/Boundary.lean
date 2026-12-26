/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Expansion
import TopologyByExample.Axioms.Independence.NSVTower
import TopologyByExample.Theorems.WeissCountablyCompact

/-!
# Boundaries of open σ-compact sets

Under the partition and finite-incidence principles a first countable completely
normal compact Hausdorff space has hereditarily Lindelöf boundaries of open
σ-compact sets. In any open subspace, the relative closure of such a set
consequently lies inside another open σ-compact set.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.CompactHausdorff

open Set Topology Forcing.TreeSplit Order

local notation "I" => OrdinalCombinatorics.OmegaOne

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X]

/-- Every subset of the boundary of an open σ-compact set is Lindelöf. -/
theorem lindelof_boundary [FirstCountableTopology X] (hc : FiniteIncidence)
    (hp : ClubSeparation) {S D : Set X} (ho : IsOpen S) (hs : IsSigmaCompact S)
    (hd : D ⊆ closure S \ S) : IsLindelof D := by
  classical
  rw [isLindelof_iff_lindelofSpace]
  by_contra h
  obtain ⟨z, G, hg, hz, hsep⟩ := exists_rightSeparated_of_not_lindelofSpace h
  let e := Forcing.spaceOmegaOneEquivComb.symm
  let y (a : I) := (z (e a) : X)
  have he (a : I) : ∃ U : Set X, IsOpen U ∧ IsSigmaCompact U ∧ y a ∈ U ∧
      ∀ b : I, a < b → y b ∉ U := by
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (hg (e a))
    have hz' : y a ∈ W := show z (e a) ∈ Subtype.val ⁻¹' W from he.symm ▸ hz (e a)
    obtain ⟨U, hu, hσ, hy, hsub⟩ := sigma_neighbourhood hw hz'
    refine ⟨U, hu, hσ, hy, fun b hab hb ↦ hsep (e a) (e b) (e.strictMono hab) ?_⟩
    rw [← he]
    exact hsub hb
  choose U huo hus hy heu using he
  have hi : InjOn y univ := by
    intro a _ b _ hab
    rcases lt_trichotomy a b with h | h | h
    · exact (heu a b h (hab ▸ hy a)).elim
    · exact h
    exact (heu b a h (hab.symm ▸ hy b)).elim
  have ht (b : I) : {a | a ∈ (univ : Set I) ∧ y a ∈ U b}.Countable := by
    have hcount : (Iic b).Countable := by
      rw [← Iio_union_right]
      exact (to_countable (Iio b)).union (countable_singleton _)
    refine Set.Countable.mono ?_ hcount
    exact fun a ha ↦ le_of_not_gt fun h ↦ heu b a h ha.2
  obtain ⟨A, -, hA, V, hv, hyv, hk⟩ := stationary_expansion hc hp
    (isStationary_univ_iff.mpr inferInstance) huo hus ht
    (fun a _ ↦ mem_iUnion.mpr ⟨a, hy a⟩) hi
  have hdis : Disjoint S (closure (y '' univ)) := by
    refine Disjoint.closure_right ?_ ho
    rw [disjoint_left]
    rintro _ hx ⟨a, -, rfl⟩
    exact (hd (z (e a)).property).2 hx
  apply not_countable_of_isStationary hA
  apply (hk S hs (.inr hdis)).mono
  intro a ha
  refine ⟨ha, ?_⟩
  exact (inter_comm S (V a)).symm ▸
    mem_closure_iff.mp (hd (z (e a)).property).1 _ (hv a) (hyv a ha)

/-- Cover a Lindelöf subset of an open set by an intermediate open σ-compact set. -/
theorem sigma_enlarge {Y D : Set X} (hy : IsOpen Y) (hd : IsLindelof D) (hdy : D ⊆ Y) :
    ∃ V, IsOpen V ∧ IsSigmaCompact V ∧ D ⊆ V ∧ V ⊆ Y := by
  choose U ho hs hu hsub using fun x : D ↦ sigma_neighbourhood hy (hdy x.property)
  obtain ⟨C, hc, hcov⟩ := hd.elim_countable_subcover U ho fun x hx ↦
    mem_iUnion.mpr ⟨⟨x, hx⟩, hu ⟨x, hx⟩⟩
  exact ⟨_, isOpen_biUnion (fun x _ ↦ ho x), isSigmaCompact_biUnion hc (fun x _ ↦ hs x),
    hcov, iUnion₂_subset fun x _ ↦ hsub x⟩

/-- An open σ-compact subset can be enlarged inside any open set to contain its
relative closure there. -/
theorem sigma_enlarge_closure [FirstCountableTopology X] (hc : FiniteIncidence)
    (hp : ClubSeparation) {Y S : Set X} (hy : IsOpen Y) (ho : IsOpen S)
    (hs : IsSigmaCompact S) (hsy : S ⊆ Y) :
    ∃ V, IsOpen V ∧ IsSigmaCompact V ∧ Y ∩ closure S ⊆ V ∧ V ⊆ Y := by
  have hd := lindelof_boundary hc hp ho hs
    (show Y ∩ (closure S \ S) ⊆ closure S \ S from inter_subset_right)
  have he : Y ∩ closure S = S ∪ Y ∩ (closure S \ S) := by
    have : S ⊆ closure S := subset_closure
    grind
  exact sigma_enlarge hy (he.symm ▸ hs.isLindelof.union hd) inter_subset_left

end TopologyByExample.CompactHausdorff
