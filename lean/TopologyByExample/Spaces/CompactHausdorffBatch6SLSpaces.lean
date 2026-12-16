/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.CompleteLatticeIntervals
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.MonotoneContinuity
public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.ClopenBackAndForth
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.ForcingBaseTwin092
public import TopologyByExample.Theorems.SparseTwin083
public import TopologyByExample.Theorems.RemainderParovicenko
public import TopologyByExample.Theorems.ScatteredMetricRefinement
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SuslinTreeCompletion
public import TopologyByExample.Theorems.UniformConeCompact

/-!
# Compact S- and L-space results: `MA(ℵ₁)` exclusion and Parovičenko–Suslin compactifications

This file establishes two major independence results for compact Hausdorff spaces:

## Part 1: Elimination of compact L-spaces under `MA(ℵ₁)` (Juhász / Szentmiklóssy)

* `maAlephOne_compact_t2_hereditarilyLindelof_hereditarilySeparable` and
  `maAlephOne_compact_t2_perfectlyNormal_hereditarilySeparable` (under
  `TopologyByExample.CompactHausdorff`): under `MA(ℵ₁)`, every compact Hausdorff hereditarily
  Lindelöf (in particular, every compact Hausdorff perfectly normal) space is hereditarily
  separable. The proof passes from a non-separable subspace to a closed compact Hausdorff ccc
  subspace covered by `ℵ₁` closed nowhere dense sets, and contradicts `MA(ℵ₁)` via a `Type 0`
  inductive poset of nonempty open sets.

## Part 2: Parovičenko's 1963 ZFC `ℕ*`-surjection theorem

* `CompactHausdorff.parovicenko_zfc_surjection_of_zeroDimensional_weight_le_aleph_one`:
  in ZFC, every nonempty compact Hausdorff zero-dimensional space of weight at most `ℵ₁` is a
  continuous image of the Stone–Čech remainder `StoneCechRemainder` (`ℕ*`), proved by a one-sided
  `ω₁`-recursion using countable clopen separation and infinite `G_δ`-interiors in `ℕ*`.

## Part 3: The `βℕ`-quotient compactification `ℕ ∪ L`

* `TopologyByExample.BetaNatCompactification`: given a continuous surjection `f : ℕ* → L` onto a
  compact Hausdorff space `L`, collapsing the fibres of `f` inside `βℕ` yields a separable compact
  Hausdorff space `ℕ ∪ L` containing `L` as a closed subspace and discrete `ℕ` as a dense open
  subspace. It inherits hereditary Lindelöfness (hence perfect normality, hereditary
  paracompactness, complete normality, first countability, cardinality and weight `≤ 𝔠`),
  zero-dimensionality, and failure of hereditary separability (when `L` is non-separable).

## Part 4: Separable compact perfectly normal non-hereditarily-separable spaces under `ST`

From a normal binary Souslin tree `h : SuslinLine.ExistsBinarySouslinTree`:
* `TopologyByExample.SuslinPartialDoubleArrow.Space h` (`K_T`): splitting only the `ℵ₁`-sized
  dense set of principal tree nodes inside the compact Suslin interval `S` produces a compact
  Hausdorff, linearly orderable, zero-dimensional, perfectly normal, non-separable space of
  weight at most `ℵ₁` that surjects continuously onto `S`.
* `TopologyByExample.SuslinParovicenkoZeroDim.Space h` (`ℕ ∪ K_T`): separable, compact Hausdorff,
  zero-dimensional, perfectly normal, hereditarily paracompact, completely normal, first countable,
  disconnected, non-hereditarily-separable.
* `TopologyByExample.SuslinParovicenkoInterval.Space h` (`ℕ ∪ S`): separable, compact Hausdorff,
  perfectly normal, hereditarily paracompact, completely normal, first countable, neither connected
  nor zero-dimensional, non-hereditarily-separable.
* `TopologyByExample.SuslinParovicenkoCone.Space h` (`UniformCone (ℕ ∪ S)`): separable, compact
  Hausdorff, connected, perfectly normal, hereditarily paracompact, completely normal, first
  countable, not zero-dimensional, non-hereditarily-separable.

## Part 5: First-countable compact S-space under `CH` (`CHCompactSSpace`)

* `TopologyByExample.CHCompactSSpace.Space hCH`: under the continuum hypothesis (`𝔠 = ℵ₁`),
  refining the Cantor set `C = ℕ → Bool` via `CHScattered.SpaceOf` produces a locally compact,
  first-countable, zero-dimensional, hereditarily separable scattered space `X` with a continuous
  bijection `f : X → C`. Adjoining `C` as a remainder with countable clopen neighbourhood bases
  `W(c, k) = (inr '' cylinder c k) ∪ (inl '' (f ⁻¹' cylinder c k \ nhdSet (f⁻¹ c) 0))` yields a
  compact Hausdorff, zero-dimensional, first-countable, hereditarily separable space in `Type 0`
  that is not completely normal (hence neither perfectly normal, hereditarily Lindelöf,
  hereditarily paracompact, metrizable, linearly orderable, dyadic, Corson compact, nor scattered).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function Prod.Lex
open scoped Ordinal TopologyByExample

namespace TopologyByExample

open SetTheory

universe u

/-! ## Part 1: Elimination of compact L-spaces under `MA(ℵ₁)` -/

namespace CompactHausdorff

section BaireMA

/-- Index stages for a small (`Type 0`) poset of nonempty open sets in a compact Hausdorff ccc
space closed under binary nonempty intersections and shrinking into `ℵ₁` dense open sets. -/
private def BairePosetIdx : ℕ → Type
  | 0 => PUnit
  | n + 1 => BairePosetIdx n ⊕ (BairePosetIdx n × OmegaOne) ⊕ (BairePosetIdx n × BairePosetIdx n)

/-- Lift an index from stage `n` to stage `n + k` via iterated left injections. -/
private def liftBaireIdx : (n k : ℕ) → BairePosetIdx n → BairePosetIdx (n + k)
  | _, 0, i => i
  | n, k + 1, i => Sum.inl (liftBaireIdx n k i)

/-- Carrier of the `Type 0` forcing poset built from `BairePosetIdx`. -/
private abbrev BaireNode : Type := Σ n : ℕ, BairePosetIdx n

/-- In a regular space, any nonempty open set `U` and closed nowhere dense set `K` admit a nonempty
open subset `V` with `closure V ⊆ U ∩ Kᶜ`. -/
private theorem exists_open_closure_subset_sdiff {Y : Type u} [TopologicalSpace Y] [RegularSpace Y]
    {U K : Set Y} (hUo : IsOpen U) (hUne : U.Nonempty) (hKc : IsClosed K) (hKnwd : interior K = ∅) :
    ∃ V : Set Y, IsOpen V ∧ V.Nonempty ∧ closure V ⊆ U ∩ Kᶜ := by
  have hne : (U ∩ Kᶜ).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    have hUK : U ⊆ K := by
      intro y hyU
      by_contra hyK
      have : y ∈ (∅ : Set Y) := hemp ▸ ⟨hyU, hyK⟩
      exact this
    have hUsub : U ⊆ interior K := interior_maximal hUK hUo
    rw [hKnwd] at hUsub
    obtain ⟨y, hy⟩ := hUne
    exact hUsub hy
  obtain ⟨x, hx⟩ := hne
  obtain ⟨V, hVnhd, hVcl, hVsub⟩ :=
    exists_mem_nhds_isClosed_subset ((hUo.inter hKc.isOpen_compl).mem_nhds hx)
  obtain ⟨W, hWV, hWo, hxW⟩ := mem_nhds_iff.1 hVnhd
  exact ⟨W, hWo, ⟨x, hxW⟩, (closure_minimal hWV hVcl).trans hVsub⟩

/-- Recursive evaluation of a `BairePosetIdx` node to a nonempty open subset of `Y`. -/
private def baireOpenOf {Y : Type u} (shrink : Set Y → OmegaOne → Set Y) :
    (n : ℕ) → BairePosetIdx n → Set Y
  | 0, _ => Set.univ
  | n + 1, Sum.inl i => baireOpenOf shrink n i
  | n + 1, Sum.inr (Sum.inl (i, α)) => shrink (baireOpenOf shrink n i) α
  | n + 1, Sum.inr (Sum.inr (i, j)) =>
      by
        classical
        exact if (baireOpenOf shrink n i ∩ baireOpenOf shrink n j).Nonempty then
          baireOpenOf shrink n i ∩ baireOpenOf shrink n j
        else Set.univ

private theorem baireOpenOf_lift {Y : Type u} (shrink : Set Y → OmegaOne → Set Y) :
    ∀ (n k : ℕ) (i : BairePosetIdx n),
      baireOpenOf shrink (n + k) (liftBaireIdx n k i) = baireOpenOf shrink n i := by
  intro n k
  induction k with
  | zero => intro _; rfl
  | succ k ih =>
    intro i
    change baireOpenOf shrink (n + k) (liftBaireIdx n k i) = baireOpenOf shrink n i
    exact ih i

/-- Cast a stage index along an equality of stage numbers without changing its evaluated open
set. -/
private theorem baireOpenOf_cast {Y : Type u} (shrink : Set Y → OmegaOne → Set Y)
    {n m : ℕ} (hnm : n = m) (i : BairePosetIdx n) :
    baireOpenOf shrink m (hnm ▸ i) = baireOpenOf shrink n i := by
  subst hnm
  rfl

/-- Under `MA(ℵ₁)`, a nonempty compact Hausdorff ccc space (in any universe) cannot be covered by
`ω₁` closed nowhere dense sets. -/
theorem maAlephOne_compact_t2_ccc_not_iUnion_nowhereDense {Y : Type u} [TopologicalSpace Y]
    [Nonempty Y] [CompactSpace Y] [T2Space Y]
    (hMA : MartinsAxiomKappa (Cardinal.aleph.{0} 1))
    (hccc : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (K : OmegaOne → Set Y) (hKcl : ∀ α, IsClosed (K α)) (hKnwd : ∀ α, interior (K α) = ∅) :
    (⋃ α, K α) ≠ Set.univ := by
  classical
  let shrink : Set Y → OmegaOne → Set Y := fun U α ↦
    if h : IsOpen U ∧ U.Nonempty then
      (exists_open_closure_subset_sdiff h.1 h.2 (hKcl α) (hKnwd α)).choose
    else Set.univ
  have hshrink_spec : ∀ {U : Set Y} (hUo : IsOpen U) (hUne : U.Nonempty) (α : OmegaOne),
      IsOpen (shrink U α) ∧ (shrink U α).Nonempty ∧ closure (shrink U α) ⊆ U ∩ (K α)ᶜ := by
    intro U hUo hUne α
    have hcond : IsOpen U ∧ U.Nonempty := ⟨hUo, hUne⟩
    simp only [shrink, dite_eq_left hcond]
    exact (exists_open_closure_subset_sdiff hUo hUne (hKcl α) (hKnwd α)).choose_spec
  have hopenOf : ∀ (n : ℕ) (i : BairePosetIdx n),
      IsOpen (baireOpenOf shrink n i) ∧ (baireOpenOf shrink n i).Nonempty := by
    intro n
    induction n with
    | zero =>
      intro i
      exact ⟨isOpen_univ, univ_nonempty⟩
    | succ n ih =>
      intro i
      rcases i with i | ⟨i, α⟩ | ⟨i, j⟩
      · exact ih i
      · have hi := ih i
        have hs := hshrink_spec hi.1 hi.2 α
        exact ⟨hs.1, hs.2.1⟩
      · simp only [baireOpenOf]
        split_ifs with hne
        · exact ⟨(ih i).1.inter (ih j).1, hne⟩
        · exact ⟨isOpen_univ, univ_nonempty⟩
  let val : BaireNode → Set Y := fun p ↦ baireOpenOf shrink p.1 p.2
  let instPre : Preorder BaireNode :=
    { le := fun p q ↦ val q ⊆ val p
      le_refl := fun _ ↦ Subset.rfl
      le_trans := fun _ _ _ h1 h2 ↦ h2.trans h1 }
  have instNe : Nonempty BaireNode := ⟨⟨0, PUnit.unit⟩⟩
  have hPccc : CCC BaireNode := by
    intro A hA
    have hdisj : ∀ p ∈ A, ∀ q ∈ A, p ≠ q → Disjoint (val p) (val q) := by
      intro p hp q hq hne
      rw [disjoint_left]
      intro y hyp hyq
      let k := max p.1 q.1
      have hkp : p.1 + (k - p.1) = k := Nat.add_sub_of_le (le_max_left _ _)
      have hkq : q.1 + (k - q.1) = k := Nat.add_sub_of_le (le_max_right _ _)
      let ip : BairePosetIdx k := hkp ▸ liftBaireIdx p.1 (k - p.1) p.2
      let iq : BairePosetIdx k := hkq ▸ liftBaireIdx q.1 (k - q.1) q.2
      have hip : baireOpenOf shrink k ip = val p :=
        (baireOpenOf_cast shrink hkp _).trans (baireOpenOf_lift shrink p.1 (k - p.1) p.2)
      have hiq : baireOpenOf shrink k iq = val q :=
        (baireOpenOf_cast shrink hkq _).trans (baireOpenOf_lift shrink q.1 (k - q.1) q.2)
      let r : BaireNode := ⟨k + 1, Sum.inr (Sum.inr (ip, iq))⟩
      have hr_val : val r = val p ∩ val q := by
        have hne_pq : (val p ∩ val q).Nonempty := ⟨y, hyp, hyq⟩
        change (if (baireOpenOf shrink k ip ∩ baireOpenOf shrink k iq).Nonempty then
            baireOpenOf shrink k ip ∩ baireOpenOf shrink k iq else Set.univ) = val p ∩ val q
        rw [hip, hiq, ite_eq_left hne_pq]
      have hpr : p ≤ r := by change val r ⊆ val p; rw [hr_val]; exact inter_subset_left
      have hqr : q ≤ r := by change val r ⊆ val q; rw [hr_val]; exact inter_subset_right
      exact hA p hp q hq hne ⟨r, hpr, hqr⟩
    have hinj : InjOn val A := by
      intro p hp q hq hEq
      by_contra hne
      obtain ⟨y, hy⟩ := (hopenOf p.1 p.2).2
      exact (disjoint_left.1 (hdisj p hp q hq hne)) hy (hEq ▸ hy)
    have hcnt : (val '' A).Countable := hccc (val '' A)
      (by rintro _ ⟨p, _, rfl⟩; exact hopenOf p.1 p.2)
      (by
        rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hne
        exact hdisj p hp q hq fun h ↦ hne (congrArg val h))
    exact countable_of_injective_of_countable_image hinj hcnt
  let D : OmegaOne → Set BaireNode := fun α ↦ {p : BaireNode | closure (val p) ⊆ (K α)ᶜ}
  have hD_prop : ∀ d ∈ range D, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨α, rfl⟩
    refine ⟨fun p q hpq hp ↦ (closure_mono hpq).trans hp, fun p ↦ ?_⟩
    let q : BaireNode := ⟨p.1 + 1, Sum.inr (Sum.inl (p.2, α))⟩
    have hq_val : val q = shrink (val p) α := rfl
    have hspec := hshrink_spec (hopenOf p.1 p.2).1 (hopenOf p.1 p.2).2 α
    refine ⟨q, ?_, ?_⟩
    · change closure (val q) ⊆ (K α)ᶜ
      rw [hq_val]
      exact hspec.2.2.trans inter_subset_right
    · change val q ⊆ val p
      rw [hq_val]
      exact subset_closure.trans (hspec.2.2.trans inter_subset_left)
  have hDcard : #(range D) ≤ Cardinal.aleph.{0} 1 := by
    have hmk : #OmegaOne = Cardinal.aleph.{0} 1 := by
      change #(ω₁ : Ordinal.{0}).ToType = _
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact Cardinal.mk_range_le.trans_eq hmk
  obtain ⟨G, ⟨⟨p₀, hp₀G⟩, hGdir, _⟩, hGmeet⟩ := hMA BaireNode hPccc (range D) hD_prop hDcard
  have hfip : (⋂ p : G, closure (val p.val)).Nonempty := by
    apply CompactSpace.iInter_nonempty (fun p : G ↦ isClosed_closure)
    intro t
    have hfin : ∃ q ∈ G, ∀ p ∈ t, p.val ≤ q := by
      induction t using Finset.induction_on with
      | empty => exact ⟨p₀, hp₀G, fun _ h ↦ False.elim (Finset.notMem_empty _ h)⟩
      | insert a s _ ih =>
        obtain ⟨q₁, hq₁G, hq₁⟩ := ih
        obtain ⟨q₂, hq₂G, h1, h2⟩ := hGdir q₁ hq₁G a.val a.property
        refine ⟨q₂, hq₂G, fun p hp ↦ ?_⟩
        rcases Finset.mem_insert.1 hp with rfl | hps
        · exact h2
        · exact (hq₁ p hps).trans h1
    obtain ⟨q, _, hq⟩ := hfin
    obtain ⟨y, hy⟩ := (hopenOf q.1 q.2).2
    exact ⟨y, mem_iInter₂.2 fun p hp ↦ subset_closure (hq p hp hy)⟩
  obtain ⟨y, hy⟩ := hfip
  intro huniv
  have hyU : y ∈ ⋃ α, K α := huniv.symm ▸ mem_univ y
  obtain ⟨α, hyK⟩ := mem_iUnion.1 hyU
  obtain ⟨p, hpG, hpD⟩ := hGmeet (D α) ⟨α, rfl⟩
  have hyp : y ∈ closure (val p) := mem_iInter.1 hy ⟨p, hpG⟩
  exact hpD hyp hyK

end BaireMA

/-- **Elimination of compact L-spaces under `MA(ℵ₁)` (Juhász / Szentmiklóssy)**: under `MA(ℵ₁)`,
every compact Hausdorff hereditarily Lindelöf space is hereditarily separable. -/
theorem maAlephOne_compact_t2_hereditarilyLindelof_hereditarilySeparable {X : Type u}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [HereditarilyLindelofSpace X]
    (hMA : MartinsAxiomKappa (Cardinal.aleph.{0} 1)) :
    HereditarilySeparableSpace X := by
  classical
  have : PerfectlyNormalSpace X :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  refine ⟨fun S ↦ ?_⟩
  by_contra hns
  have hstep : ∀ E : Set X, E ⊆ S → E.Countable → ∃ y ∈ S, y ∉ closure E := by
    intro E hES hEc
    by_contra h
    push Not at h
    apply hns
    refine ⟨⟨Subtype.val ⁻¹' E, hEc.preimage Subtype.val_injective, ?_⟩⟩
    rw [dense_iff_inter_open]
    intro U hUo ⟨⟨y, hyS⟩, hyU⟩
    obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hUo
    obtain ⟨z, hzV, hzE⟩ := mem_closure_iff.1 (h y hyS) V hVo hyU
    exact ⟨⟨z, hES hzE⟩, hzV, hzE⟩
  have hSne : S.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    have : IsEmpty S := by rw [hemp]; infer_instance
    exact hns inferInstance
  let x : OmegaOne → X :=
    wellFounded_lt.fix fun α rec ↦
      let E : Set X := range fun β : Iio α ↦ rec β.val β.property
      if h : E ⊆ S ∧ E.Countable then (hstep E h.1 h.2).choose else hSne.some
  have hx_spec : ∀ α : OmegaOne, x α ∈ S ∧ x α ∉ closure (x '' Iio α) := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      let E : Set X := range fun β : Iio α ↦ x β.val
      have hEeq : E = x '' Iio α := by
        ext z
        simp only [E, mem_range, mem_image, mem_Iio, Subtype.exists, exists_prop]
      have hES : E ⊆ S := by
        rintro _ ⟨β, rfl⟩
        exact (ih β.val β.property).1
      have hEc : E.Countable := by
        have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
        exact countable_range _
      have hx_eq : x α = (hstep E hES hEc).choose := by
        dsimp only [x]
        rw [WellFounded.fix_eq]
        exact dite_eq_left_of_eq_true (eq_true ⟨hES, hEc⟩)
      rw [hx_eq, ← hEeq]
      exact (hstep E hES hEc).choose_spec
  let Z : Set X := closure (range x)
  have hZcl : IsClosed Z := isClosed_closure
  have : CompactSpace Z := isCompact_iff_compactSpace.1 hZcl.isCompact
  let F : OmegaOne → Set Z := fun α ↦ Subtype.val ⁻¹' closure (x '' Iio α)
  have hFcl : ∀ α, IsClosed (F α) := fun _ ↦ isClosed_closure.preimage continuous_subtypeVal
  have hFmono : Monotone F := fun _ _ hle ↦
    preimage_mono (closure_mono (image_mono (Iio_subset_Iio hle)))
  let U : OmegaOne → Set Z := fun α ↦ interior (F α)
  have hUmono : Monotone U := fun _ _ hle ↦ interior_mono (hFmono hle)
  have hLind : IsLindelof (⋃ α, U α) := HereditarilyLindelofSpace.isLindelof _
  obtain ⟨t, htc, htcov⟩ :=
    hLind.elim_countable_subcover U (fun _ ↦ isOpen_interior) Subset.rfl
  obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable htc
  have hU_le : ∀ α : OmegaOne, U α ⊆ U α₀ := fun α z hz ↦ by
    obtain ⟨β, hβt, hzβ⟩ := mem_iUnion₂.1 (htcov (mem_iUnion.2 ⟨α, hz⟩))
    exact hUmono (hα₀ hβt) hzβ
  let Y : Set Z := (U α₀)ᶜ
  have hYcl : IsClosed Y := isOpen_interior.isClosed_compl
  have : CompactSpace Y := isCompact_iff_compactSpace.1 hYcl.isCompact
  have hx₀Z : x α₀ ∈ Z := subset_closure (mem_range_self α₀)
  have hx₀Y : (⟨x α₀, hx₀Z⟩ : Z) ∈ Y := fun hmem ↦
    (hx_spec α₀).2 (show (⟨x α₀, hx₀Z⟩ : Z) ∈ F α₀ from interior_subset hmem)
  have : Nonempty Y := ⟨⟨⟨x α₀, hx₀Z⟩, hx₀Y⟩⟩
  have hYccc : ∀ T : Set (Set Y), (∀ s ∈ T, IsOpen s ∧ s.Nonempty) → T.PairwiseDisjoint id →
      T.Countable := countableChainCondition_of_hereditarilyLindelofSpace
  let K : OmegaOne → Set Y := fun α ↦ Subtype.val ⁻¹' F α
  have hKcl : ∀ α, IsClosed (K α) := fun α ↦ (hFcl α).preimage continuous_subtypeVal
  have hKnwd : ∀ α, interior (K α) = ∅ := by
    intro α
    rw [eq_empty_iff_forall_notMem]
    intro y hy
    obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.1 (isOpen_interior : IsOpen (interior (K α)))
    have hWsub : W ∪ U α₀ ⊆ F (max α α₀) := by
      rintro z (hzW | hzU)
      · by_cases hz : z ∈ U α₀
        · exact hFmono (le_max_right α α₀) (interior_subset hz)
        · have hzY : z ∈ Y := hz
          have hzint : (⟨z, hzY⟩ : Y) ∈ interior (K α) := hWpre ▸ hzW
          have hzK : (⟨z, hzY⟩ : Y) ∈ K α := interior_subset hzint
          exact hFmono (le_max_left α α₀) hzK
      · exact hFmono (le_max_right α α₀) (interior_subset hzU)
    have hWU_le : W ∪ U α₀ ⊆ U α₀ :=
      (interior_maximal hWsub (hWo.union isOpen_interior)).trans (hU_le (max α α₀))
    have hyW : y.val ∈ W := by
      have : y ∈ Subtype.val ⁻¹' W := hWpre.symm ▸ hy
      exact this
    exact y.property (hWU_le (Or.inl hyW))
  have hKcov : (⋃ α, K α) = Set.univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨u, hu_range, hu_lim⟩ := mem_closure_iff_seq_limit.1 y.val.property
    choose β hβ using hu_range
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range β)
    refine mem_iUnion.2 ⟨Order.succ γ, ?_⟩
    apply mem_closure_of_tendsto hu_lim
    exact Eventually.of_forall fun n ↦
      ⟨β n, Order.lt_succ_of_le (hγ (mem_range_self n)), hβ n⟩
  exact maAlephOne_compact_t2_ccc_not_iUnion_nowhereDense hMA hYccc K hKcl hKnwd hKcov

