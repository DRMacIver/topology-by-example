/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Fibres
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Lifting at a singleton fibre

A closed continuous map lifts four α-properties at a point whose fibre
is a singleton, without restrictions on other fibre sizes. The union of
countably many converging rows need not meet every fibre finitely, but a
finite trimming of each row always suffices to arrange this.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    {k : Kind} {x : X}

/-- To solve every matrix at a point it suffices to solve each one
in some subspace through that point containing almost all of every row. -/
theorem Selects.of_almost_support (h : ∀ s, Rows x s →
    ∃ (D : Set X) (hx : x ∈ D), Selects k (⟨x, hx⟩ : D) ∧ ∀ n, (s n \ D).Finite) :
    Selects k x := by
  intro s hs hd
  obtain ⟨D, hx, hp, hD⟩ := h s hs
  let t (n) := s n ∩ D
  have hm (i) : t i ⊆ s i := inter_subset_left
  have ht : Rows x t := by
    intro n
    refine ⟨(hs n).1.mono (hm n), ?_, fun U hu ↦
      ((hs n).2.2 U hu).subset (sdiff_subset_sdiff_left (hm n))⟩
    simpa only [_root_.sdiff_sdiff_right_self] using (hs n).2.1.sdiff (hD n)
  have hsub : D ⊆ range (Subtype.val : D → X) := fun z hz ↦ ⟨⟨z, hz⟩, rfl⟩
  obtain ⟨A, ha, hc, hi, hl, hcap⟩ :=
    hp.on_subset IsEmbedding.subtypeVal rfl hsub t ht (fun _ ↦ inter_subset_right)
      (fun he _ _ hne ↦ (hd he hne).mono (hm _) (hm _))
  have hf (i) (h' : (t i \ A).Finite) : (s i \ A).Finite := by
    refine ((hD i).union h').subset fun z hz ↦ ?_
    by_cases h'' : z ∈ D
    · exact .inr ⟨⟨hz.1, h''⟩, hz.2⟩
    exact .inl ⟨hz.1, h''⟩
  have hle (i) : t i ∩ A ⊆ s i ∩ A := inter_subset_inter (hm i) Subset.rfl
  refine ⟨A, ha.trans (iUnion_mono hm), hc, hi, hl, ?_⟩
  cases k <;> simp only [Captures] at hcap ⊢
  · exact fun i ↦ hf i (hcap i)
  · exact hcap.mono fun i h' ↦ hf i h'
  · exact fun i ↦ (hcap i).mono (hle i)
  · exact hcap.mono fun i h' ↦ Set.Infinite.mono (hle i) h'
  exact hcap.mono fun i h' ↦ Set.Nonempty.mono (hle i) h'

namespace Fibres

/-- Each fibre is finite on a set converging to a point with a singleton
fibre. -/
private theorem finite_on_row [T1Space X] (hf : Continuous f) (hc : IsClosedMap f)
    (hx : ∀ z, f z = f x → z = x) {S : Set X} (hs : Converges x S) (y : Y) :
    (S ∩ f ⁻¹' {y}).Finite := by
  by_cases he : y = f x
  · subst y
    exact (finite_singleton x).subset fun z hz ↦ hx z hz.2
  by_cases hy : y ∈ range f
  · obtain ⟨z, rfl⟩ := hy
    have h : IsClosed ({f z} : Set Y) := by
      rw [← image_singleton]
      exact hc _ isClosed_singleton
    have hh : x ∈ (f ⁻¹' {f z})ᶜ := fun he' ↦ he (Eq.symm he')
    exact (hs _ ((h.preimage hf).isOpen_compl.mem_nhds hh)).subset fun _ h' ↦
      ⟨h'.1, not_not.mpr h'.2⟩
  exact finite_empty.subset fun z hz ↦ (hy ⟨z, hz.2⟩).elim

omit [TopologicalSpace Y] in
/-- If every fibre of a function is finite on each row, choose one
support almost containing each row on which all fibres are still finite. -/
theorem trim {s : ℕ → Set X} (hs : Rows x s) (h : ∀ n y, (s n ∩ f ⁻¹' {y}).Finite) :
    ∃ D : Set X, x ∈ D ∧ (∀ y, (D ∩ f ⁻¹' {y}).Finite) ∧ ∀ i, (s i \ D).Finite := by
  obtain ⟨g, hg⟩ := countable_iff_exists_injOn.mp
    ((countable_iUnion (fun n ↦ (hs n).1)).image f)
  let t (i) := {z ∈ s i | i ≤ g (f z)}
  refine ⟨insert x (⋃ i, t i), mem_insert _ _, fun y ↦ ?_, fun i ↦ ?_⟩
  · have hfin := (finite_Iic (g y)).biUnion (fun i _ ↦ h i y)
    refine (hfin.insert x).subset ?_
    rintro z ⟨(rfl | hz), hy⟩
    · exact mem_insert _ _
    obtain ⟨i, hi, hi'⟩ := mem_iUnion.mp hz
    exact .inr (mem_iUnion₂.mpr ⟨i, (show f z = y from hy) ▸ hi', hi, hy⟩)
  have ha : (f '' s i ∩ g ⁻¹' Iio i).Finite :=
    Set.Finite.of_injOn (f := g) (fun _ hz ↦ hz.2)
      (hg.mono (inter_subset_left.trans (image_mono (subset_iUnion s i)))) (finite_Iio i)
  refine (ha.biUnion fun y _ ↦ h i y).subset fun z hz ↦ ?_
  have hlow : g (f z) < i :=
    lt_of_not_ge fun h' ↦ hz.2 (.inr (mem_iUnion.mpr ⟨i, hz.1, h'⟩))
  exact mem_iUnion₂.mpr ⟨f z, ⟨mem_image_of_mem f hz.1, hlow⟩, hz.1, rfl⟩

end Fibres

/-- A closed continuous map lifts four local α-properties at a singleton
fibre, even when other fibres are infinite. -/
theorem Selects.lift_singleton [T1Space X] (h : Selects k (f x)) (hk : k ≠ .half)
    (hf : Continuous f) (hc : IsClosedMap f) (hx : ∀ z, f z = f x → z = x) :
    Selects k x := by
  apply Selects.of_almost_support
  intro s hs
  obtain ⟨D, hd, hfin, ha⟩ := Fibres.trim hs
    (fun n ↦ Fibres.finite_on_row hf hc hx (hs n).2.2)
  let g : D → Y := f ∘ Subtype.val
  refine ⟨D, hd, h.restrict_finite hk (f := g) ?_ ?_, ha⟩
  · intro y
    refine ((hfin y).preimage (f := (Subtype.val : D → X)) Subtype.val_injective.injOn).subset
      fun z hz ↦ ⟨z.property, hz⟩
  intro T
  rw [← converges_image_iff IsEmbedding.subtypeVal (x := x)
    (y := (⟨x, hd⟩ : D)) rfl T, show g '' T = f '' (Subtype.val '' T) by
      rw [image_image]; rfl]
  exact ⟨Fibres.reflects hc isClosed_univ (fun z _ ↦ hx z) (subset_univ _)
    (fun y ↦ (hfin y).subset (inter_subset_inter
      (image_subset_iff.mpr fun z _ ↦ z.property) Subset.rfl)), fun h' ↦ h'.map hf⟩

end TopologyByExample.Alpha
