/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SingleUltrafilter
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.CountableOrderAtTop

/-!
# The real line with the topology of a free ultrafilter on the naturals

Let `F` be the image on `ℝ` of a free ultrafilter on `ℕ`, and give `ℝ` the topology whose open sets
are the members of `F` and the empty set.

* The dense sets are exactly the members of `F`; the natural numbers form a countable one.
* Let `D` and `E` be countable dense sets. Their intersection lies in `F`; remove from it an
  infinite set outside `F` to get `C ∈ F`. The sets `D \ C` and `E \ C` are countably infinite, so
  some bijection of `ℝ` fixes `C` pointwise and carries `D` onto `E` (the complement of a countable
  set of reals is as large as `ℝ`). A bijection fixing a member of `F` pointwise preserves `F`,
  so it is a homeomorphism.
* No well-ordered subset of `ℕ` converges to `-1`. Such a subset would have no largest element, so
  it would contain a strictly increasing cofinal sequence `v`; the union of the intervals
  `[v (2 n), v (2 n + 1))` and its complement in the subset are both cofinal, yet one of their
  images lies outside `F`, so its complement is a neighbourhood of `-1` that the subset does not
  eventually enter.

The space is separable and countable dense homogeneous but not radial. The declarations are in
the namespace `TopologyByExample.UltraLine`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample

/-- The real line with the ultrafilter topology of the image of a free ultrafilter on `ℕ`. -/
def UltraLine : Type := ℝ

namespace UltraLine

/-- The natural numbers inside the space. -/
def incl (n : ℕ) : UltraLine := (n : ℝ)

theorem incl_injective : Function.Injective incl := fun _ _ h ↦ Nat.cast_injective (R := ℝ) h

/-- The ultrafilter defining the topology. -/
def F : Ultrafilter UltraLine := (hyperfilter ℕ).map incl

theorem notMem_F_of_finite {s : Set UltraLine} (hs : s.Finite) : s ∉ F := fun h ↦
  notMem_hyperfilter_of_finite (hs.preimage incl_injective.injOn) h

theorem range_mem_F : range incl ∈ F := by
  change incl ⁻¹' range incl ∈ hyperfilter ℕ
  rw [preimage_range]
  exact univ_mem

/-- The open sets are the members of `F` and the empty set. -/
instance : TopologicalSpace UltraLine where
  IsOpen s := s ∈ F ∨ s = ∅
  isOpen_univ := Or.inl univ_mem
  isOpen_inter s t hs ht := by
    rcases hs with hs | rfl
    · rcases ht with ht | rfl
      · exact Or.inl (inter_mem hs ht)
      · exact Or.inr (inter_empty s)
    · exact Or.inr (empty_inter t)
  isOpen_sUnion S hS := by
    by_cases h : ∃ s ∈ S, s ∈ F
    · obtain ⟨s, hsS, hs⟩ := h
      exact Or.inl (mem_of_superset hs (subset_sUnion_of_mem hsS))
    · push Not at h
      refine Or.inr (sUnion_eq_empty.2 fun s hs ↦ ?_)
      exact (hS s hs).resolve_left (h s hs)

theorem isOpen_iff {s : Set UltraLine} : IsOpen s ↔ s ∈ F ∨ s = ∅ := Iff.rfl

theorem mem_F_of_dense {D : Set UltraLine} (hD : Dense D) : D ∈ F := by
  by_contra h
  rw [← Ultrafilter.compl_mem_iff_notMem] at h
  obtain ⟨x, hx, hxD⟩ := hD.inter_open_nonempty Dᶜ (Or.inl h) (F.nonempty_of_mem h)
  exact hx hxD

theorem dense_of_mem_F {D : Set UltraLine} (hD : D ∈ F) : Dense D := by
  rw [dense_iff_inter_open]
  intro U hU hne
  rcases hU with hU | rfl
  · exact F.nonempty_of_mem (inter_mem hU hD)
  · exact (not_nonempty_empty hne).elim

