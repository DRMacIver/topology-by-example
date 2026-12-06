/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch7
import Engelking.Ch2.Part2
import Engelking.Ch3.Part3
import Engelking.Ch3.Part4
import Engelking.Ch4.Part3
import Engelking.Ch6.Part1
import Engelking.Ch6.Part2
import Engelking.Ch7.Part1
import Engelking.Ch7.Part2
import Engelking.Ch7.Part3

/-!
# `Engelking.Ch7.Part4` (part 4 of 4)

This module consolidates 21 items of the library, each in its own section, in dependency order:

* `Engelking.Ch7.S7_1.I7_1_10`
* `Engelking.Ch7.S7_1.I7_1_11`
* `Engelking.Ch7.S7_1.I7_1_12`
* `Engelking.Ch7.S7_1.I7_1_16`
* `Engelking.Ch7.S7_1.I7_1_17`
* `Engelking.Ch7.S7_1.I7_1_18`
* `Engelking.Ch7.S7_1.I7_1_19`
* `Engelking.Ch7.S7_1.I7_1_20`
* `Engelking.Ch7.S7_1.I7_1_D_Ind_7_1_3_sharp`
* `Engelking.Ch7.S7_1.I7_1_D_cannot_generalize`
* `Engelking.Ch7.S7_1.I7_1_D_ind_Y_remark`
* `Engelking.Ch7.S7_2.I7_2_9`
* `Engelking.Ch7.S7_2.I7_2_10`
* `Engelking.Ch7.S7_2.I7_2_11`
* `Engelking.Ch7.S7_3.I7_3_3`
* `Engelking.Ch7.S7_3.I7_3_13`
* `Engelking.Ch7.S7_3.I7_3_19`
* `Engelking.Ch7.S7_3.I7_3_20`
* `Engelking.Ch7.S7_3.I7_3_21`
* `Engelking.Ch7.S7_3.I7_3_D_dim_transfer`
* `Engelking.Ch7.S7_3.I7_3_D_ind_Ind_question`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I7_1_10

open Set Topology
namespace Engelking

universe u

/-! Helper facts about the values of dimensions in `WithTop ℤ`. -/

/-- Helper: every level value is at least `-1`. -/
private lemma i7110_neg_one_le_levelValue (P : ℕ → Prop) :
    ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  unfold levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: a value `x ≥ -1` with `x ≠ -1` and `x ≤ 0` is `0`. -/
private lemma i7110_eq_zero_of_le {x : WithTop ℤ} (h1 : x ≤ ((0 : ℤ) : WithTop ℤ))
    (h2 : ((-1 : ℤ) : WithTop ℤ) ≤ x) (h3 : x ≠ ((-1 : ℤ) : WithTop ℤ)) :
    x = ((0 : ℤ) : WithTop ℤ) := by
  induction x using WithTop.recTopCoe with
  | top => exact absurd h1 (by simp)
  | coe z =>
    have hz1 : z ≤ 0 := WithTop.coe_le_coe.1 h1
    have hz2 : -1 ≤ z := WithTop.coe_le_coe.1 h2
    have hz3 : z ≠ -1 := fun e => h3 (by rw [e])
    have hz : z = 0 := by omega
    rw [hz]

/-- Helper: for a value `x ≥ -1` different from `-1`, `x = 0` is equivalent to `x ≤ 0`. -/
private lemma i7110_eq_zero_iff {x : WithTop ℤ} {P : Prop}
    (hlow : ((-1 : ℤ) : WithTop ℤ) ≤ x) (hne : x ≠ ((-1 : ℤ) : WithTop ℤ))
    (hle : x ≤ ((0 : ℤ) : WithTop ℤ) ↔ P) : x = ((0 : ℤ) : WithTop ℤ) ↔ P := by
  constructor
  · intro e
    exact hle.1 e.le
  · intro hP
    exact i7110_eq_zero_of_le (hle.2 hP) hlow hne

/-! Helper facts about functionally open sets. -/

/-- Helper: a functionally open set is open. -/
private lemma i7110_isOpen_of_fo {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsFunctionallyOpen A) : IsOpen A := by
  have hA' : IsFunctionallyClosed Aᶜ := hA
  obtain ⟨g, hg, hAg⟩ := isFunctionallyClosed_iff_exists_real.1 hA'
  have hcl : IsClosed Aᶜ := by
    rw [hAg]
    exact isClosed_singleton.preimage hg
  exact isClosed_compl_iff.1 hcl

/-- Helper: a clopen set is functionally open. -/
private lemma i7110_fo_of_clopen {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsClopen A) : IsFunctionallyOpen A := by
  have hcont : Continuous (A.indicator fun _ : X => (1 : ℝ)) :=
    hA.continuous_indicator continuous_const
  have hA' : IsFunctionallyClosed Aᶜ :=
    isFunctionallyClosed_iff_exists_real.2 ⟨A.indicator fun _ => (1 : ℝ), hcont, by
      ext x
      by_cases hx : x ∈ A <;> simp [hx]⟩
  exact hA'

/-- Helper: a set whose complement is the zero set of a continuous real function is functionally open. -/
private lemma i7110_fo_of_real {X : Type u} [TopologicalSpace X] {A : Set X} (f : X → ℝ)
    (hf : Continuous f) (hA : Aᶜ = f ⁻¹' {0}) : IsFunctionallyOpen A :=
  isFunctionallyClosed_iff_exists_real.2 ⟨f, hf, hA⟩

/-- Direction `Ind`-level one implies `dim ≤ 0` in a normal space: a finite functionally open cover is
refined by finitely many pairwise disjoint clopen sets. The clopen shrinking comes from the level-one
separation property, and the disjointification is the usual one. -/
private lemma i7110_dimLE_zero_of_indLE_one {X : Type u} [TopologicalSpace X] [NormalSpace X]
    (h : IndLargeLEShift 1 X) : DimLE 0 X := by
  classical
  have h' : ∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V → ∃ U : Set X, IsOpen U ∧
      A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift 0 ↥(frontier U) := h
  intro k U hU
  obtain ⟨hcov, hfo⟩ := hU
  have hUo : ∀ i, IsOpen (U i) := fun i => i7110_isOpen_of_fo (hfo i)
  obtain ⟨v, hvcov, _hvo, hvcl⟩ :=
    exists_iUnion_eq_closure_subset hUo (fun _ => Set.toFinite _) hcov
  -- A clopen shrinking `C` of `U` that covers `X`.
  have hC : ∀ i : Fin k, ∃ C : Set X, IsClopen C ∧ closure (v i) ⊆ C ∧ C ⊆ U i := by
    intro i
    obtain ⟨W, _, hAW, hWU, hfr⟩ :=
      h' (closure (v i)) (U i) isClosed_closure (hUo i) (hvcl i)
    have hE : IsEmpty ↥(frontier W) := hfr
    exact ⟨W, _root_.isClopen_iff_frontier_eq_empty.2 (Set.isEmpty_coe_sort.1 hE), hAW, hWU⟩
  choose C hCc hCsub hCU using hC
  -- Disjointification: `D i` is `C i` minus the earlier clopen sets.
  obtain ⟨D, hD⟩ : ∃ D : Fin k → Set X, ∀ i, D i = C i ∩
      (⋃ j ∈ Finset.univ.filter (fun j : Fin k => j < i), C j)ᶜ := ⟨_, fun i => rfl⟩
  have hDc : ∀ i, IsClopen (D i) := fun i => by
    rw [hD i]
    exact (hCc i).inter (isClopen_biUnion_finset (fun j _ => hCc j)).compl
  have hDsub : ∀ i, D i ⊆ C i := fun i => by
    rw [hD i]
    exact inter_subset_left
  have hDlt : ∀ i j : Fin k, i < j → ∀ x, x ∈ D j → x ∉ C i := by
    intro i j hij x hx hxi
    rw [hD j] at hx
    exact hx.2 (mem_iUnion₂.2 ⟨i, Finset.mem_filter.2 ⟨Finset.mem_univ _, hij⟩, hxi⟩)
  have hDdisj : ∀ i j : Fin k, i ≠ j → ∀ x, x ∈ D i → x ∉ D j := by
    intro i j hij x hxi hxj
    rcases lt_or_gt_of_ne hij with h1 | h1
    · exact hDlt i j h1 x hxj (hDsub i hxi)
    · exact hDlt j i h1 x hxi (hDsub j hxj)
  have hDcov : ∀ x : X, ∃ i, x ∈ D i := by
    intro x
    have hxv : x ∈ ⋃ i, v i := by
      rw [hvcov]
      exact mem_univ x
    obtain ⟨i0, hi0⟩ := mem_iUnion.1 hxv
    have hSne : (Finset.univ.filter (fun i : Fin k => x ∈ C i)).Nonempty :=
      ⟨i0, Finset.mem_filter.2 ⟨Finset.mem_univ _, hCsub i0 (subset_closure hi0)⟩⟩
    refine ⟨(Finset.univ.filter (fun i : Fin k => x ∈ C i)).min' hSne, ?_⟩
    rw [hD]
    refine ⟨(Finset.mem_filter.1 (Finset.min'_mem _ hSne)).2, fun hx => ?_⟩
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hx
    have hjS : j ∈ Finset.univ.filter (fun i : Fin k => x ∈ C i) :=
      Finset.mem_filter.2 ⟨Finset.mem_univ _, hxj⟩
    have h1 := Finset.min'_le _ j hjS
    have h2 := (Finset.mem_filter.1 hj).2
    exact absurd h2 (not_lt.2 h1)
  refine ⟨k, D, ?_, ?_, ?_⟩
  · unfold IsFunctionallyOpenCover IsCover
    exact ⟨eq_univ_of_forall fun x => mem_iUnion.2 (hDcov x),
      fun i => i7110_fo_of_clopen (hDc i)⟩
  · unfold IsRefinement
    exact fun i => ⟨i, (hDsub i).trans (hCU i)⟩
  · intro F hF
    have h2 : 1 < F.card := by omega
    obtain ⟨a, ha, b, hb, hab⟩ := Finset.one_lt_card.1 h2
    refine eq_empty_iff_forall_notMem.2 fun x hx => ?_
    exact hDdisj a b hab x (mem_iInter₂.1 hx a ha) (mem_iInter₂.1 hx b hb)

/-- Direction `dim ≤ 0` implies `Ind`-level one in a normal space: apply `dim ≤ 0` to the
functionally open cover `{g ≠ 1}, {g ≠ 0}` given by Urysohn's function `g`. -/
private lemma i7110_indLE_one_of_dimLE_zero {X : Type u} [TopologicalSpace X] [NormalSpace X]
    (h : DimLE 0 X) : IndLargeLEShift 1 X := by
  show ∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V → ∃ U : Set X, IsOpen U ∧
      A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift 0 ↥(frontier U)
  intro A V hA hV hAV
  have hd : Disjoint A Vᶜ := Set.disjoint_left.2 fun x hxA hxV => hxV (hAV hxA)
  obtain ⟨g, hg0, hg1, -⟩ := exists_continuous_zero_one_of_isClosed hA (isClosed_compl_iff.2 hV) hd
  have hgc : Continuous g := g.continuous
  have hU1 : IsFunctionallyOpen {x | g x ≠ 1} :=
    i7110_fo_of_real (fun x => g x - 1) (hgc.sub continuous_const)
      (by ext x; simp [sub_eq_zero])
  have hU2 : IsFunctionallyOpen {x | g x ≠ 0} :=
    i7110_fo_of_real g hgc (by ext x; simp)
  set Wc : Fin 2 → Set X := ![{x | g x ≠ 1}, {x | g x ≠ 0}] with hWc
  have hWfo : ∀ i : Fin 2, IsFunctionallyOpen (Wc i) := by
    intro i
    fin_cases i
    · exact hU1
    · exact hU2
  have hWcov1 : (⋃ i, Wc i) = univ := by
    refine eq_univ_of_forall fun x => mem_iUnion.2 ?_
    by_cases hx : g x = 1
    · exact ⟨1, by simp [Wc, hx]⟩
    · exact ⟨0, by simp [Wc, hx]⟩
  have hWcov : IsFunctionallyOpenCover Wc := by
    unfold IsFunctionallyOpenCover IsCover
    exact ⟨hWcov1, hWfo⟩
  obtain ⟨m, Y, hYcov, hYref, hYord⟩ := h 2 Wc hWcov
  unfold IsFunctionallyOpenCover IsCover at hYcov
  unfold IsRefinement at hYref
  have hYo : ∀ j, IsOpen (Y j) := fun j => i7110_isOpen_of_fo (hYcov.2 j)
  choose σ hσ using hYref
  have hYdisj : ∀ i j : Fin m, i ≠ j → Y i ∩ Y j = ∅ := by
    intro i j hij
    have h2 := hYord {i, j} (by rw [Finset.card_pair hij]; norm_num)
    simpa [hij] using h2
  obtain ⟨W0, hW0⟩ : ∃ W0 : Set X, W0 = ⋃ j, ⋃ (_ : σ j = 0), Y j := ⟨_, rfl⟩
  obtain ⟨W1, hW1⟩ : ∃ W1 : Set X, W1 = ⋃ j, ⋃ (_ : σ j = 1), Y j := ⟨_, rfl⟩
  have hW0o : IsOpen W0 := by
    rw [hW0]
    exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hYo j
  have hW1o : IsOpen W1 := by
    rw [hW1]
    exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hYo j
  have hdisj01 : ∀ x, x ∈ W0 → x ∈ W1 → False := by
    intro x h0 h1
    rw [hW0] at h0
    rw [hW1] at h1
    simp only [mem_iUnion, exists_prop] at h0 h1
    obtain ⟨j, hj0, hxj⟩ := h0
    obtain ⟨j', hj1, hxj'⟩ := h1
    have hjj : j ≠ j' := by
      rintro rfl
      rw [hj0] at hj1
      exact absurd hj1 (by decide)
    exact (Set.eq_empty_iff_forall_notMem.1 (hYdisj j j' hjj)) x ⟨hxj, hxj'⟩
  have hcov01 : ∀ x, x ∈ W0 ∨ x ∈ W1 := by
    intro x
    have hx : x ∈ ⋃ j, Y j := by
      rw [hYcov.1]
      exact mem_univ x
    obtain ⟨j, hj⟩ := mem_iUnion.1 hx
    have h01 : ∀ a : Fin 2, a = 0 ∨ a = 1 := by decide
    rcases h01 (σ j) with e | e
    · left
      rw [hW0]
      exact mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨e, hj⟩⟩
    · right
      rw [hW1]
      exact mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨e, hj⟩⟩
  have hW0cl : IsClosed W0 := by
    rw [← isOpen_compl_iff]
    have hcompl : W0ᶜ = W1 := by
      ext x
      constructor
      · intro hx
        exact (hcov01 x).resolve_left hx
      · intro hx hx0
        exact hdisj01 x hx0 hx
    rw [hcompl]
    exact hW1o
  have hW0clopen : IsClopen W0 := ⟨hW0cl, hW0o⟩
  have hA0 : ∀ x ∈ A, x ∈ W0 := by
    intro x hxA
    rcases hcov01 x with h0 | h1
    · exact h0
    · exfalso
      rw [hW1] at h1
      simp only [mem_iUnion, exists_prop] at h1
      obtain ⟨j, hj, hxj⟩ := h1
      have hsub := hσ j hxj
      rw [hj] at hsub
      have hx1 : g x ≠ 0 := hsub
      have h0x : g x = 0 := hg0 hxA
      exact hx1 h0x
  have hW0V : W0 ⊆ V := by
    intro x hx
    by_contra hxV
    rw [hW0] at hx
    simp only [mem_iUnion, exists_prop] at hx
    obtain ⟨j, hj, hxj⟩ := hx
    have hsub := hσ j hxj
    rw [hj] at hsub
    have hx0 : g x ≠ 1 := hsub
    have h1x : g x = 1 := hg1 hxV
    exact hx0 h1x
  refine ⟨W0, hW0o, fun x hx => hA0 x hx, hW0V, ?_⟩
  show IsEmpty ↥(frontier W0)
  exact Set.isEmpty_coe_sort.2 (_root_.isClopen_iff_frontier_eq_empty.1 hW0clopen)

/-- Engelking 7.1.10. For a normal space `X`, the Brouwer-Čech dimension `Ind X` is `0` exactly
when the Čech-Lebesgue covering dimension `dim X` is `0`. -/
theorem Ind_eq_zero_iff_dim_eq_zero {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    Ind X = ((0 : ℤ) : WithTop ℤ) ↔ dim X = ((0 : ℤ) : WithTop ℤ) := by
  by_cases hne : Nonempty X
  · have : NormalSpace X := (isNormalSpace_iff.1 hX).2
    have hlowI : ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := i7110_neg_one_le_levelValue _
    have hlowD : ((-1 : ℤ) : WithTop ℤ) ≤ dim X := i7110_neg_one_le_levelValue _
    have hI : Ind X = ((0 : ℤ) : WithTop ℤ) ↔ IndLargeLEShift 1 X := by
      have h := Ind_le_iff X 0
      rw [Nat.cast_zero] at h
      refine i7110_eq_zero_iff hlowI
        (fun e => not_isEmpty_iff.2 hne ((Ind_eq_neg_one_iff X).1 e)) ?_
      exact h
    have hD : dim X = ((0 : ℤ) : WithTop ℤ) ↔ DimLE 0 X := by
      have h := dim_le_iff X 0
      rw [Nat.cast_zero] at h
      refine i7110_eq_zero_iff hlowD
        (fun e => not_isEmpty_iff.2 hne ((dimLE_neg_one_iff X).1 ((dim_eq_neg_one_iff X).1 e)))
        ?_
      exact h
    rw [hI, hD]
    exact ⟨i7110_dimLE_zero_of_indLE_one, i7110_indLE_one_of_dimLE_zero⟩
  · have hE : IsEmpty X := not_nonempty_iff.1 hne
    have h1 : Ind X = ((-1 : ℤ) : WithTop ℤ) := (Ind_eq_neg_one_iff X).2 hE
    have h2 : dim X = ((-1 : ℤ) : WithTop ℤ) :=
      (dim_eq_neg_one_iff X).2 ((dimLE_neg_one_iff X).2 hE)
    simp [h1, h2]

end Engelking

end I7_1_10

section I7_1_11

open Set Topology
namespace Engelking

universe u

/-! Helpers. The proof goes through the zero-dimensional (`ind`), strongly zero-dimensional
(`Ind`) and covering (`dim`) conditions: `ind = 0` and `Ind = 0` both amount to clopen separation,
`Ind = 0` gives `dim = 0` by the disjoint functionally open refinements, and `dim = 0` gives clopen
separation back. Lindelöf spaces are used only to pass from zero-dimensional to strongly
zero-dimensional (6.2.7). -/

/-- The level value of any predicate is at least `-1`. -/
private lemma c711_levelValue_ge (P : ℕ → Prop) :
    ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  classical
  unfold levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    have := Nat.zero_le (Nat.find h)
    omega
  · exact le_top

/-- For a monotone level predicate, the level value is `0` exactly when level `1` holds and level `0`
fails. -/
private lemma c711_levelValue_eq_zero_iff {P : ℕ → Prop} (hP : Monotone P) :
    levelValue P = ((0 : ℤ) : WithTop ℤ) ↔ P 1 ∧ ¬ P 0 := by
  have h1 := levelValue_le_iff hP 0
  have h2 := levelValue_eq_neg_one_iff P
  have h3 := c711_levelValue_ge P
  simp only [Nat.cast_zero, zero_add] at h1
  constructor
  · intro h
    refine ⟨h1.1 (by rw [h]), fun h0 => ?_⟩
    have := h2.2 h0
    rw [h] at this
    norm_num at this
  · rintro ⟨hP1, hP0⟩
    have hle : levelValue P ≤ ((0 : ℤ) : WithTop ℤ) := h1.2 hP1
    have hne : levelValue P ≠ ((-1 : ℤ) : WithTop ℤ) := fun e => hP0 (h2.1 e)
    generalize levelValue P = x at hle h3 hne ⊢
    induction x using WithTop.recTopCoe with
    | top => simp at hle
    | coe m =>
      have hm1 : (-1 : ℤ) ≤ m := by exact_mod_cast h3
      have hm0 : m ≤ 0 := by exact_mod_cast hle
      have hmne : m ≠ -1 := fun e => hne (by rw [e])
      have hm : m = 0 := by omega
      rw [hm]

private lemma c711_ind_eq_zero_iff (X : Type u) [TopologicalSpace X] :
    ind X = ((0 : ℤ) : WithTop ℤ) ↔ IndLEShift 1 X ∧ ¬ IsEmpty X := by
  unfold ind
  rw [c711_levelValue_eq_zero_iff (P := fun k => IndLEShift k X)
    (fun _ _ hab h => indLEShift_of_le hab h)]
  exact Iff.rfl

private lemma c711_Ind_eq_zero_iff (X : Type u) [TopologicalSpace X] :
    Ind X = ((0 : ℤ) : WithTop ℤ) ↔ IndLargeLEShift 1 X ∧ ¬ IsEmpty X := by
  unfold Ind
  rw [c711_levelValue_eq_zero_iff (P := fun k => IndLargeLEShift k X)
    (fun _ _ hab h => indLargeLEShift_of_le hab h)]
  exact Iff.rfl

private lemma c711_dim_eq_zero_iff (X : Type u) [TopologicalSpace X] :
    dim X = ((0 : ℤ) : WithTop ℤ) ↔ DimLE 0 X ∧ ¬ IsEmpty X := by
  unfold dim
  rw [c711_levelValue_eq_zero_iff (P := fun k : ℕ => DimLE ((k : ℤ) - 1) X)
    (fun _ _ hab h => dimLE_of_le h (by omega))]
  simp only [Nat.cast_one, Nat.cast_zero, sub_self, zero_sub, dimLE_neg_one_iff]

/-- Level `1` of `IndLEShift` is the clopen-neighbourhood condition. -/
private lemma c711_indLEShift_one_iff (X : Type u) [TopologicalSpace X] :
    IndLEShift 1 X ↔ ∀ (x : X) (V : Set X), IsNbhd x V →
      ∃ U : Set X, IsNbhd x U ∧ U ⊆ V ∧ IsClopen U := by
  show (∀ (x : X) (V : Set X), IsNbhd x V →
      ∃ U : Set X, IsNbhd x U ∧ U ⊆ V ∧ IsEmpty ↥(frontier U)) ↔ _
  constructor
  · intro h x V hV
    obtain ⟨U, hU, hUV, hfr⟩ := h x V hV
    exact ⟨U, hU, hUV, _root_.isClopen_iff_frontier_eq_empty.2 (Set.isEmpty_coe_sort.1 hfr)⟩
  · intro h x V hV
    obtain ⟨U, hU, hUV, hC⟩ := h x V hV
    exact ⟨U, hU, hUV, Set.isEmpty_coe_sort.2 (_root_.isClopen_iff_frontier_eq_empty.1 hC)⟩

/-- Level `1` of `IndLargeLEShift` is clopen separation of closed sets from open sets. -/
private lemma c711_indLargeLEShift_one_iff (X : Type u) [TopologicalSpace X] :
    IndLargeLEShift 1 X ↔ ∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V →
      ∃ P : Set X, IsClopen P ∧ A ⊆ P ∧ P ⊆ V := by
  show (∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V →
      ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IsEmpty ↥(frontier U)) ↔ _
  constructor
  · intro h A V hA hV hAV
    obtain ⟨U, hUo, hAU, hUV, hfr⟩ := h A V hA hV hAV
    exact ⟨U, _root_.isClopen_iff_frontier_eq_empty.2 (Set.isEmpty_coe_sort.1 hfr), hAU, hUV⟩
  · intro h A V hA hV hAV
    obtain ⟨P, hP, hAP, hPV⟩ := h A V hA hV hAV
    exact ⟨P, hP.isOpen, hAP, hPV, Set.isEmpty_coe_sort.2 (_root_.isClopen_iff_frontier_eq_empty.1 hP)⟩

/-- Clopen separation gives a zero-dimensional space. -/
private lemma c711_isZeroDimensional_of_indLEShift_one {X : Type u} [TopologicalSpace X]
    (hne : Nonempty X) (ht1 : T1Space X) (h : IndLEShift 1 X) : IsZeroDimensional X := by
  have hc := (c711_indLEShift_one_iff X).1 h
  refine ⟨hne, ht1, {s : Set X | IsClopen s},
    isBase_iff_forall_isNbhd.2 ⟨fun U hU => (show IsClopen U from hU).isOpen, fun x V hV => ?_⟩,
    fun U hU => hU⟩
  obtain ⟨U, hU, hUV, hUc⟩ := hc x V hV
  exact ⟨U, show IsClopen U from hUc, hU.2, hUV⟩

/-- With `T₁`, clopen separation of closed sets from open sets gives level `1` of `IndLEShift`. -/
private lemma c711_indLEShift_one_of_indLargeLEShift_one {X : Type u} [TopologicalSpace X]
    (ht1 : T1Space X) (h : IndLargeLEShift 1 X) : IndLEShift 1 X := by
  have := ht1
  rw [c711_indLargeLEShift_one_iff] at h
  rw [c711_indLEShift_one_iff]
  intro x V hV
  obtain ⟨P, hP, hxP, hPV⟩ :=
    h {x} V isClosed_singleton hV.1 (Set.singleton_subset_iff.2 hV.2)
  exact ⟨P, ⟨hP.isOpen, hxP (Set.mem_singleton x)⟩, hPV, hP⟩

/-- A functionally open set is open. -/
private lemma c711_isOpen_of_isFunctionallyOpen {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hA
  exact isOpen_compl_singleton.preimage hg

/-- A clopen set is functionally open. -/
private lemma c711_isFunctionallyOpen_of_isClopen {X : Type u} [TopologicalSpace X] {C : Set X}
    (hC : IsClopen C) : IsFunctionallyOpen C := by
  rw [isFunctionallyOpen_iff_exists_real]
  refine ⟨C.indicator (fun _ => (1 : ℝ)), hC.continuous_indicator continuous_const, ?_⟩
  ext x
  by_cases hx : x ∈ C
  · simp [hx]
  · simp [hx]

/-- In an order-`0` family, distinct members are disjoint. -/
private lemma c711_disjoint_of_orderLE_zero {S : Type*} {X : Type u} [TopologicalSpace X]
    {A : S → Set X} (h : OrderLE A 0) {i j : S} (hij : i ≠ j) : A i ∩ A j = ∅ := by
  classical
  ext x
  simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
  intro hi hj
  have hmem : x ∈ ⋂ s ∈ ({i, j} : Finset S), A s := by
    simp only [mem_iInter, Finset.mem_insert, Finset.mem_singleton]
    rintro s (rfl | rfl)
    · exact hi
    · exact hj
  have hE := h {i, j} (by rw [Finset.card_pair hij]; norm_num)
  rw [hE] at hmem
  exact hmem

/-- A strongly zero-dimensional space has `dim ≤ 0`: each member of a disjoint open refinement is
clopen, hence functionally open. -/
private lemma c711_dimLE_zero_of_isStronglyZeroDimensional {X : Type u} [TopologicalSpace X]
    (hSZ : IsStronglyZeroDimensional X) : DimLE 0 X := by
  obtain ⟨-, -, href⟩ := hSZ
  intro k U hU
  obtain ⟨m, V, hVcov, hVref, hVdisj⟩ := href k U hU
  have hcov : ⋃ i, V i = univ := hVcov.1
  have hclo : ∀ i, IsClopen (V i) := by
    intro i
    refine ⟨?_, hVcov.2 i⟩
    have hcompl : (V i)ᶜ = ⋃ j, ⋃ (_ : j ≠ i), V j := by
      ext x
      simp only [mem_compl_iff, mem_iUnion, exists_prop]
      constructor
      · intro hx
        have hx' : x ∈ ⋃ j, V j := by rw [hcov]; exact mem_univ x
        obtain ⟨j, hj⟩ := mem_iUnion.1 hx'
        refine ⟨j, ?_, hj⟩
        rintro rfl
        exact hx hj
      · rintro ⟨j, hji, hxj⟩ hxi
        have hemp := hVdisj j i hji
        have hxint : x ∈ V j ∩ V i := ⟨hxj, hxi⟩
        rw [hemp] at hxint
        exact hxint
    rw [← isOpen_compl_iff, hcompl]
    exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hVcov.2 j
  refine ⟨m, V, ⟨hVcov.1, fun i => c711_isFunctionallyOpen_of_isClopen (hclo i)⟩, hVref, ?_⟩
  intro F hF
  ext x
  simp only [mem_iInter, mem_empty_iff_false, iff_false]
  intro hx
  have h1 : 1 < F.card := by omega
  obtain ⟨a, ha, b, hb, hab⟩ := Finset.one_lt_card.1 h1
  have hxint : x ∈ V a ∩ V b := ⟨hx a ha, hx b hb⟩
  rw [hVdisj a b hab] at hxint
  exact hxint

/-- A normal space with `dim ≤ 0` has level `1` of `IndLargeLEShift`: a Urysohn function separates
`A` from the complement of `V`; the two functionally open sets `{g ≠ 0}` and `{g ≠ 1}` form a cover,
and the disjoint refinement splits into a clopen set between `A` and `V`. -/
private lemma c711_indLargeLEShift_one_of_dimLE_zero {X : Type u} [TopologicalSpace X]
    [NormalSpace X] (hD : DimLE 0 X) : IndLargeLEShift 1 X := by
  rw [c711_indLargeLEShift_one_iff]
  intro A V hA hV hAV
  have hdisjAV : Disjoint Vᶜ A := Set.disjoint_left.2 fun x hxV hxA => hxV (hAV hxA)
  obtain ⟨g, hg0, hg1, -⟩ :=
    exists_continuous_zero_one_of_isClosed (isClosed_compl_iff.2 hV) hA hdisjAV
  have hg0' : ∀ x, x ∉ V → g x = 0 := fun x hx => by simpa using hg0 hx
  have hg1' : ∀ x, x ∈ A → g x = 1 := fun x hx => by simpa using hg1 hx
  let U0 : Set X := (g : X → ℝ) ⁻¹' {0}ᶜ
  let U1 : Set X := (g : X → ℝ) ⁻¹' {1}ᶜ
  have hU0o : IsFunctionallyOpen U0 := isFunctionallyOpen_iff_exists_real.2 ⟨g, g.continuous, rfl⟩
  have hU1o : IsFunctionallyOpen U1 :=
    isFunctionallyOpen_iff_exists_real.2
      ⟨fun x => g x - 1, g.continuous.sub continuous_const, by ext x; simp [U1, sub_eq_zero]⟩
  have hcovU : IsCover ![U0, U1] := by
    refine isCover_iff_forall_exists.2 fun x => ?_
    by_cases hx : g x = 0
    · exact ⟨1, show g x ≠ 1 by rw [hx]; norm_num⟩
    · exact ⟨0, show g x ≠ 0 from hx⟩
  have hUo : ∀ i : Fin 2, IsFunctionallyOpen (![U0, U1] i) := by
    intro i
    fin_cases i
    · exact hU0o
    · exact hU1o
  obtain ⟨m, W, hWcov, hWref, hWord⟩ := hD 2 ![U0, U1] ⟨hcovU, hUo⟩
  have hcovW : ⋃ i, W i = univ := hWcov.1
  have hWo : ∀ i, IsOpen (W i) := fun i => c711_isOpen_of_isFunctionallyOpen (hWcov.2 i)
  have hsplit : ∀ i, W i ⊆ U0 ∨ W i ⊆ U1 := by
    intro i
    obtain ⟨s, hs⟩ := hWref i
    fin_cases s
    · exact Or.inl hs
    · exact Or.inr hs
  have hdisj : ∀ i j, i ≠ j → W i ∩ W j = ∅ := fun i j hij =>
    c711_disjoint_of_orderLE_zero hWord hij
  classical
  let S : Set (Fin m) := {i | W i ⊆ U0}
  have hcover : univ ⊆ (⋃ i ∈ S, W i) ∪ (⋃ i ∈ Sᶜ, W i) := by
    intro x _
    have hx : x ∈ ⋃ i, W i := by rw [hcovW]; exact mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    by_cases hiS : W i ⊆ U0
    · exact Or.inl (mem_iUnion₂.2 ⟨i, hiS, hi⟩)
    · exact Or.inr (mem_iUnion₂.2 ⟨i, hiS, hi⟩)
  have hPQ : Disjoint (⋃ i ∈ S, W i) (⋃ i ∈ Sᶜ, W i) := by
    refine Set.disjoint_left.2 fun x hxP hxQ => ?_
    obtain ⟨i, hiS, hxi⟩ := mem_iUnion₂.1 hxP
    obtain ⟨j, hjS, hxj⟩ := mem_iUnion₂.1 hxQ
    have hij : i ≠ j := fun h => hjS (h ▸ hiS)
    have hx : x ∈ W i ∩ W j := ⟨hxi, hxj⟩
    rw [hdisj i j hij] at hx
    exact hx
  have hPclopen : IsClopen (⋃ i ∈ S, W i) :=
    isClopen_of_disjoint_cover_open hcover
      (isOpen_biUnion fun i _ => hWo i) (isOpen_biUnion fun i _ => hWo i) hPQ
  refine ⟨⋃ i ∈ S, W i, hPclopen, ?_, ?_⟩
  · intro a ha
    by_contra hP
    have hQ : a ∈ ⋃ i ∈ Sᶜ, W i := (hcover (mem_univ a)).resolve_left hP
    obtain ⟨j, hjS, haj⟩ := mem_iUnion₂.1 hQ
    have hjU1 : W j ⊆ U1 := (hsplit j).resolve_left hjS
    have haU1 : a ∈ U1 := hjU1 haj
    have hne : g a ≠ 1 := haU1
    exact hne (hg1' a ha)
  · intro x hx
    obtain ⟨i, hiS, hxi⟩ := mem_iUnion₂.1 hx
    have hsub : W i ⊆ U0 := hiS
    have hxU0 : x ∈ U0 := hsub hxi
    have hne : g x ≠ 0 := hxU0
    by_contra hxV
    exact hne (hg0' x hxV)

/-- Engelking 7.1.11. For a Lindelöf space `X`, the small inductive dimension `ind X` is `0`
exactly when the large inductive dimension `Ind X` is `0`. The hypothesis `IsRegularSpace X` is the
book's standing requirement for `ind` (and, for a Lindelöf space, is exactly what makes `Ind` and `dim`
defined as well). -/
theorem isLindelofSpace_ind_eq_zero_iff_Ind_eq_zero {X : Type u} [TopologicalSpace X]
    (hX : IsLindelofSpace X) :
    ind X = ((0 : ℤ) : WithTop ℤ) ↔ Ind X = ((0 : ℤ) : WithTop ℤ) := by
  have hreg : IsRegularSpace X := hX.1
  have ht1 : T1Space X := (isRegularSpace_iff.1 hreg).1
  have hT3 : T3Space X := isRegularSpace_iff_t3Space.1 hreg
  have hLs : LindelofSpace X := (isLindelofSpace_iff_mathlib.1 hX).2
  have hN : NormalSpace X := inferInstance
  rw [c711_ind_eq_zero_iff, c711_Ind_eq_zero_iff]
  constructor
  · rintro ⟨hI, hne⟩
    have hZ : IsZeroDimensional X :=
      c711_isZeroDimensional_of_indLEShift_one (not_isEmpty_iff.1 hne) ht1 hI
    have hSZ : IsStronglyZeroDimensional X :=
      isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace hZ hX
    exact ⟨c711_indLargeLEShift_one_of_dimLE_zero (c711_dimLE_zero_of_isStronglyZeroDimensional hSZ), hne⟩
  · rintro ⟨hI, hne⟩
    exact ⟨c711_indLEShift_one_of_indLargeLEShift_one ht1 hI, hne⟩

/-- Engelking 7.1.11. For a Lindelöf space `X`, the large inductive dimension `Ind X` is `0`
exactly when the covering dimension `dim X` is `0`. The hypothesis `IsRegularSpace X` is the
book's scope: `Ind` needs a normal space and `dim` needs a Tychonoff space, and a Lindelöf space
is normal (resp. Tychonoff) exactly when it is regular. -/
theorem isLindelofSpace_Ind_eq_zero_iff_dim_eq_zero {X : Type u} [TopologicalSpace X]
    (hX : IsLindelofSpace X) :
    Ind X = ((0 : ℤ) : WithTop ℤ) ↔ dim X = ((0 : ℤ) : WithTop ℤ) := by
  have hreg : IsRegularSpace X := hX.1
  have ht1 : T1Space X := (isRegularSpace_iff.1 hreg).1
  have hT3 : T3Space X := isRegularSpace_iff_t3Space.1 hreg
  have hLs : LindelofSpace X := (isLindelofSpace_iff_mathlib.1 hX).2
  have hN : NormalSpace X := inferInstance
  rw [c711_Ind_eq_zero_iff, c711_dim_eq_zero_iff]
  constructor
  · rintro ⟨hI, hne⟩
    have hZ : IsZeroDimensional X :=
      c711_isZeroDimensional_of_indLEShift_one (not_isEmpty_iff.1 hne) ht1
        (c711_indLEShift_one_of_indLargeLEShift_one ht1 hI)
    have hSZ : IsStronglyZeroDimensional X :=
      isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace hZ hX
    exact ⟨c711_dimLE_zero_of_isStronglyZeroDimensional hSZ, hne⟩
  · rintro ⟨hD, hne⟩
    exact ⟨c711_indLargeLEShift_one_of_dimLE_zero hD, hne⟩

/-- Engelking 7.1.11. For a Lindelöf space `X`, the small inductive dimension `ind X` is `0`
exactly when the covering dimension `dim X` is `0`. This follows from the two equivalences above
and is stated for convenience. The hypothesis `IsRegularSpace X` is the book's scope, as in the
two equivalences above. -/
theorem isLindelofSpace_ind_eq_zero_iff_dim_eq_zero {X : Type u} [TopologicalSpace X]
    (hX : IsLindelofSpace X) :
    ind X = ((0 : ℤ) : WithTop ℤ) ↔ dim X = ((0 : ℤ) : WithTop ℤ) :=
  (isLindelofSpace_ind_eq_zero_iff_Ind_eq_zero hX).trans
    (isLindelofSpace_Ind_eq_zero_iff_dim_eq_zero hX)

end Engelking

end I7_1_11

section I7_1_12

open Set Topology
namespace Engelking

universe u

/-! ### Helpers for level values -/

/-- A level value is at least `-1`. -/
private theorem levelValue_ge_neg_one (P : ℕ → Prop) :
    ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  unfold levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    omega
  · exact le_top

/-- A monotone level predicate has level value `0` exactly when `P 1` and not `P 0`. -/
private theorem levelValue_eq_zero_iff {P : ℕ → Prop} (hP : Monotone P) :
    levelValue P = ((0 : ℤ) : WithTop ℤ) ↔ P 1 ∧ ¬ P 0 := by
  have h1 := levelValue_le_iff hP 0
  have h2 := levelValue_eq_neg_one_iff P
  have h3 := levelValue_ge_neg_one P
  simp only [Nat.cast_zero, zero_add] at h1
  constructor
  · intro h
    refine ⟨h1.1 h.le, fun h0 => ?_⟩
    have e := h2.2 h0
    rw [e] at h
    simp at h
  · rintro ⟨hP1, hP0⟩
    have hle : levelValue P ≤ ((0 : ℤ) : WithTop ℤ) := h1.2 hP1
    have hne : levelValue P ≠ ((-1 : ℤ) : WithTop ℤ) := fun he => hP0 (h2.1 he)
    generalize levelValue P = v at hle hne h3 ⊢
    induction v using WithTop.recTopCoe with
    | top => simp at hle
    | coe m =>
      have hm1 : (-1 : ℤ) ≤ m := by exact_mod_cast h3
      have hm0 : m ≤ 0 := by exact_mod_cast hle
      have hm : m ≠ -1 := fun e => hne (by rw [e])
      have : m = 0 := by omega
      rw [this]

/-! ### Clopen neighbourhood bases -/

/-- A space with a base of clopen sets (and no other assumption) is zero-dimensional in Mathlib's sense. -/
private theorem zeroDimensionalSpace_of_clopen_nbhd {X : Type u} [TopologicalSpace X]
    (h : ∀ (x : X) (V : Set X), IsOpen V → x ∈ V → ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ U ⊆ V) :
    ZeroDimensionalSpace X := by
  apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.2
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun U (hU : IsClopen U) => hU.isOpen) ?_
  intro a u ha hu
  obtain ⟨U, hU, haU, hUu⟩ := h a u hu ha
  exact ⟨U, hU, haU, hUu⟩

/-- Clopen neighbourhood bases give zero-dimensionality (book's sense). -/
private theorem isZeroDimensional_of_clopen_nbhd {X : Type u} [TopologicalSpace X] [T1Space X]
    (hne : Nonempty X)
    (h : ∀ (x : X) (V : Set X), IsOpen V → x ∈ V → ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ U ⊆ V) :
    IsZeroDimensional X :=
  isZeroDimensional_iff.2 ⟨hne, inferInstance, zeroDimensionalSpace_of_clopen_nbhd h⟩

/-- A zero-dimensional space has clopen neighbourhoods inside every open neighbourhood. -/
private theorem clopen_nbhd_of_isZeroDimensional {X : Type u} [TopologicalSpace X]
    (hZ : IsZeroDimensional X) :
    ∀ (x : X) (V : Set X), IsOpen V → x ∈ V → ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ U ⊆ V := by
  intro x V hV hx
  obtain ⟨-, -, hZd⟩ := isZeroDimensional_iff.1 hZ
  obtain ⟨U, hU, hxU, hUV⟩ :=
    (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 hZd).exists_subset_of_mem_open hx hV
  exact ⟨U, hU, hxU, hUV⟩

/-- The clopen-neighbourhood description of `ind X = 0`. -/
private theorem ind_eq_zero_iff_isZeroDimensional_I7_1_12 {X : Type u} [TopologicalSpace X] [T1Space X]
    (hne : Nonempty X) : ind X = ((0 : ℤ) : WithTop ℤ) ↔ IsZeroDimensional X := by
  have hmono : Monotone (fun k : ℕ => IndLEShift k X) := fun _ _ hab h => indLEShift_of_le hab h
  unfold ind
  rw [levelValue_eq_zero_iff hmono]
  constructor
  · rintro ⟨h1, -⟩
    have h1' : ∀ (x : X) (V : Set X), IsNbhd x V →
        ∃ U, IsNbhd x U ∧ U ⊆ V ∧ IsEmpty ↥(frontier U) := h1
    refine isZeroDimensional_of_clopen_nbhd hne fun x V hV hx => ?_
    obtain ⟨U, ⟨hUo, hxU⟩, hUV, hfr⟩ := h1' x V ⟨hV, hx⟩
    exact ⟨U, _root_.isClopen_iff_frontier_eq_empty.2 (Set.isEmpty_coe_sort.1 hfr), hxU, hUV⟩
  · intro hZ
    refine ⟨?_, ?_⟩
    · show ∀ (x : X) (V : Set X), IsNbhd x V → ∃ U, IsNbhd x U ∧ U ⊆ V ∧ IsEmpty ↥(frontier U)
      intro x V hxV
      obtain ⟨U, hU, hxU, hUV⟩ := clopen_nbhd_of_isZeroDimensional hZ x V hxV.1 hxV.2
      exact ⟨U, ⟨hU.isOpen, hxU⟩, hUV, Set.isEmpty_coe_sort.2 hU.frontier_eq⟩
    · show ¬ IsEmpty X
      exact not_isEmpty_iff.2 hne

/-! ### The large inductive dimension and clopen separations -/

/-- The clopen-separation description of `Ind X = 0`. -/
private theorem Ind_eq_zero_iff_large {X : Type u} [TopologicalSpace X] (hne : Nonempty X) :
    Ind X = ((0 : ℤ) : WithTop ℤ) ↔ ∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V →
      ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IsClopen U := by
  have hmono : Monotone (fun k : ℕ => IndLargeLEShift k X) :=
    fun _ _ hab h => indLargeLEShift_of_le hab h
  unfold Ind
  rw [levelValue_eq_zero_iff hmono]
  constructor
  · rintro ⟨h1, -⟩ A V hA hV hAV
    have h1' : ∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V →
        ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IsEmpty ↥(frontier U) := h1
    obtain ⟨U, hU, hAU, hUV, hfr⟩ := h1' A V hA hV hAV
    exact ⟨U, hU, hAU, hUV, _root_.isClopen_iff_frontier_eq_empty.2 (Set.isEmpty_coe_sort.1 hfr)⟩
  · intro h
    refine ⟨?_, ?_⟩
    · show ∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V →
        ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IsEmpty ↥(frontier U)
      intro A V hA hV hAV
      obtain ⟨U, hU, hAU, hUV, hcl⟩ := h A V hA hV hAV
      exact ⟨U, hU, hAU, hUV, Set.isEmpty_coe_sort.2 hcl.frontier_eq⟩
    · show ¬ IsEmpty X
      exact not_isEmpty_iff.2 hne

/-- In a `T1` space, `Ind X = 0` gives a clopen base. -/
private theorem isZeroDimensional_of_Ind_eq_zero {X : Type u} [TopologicalSpace X] [T1Space X]
    (hne : Nonempty X) (h : Ind X = ((0 : ℤ) : WithTop ℤ)) : IsZeroDimensional X :=
  isZeroDimensional_of_clopen_nbhd hne fun x V hV hx => by
    obtain ⟨U, -, hxU, hUV, hcl⟩ :=
      (Ind_eq_zero_iff_large hne).1 h {x} V isClosed_singleton hV (singleton_subset_iff.2 hx)
    exact ⟨U, hcl, singleton_subset_iff.1 hxU, hUV⟩

/-- A strongly zero-dimensional space has `Ind X = 0` (Urysohn function plus a two-set functionally open
cover). -/
private theorem Ind_eq_zero_of_isStronglyZeroDimensional {X : Type u} [TopologicalSpace X]
    [NormalSpace X] (hS : IsStronglyZeroDimensional X) : Ind X = ((0 : ℤ) : WithTop ℤ) := by
  obtain ⟨hne, -, hsd⟩ := hS
  rw [Ind_eq_zero_iff_large hne]
  intro A V hA hV hAV
  have hdisj : Disjoint Vᶜ A := Set.disjoint_left.2 fun x hxV hxA => hxV (hAV hxA)
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hV.isClosed_compl hA hdisj
  have hf0' : ∀ x, x ∉ V → f x = 0 := fun x hx => by simpa using hf0 hx
  have hf1' : ∀ x, x ∈ A → f x = 1 := fun x hx => by simpa using hf1 hx
  obtain ⟨P, hPdef⟩ : ∃ P : Set X, P = (⇑f) ⁻¹' {0}ᶜ := ⟨_, rfl⟩
  obtain ⟨Q, hQdef⟩ : ∃ Q : Set X, Q = (fun x => f x - 1) ⁻¹' {0}ᶜ := ⟨_, rfl⟩
  have hPmem : ∀ x, x ∈ P ↔ f x ≠ 0 := fun x => by rw [hPdef]; exact Iff.rfl
  have hQmem : ∀ x, x ∈ Q ↔ f x ≠ 1 := fun x => by
    rw [hQdef]
    show f x - 1 ≠ 0 ↔ f x ≠ 1
    exact sub_ne_zero
  have hP : IsFunctionallyOpen P :=
    isFunctionallyOpen_iff_exists_real.2 ⟨⇑f, f.continuous, hPdef⟩
  have hQ : IsFunctionallyOpen Q :=
    isFunctionallyOpen_iff_exists_real.2 ⟨fun x => f x - 1, (f.continuous).sub continuous_const, hQdef⟩
  have hcov : IsFunctionallyOpenCover ![P, Q] := by
    refine ⟨?_, fun s => ?_⟩
    · rw [isCover_iff_forall_exists]
      intro x
      by_cases hx : f x = 0
      · exact ⟨1, by simpa using (hQmem x).2 (by rw [hx]; norm_num)⟩
      · exact ⟨0, by simpa using (hPmem x).2 hx⟩
    · fin_cases s
      · exact hP
      · exact hQ
  obtain ⟨m, W, ⟨hWcov, hWo⟩, hWref, hWdisj⟩ := hsd 2 _ hcov
  have hcov' : ∀ x, ∃ i, x ∈ W i := isCover_iff_forall_exists.1 hWcov
  have hside : ∀ i, W i ⊆ P ∨ W i ⊆ Q := fun i => by
    obtain ⟨s, hs⟩ := hWref i
    fin_cases s
    · exact Or.inl hs
    · exact Or.inr hs
  have hPV : ∀ x, x ∈ P → x ∈ V := fun x hx => by
    by_contra hxV
    exact (hPmem x).1 hx (hf0' x hxV)
  obtain ⟨U, hUdef⟩ : ∃ U : Set X, U = ⋃ (i : Fin m) (_ : W i ⊆ P), W i := ⟨_, rfl⟩
  have hUo : IsOpen U := by
    rw [hUdef]
    exact isOpen_iUnion fun i => isOpen_iUnion fun _ => hWo i
  have hUc : IsClosed U := by
    rw [← isOpen_compl_iff]
    have hcompl : Uᶜ = ⋃ (i : Fin m) (_ : ¬ W i ⊆ P), W i := by
      ext x
      simp only [hUdef, mem_compl_iff, mem_iUnion, exists_prop]
      constructor
      · intro hx
        obtain ⟨j, hj⟩ := hcov' x
        exact ⟨j, fun hjP => hx ⟨j, hjP, hj⟩, hj⟩
      · rintro ⟨i, hiP, hxi⟩ ⟨k, hkP, hxk⟩
        by_cases hik : i = k
        · subst hik
          exact hiP hkP
        · have hmem : x ∈ W i ∩ W k := ⟨hxi, hxk⟩
          rw [hWdisj i k hik] at hmem
          simp at hmem
    rw [hcompl]
    exact isOpen_iUnion fun i => isOpen_iUnion fun _ => hWo i
  have hAU : A ⊆ U := by
    intro x hxA
    obtain ⟨i, hxi⟩ := hcov' x
    rcases hside i with hiP | hiQ
    · rw [hUdef]
      exact mem_iUnion.2 ⟨i, mem_iUnion.2 ⟨hiP, hxi⟩⟩
    · exfalso
      have h1 : f x = 1 := hf1' x hxA
      have hxQ := (hQmem x).1 (hiQ hxi)
      exact hxQ h1
  have hUV : U ⊆ V := by
    intro x hx
    rw [hUdef] at hx
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    obtain ⟨hiP, hxi⟩ := mem_iUnion.1 hi
    exact hPV x (hiP hxi)
  exact ⟨U, hUo, hAU, hUV, ⟨hUc, hUo⟩⟩

/-! ### Dimension zero and functionally open sets -/

/-- A clopen set is functionally open. -/
private theorem isFunctionallyOpen_of_isClopen_I7_1_12 {X : Type u} [TopologicalSpace X] {U : Set X}
    (hU : IsClopen U) : IsFunctionallyOpen U := by
  rw [isFunctionallyOpen_iff_exists_real]
  refine ⟨U.indicator (fun _ => (1 : ℝ)), hU.continuous_indicator continuous_const, ?_⟩
  ext x
  by_cases hx : x ∈ U <;> simp [hx]

/-- A functionally open set is open. -/
private theorem isOpen_of_isFunctionallyOpen_I7_1_12 {X : Type u} [TopologicalSpace X] {U : Set X}
    (hU : IsFunctionallyOpen U) : IsOpen U := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hU
  exact isOpen_compl_singleton.preimage hg

/-- In a pairwise disjoint open cover each member is clopen. -/
private theorem isClopen_of_disjoint_open_cover {X : Type u} [TopologicalSpace X] {m : ℕ}
    {V : Fin m → Set X} (hcov : IsCover V) (hVo : ∀ i, IsOpen (V i))
    (hdisj : ∀ i j, i ≠ j → V i ∩ V j = ∅) (i : Fin m) : IsClopen (V i) := by
  have hcov' := isCover_iff_forall_exists.1 hcov
  have hcl : IsOpen (V i)ᶜ := by
    have hc : (V i)ᶜ = ⋃ (j : Fin m) (_ : j ≠ i), V j := by
      ext x
      simp only [mem_compl_iff, mem_iUnion, exists_prop]
      constructor
      · intro hx
        obtain ⟨j, hj⟩ := hcov' x
        refine ⟨j, ?_, hj⟩
        rintro rfl
        exact hx hj
      · rintro ⟨j, hji, hxj⟩ hxi
        have hmem : x ∈ V i ∩ V j := ⟨hxi, hxj⟩
        rw [hdisj i j (Ne.symm hji)] at hmem
        simp at hmem
    rw [hc]
    exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hVo j
  exact ⟨isOpen_compl_iff.1 hcl, hVo i⟩

/-- `dim X = 0` in terms of the level predicates. -/
private theorem dim_eq_zero_iff_dimLE {X : Type u} [TopologicalSpace X] :
    dim X = ((0 : ℤ) : WithTop ℤ) ↔ DimLE 0 X ∧ ¬ DimLE (-1) X := by
  have hmono : Monotone (fun k : ℕ => DimLE ((k : ℤ) - 1) X) :=
    fun _ _ hab h => dimLE_of_le h (by omega)
  unfold dim
  rw [levelValue_eq_zero_iff hmono]
  constructor
  · rintro ⟨h1, h0⟩
    refine ⟨?_, ?_⟩
    · have h1' : DimLE (((1 : ℕ) : ℤ) - 1) X := h1
      simpa using h1'
    · have h0' : ¬ DimLE (((0 : ℕ) : ℤ) - 1) X := h0
      simpa using h0'
  · rintro ⟨h1, h0⟩
    refine ⟨?_, ?_⟩
    · show DimLE (((1 : ℕ) : ℤ) - 1) X
      simpa using h1
    · show ¬ DimLE (((0 : ℕ) : ℤ) - 1) X
      simpa using h0

/-- For a non-empty Tychonoff space in which all finite covers have disjoint refinements,
`dim X = 0` holds, and conversely. -/
private theorem dim_eq_zero_iff_isStronglyZeroDimensional_I7_1_12 {X : Type u} [TopologicalSpace X]
    [NormalSpace X] [T1Space X] (hne : Nonempty X) :
    dim X = ((0 : ℤ) : WithTop ℤ) ↔ IsStronglyZeroDimensional X := by
  rw [dim_eq_zero_iff_dimLE]
  have hT : IsTychonoff X := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  constructor
  · rintro ⟨hD, -⟩
    refine ⟨hne, hT, fun k U hU => ?_⟩
    obtain ⟨m, V, hV, href, hord⟩ := hD k U hU
    refine ⟨m, V, ⟨hV.1, fun s => isOpen_of_isFunctionallyOpen_I7_1_12 (hV.2 s)⟩, href, fun i j hij => ?_⟩
    have := hord {i, j} (by rw [Finset.card_pair hij]; norm_num)
    simpa using this
  · intro hS
    obtain ⟨-, -, hsd⟩ := hS
    refine ⟨fun k U hU => ?_, fun hD => not_isEmpty_iff.2 hne ((dimLE_neg_one_iff X).1 hD)⟩
    obtain ⟨m, V, ⟨hVcov, hVo⟩, href, hdisj⟩ := hsd k U hU
    have hcl := isClopen_of_disjoint_open_cover hVcov hVo hdisj
    refine ⟨m, V, ⟨hVcov, fun i => isFunctionallyOpen_of_isClopen_I7_1_12 (hcl i)⟩, href, ?_⟩
    intro F hF
    have hF1 : 1 < F.card := by omega
    obtain ⟨a, ha, b, hb, hab⟩ := Finset.one_lt_card.1 hF1
    apply Set.eq_empty_of_subset_empty
    intro x hx
    have hxa : x ∈ V a := mem_iInter₂.1 hx a ha
    have hxb : x ∈ V b := mem_iInter₂.1 hx b hb
    have hmem : x ∈ V a ∩ V b := ⟨hxa, hxb⟩
    rw [hdisj a b hab] at hmem
    exact hmem

/-! ### The theorems -/

/-- Engelking 7.1.12. For a non-empty locally compact paracompact space `X`, the small inductive
dimension `ind X` is `0` exactly when `X` is hereditarily disconnected. The Hausdorff part of
paracompactness gives the regularity that `ind` needs. -/
theorem ind_eq_zero_iff_totallyDisconnectedSpace_of_isParacompact {X : Type u} [TopologicalSpace X]
    (hne : Nonempty X) (hlc : IsLocallyCompactSpace X) (hpc : IsParacompact X) :
    ind X = ((0 : ℤ) : WithTop ℤ) ↔ TotallyDisconnectedSpace X := by
  obtain ⟨hT2, -⟩ := isParacompact_iff.1 hpc
  have := hT2
  rw [ind_eq_zero_iff_isZeroDimensional_I7_1_12 hne]
  exact (totallyDisconnectedSpace_iff_isZeroDimensional_of_locallyCompact_paracompact hne hlc hpc).symm

/-- Engelking 7.1.12. For a non-empty locally compact paracompact space `X`, the large inductive
dimension `Ind X` is `0` exactly when `X` is hereditarily disconnected. The Hausdorff part of
paracompactness gives the normality that `Ind` needs. -/
theorem Ind_eq_zero_iff_totallyDisconnectedSpace_of_isParacompact {X : Type u} [TopologicalSpace X]
    (hne : Nonempty X) (hlc : IsLocallyCompactSpace X) (hpc : IsParacompact X) :
    Ind X = ((0 : ℤ) : WithTop ℤ) ↔ TotallyDisconnectedSpace X := by
  obtain ⟨hT2, hPC⟩ := isParacompact_iff.1 hpc
  have := hT2
  have := hPC
  constructor
  · intro h
    have hZ := isZeroDimensional_of_Ind_eq_zero hne h
    exact (totallyDisconnectedSpace_iff_isZeroDimensional_of_locallyCompact_paracompact hne hlc hpc).2 hZ
  · intro h
    have hZ := (totallyDisconnectedSpace_iff_isZeroDimensional_of_locallyCompact_paracompact hne hlc hpc).1 h
    have hS := (isZeroDimensional_iff_isStronglyZeroDimensional_of_locallyCompact_paracompact hne hlc hpc).1 hZ
    have : NormalSpace X := inferInstance
    exact Ind_eq_zero_of_isStronglyZeroDimensional hS

/-- Engelking 7.1.12. For a non-empty locally compact paracompact space `X`, the covering
dimension `dim X` is `0` exactly when `X` is hereditarily disconnected. The Hausdorff part of
paracompactness gives the Tychonoff property that `dim` needs. -/
theorem dim_eq_zero_iff_totallyDisconnectedSpace_of_isParacompact {X : Type u} [TopologicalSpace X]
    (hne : Nonempty X) (hlc : IsLocallyCompactSpace X) (hpc : IsParacompact X) :
    dim X = ((0 : ℤ) : WithTop ℤ) ↔ TotallyDisconnectedSpace X := by
  obtain ⟨hT2, hPC⟩ := isParacompact_iff.1 hpc
  have := hT2
  have := hPC
  have : NormalSpace X := inferInstance
  exact (dim_eq_zero_iff_isStronglyZeroDimensional_I7_1_12 hne).trans
    (((isZeroDimensional_iff_isStronglyZeroDimensional_of_locallyCompact_paracompact hne hlc hpc).symm).trans
      (totallyDisconnectedSpace_iff_isZeroDimensional_of_locallyCompact_paracompact hne hlc hpc).symm)

end Engelking

end I7_1_12

section I7_1_16

open Set Topology
namespace Engelking

universe u

/-- Private (helper): a normal space in the book's sense is Tychonoff, so `βX` makes sense for it. -/
private lemma isTychonoff_of_isNormalSpace_16 {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    IsTychonoff X := by
  have : T4Space X := isNormalSpace_iff_t4Space.1 hX
  exact isTychonoff_iff_t35Space.2 inferInstance

/-- Private (helper): the Čech–Stone compactification of any space is compact Hausdorff, hence normal. -/
private lemma isNormalSpace_stoneCech_16 (Y : Type u) [TopologicalSpace Y] :
    IsNormalSpace (StoneCech Y) :=
  isNormalSpace_iff_t4Space.2 inferInstance

/-- Engelking 7.1.16. Corollary: if a normal space `X` has a dense normal subspace `M` such that every
continuous map `M → I` extends continuously over `X`, then `Ind M = Ind X`. -/
theorem Ind_subspace_eq_Ind_of_dense_extension {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (M : Set X) (hMd : Dense M) (hM : IsNormalSpace ↥M)
    (hext : ∀ f : ↥M → unitInterval, Continuous f → IsContinuouslyExtendable M f) :
    Ind ↥M = Ind X := by
  -- Corollary 3.6.7 gives a homeomorphism `βM ≃ βX`, and `Ind` is a homeomorphism invariant.
  have hXT : IsTychonoff X := isTychonoff_of_isNormalSpace_16 hX
  obtain ⟨h, _⟩ := betaCompactification_eq_betaCompactification_subspace_of_dense hXT M hMd hext
  have hbeta : Ind (StoneCech ↥M) = Ind (StoneCech X) :=
    Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨h.symm⟩)
  -- Theorem 7.1.15 applied to `M` and to `X`.
  calc Ind ↥M = Ind (StoneCech ↥M) := (Ind_stoneCech_eq_Ind hM).symm
    _ = Ind (StoneCech X) := hbeta
    _ = Ind X := Ind_stoneCech_eq_Ind hX

/-- Engelking 7.1.16 (restatement). For every normal space `Y` and every normal subspace `T` of `βY` containing
(the image of) `Y`, the dimensions `Ind Y` and `Ind T` agree. -/
theorem Ind_eq_Ind_of_normal_stoneCech_subspace {Y : Type u} [TopologicalSpace Y]
    (hY : IsNormalSpace Y) (T : Set (StoneCech Y))
    (hT : IsNormalSpace ↥T)
    (hYT : Set.range (stoneCechUnit : Y → StoneCech Y) ⊆ T) :
    Ind Y = Ind ↥T := by
  -- `T` is dense in `βY`, and every `f : T → I` extends over `βY`: extend `f ∘ stoneCechUnit` and
  -- compare the two maps on `T` through the density of `Y` in `T`.
  have hdense : Dense T := denseRange_stoneCechUnit.mono hYT
  have hext : ∀ f : ↥T → unitInterval, Continuous f → IsContinuouslyExtendable T f := by
    intro f hf
    set g : Y → unitInterval := fun y => f ⟨stoneCechUnit y, hYT ⟨y, rfl⟩⟩ with hgdef
    have hg : Continuous g := hf.comp (Continuous.subtype_mk continuous_stoneCechUnit _)
    refine ⟨stoneCechExtend hg, continuous_stoneCechExtend hg, ?_⟩
    have hcont1 : Continuous (fun t : ↥T => stoneCechExtend hg t.1) :=
      (continuous_stoneCechExtend hg).comp continuous_subtypeVal
    have hS : Dense (Set.range (fun y : Y => (⟨stoneCechUnit y, hYT ⟨y, rfl⟩⟩ : ↥T))) := by
      intro t
      rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
      have himg : Subtype.val '' Set.range (fun y : Y => (⟨stoneCechUnit y, hYT ⟨y, rfl⟩⟩ : ↥T)) =
          Set.range (stoneCechUnit : Y → StoneCech Y) := by
        ext z
        constructor
        · rintro ⟨_, ⟨y, rfl⟩, rfl⟩
          exact ⟨y, rfl⟩
        · rintro ⟨y, rfl⟩
          exact ⟨_, ⟨y, rfl⟩, rfl⟩
      rw [himg, denseRange_stoneCechUnit.closure_range]
      exact Set.mem_univ _
    have hEq : (fun t : ↥T => stoneCechExtend hg t.1) = f := by
      refine Continuous.ext_on hS hcont1 hf ?_
      rintro _ ⟨y, rfl⟩
      exact stoneCechExtend_stoneCechUnit hg y
    funext t
    exact congrFun hEq t
  have hN : IsNormalSpace (StoneCech Y) := isNormalSpace_stoneCech_16 Y
  rw [Ind_subspace_eq_Ind_of_dense_extension hN T hdense hT hext, Ind_stoneCech_eq_Ind hY]

end Engelking

end I7_1_16

section I7_1_17

open Set Topology
namespace Engelking

universe u

/-! Helpers. Functional openness is closed under finite unions and pulls back along continuous maps;
`Ex` turns finite intersections and unions of open sets into intersections and unions, and maps the
empty set to the empty set. -/

private theorem fo17_isOpen {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 h
  exact isOpen_compl_singleton.preimage hg

private theorem fo17_preimage {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) {A : Set Y} (hA : IsFunctionallyOpen A) :
    IsFunctionallyOpen (f ⁻¹' A) := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hA
  exact isFunctionallyOpen_iff_exists_real.2 ⟨g ∘ f, hg.comp hf, rfl⟩

private theorem fo17_empty {X : Type u} [TopologicalSpace X] :
    IsFunctionallyOpen (∅ : Set X) :=
  isFunctionallyOpen_iff_exists_real.2 ⟨fun _ => 0, continuous_const, by ext x; simp⟩

private theorem fo17_union {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsFunctionallyOpen A) (hB : IsFunctionallyOpen B) : IsFunctionallyOpen (A ∪ B) := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hA
  obtain ⟨h, hh, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hB
  refine isFunctionallyOpen_iff_exists_real.2
    ⟨fun x => g x ^ 2 + h x ^ 2, (hg.pow 2).add (hh.pow 2), ?_⟩
  ext x
  simp only [Set.mem_union, Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff]
  constructor
  · rintro (h1 | h1) h0
    · exact h1 (pow_eq_zero_iff two_ne_zero |>.1 (by nlinarith [sq_nonneg (g x), sq_nonneg (h x)]))
    · exact h1 (pow_eq_zero_iff two_ne_zero |>.1 (by nlinarith [sq_nonneg (g x), sq_nonneg (h x)]))
  · intro h0
    by_contra hc
    simp only [not_or, not_not] at hc
    apply h0
    rw [hc.1, hc.2]
    norm_num

private theorem ex17_univ {X : Type u} [TopologicalSpace X] : Ex (univ : Set X) = univ := by
  unfold Ex
  simp

private theorem ex17_empty {X : Type u} [TopologicalSpace X] : Ex (∅ : Set X) = ∅ := by
  unfold Ex
  rw [compl_empty, Set.image_univ, denseRange_stoneCechUnit.closure_range]
  simp

/-- For an open `V`, `Ex V` lies in the closure of the image of `V`. -/
private theorem ex17_subset_closure {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {V : Set X} (hV : IsOpen V) : Ex V ⊆ closure (stoneCechUnit '' V) := by
  intro p hp
  rw [mem_closure_iff]
  intro O hO hpO
  obtain ⟨x, hx⟩ :=
    denseRange_stoneCechUnit.exists_mem_open (hO.inter (isOpen_Ex V)) ⟨p, hpO, hp⟩
  have hxV : x ∈ V := by
    have h2 : x ∈ stoneCechUnit ⁻¹' Ex V := hx.2
    rw [stoneCechUnit_preimage_Ex hX hV] at h2
    exact h2
  exact ⟨stoneCechUnit x, hx.1, x, hxV, rfl⟩

/-- `Ex` takes finite intersections of open sets to intersections. -/
private theorem ex17_biInter {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {ι : Type*} (F : Finset ι) (V : ι → Set X) (hV : ∀ j, IsOpen (V j)) :
    ⋂ j ∈ F, Ex (V j) = Ex (⋂ j ∈ F, V j) := by
  classical
  induction F using Finset.induction_on with
  | empty => simp [ex17_univ]
  | insert a F ha ih =>
    rw [Finset.set_biInter_insert, Finset.set_biInter_insert, ih,
      ex_inter_eq_inter_ex hX (hV a) (isOpen_biInter_finset fun j _ => hV j)]

/-- `Ex` takes finite unions of functionally open sets to unions, and the union stays functionally open. -/
private theorem ex17_finUnion {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {ι : Type*} (F : Finset ι) (V : ι → Set X) (hV : ∀ j, IsFunctionallyOpen (V j)) :
    IsFunctionallyOpen (⋃ j ∈ F, V j) ∧ ⋃ j ∈ F, Ex (V j) = Ex (⋃ j ∈ F, V j) := by
  classical
  induction F using Finset.induction_on with
  | empty => simp [fo17_empty, ex17_empty]
  | insert a F ha ih =>
    obtain ⟨h1, h2⟩ := ih
    simp only [Finset.set_biUnion_insert]
    refine ⟨fo17_union (hV a) h1, ?_⟩
    rw [h2, ex_union_eq_union_ex_of_functionallyOpen_or_normal hX (fo17_isOpen (hV a))
      (fo17_isOpen h1) (Or.inl ⟨hV a, h1⟩)]

/-- A finite functionally open cover of `X` induces a cover of `βX` by the sets `Ex V_j`. -/
private theorem ex17_iUnion_univ {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {ι : Type*} [Fintype ι] (V : ι → Set X) (hV : ∀ j, IsFunctionallyOpen (V j))
    (hcov : ⋃ j, V j = univ) : ⋃ j, Ex (V j) = univ := by
  have h := (ex17_finUnion hX (Finset.univ : Finset ι) V hV).2
  simp only [Finset.mem_univ, Set.iUnion_true] at h
  rw [h, hcov, ex17_univ]

private theorem isNormal17 (X : Type u) [TopologicalSpace X] :
    IsNormalSpace (StoneCech X) :=
  isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- The easy-to-see half: `DimLE n X` gives `DimLE n βX`. -/
private theorem dimLE_stone_of_dimLE {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (n : ℤ) (h : DimLE n X) : DimLE n (StoneCech X) := by
  unfold DimLE
  intro k U hU
  obtain ⟨_, W, _, _, hWs, hWo, hWcl⟩ := exists_shrinkings_of_isFunctionallyOpenCover k U hU
  have hW1 : ⋃ i, W i = univ := hWs.1
  have hV'o : ∀ i, IsFunctionallyOpen (stoneCechUnit ⁻¹' (W i)) :=
    fun i => fo17_preimage _ continuous_stoneCechUnit (hWo i)
  have hV'c : ⋃ i, stoneCechUnit ⁻¹' (W i) = univ := by
    rw [← Set.preimage_iUnion, hW1, Set.preimage_univ]
  obtain ⟨m, V, hVo, hVref, hVord⟩ := h k (fun i => stoneCechUnit ⁻¹' (W i)) ⟨hV'c, hV'o⟩
  have hVc : ⋃ j, V j = univ := hVo.1
  have hVf : ∀ j, IsFunctionallyOpen (V j) := fun j => hVo.2 j
  choose c hc using hVref
  have hEU : ∀ j, Ex (V j) ⊆ U (c j) := by
    intro j
    have hsub : stoneCechUnit '' (V j) ⊆ W (c j) := by
      rintro _ ⟨x, hx, rfl⟩
      exact hc j hx
    exact (ex17_subset_closure hX (fo17_isOpen (hVf j))).trans
      ((closure_mono hsub).trans (hWcl (c j)).2.2)
  have hEcov : ⋃ j, Ex (V j) = univ := ex17_iUnion_univ hX V hVf hVc
  obtain ⟨_, G, _, _, hGs, hGo, _⟩ := exists_shrinkings_of_isOpenCover_of_isNormalSpace
    (isNormal17 X) m (fun j => Ex (V j)) ⟨hEcov, fun j => isOpen_Ex _⟩
  refine ⟨m, G, ⟨hGs.1, hGo⟩, fun j => ⟨c j, (hGs.2 j).trans (hEU j)⟩, ?_⟩
  intro F hF
  have hE : ⋂ j ∈ F, Ex (V j) = ∅ := by
    rw [ex17_biInter hX F V (fun j => fo17_isOpen (hVf j)), hVord F hF, ex17_empty]
  apply Set.eq_empty_of_subset_empty
  have hsub : ⋂ j ∈ F, G j ⊆ ⋂ j ∈ F, Ex (V j) := fun x hx =>
    Set.mem_iInter₂.2 fun j hj => hGs.2 j (Set.mem_iInter₂.1 hx j hj)
  exact hsub.trans hE.subset

/-- The other half: `DimLE n βX` gives `DimLE n X`. -/
private theorem dimLE_of_dimLE_stone {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (n : ℤ) (h : DimLE n (StoneCech X)) : DimLE n X := by
  unfold DimLE
  intro k U hU
  have hEcov : ⋃ i, Ex (U i) = univ := ex17_iUnion_univ hX U (fun i => hU.2 i) hU.1
  obtain ⟨_, G, _, _, hGs, hGo, _⟩ := exists_shrinkings_of_isOpenCover_of_isNormalSpace
    (isNormal17 X) k (fun i => Ex (U i)) ⟨hEcov, fun i => isOpen_Ex _⟩
  have hGc : ⋃ i, G i = univ := hGs.1
  obtain ⟨m, V', hV'o, hV'ref, hV'ord⟩ := h k G ⟨hGc, hGo⟩
  have hV'c : ⋃ j, V' j = univ := hV'o.1
  choose c hc using hV'ref
  refine ⟨m, fun j => stoneCechUnit ⁻¹' (V' j), ?_, ?_, ?_⟩
  · refine ⟨?_, fun j => fo17_preimage _ continuous_stoneCechUnit (hV'o.2 j)⟩
    show ⋃ j, stoneCechUnit ⁻¹' (V' j) = univ
    rw [← Set.preimage_iUnion, hV'c, Set.preimage_univ]
  · intro j
    refine ⟨c j, ?_⟩
    have h1 : stoneCechUnit ⁻¹' (V' j) ⊆ stoneCechUnit ⁻¹' (Ex (U (c j))) :=
      Set.preimage_mono ((hc j).trans (hGs.2 (c j)))
    rw [stoneCechUnit_preimage_Ex hX (fo17_isOpen (hU.2 (c j)))] at h1
    exact h1
  · intro F hF
    apply Set.eq_empty_of_subset_empty
    intro x hx
    have hy : stoneCechUnit x ∈ ⋂ j ∈ F, V' j :=
      Set.mem_iInter₂.2 fun j hj => Set.mem_iInter₂.1 hx j hj
    rw [hV'ord F hF] at hy
    simp at hy

private theorem dim_le_of_forall_dimLE' {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (h : ∀ n : ℤ, DimLE n X → DimLE n Y) : dim Y ≤ dim X := by
  by_cases htop : dim X = ⊤
  · rw [htop]
    exact le_top
  obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.1 htop
  have hm1 : -1 ≤ m := by
    have hge : ((-1 : ℤ) : WithTop ℤ) ≤ dim X := by
      unfold dim levelValue
      split_ifs with hh
      · exact WithTop.coe_le_coe.2 (by omega)
      · exact le_top
    rw [← hm] at hge
    exact WithTop.coe_le_coe.1 hge
  rw [← hm]
  rcases (show m = -1 ∨ 0 ≤ m by omega) with rfl | hm0
  · have hXd : DimLE (-1) X := (dim_eq_neg_one_iff X).1 hm.symm
    exact ((dim_eq_neg_one_iff Y).2 (h (-1) hXd)).le
  · have hn : ((m.toNat : ℕ) : ℤ) = m := Int.toNat_of_nonneg hm0
    have hXd : DimLE m X := by
      have := (dim_le_iff X m.toNat).1 (by rw [hn]; exact hm.symm.le)
      rw [hn] at this
      exact this
    have hYd : DimLE ((m.toNat : ℕ) : ℤ) Y := by
      rw [hn]
      exact h m hXd
    have := (dim_le_iff Y m.toNat).2 hYd
    rw [hn] at this
    exact this

/-- Engelking 7.1.17. For every Tychonoff space `X`, the covering dimension of its Stone-Čech
compactification `βX` equals the covering dimension of `X`. -/
theorem dim_stoneCech_eq_dim {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    dim (StoneCech X) = dim X := by
  apply le_antisymm
  · exact dim_le_of_forall_dimLE' (fun n h => dimLE_stone_of_dimLE hX n h)
  · exact dim_le_of_forall_dimLE' (X := StoneCech X) (Y := X)
      (fun n h => dimLE_of_dimLE_stone hX n h)

end Engelking

end I7_1_17

section I7_1_18

open Set Topology
namespace Engelking

universe u

/-- Private (helper): the Stone-Čech compactification is compact Hausdorff, hence Tychonoff. -/
private lemma isTychonoff_stoneCech' (Y : Type u) [TopologicalSpace Y] : IsTychonoff (StoneCech Y) :=
  isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Private (helper): the unit map `Y → βY`, viewed as a map into any subspace `T` containing its range. -/
private def liftUnit {Y : Type u} [TopologicalSpace Y] {T : Set (StoneCech Y)}
    (hT : Set.range (stoneCechUnit : Y → StoneCech Y) ⊆ T) (y : Y) : T :=
  ⟨stoneCechUnit y, hT (Set.mem_range_self y)⟩

/-- Private (helper): `liftUnit` is the unit map followed by the inclusion. -/
private lemma liftUnit_val {Y : Type u} [TopologicalSpace Y] {T : Set (StoneCech Y)}
    (hT : Set.range (stoneCechUnit : Y → StoneCech Y) ⊆ T) (y : Y) :
    ((liftUnit hT y : T) : StoneCech Y) = stoneCechUnit y := rfl

/-- Private (helper): `liftUnit` is an embedding, since the unit map of a Tychonoff space is one. -/
private lemma isEmbedding_liftUnit {Y : Type u} [TopologicalSpace Y] (hY : IsTychonoff Y)
    {T : Set (StoneCech Y)} (hT : Set.range (stoneCechUnit : Y → StoneCech Y) ⊆ T) :
    IsEmbedding (liftUnit hT) := by
  have hemb : IsEmbedding (stoneCechUnit : Y → StoneCech Y) := (betaCompactification Y hY).isEmbedding
  exact (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).1 hemb

/-- Engelking 7.1.18. For a Tychonoff space `X` and a dense subspace `M` of `X` such that every continuous
map `f : M → I` extends to a continuous map `X → I`, the covering dimension of `M` equals that of `X`. -/
theorem dim_dense_subspace_eq_of_extendable {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (M : Set X) (hM : Dense M)
    (hext : ∀ f : M → unitInterval, Continuous f →
      ∃ F : X → unitInterval, Continuous F ∧ ∀ x : M, F x = f x) :
    dim (↥M) = dim X := by
  have hMT : IsTychonoff (↥M) := isTychonoff_subspace hX M
  have hext' : ∀ f : M → unitInterval, Continuous f → IsContinuouslyExtendable M f := by
    intro f hf
    obtain ⟨F, hF, hFx⟩ := hext f hf
    exact ⟨F, hF, funext hFx⟩
  -- Extending every map from `M` gives `βX = βM` over `M` (Corollary 3.6.7).
  obtain ⟨h, -⟩ := betaCompactification_eq_betaCompactification_subspace_of_dense hX M hM hext'
  have hhom : Homeomorphic (StoneCech (↥M)) (StoneCech X) :=
    homeomorphic_iff_nonempty.2 ⟨h.symm⟩
  -- Theorem 7.1.17 applied to `M` and to `X`, and the homeomorphism above.
  calc dim (↥M) = dim (StoneCech (↥M)) := (dim_stoneCech_eq_dim hMT).symm
    _ = dim (StoneCech X) :=
        dim_eq_of_homeomorphic (isTychonoff_stoneCech' _) (isTychonoff_stoneCech' _) hhom
    _ = dim X := dim_stoneCech_eq_dim hX

/-- Engelking 7.1.18 (restated). For a Tychonoff space `Y` and any subspace `T` of `βY = StoneCech Y`
that contains the image of `Y`, the covering dimension of `Y` equals that of `T`. -/
theorem dim_eq_dim_subspace_stoneCech {Y : Type u} [TopologicalSpace Y] (hY : IsTychonoff Y)
    (T : Set (StoneCech Y)) (hT : Set.range (stoneCechUnit : Y → StoneCech Y) ⊆ T) :
    dim Y = dim (↥T) := by
  have hTT : IsTychonoff (↥T) := isTychonoff_subspace (isTychonoff_stoneCech' Y) T
  have hι : IsEmbedding (liftUnit hT) := isEmbedding_liftUnit hY hT
  have hcont : Continuous (liftUnit hT) := hι.continuous
  -- The image of `Y` is dense in `T`.
  have hdense : Dense (Set.range (liftUnit hT)) := by
    rw [dense_iff_closure_eq, IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
    have himg : (Subtype.val : T → StoneCech Y) '' Set.range (liftUnit hT) =
        Set.range (stoneCechUnit : Y → StoneCech Y) := by
      ext z
      constructor
      · rintro ⟨_, ⟨y, rfl⟩, rfl⟩
        exact ⟨y, rfl⟩
      · rintro ⟨y, rfl⟩
        exact ⟨liftUnit hT y, ⟨y, rfl⟩, rfl⟩
    rw [himg, denseRange_stoneCechUnit.closure_range, Set.preimage_univ]
  -- Every continuous `f` on the image of `Y` extends to `T`: extend `f ∘ liftUnit` over `βY`
  -- by the universal property and restrict to `T`.
  have hext : ∀ f : Set.range (liftUnit hT) → unitInterval, Continuous f →
      ∃ F : T → unitInterval, Continuous F ∧ ∀ x : Set.range (liftUnit hT), F x = f x := by
    intro f hf
    have hκ : Continuous (fun y : Y => (⟨liftUnit hT y, ⟨y, rfl⟩⟩ : Set.range (liftUnit hT))) :=
      Continuous.subtype_mk hcont (fun y => ⟨y, rfl⟩)
    have hg : Continuous (fun y : Y => f ⟨liftUnit hT y, ⟨y, rfl⟩⟩) := hf.comp hκ
    refine ⟨fun t => stoneCechExtend hg t.1, ?_, ?_⟩
    · exact (continuous_stoneCechExtend hg).comp continuous_subtypeVal
    · intro x
      obtain ⟨y, hy⟩ := x.2
      have hx : x = ⟨liftUnit hT y, ⟨y, rfl⟩⟩ := Subtype.ext hy.symm
      rw [hx]
      exact stoneCechExtend_stoneCechUnit hg y
  -- Theorem 7.1.18 for `T`, with `M` the image of `Y`.
  have hdimM : dim (↥(Set.range (liftUnit hT))) = dim (↥T) :=
    dim_dense_subspace_eq_of_extendable hTT (Set.range (liftUnit hT)) hdense hext
  -- `Y` is homeomorphic to the image of `Y`.
  have hhom : Homeomorphic Y (↥(Set.range (liftUnit hT))) :=
    homeomorphic_iff_nonempty.2 ⟨hι.toHomeomorph⟩
  have hrangeT : IsTychonoff (↥(Set.range (liftUnit hT))) :=
    isTychonoff_subspace hTT (Set.range (liftUnit hT))
  calc dim Y = dim (↥(Set.range (liftUnit hT))) := dim_eq_of_homeomorphic hY hrangeT hhom
    _ = dim (↥T) := hdimM

end Engelking

end I7_1_18

section I7_1_19

open Set Topology
namespace Engelking

universe u

/-! Helpers for the circle. A point of `Circle` is a pair `(p 0, p 1)` with `p 0 ^ 2 + p 1 ^ 2 = 1`. -/

private lemma circ_sq (p : Circle) : p.1 0 ^ 2 + p.1 1 ^ 2 = 1 := by
  have h := p.2
  simpa [unitSphere, Fin.sum_univ_two] using h

/-- Rotation of the point `x` by the angle `t`, as a point of the circle. -/
private noncomputable def rotPt (x : Circle) (t : ℝ) : Circle :=
  ⟨![Real.cos t * x.1 0 - Real.sin t * x.1 1, Real.sin t * x.1 0 + Real.cos t * x.1 1], by
    have hx := circ_sq x
    simp [unitSphere, Fin.sum_univ_two]
    linear_combination (x.1 0 ^ 2 + x.1 1 ^ 2) * Real.sin_sq_add_cos_sq t + hx⟩

private lemma rotPt_coe0 (x : Circle) (t : ℝ) :
    (rotPt x t).1 0 = Real.cos t * x.1 0 - Real.sin t * x.1 1 := rfl

private lemma rotPt_coe1 (x : Circle) (t : ℝ) :
    (rotPt x t).1 1 = Real.sin t * x.1 0 + Real.cos t * x.1 1 := rfl

private lemma continuous_rotPt (x : Circle) : Continuous (rotPt x) := by
  unfold rotPt
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  fin_cases i <;> simp <;> fun_prop

private lemma cont_cap (x : Circle) :
    Continuous fun p : Circle => p.1 0 * x.1 0 + p.1 1 * x.1 1 := by
  have h0 : Continuous fun p : Circle => p.1 0 := (continuous_apply 0).comp continuous_subtypeVal
  have h1 : Continuous fun p : Circle => p.1 1 := (continuous_apply 1).comp continuous_subtypeVal
  exact (h0.mul continuous_const).add (h1.mul continuous_const)

private lemma cap_open (x : Circle) (c : ℝ) :
    IsOpen {p : Circle | c < p.1 0 * x.1 0 + p.1 1 * x.1 1} :=
  isOpen_lt continuous_const (cont_cap x)

/-- The frontier of the open cap `{p | c < p · x}` on the circle is the two points
`rotPt x (± arccos c)`. -/
private lemma frontier_cap (x : Circle) {c : ℝ} (hc0 : 0 ≤ c) (hc1 : c < 1) :
    frontier {p : Circle | c < p.1 0 * x.1 0 + p.1 1 * x.1 1} =
      {rotPt x (Real.arccos c), rotPt x (-Real.arccos c)} := by
  have hx := circ_sq x
  have hfc := cont_cap x
  have hUo := cap_open x c
  have hcl : closure {p : Circle | c < p.1 0 * x.1 0 + p.1 1 * x.1 1} ⊆
      {p : Circle | c ≤ p.1 0 * x.1 0 + p.1 1 * x.1 1} :=
    closure_minimal (fun p hp => show c ≤ p.1 0 * x.1 0 + p.1 1 * x.1 1 from le_of_lt hp) (isClosed_le continuous_const hfc)
  set α := Real.arccos c with hα
  have hcos : Real.cos α = c := Real.cos_arccos (by linarith) hc1.le
  have hsin : Real.sin α = Real.sqrt (1 - c ^ 2) := Real.sin_arccos c
  have hαpos : 0 < α := Real.arccos_pos.2 hc1
  have hαle : α ≤ Real.pi := Real.arccos_le_pi c
  have hs2 : Real.sqrt (1 - c ^ 2) ^ 2 = 1 - c ^ 2 := Real.sq_sqrt (by nlinarith)
  have hfrot : ∀ t, (rotPt x t).1 0 * x.1 0 + (rotPt x t).1 1 * x.1 1 = Real.cos t := by
    intro t
    rw [rotPt_coe0, rotPt_coe1]
    linear_combination (Real.cos t) * hx
  have hsub : ∀ t ∈ Ioo (-α) α,
      rotPt x t ∈ {p : Circle | c < p.1 0 * x.1 0 + p.1 1 * x.1 1} := by
    intro t ht
    show c < (rotPt x t).1 0 * x.1 0 + (rotPt x t).1 1 * x.1 1
    rw [hfrot]
    have h1 : |t| < α := abs_lt.2 ht
    have h2 := Real.cos_lt_cos_of_nonneg_of_le_pi (abs_nonneg t) hαle h1
    rw [Real.cos_abs, hcos] at h2
    exact h2
  have hmem : ∀ t ∈ Icc (-α) α,
      rotPt x t ∈ closure {p : Circle | c < p.1 0 * x.1 0 + p.1 1 * x.1 1} := by
    intro t ht
    have ht' : t ∈ closure (Ioo (-α) α) := by
      rw [closure_Ioo (by linarith : -α < α).ne]
      exact ht
    have himg := image_closure_subset_closure_image (continuous_rotPt x) ⟨t, ht', rfl⟩
    exact closure_mono (by rintro _ ⟨s, hs, rfl⟩; exact hsub s hs) himg
  ext p
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
  rw [frontier, hUo.interior_eq]
  constructor
  · rintro ⟨hpcl, hpU⟩
    have hfp : c ≤ p.1 0 * x.1 0 + p.1 1 * x.1 1 := hcl hpcl
    have hfeq : p.1 0 * x.1 0 + p.1 1 * x.1 1 = c := le_antisymm (not_lt.1 hpU) hfp
    have hp := circ_sq p
    have hg : (-p.1 0 * x.1 1 + p.1 1 * x.1 0 - Real.sqrt (1 - c ^ 2)) *
        (-p.1 0 * x.1 1 + p.1 1 * x.1 0 + Real.sqrt (1 - c ^ 2)) = 0 := by
      linear_combination (x.1 0 ^ 2 + x.1 1 ^ 2) * hp + hx
        - (p.1 0 * x.1 0 + p.1 1 * x.1 1 + c) * hfeq - hs2
    rcases mul_eq_zero.1 hg with h | h
    · left
      have hg' : -p.1 0 * x.1 1 + p.1 1 * x.1 0 = Real.sqrt (1 - c ^ 2) := by linarith
      apply Subtype.ext
      funext i
      fin_cases i
      · show p.1 0 = (rotPt x α).1 0
        rw [rotPt_coe0, hcos, hsin]
        linear_combination (-(p.1 0)) * hx + x.1 0 * hfeq - x.1 1 * hg'
      · show p.1 1 = (rotPt x α).1 1
        rw [rotPt_coe1, hcos, hsin]
        linear_combination (-(p.1 1)) * hx + x.1 1 * hfeq + x.1 0 * hg'
    · right
      have hg' : -p.1 0 * x.1 1 + p.1 1 * x.1 0 = -Real.sqrt (1 - c ^ 2) := by linarith
      apply Subtype.ext
      funext i
      fin_cases i
      · show p.1 0 = (rotPt x (-α)).1 0
        rw [rotPt_coe0, Real.cos_neg, Real.sin_neg, hcos, hsin]
        linear_combination (-(p.1 0)) * hx + x.1 0 * hfeq - x.1 1 * hg'
      · show p.1 1 = (rotPt x (-α)).1 1
        rw [rotPt_coe1, Real.cos_neg, Real.sin_neg, hcos, hsin]
        linear_combination (-(p.1 1)) * hx + x.1 1 * hfeq + x.1 0 * hg'
  · rintro (rfl | rfl)
    · refine ⟨hmem α ⟨by linarith, le_rfl⟩, ?_⟩
      intro h
      have h' : c < (rotPt x α).1 0 * x.1 0 + (rotPt x α).1 1 * x.1 1 := h
      rw [hfrot, hcos] at h'
      exact lt_irrefl _ h'
    · refine ⟨hmem (-α) ⟨le_rfl, by linarith⟩, ?_⟩
      intro h
      have h' : c < (rotPt x (-α)).1 0 * x.1 0 + (rotPt x (-α)).1 1 * x.1 1 := h
      rw [hfrot, Real.cos_neg, hcos] at h'
      exact lt_irrefl _ h'

private lemma rotPt_ne (x : Circle) {c : ℝ} (hc0 : 0 ≤ c) (hc1 : c < 1) :
    rotPt x (Real.arccos c) ≠ rotPt x (-Real.arccos c) := by
  have hx := circ_sq x
  have hcos : Real.cos (Real.arccos c) = c := Real.cos_arccos (by linarith) hc1.le
  have hsin : Real.sin (Real.arccos c) = Real.sqrt (1 - c ^ 2) := Real.sin_arccos c
  have hs : 0 < Real.sqrt (1 - c ^ 2) := Real.sqrt_pos.2 (by nlinarith)
  intro h
  have h0 := congrArg (fun q : Circle => q.1 0) h
  have h1 := congrArg (fun q : Circle => q.1 1) h
  simp only [rotPt_coe0, rotPt_coe1, Real.cos_neg, Real.sin_neg, hcos, hsin] at h0 h1
  have e0 : Real.sqrt (1 - c ^ 2) * x.1 1 = 0 := by linarith
  have e1 : Real.sqrt (1 - c ^ 2) * x.1 0 = 0 := by linarith
  have hz : Real.sqrt (1 - c ^ 2) = 0 := by
    linear_combination x.1 0 * e1 + x.1 1 * e0 - (Real.sqrt (1 - c ^ 2)) * hx
  exact hs.ne' hz

theorem circle_exists_nbhd_frontier_twoPoint (x : Circle) (V : Set Circle) (hV : IsNbhd x V) :
    ∃ U : Set Circle, IsNbhd x U ∧ U ⊆ V ∧ ∃ a b : Circle, a ≠ b ∧ frontier U = {a, b} := by
  obtain ⟨hVo, hxV⟩ := hV
  obtain ⟨W, hWo, hWV⟩ := isOpen_induced_iff.1 hVo
  have hxW : x.1 ∈ W := by rw [← hWV] at hxV; exact hxV
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo x.1 hxW
  have hm0 : 0 < min (ε ^ 2 / 4) 1 := lt_min (by positivity) one_pos
  have hmle : min (ε ^ 2 / 4) 1 ≤ ε ^ 2 / 4 := min_le_left _ _
  have hm1 : min (ε ^ 2 / 4) 1 ≤ 1 := min_le_right _ _
  set c : ℝ := 1 - min (ε ^ 2 / 4) 1 with hc
  have hc0 : 0 ≤ c := by linarith
  have hc1 : c < 1 := by linarith
  have hx := circ_sq x
  have hxx : x.1 0 * x.1 0 + x.1 1 * x.1 1 = 1 := by rw [← hx]; ring
  refine ⟨{p : Circle | c < p.1 0 * x.1 0 + p.1 1 * x.1 1}, ⟨cap_open x c, ?_⟩, ?_,
    rotPt x (Real.arccos c), rotPt x (-Real.arccos c), rotPt_ne x hc0 hc1,
    frontier_cap x hc0 hc1⟩
  · show c < x.1 0 * x.1 0 + x.1 1 * x.1 1
    rw [hxx]
    exact hc1
  · intro p hp
    have hp' : c < p.1 0 * x.1 0 + p.1 1 * x.1 1 := hp
    have hpsq := circ_sq p
    have hsum : (p.1 0 - x.1 0) ^ 2 + (p.1 1 - x.1 1) ^ 2 < ε ^ 2 := by
      nlinarith
    have hpW : p.1 ∈ W := by
      refine hball ?_
      rw [Metric.mem_ball, dist_pi_lt_iff hε]
      intro i
      rw [Real.dist_eq]
      fin_cases i
      · show |p.1 0 - x.1 0| < ε
        exact abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg (p.1 1 - x.1 1)]) hε.le
      · show |p.1 1 - x.1 1| < ε
        exact abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg (p.1 0 - x.1 0)]) hε.le
    rw [← hWV]
    exact hpW

/-! Helpers for the real line and the general dimension bounds. -/

private lemma real_frontier_Ioo_nbhd (x : ℝ) (V : Set ℝ) (hV : IsNbhd x V) :
    ∃ U : Set ℝ, IsNbhd x U ∧ U ⊆ V ∧ ∃ a b : ℝ, a ≠ b ∧ frontier U = {a, b} := by
  obtain ⟨hVo, hxV⟩ := hV
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hVo x hxV
  refine ⟨Ioo (x - ε / 2) (x + ε / 2), ⟨isOpen_Ioo, ⟨by linarith, by linarith⟩⟩, ?_,
    x - ε / 2, x + ε / 2, (by linarith : x - ε / 2 < x + ε / 2).ne,
    frontier_Ioo (by linarith)⟩
  intro y hy
  apply hball
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  constructor <;> linarith [hy.1, hy.2]

theorem real_exists_nbhd_frontier_twoPoint (x : ℝ) (V : Set ℝ) (hV : IsNbhd x V) :
    ∃ U : Set ℝ, IsNbhd x U ∧ U ⊆ V ∧ ∃ a b : ℝ, a ≠ b ∧ frontier U = {a, b} :=
  real_frontier_Ioo_nbhd x V hV

/-- A space that is finite and `T1` has level `1` of `IndLEShift`: singletons are clopen. -/
private lemma indLEShift_one_of_finite_t1 (X : Type u) [TopologicalSpace X] [T1Space X] [Finite X] :
    IndLEShift 1 X := by
  intro x V hV
  have hopen : IsOpen ({x} : Set X) := by
    have h := isOpen_compl_iff.2 (Set.toFinite ({x} : Set X)ᶜ).isClosed
    rwa [compl_compl] at h
  have hclopen : IsClopen ({x} : Set X) := ⟨isClosed_singleton, hopen⟩
  refine ⟨{x}, ⟨hopen, rfl⟩, Set.singleton_subset_iff.2 hV.2, ?_⟩
  have hfr : frontier ({x} : Set X) = ∅ := _root_.isClopen_iff_frontier_eq_empty.1 hclopen
  show IsEmpty ↥(frontier ({x} : Set X))
  rw [hfr]
  exact ⟨fun y => y.2⟩

private lemma indLEShift_one_of_frontier_finite {X : Type u} [TopologicalSpace X] [T1Space X]
    (U : Set X) (hU : (frontier U).Finite) : IndLEShift 1 ↥(frontier U) := by
  have : Finite ↥(frontier U) := hU.to_subtype
  exact indLEShift_one_of_finite_t1 ↥(frontier U)

/-- A connected `T1` space with two distinct points has `ind ≥ 1`. -/
private lemma one_le_ind_of_connected {X : Type u} [TopologicalSpace X] [ConnectedSpace X]
    [T1Space X] (x y : X) (hxy : x ≠ y) : ((1 : ℤ) : WithTop ℤ) ≤ ind X := by
  by_contra hlt
  rw [not_le] at hlt
  have hle0 : ind X ≤ (((0 : ℕ) : ℤ) : WithTop ℤ) := by
    have hfin : ind X ≠ ⊤ := ne_top_of_lt hlt
    obtain ⟨n, hn⟩ := WithTop.ne_top_iff_exists.1 hfin
    rw [← hn] at hlt ⊢
    have : n < 1 := WithTop.coe_lt_coe.1 hlt
    rw [Nat.cast_zero]
    exact WithTop.coe_le_coe.2 (by omega)
  have h1 : IndLEShift (0 + 1) X := (ind_le_iff X 0).1 hle0
  obtain ⟨U, hU, hUV, hfr⟩ := h1 x {z | z ≠ y} ⟨isOpen_ne, hxy⟩
  have hE : IsEmpty ↥(frontier U) := hfr
  have hfr0 : frontier U = ∅ := isEmpty_coe_sort.1 hE
  have hUu : U = univ := (_root_.isClopen_iff_frontier_eq_empty.2 hfr0).eq_univ ⟨x, hU.2⟩
  have hyU : y ∈ U := by rw [hUu]; exact mem_univ y
  exact hUV hyU rfl

/-! Connectedness of the circle. -/

private def circE : Circle := ⟨![1, 0], by simp [unitSphere, Fin.sum_univ_two]⟩

private def circW : Circle := ⟨![-1, 0], by simp [unitSphere, Fin.sum_univ_two]⟩

private lemma rotPt_circE_apply0 (t : ℝ) : (rotPt circE t).1 0 = Real.cos t := by
  show Real.cos t * 1 - Real.sin t * 0 = Real.cos t
  ring

private lemma rotPt_circE_apply1 (t : ℝ) : (rotPt circE t).1 1 = Real.sin t := by
  show Real.sin t * 1 + Real.cos t * 0 = Real.sin t
  ring

private lemma rotPt_circE_surj : Function.Surjective (rotPt circE) := by
  intro p
  have hp := circ_sq p
  have h1 : p.1 0 ≤ 1 := by nlinarith [sq_nonneg (p.1 1)]
  have h2 : -1 ≤ p.1 0 := by nlinarith [sq_nonneg (p.1 1)]
  have hcos : Real.cos (Real.arccos (p.1 0)) = p.1 0 := Real.cos_arccos h2 h1
  have hsin : Real.sin (Real.arccos (p.1 0)) = |p.1 1| := by
    rw [Real.sin_arccos, show 1 - p.1 0 ^ 2 = p.1 1 ^ 2 by linarith, Real.sqrt_sq_eq_abs]
  rcases le_total 0 (p.1 1) with hnn | hneg
  · refine ⟨Real.arccos (p.1 0), ?_⟩
    apply Subtype.ext
    funext i
    fin_cases i
    · show (rotPt circE _).1 0 = p.1 0
      rw [rotPt_circE_apply0, hcos]
    · show (rotPt circE _).1 1 = p.1 1
      rw [rotPt_circE_apply1, hsin, abs_of_nonneg hnn]
  · refine ⟨-Real.arccos (p.1 0), ?_⟩
    apply Subtype.ext
    funext i
    fin_cases i
    · show (rotPt circE _).1 0 = p.1 0
      rw [rotPt_circE_apply0, Real.cos_neg, hcos]
    · show (rotPt circE _).1 1 = p.1 1
      rw [rotPt_circE_apply1, Real.sin_neg, hsin, abs_of_nonpos hneg]
      ring

private lemma connectedSpace_circle : ConnectedSpace Circle :=
  Function.Surjective.connectedSpace rotPt_circE_surj (continuous_rotPt circE)

private lemma circE_ne_circW : circE ≠ circW := by
  intro h
  have h0 : (circE : Circle).1 0 = (circW : Circle).1 0 := by rw [h]
  norm_num [circE, circW] at h0

/-! Main results. -/

theorem ind_real_le_one : ind ℝ ≤ ((1 : ℤ) : WithTop ℤ) := by
  have h2 : IndLEShift 2 ℝ := by
    intro x V hV
    obtain ⟨U, hU, hUV, a, b, _, h⟩ := real_exists_nbhd_frontier_twoPoint x V hV
    refine ⟨U, hU, hUV, indLEShift_one_of_frontier_finite U ?_⟩
    rw [h]
    exact (Set.finite_singleton b).insert a
  have := (ind_le_iff ℝ 1).2 h2
  simpa using this

theorem ind_circle_le_one : ind Circle ≤ ((1 : ℤ) : WithTop ℤ) := by
  have h2 : IndLEShift 2 Circle := by
    intro x V hV
    obtain ⟨U, hU, hUV, a, b, _, h⟩ := circle_exists_nbhd_frontier_twoPoint x V hV
    refine ⟨U, hU, hUV, indLEShift_one_of_frontier_finite U ?_⟩
    rw [h]
    exact (Set.finite_singleton b).insert a
  have := (ind_le_iff Circle 1).2 h2
  simpa using this

theorem ind_real_eq_one : ind ℝ = ((1 : ℤ) : WithTop ℤ) :=
  le_antisymm ind_real_le_one (one_le_ind_of_connected (0 : ℝ) 1 (by norm_num))

theorem ind_circle_eq_one : ind Circle = ((1 : ℤ) : WithTop ℤ) := by
  have := connectedSpace_circle
  exact le_antisymm ind_circle_le_one (one_le_ind_of_connected circE circW circE_ne_circW)

theorem ind_unitInterval_eq_one : ind unitInterval = ((1 : ℤ) : WithTop ℤ) := by
  have hle : ind unitInterval ≤ ((1 : ℤ) : WithTop ℤ) :=
    (ind_subspace_le_ind (X := ℝ) (isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩) unitInterval).trans ind_real_le_one
  have hne : (0 : unitInterval) ≠ 1 := by
    intro h
    have h0 := congrArg (fun q : unitInterval => (q : ℝ)) h
    norm_num at h0
  exact le_antisymm hle (one_le_ind_of_connected (0 : unitInterval) 1 hne)

end Engelking

end I7_1_19

section I7_1_20

open Set Topology
namespace Engelking

/-! ## Local constructions for Dowker's spaces `Y ⊂ Y*` (Example 6.2.20)

Everything in this block is specific to 6.2.20, so it is defined here and not in the glossary.
These definitions repeat, word for word, the definitions in `Engelking/Ch6/S6_2/I6_2_20.lean`
(`dowkerRel`, `dowkerClass`, `dowkerRat`, `IsDowkerSequence`, `dowkerS`, `dowkerY`, `dowkerYstar`).
That file is not imported: it imports `I6_2_18`, which declares `BaireSpaceOfWeight` a second time,
so importing it together with `Engelking.Glossary.Ch7` fails. -/

universe u

/-- A level of `levelValue` is never below `-1`. -/
private theorem i7120_neg_one_le_levelValue (P : ℕ → Prop) :
    ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  classical
  unfold levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    have := Int.natCast_nonneg (Nat.find h)
    omega
  · exact le_top

/-- A nonempty normal space whose Brouwer-Čech dimension is not `≤ 0` has `Ind > 0`. -/
private theorem i7120_Ind_pos {X : Type u} [TopologicalSpace X] (hN : IsNormalSpace X)
    (hne : Nonempty X) (hns : ¬ IsStronglyZeroDimensional X) : 0 < Ind X := by
  by_contra hle
  rw [not_lt] at hle
  have hlow : ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := i7120_neg_one_le_levelValue _
  have hne0 : Ind X ≠ ((0 : ℤ) : WithTop ℤ) := fun h0 =>
    hns ((Ind_eq_zero_iff_isStronglyZeroDimensional hN).1 h0)
  have htop : Ind X ≠ ⊤ := fun h => by
    rw [h] at hle
    exact absurd hle (by simp)
  obtain ⟨n, hn⟩ := WithTop.ne_top_iff_exists.1 htop
  rw [← hn] at hle hlow hne0
  have h1 : n ≤ 0 := by exact_mod_cast hle
  have h2 : -1 ≤ n := by exact_mod_cast hlow
  have h3 : n ≠ 0 := by
    rintro rfl
    exact hne0 rfl
  have h4 : n = -1 := by omega
  have hm : Ind X = ((-1 : ℤ) : WithTop ℤ) := by rw [← hn, h4]
  obtain ⟨x⟩ := hne
  exact ((Ind_eq_neg_one_iff X).1 hm).false x

/-- A nonempty Tychonoff space which is not strongly zero-dimensional has `dim > 0`. -/
private theorem i7120_dim_pos {X : Type u} [TopologicalSpace X] (hT : IsTychonoff X)
    (hne : Nonempty X) (hns : ¬ IsStronglyZeroDimensional X) : 0 < dim X := by
  by_contra hle
  rw [not_lt] at hle
  have hlow : ((-1 : ℤ) : WithTop ℤ) ≤ dim X := i7120_neg_one_le_levelValue _
  have hne0 : dim X ≠ ((0 : ℤ) : WithTop ℤ) := fun h0 =>
    hns ((dim_eq_zero_iff_isStronglyZeroDimensional hT).1 h0)
  have htop : dim X ≠ ⊤ := fun h => by
    rw [h] at hle
    exact absurd hle (by simp)
  obtain ⟨n, hn⟩ := WithTop.ne_top_iff_exists.1 htop
  rw [← hn] at hle hlow hne0
  have h1 : n ≤ 0 := by exact_mod_cast hle
  have h2 : -1 ≤ n := by exact_mod_cast hlow
  have h3 : n ≠ 0 := by
    rintro rfl
    exact hne0 rfl
  have h4 : n = -1 := by omega
  have hm : dim X = ((-1 : ℤ) : WithTop ℤ) := by rw [← hn, h4]
  obtain ⟨x⟩ := hne
  exact ((dim_eq_neg_one_iff_isEmpty hT).1 hm).false x

/-- A normal space is Tychonoff. -/
private theorem i7120_isTychonoff_of_normal {X : Type u} [TopologicalSpace X]
    (hN : IsNormalSpace X) : IsTychonoff X := by
  have : T4Space X := isNormalSpace_iff_t4Space.1 hN
  exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- The Stone-Čech compactification of any space is Tychonoff. -/
private theorem i7120_isTychonoff_stoneCech (X : Type u) [TopologicalSpace X] :
    IsTychonoff (StoneCech X) :=
  isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 7.1.20 (construction). The set `T ⊂ βY` obtained by pulling back `Y*` along the
homeomorphism `βY ≃ βY*` of 6.2.20: it contains `Y` and is homeomorphic to `Y*`. -/
private theorem i7120_T_exists (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    ∃ T : Set (StoneCech ↥(dowkerY Q)),
      Set.range (stoneCechUnit : ↥(dowkerY Q) → StoneCech ↥(dowkerY Q)) ⊆ T ∧
      IsNormalSpace ↥T ∧ IsTychonoff ↥T ∧ Homeomorphic ↥T ↥(dowkerYstar Q) := by
  obtain ⟨h, hh⟩ := dowker_stoneCech_Ystar_eq_Y Q hQ
  have hYst : IsTychonoff ↥(dowkerYstar Q) :=
    i7120_isTychonoff_of_normal (dowker_Ystar_normal Q hQ)
  have : T35Space ↥(dowkerYstar Q) := (isTychonoff_iff_t35Space).1 hYst
  set S := Set.range (stoneCechUnit : ↥(dowkerYstar Q) → StoneCech ↥(dowkerYstar Q)) with hSdef
  have hHom : Homeomorphic ↥(h.symm '' S) ↥(dowkerYstar Q) :=
    homeomorphic_iff_nonempty.2 ⟨(h.symm.image S).symm.trans (isEmbedding_stoneCechUnit.toHomeomorph).symm⟩
  have hTN : IsNormalSpace ↥(h.symm '' S) := by
    obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hHom
    have : NormalSpace ↥(dowkerYstar Q) := (isNormalSpace_iff.1 (dowker_Ystar_normal Q hQ)).2
    exact isNormalSpace_iff.2 ⟨inferInstance, e.symm.normalSpace⟩
  have hT : Set.range (stoneCechUnit : ↥(dowkerY Q) → StoneCech ↥(dowkerY Q)) ⊆ h.symm '' S := by
    rintro _ ⟨y, rfl⟩
    refine ⟨stoneCechUnit (dowkerInclYstar Q y), ⟨dowkerInclYstar Q y, rfl⟩, ?_⟩
    rw [← hh y, Homeomorph.symm_apply_apply]
  exact ⟨h.symm '' S, hT, hTN, isTychonoff_subspace (i7120_isTychonoff_stoneCech _) _, hHom⟩

/-- Engelking 7.1.20. The space `Y` of Example 6.2.20 has small inductive dimension `0`
(it is regular and zero-dimensional; this is the known fact quoted at the start of the example). -/
theorem dowker_Y_ind_eq_zero (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    ind ↥(dowkerY Q) = 0 := by
  have hT4 : T4Space ↥(dowkerY Q) := isNormalSpace_iff_t4Space.1 (dowker_Y_normal Q hQ)
  have hreg : IsRegularSpace ↥(dowkerY Q) := isRegularSpace_iff_t3Space.2 inferInstance
  exact (ind_eq_zero_iff_isZeroDimensional hreg).2 (dowker_Y_zeroDimensional Q hQ)

/-- Engelking 7.1.20. The space `Y` of Example 6.2.20 has positive Brouwer-Čech dimension. -/
theorem dowker_Y_zero_lt_Ind (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    0 < Ind ↥(dowkerY Q) := by
  exact i7120_Ind_pos (dowker_Y_normal Q hQ) (dowker_Y_zeroDimensional Q hQ).1
    (dowker_Y_not_stronglyZeroDimensional Q hQ)

/-- Engelking 7.1.20. The space `Y` of Example 6.2.20 has positive Čech-Lebesgue dimension. -/
theorem dowker_Y_zero_lt_dim (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    0 < dim ↥(dowkerY Q) := by
  exact i7120_dim_pos (i7120_isTychonoff_of_normal (dowker_Y_normal Q hQ))
    (dowker_Y_zeroDimensional Q hQ).1 (dowker_Y_not_stronglyZeroDimensional Q hQ)

/-- Engelking 7.1.20. The Brouwer-Čech dimensions of `Y` and `Y*` coincide
(consequence of Corollary 7.1.16 in the book). -/
theorem dowker_Ind_Y_eq_Ind_Ystar (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    Ind ↥(dowkerY Q) = Ind ↥(dowkerYstar Q) := by
  obtain ⟨T, hT, hTN, _, hHom⟩ := i7120_T_exists Q hQ
  exact (Ind_eq_Ind_of_normal_stoneCech_subspace (dowker_Y_normal Q hQ) T hTN hT).trans
    (Ind_eq_of_homeomorphic hHom)

/-- Engelking 7.1.20. The Čech-Lebesgue dimensions of `Y` and `Y*` coincide
(consequence of Corollary 7.1.18 in the book). -/
theorem dowker_dim_Y_eq_dim_Ystar (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    dim ↥(dowkerY Q) = dim ↥(dowkerYstar Q) := by
  obtain ⟨T, hT, _, hTT, hHom⟩ := i7120_T_exists Q hQ
  exact (dim_eq_dim_subspace_stoneCech (i7120_isTychonoff_of_normal (dowker_Y_normal Q hQ)) T hT).trans
    (dim_eq_of_homeomorphic hTT (i7120_isTychonoff_of_normal (dowker_Ystar_normal Q hQ)) hHom)

/-! ## Helpers for `Ind Y* ≤ 1` and `dim Y* ≤ 1` -/

/-- The point `ω₁` of `W`. -/
private noncomputable def i7120_top : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

/-- Every point of an open set of `W` is `0` or has a segment `{y, γ]` inside the set
(same argument as in 6.2.20, where this helper is private). -/
private theorem i7120_W_base_aux (O : Set OrdinalW) (hO : IsOpen O) :
    ∀ γ ∈ O, γ = ordinalWZero ∨ ∃ y : OrdinalW, y < γ ∧ {z : OrdinalW | y < z ∧ z ≤ γ} ⊆ O := by
  have hG : TopologicalSpace.GenerateOpen ordinalWBase O := hO
  clear hO
  induction hG with
  | basic s hs =>
    intro γ hγ
    simp only [ordinalWBase, Set.mem_union, Set.mem_singleton_iff] at hs
    rcases hs with ⟨y, x, _, rfl⟩ | rfl
    · obtain ⟨hyγ, hγx⟩ := hγ
      refine Or.inr ⟨y, hyγ, ?_⟩
      rintro z ⟨hz1, hz2⟩
      exact ⟨hz1, le_trans hz2 hγx⟩
    · rw [Set.mem_singleton_iff] at hγ
      exact Or.inl hγ
  | univ =>
    intro γ _
    by_cases h : γ = ordinalWZero
    · exact Or.inl h
    · have hpos0 : ordinalWZero ≤ γ := (zero_le : (0 : Ordinal.{0}) ≤ γ.1)
      exact Or.inr ⟨ordinalWZero,
        lt_of_le_of_ne hpos0 (fun h' => h (Subtype.ext (congrArg Subtype.val h').symm)),
        Set.subset_univ _⟩
  | inter s t _ _ ih1 ih2 =>
    intro γ hγ
    rcases ih1 γ hγ.1 with h1 | ⟨y1, hy1, hs1⟩
    · exact Or.inl h1
    rcases ih2 γ hγ.2 with h2 | ⟨y2, hy2, hs2⟩
    · exact Or.inl h2
    refine Or.inr ⟨max y1 y2, max_lt hy1 hy2, ?_⟩
    rintro z ⟨hz1, hz2⟩
    exact ⟨hs1 ⟨lt_of_le_of_lt (le_max_left _ _) hz1, hz2⟩,
      hs2 ⟨lt_of_le_of_lt (le_max_right _ _) hz1, hz2⟩⟩
  | sUnion S _ ih =>
    intro γ hγ
    obtain ⟨s, hsS, hγs⟩ := hγ
    rcases ih s hsS γ hγs with h | ⟨y, hy, hsub⟩
    · exact Or.inl h
    · exact Or.inr ⟨y, hy, hsub.trans (Set.subset_sUnion_of_mem hsS)⟩

/-- A neighbourhood of `ω₁` in `W` contains a tail `{w : β < w}` with `β < ω₁`. -/
private theorem i7120_top_nbhd (O : Set OrdinalW) (hO : IsOpen O) (h : i7120_top ∈ O) :
    ∃ β < Ordinal.omega 1, ∀ w : OrdinalW, β < w.1 → w ∈ O := by
  rcases i7120_W_base_aux O hO _ h with h0 | ⟨y, hy, hsub⟩
  · exact absurd (congrArg Subtype.val h0) (Ordinal.omega_pos 1).ne'
  · exact ⟨y.1, hy, fun w hw => hsub ⟨hw, Set.mem_Iic.1 w.2⟩⟩

/-- For `β < ω₁`, the tail `{w : β < w}` is clopen in `W`. -/
private theorem i7120_gt_clopen (β : Ordinal.{0}) (hβ : β < Ordinal.omega 1) :
    IsClopen {w : OrdinalW | β < w.1} := by
  have h := (dowker_Xalpha_clopen β hβ).compl
  convert h using 1
  ext w
  simp only [Set.mem_ofPred_eq, Set.mem_compl_iff, not_le]

/-- Tube around a single point `(ω₁, t)` of an open set of `W × I`. -/
private theorem i7120_tube_pt (O : Set (OrdinalW × unitInterval)) (hO : IsOpen O)
    (t : unitInterval) (ht : (i7120_top, t) ∈ O) :
    ∃ β < Ordinal.omega 1, ∃ ε > 0, ∀ p : OrdinalW × unitInterval,
      β < p.1.1 → dist p.2 t < ε → p ∈ O := by
  obtain ⟨u, v, hu, hv, hau, hbv, huv⟩ := isOpen_prod_iff.1 hO _ _ ht
  obtain ⟨β, hβ, hβu⟩ := i7120_top_nbhd u hu hau
  obtain ⟨ε, hε, hεv⟩ := Metric.isOpen_iff.1 hv t hbv
  exact ⟨β, hβ, ε, hε, fun p h1 h2 => huv ⟨hβu _ h1, hεv (Metric.mem_ball.2 h2)⟩⟩

/-- Tube lemma over a compact set `K ⊆ I`: if `{ω₁} × K ⊆ O`, then a whole tail `{w > β} × K` lies in `O`. -/
private theorem i7120_tube (O : Set (OrdinalW × unitInterval)) (hO : IsOpen O)
    (K : Set unitInterval) (hK : IsCompact K) (hKO : ∀ t ∈ K, (i7120_top, t) ∈ O) :
    ∃ β < Ordinal.omega 1, ∀ p : OrdinalW × unitInterval, β < p.1.1 → p.2 ∈ K → p ∈ O := by
  refine hK.induction_on (p := fun s => ∃ β < Ordinal.omega 1,
    ∀ p : OrdinalW × unitInterval, β < p.1.1 → p.2 ∈ s → p ∈ O) ?_ ?_ ?_ ?_
  · exact ⟨0, Ordinal.omega_pos 1, fun p _ h => by simp at h⟩
  · rintro s t hst ⟨β, hβ, h⟩
    exact ⟨β, hβ, fun p h1 h2 => h p h1 (hst h2)⟩
  · rintro s t ⟨β, hβ, h⟩ ⟨γ, hγ, h'⟩
    refine ⟨max β γ, max_lt hβ hγ, fun p h1 h2 => ?_⟩
    rcases h2 with h2 | h2
    · exact h p (lt_of_le_of_lt (le_max_left _ _) h1) h2
    · exact h' p (lt_of_le_of_lt (le_max_right _ _) h1) h2
  · intro t ht
    obtain ⟨β, hβ, ε, hε, h⟩ := i7120_tube_pt O hO t (hKO t ht)
    exact ⟨Metric.ball t ε, mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds t hε),
      β, hβ, fun p h1 h2 => h p h1 (Metric.mem_ball.1 h2)⟩

/-- Between a compact `K` and an open `L ⊇ K` in `I` there is an open `G` (a finite union of
intervals) with `K ⊆ G`, `cl G ⊆ L` and finite boundary. -/
private theorem i7120_finite_frontier (K L : Set unitInterval) (hK : IsCompact K) (hL : IsOpen L)
    (hKL : K ⊆ L) :
    ∃ G : Set unitInterval, IsOpen G ∧ K ⊆ G ∧ closure G ⊆ L ∧ (frontier G).Finite := by
  refine hK.induction_on (p := fun s => ∃ G : Set unitInterval,
    IsOpen G ∧ s ⊆ G ∧ closure G ⊆ L ∧ (frontier G).Finite) ?_ ?_ ?_ ?_
  · exact ⟨∅, isOpen_empty, subset_rfl, by simp, by simp⟩
  · rintro s t hst ⟨G, h1, h2, h3, h4⟩
    exact ⟨G, h1, hst.trans h2, h3, h4⟩
  · rintro s t ⟨G, h1, h2, h3, h4⟩ ⟨G', h1', h2', h3', h4'⟩
    refine ⟨G ∪ G', h1.union h1', Set.union_subset_union h2 h2', ?_, ?_⟩
    · rw [closure_union]
      exact Set.union_subset h3 h3'
    · refine (h4.union h4').subset ((_root_.frontier_union_subset G G').trans ?_)
      exact Set.union_subset_union Set.inter_subset_left Set.inter_subset_right
  · intro t ht
    obtain ⟨r, hr, hrL⟩ := Metric.nhds_basis_closedBall.mem_iff.1 (hL.mem_nhds (hKL ht))
    refine ⟨Metric.ball t r, mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds t hr),
      Metric.ball t r, Metric.isOpen_ball, subset_rfl,
      Metric.closure_ball_subset_closedBall.trans hrL, ?_⟩
    have hsub : frontier (Metric.ball t r) ⊆
        Subtype.val ⁻¹' ({(t : ℝ) - r, (t : ℝ) + r} : Set ℝ) := by
      intro x hx
      rw [Metric.isOpen_ball.frontier_eq] at hx
      have h1 : dist x t ≤ r := Metric.closure_ball_subset_closedBall hx.1
      have h2 : ¬ dist x t < r := hx.2
      have h3 : dist x t = r := le_antisymm h1 (not_lt.1 h2)
      rw [Subtype.dist_eq, Real.dist_eq] at h3
      simp only [Set.mem_preimage, Set.mem_insert_iff, Set.mem_singleton_iff]
      rcases abs_choice ((x : ℝ) - t) with h | h
      · right
        linarith
      · left
        linarith
    exact ((Set.toFinite _).preimage Subtype.val_injective.injOn).subset hsub

/-- A closed subset of `Y*` lying over finitely many points of `I` has `Ind ≤ 0`
(it is compact and totally disconnected, so clopen sets separate closed sets from open ones). -/
private theorem i7120_finite_slices (Q : Ordinal.{0} → Set unitInterval)
    (F : Set ↥(dowkerYstar Q)) (hF : IsClosed F)
    (E : Set unitInterval) (hE : E.Finite) (hFE : ∀ x ∈ F, x.1.2 ∈ E) :
    IndLargeLEShift 1 ↥F := by
  have : CompactSpace OrdinalW := isCompactSpace_ordinalW.2
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  set Z : Set (OrdinalW × unitInterval) := {p | p.2 ∈ E ∧ p ∈ dowkerYstar Q} with hZdef
  have hZc : IsClosed Z := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro p hp
    by_cases hpE : p.2 ∈ E
    · have hpY : p ∉ dowkerYstar Q := fun h => hp ⟨hpE, h⟩
      have hne : p.1.1 ≠ Ordinal.omega 1 := fun h => hpY (Or.inl h)
      have hlt : p.1.1 < Ordinal.omega 1 := lt_of_le_of_ne (Set.mem_Iic.1 p.1.2) hne
      have hex : ∃ δ, p.1.1 ≤ δ ∧ δ < Ordinal.omega 1 ∧ p.2 ∈ Q δ := by
        by_contra hno
        push Not at hno
        exact hpY (Or.inr ⟨hlt, hno⟩)
      obtain ⟨δ, hδ1, hδ2, hδ3⟩ := hex
      refine ⟨Prod.fst ⁻¹' {w : OrdinalW | w.1 ≤ δ} ∩ Prod.snd ⁻¹' (E \ {p.2})ᶜ, ?_,
        ((dowker_Xalpha_clopen δ hδ2).isOpen.preimage continuous_fst).inter
          ((hE.sdiff).isClosed.isOpen_compl.preimage continuous_snd), hδ1, ?_⟩
      · rintro q ⟨hq1, hq2⟩ ⟨hqE, hqY⟩
        have hq2' : q.2 = p.2 := by
          by_contra hneq
          exact hq2 ⟨hqE, hneq⟩
        have hq1' : q.1.1 ≤ δ := hq1
        rcases hqY with h | ⟨_, hS⟩
        · rw [h] at hq1'
          exact absurd hq1' (not_le.2 hδ2)
        · exact hS δ hq1' hδ2 (hq2' ▸ hδ3)
      · intro h
        exact h.2 rfl
    · refine ⟨Prod.snd ⁻¹' Eᶜ, fun q hq hqZ => hq hqZ.1,
        hE.isClosed.isOpen_compl.preimage continuous_snd, hpE⟩
  have hpre : IsCompact (Subtype.val ⁻¹' Z : Set ↥(dowkerYstar Q)) := by
    rw [Subtype.isCompact_iff, Subtype.image_preimage_coe]
    convert hZc.isCompact using 1
    ext p
    exact ⟨fun h => h.2, fun h => ⟨h.2, h⟩⟩
  have hFk : IsCompact F := hpre.of_isClosed_subset hF (fun x hx => ⟨hFE x hx, x.2⟩)
  have : CompactSpace ↥F := isCompact_iff_compactSpace.1 hFk
  have hπW : Continuous (fun z : ↥F => z.1.1.1) :=
    continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hπ2 : Continuous (fun z : ↥F => z.1.1.2) :=
    continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have : TotallySeparatedSpace ↥F := by
    rw [totallySeparatedSpace_iff_exists_isClopen]
    intro x y hxy
    have hab : x.1.1 ≠ y.1.1 := fun h => hxy (Subtype.ext (Subtype.ext h))
    by_cases h1 : x.1.1.1 = y.1.1.1
    · have h2 : x.1.1.2 ≠ y.1.1.2 := fun h => hab (Prod.ext h1 h)
      refine ⟨(fun z : ↥F => z.1.1.2) ⁻¹' {x.1.1.2}, ⟨isClosed_singleton.preimage hπ2, ?_⟩,
        rfl, fun h => h2 h.symm⟩
      have heq : (fun z : ↥F => z.1.1.2) ⁻¹' {x.1.1.2} =
          ((fun z : ↥F => z.1.1.2) ⁻¹' (E \ {x.1.1.2}))ᶜ := by
        ext z
        simp only [Set.mem_preimage, Set.mem_singleton_iff, Set.mem_compl_iff, Set.mem_sdiff]
        constructor
        · rintro h ⟨_, h'⟩
          exact h' h
        · intro h
          by_contra h'
          exact h ⟨hFE z.1 z.2, h'⟩
      rw [heq]
      exact ((hE.sdiff).isClosed.preimage hπ2).isOpen_compl
    · rcases lt_or_gt_of_ne h1 with hlt | hlt
      · have hlt' : x.1.1.1.1 < y.1.1.1.1 := hlt
        have hω : x.1.1.1.1 < Ordinal.omega 1 := lt_of_lt_of_le hlt' (Set.mem_Iic.1 y.1.1.1.2)
        refine ⟨(fun z : ↥F => z.1.1.1) ⁻¹' {w : OrdinalW | w.1 ≤ x.1.1.1.1},
          (dowker_Xalpha_clopen _ hω).preimage hπW, ?_, ?_⟩
        · show x.1.1.1.1 ≤ x.1.1.1.1
          exact le_rfl
        · show ¬ (y.1.1.1.1 ≤ x.1.1.1.1)
          exact not_le.2 hlt'
      · have hlt' : y.1.1.1.1 < x.1.1.1.1 := hlt
        have hω : y.1.1.1.1 < Ordinal.omega 1 := lt_of_lt_of_le hlt' (Set.mem_Iic.1 x.1.1.1.2)
        refine ⟨((fun z : ↥F => z.1.1.1) ⁻¹' {w : OrdinalW | w.1 ≤ y.1.1.1.1})ᶜ,
          ((dowker_Xalpha_clopen _ hω).preimage hπW).compl, ?_, ?_⟩
        · show ¬ (x.1.1.1.1 ≤ y.1.1.1.1)
          exact not_le.2 hlt'
        · show ¬ ¬ (y.1.1.1.1 ≤ y.1.1.1.1)
          exact not_not.2 le_rfl
  intro A V hA hV hAV
  obtain ⟨U, hU, hAU, hUV⟩ : ∃ U : Set ↥F, IsClopen U ∧ A ⊆ U ∧ U ⊆ V := by
    refine hA.isCompact.induction_on
      (p := fun s => ∃ U : Set ↥F, IsClopen U ∧ s ⊆ U ∧ U ⊆ V) ?_ ?_ ?_ ?_
    · exact ⟨∅, isClopen_empty, subset_rfl, Set.empty_subset _⟩
    · rintro s t hst ⟨U, h1, h2, h3⟩
      exact ⟨U, h1, hst.trans h2, h3⟩
    · rintro s t ⟨U, h1, h2, h3⟩ ⟨U', h1', h2', h3'⟩
      exact ⟨U ∪ U', h1.union h1', Set.union_subset_union h2 h2', Set.union_subset h3 h3'⟩
    · intro x hx
      obtain ⟨C, hC, hxC, hCV⟩ := exists_isClopen_mem_of_isOpen hV (hAV hx)
      exact ⟨C, mem_nhdsWithin_of_mem_nhds (hC.isOpen.mem_nhds hxC), C, hC, subset_rfl, hCV⟩
  refine ⟨U, hU.isOpen, hAU, hUV, ?_⟩
  show IsEmpty ↥(frontier U)
  rw [_root_.isClopen_iff_frontier_eq_empty.1 hU]
  exact ⟨fun z => z.2⟩

/-- The inclusion `Y_α → Y*`. -/
private def i7120_e (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0})
    (y : ↥(dowkerYalpha Q α)) : ↥(dowkerYstar Q) :=
  ⟨y.1, Or.inr y.2.1⟩

private theorem i7120_e_continuous (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0}) :
    Continuous (i7120_e Q α) :=
  continuous_subtypeVal.subtype_mk _

/-- The image of `Y_α ∩ S` in `Y*` is `{x ∈ Y* : x ∈ S, x ≤ α}`. -/
private theorem i7120_e_image (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0})
    (hα : α < Ordinal.omega 1) (S : Set (OrdinalW × unitInterval)) :
    i7120_e Q α '' (Subtype.val ⁻¹' S) = {x : ↥(dowkerYstar Q) | x.1 ∈ S ∧ x.1.1.1 ≤ α} := by
  ext x
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact ⟨hy, y.2.2⟩
  · rintro ⟨hxS, hxα⟩
    have hxY : x.1 ∈ dowkerY Q := by
      rcases x.2 with h | h
      · have h' : x.1.1.1 = Ordinal.omega 1 := h
        rw [h'] at hxα
        exact absurd hxα (not_le.2 hα)
      · exact h
    exact ⟨⟨x.1, hxY, hxα⟩, hxS, rfl⟩

/-- Images of open sets of `Y_α` are open in `Y*`. -/
private theorem i7120_e_open (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0})
    (hα : α < Ordinal.omega 1) (U : Set ↥(dowkerYalpha Q α)) (hU : IsOpen U) :
    IsOpen (i7120_e Q α '' U) := by
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
  rw [i7120_e_image Q α hα]
  exact (hO.preimage continuous_subtypeVal).inter
    ((dowker_Xalpha_clopen α hα).isOpen.preimage (continuous_fst.comp continuous_subtypeVal))

/-- Images of closed sets of `Y_α` are closed in `Y*`. -/
private theorem i7120_e_closed (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0})
    (hα : α < Ordinal.omega 1) (U : Set ↥(dowkerYalpha Q α)) (hU : IsClosed U) :
    IsClosed (i7120_e Q α '' U) := by
  obtain ⟨C, hC, rfl⟩ := isClosed_induced_iff.1 hU
  rw [i7120_e_image Q α hα]
  exact (hC.preimage continuous_subtypeVal).inter
    ((dowker_Xalpha_clopen α hα).isClosed.preimage (continuous_fst.comp continuous_subtypeVal))

/-- Every point of `Y*` lying at a level `≤ α` comes from `Y_α`. -/
private theorem i7120_e_surj (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0})
    (hα : α < Ordinal.omega 1) (x : ↥(dowkerYstar Q)) (hx : x.1.1.1 ≤ α) :
    ∃ y, i7120_e Q α y = x := by
  have hmem : x ∈ i7120_e Q α '' (Subtype.val ⁻¹' (Set.univ : Set (OrdinalW × unitInterval))) := by
    rw [i7120_e_image Q α hα]
    exact ⟨trivial, hx⟩
  obtain ⟨y, _, hy⟩ := hmem
  exact ⟨y, hy⟩

/-- `Y_α` is a Lindelöf space: a countable union of copies of subsets of `I`. -/
private theorem i7120_Yalpha_lindelof (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) : IsLindelofSpace ↥(dowkerYalpha Q α) := by
  have := dowker_Yalpha_metrizable Q hQ α hα
  rw [isLindelofSpace_iff_mathlib]
  refine ⟨inferInstance, ?_⟩
  rw [← isLindelof_iff_lindelofSpace]
  have hlim : Order.IsSuccLimit (Ordinal.omega 1) := by
    rw [← Cardinal.ord_aleph]
    exact Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph 1)
  have hIic : (Set.Iic α).Countable :=
    Set.Countable.mono (fun o ho => show o < Order.succ α from Order.lt_succ_of_le ho)
      (Cardinal.countable_Iio_of_lt_omega_one (hlim.succ_lt hα))
  have hW : {w : OrdinalW | w.1 ≤ α}.Countable :=
    hIic.preimage (f := fun w : OrdinalW => w.1) Subtype.val_injective
  have heq : dowkerYalpha Q α =
      ⋃ γ ∈ {w : OrdinalW | w.1 ≤ α}, (fun t : unitInterval => (γ, t)) '' dowkerS Q γ.1 := by
    ext p
    simp only [Set.mem_iUnion, Set.mem_image, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨⟨_, hS⟩, hle⟩
      exact ⟨p.1, hle, p.2, hS, rfl⟩
    · rintro ⟨γ, hγ, t, ht, rfl⟩
      exact ⟨⟨lt_of_le_of_lt hγ hα, ht⟩, hγ⟩
  rw [heq]
  exact hW.isLindelof_biUnion fun γ _ =>
    (HereditarilyLindelofSpace.isLindelof _).image (continuous_const.prodMk continuous_id)

/-- `Ind Y_α = 0`: `Y_α` is Lindelöf and zero-dimensional (Theorems 3.8.1 and 7.1.11). -/
private theorem i7120_Yalpha_Ind (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    Ind ↥(dowkerYalpha Q α) = ((0 : ℤ) : WithTop ℤ) := by
  have hL := i7120_Yalpha_lindelof Q hQ α hα
  have hind : ind ↥(dowkerYalpha Q α) = ((0 : ℤ) : WithTop ℤ) :=
    (ind_eq_zero_iff_isZeroDimensional hL.1).2 (dowker_Yalpha_zeroDimensional Q hQ α hα)
  exact (isLindelofSpace_ind_eq_zero_iff_Ind_eq_zero hL).1 hind

/-- The set `H` of the book: a clopen subset of `Y*` inside `V` and containing `A ∩ Y_α`. -/
private theorem i7120_H (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) (A V : Set ↥(dowkerYstar Q))
    (hA : IsClosed A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ H : Set ↥(dowkerYstar Q), IsClopen H ∧ (∀ x ∈ A, x.1.1.1 ≤ α → x ∈ H) ∧ H ⊆ V := by
  have hlev : IndLargeLEShift (0 + 1) ↥(dowkerYalpha Q α) :=
    (Ind_le_iff _ 0).1 (by rw [i7120_Yalpha_Ind Q hQ α hα]; simp)
  have he := i7120_e_continuous Q α
  obtain ⟨U', hU', hAU', hU'V, hfr⟩ :=
    hlev _ _ (hA.preimage he) (hV.preimage he) (Set.preimage_mono hAV)
  have hfr' : IsEmpty ↥(frontier U') := hfr
  have hU'c : IsClopen U' := _root_.isClopen_iff_frontier_eq_empty.2 (isEmpty_coe_sort.1 hfr')
  refine ⟨i7120_e Q α '' U', ⟨i7120_e_closed Q α hα _ hU'c.1, i7120_e_open Q α hα _ hU'c.2⟩,
    ?_, ?_⟩
  · intro x hx hxα
    obtain ⟨y, rfl⟩ := i7120_e_surj Q α hα x hxα
    exact ⟨y, hAU' hx, rfl⟩
  · rintro _ ⟨y, hy, rfl⟩
    exact hU'V hy

/-- Three distinct integers cannot all lie within `1/r` of `t` after scaling by `1/r`. -/
private theorem i7120_three (r : ℝ) (hr : 0 < r) (t : ℝ) (a b c : ℕ)
    (ha : |t - a / r| < 1 / r) (hb : |t - b / r| < 1 / r) (hc : |t - c / r| < 1 / r)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : False := by
  have hr0 : r ≠ 0 := hr.ne'
  have key : ∀ m : ℕ, |t - m / r| < 1 / r → t * r - 1 < m ∧ (m : ℝ) < t * r + 1 := by
    intro m hm
    rw [abs_lt] at hm
    obtain ⟨h1, h2⟩ := hm
    have e1 : (t - m / r) * r = t * r - m := by field_simp
    have e2 : (1 / r) * r = 1 := by field_simp
    have e3 : (-(1 / r)) * r = -1 := by field_simp
    have k1 := mul_lt_mul_of_pos_right h1 hr
    have k2 := mul_lt_mul_of_pos_right h2 hr
    rw [e1, e3] at k1
    rw [e1, e2] at k2
    constructor <;> linarith
  obtain ⟨a1, a2⟩ := key a ha
  obtain ⟨b1, b2⟩ := key b hb
  obtain ⟨c1, c2⟩ := key c hc
  have p1 : a < b + 2 := by exact_mod_cast (show (a : ℝ) < ((b + 2 : ℕ) : ℝ) by push_cast; linarith)
  have p2 : b < a + 2 := by exact_mod_cast (show (b : ℝ) < ((a + 2 : ℕ) : ℝ) by push_cast; linarith)
  have p3 : a < c + 2 := by exact_mod_cast (show (a : ℝ) < ((c + 2 : ℕ) : ℝ) by push_cast; linarith)
  have p4 : c < a + 2 := by exact_mod_cast (show (c : ℝ) < ((a + 2 : ℕ) : ℝ) by push_cast; linarith)
  have p5 : b < c + 2 := by exact_mod_cast (show (b : ℝ) < ((c + 2 : ℕ) : ℝ) by push_cast; linarith)
  have p6 : c < b + 2 := by exact_mod_cast (show (c : ℝ) < ((b + 2 : ℕ) : ℝ) by push_cast; linarith)
  omega

/-- A value in `(0, 1]` of `WithTop ℤ` is `1`. -/
private theorem i7120_eq_one {x : WithTop ℤ} (h0 : 0 < x) (h1 : x ≤ ((1 : ℤ) : WithTop ℤ)) :
    x = ((1 : ℤ) : WithTop ℤ) := by
  induction x using WithTop.recTopCoe with
  | top => exact absurd h1 (not_le.2 (WithTop.coe_lt_top _))
  | coe n =>
    have a : 0 < n := by exact_mod_cast h0
    have b : n ≤ 1 := by exact_mod_cast h1
    have : n = 1 := by omega
    rw [this]

/-- A connected `T₁` space with two distinct points has `ind ≥ 1` (as in 7.1.19). -/
private theorem i7120_one_le_ind_of_connected {X : Type u} [TopologicalSpace X] [ConnectedSpace X]
    [T1Space X] (x y : X) (hxy : x ≠ y) : ((1 : ℤ) : WithTop ℤ) ≤ ind X := by
  by_contra hlt
  rw [not_le] at hlt
  have hle0 : ind X ≤ (((0 : ℕ) : ℤ) : WithTop ℤ) := by
    have hfin : ind X ≠ ⊤ := ne_top_of_lt hlt
    obtain ⟨n, hn⟩ := WithTop.ne_top_iff_exists.1 hfin
    rw [← hn] at hlt ⊢
    have : n < 1 := WithTop.coe_lt_coe.1 hlt
    rw [Nat.cast_zero]
    exact WithTop.coe_le_coe.2 (by omega)
  have h1 : IndLEShift (0 + 1) X := (ind_le_iff X 0).1 hle0
  obtain ⟨U, hU, hUV, hfr⟩ := h1 x {z | z ≠ y} ⟨isOpen_ne, hxy⟩
  have hE : IsEmpty ↥(frontier U) := hfr
  have hfr0 : frontier U = ∅ := isEmpty_coe_sort.1 hE
  have hUu : U = univ := (_root_.isClopen_iff_frontier_eq_empty.2 hfr0).eq_univ ⟨x, hU.2⟩
  have hyU : y ∈ U := by rw [hUu]; exact mem_univ y
  exact hUV hyU rfl

/-- Engelking 7.1.20. The Brouwer-Čech dimension of the space `Y*` of Example 6.2.20 is at most `1`. -/
theorem dowker_Ystar_Ind_le_one (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    Ind ↥(dowkerYstar Q) ≤ ((1 : ℤ) : WithTop ℤ) := by
  show Ind ↥(dowkerYstar Q) ≤ (((1 : ℕ) : ℤ) : WithTop ℤ)
  rw [Ind_le_iff]
  intro A V hA hV hAV
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hV
  obtain ⟨C, hC, rfl⟩ := isClosed_induced_iff.1 hA
  have hmk : Continuous (fun t : unitInterval => (i7120_top, t)) :=
    continuous_const.prodMk continuous_id
  -- the traces of `A` and `V` on `{ω₁} × I`
  set K : Set unitInterval := {t | (i7120_top, t) ∈ C} with hKdef
  set L : Set unitInterval := {t | (i7120_top, t) ∈ O} with hLdef
  have hKc : IsClosed K := hC.preimage hmk
  have hLo : IsOpen L := hO.preimage hmk
  have hKL : K ⊆ L := by
    intro t ht
    have hx : (⟨(i7120_top, t), Or.inl rfl⟩ : ↥(dowkerYstar Q)) ∈ Subtype.val ⁻¹' C := ht
    exact hAV hx
  obtain ⟨G, hGo, hKG, hGL, hGfin⟩ := i7120_finite_frontier K L hKc.isCompact hLo hKL
  -- the tails over `cl G` lie in `V`, the tails over `I ∖ G` miss `A`
  obtain ⟨β1, hβ1, h1⟩ := i7120_tube O hO (closure G) isClosed_closure.isCompact
    (fun t ht => hGL ht)
  obtain ⟨β2, hβ2, h2⟩ := i7120_tube Cᶜ hC.isOpen_compl Gᶜ hGo.isClosed_compl.isCompact
    (fun t ht htC => ht (hKG htC))
  set α := max β1 β2 with hαdef
  have hα : α < Ordinal.omega 1 := max_lt hβ1 hβ2
  obtain ⟨H, hH, hAH, hHV⟩ := i7120_H Q hQ α hα _ _ hA hV hAV
  set T : Set ↥(dowkerYstar Q) := (fun x : ↥(dowkerYstar Q) => x.1.1) ⁻¹' {w | α < w.1} ∩
    (fun x : ↥(dowkerYstar Q) => x.1.2) ⁻¹' G with hTdef
  have hπ1 : Continuous (fun x : ↥(dowkerYstar Q) => x.1.1) :=
    continuous_fst.comp continuous_subtypeVal
  have hπ2 : Continuous (fun x : ↥(dowkerYstar Q) => x.1.2) :=
    continuous_snd.comp continuous_subtypeVal
  have hTo : IsOpen T := ((i7120_gt_clopen α hα).isOpen.preimage hπ1).inter (hGo.preimage hπ2)
  refine ⟨H ∪ T, hH.isOpen.union hTo, ?_, ?_, ?_⟩
  · intro x hx
    by_cases hxα : x.1.1.1 ≤ α
    · exact Or.inl (hAH x hx hxα)
    · refine Or.inr ⟨not_le.1 hxα, ?_⟩
      by_contra hxG
      have : x.1 ∈ Cᶜ := h2 x.1 (lt_of_le_of_lt (le_max_right _ _) (not_le.1 hxα)) hxG
      exact this hx
  · rintro x (hx | ⟨hx1, hx2⟩)
    · exact hHV hx
    · exact h1 x.1 (lt_of_le_of_lt (le_max_left _ _) hx1) (subset_closure hx2)
  · refine i7120_finite_slices Q _ isClosed_frontier _ hGfin ?_
    intro x hx
    have hx' : x ∈ frontier T := by
      have h := (_root_.frontier_union_subset H T) hx
      rw [_root_.isClopen_iff_frontier_eq_empty.1 hH] at h
      rcases h with ⟨h, _⟩ | ⟨_, h⟩
      · exact absurd h (Set.notMem_empty _)
      · exact h
    rw [hTo.frontier_eq] at hx'
    obtain ⟨hxc, hxT⟩ := hx'
    have hcl : closure T ⊆ (fun x : ↥(dowkerYstar Q) => x.1.1) ⁻¹' {w | α < w.1} ∩
        (fun x : ↥(dowkerYstar Q) => x.1.2) ⁻¹' closure G :=
      closure_minimal (Set.inter_subset_inter subset_rfl (Set.preimage_mono subset_closure))
        (((i7120_gt_clopen α hα).isClosed.preimage hπ1).inter (isClosed_closure.preimage hπ2))
    obtain ⟨hxa, hxg⟩ := hcl hxc
    rw [hGo.frontier_eq]
    exact ⟨hxg, fun hxG => hxT ⟨hxa, hxG⟩⟩

/-- Engelking 7.1.20. The Brouwer-Čech dimension of the space `Y*` of Example 6.2.20 equals `1`
(the closing display of the example, which combines `Ind Y* ≤ 1` with `Ind Y = Ind Y*` and `Ind Y > 0`). -/
theorem dowker_Ystar_Ind_eq_one (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    Ind ↥(dowkerYstar Q) = ((1 : ℤ) : WithTop ℤ) := by
  have hpos : 0 < Ind ↥(dowkerYstar Q) := by
    rw [← dowker_Ind_Y_eq_Ind_Ystar Q hQ]
    exact dowker_Y_zero_lt_Ind Q hQ
  exact i7120_eq_one hpos (dowker_Ystar_Ind_le_one Q hQ)

/-- Engelking 7.1.20. The small inductive dimension of `Y*` equals `1`, using `Ind Y* ≤ 1`
together with the basic comparison results 7.1.1 and 7.1.2. -/
theorem dowker_Ystar_ind_eq_one (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    ind ↥(dowkerYstar Q) = ((1 : ℤ) : WithTop ℤ) := by
  have hN := dowker_Ystar_normal Q hQ
  have hT4 : T4Space ↥(dowkerYstar Q) := isNormalSpace_iff_t4Space.1 hN
  have hreg : IsRegularSpace ↥(dowkerYstar Q) := isRegularSpace_iff_t3Space.2 inferInstance
  apply le_antisymm ((ind_le_Ind_of_isNormalSpace hN).trans (dowker_Ystar_Ind_le_one Q hQ))
  -- the copy `{ω₁} × I` of the interval sits inside `Y*`
  let f : unitInterval → ↥(dowkerYstar Q) := fun t => ⟨(i7120_top, t), Or.inl rfl⟩
  have hf : Continuous f := (continuous_const.prodMk continuous_id).subtype_mk _
  have : ConnectedSpace ↥(Set.range f) := isConnected_iff_connectedSpace.1 (isConnected_range hf)
  have hne : (⟨f 0, 0, rfl⟩ : ↥(Set.range f)) ≠ ⟨f 1, 1, rfl⟩ := by
    intro h
    have := congrArg (fun z : ↥(Set.range f) => ((z.1.1.2 : unitInterval) : ℝ)) h
    simp [f] at this
  exact (i7120_one_le_ind_of_connected _ _ hne).trans (ind_subspace_le_ind hreg _)

/-- Engelking 7.1.20. The Čech-Lebesgue dimension of `Y*` is at most `1` (the book notes this
also follows from Theorem 7.2.8). -/
theorem dowker_Ystar_dim_le_one (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    dim ↥(dowkerYstar Q) ≤ ((1 : ℤ) : WithTop ℤ) := by
  refine ((tfae_dim_le_of_isNormalSpace (dowker_Ystar_normal Q hQ) 1 (by norm_num)).out 1 3).2 ?_
  intro k U hU
  choose O hO hOU using fun i => isOpen_induced_iff.1 (hU.2 i)
  have hmk : Continuous (fun t : unitInterval => (i7120_top, t)) :=
    continuous_const.prodMk continuous_id
  -- the traces of the cover on `{ω₁} × I`, and a Lebesgue number for them
  have hLc : (Set.univ : Set unitInterval) ⊆ ⋃ i, {t | (i7120_top, t) ∈ O i} := by
    intro t _
    have hx : (⟨(i7120_top, t), Or.inl rfl⟩ : ↥(dowkerYstar Q)) ∈ ⋃ i, U i := by
      rw [hU.1]; trivial
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hx
    rw [← hOU i] at hi
    exact Set.mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨δ, hδ, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun i => (hO i).preimage hmk) hLc
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  set r : ℝ := (n : ℝ) + 1 with hrdef
  have hr : 0 < r := by positivity
  -- the centres `j / r` of the intervals, `j ≤ n + 1`
  let c : Fin (n + 2) → unitInterval := fun j =>
    ⟨((j : ℕ) : ℝ) / r, div_nonneg (Nat.cast_nonneg _) hr.le,
      (div_le_one hr).2 (by
        have := j.2
        have h' : ((j : ℕ) : ℝ) ≤ ((n + 1 : ℕ) : ℝ) := by exact_mod_cast (by omega)
        rw [hrdef]; push_cast at h'; exact h')⟩
  have hcval : ∀ j, ((c j : unitInterval) : ℝ) = ((j : ℕ) : ℝ) / r := fun j => rfl
  choose ii hii using fun j => hleb (c j) (Set.mem_univ _)
  have hK : ∀ j, ∀ t ∈ Metric.closedBall (c j) (1 / r), (i7120_top, t) ∈ O (ii j) := by
    intro j t ht
    exact hii j (Metric.mem_ball.2 (lt_of_le_of_lt (Metric.mem_closedBall.1 ht) hn))
  choose β hβ hβO using fun j =>
    i7120_tube (O (ii j)) (hO (ii j)) _ Metric.isClosed_closedBall.isCompact (hK j)
  set α := Finset.univ.sup β with hαdef
  have hα : α < Ordinal.omega 1 :=
    (Finset.sup_lt_iff (by rw [Ordinal.bot_eq_zero]; exact Ordinal.omega_pos 1)).2
      (fun j _ => hβ j)
  have hβα : ∀ j, β j ≤ α := fun j => Finset.le_sup (Finset.mem_univ j)
  -- the part `Y_α`: a disjoint open shrinking of the restricted cover
  have hL := i7120_Yalpha_lindelof Q hQ α hα
  have hind : ind ↥(dowkerYalpha Q α) = ((0 : ℤ) : WithTop ℤ) :=
    (ind_eq_zero_iff_isZeroDimensional hL.1).2 (dowker_Yalpha_zeroDimensional Q hQ α hα)
  have hdim0 : dim ↥(dowkerYalpha Q α) ≤ ((0 : ℤ) : WithTop ℤ) :=
    le_of_eq ((isLindelofSpace_ind_eq_zero_iff_dim_eq_zero hL).1 hind)
  have he := i7120_e_continuous Q α
  have htf := (tfae_dim_le_of_isNormalSpace (dowker_Yalpha_normal Q hQ α hα) (0 : ℤ)
    (by norm_num)).out 1 3
  obtain ⟨V', hV's, hV'o, hV'ord⟩ := htf.1 hdim0 k (fun i => i7120_e Q α ⁻¹' U i)
      ⟨by
        show ⋃ i, i7120_e Q α ⁻¹' U i = Set.univ
        rw [← Set.preimage_iUnion, hU.1, Set.preimage_univ],
       fun i => (hU.2 i).preimage he⟩
  -- the tubes over the intervals
  have hπ1 : Continuous (fun x : ↥(dowkerYstar Q) => x.1.1) :=
    continuous_fst.comp continuous_subtypeVal
  have hπ2 : Continuous (fun x : ↥(dowkerYstar Q) => x.1.2) :=
    continuous_snd.comp continuous_subtypeVal
  let T : Fin k → Set ↥(dowkerYstar Q) := fun i =>
    (fun x : ↥(dowkerYstar Q) => x.1.1) ⁻¹' {w | α < w.1} ∩
      ⋃ j, ⋃ (_ : ii j = i), (fun x : ↥(dowkerYstar Q) => x.1.2) ⁻¹' Metric.ball (c j) (1 / r)
  have hTo : ∀ i, IsOpen (T i) := fun i =>
    ((i7120_gt_clopen α hα).isOpen.preimage hπ1).inter
      (isOpen_iUnion fun j => isOpen_iUnion fun _ => Metric.isOpen_ball.preimage hπ2)
  have hT : ∀ i x, x ∈ T i → α < x.1.1.1 ∧ ∃ j, ii j = i ∧ x.1.2 ∈ Metric.ball (c j) (1 / r) := by
    intro i x hx
    obtain ⟨h1, h2⟩ := hx
    obtain ⟨j, hj⟩ := Set.mem_iUnion.1 h2
    obtain ⟨hji, hxj⟩ := Set.mem_iUnion.1 hj
    exact ⟨h1, j, hji, hxj⟩
  have heα : ∀ y, (i7120_e Q α y).1.1.1 ≤ α := fun y => y.2.2
  refine ⟨fun i => i7120_e Q α '' V' i ∪ T i, ⟨?_, ?_⟩, ?_, ?_⟩
  · -- cover
    apply Set.eq_univ_of_forall
    intro x
    by_cases hxα : x.1.1.1 ≤ α
    · obtain ⟨y, rfl⟩ := i7120_e_surj Q α hα x hxα
      have hy : y ∈ ⋃ i, V' i := by rw [hV's.1]; trivial
      obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hy
      exact Set.mem_iUnion.2 ⟨i, Or.inl ⟨y, hi, rfl⟩⟩
    · set t : ℝ := ((x.1.2 : unitInterval) : ℝ) with htdef
      have ht0 : 0 ≤ t := x.1.2.2.1
      have ht1 : t ≤ 1 := x.1.2.2.2
      have hs0 : 0 ≤ t * r := mul_nonneg ht0 hr.le
      have hjle : ⌊t * r⌋₊ < n + 2 := by
        rw [Nat.floor_lt hs0]
        push_cast
        nlinarith
      set j0 : Fin (n + 2) := ⟨⌊t * r⌋₊, hjle⟩
      have hfl1 : ((⌊t * r⌋₊ : ℕ) : ℝ) ≤ t * r := Nat.floor_le hs0
      have hfl2 : t * r < ((⌊t * r⌋₊ : ℕ) : ℝ) + 1 := Nat.lt_floor_add_one _
      have hmem : x.1.2 ∈ Metric.ball (c j0) (1 / r) := by
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hcval]
        rw [lt_div_iff₀ hr]
        have e1 : |t - ((j0 : ℕ) : ℝ) / r| * r = |t * r - ((j0 : ℕ) : ℝ)| := by
          rw [← abs_of_pos hr, ← abs_mul, abs_of_pos hr]
          congr 1
          field_simp
        rw [e1, abs_lt]
        show -1 < t * r - ((⌊t * r⌋₊ : ℕ) : ℝ) ∧ t * r - ((⌊t * r⌋₊ : ℕ) : ℝ) < 1
        constructor <;> linarith
      exact Set.mem_iUnion.2 ⟨ii j0, Or.inr ⟨not_le.1 hxα,
        Set.mem_iUnion.2 ⟨j0, Set.mem_iUnion.2 ⟨rfl, hmem⟩⟩⟩⟩
  · -- shrinking
    intro i
    rintro x (⟨y, hy, rfl⟩ | hx)
    · exact hV's.2 i hy
    · obtain ⟨hx1, j, hji, hxj⟩ := hT i x hx
      subst hji
      rw [← hOU (ii j)]
      exact hβO j x.1 (lt_of_le_of_lt (hβα j) hx1) (Metric.ball_subset_closedBall hxj)
  · intro i
    exact (i7120_e_open Q α hα _ (hV'o i)).union (hTo i)
  · -- order `≤ 1`
    intro F hF
    by_contra hne
    obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.1 hne
    obtain ⟨a, b, d, ha, hb, hd, hab, had, hbd⟩ :=
      Finset.two_lt_card_iff.1 (by omega : 2 < F.card)
    have hxa := Set.mem_iInter₂.1 hx a ha
    have hxb := Set.mem_iInter₂.1 hx b hb
    have hxd := Set.mem_iInter₂.1 hx d hd
    by_cases hxα : x.1.1.1 ≤ α
    · have get : ∀ s, x ∈ i7120_e Q α '' V' s ∪ T s → ∃ y, y ∈ V' s ∧ i7120_e Q α y = x := by
        intro s hs
        rcases hs with ⟨y, hy, hyx⟩ | hs
        · exact ⟨y, hy, hyx⟩
        · exact absurd (hT s x hs).1 (not_lt.2 hxα)
      obtain ⟨ya, hya, hyax⟩ := get a hxa
      obtain ⟨yb, hyb, hybx⟩ := get b hxb
      have hyab : ya = yb := by
        apply Subtype.ext
        have := congrArg Subtype.val (hyax.trans hybx.symm)
        exact this
      subst hyab
      have h0 := hV'ord {a, b} (by rw [Finset.card_pair hab]; norm_num)
      have hmem : ya ∈ ⋂ s ∈ ({a, b} : Finset (Fin k)), V' s := by
        refine Set.mem_iInter₂.2 fun s hs => ?_
        rcases Finset.mem_insert.1 hs with rfl | hs
        · exact hya
        · rw [Finset.mem_singleton.1 hs]; exact hyb
      rw [h0] at hmem
      exact hmem
    · have get : ∀ s, x ∈ i7120_e Q α '' V' s ∪ T s →
          ∃ j, ii j = s ∧ x.1.2 ∈ Metric.ball (c j) (1 / r) := by
        intro s hs
        rcases hs with ⟨y, _, hyx⟩ | hs
        · exact absurd (hyx ▸ heα y) hxα
        · exact (hT s x hs).2
      obtain ⟨ja, hja, hxja⟩ := get a hxa
      obtain ⟨jb, hjb, hxjb⟩ := get b hxb
      obtain ⟨jd, hjd, hxjd⟩ := get d hxd
      have hball : ∀ j, x.1.2 ∈ Metric.ball (c j) (1 / r) →
          |((x.1.2 : unitInterval) : ℝ) - ((j : ℕ) : ℝ) / r| < 1 / r := by
        intro j hj
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hcval] at hj
        exact hj
      refine i7120_three r hr _ ja jb jd (hball ja hxja) (hball jb hxjb) (hball jd hxjd) ?_ ?_ ?_
      · intro h
        exact hab (hja ▸ hjb ▸ congrArg ii (Fin.ext h))
      · intro h
        exact had (hja ▸ hjd ▸ congrArg ii (Fin.ext h))
      · intro h
        exact hbd (hjb ▸ hjd ▸ congrArg ii (Fin.ext h))

/-- Engelking 7.1.20. The Brouwer-Čech dimension of `Y` equals `1`. -/
theorem dowker_Y_Ind_eq_one (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    Ind ↥(dowkerY Q) = ((1 : ℤ) : WithTop ℤ) := by
  rw [dowker_Ind_Y_eq_Ind_Ystar Q hQ]
  exact dowker_Ystar_Ind_eq_one Q hQ

/-- Engelking 7.1.20. The Čech-Lebesgue dimension of `Y` equals `1`. -/
theorem dowker_Y_dim_eq_one (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    dim ↥(dowkerY Q) = ((1 : ℤ) : WithTop ℤ) := by
  rw [dowker_dim_Y_eq_dim_Ystar Q hQ]
  have hpos : 0 < dim ↥(dowkerYstar Q) := by
    rw [← dowker_dim_Y_eq_dim_Ystar Q hQ]
    exact dowker_Y_zero_lt_dim Q hQ
  exact i7120_eq_one hpos (dowker_Ystar_dim_le_one Q hQ)

/-- Engelking 7.1.20. The Čech-Lebesgue dimension of `Y*` equals `1`. -/
theorem dowker_Ystar_dim_eq_one (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    dim ↥(dowkerYstar Q) = ((1 : ℤ) : WithTop ℤ) := by
  rw [← dowker_dim_Y_eq_dim_Ystar Q hQ]
  exact dowker_Y_dim_eq_one Q hQ

end Engelking

end I7_1_20

section I7_1_D_Ind_7_1_3_sharp

open Set Topology
namespace Engelking

universe u

/-- Helper: `Ind` never drops below `-1`. -/
private lemma sharp_ind_ge_neg_one (X : Type u) [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := by
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: a homeomorphism `X ≃ₜ Y` with `Y` zero-dimensional makes `X` zero-dimensional. -/
private lemma sharp_isZD_of_homeo {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hY : IsZeroDimensional Y) : IsZeroDimensional X := by
  obtain ⟨hne, ht1, hZ⟩ := isZeroDimensional_iff.1 hY
  obtain ⟨y⟩ := hne
  have hB := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 hZ
  have hB' := e.isInducing.isTopologicalBasis hB
  have hZ' : ZeroDimensionalSpace X := ZeroDimensionalSpace.of_isTopologicalBasis (by
    rintro U ⟨V, hV, rfl⟩
    exact hV.preimage e.continuous) hB'
  exact isZeroDimensional_iff.2 ⟨⟨e.symm y⟩, e.isEmbedding.t1Space, hZ'⟩

/-- Helper: strong zero-dimensionality is transported along a homeomorphism of Tychonoff spaces. -/
private lemma sharp_sz_of_homeo {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hX : IsTychonoff X) (hY : IsTychonoff Y) (hSZ : IsStronglyZeroDimensional X) :
    IsStronglyZeroDimensional Y := by
  have hneX : Nonempty X := hSZ.1
  have hneY : Nonempty Y := ⟨e (Classical.choice hneX)⟩
  rw [isStronglyZeroDimensional_iff_clopen_between hneY hY]
  intro A B hAB
  obtain ⟨f, hf⟩ := hAB
  unfold Separates at hf
  obtain ⟨hfc, hf0, hf1⟩ := hf
  have hAB' : CompletelySeparated (e ⁻¹' A) (e ⁻¹' B) := by
    refine ⟨fun x => f (e x), ?_⟩
    unfold Separates
    exact ⟨hfc.comp e.continuous, fun x hx => hf0 (e x) hx, fun x hx => hf1 (e x) hx⟩
  obtain ⟨U, hUc, hAU, hUB⟩ :=
    (isStronglyZeroDimensional_iff_clopen_between hneX hX).1 hSZ _ _ hAB'
  refine ⟨e.symm ⁻¹' U, hUc.preimage e.symm.continuous, ?_, ?_⟩
  · intro y hy
    exact hAU (show e.symm y ∈ e ⁻¹' A by simpa using hy)
  · intro y hyU hyB
    exact hUB hyU (show e.symm y ∈ e ⁻¹' B by simpa using hyB)

/-- Helper: `Y` of Dowker's example is Tychonoff (it is a subspace of a compact Hausdorff product). -/
private lemma sharp_dowkerY_tychonoff (Q : Ordinal.{0} → Set unitInterval) :
    IsTychonoff ↥(dowkerY Q) := by
  have : CompactSpace OrdinalW := isCompactSpace_ordinalW.2
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 7.1.D.Ind-7.1.3-sharp. Theorem 7.1.3 (`Ind M ≤ Ind X` for closed subspaces `M` of
a normal space `X`) fails when closedness is weakened to normality of `M`: there is a normal space
`X` with a normal subspace `M` such that `Ind M` is not at most `Ind X`. This is taken from the
final part of Example 6.2.20 (cited, not proved here). -/
theorem exists_isNormalSpace_subspace_Ind_not_le :
    ∃ (X : Type u) (_ : TopologicalSpace X) (M : Set X),
      IsNormalSpace X ∧ IsNormalSpace ↥M ∧ ¬ (Ind ↥M ≤ Ind X) := by
  obtain ⟨Q, hQ⟩ := dowker_exists_sequence
  have hY := dowker_Y_zeroDimensional Q hQ
  have hYne : Nonempty ↥(dowkerY Q) := hY.1
  have hW : Small.{0} OrdinalW := by
    unfold OrdinalW
    infer_instance
  have hsmall : Small.{u} ↥(dowkerY Q) := small_lift _
  -- a copy `X` of Dowker's `Y` living in the universe `u`
  let X : Type u := Shrink.{u} ↥(dowkerY Q)
  let eX : ↥(dowkerY Q) ≃ₜ X := Shrink.homeomorph (dowkerY Q)
  have hXZD : IsZeroDimensional X := sharp_isZD_of_homeo eX.symm hY
  -- a compact Hausdorff (hence normal) zero-dimensional compactification `K.Y` of `X`
  obtain ⟨K, hKZD, -⟩ := exists_isZeroDimensional_compactification_weight hXZD _ rfl
  have hSZZ : IsStronglyZeroDimensional K.Y :=
    isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace hKZD
      (isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩)
  have hKN : IsNormalSpace K.Y := isNormalSpace_iff_t4Space.2 inferInstance
  have hK0 : Ind K.Y = ((0 : ℤ) : WithTop ℤ) :=
    (Ind_eq_zero_iff_isStronglyZeroDimensional hKN).2 hSZZ
  obtain ⟨y0⟩ := hYne
  have hAne : (Set.range K.c).Nonempty := ⟨K.c (eX y0), Set.mem_range_self _⟩
  let eA : ↥(dowkerY Q) ≃ₜ ↥(Set.range K.c) := eX.trans K.isEmbedding.toHomeomorph
  have hPN : IsNormalSpace ↥(dowkerY Q) := dowker_Y_normal Q hQ
  have hAN : IsNormalSpace ↥(Set.range K.c) := by
    rw [isNormalSpace_iff_t4Space] at hPN ⊢
    exact eA.t4Space
  have hTyA : IsTychonoff ↥(Set.range K.c) := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  refine ⟨K.Y, inferInstance, Set.range K.c, hKN, hAN, ?_⟩
  intro h
  rw [hK0] at h
  -- the subspace `A = range K.c` has `Ind A ≤ 0`, hence `Ind A = 0` since `A` is non-empty
  have hAZ : Ind ↥(Set.range K.c) = ((0 : ℤ) : WithTop ℤ) := by
    have hge := sharp_ind_ge_neg_one ↥(Set.range K.c)
    have hne : Ind ↥(Set.range K.c) ≠ ((-1 : ℤ) : WithTop ℤ) := by
      intro he
      have : Nonempty ↥(Set.range K.c) := hAne.to_subtype
      obtain ⟨a⟩ := this
      exact ((Ind_eq_neg_one_iff _).1 he).false a
    generalize hI : Ind ↥(Set.range K.c) = I at h hge hne
    induction I using WithTop.recTopCoe with
    | top => simp at h
    | coe n =>
      have h1 : n ≤ 0 := WithTop.coe_le_coe.1 h
      have h2 : -1 ≤ n := WithTop.coe_le_coe.1 hge
      have h3 : n ≠ -1 := fun e => hne (by rw [e])
      have h4 : n = 0 := by omega
      rw [h4]
  have hASZ : IsStronglyZeroDimensional ↥(Set.range K.c) :=
    (Ind_eq_zero_iff_isStronglyZeroDimensional hAN).1 hAZ
  exact dowker_Y_not_stronglyZeroDimensional Q hQ
    (sharp_sz_of_homeo eA.symm hTyA (sharp_dowkerY_tychonoff Q) hASZ)

end Engelking

end I7_1_D_Ind_7_1_3_sharp

section I7_1_D_cannot_generalize

open Set Topology
namespace Engelking

universe u

/-- Engelking 7.1.D.cannot-generalize. Cited fact (Problem 7.4.5, not proved in the text): there is a compact
space `X` with `ind X = Ind X = 2` and `dim X = 1`. Compact means `IsCompactSpace` (Engelking's compact sets
are Hausdorff). The dimensions are those of `Engelking.Glossary.S7_1`. -/
def Cited.exists_compact_ind_Ind_two_dim_one : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X), IsCompactSpace X ∧
    ind X = ((2 : ℤ) : WithTop ℤ) ∧ Ind X = ((2 : ℤ) : WithTop ℤ) ∧ dim X = ((1 : ℤ) : WithTop ℤ)

/-- Engelking 7.1.D.cannot-generalize. Cited fact (Theorem 7.2.9, not proved in the text): there is a compact
space `X` with `ind X = dim X = 2` and `Ind X = 3`. Compact means `IsCompactSpace`. -/
def Cited.exists_compact_ind_dim_two_Ind_three : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X), IsCompactSpace X ∧
    ind X = ((2 : ℤ) : WithTop ℤ) ∧ dim X = ((2 : ℤ) : WithTop ℤ) ∧ Ind X = ((3 : ℤ) : WithTop ℤ)

end Engelking

end I7_1_D_cannot_generalize

section I7_1_D_ind_Y_remark

open Set Topology
namespace Engelking

/-! ## Local constructions for the space `Y` of Example 6.2.20

The glossary leaves Example 6.2.20 (Dowker's space) to the translators, and this remark needs its space `Y`.
Everything in this block is specific to this remark, so it is defined here and not in the glossary.
The example's sequence `Q` is "chosen" in the book, so `Y` is built from an arbitrary sequence `Q`
satisfying the example's properties (`ind_remark_IsSequence`). -/

/-- Engelking 7.1.D.ind-Y-remark. LOCAL DEF: the set `Q` of all rational points of `I`. -/
def ind_remark_rat : Set unitInterval :=
  {x | ∃ q : ℚ, (x : ℝ) = (q : ℝ)}

/-- Engelking 7.1.D.ind-Y-remark. LOCAL DEF: the equivalence class of `x` under the relation
`x E y` on `I` (`|x - y|` is rational). -/
def ind_remark_class (x : unitInterval) : Set unitInterval :=
  {y | ∃ q : ℚ, |(x : ℝ) - (y : ℝ)| = (q : ℝ)}

/-- Engelking 7.1.D.ind-Y-remark. LOCAL DEF: `Q` is a transfinite sequence `(Q_α)_{α < ω₁}` of distinct
`E`-classes, none of which is the class `Q` of rational points. -/
def ind_remark_IsSequence (Q : Ordinal.{0} → Set unitInterval) : Prop :=
  (∀ α < Ordinal.omega 1, ∃ x : unitInterval, Q α = ind_remark_class x) ∧
  (∀ α < Ordinal.omega 1, ∀ β < Ordinal.omega 1, Q α = Q β → α = β) ∧
  (∀ α < Ordinal.omega 1, Q α ≠ ind_remark_rat)

/-- Engelking 7.1.D.ind-Y-remark. LOCAL DEF: the set `S_α = I ∖ ⋃_{γ ≥ α, γ < ω₁} Q_γ`. -/
def ind_remark_S (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0}) : Set unitInterval :=
  {x | ∀ γ : Ordinal.{0}, α ≤ γ → γ < Ordinal.omega 1 → x ∉ Q γ}

/-- Engelking 7.1.D.ind-Y-remark. LOCAL DEF: Dowker's space `Y = ⋃_{γ < ω₁} ({γ} × S_γ)`, as a subset of
`W × I` with `W` the ordinal space `OrdinalW` from §3.1. -/
def ind_remark_Y (Q : Ordinal.{0} → Set unitInterval) : Set (OrdinalW × unitInterval) :=
  {p | p.1.1 < Ordinal.omega 1 ∧ p.2 ∈ ind_remark_S Q p.1.1}

/-! ## The remark -/

/-- Helper: a zero-dimensional space has `ind ≤ 0`, since each point has a clopen neighbourhood inside any given
neighbourhood, and a clopen set has empty frontier. -/
private lemma ind_remark_le_zero_of_zeroDim {X : Type*} [TopologicalSpace X] (hX : IsZeroDimensional X) :
    ind X ≤ 0 := by
  obtain ⟨-, -, B, hB, hcl⟩ := hX
  have key : ∀ (x : X) (V : Set X), IsNbhd x V →
      ∃ U : Set X, IsNbhd x U ∧ U ⊆ V ∧ IndLEShift 0 ↥(frontier U) := by
    intro x V hV
    obtain ⟨U, hUB, hxU, hUV⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x V hV
    refine ⟨U, ⟨(hcl U hUB).isOpen, hxU⟩, hUV, ?_⟩
    show IsEmpty ↥(frontier U)
    rw [Set.isEmpty_coe_sort, (hcl U hUB).frontier_eq]
  have h := (ind_le_iff X 0).2 key
  simpa using h

/-- Helper: if `ind X ≤ 0` then `X` has a base of clopen sets (the frontier of each member of the level-`0`
cover is empty). -/
private lemma ind_remark_clopen_base_of_le_zero {X : Type*} [TopologicalSpace X] (h : ind X ≤ 0) :
    ∃ B : Set (Set X), IsBase B ∧ ∀ U ∈ B, IsClopen U := by
  have h1 : IndLEShift (0 + 1) X := (ind_le_iff X 0).1 (by simpa using h)
  refine ⟨{U | IsClopen U}, isBase_iff_forall_isNbhd.2 ⟨fun U hU => hU.isOpen, ?_⟩, fun U hU => hU⟩
  intro x V hV
  obtain ⟨U, hU, hUV, hfr⟩ := h1 x V hV
  have hfr' : IsEmpty ↥(frontier U) := hfr
  exact ⟨U, _root_.isClopen_iff_frontier_eq_empty.2 (Set.isEmpty_coe_sort.1 hfr'), hU.2, hUV⟩

/-- Helper: `ind X` is always at least `-1`. -/
private lemma ind_remark_neg_one_le_ind {X : Type*} [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ ind X := by
  unfold ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: a value of `WithTop ℤ` strictly above `-1` is at least `0`. -/
private lemma ind_remark_zero_le_of_neg_one_lt {x : WithTop ℤ} (h : ((-1 : ℤ) : WithTop ℤ) < x) :
    (0 : WithTop ℤ) ≤ x := by
  induction x using WithTop.recTopCoe with
  | top => exact le_top
  | coe n =>
    have hn : (-1 : ℤ) < n := WithTop.coe_lt_coe.1 h
    rw [← WithTop.coe_zero]
    exact WithTop.coe_le_coe.2 (by omega)

/-- Engelking 7.1.D.ind-Y-remark. Dowker's space `Y` of Example 6.2.20 (built from a sequence `Q` as in the
example) has small inductive dimension `ind Y = 0`. This is the book's remark that `ind Y = 0` (in contrast to
Theorems 7.1.15 and 7.1.17). No regularity hypothesis is assumed: `Y` is a subspace of a regular space, so the
book's regularity requirement for `ind` holds without being stated. -/
theorem ind_remark_ind_Y_eq_zero (Q : Ordinal.{0} → Set unitInterval)
    (hQ : ind_remark_IsSequence Q) :
    ind ↥(ind_remark_Y Q) = 0 := by
  have hQ' : IsDowkerSequence Q := hQ
  have hZ : IsZeroDimensional ↥(ind_remark_Y Q) := dowker_Y_zeroDimensional Q hQ'
  have hne : Nonempty ↥(ind_remark_Y Q) := by
    obtain ⟨h, -⟩ := hZ
    exact h
  refine le_antisymm (ind_remark_le_zero_of_zeroDim hZ) ?_
  refine ind_remark_zero_le_of_neg_one_lt (lt_of_le_of_ne ind_remark_neg_one_le_ind ?_)
  intro h
  obtain ⟨y⟩ := hne
  have hE := (ind_eq_neg_one_iff (↥(ind_remark_Y Q))).1 h.symm
  exact isEmptyElim y

/-- Engelking 7.1.D.ind-Y-remark. For the same space `Y` of Example 6.2.20, the Stone-Čech compactification
`βY` has `ind βY > 0`. This is the book's remark that `ind βY > 0` (in contrast to Theorems 7.1.15 and 7.1.17).
No regularity hypothesis is assumed: `Y` is Tychonoff, so `βY` is compact Hausdorff and hence regular. -/
theorem ind_remark_zero_lt_ind_stoneCech_Y (Q : Ordinal.{0} → Set unitInterval)
    (hQ : ind_remark_IsSequence Q) :
    (0 : WithTop ℤ) < ind (StoneCech ↥(ind_remark_Y Q)) := by
  have hQ' : IsDowkerSequence Q := hQ
  have hZ : IsZeroDimensional ↥(ind_remark_Y Q) := dowker_Y_zeroDimensional Q hQ'
  have hne : Nonempty ↥(ind_remark_Y Q) := by
    obtain ⟨h, -⟩ := hZ
    exact h
  obtain ⟨y⟩ := hne
  have hnot : ¬ IsZeroDimensional (StoneCech ↥(ind_remark_Y Q)) :=
    dowker_stoneCech_Y_not_zeroDimensional Q hQ'
  refine not_le.1 ?_
  intro h
  obtain ⟨B, hB, hcl⟩ := ind_remark_clopen_base_of_le_zero h
  refine hnot ?_
  unfold IsZeroDimensional
  exact ⟨⟨stoneCechUnit y⟩, inferInstance, B, hB, hcl⟩

end Engelking

end I7_1_D_ind_Y_remark

section I7_2_9

open Set Topology
namespace Engelking

universe u

/-- A level value is at least `-1`. -/
private lemma i729_levelValue_ge (P : ℕ → Prop) : ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  classical
  unfold levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    have := Nat.zero_le (Nat.find h)
    omega
  · exact le_top

private lemma i729_ind_ge (Y : Type u) [TopologicalSpace Y] : ((-1 : ℤ) : WithTop ℤ) ≤ ind Y :=
  i729_levelValue_ge _

private lemma i729_Ind_ge (Y : Type u) [TopologicalSpace Y] : ((-1 : ℤ) : WithTop ℤ) ≤ Ind Y :=
  i729_levelValue_ge _

private lemma i729_dim_ge (Y : Type u) [TopologicalSpace Y] : ((-1 : ℤ) : WithTop ℤ) ≤ dim Y :=
  i729_levelValue_ge _

/-- Comparison of two values in `WithTop ℤ`, both at least `-1`, at the levels `-1` and `0`. -/
private lemma i729_le_zero_iff_aux {a b : WithTop ℤ} (ha : ((-1 : ℤ) : WithTop ℤ) ≤ a)
    (hb : ((-1 : ℤ) : WithTop ℤ) ≤ b)
    (h0 : a = ((0 : ℤ) : WithTop ℤ) ↔ b = ((0 : ℤ) : WithTop ℤ))
    (hm : a = ((-1 : ℤ) : WithTop ℤ) ↔ b = ((-1 : ℤ) : WithTop ℤ)) :
    a ≤ ((0 : ℤ) : WithTop ℤ) ↔ b ≤ ((0 : ℤ) : WithTop ℤ) := by
  have key : ∀ c : WithTop ℤ, ((-1 : ℤ) : WithTop ℤ) ≤ c → c ≤ ((0 : ℤ) : WithTop ℤ) →
      c = ((-1 : ℤ) : WithTop ℤ) ∨ c = ((0 : ℤ) : WithTop ℤ) := by
    intro c hc1 hc2
    induction c using WithTop.recTopCoe with
    | top => exact absurd hc2 (by simp)
    | coe m =>
      have h1 : -1 ≤ m := by exact_mod_cast hc1
      have h2 : m ≤ 0 := by exact_mod_cast hc2
      rcases (show m = -1 ∨ m = 0 by omega) with rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr rfl
  constructor
  · intro h
    rcases key a ha h with h1 | h1
    · rw [hm.1 h1]; exact WithTop.coe_le_coe.2 (by norm_num)
    · rw [h0.1 h1]
  · intro h
    rcases key b hb h with h1 | h1
    · rw [hm.2 h1]; exact WithTop.coe_le_coe.2 (by norm_num)
    · rw [h0.2 h1]

/-- A value in `WithTop ℤ` that is at least `-1`, at most `1`, and differs from `0` and `-1` equals `1`. -/
private lemma i729_eq_one (a : WithTop ℤ) (hlow : ((-1 : ℤ) : WithTop ℤ) ≤ a)
    (hle : a ≤ ((1 : ℤ) : WithTop ℤ)) (h0 : a ≠ ((0 : ℤ) : WithTop ℤ))
    (hm : a ≠ ((-1 : ℤ) : WithTop ℤ)) : a = ((1 : ℤ) : WithTop ℤ) := by
  induction a using WithTop.recTopCoe with
  | top => exact absurd hle (by simp)
  | coe m =>
    have h1 : -1 ≤ m := by exact_mod_cast hlow
    have h2 : m ≤ 1 := by exact_mod_cast hle
    have h3 : m ≠ 0 := fun e => h0 (by rw [e])
    have h4 : m ≠ -1 := fun e => hm (by rw [e])
    have h5 : m = 1 := by omega
    rw [h5]

/-- For a Lindelöf space the conditions `ind Y ≤ 0` and `Ind Y ≤ 0` are equivalent. -/
private lemma i729_ind_le_zero_iff {Y : Type u} [TopologicalSpace Y] (hY : IsLindelofSpace Y) :
    ind Y ≤ ((0 : ℤ) : WithTop ℤ) ↔ Ind Y ≤ ((0 : ℤ) : WithTop ℤ) :=
  i729_le_zero_iff_aux (i729_ind_ge Y) (i729_Ind_ge Y)
    (isLindelofSpace_ind_eq_zero_iff_Ind_eq_zero hY)
    ((ind_eq_neg_one_iff Y).trans (Ind_eq_neg_one_iff Y).symm)

/-- For a Lindelöf space the conditions `Ind Y ≤ 0` and `dim Y ≤ 0` are equivalent. -/
private lemma i729_Ind_le_zero_iff_dim {Y : Type u} [TopologicalSpace Y] (hY : IsLindelofSpace Y) :
    Ind Y ≤ ((0 : ℤ) : WithTop ℤ) ↔ dim Y ≤ ((0 : ℤ) : WithTop ℤ) :=
  i729_le_zero_iff_aux (i729_Ind_ge Y) (i729_dim_ge Y)
    (isLindelofSpace_Ind_eq_zero_iff_dim_eq_zero hY)
    ((Ind_eq_neg_one_iff Y).trans ((dimLE_neg_one_iff Y).symm.trans (dim_eq_neg_one_iff Y).symm))

/-- A closed subspace of a normal space is normal. -/
private lemma i729_isNormalSpace_of_isClosed {X : Type u} [TopologicalSpace X] [T1Space X]
    [NormalSpace X] {F : Set X} (hF : IsClosed F) : IsNormalSpace ↥F :=
  isNormalSpace_iff.2 ⟨inferInstance, hF.isClosedEmbedding_subtypeVal.normalSpace⟩

/-- A closed subspace of a Lindelöf space is Lindelöf. -/
private lemma i729_isLindelofSpace_of_isClosed {X : Type u} [TopologicalSpace X]
    (hX : IsLindelofSpace X) {F : Set X} (hF : IsClosed F) : IsLindelofSpace ↥F := by
  rw [isLindelofSpace_iff_mathlib] at hX ⊢
  obtain ⟨h3, hL⟩ := hX
  have := h3
  have := hL
  exact ⟨inferInstance, isLindelof_iff_lindelofSpace.1 hF.isLindelof⟩

/-- The nested subspace `(A ∩ B)` taken as a subspace of `A` or of `B` is the same space. -/
private noncomputable def i729_nested {X : Type u} [TopologicalSpace X] (A B : Set X) :
    ↥((Subtype.val : ↥A → X) ⁻¹' B) ≃ₜ ↥((Subtype.val : ↥B → X) ⁻¹' A) where
  toFun y := ⟨⟨y.1.1, y.2⟩, y.1.2⟩
  invFun z := ⟨⟨z.1.1, z.2⟩, z.1.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- The frontier of a set `W` whose frontier is covered by frontiers of sets with `ind ≤ 0` has `dim ≤ 0`. -/
private lemma i729_dim_frontier_le {X : Type u} [TopologicalSpace X] (hX : IsLindelofSpace X)
    (W : Set X) (Wi : ℕ → Set X) (hWi : ∀ i, IndLEShift 1 ↥(frontier (Wi i)))
    (hfr : frontier W ⊆ ⋃ i, frontier (Wi i)) : dim ↥(frontier W) ≤ ((0 : ℤ) : WithTop ℤ) := by
  have hreg : IsRegularSpace X := hX.1
  have ht1 : T1Space X := (isRegularSpace_iff.1 hreg).1
  have hLs : LindelofSpace X := (isLindelofSpace_iff_mathlib.1 hX).2
  have hRS : RegularSpace X := (isRegularSpace_iff.1 hreg).2
  have hN : NormalSpace X := inferInstance
  have := ht1
  have := hN
  have hNY : IsNormalSpace ↥(frontier W) := i729_isNormalSpace_of_isClosed isClosed_frontier
  have hcovF : IsClosedCover (fun j : ℕ => (Subtype.val ⁻¹' frontier (Wi j) : Set ↥(frontier W))) := by
    refine ⟨Set.eq_univ_of_forall fun y => ?_, fun j => isClosed_frontier.preimage continuous_subtypeVal⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hfr y.2)
    exact mem_iUnion.2 ⟨i, hi⟩
  have hdimF : ∀ j : ℕ, dim ↥(Subtype.val ⁻¹' frontier (Wi j) : Set ↥(frontier W)) ≤
      ((((0 : ℕ) : ℤ)) : WithTop ℤ) := by
    intro j
    have hZN : IsNormalSpace ↥(frontier (Wi j)) := i729_isNormalSpace_of_isClosed isClosed_frontier
    have hdZ : dim ↥(frontier (Wi j)) ≤ ((0 : ℤ) : WithTop ℤ) := by
      have hZL : IsLindelofSpace ↥(frontier (Wi j)) :=
        i729_isLindelofSpace_of_isClosed hX isClosed_frontier
      exact (i729_Ind_le_zero_iff_dim hZL).1 ((i729_ind_le_zero_iff hZL).1 ((ind_le_iff _ 0).2 (hWi j)))
    have hM : IsClosed ((Subtype.val : ↥(frontier (Wi j)) → X) ⁻¹' frontier W) :=
      isClosed_frontier.preimage continuous_subtypeVal
    have hsub := dim_closedSubspace_le_dim_of_isNormalSpace hZN _ hM
    have he : Homeomorphic ↥(Subtype.val ⁻¹' frontier (Wi j) : Set ↥(frontier W))
        ↥((Subtype.val : ↥(frontier (Wi j)) → X) ⁻¹' frontier W) :=
      homeomorphic_iff_nonempty.2 ⟨i729_nested (frontier W) (frontier (Wi j))⟩
    have heq := dim_eq_of_homeomorphic
      (isTychonoff_iff_t35Space.2 inferInstance) (isTychonoff_iff_t35Space.2 inferInstance) he
    rw [heq]
    exact hsub.trans (by simpa using hdZ)
  have hmain := dim_le_of_countable_closed_cover_of_normal hNY 0
    (fun j : ℕ => (Subtype.val ⁻¹' frontier (Wi j) : Set ↥(frontier W))) hcovF hdimF
  simpa using hmain

/-- Forward half: `ind X ≤ 1` gives `Ind X ≤ 1` for a Lindelöf space. -/
private lemma i729_Ind_le_one {X : Type u} [TopologicalSpace X] (hX : IsLindelofSpace X)
    (h : ind X ≤ ((1 : ℤ) : WithTop ℤ)) : Ind X ≤ ((1 : ℤ) : WithTop ℤ) := by
  have hreg : IsRegularSpace X := hX.1
  have ht1 : T1Space X := (isRegularSpace_iff.1 hreg).1
  have := ht1
  have hLs : LindelofSpace X := (isLindelofSpace_iff_mathlib.1 hX).2
  have hRS : RegularSpace X := (isRegularSpace_iff.1 hreg).2
  have hN : NormalSpace X := inferInstance
  have := hN
  have h1 : ind X ≤ ((1 : ℕ) : ℤ) := by rw [Nat.cast_one]; exact h
  have h2 : IndLEShift (1 + 1) X := (ind_le_iff X 1).1 h1
  have h2' : ∀ (x : X) (V : Set X), IsNbhd x V → ∃ U : Set X, IsNbhd x U ∧ U ⊆ V ∧
      IndLEShift 1 ↥(frontier U) := h2
  have hB : IsBase {U : Set X | IsOpen U ∧ IndLEShift 1 ↥(frontier U)} := by
    refine isBase_iff_forall_isNbhd.2 ⟨fun U hU => hU.1, fun x V hV => ?_⟩
    obtain ⟨U, hUn, hUV, hU1⟩ := h2' x V hV
    exact ⟨U, ⟨hUn.1, hU1⟩, hUn.2, hUV⟩
  have hLI : ∀ A V : Set X, IsClosed A → IsOpen V → A ⊆ V →
      ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift 1 ↥(frontier U) := by
    intro A V hA hV hAV
    rcases isEmpty_or_nonempty X with hE | hN
    · refine ⟨∅, isOpen_empty, fun x _ => (hE.false x).elim, empty_subset _, ?_⟩
      intro A' V' _ _ _
      exact ⟨∅, isOpen_empty, fun y _ => (hE.false y.1).elim, empty_subset _, ⟨fun z => hE.false z.1.1⟩⟩
    obtain ⟨W, hW, Wi, hWi, hAW, -, hcl, hfr⟩ :=
      exists_isOpen_sandwich_frontier_subset_iUnion_frontier_base hX hB hA hV.isClosed_compl
        (disjoint_compl_right_iff_subset.2 hAV)
    have hWV : W ⊆ V := fun x hx => by
      have := hcl (subset_closure hx)
      simpa using this
    refine ⟨W, hW, hAW, hWV, ?_⟩
    have hdim := i729_dim_frontier_le hX W Wi (fun i => (hWi i).2) hfr
    have hYL : IsLindelofSpace ↥(frontier W) := i729_isLindelofSpace_of_isClosed hX isClosed_frontier
    exact (Ind_le_iff _ 0).1 ((i729_Ind_le_zero_iff_dim hYL).2 hdim)
  have hIndLE : IndLargeLEShift (1 + 1) X := fun A V hA hV hAV => hLI A V hA hV hAV
  have := (Ind_le_iff X 1).2 hIndLE
  rwa [Nat.cast_one] at this

/-- Engelking 7.2.9. For a Lindelöf space `X`, the Menger-Urysohn dimension `ind X` equals `1`
exactly when the Brouwer-Čech dimension `Ind X` equals `1`. -/
theorem ind_eq_one_iff_Ind_eq_one_of_isLindelofSpace {X : Type u} [TopologicalSpace X]
    (hX : IsLindelofSpace X) :
    ind X = ((1 : ℤ) : WithTop ℤ) ↔ Ind X = ((1 : ℤ) : WithTop ℤ) := by
  have hreg : IsRegularSpace X := hX.1
  have ht1 : T1Space X := (isRegularSpace_iff.1 hreg).1
  have hLs : LindelofSpace X := (isLindelofSpace_iff_mathlib.1 hX).2
  have hRS : RegularSpace X := (isRegularSpace_iff.1 hreg).2
  have hN : NormalSpace X := inferInstance
  have hIN : IsNormalSpace X := isNormalSpace_iff.2 ⟨ht1, hN⟩
  constructor
  · intro h
    have hle : Ind X ≤ ((1 : ℤ) : WithTop ℤ) := i729_Ind_le_one hX h.le
    have hne0 : Ind X ≠ ((0 : ℤ) : WithTop ℤ) := fun e => by
      have h0 := (isLindelofSpace_ind_eq_zero_iff_Ind_eq_zero hX).2 e
      rw [h] at h0
      have h0' := WithTop.coe_eq_coe.1 h0
      omega
    have hneM1 : Ind X ≠ ((-1 : ℤ) : WithTop ℤ) := fun e => by
      have h0 := (ind_eq_neg_one_iff X).2 ((Ind_eq_neg_one_iff X).1 e)
      rw [h] at h0
      have h0' := WithTop.coe_eq_coe.1 h0
      omega
    exact i729_eq_one _ (i729_Ind_ge X) hle hne0 hneM1
  · intro h
    have hle : ind X ≤ ((1 : ℤ) : WithTop ℤ) := (ind_le_Ind_of_isNormalSpace hIN).trans h.le
    have hne0 : ind X ≠ ((0 : ℤ) : WithTop ℤ) := fun e => by
      have h0 := (isLindelofSpace_ind_eq_zero_iff_Ind_eq_zero hX).1 e
      rw [h] at h0
      have h0' := WithTop.coe_eq_coe.1 h0
      omega
    have hneM1 : ind X ≠ ((-1 : ℤ) : WithTop ℤ) := fun e => by
      have h0 := (Ind_eq_neg_one_iff X).2 ((ind_eq_neg_one_iff X).1 e)
      rw [h] at h0
      have h0' := WithTop.coe_eq_coe.1 h0
      omega
    exact i729_eq_one _ (i729_ind_ge X) hle hne0 hneM1

end Engelking

end I7_2_9

section I7_2_10

open Set Topology
namespace Engelking

/-! Helpers. The level value of any predicate is at least `-1`, so a dimension lying in `[-1, 1]`
and different from `-1` and `0` equals `1`. A Lindelöf space with `ind X = 1` has `Ind X = 1` (7.2.9),
and covering dimension `dim X` lies between `0`-exclusion (7.1.11) and `ind X` (7.2.7). -/

/-- The level value of any predicate is at least `-1`. -/
private lemma c7210_levelValue_ge (P : ℕ → Prop) :
    ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  classical
  unfold levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    have := Nat.zero_le (Nat.find h)
    omega
  · exact le_top

/-- The covering dimension is at least `-1`. -/
private lemma c7210_dim_ge (X : Type) [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ dim X := by
  unfold dim
  exact c7210_levelValue_ge _

/-- An element of `WithTop ℤ` lying in `[-1, 1]` and different from `-1` and `0` is `1`. -/
private lemma c7210_eq_one_of_bounds {x : WithTop ℤ} (h1 : ((-1 : ℤ) : WithTop ℤ) ≤ x)
    (h2 : x ≤ ((1 : ℤ) : WithTop ℤ)) (hn1 : x ≠ ((-1 : ℤ) : WithTop ℤ))
    (hn0 : x ≠ ((0 : ℤ) : WithTop ℤ)) : x = ((1 : ℤ) : WithTop ℤ) := by
  induction x using WithTop.recTopCoe with
  | top => simp at h2
  | coe m =>
    have hm1 : (-1 : ℤ) ≤ m := by exact_mod_cast h1
    have hm2 : m ≤ 1 := by exact_mod_cast h2
    have hn1' : m ≠ -1 := fun e => hn1 (by rw [e])
    have hn0' : m ≠ 0 := fun e => hn0 (by rw [e])
    have hm : m = 1 := by omega
    rw [hm]

/-- A nonempty Lindelöf space with `ind X = 1` has covering dimension `1`. -/
private lemma c7210_dim_eq_one {X : Type} [TopologicalSpace X] [Nonempty X]
    (hX : IsLindelofSpace X) (hind : ind X = ((1 : ℤ) : WithTop ℤ)) :
    dim X = ((1 : ℤ) : WithTop ℤ) := by
  have hle : dim X ≤ ((1 : ℤ) : WithTop ℤ) := by
    have := dim_le_ind_of_isLindelofSpace hX
    rwa [hind] at this
  have hne0 : dim X ≠ ((0 : ℤ) : WithTop ℤ) := by
    intro h
    have hI : Ind X = ((0 : ℤ) : WithTop ℤ) := (isLindelofSpace_Ind_eq_zero_iff_dim_eq_zero hX).2 h
    have hi : ind X = ((0 : ℤ) : WithTop ℤ) := (isLindelofSpace_ind_eq_zero_iff_Ind_eq_zero hX).2 hI
    rw [hind] at hi
    norm_num at hi
  have hne1 : dim X ≠ ((-1 : ℤ) : WithTop ℤ) := by
    intro h
    have hE : IsEmpty X := (dimLE_neg_one_iff X).1 ((dim_eq_neg_one_iff X).1 h)
    exact (not_isEmpty_of_nonempty X) hE
  exact c7210_eq_one_of_bounds (c7210_dim_ge X) hle hne1 hne0

/-- The real line is a Lindelöf space. -/
private lemma c7210_isLindelofSpace_real : IsLindelofSpace ℝ :=
  isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩

/-- The circle is a Lindelöf space (it is compact). -/
private lemma c7210_isLindelofSpace_circle : IsLindelofSpace Circle :=
  isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩

/-- The closed unit interval is a Lindelöf space (it is compact). -/
private lemma c7210_isLindelofSpace_unitInterval : IsLindelofSpace unitInterval :=
  isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 7.2.10. The large inductive dimension of the real line is `1`. -/
theorem Ind_real_eq_one : Ind ℝ = ((1 : ℤ) : WithTop ℤ) :=
  (ind_eq_one_iff_Ind_eq_one_of_isLindelofSpace c7210_isLindelofSpace_real).1 ind_real_eq_one

/-- Engelking 7.2.10. The large inductive dimension of the circle `S¹` is `1`. -/
theorem Ind_circle_eq_one : Ind Circle = ((1 : ℤ) : WithTop ℤ) :=
  (ind_eq_one_iff_Ind_eq_one_of_isLindelofSpace c7210_isLindelofSpace_circle).1 ind_circle_eq_one

/-- Engelking 7.2.10. The large inductive dimension of the closed unit interval `I` is `1`. -/
theorem Ind_unitInterval_eq_one : Ind unitInterval = ((1 : ℤ) : WithTop ℤ) :=
  (ind_eq_one_iff_Ind_eq_one_of_isLindelofSpace c7210_isLindelofSpace_unitInterval).1
    ind_unitInterval_eq_one

/-- Engelking 7.2.10. The covering dimension of the real line is `1`. -/
theorem dim_real_eq_one : dim ℝ = ((1 : ℤ) : WithTop ℤ) :=
  c7210_dim_eq_one c7210_isLindelofSpace_real ind_real_eq_one

/-- Engelking 7.2.10. The covering dimension of the circle `S¹` is `1`. -/
theorem dim_circle_eq_one : dim Circle = ((1 : ℤ) : WithTop ℤ) := by
  have : Nonempty Circle := ⟨⟨![1, 0], by simp [unitSphere, Fin.sum_univ_two]⟩⟩
  exact c7210_dim_eq_one c7210_isLindelofSpace_circle ind_circle_eq_one

/-- Engelking 7.2.10. The covering dimension of the closed unit interval `I` is `1`. -/
theorem dim_unitInterval_eq_one : dim unitInterval = ((1 : ℤ) : WithTop ℤ) :=
  c7210_dim_eq_one c7210_isLindelofSpace_unitInterval ind_unitInterval_eq_one

/-! Helpers copied from the boundary-claim proof of 7.1.19b (its private declarations are not visible here). -/

/-- Helper for 7.1.19b: if every point of the level set `f = c` is a limit of points where `f > c`, then the
frontier of `{f > c}` is the level set `{f = c}`. -/
private theorem frontier_gt_eq_19b_I7_2_10 {X : Type*} [TopologicalSpace X] {f : X → ℝ} (hf : Continuous f)
    (c : ℝ) (h : ∀ y, f y = c → y ∈ closure {z | c < f z}) :
    frontier {z | c < f z} = {z | f z = c} := by
  ext y
  constructor
  · intro hy
    rw [frontier, (isOpen_lt continuous_const hf).interior_eq] at hy
    have hsub : {z | c < f z} ⊆ {z | c ≤ f z} := by
      intro z hz
      have hz' : c < f z := hz
      exact le_of_lt hz'
    have h2 : c ≤ f y := closure_minimal hsub (isClosed_le continuous_const hf) hy.1
    have h3 : ¬ c < f y := hy.2
    exact le_antisymm (not_lt.1 h3) h2
  · intro hy
    have hy' : f y = c := hy
    rw [frontier, (isOpen_lt continuous_const hf).interior_eq]
    refine ⟨h y hy', ?_⟩
    intro hlt
    have hlt' : c < f y := hlt
    rw [hy'] at hlt'
    exact lt_irrefl _ hlt'

/-- Helper for 7.1.19b: the inner product on `Fin m → ℝ`. -/
private noncomputable def dot19b_I7_2_10 {m : ℕ} (z w : Fin m → ℝ) : ℝ := ∑ i, z i * w i

/-- Helper for 7.1.19b: the reflection `z ↦ z - (2 ⟨z,u⟩ / ⟨u,u⟩) u` (the identity when `u = 0`). -/
private noncomputable def hh19b_I7_2_10 {m : ℕ} (u : Fin m → ℝ) (z : Fin m → ℝ) : Fin m → ℝ :=
  fun i => z i - (2 * dot19b_I7_2_10 z u / dot19b_I7_2_10 u u) * u i

private theorem dot19b_comm_I7_2_10 {m : ℕ} (z w : Fin m → ℝ) : dot19b_I7_2_10 z w = dot19b_I7_2_10 w z := by
  unfold dot19b_I7_2_10
  exact Finset.sum_congr rfl fun i _ => mul_comm _ _

private theorem dot19b_sub_smul_I7_2_10 {m : ℕ} (z u w : Fin m → ℝ) (a b : ℝ) :
    dot19b_I7_2_10 (fun i => z i - a * u i) (fun i => w i - b * u i)
      = dot19b_I7_2_10 z w - b * dot19b_I7_2_10 z u - a * dot19b_I7_2_10 u w + a * b * dot19b_I7_2_10 u u := by
  have key : ∀ i, (z i - a * u i) * (w i - b * u i)
      = z i * w i - b * (z i * u i) - a * (u i * w i) + a * b * (u i * u i) := fun i => by ring
  unfold dot19b_I7_2_10
  simp only [key, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]

private theorem dot19b_sub_smul_left_I7_2_10 {m : ℕ} (z u : Fin m → ℝ) (a : ℝ) :
    dot19b_I7_2_10 (fun i => z i - a * u i) u = dot19b_I7_2_10 z u - a * dot19b_I7_2_10 u u := by
  have key : ∀ i, (z i - a * u i) * u i = z i * u i - a * (u i * u i) := fun i => by ring
  unfold dot19b_I7_2_10
  simp only [key, Finset.sum_sub_distrib, ← Finset.mul_sum]

private theorem dot19b_hh_I7_2_10 {m : ℕ} (u z w : Fin m → ℝ) :
    dot19b_I7_2_10 (hh19b_I7_2_10 u z) (hh19b_I7_2_10 u w) = dot19b_I7_2_10 z w := by
  unfold hh19b_I7_2_10
  rw [dot19b_sub_smul_I7_2_10, dot19b_comm_I7_2_10 u w]
  by_cases hQ : dot19b_I7_2_10 u u = 0
  · rw [hQ]; simp
  · field_simp
    ring

private theorem hh19b_hh_I7_2_10 {m : ℕ} (u z : Fin m → ℝ) : hh19b_I7_2_10 u (hh19b_I7_2_10 u z) = z := by
  by_cases hQ : dot19b_I7_2_10 u u = 0
  · funext i
    simp [hh19b_I7_2_10, hQ]
  · have hw : ∀ i, hh19b_I7_2_10 u z i = z i - (2 * dot19b_I7_2_10 z u / dot19b_I7_2_10 u u) * u i := fun i => rfl
    have hd : dot19b_I7_2_10 (hh19b_I7_2_10 u z) u = - dot19b_I7_2_10 z u := by
      have e : hh19b_I7_2_10 u z = fun i => z i - (2 * dot19b_I7_2_10 z u / dot19b_I7_2_10 u u) * u i := rfl
      rw [e, dot19b_sub_smul_left_I7_2_10]
      field_simp
      ring
    funext i
    show hh19b_I7_2_10 u z i - (2 * dot19b_I7_2_10 (hh19b_I7_2_10 u z) u / dot19b_I7_2_10 u u) * u i = z i
    rw [hd, hw i]
    ring

/-- Helper for 7.1.19b: the first unit vector `e₀ = (1, 0, …, 0)` in `ℝ^{n+2}`. -/
private noncomputable def e19b_I7_2_10 (n : ℕ) : Fin (n + 1 + 1) → ℝ := fun i => if i = 0 then 1 else 0

private theorem dot19b_e19b_I7_2_10 {n : ℕ} (w : Fin (n + 1 + 1) → ℝ) : dot19b_I7_2_10 w (e19b_I7_2_10 n) = w 0 := by
  unfold dot19b_I7_2_10 e19b_I7_2_10
  simp [mul_ite]

private theorem dot19b_of_mem_I7_2_10 {n : ℕ} {z : Fin (n + 1) → ℝ} (h : z ∈ unitSphere n) :
    dot19b_I7_2_10 z z = 1 := by
  have h' : ∑ i, z i ^ 2 = 1 := h
  unfold dot19b_I7_2_10
  simpa only [sq] using h'

private theorem mem_of_dot19b_I7_2_10 {n : ℕ} {z : Fin (n + 1) → ℝ} (h : dot19b_I7_2_10 z z = 1) :
    z ∈ unitSphere n := by
  show ∑ i, z i ^ 2 = 1
  unfold dot19b_I7_2_10 at h
  simpa only [sq] using h

private theorem dot19b_sub_right_I7_2_10 {m : ℕ} (z w v : Fin m → ℝ) :
    dot19b_I7_2_10 z (fun i => w i - v i) = dot19b_I7_2_10 z w - dot19b_I7_2_10 z v := by
  have key : ∀ i, z i * (w i - v i) = z i * w i - z i * v i := fun i => by ring
  unfold dot19b_I7_2_10
  simp only [key, Finset.sum_sub_distrib]

private theorem dot19b_sub_self_I7_2_10 {m : ℕ} (z w : Fin m → ℝ) :
    dot19b_I7_2_10 (fun i => z i - w i) (fun i => z i - w i)
      = dot19b_I7_2_10 z z - 2 * dot19b_I7_2_10 z w + dot19b_I7_2_10 w w := by
  have key : ∀ i, (z i - w i) * (z i - w i) = z i * z i - 2 * (z i * w i) + w i * w i :=
    fun i => by ring
  unfold dot19b_I7_2_10
  simp only [key, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]

private theorem dot19b_sub_sq_I7_2_10 {m : ℕ} (z w : Fin m → ℝ) :
    ∑ i, (z i - w i) ^ 2 = dot19b_I7_2_10 z z - 2 * dot19b_I7_2_10 z w + dot19b_I7_2_10 w w := by
  have key : ∀ i, (z i - w i) ^ 2 = z i * z i - 2 * (z i * w i) + w i * w i :=
    fun i => by ring
  unfold dot19b_I7_2_10
  simp only [key, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]

/-- Helper for 7.1.19b: the vector `x - e₀`, whose reflection sends `x` to `e₀`. -/
private noncomputable def nv19b_I7_2_10 {n : ℕ} (x : Fin (n + 1 + 1) → ℝ) : Fin (n + 1 + 1) → ℝ :=
  fun i => x i - e19b_I7_2_10 n i

private theorem dot19b_succ_I7_2_10 {n : ℕ} (w : Fin (n + 2) → ℝ) :
    dot19b_I7_2_10 w w = w 0 * w 0 + dot19b_I7_2_10 (fun i => w i.succ) (fun i => w i.succ) := by
  unfold dot19b_I7_2_10
  rw [Fin.sum_univ_succ]

private theorem dot19b_cons_I7_2_10 {n : ℕ} (a b : ℝ) (v : Fin (n + 1) → ℝ) :
    dot19b_I7_2_10 (Fin.cons a (fun i => b * v i) : Fin (n + 2) → ℝ)
      (Fin.cons a (fun i => b * v i) : Fin (n + 2) → ℝ) = a * a + b * b * dot19b_I7_2_10 v v := by
  rw [dot19b_succ_I7_2_10]
  simp only [Fin.cons_zero, Fin.cons_succ]
  unfold dot19b_I7_2_10
  rw [Finset.mul_sum]
  congr 1
  exact Finset.sum_congr rfl fun i _ => by ring

/-- Helper for 7.1.19b: `(x - e₀)`-reflection sends the unit vector `x` to `e₀`. -/
private theorem hh_nv_x_I7_2_10 {n : ℕ} (x : Fin (n + 1 + 1) → ℝ) (hx : dot19b_I7_2_10 x x = 1) :
    hh19b_I7_2_10 (nv19b_I7_2_10 x) x = e19b_I7_2_10 n := by
  have hxe : dot19b_I7_2_10 x (e19b_I7_2_10 n) = x 0 := dot19b_e19b_I7_2_10 x
  have hee : dot19b_I7_2_10 (e19b_I7_2_10 n) (e19b_I7_2_10 n) = 1 := by
    rw [dot19b_e19b_I7_2_10]
    simp [e19b_I7_2_10]
  have hdot1 : dot19b_I7_2_10 x (nv19b_I7_2_10 x) = 1 - x 0 := by
    unfold nv19b_I7_2_10
    rw [dot19b_sub_right_I7_2_10, hx, hxe]
  have hQ : dot19b_I7_2_10 (nv19b_I7_2_10 x) (nv19b_I7_2_10 x) = 2 - 2 * x 0 := by
    unfold nv19b_I7_2_10
    rw [dot19b_sub_self_I7_2_10, hx, hxe, hee]
    ring
  by_cases h0 : x 0 = 1
  · have hz : dot19b_I7_2_10 (nv19b_I7_2_10 x) (nv19b_I7_2_10 x) = 0 := by rw [hQ, h0]; ring
    have hnv : ∀ i, nv19b_I7_2_10 x i = 0 := by
      have hterm : ∀ i ∈ (Finset.univ : Finset (Fin (n + 1 + 1))),
          0 ≤ nv19b_I7_2_10 x i * nv19b_I7_2_10 x i := fun i _ => mul_self_nonneg _
      have hsum := (Finset.sum_eq_zero_iff_of_nonneg hterm).1 (by
        unfold dot19b_I7_2_10 at hz
        exact hz)
      intro i
      exact mul_self_eq_zero.1 (hsum i (Finset.mem_univ i))
    funext i
    show x i - (2 * dot19b_I7_2_10 x (nv19b_I7_2_10 x) / dot19b_I7_2_10 (nv19b_I7_2_10 x) (nv19b_I7_2_10 x)) * nv19b_I7_2_10 x i = e19b_I7_2_10 n i
    have hi := hnv i
    rw [hi]
    have : x i = e19b_I7_2_10 n i := by
      unfold nv19b_I7_2_10 at hi
      linarith
    rw [mul_zero, sub_zero, this]
  · have hne : (2 - 2 * x 0) ≠ 0 := by
      intro h
      exact h0 (by linarith)
    have hcoef : 2 * dot19b_I7_2_10 x (nv19b_I7_2_10 x) / dot19b_I7_2_10 (nv19b_I7_2_10 x) (nv19b_I7_2_10 x) = 1 := by
      rw [hdot1, hQ, div_eq_one_iff_eq hne]
      ring
    funext i
    show x i - (2 * dot19b_I7_2_10 x (nv19b_I7_2_10 x) / dot19b_I7_2_10 (nv19b_I7_2_10 x) (nv19b_I7_2_10 x)) * nv19b_I7_2_10 x i = e19b_I7_2_10 n i
    rw [hcoef]
    unfold nv19b_I7_2_10
    ring

/-- Helper for 7.1.19b: the reflection `hh19b` of a vector `y` has `0`-th coordinate `⟨y, x⟩`. -/
private theorem hh_nv_zero_I7_2_10 {n : ℕ} (x y : Fin (n + 1 + 1) → ℝ) (hx : dot19b_I7_2_10 x x = 1) :
    hh19b_I7_2_10 (nv19b_I7_2_10 x) y 0 = dot19b_I7_2_10 y x := by
  have h1 := dot19b_hh_I7_2_10 (nv19b_I7_2_10 x) y x
  rw [hh_nv_x_I7_2_10 x hx, dot19b_e19b_I7_2_10] at h1
  exact h1

private theorem continuous_hh19b_I7_2_10 {m : ℕ} (u : Fin m → ℝ) : Continuous (hh19b_I7_2_10 u) := by
  unfold hh19b_I7_2_10 dot19b_I7_2_10
  fun_prop

private theorem dot19b_div_I7_2_10 {m : ℕ} (a : Fin m → ℝ) (s : ℝ) :
    dot19b_I7_2_10 (fun i => a i / s) (fun i => a i / s) = dot19b_I7_2_10 a a / (s * s) := by
  unfold dot19b_I7_2_10
  rw [Finset.sum_div]
  exact Finset.sum_congr rfl fun i _ => by ring

private theorem frontier_homeo19b_I7_2_10 {n : ℕ} (c : ℝ) (hc1 : -1 < c) (hc2 : c < 1)
    (nvec : Fin (n + 1 + 1) → ℝ) :
    Homeomorphic ↥{y : ↥(unitSphere (n + 1)) | hh19b_I7_2_10 nvec y.1 0 = c} ↥(unitSphere n) := by
  have hs2 : Real.sqrt (1 - c ^ 2) ^ 2 = 1 - c ^ 2 := Real.sq_sqrt (by nlinarith)
  have hs0 : 0 < Real.sqrt (1 - c ^ 2) := Real.sqrt_pos.2 (by nlinarith)
  set s : ℝ := Real.sqrt (1 - c ^ 2) with hsdef
  have hsz : s ≠ 0 := hs0.ne'
  have hss : s * s = 1 - c * c := by linear_combination hs2
  have memTo : ∀ p : ↥{y : ↥(unitSphere (n + 1)) | hh19b_I7_2_10 nvec y.1 0 = c},
      (fun i : Fin (n + 1) => hh19b_I7_2_10 nvec p.1.1 i.succ / s) ∈ unitSphere n := by
    intro p
    have hp : hh19b_I7_2_10 nvec p.1.1 0 = c := p.2
    have hdot : dot19b_I7_2_10 (hh19b_I7_2_10 nvec p.1.1) (hh19b_I7_2_10 nvec p.1.1) = 1 := by
      rw [dot19b_hh_I7_2_10]
      exact dot19b_of_mem_I7_2_10 p.1.2
    have hdot' := dot19b_succ_I7_2_10 (hh19b_I7_2_10 nvec p.1.1)
    rw [hdot, hp] at hdot'
    apply mem_of_dot19b_I7_2_10
    rw [dot19b_div_I7_2_10]
    have htail : dot19b_I7_2_10 (fun i => hh19b_I7_2_10 nvec p.1.1 i.succ) (fun i => hh19b_I7_2_10 nvec p.1.1 i.succ)
        = 1 - c * c := by linarith
    rw [htail, hss]
    exact div_self (by nlinarith)
  let Cv : (Fin (n + 1) → ℝ) → (Fin (n + 1 + 1) → ℝ) := fun v =>
    (Fin.cons c (fun i => s * v i) : Fin (n + 1 + 1) → ℝ)
  have memInv : ∀ v : ↥(unitSphere n), hh19b_I7_2_10 nvec (Cv v.1) ∈ unitSphere (n + 1) := by
    intro v
    apply mem_of_dot19b_I7_2_10
    rw [dot19b_hh_I7_2_10]
    have hv := dot19b_of_mem_I7_2_10 v.2
    show dot19b_I7_2_10 (Cv v.1) (Cv v.1) = 1
    simp only [Cv]
    rw [dot19b_cons_I7_2_10, hv]
    linear_combination hs2
  have condInv : ∀ v : ↥(unitSphere n), hh19b_I7_2_10 nvec (hh19b_I7_2_10 nvec (Cv v.1)) 0 = c := by
    intro v
    rw [hh19b_hh_I7_2_10]
    simp [Cv]
  have hCv : Continuous Cv := by
    refine Continuous.finCons continuous_const ?_
    exact continuous_pi fun i => continuous_const.mul (continuous_apply i)
  have hCvS : Continuous fun v : ↥(unitSphere n) => Cv v.1 :=
    hCv.comp continuous_subtypeVal
  have hC0 : ∀ p : ↥{y : ↥(unitSphere (n + 1)) | hh19b_I7_2_10 nvec y.1 0 = c},
      Cv (fun i : Fin (n + 1) => hh19b_I7_2_10 nvec p.1.1 i.succ / s) = hh19b_I7_2_10 nvec p.1.1 := by
    intro p
    have hp : hh19b_I7_2_10 nvec p.1.1 0 = c := p.2
    funext j
    refine Fin.cases ?_ (fun i => ?_) j
    · simp [Cv, hp]
    · simp only [Cv, Fin.cons_succ]
      field_simp
  have hcTo : Continuous fun p : ↥{y : ↥(unitSphere (n + 1)) | hh19b_I7_2_10 nvec y.1 0 = c} =>
      (fun i : Fin (n + 1) => hh19b_I7_2_10 nvec p.1.1 i.succ / s) := by
    refine continuous_pi fun i => ?_
    have h1 : Continuous fun p : ↥{y : ↥(unitSphere (n + 1)) | hh19b_I7_2_10 nvec y.1 0 = c} =>
        hh19b_I7_2_10 nvec p.1.1 := (continuous_hh19b_I7_2_10 nvec).comp (continuous_subtypeVal.comp continuous_subtypeVal)
    exact ((continuous_apply i.succ).comp h1).div_const s
  exact homeomorphic_iff_nonempty.2 ⟨{
    toFun := fun p => ⟨fun i => hh19b_I7_2_10 nvec p.1.1 i.succ / s, memTo p⟩
    invFun := fun v => ⟨⟨hh19b_I7_2_10 nvec (Cv v.1), memInv v⟩, condInv v⟩
    left_inv := fun p => by
      apply Subtype.ext
      apply Subtype.ext
      show hh19b_I7_2_10 nvec (Cv (fun i : Fin (n + 1) => hh19b_I7_2_10 nvec p.1.1 i.succ / s)) = p.1.1
      rw [hC0 p, hh19b_hh_I7_2_10]
    right_inv := fun v => by
      apply Subtype.ext
      funext i
      show hh19b_I7_2_10 nvec (hh19b_I7_2_10 nvec (Cv v.1)) i.succ / s = v.1 i
      rw [hh19b_hh_I7_2_10]
      simp only [Cv, Fin.cons_succ]
      field_simp
    continuous_toFun := Continuous.subtype_mk hcTo memTo
    continuous_invFun := Continuous.subtype_mk
      (Continuous.subtype_mk ((continuous_hh19b_I7_2_10 nvec).comp hCvS) memInv) condInv }⟩

/-- Helper for 7.1.19b: the clamped parameter `min (max u 0) ((1 - c) / 2)`, equal to `u` for small `u > 0`. -/
private noncomputable def kap19b_I7_2_10 (c u : ℝ) : ℝ := min (max u 0) ((1 - c) / 2)

/-- Helper for 7.1.19b: the scaling factor that keeps the curve on the sphere. -/
private noncomputable def rho19b_I7_2_10 (c u : ℝ) : ℝ :=
  Real.sqrt ((1 - (c + kap19b_I7_2_10 c u) ^ 2) / (1 - c ^ 2))

private theorem kap19b_nonneg_I7_2_10 {c : ℝ} (hc : c < 1) (u : ℝ) : 0 ≤ kap19b_I7_2_10 c u :=
  le_min (le_max_right _ _) (by linarith)

private theorem kap19b_le_I7_2_10 {c : ℝ} (u : ℝ) : kap19b_I7_2_10 c u ≤ (1 - c) / 2 :=
  min_le_right _ _

private theorem kap19b_zero_I7_2_10 {c : ℝ} (hc : c < 1) : kap19b_I7_2_10 c 0 = 0 := by
  unfold kap19b_I7_2_10
  rw [max_self]
  exact min_eq_left (by linarith)

private theorem kap19b_eq_I7_2_10 {c u : ℝ} (h0 : 0 < u) (h1 : u ≤ (1 - c) / 2) : kap19b_I7_2_10 c u = u := by
  unfold kap19b_I7_2_10
  rw [max_eq_left h0.le, min_eq_left h1]

private theorem kap19b_continuous_I7_2_10 (c : ℝ) : Continuous (fun u => kap19b_I7_2_10 c u) := by
  unfold kap19b_I7_2_10
  exact (continuous_id.max continuous_const).min continuous_const

private theorem rho19b_sq_I7_2_10 {c : ℝ} (hc1 : -1 < c) (hc2 : c < 1) (u : ℝ) :
    rho19b_I7_2_10 c u * rho19b_I7_2_10 c u * (1 - c ^ 2) = 1 - (c + kap19b_I7_2_10 c u) ^ 2 := by
  have hk0 := kap19b_nonneg_I7_2_10 hc2 u
  have hk1 := kap19b_le_I7_2_10 (c := c) u
  have hA : 0 ≤ 1 - (c + kap19b_I7_2_10 c u) ^ 2 := by nlinarith
  have hB : 0 < 1 - c ^ 2 := by nlinarith
  unfold rho19b_I7_2_10
  rw [Real.mul_self_sqrt (div_nonneg hA hB.le), div_mul_cancel₀ _ hB.ne']

private theorem rho19b_zero_I7_2_10 {c : ℝ} (hc1 : -1 < c) (hc2 : c < 1) : rho19b_I7_2_10 c 0 = 1 := by
  have hB : 0 < 1 - c ^ 2 := by nlinarith
  unfold rho19b_I7_2_10
  rw [kap19b_zero_I7_2_10 hc2]
  simp only [add_zero]
  rw [div_self (by nlinarith), Real.sqrt_one]

private theorem rho19b_continuous_I7_2_10 (c : ℝ) : Continuous (fun u => rho19b_I7_2_10 c u) := by
  unfold rho19b_I7_2_10
  have hk := kap19b_continuous_I7_2_10 c
  have h1 : Continuous fun u => (1 - (c + kap19b_I7_2_10 c u) ^ 2) / (1 - c ^ 2) := by
    refine Continuous.div_const ?_ _
    exact continuous_const.sub ((continuous_const.add hk).pow 2)
  exact Real.continuous_sqrt.comp h1

/-- Helper for 7.1.19b: points of the sphere level set `{y₀ = c}` are limits of points of the cap `{y₀ > c}`. -/
private theorem approx19b_I7_2_10 {n : ℕ} {c : ℝ} (hc1 : -1 < c) (hc2 : c < 1) (nvec : Fin (n + 1 + 1) → ℝ)
    (y : ↥(unitSphere (n + 1))) (hy : hh19b_I7_2_10 nvec y.1 0 = c) :
    y ∈ closure {z : ↥(unitSphere (n + 1)) | c < hh19b_I7_2_10 nvec z.1 0} := by
  have hw1 : dot19b_I7_2_10 (hh19b_I7_2_10 nvec y.1) (hh19b_I7_2_10 nvec y.1) = 1 := by
    rw [dot19b_hh_I7_2_10]
    exact dot19b_of_mem_I7_2_10 y.2
  have hw0 : hh19b_I7_2_10 nvec y.1 0 = c := hy
  have hwtail : dot19b_I7_2_10 (fun i => hh19b_I7_2_10 nvec y.1 i.succ) (fun i => hh19b_I7_2_10 nvec y.1 i.succ)
      = 1 - c * c := by
    have := dot19b_succ_I7_2_10 (hh19b_I7_2_10 nvec y.1)
    rw [hw1, hw0] at this
    linarith
  set w : Fin (n + 1 + 1) → ℝ := hh19b_I7_2_10 nvec y.1 with hwdef
  let C : ℝ → (Fin (n + 1 + 1) → ℝ) := fun u =>
    (Fin.cons (c + kap19b_I7_2_10 c u) (fun i : Fin (n + 1) => rho19b_I7_2_10 c u * w i.succ) : Fin (n + 1 + 1) → ℝ)
  have hdotC : ∀ u, dot19b_I7_2_10 (C u) (C u) = 1 := by
    intro u
    simp only [C]
    rw [dot19b_cons_I7_2_10, hwtail]
    linear_combination rho19b_sq_I7_2_10 hc1 hc2 u
  have memG : ∀ u, hh19b_I7_2_10 nvec (C u) ∈ unitSphere (n + 1) := fun u => by
    apply mem_of_dot19b_I7_2_10
    rw [dot19b_hh_I7_2_10, hdotC u]
  have hCc : Continuous C := by
    refine Continuous.finCons ((continuous_const).add (kap19b_continuous_I7_2_10 c)) ?_
    refine continuous_pi fun i => ?_
    exact (rho19b_continuous_I7_2_10 c).mul continuous_const
  let Γ : ℝ → ↥(unitSphere (n + 1)) := fun u => ⟨hh19b_I7_2_10 nvec (C u), memG u⟩
  have hΓc : Continuous Γ := Continuous.subtype_mk ((continuous_hh19b_I7_2_10 nvec).comp hCc) memG
  have hC0 : C 0 = w := by
    funext j
    refine Fin.cases ?_ (fun i => ?_) j
    · simp only [C, kap19b_zero_I7_2_10 hc2, add_zero, Fin.cons_zero]
      exact hw0.symm
    · simp only [C, Fin.cons_succ, rho19b_zero_I7_2_10 hc1 hc2, one_mul]
  have hΓ0 : Γ 0 = y := by
    apply Subtype.ext
    show hh19b_I7_2_10 nvec (C 0) = y.1
    rw [hC0, hwdef, hh19b_hh_I7_2_10]
  have htend : Filter.Tendsto Γ (nhdsWithin 0 (Set.Ioi 0)) (nhds y) := by
    have ht := hΓc.tendsto 0
    rw [hΓ0] at ht
    exact ht.mono_left nhdsWithin_le_nhds
  have hev : ∀ᶠ u in nhdsWithin (0 : ℝ) (Set.Ioi 0), Γ u ∈ {z : ↥(unitSphere (n + 1)) | c < hh19b_I7_2_10 nvec z.1 0} := by
    filter_upwards [Ioo_mem_nhdsGT (show (0 : ℝ) < (1 - c) / 2 by linarith)] with u hu
    show c < hh19b_I7_2_10 nvec (hh19b_I7_2_10 nvec (C u)) 0
    rw [hh19b_hh_I7_2_10]
    simp only [C, Fin.cons_zero]
    rw [kap19b_eq_I7_2_10 hu.1 hu.2.le]
    linarith [hu.1]
  exact mem_closure_of_tendsto htend hev

/-- Engelking 7.1.19b (helper): the sphere boundary claim for `S^{n+1}`, using the reflection that moves `x` to
the pole `e₀` and the cap `{y₀ > c}` there. -/
private theorem c7210_unitSphere_claim :
    ∀ (n : ℕ) (x : ↥(unitSphere (n + 1))) (V : Set ↥(unitSphere (n + 1))), IsNbhd x V →
      ∃ U : Set ↥(unitSphere (n + 1)), IsNbhd x U ∧ U ⊆ V ∧
        Homeomorphic ↥(frontier U) ↥(unitSphere n) := by
  intro n x V hV
  obtain ⟨hVo, hxV⟩ := hV
  obtain ⟨O, hO, hOV⟩ := isOpen_induced_iff.1 hVo
  have hxO : x.1 ∈ O := by
    rw [← hOV] at hxV
    exact hxV
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hO x.1 hxO
  set r : ℝ := min (δ / 2) 1 with hr
  have hr0 : 0 < r := lt_min (by linarith) one_pos
  have hrδ : r ≤ δ / 2 := min_le_left _ _
  have hr1 : r ≤ 1 := min_le_right _ _
  set c : ℝ := 1 - r ^ 2 / 2 with hc
  have hc1 : -1 < c := by nlinarith
  have hc2 : c < 1 := by nlinarith
  have hx1 : dot19b_I7_2_10 x.1 x.1 = 1 := dot19b_of_mem_I7_2_10 x.2
  have hcont : Continuous fun y : ↥(unitSphere (n + 1)) => hh19b_I7_2_10 (nv19b_I7_2_10 x.1) y.1 0 :=
    (continuous_apply 0).comp ((continuous_hh19b_I7_2_10 _).comp continuous_subtypeVal)
  refine ⟨{y : ↥(unitSphere (n + 1)) | c < hh19b_I7_2_10 (nv19b_I7_2_10 x.1) y.1 0}, ⟨?_, ?_⟩, ?_, ?_⟩
  · exact isOpen_lt continuous_const hcont
  · show c < hh19b_I7_2_10 (nv19b_I7_2_10 x.1) x.1 0
    rw [hh_nv_x_I7_2_10 x.1 hx1]
    have h0 : e19b_I7_2_10 n 0 = 1 := by simp [e19b_I7_2_10]
    rw [h0]
    exact hc2
  · intro y hy
    have hy' : c < hh19b_I7_2_10 (nv19b_I7_2_10 x.1) y.1 0 := hy
    rw [hh_nv_zero_I7_2_10 x.1 y.1 hx1] at hy'
    rw [← hOV]
    apply hball
    rw [Metric.mem_ball, dist_pi_lt_iff hδ]
    intro i
    rw [Real.dist_eq]
    have hy1 : dot19b_I7_2_10 y.1 y.1 = 1 := dot19b_of_mem_I7_2_10 y.2
    have hsum : ∑ j, (y.1 j - x.1 j) ^ 2 = 2 - 2 * dot19b_I7_2_10 y.1 x.1 := by
      rw [dot19b_sub_sq_I7_2_10, hy1, hx1]
      ring
    have hi : (y.1 i - x.1 i) ^ 2 ≤ ∑ j, (y.1 j - x.1 j) ^ 2 :=
      Finset.single_le_sum (f := fun j => (y.1 j - x.1 j) ^ 2) (fun j _ => sq_nonneg _)
        (Finset.mem_univ i)
    have hlt : (y.1 i - x.1 i) ^ 2 < r ^ 2 := by linarith
    have habs : |y.1 i - x.1 i| < r := abs_lt_of_sq_lt_sq hlt hr0.le
    linarith
  · have hfr : frontier {y : ↥(unitSphere (n + 1)) | c < hh19b_I7_2_10 (nv19b_I7_2_10 x.1) y.1 0}
        = {y : ↥(unitSphere (n + 1)) | hh19b_I7_2_10 (nv19b_I7_2_10 x.1) y.1 0 = c} :=
      frontier_gt_eq_19b_I7_2_10 hcont c (fun y hy => approx19b_I7_2_10 hc1 hc2 (nv19b_I7_2_10 x.1) y hy)
    rw [hfr]
    exact frontier_homeo19b_I7_2_10 c hc1 hc2 (nv19b_I7_2_10 x.1)



/-! Upper bounds `ind ≤ n` for `ℝⁿ`, `Sⁿ`, `Iⁿ`; then `dim ≤ ind` for Lindelöf spaces (7.2.7). -/

/-- The Euclidean line maps into the closed unit interval by a rescaled order isomorphism onto `(-1, 1)`. -/
private noncomputable def c7210_toI (t : ℝ) : ℝ := (((orderIsoIooNegOneOne ℝ) t : ℝ) + 1) / 2

private lemma c7210_toI_mem (t : ℝ) : c7210_toI t ∈ unitInterval := by
  obtain ⟨h1, h2⟩ := ((orderIsoIooNegOneOne ℝ) t).2
  show (0 : ℝ) ≤ c7210_toI t ∧ c7210_toI t ≤ 1
  unfold c7210_toI
  constructor <;> linarith

private lemma c7210_isEmbedding_toI : Topology.IsEmbedding c7210_toI := by
  have h1 : Topology.IsEmbedding (fun t : ℝ => ((orderIsoIooNegOneOne ℝ) t : ℝ)) :=
    Topology.IsEmbedding.subtypeVal.comp (orderIsoIooNegOneOne ℝ).toHomeomorph.isEmbedding
  have h2 : Topology.IsEmbedding (fun s : ℝ => (s + 1) / 2) := by
    have e : (fun s : ℝ => (s + 1) / 2) = (fun s : ℝ => (1 / 2 : ℝ) * s) ∘ (fun s : ℝ => s + 1) := by
      funext s
      simp only [Function.comp]
      ring
    rw [e]
    exact (Homeomorph.mulLeft₀ (1 / 2 : ℝ) (by norm_num)).isEmbedding.comp
      (Homeomorph.addRight (1 : ℝ)).isEmbedding
  exact h2.comp h1

private lemma c7210_isEmbedding_toI_unitInterval :
    Topology.IsEmbedding (Set.codRestrict c7210_toI unitInterval c7210_toI_mem) :=
  c7210_isEmbedding_toI.codRestrict unitInterval c7210_toI_mem

/-- The coordinatewise embedding of `ℝⁿ` into the cube `Iⁿ`. -/
private noncomputable def c7210_F (n : ℕ) : (Fin n → ℝ) → (Fin n → unitInterval) :=
  fun x i => Set.codRestrict c7210_toI unitInterval c7210_toI_mem (x i)

private lemma c7210_isEmbedding_F (n : ℕ) : Topology.IsEmbedding (c7210_F n) :=
  Topology.IsEmbedding.piMap (fun _ => c7210_isEmbedding_toI_unitInterval)

/-- `ind ℝⁿ ≤ n`: `ℝⁿ` is homeomorphic to a subspace of the cube `Iⁿ`, and `ind Iⁿ ≤ n`. -/
private lemma c7210_ind_euclidean_le (n : ℕ) : ind (Fin n → ℝ) ≤ ((n : ℤ) : WithTop ℤ) := by
  have hhom : Homeomorphic (Fin n → ℝ) ↥(Set.range (c7210_F n)) :=
    homeomorphic_iff_nonempty.2 ⟨(c7210_isEmbedding_F n).toHomeomorph⟩
  have hregR : IsRegularSpace (Fin n → ℝ) := isRegularSpace_iff_t3Space.2 inferInstance
  have hregI : IsRegularSpace (Fin n → unitInterval) := isRegularSpace_iff_t3Space.2 inferInstance
  rw [ind_eq_of_homeomorphic hregR hhom]
  exact (ind_subspace_le_ind hregI _).trans (ind_unitCube_le n)

/-- The unit `n`-sphere is compact, as a closed and bounded subset of `ℝ^{n+1}`. -/
private lemma c7210_unitSphere_compact (n : ℕ) : CompactSpace ↥(unitSphere n) := by
  refine isCompact_iff_compactSpace.1 (Metric.isCompact_of_isClosed_isBounded ?_ ?_)
  · show IsClosed {x : Fin (n + 1) → ℝ | ∑ i, x i ^ 2 = 1}
    exact isClosed_eq (by fun_prop) continuous_const
  · refine isBounded_iff_forall_norm_le.2 ⟨1, fun x hx => ?_⟩
    have hx' : ∑ i, x i ^ 2 = 1 := hx
    rw [pi_norm_le_iff_of_nonneg zero_le_one]
    intro i
    have hi : x i ^ 2 ≤ 1 := by
      rw [← hx']
      exact Finset.single_le_sum (f := fun j => x j ^ 2) (fun j _ => sq_nonneg _) (Finset.mem_univ i)
    rw [Real.norm_eq_abs, abs_le]
    constructor <;> nlinarith

private lemma c7210_isLindelofSpace_sphere (n : ℕ) : IsLindelofSpace ↥(unitSphere n) := by
  have := c7210_unitSphere_compact n
  exact isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩

private lemma c7210_isLindelofSpace_pi_real (n : ℕ) : IsLindelofSpace (Fin n → ℝ) :=
  isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩

private lemma c7210_isLindelofSpace_cube (n : ℕ) : IsLindelofSpace (Fin n → unitInterval) :=
  isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩

/-- `ind Sⁿ ≤ n`, from 7.1.19b applied to the boundary claim above. -/
private lemma c7210_ind_sphere_le (n : ℕ) : ind ↥(unitSphere n) ≤ ((n : ℤ) : WithTop ℤ) :=
  ind_unitSphere_le n c7210_unitSphere_claim

/-- Engelking 7.2.10. For every natural number `n`, the covering dimension of Euclidean space `ℝⁿ` is at most `n`. -/
theorem dim_euclidean_space_le (n : ℕ) : dim (Fin n → ℝ) ≤ ((n : ℤ) : WithTop ℤ) :=
  (dim_le_ind_of_isLindelofSpace (c7210_isLindelofSpace_pi_real n)).trans (c7210_ind_euclidean_le n)

/-- Engelking 7.2.10. For every natural number `n`, the covering dimension of the unit `n`-sphere `Sⁿ` is at most `n`. -/
theorem dim_unitSphere_le (n : ℕ) : dim ↥(unitSphere n) ≤ ((n : ℤ) : WithTop ℤ) :=
  (dim_le_ind_of_isLindelofSpace (c7210_isLindelofSpace_sphere n)).trans (c7210_ind_sphere_le n)

/-- Engelking 7.2.10. For every natural number `n`, the covering dimension of the unit `n`-cube `Iⁿ` is at most `n`. -/
theorem dim_unitCube_le (n : ℕ) : dim (Fin n → unitInterval) ≤ ((n : ℤ) : WithTop ℤ) :=
  (dim_le_ind_of_isLindelofSpace (c7210_isLindelofSpace_cube n)).trans (ind_unitCube_le n)

end Engelking

end I7_2_10

section I7_2_11

open Set Topology
namespace Engelking

/-! Helpers for Example 7.2.11. The points of `Q_0^n` are the points of `ℝ^n` with no irrational coordinate.
Each `Q_0^n` has a base of clopen sets (boxes with irrational endpoints), it is second countable hence Lindelöf,
so `ind = 0` and, by 7.1.11, `dim = 0`. -/

/-- A point lies in `Q_0^n` iff none of its coordinates is irrational. -/
private lemma c27211_mem_zero_iff {n : ℕ} {x : Fin n → ℝ} :
    x ∈ QmnSet 0 n ↔ ∀ i, ¬ Irrational (x i) := by
  rw [mem_QmnSet_iff, Set.ncard_eq_zero, Set.eq_empty_iff_forall_notMem]
  simp

/-- A real number which is not irrational is rational. -/
private lemma c27211_rat {y : ℝ} (hy : ¬ Irrational y) : y ∈ Set.range ((↑) : ℚ → ℝ) := by
  simpa [Irrational] using hy

/-- A rational number differs from an irrational number. -/
private lemma c27211_ne {y a : ℝ} (hy : ¬ Irrational y) (ha : Irrational a) : y ≠ a := by
  rintro rfl
  exact ha (c27211_rat hy)

/-- Membership of `y` in `Q_0^n` makes strict and non-strict box conditions with irrational endpoints agree. -/
private lemma c27211_box_iff {n : ℕ} (a b : Fin n → ℝ) (ha : ∀ i, Irrational (a i))
    (hb : ∀ i, Irrational (b i)) (y : Fin n → ℝ) (hy : y ∈ QmnSet 0 n) :
    (∀ i, a i < y i ∧ y i < b i) ↔ (∀ i, a i ≤ y i ∧ y i ≤ b i) := by
  have hy' := c27211_mem_zero_iff.1 hy
  constructor
  · intro h i
    exact ⟨(h i).1.le, (h i).2.le⟩
  · intro h i
    exact ⟨lt_of_le_of_ne (h i).1 (c27211_ne (hy' i) (ha i)).symm,
      lt_of_le_of_ne (h i).2 (c27211_ne (hy' i) (hb i))⟩

/-- Around any point of an open set `O ⊆ ℝ^n` there is a box with irrational endpoints inside `O`. -/
private lemma c27211_box {n : ℕ} (x : Fin n → ℝ) {O : Set (Fin n → ℝ)} (hO : IsOpen O) (hx : x ∈ O) :
    ∃ a b : Fin n → ℝ, (∀ i, Irrational (a i)) ∧ (∀ i, Irrational (b i)) ∧
      (∀ i, a i < x i) ∧ (∀ i, x i < b i) ∧
      Set.univ.pi (fun i => Set.Ioo (a i) (b i)) ⊆ O := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hO x hx
  have h1 : ∀ i, ∃ r : ℝ, Irrational r ∧ x i - ε < r ∧ r < x i := fun i =>
    exists_irrational_btwn (by linarith)
  have h2 : ∀ i, ∃ r : ℝ, Irrational r ∧ x i < r ∧ r < x i + ε := fun i =>
    exists_irrational_btwn (by linarith)
  choose a ha hal har using h1
  choose b hb hbl hbr using h2
  refine ⟨a, b, ha, hb, fun i => har i, fun i => hbl i, ?_⟩
  intro y hy
  apply hball
  rw [Metric.mem_ball, dist_pi_lt_iff hε]
  intro i
  have hyi := Set.mem_Ioo.1 (Set.mem_univ_pi.1 hy i)
  rw [Real.dist_eq, abs_sub_lt_iff]
  constructor
  · linarith [hyi.2, hbr i]
  · linarith [hyi.1, hal i]

/-- `Q_0^n` has a base of clopen sets: every neighbourhood of a point contains a clopen neighbourhood. -/
private lemma c27211_clopen_base (n : ℕ) (x : ↥(QmnSet 0 n)) (V : Set ↥(QmnSet 0 n)) (hV : IsNbhd x V) :
    ∃ U : Set ↥(QmnSet 0 n), IsNbhd x U ∧ U ⊆ V ∧ IsClopen U := by
  obtain ⟨hVo, hxV⟩ := hV
  obtain ⟨O, hO, hOV⟩ := isOpen_induced_iff.1 hVo
  have hxO : x.1 ∈ O := by
    rw [← hOV] at hxV
    exact hxV
  obtain ⟨a, b, ha, hb, hxa, hxb, hsub⟩ := c27211_box x.1 hO hxO
  set U : Set ↥(QmnSet 0 n) := Subtype.val ⁻¹' (Set.univ.pi fun i => Set.Ioo (a i) (b i)) with hUdef
  have hUo : IsOpen U :=
    (isOpen_set_pi Set.finite_univ (fun i _ => isOpen_Ioo)).preimage continuous_subtypeVal
  have hset : U = Subtype.val ⁻¹' (Set.univ.pi fun i => Set.Icc (a i) (b i)) := by
    ext y
    simp only [hUdef, Set.mem_preimage, Set.mem_univ_pi, Set.mem_Ioo, Set.mem_Icc]
    exact c27211_box_iff a b ha hb y.1 y.2
  have hUc : IsClosed U := by
    rw [hset]
    exact (isClosed_set_pi fun i _ => isClosed_Icc).preimage continuous_subtypeVal
  refine ⟨U, ⟨hUo, ?_⟩, ?_, ⟨hUc, hUo⟩⟩
  · exact Set.mem_univ_pi.2 fun i => ⟨hxa i, hxb i⟩
  · intro y hy
    rw [← hOV]
    exact hsub hy

/-- Level `1` of `IndLEShift` holds for `Q_0^n`: the clopen neighbourhoods have empty frontier. -/
private lemma c27211_indLEShift_one (n : ℕ) : IndLEShift 1 ↥(QmnSet 0 n) := by
  intro x V hV
  obtain ⟨U, hU, hUV, hC⟩ := c27211_clopen_base n x V hV
  exact ⟨U, hU, hUV, Set.isEmpty_coe_sort.2 (_root_.isClopen_iff_frontier_eq_empty.1 hC)⟩

/-- The level value of any predicate is at least `-1`. -/
private lemma c27211_levelValue_ge (P : ℕ → Prop) :
    ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  classical
  unfold levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    have := Nat.zero_le (Nat.find h)
    omega
  · exact le_top

/-- A value in `WithTop ℤ` which is at most `0`, at least `-1` and not `-1` equals `0`. -/
private lemma c27211_eq_zero_of_bounds (v : WithTop ℤ) (h1 : v ≤ ((0 : ℤ) : WithTop ℤ))
    (h2 : ((-1 : ℤ) : WithTop ℤ) ≤ v) (h3 : v ≠ ((-1 : ℤ) : WithTop ℤ)) :
    v = ((0 : ℤ) : WithTop ℤ) := by
  induction v using WithTop.recTopCoe with
  | top => simp at h1
  | coe m =>
    have hm1 : (-1 : ℤ) ≤ m := by exact_mod_cast h2
    have hm0 : m ≤ 0 := by exact_mod_cast h1
    have hmne : m ≠ -1 := fun e => h3 (by rw [e])
    have hm : m = 0 := by omega
    rw [hm]

/-- `Q_0^n` has `ind` equal to `0`. -/
private lemma c27211_ind_eq_zero (n : ℕ) : ind ↥(QmnSet 0 n) = ((0 : ℤ) : WithTop ℤ) := by
  have hne : Nonempty ↥(QmnSet 0 n) :=
    ⟨⟨0, c27211_mem_zero_iff.2 fun i h => h ⟨0, by simp⟩⟩⟩
  have hle : ind ↥(QmnSet 0 n) ≤ ((0 : ℕ) : WithTop ℤ) := (ind_le_iff _ 0).2 (c27211_indLEShift_one n)
  have hge : ((-1 : ℤ) : WithTop ℤ) ≤ ind ↥(QmnSet 0 n) := c27211_levelValue_ge _
  have hne1 : ind ↥(QmnSet 0 n) ≠ ((-1 : ℤ) : WithTop ℤ) := by
    intro h
    obtain ⟨x⟩ := hne
    exact (ind_eq_neg_one_iff _).1 h |>.elim x
  exact c27211_eq_zero_of_bounds _ (by simpa using hle) hge hne1

/-- Engelking 7.2.11 (the case `m = 0`, which the book takes from 6.2.18): the subspace `Q_0^n` of `ℝ^n`,
consisting of the points with no irrational coordinate, has covering dimension `0`, for every `n ≥ 1`. -/
theorem dim_QmnSet_zero_eq_zero (n : ℕ) (hn : 1 ≤ n) :
    dim ↥(QmnSet 0 n) = ((0 : ℤ) : WithTop ℤ) := by
  have _hn1 := hn
  have hL : IsLindelofSpace ↥(QmnSet 0 n) := isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩
  exact (isLindelofSpace_ind_eq_zero_iff_dim_eq_zero hL).1 (c27211_ind_eq_zero n)

/-- A rational number is not irrational. -/
private lemma c27211_not_irr_rat (r : ℚ) : ¬ Irrational (r : ℝ) := fun h => h ⟨r, rfl⟩

/-- Every real number which is not irrational has a rational representative (chosen coordinatewise). -/
private lemma c27211_choose_rat {n : ℕ} (z : Fin n → ℝ) :
    ∃ q : Fin n → ℚ, ∀ i, ¬ Irrational (z i) → (q i : ℝ) = z i := by
  have h : ∀ i, ∃ r : ℚ, ¬ Irrational (z i) → (r : ℝ) = z i := by
    intro i
    by_cases hi : Irrational (z i)
    · exact ⟨0, fun h' => absurd hi h'⟩
    · obtain ⟨r, hr⟩ := c27211_rat hi
      exact ⟨r, fun _ => hr⟩
  choose q hq using h
  exact ⟨q, hq⟩

/-- The coordinates of `z` which are rational. -/
private noncomputable def c27211_ratCoords {n : ℕ} (z : Fin n → ℝ) : Finset (Fin n) :=
  open scoped Classical in Finset.univ.filter (fun i => ¬ Irrational (z i))

/-- Membership in `c27211_ratCoords`. -/
private lemma c27211_mem_ratCoords {n : ℕ} {z : Fin n → ℝ} {i : Fin n} :
    i ∈ c27211_ratCoords z ↔ ¬ Irrational (z i) := by
  unfold c27211_ratCoords
  simp

/-- A point of `Q_m^n` has exactly `n - m` rational coordinates. -/
private lemma c27211_card_ratCoords {n m : ℕ} {z : Fin n → ℝ} (hz : z ∈ QmnSet m n) :
    (c27211_ratCoords z).card = n - m := by
  have hset : ((c27211_ratCoords z : Finset (Fin n)) : Set (Fin n)) = {i : Fin n | Irrational (z i)}ᶜ := by
    ext i
    simp [c27211_mem_ratCoords]
  have h1 : {i : Fin n | Irrational (z i)}.ncard = m := hz
  have h2 := Set.ncard_add_ncard_compl {i : Fin n | Irrational (z i)}
  rw [Nat.card_eq_fintype_card, Fintype.card_fin] at h2
  rw [← Set.ncard_coe_finset, hset]
  omega

/-- If `z ∈ Q_m^n` has rational coordinates on `J` and `#J = n - m`, the other coordinates are irrational. -/
private lemma c27211_irr_of_notMem {n m : ℕ} {z : Fin n → ℝ} {J : Finset (Fin n)} (hz : z ∈ QmnSet m n)
    (hJ : J.card = n - m) (hmn : m ≤ n) (hrat : ∀ i ∈ J, ¬ Irrational (z i)) :
    ∀ i, i ∉ J → Irrational (z i) := by
  intro i hi
  have h1 : {j : Fin n | Irrational (z j)}.ncard = m := hz
  have hsub : {j : Fin n | Irrational (z j)} ⊆ ((Finset.univ \ J : Finset (Fin n)) : Set (Fin n)) := by
    intro j hj
    rw [Finset.mem_coe, Finset.mem_sdiff]
    exact ⟨Finset.mem_univ _, fun hjJ => hrat j hjJ hj⟩
  have hcard : ((Finset.univ \ J : Finset (Fin n)) : Set (Fin n)).ncard = m := by
    rw [Set.ncard_coe_finset, Finset.card_univ_sdiff, Fintype.card_fin, hJ]
    omega
  have heq := Set.eq_of_subset_of_ncard_le hsub (by omega)
  have hi' : i ∈ ((Finset.univ \ J : Finset (Fin n)) : Set (Fin n)) :=
    Finset.mem_coe.2 (Finset.mem_sdiff.2 ⟨Finset.mem_univ _, hi⟩)
  rw [← heq] at hi'
  exact hi'

/-- The point with irrational coordinates off `J` and zero on `J` lies in `Q_m^n` when `#J = n - m`. -/
private lemma c27211_mem_of_card {n m : ℕ} (J : Finset (Fin n)) (hJ : J.card = n - m) (hmn : m ≤ n) :
    (fun i => if i ∈ J then (0 : ℝ) else Real.sqrt 2) ∈ QmnSet m n := by
  classical
  show {i : Fin n | Irrational ((fun i => if i ∈ J then (0 : ℝ) else Real.sqrt 2) i)}.ncard = m
  have h2 : {i : Fin n | Irrational ((fun i => if i ∈ J then (0 : ℝ) else Real.sqrt 2) i)} =
      ((Finset.univ \ J : Finset (Fin n)) : Set (Fin n)) := by
    ext i
    by_cases hi : i ∈ J
    · simp [hi]
    · simp [hi, irrational_sqrt_two]
  rw [h2, Set.ncard_coe_finset, Finset.card_univ_sdiff, Fintype.card_fin, hJ]
  omega

/-- The piece of `Q_m^n` on which the coordinates in `J` take the prescribed rational values. -/
private def c27211_piece {n m : ℕ} (p : {J : Finset (Fin n) // J.card = n - m} × (Fin n → ℚ)) :
    Set ↥(QmnSet m n) :=
  {x | ∀ i ∈ p.1.1, x.1 i = (p.2 i : ℝ)}

private lemma c27211_piece_iff {n m : ℕ} {p : {J : Finset (Fin n) // J.card = n - m} × (Fin n → ℚ)}
    {z : ↥(QmnSet m n)} : z ∈ c27211_piece p ↔ ∀ i ∈ p.1.1, z.1 i = (p.2 i : ℝ) :=
  Iff.rfl

private lemma c27211_piece_closed {n m : ℕ} (p : {J : Finset (Fin n) // J.card = n - m} × (Fin n → ℚ)) :
    IsClosed (c27211_piece p) := by
  have : c27211_piece p = ⋂ i, ⋂ (_ : i ∈ p.1.1), {x : ↥(QmnSet m n) | x.1 i = (p.2 i : ℝ)} := by
    ext x
    simp [c27211_piece]
  rw [this]
  exact isClosed_iInter fun i => isClosed_iInter fun _ =>
    isClosed_eq ((continuous_apply i).comp continuous_subtypeVal) continuous_const

/-- The clopen-base property gives `ind ≤ 0`, hence for Lindelöf spaces `dim ≤ 0`. -/
private lemma c27211_indLEShift_of_clopen {Y : Type} [TopologicalSpace Y]
    (hcl : ∀ (x : Y) (V : Set Y), IsNbhd x V → ∃ U : Set Y, IsNbhd x U ∧ U ⊆ V ∧ IsClopen U) :
    IndLEShift 1 Y := by
  intro x V hV
  obtain ⟨U, hU, hUV, hC⟩ := hcl x V hV
  exact ⟨U, hU, hUV, Set.isEmpty_coe_sort.2 (_root_.isClopen_iff_frontier_eq_empty.1 hC)⟩

/-- A Lindelöf space with a base of clopen sets has `dim ≤ 0`. -/
private lemma c27211_dim_le_zero {Y : Type} [TopologicalSpace Y] (hL : IsLindelofSpace Y)
    (hcl : ∀ (x : Y) (V : Set Y), IsNbhd x V → ∃ U : Set Y, IsNbhd x U ∧ U ⊆ V ∧ IsClopen U) :
    dim Y ≤ ((0 : ℤ) : WithTop ℤ) := by
  classical
  by_cases hne : Nonempty Y
  · have hind : ind Y ≤ ((0 : ℕ) : WithTop ℤ) := (ind_le_iff Y 0).2 (c27211_indLEShift_of_clopen hcl)
    have hge : ((-1 : ℤ) : WithTop ℤ) ≤ ind Y := c27211_levelValue_ge _
    have hne1 : ind Y ≠ ((-1 : ℤ) : WithTop ℤ) := by
      intro h
      obtain ⟨x⟩ := hne
      exact ((ind_eq_neg_one_iff Y).1 h).elim x
    have h0 : ind Y = ((0 : ℤ) : WithTop ℤ) :=
      c27211_eq_zero_of_bounds _ (by simpa using hind) hge hne1
    exact le_of_eq ((isLindelofSpace_ind_eq_zero_iff_dim_eq_zero hL).1 h0)
  · have hE : IsEmpty Y := not_nonempty_iff.1 hne
    exact ((dim_eq_neg_one_iff Y).2 ((dimLE_neg_one_iff Y).2 hE)).le.trans
      (WithTop.coe_le_coe.2 (by norm_num))

/-- Box criterion: if the points of `Y` are embedded in `ℝ^n` and every point has a small box
(with endpoints avoiding all coordinates of all points) then the sets `g⁻¹ box` form a clopen base. -/
private lemma c27211_clopen_of_box {n : ℕ} {Y : Type} [TopologicalSpace Y] (g : Y → (Fin n → ℝ))
    (hg : Topology.IsInducing g)
    (hbox : ∀ (y : Y) (O : Set (Fin n → ℝ)), IsOpen O → g y ∈ O →
      ∃ a b : Fin n → ℝ, (∀ i, a i < g y i ∧ g y i < b i) ∧
        Set.univ.pi (fun i => Set.Ioo (a i) (b i)) ⊆ O ∧
        ∀ z : Y, ∀ i, g z i ≠ a i ∧ g z i ≠ b i) :
    ∀ (x : Y) (V : Set Y), IsNbhd x V → ∃ U : Set Y, IsNbhd x U ∧ U ⊆ V ∧ IsClopen U := by
  intro x V hV
  obtain ⟨hVo, hxV⟩ := hV
  obtain ⟨O, hO, hOV⟩ := hg.isOpen_iff.1 hVo
  have hxO : g x ∈ O := by
    rw [← hOV] at hxV
    exact hxV
  obtain ⟨a, b, hab, hsub, hne⟩ := hbox x O hO hxO
  have hBo : IsOpen (Set.univ.pi fun i => Set.Ioo (a i) (b i)) :=
    isOpen_set_pi Set.finite_univ (fun i _ => isOpen_Ioo)
  have hBc : IsClosed (Set.univ.pi fun i => Set.Icc (a i) (b i)) :=
    isClosed_set_pi fun i _ => isClosed_Icc
  have hset : g ⁻¹' (Set.univ.pi fun i => Set.Ioo (a i) (b i)) =
      g ⁻¹' (Set.univ.pi fun i => Set.Icc (a i) (b i)) := by
    ext z
    simp only [Set.mem_preimage, Set.mem_univ_pi, Set.mem_Ioo, Set.mem_Icc]
    constructor
    · intro h i
      exact ⟨(h i).1.le, (h i).2.le⟩
    · intro h i
      exact ⟨lt_of_le_of_ne (h i).1 (hne z i).1.symm, lt_of_le_of_ne (h i).2 (hne z i).2⟩
  refine ⟨g ⁻¹' (Set.univ.pi fun i => Set.Ioo (a i) (b i)), ⟨hBo.preimage hg.continuous, ?_⟩, ?_,
    ⟨?_, hBo.preimage hg.continuous⟩⟩
  · exact Set.mem_univ_pi.2 fun i => ⟨(hab i).1, (hab i).2⟩
  · intro z hz
    rw [← hOV]
    exact hsub hz
  · rw [hset]
    exact hBc.preimage hg.continuous

/-- Each piece `{x ∈ Q_m^n : x_j = q_j for j ∈ J}` (with `#J = n - m`) has covering dimension at most `0`:
its other `m` coordinates are forced to be irrational, and the box argument gives a clopen base. -/
private lemma c27211_piece_dim {n m : ℕ} (hmn : m ≤ n)
    (p : {J : Finset (Fin n) // J.card = n - m} × (Fin n → ℚ)) :
    dim ↥(c27211_piece p) ≤ ((0 : ℤ) : WithTop ℤ) := by
  have hL : IsLindelofSpace ↥(c27211_piece p) :=
    isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩
  have hg : Topology.IsInducing (fun y : ↥(c27211_piece p) => y.1.1) :=
    Topology.IsInducing.subtypeVal.comp Topology.IsInducing.subtypeVal
  have hbox : ∀ (y : ↥(c27211_piece p)) (O : Set (Fin n → ℝ)), IsOpen O → y.1.1 ∈ O →
      ∃ a b : Fin n → ℝ, (∀ i, a i < y.1.1 i ∧ y.1.1 i < b i) ∧
        Set.univ.pi (fun i => Set.Ioo (a i) (b i)) ⊆ O ∧
        ∀ z : ↥(c27211_piece p), ∀ i, z.1.1 i ≠ a i ∧ z.1.1 i ≠ b i := by
    intro y O hO hyO
    have hyq : ∀ i ∈ p.1.1, y.1.1 i = (p.2 i : ℝ) := c27211_piece_iff.1 y.2
    have hirr : ∀ z : ↥(c27211_piece p), ∀ i, i ∉ p.1.1 → Irrational (z.1.1 i) := fun z =>
      c27211_irr_of_notMem z.1.2 p.1.2 hmn (fun i hi => by
        rw [c27211_piece_iff.1 z.2 i hi]
        exact c27211_not_irr_rat _)
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hO _ hyO
    have hA : ∀ i, ∃ r : ℚ, y.1.1 i - ε < r ∧ (r : ℝ) < y.1.1 i :=
      fun i => exists_rat_btwn (by linarith)
    have hB : ∀ i, ∃ r : ℚ, y.1.1 i < r ∧ (r : ℝ) < y.1.1 i + ε :=
      fun i => exists_rat_btwn (by linarith)
    choose a ha using hA
    choose b hb using hB
    refine ⟨fun i => (a i : ℝ), fun i => (b i : ℝ), fun i => ⟨(ha i).2, (hb i).1⟩, ?_, ?_⟩
    · intro w hw
      apply hball
      rw [Metric.mem_ball, dist_pi_lt_iff hε]
      intro i
      have hwi := Set.mem_univ_pi.1 hw i
      have h1 : (a i : ℝ) < w i := hwi.1
      have h2 : w i < (b i : ℝ) := hwi.2
      rw [Real.dist_eq, abs_sub_lt_iff]
      constructor <;> linarith [(ha i).1, (hb i).2]
    · intro z i
      dsimp only
      by_cases hi : i ∈ p.1.1
      · have hz : z.1.1 i = (p.2 i : ℝ) := c27211_piece_iff.1 z.2 i hi
        have hy : y.1.1 i = (p.2 i : ℝ) := hyq i hi
        constructor
        · intro h
          linarith [(ha i).2]
        · intro h
          linarith [(hb i).1]
      · have hr := hirr z i hi
        constructor
        · intro h
          rw [h] at hr
          exact c27211_not_irr_rat _ hr
        · intro h
          rw [h] at hr
          exact c27211_not_irr_rat _ hr
  exact c27211_dim_le_zero hL (c27211_clopen_of_box _ hg hbox)

/-- Engelking 7.2.11: for natural numbers `m < n`, the subspace `Q_m^n` of `ℝ^n`, consisting of the points with
exactly `m` irrational coordinates, has covering dimension `0`. -/
theorem dim_QmnSet_eq_zero_of_lt (m n : ℕ) (hmn : m < n) :
    dim ↥(QmnSet m n) = ((0 : ℤ) : WithTop ℤ) := by
  have hmn' : m ≤ n := hmn.le
  -- the index set of the pieces: a set `J` of `n - m` coordinates together with rational values
  have hne : Nonempty ({J : Finset (Fin n) // J.card = n - m} × (Fin n → ℚ)) := by
    obtain ⟨J, -, hJ⟩ := Finset.exists_subset_card_eq (s := (Finset.univ : Finset (Fin n)))
      (n := n - m) (by rw [Finset.card_univ, Fintype.card_fin]; exact Nat.sub_le n m)
    exact ⟨(⟨J, hJ⟩, fun _ => 0)⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat ({J : Finset (Fin n) // J.card = n - m} × (Fin n → ℚ))
  -- every point of `Q_m^n` lies in the piece indexed by its rational coordinates
  have hidx : ∀ x : ↥(QmnSet m n), ∃ p : {J : Finset (Fin n) // J.card = n - m} × (Fin n → ℚ),
      x ∈ c27211_piece p := by
    intro x
    obtain ⟨q, hq⟩ := c27211_choose_rat x.1
    refine ⟨(⟨c27211_ratCoords x.1, c27211_card_ratCoords x.2⟩, q), ?_⟩
    rw [c27211_piece_iff]
    intro i hi
    exact (hq i (c27211_mem_ratCoords.1 hi)).symm
  have hcov : IsClosedCover (fun k => c27211_piece (f k)) := by
    refine ⟨?_, fun k => c27211_piece_closed (f k)⟩
    ext x
    simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
    obtain ⟨p, hp⟩ := hidx x
    obtain ⟨k, hk⟩ := hf p
    exact ⟨k, by rw [hk]; exact hp⟩
  have hdim : ∀ k, dim ↥(c27211_piece (f k)) ≤ ((0 : ℕ) : ℤ) := fun k => by
    simpa using c27211_piece_dim hmn' (f k)
  have hX : IsNormalSpace ↥(QmnSet m n) := isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have hle : dim ↥(QmnSet m n) ≤ ((0 : ℤ) : WithTop ℤ) := by
    have := dim_le_of_countable_closed_cover_of_normal hX 0 (fun k => c27211_piece (f k)) hcov hdim
    simpa using this
  -- lower bound: the space is nonempty, so `dim ≠ -1`
  obtain ⟨J, -, hJ⟩ := Finset.exists_subset_card_eq (s := (Finset.univ : Finset (Fin n)))
    (n := n - m) (by rw [Finset.card_univ, Fintype.card_fin]; exact Nat.sub_le n m)
  let x0 : ↥(QmnSet m n) := ⟨_, c27211_mem_of_card J hJ hmn'⟩
  have hne1 : dim ↥(QmnSet m n) ≠ ((-1 : ℤ) : WithTop ℤ) := by
    intro h
    have hE := (dimLE_neg_one_iff _).1 ((dim_eq_neg_one_iff _).1 h)
    exact (hE.elim x0)
  have hge : ((-1 : ℤ) : WithTop ℤ) ≤ dim ↥(QmnSet m n) := c27211_levelValue_ge _
  exact c27211_eq_zero_of_bounds _ hle hge hne1

end Engelking

end I7_2_11

section I7_3_3

open Set Topology
namespace Engelking

universe u

/-- Engelking 7.3.3. For a separable metrizable space, the small inductive dimension, the large inductive
dimension and the covering dimension all agree. -/
theorem ind_eq_Ind_eq_dim_of_separable_metrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) (hsep : Separable X) :
    ind X = Ind X ∧ Ind X = dim X := by
  -- A metrizable space is normal, and separable metrizable spaces are Lindelöf.
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have hN : IsNormalSpace X := isNormalSpace_iff_t4Space.2 (by have := hM; infer_instance)
  have hL : IsLindelofSpace X := (isLindelofSpace_iff_separable_of_isMetrizable hX).2 hsep
  -- The chain ind ≤ Ind = dim ≤ ind closes up to equalities.
  have h1 : ind X ≤ Ind X := ind_le_Ind_of_isNormalSpace hN
  have h2 : Ind X = dim X := Ind_eq_dim_of_isMetrizable hX
  have h3 : dim X ≤ ind X := dim_le_ind_of_isLindelofSpace hL
  exact ⟨le_antisymm h1 (h2.trans_le h3), le_antisymm h2.le (h3.trans h1)⟩

end Engelking

end I7_3_3

section I7_3_13

open Set Topology
namespace Engelking

/-- Helper: if `X` is metrizable and separable and `dim X ≤ n`, then `Ind X ≤ n`, by 7.3.3. -/
private theorem Ind_le_of_dim_le_of_metrizable_separable {X : Type} [TopologicalSpace X]
    [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] {n : ℕ}
    (h : dim X ≤ ((n : ℤ) : WithTop ℤ)) : Ind X ≤ ((n : ℤ) : WithTop ℤ) := by
  have hM : IsMetrizable X := isMetrizable_iff_metrizableSpace.2 inferInstance
  have hS : Separable X := separable_iff.2 inferInstance
  rw [(ind_eq_Ind_eq_dim_of_separable_metrizable hM hS).2]
  exact h

/-- Engelking 7.3.13. The sets `Q_m^n` (for `m = 0, …, n`) cover Euclidean `n`-space: every point of `ℝⁿ`
has some number `m ≤ n` of irrational coordinates, so it lies in `Q_m^n`. This is the decomposition used in the
proof of 7.3.13, obtained from Example 7.2.11. -/
theorem iUnion_QmnSet_range_eq_univ (n : ℕ) :
    (⋃ m ∈ Finset.range (n + 1), QmnSet m n) = univ := by
  ext x
  simp only [mem_iUnion, Finset.mem_range, mem_univ, iff_true, exists_prop]
  refine ⟨{i : Fin n | Irrational (x i)}.ncard, ?_, mem_QmnSet_iff.2 rfl⟩
  have hle : {i : Fin n | Irrational (x i)}.ncard ≤ n := by
    have := Set.ncard_le_ncard (Set.subset_univ {i : Fin n | Irrational (x i)}) (Set.toFinite _)
    rwa [Set.ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin] at this
  omega

/-- Engelking 7.3.13. The large inductive dimension of Euclidean `n`-space `ℝⁿ` is at most `n`. -/
theorem Ind_euclidean_le (n : ℕ) : Ind (Fin n → ℝ) ≤ ((n : ℤ) : WithTop ℤ) :=
  Ind_le_of_dim_le_of_metrizable_separable (dim_euclidean_space_le n)

/-- Engelking 7.3.13. The large inductive dimension of the unit `n`-sphere `Sⁿ` is at most `n`. -/
theorem Ind_unitSphere_le (n : ℕ) : Ind ↥(unitSphere n) ≤ ((n : ℤ) : WithTop ℤ) :=
  Ind_le_of_dim_le_of_metrizable_separable (dim_unitSphere_le n)

/-- Engelking 7.3.13. The large inductive dimension of the unit `n`-cube `Iⁿ` is at most `n`. -/
theorem Ind_unitCube_le (n : ℕ) : Ind (Fin n → unitInterval) ≤ ((n : ℤ) : WithTop ℤ) :=
  Ind_le_of_dim_le_of_metrizable_separable (dim_unitCube_le n)

end Engelking

end I7_3_13

section I7_3_19

open Set Topology
namespace Engelking

/-- Helper: `Ind X` is never below `-1`. -/
private theorem Ind_ge_neg_one_aux_I7_3_19 (X : Type) [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := by
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: an open set `U` of a pseudo-metric space is the positivity set of a continuous function
with values in `[0,1]`. -/
private theorem exists_pos_iff_mem_aux {X : Type} [PseudoMetricSpace X] {U : Set X} (hU : IsOpen U) :
    ∃ p : X → ℝ, Continuous p ∧ (∀ x, p x ∈ Icc (0 : ℝ) 1) ∧ ∀ x, 0 < p x ↔ x ∈ U := by
  by_cases hUc : Uᶜ.Nonempty
  · refine ⟨fun x => min 1 (Metric.infDist x Uᶜ), ?_, ?_, ?_⟩
    · exact continuous_const.min (Metric.continuous_infDist_pt Uᶜ)
    · intro x
      exact ⟨le_min zero_le_one Metric.infDist_nonneg, min_le_left _ _⟩
    · intro x
      have hc : IsClosed Uᶜ := hU.isClosed_compl
      rw [lt_min_iff, ← hc.notMem_iff_infDist_pos hUc]
      simp
  · refine ⟨fun _ => 1, continuous_const, fun _ => ⟨zero_le_one, le_rfl⟩, fun x => ⟨fun _ => ?_, fun _ => one_pos⟩⟩
    by_contra h
    exact hUc ⟨x, h⟩

/-- Helper: for `A ⊆ U ⊆ closure U ⊆ Bᶜ` with `A`, `B` closed and `U` open, there is a continuous
`F : X → [0,1]` equal to `1` on `A`, to `0` on `B`, and with `F x = 1/2` only on `frontier U`. -/
private theorem exists_separating_fun_aux {X : Type} [PseudoMetricSpace X] {A B U : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hU : IsOpen U) (hAU : A ⊆ U) (hUB : closure U ⊆ Bᶜ) :
    ∃ F : X → ℝ, Continuous F ∧ (∀ x, F x ∈ Icc (0 : ℝ) 1) ∧ EqOn F 1 A ∧ EqOn F 0 B ∧
      ∀ x, F x = 1 / 2 → x ∈ frontier U := by
  obtain ⟨u, hu0, hu1, huI⟩ := exists_continuous_zero_one_of_isClosed hU.isClosed_compl hA
    (Set.disjoint_left.2 fun x hx hxA => hx (hAU hxA))
  obtain ⟨v, hv0, hv1, hvI⟩ := exists_continuous_zero_one_of_isClosed (isClosed_closure (s := U)) hB
    (Set.disjoint_left.2 fun x hx hxB => hUB hx hxB)
  obtain ⟨p, hpc, hpI, hp⟩ := exists_pos_iff_mem_aux hU
  obtain ⟨q, hqc, hqI, hq⟩ := exists_pos_iff_mem_aux (isClosed_closure (s := U)).isOpen_compl
  have hu' : Continuous fun x => u x := u.continuous
  have hv' : Continuous fun x => v x := v.continuous
  have hcu : ∀ x, 0 ≤ max (u x) (p x) ∧ max (u x) (p x) ≤ 1 := fun x =>
    ⟨le_max_of_le_left (huI x).1, max_le (huI x).2 (hpI x).2⟩
  have hcv : ∀ x, 0 ≤ max (v x) (q x) ∧ max (v x) (q x) ≤ 1 := fun x =>
    ⟨le_max_of_le_left (hvI x).1, max_le (hvI x).2 (hqI x).2⟩
  refine ⟨fun x => 1 / 2 + (max (u x) (p x) - max (v x) (q x)) / 2, ?_, ?_, ?_, ?_, ?_⟩
  · exact continuous_const.add (((hu'.max hpc).sub (hv'.max hqc)).div_const 2)
  · intro x
    obtain ⟨a0, a1⟩ := hcu x
    obtain ⟨b0, b1⟩ := hcv x
    simp only [Set.mem_Icc]
    constructor <;> linarith
  · intro x hx
    have h1 : u x = 1 := hu1 hx
    have h2 : v x = 0 := hv0 (subset_closure (hAU hx))
    have h3 : q x = 0 :=
      le_antisymm (not_lt.1 fun h => (hq x).1 h (subset_closure (hAU hx))) (hqI x).1
    show 1 / 2 + (max (u x) (p x) - max (v x) (q x)) / 2 = (1 : ℝ)
    rw [h1, h2, h3, max_eq_left (hpI x).2]
    norm_num
  · intro x hx
    have hxU : x ∉ U := fun hxU => hUB (subset_closure hxU) hx
    have h1 : u x = 0 := hu0 hxU
    have h2 : p x = 0 := le_antisymm (not_lt.1 fun h => hxU ((hp x).1 h)) (hpI x).1
    have h3 : v x = 1 := hv1 hx
    show 1 / 2 + (max (u x) (p x) - max (v x) (q x)) / 2 = (0 : ℝ)
    rw [h1, h2, h3, max_eq_left (hqI x).2]
    norm_num
  · intro x hF
    have hF' : 1 / 2 + (max (u x) (p x) - max (v x) (q x)) / 2 = 1 / 2 := hF
    have hxU : x ∉ U := by
      intro hxU
      have hp0 : 0 < p x := (hp x).2 hxU
      have hxc : x ∈ closure U := subset_closure hxU
      have h2 : v x = 0 := hv0 hxc
      have h3 : q x = 0 := le_antisymm (not_lt.1 fun h => (hq x).1 h hxc) (hqI x).1
      have ha : 0 < max (u x) (p x) := lt_of_lt_of_le hp0 (le_max_right _ _)
      have hb : max (v x) (q x) = 0 := by rw [h2, h3]; simp
      rw [hb] at hF'
      linarith
    rw [frontier, hU.interior_eq]
    refine ⟨?_, hxU⟩
    by_contra hc
    have hq0 : 0 < q x := (hq x).2 hc
    have h1 : u x = 0 := hu0 hxU
    have h2 : p x = 0 := le_antisymm (not_lt.1 fun h => hxU ((hp x).1 h)) (hpI x).1
    have ha : max (u x) (p x) = 0 := by rw [h1, h2]; simp
    have hb : 0 < max (v x) (q x) := lt_of_lt_of_le hq0 (le_max_right _ _)
    rw [ha] at hF'
    linarith

/-- Helper: in a finite nonempty product of reals, the sup norm is attained at a coordinate. -/
private theorem exists_norm_apply_eq_aux {k : ℕ} (v : Fin (k + 1) → ℝ) :
    ∃ j, ‖v j‖ = ‖v‖ := by
  obtain ⟨j, -, hj⟩ :=
    (Finset.univ : Finset (Fin (k + 1))).exists_mem_eq_sup Finset.univ_nonempty (fun b => ‖v b‖₊)
  refine ⟨j, ?_⟩
  have h : ‖v‖ = ((Finset.univ.sup fun b => ‖v b‖₊ : NNReal) : ℝ) := rfl
  rw [h, hj]
  exact (coe_nnNorm _).symm

/-- Helper: `Ind (Fin n → ℝ) ≥ n`. The proof of Brouwer-Čech dimension lower bound by
Brouwer's fixed-point theorem (7.3.18), applied to the separating functions of 7.3.12. -/
private theorem nat_le_Ind_euclidean (n : ℕ) : ((n : ℤ) : WithTop ℤ) ≤ Ind (Fin n → ℝ) := by
  by_contra hlt
  replace hlt := not_le.1 hlt
  rcases n with _ | m
  · -- the empty case: `Ind X` is `-1` only for empty `X`
    have h1 := Ind_ge_neg_one_aux_I7_3_19 (Fin 0 → ℝ)
    have h2 : Ind (Fin 0 → ℝ) ≠ ((-1 : ℤ) : WithTop ℤ) := fun h =>
      ((Ind_eq_neg_one_iff _).1 h).false 0
    obtain ⟨k, hk⟩ := WithTop.ne_top_iff_exists.1 (ne_top_of_lt hlt)
    rw [← hk] at hlt h1 h2
    have hk1 := WithTop.coe_lt_coe.1 hlt
    have hk2 := WithTop.coe_le_coe.1 h1
    have hk3 : k ≠ -1 := fun e => h2 (by rw [e])
    push_cast at hk1
    omega
  · have hkm : Ind (Fin (m + 1) → ℝ) ≤ ((m : ℤ) : WithTop ℤ) := by
      obtain ⟨k, hk⟩ := WithTop.ne_top_iff_exists.1 (ne_top_of_lt hlt)
      rw [← hk]
      have hk1 := WithTop.coe_lt_coe.1 (hk ▸ hlt)
      push_cast at hk1
      exact WithTop.coe_le_coe.2 (by omega)
    have hM : IsMetrizable (Fin (m + 1) → ℝ) := isMetrizable_iff_metrizableSpace.2 inferInstance
    have hAc : ∀ i : Fin (m + 1), IsClosed {x : Fin (m + 1) → ℝ | x i = 0} := fun i =>
      isClosed_eq (continuous_apply i) continuous_const
    have hBc : ∀ i : Fin (m + 1), IsClosed {x : Fin (m + 1) → ℝ | x i = 1} := fun i =>
      isClosed_eq (continuous_apply i) continuous_const
    have hAB : ∀ i : Fin (m + 1), Disjoint {x : Fin (m + 1) → ℝ | x i = 0}
        {x : Fin (m + 1) → ℝ | x i = 1} := fun i =>
      Set.disjoint_left.2 fun x (hx : x i = 0) (hx' : x i = 1) => zero_ne_one (hx.symm.trans hx')
    obtain ⟨U, hUo, hUsub, hInter⟩ :=
      exists_isOpen_seq_subset_closure_subset_compl_iInter_frontier_eq_empty hM m hkm
        (fun i => {x : Fin (m + 1) → ℝ | x i = 0}) (fun i => {x : Fin (m + 1) → ℝ | x i = 1})
        hAc hBc hAB
    have hF : ∀ i : Fin (m + 1), ∃ F : (Fin (m + 1) → ℝ) → ℝ, Continuous F ∧
        (∀ x, F x ∈ Icc (0 : ℝ) 1) ∧ EqOn F 1 {x : Fin (m + 1) → ℝ | x i = 0} ∧
        EqOn F 0 {x : Fin (m + 1) → ℝ | x i = 1} ∧ ∀ x, F x = 1 / 2 → x ∈ frontier (U i) :=
      fun i => exists_separating_fun_aux (hAc i) (hBc i) (hUo i) (hUsub i).1 (hUsub i).2.2
    choose F hFc hFI hFA hFB hFfr using hF
    have hex : ∀ z : Fin (m + 1) → ℝ, ∃ j, F j z ≠ 1 / 2 := by
      intro z
      by_contra hcon
      simp only [ne_eq, not_exists, not_not] at hcon
      have hmem : z ∈ ⋂ i, frontier (U i) := Set.mem_iInter.2 fun j => hFfr j z (hcon j)
      rw [hInter] at hmem
      simp at hmem
    -- the cube-valued coordinates of a point of `Iⁿ`
    obtain ⟨Z, hZ⟩ : ∃ Z : (Fin (m + 1) → unitInterval) → (Fin (m + 1) → ℝ),
        ∀ y j, Z y j = ((y j : unitInterval) : ℝ) := ⟨fun y j => ((y j : unitInterval) : ℝ), fun _ _ => rfl⟩
    have hZc : Continuous Z := by
      have hZeq : Z = fun y j => ((y j : unitInterval) : ℝ) :=
        funext fun y => funext fun j => hZ y j
      rw [hZeq]
      exact continuous_pi fun j => continuous_subtypeVal.comp (continuous_apply j)
    obtain ⟨D, hD⟩ : ∃ D : (Fin (m + 1) → unitInterval) → (Fin (m + 1) → ℝ),
        ∀ y j, D y j = F j (Z y) - 1 / 2 := ⟨fun y j => F j (Z y) - 1 / 2, fun _ _ => rfl⟩
    have hDc : Continuous D := by
      have hDeq : D = fun y j => F j (Z y) - 1 / 2 := funext fun y => funext fun j => hD y j
      rw [hDeq]
      exact continuous_pi fun j => ((hFc j).comp hZc).sub continuous_const
    obtain ⟨M, hM'⟩ : ∃ M : (Fin (m + 1) → unitInterval) → ℝ, ∀ y, M y = ‖D y‖ :=
      ⟨fun y => ‖D y‖, fun _ => rfl⟩
    have hMc : Continuous M := by
      have hMeq : M = fun y => ‖D y‖ := funext hM'
      rw [hMeq]
      exact hDc.norm
    have hDne : ∀ y, D y ≠ 0 := by
      intro y h
      obtain ⟨j, hj⟩ := hex (Z y)
      have h' := congrFun h j
      rw [hD] at h'
      simp only [Pi.zero_apply] at h'
      exact hj (by linarith)
    have hMpos : ∀ y, 0 < M y := fun y => by
      rw [hM' y]
      exact norm_pos_iff.2 (hDne y)
    obtain ⟨G, hG⟩ : ∃ G : (Fin (m + 1) → unitInterval) → (Fin (m + 1) → unitInterval),
        ∀ y j, G y j = Set.projIcc (0 : ℝ) 1 zero_le_one (1 / 2 + D y j / (2 * M y)) :=
      ⟨fun y j => Set.projIcc (0 : ℝ) 1 zero_le_one (1 / 2 + D y j / (2 * M y)), fun _ _ => rfl⟩
    have hGc : Continuous G := by
      have hGeq : G = fun y j => Set.projIcc (0 : ℝ) 1 zero_le_one (1 / 2 + D y j / (2 * M y)) :=
        funext fun y => funext fun j => hG y j
      rw [hGeq]
      refine continuous_pi fun j => continuous_projIcc.comp ?_
      exact continuous_const.add
        (((continuous_apply j).comp hDc).div (continuous_const.mul hMc)
          (fun y => (mul_pos two_pos (hMpos y)).ne'))
    -- Brouwer's fixed-point theorem gives a point `y` with `G y = y`
    obtain ⟨y, hy⟩ := exists_fixedPoint_of_continuous_unitCube (m + 1) G hGc
    obtain ⟨j, hj⟩ := exists_norm_apply_eq_aux (D y)
    have hab : |D y j| = M y := by
      rw [← Real.norm_eq_abs, hj, hM' y]
    have hGj : G y j = y j := congrFun hy j
    rw [hG] at hGj
    rcases abs_cases (D y j) with ⟨hpos, _⟩ | ⟨hneg, _⟩
    · -- `D y j = M y`, so `G y j = 1`, hence `y j = 1`, hence `F j (Z y) = 0`
      have hDj : D y j = M y := hpos.symm.trans hab
      have hMne : M y ≠ 0 := (hMpos y).ne'
      have e : 1 / 2 + D y j / (2 * M y) = 1 := by
        rw [hDj, mul_comm, ← div_div, div_self hMne]
        norm_num
      rw [e, Set.projIcc_right] at hGj
      have hy1 : ((y j : unitInterval) : ℝ) = 1 := by rw [← hGj]
      have hz : Z y ∈ {x : Fin (m + 1) → ℝ | x j = 1} := by
        show Z y j = 1
        rw [hZ]
        exact hy1
      have h0 : F j (Z y) = 0 := hFB j hz
      have : D y j = -1 / 2 := by
        rw [hD, h0]
        ring
      linarith [hMpos y]
    · -- `D y j = -M y`, so `G y j = 0`, hence `y j = 0`, hence `F j (Z y) = 1`
      have hDj : D y j = -M y := by linarith
      have h2M : (2 * M y) ≠ 0 := by
        have := hMpos y
        positivity
      have e : 1 / 2 + D y j / (2 * M y) = 0 := by
        have : D y j / (2 * M y) = -1 / 2 := by
          rw [div_eq_iff h2M, hDj]
          ring
        rw [this]
        norm_num
      rw [e, Set.projIcc_left] at hGj
      have hy0 : ((y j : unitInterval) : ℝ) = 0 := by rw [← hGj]
      have hz : Z y ∈ {x : Fin (m + 1) → ℝ | x j = 0} := by
        show Z y j = 0
        rw [hZ]
        exact hy0
      have h1 : F j (Z y) = 1 := hFA j hz
      have : D y j = 1 / 2 := by
        rw [hD, h1]
        norm_num
      linarith [hMpos y]

/-- Helper: `Ind (Fin n → ℝ) = n`. -/
private theorem Ind_euclidean_eq_aux (n : ℕ) :
    Ind (Fin n → ℝ) = ((n : ℤ) : WithTop ℤ) :=
  le_antisymm (Ind_euclidean_le n) (nat_le_Ind_euclidean n)

/-- Engelking 7.3.19. For every natural number `n`, the small inductive dimension of Euclidean
`n`-space `ℝⁿ` is `n`. -/
theorem ind_euclidean_space_eq (n : ℕ) : ind (Fin n → ℝ) = ((n : ℤ) : WithTop ℤ) := by
  have hM : IsMetrizable (Fin n → ℝ) := isMetrizable_iff_metrizableSpace.2 inferInstance
  have hS : Separable (Fin n → ℝ) := separable_iff.2 inferInstance
  exact ((ind_eq_Ind_eq_dim_of_separable_metrizable hM hS).1).trans (Ind_euclidean_eq_aux n)

/-- Engelking 7.3.19. For every natural number `n`, the large inductive dimension of Euclidean
`n`-space `ℝⁿ` is `n`. -/
theorem Ind_euclidean_space_eq (n : ℕ) : Ind (Fin n → ℝ) = ((n : ℤ) : WithTop ℤ) :=
  Ind_euclidean_eq_aux n

/-- Engelking 7.3.19. For every natural number `n`, the covering dimension of Euclidean
`n`-space `ℝⁿ` is `n`. -/
theorem dim_euclidean_space_eq (n : ℕ) : dim (Fin n → ℝ) = ((n : ℤ) : WithTop ℤ) := by
  have hM : IsMetrizable (Fin n → ℝ) := isMetrizable_iff_metrizableSpace.2 inferInstance
  have hS : Separable (Fin n → ℝ) := separable_iff.2 inferInstance
  exact ((ind_eq_Ind_eq_dim_of_separable_metrizable hM hS).2).symm.trans (Ind_euclidean_eq_aux n)

end Engelking

end I7_3_19

section I7_3_20

open Set Topology
namespace Engelking


/-- Helper: a fraction `a / (2a + b)` with `a, b ≥ 0` lies in `[0, 1/2]`. -/
private lemma frac_mem_Icc {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : 2 * a + b ≠ 0) :
    a / (2 * a + b) ∈ Icc (0 : ℝ) (1 / 2) := by
  have hpos : 0 < 2 * a + b := lt_of_le_of_ne (by linarith) (Ne.symm hab)
  refine ⟨div_nonneg ha hpos.le, ?_⟩
  rw [div_le_iff₀ hpos]
  linarith

/-- Helper: a continuous `[0,1]`-valued function which is `1` on `A`, `0` on `B`, and `1/2` only on the
frontier of `U` (metric case, nonempty frontier). -/
private lemma exists_half_frontier_of_nonempty {X : Type} [MetricSpace X] {U A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAne : A.Nonempty) (hBne : B.Nonempty)
    (hU : IsOpen U) (hAU : A ⊆ U) (hcl : closure U ⊆ Bᶜ) (hFne : (frontier U).Nonempty) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ x, f x ∈ Icc (0 : ℝ) 1) ∧ (∀ x ∈ A, f x = 1) ∧
      (∀ x ∈ B, f x = 0) ∧ (∀ x, f x = 1 / 2 → x ∈ frontier U) := by
  classical
  have hFc : IsClosed (frontier U) := isClosed_frontier
  have hFU : ∀ x ∈ frontier U, x ∉ U := fun x hx hxU => hx.2 (by rw [hU.interior_eq]; exact hxU)
  have hFcl : frontier U ⊆ closure U := frontier_subset_closure
  have hdF0 : ∀ x, Metric.infDist x (frontier U) = 0 ↔ x ∈ frontier U := fun x => by
    rw [← Metric.mem_closure_iff_infDist_zero hFne, hFc.closure_eq]
  have hdA0 : ∀ x, Metric.infDist x A = 0 ↔ x ∈ A := fun x => by
    rw [← Metric.mem_closure_iff_infDist_zero hAne, hA.closure_eq]
  have hdB0 : ∀ x, Metric.infDist x B = 0 ↔ x ∈ B := fun x => by
    rw [← Metric.mem_closure_iff_infDist_zero hBne, hB.closure_eq]
  have hden_A : ∀ x, 2 * Metric.infDist x (frontier U) + Metric.infDist x A ≠ 0 := by
    intro x h
    have h1 := Metric.infDist_nonneg (x := x) (s := frontier U)
    have h2 := Metric.infDist_nonneg (x := x) (s := A)
    have e1 : Metric.infDist x (frontier U) = 0 := by linarith
    have e2 : Metric.infDist x A = 0 := by linarith
    exact hFU x ((hdF0 x).1 e1) (hAU ((hdA0 x).1 e2))
  have hden_B : ∀ x, 2 * Metric.infDist x (frontier U) + Metric.infDist x B ≠ 0 := by
    intro x h
    have h1 := Metric.infDist_nonneg (x := x) (s := frontier U)
    have h2 := Metric.infDist_nonneg (x := x) (s := B)
    have e1 : Metric.infDist x (frontier U) = 0 := by linarith
    have e2 : Metric.infDist x B = 0 := by linarith
    exact hcl (hFcl ((hdF0 x).1 e1)) ((hdB0 x).1 e2)
  -- the two branches
  let h : X → ℝ := fun x => 1 / 2 + Metric.infDist x (frontier U) /
    (2 * Metric.infDist x (frontier U) + Metric.infDist x A)
  let g : X → ℝ := fun x => 1 / 2 - Metric.infDist x (frontier U) /
    (2 * Metric.infDist x (frontier U) + Metric.infDist x B)
  have hcontH : Continuous h :=
    continuous_const.add ((Metric.continuous_infDist_pt _).div
      ((continuous_const.mul (Metric.continuous_infDist_pt _)).add (Metric.continuous_infDist_pt _))
      hden_A)
  have hcontG : Continuous g :=
    continuous_const.sub ((Metric.continuous_infDist_pt _).div
      ((continuous_const.mul (Metric.continuous_infDist_pt _)).add (Metric.continuous_infDist_pt _))
      hden_B)
  have hcontf : Continuous fun x => if x ∈ closure U then h x else g x := by
    refine Continuous.if (p := fun x => x ∈ closure U) ?_ hcontH hcontG
    intro a ha
    have ha' : a ∈ frontier U := by
      have := _root_.frontier_closure_subset ha
      simpa using this
    have h0 : Metric.infDist a (frontier U) = 0 := (hdF0 a).2 ha'
    simp only [h, g, h0, zero_div, add_zero]
    norm_num
  refine ⟨fun x => if x ∈ closure U then h x else g x, hcontf, ?_, ?_, ?_, ?_⟩
  · intro x
    by_cases hx : x ∈ closure U
    · simp only [hx, ite_true, h]
      obtain ⟨h1, h2⟩ := frac_mem_Icc (Metric.infDist_nonneg) (Metric.infDist_nonneg) (hden_A x)
      exact ⟨by linarith, by linarith⟩
    · simp only [hx, ite_false, g]
      obtain ⟨h1, h2⟩ := frac_mem_Icc (Metric.infDist_nonneg) (Metric.infDist_nonneg) (hden_B x)
      exact ⟨by linarith, by linarith⟩
  · intro x hxA
    have hxU : x ∈ closure U := subset_closure (hAU hxA)
    have hA0 : Metric.infDist x A = 0 := (hdA0 x).2 hxA
    have hF_ne : Metric.infDist x (frontier U) ≠ 0 := fun h0 => hFU x ((hdF0 x).1 h0) (hAU hxA)
    simp only [hxU, ite_true, h, hA0, add_zero]
    have : Metric.infDist x (frontier U) / (2 * Metric.infDist x (frontier U)) = 1 / 2 := by
      field_simp
    rw [this]
    norm_num
  · intro x hxB
    have hxnot : x ∉ closure U := fun hc => hcl hc hxB
    have hB0 : Metric.infDist x B = 0 := (hdB0 x).2 hxB
    have hF_ne : Metric.infDist x (frontier U) ≠ 0 := fun h0 =>
      hxnot (hFcl ((hdF0 x).1 h0))
    simp only [hxnot, ite_false, g, hB0, add_zero]
    have : Metric.infDist x (frontier U) / (2 * Metric.infDist x (frontier U)) = 1 / 2 := by
      field_simp
    rw [this]
    norm_num
  · intro x hx
    have hz : Metric.infDist x (frontier U) = 0 := by
      by_cases hxc : x ∈ closure U
      · simp only [hxc, ite_true, h] at hx
        have : Metric.infDist x (frontier U) / (2 * Metric.infDist x (frontier U) +
            Metric.infDist x A) = 0 := by linarith
        rcases div_eq_zero_iff.1 this with h1 | h1
        · exact h1
        · exact absurd h1 (hden_A x)
      · simp only [hxc, ite_false, g] at hx
        have : Metric.infDist x (frontier U) / (2 * Metric.infDist x (frontier U) +
            Metric.infDist x B) = 0 := by linarith
        rcases div_eq_zero_iff.1 this with h1 | h1
        · exact h1
        · exact absurd h1 (hden_B x)
    exact (hdF0 x).1 hz

/-- Helper: the case of empty frontier, where `U` is clopen and a `{0,1}`-valued indicator works. -/
private lemma exists_half_frontier_of_empty {X : Type} [TopologicalSpace X] {U A B : Set X}
    (hAU : A ⊆ U) (hcl : closure U ⊆ Bᶜ) (hF : frontier U = ∅) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ x, f x ∈ Icc (0 : ℝ) 1) ∧ (∀ x ∈ A, f x = 1) ∧
      (∀ x ∈ B, f x = 0) ∧ (∀ x, f x = 1 / 2 → x ∈ frontier U) := by
  classical
  refine ⟨fun x => if x ∈ U then 1 else 0, ?_, ?_, ?_, ?_, ?_⟩
  · apply Continuous.if
    · intro a ha
      simp [hF] at ha
    · exact continuous_const
    · exact continuous_const
  · intro x
    by_cases hx : x ∈ U <;> simp [hx]
  · intro x hx
    simp [hAU hx]
  · intro x hx
    have : x ∉ U := fun h => hcl (subset_closure h) hx
    simp [this]
  · intro x hx
    exfalso
    by_cases hxU : x ∈ U
    · simp [hxU] at hx
    · simp [hxU] at hx

/-- Helper: the combined form of the function lemmas. -/
private lemma exists_half_frontier {X : Type} [MetricSpace X] {U A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAne : A.Nonempty) (hBne : B.Nonempty)
    (hU : IsOpen U) (hAU : A ⊆ U) (hcl : closure U ⊆ Bᶜ) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ x, f x ∈ Icc (0 : ℝ) 1) ∧ (∀ x ∈ A, f x = 1) ∧
      (∀ x ∈ B, f x = 0) ∧ (∀ x, f x = 1 / 2 → x ∈ frontier U) := by
  by_cases hFne : (frontier U).Nonempty
  · exact exists_half_frontier_of_nonempty hA hB hAne hBne hU hAU hcl hFne
  · exact exists_half_frontier_of_empty hAU hcl (Set.not_nonempty_iff_eq_empty.1 hFne)
/-- Helper: from `x < m + 1` in `WithTop ℤ` we get `x ≤ m`. -/
private lemma le_of_lt_coe_succ {x : WithTop ℤ} {m : ℕ} (h : x < (((m + 1 : ℕ) : ℤ) : WithTop ℤ)) :
    x ≤ ((m : ℤ) : WithTop ℤ) := by
  induction x using WithTop.recTopCoe with
  | top => simp at h
  | coe k =>
    rw [WithTop.coe_lt_coe] at h
    exact WithTop.coe_le_coe.2 (by push_cast at h; omega)

/-- Helper: `Ind X` is never below `-1`. -/
private lemma neg_one_le_Ind_aux' (X : Type) [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := by
  classical
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by have := Nat.zero_le (Nat.find h); omega)
  · exact le_top

/-- Helper: a nonempty space has `0 ≤ Ind X`. -/
private lemma zero_le_Ind_of_nonempty (X : Type) [TopologicalSpace X] [Nonempty X] :
    ((0 : ℤ) : WithTop ℤ) ≤ Ind X := by
  have h1 := neg_one_le_Ind_aux' X
  have hne : Ind X ≠ ((-1 : ℤ) : WithTop ℤ) := fun h =>
    (not_isEmpty_of_nonempty X) ((Ind_eq_neg_one_iff X).1 h)
  generalize Ind X = w at h1 hne ⊢
  induction w using WithTop.recTopCoe with
  | top => exact le_top
  | coe k =>
    have hk : (-1 : ℤ) ≤ k := WithTop.coe_le_coe.1 h1
    have hk' : k ≠ -1 := fun e => hne (by rw [e])
    exact WithTop.coe_le_coe.2 (by omega)

/-- Helper (lower bound for 7.3.19): `m + 1 ≤ Ind I^(m+1)`, by Corollary 7.3.12 and the
Brouwer fixed-point theorem 7.3.18. -/
private theorem cube_succ_le_Ind (m : ℕ) :
    (((m + 1 : ℕ) : ℤ) : WithTop ℤ) ≤ Ind (Fin (m + 1) → unitInterval) := by
  by_contra hlt
  rw [not_le] at hlt
  have hdim := le_of_lt_coe_succ hlt
  have hM : IsMetrizable (Fin (m + 1) → unitInterval) :=
    isMetrizable_iff_metrizableSpace.2 inferInstance
  have hA : ∀ i : Fin (m + 1), IsClosed {x : Fin (m + 1) → unitInterval | x i = 0} :=
    fun i => isClosed_eq (continuous_apply i) continuous_const
  have hB : ∀ i : Fin (m + 1), IsClosed {x : Fin (m + 1) → unitInterval | x i = 1} :=
    fun i => isClosed_eq (continuous_apply i) continuous_const
  have hAB : ∀ i : Fin (m + 1),
      Disjoint {x : Fin (m + 1) → unitInterval | x i = 0} {x | x i = 1} := by
    intro i
    rw [Set.disjoint_left]
    intro x h0 h1
    simp only [Set.mem_ofPred_eq] at h0 h1
    rw [h0] at h1
    exact absurd h1 (by simp)
  obtain ⟨U, hUo, hUp, hfr⟩ :=
    exists_isOpen_seq_subset_closure_subset_compl_iInter_frontier_eq_empty hM m hdim
      (fun i => {x | x i = 0}) (fun i => {x | x i = 1}) hA hB hAB
  have hhalf : ∀ i, ∃ f : (Fin (m + 1) → unitInterval) → ℝ, Continuous f ∧
      (∀ x, f x ∈ Icc (0 : ℝ) 1) ∧ (∀ x ∈ {x : Fin (m + 1) → unitInterval | x i = 0}, f x = 1) ∧
      (∀ x ∈ {x : Fin (m + 1) → unitInterval | x i = 1}, f x = 0) ∧
      (∀ x, f x = 1 / 2 → x ∈ frontier (U i)) := by
    intro i
    exact exists_half_frontier (hA i) (hB i) ⟨fun _ => 0, rfl⟩ ⟨fun _ => 1, rfl⟩ (hUo i)
      (hUp i).1 (hUp i).2.2
  choose f hf0 hf01 hfA hfB hff using hhalf
  have hpos : ∀ x : Fin (m + 1) → unitInterval,
      0 < ‖(fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ)‖ := by
    intro x
    have hex : ∃ i, x ∉ frontier (U i) := by
      by_contra hcon
      exact (Set.eq_empty_iff_forall_notMem.1 hfr) x
        (Set.mem_iInter.2 fun i => by_contra fun h => hcon ⟨i, h⟩)
    obtain ⟨i, hi⟩ := hex
    have hne : f i x - 1 / 2 ≠ 0 := by
      intro h0
      exact hi (hff i x (by linarith))
    have h1 : ‖f i x - 1 / 2‖ ≤ ‖(fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ)‖ :=
      norm_le_pi_norm (fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ) i
    have h2 : 0 < ‖f i x - 1 / 2‖ := norm_pos_iff.2 hne
    linarith
  let v : (Fin (m + 1) → unitInterval) → Fin (m + 1) → ℝ := fun x i =>
    1 / 2 + (f i x - 1 / 2) / (2 * ‖(fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ)‖)
  have hmem : ∀ x i, v x i ∈ Icc (0 : ℝ) 1 := by
    intro x i
    have hc2 : (0 : ℝ) < 2 * ‖(fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ)‖ := by
      have := hpos x
      linarith
    have hle : |f i x - 1 / 2| ≤ ‖(fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ)‖ := by
      have := norm_le_pi_norm (fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ) i
      rwa [Real.norm_eq_abs] at this
    have habs := abs_le.1 hle
    have q1 : (f i x - 1 / 2) / (2 * ‖(fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ)‖) ≤ 1 / 2 := by
      rw [div_le_iff₀ hc2]
      linarith [habs.2]
    have q2 : -(1 / 2) ≤ (f i x - 1 / 2) / (2 * ‖(fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ)‖) := by
      rw [le_div_iff₀ hc2]
      linarith [habs.1]
    simp only [v, Set.mem_Icc]
    constructor <;> linarith
  have hnormc : Continuous fun x : Fin (m + 1) → unitInterval =>
      ‖(fun j => f j x - 1 / 2 : Fin (m + 1) → ℝ)‖ :=
    continuous_norm.comp (continuous_pi fun j => (hf0 j).sub continuous_const)
  have hvc : Continuous v := continuous_pi fun i =>
    continuous_const.add (((hf0 i).sub continuous_const).div (continuous_const.mul hnormc)
      (fun x => (mul_pos two_pos (hpos x)).ne'))
  let G : (Fin (m + 1) → unitInterval) → (Fin (m + 1) → unitInterval) :=
    fun x i => ⟨v x i, hmem x i⟩
  have hG : Continuous G := continuous_pi fun i =>
    Continuous.subtype_mk ((continuous_apply i).comp hvc) (fun x => hmem x i)
  obtain ⟨x, hx⟩ := exists_fixedPoint_of_continuous_unitCube (m + 1) G hG
  have hxv : ∀ i, v x i = (x i : ℝ) := fun i => congrArg Subtype.val (congrFun hx i)
  obtain ⟨j, -, hj⟩ :=
    Finset.exists_max_image Finset.univ (fun k => |f k x - 1 / 2|) Finset.univ_nonempty
  have hnorm_eq : ‖(fun k => f k x - 1 / 2 : Fin (m + 1) → ℝ)‖ = |f j x - 1 / 2| := by
    apply le_antisymm
    · rw [pi_norm_le_iff_of_nonneg (abs_nonneg _)]
      intro i
      rw [Real.norm_eq_abs]
      exact hj i (Finset.mem_univ _)
    · have := norm_le_pi_norm (fun k => f k x - 1 / 2 : Fin (m + 1) → ℝ) j
      rwa [Real.norm_eq_abs] at this
  have hwpos : 0 < |f j x - 1 / 2| := by
    rw [← hnorm_eq]
    exact hpos x
  have hw : f j x - 1 / 2 ≠ 0 := fun h0 => by
    rw [h0, abs_zero] at hwpos
    exact lt_irrefl _ hwpos
  have e : 1 / 2 + (f j x - 1 / 2) / (2 * |f j x - 1 / 2|) = (x j : ℝ) := by
    rw [← hnorm_eq]
    exact hxv j
  rcases le_total 0 (f j x - 1 / 2) with hsgn | hsgn
  · rw [abs_of_nonneg hsgn] at e
    have key : (f j x - 1 / 2) / (2 * (f j x - 1 / 2)) = 1 / 2 := by
      rw [div_eq_iff (mul_ne_zero two_ne_zero hw)]
      ring
    rw [key] at e
    have hxj : x j = 1 := Subtype.ext (by rw [show ((1 : unitInterval) : ℝ) = 1 from by simp]; linarith)
    have h0 : f j x = 0 := hfB j x (by simp [hxj])
    linarith
  · rw [abs_of_nonpos hsgn] at e
    have key : (f j x - 1 / 2) / (2 * -(f j x - 1 / 2)) = -(1 / 2) := by
      rw [div_eq_iff (mul_ne_zero two_ne_zero (neg_ne_zero.2 hw))]
      ring
    rw [key] at e
    have hxj : x j = 0 := Subtype.ext (by rw [show ((0 : unitInterval) : ℝ) = 0 from by simp]; linarith)
    have h1 : f j x = 1 := hfA j x (by simp [hxj])
    linarith

/-- Helper (lower bound for the cube, used in 7.3.20): `n ≤ Ind Iⁿ` for every natural `n`. -/
private theorem le_Ind_unitCube (n : ℕ) : ((n : ℤ) : WithTop ℤ) ≤ Ind (Fin n → unitInterval) := by
  cases n with
  | zero => simpa using zero_le_Ind_of_nonempty (Fin 0 → unitInterval)
  | succ m => exact cube_succ_le_Ind m
/-- Helper: the coordinates `(2xⱼ - 1)/(n+1)` of a point of the cube (the first `n` coordinates of the
stereographic-type embedding of `Iⁿ` into `Sⁿ`). -/
private noncomputable def sphereY {n : ℕ} (x : Fin n → unitInterval) (j : Fin n) : ℝ :=
  (2 * ((x j : unitInterval) : ℝ) - 1) / ((n : ℝ) + 1)

/-- Helper: the squares of the coordinates `sphereY` add up to at most `1`. -/
private lemma sphereY_sum_sq_le {n : ℕ} (x : Fin n → unitInterval) :
    ∑ j, (sphereY x j) ^ 2 ≤ 1 := by
  have hterm : ∀ j, (sphereY x j) ^ 2 ≤ 1 / ((n : ℝ) + 1) ^ 2 := by
    intro j
    have h0 : (0 : ℝ) ≤ ((x j : unitInterval) : ℝ) := (x j).2.1
    have h1 : ((x j : unitInterval) : ℝ) ≤ 1 := (x j).2.2
    unfold sphereY
    rw [div_pow]
    apply div_le_div_of_nonneg_right _ (by positivity)
    nlinarith
  calc ∑ j, (sphereY x j) ^ 2 ≤ ∑ _j : Fin n, 1 / ((n : ℝ) + 1) ^ 2 :=
        Finset.sum_le_sum fun j _ => hterm j
    _ = (n : ℝ) * (1 / ((n : ℝ) + 1) ^ 2) := by simp [Finset.sum_const, nsmul_eq_mul]
    _ ≤ 1 := by
      rw [mul_one_div, div_le_one (by positivity)]
      nlinarith

/-- Helper: the map `Iⁿ → ℝ^(n+1)` given by the coordinates `sphereY` and the last coordinate
`√(1 - ∑ yⱼ²)`. -/
private noncomputable def sphereMap (n : ℕ) (x : Fin n → unitInterval) : Fin (n + 1) → ℝ :=
  Fin.snoc (α := fun _ => ℝ) (sphereY x) (Real.sqrt (1 - ∑ j, (sphereY x j) ^ 2))

/-- Helper: `sphereMap` lands in the unit sphere. -/
private lemma sphereMap_mem (n : ℕ) (x : Fin n → unitInterval) : sphereMap n x ∈ unitSphere n := by
  show ∑ i, (sphereMap n x i) ^ 2 = 1
  have hnn : 0 ≤ 1 - ∑ j, (sphereY x j) ^ 2 := by linarith [sphereY_sum_sq_le x]
  rw [Fin.sum_univ_castSucc]
  simp only [sphereMap, Fin.snoc_castSucc, Fin.snoc_last]
  rw [Real.sq_sqrt hnn]
  ring

/-- Helper: continuity of the coordinates `sphereY`. -/
private lemma continuous_sphereY {n : ℕ} (j : Fin n) :
    Continuous fun x : Fin n → unitInterval => sphereY x j := by
  unfold sphereY
  exact ((continuous_const.mul (continuous_subtypeVal.comp (continuous_apply j))).sub
    continuous_const).div_const _

/-- Helper: continuity of the sum of squares of the coordinates. -/
private lemma continuous_sphere_sum {n : ℕ} :
    Continuous fun x : Fin n → unitInterval => ∑ j, (sphereY x j) ^ 2 :=
  continuous_finsetSum Finset.univ fun j _ => (continuous_sphereY j).pow 2

/-- Helper: continuity of `sphereMap`. -/
private lemma continuous_sphereMap (n : ℕ) : Continuous (sphereMap n) := by
  refine continuous_pi fun k => ?_
  induction k using Fin.lastCases with
  | last =>
    simp only [sphereMap, Fin.snoc_last]
    exact Real.continuous_sqrt.comp (continuous_const.sub
      continuous_sphere_sum)
  | cast j =>
    simp only [sphereMap, Fin.snoc_castSucc]
    exact continuous_sphereY j

/-- Helper: `sphereMap` is injective. -/
private lemma sphereMap_injective (n : ℕ) : Function.Injective (sphereMap n) := by
  intro x x' h
  funext j
  apply Subtype.ext
  have h1 : sphereY x j = sphereY x' j := by
    have := congrFun h (Fin.castSucc j)
    simpa [sphereMap, Fin.snoc_castSucc] using this
  unfold sphereY at h1
  have hpos : ((n : ℝ) + 1) ≠ 0 := by positivity
  have := (div_left_inj₀ hpos).1 h1
  linarith

/-- Helper (lower bound for 7.3.20 on spheres): `n ≤ Ind Sⁿ`, since `Iⁿ` embeds as a closed subspace of
`Sⁿ` and `Ind` is monotone on closed subspaces of normal spaces. -/
private theorem le_Ind_unitSphere (n : ℕ) : ((n : ℤ) : WithTop ℤ) ≤ Ind ↥(unitSphere n) := by
  let e : (Fin n → unitInterval) → ↥(unitSphere n) := fun x => ⟨sphereMap n x, sphereMap_mem n x⟩
  have hcont : Continuous e := Continuous.subtype_mk (continuous_sphereMap n) _
  have hinj : Function.Injective e := fun x x' h => sphereMap_injective n (congrArg Subtype.val h)
  have hce : IsClosedEmbedding e := hcont.isClosedEmbedding hinj
  have hcl : IsClosed (Set.range e) := hce.isClosed_range
  have hN : IsNormalSpace ↥(unitSphere n) := isNormalSpace_iff_t4Space.2 inferInstance
  have h1 : Ind (Fin n → unitInterval) = Ind ↥(Set.range e) :=
    Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨hce.isEmbedding.toHomeomorph⟩)
  have h2 : Ind ↥(Set.range e) ≤ Ind ↥(unitSphere n) := Ind_closed_subspace_le hN _ hcl
  calc ((n : ℤ) : WithTop ℤ) ≤ Ind (Fin n → unitInterval) := le_Ind_unitCube n
    _ = Ind ↥(Set.range e) := h1
    _ ≤ Ind ↥(unitSphere n) := h2

/-- Helper: `ind`, `Ind` and `dim` agree on separable metrizable spaces (7.3.3). -/
private lemma ind_Ind_dim_eq_aux (X : Type) [TopologicalSpace X]
    [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    ind X = Ind X ∧ Ind X = dim X := by
  have hM : IsMetrizable X := isMetrizable_iff_metrizableSpace.2 inferInstance
  have hS : Separable X := separable_iff.2 inferInstance
  exact ind_eq_Ind_eq_dim_of_separable_metrizable hM hS

/-- Helper: `Ind Sⁿ = n`, from 7.3.13 and the lower bound above. -/
private theorem Ind_unitSphere_eq_aux (n : ℕ) : Ind ↥(unitSphere n) = ((n : ℤ) : WithTop ℤ) :=
  le_antisymm (Ind_unitSphere_le n) (le_Ind_unitSphere n)

/-- Helper: `Ind Iⁿ = n`, from 7.3.13 and the lower bound above. -/
private theorem Ind_unitCube_eq_aux (n : ℕ) : Ind (Fin n → unitInterval) = ((n : ℤ) : WithTop ℤ) :=
  le_antisymm (Ind_unitCube_le n) (le_Ind_unitCube n)

/-- Engelking 7.3.20. For every natural number `n`, the small inductive dimension of the sphere `Sⁿ` is `n`. -/
theorem ind_unitSphere_eq (n : ℕ) : ind ↥(unitSphere n) = ((n : ℤ) : WithTop ℤ) :=
  (ind_Ind_dim_eq_aux ↥(unitSphere n)).1.trans (Ind_unitSphere_eq_aux n)

/-- Engelking 7.3.20. For every natural number `n`, the Brouwer-Čech dimension of the sphere `Sⁿ` is `n`. -/
theorem Ind_unitSphere_eq (n : ℕ) : Ind ↥(unitSphere n) = ((n : ℤ) : WithTop ℤ) :=
  Ind_unitSphere_eq_aux n

/-- Engelking 7.3.20. For every natural number `n`, the covering dimension of the sphere `Sⁿ` is `n`. -/
theorem dim_unitSphere_eq (n : ℕ) : dim ↥(unitSphere n) = ((n : ℤ) : WithTop ℤ) :=
  (ind_Ind_dim_eq_aux ↥(unitSphere n)).2.symm.trans (Ind_unitSphere_eq_aux n)

/-- Engelking 7.3.20. For every natural number `n`, the small inductive dimension of the cube `Iⁿ` is `n`. -/
theorem ind_unitCube_eq (n : ℕ) :
    ind (Fin n → unitInterval) = ((n : ℤ) : WithTop ℤ) :=
  (ind_Ind_dim_eq_aux (Fin n → unitInterval)).1.trans (Ind_unitCube_eq_aux n)

/-- Engelking 7.3.20. For every natural number `n`, the Brouwer-Čech dimension of the cube `Iⁿ` is `n`. -/
theorem Ind_unitCube_eq (n : ℕ) :
    Ind (Fin n → unitInterval) = ((n : ℤ) : WithTop ℤ) :=
  Ind_unitCube_eq_aux n

/-- Engelking 7.3.20. For every natural number `n`, the covering dimension of the cube `Iⁿ` is `n`. -/
theorem dim_unitCube_eq (n : ℕ) :
    dim (Fin n → unitInterval) = ((n : ℤ) : WithTop ℤ) :=
  (ind_Ind_dim_eq_aux (Fin n → unitInterval)).2.symm.trans (Ind_unitCube_eq_aux n)

end Engelking

end I7_3_20

section I7_3_21

open Set Topology
namespace Engelking

/-- Helper: the inclusion of `Iⁿ` into the Hilbert cube, padding the coordinates beyond `n` with `0`. -/
private def cubeInc (n : ℕ) (x : Fin n → unitInterval) : HilbertCube :=
  fun i => if h : i < n then x ⟨i, h⟩ else 0

/-- Helper: the projection of the Hilbert cube onto its first `n` coordinates. -/
private def cubeProj (n : ℕ) (y : HilbertCube) : Fin n → unitInterval :=
  fun j => y j

private theorem continuous_cubeInc (n : ℕ) : Continuous (cubeInc n) := by
  apply continuous_pi
  intro i
  by_cases h : i < n
  · simp [cubeInc, h]
    exact continuous_apply (⟨i, h⟩ : Fin n)
  · simp [cubeInc, h]
    exact continuous_const

private theorem continuous_cubeProj (n : ℕ) : Continuous (cubeProj n) :=
  continuous_pi fun _ => continuous_apply _

/-- Helper: the projection is a left inverse of the inclusion. -/
private theorem cubeProj_cubeInc (n : ℕ) : Function.LeftInverse (cubeProj n) (cubeInc n) := by
  intro x
  funext j
  simp [cubeProj, cubeInc]

/-- Helper: the padded inclusion is an embedding. -/
private theorem isEmbedding_cubeInc (n : ℕ) : IsEmbedding (cubeInc n) :=
  (cubeProj_cubeInc n).isEmbedding (continuous_cubeProj n) (continuous_cubeInc n)

/-- Helper: the image of the inclusion is the closed set of points vanishing beyond coordinate `n`. -/
private theorem range_cubeInc_eq (n : ℕ) :
    Set.range (cubeInc n) = ⋂ i : ℕ, ⋂ (_ : n ≤ i), {y : HilbertCube | y i = 0} := by
  ext y
  simp only [mem_range, mem_iInter]
  constructor
  · rintro ⟨x, rfl⟩ i hi
    simp [cubeInc, not_lt.2 hi]
  · intro h
    refine ⟨cubeProj n y, ?_⟩
    funext i
    by_cases hi : i < n
    · simp [cubeInc, cubeProj, hi]
    · have hy : y i = 0 := h i (not_lt.1 hi)
      simp [cubeInc, hi, hy]

private theorem isClosed_range_cubeInc (n : ℕ) : IsClosed (Set.range (cubeInc n)) := by
  rw [range_cubeInc_eq]
  exact isClosed_iInter fun i => isClosed_iInter fun _ =>
    isClosed_eq (continuous_apply i) continuous_const

/-- Helper: a sequence of lower bounds `n ≤ D` for all naturals forces `D = ⊤`. -/
private theorem eq_top_of_forall_natCast_le {D : WithTop ℤ} (h : ∀ n : ℕ, ((n : ℤ) : WithTop ℤ) ≤ D) :
    D = ⊤ := by
  by_contra hne
  obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.1 hne
  have h1 := h (m.toNat + 1)
  rw [← hm] at h1
  have h2 : ((m.toNat + 1 : ℕ) : ℤ) ≤ m := WithTop.coe_le_coe.1 h1
  omega

private theorem isRegularSpace_hilbertCube : IsRegularSpace HilbertCube :=
  isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩

private theorem isNormalSpace_hilbertCube : IsNormalSpace HilbertCube :=
  isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩

private theorem ind_le_hilbertCube (n : ℕ) : ((n : ℤ) : WithTop ℤ) ≤ ind HilbertCube := by
  have hF : IsRegularSpace (Fin n → unitInterval) :=
    isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have hhom : Homeomorphic (Fin n → unitInterval) ↥(Set.range (cubeInc n)) :=
    homeomorphic_iff_nonempty.2 ⟨(isEmbedding_cubeInc n).toHomeomorph⟩
  exact (ind_unitCube_eq n).symm.le.trans
    ((ind_eq_of_homeomorphic hF hhom).le.trans
      (ind_subspace_le_ind isRegularSpace_hilbertCube (Set.range (cubeInc n))))

private theorem Ind_le_hilbertCube (n : ℕ) : ((n : ℤ) : WithTop ℤ) ≤ Ind HilbertCube := by
  have hhom : Homeomorphic (Fin n → unitInterval) ↥(Set.range (cubeInc n)) :=
    homeomorphic_iff_nonempty.2 ⟨(isEmbedding_cubeInc n).toHomeomorph⟩
  exact (Ind_unitCube_eq n).symm.le.trans
    ((Ind_eq_of_homeomorphic hhom).le.trans
      (Ind_closed_subspace_le isNormalSpace_hilbertCube (Set.range (cubeInc n))
        (isClosed_range_cubeInc n)))

private theorem dim_le_hilbertCube (n : ℕ) : ((n : ℤ) : WithTop ℤ) ≤ dim HilbertCube := by
  have hTF : IsTychonoff (Fin n → unitInterval) :=
    isTychonoff_iff_t35Space.2 inferInstance
  have hTHC : IsTychonoff HilbertCube :=
    isTychonoff_iff_t35Space.2 inferInstance
  have hhom : Homeomorphic (Fin n → unitInterval) ↥(Set.range (cubeInc n)) :=
    homeomorphic_iff_nonempty.2 ⟨(isEmbedding_cubeInc n).toHomeomorph⟩
  exact (dim_unitCube_eq n).symm.le.trans
    ((dim_eq_of_homeomorphic hTF (isTychonoff_subspace_of_isTychonoff hTHC _) hhom).le.trans
      (dim_closedSubspace_le_dim_of_isNormalSpace isNormalSpace_hilbertCube (Set.range (cubeInc n))
        (isClosed_range_cubeInc n)))

/-- Engelking 7.3.21. The Menger-Urysohn dimension `ind` of the Hilbert cube `I^{ℵ₀}` is infinite. -/
theorem ind_hilbertCube_eq_top : ind HilbertCube = ⊤ :=
  eq_top_of_forall_natCast_le ind_le_hilbertCube

/-- Engelking 7.3.21. The Brouwer-Čech dimension `Ind` of the Hilbert cube `I^{ℵ₀}` is infinite. -/
theorem Ind_hilbertCube_eq_top : Ind HilbertCube = ⊤ :=
  eq_top_of_forall_natCast_le Ind_le_hilbertCube

/-- Engelking 7.3.21. The covering dimension `dim` of the Hilbert cube `I^{ℵ₀}` is infinite. -/
theorem dim_hilbertCube_eq_top : dim HilbertCube = ⊤ :=
  eq_top_of_forall_natCast_le dim_le_hilbertCube

end Engelking

end I7_3_21

section I7_3_D_dim_transfer

open Set Topology
namespace Engelking

universe u

/-! The remark 7.3.D.dim-transfer says that, by the Katětov-Morita theorem (7.3.2), every theorem of §7.3 from
7.3.4 on also holds with the covering dimension `dim` in place of `Ind`. Each such result is stated below as
its own declaration, with `Ind` replaced by `dim` everywhere (hypotheses and conclusion alike). Items that do not
mention `Ind` (7.3.18, the Brouwer fixed-point theorem) and items already stated with `dim` (7.3.19 to 7.3.21) are
not restated. -/

/-- Helper: on a metrizable space, `Ind` and `dim` agree on every subspace (a subspace of a metrizable space is
metrizable, then apply 7.3.2). -/
private theorem ind_eq_dim_of_subset_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) (A : Set X) : Ind ↥A = dim ↥A :=
  Ind_eq_dim_of_isMetrizable (isMetrizable_subset hX A)

open scoped Uniformity in
/-- Helper: a countable product of metrizable spaces is metrizable. Each factor carries its pseudometrizable
uniformity; the product uniformity is countably generated and `T0`, so `UniformSpace.metrizableSpace` applies. -/
private theorem metrizableSpace_pi_of_countable_I7_3_D_dim_transfer {ι : Type*} [Countable ι] {Y : ι → Type u}
    [∀ i, TopologicalSpace (Y i)] (h : ∀ i, TopologicalSpace.MetrizableSpace (Y i)) :
    TopologicalSpace.MetrizableSpace (∀ i, Y i) := by
  have hPM : ∀ i, TopologicalSpace.PseudoMetrizableSpace (Y i) := fun i => (h i).toPseudoMetrizableSpace
  let U : ∀ i, UniformSpace (Y i) := fun i =>
    @TopologicalSpace.pseudoMetrizableSpaceUniformity (Y i) _ (hPM i)
  have hCG : ∀ i, (𝓤 (Y i)).IsCountablyGenerated := fun i =>
    @TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated (Y i) _ (hPM i)
  have hT0 : ∀ i, T0Space (Y i) := fun i => (h i).toT0Space
  let : UniformSpace (∀ i, Y i) := Pi.uniformSpace Y
  have : (𝓤 (∀ i, Y i)).IsCountablyGenerated := inferInstance
  have : T0Space (∀ i, Y i) := inferInstance
  exact UniformSpace.metrizableSpace

/-- Engelking 7.3.D.dim-transfer (the dimension version of 7.3.4). For every subspace `M` of a metrizable space `X`,
the covering dimension of `M` is at most that of `X`. -/
theorem dim_transfer_subspace_le_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) (M : Set X) :
    dim ↥M ≤ dim X := by
  rw [← ind_eq_dim_of_subset_of_isMetrizable hX M, ← Ind_eq_dim_of_isMetrizable hX]
  exact Ind_subspace_le_Ind_of_isMetrizable hX M

/-- Engelking 7.3.D.dim-transfer (the dimension version of 7.3.5). If a metrizable space `X` has a σ-locally finite
closed cover `F` such that every member has covering dimension at most `n`, then `dim X ≤ n`. -/
theorem dim_transfer_le_of_isMetrizable_of_isSigmaLocallyFiniteClosedCover {S : Type*} {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) (F : S → Set X)
    (hcov : IsClosedCover F) (hsig : IsSigmaLocallyFiniteFamily F)
    (n : ℕ) (hF : ∀ s, dim ↥(F s) ≤ ((n : ℤ) : WithTop ℤ)) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) := by
  rw [← Ind_eq_dim_of_isMetrizable hX]
  exact Ind_le_of_isMetrizable_of_isSigmaLocallyFiniteClosedCover hX F hcov hsig n
    (fun s => by rw [ind_eq_dim_of_subset_of_isMetrizable hX (F s)]; exact hF s)

/-- Engelking 7.3.D.dim-transfer (the dimension version of the lemma 7.3.6). A metrizable space with a
σ-locally finite base consisting of open-and-closed sets has `dim X ≤ 0`. -/
theorem dim_transfer_le_zero_of_isMetrizable_isSigmaLocallyFinite_clopen_base {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) {B : Set (Set X)} (hB : IsBase B)
    (hσ : IsSigmaLocallyFiniteSet B) (hclopen : ∀ U ∈ B, IsClopen U) :
    dim X ≤ ((0 : ℤ) : WithTop ℤ) := by
  rw [← Ind_eq_dim_of_isMetrizable hX]
  exact Ind_le_zero_of_isMetrizable_isSigmaLocallyFinite_clopen_base hX hB hσ hclopen

/-- Engelking 7.3.D.dim-transfer (the dimension version of the lemma 7.3.7). In a metrizable space `X`, if a
subspace `Z` has `dim Z ≤ 0`, then for every closed `A ⊆ X` and open `V ⊇ A` there is an open `U` with
`A ⊆ U`, `closure U ⊆ V` and `Z` disjoint from the frontier of `U`. -/
theorem dim_transfer_exists_isOpen_subset_closure_subset_disjoint_frontier_of_dim_subspace_le_zero
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (Z : Set X)
    (hZ : dim ↥Z ≤ ((0 : ℤ) : WithTop ℤ))
    (A V : Set X) (hA : IsClosed A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ V ∧ Z ∩ frontier U = ∅ := by
  have hZ' : Ind ↥Z ≤ ((0 : ℤ) : WithTop ℤ) := by
    rw [ind_eq_dim_of_subset_of_isMetrizable hX Z]; exact hZ
  exact exists_isOpen_subset_closure_subset_disjoint_frontier_of_Ind_subspace_le_zero hX Z hZ' A V hA hV hAV

/-- Engelking 7.3.D.dim-transfer (the dimension version of 7.3.8). For a metrizable space `X` and a natural number
`n`, the following are equivalent: `dim X ≤ n`; `X` has a σ-locally finite base `B` whose members have frontiers of
covering dimension at most `n - 1`; `X` is the union of a subspace of `dim` at most `n - 1` and a subspace of `dim`
at most `0`. The three conditions are stated as the two equivalences `(i ↔ ii)` and `(ii ↔ iii)`. -/
theorem dim_transfer_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ) :
    (dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∃ B : Set (Set X), IsBase B ∧ IsSigmaLocallyFiniteSet B ∧
        ∀ U ∈ B, dim ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ)) ∧
    ((∃ B : Set (Set X), IsBase B ∧ IsSigmaLocallyFiniteSet B ∧
        ∀ U ∈ B, dim ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ)) ↔
      ∃ Y Z : Set X, Y ∪ Z = univ ∧ dim ↥Y ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) ∧
        dim ↥Z ≤ ((0 : ℤ) : WithTop ℤ)) := by
  have h := Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable hX n
  simp only [ind_eq_dim_of_subset_of_isMetrizable hX, Ind_eq_dim_of_isMetrizable hX] at h
  exact h

/-- Engelking 7.3.D.dim-transfer (the dimension version of the decomposition theorem 7.3.9). A metrizable space `X`
satisfies `dim X ≤ n` (for `n ≥ 0`) exactly when `X` is the union of `n + 1` subsets `Z_1, …, Z_{n+1}`, each with
`dim Z_i ≤ 0`. -/
theorem dim_transfer_le_iff_exists_cover_dim_subspace_le_zero
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∃ Z : Fin (n + 1) → Set X, (⋃ i, Z i = univ) ∧
        ∀ i, dim ↥(Z i) ≤ ((0 : ℤ) : WithTop ℤ) := by
  have h := Ind_le_iff_exists_cover_Ind_subspace_le_zero hX n
  simp only [ind_eq_dim_of_subset_of_isMetrizable hX, Ind_eq_dim_of_isMetrizable hX] at h
  exact h

/-- Engelking 7.3.D.dim-transfer (the dimension version of the addition theorem 7.3.10). For any two subspaces `X`
and `Y` of a metrizable space `Z`, `dim (X ∪ Y) ≤ dim X + dim Y + 1`. -/
theorem dim_transfer_union_le_add_add_one_of_isMetrizable {Z : Type u} [TopologicalSpace Z]
    (hZ : IsMetrizable Z) (X Y : Set Z) :
    dim ↥(X ∪ Y) ≤ dim ↥X + dim ↥Y + 1 := by
  have h := Ind_union_le_Ind_add_Ind_add_one_of_isMetrizable hZ X Y
  simp only [ind_eq_dim_of_subset_of_isMetrizable hZ] at h
  exact h

/-- Engelking 7.3.D.dim-transfer (the dimension version of the separation theorem 7.3.11). In a metrizable space `X`,
let `M` be a subspace with `dim M ≤ n`, `n ≥ 0`. Then for every closed `A ⊆ X` and open `V ⊇ A` there is an open
`U` with `A ⊆ closure U ⊆ V` such that `dim (M ∩ Fr U) ≤ n - 1`. -/
theorem dim_transfer_exists_isOpen_subset_closure_subset_dim_inter_frontier_le
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (M : Set X) (n : ℕ)
    (hM : dim ↥M ≤ ((n : ℤ) : WithTop ℤ))
    (A V : Set X) (hA : IsClosed A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ U : Set X, IsOpen U ∧ A ⊆ closure U ∧ closure U ⊆ V ∧
      dim ↥(M ∩ frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  have hM' : Ind ↥M ≤ ((n : ℤ) : WithTop ℤ) := by
    rw [ind_eq_dim_of_subset_of_isMetrizable hX M]; exact hM
  have h := exists_isOpen_subset_closure_subset_Ind_inter_frontier_le hX M n hM' A V hA hV hAV
  simp only [ind_eq_dim_of_subset_of_isMetrizable hX] at h
  exact h

/-- Engelking 7.3.D.dim-transfer (the dimension version of the corollary 7.3.12). In a metrizable space `X` with
`dim X ≤ n`, for any `n + 1` pairs of disjoint closed sets `(A i, B i)`, there are open sets `U i` with
`A i ⊆ U i ⊆ closure (U i) ⊆ X \ B i`, whose frontiers have empty common intersection. -/
theorem dim_transfer_exists_isOpen_seq_subset_closure_subset_compl_iInter_frontier_eq_empty
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ)
    (hdim : dim X ≤ ((n : ℤ) : WithTop ℤ))
    (A B : Fin (n + 1) → Set X)
    (hA : ∀ i, IsClosed (A i)) (hB : ∀ i, IsClosed (B i))
    (hAB : ∀ i, Disjoint (A i) (B i)) :
    ∃ U : Fin (n + 1) → Set X,
      (∀ i, IsOpen (U i)) ∧
      (∀ i, A i ⊆ U i ∧ U i ⊆ closure (U i) ∧ closure (U i) ⊆ (B i)ᶜ) ∧
      (⋂ i, frontier (U i)) = ∅ := by
  have hdim' : Ind X ≤ ((n : ℤ) : WithTop ℤ) := by
    rw [Ind_eq_dim_of_isMetrizable hX]; exact hdim
  exact exists_isOpen_seq_subset_closure_subset_compl_iInter_frontier_eq_empty hX n hdim' A B hA hB hAB

/-- Engelking 7.3.D.dim-transfer (the dimension version of the example 7.3.13, Euclidean space). For every natural
number `n`, `dim ℝⁿ ≤ n`, where `ℝⁿ` is `Fin n → ℝ`. -/
theorem dim_transfer_euclidean_le (n : ℕ) :
    dim (Fin n → ℝ) ≤ ((n : ℤ) : WithTop ℤ) := by
  have hM : IsMetrizable (Fin n → ℝ) := isMetrizable_iff_metrizableSpace.2 inferInstance
  rw [← Ind_eq_dim_of_isMetrizable hM]
  exact Ind_euclidean_le n

/-- Engelking 7.3.D.dim-transfer (the dimension version of the example 7.3.13, spheres). For every natural number
`n`, the sphere `Sⁿ` (the subspace `unitSphere n` of `ℝ^{n+1}`) satisfies `dim Sⁿ ≤ n`. -/
theorem dim_transfer_sphere_le (n : ℕ) :
    dim ↥(unitSphere n) ≤ ((n : ℤ) : WithTop ℤ) := by
  have hM : IsMetrizable (Fin (n + 1) → ℝ) := isMetrizable_iff_metrizableSpace.2 inferInstance
  rw [← Ind_eq_dim_of_isMetrizable (isMetrizable_subset hM (unitSphere n))]
  exact Ind_unitSphere_le n

/-- Engelking 7.3.D.dim-transfer (the dimension version of the example 7.3.13, cubes). For every natural number
`n`, the cube `Iⁿ` (`Fin n → unitInterval`) satisfies `dim Iⁿ ≤ n`. -/
theorem dim_transfer_cube_le (n : ℕ) :
    dim (Fin n → unitInterval) ≤ ((n : ℤ) : WithTop ℤ) := by
  have hM : IsMetrizable (Fin n → unitInterval) := isMetrizable_iff_metrizableSpace.2 inferInstance
  rw [← Ind_eq_dim_of_isMetrizable hM]
  exact Ind_unitCube_le n

/-- Engelking 7.3.D.dim-transfer (the dimension version of the example 7.3.14). For every infinite cardinal `𝔪`,
the Baire space `B(𝔪)` has covering dimension `dim B(𝔪) = 0`. -/
theorem dim_transfer_baireSpaceOfWeight_eq_zero (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    dim (BaireSpaceOfWeight m) = ((0 : ℤ) : WithTop ℤ) := by
  have hM : IsMetrizable (BaireSpaceOfWeight m) := isMetrizable_iff_metrizableSpace.2 inferInstance
  rw [← Ind_eq_dim_of_isMetrizable hM]
  exact Ind_baireSpaceOfWeight_eq_zero m hm

/-- Engelking 7.3.D.dim-transfer (the dimension version of the universality theorem 7.3.15). For every infinite
cardinal `𝔪`, the Baire space `B(𝔪)` is universal for the metrizable spaces `X` with `dim X = 0` and weight
`w(X) = 𝔪`: it has these properties itself, and every such space embeds in it. -/
theorem dim_transfer_baireSpaceOfWeight_isUniversalFor_metrizable_dim_zero_weight (m : Cardinal.{u})
    (hm : Cardinal.aleph0 ≤ m) :
    IsUniversalFor
      (fun (Y : Type u) [TopologicalSpace Y] =>
        IsMetrizable Y ∧ dim Y = ((0 : ℤ) : WithTop ℤ) ∧ weight Y = m)
      (BaireSpaceOfWeight m) := by
  obtain ⟨⟨hM, h0, hw⟩, hE⟩ := baireSpaceOfWeight_isUniversalFor_metrizable_Ind_zero_weight m hm
  refine ⟨⟨hM, ?_, hw⟩, fun Y _ hY => hE Y ?_⟩
  · rw [← Ind_eq_dim_of_isMetrizable hM]; exact h0
  · obtain ⟨hYM, hY0, hYw⟩ := hY
    exact ⟨hYM, by rw [Ind_eq_dim_of_isMetrizable hYM]; exact hY0, hYw⟩

/-- Engelking 7.3.D.dim-transfer (the dimension version of the product theorem 7.3.16). A countable Cartesian product
of metrizable spaces `X_i` (indexed by `ℕ`) has covering dimension `dim` equal to `0` if and only if each factor has
`dim X_i = 0`. -/
theorem dim_transfer_pi_eq_zero_iff_forall_dim_eq_zero
    {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)] (hX : ∀ i, IsMetrizable (X i)) :
    dim (∀ i, X i) = ((0 : ℤ) : WithTop ℤ) ↔
      ∀ i, dim (X i) = ((0 : ℤ) : WithTop ℤ) := by
  have hP : IsMetrizable (∀ i, X i) :=
    isMetrizable_iff_metrizableSpace.2 (metrizableSpace_pi_of_countable_I7_3_D_dim_transfer fun i => isMetrizable_iff_metrizableSpace.1 (hX i))
  have hI : ∀ i, Ind (X i) = dim (X i) := fun i => Ind_eq_dim_of_isMetrizable (hX i)
  have h := Ind_pi_eq_zero_iff_forall_Ind_eq_zero hX
  rw [Ind_eq_dim_of_isMetrizable hP] at h
  simp only [hI] at h
  exact h

/-- Engelking 7.3.D.dim-transfer (the dimension version of the product inequality 7.3.17). For metrizable spaces `X`
and `Y`, at least one of them non-empty, `dim (X × Y) ≤ dim X + dim Y`. -/
theorem dim_transfer_prod_le_add_of_isMetrizable {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (hX : IsMetrizable X) (hY : IsMetrizable Y)
    (hne : Nonempty X ∨ Nonempty Y) :
    dim (X × Y) ≤ dim X + dim Y := by
  have hP : IsMetrizable (X × Y) := by
    have := isMetrizable_iff_metrizableSpace.1 hX
    have := isMetrizable_iff_metrizableSpace.1 hY
    exact isMetrizable_iff_metrizableSpace.2 inferInstance
  rw [← Ind_eq_dim_of_isMetrizable hP, ← Ind_eq_dim_of_isMetrizable hX,
    ← Ind_eq_dim_of_isMetrizable hY]
  exact Ind_prod_le_Ind_add_Ind_of_isMetrizable hX hY hne

end Engelking

end I7_3_D_dim_transfer

section I7_3_D_ind_Ind_question

open Set Topology
namespace Engelking

universe u

/-- Engelking 7.3.D.ind-Ind-question. Cited fact (Roy, see the historical notes of 7.3; not proved in the
text): there is a completely metrizable space `X` whose small inductive dimension `ind X` is `0`, while its
large inductive dimension `Ind X` and its covering dimension `dim X` are both `1`. Complete metrizability is
Mathlib's `IsCompletelyMetrizableSpace`; the dimensions are those of `Engelking.Glossary.S7_1`. -/
def Cited.exists_completelyMetrizable_ind_zero_Ind_dim_one : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X), TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    ind X = ((0 : ℤ) : WithTop ℤ) ∧ Ind X = ((1 : ℤ) : WithTop ℤ) ∧ dim X = ((1 : ℤ) : WithTop ℤ)

end Engelking

end I7_3_D_ind_Ind_question
