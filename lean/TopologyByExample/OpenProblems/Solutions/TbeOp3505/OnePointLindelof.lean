/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces

/-!
# TBE-OP-2722: A Tychonoff `ℝ`-harmonic space that is not locally compact

We prove `CpTheoryAndFunctionSpaces.TychonoffRHarmonicNotLocallyCompact`
(Open Problems in Topology II, Ch. 3, Problem 13, p. 20): there exists a Tychonoff space `Y`
that is not locally compact, yet the compact-open, Isbell, and greatest splitting topologies on
`C(Y, ℝ)` all coincide.

## Construction

Let `A := ℕ → Bool` (uncountable) and `Y := Option A`, where every `some a` is isolated and a
neighborhood of `none` is any set containing `none` with countable complement in `A` (the
one-point Lindelöfization of the uncountable discrete space `A`).

1. **Tychonoff (`T35Space Y`):** Every `some a` and every open neighborhood of `none` is clopen,
   so `Y` is zero-dimensional `T₁`, hence Tychonoff.
2. **Every compact subset of `Y` is finite (`¬ LocallyCompactSpace Y`):** An infinite subset
   contains a sequence `some (s n)` that can be covered by `{some (s n)}` together with the open
   neighborhood `Y \ {some (s n) | n ∈ ℕ}` of `none`, admitting no finite subcover. Hence no open
   neighborhood of `none` has compact closure, so `Y` is not locally compact.
3. **Coincidence of topologies (`compactOpen = tIsbell = tSplit`):**
   - `tIsbell ≤ compactOpen` holds generally (each compact `K` induces a Scott-open family).
   - `tSplit ≤ tIsbell` holds generally (`tIsbell` is a splitting topology).
   - `compactOpen ≤ tPointwise` holds generally (every singleton is compact).
   - `tPointwise ≤ tSplit`: Every `f ∈ C(Y, ℝ)` has countable support
     `supp f = {a | f (some a) ≠ f none}`. For any countable `C ⊆ A`, evaluation on
     `Z_C = {f | supp f ⊆ C}` (with the pointwise topology) is jointly continuous, so the
     inclusion `Z_C → (C(Y, ℝ), tSplit)` is continuous. If a `tSplit`-open set `O ∋ f₀` failed to
     contain any pointwise neighborhood of `f₀`, closing `supp f₀` under chosen counterexamples
     yields a countable `C_ω` whose `Z_{C_ω}` contradicts continuity of the inclusion at `f₀`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3505.OnePointLindelof

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
open Set Filter Topology TopologicalSpace

/-- Uncountable index set `A := ℕ → Bool`. -/
abbrev Idx : Type := ℕ → Bool

lemma not_countable_idx : ¬ Countable Idx := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat Idx
  obtain ⟨n, hn⟩ := hf (fun k ↦ !(f k k))
  have hfn : f n n = !(f n n) := congrFun hn n
  cases hval : f n n <;> simp [hval] at hfn

/-- Underlying type of the one-point Lindelöfization `L(A)` of discrete `A = ℕ → Bool`. -/
structure LindelofSpace where
  /-- `none` is the non-isolated point `∞`; `some a` is an isolated point. -/
  val : Option Idx

/-- The one-point Lindelöfization topology on `LindelofSpace`. -/
instance : TopologicalSpace LindelofSpace where
  IsOpen U := ⟨none⟩ ∈ U → {a : Idx | ⟨some a⟩ ∉ U}.Countable
  isOpen_univ _ := by simp
  isOpen_inter s t hs ht hmem := by
    have hsub : {a : Idx | ⟨some a⟩ ∉ s ∩ t} =
        {a : Idx | ⟨some a⟩ ∉ s} ∪ {a : Idx | ⟨some a⟩ ∉ t} := by
      ext a
      exact not_and_or
    rw [hsub]
    exact (hs hmem.1).union (ht hmem.2)
  isOpen_sUnion S hS hmem := by
    obtain ⟨U, hUS, hUmem⟩ := mem_sUnion.mp hmem
    refine (hS U hUS hUmem).mono ?_
    intro a ha hmemU
    exact ha (mem_sUnion.mpr ⟨U, hUS, hmemU⟩)

lemma isOpen_iff_lindelof {U : Set LindelofSpace} :
    IsOpen U ↔ (⟨none⟩ ∈ U → {a : Idx | ⟨some a⟩ ∉ U}.Countable) := Iff.rfl

lemma isOpen_singleton_some (a : Idx) : IsOpen ({⟨some a⟩} : Set LindelofSpace) := by
  intro h
  cases h

lemma isClosed_singleton_lindelof (y : LindelofSpace) : IsClosed ({y} : Set LindelofSpace) := by
  rw [← isOpen_compl_iff, isOpen_iff_lindelof]
  intro h
  rcases y with ⟨_ | a⟩
  · exact False.elim (h rfl)
  · have heq : {b : Idx | ⟨some b⟩ ∉ ({⟨some a⟩}ᶜ : Set LindelofSpace)} = {a} := by
      ext b
      simp
    rw [heq]
    exact countable_singleton a