theorem separableSpace : TopologicalSpace.SeparableSpace UltraLine :=
  ⟨⟨range incl, countable_range incl, dense_of_mem_F range_mem_F⟩⟩

/-- A bijection fixing a member of `F` pointwise is continuous. -/
theorem continuous_of_fix {g : UltraLine → UltraLine} {C : Set UltraLine} (hC : C ∈ F)
    (hg : ∀ x ∈ C, g x = x) : Continuous g := by
  refine ⟨fun U hU ↦ ?_⟩
  rcases hU with hU | rfl
  · refine Or.inl (mem_of_superset (inter_mem hU hC) fun x hx ↦ ?_)
    change g x ∈ U
    rw [hg x hx.2]
    exact hx.1
  · exact Or.inr (preimage_empty)

theorem mk_eq : #UltraLine = 𝔠 := Cardinal.mk_real

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace UltraLine := by
  classical
  refine ⟨fun D E hD hDd hE hEd ↦ ?_⟩
  have hDF := mem_F_of_dense hDd
  have hEF := mem_F_of_dense hEd
  have hG : D ∩ E ∈ F := inter_mem hDF hEF
  have hGinf : (D ∩ E).Infinite := fun h ↦ notMem_F_of_finite h hG
  obtain ⟨C₂, hC₂G, hC₂inf, hC₂F⟩ := exists_infinite_subset_notMem hGinf F
  set C := (D ∩ E) \ C₂ with hCdef
  have hCF : C ∈ F := inter_mem hG (Ultrafilter.compl_mem_iff_notMem.2 hC₂F)
  have hCD : C ⊆ D := fun x hx ↦ hx.1.1
  have hCE : C ⊆ E := fun x hx ↦ hx.1.2
  set P := D \ C
  set Q := E \ C
  have hPinf : P.Infinite := hC₂inf.mono fun x hx ↦ ⟨(hC₂G hx).1, fun h ↦ h.2 hx⟩
  have hQinf : Q.Infinite := hC₂inf.mono fun x hx ↦ ⟨(hC₂G hx).2, fun h ↦ h.2 hx⟩
  have : Countable P := (hD.mono sdiff_subset).to_subtype
  have : Countable Q := (hE.mono sdiff_subset).to_subtype
  have : Infinite P := hPinf.to_subtype
  have : Infinite Q := hQinf.to_subtype
  obtain ⟨e⟩ : Nonempty (P ≃ Q) := nonempty_equiv_of_countable
  let f : D → UltraLine := fun x ↦ if hx : x.val ∈ P then (e ⟨x.val, hx⟩).val else x.val
  have hfP (x : D) (hx : x.val ∈ P) : f x = (e ⟨x.val, hx⟩).val := by
    simp only [f, hx, ↓reduceDIte]
  have hfC (x : D) (hx : x.val ∉ P) : f x = x.val := by
    simp only [f, hx, ↓reduceDIte]
  have hxC (x : D) (hx : x.val ∉ P) : x.val ∈ C := by
    by_contra h
    exact hx ⟨x.property, h⟩
  have hfinj : Function.Injective f := by
    intro x y hxy
    by_cases hx : x.val ∈ P <;> by_cases hy : y.val ∈ P
    · rw [hfP x hx, hfP y hy] at hxy
      have := e.injective (Subtype.ext hxy)
      exact Subtype.ext (Subtype.mk.inj this)
    · rw [hfP x hx, hfC y hy] at hxy
      exact ((e ⟨x.val, hx⟩).property.2 (hxy ▸ hxC y hy)).elim
    · rw [hfC x hx, hfP y hy] at hxy
      exact ((e ⟨y.val, hy⟩).property.2 (hxy ▸ hxC x hx)).elim
    · rw [hfC x hx, hfC y hy] at hxy
      exact Subtype.ext hxy
  have hlt : #D < #UltraLine := by
    rw [mk_eq]
    exact (mk_le_aleph0_iff.2 hD.to_subtype).trans_lt aleph0_lt_continuum
  obtain ⟨g, hg⟩ := extend_function_of_lt ⟨f, hfinj⟩ hlt ⟨Equiv.refl _⟩
  have hgf (x : D) : g x = f x := hg x
  have hgC (x : UltraLine) (hx : x ∈ C) : g x = x := by
    have hxP : (⟨x, hCD hx⟩ : D).val ∉ P := fun h ↦ h.2 hx
    rw [show x = (⟨x, hCD hx⟩ : D).val from rfl, hgf, hfC _ hxP]
  have hgC' (x : UltraLine) (hx : x ∈ C) : g.symm x = x := by
    rw [Equiv.symm_apply_eq]
    exact (hgC x hx).symm
  let h : UltraLine ≃ₜ UltraLine :=
    { toEquiv := g
      continuous_toFun := continuous_of_fix hCF hgC
      continuous_invFun := continuous_of_fix hCF hgC' }
  refine ⟨h, ?_⟩
  change g '' D = E
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    rw [show x = (⟨x, hx⟩ : D).val from rfl, hgf]
    by_cases hxP : (⟨x, hx⟩ : D).val ∈ P
    · rw [hfP _ hxP]
      exact (e ⟨x, hxP⟩).property.1
    · rw [hfC _ hxP]
      exact hCE (hxC _ hxP)
  · intro hy
    by_cases hyC : y ∈ C
    · exact ⟨y, hCD hyC, hgC y hyC⟩
    · let p := e.symm ⟨y, hy, hyC⟩
      refine ⟨p.val, p.property.1, ?_⟩
      rw [show p.val = (⟨p.val, p.property.1⟩ : D).val from rfl, hgf, hfP _ p.property]
      simp [p]

theorem not_radialSpace : ¬ RadialSpace UltraLine := by
  intro hR
  set x : UltraLine := ((-1 : ℝ) : UltraLine)
  have hx : x ∉ range incl := by
    rintro ⟨n, hn⟩
    have : ((n : ℝ)) = -1 := hn
    linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]
  have hcl : x ∈ closure (range incl) := by
    rw [(dense_of_mem_F range_mem_F).closure_eq]
    exact mem_univ x
  obtain ⟨S, hne, hlin, hwf, hSA, hT⟩ := hR.out _ x hcl
  have hev (N : Set UltraLine) (hN : N ∈ F) : ∀ᶠ s in (atTop : Filter S), s.val ∈ N := by
    have hopen : IsOpen (insert x N) := Or.inl (mem_of_superset hN (subset_insert x N))
    filter_upwards [hT (hopen.mem_nhds (mem_insert x N))] with s hs
    rcases hs with hs | hs
    · exact (hx (hs ▸ hSA s.property)).elim
    · exact hs
  have : Countable S := ((countable_range incl).mono hSA).to_subtype
  have hnomax : NoMaxOrder S := by
    by_contra hmax
    rw [noMaxOrder_iff] at hmax
    push Not at hmax
    obtain ⟨m, hm⟩ := hmax
    have h1 := hev {m.val}ᶜ (Ultrafilter.compl_mem_iff_notMem.2
      (notMem_F_of_finite (finite_singleton _)))
    obtain ⟨s, hs1, hs2⟩ := (h1.and (eventually_ge_atTop m)).exists
    exact hs1 (by rw [le_antisymm (hm hs2) hs2]; exact mem_singleton _)
  obtain ⟨B, hB, hBc⟩ := not_ultra_atTop (S := S)
  rcases F.mem_or_compl_mem (Subtype.val '' B) with h | h
  · refine hB ?_
    filter_upwards [hev _ h] with s hs
    obtain ⟨t, ht, hts⟩ := hs
    exact Subtype.ext hts ▸ ht
  · refine hBc ?_
    filter_upwards [hev _ h] with s hs hsB
    exact hs ⟨s, hsB, rfl⟩

end UltraLine

end TopologyByExample
