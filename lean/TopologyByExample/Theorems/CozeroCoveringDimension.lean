/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.CardinalInvariantDefinitions
public import TopologyByExample.Theorems.UniversalGroupDimension
import Mathlib.Tactic.Group
import Mathlib.Tactic.Linarith

/-!
# Cozero covering dimension of normal spaces and non-abelian square embeddings

1. If the real line and the circle embed as topological subgroups of a (not necessarily abelian)
   Hausdorff topological group `G`, then `[0, 1]²` embeds as a closed subspace of `G`
   (`exists_isClosedEmbedding_square_nonabelian`).
2. Every normal space `X` of covering dimension at most `n` satisfies
   `CoveringDimLe n (StoneCech X)` (cozero covering dimension at most `n`), via finite
   shrinking, preservation of empty finite
   intersections of closed sets under `closure ∘ (stoneCechUnit '' ·)`, and finite swelling
   (`cozeroCoveringDimLe_of_normal_coveringDimLe`).
3. Consequently, no Hausdorff topological group with `CoveringDimLe 1 (StoneCech H)` contains
   topological subgroup copies of both `Multiplicative ℝ` and `Circle`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Cardinal TopologicalSpace Real
open TopologyByExample.UniversalGroupDimension

namespace TopologyByExample.CozeroCoveringDimension

/-- If the real line and the circle embed as topological subgroups of a (not necessarily abelian)
Hausdorff topological group `G`, then the square `[0, 1]²` has a closed embedding into `G`. -/
theorem exists_isClosedEmbedding_square_nonabelian {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (φ : Multiplicative ℝ →* G) (hφ : IsEmbedding φ)
    (ψ : Circle →* G) (hψ : IsEmbedding ψ) :
    ∃ f : (Fin 2 → unitInterval) → G, IsClosedEmbedding f := by
  let f : (Fin 2 → unitInterval) → G := fun x ↦
    φ (Multiplicative.ofAdd (x 0 : ℝ)) * ψ (Circle.exp (π * (x 1 : ℝ)))
  have hf : Continuous f := by
    refine (hφ.continuous.comp ?_).mul (hψ.continuous.comp ?_)
    · exact continuous_ofAdd.comp (continuous_subtypeVal.comp (continuous_apply 0))
    · exact Circle.exp.continuous.comp
        (continuous_const.mul (continuous_subtypeVal.comp (continuous_apply 1)))
  refine ⟨f, hf.isClosedEmbedding fun x y hxy ↦ ?_⟩
  have hφψ : φ ((Multiplicative.ofAdd (y 0 : ℝ))⁻¹ * Multiplicative.ofAdd (x 0 : ℝ)) =
      ψ (Circle.exp (π * (y 1 : ℝ)) * (Circle.exp (π * (x 1 : ℝ)))⁻¹) := by
    dsimp only [f] at hxy
    rw [map_mul, map_inv, map_mul, map_inv]
    calc (φ (Multiplicative.ofAdd (y 0 : ℝ)))⁻¹ * φ (Multiplicative.ofAdd (x 0 : ℝ))
        = (φ (Multiplicative.ofAdd (y 0 : ℝ)))⁻¹ *
            (φ (Multiplicative.ofAdd (x 0 : ℝ)) * ψ (Circle.exp (π * (x 1 : ℝ)))) *
            (ψ (Circle.exp (π * (x 1 : ℝ))))⁻¹ := by group
      _ = (φ (Multiplicative.ofAdd (y 0 : ℝ)))⁻¹ *
            (φ (Multiplicative.ofAdd (y 0 : ℝ)) * ψ (Circle.exp (π * (y 1 : ℝ)))) *
            (ψ (Circle.exp (π * (x 1 : ℝ))))⁻¹ := by rw [hxy]
      _ = ψ (Circle.exp (π * (y 1 : ℝ))) * (ψ (Circle.exp (π * (x 1 : ℝ))))⁻¹ := by group
  have h0 := eq_one_of_mem_range φ hφ ψ hψ.continuous ⟨_, hφψ.symm⟩
  have h0_eq : Multiplicative.ofAdd (x 0 : ℝ) = Multiplicative.ofAdd (y 0 : ℝ) :=
    (inv_mul_eq_one.1 h0).symm
  have h0' : x 0 = y 0 := Subtype.ext (Multiplicative.ofAdd.injective h0_eq)
  rw [h0, map_one, eq_comm, map_mul, map_inv, mul_inv_eq_one] at hφψ
  have h1 := Circle.exp_injOn_Icc (a := 0) (b := π) (by linarith [pi_pos])
    ⟨mul_nonneg pi_pos.le (x 1).property.1, mul_le_of_le_one_right pi_pos.le (x 1).property.2⟩
    ⟨mul_nonneg pi_pos.le (y 1).property.1, mul_le_of_le_one_right pi_pos.le (y 1).property.2⟩
    (hψ.injective hφψ.symm)
  have h1' : x 1 = y 1 := Subtype.ext (mul_left_cancel₀ pi_pos.ne' h1)
  funext i
  fin_cases i
  · exact h0'
  · exact h1'

