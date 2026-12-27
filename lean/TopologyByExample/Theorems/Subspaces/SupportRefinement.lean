/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
import Mathlib.Data.Set.Finite.Powerset

/-!
# Refining subspace covers by ambient cozero sets

In a Corson compactum an open cover of a subspace can be refined by
ambient cozero sets with point-countable multiplicity on the entire
compactum. In an Eberlein compactum countably many point-finite layers
suffice. In both cases the ambient closures still refine the given cover
when traced on the subspace.

The negative tests of a basic box are those satisfied by the zero vector.
After the positive tests are fixed, only countably many boxes need be
retained. To see this, drop the positive tests and try to cover the
compactum. If a point is missed, it fails only countably many negative
tests. Group the boxes by such a test, delete the test and repeat.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Subspaces

variable {X Y Γ : Type*} [TopologicalSpace X] [CompactSpace X]

namespace SupportRefinement

private theorem negative {I : Type*} (U : I → Set X) (B : Set I)
    (ho : ∀ i, IsOpen (U i)) (hm : ∀ x, {i ∈ B | x ∉ U i}.Countable)
    (n : ℕ) (S : Set Y) (F : Y → Set I)
    (hf : ∀ y ∈ S, (F y).Finite ∧ (F y).ncard ≤ n ∧ F y ⊆ B) :
    ∃ T ⊆ S, T.Countable ∧ ∀ y ∈ S, ∀ x, (∀ i ∈ F y, x ∈ U i) →
      ∃ z ∈ T, ∀ i ∈ F z, x ∈ U i := by
  induction n using Nat.strong_induction_on generalizing S F with
  | ind n ih =>
    let V (y : S) := ⋂ i ∈ F y.val, U i
    have hv (y : S) : IsOpen (V y) :=
      (hf _ y.property).1.isOpen_biInter fun i _ ↦ ho i
    by_cases h : univ ⊆ ⋃ y : S, V y
    · obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover V hv h
      refine ⟨Subtype.val '' (t : Set S), ?_, (t.finite_toSet.image _).countable,
        fun _ _ x _ ↦ ?_⟩
      · rintro _ ⟨z, -, rfl⟩
        exact z.property
      obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp (ht (mem_univ x))
      exact ⟨z, mem_image_of_mem _ hz, mem_iInter₂.mp hx⟩
    obtain ⟨p, -, hp⟩ := not_subset.mp h
    let D := {i ∈ B | p ∉ U i}
    let A (i : I) := {y ∈ S | i ∈ F y}
    have ex (i : I) : ∃ T ⊆ A i, T.Countable ∧ ∀ y ∈ A i, ∀ x, (∀ j ∈ F y, x ∈ U j) →
        ∃ z ∈ T, ∀ j ∈ F z, x ∈ U j := by
      by_cases h : (A i).Nonempty
      · let G (y) := F y \ {i}
        have hlt (y) (hy : y ∈ A i) : (G y).ncard < n :=
          (ncard_lt_ncard (show G y ⊂ F y from ⟨sdiff_subset, fun h ↦ (h hy.2).2 rfl⟩)
            (hf _ hy.1).1).trans_le (hf _ hy.1).2.1
        obtain ⟨y, hy⟩ := h
        obtain ⟨T, ht, hc, he⟩ := ih (n - 1)
          (Nat.sub_lt (Nat.zero_lt_of_lt (hlt y hy)) Nat.one_pos) (A i) G fun z hz ↦
            ⟨(hf z hz.1).1.sdiff, Nat.le_sub_one_of_lt (hlt z hz),
              sdiff_subset.trans (hf z hz.1).2.2⟩
        refine ⟨T, ht, hc, fun z hz x hx ↦ ?_⟩
        obtain ⟨w, hw, hw'⟩ := he z hz x fun j hj ↦ hx j hj.1
        refine ⟨w, hw, fun j hj ↦ ?_⟩
        by_cases hji : j = i
        · exact hji.symm ▸ hx i hz.2
        exact hw' j ⟨hj, hji⟩
      · exact ⟨∅, empty_subset _, countable_empty, fun y hy ↦ (h ⟨y, hy⟩).elim⟩
    choose T ht hc he using ex
    refine ⟨⋃ i ∈ D, T i, iUnion₂_subset fun i _ y hy ↦ (ht i hy).1,
      (hm p).biUnion fun i _ ↦ hc i, fun y hy x hx ↦ ?_⟩
    have hmiss : ¬∀ i ∈ F y, p ∈ U i :=
      fun h ↦ hp (mem_iUnion.mpr ⟨⟨y, hy⟩, mem_iInter₂.mpr h⟩)
    push Not at hmiss
    obtain ⟨i, hi, hp'⟩ := hmiss
    obtain ⟨z, hz, hz'⟩ := he i y ⟨hy, hi⟩ x hx
    exact ⟨z, mem_iUnion₂.mpr ⟨i, ⟨(hf y hy).2.2 hi, hp'⟩, hz⟩, hz'⟩

