/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Logic.Small.Defs
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Theorems.SparseTwin010

/-!
# `TopologyByExample.Theorems.SparseTwin071`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.KappaDowker.Reduction
section _Consolidated_001

/-!
# Atsuji's reduction of Morita's conjecture to κ-Dowker spaces

Morita conjectured that a space `X` is discrete if `X × Y` is normal for every normal space `Y`.
Atsuji reduced this to κ-Dowker spaces (M. Atsuji, "On normality of the product of two spaces",
Fourth Prague Topological Symposium, 1976, Part B (1977), 25–27; the reduction is also recalled in
M. E. Rudin, "κ-Dowker spaces", Czechoslovak Math. J. 28 (1978)): if a T₁ space `X` is not
discrete, then there is an infinite cardinal `κ` such that `X × Y` is not normal for any space
`Y` carrying a κ-Dowker family indexed by the initial ordinal of `κ`. The proof below is our own
write-up of Atsuji's argument.

The cardinal `κ` is the least cardinality of a set `A` not containing a non-isolated point `p`
but having `p` in its closure. Enumerating `A` along the initial ordinal of `κ` as `(a α)` and
given a κ-Dowker family `(D α)` in `Y`, the closure of `⋃ α, {a α} × D α` is disjoint from the
closed set `{p} × Y`, and an open set separating them would give an open expansion of `(D α)`
with empty intersection.

## Main results

* `TopologyByExample.KappaDowker.exists_card_not_normal_prod`: for a non-isolated point `p` of a
  T₁ space `X`, some infinite `κ` makes `X × Y` non-normal whenever `Y` has a κ-Dowker family.
* `TopologyByExample.KappaDowker.discreteTopology_of_forall_normal_prod`: if for every infinite
  `κ` some `Y` with a κ-Dowker family has `X × Y` normal, then the T₁ space `X` is discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Topology

namespace TopologyByExample.KappaDowker

universe u v

