/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import TopologyByExample.Operators.ProductTransfers
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.UrysohnsLemma

/-!
# Normal products with all Lindelöf spaces are Lindelöf

Let `X` be a regular Lindelöf space whose product with every regular Lindelöf space is normal, and
let `Y` be regular and Lindelöf. Embed `Y` as the closed set at infinity in a Lindelöf space `Z`
whose remaining part is the product of a compactification of `Y` with the natural numbers. The part
`X × (Z \ Y)` is a dense Lindelöf subspace of `P = X × Z`. With `K` the Stone–Čech compactification
of `P`, the product `P × K = X × (Z × K)` is normal.

Given an open cover of `P`, let `F` be the part of `K` not covered by open extensions of its
members, and separate the diagonal of `P` from `P × F` by a continuous function `f` on `P × K`.
As in Tamano's characterization of paracompactness, `p ↦ f (p, ·)` is a continuous map from `P` to
the metric space of continuous functions on `K`, and the preimage of every small ball is covered by
finitely many members of the cover. A dense Lindelöf subspace makes countably many balls suffice.
So `P`, and with it its closed subspace `X × Y`, is Lindelöf. This settles TBE-OP-1801.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LindelofProducts

/-- A Tychonoff space with a dense Lindelöf subspace is Lindelöf when its product with its
Stone–Čech compactification is normal. -/
private theorem lindelof_of_normal {P : Type} [TopologicalSpace P] [T35Space P]
    [NormalSpace (P × StoneCech P)] {L : Set P} (hL : IsLindelof L) (hd : Dense L) :
    LindelofSpace P := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hU hcov => ?_⟩
  have hind : IsEmbedding (stoneCechUnit : P → StoneCech P) := isEmbedding_stoneCechUnit
  have hV (i : ι) : ∃ V : Set (StoneCech P), IsOpen V ∧ stoneCechUnit ⁻¹' V = U i :=
    hind.isInducing.isOpen_iff.mp (hU i)
  choose V hV hVU using hV
  let F : Set (StoneCech P) := (⋃ i, V i)ᶜ
  have hF : IsClosed F := (isOpen_iUnion hV).isClosed_compl
  let D : Set (P × StoneCech P) := {p | stoneCechUnit p.1 = p.2}
  have hD : IsClosed D := isClosed_eq (hind.continuous.comp continuous_fst) continuous_snd
  have hdis : Disjoint D (univ ×ˢ F) := by
    refine disjoint_left.mpr ?_
    rintro ⟨p, k⟩ h1 h2
    have h1 : stoneCechUnit p = k := h1
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ p))
    refine h2.2 (mem_iUnion.mpr ⟨i, ?_⟩)
    have h3 : p ∈ stoneCechUnit ⁻¹' V i := by
      rw [hVU i]
      exact hi
    rw [← h1]
    exact h3
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hD (isClosed_univ.prod hF) hdis
  let Φ : C(P, C(StoneCech P, ℝ)) := f.curry
  have hball (p : P) : ∃ t : Finset ι, Φ ⁻¹' Metric.ball (Φ p) (1 / 2) ⊆ ⋃ i ∈ t, U i := by
    let C : Set (StoneCech P) := {k | f (p, k) ≤ 1 / 2}
    have hC : IsCompact C :=
      (isClosed_le (f.continuous.comp (by fun_prop)) continuous_const).isCompact
    have hCV : C ⊆ ⋃ i, V i := by
      intro k hk
      by_contra hkF
      have h1 : f (p, k) = 1 := hf1 ⟨mem_univ p, hkF⟩
      have h2 : f (p, k) ≤ 1 / 2 := hk
      rw [h1] at h2
      norm_num at h2
    obtain ⟨t, ht⟩ := hC.elim_finite_subcover V hV hCV
    refine ⟨t, fun q hq => ?_⟩
    have h1 : dist (Φ q (stoneCechUnit q)) (Φ p (stoneCechUnit q)) < 1 / 2 :=
      (ContinuousMap.dist_apply_le_dist _).trans_lt hq
    have h2 : Φ q (stoneCechUnit q) = 0 := hf0 (show (q, stoneCechUnit q) ∈ D from rfl)
    have h3 : stoneCechUnit q ∈ C := by
      rw [h2, dist_comm, Real.dist_0_eq_abs] at h1
      exact ((le_abs_self _).trans_lt h1).le
    obtain ⟨i, hi, hiV⟩ := mem_iUnion₂.mp (ht h3)
    exact mem_iUnion₂.mpr ⟨i, hi, hVU i ▸ hiV⟩
  choose t ht using hball
  obtain ⟨S, hS, hSL⟩ := hL.elim_countable_subcover (fun p : P => Φ ⁻¹' Metric.ball (Φ p) (1 / 4))
    (fun p => Metric.isOpen_ball.preimage Φ.continuous)
    fun p _ => mem_iUnion.mpr ⟨p, Metric.mem_ball_self (by norm_num)⟩
  refine ⟨⋃ p ∈ S, (t p : Set ι), hS.biUnion fun p _ => (t p).countable_toSet, fun q _ => ?_⟩
  obtain ⟨l, hl, hlL⟩ := hd.inter_open_nonempty _ (Metric.isOpen_ball.preimage Φ.continuous)
    ⟨q, Metric.mem_ball_self (x := Φ q) (by norm_num : (0 : ℝ) < 1 / 4)⟩
  obtain ⟨p, hp, hlp⟩ := mem_iUnion₂.mp (hSL hlL)
  have hqp : q ∈ Φ ⁻¹' Metric.ball (Φ p) (1 / 2) := by
    have h1 : dist (Φ l) (Φ q) < 1 / 4 := hl
    have h2 : dist (Φ l) (Φ p) < 1 / 4 := hlp
    have h3 := dist_triangle_left (Φ q) (Φ p) (Φ l)
    exact show dist (Φ q) (Φ p) < 1 / 2 by linarith
  obtain ⟨i, hi, hqi⟩ := mem_iUnion₂.mp (ht p hqp)
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨p, hp, hi⟩, hqi⟩

section

variable (Y : Type) [TopologicalSpace Y]

/-- The space `Y` at the end of a sequence of copies of its compactification. -/
private abbrev Tower : Type :=
  {p : StoneCech Y × OnePoint ℕ // p.2 = OnePoint.infty → p.1 ∈ range (stoneCechUnit : Y → _)}

private def finitePart : Set (Tower Y) := {p | p.val.2 ≠ OnePoint.infty}

variable {Y}

private def level (n : ℕ) (k : StoneCech Y) : Tower Y :=
  ⟨(k, (n : OnePoint ℕ)), fun h => (OnePoint.coe_ne_infty n h).elim⟩

private theorem continuous_level (n : ℕ) : Continuous (level (Y := Y) n) :=
  Continuous.subtype_mk (by fun_prop) _

private def top (y : Y) : Tower Y := ⟨(stoneCechUnit y, OnePoint.infty), fun _ => ⟨y, rfl⟩⟩

private theorem finitePart_eq : finitePart Y = ⋃ n, range (level (Y := Y) n) := by
  ext p
  constructor
  · intro hp
    obtain ⟨n, hn⟩ := OnePoint.ne_infty_iff_exists.mp hp
    exact mem_iUnion.mpr ⟨n, p.val.1, Subtype.ext (Prod.ext rfl hn)⟩
  · intro hp
    obtain ⟨n, k, rfl⟩ := mem_iUnion.mp hp
    exact OnePoint.coe_ne_infty n

private theorem univ_eq : (univ : Set (Tower Y)) = finitePart Y ∪ range top := by
  refine (eq_univ_of_forall fun p => ?_).symm
  by_cases h : p.val.2 = OnePoint.infty
  · obtain ⟨y, hy⟩ := p.property h
    exact Or.inr ⟨y, Subtype.ext (Prod.ext hy h.symm)⟩
  · exact Or.inl h

private theorem isClosedEmbedding_top [T35Space Y] : IsClosedEmbedding (top (Y := Y)) := by
  refine ⟨?_, ?_⟩
  · have h : IsEmbedding fun y : Y => (stoneCechUnit y, (OnePoint.infty : OnePoint ℕ)) :=
      (isEmbedding_prodMkLeft (OnePoint.infty : OnePoint ℕ)).comp isEmbedding_stoneCechUnit
    exact IsEmbedding.subtypeVal.of_comp_iff.mp h
  · have : range (top (Y := Y)) = {p | p.val.2 = OnePoint.infty} := by
      ext p
      constructor
      · rintro ⟨y, rfl⟩
        rfl
      · intro h
        obtain ⟨y, hy⟩ := p.property h
        exact ⟨y, Subtype.ext (Prod.ext hy h.symm)⟩
    rw [this]
    exact isClosed_eq (by fun_prop) continuous_const

private theorem dense_finitePart : Dense (finitePart Y) := by
  intro p
  by_cases h : p.val.2 = OnePoint.infty
  · have ht : Tendsto (fun n : ℕ => level n p.val.1) atTop (𝓝 p) := by
      refine tendsto_subtype_rng.mpr ?_
      have h1 : Tendsto (fun n : ℕ => (n : OnePoint ℕ)) atTop (𝓝 OnePoint.infty) :=
        (OnePoint.continuous_iff_from_nat id).mp continuous_id
      have h2 : Tendsto (fun n : ℕ => (p.val.1, (n : OnePoint ℕ))) atTop
          (𝓝 (p.val.1, p.val.2)) :=
        tendsto_const_nhds.prodMk_nhds (by rw [h]; exact h1)
      exact h2
    exact mem_closure_of_tendsto ht (.of_forall fun n => OnePoint.coe_ne_infty n)
  · exact subset_closure h

private instance [LindelofSpace Y] : LindelofSpace (Tower Y) := by
  refine ⟨?_⟩
  rw [univ_eq, finitePart_eq]
  refine (isLindelof_iUnion fun n => ?_).union ?_
  · exact (isCompact_range (continuous_level n)).isLindelof
  · refine isLindelof_range ?_
    exact Continuous.subtype_mk (continuous_stoneCechUnit.prodMk continuous_const) _

end

private theorem lindelof_product {X : Type} [TopologicalSpace X] [T35Space X] [LindelofSpace X]
    (h : ∀ (Y : Type) [TopologicalSpace Y],
      RegularSpace Y → T1Space Y → LindelofSpace Y → NormalSpace (X × Y))
    (Y : Type) [TopologicalSpace Y] [T35Space Y] [LindelofSpace Y] : LindelofSpace (X × Y) := by
  let K := StoneCech (X × Tower Y)
  have hN : NormalSpace (X × (Tower Y × K)) := by
    have : LindelofSpace (Tower Y × K) := inferInstance
    exact h (Tower Y × K) inferInstance inferInstance inferInstance
  have hN' : NormalSpace ((X × Tower Y) × K) :=
    (Homeomorph.prodAssoc X (Tower Y) K).isClosedEmbedding.normalSpace
  let L : Set (X × Tower Y) := univ ×ˢ finitePart Y
  have hL : IsLindelof L := by
    have he : L = ⋃ n, range (fun p : X × StoneCech Y => (p.1, level n p.2)) := by
      ext ⟨x, p⟩
      simp only [L, mem_prod, mem_univ, true_and, finitePart_eq, mem_iUnion, mem_range,
        Prod.exists, Prod.mk.injEq]
      exact ⟨fun ⟨n, k, hk⟩ => ⟨n, x, k, rfl, hk⟩, fun ⟨n, _, k, _, hk⟩ => ⟨n, k, hk⟩⟩
    rw [he]
    have : LindelofSpace (X × StoneCech Y) := inferInstance
    exact isLindelof_iUnion fun n => isLindelof_range
      (continuous_fst.prodMk ((continuous_level n).comp continuous_snd))
  have hd : Dense L := dense_univ.prod dense_finitePart
  have := lindelof_of_normal hL hd
  exact ⟨((IsClosedEmbedding.id (X := X)).prodMap
    (isClosedEmbedding_top (Y := Y))).isLindelof_preimage isLindelof_univ⟩

/-- If the product of a regular Lindelöf space with every regular Lindelöf space is normal, then
all these products are Lindelöf. -/
theorem op1801 : EncyclopediaAndHandbook.LindelofNormalProductAllLindelofImpliesLindelof := by
  intro X _ _ _ _ h Y _ _ _ _
  have : NormalSpace X := .of_regularSpace_lindelofSpace
  have : NormalSpace Y := .of_regularSpace_lindelofSpace
  exact lindelof_product h Y

end TopologyByExample.OpenProblems.Resolved.LindelofProducts
