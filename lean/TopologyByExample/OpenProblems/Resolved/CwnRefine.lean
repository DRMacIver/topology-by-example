/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions

/-!
# Point-finite covers of closed subsets of collectionwise normal spaces

Let `A` be a closed subset of a collectionwise normal space `X`, and let a family of open subsets
of `X` cover `A` so that each point of `A` lies in finitely many members. Then there is an open
refinement that covers `A` and is locally finite in `X`. For `A = X` this is a theorem of
E. Michael (1955). The proof treats the points of `A` that lie in at most `n` members one `n`
after the other.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CwnRefine

variable {X : Type} [TopologicalSpace X]

/-- Collectionwise normal spaces are normal. -/
public theorem normalSpace (h : IsCollectionwiseNormal X) : NormalSpace X := by
  refine ⟨fun s t hs ht hd ↦ ?_⟩
  obtain ⟨U, hU, hUd⟩ := h Bool (fun b ↦ if b then s else t)
    (by rintro (_ | _); exacts [ht, hs]) fun x ↦ by
      by_cases hx : x ∈ s
      · refine ⟨tᶜ, ht.isOpen_compl, disjoint_left.mp hd hx, ?_⟩
        rintro (_ | _) (_ | _) ⟨y, hy, hy'⟩ ⟨z, hz, hz'⟩
        exacts [rfl, absurd hy' hy, absurd hz' hz, rfl]
      · refine ⟨sᶜ, hs.isOpen_compl, hx, ?_⟩
        rintro (_ | _) (_ | _) ⟨y, hy, hy'⟩ ⟨z, hz, hz'⟩
        exacts [rfl, absurd hz' hz, absurd hy' hy, rfl]
  exact ⟨U true, U false, (hU true).1, (hU false).1, (hU true).2, (hU false).2,
    hUd (by simp)⟩

/-- A discrete family of closed sets has a locally finite open expansion. -/
private theorem exists_expansion (h : IsCollectionwiseNormal X) {J : Type} {D : J → Set X}
    (hD : ∀ j, IsClosed (D j)) (hd : IsDiscreteFamily D) :
    ∃ V : J → Set X, (∀ j, IsOpen (V j)) ∧ (∀ j, D j ⊆ V j) ∧ LocallyFinite V := by
  have := normalSpace h
  obtain ⟨U, hU, hUd⟩ := h J D hD hd
  have hlf : LocallyFinite D := fun x ↦ by
    obtain ⟨O, hO, hx, hu⟩ := hd x
    refine ⟨O, hO.mem_nhds hx, Set.Subsingleton.finite fun i hi j hj ↦ hu i j ?_ ?_⟩
    · rwa [inter_comm]
    · rwa [inter_comm]
  have hUo : IsOpen (⋃ j, U j) := isOpen_iUnion fun j ↦ (hU j).1
  obtain ⟨N, hN, hDN, hNU⟩ := normal_exists_closure_subset (hlf.isClosed_iUnion hD) hUo
    (iUnion_mono fun j ↦ (hU j).2)
  refine ⟨fun j ↦ U j ∩ N, fun j ↦ (hU j).1.inter hN,
    fun j ↦ subset_inter (hU j).2 ((subset_iUnion D j).trans hDN), fun x ↦ ?_⟩
  by_cases hx : x ∈ closure N
  · obtain ⟨j, hj⟩ := mem_iUnion.mp (hNU hx)
    refine ⟨U j, (hU j).1.mem_nhds hj, (finite_singleton j).subset ?_⟩
    rintro i ⟨y, ⟨hy, -⟩, hy'⟩
    by_contra hij
    exact disjoint_left.mp (hUd hij) hy hy'
  · refine ⟨(closure N)ᶜ, isClosed_closure.isOpen_compl.mem_nhds hx, finite_empty.subset ?_⟩
    rintro i ⟨y, ⟨-, hy⟩, hy'⟩
    exact absurd (subset_closure hy) hy'

section

variable {ι : Type} {A : Set X} {O : ι → Set X}

/-- The points of `A` that lie in at most `n` members of the family. -/
private def level (A : Set X) (O : ι → Set X) (n : ℕ) : Set X :=
  {x | x ∈ A ∧ ∀ F : Finset ι, (∀ i ∈ F, x ∈ O i) → F.card ≤ n}

