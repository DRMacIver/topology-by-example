/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Basic.Finite.Sum
public import TopologyByExample.Spaces.TaggedSpace.Basic
public import TopologyByExample.Theorems.CompactOpenBases

/-!
# Homeomorphisms of tagged spaces

A homeomorphism of a tagged space restricts to a homeomorphism of `N`. If it fixes `tag p`, this
restriction preserves `H p`. So the compact-open topology makes the homeomorphism group a
topological group as soon as `N` has a base of open sets each of which is preserved by all
homeomorphisms preserving a suitable finite number of the sets `H p`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TaggedSpace

variable {N P : Type*} [TopologicalSpace N] {H : P → Set N}

/-- The points of `N` are those which are not isolated and have no other point above them. -/
private theorem mem_range_node [T1Space N] [Nonempty P] (hN : ∀ x : N, ¬IsOpen {x})
    {z : TaggedSpace H} : z ∈ range node ↔ ¬IsOpen {z} ∧ ∀ w, w ⤳ z → w = z := by
  constructor
  · rintro ⟨x, rfl⟩
    refine ⟨fun h ↦ hN x ?_, fun w hw ↦ specializes_node.1 hw⟩
    have := h.preimage isOpenEmbedding_node.continuous
    rwa [← image_singleton, preimage_image_eq _ node_injective] at this
  · rintro ⟨h1, h2⟩
    rcases z with x | p | i | i | _
    · exact mem_range_self x
    · exact (h1 (isOpen_tag p)).elim
    · exact (h1 (isOpen_own i)).elim
    · cases h2 _ (own_specializes_join i)
    · cases h2 _ (specializes_last (tag (Classical.arbitrary P)))

/-- Every homeomorphism of the tagged space restricts to one of `N`. -/
theorem exists_restrict [T1Space N] [Nonempty P] (hN : ∀ x : N, ¬IsOpen {x})
    (h : TaggedSpace H ≃ₜ TaggedSpace H) : ∃ g : N ≃ₜ N, ∀ x, h (node x) = node (g x) := by
  have hr (z : TaggedSpace H) : z ∈ range node ↔ h z ∈ range node := by
    rw [mem_range_node hN, mem_range_node hN]
    refine and_congr (not_congr ?_) ⟨fun H w hw ↦ ?_, fun H w hw ↦ ?_⟩
    · rw [← image_singleton, h.isOpen_image]
    · rw [← H (h.symm w) (by simpa using hw.map h.symm.continuous), h.apply_symm_apply]
    · exact h.injective (H _ (hw.map h.continuous))
  let e : N ≃ₜ range (node (H := H)) := isOpenEmbedding_node.isEmbedding.toHomeomorph
  refine ⟨e.trans ((h.subtype hr).trans e.symm), fun x ↦ ?_⟩
  have : (e (e.symm (h.subtype hr (e x))) : TaggedSpace H) = h (node x) := by
    rw [e.apply_symm_apply]
    rfl
  exact this.symm

private theorem apply_last [T1Space N] (h : TaggedSpace H ≃ₜ TaggedSpace H) : h last = last := by
  have := (specializes_last (h.symm last)).map h.continuous
  rw [h.apply_symm_apply] at this
  exact ((specializes_last (h last)).antisymm this).eq

/-- Membership in `H p` is visible in the order of the tagged space. -/
private theorem mem_iff_exists_join [T1Space N] {p : P} {x : N} : x ∈ H p ↔
    ∃ z : TaggedSpace H, z ≠ last ∧ node x ⤳ z ∧ tag p ⤳ z := by
  constructor
  · intro hx
    exact ⟨join ⟨p, x, hx⟩, by simp, node_specializes_join ⟨p, x, hx⟩,
      tag_specializes_join ⟨p, x, hx⟩⟩
  · rintro ⟨y | q | i | i | _, hz, h1, h2⟩
    · cases specializes_node.1 h2
    · cases specializes_tag.1 h1
    · cases specializes_own.1 h1
    · have h1 := specializes_join.1 h1
      have h2 := specializes_join.1 h2
      simp only [reduceCtorEq, false_or, or_false, node.injEq, tag.injEq] at h1 h2
      exact h1 ▸ h2 ▸ i.mem
    · exact (hz rfl).elim

