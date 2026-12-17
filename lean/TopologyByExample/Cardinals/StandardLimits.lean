/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.TinyBundle004
public import TopologyByExample.Cardinals.SparseTwin002

/-!
# Small complements and isolated points

Countable complements bound the number of points omitted by a family of
open sets. At a point with only such neighbourhoods, isolating families
must be large, but closure can always be witnessed by at most ℵ₁ points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

variable {X I : Type u} [TopologicalSpace X]

/-- An injection into the isolated points gives a disjoint family of open singletons. -/
theorem mk_le_cellularity_of_isolated {f : I → X} (hf : Function.Injective f)
    (ho : ∀ i, IsOpen ({f i} : Set X)) : #I ≤ cellularity X := by
  let g := fun i ↦ ({f i} : Set X)
  have hg : Function.Injective g := fun _ _ h ↦ hf (singleton_injective h)
  rw [← mk_range_eq g hg]
  apply mk_le_cellularity
  · rintro _ ⟨i, rfl⟩
    exact ⟨ho i, singleton_nonempty _⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    exact disjoint_singleton.mpr (fun h ↦ hij (congrArg singleton h))

omit [TopologicalSpace X] in
private theorem mk_le_of_countable_omissions (x : X) (B : Set (Set X)) {κ : Cardinal.{u}}
    (hk : ℵ₀ ≤ κ) (hb : #B ≤ κ) (hc : ∀ b ∈ B, bᶜ.Countable)
    (hs : ∀ y, y ≠ x → ∃ b ∈ B, y ∉ b) : #X ≤ κ := by
  have hcov : (univ : Set X) ⊆ {x} ∪ ⋃ b : B, b.valᶜ := by
    intro y _
    by_cases h : y = x
    · exact Or.inl h
    obtain ⟨b, hB, hy⟩ := hs y h
    exact Or.inr (mem_iUnion.mpr ⟨⟨b, hB⟩, hy⟩)
  have hU : #(⋃ b : B, b.valᶜ) ≤ κ :=
    (mk_iUnion_le _).trans ((mul_le_mul' hb (ciSup_le' fun b ↦
      (le_aleph0_iff_set_countable.mpr (hc _ b.property)).trans hk)).trans_eq (mul_eq_self hk))
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hcov).trans ((mk_union_le _ _).trans
    ((add_le_add ((le_aleph0_iff_set_countable.mpr (countable_singleton x)).trans hk) hU).trans_eq
      (add_eq_self hk)))

/-- Pseudocharacter detects the full size of a T₁ space if some point has
only cocountable neighbourhoods. -/
theorem mk_le_pseudocharacter [T1Space X] (x : X)
    (hc : ∀ U : Set X, IsOpen U → x ∈ U → Uᶜ.Countable) : #X ≤ pseudocharacter X := by
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff
    (X := X) (aleph0_le_pseudocharacter X)).mp le_rfl x
  have hx : x ∈ ⋂₀ B := he.symm ▸ mem_singleton x
  apply mk_le_of_countable_omissions x B (aleph0_le_pseudocharacter X) hb
    (fun b h ↦ hc b (ho b h) (mem_sInter.mp hx b h))
  intro y hy
  by_contra! hn
  exact hy (show y ∈ ({x} : Set X) from he ▸ mem_sInter.mpr hn)

/-- If every nonempty open set has countable complement, even local
π-bases must jointly omit every point but possibly their centre. -/
theorem mk_le_piCharacter [T1Space X] (x : X)
    (hc : ∀ U : Set X, IsOpen U → U.Nonempty → Uᶜ.Countable) : #X ≤ piCharacter X := by
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff
    (X := X) (aleph0_le_piCharacter X)).mp le_rfl x
  apply mk_le_of_countable_omissions x B (aleph0_le_piCharacter X) hb
    (fun b h ↦ hc b (ho b h).1 (ho b h).2)
  intro y hy
  obtain ⟨b, hB, hsub⟩ := hr _ (isClosed_singleton (X := X) (x := y)).isOpen_compl hy.symm
  exact ⟨b, hB, fun h ↦ hsub h rfl⟩