private theorem thin {I : Type*} (U : I → Set X) (B : Set I)
    (ho : ∀ i, IsOpen (U i)) (hm : ∀ x, {i ∈ B | x ∉ U i}.Countable)
    (F : Y → Set I) (hf : ∀ y, (F y).Finite) :
    ∃ T : Set Y, (∀ P, {z ∈ T | F z \ B = P}.Countable) ∧
      ∀ y x, (∀ i ∈ F y, x ∈ U i) → ∃ z ∈ T, ∀ i ∈ F z, x ∈ U i := by
  let S (P : Set I) (n : ℕ) := {y | F y \ B = P ∧ (F y ∩ B).ncard ≤ n}
  choose V hv hc he using fun P n ↦ negative U B ho hm n (S P n) (fun y ↦ F y ∩ B)
    fun y hy ↦ ⟨(hf y).inter_of_left B, hy.2, inter_subset_right⟩
  let T := ⋃ P, ⋃ n, V P n
  refine ⟨T, fun P ↦ (countable_iUnion (hc P)).mono ?_, fun y x hx ↦ ?_⟩
  · rintro z ⟨hz, rfl⟩
    obtain ⟨Q, n, hn⟩ := mem_iUnion₂.mp hz
    rw [(hv Q n hn).1]
    exact mem_iUnion.mpr ⟨n, hn⟩
  · let P := F y \ B
    let n := (F y ∩ B).ncard
    obtain ⟨z, hz, hz'⟩ := he P n y ⟨rfl, le_rfl⟩ x fun i hi ↦ hx i hi.1
    refine ⟨z, mem_iUnion₂.mpr ⟨P, n, hz⟩, fun i hi ↦ ?_⟩
    by_cases h : i ∈ B
    · exact hz' i ⟨hi, h⟩
    exact hx i ((hv P n hz).1.subset (show i ∈ F z \ B from ⟨hi, h⟩)).1

private def levels := {V ∈ countableBasis ℝ | (0 : ℝ) ∈ V ∨ 0 ∉ closure V}

private instance : Countable levels :=
  ((countable_countableBasis ℝ).mono (show levels ⊆ _ from fun _ h ↦ h.1)).to_subtype

private theorem levels_basis : IsTopologicalBasis levels := by
  refine isTopologicalBasis_of_isOpen_of_nhds
    (fun _ h ↦ isOpen_of_mem_countableBasis h.1) fun x U hx hu ↦ ?_
  by_cases h : x = 0
  · subst x
    obtain ⟨V, hv, hxv, hs⟩ :=
      (isBasis_countableBasis ℝ).exists_subset_of_mem_open hx hu
    exact ⟨V, ⟨hv, .inl hxv⟩, hxv, hs⟩
  · obtain ⟨V, hv, hxv, hs⟩ := (isBasis_countableBasis ℝ).exists_closure_subset
      ((hu.inter isClosed_singleton.isOpen_compl).mem_nhds (show x ∈ U ∩ {0}ᶜ from ⟨hx, h⟩))
    exact ⟨V, ⟨hv, .inr fun h' ↦ (hs h').2 rfl⟩, hxv,
      subset_closure.trans (hs.trans inter_subset_left)⟩