private theorem restrict_mem [T1Space N] {h : TaggedSpace H ≃ₜ TaggedSpace H} {g : N ≃ₜ N}
    (hg : ∀ x, h (node x) = node (g x)) {p : P} (hp : h (tag p) = tag p) (x : N) :
    g x ∈ H p ↔ x ∈ H p := by
  rw [mem_iff_exists_join, mem_iff_exists_join]
  constructor
  · rintro ⟨z, hz, h1, h2⟩
    refine ⟨h.symm z, fun hl ↦ hz ?_, ?_, ?_⟩
    · rw [← h.apply_symm_apply z, hl, apply_last]
    · rw [← hg] at h1
      simpa using h1.map h.symm.continuous
    · rw [← hp] at h2
      simpa using h2.map h.symm.continuous
  · rintro ⟨z, hz, h1, h2⟩
    refine ⟨h z, fun hl ↦ hz (h.injective (hl.trans (apply_last h).symm)), ?_, ?_⟩
    · rw [← hg]
      exact h1.map h.continuous
    · rw [← hp]
      exact h2.map h.continuous

/-- Suppose that `N` has a base of open sets, each preserved by all homeomorphisms which preserve
a suitable finite number of the sets `H p`. Then the compact-open topology makes the homeomorphism
group of the tagged space a topological group. -/
theorem compactOpenHomeoGroup [T1Space N] [Nonempty P] (hN : ∀ x : N, ¬IsOpen {x})
    (hb : ∀ x : N, ∀ U : Set N, IsOpen U → x ∈ U → ∃ V, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
      ∃ F : Set P, F.Finite ∧ ∀ g : N ≃ₜ N, (∀ p ∈ F, ∀ y, g y ∈ H p ↔ y ∈ H p) →
        ∀ y ∈ V, g y ∈ V) : CompactOpenHomeoGroup (TaggedSpace H) := by
  refine .of_isolated ?_
  rintro (x | p | i | i | _) U hU hz
  · obtain ⟨V, hV, hx, hVU, F, hF, h⟩ := hb x _ hU.1 hz
    refine ⟨_, isOpen_image hV, mem_image_of_mem _ hx, image_subset_iff.2 hVU, tag '' F,
      hF.image _, ?_, fun f hf ↦ ?_⟩
    · rintro _ ⟨p, -, rfl⟩
      exact isOpen_tag p
    · obtain ⟨g, hg⟩ := exists_restrict hN f
      rintro _ ⟨y, hy, rfl⟩
      rw [hg]
      exact mem_image_of_mem _ (h g (fun p hp ↦ restrict_mem hg
        (hf _ (mem_image_of_mem _ hp))) y hy)
  · exact ⟨_, isOpen_tag p, rfl, singleton_subset_iff.2 hz, {tag p}, finite_singleton _,
      by simpa using isOpen_tag p, fun f hf y hy ↦ by rw [hy]; exact hf _ rfl⟩
  · exact ⟨_, isOpen_own i, rfl, singleton_subset_iff.2 hz, {own i}, finite_singleton _,
      by simpa using isOpen_own i, fun f hf y hy ↦ by rw [hy]; exact hf _ rfl⟩
  · obtain ⟨W, hW, hi, hWU⟩ := mem_nhds_join.1 (hU.mem_nhds hz)
    obtain ⟨V, hV, hx, hVW, F, hF, h⟩ := hb _ _ hW hi
    refine ⟨cone i V, isOpen_cone hV hx, rfl, Subset.trans ?_ hWU,
      insert (own i) (insert (tag i.idx) (tag '' F)), ((hF.image _).insert _).insert _, ?_,
      fun f hf ↦ ?_⟩
    · rintro (y | q | j | j | _) h
      exacts [hVW h, h, h, h, h]
    · rintro _ (rfl | rfl | ⟨p, -, rfl⟩)
      exacts [isOpen_own i, isOpen_tag _, isOpen_tag p]
    · obtain ⟨g, hg⟩ := exists_restrict hN f
      have ho : f (own i) = own i := hf _ (mem_insert _ _)
      have ht : f (tag i.idx) = tag i.idx := hf _ (mem_insert_of_mem _ (mem_insert _ _))
      have hj : f (join i) = join i := by
        have h1 := (own_specializes_join i).map f.continuous
        have hl : f (join i) ≠ last := fun h ↦ by
          cases f.injective (h.trans (apply_last f).symm)
        have hne : f (join i) ≠ own i := fun h ↦ by
          cases f.injective (h.trans ho.symm)
        rw [ho] at h1
        generalize f (join i) = z at h1 hl hne
        rcases z with y | q | j | j | _
        · cases specializes_node.1 h1
        · cases specializes_tag.1 h1
        · exact (hne (specializes_own.1 h1).symm).elim
        · have := specializes_join.1 h1
          simp only [reduceCtorEq, false_or, or_false, own.injEq] at this
          rw [this]
        · exact (hl rfl).elim
      rintro (y | q | j | j | _) hy
      · rw [hg]
        exact h g (fun p hp ↦ restrict_mem hg (hf _ (Or.inr (Or.inr (mem_image_of_mem _ hp))))) y hy
      · obtain rfl := tag_mem_cone.1 hy
        rwa [ht]
      · obtain rfl := own_mem_cone.1 hy
        rwa [ho]
      · obtain rfl := join_mem_cone.1 hy
        rwa [hj]
      · exact hy.elim
  · obtain rfl := hU.2.2 hz
    exact ⟨univ, isOpen_univ, trivial, Subset.rfl, ∅, finite_empty, by simp,
      fun _ _ _ _ ↦ trivial⟩