private theorem isOpen_meet (hO : ∀ i, IsOpen (O i)) (F : Finset ι) :
    IsOpen {x | ∀ i ∈ F, x ∈ O i} := by
  have : {x | ∀ i ∈ F, x ∈ O i} = ⋂ i ∈ F, O i := by ext; simp
  rw [this]
  exact isOpen_biInter_finset fun i _ ↦ hO i

private theorem isClosed_level (hA : IsClosed A) (hO : ∀ i, IsOpen (O i)) (n : ℕ) :
    IsClosed (level A O n) := by
  have : level A O n = A ∩ ⋂ F : Finset ι, {x | (∀ i ∈ F, x ∈ O i) → F.card ≤ n} := by
    ext; simp [level]
  rw [this]
  refine hA.inter (isClosed_iInter fun F ↦ ?_)
  by_cases hF : F.card ≤ n
  · simp [hF]
  · have h2 : {x | (∀ i ∈ F, x ∈ O i) → F.card ≤ n} = {x | ∀ i ∈ F, x ∈ O i}ᶜ := by
      ext; simp only [hF, imp_false, mem_compl_iff, mem_ofPred_eq]
    rw [h2]
    exact (isOpen_meet hO F).isClosed_compl

/-- One step: treat the points that lie in exactly `n + 1` members. -/
private theorem exists_step (h : IsCollectionwiseNormal X) (hA : IsClosed A)
    (hO : ∀ i, IsOpen (O i)) (n : ℕ) {K : Set X} (hK : IsOpen K) (hAK : level A O n ⊆ K) :
    ∃ V : {F : Finset ι // F.card = n + 1} → Set X, (∀ F, IsOpen (V F)) ∧ LocallyFinite V ∧
      (∀ F, ∀ i ∈ F.val, V F ⊆ O i) ∧ level A O (n + 1) ⊆ K ∪ ⋃ F, V F := by
  classical
  let C := level A O (n + 1) \ K
  have hC : IsClosed C := (isClosed_level hA hO _).sdiff hK
  let D (F : {F : Finset ι // F.card = n + 1}) : Set X := C ∩ {x | ∀ i ∈ F.val, x ∈ O i}
  have hex (x) (hx : x ∈ C) : ∃ F : {F : Finset ι // F.card = n + 1}, ∀ i ∈ F.val, x ∈ O i := by
    have h1 : x ∉ level A O n := fun h1 ↦ hx.2 (hAK h1)
    have h2 : ∃ F : Finset ι, (∀ i ∈ F, x ∈ O i) ∧ n < F.card := by
      by_contra! h2
      exact h1 ⟨hx.1.1, h2⟩
    obtain ⟨F, hF, hn⟩ := h2
    obtain ⟨F', hF', hc⟩ := Finset.exists_subset_card_eq (Nat.succ_le_of_lt hn)
    exact ⟨⟨F', hc⟩, fun i hi ↦ hF i (hF' hi)⟩
  have huniq (x) (hx : x ∈ C) (F G : {F : Finset ι // F.card = n + 1})
      (hF : ∀ i ∈ F.val, x ∈ O i) (hG : ∀ i ∈ G.val, x ∈ O i) : F = G := by
    have h1 := hx.1.2 (F.val ∪ G.val) fun i hi ↦ (Finset.mem_union.mp hi).elim (hF i) (hG i)
    have h2 := Finset.eq_of_subset_of_card_le (Finset.subset_union_left (s₁ := F.val) (s₂ := G.val))
      (h1.trans F.property.ge)
    have h3 := Finset.eq_of_subset_of_card_le
      (Finset.subset_union_right (s₁ := F.val) (s₂ := G.val)) (h1.trans G.property.ge)
    exact Subtype.ext (h2.trans h3.symm)
  have hnear (x : X) : ∃ W, IsOpen W ∧ x ∈ W ∧ ∀ F, (W ∩ D F).Nonempty → x ∈ D F := by
    by_cases hx : x ∈ C
    · obtain ⟨F, hF⟩ := hex x hx
      refine ⟨_, isOpen_meet hO F.val, hF, ?_⟩
      rintro G ⟨y, hy, hyC, hyG⟩
      rw [← huniq y hyC F G hy hyG]
      exact ⟨hx, hF⟩
    · refine ⟨Cᶜ, hC.isOpen_compl, hx, ?_⟩
      rintro G ⟨y, hy, hyC, -⟩
      exact absurd hyC hy
  have hD (F) : IsClosed (D F) := by
    refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_)
    obtain ⟨W, hW, hxW, hWD⟩ := hnear x
    exact ⟨W, fun y hy hyD ↦ hx (hWD F ⟨y, hy, hyD⟩), hW, hxW⟩
  have hdis : IsDiscreteFamily D := fun x ↦ by
    obtain ⟨W, hW, hxW, hWD⟩ := hnear x
    exact ⟨W, hW, hxW, fun F G hF hG ↦
      huniq x (hWD F hF).1 F G (hWD F hF).2 (hWD G hG).2⟩
  obtain ⟨V, hV, hDV, hVf⟩ := exists_expansion h hD hdis
  refine ⟨fun F ↦ V F ∩ {x | ∀ i ∈ F.val, x ∈ O i}, fun F ↦ (hV F).inter (isOpen_meet hO _),
    hVf.subset fun F ↦ inter_subset_left, fun F i hi x hx ↦ hx.2 i hi, fun x hx ↦ ?_⟩
  by_cases hxK : x ∈ K
  · exact .inl hxK
  · obtain ⟨F, hF⟩ := hex x ⟨hx, hxK⟩
    exact .inr (mem_iUnion.mpr ⟨F, hDV F ⟨⟨hx, hxK⟩, hF⟩, hF⟩)

/-- A cover of a closed subset of a collectionwise normal space by open sets that is point-finite
on the subset has a locally finite open refinement. -/
public theorem exists_refinement (h : IsCollectionwiseNormal X) (hA : IsClosed A)
    (hO : ∀ i, IsOpen (O i)) (hc : A ⊆ ⋃ i, O i) (hf : ∀ x ∈ A, {i | x ∈ O i}.Finite) :
    ∃ (J : Type) (W : J → Set X) (g : J → ι), (∀ j, IsOpen (W j)) ∧ (∀ j, W j ⊆ O (g j)) ∧
      LocallyFinite W ∧ A ⊆ ⋃ j, W j := by
  classical
  have := normalSpace h
  -- the state consists of an open set `K` and an open set `G` with `closure K ⊆ G`
  let P (n : ℕ) (p : Set X × Set X) : Prop :=
    IsOpen p.1 ∧ IsOpen p.2 ∧ closure p.1 ⊆ p.2 ∧ level A O n ⊆ p.1
  have h0 : P 0 (∅, ∅) := by
    refine ⟨isOpen_empty, isOpen_empty, by simp, fun x hx ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx.1)
    have := hx.2 {i} fun j hj ↦ (Finset.mem_singleton.mp hj) ▸ hi
    simp at this
  have hstep (n : ℕ) (p : {p // P n p}) : ∃ (V : {F : Finset ι // F.card = n + 1} → Set X)
      (q : {q // P (n + 1) q}), (∀ F, IsOpen (V F)) ∧ LocallyFinite V ∧
        (∀ F, ∀ i ∈ F.val, V F ⊆ O i) ∧ (∀ F, Disjoint (V F) p.val.1) ∧
        closure p.val.1 ⊆ q.val.1 ∧ q.val.2 = p.val.2 ∪ ⋃ F, V F := by
    obtain ⟨⟨K, G⟩, hK, hG, hKG, hl⟩ := p
    obtain ⟨V, hV, hVf, hVO, hcov⟩ := exists_step h hA hO n hK hl
    let V' := fun F ↦ V F \ closure K
    have hV' (F) : IsOpen (V' F) := (hV F).sdiff isClosed_closure
    have hG' : IsOpen (G ∪ ⋃ F, V' F) := hG.union (isOpen_iUnion hV')
    have hsub : closure K ∪ level A O (n + 1) ⊆ G ∪ ⋃ F, V' F := by
      refine union_subset (hKG.trans subset_union_left) fun x hx ↦ ?_
      by_cases hxK : x ∈ closure K
      · exact .inl (hKG hxK)
      · rcases hcov hx with h1 | h1
        · exact absurd (subset_closure h1) hxK
        · obtain ⟨F, hF⟩ := mem_iUnion.mp h1
          exact .inr (mem_iUnion.mpr ⟨F, hF, hxK⟩)
    obtain ⟨N, hN, hsN, hNG⟩ := normal_exists_closure_subset
      (isClosed_closure.union (isClosed_level hA hO (n + 1))) hG' hsub
    exact ⟨V', ⟨(N, G ∪ ⋃ F, V' F), hN, hG', hNG, subset_union_right.trans hsN⟩, hV',
      hVf.subset fun F ↦ sdiff_subset, fun F i hi ↦ sdiff_subset.trans (hVO F i hi),
      fun F ↦ disjoint_left.mpr fun x hx hxK ↦ hx.2 (subset_closure hxK),
      subset_union_left.trans hsN, rfl⟩
  choose V q hVo hVf hVO hVd hKq hqG using hstep
  let S (n : ℕ) : {p // P n p} := Nat.rec ⟨_, h0⟩ q n
  have hS (n : ℕ) : S (n + 1) = q n (S n) := rfl
  let K (n : ℕ) : Set X := (S n).val.1
  have hKo (n : ℕ) : IsOpen (K n) := (S n).property.1
  have hKm : Monotone K := monotone_nat_of_le_succ fun n ↦ subset_closure.trans (hKq n (S n))
  let W (j : Σ n : ℕ, {F : Finset ι // F.card = n + 1}) : Set X := V j.1 (S j.1) j.2
  have hG (n : ℕ) : (S n).val.2 ⊆ ⋃ j, W j := by
    induction n with
    | zero => exact empty_subset _
    | succ n ih =>
      rw [hS, hqG]
      exact union_subset ih (iUnion_subset fun F ↦ subset_iUnion W ⟨n, F⟩)
  have hAK : A ⊆ ⋃ n, K n := fun x hx ↦ mem_iUnion.mpr
    ⟨(hf x hx).toFinset.card, (S _).property.2.2.2 ⟨hx, fun F hF ↦
      Finset.card_le_card fun i hi ↦ (hf x hx).mem_toFinset.mpr (hF i hi)⟩⟩
  obtain ⟨N, hN, hAN, hNK⟩ := normal_exists_closure_subset hA (isOpen_iUnion hKo) hAK
  have hne (j : Σ n : ℕ, {F : Finset ι // F.card = n + 1}) : j.2.val.Nonempty :=
    Finset.card_pos.mp (by rw [j.2.property]; exact Nat.succ_pos _)
  refine ⟨_, fun j ↦ W j ∩ N, fun j ↦ (hne j).choose, fun j ↦ (hVo _ _ _).inter hN,
    fun j ↦ inter_subset_left.trans (hVO _ _ _ _ (hne j).choose_spec), fun x ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases hx : x ∈ closure N
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (hNK hx)
      choose T hT hTf using fun m : ℕ ↦ hVf m (S m) x
      refine ⟨K n ∩ ⋂ m ∈ Finset.range n, T m, inter_mem ((hKo n).mem_nhds hn)
        ((Finset.iInter_mem_sets _).mpr fun m _ ↦ hT m), ?_⟩
      refine ((Finset.range n).finite_toSet.biUnion fun m _ ↦ (hTf m).image (Sigma.mk m)).subset ?_
      rintro ⟨m, F⟩ ⟨y, ⟨hy, -⟩, hyK, hyT⟩
      have hm : m < n := by
        by_contra hm
        exact disjoint_left.mp (hVd m (S m) F) hy (hKm (not_lt.mp hm) hyK)
      have hm' := Finset.mem_range.mpr hm
      exact mem_iUnion₂.mpr ⟨m, hm', F, ⟨y, hy, mem_iInter₂.mp hyT m hm'⟩, rfl⟩
    · refine ⟨(closure N)ᶜ, isClosed_closure.isOpen_compl.mem_nhds hx, finite_empty.subset ?_⟩
      rintro i ⟨y, ⟨-, hy⟩, hy'⟩
      exact absurd (subset_closure hy) hy'
  · obtain ⟨n, hn⟩ := mem_iUnion.mp (hAK hx)
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hG n ((S n).property.2.2.1 (subset_closure hn)))
    exact mem_iUnion.mpr ⟨j, hj, hAN hx⟩

end

end TopologyByExample.OpenProblems.Resolved.CwnRefine
