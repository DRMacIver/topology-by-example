/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.Spaces.DeletedTychonoffPlank

/-!
# TBE-OP-4612: Relative covering dimension `dim(Q, X)` need not equal `min {dim Y : Q ⊆ Y ⊆ X}`

We disprove `QagtPartQ1.GeorgiouMegaritisRelDimEqualsMinIntermediateDim`
(Valuyeva Question 1; D. N. Georgiou & A. C. Megaritis, QAGT 29(1), Remark p. 4): there exist a
regular `T₁` (in fact zero-dimensional Tychonoff) space `X` and a subspace `Q ⊆ X` with
`dim(Q, X) = 0` such that no intermediate subspace `Q ⊆ Y ⊆ X` satisfies `dim(Y) = 0`.

## Counterexample

Let `P := OnePoint OmegaOne × OnePoint ℕ` be the Tychonoff plank with corner `c := (∞, ∞)`, and
let `K := DeletedTychonoffPlank = ↥({c}ᶜ : Set P)` be the deleted Tychonoff plank (non-normal,
Tychonoff, totally separated). On the set `X := K × P`, define a topology `τ` in which:
- every point `(k, p)` with `p ≠ c` has basic neighborhoods `{k} × V` (`V ⊆ P \ {c}` open);
- every point `(k, c)` has basic neighborhoods `U × W` (`U ⊆ K` open, `W ⊆ P` open, `c ∈ W`).

Set `Q := {(k, p) ∈ X | p ≠ c}` and `n := 0`.

1. **`X` is regular and `T₁`:** `P` and `K` have clopen bases, yielding a clopen basis of `X`
   and `T₂` separation.
2. **`dim(Q, X) = 0` (`RelDimLe 0 Q`):** Given any finite open cover `U : Fin m → Set X`, for each
   `k ∈ K` pick `i(k)` with `(k, c) ∈ U (i k)` and a clopen neighborhood `W_k ∋ c` in `P` with
   `{k} × W_k ⊆ U (i k)`. Partition the compact clopen set `P \ W_k` into finitely many pairwise
   disjoint clopen pieces refining `{p | (k, p) ∈ U j}`, combine with `W_k \ {c}` on `i(k)`, and
   assemble across all `k ∈ K` to obtain a pairwise disjoint `m`-element open cover of `Q` refining
   `U|_Q`.
3. **No intermediate `Q ⊆ Y ⊆ X` has `CoveringDimLe 0 ↥Y`:** Every space with `CoveringDimLe 0`
   is normal. Yet for any `Y ⊇ Q`, if `K × {c} ⊆ Y` then `K × {c} ≅ K` is a closed non-normal
   subspace of `Y`, while if `(k₀, c) ∉ Y` then `({k₀} × P) ∩ Y = {k₀} × (P \ {c}) ≅ K` is a
   closed non-normal subspace of `Y`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

open Set Filter Topology _root_.OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4612

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1

/-- The closed Tychonoff plank `[0, ω₁] × [0, ω]`. -/
abbrev Plank : Type := OnePoint OmegaOne × OnePoint ℕ

/-- The corner `(ω₁, ω)` of the Tychonoff plank. -/
abbrev corner : Plank := (OnePoint.infty, OnePoint.infty)

/-- The deleted Tychonoff plank `P \ {corner}`. -/
abbrev KSpace : Type := DeletedTychonoffPlank

instance : TotallySeparatedSpace Plank := by
  have _ : TotallySeparatedSpace (WithTop OmegaOne) := totallySeparatedSpace_of_wellFoundedLT
  have _ : TotallySeparatedSpace (WithTop ℕ) := totallySeparatedSpace_of_wellFoundedLT
  have _ : TotallySeparatedSpace (OnePoint OmegaOne) :=
    totallySeparatedSpace_of_injective (onePointHomeomorphWithTop OmegaOne).continuous
      (onePointHomeomorphWithTop OmegaOne).injective
  have _ : TotallySeparatedSpace (OnePoint ℕ) :=
    totallySeparatedSpace_of_injective (onePointHomeomorphWithTop ℕ).continuous
      (onePointHomeomorphWithTop ℕ).injective
  infer_instance

