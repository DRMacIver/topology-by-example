/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IndecomposableInverseLimits

/-!
# `TopologyByExample.Theorems.SparseTwin067`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.HereditaryUnicoherence
section _Consolidated_001

/-!
# Restricting inverse systems and hereditary unicoherence

Compatible coordinate subsets give a genuine restricted inverse system.
Its inclusion identifies the limit with the coordinate conditions. In
particular, intersections of compact subsets are represented using the
intersections of all their coordinate images.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample

/-- Intersections of compact connected subsets are connected. -/
def HereditarilyUnicoherentSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A B : Set X, IsCompact A → IsPreconnected A → IsCompact B → IsPreconnected B →
    IsPreconnected (A ∩ B)

namespace SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))
variable (S : ∀ n, Set (X n)) (hS : ∀ n, MapsTo (f n) (S (n + 1)) (S n))

/-- Restrict the bonding maps to compatible coordinate subsets. -/
def restrictBonding (n : ℕ) : C(S (n + 1), S n) where
  toFun x := ⟨f n x, hS n x.property⟩
  continuous_toFun := ((f n).continuous.comp continuous_subtypeVal).subtype_mk _

/-- Include the restricted inverse limit into the original one. -/
def restrictInclusion : C(Limit (X := fun n ↦ S n) (restrictBonding f S hS), Limit f) where
  toFun x := ⟨fun n ↦ (x.val n).val, fun n ↦ congrArg Subtype.val (x.property n)⟩
  continuous_toFun := (continuous_pi fun n ↦ continuous_subtypeVal.comp
    ((projection (X := fun n ↦ S n) (restrictBonding f S hS) n).continuous)).subtype_mk _

/-- The inclusion of a restricted system is injective. -/
theorem injective_restrictInclusion : Function.Injective (restrictInclusion f S hS) := by
  intro x y he
  apply Subtype.ext
  funext n
  exact Subtype.ext (congrArg (fun z : Limit f ↦ z.val n) he)

/-- A point is in the restricted limit exactly when all its coordinates are in the restrictions. -/
theorem range_restrictInclusion :
    range (restrictInclusion f S hS) = {x : Limit f | ∀ n, projection f n x ∈ S n} := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩ n
    exact (y.val n).property
  · intro hx
    refine ⟨⟨fun n ↦ ⟨x.val n, hx n⟩, fun n ↦ ?_⟩, rfl⟩
    exact Subtype.ext (x.property n)

include hS in
/-- Compact connected coordinate restrictions give a connected restricted part of the limit. -/
theorem isPreconnected_coordinate_conditions [∀ n, T2Space (X n)]
    (hc : ∀ n, IsCompact (S n)) (hconn : ∀ n, IsPreconnected (S n)) :
    IsPreconnected {x : Limit f | ∀ n, projection f n x ∈ S n} := by
  classical
  by_cases hempty : ∃ n, S n = ∅
  · obtain ⟨n, hn⟩ := hempty
    have he : {x : Limit f | ∀ n, projection f n x ∈ S n} = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro x hx
      simpa only [hn, mem_empty_iff_false] using hx n
    rw [he]
    exact isPreconnected_empty
  · have hne : ∀ n, (S n).Nonempty := by
      intro n
      exact Set.ne_empty_iff_nonempty.mp (fun hn ↦ hempty ⟨n, hn⟩)
    let : ∀ n, CompactSpace (S n) := fun n ↦ isCompact_iff_compactSpace.mp (hc n)
    let : ∀ n, ConnectedSpace (S n) := fun n ↦
      isConnected_iff_connectedSpace.mp ⟨hne n, hconn n⟩
    rw [← range_restrictInclusion f S hS]
    exact isPreconnected_range (restrictInclusion f S hS).continuous

variable [∀ n, T2Space (X n)]

/-- Intersections of compact subsets are determined by intersections of their coordinate images. -/
theorem inter_eq_coordinate_conditions {A B : Set (Limit f)} (hA : IsCompact A)
    (hB : IsCompact B) :
    A ∩ B = {x : Limit f | ∀ n, projection f n x ∈ projection f n '' A ∩ projection f n '' B} := by
  ext x
  simp only [mem_inter_iff, mem_ofPred_eq, mem_compact_iff_projections f hA x,
    mem_compact_iff_projections f hB x, forall_and]