lemma isClopen_of_mem_none {U : Set LindelofSpace} (hU : IsOpen U) (hmem : ⟨none⟩ ∈ U) :
    IsClopen U := by
  refine ⟨?_, hU⟩
  rw [← isOpen_compl_iff, isOpen_iff_lindelof]
  intro h
  exact False.elim (h hmem)

instance : T1Space LindelofSpace := ⟨isClosed_singleton_lindelof⟩

instance : CompletelyRegularSpace LindelofSpace where
  completely_regular x K hKc hxK := by
    classical
    obtain ⟨V, hVclopen, hxV, hdisj⟩ :
        ∃ V : Set LindelofSpace, IsClopen V ∧ x ∈ V ∧ Disjoint V K := by
      rcases x with ⟨_ | a⟩
      · exact ⟨Kᶜ, isClopen_of_mem_none hKc.isOpen_compl hxK, hxK, disjoint_compl_left⟩
      · exact ⟨{⟨some a⟩}, ⟨isClosed_singleton_lindelof _, isOpen_singleton_some a⟩,
          rfl, disjoint_singleton_left.mpr hxK⟩
    refine ⟨fun y ↦ if y ∈ V then (0 : unitInterval) else 1, ?_, by simp [hxV], ?_⟩
    · rw [continuous_def]
      intro s _
      by_cases h0 : (0 : unitInterval) ∈ s <;> by_cases h1 : (1 : unitInterval) ∈ s
      · have : (fun y ↦ if y ∈ V then (0 : unitInterval) else 1) ⁻¹' s = univ := by
          ext y; by_cases hy : y ∈ V <;> simp [hy, h0, h1]
        rw [this]; exact isOpen_univ
      · have : (fun y ↦ if y ∈ V then (0 : unitInterval) else 1) ⁻¹' s = V := by
          ext y; by_cases hy : y ∈ V <;> simp [hy, h0, h1]
        rw [this]; exact hVclopen.2
      · have : (fun y ↦ if y ∈ V then (0 : unitInterval) else 1) ⁻¹' s = Vᶜ := by
          ext y; by_cases hy : y ∈ V <;> simp [hy, h0, h1]
        rw [this]; exact hVclopen.1.isOpen_compl
      · have : (fun y ↦ if y ∈ V then (0 : unitInterval) else 1) ⁻¹' s = ∅ := by
          ext y; by_cases hy : y ∈ V <;> simp [hy, h0, h1]
        rw [this]; exact isOpen_empty
    · intro y hyK
      have hyV : y ∉ V := Set.disjoint_right.mp hdisj hyK
      simp [hyV]

instance : T35Space LindelofSpace := ⟨⟩