/-- **Atsuji's reduction.** If a point `p` of a T₁ space `X` is not isolated, there is an infinite
cardinal `κ` such that `X × Y` is not normal for any space `Y` carrying a κ-Dowker family indexed
by the initial ordinal of `κ`. -/
theorem exists_card_not_normal_prod {X : Type u} [TopologicalSpace X] [T1Space X] {p : X}
    (hp : ¬ IsOpen ({p} : Set X)) :
    ∃ κ : Cardinal.{u}, ℵ₀ ≤ κ ∧
      ∀ (Y : Type v) [TopologicalSpace Y] (D : κ.ord.ToType → Set Y),
        IsKappaDowkerFamily D → ¬ NormalSpace (X × Y) := by
  -- `κ` is the least cardinality of a set `A ⊆ X \ {p}` with `p` in its closure.
  set C : Set Cardinal.{u} := {c | ∃ A : Set X, A ⊆ {p}ᶜ ∧ p ∈ closure A ∧ #A = c}
  have hne : C.Nonempty := by
    refine ⟨_, {p}ᶜ, subset_rfl, ?_, rfl⟩
    exact (dense_compl_singleton_iff_not_open.2 hp) p
  obtain ⟨A, hAp, hpA, hAκ⟩ := csInf_mem hne
  set κ := sInf C
  have hmin : ∀ B : Set X, B ⊆ {p}ᶜ → #B < κ → p ∉ closure B := fun B hB hlt hcl =>
    lt_irrefl κ (lt_of_le_of_lt (csInf_le' (show #B ∈ C from ⟨B, hB, hcl, rfl⟩)) hlt)
  refine ⟨κ, ?_, ?_⟩
  · by_contra hlt
    push Not at hlt
    have hfin : A.Finite := lt_aleph0_iff_set_finite.mp (hAκ ▸ hlt)
    have : p ∈ A := by rwa [hfin.isClosed.closure_eq] at hpA
    exact hAp this rfl
  intro Y _ D ⟨hanti, hclosed, hempty, hdowker⟩ _
  have hcard : #(κ.ord.ToType) = #A := by rw [mk_ord_toType, hAκ]
  obtain ⟨e⟩ := Cardinal.eq.mp hcard
  set a : κ.ord.ToType → X := fun i => (e i : X)
  have haA : ∀ i, a i ∈ A := fun i => (e i).property
  have hIio : ∀ β, p ∉ closure (a '' Iio β) := by
    intro β
    refine hmin _ ?_ ?_
    · rintro _ ⟨i, -, rfl⟩
      exact hAp (haA i)
    · calc #(a '' Iio β) ≤ #(Iio β) := mk_image_le
        _ < #(κ.ord.ToType) := mk_Iio_lt β (by rw [mk_ord_toType, Ordinal.type_toType])
        _ = κ := mk_ord_toType κ
  set S : Set (X × Y) := ⋃ α, {a α} ×ˢ D α
  have hK : IsClosed ({p} ×ˢ Set.univ : Set (X × Y)) := isClosed_singleton.prod isClosed_univ
  have hdisj : Disjoint (closure S) ({p} ×ˢ Set.univ) := by
    rw [disjoint_iff_forall_ne]
    rintro _ hz ⟨q, y⟩ ⟨hq, -⟩ rfl
    obtain rfl : q = p := hq
    have : y ∉ ⋂ i, D i := by rw [hempty]; exact notMem_empty y
    obtain ⟨β, hyβ⟩ : ∃ β, y ∉ D β := by simpa only [mem_iInter, not_forall] using this
    have hβ := hIio β
    rw [mem_closure_iff_nhds] at hβ
    push Not at hβ
    obtain ⟨V, hV, hVd⟩ := hβ
    have hW : (D β)ᶜ ∈ 𝓝 y := (hclosed β).isOpen_compl.mem_nhds hyβ
    obtain ⟨z, hzVW, hzS⟩ := mem_closure_iff_nhds.mp hz _ (prod_mem_nhds hV hW)
    obtain ⟨α, hα⟩ := mem_iUnion.mp hzS
    obtain ⟨hz1, hz2⟩ := hα
    rcases lt_or_ge α β with h | h
    · refine (eq_empty_iff_forall_notMem.mp hVd) (a α) ⟨?_, α, h, rfl⟩
      rw [← mem_singleton_iff.mp hz1]; exact hzVW.1
    · exact hzVW.2 (hanti h hz2)
  obtain ⟨G, H, hG, hH, hFG, hKH, hGH⟩ :=
    normal_separation isClosed_closure hK hdisj
  set U : κ.ord.ToType → Set Y := fun α => (fun y => (a α, y)) ⁻¹' G
  obtain ⟨y, hy⟩ := hdowker U
    (fun α => hG.preimage (Continuous.prodMk_right (a α)))
    (fun α y hy => hFG (subset_closure (mem_iUnion.mpr ⟨α, rfl, hy⟩)))
  obtain ⟨V, W, hV, hW, hpV, hyW, hVW⟩ :=
    isOpen_prod_iff.mp hH p y (hKH ⟨rfl, trivial⟩)
  obtain ⟨x, hxV, hxA⟩ := mem_closure_iff.mp hpA V hV hpV
  obtain ⟨α, rfl⟩ : ∃ α, a α = x := ⟨e.symm ⟨x, hxA⟩, by simp [a]⟩
  exact hGH.ne_of_mem (mem_iInter.mp hy α) (hVW ⟨hxV, hyW⟩) rfl

/-- If for every infinite cardinal `κ` some space `Y` carrying a κ-Dowker family has `X × Y`
normal, then the T₁ space `X` is discrete. -/
theorem discreteTopology_of_forall_normal_prod {X : Type u} [TopologicalSpace X] [T1Space X]
    (h : ∀ κ : Cardinal.{u}, ℵ₀ ≤ κ → ∃ (Y : Type v) (_ : TopologicalSpace Y)
      (D : κ.ord.ToType → Set Y), IsKappaDowkerFamily D ∧ NormalSpace (X × Y)) :
    DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun p => ?_
  by_contra hp
  obtain ⟨κ, hκ, hnot⟩ := exists_card_not_normal_prod.{u, v} hp
  obtain ⟨Y, _, D, hD, hN⟩ := h κ hκ
  exact hnot Y D hD hN

end TopologyByExample.KappaDowker

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.KappaDowker.Transfer
section _Consolidated_002

/-!
# Transporting κ-Dowker families along homeomorphisms

A κ-Dowker family is carried to a κ-Dowker family by a homeomorphism. In particular a small
normal `T₁` space with a κ-Dowker family yields one in the smaller universe, through `Shrink`.

## Main results

* `TopologyByExample.KappaDowker.IsKappaDowkerFamily.image_homeomorph`: transport along a
  homeomorphism.
* `TopologyByExample.KappaDowker.exists_small_of_small`: a small normal `T₁` space with a
  κ-Dowker family gives such a space in `Type u`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.KappaDowker

/-- A homeomorphism carries a κ-Dowker family to a κ-Dowker family. -/
theorem IsKappaDowkerFamily.image_homeomorph {ι Y Z : Type*} [Preorder ι] [TopologicalSpace Y]
    [TopologicalSpace Z] {D : ι → Set Y} (hD : IsKappaDowkerFamily D) (e : Y ≃ₜ Z) :
    IsKappaDowkerFamily (fun i ↦ e '' D i) := by
  obtain ⟨hanti, hclosed, hempty, hexp⟩ := hD
  refine ⟨fun i j hij ↦ image_mono (hanti hij), fun i ↦ e.isClosedMap _ (hclosed i), ?_, ?_⟩
  · rw [← image_iInter e.bijective, hempty, image_empty]
  · intro U hU hDU
    obtain ⟨y, hy⟩ := hexp (fun i ↦ e ⁻¹' U i) (fun i ↦ (hU i).preimage e.continuous)
      (fun i ↦ by
        intro x hx
        exact hDU i ⟨x, hx, rfl⟩)
    exact ⟨e y, mem_iInter.2 fun i ↦ mem_iInter.1 hy i⟩

universe u v w

/-- A small normal `T₁` space with a κ-Dowker family gives a normal `T₁` space with a κ-Dowker
family in the universe `u`. -/
theorem exists_small_of_small {ι : Type w} [Preorder ι] {Y : Type v} [TopologicalSpace Y]
    [NormalSpace Y] [T1Space Y] [Small.{u} Y] {D : ι → Set Y} (hD : IsKappaDowkerFamily D) :
    ∃ (Z : Type u) (_ : TopologicalSpace Z) (D' : ι → Set Z),
      NormalSpace Z ∧ T1Space Z ∧ IsKappaDowkerFamily D' := by
  let e := equivShrink.{u} Y
  let _ : TopologicalSpace (Shrink.{u} Y) := TopologicalSpace.induced e.symm inferInstance
  let h : Shrink.{u} Y ≃ₜ Y := e.symm.toHomeomorphOfIsInducing ⟨rfl⟩
  refine ⟨Shrink.{u} Y, inferInstance, fun i ↦ h.symm '' D i, ?_, ?_,
    hD.image_homeomorph h.symm⟩
  · exact h.isClosedEmbedding.normalSpace
  · exact h.isEmbedding.t1Space

end TopologyByExample.KappaDowker

end
end _Consolidated_002