omit [∀ n, T2Space (X n)] in
/-- Intersections of coordinate images are compatible with the bonding maps. -/
theorem mapsTo_inter_projection_images (A B : Set (Limit f)) (n : ℕ) :
    MapsTo (f n) (projection f (n + 1) '' A ∩ projection f (n + 1) '' B)
      (projection f n '' A ∩ projection f n '' B) := by
  rintro z ⟨⟨a, ha, rfl⟩, b, hb, he⟩
  exact ⟨⟨a, ha, (bonding_projection f n a).symm⟩,
    ⟨b, hb, (bonding_projection f n b).symm.trans (congrArg (f n) he)⟩⟩

/-- Hereditary unicoherence is preserved by inverse limits, without onto bonding maps. -/
theorem hereditarilyUnicoherentSpace
    (hX : ∀ n, HereditarilyUnicoherentSpace (X n)) : HereditarilyUnicoherentSpace (Limit f) := by
  intro A B hAc hA hBc hB
  rw [inter_eq_coordinate_conditions f hAc hBc]
  apply isPreconnected_coordinate_conditions f
    (fun n ↦ projection f n '' A ∩ projection f n '' B)
    (mapsTo_inter_projection_images f A B)
  · intro n
    exact (hAc.image (projection f n).continuous).inter
      (hBc.image (projection f n).continuous)
  · intro n
    exact hX n _ _ (hAc.image (projection f n).continuous)
      (hA.image _ (projection f n).continuous.continuousOn)
      (hBc.image (projection f n).continuous)
      (hB.image _ (projection f n).continuous.continuousOn)

end SequentialInverseLimit
end TopologyByExample

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SplitInverseSequences
section _Consolidated_002

/-!
# Retained stages in split inverse sequences

Continuous right inverses retain every stage in the actual inverse limit.
Projection images preserve nondegeneracy at later stages.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n)) (s : ∀ n, C(X n, X (n + 1)))

/-- Compose retained inclusions forward through a finite part of the system. -/
def forward (m n : ℕ) (hmn : m ≤ n) : C(X m, X n) :=
  Nat.leRecOn hmn (fun {k} g ↦ (s k).comp g) (ContinuousMap.id (X m))

/-- Forward inclusion into the same stage is the identity. -/
theorem forward_self (n : ℕ) : forward s n n le_rfl = ContinuousMap.id (X n) :=
  Nat.leRecOn_self _

/-- A forward inclusion to the next stage composes the last retained inclusion. -/
theorem forward_succ (m n : ℕ) (hmn : m ≤ n) :
    forward s m (n + 1) (Nat.le_succ_of_le hmn) = (s n).comp (forward s m n hmn) :=
  Nat.leRecOn_succ hmn _

variable [∀ n, Nonempty (X n)]

/-- The prescribed forward tail, before its earlier coordinates are filled backwards. -/
def forwardTail (m : ℕ) : C(X m, ∀ n, X n) where
  toFun x n := if h : m ≤ n then forward s m n h x else Classical.choice inferInstance
  continuous_toFun := continuous_pi fun n ↦ by
    by_cases h : m ≤ n
    · simpa only [dite_eq_left h] using (forward s m n h).continuous
    · simp only [dite_eq_right h]
      exact continuous_const

variable (hfs : ∀ n x, f n (s n x) = x)

include hfs in
/-- Fill the earlier coordinates to obtain a genuine compatible point. -/
theorem fill_forwardTail_mem (m : ℕ) (x : X m) : fill f m (forwardTail s m x) ∈ carrier f := by
  intro n
  by_cases hn : n < m
  · exact fill_mem_prefix f m _ n hn
  · have hmn : m ≤ n := by omega
    rw [fill_eq_above f m _ (n + 1) (by omega), fill_eq_above f m _ n hmn]
    change f n (if h : m ≤ n + 1 then forward s m (n + 1) h x else _) =
      (if h : m ≤ n then forward s m n h x else _)
    rw [dite_eq_left (Nat.le_succ_of_le hmn), dite_eq_left hmn, forward_succ s m n hmn]
    exact hfs n _

