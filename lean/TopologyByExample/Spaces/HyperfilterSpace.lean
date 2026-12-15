/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Analysis.Real.Cardinality

/-!
# A biconnected space that is not sober, of weight greater than `𝔠`

On a set `X` of cardinality `2 ^ 2 ^ 𝔠` take a free ultrafilter `F` and declare the open sets to
be the members of `F` and the empty set. The space is T₁ (cofinite sets lie in `F`) and any two
nonempty open sets meet, so the whole space is irreducible with no generic point: it is not
sober. It is connected. If it is split into two disjoint parts, one of them, say `s`, is not in
`F`; then each point `x` of `s` is isolated in `s`, since the open set `sᶜ ∪ {x}` meets `s` in
`{x}`, so a connected `s` has at most one point. A T₀ space with a base `B` has at most `2 ^ #B`
points, so every base has more than `𝔠` members.

The space is `TopologyByExample.HyperfilterSpace.Space`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.HyperfilterSpace

/-- The set of families of sets of reals, to carry the ultrafilter topology of its
hyperfilter. -/
def Space : Type := Set (Set ℝ)

/-- The space is infinite. -/
instance : Infinite Space := by
  change Infinite (Set (Set ℝ))
  infer_instance

/-- The ultrafilter topology of the hyperfilter: the open sets are the members of the hyperfilter
and the empty set. -/
noncomputable instance : TopologicalSpace Space where
  IsOpen s := s ∈ hyperfilter Space ∨ s = ∅
  isOpen_univ := Or.inl univ_mem
  isOpen_inter s t hs ht := by
    rcases hs with hs | rfl
    · rcases ht with ht | rfl
      · exact Or.inl (inter_mem hs ht)
      · exact Or.inr (inter_empty s)
    · exact Or.inr (empty_inter t)
  isOpen_sUnion S hS := by
    by_cases h : ∃ s ∈ S, s ∈ hyperfilter Space
    · obtain ⟨s, hsS, hsF⟩ := h
      exact Or.inl (mem_of_superset hsF (subset_sUnion_of_mem hsS))
    · push Not at h
      refine Or.inr (sUnion_eq_empty.2 fun s hs ↦ ?_)
      exact (hS s hs).resolve_left (h s hs)

/-- The open sets are the members of the hyperfilter and the empty set. -/
theorem isOpen_iff {s : Set Space} : IsOpen s ↔ s ∈ hyperfilter Space ∨ s = ∅ := Iff.rfl

/-- The space has cardinality `2 ^ 2 ^ 𝔠`. -/
theorem mk_space : #Space = (2 : Cardinal) ^ (2 : Cardinal) ^ 𝔠 := by
  change #(Set (Set ℝ)) = _
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]

/-- The hyperfilter topology is T₁. -/
instance : T1Space Space := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  exact Or.inl (compl_mem_hyperfilter_of_finite (finite_singleton x))

/-- Any two nonempty open sets meet. -/
theorem nonempty_inter {s t : Set Space} (hs : IsOpen s) (ht : IsOpen t)
    (hsn : s.Nonempty) (htn : t.Nonempty) : (s ∩ t).Nonempty := by
  rcases hs with hs | rfl
  · rcases ht with ht | rfl
    · exact Ultrafilter.nonempty_of_mem (inter_mem hs ht)
    · exact absurd htn not_nonempty_empty
  · exact absurd hsn not_nonempty_empty

/-- The whole space is irreducible. -/
theorem isIrreducible_univ : IsIrreducible (univ : Set Space) :=
  ⟨univ_nonempty, fun u v hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ by
    simpa using nonempty_inter hu hv ⟨x, hx⟩ ⟨y, hy⟩⟩

/-- The hyperfilter topology is not sober: the whole space has no generic point. -/
theorem not_soberSpace : ¬SoberSpace Space := by
  intro h
  obtain ⟨x, hx⟩ := QuasiSober.sober isIrreducible_univ isClosed_univ
  have hcl : closure {x} = (univ : Set Space) := hx
  rw [closure_singleton] at hcl
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy ((hcl ▸ mem_univ y : y ∈ ({x} : Set Space)))

/-- A preconnected set outside the ultrafilter has at most one point. -/
theorem subsingleton_of_notMem {s : Set Space} (hs : s ∉ hyperfilter Space)
    (hpc : IsPreconnected s) : s.Subsingleton := by
  intro x hx y hy
  by_contra hxy
  have hc : sᶜ ∈ hyperfilter Space := (Ultrafilter.mem_or_compl_mem _ s).resolve_left hs
  have hU : IsOpen (sᶜ ∪ {x}) := Or.inl (mem_of_superset hc subset_union_left)
  have hV : IsOpen ({x}ᶜ) := Or.inl (compl_mem_hyperfilter_of_finite (finite_singleton x))
  obtain ⟨z, hzs, hzU, hzV⟩ := hpc _ _ hU hV (fun w _ ↦ by
      by_cases hw : w = x
      · exact Or.inl (Or.inr hw)
      · exact Or.inr hw) ⟨x, hx, Or.inr rfl⟩ ⟨y, hy, fun h ↦ hxy h.symm⟩
  rcases hzU with hz | hz
  · exact hz hzs
  · exact hzV hz

/-- The hyperfilter topology is connected. -/
instance : PreconnectedSpace Space := ⟨isIrreducible_univ.isPreirreducible.isPreconnected⟩

/-- The hyperfilter topology is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace Space := by
  refine ⟨fun s t hs ht hst hu ↦ ?_⟩
  · have hts : t = sᶜ := by
      ext z
      constructor
      · exact fun hz hzs ↦ hst.ne_of_mem hzs hz rfl
      · intro hz
        rcases (hu ▸ mem_univ z : z ∈ s ∪ t) with h | h
        · exact absurd h hz
        · exact h
    rcases Ultrafilter.mem_or_compl_mem (hyperfilter Space) s with h | h
    · right
      refine subsingleton_of_notMem ?_ ht
      rw [hts]
      exact fun h' ↦ Ultrafilter.compl_notMem_iff.2 h h'
    · left
      exact subsingleton_of_notMem (fun h' ↦ Ultrafilter.compl_notMem_iff.2 h' h) hs

/-- The hyperfilter topology on `Set (Set ℝ)` has no base of cardinality at most `𝔠`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := by
  rintro ⟨B, hB, hcard⟩
  let e : Space → Set B := fun x ↦ {b | x ∈ (b : Set Space)}
  have key : ∀ x y : Space, e x = e y → ∀ s, IsOpen s → x ∈ s → y ∈ s := by
    intro x y hxy s hs hxs
    obtain ⟨b, hbB, hxb, hbs⟩ := hB.exists_subset_of_mem_open hxs hs
    have : (⟨b, hbB⟩ : B) ∈ e x := hxb
    rw [hxy] at this
    exact hbs this
  have he : Function.Injective e := fun x y hxy ↦ Inseparable.eq
    (inseparable_iff_forall_isOpen.2 fun s hs ↦ ⟨key x y hxy s hs, key y x hxy.symm s hs⟩)
  have h2 : #Space ≤ 2 ^ #B := (Cardinal.mk_le_of_injective he).trans_eq Cardinal.mk_set
  have h4 : (2 : Cardinal) ^ #B ≤ 2 ^ 𝔠 := Cardinal.power_le_power_left two_ne_zero hcard
  rw [mk_space] at h2
  exact absurd (h2.trans h4) (not_le.2 (Cardinal.cantor _))

end HyperfilterSpace

end TopologyByExample
