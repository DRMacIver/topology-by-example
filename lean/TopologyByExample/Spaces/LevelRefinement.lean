/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# An ideal of sets with point-finite open neighbourhoods

Fix a natural number at each point of a space. We allow deletion of sets
which meet each level in finitely many points and whose points admit
a point-finite family of open neighbourhoods. The original opens with
such deletions form a base for a finer topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement

variable {Y : Type} [TopologicalSpace Y] {h : Y → ℕ} {S T : Set Y}

/-- A set finite on each level whose points admit point-finite open expansions. -/
structure Small (h : Y → ℕ) (S : Set Y) : Prop where
  /-- Each level meets this set in finitely many points. -/
  finite : ∀ n, {x ∈ S | h x = n}.Finite
  /-- Point-finiteness counts the indices of the open neighbourhoods. -/
  expand : ∃ V : Y → Set Y, (∀ x ∈ S, IsOpen (V x) ∧ x ∈ V x) ∧
    ∀ y, {x ∈ S | y ∈ V x}.Finite

/-- Finite sets always belong to the ideal. -/
theorem small_of_finite (hf : S.Finite) : Small h S :=
  ⟨fun _ ↦ hf.subset fun _ hx ↦ hx.1, fun _ ↦ univ,
    fun _ _ ↦ ⟨isOpen_univ, trivial⟩, fun _ ↦ hf.subset fun _ hx ↦ hx.1⟩

/-- The same neighbourhoods work on every subset. -/
theorem Small.mono (hs : Small h S) (ht : T ⊆ S) : Small h T := by
  obtain ⟨V, ho, hf⟩ := hs.expand
  exact ⟨fun n ↦ (hs.finite n).subset fun _ hx ↦ ⟨ht hx.1, hx.2⟩,
    V, fun x hx ↦ ho x (ht hx), fun y ↦ (hf y).subset fun _ hx ↦ ⟨ht hx.1, hx.2⟩⟩

