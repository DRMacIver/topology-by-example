/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremalFan
public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Axioms.SetTheoryFoundation
public import Mathlib.Basic.Denumerable

/-!
# Open ultrafilter neighbourhoods in extremally disconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterFan

noncomputable section

open SetTheory SingleUltrafilter

variable {X : Type*} [TopologicalSpace X] [T2Space X] [ExtremallyDisconnected X]
  {x : X} {f : ℕ → X} {U : Ultrafilter ℕ}

/-- Find a countable discrete set accumulating at the given point. -/
theorem isolated_witness (ht : FanTightness .fin X) (hx : ¬IsOpen ({x} : Set X)) :
    ∃ f : ℕ → X, Function.Injective f ∧ (∀ n, IsOpen ({f n} : Set X)) ∧
      x ∈ closure (range f) := by
  let I := {y : X | IsOpen ({y} : Set X)}
  have hc : IsClosed (Iᶜ \ {x}) := ExtremalFan.closed ht fun _ h ↦ h.1
  have hi : x ∈ closure I := by
    by_contra h
    have e : (closure I)ᶜ ∩ (Iᶜ \ {x})ᶜ = {x} := by
      ext y
      constructor
      · intro hy
        exact by_contra fun hn ↦ hy.2 ⟨fun he ↦ hy.1 (subset_closure he), hn⟩
      · rintro rfl
        exact ⟨h, fun he ↦ he.2 rfl⟩
    apply hx
    rw [← e]
    exact isClosed_closure.isOpen_compl.inter hc.isOpen_compl
  have := ht.countablyTight
  obtain ⟨B, hb, hcount, hcl⟩ := CountablyTightSpace.out I x hi
  have hinf : B.Infinite := fun he ↦ hx (hb (he.isClosed.closure_eq ▸ hcl))
  have := hcount.to_subtype
  have := hinf.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ B) := inferInstance
  refine ⟨fun i ↦ (e i).val, Subtype.val_injective.comp e.injective,
    fun i ↦ hb (e i).property, closure_mono ?_ hcl⟩
  exact fun y hy ↦ ⟨e.symm ⟨y, hy⟩, by simp⟩

omit [ExtremallyDisconnected X] in
/-- Lift adherence to convergence along a free ultrafilter. -/
theorem limit (hx : ¬IsOpen ({x} : Set X)) (hi : ∀ n, IsOpen ({f n} : Set X))
    (hc : x ∈ closure (range f)) :
    ∃ U : Ultrafilter ℕ, IsFreeUltrafilter U ∧ Tendsto f (U : Filter ℕ) (𝓝 x) := by
  have : NeBot (comap f (𝓝 x)) := by
    apply comap_neBot_iff.mpr
    intro V hv
    obtain ⟨y, hy, n, rfl⟩ := mem_closure_iff_nhds.mp hc V hv
    exact ⟨n, hy⟩
  obtain ⟨U, hu⟩ := Ultrafilter.exists_le (comap f (𝓝 x))
  have ht : Tendsto f (U : Filter ℕ) (𝓝 x) := map_le_iff_le_comap.mpr hu
  refine ⟨U, ?_, ht⟩
  intro A ha
  have h : x ∉ f '' Aᶜ := by
    rintro ⟨i, -, he⟩
    exact hx (he ▸ hi i)
  have ho := ((show Aᶜ.Finite from ha).image f).isClosed.isOpen_compl
  refine mem_of_superset (ht (ho.mem_nhds h)) ?_
  exact fun i hfi ↦ by_contra fun he ↦ hfi ⟨i, he, rfl⟩

/-- In a space with closed discrete derivative, the limit and the chosen
isolated points give an open single-ultrafilter subspace. -/
theorem chart (ht : FanTightness .fin X) (hx : ¬IsOpen ({x} : Set X))
    (hf : Function.Injective f) (hi : ∀ n, IsOpen ({f n} : Set X))
    (hu : Tendsto f (U : Filter ℕ) (𝓝 x)) :
    ∃ g : SingleUltrafilter U → X, IsOpenEmbedding g ∧ g (point U) = x := by
  let g : SingleUltrafilter U → X := fun p ↦ Option.elim (equivOption U p) x f
  have gp : g (point U) = x := rfl
  have gn (i : ℕ) : g (nat U i) = f i := rfl
  have hn (i : ℕ) : f i ≠ x := fun h ↦ hx (h ▸ hi i)
  refine ⟨g, IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ ?_ ?_, gp⟩
  · exact continuous_def.mpr fun W ho ↦ isOpen_iff.mpr fun hp ↦ hu (ho.mem_nhds hp)
  · intro a b he
    rcases eq_point_or_exists_nat a with rfl | ⟨i, rfl⟩ <;>
      rcases eq_point_or_exists_nat b with rfl | ⟨j, rfl⟩
    · rfl
    · exact (hn j he.symm).elim
    · exact (hn i he).elim
    · exact congrArg (nat U) (hf he)
  intro W hw
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro _ ⟨a, ha, rfl⟩
  rcases eq_point_or_exists_nat a with rfl | ⟨i, rfl⟩
  · let B := f '' (nat U ⁻¹' W)
    have hb : IsOpen B := by
      apply isOpen_iff_mem_nhds.mpr
      rintro _ ⟨i, hiw, rfl⟩
      exact mem_of_superset ((hi i).mem_nhds rfl) (singleton_subset_iff.mpr ⟨i, hiw, rfl⟩)
    have hcl : x ∈ closure B := by
      apply mem_closure_iff_nhds.mpr
      intro V hv
      obtain ⟨i, hiv, hiw⟩ := Filter.nonempty_of_mem
        (inter_mem (show f ⁻¹' V ∈ U from hu hv) (isOpen_iff.mp hw ha))
      exact ⟨f i, hiv, i, hiw, rfl⟩
    let D := {y : X | ¬IsOpen ({y} : Set X)} \ {x}
    have hd : IsClosed D := ExtremalFan.closed ht fun _ h ↦ h.1
    refine mem_of_superset (((ExtremallyDisconnected.open_closure B hb).sdiff hd).mem_nhds
      ⟨hcl, fun h ↦ h.2 rfl⟩) ?_
    rintro y ⟨hy, hy'⟩
    by_cases he : y = x
    · exact ⟨_, ha, gp.trans he.symm⟩
    have hyo : IsOpen ({y} : Set X) := by_contra fun h ↦ hy' ⟨h, he⟩
    obtain ⟨z, hz, i, hiw, hiz⟩ := mem_closure_iff.mp hy _ hyo rfl
    exact ⟨nat U i, hiw, (gn i).trans (hiz.trans hz)⟩
  · exact mem_of_superset ((hi i).mem_nhds rfl)
      (singleton_subset_iff.mpr ⟨_, ha, gn i⟩)

theorem exists_chart (ht : FanTightness .fin X) (hx : ¬IsOpen ({x} : Set X)) :
    ∃ U : Ultrafilter ℕ, IsFreeUltrafilter U ∧
      ∃ g : SingleUltrafilter U → X, IsOpenEmbedding g ∧ g (point U) = x := by
  obtain ⟨f, hf, hi, hc⟩ := isolated_witness ht hx
  obtain ⟨U, hu, ht'⟩ := limit hx hi hc
  exact ⟨U, hu, chart ht hx hf hi ht'⟩

end

end TopologyByExample.UltrafilterFan
