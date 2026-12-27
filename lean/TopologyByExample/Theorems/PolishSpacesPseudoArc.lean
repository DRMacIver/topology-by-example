/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesPseudoArcBase
public import TopologyByExample.Theorems.PolishSpacesPseudoArcPatterns
import Mathlib.Tactic.TypeStar

/-!
# Polish study properties of the pseudo-arc

Re-exports `PolishSpacesPseudoArcBase` and `PolishSpacesPseudoArcPatterns` and
completes Bing's 1-endpoint and 2-endpoint unfolding theorems, Cantor back-and-forth,
homogeneity (`pseudoArc_homogeneous`), and non-rigidity (`pseudoArc_not_rigid`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. Codex (OpenAI's AI model)
generalized the endpoint and chain matching lemmas under the direction of Lucas Wiman.
It was split across three modules by Antigravity (Google's AI model) working under
the direction of David R. MacIver. Codex generalised the back-and-forth to prescribed
starting chains and to pairs of continua under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.PseudoArcChains

namespace TopologyByExample.PolishSpaces

/-! ### 5. Bing's 1-endpoint and 2-endpoint unfolding theorems -/

/-- The exclusive tip of the first link of a taut covering chain. -/
private def TautCoverChain.tipZero {X : Type*} [TopologicalSpace X] (C : TautCoverChain X) :
    Set X :=
  (⋃ (i : Fin C.length), ⋃ (_ : 1 ≤ i.val), C.link i)ᶜ

/-- The exclusive tip of the last link of a taut covering chain. -/
private def TautCoverChain.tipLast {X : Type*} [TopologicalSpace X] (C : TautCoverChain X) :
    Set X :=
  (⋃ (i : Fin C.length), ⋃ (_ : i.val < C.length - 1), C.link i)ᶜ

private theorem TautCoverChain.isClosed_tipZero {X : Type*} [TopologicalSpace X]
    (C : TautCoverChain X) : IsClosed C.tipZero :=
  (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ C.isOpen_link i).isClosed_compl

private theorem TautCoverChain.isClosed_tipLast {X : Type*} [TopologicalSpace X]
    (C : TautCoverChain X) : IsClosed C.tipLast :=
  (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ C.isOpen_link i).isClosed_compl

private theorem TautCoverChain.tipZero_subset_link_zero {X : Type*} [TopologicalSpace X]
    (C : TautCoverChain X) : C.tipZero ⊆ C.link ⟨0, C.length_pos⟩ := by
  intro x hx
  obtain ⟨i, hi⟩ := C.exists_mem x
  have hi0 : i = ⟨0, C.length_pos⟩ := Fin.ext (by
    dsimp only; by_contra hne
    exact hx (mem_iUnion₂.mpr ⟨i, by omega, hi⟩))
  exact hi0 ▸ hi

private theorem TautCoverChain.tipLast_subset_link_last {X : Type*} [TopologicalSpace X]
    (C : TautCoverChain X) :
    C.tipLast ⊆ C.link ⟨C.length - 1, Nat.sub_lt C.length_pos one_pos⟩ := by
  intro x hx
  obtain ⟨i, hi⟩ := C.exists_mem x
  have hil : i = ⟨C.length - 1, Nat.sub_lt C.length_pos one_pos⟩ := Fin.ext (by
    dsimp only; by_contra hne
    have := i.isLt
    exact hx (mem_iUnion₂.mpr ⟨i, by omega, hi⟩))
  exact hil ▸ hi

private theorem TautCoverChain.tipZero_rev {X : Type*} [TopologicalSpace X]
    (C : TautCoverChain X) : C.rev.tipZero = C.tipLast := by
  ext x
  simp only [TautCoverChain.tipZero, TautCoverChain.tipLast, mem_compl_iff, mem_iUnion, not_exists]
  constructor
  · intro h i hi hxi
    have hiLt := i.isLt
    have hpos := C.length_pos
    have hrev := h ⟨C.length - 1 - i.val, by dsimp only [rev]; omega⟩
      (by dsimp only; omega)
    apply hrev
    have hidx : C.length - 1 - (C.length - 1 - i.val) = i.val := by omega
    simpa only [rev, hidx, Fin.eta] using hxi
  · intro h i hi hxi
    have hiLt : i.val < C.length := i.isLt
    have hpos := C.length_pos
    exact h ⟨C.length - 1 - i.val, by omega⟩ (by dsimp only; omega) hxi

private theorem TautCoverChain.tipLast_rev {X : Type*} [TopologicalSpace X]
    (C : TautCoverChain X) : C.rev.tipLast = C.tipZero := by
  ext x
  simp only [TautCoverChain.tipZero, TautCoverChain.tipLast, mem_compl_iff, mem_iUnion, not_exists]
  constructor
  · intro h i hi hxi
    have hiLt := i.isLt
    have hpos := C.length_pos
    have hrev := h ⟨C.length - 1 - i.val, by dsimp only [rev]; omega⟩
      (by dsimp only [rev]; omega)
    apply hrev
    have hidx : C.length - 1 - (C.length - 1 - i.val) = i.val := by omega
    simpa only [rev, hidx, Fin.eta] using hxi
  · intro h i hi hxi
    have hiLt : i.val < C.length := i.isLt
    have hpos := C.length_pos
    exact h ⟨C.length - 1 - i.val, by omega⟩ (by dsimp only [rev] at hi ⊢; omega) hxi

/-- In a connected T1 nontrivial space, no point is isolated, so every nonempty open set meets
the complement of any singleton. -/
private theorem exists_mem_diff_singleton {X : Type*} [TopologicalSpace X]
    [ConnectedSpace X] [T1Space X] [Nontrivial X] {U : Set X} (hU : IsOpen U) (hUne : U.Nonempty)
    (p : X) : (U \ {p}).Nonempty := by
  by_contra h
  rw [Set.not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
  have hUp : U = {p} := subset_antisymm h (singleton_subset_iff.mpr (by
    obtain ⟨x, hx⟩ := hUne; exact mem_singleton_iff.mp (h hx) ▸ hx))
  have hclopen : IsClopen ({p} : Set X) := ⟨isClosed_singleton, hUp ▸ hU⟩
  rcases isClopen_iff.mp hclopen with hemp | huniv
  · exact (singleton_nonempty p).ne_empty hemp
  · obtain ⟨q, hq⟩ := exists_ne p
    exact hq (mem_singleton_iff.mp (huniv ▸ mem_univ q))

/-- Removing `p` from link `1` makes `p` exclusive to link `0` without changing any other link or
increasing the mesh. -/
private theorem TautCoverChain.make_exclusive_zero {X : Type*} [MetricSpace X]
    [ConnectedSpace X] [Nontrivial X] (C : TautCoverChain X) (hC : 2 ≤ C.length)
    {p : X} (hp : p ∈ C.link ⟨0, by omega⟩) :
    ∃ (C' : TautCoverChain X) (hlen : C'.length = C.length),
      (∀ i : Fin C'.length, C'.link i ⊆ C.link ⟨i.val, by have := i.isLt; omega⟩) ∧
      (∀ i : Fin C'.length, i.val ≠ 1 → C'.link i = C.link ⟨i.val, by have := i.isLt; omega⟩) ∧
      (∀ s : Fin C'.length, p ∈ C'.link s → s.val = 0) := by
  let linkFn : Fin C.length → Set X := fun i ↦ if i.val = 1 then C.link i \ {p} else C.link i
  have hsub : ∀ i, linkFn i ⊆ C.link i := fun i ↦ by
    dsimp only [linkFn]; split_ifs
    · exact sdiff_subset
    · exact Subset.rfl
  let C' : TautCoverChain X :=
    { length := C.length
      length_pos := C.length_pos
      link := linkFn
      isOpen_link := fun i ↦ by
        dsimp only [linkFn]; split_ifs
        · exact (C.isOpen_link i).sdiff isClosed_singleton
        · exact C.isOpen_link i
      inter_nonempty := fun i j ↦ by
        constructor
        · rintro ⟨x, hxi, hxj⟩
          exact (C.inter_nonempty i j).mp ⟨x, hsub i hxi, hsub j hxj⟩
        · intro hij
          have hne := (C.inter_nonempty i j).mpr hij
          obtain ⟨x, hx, hxp⟩ := exists_mem_diff_singleton
            ((C.isOpen_link i).inter (C.isOpen_link j)) hne p
          refine ⟨x, ?_, ?_⟩
          · dsimp only [linkFn]; split_ifs
            · exact ⟨hx.1, hxp⟩
            · exact hx.1
          · dsimp only [linkFn]; split_ifs
            · exact ⟨hx.2, hxp⟩
            · exact hx.2
      cover := fun x _ ↦ by
        by_cases hxp : x = p
        · subst hxp
          exact mem_iUnion.mpr ⟨⟨0, C.length_pos⟩, by simp [linkFn, hp]⟩
        · obtain ⟨i, hi⟩ := C.exists_mem x
          refine mem_iUnion.mpr ⟨i, ?_⟩
          dsimp only [linkFn]; split_ifs
          · exact ⟨hi, hxp⟩
          · exact hi
      taut := fun i j ⟨x, hxi, hxj⟩ ↦
        C.taut i j ⟨x, closure_mono (hsub i) hxi, closure_mono (hsub j) hxj⟩ }
  refine ⟨C', rfl, hsub, fun i hi ↦ by dsimp [C', linkFn]; simp [hi], fun s hs ↦ ?_⟩
  have hle1 : s.val ≤ 1 := by
    have h0s := (C.inter_nonempty ⟨0, by omega⟩ s).mp ⟨p, hp, hsub s hs⟩
    exact h0s.2
  have hne1 : s.val ≠ 1 := fun h1 ↦ by
    dsimp only [C', linkFn] at hs; simp only [h1, ↓reduceIte] at hs; exact hs.2 rfl
  omega

/-- Drop redundant first or last links of a taut covering chain until both exclusive tips are
nonempty, provided no single link covers the whole space. -/
private theorem TautCoverChain.trim_ends {X : Type*} [MetricSpace X] :
    ∀ (n : ℕ) (C : TautCoverChain X), C.length = n →
      (∀ i : Fin C.length, C.link i ≠ univ) →
      ∃ C' : TautCoverChain X, 2 ≤ C'.length ∧
        (∀ ε, C.HasMesh ε → C'.HasMesh ε) ∧
        C'.tipZero.Nonempty ∧ C'.tipLast.Nonempty := by
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro C hlen hproper
    have hlen2 : 2 ≤ C.length := by
      by_contra hlt
      have h1 : C.length = 1 := by have := C.length_pos; omega
      apply hproper ⟨0, C.length_pos⟩
      ext x; simp only [mem_univ, iff_true]
      obtain ⟨i, hi⟩ := C.exists_mem x
      have : i = ⟨0, C.length_pos⟩ := Fin.ext (by have := i.isLt; omega)
      exact this ▸ hi
    by_cases h0 : C.tipZero.Nonempty
    · by_cases hl : C.tipLast.Nonempty
      · exact ⟨C, hlen2, fun _ h ↦ h, h0, hl⟩
      · have hcov_drop : ∀ x : X, ∃ i : Fin (C.length - 1),
            x ∈ C.link ⟨i.val, by have := i.isLt; omega⟩ := by
          intro x
          obtain ⟨i, hi⟩ := C.exists_mem x
          by_cases hil : i.val < C.length - 1
          · exact ⟨⟨i.val, hil⟩, hi⟩
          · have hnot : x ∉ C.tipLast := fun hx ↦ hl ⟨x, hx⟩
            rw [TautCoverChain.tipLast, mem_compl_iff, not_not] at hnot
            obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hnot
            exact ⟨⟨j.val, hj⟩, hxj⟩
        let D : TautCoverChain X :=
          { length := C.length - 1
            length_pos := by omega
            link := fun i ↦ C.link ⟨i.val, by have := i.isLt; omega⟩
            isOpen_link := fun i ↦ C.isOpen_link _
            inter_nonempty := fun i j ↦ by
              rw [C.inter_nonempty]
            cover := fun x _ ↦ mem_iUnion.mpr (hcov_drop x)
            taut := fun i j hij ↦ C.taut _ _ hij }
        obtain ⟨C', hC'2, hC'mesh, hC'0, hC'l⟩ := ih (C.length - 1) (by omega) D rfl
          (fun i ↦ hproper ⟨i.val, by have hi : i.val < C.length - 1 := i.isLt; omega⟩)
        exact ⟨C', hC'2, fun ε hε ↦ hC'mesh ε fun i ↦
          hε ⟨i.val, by have hi : i.val < C.length - 1 := i.isLt; omega⟩, hC'0, hC'l⟩
    · have hcov_drop : ∀ x : X, ∃ i : Fin (C.length - 1),
          x ∈ C.link ⟨i.val + 1, by have := i.isLt; omega⟩ := by
        intro x
        obtain ⟨i, hi⟩ := C.exists_mem x
        by_cases hi0 : 1 ≤ i.val
        · exact ⟨⟨i.val - 1, by have := i.isLt; omega⟩,
            by convert hi using 2; exact Fin.ext (by dsimp only; omega)⟩
        · have hnot : x ∉ C.tipZero := fun hx ↦ h0 ⟨x, hx⟩
          rw [TautCoverChain.tipZero, mem_compl_iff, not_not] at hnot
          obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hnot
          exact ⟨⟨j.val - 1, by have := j.isLt; omega⟩,
            by convert hxj using 2; exact Fin.ext (by dsimp only; omega)⟩
      let D : TautCoverChain X :=
        { length := C.length - 1
          length_pos := by omega
          link := fun i ↦ C.link ⟨i.val + 1, by have := i.isLt; omega⟩
          isOpen_link := fun i ↦ C.isOpen_link _
          inter_nonempty := fun i j ↦ by
            rw [C.inter_nonempty]; dsimp only; omega
          cover := fun x _ ↦ mem_iUnion.mpr (hcov_drop x)
          taut := fun i j hij ↦ by
            have := C.taut ⟨i.val + 1, by have := i.isLt; omega⟩
              ⟨j.val + 1, by have := j.isLt; omega⟩ hij
            dsimp only at this; omega }
      obtain ⟨C', hC'2, hC'mesh, hC'0, hC'l⟩ := ih (C.length - 1) (by omega) D rfl
        (fun i ↦ hproper ⟨i.val + 1, by have hi : i.val < C.length - 1 := i.isLt; omega⟩)
      exact ⟨C', hC'2, fun ε hε ↦ hC'mesh ε fun i ↦
        hε ⟨i.val + 1, by have hi : i.val < C.length - 1 := i.isLt; omega⟩, hC'0, hC'l⟩

/-- Normality helper: closed `F` inside open `U` has an open neighborhood whose closure lies in
`U`. -/
private theorem exists_open_closure_subset {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {F U : Set X} (hFc : IsClosed F) (hUo : IsOpen U) (hFU : F ⊆ U) :
    ∃ V : Set X, IsOpen V ∧ F ⊆ V ∧ closure V ⊆ U := by
  obtain ⟨V, W, hVo, hWo, hFV, hUW, hdisj⟩ := normal_separation hFc hUo.isClosed_compl
    (Set.disjoint_compl_right_iff_subset.mpr hFU)
  refine ⟨V, hVo, hFV, fun x hx ↦ ?_⟩
  by_contra hxU
  have hxW : x ∈ W := hUW hxU
  exact (hdisj.closure_left hWo).le_bot ⟨hx, hxW⟩

/-- Normality helper: disjoint closed sets `H₁ ⊆ U₁`, `H₂ ⊆ U₂` (with `U₁, U₂` open) admit open
neighborhoods `O₁ ⊆ U₁`, `O₂ ⊆ U₂` with disjoint closures. -/
private theorem exists_disjoint_open_closure_sep {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {H₁ H₂ U₁ U₂ : Set X} (hH₁ : IsClosed H₁) (hH₂ : IsClosed H₂)
    (hU₁ : IsOpen U₁) (hU₂ : IsOpen U₂) (h1 : H₁ ⊆ U₁) (h2 : H₂ ⊆ U₂) (hdisj : Disjoint H₁ H₂) :
    ∃ O₁ O₂ : Set X, IsOpen O₁ ∧ IsOpen O₂ ∧ H₁ ⊆ O₁ ∧ O₁ ⊆ U₁ ∧ H₂ ⊆ O₂ ∧ O₂ ⊆ U₂ ∧
      Disjoint (closure O₁) (closure O₂) := by
  obtain ⟨A, B, hAo, hBo, hH₁A, hH₂B, hAB⟩ := normal_separation hH₁ hH₂ hdisj
  obtain ⟨O₁', hO₁'o, hH₁O₁', hclO₁'A⟩ := exists_open_closure_subset hH₁ hAo hH₁A
  let O₁ := O₁' ∩ U₁
  have hclO₁A : closure O₁ ⊆ A := (closure_mono inter_subset_left).trans hclO₁'A
  have hdisj2 : Disjoint (closure O₁) H₂ := hAB.mono hclO₁A hH₂B
  obtain ⟨O₂', hO₂'o, hH₂O₂', hclO₂'⟩ :=
    exists_open_closure_subset hH₂ isClosed_closure.isOpen_compl
      (Set.disjoint_left.mp hdisj2.symm)
  let O₂ := O₂' ∩ U₂
  refine ⟨O₁, O₂, hO₁'o.inter hU₁, hO₂'o.inter hU₂, subset_inter hH₁O₁' h1, inter_subset_right,
    subset_inter hH₂O₂' h2, inter_subset_right, ?_⟩
  rw [Set.disjoint_left]
  intro x hx1 hx2
  exact (hclO₂' (closure_mono inter_subset_left hx2)) hx1

/-- Connected-set chain-intersection lemma: if a preconnected set `K` is covered by links `1..n`
of a taut chain `E` and meets both link `1` and link `n`, then `K` meets every adjacent overlap
`E.link i ∩ E.link (i + 1)` for `1 ≤ i < n`. -/
private theorem connected_chain_inter {X : Type*} [TopologicalSpace X] (E : TautCoverChain X)
    {n : ℕ} (hn1 : 1 ≤ n) (hn : n < E.length) {K : Set X} (hK : IsPreconnected K)
    (hKsub : K ⊆ ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ n), E.link i)
    (hK1 : (K ∩ E.link ⟨1, by omega⟩).Nonempty) (hKn : (K ∩ E.link ⟨n, hn⟩).Nonempty)
    (i : ℕ) (hi1 : 1 ≤ i) (hin : i < n) :
    (K ∩ (E.link ⟨i, by omega⟩ ∩ E.link ⟨i + 1, by omega⟩)).Nonempty := by
  let U : Set X := ⋃ (s : Fin E.length), ⋃ (_ : 1 ≤ s.val ∧ s.val ≤ i), E.link s
  let V : Set X := ⋃ (s : Fin E.length), ⋃ (_ : i + 1 ≤ s.val ∧ s.val ≤ n), E.link s
  have hUo : IsOpen U := isOpen_iUnion fun s ↦ isOpen_iUnion fun _ ↦ E.isOpen_link s
  have hVo : IsOpen V := isOpen_iUnion fun s ↦ isOpen_iUnion fun _ ↦ E.isOpen_link s
  have hKUV : K ⊆ U ∪ V := fun x hx ↦ by
    obtain ⟨s, ⟨hs1, hsn⟩, hxs⟩ := mem_iUnion₂.mp (hKsub hx)
    by_cases hsi : s.val ≤ i
    · exact Or.inl (mem_iUnion₂.mpr ⟨s, ⟨hs1, hsi⟩, hxs⟩)
    · exact Or.inr (mem_iUnion₂.mpr ⟨s, ⟨by omega, hsn⟩, hxs⟩)
  have hKU : (K ∩ U).Nonempty := by
    obtain ⟨x, hxK, hx1⟩ := hK1
    exact ⟨x, hxK, mem_iUnion₂.mpr ⟨⟨1, by omega⟩, ⟨le_rfl, hi1⟩, hx1⟩⟩
  have hKV : (K ∩ V).Nonempty := by
    obtain ⟨x, hxK, hxn⟩ := hKn
    exact ⟨x, hxK, mem_iUnion₂.mpr ⟨⟨n, hn⟩, ⟨by dsimp only; omega, le_rfl⟩, hxn⟩⟩
  obtain ⟨x, hxK, hxU, hxV⟩ := hK U V hUo hVo hKUV hKU hKV
  obtain ⟨s, ⟨hs1, hsi⟩, hxs⟩ := mem_iUnion₂.mp hxU
  obtain ⟨t, ⟨hti, htn⟩, hxt⟩ := mem_iUnion₂.mp hxV
  have hst := (E.inter_nonempty s t).mp ⟨x, hxs, hxt⟩
  have hs_eq : s = ⟨i, by omega⟩ := Fin.ext (by dsimp only; omega)
  have ht_eq : t = ⟨i + 1, by omega⟩ := Fin.ext (by dsimp only; omega)
  exact ⟨x, hxK, hs_eq ▸ hxs, ht_eq ▸ hxt⟩

/-- Helper: given the separated open sets `O₁, O₂` and the two connecting continua `Z, Y` for
an unfolding step at link `0`, construct the unfolded taut covering chain `E'`. -/
private theorem TautCoverChain.unfold_at_zero_build {X : Type*} [MetricSpace X]
    (E : TautCoverChain X) (hE : 3 ≤ E.length)
    {V₀ H₁ H₂ O₁ O₂ Z Y : Set X} (hH12_cov : H₁ ∪ H₂ = V₀ᶜ)
    (hO₁o : IsOpen O₁) (hO₂o : IsOpen O₂)
    (hH₁O₁ : H₁ ⊆ O₁) (hH₂O₂ : H₂ ⊆ O₂) (hclO12 : Disjoint (closure O₁) (closure O₂))
    (hclV₀ : closure V₀ ⊆ E.link ⟨0, by omega⟩)
    {k : ℕ} (hk1 : 1 ≤ k) (hkM : k < E.length - 1)
    (hH₁U₁ : H₁ ⊆ ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ k), E.link i)
    (hH₂U₂ : H₂ ⊆ ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val), E.link i)
    (hZconn : IsPreconnected Z) (hZH₁ : Z ⊆ H₁)
    (hZ_E0 : (Z ∩ E.link ⟨0, by omega⟩).Nonempty)
    (hZ_E1 : (Z ∩ E.link ⟨1, by omega⟩).Nonempty)
    (hZ_Ek : (Z ∩ E.link ⟨k, by omega⟩).Nonempty)
    (hYconn : IsPreconnected Y) (hYH₂ : Y ⊆ H₂)
    (hY_E0 : (Y ∩ E.link ⟨0, by omega⟩).Nonempty)
    (hY_E1 : (Y ∩ E.link ⟨1, by omega⟩).Nonempty)
    (hY_EM : (Y ∩ E.link ⟨E.length - 1, by omega⟩).Nonempty) :
    ∃ (E' : TautCoverChain X) (hE'len : E'.length = k + (E.length - 1) + 1),
      ∀ r : Fin E'.length, E'.link r =
        if h1 : r.val < k then E.link ⟨k - r.val, by omega⟩ ∩ O₁
        else if h2 : r.val = k then E.link ⟨0, by omega⟩
        else E.link ⟨r.val - k, by have := r.isLt; omega⟩ ∩ O₂ := by
  let M := E.length - 1
  let L' := k + M + 1
  let linkFn : Fin L' → Set X := fun r ↦
    if h1 : r.val < k then E.link ⟨k - r.val, by omega⟩ ∩ O₁
    else if h2 : r.val = k then E.link ⟨0, by omega⟩
    else E.link ⟨r.val - k, by have := r.isLt; omega⟩ ∩ O₂
  have hZsub : Z ⊆ ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ k), E.link i :=
    hZH₁.trans hH₁U₁
  have htaut' : ∀ a b : Fin L', (closure (linkFn a) ∩ closure (linkFn b)).Nonempty →
      a.val ≤ b.val + 1 ∧ b.val ≤ a.val + 1 := by
    intro a b ⟨x, hxa, hxb⟩
    dsimp only [linkFn] at hxa hxb
    split_ifs at hxa hxb with ha1 ha2 hb1 hb2
    · have := E.taut ⟨k - a.val, by omega⟩ ⟨k - b.val, by omega⟩
        ⟨x, closure_mono inter_subset_left hxa, closure_mono inter_subset_left hxb⟩
      dsimp only at this; omega
    · have := E.taut ⟨k - a.val, by omega⟩ ⟨0, by omega⟩
        ⟨x, closure_mono inter_subset_left hxa, hxb⟩
      dsimp only at this; omega
    · exact False.elim (Set.disjoint_left.mp hclO12
        (closure_mono inter_subset_right hxa) (closure_mono inter_subset_right hxb))
    · have := E.taut ⟨0, by omega⟩ ⟨k - b.val, by omega⟩
        ⟨x, hxa, closure_mono inter_subset_left hxb⟩
      dsimp only at this; omega
    · omega
    · have := E.taut ⟨0, by omega⟩ ⟨b.val - k, by have := b.isLt; omega⟩
        ⟨x, hxa, closure_mono inter_subset_left hxb⟩
      dsimp only at this; omega
    · exact False.elim (Set.disjoint_left.mp hclO12
        (closure_mono inter_subset_right hxb) (closure_mono inter_subset_right hxa))
    · have := E.taut ⟨a.val - k, by have := a.isLt; omega⟩ ⟨0, by omega⟩
        ⟨x, closure_mono inter_subset_left hxa, hxb⟩
      dsimp only at this; omega
    · have := E.taut ⟨a.val - k, by have := a.isLt; omega⟩ ⟨b.val - k, by have := b.isLt; omega⟩
        ⟨x, closure_mono inter_subset_left hxa, closure_mono inter_subset_left hxb⟩
      dsimp only at this; omega
  have hadj' : ∀ r : ℕ, (hr : r + 1 < L') →
      (linkFn ⟨r, by omega⟩ ∩ linkFn ⟨r + 1, hr⟩).Nonempty := by
    intro r hr
    by_cases hrk : r + 1 < k
    · obtain ⟨x, hxZ, hx1, hx2⟩ := connected_chain_inter E hk1 (by omega)
        hZconn hZsub hZ_E1 hZ_Ek (k - (r + 1)) (by omega) (by omega)
      refine ⟨x, ?_, ?_⟩
      · dsimp only [linkFn]; simp only [show r < k by omega, ↓reduceDIte]
        have heq : (⟨k - (r + 1) + 1, by omega⟩ : Fin E.length) = ⟨k - r, by omega⟩ :=
          Fin.ext (by dsimp only; omega)
        exact ⟨heq ▸ hx2, hH₁O₁ (hZH₁ hxZ)⟩
      · dsimp only [linkFn]; simp only [hrk, ↓reduceDIte]
        exact ⟨hx1, hH₁O₁ (hZH₁ hxZ)⟩
    · by_cases hrk1 : r + 1 = k
      · obtain ⟨x, hxZ, hx0⟩ := hZ_E0
        obtain ⟨i, ⟨hi1, _⟩, hxi⟩ := mem_iUnion₂.mp (hZsub hxZ)
        have h0i := (E.inter_nonempty ⟨0, by omega⟩ i).mp ⟨x, hx0, hxi⟩
        have hi1_eq : i = ⟨1, by omega⟩ := Fin.ext (by dsimp only at h0i ⊢; omega)
        refine ⟨x, ?_, ?_⟩
        · dsimp only [linkFn]; simp only [show r < k by omega, ↓reduceDIte]
          have heq : (⟨1, by omega⟩ : Fin E.length) = ⟨k - r, by omega⟩ :=
            Fin.ext (by dsimp only; omega)
          exact ⟨heq ▸ hi1_eq ▸ hxi, hH₁O₁ (hZH₁ hxZ)⟩
        · dsimp only [linkFn]; simpa only [hrk1, lt_self_iff_false, ↓reduceDIte] using hx0
      · by_cases hrk2 : r = k
        · obtain ⟨x, hxY, hx0⟩ := hY_E0
          obtain ⟨i, hi1, hxi⟩ := mem_iUnion₂.mp (hH₂U₂ (hYH₂ hxY))
          have h0i := (E.inter_nonempty ⟨0, by omega⟩ i).mp ⟨x, hx0, hxi⟩
          have hi1_eq : i = ⟨1, by omega⟩ := Fin.ext (by dsimp only at h0i ⊢; omega)
          refine ⟨x, ?_, ?_⟩
          · dsimp only [linkFn]; simpa only [hrk2, lt_self_iff_false, ↓reduceDIte] using hx0
          · dsimp only [linkFn]
            simp only [show ¬(r + 1 < k) by omega, show ¬(r + 1 = k) by omega, ↓reduceDIte]
            have heq : (⟨1, by omega⟩ : Fin E.length) = ⟨r + 1 - k, by omega⟩ :=
              Fin.ext (by dsimp only; omega)
            exact ⟨heq ▸ hi1_eq ▸ hxi, hH₂O₂ (hYH₂ hxY)⟩
        · have hYsub : Y ⊆ ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ M), E.link i := by
            intro z hz
            obtain ⟨i, hi1, hzi⟩ := mem_iUnion₂.mp (hH₂U₂ (hYH₂ hz))
            exact mem_iUnion₂.mpr ⟨i, ⟨hi1, by have := i.isLt; omega⟩, hzi⟩
          obtain ⟨x, hxY, hx1, hx2⟩ := connected_chain_inter E (by omega) (by omega)
            hYconn hYsub hY_E1 hY_EM (r - k) (by omega) (by omega)
          refine ⟨x, ?_, ?_⟩
          · dsimp only [linkFn]
            simp only [show ¬(r < k) by omega, show ¬(r = k) by omega, ↓reduceDIte]
            exact ⟨hx1, hH₂O₂ (hYH₂ hxY)⟩
          · dsimp only [linkFn]
            simp only [show ¬(r + 1 < k) by omega, show ¬(r + 1 = k) by omega, ↓reduceDIte]
            have heq : (⟨r - k + 1, by omega⟩ : Fin E.length) = ⟨r + 1 - k, by omega⟩ :=
              Fin.ext (by dsimp only; omega)
            exact ⟨heq ▸ hx2, hH₂O₂ (hYH₂ hxY)⟩
  let E' : TautCoverChain X :=
    { length := L'
      length_pos := by omega
      link := linkFn
      isOpen_link := fun r ↦ by
        dsimp only [linkFn]; split_ifs
        · exact (E.isOpen_link _).inter hO₁o
        · exact E.isOpen_link _
        · exact (E.isOpen_link _).inter hO₂o
      inter_nonempty := fun a b ↦ by
        constructor
        · rintro ⟨x, hxa, hxb⟩
          exact htaut' a b ⟨x, subset_closure hxa, subset_closure hxb⟩
        · rintro ⟨hab, hba⟩
          by_cases heq : a = b
          · subst heq
            by_cases ha : a.val + 1 < L'
            · obtain ⟨x, hx, _⟩ := hadj' a.val ha; exact ⟨x, hx, hx⟩
            · obtain ⟨x, _, hx⟩ := hadj' (a.val - 1) (by have := a.isLt; omega)
              have ha_eq : (⟨a.val - 1 + 1, by have := a.isLt; omega⟩ : Fin L') = a :=
                Fin.ext (by dsimp only; omega)
              exact ⟨x, ha_eq ▸ hx, ha_eq ▸ hx⟩
          · rcases lt_or_gt_of_ne (Fin.val_ne_of_ne heq) with hlt | hgt
            · have hb_eq : b = ⟨a.val + 1, by have := b.isLt; omega⟩ :=
                Fin.ext (by dsimp only; omega)
              rw [hb_eq]; exact hadj' a.val (by have := b.isLt; omega)
            · have ha_eq : a = ⟨b.val + 1, by have := a.isLt; omega⟩ :=
                Fin.ext (by dsimp only; omega)
              rw [ha_eq, inter_comm]; exact hadj' b.val (by have := a.isLt; omega)
      cover := fun x _ ↦ by
        by_cases hxV₀ : x ∈ V₀
        · refine mem_iUnion.mpr ⟨⟨k, by dsimp only; omega⟩, ?_⟩
          dsimp [linkFn]; simp only [lt_irrefl, ↓reduceDIte]; exact hclV₀ (subset_closure hxV₀)
        · have hx12 : x ∈ H₁ ∪ H₂ := hH12_cov.symm ▸ (hxV₀ : x ∈ V₀ᶜ)
          rcases hx12 with hx1 | hx2
          · obtain ⟨i, ⟨hi1, hik⟩, hxi⟩ := mem_iUnion₂.mp (hH₁U₁ hx1)
            refine mem_iUnion.mpr ⟨⟨k - i.val, by dsimp only [L', M]; omega⟩, ?_⟩
            dsimp [linkFn]; simp only [show k - i.val < k by omega, ↓reduceDIte]
            have heq : (⟨k - (k - i.val), by omega⟩ : Fin E.length) = i :=
              Fin.ext (by dsimp only; omega)
            exact ⟨heq.symm ▸ hxi, hH₁O₁ hx1⟩
          · obtain ⟨i, hi1, hxi⟩ := mem_iUnion₂.mp (hH₂U₂ hx2)
            refine mem_iUnion.mpr ⟨⟨k + i.val, by have := i.isLt; dsimp only [L', M]; omega⟩, ?_⟩
            dsimp only [add_lt_iff_neg_left, not_lt_zero, Nat.add_eq_left, linkFn]
            simp only [show ¬(k + i.val < k) by omega, show ¬(k + i.val = k) by omega, ↓reduceDIte]
            have heq : (⟨k + i.val - k, by have := i.isLt; omega⟩ : Fin E.length) = i :=
              Fin.ext (by dsimp only; omega)
            exact ⟨heq.symm ▸ hxi, hH₂O₂ hx2⟩
      taut := htaut' }
  exact ⟨E', rfl, fun _ ↦ rfl⟩

/-- Single unfolding step at link `0` of a taut covering chain `E`. Given an open `V₀ ⊇ tipZero`
with `closure V₀ ⊆ E.link 0` and a minimal `1 ≤ k < M` such that `Z := connectedComponentIn V₀ᶜ p`
is covered by `E.link 1 .. E.link k`, unfolds `E` into `[E_k ∩ O₁, ..., E_1 ∩ O₁, E_0, E_1 ∩ O₂,
..., E_M ∩ O₂]`, preserving mesh and keeping `tipLast` exclusive at the far end. -/
private theorem TautCoverChain.unfold_at_zero {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] (E : TautCoverChain X) (hE : 3 ≤ E.length)
    (hW₀ : E.tipZero.Nonempty) (hWM : E.tipLast.Nonempty)
    {V₀ : Set X} (hV₀o : IsOpen V₀) (hW₀V₀ : E.tipZero ⊆ V₀)
    (hclV₀ : closure V₀ ⊆ E.link ⟨0, by omega⟩)
    {p : X} (hp : p ∈ V₀ᶜ) {k : ℕ} (hk1 : 1 ≤ k) (hkM : k < E.length - 1)
    (hZsub : connectedComponentIn V₀ᶜ p ⊆
      ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ k), E.link i)
    (hZmin : 2 ≤ k → ¬(connectedComponentIn V₀ᶜ p ⊆
      ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ k - 1), E.link i)) :
    ∃ (E' : TautCoverChain X) (hE'len : E'.length = k + (E.length - 1) + 1),
      (∀ ε, E.HasMesh ε → E'.HasMesh ε) ∧
      (∀ y ∈ E.tipLast, ∀ r : Fin E'.length, y ∈ E'.link r → r.val = E'.length - 1) ∧
      E.tipLast ⊆ E'.tipLast ∧
      (connectedComponentIn V₀ᶜ p ⊆
        ⋃ (r : Fin E'.length), ⋃ (_ : r.val ≤ k - 1), E'.link r) ∧
      (k = 1 → p ∈ E'.link ⟨0, by omega⟩) ∧
      (2 ≤ k → (connectedComponentIn V₀ᶜ p ∩ E'.tipZero).Nonempty) := by
  let M := E.length - 1
  let Z := connectedComponentIn V₀ᶜ p
  let U₁ : Set X := ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ k), E.link i
  let U₂ : Set X := ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val), E.link i
  have hU₁o : IsOpen U₁ := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ E.isOpen_link i
  have hU₂o : IsOpen U₂ := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ E.isOpen_link i
  obtain ⟨H₁, H₂, hH₁c, hH₂c, hH12_disj, hH12_cov, hZH₁, hH₁U₁⟩ :=
    exists_clopen_separation_of_component_subset hV₀o.isClosed_compl hU₁o hp hZsub
  have hV₀c_sub : V₀ᶜ ⊆ U₂ := fun x hx ↦ by
    have : x ∉ E.tipZero := fun h ↦ hx (hW₀V₀ h)
    rwa [TautCoverChain.tipZero, mem_compl_iff, not_not] at this
  have hH₂U₂ : H₂ ⊆ U₂ := fun x hx ↦ hV₀c_sub (hH12_cov.symm ▸ Or.inr hx)
  obtain ⟨O₁, O₂, hO₁o, hO₂o, hH₁O₁, hO₁U₁, hH₂O₂, hO₂U₂, hclO12⟩ :=
    exists_disjoint_open_closure_sep hH₁c hH₂c hU₁o hU₂o hH₁U₁ hH₂U₂ hH12_disj
  have hV₀ne : V₀.Nonempty := hW₀.mono hW₀V₀
  have hZ_E0 : (Z ∩ E.link ⟨0, by omega⟩).Nonempty := by
    obtain ⟨x, hxZ, hxcl⟩ := connectedComponentIn_diff_inter_closure_nonempty
      isPreconnected_univ isCompact_univ hV₀o (by obtain ⟨v, hv⟩ := hV₀ne; exact ⟨v, trivial, hv⟩)
      (show p ∈ (univ : Set X) \ V₀ from ⟨trivial, hp⟩)
    have hxZ' : x ∈ Z := by rwa [show (univ : Set X) \ V₀ = V₀ᶜ from by ext; simp] at hxZ
    exact ⟨x, hxZ', hclV₀ hxcl⟩
  have hZ_E1 : (Z ∩ E.link ⟨1, by omega⟩).Nonempty := by
    obtain ⟨x, hxZ, hx0⟩ := hZ_E0
    obtain ⟨i, ⟨hi1, _⟩, hxi⟩ := mem_iUnion₂.mp (hZsub hxZ)
    have h0i := (E.inter_nonempty ⟨0, by omega⟩ i).mp ⟨x, hx0, hxi⟩
    have hi_eq : i = ⟨1, by omega⟩ := Fin.ext (by dsimp only at h0i ⊢; omega)
    exact ⟨x, hxZ, hi_eq ▸ hxi⟩
  have hZ_Ek : (Z ∩ E.link ⟨k, by omega⟩).Nonempty := by
    by_cases hk1' : k = 1
    · subst hk1'; exact hZ_E1
    · have hnot := hZmin (by omega)
      rw [Set.not_subset] at hnot
      obtain ⟨x, hxZ, hxnot⟩ := hnot
      obtain ⟨i, ⟨hi1, hik⟩, hxi⟩ := mem_iUnion₂.mp (hZsub hxZ)
      have hik_eq : i = ⟨k, by omega⟩ := Fin.ext (by
        dsimp only; by_contra hne; exact hxnot (mem_iUnion₂.mpr ⟨i, ⟨hi1, by omega⟩, hxi⟩))
      exact ⟨x, hxZ, hik_eq ▸ hxi⟩
  obtain ⟨q₀, hq₀M⟩ := hWM
  have hWM_sub_H₂ : E.tipLast ⊆ H₂ := fun y hy ↦ by
    have hyV₀c : y ∈ V₀ᶜ := fun hyV₀ ↦ by
      have hy0 := hclV₀ (subset_closure hyV₀)
      exact hy (mem_iUnion₂.mpr ⟨⟨0, by omega⟩, by dsimp only; omega, hy0⟩)
    rcases hH12_cov.symm ▸ hyV₀c with hy1 | hy2
    · exfalso
      obtain ⟨i, ⟨_, hik⟩, hyi⟩ := mem_iUnion₂.mp (hH₁U₁ hy1)
      exact hy (mem_iUnion₂.mpr ⟨i, by omega, hyi⟩)
    · exact hy2
  have hq₀V₀c : q₀ ∈ V₀ᶜ := hH12_cov.symm ▸ Or.inr (hWM_sub_H₂ hq₀M)
  let Y := connectedComponentIn V₀ᶜ q₀
  have hY_H₂ : Y ⊆ H₂ := by
    have hconn : IsPreconnected Y := isPreconnected_connectedComponentIn
    have hY_sub : Y ⊆ H₁ ∪ H₂ := (connectedComponentIn_subset V₀ᶜ q₀).trans hH12_cov.symm.subset
    by_contra hnot
    rw [Set.not_subset] at hnot
    obtain ⟨y, hyY, hynot2⟩ := hnot
    have hcov : Y ⊆ H₂ᶜ ∪ H₁ᶜ := fun z hz ↦ by
      rcases hY_sub hz with hz1 | hz2
      · exact Or.inl fun hz2 ↦ Set.disjoint_left.mp hH12_disj hz1 hz2
      · exact Or.inr fun hz1 ↦ Set.disjoint_left.mp hH12_disj hz1 hz2
    obtain ⟨z, hzY, hznot2, hznot1⟩ := hconn H₂ᶜ H₁ᶜ hH₂c.isOpen_compl hH₁c.isOpen_compl hcov
      ⟨y, hyY, hynot2⟩ ⟨q₀, mem_connectedComponentIn hq₀V₀c,
        fun h1 ↦ Set.disjoint_left.mp hH12_disj h1 (hWM_sub_H₂ hq₀M)⟩
    rcases hY_sub hzY with hz1 | hz2
    · exact hznot1 hz1
    · exact hznot2 hz2
  have hY_E0 : (Y ∩ E.link ⟨0, by omega⟩).Nonempty := by
    obtain ⟨x, hxY, hxcl⟩ := connectedComponentIn_diff_inter_closure_nonempty
      isPreconnected_univ isCompact_univ hV₀o (by obtain ⟨v, hv⟩ := hV₀ne; exact ⟨v, trivial, hv⟩)
      (show q₀ ∈ (univ : Set X) \ V₀ from ⟨trivial, hq₀V₀c⟩)
    have hxY' : x ∈ Y := by rwa [show (univ : Set X) \ V₀ = V₀ᶜ from by ext; simp] at hxY
    exact ⟨x, hxY', hclV₀ hxcl⟩
  have hY_E1 : (Y ∩ E.link ⟨1, by omega⟩).Nonempty := by
    obtain ⟨x, hxY, hx0⟩ := hY_E0
    obtain ⟨i, hi1, hxi⟩ := mem_iUnion₂.mp (hH₂U₂ (hY_H₂ hxY))
    have h0i := (E.inter_nonempty ⟨0, by omega⟩ i).mp ⟨x, hx0, hxi⟩
    have hi_eq : i = ⟨1, by omega⟩ := Fin.ext (by dsimp only at h0i ⊢; omega)
    exact ⟨x, hxY, hi_eq ▸ hxi⟩
  have hY_EM : (Y ∩ E.link ⟨M, by omega⟩).Nonempty :=
    ⟨q₀, mem_connectedComponentIn hq₀V₀c, E.tipLast_subset_link_last hq₀M⟩
  obtain ⟨E', hE'len, hE'link⟩ := E.unfold_at_zero_build hE hH12_cov hO₁o hO₂o hH₁O₁ hH₂O₂ hclO12
    hclV₀ hk1 hkM hH₁U₁ hH₂U₂ isPreconnected_connectedComponentIn hZH₁ hZ_E0 hZ_E1 hZ_Ek
    isPreconnected_connectedComponentIn hY_H₂ hY_E0 hY_E1 hY_EM
  have hWM_excl : ∀ y ∈ E.tipLast, ∀ r : Fin E'.length, y ∈ E'.link r → r.val = E'.length - 1 := by
    intro y hy r hyr
    have hyH₂ : y ∈ H₂ := hWM_sub_H₂ hy
    rw [hE'link r] at hyr
    split_ifs at hyr with h1 h2
    · exact False.elim (Set.disjoint_left.mp hclO12
        (subset_closure hyr.2) (subset_closure (hH₂O₂ hyH₂)))
    · exact False.elim (hy (mem_iUnion₂.mpr ⟨⟨0, by omega⟩, by dsimp only; omega, hyr⟩))
    · by_contra hne
      have hrLt := r.isLt
      exact hy (mem_iUnion₂.mpr ⟨⟨r.val - k, by omega⟩, by dsimp only; omega, hyr.1⟩)
  refine ⟨E', hE'len, ?_, hWM_excl, ?_, ?_, ?_, ?_⟩
  · intro ε hε r x hx y hy
    rw [hE'link r] at hx hy
    split_ifs at hx hy
    · exact hε _ x hx.1 y hy.1
    · exact hε _ x hx y hy
    · exact hε _ x hx.1 y hy.1
  · intro y hy
    rw [TautCoverChain.tipLast, mem_compl_iff]
    intro hmem
    obtain ⟨r, hr, hyr⟩ := mem_iUnion₂.mp hmem
    have := hWM_excl y hy r hyr; omega
  · intro z hz
    obtain ⟨i, ⟨hi1, hik⟩, hzi⟩ := mem_iUnion₂.mp (hZsub hz)
    refine mem_iUnion₂.mpr ⟨⟨k - i.val, by omega⟩, by dsimp only; omega, ?_⟩
    rw [hE'link ⟨k - i.val, by omega⟩]
    simp only [show k - i.val < k by omega, ↓reduceDIte]
    have heq : (⟨k - (k - i.val), by omega⟩ : Fin E.length) = i := Fin.ext (by dsimp only; omega)
    exact ⟨heq.symm ▸ hzi, hH₁O₁ (hZH₁ hz)⟩
  · intro hk1'
    have hpZ : p ∈ Z := mem_connectedComponentIn hp
    obtain ⟨i, ⟨hi1, hik⟩, hpi⟩ := mem_iUnion₂.mp (hZsub hpZ)
    have hi_eq : i = ⟨k, by omega⟩ := Fin.ext (by dsimp only; omega)
    rw [hE'link ⟨0, by omega⟩]
    simp only [show 0 < k by omega, ↓reduceDIte]
    have heq : (⟨k - 0, by omega⟩ : Fin E.length) = ⟨k, by omega⟩ := Fin.ext (by simp)
    exact ⟨heq ▸ hi_eq ▸ hpi, hH₁O₁ (hZH₁ hpZ)⟩
  · intro hk2
    have hnot := hZmin hk2
    rw [Set.not_subset] at hnot
    obtain ⟨z, hzZ, hznot⟩ := hnot
    obtain ⟨i, ⟨hi1, hik⟩, hzi⟩ := mem_iUnion₂.mp (hZsub hzZ)
    have hi_eq : i = ⟨k, by omega⟩ := Fin.ext (by
      dsimp only; by_contra hne; exact hznot (mem_iUnion₂.mpr ⟨i, ⟨hi1, by omega⟩, hzi⟩))
    refine ⟨z, hzZ, ?_⟩
    rw [TautCoverChain.tipZero, mem_compl_iff]
    intro hmem
    obtain ⟨r, hr1, hzr⟩ := mem_iUnion₂.mp hmem
    rw [hE'link r] at hzr
    split_ifs at hzr with h1 h2
    · exact hznot (mem_iUnion₂.mpr
        ⟨⟨k - r.val, by omega⟩, ⟨by dsimp only; omega, by dsimp only; omega⟩, hzr.1⟩)
    · have h0k := (E.inter_nonempty ⟨0, by omega⟩ ⟨k, by omega⟩).mp ⟨z, hzr, hi_eq ▸ hzi⟩
      dsimp only at h0k; omega
    · exact Set.disjoint_left.mp hclO12
        (subset_closure (hH₁O₁ (hZH₁ hzZ))) (subset_closure hzr.2)

/-- Inductive prefix unfolding: if a subcontinuum `K` containing `p` lies in `E.link 0 .. E.link m`
(`m < E.length - 1`) and meets `E.tipZero`, we can unfold `E` at the `0`-end without disturbing
`E.tipLast` until `p ∈ F.link 0`. -/
private theorem unfold_prefix_ind {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    (hNest : HasNestedSubcontinua X) (p : X) :
    ∀ (m : ℕ) (E : TautCoverChain X), 3 ≤ E.length → m < E.length - 1 →
      E.tipLast.Nonempty →
      ∀ (K : Set X), IsCompact K → IsPreconnected K → p ∈ K →
        (K ⊆ ⋃ (i : Fin E.length), ⋃ (_ : i.val ≤ m), E.link i) →
        (K ∩ E.tipZero).Nonempty →
        ∃ (F : TautCoverChain X) (hF2 : 2 ≤ F.length),
          (∀ ε, E.HasMesh ε → F.HasMesh ε) ∧
          p ∈ F.link ⟨0, by omega⟩ ∧
          (∀ y ∈ E.tipLast, ∀ r : Fin F.length, y ∈ F.link r → r.val = F.length - 1) ∧
          E.tipLast ⊆ F.tipLast := by
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro E hE hm hWM K hKc hKconn hpK hKsub hKW₀
    by_cases hp0 : p ∈ E.link ⟨0, by omega⟩
    · refine ⟨E, by omega, fun _ h ↦ h, hp0, fun y hy r hyr ↦ ?_, Subset.rfl⟩
      by_contra hne
      have := r.isLt
      exact hy (mem_iUnion₂.mpr ⟨r, by omega, hyr⟩)
    · have hW₀ : E.tipZero.Nonempty := hKW₀.mono inter_subset_right
      have hV₀_sub : E.tipZero ⊆ E.link ⟨0, by omega⟩ \ {p} := fun x hx ↦
        ⟨E.tipZero_subset_link_zero hx, fun hxp ↦ hp0 (mem_singleton_iff.mp hxp ▸
          E.tipZero_subset_link_zero hx)⟩
      obtain ⟨V₀, hV₀o, hW₀V₀, hclV₀⟩ := exists_open_closure_subset E.isClosed_tipZero
        ((E.isOpen_link ⟨0, by omega⟩).sdiff isClosed_singleton) hV₀_sub
      have hclV₀_E0 : closure V₀ ⊆ E.link ⟨0, by omega⟩ := hclV₀.trans sdiff_subset
      have hpV₀c : p ∈ V₀ᶜ := fun hpV₀ ↦ (hclV₀ (subset_closure hpV₀)).2 rfl
      let Z := connectedComponentIn V₀ᶜ p
      have hZc : IsCompact Z :=
        (isClosed_connectedComponentIn_of_isClosed hV₀o.isClosed_compl p).isCompact
      have hZK : Z ⊆ K := by
        rcases hNest Z K hZc isPreconnected_connectedComponentIn hKc hKconn
            ⟨p, mem_connectedComponentIn hpV₀c, hpK⟩ with h1 | h2
        · exact h1
        · exfalso
          obtain ⟨w, hwK, hwW₀⟩ := hKW₀
          exact connectedComponentIn_subset V₀ᶜ p (h2 hwK) (hW₀V₀ hwW₀)
      have hm1 : 1 ≤ m := by
        obtain ⟨ip, hipm, hpip⟩ := mem_iUnion₂.mp (hKsub hpK)
        have hip0 : ip.val ≠ 0 := fun h ↦ hp0 ((Fin.ext h : ip = ⟨0, by omega⟩) ▸ hpip)
        omega
      have hZ_in_m : Z ⊆ ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ m), E.link i := by
        intro z hz
        obtain ⟨i, him, hzi⟩ := mem_iUnion₂.mp (hKsub (hZK hz))
        by_cases hi1 : 1 ≤ i.val
        · exact mem_iUnion₂.mpr ⟨i, ⟨hi1, him⟩, hzi⟩
        · have hi0 : i = ⟨0, by omega⟩ := Fin.ext (by dsimp only; omega)
          have hnot0 : z ∉ E.tipZero := fun h ↦ connectedComponentIn_subset V₀ᶜ p hz (hW₀V₀ h)
          rw [TautCoverChain.tipZero, mem_compl_iff, not_not] at hnot0
          obtain ⟨j, hj1, hzj⟩ := mem_iUnion₂.mp hnot0
          have h0j := (E.inter_nonempty ⟨0, by omega⟩ j).mp ⟨z, hi0 ▸ hzi, hzj⟩
          exact mem_iUnion₂.mpr ⟨j, ⟨hj1, by omega⟩, hzj⟩
      classical
      let S : Finset ℕ := (Finset.Icc 1 m).filter (fun k ↦
        Z ⊆ ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ k), E.link i)
      have hmS : m ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨hm1, le_rfl⟩, hZ_in_m⟩
      let k := S.min' ⟨m, hmS⟩
      obtain ⟨hkIcc, hZsub⟩ := Finset.mem_filter.mp (Finset.min'_mem S ⟨m, hmS⟩)
      obtain ⟨hk1, hkm⟩ := Finset.mem_Icc.mp hkIcc
      have hZmin : 2 ≤ k → ¬(Z ⊆ ⋃ (i : Fin E.length),
          ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ k - 1), E.link i) := fun hk2 hsub ↦ by
        have hk1S : k - 1 ∈ S := Finset.mem_filter.mpr
          ⟨Finset.mem_Icc.mpr ⟨by omega, by omega⟩, hsub⟩
        have hle : k ≤ k - 1 := Finset.min'_le S (k - 1) hk1S
        omega
      obtain ⟨E', hE'len, hE'mesh, hE'excl, hE'tip, hE'Zsub, hE'k1, hE'k2⟩ :=
        E.unfold_at_zero hE hW₀ hWM hV₀o hW₀V₀ hclV₀_E0 hpV₀c hk1 (by omega) hZsub hZmin
      by_cases hk1' : k = 1
      · exact ⟨E', by omega, hE'mesh, hE'k1 hk1', hE'excl, hE'tip⟩
      · obtain ⟨F, hF2, hFmesh, hpF, hFexcl, hFtip⟩ :=
          ih (k - 1) (by omega) E' (by omega) (by omega) (hWM.mono hE'tip)
            Z hZc isPreconnected_connectedComponentIn (mem_connectedComponentIn hpV₀c)
            hE'Zsub (hE'k2 (by omega))
        exact ⟨F, hF2, fun ε hε ↦ hFmesh ε (hE'mesh ε hε), hpF,
          fun y hy ↦ hFexcl y (hE'tip hy), hE'tip.trans hFtip⟩

/-- Unfold a chain `E` from the `0`-end to bring `p` to link `0`, preserving `E.tipLast`,
assuming `connectedComponentIn V₀ᶜ p ⊆ V_Mᶜ`. -/
private theorem unfold_from_disjoint_tip {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] (hNest : HasNestedSubcontinua X) (E : TautCoverChain X)
    (hE : 3 ≤ E.length) (hW₀ : E.tipZero.Nonempty) (hWM : E.tipLast.Nonempty)
    {V₀ V_M : Set X} (hV₀o : IsOpen V₀) (hW₀V₀ : E.tipZero ⊆ V₀)
    (hclV₀ : closure V₀ ⊆ E.link ⟨0, by omega⟩)
    (hW_MV : E.tipLast ⊆ V_M)
    {p : X} (hpV₀c : p ∈ V₀ᶜ) (hdisj : connectedComponentIn V₀ᶜ p ⊆ V_Mᶜ) :
    ∃ (F : TautCoverChain X) (hF2 : 2 ≤ F.length),
      (∀ ε, E.HasMesh ε → F.HasMesh ε) ∧
      p ∈ F.link ⟨0, by omega⟩ ∧
      (∀ y ∈ E.tipLast, ∀ r : Fin F.length, y ∈ F.link r → r.val = F.length - 1) ∧
      E.tipLast ⊆ F.tipLast := by
  let M := E.length - 1
  let Z := connectedComponentIn V₀ᶜ p
  have hZc : IsCompact Z :=
    (isClosed_connectedComponentIn_of_isClosed hV₀o.isClosed_compl p).isCompact
  have hZ_in : Z ⊆ ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ M - 1), E.link i := by
    intro z hz
    have hz_notM : z ∉ E.tipLast := fun h ↦ hdisj hz (hW_MV h)
    rw [TautCoverChain.tipLast, mem_compl_iff, not_not] at hz_notM
    obtain ⟨i, hiM, hzi⟩ := mem_iUnion₂.mp hz_notM
    by_cases hi1 : 1 ≤ i.val
    · exact mem_iUnion₂.mpr ⟨i, ⟨hi1, by omega⟩, hzi⟩
    · have hi0 : i = ⟨0, by omega⟩ := Fin.ext (by dsimp only; omega)
      have hz_not0 : z ∉ E.tipZero := fun h ↦ connectedComponentIn_subset V₀ᶜ p hz (hW₀V₀ h)
      rw [TautCoverChain.tipZero, mem_compl_iff, not_not] at hz_not0
      obtain ⟨j, hj1, hzj⟩ := mem_iUnion₂.mp hz_not0
      have h0j := (E.inter_nonempty ⟨0, by omega⟩ j).mp ⟨z, hi0 ▸ hzi, hzj⟩
      exact mem_iUnion₂.mpr ⟨j, ⟨hj1, by omega⟩, hzj⟩
  classical
  let S : Finset ℕ := (Finset.Icc 1 (M - 1)).filter (fun k ↦
    Z ⊆ ⋃ (i : Fin E.length), ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ k), E.link i)
  have hMS : M - 1 ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨by omega, le_rfl⟩, hZ_in⟩
  let k := S.min' ⟨M - 1, hMS⟩
  obtain ⟨hkIcc, hZsub⟩ := Finset.mem_filter.mp (Finset.min'_mem S ⟨M - 1, hMS⟩)
  obtain ⟨hk1, hkM⟩ := Finset.mem_Icc.mp hkIcc
  have hZmin : 2 ≤ k → ¬(Z ⊆ ⋃ (i : Fin E.length),
      ⋃ (_ : 1 ≤ i.val ∧ i.val ≤ k - 1), E.link i) := fun hk2 hsub ↦ by
    have hk1S : k - 1 ∈ S := Finset.mem_filter.mpr
      ⟨Finset.mem_Icc.mpr ⟨by omega, by omega⟩, hsub⟩
    have hle : k ≤ k - 1 := Finset.min'_le S (k - 1) hk1S
    omega
  obtain ⟨E', hE'len, hE'mesh, hE'excl, hE'tip, hE'Zsub, hE'k1, hE'k2⟩ :=
    E.unfold_at_zero hE hW₀ hWM hV₀o hW₀V₀ hclV₀ hpV₀c hk1 (by omega) hZsub hZmin
  by_cases hk1' : k = 1
  · exact ⟨E', by omega, hE'mesh, hE'k1 hk1', hE'excl, hE'tip⟩
  · obtain ⟨F, hF2, hFmesh, hpF, hFexcl, hFtip⟩ :=
      unfold_prefix_ind hNest p (k - 1) E' (by omega) (by omega) (hWM.mono hE'tip)
        Z hZc isPreconnected_connectedComponentIn (mem_connectedComponentIn hpV₀c)
        hE'Zsub (hE'k2 (by omega))
    exact ⟨F, hF2, fun ε hε ↦ hFmesh ε (hE'mesh ε hε), hpF,
      fun y hy ↦ hFexcl y (hE'tip hy), hE'tip.trans hFtip⟩

/-- Bing's 1-endpoint theorem for a chainable continuum with nested subcontinua.
Every point lies exclusively in the first link of arbitrarily fine taut covering chains
with nonempty opposite tip. -/
private theorem exists_tautCoverChain_start_at {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε) (p : X)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (C : TautCoverChain X),
      2 ≤ C.length ∧ C.HasMesh ε ∧
      (∀ s : Fin C.length, p ∈ C.link s → s.val = 0) ∧
      C.tipLast.Nonempty := by
  obtain ⟨q₀, hq₀p⟩ := exists_ne p
  let ε' := min ε (dist p q₀ / 2)
  have hε' : 0 < ε' := lt_min hε (half_pos (dist_pos.mpr hq₀p.symm))
  obtain ⟨E0, hE0mesh⟩ := hfine _ hε'
  have hproper : ∀ i : Fin E0.length, E0.link i ≠ univ := fun i h ↦ by
    have hlt := hE0mesh i p (h ▸ mem_univ p) q₀ (h ▸ mem_univ q₀)
    have hle : ε' ≤ dist p q₀ / 2 := min_le_right _ _
    linarith [dist_pos.mpr hq₀p.symm]
  obtain ⟨E, hE2, hEmesh', hW₀, hWM⟩ := E0.trim_ends _ rfl hproper
  have hEmesh : E.HasMesh ε := fun i x hx y hy ↦
    (hEmesh' ε' hE0mesh i x hx y hy).trans_le (min_le_left _ _)
  have finish : ∀ F : TautCoverChain X, (hF2 : 2 ≤ F.length) →
      F.HasMesh ε → p ∈ F.link ⟨0, by omega⟩ → F.tipLast.Nonempty →
      ∃ C : TautCoverChain X, 2 ≤ C.length ∧ C.HasMesh ε ∧
        (∀ s : Fin C.length, p ∈ C.link s → s.val = 0) ∧ C.tipLast.Nonempty := by
    intro F hF2 hFmesh hpF hFtip
    obtain ⟨C, hClen, hCsub, _, hCexcl⟩ := F.make_exclusive_zero hF2 hpF
    refine ⟨C, by omega, fun i x hx y hy ↦ hFmesh ⟨i.val, by have := i.isLt; omega⟩ x
      (hCsub i hx) y (hCsub i hy), hCexcl, ?_⟩
    obtain ⟨y, hy⟩ := hFtip
    refine ⟨y, ?_⟩
    rw [TautCoverChain.tipLast, mem_compl_iff]
    intro hmem
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp hmem
    exact hy (mem_iUnion₂.mpr
      ⟨⟨i.val, by have := i.isLt; omega⟩, by dsimp only; omega, hCsub i hyi⟩)
  by_cases hp0 : p ∈ E.link ⟨0, by omega⟩
  · exact finish E hE2 hEmesh hp0 hWM
  · by_cases hpM : p ∈ E.link ⟨E.length - 1, by omega⟩
    · have hrev_len : E.rev.length = E.length := rfl
      refine finish E.rev (by omega) (TautCoverChain.rev_hasMesh hEmesh) ?_ (by rwa [E.tipLast_rev])
      simpa only [TautCoverChain.rev, tsub_zero] using hpM
    · have hE3 : 3 ≤ E.length := by
        obtain ⟨i, hi⟩ := E.exists_mem p
        have h0 : i.val ≠ 0 := fun h ↦ hp0 ((Fin.ext h : i = ⟨0, by omega⟩) ▸ hi)
        have hl : i.val ≠ E.length - 1 :=
          fun h ↦ hpM ((Fin.ext h : i = ⟨E.length - 1, by omega⟩) ▸ hi)
        have := i.isLt; omega
      obtain ⟨V₀, hV₀o, hW₀V₀, hclV₀⟩ := exists_open_closure_subset E.isClosed_tipZero
        ((E.isOpen_link ⟨0, by omega⟩).sdiff isClosed_singleton)
        (fun x hx ↦ ⟨E.tipZero_subset_link_zero hx, fun hxp ↦ by
          have hx0 := E.tipZero_subset_link_zero hx
          rw [mem_singleton_iff.mp hxp] at hx0; exact hp0 hx0⟩)
      obtain ⟨V_M, hVMo, hWMVM, hclVM⟩ := exists_open_closure_subset E.isClosed_tipLast
        ((E.isOpen_link ⟨E.length - 1, by omega⟩).sdiff isClosed_singleton)
        (fun x hx ↦ ⟨E.tipLast_subset_link_last hx, fun hxp ↦ by
          have hxl := E.tipLast_subset_link_last hx
          rw [mem_singleton_iff.mp hxp] at hxl; exact hpM hxl⟩)
      have hpV₀c : p ∈ V₀ᶜ := fun h ↦ (hclV₀ (subset_closure h)).2 rfl
      have hpVMc : p ∈ V_Mᶜ := fun h ↦ (hclVM (subset_closure h)).2 rfl
      let A := connectedComponentIn V₀ᶜ p
      let B := connectedComponentIn V_Mᶜ p
      rcases hNest A B
          (isClosed_connectedComponentIn_of_isClosed hV₀o.isClosed_compl p).isCompact
          isPreconnected_connectedComponentIn
          (isClosed_connectedComponentIn_of_isClosed hVMo.isClosed_compl p).isCompact
          isPreconnected_connectedComponentIn
          ⟨p, mem_connectedComponentIn hpV₀c, mem_connectedComponentIn hpVMc⟩ with hAB | hBA
      · obtain ⟨F, hF2, hFmesh, hpF, _, hFtip⟩ := unfold_from_disjoint_tip
          hNest E hE3 hW₀ hWM hV₀o hW₀V₀
          (hclV₀.trans sdiff_subset) hWMVM hpV₀c (hAB.trans (connectedComponentIn_subset V_Mᶜ p))
        exact finish F hF2 (hFmesh ε hEmesh) hpF (hWM.mono hFtip)
      · have hrev_len : E.rev.length = E.length := rfl
        have hErev_cl : closure V_M ⊆ E.rev.link ⟨0, by omega⟩ := by
          simpa only [TautCoverChain.rev, tsub_zero] using hclVM.trans sdiff_subset
        obtain ⟨F, hF2, hFmesh, hpF, _, hFtip⟩ := unfold_from_disjoint_tip
          hNest E.rev (by omega) (by rwa [E.tipZero_rev])
          (by rwa [E.tipLast_rev]) hVMo (by rwa [E.tipZero_rev]) hErev_cl
          (by rwa [E.tipLast_rev]) hpVMc (hBA.trans (connectedComponentIn_subset V₀ᶜ p))
        exact finish F hF2 (hFmesh ε (TautCoverChain.rev_hasMesh hEmesh)) hpF
          ((by rwa [E.tipLast_rev] : E.rev.tipLast.Nonempty).mono hFtip)

/-- Prepend a tiny open neighborhood `U_p` of `p` to a chain `E'` whose link `0` contains `p`
and whose link `1` closure avoids `p`. -/
private theorem TautCoverChain.prepend_singleton_cap {X : Type*} [MetricSpace X]
    [ConnectedSpace X] [Nontrivial X] (E' : TautCoverChain X) (hE' : 2 ≤ E'.length)
    {p : X} (hp0 : p ∈ E'.link ⟨0, by omega⟩)
    {U_p : Set X} (hUpo : IsOpen U_p) (hpUp : p ∈ U_p)
    (hclUp0 : closure U_p ⊆ E'.link ⟨0, by omega⟩)
    (hclUp1 : Disjoint (closure U_p) (closure (E'.link ⟨1, by omega⟩))) :
    ∃ (E'' : TautCoverChain X) (hE''len : E''.length = E'.length + 1),
      (∀ ε, E'.HasMesh ε → E''.HasMesh ε) ∧
      E''.link ⟨0, by omega⟩ = U_p ∧
      E''.link ⟨E''.length - 1, by omega⟩ = E'.link ⟨E'.length - 1, by omega⟩ ∧
      E''.tipZero = {p} ∧
      E''.tipLast = E'.tipLast := by
  have hp_not1 : p ∉ E'.link ⟨1, by omega⟩ := fun h ↦
    Set.disjoint_left.mp hclUp1 (subset_closure hpUp) (subset_closure h)
  let L'' := E'.length + 1
  let linkFn : Fin L'' → Set X := fun i ↦
    if i.val = 0 then U_p
    else if i.val = 1 then E'.link ⟨0, by omega⟩ \ {p}
    else E'.link ⟨i.val - 1, by have := i.isLt; omega⟩
  have hlink0 : ∀ i : Fin L'', i.val = 0 → linkFn i = U_p := fun i hi ↦ by
    dsimp only [Fin.val_eq_zero_iff, linkFn]; simp only [hi, ↓reduceIte]
  have hlink1 : ∀ i : Fin L'', i.val = 1 → linkFn i = E'.link ⟨0, by omega⟩ \ {p} := fun i hi ↦ by
    dsimp only [Fin.val_eq_zero_iff, linkFn]; simp only [hi, one_ne_zero, ↓reduceIte]
  have hlink2 : ∀ i : Fin L'', 2 ≤ i.val →
      linkFn i = E'.link ⟨i.val - 1, by have := i.isLt; omega⟩ := fun i hi ↦ by
    dsimp [linkFn]; simp only [show i.val ≠ 0 by omega, ↓reduceIte, show i.val ≠ 1 by omega]
  have hsub_old : ∀ (i : Fin L''), 1 ≤ i.val →
      linkFn i ⊆ E'.link ⟨i.val - 1, by have := i.isLt; omega⟩ := fun i hi ↦ by
    by_cases h1 : i.val = 1
    · rw [hlink1 i h1]
      have : (⟨0, by omega⟩ : Fin E'.length) = ⟨i.val - 1, by have := i.isLt; omega⟩ :=
        Fin.ext (by dsimp only; omega)
      rw [← this]; exact sdiff_subset
    · rw [hlink2 i (by omega)]
  have hcl_Up_sub : closure U_p ⊆ closure (E'.link ⟨0, by omega⟩) :=
    hclUp0.trans subset_closure
  have htaut'' : ∀ a b : Fin L'', (closure (linkFn a) ∩ closure (linkFn b)).Nonempty →
      a.val ≤ b.val + 1 ∧ b.val ≤ a.val + 1 := by
    intro a b ⟨x, hxa, hxb⟩
    by_cases ha0 : a.val = 0
    · by_cases hb0 : b.val = 0
      · omega
      · have hxa' : x ∈ closure U_p := by rwa [hlink0 a ha0] at hxa
        have hxb' : x ∈ closure (E'.link ⟨b.val - 1, by have := b.isLt; omega⟩) :=
          closure_mono (hsub_old b (by omega)) hxb
        by_cases hb1 : b.val = 1
        · omega
        · by_cases hb2 : b.val = 2
          · exfalso
            have hbe : (⟨b.val - 1, by have := b.isLt; omega⟩ : Fin E'.length) = ⟨1, by omega⟩ :=
              Fin.ext (by dsimp only; omega)
            exact Set.disjoint_left.mp hclUp1 hxa' (hbe ▸ hxb')
          · have h0b := E'.taut ⟨0, by omega⟩ ⟨b.val - 1, by have := b.isLt; omega⟩
              ⟨x, hcl_Up_sub hxa', hxb'⟩
            dsimp only at h0b; omega
    · by_cases hb0 : b.val = 0
      · have hxb' : x ∈ closure U_p := by rwa [hlink0 b hb0] at hxb
        have hxa' : x ∈ closure (E'.link ⟨a.val - 1, by have := a.isLt; omega⟩) :=
          closure_mono (hsub_old a (by omega)) hxa
        by_cases ha1 : a.val = 1
        · omega
        · by_cases ha2 : a.val = 2
          · exfalso
            have hae : (⟨a.val - 1, by have := a.isLt; omega⟩ : Fin E'.length) = ⟨1, by omega⟩ :=
              Fin.ext (by dsimp only; omega)
            exact Set.disjoint_left.mp hclUp1 hxb' (hae ▸ hxa')
          · have h0a := E'.taut ⟨0, by omega⟩ ⟨a.val - 1, by have := a.isLt; omega⟩
              ⟨x, hcl_Up_sub hxb', hxa'⟩
            dsimp only at h0a; omega
      · have := E'.taut ⟨a.val - 1, by have := a.isLt; omega⟩
          ⟨b.val - 1, by have := b.isLt; omega⟩
          ⟨x, closure_mono (hsub_old a (by omega)) hxa, closure_mono (hsub_old b (by omega)) hxb⟩
        dsimp only at this; omega
  let E'' : TautCoverChain X :=
    { length := L''
      length_pos := by omega
      link := linkFn
      isOpen_link := fun i ↦ by
        dsimp only [Fin.val_eq_zero_iff, linkFn]; split_ifs
        · exact hUpo
        · exact (E'.isOpen_link _).sdiff isClosed_singleton
        · exact E'.isOpen_link _
      inter_nonempty := fun a b ↦ by
        constructor
        · rintro ⟨x, hxa, hxb⟩
          exact htaut'' a b ⟨x, subset_closure hxa, subset_closure hxb⟩
        · rintro ⟨hab, hba⟩
          by_cases ha0 : a.val = 0
          · by_cases hb0 : b.val = 0
            · exact ⟨p, by rw [hlink0 a ha0]; exact hpUp, by rw [hlink0 b hb0]; exact hpUp⟩
            · have hb1 : b.val = 1 := by omega
              obtain ⟨x, hxUp, hxp⟩ := exists_mem_diff_singleton hUpo ⟨p, hpUp⟩ p
              exact ⟨x, by rw [hlink0 a ha0]; exact hxUp,
                by rw [hlink1 b hb1]; exact ⟨hclUp0 (subset_closure hxUp), hxp⟩⟩
          · by_cases hb0 : b.val = 0
            · have ha1 : a.val = 1 := by omega
              obtain ⟨x, hxUp, hxp⟩ := exists_mem_diff_singleton hUpo ⟨p, hpUp⟩ p
              exact ⟨x, by rw [hlink1 a ha1]; exact ⟨hclUp0 (subset_closure hxUp), hxp⟩,
                by rw [hlink0 b hb0]; exact hxUp⟩
            · obtain ⟨x, hxa, hxb⟩ := (E'.inter_nonempty ⟨a.val - 1, by have := a.isLt; omega⟩
                ⟨b.val - 1, by have := b.isLt; omega⟩).mpr
                ⟨by dsimp only; omega, by dsimp only; omega⟩
              have hne : (E'.link ⟨a.val - 1, by have := a.isLt; omega⟩ ∩
                  E'.link ⟨b.val - 1, by have := b.isLt; omega⟩).Nonempty := ⟨x, hxa, hxb⟩
              obtain ⟨y, ⟨hya, hyb⟩, hyp⟩ := exists_mem_diff_singleton
                ((E'.isOpen_link _).inter (E'.isOpen_link _)) hne p
              refine ⟨y, ?_, ?_⟩
              · by_cases ha1 : a.val = 1
                · rw [hlink1 a ha1]
                  have heq :
                      (⟨a.val - 1, by have := a.isLt; omega⟩ : Fin E'.length) = ⟨0, by omega⟩ :=
                    Fin.ext (by dsimp only; omega)
                  exact ⟨heq ▸ hya, hyp⟩
                · rw [hlink2 a (by omega)]; exact hya
              · by_cases hb1 : b.val = 1
                · rw [hlink1 b hb1]
                  have heq :
                      (⟨b.val - 1, by have := b.isLt; omega⟩ : Fin E'.length) = ⟨0, by omega⟩ :=
                    Fin.ext (by dsimp only; omega)
                  exact ⟨heq ▸ hyb, hyp⟩
                · rw [hlink2 b (by omega)]; exact hyb
      cover := fun x _ ↦ by
        by_cases hxp : x = p
        · refine mem_iUnion.mpr ⟨⟨0, by dsimp only [L'']; omega⟩, ?_⟩
          rw [hxp]; change p ∈ linkFn ⟨0, by omega⟩
          rw [hlink0 _ rfl]; exact hpUp
        · obtain ⟨i, hi⟩ := E'.exists_mem x
          refine mem_iUnion.mpr ⟨⟨i.val + 1, by have := i.isLt; dsimp only [L'']; omega⟩, ?_⟩
          change x ∈ linkFn ⟨i.val + 1, by have := i.isLt; omega⟩
          by_cases h1 : i.val + 1 = 1
          · rw [hlink1 _ h1]
            exact ⟨(Fin.ext (by dsimp only; omega) : i = ⟨0, by omega⟩) ▸ hi, hxp⟩
          · rw [hlink2 _ (by dsimp only; omega)]
            have heq : (⟨i.val + 1 - 1, by have := i.isLt; omega⟩ : Fin E'.length) = i :=
              Fin.ext (by dsimp only; omega)
            exact heq ▸ hi
      taut := htaut'' }
  refine ⟨E'', rfl, ?_, hlink0 ⟨0, by omega⟩ rfl, ?_, ?_, ?_⟩
  · intro ε hε i x hx y hy
    have hiLt : i.val < L'' := i.isLt
    change x ∈ linkFn i at hx
    change y ∈ linkFn i at hy
    by_cases hi0 : i.val = 0
    · rw [hlink0 i hi0] at hx hy
      exact hε ⟨0, by omega⟩ x (hclUp0 (subset_closure hx)) y (hclUp0 (subset_closure hy))
    · exact hε ⟨i.val - 1, by omega⟩ x (hsub_old i (by omega) hx) y (hsub_old i (by omega) hy)
  · exact hlink2 ⟨L'' - 1, by omega⟩ (by dsimp only [Nat.add_one_sub_one, L'']; omega)
  · ext x
    simp only [TautCoverChain.tipZero, mem_compl_iff, mem_iUnion, not_exists, mem_singleton_iff]
    constructor
    · intro h
      by_contra hxp
      obtain ⟨i, hi⟩ := E'.exists_mem x
      apply h ⟨i.val + 1, by have := i.isLt; dsimp only [E'', L'']; omega⟩ (by dsimp only; omega)
      change x ∈ linkFn ⟨i.val + 1, by have := i.isLt; omega⟩
      by_cases h1 : i.val + 1 = 1
      · rw [hlink1 _ h1]; exact ⟨(Fin.ext (by dsimp only; omega) : i = ⟨0, by omega⟩) ▸ hi, hxp⟩
      · rw [hlink2 _ (by dsimp only; omega)]
        exact (Fin.ext (by dsimp only; omega) :
          (⟨i.val + 1 - 1, by have := i.isLt; omega⟩ : Fin E'.length) = i) ▸ hi
    · intro hxp i hi1 hpi
      rw [hxp] at hpi
      have hiLt : i.val < L'' := i.isLt
      change p ∈ linkFn i at hpi
      by_cases h1 : i.val = 1
      · rw [hlink1 i h1] at hpi; exact hpi.2 rfl
      · rw [hlink2 i (by omega)] at hpi
        have h0i := (E'.inter_nonempty ⟨0, by omega⟩ ⟨i.val - 1, by omega⟩).mp ⟨p, hp0, hpi⟩
        have heq : (⟨i.val - 1, by omega⟩ : Fin E'.length) = ⟨1, by omega⟩ :=
          Fin.ext (by dsimp only at h0i ⊢; omega)
        exact hp_not1 (heq ▸ hpi)
  · ext x
    simp only [TautCoverChain.tipLast, mem_compl_iff, mem_iUnion, not_exists]
    constructor
    · intro h i hi hxi
      by_cases hxp : x = p
      · exact h ⟨0, by dsimp [E'', L'']; omega⟩ (by dsimp [E'', L'']; omega)
          (by rw [hxp]; change p ∈ linkFn ⟨0, by omega⟩; rw [hlink0 _ rfl]; exact hpUp)
      · apply h ⟨i.val + 1, by have := i.isLt; dsimp [E'', L'']; omega⟩ (by dsimp [E'', L'']; omega)
        change x ∈ linkFn ⟨i.val + 1, by have := i.isLt; omega⟩
        by_cases h1 : i.val + 1 = 1
        · rw [hlink1 _ h1]; exact ⟨(Fin.ext (by dsimp only; omega) : i = ⟨0, by omega⟩) ▸ hxi, hxp⟩
        · rw [hlink2 _ (by dsimp only; omega)]
          exact (Fin.ext (by dsimp only; omega) :
            (⟨i.val + 1 - 1, by have := i.isLt; omega⟩ : Fin E'.length) = i) ▸ hxi
    · intro h i hi hxi
      have hiLt : i.val < L'' := i.isLt
      have hi_lt : i.val < E'.length := by dsimp only [Nat.add_one_sub_one, E'', L''] at hi; omega
      change x ∈ linkFn i at hxi
      by_cases hi0 : i.val = 0
      · rw [hlink0 i hi0] at hxi
        exact h ⟨0, by omega⟩ (by dsimp only; omega) (hclUp0 (subset_closure hxi))
      · exact h ⟨i.val - 1, by omega⟩ (by dsimp only; omega) (hsub_old i (by omega) hxi)

/-- Bing's 2-endpoint theorem for a chainable continuum with nested subcontinua.
Any two points in distinct composants are simultaneous exclusive opposite endpoints
of arbitrarily fine taut covering chains. -/
theorem endpoints_of_nested {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε)
    {p q : X}
    (hpq : q ∉ composant p) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : TautCoverChain X,
      2 ≤ C.length ∧ C.HasMesh ε ∧
      (∀ s : Fin C.length, p ∈ C.link s → s.val = 0) ∧
      (∀ s : Fin C.length, q ∈ C.link s → s.val = C.length - 1) := by
  have hpq_ne : p ≠ q := fun h ↦ hpq (h ▸ mem_composant_self p)
  let δ := min (ε / 2) (dist p q / 4)
  have hδ : 0 < δ := lt_min (half_pos hε) (div_pos (dist_pos.mpr hpq_ne) (by norm_num))
  obtain ⟨E, hE2, hEmesh, hEp0, hEtip⟩ := exists_tautCoverChain_start_at hNest hfine p hδ
  have hp_in_0 : p ∈ E.link ⟨0, by omega⟩ := by
    obtain ⟨s, hs⟩ := E.exists_mem p
    exact (Fin.ext (hEp0 s hs) : s = ⟨0, by omega⟩) ▸ hs
  have hq_not_0 : q ∉ E.link ⟨0, by omega⟩ := fun hq0 ↦ by
    have hlt := hEmesh ⟨0, by omega⟩ p hp_in_0 q hq0
    have hle : δ ≤ dist p q / 4 := min_le_right _ _
    linarith [dist_pos.mpr hpq_ne]
  have hq_not_1 : q ∉ E.link ⟨1, by omega⟩ := fun hq1 ↦ by
    obtain ⟨z, hz0, hz1⟩ := (E.inter_nonempty ⟨0, by omega⟩ ⟨1, by omega⟩).mpr
      ⟨by dsimp only; omega, by dsimp only; omega⟩
    have h1 := hEmesh ⟨0, by omega⟩ p hp_in_0 z hz0
    have h2 := hEmesh ⟨1, by omega⟩ z hz1 q hq1
    have hle : δ ≤ dist p q / 4 := min_le_right _ _
    linarith [dist_triangle p z q, dist_pos.mpr hpq_ne]
  have hE3 : 3 ≤ E.length := by
    obtain ⟨s, hs⟩ := E.exists_mem q
    have h0 : s.val ≠ 0 := fun h ↦ hq_not_0 ((Fin.ext h : s = ⟨0, by omega⟩) ▸ hs)
    have h1 : s.val ≠ 1 := fun h ↦ hq_not_1 ((Fin.ext h : s = ⟨1, by omega⟩) ▸ hs)
    have := s.isLt; omega
  let ψ : Fin E.length → Fin (E.length - 1) := fun i ↦
    if i.val = 0 then ⟨0, by omega⟩ else ⟨i.val - 1, by have := i.isLt; omega⟩
  have hψ_walk : IsWalk ψ := fun i hi ↦ by dsimp [ψ]; split_ifs <;> dsimp only <;> omega
  have hψ_surj : Function.Surjective ψ := fun j ↦
    ⟨⟨j.val + 1, by have := j.isLt; omega⟩, by dsimp [ψ]⟩
  let E' := E.consolidate (by omega : 0 < E.length - 1) ψ hψ_walk hψ_surj
  have hE'len : E'.length = E.length - 1 := rfl
  have hE'0 : E'.link ⟨0, by omega⟩ = E.link ⟨0, by omega⟩ ∪ E.link ⟨1, by omega⟩ := by
    ext x
    simp only [E', TautCoverChain.consolidate, mem_iUnion, mem_union, exists_prop]
    constructor
    · rintro ⟨t, ht, hxt⟩
      dsimp only [ψ] at ht
      by_cases h0 : t.val = 0
      · exact Or.inl ((Fin.ext h0 : t = ⟨0, by omega⟩) ▸ hxt)
      · simp only [h0, ↓reduceIte] at ht
        have h1 : t.val = 1 := by have := congrArg Fin.val ht; dsimp only at this; omega
        exact Or.inr ((Fin.ext h1 : t = ⟨1, by omega⟩) ▸ hxt)
    · rintro (h0 | h1)
      · exact ⟨⟨0, by omega⟩, by simp only [↓reduceIte, ψ], h0⟩
      · exact ⟨⟨1, by omega⟩, by simp only [one_ne_zero, ↓reduceIte, tsub_self, ψ], h1⟩
  have hE'pos : ∀ (j : Fin E'.length), 1 ≤ j.val →
      E'.link j = E.link ⟨j.val + 1, by have := j.isLt; omega⟩ := by
    intro j hj
    ext x
    simp only [E', TautCoverChain.consolidate, mem_iUnion, exists_prop]
    constructor
    · rintro ⟨t, ht, hxt⟩
      dsimp only [ψ] at ht
      split_ifs at ht with h0
      · have := congrArg Fin.val ht; dsimp only at this; omega
      · have : t = ⟨j.val + 1, by have := j.isLt; omega⟩ :=
          Fin.ext (by have := congrArg Fin.val ht; dsimp only at this ⊢; omega)
        exact this ▸ hxt
    · intro hx
      refine ⟨⟨j.val + 1, by have := j.isLt; omega⟩, ?_, hx⟩
      dsimp [ψ]; exact Fin.ext rfl
  have hE'mesh : E'.HasMesh ε := fun j x hx y hy ↦ by
    by_cases hj0 : j.val = 0
    · have hj_eq : j = ⟨0, by omega⟩ := Fin.ext hj0
      rw [hj_eq, hE'0] at hx hy
      obtain ⟨z, hz0, hz1⟩ := (E.inter_nonempty ⟨0, by omega⟩ ⟨1, by omega⟩).mpr
        ⟨by dsimp only; omega, by dsimp only; omega⟩
      have hδe : δ ≤ ε / 2 := min_le_left _ _
      rcases hx with hx0 | hx1 <;> rcases hy with hy0 | hy1
      · exact (hEmesh ⟨0, by omega⟩ x hx0 y hy0).trans_le (by linarith)
      · linarith [dist_triangle x z y, hEmesh ⟨0, by omega⟩ x hx0 z hz0,
          hEmesh ⟨1, by omega⟩ z hz1 y hy1]
      · linarith [dist_triangle x z y, hEmesh ⟨1, by omega⟩ x hx1 z hz1,
          hEmesh ⟨0, by omega⟩ z hz0 y hy0]
      · exact (hEmesh ⟨1, by omega⟩ x hx1 y hy1).trans_le (by linarith)
    · rw [hE'pos j (by omega)] at hx hy
      have hδe : δ ≤ ε / 2 := min_le_left _ _
      exact (hEmesh _ x hx y hy).trans_le (by linarith)
  have hp_E'0 : p ∈ E'.link ⟨0, by omega⟩ := hE'0 ▸ Or.inl hp_in_0
  have hp_not_cl1 : p ∉ closure (E'.link ⟨1, by omega⟩) := by
    rw [hE'pos ⟨1, by omega⟩ le_rfl]
    intro hp2
    have := E.taut ⟨0, by omega⟩ ⟨2, by omega⟩ ⟨p, subset_closure hp_in_0, hp2⟩
    dsimp only at this; omega
  have hq_not_E'0 : q ∉ E'.link ⟨0, by omega⟩ := by
    rw [hE'0]
    rintro (h | h)
    · exact hq_not_0 h
    · exact hq_not_1 h
  have hE'tip : E'.tipLast.Nonempty := by
    obtain ⟨y, hy⟩ := hEtip
    refine ⟨y, ?_⟩
    rw [TautCoverChain.tipLast, mem_compl_iff]
    intro hmem
    obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp hmem
    by_cases hj0 : j.val = 0
    · have hj_eq : j = ⟨0, by omega⟩ := Fin.ext hj0
      rw [hj_eq, hE'0] at hyj
      rcases hyj with h0 | h1
      · exact hy (mem_iUnion₂.mpr ⟨⟨0, by omega⟩, by dsimp only; omega, h0⟩)
      · exact hy (mem_iUnion₂.mpr ⟨⟨1, by omega⟩, by dsimp only; omega, h1⟩)
    · rw [hE'pos j (by omega)] at hyj
      exact hy (mem_iUnion₂.mpr ⟨⟨j.val + 1, by have := j.isLt; omega⟩, by dsimp only; omega, hyj⟩)
  by_cases hqM : q ∈ E'.link ⟨E'.length - 1, by omega⟩
  · have hE'rev_len : E'.rev.length = E'.length := rfl
    have hq_rev0 : q ∈ E'.rev.link ⟨0, by omega⟩ := by simpa only [TautCoverChain.rev,
        tsub_zero] using hqM
    obtain ⟨R, hRlen, hRsub, _, hRq⟩ := E'.rev.make_exclusive_zero (by omega) hq_rev0
    have hRrev_len : R.rev.length = R.length := rfl
    refine ⟨R.rev, by omega, TautCoverChain.rev_hasMesh (fun i x hx y hy ↦
      TautCoverChain.rev_hasMesh hE'mesh ⟨i.val, by have := i.isLt; omega⟩ x
        (hRsub i hx) y (hRsub i hy)), ?_, ?_⟩
    · intro s hs
      have hsLt : s.val < E'.length := by have := s.isLt; omega
      have hs_old : p ∈ E'.link ⟨s.val, hsLt⟩ := by
        have h1 : p ∈ R.link ⟨R.length - 1 - s.val, by omega⟩ := hs
        have h2 := hRsub ⟨R.length - 1 - s.val, by omega⟩ h1
        have hidx : E'.length - 1 - (R.length - 1 - s.val) = s.val := by omega
        simpa only [TautCoverChain.rev, hidx] using h2
      by_contra hs0
      have h0s := (E'.inter_nonempty ⟨0, by omega⟩ ⟨s.val, hsLt⟩).mp ⟨p, hp_E'0, hs_old⟩
      have hs1 : s.val = 1 := by dsimp only at h0s; omega
      exact hp_not_cl1 (subset_closure ((Fin.ext (by dsimp only; omega) :
        (⟨s.val, hsLt⟩ : Fin E'.length) = ⟨1, by omega⟩) ▸ hs_old))
    · intro s hs
      have hsLt : s.val < R.length := by have := s.isLt; omega
      have h1 := hRq ⟨R.length - 1 - s.val, by omega⟩ hs
      dsimp only at h1; omega
  · have hE'3 : 3 ≤ E'.length := by
      obtain ⟨s, hs⟩ := E'.exists_mem q
      have h0 : s.val ≠ 0 := fun h ↦ hq_not_E'0 ((Fin.ext h : s = ⟨0, by omega⟩) ▸ hs)
      have hl : s.val ≠ E'.length - 1 :=
        fun h ↦ hqM ((Fin.ext h : s = ⟨E'.length - 1, by omega⟩) ▸ hs)
      have := s.isLt; omega
    obtain ⟨V_M, hVMo, hWMVM, hclVM⟩ := exists_open_closure_subset E'.isClosed_tipLast
      ((E'.isOpen_link ⟨E'.length - 1, by omega⟩).sdiff isClosed_singleton)
      (fun x hx ↦ ⟨E'.tipLast_subset_link_last hx, fun hxq ↦ by
        have hxl := E'.tipLast_subset_link_last hx
        rw [mem_singleton_iff.mp hxq] at hxl; exact hqM hxl⟩)
    have hqVMc : q ∈ V_Mᶜ := fun h ↦ (hclVM (subset_closure h)).2 rfl
    let A := connectedComponentIn V_Mᶜ q
    have hAc : IsCompact A :=
      (isClosed_connectedComponentIn_of_isClosed hVMo.isClosed_compl q).isCompact
    have hAp : p ∉ A := fun hpA ↦ hpq ⟨A, hAc, isPreconnected_connectedComponentIn, fun he ↦ by
      obtain ⟨y, hy⟩ := hE'tip
      have hyA : y ∈ A := he ▸ mem_univ y
      exact connectedComponentIn_subset V_Mᶜ q hyA (hWMVM hy), hpA,
      mem_connectedComponentIn hqVMc⟩
    have hUopen : IsOpen (E'.link ⟨0, by omega⟩ \ (A ∪ closure (E'.link ⟨1, by omega⟩))) :=
      (E'.isOpen_link _).sdiff (hAc.isClosed.union isClosed_closure)
    obtain ⟨U_p, hUpo, hpUp_sub, hclUp⟩ := exists_open_closure_subset isClosed_singleton hUopen
      (singleton_subset_iff.mpr ⟨hp_E'0, fun h ↦ h.elim hAp hp_not_cl1⟩)
    have hpUp : p ∈ U_p := hpUp_sub rfl
    have hclUp0 : closure U_p ⊆ E'.link ⟨0, by omega⟩ := hclUp.trans sdiff_subset
    have hclUp1 : Disjoint (closure U_p) (closure (E'.link ⟨1, by omega⟩)) :=
      Set.disjoint_left.mpr fun x hx1 hx2 ↦ (hclUp hx1).2 (Or.inr hx2)
    have hA_disj_Up : A ⊆ U_pᶜ := fun x hxA hxUp ↦ (hclUp (subset_closure hxUp)).2 (Or.inl hxA)
    obtain ⟨E'', hE''len, hE''mesh, _, hE''last, hE''tip0, hE''tipL⟩ :=
      E'.prepend_singleton_cap (by omega) hp_E'0 hUpo hpUp hclUp0 hclUp1
    have hE''rev_len : E''.rev.length = E''.length := rfl
    have hclVM_rev : closure V_M ⊆ E''.rev.link ⟨0, by omega⟩ := by
      have : E''.rev.link ⟨0, by omega⟩ = E'.link ⟨E'.length - 1, by omega⟩ := by
        simpa only [TautCoverChain.rev, tsub_zero] using hE''last
      rw [this]; exact hclVM.trans sdiff_subset
    obtain ⟨F, hF2, hFmesh, hqF, hFexcl, _⟩ := unfold_from_disjoint_tip
      hNest E''.rev (by omega)
      (by rw [E''.tipZero_rev, hE''tipL]; exact hE'tip)
      (by rw [E''.tipLast_rev, hE''tip0]; exact singleton_nonempty p)
      hVMo (by rw [E''.tipZero_rev, hE''tipL]; exact hWMVM) hclVM_rev
      (by rw [E''.tipLast_rev, hE''tip0]; exact singleton_subset_iff.mpr hpUp) hqVMc hA_disj_Up
    obtain ⟨G, hGlen, hGsub, _, hGq⟩ := F.make_exclusive_zero hF2 hqF
    have hGrev_len : G.rev.length = G.length := rfl
    refine ⟨G.rev, by omega, TautCoverChain.rev_hasMesh (fun i x hx y hy ↦
      hFmesh ε (TautCoverChain.rev_hasMesh (hE''mesh ε hE'mesh))
        ⟨i.val, by have := i.isLt; omega⟩ x (hGsub i hx) y (hGsub i hy)), ?_, ?_⟩
    · intro s hs
      have hsLt : s.val < G.length := by have := s.isLt; omega
      have h1 : p ∈ F.link ⟨G.length - 1 - s.val, by omega⟩ :=
        hGsub ⟨G.length - 1 - s.val, by omega⟩ hs
      have hp_tip : p ∈ E''.rev.tipLast := by rw [E''.tipLast_rev, hE''tip0]; rfl
      have h2 := hFexcl p hp_tip ⟨G.length - 1 - s.val, by omega⟩ h1
      dsimp only at h2; omega
    · intro s hs
      have hsLt : s.val < G.length := by have := s.isLt; omega
      have h1 := hGq ⟨G.length - 1 - s.val, by omega⟩ hs
      dsimp only at h1; omega

/-- Bing's 2-endpoint theorem on `PseudoArcConstruction.Space`: any two points in distinct
composants are simultaneous exclusive opposite endpoints of arbitrarily fine taut covering
chains. -/
private theorem exists_tautCoverChain_endpoints {p q : PseudoArcConstruction.Space}
    (hpq : q ∉ composant p) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : TautCoverChain PseudoArcConstruction.Space,
      2 ≤ C.length ∧ C.HasMesh ε ∧
      (∀ s : Fin C.length, p ∈ C.link s → s.val = 0) ∧
      (∀ s : Fin C.length, q ∈ C.link s → s.val = C.length - 1) :=
  endpoints_of_nested PseudoArcConstruction.hasNestedSubcontinua
    (fun _ h ↦ exists_stageChain_hasMesh h) hpq hε

/-! ### 6. Cantor back-and-forth and homogeneity of the pseudo-arc -/

/-- If a set `U` has pairwise distance `< μ`, then every point of `closure U` is within `≤ μ` of
every point of `U`. -/
private theorem dist_le_of_mem_closure_hasMesh {X : Type*} [MetricSpace X] {U : Set X} {μ : ℝ}
    (hU : ∀ a ∈ U, ∀ b ∈ U, dist a b < μ) {y z : X} (hy : y ∈ closure U) (hz : z ∈ U) :
    dist y z ≤ μ := by
  by_contra hlt
  push Not at hlt
  have hδ : 0 < dist y z - μ := sub_pos.mpr hlt
  obtain ⟨w, hwU, hwy⟩ := Metric.mem_closure_iff.mp hy (dist y z - μ) hδ
  have hwz := hU w hwU z hz
  linarith [dist_triangle y w z]

/-- Continuous limit map induced by a matching system of refining taut covering chains. -/
private theorem exists_chainSystem_map {X : Type*} [MetricSpace X]
    {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    (C : ℕ → TautCoverChain X) (D : ℕ → TautCoverChain Y)
    (hlen : ∀ m, (C m).length = (D m).length)
    (hDmesh : ∀ m, (D m).HasMesh (1 / (m + 1 : ℝ)))
    (r : ∀ m, Fin (C (m + 1)).length → Fin (C m).length)
    (hCref : ∀ m (j : Fin (C (m + 1)).length),
      closure ((C (m + 1)).link j) ⊆ (C m).link (r m j))
    (hDref : ∀ m (j : Fin (C (m + 1)).length),
      closure ((D (m + 1)).link (finCongr (hlen (m + 1)) j)) ⊆
        (D m).link (finCongr (hlen m) (r m j))) :
    ∃ f : X → Y, Continuous f ∧
      (∀ m x, f x ∈ ⋃ (i : Fin (C m).length), ⋃ (_ : x ∈ (C m).link i),
        closure ((D m).link (finCongr (hlen m) i))) ∧
      (∀ x y, (∀ m, y ∈ ⋃ (i : Fin (C m).length), ⋃ (_ : x ∈ (C m).link i),
        closure ((D m).link (finCongr (hlen m) i))) → y = f x) := by
  let K : ℕ → X → Set Y := fun m x ↦
    ⋃ (i : Fin (C m).length), ⋃ (_ : x ∈ (C m).link i),
      closure ((D m).link (finCongr (hlen m) i))
  have hK_closed : ∀ m x, IsClosed (K m x) := fun m x ↦
    isClosed_iUnion_of_finite fun i ↦ isClosed_iUnion_of_finite fun _ ↦ isClosed_closure
  have hK_nonempty : ∀ m x, (K m x).Nonempty := fun m x ↦ by
    obtain ⟨i, hi⟩ := (C m).exists_mem x
    obtain ⟨y, hy⟩ := (D m).nonempty_link (finCongr (hlen m) i)
    exact ⟨y, mem_iUnion₂.mpr ⟨i, hi, subset_closure hy⟩⟩
  have hK_anti : ∀ x, Antitone (fun m ↦ K m x) := fun x ↦ antitone_nat_of_succ_le fun m y hy ↦ by
    obtain ⟨j, hxj, hyj⟩ := mem_iUnion₂.mp hy
    exact mem_iUnion₂.mpr ⟨r m j, hCref m j (subset_closure hxj),
      subset_closure (hDref m j hyj)⟩
  have hK_diam : ∀ m x y₁ y₂, y₁ ∈ K m x → y₂ ∈ K m x → dist y₁ y₂ ≤ 2 / (m + 1 : ℝ) := by
    intro m x y₁ y₂ hy₁ hy₂
    obtain ⟨i₁, hxi₁, hyi₁⟩ := mem_iUnion₂.mp hy₁
    obtain ⟨i₂, hxi₂, hyi₂⟩ := mem_iUnion₂.mp hy₂
    have hadj := ((C m).inter_nonempty i₁ i₂).mp ⟨x, hxi₁, hxi₂⟩
    obtain ⟨z, hz₁, hz₂⟩ := ((D m).inter_nonempty (finCongr (hlen m) i₁)
      (finCongr (hlen m) i₂)).mpr hadj
    have h1 := dist_le_of_mem_closure_hasMesh (hDmesh m _) hyi₁ hz₁
    have h2 := dist_le_of_mem_closure_hasMesh (hDmesh m _) hyi₂ hz₂
    rw [dist_comm] at h2
    have h2m : (1 : ℝ) / (m + 1 : ℝ) + 1 / (m + 1 : ℝ) = 2 / (m + 1 : ℝ) := by ring
    linarith [dist_triangle y₁ z y₂]
  have hex : ∀ x : X, ∃ y : Y, ∀ m : ℕ, y ∈ K m x := fun x ↦ by
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun m ↦ K m x) (fun m ↦ hK_anti x (Nat.le_succ m)) (fun m ↦ hK_nonempty m x)
      (hK_closed 0 x).isCompact (fun m ↦ hK_closed m x)
    exact ⟨y, mem_iInter.mp hy⟩
  choose f hf using hex
  have huniq : ∀ x y, (∀ m, y ∈ K m x) → y = f x := by
    intro x y hy
    apply eq_of_dist_eq_zero
    by_contra hne
    have hpos : 0 < dist y (f x) := lt_of_le_of_ne dist_nonneg (Ne.symm hne)
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (half_pos hpos)
    have hle := hK_diam m x y (f x) (hy m) (hf x m)
    have h2m : (2 : ℝ) / (m + 1 : ℝ) = 2 * (1 / (m + 1 : ℝ)) := by ring
    linarith
  have hcont : Continuous f := by
    rw [Metric.continuous_iff]
    intro x₀ ε hε
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (show (0 : ℝ) < ε / 4 by linarith)
    obtain ⟨i, hxi⟩ := (C m).exists_mem x₀
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp ((C m).isOpen_link i) x₀ hxi
    refine ⟨δ, hδ, fun x hx ↦ ?_⟩
    have hxi' : x ∈ (C m).link i := hball hx
    obtain ⟨i₀, hxi₀, hfi₀⟩ := mem_iUnion₂.mp (hf x₀ m)
    obtain ⟨i₁, hxi₁, hfi₁⟩ := mem_iUnion₂.mp (hf x m)
    have hadj0 := ((C m).inter_nonempty i i₀).mp ⟨x₀, hxi, hxi₀⟩
    have hadj1 := ((C m).inter_nonempty i i₁).mp ⟨x, hxi', hxi₁⟩
    obtain ⟨z₀, hz₀i, hz₀0⟩ := ((D m).inter_nonempty (finCongr (hlen m) i)
      (finCongr (hlen m) i₀)).mpr hadj0
    obtain ⟨z₁, hz₁i, hz₁1⟩ := ((D m).inter_nonempty (finCongr (hlen m) i)
      (finCongr (hlen m) i₁)).mpr hadj1
    have hd0 := dist_le_of_mem_closure_hasMesh (hDmesh m _) hfi₀ hz₀0
    have hd1 := dist_le_of_mem_closure_hasMesh (hDmesh m _) hfi₁ hz₁1
    have hdz := hDmesh m (finCongr (hlen m) i) z₁ hz₁i z₀ hz₀i
    have htri1 := dist_triangle (f x) z₁ (f x₀)
    have htri2 := dist_triangle z₁ z₀ (f x₀)
    rw [dist_comm] at hd0
    linarith
  exact ⟨f, hcont, fun m x ↦ hf x m, huniq⟩

/-- A symmetric refining system of matching taut covering chains induces a homeomorphism
matching every pair that belongs to corresponding links at all stages. -/
private theorem matching_homeomorph {X : Type*} [MetricSpace X] [CompactSpace X]
    {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    (C : ℕ → TautCoverChain X) (D : ℕ → TautCoverChain Y)
    (hlen : ∀ m, (C m).length = (D m).length)
    (hCmesh : ∀ m, (C m).HasMesh (1 / (m + 1 : ℝ)))
    (hDmesh : ∀ m, (D m).HasMesh (1 / (m + 1 : ℝ)))
    (r : ∀ m, Fin (C (m + 1)).length → Fin (C m).length)
    (hCref : ∀ m (j : Fin (C (m + 1)).length),
      closure ((C (m + 1)).link j) ⊆ (C m).link (r m j))
    (hDref : ∀ m (j : Fin (C (m + 1)).length),
      closure ((D (m + 1)).link (finCongr (hlen (m + 1)) j)) ⊆
        (D m).link (finCongr (hlen m) (r m j))) :
    ∃ h : X ≃ₜ Y, (∀ x y, (∀ m, ∃ i, x ∈ (C m).link i ∧
        y ∈ (D m).link (finCongr (hlen m) i)) → h x = y) ∧
      ∀ x m, ∃ i, x ∈ (C m).link i ∧ h x ∈ (D m).link (finCongr (hlen m) i) := by
  obtain ⟨f, hf_cont, hf_mem, hf_uniq⟩ :=
    exists_chainSystem_map C D hlen hDmesh r hCref hDref
  let r' : ∀ m, Fin (D (m + 1)).length → Fin (D m).length :=
    fun m j ↦ finCongr (hlen m) (r m (finCongr (hlen (m + 1)).symm j))
  have hDref' : ∀ m (j : Fin (D (m + 1)).length),
      closure ((D (m + 1)).link j) ⊆ (D m).link (r' m j) := fun m j ↦ by
    have h := hDref m (finCongr (hlen (m + 1)).symm j)
    simpa only [finCongr_apply, ge_iff_le, Fin.cast_cast, Fin.cast_eq_self, r'] using h
  have hCref' : ∀ m (j : Fin (D (m + 1)).length),
      closure ((C (m + 1)).link (finCongr (hlen (m + 1)).symm j)) ⊆
        (C m).link (finCongr (hlen m).symm (r' m j)) := fun m j ↦ by
    have h := hCref m (finCongr (hlen (m + 1)).symm j)
    simpa only [finCongr_apply, Fin.cast_cast, Fin.cast_eq_self, ge_iff_le, r'] using h
  obtain ⟨g, hg_cont, hg_mem, hg_uniq⟩ :=
    exists_chainSystem_map D C (fun m ↦ (hlen m).symm) hCmesh r' hDref' hCref'
  have hgf : ∀ x, g (f x) = x := fun x ↦ by
    symm
    apply hg_uniq (f x) x
    intro m
    obtain ⟨j, hxj, hfj⟩ := mem_iUnion₂.mp (hf_mem (m + 1) x)
    refine mem_iUnion₂.mpr ⟨finCongr (hlen m) (r m j), hDref m j hfj, ?_⟩
    simpa only [finCongr_apply, Fin.cast_cast,
        Fin.cast_eq_self] using subset_closure (hCref m j (subset_closure hxj))
  have hfg : ∀ y, f (g y) = y := fun y ↦ by
    symm
    apply hf_uniq (g y) y
    intro m
    obtain ⟨j, hyj, hgj⟩ := mem_iUnion₂.mp (hg_mem (m + 1) y)
    refine mem_iUnion₂.mpr ⟨finCongr (hlen m).symm (r' m j), hCref' m j hgj, ?_⟩
    simpa only [finCongr_apply, Fin.cast_cast,
        Fin.cast_eq_self] using subset_closure (hDref' m j (subset_closure hyj))
  let h : X ≃ₜ Y :=
    { toFun := f
      invFun := g
      left_inv := hgf
      right_inv := hfg
      continuous_toFun := hf_cont
      continuous_invFun := hg_cont }
  refine ⟨h, fun x y hxy ↦ (hf_uniq x y fun m ↦ ?_).symm, ?_⟩
  · obtain ⟨i, hxi, hyi⟩ := hxy m
    exact mem_iUnion₂.mpr ⟨i, hxi, subset_closure hyi⟩
  · intro x m
    obtain ⟨j, hxj, hfj⟩ := mem_iUnion₂.mp (hf_mem (m + 1) x)
    exact ⟨r m j, hCref m j (subset_closure hxj), hDref m j hfj⟩

/-- A symmetric refining system of matching taut covering chains induces a homeomorphism
carrying the exclusive endpoints of `C` to those of `D`. -/
private theorem homeomorph_of_chain_system {X : Type*} [MetricSpace X] [CompactSpace X]
    {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    (C : ℕ → TautCoverChain X) (D : ℕ → TautCoverChain Y)
    (hlen : ∀ m, (C m).length = (D m).length)
    (hCmesh : ∀ m, (C m).HasMesh (1 / (m + 1 : ℝ)))
    (hDmesh : ∀ m, (D m).HasMesh (1 / (m + 1 : ℝ)))
    (r : ∀ m, Fin (C (m + 1)).length → Fin (C m).length)
    (hCref : ∀ m (j : Fin (C (m + 1)).length),
      closure ((C (m + 1)).link j) ⊆ (C m).link (r m j))
    (hDref : ∀ m (j : Fin (C (m + 1)).length),
      closure ((D (m + 1)).link (finCongr (hlen (m + 1)) j)) ⊆
        (D m).link (finCongr (hlen m) (r m j)))
    {p q : X} {p' q' : Y}
    (hp : ∀ m (s : Fin (C m).length), p ∈ (C m).link s → s.val = 0)
    (hq : ∀ m (s : Fin (C m).length), q ∈ (C m).link s → s.val = (C m).length - 1)
    (hp' : ∀ m (s : Fin (D m).length), p' ∈ (D m).link s → s.val = 0)
    (hq' : ∀ m (s : Fin (D m).length), q' ∈ (D m).link s → s.val = (D m).length - 1) :
    ∃ h : X ≃ₜ Y, h p = p' ∧ h q = q' ∧
      ∀ x m, ∃ i, x ∈ (C m).link i ∧ h x ∈ (D m).link (finCongr (hlen m) i) := by
  obtain ⟨h, hmatch, hgraph⟩ := matching_homeomorph C D hlen hCmesh hDmesh r hCref hDref
  refine ⟨h, hmatch p p' ?_, hmatch q q' ?_, hgraph⟩
  · intro m
    obtain ⟨s, hs⟩ := (C m).exists_mem p
    obtain ⟨t, ht⟩ := (D m).exists_mem p'
    have hst : finCongr (hlen m) s = t := Fin.ext (by
      change s.val = t.val; rw [hp m s hs, hp' m t ht])
    exact ⟨s, hs, hst ▸ ht⟩
  · intro m
    obtain ⟨s, hs⟩ := (C m).exists_mem q
    obtain ⟨t, ht⟩ := (D m).exists_mem q'
    have hst : finCongr (hlen m) s = t := Fin.ext (by
      change s.val = t.val; rw [hq m s hs, hq' m t ht, hlen m])
    exact ⟨s, hs, hst ▸ ht⟩

/-- One stage of the back-and-forth between `(p, q)` and `(p', q')`. -/
private structure BackAndForthStage {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    (p q : X) (p' q' : Y) (δ : ℝ) where
  C : TautCoverChain X
  D : TautCoverChain Y
  len_ge : 2 ≤ C.length
  len_eq : C.length = D.length
  C_mesh : C.HasMesh δ
  D_mesh : D.HasMesh δ
  p_excl : ∀ s : Fin C.length, p ∈ C.link s → s.val = 0
  q_excl : ∀ s : Fin C.length, q ∈ C.link s → s.val = C.length - 1
  p'_excl : ∀ s : Fin D.length, p' ∈ D.link s → s.val = 0
  q'_excl : ∀ s : Fin D.length, q' ∈ D.link s → s.val = D.length - 1

/-- Base stage (`m = 0`) of the back-and-forth construction: equalize lengths of two mesh-`< 1`
endpoint chains by monotone subdivision. -/
private theorem exists_backAndForth_base {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε)
    {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    [ConnectedSpace Y] [Nontrivial Y] (hNest' : HasNestedSubcontinua Y)
    (hfine' : ∀ ε > 0, ∃ D : TautCoverChain Y, D.HasMesh ε)
    {p q : X} {p' q' : Y}
    (hpq : q ∉ composant p) (hp'q' : q' ∉ composant p') :
    Nonempty (BackAndForthStage p q p' q' 1) := by
  obtain ⟨C0, hC02, hC0m, hC0p, hC0q⟩ :=
    endpoints_of_nested hNest hfine hpq (by norm_num : (0 : ℝ) < 1)
  obtain ⟨D0, hD02, hD0m, hD0p, hD0q⟩ :=
    endpoints_of_nested hNest' hfine' hp'q' (by norm_num : (0 : ℝ) < 1)
  let M := max C0.length D0.length
  have hM2 : 2 ≤ M := le_trans hC02 (le_max_left _ _)
  let sC : Fin M → Fin C0.length := fun i ↦ ⟨min i.val (C0.length - 1), by omega⟩
  have hsC_mono : Monotone sC := fun a b hab ↦ by
    change min a.val (C0.length - 1) ≤ min b.val (C0.length - 1)
    have : a.val ≤ b.val := hab; omega
  have hsC_walk : IsWalk sC := fun i hi ↦ by dsimp only [sC]; omega
  obtain ⟨C, hClen, hCp, hCq, hCsub⟩ := C0.exists_monotone_subdivision hC02 hC0p hC0q hM2 sC
    hsC_mono hsC_walk (by simp only [zero_le, inf_of_le_left, sC]) (by dsimp only [sC]; omega)
  let sD : Fin M → Fin D0.length := fun i ↦ ⟨min i.val (D0.length - 1), by omega⟩
  have hsD_mono : Monotone sD := fun a b hab ↦ by
    change min a.val (D0.length - 1) ≤ min b.val (D0.length - 1)
    have : a.val ≤ b.val := hab; omega
  have hsD_walk : IsWalk sD := fun i hi ↦ by dsimp only [sD]; omega
  obtain ⟨D, hDlen, hDp, hDq, hDsub⟩ := D0.exists_monotone_subdivision hD02 hD0p hD0q hM2 sD
    hsD_mono hsD_walk (by simp only [zero_le, inf_of_le_left, sD]) (by dsimp only [sD]; omega)
  refine ⟨⟨C, D, by omega, by omega, ?_, ?_, hCp, hCq, hDp, hDq⟩⟩
  · intro i x hx y hy
    have h1 := hC0m _ x (hCsub i (subset_closure hx)) y (hCsub i (subset_closure hy))
    exact h1
  · intro i x hx y hy
    have h1 := hD0m _ x (hDsub i (subset_closure hx)) y (hDsub i (subset_closure hy))
    exact h1

/-- Inductive step (`m → m + 1`) of the back-and-forth construction: refine `C`, realize in `D`,
then refine `D'`, realize in `C'`. -/
private theorem exists_backAndForth_step {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε)
    {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    [ConnectedSpace Y] [Nontrivial Y] (hNest' : HasNestedSubcontinua Y)
    (hfine' : ∀ ε > 0, ∃ D : TautCoverChain Y, D.HasMesh ε)
    {p q : X} {p' q' : Y} (hpq : q ∉ composant p) (hp'q' : q' ∉ composant p') {δ μ : ℝ}
    (S : BackAndForthStage p q p' q' δ) (hμ : 0 < μ) :
    ∃ (S' : BackAndForthStage p q p' q' μ)
      (r : Fin S'.C.length → Fin S.C.length),
      (∀ j : Fin S'.C.length, closure (S'.C.link j) ⊆ S.C.link (r j)) ∧
      (∀ j : Fin S'.C.length,
        closure (S'.D.link (finCongr S'.len_eq j)) ⊆
          S.D.link (finCongr S.len_eq (r j))) := by
  have hchain_pq : ∀ ε > 0, ∃ E : TautCoverChain X, E.HasMesh ε ∧
      (∀ s : Fin E.length, p ∈ E.link s → s.val = 0) ∧
      (∀ s : Fin E.length, q ∈ E.link s → s.val = E.length - 1) := fun ε hε ↦ by
    obtain ⟨E, _, h1, h2, h3⟩ := endpoints_of_nested hNest hfine hpq hε
    exact ⟨E, h1, h2, h3⟩
  have hchain_p'q' : ∀ ε > 0, ∃ E : TautCoverChain Y, E.HasMesh ε ∧
      (∀ s : Fin E.length, p' ∈ E.link s → s.val = 0) ∧
      (∀ s : Fin E.length, q' ∈ E.link s → s.val = E.length - 1) := fun ε hε ↦ by
    obtain ⟨E, _, h1, h2, h3⟩ := endpoints_of_nested hNest' hfine' hp'q' hε
    exact ⟨E, h1, h2, h3⟩
  -- Half-step 1: refine S.C to C' of mesh < min μ δ_C, realize pattern in S.D to get D'.
  obtain ⟨δC, hδC, hrefC⟩ := S.C.exists_fine_refinement_walk
  obtain ⟨C', hC'2, hC'm, hC'p, hC'q⟩ :=
    endpoints_of_nested hNest hfine hpq (lt_min hμ hδC)
  have hC'm_μ : C'.HasMesh μ := fun i x hx y hy ↦ (hC'm i x hx y hy).trans_le (min_le_left _ _)
  have hC'm_δ : C'.HasMesh δC := fun i x hx y hy ↦ (hC'm i x hx y hy).trans_le (min_le_right _ _)
  obtain ⟨r₁, hr₁_walk, hr₁_sub, hr₁_uniq⟩ := hrefC C' hC'm_δ
  have hr₁_0 : (r₁ ⟨0, by omega⟩).val = 0 := by
    obtain ⟨s, hs⟩ := C'.exists_mem p
    have hs0 : s = ⟨0, by omega⟩ := Fin.ext (hC'p s hs)
    have h0 := hr₁_uniq p s ⟨0, by have := S.len_ge; omega⟩ hs
      (fun t ht ↦ Fin.ext (S.p_excl t ht))
    rw [← hs0, h0]
  have hr₁_last : (r₁ ⟨C'.length - 1, by omega⟩).val = S.C.length - 1 := by
    obtain ⟨s, hs⟩ := C'.exists_mem q
    have hsl : s = ⟨C'.length - 1, by omega⟩ := Fin.ext (hC'q s hs)
    have hl := hr₁_uniq q s ⟨S.C.length - 1, by have := S.len_ge; omega⟩ hs
      (fun t ht ↦ Fin.ext (S.q_excl t ht))
    rw [← hsl, hl]
  let r₁D : Fin C'.length → Fin S.D.length := fun j ↦ finCongr S.len_eq (r₁ j)
  obtain ⟨D', hD'len, hD'p', hD'q', hD'sub⟩ :=
    TautCoverChain.exists_pattern_realization hNest' hchain_p'q'
      (C'.length - S.D.length) S.D (by have := S.len_ge; have := S.len_eq; omega)
      S.p'_excl S.q'_excl hC'2 r₁D rfl hr₁_walk hr₁_0 (by
        change (r₁ ⟨C'.length - 1, by omega⟩).val = S.D.length - 1
        rw [hr₁_last, S.len_eq])
  -- Half-step 2: refine D' to D'' of mesh < min μ δ_D', realize pattern in C' to get C''.
  obtain ⟨δD', hδD', hrefD'⟩ := D'.exists_fine_refinement_walk
  obtain ⟨D'', hD''2, hD''m, hD''p', hD''q'⟩ :=
    endpoints_of_nested hNest' hfine' hp'q' (lt_min hμ hδD')
  have hD''m_μ : D''.HasMesh μ := fun i x hx y hy ↦ (hD''m i x hx y hy).trans_le (min_le_left _ _)
  have hD''m_δ : D''.HasMesh δD' := fun i x hx y hy ↦
    (hD''m i x hx y hy).trans_le (min_le_right _ _)
  obtain ⟨r₂, hr₂_walk, hr₂_sub, hr₂_uniq⟩ := hrefD' D'' hD''m_δ
  have hr₂_0 : (r₂ ⟨0, by omega⟩).val = 0 := by
    obtain ⟨s, hs⟩ := D''.exists_mem p'
    have hs0 : s = ⟨0, by omega⟩ := Fin.ext (hD''p' s hs)
    have h0 := hr₂_uniq p' s ⟨0, by omega⟩ hs (fun t ht ↦ Fin.ext (hD'p' t ht))
    rw [← hs0, h0]
  have hr₂_last : (r₂ ⟨D''.length - 1, by omega⟩).val = D'.length - 1 := by
    obtain ⟨s, hs⟩ := D''.exists_mem q'
    have hsl : s = ⟨D''.length - 1, by omega⟩ := Fin.ext (hD''q' s hs)
    have hl := hr₂_uniq q' s ⟨D'.length - 1, by omega⟩ hs (fun t ht ↦ Fin.ext (hD'q' t ht))
    rw [← hsl, hl]
  let r₂C : Fin D''.length → Fin C'.length := fun j ↦ finCongr hD'len (r₂ j)
  obtain ⟨C'', hC''len, hC''p, hC''q, hC''sub⟩ :=
    TautCoverChain.exists_pattern_realization hNest hchain_pq
      (D''.length - C'.length) C' hC'2 hC'p hC'q hD''2 r₂C rfl hr₂_walk hr₂_0 (by
        change (r₂ ⟨D''.length - 1, by omega⟩).val = C'.length - 1
        rw [hr₂_last, hD'len])
  have hC''m_μ : C''.HasMesh μ := fun j x hx y hy ↦
    hC'm_μ _ x (hC''sub j (subset_closure hx)) y (hC''sub j (subset_closure hy))
  let S' : BackAndForthStage p q p' q' μ :=
    ⟨C'', D'', by omega, hC''len, hC''m_μ, hD''m_μ, hC''p, hC''q, hD''p', hD''q'⟩
  let r : Fin S'.C.length → Fin S.C.length := fun j ↦ r₁ (r₂C (finCongr hC''len j))
  refine ⟨S', r, ?_, ?_⟩
  · intro j
    have hjLt : j.val < C''.length := j.isLt
    have hsub := hC''sub j
    have heq : (⟨j.val, by omega⟩ : Fin D''.length) = finCongr hC''len j := rfl
    exact hsub.trans (subset_closure.trans (heq ▸ hr₁_sub (r₂C ⟨j.val, by omega⟩)))
  · intro j
    have h1 : closure (D''.link (finCongr hC''len j)) ⊆ D'.link (r₂ (finCongr hC''len j)) :=
      hr₂_sub (finCongr hC''len j)
    have hr2lt : (r₂ (finCongr hC''len j)).val < C'.length := by
      have := (r₂ (finCongr hC''len j)).isLt; omega
    have h2 : D'.link (r₂ (finCongr hC''len j)) ⊆
        S.D.link (r₁D ⟨(r₂ (finCongr hC''len j)).val, hr2lt⟩) :=
      subset_closure.trans (hD'sub (r₂ (finCongr hC''len j)))
    have hidx : r₁D ⟨(r₂ (finCongr hC''len j)).val, hr2lt⟩ = finCongr S.len_eq (r j) := by
      apply Fin.ext; rfl
    exact h1.trans (hidx ▸ h2)

/-- Prescribe the starting chains in Bing's back-and-forth. Matching holds in the open
links themselves, since the closures at the first refinement are subordinate to them. -/
theorem matching_chains_between {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε)
    {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    [ConnectedSpace Y] [Nontrivial Y] (hNest' : HasNestedSubcontinua Y)
    (hfine' : ∀ ε > 0, ∃ D : TautCoverChain Y, D.HasMesh ε)
    {p q : X} {p' q' : Y} (hpq : q ∉ composant p) (hp'q' : q' ∉ composant p')
    (C : TautCoverChain X) (D : TautCoverChain Y)
    (hlen : 2 ≤ C.length) (heq : C.length = D.length)
    (hp : ∀ s, p ∈ C.link s → s.val = 0)
    (hq : ∀ s, q ∈ C.link s → s.val = C.length - 1)
    (hp' : ∀ s, p' ∈ D.link s → s.val = 0)
    (hq' : ∀ s, q' ∈ D.link s → s.val = D.length - 1) :
    ∃ h : X ≃ₜ Y, h p = p' ∧ h q = q' ∧
      ∀ x, ∃ i, x ∈ C.link i ∧ h x ∈ D.link (finCongr heq i) := by
  let δ := max (Metric.diam (univ : Set X)) (Metric.diam (univ : Set Y)) + 1
  have hC : C.HasMesh δ := fun _ x _ y _ ↦
    (Metric.dist_le_diam_of_mem isCompact_univ.isBounded (mem_univ x) (mem_univ y)).trans_lt
      ((le_max_left _ _).trans_lt (lt_add_one _))
  have hD : D.HasMesh δ := fun _ x _ y _ ↦
    (Metric.dist_le_diam_of_mem isCompact_univ.isBounded (mem_univ x) (mem_univ y)).trans_lt
      ((le_max_right _ _).trans_lt (lt_add_one _))
  let T : BackAndForthStage p q p' q' δ :=
    ⟨C, D, hlen, heq, hC, hD, hp, hq, hp', hq'⟩
  let b (m : ℕ) := 1 / (m + 1 : ℝ)
  have hb (m) : 0 < b m := by unfold b; positivity
  obtain ⟨S₁, r₁, hc, hd⟩ :=
    exists_backAndForth_step hNest hfine hNest' hfine' hpq hp'q' T (hb 0)
  have next := fun m (S : BackAndForthStage p q p' q' (b m)) ↦
    exists_backAndForth_step hNest hfine hNest' hfine' hpq hp'q' S (hb (m + 1))
  let step : ∀ m, BackAndForthStage p q p' q' (b m) → BackAndForthStage p q p' q' (b (m + 1)) :=
    fun m S ↦ Classical.choose (next m S)
  let S : ∀ m, BackAndForthStage p q p' q' (b m) := Nat.rec S₁ step
  have hstep : ∀ m, ∃ r : Fin (S (m + 1)).C.length → Fin (S m).C.length,
      (∀ j, closure ((S (m + 1)).C.link j) ⊆ (S m).C.link (r j)) ∧
      (∀ j, closure ((S (m + 1)).D.link (finCongr (S (m + 1)).len_eq j)) ⊆
        (S m).D.link (finCongr (S m).len_eq (r j))) := fun m ↦
    Classical.choose_spec (next m (S m))
  choose r hCref hDref using hstep
  obtain ⟨h, hp₁, hq₁, hg⟩ := homeomorph_of_chain_system (fun m ↦ (S m).C) (fun m ↦ (S m).D)
    (fun m ↦ (S m).len_eq) (fun m ↦ (S m).C_mesh) (fun m ↦ (S m).D_mesh) r hCref hDref
    (fun m ↦ (S m).p_excl) (fun m ↦ (S m).q_excl) (fun m ↦ (S m).p'_excl) (fun m ↦ (S m).q'_excl)
  refine ⟨h, hp₁, hq₁, fun x ↦ ?_⟩
  obtain ⟨i, hi, hi'⟩ := hg x 0
  exact ⟨r₁ i, hc i (subset_closure hi), hd i (subset_closure hi')⟩

/-- Prescribe the starting chains in Bing's back-and-forth. Matching holds in the open
links themselves, since the closures at the first refinement are subordinate to them. -/
theorem homeomorph_matching_chains {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε)
    {p q p' q' : X} (hpq : q ∉ composant p) (hp'q' : q' ∉ composant p')
    (C D : TautCoverChain X) (hlen : 2 ≤ C.length) (heq : C.length = D.length)
    (hp : ∀ s, p ∈ C.link s → s.val = 0)
    (hq : ∀ s, q ∈ C.link s → s.val = C.length - 1)
    (hp' : ∀ s, p' ∈ D.link s → s.val = 0)
    (hq' : ∀ s, q' ∈ D.link s → s.val = D.length - 1) :
    ∃ h : X ≃ₜ X, h p = p' ∧ h q = q' ∧
      ∀ x, ∃ i, x ∈ C.link i ∧ h x ∈ D.link (finCongr heq i) :=
  matching_chains_between hNest hfine hNest hfine hpq hp'q' C D hlen heq hp hq hp' hq'

/-- Match two prescribed pairs on possibly different chainable hereditarily
indecomposable metric continua. Each pair must lie in distinct composants. -/
theorem homeomorph_of_nested {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] (hNest : HasNestedSubcontinua X)
    (hfine : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε)
    {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    [ConnectedSpace Y] [Nontrivial Y] (hNest' : HasNestedSubcontinua Y)
    (hfine' : ∀ ε > 0, ∃ D : TautCoverChain Y, D.HasMesh ε)
    {p q : X} {p' q' : Y} (hpq : q ∉ composant p) (hp'q' : q' ∉ composant p') :
    ∃ h : X ≃ₜ Y, h p = p' ∧ h q = q' := by
  obtain ⟨S⟩ := exists_backAndForth_base hNest hfine hNest' hfine' hpq hp'q'
  obtain ⟨h, hp, hq, -⟩ := matching_chains_between hNest hfine hNest' hfine' hpq hp'q'
    S.C S.D S.len_ge S.len_eq S.p_excl S.q_excl S.p'_excl S.q'_excl
  exact ⟨h, hp, hq⟩

/-- Any pair of points in distinct composants of the pseudo-arc can be sent to any other pair of
points in distinct composants by an autohomeomorphism. -/
theorem pseudoArc_homeomorph_of_not_mem_composant
    {p q p' q' : PseudoArcConstruction.Space}
    (hpq : q ∉ composant p) (hp'q' : q' ∉ composant p') :
    ∃ h : PseudoArcConstruction.Space ≃ₜ PseudoArcConstruction.Space,
      h p = p' ∧ h q = q' := by
  exact homeomorph_of_nested PseudoArcConstruction.hasNestedSubcontinua
    (fun _ h ↦ exists_stageChain_hasMesh h) PseudoArcConstruction.hasNestedSubcontinua
    (fun _ h ↦ exists_stageChain_hasMesh h) hpq hp'q'

/-- Bing's theorem (1948): the pseudo-arc is homogeneous. -/
theorem pseudoArc_homogeneous : HomogeneousSpace PseudoArcConstruction.Space := by
  refine ⟨fun x y ↦ ?_⟩
  have hne_x : composant x ≠ univ := pseudoArc_indecomposable.composant_ne_univ x
  have hne_y : composant y ≠ univ := pseudoArc_indecomposable.composant_ne_univ y
  obtain ⟨z, hz⟩ : ∃ z, z ∉ composant x := by
    by_contra hall; push Not at hall
    exact hne_x (eq_univ_of_forall hall)
  obtain ⟨w, hw⟩ : ∃ w, w ∉ composant y := by
    by_contra hall; push Not at hall
    exact hne_y (eq_univ_of_forall hall)
  obtain ⟨h, hxy, _⟩ := pseudoArc_homeomorph_of_not_mem_composant hz hw
  exact ⟨h, hxy⟩

/-- Since the pseudo-arc is nontrivial and homogeneous, it is not rigid. -/
theorem pseudoArc_not_rigid : ¬RigidSpace PseudoArcConstruction.Space := by
  intro hrig
  obtain ⟨x, y, hxy⟩ := exists_pair_ne PseudoArcConstruction.Space
  obtain ⟨h, hmem⟩ := pseudoArc_homogeneous.out x y
  have hid := hrig.out h
  rw [hid] at hmem
  exact hxy hmem


end TopologyByExample.PolishSpaces