/-- Every compact Hausdorff totally separated space has a basis of clopen sets. -/
lemma exists_isClopen_subset_of_compact {Z : Type} [TopologicalSpace Z]
    [CompactSpace Z] [TotallySeparatedSpace Z]
    {x : Z} {U : Set Z} (hUo : IsOpen U) (hxU : x ∈ U) :
    ∃ C : Set Z, IsClopen C ∧ x ∈ C ∧ C ⊆ U := by
  have hsep : ∀ y : ↥(Uᶜ), ∃ A : Set Z, IsClopen A ∧ x ∈ A ∧ y.val ∉ A := by
    intro y
    have hne : x ≠ y.val := fun h ↦ y.property (h ▸ hxU)
    obtain ⟨A, B, hAo, hBo, hxA, hyB, hcov, hdisj⟩ :=
      TotallySeparatedSpace.isTotallySeparated_univ (mem_univ x) (mem_univ y.val) hne
    have hAcompl : Aᶜ = B := by
      ext z
      constructor
      · intro hzA
        rcases hcov (mem_univ z) with h | h
        · exact absurd h hzA
        · exact h
      · intro hzB hzA
        exact Set.disjoint_left.mp hdisj hzA hzB
    have hAc : IsClosed A := by
      rw [← isOpen_compl_iff, hAcompl]
      exact hBo
    exact ⟨A, ⟨hAc, hAo⟩, hxA, fun h ↦ Set.disjoint_left.mp hdisj h hyB⟩
  choose A hAcl hxA hyA using hsep
  have hcomp : IsCompact Uᶜ := hUo.isClosed_compl.isCompact
  have hcov : Uᶜ ⊆ ⋃ y : ↥(Uᶜ), (A y)ᶜ := fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hyA ⟨y, hy⟩⟩
  obtain ⟨F, hFsub⟩ := hcomp.elim_finite_subcover (fun y : ↥(Uᶜ) ↦ (A y)ᶜ)
    (fun y ↦ (hAcl y).1.isOpen_compl) hcov
  let C : Set Z := ⋂ y ∈ F, A y
  refine ⟨C, ?_, ?_, ?_⟩
  · exact isClopen_biInter_finset fun y _ ↦ hAcl y
  · exact mem_iInter₂.mpr fun y _ ↦ hxA y
  · intro z hz
    by_contra hzU
    obtain ⟨y, hyF, hyz⟩ := mem_iUnion₂.mp (hFsub hzU)
    exact hyz (mem_iInter₂.mp hz y hyF)

/-- Every open neighborhood in `KSpace = P \ {corner}` contains a clopen neighborhood. -/
lemma exists_isClopen_subset_kspace {k : KSpace} {U : Set KSpace} (hUo : IsOpen U) (hkU : k ∈ U) :
    ∃ C : Set KSpace, IsClopen C ∧ k ∈ C ∧ C ⊆ U := by
  rw [isOpen_induced_iff] at hUo
  obtain ⟨W, hWo, hWpre⟩ := hUo
  have hkW : k.val ∈ W := by
    rw [← hWpre] at hkU
    exact hkU
  obtain ⟨D, hDcl, hkD, hDW⟩ := exists_isClopen_subset_of_compact hWo hkW
  refine ⟨Subtype.val ⁻¹' D, hDcl.preimage continuous_subtypeVal, hkD, ?_⟩
  intro x hx
  rw [← hWpre]
  exact hDW hx

/-- Underlying set `K × P` of the counterexample space, wrapped to carry the custom topology. -/
structure CounterSpace where
  /-- The base point in the deleted Tychonoff plank `K`. -/
  fst : KSpace
  /-- The fiber point in the closed Tychonoff plank `P`. -/
  snd : Plank

/-- Custom topology on `CounterSpace`: open sets are unions of Type 1 (`{k} × V`, `c ∉ V`) and
Type 2 (`U × W`, `c ∈ W`) rectangles. -/
instance : TopologicalSpace CounterSpace where
  IsOpen S :=
    (∀ x ∈ S, x.snd ≠ corner →
      ∃ V : Set Plank, IsOpen V ∧ x.snd ∈ V ∧ corner ∉ V ∧
        {y : CounterSpace | y.fst = x.fst ∧ y.snd ∈ V} ⊆ S) ∧
    (∀ x ∈ S, x.snd = corner →
      ∃ (U : Set KSpace) (W : Set Plank), IsOpen U ∧ IsOpen W ∧
        x.fst ∈ U ∧ corner ∈ W ∧
        {y : CounterSpace | y.fst ∈ U ∧ y.snd ∈ W} ⊆ S)
  isOpen_univ := by
    refine ⟨fun x _ hne ↦ ⟨{corner}ᶜ, isClosed_singleton.isOpen_compl, hne, by simp,
      subset_univ _⟩, fun x _ _ ↦ ⟨univ, univ, isOpen_univ, isOpen_univ, trivial, trivial,
      subset_univ _⟩⟩
  isOpen_inter S₁ S₂ h₁ h₂ := by
    refine ⟨fun x hx hne ↦ ?_, fun x hx heq ↦ ?_⟩
    · obtain ⟨V₁, hV₁o, hxV₁, hcV₁, hsub₁⟩ := h₁.1 x hx.1 hne
      obtain ⟨V₂, hV₂o, hxV₂, hcV₂, hsub₂⟩ := h₂.1 x hx.2 hne
      exact ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨hxV₁, hxV₂⟩, fun h ↦ hcV₁ h.1,
        fun y hy ↦ ⟨hsub₁ ⟨hy.1, hy.2.1⟩, hsub₂ ⟨hy.1, hy.2.2⟩⟩⟩
    · obtain ⟨U₁, W₁, hU₁o, hW₁o, hxU₁, hcW₁, hsub₁⟩ := h₁.2 x hx.1 heq
      obtain ⟨U₂, W₂, hU₂o, hW₂o, hxU₂, hcW₂, hsub₂⟩ := h₂.2 x hx.2 heq
      exact ⟨U₁ ∩ U₂, W₁ ∩ W₂, hU₁o.inter hU₂o, hW₁o.inter hW₂o, ⟨hxU₁, hxU₂⟩, ⟨hcW₁, hcW₂⟩,
        fun y hy ↦ ⟨hsub₁ ⟨hy.1.1, hy.2.1⟩, hsub₂ ⟨hy.1.2, hy.2.2⟩⟩⟩
  isOpen_sUnion 𝒮 h𝒮 := by
    refine ⟨fun x hx hne ↦ ?_, fun x hx heq ↦ ?_⟩
    · obtain ⟨S, hS𝒮, hxS⟩ := mem_sUnion.mp hx
      obtain ⟨V, hVo, hxV, hcV, hsub⟩ := (h𝒮 S hS𝒮).1 x hxS hne
      exact ⟨V, hVo, hxV, hcV, hsub.trans (subset_sUnion_of_mem hS𝒮)⟩
    · obtain ⟨S, hS𝒮, hxS⟩ := mem_sUnion.mp hx
      obtain ⟨U, W, hUo, hWo, hxU, hcW, hsub⟩ := (h𝒮 S hS𝒮).2 x hxS heq
      exact ⟨U, W, hUo, hWo, hxU, hcW, hsub.trans (subset_sUnion_of_mem hS𝒮)⟩

