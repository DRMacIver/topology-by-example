/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5ClosedCoreObstruction
public import TopologyByExample.Theorems.MillerWideConnected
public import Mathlib.Topology.UrysohnsLemma

/-!
# Exact-restoration closed cells, widely connected two-core reduction, and dispersion fibers

This module formalizes three structural results on the impossibility route for
Polish biconnected spaces without a dispersion point:

1. **Exact-restoration closed cells (`ExactRestoration.isPreconnected_clopen_union_large` and
   `ExactRestoration.closure_clopen_proper_connected`):**
   If a Polish biconnected space `Z` has a closed countable dispersion set `E`
   and a free ultrafilter `U` on `E` satisfying exact restoration (`Eᶜ ∪ A` is
   connected without a dispersion point for `A ∈ U`, and totally disconnected for
   `A ∉ U`), then for every nonempty proper clopen subset `H` of `Eᶜ`, its
   boundary support `S_H = closure H ∩ closure (Eᶜ \ H)` belongs to `U`, every
   `U`-large `H ∪ A` (`A ⊆ E ∩ closure H`) is connected and dispersion-free,
   `closure H` is a proper closed nondegenerate connected dispersion-free
   subspace of `Z`, and `Clop(Eᶜ)` has no countable algebraic π-base
   (`ExactRestoration.no_countable_clopen_piBase`).
2. **Widely connected two-closed-cores reduction:**
   Every nontrivial Polish widely connected biconnected space (`WidelyConnectedSpace`)
   has a co-countable connected Polish subspace (still widely connected and
   dispersion-free) with two disjoint closed countable dispersion sets
   (`exists_cocountable_widelyConnected_two_closed_cores`). In particular, the
   ultrafilter branch of `Conj5Restoration` is eliminated unconditionally in the
   widely connected case.
3. **Continuum of disjoint closed totally disconnected dispersion sets
   (`exists_continuous_unitInterval_fibers_dispersion_of_two_closed_cores`):**
   Any normal space with two disjoint closed dispersion sets admits a
   continuous map `f : Y → ℝ` into `[0, 1]` mapping every nondegenerate connected
   subset onto `[0, 1]`, so every fiber `f ⁻¹' {t}` (`t ∈ [0, 1]`) is a closed
   totally disconnected dispersion set and every proper closed subinterval
   preimage is totally disconnected.

