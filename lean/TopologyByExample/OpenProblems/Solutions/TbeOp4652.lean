/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# TBE-OP-4652: Open-closed finite-to-one preimages preserve uniform bases at non-isolated points

We prove `QagtPartQ1.LinLinOpenClosedFiniteToOneInverseUniformBase`
(F. Lin & S. Lin, QAGT 28(2), Question 3.5, p. 8): if `f : X → Y` is an open, closed,
finite-to-one continuous surjection between regular `T₁` spaces and `Y` has a uniform base at
non-isolated points, then `X` also has a uniform base at non-isolated points.

## Proof overview

1. **Non-isolated preservation:** Because `f` is continuous with finite fibers and `X` is `T₁`,
   `f(x)` is non-isolated in `Y` whenever `x` is non-isolated in `X`.
2. **Nested development at non-isolated points:** Iteratively peeling `⊆`-maximal elements from
   the uniform base `ℬ_Y` yields open covers `𝒜_n` of `Y` that are point-finite and star-shrinking
   at every non-isolated point `y ∈ Y'`. Passing to finite intersections produces a nested
   refinement sequence `{𝒢_n}` with the same properties.
3. **Fiber-size stratification:** For each `k ≥ 1`, let `Y_{≥ k} = {y | k ≤ |f⁻¹(y)|}` (open in
   `Y` since `X` is `T₂` and `f` is open) and `Y_k = {y | |f⁻¹(y)| = k}`. Using that `f` is both
   open and closed, every `y ∈ Y_k` has an open neighborhood `O` whose preimage splits into `k`
   pairwise disjoint open sheets each mapping onto `O`.
4. **Point-finite-at-`Y'` sheeted covers `𝒲_k`:** Selecting from each `𝒢_n` those `k`-sheeted
   sets meeting `Y_k` that are not contained in any earlier-stage member yields a family `𝒲_k`
   covering `Y_k ∩ Y'` and point-finite at every `y ∈ Y'` (bounded via `k > k₀`, `k < k₀` using
   openness of `Y_{≥ k+1}`, and `k = k₀` using the first `G* ∈ 𝒲_{k₀}` containing `y`).
5. **Lifted basis `ℬ_X`:** Taking isolated singletons together with `W_i(G) ∩ f⁻¹(H)` for
   `G ∈ 𝒲_k`, `H ∈ 𝒢_m`, `H ⊆ G`, and `H ∩ Y_k ≠ ∅` yields a uniform base at non-isolated points
   of `X`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4652

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1

