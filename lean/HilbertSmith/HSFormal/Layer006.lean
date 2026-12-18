/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import Mathlib.Algebra.Category.ModuleCat.Abelian
public import Mathlib.Algebra.Category.ModuleCat.Colimits
public import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import all Mathlib.AlgebraicTopology.SimplicialSet.Homology.Relative
public import Mathlib.Data.Int.Interval
public import Mathlib.Geometry.Manifold.Algebra.LieGroup
public import Mathlib.Geometry.Manifold.Instances.Real
public import Mathlib.LinearAlgebra.DFinsupp
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.NumberTheory.Padics.PadicIntegers
public import Mathlib.Order.SupIndep
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.Topology.Algebra.MulAction
public import TauCeti.AlgebraicTopology.Part01
public import TauCeti.AlgebraicTopology.Part02
import all TauCeti.Topology.All

/-!
# `HSFormal.Layer006`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.LTheory.Model.NegK.IntervalDecomp
section _Consolidated_001

@[expose] public section

/-!
# The interval decomposition lemma (NegK level 1, module 2)

`blueprint/negK-proof.md` §2.3, Lemmas 2 and 3.  Pure lattice theory.

**Setting.**  `P : ℤ → ℤ → α` is an *interval family* in a complete modular lattice: `P u v = ⊥`
for `v < u` (`hP₀`) and the intersection rule (H) `P u v ⊓ P u' v' = P (max u u') (min v v')`
(`hP`).  `S P u v = P u (v - 1) ⊔ P (u + 1) v` is the "boundary" of `[u, v]`, and `C` is a family
of relative complements: `Disjoint (C u v) (S P u v)` and `C u v ⊔ S P u v = P u v`
(`exists_compl` provides one in a complemented lattice).

**Lemma 2** (`supIndep_box`, `sup_box`): for all `u, v`, the family `(C J)_{J ⊆ [u, v]}` over the
intervals `J = [a, c]`, `u ≤ a ≤ c ≤ v` (`box u v`) is independent with supremum `P u v`.  No
dimension count is used.  `C_eq_bot`: `C u v = ⊥` whenever `P u v ≤ S P u v`.

**Lemma 3** (window form).  If `P u v ≤ S P u v` whenever `v - u > L` (locality, Lemma 1 with
`L = 2b`), then `D v := ⨆_{u ∈ [v - L, v]} C u v` satisfies `D v ≤ P (v - L) v` (`D_le`),
`P c a ≤ ⨆_{v ∈ [c, a]} D v` (`P_le_sup_D`), and `(D v)_v` is independent on every finite
window (`supIndep_D`), hence (for submodules) independent (`iSupIndep_of_supIndep_Icc`).

