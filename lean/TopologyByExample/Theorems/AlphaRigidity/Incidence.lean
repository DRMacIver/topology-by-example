/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Copies
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# The exact matrix problem for arbitrary finite multiplicities

A finite-to-one map preserving and reflecting convergence sends disjoint
matrices to matrices in which each point occurs at most as often as its
fibre size. Conversely every such matrix lifts, by using distinct points
in the fibre for distinct occurrences. This computes α₁.₅ for arbitrary
finite numbers of copies of the isolated points of any Ψ-space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Fibres

variable {X Y : Type*} {f : X → Y}

/-- Each point in the image of a disjoint matrix occurs no more times
than its fibre size. -/
theorem occurrences (f : X → Y) {s : ℕ → Set X} (hd : Pairwise (Disjoint on s)) (z : Y) :
    Nonempty ({i | z ∈ f '' s i} ↪ (f ⁻¹' {z})) := by
  choose p hp he using fun i : {i | z ∈ f '' s i} ↦ i.property
  refine ⟨⟨fun i ↦ ⟨p i, he i⟩, ?_⟩⟩
  intro i j h
  have he' : p i = p j := congrArg Subtype.val h
  exact Subtype.ext (by_contra fun hn ↦ disjoint_left.mp (hd hn) (hp i) (he'.symm ▸ hp j))

/-- Distinct representatives in each fibre give a disjoint lift of
the whole matrix. -/
theorem disjoint_lift {t : ℕ → Set Y}
    (ht : ∀ z, Nonempty ({i | z ∈ t i} ↪ (f ⁻¹' {z}))) :
    ∃ s : ℕ → Set X, Pairwise (Disjoint on s) ∧ ∀ i, f '' s i = t i := by
  let p (z : Y) := (ht z).some
  let s (i : ℕ) := {x | ∃ z, ∃ h : z ∈ t i, (p z ⟨i, h⟩).val = x}
  refine ⟨s, fun i j hn ↦ disjoint_left.mpr ?_, fun i ↦ ?_⟩
  · rintro _ ⟨z, hz, rfl⟩ ⟨w, hw, he⟩
    have he' : w = z := (show f (p w ⟨j, hw⟩).val = w from (p w ⟨j, hw⟩).property).symm.trans
      ((congrArg f he).trans (p z ⟨i, hz⟩).property)
    subst w
    exact hn (congrArg Subtype.val ((p z).injective (Subtype.ext he.symm)))
  refine Subset.antisymm ?_ fun z hz ↦
    ⟨_, ⟨z, hz, rfl⟩, (p z ⟨i, hz⟩).property⟩
  rintro _ ⟨_, ⟨z, hz, rfl⟩, rfl⟩
  exact (show f (p z ⟨i, hz⟩).val = z from (p z ⟨i, hz⟩).property).symm ▸ hz

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- The local α₁.₅ problem for a finite-to-one map preserving and
reflecting convergence is precisely the problem of capturing rows whose
pointwise multiplicities fit inside the fibres. -/
theorem half_iff_injections {x : X} {y : Y} (hf : ∀ z, (f ⁻¹' {z}).Finite)
    (hconv : ∀ S : Set X, Converges y (f '' S) ↔ Converges x S) :
    Selects .half x ↔ ∀ t, Rows y t →
      (∀ z, Nonempty ({i | z ∈ t i} ↪ (f ⁻¹' {z}))) →
      ∃ B ⊆ ⋃ n, t n, B.Countable ∧ B.Infinite ∧ Converges y B ∧ Captures t B .half := by
  have hi {S : Set X} (hs : S.Infinite) : (f '' S).Infinite :=
    fun ht ↦ hs ((finite_preimage hf ht).subset (subset_preimage_image f _))
  constructor
  · intro h t ht hm
    obtain ⟨s, hd, he⟩ := disjoint_lift hm
    have hs : Rows x s := by
      intro i
      have hc : (s i).Countable := by
        have hsub : s i ⊆ ⋃ z ∈ t i, f ⁻¹' {z} :=
          fun w hw ↦ mem_iUnion₂.mpr ⟨f w, he i ▸ mem_image_of_mem f hw, rfl⟩
        exact ((ht i).1.biUnion (fun z _ ↦ (hf z).countable)).mono hsub
      exact ⟨hc, .of_image f (by rw [he]; exact (ht i).2.1),
        (hconv _).mp (by rw [he]; exact (ht i).2.2)⟩
    obtain ⟨A, ha, hc, hinf, hl, hcap⟩ := h s hs (fun _ ↦ hd)
    refine ⟨f '' A, ?_, hc.image f, hi hinf, (hconv _).mpr hl, ?_⟩
    · simpa only [image_iUnion, he] using image_mono (f := f) ha
    change {i | (s i \ A).Finite}.Infinite at hcap
    refine hcap.mono fun i hi' ↦ ((show (s i \ A).Finite from hi').image f).subset ?_
    rintro z ⟨hz, hn⟩
    rw [← he] at hz
    obtain ⟨w, hw, rfl⟩ := hz
    exact ⟨w, ⟨hw, fun h' ↦ hn (mem_image_of_mem f h')⟩, rfl⟩
  intro h s hs hd
  let t (i : ℕ) := f '' s i
  have ht : Rows y t := fun i ↦
    ⟨(hs i).1.image f, hi (hs i).2.1, (hconv _).mpr (hs i).2.2⟩
  obtain ⟨B, hb, _, hinf, hl, hcap⟩ := h t ht (occurrences f (hd rfl))
  let A := (⋃ n, s n) ∩ f ⁻¹' B
  have he : f '' A = B := by
    refine Subset.antisymm (image_subset_iff.mpr inter_subset_right) ?_
    intro z hz
    obtain ⟨n, w, hw, rfl⟩ := mem_iUnion.mp (hb hz)
    exact ⟨w, ⟨mem_iUnion.mpr ⟨n, hw⟩, hz⟩, rfl⟩
  refine ⟨A, inter_subset_left, (countable_iUnion fun n ↦ (hs n).1).mono inter_subset_left,
    .of_image f (by rwa [he]), (hconv _).mp (by rwa [he]), ?_⟩
  change {i | (t i \ B).Finite}.Infinite at hcap
  refine hcap.mono fun i hi' ↦ (finite_preimage hf (show (t i \ B).Finite from hi')).subset ?_
  exact fun z hz ↦ ⟨mem_image_of_mem f hz.1, fun h' ↦ hz.2 ⟨mem_iUnion.mpr ⟨i, hz.1⟩, h'⟩⟩

end TopologyByExample.Alpha.Fibres

namespace TopologyByExample.Alpha.Copies

open PsiPartitions Orthogonal

variable {I : Type} (q : Copies) (A : Data I)

/-- Orthogonality is preserved and reflected by projection. -/
theorem avoids_iff (S : Set ℕ) :
    Avoids (range A.trace) (q.base '' S) ↔ Avoids (range (q.expand A).trace) S := by
  constructor
  · rintro h _ ⟨i, rfl⟩
    exact (Fibres.finite_preimage q.finite (h _ (mem_range_self i))).subset
      fun _ hz ↦ ⟨mem_image_of_mem _ hz.1, hz.2⟩
  rintro h _ ⟨i, rfl⟩
  refine ((h _ (mem_range_self i)).image q.base).subset ?_
  rintro _ ⟨⟨n, hn, rfl⟩, hn'⟩
  exact ⟨n, ⟨hn, hn'⟩, rfl⟩

/-- The exact test for α₁.₅ of a compactified Ψ-space after making
arbitrary positive finite numbers of copies of its isolated points. -/
theorem half_iff :
    Space .half (OnePoint (q.expand A).Space) ↔
      ∀ t, @Rows ℕ (topology (range A.trace)) 0 t →
        (∀ z, Nonempty ({i | z ∈ t i} ↪ (q.base ⁻¹' {z}))) →
        ∃ B ⊆ ⋃ n, t n, B.Countable ∧ B.Infinite ∧
          @Converges ℕ (topology (range A.trace)) 0 B ∧ Captures t B .half := by
  refine (Psi.space_iff_selects (q.expand A).almostDisjoint
    (converges_iff (range (q.expand A).trace))).trans ?_
  refine @Fibres.half_iff_injections ℕ ℕ q.base (topology (range (q.expand A).trace))
    (topology (range A.trace)) 0 0 q.finite ?_
  exact fun S ↦ ((converges_iff _ _).trans (q.avoids_iff A S)).trans
    (converges_iff _ _).symm

end TopologyByExample.Alpha.Copies