/-! ### Finite shrinking and swelling lemmas on normal spaces -/

private theorem finite_shrinking {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {k : ℕ} (U : Fin k → Set X) (hUopen : ∀ i, IsOpen (U i)) (hUcov : ⋃ i, U i = Set.univ) :
    ∃ W : Fin k → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, closure (W i) ⊆ U i) ∧
      ⋃ i, W i = Set.univ := by
  have hstep : ∀ r ≤ k, ∃ W : Fin k → Set X,
      (∀ i, IsOpen (W i)) ∧ (⋃ i, W i = Set.univ) ∧
      (∀ i, i.val < r → closure (W i) ⊆ U i) ∧ (∀ i, r ≤ i.val → W i = U i) := by
    intro r
    induction r with
    | zero =>
      intro _
      exact ⟨U, hUopen, hUcov, fun _ h ↦ absurd h (Nat.not_lt_zero _), fun _ _ ↦ rfl⟩
    | succ r ih =>
      intro hr
      obtain ⟨W, hWopen, hWcov, hWlt, hWge⟩ := ih (Nat.le_of_succ_le hr)
      let i₀ : Fin k := ⟨r, hr⟩
      let C : Set X := (⋃ j ∈ ({i₀}ᶜ : Set (Fin k)), W j)ᶜ
      have hCcl : IsClosed C :=
        (isOpen_biUnion fun j _ ↦ hWopen j).isClosed_compl
      have hCsub : C ⊆ U i₀ := by
        intro x hx
        have hmem : x ∈ ⋃ j, W j := hWcov.symm ▸ trivial
        obtain ⟨j, hj⟩ := mem_iUnion.1 hmem
        by_cases hji : j = i₀
        · subst hji; rwa [hWge i₀ le_rfl] at hj
        · exact False.elim (hx (mem_biUnion hji hj))
      obtain ⟨V, hVopen, hCV, hVcl⟩ := normal_exists_closure_subset hCcl (hUopen i₀) hCsub
      refine ⟨Function.update W i₀ V, ?_, ?_, ?_, ?_⟩
      · intro j
        by_cases hji : j = i₀
        · subst hji; simpa using hVopen
        · simpa [Function.update, hji] using hWopen j
      · apply eq_univ_of_forall
        intro x
        by_cases hx : x ∈ ⋃ j ∈ ({i₀}ᶜ : Set (Fin k)), W j
        · obtain ⟨j, hji, hxj⟩ := mem_iUnion₂.1 hx
          refine mem_iUnion.2 ⟨j, ?_⟩
          rw [Function.update_of_ne hji]
          exact hxj
        · refine mem_iUnion.2 ⟨i₀, ?_⟩
          simpa [Function.update] using hCV hx
      · intro j hj
        by_cases hji : j = i₀
        · subst hji; simpa [Function.update] using hVcl
        · have hjlt : j.val < r := Nat.lt_of_le_of_ne (Nat.lt_succ_iff.1 hj) fun h ↦
            hji (Fin.ext h)
          simpa [Function.update, hji] using hWlt j hjlt
      · intro j hj
        have hji : j ≠ i₀ := fun h ↦ by subst h; exact Nat.not_succ_le_self r hj
        simpa [Function.update, hji] using hWge j (Nat.le_of_succ_le hj)
  obtain ⟨W, hWopen, hWcov, hWlt, _⟩ := hstep k le_rfl
  exact ⟨W, hWopen, fun i ↦ hWlt i i.isLt, hWcov⟩