lemma isOpen_type1 {k : KSpace} {V : Set Plank} (hVo : IsOpen V) (hcV : corner ∉ V) :
    IsOpen {y : CounterSpace | y.fst = k ∧ y.snd ∈ V} := by
  refine ⟨fun x hx _ ↦ ⟨V, hVo, hx.2, hcV, fun y hy ↦ ⟨hy.1.trans hx.1, hy.2⟩⟩,
    fun x hx heq ↦ absurd (heq ▸ hx.2) hcV⟩

lemma isClosed_type1 {k : KSpace} {V : Set Plank} (hVcl : IsClopen V) (hcV : corner ∉ V) :
    IsClosed {y : CounterSpace | y.fst = k ∧ y.snd ∈ V} := by
  rw [← isOpen_compl_iff]
  refine ⟨fun x hx hne ↦ ?_, fun x _ _ ↦ ?_⟩
  · by_cases hxV : x.snd ∈ V
    · have hneK : x.fst ≠ k := fun h ↦ hx ⟨h, hxV⟩
      exact ⟨V, hVcl.2, hxV, hcV, fun y hy hyB ↦ hneK (hy.1.symm.trans hyB.1)⟩
    · exact ⟨Vᶜ ∩ {corner}ᶜ, hVcl.1.isOpen_compl.inter isClosed_singleton.isOpen_compl,
        ⟨hxV, hne⟩, fun h ↦ h.2 rfl, fun y hy hyB ↦ hy.2.1 hyB.2⟩
  · exact ⟨univ, Vᶜ, isOpen_univ, hVcl.1.isOpen_compl, trivial, hcV,
      fun y hy hyB ↦ hy.2 hyB.2⟩

lemma isOpen_type2 {U : Set KSpace} {W : Set Plank} (hUo : IsOpen U) (hWo : IsOpen W)
    (hcW : corner ∈ W) :
    IsOpen {y : CounterSpace | y.fst ∈ U ∧ y.snd ∈ W} := by
  refine ⟨fun x hx hne ↦ ⟨W ∩ {corner}ᶜ, hWo.inter isClosed_singleton.isOpen_compl,
      ⟨hx.2, hne⟩, fun h ↦ h.2 rfl, fun y hy ↦ ⟨hy.1 ▸ hx.1, hy.2.1⟩⟩,
    fun x hx _ ↦ ⟨U, W, hUo, hWo, hx.1, hcW, subset_rfl⟩⟩

lemma isClosed_type2 {U : Set KSpace} {W : Set Plank} (hUcl : IsClopen U) (hWcl : IsClopen W)
    (hcW : corner ∈ W) :
    IsClosed {y : CounterSpace | y.fst ∈ U ∧ y.snd ∈ W} := by
  rw [← isOpen_compl_iff]
  refine ⟨fun x hx hne ↦ ?_, fun x hx heq ↦ ?_⟩
  · by_cases hxU : x.fst ∈ U
    · have hxW : x.snd ∉ W := fun h ↦ hx ⟨hxU, h⟩
      exact ⟨Wᶜ, hWcl.1.isOpen_compl, hxW, fun h ↦ h hcW, fun y hy hyB ↦ hy.2 hyB.2⟩
    · exact ⟨{corner}ᶜ, isClosed_singleton.isOpen_compl, hne, by simp,
        fun y hy hyB ↦ hxU (hy.1 ▸ hyB.1)⟩
  · have hxU : x.fst ∉ U := fun h ↦ hx ⟨h, heq ▸ hcW⟩
    exact ⟨Uᶜ, univ, hUcl.1.isOpen_compl, isOpen_univ, hxU, trivial,
      fun y hy hyB ↦ hy.1 hyB.1⟩

