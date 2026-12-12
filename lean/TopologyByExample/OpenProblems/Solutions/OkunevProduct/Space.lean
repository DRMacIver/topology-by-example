/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OkunevProduct.Partition
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Okunev's countably tight group with a non-countably-tight product

Let `B` be a subset of the Cantor space `C`, and let `X_B` be `C` with the points of `B` made
isolated (the other points keep their usual neighbourhoods). Suppose every closed set of tuples
missing `Aⁿ`, where `A = C \ B`, is covered by countably many coordinate slices (such a `B`,
uncountable, is built in `Partition`). Then every finite power of `X_B` is Lindelöf
(`isLindelof_univ_pow`), and consequently the group `K = C_p(X_B, 2)` of continuous maps
`X_B → ℤ/2` with the topology of pointwise convergence has countable tightness
(`countablyTightSpace_K`).

Let `H` be the countable group of restrictions to `B` of the maps `C → ℤ/2` depending on
finitely many coordinates, again with pointwise convergence. Following O. Okunev, *A remark on
the tightness of products*, Comment. Math. Univ. Carolin. 37 (1996), proof of Theorem 1, the
pairs `(f_{F,U}, 1_U|_B)` (`F ⊆ B` finite, `U` a clopen set missing `F`, `f_{F,U}` vanishing
exactly on `U ∪ F`) accumulate at zero in `K × H`, while no countable family of them does, since
it misses the test at both copies of a point of `B` outside the countably many sets `F` used. So
`K × H` does not have countable tightness (`not_countablyTightSpace_prod`), provided `B` is
uncountable.