**Projections** (`proj`): for an independent family `D : ℤ → Submodule R M` in a semisimple
module, `proj hD v` is a linear projection onto `D v` with (F3) `proj_of_mem`
(`y ∈ D v → proj v' y = if v' = v then y else 0`) and (F1)/(F2) `proj_eq_zero_of_mem_iSup`,
`sum_proj_of_mem_iSup` (for `x ∈ ⨆_{v ∈ s} D v`: `proj v x = 0` off `s`, `x = ∑_{v ∈ s} proj v x`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory.IntervalDecomp

open Finset

/-! ### Two-block independence -/

lemma supIndep_union {ι α : Type*} [Lattice α] [OrderBot α] [IsModularLattice α]
    [DecidableEq ι] {s t : Finset ι} {f : ι → α} (hs : s.SupIndep f) (ht : t.SupIndep f)
    (hst : Disjoint (s.sup f) (t.sup f)) : (s ∪ t).SupIndep f := by
  have h : (univ : Finset Bool).biUnion (fun b ↦ if b then s else t) = s ∪ t := by
    ext x; simp
  rw [← h]
  refine SupIndep.biUnion ?_ fun b _ ↦ ?_
  · rw [supIndep_univ_bool]; simpa using hst.symm
  · cases b <;> simpa

/-! ### Lemma 2 -/

section Lattice

variable {α : Type*} [CompleteLattice α] [IsModularLattice α]

/-- The boundary `S[u,v] = P[u, v-1] ⊔ P[u+1, v]` of the interval `[u, v]`. -/
def S (P : ℤ → ℤ → α) (u v : ℤ) : α := P u (v - 1) ⊔ P (u + 1) v

/-- The intervals `[a, c]` with `u ≤ a ≤ c ≤ v`, as pairs `(a, c)`. -/
def box (u v : ℤ) : Finset (ℤ × ℤ) := (Icc u v ×ˢ Icc u v).filter fun j ↦ j.1 ≤ j.2

lemma mem_box {u v : ℤ} {j : ℤ × ℤ} : j ∈ box u v ↔ u ≤ j.1 ∧ j.1 ≤ j.2 ∧ j.2 ≤ v := by
  simp only [box, mem_filter, mem_product, mem_Icc]; omega

variable {P : ℤ → ℤ → α} (hP₀ : ∀ u v, v < u → P u v = ⊥)
  (hP : ∀ u v u' v', P u v ⊓ P u' v' = P (max u u') (min v v'))

omit [IsModularLattice α] in
include hP in
lemma P_mono {u v u' v' : ℤ} (hu : u' ≤ u) (hv : v ≤ v') : P u v ≤ P u' v' := by
  rw [← inf_eq_left, hP, max_eq_left hu, min_eq_left hv]

omit [IsModularLattice α] in
include hP in
lemma S_le (u v : ℤ) : S P u v ≤ P u v :=
  sup_le (P_mono hP le_rfl (by omega)) (P_mono hP (by omega) le_rfl)

include hP in
/-- Relative complements of the boundaries exist in a complemented modular lattice. -/
lemma exists_compl [ComplementedLattice α] :
    ∃ C : ℤ → ℤ → α, ∀ u v, Disjoint (C u v) (S P u v) ∧ C u v ⊔ S P u v = P u v := by
  choose T hT using fun j : ℤ × ℤ ↦ exists_isCompl (S P j.1 j.2)
  refine ⟨fun u v ↦ P u v ⊓ T (u, v), fun u v ↦ ⟨?_, ?_⟩⟩
  · exact (hT (u, v)).disjoint.symm.mono_left inf_le_right
  · show P u v ⊓ T (u, v) ⊔ S P u v = P u v
    rw [sup_comm, inf_comm, ← sup_inf_assoc_of_le _ (S_le hP u v), (hT (u, v)).sup_eq_top,
      top_inf_eq]

variable {C : ℤ → ℤ → α} (hC₁ : ∀ u v, Disjoint (C u v) (S P u v))
  (hC₂ : ∀ u v, C u v ⊔ S P u v = P u v)

omit [IsModularLattice α] in
include hC₂ in
lemma C_le (u v : ℤ) : C u v ≤ P u v := hC₂ u v ▸ le_sup_left

omit [IsModularLattice α] in
include hC₁ hC₂ in
/-- **Lemma 2(b)**: `C u v = ⊥` when `P u v = S u v`. -/
lemma C_eq_bot {u v : ℤ} (h : P u v ≤ S P u v) : C u v = ⊥ :=
  (hC₁ u v).eq_bot_of_le ((C_le hC₂ u v).trans h)

omit [IsModularLattice α] in
include hP₀ in
lemma box_spec_empty {u v : ℤ} (h : v < u) :
    (box u v).SupIndep (fun j ↦ C j.1 j.2) ∧ (box u v).sup (fun j ↦ C j.1 j.2) = P u v := by
  have : box u v = ∅ := eq_empty_of_forall_notMem fun j hj ↦ by
    have := mem_box.1 hj; omega
  rw [this, hP₀ u v h]
  exact ⟨supIndep_empty _, sup_empty⟩

include hP₀ hP hC₁ hC₂ in
/-- **Lemma 2(a)**, by induction on the length of `[u, v]`. -/
theorem box_spec (n : ℕ) : ∀ u v : ℤ, v + 1 - u ≤ n →
    (box u v).SupIndep (fun j ↦ C j.1 j.2) ∧ (box u v).sup (fun j ↦ C j.1 j.2) = P u v := by
  classical
  induction n with
  | zero => intro u v h; exact box_spec_empty hP₀ (by omega)
  | succ n ih =>
    intro u v h
    rcases lt_trichotomy u v with huv | rfl | huv
    · set f : ℤ × ℤ → α := fun j ↦ C j.1 j.2
      set A := box u (v - 1)
      set A' := box (u + 1) (v - 1)
      set Bv := (Icc (u + 1) v).image fun a ↦ (a, v)
      obtain ⟨hAi, hAs⟩ := ih u (v - 1) (by omega)
      obtain ⟨hA'i, hA's⟩ := ih (u + 1) (v - 1) (by omega)
      obtain ⟨hBi, hBs⟩ := ih (u + 1) v (by omega)
      have h1 : box (u + 1) v = A' ∪ Bv := by
        ext j; simp only [mem_union, mem_box, A', Bv, mem_image, mem_Icc]
        constructor
        · intro hj
          by_cases hjv : j.2 = v
          · exact Or.inr ⟨j.1, ⟨hj.1, by omega⟩, by rw [← hjv]⟩
          · exact Or.inl ⟨hj.1, hj.2.1, by omega⟩
        · rintro (hj | ⟨a, ha, rfl⟩)
          · exact ⟨hj.1, hj.2.1, by omega⟩
          · exact ⟨ha.1, ha.2, le_rfl⟩
      have h2 : box u v = {(u, v)} ∪ (A ∪ Bv) := by
        ext j; simp only [mem_union, mem_singleton, mem_box, A, Bv, mem_image, mem_Icc]
        constructor
        · intro hj
          by_cases hjv : j.2 = v
          · by_cases hju : j.1 = u
            · exact Or.inl (Prod.ext hju hjv)
            · exact Or.inr (Or.inr ⟨j.1, ⟨by omega, by omega⟩, by rw [← hjv]⟩)
          · exact Or.inr (Or.inl ⟨hj.1, hj.2.1, by omega⟩)
        · rintro (rfl | hj | ⟨a, ha, rfl⟩)
          · exact ⟨le_rfl, huv.le, le_rfl⟩
          · exact ⟨hj.1, hj.2.1, by omega⟩
          · exact ⟨by omega, ha.2, le_rfl⟩
      have hd : Disjoint A' Bv := by
        rw [disjoint_left]
        intro j hjA hjB
        obtain ⟨a, -, rfl⟩ := mem_image.1 hjB
        have := mem_box.1 hjA; dsimp only at this; omega
      have hBsub : Bv ⊆ box (u + 1) v := h1 ▸ subset_union_right
      have hA'sub : A' ⊆ box (u + 1) v := h1 ▸ subset_union_left
      have hBind : Bv.SupIndep f := hBi.subset hBsub
      have hdisj1 : Disjoint (A'.sup f) (Bv.sup f) := hBi.disjoint_sup_sup hA'sub hBsub hd
      have hBle : Bv.sup f ≤ P (u + 1) v := hBs ▸ sup_mono hBsub
      have hPsplit : P (u + 1) v = A'.sup f ⊔ Bv.sup f := by rw [← hBs, h1, sup_union]
      have hdisj2 : Disjoint (A.sup f) (Bv.sup f) := by
        rw [hAs, disjoint_iff, ← inf_eq_right.mpr hBle, ← inf_assoc, hP,
          max_eq_right (by omega : u ≤ u + 1), min_eq_left (by omega : v - 1 ≤ v), ← hA's]
        exact disjoint_iff.mp hdisj1
      have hAB : (A ∪ Bv).SupIndep f := supIndep_union hAi hBind hdisj2
      have hABs : (A ∪ Bv).sup f = S P u v := by
        rw [sup_union, hAs, S, hPsplit, ← sup_assoc, hA's,
          sup_eq_left.mpr (P_mono hP (by omega : u ≤ u + 1) le_rfl)]
      rw [h2]
      refine ⟨supIndep_union (supIndep_singleton _ _) hAB ?_, ?_⟩
      · rw [sup_singleton, hABs]; exact hC₁ u v
      · rw [sup_union, sup_singleton, hABs, hC₂]
    · have hb : box u u = {(u, u)} := by
        ext j; simp only [mem_box, mem_singleton]
        constructor
        · intro hj; exact Prod.ext (by omega) (by omega)
        · rintro rfl; exact ⟨le_rfl, le_rfl, le_rfl⟩
      rw [hb, sup_singleton]
      refine ⟨supIndep_singleton _ _, ?_⟩
      have := hC₂ u u
      rwa [S, hP₀ u (u - 1) (by omega), hP₀ (u + 1) u (by omega), sup_bot_eq, sup_bot_eq] at this
    · exact box_spec_empty hP₀ huv

include hP₀ hP hC₁ hC₂ in
theorem supIndep_box (u v : ℤ) : (box u v).SupIndep (fun j ↦ C j.1 j.2) :=
  (box_spec hP₀ hP hC₁ hC₂ (v + 1 - u).toNat u v (by omega)).1

include hP₀ hP hC₁ hC₂ in
theorem sup_box (u v : ℤ) : (box u v).sup (fun j ↦ C j.1 j.2) = P u v :=
  (box_spec hP₀ hP hC₁ hC₂ (v + 1 - u).toNat u v (by omega)).2

/-! ### Lemma 3: the window sums `D v` -/

/-- `D v = ⨆_{u ∈ [v - L, v]} C u v`. -/
def D (C : ℤ → ℤ → α) (L : ℕ) (v : ℤ) : α := (Icc (v - L) v).sup fun u ↦ C u v

omit [IsModularLattice α] in
include hP hC₂ in
lemma D_le (L : ℕ) (v : ℤ) : D C L v ≤ P (v - L) v :=
  Finset.sup_le fun u hu ↦ (C_le hC₂ u v).trans (P_mono hP (mem_Icc.1 hu).1 le_rfl)

variable {L : ℕ} (hloc : ∀ u v, (L : ℤ) < v - u → P u v ≤ S P u v)

include hP₀ hP hC₁ hC₂ hloc in
lemma P_le_sup_D (c a : ℤ) : P c a ≤ (Icc c a).sup (D C L) := by
  rw [← sup_box hP₀ hP hC₁ hC₂]
  refine Finset.sup_le fun j hj ↦ ?_
  obtain ⟨h1, h2, h3⟩ := mem_box.1 hj
  by_cases hj' : (L : ℤ) < j.2 - j.1
  · rw [C_eq_bot hC₁ hC₂ (hloc _ _ hj')]; exact bot_le
  · exact le_trans (Finset.le_sup (f := fun u ↦ C u j.2) (mem_Icc.2 ⟨by omega, h2⟩))
      (Finset.le_sup (f := D C L) (mem_Icc.2 ⟨by omega, h3⟩))

include hP₀ hP hC₁ hC₂ in
lemma supIndep_D (m M : ℤ) : (Icc m M).SupIndep (D C L) := by
  classical
  intro t ht v hv hvt
  set Bl : ℤ → Finset (ℤ × ℤ) := fun v ↦ (Icc (v - L) v).image fun u ↦ (u, v)
  have hD : ∀ v, D C L v = (Bl v).sup fun j ↦ C j.1 j.2 := fun v ↦ by
    simp only [D, Bl, sup_image]; rfl
  have hsub : ∀ v ∈ Icc m M, Bl v ⊆ box (m - L) M := fun v hv j hj ↦ by
    obtain ⟨u, hu, rfl⟩ := mem_image.1 hj
    rw [mem_Icc] at hu hv
    exact mem_box.2 ⟨by omega, hu.2, hv.2⟩
  rw [hD, show t.sup (D C L) = (t.biUnion Bl).sup fun j ↦ C j.1 j.2 by
    rw [sup_biUnion]; exact sup_congr rfl fun v _ ↦ hD v]
  refine (supIndep_box hP₀ hP hC₁ hC₂ _ _).disjoint_sup_sup (hsub v hv) ?_ ?_
  · intro j hj
    obtain ⟨v', hv', hj⟩ := mem_biUnion.1 hj
    exact hsub v' (ht hv') hj
  · rw [disjoint_left]
    intro j hj hj'
    obtain ⟨v', hv', hj'⟩ := mem_biUnion.1 hj'
    obtain ⟨u, -, rfl⟩ := mem_image.1 hj
    obtain ⟨u', -, h⟩ := mem_image.1 hj'
    rw [Prod.ext_iff] at h
    dsimp only at h
    exact hvt (h.2 ▸ hv')

end Lattice

/-! ### Independence and projections for submodules -/

section Module

variable {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]

lemma exists_subset_Icc (s : Finset ℤ) : ∃ N : ℤ, s ⊆ Icc (-N) N := by
  refine ⟨∑ j ∈ s, |j|, fun j hj ↦ ?_⟩
  have := Finset.single_le_sum (f := fun j : ℤ ↦ |j|) (fun j _ ↦ abs_nonneg j) hj
  rw [mem_Icc]
  exact ⟨by linarith [neg_abs_le j], by linarith [le_abs_self j]⟩

lemma iSupIndep_of_supIndep_Icc {D : ℤ → Submodule R M}
    (h : ∀ m M' : ℤ, (Icc m M').SupIndep D) : iSupIndep D := by
  classical
  rw [iSupIndep_iff_finsetSum_eq_zero_imp_eq_zero]
  intro s x hx hsum i hi
  obtain ⟨N, hs⟩ := exists_subset_Icc s
  have hdisj := h (-N) N ((erase_subset i s).trans hs) (hs hi) (notMem_erase i s)
  have hmem : x i ∈ (s.erase i).sup D := by
    have : x i = -∑ j ∈ s.erase i, x j := by
      rw [← add_sum_erase s x hi] at hsum; exact eq_neg_of_add_eq_zero_left hsum
    rw [this, Finset.sup_eq_iSup]
    exact neg_mem (Submodule.sum_mem_biSup fun j hj ↦ hx j (mem_of_mem_erase hj))
  exact (Submodule.disjoint_def.mp hdisj) _ (hx i hi) hmem

variable [IsSemisimpleModule R M] {D : ℤ → Submodule R M} (hD : iSupIndep D)

/-- A chosen complement of `⨆ v, D v`. -/
noncomputable def compl (D : ℤ → Submodule R M) : Submodule R M :=
  (exists_isCompl (⨆ v, D v)).choose

lemma isCompl_compl (D : ℤ → Submodule R M) : IsCompl (⨆ v, D v) (compl D) :=
  (exists_isCompl (⨆ v, D v)).choose_spec

include hD in
lemma isCompl_D (v : ℤ) : IsCompl (D v) ((⨆ (j) (_ : j ≠ v), D j) ⊔ compl D) := by
  refine Disjoint.isCompl_sup_right_of_isCompl_sup_left (hD v) ?_
  rw [← iSup_split_single]
  exact isCompl_compl D

/-- The projection onto `D v` along all other `D v'` and the complement of `⨆ D`. -/
noncomputable def proj (v : ℤ) : M →ₗ[R] M :=
  (D v).subtype ∘ₗ Submodule.projectionOnto _ _ (isCompl_D hD v)

lemma proj_mem (v : ℤ) (x : M) : proj hD v x ∈ D v := by
  simp [proj]

/-- (F3) -/
lemma proj_of_mem {v : ℤ} {y : M} (hy : y ∈ D v) (v' : ℤ) :
    proj hD v' y = if v' = v then y else 0 := by
  split_ifs with h
  · subst h
    exact congrArg Subtype.val (Submodule.projectionOnto_apply_left (isCompl_D hD v') ⟨y, hy⟩)
  · have : y ∈ (⨆ (j) (_ : j ≠ v'), D j) ⊔ compl D :=
      Submodule.mem_sup_left (Submodule.mem_iSup_of_mem v (Submodule.mem_iSup_of_mem (Ne.symm h) hy))
    simp [proj, Submodule.projectionOnto_apply_of_mem_right _ this]

/-- (F1) and (F2) for `x ∈ ⨆_{v ∈ s} D v`. -/
lemma proj_of_mem_iSup {s : Finset ℤ} {x : M} (hx : x ∈ ⨆ v ∈ s, D v) :
    (∀ v ∉ s, proj hD v x = 0) ∧ x = ∑ v ∈ s, proj hD v x := by
  classical
  obtain ⟨μ, rfl⟩ := (Submodule.mem_iSup_finset_iff_exists_sum D x).1 hx
  have key : ∀ v', proj hD v' (∑ v ∈ s, (μ v : M)) = if v' ∈ s then (μ v' : M) else 0 := by
    intro v'
    rw [map_sum]
    simp_rw [proj_of_mem hD (μ _).2 v']
    rw [Finset.sum_ite_eq]
  refine ⟨fun v hv ↦ by rw [key, ite_eq_right hv], ?_⟩
  exact (Finset.sum_congr rfl fun v hv ↦ by rw [key, ite_eq_left hv]).symm

lemma proj_eq_zero_of_mem_iSup {s : Finset ℤ} {x : M} (hx : x ∈ ⨆ v ∈ s, D v) {v : ℤ}
    (hv : v ∉ s) : proj hD v x = 0 :=
  (proj_of_mem_iSup hD hx).1 v hv

lemma sum_proj_of_mem_iSup {s : Finset ℤ} {x : M} (hx : x ∈ ⨆ v ∈ s, D v) :
    ∑ v ∈ s, proj hD v x = x :=
  (proj_of_mem_iSup hD hx).2.symm

end Module

end HSFormal.LTheory.IntervalDecomp

end

end _Consolidated_001

-- Source: HSFormal.Newman.RelHom
section _Consolidated_002

@[expose] public section

/-!
# N1. Local relative homology `H_i(X | L)` (Newman blueprint, module N1)

Thin wrapper API around TauCeti's relative singular homology, hiding `TopPair`, triples and
excision data behind three notions:

* `relH R X L i = H_i(X, X ∖ L; R)`, an object of `ModuleCat R` (`X : TopCat.{0}`, `L : Set X`);
* `push R f h i : H_i(X | L) ⟶ H_i(Y | L')` for `f : X ⟶ Y` with `f⁻¹ L' ⊆ L`;
* `res R h i = push R (𝟙 X) _ i : H_i(X | L) ⟶ H_i(X | L')` for `L' ⊆ L`.

Main results:
* functoriality: `push_id`, `push_comp`, `push_comp'`, `push_push_apply`, `res_res_apply`,
  `push_res_apply` (naturality of restriction), `push_congr`;
* `isZero_relH_empty : IsZero (relH R X ∅ i)` and `push_eq_zero_of_forall_notMem`;
* **excision** `isIso_push_of_isEmbedding` (for any embedding `f`, `L = f⁻¹ L'` and
  `closure L' ⊆ interior (range f)`), `isIso_push_of_isOpenEmbedding`, and `isIso_pushIncl`
  for the inclusion `pushIncl R O L i : H_i(O | O ∩ L) ⟶ H_i(X | L)` of an open `O ⊇ L`;
* homeomorphism invariance `relHIsoOfHomeomorph`, `isIso_push_of_homeomorph`;
* homotopy invariance `push_eq_of_homotopy`;
* the long exact sequence of the triple `(X, X ∖ L', X ∖ L)`, `L' ⊆ L`, in elementwise form:
  `exists_push_incl_eq_of_res_eq_zero` (exactness at `H_i(X | L)`) and `push_incl_injective`
  (injectivity of `H_i(X ∖ L' | L) ⟶ H_i(X | L)` when `H_{i+1}(X | L') = 0`).

## Deviations from the blueprint

* Coefficients are an arbitrary commutative ring `R : Type` (`coef R = ModuleCat.of R R`) instead
  of `ZMod p`; the application takes `R = ZMod p`. Nothing here needs a field.
* Excision is stated for an arbitrary embedding (`isIso_push_of_isEmbedding`), via TauCeti's
  `TopPair.isIso_singularHomologyMap_of_open_cover`; this removes all "subtype of subtype"
  plumbing: GL (N2) excises along `X ∖ L₁ ⟶ X ∖ (L₁ ∩ L₂)` directly.
* The triple wrappers use the triple `TopTriple.of (X ∖ L ⟶ X ∖ L') (X ∖ L' ⟶ X)`; its outer
  and total pairs are *definitionally* the pairs of `relH R X L'` and `relH R X L` (so `res` is
  definitionally the triple map `totalToOuter`), and only the inner pair needs the explicit pair
  isomorphism `complInnerHom`.
* Practical note: proofs mixing `ConcreteCategory.hom` and membership in preimages are fragile
  under `rw` (motives fail to typecheck at `implicit` transparency); use the `*_apply` lemmas in
  term mode (`.trans`) with explicit arguments, as in `HSFormal.Newman.eq_zero_of_res_eq_zero`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open CategoryTheory Limits Topology

namespace HSFormal.Newman

variable (R : Type) [CommRing R]

/-- The coefficient object `R` of `ModuleCat R`. -/
abbrev coef : ModuleCat.{0} R := ModuleCat.of R R

/-- `relH R X L i = H_i(X, X ∖ L; R)`. -/
noncomputable abbrev relH (X : TopCat.{0}) (L : Set X) (i : ℕ) : ModuleCat.{0} R :=
  (TopPair.ofSubset (X := X) Lᶜ).singularHomology (coef R) i

lemma mapsTo_compl_of {X Y : TopCat.{0}} (f : X ⟶ Y) {L : Set X} {L' : Set Y}
    (h : ∀ x, f x ∈ L' → x ∈ L) : Set.MapsTo f Lᶜ L'ᶜ :=
  fun x hx hfx => hx (h x hfx)

/-- The map `H_i(X | L) ⟶ H_i(Y | L')` induced by `f` when `f⁻¹ L' ⊆ L`. -/
noncomputable def push {X Y : TopCat.{0}} (f : X ⟶ Y) {L : Set X} {L' : Set Y}
    (h : ∀ x, f x ∈ L' → x ∈ L) (i : ℕ) : relH R X L i ⟶ relH R Y L' i :=
  TopPair.singularHomologyMap (TopPair.ofSubsetMap f (mapsTo_compl_of f h)) (coef R) i

/-- Restriction `H_i(X | L) ⟶ H_i(X | L')` for `L' ⊆ L`. -/
noncomputable abbrev res {X : TopCat.{0}} {L L' : Set X} (h : L' ⊆ L) (i : ℕ) :
    relH R X L i ⟶ relH R X L' i :=
  push R (𝟙 X) (fun _ hx => h hx) i

section Functoriality

variable {R} {X Y Z : TopCat.{0}}

/-- `push` only depends on the underlying function of `f`. -/
lemma push_congr {f g : X ⟶ Y} (hfg : f = g) {L : Set X} {L' : Set Y}
    (hf : ∀ x, f x ∈ L' → x ∈ L) (hg : ∀ x, g x ∈ L' → x ∈ L) (i : ℕ) :
    push R f hf i = push R g hg i := by
  subst hfg; rfl

@[simp]
lemma push_id {L : Set X} (h : ∀ x, (𝟙 X : X ⟶ X) x ∈ L → x ∈ L) (i : ℕ) :
    push R (𝟙 X) h i = 𝟙 _ := by
  unfold push
  rw [TopPair.ofSubsetMap_id]
  exact TopPair.singularHomologyMap_id _ _ _

lemma push_comp (f : X ⟶ Y) (g : Y ⟶ Z) {L : Set X} {L' : Set Y} {L'' : Set Z}
    (hf : ∀ x, f x ∈ L' → x ∈ L) (hg : ∀ y, g y ∈ L'' → y ∈ L')
    (hfg : ∀ x, (f ≫ g) x ∈ L'' → x ∈ L) (i : ℕ) :
    push R f hf i ≫ push R g hg i = push R (f ≫ g) hfg i := by
  unfold push
  rw [TopPair.ofSubsetMap_comp f g (mapsTo_compl_of f hf) (mapsTo_compl_of g hg)]
  exact (TopPair.singularHomologyMap_comp _ _ _ _).symm

/-- Composition of `push`es, for any factorisation `k = f ≫ g`. -/
lemma push_comp' (f : X ⟶ Y) (g : Y ⟶ Z) (k : X ⟶ Z) (hk : f ≫ g = k) {L : Set X} {L' : Set Y}
    {L'' : Set Z} (hf : ∀ x, f x ∈ L' → x ∈ L) (hg : ∀ y, g y ∈ L'' → y ∈ L')
    (hk' : ∀ x, k x ∈ L'' → x ∈ L) (i : ℕ) :
    push R f hf i ≫ push R g hg i = push R k hk' i := by
  subst hk; exact push_comp f g hf hg hk' i

lemma push_push_apply (f : X ⟶ Y) (g : Y ⟶ Z) (k : X ⟶ Z) (hk : f ≫ g = k) {L : Set X}
    {L' : Set Y} {L'' : Set Z} (hf : ∀ x, f x ∈ L' → x ∈ L) (hg : ∀ y, g y ∈ L'' → y ∈ L')
    (hk' : ∀ x, k x ∈ L'' → x ∈ L) (i : ℕ) (a : relH R X L i) :
    push R g hg i (push R f hf i a) = push R k hk' i a := by
  rw [← push_comp' f g k hk hf hg hk' i]; rfl

@[simp]
lemma res_self {L : Set X} (i : ℕ) : res R (subset_refl L) i = 𝟙 _ := push_id _ i

lemma res_res {L L' L'' : Set X} (h : L' ⊆ L) (h' : L'' ⊆ L') (i : ℕ) :
    res R h i ≫ res R h' i = res R (h'.trans h) i :=
  push_comp' _ _ _ (Category.id_comp _) _ _ _ i

lemma res_res_apply {L L' L'' : Set X} (h : L' ⊆ L) (h' : L'' ⊆ L') (i : ℕ) (a : relH R X L i) :
    res R h' i (res R h i a) = res R (h'.trans h) i a := by
  rw [← res_res h h' i]; rfl

/-- Naturality of restriction: `res ∘ push = push ∘ res`. -/
lemma push_res_apply (f : X ⟶ Y) {L₁ L₂ : Set X} {L₁' L₂' : Set Y} (h : L₂ ⊆ L₁)
    (h' : L₂' ⊆ L₁') (hf₁ : ∀ x, f x ∈ L₁' → x ∈ L₁) (hf₂ : ∀ x, f x ∈ L₂' → x ∈ L₂) (i : ℕ)
    (a : relH R X L₁ i) :
    res R h' i (push R f hf₁ i a) = push R f hf₂ i (res R h i a) := by
  rw [push_push_apply f (𝟙 Y) f (Category.comp_id f) hf₁ _ (fun x hx => h (hf₂ x hx)),
    push_push_apply (𝟙 X) f f (Category.id_comp f) _ hf₂ (fun x hx => h (hf₂ x hx))]

end Functoriality

section Zero

variable {R} {X Y : TopCat.{0}}

/-- `H_i(X | ∅) = H_i(X, X) = 0`. -/
lemma isZero_relH_empty (X : TopCat.{0}) (i : ℕ) : IsZero (relH R X ∅ i) := by
  let P := TopPair.ofSubset (X := X) (∅ : Set X)ᶜ
  have hP : IsIso P.map := TopCat.isIso_of_bijective_of_isOpenMap _
    ⟨Subtype.val_injective, fun x => ⟨⟨x, Set.notMem_empty x⟩, rfl⟩⟩
    (show IsOpenMap (Subtype.val : ((∅ : Set X)ᶜ : Set X) → X) from
      isClosed_empty.isOpen_compl.isOpenMap_subtypeVal)
  have h1 : IsIso (TopCat.toSSet.map P.map) := Functor.map_isIso _ _
  have h1' : IsIso (TopPair.toSSetPair.obj P).hom := h1
  have h2 : IsIso (SSet.chainComplexMap (TopPair.toSSetPair.obj P).hom (coef R)) :=
    Functor.map_isIso _ _
  have hK := CokernelCofork.IsColimit.isZero_of_epi
    (P.isColimitCokernelCoforkSingularChainComplex (coef R))
  exact (HomologicalComplex.homologyFunctor _ _ i).map_isZero hK

/-- A map of pairs `(X, X ∖ L) ⟶ (Y, Y ∖ L')` whose image misses `L'` induces `0`: it factors
through `H_i(X | ∅) = 0`. -/
lemma push_eq_zero_of_forall_notMem {f : X ⟶ Y} {L : Set X} {L' : Set Y}
    (h : ∀ x, f x ∈ L' → x ∈ L) (hf : ∀ x, f x ∉ L') (i : ℕ) : push R f h i = 0 := by
  rw [← push_comp' (𝟙 X) f f (Category.id_comp f) (L' := (∅ : Set X)) (fun _ hx => hx.elim)
    (fun x hx => (hf x hx).elim) h i]
  rw [(isZero_relH_empty (R := R) X i).eq_of_tgt
    (push R (𝟙 X) (L := L) (L' := ∅) (fun _ hx => hx.elim) i) 0, zero_comp]

end Zero

section Excision

variable {R} {X Y : TopCat.{0}}

/-- **Excision** for `push`. Let `f : X ⟶ Y` be an embedding, `L = f⁻¹ L'`, and suppose the
closure of `L'` lies in the interior of the range of `f`. Then `push f` is an isomorphism
`H_i(X | L) ≅ H_i(Y | L')`. -/
theorem isIso_push_of_isEmbedding {f : X ⟶ Y} (hf : IsEmbedding f) {L : Set X} {L' : Set Y}
    (h : ∀ x, f x ∈ L' → x ∈ L) (h' : ∀ x ∈ L, f x ∈ L')
    (hcl : closure L' ⊆ interior (Set.range f)) (i : ℕ) : IsIso (push R f h i) := by
  refine TopPair.isIso_singularHomologyMap_of_open_cover (coef R)
    (TopPair.ofSubsetMap f (mapsTo_compl_of f h)) hf ?_
    (fun b : Bool => bif b then interior (Set.range f) else (closure L')ᶜ)
    (fun b => by cases b <;> [exact isClosed_closure.isOpen_compl; exact isOpen_interior]) ?_ ?_ i
  · rintro x ⟨⟨y, hy⟩, hxy⟩
    refine ⟨⟨x, fun hx => hy ?_⟩, rfl⟩
    have : y = f x := hxy
    exact this ▸ h' x hx
  · ext y
    simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
    by_cases hy : y ∈ closure L'
    · exact ⟨true, hcl hy⟩
    · exact ⟨false, hy⟩
  · intro b
    cases b
    · left
      rintro y hy
      exact ⟨⟨y, fun hy' => hy (subset_closure hy')⟩, rfl⟩
    · right
      exact interior_subset

/-- **Excision** for an open embedding and a closed `L'` inside its range. -/
theorem isIso_push_of_isOpenEmbedding {f : X ⟶ Y} (hf : IsOpenEmbedding f) {L : Set X}
    {L' : Set Y} (h : ∀ x, f x ∈ L' → x ∈ L) (h' : ∀ x ∈ L, f x ∈ L') (hL' : IsClosed L')
    (hsub : L' ⊆ Set.range f) (i : ℕ) : IsIso (push R f h i) :=
  isIso_push_of_isEmbedding hf.isEmbedding h h'
    (by rw [hL'.closure_eq, hf.isOpen_range.interior_eq]; exact hsub) i

/-- The inclusion of an open subspace, as a morphism of `TopCat`. -/
abbrev incl {X : TopCat.{0}} (O : Set X) : TopCat.of O ⟶ X :=
  TopCat.ofHom ⟨Subtype.val, continuous_subtypeVal⟩

lemma isOpenEmbedding_incl {O : Set X} (hO : IsOpen O) : IsOpenEmbedding (incl O) :=
  hO.isOpenEmbedding_subtypeVal

variable (R) in
/-- The map `H_i(O | O ∩ L) ⟶ H_i(X | L)` induced by the inclusion of a subspace `O`. -/
noncomputable abbrev pushIncl (O L : Set X) (i : ℕ) :
    relH R (TopCat.of O) (Subtype.val ⁻¹' L) i ⟶ relH R X L i :=
  push R (incl O) (L := Subtype.val ⁻¹' L) (L' := L)
    (fun _ hx => (hx : _ ∈ Subtype.val ⁻¹' L)) i

/-- **Excision** for an open subset `O ⊇ L` with `L` closed: `H_i(O | L) ≅ H_i(X | L)`. -/
theorem isIso_pushIncl {O : Set X} (hO : IsOpen O) {L : Set X} (hL : IsClosed L)
    (hLO : L ⊆ O) (i : ℕ) : IsIso (pushIncl R O L i) :=
  isIso_push_of_isOpenEmbedding (isOpenEmbedding_incl hO) _ (fun _ h => h) hL
    (fun x hx => ⟨⟨x, hLO hx⟩, rfl⟩) i

end Excision

section Homeomorph

variable {R} {X Y : TopCat.{0}}

/-- A homeomorphism `e` with `e⁻¹ L' = L` induces `H_i(X | L) ≅ H_i(Y | L')`. -/
noncomputable def relHIsoOfHomeomorph (e : X ≃ₜ Y) {L : Set X} {L' : Set Y}
    (hL : ∀ x, e x ∈ L' ↔ x ∈ L) (i : ℕ) : relH R X L i ≅ relH R Y L' i where
  hom := push R (TopCat.ofHom ⟨e, e.continuous⟩) (fun x hx => (hL x).1 hx) i
  inv := push R (TopCat.ofHom ⟨e.symm, e.symm.continuous⟩)
    (fun y hy => by simpa using (hL (e.symm y)).2 hy) i
  hom_inv_id := by
    rw [push_comp' _ _ (𝟙 X) (by ext x; simp) _ _ (fun _ hx => hx)]; exact push_id _ i
  inv_hom_id := by
    rw [push_comp' _ _ (𝟙 Y) (by ext x; simp) _ _ (fun _ hx => hx)]; exact push_id _ i

lemma relHIsoOfHomeomorph_hom (e : X ≃ₜ Y) {L : Set X} {L' : Set Y}
    (hL : ∀ x, e x ∈ L' ↔ x ∈ L) (i : ℕ) :
    (relHIsoOfHomeomorph (R := R) e hL i).hom =
      push R (TopCat.ofHom ⟨e, e.continuous⟩) (fun x hx => (hL x).1 hx) i := rfl

/-- `push` along a homeomorphism with `e⁻¹ L' = L` is an isomorphism. -/
lemma isIso_push_of_homeomorph {f : X ⟶ Y} (e : X ≃ₜ Y) (hfe : ∀ x, f x = e x) {L : Set X}
    {L' : Set Y} (h : ∀ x, f x ∈ L' → x ∈ L) (h' : ∀ x ∈ L, f x ∈ L') (i : ℕ) :
    IsIso (push R f h i) := by
  have hf : f = TopCat.ofHom ⟨e, e.continuous⟩ := by ext x; exact hfe x
  have hL : ∀ x, e x ∈ L' ↔ x ∈ L := fun x => by
    rw [← hfe]; exact ⟨h x, h' x⟩
  rw [push_congr hf h (fun x hx => (hL x).1 hx)]
  exact (relHIsoOfHomeomorph e hL i).isIso_hom

end Homeomorph

section Homotopy

variable {R} {X Y : TopCat.{0}}

/-- **Homotopy invariance** for `push`: maps joined by a homotopy `F` with `F_t⁻¹ L' ⊆ L` for
all `t` induce the same map `H_i(X | L) ⟶ H_i(Y | L')`. -/
theorem push_eq_of_homotopy {f g : X ⟶ Y} (F : f.hom.Homotopy g.hom) {L : Set X} {L' : Set Y}
    (hF : ∀ t x, F (t, x) ∈ L' → x ∈ L) (hf : ∀ x, f x ∈ L' → x ∈ L)
    (hg : ∀ x, g x ∈ L' → x ∈ L) (i : ℕ) : push R f hf i = push R g hg i :=
  TopPair.Homotopy.congr_singularHomologyMap
    (TopPair.ofSubsetHomotopy (B := Lᶜ) (B' := L'ᶜ) F fun t x hx hFx => hx (hF t x hFx))
    (coef R) i

end Homotopy

section Triple

/-! ### The long exact sequence of the triple `(X, X ∖ L', X ∖ L)`, for `L' ⊆ L`

Its outer and total pairs are, definitionally, the pairs of `relH R X L'` and `relH R X L`; its
inner pair `(X ∖ L', X ∖ L)` is identified with the pair of `relH R (X ∖ L') (X ∖ L' ∩ L)` by the
pair isomorphism `complInnerHom`. -/

variable {R : Type} [CommRing R] {X : TopCat.{0}}

noncomputable abbrev complTriple {L L' : Set X} (h : L' ⊆ L) : TauCeti.TopTriple.{0} :=
  TauCeti.TopTriple.of (B := TopCat.of ↥Lᶜ) (A := TopCat.of ↥L'ᶜ) (X := X)
    (TopCat.ofHom (ContinuousMap.inclusion (Set.compl_subset_compl.2 h))) (incl L'ᶜ)
    (IsEmbedding.inclusion (Set.compl_subset_compl.2 h)) IsEmbedding.subtypeVal

/-- The pair map `(X ∖ L', (X ∖ L') ∖ L) ⟶ (X ∖ L', X ∖ L)` -/
noncomputable def complInnerHom {L L' : Set X} (h : L' ⊆ L) :
    TopPair.ofSubset (X := TopCat.of ↥L'ᶜ) (Subtype.val ⁻¹' L)ᶜ ⟶
      TauCeti.TopTriple.innerPair.obj (complTriple h) :=
  TopPair.ofHom (𝟙 _) (TopCat.ofHom ⟨fun y => ⟨y.1.1, y.2⟩, by fun_prop⟩) (by ext; rfl)

instance isIso_complInnerHom {L L' : Set X} (h : L' ⊆ L) : IsIso (complInnerHom h) := by
  have : IsIso (TopPair.Hom.fst (complInnerHom h)) := inferInstanceAs (IsIso (𝟙 _))
  refine TopPair.isIso_of_isIso_fst_of_surjective_snd _ ?_
  rintro ⟨y, hy⟩
  exact ⟨⟨⟨y, fun hy' => hy (h hy')⟩, hy⟩, rfl⟩

lemma complInnerHom_comp_innerToTotal {L L' : Set X} (h : L' ⊆ L) :
    complInnerHom h ≫ TauCeti.TopTriple.innerToTotal.app (complTriple h) =
      TopPair.ofSubsetMap (incl L'ᶜ) (mapsTo_compl_of (incl L'ᶜ) (L := Subtype.val ⁻¹' L)
        (L' := L) fun _ hx => (hx : _ ∈ Subtype.val ⁻¹' L)) := by
  ext : 2 <;> rfl

lemma pushIncl_eq {L L' : Set X} (h : L' ⊆ L) (i : ℕ) :
    pushIncl R L'ᶜ L i =
      TopPair.singularHomologyMap (complInnerHom h) (coef R) i ≫
        TopPair.singularHomologyMap (TauCeti.TopTriple.innerToTotal.app (complTriple h)) (coef R) i := by
  rw [← TopPair.singularHomologyMap_comp, complInnerHom_comp_innerToTotal]; rfl

theorem exists_push_incl_eq_of_res_eq_zero {L L' : Set X} (h : L' ⊆ L) {i : ℕ}
    (α : relH R X L i) (hα : res R h i α = 0) :
    ∃ β : relH R (TopCat.of ↥L'ᶜ) (Subtype.val ⁻¹' L) i,
      pushIncl R L'ᶜ L i β = α := by
  have hex := TauCeti.TopTriple.singularHomology_exact_total (complTriple h) (coef R) i
  obtain ⟨y, hy⟩ := (ShortComplex.moduleCat_exact_iff _).1 hex α hα
  set f := TopPair.singularHomologyMap (complInnerHom h) (coef R) i
  set g := TopPair.singularHomologyMap (TauCeti.TopTriple.innerToTotal.app (complTriple h))
    (coef R) i
  have hinv : f (inv f y) = y := by
    rw [← ConcreteCategory.comp_apply, IsIso.inv_hom_id, ConcreteCategory.id_apply]
  refine ⟨inv f y, (ConcreteCategory.congr_hom (pushIncl_eq h i) _).trans ?_⟩
  change g (f (inv f y)) = α
  rw [hinv]
  exact hy

theorem push_incl_injective {L L' : Set X} (h : L' ⊆ L) {i : ℕ}
    (hZ : IsZero (relH R X L' (i + 1))) :
    Function.Injective (pushIncl R L'ᶜ L i) := by
  have hex := TauCeti.TopTriple.singularHomology_exact_inner (complTriple h) (coef R) (i + 1) i
  have hm : Mono (TopPair.singularHomologyMap
      (TauCeti.TopTriple.innerToTotal.app (complTriple h)) (coef R) i) :=
    hex.mono_g (hZ.eq_of_src _ _)
  have hg := (ModuleCat.mono_iff_injective _).1 hm
  have hf := (ModuleCat.mono_iff_injective
    (TopPair.singularHomologyMap (complInnerHom h) (coef R) i)).1 inferInstance
  intro a b hab
  have e := fun z => ConcreteCategory.congr_hom (pushIncl_eq (R := R) h i) z
  rw [e a, e b] at hab
  exact hf (hg hab)

end Triple

end HSFormal.Newman

end

end _Consolidated_002

-- Source: HSFormal.Statement
section _Consolidated_003

@[expose] public section

/-!
# The Hilbert–Smith statement and the external inputs of Section 12

This file fixes the precise `Prop`-valued statements used at the top of the formalization of
`fullHS_final.md`.

* `HSFormal.HilbertSmith` and `HSFormal.HilbertSmithWithBoundary` are the consequence stated in
  Section 1 (L21) for manifolds without, respectively with, boundary.
* `HSFormal.PadicExclusion` and `HSFormal.PadicExclusionWithBoundary` are the proposed p-adic
  exclusion (L21).
* `HSFormal.NSSIsLie`, `HSFormal.CompactNonLieContainsPadic` and `HSFormal.UniformNewman` are the
  published transformation-group inputs of Section 1, item 4 (L37), each stated within (and if
  anything inside) its published range. They are used as explicit hypotheses, never as axioms.

Conventions (L15): actions are jointly continuous (`ContinuousSMul`/`ContinuousVAdd`), effective
means faithful (`FaithfulSMul`/`FaithfulVAdd`), and manifolds are Hausdorff, second countable,
connected and finite-dimensional. A topological manifold of dimension `n` without boundary is a
`ChartedSpace (EuclideanSpace ℝ (Fin n))` over the given topology (no smoothness is assumed).
All spaces and groups live in `Type`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open scoped Manifold ContDiff Topology

namespace HSFormal

/-- `G` is a Lie group: for some `d`, the *given* topology of `G` carries a charted-space structure
modelled on `ℝ^d` that makes `G` a `C^∞` Lie group. (`LieGroup` extends `IsManifold`, so the atlas
is smoothly compatible.) Since the charts are partial homeomorphisms for the existing topology, the
Lie structure induces the original topology. -/
def IsLieGroup (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∃ (d : ℕ) (_ : ChartedSpace (EuclideanSpace ℝ (Fin d)) G),
    LieGroup 𝓘(ℝ, EuclideanSpace ℝ (Fin d)) ∞ G

/-- No small subgroups: some neighbourhood of the identity contains no nontrivial subgroup. -/
def NoSmallSubgroups (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∃ W ∈ 𝓝 (1 : G), ∀ S : Subgroup G, (S : Set G) ⊆ W → S = ⊥

/-- **Hilbert–Smith conjecture** (boundaryless form, L21): a second-countable locally compact
Hausdorff group acting continuously and effectively on a connected (Hausdorff, second-countable)
topological manifold without boundary is a Lie group. -/
def HilbertSmith : Prop :=
  ∀ (n : ℕ) (M : Type) [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [ConnectedSpace M]
    (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
    [T2Space G] [SecondCountableTopology G] [MulAction G M] [ContinuousSMul G M]
    [FaithfulSMul G M], IsLieGroup G

/-- **Hilbert–Smith conjecture** for manifolds with boundary of dimension `n + 1 ≥ 1`, modelled on
the closed half-space. (Boundaryless manifolds of dimension `n + 1` also admit such charts; the
connected manifolds of dimension `0` are points and are covered by `HilbertSmith`.) -/
def HilbertSmithWithBoundary : Prop :=
  ∀ (n : ℕ) (M : Type) [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
    [ChartedSpace (EuclideanHalfSpace (n + 1)) M] [ConnectedSpace M]
    (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
    [T2Space G] [SecondCountableTopology G] [MulAction G M] [ContinuousSMul G M]
    [FaithfulSMul G M], IsLieGroup G

/-- **p-adic exclusion** (proposed theorem, L21, boundaryless form): for every prime `p`, no
jointly continuous action of `ℤ_[p]` on a connected manifold without boundary is effective. -/
def PadicExclusion : Prop :=
  ∀ (p : ℕ) [Fact p.Prime] (n : ℕ) (M : Type) [TopologicalSpace M] [T2Space M]
    [SecondCountableTopology M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [ConnectedSpace M]
    [AddAction ℤ_[p] M] [ContinuousVAdd ℤ_[p] M], ¬ FaithfulVAdd ℤ_[p] M

/-- **p-adic exclusion** for manifolds with boundary of dimension `n + 1 ≥ 1`. -/
def PadicExclusionWithBoundary : Prop :=
  ∀ (p : ℕ) [Fact p.Prime] (n : ℕ) (M : Type) [TopologicalSpace M] [T2Space M]
    [SecondCountableTopology M] [ChartedSpace (EuclideanHalfSpace (n + 1)) M] [ConnectedSpace M]
    [AddAction ℤ_[p] M] [ContinuousVAdd ℤ_[p] M], ¬ FaithfulVAdd ℤ_[p] M

/-! ### Published inputs (Section 1, item 4) -/

/-- **[Gol10, §8]** (Gleason–Yamabe, Montgomery–Zippin): a locally compact Hausdorff group with no
small subgroups is a Lie group in its original topology. Second countability of `G` is added as a
(redundant for the published theorem) hypothesis; it holds in the only application. -/
def NSSIsLie : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
    [T2Space G] [SecondCountableTopology G], NoSmallSubgroups G → IsLieGroup G

/-- **[Lee97, Thm 3.1]**: a compact (Hausdorff) group acting continuously and effectively on a
connected manifold without boundary, and not a Lie group, contains a topological subgroup
isomorphic to `ℤ_[p]` for some prime `p`. Since `ℤ_[p]` is compact and `C` is Hausdorff, a
continuous injective homomorphism is the same as a closed topological embedding. Second
countability of `C` (automatic for a compact group acting effectively on a second-countable
manifold) is added as a hypothesis. -/
def CompactNonLieContainsPadic : Prop :=
  ∀ (n : ℕ) (M : Type) [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [ConnectedSpace M]
    (C : Type) [Group C] [TopologicalSpace C] [IsTopologicalGroup C] [CompactSpace C]
    [T2Space C] [SecondCountableTopology C] [MulAction C M] [ContinuousSMul C M]
    [FaithfulSMul C M], ¬ IsLieGroup C →
    ∃ (p : ℕ) (_ : Fact p.Prime) (ι : Multiplicative ℤ_[p] →* C),
      Continuous ι ∧ Function.Injective ι

/-- **[Pa18, Theorem (Newman)]**, uniform Newman theorem: for a nonempty open subset `U` of a
connected manifold `M` without boundary with a compatible metric, there is `ε > 0` such that every
compact Lie group acting on `M` with displacement `< ε` on `U` acts trivially. Pardon's statement
uses `≤ ε` and arbitrary (not necessarily effective) actions; this version additionally assumes
the action effective and the group second countable, so it is a special case. -/
def UniformNewman : Prop :=
  ∀ (n : ℕ) (M : Type) [MetricSpace M] [SecondCountableTopology M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [ConnectedSpace M] (U : Set M),
    IsOpen U → U.Nonempty →
    ∃ ε > 0, ∀ (C : Type) [Group C] [TopologicalSpace C] [IsTopologicalGroup C]
      [CompactSpace C] [T2Space C] [SecondCountableTopology C] [MulAction C M]
      [ContinuousSMul C M] [FaithfulSMul C M], IsLieGroup C →
      (∀ c : C, ∀ x ∈ U, dist (c • x) x < ε) → ∀ (c : C) (x : M), c • x = x

end HSFormal

end

end _Consolidated_003
