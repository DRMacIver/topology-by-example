/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateStar

/-!
# Basic properties of private stars

When no point is focal, each original point has a proper open neighbourhood.
Expanding this neighbourhood misses a ray, so regularising it cannot add the root.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PrivateStar

open PrivateExtension

variable {X : Type*} [TopologicalSpace X]

instance [T0Space X] : T0Space (PrivateStar X) where
  t0 a b h := by
    have ho := embedding (X := X) |>.isOpen_range
    cases a <;> cases b
    · rfl
    · exact ((show root ∉ range (point (X := X)) by simp)
        ((h.mem_open_iff ho).mpr (mem_range_self _))).elim
    · exact ((show root ∉ range (point (X := X)) by simp)
        ((h.mem_open_iff ho).mp (mem_range_self _))).elim
    exact congrArg point (inseparable_iff_eq.mp (embedding.isInducing.inseparable_iff.mp h))

instance [Nonempty X] : HasIsolatedPoint (PrivateStar X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨_, open_singleton x true⟩

/-- The root is a closed point. -/
theorem closed_root : IsClosed ({root} : Set (PrivateStar X)) := by
  apply isOpen_compl_iff.mp
  convert (embedding (X := X)).isOpen_range using 1
  ext z
  cases z <;> simp

/-- The root and the original closed copy have no disjoint open neighbourhoods. -/
theorem not_normal [Nonempty X] : ¬ NormalSpace (PrivateStar X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    normal_separation (closed_root (X := X)) base_embedding.isClosed_range (by simp)
  exact disjoint_left.mp hd (hu.2 (hx rfl) x) (hv.1.2 x (hy (mem_range_self x)) true)

/-- The root and the original closed copy are disjoint. -/
theorem not_ultraconnected [Nonempty X] : ¬ UltraconnectedSpace (PrivateStar X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨z, hz, hz'⟩ := h.closure_inter_closure_nonempty root (point (base x))
  rw [closed_root.closure_eq] at hz
  obtain rfl : z = root := hz
  obtain ⟨y, hy⟩ := closure_minimal (singleton_subset_iff.mpr (mem_range_self x))
    base_embedding.isClosed_range hz'
  cases hy

private theorem to_root (z : PrivateStar X) : Joined z root := by
  have step {a b : PrivateStar X} (h : a ⤳ b) : Joined a b :=
    (h.joinedIn (mem_univ _) (mem_univ _)).joined
  have left (x : X) (i : Bool) : Joined (point (leaf x i)) (point (base x)) :=
    step (specializes_iff_forall_open.mpr fun _ ho hx ↦ ho.1.2 x hx i)
  have right (x : X) : Joined (point (base x)) root :=
    (left x true).symm.trans (step (specializes_iff_forall_open.mpr fun _ ho hr ↦ ho.2 hr x))
  rcases z with _ | (x | ⟨x, i⟩)
  · exact Joined.refl _
  · exact right x
  exact (left x i).trans (right x)

instance : PathPreconnectedSpace (PrivateStar X) :=
  ⟨fun a b ↦ (to_root a).trans (to_root b).symm⟩

private theorem isolated {U : Set (PrivateStar X)} {x : X} {i : Bool}
    (h : point (leaf x i) ∈ closure U) : point (leaf x i) ∈ U := by
  obtain ⟨_, rfl, hu⟩ := mem_closure_iff.mp h _ (open_singleton x i) rfl
  exact hu

private theorem regular_rays : IsRegularOpen (rays (X := X)) := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure open_rays)
  rintro (_ | (x | ⟨x, i⟩)) h
  · exact Or.inl rfl
  · have ho : IsOpen (interior (closure (rays (X := X)))) := isOpen_interior
    have hm := isolated (x := x) (i := false) (U := rays) (interior_subset (ho.1.2 x h false))
    simp [rays] at hm
  exact isolated (interior_subset h)

/-- A proper open neighbourhood over each point suffices for semiregularity. -/
theorem semiregular (hf : ¬ HasFocalPoint X) : SemiregularSpace (PrivateStar X) := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  rintro (_ | z) U hz hu
  · exact ⟨_, regular_rays, Or.inl rfl, rays_subset hu hz⟩
  obtain ⟨x, hx⟩ := not_forall.mp (show ¬ ∀ x : X, x ⤳ proj z from fun h ↦ hf ⟨_, h⟩)
  rw [specializes_iff_forall_open] at hx
  push Not at hx
  obtain ⟨S, hs, hzS, hxS⟩ := hx
  have hb :=
    (semiregularSpace_iff_isRegularOpen.mp (inferInstance : SemiregularSpace (PrivateExtension X)))
  obtain ⟨V, hv, hzv, hsub⟩ := hb.exists_subset_of_mem_open
    (show z ∈ point ⁻¹' U ∩ expand S from ⟨hz, hzS⟩)
    (hu.1.inter (open_expand hs))
  have hv' : IsRegularOpen V := hv
  refine ⟨point '' V, ?_, mem_image_of_mem _ hzv,
    image_subset_iff.mpr (hsub.trans inter_subset_left)⟩
  refine Subset.antisymm ?_ (interior_maximal subset_closure (open_point hv'.isOpen))
  rintro (_ | w) h
  · have ho : IsOpen (interior (closure (point '' V))) := isOpen_interior
    have hm := isolated (x := x) (i := true) (U := point '' V) (interior_subset (ho.2 h x))
    obtain ⟨_, hy, e⟩ := hm
    cases point.inj e
    exact (hxS (hsub hy).2).elim
  apply mem_image_of_mem
  have hm : w ∈ interior (point ⁻¹' closure (point '' V)) :=
    preimage_interior_subset_interior_preimage embedding.continuous h
  rwa [← embedding.isEmbedding.closure_eq_preimage_closure_image, isRegularOpen_iff.mp hv'] at hm

/-- Every closed neighbourhood of the root contains the original space. -/
theorem not_locallyRelativelyCompact (h : ¬ CompactSpace X) :
    ¬ LocallyRelativelyCompactSpace (PrivateStar X) := by
  intro hl
  obtain ⟨U, ho, hr, hk⟩ := hl.exists_isOpen_isCompact_closure root
  have hsub : range (point ∘ base : X → PrivateStar X) ⊆ closure U := by
    rintro _ ⟨x, rfl⟩
    exact mem_closure_iff.mpr fun _ hv hx ↦ ⟨_, hv.1.2 x hx true, ho.2 hr x⟩
  exact h ⟨base_embedding.isEmbedding.isCompact_iff.mpr
    (by rw [image_univ]; exact hk.of_isClosed_subset base_embedding.isClosed_range hsub)⟩

/-- At a focal point the whole private extension is a dense least neighbourhood. -/
theorem semiregular_iff : SemiregularSpace (PrivateStar X) ↔ ¬ HasFocalPoint X := by
  refine ⟨fun h hf ↦ ?_, semiregular⟩
  obtain ⟨x, hx⟩ := hf.out
  obtain ⟨U, hu, hxU, hs⟩ := (semiregularSpace_iff_isRegularOpen.mp h).exists_subset_of_mem_open
    (mem_range_self (f := point) (base x)) embedding.isOpen_range
  have hU : IsRegularOpen U := hu
  have all (y : X) : point (base y) ∈ U :=
    specializes_iff_forall_open.mp (hx y) _ hU.isOpen.1.1 hxU
  have hd : closure U = univ := by
    refine eq_univ_of_forall ?_
    rintro (_ | (y | ⟨y, i⟩))
    · exact mem_closure_iff.mpr fun _ ho hr ↦
        ⟨_, ho.2 hr x, hU.isOpen.1.2 x (all x) true⟩
    · exact subset_closure (all y)
    exact subset_closure (hU.isOpen.1.2 y (all y) i)
  have hm : root ∈ U := by rw [← isRegularOpen_iff.mp hU, hd, interior_univ]; trivial
  simpa using hs hm

/-- Distinct leaves have disjoint open singletons. -/
theorem not_hyperconnected [Nonempty X] : ¬ PreirreducibleSpace (PrivateStar X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨_, rfl, hy⟩ := nonempty_preirreducible_inter (open_singleton x true)
    (open_singleton x false) (singleton_nonempty _) (singleton_nonempty _)
  simp at hy

/-- The root and a leaf are comparable by specialisation. -/
theorem not_t1 [Nonempty X] : ¬ T1Space (PrivateStar X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  have h : IsOpen ({point (leaf x true)}ᶜ : Set (PrivateStar X)) := isOpen_compl_singleton
  exact h.2 (by simp) x rfl

end TopologyByExample.PrivateStar
