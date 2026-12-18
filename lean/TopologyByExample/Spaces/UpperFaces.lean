/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MoreCoherentProducts
public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Topology.GDelta.Basic

/-!
# Nonempty finite faces with the upper set topology

The principal opens of singletons form a point-finite refinement of
every open cover, but have no finite subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.UpperFaces

/-- A finite nonempty set of natural numbers. -/
@[ext] structure Space where
  /-- The vertices. -/
  val : Finset ℕ
  /-- Each face contains a vertex. -/
  nonempty : val.Nonempty

instance : Countable Space :=
  Function.Injective.countable (f := Space.val) fun _ _ ↦ Space.ext

private def vertex (i : ℕ) : Space := ⟨{i}, by simp⟩

instance : Nontrivial Space :=
  ⟨vertex 0, vertex 1, fun h ↦ by simpa [vertex] using congrArg Space.val h⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∀ y : Space, x.val ⊆ y.val → y ∈ U
  isOpen_univ := fun _ _ _ _ ↦ trivial
  isOpen_inter _ _ hu hv := fun x hx y hy ↦ ⟨hu x hx.1 y hy, hv x hx.2 y hy⟩
  isOpen_sUnion _ h := by
    rintro x ⟨U, hu, hx⟩ y hy
    exact mem_sUnion_of_mem (h U hu x hx y hy) hu

instance : AlexandrovDiscrete Space where
  isOpen_sInter _ h := fun x hx y hy U hu ↦ h U hu x (hx U hu) y hy

private def cone (x : Space) := {y : Space | x.val ⊆ y.val}

private theorem open_cone (x : Space) : IsOpen (cone x) :=
  fun _ h _ k ↦ Finset.Subset.trans h k

private theorem self_cone (x : Space) : x ∈ cone x := Finset.Subset.refl _

instance : T0Space Space where
  t0 x y h := Space.ext (Finset.Subset.antisymm
    ((h.mem_open_iff (open_cone x)).mp (self_cone x))
    ((h.mem_open_iff (open_cone y)).mpr (self_cone y)))

private def joinFace (x y : Space) : Space :=
  ⟨x.val ∪ y.val, x.nonempty.mono Finset.subset_union_left⟩

instance : PreirreducibleSpace Space where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    exact ⟨joinFace x y, trivial, hu x hx _ Finset.subset_union_left,
      hv y hy _ Finset.subset_union_right⟩

private theorem saturation_eq (x : Space) : saturation {x} = cone x :=
  Subset.antisymm (fun _ h ↦ h _ ⟨open_cone x, singleton_subset_iff.mpr (self_cone x)⟩)
    (fun y h _ hu ↦ hu.1 x (hu.2 rfl) y h)

instance : CoherentSpace Space where
  isCompact_inter K L hk sk hl sl := by
    obtain ⟨F, hf, rfl⟩ := finite_saturations hk sk
    obtain ⟨G, hg, rfl⟩ := finite_saturations hl sl
    rw [iUnion₂_inter]
    refine hf.isCompact_biUnion fun a _ ↦ ?_
    rw [inter_iUnion₂]
    refine hg.isCompact_biUnion fun b _ ↦ ?_
    have he : saturation {a} ∩ saturation {b} = saturation {joinFace a b} := by
      ext z
      simp only [saturation_eq, cone, mem_inter_iff, mem_ofPred_eq, joinFace,
        Finset.union_subset_iff]
    rw [he]
    exact isCompact_saturation_singleton _

private def star (i : ℕ) := cone (vertex i)

private theorem mem_star {x : Space} {i : ℕ} : x ∈ star i ↔ i ∈ x.val :=
  Finset.singleton_subset_iff

private theorem open_star (i : ℕ) : IsOpen (star i) := open_cone _

private theorem covered (x : Space) : x ∈ ⋃ i, star i := by
  obtain ⟨i, hi⟩ := x.nonempty
  exact mem_iUnion.mpr ⟨i, mem_star.mpr hi⟩

instance : MetacompactSpace Space where
  pointFinite_refinement U ho hc := by
    refine ⟨range star, forall_mem_range.mpr open_star, ?_, ?_, ?_⟩
    · rw [sUnion_range]
      exact eq_univ_of_forall covered
    · intro x
      apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
      refine (x.val.finite_toSet.image star).subset ?_
      rintro _ ⟨⟨_, i, rfl⟩, hx, rfl⟩
      exact ⟨i, mem_star.mp hx, rfl⟩
    rintro _ ⟨i, rfl⟩
    obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ (vertex i) : vertex i ∈ ⋃₀ U)
    exact ⟨u, hu, ho u hu (vertex i) hx⟩

/-- The stars of vertices have no finite subcover. -/
theorem not_compact : ¬ CompactSpace Space := by
  intro h
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover star open_star (fun x _ ↦ covered x)
  obtain ⟨i, hi⟩ := F.finite_toSet.exists_notMem
  obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hF (mem_univ (vertex i)))
  obtain rfl : j = i := Finset.mem_singleton.mp (mem_star.mp hm)
  exact hi hj

/-- Every finite face misses some vertex, and each star is dense open. -/
theorem meagre : IsMeagre (univ : Set Space) := by
  have h (i : ℕ) : Dense (star i) := (open_star i).dense ⟨vertex i, self_cone _⟩
  refine (isMeagre_iUnion (f := fun n ↦ (star n)ᶜ) fun n ↦
    (isClosed_compl_and_isNowhereDense_compl.mpr ⟨open_star n, h n⟩).2.isMeagre).mono ?_
  intro x _
  obtain ⟨i, hi⟩ := x.val.finite_toSet.exists_notMem
  exact mem_iUnion.mpr ⟨i, fun hx ↦ hi (mem_star.mp hx)⟩

end TopologyByExample.UpperFaces