/-- The actual continuous retained-stage embedding into the inverse limit. -/
def retainedStage (m : ℕ) : C(X m, Limit f) :=
  ⟨fun x ↦ ⟨fill f m (forwardTail s m x), fill_forwardTail_mem f s hfs m x⟩,
    ((continuous_fill f m).comp (forwardTail s m).continuous).subtype_mk _⟩

/-- Later coordinates of the retained stage are the prescribed forward inclusions. -/
theorem projection_retainedStage (m n : ℕ) (hmn : m ≤ n) (x : X m) :
    projection f n (retainedStage f s hfs m x) = forward s m n hmn x := by
  change fill f m (forwardTail s m x) n = _
  rw [fill_eq_above f m _ n hmn]
  exact dite_eq_left hmn

/-- Projection back to a retained stage is exactly the identity. -/
theorem projection_retainedStage_self (m : ℕ) (x : X m) :
    projection f m (retainedStage f s hfs m x) = x := by
  rw [projection_retainedStage f s hfs m m le_rfl, forward_self]
  rfl

/-- Every retained-stage map is injective. -/
theorem injective_retainedStage (m : ℕ) : Function.Injective (retainedStage f s hfs m) := by
  intro x y he
  have h := congrArg (projection f m) he
  simpa only [projection_retainedStage_self] using h

/-- Retaining a point after one inclusion gives the same point of the inverse limit. -/
theorem retainedStage_inclusion (m : ℕ) (x : X m) :
    retainedStage f s hfs (m + 1) (s m x) = retainedStage f s hfs m x := by
  have hforward (n : ℕ) (hmn : m + 1 ≤ n) :
      forward s (m + 1) n hmn (s m x) = forward s m n (by omega) x := by
    induction n, hmn using Nat.le_induction with
    | base =>
      rw [forward_self, forward_succ s m m le_rfl, forward_self]
      rfl
    | succ n hn ih =>
      rw [forward_succ s (m + 1) n hn, forward_succ s m n (by omega)]
      exact congrArg (s n) ih
  have hlater (n : ℕ) (hmn : m + 1 ≤ n) :
      projection f n (retainedStage f s hfs (m + 1) (s m x)) =
        projection f n (retainedStage f s hfs m x) := by
    rw [projection_retainedStage f s hfs (m + 1) n hmn,
      projection_retainedStage f s hfs m n (by omega)]
    exact hforward n hmn
  apply Subtype.ext
  funext n
  rcases le_total n (m + 1) with hn | hn
  · exact projection_eq_of_le f hn (hlater (m + 1) le_rfl)
  · exact hlater n hn

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- A nondegenerate coordinate image stays nondegenerate in all later coordinates. -/
theorem not_subsingleton_projection_image_of_le {C : Set (Limit f)} {n m : ℕ}
    (hnm : n ≤ m) (hC : ¬(projection f n '' C).Subsingleton) :
    ¬(projection f m '' C).Subsingleton := by
  intro hm
  apply hC
  rintro x ⟨u, hu, rfl⟩ y ⟨v, hv, rfl⟩
  exact projection_eq_of_le f hnm (hm (mem_image_of_mem _ hu) (mem_image_of_mem _ hv))

/-- Applying one bond to a coordinate image gives exactly the preceding image. -/
theorem bonding_projection_image (C : Set (Limit f)) (n : ℕ) :
    f n '' (projection f (n + 1) '' C) = projection f n '' C := by
  rw [image_image]
  congr 1
  funext z
  exact bonding_projection f n z

/-- Every nondegenerate subset has a nondegenerate coordinate image. -/
theorem exists_not_subsingleton_projection_image {C : Set (Limit f)} (hC : ¬C.Subsingleton) :
    ∃ n, ¬(projection f n '' C).Subsingleton := by
  by_contra h
  push Not at h
  apply hC
  intro x hx y hy
  apply Subtype.ext
  funext n
  exact h n (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

end TopologyByExample.SequentialInverseLimit

end
end
end _Consolidated_002