/-- **Szentmiklóssy's / Juhász's `MA(ℵ₁)` theorem**: under `MA(ℵ₁)`, every compact Hausdorff
perfectly normal space is hereditarily separable. -/
theorem maAlephOne_compact_t2_perfectlyNormal_hereditarilySeparable {X : Type u}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X]
    (hMA : MartinsAxiomKappa (Cardinal.aleph.{0} 1)) :
    HereditarilySeparableSpace X :=
  have : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  maAlephOne_compact_t2_hereditarilyLindelof_hereditarilySeparable hMA

/-! ## Part 2: Parovičenko's 1963 ZFC `ℕ*`-surjection theorem -/

section ParovicenkoZFC

open ClopenPatterns

/-- One-sided extension of a partial correspondence from `K` into `StoneCechRemainder`: include
one prescribed clopen of `K`. -/
private theorem exists_extend_left_remainder {K : Type} [TopologicalSpace K]
    (S : State K StoneCechRemainder) (U : Clopens K) :
    ∃ T : State K StoneCechRemainder, S.pairs ⊆ T.pairs ∧ ∃ V, (U, V) ∈ T.pairs := by
  obtain ⟨V, hV⟩ := S.corresponds.extend_left StoneCechRemainder.countableSeparation
    StoneCechRemainder.infiniteGdeltaInterior S.countable U
  exact ⟨⟨insert (U, V) S.pairs, S.countable.insert _, hV⟩, subset_insert _ _, V, mem_insert _ _⟩

/-- Specification for one step of the one-sided `ω₁`-recursion into `StoneCechRemainder`. -/
private def LeftStepSpec {K : Type} [TopologicalSpace K] {a : OmegaOne}
    (old : Iio a → State K StoneCechRemainder) (U : Clopens K)
    (T : State K StoneCechRemainder) : Prop :=
  (∀ b, (old b).pairs ⊆ T.pairs) ∧ ∃ V, (U, V) ∈ T.pairs

/-- Every coherent countable history extends to include the next scheduled clopen of `K`. -/
private theorem exists_left_step {K : Type} [TopologicalSpace K] [Nonempty K]
    {a : OmegaOne} (old : Iio a → State K StoneCechRemainder) (hg : BackAndForth.Good old)
    (U : Clopens K) : ∃ T, LeftStepSpec old U T := by
  obtain ⟨T, hT, hU⟩ := exists_extend_left_remainder (BackAndForth.past old hg) U
  exact ⟨T, fun b ↦ (subset_iUnion (BackAndForth.pastSets old) (some b)).trans hT, hU⟩

/-- Chosen next state in the one-sided recursion into `StoneCechRemainder`. -/
private def leftNext {K : Type} [TopologicalSpace K] [Nonempty K]
    (a : OmegaOne) (old : Iio a → State K StoneCechRemainder) (U : Clopens K) :
    State K StoneCechRemainder := by
  classical
  exact if hg : BackAndForth.Good old then (exists_left_step old hg U).choose else State.empty

private theorem leftNext_spec {K : Type} [TopologicalSpace K] [Nonempty K]
    (a : OmegaOne) (old : Iio a → State K StoneCechRemainder) (hg : BackAndForth.Good old)
    (U : Clopens K) : LeftStepSpec old U (leftNext a old U) := by
  simp only [leftNext, dite_eq_left hg]
  exact (exists_left_step old hg U).choose_spec

/-- The `ω₁`-sequence of partial correspondences enumerating all clopens of `K`. -/
private def leftStages {K : Type} [TopologicalSpace K] [Nonempty K]
    (A : OmegaOne → Clopens K) : OmegaOne → State K StoneCechRemainder :=
  wellFounded_lt.fix fun a old ↦ leftNext a (fun b ↦ old b.val b.property) (A a)