/-- Every compact subset of `LindelofSpace` is finite. -/
lemma isFinite_of_isCompact {K : Set LindelofSpace} (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  have hsub_inf : {a : Idx | ⟨some a⟩ ∈ K}.Infinite := by
    intro hfin
    apply hinf
    have hKsub : K ⊆ insert ⟨none⟩ ((fun a : Idx ↦ (⟨some a⟩ : LindelofSpace)) ''
        {a : Idx | ⟨some a⟩ ∈ K}) := by
      rintro ⟨_ | a⟩ hy
      · exact mem_insert _ _
      · exact mem_insert_of_mem _ ⟨a, hy, rfl⟩
    exact ((hfin.image _).insert _).subset hKsub
  let e := hsub_inf.natEmbedding
  let s : ℕ → Idx := fun n ↦ (e n).val
  have hs_inj : Function.Injective s := Subtype.val_injective.comp e.injective
  have hs_mem : ∀ n, (⟨some (s n)⟩ : LindelofSpace) ∈ K := fun n ↦ (e n).property
  let U : Option ℕ → Set LindelofSpace
    | none => {y | ∀ n : ℕ, y ≠ ⟨some (s n)⟩}
    | some n => {⟨some (s n)⟩}
  have hUo : ∀ i, IsOpen (U i) := by
    rintro (_ | n)
    · rw [isOpen_iff_lindelof]
      intro _
      have hsub : {a : Idx | ⟨some a⟩ ∉ U none} ⊆ range s := by
        intro a ha
        simp only [U, mem_ofPred_eq, not_forall, not_not] at ha
        obtain ⟨n, hn⟩ := ha
        exact ⟨n, (Option.some.inj (congrArg LindelofSpace.val hn)).symm⟩
      exact (countable_range s).mono hsub
    · exact isOpen_singleton_some (s n)
  have hcov : K ⊆ ⋃ i, U i := by
    intro y _
    by_cases h : ∃ n, y = ⟨some (s n)⟩
    · obtain ⟨n, rfl⟩ := h
      exact mem_iUnion.mpr ⟨some n, rfl⟩
    · push Not at h
      exact mem_iUnion.mpr ⟨none, h⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hcov
  let valOpt : Option ℕ → ℕ
    | none => 0
    | some n => n
  let N : ℕ := t.sup valOpt + 1
  have hNmem : (⟨some (s N)⟩ : LindelofSpace) ∈ K := hs_mem N
  obtain ⟨i, hit, hiN⟩ := mem_iUnion₂.mp (ht hNmem)
  rcases i with _ | n
  · exact hiN N rfl
  · have hsn : s N = s n := Option.some.inj (congrArg LindelofSpace.val hiN)
    have hEq : N = n := hs_inj hsn
    have hn_le : n ≤ t.sup valOpt := Finset.le_sup (f := valOpt) hit
    omega

/-- `LindelofSpace` is not locally compact. -/
lemma not_locallyCompactSpace : ¬ LocallyCompactSpace LindelofSpace := by
  intro hlc
  obtain ⟨K, hKcomp, hKmem⟩ := exists_compact_mem_nhds (⟨none⟩ : LindelofSpace)
  obtain ⟨U, hUK, hUo, hUmem⟩ := mem_nhds_iff.mp hKmem
  have hUfin : U.Finite := (isFinite_of_isCompact hKcomp).subset hUK
  have hcompl : {a : Idx | ⟨some a⟩ ∉ U}.Countable := hUo hUmem
  have hin : {a : Idx | ⟨some a⟩ ∈ U}.Countable := by
    have hinj : Function.Injective (fun a : Idx ↦ (⟨some a⟩ : LindelofSpace)) :=
      fun _ _ h ↦ Option.some.inj (congrArg LindelofSpace.val h)
    exact (hUfin.preimage hinj.injOn).countable
  have huniv : (univ : Set Idx).Countable := by
    have heq : (univ : Set Idx) = {a : Idx | ⟨some a⟩ ∈ U} ∪ {a : Idx | ⟨some a⟩ ∉ U} := by
      ext a; simp [em]
    rw [heq]
    exact hin.union hcompl
  exact not_countable_idx (countable_univ_iff.mp huniv)

/-- The greatest splitting topology on `C(LindelofSpace, ℝ)`. -/
abbrev tSplit : TopologicalSpace C(LindelofSpace, ℝ) :=
  sInf {t : TopologicalSpace C(LindelofSpace, ℝ) |
    ∀ (X : Type) [TopologicalSpace X] (g : X × LindelofSpace → ℝ) (hg : Continuous g),
      @Continuous X C(LindelofSpace, ℝ) _ t
        (fun x ↦ ⟨fun y ↦ g (x, y),
          hg.comp ((continuous_const : Continuous fun _ : LindelofSpace ↦ x).prodMk
            continuous_id)⟩)}

/-- The Isbell topology on `C(LindelofSpace, ℝ)`. -/
abbrev tIsbell : TopologicalSpace C(LindelofSpace, ℝ) :=
  TopologicalSpace.generateFrom
    {S : Set C(LindelofSpace, ℝ) | ∃ (H : Set (Set LindelofSpace)) (W : Set ℝ),
      (∀ U ∈ H, IsOpen U) ∧
      (∀ U ∈ H, ∀ V : Set LindelofSpace, IsOpen V → U ⊆ V → V ∈ H) ∧
      (∀ 𝒰 : Set (Set LindelofSpace), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 ∈ H →
        ∃ ℱ : Finset (Set LindelofSpace),
          (↑ℱ : Set (Set LindelofSpace)) ⊆ 𝒰 ∧ ⋃₀ (↑ℱ : Set (Set LindelofSpace)) ∈ H) ∧
      IsOpen W ∧ S = {f : C(LindelofSpace, ℝ) | {y : LindelofSpace | f y ∈ W} ∈ H}}

/-- The topology of pointwise convergence on `C(LindelofSpace, ℝ)`. -/
abbrev tPointwise : TopologicalSpace C(LindelofSpace, ℝ) :=
  TopologicalSpace.induced (fun f : C(LindelofSpace, ℝ) ↦ (f : LindelofSpace → ℝ))
    Pi.topologicalSpace

/-- `tIsbell` is finer than `ContinuousMap.compactOpen`. -/
lemma tIsbell_le_compactOpen : tIsbell ≤ ContinuousMap.compactOpen := by
  rw [ContinuousMap.compactOpen, le_generateFrom_iff_subset_isOpen]
  rintro S ⟨K, hK, W, hW, rfl⟩
  apply TopologicalSpace.isOpen_generateFrom_of_mem
  refine ⟨{U : Set LindelofSpace | IsOpen U ∧ K ⊆ U}, W,
    fun _ h ↦ h.1, fun _ h V hVo hsub ↦ ⟨hVo, h.2.trans hsub⟩, ?_, hW, ?_⟩
  · intro 𝒰 h𝒰 hcov
    obtain ⟨t, htSub, htFin, htCov⟩ := hK.elim_finite_subcover_image
      (fun U hU ↦ h𝒰 U hU) (by simpa only [sUnion_eq_biUnion] using hcov.2)
    refine ⟨htFin.toFinset, ?_, isOpen_sUnion fun U hU ↦ h𝒰 U (htSub (htFin.mem_toFinset.mp hU)),
      ?_⟩
    · intro U hU
      exact htSub (htFin.mem_toFinset.mp hU)
    · intro x hx
      obtain ⟨U, hUt, hxU⟩ := mem_iUnion₂.mp (htCov hx)
      exact mem_sUnion.mpr ⟨U, Finset.mem_coe.mpr (htFin.mem_toFinset.mpr hUt), hxU⟩
  · ext f
    simp only [mem_ofPred_eq, MapsTo]
    exact ⟨fun hf ↦ ⟨hW.preimage f.continuous, hf⟩, fun hf ↦ hf.2⟩

/-- `tIsbell` is a splitting topology, so `tSplit ≤ tIsbell`. -/
lemma tSplit_le_tIsbell : tSplit ≤ tIsbell := by
  apply sInf_le
  intro X _ g hg
  rw [tIsbell, continuous_generateFrom_iff]
  rintro S ⟨H, W, _, hHup, hHscott, hW, rfl⟩
  rw [isOpen_iff_mem_nhds]
  intro x₀ hx₀
  let U₀ : Set LindelofSpace := {y | g (x₀, y) ∈ W}
  have hU₀H : U₀ ∈ H := hx₀
  have hloc : ∀ y ∈ U₀, ∃ A : Set X, ∃ B : Set LindelofSpace,
      IsOpen A ∧ x₀ ∈ A ∧ IsOpen B ∧ y ∈ B ∧ A ×ˢ B ⊆ g ⁻¹' W := by
    intro y hy
    have hmem : g ⁻¹' W ∈ 𝓝 (x₀, y) := (hW.preimage hg).mem_nhds hy
    rw [nhds_prod_eq, Filter.mem_prod_iff] at hmem
    obtain ⟨A', hA', B', hB', hAB⟩ := hmem
    obtain ⟨A, hAA', hAo, hxA⟩ := mem_nhds_iff.mp hA'
    obtain ⟨B, hBB', hBo, hyB⟩ := mem_nhds_iff.mp hB'
    exact ⟨A, B, hAo, hxA, hBo, hyB, (prod_mono hAA' hBB').trans hAB⟩
  choose A B hAo hxA hBo hyB hAB using hloc
  let 𝒰 : Set (Set LindelofSpace) := {S' | ∃ y, ∃ hy : y ∈ U₀, S' = B y hy}
  have h𝒰o : ∀ S' ∈ 𝒰, IsOpen S' := by
    rintro S' ⟨y, hy, rfl⟩
    exact hBo y hy
  have hU₀sub : U₀ ⊆ ⋃₀ 𝒰 := fun y hy ↦ mem_sUnion.mpr ⟨B y hy, ⟨y, hy, rfl⟩, hyB y hy⟩
  have hUnionH : ⋃₀ 𝒰 ∈ H := hHup U₀ hU₀H (⋃₀ 𝒰) (isOpen_sUnion h𝒰o) hU₀sub
  obtain ⟨ℱ, hℱsub, hℱH⟩ := hHscott 𝒰 h𝒰o hUnionH
  have hpick : ∀ S' ∈ ℱ, ∃ y, ∃ hy : y ∈ U₀, S' = B y hy := fun S' hS' ↦ hℱsub hS'
  choose yF hyF hBF using hpick
  classical
  let A' : Set LindelofSpace → Set X := fun S' ↦
    if h : S' ∈ ℱ then A (yF S' h) (hyF S' h) else univ
  let A_fin : Set X := ⋂ S' ∈ ℱ, A' S'
  have hA_open : IsOpen A_fin := isOpen_biInter_finset fun S' hS' ↦ by
    simp only [A', hS', ↓reduceDIte]
    exact hAo (yF S' hS') (hyF S' hS')
  have hx₀A : x₀ ∈ A_fin := mem_iInter₂.mpr fun S' hS' ↦ by
    simp only [A', hS', ↓reduceDIte]
    exact hxA (yF S' hS') (hyF S' hS')
  refine Filter.mem_of_superset (hA_open.mem_nhds hx₀A) ?_
  intro x hx
  change {y | g (x, y) ∈ W} ∈ H
  have hopen : IsOpen {y | g (x, y) ∈ W} :=
    hW.preimage (hg.comp ((continuous_const : Continuous fun _ : LindelofSpace ↦ x).prodMk
      continuous_id))
  refine hHup (⋃₀ (↑ℱ : Set (Set LindelofSpace))) hℱH _ hopen ?_
  intro y hy
  obtain ⟨S', hS', hyS'⟩ := mem_sUnion.mp hy
  have hS'mem : S' ∈ ℱ := Finset.mem_coe.mp hS'
  have hxA' : x ∈ A (yF S' hS'mem) (hyF S' hS'mem) := by
    have := mem_iInter₂.mp hx S' hS'mem
    simpa only [A', hS'mem, ↓reduceDIte] using this
  have hyB' : y ∈ B (yF S' hS'mem) (hyF S' hS'mem) := hBF S' hS'mem ▸ hyS'
  exact hAB (yF S' hS'mem) (hyF S' hS'mem) ⟨hxA', hyB'⟩

/-- `tSplit` is itself a splitting topology. -/
lemma continuous_curry_tSplit {X : Type} [TopologicalSpace X] {g : X × LindelofSpace → ℝ}
    (hg : Continuous g) :
    @Continuous X C(LindelofSpace, ℝ) _ tSplit
      (fun x ↦ ⟨fun y ↦ g (x, y),
        hg.comp ((continuous_const : Continuous fun _ : LindelofSpace ↦ x).prodMk
          continuous_id)⟩) := by
  rw [tSplit, continuous_sInf_rng]
  intro t ht
  exact ht X g hg

/-- `ContinuousMap.compactOpen` is finer than `tPointwise`. -/
lemma compactOpen_le_tPointwise : ContinuousMap.compactOpen ≤ tPointwise := by
  rw [← continuous_iff_le_induced, continuous_pi_iff]
  intro y
  rw [continuous_def]
  intro W hW
  have heq : (fun f : C(LindelofSpace, ℝ) ↦ f y) ⁻¹' W =
      {f : C(LindelofSpace, ℝ) | MapsTo (⇑f) {y} W} := by
    ext f
    simp [MapsTo]
  rw [heq]
  exact ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hW

/-- Support of `f : C(LindelofSpace, ℝ)`: points `a : Idx` where `f (some a) ≠ f none`. -/
def supp (f : C(LindelofSpace, ℝ)) : Set Idx :=
  {a : Idx | f ⟨some a⟩ ≠ f ⟨none⟩}

/-- Every continuous real-valued function on `LindelofSpace` has countable support. -/
lemma countable_supp (f : C(LindelofSpace, ℝ)) : (supp f).Countable := by
  have hsub : supp f ⊆ ⋃ n : ℕ, {a : Idx | ⟨some a⟩ ∉
      f ⁻¹' Metric.ball (f ⟨none⟩) (1 / ((n : ℝ) + 1))} := by
    intro a ha
    have hpos : 0 < dist (f ⟨some a⟩) (f ⟨none⟩) := dist_pos.mpr ha
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
    refine mem_iUnion.mpr ⟨n, ?_⟩
    simp only [mem_ofPred_eq, mem_preimage, Metric.mem_ball, not_lt]
    exact le_of_lt hn
  refine (countable_iUnion fun n ↦ ?_).mono hsub
  have hUo : IsOpen (f ⁻¹' Metric.ball (f ⟨none⟩) (1 / ((n : ℝ) + 1))) :=
    Metric.isOpen_ball.preimage f.continuous
  exact hUo (Metric.mem_ball_self (by positivity))

/-- Evaluation on `Z_C = {f | supp f ⊆ C}` (with the pointwise subspace topology) is jointly
continuous whenever `C` is countable. -/
lemma continuous_eval_on_sub {C : Set Idx} (hC : C.Countable) :
    @Continuous ({f : C(LindelofSpace, ℝ) // supp f ⊆ C} × LindelofSpace) ℝ
      (@instTopologicalSpaceProd _ _
        (TopologicalSpace.induced Subtype.val tPointwise) inferInstance) _
      (fun p ↦ p.1.val p.2) := by
  let tSub : TopologicalSpace {f : C(LindelofSpace, ℝ) // supp f ⊆ C} :=
    TopologicalSpace.induced Subtype.val tPointwise
  have hsub_eval : ∀ z : LindelofSpace,
      @Continuous {f : C(LindelofSpace, ℝ) // supp f ⊆ C} ℝ tSub _ (fun g ↦ g.val z) := fun z ↦ by
    have h1 : @Continuous {f : C(LindelofSpace, ℝ) // supp f ⊆ C} C(LindelofSpace, ℝ)
        tSub tPointwise Subtype.val := continuous_induced_dom
    have h2 : @Continuous C(LindelofSpace, ℝ) (LindelofSpace → ℝ)
        tPointwise Pi.topologicalSpace (fun f ↦ (f : LindelofSpace → ℝ)) := continuous_induced_dom
    exact @Continuous.comp _ _ _ tSub Pi.topologicalSpace _ _ _ (continuous_apply z)
      (@Continuous.comp _ _ _ tSub tPointwise Pi.topologicalSpace _ _ h2 h1)
  rw [@continuous_iff_continuousAt _ _ (@instTopologicalSpaceProd _ _ tSub inferInstance) _]
  rintro ⟨f, y⟩
  change Tendsto (fun p : {f : C(LindelofSpace, ℝ) // supp f ⊆ C} × LindelofSpace ↦ p.1.val p.2)
    (@nhds _ (@instTopologicalSpaceProd _ _ tSub inferInstance) (f, y)) (𝓝 (f.val y))
  rw [Metric.tendsto_nhds]
  intro ε hε
  rcases y with ⟨_ | a⟩
  · let V : Set LindelofSpace := {z | ∀ a ∈ C, z ≠ ⟨some a⟩}
    have hVo : IsOpen V := by
      rw [isOpen_iff_lindelof]
      intro _
      have hsub : {a : Idx | ⟨some a⟩ ∉ V} ⊆ C := by
        intro a ha
        simp only [V, mem_ofPred_eq, not_forall, not_not] at ha
        obtain ⟨b, hbC, hba⟩ := ha
        have heq : a = b := Option.some.inj (congrArg LindelofSpace.val hba)
        exact heq ▸ hbC
      exact hC.mono hsub
    have hVmem : (⟨none⟩ : LindelofSpace) ∈ V := fun _ _ h ↦ by cases h
    let U : Set {g : C(LindelofSpace, ℝ) // supp g ⊆ C} :=
      {g | dist (g.val ⟨none⟩) (f.val ⟨none⟩) < ε}
    have hUo : @IsOpen _ tSub U :=
      (hsub_eval ⟨none⟩).isOpen_preimage _ (Metric.isOpen_ball (x := f.val ⟨none⟩) (ε := ε))
    have hUmem : f ∈ U := by
      change dist (f.val ⟨none⟩) (f.val ⟨none⟩) < ε
      simpa using hε
    rw [Filter.Eventually, @nhds_prod_eq _ _ tSub inferInstance]
    refine Filter.mem_of_superset
      (Filter.prod_mem_prod (@IsOpen.mem_nhds _ tSub f U hUo hUmem) (hVo.mem_nhds hVmem)) ?_
    rintro ⟨g, z⟩ ⟨hgU, hzV⟩
    change dist (g.val z) (f.val ⟨none⟩) < ε
    rcases z with ⟨_ | a⟩
    · exact hgU
    · have haC : a ∉ C := fun ha ↦ hzV a ha rfl
      have hga : g.val ⟨some a⟩ = g.val ⟨none⟩ := by
        by_contra hne
        exact haC (g.property hne)
      rw [hga]
      exact hgU
  · let U : Set {g : C(LindelofSpace, ℝ) // supp g ⊆ C} :=
      {g | dist (g.val ⟨some a⟩) (f.val ⟨some a⟩) < ε}
    have hUo : @IsOpen _ tSub U :=
      (hsub_eval ⟨some a⟩).isOpen_preimage _ (Metric.isOpen_ball (x := f.val ⟨some a⟩) (ε := ε))
    have hUmem : f ∈ U := by
      change dist (f.val ⟨some a⟩) (f.val ⟨some a⟩) < ε
      simpa using hε
    rw [Filter.Eventually, @nhds_prod_eq _ _ tSub inferInstance]
    refine Filter.mem_of_superset
      (Filter.prod_mem_prod (@IsOpen.mem_nhds _ tSub f U hUo hUmem)
        ((isOpen_singleton_some a).mem_nhds rfl)) ?_
    rintro ⟨g, z⟩ ⟨hgU, hz⟩
    change dist (g.val z) (f.val ⟨some a⟩) < ε
    have hzeq : z = ⟨some a⟩ := hz
    rw [hzeq]
    exact hgU

/-- For any countable `C ⊆ Idx`, the inclusion `Z_C → (C(Y, ℝ), tSplit)` is continuous. -/
lemma continuous_subtype_val_tSplit {C : Set Idx} (hC : C.Countable) :
    @Continuous {f : C(LindelofSpace, ℝ) // supp f ⊆ C} C(LindelofSpace, ℝ)
      (TopologicalSpace.induced Subtype.val tPointwise) tSplit Subtype.val := by
  have h := @continuous_curry_tSplit {f : C(LindelofSpace, ℝ) // supp f ⊆ C}
    (TopologicalSpace.induced Subtype.val tPointwise) (fun p ↦ p.1.val p.2)
    (continuous_eval_on_sub hC)
  convert h using 1

/-- Every `tSplit`-open set is `tPointwise`-open (`tPointwise ≤ tSplit`). -/
lemma tPointwise_le_tSplit : tPointwise ≤ tSplit := by
  intro O hO
  rw [@isOpen_iff_mem_nhds _ tPointwise]
  intro f₀ hf₀
  by_contra hnot
  have hpt_eval : ∀ z : LindelofSpace,
      @Continuous C(LindelofSpace, ℝ) ℝ tPointwise _ (fun f ↦ f z) := fun z ↦
    @Continuous.comp _ _ _ tPointwise Pi.topologicalSpace _ _ _ (continuous_apply z)
      (@continuous_induced_dom _ _ (fun f : C(LindelofSpace, ℝ) ↦ (f : LindelofSpace → ℝ))
        Pi.topologicalSpace)
  have hbad_exists : ∀ (S : Finset Idx) (n : ℕ), ∃ g : C(LindelofSpace, ℝ),
      g ∉ O ∧ dist (g ⟨none⟩) (f₀ ⟨none⟩) < 1 / ((n : ℝ) + 1) ∧
      ∀ a ∈ S, dist (g ⟨some a⟩) (f₀ ⟨some a⟩) < 1 / ((n : ℝ) + 1) := by
    intro S n
    by_contra hnone
    push Not at hnone
    apply hnot
    let V : Set C(LindelofSpace, ℝ) :=
      {g | dist (g ⟨none⟩) (f₀ ⟨none⟩) < 1 / ((n : ℝ) + 1)} ∩
      ⋂ a ∈ S, {g | dist (g ⟨some a⟩) (f₀ ⟨some a⟩) < 1 / ((n : ℝ) + 1)}
    have hVo : @IsOpen _ tPointwise V := by
      have h1 : @IsOpen _ tPointwise {g : C(LindelofSpace, ℝ) |
          dist (g ⟨none⟩) (f₀ ⟨none⟩) < 1 / ((n : ℝ) + 1)} :=
        @Continuous.isOpen_preimage _ _ tPointwise _ _ (hpt_eval ⟨none⟩) _
          (Metric.isOpen_ball (x := f₀ ⟨none⟩) (ε := 1 / ((n : ℝ) + 1)))
      have h2 : @IsOpen _ tPointwise (⋂ a ∈ S, {g : C(LindelofSpace, ℝ) |
          dist (g ⟨some a⟩) (f₀ ⟨some a⟩) < 1 / ((n : ℝ) + 1)}) :=
        @isOpen_biInter_finset C(LindelofSpace, ℝ) Idx tPointwise S _ fun a _ ↦
          @Continuous.isOpen_preimage _ _ tPointwise _ _ (hpt_eval ⟨some a⟩) _
            (Metric.isOpen_ball (x := f₀ ⟨some a⟩) (ε := 1 / ((n : ℝ) + 1)))
      exact @IsOpen.inter _ tPointwise _ _ h1 h2
    have hf₀V : f₀ ∈ V := by
      refine ⟨by simpa using (by positivity : (0 : ℝ) < 1 / ((n : ℝ) + 1)), ?_⟩
      refine mem_iInter₂.mpr fun a _ ↦ ?_
      simpa using (by positivity : (0 : ℝ) < 1 / ((n : ℝ) + 1))
    refine Filter.mem_of_superset (@IsOpen.mem_nhds _ tPointwise f₀ V hVo hf₀V) ?_
    intro g hgV
    by_contra hgO
    obtain ⟨a, haS, hage⟩ := hnone g hgO hgV.1
    exact not_lt_of_ge hage (mem_iInter₂.mp hgV.2 a haS)
  choose bad hbadO hbad_none hbad_some using hbad_exists
  let step : Set Idx → Set Idx := fun C ↦
    C ∪ ⋃ (S : Finset C) (n : ℕ), supp (bad (S.map ⟨Subtype.val, Subtype.val_injective⟩) n)
  let Cseq : ℕ → Set Idx := Nat.rec (supp f₀) (fun _ C ↦ step C)
  have hCcount : ∀ k, (Cseq k).Countable := by
    intro k
    induction k with
    | zero => exact countable_supp f₀
    | succ k ih =>
      have : Countable ↥(Cseq k) := ih.to_subtype
      exact ih.union (countable_iUnion fun S ↦ countable_iUnion fun n ↦ countable_supp _)
  have hCmono : Monotone Cseq := monotone_nat_of_le_succ fun k ↦ subset_union_left
  let Cω : Set Idx := ⋃ k : ℕ, Cseq k
  have hCω_count : Cω.Countable := countable_iUnion hCcount
  let tSub : TopologicalSpace {f : C(LindelofSpace, ℝ) // supp f ⊆ Cω} :=
    TopologicalSpace.induced Subtype.val tPointwise
  have hcont := continuous_subtype_val_tSplit hCω_count
  have hpre_open : @IsOpen _ tSub
      ((Subtype.val : {f : C(LindelofSpace, ℝ) // supp f ⊆ Cω} → _) ⁻¹' O) :=
    @Continuous.isOpen_preimage _ _ tSub tSplit _ hcont O hO
  let f₀sub : {f : C(LindelofSpace, ℝ) // supp f ⊆ Cω} :=
    ⟨f₀, subset_iUnion_of_subset 0 Subset.rfl⟩
  have hnhds : (Subtype.val : {f : C(LindelofSpace, ℝ) // supp f ⊆ Cω} → _) ⁻¹' O ∈
      @nhds _ tSub f₀sub := @IsOpen.mem_nhds _ tSub f₀sub _ hpre_open hf₀
  rw [@nhds_induced _ _ tPointwise Subtype.val,
      @nhds_induced _ _ Pi.topologicalSpace (fun f : C(LindelofSpace, ℝ) ↦ (f : LindelofSpace → ℝ)),
      Filter.comap_comap, Filter.mem_comap] at hnhds
  obtain ⟨W, hWnhds, hWsub⟩ := hnhds
  rw [nhds_pi, Filter.mem_pi] at hWnhds
  obtain ⟨F, hFfin, U, hU, hFU⟩ := hWnhds
  have hFball : ∀ y ∈ F, ∃ m : ℕ, Metric.ball (f₀ y) (1 / ((m : ℝ) + 1)) ⊆ U y := by
    intro y hy
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp (hU y)
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
    exact ⟨m, (Metric.ball_subset_ball (le_of_lt hm)).trans hball⟩
  choose mF hmF using hFball
  let Ffin : Finset LindelofSpace := hFfin.toFinset
  let N : ℕ := Ffin.attach.sup (fun y ↦ mF y.val (hFfin.mem_toFinset.mp y.property))
  classical
  let S : Finset Idx := Ffin.biUnion fun y ↦
    match y with
    | ⟨none⟩ => ∅
    | ⟨some a⟩ => if a ∈ Cω then {a} else ∅
  have hSsub : ∀ a ∈ S, a ∈ Cω := by
    intro a ha
    obtain ⟨y, _, hy⟩ := Finset.mem_biUnion.mp ha
    rcases y with ⟨_ | b⟩
    · simp at hy
    · by_cases hb : b ∈ Cω
      · simp only [hb, ↓reduceIte, Finset.mem_singleton] at hy
        exact hy ▸ hb
      · simp [hb] at hy
  have hSk : ∃ k : ℕ, ∀ a ∈ S, a ∈ Cseq k := by
    choose kA hkA using fun a (ha : a ∈ S) ↦ mem_iUnion.mp (hSsub a ha)
    refine ⟨S.attach.sup (fun a ↦ kA a.val a.property), fun a ha ↦ ?_⟩
    exact hCmono (Finset.le_sup (f := fun x : {x // x ∈ S} ↦ kA x.val x.property)
      (Finset.mem_attach S ⟨a, ha⟩)) (hkA a ha)
  obtain ⟨k, hk⟩ := hSk
  let Ssub : Finset ↥(Cseq k) := S.attach.map
    ⟨fun a : {x // x ∈ S} ↦ ⟨a.val, hk a.val a.property⟩,
      fun _ _ h ↦ Subtype.ext (congrArg (Subtype.val : ↥(Cseq k) → Idx) h)⟩
  have hSmap : Ssub.map ⟨Subtype.val, Subtype.val_injective⟩ = S := by
    ext a
    simp only [Ssub, Finset.mem_map, Finset.mem_attach, Function.Embedding.coeFn_mk, true_and,
      Subtype.exists]
    constructor
    · rintro ⟨c, _, ⟨b, hbS, hEq⟩, rfl⟩
      have hbc : b = c := congrArg Subtype.val hEq
      exact hbc ▸ hbS
    · intro haS
      exact ⟨a, hk a haS, ⟨a, haS, rfl⟩, rfl⟩
  let g : C(LindelofSpace, ℝ) := bad S N
  have hgsupp : supp g ⊆ Cω := by
    refine Subset.trans ?_ (subset_iUnion_of_subset (k + 1) Subset.rfl)
    refine Subset.trans ?_ subset_union_right
    refine subset_iUnion_of_subset Ssub (subset_iUnion_of_subset N ?_)
    rw [hSmap]
  have hgW : (g : LindelofSpace → ℝ) ∈ W := by
    apply hFU
    intro y hyF
    have hyFin : y ∈ Ffin := hFfin.mem_toFinset.mpr hyF
    have hmle : mF y hyF ≤ N :=
      Finset.le_sup (f := fun z : {z // z ∈ Ffin} ↦ mF z.val (hFfin.mem_toFinset.mp z.property))
        (Finset.mem_attach Ffin ⟨y, hyFin⟩)
    have hdiv : 1 / ((N : ℝ) + 1) ≤ 1 / ((mF y hyF : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hmle 1)
    apply hmF y hyF
    rw [Metric.mem_ball]
    rcases y with ⟨_ | a⟩
    · exact lt_of_lt_of_le (hbad_none S N) hdiv
    · by_cases haC : a ∈ Cω
      · have haS : a ∈ S := Finset.mem_biUnion.mpr ⟨⟨some a⟩, hyFin, by simp [haC]⟩
        exact lt_of_lt_of_le (hbad_some S N a haS) hdiv
      · have hga : g ⟨some a⟩ = g ⟨none⟩ := by
          by_contra hne; exact haC (hgsupp hne)
        have hf₀a : f₀ ⟨some a⟩ = f₀ ⟨none⟩ := by
          by_contra hne; exact haC (subset_iUnion_of_subset 0 Subset.rfl hne)
        rw [hga, hf₀a]
        exact lt_of_lt_of_le (hbad_none S N) hdiv
  exact hbadO S N (hWsub (a := ⟨g, hgsupp⟩) hgW)

/-- **TBE-OP-2722** is true: the one-point Lindelöfization of `ℕ → Bool` is Tychonoff, not locally
compact, and `ℝ`-harmonic (`compactOpen = tIsbell = tSplit`). -/
theorem proved : CpTheoryAndFunctionSpaces.TychonoffRHarmonicNotLocallyCompact := by
  refine ⟨LindelofSpace, inferInstance, inferInstance, not_locallyCompactSpace, ?_, ?_⟩
  · exact le_antisymm
      (compactOpen_le_tPointwise.trans (tPointwise_le_tSplit.trans tSplit_le_tIsbell))
      tIsbell_le_compactOpen
  · exact le_antisymm
      ((tIsbell_le_compactOpen.trans compactOpen_le_tPointwise).trans tPointwise_le_tSplit)
      tSplit_le_tIsbell

end TopologyByExample.OpenProblems.Solutions.TbeOp3505.OnePointLindelof
