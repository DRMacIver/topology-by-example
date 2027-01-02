/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Pieces
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Projecting convergent matrices through finite fibres

For four of the α-properties the injection in the restriction test
can be relaxed to finite fibres. The projected rows remain infinite and
a selection lifts by taking all available points over it. The exception
is α₁.₅ because the projected rows need not be disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} {k : Kind}

namespace Fibres

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- Taking a finite inverse image set by set. -/
theorem finite_preimage (hf : ∀ y, (f ⁻¹' {y}).Finite) {S : Set Y} (hs : S.Finite) :
    (f ⁻¹' S).Finite :=
  (hs.biUnion (fun y _ ↦ hf y)).subset fun _ h ↦ mem_iUnion₂.mpr ⟨_, h, rfl⟩

omit [TopologicalSpace Y] in
/-- Separate a point from the rest of a finite fibre by a closed
neighbourhood. -/
theorem isolate [T2Space X] (x : X) (h : (f ⁻¹' {f x}).Finite) :
    ∃ D ∈ 𝓝 x, IsClosed D ∧ ∀ z ∈ D, f z = f x → z = x := by
  have hf : (f ⁻¹' {f x} \ {x}).Finite := h.sdiff
  obtain ⟨U, V, ho, hv, hu, hx, hd⟩ :=
    hf.isCompact.separation_of_notMem (notMem_sdiff_of_mem (mem_singleton x))
  refine ⟨Uᶜ, mem_of_superset (hv.mem_nhds hx)
    (fun _ h' ↦ fun h'' ↦ disjoint_left.mp hd h'' h'), ho.isClosed_compl, ?_⟩
  exact fun z hz he ↦ by_contra fun hn ↦ hz (hu ⟨he, hn⟩)

/-- A closed map reflects convergence at an isolated point of the fibre
on sets confined to its closed neighbourhood, provided the set uses
only finitely many points from each fibre. -/
theorem reflects (hc : IsClosedMap f) {x : X} {D S : Set X} (hd : IsClosed D)
    (hx : ∀ z ∈ D, f z = f x → z = x) (hs : S ⊆ D)
    (hf : ∀ y, (S ∩ f ⁻¹' {y}).Finite) (h : Converges (f x) (f '' S)) : Converges x S := by
  intro U hu
  obtain ⟨V, hv, ho, hxv⟩ := mem_nhds_iff.mp hu
  let T := f '' (D ∩ Vᶜ)
  have ht : f x ∉ T := by
    rintro ⟨z, ⟨hz, hn⟩, he⟩
    exact hn ((hx z hz he).symm ▸ hxv)
  have hfin := h Tᶜ ((hc _ (hd.inter ho.isClosed_compl)).isOpen_compl.mem_nhds ht)
  refine (hfin.biUnion (fun y _ ↦ hf y)).subset fun z hz ↦ ?_
  have hm : f z ∈ T := ⟨z, ⟨hs hz.1, fun h' ↦ hz.2 (hv h')⟩, rfl⟩
  exact mem_iUnion₂.mpr ⟨f z, ⟨mem_image_of_mem f hz.1, not_not.mpr hm⟩, hz.1, rfl⟩

end Fibres

/-- Restrict any selection problem other than α₁.₅ through a finite-to-one
map preserving and reflecting convergence. -/
theorem Selects.restrict_finite {x : X} {y : Y} (h : Selects k y) (hk : k ≠ .half)
    (hf : ∀ z, (f ⁻¹' {z}).Finite)
    (hconv : ∀ T : Set X, Converges y (f '' T) ↔ Converges x T) : Selects k x := by
  intro s hs _
  let t (n : ℕ) := f '' s n
  have hi (n) : (t n).Infinite :=
    fun ht ↦ (hs n).2.1 ((Fibres.finite_preimage hf ht).subset (subset_preimage_image f _))
  obtain ⟨B, hb, _, hB, ht, hc⟩ := h t
    (fun n ↦ ⟨(hs n).1.image f, hi n, (hconv _).mpr (hs n).2.2⟩)
    (fun he ↦ (hk he).elim)
  let A := (⋃ n, s n) ∩ f ⁻¹' B
  have he : f '' A = B := by
    refine Subset.antisymm (image_subset_iff.mpr inter_subset_right) ?_
    intro z hz
    obtain ⟨n, x, hx, rfl⟩ := mem_iUnion.mp (hb hz)
    exact ⟨x, ⟨mem_iUnion.mpr ⟨n, hx⟩, hz⟩, rfl⟩
  have hl (n) : t n ∩ B ⊆ f '' (s n ∩ A) := by
    rintro _ ⟨⟨z, hz, rfl⟩, hz'⟩
    exact ⟨z, ⟨hz, mem_iUnion.mpr ⟨n, hz⟩, hz'⟩, rfl⟩
  refine ⟨A, inter_subset_left, (countable_iUnion fun n ↦ (hs n).1).mono inter_subset_left,
    .of_image f (by rwa [he]), (hconv _).mp (by rwa [he]), ?_⟩
  cases k <;> simp only [Captures] at hc ⊢
  · intro n
    exact (Fibres.finite_preimage hf (hc n)).subset fun z hz ↦ ⟨mem_image_of_mem _ hz.1,
      fun h' ↦ hz.2 ⟨mem_iUnion.mpr ⟨n, hz.1⟩, h'⟩⟩
  · exact (hk rfl).elim
  · exact fun n ↦ .of_image _ ((hc n).mono (hl n))
  · exact hc.mono fun n hn ↦ Set.Infinite.of_image f (Set.Infinite.mono (hl n) hn)
  exact hc.mono fun n hn ↦ image_nonempty.mp (Set.Nonempty.mono (hl n) hn)

end TopologyByExample.Alpha