instance : T1Space CounterSpace where
  t1 x := by
    rw [← isOpen_compl_iff]
    refine ⟨fun y hy hne ↦ ?_, fun y hy heq ↦ ?_⟩
    · by_cases hfst : y.fst = x.fst
      · have hsnd : y.snd ≠ x.snd := fun h ↦ hy (by cases x; cases y; simp_all)
        exact ⟨{x.snd}ᶜ ∩ {corner}ᶜ,
          isClosed_singleton.isOpen_compl.inter isClosed_singleton.isOpen_compl,
          ⟨hsnd, hne⟩, fun h ↦ h.2 rfl, fun z hz hzx ↦ hz.2.1 (congrArg CounterSpace.snd hzx)⟩
      · exact ⟨{corner}ᶜ, isClosed_singleton.isOpen_compl, hne, by simp,
          fun z hz hzx ↦ hfst (hz.1.symm.trans (congrArg CounterSpace.fst hzx))⟩
    · by_cases hfst : y.fst = x.fst
      · have hsnd : x.snd ≠ corner := fun h ↦ hy (by cases x; cases y; simp_all)
        exact ⟨univ, {x.snd}ᶜ, isOpen_univ, isClosed_singleton.isOpen_compl, trivial, hsnd.symm,
          fun z hz hzx ↦ hz.2 (congrArg CounterSpace.snd hzx)⟩
      · exact ⟨{x.fst}ᶜ, univ, isClosed_singleton.isOpen_compl, isOpen_univ, hfst, trivial,
          fun z hz hzx ↦ hz.1 (congrArg CounterSpace.fst hzx)⟩