This file was written by Gemini (Google's AI model) via Antigravity working
under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter
open TopologyByExample.Conj5Restoration
open TopologyByExample.Conj5ClosedCoreObstruction

namespace TopologyByExample.Conj5WidelyConnectedTwoClosedCores

variable {X : Type*} [TopologicalSpace X]

/-- A free ultrafilter on a countable type has no countable cofinal base. -/
theorem not_exists_countable_base_of_free_ultrafilter {α : Type*}
    {U : Ultrafilter α} (hfree : (U : Filter α) ≤ Filter.cofinite) :
    ¬∃ ℬ : Set (Set α), ℬ.Countable ∧ (∀ B ∈ ℬ, B ∈ U) ∧
      ∀ A ∈ U, ∃ B ∈ ℬ, B ⊆ A := by
  classical
  rintro ⟨ℬ, hℬc, hℬU, hℬcof⟩
  have hℬne : ℬ.Nonempty := by
    obtain ⟨B, hBℬ, _⟩ := hℬcof Set.univ Filter.univ_mem
    exact ⟨B, hBℬ⟩
  obtain ⟨e, he⟩ := hℬc.exists_eq_range hℬne
  let F : ℕ → Set α := fun n ↦ ⋂ k ≤ n, e k
  have hFU : ∀ n, F n ∈ U := fun n ↦ by
    refine (Filter.biInter_mem (finite_le_nat n)).mpr fun k _ ↦ ?_
    exact hℬU (e k) (he ▸ mem_range_self k)
  have hFinf : ∀ n, (F n).Infinite := fun n hf ↦
    (Ultrafilter.compl_mem_iff_notMem.mp (hfree hf.compl_mem_cofinite)) (hFU n)
  let pick : ℕ → List (α × α) := Nat.rec [] fun n prev ↦
    let used : Set α := {z | ∃ p ∈ prev, z = p.1 ∨ z = p.2}
    have hused_fin : used.Finite := by
      have hsub : used ⊆ ((prev.map Prod.fst).toFinset : Set α) ∪
          ((prev.map Prod.snd).toFinset : Set α) := by
        rintro z ⟨p, hp, rfl | rfl⟩
        · exact Or.inl (Finset.mem_coe.mpr (List.mem_toFinset.mpr (List.mem_map.mpr ⟨p, hp, rfl⟩)))
        · exact Or.inr (Finset.mem_coe.mpr (List.mem_toFinset.mpr (List.mem_map.mpr ⟨p, hp, rfl⟩)))
      exact ((Finset.finite_toSet _).union (Finset.finite_toSet _)).subset hsub
    let a : α := ((hFinf n).sdiff hused_fin).nonempty.some
    let b : α := ((hFinf n).sdiff (hused_fin.insert a)).nonempty.some
    (a, b) :: prev
  have hspec : ∀ n : ℕ,
      (∀ p ∈ pick n, ∀ q ∈ pick n, p.1 ≠ q.2) ∧
      (∀ k < n, ∃ p ∈ pick n, p.1 ∈ F k ∧ p.2 ∈ F k) := by
    intro n
    induction n with
    | zero => simp [pick]
    | succ n ih =>
      obtain ⟨ih1, ih2⟩ := ih
      let prev := pick n
      let used : Set α := {z | ∃ p ∈ prev, z = p.1 ∨ z = p.2}
      have hused_fin : used.Finite := by
        have hsub : used ⊆ ((prev.map Prod.fst).toFinset : Set α) ∪
            ((prev.map Prod.snd).toFinset : Set α) := by
          rintro z ⟨p, hp, rfl | rfl⟩
          · exact Or.inl
              (Finset.mem_coe.mpr (List.mem_toFinset.mpr (List.mem_map.mpr ⟨p, hp, rfl⟩)))
          · exact Or.inr
              (Finset.mem_coe.mpr (List.mem_toFinset.mpr (List.mem_map.mpr ⟨p, hp, rfl⟩)))
        exact ((Finset.finite_toSet _).union (Finset.finite_toSet _)).subset hsub
      let a : α := ((hFinf n).sdiff hused_fin).nonempty.some
      let b : α := ((hFinf n).sdiff (hused_fin.insert a)).nonempty.some
      have ha : a ∈ F n \ used := ((hFinf n).sdiff hused_fin).nonempty.some_mem
      have hb : b ∈ F n \ insert a used := ((hFinf n).sdiff (hused_fin.insert a)).nonempty.some_mem
      have hab : a ≠ b := fun h ↦ hb.2 (Or.inl h.symm)
      change (∀ p ∈ (a, b) :: prev, ∀ q ∈ (a, b) :: prev, p.1 ≠ q.2) ∧
        (∀ k < n + 1, ∃ p ∈ (a, b) :: prev, p.1 ∈ F k ∧ p.2 ∈ F k)
      refine ⟨?_, ?_⟩
      · intro p hp q hq
        rcases List.mem_cons.mp hp with rfl | hp' <;>
        rcases List.mem_cons.mp hq with rfl | hq'
        · exact hab
        · exact fun h ↦ ha.2 ⟨q, hq', Or.inr h⟩
        · exact fun h ↦ hb.2 (Or.inr ⟨p, hp', Or.inl h.symm⟩)
        · exact ih1 p hp' q hq'
      · intro k hk
        rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hlt | rfl
        · obtain ⟨p, hp, h1, h2⟩ := ih2 k hlt
          exact ⟨p, List.mem_cons_of_mem _ hp, h1, h2⟩
        · exact ⟨(a, b), List.mem_cons_self, ha.1, hb.1⟩
  have hmono : ∀ {m n : ℕ}, m ≤ n → ∀ p ∈ pick m, p ∈ pick n := by
    intro m n hmn p hp
    induction hmn with
    | refl => exact hp
    | step _ ih => exact List.mem_cons_of_mem _ ih
  let A : Set α := ⋃ n : ℕ, {x | ∃ p ∈ pick n, x = p.1}
  let B : Set α := ⋃ n : ℕ, {x | ∃ p ∈ pick n, x = p.2}
  have hdisj : Disjoint A B := by
    rw [disjoint_left]
    intro x hxA hxB
    obtain ⟨m, p, hp, rfl⟩ := by simpa only [A, mem_iUnion, mem_ofPred_eq] using hxA
    obtain ⟨n, q, hq, heq⟩ := by simpa only [B, mem_iUnion, mem_ofPred_eq] using hxB
    exact (hspec (max m n)).1 p (hmono (le_max_left m n) p hp)
      q (hmono (le_max_right m n) q hq) heq
  rcases Ultrafilter.mem_or_compl_mem U A with hAU | hAcU
  · obtain ⟨S, hSℬ, hSA⟩ := hℬcof A hAU
    rw [he] at hSℬ
    obtain ⟨k, rfl⟩ := hSℬ
    obtain ⟨p, hp, _, hp2⟩ := (hspec (k + 1)).2 k (Nat.lt_succ_self k)
    have hp2S : p.2 ∈ e k := (mem_iInter₂.mp hp2) k le_rfl
    have hp2A : p.2 ∈ A := hSA hp2S
    have hp2B : p.2 ∈ B := mem_iUnion.mpr ⟨k + 1, p, hp, rfl⟩
    exact Set.disjoint_left.mp hdisj hp2A hp2B
  · obtain ⟨S, hSℬ, hSAc⟩ := hℬcof Aᶜ hAcU
    rw [he] at hSℬ
    obtain ⟨k, rfl⟩ := hSℬ
    obtain ⟨p, hp, hp1, _⟩ := (hspec (k + 1)).2 k (Nat.lt_succ_self k)
    have hp1S : p.1 ∈ e k := (mem_iInter₂.mp hp1) k le_rfl
    have hp1A : p.1 ∈ A := mem_iUnion.mpr ⟨k + 1, p, hp, rfl⟩
    exact hSAc hp1S hp1A

/-- Exact restoration on a closed countable dispersion set `E` with free ultrafilter `U`. -/
structure ExactRestoration (Z : Type*) [TopologicalSpace Z]
    (E : Set Z) (U : Ultrafilter E) : Prop where
  /-- `E` is closed in `Z`. -/
  closed : IsClosed E
  /-- `E` is countable. -/
  countable : E.Countable
  /-- `U` is a free ultrafilter on `E`. -/
  free : (U : Filter E) ≤ Filter.cofinite
  /-- Every `U`-large restoration `Eᶜ ∪ A` is connected and dispersion-free. -/
  pos : ∀ A : Set E, A ∈ U →
    IsPreconnected (Eᶜ ∪ Subtype.val '' A) ∧
      ¬HasDispersionPoint (Eᶜ ∪ Subtype.val '' A : Set Z)
  /-- Every `U`-small restoration `Eᶜ ∪ A` is totally disconnected. -/
  neg : ∀ A : Set E, A ∉ U → IsTotallyDisconnected (Eᶜ ∪ Subtype.val '' A)

section ExactRestorationTheorems

variable {Z : Type*} [TopologicalSpace Z] [PolishSpace Z] [BiconnectedSpace Z] [Nontrivial Z]
variable {E : Set Z} {U : Ultrafilter E} (hE : ExactRestoration Z E U)

omit [PolishSpace Z] [BiconnectedSpace Z] [Nontrivial Z] in
include hE in
/-- Every nontrivial connected subset of `Z` has `U`-large trace on `E`. -/
theorem ExactRestoration.trace_mem {C : Set Z} (hCc : IsPreconnected C) (hCn : C.Nontrivial) :
    (Subtype.val ⁻¹' C : Set E) ∈ U := by
  by_contra hn
  have htd := hE.neg _ hn
  apply hCn.not_subsingleton
  apply htd C _ hCc
  intro x hx
  by_cases hxE : x ∈ E
  · exact Or.inr ⟨⟨x, hxE⟩, hx, rfl⟩
  · exact Or.inl hxE

omit [PolishSpace Z] [BiconnectedSpace Z] [Nontrivial Z] in
include hE in
/-- No nontrivial connected subset of `Z` has a dispersion point. -/
theorem ExactRestoration.no_dispersion_subspace [T1Space Z] {C : Set Z}
    (hCc : IsPreconnected C) (hCn : C.Nontrivial) : ¬HasDispersionPoint C := by
  intro hd
  obtain ⟨p, _, A, B, hAC, hBC, hAn, hBn, hAc, hBc, hAB⟩ :=
    exists_preconnected_pair_in_of_hasDispersionPoint hCc hCn hd
  have hA := hE.trace_mem hAc hAn
  have hB := hE.trace_mem hBc hBn
  have hinf := infinite_of_mem_free hE.free (Filter.inter_mem hA hB)
  rw [← preimage_inter, hAB] at hinf
  exact hinf ((finite_singleton p).preimage Subtype.val_injective.injOn)

omit [PolishSpace Z] [BiconnectedSpace Z] [Nontrivial Z] in
/-- The boundary support `S_H = closure H ∩ closure Hᶜ` of a clopen subset `H` of `Eᶜ`. -/
def clopenBoundary (E : Set Z) (H : Set (Eᶜ : Set Z)) : Set Z :=
  closure (Subtype.val '' H) ∩ closure (Subtype.val '' Hᶜ)

omit [PolishSpace Z] [BiconnectedSpace Z] [Nontrivial Z] in
/-- The boundary support of a clopen subset of `Eᶜ` lies in `E`. -/
theorem clopenBoundary_subset_core {H : Set (Eᶜ : Set Z)} (hH : IsClopen H) :
    clopenBoundary E H ⊆ E := by
  intro z ⟨hzH, hzHc⟩
  by_contra hzE
  by_cases hz : (⟨z, hzE⟩ : (Eᶜ : Set Z)) ∈ H
  · obtain ⟨W, hWo, hWH⟩ := isOpen_induced_iff.mp hH.isOpen
    have hzW : z ∈ W := by
      change (⟨z, hzE⟩ : (Eᶜ : Set Z)) ∈ Subtype.val ⁻¹' W
      rwa [hWH]
    obtain ⟨y, hyW, ⟨w, hwHc, rfl⟩⟩ := mem_closure_iff.mp hzHc W hWo hzW
    have hwH : w ∈ H := by
      rw [← hWH]
      exact hyW
    exact hwHc hwH
  · obtain ⟨W, hWo, hWHc⟩ := isOpen_induced_iff.mp hH.compl.isOpen
    have hzW : z ∈ W := by
      change (⟨z, hzE⟩ : (Eᶜ : Set Z)) ∈ Subtype.val ⁻¹' W
      rwa [hWHc]
    obtain ⟨y, hyW, ⟨w, hwH, rfl⟩⟩ := mem_closure_iff.mp hzH W hWo hzW
    have hwHc : w ∈ Hᶜ := by
      rw [← hWHc]
      exact hyW
    exact hwHc hwH

include hE in
/-- The boundary support of any nonempty proper clopen subset of `Eᶜ` belongs to `U`. -/
theorem ExactRestoration.clopenBoundary_mem {H : Set (Eᶜ : Set Z)} (hH : IsClopen H)
    (hHne : H.Nonempty) (hHcne : Hᶜ.Nonempty) :
    (Subtype.val ⁻¹' clopenBoundary E H : Set E) ∈ U := by
  let : PreconnectedSpace Z := BiconnectedSpace.toPreconnectedSpace
  by_contra hnot
  have hcompl_mem : (Subtype.val ⁻¹' clopenBoundary E H : Set E)ᶜ ∈ U :=
    (Ultrafilter.compl_mem_iff_notMem).mpr hnot
  have hconn : IsPreconnected (Eᶜ ∪ Subtype.val '' (Subtype.val ⁻¹' clopenBoundary E H : Set E)ᶜ) :=
    (hE.pos _ hcompl_mem).1
  have hAeq : Eᶜ ∪ Subtype.val '' (Subtype.val ⁻¹' clopenBoundary E H : Set E)ᶜ =
      (clopenBoundary E H)ᶜ := by
    ext x
    simp only [mem_union, mem_compl_iff, mem_image, mem_preimage]
    constructor
    · rintro (hxE | ⟨e, he, rfl⟩)
      · exact fun hS ↦ hxE (clopenBoundary_subset_core hH hS)
      · exact he
    · intro hxS
      by_cases hxE : x ∈ E
      · exact Or.inr ⟨⟨x, hxE⟩, hxS, rfl⟩
      · exact Or.inl hxE
  rw [hAeq] at hconn
  let A : Set Z := Subtype.val '' H
  let B : Set Z := Subtype.val '' Hᶜ
  have hAB : A ∪ B = Eᶜ := by
    rw [← image_union, union_compl_self, image_univ, Subtype.range_coe]
  have hcl_univ : closure A ∪ closure B = Set.univ := by
    rw [← closure_union, hAB, (dense_compl_of_countable hE.countable).closure_eq]
  let U₀ : Set Z := (closure B)ᶜ
  let V₀ : Set Z := (closure A)ᶜ
  have hU₀ : IsOpen U₀ := isClosed_closure.isOpen_compl
  have hV₀ : IsOpen V₀ := isClosed_closure.isOpen_compl
  have hUV : Disjoint U₀ V₀ := by
    rw [disjoint_left]
    intro z hzU hzV
    have : z ∈ closure A ∪ closure B := hcl_univ ▸ mem_univ z
    exact this.elim hzV hzU
  have hcov : (clopenBoundary E H)ᶜ ⊆ U₀ ∪ V₀ := by
    intro z hz
    simp only [clopenBoundary, mem_compl_iff, mem_inter_iff, not_and_or] at hz
    exact hz.elim Or.inr Or.inl
  have hA_disj : Disjoint A (closure B) := by
    rw [disjoint_left]
    rintro _ ⟨a, haH, rfl⟩ haCl
    exact a.property (clopenBoundary_subset_core hH ⟨subset_closure ⟨a, haH, rfl⟩, haCl⟩)
  have hB_disj : Disjoint B (closure A) := by
    rw [disjoint_left]
    rintro _ ⟨b, hbHc, rfl⟩ hbCl
    exact b.property (clopenBoundary_subset_core hH ⟨hbCl, subset_closure ⟨b, hbHc, rfl⟩⟩)
  obtain ⟨a, haH⟩ := hHne
  obtain ⟨b, hbHc⟩ := hHcne
  have haS : a.val ∈ (clopenBoundary E H)ᶜ := fun h ↦
    a.property (clopenBoundary_subset_core hH h)
  have hbS : b.val ∈ (clopenBoundary E H)ᶜ := fun h ↦
    b.property (clopenBoundary_subset_core hH h)
  rcases hconn.subset_or_subset hU₀ hV₀ hUV hcov with hL | hR
  · exact Set.disjoint_left.mp hUV (hL hbS) (Set.disjoint_left.mp hB_disj ⟨b, hbHc, rfl⟩)
  · exact Set.disjoint_left.mp hUV (Set.disjoint_left.mp hA_disj ⟨a, haH, rfl⟩) (hR haS)

omit [BiconnectedSpace Z] [Nontrivial Z] in
include hE in
/-- **§20 Closed-Cell Theorem:** for every nonempty proper clopen `H ⊆ Eᶜ` and
every `U`-large `A ⊆ E ∩ closure H`, the set `H ∪ A` is connected without a
dispersion point; in particular `closure H` is a proper closed nondegenerate
connected Polish subspace without a dispersion point. -/
theorem ExactRestoration.isPreconnected_clopen_union_large
    {H : Set (Eᶜ : Set Z)} (hH : IsClopen H)
    {A : Set E} (hAU : A ∈ U) (hAcl : Subtype.val '' A ⊆ closure (Subtype.val '' H)) :
    IsPreconnected (Subtype.val '' H ∪ Subtype.val '' A) ∧
      ¬HasDispersionPoint (Subtype.val '' H ∪ Subtype.val '' A : Set Z) := by
  let P : Set Z := Subtype.val '' H ∪ Subtype.val '' A
  have hH_eq_cl : closure (Subtype.val '' H) ∩ Eᶜ = Subtype.val '' H := by
    apply Subset.antisymm
    · rintro z ⟨hzcl, hzE⟩
      by_contra hzH
      have hzHc : (⟨z, hzE⟩ : (Eᶜ : Set Z)) ∈ Hᶜ := fun h ↦ hzH ⟨⟨z, hzE⟩, h, rfl⟩
      exact hzE (clopenBoundary_subset_core hH ⟨hzcl, subset_closure ⟨⟨z, hzE⟩, hzHc, rfl⟩⟩)
    · rintro _ ⟨a, haH, rfl⟩
      exact ⟨subset_closure ⟨a, haH, rfl⟩, a.property⟩
  have hP_eq_inter : P = closure (Subtype.val '' H) ∩ (Eᶜ ∪ Subtype.val '' A) := by
    ext z
    constructor
    · rintro (hzH | hzA)
      · obtain ⟨a, haH, rfl⟩ := hzH
        exact ⟨subset_closure ⟨a, haH, rfl⟩, Or.inl a.property⟩
      · exact ⟨hAcl hzA, Or.inr hzA⟩
    · rintro ⟨hzcl, hzE | hzA⟩
      · exact Or.inl (hH_eq_cl ▸ ⟨hzcl, hzE⟩)
      · exact Or.inr hzA
  have hPconn : IsPreconnected P := by
    rw [isPreconnected_iff_preconnectedSpace, preconnectedSpace_iff_clopen]
    intro Q hQclopen
    by_contra hQboth
    rw [not_or] at hQboth
    have hQne : Q.Nonempty := Set.ne_empty_iff_nonempty.mp hQboth.1
    have hQcne : Qᶜ.Nonempty := Set.nonempty_compl.mpr hQboth.2
    let A₀ : Set E := {e ∈ A | ∃ h : e.val ∈ P, (⟨e.val, h⟩ : P) ∈ Q}
    let A₁ : Set E := {e ∈ A | ∃ h : e.val ∈ P, (⟨e.val, h⟩ : P) ∈ Qᶜ}
    have hAsplit : A₀ ∪ A₁ = A := by
      ext e
      simp only [A₀, A₁, mem_union, mem_ofPred_eq]
      constructor
      · rintro (⟨heA, _⟩ | ⟨heA, _⟩) <;> exact heA
      · intro heA
        have heP : e.val ∈ P := Or.inr ⟨e, heA, rfl⟩
        by_cases heQ : (⟨e.val, heP⟩ : P) ∈ Q
        · exact Or.inl ⟨heA, heP, heQ⟩
        · exact Or.inr ⟨heA, heP, heQ⟩
    have hstep : ∀ (R : Set P), IsClopen R → R.Nonempty → Rᶜ.Nonempty →
        ∀ B : Set E, B ∈ U → B ⊆ A →
          (∀ e ∈ B, ∃ h : e.val ∈ P, (⟨e.val, h⟩ : P) ∈ Rᶜ) → False := by
      intro R hR hRne hRcne B hBU hBA hBRc
      let Y_B : Set Z := Eᶜ ∪ Subtype.val '' B
      have hYBconn : IsPreconnected Y_B := (hE.pos B hBU).1
      -- Both `R` and `Rᶜ` meet `Subtype.val '' H` because `H` is dense in `P ⊆ closure H`.
      have hmeetH : ∀ (W : Set P), IsOpen W → W.Nonempty →
          ∃ a : (Eᶜ : Set Z), a ∈ H ∧ ∃ h : a.val ∈ P, (⟨a.val, h⟩ : P) ∈ W := by
        intro W hWo ⟨⟨x, hxP⟩, hxW⟩
        obtain ⟨O, hOo, hOW⟩ := isOpen_induced_iff.mp hWo
        have hxO : x ∈ O := by
          change (⟨x, hxP⟩ : P) ∈ Subtype.val ⁻¹' O
          rwa [hOW]
        have hxcl : x ∈ closure (Subtype.val '' H) := (hP_eq_inter ▸ hxP).1
        obtain ⟨y, hyO, ⟨a, haH, rfl⟩⟩ := mem_closure_iff.mp hxcl O hOo hxO
        have haP : a.val ∈ P := Or.inl ⟨a, haH, rfl⟩
        refine ⟨a, haH, haP, ?_⟩
        rw [← hOW]
        exact hyO
      obtain ⟨a₁, ha₁H, ha₁P, ha₁R⟩ := hmeetH R hR.isOpen hRne
      obtain ⟨a₀, ha₀H, ha₀P, ha₀Rc⟩ := hmeetH Rᶜ hR.compl.isOpen hRcne
      -- Show `R_sub` is nonempty proper clopen in `Y_B`
      let R_sub : Set Y_B := {y : Y_B | ∃ h : y.val ∈ P, (⟨y.val, h⟩ : P) ∈ R}
      have hRsub_eq_H : ∀ y : Y_B, y ∈ R_sub ↔
          ∃ a : (Eᶜ : Set Z), a ∈ H ∧ a.val = y.val ∧
            ∃ h : y.val ∈ P, (⟨y.val, h⟩ : P) ∈ R := by
        intro y
        constructor
        · rintro ⟨hyP, hyR⟩
          rcases y.property with hyE | ⟨e, heB, heq⟩
          · have hyH : y.val ∈ Subtype.val '' H := hH_eq_cl ▸ ⟨(hP_eq_inter ▸ hyP).1, hyE⟩
            obtain ⟨a, haH, haeq⟩ := hyH
            exact ⟨a, haH, haeq, hyP, hyR⟩
          · obtain ⟨heP, heRc⟩ := hBRc e heB
            have hEqP : (⟨e.val, heP⟩ : P) = ⟨y.val, hyP⟩ := Subtype.ext heq
            exact (heRc (hEqP ▸ hyR)).elim
        · rintro ⟨_, _, _, hyP, hyR⟩
          exact ⟨hyP, hyR⟩
      have hRsub_open : IsOpen R_sub := by
        obtain ⟨O, hOo, hOR⟩ := isOpen_induced_iff.mp hR.isOpen
        have hHopen_Z : IsOpen (Subtype.val '' H : Set Z) :=
          hE.closed.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap _ hH.isOpen
        have hEq : R_sub = Subtype.val ⁻¹' (O ∩ Subtype.val '' H) := by
          ext y
          rw [hRsub_eq_H]
          simp only [mem_preimage, mem_inter_iff]
          constructor
          · rintro ⟨a, haH, haeq, hyP, hyR⟩
            refine ⟨?_, ⟨a, haH, haeq⟩⟩
            change (⟨y.val, hyP⟩ : P) ∈ Subtype.val ⁻¹' O
            rwa [hOR]
          · rintro ⟨hyO, ⟨a, haH, haeq⟩⟩
            have hyP : y.val ∈ P := Or.inl ⟨a, haH, haeq⟩
            refine ⟨a, haH, haeq, hyP, ?_⟩
            rw [← hOR]
            exact hyO
        rw [hEq]
        exact (hOo.inter hHopen_Z).preimage continuous_subtypeVal
      have hRsub_closed : IsClosed R_sub := by
        obtain ⟨F, hFc, hFR⟩ := isClosed_induced_iff.mp hR.isClosed
        have hEq : R_sub = Subtype.val ⁻¹' (F ∩ closure (Subtype.val '' H)) := by
          ext y
          simp only [R_sub, mem_ofPred_eq, mem_preimage, mem_inter_iff]
          have hyYA : y.val ∈ Eᶜ ∪ Subtype.val '' A := by
            rcases y.property with hyE | ⟨e, heB, heq⟩
            · exact Or.inl hyE
            · exact Or.inr ⟨e, hBA heB, heq⟩
          constructor
          · rintro ⟨hyP, hyR⟩
            refine ⟨?_, (hP_eq_inter ▸ hyP).1⟩
            change (⟨y.val, hyP⟩ : P) ∈ Subtype.val ⁻¹' F
            rwa [hFR]
          · rintro ⟨hyF, hycl⟩
            have hyP : y.val ∈ P := hP_eq_inter ▸ ⟨hycl, hyYA⟩
            refine ⟨hyP, ?_⟩
            rw [← hFR]
            exact hyF
        rw [hEq]
        exact (hFc.inter isClosed_closure).preimage continuous_subtypeVal
      have hRsub_ne : R_sub.Nonempty := ⟨⟨a₁.val, Or.inl a₁.property⟩, ha₁P, ha₁R⟩
      have hRsub_univ : R_sub = Set.univ := by
        let : PreconnectedSpace Y_B := isPreconnected_iff_preconnectedSpace.mp hYBconn
        exact IsClopen.eq_univ ⟨hRsub_closed, hRsub_open⟩ hRsub_ne
      have ha₀in : (⟨a₀.val, Or.inl a₀.property⟩ : Y_B) ∈ R_sub := hRsub_univ ▸ mem_univ _
      obtain ⟨_, ha₀R⟩ := ha₀in
      exact ha₀Rc ha₀R
    have hA₀orA₁ : A₀ ∈ U ∨ A₁ ∈ U := by
      rw [← hAsplit] at hAU
      exact Ultrafilter.union_mem_iff.mp hAU
    rcases hA₀orA₁ with hA₀U | hA₁U
    · exact hstep Qᶜ hQclopen.compl hQcne (by simpa using hQne) A₀ hA₀U
        (fun _ h ↦ h.1) (fun e he ↦ by simpa using he.2)
    · exact hstep Q hQclopen hQne hQcne A₁ hA₁U
        (fun _ h ↦ h.1) (fun e he ↦ he.2)
  have hPnontriv : P.Nontrivial := by
    have hAinf : A.Infinite := infinite_of_mem_free hE.free hAU
    obtain ⟨e₁, he₁⟩ := hAinf.nonempty
    obtain ⟨e₂, he₂, hne⟩ := (hAinf.sdiff (finite_singleton e₁)).nonempty
    exact ⟨e₁.val, Or.inr ⟨e₁, he₁, rfl⟩, e₂.val, Or.inr ⟨e₂, he₂, rfl⟩,
      fun h ↦ hne (Subtype.ext h.symm)⟩
  exact ⟨hPconn, hE.no_dispersion_subspace hPconn hPnontriv⟩

include hE in
/-- Corollary of §20: the ambient closure of any nonempty proper clopen subset of `Eᶜ`
is a proper closed nondegenerate connected dispersion-free subspace of `Z`. -/
theorem ExactRestoration.closure_clopen_proper_connected
    {H : Set (Eᶜ : Set Z)} (hH : IsClopen H) (hHne : H.Nonempty) (hHcne : Hᶜ.Nonempty) :
    closure (Subtype.val '' H) ≠ Set.univ ∧
      IsPreconnected (closure (Subtype.val '' H)) ∧
      (closure (Subtype.val '' H)).Nontrivial ∧
      ¬HasDispersionPoint (closure (Subtype.val '' H) : Set Z) := by
  let A : Set E := Subtype.val ⁻¹' closure (Subtype.val '' H)
  have hAU : A ∈ U := Filter.mem_of_superset (hE.clopenBoundary_mem hH hHne hHcne)
    (fun e he ↦ he.1)
  have hEq : Subtype.val '' H ∪ Subtype.val '' A = closure (Subtype.val '' H) := by
    ext z
    constructor
    · rintro (⟨a, haH, rfl⟩ | ⟨e, heA, rfl⟩)
      · exact subset_closure ⟨a, haH, rfl⟩
      · exact heA
    · intro hzcl
      by_cases hzE : z ∈ E
      · exact Or.inr ⟨⟨z, hzE⟩, hzcl, rfl⟩
      · left
        by_contra hzH
        have hzHc : (⟨z, hzE⟩ : (Eᶜ : Set Z)) ∈ Hᶜ := fun h ↦ hzH ⟨⟨z, hzE⟩, h, rfl⟩
        exact hzE (clopenBoundary_subset_core hH ⟨hzcl, subset_closure ⟨⟨z, hzE⟩, hzHc, rfl⟩⟩)
  have hprop : closure (Subtype.val '' H) ≠ Set.univ := by
    intro huniv
    obtain ⟨b, hbHc⟩ := hHcne
    have hbcl : b.val ∈ closure (Subtype.val '' H) := huniv ▸ mem_univ _
    exact b.property (clopenBoundary_subset_core hH ⟨hbcl, subset_closure ⟨b, hbHc, rfl⟩⟩)
  obtain ⟨hc, hnd⟩ := hE.isPreconnected_clopen_union_large hH hAU
    (by rintro _ ⟨e, heA, rfl⟩; exact heA)
  rw [hEq] at hc hnd
  have hnt : (closure (Subtype.val '' H)).Nontrivial := by
    have hAinf : A.Infinite := infinite_of_mem_free hE.free hAU
    obtain ⟨e₁, he₁⟩ := hAinf.nonempty
    obtain ⟨e₂, he₂, hne⟩ := (hAinf.sdiff (finite_singleton e₁)).nonempty
    exact ⟨e₁.val, he₁, e₂.val, he₂, fun h ↦ hne (Subtype.ext h.symm)⟩
  exact ⟨hprop, hc, hnt, hnd⟩

include hE in
/-- Under exact restoration, `Clop(Eᶜ)` admits no countable algebraic π-base. -/
theorem ExactRestoration.no_countable_clopen_piBase :
    ¬∃ ℋ : Set (Set (Eᶜ : Set Z)), ℋ.Countable ∧
      (∀ H ∈ ℋ, IsClopen H ∧ H.Nonempty ∧ Hᶜ.Nonempty) ∧
      (∀ K : Set (Eᶜ : Set Z), IsClopen K → K.Nonempty → Kᶜ.Nonempty →
        ∃ H ∈ ℋ, H ⊆ K) := by
  classical
  let : PreconnectedSpace Z := BiconnectedSpace.toPreconnectedSpace
  rintro ⟨ℋ, hℋc, hℋprop, hℋpi⟩
  let ℬ : Set (Set E) :=
    {B | ∃ H₁ ∈ ℋ, ∃ H₂ ∈ ℋ,
      B = (Subtype.val ⁻¹' clopenBoundary E H₁ : Set E) ∩
        (Subtype.val ⁻¹' clopenBoundary E H₂ : Set E)}
  apply not_exists_countable_base_of_free_ultrafilter hE.free
  refine ⟨ℬ, ?_, ?_, ?_⟩
  · have hpair : (ℋ ×ˢ ℋ).Countable := hℋc.prod hℋc
    let f : (Set (Eᶜ : Set Z)) × (Set (Eᶜ : Set Z)) → Set E := fun p ↦
      (Subtype.val ⁻¹' clopenBoundary E p.1 : Set E) ∩
        (Subtype.val ⁻¹' clopenBoundary E p.2 : Set E)
    refine (hpair.image f).mono ?_
    rintro B ⟨H₁, h₁, H₂, h₂, rfl⟩
    exact ⟨(H₁, H₂), ⟨h₁, h₂⟩, rfl⟩
  · rintro B ⟨H₁, h₁, H₂, h₂, rfl⟩
    have hp₁ := hℋprop H₁ h₁
    have hp₂ := hℋprop H₂ h₂
    exact Filter.inter_mem (hE.clopenBoundary_mem hp₁.1 hp₁.2.1 hp₁.2.2)
      (hE.clopenBoundary_mem hp₂.1 hp₂.2.1 hp₂.2.2)
  · intro A hAU
    have hAcU : Aᶜ ∉ U := (Ultrafilter.compl_mem_iff_notMem.mp
      (by simpa only [compl_compl] using hAU))
    let Y : Set Z := Eᶜ ∪ Subtype.val '' Aᶜ
    have hYtd : IsTotallyDisconnected Y := hE.neg Aᶜ hAcU
    have hYnt : Y.Nontrivial := by
      have hEc_unc : ¬(Eᶜ : Set Z).Countable :=
        not_countable_of_isOpen_nonempty hE.closed.isOpen_compl
          (by
            by_contra he
            have hEu : E = Set.univ := compl_empty_iff.mp (not_nonempty_iff_eq_empty.mp he)
            exact not_countable_of_isOpen_nonempty isOpen_univ univ_nonempty
              (hEu ▸ hE.countable))
      have hEc_nt : (Eᶜ : Set Z).Nontrivial := by
        by_contra hs
        exact hEc_unc (Set.not_nontrivial_iff.mp hs).countable
      exact hEc_nt.mono subset_union_left
    have hYdisc : ¬IsPreconnected Y := fun hc ↦ hYnt.not_subsingleton (hYtd _ subset_rfl hc)
    rw [isPreconnected_iff_preconnectedSpace, preconnectedSpace_iff_clopen] at hYdisc
    push Not at hYdisc
    obtain ⟨W, hWclopen, hWne, hWnotuniv⟩ := hYdisc
    have hWcne : Wᶜ.Nonempty := Set.nonempty_compl.mpr hWnotuniv
    let inc : (Eᶜ : Set Z) → Y := fun x ↦ ⟨x.val, Or.inl x.property⟩
    have hinc_cont : Continuous inc := continuous_subtypeVal.subtype_mk _
    let K : Set (Eᶜ : Set Z) := inc ⁻¹' W
    have hKclopen : IsClopen K := hWclopen.preimage hinc_cont
    have hdense_T : Dense (Eᶜ : Set Z) := dense_compl_of_countable hE.countable
    have hKmeet : ∀ (Q : Set Y), IsOpen Q → Q.Nonempty → (inc ⁻¹' Q).Nonempty := by
      intro Q hQo ⟨⟨y, hyY⟩, hyQ⟩
      obtain ⟨O, hOo, hOQ⟩ := isOpen_induced_iff.mp hQo
      have hyO : y ∈ O := by
        change (⟨y, hyY⟩ : Y) ∈ Subtype.val ⁻¹' O
        rwa [hOQ]
      obtain ⟨z, hzO, hzEc⟩ := dense_iff_inter_open.mp hdense_T O hOo ⟨y, hyO⟩
      refine ⟨⟨z, hzEc⟩, ?_⟩
      change inc ⟨z, hzEc⟩ ∈ Q
      rw [← hOQ]
      exact hzO
    have hKne : K.Nonempty := hKmeet W hWclopen.isOpen hWne
    have hKcne : Kᶜ.Nonempty := hKmeet Wᶜ hWclopen.compl.isOpen hWcne
    obtain ⟨H₁, h₁, hH₁K⟩ := hℋpi K hKclopen hKne hKcne
    obtain ⟨H₂, h₂, hH₂Kc⟩ := hℋpi Kᶜ hKclopen.compl hKcne (by simpa using hKne)
    refine ⟨(Subtype.val ⁻¹' clopenBoundary E H₁ : Set E) ∩
      (Subtype.val ⁻¹' clopenBoundary E H₂ : Set E), ⟨H₁, h₁, H₂, h₂, rfl⟩, ?_⟩
    rintro e ⟨he₁, he₂⟩
    have heK : e.val ∈ closure (Subtype.val '' K) := closure_mono (image_mono hH₁K) he₁.1
    have heKc : e.val ∈ closure (Subtype.val '' Kᶜ) := closure_mono (image_mono hH₂Kc) he₂.1
    by_contra heA
    have heY : e.val ∈ Y := Or.inr ⟨e, heA, rfl⟩
    by_cases heW : (⟨e.val, heY⟩ : Y) ∈ W
    · obtain ⟨O, hOo, hOW⟩ := isOpen_induced_iff.mp hWclopen.isOpen
      have heO : e.val ∈ O := by
        change (⟨e.val, heY⟩ : Y) ∈ Subtype.val ⁻¹' O
        rwa [hOW]
      obtain ⟨z, hzO, ⟨a, haKc, rfl⟩⟩ := mem_closure_iff.mp heKc O hOo heO
      have haW : inc a ∈ W := by
        rw [← hOW]
        exact hzO
      exact haKc haW
    · obtain ⟨O, hOo, hOWc⟩ := isOpen_induced_iff.mp hWclopen.compl.isOpen
      have heO : e.val ∈ O := by
        change (⟨e.val, heY⟩ : Y) ∈ Subtype.val ⁻¹' O
        rwa [hOWc]
      obtain ⟨z, hzO, ⟨a, haK, rfl⟩⟩ := mem_closure_iff.mp heK O hOo heO
      have haWc : inc a ∈ Wᶜ := by
        rw [← hOWc]
        exact hzO
      exact haWc haK

end ExactRestorationTheorems

/-- Every preconnected subset of a widely connected space is widely connected as a subspace. -/
theorem widelyConnectedSpace_of_isPreconnected [WidelyConnectedSpace X] {Y : Set X}
    (hYc : IsPreconnected Y) : WidelyConnectedSpace Y where
  isPreconnected_univ := (isPreconnected_iff_preconnectedSpace.mp hYc).isPreconnected_univ
  dense_of_preconnected C hCc hCn := by
    have hCimg_conn : IsPreconnected (Subtype.val '' C) :=
      hCc.image Subtype.val continuous_subtypeVal.continuousOn
    have hCimg_nt : ¬(Subtype.val '' C).Subsingleton :=
      (Set.not_subsingleton_iff.mp hCn |>.image Subtype.val_injective).not_subsingleton
    have hdenseX : Dense (Subtype.val '' C) :=
      WidelyConnectedSpace.dense_of_preconnected _ hCimg_conn hCimg_nt
    rw [dense_iff_inter_open]
    intro W hWo ⟨y, hyW⟩
    obtain ⟨O, hOo, hOW⟩ := isOpen_induced_iff.mp hWo
    have hyO : y.val ∈ O := by
      change y ∈ Subtype.val ⁻¹' O
      rwa [hOW]
    obtain ⟨z, hzO, ⟨c, hcC, rfl⟩⟩ := dense_iff_inter_open.mp hdenseX O hOo ⟨y.val, hyO⟩
    exact ⟨c, by rwa [← hOW], hcC⟩

/-- In a widely connected space, every closed separator is a dispersion set. -/
theorem isTotallyDisconnected_compl_of_closedSeparator_widelyConnected [WidelyConnectedSpace X]
    {S : Set X} (hS : ClosedSeparator S) :
    IsTotallyDisconnected Sᶜ := by
  obtain ⟨_, U, V, hUo, hVo, hUV, hUne, hVne, hcov⟩ := hS
  intro C hCS hCc
  by_contra hCn
  have hCdense : Dense C := WidelyConnectedSpace.dense_of_preconnected C hCc hCn
  rcases hCc.subset_or_subset hUo hVo hUV (hCS.trans hcov.symm.subset) with hCU | hCV
  · obtain ⟨v, hv⟩ := hVne
    obtain ⟨c, hcV, hcC⟩ := dense_iff_inter_open.mp hCdense V hVo ⟨v, hv⟩
    exact Set.disjoint_left.mp hUV (hCU hcC) hcV
  · obtain ⟨u, hu⟩ := hUne
    obtain ⟨c, hcU, hcC⟩ := dense_iff_inter_open.mp hCdense U hUo ⟨u, hu⟩
    exact Set.disjoint_left.mp hUV hcU (hCV hcC)

/-- In a widely connected Polish biconnected space, every countable dispersion set of a good
subspace contains a relatively closed countable dispersion set. -/
private theorem shrink_countable_dispersion_to_closed_of_widelyConnected
    [PolishSpace X] [BiconnectedSpace X] [WidelyConnectedSpace X]
    {Y : Set X} (hY : Good Y) {E : Set X}
    (_hEY : E ⊆ Y) (hEc : E.Countable) (hEtd : IsTotallyDisconnected (Y \ E)) :
    ∃ S : Set X, S ⊆ E ∧ IsClosed (Subtype.val ⁻¹' S : Set Y) ∧
      S.Countable ∧ IsTotallyDisconnected (Y \ S) := by
  let : PolishSpace Y := hY.1.polishSpace
  let : BiconnectedSpace Y := biconnectedSpace_of_isPreconnected hY.2.1
  let : WidelyConnectedSpace Y := widelyConnectedSpace_of_isPreconnected hY.2.1
  let : PreconnectedSpace Y := BiconnectedSpace.toPreconnectedSpace
  let : Nontrivial Y := hY.nontrivial.coe_sort
  let E' : Set Y := Subtype.val ⁻¹' E
  have hE'c : E'.Countable := hEc.preimage Subtype.val_injective
  have hE'img : Subtype.val '' E'ᶜ = Y \ E := by
    ext x
    simp only [E', mem_image, mem_compl_iff, mem_preimage, Set.mem_sdiff]
    constructor
    · rintro ⟨y, hy, rfl⟩; exact ⟨y.property, hy⟩
    · rintro ⟨hxY, hxE⟩; exact ⟨⟨x, hxY⟩, hxE, rfl⟩
  have hE'td : IsTotallyDisconnected E'ᶜ := by
    rw [← IsEmbedding.subtypeVal.isTotallyDisconnected_image, hE'img]
    exact hEtd
  have hE'unc : ¬E'ᶜ.Countable := fun hc ↦
    not_countable_of_isOpen_nonempty isOpen_univ (univ_nonempty (α := Y))
      ((hE'c.union hc).mono fun y _ ↦ by
        by_cases hy : y ∈ E'
        · exact Or.inl hy
        · exact Or.inr hy)
  have hE'nt : E'ᶜ.Nontrivial := by
    by_contra hs
    exact hE'unc (Set.not_nontrivial_iff.mp hs).countable
  have hnot_conn : ¬IsPreconnected E'ᶜ := fun hc ↦
    hE'nt.not_subsingleton (hE'td _ subset_rfl hc)
  rw [isPreconnected_iff_preconnectedSpace, preconnectedSpace_iff_clopen] at hnot_conn
  push Not at hnot_conn
  obtain ⟨H, hHclopen, hHne, hHnotuniv⟩ := hnot_conn
  have hHcne : Hᶜ.Nonempty := Set.nonempty_compl.mpr hHnotuniv
  let A : Set Y := Subtype.val '' H
  let B : Set Y := Subtype.val '' Hᶜ
  have hAB : A ∪ B = E'ᶜ := by
    rw [← image_union, union_compl_self, image_univ, Subtype.range_coe]
  have hcl_univ : closure A ∪ closure B = Set.univ := by
    rw [← closure_union, hAB, (dense_compl_of_countable hE'c).closure_eq]
  have hA_disj : Disjoint A (closure B) := by
    rw [disjoint_left]
    rintro _ ⟨a, haH, rfl⟩ haCl
    obtain ⟨W, hWo, hWH⟩ := isOpen_induced_iff.mp hHclopen.isOpen
    have haW : a.val ∈ W := by
      change a ∈ Subtype.val ⁻¹' W
      rwa [hWH]
    obtain ⟨z, hzW, ⟨b, hbHc, rfl⟩⟩ := mem_closure_iff.mp haCl W hWo haW
    have hbH : b ∈ H := by rw [← hWH]; exact hzW
    exact hbHc hbH
  have hB_disj : Disjoint B (closure A) := by
    rw [disjoint_left]
    rintro _ ⟨b, hbHc, rfl⟩ hbCl
    obtain ⟨W, hWo, hWHc⟩ := isOpen_induced_iff.mp hHclopen.compl.isOpen
    have hbW : b.val ∈ W := by
      change b ∈ Subtype.val ⁻¹' W
      rwa [hWHc]
    obtain ⟨z, hzW, ⟨a, haH, rfl⟩⟩ := mem_closure_iff.mp hbCl W hWo hbW
    have haHc : a ∈ Hᶜ := by rw [← hWHc]; exact hzW
    exact haHc haH
  let S' : Set Y := closure A ∩ closure B
  have hS'closed : IsClosed S' := isClosed_closure.inter isClosed_closure
  have hS'sub : S' ⊆ E' := by
    intro z ⟨hzA, hzB⟩
    by_contra hzE'
    have hzE'c : z ∈ E'ᶜ := hzE'
    rcases (hAB.symm ▸ hzE'c) with hzA' | hzB'
    · exact Set.disjoint_left.mp hA_disj hzA' hzB
    · exact Set.disjoint_left.mp hB_disj hzB' hzA
  have hS'sep : ClosedSeparator S' := by
    refine ⟨hS'closed, (closure B)ᶜ, (closure A)ᶜ, isClosed_closure.isOpen_compl,
      isClosed_closure.isOpen_compl, ?_, ?_, ?_, ?_⟩
    · rw [disjoint_left]
      intro z hzB hzA
      exact (hcl_univ ▸ mem_univ z).elim hzA hzB
    · obtain ⟨a, haH⟩ := hHne
      exact ⟨a.val, Set.disjoint_left.mp hA_disj ⟨a, haH, rfl⟩⟩
    · obtain ⟨b, hbHc⟩ := hHcne
      exact ⟨b.val, Set.disjoint_left.mp hB_disj ⟨b, hbHc, rfl⟩⟩
    · ext z
      simp [S', or_comm]
  have hS'td : IsTotallyDisconnected S'ᶜ :=
    isTotallyDisconnected_compl_of_closedSeparator_widelyConnected hS'sep
  let S : Set X := Subtype.val '' S'
  have hSE : S ⊆ E := by
    rintro _ ⟨z, hzS', rfl⟩
    exact hS'sub hzS'
  have hSpre : (Subtype.val ⁻¹' S : Set Y) = S' := preimage_image_eq S' Subtype.val_injective
  have hYdiff : Y \ S = Subtype.val '' S'ᶜ := by
    ext x
    simp only [S, Set.mem_sdiff, mem_image, mem_compl_iff]
    constructor
    · rintro ⟨hxY, hxS⟩
      exact ⟨⟨x, hxY⟩, fun h ↦ hxS ⟨⟨x, hxY⟩, h, rfl⟩, rfl⟩
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y.property, fun ⟨z, hz, heq⟩ ↦ hy (Subtype.val_injective heq ▸ hz)⟩
  refine ⟨S, hSE, hSpre.symm ▸ hS'closed, hEc.mono hSE, ?_⟩
  rw [hYdiff]
  exact IsEmbedding.subtypeVal.isTotallyDisconnected_image.mpr hS'td

/-- In a widely connected Polish biconnected space, any nonsmall restoration is good in full. -/
private theorem good_restore_of_widelyConnected [PolishSpace X] [BiconnectedSpace X]
    [WidelyConnectedSpace X] {D : Set X} (hDc : D.Countable)
    {A : Set D} (hns : ¬Conj5Restoration.Small (restore Set.univ D A)) :
    Good (restore Set.univ D A) := by
  have hYg : IsGδ (restore Set.univ D A) := isGδ_restore IsGδ.univ hDc (subset_univ D) A
  obtain ⟨x, hxY, hCeq⟩ := exists_good_connectedComponentIn hYg hns
  have hdense : Dense (connectedComponentIn (restore Set.univ D A) x) :=
    WidelyConnectedSpace.dense_of_preconnected _ hCeq.2.1 hCeq.nontrivial.not_subsingleton
  have hclosed_in : IsClosed (Subtype.val ⁻¹' connectedComponentIn (restore Set.univ D A) x :
      Set (restore Set.univ D A)) := by
    have hEq : (Subtype.val ⁻¹' connectedComponentIn (restore Set.univ D A) x :
        Set (restore Set.univ D A)) =
        connectedComponent (⟨x, hxY⟩ : restore Set.univ D A) := by
      ext ⟨y, hy⟩
      rw [mem_preimage, connectedComponentIn_eq_image hxY]
      constructor
      · rintro ⟨z, hz, hzy⟩
        have : z = ⟨y, hy⟩ := Subtype.ext hzy
        rwa [← this]
      · intro hyc
        exact ⟨⟨y, hy⟩, hyc, rfl⟩
    rw [hEq]
    exact isClosed_connectedComponent
  have hall : connectedComponentIn (restore Set.univ D A) x = restore Set.univ D A := by
    apply Subset.antisymm (connectedComponentIn_subset _ _)
    intro y hyY
    obtain ⟨F, hFc, hFeq⟩ := isClosed_induced_iff.mp hclosed_in
    have hsubF : connectedComponentIn (restore Set.univ D A) x ⊆ F := fun z hz ↦ by
      have hzY : z ∈ restore Set.univ D A := connectedComponentIn_subset _ _ hz
      change (⟨z, hzY⟩ : restore Set.univ D A) ∈ Subtype.val ⁻¹' F
      rw [hFeq]
      exact hz
    have hyF : y ∈ F := closure_minimal hsubF hFc (hdense y)
    change (⟨y, hyY⟩ : restore Set.univ D A) ∈ Subtype.val ⁻¹' connectedComponentIn _ x
    rw [← hFeq]
    exact hyF
  rwa [← hall]

/-- If two nonsmall restorations in a widely connected Polish biconnected space have a small
intersection, then the intersection-dispersion theorem yields a co-countable good subspace with
two disjoint countable dispersion sets. -/
private theorem exists_cocountable_two_cores_of_not_inter_of_widelyConnected
    [PolishSpace X] [BiconnectedSpace X] [WidelyConnectedSpace X]
    {D : Set X} (hDc : D.Countable) {A B : Set D}
    (hAn : ¬Conj5Restoration.Small (restore Set.univ D A))
    (hBn : ¬Conj5Restoration.Small (restore Set.univ D B))
    (hABs : Conj5Restoration.Small (restore Set.univ D (A ∩ B))) :
    ∃ Y : Set X, Yᶜ.Countable ∧ Good Y ∧
      ∃ E₀ E₁ : Set X, E₀ ⊆ Y ∧ E₁ ⊆ Y ∧ E₀.Countable ∧ E₁.Countable ∧
        Disjoint E₀ E₁ ∧ IsTotallyDisconnected (Y \ E₀) ∧ IsTotallyDisconnected (Y \ E₁) := by
  obtain ⟨F, hFsub, hFtd⟩ := small_iff_subsingleton_dispersion.mp hABs
  have hYA : Good (restore Set.univ D A \ F) :=
    (good_restore_of_widelyConnected hDc hAn).diff_finite hFsub.finite
  have hYB : Good (restore Set.univ D B \ F) :=
    (good_restore_of_widelyConnected hDc hBn).diff_finite hFsub.finite
  let : PolishSpace (restore Set.univ D A \ F : Set X) := hYA.1.polishSpace
  let : PolishSpace (restore Set.univ D B \ F : Set X) := hYB.1.polishSpace
  have hInt := exists_countable_dispersion_subset_inter_of_polish_biconnected hYA.2.1 hYB.2.1
  have hsub_inter : (restore Set.univ D A \ F) ∩ (restore Set.univ D B \ F) ⊆
      restore Set.univ D (A ∩ B) \ F := by
    rintro x ⟨⟨hxA, hxF⟩, ⟨hxB, _⟩⟩
    refine ⟨?_, hxF⟩
    rcases hxA with hxD | ⟨d, hdA, rfl⟩
    · exact Or.inl hxD
    · rcases hxB with hxD | ⟨e, heB, heq⟩
      · exact Or.inl hxD
      · exact Or.inr ⟨d, ⟨hdA, Subtype.val_injective heq ▸ heB⟩, rfl⟩
  obtain ⟨E, hEc, hEsub, hEtd | hEtd⟩ := hInt
  · let Y := restore Set.univ D A \ F
    have hYc : Yᶜ.Countable := by
      refine (hDc.union hFsub.countable).mono fun x hxY ↦ ?_
      by_cases hxF : x ∈ F
      · exact Or.inr hxF
      · by_cases hxD : x ∈ D
        · exact Or.inl hxD
        · exact (hxY ⟨Or.inl ⟨trivial, hxD⟩, hxF⟩).elim
    let Q : Set X := Y ∩ (Subtype.val '' (A \ B))
    refine ⟨Y, hYc, hYA, E, Q, hEsub.trans inter_subset_left, inter_subset_left,
      hEc, (hDc.mono (by rintro _ ⟨d, _, rfl⟩; exact d.property)).mono inter_subset_right,
      ?_, hEtd, ?_⟩
    · rw [disjoint_left]
      rintro x hxE ⟨_, ⟨d, hdAB, rfl⟩⟩
      have hxAB := (hsub_inter (hEsub hxE)).1
      rcases hxAB with hxD | ⟨e, heAB, heq⟩
      · exact hxD.2 d.property
      · exact hdAB.2 (Subtype.val_injective heq ▸ heAB.2)
    · refine totallyDisconnected_mono hFtd ?_
      rintro x ⟨⟨hxA, hxF⟩, hxQ⟩
      refine ⟨?_, hxF⟩
      rcases hxA with hxD | ⟨d, hdA, rfl⟩
      · exact Or.inl hxD
      · by_cases hdB : d ∈ B
        · exact Or.inr ⟨d, ⟨hdA, hdB⟩, rfl⟩
        · exact (hxQ ⟨⟨Or.inr ⟨d, hdA, rfl⟩, hxF⟩, ⟨d, ⟨hdA, hdB⟩, rfl⟩⟩).elim
  · let Y := restore Set.univ D B \ F
    have hYc : Yᶜ.Countable := by
      refine (hDc.union hFsub.countable).mono fun x hxY ↦ ?_
      by_cases hxF : x ∈ F
      · exact Or.inr hxF
      · by_cases hxD : x ∈ D
        · exact Or.inl hxD
        · exact (hxY ⟨Or.inl ⟨trivial, hxD⟩, hxF⟩).elim
    let Q : Set X := Y ∩ (Subtype.val '' (B \ A))
    refine ⟨Y, hYc, hYB, E, Q, hEsub.trans inter_subset_right, inter_subset_left,
      hEc, (hDc.mono (by rintro _ ⟨d, _, rfl⟩; exact d.property)).mono inter_subset_right,
      ?_, hEtd, ?_⟩
    · rw [disjoint_left]
      rintro x hxE ⟨_, ⟨d, hdBA, rfl⟩⟩
      have hxAB := (hsub_inter (hEsub hxE)).1
      rcases hxAB with hxD | ⟨e, heAB, heq⟩
      · exact hxD.2 d.property
      · exact hdBA.2 (Subtype.val_injective heq ▸ heAB.1)
    · refine totallyDisconnected_mono hFtd ?_
      rintro x ⟨⟨hxB, hxF⟩, hxQ⟩
      refine ⟨?_, hxF⟩
      rcases hxB with hxD | ⟨d, hdB, rfl⟩
      · exact Or.inl hxD
      · by_cases hdA : d ∈ A
        · exact Or.inr ⟨d, ⟨hdA, hdB⟩, rfl⟩
        · exact (hxQ ⟨⟨Or.inr ⟨d, hdB, rfl⟩, hxF⟩, ⟨d, ⟨hdB, hdA⟩, rfl⟩⟩).elim

/-- **§21 Widely Connected Two-Closed-Cores Theorem:**
every nontrivial Polish widely connected biconnected space has a co-countable
connected Polish subspace (still widely connected and dispersion-free) admitting
two disjoint closed countable dispersion sets. -/
theorem exists_cocountable_widelyConnected_two_closed_cores
    [PolishSpace X] [BiconnectedSpace X] [WidelyConnectedSpace X] [Nontrivial X] :
    ∃ Y : Set X, Yᶜ.Countable ∧ Good Y ∧ WidelyConnectedSpace Y ∧
      ∃ D₀ D₁ : Set X, D₀ ⊆ Y ∧ D₁ ⊆ Y ∧
        IsClosed (Subtype.val ⁻¹' D₀ : Set Y) ∧ IsClosed (Subtype.val ⁻¹' D₁ : Set Y) ∧
        D₀.Countable ∧ D₁.Countable ∧ Disjoint D₀ D₁ ∧
        IsTotallyDisconnected (Y \ D₀) ∧ IsTotallyDisconnected (Y \ D₁) := by
  classical
  have hnd : ¬HasDispersionPoint X := WidelyConnectedSpace.not_hasDispersionPoint
  have hXgood : Good (Set.univ : Set X) := by
    refine ⟨IsGδ.univ, isPreconnected_univ, ?_⟩
    rintro ⟨F, hF, ht⟩
    exact not_isTotallyDisconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion
      hnd hF (by simpa only [← compl_eq_univ_sdiff] using ht)
  obtain ⟨D, hDsep, hDc⟩ := exists_countable_closedSeparator_of_polishSpace_biconnected (X := X)
  have hDclosed : IsClosed D := hDsep.1
  have hDtd : IsTotallyDisconnected Dᶜ :=
    isTotallyDisconnected_compl_of_closedSeparator_widelyConnected hDsep
  by_cases htwo : ∃ Y : Set X, Yᶜ.Countable ∧ Good Y ∧
      ∃ E₀ E₁ : Set X, E₀ ⊆ Y ∧ E₁ ⊆ Y ∧ E₀.Countable ∧ E₁.Countable ∧
        Disjoint E₀ E₁ ∧ IsTotallyDisconnected (Y \ E₀) ∧ IsTotallyDisconnected (Y \ E₁)
  · obtain ⟨Y, hYc, hYgood, E₀, E₁, hE₀Y, hE₁Y, hE₀c, hE₁c, hdisj, htd₀, htd₁⟩ := htwo
    obtain ⟨S₀, hS₀E, hS₀cl, hS₀c, hS₀td⟩ :=
      shrink_countable_dispersion_to_closed_of_widelyConnected hYgood hE₀Y hE₀c htd₀
    obtain ⟨S₁, hS₁E, hS₁cl, hS₁c, hS₁td⟩ :=
      shrink_countable_dispersion_to_closed_of_widelyConnected hYgood hE₁Y hE₁c htd₁
    exact ⟨Y, hYc, hYgood, widelyConnectedSpace_of_isPreconnected hYgood.2.1,
      S₀, S₁, hS₀E.trans hE₀Y, hS₁E.trans hE₁Y,
      hS₀cl, hS₁cl, hS₀c, hS₁c, hdisj.mono hS₀E hS₁E, hS₀td, hS₁td⟩
  · exfalso
    by_cases hboth_small : ∃ A : Set D,
        Conj5Restoration.Small (restore Set.univ D A) ∧
          Conj5Restoration.Small (restore Set.univ D Aᶜ)
    · obtain ⟨A, hAs, hAcs⟩ := hboth_small
      obtain ⟨F₀, hF₀sub, hF₀td⟩ := small_iff_subsingleton_dispersion.mp hAs
      obtain ⟨F₁, hF₁sub, hF₁td⟩ := small_iff_subsingleton_dispersion.mp hAcs
      let F : Set X := F₀ ∪ F₁
      have hFfin : F.Finite := hF₀sub.finite.union hF₁sub.finite
      let Y : Set X := Fᶜ
      have hYgood : Good Y := by
        simpa [Y, compl_eq_univ_sdiff] using hXgood.diff_finite hFfin
      let E₀ : Set X := (Subtype.val '' Aᶜ) \ F
      let E₁ : Set X := (Subtype.val '' A) \ F
      apply htwo
      refine ⟨Y, by simpa [Y] using hFfin.countable, hYgood, E₀, E₁,
        fun _ h ↦ h.2, fun _ h ↦ h.2,
        (hDc.mono (by rintro _ ⟨d, _, rfl⟩; exact d.property)).mono sdiff_subset,
        (hDc.mono (by rintro _ ⟨d, _, rfl⟩; exact d.property)).mono sdiff_subset,
        ?_, ?_, ?_⟩
      · rw [disjoint_left]
        rintro _ ⟨⟨d, hdAc, rfl⟩, _⟩ ⟨⟨e, heA, heq⟩, _⟩
        exact hdAc (Subtype.val_injective heq ▸ heA)
      · refine totallyDisconnected_mono hF₀td ?_
        rintro x ⟨hxF, hxE₀⟩
        refine ⟨?_, fun hxF₀ ↦ hxF (Or.inl hxF₀)⟩
        by_cases hxD : x ∈ D
        · by_cases hxA : (⟨x, hxD⟩ : D) ∈ A
          · exact Or.inr ⟨⟨x, hxD⟩, hxA, rfl⟩
          · exact (hxE₀ ⟨⟨⟨x, hxD⟩, hxA, rfl⟩, hxF⟩).elim
        · exact Or.inl ⟨trivial, hxD⟩
      · refine totallyDisconnected_mono hF₁td ?_
        rintro x ⟨hxF, hxE₁⟩
        refine ⟨?_, fun hxF₁ ↦ hxF (Or.inr hxF₁)⟩
        by_cases hxD : x ∈ D
        · by_cases hxA : (⟨x, hxD⟩ : D) ∈ A
          · exact (hxE₁ ⟨⟨⟨x, hxD⟩, hxA, rfl⟩, hxF⟩).elim
          · exact Or.inr ⟨⟨x, hxD⟩, hxA, rfl⟩
        · exact Or.inl ⟨trivial, hxD⟩
    by_cases hnot_inter : ∃ A B : Set D, ¬Conj5Restoration.Small (restore Set.univ D A) ∧
        ¬Conj5Restoration.Small (restore Set.univ D B) ∧
          Conj5Restoration.Small (restore Set.univ D (A ∩ B))
    · obtain ⟨A, B, hAn, hBn, hABs⟩ := hnot_inter
      exact htwo (exists_cocountable_two_cores_of_not_inter_of_widelyConnected hDc hAn hBn hABs)
    push Not at hboth_small hnot_inter
    have hP_empty : Conj5Restoration.Small (restore Set.univ D (∅ : Set D)) := by
      refine small_of_totallyDisconnected (totallyDisconnected_mono hDtd ?_)
      rintro x (hx | ⟨_, h, _⟩)
      · exact hx.2
      · exact h.elim
    have hP_univ : ¬Conj5Restoration.Small (restore Set.univ D (Set.univ : Set D)) := by
      have hEq : restore Set.univ D (Set.univ : Set D) = Set.univ := by
        ext x
        by_cases hxD : x ∈ D <;> simp [restore]
      rw [hEq]
      exact hXgood.2.2
    let U : Ultrafilter D :=
      Ultrafilter.ofComplNotMemIff
        { sets := {A : Set D | ¬Conj5Restoration.Small (restore Set.univ D A)}
          univ_sets := hP_univ
          sets_of_superset := fun {A B} hA hAB hBs ↦ hA (hBs.mono (by
            rintro x (hx | ⟨d, hd, rfl⟩)
            · exact Or.inl hx
            · exact Or.inr ⟨d, hAB hd, rfl⟩))
          inter_sets := fun {A B} hA hB ↦ hnot_inter A B hA hB }
        (by
          intro A
          change ¬¬Conj5Restoration.Small (restore Set.univ D Aᶜ) ↔
            ¬Conj5Restoration.Small (restore Set.univ D A)
          rw [not_not]
          constructor
          · intro hAcs
            by_contra hAs
            exact hboth_small A hAs hAcs
          · intro hAn
            by_contra hAcn
            have hInter := hnot_inter A Aᶜ hAn hAcn
            rw [inter_compl_self] at hInter
            exact hInter hP_empty)
    have hUfree : (U : Filter D) ≤ Filter.cofinite := by
      intro A hAcof
      change ¬Conj5Restoration.Small (restore Set.univ D A)
      have hAfin : (Subtype.val '' Aᶜ : Set X).Finite := hAcof.image Subtype.val
      have hEq : restore Set.univ D A = Set.univ \ Subtype.val '' Aᶜ := by
        simpa only [compl_compl] using (restore_compl_eq (subset_univ D) Aᶜ)
      rw [hEq, small_diff_finite_iff hAfin]
      exact hXgood.2.2
    have hneg_exact : ∀ A : Set D, A ∉ U → IsTotallyDisconnected (Dᶜ ∪ Subtype.val '' A) := by
      intro A hAU
      have hAs : Conj5Restoration.Small (restore Set.univ D A) := by
        change ¬¬Conj5Restoration.Small (restore Set.univ D A) at hAU
        exact not_not.mp hAU
      intro C hCY hCc
      by_contra hCn
      have hCnt : C.Nontrivial := Set.not_subsingleton_iff.mp hCn
      let : WidelyConnectedSpace C := widelyConnectedSpace_of_isPreconnected hCc
      let : Nontrivial C := hCnt.coe_sort
      have hCnd : ¬HasDispersionPoint C := WidelyConnectedSpace.not_hasDispersionPoint
      exact not_small_of_not_hasDispersionPoint hCc hCnt hCnd
        (hAs.mono fun x hx ↦ by
          rcases hCY hx with hxD | hxA
          · exact Or.inl ⟨trivial, hxD⟩
          · exact Or.inr hxA)
    have hExact : ExactRestoration X D U :=
      { closed := hDclosed
        countable := hDc
        free := hUfree
        pos := fun A hAU ↦ by
          have hg := good_restore_of_widelyConnected hDc hAU
          have hEq : Dᶜ ∪ Subtype.val '' A = restore Set.univ D A := by
            ext x; simp [restore]
          rw [hEq]
          exact ⟨hg.2.1, hg.not_hasDispersionPoint⟩
        neg := hneg_exact }
    have hDcnt : (Dᶜ : Set X).Nontrivial := by
      have hunc := not_countable_of_isOpen_nonempty hDclosed.isOpen_compl
        (by
          by_contra he
          have hDu : D = Set.univ := compl_empty_iff.mp (not_nonempty_iff_eq_empty.mp he)
          exact not_countable_of_isOpen_nonempty isOpen_univ univ_nonempty (hDu ▸ hDc))
      by_contra hs
      exact hunc (Set.not_nontrivial_iff.mp hs).countable
    have hDc_notconn : ¬IsPreconnected (Dᶜ : Set X) := fun hc ↦
      hDcnt.not_subsingleton (hDtd _ subset_rfl hc)
    rw [isPreconnected_iff_preconnectedSpace, preconnectedSpace_iff_clopen] at hDc_notconn
    push Not at hDc_notconn
    obtain ⟨H, hHclopen, hHne, hHnotuniv⟩ := hDc_notconn
    have hHcne : Hᶜ.Nonempty := Set.nonempty_compl.mpr hHnotuniv
    obtain ⟨hprop, hconn, hnt, _⟩ := hExact.closure_clopen_proper_connected hHclopen hHne hHcne
    exact hprop (by
      rw [← closure_closure]
      exact (WidelyConnectedSpace.dense_of_preconnected _ hconn hnt.not_subsingleton).closure_eq)

/-- **Continuum of Disjoint Closed Totally Disconnected Dispersion Sets:**
in any normal space with two disjoint closed dispersion sets `D₀, D₁`,
Urysohn's lemma gives a continuous map `f : Y → ℝ` into `[0, 1]` sending every
nondegenerate connected subset onto `[0, 1]`. Hence every fiber `f ⁻¹' {t}`
(`t ∈ [0, 1]`) is a closed totally disconnected dispersion set, and every
proper closed subinterval preimage is totally disconnected. -/
theorem exists_continuous_unitInterval_fibers_dispersion_of_two_closed_cores
    {Y : Type*} [TopologicalSpace Y] [NormalSpace Y]
    {D₀ D₁ : Set Y} (hD₀c : IsClosed D₀) (hD₁c : IsClosed D₁)
    (hdisj : Disjoint D₀ D₁)
    (hD₀td : IsTotallyDisconnected D₀ᶜ) (hD₁td : IsTotallyDisconnected D₁ᶜ) :
    ∃ f : C(Y, ℝ),
      EqOn f 0 D₀ ∧ EqOn f 1 D₁ ∧ (∀ y, f y ∈ Icc (0 : ℝ) 1) ∧
      (∀ C : Set Y, IsPreconnected C → C.Nontrivial → f '' C = Icc (0 : ℝ) 1) ∧
      (∀ t ∈ Icc (0 : ℝ) 1, IsClosed (f ⁻¹' {t}) ∧
        IsTotallyDisconnected (f ⁻¹' {t}) ∧ IsTotallyDisconnected (f ⁻¹' {t})ᶜ) ∧
      (∀ a b : ℝ, (0 < a ∨ b < 1) → IsTotallyDisconnected (f ⁻¹' Icc a b)) := by
  obtain ⟨f, h0, h1, hmem⟩ := exists_continuous_zero_one_of_isClosed hD₀c hD₁c hdisj
  have hsurj : ∀ C : Set Y, IsPreconnected C → C.Nontrivial → f '' C = Icc (0 : ℝ) 1 := by
    intro C hCc hCnt
    apply Subset.antisymm
    · rintro _ ⟨y, _, rfl⟩
      exact hmem y
    · have hmeet₀ : (C ∩ D₀).Nonempty := by
        by_contra h
        have hsub : C ⊆ D₀ᶜ := fun y hy hyD ↦ h ⟨y, hy, hyD⟩
        exact hCnt.not_subsingleton (hD₀td C hsub hCc)
      have hmeet₁ : (C ∩ D₁).Nonempty := by
        by_contra h
        have hsub : C ⊆ D₁ᶜ := fun y hy hyD ↦ h ⟨y, hy, hyD⟩
        exact hCnt.not_subsingleton (hD₁td C hsub hCc)
      obtain ⟨y₀, hy₀C, hy₀D⟩ := hmeet₀
      obtain ⟨y₁, hy₁C, hy₁D⟩ := hmeet₁
      have h0in : (0 : ℝ) ∈ f '' C := ⟨y₀, hy₀C, h0 hy₀D⟩
      have h1in : (1 : ℝ) ∈ f '' C := ⟨y₁, hy₁C, h1 hy₁D⟩
      exact (hCc.image f f.continuous.continuousOn).Icc_subset h0in h1in
  refine ⟨f, h0, h1, hmem, hsurj, ?_, ?_⟩
  · intro t ht
    refine ⟨isClosed_singleton.preimage f.continuous, ?_, ?_⟩
    · by_cases ht0 : t = 0
      · subst ht0
        refine totallyDisconnected_mono hD₁td ?_
        intro y hy hyD₁
        have hf0 : f y = 0 := hy
        have hf1 : f y = 1 := h1 hyD₁
        linarith
      · refine totallyDisconnected_mono hD₀td ?_
        intro y hy hyD₀
        have hft : f y = t := hy
        have hf0 : f y = 0 := h0 hyD₀
        exact ht0 (hft.symm.trans hf0)
    · intro C hC hCc
      by_contra hCn
      have hCnt : C.Nontrivial := Set.not_subsingleton_iff.mp hCn
      have htmem : t ∈ f '' C := hsurj C hCc hCnt ▸ ht
      obtain ⟨y, hyC, hfy⟩ := htmem
      exact hC hyC hfy
  · intro a b hab C hC hCc
    by_contra hCn
    have hCnt : C.Nontrivial := Set.not_subsingleton_iff.mp hCn
    rcases hab with ha | hb
    · have h0in : (0 : ℝ) ∈ f '' C := hsurj C hCc hCnt ▸ left_mem_Icc.mpr zero_le_one
      obtain ⟨y, hyC, hfy⟩ := h0in
      have hyab : f y ∈ Icc a b := hC hyC
      linarith [hyab.1]
    · have h1in : (1 : ℝ) ∈ f '' C := hsurj C hCc hCnt ▸ right_mem_Icc.mpr zero_le_one
      obtain ⟨y, hyC, hfy⟩ := h1in
      have hyab : f y ∈ Icc a b := hC hyC
      linarith [hyab.2]

end TopologyByExample.Conj5WidelyConnectedTwoClosedCores