/-- Finitely many classes of points of `N`, one class of indices and one class of incidences
leave finitely many orbits. -/
theorem finitelyManyOrbitsSpace {ι : Type*} [Finite ι] (c : N → ι)
    (hn : ∀ x y, c x = c y → ∃ (σ : P ≃ P) (g : N ≃ₜ N),
      (∀ p x, g x ∈ H (σ p) ↔ x ∈ H p) ∧ g x = y)
    (hp : ∀ p q, ∃ (σ : P ≃ P) (g : N ≃ₜ N), (∀ p x, g x ∈ H (σ p) ↔ x ∈ H p) ∧ σ p = q)
    (hi : ∀ i j : Incidence H, ∃ (σ : P ≃ P) (g : N ≃ₜ N),
      (∀ p x, g x ∈ H (σ p) ↔ x ∈ H p) ∧ σ i.idx = j.idx ∧ g i.pt = j.pt) :
    FinitelyManyOrbitsSpace (TaggedSpace H) := by
  let d : TaggedSpace H → ι ⊕ Fin 4
    | node x => .inl (c x)
    | tag _ => .inr 0
    | own _ => .inr 1
    | join _ => .inr 2
    | last => .inr 3
  have key (z w : TaggedSpace H) (h : d z = d w) :
      ∃ f : TaggedSpace H ≃ₜ TaggedSpace H, f z = w := by
    rcases z with x | p | i | i | _ <;> rcases w with y | q | j | j | _ <;>
      try (simp [d] at h; done)
    · obtain ⟨σ, g, hg, h⟩ := hn x y (Sum.inl.inj h)
      exact ⟨extend σ g hg, congrArg node h⟩
    · obtain ⟨σ, g, hg, h⟩ := hp p q
      exact ⟨extend σ g hg, congrArg tag h⟩
    · obtain ⟨σ, g, hg, h⟩ := hi i j
      exact ⟨extend σ g hg, congrArg own (Incidence.ext h.1 h.2)⟩
    · obtain ⟨σ, g, hg, h⟩ := hi i j
      exact ⟨extend σ g hg, congrArg join (Incidence.ext h.1 h.2)⟩
    · exact ⟨.refl _, rfl⟩
  refine ⟨Finite.of_injective (fun q : Quotient (homeoOrbitSetoid (TaggedSpace H)) ↦ d q.out)
    fun p q hpq ↦ ?_⟩
  rw [← Quotient.out_eq p, ← Quotient.out_eq q]
  exact Quotient.sound (key _ _ hpq)

end TopologyByExample.TaggedSpace