/-- A small set of isolated points accumulating at each non-isolated
point supplies local π-bases of the same size. -/
theorem piCharacter_le_of_closure {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ)
    (h : ∀ x : X, ¬ IsOpen ({x} : Set X) → ∃ D : Set X, #D ≤ κ ∧
      (∀ d ∈ D, IsOpen ({d} : Set X)) ∧ x ∈ closure D) : piCharacter X ≤ κ := by
  rw [piCharacter_le_iff hk]
  intro x
  have he : ∃ D : Set X, #D ≤ κ ∧ (∀ d ∈ D, IsOpen ({d} : Set X)) ∧ x ∈ closure D := by
    by_cases ho : IsOpen ({x} : Set X)
    · exact ⟨{x}, (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk,
        by simpa using ho, subset_closure (mem_singleton _)⟩
    exact h x ho
  obtain ⟨D, hd, ho, hx⟩ := he
  refine ⟨(fun x ↦ ({x} : Set X)) '' D, ⟨?_, ?_⟩, mk_image_le.trans hd⟩
  · rintro _ ⟨d, hD, rfl⟩
    exact ⟨ho d hD, singleton_nonempty _⟩
  intro U hU hxU
  obtain ⟨d, hdU, hdD⟩ := mem_closure_iff.mp hx _ hU hxU
  exact ⟨{d}, mem_image_of_mem _ hdD, singleton_subset_iff.mpr hdU⟩

omit [TopologicalSpace X] in
/-- A set of size ℵ₁ meets every cocountable set. -/
theorem inter_nonempty {D U : Set X} (hd : #D = ℵ₁) (hc : Uᶜ.Countable) :
    (U ∩ D).Nonempty := by
  by_contra h
  have hs : D ⊆ Uᶜ := fun x hx hu ↦ h ⟨x, hu, hx⟩
  exact (aleph_one_le_iff.mp hd.ge).not_ge (le_aleph0_iff_set_countable.mpr (hc.mono hs))

/-- Cocountable neighbourhoods at all non-isolated points bound tightness. -/
theorem tightness_le_aleph_one
    (hc : ∀ x : X, ¬ IsOpen ({x} : Set X) → ∀ U : Set X, IsOpen U → x ∈ U → Uᶜ.Countable) :
    tightness X ≤ ℵ₁ := by
  rw [tightness_le_iff aleph0_lt_aleph_one.le]
  intro A x hx
  by_cases hm : x ∈ A
  · exact ⟨{x}, singleton_subset_iff.mpr hm,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans aleph0_lt_aleph_one.le,
      subset_closure (mem_singleton _)⟩
  have hn : ¬ IsOpen ({x} : Set X) := by
    intro ho
    obtain ⟨y, hy, hyA⟩ := mem_closure_iff.mp hx _ ho (mem_singleton x)
    exact hm ((mem_singleton_iff.mp hy) ▸ hyA)
  rcases le_total #A ℵ₁ with ha | ha
  · exact ⟨A, Subset.rfl, ha, hx⟩
  obtain ⟨D, hs, hd⟩ := le_mk_iff_exists_subset.mp ha
  exact ⟨D, hs, hd.le, mem_closure_iff.mpr fun U ho hu ↦
    inter_nonempty hd (hc x hn U ho hu)⟩

/-- When every nonempty open is cocountable, every subspace has density at most ℵ₁. -/
theorem hereditaryDensity_le_aleph_one
    (hc : ∀ U : Set X, IsOpen U → U.Nonempty → Uᶜ.Countable) : hereditaryDensity X ≤ ℵ₁ := by
  rw [hereditaryDensity_le_iff aleph0_lt_aleph_one.le]
  intro S
  rw [density_le_iff aleph0_lt_aleph_one.le]
  rcases le_total #S ℵ₁ with hs | hs
  · exact ⟨univ, dense_univ, mk_univ.trans_le hs⟩
  obtain ⟨D, hd⟩ := le_mk_iff_exists_set.mp hs
  refine ⟨D, dense_iff_inter_open.mpr ?_, hd.le⟩
  intro U ho hu
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨x, hx⟩ := hu
  exact inter_nonempty hd ((hc _ hv ⟨x.val, hx⟩).preimage Subtype.val_injective)

end TopologyByExample.Cardinals.Standard