/-- Use the first expansion on the overlap of the two sets. -/
theorem Small.union (hs : Small h S) (ht : Small h T) : Small h (S ∪ T) := by
  classical
  obtain ⟨V, ho, hf⟩ := hs.expand
  obtain ⟨W, hp, hg⟩ := ht.expand
  refine ⟨fun n ↦ ((hs.finite n).union (ht.finite n)).subset ?_,
    (fun x ↦ if x ∈ S then V x else W x), ?_, fun y ↦ ((hf y).union (hg y)).subset ?_⟩
  · rintro x ⟨hx, he⟩
    exact hx.imp (fun h ↦ ⟨h, he⟩) (fun h ↦ ⟨h, he⟩)
  · intro x hx
    dsimp only
    split_ifs with hs'
    · exact ho x hs'
    exact hp x (hx.resolve_left hs')
  rintro x ⟨hx, hy⟩
  dsimp only at hy
  split_ifs at hy with hs'
  · exact .inl ⟨hs', hy⟩
  exact .inr ⟨hx.resolve_left hs', hy⟩

/-- Finite unions are small. -/
theorem small_biUnion {I : Type} {D : Set I} (hd : D.Finite) (A : I → Set Y)
    (ha : ∀ i ∈ D, Small h (A i)) : Small h (⋃ i ∈ D, A i) := by
  induction D, hd using Set.Finite.induction_on with
  | empty => simpa using (small_of_finite (h := h) (finite_empty (α := Y)))
  | @insert i D hi _ ih =>
    rw [biUnion_insert]
    exact (ha i (mem_insert _ _)).union (ih fun j hj ↦ ha j (mem_insert_of_mem _ hj))

/-- Small sets are countable unions of finite sets. -/
theorem Small.countable (hs : Small h S) : S.Countable := by
  have hf : (⋃ n, {x ∈ S | h x = n}).Countable :=
    countable_iUnion fun n ↦ (hs.finite n).countable
  exact hf.mono fun x hx ↦ mem_iUnion.mpr ⟨h x, show x ∈ S ∧ h x = h x from ⟨hx, rfl⟩⟩

/-- A small set has finite intersection with every set using finitely many levels. -/
theorem Small.finite_inter (hs : Small h S) (ht : (h '' T).Finite) : (S ∩ T).Finite :=
  (ht.biUnion fun n _ ↦ hs.finite n).subset fun x hx ↦
    mem_iUnion₂.mpr ⟨h x, mem_image_of_mem _ hx.2, hx.1, rfl⟩

/-- The ideal expansion associated with the level function. -/
@[ext] structure Space (h : Y → ℕ) where
  /-- The underlying point in the original space. -/
  val : Y

/-- The underlying set is unchanged. -/
def equiv (h : Y → ℕ) : Space h ≃ Y where
  toFun := Space.val
  invFun := Space.mk
  left_inv _ := rfl
  right_inv _ := rfl

instance : TopologicalSpace (Space h) where
  IsOpen U := ∀ p ∈ U, ∃ O : Set Y, IsOpen O ∧ p.val ∈ O ∧
    ∃ S, Small h S ∧ p.val ∉ S ∧ Space.val ⁻¹' (O \ S) ⊆ U
  isOpen_univ p _ := ⟨univ, isOpen_univ, trivial, ∅, small_of_finite finite_empty,
    notMem_empty _, subset_univ _⟩
  isOpen_inter U V hu hv p hp := by
    obtain ⟨O, ho, h₁, S, hs, h₂, h₃⟩ := hu p hp.1
    obtain ⟨P, hp, h₄, T, ht, h₅, h₆⟩ := hv p hp.2
    exact ⟨O ∩ P, ho.inter hp, ⟨h₁, h₄⟩, S ∪ T, hs.union ht, fun h ↦ h.elim h₂ h₅,
      fun _ h ↦ ⟨h₃ ⟨h.1.1, fun e ↦ h.2 (.inl e)⟩, h₆ ⟨h.1.2, fun e ↦ h.2 (.inr e)⟩⟩⟩
  isOpen_sUnion A ha p hp := by
    obtain ⟨U, hu, h⟩ := mem_sUnion.mp hp
    obtain ⟨O, ho, h₁, S, hs, h₂, h₃⟩ := ha U hu p h
    exact ⟨O, ho, h₁, S, hs, h₂, h₃.trans (subset_sUnion_of_mem hu)⟩

/-- Neighbourhoods in the finer topology contain a basic difference. -/
theorem isOpen_iff {U : Set (Space h)} :
    IsOpen U ↔ ∀ p ∈ U, ∃ O : Set Y, IsOpen O ∧ p.val ∈ O ∧
      ∃ S, Small h S ∧ p.val ∉ S ∧ Space.val ⁻¹' (O \ S) ⊆ U := Iff.rfl

/-- Basic differences are open. -/
theorem isOpen_sdiff (ho : IsOpen T) (hs : Small h S) :
    IsOpen ((Space.val : Space h → Y) ⁻¹' (T \ S)) :=
  isOpen_iff.mpr fun _ hp ↦ ⟨T, ho, hp.1, S, hs, hp.2, Subset.rfl⟩

/-- The identity from the expansion to the original space is continuous. -/
theorem continuous_val : Continuous (Space.val : Space h → Y) :=
  continuous_def.mpr fun O ho ↦ isOpen_iff.mpr fun _ hp ↦
    ⟨O, ho, hp, ∅, small_of_finite finite_empty, notMem_empty _, fun _ hx ↦ hx.1⟩

instance [T2Space Y] : T2Space (Space h) :=
  T2Space.of_injective_continuous (equiv h).injective continuous_val

/-- Small sets are closed in the expansion. -/
theorem Small.isClosed (hs : Small h S) :
    IsClosed ((Space.val : Space h → Y) ⁻¹' S) := by
  rw [← isOpen_compl_iff]
  exact isOpen_iff.mpr fun _ hp ↦ ⟨univ, isOpen_univ, trivial, S, hs, hp, fun _ hx ↦ hx.2⟩

/-- Every subset of a small set is closed, so the set is discrete. -/
theorem Small.isDiscrete (hs : Small h S) :
    IsDiscrete ((Space.val : Space h → Y) ⁻¹' S) := by
  apply isDiscrete_iff_forall_mem_exists_isClosed.mpr
  intro T ht
  have he : Space.val ⁻¹' (Space.val '' T) = T := preimage_image_eq _ (equiv h).injective
  exact ⟨T, he ▸ (hs.mono (image_subset_iff.mpr ht)).isClosed, inter_eq_self_of_subset_left ht⟩

end TopologyByExample.LevelRefinement
