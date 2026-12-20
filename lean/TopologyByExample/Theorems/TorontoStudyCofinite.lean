/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorontoStudyPartition

/-!
# Sums of cofinite spaces and partition embeddings

The same matching of blocks works after giving each block the
cofinite topology. If all the blocks are infinite one can then
witness failure of the Toronto property with an isolated point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology

namespace TopologyByExample

universe u

namespace TorontoStudy

variable {X I : Type u}

/-- The topological sum of the fibres of a map, each carrying
the cofinite topology. -/
@[expose, instance_reducible] public def cofiniteSum (p : X → I) : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, {y | p y = p x ∧ y ∉ U}.Finite
  isOpen_univ _ _ := finite_empty.subset (fun _ h ↦ h.2 trivial)
  isOpen_inter U V hu hv x hx := by
    apply ((hu x hx.1).union (hv x hx.2)).subset
    intro y hy
    by_cases hyu : y ∈ U
    · exact Or.inr ⟨hy.1, fun h ↦ hy.2 ⟨hyu, h⟩⟩
    · exact Or.inl ⟨hy.1, hyu⟩
  isOpen_sUnion F h x hx := by
    obtain ⟨U, hu, hxu⟩ := hx
    exact (h U hu _ hxu).subset fun y hy ↦ ⟨hy.1, fun h ↦ hy.2 ⟨U, hu, h⟩⟩

/-- Every sum of cofinite spaces is T₁. -/
public theorem cofiniteSum_t1 (p : X → I) : letI := cofiniteSum p
    T1Space X := by
  let := cofiniteSum p
  constructor
  intro x
  apply isOpen_compl_iff.mp
  intro y _
  exact (finite_singleton x).subset fun z hz ↦ not_not.mp hz.2

/-- An injection preserving and reflecting equality of labels
embeds the sum of cofinite spaces into itself. -/
public theorem cofiniteSum_embedding (p : X → I) {f : X → X} (hf : Function.Injective f)
    (he : ∀ a b, p (f a) = p (f b) ↔ p a = p b) : letI := cofiniteSum p
    IsEmbedding f := by
  let := cofiniteSum p
  refine ⟨⟨?_⟩, hf⟩
  ext U
  rw [isOpen_induced_iff]
  constructor
  · intro hu
    let V := {y | (∃ a ∈ U, p y = p (f a)) ∧ y ∉ f '' Uᶜ}
    refine ⟨V, ?_, ?_⟩
    · rintro y ⟨⟨a, ha, hy⟩, _⟩
      apply ((hu a ha).image f).subset
      rintro z ⟨hz, hn⟩
      have hz' := hz.trans hy
      have him : z ∈ f '' Uᶜ := by
        by_contra h
        exact hn ⟨⟨a, ha, hz'⟩, h⟩
      obtain ⟨b, hb, rfl⟩ := him
      exact ⟨b, ⟨(he _ _).mp hz', hb⟩, rfl⟩
    · ext x
      constructor
      · exact fun h ↦ by_contra fun hx ↦ h.2 ⟨x, hx, rfl⟩
      · refine fun hx ↦ ⟨⟨x, hx, rfl⟩, ?_⟩
        rintro ⟨y, hy, hyx⟩
        exact hy (hf hyx ▸ hx)
  · rintro ⟨V, hv, rfl⟩ x hx
    apply ((hv _ hx).preimage hf.injOn).subset
    exact fun y hy ↦ ⟨(he _ _).mpr hy.1, hy.2⟩

variable [Infinite X]

/-- With singularly many points, small fibres and just the cofinality
many labels, the sum of cofinite blocks is weakly quasi-minimal. -/
public theorem weak_cofiniteSum {p : X → I} (hc : #I = (#X).ord.cof)
    (hi : #I < #X) (hs : ∀ i, #{x | p x = i} < #X) : letI := cofiniteSum p
    WeaklyQuasiMinimal X := by
  let := cofiniteSum p
  intro A ha
  obtain ⟨g, f, hg, hf, he, hr⟩ := copy_partition hc hi hs ha
  refine ⟨f, cofiniteSum_embedding p hf (fun a b ↦ ?_), hr⟩
  change (p ∘ f) a = (p ∘ f) b ↔ _
  rw [he]
  exact hg.eq_iff

/-- If all the blocks are infinite and small, reducing one to a
singleton creates an isolated point in a full-size subspace. -/
public theorem not_toronto_cofiniteSum {p : X → I} (hs : ∀ i, #{x | p x = i} < #X)
    (hi : ∀ i, {x | p x = i}.Infinite) : letI := cofiniteSum p
    ¬ TorontoSpace X := by
  let := cofiniteSum p
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  let B := {y | p y = p x}
  let S := insert x Bᶜ
  have hm : #X ≤ #S := (mk_compl_of_infinite B (hs _)).ge.trans
    (mk_le_mk_of_subset (subset_insert _ _))
  obtain ⟨e⟩ := TorontoSpace.out S (Cardinal.eq.mp (le_antisymm hm (mk_set_le _)))
  have ho : IsOpen B := by
    intro y hy
    exact finite_empty.subset fun z hz ↦ hz.2 (hz.1.trans hy)
  let a : S := ⟨x, mem_insert _ _⟩
  have heq : Subtype.val ⁻¹' B = ({a} : Set S) := by
    ext b
    constructor
    · intro hb
      exact Subtype.ext (b.property.resolve_right (not_not.mpr hb))
    · rintro rfl
      exact rfl
  have ha : IsOpen ({a} : Set S) := heq ▸ ho.preimage continuous_subtypeVal
  let y := e.symm a
  have hy : IsOpen ({y} : Set X) := by
    simpa only [y, Set.image_singleton] using e.symm.isOpenMap _ ha
  apply hi (p y)
  apply ((hy y rfl).union (finite_singleton y)).subset
  intro z hz
  exact (em (z ∈ ({y} : Set X))).elim Or.inr (fun hn ↦ Or.inl ⟨hz, hn⟩)

end TorontoStudy
end TopologyByExample