private theorem finite_swelling {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {m n : ℕ} (K U : Fin m → Set X) (hKcl : ∀ j, IsClosed (K j)) (hUopen : ∀ j, IsOpen (U j))
    (hKU : ∀ j, K j ⊆ U j) (hKcov : ⋃ j, K j = Set.univ)
    (hKord : ∀ I : Finset (Fin m), n + 2 ≤ I.card → ⋂ j ∈ I, K j = ∅) :
    ∃ V : Fin m → Set X, (∀ j, IsOpen (V j)) ∧ (∀ j, V j ⊆ U j) ∧ (⋃ j, V j = Set.univ) ∧
      ∀ I : Finset (Fin m), n + 2 ≤ I.card → ⋂ j ∈ I, V j = ∅ := by
  have hstep : ∀ r ≤ m, ∃ (V L : Fin m → Set X),
      (∀ j, j.val < r → IsOpen (V j) ∧ K j ⊆ V j ∧ closure (V j) ⊆ U j ∧ L j = closure (V j)) ∧
      (∀ j, r ≤ j.val → L j = K j) ∧
      (∀ I : Finset (Fin m), n + 2 ≤ I.card → ⋂ j ∈ I, L j = ∅) := by
    intro r
    induction r with
    | zero =>
      intro _
      exact ⟨U, K, fun _ h ↦ absurd h (Nat.not_lt_zero _), fun _ _ ↦ rfl, hKord⟩
    | succ r ih =>
      intro hr
      obtain ⟨V, L, hVlt, hLge, hLord⟩ := ih (Nat.le_of_succ_le hr)
      have hLcl : ∀ j, IsClosed (L j) := fun j ↦ by
        by_cases hj : j.val < r
        · rw [(hVlt j hj).2.2.2]; exact isClosed_closure
        · rw [hLge j (Nat.le_of_not_lt hj)]; exact hKcl j
      let j₀ : Fin m := ⟨r, hr⟩
      let badIdx : Finset (Finset (Fin m)) :=
        Finset.univ.filter fun I ↦ j₀ ∉ I ∧ n + 1 ≤ I.card
      let Bad : Set X := ⋃ I ∈ badIdx, ⋂ l ∈ I, L l
      have hBadcl : IsClosed Bad :=
        (Finset.finite_toSet badIdx).isClosed_biUnion fun I _ ↦
          isClosed_biInter fun l _ ↦ hLcl l
      have hKsub : K j₀ ⊆ U j₀ \ Bad := by
        intro x hx
        refine ⟨hKU j₀ hx, fun hxBad ↦ ?_⟩
        obtain ⟨I, hIbad, hxI⟩ := mem_iUnion₂.1 hxBad
        simp only [badIdx, Finset.mem_filter, Finset.mem_univ, true_and] at hIbad
        have hcard : n + 2 ≤ (insert j₀ I).card := by
          rw [Finset.card_insert_of_notMem hIbad.1]; omega
        have hxIns : x ∈ ⋂ l ∈ insert j₀ I, L l := by
          refine mem_biInter fun l hl ↦ ?_
          rcases Finset.mem_insert.1 hl with rfl | hlI
          · rw [hLge j₀ le_rfl]; exact hx
          · exact mem_iInter₂.1 hxI l hlI
        rw [hLord (insert j₀ I) hcard] at hxIns
        exact hxIns
      obtain ⟨W, hWopen, hKW, hWcl⟩ :=
        normal_exists_closure_subset (hKcl j₀) ((hUopen j₀).sdiff hBadcl) hKsub
      refine ⟨Function.update V j₀ W, Function.update L j₀ (closure W), ?_, ?_, ?_⟩
      · intro j hj
        by_cases hjj : j = j₀
        · subst hjj
          simp only [Function.update_self]
          exact ⟨hWopen, hKW, hWcl.trans sdiff_subset, trivial⟩
        · have hjlt : j.val < r := Nat.lt_of_le_of_ne (Nat.lt_succ_iff.1 hj) fun h ↦
            hjj (Fin.ext h)
          simpa [Function.update, hjj] using hVlt j hjlt
      · intro j hj
        have hjj : j ≠ j₀ := fun h ↦ by subst h; exact Nat.not_succ_le_self r hj
        simpa [Function.update, hjj] using hLge j (Nat.le_of_succ_le hj)
      · intro I hIcard
        by_cases hj₀I : j₀ ∈ I
        · let I' := I.erase j₀
          have hI'bad : I' ∈ badIdx := by
            simp only [badIdx, Finset.mem_filter, Finset.mem_univ, true_and]
            refine ⟨Finset.notMem_erase j₀ I, ?_⟩
            have hce := Finset.card_erase_add_one hj₀I
            dsimp only [I']
            omega
          ext x
          simp only [mem_iInter, mem_empty_iff_false, iff_false]
          intro hx
          have hxW : x ∈ closure W := by
            have := hx j₀ hj₀I
            simpa [Function.update_self] using this
          have hxBad : x ∈ Bad := by
            refine mem_iUnion₂.2 ⟨I', hI'bad, mem_biInter fun l hl ↦ ?_⟩
            have hlj : l ≠ j₀ := (Finset.mem_erase.1 hl).1
            have := hx l (Finset.erase_subset j₀ I hl)
            simpa [Function.update, hlj] using this
          exact (hWcl hxW).2 hxBad
        · have hEq : (⋂ j ∈ I, Function.update L j₀ (closure W) j) = ⋂ j ∈ I, L j := by
            refine iInter₂_congr fun j hj ↦ ?_
            have hjj : j ≠ j₀ := fun h ↦ hj₀I (h ▸ hj)
            simp [Function.update, hjj]
          rw [hEq]
          exact hLord I hIcard
  obtain ⟨V, L, hVlt, _, hLord⟩ := hstep m le_rfl
  refine ⟨V, fun j ↦ (hVlt j j.isLt).1, fun j ↦ subset_closure.trans (hVlt j j.isLt).2.2.1, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hKcov.symm ▸ trivial : x ∈ ⋃ j, K j)
    exact mem_iUnion.2 ⟨j, (hVlt j j.isLt).2.1 hj⟩
  · intro I hIcard
    apply eq_empty_of_subset_empty
    rw [← hLord I hIcard]
    refine iInter₂_mono fun j _ ↦ ?_
    rw [(hVlt j j.isLt).2.2.2]
    exact subset_closure

/-! ### Stone–Čech preservation of covering dimension on normal spaces -/

private theorem disjoint_closure_stoneCechUnit_of_disjoint {X : Type*} [TopologicalSpace X]
    [NormalSpace X] {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  obtain ⟨f, hfA, hfB, hf01⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  let g : X → unitInterval := fun x ↦ ⟨f x, hf01 x⟩
  have hg : Continuous g := f.continuous.subtype_mk hf01
  let G : StoneCech X → unitInterval := stoneCechExtend hg
  have hGcont : Continuous G := continuous_stoneCechExtend hg
  have hGA : closure (stoneCechUnit '' A) ⊆ G ⁻¹' {(0 : unitInterval)} := by
    refine (isClosed_singleton.preimage hGcont).closure_subset_iff.2 ?_
    rintro _ ⟨x, hx, rfl⟩
    simp only [mem_preimage, mem_singleton_iff, G]
    have hEq : stoneCechExtend hg (stoneCechUnit x) = g x :=
      congrFun (stoneCechExtend_extends hg) x
    rw [hEq]
    exact Subtype.ext (hfA hx)
  have hGB : closure (stoneCechUnit '' B) ⊆ G ⁻¹' {(1 : unitInterval)} := by
    refine (isClosed_singleton.preimage hGcont).closure_subset_iff.2 ?_
    rintro _ ⟨x, hx, rfl⟩
    simp only [mem_preimage, mem_singleton_iff, G]
    have hEq : stoneCechExtend hg (stoneCechUnit x) = g x :=
      congrFun (stoneCechExtend_extends hg) x
    rw [hEq]
    exact Subtype.ext (hfB hx)
  refine disjoint_left.2 fun y hyA hyB ↦ ?_
  have h0 : G y = 0 := hGA hyA
  have h1 : G y = 1 := hGB hyB
  exact zero_ne_one (congrArg Subtype.val (h0.symm.trans h1))

private theorem biInter_closure_stoneCechUnit_eq_empty {X : Type*} [TopologicalSpace X]
    [NormalSpace X] {ι : Type*} (I : Finset ι) (F : ι → Set X)
    (hFcl : ∀ i ∈ I, IsClosed (F i)) (hempty : ⋂ i ∈ I, F i = ∅) :
    ⋂ i ∈ I, closure (stoneCechUnit '' F i) = ∅ := by
  classical
  induction I using Finset.induction_on generalizing F with
  | empty =>
    simp only [Finset.notMem_empty, iInter_of_empty, iInter_univ] at hempty
    have : IsEmpty X := isEmpty_iff.2 fun x ↦ by
      have : x ∈ (univ : Set X) := trivial
      rw [hempty] at this
      exact this
    ext y
    simp only [Finset.notMem_empty, iInter_of_empty, iInter_univ, mem_univ, mem_empty_iff_false,
      iff_false]
    have hcl : closure (range (stoneCechUnit : X → StoneCech X)) = ∅ := by
      rw [range_eq_empty_iff.2 ‹IsEmpty X›, closure_empty]
    rw [denseRange_stoneCechUnit.closure_eq] at hcl
    have : y ∈ (Set.univ : Set (StoneCech X)) := trivial
    rw [hcl] at this
    exact fun _ ↦ this
  | @insert a s has ih =>
    by_cases hs : s.Nonempty
    · have hdisj : Disjoint (F a) (⋂ i ∈ s, F i) := by
        refine disjoint_left.2 fun x hxa hxs ↦ ?_
        have : x ∈ ⋂ i ∈ insert a s, F i := by
          refine mem_biInter fun i hi ↦ ?_
          rcases Finset.mem_insert.1 hi with rfl | his
          · exact hxa
          · exact mem_iInter₂.1 hxs i his
        rw [hempty] at this
        exact this
      have hFa : IsClosed (F a) := hFcl a (Finset.mem_insert_self a s)
      have hFs : IsClosed (⋂ i ∈ s, F i) :=
        isClosed_biInter fun i hi ↦ hFcl i (Finset.mem_insert_of_mem hi)
      obtain ⟨V, hVopen, hFaV, hVcl⟩ :=
        normal_exists_closure_subset hFa hFs.isOpen_compl hdisj.subset_compl_right
      have hempty' : ⋂ i ∈ s, (F i ∩ closure V) = ∅ := by
        ext x
        simp only [mem_iInter, mem_inter_iff, mem_empty_iff_false, iff_false]
        intro hx
        obtain ⟨i₀, hi₀⟩ := hs
        have hxV : x ∈ closure V := (hx i₀ hi₀).2
        have hxs : x ∈ ⋂ i ∈ s, F i := mem_biInter fun i hi ↦ (hx i hi).1
        exact hVcl hxV hxs
      have hIH := ih (fun i ↦ F i ∩ closure V)
        (fun i hi ↦ (hFcl i (Finset.mem_insert_of_mem hi)).inter isClosed_closure) hempty'
      ext y
      simp only [mem_iInter, mem_empty_iff_false, iff_false]
      intro hy
      have hya : y ∈ closure (stoneCechUnit '' F a) := hy a (Finset.mem_insert_self a s)
      have hys : y ∈ ⋂ i ∈ s, closure (stoneCechUnit '' (F i ∩ closure V)) := by
        refine mem_biInter fun i hi ↦ ?_
        have hyi : y ∈ closure (stoneCechUnit '' F i) := hy i (Finset.mem_insert_of_mem hi)
        have hFi_sub : F i ⊆ (F i ∩ closure V) ∪ (F i \ V) := fun x hx ↦ by
          by_cases hxV : x ∈ V
          · exact Or.inl ⟨hx, subset_closure hxV⟩
          · exact Or.inr ⟨hx, hxV⟩
        have hcl_sub : closure (stoneCechUnit '' F i) ⊆
            closure (stoneCechUnit '' (F i ∩ closure V)) ∪
            closure (stoneCechUnit '' (F i \ V)) := by
          rw [← closure_union, ← image_union]
          exact closure_mono (image_mono hFi_sub)
        rcases hcl_sub hyi with hy1 | hy2
        · exact hy1
        · have hdisj_i : Disjoint (F a) (F i \ V) :=
            disjoint_left.2 fun x hxa hxi ↦ hxi.2 (hFaV hxa)
          have hdisj_cl := disjoint_closure_stoneCechUnit_of_disjoint hFa
            ((hFcl i (Finset.mem_insert_of_mem hi)).sdiff hVopen) hdisj_i
          exact False.elim (disjoint_left.1 hdisj_cl hya hy2)
      rw [hIH] at hys
      exact hys
    · rw [Finset.not_nonempty_iff_eq_empty] at hs
      subst hs
      simp only [Finset.mem_insert, Finset.notMem_empty, or_false,
        iInter_iInter_eq_left] at hempty ⊢
      rw [hempty, image_empty, closure_empty]

/-- Every normal space of covering dimension at most `n` has covering dimension at most `n` on its
Stone–Čech compactification (cozero covering dimension at most `n`). -/
theorem cozeroCoveringDimLe_of_normal_coveringDimLe {X : Type*} [TopologicalSpace X]
    [NormalSpace X] {n : ℕ}
    (hdim : ∀ (k : ℕ) (U : Fin k → Set X), (∀ i, IsOpen (U i)) → (⋃ i, U i = Set.univ) →
      ∃ (m : ℕ) (V : Fin m → Set X),
        (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ (⋃ j, V j = Set.univ) ∧
        ∀ x : X, {j : Fin m | x ∈ V j}.ncard ≤ n + 1) :
    ∀ (k : ℕ) (U : Fin k → Set (StoneCech X)), (∀ i, IsOpen (U i)) → (⋃ i, U i = Set.univ) →
      ∃ (m : ℕ) (V : Fin m → Set (StoneCech X)),
        (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ (⋃ j, V j = Set.univ) ∧
        ∀ x : StoneCech X, {j : Fin m | x ∈ V j}.ncard ≤ n + 1 := by
  intro k U hUopen hUcov
  obtain ⟨W, hWopen, hWcl, hWcov⟩ := finite_shrinking U hUopen hUcov
  let A : Fin k → Set X := fun i ↦ stoneCechUnit ⁻¹' W i
  have hAopen : ∀ i, IsOpen (A i) := fun i ↦ (hWopen i).preimage continuous_stoneCechUnit
  have hAcov : ⋃ i, A i = Set.univ := by
    rw [← preimage_iUnion, hWcov, preimage_univ]
  obtain ⟨m, B, hBprop, hBcov, hBord⟩ := hdim k A hAopen hAcov
  obtain ⟨B', hB'open, hB'cl, hB'cov⟩ := finite_shrinking B (fun j ↦ (hBprop j).1) hBcov
  let F : Fin m → Set X := fun j ↦ closure (B' j)
  have hFcl : ∀ j, IsClosed (F j) := fun _ ↦ isClosed_closure
  have hFsubB : ∀ j, F j ⊆ B j := hB'cl
  have hFcov : ⋃ j, F j = Set.univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hB'cov.symm ▸ trivial : x ∈ ⋃ j, B' j)
    exact mem_iUnion.2 ⟨j, subset_closure hj⟩
  choose idx hidx using fun j ↦ (hBprop j).2
  let K : Fin m → Set (StoneCech X) := fun j ↦ closure (stoneCechUnit '' F j)
  have hKcl : ∀ j, IsClosed (K j) := fun _ ↦ isClosed_closure
  have hKU : ∀ j, K j ⊆ U (idx j) := fun j ↦ by
    have hsub : stoneCechUnit '' F j ⊆ W (idx j) := by
      rintro _ ⟨x, hx, rfl⟩
      exact hidx j (hFsubB j hx)
    exact (closure_mono hsub).trans (hWcl (idx j))
  have hKcov : ⋃ j, K j = Set.univ := by
    have h1 : (⋃ j, K j) = closure (⋃ j, stoneCechUnit '' F j) :=
      (closure_iUnion_of_finite (f := fun j ↦ stoneCechUnit '' F j)).symm
    rw [h1, ← image_iUnion, hFcov, image_univ, denseRange_stoneCechUnit.closure_eq]
  have hKord : ∀ I : Finset (Fin m), n + 2 ≤ I.card → ⋂ j ∈ I, K j = ∅ := fun I hIcard ↦ by
    refine biInter_closure_stoneCechUnit_eq_empty I F (fun j _ ↦ hFcl j) ?_
    ext x
    simp only [mem_iInter, mem_empty_iff_false, iff_false]
    intro hx
    have hsub : (I : Set (Fin m)) ⊆ {j : Fin m | x ∈ B j} := fun j hj ↦ hFsubB j (hx j hj)
    have hcard : I.card ≤ {j : Fin m | x ∈ B j}.ncard := by
      have h1 := Set.ncard_le_ncard hsub (Set.toFinite _)
      simpa [Set.ncard_coe_finset] using h1
    have hle := hBord x
    omega
  obtain ⟨V, hVopen, hVU, hVcov, hVord⟩ :=
    finite_swelling K (fun j ↦ U (idx j)) hKcl (fun j ↦ hUopen (idx j)) hKU hKcov hKord
  refine ⟨m, V, fun j ↦ ⟨hVopen j, idx j, hVU j⟩, hVcov, fun y ↦ ?_⟩
  classical
  by_contra hgt
  push Not at hgt
  let I : Finset (Fin m) := Finset.univ.filter fun j ↦ y ∈ V j
  have hIcard : n + 2 ≤ I.card := by
    have hEq : (I : Set (Fin m)) = {j : Fin m | y ∈ V j} := by
      ext j; simp [I]
    have : I.card = {j : Fin m | y ∈ V j}.ncard := by
      rw [← hEq, Set.ncard_coe_finset]
    omega
  have hyI : y ∈ ⋂ j ∈ I, V j :=
    mem_biInter fun j hj ↦ (Finset.mem_filter.1 hj).2
  rw [hVord I hIcard] at hyI
  exact hyI

/-- A second-countable space has topological weight at most `ℵ₀`. -/
theorem topWeight_le_aleph0_of_secondCountable (X : Type) [TopologicalSpace X]
    [SecondCountableTopology X] : TopologyByExample.OpenProblems.topWeight X ≤ ℵ₀ := by
  obtain ⟨B, hBcnt, _, hBbas⟩ := TopologicalSpace.exists_countable_basis X
  have hle : TopologyByExample.OpenProblems.topWeight X ≤ #B :=
    csInf_le (OrderBot.bddBelow _) ⟨B, hBbas, rfl⟩
  exact hle.trans (Cardinal.mk_le_aleph0_iff.2 hBcnt.to_subtype)

/-- For a Hausdorff topological group `H`, `stoneCechUnit : H → StoneCech H` is injective. -/
theorem stoneCechUnit_injective_of_t2_topGroup {H : Type*} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [T2Space H] :
    Function.Injective (stoneCechUnit : H → StoneCech H) := by
  let _ : UniformSpace H := IsTopologicalGroup.rightUniformSpace H
  have _ : CompletelyRegularSpace H := inferInstance
  intro x y hxy
  by_contra hne
  obtain ⟨f, hfc, hfx, hfy⟩ :=
    CompletelyRegularSpace.completely_regular (K := {y}) (x := x) isClosed_singleton hne
  have h0 : stoneCechExtend hfc (stoneCechUnit x) = 0 :=
    (congrFun (stoneCechExtend_extends hfc) x).trans hfx
  have h1 : stoneCechExtend hfc (stoneCechUnit y) = 1 :=
    (congrFun (stoneCechExtend_extends hfc) y).trans (hfy rfl)
  rw [hxy] at h0
  exact zero_ne_one (congrArg Subtype.val (h0.symm.trans h1))

end TopologyByExample.CozeroCoveringDimension