private theorem leftStages_spec {K : Type} [TopologicalSpace K] [Nonempty K]
    (A : OmegaOne → Clopens K) (a : OmegaOne) :
    LeftStepSpec (fun b : Iio a ↦ leftStages A b.val) (A a) (leftStages A a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    with
  | h a ih =>
    have hg : BackAndForth.Good (fun b : Iio a ↦ leftStages A b.val) := fun b c hbc ↦
      (ih c.val c.property).1 ⟨b.val, hbc⟩
    conv_rhs => rw [leftStages, WellFounded.fix_eq]
    exact leftNext_spec a _ hg (A a)

private theorem corresponds_leftStages_union {K : Type} [TopologicalSpace K] [Nonempty K]
    (A : OmegaOne → Clopens K) :
    Corresponds (⋃ a, (leftStages A a).pairs) := by
  apply Corresponds.iUnion (fun a ↦ (leftStages A a).corresponds)
  intro a b
  rcases le_total a b with hab | hba
  · refine ⟨b, ?_, subset_rfl⟩
    rcases hab.eq_or_lt with rfl | hab
    · exact subset_rfl
    · exact (leftStages_spec A b).1 ⟨a, hab⟩
  · refine ⟨a, subset_rfl, ?_⟩
    rcases hba.eq_or_lt with rfl | hba
    · exact subset_rfl
    · exact (leftStages_spec A a).1 ⟨b, hba⟩

/-- **Parovičenko's 1963 ZFC surjection theorem** (zero-dimensional form): every nonempty compact
Hausdorff zero-dimensional space of weight at most `ℵ₁` is a continuous image of the Stone–Čech
remainder `StoneCechRemainder` (`ℕ*`). -/
theorem parovicenko_zfc_surjection_of_zeroDimensional_weight_le_aleph_one {K : Type}
    [TopologicalSpace K] [Nonempty K] [CompactSpace K] [T2Space K] [ZeroDimensionalSpace K]
    (hw : WeightAtMost K (Cardinal.aleph.{0} 1)) :
    ∃ f : StoneCechRemainder → K, Continuous f ∧ Surjective f := by
  classical
  have hcard : #(Clopens K) ≤ #OmegaOne := by
    have hmk : #OmegaOne = Cardinal.aleph.{0} 1 := by
      change #(ω₁ : Ordinal.{0}).ToType = _
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [hmk]
    exact cardinal_clopens_le Cardinal.aleph0_lt_aleph_one.le hw
  obtain ⟨e⟩ := hcard
  let A : OmegaOne → Clopens K := Function.invFun e
  have hA : Surjective A := (Function.leftInverse_invFun e.injective).surjective
  let R : Set (Clopens K × Clopens StoneCechRemainder) := ⋃ a, (leftStages A a).pairs
  have hR : Corresponds R := corresponds_leftStages_union A
  have hSP : SamePatterns (fun i : R ↦ i.val.1) (fun i : R ↦ i.val.2) := hR.samePatterns
  have hR_left : Surjective (fun i : R ↦ i.val.1) := by
    intro U
    obtain ⟨a, rfl⟩ := hA U
    obtain ⟨V, hV⟩ := (leftStages_spec A a).2
    exact ⟨⟨(A a, V), mem_iUnion.2 ⟨a, hV⟩⟩, rfl⟩
  choose f hf using hSP.symm.exists_signature
  refine ⟨f, continuous_of_signature hR_left hf, fun x ↦ ?_⟩
  obtain ⟨p, hp⟩ := hSP.exists_signature x
  exact ⟨p, signature_injective hR_left ((hf p).trans hp)⟩

end ParovicenkoZFC

end CompactHausdorff

/-! ## Part 3: The `βℕ`-quotient compactification `ℕ ∪ L` -/

/-- The compactification `ℕ ∪ L` obtained from `Ultrafilter ℕ` (`βℕ`) by collapsing the remainder
`StoneCechRemainder` (`ℕ*`) onto `L` along a map `f : StoneCechRemainder → L`. -/
@[ext]
structure BetaNatCompactification (L : Type) (f : StoneCechRemainder → L) : Type where
  /-- The underlying point in `ℕ ⊕ L`. -/
  toSum : ℕ ⊕ L

namespace BetaNatCompactification

section Basic

variable {L : Type} {f : StoneCechRemainder → L}

/-- The isolated natural-number point `n ∈ ℕ` in `ℕ ∪ L`. -/
def natPt (n : ℕ) : BetaNatCompactification L f := ⟨Sum.inl n⟩

/-- The remainder point `y ∈ L` in `ℕ ∪ L`. -/
def remPt (y : L) : BetaNatCompactification L f := ⟨Sum.inr y⟩

theorem natPt_injective : Injective (natPt (L := L) (f := f)) := fun _ _ h ↦
  Sum.inl_injective (congrArg toSum h)

theorem remPt_injective : Injective (remPt (L := L) (f := f)) := fun _ _ h ↦
  Sum.inr_injective (congrArg toSum h)

theorem natPt_ne_remPt (n : ℕ) (y : L) :
    (natPt n : BetaNatCompactification L f) ≠ remPt y := fun h ↦
  Sum.inl_ne_inr (congrArg toSum h)

/-- The canonical quotient projection `π : βℕ → ℕ ∪ L`. -/
def proj (f : StoneCechRemainder → L) (u : Ultrafilter ℕ) : BetaNatCompactification L f := by
  classical
  exact if hu : u ∈ range (pure : ℕ → Ultrafilter ℕ) then natPt hu.choose else remPt (f ⟨u, hu⟩)

@[simp]
theorem proj_pure (f : StoneCechRemainder → L) (n : ℕ) :
    proj f (pure n) = natPt n := by
  classical
  have hmem : (pure n : Ultrafilter ℕ) ∈ range (pure : ℕ → Ultrafilter ℕ) := mem_range_self n
  simp only [proj, dite_eq_left hmem]
  exact congrArg natPt (Ultrafilter.pure_injective hmem.choose_spec)

@[simp]
theorem proj_remainder (f : StoneCechRemainder → L) (u : StoneCechRemainder) :
    proj f u.val = remPt (f u) := by
  classical
  simp only [proj, dite_eq_right u.property]
  rfl

/-- The quotient topology on `ℕ ∪ L` coinduced by `proj f : βℕ → ℕ ∪ L`. -/
instance instTopologicalSpace : TopologicalSpace (BetaNatCompactification L f) :=
  TopologicalSpace.coinduced (proj f) inferInstance

theorem continuous_proj : Continuous (proj f) :=
  continuous_coinduced_rng

theorem isOpen_iff_preimage {U : Set (BetaNatCompactification L f)} :
    IsOpen U ↔ IsOpen (proj f ⁻¹' U) := Iff.rfl

theorem isClosed_iff_preimage {F : Set (BetaNatCompactification L f)} :
    IsClosed F ↔ IsClosed (proj f ⁻¹' F) := by
  rw [← isOpen_compl_iff, ← isOpen_compl_iff, isOpen_iff_preimage, preimage_compl]

theorem surjective_proj (hfsurj : Surjective f) : Surjective (proj f) := by
  rintro ⟨n | y⟩
  · exact ⟨pure n, proj_pure f n⟩
  · obtain ⟨u, rfl⟩ := hfsurj y
    exact ⟨u.val, proj_remainder f u⟩

theorem preimage_singleton_natPt (n : ℕ) :
    proj f ⁻¹' {natPt n} = {(pure n : Ultrafilter ℕ)} := by
  ext u
  constructor
  · intro hu
    by_cases hmem : u ∈ range (pure : ℕ → Ultrafilter ℕ)
    · obtain ⟨m, rfl⟩ := hmem
      simp only [mem_preimage, proj_pure, mem_singleton_iff] at hu
      rw [natPt_injective hu]
      rfl
    · simp only [mem_preimage, mem_singleton_iff] at hu
      have hrem : proj f u = remPt (f ⟨u, hmem⟩) := proj_remainder f ⟨u, hmem⟩
      exact False.elim (natPt_ne_remPt n _ (hu.symm.trans hrem))
  · rintro rfl
    simp

theorem isOpen_singleton_natPt (n : ℕ) :
    IsOpen ({natPt n} : Set (BetaNatCompactification L f)) := by
  rw [isOpen_iff_preimage, preimage_singleton_natPt]
  have hEq : {(pure n : Ultrafilter ℕ)} = {u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u} := by
    ext u
    simp only [mem_singleton_iff, mem_ofPred_eq]
    constructor
    · rintro rfl; exact Ultrafilter.mem_pure.2 rfl
    · intro hu; exact Ultrafilter.eq_of_le (Filter.le_pure_iff.2 hu)
  rw [hEq]
  exact ultrafilter_isOpen_basic {n}

/-- The remainder subtype `StoneCechRemainder` is closed inside `Ultrafilter ℕ`. -/
private theorem isClosed_stoneCechRemainder :
    IsClosed ((range (pure : ℕ → Ultrafilter ℕ))ᶜ : Set (Ultrafilter ℕ)) := by
  have hop : IsOpen (range (pure : ℕ → Ultrafilter ℕ)) := by
    have hEq : range (pure : ℕ → Ultrafilter ℕ) =
        ⋃ n : ℕ, {u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u} := by
      ext u
      simp only [mem_range, mem_iUnion, mem_ofPred_eq]
      constructor
      · rintro ⟨n, rfl⟩; exact ⟨n, Ultrafilter.mem_pure.2 rfl⟩
      · rintro ⟨n, hu⟩; exact ⟨n, (Ultrafilter.eq_of_le (Filter.le_pure_iff.2 hu)).symm⟩
    rw [hEq]
    exact isOpen_iUnion fun n ↦ ultrafilter_isOpen_basic {n}
  exact hop.isClosed_compl

/-- The subtype inclusion `StoneCechRemainder → Ultrafilter ℕ` is a closed embedding. -/
private theorem isClosedEmbedding_stoneCechRemainder :
    IsClosedEmbedding (Subtype.val : StoneCechRemainder → Ultrafilter ℕ) :=
  isClosed_stoneCechRemainder.isClosedEmbedding_subtypeVal

/-- `range (pure : ℕ → Ultrafilter ℕ)` is dense in `Ultrafilter ℕ`. -/
private theorem dense_range_pure_ultrafilter :
    Dense (range (pure : ℕ → Ultrafilter ℕ)) :=
  denseRange_pure

/-- `range natPt` is dense in `ℕ ∪ L` whenever `f` is surjective. -/
theorem dense_range_natPt (hfsurj : Surjective f) :
    Dense (range (natPt (L := L) (f := f))) := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨u, rfl⟩ := surjective_proj hfsurj x
  obtain ⟨v, hvU, n, rfl⟩ :=
    dense_iff_inter_open.1 dense_range_pure_ultrafilter (proj f ⁻¹' U) hUo ⟨u, hxU⟩
  exact ⟨natPt n, by simpa only [mem_preimage, proj_pure] using hvU, mem_range_self n⟩

/-- `ℕ ∪ L` is separable whenever `f` is surjective. -/
theorem separableSpace (hfsurj : Surjective f) :
    SeparableSpace (BetaNatCompactification L f) :=
  ⟨⟨range natPt, countable_range _, dense_range_natPt hfsurj⟩⟩

/-- `ℕ ∪ L` is compact whenever `f` is surjective. -/
theorem compactSpace (hfsurj : Surjective f) :
    CompactSpace (BetaNatCompactification L f) := by
  have hEq : range (proj f) = Set.univ := (surjective_proj hfsurj).range_eq
  rw [← isCompact_univ_iff, ← hEq]
  exact isCompact_range continuous_proj

/-- `proj f : βℕ → ℕ ∪ L` is a closed map whenever `f` is continuous into a Hausdorff space `L`. -/
theorem isClosedMap_proj [TopologicalSpace L] [T2Space L] (hf : Continuous f) :
    IsClosedMap (proj f) := by
  intro F hFc
  rw [isClosed_iff_preimage]
  have hEq : proj f ⁻¹' (proj f '' F) =
      F ∪ Subtype.val ''
        (f ⁻¹' (f '' ((Subtype.val : StoneCechRemainder → Ultrafilter ℕ) ⁻¹' F))) := by
    ext u
    constructor
    · rintro ⟨v, hvF, hvu⟩
      by_cases hu : u ∈ range (pure : ℕ → Ultrafilter ℕ)
      · obtain ⟨n, rfl⟩ := hu
        rw [proj_pure] at hvu
        by_cases hv : v ∈ range (pure : ℕ → Ultrafilter ℕ)
        · obtain ⟨m, rfl⟩ := hv
          rw [proj_pure] at hvu
          rw [natPt_injective hvu] at hvF
          exact Or.inl hvF
        · rw [proj_remainder f ⟨v, hv⟩] at hvu
          exact False.elim (natPt_ne_remPt n _ hvu.symm)
      · right
        rw [proj_remainder f ⟨u, hu⟩] at hvu
        by_cases hv : v ∈ range (pure : ℕ → Ultrafilter ℕ)
        · obtain ⟨m, rfl⟩ := hv
          rw [proj_pure] at hvu
          exact False.elim (natPt_ne_remPt m _ hvu)
        · rw [proj_remainder f ⟨v, hv⟩] at hvu
          refine ⟨⟨u, hu⟩, ?_, rfl⟩
          exact ⟨⟨v, hv⟩, hvF, remPt_injective hvu⟩
    · rintro (huF | ⟨u', ⟨v', hv'F, hfv⟩, rfl⟩)
      · exact ⟨u, huF, rfl⟩
      · refine ⟨v'.val, hv'F, ?_⟩
        let u'' : StoneCechRemainder := u'
        change proj f v'.val = proj f u''.val
        rw [proj_remainder f v', proj_remainder f u'', hfv]
  rw [hEq]
  have h1 : IsCompact ((Subtype.val : StoneCechRemainder → Ultrafilter ℕ) ⁻¹' F) :=
    isClosedEmbedding_stoneCechRemainder.isCompact_preimage hFc.isCompact
  have h2 : IsClosed (f '' ((Subtype.val : StoneCechRemainder → Ultrafilter ℕ) ⁻¹' F)) :=
    (h1.image hf).isClosed
  have h3 : IsClosed (f ⁻¹' (f '' ((Subtype.val : StoneCechRemainder → Ultrafilter ℕ) ⁻¹' F))) :=
    h2.preimage hf
  exact hFc.union (isClosedEmbedding_stoneCechRemainder.isClosedMap _ h3)

/-- Every point preimage under `proj f` is closed in `βℕ`. -/
private theorem isClosed_preimage_singleton_proj [TopologicalSpace L] [T1Space L]
    (hf : Continuous f) (x : BetaNatCompactification L f) :
    IsClosed (proj f ⁻¹' {x}) := by
  rcases x with ⟨n | y⟩
  · change IsClosed (proj f ⁻¹' {natPt n})
    rw [preimage_singleton_natPt]
    exact isClosed_singleton
  · have hEq : proj f ⁻¹' {remPt y} =
        Subtype.val '' (f ⁻¹' ({y} : Set L)) := by
      ext u
      constructor
      · intro hu
        by_cases hmem : u ∈ range (pure : ℕ → Ultrafilter ℕ)
        · obtain ⟨n, rfl⟩ := hmem
          simp only [mem_preimage, proj_pure, mem_singleton_iff] at hu
          exact False.elim (natPt_ne_remPt n y hu)
        · simp only [mem_preimage, mem_singleton_iff] at hu
          rw [proj_remainder f ⟨u, hmem⟩] at hu
          exact ⟨⟨u, hmem⟩, remPt_injective hu, rfl⟩
      · rintro ⟨u', hu', rfl⟩
        let u'' : StoneCechRemainder := u'
        change proj f u''.val = remPt y
        rw [proj_remainder f u'']
        exact congrArg remPt hu'
    change IsClosed (proj f ⁻¹' {remPt y})
    rw [hEq]
    exact isClosedEmbedding_stoneCechRemainder.isClosedMap _ (isClosed_singleton.preimage hf)

/-- `ℕ ∪ L` is Hausdorff whenever `f : ℕ* → L` is continuous and surjective into Hausdorff `L`. -/
theorem t2Space [TopologicalSpace L] [T2Space L] (hf : Continuous f) (hfsurj : Surjective f) :
    T2Space (BetaNatCompactification L f) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hFx : IsClosed (proj f ⁻¹' {x}) := isClosed_preimage_singleton_proj hf x
  have hFy : IsClosed (proj f ⁻¹' {y}) := isClosed_preimage_singleton_proj hf y
  have hdisj : Disjoint (proj f ⁻¹' {x}) (proj f ⁻¹' {y}) :=
    (disjoint_singleton.2 hxy).preimage (proj f)
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := normal_separation hFx hFy hdisj
  let U' : Set (BetaNatCompactification L f) := (proj f '' Uᶜ)ᶜ
  let V' : Set (BetaNatCompactification L f) := (proj f '' Vᶜ)ᶜ
  have hU'o : IsOpen U' := (isClosedMap_proj hf Uᶜ hUo.isClosed_compl).isOpen_compl
  have hV'o : IsOpen V' := (isClosedMap_proj hf Vᶜ hVo.isClosed_compl).isOpen_compl
  have hxU' : x ∈ U' := by
    rintro ⟨u, huUc, hux⟩
    exact huUc (hxU hux)
  have hyV' : y ∈ V' := by
    rintro ⟨u, huVc, huy⟩
    exact huVc (hyV huy)
  refine ⟨U', V', hU'o, hV'o, hxU', hyV', disjoint_left.2 fun z hzU' hzV' ↦ ?_⟩
  obtain ⟨u, rfl⟩ := surjective_proj hfsurj z
  have huU : u ∈ U := by
    by_contra huUc
    exact hzU' ⟨u, huUc, rfl⟩
  have huV : u ∈ V := by
    by_contra huVc
    exact hzV' ⟨u, huVc, rfl⟩
  exact disjoint_left.1 hUV huU huV

/-- `remPt : L → ℕ ∪ L` is continuous whenever `f : ℕ* → L` is continuous surjective into compact
Hausdorff `L`. -/
theorem continuous_remPt [TopologicalSpace L] [T2Space L]
    (hf : Continuous f) (hfsurj : Surjective f) :
    Continuous (remPt (L := L) (f := f)) := by
  have hfclosed : IsClosedMap f := hf.isClosedMap
  rw [continuous_iff_isClosed]
  intro F hFc
  have hpre : IsClosed (proj f ⁻¹' F) := isClosed_iff_preimage.1 hFc
  have hrem : IsClosed (f ⁻¹' (remPt ⁻¹' F)) := by
    have hEq : f ⁻¹' (remPt ⁻¹' F) =
        (Subtype.val : StoneCechRemainder → Ultrafilter ℕ) ⁻¹' (proj f ⁻¹' F) := by
      ext u
      change remPt (f u) ∈ F ↔ proj f u.val ∈ F
      rw [proj_remainder]
    rw [hEq]
    exact hpre.preimage continuous_subtypeVal
  have himg : f '' (f ⁻¹' (remPt ⁻¹' F)) = remPt ⁻¹' F := hfsurj.image_preimage _
  rw [← himg]
  exact hfclosed _ hrem

/-- `remPt : L → ℕ ∪ L` is a closed embedding. -/
theorem isClosedEmbedding_remPt [TopologicalSpace L] [CompactSpace L] [T2Space L]
    (hf : Continuous f) (hfsurj : Surjective f) :
    IsClosedEmbedding (remPt (L := L) (f := f)) := by
  have : T2Space (BetaNatCompactification L f) := t2Space hf hfsurj
  exact (continuous_remPt hf hfsurj).isClosedEmbedding remPt_injective

/-- `ℕ ∪ L` is disconnected whenever `L` is nonempty and `f` is continuous surjective. -/
theorem not_preconnectedSpace [TopologicalSpace L] [Nonempty L] [T2Space L]
    (hf : Continuous f) (hfsurj : Surjective f) :
    ¬PreconnectedSpace (BetaNatCompactification L f) := by
  have : T2Space (BetaNatCompactification L f) := t2Space hf hfsurj
  intro hconn
  have hclopen : IsClopen ({natPt 0} : Set (BetaNatCompactification L f)) :=
    ⟨isClosed_singleton, isOpen_singleton_natPt 0⟩
  rcases isClopen_iff.1 hclopen with hemp | huniv
  · exact (singleton_nonempty (natPt 0)).ne_empty hemp
  · have hmem : remPt (Classical.arbitrary L) ∈
        ({natPt 0} : Set (BetaNatCompactification L f)) := by
      rw [huniv]; trivial
    exact natPt_ne_remPt 0 (Classical.arbitrary L) hmem.symm

/-- `ℕ ∪ L` is hereditarily Lindelöf whenever `L` is Hausdorff hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace [TopologicalSpace L] [T2Space L]
    [HereditarilyLindelofSpace L] (hf : Continuous f) (hfsurj : Surjective f) :
    HereditarilyLindelofSpace (BetaNatCompactification L f) := by
  refine ⟨fun S _ ↦ ?_⟩
  have hEq : S = (S ∩ range natPt) ∪ (remPt '' (remPt ⁻¹' S)) := by
    ext x
    rcases x with ⟨n | y⟩
    · constructor
      · intro hx; exact Or.inl ⟨hx, mem_range_self n⟩
      · rintro (⟨hx, _⟩ | ⟨y, _, h⟩)
        · exact hx
        · exact False.elim (natPt_ne_remPt n y h.symm)
    · constructor
      · intro hx; exact Or.inr ⟨y, hx, rfl⟩
      · rintro (⟨hx, _⟩ | ⟨z, hz, h⟩)
        · exact hx
        · rw [← remPt_injective h]; exact hz
  rw [hEq]
  have h1 : IsLindelof (S ∩ range (natPt (L := L) (f := f))) :=
    ((countable_range _).mono inter_subset_right).isLindelof
  have h2 : IsLindelof (remPt '' (remPt ⁻¹' S)) :=
    (HereditarilyLindelofSpace.isLindelof (remPt ⁻¹' S)).image (continuous_remPt hf hfsurj)
  exact h1.union h2

/-- `ℕ ∪ L` is perfectly normal whenever `L` is Hausdorff hereditarily Lindelöf. -/
theorem perfectlyNormalSpace [TopologicalSpace L] [T2Space L]
    [HereditarilyLindelofSpace L] (hf : Continuous f) (hfsurj : Surjective f) :
    PerfectlyNormalSpace (BetaNatCompactification L f) := by
  have : CompactSpace (BetaNatCompactification L f) := compactSpace hfsurj
  have : T2Space (BetaNatCompactification L f) := t2Space hf hfsurj
  have : HereditarilyLindelofSpace (BetaNatCompactification L f) :=
    hereditarilyLindelofSpace hf hfsurj
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

/-- `ℕ ∪ L` is completely normal whenever `L` is Hausdorff hereditarily Lindelöf. -/
theorem completelyNormalSpace [TopologicalSpace L] [T2Space L]
    [HereditarilyLindelofSpace L] (hf : Continuous f) (hfsurj : Surjective f) :
    CompletelyNormalSpace (BetaNatCompactification L f) := by
  have : PerfectlyNormalSpace (BetaNatCompactification L f) := perfectlyNormalSpace hf hfsurj
  infer_instance

/-- `ℕ ∪ L` is hereditarily paracompact whenever `L` is Hausdorff hereditarily Lindelöf. -/
theorem hereditarilyParacompactSpace [TopologicalSpace L] [T2Space L]
    [HereditarilyLindelofSpace L] (hf : Continuous f) (hfsurj : Surjective f) :
    HereditarilyParacompactSpace (BetaNatCompactification L f) := by
  have : CompactSpace (BetaNatCompactification L f) := compactSpace hfsurj
  have : T2Space (BetaNatCompactification L f) := t2Space hf hfsurj
  have : HereditarilyLindelofSpace (BetaNatCompactification L f) :=
    hereditarilyLindelofSpace hf hfsurj
  exact CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact

/-- `ℕ ∪ L` is first countable whenever `L` is Hausdorff hereditarily Lindelöf. -/
theorem firstCountableTopology [TopologicalSpace L] [T2Space L]
    [HereditarilyLindelofSpace L] (hf : Continuous f) (hfsurj : Surjective f) :
    FirstCountableTopology (BetaNatCompactification L f) := by
  have : CompactSpace (BetaNatCompactification L f) := compactSpace hfsurj
  have : PerfectlyNormalSpace (BetaNatCompactification L f) := perfectlyNormalSpace hf hfsurj
  exact firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- `ℕ ∪ L` fails hereditary separability whenever `L` is not separable. -/
theorem not_hereditarilySeparableSpace [TopologicalSpace L] [CompactSpace L] [T2Space L]
    (hf : Continuous f) (hfsurj : Surjective f) (hL : ¬SeparableSpace L) :
    ¬HereditarilySeparableSpace (BetaNatCompactification L f) := by
  intro hHS
  have hemb := (isClosedEmbedding_remPt hf hfsurj).isEmbedding
  have hsub : SeparableSpace (range (remPt (L := L) (f := f))) := hHS.out (range remPt)
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (range (remPt (L := L) (f := f)))
  apply hL
  refine ⟨⟨remPt ⁻¹' (Subtype.val '' D), (hDc.image _).preimage remPt_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨y, hyU⟩
  obtain ⟨V, hVo, rfl⟩ := hemb.isInducing.isOpen_iff.1 hUo
  have hVopen : IsOpen (Subtype.val ⁻¹' V : Set (range (remPt (L := L) (f := f)))) :=
    hVo.preimage continuous_subtypeVal
  have hVne : (Subtype.val ⁻¹' V : Set (range (remPt (L := L) (f := f)))).Nonempty :=
    ⟨⟨remPt y, mem_range_self y⟩, hyU⟩
  obtain ⟨⟨z, ⟨w, rfl⟩⟩, hzV, hzD⟩ := dense_iff_inter_open.1 hDd _ hVopen hVne
  exact ⟨w, hzV, ⟨⟨remPt w, mem_range_self w⟩, hzD, rfl⟩⟩

/-- `ℕ ∪ L` is totally separated whenever `L` is compact Hausdorff zero-dimensional. -/
theorem totallySeparatedSpace [TopologicalSpace L] [CompactSpace L] [T2Space L]
    [ZeroDimensionalSpace L] (hf : Continuous f) (hfsurj : Surjective f) :
    TotallySeparatedSpace (BetaNatCompactification L f) := by
  have : T2Space (BetaNatCompactification L f) := t2Space hf hfsurj
  refine ⟨fun x _ y _ hxy ↦ ?_⟩
  rcases x with ⟨n | a⟩
  · refine ⟨{natPt n}, ({natPt n} : Set _ )ᶜ, isOpen_singleton_natPt n,
      isClosed_singleton.isOpen_compl, rfl, hxy.symm, ?_, disjoint_compl_right⟩
    intro z _
    by_cases hz : z = natPt n
    · exact Or.inl hz
    · exact Or.inr hz
  · rcases y with ⟨m | b⟩
    · refine ⟨({natPt m} : Set _)ᶜ, {natPt m}, isClosed_singleton.isOpen_compl,
        isOpen_singleton_natPt m, hxy, rfl, ?_, disjoint_compl_left⟩
      intro z _
      by_cases hz : z = natPt m
      · exact Or.inr hz
      · exact Or.inl hz
    · have hab : a ≠ b := fun h ↦ hxy (congrArg remPt h)
      obtain ⟨W, hWclopen, haW, hWb⟩ := exists_isClopen_mem_of_isOpen
        (isClosed_singleton (x := b)).isOpen_compl hab
      have hbW : b ∉ W := fun h ↦ hWb h rfl
      obtain ⟨A, hA⟩ := StoneCechRemainder.exists_basic_eq_of_isClopen (hWclopen.preimage hf)
      let C : Set (BetaNatCompactification L f) := (natPt '' A) ∪ (remPt '' W)
      have hpreC : proj f ⁻¹' C = {u : Ultrafilter ℕ | A ∈ u} := by
        ext u
        by_cases hmem : u ∈ range (pure : ℕ → Ultrafilter ℕ)
        · obtain ⟨k, rfl⟩ := hmem
          simp only [mem_preimage, proj_pure, C, mem_union, mem_image, mem_ofPred_eq,
            Ultrafilter.mem_pure]
          constructor
          · rintro (⟨j, hjA, hjk⟩ | ⟨z, _, hzk⟩)
            · rwa [← natPt_injective hjk]
            · exact False.elim (natPt_ne_remPt k z hzk.symm)
          · intro hkA
            exact Or.inl ⟨k, hkA, rfl⟩
        · simp only [mem_preimage, C, mem_union, mem_image, mem_ofPred_eq]
          rw [proj_remainder f ⟨u, hmem⟩]
          have hiff : f ⟨u, hmem⟩ ∈ W ↔ A ∈ u := by
            have h1 : (⟨u, hmem⟩ : StoneCechRemainder) ∈ f ⁻¹' W ↔
                (⟨u, hmem⟩ : StoneCechRemainder) ∈ StoneCechRemainder.basicSet A := by rw [hA]
            exact h1
          constructor
          · rintro (⟨j, _, hj⟩ | ⟨z, hzW, hzf⟩)
            · exact False.elim (natPt_ne_remPt j _ hj)
            · rw [remPt_injective hzf] at hzW
              exact hiff.1 hzW
          · intro hAu
            exact Or.inr ⟨f ⟨u, hmem⟩, hiff.2 hAu, rfl⟩
      have hCo : IsOpen C := by
        rw [isOpen_iff_preimage, hpreC]
        exact ultrafilter_isOpen_basic A
      have hCc : IsClosed C := by
        rw [isClosed_iff_preimage, hpreC]
        exact ultrafilter_isClosed_basic A
      refine ⟨C, Cᶜ, hCo, hCc.isOpen_compl, Or.inr ⟨a, haW, rfl⟩, ?_, ?_, disjoint_compl_right⟩
      · rintro (⟨j, _, hj⟩ | ⟨z, hzW, hzb⟩)
        · exact natPt_ne_remPt j b hj
        · exact hbW (remPt_injective hzb ▸ hzW)
      · intro z _
        by_cases hz : z ∈ C
        · exact Or.inl hz
        · exact Or.inr hz

/-- `ℕ ∪ L` is zero-dimensional whenever `L` is compact Hausdorff zero-dimensional. -/
theorem zeroDimensionalSpace [TopologicalSpace L] [CompactSpace L] [T2Space L]
    [ZeroDimensionalSpace L] (hf : Continuous f) (hfsurj : Surjective f) :
    ZeroDimensionalSpace (BetaNatCompactification L f) := by
  have : CompactSpace (BetaNatCompactification L f) := compactSpace hfsurj
  have : T2Space (BetaNatCompactification L f) := t2Space hf hfsurj
  have : TotallySeparatedSpace (BetaNatCompactification L f) := totallySeparatedSpace hf hfsurj
  infer_instance

/-- `ℕ ∪ L` is not zero-dimensional whenever `L` is nontrivial and connected. -/
theorem not_zeroDimensionalSpace [TopologicalSpace L] [CompactSpace L] [T2Space L]
    [ConnectedSpace L] [Nontrivial L] (hf : Continuous f) (hfsurj : Surjective f) :
    ¬ZeroDimensionalSpace (BetaNatCompactification L f) := by
  intro hZD
  have : ZeroDimensionalSpace L :=
    zeroDimensionalSpace_of_isInducing (isClosedEmbedding_remPt hf hfsurj).isEmbedding.isInducing
  have : TotallyDisconnectedSpace L := inferInstance
  exact not_preconnectedSpace_of_nontrivial (inferInstance : PreconnectedSpace L)

end Basic

end BetaNatCompactification

/-! ## Part 4: Partial Suslin double arrow `K_T` of weight `ℵ₁` and Parovičenko–Suslin spaces -/

namespace SuslinPartialDoubleArrow

section Construction

variable (h : SuslinLine.ExistsBinarySouslinTree)

/-- The chosen normal binary Souslin tree. -/
def tree : SuslinLine.BinarySouslinTree := Classical.choice h

/-- The chosen standard Suslin line built from `tree h`. -/
abbrev line : SuslinLine.StandardLine := (tree h).standardLine

/-- The compact Suslin interval `S` underlying the construction. -/
abbrev Base : Type := SuslinProductCone.Interval h

/-- Every level of a binary Souslin tree is an antichain, hence countable; so `#Node ≤ ℵ₁`. -/
theorem mk_tree_node_le_aleph_one : #(tree h).Node ≤ Cardinal.aleph.{0} 1 := by
  let T := tree h
  have hlevel : ∀ α : OmegaOne, ({t : T.Node | T.height t = α}).Countable := by
    intro α
    refine T.antichains {t : T.Node | T.height t = α} fun s hs t ht hne hpre ↦ hne ?_
    apply Subtype.ext
    apply ofLex.injective
    funext β
    by_cases hβα : β < α
    · exact hpre.2 β (hs.symm ▸ hβα)
    · have hle : α ≤ β := le_of_not_gt hβα
      change s.val β = t.val β
      rw [T.zero s β (hs.symm ▸ hle), T.zero t β (ht.symm ▸ hle)]
  have hcov : (Set.univ : Set T.Node) =
      ⋃ α : OmegaOne, {t : T.Node | T.height t = α} := by
    ext t
    simp only [mem_univ, mem_iUnion, mem_ofPred_eq, true_iff]
    exact ⟨T.height t, rfl⟩
  let g : (Σ α : OmegaOne, {t : T.Node | T.height t = α}) → T.Node := fun p ↦ p.2.val
  have hsurj : Surjective g := fun t ↦ ⟨⟨T.height t, ⟨t, rfl⟩⟩, rfl⟩
  have hmkO : #OmegaOne = Cardinal.aleph.{0} 1 := by
    change #(ω₁ : Ordinal.{0}).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  calc
    #T.Node ≤ #(Σ α : OmegaOne, {t : T.Node | T.height t = α}) :=
      Cardinal.mk_le_of_surjective hsurj
    _ = Cardinal.sum (fun α : OmegaOne ↦ #{t : T.Node | T.height t = α}) := Cardinal.mk_sigma _
    _ ≤ Cardinal.sum (fun _ : OmegaOne ↦ Cardinal.aleph0) :=
      Cardinal.sum_le_sum _ _ fun α ↦ Cardinal.mk_le_aleph0_iff.2 (hlevel α).to_subtype
    _ = #OmegaOne * Cardinal.aleph0 := by
      rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
    _ = Cardinal.aleph.{0} 1 * Cardinal.aleph0 := by rw [hmkO]
    _ = Cardinal.aleph.{0} 1 :=
      Cardinal.mul_eq_left Cardinal.aleph0_lt_aleph_one.le Cardinal.aleph0_lt_aleph_one.le
        Cardinal.aleph0_pos.ne'

/-- The dense `ℵ₁`-sized set of interior principal-cut points inside `Base h`. -/
def denseNodes : Set (Base h) :=
  {x : Base h | ⊥ < x ∧ x < ⊤ ∧ ∃ t : (tree h).Node, x.val.val.val = DedekindCut.principal t}

theorem bot_notMem_denseNodes : (⊥ : Base h) ∉ denseNodes h := fun hx ↦ hx.1.false

theorem top_notMem_denseNodes : (⊤ : Base h) ∉ denseNodes h := fun hx ↦ hx.2.1.false

theorem exists_denseNodes_between {a b : Base h} (hab : a < b) :
    ∃ z ∈ denseNodes h, a < z ∧ z < b := by
  have hab' : a.val.val.val < b.val.val.val := hab
  obtain ⟨t, hat, htb⟩ := (tree h).exists_principal_between hab'
  have hbot_lt : (⊥ : (tree h).Completion) < DedekindCut.principal t :=
    a.val.val.property.1.trans hat
  have hlt_top : DedekindCut.principal t < (⊤ : (tree h).Completion) :=
    htb.trans b.val.val.property.2
  let yInt : (tree h).Interior := ⟨DedekindCut.principal t, hbot_lt, hlt_top⟩
  have hyRed : yInt ∈ Ioo (line h).left (line h).right :=
    ⟨a.val.property.1.trans hat, htb.trans b.val.property.2⟩
  let yRed : (line h).Reduced := ⟨yInt, hyRed⟩
  have hyBase : yRed ∈ Icc (default : (line h).Reduced) (SuslinCantorCone.upper (line h)) :=
    ⟨a.property.1.trans hat.le, htb.le.trans b.property.2⟩
  let z : Base h := ⟨yRed, hyBase⟩
  have haz : a < z := hat
  have hzb : z < b := htb
  exact ⟨z, ⟨bot_le.trans_lt haz, hzb.trans_le le_top, t, rfl⟩, haz, hzb⟩

theorem mk_denseNodes_le_aleph_one : #(denseNodes h) ≤ Cardinal.aleph.{0} 1 := by
  classical
  let φ : denseNodes h → (tree h).Node := fun x ↦ x.property.2.2.choose
  have hφ : Injective φ := by
    intro x y hxy
    have hx : x.val.val.val.val = DedekindCut.principal (φ x) := x.property.2.2.choose_spec
    have hy : y.val.val.val.val = DedekindCut.principal (φ y) := y.property.2.2.choose_spec
    have heq : x.val.val.val.val = y.val.val.val.val :=
      hx.trans ((congrArg DedekindCut.principal hxy).trans hy.symm)
    exact Subtype.ext (Subtype.ext (Subtype.ext (Subtype.ext heq)))
  exact (Cardinal.mk_le_of_injective hφ).trans (mk_tree_node_le_aleph_one h)

/-- The partial double arrow `K_T`: split only the `ℵ₁`-sized dense set `denseNodes h` inside the
compact Suslin interval `Base h`. -/
abbrev Space : Type :=
  {p : Base h ×ₗ Bool // (ofLex p).2 = false ∨ (ofLex p).1 ∈ denseNodes h}

/-- Lower point `(x, false)` for any `x : Base h`. -/
def lower (x : Base h) : Space h := ⟨toLex (x, false), Or.inl rfl⟩

/-- Upper point `(x, true)` for `x ∈ denseNodes h`. -/
def upper (x : Base h) (hx : x ∈ denseNodes h) : Space h := ⟨toLex (x, true), Or.inr hx⟩

/-- Projection onto the compact Suslin interval `Base h`. -/
def proj (p : Space h) : Base h := (ofLex p.val).1

@[simp] theorem proj_lower (x : Base h) : proj h (lower h x) = x := rfl
@[simp] theorem proj_upper (x : Base h) (hx : x ∈ denseNodes h) : proj h (upper h x hx) = x := rfl

theorem monotone_proj : Monotone (proj h) := fun _ _ hle ↦ monotone_fst_ofLex hle

theorem surjective_proj : Surjective (proj h) := fun x ↦ ⟨lower h x, rfl⟩

theorem lt_of_proj_lt {p q : Space h} (hpq : proj h p < proj h q) : p < q :=
  lt_of_not_ge fun hge ↦ (monotone_proj h hge).not_gt hpq

theorem lower_le_of_le_proj {x : Base h} {p : Space h} (hxp : x ≤ proj h p) :
    lower h x ≤ p := by
  change toLex (x, false) ≤ p.val
  rcases hxp.lt_or_eq with hlt | heq
  · exact toLex_le_toLex.2 (Or.inl hlt)
  · exact toLex_le_toLex.2 (Or.inr ⟨heq, Bool.false_le _⟩)

theorem le_upper_of_proj_le {p : Space h} {x : Base h} (hx : x ∈ denseNodes h)
    (hpx : proj h p ≤ x) : p ≤ upper h x hx := by
  change p.val ≤ toLex (x, true)
  rcases hpx.lt_or_eq with hlt | heq
  · exact toLex_le_toLex.2 (Or.inl hlt)
  · exact toLex_le_toLex.2 (Or.inr ⟨heq, Bool.le_true _⟩)

theorem lower_lt_upper_self {x : Base h} (hx : x ∈ denseNodes h) :
    lower h x < upper h x hx := by
  change toLex (x, false) < toLex (x, true)
  exact toLex_lt_toLex.2 (Or.inr ⟨rfl, Bool.false_lt_true⟩)

theorem lower_covBy_upper {x : Base h} (hx : x ∈ denseNodes h) :
    lower h x ⋖ upper h x hx := by
  have hcov : toLex (x, false) ⋖ toLex (x, true) :=
    toLex_covBy_toLex_iff.2 (Or.inl ⟨rfl, by simp⟩)
  exact ⟨hcov.1, fun _ h1 h2 ↦ hcov.2 h1 h2⟩

theorem eq_lower_of_notMem {p : Space h} (hp : proj h p ∉ denseNodes h) :
    p = lower h (proj h p) := by
  apply Subtype.ext
  rcases p.property with hfalse | hmem
  · exact toLex.injective (Prod.ext rfl hfalse)
  · exact False.elim (hp hmem)

/-- Least element of `Space h`. -/
instance instOrderBot : OrderBot (Space h) where
  bot := lower h ⊥
  bot_le _ := lower_le_of_le_proj h bot_le

/-- Greatest element of `Space h`. -/
instance instOrderTop : OrderTop (Space h) where
  top := lower h ⊤
  le_top p := by
    rcases (le_top (a := proj h p)).lt_or_eq with hlt | heq
    · exact (lt_of_proj_lt h hlt).le
    · have hp : p = lower h ⊤ := by
        have := eq_lower_of_notMem h (heq.symm ▸ top_notMem_denseNodes h)
        rwa [heq] at this
      exact hp.le

/-- Supremum of a subset of `Space h`. -/
instance instSupSet : SupSet (Space h) where
  sSup S := by
    classical
    let s : Base h := sSup (proj h '' S)
    exact if hs : ∃ p ∈ S, p.val = toLex (s, true) then
      ⟨toLex (s, true), hs.choose_spec.2 ▸ hs.choose.property⟩
    else lower h s

/-- Infimum of a subset of `Space h`. -/
instance instInfSet : InfSet (Space h) where
  sInf S := by
    classical
    let t : Base h := sInf (proj h '' S)
    exact if ht : t ∈ denseNodes h ∧ lower h t ∉ S then upper h t ht.1 else lower h t

/-- Every subset of `Space h` has `sSup S` as its least upper bound. -/
theorem isLUB_sSup' (S : Set (Space h)) : IsLUB S (sSup S) := by
  classical
  set s : Base h := sSup (proj h '' S)
  refine ⟨fun p hpS ↦ ?_, fun u hu ↦ ?_⟩
  · change p ≤ if hs : ∃ p ∈ S, p.val = toLex (s, true) then
      ⟨toLex (s, true), hs.choose_spec.2 ▸ hs.choose.property⟩ else lower h s
    have hps : proj h p ≤ s := le_sSup (mem_image_of_mem _ hpS)
    split_ifs with hs
    · rcases hps.lt_or_eq with hlt | heq
      · exact toLex_le_toLex.2 (Or.inl hlt)
      · exact toLex_le_toLex.2 (Or.inr ⟨heq, Bool.le_true _⟩)
    · rcases hps.lt_or_eq with hlt | heq
      · exact (lt_of_proj_lt h (show proj h p < proj h (lower h s) from hlt)).le
      · cases hb : (ofLex p.val).2
        · change p.val ≤ toLex (s, false)
          exact toLex_le_toLex.2 (Or.inr ⟨heq, le_of_eq hb⟩)
        · exfalso
          exact hs ⟨p, hpS, toLex.injective (Prod.ext heq hb)⟩
  · change (if hs : ∃ p ∈ S, p.val = toLex (s, true) then
      ⟨toLex (s, true), hs.choose_spec.2 ▸ hs.choose.property⟩ else lower h s) ≤ u
    split_ifs with hs
    · obtain ⟨p, hpS, hpEq⟩ := hs
      have hpu : p ≤ u := hu hpS
      change toLex (s, true) ≤ u.val
      rwa [← hpEq]
    · apply lower_le_of_le_proj h
      exact sSup_le (by rintro _ ⟨p, hpS, rfl⟩; exact monotone_proj h (hu hpS))

/-- Every subset of `Space h` has `sInf S` as its greatest lower bound. -/
theorem isGLB_sInf' (S : Set (Space h)) : IsGLB S (sInf S) := by
  classical
  set t : Base h := sInf (proj h '' S)
  refine ⟨fun p hpS ↦ ?_, fun l hl ↦ ?_⟩
  · change (if ht : t ∈ denseNodes h ∧ lower h t ∉ S then upper h t ht.1 else lower h t) ≤ p
    have htp : t ≤ proj h p := sInf_le (mem_image_of_mem _ hpS)
    split_ifs with ht
    · rcases htp.lt_or_eq with hlt | heq
      · exact (lt_of_proj_lt h (show proj h (upper h t ht.1) < proj h p from hlt)).le
      · cases hb : (ofLex p.val).2
        · exfalso
          apply ht.2
          have hpEq : p = lower h t := Subtype.ext (toLex.injective (Prod.ext heq.symm hb))
          exact hpEq ▸ hpS
        · change toLex (t, true) ≤ p.val
          exact toLex_le_toLex.2 (Or.inr ⟨heq, le_of_eq hb.symm⟩)
    · exact lower_le_of_le_proj h htp
  · change l ≤ if ht : t ∈ denseNodes h ∧ lower h t ∉ S then upper h t ht.1 else lower h t
    have hlt : proj h l ≤ t :=
      le_sInf (by rintro _ ⟨p, hpS, rfl⟩; exact monotone_proj h (hl hpS))
    split_ifs with ht
    · exact le_upper_of_proj_le h ht.1 hlt
    · rcases hlt.lt_or_eq with hstrict | heq
      · exact (lt_of_proj_lt h (show proj h l < proj h (lower h t) from hstrict)).le
      · by_cases htD : t ∈ denseNodes h
        · have hmem : lower h t ∈ S := by
            by_contra hnot; exact ht ⟨htD, hnot⟩
          exact hl hmem
        · have hlEq : l = lower h t := by
            have := eq_lower_of_notMem h (heq.symm ▸ htD)
            rwa [heq] at this
          exact hlEq.le

/-- `Space h` is a complete lattice. -/
instance instCompleteLattice : CompleteLattice (Space h) where
  isLUB_sSup S := isLUB_sSup' h S
  isGLB_sInf S := isGLB_sInf' h S

/-- `Space h` carries a complete linear order (hence is compact in its order topology). -/
instance instCompleteLinearOrder : CompleteLinearOrder (Space h) where
  __ := (inferInstance : LinearOrder (Space h))
  __ := instCompleteLattice h
  __ := LinearOrder.toBiheytingAlgebra _

/-- The order topology on `Space h`. -/
instance instTopologicalSpace : TopologicalSpace (Space h) := Preorder.topology _

/-- `Space h` carries its order topology. -/
instance instOrderTopology : OrderTopology (Space h) := ⟨rfl⟩

theorem compactSpace : CompactSpace (Space h) := compactSpace_of_completeLinearOrder
theorem t2Space : T2Space (Space h) := inferInstance
theorem nonempty : Nonempty (Space h) := ⟨lower h ⊥⟩

theorem exists_covBy_between {p q : Space h} (hpq : p < q) :
    ∃ c d : Space h, p ≤ c ∧ c ⋖ d ∧ d ≤ q := by
  rcases (monotone_proj h hpq.le).lt_or_eq with hlt | heq
  · obtain ⟨z, hzD, hpz, hzq⟩ := exists_denseNodes_between h hlt
    exact ⟨lower h z, upper h z hzD,
      (lt_of_proj_lt h (show proj h p < proj h (lower h z) from hpz)).le,
      lower_covBy_upper h hzD,
      (lt_of_proj_lt h (show proj h (upper h z hzD) < proj h q from hzq)).le⟩
  · have hfalse : (ofLex p.val).2 = false := by
      cases hp : (ofLex p.val).2 with
      | false => rfl
      | true =>
        exfalso
        have hlt2 : (ofLex p.val).2 < (ofLex q.val).2 := by
          rcases toLex_lt_toLex.1 hpq with h1 | ⟨_, h2⟩
          · exact False.elim (heq.not_lt h1)
          · exact h2
        rw [hp] at hlt2
        exact (Bool.le_true _).not_gt hlt2
    have htrue : (ofLex q.val).2 = true := by
      cases hq : (ofLex q.val).2 with
      | true => rfl
      | false =>
        exfalso
        have hlt2 : (ofLex p.val).2 < (ofLex q.val).2 := by
          rcases toLex_lt_toLex.1 hpq with h1 | ⟨_, h2⟩
          · exact False.elim (heq.not_lt h1)
          · exact h2
        rw [hq] at hlt2
        exact (Bool.false_le _).not_gt hlt2
    have hD : proj h q ∈ denseNodes h := by
      rcases q.property with hf | hd
      · rw [htrue] at hf; exact False.elim (Bool.false_ne_true hf.symm)
      · exact hd
    have hpEq : p = lower h (proj h q) :=
      Subtype.ext (toLex.injective (Prod.ext heq hfalse))
    have hqEq : q = upper h (proj h q) hD :=
      Subtype.ext (toLex.injective (Prod.ext rfl htrue))
    refine ⟨p, q, le_rfl, ?_, le_rfl⟩
    rw [hpEq, hqEq]
    exact lower_covBy_upper h hD

instance instTotallySeparatedSpace : TotallySeparatedSpace (Space h) :=
  totallySeparatedSpace_of_exists_covBy fun _ _ ↦ exists_covBy_between h

theorem zeroDimensionalSpace : ZeroDimensionalSpace (Space h) := inferInstance

theorem continuous_proj : Continuous (proj h) :=
  (monotone_proj h).continuous_of_surjective (surjective_proj h)

theorem not_separableSpace : ¬SeparableSpace (Space h) := fun _ ↦
  SuslinProductCone.interval_not_separable h
    ((surjective_proj h).denseRange.separableSpace (continuous_proj h))

/-- `Space h` is first countable. -/
instance instFirstCountableTopology : FirstCountableTopology (Space h) := by
  have : FirstCountableTopology (Base h) :=
    SuslinDoubleArrow.instFirstCountableBase (line h)
  refine firstCountableTopology_of_countable_cofinal ?_ ?_
  · intro p
    cases hb : (ofLex p.val).2 with
    | true =>
      refine ⟨{lower h (proj h p)}, ?_, countable_singleton _, ?_⟩
      · intro q hq
        rw [mem_singleton_iff.1 hq]
        change toLex (proj h p, false) < p.val
        exact toLex_lt_toLex.2 (Or.inr ⟨rfl, hb ▸ Bool.false_lt_true⟩)
      · intro q hqp
        refine ⟨lower h (proj h p), mem_singleton _, ?_⟩
        rcases (monotone_proj h hqp.le).lt_or_eq with hlt | heq
        · exact (lt_of_proj_lt h (show proj h q < proj h (lower h (proj h p)) from hlt)).le
        · cases hqb : (ofLex q.val).2 with
          | false =>
            change q.val ≤ toLex (proj h p, false)
            exact toLex_le_toLex.2 (Or.inr ⟨heq, le_of_eq hqb⟩)
          | true =>
            exfalso
            have hEq : q = p := Subtype.ext (toLex.injective (Prod.ext heq (hqb.trans hb.symm)))
            exact hqp.ne hEq
    | false =>
      obtain ⟨C, hCsub, hCc, hCcof⟩ := exists_countable_cofinal_Iio (proj h p)
      refine ⟨lower h '' C, ?_, hCc.image _, ?_⟩
      · rintro _ ⟨x, hxC, rfl⟩
        exact lt_of_proj_lt h (hCsub hxC)
      · intro q hqp
        have hlt : proj h q < proj h p := by
          rcases (monotone_proj h hqp.le).lt_or_eq with hlt | heq
          · exact hlt
          · exfalso
            have hlt2 : (ofLex q.val).2 < (ofLex p.val).2 := by
              rcases toLex_lt_toLex.1 hqp with h1 | ⟨_, h2⟩
              · exact False.elim (heq.not_lt h1)
              · exact h2
            rw [hb] at hlt2
            exact (Bool.false_le _).not_gt hlt2
        obtain ⟨z, hqz, hzp⟩ := exists_between hlt
        obtain ⟨y, hyC, hzy⟩ := hCcof z hzp
        exact ⟨lower h y, ⟨y, hyC, rfl⟩,
          (lt_of_proj_lt h (show proj h q < proj h (lower h y) from hqz.trans_le hzy)).le⟩
  · intro p
    cases hb : (ofLex p.val).2 with
    | false =>
      by_cases hpD : proj h p ∈ denseNodes h
      · refine ⟨{upper h (proj h p) hpD}, ?_, countable_singleton _, ?_⟩
        · intro q hq
          rw [mem_singleton_iff.1 hq]
          change p.val < toLex (proj h p, true)
          exact toLex_lt_toLex.2 (Or.inr ⟨rfl, hb ▸ Bool.false_lt_true⟩)
        · intro q hpq
          refine ⟨upper h (proj h p) hpD, mem_singleton _, ?_⟩
          rcases (monotone_proj h hpq.le).lt_or_eq with hlt | heq
          · exact (lt_of_proj_lt h (show proj h (upper h (proj h p) hpD) < proj h q from hlt)).le
          · cases hqb : (ofLex q.val).2 with
            | true =>
              change toLex (proj h p, true) ≤ q.val
              exact toLex_le_toLex.2 (Or.inr ⟨heq, le_of_eq hqb.symm⟩)
            | false =>
              exfalso
              have hEq : p = q := Subtype.ext (toLex.injective (Prod.ext heq (hb.trans hqb.symm)))
              exact hpq.ne hEq
      · obtain ⟨C, hCsub, hCc, hCcoi⟩ := exists_countable_coinitial_Ioi (proj h p)
        refine ⟨lower h '' C, ?_, hCc.image _, ?_⟩
        · rintro _ ⟨x, hxC, rfl⟩
          exact lt_of_proj_lt h (hCsub hxC)
        · intro q hpq
          have hlt : proj h p < proj h q := by
            rcases (monotone_proj h hpq.le).lt_or_eq with hlt | heq
            · exact hlt
            · exfalso
              have hqEq : q = lower h (proj h q) := eq_lower_of_notMem h (heq ▸ hpD)
              have hpEq : p = lower h (proj h p) := eq_lower_of_notMem h hpD
              exact hpq.ne (by rw [hpEq, hqEq, heq])
          obtain ⟨z, hpz, hzq⟩ := exists_between hlt
          obtain ⟨y, hyC, hyz⟩ := hCcoi z hpz
          exact ⟨lower h y, ⟨y, hyC, rfl⟩,
            (lt_of_proj_lt h (show proj h (lower h y) < proj h q from hyz.trans_lt hzq)).le⟩
    | true =>
      obtain ⟨C, hCsub, hCc, hCcoi⟩ := exists_countable_coinitial_Ioi (proj h p)
      refine ⟨lower h '' C, ?_, hCc.image _, ?_⟩
      · rintro _ ⟨x, hxC, rfl⟩
        exact lt_of_proj_lt h (hCsub hxC)
      · intro q hpq
        have hlt : proj h p < proj h q := by
          rcases (monotone_proj h hpq.le).lt_or_eq with hlt | heq
          · exact hlt
          · exfalso
            have hlt2 : (ofLex p.val).2 < (ofLex q.val).2 := by
              rcases toLex_lt_toLex.1 hpq with h1 | ⟨_, h2⟩
              · exact False.elim (heq.not_lt h1)
              · exact h2
            rw [hb] at hlt2
            exact (Bool.le_true _).not_gt hlt2
        obtain ⟨z, hpz, hzq⟩ := exists_between hlt
        obtain ⟨y, hyC, hyz⟩ := hCcoi z hpz
        exact ⟨lower h y, ⟨y, hyC, rfl⟩,
          (lt_of_proj_lt h (show proj h (lower h y) < proj h q from hyz.trans_lt hzq)).le⟩

/-- Every nonempty open set in `Space h` contains `proj ⁻¹' Ioo a b` for some `a < b`. -/
private theorem exists_proj_preimage_Ioo_subset {U : Set (Space h)} (hUo : IsOpen U)
    (hUne : U.Nonempty) : ∃ a b : Base h, a < b ∧ proj h ⁻¹' Ioo a b ⊆ U := by
  obtain ⟨p, hpU⟩ := hUne
  rcases CompactHausdorff.orderTopology_nhds_cases (hUo.mem_nhds hpU) with
      huniv | ⟨l, hlp, hlU⟩ | ⟨u, hpu, huU⟩ | ⟨l, u, hlp, hpu, hluU⟩
  · exact ⟨⊥, ⊤, SuslinDoubleArrow.bot_lt_top_base (line h), fun q _ ↦ huniv q⟩
  · rcases (monotone_proj h hlp.le).lt_or_eq with hlt | heq
    · exact ⟨proj h l, proj h p, hlt, fun q hq ↦ hlU (lt_of_proj_lt h hq.1)⟩
    · have hp_lt_top : proj h p < ⊤ := by
        have hD : proj h p ∈ denseNodes h := by
          rcases p.property with hf | hd
          · exfalso
            have hlt2 : (ofLex l.val).2 < (ofLex p.val).2 := by
              rcases toLex_lt_toLex.1 hlp with h1 | ⟨_, h2⟩
              · exact False.elim (heq.not_lt h1)
              · exact h2
            rw [hf] at hlt2
            exact (Bool.false_le _).not_gt hlt2
          · exact hd
        exact hD.2.1
      exact ⟨proj h p, ⊤, hp_lt_top, fun q hq ↦ hlU (lt_of_proj_lt h (heq.trans_lt hq.1))⟩
  · rcases (monotone_proj h hpu.le).lt_or_eq with hlt | heq
    · exact ⟨proj h p, proj h u, hlt, fun q hq ↦ huU (lt_of_proj_lt h hq.2)⟩
    · have hbot_lt_p : ⊥ < proj h p := by
        have hD : proj h p ∈ denseNodes h := by
          rcases u.property with hf | hd
          · exfalso
            have hlt2 : (ofLex p.val).2 < (ofLex u.val).2 := by
              rcases toLex_lt_toLex.1 hpu with h1 | ⟨_, h2⟩
              · exact False.elim (heq.not_lt h1)
              · exact h2
            rw [hf] at hlt2
            exact (Bool.false_le _).not_gt hlt2
          · exact heq.symm ▸ hd
        exact hD.1
      exact ⟨⊥, proj h p, hbot_lt_p, fun q hq ↦ huU (lt_of_proj_lt h (hq.2.trans_eq heq))⟩
  · rcases (monotone_proj h hlp.le).lt_or_eq with hlt1 | heq1
    · exact ⟨proj h l, proj h p, hlt1, fun q hq ↦
        hluU ⟨lt_of_proj_lt h hq.1, (lt_of_proj_lt h hq.2).trans hpu⟩⟩
    · rcases (monotone_proj h hpu.le).lt_or_eq with hlt2 | heq2
      · exact ⟨proj h p, proj h u, hlt2, fun q hq ↦
          hluU ⟨hlp.trans (lt_of_proj_lt h hq.1), lt_of_proj_lt h hq.2⟩⟩
      · exfalso
        have h1 : (ofLex l.val).2 < (ofLex p.val).2 := by
          rcases toLex_lt_toLex.1 hlp with hlt | ⟨_, h2⟩
          · exact False.elim (heq1.not_lt hlt)
          · exact h2
        have h2 : (ofLex p.val).2 < (ofLex u.val).2 := by
          rcases toLex_lt_toLex.1 hpu with hlt | ⟨_, h2⟩
          · exact False.elim (heq2.not_lt hlt)
          · exact h2
        cases hpb : (ofLex p.val).2 <;> rw [hpb] at h1 h2
        · exact (Bool.false_le _).not_gt h1
        · exact (Bool.le_true _).not_gt h2

/-- `Space h` satisfies the countable chain condition. -/
theorem countableChainCondition :
    ∀ S : Set (Set (Space h)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  classical
  intro S hS hdisj
  choose a b hab hsub using fun s : S ↦
    exists_proj_preimage_Ioo_subset h (hS s.val s.property).1 (hS s.val s.property).2
  let J : S → Set (line h).Reduced := fun s ↦ Ioo (a s).val (b s).val
  have hJne : ∀ s : S, (J s).Nonempty := fun s ↦ nonempty_Ioo.2 (hab s)
  have hJdisj : Pairwise fun s₁ s₂ : S ↦ Disjoint (J s₁) (J s₂) := by
    intro s₁ s₂ hne
    rw [disjoint_left]
    intro r hr₁ hr₂
    have hrB : r ∈ Icc (default : (line h).Reduced) (SuslinCantorCone.upper (line h)) :=
      ⟨(a s₁).property.1.trans hr₁.1.le, hr₁.2.le.trans (b s₁).property.2⟩
    let z : Base h := ⟨r, hrB⟩
    obtain ⟨q, hq⟩ := surjective_proj h z
    have hq₁ : q ∈ s₁.val := hsub s₁ (by rw [mem_preimage, hq]; exact hr₁)
    have hq₂ : q ∈ s₂.val := hsub s₂ (by rw [mem_preimage, hq]; exact hr₂)
    exact (disjoint_left.1 (hdisj s₁.property s₂.property (Subtype.coe_ne_coe.2 hne))) hq₁ hq₂
  have hJinj : Injective J := fun s₁ s₂ hEq ↦ by
    by_contra hne
    obtain ⟨r, hr⟩ := hJne s₁
    exact (disjoint_left.1 (hJdisj hne)) hr (hEq ▸ hr)
  have hcnt : (range J).Countable := (line h).reduced_ccc (range J)
    (forall_mem_range.2 fun s ↦ ⟨isOpen_Ioo, hJne s⟩)
    (by rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne; exact hJdisj fun h ↦ hne (congrArg J h))
  exact Set.countable_coe_iff.1 (countable_univ_iff.1 (by
    have hpre : (J ⁻¹' range J).Countable := hcnt.preimage hJinj
    rwa [preimage_range] at hpre))

theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace (Space h) :=
  CompactHausdorff.compact_linearlyOrderable_firstCountable_hereditarilyParacompact
    ⟨inferInstance, inferInstance⟩

theorem perfectlyNormalSpace : PerfectlyNormalSpace (Space h) :=
  have : HereditarilyParacompactSpace (Space h) := hereditarilyParacompactSpace h
  CompactHausdorff.hereditarilyParacompact_ccc_normal_t1_perfectlyNormal
    (countableChainCondition h)

theorem hereditarilyLindelofSpace : HereditarilyLindelofSpace (Space h) :=
  have : PerfectlyNormalSpace (Space h) := perfectlyNormalSpace h
  hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace

/-- `Space h` has weight at most `ℵ₁`: open intervals with endpoints in the `ℵ₁`-sized set of
split points form a topological basis. -/
theorem weightAtMost_aleph_one :
    ClopenPatterns.WeightAtMost (Space h) (Cardinal.aleph.{0} 1) := by
  classical
  let E : Set (Space h) := {p : Space h | proj h p ∈ denseNodes h}
  have hEcard : #E ≤ Cardinal.aleph.{0} 1 := by
    let φ : E → denseNodes h × Bool := fun p ↦ (⟨proj h p.val, p.property⟩, (ofLex p.val.val).2)
    have hφ : Injective φ := by
      intro p q hpq
      apply Subtype.ext
      apply Subtype.ext
      apply ofLex.injective
      exact Prod.ext (congrArg (fun t : denseNodes h × Bool ↦ t.1.val) hpq)
        (congrArg (fun t : denseNodes h × Bool ↦ t.2) hpq)
    calc
      #E ≤ #(denseNodes h × Bool) := Cardinal.mk_le_of_injective hφ
      _ = #(denseNodes h) * #Bool := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      _ ≤ Cardinal.aleph.{0} 1 * Cardinal.aleph.{0} 1 :=
        mul_le_mul' (mk_denseNodes_le_aleph_one h)
          (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_aleph_one.le)
      _ = Cardinal.aleph.{0} 1 := Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le
  have hex_left : ∀ {u w : Space h}, u < w → ∃ p ∈ E, u ≤ p ∧ p < w := by
    intro u w huw
    rcases (monotone_proj h huw.le).lt_or_eq with hlt | heq
    · obtain ⟨z, hzD, huz, hzw⟩ := exists_denseNodes_between h hlt
      exact ⟨lower h z, hzD, (lt_of_proj_lt h huz).le, lt_of_proj_lt h hzw⟩
    · have hwD : proj h w ∈ denseNodes h := by
        rcases w.property with hf | hd
        · exfalso
          have hlt2 : (ofLex u.val).2 < (ofLex w.val).2 := by
            rcases toLex_lt_toLex.1 huw with h1 | ⟨_, h2⟩
            · exact False.elim (heq.not_lt h1)
            · exact h2
          rw [hf] at hlt2
          exact (Bool.false_le _).not_gt hlt2
        · exact hd
      exact ⟨u, show proj h u ∈ denseNodes h from heq.symm ▸ hwD, le_rfl, huw⟩
  have hex_right : ∀ {w v : Space h}, w < v → ∃ q ∈ E, w < q ∧ q ≤ v := by
    intro w v hwv
    rcases (monotone_proj h hwv.le).lt_or_eq with hlt | heq
    · obtain ⟨z, hzD, hwz, hzv⟩ := exists_denseNodes_between h hlt
      exact ⟨upper h z hzD, hzD,
        lt_of_proj_lt h (show proj h w < proj h (upper h z hzD) from hwz),
        (lt_of_proj_lt h (show proj h (upper h z hzD) < proj h v from hzv)).le⟩
    · have hvD : proj h v ∈ denseNodes h := by
        rcases v.property with hf | hd
        · exfalso
          have hlt2 : (ofLex w.val).2 < (ofLex v.val).2 := by
            rcases toLex_lt_toLex.1 hwv with h1 | ⟨_, h2⟩
            · exact False.elim (heq.not_lt h1)
            · exact h2
          rw [hf] at hlt2
          exact (Bool.false_le _).not_gt hlt2
        · exact hd
      exact ⟨v, hvD, hwv, le_rfl⟩
  let B : Set (Set (Space h)) :=
    {Set.univ} ∪ ((fun p : E ↦ Ioi p.val) '' Set.univ) ∪
      ((fun q : E ↦ Iio q.val) '' Set.univ) ∪
      ((fun pq : E × E ↦ Ioo pq.1.val pq.2.val) '' Set.univ)
  refine ⟨B, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · intro U hU
    rcases hU with ((rfl | ⟨p, -, rfl⟩) | ⟨q, -, rfl⟩) | ⟨pq, -, rfl⟩
    · exact isOpen_univ
    · exact isOpen_Ioi
    · exact isOpen_Iio
    · exact isOpen_Ioo
  · intro w U hwU hUo
    rcases CompactHausdorff.orderTopology_nhds_cases (hUo.mem_nhds hwU) with
        huniv | ⟨u, huw, huU⟩ | ⟨v, hwv, hvU⟩ | ⟨u, v, huw, hwv, huvU⟩
    · exact ⟨Set.univ, Or.inl (Or.inl (Or.inl rfl)), mem_univ w, fun y _ ↦ huniv y⟩
    · obtain ⟨p, hpE, hup, hpw⟩ := hex_left huw
      exact ⟨Ioi p, Or.inl (Or.inl (Or.inr ⟨⟨p, hpE⟩, trivial, rfl⟩)), hpw,
        fun y hy ↦ huU (hup.trans_lt hy)⟩
    · obtain ⟨q, hqE, hwq, hqv⟩ := hex_right hwv
      exact ⟨Iio q, Or.inl (Or.inr ⟨⟨q, hqE⟩, trivial, rfl⟩), hwq,
        fun y hy ↦ hvU (hy.trans_le hqv)⟩
    · obtain ⟨p, hpE, hup, hpw⟩ := hex_left huw
      obtain ⟨q, hqE, hwq, hqv⟩ := hex_right hwv
      exact ⟨Ioo p q, Or.inr ⟨(⟨p, hpE⟩, ⟨q, hqE⟩), trivial, rfl⟩, ⟨hpw, hwq⟩,
        fun y hy ↦ huvU ⟨hup.trans_lt hy.1, hy.2.trans_le hqv⟩⟩
  · have h1 : #({Set.univ} : Set (Set (Space h))) ≤ Cardinal.aleph.{0} 1 := by
      rw [Cardinal.mk_singleton]
      exact one_le_aleph0.trans Cardinal.aleph0_lt_aleph_one.le
    have h2 : #(((fun p : E ↦ Ioi p.val) '' Set.univ) : Set (Set (Space h))) ≤
        Cardinal.aleph.{0} 1 :=
      Cardinal.mk_image_le.trans (by simpa using hEcard)
    have h3 : #(((fun q : E ↦ Iio q.val) '' Set.univ) : Set (Set (Space h))) ≤
        Cardinal.aleph.{0} 1 :=
      Cardinal.mk_image_le.trans (by simpa using hEcard)
    have h4 : #(((fun pq : E × E ↦ Ioo pq.1.val pq.2.val) '' Set.univ) : Set (Set (Space h))) ≤
        Cardinal.aleph.{0} 1 := by
      refine Cardinal.mk_image_le.trans ?_
      rw [Cardinal.mk_univ, Cardinal.mk_prod]
      simpa only [Cardinal.lift_id] using
        (mul_le_mul' hEcard hEcard).trans_eq (Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le)
    have hadd : ∀ {A C : Set (Set (Space h))}, #A ≤ Cardinal.aleph.{0} 1 →
        #C ≤ Cardinal.aleph.{0} 1 → #(A ∪ C : Set (Set (Space h))) ≤ Cardinal.aleph.{0} 1 := by
      intro A C hA hC
      calc
        #(A ∪ C : Set (Set (Space h))) ≤ #A + #C := Cardinal.mk_union_le A C
        _ ≤ Cardinal.aleph.{0} 1 + Cardinal.aleph.{0} 1 := add_le_add hA hC
        _ = Cardinal.aleph.{0} 1 := Cardinal.add_eq_left Cardinal.aleph0_lt_aleph_one.le le_rfl
    exact hadd (hadd (hadd h1 h2) h3) h4

/-- Continuous surjection `ℕ* ↠ K_T` obtained from Parovičenko's 1963 ZFC theorem. -/
def parovicenkoMap : StoneCechRemainder → Space h :=
  have : Nonempty (Space h) := nonempty h
  have : ZeroDimensionalSpace (Space h) := zeroDimensionalSpace h
  (CompactHausdorff.parovicenko_zfc_surjection_of_zeroDimensional_weight_le_aleph_one
    (weightAtMost_aleph_one h)).choose

theorem continuous_parovicenkoMap : Continuous (parovicenkoMap h) :=
  have : Nonempty (Space h) := nonempty h
  have : ZeroDimensionalSpace (Space h) := zeroDimensionalSpace h
  (CompactHausdorff.parovicenko_zfc_surjection_of_zeroDimensional_weight_le_aleph_one
    (weightAtMost_aleph_one h)).choose_spec.1

theorem surjective_parovicenkoMap : Surjective (parovicenkoMap h) :=
  have : Nonempty (Space h) := nonempty h
  have : ZeroDimensionalSpace (Space h) := zeroDimensionalSpace h
  (CompactHausdorff.parovicenko_zfc_surjection_of_zeroDimensional_weight_le_aleph_one
    (weightAtMost_aleph_one h)).choose_spec.2

/-- Composed continuous surjection `ℕ* ↠ K_T ↠ S` onto the compact Suslin interval `S`. -/
def intervalSurjection : StoneCechRemainder → Base h :=
  proj h ∘ parovicenkoMap h

theorem continuous_intervalSurjection : Continuous (intervalSurjection h) :=
  (continuous_proj h).comp (continuous_parovicenkoMap h)

theorem surjective_intervalSurjection : Surjective (intervalSurjection h) :=
  (surjective_proj h).comp (surjective_parovicenkoMap h)

end Construction

end SuslinPartialDoubleArrow

/-! ### Space `X₂ = ℕ ∪ K_T`: separable, ZD, perfectly normal, non-`hSep` under `ST` -/

namespace SuslinParovicenkoZeroDim

/-- The `βℕ`-quotient compactification `ℕ ∪ K_T` (`Type 0`) under `ExistsBinarySouslinTree`. -/
abbrev Space (h : SuslinLine.ExistsBinarySouslinTree) : Type :=
  BetaNatCompactification (SuslinPartialDoubleArrow.Space h)
    (SuslinPartialDoubleArrow.parovicenkoMap h)

section Properties

variable {h : SuslinLine.ExistsBinarySouslinTree}

private theorem hf_cont : Continuous (SuslinPartialDoubleArrow.parovicenkoMap h) :=
  SuslinPartialDoubleArrow.continuous_parovicenkoMap h

private theorem hf_surj : Surjective (SuslinPartialDoubleArrow.parovicenkoMap h) :=
  SuslinPartialDoubleArrow.surjective_parovicenkoMap h

theorem compactSpace : CompactSpace (Space h) :=
  BetaNatCompactification.compactSpace hf_surj

/-- `ℕ ∪ K_T` is nonempty. -/
theorem nonempty : Nonempty (Space h) :=
  ⟨BetaNatCompactification.natPt 0⟩

/-- `ℕ ∪ K_T` is nontrivial. -/
theorem nontrivial : Nontrivial (Space h) :=
  ⟨⟨BetaNatCompactification.natPt 0, BetaNatCompactification.natPt 1,
    fun heq ↦ by simpa using BetaNatCompactification.natPt_injective heq⟩⟩

theorem t2Space : T2Space (Space h) :=
  BetaNatCompactification.t2Space hf_cont hf_surj

theorem separableSpace : SeparableSpace (Space h) :=
  BetaNatCompactification.separableSpace hf_surj

theorem hereditarilyLindelofSpace : HereditarilyLindelofSpace (Space h) :=
  have : HereditarilyLindelofSpace (SuslinPartialDoubleArrow.Space h) :=
    SuslinPartialDoubleArrow.hereditarilyLindelofSpace h
  BetaNatCompactification.hereditarilyLindelofSpace hf_cont hf_surj

theorem perfectlyNormalSpace : PerfectlyNormalSpace (Space h) :=
  have : HereditarilyLindelofSpace (SuslinPartialDoubleArrow.Space h) :=
    SuslinPartialDoubleArrow.hereditarilyLindelofSpace h
  BetaNatCompactification.perfectlyNormalSpace hf_cont hf_surj

theorem completelyNormalSpace : CompletelyNormalSpace (Space h) :=
  have : HereditarilyLindelofSpace (SuslinPartialDoubleArrow.Space h) :=
    SuslinPartialDoubleArrow.hereditarilyLindelofSpace h
  BetaNatCompactification.completelyNormalSpace hf_cont hf_surj

theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace (Space h) :=
  have : HereditarilyLindelofSpace (SuslinPartialDoubleArrow.Space h) :=
    SuslinPartialDoubleArrow.hereditarilyLindelofSpace h
  BetaNatCompactification.hereditarilyParacompactSpace hf_cont hf_surj

theorem firstCountableTopology : FirstCountableTopology (Space h) :=
  have : HereditarilyLindelofSpace (SuslinPartialDoubleArrow.Space h) :=
    SuslinPartialDoubleArrow.hereditarilyLindelofSpace h
  BetaNatCompactification.firstCountableTopology hf_cont hf_surj

theorem zeroDimensionalSpace : ZeroDimensionalSpace (Space h) :=
  have : ZeroDimensionalSpace (SuslinPartialDoubleArrow.Space h) :=
    SuslinPartialDoubleArrow.zeroDimensionalSpace h
  BetaNatCompactification.zeroDimensionalSpace hf_cont hf_surj

theorem not_preconnectedSpace : ¬PreconnectedSpace (Space h) :=
  have : Nonempty (SuslinPartialDoubleArrow.Space h) := SuslinPartialDoubleArrow.nonempty h
  BetaNatCompactification.not_preconnectedSpace hf_cont hf_surj

theorem not_connectedSpace : ¬ConnectedSpace (Space h) := fun hc ↦
  not_preconnectedSpace hc.toPreconnectedSpace

theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace (Space h) :=
  BetaNatCompactification.not_hereditarilySeparableSpace hf_cont hf_surj
    (SuslinPartialDoubleArrow.not_separableSpace h)

theorem cardinalityAtMostContinuum : CardinalityAtMostContinuum (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : T2Space (Space h) := t2Space
  have : FirstCountableTopology (Space h) := firstCountableTopology
  exact CompactHausdorff.arhangelskii_firstCountable_compact_t2

theorem weightAtMostContinuum : WeightAtMostContinuum (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : T2Space (Space h) := t2Space
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight cardinalityAtMostContinuum

theorem not_metrizableSpace : ¬MetrizableSpace (Space h) := fun _ ↦ by
  have : SeparableSpace (Space h) := separableSpace
  let := TopologicalSpace.metrizableSpaceMetric (Space h)
  exact not_hereditarilySeparableSpace CompactHausdorff.secondCountable_hereditarilySeparable

theorem not_linearlyOrderable :
    ¬∃ o : LinearOrder (Space h), @OrderTopology (Space h) _ o.toPreorder := fun ho ↦ by
  have : SeparableSpace (Space h) := separableSpace
  exact not_hereditarilySeparableSpace
    (CompactHausdorff.linearlyOrderable_separable_hereditarilySeparable ho)

theorem not_scatteredSpace : ¬ScatteredSpace (Space h) := fun _ ↦ by
  have : CompactSpace (Space h) := compactSpace
  have : T2Space (Space h) := t2Space
  have : FirstCountableTopology (Space h) := firstCountableTopology
  have : Countable (Space h) := CompactHausdorff.compact_t2_scattered_firstCountable_countable
  exact not_hereditarilySeparableSpace CompactHausdorff.countable_hereditarilySeparable

theorem not_corsonCompactSpace : ¬CorsonCompactSpace (Space h) := fun _ ↦ by
  have : SeparableSpace (Space h) := separableSpace
  exact not_metrizableSpace CompactHausdorff.corsonCompact_separable_metrizable

theorem not_eberleinCompactSpace : ¬EberleinCompactSpace (Space h) := fun _ ↦
  not_corsonCompactSpace CompactHausdorff.eberleinCompact_corsonCompact

end Properties

end SuslinParovicenkoZeroDim

/-! ### Space `X₁ = ℕ ∪ S`: separable, perfectly normal, ¬ZD, ¬C, non-`hSep` under `ST` -/

namespace SuslinParovicenkoInterval

/-- The `βℕ`-quotient compactification `ℕ ∪ S` (`Type 0`) under `ExistsBinarySouslinTree`. -/
abbrev Space (h : SuslinLine.ExistsBinarySouslinTree) : Type :=
  BetaNatCompactification (SuslinProductCone.Interval h)
    (SuslinPartialDoubleArrow.intervalSurjection h)

section Properties

variable {h : SuslinLine.ExistsBinarySouslinTree}

private theorem hf_cont : Continuous (SuslinPartialDoubleArrow.intervalSurjection h) :=
  SuslinPartialDoubleArrow.continuous_intervalSurjection h

private theorem hf_surj : Surjective (SuslinPartialDoubleArrow.intervalSurjection h) :=
  SuslinPartialDoubleArrow.surjective_intervalSurjection h

private theorem interval_hereditarilyLindelof :
    HereditarilyLindelofSpace (SuslinProductCone.Interval h) := by
  have : PerfectlyNormalSpace (SuslinProductCone.Interval h) := inferInstance
  exact hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace

theorem compactSpace : CompactSpace (Space h) :=
  BetaNatCompactification.compactSpace hf_surj

/-- `ℕ ∪ S` is nonempty. -/
theorem nonempty : Nonempty (Space h) :=
  ⟨BetaNatCompactification.natPt 0⟩

/-- `ℕ ∪ S` is nontrivial. -/
theorem nontrivial : Nontrivial (Space h) :=
  ⟨⟨BetaNatCompactification.natPt 0, BetaNatCompactification.natPt 1,
    fun heq ↦ by simpa using BetaNatCompactification.natPt_injective heq⟩⟩

theorem t2Space : T2Space (Space h) :=
  BetaNatCompactification.t2Space hf_cont hf_surj

theorem separableSpace : SeparableSpace (Space h) :=
  BetaNatCompactification.separableSpace hf_surj

theorem hereditarilyLindelofSpace : HereditarilyLindelofSpace (Space h) :=
  have : HereditarilyLindelofSpace (SuslinProductCone.Interval h) := interval_hereditarilyLindelof
  BetaNatCompactification.hereditarilyLindelofSpace hf_cont hf_surj

theorem perfectlyNormalSpace : PerfectlyNormalSpace (Space h) :=
  have : HereditarilyLindelofSpace (SuslinProductCone.Interval h) := interval_hereditarilyLindelof
  BetaNatCompactification.perfectlyNormalSpace hf_cont hf_surj

theorem completelyNormalSpace : CompletelyNormalSpace (Space h) :=
  have : HereditarilyLindelofSpace (SuslinProductCone.Interval h) := interval_hereditarilyLindelof
  BetaNatCompactification.completelyNormalSpace hf_cont hf_surj

theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace (Space h) :=
  have : HereditarilyLindelofSpace (SuslinProductCone.Interval h) := interval_hereditarilyLindelof
  BetaNatCompactification.hereditarilyParacompactSpace hf_cont hf_surj

theorem firstCountableTopology : FirstCountableTopology (Space h) :=
  have : HereditarilyLindelofSpace (SuslinProductCone.Interval h) := interval_hereditarilyLindelof
  BetaNatCompactification.firstCountableTopology hf_cont hf_surj

theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace (Space h) :=
  BetaNatCompactification.not_zeroDimensionalSpace hf_cont hf_surj

theorem not_preconnectedSpace : ¬PreconnectedSpace (Space h) :=
  BetaNatCompactification.not_preconnectedSpace hf_cont hf_surj

theorem not_connectedSpace : ¬ConnectedSpace (Space h) := fun hc ↦
  not_preconnectedSpace hc.toPreconnectedSpace

theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace (Space h) :=
  BetaNatCompactification.not_hereditarilySeparableSpace hf_cont hf_surj
    (SuslinProductCone.interval_not_separable h)

theorem cardinalityAtMostContinuum : CardinalityAtMostContinuum (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : T2Space (Space h) := t2Space
  have : FirstCountableTopology (Space h) := firstCountableTopology
  exact CompactHausdorff.arhangelskii_firstCountable_compact_t2

theorem weightAtMostContinuum : WeightAtMostContinuum (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : T2Space (Space h) := t2Space
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight cardinalityAtMostContinuum

theorem not_metrizableSpace : ¬MetrizableSpace (Space h) := fun _ ↦ by
  have : SeparableSpace (Space h) := separableSpace
  let := TopologicalSpace.metrizableSpaceMetric (Space h)
  exact not_hereditarilySeparableSpace CompactHausdorff.secondCountable_hereditarilySeparable

theorem not_linearlyOrderable :
    ¬∃ o : LinearOrder (Space h), @OrderTopology (Space h) _ o.toPreorder := fun ho ↦ by
  have : SeparableSpace (Space h) := separableSpace
  exact not_hereditarilySeparableSpace
    (CompactHausdorff.linearlyOrderable_separable_hereditarilySeparable ho)

theorem not_scatteredSpace : ¬ScatteredSpace (Space h) := fun _ ↦ by
  have : CompactSpace (Space h) := compactSpace
  have : T2Space (Space h) := t2Space
  have : FirstCountableTopology (Space h) := firstCountableTopology
  have : Countable (Space h) := CompactHausdorff.compact_t2_scattered_firstCountable_countable
  exact not_hereditarilySeparableSpace CompactHausdorff.countable_hereditarilySeparable

theorem not_corsonCompactSpace : ¬CorsonCompactSpace (Space h) := fun _ ↦ by
  have : SeparableSpace (Space h) := separableSpace
  exact not_metrizableSpace CompactHausdorff.corsonCompact_separable_metrizable

theorem not_eberleinCompactSpace : ¬EberleinCompactSpace (Space h) := fun _ ↦
  not_corsonCompactSpace CompactHausdorff.eberleinCompact_corsonCompact

end Properties

end SuslinParovicenkoInterval

/-! ### Space `Cone(X₁)`: separable, connected, perfectly normal, ¬ZD, non-`hSep` under `ST` -/

namespace SuslinParovicenkoCone

/-- The uniform cone over `ℕ ∪ S` (`Type 0`) under `ExistsBinarySouslinTree`. -/
abbrev Space (h : SuslinLine.ExistsBinarySouslinTree) : Type :=
  UniformCone (SuslinParovicenkoInterval.Space h)

section Properties

variable {h : SuslinLine.ExistsBinarySouslinTree}

theorem compactSpace : CompactSpace (Space h) := by
  have : Nonempty (SuslinParovicenkoInterval.Space h) := ⟨BetaNatCompactification.natPt 0⟩
  have : CompactSpace (SuslinParovicenkoInterval.Space h) := SuslinParovicenkoInterval.compactSpace
  exact UniformCone.compactSpace

theorem t2Space : T2Space (Space h) := by
  have : CompactSpace (SuslinParovicenkoInterval.Space h) := SuslinParovicenkoInterval.compactSpace
  have : T2Space (SuslinParovicenkoInterval.Space h) := SuslinParovicenkoInterval.t2Space
  infer_instance

theorem connectedSpace : ConnectedSpace (Space h) := by
  have : Nonempty (SuslinParovicenkoInterval.Space h) := ⟨BetaNatCompactification.natPt 0⟩
  infer_instance

theorem separableSpace : SeparableSpace (Space h) := by
  have : SeparableSpace (SuslinParovicenkoInterval.Space h) :=
    SuslinParovicenkoInterval.separableSpace
  exact CompactHausdorff.uniformCone_separable_iff.2 this

theorem firstCountableTopology : FirstCountableTopology (Space h) := by
  have : FirstCountableTopology (SuslinParovicenkoInterval.Space h) :=
    SuslinParovicenkoInterval.firstCountableTopology
  exact CompactHausdorff.uniformCone_firstCountable_iff.2 this

theorem perfectlyNormalSpace : PerfectlyNormalSpace (Space h) := by
  have : Nonempty (SuslinParovicenkoInterval.Space h) := ⟨BetaNatCompactification.natPt 0⟩
  have : CompactSpace (SuslinParovicenkoInterval.Space h) := SuslinParovicenkoInterval.compactSpace
  have : T2Space (SuslinParovicenkoInterval.Space h) := SuslinParovicenkoInterval.t2Space
  have : PerfectlyNormalSpace (SuslinParovicenkoInterval.Space h) :=
    SuslinParovicenkoInterval.perfectlyNormalSpace
  exact UniformCone.perfectlyNormalSpace

theorem hereditarilyLindelofSpace : HereditarilyLindelofSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : PerfectlyNormalSpace (Space h) := perfectlyNormalSpace
  exact hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace

theorem completelyNormalSpace : CompletelyNormalSpace (Space h) := by
  have : PerfectlyNormalSpace (Space h) := perfectlyNormalSpace
  infer_instance

theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : T2Space (Space h) := t2Space
  have : HereditarilyLindelofSpace (Space h) := hereditarilyLindelofSpace
  exact CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact

theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace (Space h) := by
  have : Nonempty (SuslinParovicenkoInterval.Space h) := ⟨BetaNatCompactification.natPt 0⟩
  exact CompactHausdorff.uniformCone_not_zeroDimensional

theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace (Space h) := by
  intro hHS
  exact SuslinParovicenkoInterval.not_hereditarilySeparableSpace
    (CompactHausdorff.uniformCone_hereditarilySeparable_iff.1 hHS)

theorem cardinalityAtMostContinuum : CardinalityAtMostContinuum (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : T2Space (Space h) := t2Space
  have : FirstCountableTopology (Space h) := firstCountableTopology
  exact CompactHausdorff.arhangelskii_firstCountable_compact_t2

theorem weightAtMostContinuum : WeightAtMostContinuum (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : T2Space (Space h) := t2Space
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight cardinalityAtMostContinuum

theorem not_metrizableSpace : ¬MetrizableSpace (Space h) := fun _ ↦ by
  have : SeparableSpace (Space h) := separableSpace
  let := TopologicalSpace.metrizableSpaceMetric (Space h)
  exact not_hereditarilySeparableSpace CompactHausdorff.secondCountable_hereditarilySeparable

theorem not_linearlyOrderable :
    ¬∃ o : LinearOrder (Space h), @OrderTopology (Space h) _ o.toPreorder := fun ho ↦ by
  have : SeparableSpace (Space h) := separableSpace
  exact not_hereditarilySeparableSpace
    (CompactHausdorff.linearlyOrderable_separable_hereditarilySeparable ho)

theorem not_scatteredSpace : ¬ScatteredSpace (Space h) := fun _ ↦ by
  have : CompactSpace (Space h) := compactSpace
  have : T2Space (Space h) := t2Space
  have : FirstCountableTopology (Space h) := firstCountableTopology
  have : Countable (Space h) := CompactHausdorff.compact_t2_scattered_firstCountable_countable
  exact not_hereditarilySeparableSpace CompactHausdorff.countable_hereditarilySeparable

theorem not_corsonCompactSpace : ¬CorsonCompactSpace (Space h) := fun _ ↦ by
  have : SeparableSpace (Space h) := separableSpace
  exact not_metrizableSpace CompactHausdorff.corsonCompact_separable_metrizable

theorem not_eberleinCompactSpace : ¬EberleinCompactSpace (Space h) := fun _ ↦
  not_corsonCompactSpace CompactHausdorff.eberleinCompact_corsonCompact

end Properties

end SuslinParovicenkoCone

/-! ## Part 5: First-countable compact S-space under `CH` (`CHCompactSSpace`) -/

namespace CHCompactSSpace

open OrdinalCombinatorics
open TopologyByExample.Conj3ScatteredNormalZD (Point below countable_below cardinal_point
  exists_bound_below_of_countable closureBelow)

attribute [local instance] Conj3ScatteredNormalZD.instOrderBotOmegaOne
  Conj3ScatteredNormalZD.instSuccOrderOmegaOne PiNat.metricSpace

/-- Cantor space `ℕ → Bool` equipped with its standard product topology (and `PiNat` metric). -/
abbrev Cantor : Type := ℕ → Bool

/-- Under `CH`, a bijection between the ordinal-layer carrier `Point` and `Cantor`. -/
def cantorEquiv (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Point ≃ Cantor :=
  Classical.choice (Cardinal.eq.1 (by
    rw [cardinal_point, mk_arrow, mk_nat, mk_bool, lift_id, lift_id, two_power_aleph0, hCH]))

/-- Under `CH`, an enumeration of all countable sequences of points in `Point`. -/
def sequenceEquiv (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    OrdinalCombinatorics.OmegaOne ≃ (ℕ → Point) :=
  Classical.choice (Cardinal.eq.1 (by
    rw [RudinDowker.cardinal_index, mk_arrow, mk_nat, lift_aleph0, lift_id, cardinal_point]
    simp only [Nat.cast_zero, zero_add]
    rw [← hCH, continuum_power_aleph0]))

/-- Stage data refining the Cantor space `ℕ → Bool` under `CH`. -/
def stageData (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    CHScattered.StageData Cantor where
  proj := cantorEquiv hCH
  guess γ := range (sequenceEquiv hCH γ)

/-- The locally compact, first-countable, scattered, hereditarily separable refinement of
`ℕ → Bool` under `CH`. -/
abbrev BaseS (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Type :=
  CHScattered.SpaceOf (stageData hCH)

/-- The continuous bijection `BaseS hCH → Cantor`. -/
def toCantor (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : BaseS hCH → Cantor :=
  CHScattered.projOf (stageData hCH)

/-- Inverse bijection `Cantor → BaseS hCH`. -/
def invCantor (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cantor → BaseS hCH :=
  (cantorEquiv hCH).symm

theorem toCantor_bijective (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Bijective (toCantor hCH) := (cantorEquiv hCH).bijective

theorem continuous_toCantor (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Continuous (toCantor hCH) := CHScattered.continuous_projOf _

@[simp]
theorem toCantor_invCantor (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (c : Cantor) :
    toCantor hCH (invCantor hCH c) = c := (cantorEquiv hCH).apply_symm_apply c

@[simp]
theorem invCantor_toCantor (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (x : BaseS hCH) :
    invCantor hCH (toCantor hCH x) = x := (cantorEquiv hCH).symm_apply_apply x

private theorem exists_listed (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {A : Set Point} (hA : A.Countable) (hAn : A.Nonempty) :
    ∃ γ, (stageData hCH).guess γ = A := by
  obtain ⟨g, hg⟩ := hA.exists_eq_range hAn
  refine ⟨(sequenceEquiv hCH).symm g, ?_⟩
  simp [stageData, hg]

private theorem closure_of_listed (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {γ : OrdinalCombinatorics.OmegaOne} {p : Point} (hp : γ < p.level)
    (hsub : (stageData hCH).guess γ ⊆ below p.level)
    (hcl : toCantor hCH p ∈ closure (toCantor hCH '' (stageData hCH).guess γ)) :
    (p : BaseS hCH) ∈ @closure (BaseS hCH) _ ((stageData hCH).guess γ) := by
  let D := stageData hCH
  have hinj := (toCantor_bijective hCH).injective
  have hnc : CHScattered.NonCompactNear D (CHScattered.N D) p.level
      (closureBelow (CHScattered.N D) p.level (D.guess γ)) (D.proj p) := by
    intro s k hs
    let K : Set (BaseS hCH) := ⋃ w ∈ s, CHScattered.nhdSet D w 0
    have hKcomp : IsCompact K :=
      (Finset.finite_toSet s).isCompact_biUnion fun w _ ↦ CHScattered.isCompact_nhdSet D w 0
    have hpK : p ∉ K := by
      intro hm
      obtain ⟨w, hw, hpw⟩ := mem_iUnion₂.1 hm
      rcases CHScattered.sub_below_N D w 0 hpw with hlt | heq
      · exact lt_asymm (hs w hw) hlt
      · exact (hs w hw).ne (mem_singleton_iff.1 heq ▸ rfl)
    let U : Set Cantor :=
      Metric.ball (toCantor hCH p) (1 / (k + 1 : ℝ)) \ toCantor hCH '' K
    have hU : IsOpen U :=
      Metric.isOpen_ball.sdiff ((hKcomp.image (continuous_toCantor hCH)).isClosed)
    have hpm : toCantor hCH p ∈ U :=
      ⟨Metric.mem_ball_self (by positivity), fun hm ↦ hpK (hinj.mem_set_image.1 hm)⟩
    obtain ⟨_, hu, a, ha, rfl⟩ := mem_closure_iff.1 hcl U hU hpm
    exact ⟨a, ⟨hsub ha, fun m ↦ ⟨a, CHScattered.mem_N D a m, ha⟩⟩,
      fun hak ↦ hu.2 (mem_image_of_mem _ hak), hu.1⟩
  apply (mem_closure_iff_nhds_basis (CHScattered.nhds_hasBasis_nhdSet D p)).2
  intro k _
  obtain ⟨q, hq, _, hqm⟩ := CHScattered.hits_closureBelow D (ne_of_gt (bot_le.trans_lt hp))
    hp.le rfl hnc k
  obtain ⟨m, hm⟩ := CHScattered.open_like_N D p k hq
  obtain ⟨a, ham, ha⟩ := hqm m
  exact ⟨a, ha, hm ham⟩

/-- For any closed subset `F` of `BaseS hCH`, its Cantor closure adds only countably many
points. -/
theorem countable_closure_sdiff_image (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {F : Set (BaseS hCH)} (hF : IsClosed F) :
    (closure (toCantor hCH '' F) \ toCantor hCH '' F).Countable := by
  let f := toCantor hCH
  obtain ⟨T, hTc, hTF, hFT⟩ := exists_countable_dense_subset (f '' F)
  let A : Set (BaseS hCH) := f ⁻¹' T
  have hinj := (toCantor_bijective hCH).injective
  have hAc : A.Countable := hTc.preimage hinj
  have hAF : A ⊆ F := fun p hp ↦ hinj.mem_set_image.1 (hTF hp)
  have himg : f '' A = T := (toCantor_bijective hCH).surjective.image_preimage _
  have hclos : closure (f '' F) ⊆ closure (f '' A) := by
    rw [himg]
    exact closure_minimal hFT isClosed_closure
  rcases A.eq_empty_or_nonempty with hA | hA
  · rw [hA, image_empty, closure_empty] at hclos
    exact countable_empty.mono (sdiff_subset.trans hclos)
  obtain ⟨γ, hγ⟩ := exists_listed hCH hAc hA
  obtain ⟨β, hβ⟩ := exists_bound_below_of_countable hAc
  let δ := Order.succ (max γ β)
  refine ((countable_below δ).image f).mono ?_
  rintro y ⟨hy, hyF⟩
  obtain ⟨p, rfl⟩ := (toCantor_bijective hCH).surjective y
  refine ⟨p, ?_, rfl⟩
  by_contra hp
  have hle : δ ≤ p.level := not_lt.mp hp
  have hlt : max γ β < p.level := (Order.lt_succ _).trans_le hle
  have hsub : (stageData hCH).guess γ ⊆ below p.level := by
    rw [hγ]
    exact fun q hq ↦ (hβ hq).trans ((le_max_right _ _).trans_lt hlt)
  have hcl : f p ∈ closure (f '' (stageData hCH).guess γ) := hγ ▸ hclos hy
  have hpcl := closure_of_listed hCH ((le_max_left _ _).trans_lt hlt) hsub hcl
  rw [hγ] at hpcl
  exact hyF (mem_image_of_mem _ (closure_minimal hAF hF hpcl))

/-- `BaseS hCH` is hereditarily separable. -/
theorem hereditarilySeparableSpace_baseS (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    HereditarilySeparableSpace (BaseS hCH) := by
  refine ⟨fun S ↦ ?_⟩
  let f := toCantor hCH
  have hinj := (toCantor_bijective hCH).injective
  obtain ⟨T, hTc, hTS, hST⟩ := exists_countable_dense_subset (f '' S)
  let A : Set (BaseS hCH) := f ⁻¹' T
  have hAc : A.Countable := hTc.preimage hinj
  have hAS : A ⊆ S := fun p hp ↦ hinj.mem_set_image.1 (hTS hp)
  have himg : f '' A = T := (toCantor_bijective hCH).surjective.image_preimage _
  rcases A.eq_empty_or_nonempty with hA | hA
  · have hSemp : S = ∅ := by
      rw [eq_empty_iff_forall_notMem]
      intro p hpS
      have hcl : f p ∈ closure (f '' A) := by rw [himg]; exact hST (mem_image_of_mem f hpS)
      rw [hA, image_empty, closure_empty] at hcl
      exact hcl
    have : IsEmpty S := by rw [hSemp]; infer_instance
    infer_instance
  obtain ⟨γ, hγ⟩ := exists_listed hCH hAc hA
  obtain ⟨β, hβ⟩ := exists_bound_below_of_countable hAc
  let δ := Order.succ (max γ β)
  let D : Set (BaseS hCH) := A ∪ (S ∩ below δ)
  have hDS : D ⊆ S := union_subset hAS inter_subset_left
  have hDc : D.Countable := hAc.union ((countable_below δ).mono inter_subset_right)
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨⟨p, hpS⟩, hpU⟩
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hUo
  by_cases hlev : p.level < δ
  · exact ⟨⟨p, hpS⟩, hpU, Or.inr ⟨hpS, hlev⟩⟩
  · have hlt : max γ β < p.level := (Order.lt_succ _).trans_le (not_lt.mp hlev)
    have hsub : (stageData hCH).guess γ ⊆ below p.level := by
      rw [hγ]
      exact fun q hq ↦ (hβ hq).trans ((le_max_right _ _).trans_lt hlt)
    have hcl : f p ∈ closure (f '' (stageData hCH).guess γ) := by
      rw [hγ, himg]
      exact hST (mem_image_of_mem f hpS)
    have hpcl : p ∈ @closure (BaseS hCH) _ A := by
      have := closure_of_listed hCH ((le_max_left _ _).trans_lt hlt) hsub hcl
      rwa [hγ] at this
    obtain ⟨q, hqV, hqA⟩ := mem_closure_iff.1 hpcl V hVo hpU
    exact ⟨⟨q, hAS hqA⟩, hqV, Or.inl hqA⟩

/-- The compactified first-countable S-space `X ∪ C` (`Type 0`) under `CH`. -/
@[ext]
structure Space (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Type where
  /-- The underlying point in `BaseS hCH ⊕ Cantor`. -/
  toSum : BaseS hCH ⊕ Cantor

/-- Point of the open scattered subspace `X`. -/
def inlPt {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} (x : BaseS hCH) : Space hCH :=
  ⟨Sum.inl x⟩

/-- Point of the closed Cantor remainder `C`. -/
def inrPt {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} (c : Cantor) : Space hCH :=
  ⟨Sum.inr c⟩

theorem inlPt_injective {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    Injective (inlPt (hCH := hCH)) := fun _ _ h ↦ Sum.inl_injective (congrArg Space.toSum h)

theorem inrPt_injective {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    Injective (inrPt (hCH := hCH)) := fun _ _ h ↦ Sum.inr_injective (congrArg Space.toSum h)

theorem inlPt_ne_inrPt {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}
    (x : BaseS hCH) (c : Cantor) : inlPt x ≠ inrPt c := fun h ↦
  Sum.inl_ne_inr (congrArg Space.toSum h)

/-- Basic neighbourhood of `inlPt x` in `Space hCH`. -/
def baseNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (x : BaseS hCH) (k : ℕ) :
    Set (Space hCH) :=
  inlPt '' CHScattered.nhdSet (stageData hCH) x k

/-- Basic neighbourhood of `inrPt c` in `Space hCH`. -/
def remNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (c : Cantor) (k : ℕ) :
    Set (Space hCH) :=
  (inrPt '' PiNat.cylinder c k) ∪
    (inlPt '' (toCantor hCH ⁻¹' PiNat.cylinder c k \
      CHScattered.nhdSet (stageData hCH) (invCantor hCH c) 0))

private theorem mem_baseNhd_self (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : BaseS hCH) (k : ℕ) : inlPt x ∈ baseNhd hCH x k :=
  ⟨x, CHScattered.mem_N (stageData hCH) x k, rfl⟩

private theorem mem_remNhd_self (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (c : Cantor) (k : ℕ) : inrPt c ∈ remNhd hCH c k :=
  Or.inl ⟨c, PiNat.self_mem_cylinder c k, rfl⟩

private theorem cylinder_anti {c : Cantor} {k₁ k₂ : ℕ} (hle : k₁ ≤ k₂) :
    PiNat.cylinder c k₂ ⊆ PiNat.cylinder c k₁ := fun _ hd ↦
  PiNat.mem_cylinder_iff.2 fun i hi ↦ PiNat.mem_cylinder_iff.1 hd i (hi.trans_le hle)

private theorem remNhd_anti (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {c : Cantor} {k₁ k₂ : ℕ} (hle : k₁ ≤ k₂) :
    remNhd hCH c k₂ ⊆ remNhd hCH c k₁ := by
  refine union_subset_union (image_mono (cylinder_anti hle)) ?_
  exact image_mono (sdiff_subset_sdiff_left (preimage_mono (cylinder_anti hle)))

/-- The first-countable zero-dimensional compact Hausdorff S-space topology on `Space hCH`. -/
instance instTopologicalSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    TopologicalSpace (Space hCH) where
  IsOpen U :=
    (∀ x : BaseS hCH, inlPt x ∈ U → ∃ k : ℕ, baseNhd hCH x k ⊆ U) ∧
    (∀ c : Cantor, inrPt c ∈ U → ∃ k : ℕ, remNhd hCH c k ⊆ U)
  isOpen_univ := ⟨fun _ _ ↦ ⟨0, subset_univ _⟩, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨fun x hx ↦ ?_, fun c hc ↦ ?_⟩
    · obtain ⟨k₁, hk₁⟩ := hs.1 x hx.1
      obtain ⟨k₂, hk₂⟩ := ht.1 x hx.2
      have hnhd : CHScattered.nhdSet (stageData hCH) x k₁ ∩
          CHScattered.nhdSet (stageData hCH) x k₂ ∈ 𝓝 x :=
        inter_mem ((CHScattered.isOpen_nhdSet _ x k₁).mem_nhds (CHScattered.mem_N _ x k₁))
          ((CHScattered.isOpen_nhdSet _ x k₂).mem_nhds (CHScattered.mem_N _ x k₂))
      obtain ⟨k, _, hk⟩ := (CHScattered.nhds_hasBasis_nhdSet (stageData hCH) x).mem_iff.1 hnhd
      refine ⟨k, fun z hz ↦ ?_⟩
      obtain ⟨y, hy, rfl⟩ := hz
      exact ⟨hk₁ ⟨y, (hk hy).1, rfl⟩, hk₂ ⟨y, (hk hy).2, rfl⟩⟩
    · obtain ⟨k₁, hk₁⟩ := hs.2 c hc.1
      obtain ⟨k₂, hk₂⟩ := ht.2 c hc.2
      exact ⟨max k₁ k₂, subset_inter ((remNhd_anti hCH (le_max_left k₁ k₂)).trans hk₁)
        ((remNhd_anti hCH (le_max_right k₁ k₂)).trans hk₂)⟩
  isOpen_sUnion S hS := by
    refine ⟨fun x ⟨U, hUS, hxU⟩ ↦ ?_, fun c ⟨U, hUS, hcU⟩ ↦ ?_⟩
    · obtain ⟨k, hk⟩ := (hS U hUS).1 x hxU
      exact ⟨k, hk.trans (subset_sUnion_of_mem hUS)⟩
    · obtain ⟨k, hk⟩ := (hS U hUS).2 c hcU
      exact ⟨k, hk.trans (subset_sUnion_of_mem hUS)⟩

/-- Every `baseNhd hCH x k` is clopen in `Space hCH`. -/
theorem isClopen_baseNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : BaseS hCH) (k : ℕ) : IsClopen (baseNhd hCH x k) := by
  let D := stageData hCH
  constructor
  · rw [← isOpen_compl_iff]
    refine ⟨fun y hy ↦ ?_, fun c _ ↦ ?_⟩
    · have hyNot : y ∉ CHScattered.nhdSet D x k := fun hm ↦ hy ⟨y, hm, rfl⟩
      have hnhd : (CHScattered.nhdSet D x k)ᶜ ∈ 𝓝 y :=
        (CHScattered.isClosed_nhdSet D x k).isOpen_compl.mem_nhds hyNot
      obtain ⟨m, _, hm⟩ := (CHScattered.nhds_hasBasis_nhdSet D y).mem_iff.1 hnhd
      refine ⟨m, fun z hz hmem ↦ ?_⟩
      obtain ⟨w, hwm, rfl⟩ := hz
      obtain ⟨w', hw'k, heq⟩ := hmem
      exact hm hwm (inlPt_injective heq ▸ hw'k)
    · let A : Set (BaseS hCH) :=
        CHScattered.nhdSet D x k \ CHScattered.nhdSet D (invCantor hCH c) 0
      have hAcomp : IsCompact A :=
        (CHScattered.isCompact_nhdSet D x k).diff (CHScattered.isOpen_nhdSet D _ 0)
      have hAcl : IsClosed (toCantor hCH '' A) :=
        (hAcomp.image (continuous_toCantor hCH)).isClosed
      have hcNot : c ∉ toCantor hCH '' A := by
        rintro ⟨w, hwA, hwc⟩
        have hwEq : w = invCantor hCH c := by rw [← hwc, invCantor_toCantor]
        exact hwA.2 (hwEq ▸ CHScattered.mem_N D (invCantor hCH c) 0)
      obtain ⟨_, ⟨d, m, rfl⟩, hcm, hmSub⟩ :=
        (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).mem_nhds_iff.1
          (hAcl.isOpen_compl.mem_nhds hcNot)
      have hcyl : PiNat.cylinder c m = PiNat.cylinder d m :=
        PiNat.mem_cylinder_iff_eq.1 hcm
      refine ⟨m, fun z hz hmem ↦ ?_⟩
      obtain ⟨w, hwk, rfl⟩ := hmem
      rcases hz with ⟨e, _, hne⟩ | ⟨w', ⟨hw'cyl, hw'not⟩, heq⟩
      · exact inlPt_ne_inrPt w e hne.symm
      · have hwEq : w' = w := inlPt_injective heq
        subst hwEq
        exact hmSub (hcyl ▸ hw'cyl) ⟨w', ⟨hwk, hw'not⟩, rfl⟩
  · refine ⟨fun y hy ↦ ?_, fun c hc ↦ ?_⟩
    · obtain ⟨w, hwk, heq⟩ := hy
      rw [inlPt_injective heq] at hwk
      obtain ⟨m, _, hm⟩ := (CHScattered.nhds_hasBasis_nhdSet D y).mem_iff.1
        ((CHScattered.isOpen_nhdSet D x k).mem_nhds hwk)
      exact ⟨m, image_mono hm⟩
    · obtain ⟨w, _, heq⟩ := hc
      exact False.elim (inlPt_ne_inrPt w c heq)

/-- Every `remNhd hCH c k` is clopen in `Space hCH`. -/
theorem isClopen_remNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (c : Cantor) (k : ℕ) : IsClopen (remNhd hCH c k) := by
  let D := stageData hCH
  have hCylOpen : IsOpen (PiNat.cylinder c k) := PiNat.isOpen_cylinder (fun _ ↦ Bool) c k
  have hCylClosed : IsClosed (PiNat.cylinder c k) := by
    rw [PiNat.cylinder_eq_pi]
    exact isClosed_set_pi fun _ _ ↦ isClosed_discrete _
  have hCylClopen : IsClopen (PiNat.cylinder c k) := ⟨hCylClosed, hCylOpen⟩
  have hBaseClopen : IsClopen (toCantor hCH ⁻¹' PiNat.cylinder c k \
      CHScattered.nhdSet D (invCantor hCH c) 0) :=
    (hCylClopen.preimage (continuous_toCantor hCH)).diff
      (CHScattered.isClopen_nhdSet D (invCantor hCH c) 0)
  constructor
  · rw [← isOpen_compl_iff]
    refine ⟨fun y hy ↦ ?_, fun d hd ↦ ?_⟩
    · have hyNot : y ∉ toCantor hCH ⁻¹' PiNat.cylinder c k \
          CHScattered.nhdSet D (invCantor hCH c) 0 := fun hm ↦ hy (Or.inr ⟨y, hm, rfl⟩)
      obtain ⟨m, _, hm⟩ := (CHScattered.nhds_hasBasis_nhdSet D y).mem_iff.1
        (hBaseClopen.isClosed.isOpen_compl.mem_nhds hyNot)
      refine ⟨m, fun z hz hmem ↦ ?_⟩
      obtain ⟨w, hwm, rfl⟩ := hz
      rcases hmem with ⟨e, _, heq⟩ | ⟨w', hw', heq⟩
      · exact inlPt_ne_inrPt w e heq.symm
      · exact hm hwm (inlPt_injective heq ▸ hw')
    · have hdNot : d ∉ PiNat.cylinder c k := fun hm ↦ hd (Or.inl ⟨d, hm, rfl⟩)
      obtain ⟨_, ⟨e, m, rfl⟩, hdm, hmSub⟩ :=
        (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).mem_nhds_iff.1
          (hCylClosed.isOpen_compl.mem_nhds hdNot)
      have hcyl : PiNat.cylinder d m = PiNat.cylinder e m :=
        PiNat.mem_cylinder_iff_eq.1 hdm
      refine ⟨m, fun z hz hmem ↦ ?_⟩
      rcases hz with ⟨d', hd', rfl⟩ | ⟨w, ⟨hwm, _⟩, rfl⟩
      · rcases hmem with ⟨c', hc', heq⟩ | ⟨w, _, heq⟩
        · exact hmSub (hcyl ▸ hd') (inrPt_injective heq ▸ hc')
        · exact inlPt_ne_inrPt w d' heq
      · rcases hmem with ⟨c', _, heq⟩ | ⟨w', ⟨hw'c, _⟩, heq⟩
        · exact inlPt_ne_inrPt w c' heq.symm
        · exact hmSub (hcyl ▸ hwm) (inlPt_injective heq ▸ hw'c)
  · refine ⟨fun y hy ↦ ?_, fun d hd ↦ ?_⟩
    · rcases hy with ⟨e, _, heq⟩ | ⟨w, hw, heq⟩
      · exact False.elim (inlPt_ne_inrPt y e heq.symm)
      · rw [inlPt_injective heq] at hw
        obtain ⟨m, _, hm⟩ := (CHScattered.nhds_hasBasis_nhdSet D y).mem_iff.1
          (hBaseClopen.isOpen.mem_nhds hw)
        exact ⟨m, (image_mono hm).trans subset_union_right⟩
    · rcases hd with ⟨e, he, heq⟩ | ⟨w, _, heq⟩
      · rw [inrPt_injective heq] at he
        let A : Set (BaseS hCH) :=
          CHScattered.nhdSet D (invCantor hCH c) 0 \ CHScattered.nhdSet D (invCantor hCH d) 0
        have hAcomp : IsCompact A :=
          (CHScattered.isCompact_nhdSet D _ 0).diff (CHScattered.isOpen_nhdSet D _ 0)
        have hAcl : IsClosed (toCantor hCH '' A) :=
          (hAcomp.image (continuous_toCantor hCH)).isClosed
        have hdNot : d ∉ toCantor hCH '' A := by
          rintro ⟨w, hwA, hwd⟩
          have hwEq : w = invCantor hCH d := by rw [← hwd, invCantor_toCantor]
          exact hwA.2 (hwEq ▸ CHScattered.mem_N D (invCantor hCH d) 0)
        obtain ⟨_, ⟨e', m, rfl⟩, hdm, hmSub⟩ :=
          (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).mem_nhds_iff.1
            ((hCylOpen.inter hAcl.isOpen_compl).mem_nhds ⟨he, hdNot⟩)
        have hcyl : PiNat.cylinder d m = PiNat.cylinder e' m :=
          PiNat.mem_cylinder_iff_eq.1 hdm
        refine ⟨m, ?_⟩
        rintro z (⟨d', hd', rfl⟩ | ⟨w, ⟨hwm, hwnot⟩, rfl⟩)
        · exact Or.inl ⟨d', (hmSub (hcyl ▸ hd')).1, rfl⟩
        · refine Or.inr ⟨w, ⟨(hmSub (hcyl ▸ hwm)).1, fun hwc ↦ ?_⟩, rfl⟩
          exact (hmSub (hcyl ▸ hwm)).2 ⟨w, ⟨hwc, hwnot⟩, rfl⟩
      · exact False.elim (inlPt_ne_inrPt w d heq)

/-- `Space hCH` is first countable. -/
theorem firstCountableTopology {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    FirstCountableTopology (Space hCH) := by
  refine ⟨fun z ↦ ?_⟩
  rcases z with ⟨x | c⟩
  · have hbasis : (𝓝 (inlPt x : Space hCH)).HasBasis (fun _ : ℕ ↦ True) (baseNhd hCH x) := by
      rw [Filter.hasBasis_iff]
      intro U
      constructor
      · intro hU
        obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.1 hU
        obtain ⟨k, hk⟩ := hVo.1 x hxV
        exact ⟨k, trivial, hk.trans hVU⟩
      · rintro ⟨k, -, hk⟩
        exact mem_nhds_iff.2 ⟨baseNhd hCH x k, hk, (isClopen_baseNhd hCH x k).isOpen,
          mem_baseNhd_self hCH x k⟩
    exact hbasis.isCountablyGenerated
  · have hbasis : (𝓝 (inrPt c : Space hCH)).HasBasis (fun _ : ℕ ↦ True) (remNhd hCH c) := by
      rw [Filter.hasBasis_iff]
      intro U
      constructor
      · intro hU
        obtain ⟨V, hVU, hVo, hcV⟩ := mem_nhds_iff.1 hU
        obtain ⟨k, hk⟩ := hVo.2 c hcV
        exact ⟨k, trivial, hk.trans hVU⟩
      · rintro ⟨k, -, hk⟩
        exact mem_nhds_iff.2 ⟨remNhd hCH c k, hk, (isClopen_remNhd hCH c k).isOpen,
          mem_remNhd_self hCH c k⟩
    exact hbasis.isCountablyGenerated

/-- `Space hCH` is Hausdorff. -/
theorem t2Space {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} : T2Space (Space hCH) := by
  refine ⟨fun z₁ z₂ hne ↦ ?_⟩
  rcases z₁ with ⟨x₁ | c₁⟩ <;> rcases z₂ with ⟨x₂ | c₂⟩
  · have hx : x₁ ≠ x₂ := fun h ↦ hne (congrArg inlPt h)
    obtain ⟨U, V, hUo, hVo, hx₁U, hx₂V, hUV⟩ := t2_separation hx
    obtain ⟨k₁, _, hk₁⟩ := (CHScattered.nhds_hasBasis_nhdSet (stageData hCH) x₁).mem_iff.1
      (hUo.mem_nhds hx₁U)
    obtain ⟨k₂, _, hk₂⟩ := (CHScattered.nhds_hasBasis_nhdSet (stageData hCH) x₂).mem_iff.1
      (hVo.mem_nhds hx₂V)
    refine ⟨baseNhd hCH x₁ k₁, baseNhd hCH x₂ k₂, (isClopen_baseNhd hCH x₁ k₁).isOpen,
      (isClopen_baseNhd hCH x₂ k₂).isOpen, mem_baseNhd_self hCH x₁ k₁, mem_baseNhd_self hCH x₂ k₂,
      disjoint_left.2 ?_⟩
    rintro _ ⟨w₁, hw₁, rfl⟩ ⟨w₂, hw₂, heq⟩
    exact disjoint_left.1 hUV (hk₁ hw₁) (hk₂ (inlPt_injective heq ▸ hw₂))
  · exact ⟨baseNhd hCH x₁ 0, (baseNhd hCH x₁ 0)ᶜ, (isClopen_baseNhd hCH x₁ 0).isOpen,
      (isClopen_baseNhd hCH x₁ 0).isClosed.isOpen_compl, mem_baseNhd_self hCH x₁ 0,
      fun ⟨w, _, heq⟩ ↦ inlPt_ne_inrPt w c₂ heq, disjoint_compl_right⟩
  · exact ⟨(baseNhd hCH x₂ 0)ᶜ, baseNhd hCH x₂ 0,
      (isClopen_baseNhd hCH x₂ 0).isClosed.isOpen_compl, (isClopen_baseNhd hCH x₂ 0).isOpen,
      fun ⟨w, _, heq⟩ ↦ inlPt_ne_inrPt w c₁ heq, mem_baseNhd_self hCH x₂ 0, disjoint_compl_left⟩
  · have hc : c₁ ≠ c₂ := fun h ↦ hne (congrArg inrPt h)
    let k := PiNat.firstDiff c₁ c₂ + 1
    refine ⟨remNhd hCH c₁ k, remNhd hCH c₂ k, (isClopen_remNhd hCH c₁ k).isOpen,
      (isClopen_remNhd hCH c₂ k).isOpen, mem_remNhd_self hCH c₁ k, mem_remNhd_self hCH c₂ k,
      disjoint_left.2 ?_⟩
    have hdisj : Disjoint (PiNat.cylinder c₁ k) (PiNat.cylinder c₂ k) := by
      rw [disjoint_left]
      intro d hd₁ hd₂
      have h1 := PiNat.mem_cylinder_iff.1 hd₁ (PiNat.firstDiff c₁ c₂) (Nat.lt_succ_self _)
      have h2 := PiNat.mem_cylinder_iff.1 hd₂ (PiNat.firstDiff c₁ c₂) (Nat.lt_succ_self _)
      exact PiNat.apply_firstDiff_ne hc (h1.symm.trans h2)
    rintro z (⟨d₁, hd₁, rfl⟩ | ⟨w₁, ⟨hw₁, _⟩, rfl⟩) (⟨d₂, hd₂, heq⟩ | ⟨w₂, ⟨hw₂, _⟩, heq⟩)
    · exact disjoint_left.1 hdisj hd₁ (inrPt_injective heq ▸ hd₂)
    · exact inlPt_ne_inrPt w₂ d₁ heq
    · exact inlPt_ne_inrPt w₁ d₂ heq.symm
    · exact disjoint_left.1 hdisj hw₁ (inlPt_injective heq ▸ hw₂)

/-- `Space hCH` is zero-dimensional. -/
theorem zeroDimensionalSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ZeroDimensionalSpace (Space hCH) := by
  let B : Set (Set (Space hCH)) :=
    (range fun p : BaseS hCH × ℕ ↦ baseNhd hCH p.1 p.2) ∪
      (range fun p : Cantor × ℕ ↦ remNhd hCH p.1 p.2)
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u := B) ?_
    (isTopologicalBasis_of_isOpen_of_nhds ?_ ?_)
  · rintro U (⟨⟨x, k⟩, rfl⟩ | ⟨⟨c, k⟩, rfl⟩)
    · exact isClopen_baseNhd hCH x k
    · exact isClopen_remNhd hCH c k
  · rintro U (⟨⟨x, k⟩, rfl⟩ | ⟨⟨c, k⟩, rfl⟩)
    · exact (isClopen_baseNhd hCH x k).isOpen
    · exact (isClopen_remNhd hCH c k).isOpen
  · intro z U hzU hUo
    rcases z with ⟨x | c⟩
    · obtain ⟨k, hk⟩ := hUo.1 x hzU
      exact ⟨baseNhd hCH x k, Or.inl ⟨(x, k), rfl⟩, mem_baseNhd_self hCH x k, hk⟩
    · obtain ⟨k, hk⟩ := hUo.2 c hzU
      exact ⟨remNhd hCH c k, Or.inr ⟨(c, k), rfl⟩, mem_remNhd_self hCH c k, hk⟩

/-- `inlPt : BaseS hCH → Space hCH` is an open embedding. -/
theorem isOpenEmbedding_inlPt {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    IsOpenEmbedding (inlPt (hCH := hCH)) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ inlPt_injective ?_
  · rw [continuous_def]
    intro U hUo
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨k, hk⟩ := hUo.1 x hx
    exact ⟨CHScattered.nhdSet (stageData hCH) x k,
      fun y hy ↦ hk ⟨y, hy, rfl⟩,
      CHScattered.isOpen_nhdSet _ x k, CHScattered.mem_N _ x k⟩
  · intro U hUo
    refine ⟨fun x hx ↦ ?_, fun c hc ↦ ?_⟩
    · obtain ⟨w, hwU, heq⟩ := hx
      rw [inlPt_injective heq] at hwU
      obtain ⟨k, _, hk⟩ := (CHScattered.nhds_hasBasis_nhdSet (stageData hCH) x).mem_iff.1
        (hUo.mem_nhds hwU)
      exact ⟨k, image_mono hk⟩
    · obtain ⟨w, _, heq⟩ := hc
      exact False.elim (inlPt_ne_inrPt w c heq)

/-- `inrPt : Cantor → Space hCH` is a continuous embedding. -/
theorem isEmbedding_inrPt {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    IsEmbedding (inrPt (hCH := hCH)) := by
  refine ⟨⟨?_⟩, inrPt_injective⟩
  ext U
  rw [isOpen_induced_iff]
  constructor
  · intro hUo
    refine ⟨(inrPt '' U) ∪ (inlPt '' (toCantor hCH ⁻¹' U)), ?_, ?_⟩
    · refine ⟨fun x hx ↦ ?_, fun c hc ↦ ?_⟩
      · rcases hx with ⟨e, _, heq⟩ | ⟨w, hw, heq⟩
        · exact False.elim (inlPt_ne_inrPt x e heq.symm)
        · rw [inlPt_injective heq] at hw
          obtain ⟨k, _, hk⟩ := (CHScattered.nhds_hasBasis_nhdSet (stageData hCH) x).mem_iff.1
            ((hUo.preimage (continuous_toCantor hCH)).mem_nhds hw)
          exact ⟨k, (image_mono hk).trans subset_union_right⟩
      · rcases hc with ⟨e, he, heq⟩ | ⟨w, _, heq⟩
        · rw [inrPt_injective heq] at he
          obtain ⟨_, ⟨d, k, rfl⟩, hck, hkU⟩ :=
            (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).mem_nhds_iff.1 (hUo.mem_nhds he)
          have hcyl : PiNat.cylinder c k = PiNat.cylinder d k :=
            PiNat.mem_cylinder_iff_eq.1 hck
          refine ⟨k, ?_⟩
          rintro z (⟨e', he', rfl⟩ | ⟨w, ⟨hw, _⟩, rfl⟩)
          · exact Or.inl ⟨e', hkU (hcyl ▸ he'), rfl⟩
          · exact Or.inr ⟨w, hkU (hcyl ▸ hw), rfl⟩
        · exact False.elim (inlPt_ne_inrPt w c heq)
    · ext c
      simp only [mem_preimage, mem_union, mem_image]
      constructor
      · rintro (⟨e, he, heq⟩ | ⟨w, _, heq⟩)
        · exact inrPt_injective heq ▸ he
        · exact False.elim (inlPt_ne_inrPt w c heq)
      · intro hc; exact Or.inl ⟨c, hc, rfl⟩
  · rintro ⟨V, hVo, rfl⟩
    rw [isOpen_iff_forall_mem_open]
    intro c hc
    obtain ⟨k, hk⟩ := hVo.2 c hc
    exact ⟨PiNat.cylinder c k, fun d hd ↦ hk (Or.inl ⟨d, hd, rfl⟩),
      PiNat.isOpen_cylinder (fun _ ↦ Bool) c k, PiNat.self_mem_cylinder c k⟩

/-- `Space hCH` is compact. -/
theorem compactSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    CompactSpace (Space hCH) := by
  classical
  rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
  intro ι U hUo hcov
  have hpick : ∀ c : Cantor, ∃ (i : ι) (k : ℕ), remNhd hCH c k ⊆ U i := fun c ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ (inrPt c)))
    obtain ⟨k, hk⟩ := (hUo i).2 c hi
    exact ⟨i, k, hk⟩
  choose ic kc hkc using hpick
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover
    (fun c : Cantor ↦ PiNat.cylinder c (kc c))
    (fun c ↦ PiNat.isOpen_cylinder (fun _ ↦ Bool) c (kc c))
    (fun c _ ↦ mem_iUnion.2 ⟨c, PiNat.self_mem_cylinder c (kc c)⟩)
  let K : Set (Space hCH) := ⋃ c ∈ F, baseNhd hCH (invCantor hCH c) 0
  have hKcomp : IsCompact K := (Finset.finite_toSet F).isCompact_biUnion fun c _ ↦
    (CHScattered.isCompact_nhdSet (stageData hCH) (invCantor hCH c) 0).image
      isOpenEmbedding_inlPt.continuous
  obtain ⟨G, hG⟩ := hKcomp.elim_finite_subcover U hUo (fun z _ ↦ hcov (mem_univ z))
  refine ⟨F.image ic ∪ G, fun z _ ↦ ?_⟩
  rcases z with ⟨x | d⟩
  · obtain ⟨c, hcF, hxc⟩ := mem_iUnion₂.1 (hF (mem_univ (toCantor hCH x)))
    by_cases hmem : x ∈ CHScattered.nhdSet (stageData hCH) (invCantor hCH c) 0
    · have hzK : inlPt x ∈ K := mem_iUnion₂.2 ⟨c, hcF, ⟨x, hmem, rfl⟩⟩
      obtain ⟨i, hiG, hzi⟩ := mem_iUnion₂.1 (hG hzK)
      exact mem_iUnion₂.2 ⟨i, Finset.mem_union_right _ hiG, hzi⟩
    · refine mem_iUnion₂.2 ⟨ic c, Finset.mem_union_left _ (Finset.mem_image_of_mem ic hcF), ?_⟩
      exact hkc c (Or.inr ⟨x, ⟨hxc, hmem⟩, rfl⟩)
  · obtain ⟨c, hcF, hdc⟩ := mem_iUnion₂.1 (hF (mem_univ d))
    refine mem_iUnion₂.2 ⟨ic c, Finset.mem_union_left _ (Finset.mem_image_of_mem ic hcF), ?_⟩
    exact hkc c (Or.inl ⟨d, hdc, rfl⟩)

/-- `Space hCH` is hereditarily separable. -/
theorem hereditarilySeparableSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    HereditarilySeparableSpace (Space hCH) := by
  refine ⟨fun S ↦ ?_⟩
  have hX : HereditarilySeparableSpace (BaseS hCH) := hereditarilySeparableSpace_baseS hCH
  have h1 : SeparableSpace (inlPt ⁻¹' S : Set (BaseS hCH)) := hX.out _
  have h2 : SeparableSpace (inrPt ⁻¹' S : Set Cantor) := inferInstance
  obtain ⟨D₁, hD₁c, hD₁d⟩ := exists_countable_dense (inlPt ⁻¹' S : Set (BaseS hCH))
  obtain ⟨D₂, hD₂c, hD₂d⟩ := exists_countable_dense (inrPt ⁻¹' S : Set Cantor)
  let D : Set (Space hCH) :=
    ((fun p : (inlPt ⁻¹' S : Set (BaseS hCH)) ↦ inlPt p.val) '' D₁) ∪
      ((fun q : (inrPt ⁻¹' S : Set Cantor) ↦ inrPt q.val) '' D₂)
  have hDS : D ⊆ S := by
    rintro _ (⟨p, -, rfl⟩ | ⟨q, -, rfl⟩)
    · exact p.property
    · exact q.property
  have hDc : D.Countable := (hD₁c.image _).union (hD₂c.image _)
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨⟨z, hzS⟩, hzU⟩
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hUo
  rcases z with ⟨x | c⟩
  · have hV1 : IsOpen (Subtype.val ⁻¹' (inlPt ⁻¹' V) : Set (inlPt ⁻¹' S : Set (BaseS hCH))) :=
      (hVo.preimage isOpenEmbedding_inlPt.continuous).preimage continuous_subtypeVal
    obtain ⟨p, hpV, hpD⟩ :=
      dense_iff_inter_open.1 hD₁d _ hV1 ⟨⟨x, hzS⟩, hzU⟩
    exact ⟨⟨inlPt p.val, p.property⟩, hpV, Or.inl ⟨p, hpD, rfl⟩⟩
  · have hV2 : IsOpen (Subtype.val ⁻¹' (inrPt ⁻¹' V) : Set (inrPt ⁻¹' S : Set Cantor)) :=
      (hVo.preimage isEmbedding_inrPt.continuous).preimage continuous_subtypeVal
    obtain ⟨q, hqV, hqD⟩ :=
      dense_iff_inter_open.1 hD₂d _ hV2 ⟨⟨c, hzS⟩, hzU⟩
    exact ⟨⟨inrPt q.val, q.property⟩, hqV, Or.inr ⟨q, hqD, rfl⟩⟩

/-- `Space hCH` is not completely normal: the closed nowhere dense Cantor subset
`F = {c | ∀ n, c (2n) = false}` gives separated sets `inlPt '' (toCantor ⁻¹' F)` and
`inrPt '' Fᶜ` that admit no disjoint open separation (by `countable_closure_sdiff_image`). -/
theorem not_completelyNormalSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬CompletelyNormalSpace (Space hCH) := by
  classical
  intro hCN
  let F : Set Cantor := {c : Cantor | ∀ n : ℕ, c (2 * n) = false}
  have hFcl : IsClosed F := by
    have hEq : F = ⋂ n : ℕ, (fun c : Cantor ↦ c (2 * n)) ⁻¹' {false} := by
      ext c; simp [F]
    rw [hEq]
    exact isClosed_iInter fun n ↦ (isClosed_discrete _).preimage (continuous_apply (2 * n))
  have hFunc : ¬F.Countable := by
    let emb : Cantor → Cantor := fun g k ↦ if k % 2 = 0 then false else g (k / 2)
    have hemb_mem : ∀ g : Cantor, emb g ∈ F := fun g n ↦ by
      have : (2 * n) % 2 = 0 := Nat.mul_mod_right 2 n
      simp [emb, this]
    have hemb_inj : Injective emb := fun g₁ g₂ hEq ↦ by
      funext n
      have hval := congrFun hEq (2 * n + 1)
      simp only [emb] at hval
      have hmod : (2 * n + 1) % 2 ≠ 0 := by omega
      have hdiv : (2 * n + 1) / 2 = n := by omega
      simpa [hmod, hdiv] using hval
    intro hFc
    have hcnt : (Set.univ : Set Cantor).Countable := by
      refine countable_of_injective_of_countable_image hemb_inj.injOn (hFc.mono ?_)
      rintro _ ⟨g, -, rfl⟩
      exact hemb_mem g
    have hle : #Cantor ≤ Cardinal.aleph0 :=
      Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 hcnt)
    have hmk : #Cantor = Cardinal.continuum.{0} := by
      rw [mk_arrow, mk_nat, mk_bool, lift_id, lift_id, two_power_aleph0]
    exact (Cardinal.aleph0_lt_continuum).not_ge (hmk ▸ hle)
  let A : Set (Space hCH) := inlPt '' (toCantor hCH ⁻¹' F)
  let B : Set (Space hCH) := inrPt '' Fᶜ
  have hsepAB : Disjoint (closure A) B := by
    rw [disjoint_left]
    rintro z hzA ⟨c, hcFc, rfl⟩
    obtain ⟨_, ⟨d, k, rfl⟩, hck, hkFc⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).mem_nhds_iff.1
        (hFcl.isOpen_compl.mem_nhds hcFc)
    have hcyl : PiNat.cylinder c k = PiNat.cylinder d k :=
      PiNat.mem_cylinder_iff_eq.1 hck
    obtain ⟨w, hwW, hwA⟩ := mem_closure_iff.1 hzA (remNhd hCH c k)
      (isClopen_remNhd hCH c k).isOpen (mem_remNhd_self hCH c k)
    obtain ⟨x, hxF, rfl⟩ := hwA
    rcases hwW with ⟨e, _, heq⟩ | ⟨y, ⟨hyc, _⟩, heq⟩
    · exact inlPt_ne_inrPt x e heq.symm
    · rw [inlPt_injective heq] at hyc
      exact hkFc (hcyl ▸ hyc) hxF
  have hsepBA : Disjoint A (closure B) := by
    rw [disjoint_left]
    rintro z ⟨x, _, rfl⟩ hzB
    obtain ⟨w, hwN, hwB⟩ := mem_closure_iff.1 hzB (baseNhd hCH x 0)
      (isClopen_baseNhd hCH x 0).isOpen (mem_baseNhd_self hCH x 0)
    obtain ⟨y, _, rfl⟩ := hwN
    obtain ⟨c, _, heq⟩ := hwB
    exact inlPt_ne_inrPt y c heq.symm
  have hdisjN : Disjoint (𝓝ˢ A) (𝓝ˢ B) :=
    CompletelyNormalSpace.completely_normal hsepAB hsepBA
  obtain ⟨U₀, hU₀, V₀, hV₀, hU₀V₀⟩ := Filter.disjoint_iff.1 hdisjN
  obtain ⟨U, hUo, hAU, hUU₀⟩ := mem_nhdsSet_iff_exists.1 hU₀
  obtain ⟨V, hVo, hBV, hVV₀⟩ := mem_nhdsSet_iff_exists.1 hV₀
  have hUV : Disjoint U V := hU₀V₀.mono hUU₀ hVV₀
  let S : Set (BaseS hCH) := inlPt ⁻¹' Uᶜ
  have hScl : IsClosed S := hUo.isClosed_compl.preimage isOpenEmbedding_inlPt.continuous
  have hSdisj : Disjoint (toCantor hCH '' S) F := by
    rw [disjoint_left]
    rintro _ ⟨x, hxS, rfl⟩ hxF
    exact hxS (hAU ⟨x, hxF, rfl⟩)
  have hcovFc : ∀ c : (Fᶜ : Set Cantor), ∃ k : ℕ, remNhd hCH c.val k ⊆ V := fun c ↦
    hVo.2 c.val (hBV ⟨c.val, c.property, rfl⟩)
  choose k hk using hcovFc
  have hLind : IsLindelof Fᶜ := (inferInstance : HereditarilyLindelofSpace Cantor).isLindelof Fᶜ
  obtain ⟨I, hIc, hIcov⟩ := hLind.elim_countable_subcover
    (fun c : (Fᶜ : Set Cantor) ↦ PiNat.cylinder c.val (k c))
    (fun c ↦ PiNat.isOpen_cylinder (fun _ ↦ Bool) c.val (k c))
    (fun c hc ↦ mem_iUnion.2 ⟨⟨c, hc⟩, PiNat.self_mem_cylinder c (k ⟨c, hc⟩)⟩)
  have hmiss : Fᶜ \ toCantor hCH '' S ⊆
      ⋃ c ∈ I, toCantor hCH '' CHScattered.nhdSet (stageData hCH) (invCantor hCH c.val) 0 := by
    rintro d ⟨hdFc, hdnotS⟩
    obtain ⟨c, hcI, hdc⟩ := mem_iUnion₂.1 (hIcov hdFc)
    refine mem_iUnion₂.2 ⟨c, hcI, invCantor hCH d, ?_, toCantor_invCantor hCH d⟩
    by_contra hnotN
    have hinV : inlPt (invCantor hCH d) ∈ V :=
      hk c (Or.inr ⟨invCantor hCH d, ⟨by simpa only [mem_preimage, toCantor_invCantor] using hdc,
        hnotN⟩, rfl⟩)
    have hinS : invCantor hCH d ∈ S := fun hinU ↦ disjoint_left.1 hUV hinU hinV
    exact hdnotS ⟨invCantor hCH d, hinS, toCantor_invCantor hCH d⟩
  have hmiss_cnt : (Fᶜ \ toCantor hCH '' S).Countable := by
    refine (hIc.biUnion fun c _ ↦ ?_).mono hmiss
    have hnc : (CHScattered.nhdSet (stageData hCH) (invCantor hCH c.val) 0).Countable :=
      ((countable_below (invCantor hCH c.val).level).union (countable_singleton _)).mono
        (CHScattered.sub_below_N (stageData hCH) (invCantor hCH c.val) 0)
    exact hnc.image _
  have hdense : closure (toCantor hCH '' S) = Set.univ := by
    rw [eq_univ_iff_forall]
    intro c
    rw [mem_closure_iff]
    intro O hOo hcO
    obtain ⟨_, ⟨d, m, rfl⟩, hcm, hmO⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).mem_nhds_iff.1 (hOo.mem_nhds hcO)
    -- Every basic cylinder `PiNat.cylinder d m` contains uncountably many points of `Fᶜ`.
    let emb : Cantor → Cantor := fun g j ↦
      if j < m then d j else if j = 2 * m then true else g (j - (2 * m + 1))
    have hemb_cyl : ∀ g : Cantor, emb g ∈ PiNat.cylinder d m := fun g ↦
      PiNat.mem_cylinder_iff.2 fun j hj ↦ by simp [emb, hj]
    have hemb_Fc : ∀ g : Cantor, emb g ∈ Fᶜ := fun g hmem ↦ by
      have hval := hmem m
      have hnotlt : ¬(2 * m < m) := by omega
      simp [emb, hnotlt] at hval
    have hemb_inj : Injective emb := fun g₁ g₂ hEq ↦ by
      funext r
      have hval := congrFun hEq (2 * m + 1 + r)
      have h1 : ¬(2 * m + 1 + r < m) := by omega
      have h2 : 2 * m + 1 + r ≠ 2 * m := by omega
      have h3 : 2 * m + 1 + r - (2 * m + 1) = r := by omega
      simpa [emb, h1, h2, h3] using hval
    have hex : ∃ g : Cantor, emb g ∈ toCantor hCH '' S := by
      by_contra hnone
      push Not at hnone
      have hsub : range emb ⊆ Fᶜ \ toCantor hCH '' S := by
        rintro _ ⟨g, rfl⟩
        exact ⟨hemb_Fc g, hnone g⟩
      have hrc : (range emb).Countable := hmiss_cnt.mono hsub
      have huc : (Set.univ : Set Cantor).Countable :=
        countable_of_injective_of_countable_image hemb_inj.injOn (by simpa using hrc)
      have hle : #Cantor ≤ Cardinal.aleph0 :=
        Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 huc)
      have hmk : #Cantor = Cardinal.continuum.{0} := by
        rw [mk_arrow, mk_nat, mk_bool, lift_id, lift_id, two_power_aleph0]
      exact Cardinal.aleph0_lt_continuum.not_ge (hmk ▸ hle)
    obtain ⟨g, hgS⟩ := hex
    exact ⟨emb g, hmO (hemb_cyl g), hgS⟩
  have hFsub : F ⊆ closure (toCantor hCH '' S) \ toCantor hCH '' S := by
    intro c hcF
    exact ⟨hdense.symm ▸ mem_univ c, fun hcS ↦ disjoint_left.1 hSdisj hcS hcF⟩
  exact hFunc ((countable_closure_sdiff_image hCH hScl).mono hFsub)

theorem not_perfectlyNormalSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬PerfectlyNormalSpace (Space hCH) := fun _ ↦
  not_completelyNormalSpace (inferInstance : CompletelyNormalSpace (Space hCH))

theorem not_hereditarilyLindelofSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬HereditarilyLindelofSpace (Space hCH) := fun _ ↦ by
  have : CompactSpace (Space hCH) := compactSpace
  have : T2Space (Space hCH) := t2Space
  exact not_perfectlyNormalSpace perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

theorem not_hereditarilyParacompactSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬HereditarilyParacompactSpace (Space hCH) := fun _ ↦ by
  have : T2Space (Space hCH) := t2Space
  exact not_completelyNormalSpace CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

theorem separableSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    SeparableSpace (Space hCH) :=
  have : HereditarilySeparableSpace (Space hCH) := hereditarilySeparableSpace
  CompactHausdorff.hereditarilySeparable_separable

theorem nontrivial {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    Nontrivial (Space hCH) :=
  ⟨⟨inlPt (invCantor hCH (fun _ ↦ false)), inrPt (fun _ ↦ false), inlPt_ne_inrPt _ _⟩⟩

/-- `CHCompactSSpace.Space hCH` is nonempty. -/
theorem nonempty {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    Nonempty (Space hCH) :=
  letI := nontrivial (hCH := hCH); inferInstance

theorem not_preconnectedSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬PreconnectedSpace (Space hCH) := by
  have : ZeroDimensionalSpace (Space hCH) := zeroDimensionalSpace
  have : T2Space (Space hCH) := t2Space
  have : Nontrivial (Space hCH) := nontrivial
  exact not_preconnectedSpace_of_nontrivial

theorem not_connectedSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬ConnectedSpace (Space hCH) := fun hc ↦
  not_preconnectedSpace hc.toPreconnectedSpace

theorem cardinalityAtMostContinuum {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    CardinalityAtMostContinuum (Space hCH) := by
  have : CompactSpace (Space hCH) := compactSpace
  have : T2Space (Space hCH) := t2Space
  have : FirstCountableTopology (Space hCH) := firstCountableTopology
  exact CompactHausdorff.arhangelskii_firstCountable_compact_t2

theorem weightAtMostContinuum {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    WeightAtMostContinuum (Space hCH) := by
  have : CompactSpace (Space hCH) := compactSpace
  have : T2Space (Space hCH) := t2Space
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight cardinalityAtMostContinuum

theorem not_metrizableSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬MetrizableSpace (Space hCH) := fun _ ↦
  not_completelyNormalSpace (inferInstance : CompletelyNormalSpace (Space hCH))

theorem not_linearlyOrderable {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬∃ o : LinearOrder (Space hCH), @OrderTopology (Space hCH) _ o.toPreorder := fun ⟨o, ho⟩ ↦ by
  let := o
  exact not_completelyNormalSpace (inferInstance : CompletelyNormalSpace (Space hCH))

theorem not_scatteredSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬ScatteredSpace (Space hCH) := fun _ ↦ by
  have : CompactSpace (Space hCH) := compactSpace
  have : T2Space (Space hCH) := t2Space
  have : FirstCountableTopology (Space hCH) := firstCountableTopology
  have : Countable (Space hCH) := CompactHausdorff.compact_t2_scattered_firstCountable_countable
  have : HereditarilyLindelofSpace (Space hCH) :=
    ⟨fun S _ ↦ (Set.to_countable S).isLindelof⟩
  exact not_hereditarilyLindelofSpace this

theorem not_corsonCompactSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬CorsonCompactSpace (Space hCH) := fun _ ↦ by
  have : SeparableSpace (Space hCH) := separableSpace
  exact not_metrizableSpace CompactHausdorff.corsonCompact_separable_metrizable

theorem not_eberleinCompactSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬EberleinCompactSpace (Space hCH) := fun _ ↦
  not_corsonCompactSpace CompactHausdorff.eberleinCompact_corsonCompact

end CHCompactSSpace

end TopologyByExample