/-- Step 1: Under a continuous finite-to-one map from a `T₁` space, non-isolated points map to
non-isolated points. -/
lemma not_isOpen_singleton_apply {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space X] {f : X → Y} (hf : Continuous f) (hfin : ∀ y : Y, (f ⁻¹' {y}).Finite)
    {x : X} (hx : ¬ IsOpen ({x} : Set X)) : ¬ IsOpen ({f x} : Set Y) := by
  intro hfy
  have hpreOpen : IsOpen (f ⁻¹' {f x}) := hfy.preimage hf
  have hdiffClosed : IsClosed (f ⁻¹' {f x} \ {x}) := ((hfin (f x)).sdiff).isClosed
  have hsing : ({x} : Set X) = f ⁻¹' {f x} \ (f ⁻¹' {f x} \ {x}) := by
    ext z
    simp only [mem_singleton_iff, Set.mem_sdiff, mem_preimage, not_and, not_not]
    constructor
    · rintro rfl
      exact ⟨rfl, fun _ ↦ rfl⟩
    · rintro ⟨hz, h⟩
      exact h hz
  rw [hsing] at hx
  exact hx (hpreOpen.sdiff hdiffClosed)

/-- Every nonempty finite family of sets has a `⊆`-maximal member. -/
lemma exists_maximal_of_finite {Y : Type} {S : Set (Set Y)} (hS : S.Finite) (hne : S.Nonempty) :
    ∃ M ∈ S, ∀ W ∈ S, M ⊆ W → W = M := by
  classical
  have haux : ∀ F : Finset (Set Y), F.Nonempty → ∃ M ∈ F, ∀ W ∈ F, M ⊆ W → W = M := by
    intro F
    induction F using Finset.induction with
    | empty => intro h; exact False.elim (Finset.not_nonempty_empty h)
    | @insert a t hat ih =>
      intro _
      by_cases ht : t.Nonempty
      · obtain ⟨M, hMt, hMmax⟩ := ih ht
        by_cases hMa : M ⊆ a
        · refine ⟨a, Finset.mem_insert_self a t, fun W hW haW ↦ ?_⟩
          rcases Finset.mem_insert.mp hW with rfl | hWt
          · rfl
          · have hWM := hMmax W hWt (hMa.trans haW)
            exact Subset.antisymm (hWM ▸ hMa) haW
        · refine ⟨M, Finset.mem_insert_of_mem hMt, fun W hW hMW ↦ ?_⟩
          rcases Finset.mem_insert.mp hW with rfl | hWt
          · exact absurd hMW hMa
          · exact hMmax W hWt hMW
      · rw [Finset.not_nonempty_iff_eq_empty] at ht
        subst ht
        exact ⟨a, Finset.mem_singleton_self a, fun W hW _ ↦ Finset.mem_singleton.mp hW⟩
  obtain ⟨M, hM, hmax⟩ := haux hS.toFinset (hS.toFinset_nonempty.mpr hne)
  exact ⟨M, hS.mem_toFinset.mp hM, fun W hW ↦ hmax W (hS.mem_toFinset.mpr hW)⟩

/-- Peeling `⊆`-maximal elements from a family of sets. -/
def maxSets {Y : Type} (𝒮 : Set (Set Y)) : Set (Set Y) :=
  {V ∈ 𝒮 | ∀ W ∈ 𝒮, V ⊆ W → W = V}

/-- Iteratively peel `⊆`-maximal elements from `ℬ₀`. -/
def peelRec {Y : Type} (ℬ₀ : Set (Set Y)) : ℕ → Set (Set Y)
  | 0 => ℬ₀
  | n + 1 => peelRec ℬ₀ n \ maxSets (peelRec ℬ₀ n)

lemma peelRec_antitone {Y : Type} (ℬ₀ : Set (Set Y)) : Antitone (peelRec ℬ₀) :=
  antitone_nat_of_succ_le fun _ ↦ sdiff_subset

/-- In a `T₁` space, a non-isolated point belongs to infinitely many members of any basis. -/
lemma infinite_basis_mem_of_not_isOpen {Y : Type} [TopologicalSpace Y] [T1Space Y]
    {B : Set (Set Y)} (hB : TopologicalSpace.IsTopologicalBasis B)
    {y : Y} (hy : ¬ IsOpen ({y} : Set Y)) : {V ∈ B | y ∈ V}.Infinite := by
  intro hfin
  have hopen : IsOpen (⋂ V ∈ {V ∈ B | y ∈ V}, V) :=
    hfin.isOpen_biInter fun V hV ↦ hB.isOpen hV.1
  have heq : (⋂ V ∈ {V ∈ B | y ∈ V}, V) = {y} := by
    ext z
    simp only [mem_iInter, mem_ofPred_eq, mem_singleton_iff]
    constructor
    · intro hz
      by_contra hne
      obtain ⟨V, hVB, hyV, hVsub⟩ := hB.exists_subset_of_mem_open
        (show y ∈ ({z}ᶜ : Set Y) from Ne.symm hne) isClosed_singleton.isOpen_compl
      exact hVsub (hz V ⟨hVB, hyV⟩) rfl
    · rintro rfl V hV
      exact hV.2
  rw [heq] at hopen
  exact hy hopen

/-- Every member of `peelRec ℬ₀ n` containing a non-isolated point `y` lies inside a maximal
member of `peelRec ℬ₀ n`. -/
lemma exists_maxSets_superset {Y : Type} [TopologicalSpace Y]
    {B : Set (Set Y)} (hB : TopologicalSpace.IsTopologicalBasis B)
    (hunif : ∀ y : Y, ¬ IsOpen ({y} : Set Y) → ∀ U : Set Y, IsOpen U → y ∈ U →
      {V ∈ B | y ∈ V ∧ ¬ V ⊆ U}.Finite)
    {ℬ₀ : Set (Set Y)} (hℬ₀sub : ℬ₀ ⊆ B) (n : ℕ) {V : Set Y} (hV : V ∈ peelRec ℬ₀ n)
    {y : Y} (hy : ¬ IsOpen ({y} : Set Y)) (hyV : y ∈ V) :
    ∃ M ∈ maxSets (peelRec ℬ₀ n), V ⊆ M := by
  let S : Set (Set Y) := {W ∈ peelRec ℬ₀ n | V ⊆ W}
  have hSfin : S.Finite := by
    have hsub : S ⊆ insert V {W ∈ B | y ∈ W ∧ ¬ W ⊆ V} := by
      intro W hW
      by_cases hWV : W ⊆ V
      · exact Or.inl (Subset.antisymm hWV hW.2)
      · exact Or.inr ⟨hℬ₀sub (peelRec_antitone ℬ₀ (Nat.zero_le n) hW.1), hW.2 hyV, hWV⟩
    exact ((hunif y hy V (hB.isOpen (hℬ₀sub (peelRec_antitone ℬ₀ (Nat.zero_le n) hV))) hyV).insert
      V).subset hsub
  obtain ⟨M, hMS, hMmax⟩ := exists_maximal_of_finite hSfin ⟨V, hV, subset_rfl⟩
  refine ⟨M, ⟨hMS.1, fun W hW hMW ↦ ?_⟩, hMS.2⟩
  exact hMmax W ⟨hW, hMS.2.trans hMW⟩ hMW

/-- Induction proving that at every stage `n`, `peelRec ℬ₀ n` has infinitely many sets containing
`y` while `maxSets (peelRec ℬ₀ n)` has only finitely many sets containing `y`. -/
lemma peelRec_infinite_and_maxSets_finite {Y : Type} [TopologicalSpace Y] [T1Space Y]
    {B : Set (Set Y)} (hB : TopologicalSpace.IsTopologicalBasis B)
    (hunif : ∀ y : Y, ¬ IsOpen ({y} : Set Y) → ∀ U : Set Y, IsOpen U → y ∈ U →
      {V ∈ B | y ∈ V ∧ ¬ V ⊆ U}.Finite)
    {y : Y} (hy : ¬ IsOpen ({y} : Set Y)) :
    let ℬ₀ := {V ∈ B | ∃ z ∈ V, ¬ IsOpen ({z} : Set Y)}
    ∀ n : ℕ, {V ∈ peelRec ℬ₀ n | y ∈ V}.Infinite ∧
      {M ∈ maxSets (peelRec ℬ₀ n) | y ∈ M}.Finite := by
  intro ℬ₀ n
  have hℬ₀sub : ℬ₀ ⊆ B := fun _ h ↦ h.1
  have hstep : ∀ k : ℕ, {V ∈ peelRec ℬ₀ k | y ∈ V}.Infinite →
      {M ∈ maxSets (peelRec ℬ₀ k) | y ∈ M}.Finite := by
    intro k hinf
    obtain ⟨V₀, hV₀, hyV₀⟩ := hinf.nonempty
    have hsub : {M ∈ maxSets (peelRec ℬ₀ k) | y ∈ M} ⊆
        insert V₀ {W ∈ B | y ∈ W ∧ ¬ W ⊆ V₀} := by
      rintro M ⟨hMmax, hyM⟩
      by_cases hMV : M ⊆ V₀
      · exact Or.inl (hMmax.2 V₀ hV₀ hMV).symm
      · exact Or.inr ⟨hℬ₀sub (peelRec_antitone ℬ₀ (Nat.zero_le k) hMmax.1), hyM, hMV⟩
    exact ((hunif y hy V₀ (hB.isOpen (hℬ₀sub (peelRec_antitone ℬ₀ (Nat.zero_le k) hV₀)))
      hyV₀).insert V₀).subset hsub
  induction n with
  | zero =>
    have hinf0 : {V ∈ peelRec ℬ₀ 0 | y ∈ V}.Infinite := by
      have heq : {V ∈ peelRec ℬ₀ 0 | y ∈ V} = {V ∈ B | y ∈ V} := by
        ext V
        simp only [peelRec, ℬ₀, mem_ofPred_eq]
        exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, y, h.2, hy⟩, h.2⟩⟩
      rw [heq]
      exact infinite_basis_mem_of_not_isOpen hB hy
    exact ⟨hinf0, hstep 0 hinf0⟩
  | succ k ih =>
    have hinf : {V ∈ peelRec ℬ₀ (k + 1) | y ∈ V}.Infinite := by
      have heq : {V ∈ peelRec ℬ₀ (k + 1) | y ∈ V} =
          {V ∈ peelRec ℬ₀ k | y ∈ V} \ {M ∈ maxSets (peelRec ℬ₀ k) | y ∈ M} := by
        ext V
        simp only [peelRec, mem_ofPred_eq, Set.mem_sdiff]
        tauto
      rw [heq]
      exact ih.1.sdiff ih.2
    exact ⟨hinf, hstep (k + 1) hinf⟩

/-- After `|F|` peels, no member of the finite bad set `F = {V ∈ ℬ₀ | y ∈ V ∧ ¬ V ⊆ U}` remains
in `peelRec ℬ₀ n`. -/
lemma badSet_disjoint_peelRec {Y : Type}
    {ℬ₀ : Set (Set Y)} {y : Y} {U : Set Y}
    (hFfin : {V ∈ ℬ₀ | y ∈ V ∧ ¬ V ⊆ U}.Finite) :
    ∃ N : ℕ, ∀ V ∈ peelRec ℬ₀ N, y ∈ V → V ⊆ U := by
  let F : Set (Set Y) := {V ∈ ℬ₀ | y ∈ V ∧ ¬ V ⊆ U}
  have hdec : ∀ m : ℕ, ∀ k : ℕ, (F ∩ peelRec ℬ₀ k).ncard ≤ m →
      (F ∩ peelRec ℬ₀ (k + m)) = ∅ := by
    intro m
    induction m with
    | zero =>
      intro k hle
      have hfin : (F ∩ peelRec ℬ₀ k).Finite := hFfin.inter_of_left _
      exact (Set.ncard_eq_zero hfin).mp (Nat.eq_zero_of_le_zero hle)
    | succ r ih =>
      intro k hle
      have hfin : (F ∩ peelRec ℬ₀ k).Finite := hFfin.inter_of_left _
      by_cases hempty : F ∩ peelRec ℬ₀ k = ∅
      · refine Set.eq_empty_of_subset ?_ hempty
        exact inter_subset_inter_right F (peelRec_antitone ℬ₀ (Nat.le_add_right k (r + 1)))
      · have hne : (F ∩ peelRec ℬ₀ k).Nonempty := Set.ne_empty_iff_nonempty.mp hempty
        obtain ⟨V₀, hV₀mem, hV₀max⟩ := exists_maximal_of_finite hfin hne
        have hV₀isMax : V₀ ∈ maxSets (peelRec ℬ₀ k) := by
          refine ⟨hV₀mem.2, fun W hW hVW ↦ ?_⟩
          have hWinF : W ∈ F := ⟨peelRec_antitone ℬ₀ (Nat.zero_le k) hW, hVW hV₀mem.1.2.1,
            fun hWU ↦ hV₀mem.1.2.2 (hVW.trans hWU)⟩
          exact hV₀max W ⟨hWinF, hW⟩ hVW
        have hssub : F ∩ peelRec ℬ₀ (k + 1) ⊂ F ∩ peelRec ℬ₀ k := by
          refine ⟨fun W hW ↦ ⟨hW.1, hW.2.1⟩, fun hsub ↦ ?_⟩
          exact (hsub hV₀mem).2.2 hV₀isMax
        have hlt : (F ∩ peelRec ℬ₀ (k + 1)).ncard < (F ∩ peelRec ℬ₀ k).ncard :=
          Set.ncard_lt_ncard hssub hfin
        have hle' : (F ∩ peelRec ℬ₀ (k + 1)).ncard ≤ r :=
          Nat.le_of_lt_succ (lt_of_lt_of_le hlt hle)
        have hres := ih (k + 1) hle'
        simpa [Nat.add_assoc, Nat.add_comm 1 r] using hres
  refine ⟨F.ncard, fun V hV hyV ↦ ?_⟩
  by_contra hnotSub
  have hmem : V ∈ F ∩ peelRec ℬ₀ (0 + F.ncard) := by
    rw [Nat.zero_add]
    exact ⟨⟨peelRec_antitone ℬ₀ (Nat.zero_le _) hV, hyV, hnotSub⟩, hV⟩
  have h0 : (F ∩ peelRec ℬ₀ 0).ncard ≤ F.ncard :=
    Set.ncard_le_ncard inter_subset_left hFfin
  rw [hdec F.ncard 0 h0] at hmem
  exact hmem

/-- Iterated pairwise intersections turning a cover sequence `A` into a nested sequence. -/
def nestedCover {Y : Type} (A : ℕ → Set (Set Y)) : ℕ → Set (Set Y)
  | 0 => A 0
  | n + 1 => Set.image2 (· ∩ ·) (nestedCover A n) (A (n + 1))

/-- Step 2: From `HasUniformBaseAtNonIsolated Y` (`T1Space Y`), build a nested sequence of open
covers `G : ℕ → Set (Set Y)` that are point-finite and star-shrinking at non-isolated points. -/
lemma exists_nested_dev_at_nonIsolated {Y : Type} [TopologicalSpace Y] [T1Space Y]
    (hY : HasUniformBaseAtNonIsolated Y) :
    ∃ G : ℕ → Set (Set Y),
      (∀ n, ∀ U ∈ G n, IsOpen U) ∧
      (∀ n, ⋃₀ G n = univ) ∧
      (∀ n, ∀ V ∈ G (n + 1), ∃ U ∈ G n, V ⊆ U) ∧
      (∀ n y, ¬ IsOpen ({y} : Set Y) → {U ∈ G n | y ∈ U}.Finite) ∧
      (∀ y, ¬ IsOpen ({y} : Set Y) → ∀ U, IsOpen U → y ∈ U →
        ∃ N, ∀ n ≥ N, ∀ V ∈ G n, y ∈ V → V ⊆ U) := by
  obtain ⟨B, hB, hunif⟩ := hY
  let ℬ₀ : Set (Set Y) := {V ∈ B | ∃ z ∈ V, ¬ IsOpen ({z} : Set Y)}
  have hℬ₀sub : ℬ₀ ⊆ B := fun _ h ↦ h.1
  let A : ℕ → Set (Set Y) := fun n ↦
    maxSets (peelRec ℬ₀ n) ∪ {V | ∃ z : Y, IsOpen ({z} : Set Y) ∧ V = {z}}
  have hAopen : ∀ n, ∀ U ∈ A n, IsOpen U := by
    rintro n U (hM | ⟨z, hzo, rfl⟩)
    · exact hB.isOpen (hℬ₀sub (peelRec_antitone ℬ₀ (Nat.zero_le n) hM.1))
    · exact hzo
  have hAcov : ∀ n, ⋃₀ A n = univ := by
    intro n
    ext y
    simp only [mem_sUnion, mem_univ, iff_true]
    by_cases hy : IsOpen ({y} : Set Y)
    · exact ⟨{y}, Or.inr ⟨y, hy, rfl⟩, rfl⟩
    · obtain ⟨V, hV, hyV⟩ := (peelRec_infinite_and_maxSets_finite hB hunif hy n).1.nonempty
      obtain ⟨M, hM, hVM⟩ := exists_maxSets_superset hB hunif hℬ₀sub n hV hy hyV
      exact ⟨M, Or.inl hM, hVM hyV⟩
  have hApf : ∀ n y, ¬ IsOpen ({y} : Set Y) → {U ∈ A n | y ∈ U}.Finite := by
    intro n y hy
    have heq : {U ∈ A n | y ∈ U} = {M ∈ maxSets (peelRec ℬ₀ n) | y ∈ M} := by
      ext U
      simp only [A, mem_ofPred_eq, mem_union]
      constructor
      · rintro ⟨hM | ⟨z, hzo, rfl⟩, hyU⟩
        · exact ⟨hM, hyU⟩
        · exact absurd (hyU ▸ hzo) hy
      · rintro ⟨hM, hyM⟩
        exact ⟨Or.inl hM, hyM⟩
    rw [heq]
    exact (peelRec_infinite_and_maxSets_finite hB hunif hy n).2
  have hAdev : ∀ y, ¬ IsOpen ({y} : Set Y) → ∀ U, IsOpen U → y ∈ U →
      ∃ N, ∀ V ∈ A N, y ∈ V → V ⊆ U := by
    intro y hy U hUo hyU
    have hFfin : {V ∈ ℬ₀ | y ∈ V ∧ ¬ V ⊆ U}.Finite :=
      (hunif y hy U hUo hyU).subset fun V hV ↦ ⟨hV.1.1, hV.2⟩
    obtain ⟨N, hN⟩ := badSet_disjoint_peelRec hFfin
    refine ⟨N, fun V hV hyV ↦ ?_⟩
    rcases hV with hM | ⟨z, hzo, rfl⟩
    · exact hN V hM.1 hyV
    · exact absurd (hyV ▸ hzo) hy
  let G : ℕ → Set (Set Y) := nestedCover A
  have hGopen : ∀ n, ∀ U ∈ G n, IsOpen U := by
    intro n
    induction n with
    | zero => exact hAopen 0
    | succ k ih =>
      rintro _ ⟨U, hU, V, hV, rfl⟩
      exact (ih U hU).inter (hAopen (k + 1) V hV)
  have hGcov : ∀ n, ⋃₀ G n = univ := by
    intro n
    induction n with
    | zero => exact hAcov 0
    | succ k ih =>
      ext y
      simp only [mem_sUnion, mem_univ, iff_true]
      have hy₁ : y ∈ ⋃₀ G k := by rw [ih]; trivial
      have hy₂ : y ∈ ⋃₀ A (k + 1) := by rw [hAcov (k + 1)]; trivial
      obtain ⟨U, hU, hyU⟩ := mem_sUnion.mp hy₁
      obtain ⟨V, hV, hyV⟩ := mem_sUnion.mp hy₂
      exact ⟨U ∩ V, ⟨U, hU, V, hV, rfl⟩, hyU, hyV⟩
  have hGref : ∀ n, ∀ V ∈ G (n + 1), ∃ U ∈ G n, V ⊆ U := by
    rintro n _ ⟨U, hU, _, _, rfl⟩
    exact ⟨U, hU, inter_subset_left⟩
  have hGpf : ∀ n y, ¬ IsOpen ({y} : Set Y) → {U ∈ G n | y ∈ U}.Finite := by
    intro n y hy
    induction n with
    | zero => exact hApf 0 y hy
    | succ k ih =>
      have hsub : {W ∈ G (k + 1) | y ∈ W} ⊆
          Set.image2 (· ∩ ·) {U ∈ G k | y ∈ U} {V ∈ A (k + 1) | y ∈ V} := by
        rintro _ ⟨⟨U, hU, V, hV, rfl⟩, hyU, hyV⟩
        exact ⟨U, ⟨hU, hyU⟩, V, ⟨hV, hyV⟩, rfl⟩
      exact (ih.image2 (· ∩ ·) (hApf (k + 1) y hy)).subset hsub
  have hGdev : ∀ y, ¬ IsOpen ({y} : Set Y) → ∀ U, IsOpen U → y ∈ U →
      ∃ N, ∀ n ≥ N, ∀ V ∈ G n, y ∈ V → V ⊆ U := by
    intro y hy U hUo hyU
    obtain ⟨N, hN⟩ := hAdev y hy U hUo hyU
    refine ⟨N, fun n hn ↦ ?_⟩
    induction n, hn using Nat.le_induction with
    | base =>
      cases N with
      | zero => exact hN
      | succ k =>
        rintro _ ⟨_, _, V, hV, rfl⟩ ⟨_, hyV⟩
        exact inter_subset_right.trans (hN V hV hyV)
    | succ k _ ih =>
      rintro _ ⟨W, hW, _, _, rfl⟩ ⟨hyW, _⟩
      exact inter_subset_left.trans (ih W hW hyW)
  exact ⟨G, hGopen, hGcov, hGref, hGpf, hGdev⟩

/-- `Y_{≥ k}`: points of `Y` whose fiber has cardinality at least `k`. -/
def Yge {X Y : Type} (f : X → Y) (k : ℕ) : Set Y :=
  {y : Y | k ≤ (f ⁻¹' {y}).ncard}

/-- `Y_k`: points of `Y` whose fiber has cardinality exactly `k`. -/
def Yeq {X Y : Type} (f : X → Y) (k : ℕ) : Set Y :=
  {y : Y | (f ⁻¹' {y}).ncard = k}

/-- In a Hausdorff space, any `k` distinct points admit pairwise disjoint open neighborhoods. -/
lemma exists_pairwiseDisjoint_open_nhds {X : Type} [TopologicalSpace X] [T2Space X]
    {k : ℕ} (x : Fin k → X) (hx : Injective x) :
    ∃ A : Fin k → Set X, (∀ i, IsOpen (A i) ∧ x i ∈ A i) ∧
      Pairwise (fun i j ↦ Disjoint (A i) (A j)) := by
  have hsep : ∀ i j : Fin k, ∃ U V : Set X,
      IsOpen U ∧ IsOpen V ∧ x i ∈ U ∧ (i ≠ j → x j ∈ V ∧ Disjoint U V) := by
    intro i j
    by_cases h : i = j
    · exact ⟨univ, univ, isOpen_univ, isOpen_univ, trivial, fun hne ↦ absurd h hne⟩
    · obtain ⟨U, V, hUo, hVo, hxi, hxj, hdisj⟩ := t2_separation (hx.ne h)
      exact ⟨U, V, hUo, hVo, hxi, fun _ ↦ ⟨hxj, hdisj⟩⟩
  choose U V hUo hVo hxU hV using hsep
  let A : Fin k → Set X := fun i ↦
    (⋂ j : Fin k, U i j) ∩ ⋂ j : Fin k, if j = i then univ else V j i
  refine ⟨A, fun i ↦ ⟨?_, ?_⟩, ?_⟩
  · refine (isOpen_iInter_of_finite fun j ↦ hUo i j).inter (isOpen_iInter_of_finite fun j ↦ ?_)
    split_ifs
    · exact isOpen_univ
    · exact hVo j i
  · refine ⟨mem_iInter.mpr fun j ↦ hxU i j, mem_iInter.mpr fun j ↦ ?_⟩
    split_ifs with hji
    · trivial
    · exact (hV j i hji).1
  · intro i j hij
    rw [Set.disjoint_left]
    intro z hzi hzj
    have hzU : z ∈ U i j := mem_iInter.mp hzi.1 j
    have hzV : z ∈ V i j := by
      have hmem := mem_iInter.mp hzj.2 i
      simpa only [hij, ↓reduceIte] using hmem
    exact Set.disjoint_left.mp (hV i j hij).2 hzU hzV

/-- `Y_{≥ k}` is open in `Y` when `X` is `T₂` and `f` is open. -/
lemma isOpen_Yge {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    {f : X → Y} (hfOpen : IsOpenMap f) (hfin : ∀ y : Y, (f ⁻¹' {y}).Finite) (k : ℕ) :
    IsOpen (Yge f k) := by
  rw [isOpen_iff_forall_mem_open]
  intro y hy
  let _ : Fintype ↥(f ⁻¹' {y}) := (hfin y).fintype
  have hcardEq : Fintype.card ↥(f ⁻¹' {y}) = (f ⁻¹' {y}).ncard := by
    rw [← Nat.card_eq_fintype_card, Nat.card_coe_set_eq]
  have hkLe : k ≤ Fintype.card ↥(f ⁻¹' {y}) := by
    rw [hcardEq]
    exact hy
  let equivF := Fintype.equivFin ↥(f ⁻¹' {y})
  let x : Fin k → X := fun i ↦ (equivF.symm ⟨i.val, lt_of_lt_of_le i.isLt hkLe⟩).val
  have hxinj : Injective x := by
    intro i j hij
    have hsub : equivF.symm ⟨i.val, lt_of_lt_of_le i.isLt hkLe⟩ =
        equivF.symm ⟨j.val, lt_of_lt_of_le j.isLt hkLe⟩ := Subtype.ext hij
    have hfinEq := equivF.symm.injective hsub
    exact Fin.ext (by simpa using congrArg Fin.val hfinEq)
  have hfx : ∀ i : Fin k, f (x i) = y := fun i ↦
    (equivF.symm ⟨i.val, lt_of_lt_of_le i.isLt hkLe⟩).property
  obtain ⟨A, hA, hAdisj⟩ := exists_pairwiseDisjoint_open_nhds x hxinj
  let O : Set Y := ⋂ i : Fin k, f '' A i
  refine ⟨O, ?_, isOpen_iInter_of_finite fun i ↦ hfOpen (A i) (hA i).1,
    mem_iInter.mpr fun i ↦ ⟨x i, (hA i).2, hfx i⟩⟩
  intro y' hy'
  have hpick : ∀ i : Fin k, ∃ z ∈ A i, f z = y' := fun i ↦ mem_iInter.mp hy' i
  choose z hzA hfz using hpick
  have hzinj : Injective z := by
    intro i j hij
    by_contra hne
    exact Set.disjoint_left.mp (hAdisj hne) (hzA i) (hij ▸ hzA j)
  have hsub : range z ⊆ f ⁻¹' {y'} := by
    rintro _ ⟨i, rfl⟩
    exact hfz i
  have hnc : k = (range z).ncard := by
    rw [Set.ncard_range_of_injective hzinj, Nat.card_eq_fintype_card, Fintype.card_fin]
  rw [Yge, mem_ofPred_eq, hnc]
  exact Set.ncard_le_ncard hsub (hfin y')

/-- `O ⊆ Y` is `k`-sheeted if `f⁻¹(O)` partitions into `k` pairwise disjoint open sets each
mapping onto `O`. -/
def SplitOpen {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (k : ℕ) (O : Set Y) : Prop :=
  IsOpen O ∧ ∃ W : Fin k → Set X,
    (∀ i, IsOpen (W i)) ∧ Pairwise (fun i j ↦ Disjoint (W i) (W j)) ∧
    (⋃ i, W i = f ⁻¹' O) ∧ ∀ i, f '' W i = O

lemma SplitOpen.subset_Yge {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hfin : ∀ y : Y, (f ⁻¹' {y}).Finite) {k : ℕ} {O : Set Y}
    (hO : SplitOpen f k O) : O ⊆ Yge f k := by
  obtain ⟨_, W, _, hWdisj, _, hWsurj⟩ := hO
  intro y hyO
  have hpick : ∀ i : Fin k, ∃ z ∈ W i, f z = y := fun i ↦ by
    have : y ∈ f '' W i := by rw [hWsurj i]; exact hyO
    exact this
  choose z hzW hfz using hpick
  have hzinj : Injective z := by
    intro i j hij
    by_contra hne
    exact Set.disjoint_left.mp (hWdisj hne) (hzW i) (hij ▸ hzW j)
  have hsub : range z ⊆ f ⁻¹' {y} := by
    rintro _ ⟨i, rfl⟩
    exact hfz i
  have hnc : k = (range z).ncard := by
    rw [Set.ncard_range_of_injective hzinj, Nat.card_eq_fintype_card, Fintype.card_fin]
  rw [Yge, mem_ofPred_eq, hnc]
  exact Set.ncard_le_ncard hsub (hfin y)

lemma SplitOpen.mono {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) {k : ℕ} {O O' : Set Y}
    (hO : SplitOpen f k O) (hO'o : IsOpen O') (hsub : O' ⊆ O) : SplitOpen f k O' := by
  obtain ⟨_, W, hWo, hWdisj, hWcov, hWsurj⟩ := hO
  refine ⟨hO'o, fun i ↦ W i ∩ f ⁻¹' O', fun i ↦ (hWo i).inter (hO'o.preimage hf),
    fun i j hij ↦ (hWdisj hij).mono inter_subset_left inter_subset_left, ?_, ?_⟩
  · ext x
    simp only [mem_iUnion, mem_inter_iff, mem_preimage]
    constructor
    · rintro ⟨_, _, hx⟩; exact hx
    · intro hxO'
      have hxW : x ∈ ⋃ i, W i := by rw [hWcov]; exact hsub hxO'
      obtain ⟨i, hi⟩ := mem_iUnion.mp hxW
      exact ⟨i, hi, hxO'⟩
  · intro i
    ext y
    constructor
    · rintro ⟨x, ⟨_, hxf⟩, rfl⟩; exact hxf
    · intro hyO'
      have hyf : y ∈ f '' W i := by rw [hWsurj i]; exact hsub hyO'
      obtain ⟨x, hxW, rfl⟩ := hyf
      exact ⟨x, ⟨hxW, hyO'⟩, rfl⟩

/-- Every point `y ∈ Y_k` has a `k`-sheeted open neighborhood `O` when `f` is open and closed. -/
lemma exists_splitOpen_of_Yeq {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    {f : X → Y} (hf : Continuous f) (hfOpen : IsOpenMap f) (hfClosed : IsClosedMap f)
    (hfin : ∀ y : Y, (f ⁻¹' {y}).Finite) {k : ℕ} {y : Y} (hy : y ∈ Yeq f k) :
    ∃ O : Set Y, SplitOpen f k O ∧ y ∈ O := by
  let _ : Fintype ↥(f ⁻¹' {y}) := (hfin y).fintype
  have hcard : Fintype.card ↥(f ⁻¹' {y}) = k := by
    rw [← Nat.card_eq_fintype_card, Nat.card_coe_set_eq]
    exact hy
  let e : Fin k ≃ ↥(f ⁻¹' {y}) := (Fintype.equivFinOfCardEq hcard).symm
  let x : Fin k → X := fun i ↦ (e i).val
  have hxinj : Injective x := Subtype.val_injective.comp e.injective
  obtain ⟨A, hA, hAdisj⟩ := exists_pairwiseDisjoint_open_nhds x hxinj
  let O : Set Y := (⋂ i : Fin k, f '' A i) ∩ (f '' (⋃ i : Fin k, A i)ᶜ)ᶜ
  have hOo : IsOpen O :=
    (isOpen_iInter_of_finite fun i ↦ hfOpen (A i) (hA i).1).inter
      (hfClosed _ (isOpen_iUnion fun i ↦ (hA i).1).isClosed_compl).isOpen_compl
  have hyO : y ∈ O := by
    refine ⟨mem_iInter.mpr fun i ↦ ⟨x i, (hA i).2, (e i).property⟩, ?_⟩
    rintro ⟨z, hzNot, hfz⟩
    let i := e.symm ⟨z, hfz⟩
    have hzi : z = x i := by
      change z = (e (e.symm ⟨z, hfz⟩)).val
      simp
    exact hzNot (mem_iUnion.mpr ⟨i, hzi ▸ (hA i).2⟩)
  refine ⟨O, ⟨hOo, fun i ↦ A i ∩ f ⁻¹' O, fun i ↦ (hA i).1.inter (hOo.preimage hf),
    fun i j hij ↦ (hAdisj hij).mono inter_subset_left inter_subset_left, ?_, ?_⟩, hyO⟩
  · ext z
    simp only [mem_iUnion, mem_inter_iff, mem_preimage]
    constructor
    · rintro ⟨_, _, hz⟩; exact hz
    · intro hzO
      by_contra hnot
      push Not at hnot
      have hzNot : z ∈ (⋃ i : Fin k, A i)ᶜ := by
        intro hmem
        obtain ⟨i, hi⟩ := mem_iUnion.mp hmem
        exact hnot i hi hzO
      exact hzO.2 ⟨z, hzNot, rfl⟩
  · intro i
    ext y'
    constructor
    · rintro ⟨z, ⟨_, hzO⟩, rfl⟩; exact hzO
    · intro hy'O
      obtain ⟨z, hzA, rfl⟩ := mem_iInter.mp hy'O.1 i
      exact ⟨z, ⟨hzA, hy'O⟩, rfl⟩

/-- Recursive cover `𝒲_{k, n}` of `Y_k`-meeting `k`-sheeted sets from `G n` not contained in any
earlier stage. -/
def sheetLayer {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (G : ℕ → Set (Set Y)) (k : ℕ) : ℕ → Set (Set Y)
  | n => {U ∈ G n | (U ∩ Yeq f k).Nonempty ∧ SplitOpen f k U ∧
      ∀ (r : ℕ) (_ : r < n), ∀ U' ∈ sheetLayer f G k r, ¬ U ⊆ U'}

/-- Combined family `𝒲_k = ⋃ n, 𝒲_{k, n}`. -/
def sheetFam {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (G : ℕ → Set (Set Y)) (k : ℕ) : Set (Set Y) :=
  ⋃ n : ℕ, sheetLayer f G k n

lemma mem_sheetLayer {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} {G : ℕ → Set (Set Y)} {k n : ℕ} {U : Set Y} :
    U ∈ sheetLayer f G k n ↔
      U ∈ G n ∧ (U ∩ Yeq f k).Nonempty ∧ SplitOpen f k U ∧
      ∀ (r : ℕ) (_ : r < n), ∀ U' ∈ sheetLayer f G k r, ¬ U ⊆ U' := by
  rw [sheetLayer]
  rfl

/-- On a `k`-sheeted set `U` containing `y ∈ Y_k`, if `x ∈ W i` and `U_X ∋ x` is open, then there
is an open `O' ⊆ U` containing `y` with `W i ∩ f⁻¹(O') ⊆ U_X`. -/
lemma closed_map_sheet_shrink {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hfClosed : IsClosedMap f) (hfin : ∀ y : Y, (f ⁻¹' {y}).Finite)
    {k : ℕ} {U : Set Y} {W : Fin k → Set X}
    (hUo : IsOpen U) (hWo : ∀ j, IsOpen (W j))
    (hWdisj : Pairwise fun j₁ j₂ ↦ Disjoint (W j₁) (W j₂))
    (hWcov : ⋃ j, W j = f ⁻¹' U) (hWsurj : ∀ j, f '' W j = U)
    {x : X} (hyk : f x ∈ Yeq f k) (hyU : f x ∈ U)
    {i : Fin k} (hxi : x ∈ W i) {UX : Set X} (hUXo : IsOpen UX) (hxUX : x ∈ UX) :
    ∃ O' : Set Y, IsOpen O' ∧ f x ∈ O' ∧ O' ⊆ U ∧ W i ∩ f ⁻¹' O' ⊆ UX := by
  have huniq : ∀ z : X, f z = f x → z ∈ W i → z = x := by
    intro z hfz hzWi
    by_contra hne
    have hpick : ∀ j : Fin k, ∃ p ∈ W j, f p = f x := fun j ↦ by
      have : f x ∈ f '' W j := by rw [hWsurj j]; exact hyU
      exact this
    choose p hpW hfp using hpick
    let g : Option (Fin k) → X
      | none => z
      | some j => if j = i then x else p j
    have hginj : Injective g := by
      intro a b hab
      cases a with
      | none =>
        cases b with
        | none => rfl
        | some j =>
          dsimp only [g] at hab
          split_ifs at hab with hj
          · exact absurd hab hne
          · exact absurd (hab ▸ hpW j) (Set.disjoint_left.mp (hWdisj (Ne.symm hj)) hzWi)
      | some j₁ =>
        cases b with
        | none =>
          dsimp only [g] at hab
          split_ifs at hab with hj₁
          · exact absurd hab.symm hne
          · exact absurd (hab ▸ hzWi) (Set.disjoint_left.mp (hWdisj hj₁) (hpW j₁))
        | some j₂ =>
          dsimp only [g] at hab
          by_cases h₁ : j₁ = i <;> by_cases h₂ : j₂ = i
          · exact congrArg some (h₁.trans h₂.symm)
          · simp only [h₁, h₂, ↓reduceIte] at hab
            exact absurd (hab ▸ hpW j₂) (Set.disjoint_left.mp (hWdisj (Ne.symm h₂)) hxi)
          · simp only [h₁, h₂, ↓reduceIte] at hab
            exact absurd (hab ▸ hxi) (Set.disjoint_left.mp (hWdisj h₁) (hpW j₁))
          · simp only [h₁, h₂, ↓reduceIte] at hab
            by_contra hne'
            have hne'' : j₁ ≠ j₂ := fun h ↦ hne' (congrArg some h)
            exact Set.disjoint_left.mp (hWdisj hne'') (hpW j₁) (hab ▸ hpW j₂)
    have hgsub : range g ⊆ f ⁻¹' {f x} := by
      rintro _ ⟨a, rfl⟩
      cases a with
      | none => exact hfz
      | some j =>
        dsimp only [g]
        split_ifs
        · rfl
        · exact hfp j
    have hnc : k + 1 = (range g).ncard := by
      rw [Set.ncard_range_of_injective hginj, Nat.card_eq_fintype_card, Fintype.card_option,
        Fintype.card_fin]
    have hle := Set.ncard_le_ncard hgsub (hfin (f x))
    have heq : (f ⁻¹' {f x}).ncard = k := hyk
    omega
  let F : Set X := ((W i ∩ UX) ∪ ⋃ (j : Fin k) (_ : j ≠ i), W j)ᶜ
  have hFc : IsClosed F :=
    (((hWo i).inter hUXo).union (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hWo j)).isClosed_compl
  have hnotMem : f x ∉ f '' F := by
    rintro ⟨z, hzF, hfz⟩
    apply hzF
    have hzW : z ∈ ⋃ j : Fin k, W j := by
      rw [hWcov]
      change f z ∈ U
      rwa [hfz]
    obtain ⟨j, hzj⟩ := mem_iUnion.mp hzW
    by_cases hji : j = i
    · subst hji
      have hzx : z = x := huniq z hfz hzj
      exact Or.inl ⟨hzj, hzx ▸ hxUX⟩
    · exact Or.inr (mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨hji, hzj⟩⟩)
  let O' : Set Y := U ∩ (f '' F)ᶜ
  refine ⟨O', hUo.inter (hfClosed F hFc).isOpen_compl, ⟨hyU, hnotMem⟩, inter_subset_left, ?_⟩
  rintro z ⟨hzWi, hzO'⟩
  have hzNotF : z ∉ F := fun hzF ↦ hzO'.2 ⟨z, hzF, rfl⟩
  have hzin : z ∈ (W i ∩ UX) ∪ ⋃ (j : Fin k) (_ : j ≠ i), W j := not_not.mp hzNotF
  rcases hzin with ⟨_, hzUX⟩ | hother
  · exact hzUX
  · simp only [mem_iUnion] at hother
    obtain ⟨j, hji, hzj⟩ := hother
    exact False.elim (Set.disjoint_left.mp (hWdisj hji) hzj hzWi)

/-- `sheetFam f G k` covers `Y_k ∩ Y'`. -/
lemma sheetFam_covers {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    {f : X → Y} (hf : Continuous f) (hfOpen : IsOpenMap f) (hfClosed : IsClosedMap f)
    (hfin : ∀ y : Y, (f ⁻¹' {y}).Finite) {G : ℕ → Set (Set Y)}
    (hGopen : ∀ n, ∀ U ∈ G n, IsOpen U) (hGcov : ∀ n, ⋃₀ G n = univ)
    (hGdev : ∀ y, ¬ IsOpen ({y} : Set Y) → ∀ U, IsOpen U → y ∈ U →
      ∃ N, ∀ n ≥ N, ∀ V ∈ G n, y ∈ V → V ⊆ U)
    {k : ℕ} {y : Y} (hyk : y ∈ Yeq f k) (hy : ¬ IsOpen ({y} : Set Y)) :
    ∃ n : ℕ, ∃ U ∈ sheetLayer f G k n, y ∈ U := by
  obtain ⟨O, hOsplit, hyO⟩ := exists_splitOpen_of_Yeq hf hfOpen hfClosed hfin hyk
  obtain ⟨N, hN⟩ := hGdev y hy O hOsplit.1 hyO
  have hyG : y ∈ ⋃₀ G N := by rw [hGcov N]; trivial
  obtain ⟨U₀, hU₀G, hyU₀⟩ := mem_sUnion.mp hyG
  have hU₀split : SplitOpen f k U₀ := hOsplit.mono hf (hGopen N U₀ hU₀G) (hN N le_rfl U₀ hU₀G hyU₀)
  by_cases hmin : ∀ (r : ℕ) (_ : r < N), ∀ U' ∈ sheetLayer f G k r, ¬ U₀ ⊆ U'
  · exact ⟨N, U₀, mem_sheetLayer.mpr ⟨hU₀G, ⟨y, hyU₀, hyk⟩, hU₀split, hmin⟩, hyU₀⟩
  · push Not at hmin
    obtain ⟨r, _, U', hU'mem, hU₀sub⟩ := hmin
    exact ⟨r, U', hU'mem, hU₀sub hyU₀⟩

/-- `sheetFam f G k` is point-finite at every non-isolated point `y ∈ Y'`. -/
lemma sheetFam_pointFinite {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    {f : X → Y} (hf : Continuous f) (hfOpen : IsOpenMap f) (hfClosed : IsClosedMap f)
    (hfin : ∀ y : Y, (f ⁻¹' {y}).Finite) {G : ℕ → Set (Set Y)}
    (hGopen : ∀ n, ∀ U ∈ G n, IsOpen U) (hGcov : ∀ n, ⋃₀ G n = univ)
    (hGpf : ∀ n y, ¬ IsOpen ({y} : Set Y) → {U ∈ G n | y ∈ U}.Finite)
    (hGdev : ∀ y, ¬ IsOpen ({y} : Set Y) → ∀ U, IsOpen U → y ∈ U →
      ∃ N, ∀ n ≥ N, ∀ V ∈ G n, y ∈ V → V ⊆ U)
    (k : ℕ) {y : Y} (hy : ¬ IsOpen ({y} : Set Y)) :
    {U ∈ sheetFam f G k | y ∈ U}.Finite := by
  let k₀ : ℕ := (f ⁻¹' {y}).ncard
  rcases lt_trichotomy k k₀ with hlt | rfl | hgt
  · have hyge : y ∈ Yge f (k + 1) := Nat.succ_le_of_lt hlt
    obtain ⟨N, hN⟩ := hGdev y hy (Yge f (k + 1)) (isOpen_Yge hfOpen hfin (k + 1)) hyge
    have hsub : {U ∈ sheetFam f G k | y ∈ U} ⊆ ⋃ n : Fin N, {U ∈ G n.val | y ∈ U} := by
      rintro U ⟨hUfam, hyU⟩
      obtain ⟨n, hUn⟩ := mem_iUnion.mp hUfam
      have hUn' := mem_sheetLayer.mp hUn
      have hnlt : n < N := by
        by_contra hge
        have hUsub : U ⊆ Yge f (k + 1) := hN n (Nat.le_of_not_lt hge) U hUn'.1 hyU
        obtain ⟨z, hzU, hzk⟩ := hUn'.2.1
        have hzge : k + 1 ≤ (f ⁻¹' {z}).ncard := hUsub hzU
        have hzeq : (f ⁻¹' {z}).ncard = k := hzk
        omega
      exact mem_iUnion.mpr ⟨⟨n, hnlt⟩, hUn'.1, hyU⟩
    exact (finite_iUnion fun n : Fin N ↦ hGpf n.val y hy).subset hsub
  · obtain ⟨r₀, U₀, hU₀mem, hyU₀⟩ :=
      sheetFam_covers hf hfOpen hfClosed hfin hGopen hGcov hGdev (show y ∈ Yeq f k₀ from rfl) hy
    have hU₀mem' := mem_sheetLayer.mp hU₀mem
    obtain ⟨N, hN⟩ := hGdev y hy U₀ (hGopen r₀ U₀ hU₀mem'.1) hyU₀
    let M : ℕ := max N (r₀ + 1)
    have hsub : {U ∈ sheetFam f G k₀ | y ∈ U} ⊆ ⋃ n : Fin M, {U ∈ G n.val | y ∈ U} := by
      rintro U ⟨hUfam, hyU⟩
      obtain ⟨n, hUn⟩ := mem_iUnion.mp hUfam
      have hUn' := mem_sheetLayer.mp hUn
      have hnlt : n < M := by
        by_contra hge
        have hnM : M ≤ n := Nat.le_of_not_lt hge
        have hUsub : U ⊆ U₀ := hN n (le_trans (le_max_left N (r₀ + 1)) hnM) U hUn'.1 hyU
        have hrn : r₀ < n := Nat.lt_of_succ_le (le_trans (le_max_right N (r₀ + 1)) hnM)
        exact hUn'.2.2.2 r₀ hrn U₀ hU₀mem hUsub
      exact mem_iUnion.mpr ⟨⟨n, hnlt⟩, hUn'.1, hyU⟩
    exact (finite_iUnion fun n : Fin M ↦ hGpf n.val y hy).subset hsub
  · have hempty : {U ∈ sheetFam f G k | y ∈ U} = ∅ := by
      ext U
      simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
      intro hUfam hyU
      obtain ⟨n, hUn⟩ := mem_iUnion.mp hUfam
      have hge : k ≤ (f ⁻¹' {y}).ncard := (mem_sheetLayer.mp hUn).2.2.1.subset_Yge hfin hyU
      omega
    rw [hempty]
    exact finite_empty

/-- **TBE-OP-4652** is true: open-closed finite-to-one continuous surjections between regular `T₁`
spaces inversely preserve uniform bases at non-isolated points. -/
theorem proved : QagtPartQ1.LinLinOpenClosedFiniteToOneInverseUniformBase := by
  intro X Y _ _ f hRegX hT1X hRegY hT1Y hf hfOpen hfClosed hfSurj hfin hY
  have _ : T2Space X := inferInstance
  obtain ⟨G, hGopen, hGcov, _, hGpf, hGdev⟩ := exists_nested_dev_at_nonIsolated hY
  have hchooseSheet : ∀ (k : ℕ) (U : ↥(sheetFam f G k)), ∃ W : Fin k → Set X,
      (∀ i, IsOpen (W i)) ∧ Pairwise (fun i j ↦ Disjoint (W i) (W j)) ∧
      (⋃ i, W i = f ⁻¹' U.val) ∧ ∀ i, f '' W i = U.val := by
    intro k U
    obtain ⟨n, hUn⟩ := mem_iUnion.mp U.property
    exact (mem_sheetLayer.mp hUn).2.2.1.2
  choose sheet hSheetOpen hSheetDisj hSheetCov hSheetSurj using hchooseSheet
  let lifted : Set (Set X) :=
    {V | ∃ (k : ℕ) (U : ↥(sheetFam f G k)) (i : Fin k) (m : ℕ) (H : Set Y),
      H ∈ G m ∧ H ⊆ U.val ∧ (H ∩ Yeq f k).Nonempty ∧ V = sheet k U i ∩ f ⁻¹' H}
  let BX : Set (Set X) :=
    {V | ∃ x : X, IsOpen ({x} : Set X) ∧ V = {x}} ∪ lifted
  have hBXopen : ∀ V ∈ BX, IsOpen V := by
    rintro V (⟨x, hxo, rfl⟩ | ⟨k, U, i, m, H, hHG, _, _, rfl⟩)
    · exact hxo
    · exact (hSheetOpen k U i).inter ((hGopen m H hHG).preimage hf)
  refine ⟨BX, TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds hBXopen ?_, ?_⟩
  · intro x UX hxUX hUXo
    by_cases hxIso : IsOpen ({x} : Set X)
    · exact ⟨{x}, Or.inl ⟨x, hxIso, rfl⟩, rfl, singleton_subset_iff.mpr hxUX⟩
    · have hfy : ¬ IsOpen ({f x} : Set Y) := not_isOpen_singleton_apply hf hfin hxIso
      let k : ℕ := (f ⁻¹' {f x}).ncard
      obtain ⟨n, U, hUn, hfxU⟩ :=
        sheetFam_covers hf hfOpen hfClosed hfin hGopen hGcov hGdev (show f x ∈ Yeq f k from rfl) hfy
      let Usub : ↥(sheetFam f G k) := ⟨U, mem_iUnion.mpr ⟨n, hUn⟩⟩
      have hxW : x ∈ ⋃ i : Fin k, sheet k Usub i := by
        rw [hSheetCov k Usub]
        exact hfxU
      obtain ⟨i, hxi⟩ := mem_iUnion.mp hxW
      obtain ⟨O', hO'o, hfxO', hO'U, hWsub⟩ := closed_map_sheet_shrink hfClosed hfin
        (hGopen n U (mem_sheetLayer.mp hUn).1) (hSheetOpen k Usub) (hSheetDisj k Usub)
        (hSheetCov k Usub) (hSheetSurj k Usub) (show f x ∈ Yeq f k from rfl) hfxU hxi hUXo hxUX
      obtain ⟨m, hm⟩ := hGdev (f x) hfy O' hO'o hfxO'
      have hfxGm : f x ∈ ⋃₀ G m := by rw [hGcov m]; trivial
      obtain ⟨H, hHG, hfxH⟩ := mem_sUnion.mp hfxGm
      have hHO' : H ⊆ O' := hm m le_rfl H hHG hfxH
      refine ⟨sheet k Usub i ∩ f ⁻¹' H,
        Or.inr ⟨k, Usub, i, m, H, hHG, hHO'.trans hO'U, ⟨f x, hfxH, rfl⟩, rfl⟩,
        ⟨hxi, hfxH⟩, (inter_subset_inter_right _ (preimage_mono hHO')).trans hWsub⟩
  · intro x hxIso UX hUXo hxUX
    have hfy : ¬ IsOpen ({f x} : Set Y) := not_isOpen_singleton_apply hf hfin hxIso
    let k₀ : ℕ := (f ⁻¹' {f x}).ncard
    have hKfin : ∀ k : ℕ, k ≤ k₀ →
        ∀ U : ↥(sheetFam f G k), f x ∈ U.val → ∀ i : Fin k,
          {V : Set X | ∃ (m : ℕ) (H : Set Y), H ∈ G m ∧ H ⊆ U.val ∧ (H ∩ Yeq f k).Nonempty ∧
            V = sheet k U i ∩ f ⁻¹' H ∧ x ∈ V ∧ ¬ V ⊆ UX}.Finite := by
      intro k hk U hfxU i
      by_cases hkeq : k = k₀
      · have hyk : f x ∈ Yeq f k := hkeq.symm
        by_cases hxi : x ∈ sheet k U i
        · obtain ⟨n, hUn⟩ := mem_iUnion.mp U.property
          obtain ⟨O', hO'o, hfxO', _, hWsub⟩ := closed_map_sheet_shrink hfClosed hfin
            (hGopen n U.val (mem_sheetLayer.mp hUn).1) (hSheetOpen k U) (hSheetDisj k U)
            (hSheetCov k U) (hSheetSurj k U) hyk hfxU hxi hUXo hxUX
          obtain ⟨M, hM⟩ := hGdev (f x) hfy O' hO'o hfxO'
          have hsub : {V : Set X | ∃ (m : ℕ) (H : Set Y), H ∈ G m ∧ H ⊆ U.val ∧
              (H ∩ Yeq f k).Nonempty ∧ V = sheet k U i ∩ f ⁻¹' H ∧ x ∈ V ∧ ¬ V ⊆ UX} ⊆
              (fun H : Set Y ↦ sheet k U i ∩ f ⁻¹' H) ''
                ⋃ m : Fin M, {H ∈ G m.val | f x ∈ H} := by
            rintro V ⟨m, H, hHG, _, _, rfl, ⟨_, hfxH⟩, hnotSub⟩
            have hmlt : m < M := by
              by_contra hge
              have hHO' : H ⊆ O' := hM m (Nat.le_of_not_lt hge) H hHG hfxH
              exact hnotSub ((inter_subset_inter_right _ (preimage_mono hHO')).trans hWsub)
            exact ⟨H, mem_iUnion.mpr ⟨⟨m, hmlt⟩, hHG, hfxH⟩, rfl⟩
          exact ((finite_iUnion fun m : Fin M ↦ hGpf m.val (f x) hfy).image _).subset hsub
        · have hempty : {V : Set X | ∃ (m : ℕ) (H : Set Y), H ∈ G m ∧ H ⊆ U.val ∧
              (H ∩ Yeq f k).Nonempty ∧ V = sheet k U i ∩ f ⁻¹' H ∧ x ∈ V ∧ ¬ V ⊆ UX} = ∅ := by
            ext V
            simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false]
            rintro ⟨_, _, _, _, _, rfl, ⟨hxi', _⟩, _⟩
            exact hxi hxi'
          rw [hempty]
          exact finite_empty
      · have hklt : k < k₀ := lt_of_le_of_ne hk hkeq
        have hyge : f x ∈ Yge f (k + 1) := Nat.succ_le_of_lt hklt
        obtain ⟨M, hM⟩ := hGdev (f x) hfy (Yge f (k + 1)) (isOpen_Yge hfOpen hfin (k + 1)) hyge
        have hsub : {V : Set X | ∃ (m : ℕ) (H : Set Y), H ∈ G m ∧ H ⊆ U.val ∧
            (H ∩ Yeq f k).Nonempty ∧ V = sheet k U i ∩ f ⁻¹' H ∧ x ∈ V ∧ ¬ V ⊆ UX} ⊆
            (fun H : Set Y ↦ sheet k U i ∩ f ⁻¹' H) ''
              ⋃ m : Fin M, {H ∈ G m.val | f x ∈ H} := by
          rintro V ⟨m, H, hHG, _, ⟨z, hzH, hzk⟩, rfl, ⟨_, hfxH⟩, _⟩
          have hmlt : m < M := by
            by_contra hge
            have hHsub : H ⊆ Yge f (k + 1) := hM m (Nat.le_of_not_lt hge) H hHG hfxH
            have hzge : k + 1 ≤ (f ⁻¹' {z}).ncard := hHsub hzH
            have hzeq : (f ⁻¹' {z}).ncard = k := hzk
            omega
          exact ⟨H, mem_iUnion.mpr ⟨⟨m, hmlt⟩, hHG, hfxH⟩, rfl⟩
        exact ((finite_iUnion fun m : Fin M ↦ hGpf m.val (f x) hfy).image _).subset hsub
    have hBigFin : (⋃ k : Fin (k₀ + 1),
        ⋃ U ∈ {U : ↥(sheetFam f G k.val) | f x ∈ U.val},
          ⋃ i : Fin k.val,
            {V : Set X | ∃ (m : ℕ) (H : Set Y), H ∈ G m ∧ H ⊆ U.val ∧
              (H ∩ Yeq f k.val).Nonempty ∧ V = sheet k.val U i ∩ f ⁻¹' H ∧
              x ∈ V ∧ ¬ V ⊆ UX}).Finite := by
      refine finite_iUnion fun k ↦ ?_
      have hUfin : {U : ↥(sheetFam f G k.val) | f x ∈ U.val}.Finite := by
        have hpf := sheetFam_pointFinite hf hfOpen hfClosed hfin hGopen hGcov hGpf hGdev k.val hfy
        exact (hpf.preimage Subtype.val_injective.injOn).subset fun U hU ↦ ⟨U.property, hU⟩
      refine hUfin.biUnion fun U hfxU ↦ finite_iUnion fun i ↦ ?_
      exact hKfin k.val (Nat.le_of_lt_succ k.isLt) U hfxU i
    refine hBigFin.subset ?_
    rintro V ⟨hVBX, hxV, hnotSub⟩
    rcases hVBX with ⟨z, hzo, rfl⟩ | ⟨k, U, i, m, H, hHG, hHU, hHY, rfl⟩
    · exact absurd (hxV ▸ hzo) hxIso
    · have hfxU : f x ∈ U.val := hHU hxV.2
      obtain ⟨n, hUn⟩ := mem_iUnion.mp U.property
      have hkLe : k ≤ k₀ := (mem_sheetLayer.mp hUn).2.2.1.subset_Yge hfin hfxU
      refine mem_iUnion.mpr ⟨⟨k, Nat.lt_succ_of_le hkLe⟩,
        mem_iUnion₂.mpr ⟨U, hfxU, mem_iUnion.mpr ⟨i, m, H, hHG, hHU, hHY, rfl, hxV, hnotSub⟩⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4652