instance : RegularSpace CounterSpace := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  obtain ⟨S, hSs, hSo, hxS⟩ := mem_nhds_iff.mp hs
  by_cases hcor : x.snd = corner
  · obtain ⟨U, W, hUo, hWo, hxU, hcW, hsub⟩ := hSo.2 x hxS hcor
    obtain ⟨U', hU'cl, hxU', hU'U⟩ := exists_isClopen_subset_kspace hUo hxU
    obtain ⟨W', hW'cl, hcW', hW'W⟩ := exists_isClopen_subset_of_compact hWo hcW
    let B : Set CounterSpace := {y | y.fst ∈ U' ∧ y.snd ∈ W'}
    refine ⟨B, (isOpen_type2 hU'cl.2 hW'cl.2 hcW').mem_nhds ⟨hxU', hcor ▸ hcW'⟩,
      isClosed_type2 hU'cl hW'cl hcW', fun y hy ↦ hSs (hsub ⟨hU'U hy.1, hW'W hy.2⟩)⟩
  · obtain ⟨V, hVo, hxV, hcV, hsub⟩ := hSo.1 x hxS hcor
    obtain ⟨V', hV'cl, hxV', hV'V⟩ := exists_isClopen_subset_of_compact hVo hxV
    have hcV' : corner ∉ V' := fun h ↦ hcV (hV'V h)
    let B : Set CounterSpace := {y | y.fst = x.fst ∧ y.snd ∈ V'}
    refine ⟨B, (isOpen_type1 hV'cl.2 hcV').mem_nhds ⟨rfl, hxV'⟩,
      isClosed_type1 hV'cl hcV', fun y hy ↦ hSs (hsub ⟨hy.1, hV'V hy.2⟩)⟩

/-- The open subspace `Q = K × (P \ {corner}) ⊆ CounterSpace`. -/
def QSet : Set CounterSpace := {x : CounterSpace | x.snd ≠ corner}

/-- Partition of a compact clopen subset `C ⊆ P \ {corner}` into `k` pairwise disjoint clopen
sets refining an open cover `U` of `CounterSpace` on the fiber `{a} × C`. -/
lemma fiber_clopen_partition {k : ℕ} (U : Fin k → Set CounterSpace)
    (hUo : ∀ i, IsOpen (U i)) (hUcov : ⋃ i, U i = univ) (a : KSpace)
    {C : Set Plank} (hCcl : IsClopen C) (hcC : corner ∉ C) :
    ∃ E : Fin k → Set Plank,
      (∀ i, IsClopen (E i)) ∧ (∀ i, E i ⊆ C) ∧ (⋃ i, E i = C) ∧
      Pairwise (fun i j ↦ Disjoint (E i) (E j)) ∧
      (∀ i, ∀ p ∈ E i, CounterSpace.mk a p ∈ U i) := by
  classical
  have hcovP : ∀ p : ↥C, ∃ (i : Fin k) (B : Set Plank),
      IsClopen B ∧ p.val ∈ B ∧ corner ∉ B ∧ ∀ q ∈ B, CounterSpace.mk a q ∈ U i := by
    intro p
    have hmem : CounterSpace.mk a p.val ∈ ⋃ i, U i := by rw [hUcov]; trivial
    obtain ⟨i, hi⟩ := mem_iUnion.mp hmem
    have hne : p.val ≠ corner := fun h ↦ hcC (h ▸ p.property)
    obtain ⟨V, hVo, hpV, hcV, hsub⟩ := (hUo i).1 ⟨a, p.val⟩ hi hne
    obtain ⟨B, hBcl, hpB, hBV⟩ := exists_isClopen_subset_of_compact hVo hpV
    exact ⟨i, B, hBcl, hpB, fun h ↦ hcV (hBV h), fun q hq ↦ hsub ⟨rfl, hBV hq⟩⟩
  choose idx B hBcl hpB hcB hBU using hcovP
  have hCcomp : IsCompact C := hCcl.1.isCompact
  have hcovB : C ⊆ ⋃ p : ↥C, B p := fun p hp ↦ mem_iUnion.mpr ⟨⟨p, hp⟩, hpB ⟨p, hp⟩⟩
  obtain ⟨F, hFsub⟩ := hCcomp.elim_finite_subcover B (fun p ↦ (hBcl p).2) hcovB
  let L : List ↥C := F.toList
  let idxL (s : Fin L.length) : Fin k := idx L[s]
  let BL (s : Fin L.length) : Set Plank := B L[s]
  have hBLcl : ∀ s, IsClopen (BL s) := fun s ↦ hBcl L[s]
  have hBLU : ∀ s, ∀ q ∈ BL s, CounterSpace.mk a q ∈ U (idxL s) := fun s ↦ hBU L[s]
  let D (s : Fin L.length) : Set Plank :=
    C ∩ BL s ∩ ⋂ t ∈ Finset.univ.filter (fun t : Fin L.length ↦ t.val < s.val), (BL t)ᶜ
  have hDcl : ∀ s, IsClopen (D s) := fun s ↦
    (hCcl.inter (hBLcl s)).inter (isClopen_biInter_finset fun t _ ↦ (hBLcl t).compl)
  have hDdisj : Pairwise fun s₁ s₂ ↦ Disjoint (D s₁) (D s₂) := by
    intro s₁ s₂ hne
    rw [Set.disjoint_left]
    intro p hp₁ hp₂
    rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hne) with hlt | hgt
    · exact (mem_iInter₂.mp hp₂.2 s₁ (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hlt⟩)) hp₁.1.2
    · exact (mem_iInter₂.mp hp₁.2 s₂ (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hgt⟩)) hp₂.1.2
  have hDcov : ∀ p ∈ C, ∃ s : Fin L.length, p ∈ D s := by
    intro p hpC
    have hex : ∃ n : ℕ, ∃ hn : n < L.length, p ∈ BL ⟨n, hn⟩ := by
      obtain ⟨q, hqF, hpBq⟩ := mem_iUnion₂.mp (hFsub hpC)
      have hqL : q ∈ L := Finset.mem_toList.mpr hqF
      obtain ⟨n, hn, hLn⟩ := List.getElem_of_mem hqL
      refine ⟨n, hn, ?_⟩
      change p ∈ B L[n]
      rwa [hLn]
    let n₀ := Nat.find hex
    obtain ⟨hn₀, hpB₀⟩ := Nat.find_spec hex
    refine ⟨⟨n₀, hn₀⟩, ⟨hpC, hpB₀⟩, ?_⟩
    refine mem_iInter₂.mpr fun t ht hpt ↦ ?_
    exact Nat.find_min hex (Finset.mem_filter.mp ht).2 ⟨t.isLt, hpt⟩
  let E (i : Fin k) : Set Plank :=
    ⋃ s ∈ Finset.univ.filter (fun s : Fin L.length ↦ idxL s = i), D s
  refine ⟨E, fun i ↦ isClopen_biUnion_finset fun s _ ↦ hDcl s, ?_, ?_, ?_, ?_⟩
  · intro i p hp
    obtain ⟨s, _, hps⟩ := mem_iUnion₂.mp hp
    exact hps.1.1
  · ext p
    constructor
    · intro hp
      obtain ⟨i, hi⟩ := mem_iUnion.mp hp
      obtain ⟨s, _, hps⟩ := mem_iUnion₂.mp hi
      exact hps.1.1
    · intro hpC
      obtain ⟨s, hps⟩ := hDcov p hpC
      exact mem_iUnion.mpr ⟨idxL s,
        mem_iUnion₂.mpr ⟨s, Finset.mem_filter.mpr ⟨Finset.mem_univ _, rfl⟩, hps⟩⟩
  · intro i j hij
    rw [Set.disjoint_left]
    intro p hpi hpj
    obtain ⟨s₁, hs₁, hp₁⟩ := mem_iUnion₂.mp hpi
    obtain ⟨s₂, hs₂, hp₂⟩ := mem_iUnion₂.mp hpj
    have hne : s₁ ≠ s₂ := fun h ↦
      hij ((Finset.mem_filter.mp hs₁).2.symm.trans (h ▸ (Finset.mem_filter.mp hs₂).2))
    exact Set.disjoint_left.mp (hDdisj hne) hp₁ hp₂
  · intro i p hp
    obtain ⟨s, hs, hps⟩ := mem_iUnion₂.mp hp
    rw [← (Finset.mem_filter.mp hs).2]
    exact hBLU s p hps.1.2

/-- `dim(QSet, CounterSpace) = 0`. -/
lemma relDimLe_zero_QSet : RelDimLe 0 QSet := by
  intro k U hUo hUcov
  have hfiber : ∀ a : KSpace, ∃ F : Fin k → Set Plank,
      (∀ i, IsOpen (F i) ∧ corner ∉ F i) ∧
      (∀ p : Plank, p ≠ corner → ∃ i, p ∈ F i) ∧
      Pairwise (fun i j ↦ Disjoint (F i) (F j)) ∧
      (∀ i, ∀ p ∈ F i, CounterSpace.mk a p ∈ U i) := by
    intro a
    have hcor : CounterSpace.mk a corner ∈ ⋃ i, U i := by rw [hUcov]; trivial
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp hcor
    obtain ⟨Oa, Wa, _, hWao, haOa, hcWa, hsubWa⟩ := (hUo i₀).2 ⟨a, corner⟩ hi₀ rfl
    obtain ⟨W, hWcl, hcW, hWWa⟩ := exists_isClopen_subset_of_compact hWao hcWa
    obtain ⟨E, hEcl, hEsub, hEcov, hEdisj, hEU⟩ :=
      fiber_clopen_partition U hUo hUcov a hWcl.compl (fun h ↦ h hcW)
    let F (i : Fin k) : Set Plank :=
      E i ∪ (if i = i₀ then W \ {corner} else ∅)
    refine ⟨F, ?_, ?_, ?_, ?_⟩
    · intro i
      refine ⟨?_, ?_⟩
      · refine (hEcl i).2.union ?_
        split_ifs
        · exact hWcl.2.sdiff isClosed_singleton
        · exact isOpen_empty
      · rintro (hE | hW)
        · exact (hEsub i hE) hcW
        · split_ifs at hW
          · exact hW.2 rfl
          · exact hW
    · intro p hpne
      by_cases hpW : p ∈ W
      · refine ⟨i₀, Or.inr ?_⟩
        simp only [↓reduceIte]
        exact ⟨hpW, hpne⟩
      · have hpC : p ∈ ⋃ i, E i := by rw [hEcov]; exact hpW
        obtain ⟨i, hi⟩ := mem_iUnion.mp hpC
        exact ⟨i, Or.inl hi⟩
    · intro i j hij
      rw [Set.disjoint_left]
      intro p hpi hpj
      rcases hpi with hEi | hWi <;> rcases hpj with hEj | hWj
      · exact Set.disjoint_left.mp (hEdisj hij) hEi hEj
      · split_ifs at hWj
        · exact (hEsub i hEi) hWj.1
        · exact hWj
      · split_ifs at hWi
        · exact (hEsub j hEj) hWi.1
        · exact hWi
      · split_ifs at hWi hWj with hi hj
        · exact hij (hi.trans hj.symm)
        · exact hWj
        · exact hWi
        · exact hWi
    · intro i p hp
      rcases hp with hE | hW
      · exact hEU i p hE
      · split_ifs at hW with hi
        · subst hi
          exact hsubWa ⟨haOa, hWWa hW.1⟩
        · exact False.elim hW
  choose F hFo hFcov hFdisj hFU using hfiber
  let V (i : Fin k) : Set ↥QSet := {q : ↥QSet | q.val.snd ∈ F q.val.fst i}
  refine ⟨k, V, ?_, ?_, ?_⟩
  · intro i
    refine ⟨?_, i, fun q hq ↦ hFU q.val.fst i q.val.snd hq⟩
    rw [isOpen_induced_iff]
    refine ⟨⋃ a : KSpace, {y : CounterSpace | y.fst = a ∧ y.snd ∈ F a i},
      isOpen_iUnion fun a ↦ isOpen_type1 (hFo a i).1 (hFo a i).2, ?_⟩
    ext q
    simp only [V, mem_preimage, mem_iUnion, mem_ofPred_eq]
    constructor
    · rintro ⟨a, ha, hF⟩
      exact ha ▸ hF
    · intro h
      exact ⟨q.val.fst, rfl, h⟩
  · ext q
    simp only [mem_iUnion, mem_univ, iff_true]
    exact hFcov q.val.fst q.val.snd q.property
  · intro q
    rw [Set.ncard_le_one_iff_eq]
    obtain ⟨i, hi⟩ := hFcov q.val.fst q.val.snd q.property
    refine Or.inr ⟨i, Set.ext fun j ↦ ⟨fun hj ↦ ?_, fun hj ↦ hj ▸ hi⟩⟩
    by_contra hne
    exact Set.disjoint_left.mp (hFdisj q.val.fst hne) hj hi

/-- Every space with `CoveringDimLe 0` is normal. -/
lemma normalSpace_of_coveringDimLe_zero {Z : Type} [TopologicalSpace Z]
    (h0 : CoveringDimLe 0 Z) : NormalSpace Z := by
  refine ⟨fun A B hAc hBc hAB ↦ ?_⟩
  let U : Fin 2 → Set Z := ![Aᶜ, Bᶜ]
  have hUo : ∀ i : Fin 2, IsOpen (U i) := by
    intro i; fin_cases i
    · exact hAc.isOpen_compl
    · exact hBc.isOpen_compl
  have hUcov : ⋃ i : Fin 2, U i = univ := by
    ext z
    simp only [mem_iUnion, mem_univ, iff_true]
    by_cases hzA : z ∈ A
    · exact ⟨1, fun hzB ↦ Set.disjoint_left.mp hAB hzA hzB⟩
    · exact ⟨0, hzA⟩
  obtain ⟨m, V, hV, hVcov, hVord⟩ := h0 2 U hUo hUcov
  let OA : Set Z := ⋃ (j : Fin m) (_ : V j ⊆ Bᶜ), V j
  let OB : Set Z := ⋃ (j : Fin m) (_ : ¬ V j ⊆ Bᶜ), V j
  refine ⟨OA, OB, isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ (hV j).1,
    isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ (hV j).1, ?_, ?_, ?_⟩
  · intro z hzA
    have hzm : z ∈ ⋃ j, V j := by rw [hVcov]; trivial
    obtain ⟨j, hzj⟩ := mem_iUnion.mp hzm
    obtain ⟨i, hi⟩ := (hV j).2
    have hsub : V j ⊆ Bᶜ := by
      fin_cases i
      · exact absurd hzA (hi hzj)
      · exact hi
    exact mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨hsub, hzj⟩⟩
  · intro z hzB
    have hzm : z ∈ ⋃ j, V j := by rw [hVcov]; trivial
    obtain ⟨j, hzj⟩ := mem_iUnion.mp hzm
    have hnsub : ¬ V j ⊆ Bᶜ := fun h ↦ h hzj hzB
    exact mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨hnsub, hzj⟩⟩
  · rw [Set.disjoint_left]
    intro z hzA hzB
    simp only [OA, OB, mem_iUnion] at hzA hzB
    obtain ⟨j₁, hj₁sub, hzj₁⟩ := hzA
    obtain ⟨j₂, hj₂nsub, hzj₂⟩ := hzB
    have hne : j₁ ≠ j₂ := fun h ↦ hj₂nsub (h ▸ hj₁sub)
    have hcard : ({j₁, j₂} : Set (Fin m)).ncard ≤ {j : Fin m | z ∈ V j}.ncard :=
      Set.ncard_le_ncard (fun j hj ↦ by rcases hj with rfl | rfl <;> assumption) (Set.toFinite _)
    rw [Set.ncard_pair hne] at hcard
    have hle := hVord z
    omega

/-- Any space admitting a closed embedding of `KSpace` (the deleted Tychonoff plank) is not
normal. -/
lemma not_normalSpace_of_closedEmbedding_kspace {Z : Type} [TopologicalSpace Z]
    {e : KSpace → Z} (he : Topology.IsClosedEmbedding e) : ¬ NormalSpace Z := by
  intro _
  have _ : NormalSpace KSpace := he.normalSpace
  exact TychonoffPlank.not_normalSpace_deleted_onePoint inferInstance

/-- Embedding `KSpace` into `Y` as `K × {corner}` when `K × {corner} ⊆ Y`. -/
lemma closedEmbedding_top {Y : Set CounterSpace} (hAll : ∀ a : KSpace, ⟨a, corner⟩ ∈ Y) :
    Topology.IsClosedEmbedding (fun a : KSpace ↦ (⟨⟨a, corner⟩, hAll a⟩ : ↥Y)) := by
  let e : KSpace → ↥Y := fun a ↦ ⟨⟨a, corner⟩, hAll a⟩
  have hcont : Continuous e := by
    refine Continuous.subtype_mk ?_ _
    rw [continuous_def]
    intro S hSo
    rw [isOpen_iff_forall_mem_open]
    intro a ha
    obtain ⟨U, _, hUo, _, haU, hcW, hsub⟩ := hSo.2 ⟨a, corner⟩ ha rfl
    exact ⟨U, fun b hb ↦ hsub ⟨hb, hcW⟩, hUo, haU⟩
  have hind : Topology.IsInducing e := by
    rw [Topology.isInducing_iff]
    refine le_antisymm hcont.le_induced ?_
    intro U hUo
    refine ⟨Subtype.val ⁻¹' {y : CounterSpace | y.fst ∈ U ∧ y.snd ∈ (univ : Set Plank)},
      (isOpen_type2 hUo isOpen_univ trivial).preimage continuous_subtypeVal, ?_⟩
    ext a
    simp [e]
  have hinj : Function.Injective e := fun a b h ↦ congrArg (fun y : ↥Y ↦ y.val.fst) h
  have hclosed : IsClosed (range e) := by
    rw [isClosed_induced_iff]
    refine ⟨{y : CounterSpace | y.snd = corner}, ?_, ?_⟩
    · rw [← isOpen_compl_iff]
      refine ⟨fun x hx hne ↦ ⟨{corner}ᶜ, isClosed_singleton.isOpen_compl, hne, by simp,
        fun y hy ↦ hy.2⟩, fun x hx heq ↦ absurd heq hx⟩
    · ext ⟨⟨a, p⟩, hp⟩
      simp only [mem_preimage, mem_ofPred_eq, mem_range, Subtype.mk.injEq, CounterSpace.mk.injEq,
        e]
      constructor
      · intro hp'
        exact ⟨a, rfl, hp'.symm⟩
      · rintro ⟨b, _, hp'⟩
        exact hp'.symm
  exact ⟨⟨hind, hinj⟩, hclosed⟩

/-- Embedding `KSpace` into `Y` as `{a₀} × (P \ {corner})` when `QSet ⊆ Y` and
`⟨a₀, corner⟩ ∉ Y`. -/
lemma closedEmbedding_fiber {Y : Set CounterSpace} (hQY : QSet ⊆ Y) {a₀ : KSpace}
    (hnot : ⟨a₀, corner⟩ ∉ Y) :
    Topology.IsClosedEmbedding (fun p : KSpace ↦ (⟨⟨a₀, p.val⟩, hQY p.property⟩ : ↥Y)) := by
  let e : KSpace → ↥Y := fun p ↦ ⟨⟨a₀, p.val⟩, hQY p.property⟩
  have hcont : Continuous e := by
    refine Continuous.subtype_mk ?_ _
    rw [continuous_def]
    intro S hSo
    rw [isOpen_iff_forall_mem_open]
    intro p hp
    obtain ⟨V, hVo, hpV, _, hsub⟩ := hSo.1 ⟨a₀, p.val⟩ hp p.property
    exact ⟨Subtype.val ⁻¹' V, fun q hq ↦ hsub ⟨rfl, hq⟩,
      hVo.preimage continuous_subtypeVal, hpV⟩
  have hind : Topology.IsInducing e := by
    rw [Topology.isInducing_iff]
    refine le_antisymm hcont.le_induced ?_
    intro U hUo
    rw [isOpen_induced_iff] at hUo
    obtain ⟨V, hVo, rfl⟩ := hUo
    let V' : Set Plank := V ∩ {corner}ᶜ
    have hV'o : IsOpen V' := hVo.inter isClosed_singleton.isOpen_compl
    have hcV' : corner ∉ V' := fun h ↦ h.2 rfl
    refine ⟨Subtype.val ⁻¹' {y : CounterSpace | y.fst = a₀ ∧ y.snd ∈ V'},
      (isOpen_type1 hV'o hcV').preimage continuous_subtypeVal, ?_⟩
    ext p
    simp only [e, V', mem_preimage, mem_ofPred_eq, mem_inter_iff, mem_compl_iff, mem_singleton_iff,
      true_and, and_iff_left_iff_imp]
    intro _
    exact p.property
  have hinj : Function.Injective e := fun p q h ↦
    Subtype.ext (congrArg (fun y : ↥Y ↦ y.val.snd) h)
  have hclosed : IsClosed (range e) := by
    rw [isClosed_induced_iff]
    refine ⟨{y : CounterSpace | y.fst = a₀}, ?_, ?_⟩
    · rw [← isOpen_compl_iff]
      have hopen : IsOpen ({y : CounterSpace | y.fst ∈ ({a₀}ᶜ : Set KSpace) ∧
          y.snd ∈ (univ : Set Plank)}) :=
        isOpen_type2 isClosed_singleton.isOpen_compl isOpen_univ trivial
      convert hopen using 1
      ext y
      simp
    · ext ⟨⟨a, p⟩, hp⟩
      simp only [mem_preimage, mem_ofPred_eq, mem_range, Subtype.mk.injEq, CounterSpace.mk.injEq,
        e]
      constructor
      · rintro rfl
        have hpne : p ≠ corner := fun h ↦ hnot (h ▸ hp)
        exact ⟨⟨p, hpne⟩, rfl, rfl⟩
      · rintro ⟨q, ha, _⟩
        exact ha.symm
  exact ⟨⟨hind, hinj⟩, hclosed⟩

/-- **TBE-OP-4612** is false: `CounterSpace` is regular `T₁` and `QSet ⊆ CounterSpace` satisfies
`RelDimLe 0 QSet`, yet no intermediate subspace `QSet ⊆ Y ⊆ CounterSpace` is normal (hence none
satisfies `CoveringDimLe 0 ↥Y`). -/
theorem disproved : ¬ QagtPartQ1.GeorgiouMegaritisRelDimEqualsMinIntermediateDim := by
  intro h
  obtain ⟨Y, hQY, hYdim⟩ := h CounterSpace QSet 0 inferInstance inferInstance relDimLe_zero_QSet
  have hYnorm : NormalSpace ↥Y := normalSpace_of_coveringDimLe_zero hYdim
  by_cases hAll : ∀ a : KSpace, ⟨a, corner⟩ ∈ Y
  · exact not_normalSpace_of_closedEmbedding_kspace (closedEmbedding_top hAll) hYnorm
  · push Not at hAll
    obtain ⟨a₀, ha₀⟩ := hAll
    exact not_normalSpace_of_closedEmbedding_kspace (closedEmbedding_fiber hQY ha₀) hYnorm

end TopologyByExample.OpenProblems.Solutions.TbeOp4612