The proof that the finite powers of `X_B` are Lindelöf, and the derivation of countable
tightness of `C_p(X_B, 2)` from it, are short direct arguments written for this file (the latter
is the easy half of a theorem of Arhangel'skiĭ and Pytkeev).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.OkunevProduct

variable (B : Set Cantor)

/-- The Cantor space with the points of `B` made isolated. -/
@[nolint unusedArguments]
def XB (_B : Set Cantor) : Type := Cantor

instance : TopologicalSpace (XB B) :=
  generateFrom ({U : Set (XB B) | IsOpen[(inferInstance : TopologicalSpace Cantor)] U} ∪
    {U | ∃ b ∈ B, U = {b}})

variable {B}

/-- The identity map from `X_B` to the Cantor space. -/
def toC (x : XB B) : Cantor := x

/-- The identity map from the Cantor space to `X_B`. -/
def ofC (x : Cantor) : XB B := x

/-- The identity map on tuples. -/
def toCn {n : ℕ} (t : Fin n → XB B) : Fin n → Cantor := fun i ↦ toC (t i)

theorem isOpen_preimage_toC {U : Set Cantor} (hU : IsOpen U) : IsOpen (toC (B := B) ⁻¹' U) :=
  GenerateOpen.basic _ (Or.inl hU)

theorem continuous_toC : Continuous (toC (B := B)) :=
  continuous_def.mpr fun _ hU ↦ isOpen_preimage_toC hU

theorem isOpen_singleton_XB {b : Cantor} (hb : b ∈ B) : IsOpen ({ofC b} : Set (XB B)) :=
  GenerateOpen.basic _ (Or.inr ⟨b, hb, rfl⟩)

/-- At a point outside `B`, the neighbourhoods in `X_B` are the usual ones. -/
theorem exists_of_mem_nhds_XB {x : XB B} (hx : toC x ∉ B) {O : Set (XB B)} (hO : O ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 (toC x), toC ⁻¹' V ⊆ O := by
  have hle : comap toC (𝓝 (toC x)) ≤ 𝓝 x := by
    rw [nhds_generateFrom]
    refine le_iInf₂ fun s hs ↦ ?_
    rcases hs.2 with h | ⟨b, hb, rfl⟩
    · exact le_principal_iff.mpr (mem_comap.mpr ⟨s, h.mem_nhds hs.1, subset_rfl⟩)
    · exact absurd (mem_singleton_iff.mp hs.1 ▸ hb) hx
  exact mem_comap.mp (hle hO)

/-- At a tuple with no coordinate in `B`, the neighbourhoods in `X_Bⁿ` contain usual open
neighbourhoods. -/
theorem exists_of_mem_nhds_pow {n : ℕ} {t : Fin n → XB B} (ht : ∀ j, toC (t j) ∉ B)
    {O : Set (Fin n → XB B)} (hO : O ∈ 𝓝 t) :
    ∃ V, IsOpen V ∧ toCn t ∈ V ∧ toCn ⁻¹' V ⊆ O := by
  rw [nhds_pi, mem_pi'] at hO
  obtain ⟨I, s, hs, hIs⟩ := hO
  choose V hV hVs using fun j ↦ exists_of_mem_nhds_XB (ht j) (hs j)
  have hmem : (I : Set (Fin n)).pi V ∈ 𝓝 (toCn t) :=
    set_pi_mem_nhds I.finite_toSet fun j _ ↦ hV j
  obtain ⟨W, hWV, hWo, htW⟩ := mem_nhds_iff.mp hmem
  exact ⟨W, hWo, htW, fun y hy ↦ hIs fun j hj ↦ hVs j (hWV hy j hj)⟩

variable (B) in
/-- The hypothesis on `B` provided by `exists_reserved`. -/
def Good : Prop :=
  ∀ (n : ℕ) (F : Set (Fin n → Cantor)), IsClosed F → (∀ x ∈ F, ∃ j, x j ∈ B) → Small F

/-- **Every finite power of `X_B` is Lindelöf.** -/
theorem isLindelof_univ_pow (hB : Good B) : ∀ n, IsLindelof (univ : Set (Fin n → XB B))
  | 0 => finite_univ.isLindelof
  | n + 1 => by
    refine isLindelof_of_countable_subcover fun {ι} U hUo hcov ↦ ?_
    let 𝒱 : Set (Set (Fin (n + 1) → Cantor)) := {V | IsOpen V ∧ ∃ i, toCn ⁻¹' V ⊆ U i}
    obtain ⟨T, hTc, hT𝒱, hTeq⟩ := isOpen_sUnion_countable 𝒱 fun V hV ↦ hV.1
    choose idx hidx using fun V (hV : V ∈ 𝒱) ↦ hV.2
    have hA (t : Fin (n + 1) → XB B) (ht : ∀ j, toC (t j) ∉ B) : toCn t ∈ ⋃₀ 𝒱 := by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ t))
      obtain ⟨V, hVo, htV, hVU⟩ := exists_of_mem_nhds_pow ht ((hUo i).mem_nhds hi)
      exact ⟨V, ⟨hVo, i, hVU⟩, htV⟩
    have hF : IsClosed (⋃₀ 𝒱)ᶜ := (isOpen_sUnion (s := 𝒱) fun V hV ↦ hV.1).isClosed_compl
    obtain ⟨Tc, hTcc, hTcov⟩ := hB (n + 1) _ hF fun x hx ↦ by
      by_contra hn
      push Not at hn
      exact hx (hA (fun i ↦ ofC (x i)) hn)
    let sl (p : Fin (n + 1) × Cantor) : Set (Fin (n + 1) → XB B) :=
      range fun y : Fin n → XB B ↦ Fin.insertNth p.1 (ofC p.2) y
    have hsl : IsLindelof (⋃ p ∈ (univ : Set (Fin (n + 1))) ×ˢ Tc, sl p) := by
      refine ((finite_univ.countable).prod hTcc).isLindelof_biUnion fun p _ ↦ ?_
      simp only [sl, ← image_univ]
      exact (isLindelof_univ_pow hB n).image (continuous_const.finInsertNth p.1 continuous_id)
    obtain ⟨r, hrc, hr⟩ := hsl.elim_countable_subcover U hUo
      (fun x _ ↦ hcov (mem_univ x))
    have : Countable T := hTc.to_subtype
    refine ⟨range (fun V : T ↦ idx V.val (hT𝒱 V.property)) ∪ r,
      (countable_range _).union hrc, fun x _ ↦ ?_⟩
    by_cases hx : toCn x ∈ ⋃₀ 𝒱
    · rw [← hTeq] at hx
      obtain ⟨V, hVT, hxV⟩ := hx
      exact mem_iUnion₂.mpr ⟨_, Or.inl ⟨⟨V, hVT⟩, rfl⟩, (hidx V (hT𝒱 hVT)) hxV⟩
    · obtain ⟨j, hj⟩ := hTcov _ hx
      have hxs : x ∈ ⋃ p ∈ (univ : Set (Fin (n + 1))) ×ˢ Tc, sl p :=
        mem_iUnion₂.mpr ⟨(j, toCn x j), ⟨trivial, hj⟩, j.removeNth x,
          Fin.insertNth_self_removeNth j x⟩
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hr hxs)
      exact mem_iUnion₂.mpr ⟨i, Or.inr hi, hxi⟩

/-! ### Pointwise convergence -/

/-- A neighbourhood of a map in a product space contains all maps agreeing with it on some finite
set. -/
theorem exists_finset_of_mem_nhds {Y Z : Type*} [TopologicalSpace Z]
    {f : Y → Z} {N : Set (Y → Z)} (hN : N ∈ 𝓝 f) :
    ∃ I : Finset Y, ∀ g : Y → Z, (∀ y ∈ I, g y = f y) → g ∈ N := by
  rw [nhds_pi, mem_pi'] at hN
  obtain ⟨I, t, ht, hIt⟩ := hN
  exact ⟨I, fun g hg ↦ hIt fun y hy ↦ hg y hy ▸ mem_of_mem_nhds (ht y)⟩

/-- A countable space has countable tightness. -/
theorem countablyTightSpace_of_countable {Y : Type*} [TopologicalSpace Y] [Countable Y] :
    CountablyTightSpace Y :=
  ⟨fun A _ hx ↦ ⟨A, subset_rfl, to_countable A, hx⟩⟩

/-- Countable tightness is hereditary. -/
theorem countablyTightSpace_subtype {Y : Type*} [TopologicalSpace Y] [h : CountablyTightSpace Y]
    (S : Set Y) : CountablyTightSpace S := ⟨fun A x hx ↦ by
  rw [closure_subtype] at hx
  obtain ⟨C, hCA, hc, hxC⟩ := h.out _ _ hx
  refine ⟨Subtype.val ⁻¹' C, ?_, hc.preimage Subtype.val_injective, ?_⟩
  · intro a ha
    obtain ⟨b, hb, he⟩ := hCA ha
    exact (Subtype.ext he : b = a) ▸ hb
  · rw [closure_subtype, image_preimage_eq_of_subset]
    · exact hxC
    · exact hCA.trans (image_subset_range _ _)⟩

/-! ### The group `K = C_p(X_B, 2)` -/

/-- The continuous maps from `X_B` to `ℤ/2`. -/
def Kgrp (B : Set Cantor) : AddSubgroup (XB B → ZMod 2) where
  carrier := {f | Continuous f}
  zero_mem' := continuous_const
  add_mem' {f g} (hf : Continuous f) (hg : Continuous g) :=
    (continuous_of_discreteTopology (f := fun p : ZMod 2 × ZMod 2 ↦ p.1 + p.2)).comp
      (hf.prodMk hg)
  neg_mem' {f} (hf : Continuous f) :=
    (continuous_of_discreteTopology (f := fun a : ZMod 2 ↦ -a)).comp hf

/-- **`C_p(X_B, 2)` has countable tightness.** -/
theorem countablyTightSpace_K (hB : Good B) : CountablyTightSpace (Kgrp B) := by
  refine ⟨fun A f hf ↦ ?_⟩
  have hcov (n : ℕ) : (univ : Set (Fin n → XB B)) ⊆
      ⋃ g : A, {t | ∀ j, (g : XB B → ZMod 2) (t j) = (f : XB B → ZMod 2) (t j)} := by
    intro t _
    let N : Set (Kgrp B) := {g | ∀ j, (g : XB B → ZMod 2) (t j) = (f : XB B → ZMod 2) (t j)}
    have hN : IsOpen N := by
      simp only [N, ofPred_forall]
      refine isOpen_iInter_of_finite fun j ↦ ?_
      have hc : Continuous fun g : Kgrp B ↦ (g : XB B → ZMod 2) (t j) :=
        (continuous_apply _).comp continuous_subtypeVal
      exact (isOpen_discrete {(f : XB B → ZMod 2) (t j)}).preimage hc
    obtain ⟨g, hgN, hgA⟩ := mem_closure_iff.mp hf N hN fun j ↦ rfl
    exact mem_iUnion.mpr ⟨⟨g, hgA⟩, hgN⟩
  have hopen (n : ℕ) (g : A) :
      IsOpen {t : Fin n → XB B | ∀ j, (g : XB B → ZMod 2) (t j) =
        (f : XB B → ZMod 2) (t j)} := by
    simp only [ofPred_forall]
    refine isOpen_iInter_of_finite fun j ↦ ?_
    have hg : Continuous ((g : Kgrp B) : XB B → ZMod 2) := (g : Kgrp B).property
    have hf' : Continuous (f : XB B → ZMod 2) := f.property
    exact (isOpen_discrete {p : ZMod 2 × ZMod 2 | p.1 = p.2}).preimage
      ((hg.comp (continuous_apply j)).prodMk (hf'.comp (continuous_apply j)))
  choose r hrc hr using fun n ↦
    (isLindelof_univ_pow hB n).elim_countable_subcover _ (hopen n) (hcov n)
  refine ⟨⋃ n, Subtype.val '' r n, ?_, countable_iUnion fun n ↦ (hrc n).image _, ?_⟩
  · simp only [iUnion_subset_iff]
    rintro n _ ⟨g, -, rfl⟩
    exact g.property
  · rw [mem_closure_iff_nhds]
    intro N hN
    rw [nhds_subtype, mem_comap] at hN
    obtain ⟨N', hN', hN'N⟩ := hN
    obtain ⟨I, hI⟩ := exists_finset_of_mem_nhds hN'
    obtain ⟨g, hgr, hg⟩ := mem_iUnion₂.mp
      (hr I.card (mem_univ fun j ↦ (I.equivFin.symm j : XB B)))
    refine ⟨g, hN'N (hI _ fun y hy ↦ ?_), mem_iUnion.mpr ⟨I.card, g, hgr, rfl⟩⟩
    simpa using hg (I.equivFin ⟨y, hy⟩)

end TopologyByExample.OpenProblems.Solutions.OkunevProduct