omit [CompactSpace X] in
private theorem cozero_box {I : Type*} (U : I → Set X) (hc : ∀ i, IsCozero (U i))
    {F : Set I} (hf : F.Finite) : IsCozero (⋂ i ∈ F, U i) := by
  unfold IsCozero
  induction F, hf using Set.Finite.induction_on with
  | empty => simpa using (ZeroSets.isZeroSet_empty (X := X))
  | @insert i F _ _ ih =>
    rw [biInter_insert, compl_inter]
    exact ZeroSets.IsZeroSet.union (hc i) ih

private def positive (p : Γ → ℝ) : Set (Γ × levels) :=
  {i | (0 : ℝ) ∉ i.2.val ∧ p i.1 ∈ i.2.val}

private theorem boxes [TopologicalSpace Y] [T2Space X] {e : X → Γ → ℝ}
    (he : IsEmbedding e) (hs : ∀ x, {i | e x i ≠ 0}.Countable)
    {f : Y → X} (hf : IsEmbedding f) {A : Set (Set Y)}
    (ho : ∀ V ∈ A, IsOpen V) (hc : ⋃₀ A = univ) :
    ∃ (W : Y → Set X) (P : Y → Set (Γ × levels)) (T : Set Y),
      (∀ y, IsCozero (W y)) ∧ (∀ y, ∃ V ∈ A, f ⁻¹' closure (W y) ⊆ V) ∧
      (∀ y, ∃ z ∈ T, f y ∈ W z) ∧ (∀ y, (P y).Finite) ∧
      (∀ x y, x ∈ W y → P y ⊆ positive (e x)) ∧ (∀ p, {y ∈ T | P y = p}.Countable) := by
  let I := Γ × levels
  let U (i : I) := {x | e x i.1 ∈ i.2.val}
  let B : Set I := {i | (0 : ℝ) ∈ i.2.val}
  have hU (i : I) : IsCozero (U i) :=
    IsCozero.preimage (isZeroSet_of_closed_perfectlyNormal
      (levels_basis.isOpen i.2.property).isClosed_compl)
      ((continuous_apply i.1).comp he.continuous)
  have hm (x : X) : {i ∈ B | x ∉ U i}.Countable := by
    refine ((hs x).prod (countable_univ (α := levels))).mono ?_
    exact fun i hi ↦ ⟨fun h ↦ hi.2 (show e x i.1 ∈ i.2.val by rw [h]; exact hi.1), trivial⟩
  let basis := isTopologicalBasis_pi fun _ : Γ ↦ levels_basis
  have hex (y : Y) : ∃ F : Set I, F.Finite ∧ (∀ i ∈ F, f y ∈ U i) ∧
      ∃ V ∈ A, f ⁻¹' closure (⋂ i ∈ F, U i) ⊆ V := by
    obtain ⟨V, hv, hy⟩ := mem_sUnion.mp (hc.symm.subset (mem_univ y))
    obtain ⟨O, hO, rfl⟩ := hf.isOpen_iff.mp (ho V hv)
    obtain ⟨D, hD, hyD, hd⟩ := normal_exists_closure_subset isClosed_singleton hO
      (singleton_subset_iff.mpr hy)
    obtain ⟨G, hg, rfl⟩ := he.isOpen_iff.mp hD
    obtain ⟨_, ⟨W, s, hw, rfl⟩, hys, hsub⟩ :=
      basis.exists_subset_of_mem_open (show e (f y) ∈ G from hyD rfl) hg
    let test (i : s) : I := (i.val, ⟨W i.val, hw _ i.property⟩)
    refine ⟨range test, finite_range _, ?_, _, hv, preimage_mono ((closure_mono ?_).trans hd)⟩
    · rintro _ ⟨i, rfl⟩
      exact hys i i.property
    · exact fun x hx ↦ hsub fun i hi ↦ mem_iInter₂.mp hx (test ⟨i, hi⟩) (mem_range_self _)
  choose F hfin hmem hsub using hex
  obtain ⟨T, ht, hcov⟩ := thin U B (fun i ↦ (hU i).isOpen) hm F hfin
  refine ⟨fun y ↦ ⋂ i ∈ F y, U i, fun y ↦ F y \ B, T, fun y ↦ cozero_box U hU (hfin y),
    hsub, fun y ↦ ?_, fun y ↦ (hfin y).sdiff, fun x y h i hi ↦ ?_, ht⟩
  · obtain ⟨z, hz, hz'⟩ := hcov y (f y) (hmem y)
    exact ⟨z, hz, mem_iInter₂.mpr hz'⟩
  · exact ⟨hi.2, mem_iInter₂.mp h i hi.1⟩

private theorem active_tests {v : Γ → ℝ}
    (hv : ∀ ε : ℝ, 0 < ε → {i | ε ≤ |v i|}.Finite)
    {L : Set levels} (hl : L.Finite) : {i ∈ positive v | i.2 ∈ L}.Finite := by
  let J (a : levels) := {i : Γ | (0 : ℝ) ∉ a.val ∧ v i ∈ a.val}
  have hj (a) : (J a).Finite := by
    by_cases h : (0 : ℝ) ∈ a.val
    · exact finite_empty.subset fun i hi ↦ (hi.1 h).elim
    have h' := a.property.2.resolve_left h
    obtain ⟨ε, hε, hs⟩ := Metric.mem_nhds_iff.mp
      (isClosed_closure.isOpen_compl.mem_nhds h')
    refine (hv ε hε).subset fun i hi ↦ ?_
    change ε ≤ |v i|
    apply le_of_not_gt
    intro hlt
    exact hs (show v i ∈ Metric.ball 0 ε by simpa [Metric.mem_ball] using hlt)
      (subset_closure hi.2)
  exact ((hl.biUnion fun a _ ↦ hj a).prod hl).subset fun i hi ↦
    ⟨mem_iUnion₂.mpr ⟨i.2, hi.2, hi.1⟩, hi.2⟩

-- Fix the list of real basic sets tested positively and the number of
-- the chosen centre among those having exactly the same positive tests.
omit [TopologicalSpace X] [CompactSpace X] in
private theorem layers {e : X → Γ → ℝ}
    (he : ∀ x, ∀ ε : ℝ, 0 < ε → {i | ε ≤ |e x i|}.Finite)
    {W : Y → Set X} {P : Y → Set (Γ × levels)} {T : Set Y}
    (hp : ∀ y, (P y).Finite) (hx : ∀ x y, x ∈ W y → P y ⊆ positive (e x))
    (ht : ∀ p, {y ∈ T | P y = p}.Countable) :
    ∃ c : Y → ℕ, ∀ x n, {y ∈ T | c y = n ∧ x ∈ W y}.Finite := by
  classical
  choose k hk using fun p ↦ countable_iff_exists_injOn.mp (ht p)
  let D := {L : Set levels | L.Finite}
  have : Countable D := Set.Countable.ofPred_finite.to_subtype
  let l (y) : D := ⟨Prod.snd '' P y, (hp y).image _⟩
  let j (y) := (l y, k (P y) y)
  obtain ⟨f, hf⟩ := exists_injective_nat (D × ℕ)
  refine ⟨f ∘ j, fun x n ↦ ?_⟩
  by_cases h : n ∈ range f
  · obtain ⟨⟨L, m⟩, rfl⟩ := h
    refine Set.Finite.of_finite_image (f := P)
      ((active_tests (he x) L.property).powerset.subset (image_subset_iff.mpr ?_)) ?_
    · intro y hy i hi
      have hL : l y = L := congrArg Prod.fst (hf hy.2.1)
      refine ⟨hx x y hy.2.2 hi, ?_⟩
      rw [← hL]
      exact mem_image_of_mem _ hi
    · intro y hy z hz heq
      apply hk (P y) ⟨hy.1, rfl⟩ ⟨hz.1, heq.symm⟩
      have he : k (P y) y = k (P z) z :=
        congrArg Prod.snd (hf (hy.2.1.trans hz.2.1.symm))
      exact he.trans (congrArg (fun p ↦ k p z) heq.symm)
  · exact finite_empty.subset fun y hy ↦ (h ⟨j y, hy.2.1⟩).elim

end SupportRefinement

open SupportRefinement

variable [TopologicalSpace Y] {f : Y → X} {A : Set (Set Y)}

omit [CompactSpace X] in
/-- A subspace cover in a Corson compactum has a point-countable
refinement by ambient cozero sets, with the closure of each member
still subordinate on the subspace. -/
theorem cozero_refinement_of_corson [h : CorsonCompactSpace X] (hf : IsEmbedding f)
    (ho : ∀ V ∈ A, IsOpen V) (hc : ⋃₀ A = univ) :
    ∃ W : Set (Set X), (∀ V ∈ W, IsCozero V ∧ ∃ U ∈ A, f ⁻¹' closure V ⊆ U) ∧
      range f ⊆ ⋃₀ W ∧ ∀ x, {V ∈ W | x ∈ V}.Countable := by
  obtain ⟨_, _, Γ, e, he, hs⟩ := h.out
  obtain ⟨W, P, T, hw, hsub, hcov, hp, hx, ht⟩ := boxes he hs hf ho hc
  refine ⟨W '' T, ?_, ?_, fun x ↦ ?_⟩
  · rintro _ ⟨y, -, rfl⟩
    exact ⟨hw y, hsub y⟩
  · rintro _ ⟨y, rfl⟩
    obtain ⟨z, hz, h'⟩ := hcov y
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem W hz, h'⟩
  · have hpos : (positive (e x)).Countable := by
      refine ((hs x).prod (countable_univ (α := levels))).mono ?_
      exact fun i hi ↦ ⟨fun h ↦ hi.1 (h ▸ hi.2), trivial⟩
    refine (((countable_ofPred_finite_subset hpos).biUnion fun p _ ↦ ht p).image W).mono ?_
    rintro _ ⟨⟨y, hy, rfl⟩, h'⟩
    exact ⟨y, mem_iUnion₂.mpr ⟨P y, ⟨hp y, hx x y h'⟩, hy, rfl⟩, rfl⟩

omit [CompactSpace X] in
/-- In an Eberlein compactum the cozero refinement of a subspace cover
can be arranged in countably many point-finite layers. -/
theorem cozero_refinement_of_eberlein [h : EberleinCompactSpace X] (hf : IsEmbedding f)
    (ho : ∀ V ∈ A, IsOpen V) (hc : ⋃₀ A = univ) :
    ∃ W : ℕ → Set (Set X), (∀ n, ∀ V ∈ W n, IsCozero V ∧ ∃ U ∈ A, f ⁻¹' closure V ⊆ U) ∧
      range f ⊆ ⋃ n, ⋃₀ W n ∧ ∀ x n, {V ∈ W n | x ∈ V}.Finite := by
  obtain ⟨_, _, Γ, e, he, hv⟩ := h.out
  have hs (x) : {i | e x i ≠ 0}.Countable := by
    refine (countable_iUnion fun n : ℕ ↦
      (hv x (1 / ((n : ℝ) + 1)) (by positivity)).countable).mono fun i hi ↦ ?_
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.mpr hi)
    exact mem_iUnion.mpr ⟨n, hn.le⟩
  obtain ⟨W, P, T, hw, hsub, hcov, hp, hx, ht⟩ := boxes he hs hf ho hc
  obtain ⟨c, hc⟩ := layers hv hp hx ht
  refine ⟨fun n ↦ W '' {y ∈ T | c y = n}, ?_, ?_, fun x n ↦ ?_⟩
  · rintro _ _ ⟨y, -, rfl⟩
    exact ⟨hw y, hsub y⟩
  · rintro _ ⟨y, rfl⟩
    obtain ⟨z, hz, h'⟩ := hcov y
    exact mem_iUnion.mpr ⟨c z, mem_sUnion.mpr ⟨_, mem_image_of_mem W ⟨hz, rfl⟩, h'⟩⟩
  · refine ((hc x n).image W).subset ?_
    rintro _ ⟨⟨y, ⟨hy, hn⟩, rfl⟩, h'⟩
    exact ⟨y, ⟨hy, hn, h'⟩, rfl⟩

end TopologyByExample.Subspaces
