/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch7
import Engelking.Ch1.Part1
import Engelking.Ch1.Part2
import Engelking.Ch2.Part1
import Engelking.Ch2.Part2
import Engelking.Ch2.Part3
import Engelking.Ch3.Part1
import Engelking.Ch3.Part2
import Engelking.Ch3.Part4
import Engelking.Ch3.Part5
import Engelking.Ch4.Part2
import Engelking.Ch5.Part2
import Engelking.Ch7.Part1
import Engelking.Ch7.Part2

/-!
# `Engelking.Ch7.Part3` (part 3 of 4)

This module consolidates 22 items of the library, each in its own section, in dependency order:

* `Engelking.Ch7.S7_1.I7_1_13`
* `Engelking.Ch7.S7_1.I7_1_15`
* `Engelking.Ch7.S7_1.I7_1_D_Ind_not_hereditary`
* `Engelking.Ch7.S7_2.I7_2_15`
* `Engelking.Ch7.S7_3.I7_3_1`
* `Engelking.Ch7.S7_3.I7_3_2`
* `Engelking.Ch7.S7_3.I7_3_5`
* `Engelking.Ch7.S7_3.I7_3_7`
* `Engelking.Ch7.S7_3.I7_3_8`
* `Engelking.Ch7.S7_3.I7_3_4`
* `Engelking.Ch7.S7_3.I7_3_9`
* `Engelking.Ch7.S7_3.I7_3_10`
* `Engelking.Ch7.S7_3.I7_3_11`
* `Engelking.Ch7.S7_3.I7_3_12`
* `Engelking.Ch7.S7_3.I7_3_15_cover_claim`
* `Engelking.Ch7.S7_3.I7_3_16`
* `Engelking.Ch7.S7_3.I7_3_17`
* `Engelking.Ch7.S7_3.I7_3_App_thm1`
* `Engelking.Ch7.S7_3.I7_3_App_cor_homeo_simplices`
* `Engelking.Ch7.S7_3.I7_3_App_thm4`
* `Engelking.Ch7.S7_3.I7_3_18`
* `Engelking.Ch7.S7_3.I7_3_D_cannot_be_equality`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I7_1_13

open Set Topology
namespace Engelking

universe u

/-- If `q` and `r` are continuous and `A`, `B` are their zero sets, disjoint sets are completely
separated: the function `|q| / (|q| + |r|)` does the job. -/
private theorem sep_of_zero_sets {X : Type u} [TopologicalSpace X] {A B : Set X} {q r : X → ℝ}
    (hq : Continuous q) (hr : Continuous r) (hA : ∀ x, x ∈ A ↔ q x = 0)
    (hB : ∀ x, x ∈ B ↔ r x = 0) (hd : A ∩ B = ∅) : CompletelySeparated A B := by
  have hnot : ∀ x, |q x| + |r x| ≠ 0 := by
    intro x h
    have h1 : q x = 0 := abs_eq_zero.1 (by linarith [abs_nonneg (q x), abs_nonneg (r x)])
    have h2 : r x = 0 := abs_eq_zero.1 (by linarith [abs_nonneg (q x), abs_nonneg (r x)])
    have hm : x ∈ A ∩ B := ⟨(hA x).2 h1, (hB x).2 h2⟩
    simp [hd] at hm
  have hI : ∀ x, |q x| / (|q x| + |r x|) ∈ Icc (0:ℝ) 1 := by
    intro x
    have ha := abs_nonneg (q x)
    have hb := abs_nonneg (r x)
    have hp : 0 < |q x| + |r x| := lt_of_le_of_ne (add_nonneg ha hb) (Ne.symm (hnot x))
    exact ⟨div_nonneg ha hp.le, (div_le_one hp).2 (le_add_of_nonneg_right hb)⟩
  have hcont : Continuous fun x => |q x| / (|q x| + |r x|) :=
    hq.abs.div (hq.abs.add hr.abs) hnot
  refine ⟨fun x => ⟨_, hI x⟩, hcont.subtype_mk _, ?_, ?_⟩
  · intro x hx
    have hx' : q x = 0 := (hA x).1 hx
    apply Subtype.ext
    simp [hx']
  · intro x hx
    have hx' : r x = 0 := (hB x).1 hx
    have hq0 : |q x| ≠ 0 := abs_ne_zero.2 (fun h => hnot x (by simp [h, hx']))
    apply Subtype.ext
    simp [hx', hq0]

/-- In a normal space, two disjoint closed sets are completely separated (Urysohn). -/
private theorem sep_of_closed_of_normal {X : Type u} [TopologicalSpace X] (hN : IsNormalSpace X)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hd : A ∩ B = ∅) :
    CompletelySeparated A B := by
  have : NormalSpace X := (isNormalSpace_iff.1 hN).2
  obtain ⟨f, hs0, ht1, hf⟩ :=
    exists_continuous_zero_one_of_isClosed hA hB (Set.disjoint_iff_inter_eq_empty.2 hd)
  refine ⟨fun x => ⟨f x, hf x⟩, f.continuous.subtype_mk _, fun y hy => Subtype.ext ?_,
    fun y hy => Subtype.ext ?_⟩
  · simpa using hs0 hy
  · simpa using ht1 hy

/-- Membership in `C ∩ {b | 1/2 ≤ c b}` (with `C = p⁻¹' {0}`) is the vanishing of a sum of two
nonnegative terms. -/
private theorem mem_inter_iff_sum_zero {X : Type u} (p c : X → ℝ) (C : Set X)
    (hC : C = p ⁻¹' {0}) (a : X) :
    a ∈ C ∩ {b | (1/2:ℝ) ≤ c b} ↔ |p a| + max (1/2 - c a) 0 = 0 := by
  subst hC
  constructor
  · rintro ⟨h1, h2⟩
    have h1' : p a = 0 := h1
    have h2' : (1/2:ℝ) ≤ c a := h2
    rw [h1', abs_zero, zero_add, max_eq_right (show 1/2 - c a ≤ (0:ℝ) by linarith)]
  · intro h
    have hm : 0 ≤ max (1/2 - c a) 0 := le_max_right _ _
    have hl : 1/2 - c a ≤ max (1/2 - c a) 0 := le_max_left _ _
    have hp0 : |p a| = 0 := by linarith [abs_nonneg (p a)]
    exact ⟨abs_eq_zero.1 hp0, show (1/2:ℝ) ≤ c a by linarith⟩

/-- If a point of `βX` lies in the closures of `σ[A]` and `σ[B]`, and disjoint `A`, `B` are
completely separated, this is impossible (Corollary 3.6.2); so `A ∩ B` is nonempty. -/
private theorem inter_nonempty_of_mem_closure {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {A B : Set X} (hsep : A ∩ B = ∅ → CompletelySeparated A B)
    {p : StoneCech X} (hA : p ∈ closure (stoneCechUnit '' A))
    (hB : p ∈ closure (stoneCechUnit '' B)) : (A ∩ B).Nonempty := by
  by_contra hne
  rw [Set.not_nonempty_iff_eq_empty] at hne
  have hcs := hsep hne
  have hdisj := beta_closure_disjoint_of_completelySeparated hX A B hcs
  have hm : p ∈ closure ((betaCompactification X hX).c '' A) ∩
      closure ((betaCompactification X hX).c '' B) := ⟨hA, hB⟩
  rw [hdisj] at hm
  exact hm

/-- Engelking 7.1.13. For open subsets `U`, `V` of a Tychonoff space `X`, the operator `Ex` takes
the intersection to the intersection: `Ex (U ∩ V) = Ex U ∩ Ex V`. -/
theorem ex_inter_eq_inter_ex {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) :
    Ex (U ∩ V) = Ex U ∩ Ex V := by
  have _ := hX
  have _ := hU
  have _ := hV
  unfold Ex
  rw [compl_inter, Set.image_union, closure_union, compl_union]

/-- Engelking 7.1.13. For open subsets `U`, `V` of a Tychonoff space `X`, the union of the
`Ex`-images is contained in the `Ex`-image of the union: `Ex U ∪ Ex V ⊆ Ex (U ∪ V)`. -/
theorem ex_union_subset_ex_union {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) :
    Ex U ∪ Ex V ⊆ Ex (U ∪ V) := by
  have _ := hX
  have _ := hU
  have _ := hV
  exact Set.union_subset (Ex_mono Set.subset_union_left) (Ex_mono Set.subset_union_right)

/-- Engelking 7.1.13. For open subsets `U`, `V` of a Tychonoff space `X` which are both functionally
open, or in which `X` is normal, the operator `Ex` takes the union to the union:
`Ex (U ∪ V) = Ex U ∪ Ex V`. -/
theorem ex_union_eq_union_ex_of_functionallyOpen_or_normal {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : (IsFunctionallyOpen U ∧ IsFunctionallyOpen V) ∨ IsNormalSpace X) :
    Ex (U ∪ V) = Ex U ∪ Ex V := by
  have key : closure (stoneCechUnit '' Uᶜ) ∩ closure (stoneCechUnit '' Vᶜ) ⊆
      closure (stoneCechUnit '' (Uᶜ ∩ Vᶜ)) := by
    rintro x ⟨hxA, hxB⟩
    rw [mem_closure_iff]
    intro G hG hxG
    -- Urysohn function on `βX`: zero off `G`, one at `x`.
    obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hG.isClosed_compl
      isClosed_singleton (disjoint_singleton_right.2 (fun h => h hxG))
    have hfs : Continuous fun a : X => f (stoneCechUnit a) :=
      f.continuous.comp continuous_stoneCechUnit
    have h1 : f x = 1 := by simpa using hf1 (Set.mem_singleton x)
    have hWo : IsOpen {y : StoneCech X | (1/2:ℝ) < f y} :=
      isOpen_lt continuous_const f.continuous
    have hxW : x ∈ {y : StoneCech X | (1/2:ℝ) < f y} := by
      show (1/2:ℝ) < f x
      rw [h1]; norm_num
    -- `x` lies in the closures of `U^c ∩ F` and `V^c ∩ F`, where `F = {1/2 ≤ f}`.
    have hxA' : x ∈ closure (stoneCechUnit ''
        (Uᶜ ∩ {a : X | (1/2:ℝ) ≤ f (stoneCechUnit a)})) := by
      refine closure_mono ?_ (hWo.inter_closure
        (show x ∈ {y : StoneCech X | (1/2:ℝ) < f y} ∩ closure (stoneCechUnit '' Uᶜ) from
          ⟨hxW, hxA⟩))
      rintro y ⟨hyW, a, ha, rfl⟩
      exact ⟨a, ⟨ha, le_of_lt (show (1/2:ℝ) < f (stoneCechUnit a) from hyW)⟩, rfl⟩
    have hxB' : x ∈ closure (stoneCechUnit ''
        (Vᶜ ∩ {a : X | (1/2:ℝ) ≤ f (stoneCechUnit a)})) := by
      refine closure_mono ?_ (hWo.inter_closure
        (show x ∈ {y : StoneCech X | (1/2:ℝ) < f y} ∩ closure (stoneCechUnit '' Vᶜ) from
          ⟨hxW, hxB⟩))
      rintro y ⟨hyW, a, ha, rfl⟩
      exact ⟨a, ⟨ha, le_of_lt (show (1/2:ℝ) < f (stoneCechUnit a) from hyW)⟩, rfl⟩
    -- The sets `U^c ∩ F`, `V^c ∩ F` are functionally closed (or closed in a normal space), so
    -- disjointness forces complete separation.
    have hsepT : (Uᶜ ∩ {a : X | (1/2:ℝ) ≤ f (stoneCechUnit a)}) ∩
        (Vᶜ ∩ {a : X | (1/2:ℝ) ≤ f (stoneCechUnit a)}) = ∅ →
        CompletelySeparated (Uᶜ ∩ {a : X | (1/2:ℝ) ≤ f (stoneCechUnit a)})
          (Vᶜ ∩ {a : X | (1/2:ℝ) ≤ f (stoneCechUnit a)}) := by
      intro hdisj
      rcases hUV with ⟨hUf, hVf⟩ | hN
      · obtain ⟨p, hp, hpU⟩ := isFunctionallyClosed_iff_exists_real.1 hUf
        obtain ⟨q, hq, hqV⟩ := isFunctionallyClosed_iff_exists_real.1 hVf
        have hc1 : Continuous (fun a : X => |p a| + max (1/2 - f (stoneCechUnit a)) 0) :=
          hp.abs.add ((continuous_const.sub hfs).max continuous_const)
        have hc2 : Continuous (fun a : X => |q a| + max (1/2 - f (stoneCechUnit a)) 0) :=
          hq.abs.add ((continuous_const.sub hfs).max continuous_const)
        exact sep_of_zero_sets hc1 hc2
          (fun a => mem_inter_iff_sum_zero p (fun a => f (stoneCechUnit a)) Uᶜ hpU a)
          (fun a => mem_inter_iff_sum_zero q (fun a => f (stoneCechUnit a)) Vᶜ hqV a) hdisj
      · have hAc : IsClosed (Uᶜ ∩ {a : X | (1/2:ℝ) ≤ f (stoneCechUnit a)}) :=
          hU.isClosed_compl.inter (isClosed_le continuous_const hfs)
        have hBc : IsClosed (Vᶜ ∩ {a : X | (1/2:ℝ) ≤ f (stoneCechUnit a)}) :=
          hV.isClosed_compl.inter (isClosed_le continuous_const hfs)
        exact sep_of_closed_of_normal hN hAc hBc hdisj
    obtain ⟨a, ha⟩ := inter_nonempty_of_mem_closure hX hsepT hxA' hxB'
    have hfa : (1/2:ℝ) ≤ f (stoneCechUnit a) := ha.1.2
    have hσG : stoneCechUnit a ∈ G := by
      by_contra hnG
      have h0 : f (stoneCechUnit a) = 0 := by simpa using hf0 hnG
      linarith
    exact ⟨stoneCechUnit a, ⟨hσG, a, ⟨ha.1.1, ha.2.1⟩, rfl⟩⟩
  refine Set.Subset.antisymm ?_
    (Set.union_subset (Ex_mono Set.subset_union_left) (Ex_mono Set.subset_union_right))
  have e1 : Ex (U ∪ V) = (closure (stoneCechUnit '' (Uᶜ ∩ Vᶜ)))ᶜ := by
    unfold Ex
    rw [compl_union]
  have e2 : Ex U ∪ Ex V = (closure (stoneCechUnit '' Uᶜ) ∩ closure (stoneCechUnit '' Vᶜ))ᶜ := by
    unfold Ex
    rw [compl_inter]
  rw [e1, e2]
  exact compl_subset_compl.2 key

end Engelking

end I7_1_13

section I7_1_15

open Set Topology
namespace Engelking

universe u

/-- Helper: `Ind Y` is never below `-1`. -/
private theorem ind_ge_neg_one_of (Y : Type u) [TopologicalSpace Y] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind Y := by
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: the codomain restriction of a closed embedding into a set containing its range is again a
closed embedding. -/
private theorem closedEmb_codRestrict {Y X : Type u} [TopologicalSpace Y]
    [TopologicalSpace X] {f : Y → X} (hf : IsClosedEmbedding f) (T : Set X) (hT : ∀ y, f y ∈ T) :
    IsClosedEmbedding (Set.codRestrict f T hT) := by
  refine ⟨?_, ?_⟩
  · exact (IsEmbedding.subtypeVal).of_comp_iff.1 hf.isEmbedding
  · have hrange : Set.range (Set.codRestrict f T hT) = Subtype.val ⁻¹' Set.range f := by
      ext y
      constructor
      · rintro ⟨z, rfl⟩
        exact ⟨z, rfl⟩
      · rintro ⟨z, hz⟩
        exact ⟨z, Subtype.ext hz⟩
    rw [hrange]
    exact hf.isClosed_range.preimage continuous_subtypeVal

/-- Helper: the level form of closed embedding monotonicity of `IndLargeLEShift`, proved by induction
on the level `k`. -/
private theorem levels_of_closedEmbedding (k : ℕ) :
    ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : Y → X),
      IsClosedEmbedding f → IndLargeLEShift k X → IndLargeLEShift k Y := by
  induction k with
  | zero =>
    intro X Y _ _ f _ h
    have : IsEmpty X := h
    show IsEmpty Y
    exact ⟨fun y => this.false (f y)⟩
  | succ k ih =>
    intro X Y _ _ f hf h A V hA hV hAV
    obtain ⟨O, hO, hOV⟩ := hf.isEmbedding.isInducing.isOpen_iff.1 hV
    have hfA : f '' A ⊆ O := by
      rintro _ ⟨a, ha, rfl⟩
      have : a ∈ f ⁻¹' O := by
        rw [hOV]
        exact hAV ha
      exact this
    have hfAc : IsClosed (f '' A) := hf.isClosedMap A hA
    obtain ⟨U, hU, hAU, hUO, hk⟩ := h (f '' A) O hfAc hO hfA
    have hU' : IsOpen (f ⁻¹' U) := hU.preimage hf.continuous
    refine ⟨f ⁻¹' U, hU', ?_, ?_, ?_⟩
    · intro a ha
      exact hAU ⟨a, ha, rfl⟩
    · intro y hy
      have : y ∈ f ⁻¹' O := hUO hy
      rw [hOV] at this
      exact this
    · have hmaps : ∀ y ∈ frontier (f ⁻¹' U), f y ∈ frontier U := by
        intro y hy
        rw [hU'.frontier_eq] at hy
        rw [hU.frontier_eq]
        exact ⟨map_mem_closure hf.continuous hy.1 (fun z hz => hz), hy.2⟩
      have hcl : IsClosedEmbedding (f ∘ (Subtype.val : frontier (f ⁻¹' U) → Y)) :=
        hf.comp (IsClosed.isClosedEmbedding_subtypeVal (isClosed_frontier : IsClosed (frontier (f ⁻¹' U))))
      have hg := closedEmb_codRestrict hcl (frontier U)
        (fun y => hmaps y.1 y.2)
      exact ih _ _ _ hg hk

/-- Helper: a homeomorphism transports the level condition `IndLargeLEShift k`. -/
private theorem levels_of_homeo (k : ℕ) {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (h : X ≃ₜ Y) (hX : IndLargeLEShift k X) : IndLargeLEShift k Y :=
  levels_of_closedEmbedding k X Y h.symm h.symm.isClosedEmbedding hX

/-- Helper: for a closed set `S ⊆ T` of an ambient space, the level condition passes from `T` to `S`. -/
private theorem levels_of_closed_subset (k : ℕ) {Z : Type u} [TopologicalSpace Z] (S T : Set Z)
    (hS : IsClosed S) (hST : S ⊆ T) (h : IndLargeLEShift k ↥T) : IndLargeLEShift k ↥S :=
  levels_of_closedEmbedding k ↥T ↥S _
    (closedEmb_codRestrict hS.isClosedEmbedding_subtypeVal T (fun y => hST y.2)) h

/-- Helper: if every level `IndLargeLEShift k` of `B` gives that of `A`, then `Ind A ≤ Ind B`. -/
private theorem ind_le_of_levels {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
    (h : ∀ k : ℕ, IndLargeLEShift k B → IndLargeLEShift k A) : Ind A ≤ Ind B := by
  rcases eq_or_ne (Ind B) ⊤ with htop | hne
  · rw [htop]
    exact le_top
  obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.1 hne
  have hm1 : ((-1 : ℤ) : WithTop ℤ) ≤ ((m : ℤ) : WithTop ℤ) := by
    rw [hm]
    exact ind_ge_neg_one_of B
  have hm1' : (-1 : ℤ) ≤ m := WithTop.coe_le_coe.1 hm1
  rcases eq_or_lt_of_le hm1' with hm' | hm'
  · have hBeq : Ind B = ((-1 : ℤ) : WithTop ℤ) := by
      rw [← hm, ← hm']
    have hA0 : IsEmpty A := h 0 ((Ind_eq_neg_one_iff B).1 hBeq)
    have hAeq : Ind A = ((-1 : ℤ) : WithTop ℤ) := (Ind_eq_neg_one_iff A).2 hA0
    rw [hAeq, hBeq]
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le (by omega : 0 ≤ m)
    have hBn : Ind B ≤ ((n : ℤ) : WithTop ℤ) := hm.symm.le
    have hB : IndLargeLEShift (n + 1) B := (Ind_le_iff B n).1 hBn
    have hA : IndLargeLEShift (n + 1) A := h (n + 1) hB
    exact ((Ind_le_iff A n).2 hA).trans hm.le

/-- Helper: disjoint closed sets of a normal space have disjoint closures in `βX`. The Urysohn
function is extended to `βX` through the universal property. -/
private theorem disjoint_closure_stoneCechUnit_of_disjoint_I7_1_15 {X : Type u} [TopologicalSpace X]
    [T4Space X] {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  obtain ⟨f, hf0, hf1, hfI⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  let g : X → unitInterval := fun x => ⟨f x, hfI x⟩
  have hg : Continuous g := Continuous.subtype_mk f.continuous _
  let φ := stoneCechExtend hg
  have hφ : Continuous φ := continuous_stoneCechExtend hg
  have hφe : ∀ x, φ (stoneCechUnit x) = g x := fun x => stoneCechExtend_stoneCechUnit hg x
  have hA0 : ∀ x ∈ A, g x = 0 := fun x hx => Subtype.ext (show f x = 0 from hf0 hx)
  have hB1 : ∀ x ∈ B, g x = 1 := fun x hx => Subtype.ext (show f x = 1 from hf1 hx)
  have hA' : closure (stoneCechUnit '' A) ⊆ φ ⁻¹' {0} := by
    apply closure_minimal _ (isClosed_singleton.preimage hφ)
    rintro _ ⟨x, hx, rfl⟩
    show φ (stoneCechUnit x) = 0
    rw [hφe]
    exact hA0 x hx
  have hB' : closure (stoneCechUnit '' B) ⊆ φ ⁻¹' {1} := by
    apply closure_minimal _ (isClosed_singleton.preimage hφ)
    rintro _ ⟨x, hx, rfl⟩
    show φ (stoneCechUnit x) = 1
    rw [hφe]
    exact hB1 x hx
  refine Set.disjoint_left.2 fun p hpA hpB => ?_
  have h0 : φ p = 0 := hA' hpA
  have h1 : φ p = 1 := hB' hpB
  rw [h0] at h1
  exact zero_ne_one h1

/-- Helper: for a closed subset `M` of a normal space `X`, the closure of `M` in `βX` is
homeomorphic to `βM` (Engelking 3.6.8, through the bridge to `betaCompactification`). -/
private theorem stoneCech_closed_homeo {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (M : Set X) (hM : IsClosed M) :
    Nonempty (StoneCech ↥M ≃ₜ ↥(closure (stoneCechUnit '' M))) := by
  have : T4Space X := isNormalSpace_iff_t4Space.1 hX
  have hXT : IsTychonoff X := isTychonoff_iff_t35Space.2 inferInstance
  have : T4Space ↥M := (IsClosed.isClosedEmbedding_subtypeVal hM).t4Space
  have hMT : IsTychonoff ↥M := isTychonoff_iff_t35Space.2 inferInstance
  obtain ⟨K, h, hh⟩ := closure_betaCompactification_closed_subspace_isCompactification hX hXT M hM
  obtain ⟨g, -⟩ := compactificationEquiv_betaCompactification_of_closure_closed_subspace hX hXT M hM
    hMT K ⟨h, hh⟩
  exact ⟨g.symm.trans h⟩

/-- Helper: the level-`k` form of 7.1.15, the inequality `Ind βX ≤ Ind X` direction for normal
spaces, proved by induction on the level. -/
private theorem levels_dir1 (k : ℕ) : ∀ (X : Type u) [TopologicalSpace X], IsNormalSpace X →
    IndLargeLEShift k (StoneCech X) → IndLargeLEShift k X := by
  induction k with
  | zero =>
    intro X _ _ h
    have : IsEmpty (StoneCech X) := h
    show IsEmpty X
    exact ⟨fun x => this.false (stoneCechUnit x)⟩
  | succ k ih =>
    intro X _ hX h
    have : T4Space X := isNormalSpace_iff_t4Space.1 hX
    have hβ : ∀ A V : Set (StoneCech X), IsClosed A → IsOpen V → A ⊆ V →
        ∃ U : Set (StoneCech X), IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift k ↥(frontier U) := h
    intro A V hA hV hAV
    have hcA : IsClosed (closure (stoneCechUnit '' A)) := isClosed_closure
    have hdisj : Disjoint A Vᶜ := disjoint_compl_right_iff_subset.2 hAV
    have hsep := disjoint_closure_stoneCechUnit_of_disjoint_I7_1_15 hA hV.isClosed_compl hdisj
    have hsub : closure (stoneCechUnit '' A) ⊆ Ex V := by
      intro p hp
      show p ∉ closure (stoneCechUnit '' Vᶜ)
      intro hpc
      exact Set.disjoint_left.1 hsep hp hpc
    obtain ⟨W, hW, hcAW, hWV, hk⟩ := hβ _ (Ex V) hcA (isOpen_Ex V) hsub
    have hWpre : IsOpen (stoneCechUnit ⁻¹' W) := hW.preimage continuous_stoneCechUnit
    have hfrW : closure (stoneCechUnit '' frontier (stoneCechUnit ⁻¹' W)) ⊆ frontier W := by
      refine closure_minimal ?_ isClosed_frontier
      rintro _ ⟨x, hx, rfl⟩
      rw [frontier, hWpre.interior_eq] at hx
      have hxcl : stoneCechUnit x ∈ closure W := by
        have : x ∈ stoneCechUnit ⁻¹' closure W :=
          closure_minimal (s := stoneCechUnit ⁻¹' W) (t := stoneCechUnit ⁻¹' closure W)
            (fun y hy => subset_closure (show stoneCechUnit y ∈ W from hy))
            (isClosed_closure.preimage continuous_stoneCechUnit) hx.1
        exact this
      have hxW : stoneCechUnit x ∉ W := hx.2
      show stoneCechUnit x ∈ frontier W
      rw [frontier, hW.interior_eq]
      exact ⟨hxcl, hxW⟩
    have hkM : IndLargeLEShift k ↥(closure (stoneCechUnit '' frontier (stoneCechUnit ⁻¹' W))) :=
      levels_of_closed_subset k _ _ isClosed_closure hfrW hk
    obtain ⟨Φ⟩ := stoneCech_closed_homeo hX (frontier (stoneCechUnit ⁻¹' W)) isClosed_frontier
    have hNorm : IsNormalSpace ↥(frontier (stoneCechUnit ⁻¹' W)) :=
      isNormalSpace_iff_t4Space.2 (IsClosed.isClosedEmbedding_subtypeVal isClosed_frontier).t4Space
    have hβF : IndLargeLEShift k (StoneCech ↥(frontier (stoneCechUnit ⁻¹' W))) :=
      levels_of_homeo k Φ.symm hkM
    have hAW : A ⊆ stoneCechUnit ⁻¹' W := fun a ha => hcAW (subset_closure ⟨a, ha, rfl⟩)
    have hUV : stoneCechUnit ⁻¹' W ⊆ V := by
      intro x hx
      by_contra hxV
      exact hWV hx (subset_closure ⟨x, hxV, rfl⟩)
    exact ⟨stoneCechUnit ⁻¹' W, hWpre, hAW, hUV, ih _ hNorm hβF⟩

/-- Helper: the level-`k` form of 7.1.15, the inequality `Ind X ≤ Ind βX` direction for normal
spaces, proved by induction on the level. -/
private theorem levels_dir2 (k : ℕ) : ∀ (X : Type u) [TopologicalSpace X], IsNormalSpace X →
    IndLargeLEShift k X → IndLargeLEShift k (StoneCech X) := by
  induction k with
  | zero =>
    intro X _ _ h
    have : IsEmpty X := h
    show IsEmpty (StoneCech X)
    refine ⟨fun p => ?_⟩
    have hr : Set.range (stoneCechUnit : X → StoneCech X) = ∅ := by
      ext q
      constructor
      · rintro ⟨x, _⟩
        exact isEmptyElim x
      · intro hq
        simp at hq
    have hu := (denseRange_stoneCechUnit : DenseRange (stoneCechUnit : X → StoneCech X)).closure_range
    rw [hr, closure_empty] at hu
    have hp : p ∈ (Set.univ : Set (StoneCech X)) := Set.mem_univ p
    rw [← hu] at hp
    simp at hp
  | succ k ih =>
    intro X _ hX h
    have : T4Space X := isNormalSpace_iff_t4Space.1 hX
    have h' : ∀ A V : Set X, IsClosed A → IsOpen V → A ⊆ V →
        ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift k ↥(frontier U) := h
    intro A V hA hV hAV
    have : NormalSpace (StoneCech X) := inferInstance
    obtain ⟨H, hH, hAH, hcH⟩ := normal_exists_closure_subset hA hV hAV
    obtain ⟨G, hG, hAG, hcG⟩ := normal_exists_closure_subset hA hH hAH
    have hC : IsClosed (stoneCechUnit ⁻¹' closure G) :=
      isClosed_closure.preimage continuous_stoneCechUnit
    have hO : IsOpen (stoneCechUnit ⁻¹' H) := hH.preimage continuous_stoneCechUnit
    have hCO : stoneCechUnit ⁻¹' closure G ⊆ stoneCechUnit ⁻¹' H :=
      fun x hx => hcG (show stoneCechUnit x ∈ closure G from hx)
    obtain ⟨U, hU, hCU, hUO, hk⟩ := h' _ _ hC hO hCO
    have hAE : A ⊆ Ex U := fun a ha =>
      Ex_mono (U := stoneCechUnit ⁻¹' G)
        (fun x hx => hCU (show stoneCechUnit x ∈ closure G from
          subset_closure (show stoneCechUnit x ∈ G from hx)))
        ((Ex_largest (U := stoneCechUnit ⁻¹' G) hG rfl) (hAG ha))
    have hEH : Ex U ⊆ closure H := by
      intro p hp
      by_contra hpH
      have hpc : p ∈ closure (stoneCechUnit '' Uᶜ) := by
        rw [mem_closure_iff]
        intro N hN hpN
        obtain ⟨x, hx⟩ := DenseRange.exists_mem_open
          (denseRange_stoneCechUnit : DenseRange (stoneCechUnit : X → StoneCech X))
          (hN.inter isClosed_closure.isOpen_compl) ⟨p, hpN, hpH⟩
        refine ⟨stoneCechUnit x, hx.1, x, ?_, rfl⟩
        intro hxU
        exact hx.2 (subset_closure (show stoneCechUnit x ∈ H from hUO hxU))
      exact hp hpc
    have hEV : Ex U ⊆ V := hEH.trans hcH
    have hfr := frontier_Ex_eq_closure_stoneCechUnit_frontier hX hU
    have hNorm : IsNormalSpace ↥(frontier U) :=
      isNormalSpace_iff_t4Space.2 (IsClosed.isClosedEmbedding_subtypeVal isClosed_frontier).t4Space
    obtain ⟨Φ⟩ := stoneCech_closed_homeo hX (frontier U) isClosed_frontier
    have hβF : IndLargeLEShift k (StoneCech ↥(frontier U)) := ih _ hNorm hk
    have Ψ : StoneCech ↥(frontier U) ≃ₜ ↥(frontier (Ex U)) :=
      Φ.trans (Homeomorph.setCongr hfr.symm)
    exact ⟨Ex U, isOpen_Ex U, hAE, hEV, levels_of_homeo k Ψ hβF⟩

/-- Engelking 7.1.15. For a normal space `X`, the Brouwer-Čech (large inductive) dimension of its
Čech-Stone compactification `βX` equals that of `X`. -/
theorem Ind_stoneCech_eq_Ind {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    Ind (StoneCech X) = Ind X := by
  apply le_antisymm
  · exact ind_le_of_levels (fun k h => levels_dir2 k X hX h)
  · exact ind_le_of_levels (fun k h => levels_dir1 k X hX h)

end Engelking

end I7_1_15

section I7_1_D_Ind_not_hereditary

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: normality is preserved by homeomorphisms. -/
private theorem isNormalSpace_of_homeomorph_I7_1_D_Ind_not_hereditary {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (h : IsNormalSpace X) : IsNormalSpace Y := by
  obtain ⟨h1, h2⟩ := isNormalSpace_iff.1 h
  have := h1
  have := h2
  exact isNormalSpace_iff.2 ⟨e.t1Space, e.normalSpace⟩

/-- Engelking 7.1.D.Ind-not-hereditary. Normality is not a hereditary property, so there is a
normal space with a subspace that is not normal. Hence `Ind` can be defined for a space while it
is undefined for a subspace. -/
theorem exists_isNormalSpace_not_isNormalSpace_subtype :
    ∃ (X : Type u) (_ : TopologicalSpace X) (M : Set X),
      IsNormalSpace X ∧ ¬ IsNormalSpace ↥M := by
  -- The example `Z` of 2.3.36 lives in a `Type 0`; we move it to `Type u` via `ULift`.
  have hA : IsNormalSpace (AlexOfDiscrete ℕ × AlexOfDiscrete ℝ) := isNormalSpace_prod_alexOfDiscrete
  have hA4 : T4Space (AlexOfDiscrete ℕ × AlexOfDiscrete ℝ) := isNormalSpace_iff_t4Space.1 hA
  -- Transport the subspace `Z` along the homeomorphism `ULift.up`.
  let e : ↥exampleZ ≃ₜ ↥(Homeomorph.ulift.symm '' exampleZ) := Homeomorph.ulift.symm.image exampleZ
  refine ⟨ULift.{u} (AlexOfDiscrete ℕ × AlexOfDiscrete ℝ), inferInstance,
    Homeomorph.ulift.symm '' exampleZ, ?_, ?_⟩
  · exact isNormalSpace_iff_t4Space.2 inferInstance
  · intro h
    exact not_isNormalSpace_exampleZ (isNormalSpace_of_homeomorph_I7_1_D_Ind_not_hereditary e.symm h)

/-- Engelking 7.1.D.Ind-not-hereditary. If a normal space `X` is given, every closed subspace is
normal, so `Ind` is defined for every closed subspace of a space where `Ind` is defined. -/
theorem isNormalSpace_subtype_of_isClosed {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (M : Set X) (hM : IsClosed M) :
    IsNormalSpace ↥M :=
  isNormalSpace_of_isClosed_subspace hX hM

end Engelking

end I7_1_D_Ind_not_hereditary

section I7_2_15

open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u} [TopologicalSpace X]

private theorem ch7_15_fc_isClosed {A : Set X} (h : IsFunctionallyClosed A) : IsClosed A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyClosed_iff_exists_real.1 h
  exact isClosed_singleton.preimage hg

private theorem ch7_15_fo_isOpen {A : Set X} (h : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 h
  exact isOpen_compl_singleton.preimage hg

private theorem ch7_15_fo_compl {A : Set X} (h : IsFunctionallyClosed A) :
    IsFunctionallyOpen Aᶜ := by
  unfold IsFunctionallyOpen
  rw [compl_compl]
  exact h

private theorem ch7_15_fc_union {A B : Set X} (hA : IsFunctionallyClosed A)
    (hB : IsFunctionallyClosed B) : IsFunctionallyClosed (A ∪ B) := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyClosed_iff_exists_real.1 hA
  obtain ⟨h, hh, rfl⟩ := isFunctionallyClosed_iff_exists_real.1 hB
  refine isFunctionallyClosed_iff_exists_real.2 ⟨fun x => g x * h x, hg.mul hh, ?_⟩
  ext x
  simp [mul_eq_zero]

private theorem ch7_15_fc_iUnion {m : ℕ} (A : Fin m → Set X)
    (hA : ∀ i, IsFunctionallyClosed (A i)) : IsFunctionallyClosed (⋃ i, A i) := by
  choose g hg hAg using fun i => isFunctionallyClosed_iff_exists_real.1 (hA i)
  refine isFunctionallyClosed_iff_exists_real.2
    ⟨fun x => ∏ i, g i x, continuous_finsetProd _ (fun i _ => hg i), ?_⟩
  ext x
  simp [hAg, Finset.prod_eq_zero_iff]

private theorem ch7_15_fo_inter {A B : Set X} (hA : IsFunctionallyOpen A)
    (hB : IsFunctionallyOpen B) : IsFunctionallyOpen (A ∩ B) := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hA
  obtain ⟨h, hh, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hB
  refine isFunctionallyOpen_iff_exists_real.2 ⟨fun x => g x * h x, hg.mul hh, ?_⟩
  ext x
  simp [mul_eq_zero]

private theorem ch7_15_fo_iUnion {m : ℕ} (A : Fin m → Set X)
    (hA : ∀ i, IsFunctionallyOpen (A i)) : IsFunctionallyOpen (⋃ i, A i) := by
  choose g hg hAg using fun i => isFunctionallyOpen_iff_exists_real.1 (hA i)
  refine isFunctionallyOpen_iff_exists_real.2
    ⟨fun x => ∑ i, g i x * g i x, continuous_finsetSum _ (fun i _ => (hg i).mul (hg i)), ?_⟩
  ext x
  simp only [hAg, mem_iUnion, mem_preimage, mem_compl_iff, mem_singleton_iff]
  rw [Finset.sum_eq_zero_iff_of_nonneg (fun i _ => mul_self_nonneg _)]
  simp

private theorem ch7_15_urysohn_fc {C D : Set X} (hC : IsFunctionallyClosed C)
    (hD : IsFunctionallyClosed D) (hCD : C ∩ D = ∅) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ x ∈ C, f x = 0) ∧ (∀ x ∈ D, f x = 1) := by
  obtain ⟨f, hf, hC', hD'⟩ := exists_continuous_zero_set_eq_A_one_set_eq_B hC hD hCD
  refine ⟨fun x => (f x : ℝ), continuous_subtypeVal.comp hf, fun x hx => ?_, fun x hx => ?_⟩
  · rw [hC'] at hx
    simp only [mem_preimage, mem_singleton_iff] at hx
    simp [hx]
  · rw [hD'] at hx
    simp only [mem_preimage, mem_singleton_iff] at hx
    simp [hx]

private theorem ch7_15_urysohn_closed [NormalSpace X] {C D : Set X} (hC : IsClosed C)
    (hD : IsClosed D) (hCD : C ∩ D = ∅) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ x ∈ C, f x = 0) ∧ (∀ x ∈ D, f x = 1) := by
  obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed hC hD
    (Set.disjoint_iff_inter_eq_empty.2 hCD)
  exact ⟨f, f.continuous, fun x hx => h0 hx, fun x hx => h1 hx⟩

private theorem ch7_15_half_fc {f : X → ℝ} (hf : Continuous f) :
    IsFunctionallyClosed (f ⁻¹' {1/2}) := by
  refine isFunctionallyClosed_iff_exists_real.2 ⟨fun x => f x - 1/2, hf.sub continuous_const, ?_⟩
  ext x
  simp [sub_eq_zero]

private theorem ch7_15_partition_half {A B : Set X} {f : X → ℝ} (hf : Continuous f)
    (hA : ∀ x ∈ A, f x = 0) (hB : ∀ x ∈ B, f x = 1) : IsPartition (f ⁻¹' {1/2}) A B := by
  refine ⟨isClosed_singleton.preimage hf, {x | f x < 1/2}, {x | 1/2 < f x},
    isOpen_lt hf continuous_const, isOpen_lt continuous_const hf, ?_, ?_, ?_, ?_⟩
  · intro x hx
    show f x < 1/2
    rw [hA x hx]
    norm_num
  · intro x hx
    show 1/2 < f x
    rw [hB x hx]
    norm_num
  · ext x
    simp only [mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
    intro h1 h2
    linarith
  · ext x
    simp only [mem_compl_iff, mem_preimage, mem_singleton_iff, mem_union, mem_ofPred_eq]
    constructor
    · intro h
      exact lt_or_gt_of_ne h
    · rintro (h | h) h'
      · linarith
      · linarith

omit [TopologicalSpace X] in
/-- Core of the necessity direction: the Urysohn level sets `f i ⁻¹' {1/2}` have empty total
intersection, because a point in all of them lies in every `U' j` and cannot lie in the closed cover. -/
private theorem ch7_15_necessity_core {n : ℕ} (B : Fin (n + 1) → Set X)
    (U F : Fin (n + 2) → Set X) (f : Fin (n + 1) → X → ℝ)
    (hU : ⋂ i, U i = ∅) (hFcov : ⋃ i, F i = univ) (hFU : ∀ i, F i ⊆ U i)
    (hf0 : ∀ i, ∀ x ∈ (U (Fin.castSucc i))ᶜ, f i x = 0)
    (hf1 : ∀ i, ∀ x ∈ F (Fin.castSucc i) ∪ B i, f i x = 1) :
    ⋂ i, (f i ⁻¹' {1/2}) = ∅ := by
  apply Set.eq_empty_iff_forall_notMem.2
  intro x hx
  have hxL : ∀ i, f i x = 1/2 := fun i => by
    have := Set.mem_iInter.1 hx i
    simpa using this
  have hxU : ∀ i : Fin (n + 1), x ∈ U (Fin.castSucc i) := by
    intro i
    by_contra h
    have h0 := hf0 i x h
    rw [hxL i] at h0
    norm_num at h0
  have hxF : ∀ i : Fin (n + 1), x ∉ F (Fin.castSucc i) := by
    intro i h
    have h1 := hf1 i x (Or.inl h)
    rw [hxL i] at h1
    norm_num at h1
  have hlast : x ∈ F (Fin.last (n + 1)) := by
    have hcov : x ∈ ⋃ i, F i := by
      rw [hFcov]
      exact mem_univ x
    obtain ⟨j, hj⟩ := mem_iUnion.1 hcov
    induction j using Fin.lastCases with
    | last => exact hj
    | cast i => exact absurd hj (hxF i)
  have hall : x ∈ ⋂ j, U j := by
    refine mem_iInter.2 fun j => ?_
    induction j using Fin.lastCases with
    | last => exact hFU _ hlast
    | cast i => exact hxU i
  rw [hU] at hall
  exact hall

omit [TopologicalSpace X] in
/-- Core of the sufficiency direction: from a partition family `L` (with `P i`, `Q i` the open
sets of the partitions) one builds the shrinking `Q` on the first `n+1` indices and
`U (last) ∩ ⋃ P` on the last index. -/
private theorem ch7_15_sufficiency_core {n : ℕ} (U F : Fin (n + 2) → Set X)
    (hFcov : ⋃ i, F i = univ) (hFU : ∀ i, F i ⊆ U i)
    (P Q L : Fin (n + 1) → Set X)
    (hPQ : ∀ i, P i ∩ Q i = ∅) (hLc : ∀ i, (L i)ᶜ = P i ∪ Q i)
    (hAP : ∀ i, (U (Fin.castSucc i))ᶜ ⊆ P i) (hFQ : ∀ i, F (Fin.castSucc i) ⊆ Q i)
    (hL : ⋂ i, L i = ∅) :
    ∃ W : Fin (n + 2) → Set X, (∀ i, W (Fin.castSucc i) = Q i) ∧
      W (Fin.last (n + 1)) = U (Fin.last (n + 1)) ∩ ⋃ i, P i ∧
      IsCover W ∧ IsShrinking U W ∧ ⋂ i, W i = ∅ := by
  obtain ⟨W, hWc, hWl⟩ : ∃ W : Fin (n + 2) → Set X, (∀ i, W (Fin.castSucc i) = Q i) ∧
      W (Fin.last (n + 1)) = U (Fin.last (n + 1)) ∩ ⋃ i, P i :=
    ⟨Fin.snoc (α := fun _ => Set X) Q (U (Fin.last (n + 1)) ∩ ⋃ i, P i),
      fun i => by simp, by simp⟩
  have hcov : ⋃ i, W i = univ := by
    refine eq_univ_of_forall fun x => ?_
    rw [mem_iUnion]
    by_cases hxU : x ∈ U (Fin.last (n + 1))
    · have hex : ∃ i, x ∉ L i := by
        by_contra h
        exact (Set.eq_empty_iff_forall_notMem.1 hL) x
          (mem_iInter.2 fun i => by_contra fun hi => h ⟨i, hi⟩)
      obtain ⟨i, hi⟩ := hex
      have hx : x ∈ (L i)ᶜ := hi
      rw [hLc i] at hx
      rcases hx with hP | hQ
      · exact ⟨Fin.last (n + 1), by rw [hWl]; exact ⟨hxU, mem_iUnion.2 ⟨i, hP⟩⟩⟩
      · exact ⟨Fin.castSucc i, by rw [hWc]; exact hQ⟩
    · have hcov' : x ∈ ⋃ j, F j := by
        rw [hFcov]
        exact mem_univ x
      obtain ⟨j, hj⟩ := mem_iUnion.1 hcov'
      induction j using Fin.lastCases with
      | last => exact absurd (hFU _ hj) hxU
      | cast i => exact ⟨Fin.castSucc i, by rw [hWc]; exact hFQ i hj⟩
  have hsub : IsShrinking U W := by
    refine ⟨hcov, fun j => ?_⟩
    induction j using Fin.lastCases with
    | last => rw [hWl]; exact inter_subset_left
    | cast i =>
      rw [hWc]
      intro x hx
      by_contra hxU
      exact (Set.eq_empty_iff_forall_notMem.1 (hPQ i)) x ⟨hAP i hxU, hx⟩
  have hempty : ⋂ i, W i = ∅ := by
    apply Set.eq_empty_iff_forall_notMem.2
    intro x hx
    have hlast := Set.mem_iInter.1 hx (Fin.last (n + 1))
    rw [hWl] at hlast
    obtain ⟨i, hi⟩ := mem_iUnion.1 hlast.2
    have hq := Set.mem_iInter.1 hx (Fin.castSucc i)
    rw [hWc] at hq
    exact (Set.eq_empty_iff_forall_notMem.1 (hPQ i)) x ⟨hi, hq⟩
  exact ⟨W, hWc, hWl, hcov, hsub, hempty⟩

/-- Necessity, Tychonoff case: from `dim X ≤ n` build the family of functionally closed sets
`Bp` (the `B i`, and the union of the `A i` as the last member), shrink the complements, swell
the closed cover, and separate with Urysohn functions. -/
private theorem ch7_15_nec_T (hX : IsTychonoff X) (n : ℕ) (hD : DimLE (n : ℤ) X)
    (A B : Fin (n + 1) → Set X)
    (hAB : ∀ i, IsFunctionallyClosed (A i) ∧ IsFunctionallyClosed (B i) ∧ Disjoint (A i) (B i)) :
    ∃ L : Fin (n + 1) → Set X,
      (∀ i, IsFunctionallyClosed (L i) ∧ IsPartition (L i) (A i) (B i)) ∧ ⋂ i, L i = ∅ := by
  obtain ⟨Bp, hBp_cs, hBp_last⟩ : ∃ Bp : Fin (n + 2) → Set X,
      (∀ i, Bp (Fin.castSucc i) = B i) ∧ Bp (Fin.last (n + 1)) = ⋃ j, A j :=
    ⟨Fin.snoc (α := fun _ => Set X) B (⋃ j, A j), fun i => by simp, by simp⟩
  have hBp_fc : ∀ i, IsFunctionallyClosed (Bp i) := by
    intro i
    induction i using Fin.lastCases with
    | last => rw [hBp_last]; exact ch7_15_fc_iUnion A (fun j => (hAB j).1)
    | cast i => rw [hBp_cs]; exact (hAB i).2.1
  have hBp_empty : ⋂ i, Bp i = ∅ := by
    apply Set.eq_empty_iff_forall_notMem.2
    intro x hx
    have hl := Set.mem_iInter.1 hx (Fin.last (n + 1))
    rw [hBp_last] at hl
    obtain ⟨j, hj⟩ := mem_iUnion.1 hl
    have hc := Set.mem_iInter.1 hx (Fin.castSucc j)
    rw [hBp_cs] at hc
    exact Set.disjoint_left.1 (hAB j).2.2 hj hc
  have hV : IsFunctionallyOpenCover (fun i => (Bp i)ᶜ) := by
    refine ⟨?_, fun i => ch7_15_fo_compl (hBp_fc i)⟩
    show ⋃ i, (Bp i)ᶜ = univ
    rw [← compl_iInter, hBp_empty, compl_empty]
  have hGall : ∀ (k : ℕ) (U : Fin k → Set X), IsFunctionallyOpenCover U →
      ∃ V : Fin k → Set X, IsShrinking U V ∧ (∀ i, IsFunctionallyOpen (V i)) ∧
        OrderLE V (n : ℤ) :=
    ((dim_le_tfae_of_isTychonoff hX n).out 1 2).1 ((dim_le_iff X n).2 hD)
  obtain ⟨G, hGsh, hGfo, hGord⟩ := hGall (n + 2) _ hV
  have hGe : ⋂ i, G i = ∅ := by
    have := hGord Finset.univ (by simp)
    simpa using this
  have hGcov : ⋃ i, G i = univ := hGsh.1
  have hFfc : ∀ i, IsFunctionallyClosed ((G i)ᶜ) := fun i => hGfo i
  have hFsub : ∀ i, Bp i ⊆ (G i)ᶜ := fun i x hx hg => hGsh.2 i hg hx
  have hFcov : ⋃ i, (G i)ᶜ = univ := by
    rw [← compl_iInter, hGe, compl_empty]
  have hFe : ⋂ i, (G i)ᶜ = ∅ := by
    rw [← compl_iUnion, hGcov, compl_univ]
  obtain ⟨U, hUsw, hUfo⟩ :=
    exists_swelling_isFunctionallyOpen_of_isFunctionallyClosed (fun i => (G i)ᶜ) hFfc
  have hUe : ⋂ i, U i = ∅ := by
    have h := (hUsw.2 Finset.univ).1 (by simpa using hFe)
    simpa using h
  have hUcov : ⋃ i, U i = univ := by
    refine eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ i, (G i)ᶜ := by
      rw [hFcov]
      exact mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨i, hUsw.1 i hi⟩
  have hAU : ∀ i, A i ⊆ U (Fin.last (n + 1)) := by
    intro i x hx
    have hx' : x ∈ Bp (Fin.last (n + 1)) := by
      rw [hBp_last]
      exact mem_iUnion.2 ⟨i, hx⟩
    exact hUsw.1 _ (hFsub _ hx')
  obtain ⟨U', hU'cs, hU'last⟩ : ∃ U' : Fin (n + 2) → Set X,
      (∀ i : Fin (n + 1), U' (Fin.castSucc i) = U (Fin.castSucc i) ∩ (A i)ᶜ) ∧
      U' (Fin.last (n + 1)) = U (Fin.last (n + 1)) :=
    ⟨Fin.snoc (α := fun _ => Set X) (fun i => U (Fin.castSucc i) ∩ (A i)ᶜ)
      (U (Fin.last (n + 1))), fun i => by simp, by simp⟩
  have hU'fo : ∀ j, IsFunctionallyOpen (U' j) := by
    intro j
    induction j using Fin.lastCases with
    | last => rw [hU'last]; exact hUfo _
    | cast i => rw [hU'cs]; exact ch7_15_fo_inter (hUfo _) (ch7_15_fo_compl (hAB i).1)
  have hU'sub : ∀ j, U' j ⊆ U j := by
    intro j
    induction j using Fin.lastCases with
    | last => simp [hU'last]
    | cast i => rw [hU'cs]; exact inter_subset_left
  have hU'e : ⋂ j, U' j = ∅ := by
    apply Set.eq_empty_iff_forall_notMem.2
    intro x hx
    apply (Set.eq_empty_iff_forall_notMem.1 hUe) x
    exact mem_iInter.2 fun j => hU'sub j (mem_iInter.1 hx j)
  have hU'cov : ⋃ j, U' j = univ := by
    refine eq_univ_of_forall fun x => ?_
    by_cases hxl : x ∈ U (Fin.last (n + 1))
    · exact mem_iUnion.2 ⟨Fin.last (n + 1), by rw [hU'last]; exact hxl⟩
    · have hx : x ∈ ⋃ j, U j := by
        rw [hUcov]
        exact mem_univ x
      obtain ⟨j, hj⟩ := mem_iUnion.1 hx
      induction j using Fin.lastCases with
      | last => exact absurd hj hxl
      | cast i =>
        refine mem_iUnion.2 ⟨Fin.castSucc i, ?_⟩
        rw [hU'cs]
        exact ⟨hj, fun hai => hxl (hAU i hai)⟩
  have hB_sub : ∀ i, B i ⊆ U' (Fin.castSucc i) := by
    intro i x hx
    have hxB : x ∈ Bp (Fin.castSucc i) := by
      rw [hBp_cs]
      exact hx
    rw [hU'cs]
    exact ⟨hUsw.1 (Fin.castSucc i) (hFsub _ hxB),
      fun hai => Set.disjoint_left.1 (hAB i).2.2 hai hx⟩
  obtain ⟨Fp, -, hFpsh, hFpfc, -, -, -⟩ :=
    exists_shrinkings_of_isFunctionallyOpenCover (n + 2) U' ⟨hU'cov, hU'fo⟩
  have hD_fc : ∀ i, IsFunctionallyClosed (Fp (Fin.castSucc i) ∪ B i) :=
    fun i => ch7_15_fc_union (hFpfc _) (hAB i).2.1
  have hCD : ∀ i, (U' (Fin.castSucc i))ᶜ ∩ (Fp (Fin.castSucc i) ∪ B i) = ∅ := by
    intro i
    apply Set.eq_empty_iff_forall_notMem.2
    rintro x ⟨hxC, hxD⟩
    apply hxC
    rcases hxD with h | h
    · exact hFpsh.2 _ h
    · exact hB_sub i h
  choose f hf hf0 hf1 using fun i =>
    ch7_15_urysohn_fc (hU'fo (Fin.castSucc i)) (hD_fc i) (hCD i)
  have hcore := ch7_15_necessity_core B U' Fp f hU'e hFpsh.1 hFpsh.2
    (fun i x hx => hf0 i x hx) (fun i x hx => hf1 i x hx)
  have hAU' : ∀ i, A i ⊆ (U' (Fin.castSucc i))ᶜ := fun i x hx hu => by
    rw [hU'cs] at hu
    exact hu.2 hx
  refine ⟨fun i => f i ⁻¹' {1/2}, fun i => ⟨ch7_15_half_fc (hf i),
    ch7_15_partition_half (hf i) (fun x hx => hf0 i x (hAU' i hx))
      (fun x hx => hf1 i x (Or.inr hx))⟩, hcore⟩

/-- Necessity, normal case: the same argument as `ch7_15_nec_T` with open covers, closed
shrinkings and closed Urysohn data. -/
private theorem ch7_15_nec_N (hX : IsNormalSpace X) (n : ℕ) (hD : DimLE (n : ℤ) X)
    (A B : Fin (n + 1) → Set X)
    (hAB : ∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i)) :
    ∃ L : Fin (n + 1) → Set X,
      (∀ i, IsClosed (L i) ∧ IsPartition (L i) (A i) (B i)) ∧ ⋂ i, L i = ∅ := by
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  obtain ⟨Bp, hBp_cs, hBp_last⟩ : ∃ Bp : Fin (n + 2) → Set X,
      (∀ i, Bp (Fin.castSucc i) = B i) ∧ Bp (Fin.last (n + 1)) = ⋃ j, A j :=
    ⟨Fin.snoc (α := fun _ => Set X) B (⋃ j, A j), fun i => by simp, by simp⟩
  have hBp_cl : ∀ i, IsClosed (Bp i) := by
    intro i
    induction i using Fin.lastCases with
    | last => rw [hBp_last]; exact isClosed_iUnion_of_finite (fun j => (hAB j).1)
    | cast i => rw [hBp_cs]; exact (hAB i).2.1
  have hBp_empty : ⋂ i, Bp i = ∅ := by
    apply Set.eq_empty_iff_forall_notMem.2
    intro x hx
    have hl := Set.mem_iInter.1 hx (Fin.last (n + 1))
    rw [hBp_last] at hl
    obtain ⟨j, hj⟩ := mem_iUnion.1 hl
    have hc := Set.mem_iInter.1 hx (Fin.castSucc j)
    rw [hBp_cs] at hc
    exact Set.disjoint_left.1 (hAB j).2.2 hj hc
  have hV : IsOpenCover (fun i => (Bp i)ᶜ) := by
    refine ⟨?_, fun i => (hBp_cl i).isOpen_compl⟩
    show ⋃ i, (Bp i)ᶜ = univ
    rw [← compl_iInter, hBp_empty, compl_empty]
  have hGall : ∀ (k : ℕ) (U : Fin k → Set X), IsOpenCover U →
      ∃ V : Fin k → Set X, IsShrinking U V ∧ (∀ i, IsOpen (V i)) ∧ OrderLE V (n : ℤ) :=
    ((tfae_dim_le_of_isNormalSpace hX (n : ℤ) (by omega)).out 1 3).1
      ((dim_le_iff X n).2 hD)
  obtain ⟨G, hGsh, hGo, hGord⟩ := hGall (n + 2) _ hV
  have hGe : ⋂ i, G i = ∅ := by
    have := hGord Finset.univ (by simp)
    simpa using this
  have hGcov : ⋃ i, G i = univ := hGsh.1
  have hFcl : ∀ i, IsClosed ((G i)ᶜ) := fun i => (hGo i).isClosed_compl
  have hFsub : ∀ i, Bp i ⊆ (G i)ᶜ := fun i x hx hg => hGsh.2 i hg hx
  have hFcov : ⋃ i, (G i)ᶜ = univ := by
    rw [← compl_iInter, hGe, compl_empty]
  have hFe : ⋂ i, (G i)ᶜ = ∅ := by
    rw [← compl_iUnion, hGcov, compl_univ]
  obtain ⟨U, hUsw, hUfo⟩ :=
    exists_swelling_isFunctionallyOpen_of_isClosed_of_isNormalSpace hX (fun i => (G i)ᶜ) hFcl
  have hUo : ∀ i, IsOpen (U i) := fun i => ch7_15_fo_isOpen (hUfo i)
  have hUe : ⋂ i, U i = ∅ := by
    have h := (hUsw.2 Finset.univ).1 (by simpa using hFe)
    simpa using h
  have hUcov : ⋃ i, U i = univ := by
    refine eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ i, (G i)ᶜ := by
      rw [hFcov]
      exact mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨i, hUsw.1 i hi⟩
  have hAU : ∀ i, A i ⊆ U (Fin.last (n + 1)) := by
    intro i x hx
    have hx' : x ∈ Bp (Fin.last (n + 1)) := by
      rw [hBp_last]
      exact mem_iUnion.2 ⟨i, hx⟩
    exact hUsw.1 _ (hFsub _ hx')
  obtain ⟨U', hU'cs, hU'last⟩ : ∃ U' : Fin (n + 2) → Set X,
      (∀ i : Fin (n + 1), U' (Fin.castSucc i) = U (Fin.castSucc i) ∩ (A i)ᶜ) ∧
      U' (Fin.last (n + 1)) = U (Fin.last (n + 1)) :=
    ⟨Fin.snoc (α := fun _ => Set X) (fun i => U (Fin.castSucc i) ∩ (A i)ᶜ)
      (U (Fin.last (n + 1))), fun i => by simp, by simp⟩
  have hU'o : ∀ j, IsOpen (U' j) := by
    intro j
    induction j using Fin.lastCases with
    | last => rw [hU'last]; exact hUo _
    | cast i => rw [hU'cs]; exact (hUo _).inter (hAB i).1.isOpen_compl
  have hU'sub : ∀ j, U' j ⊆ U j := by
    intro j
    induction j using Fin.lastCases with
    | last => simp [hU'last]
    | cast i => rw [hU'cs]; exact inter_subset_left
  have hU'e : ⋂ j, U' j = ∅ := by
    apply Set.eq_empty_iff_forall_notMem.2
    intro x hx
    apply (Set.eq_empty_iff_forall_notMem.1 hUe) x
    exact mem_iInter.2 fun j => hU'sub j (mem_iInter.1 hx j)
  have hU'cov : ⋃ j, U' j = univ := by
    refine eq_univ_of_forall fun x => ?_
    by_cases hxl : x ∈ U (Fin.last (n + 1))
    · exact mem_iUnion.2 ⟨Fin.last (n + 1), by rw [hU'last]; exact hxl⟩
    · have hx : x ∈ ⋃ j, U j := by
        rw [hUcov]
        exact mem_univ x
      obtain ⟨j, hj⟩ := mem_iUnion.1 hx
      induction j using Fin.lastCases with
      | last => exact absurd hj hxl
      | cast i =>
        refine mem_iUnion.2 ⟨Fin.castSucc i, ?_⟩
        rw [hU'cs]
        exact ⟨hj, fun hai => hxl (hAU i hai)⟩
  have hB_sub : ∀ i, B i ⊆ U' (Fin.castSucc i) := by
    intro i x hx
    have hxB : x ∈ Bp (Fin.castSucc i) := by
      rw [hBp_cs]
      exact hx
    rw [hU'cs]
    exact ⟨hUsw.1 (Fin.castSucc i) (hFsub _ hxB),
      fun hai => Set.disjoint_left.1 (hAB i).2.2 hai hx⟩
  obtain ⟨Fp, -, hFpsh, hFpfc, -, -, -⟩ :=
    exists_shrinkings_of_isOpenCover_of_isNormalSpace hX (n + 2) U' ⟨hU'cov, hU'o⟩
  have hD_cl : ∀ i, IsClosed (Fp (Fin.castSucc i) ∪ B i) :=
    fun i => (ch7_15_fc_isClosed (hFpfc _)).union (hAB i).2.1
  have hCD : ∀ i, (U' (Fin.castSucc i))ᶜ ∩ (Fp (Fin.castSucc i) ∪ B i) = ∅ := by
    intro i
    apply Set.eq_empty_iff_forall_notMem.2
    rintro x ⟨hxC, hxD⟩
    apply hxC
    rcases hxD with h | h
    · exact hFpsh.2 _ h
    · exact hB_sub i h
  choose f hf hf0 hf1 using fun i =>
    ch7_15_urysohn_closed (hU'o (Fin.castSucc i)).isClosed_compl (hD_cl i) (hCD i)
  have hcore := ch7_15_necessity_core B U' Fp f hU'e hFpsh.1 hFpsh.2
    (fun i x hx => hf0 i x hx) (fun i x hx => hf1 i x hx)
  have hAU' : ∀ i, A i ⊆ (U' (Fin.castSucc i))ᶜ := fun i x hx hu => by
    rw [hU'cs] at hu
    exact hu.2 hx
  refine ⟨fun i => f i ⁻¹' {1/2}, fun i => ⟨isClosed_singleton.preimage (hf i),
    ch7_15_partition_half (hf i) (fun x hx => hf0 i x (hAU' i hx))
      (fun x hx => hf1 i x (Or.inr hx))⟩, hcore⟩

/-- Sufficiency, Tychonoff case: the partition property gives, for a functionally open cover
`U` of `n+2` members, the functionally open shrinking `W` with empty total intersection. -/
private theorem ch7_15_suf_T (hX : IsTychonoff X) (n : ℕ)
    (hP : ∀ A B : Fin (n + 1) → Set X,
      (∀ i, IsFunctionallyClosed (A i) ∧ IsFunctionallyClosed (B i) ∧ Disjoint (A i) (B i)) →
        ∃ L : Fin (n + 1) → Set X,
          (∀ i, IsFunctionallyClosed (L i) ∧ IsPartition (L i) (A i) (B i)) ∧ ⋂ i, L i = ∅) :
    DimLE (n : ℤ) X := by
  refine (dim_le_iff X n).1 (dim_le_of_forall_functionallyOpen_shrinking_iInter_eq_empty hX n ?_)
  intro U hU
  obtain ⟨F, -, hFsh, hFfc, -, -, -⟩ :=
    exists_shrinkings_of_isFunctionallyOpenCover (n + 2) U hU
  obtain ⟨L, hLp, hLe⟩ := hP (fun i => (U (Fin.castSucc i))ᶜ) (fun i => F (Fin.castSucc i))
    (fun i => ⟨hU.2 _, hFfc _, Set.disjoint_left.2 fun x hxU hxF => hxU (hFsh.2 _ hxF)⟩)
  choose P Q hPo hQo hAP hBQ hPQ hLc using fun i => (hLp i).2.exists_open
  have hfo : ∀ i, IsFunctionallyOpen (P i) ∧ IsFunctionallyOpen (Q i) := fun i =>
    isFunctionallyOpen_of_functionallyClosed_partition (hLp i).1 (hLp i).2 (P i) (Q i)
      (hPo i) (hQo i) (hAP i) (hBQ i) (hPQ i) (hLc i)
  obtain ⟨W, hWc, hWl, hWcov, hWsh, hWe⟩ :=
    ch7_15_sufficiency_core U F hFsh.1 hFsh.2 P Q L hPQ hLc hAP hBQ hLe
  refine ⟨W, ⟨hWcov, ?_⟩, hWsh, hWe⟩
  intro j
  induction j using Fin.lastCases with
  | last => rw [hWl]; exact ch7_15_fo_inter (hU.2 _) (ch7_15_fo_iUnion P (fun i => (hfo i).1))
  | cast i => rw [hWc]; exact (hfo i).2

/-- Sufficiency, normal case: the closed partition property gives the open shrinking. -/
private theorem ch7_15_suf_N (hX : IsNormalSpace X) (n : ℕ)
    (hP : ∀ A B : Fin (n + 1) → Set X,
      (∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i)) →
        ∃ L : Fin (n + 1) → Set X,
          (∀ i, IsClosed (L i) ∧ IsPartition (L i) (A i) (B i)) ∧ ⋂ i, L i = ∅) :
    DimLE (n : ℤ) X := by
  refine (dim_le_iff X n).1 (dim_le_of_forall_open_shrinking_iInter_eq_empty hX n ?_)
  intro U hU
  obtain ⟨F, -, hFsh, hFfc, -, -, -⟩ :=
    exists_shrinkings_of_isOpenCover_of_isNormalSpace hX (n + 2) U hU
  obtain ⟨L, hLp, hLe⟩ := hP (fun i => (U (Fin.castSucc i))ᶜ) (fun i => F (Fin.castSucc i))
    (fun i => ⟨(hU.2 _).isClosed_compl, ch7_15_fc_isClosed (hFfc _),
      Set.disjoint_left.2 fun x hxU hxF => hxU (hFsh.2 _ hxF)⟩)
  choose P Q hPo hQo hAP hBQ hPQ hLc using fun i => (hLp i).2.exists_open
  obtain ⟨W, hWc, hWl, hWcov, hWsh, hWe⟩ :=
    ch7_15_sufficiency_core U F hFsh.1 hFsh.2 P Q L hPQ hLc hAP hBQ hLe
  refine ⟨W, ⟨hWcov, ?_⟩, hWsh, hWe⟩
  intro j
  induction j using Fin.lastCases with
  | last => rw [hWl]; exact (hU.2 _).inter (isOpen_iUnion (fun i => hPo i))
  | cast i => rw [hWc]; exact hQo i

end Helpers

/-- Engelking 7.2.15. For a Tychonoff space `X` and a natural number `n`, covering dimension at most `n` is equivalent
to the following partition property: for every family of `n + 1` pairs of disjoint functionally closed sets, there are
functionally closed partitions `L i` between the `i`-th pair whose intersection is empty. -/
theorem dimLE_iff_functionallyClosed_partition_of_isTychonoff {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (n : ℕ) :
    DimLE (n : ℤ) X ↔
      ∀ A B : Fin (n + 1) → Set X,
        (∀ i, IsFunctionallyClosed (A i) ∧ IsFunctionallyClosed (B i) ∧ Disjoint (A i) (B i)) →
        ∃ L : Fin (n + 1) → Set X,
          (∀ i, IsFunctionallyClosed (L i) ∧ IsPartition (L i) (A i) (B i)) ∧ ⋂ i, L i = ∅ :=
  ⟨fun hD A B hAB => ch7_15_nec_T hX n hD A B hAB, fun hP => ch7_15_suf_T hX n hP⟩

/-- Engelking 7.2.15. For a normal space `X` and a natural number `n`, covering dimension at most `n` is equivalent
to the closed version of the partition property: for every family of `n + 1` pairs of disjoint closed sets, there are
closed partitions `L i` between the `i`-th pair whose intersection is empty. -/
theorem dimLE_iff_closed_partition_of_isNormalSpace {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (n : ℕ) :
    DimLE (n : ℤ) X ↔
      ∀ A B : Fin (n + 1) → Set X,
        (∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i)) →
        ∃ L : Fin (n + 1) → Set X,
          (∀ i, IsClosed (L i) ∧ IsPartition (L i) (A i) (B i)) ∧ ⋂ i, L i = ∅ :=
  ⟨fun hD A B hAB => ch7_15_nec_N hX n hD A B hAB, fun hP => ch7_15_suf_N hX n hP⟩

end Engelking

end I7_2_15

section I7_3_1

open Set Topology
namespace Engelking

universe u

/-! ### Helpers on metrics -/

private theorem p731_rho_self {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x : X) :
    ρ x x = 0 :=
  hρ.1.1.1 x

private theorem p731_rho_symm {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x y : X) :
    ρ x y = ρ y x :=
  hρ.1.1.2.2.1 x y

private theorem p731_rho_tri {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x y z : X) :
    ρ x z ≤ ρ x y + ρ y z :=
  hρ.1.1.2.2.2 x y z

private theorem p731_isOpen_ball {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (x : X) (r : ℝ) : IsOpen {y | ρ x y < r} := by
  rw [← hρ.2, isOpen_metricTopology_iff]
  intro z hz
  have hz2 : ρ x z < r := hz
  refine ⟨r - ρ x z, by linarith, fun y hy => ?_⟩
  show ρ x y < r
  have h1 := p731_rho_tri hρ x z y
  linarith

private theorem p731_isOpen_gt {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (x : X) (r : ℝ) : IsOpen {y | r < ρ x y} := by
  rw [← hρ.2, isOpen_metricTopology_iff]
  intro z hz
  have hz2 : r < ρ x z := hz
  refine ⟨ρ x z - r, by linarith, fun y hy => ?_⟩
  show r < ρ x y
  have h1 := p731_rho_tri hρ x y z
  have h2 := p731_rho_symm hρ z y
  linarith

private theorem p731_isClosed_le {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (x : X) (r : ℝ) : IsClosed {y | ρ x y ≤ r} := by
  rw [← isOpen_compl_iff]
  have h : {y | ρ x y ≤ r}ᶜ = {y | r < ρ x y} := by ext y; simp
  rw [h]
  exact p731_isOpen_gt hρ x r

private theorem p731_exists_ball {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ r : ℝ, 0 < r ∧ ∀ y, ρ x y < r → y ∈ U := by
  rw [← hρ.2, isOpen_metricTopology_iff] at hU
  obtain ⟨r, hr, h⟩ := hU x hx
  exact ⟨r, hr, h⟩

private theorem p731_isNormal {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) :
    IsNormalSpace X := by
  have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  exact isNormalSpace_iff_t4Space.2 inferInstance

private theorem p731_isOpen_of_funOpen {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 h
  exact isOpen_compl_singleton.preimage hg

/-! ### Shrinking of locally finite covers of dimension `≤ n` (from 7.2.2) -/

private theorem p731_shrink {X : Type u} [TopologicalSpace X] {S : Type u}
    (hX : IsNormalSpace X) (n : ℕ) (hdim : dim X ≤ ((n : ℤ) : WithTop ℤ))
    (U : S → Set X) (hU : IsOpenCover U) (hlf : LocallyFiniteFamily U) :
    ∃ V : S → Set X, IsOpenShrinking U V ∧ OrderLE V (n : ℤ) := by
  classical
  have hfin : ∀ x : X, {s : S | x ∈ U s}.Finite := by
    intro x
    obtain ⟨N, hN, hfinN⟩ := hlf x
    exact hfinN.subset fun s hs => ⟨x, hN.2, hs⟩
  let F : Finset S → Set X := fun T =>
    (⋂ s ∈ T, closure (U s)) ∩ ⋂ (s : S) (_ : s ∉ T), (U s)ᶜ
  have hFc : ∀ T, IsClosed (F T) := by
    intro T
    refine IsClosed.inter (isClosed_biInter fun s _ => isClosed_closure) ?_
    exact isClosed_iInter fun s => isClosed_iInter fun _ => (hU.2 s).isClosed_compl
  have hFcov : IsClosedCover F := by
    refine ⟨eq_univ_of_forall fun x => ?_, hFc⟩
    refine mem_iUnion.2 ⟨(hfin x).toFinset, ⟨?_, ?_⟩⟩
    · exact mem_iInter₂.2 fun s hs => subset_closure ((hfin x).mem_toFinset.1 hs)
    · exact mem_iInter₂.2 fun s hs hx => hs ((hfin x).mem_toFinset.2 hx)
  have hFdim : ∀ T, dim ↥(F T) ≤ ((n : ℤ) : WithTop ℤ) := fun T =>
    (dim_closedSubspace_le_dim_of_isNormalSpace hX (F T) (hFc T)).trans hdim
  have hFmeet : ∀ T, {s : S | (F T ∩ U s).Nonempty}.Finite := by
    intro T
    refine T.finite_toSet.subset fun s hs => ?_
    obtain ⟨y, hyF, hyU⟩ := hs
    by_contra hsT
    exact (mem_iInter₂.1 hyF.2 s hsT) hyU
  have hFlf : LocallyFiniteFamily F := by
    intro x
    obtain ⟨N, hN, hfinN⟩ := hlf x
    refine ⟨N, hN, ?_⟩
    refine (hfinN.toFinset.powerset.finite_toSet).subset fun T hT => ?_
    obtain ⟨y, hyN, hyF⟩ := hT
    show T ∈ hfinN.toFinset.powerset
    rw [Finset.mem_powerset]
    intro s hs
    exact hfinN.mem_toFinset.2 (mem_closure_iff.1 (mem_iInter₂.1 hyF.1 s hs) N hN.1 hyN)
  exact exists_isOpenShrinking_orderLE_of_locallyFinite_closed_cover hX U hU F hFcov hFlf n
    hFdim hFmeet

/-! ### Functionally open shrinkings of finite open covers of normal spaces -/

private theorem p731_funOpen_shrink {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    {ι : Type*} [Finite ι] (V : ι → Set X) (hVo : ∀ j, IsOpen (V j))
    (hVc : ⋃ j, V j = univ) :
    ∃ W : ι → Set X, (∀ j, IsFunctionallyOpen (W j)) ∧ (∀ j, W j ⊆ V j) ∧ ⋃ j, W j = univ := by
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  obtain ⟨v, hvcov, _, hvV⟩ := exists_subset_iUnion_closure_subset isClosed_univ hVo
    (fun x _ => Set.toFinite _) (by rw [hVc])
  have hfun : ∀ j, ∃ f : C(X, ℝ), EqOn f 0 (V j)ᶜ ∧ EqOn f 1 (closure (v j)) ∧
      ∀ x, f x ∈ Set.Icc (0:ℝ) 1 := fun j =>
    exists_continuous_zero_one_of_isClosed (hVo j).isClosed_compl isClosed_closure
      (Set.disjoint_left.2 fun x hx hx' => hx (hvV j hx'))
  choose f hf0 hf1 _ using hfun
  refine ⟨fun j => (f j : X → ℝ) ⁻¹' ({0}ᶜ : Set ℝ), fun j =>
    isFunctionallyOpen_iff_exists_real.2 ⟨f j, (f j).continuous, rfl⟩, ?_, ?_⟩
  · intro j x hx
    by_contra hxV
    exact (show f j x ≠ 0 from hx) (by simpa using hf0 j hxV)
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hvcov (mem_univ x))
    refine mem_iUnion.2 ⟨j, ?_⟩
    show f j x ≠ 0
    simp [hf1 j (subset_closure hj)]

/-! ### Order and choice helpers -/

private theorem p731_orderLE_mono {X : Type u} [TopologicalSpace X] {ι : Type*}
    {A B : ι → Set X} {n : ℤ} (hBA : ∀ j, B j ⊆ A j) (hA : OrderLE A n) : OrderLE B n := by
  intro F hF
  apply Set.eq_empty_of_subset_empty
  rw [← hA F hF]
  exact Set.iInter₂_mono fun j _ => hBA j

private theorem p731_choose_congr {X : Type u} {ι : Type*} (H : ι → Set X) {V V' : Set X}
    (h : ∃ j, V ⊆ H j) (h' : ∃ j, V' ⊆ H j) (e : V = V') :
    Classical.choose h = Classical.choose h' := by
  subst e
  rfl

private theorem p731_inter_empty_of_ordSet {X : Type u} {𝒜 : Set (Set X)} {n : ℕ}
    (h : ordSet 𝒜 ≤ ((n : ℤ) : WithTop ℤ)) (G : Finset (Set X)) (hG : ∀ A ∈ G, A ∈ 𝒜)
    (hc : n + 2 ≤ G.card) : ⋂ A ∈ G, A = ∅ := by
  classical
  have hO : OrderLE (fun U : 𝒜 => (U : Set X)) (n : ℤ) := (ord_le_iff _ n).1 h
  have hF : (G.subtype (· ∈ 𝒜)).card = G.card := by
    rw [Finset.card_subtype, Finset.filter_true_of_mem hG]
  have hE := hO (G.subtype (· ∈ 𝒜)) (by rw [hF]; exact_mod_cast hc)
  refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
  apply Set.eq_empty_iff_forall_notMem.1 hE y
  rw [Set.mem_iInter₂] at hy ⊢
  intro s hs
  exact hy s.1 (Finset.mem_subtype.1 hs)

/-! ### Iterated parent maps -/

private def p731_ancF {X : Type u} (par : ℕ → Set X → Set X) (i : ℕ) : ℕ → Set X → Set X
  | 0 => fun A => A
  | d + 1 => fun A => p731_ancF par i d (par (i + d) A)

private def p731_anc {X : Type u} (par : ℕ → Set X → Set X) (i k : ℕ) (A : Set X) : Set X :=
  p731_ancF par i (k - i) A

private theorem p731_ancF_mem {X : Type u} {W : ℕ → Set (Set X)} {par : ℕ → Set X → Set X}
    (hpar : ∀ k (A : Set X), A ∈ W (k + 1) → par k A ∈ W k ∧ A ⊆ par k A) (i : ℕ) :
    ∀ (d : ℕ) (A : Set X), A ∈ W (i + d) → p731_ancF par i d A ∈ W i ∧ A ⊆ p731_ancF par i d A
  | 0, A, hA => ⟨hA, subset_rfl⟩
  | d + 1, A, hA => by
    obtain ⟨h1, h2⟩ := hpar (i + d) A hA
    obtain ⟨h3, h4⟩ := p731_ancF_mem hpar i d (par (i + d) A) h1
    exact ⟨h3, h2.trans h4⟩

private theorem p731_ancF_add {X : Type u} (par : ℕ → Set X → Set X) (i d : ℕ) :
    ∀ (e : ℕ) (A : Set X), p731_ancF par i (d + e) A = p731_ancF par i d (p731_ancF par (i + d) e A)
  | 0, A => rfl
  | e + 1, A => by
    have ih := p731_ancF_add par i d e (par (i + (d + e)) A)
    have hidx : i + (d + e) = i + d + e := by omega
    show p731_ancF par i (d + e) (par (i + (d + e)) A) =
      p731_ancF par i d (p731_ancF par (i + d) e (par (i + d + e) A))
    rw [ih, hidx]

private theorem p731_anc_mem {X : Type u} {W : ℕ → Set (Set X)} {par : ℕ → Set X → Set X}
    (hpar : ∀ k (A : Set X), A ∈ W (k + 1) → par k A ∈ W k ∧ A ⊆ par k A) {i k : ℕ} (hik : i ≤ k)
    {A : Set X} (hA : A ∈ W k) : p731_anc par i k A ∈ W i ∧ A ⊆ p731_anc par i k A := by
  have h : i + (k - i) = k := by omega
  unfold p731_anc
  exact p731_ancF_mem hpar i (k - i) A (by rw [h]; exact hA)

private theorem p731_anc_self {X : Type u} (par : ℕ → Set X → Set X) (k : ℕ) (A : Set X) :
    p731_anc par k k A = A := by
  unfold p731_anc
  rw [Nat.sub_self]
  rfl

private theorem p731_anc_comp {X : Type u} (par : ℕ → Set X → Set X) {i m k : ℕ}
    (him : i ≤ m) (hmk : m ≤ k) (A : Set X) :
    p731_anc par i k A = p731_anc par i m (p731_anc par m k A) := by
  unfold p731_anc
  have h1 : k - i = (m - i) + (k - m) := by omega
  have h2 : i + (m - i) = m := by omega
  rw [h1, p731_ancF_add, h2]

/-! ### Stars, the sets `X_k`, levels and the families `𝒱_i` -/

private def p731_starW {X : Type u} (W : ℕ → Set (Set X)) (k : ℕ) (A : Set X) : Set X :=
  ⋃₀ {B | B ∈ W k ∧ (B ∩ A).Nonempty}

private def p731_Xs {X : Type u} {ι : Type*} (W : ℕ → Set (Set X)) (H : ι → Set X) (k : ℕ) :
    Set X :=
  ⋃₀ {A | A ∈ W k ∧ ∃ j, p731_starW W k A ⊆ H j}

private noncomputable def p731_lvl {X : Type u} {ι : Type*} (W : ℕ → Set (Set X)) (H : ι → Set X)
    (par : ℕ → Set X → Set X) (k : ℕ) (A : Set X) : ℕ :=
  sInf {i | i ≤ k ∧ (p731_anc par i k A ∩ p731_Xs W H i).Nonempty}

private def p731_Vset {X : Type u} {ι : Type*} (W : ℕ → Set (Set X)) (H : ι → Set X) (i : ℕ)
    (V : Set X) : Prop :=
  V ∈ W i ∧ (V ∩ p731_Xs W H i).Nonempty ∧ ∀ m < i, V ∩ p731_Xs W H m = ∅

private def p731_Vstar {X : Type u} {ι : Type*} (W : ℕ → Set (Set X)) (H : ι → Set X)
    (par : ℕ → Set X → Set X) (i : ℕ) (V : Set X) : Set X :=
  ⋃ (k : ℕ) (A : Set X) (_ : i ≤ k ∧ A ∈ W k ∧ (A ∩ p731_Xs W H k).Nonempty ∧
      p731_lvl W H par k A = i ∧ p731_anc par i k A = V), A ∩ p731_Xs W H k

private def p731_Vfam {X : Type u} {ι : Type*} (W : ℕ → Set (Set X)) (H : ι → Set X)
    (par : ℕ → Set X → Set X) (j : ι) : Set X :=
  ⋃ (i : ℕ) (V : Set X) (_ : p731_Vset W H i V ∧ ∃ h : (∃ j', V ⊆ H j'), Classical.choose h = j),
    p731_Vstar W H par i V

private theorem p731_isOpen_Xs {X : Type u} [TopologicalSpace X] {ι : Type*}
    {W : ℕ → Set (Set X)} (hopen : ∀ k, ∀ A ∈ W k, IsOpen A) (H : ι → Set X) (k : ℕ) :
    IsOpen (p731_Xs W H k) := by
  unfold p731_Xs
  apply isOpen_sUnion
  rintro A ⟨hA, _⟩
  exact hopen k A hA

private theorem p731_lvl_mem {X : Type u} {ι : Type*} {W : ℕ → Set (Set X)} {H : ι → Set X}
    {par : ℕ → Set X → Set X} {k : ℕ} {A : Set X} (hne : (A ∩ p731_Xs W H k).Nonempty) :
    p731_lvl W H par k A ≤ k ∧
      (p731_anc par (p731_lvl W H par k A) k A ∩ p731_Xs W H (p731_lvl W H par k A)).Nonempty := by
  have hS : ({i | i ≤ k ∧ (p731_anc par i k A ∩ p731_Xs W H i).Nonempty} : Set ℕ).Nonempty := by
    refine ⟨k, le_rfl, ?_⟩
    rw [p731_anc_self]
    exact hne
  exact Nat.sInf_mem hS

private theorem p731_lvl_empty {X : Type u} {ι : Type*} {W : ℕ → Set (Set X)} {H : ι → Set X}
    {par : ℕ → Set X → Set X} {k : ℕ} {A : Set X} (hlk : p731_lvl W H par k A ≤ k) (m : ℕ)
    (hm : m < p731_lvl W H par k A) : p731_anc par m k A ∩ p731_Xs W H m = ∅ := by
  rw [← Set.not_nonempty_iff_eq_empty]
  intro hne
  have hm' : m < sInf {i | i ≤ k ∧ (p731_anc par i k A ∩ p731_Xs W H i).Nonempty} := hm
  have hnot := Nat.notMem_of_lt_sInf hm'
  exact hnot ⟨by omega, hne⟩

private theorem p731_Vset_lvl {X : Type u} [TopologicalSpace X] {ι : Type*}
    {W : ℕ → Set (Set X)} {H : ι → Set X} {par : ℕ → Set X → Set X}
    (hpar : ∀ k (A : Set X), A ∈ W (k + 1) → par k A ∈ W k ∧ A ⊆ par k A) {k : ℕ} {A : Set X}
    (hA : A ∈ W k) (hne : (A ∩ p731_Xs W H k).Nonempty) :
    p731_Vset W H (p731_lvl W H par k A) (p731_anc par (p731_lvl W H par k A) k A) := by
  obtain ⟨hlk, hLne⟩ := p731_lvl_mem (par := par) hne
  have hVW := (p731_anc_mem hpar hlk hA).1
  refine ⟨hVW, hLne, fun m hm => ?_⟩
  have e : p731_anc par m k A = p731_anc par m (p731_lvl W H par k A)
      (p731_anc par (p731_lvl W H par k A) k A) := p731_anc_comp par hm.le hlk A
  have hsub : p731_anc par (p731_lvl W H par k A) k A ⊆ p731_anc par m k A := by
    rw [e]
    exact (p731_anc_mem hpar hm.le hVW).2
  refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
  exact (Set.eq_empty_iff_forall_notMem.1 (p731_lvl_empty (par := par) hlk m hm)) y
    ⟨hsub hy.1, hy.2⟩

private theorem p731_exists_subset_of_Vset {X : Type u} [TopologicalSpace X] {ι : Type*}
    {W : ℕ → Set (Set X)} {H : ι → Set X} {i : ℕ} {V : Set X}
    (hV : p731_Vset W H i V) : ∃ j, V ⊆ H j := by
  obtain ⟨hVW, ⟨y, hyV, hyX⟩, _⟩ := hV
  unfold p731_Xs at hyX
  obtain ⟨B, ⟨_, j, hj⟩, hyB⟩ := hyX
  exact ⟨j, fun z hz => hj (mem_sUnion.2 ⟨V, ⟨hVW, y, hyV, hyB⟩, hz⟩)⟩

private theorem p731_Vstar_subset {X : Type u} [TopologicalSpace X] {ι : Type*}
    {W : ℕ → Set (Set X)} {H : ι → Set X} {par : ℕ → Set X → Set X}
    (hpar : ∀ k (A : Set X), A ∈ W (k + 1) → par k A ∈ W k ∧ A ⊆ par k A) (i : ℕ) (V : Set X) :
    p731_Vstar W H par i V ⊆ V := by
  intro x hx
  unfold p731_Vstar at hx
  obtain ⟨k, hx⟩ := mem_iUnion.1 hx
  obtain ⟨A, hx⟩ := mem_iUnion.1 hx
  obtain ⟨⟨hik, hAW, _, _, heq⟩, hx⟩ := mem_iUnion.1 hx
  rw [← heq]
  exact (p731_anc_mem hpar hik hAW).2 hx.1

/-! ### The cover `{X_k}` -/

private theorem p731_exists_mem_Xs {X : Type u} [TopologicalSpace X] {ι : Type*} {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) {W : ℕ → Set (Set X)} (H : ι → Set X) (hH : ∀ j, IsOpen (H j))
    (hHc : ⋃ j, H j = univ) (hcov : ∀ k, ⋃₀ W k = univ)
    (hsmall : ∀ k, ∀ A ∈ W k, ∀ x ∈ A, ∀ y ∈ A, ρ x y < 1 / ((k : ℝ) + 1)) (x : X) :
    ∃ k, x ∈ p731_Xs W H k := by
  have hxH : x ∈ ⋃ j, H j := by rw [hHc]; exact mem_univ x
  obtain ⟨j, hxj⟩ := mem_iUnion.1 hxH
  obtain ⟨r, hr, hball⟩ := p731_exists_ball hρ (hH j) hxj
  obtain ⟨k, hk⟩ := exists_nat_gt (2 / r)
  refine ⟨k, ?_⟩
  have hkpos : (0:ℝ) < (k : ℝ) + 1 := by positivity
  have hsm2 : 2 * (1 / ((k : ℝ) + 1)) < r := by
    rw [mul_one_div, div_lt_iff₀ hkpos]
    rw [div_lt_iff₀ hr] at hk
    nlinarith
  have hxW : x ∈ ⋃₀ W k := by rw [hcov k]; exact mem_univ x
  obtain ⟨A, hA, hxA⟩ := hxW
  unfold p731_Xs
  refine mem_sUnion.2 ⟨A, ⟨hA, j, ?_⟩, hxA⟩
  intro y hy
  apply hball y
  unfold p731_starW at hy
  obtain ⟨B, ⟨hB, z, hzB, hzA⟩, hyB⟩ := hy
  have h1 := hsmall k A hA x hxA z hzA
  have h2 := hsmall k B hB z hzB y hyB
  have h3 := p731_rho_tri hρ x z y
  linarith

/-! ### The core construction (the book's argument for (iii) implies (i)) -/

private theorem p731_core {X : Type u} [TopologicalSpace X] {ι : Type*} {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (n : ℕ) (W : ℕ → Set (Set X)) (par : ℕ → Set X → Set X)
    (hopen : ∀ k, ∀ A ∈ W k, IsOpen A) (hcov : ∀ k, ⋃₀ W k = univ)
    (hord : ∀ k (G : Finset (Set X)), (∀ A ∈ G, A ∈ W k) → n + 2 ≤ G.card → ⋂ A ∈ G, A = ∅)
    (hsmall : ∀ k, ∀ A ∈ W k, ∀ x ∈ A, ∀ y ∈ A, ρ x y < 1 / ((k : ℝ) + 1))
    (hpar : ∀ k (A : Set X), A ∈ W (k + 1) → par k A ∈ W k ∧ A ⊆ par k A)
    (H : ι → Set X) (hH : ∀ j, IsOpen (H j)) (hHc : ⋃ j, H j = univ) :
    ∃ V : ι → Set X, (∀ j, IsOpen (V j)) ∧ (∀ j, V j ⊆ H j) ∧ ⋃ j, V j = univ ∧
      OrderLE V (n : ℤ) := by
  classical
  refine ⟨p731_Vfam W H par, ?_, ?_, ?_, ?_⟩
  · intro j
    unfold p731_Vfam
    refine isOpen_iUnion fun i => isOpen_iUnion fun V => isOpen_iUnion fun _ => ?_
    unfold p731_Vstar
    refine isOpen_iUnion fun k => isOpen_iUnion fun A => isOpen_iUnion fun hA => ?_
    exact (hopen k A hA.2.1).inter (p731_isOpen_Xs hopen H k)
  · intro j x hx
    unfold p731_Vfam at hx
    obtain ⟨i, hx⟩ := mem_iUnion.1 hx
    obtain ⟨V, hx⟩ := mem_iUnion.1 hx
    obtain ⟨hcond, hx⟩ := mem_iUnion.1 hx
    obtain ⟨h, hh⟩ := hcond.2
    have hVH : V ⊆ H j := by
      have := Classical.choose_spec h
      rwa [hh] at this
    exact hVH (p731_Vstar_subset hpar i V hx)
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨k, hxk⟩ := p731_exists_mem_Xs hρ H hH hHc hcov hsmall x
    have hxk' := hxk
    unfold p731_Xs at hxk'
    obtain ⟨A, ⟨hA, _⟩, hxA⟩ := hxk'
    have hne : (A ∩ p731_Xs W H k).Nonempty := ⟨x, hxA, hxk⟩
    obtain ⟨hlk, _⟩ := p731_lvl_mem (par := par) hne
    have hVs := p731_Vset_lvl hpar hA hne
    obtain hex : ∃ j, p731_anc par (p731_lvl W H par k A) k A ⊆ H j :=
      p731_exists_subset_of_Vset hVs
    refine mem_iUnion.2 ⟨Classical.choose hex, ?_⟩
    unfold p731_Vfam
    refine mem_iUnion.2 ⟨p731_lvl W H par k A, mem_iUnion.2 ⟨p731_anc par (p731_lvl W H par k A) k A,
      mem_iUnion.2 ⟨⟨hVs, hex, rfl⟩, ?_⟩⟩⟩
    unfold p731_Vstar
    exact mem_iUnion.2 ⟨k, mem_iUnion.2 ⟨A, mem_iUnion.2 ⟨⟨hlk, hA, hne, rfl, rfl⟩, ⟨hxA, hxk⟩⟩⟩⟩
  · intro F hF
    have hF' : n + 2 ≤ F.card := by omega
    refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    have hdat : ∀ j ∈ F, ∃ i k A, i ≤ k ∧ A ∈ W k ∧ (A ∩ p731_Xs W H k).Nonempty ∧
        p731_lvl W H par k A = i ∧ x ∈ A ∩ p731_Xs W H k ∧
        ∃ h : (∃ j', p731_anc par i k A ⊆ H j'), Classical.choose h = j := by
      intro j hj
      have hxj := mem_iInter₂.1 hx j hj
      unfold p731_Vfam at hxj
      obtain ⟨i, hxj⟩ := mem_iUnion.1 hxj
      obtain ⟨V, hxj⟩ := mem_iUnion.1 hxj
      obtain ⟨⟨_, hlab⟩, hxj⟩ := mem_iUnion.1 hxj
      unfold p731_Vstar at hxj
      obtain ⟨k, hxj⟩ := mem_iUnion.1 hxj
      obtain ⟨A, hxj⟩ := mem_iUnion.1 hxj
      obtain ⟨⟨hik, hAW, hne, hlvl, hV⟩, hxA⟩ := mem_iUnion.1 hxj
      subst hV
      exact ⟨i, k, A, hik, hAW, hne, hlvl, hxA, hlab⟩
    choose! Ii Kk Aa hIK hAW hAne hlvl hxA hlab using hdat
    obtain ⟨k0, hk0, hk0min⟩ : ∃ k0, x ∈ p731_Xs W H k0 ∧ ∀ m < k0, x ∉ p731_Xs W H m :=
      ⟨Nat.find (p731_exists_mem_Xs hρ H hH hHc hcov hsmall x),
        Nat.find_spec (p731_exists_mem_Xs hρ H hH hHc hcov hsmall x),
        fun m hm => Nat.find_min _ hm⟩
    have hKk0 : ∀ j ∈ F, k0 ≤ Kk j := fun j hj => by
      by_contra h
      exact hk0min (Kk j) (not_le.1 h) (hxA j hj).2
    have hIk0 : ∀ j ∈ F, Ii j ≤ k0 := fun j hj => by
      by_contra h
      have hlt : k0 < Ii j := not_le.1 h
      have hle : p731_lvl W H par (Kk j) (Aa j) ≤ Kk j := by
        rw [hlvl j hj]; exact hIK j hj
      have hemp := p731_lvl_empty (par := par) hle k0 (by rw [hlvl j hj]; exact hlt)
      exact (Set.eq_empty_iff_forall_notMem.1 hemp) x
        ⟨(p731_anc_mem hpar (hKk0 j hj) (hAW j hj)).2 (hxA j hj).1, hk0⟩
    have hBW : ∀ j ∈ F, p731_anc par k0 (Kk j) (Aa j) ∈ W k0 := fun j hj =>
      (p731_anc_mem hpar (hKk0 j hj) (hAW j hj)).1
    have hxB : ∀ j ∈ F, x ∈ p731_anc par k0 (Kk j) (Aa j) := fun j hj =>
      (p731_anc_mem hpar (hKk0 j hj) (hAW j hj)).2 (hxA j hj).1
    have hkey : ∀ j ∈ F, p731_lvl W H par k0 (p731_anc par k0 (Kk j) (Aa j)) = Ii j := by
      intro j hj
      have hne1 := (p731_lvl_mem (par := par) (hAne j hj)).2
      rw [hlvl j hj] at hne1
      have ha : p731_lvl W H par k0 (p731_anc par k0 (Kk j) (Aa j)) ≤ Ii j :=
        Nat.sInf_le ⟨hIk0 j hj, by
          rw [← p731_anc_comp par (hIk0 j hj) (hKk0 j hj) (Aa j)]
          exact hne1⟩
      have hLne := (p731_lvl_mem (par := par) (⟨x, hxB j hj, hk0⟩ :
        (p731_anc par k0 (Kk j) (Aa j) ∩ p731_Xs W H k0).Nonempty)).2
      have hLk0 := (p731_lvl_mem (par := par) (⟨x, hxB j hj, hk0⟩ :
        (p731_anc par k0 (Kk j) (Aa j) ∩ p731_Xs W H k0).Nonempty)).1
      have hb : Ii j ≤ p731_lvl W H par k0 (p731_anc par k0 (Kk j) (Aa j)) := by
        have h2 : p731_lvl W H par (Kk j) (Aa j) ≤
            p731_lvl W H par k0 (p731_anc par k0 (Kk j) (Aa j)) := by
          apply Nat.sInf_le
          refine ⟨le_trans hLk0 (hKk0 j hj), ?_⟩
          rw [p731_anc_comp par hLk0 (hKk0 j hj) (Aa j)]
          exact hLne
        rw [hlvl j hj] at h2
        exact h2
      exact le_antisymm ha hb
    have hinj : Set.InjOn (fun j => p731_anc par k0 (Kk j) (Aa j)) (F : Set ι) := by
      intro j hj j' hj' hBeq
      have hBeq' : p731_anc par k0 (Kk j) (Aa j) = p731_anc par k0 (Kk j') (Aa j') := hBeq
      have hI : Ii j = Ii j' := by
        calc Ii j = p731_lvl W H par k0 (p731_anc par k0 (Kk j) (Aa j)) := (hkey j hj).symm
          _ = p731_lvl W H par k0 (p731_anc par k0 (Kk j') (Aa j')) := by rw [hBeq']
          _ = Ii j' := hkey j' hj'
      have hVeq : p731_anc par (Ii j) (Kk j) (Aa j) = p731_anc par (Ii j') (Kk j') (Aa j') := by
        calc p731_anc par (Ii j) (Kk j) (Aa j)
            = p731_anc par (Ii j) k0 (p731_anc par k0 (Kk j) (Aa j)) :=
              p731_anc_comp par (hIk0 j hj) (hKk0 j hj) (Aa j)
          _ = p731_anc par (Ii j') k0 (p731_anc par k0 (Kk j') (Aa j')) := by rw [hI, hBeq']
          _ = p731_anc par (Ii j') (Kk j') (Aa j') :=
              (p731_anc_comp par (hIk0 j' hj') (hKk0 j' hj') (Aa j')).symm
      obtain ⟨h, hh⟩ := hlab j hj
      obtain ⟨h', hh'⟩ := hlab j' hj'
      exact hh.symm.trans ((p731_choose_congr H h h' hVeq).trans hh')
    have hcard : (F.image (fun j => p731_anc par k0 (Kk j) (Aa j))).card = F.card :=
      Finset.card_image_of_injOn hinj
    have hG := hord k0 (F.image (fun j => p731_anc par k0 (Kk j) (Aa j))) (by
      intro A hA
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hA
      exact hBW j hj) (by rw [hcard]; exact hF')
    have hxG : x ∈ ⋂ A ∈ F.image (fun j => p731_anc par k0 (Kk j) (Aa j)), A := by
      refine mem_iInter₂.2 fun A hA => ?_
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hA
      exact hxB j hj
    rw [hG] at hxG
    exact hxG

/-! ### Covers of (i) implies (ii) -/

private abbrev p731_good {X : Type u} [TopologicalSpace X] (ρ : X → X → ℝ) (n m : ℕ)
    (P Q : Set (Set X)) : Prop :=
  IsOpenCoverSet Q ∧ LocallyFiniteSet Q ∧ ordSet Q ≤ ((n : ℤ) : WithTop ℤ) ∧
    (∀ U ∈ Q, ∃ c : ℝ, c < 1 / ((m + 1 : ℕ) : ℝ) ∧ ∀ x ∈ U, ∀ y ∈ U, ρ x y ≤ c) ∧
    (∀ U ∈ Q, ∃ V ∈ P, closure U ⊆ V)

private theorem p731_exists_good {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (hN : IsNormalSpace X) (hP : IsParacompact X) (n : ℕ)
    (hdim : dim X ≤ ((n : ℤ) : WithTop ℤ)) (m : ℕ) (P : Set (Set X)) (hPc : IsOpenCoverSet P) :
    ∃ Q, p731_good ρ n m P Q := by
  classical
  have hball : ∀ x : X, ∃ r : ℝ, 0 < r ∧ r ≤ 1 / (3 * ((m : ℝ) + 1)) ∧
      ∃ V ∈ P, ∀ y, ρ x y ≤ r → y ∈ V := by
    intro x
    obtain ⟨hPcov, hPo⟩ := hPc
    obtain ⟨V, hVP, hxV⟩ : ∃ V ∈ P, x ∈ V := by
      have hx : x ∈ ⋃₀ P := by rw [hPcov]; exact mem_univ x
      exact mem_sUnion.1 hx
    obtain ⟨r0, hr0, hr0V⟩ := p731_exists_ball hρ (hPo V hVP) hxV
    refine ⟨min (r0 / 2) (1 / (3 * ((m : ℝ) + 1))), lt_min (by linarith) (by positivity),
      min_le_right _ _, V, hVP, fun y hy => hr0V y
        (lt_of_le_of_lt (hy.trans (min_le_left _ _)) (by linarith))⟩
  choose r hr0 hrle V hVP hVball using hball
  have hBo : ∀ x : X, IsOpen {y | ρ x y < r x} := fun x => p731_isOpen_ball hρ x (r x)
  have hBc : ⋃ x, {y | ρ x y < r x} = univ := by
    refine eq_univ_of_forall fun y => mem_iUnion.2 ⟨y, ?_⟩
    show ρ y y < r y
    rw [p731_rho_self hρ]
    exact hr0 y
  obtain ⟨T, W, hWc, hWref, hWlf⟩ := hP.2 X (fun x => {y | ρ x y < r x}) ⟨hBc, hBo⟩
  obtain ⟨Vs, hVs, hVsord⟩ := p731_shrink hN n hdim W hWc hWlf
  obtain ⟨⟨hVsc, hVsub⟩, hVso⟩ := hVs
  refine ⟨Set.range Vs, ⟨⟨?_, ?_⟩, ?_, ?_, ?_, ?_⟩⟩
  · unfold IsCoverSet
    rw [sUnion_range]
    exact hVsc
  · rintro _ ⟨t, rfl⟩
    exact hVso t
  · intro y
    obtain ⟨N, hN', hfin⟩ := hWlf y
    refine ⟨N, hN', ?_⟩
    refine (hfin.image (fun t => (⟨Vs t, t, rfl⟩ : ↥(Set.range Vs)))).subset ?_
    intro A hA
    obtain ⟨t, ht⟩ : ∃ t, Vs t = (A : Set X) := A.2
    refine ⟨t, ?_, Subtype.ext ht⟩
    obtain ⟨z, hzN, hzA⟩ := hA
    have hzA' : z ∈ Vs t := by rw [ht]; exact hzA
    exact ⟨z, hzN, hVsub t hzA'⟩
  · unfold ordSet
    rw [ord_le_iff]
    intro F hF
    have hch : ∀ A : ↥(Set.range Vs), ∃ t, Vs t = (A : Set X) := fun A => A.2
    choose g hg using hch
    have hinj : Function.Injective g := fun A B h =>
      Subtype.ext (by rw [← hg A, ← hg B, h])
    have hcard : (F.image g).card = F.card := Finset.card_image_of_injective _ hinj
    have hempty := hVsord (F.image g) (by rw [hcard]; exact hF)
    refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
    apply Set.eq_empty_iff_forall_notMem.1 hempty y
    rw [Set.mem_iInter₂] at hy ⊢
    intro t ht
    obtain ⟨A, hA, rfl⟩ := Finset.mem_image.1 ht
    rw [hg A]
    exact hy A hA
  · rintro U ⟨t, rfl⟩
    obtain ⟨s, hs⟩ := hWref t
    refine ⟨2 * r s, ?_, ?_⟩
    · have hm1 : (0:ℝ) < (m : ℝ) + 1 := by positivity
      rw [Nat.cast_succ]
      have hr := hrle s
      have hlt : 2 * (1 / (3 * ((m : ℝ) + 1))) < 1 / ((m : ℝ) + 1) := by
        rw [mul_one_div, div_lt_div_iff₀ (by positivity) hm1]
        nlinarith
      linarith
    · intro y hy z hz
      have h1 : ρ s y < r s := hs (hVsub t hy)
      have h2 : ρ s z < r s := hs (hVsub t hz)
      have h3 := p731_rho_tri hρ y s z
      have h4 := p731_rho_symm hρ y s
      linarith
  · rintro U ⟨t, rfl⟩
    obtain ⟨s, hs⟩ := hWref t
    refine ⟨V s, hVP s, ?_⟩
    have hsub1 : {y | ρ s y < r s} ⊆ {y | ρ s y ≤ r s} :=
      fun y (hy : ρ s y < r s) => (le_of_lt hy : ρ s y ≤ r s)
    have hcl : closure {y | ρ s y < r s} ⊆ V s :=
      fun y hy => hVball s y (closure_minimal hsub1 (p731_isClosed_le hρ s (r s)) hy)
    exact (closure_mono (fun y hy => hs (hVsub t hy))).trans hcl

private noncomputable def p731_seq {X : Type u} (Qf : ℕ → Set (Set X) → Set (Set X)) :
    ℕ → Set (Set X)
  | 0 => {Set.univ}
  | m + 1 => Qf m (p731_seq Qf m)

/-- Engelking 7.3.1. For a metrizable space `X` and a natural number `n`, the following are equivalent:
(i) `dim X ≤ n`; (ii) for every metric `ρ` inducing the topology of `X` there is a sequence `𝒰₁, 𝒰₂, …` of
locally finite open covers of order at most `n`, with `δ_ρ(U) < 1/i` for `U ∈ 𝒰ᵢ`, such that each member of
`𝒰ᵢ₊₁` has its closure inside some member of `𝒰ᵢ`; (iii) some metric `ρ` inducing the topology of `X` admits
a sequence `𝒲₁, 𝒲₂, …` of open covers of order at most `n`, with `δ_ρ(W) < 1/i` for `W ∈ 𝒲ᵢ`, where `𝒲ᵢ₊₁`
refines `𝒲ᵢ`. Sequences are indexed by the positive integers `ℕ+`, as in the book (`i ≥ 1`).
Metrics are functions `ρ : X → X → ℝ` with `IsMetricOn ρ`. The clause `δ_ρ(U) < 1/i` is read as the book's
(finite diameter below `1/i`, with `δ = ∞` for ρ-unbounded sets): there is a real `c < 1/i` with `ρ x y ≤ c` for all
`x, y ∈ U`. This is stated explicitly because `diamWith ρ U` is a supremum that is `0` on unbounded sets. The covers are unindexed
(`Set (Set X)`), with orders and refinements read through D1. -/
theorem metrizable_dim_le_tfae {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ) :
    [ dim X ≤ ((n : ℤ) : WithTop ℤ),
      ∀ ρ : X → X → ℝ, IsMetricOn ρ →
        ∃ 𝒰 : ℕ+ → Set (Set X), ∀ i : ℕ+,
          IsOpenCoverSet (𝒰 i) ∧ LocallyFiniteSet (𝒰 i) ∧ ordSet (𝒰 i) ≤ ((n : ℤ) : WithTop ℤ) ∧
          (∀ U ∈ 𝒰 i, ∃ c : ℝ, c < 1 / ((i : ℕ) : ℝ) ∧ ∀ x ∈ U, ∀ y ∈ U, ρ x y ≤ c) ∧
          (∀ U ∈ 𝒰 (i + 1), ∃ V ∈ 𝒰 i, closure U ⊆ V),
      ∃ ρ : X → X → ℝ, IsMetricOn ρ ∧
        ∃ 𝒲 : ℕ+ → Set (Set X), ∀ i : ℕ+,
          IsOpenCoverSet (𝒲 i) ∧ ordSet (𝒲 i) ≤ ((n : ℤ) : WithTop ℤ) ∧
          (∀ W ∈ 𝒲 i, ∃ c : ℝ, c < 1 / ((i : ℕ) : ℝ) ∧ ∀ x ∈ W, ∀ y ∈ W, ρ x y ≤ c) ∧
          IsRefinement (fun W : 𝒲 (i + 1) => (W : Set X)) (fun V : 𝒲 i => (V : Set X)) ].TFAE := by
  tfae_have 1 → 2 := by
    intro hdim ρ hρ
    have hN := p731_isNormal hX
    have hP := isParacompact_of_isMetrizable hX
    have hstep : ∀ (m : ℕ) (P : Set (Set X)), ∃ Q : Set (Set X),
        IsOpenCoverSet P → p731_good ρ n m P Q := by
      intro m P
      by_cases hPc : IsOpenCoverSet P
      · obtain ⟨Q, hQ⟩ := p731_exists_good hρ hN hP n hdim m P hPc
        exact ⟨Q, fun _ => hQ⟩
      · exact ⟨∅, fun h => absurd h hPc⟩
    choose Qf hQf using hstep
    have hseqc : ∀ m, IsOpenCoverSet (p731_seq Qf m) := by
      intro m
      induction m with
      | zero =>
        exact ⟨sUnion_singleton _, fun A hA => by
          rw [mem_singleton_iff.1 hA]
          exact isOpen_univ⟩
      | succ m ih => exact (hQf m _ ih).1
    refine ⟨fun i => p731_seq Qf (i : ℕ), fun i => ?_⟩
    obtain ⟨m, hm⟩ : ∃ m, (i : ℕ) = m + 1 := ⟨(i : ℕ) - 1, by have := i.pos; omega⟩
    have hG := hQf m _ (hseqc m)
    have hG2 := hQf (m + 1) _ (hseqc (m + 1))
    have hi1 : ((i + 1 : ℕ+) : ℕ) = m + 1 + 1 := by simp [PNat.add_coe, hm]
    dsimp only
    rw [hm, hi1]
    exact ⟨hG.1, hG.2.1, hG.2.2.1, hG.2.2.2.1, hG2.2.2.2.2⟩
  tfae_have 2 → 3 := by
    intro h
    obtain ⟨ρ, hρ⟩ := hX
    obtain ⟨𝒰, h𝒰⟩ := h ρ hρ
    refine ⟨ρ, hρ, 𝒰, fun i => ⟨(h𝒰 i).1, (h𝒰 i).2.2.1, (h𝒰 i).2.2.2.1, fun t => ?_⟩⟩
    obtain ⟨V, hV, hsub⟩ := (h𝒰 i).2.2.2.2 t.1 t.2
    exact ⟨⟨V, hV⟩, (subset_closure : (t.1 : Set X) ⊆ closure t.1).trans hsub⟩
  tfae_have 3 → 1 := by
    rintro ⟨ρ, hρ, 𝒲, h𝒲⟩
    have hN := p731_isNormal hX
    have hopen : ∀ k : ℕ, ∀ A ∈ 𝒲 k.succPNat, IsOpen A := fun k A hA => by
      obtain ⟨_, ho⟩ := (h𝒲 k.succPNat).1
      exact ho A hA
    have hcov : ∀ k : ℕ, ⋃₀ 𝒲 k.succPNat = univ := fun k => by
      obtain ⟨hc, _⟩ := (h𝒲 k.succPNat).1
      exact hc
    have hord : ∀ k : ℕ, ∀ (G : Finset (Set X)), (∀ A ∈ G, A ∈ 𝒲 k.succPNat) → n + 2 ≤ G.card →
        ⋂ A ∈ G, A = ∅ := fun k G hG hc =>
      p731_inter_empty_of_ordSet (h𝒲 k.succPNat).2.1 G hG hc
    have hsmall : ∀ k : ℕ, ∀ A ∈ 𝒲 k.succPNat, ∀ x ∈ A, ∀ y ∈ A, ρ x y < 1 / ((k : ℝ) + 1) := by
      intro k A hA x hx y hy
      obtain ⟨c, hc, hcle⟩ := (h𝒲 k.succPNat).2.2.1 A hA
      have e : ((k.succPNat : ℕ) : ℝ) = (k : ℝ) + 1 := by simp
      rw [e] at hc
      exact lt_of_le_of_lt (hcle x hx y hy) hc
    have hsucc : ∀ k : ℕ, k.succPNat + 1 = (k + 1).succPNat := fun k => PNat.eq (by simp)
    have hex : ∀ k : ℕ, ∀ (A : Set X), ∃ B : Set X,
        A ∈ 𝒲 (k + 1).succPNat → B ∈ 𝒲 k.succPNat ∧ A ⊆ B := by
      intro k A
      by_cases hA : A ∈ 𝒲 (k + 1).succPNat
      · have hA' : A ∈ 𝒲 (k.succPNat + 1) := by rw [hsucc k]; exact hA
        obtain ⟨⟨B, hB⟩, hsub⟩ := (h𝒲 k.succPNat).2.2.2 ⟨A, hA'⟩
        exact ⟨B, fun _ => ⟨hB, hsub⟩⟩
      · exact ⟨A, fun h => absurd h hA⟩
    choose par hpar using hex
    have hDim : DimLE (n : ℤ) X := by
      intro k U hU
      obtain ⟨hUc, hUf⟩ := hU
      have hUc' : ⋃ j, U j = univ := hUc
      have hUo : ∀ j, IsOpen (U j) := fun j => p731_isOpen_of_funOpen (hUf j)
      obtain ⟨V, hVo, hVU, hVc, hVord⟩ := p731_core hρ n (fun k => 𝒲 k.succPNat) par hopen
        hcov hord hsmall hpar U hUo hUc'
      obtain ⟨V', hV'f, hV'V, hV'c⟩ := p731_funOpen_shrink hN V hVo hVc
      exact ⟨k, V', ⟨hV'c, hV'f⟩, fun j => ⟨j, (hV'V j).trans (hVU j)⟩,
        p731_orderLE_mono hV'V hVord⟩
    exact (dim_le_iff X n).2 hDim
  tfae_finish

end Engelking

end I7_3_1

section I7_3_2

open Set Topology
namespace Engelking

universe u

/-! ### Metric helpers -/

/-- Open sets of a metric topology, in terms of balls around each point. -/
private theorem p732_open_iff {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsMetricOn ρ)
    {S : Set X} : IsOpen S ↔ ∀ x ∈ S, ∃ δ > 0, ∀ y, ρ x y < δ → y ∈ S := by
  rw [← hρ.2]
  exact isOpen_metricTopology_iff

/-- The ball `{x | ρ p x < r}` is open. -/
private theorem p732_isOpen_ball {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (p : X) (r : ℝ) : IsOpen {x | ρ p x < r} := by
  rw [p732_open_iff hρ]
  intro z hz
  have hz' : ρ p z < r := hz
  refine ⟨r - ρ p z, by linarith, fun y hy => ?_⟩
  show ρ p y < r
  have h := hρ.1.1.2.2.2 p z y
  linarith

/-- A set of diameter at most `c` has closure of diameter at most `c`. -/
private theorem p732_closure_le {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) {U : Set X} {c : ℝ} (hU : ∀ x ∈ U, ∀ y ∈ U, ρ x y ≤ c)
    {p q : X} (hp : p ∈ closure U) (hq : q ∈ closure U) : ρ p q ≤ c := by
  have key : ∀ p ∈ closure U, ∀ ε > 0, ∃ u ∈ U, ρ p u < ε := by
    intro p hp ε hε
    have hpo : p ∈ {x | ρ p x < ε} := by
      show ρ p p < ε
      rw [hρ.1.1.1 p]
      exact hε
    obtain ⟨u, hu1, hu2⟩ := mem_closure_iff.1 hp _ (p732_isOpen_ball hρ p ε) hpo
    exact ⟨u, hu2, hu1⟩
  refine le_of_not_gt fun hcon => ?_
  obtain ⟨u, hu, hpu⟩ := key p hp ((ρ p q - c) / 2) (by linarith)
  obtain ⟨v, hv, hqv⟩ := key q hq ((ρ p q - c) / 2) (by linarith)
  have h1 := hρ.1.1.2.2.2 p u q
  have h2 := hρ.1.1.2.2.2 u v q
  have h3 := hU u hu v hv
  have h4 := hρ.1.1.2.2.1 q v
  have hpu' : ρ p u < (ρ p q - c) / 2 := hpu
  have hqv' : ρ q v < (ρ p q - c) / 2 := hqv
  linarith

/-- Adding `|f x - f y|` for a continuous real function `f` to a metric gives a metric inducing
the same topology. -/
private theorem p732_isMetricOn_add {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) {f : X → ℝ} (hf : Continuous f) :
    IsMetricOn (fun x y => ρ x y + |f x - f y|) := by
  have hP : IsPseudometric (fun x y => ρ x y + |f x - f y|) := by
    refine ⟨fun x => ?_, fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩
    · show ρ x x + |f x - f x| = 0
      rw [hρ.1.1.1 x]
      simp
    · show 0 ≤ ρ x y + |f x - f y|
      exact add_nonneg (hρ.1.1.2.1 x y) (abs_nonneg _)
    · show ρ x y + |f x - f y| = ρ y x + |f y - f x|
      rw [hρ.1.1.2.2.1 x y, abs_sub_comm]
    · show ρ x z + |f x - f z| ≤ (ρ x y + |f x - f y|) + (ρ y z + |f y - f z|)
      have := hρ.1.1.2.2.2 x y z
      have := abs_sub_le (f x) (f y) (f z)
      linarith
  have hsep : ∀ x y, (fun x y => ρ x y + |f x - f y|) x y = 0 → x = y := by
    intro x y h
    have h' : ρ x y + |f x - f y| = 0 := h
    have h0 := hρ.1.1.2.1 x y
    have h1 := abs_nonneg (f x - f y)
    exact hρ.1.2 x y (by linarith)
  have htop : metricTopology (fun x y => ρ x y + |f x - f y|) = ‹TopologicalSpace X› := by
    refine TopologicalSpace.ext ?_
    funext S
    rw [isOpen_metricTopology_iff, p732_open_iff hρ]
    apply propext
    constructor
    · intro h x hx
      obtain ⟨r, hr, hS⟩ := h x hx
      have hT : IsOpen {y | |f y - f x| < r / 2} :=
        isOpen_lt (continuous_abs.comp (hf.sub continuous_const)) continuous_const
      obtain ⟨δ, hδ, hδT⟩ := (p732_open_iff hρ).1 hT x (by
        show |f x - f x| < r / 2
        simp
        linarith)
      refine ⟨min δ (r / 2), lt_min hδ (by linarith), fun y hy => hS y ?_⟩
      show ρ x y + |f x - f y| < r
      have h1 : ρ x y < r / 2 := lt_of_lt_of_le hy (min_le_right _ _)
      have h2 : |f y - f x| < r / 2 := hδT y (lt_of_lt_of_le hy (min_le_left _ _))
      rw [abs_sub_comm (f x) (f y)]
      linarith
    · intro h x hx
      obtain ⟨δ, hδ, hδS⟩ := h x hx
      refine ⟨δ, hδ, fun y hy => hδS y ?_⟩
      have hy' : ρ x y + |f x - f y| < δ := hy
      linarith [abs_nonneg (f x - f y), hρ.1.1.2.1 x y]
  exact ⟨⟨hP, hsep⟩, htop⟩


/-! ### Counting and order -/

/-- If `ordSet 𝒞 ≤ n`, then a point lies in at most `n + 1` members of `𝒞`. -/
private theorem p732_count_of_ordSet {Y : Type u} {𝒞 : Set (Set Y)} {n : ℕ}
    (h : ordSet 𝒞 ≤ ((n : ℤ) : WithTop ℤ)) (y : Y) (G : Finset (Set Y))
    (hG : ∀ U ∈ G, U ∈ 𝒞 ∧ y ∈ U) : G.card ≤ n + 1 := by
  classical
  by_contra hcon
  have hlt : n + 1 < G.card := Nat.lt_of_not_ge hcon
  have hord : OrderLE (fun U : 𝒞 => (U : Set Y)) (n : ℤ) :=
    (ord_le_iff (fun U : 𝒞 => (U : Set Y)) n).1 h
  have hcard : (G.subtype (fun U => U ∈ 𝒞)).card = G.card := by
    rw [Finset.card_subtype, Finset.filter_true_of_mem (fun U hU => (hG U hU).1)]
  have hempty := hord (G.subtype (fun U => U ∈ 𝒞)) (by rw [hcard]; omega)
  have hmem : y ∈ ⋂ s ∈ G.subtype (fun U => U ∈ 𝒞), (fun U : 𝒞 => (U : Set Y)) s :=
    Set.mem_iInter₂.2 fun s hs => (hG s.1 (Finset.mem_subtype.1 hs)).2
  rw [hempty] at hmem
  simp at hmem

/-- Conversely, a bound on the number of members containing a point gives an order bound. -/
private theorem p732_ordSet_of_count {Y : Type u} {𝒞 : Set (Set Y)} {n : ℕ}
    (h : ∀ y : Y, ∀ G : Finset (Set Y), (∀ U ∈ G, U ∈ 𝒞 ∧ y ∈ U) → G.card ≤ n + 1) :
    ordSet 𝒞 ≤ ((n : ℤ) : WithTop ℤ) := by
  classical
  unfold ordSet
  rw [ord_le_iff]
  intro F hF
  refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
  have hy' : ∀ s ∈ F, y ∈ (s : Set Y) := fun s hs => Set.mem_iInter₂.1 hy s hs
  have hG := h y (F.map (Function.Embedding.subtype _)) (by
    intro U hU
    obtain ⟨s, hs, rfl⟩ := Finset.mem_map.1 hU
    exact ⟨s.2, hy' s hs⟩)
  rw [Finset.card_map] at hG
  omega

/-! ### The sequence `K_m`, `M_m` of the construction -/

/-- The members of `C` that meet the set `M`. -/
private def p732_H {X : Type u} [TopologicalSpace X] (C : Set (Set X)) (M : Set X) : Set (Set X) :=
  {U | U ∈ C ∧ (closure U ∩ M).Nonempty}

/-- The members of `C` whose closure misses `M`. -/
private def p732_G {X : Type u} [TopologicalSpace X] (C : Set (Set X)) (M : Set X) : Set (Set X) :=
  {U | U ∈ C ∧ ¬ (closure U ∩ M).Nonempty}

/-- The pairs `(K_m, M_m)` of the construction, with `K_0 = A`, `M_0 = B`, and
`K_{m+1} = X \ ⋃H_m`, `M_{m+1} = X \ ⋃G_m` for the families `H_m`, `G_m` of members of the `m`-th cover
that meet, respectively miss, `M_m`. -/
private noncomputable def p732_seq {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X))
    (A B : Set X) : ℕ → Set X × Set X
  | 0 => (A, B)
  | m + 1 => ((⋃₀ p732_H (Cov m) (p732_seq Cov A B m).2)ᶜ, (⋃₀ p732_G (Cov m) (p732_seq Cov A B m).2)ᶜ)

private noncomputable def p732K {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X))
    (A B : Set X) (m : ℕ) : Set X :=
  (p732_seq Cov A B m).1

private noncomputable def p732M {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X))
    (A B : Set X) (m : ℕ) : Set X :=
  (p732_seq Cov A B m).2

private theorem p732K_succ {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X)) (A B : Set X)
    (m : ℕ) : p732K Cov A B (m + 1) = (⋃₀ p732_H (Cov m) (p732M Cov A B m))ᶜ := rfl

private theorem p732M_succ {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X)) (A B : Set X)
    (m : ℕ) : p732M Cov A B (m + 1) = (⋃₀ p732_G (Cov m) (p732M Cov A B m))ᶜ := rfl

private theorem p732K_zero {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X)) (A B : Set X) :
    p732K Cov A B 0 = A := rfl

private theorem p732M_zero {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X)) (A B : Set X) :
    p732M Cov A B 0 = B := rfl

/-- Claim (6) of the book: a member of the `m`-th cover whose closure meets `M_m` has closure
disjoint from `K_m`. -/
private theorem p732_claim6 {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsMetricOn ρ)
    (Cov : ℕ → Set (Set X)) (A B : Set X) (hAB : ∀ p ∈ A, ∀ q ∈ B, 1 ≤ ρ p q)
    (hdiam0 : ∀ U ∈ Cov 0, ∃ c : ℝ, c < 1 ∧ ∀ x ∈ U, ∀ y ∈ U, ρ x y ≤ c)
    (hC4 : ∀ m, ∀ U ∈ Cov (m + 1), ∃ V ∈ Cov m, closure U ⊆ V) :
    ∀ m, ∀ U ∈ Cov m, (closure U ∩ p732M Cov A B m).Nonempty →
      closure U ∩ p732K Cov A B m = ∅ := by
  intro m
  induction m with
  | zero =>
    intro U hU hne
    obtain ⟨c, hc1, hc2⟩ := hdiam0 U hU
    refine Set.eq_empty_iff_forall_notMem.2 fun p hp => ?_
    obtain ⟨q, hqU, hqB⟩ := hne
    have hpA : p ∈ A := hp.2
    have h1 := p732_closure_le hρ hc2 hp.1 hqU
    have h2 := hAB p hpA q hqB
    linarith
  | succ m =>
    intro U hU hne
    obtain ⟨V, hV, hUV⟩ := hC4 m U hU
    obtain ⟨q, hqU, hqM⟩ := hne
    have hqM' : q ∉ ⋃₀ p732_G (Cov m) (p732M Cov A B m) := hqM
    have hVH : V ∈ p732_H (Cov m) (p732M Cov A B m) := by
      refine ⟨hV, ?_⟩
      by_contra hcon
      exact hqM' (Set.subset_sUnion_of_mem (⟨hV, hcon⟩ : V ∈ p732_G (Cov m) (p732M Cov A B m))
        (hUV hqU))
    refine Set.eq_empty_iff_forall_notMem.2 fun p hp => ?_
    have hpK : p ∉ ⋃₀ p732_H (Cov m) (p732M Cov A B m) := hp.2
    exact hpK (Set.subset_sUnion_of_mem hVH (hUV hp.1))

/-- A locally finite family: the closure of a union of a subfamily misses a set missed by each member. -/
private theorem p732_closure_sUnion_disjoint {X : Type u} [TopologicalSpace X] {C 𝒮 : Set (Set X)}
    (hLF : LocallyFiniteSet C) (hS : 𝒮 ⊆ C) {P : Set X} (hP : ∀ U ∈ 𝒮, Disjoint (closure U) P) :
    Disjoint (closure (⋃₀ 𝒮)) P := by
  have hF : LocallyFinite (fun U : 𝒮 => (U : Set X)) :=
    (locallyFiniteFamily_iff.1 hLF).comp_injective (g := fun U : 𝒮 => (⟨U.1, hS U.2⟩ : C))
      (fun a b hab => Subtype.ext (congrArg Subtype.val hab : ((⟨a.1, _⟩ : C) : Set X) = _))
  have hU : ⋃₀ 𝒮 = ⋃ U : 𝒮, (U : Set X) := by
    ext x
    simp
  rw [hU, hF.closure_iUnion, Set.disjoint_iUnion_left]
  intro U
  exact hP U.1 U.2

/-- `K_m` lies in the interior of `K_{m+1}`. -/
private theorem p732K_sub_interior {X : Type u} [TopologicalSpace X] {Cov : ℕ → Set (Set X)}
    (A B : Set X) (hLF : ∀ m, LocallyFiniteSet (Cov m))
    (hclaim : ∀ m, ∀ U ∈ Cov m, (closure U ∩ p732M Cov A B m).Nonempty →
      closure U ∩ p732K Cov A B m = ∅) (m : ℕ) :
    p732K Cov A B m ⊆ interior (p732K Cov A B (m + 1)) := by
  rw [p732K_succ, interior_compl]
  have hdisj : Disjoint (closure (⋃₀ p732_H (Cov m) (p732M Cov A B m))) (p732K Cov A B m) :=
    p732_closure_sUnion_disjoint (𝒮 := p732_H (Cov m) (p732M Cov A B m)) (hLF m)
      (fun U hU => hU.1)
      (fun U hU => Set.disjoint_iff_inter_eq_empty.2 (hclaim m U hU.1 hU.2))
  intro p hp hcl
  exact Set.disjoint_left.1 hdisj hcl hp

/-- `M_m` lies in the interior of `M_{m+1}`. -/
private theorem p732M_sub_interior {X : Type u} [TopologicalSpace X] {Cov : ℕ → Set (Set X)}
    (A B : Set X) (hLF : ∀ m, LocallyFiniteSet (Cov m)) (m : ℕ) :
    p732M Cov A B m ⊆ interior (p732M Cov A B (m + 1)) := by
  rw [p732M_succ, interior_compl]
  have hdisj : Disjoint (closure (⋃₀ p732_G (Cov m) (p732M Cov A B m))) (p732M Cov A B m) :=
    p732_closure_sUnion_disjoint (𝒮 := p732_G (Cov m) (p732M Cov A B m)) (hLF m)
      (fun U hU => hU.1)
      (fun U hU => Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hU.2))
  intro p hp hcl
  exact Set.disjoint_left.1 hdisj hcl hp

/-- `K_m` and `M_n` are disjoint for all `m`, `n`. -/
private theorem p732_disj {X : Type u} [TopologicalSpace X] {Cov : ℕ → Set (Set X)}
    (A B : Set X) (hLF : ∀ m, LocallyFiniteSet (Cov m)) (hCov : ∀ m, ⋃₀ Cov m = univ)
    (hAB : Disjoint A B)
    (hclaim : ∀ m, ∀ U ∈ Cov m, (closure U ∩ p732M Cov A B m).Nonempty →
      closure U ∩ p732K Cov A B m = ∅) :
    ∀ m n, Disjoint (p732K Cov A B m) (p732M Cov A B n) := by
  have hKsub : ∀ m, p732K Cov A B m ⊆ p732K Cov A B (m + 1) := fun m =>
    (p732K_sub_interior A B hLF hclaim m).trans interior_subset
  have hMsub : ∀ m, p732M Cov A B m ⊆ p732M Cov A B (m + 1) := fun m =>
    (p732M_sub_interior A B hLF m).trans interior_subset
  have hKM : ∀ m, Disjoint (p732K Cov A B m) (p732M Cov A B m) := by
    intro m
    cases m with
    | zero => rw [p732K_zero, p732M_zero]; exact hAB
    | succ m =>
      rw [p732K_succ, p732M_succ]
      refine Set.disjoint_left.2 fun x hx1 hx2 => ?_
      have hx' : x ∈ ⋃₀ Cov m := by
        rw [hCov m]
        exact Set.mem_univ x
      obtain ⟨U, hU, hxU⟩ := Set.mem_sUnion.1 hx'
      by_cases hne : (closure U ∩ p732M Cov A B m).Nonempty
      · exact hx1 (Set.mem_sUnion.2 ⟨U, ⟨hU, hne⟩, hxU⟩)
      · exact hx2 (Set.mem_sUnion.2 ⟨U, ⟨hU, hne⟩, hxU⟩)
  have hmono : ∀ {m n}, m ≤ n → p732K Cov A B m ⊆ p732K Cov A B n := fun {m n} h =>
    monotone_nat_of_le_succ hKsub h
  have hmonoM : ∀ {m n}, m ≤ n → p732M Cov A B m ⊆ p732M Cov A B n := fun {m n} h =>
    monotone_nat_of_le_succ hMsub h
  intro m n
  rcases le_total m n with h | h
  · exact Disjoint.mono_left (hmono h) (hKM n)
  · exact Disjoint.mono_right (hmonoM h) (hKM m)

/-- A union of an increasing-up-to-interior sequence of sets is open. -/
private theorem p732_iUnion_open {Y : Type u} [TopologicalSpace Y] (S : ℕ → Set Y)
    (h : ∀ m, S m ⊆ interior (S (m + 1))) : IsOpen (⋃ m, S m) := by
  have hEq : (⋃ m, S m) = ⋃ m, interior (S m) := by
    apply Set.Subset.antisymm
    · intro x hx
      obtain ⟨m, hm⟩ := Set.mem_iUnion.1 hx
      exact Set.mem_iUnion.2 ⟨m + 1, h m hm⟩
    · exact Set.iUnion_mono fun m => interior_subset
  rw [hEq]
  exact isOpen_iUnion fun m => isOpen_interior

/-- The frontier of an open set `K` missing an open set `M` that it is disjoint from lies outside
`K ∪ M`. -/
private theorem p732_frontier_sub {Y : Type u} [TopologicalSpace Y] {K M : Set Y} (hK : IsOpen K)
    (hM : IsOpen M) (hKM : Disjoint K M) : frontier K ⊆ (K ∪ M)ᶜ := by
  intro x hx
  have hxcl : x ∈ closure K := hx.1
  have hxK : x ∉ K := by
    have h2 : x ∉ interior K := hx.2
    rwa [hK.interior_eq] at h2
  have hcl : closure K ⊆ Mᶜ :=
    closure_minimal (fun y hy hyM => Set.disjoint_left.1 hKM hy hyM) hM.isClosed_compl
  have hxM : x ∉ M := hcl hxcl
  exact fun h => h.elim hxK hxM

/-- The family `W` of traces on `L` of the members of the `j`-th cover that meet `closure` of the `M_j`. -/
private def p732W {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X)) (A B : Set X)
    (L : Set X) (j : ℕ) : Set (Set ↥L) :=
  {W | ∃ U ∈ Cov j, (closure U ∩ p732M Cov A B j).Nonempty ∧ W = Subtype.val ⁻¹' U}

private theorem p732W_cover {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X)) (A B : Set X)
    (L : Set X) (hopen : ∀ m, ∀ U ∈ Cov m, IsOpen U)
    (hyK : ∀ j, ∀ y : ↥L, y.1 ∉ p732K Cov A B (j + 1)) (j : ℕ) :
    IsOpenCoverSet (p732W Cov A B L j) := by
  refine ⟨?_, ?_⟩
  · refine Set.eq_univ_of_forall fun y => ?_
    have h1 : y.1 ∈ ⋃₀ p732_H (Cov j) (p732M Cov A B j) := by
      by_contra h
      exact hyK j y (by rw [p732K_succ]; exact h)
    obtain ⟨U, hUH, hyU⟩ := Set.mem_sUnion.1 h1
    exact Set.mem_sUnion.2 ⟨Subtype.val ⁻¹' U, ⟨U, hUH.1, hUH.2, rfl⟩, hyU⟩
  · rintro W ⟨U, hU, _, rfl⟩
    exact (hopen j U hU).preimage continuous_subtypeVal

private theorem p732W_count {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X)) (A B : Set X)
    (L : Set X) (N : ℕ) (hyM : ∀ j, ∀ y : ↥L, y.1 ∉ p732M Cov A B (j + 1))
    (hcount : ∀ m, ∀ x : X, ∀ G : Finset (Set X), (∀ U ∈ G, U ∈ Cov m ∧ x ∈ U) → G.card ≤ N + 1)
    (j : ℕ) (y : ↥L) (G : Finset (Set ↥L)) (hG : ∀ W ∈ G, W ∈ p732W Cov A B L j ∧ y ∈ W) :
    G.card ≤ N := by
  classical
  have hch : ∀ W ∈ p732W Cov A B L j,
      ∃ U : Set X, U ∈ Cov j ∧ (closure U ∩ p732M Cov A B j).Nonempty ∧ W = Subtype.val ⁻¹' U :=
    fun W hW => hW
  choose! g hg using hch
  have hgmem : ∀ W ∈ G, g W ∈ Cov j ∧ (closure (g W) ∩ p732M Cov A B j).Nonempty := fun W hW =>
    ⟨(hg W (hG W hW).1).1, (hg W (hG W hW).1).2.1⟩
  have hyg : ∀ W ∈ G, y.1 ∈ g W := by
    intro W hW
    have hyW := (hG W hW).2
    rw [(hg W (hG W hW).1).2.2] at hyW
    exact hyW
  have hinj : Set.InjOn g ↑G := by
    intro W1 hW1 W2 hW2 heq
    have e1 : W1 = Subtype.val ⁻¹' g W1 := (hg W1 (hG W1 (Finset.mem_coe.1 hW1)).1).2.2
    have e2 : W2 = Subtype.val ⁻¹' g W2 := (hg W2 (hG W2 (Finset.mem_coe.1 hW2)).1).2.2
    rw [e1, e2, heq]
  have hcardG : (G.image g).card = G.card := Finset.card_image_of_injOn hinj
  have hyM' : y.1 ∈ ⋃₀ p732_G (Cov j) (p732M Cov A B j) := by
    by_contra h
    exact hyM j y (by rw [p732M_succ]; exact h)
  obtain ⟨U0, hU0G, hyU0⟩ := Set.mem_sUnion.1 hyM'
  have hU0notin : U0 ∉ G.image g := by
    intro h
    obtain ⟨W, hW, hWeq⟩ := Finset.mem_image.1 h
    have h2 := (hgmem W hW).2
    rw [hWeq] at h2
    exact hU0G.2 h2
  have hT : ∀ U ∈ insert U0 (G.image g), U ∈ Cov j ∧ y.1 ∈ U := by
    intro U hU
    rcases Finset.mem_insert.1 hU with h | h
    · rw [h]
      exact ⟨hU0G.1, hyU0⟩
    · obtain ⟨W, hW, rfl⟩ := Finset.mem_image.1 h
      exact ⟨(hgmem W hW).1, hyg W hW⟩
  have hb := hcount j y.1 (insert U0 (G.image g)) hT
  rw [Finset.card_insert_of_notMem hU0notin, hcardG] at hb
  omega

private theorem p732W_diam {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (Cov : ℕ → Set (Set X)) (A B : Set X) (L : Set X)
    (hdiam : ∀ m, ∀ U ∈ Cov m, ∃ c : ℝ, c < 1 / ((m : ℝ) + 1) ∧ ∀ x ∈ U, ∀ y ∈ U, ρ x y ≤ c)
    (j : ℕ) : ∀ W ∈ p732W Cov A B L j, ∃ c : ℝ, c < 1 / ((j : ℝ) + 1) ∧
      ∀ x ∈ W, ∀ y ∈ W, ρ x.1 y.1 ≤ c := by
  rintro W ⟨U, hU, _, rfl⟩
  obtain ⟨c, hc, hc'⟩ := hdiam j U hU
  exact ⟨c, hc, fun x hx y hy => hc' x.1 hx y.1 hy⟩

private theorem p732W_refine {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X)) (A B : Set X)
    (L : Set X)
    (hC4 : ∀ m, ∀ U ∈ Cov (m + 1), ∃ V ∈ Cov m, closure U ⊆ V) (j : ℕ) :
    ∀ W' ∈ p732W Cov A B L (j + 1), ∃ V ∈ p732W Cov A B L j, W' ⊆ V := by
  rintro W' ⟨U, hU, hne, rfl⟩
  obtain ⟨V, hV, hUV⟩ := hC4 j U hU
  have hVne : (closure V ∩ p732M Cov A B j).Nonempty := by
    by_contra hcon
    obtain ⟨q, hqU, hqM⟩ := hne
    have hqM' : q ∉ ⋃₀ p732_G (Cov j) (p732M Cov A B j) := by
      rw [p732M_succ] at hqM
      exact hqM
    exact hqM' (Set.subset_sUnion_of_mem (⟨hV, hcon⟩ : V ∈ p732_G (Cov j) (p732M Cov A B j))
      (hUV hqU))
  refine ⟨Subtype.val ⁻¹' V, ⟨V, hV, hVne, rfl⟩, fun x hx => hUV (subset_closure hx)⟩

/-- The combinatorial core of the book's proof: the sets `K`, `M` of the construction and the
families of traces on `L = X \ (K ∪ M)` of the covers. -/
private theorem p732_core {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsMetricOn ρ)
    (Cov : ℕ → Set (Set X)) (N : ℕ) (A B : Set X) (hAB : Disjoint A B)
    (hdist : ∀ p ∈ A, ∀ q ∈ B, 1 ≤ ρ p q)
    (hcov : ∀ m, ⋃₀ Cov m = univ) (hopen : ∀ m, ∀ U ∈ Cov m, IsOpen U)
    (hLF : ∀ m, LocallyFiniteSet (Cov m))
    (hcount : ∀ m, ∀ x : X, ∀ G : Finset (Set X), (∀ U ∈ G, U ∈ Cov m ∧ x ∈ U) → G.card ≤ N + 1)
    (hdiam : ∀ m, ∀ U ∈ Cov m, ∃ c : ℝ, c < 1 / ((m : ℝ) + 1) ∧ ∀ x ∈ U, ∀ y ∈ U, ρ x y ≤ c)
    (hC4 : ∀ m, ∀ U ∈ Cov (m + 1), ∃ V ∈ Cov m, closure U ⊆ V) :
    ∃ K M : Set X, IsOpen K ∧ IsOpen M ∧ A ⊆ K ∧ B ⊆ M ∧ Disjoint K M ∧
      frontier K ⊆ (K ∪ M)ᶜ ∧
      ∃ 𝒲 : ℕ → Set (Set ↥((K ∪ M)ᶜ)),
        (∀ j, IsOpenCoverSet (𝒲 j)) ∧
        (∀ j, ∀ y : ↥((K ∪ M)ᶜ), ∀ G : Finset (Set ↥((K ∪ M)ᶜ)),
          (∀ W ∈ G, W ∈ 𝒲 j ∧ y ∈ W) → G.card ≤ N) ∧
        (∀ j, ∀ W ∈ 𝒲 j, ∃ c : ℝ, c < 1 / ((j : ℝ) + 1) ∧
          ∀ x ∈ W, ∀ y ∈ W, ρ x.1 y.1 ≤ c) ∧
        (∀ j, ∀ W ∈ 𝒲 (j + 1), ∃ V ∈ 𝒲 j, W ⊆ V) := by
  have hclaim := p732_claim6 hρ Cov A B hdist (fun U hU => by
    obtain ⟨c, hc, hc'⟩ := hdiam 0 U hU
    exact ⟨c, by simpa using hc, hc'⟩) hC4
  have hdisj := p732_disj A B hLF hcov hAB hclaim
  have hKo : IsOpen (⋃ m, p732K Cov A B m) :=
    p732_iUnion_open (p732K Cov A B) (p732K_sub_interior A B hLF hclaim)
  have hMo : IsOpen (⋃ m, p732M Cov A B m) :=
    p732_iUnion_open (p732M Cov A B) (p732M_sub_interior A B hLF)
  have hAK : A ⊆ ⋃ m, p732K Cov A B m := fun x hx => Set.mem_iUnion.2 ⟨0, hx⟩
  have hBM : B ⊆ ⋃ m, p732M Cov A B m := fun x hx => Set.mem_iUnion.2 ⟨0, hx⟩
  have hKM : Disjoint (⋃ m, p732K Cov A B m) (⋃ m, p732M Cov A B m) :=
    Set.disjoint_iUnion_left.2 fun m => Set.disjoint_iUnion_right.2 fun n => hdisj m n
  have hfr := p732_frontier_sub hKo hMo hKM
  have hyK : ∀ j, ∀ y : ↥((⋃ m, p732K Cov A B m) ∪ ⋃ m, p732M Cov A B m)ᶜ,
      y.1 ∉ p732K Cov A B (j + 1) := fun j y h =>
    y.2 (Or.inl (Set.mem_iUnion.2 ⟨j + 1, h⟩))
  have hyM : ∀ j, ∀ y : ↥((⋃ m, p732K Cov A B m) ∪ ⋃ m, p732M Cov A B m)ᶜ,
      y.1 ∉ p732M Cov A B (j + 1) := fun j y h =>
    y.2 (Or.inr (Set.mem_iUnion.2 ⟨j + 1, h⟩))
  refine ⟨⋃ m, p732K Cov A B m, ⋃ m, p732M Cov A B m, hKo, hMo, hAK, hBM, hKM, hfr,
    p732W Cov A B _, fun j => p732W_cover Cov A B _ hopen hyK j,
    fun j y G hG => p732W_count Cov A B _ N hyM hcount j y G hG,
    fun j => p732W_diam Cov A B _ hdiam j, fun j => p732W_refine Cov A B _ hC4 j⟩

/-- The restriction of a metric inducing the topology of `X` to a subset `M` induces the subspace
topology on `M`. -/
private theorem p732_restrict_isMetricOn {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (M : Set X) : IsMetricOn (restrictMetric ρ M) := by
  refine ⟨isMetric_restrictMetric hρ.1 M, ?_⟩
  refine TopologicalSpace.ext ?_
  funext S
  apply propext
  constructor
  · intro h
    have h' : ∀ x : M, x ∈ S → ∃ r : ℝ, 0 < r ∧ ∀ y : M, ρ x.1 y.1 < r → y ∈ S :=
      fun x hx => h x hx
    choose! r hr hrS using h'
    refine (Topology.IsInducing.subtypeVal.isOpen_iff).2 ⟨⋃ x ∈ S, {p : X | ρ x.1 p < r x}, ?_, ?_⟩
    · exact isOpen_biUnion fun x _ => p732_isOpen_ball hρ x.1 (r x)
    · ext y
      simp only [Set.mem_preimage, Set.mem_iUnion]
      constructor
      · rintro ⟨x, hx, hxy⟩
        exact hrS x hx y hxy
      · intro hy
        exact ⟨y, hy, by show ρ y.1 y.1 < r y; rw [hρ.1.1.1 y.1]; exact hr y hy⟩
  · intro hS
    obtain ⟨O, hO, hOS⟩ := (Topology.IsInducing.subtypeVal.isOpen_iff).1 hS
    subst hOS
    intro x hx
    obtain ⟨δ, hδ, hδO⟩ := (p732_open_iff hρ).1 hO x.1 hx
    exact ⟨δ, hδ, fun y hy => hδO y.1 hy⟩

/-- A metric on a space with `n + 1` bounded members at every point gives `dim ≤ n`. -/
private theorem p732_dimLE_of_seq {Y : Type u} [TopologicalSpace Y] (hY : IsMetrizable Y) (n : ℕ)
    {ρY : Y → Y → ℝ} (hρY : IsMetricOn ρY) (W : ℕ → Set (Set Y))
    (hcov : ∀ j, IsOpenCoverSet (W j))
    (hord : ∀ j, ∀ y : Y, ∀ G : Finset (Set Y), (∀ V ∈ G, V ∈ W j ∧ y ∈ V) → G.card ≤ n + 1)
    (hdiam : ∀ j, ∀ V ∈ W j, ∃ c : ℝ, c < 1 / ((j : ℝ) + 1) ∧ ∀ x ∈ V, ∀ y ∈ V, ρY x y ≤ c)
    (href : ∀ j, ∀ V' ∈ W (j + 1), ∃ V ∈ W j, V' ⊆ V) : DimLE (n : ℤ) Y := by
  have h3 : ∃ ρ : Y → Y → ℝ, IsMetricOn ρ ∧ ∃ 𝒲 : ℕ+ → Set (Set Y), ∀ i : ℕ+,
      IsOpenCoverSet (𝒲 i) ∧ ordSet (𝒲 i) ≤ ((n : ℤ) : WithTop ℤ) ∧
      (∀ V ∈ 𝒲 i, ∃ c : ℝ, c < 1 / ((i : ℕ) : ℝ) ∧ ∀ x ∈ V, ∀ y ∈ V, ρ x y ≤ c) ∧
      IsRefinement (fun V : 𝒲 (i + 1) => (V : Set Y)) (fun V : 𝒲 i => (V : Set Y)) := by
    refine ⟨ρY, hρY, fun i => W ((i : ℕ) - 1), fun i => ⟨hcov _, ?_, ?_, ?_⟩⟩
    · exact p732_ordSet_of_count (𝒞 := W ((i : ℕ) - 1)) fun y G hG => hord _ y G hG
    · intro V hV
      have hi : ((i : ℕ) - 1) + 1 = (i : ℕ) := Nat.sub_add_cancel i.pos
      have hcast : (((i : ℕ) - 1 : ℕ) : ℝ) + 1 = ((i : ℕ) : ℝ) := by exact_mod_cast hi
      obtain ⟨c, hc, hc'⟩ := hdiam _ V hV
      rw [hcast] at hc
      exact ⟨c, hc, hc'⟩
    · intro t
      have e : ((i + 1 : ℕ+) : ℕ) - 1 = ((i : ℕ) - 1) + 1 := by
        have := i.pos
        simp only [PNat.add_coe, PNat.one_coe]
        omega
      have ht2 : (t : Set Y) ∈ W ((i : ℕ) - 1 + 1) := by
        rw [← e]
        exact t.2
      obtain ⟨V, hV, hsub⟩ := href ((i : ℕ) - 1) (t : Set Y) ht2
      exact ⟨⟨V, hV⟩, hsub⟩
  exact (dim_le_iff Y n).1 (((metrizable_dim_le_tfae hY n).out 3 1).1 h3)

/-- The empty space has covering dimension `-1`. -/
private theorem p732_dimLE_neg_one (Y : Type u) [TopologicalSpace Y] [IsEmpty Y] :
    DimLE (-1) Y := by
  intro k U _
  refine ⟨0, fun i => i.elim0, ⟨Set.eq_univ_of_forall fun y => isEmptyElim y, fun s => s.elim0⟩,
    fun t => t.elim0, fun F hF => ?_⟩
  have hc := Finset.card_le_univ F
  simp only [Fintype.card_fin] at hc
  omega

/-! ### Closed subspaces and levels of `Ind` (as in 7.1.3) -/

/-- The codomain restriction of a closed embedding into a set containing its range is a closed
embedding. -/
private theorem p732_codRestrict {Y X : Type u} [TopologicalSpace Y]
    [TopologicalSpace X] {f : Y → X} (hf : IsClosedEmbedding f) (T : Set X) (hT : ∀ y, f y ∈ T) :
    IsClosedEmbedding (Set.codRestrict f T hT) := by
  refine ⟨?_, ?_⟩
  · exact (IsEmbedding.subtypeVal).of_comp_iff.1 hf.isEmbedding
  · have hrange : Set.range (Set.codRestrict f T hT) = Subtype.val ⁻¹' Set.range f := by
      ext y
      constructor
      · rintro ⟨z, rfl⟩
        exact ⟨z, rfl⟩
      · rintro ⟨z, hz⟩
        exact ⟨z, Subtype.ext hz⟩
    rw [hrange]
    exact hf.isClosed_range.preimage continuous_subtypeVal

/-- Level form of 7.1.3, proved by induction on the level `k`. Unlike 7.1.1 the argument needs no
normality: a closed set `A` of `Y` is sent to a closed set of `X`, the open set `U` given by the
hypothesis on `X` pulls back to an open set of `Y`, and its frontier maps into the frontier of `U`
as a closed embedding. -/
private theorem p732_indLargeLEShift_closed (k : ℕ) :
    ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : Y → X),
      IsClosedEmbedding f → IndLargeLEShift k X → IndLargeLEShift k Y := by
  induction k with
  | zero =>
    intro X Y _ _ f _ h
    have : IsEmpty X := h
    show IsEmpty Y
    exact ⟨fun y => this.false (f y)⟩
  | succ k ih =>
    intro X Y _ _ f hf h A V hA hV hAV
    obtain ⟨O, hO, hOV⟩ := hf.isEmbedding.isInducing.isOpen_iff.1 hV
    have hfA : f '' A ⊆ O := by
      rintro _ ⟨a, ha, rfl⟩
      have : a ∈ f ⁻¹' O := by
        rw [hOV]
        exact hAV ha
      exact this
    have hfAc : IsClosed (f '' A) := hf.isClosedMap A hA
    obtain ⟨U, hU, hAU, hUO, hk⟩ := h (f '' A) O hfAc hO hfA
    have hU' : IsOpen (f ⁻¹' U) := hU.preimage hf.continuous
    refine ⟨f ⁻¹' U, hU', ?_, ?_, ?_⟩
    · intro a ha
      exact hAU ⟨a, ha, rfl⟩
    · intro y hy
      have : y ∈ f ⁻¹' O := hUO hy
      rw [hOV] at this
      exact this
    · have hmaps : ∀ y ∈ frontier (f ⁻¹' U), f y ∈ frontier U := by
        intro y hy
        rw [hU'.frontier_eq] at hy
        rw [hU.frontier_eq]
        exact ⟨map_mem_closure hf.continuous hy.1 (fun z hz => hz), hy.2⟩
      have hcl : IsClosedEmbedding (f ∘ (Subtype.val : frontier (f ⁻¹' U) → Y)) :=
        hf.comp (IsClosed.isClosedEmbedding_subtypeVal (isClosed_frontier : IsClosed (frontier (f ⁻¹' U))))
      have hg := p732_codRestrict hcl (frontier U)
        (fun y => hmaps y.1 y.2)
      exact ih _ _ _ hg hk

/-- The inductive step of the Katětov-Morita argument: for a closed `A` and an open `V ⊇ A` there is an
open `K` with `A ⊆ K ⊆ V` whose frontier has level `N` of `Ind`, given `dim X ≤ N`. -/
private theorem p732_step (N : ℕ) {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X)
    (hdim : DimLE (N : ℤ) X)
    (ih : ∀ (Y : Type u) [TopologicalSpace Y], IsMetrizable Y → DimLE ((N : ℤ) - 1) Y →
      IndLargeLEShift N Y)
    (A V : Set X) (hA : IsClosed A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ K : Set X, IsOpen K ∧ A ⊆ K ∧ K ⊆ V ∧ IndLargeLEShift N ↥(frontier K) := by
  obtain ⟨ρ0, hρ0⟩ := id hX
  have hB : IsClosed Vᶜ := hV.isClosed_compl
  have hAB : Disjoint A Vᶜ := Set.disjoint_left.2 fun x hxA hxB => hxB (hAV hxA)
  have hMS : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have : NormalSpace X := inferInstance
  obtain ⟨g, hg0, hg1, _⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  have hρ' : IsMetricOn (fun x y => ρ0 x y + |g x - g y|) :=
    p732_isMetricOn_add hρ0 g.continuous
  have hdist : ∀ p ∈ A, ∀ q ∈ Vᶜ, 1 ≤ ρ0 p q + |g p - g q| := by
    intro p hp q hq
    have h1 : g p = 0 := by simpa using hg0 hp
    have h2 : g q = 1 := by simpa using hg1 hq
    have h3 := hρ0.1.1.2.1 p q
    rw [h1, h2]
    norm_num
    linarith
  have h12 := ((metrizable_dim_le_tfae hX N).out 1 2).1 ((dim_le_iff X N).2 hdim)
  obtain ⟨𝒰, h𝒰⟩ := h12 _ hρ'
  have hidx : ∀ m : ℕ, Nat.succPNat m + 1 = Nat.succPNat (m + 1) := fun m => PNat.eq (by simp)
  have hcast : ∀ m : ℕ, (((Nat.succPNat m : ℕ+) : ℕ) : ℝ) = (m : ℝ) + 1 := fun m => by simp
  obtain ⟨K, M, hKo, hMo, hAK, hBM, hKM, hfr, 𝒲, hcov', hcnt, hdm, hrf⟩ :=
    p732_core hρ' (fun m => 𝒰 (Nat.succPNat m)) N A Vᶜ hAB hdist
      (fun m => (h𝒰 (Nat.succPNat m)).1.1)
      (fun m U hU => (h𝒰 (Nat.succPNat m)).1.2 U hU)
      (fun m => (h𝒰 (Nat.succPNat m)).2.1)
      (fun m x G hG => p732_count_of_ordSet (h𝒰 (Nat.succPNat m)).2.2.1 x G hG)
      (fun m U hU => by
        obtain ⟨c, hc, hc'⟩ := (h𝒰 (Nat.succPNat m)).2.2.2.1 U hU
        refine ⟨c, ?_, hc'⟩
        rw [hcast m] at hc
        exact hc)
      (fun m U hU => (h𝒰 (Nat.succPNat m)).2.2.2.2 U (by rw [hidx m]; exact hU))
  have hKV : K ⊆ V := fun x hxK => by_contra fun hxV => Set.disjoint_left.1 hKM hxK (hBM hxV)
  have hLmet : IsMetrizable ↥((K ∪ M)ᶜ) := isMetrizable_subset hX _
  have hdimL : DimLE ((N : ℤ) - 1) ↥((K ∪ M)ᶜ) := by
    by_cases hN0 : N = 0
    · subst hN0
      have hemp : IsEmpty ↥((K ∪ M)ᶜ) := by
        refine ⟨fun y => ?_⟩
        have hcv : ⋃₀ 𝒲 0 = univ := (hcov' 0).1
        have hy : y ∈ ⋃₀ 𝒲 0 := by
          rw [hcv]
          exact Set.mem_univ _
        obtain ⟨W, hW, hyW⟩ := Set.mem_sUnion.1 hy
        have hb := hcnt 0 y {W} (fun V' hV' => by
          rw [Finset.mem_singleton] at hV'
          rw [hV']
          exact ⟨hW, hyW⟩)
        simp at hb
      have hneg := p732_dimLE_neg_one ↥((K ∪ M)ᶜ)
      have hc : ((0 : ℕ) : ℤ) - 1 = -1 := by norm_num
      rw [hc]
      exact hneg
    · obtain ⟨j, rfl⟩ : ∃ j, N = j + 1 := ⟨N - 1, by omega⟩
      have hc : ((j + 1 : ℕ) : ℤ) - 1 = (j : ℤ) := by push_cast; ring
      rw [hc]
      exact p732_dimLE_of_seq hLmet j (p732_restrict_isMetricOn hρ' _) 𝒲 hcov' hcnt
        (fun j => hdm j) hrf
  have hIL := ih ↥((K ∪ M)ᶜ) hLmet hdimL
  have hcl : IsClosedEmbedding (Set.codRestrict (Subtype.val : ↥(frontier K) → X) ((K ∪ M)ᶜ)
      (fun y => hfr y.2)) :=
    p732_codRestrict (IsClosed.isClosedEmbedding_subtypeVal isClosed_frontier) _ _
  exact ⟨K, hKo, hAK, hKV, p732_indLargeLEShift_closed N _ _ _ hcl hIL⟩

/-- Level form of the Katětov-Morita inequality `Ind X ≤ dim X`, by induction on the level. -/
private theorem p732_ind_le_dim_level (k : ℕ) :
    ∀ (X : Type u) [TopologicalSpace X], IsMetrizable X → DimLE ((k : ℤ) - 1) X →
      IndLargeLEShift k X := by
  induction k with
  | zero =>
    intro X _ _ hdim
    have hU : IsFunctionallyOpenCover (fun _ : Fin 1 => (univ : Set X)) :=
      ⟨Set.eq_univ_of_forall fun x => Set.mem_iUnion.2 ⟨0, Set.mem_univ x⟩,
        fun _ => ⟨fun _ => 1, continuous_const, by ext x; simp⟩⟩
    obtain ⟨m, V, hV, _, hord⟩ := hdim 1 (fun _ => univ) hU
    show IsEmpty X
    refine ⟨fun x => ?_⟩
    have hx : x ∈ ⋃ s, V s := by
      rw [hV.1]
      exact Set.mem_univ x
    obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hx
    have h2 : (⋂ t ∈ ({s} : Finset (Fin m)), V t) = ∅ := hord {s} (by simp)
    have hVs : V s = ∅ := by simpa using h2
    rw [hVs] at hs
    exact hs
  | succ N ih =>
    intro X _ hX hdim
    have hdim' : DimLE (N : ℤ) X := by
      have hc : ((N + 1 : ℕ) : ℤ) - 1 = (N : ℤ) := by push_cast; ring
      rw [hc] at hdim
      exact hdim
    intro A V hA hV hAV
    exact p732_step N hX hdim' (fun Y _ hY hd => ih Y hY hd) A V hA hV hAV

/-- `Ind X ≤ dim X` for a metrizable space. -/
private theorem p732_Ind_le_dim {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) :
    Ind X ≤ dim X := by
  classical
  by_cases h2 : ∃ k : ℕ, DimLE ((k : ℤ) - 1) X
  · have h1 : ∃ k : ℕ, IndLargeLEShift k X :=
      ⟨Nat.find h2, p732_ind_le_dim_level (Nat.find h2) X hX (Nat.find_spec h2)⟩
    unfold Ind dim levelValue
    rw [dite_eq_left h1, dite_eq_left h2]
    apply WithTop.coe_le_coe.2
    have hle : Nat.find h1 ≤ Nat.find h2 :=
      Nat.find_min' h1 (p732_ind_le_dim_level _ X hX (Nat.find_spec h2))
    omega
  · unfold dim levelValue
    rw [dite_eq_right h2]
    exact le_top

/-- Engelking 7.3.2 (Katětov-Morita theorem): for a metrizable space, the Brouwer-Čech dimension
`Ind` and the Čech-Lebesgue covering dimension `dim` coincide. -/
theorem Ind_eq_dim_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) :
    Ind X = dim X := by
  have hMS : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have hN : IsNormalSpace X := isNormalSpace_iff_t4Space.2 inferInstance
  exact le_antisymm (p732_Ind_le_dim hX) (dim_le_Ind_of_isNormalSpace hN)

end Engelking

end I7_3_2

section I7_3_5

open Set Topology
namespace Engelking

universe u

/-- Engelking 7.3.5 (σ-locally finite sum theorem): if a metrizable space `X` has a σ-locally finite
closed cover `F` such that every member `F s` has `Ind ≤ n`, then `Ind X ≤ n`. -/
theorem Ind_le_of_isMetrizable_of_isSigmaLocallyFiniteClosedCover {S : Type*} {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) (F : S → Set X)
    (hcov : IsClosedCover F) (hsig : IsSigmaLocallyFiniteFamily F)
    (n : ℕ) (hF : ∀ s, Ind ↥(F s) ≤ ((n : ℤ) : WithTop ℤ)) :
    Ind X ≤ ((n : ℤ) : WithTop ℤ) := by
  -- A metrizable space is normal.
  have hN : IsNormalSpace X := by
    rw [isMetrizable_iff_metrizableSpace] at hX
    exact isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩
  -- Each member `F s` is metrizable, so `Ind (F s) = dim (F s)` by 7.3.2.
  have hdimF : ∀ s, dim ↥(F s) ≤ ((n : ℤ) : WithTop ℤ) := fun s => by
    rw [← Ind_eq_dim_of_isMetrizable (isMetrizable_subset hX (F s))]
    exact hF s
  -- Index the cover by the family of its members, which lives in `Type u`.
  let G : Set.range F → Set X := fun t => t.1
  have hGcov : IsClosedCover G := by
    refine ⟨?_, ?_⟩
    · have hcov1 : ⋃ s, F s = univ := hcov.1
      refine Set.eq_univ_of_forall fun x => ?_
      have hx : x ∈ ⋃ s, F s := by
        rw [hcov1]
        exact Set.mem_univ x
      obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hx
      exact Set.mem_iUnion.2 ⟨⟨F s, Set.mem_range_self s⟩, hs⟩
    · intro t
      obtain ⟨s, hs⟩ := t.2
      have h := hcov.2 s
      rw [hs] at h
      exact h
  obtain ⟨C, hCl, hCcov⟩ := hsig
  have hGsig : IsSigmaLocallyFiniteFamily G := by
    refine ⟨fun n => {t | ∃ s ∈ C n, F s = t.1}, fun m x => ?_, fun t => ?_⟩
    · obtain ⟨U, hU, hfin⟩ := hCl m x
      refine ⟨U, hU, ?_⟩
      refine Set.Finite.of_finite_image
        (f := fun idx : {t : Set.range F // ∃ s ∈ C m, F s = t.1} => (idx.1.1 : Set X)) ?_ ?_
      · refine (hfin.image (fun s : C m => F s)).subset ?_
        rintro _ ⟨idx, hidx, rfl⟩
        obtain ⟨s, hsC, hs⟩ := idx.2
        refine ⟨⟨s, hsC⟩, ?_, hs⟩
        show (U ∩ F s).Nonempty
        rw [hs]
        exact hidx
      · exact fun a _ b _ h => Subtype.val_injective (Subtype.val_injective h)
    · obtain ⟨s, hs⟩ := t.2
      obtain ⟨m, hm⟩ := hCcov s
      exact ⟨m, s, hm, hs⟩
  have hdimG : ∀ t : Set.range F, dim ↥(G t) ≤ ((n : ℤ) : WithTop ℤ) := by
    intro t
    obtain ⟨s, hs⟩ := t.2
    have h := hdimF s
    rw [hs] at h
    exact h
  -- Sum theorem for dimension (from 7.2.1 and 7.2.3), then 7.3.2 for `X`.
  rw [Ind_eq_dim_of_isMetrizable hX]
  exact dim_le_of_sigmaLocallyFinite_closed_cover hN G hGcov hGsig n hdimG

end Engelking

end I7_3_5

section I7_3_7

open Set Topology
namespace Engelking

universe u

/-- Helper: if `B` is closed in the subspace `Z` and `x ∈ Z` lies in the closure (in `X`) of the
image of `B`, then `x` (viewed in `Z`) lies in `B`. -/
private theorem mem_of_mem_closure_image_of_isClosed {X : Type u} [TopologicalSpace X] {Z : Set X}
    {B : Set Z} (hB : IsClosed B) {x : X} (hx : x ∈ Z)
    (hcl : x ∈ closure (Subtype.val '' B)) : (⟨x, hx⟩ : Z) ∈ B := by
  have h : closure B = Subtype.val ⁻¹' closure (Subtype.val '' B) :=
    Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image B
  have hm : (⟨x, hx⟩ : Z) ∈ closure B := by
    rw [h]
    exact hcl
  rwa [hB.closure_eq] at hm

/-- Engelking 7.3.7. In a metrizable space `X`, if a subspace `Z` has Brouwer-Čech dimension `Ind Z ≤ 0`,
then for every closed `A ⊆ X` and open `V ⊇ A` there is an open `U` with `A ⊆ U`, `closure U ⊆ V`
and `Z` disjoint from the frontier of `U`. -/
theorem exists_isOpen_subset_closure_subset_disjoint_frontier_of_Ind_subspace_le_zero
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (Z : Set X)
    (hZ : Ind ↥Z ≤ ((0 : ℤ) : WithTop ℤ))
    (A V : Set X) (hA : IsClosed A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ V ∧ Z ∩ frontier U = ∅ := by
  -- A metrizable space is perfectly normal, hence hereditarily normal, hence T5.
  have hPN : IsPerfectlyNormal X := isPerfectlyNormal_of_isMetrizable hX
  have hHN : IsHereditarilyNormal X := isHereditarilyNormal_of_isPerfectlyNormal X hPN
  have hT5 : T5Space X := isT5Space_iff_t5Space.1 hHN
  -- Nested open sets `A ⊆ W1`, `closure W1 ⊆ W2`, `closure W2 ⊆ V`.
  obtain ⟨W2, hW2o, hAW2, hcW2⟩ := normal_exists_closure_subset hA hV hAV
  obtain ⟨W1, hW1o, hAW1, hcW1⟩ := normal_exists_closure_subset hA hW2o hAW2
  -- `Ind Z ≤ 0` gives, for the closed set `closure W1 ∩ Z` and open `W2 ∩ Z`, a clopen `U0` in `Z`.
  have hIZ : IndLargeLEShift 1 ↥Z := (Ind_le_iff (↥Z) 0).1 (by simpa using hZ)
  obtain ⟨U0, hU0o, hAZU0, hU0VZ, hfr⟩ :=
    hIZ (Subtype.val ⁻¹' closure W1) (Subtype.val ⁻¹' W2)
      (isClosed_closure.preimage continuous_subtypeVal)
      (hW2o.preimage continuous_subtypeVal)
      (fun z hz => hcW1 hz)
  have hfr' : IsEmpty ↥(frontier U0) := hfr
  have hfr0 : frontier U0 = ∅ := Set.isEmpty_coe_sort.1 hfr'
  -- `U0` is closed in `Z`.
  have hU0cl : ∀ z : Z, z ∈ closure U0 → z ∈ U0 := by
    intro z hz
    by_contra hn
    have hmem : z ∈ frontier U0 := ⟨hz, by rw [hU0o.interior_eq]; exact hn⟩
    simp [hfr0] at hmem
  -- Membership in `W0 := Subtype.val '' U0` in terms of `Z`.
  have hmemW0 : ∀ z : Z, (z : X) ∈ Subtype.val '' U0 ↔ z ∈ U0 := by
    intro z
    constructor
    · rintro ⟨z', hz', h⟩
      rwa [Subtype.ext h] at hz'
    · intro h
      exact ⟨z, h, rfl⟩
  -- (fa) points of `Z` in `closure W1` lie in `W0`.
  have hfa : ∀ x (hx : x ∈ Z), x ∈ closure W1 → x ∈ Subtype.val '' U0 :=
    fun x hx hcl => (hmemW0 ⟨x, hx⟩).2 (hAZU0 (show (⟨x, hx⟩ : Z) ∈ Subtype.val ⁻¹' closure W1 from hcl))
  -- (fb) `W0 ⊆ W2`, hence `closure W0 ⊆ V`.
  have hfb : Subtype.val '' U0 ⊆ W2 := by
    rintro _ ⟨z, hz, rfl⟩
    exact hU0VZ hz
  have hWV : Subtype.val '' U0 ⊆ V := fun y hy => hcW2 (subset_closure (hfb hy))
  have hcWV : closure (Subtype.val '' U0) ⊆ V := (closure_mono hfb).trans hcW2
  -- (fc) points of `Z` in `closure W0` lie in `W0`.
  have hfc : ∀ x (hx : x ∈ Z), x ∈ closure (Subtype.val '' U0) → x ∈ Subtype.val '' U0 :=
    fun x hx hcl => (hmemW0 ⟨x, hx⟩).2 (hU0cl _ (mem_of_mem_closure_image_of_isClosed
      isClosed_closure hx (closure_mono (Set.image_mono subset_closure) hcl)))
  -- (g) the set `Z \ W0` stays away from `W1`.
  have hg1 : closure (Subtype.val '' U0ᶜ) ⊆ W1ᶜ := by
    refine closure_minimal ?_ hW1o.isClosed_compl
    rintro _ ⟨z, hz, rfl⟩ hW1
    exact hz ((hmemW0 z).1 (hfa (z : X) z.2 (subset_closure hW1)))
  -- The two sets to be separated.
  have hST : AreSeparated (A ∪ Subtype.val '' U0) (Vᶜ ∪ Subtype.val '' U0ᶜ) := by
    unfold AreSeparated
    refine ⟨?_, ?_⟩
    · -- (A ∪ W0) ∩ closure (V^c ∪ (Z \ W0)) = ∅
      rw [Set.eq_empty_iff_forall_notMem]
      rintro x ⟨hxS, hxT⟩
      rw [closure_union, hV.isClosed_compl.closure_eq] at hxT
      rcases hxS with hxA | hxW
      · rcases hxT with hxV | hxc
        · exact hxV (hAV hxA)
        · exact hg1 hxc (hAW1 hxA)
      · rcases hxW with ⟨z, hz, rfl⟩
        rcases hxT with hxV | hxc
        · exact hxV (hWV ⟨z, hz, rfl⟩)
        · exact (mem_of_mem_closure_image_of_isClosed hU0o.isClosed_compl z.2 hxc) hz
    · -- closure (A ∪ W0) ∩ (V^c ∪ (Z \ W0)) = ∅
      rw [Set.eq_empty_iff_forall_notMem]
      rintro x ⟨hxS, hxT⟩
      rw [closure_union, hA.closure_eq] at hxS
      rcases hxS with hxA | hxcl
      · rcases hxT with hxV | ⟨z, hz, rfl⟩
        · exact hxV (hAV hxA)
        · exact hz ((hmemW0 z).1 (hfa (z : X) z.2 (subset_closure (hAW1 hxA))))
      · rcases hxT with hxV | ⟨z, hz, rfl⟩
        · exact hxV (hcWV hxcl)
        · exact hz ((hmemW0 z).1 (hfc (z : X) z.2 hxcl))
  -- Separate by open sets `U ⊇ A ∪ W0` and `V' ⊇ Vᶜ ∪ (Z \ W0)` (hereditary normality).
  obtain ⟨U, V', hU, hV', hSU, hTV', hUV'⟩ :=
    (isHereditarilyNormal_iff_forall_areSeparated X hT5.toT1Space).1 hHN _ _ hST
  have hcl : closure U ⊆ V'ᶜ :=
    closure_minimal (fun u hu hv => (Set.eq_empty_iff_forall_notMem.1 hUV') u ⟨hu, hv⟩)
      hV'.isClosed_compl
  refine ⟨U, hU, fun x hx => hSU (Set.mem_union_left _ hx), ?_, ?_⟩
  · intro x hx
    by_contra hxV
    exact hcl hx (hTV' (Set.mem_union_left _ hxV))
  · rw [Set.eq_empty_iff_forall_notMem]
    rintro x ⟨hxZ, hxfr⟩
    obtain ⟨hxcl, hxint⟩ : x ∈ closure U ∧ x ∉ interior U := hxfr
    rw [hU.interior_eq] at hxint
    by_cases hxW : x ∈ Subtype.val '' U0
    · exact hxint (hSU (Set.mem_union_right _ hxW))
    · have hxZ' : (⟨x, hxZ⟩ : Z) ∈ U0ᶜ := fun h => hxW ((hmemW0 ⟨x, hxZ⟩).2 h)
      exact hcl hxcl (hTV' (Set.mem_union_right _ ⟨⟨x, hxZ⟩, hxZ', rfl⟩))

end Engelking

end I7_3_7

section I7_3_8

open Set Topology
namespace Engelking

universe u

/-- Helper: `Ind` is never below `-1`. -/
private theorem neg_one_le_Ind_aux_I7_3_8 (X : Type u) [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := by
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: the bound `Ind X ≤ n - 1` is the level condition `IndLargeLEShift n X`. -/
private theorem Ind_le_pred_iff_aux (X : Type u) [TopologicalSpace X] (n : ℕ) :
    Ind X ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) ↔ IndLargeLEShift n X := by
  cases n with
  | zero =>
    have h : ((0 : ℕ) : ℤ) - 1 = -1 := by norm_num
    rw [h]
    constructor
    · intro hle
      exact (Ind_eq_neg_one_iff X).1 (le_antisymm hle (neg_one_le_Ind_aux_I7_3_8 X))
    · intro h0
      exact ((Ind_eq_neg_one_iff X).2 h0).le
  | succ k =>
    have h : ((k + 1 : ℕ) : ℤ) - 1 = (k : ℤ) := by push_cast; ring
    rw [h]
    exact Ind_le_iff X k

/-- Helper: a subset `F ⊆ Y` of a subspace `Y` is homeomorphic to its preimage in `Y`. -/
private theorem homeomorphic_preimage_subtype_aux {X : Type u} [TopologicalSpace X] (Y F : Set X)
    (hF : F ⊆ Y) : Homeomorphic ↥(Subtype.val ⁻¹' F : Set ↥Y) ↥F := by
  refine homeomorphic_iff_nonempty.2 ⟨{
    toFun := fun y => ⟨y.1.1, y.2⟩
    invFun := fun x => ⟨⟨x.1, hF x.2⟩, x.2⟩
    left_inv := fun y => rfl
    right_inv := fun x => rfl
    continuous_toFun := Continuous.subtype_mk (continuous_subtypeVal.comp continuous_subtypeVal) _
    continuous_invFun := Continuous.subtype_mk (Continuous.subtype_mk continuous_subtypeVal _) _ }⟩

/-- Helper: the family of sets `range A` of a locally finite indexed family is locally finite. -/
private theorem locFinSet_range_aux {X : Type u} [TopologicalSpace X] {S : Type*} {A : S → Set X}
    (h : LocallyFiniteFamily A) : LocallyFiniteSet (Set.range A) := by
  unfold LocallyFiniteSet
  unfold LocallyFiniteFamily at h ⊢
  intro x
  obtain ⟨U, hU, hfin⟩ := h x
  refine ⟨U, hU, ?_⟩
  refine (hfin.image (fun s : S => (⟨A s, s, rfl⟩ : ↥(Set.range A)))).subset ?_
  rintro ⟨_, s, rfl⟩ hB
  exact ⟨s, hB, rfl⟩

/-- Helper: shrinking a locally finite family of sets gives a locally finite family. -/
private theorem locFinFamily_of_sub_aux {X : Type u} [TopologicalSpace X] {S : Type*}
    {A B : S → Set X} (h : LocallyFiniteFamily A) (hsub : ∀ s, B s ⊆ A s) :
    LocallyFiniteFamily B := by
  unfold LocallyFiniteFamily at h ⊢
  intro x
  obtain ⟨U, hU, hfin⟩ := h x
  refine ⟨U, hU, hfin.subset ?_⟩
  intro s hs
  obtain ⟨y, hy1, hy2⟩ := hs
  exact ⟨y, hy1, hsub s hy2⟩

/-- Helper: the traces on a subspace `Y` of a locally finite set of sets form a locally finite set. -/
private theorem locFinSet_preimage_aux {X : Type u} [TopologicalSpace X] (Y : Set X)
    {𝓕 : Set (Set X)} (h : LocallyFiniteSet 𝓕) :
    LocallyFiniteSet ((fun U : Set X => (Subtype.val ⁻¹' U : Set ↥Y)) '' 𝓕) := by
  unfold LocallyFiniteSet LocallyFiniteFamily at h ⊢
  intro y
  obtain ⟨N, hN, hfin⟩ := h y.1
  refine ⟨Subtype.val ⁻¹' N, ⟨hN.1.preimage continuous_subtypeVal, hN.2⟩, ?_⟩
  refine (hfin.image (fun A : ↥𝓕 =>
    (⟨Subtype.val ⁻¹' A.1, A.1, A.2, rfl⟩ :
      ↥((fun U : Set X => (Subtype.val ⁻¹' U : Set ↥Y)) '' 𝓕)))).subset ?_
  intro s hs
  obtain ⟨z, hz1, hz2⟩ := hs
  obtain ⟨A, hA, hAeq⟩ := s.2
  have hzA : z.1 ∈ A := by
    have hz2' : z ∈ (s.1 : Set ↥Y) := hz2
    rw [← hAeq] at hz2'
    exact hz2'
  exact ⟨⟨A, hA⟩, ⟨z.1, hz1, hzA⟩, Subtype.ext hAeq⟩

/-- Helper: (i) implies (ii). Locally finite covers by small balls are shrunk to closed covers, and
each closed piece is separated from the complement of a slightly larger open set with small frontier. -/
private theorem part_i_to_ii {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ)
    (hI : Ind X ≤ ((n : ℤ) : WithTop ℤ)) :
    ∃ B : Set (Set X), IsBase B ∧ IsSigmaLocallyFiniteSet B ∧
        ∀ U ∈ B, Ind ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  have hI' : IndLargeLEShift (n + 1) X := (Ind_le_iff X n).1 hI
  have hX' := hX
  obtain ⟨ρ, hρ, hτ⟩ := hX'
  have hopen : ∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ r > 0, ∀ y, ρ x y < r → y ∈ U := by
    intro U
    subst hτ
    exact Iff.rfl
  have hpm : IsPseudometric ρ := hρ.1
  obtain ⟨hself, hnonneg, hsymm, htri⟩ := hpm
  have hball : ∀ c r, IsOpen (openBall ρ c r) := by
    intro c r
    rw [hopen]
    intro x hx
    have hcx : ρ c x < r := hx
    refine ⟨r - ρ c x, by linarith, fun y hy => ?_⟩
    show ρ c y < r
    have := htri c x y
    linarith
  -- Locally finite open covers by small balls (5.1.3 gives a refinement of the ball cover).
  have hsmall : ∀ i : ℕ, ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ LocallyFiniteSet 𝒱 ∧
      ∀ V ∈ 𝒱, ∃ c, V ⊆ openBall ρ c (1 / ((i : ℝ) + 1)) := by
    intro i
    have hA : IsOpenCover (fun c : X => openBall ρ c (1 / ((i : ℝ) + 1))) := by
      refine ⟨?_, fun c => hball c _⟩
      show (⋃ c : X, openBall ρ c (1 / ((i : ℝ) + 1))) = univ
      apply eq_univ_of_forall
      intro x
      refine mem_iUnion.2 ⟨x, ?_⟩
      show ρ x x < 1 / ((i : ℝ) + 1)
      rw [hself]
      positivity
    obtain ⟨_, hpc⟩ := isParacompact_of_isMetrizable hX
    obtain ⟨T, B, hBc, hBr, hBlf⟩ := hpc X _ hA
    refine ⟨range B, ⟨?_, ?_⟩, locFinSet_range_aux hBlf, ?_⟩
    · show ⋃₀ range B = univ
      rw [sUnion_range]
      exact hBc.1
    · rintro _ ⟨t, rfl⟩
      exact hBc.2 t
    · rintro _ ⟨t, rfl⟩
      obtain ⟨c, hc⟩ := hBr t
      exact ⟨c, hc⟩
  choose 𝒱 h𝒱 hlf hcen using hsmall
  have hN : IsNormalSpace X := by
    have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
    exact isNormalSpace_iff_t4Space.2 inferInstance
  -- Closed shrinkings of the covers.
  have hshr : ∀ i : ℕ, ∃ W : ↥(𝒱 i) → Set X, IsOpenCover W ∧ ∀ s, closure (W s) ⊆ s.1 := by
    intro i
    have hcov : IsOpenCover (fun s : ↥(𝒱 i) => s.1) := by
      refine ⟨?_, fun s => (h𝒱 i).2 s.1 s.2⟩
      show (⋃ s : ↥(𝒱 i), s.1) = univ
      have hc := (h𝒱 i).1
      unfold IsCoverSet at hc
      ext x
      simp only [mem_iUnion, mem_univ, iff_true]
      have hx : x ∈ ⋃₀ 𝒱 i := by
        rw [hc]
        exact mem_univ x
      obtain ⟨V, hV, hxV⟩ := hx
      exact ⟨⟨V, hV⟩, hxV⟩
    have hpf : PointFinite (fun s : ↥(𝒱 i) => s.1) := by
      unfold PointFinite
      intro x
      have hlf' := hlf i
      unfold LocallyFiniteSet LocallyFiniteFamily at hlf'
      obtain ⟨U, hU, hfin⟩ := hlf' x
      exact hfin.subset fun s hs => ⟨x, hU.2, hs⟩
    exact exists_isOpenCover_closure_subset_of_pointFinite hN (fun s : ↥(𝒱 i) => s.1) hcov hpf
  choose W hW using hshr
  -- Each closed shrinking piece sits in an open set with `Ind` of frontier at most `n - 1`.
  have hstep : ∀ (i : ℕ) (s : ↥(𝒱 i)), ∃ U : Set X, IsOpen U ∧ closure (W i s) ⊆ U ∧
      U ⊆ s.1 ∧ IndLargeLEShift n ↥(frontier U) := by
    intro i s
    obtain ⟨U, hUo, hFU, hUV, hk⟩ :=
      hI' (closure (W i s)) s.1 isClosed_closure ((h𝒱 i).2 s.1 s.2) ((hW i).2 s)
    exact ⟨U, hUo, hFU, hUV, hk⟩
  choose Uf hUo hFU hUV hfr using hstep
  refine ⟨⋃ i, Set.range (Uf i), ?_, ?_, ?_⟩
  · -- the union is a base
    refine ⟨?_, ?_⟩
    · intro U hU
      obtain ⟨i, hi⟩ := mem_iUnion.1 hU
      obtain ⟨s, rfl⟩ := hi
      exact hUo i s
    · intro V hV _
      have key : ∀ x ∈ V, ∃ U ∈ (⋃ i, Set.range (Uf i)), x ∈ U ∧ U ⊆ V := by
        intro x hx
        obtain ⟨r, hr, hball'⟩ := (hopen V).1 hV x hx
        obtain ⟨n', hn'⟩ := exists_nat_one_div_lt (half_pos hr)
        have heq : (⋃ s, W n' s) = univ := (hW n').1.1
        have hcovx : x ∈ ⋃ s, W n' s := by
          rw [heq]
          exact mem_univ x
        obtain ⟨s, hs⟩ := mem_iUnion.1 hcovx
        have hxU : x ∈ Uf n' s := hFU n' s (subset_closure hs)
        obtain ⟨c, hc⟩ := hcen n' s.1 s.2
        have hxc : ρ c x < 1 / ((n' : ℝ) + 1) := hc (hUV n' s hxU)
        refine ⟨Uf n' s, mem_iUnion.2 ⟨n', mem_range.2 ⟨s, rfl⟩⟩, hxU, ?_⟩
        intro y hy
        have hyc : ρ c y < 1 / ((n' : ℝ) + 1) := hc (hUV n' s hy)
        have h1 := htri x c y
        have h2 := hsymm x c
        apply hball' y
        linarith
      refine ⟨{U | U ∈ (⋃ i, Set.range (Uf i)) ∧ U ⊆ V}, fun U hU => hU.1, ?_⟩
      ext x
      constructor
      · intro hx
        obtain ⟨U, hU, hxU, hUV'⟩ := key x hx
        exact mem_sUnion.2 ⟨U, ⟨hU, hUV'⟩, hxU⟩
      · intro hx
        obtain ⟨U, hU, hxU⟩ := mem_sUnion.1 hx
        exact hU.2 hxU
  · exact ⟨fun i => Set.range (Uf i), fun i => locFinSet_range_aux
      (locFinFamily_of_sub_aux (A := fun s : ↥(𝒱 i) => (s : Set X)) (hlf i) (fun s => hUV i s)), rfl⟩
  · intro U hU
    obtain ⟨i, hi⟩ := mem_iUnion.1 hU
    obtain ⟨s, rfl⟩ := hi
    exact (Ind_le_pred_iff_aux _ n).2 (hfr i s)

/-- Helper: (ii) implies (iii), with `Y` the union of the frontiers and `Z = X \ Y`. -/
private theorem part_ii_to_iii {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ)
    (B : Set (Set X)) (hB : IsBase B) (hσ : IsSigmaLocallyFiniteSet B)
    (hfr : ∀ U ∈ B, Ind ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ)) :
    ∃ Y Z : Set X, Y ∪ Z = univ ∧ Ind ↥Y ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) ∧
      Ind ↥Z ≤ ((0 : ℤ) : WithTop ℤ) := by
  obtain ⟨F, hF, hBF⟩ := hσ
  obtain ⟨Y, hYdef⟩ : ∃ Y : Set X, Y = ⋃ U ∈ B, frontier U := ⟨_, rfl⟩
  have hYmem : ∀ x, x ∈ Y ↔ ∃ U ∈ B, x ∈ frontier U := by
    intro x
    rw [hYdef]
    simp only [mem_iUnion, exists_prop]
  have hFrY : ∀ U ∈ B, frontier U ⊆ Y := by
    intro U hU x hx
    exact (hYmem x).2 ⟨U, hU, hx⟩
  refine ⟨Y, Yᶜ, Set.union_compl_self Y, ?_, ?_⟩
  · -- Ind Y ≤ n - 1
    rcases n with _ | k
    · have hE : IsEmpty ↥Y := ⟨fun y => by
        obtain ⟨U, hU, hyU⟩ := (hYmem y.1).1 y.2
        have hEU : IsEmpty ↥(frontier U) := (Ind_le_pred_iff_aux _ 0).1 (hfr U hU)
        exact hEU.false ⟨y.1, hyU⟩⟩
      exact (Ind_le_pred_iff_aux _ 0).2 hE
    · have e : (((k + 1 : ℕ) : ℤ) - 1 : ℤ) = (k : ℤ) := by push_cast; ring
      rw [e]
      have hcov : IsClosedCover (fun s : ↥B => (Subtype.val ⁻¹' frontier s.1 : Set ↥Y)) := by
        refine ⟨?_, fun s => isClosed_frontier.preimage continuous_subtypeVal⟩
        show (⋃ s : ↥B, (Subtype.val ⁻¹' frontier s.1 : Set ↥Y)) = univ
        ext y
        simp only [mem_iUnion, mem_univ, iff_true, mem_preimage]
        obtain ⟨U, hU, hyU⟩ := (hYmem y.1).1 y.2
        exact ⟨⟨U, hU⟩, hyU⟩
      have hsig : IsSigmaLocallyFiniteFamily
          (fun s : ↥B => (Subtype.val ⁻¹' frontier s.1 : Set ↥Y)) := by
        refine ⟨fun m => {s : ↥B | s.1 ∈ F m}, fun m => ?_, ?_⟩
        · have hFm := hF m
          unfold LocallyFiniteSet LocallyFiniteFamily at hFm
          unfold LocallyFiniteFamily
          intro y
          obtain ⟨N, hN, hfin⟩ := hFm y.1
          refine ⟨Subtype.val ⁻¹' N, ⟨hN.1.preimage continuous_subtypeVal, hN.2⟩, ?_⟩
          have hinj : Function.Injective
              (fun s : ↥({s : ↥B | s.1 ∈ F m}) => (⟨s.1.1, s.2⟩ : ↥(F m))) := by
            intro s t hst
            have h1 : s.1.1 = t.1.1 := congrArg (fun p : ↥(F m) => (p : Set X)) hst
            exact Subtype.ext (Subtype.ext h1)
          refine (Set.Finite.preimage hinj.injOn hfin).subset ?_
          intro s hs
          obtain ⟨z, hz1, hz2⟩ := hs
          have hzf : (z : X) ∈ frontier s.1.1 := hz2
          have hzc : (z : X) ∈ closure s.1.1 := frontier_subset_closure hzf
          exact mem_closure_iff.1 hzc N hN.1 hz1
        · intro s
          have hs : s.1 ∈ ⋃ n, F n := by
            rw [← hBF]
            exact s.2
          obtain ⟨m, hm⟩ := mem_iUnion.1 hs
          exact ⟨m, hm⟩
      have hFk : ∀ s : ↥B, Ind ↥(Subtype.val ⁻¹' frontier s.1 : Set ↥Y) ≤ ((k : ℤ) : WithTop ℤ) := by
        intro s
        have h1 := hfr s.1 s.2
        rw [e] at h1
        rw [Ind_eq_of_homeomorphic (homeomorphic_preimage_subtype_aux Y (frontier s.1)
          (hFrY s.1 s.2))]
        exact h1
      exact Ind_le_of_isMetrizable_of_isSigmaLocallyFiniteClosedCover (isMetrizable_subset hX Y)
        _ hcov hsig k hFk
  · -- Ind Yᶜ ≤ 0
    have hZM : IsMetrizable ↥Yᶜ := isMetrizable_subset hX Yᶜ
    obtain ⟨B', hB'def⟩ : ∃ B' : Set (Set ↥Yᶜ),
        B' = (fun U : Set X => (Subtype.val ⁻¹' U : Set ↥Yᶜ)) '' B := ⟨_, rfl⟩
    have hB'open : ∀ W ∈ B', IsOpen W := by
      intro W hW
      rw [hB'def] at hW
      obtain ⟨U, hU, rfl⟩ := hW
      exact (hB.1 U hU).preimage continuous_subtypeVal
    have hB'base : IsBase B' := by
      refine ⟨hB'open, ?_⟩
      intro V hV _
      obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hV
      refine ⟨{W | W ∈ B' ∧ W ⊆ Subtype.val ⁻¹' O}, fun W hW => hW.1, ?_⟩
      ext z
      constructor
      · intro hz
        have hz' : (z : X) ∈ O := hz
        obtain ⟨A', hA'B, hOA'⟩ := hB.2 O hO ⟨z.1, hz'⟩
        have hzA : z.1 ∈ ⋃₀ A' := by
          rw [← hOA']
          exact hz'
        obtain ⟨U, hUA', hzU⟩ := mem_sUnion.1 hzA
        have hUB : U ∈ B := hA'B hUA'
        have hUO : U ⊆ O := by
          rw [hOA']
          exact subset_sUnion_of_mem hUA'
        refine mem_sUnion.2 ⟨Subtype.val ⁻¹' U, ⟨?_, fun y hy => hUO hy⟩, hzU⟩
        rw [hB'def]
        exact ⟨U, hUB, rfl⟩
      · intro hz
        obtain ⟨W, hW, hzW⟩ := mem_sUnion.1 hz
        exact hW.2 hzW
    have hB'σ : IsSigmaLocallyFiniteSet B' := by
      refine ⟨fun k => (fun U : Set X => (Subtype.val ⁻¹' U : Set ↥Yᶜ)) '' F k,
        fun k => locFinSet_preimage_aux Yᶜ (hF k), ?_⟩
      rw [hB'def, hBF, Set.image_iUnion]
    have hB'clopen : ∀ W ∈ B', IsClopen W := by
      intro W hW
      rw [hB'def] at hW
      obtain ⟨U, hU, rfl⟩ := hW
      have heq : (Subtype.val ⁻¹' U : Set ↥Yᶜ) = Subtype.val ⁻¹' closure U := by
        ext z
        constructor
        · intro hz
          exact subset_closure hz
        · intro hz
          by_contra hn
          have hfrU : (z : X) ∈ frontier U := ⟨hz, by rw [(hB.1 U hU).interior_eq]; exact hn⟩
          exact z.2 (hFrY U hU hfrU)
      refine ⟨?_, ?_⟩
      · show IsClosed (Subtype.val ⁻¹' U : Set ↥Yᶜ)
        rw [heq]
        exact isClosed_closure.preimage continuous_subtypeVal
      · exact (hB.1 U hU).preimage continuous_subtypeVal
    exact Ind_le_zero_of_isMetrizable_isSigmaLocallyFinite_clopen_base hZM hB'base hB'σ hB'clopen

/-- Helper: from (iii) to (i), using 7.3.7 and the closed subspace theorem 7.1.3. -/
private theorem part_iii_to_i {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ)
    (Y Z : Set X) (hcov : Y ∪ Z = univ) (hY : Ind ↥Y ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ))
    (hZ : Ind ↥Z ≤ ((0 : ℤ) : WithTop ℤ)) : Ind X ≤ ((n : ℤ) : WithTop ℤ) := by
  refine (Ind_le_iff X n).2 ?_
  have hNY : IsNormalSpace ↥Y := by
    have : TopologicalSpace.MetrizableSpace ↥Y :=
      isMetrizable_iff_metrizableSpace.1 (isMetrizable_subset hX Y)
    exact isNormalSpace_iff_t4Space.2 inferInstance
  show ∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V →
      ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift n ↥(frontier U)
  intro A V hA hV hAV
  obtain ⟨U, hUo, hAU, hcl, hdisj⟩ :=
    exists_isOpen_subset_closure_subset_disjoint_frontier_of_Ind_subspace_le_zero hX Z hZ A V
      hA hV hAV
  have hFY : frontier U ⊆ Y := by
    intro x hx
    rcases (show x ∈ Y ∪ Z by rw [hcov]; exact mem_univ x) with h | h
    · exact h
    · have hmem : x ∈ Z ∩ frontier U := ⟨h, hx⟩
      exact absurd hmem (Set.eq_empty_iff_forall_notMem.1 hdisj x)
  have hM : Ind ↥(Subtype.val ⁻¹' frontier U : Set ↥Y) ≤ Ind ↥Y :=
    Ind_closed_subspace_le hNY (Subtype.val ⁻¹' frontier U)
      (isClosed_frontier.preimage continuous_subtypeVal)
  have hfrU : Ind ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
    rw [← Ind_eq_of_homeomorphic (homeomorphic_preimage_subtype_aux Y (frontier U) hFY)]
    exact hM.trans hY
  exact ⟨U, hUo, hAU, subset_closure.trans hcl, (Ind_le_pred_iff_aux ↥(frontier U) n).1 hfrU⟩

/-- Engelking 7.3.8. For a metrizable space `X` and a natural number `n`, the Brouwer-Čech dimension
`Ind X` is at most `n` iff `X` has a σ-locally finite base whose members have boundaries of `Ind` at most `n - 1`
iff `X` is the union of a subspace of `Ind` at most `n - 1` and a subspace of `Ind` at most `0`.
The three conditions are stated here as the two equivalences `(i ↔ ii)` and `(ii ↔ iii)`. -/
theorem Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ) :
    (Ind X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∃ B : Set (Set X), IsBase B ∧ IsSigmaLocallyFiniteSet B ∧
        ∀ U ∈ B, Ind ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ)) ∧
    ((∃ B : Set (Set X), IsBase B ∧ IsSigmaLocallyFiniteSet B ∧
        ∀ U ∈ B, Ind ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ)) ↔
      ∃ Y Z : Set X, Y ∪ Z = univ ∧ Ind ↥Y ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) ∧
        Ind ↥Z ≤ ((0 : ℤ) : WithTop ℤ)) := by
  refine ⟨⟨fun h => part_i_to_ii hX n h, ?_⟩, ⟨?_, ?_⟩⟩
  · rintro ⟨B, hB, hσ, hfr⟩
    obtain ⟨Y, Z, hcov, hY, hZ⟩ := part_ii_to_iii hX n B hB hσ hfr
    exact part_iii_to_i hX n Y Z hcov hY hZ
  · rintro ⟨B, hB, hσ, hfr⟩
    exact part_ii_to_iii hX n B hB hσ hfr
  · rintro ⟨Y, Z, hcov, hY, hZ⟩
    exact part_i_to_ii hX n (part_iii_to_i hX n Y Z hcov hY hZ)

end Engelking

end I7_3_8

section I7_3_4

open Set Topology
namespace Engelking

universe u

/-- A metric on `X` that induces the topology restricts to a metric on a subspace `M` inducing its topology. -/
private theorem isMetricOn_restrict_aux {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (M : Set X) : IsMetricOn (restrictMetric ρ M) := by
  obtain ⟨hm, hτ⟩ := hρ
  refine ⟨isMetric_restrictMetric hm M, ?_⟩
  let m : MetricSpace X := hm.toMetricSpace
  have key : m.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› :=
    (IsMetric.toMetricSpace_topology hm).trans hτ
  have hdist : restrictMetric ρ M = (dist : M → M → ℝ) := rfl
  rw [hdist, metricTopology_dist]
  show _ = TopologicalSpace.induced Subtype.val ‹TopologicalSpace X›
  rw [← key]
  rfl

/-- The order of a family does not increase when the family is traced on a subspace. -/
private theorem ordSet_trace_aux {X : Type u} [TopologicalSpace X] (M : Set X) (𝒜 : Set (Set X)) (n : ℕ)
    (h : ordSet 𝒜 ≤ ((n : ℤ) : WithTop ℤ)) :
    ordSet ((fun W : Set X => (Subtype.val ⁻¹' W : Set M)) '' 𝒜) ≤ ((n : ℤ) : WithTop ℤ) := by
  classical
  unfold ordSet at h ⊢
  rw [ord_le_iff] at h ⊢
  intro F hF
  have hc : ∀ s : ((fun W : Set X => (Subtype.val ⁻¹' W : Set M)) '' 𝒜),
      ∃ A : 𝒜, Subtype.val ⁻¹' (A : Set X) = (s : Set M) := by
    rintro ⟨s, A, hA, rfl⟩
    exact ⟨⟨A, hA⟩, rfl⟩
  choose g hg using hc
  have hginj : Function.Injective g := by
    intro s t hst
    apply Subtype.ext
    rw [← hg s, ← hg t, hst]
  have hcard : (n : ℤ) + 2 ≤ ((F.image g).card : ℤ) := by
    rw [Finset.card_image_of_injective _ hginj]
    exact hF
  have hempty := h (F.image g) hcard
  rw [Set.eq_empty_iff_forall_notMem]
  intro x hx
  simp only [mem_iInter] at hx
  have hmem : x.1 ∈ ⋂ s ∈ F.image g, ((s : 𝒜) : Set X) := by
    simp only [mem_iInter, Finset.mem_image]
    rintro _ ⟨s, hs, rfl⟩
    have hxs := hx s hs
    rw [← hg s] at hxs
    exact hxs
  rw [hempty] at hmem
  exact hmem

private theorem dim_ge_neg_one_aux (X : Type u) [TopologicalSpace X] : ((-1 : ℤ) : WithTop ℤ) ≤ dim X := by
  unfold dim levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    omega
  · exact le_top

/-- Dimension monotonicity along subspaces, for natural bounds. -/
private theorem dim_subspace_le_of_nat_aux {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X)
    (M : Set X) (hM : IsMetrizable M) (n : ℕ) (h : dim X ≤ ((n : ℤ) : WithTop ℤ)) :
    dim M ≤ ((n : ℤ) : WithTop ℤ) := by
  have tX := metrizable_dim_le_tfae hX n
  have tM := metrizable_dim_le_tfae hM n
  obtain ⟨ρ, hρ, 𝒲, h𝒲⟩ := (tX.out 1 3).1 h
  apply (tM.out 3 1).1
  refine ⟨restrictMetric ρ M, isMetricOn_restrict_aux hρ M,
    fun i => (fun W : Set X => (Subtype.val ⁻¹' W : Set M)) '' 𝒲 i, fun i => ?_⟩
  obtain ⟨⟨hcov, hop⟩, hord, hdiam, href⟩ := h𝒲 i
  refine ⟨⟨?_, ?_⟩, ordSet_trace_aux M (𝒲 i) n hord, ?_, ?_⟩
  · unfold IsCoverSet at hcov ⊢
    refine Set.eq_univ_of_forall fun x => ?_
    have hx : x.1 ∈ ⋃₀ 𝒲 i := hcov ▸ mem_univ _
    obtain ⟨W, hW, hxW⟩ := hx
    exact ⟨_, ⟨W, hW, rfl⟩, hxW⟩
  · rintro _ ⟨W, hW, rfl⟩
    exact (hop W hW).preimage continuous_subtypeVal
  · rintro _ ⟨V, hV, rfl⟩
    obtain ⟨c, hc, hcV⟩ := hdiam V hV
    exact ⟨c, hc, fun x hx y hy => hcV _ hx _ hy⟩
  · unfold IsRefinement
    rintro ⟨_, W, hW, rfl⟩
    obtain ⟨V, hV⟩ := href ⟨W, hW⟩
    exact ⟨⟨_, V, V.2, rfl⟩, Set.preimage_mono hV⟩

/-- Engelking 7.3.4. For every subspace `M` of a metrizable space `X`, the Brouwer-Čech dimension of `M`
is at most that of `X`. -/
theorem Ind_subspace_le_Ind_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) (M : Set X) :
    Ind ↥M ≤ Ind X := by
  have hM : IsMetrizable M := isMetrizable_subset hX M
  rw [Ind_eq_dim_of_isMetrizable hM, Ind_eq_dim_of_isMetrizable hX]
  rcases eq_or_ne (dim X) ⊤ with htop | htop
  · rw [htop]; exact le_top
  obtain ⟨k, hk⟩ := WithTop.ne_top_iff_exists.1 htop
  have hk1 : -1 ≤ k := by
    have := dim_ge_neg_one_aux X
    rw [← hk] at this
    exact_mod_cast this
  rcases lt_or_ge k 0 with hneg | hnn
  · have hk' : k = -1 := by omega
    subst hk'
    rw [← hk]
    have hE : IsEmpty X := (dimLE_neg_one_iff X).1 ((dim_eq_neg_one_iff X).1 hk.symm)
    have : IsEmpty M := ⟨fun x => hE.false x.1⟩
    exact le_of_eq ((dim_eq_neg_one_iff M).2 ((dimLE_neg_one_iff M).2 inferInstance))
  · lift k to ℕ using hnn
    rw [← hk]
    exact dim_subspace_le_of_nat_aux hX M hM k hk.symm.le

end Engelking

end I7_3_4

section I7_3_9

open Set Topology
namespace Engelking

universe u

/-- Helper: homeomorphic spaces have the same `Ind`. -/
private theorem Ind_eq_of_homeo' {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : Ind X = Ind Y :=
  Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨e⟩)

/-- Helper: the part of a subspace `A` lying in `B` is homeomorphic to `A ∩ B`. -/
private def homeoPreimageInter {X : Type u} [TopologicalSpace X] (A B : Set X) :
    ↥(Subtype.val ⁻¹' B : Set ↥A) ≃ₜ ↥(A ∩ B) where
  toFun x := ⟨x.1.1, ⟨x.1.2, x.2⟩⟩
  invFun y := ⟨⟨y.1, y.2.1⟩, y.2.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun :=
    Continuous.subtype_mk (continuous_subtypeVal.comp continuous_subtypeVal) _
  continuous_invFun :=
    Continuous.subtype_mk
      (Continuous.subtype_mk continuous_subtypeVal (fun y => y.2.1)) (fun y => y.2.2)

/-- Helper: `Ind` is monotone under inclusion of subsets of a metrizable space. -/
private theorem Ind_le_of_subset {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X)
    {A B : Set X} (hBA : B ⊆ A) : Ind ↥B ≤ Ind ↥A := by
  have hA : IsMetrizable ↥A := isMetrizable_subset hX A
  have h := Ind_subspace_le_Ind_of_isMetrizable hA (Subtype.val ⁻¹' B : Set ↥A)
  have e : Ind ↥B = Ind ↥(Subtype.val ⁻¹' B : Set ↥A) :=
    Ind_eq_of_homeo' ((Homeomorph.setCongr (Set.inter_eq_right.2 hBA)).symm.trans
      (homeoPreimageInter A B).symm)
  rw [e]
  exact h

/-- Helper: the trace of `S` on a subspace `A` has `Ind` at most `Ind S`. -/
private theorem Ind_preimage_le {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X)
    (A S : Set X) : Ind ↥(Subtype.val ⁻¹' S : Set ↥A) ≤ Ind ↥S := by
  rw [Ind_eq_of_homeo' (homeoPreimageInter A S)]
  exact Ind_le_of_subset hX Set.inter_subset_right

/-- The proof of 7.3.9, by induction on `n`, for all metrizable spaces at once. -/
private theorem decomp_aux (n : ℕ) : ∀ (X : Type u) [TopologicalSpace X], IsMetrizable X →
    (Ind X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∃ Z : Fin (n + 1) → Set X, (⋃ i, Z i = univ) ∧
        ∀ i, Ind ↥(Z i) ≤ ((0 : ℤ) : WithTop ℤ)) := by
  induction n with
  | zero =>
    intro X _ hX
    constructor
    · intro h
      refine ⟨fun _ => univ, ?_, ?_⟩
      · ext x
        simp
      · intro i
        show Ind ↥(univ : Set X) ≤ ((0 : ℤ) : WithTop ℤ)
        rw [Ind_eq_of_homeo' (Homeomorph.Set.univ X)]
        simpa using h
    · rintro ⟨Z, hcov, hZ⟩
      have hz : Z 0 = univ := by
        rw [← hcov]
        ext x
        simp
      have h0 := hZ 0
      rw [hz, Ind_eq_of_homeo' (Homeomorph.Set.univ X)] at h0
      simpa using h0
  | succ n ih =>
    intro X _ hX
    have hc : ((n + 1 : ℕ) : ℤ) - 1 = (n : ℤ) := by push_cast; ring
    have h38 := Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable hX (n + 1)
    constructor
    · intro h
      obtain ⟨Y, Zs, hYZ, hY, hZs⟩ := h38.2.mp (h38.1.mp h)
      rw [hc] at hY
      obtain ⟨W, hW, hWZ⟩ := (ih ↥Y (isMetrizable_subset hX Y)).1 hY
      have emb : ∀ j : Fin (n + 1), Topology.IsEmbedding (fun w : ↥(W j) => w.1.1) :=
        fun j => Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal
      refine ⟨Fin.lastCases (motive := fun _ => Set X) Zs
        (fun j => Set.range fun w : ↥(W j) => w.1.1), ?_, ?_⟩
      · apply Set.eq_univ_of_forall
        intro x
        have hx : x ∈ Y ∪ Zs := by
          rw [hYZ]
          exact Set.mem_univ _
        rcases hx with hxY | hxZ
        · have hy : (⟨x, hxY⟩ : ↥Y) ∈ ⋃ j, W j := by
            rw [hW]
            exact Set.mem_univ _
          obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hy
          refine Set.mem_iUnion.2 ⟨Fin.castSucc j, ?_⟩
          simp only [Fin.lastCases_castSucc]
          exact Set.mem_range.2 ⟨⟨⟨x, hxY⟩, hj⟩, rfl⟩
        · refine Set.mem_iUnion.2 ⟨Fin.last (n + 1), ?_⟩
          simp only [Fin.lastCases_last]
          exact hxZ
      · intro i
        induction i using Fin.lastCases with
        | last =>
          rw [Fin.lastCases_last]
          exact hZs
        | cast j =>
          rw [Fin.lastCases_castSucc]
          rw [← Ind_eq_of_homeo' (emb j).toHomeomorph]
          exact hWZ j
    · rintro ⟨Z, hcov, hZ⟩
      have hYZ : (⋃ j : Fin (n + 1), Z (Fin.castSucc j)) ∪ Z (Fin.last (n + 1)) = univ := by
        apply Set.eq_univ_of_forall
        intro x
        have hx : x ∈ ⋃ i, Z i := by
          rw [hcov]
          exact Set.mem_univ _
        obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hx
        induction i using Fin.lastCases with
        | last => exact Or.inr hi
        | cast j => exact Or.inl (Set.mem_iUnion.2 ⟨j, hi⟩)
      have hY : Ind ↥(⋃ j : Fin (n + 1), Z (Fin.castSucc j)) ≤ ((n : ℤ) : WithTop ℤ) := by
        refine (ih ↥(⋃ j : Fin (n + 1), Z (Fin.castSucc j)) (isMetrizable_subset hX _)).2
          ⟨fun j => Subtype.val ⁻¹' Z (Fin.castSucc j), ?_, ?_⟩
        · apply Set.eq_univ_of_forall
          intro y
          obtain ⟨j, hj⟩ := Set.mem_iUnion.1 y.2
          exact Set.mem_iUnion.2 ⟨j, hj⟩
        · intro j
          exact (Ind_preimage_le hX _ _).trans (hZ _)
      have hY' : Ind ↥(⋃ j : Fin (n + 1), Z (Fin.castSucc j)) ≤
          (((((n + 1 : ℕ) : ℤ) - 1 : ℤ)) : WithTop ℤ) := by
        rw [hc]
        exact hY
      exact h38.1.mpr (h38.2.mpr ⟨_, _, hYZ, hY', hZ _⟩)

/-- Engelking 7.3.9 (decomposition theorem). For a metrizable space `X` and `n ≥ 0`, `Ind X ≤ n` holds exactly
when `X` is the union of `n + 1` subsets `Z_1, …, Z_{n+1}`, each with `Ind Z_i ≤ 0`. -/
theorem Ind_le_iff_exists_cover_Ind_subspace_le_zero
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ) :
    Ind X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∃ Z : Fin (n + 1) → Set X, (⋃ i, Z i = univ) ∧
        ∀ i, Ind ↥(Z i) ≤ ((0 : ℤ) : WithTop ℤ) :=
  decomp_aux n X hX

end Engelking

end I7_3_9

section I7_3_10

open Set Topology
namespace Engelking

universe u

/-- A value `Ind X = p` (in `WithTop ℤ`) never lies below `-1`: the levels start at `0`. -/
private theorem neg_one_le_of_Ind_eq {X : Type u} [TopologicalSpace X] {p : ℤ}
    (hp : Ind X = (p : WithTop ℤ)) : -1 ≤ p := by
  classical
  unfold Ind levelValue at hp
  split_ifs at hp with h
  · have h' : ((Nat.find h : ℕ) : ℤ) - 1 = p := by exact_mod_cast hp
    have : (0 : ℤ) ≤ ((Nat.find h : ℕ) : ℤ) := Int.natCast_nonneg _
    omega
  · exact absurd hp (by simp)

/-- A piece of `X` with `Ind ≤ 0` is also a piece of any `V ⊇ X` with `Ind ≤ 0`: the subspace
`A ⊆ X` has the same topology as its image inside `V`. -/
private theorem ind_piece_le_zero {Z : Type u} [TopologicalSpace Z] {X V : Set Z} (hXV : X ⊆ V)
    (A : Set ↥X) (hA : Ind ↥A ≤ ((0 : ℤ) : WithTop ℤ)) :
    Ind ↥{t : ↥V | (t : Z) ∈ Subtype.val '' A} ≤ ((0 : ℤ) : WithTop ℤ) := by
  have hf : IsEmbedding (fun a : A => ((a.1 : ↥X) : Z)) :=
    IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hg : IsEmbedding (fun t : {t : ↥V | (t : Z) ∈ Subtype.val '' A} => ((t.1 : ↥V) : Z)) :=
    IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hrf : Set.range (fun a : A => ((a.1 : ↥X) : Z)) = Subtype.val '' A := by
    ext z
    constructor
    · rintro ⟨a, rfl⟩
      exact ⟨a.1, a.2, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨⟨x, hx⟩, rfl⟩
  have hrg : Set.range (fun t : {t : ↥V | (t : Z) ∈ Subtype.val '' A} => ((t.1 : ↥V) : Z)) =
      Subtype.val '' A := by
    ext z
    constructor
    · rintro ⟨t, rfl⟩
      exact t.2
    · rintro ⟨x, hx, rfl⟩
      exact ⟨⟨⟨(x : Z), hXV x.2⟩, ⟨x, hx, rfl⟩⟩, rfl⟩
  have hE : Homeomorphic ↥A ↥{t : ↥V | (t : Z) ∈ Subtype.val '' A} :=
    homeomorphic_iff_nonempty.mpr ⟨hf.toHomeomorph.trans
      ((Homeomorph.setCongr (hrf.trans hrg.symm)).trans hg.toHomeomorph.symm)⟩
  rw [← Ind_eq_of_homeomorphic hE]
  exact hA

/-- The pieces of the cover of `X ∪ Y`, built from covers of `X` and `Y`, give the bound `n + m + 1`. -/
private theorem Ind_union_le_nat {Z : Type u} [TopologicalSpace Z] (hZ : IsMetrizable Z)
    (X Y : Set Z) (n m : ℕ) (hX : Ind ↥X ≤ ((n : ℤ) : WithTop ℤ))
    (hY : Ind ↥Y ≤ ((m : ℤ) : WithTop ℤ)) :
    Ind ↥(X ∪ Y) ≤ (((n + m + 1 : ℕ) : ℤ) : WithTop ℤ) := by
  obtain ⟨Zx, hZx, hZxI⟩ :=
    (Ind_le_iff_exists_cover_Ind_subspace_le_zero (isMetrizable_subset hZ X) n).1 hX
  obtain ⟨Zy, hZy, hZyI⟩ :=
    (Ind_le_iff_exists_cover_Ind_subspace_le_zero (isMetrizable_subset hZ Y) m).1 hY
  -- The pieces of `X ∪ Y`: first the `n + 1` pieces of `X`, then the `m + 1` pieces of `Y`.
  let S : Fin (n + m + 1 + 1) → Set Z := fun k =>
    if h : (k : ℕ) < n + 1 then Subtype.val '' Zx ⟨k, h⟩
    else Subtype.val '' Zy ⟨k - (n + 1), by have := k.isLt; omega⟩
  have hSX : ∀ i : Fin (n + 1), S ⟨i, by omega⟩ = Subtype.val '' Zx i := by
    intro i
    simp only [S, i.isLt, ↓reduceDIte]
  have hSY : ∀ j : Fin (m + 1), S ⟨n + 1 + j, by omega⟩ = Subtype.val '' Zy j := by
    intro j
    have hnot : ¬ (n + 1 + (j : ℕ)) < n + 1 := by omega
    simp only [S, hnot, ↓reduceDIte]
    congr 2
    exact Fin.ext (by simp)
  have hpiece : ∀ k : Fin (n + m + 1 + 1),
      Ind ↥{t : ↥(X ∪ Y) | (t : Z) ∈ S k} ≤ ((0 : ℤ) : WithTop ℤ) := by
    intro k
    by_cases h : (k : ℕ) < n + 1
    · have hS : S k = Subtype.val '' Zx ⟨k, h⟩ := by
        simp only [S, h, ↓reduceDIte]
      rw [hS]
      exact ind_piece_le_zero Set.subset_union_left _ (hZxI _)
    · have hS : S k = Subtype.val '' Zy ⟨k - (n + 1), by have := k.isLt; omega⟩ := by
        simp only [S, h, ↓reduceDIte]
      rw [hS]
      exact ind_piece_le_zero Set.subset_union_right _ (hZyI _)
  have hcover : (⋃ k : Fin (n + m + 1 + 1), {t : ↥(X ∪ Y) | (t : Z) ∈ S k}) = univ := by
    ext t
    simp only [mem_iUnion, Set.mem_ofPred_eq, mem_univ, iff_true]
    rcases t.2 with h | h
    · have hmem : (⟨(t : Z), h⟩ : ↥X) ∈ ⋃ i, Zx i := by
        rw [hZx]
        exact mem_univ _
      obtain ⟨i, hi⟩ := mem_iUnion.1 hmem
      refine ⟨⟨i, by omega⟩, ?_⟩
      rw [hSX i]
      exact ⟨⟨(t : Z), h⟩, hi, rfl⟩
    · have hmem : (⟨(t : Z), h⟩ : ↥Y) ∈ ⋃ j, Zy j := by
        rw [hZy]
        exact mem_univ _
      obtain ⟨j, hj⟩ := mem_iUnion.1 hmem
      refine ⟨⟨n + 1 + j, by omega⟩, ?_⟩
      rw [hSY j]
      exact ⟨⟨(t : Z), h⟩, hj, rfl⟩
  exact (Ind_le_iff_exists_cover_Ind_subspace_le_zero (isMetrizable_subset hZ (X ∪ Y))
    (n + m + 1)).2 ⟨fun k => {t : ↥(X ∪ Y) | (t : Z) ∈ S k}, hcover, fun k => hpiece k⟩

/-- Engelking 7.3.10. In a metrizable space `Z`, for any two subspaces `X` and `Y`, the Brouwer-Čech dimension
of the union `X ∪ Y` (as a subspace) is at most the sum of the Brouwer-Čech dimensions of `X` and `Y`, plus one. -/
theorem Ind_union_le_Ind_add_Ind_add_one_of_isMetrizable {Z : Type u} [TopologicalSpace Z]
    (hZ : IsMetrizable Z) (X Y : Set Z) :
    Ind ↥(X ∪ Y) ≤ Ind ↥X + Ind ↥Y + 1 := by
  by_cases ha : Ind ↥X = ⊤
  · simp [ha]
  by_cases hb : Ind ↥Y = ⊤
  · simp [hb]
  obtain ⟨p, hp⟩ := WithTop.ne_top_iff_exists.1 ha
  obtain ⟨q, hq⟩ := WithTop.ne_top_iff_exists.1 hb
  rw [← hp, ← hq]
  have hp1 := neg_one_le_of_Ind_eq hp.symm
  have hq1 := neg_one_le_of_Ind_eq hq.symm
  by_cases hpe : p = -1
  · -- `X` is empty, so `X ∪ Y = Y`.
    have hXe : IsEmpty ↥X := (Ind_eq_neg_one_iff X).1 (by rw [← hp, hpe])
    have hXe' : X = ∅ := Set.isEmpty_coe_sort.1 hXe
    subst hXe'
    rw [Set.empty_union]
    have e : ((-1 : ℤ) : WithTop ℤ) + (q : WithTop ℤ) + 1 = (q : WithTop ℤ) := by
      norm_cast
      omega
    rw [hpe, e, ← hq]
  by_cases hqe : q = -1
  · have hYe : IsEmpty ↥Y := (Ind_eq_neg_one_iff Y).1 (by rw [← hq, hqe])
    have hYe' : Y = ∅ := Set.isEmpty_coe_sort.1 hYe
    subst hYe'
    rw [Set.union_empty]
    have e : (p : WithTop ℤ) + ((-1 : ℤ) : WithTop ℤ) + 1 = (p : WithTop ℤ) := by
      norm_cast
      omega
    rw [hqe, e, ← hp]
  have hp0 : 0 ≤ p := by omega
  have hq0 : 0 ≤ q := by omega
  have hX : Ind ↥X ≤ ((p.toNat : ℤ) : WithTop ℤ) := by
    rw [Int.toNat_of_nonneg hp0, ← hp]
  have hY : Ind ↥Y ≤ ((q.toNat : ℤ) : WithTop ℤ) := by
    rw [Int.toNat_of_nonneg hq0, ← hq]
  have key := Ind_union_le_nat hZ X Y p.toNat q.toNat hX hY
  have e : (((p.toNat + q.toNat + 1 : ℕ) : ℤ) : WithTop ℤ) = (p : WithTop ℤ) + (q : WithTop ℤ) + 1 := by
    have : ((p.toNat + q.toNat + 1 : ℕ) : ℤ) = p + q + 1 := by omega
    rw [this]
    norm_cast
  rw [← e]
  exact key

end Engelking

end I7_3_10

section I7_3_11

open Set Topology
namespace Engelking

universe u

/-- Helper: a subspace `S` of `Y` and its image in `X` are homeomorphic, so `Ind` agrees. -/
private theorem ind_image_val_eq {X : Type u} [TopologicalSpace X] {Y : Set X} (S : Set Y) :
    Ind ↥(Subtype.val '' S) = Ind ↥S :=
  (Ind_eq_of_homeomorphic
    (homeomorphic_iff_nonempty.2 ⟨Topology.IsEmbedding.subtypeVal.homeomorphImage S⟩)).symm

/-- Engelking 7.3.11 (separation theorem). In a metrizable space `X`, let `M` be a subspace with
`Ind M ≤ n` for some natural number `n`. Then for every closed `A ⊆ X` and open `V ⊇ A` there is an open `U`
with `A ⊆ closure U ⊆ V` such that the part of `M` on the frontier of `U` has `Ind ≤ n - 1`. -/
theorem exists_isOpen_subset_closure_subset_Ind_inter_frontier_le
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (M : Set X) (n : ℕ)
    (hM : Ind ↥M ≤ ((n : ℤ) : WithTop ℤ))
    (A V : Set X) (hA : IsClosed A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ U : Set X, IsOpen U ∧ A ⊆ closure U ∧ closure U ⊆ V ∧
      Ind ↥(M ∩ frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  -- Theorem 7.3.8 splits `M` as `Y ∪ Z` with `Ind Y ≤ n - 1` and `Ind Z ≤ 0`.
  have hM' : IsMetrizable ↥M := isMetrizable_subset hX M
  have key := Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable hM' n
  obtain ⟨Y, Z, hYZ, hY, hZ⟩ := (key.1.trans key.2).1 hM
  have hZ' : Ind ↥(Subtype.val '' Z) ≤ ((0 : ℤ) : WithTop ℤ) := by
    rw [ind_image_val_eq]
    exact hZ
  -- Lemma 7.3.7 gives the open set `U`, missing `Z` on its frontier.
  obtain ⟨U, hUo, hAU, hcUV, hZfr⟩ :=
    exists_isOpen_subset_closure_subset_disjoint_frontier_of_Ind_subspace_le_zero hX
      (Subtype.val '' Z) hZ' A V hA hV hAV
  -- Points of `M ∩ Fr U` are not in `Z`, hence lie in `Y`.
  have hsub : M ∩ frontier U ⊆ Subtype.val '' Y := by
    rintro x ⟨hxM, hxF⟩
    have hmem : (⟨x, hxM⟩ : ↥M) ∈ Y ∪ Z := by
      rw [hYZ]
      exact Set.mem_univ _
    rcases hmem with h | h
    · exact ⟨⟨x, hxM⟩, h, rfl⟩
    · have hx' : x ∈ Subtype.val '' Z ∩ frontier U := ⟨⟨⟨x, hxM⟩, h, rfl⟩, hxF⟩
      rw [hZfr] at hx'
      simp only [Set.mem_empty_iff_false] at hx'
  -- `Y` is metrizable, hence normal.
  have hYn : IsNormalSpace ↥(Subtype.val '' Y) := by
    have := isMetrizable_iff_metrizableSpace.1 (isMetrizable_subset hX (Subtype.val '' Y))
    exact isNormalSpace_iff_t4Space.2 inferInstance
  -- `M ∩ Fr U` is a closed subspace of `Y'`, the image of `Y` in `X`.
  have hW : IsClosed (Subtype.val ⁻¹' frontier U : Set ↥(Subtype.val '' Y)) :=
    isClosed_frontier.preimage continuous_subtypeVal
  have hIW := Ind_closed_subspace_le hYn _ hW
  have hImg : Subtype.val '' (Subtype.val ⁻¹' frontier U : Set ↥(Subtype.val '' Y)) =
      M ∩ frontier U := by
    ext x
    constructor
    · rintro ⟨⟨w, hw⟩, hwF, rfl⟩
      have hwM : w ∈ M := by
        obtain ⟨y, -, hy⟩ := hw
        rw [← hy]
        exact y.2
      exact ⟨hwM, hwF⟩
    · rintro ⟨hxM, hxF⟩
      exact ⟨⟨x, hsub ⟨hxM, hxF⟩⟩, hxF, rfl⟩
  have hMF : Ind ↥(M ∩ frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
    rw [← hImg, ind_image_val_eq]
    refine hIW.trans ?_
    rw [ind_image_val_eq]
    exact hY
  exact ⟨U, hUo, hAU.trans subset_closure, hcUV, hMF⟩

end Engelking

end I7_3_11

section I7_3_12

open Set Topology
namespace Engelking

universe u

/-- Helper: `Ind` is never below `-1`. -/
private theorem neg_one_le_Ind_aux_I7_3_12 (Y : Type u) [TopologicalSpace Y] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind Y := by
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: a subspace `S` of `Y` and its image in `X` are homeomorphic, so `Ind` agrees. -/
private theorem ind_image_val_eq_aux {X : Type u} [TopologicalSpace X] {Y : Set X} (S : Set Y) :
    Ind ↥(Subtype.val '' S) = Ind ↥S :=
  (Ind_eq_of_homeomorphic
    (homeomorphic_iff_nonempty.2 ⟨Topology.IsEmbedding.subtypeVal.homeomorphImage S⟩)).symm

/-- Helper: the separation step of 7.3.11, with the inclusion `A ⊆ U` (as given by Lemma 7.3.7)
kept in the conclusion. The argument is the one behind 7.3.11. -/
private theorem exists_isOpen_sub_closure_sub_Ind_inter_frontier_le_aux
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (M : Set X) (n : ℕ)
    (hM : Ind ↥M ≤ ((n : ℤ) : WithTop ℤ))
    (A V : Set X) (hA : IsClosed A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ V ∧
      Ind ↥(M ∩ frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  have hM' : IsMetrizable ↥M := isMetrizable_subset hX M
  have key := Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable hM' n
  obtain ⟨Y, Z, hYZ, hY, hZ⟩ := (key.1.trans key.2).1 hM
  have hZ' : Ind ↥(Subtype.val '' Z) ≤ ((0 : ℤ) : WithTop ℤ) := by
    rw [ind_image_val_eq_aux]
    exact hZ
  obtain ⟨U, hUo, hAU, hcUV, hZfr⟩ :=
    exists_isOpen_subset_closure_subset_disjoint_frontier_of_Ind_subspace_le_zero hX
      (Subtype.val '' Z) hZ' A V hA hV hAV
  have hsub : M ∩ frontier U ⊆ Subtype.val '' Y := by
    rintro x ⟨hxM, hxF⟩
    have hmem : (⟨x, hxM⟩ : ↥M) ∈ Y ∪ Z := by
      rw [hYZ]
      exact Set.mem_univ _
    rcases hmem with h | h
    · exact ⟨⟨x, hxM⟩, h, rfl⟩
    · have hx' : x ∈ Subtype.val '' Z ∩ frontier U := ⟨⟨⟨x, hxM⟩, h, rfl⟩, hxF⟩
      rw [hZfr] at hx'
      simp only [Set.mem_empty_iff_false] at hx'
  have hYn : IsNormalSpace ↥(Subtype.val '' Y) := by
    have := isMetrizable_iff_metrizableSpace.1 (isMetrizable_subset hX (Subtype.val '' Y))
    exact isNormalSpace_iff_t4Space.2 inferInstance
  have hW : IsClosed (Subtype.val ⁻¹' frontier U : Set ↥(Subtype.val '' Y)) :=
    isClosed_frontier.preimage continuous_subtypeVal
  have hIW := Ind_closed_subspace_le hYn _ hW
  have hImg : Subtype.val '' (Subtype.val ⁻¹' frontier U : Set ↥(Subtype.val '' Y)) =
      M ∩ frontier U := by
    ext x
    constructor
    · rintro ⟨⟨w, hw⟩, hwF, rfl⟩
      have hwM : w ∈ M := by
        obtain ⟨y, -, hy⟩ := hw
        rw [← hy]
        exact y.2
      exact ⟨hwM, hwF⟩
    · rintro ⟨hxM, hxF⟩
      exact ⟨⟨x, hsub ⟨hxM, hxF⟩⟩, hxF, rfl⟩
  have hMF : Ind ↥(M ∩ frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
    rw [← hImg, ind_image_val_eq_aux]
    refine hIW.trans ?_
    rw [ind_image_val_eq_aux]
    exact hY
  exact ⟨U, hUo, hAU, hcUV, hMF⟩

/-- Helper: the family version of the statement. If `Ind M ≤ m - 1` then `M` can be cut by `m` pairs of
open sets, with the intersection of the frontiers of the `U i` meeting `M` trivially. Induction on `m`:
one step uses the 7.3.11 argument on `M`, and the next step works inside `M ∩ Fr U`. -/
private theorem exists_frontier_empty_family_aux {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X)
    (m : ℕ) :
    ∀ (M : Set X) (A B : Fin m → Set X),
      Ind ↥M ≤ (((m : ℤ) - 1 : ℤ) : WithTop ℤ) →
      (∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i)) →
      ∃ U : Fin m → Set X, (∀ i, IsOpen (U i) ∧ A i ⊆ U i ∧ closure (U i) ⊆ (B i)ᶜ) ∧
        M ∩ ⋂ i, frontier (U i) = ∅ := by
  induction m with
  | zero =>
    intro M A B hM _
    have h1 : Ind ↥M = ((-1 : ℤ) : WithTop ℤ) :=
      le_antisymm (by simpa using hM) (neg_one_le_Ind_aux_I7_3_12 _)
    have hE : IsEmpty ↥M := (Ind_eq_neg_one_iff _).1 h1
    have hM0 : M = ∅ := Set.isEmpty_coe_sort.1 hE
    refine ⟨fun i => i.elim0, fun i => i.elim0, ?_⟩
    rw [hM0, Set.empty_inter]
  | succ m ih =>
    intro M A B hM hAB
    have hM' : Ind ↥M ≤ ((m : ℤ) : WithTop ℤ) :=
      hM.trans (le_of_eq (by congr 1; push_cast; ring))
    obtain ⟨U0, hU0o, hAU0, hcU0, hI0⟩ :=
      exists_isOpen_sub_closure_sub_Ind_inter_frontier_le_aux hX M m hM' (A 0) (B 0)ᶜ
        (hAB 0).1 (hAB 0).2.1.isOpen_compl (hAB 0).2.2.subset_compl_right
    obtain ⟨U', hU', hmain⟩ :=
      ih (M ∩ frontier U0) (fun i => A i.succ) (fun i => B i.succ) hI0 (fun i => hAB i.succ)
    refine ⟨Fin.cons U0 U', ?_, ?_⟩
    · intro i
      induction i using Fin.cases with
      | zero => simpa using And.intro hU0o (And.intro hAU0 hcU0)
      | succ j => simpa using hU' j
    · rw [Set.eq_empty_iff_forall_notMem]
      rintro x ⟨hxM, hx⟩
      have h0 : x ∈ frontier U0 := by simpa using Set.mem_iInter.1 hx 0
      have hs : x ∈ ⋂ j, frontier (U' j) := Set.mem_iInter.2 fun j => by
        simpa using Set.mem_iInter.1 hx j.succ
      exact (Set.eq_empty_iff_forall_notMem.1 hmain) x ⟨⟨hxM, h0⟩, hs⟩

/-- Engelking 7.3.12. In a metrizable space `X` with `Ind X ≤ n`, for any `n + 1` pairs of disjoint closed
sets `(A i, B i)`, there are open sets `U i` with `A i ⊆ U i ⊆ closure (U i) ⊆ X \ B i`, whose frontiers have
empty common intersection. -/
theorem exists_isOpen_seq_subset_closure_subset_compl_iInter_frontier_eq_empty
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ)
    (hdim : Ind X ≤ ((n : ℤ) : WithTop ℤ))
    (A B : Fin (n + 1) → Set X)
    (hA : ∀ i, IsClosed (A i)) (hB : ∀ i, IsClosed (B i))
    (hAB : ∀ i, Disjoint (A i) (B i)) :
    ∃ U : Fin (n + 1) → Set X,
      (∀ i, IsOpen (U i)) ∧
      (∀ i, A i ⊆ U i ∧ U i ⊆ closure (U i) ∧ closure (U i) ⊆ (B i)ᶜ) ∧
      (⋂ i, frontier (U i)) = ∅ := by
  -- The whole space, viewed as a subspace, has `Ind ≤ n`; the family lemma with `M = univ` finishes.
  have hI : Ind ↥(Set.univ : Set X) = Ind X :=
    Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨Homeomorph.Set.univ X⟩)
  have hM0 : Ind ↥(Set.univ : Set X) ≤ ((((n + 1 : ℕ) : ℤ) - 1 : ℤ) : WithTop ℤ) := by
    rw [hI]
    exact hdim.trans (le_of_eq (by congr 1; push_cast; ring))
  obtain ⟨U, hU, hUe⟩ := exists_frontier_empty_family_aux hX (n + 1) Set.univ A B hM0
    (fun i => ⟨hA i, hB i, hAB i⟩)
  refine ⟨U, fun i => (hU i).1, fun i => ⟨(hU i).2.1, subset_closure, (hU i).2.2⟩, ?_⟩
  rw [Set.univ_inter] at hUe
  exact hUe

end Engelking

end I7_3_12

section I7_3_15_cover_claim

open Set Topology
namespace Engelking

universe u

/-! Helper lemmas for the covering claim. -/

/-- Local finiteness of a family of sets, unfolded to finiteness of the set of members meeting a neighbourhood. -/
private lemma locFin_set_iff {X : Type u} [TopologicalSpace X] {𝓕 : Set (Set X)} :
    LocallyFiniteSet 𝓕 ↔ ∀ x : X, ∃ U, IsNbhd x U ∧ {A | A ∈ 𝓕 ∧ (U ∩ A).Nonempty}.Finite := by
  unfold LocallyFiniteSet LocallyFiniteFamily
  constructor
  · intro h x
    obtain ⟨U, hU, hfin⟩ := h x
    refine ⟨U, hU, ?_⟩
    refine (hfin.image Subtype.val).subset ?_
    rintro A ⟨hA, hne⟩
    exact ⟨⟨A, hA⟩, hne, rfl⟩
  · intro h x
    obtain ⟨U, hU, hfin⟩ := h x
    refine ⟨U, hU, ?_⟩
    refine (Set.Finite.preimage Subtype.val_injective.injOn hfin).subset ?_
    rintro s hs
    exact ⟨s.2, hs⟩

/-- A union of two locally finite families is locally finite. -/
private lemma locFin_set_union {X : Type u} [TopologicalSpace X] {𝓕 𝓖 : Set (Set X)}
    (hF : LocallyFiniteSet 𝓕) (hG : LocallyFiniteSet 𝓖) : LocallyFiniteSet (𝓕 ∪ 𝓖) := by
  rw [locFin_set_iff] at hF hG ⊢
  intro x
  obtain ⟨U, hU, hfin⟩ := hF x
  obtain ⟨V, hV, hfin'⟩ := hG x
  refine ⟨U ∩ V, ⟨hU.1.inter hV.1, hU.2, hV.2⟩, ?_⟩
  refine (hfin.union hfin').subset ?_
  rintro A ⟨hA | hA, hne⟩
  · exact Set.mem_union_left _ ⟨hA, hne.mono fun y (hy : y ∈ U ∩ V ∩ A) => ⟨hy.1.1, hy.2⟩⟩
  · exact Set.mem_union_right _ ⟨hA, hne.mono fun y (hy : y ∈ U ∩ V ∩ A) => ⟨hy.1.2, hy.2⟩⟩

/-- The sets of `F 0, …, F m` form a locally finite family, for a locally finite sequence `F`. -/
private lemma locFin_upto {X : Type u} [TopologicalSpace X] (F : ℕ → Set (Set X))
    (hF : ∀ n, LocallyFiniteSet (F n)) (m : ℕ) :
    LocallyFiniteSet {W | ∃ k ≤ m, W ∈ F k} := by
  induction m with
  | zero =>
    have h0 : {W | ∃ k ≤ 0, W ∈ F k} = F 0 := by
      ext W
      simp
    rw [h0]
    exact hF 0
  | succ m ih =>
    have hs : {W | ∃ k ≤ m + 1, W ∈ F k} = {W | ∃ k ≤ m, W ∈ F k} ∪ F (m + 1) := by
      ext W
      constructor
      · rintro ⟨k, hk, hW⟩
        rcases Nat.lt_or_ge k (m + 1) with h | h
        · exact Or.inl ⟨k, by omega, hW⟩
        · have hkm : k = m + 1 := by omega
          subst hkm
          exact Or.inr hW
      · rintro (⟨k, hk, hW⟩ | hW)
        · exact ⟨k, by omega, hW⟩
        · exact ⟨m + 1, le_rfl, hW⟩
    rw [hs]
    exact locFin_set_union ih (hF (m + 1))

/-- A union of a locally finite family of clopen sets, taken over a subfamily, is clopen. -/
private lemma isClopen_sUnion_of_locFin' {X : Type u} [TopologicalSpace X] {𝓕 𝓖 : Set (Set X)}
    (hF : LocallyFiniteSet 𝓕) (hclopen : ∀ U ∈ 𝓕, IsClopen U) (hG : 𝓖 ⊆ 𝓕) :
    IsClopen (⋃₀ 𝓖) := by
  refine ⟨?_, isOpen_sUnion fun U hU => (hclopen U (hG hU)).2⟩
  have hF' : LocallyFinite (fun U : 𝓕 => (U : Set X)) := locallyFiniteFamily_iff.1 hF
  have hinj : Function.Injective (fun U : 𝓖 => (⟨U.1, hG U.2⟩ : 𝓕)) := by
    intro a b h
    apply Subtype.ext
    have h' := congrArg (fun p : 𝓕 => (p : Set X)) h
    exact h'
  have hG' : LocallyFinite ((fun U : 𝓕 => (U : Set X)) ∘ fun U : 𝓖 => (⟨U.1, hG U.2⟩ : 𝓕)) :=
    LocallyFinite.comp_injective hF' hinj
  have heq : ⋃₀ 𝓖 = ⋃ U : 𝓖, (U : Set X) := by
    ext x
    simp [mem_sUnion]
  rw [heq]
  exact hG'.isClosed_iUnion fun U => (hclopen U (hG U.2)).1

/-- A set `Y` with `Ind Y ≤ -1` is empty. -/
private lemma isEmpty_of_Ind_le_neg_one {Y : Type u} [TopologicalSpace Y]
    (h : Ind Y ≤ ((((0 : ℕ) : ℤ) - 1 : ℤ) : WithTop ℤ)) : IsEmpty Y := by
  classical
  have h0 : IndLargeLEShift 0 Y := by
    unfold Ind levelValue at h
    split_ifs at h with hk
    · have h' := WithTop.coe_le_coe.1 h
      have hle : Nat.find hk = 0 := by omega
      rw [← hle]
      exact Nat.find_spec hk
    · simp at h
  exact h0

/-- Disjointification of a family of clopen sets along a well-founded order whose predecessor families
are locally finite: the members minus the union of their predecessors form a disjoint clopen cover. -/
private lemma exists_disjoint_clopen_refinement {X : Type u} [TopologicalSpace X]
    (𝓑 : Set (Set X)) (hcov : IsCoverSet 𝓑) (hcl : ∀ U ∈ 𝓑, IsClopen U)
    (r : Set X → Set X → Prop) (hwf : WellFounded r)
    (htri : ∀ U ∈ 𝓑, ∀ V ∈ 𝓑, U ≠ V → r U V ∨ r V U)
    (hloc : ∀ U ∈ 𝓑, ∃ 𝓕 : Set (Set X), LocallyFiniteSet 𝓕 ∧ (∀ W ∈ 𝓕, IsClopen W) ∧
      ∀ W ∈ 𝓑, r W U → W ∈ 𝓕) :
    ∃ 𝓥 : Set (Set X), IsCoverSet 𝓥 ∧ (∀ V ∈ 𝓥, IsClopen V) ∧ 𝓥.PairwiseDisjoint id ∧
      ∀ V ∈ 𝓥, ∃ U ∈ 𝓑, V ⊆ U := by
  have hGclopen : ∀ U ∈ 𝓑, IsClopen (⋃₀ {W | W ∈ 𝓑 ∧ r W U}) := by
    intro U hU
    obtain ⟨𝓕, hF, hcl', hsub⟩ := hloc U hU
    exact isClopen_sUnion_of_locFin' hF hcl' (fun W hW => hsub W hW.1 hW.2)
  refine ⟨{V | ∃ U ∈ 𝓑, V = U \ ⋃₀ {W | W ∈ 𝓑 ∧ r W U}}, ?_, ?_, ?_, ?_⟩
  · unfold IsCoverSet
    apply eq_univ_of_forall
    intro x
    have hxU : ({U | U ∈ 𝓑 ∧ x ∈ U} : Set (Set X)).Nonempty := by
      have hx : x ∈ ⋃₀ 𝓑 := by
        rw [hcov]
        exact mem_univ x
      obtain ⟨U, hU, hxU⟩ := mem_sUnion.1 hx
      exact ⟨U, hU, hxU⟩
    obtain ⟨U, ⟨hU𝓑, hxU⟩, hmin⟩ := hwf.has_min _ hxU
    refine mem_sUnion.2 ⟨U \ ⋃₀ {W | W ∈ 𝓑 ∧ r W U}, ⟨U, hU𝓑, rfl⟩, hxU, fun hx => ?_⟩
    obtain ⟨W, ⟨hW𝓑, hrW⟩, hxW⟩ := mem_sUnion.1 hx
    exact hmin W ⟨hW𝓑, hxW⟩ hrW
  · rintro V ⟨U, hU, rfl⟩
    exact (hcl U hU).diff (hGclopen U hU)
  · intro V1 hV1 V2 hV2 hne
    obtain ⟨U1, hU1, rfl⟩ := hV1
    obtain ⟨U2, hU2, rfl⟩ := hV2
    have hUne : U1 ≠ U2 := fun h => hne (by rw [h])
    show Disjoint (U1 \ ⋃₀ {W | W ∈ 𝓑 ∧ r W U1}) (U2 \ ⋃₀ {W | W ∈ 𝓑 ∧ r W U2})
    rcases htri U1 hU1 U2 hU2 hUne with h | h
    · refine Set.disjoint_left.2 fun y hy1 hy2 => ?_
      exact hy2.2 (mem_sUnion.2 ⟨U1, ⟨hU1, h⟩, hy1.1⟩)
    · refine Set.disjoint_left.2 fun y hy1 hy2 => ?_
      exact hy1.2 (mem_sUnion.2 ⟨U2, ⟨hU2, h⟩, hy2.1⟩)
  · rintro V ⟨U, hU, rfl⟩
    exact ⟨U, hU, sdiff_subset⟩

/-- Engelking 7.3.15-cover-claim. In the proof of 7.3.15, for a metrizable space `X` with `Ind X = 0`
and any metric `ρ` inducing its topology, and for each `i ≥ 1`, there is a cover of `X` by pairwise
disjoint open-and-closed sets, each of `ρ`-diameter less than `1/i`. The diameter is finite: each member
is `ρ`-bounded (`diamWith` is a supremum, which is `0` on unbounded sets, so boundedness is stated separately). -/
theorem exists_pairwiseDisjoint_clopen_cover_diam_lt {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) (hInd : Ind X = ((0 : ℤ) : WithTop ℤ))
    (ρ : X → X → ℝ) (hρ : IsMetricOn ρ) (i : ℕ) (hi : 1 ≤ i) :
    ∃ 𝓥 : Set (Set X), IsCoverSet 𝓥 ∧ (∀ V ∈ 𝓥, IsClopen V) ∧
      𝓥.PairwiseDisjoint id ∧
      ∀ V ∈ 𝓥, BddAbove ((fun p : X × X => ρ p.1 p.2) '' (V ×ˢ V)) ∧
        diamWith ρ V < 1 / ((i : ℕ) : ℝ) := by
  obtain ⟨t, ht⟩ : ∃ t : ℝ, t = 1 / ((i : ℕ) : ℝ) := ⟨_, rfl⟩
  rw [← ht]
  have ht0 : 0 < t := by
    rw [ht]
    exact one_div_pos.2 (Nat.cast_pos.2 (by omega))
  -- Step 1: a σ-locally finite base of clopen sets (Theorem 7.3.8 with `n = 0`).
  have hInd0 : Ind X ≤ (((0 : ℕ) : ℤ) : WithTop ℤ) := by
    rw [hInd]
    simp
  obtain ⟨B, hB, hσ, hfr⟩ :=
    (Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable hX 0).1.1 hInd0
  have hBcl : ∀ U ∈ B, IsClopen U := by
    intro U hU
    rw [_root_.isClopen_iff_frontier_eq_empty]
    exact Set.isEmpty_coe_sort.1 (isEmpty_of_Ind_le_neg_one (hfr U hU))
  obtain ⟨F, hF, hBF⟩ := hσ
  -- Step 2: the metric facts.
  have hrefl : ∀ x, ρ x x = 0 := hρ.1.1.1
  have hsymm : ∀ x y, ρ x y = ρ y x := hρ.1.1.2.2.1
  have htri' : ∀ x y z, ρ x z ≤ ρ x y + ρ y z := hρ.1.1.2.2.2
  have hopen_iff : ∀ U : Set X, IsOpen U ↔
      ∀ x ∈ U, ∃ r > 0, ∀ y, ρ x y < r → y ∈ U := by
    intro U
    rw [← hρ.2]
    exact isOpen_metricTopology_iff
  have hbase : ∀ (x : X) (V : Set X), IsOpen V → x ∈ V → ∃ U ∈ B, x ∈ U ∧ U ⊆ V := by
    intro x V hV hxV
    obtain ⟨A, hAB, hVA⟩ := hB.2 V hV ⟨x, hxV⟩
    have hxU : x ∈ ⋃₀ A := by
      rw [← hVA]
      exact hxV
    obtain ⟨U, hUA, hxU⟩ := mem_sUnion.1 hxU
    refine ⟨U, hAB hUA, hxU, ?_⟩
    rw [hVA]
    exact subset_sUnion_of_mem hUA
  -- Step 3: the members of `B` of small diameter.
  obtain ⟨𝓑, h𝓑⟩ : ∃ 𝓑 : Set (Set X), 𝓑 = {U | U ∈ B ∧ ∀ p ∈ U, ∀ q ∈ U, ρ p q ≤ t / 2} :=
    ⟨_, rfl⟩
  have h𝓑mem : ∀ U, U ∈ 𝓑 ↔ U ∈ B ∧ ∀ p ∈ U, ∀ q ∈ U, ρ p q ≤ t / 2 := by
    intro U
    subst h𝓑
    exact Iff.rfl
  have hcl𝓑 : ∀ U ∈ 𝓑, IsClopen U := fun U hU => hBcl U ((h𝓑mem U).1 hU).1
  have hcov𝓑 : IsCoverSet 𝓑 := by
    unfold IsCoverSet
    apply eq_univ_of_forall
    intro x
    have hball : IsOpen {y | ρ x y < t / 4} := by
      rw [hopen_iff]
      intro y hy
      have hy' : ρ x y < t / 4 := hy
      refine ⟨t / 4 - ρ x y, by linarith, fun z hz => ?_⟩
      show ρ x z < t / 4
      have h1 := htri' x y z
      linarith
    have hxball : x ∈ {y | ρ x y < t / 4} := by
      show ρ x x < t / 4
      rw [hrefl]
      linarith
    obtain ⟨U, hUB, hxU, hUsub⟩ := hbase x _ hball hxball
    refine mem_sUnion.2 ⟨U, (h𝓑mem U).2 ⟨hUB, fun p hp q hq => ?_⟩, hxU⟩
    have hp' : ρ x p < t / 4 := hUsub hp
    have hq' : ρ x q < t / 4 := hUsub hq
    have h1 := htri' p x q
    have h2 := hsymm p x
    linarith
  -- Step 4: the order of the members, first by block index, then by a well-ordering.
  obtain ⟨blk, hblkB, hblkle⟩ : ∃ blk : Set X → ℕ, (∀ U ∈ B, U ∈ F (blk U)) ∧
      ∀ (U : Set X) (n : ℕ), U ∈ F n → blk U ≤ n := by
    refine ⟨fun U => sInf {n | U ∈ F n}, fun U hU => ?_, fun U n hn => Nat.sInf_le hn⟩
    have hU' := hU
    rw [hBF] at hU'
    obtain ⟨n, hn⟩ := mem_iUnion.1 hU'
    exact Nat.sInf_mem (s := {n | U ∈ F n}) ⟨n, hn⟩
  obtain ⟨r, hr⟩ : ∃ r : Set X → Set X → Prop,
      r = InvImage (Prod.Lex (· < ·) WellOrderingRel) (fun U : Set X => (blk U, U)) :=
    ⟨_, rfl⟩
  have hwf : WellFounded r := by
    rw [hr]
    exact InvImage.wf _ (WellFounded.prod_lex wellFounded_lt WellOrderingRel.isWellOrder.wf)
  have htri : ∀ U ∈ 𝓑, ∀ V ∈ 𝓑, U ≠ V → r U V ∨ r V U := by
    intro U _ V _ hne
    rw [hr]
    rcases lt_trichotomy (blk U) (blk V) with h | h | h
    · exact Or.inl (Prod.lex_def.2 (Or.inl h))
    · rcases trichotomous_of WellOrderingRel U V with h' | h' | h'
      · exact Or.inl (Prod.lex_def.2 (Or.inr ⟨h, h'⟩))
      · exact absurd h' hne
      · exact Or.inr (Prod.lex_def.2 (Or.inr ⟨h.symm, h'⟩))
    · exact Or.inr (Prod.lex_def.2 (Or.inl h))
  -- Step 5: the predecessors of a member lie in finitely many blocks, hence are locally finite.
  have hloc : ∀ U ∈ 𝓑, ∃ 𝓕 : Set (Set X), LocallyFiniteSet 𝓕 ∧ (∀ W ∈ 𝓕, IsClopen W) ∧
      ∀ W ∈ 𝓑, r W U → W ∈ 𝓕 := by
    intro U hU
    refine ⟨{W | ∃ k ≤ blk U, W ∈ F k}, locFin_upto F hF (blk U), ?_, ?_⟩
    · rintro W ⟨k, _, hWk⟩
      exact hBcl W (by rw [hBF]; exact mem_iUnion.2 ⟨k, hWk⟩)
    · intro W hW hrW
      have hle : blk W ≤ blk U := by
        rw [hr] at hrW
        rcases Prod.lex_def.1 hrW with h | ⟨h, _⟩
        · exact le_of_lt h
        · exact le_of_eq h
      exact ⟨blk W, hle, hblkB W ((h𝓑mem W).1 hW).1⟩
  -- Step 6: disjointify.
  obtain ⟨𝓥, hcov𝓥, hcl𝓥, hdisj𝓥, hsub𝓥⟩ :=
    exists_disjoint_clopen_refinement 𝓑 hcov𝓑 hcl𝓑 r hwf htri hloc
  refine ⟨𝓥, hcov𝓥, hcl𝓥, hdisj𝓥, fun V hV => ?_⟩
  obtain ⟨U, hU𝓑, hVU⟩ := hsub𝓥 V hV
  have hbd : ∀ p ∈ V, ∀ q ∈ V, ρ p q ≤ t / 2 := fun p hp q hq =>
    ((h𝓑mem U).1 hU𝓑).2 p (hVU hp) q (hVU hq)
  have hbdd : BddAbove ((fun p : X × X => ρ p.1 p.2) '' (V ×ˢ V)) := by
    refine ⟨t / 2, ?_⟩
    rintro _ ⟨⟨p, q⟩, ⟨hp, hq⟩, rfl⟩
    exact hbd p hp q hq
  refine ⟨hbdd, ?_⟩
  have hle : diamWith ρ V ≤ t / 2 := by
    unfold diamWith
    apply Real.sSup_le
    · rintro _ ⟨⟨p, q⟩, ⟨hp, hq⟩, rfl⟩
      exact hbd p hp q hq
    · linarith
  linarith

end Engelking

end I7_3_15_cover_claim

section I7_3_16

open Set Topology
namespace Engelking

universe u

/-- Helper: `Ind` is always at least `-1`. -/
private theorem Ind_ge_neg_one_aux_I7_3_16 (X : Type u) [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := by
  unfold Ind levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    omega
  · exact le_top

/-- Helper: a nonempty space with `Ind ≤ 0` has `Ind = 0`. -/
private theorem Ind_eq_zero_of_nonempty_aux {X : Type u} [TopologicalSpace X] [Nonempty X]
    (h : Ind X ≤ ((0 : ℤ) : WithTop ℤ)) : Ind X = ((0 : ℤ) : WithTop ℤ) := by
  have hne : Ind X ≠ ((-1 : ℤ) : WithTop ℤ) := fun h1 =>
    ((Ind_eq_neg_one_iff X).1 h1).false (Classical.arbitrary X)
  have htop : Ind X ≠ ⊤ := fun ht => by
    rw [ht] at h
    exact absurd h (by simp)
  obtain ⟨k, hk⟩ := WithTop.ne_top_iff_exists.1 htop
  have h0 := Ind_ge_neg_one_aux_I7_3_16 X
  rw [← hk] at h h0 hne ⊢
  have hk1 : k ≤ 0 := by exact_mod_cast h
  have hk2 : -1 ≤ k := by exact_mod_cast h0
  have hk3 : k ≠ -1 := fun e => hne (by rw [e])
  have hk0 : k = 0 := by omega
  rw [hk0]

/-- Helper: `Ind` does not increase along an embedding into a metrizable space. -/
private theorem Ind_le_of_isEmbedding_aux {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hY : IsMetrizable Y) {f : X → Y} (hf : IsEmbedding f) : Ind X ≤ Ind Y := by
  have e : Ind X = Ind (Set.range f) :=
    Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨hf.toHomeomorph⟩)
  rw [e]
  exact Ind_subspace_le_Ind_of_isMetrizable hY (Set.range f)

/-- Helper: inserting a fixed point in coordinate `i` embeds a factor into the product. -/
private theorem isEmbedding_update_aux_I7_3_16 {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (p : ∀ j, X j) (i : ℕ) : IsEmbedding (fun x : X i => Function.update p i x) := by
  have hl : Function.LeftInverse (fun y : (∀ j, X j) => y i)
      (fun x : X i => Function.update p i x) := fun x => by simp
  exact Function.LeftInverse.isEmbedding hl (continuous_apply i)
    (continuous_const.update i continuous_id)

/-- Helper: an injection between discrete spaces is an embedding. -/
private theorem isEmbedding_of_injective_discrete_aux {A B : Type u} [TopologicalSpace A]
    [DiscreteTopology A] [Nonempty A] [TopologicalSpace B] [DiscreteTopology B] {f : A → B}
    (hf : Function.Injective f) : IsEmbedding f :=
  Function.LeftInverse.isEmbedding (Function.leftInverse_invFun hf)
    _root_.continuous_of_discreteTopology _root_.continuous_of_discreteTopology

/-- Helper: a Hausdorff space whose weight is below `ℵ₀` is finite. -/
private theorem finite_of_weight_lt_aleph0_aux_I7_3_16 {Y : Type u} [TopologicalSpace Y] [T2Space Y]
    (h : weight Y < Cardinal.aleph0) : Finite Y := by
  obtain ⟨B, hB, hBc⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hBfin : Finite B := Cardinal.lt_aleph0_iff_finite.1 (by rw [hBc]; exact h)
  have hinj : Function.Injective (fun y : Y => {U : B | y ∈ (U : Set Y)}) := by
    intro y y' hyy
    by_contra hne
    obtain ⟨V, W, hV, hW, hyV, hy'W, hdisj⟩ := t2_separation hne
    obtain ⟨A, hAB, hVA⟩ := hB.2 V hV ⟨y, hyV⟩
    have hyA : y ∈ ⋃₀ A := hVA ▸ hyV
    obtain ⟨U, hUA, hyU⟩ := Set.mem_sUnion.1 hyA
    have hUV : U ⊆ V := hVA ▸ Set.subset_sUnion_of_mem hUA
    have key := Set.ext_iff.1 hyy ⟨U, hAB hUA⟩
    have hy'U : y' ∈ U := key.1 hyU
    exact Set.disjoint_left.1 hdisj (hUV hy'U) hy'W
  exact Finite.of_injective _ hinj

/-- Helper: for `Ind Y = 0` metrizable of weight at most `m` (with `ℵ₀ ≤ m`), `Y` embeds in the
Baire space `B(m)`. -/
private theorem exists_embedding_baire_aux (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    {Y : Type u} [TopologicalSpace Y] (hY : IsMetrizable Y)
    (hInd : Ind Y = ((0 : ℤ) : WithTop ℤ)) (hw : weight Y ≤ m) (hne : Nonempty Y) :
    ∃ f : Y → BaireSpaceOfWeight m, IsEmbedding f := by
  have : TopologicalSpace.MetrizableSpace Y := isMetrizable_iff_metrizableSpace.1 hY
  by_cases hA : Cardinal.aleph0 ≤ weight Y
  · obtain ⟨_, hemb⟩ :=
      baireSpaceOfWeight_isUniversalFor_metrizable_Ind_zero_weight (weight Y) hA
    obtain ⟨g, hg⟩ := hemb Y ⟨hY, hInd, rfl⟩
    have hcard : Cardinal.mk (DiscreteSpace (weight Y)) ≤ Cardinal.mk (DiscreteSpace m) := by
      unfold DiscreteSpace
      rw [Cardinal.mk_out, Cardinal.mk_out]
      exact hw
    obtain ⟨ι⟩ := (Cardinal.le_def _ _).1 hcard
    have : Nonempty (DiscreteSpace (weight Y)) := by
      unfold DiscreteSpace
      exact Cardinal.mk_ne_zero_iff.1 (by rw [Cardinal.mk_out]; exact (Cardinal.aleph0_pos.trans_le hA).ne')
    have hιemb : IsEmbedding ι := isEmbedding_of_injective_discrete_aux ι.injective
    have hφ : IsEmbedding (Pi.map (fun _ : ℕ => ι)) := IsEmbedding.piMap (fun _ => hιemb)
    exact ⟨_, hφ.comp hg⟩
  · have hA' : weight Y < Cardinal.aleph0 := not_le.1 hA
    have : Finite Y := finite_of_weight_lt_aleph0_aux_I7_3_16 hA'
    have : DiscreteTopology Y := Finite.instDiscreteTopology
    have hcard : Cardinal.mk Y ≤ Cardinal.mk (DiscreteSpace m) := by
      unfold DiscreteSpace
      rw [Cardinal.mk_out]
      exact (Cardinal.mk_le_aleph0).trans hm
    obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hcard
    have : Nonempty Y := hne
    refine ⟨fun y (_ : ℕ) => e y, ?_⟩
    have hg : Continuous (fun s : BaireSpaceOfWeight m => Function.invFun e (s 0)) :=
      (_root_.continuous_of_discreteTopology : Continuous (Function.invFun e : DiscreteSpace m → Y)).comp
        (continuous_apply 0)
    have hleft : Function.LeftInverse (fun s : BaireSpaceOfWeight m => Function.invFun e (s 0))
        (fun y (_ : ℕ) => e y) := fun y => Function.leftInverse_invFun e.injective y
    exact Function.LeftInverse.isEmbedding hleft hg
      (continuous_pi fun _ => _root_.continuous_of_discreteTopology)

/-- Helper: a countable product of nonempty metrizable spaces is metrizable. This is Engelking 4.2.4
transported from an index type in `Type u` to `ℕ` via `ULift`. -/
private theorem isMetrizable_pi_nat_aux {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (hne : ∀ i, Nonempty (X i)) (hX : ∀ i, IsMetrizable (X i)) : IsMetrizable (∀ i, X i) := by
  have hY : IsMetrizable (∀ s : ULift.{u} ℕ, X s.down) :=
    (isMetrizable_pi_iff (X := fun s : ULift.{u} ℕ => X s.down) (fun s => hne s.down)).2
      ⟨fun s => hX s.down, Set.univ, Set.countable_univ, fun s hs => absurd (Set.mem_univ s) hs⟩
  have e : (∀ s : ULift.{u} ℕ, X s.down) ≃ₜ (∀ i : ℕ, X i) := Homeomorph.piCongrLeft Equiv.ulift
  have : TopologicalSpace.MetrizableSpace (∀ s : ULift.{u} ℕ, X s.down) :=
    isMetrizable_iff_metrizableSpace.1 hY
  exact isMetrizable_iff_metrizableSpace.2 e.symm.isEmbedding.metrizableSpace

/-- Engelking 7.3.16. A countable Cartesian product of metrizable spaces `X_i` (indexed by `ℕ`, standing for
`i = 1, 2, …`) has Brouwer-Čech dimension `Ind` equal to `0` if and only if each factor `X_i` has `Ind X_i = 0`. -/
theorem Ind_pi_eq_zero_iff_forall_Ind_eq_zero
    {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)] (hX : ∀ i, IsMetrizable (X i)) :
    Ind (∀ i, X i) = ((0 : ℤ) : WithTop ℤ) ↔
      ∀ i, Ind (X i) = ((0 : ℤ) : WithTop ℤ) := by
  constructor
  · intro h i
    have hne : Nonempty (∀ j, X j) := by
      by_contra hc
      rw [not_nonempty_iff] at hc
      have h1 := (Ind_eq_neg_one_iff _).2 hc
      rw [h] at h1
      norm_num at h1
    obtain ⟨p⟩ := hne
    have : Nonempty (X i) := ⟨p i⟩
    have hPi : IsMetrizable (∀ j, X j) := isMetrizable_pi_nat_aux (fun j => ⟨p j⟩) hX
    have hle := Ind_le_of_isEmbedding_aux hPi (isEmbedding_update_aux_I7_3_16 p i)
    rw [h] at hle
    exact Ind_eq_zero_of_nonempty_aux hle
  · intro h
    have hne' : ∀ i, Nonempty (X i) := fun i => by
      by_contra hc
      rw [not_nonempty_iff] at hc
      have h1 := (Ind_eq_neg_one_iff _).2 hc
      rw [h i] at h1
      norm_num at h1
    have hbdd : BddAbove (Set.range (fun i => weight (X i))) := Cardinal.bddAbove_of_small
    set m : Cardinal.{u} := Cardinal.aleph0 ⊔ ⨆ i, weight (X i) with hmdef
    have hm : Cardinal.aleph0 ≤ m := le_sup_left
    have hwm : ∀ i, weight (X i) ≤ m := fun i =>
      le_sup_of_le_right (le_ciSup (f := fun i => weight (X i)) hbdd i)
    have hemb : ∀ i, ∃ f : X i → BaireSpaceOfWeight m, IsEmbedding f := fun i =>
      exists_embedding_baire_aux m hm (hX i) (h i) (hwm i) (hne' i)
    choose f hf using hemb
    have hFemb : IsEmbedding (Pi.map f) := IsEmbedding.piMap hf
    have hBm : IsMetrizable (BaireSpaceOfWeight m) := isMetrizable_nat_pi_discreteSpace m hm
    have hDne : Nonempty (DiscreteSpace m) := Cardinal.mk_ne_zero_iff.1 (by
      unfold DiscreteSpace
      rw [Cardinal.mk_out]
      exact (Cardinal.aleph0_pos.trans_le hm).ne')
    have hBne : Nonempty (BaireSpaceOfWeight m) := ⟨fun _ => hDne.some⟩
    have hPiB : IsMetrizable (∀ _ : ℕ, BaireSpaceOfWeight m) :=
      isMetrizable_pi_nat_aux (fun _ => hBne) (fun _ => hBm)
    have hB0 : Ind (∀ _ : ℕ, BaireSpaceOfWeight m) = ((0 : ℤ) : WithTop ℤ) := by
      let e : (∀ _ : ℕ, BaireSpaceOfWeight m) ≃ₜ BaireSpaceOfWeight m :=
        Homeomorph.piCurry.symm.trans (Homeomorph.piCongrLeft (Y := fun _ : ℕ => DiscreteSpace m) Nat.pairEquiv)
      rw [Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨e⟩)]
      exact Ind_baireSpaceOfWeight_eq_zero m hm
    have hle : Ind (∀ j, X j) ≤ Ind (∀ _ : ℕ, BaireSpaceOfWeight m) :=
      Ind_le_of_isEmbedding_aux hPiB hFemb
    have : Nonempty (∀ j, X j) := ⟨fun j => (hne' j).some⟩
    exact Ind_eq_zero_of_nonempty_aux (hle.trans hB0.le)

end Engelking

end I7_3_16

section I7_3_17

open Set Topology
namespace Engelking

universe u

/-- `Ind` is never below `-1`. -/
private theorem Ind_ge_neg_one_aux_I7_3_17 (Z : Type u) [TopologicalSpace Z] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind Z := by
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- A set whose `Ind` is at most `-1` is empty. -/
private theorem eq_empty_of_Ind_le_neg_one {Z : Type u} [TopologicalSpace Z] (S : Set Z)
    (h : Ind ↥S ≤ ((-1 : ℤ) : WithTop ℤ)) : S = ∅ :=
  Set.isEmpty_coe_sort.1 ((Ind_eq_neg_one_iff _).1 (le_antisymm h (Ind_ge_neg_one_aux_I7_3_17 _)))

/-- The `Ind` of an empty subspace is `-1`. -/
private theorem Ind_eq_neg_one_of_eq_empty {Z : Type u} [TopologicalSpace Z] (S : Set Z)
    (h : S = ∅) : Ind ↥S = ((-1 : ℤ) : WithTop ℤ) :=
  (Ind_eq_neg_one_iff _).2 (Set.isEmpty_coe_sort.2 h)

/-- The subspace `univ × S` of `X × Y` has the same `Ind` as `X × S`. -/
private theorem Ind_univ_prod_eq {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (S : Set Y) : Ind ↥((univ : Set X) ×ˢ S) = Ind (X × ↥S) :=
  Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨(Homeomorph.Set.prod (univ : Set X) S).trans
    ((Homeomorph.Set.univ X).prodCongr (Homeomorph.refl ↥S))⟩)

/-- The subspace `S × univ` of `X × Y` has the same `Ind` as `S × Y`. -/
private theorem Ind_prod_univ_eq {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (S : Set X) : Ind ↥(S ×ˢ (univ : Set Y)) = Ind (↥S × Y) :=
  Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨(Homeomorph.Set.prod S (univ : Set Y)).trans
    ((Homeomorph.refl ↥S).prodCongr (Homeomorph.Set.univ Y))⟩)

/-- Monotonicity of `Ind` under embeddings into a metrizable space. -/
private theorem Ind_le_of_isEmbedding {W Z : Type u} [TopologicalSpace W] [TopologicalSpace Z]
    (hW : IsMetrizable W) (e : Z → W) (he : Topology.IsEmbedding e) : Ind Z ≤ Ind W := by
  have h1 : Ind Z = Ind (Set.range e) :=
    Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨he.toHomeomorph⟩)
  rw [h1]
  exact Ind_subspace_le_Ind_of_isMetrizable hW _

/-- A product of metrizable spaces is metrizable. -/
private theorem isMetrizable_prod' {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsMetrizable X) (hY : IsMetrizable Y) : IsMetrizable (X × Y) := by
  have := isMetrizable_iff_metrizableSpace.1 hX
  have := isMetrizable_iff_metrizableSpace.1 hY
  exact isMetrizable_iff_metrizableSpace.2 inferInstance

/-- Products of locally finite families of sets form a locally finite family. -/
private theorem locallyFiniteSet_image2_prod {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {A : Set (Set X)} {B : Set (Set Y)} (hA : LocallyFiniteSet A) (hB : LocallyFiniteSet B) :
    LocallyFiniteSet (image2 (fun U V : Set _ => U ×ˢ V) A B) := by
  unfold LocallyFiniteSet LocallyFiniteFamily at hA hB ⊢
  rintro ⟨x, y⟩
  obtain ⟨U1, hU1, hfin1⟩ := hA x
  obtain ⟨U2, hU2, hfin2⟩ := hB y
  refine ⟨U1 ×ˢ U2, ⟨hU1.1.prod hU2.1, Set.mk_mem_prod hU1.2 hU2.2⟩, ?_⟩
  have hSA : {P : Set X | P ∈ A ∧ (U1 ∩ P).Nonempty}.Finite :=
    (hfin1.image (fun s : ↥A => (s : Set X))).subset (fun P hP => ⟨⟨P, hP.1⟩, hP.2, rfl⟩)
  have hSB : {Q : Set Y | Q ∈ B ∧ (U2 ∩ Q).Nonempty}.Finite :=
    (hfin2.image (fun s : ↥B => (s : Set Y))).subset (fun Q hQ => ⟨⟨Q, hQ.1⟩, hQ.2, rfl⟩)
  have hfinal : (Subtype.val '' {s : ↥(image2 (fun U V : Set _ => U ×ˢ V) A B) |
      ((U1 ×ˢ U2) ∩ (s : Set (X × Y))).Nonempty}).Finite := by
    refine (Set.Finite.image2 (fun P Q : Set _ => P ×ˢ Q) hSA hSB).subset ?_
    rintro _ ⟨⟨s, hs⟩, hsne, rfl⟩
    obtain ⟨P, hP, Q, hQ, rfl⟩ := hs
    obtain ⟨⟨a, b⟩, ⟨⟨ha1, hb1⟩, ⟨ha2, hb2⟩⟩⟩ := hsne
    exact ⟨P, ⟨hP, a, ha1, ha2⟩, Q, ⟨hQ, b, hb1, hb2⟩, rfl⟩
  exact Set.Finite.of_finite_image hfinal (fun _ _ _ _ h => Subtype.val_injective h)

/-- The induction for the product inequality, for integer bounds `m, n ≥ -1` with `m + n ≥ -1`
and `m + n ≤ k`. Strong induction on `k`. -/
private theorem prod_bound_aux (k : ℕ) :
    ∀ (m n : ℤ), -1 ≤ m → -1 ≤ n → -1 ≤ m + n → m + n ≤ (k : ℤ) →
      ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y],
        IsMetrizable X → IsMetrizable Y →
        Ind X ≤ ((m : ℤ) : WithTop ℤ) → Ind Y ≤ ((n : ℤ) : WithTop ℤ) →
        Ind (X × Y) ≤ ((m + n : ℤ) : WithTop ℤ) := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
  intro m n hm hn hmn hsum X Y _ _ hX hY hXb hYb
  rcases em (Nonempty X ∧ Nonempty Y) with ⟨⟨x0⟩, ⟨y0⟩⟩ | hne
  swap
  · have hE : IsEmpty (X × Y) := by
      rcases not_and_or.1 hne with h | h
      · exact ⟨fun p => (not_nonempty_iff.1 h).false p.1⟩
      · exact ⟨fun p => (not_nonempty_iff.1 h).false p.2⟩
    rw [(Ind_eq_neg_one_iff (X × Y)).2 hE]
    exact WithTop.coe_le_coe.2 hmn
  have hm0 : 0 ≤ m := by
    by_contra hlt
    have hm1 : m = -1 := by omega
    have h1 : Ind X = ((-1 : ℤ) : WithTop ℤ) :=
      le_antisymm (by rw [hm1] at hXb; exact hXb) (Ind_ge_neg_one_aux_I7_3_17 X)
    exact ((Ind_eq_neg_one_iff X).1 h1).false x0
  have hn0 : 0 ≤ n := by
    by_contra hlt
    have hn1 : n = -1 := by omega
    have h1 : Ind Y = ((-1 : ℤ) : WithTop ℤ) :=
      le_antisymm (by rw [hn1] at hYb; exact hYb) (Ind_ge_neg_one_aux_I7_3_17 Y)
    exact ((Ind_eq_neg_one_iff Y).1 h1).false y0
  obtain ⟨a, rfl⟩ : ∃ a : ℕ, (a : ℤ) = m := ⟨m.toNat, Int.toNat_of_nonneg hm0⟩
  obtain ⟨b, rfl⟩ : ∃ b : ℕ, (b : ℤ) = n := ⟨n.toNat, Int.toNat_of_nonneg hn0⟩
  -- Theorem 7.3.8 gives the σ-locally finite bases with boundary bounds.
  obtain ⟨BX, hBX, hBXs, hBXfr⟩ :=
    ((Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable hX a).1).1 hXb
  obtain ⟨BY, hBY, hBYs, hBYfr⟩ :=
    ((Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable hY b).1).1 hYb
  -- The product family is a base for X × Y.
  have hprodB : IsBase (image2 (fun U V : Set _ => U ×ˢ V) BX BY) :=
    isBase_iff_isTopologicalBasis.2
      (TopologicalSpace.IsTopologicalBasis.prod (isBase_iff_isTopologicalBasis.1 hBX)
        (isBase_iff_isTopologicalBasis.1 hBY))
  -- The product family is σ-locally finite.
  have hprodS : IsSigmaLocallyFiniteSet (image2 (fun U V : Set _ => U ×ˢ V) BX BY) := by
    unfold IsSigmaLocallyFiniteSet at hBXs hBYs ⊢
    obtain ⟨FX, hFX, hXeq⟩ := hBXs
    obtain ⟨FY, hFY, hYeq⟩ := hBYs
    refine ⟨fun p => image2 (fun U V : Set _ => U ×ˢ V) (FX (Nat.unpair p).1) (FY (Nat.unpair p).2),
      fun p => locallyFiniteSet_image2_prod (hFX _) (hFY _), ?_⟩
    ext W
    constructor
    · rintro ⟨U, hU, V, hV, rfl⟩
      rw [hXeq] at hU
      rw [hYeq] at hV
      obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hU
      obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hV
      refine Set.mem_iUnion.2 ⟨Nat.pair i j, ?_⟩
      rw [Nat.unpair_pair]
      exact ⟨U, hi, V, hj, rfl⟩
    · intro hW
      obtain ⟨p, hp⟩ := Set.mem_iUnion.1 hW
      obtain ⟨U, hU, V, hV, rfl⟩ := hp
      refine ⟨U, ?_, V, ?_, rfl⟩
      · rw [hXeq]
        exact Set.mem_iUnion.2 ⟨_, hU⟩
      · rw [hYeq]
        exact Set.mem_iUnion.2 ⟨_, hV⟩
  -- The boundary of every product box has `Ind ≤ a + b - 1`.
  have bdry : ∀ U ∈ BX, ∀ V ∈ BY,
      Ind ↥(frontier (U ×ˢ V)) ≤ ((((a + b : ℕ) : ℤ) - 1 : ℤ) : WithTop ℤ) := by
    intro U hU V hV
    have hFU : Ind ↥(frontier U) ≤ (((a : ℤ) - 1 : ℤ) : WithTop ℤ) := hBXfr U hU
    have hFV : Ind ↥(frontier V) ≤ (((b : ℤ) - 1 : ℤ) : WithTop ℤ) := hBYfr V hV
    have hsub : frontier (U ×ˢ V) ⊆ (univ ×ˢ frontier V) ∪ (frontier U ×ˢ univ) := by
      intro p hp
      rw [frontier_prod_eq] at hp
      rcases hp with hp | hp
      · exact Or.inl ⟨mem_univ _, hp.2⟩
      · exact Or.inr ⟨hp.1, mem_univ _⟩
    rcases Nat.eq_zero_or_pos (a + b) with hab | hpos
    · -- Case a + b = 0: both frontiers are empty, hence so is the frontier of the product.
      have hFUe : frontier U = ∅ := eq_empty_of_Ind_le_neg_one _ (by
        have e : ((a : ℤ) - 1) = -1 := by omega
        rw [e] at hFU
        exact hFU)
      have hFVe : frontier V = ∅ := eq_empty_of_Ind_le_neg_one _ (by
        have e : ((b : ℤ) - 1) = -1 := by omega
        rw [e] at hFV
        exact hFV)
      have hempty : frontier (U ×ˢ V) = ∅ := by
        apply Set.eq_empty_of_subset_empty
        intro p hp
        rcases hsub hp with h | h
        · simp [hFVe] at h
        · simp [hFUe] at h
      rw [Ind_eq_neg_one_of_eq_empty _ hempty]
      exact WithTop.coe_le_coe.2 (by omega)
    · -- Case a + b ≥ 1: apply the σ-locally finite sum theorem 7.3.5 to the frontier.
      have pieceA : Ind ↥(univ ×ˢ frontier V : Set (X × Y)) ≤
          (((a : ℤ) + ((b : ℤ) - 1) : ℤ) : WithTop ℤ) := by
        rcases Nat.eq_zero_or_pos b with hb0 | hbpos
        · have hFVe : frontier V = ∅ := eq_empty_of_Ind_le_neg_one _ (by
            have e : ((b : ℤ) - 1) = -1 := by omega
            rw [e] at hFV
            exact hFV)
          rw [Ind_eq_neg_one_of_eq_empty (univ ×ˢ frontier V : Set (X × Y)) (by rw [hFVe]; simp)]
          exact WithTop.coe_le_coe.2 (by omega)
        · rw [Ind_univ_prod_eq]
          exact ih (k - 1) (by omega) (a : ℤ) ((b : ℤ) - 1) (by omega) (by omega) (by omega)
            (by omega) X (frontier V) hX (isMetrizable_subset hY _) hXb hFV
      have pieceB : Ind ↥(frontier U ×ˢ (univ : Set Y)) ≤
          ((((a : ℤ) - 1) + (b : ℤ) : ℤ) : WithTop ℤ) := by
        rcases Nat.eq_zero_or_pos a with ha0 | hapos
        · have hFUe : frontier U = ∅ := eq_empty_of_Ind_le_neg_one _ (by
            have e : ((a : ℤ) - 1) = -1 := by omega
            rw [e] at hFU
            exact hFU)
          rw [Ind_eq_neg_one_of_eq_empty (frontier U ×ˢ (univ : Set Y)) (by rw [hFUe]; simp)]
          exact WithTop.coe_le_coe.2 (by omega)
        · rw [Ind_prod_univ_eq]
          exact ih (k - 1) (by omega) ((a : ℤ) - 1) (b : ℤ) (by omega) (by omega) (by omega)
            (by omega) (frontier U) Y (isMetrizable_subset hX _) hY hFU hYb
      have hZm : IsMetrizable ↥(frontier (U ×ˢ V)) :=
        isMetrizable_subset (isMetrizable_prod' hX hY) _
      let P : Set ↥(frontier (U ×ˢ V)) := Subtype.val ⁻¹' (univ ×ˢ frontier V)
      let Q : Set ↥(frontier (U ×ˢ V)) := Subtype.val ⁻¹' (frontier U ×ˢ univ)
      have hcov : IsClosedCover (fun s : Bool => cond s P Q) := by
        unfold IsClosedCover IsCover
        refine ⟨?_, ?_⟩
        · apply Set.eq_univ_of_forall
          intro z
          rcases hsub z.2 with h | h
          · exact Set.mem_iUnion.2 ⟨true, h⟩
          · exact Set.mem_iUnion.2 ⟨false, h⟩
        · intro s
          cases s
          · exact (isClosed_frontier.prod isClosed_univ).preimage continuous_subtypeVal
          · exact (isClosed_univ.prod isClosed_frontier).preimage continuous_subtypeVal
      have hsig : IsSigmaLocallyFiniteFamily (fun s : Bool => cond s P Q) := by
        unfold IsSigmaLocallyFiniteFamily
        refine ⟨fun _ => univ, fun _ => ?_, fun s => ⟨0, mem_univ s⟩⟩
        unfold LocallyFiniteFamily
        intro z
        exact ⟨univ, ⟨isOpen_univ, mem_univ _⟩, Set.toFinite _⟩
      have hF : ∀ s : Bool, Ind ↥((fun s : Bool => cond s P Q) s) ≤
          (((a + b - 1 : ℕ) : ℤ) : WithTop ℤ) := by
        intro s
        cases s
        · have hmet : IsMetrizable ↥(frontier U ×ˢ (univ : Set Y)) :=
            isMetrizable_subset (isMetrizable_prod' hX hY) _
          have hemb0 : Topology.IsEmbedding (fun z : ↥Q => z.1.1) :=
            Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal
          have hemb : Topology.IsEmbedding (Set.codRestrict (fun z : ↥Q => z.1.1)
              (frontier U ×ˢ (univ : Set Y)) (fun z => z.2)) :=
            Topology.IsEmbedding.codRestrict hemb0 _ _
          have e : ((a : ℤ) - 1 + (b : ℤ)) = ((a + b - 1 : ℕ) : ℤ) := by omega
          rw [e] at pieceB
          exact le_trans (Ind_le_of_isEmbedding hmet _ hemb) pieceB
        · have hmet : IsMetrizable ↥(univ ×ˢ frontier V : Set (X × Y)) :=
            isMetrizable_subset (isMetrizable_prod' hX hY) _
          have hemb0 : Topology.IsEmbedding (fun z : ↥P => z.1.1) :=
            Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal
          have hemb : Topology.IsEmbedding (Set.codRestrict (fun z : ↥P => z.1.1)
              (univ ×ˢ frontier V : Set (X × Y)) (fun z => z.2)) :=
            Topology.IsEmbedding.codRestrict hemb0 _ _
          have e : ((a : ℤ) + ((b : ℤ) - 1)) = ((a + b - 1 : ℕ) : ℤ) := by omega
          rw [e] at pieceA
          exact le_trans (Ind_le_of_isEmbedding hmet _ hemb) pieceA
      have hres : Ind ↥(frontier (U ×ˢ V)) ≤ (((a + b - 1 : ℕ) : ℤ) : WithTop ℤ) :=
        Ind_le_of_isMetrizable_of_isSigmaLocallyFiniteClosedCover hZm _ hcov hsig (a + b - 1) hF
      have e3 : ((a + b - 1 : ℕ) : ℤ) = ((a + b : ℕ) : ℤ) - 1 := by omega
      rw [e3] at hres
      exact hres
  have hbd : ∀ W ∈ image2 (fun U V : Set _ => U ×ˢ V) BX BY,
      Ind ↥(frontier W) ≤ ((((a + b : ℕ) : ℤ) - 1 : ℤ) : WithTop ℤ) := by
    rintro _ ⟨U, hU, V, hV, rfl⟩
    exact bdry U hU V hV
  have hfin := ((Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable
    (isMetrizable_prod' hX hY) (a + b)).1).2 ⟨_, hprodB, hprodS, hbd⟩
  rw [← Nat.cast_add]
  exact hfin

/-- Engelking 7.3.17. For metrizable spaces `X` and `Y`, at least one of them non-empty, the Brouwer-Čech
dimension of the product satisfies `Ind (X × Y) ≤ Ind X + Ind Y`. -/
theorem Ind_prod_le_Ind_add_Ind_of_isMetrizable {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsMetrizable X) (hY : IsMetrizable Y) (hne : Nonempty X ∨ Nonempty Y) :
    Ind (X × Y) ≤ Ind X + Ind Y := by
  by_cases hXt : Ind X = ⊤
  · rw [hXt, WithTop.top_add]
    exact le_top
  by_cases hYt : Ind Y = ⊤
  · rw [hYt, WithTop.add_top]
    exact le_top
  obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.1 hXt
  obtain ⟨b, hb⟩ := WithTop.ne_top_iff_exists.1 hYt
  have ha1 : -1 ≤ a := by
    have := Ind_ge_neg_one_aux_I7_3_17 X
    rw [← ha] at this
    exact WithTop.coe_le_coe.1 this
  have hb1 : -1 ≤ b := by
    have := Ind_ge_neg_one_aux_I7_3_17 Y
    rw [← hb] at this
    exact WithTop.coe_le_coe.1 this
  have hsum : -1 ≤ a + b := by
    rcases hne with ⟨x⟩ | ⟨y⟩
    · have h0 : 0 ≤ a := by
        by_contra hlt
        have hm1 : a = -1 := by omega
        have h1 : Ind X = ((-1 : ℤ) : WithTop ℤ) := by rw [← ha, hm1]
        exact (not_nonempty_iff.2 ((Ind_eq_neg_one_iff X).1 h1)) x
      omega
    · have h0 : 0 ≤ b := by
        by_contra hlt
        have hm1 : b = -1 := by omega
        have h1 : Ind Y = ((-1 : ℤ) : WithTop ℤ) := by rw [← hb, hm1]
        exact (not_nonempty_iff.2 ((Ind_eq_neg_one_iff Y).1 h1)) y
      omega
  have key := prod_bound_aux (a + b).toNat a b ha1 hb1 hsum (Int.self_le_toNat _) X Y hX hY
    (le_of_eq ha.symm) (le_of_eq hb.symm)
  rw [← ha, ← hb, ← WithTop.coe_add]
  exact key

end Engelking

end I7_3_17

section I7_3_App_thm1

open Set Topology
namespace Engelking

/-- The standard simplex of coefficient vectors `t ∈ ℝ^(m+1)`: nonnegative coordinates summing to `1`. -/
private abbrev coeffSimplex_I7_3_App_thm1 (m : ℕ) : Set (Fin (m + 1) → ℝ) :=
  {t | (∀ j, 0 ≤ t j) ∧ ∑ j, t j = 1}

/-- The simplex spanned by `a` is the image of the coefficient simplex under the map `t ↦ ∑ tⱼ aⱼ`. -/
private theorem simplexSpan_eq_image_coeffSimplex {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) :
    simplexSpan a = (fun t : Fin (m + 1) → ℝ => ∑ j, t j • a j) '' coeffSimplex_I7_3_App_thm1 m := by
  ext x
  constructor
  · rintro ⟨t, h1, h2, rfl⟩
    exact ⟨t, ⟨h2, h1⟩, rfl⟩
  · rintro ⟨t, ⟨h2, h1⟩, rfl⟩
    exact ⟨t, h1, h2, rfl⟩

/-- The map `t ↦ ∑ tⱼ aⱼ` is continuous on all of `ℝ^(m+1)`. -/
private theorem continuous_linComb {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) :
    Continuous (fun t : Fin (m + 1) → ℝ => ∑ j, t j • a j) := by
  fun_prop

/-- A point of the coefficient simplex has each coordinate at most `1`. -/
private theorem le_one_of_mem_coeffSimplex {m : ℕ} {t : Fin (m + 1) → ℝ}
    (ht : t ∈ coeffSimplex_I7_3_App_thm1 m) (j : Fin (m + 1)) : t j ≤ 1 := by
  obtain ⟨h0, h1⟩ := ht
  rw [← h1]
  exact Finset.single_le_sum (fun i _ => h0 i) (Finset.mem_univ j)

/-- The coefficient simplex is compact: it is closed and lies in the cube `[0,1]^(m+1)`. -/
private theorem isCompact_coeffSimplex (m : ℕ) : IsCompact (coeffSimplex_I7_3_App_thm1 m) := by
  have hclosed : IsClosed (coeffSimplex_I7_3_App_thm1 m) := by
    show IsClosed ({t : Fin (m + 1) → ℝ | ∀ j, 0 ≤ t j} ∩ {t | ∑ j, t j = 1})
    refine IsClosed.inter ?_ ?_
    · simp only [Set.ofPred_forall]
      exact isClosed_iInter fun j => isClosed_le continuous_const (continuous_apply j)
    · exact isClosed_eq (by fun_prop) continuous_const
  have hsub : coeffSimplex_I7_3_App_thm1 m ⊆ Icc 0 1 := fun t ht =>
    ⟨fun j => ht.1 j, fun j => le_one_of_mem_coeffSimplex ht j⟩
  exact IsCompact.of_isClosed_subset isCompact_Icc hclosed hsub

/-- Coordinates of a point of the coefficient simplex are nonnegative. -/
private theorem nonneg_of_mem_coeffSimplex {m : ℕ} {t : Fin (m + 1) → ℝ}
    (ht : t ∈ coeffSimplex_I7_3_App_thm1 m) (i : Fin (m + 1)) : 0 ≤ t i :=
  ht.1 i

/-- Coordinates of a point of the coefficient simplex sum to `1`. -/
private theorem sum_of_mem_coeffSimplex {m : ℕ} {t : Fin (m + 1) → ℝ}
    (ht : t ∈ coeffSimplex_I7_3_App_thm1 m) : ∑ i, t i = 1 :=
  ht.2

/-- Engelking 7.3.App.thm1. If the points `a₀, …, a_m` of `ℝⁿ` are linearly independent, then the simplex
they span is a compact subspace of `ℝⁿ`. -/
theorem isCompact_simplexSpan_of_isLinIndepPoints {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) : IsCompact (simplexSpan a) := by
  -- The simplex is a continuous image of the compact simplex of coefficient vectors.
  -- Compactness needs no independence, so the hypothesis is not used.
  have _ := ha
  rw [simplexSpan_eq_image_coeffSimplex]
  exact (isCompact_coeffSimplex m).image (continuous_linComb a)

/-- Engelking 7.3.App.thm1. If the points `a₀, …, a_m` of `ℝⁿ` are linearly independent, then for each vertex
index `j` there is a continuous map from the simplex they span into `I` which takes, at each point, the value of
the `j`-th barycentric coordinate of that point. (The barycentric coordinates are unique by linear independence,
so this map is the coordinate function `λⱼ`.) -/
theorem exists_continuous_barycentricCoord_of_isLinIndepPoints {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) (j : Fin (m + 1)) :
    ∃ f : ↥(simplexSpan a) → unitInterval, Continuous f ∧
      ∀ (x : ↥(simplexSpan a)) (t : Fin (m + 1) → ℝ),
        IsBarycentricCoordsOf a (x : Fin n → ℝ) t → ((f x : unitInterval) : ℝ) = t j := by
  classical
  have : CompactSpace (coeffSimplex_I7_3_App_thm1 m) := isCompact_iff_compactSpace.mp (isCompact_coeffSimplex m)
  -- The map `G : T → S`, `t ↦ ∑ tᵢ aᵢ`, from the coefficient simplex `T` onto the simplex `S`.
  have hmem : ∀ t : coeffSimplex_I7_3_App_thm1 m, ∑ i, t.1 i • a i ∈ simplexSpan a := fun t => by
    rw [simplexSpan_eq_image_coeffSimplex]
    exact ⟨t.1, t.2, rfl⟩
  let G : coeffSimplex_I7_3_App_thm1 m → simplexSpan a := fun t => ⟨∑ i, t.1 i • a i, hmem t⟩
  have hGcont : Continuous G :=
    Continuous.subtype_mk ((continuous_linComb a).comp continuous_subtypeVal) hmem
  -- `G` is injective, by linear independence of the vertices.
  have hinj : Function.Injective G := by
    intro s t hst
    have h := congrArg Subtype.val hst
    have h0 : ∑ i, (s.1 i - t.1 i) • a i = 0 := by
      simp only [sub_smul, Finset.sum_sub_distrib]
      rw [sub_eq_zero]
      exact h
    have hsum : ∑ i, (s.1 i - t.1 i) = 0 := by
      rw [Finset.sum_sub_distrib, sum_of_mem_coeffSimplex s.2, sum_of_mem_coeffSimplex t.2, sub_self]
    apply Subtype.ext
    funext j
    have : s.1 j - t.1 j = 0 := ha (fun i => s.1 i - t.1 i) h0 hsum j
    linarith
  -- `G` is surjective, by the definition of the simplex.
  have hsurj : Function.Surjective G := by
    rintro ⟨x, hx⟩
    have hx' := hx
    rw [simplexSpan_eq_image_coeffSimplex] at hx'
    obtain ⟨t, ht, rfl⟩ := hx'
    exact ⟨⟨t, ht⟩, rfl⟩
  -- A continuous bijection from a compact space onto a Hausdorff space is a homeomorphism.
  let Hm : coeffSimplex_I7_3_App_thm1 m ≃ₜ simplexSpan a :=
    Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective G ⟨hinj, hsurj⟩) hGcont
  have key : ∀ x : simplexSpan a, G (Hm.symm x) = x := fun x => Hm.apply_symm_apply x
  refine ⟨fun x => ⟨(Hm.symm x).1 j, nonneg_of_mem_coeffSimplex (Hm.symm x).2 j,
    le_one_of_mem_coeffSimplex (Hm.symm x).2 j⟩, ?_, ?_⟩
  · have hc : Continuous (fun x : simplexSpan a => (Hm.symm x).1 j) :=
      ((continuous_apply j).comp continuous_subtypeVal).comp Hm.symm.continuous
    exact hc.subtype_mk _
  · intro x t ht
    -- The coordinates of `x` with respect to `a` are unique, and `Hm.symm x` provides a solution.
    have hs : IsBarycentricCoordsOf a (x : Fin n → ℝ) (Hm.symm x).1 :=
      ⟨sum_of_mem_coeffSimplex (Hm.symm x).2, nonneg_of_mem_coeffSimplex (Hm.symm x).2,
        (congrArg Subtype.val (key x)).symm⟩
    have heq : t = (Hm.symm x).1 := IsBarycentricCoordsOf.unique ha ht hs
    show (Hm.symm x).1 j = t j
    rw [heq]

end Engelking

end I7_3_App_thm1

section I7_3_App_cor_homeo_simplices

open Set Topology
namespace Engelking

/-- The standard simplex of coefficient vectors `t ∈ ℝ^(m+1)`: nonnegative coordinates summing to `1`. -/
private abbrev coeffSimplex_I7_3_App_cor_homeo_simplices (m : ℕ) : Set (Fin (m + 1) → ℝ) :=
  {t | (∀ j, 0 ≤ t j) ∧ ∑ j, t j = 1}

/-- The coefficient simplex is compact: it is closed and lies in the cube `[0,1]^(m+1)`. -/
private theorem isCompact_coeffSimplex' (m : ℕ) : IsCompact (coeffSimplex_I7_3_App_cor_homeo_simplices m) := by
  have hclosed : IsClosed (coeffSimplex_I7_3_App_cor_homeo_simplices m) := by
    show IsClosed ({t : Fin (m + 1) → ℝ | ∀ j, 0 ≤ t j} ∩ {t | ∑ j, t j = 1})
    refine IsClosed.inter ?_ ?_
    · simp only [Set.ofPred_forall]
      exact isClosed_iInter fun j => isClosed_le continuous_const (continuous_apply j)
    · exact isClosed_eq (by fun_prop) continuous_const
  have hsub : coeffSimplex_I7_3_App_cor_homeo_simplices m ⊆ Icc 0 1 := fun t ht => by
    refine ⟨fun j => ht.1 j, fun j => ?_⟩
    show t j ≤ 1
    rw [← ht.2]
    exact Finset.single_le_sum (fun i _ => ht.1 i) (Finset.mem_univ j)
  exact IsCompact.of_isClosed_subset isCompact_Icc hclosed hsub

/-- The map `t ↦ ∑ tⱼ aⱼ` from the coefficient simplex to the simplex spanned by `a`, is a homeomorphism
when the vertices `a` are linearly independent: it is a continuous bijection from a compact space onto a
Hausdorff space. -/
private noncomputable def coeffHomeo {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (ha : IsLinIndepPoints a) :
    ↥(coeffSimplex_I7_3_App_cor_homeo_simplices m) ≃ₜ ↥(simplexSpan a) := by
  classical
  haveI : CompactSpace ↥(coeffSimplex_I7_3_App_cor_homeo_simplices m) := isCompact_iff_compactSpace.mp (isCompact_coeffSimplex' m)
  have hcont : Continuous (fun t : Fin (m + 1) → ℝ => ∑ j, t j • a j) := by fun_prop
  have hmem : ∀ t : ↥(coeffSimplex_I7_3_App_cor_homeo_simplices m), ∑ i, t.1 i • a i ∈ simplexSpan a := fun t =>
    ⟨t.1, t.2.2, t.2.1, rfl⟩
  let G : ↥(coeffSimplex_I7_3_App_cor_homeo_simplices m) → ↥(simplexSpan a) := fun t => ⟨∑ i, t.1 i • a i, hmem t⟩
  have hGcont : Continuous G :=
    Continuous.subtype_mk (hcont.comp continuous_subtypeVal) hmem
  have hinj : Function.Injective G := by
    intro s t hst
    have h := congrArg Subtype.val hst
    have h0 : ∑ i, (s.1 i - t.1 i) • a i = 0 := by
      simp only [sub_smul, Finset.sum_sub_distrib]
      rw [sub_eq_zero]
      exact h
    have hsum : ∑ i, (s.1 i - t.1 i) = 0 := by
      rw [Finset.sum_sub_distrib, s.2.2, t.2.2, sub_self]
    apply Subtype.ext
    funext j
    have : s.1 j - t.1 j = 0 := ha (fun i => s.1 i - t.1 i) h0 hsum j
    linarith
  have hsurj : Function.Surjective G := by
    rintro ⟨x, t, h1, h2, rfl⟩
    exact ⟨⟨t, h2, h1⟩, rfl⟩
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective G ⟨hinj, hsurj⟩) hGcont

/-- Engelking 7.3.App.cor-homeo-simplices. Any two `m`-dimensional simplexes are homeomorphic. The two simplexes
are spanned by linearly independent families `a` and `b` of `m + 1` points, and they may lie in ℝⁿ and ℝᵏ for
different `n` and `k`, since the book does not tie them to one ambient space. -/
theorem homeomorphic_simplexSpan_of_isLinIndepPoints {n k m : ℕ}
    (a : Fin (m + 1) → (Fin n → ℝ)) (b : Fin (m + 1) → (Fin k → ℝ))
    (ha : IsLinIndepPoints a) (hb : IsLinIndepPoints b) :
    Homeomorphic ↥(simplexSpan a) ↥(simplexSpan b) :=
  homeomorphic_iff_nonempty.mpr ⟨(coeffHomeo a ha).symm.trans (coeffHomeo b hb)⟩

end Engelking

end I7_3_App_cor_homeo_simplices

section I7_3_App_thm4

open Set Topology
namespace Engelking

/-- A face of a simplex is contained in it. -/
private lemma thm4_face_subset {n : ℕ} {F R : Set (Fin n → ℝ)} (h : IsFaceOf F R) : F ⊆ R := by
  obtain ⟨m, a, _, hR, k, e, _, hF⟩ := h
  rw [hF, hR, simplexSpan_eq_convexHull, simplexSpan_eq_convexHull]
  apply convexHull_mono
  rintro _ ⟨i, rfl⟩
  exact ⟨e i, rfl⟩

/-- A vertex of a simplex lies in it. -/
private lemma thm4_vertex_mem {n : ℕ} {v : Fin n → ℝ} {T : Set (Fin n → ℝ)} (h : IsVertexOf v T) :
    v ∈ T :=
  thm4_face_subset h (mem_singleton v)

/-- The barycentre of a simplex lies in it. -/
private lemma thm4_barycenter_mem {n : ℕ} {F : Set (Fin n → ℝ)} {p : Fin n → ℝ}
    (h : IsBarycenterOfSimplex F p) : p ∈ F := by
  obtain ⟨m, a, _, hF, hp⟩ := h
  rw [hF, hp, mem_simplexSpan_iff_exists_barycentricCoordsOf]
  refine ⟨fun _ => ((m : ℝ) + 1)⁻¹, ?_⟩
  unfold IsBarycentricCoordsOf
  refine ⟨?_, fun j => inv_nonneg.2 (by positivity), rfl⟩
  simp [Finset.sum_const, Finset.card_univ]
  field_simp

/-- Every member of the `l`-th barycentric subdivision of a convex set lies in that set. -/
private lemma thm4_bary_subset {n : ℕ} {S : Set (Fin n → ℝ)} (hS : Convex ℝ S) :
    ∀ l : ℕ, ∀ T ∈ barycentricIterate S l, T ⊆ S := by
  intro l
  induction l with
  | zero =>
    intro T hT
    simp only [barycentricIterate, mem_singleton_iff] at hT
    rw [hT]
  | succ l ih =>
    intro T hT
    simp only [barycentricIterate, mem_ofPred_eq] at hT
    obtain ⟨R, hR, k, F, b, hF, _, hb, hTb⟩ := hT
    have hRS : R ⊆ S := ih R hR
    have hbS : ∀ i, b i ∈ S := fun i =>
      hRS (thm4_face_subset (hF i) (thm4_barycenter_mem (hb i)))
    rw [hTb, simplexSpan_eq_convexHull]
    exact convexHull_min (range_subset_iff.2 hbS) hS

/-- Euclidean distance is continuous on pairs of points. -/
private lemma thm4_continuous_euclideanDist {n : ℕ} :
    Continuous (fun p : (Fin n → ℝ) × (Fin n → ℝ) => euclideanDist p.1 p.2) := by
  unfold euclideanDist
  fun_prop

/-- On a compact set, the Euclidean distances of pairs of points of any subset are bounded. -/
private lemma thm4_dist_bdd {n : ℕ} {S A : Set (Fin n → ℝ)} (hS : IsCompact S) (hA : A ⊆ S) :
    BddAbove ((fun p : (Fin n → ℝ) × (Fin n → ℝ) => euclideanDist p.1 p.2) '' (A ×ˢ A)) := by
  refine BddAbove.mono (image_mono (prod_mono hA hA)) ?_
  exact (hS.prod hS).bddAbove_image thm4_continuous_euclideanDist.continuousOn

/-- The diameter of a subset of a compact set is bounded uniformly. -/
private lemma thm4_diam_le {n : ℕ} {S A : Set (Fin n → ℝ)} (hS : IsCompact S) (hA : A ⊆ S) :
    diamWith euclideanDist A ≤
      max (sSup ((fun p : (Fin n → ℝ) × (Fin n → ℝ) => euclideanDist p.1 p.2) '' (S ×ˢ S))) 0 := by
  unfold diamWith
  refine Real.sSup_le ?_ (le_max_right _ _)
  rintro _ ⟨p, hp, rfl⟩
  exact le_max_of_le_left
    (le_csSup (thm4_dist_bdd hS subset_rfl) ⟨p, prod_mono hA hA hp, rfl⟩)

/-- The Euclidean space model of `ℝⁿ`, used so that balls are Euclidean balls. -/
private abbrev thm4_toL {n : ℕ} : (Fin n → ℝ) → EuclideanSpace ℝ (Fin n) := WithLp.toLp 2

private lemma thm4_dist_toL {n : ℕ} (x y : Fin n → ℝ) :
    dist (thm4_toL x) (thm4_toL y) = euclideanDist x y := by
  rw [EuclideanSpace.dist_eq, euclideanDist]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  simp [Real.dist_eq, sq_abs]

/-- Summing over the image of an injective enumeration equals summing over all indices, provided the
function vanishes off the range. -/
private lemma thm4_sum_range {M : Type*} [AddCommMonoid M] {m k : ℕ} (e : Fin (k + 1) → Fin (m + 1))
    (he : Function.Injective e) (f : Fin (m + 1) → M) (hf : ∀ j, j ∉ Set.range e → f j = 0) :
    ∑ i, f (e i) = ∑ j, f j := by
  have h1 : ∑ i, f (e i) = ∑ j ∈ Finset.univ.image e, f j :=
    (Finset.sum_image (fun x _ y _ h => he h)).symm
  rw [h1]
  apply Finset.sum_subset (Finset.subset_univ _)
  intro j _ hj
  exact hf j (fun ⟨i, hi⟩ => hj (Finset.mem_image.2 ⟨i, Finset.mem_univ _, hi⟩))

/-- A point with barycentric coordinates supported on the range of an injective index map lies in the
face spanned by those vertices. -/
private lemma thm4_mem_comp_of_supp {n m k : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    {e : Fin (k + 1) → Fin (m + 1)} (he : Function.Injective e) {x : Fin n → ℝ} {t : Fin (m + 1) → ℝ}
    (ht : IsBarycentricCoordsOf a x t) (hsupp : ∀ j, j ∉ Set.range e → t j = 0) :
    x ∈ simplexSpan (a ∘ e) := by
  rw [simplexSpan, Set.mem_ofPred_eq]
  refine ⟨fun i => t (e i), ?_, fun i => ht.2.1 _, ?_⟩
  · exact (thm4_sum_range e he t hsupp).trans ht.1
  · rw [ht.2.2]
    exact (thm4_sum_range e he (fun j => t j • a j) (fun j hj => by simp [hsupp j hj])).symm

/-- Conversely, if `x` lies in the face spanned by `a ∘ e`, its barycentric coordinates with respect to `a`
vanish off the range of `e`. -/
private lemma thm4_supp_of_mem_comp {n m k : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (ha : IsLinIndepPoints a)
    {e : Fin (k + 1) → Fin (m + 1)} {x : Fin n → ℝ} {t : Fin (m + 1) → ℝ}
    (ht : IsBarycentricCoordsOf a x t) (hx : x ∈ simplexSpan (a ∘ e)) :
    ∀ j, j ∉ Set.range e → t j = 0 := by
  obtain ⟨s, hs1, hs0, hxs⟩ := hx
  obtain ⟨u, hu⟩ : ∃ u : Fin (m + 1) → ℝ, u = fun j => ∑ i, if e i = j then s i else 0 := ⟨_, rfl⟩
  have hu_sum : ∑ j, u j = 1 := by
    simp only [hu]
    rw [Finset.sum_comm]
    simpa using hs1
  have hu_nonneg : ∀ j, 0 ≤ u j := fun j => by
    simp only [hu]
    exact Finset.sum_nonneg fun i _ => by
      split_ifs
      · exact hs0 i
      · exact le_refl 0
  have hu_comb : x = ∑ j, u j • a j := by
    rw [hxs]
    simp only [hu, Finset.sum_smul, ite_smul, zero_smul]
    rw [Finset.sum_comm]
    simp
  have hu_bary : IsBarycentricCoordsOf a x u := by
    unfold IsBarycentricCoordsOf
    exact ⟨hu_sum, hu_nonneg, hu_comb⟩
  have htu : t = u := IsBarycentricCoordsOf.unique ha ht hu_bary
  intro j hj
  rw [htu, hu]
  apply Finset.sum_eq_zero
  intro i _
  split_ifs with h
  · exact absurd ⟨i, h⟩ hj
  · rfl

/-- Engelking 7.3.App.thm4. Knaster-Kuratowski-Mazurkiewicz type covering theorem. Let `a` be linearly
independent vertices `a₀, …, a_m` of `ℝⁿ`, with simplex `S = simplexSpan a`. Let `F₀, …, F_m` be closed
subsets of `S`. If for every face of `S`, spanned by vertices `a ∘ e` for an injective index map `e`, the face
is contained in the union of the sets `F (e j)`, then the intersection of all the `F i` is nonempty. -/
theorem nonempty_iInter_of_closed_of_faces_subset_union {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) (F : Fin (m + 1) → Set (Fin n → ℝ))
    (hsub : ∀ i, F i ⊆ simplexSpan a)
    (hclosed : ∀ i, IsClosed ((fun x : simplexSpan a => (x : Fin n → ℝ)) ⁻¹' F i))
    (hface : ∀ (k : ℕ) (e : Fin (k + 1) → Fin (m + 1)), Function.Injective e →
      simplexSpan (a ∘ e) ⊆ ⋃ j, F (e j)) :
    (⋂ i, F i).Nonempty := by
  classical
  by_contra hne
  have hempty : ⋂ i, F i = ∅ := Set.not_nonempty_iff_eq_empty.1 hne
  have hScomp : IsCompact (simplexSpan a) := isCompact_simplexSpan_of_isLinIndepPoints a ha
  have hS1 : IsSimplex (simplexSpan a) := ⟨m, a, ha, rfl⟩
  have hSconv : Convex ℝ (simplexSpan a) := by
    rw [simplexSpan_eq_convexHull]
    exact convex_convexHull ℝ _
  -- each `F i` is compact, hence closed in `ℝⁿ`
  have hFcomp : ∀ i, IsCompact (F i) := by
    intro i
    have : CompactSpace (simplexSpan a) := isCompact_iff_compactSpace.mp hScomp
    have hFi : F i = Subtype.val '' ((fun x : simplexSpan a => (x : Fin n → ℝ)) ⁻¹' F i) := by
      ext y
      constructor
      · intro hy
        exact ⟨⟨y, hsub i hy⟩, hy, rfl⟩
      · rintro ⟨x, hx, rfl⟩
        exact hx
    rw [hFi]
    exact (hclosed i).isCompact.image continuous_subtypeVal
  have hφcont : Continuous (thm4_toL (n := n)) := PiLp.continuous_toLp 2 (fun _ : Fin n => ℝ)
  have hφinj : Function.Injective (thm4_toL (n := n)) := WithLp.toLp_injective 2
  -- the open cover of the simplex by complements of the (compact) sets `F i`
  have hcover : thm4_toL '' simplexSpan a ⊆ ⋃ i, (thm4_toL '' F i)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩
    by_contra hcon
    have hxall : ∀ i, x ∈ F i := by
      intro i
      by_contra hxi
      exact hcon (mem_iUnion.2 ⟨i, fun hmem => by
        obtain ⟨y, hy, hyx⟩ := hmem
        exact hxi (hφinj hyx ▸ hy)⟩)
    have hmem : x ∈ ⋂ i, F i := mem_iInter.2 hxall
    rw [hempty] at hmem
    simp at hmem
  have hCcomp : IsCompact (thm4_toL '' simplexSpan a) := hScomp.image hφcont
  have hopen : ∀ i, IsOpen (thm4_toL '' F i)ᶜ := fun i =>
    (((hFcomp i).image hφcont).isClosed).isOpen_compl
  obtain ⟨δ, hδ, hleb⟩ := lebesgue_number_lemma_of_metric hCcomp hopen hcover
  -- a mesh below `δ`
  obtain ⟨l, hl⟩ := exists_simplicialMesh_barycentricIterate_lt (simplexSpan a) hS1 δ hδ
  obtain ⟨P, hP⟩ : ∃ P, P = barycentricIterate (simplexSpan a) l := ⟨_, rfl⟩
  rw [← hP] at hl
  have hPsub : ∀ T ∈ P, T ⊆ simplexSpan a := by
    rw [hP]
    exact thm4_bary_subset hSconv l
  have hdiam : ∀ T ∈ P, ∀ x ∈ T, ∀ y ∈ T, euclideanDist x y < δ := by
    intro T hT x hx y hy
    have hbdd : BddAbove ((fun T : Set (Fin n → ℝ) => diamWith euclideanDist T) '' P) := by
      refine ⟨max (sSup ((fun p : (Fin n → ℝ) × (Fin n → ℝ) => euclideanDist p.1 p.2) ''
        (simplexSpan a ×ˢ simplexSpan a))) 0, fun x hx' => ?_⟩
      obtain ⟨T', hT', rfl⟩ := hx'
      exact thm4_diam_le hScomp (hPsub T' hT')
    have h1 : diamWith euclideanDist T ≤ simplicialMesh P :=
      le_csSup hbdd ⟨T, hT, rfl⟩
    have h2 : euclideanDist x y ≤ diamWith euclideanDist T :=
      le_csSup (thm4_dist_bdd hScomp (hPsub T hT)) ⟨(x, y), ⟨hx, hy⟩, rfl⟩
    exact lt_of_le_of_lt (h2.trans h1) hl
  -- the vertices of the subdivision, and the Sperner labelling
  obtain ⟨V, hVdef⟩ : ∃ V : Set (Fin n → ℝ), V = {v | ∃ S' ∈ P, IsVertexOf v S'} := ⟨_, rfl⟩
  have hVmem : ∀ v, v ∈ V ↔ ∃ S' ∈ P, IsVertexOf v S' := fun v => by
    rw [hVdef, Set.mem_ofPred_eq]
  have hVS : ∀ v ∈ V, v ∈ simplexSpan a := by
    intro v hv
    obtain ⟨T, hT, hvT⟩ := (hVmem v).1 hv
    exact hPsub T hT (thm4_vertex_mem hvT)
  have key : ∀ v ∈ V, ∃ i, v ∈ F i ∧
      ∀ k (e : Fin (k + 1) → Fin (m + 1)), Function.Injective e → v ∈ simplexSpan (a ∘ e) →
        i ∈ Set.range e := by
    intro v hv
    obtain ⟨t, ht⟩ := (mem_simplexSpan_iff_exists_barycentricCoordsOf a v).1 (hVS v hv)
    obtain ⟨J, hJ⟩ : ∃ J : Finset (Fin (m + 1)), J = Finset.univ.filter (fun j => t j ≠ 0) :=
      ⟨_, rfl⟩
    have hmemJ : ∀ j, j ∈ J ↔ t j ≠ 0 := by
      intro j
      rw [hJ, Finset.mem_filter]
      simp
    have hJne : J.Nonempty := by
      by_contra hne'
      rw [Finset.not_nonempty_iff_eq_empty] at hne'
      have h0 : ∀ j, t j = 0 := fun j => by
        by_contra hj
        have hjJ : j ∈ J := (hmemJ j).2 hj
        rw [hne'] at hjJ
        simp at hjJ
      have hsum := ht.1
      simp [h0] at hsum
    obtain ⟨k, hk⟩ : ∃ k, J.card = k + 1 := ⟨J.card - 1, by
      have := Finset.card_pos.2 hJne
      omega⟩
    obtain ⟨e, he⟩ : ∃ e : Fin (k + 1) → Fin (m + 1), e = J.orderEmbOfFin hk := ⟨_, rfl⟩
    have hinj : Function.Injective e := by
      rw [he]
      exact (J.orderEmbOfFin hk).injective
    have hrange : Set.range e = (J : Set (Fin (m + 1))) := by
      rw [he]
      exact Finset.range_orderEmbOfFin J hk
    have hsupp : ∀ j, j ∉ Set.range e → t j = 0 := by
      intro j hj
      by_contra h
      apply hj
      rw [hrange]
      exact (hmemJ j).2 h
    have hvE : v ∈ simplexSpan (a ∘ e) := thm4_mem_comp_of_supp a hinj ht hsupp
    obtain ⟨j, hj⟩ := Set.mem_iUnion.1 (hface k e hinj hvE)
    refine ⟨e j, hj, fun k' e' hinj' hvE' => ?_⟩
    have hmem : e j ∈ Set.range e := ⟨j, rfl⟩
    rw [hrange] at hmem
    have htne : t (e j) ≠ 0 := (hmemJ (e j)).1 hmem
    have hsupp' : ∀ i, i ∉ Set.range e' → t i = 0 := thm4_supp_of_mem_comp a ha ht hvE'
    by_contra hnot
    exact htne (hsupp' (e j) hnot)
  choose! h hF hh using key
  have hodd := sperner_card_fullyLabelled_odd a ha P hP V hVdef h
    (fun k e hinj v hv hve => hh v hv k e hinj hve)
  obtain ⟨r, hr⟩ := hodd
  have hne2 : {S' : Set (Fin n → ℝ) | S' ∈ P ∧ ∀ j : Fin (m + 1), ∃ v, IsVertexOf v S' ∧ h v = j}.Nonempty :=
    Set.nonempty_of_ncard_ne_zero (by rw [hr]; omega)
  obtain ⟨T, hTP, hlab⟩ := hne2
  obtain ⟨v0, hv0, _⟩ := hlab 0
  -- Lebesgue number applied at a vertex of the fully labelled simplex
  obtain ⟨i, hi⟩ := hleb (thm4_toL v0) (mem_image_of_mem _ (hPsub T hTP (thm4_vertex_mem hv0)))
  obtain ⟨v, hv, hvh⟩ := hlab i
  have hvV : v ∈ V := (hVmem v).2 ⟨T, hTP, hv⟩
  have hvF : v ∈ F i := hvh ▸ hF v hvV
  have hmemball : thm4_toL v ∈ Metric.ball (thm4_toL v0) δ := by
    rw [Metric.mem_ball, dist_comm, thm4_dist_toL]
    exact hdiam T hTP v0 (thm4_vertex_mem hv0) v (thm4_vertex_mem hv)
  exact hi hmemball (mem_image_of_mem _ hvF)

end Engelking

end I7_3_App_thm4

section I7_3_18

open Set Topology
namespace Engelking

/-! Strategy. The cube `Iⁿ` sits inside the simplex `T` with vertices `0, n e₁, …, n eₙ`. The
barycentric coordinates with respect to these vertices are explicit affine functions. We push a map
`f` on the cube to a continuous self-map of `ℝⁿ` with values in the cube (composition with a coordinatewise
clamp), and then run the Knaster–Kuratowski–Mazurkiewicz argument of Theorem 4 on `T`. A fixed point
of the resulting map lies in the cube, and it is a fixed point of `f`. -/

/-- The vertices `a₀ = 0`, `aⱼ = n eⱼ` of the simplex `T ⊇ Iⁿ`. -/
private noncomputable def bVert (n : ℕ) : Fin (n + 1) → (Fin n → ℝ) :=
  Fin.cons 0 (fun j : Fin n => Pi.single j (n : ℝ))

/-- The barycentric coordinates of a point `y ∈ ℝⁿ` with respect to `bVert n` (the formula holds for every
`y`; it gives nonnegative coordinates exactly on `T`). -/
private noncomputable def bCoord {n : ℕ} (y : Fin n → ℝ) : Fin (n + 1) → ℝ :=
  Fin.cons (1 - ∑ i, y i / (n : ℝ)) (fun j : Fin n => y j / (n : ℝ))

/-- Nearest-point retraction of `ℝⁿ` onto the cube, coordinatewise. -/
private noncomputable def clampCube {n : ℕ} (y : Fin n → ℝ) : Fin n → unitInterval :=
  fun i => Set.projIcc (0 : ℝ) 1 zero_le_one (y i)

private theorem clampCube_cont (n : ℕ) : Continuous (clampCube (n := n)) :=
  continuous_pi fun i => continuous_projIcc.comp (continuous_apply i)

private theorem clampCube_val {n : ℕ} (y : Fin n → ℝ) (i : Fin n) (hi : y i ∈ Icc (0 : ℝ) 1) :
    ((clampCube y i : unitInterval) : ℝ) = y i := by
  unfold clampCube
  rw [Set.projIcc_of_mem _ hi]

/-- The self-map `y ↦ f(clamp y)` of `ℝⁿ`, with values in the cube. -/
private noncomputable def cubeMap {n : ℕ} (f : (Fin n → unitInterval) → (Fin n → unitInterval))
    (y : Fin n → ℝ) : Fin n → ℝ :=
  fun i => ((f (clampCube y) i : unitInterval) : ℝ)

private theorem cubeMap_cont {n : ℕ} (f : (Fin n → unitInterval) → (Fin n → unitInterval))
    (hf : Continuous f) : Continuous (cubeMap f) :=
  continuous_pi fun i =>
    continuous_subtypeVal.comp ((continuous_apply i).comp (hf.comp (clampCube_cont n)))

private theorem cubeMap_mem {n : ℕ} (f : (Fin n → unitInterval) → (Fin n → unitInterval))
    (y : Fin n → ℝ) (i : Fin n) : cubeMap f y i ∈ Icc (0 : ℝ) 1 :=
  (f (clampCube y) i).2

private theorem bCoord_cont {n : ℕ} (i : Fin (n + 1)) :
    Continuous fun y : Fin n → ℝ => bCoord y i := by
  refine Fin.cases ?_ (fun j => ?_) i
  · simp only [bCoord, Fin.cons_zero]
    fun_prop
  · simp only [bCoord, Fin.cons_succ]
    fun_prop

private theorem bVert_linIndep (n : ℕ) : IsLinIndepPoints (bVert n) := by
  intro t h1 h2 j
  have h1' : ∑ i : Fin n, t i.succ • Pi.single i (n : ℝ) = 0 := by
    have := h1
    rw [Fin.sum_univ_succ] at this
    simpa [bVert] using this
  have hcoord : ∀ i : Fin n, t i.succ * (n : ℝ) = 0 := fun i => by
    have := congrFun h1' i
    simpa [Finset.sum_apply, Pi.single_apply] using this
  have hn : ∀ i : Fin n, t i.succ = 0 := fun i => by
    have hn0 : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by have := i.2; omega)
    exact (mul_eq_zero.1 (hcoord i)).resolve_right hn0
  have h0 : t 0 = 0 := by
    have := h2
    rw [Fin.sum_univ_succ, Finset.sum_eq_zero (fun i _ => hn i)] at this
    simpa using this
  refine Fin.cases h0 (fun i => hn i) j

private theorem bCoord_sum {n : ℕ} (y : Fin n → ℝ) : ∑ j, bCoord y j = 1 := by
  simp [bCoord, Fin.sum_univ_succ]

private theorem bCoord_comb {n : ℕ} (y : Fin n → ℝ) : ∑ j, bCoord y j • bVert n j = y := by
  funext i
  have hn0 : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by have := i.2; omega)
  rw [Fin.sum_univ_succ]
  simp [bCoord, bVert, Finset.sum_apply, Pi.single_apply]
  field_simp

private theorem bCoord_eq_of_comb {n : ℕ} (y : Fin n → ℝ) (t : Fin (n + 1) → ℝ)
    (h1 : ∑ j, t j = 1) (h2 : ∑ j, t j • bVert n j = y) : t = bCoord y := by
  funext j
  have key := bVert_linIndep n (fun j => t j - bCoord y j)
    (by
      simp only [sub_smul, Finset.sum_sub_distrib]
      rw [h2, bCoord_comb, sub_self])
    (by
      rw [Finset.sum_sub_distrib, h1, bCoord_sum, sub_self])
  exact sub_eq_zero.1 (key j)

private theorem bCoord_nonneg_of_mem {n : ℕ} {y : Fin n → ℝ}
    (hy : y ∈ simplexSpan (bVert n)) : ∀ j, 0 ≤ bCoord y j := by
  obtain ⟨t, h1, h0, h2⟩ := hy
  have ht := bCoord_eq_of_comb y t h1 h2.symm
  intro j
  rw [← ht]
  exact h0 j

private theorem cube_mem_simplex {n : ℕ} (y : Fin n → ℝ) (hy : ∀ i, y i ∈ Icc (0 : ℝ) 1) :
    y ∈ simplexSpan (bVert n) := by
  refine ⟨bCoord y, bCoord_sum y, ?_, (bCoord_comb y).symm⟩
  intro j
  refine Fin.cases ?_ (fun i => ?_) j
  · simp only [bCoord, Fin.cons_zero]
    rcases Nat.eq_zero_or_pos n with h | h
    · subst h
      simp
    · have hs : ∑ i, y i ≤ (n : ℝ) := by
        calc ∑ i, y i ≤ ∑ _i : Fin n, (1 : ℝ) := Finset.sum_le_sum (fun i _ => (hy i).2)
          _ = n := by simp
      have : ∑ i, y i / (n : ℝ) ≤ 1 := by
        rw [← Finset.sum_div]
        exact (div_le_one (by exact_mod_cast h)).2 hs
      linarith
  · simp only [bCoord, Fin.cons_succ]
    exact div_nonneg (hy i).1 (Nat.cast_nonneg n)

/-- Engelking 7.3.18. Brouwer's fixed-point theorem: every continuous self-map of the unit `n`-cube
`Iⁿ` (the product `Fin n → unitInterval`) has a fixed point. -/
theorem exists_fixedPoint_of_continuous_unitCube (n : ℕ)
    (f : (Fin n → unitInterval) → (Fin n → unitInterval)) (hf : Continuous f) :
    ∃ x : Fin n → unitInterval, f x = x := by
  -- The simplex `T` is compact, hence closed.
  have hTclosed : IsClosed (simplexSpan (bVert n)) :=
    (isCompact_simplexSpan_of_isLinIndepPoints (bVert n) (bVert_linIndep n)).isClosed
  have hG : Continuous (cubeMap f) := cubeMap_cont f hf
  -- The Knaster–Kuratowski–Mazurkiewicz sets `Fᵢ = {x ∈ T : λᵢ(f̄ x) ≤ λᵢ(x)}`.
  let F : Fin (n + 1) → Set (Fin n → ℝ) := fun i =>
    {y | y ∈ simplexSpan (bVert n) ∧ bCoord (cubeMap f y) i ≤ bCoord y i}
  have hsub : ∀ i, F i ⊆ simplexSpan (bVert n) := fun i y hy => hy.1
  have hclosed : ∀ i, IsClosed ((fun x : simplexSpan (bVert n) => (x : Fin n → ℝ)) ⁻¹' F i) := by
    intro i
    apply IsClosed.preimage continuous_subtypeVal
    exact hTclosed.inter (isClosed_le ((bCoord_cont i).comp hG) (bCoord_cont i))
  -- The face condition of Theorem 4.
  have hface : ∀ (k : ℕ) (e : Fin (k + 1) → Fin (n + 1)), Function.Injective e →
      simplexSpan (bVert n ∘ e) ⊆ ⋃ j, F (e j) := by
    intro k e he x hx
    have hsubT : simplexSpan (bVert n ∘ e) ⊆ simplexSpan (bVert n) := by
      rw [simplexSpan_eq_convexHull, simplexSpan_eq_convexHull]
      exact convexHull_mono (Set.range_comp_subset_range e (bVert n))
    have hxT : x ∈ simplexSpan (bVert n) := hsubT hx
    obtain ⟨μ, hμ1, hμ0, hxμ⟩ := hx
    -- the coordinates of `x` in the big simplex, supported on the image of `e`
    let t' : Fin (n + 1) → ℝ := fun i => ∑ j, if e j = i then μ j else 0
    have ht'1 : ∑ i, t' i = 1 := by
      simp only [t']
      rw [Finset.sum_comm]
      simp [hμ1]
    have ht'2 : ∑ i, t' i • bVert n i = x := by
      simp only [t', Finset.sum_smul, ite_smul, zero_smul]
      rw [Finset.sum_comm]
      simp [hxμ]
    have hlam : bCoord x = t' := (bCoord_eq_of_comb x t' ht'1 ht'2).symm
    have hsum_e : ∑ j, bCoord x (e j) = 1 := by
      rw [hlam]
      simp only [t']
      simp [he.eq_iff, hμ1]
    -- the sum of the coordinates of `f̄ x` over the face is at most `1`
    have hnonneg := bCoord_nonneg_of_mem (cube_mem_simplex (cubeMap f x) (cubeMap_mem f x))
    have hsumG : ∑ j, bCoord (cubeMap f x) (e j) ≤ 1 := by
      calc ∑ j, bCoord (cubeMap f x) (e j)
          = ∑ i ∈ Finset.univ.image e, bCoord (cubeMap f x) i :=
            (Finset.sum_image (fun a _ b _ h => he h)).symm
        _ ≤ ∑ i, bCoord (cubeMap f x) i := Finset.sum_le_univ_sum_of_nonneg hnonneg
        _ = 1 := bCoord_sum _
    have hsum_cmp : ∑ j, bCoord (cubeMap f x) (e j) ≤ ∑ j, bCoord x (e j) := by
      rw [hsum_e]
      exact hsumG
    obtain ⟨j, -, hj⟩ := Finset.exists_le_of_sum_le Finset.univ_nonempty hsum_cmp
    exact Set.mem_iUnion.2 ⟨j, ⟨hxT, hj⟩⟩
  obtain ⟨x, hx⟩ :=
    nonempty_iInter_of_closed_of_faces_subset_union (bVert n) (bVert_linIndep n) F hsub hclosed hface
  have hxF : ∀ i, x ∈ F i := fun i => Set.mem_iInter.1 hx i
  have hle : ∀ i, bCoord (cubeMap f x) i ≤ bCoord x i := fun i => (hxF i).2
  -- a point of the simplex with `λ(f̄ x) ≤ λ(x)` coordinatewise has equal coordinates
  have hEq : bCoord (cubeMap f x) = bCoord x := by
    funext i
    exact (Finset.sum_eq_sum_iff_of_le (fun i _ => hle i)).1
      (by rw [bCoord_sum, bCoord_sum]) i (Finset.mem_univ i)
  have hGx : cubeMap f x = x := by
    calc cubeMap f x = ∑ j, bCoord (cubeMap f x) j • bVert n j := (bCoord_comb _).symm
      _ = ∑ j, bCoord x j • bVert n j := by rw [hEq]
      _ = x := bCoord_comb x
  have hxcube : ∀ i, x i ∈ Icc (0 : ℝ) 1 := fun i => by
    have := cubeMap_mem f x i
    rwa [hGx] at this
  have hfix : f (clampCube x) = clampCube x := by
    funext i
    apply Subtype.ext
    have h1 : ((f (clampCube x) i : unitInterval) : ℝ) = x i := congrFun hGx i
    rw [h1, clampCube_val x i (hxcube i)]
  exact ⟨clampCube x, hfix⟩

end Engelking

end I7_3_18

section I7_3_D_cannot_be_equality

open Set Topology
namespace Engelking

universe u

/-- Engelking 7.3.D.cannot-be-equality. Cited from Exercise 7.3.G (not proved in the text): there are
separable metrizable spaces `X` and `Y` whose product has Brouwer-Čech dimension `Ind` strictly smaller
than `Ind X + Ind Y`. This is why the inequality of Theorem 7.3.17 cannot be an equality in general. -/
def Cited.exists_separable_metrizable_Ind_prod_lt : Prop :=
  ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    Separable X ∧ IsMetrizable X ∧ Separable Y ∧ IsMetrizable Y ∧
      Ind (X × Y) < Ind X + Ind Y

/-- Engelking 7.3.D.cannot-be-equality. Cited from Exercise 7.3.G (not proved in the text): the same
phenomenon occurs already for compact metrizable spaces, `X` and `Y`, with `Ind (X × Y) < Ind X + Ind Y`. -/
def Cited.exists_compact_metrizable_Ind_prod_lt : Prop :=
  ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    IsCompactSpace X ∧ IsMetrizable X ∧ IsCompactSpace Y ∧ IsMetrizable Y ∧
      Ind (X × Y) < Ind X + Ind Y

end Engelking

end I7_3_D_cannot_be_equality
