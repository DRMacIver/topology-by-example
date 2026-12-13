/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0250.Admissible

/-!
# Minimal continua meeting their images

In addition to ordinary minimality we need minimality among continua
satisfying an extra condition on the admissible continua that leave them.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0250

variable {X : Type} [TopologicalSpace X] {a b : X} {C K L R M : Set X} {f : X → X}

/-- Whenever an admissible continuum starts in the set and escapes, its
outside part accumulates at every point of the set. -/
def Boundary (f : X → X) (R : Set X) : Prop :=
  ∀ ⦃a : X⦄ ⦃C : Set X⦄, a ∈ R → Adm f a C → ¬ C ⊆ R → R ⊆ tail C R

/-- The boundary condition persists at intersections. -/
private theorem boundary_iInter {ι : Type} {S : ι → Set X}
    (h : ∀ i, Boundary f (S i)) : Boundary f (⋂ i, S i) := by
  intro a C ha hc he
  obtain ⟨x, hx, hnx⟩ := not_subset.mp he
  obtain ⟨i, hi⟩ := not_forall.mp (mt mem_iInter.mpr hnx)
  have hs := iInter_subset S i
  exact hs.trans ((h i (hs ha) hc (fun hh ↦ hi (hh hx))).trans (tail_anti hs))

/-- An image avoiding the retained side supplies a witness for each test. -/
theorem Span.cut_adm [CompactSpace X] [T2Space X] (h : Span a b C) (hk : Part b C K)
    (hf : Continuous f) (hl : Cont L) (hb : b ∈ f '' L)
    (hx : ∃ x ∈ K ∩ tail C K, x ∈ L) (hd : Disjoint (f '' L) (tail C K)) :
    Adm f a (tail C K) := by
  obtain ⟨x, hx, hxl⟩ := hx
  refine ⟨(h.cut hk hx).root, ?_⟩
  intro P hp
  refine ⟨x, hx.2, K ∪ f '' L, hk.toCont.union (hl.image hf) ⟨b, hk.mem, hb⟩,
    .inl hx.1, .inr (mem_image_of_mem f hxl), disjoint_union_left.mpr ?_⟩
  exact ⟨(h.cut_disjoint hk hp).symm, hd.mono_right hp.sub⟩

variable [CompactSpace X] [T2Space X]

/-- Minimize among hits with the indicated intersection property. -/
private theorem min_hit (hf : Continuous f) (P : Set X → Prop)
    (hP : ∀ {ι : Type} [Nonempty ι] {S : ι → Set X}, (∀ i, P (S i)) → P (⋂ i, S i))
    (hr : Cont R) (hh : Hit f R) (hp : P R) :
    ∃ C ⊆ R, Cont C ∧ Hit f C ∧ P C ∧
      ∀ D, Cont D → Hit f D → P D → D ⊆ C → C ⊆ D := by
  let 𝒜 := {C | Cont C ∧ Hit f C ∧ P C}
  have lower : ∀ c ⊆ 𝒜, IsChain (· ⊆ ·) c → c.Nonempty → ∃ D ∈ 𝒜, ∀ C ∈ c, D ⊆ C := by
    intro c hs hc hn
    have := hn.to_subtype
    have hd := chain_down hc
    exact ⟨_, ⟨cont_iInter hd (fun i ↦ (hs i.property).1),
      hit_iInter hf hd (fun i ↦ (hs i.property).1.closed) (fun i ↦ (hs i.property).2.1),
      hP (fun i ↦ (hs i.property).2.2)⟩, fun C hC ↦ iInter_subset _ (⟨C, hC⟩ : c)⟩
  obtain ⟨C, hC, hm⟩ := zorn_superset_nonempty 𝒜 lower R ⟨hr, hh, hp⟩
  exact ⟨C, hC, hm.1.1, hm.1.2.1, hm.1.2.2, fun _ hd hh hp ↦ hm.2 ⟨hd, hh, hp⟩⟩

/-- Choose a minimal hit subject to the boundary condition. -/
theorem minimal_boundary (hu : IsHereditarilyUnicoherent X) (hf : Continuous f) :
    ∃ R, Cont R ∧ Hit f R ∧ Boundary f R ∧
      ∀ D, Cont D → Hit f D → Boundary f D → D ⊆ R → R ⊆ D := by
  have : ConnectedSpace X := hu.1.2.2.1
  obtain ⟨x⟩ := ‹ConnectedSpace X›.toNonempty
  obtain ⟨R, _, h⟩ := min_hit hf (Boundary f) (fun hi ↦ boundary_iInter hi)
    (show Cont univ from ⟨isClosed_univ, isConnected_univ⟩)
    ⟨x, mem_univ _, mem_univ _⟩ (fun _ _ _ _ hn ↦ (hn (subset_univ _)).elim)
  exact ⟨R, h⟩

/-- A minimal hit is spanned by a point and its image. Cutting it at a
proper part containing the image gives a nondegenerate admissible continuum. -/
theorem seed (hu : IsHereditarilyUnicoherent X) (hf : Continuous f)
    (hs : Splits f) (hr : Cont R) (hh : Hit f R) :
    ∃ a C, Adm f a C ∧ C.Nontrivial ∧ C ⊆ R := by
  obtain ⟨M, hm, hc, ⟨a, ha, hfa⟩, _, hmin⟩ :=
    min_hit hf (fun _ ↦ True) (fun _ ↦ trivial) hr hh trivial
  have hspan : Span a (f a) M := by
    refine ⟨hc, ha, hfa, ?_⟩
    intro D hd hda hdf
    have hi := hc.inter hd hu ⟨a, ha, hda⟩
    exact (hmin _ hi ⟨a, ⟨ha, hda⟩, hfa, hdf⟩ trivial inter_subset_left).trans inter_subset_right
  obtain ⟨A, B, hA, hB, hAM, hBM, hcov⟩ := hs hc ⟨a, ha, hfa⟩
  have cut (K L : Set X) (hk : Part (f a) M K) (hl : Cont L)
      (hn : ¬ M ⊆ L) (hcover : M ⊆ K ∪ L) :
      ∃ C, Adm f a C ∧ C.Nontrivial ∧ C ⊆ R := by
    have ht := hspan.symm.root.tail_cont hk
    obtain ⟨x, hxk, hx⟩ := hspan.symm.root.touch hk
    have has := (hspan.cut hk ⟨hxk, hx⟩).left
    have hd : Disjoint (f '' tail M K) (tail M K) := by
      apply disjoint_left.mpr
      rintro _ ⟨z, hz, rfl⟩ hfz
      exact hn ((hmin _ ht ⟨z, hz, hfz⟩ trivial (tail_sub hc)).trans (tail_le hcover hl.closed))
    refine ⟨_, hspan.cut_adm hk hf ht (mem_image_of_mem f has) ⟨x, ⟨hxk, hx⟩, hx⟩ hd,
      nontrivial_of_mem_mem_ne has hx ?_, (tail_sub hc).trans hm⟩
    exact fun he ↦ hspan.symm.out hk (he.symm ▸ hxk)
  refine ⟨a, ?_⟩
  rcases hcov hfa with h | h
  · exact cut A B ⟨hA, h, hAM.1, hAM.2⟩ hB hBM.2 hcov
  exact cut B A ⟨hB, h, hBM.1, hBM.2⟩ hA hAM.2 (by rwa [union_comm])

end TopologyByExample.OpenProblems.Solutions.TbeOp0250
