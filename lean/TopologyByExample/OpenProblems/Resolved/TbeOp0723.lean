/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.Resolved.BlockOrder
public import TopologyByExample.OpenProblems.Resolved.TowerCH
import TopologyByExample.OpenProblems.Resolved.AnalyticFilter
public import TopologyByExample.Forcing.PPoint.Iteration
import TopologyByExample.Forcing.Principles.Sentences
public import TopologyByExample.Forcing.FarRelationRows.GuessForm
public import TopologyByExample.Forcing.IndependentSplitting.Uniform
import TopologyByExample.Forcing.ProperPreservation.Stages
public import TopologyByExample.Forcing.MergingFamilies.Fusion
import TopologyByExample.Forcing.FarRelationRows.Components
import TopologyByExample.Forcing.Combinatorics.Scales
import TopologyByExample.Forcing.FilterMiller.PPoint
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.MergingFamilies.Poset
import TopologyByExample.Forcing.RandomTreeIteration.Copy
import TopologyByExample.Forcing.Proper.Closed
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.SequentialModels.GuessedSets
import TopologyByExample.Forcing.PPoint.Proper
import TopologyByExample.Forcing.FreePoints.FamilyNames
import TopologyByExample.Forcing.SequentialModels.GroundBound
import TopologyByExample.Forcing.FilterMiller.Tables
import TopologyByExample.Forcing.PointChains.Formula.Terms
import TopologyByExample.Forcing.Iteration.Succ
import TopologyByExample.Forcing.MergingFamilies.Schedule
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.Constructible.DiamondStat.Model
import TopologyByExample.Forcing.PPoint.CH

/-!
# Simultaneous traces and diagonalizations for near coherence

We isolate the requirements on the supports of the special stages of Mildenberger
and Shelah, *The near coherence of filters principle does not imply the filter
dichotomy principle*, §5. Guessing pairs of traces lets us use only a reaping family
as a parameter. The relevant finite-to-finite relations send a cut to the preceding
points from which the cut obstructs reaching the next member of a fixed set.

The one-stage arguments include the CH construction of a stable ordered-union
ultrafilter avoiding a finite family, the decision form of Eisworth's preservation
theorem for restricted Matet forcing, and transfer of witnesses by shifted relations.
A second construction uses an interval requirement to handle earlier witnesses.
The model lemmas give the iteration step for preserving a single P-point and
guessing the two traces. We build the iteration over a constructible ground
model and certify the simultaneous negative answers via a sentence asserting
the two diagonalization properties of a reaping family.

The list of gap sets is indexed by the stages. The guess at i is handled at
the next stage. For each old function we maintain a sequence of intervals
whose tails are covered by each subsequent gap set. At countable cofinality
we thin earlier witnesses diagonally. At uncountable cofinality the tower
of reservoirs has a separate interval task for each function, solved in
the extension by indexing the generic real.

We also give a direct bound on the groupwise density number using the padded
intervals of the argument of Blass and Laflamme.

The recursion adapts the setup of BlockTowers, written by Claude Opus 5.6
(Anthropic's AI model) under the direction of Deklan Webster.
The iteration lemma adapts Forcing.PPoint.Iteration by Codex (OpenAI's AI model)
and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
The guessing argument uses the bookkeeping of Forcing.FarRelationRows.NoTree
by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
The proofs concerning the coded tower, uniform order and iteration adapt parts
of Forcing.FilterMiller, Forcing.MergingFamilies, Forcing.Iteration.Iterand,
Forcing.ProperIteration.Stages and Forcing.ConvergenceModels.StageReflect,
written by Codex (OpenAI’s AI model) and Claude (Anthropic’s AI model)
under the direction of David R. MacIver.
This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Filter Set Cardinal Topology
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0723

variable {B : Set (Set ℕ)} {X Y b : Set ℕ} {U V : Ultrafilter ℕ}

/-- Starting points from which a member of b can be reached without crossing a cut. -/
public def reaches (b X : Set ℕ) : Set ℕ :=
  {m | ∃ t ∈ b, m < t ∧ ∀ x ∈ X, x ≤ t → x ≤ m}

private theorem antitone (hu : IsFreeUltrafilter U) (h : (X \ Y).Finite)
    (hy : reaches b Y ∈ U) : reaches b X ∈ U := by
  obtain ⟨k, hk⟩ := h.bddAbove
  filter_upwards [hy, hu (finite_Iic k).compl_mem_cofinite] with m hm hm'
  obtain ⟨t, ht, hmt, hall⟩ := hm
  refine ⟨t, ht, hmt, fun x hx hxt ↦ ?_⟩
  by_cases hxy : x ∈ Y
  · exact hall x hxy hxt
  exact (hk (show x ∈ X \ Y from ⟨hx, hxy⟩)).trans (not_le.mp hm').le

private noncomputable def cuts (X : Set ℕ) (m : ℕ) := (X ∩ Iic m).ncard

private theorem finite_cuts (hx : X.Infinite) (n) : (cuts X ⁻¹' {n}).Finite := by
  obtain ⟨T, ht, hcard⟩ := hx.exists_subset_card_eq (n + 1)
  refine (finite_Iio (T.sup id)).subset fun m hm ↦ ?_
  change m < T.sup id
  by_contra! hge
  have hle : n + 1 ≤ cuts X m := by
    rw [← hcard, ← ncard_coe_finset]
    exact ncard_le_ncard (fun i h ↦ ⟨ht h, (Finset.le_sup (f := id) h).trans hge⟩)
      ((finite_Iic m).subset inter_subset_right)
  exact Nat.not_succ_le_self _ (hle.trans_eq (show cuts X m = n from hm))

private theorem hit : reaches b X ⊆ cuts X ⁻¹' (cuts X '' b) := by
  rintro m ⟨t, ht, hmt, hall⟩
  have heq : X ∩ Iic m = X ∩ Iic t :=
    Subset.antisymm (inter_subset_inter_right _ (Iic_subset_Iic.mpr hmt.le))
      fun x h ↦ ⟨h.1, hall x h.1 h.2⟩
  exact ⟨t, ht, congrArg ncard heq.symm⟩

private theorem finite_pull {f : ℕ → ℕ} (hf : ∀ k, (f ⁻¹' {k}).Finite)
    {A : Set ℕ} (ha : A.Finite) : (f ⁻¹' A).Finite := by
  refine (ha.biUnion fun i _ ↦ hf i).subset fun i hi ↦ ?_
  exact mem_iUnion₂.mpr ⟨f i, hi, rfl⟩

private theorem split (hb : IsReapingFamily B) (f : ℕ → ℕ) (A : Set ℕ)
    (h₁ : ∀ b ∈ B, (f '' b ∩ A).Infinite)
    (h₂ : ∀ b ∈ B, (f '' b \ A).Infinite) : False := by
  have ex : B.Nonempty := by
    by_contra he
    exact hb.2 ⟨univ, infinite_univ, fun _ h ↦ (he ⟨_, h⟩).elim⟩
  have left (b) (h : b ∈ B) : (b ∩ f ⁻¹' A).Infinite := by
    intro hfin
    apply h₁ b h
    refine (hfin.image f).subset ?_
    rintro _ ⟨⟨m, hm, rfl⟩, ha⟩
    exact ⟨m, ⟨hm, ha⟩, rfl⟩
  obtain ⟨b, h⟩ := ex
  refine hb.2 ⟨f ⁻¹' A, (left b h).mono inter_subset_right, fun a ha ↦ ⟨left a ha, ?_⟩⟩
  intro hfin
  apply h₂ a ha
  refine (hfin.image f).subset ?_
  rintro _ ⟨⟨m, hm, rfl⟩, hn⟩
  exact ⟨m, ⟨hm, hn⟩, rfl⟩

private theorem no_pseudo (hb : IsReapingFamily B) (f : ℕ → ℕ)
    (hx : X.Infinite) (h : ∀ b ∈ B, (X \ f '' b).Finite) : False := by
  obtain ⟨A, ha, ha₁, ha₂⟩ := exists_infinite_subset_infinite_sdiff hx
  apply split hb f A
  · intro b hbb hfin
    apply ha₁
    refine (hfin.union (h b hbb)).subset fun x hx' ↦ ?_
    exact or_iff_not_imp_left.mpr fun hn ↦ ⟨ha hx', fun h ↦ hn ⟨h, hx'⟩⟩
  intro b hbb hfin
  apply ha₂
  refine (hfin.union (h b hbb)).subset fun x hx' ↦ ?_
  exact or_iff_not_imp_left.mpr fun hn ↦ ⟨hx'.1, fun h ↦ hn ⟨h, hx'.2⟩⟩

/-- The ground families of supports at the stages, together with the infinite
diagonalizations added at the stages. -/
public structure Stages (I : Type) where
  /-- Supports of the reservoirs. -/
  C : I → Set (Set ℕ)
  /-- Infinite sets meeting the diagonalization requirements. -/
  X : I → Set ℕ
  /-- Each stage adds infinitely many points. -/
  infinite : ∀ i, (X i).Infinite
  /-- All but finitely many of these points lie in each support. -/
  diag : ∀ i, ∀ c ∈ C i, (X i \ c).Finite

variable {I : Type} (S : Stages I)

/-- For every pair of traces there is a stage where the two traces avoid the
relations for the members of B, possibly on different supports. -/
public def Stages.separates (B : Set (Set ℕ)) : Prop :=
  ∀ U V : Ultrafilter ℕ, IsFreeUltrafilter U → IsFreeUltrafilter V → ∃ i,
    ∀ b ∈ B, (∃ c ∈ S.C i, reaches b c ∈ U) ∧ (∃ c ∈ S.C i, reaches b c ∈ V)

private theorem contains (hu : IsFreeUltrafilter U) (i : I)
    (h : ∀ b ∈ B, ∃ c ∈ S.C i, reaches b c ∈ U) :
    ∀ b ∈ B, cuts (S.X i) ⁻¹' (cuts (S.X i) '' b) ∈ U := by
  intro b hb
  obtain ⟨c, hc, hr⟩ := h b hb
  exact mem_of_superset (antitone hu (S.diag i c hc) hr) hit

private theorem infinite_image_of_mem {f : ℕ → ℕ} (hf : ∀ k, (f ⁻¹' {k}).Finite)
    (hu : IsFreeUltrafilter U) {A : Set ℕ} (ha : f ⁻¹' A ∈ U) : A.Infinite :=
  fun h ↦ Ultrafilter.compl_mem_iff_notMem.mp (hu (finite_pull hf h).compl_mem_cofinite) ha

/-- A single support stage for each pair of traces gives near coherence of the
final ultrafilters, even when those traces need not generate them. -/
public theorem Stages.ncf (hb : IsReapingFamily B) (hs : S.separates B) : NCFProp := by
  intro U V hu hv
  obtain ⟨i, hi⟩ := hs U V hu hv
  let f := cuts (S.X i)
  have hf := finite_cuts (S.infinite i)
  have hU := contains S hu i (B := B) fun b h ↦ (hi b h).1
  have hV := contains S hv i (B := B) fun b h ↦ (hi b h).2
  refine ⟨f, hf, fun A ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · by_contra hn
    exact split hb f A
      (fun b hbb ↦ infinite_image_of_mem hf hu (inter_mem (hU b hbb) h))
      (fun b hbb ↦ infinite_image_of_mem hf hv
        (inter_mem (hV b hbb) (Ultrafilter.compl_mem_iff_notMem.mpr hn)))
  by_contra hn
  exact split hb f A
    (fun b hbb ↦ infinite_image_of_mem hf hv (inter_mem (hV b hbb) h))
    (fun b hbb ↦ infinite_image_of_mem hf hu
      (inter_mem (hU b hbb) (Ultrafilter.compl_mem_iff_notMem.mpr hn)))

variable [Preorder I] [IsDirectedOrder I] [Nonempty I]

/-- A partition can be missed on infinitely many blocks by a fixed set
appearing as a support at every sufficiently late stage. -/
public def Stages.gaps : Prop :=
  ∀ s : ℕ → ℕ, StrictMono s → ∃ A : Set ℕ,
    (∀ k, ∃ i ≥ k, Disjoint A (Ico (s i) (s (i + 1)))) ∧
    ∀ᶠ j in atTop, ∃ c ∈ S.C j, (c \ A).Finite

private def Stages.tail : Filter ℕ := {
    sets := {A | ∀ᶠ i in atTop, (S.X i \ A).Finite}
    univ_sets := Eventually.of_forall fun i ↦ by simp
    sets_of_superset := fun hs h ↦
      Eventually.mono hs fun _ hf ↦ hf.subset fun _ hx ↦ ⟨hx.1, fun ha ↦ hx.2 (h ha)⟩
    inter_sets := fun h₁ h₂ ↦
      (Eventually.and h₁ h₂).mono fun i h ↦ by
        apply (h.1.union h.2).subset
        exact fun n h ↦ (not_and_or.mp h.2).imp (fun e ↦ ⟨h.1, e⟩) (fun e ↦ ⟨h.1, e⟩) }

private theorem Stages.proper : NeBot S.tail := by
    constructor
    intro hbot
    have he := empty_mem_iff_bot.mpr hbot
    obtain ⟨i, h⟩ := (show ∀ᶠ i in atTop, (S.X i \ ∅).Finite from he).exists
    exact S.infinite i (by simpa using h)

omit [Nonempty I] [IsDirectedOrder I] in
private theorem Stages.free : S.tail ≤ cofinite :=
    fun A ha ↦ (show ∀ᶠ i in atTop, (S.X i \ A).Finite from
      Eventually.of_forall fun _ ↦ (mem_cofinite.mp ha).subset fun _ h ↦ h.2)

omit [Nonempty I] [IsDirectedOrder I] in
private theorem Stages.omits (h : S.gaps) (s : ℕ → ℕ) (hs : StrictMono s) :
    ∃ A ∈ S.tail, ∀ k, ∃ i ≥ k, Disjoint A (Ico (s i) (s (i + 1))) := by
  obtain ⟨A, ha, hj⟩ := h s hs
  refine ⟨A, ?_, ha⟩
  change ∀ᶠ i in atTop, (S.X i \ A).Finite
  filter_upwards [hj] with i hi
  obtain ⟨c, hc, hca⟩ := hi
  refine ((S.diag i c hc).union hca).subset fun x hx ↦ ?_
  by_cases he : x ∈ c
  · exact .inr ⟨he, hx.2⟩
  exact .inl ⟨hx.1, he⟩

private theorem Stages.nonmeagre (hgap : S.gaps) :
    ¬ IsMeagre {s : ℕ → Bool | {n | s n = true} ∈ S.tail} := by
    classical
    let : NeBot S.tail := S.proper
    intro hm
    obtain ⟨s, hs, hi⟩ := AnalyticSplitting.exists_intervals hm.baireMeasurableSet
      (fun _ ha _ hab ↦ mem_of_superset (f := S.tail) ha hab)
      (fun _ ha _ hb hfin ↦ compl_notMem (inter_mem (f := S.tail) ha hb)
        (S.free hfin.compl_mem_cofinite))
    · obtain ⟨A, ha, hA⟩ := S.omits hgap s hs
      let v (n : ℕ) : Bool := decide (n ∈ A)
      have hv : {n | v n = true} ∈ S.tail := by simpa [v] using ha
      obtain ⟨k, hk⟩ := eventually_atTop.mp (hi v hv)
      obtain ⟨i, hik, hd⟩ := hA k
      obtain ⟨j, hj, hj', hvj⟩ := hk i hik
      exact disjoint_left.mp hd (of_decide_eq_true hvj) ⟨hj, hj'⟩

private theorem Stages.no_hit (hsmall : ∀ j : B → I, ∃ i, ∀ b, j b ≤ i) (hb : IsReapingFamily B)
    (p f : ℕ → ℕ) (hp : ∀ n, (p ⁻¹' {n}).Finite)
    (h : ∀ b ∈ B, p ⁻¹' (f '' b) ∈ S.tail) : False := by
  choose j hj using fun b : B ↦ eventually_atTop.mp
    (show ∀ᶠ i in atTop, (S.X i \ p ⁻¹' (f '' b.val)).Finite from h _ b.property)
  obtain ⟨i, hi⟩ := hsmall j
  have hx : (p '' S.X i).Infinite := fun hf ↦ S.infinite i
    ((finite_pull hp hf).subset (subset_preimage_image p _))
  apply no_pseudo hb f hx
  intro b hbb
  refine ((hj ⟨b, hbb⟩ i (hi _)).image p).subset ?_
  rintro _ ⟨⟨x, hx', rfl⟩, hna⟩
  exact ⟨x, ⟨hx', hna⟩, rfl⟩

/-- Simultaneous trace avoidance and gap requirements refute the dichotomy. -/
public theorem Stages.not_fd (hb : IsReapingFamily B)
    (hsmall : ∀ j : B → I, ∃ i, ∀ b, j b ≤ i)
    (hs : S.separates B) (hg : S.gaps) : ¬ FilterDichotomyProp := by
  classical
  intro h
  let F := S.tail
  have : NeBot F := S.proper
  obtain ⟨f, hf, hu⟩ := h F (NeBot.ne inferInstance)
    (fun _ ht ↦ S.free ht.compl_mem_cofinite) (S.nonmeagre hg)
  let U := Ultrafilter.of (F.map f)
  have huiff (A : Set ℕ) : A ∈ U ↔ f ⁻¹' A ∈ F := by
    refine ⟨fun ha ↦ (hu A).resolve_right ?_, fun ha ↦ Ultrafilter.of_le _ ha⟩
    exact fun h' ↦ Ultrafilter.compl_notMem_iff.mpr ha (Ultrafilter.of_le _ h')
  have hu' : IsFreeUltrafilter U := by
    intro A ha
    exact (huiff A).mpr (S.free (mem_cofinite.mpr (finite_pull hf (mem_cofinite.mp ha))))
  obtain ⟨i, hi⟩ := hs U U hu' hu'
  let g := cuts (S.X i)
  refine S.no_hit hsmall hb (g ∘ f) g (fun k ↦ finite_pull hf (finite_cuts (S.infinite i) k))
    fun b hbb ↦ (huiff (g ⁻¹' (g '' b))).mp ?_
  exact contains S hu' i (B := B) (fun a ha ↦ (hi a ha).1) b hbb

end TopologyByExample.OpenProblems.Resolved.TbeOp0723

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0723

private theorem bounded_of_cof {I : Type} [LinearOrder I] {B : Set (Set ℕ)} (h : #B < Order.cof I)
    (j : B → I) : ∃ i, ∀ b, j b ≤ i := by
  obtain ⟨i, hi⟩ := (not_isCofinal_iff (s := range j)).mp
    (fun hh ↦ h.not_ge ((Order.cof_le hh).trans mk_range_le))
  exact ⟨i, fun b ↦ (hi _ (mem_range_self b)).le⟩

variable {I : Type} [LinearOrder I] [Nonempty I] (S : Stages I) {B : Set (Set ℕ)}

/-- A stage criterion for the negative direction of TBE-OP-0723. -/
public theorem of_stages (hb : IsReapingFamily B) (hsmall : #B < Order.cof I)
    (hs : S.separates B) (hg : S.gaps) :
    ¬ NearCoherenceOfFiltersImpliesFilterDichotomy :=
  fun h ↦ S.not_fd hb (bounded_of_cof hsmall) hs hg (h (S.ncf hb hs))

end TopologyByExample.OpenProblems.Resolved.TbeOp0723

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0942

open TbeOp0723

private def large (F : Filter ℕ) (B : Set ℕ) : Set (Set ℕ) :=
  {X | X.Infinite ∧ reaches B X ∈ F}

private theorem gaps {F : Filter ℕ}
    (h : ¬ IsMeagre {s : ℕ → Bool | {n | s n = true} ∈ F}) (g : ℕ → ℕ) :
    ∃ A ∈ F, ∀ k : ℕ, ∃ i ≥ k, ∀ m ∈ A, i ≤ m → g i ≤ m := by
  let D (k : ℕ) := ⋃ i ≥ k, ⋂ n ∈ Ico i (g i), {s : ℕ → Bool | s n = false}
  have hd (k : ℕ) : Dense (D k) := by
    intro s
    rw [mem_closure_iff_nhds]
    intro U hU
    rw [nhds_pi, Filter.mem_pi'] at hU
    obtain ⟨I, t, ht, hs⟩ := hU
    let a (j : ℕ) := if j ∈ I then s j else false
    refine ⟨a, hs ?_, mem_iUnion₂.mpr ⟨max k (I.sup id + 1), le_max_left _ _, ?_⟩⟩
    · intro i hi
      simpa [a, show i ∈ I from hi] using mem_of_mem_nhds (ht i)
    · refine mem_iInter₂.mpr fun n hn ↦ ite_eq_right ?_
      exact fun e ↦ (Nat.not_succ_le_self (I.sup id))
        ((le_max_right _ _).trans (hn.1.trans (Finset.le_sup (f := id) e)))
  have ho (k : ℕ) : IsOpen (D k) := by
    refine isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
      (finite_Ico i (g i)).isOpen_biInter fun n _ ↦ ?_
    exact (isOpen_discrete {false}).preimage (continuous_apply (A := fun _ : ℕ ↦ Bool) n)
  have hr : (⋂ k, D k) ∈ residual (ℕ → Bool) :=
    countable_iInter_mem.mpr fun k ↦ residual_of_dense_open (ho k) (hd k)
  by_contra! hn
  refine h (mem_of_superset hr fun a ha hF ↦ ?_)
  obtain ⟨k, hk⟩ := hn _ hF
  obtain ⟨i, hi, hs⟩ := mem_iUnion₂.mp (mem_iInter.mp ha k)
  obtain ⟨m, hm, he, hl⟩ := hk i hi
  have heq : a m = false := mem_iInter₂.mp hs m ⟨he, hl⟩
  exact Bool.false_ne_true (heq.symm.trans hm)

private theorem grouping {F : Filter ℕ}
    (h : ¬ IsMeagre {s : ℕ → Bool | {n | s n = true} ∈ F})
    {B : Set ℕ} (hB : B.Infinite) (f : ℕ → ℕ) (hf : StrictMono f) :
    ∃ J : Set ℕ, J.Infinite ∧ (⋃ n ∈ J, Ico (f n) (f (n + 1))) ∈ large F B := by
  classical
  choose b hb hb' using fun k ↦ hB.exists_gt k
  obtain ⟨A, ha, hg⟩ := gaps h (fun i ↦ f (b i + 2))
  let J := {n | ∃ i, n = b i + 1 ∧ ∀ m ∈ A, i ≤ m → f (b i + 2) ≤ m}
  have hJ : J.Infinite := by
    intro hfin
    obtain ⟨k, hk⟩ := hfin.bddAbove
    obtain ⟨i, hi, hi'⟩ := hg k
    have := hk (show b i + 1 ∈ J from ⟨i, rfl, hi'⟩)
    have := hb' i
    omega
  refine ⟨J, hJ, (hJ.image hf.injective.injOn).mono ?_, ?_⟩
  · rintro _ ⟨n, hn, rfl⟩
    exact mem_iUnion₂.mpr ⟨n, hn, le_rfl, hf (Nat.lt_succ_self _)⟩
  · filter_upwards [ha] with m hm
    have hex := hB.exists_gt m
    refine ⟨Nat.find hex, (Nat.find_spec hex).1, (Nat.find_spec hex).2, ?_⟩
    intro x hx hxt
    obtain ⟨n, ⟨i, rfl, hi⟩, hlo, hhi⟩ := mem_iUnion₂.mp hx
    rcases le_or_gt i m with him | him
    · exact hhi.le.trans (hi m hm him)
    · have hle : Nat.find hex ≤ b i := Nat.find_min' hex ⟨hb i, him.trans (hb' i)⟩
      exact (Nat.not_succ_le_self _ ((hf.le_apply).trans
        (hlo.trans (hxt.trans hle)))).elim

variable {I : Type} [Preorder I] [IsDirectedOrder I] [Nonempty I] (S : Stages I)

/-- Gaps alone give a family of groupwise dense sets with empty intersection,
one for each element of any reaping family whose indexed subsets have upper bounds. -/
public theorem groupwise_bound {B : Set (Set ℕ)} (hb : IsReapingFamily B)
    (hsmall : ∀ j : B → I, ∃ i, ∀ b, j b ≤ i) (hg : S.gaps) : groupwiseDensityNumber ≤ #B := by
  classical
  let F := S.tail
  have hn := S.nonmeagre hg
  have hc : F ≤ cofinite := S.free
  have hbad : ⋂₀ (large F '' B) = ∅ := by
    rw [← not_nonempty_iff_eq_empty]
    rintro ⟨X, hx⟩
    have hX (b : Set ℕ) (hbb : b ∈ B) : X ∈ large F b :=
      mem_sInter.mp hx _ (mem_image_of_mem _ hbb)
    have ex : B.Nonempty := by
      by_contra he
      exact hb.2 ⟨univ, infinite_univ, fun _ h ↦ (he ⟨_, h⟩).elim⟩
    obtain ⟨b, hbb⟩ := ex
    apply S.no_hit hsmall hb (cuts X) (cuts X) (finite_cuts (hX b hbb).1)
    exact fun a ha ↦ mem_of_superset (f := F) (hX a ha).2 hit
  refine le_trans (b := #(large F '' B)) (csInf_le' ?_) mk_image_le
  refine ⟨_, ?_, hbad, rfl⟩
  rintro _ ⟨b, hbb, rfl⟩
  refine ⟨fun _ hx ↦ hx.1, ?_, grouping hn (hb.1 _ hbb)⟩
  intro X hx Y hy hfin
  obtain ⟨k, hk⟩ := hfin.bddAbove
  refine ⟨hy, ?_⟩
  filter_upwards [hx.2, hc (finite_Iic k).compl_mem_cofinite] with m hm hmk
  obtain ⟨t, ht, hmt, hall⟩ := hm
  refine ⟨t, ht, hmt, fun x hxy hxt ↦ ?_⟩
  by_cases hxx : x ∈ X
  · exact hall x hxx hxt
  · exact (hk (show x ∈ Y \ X from ⟨hxy, hxx⟩)).trans (not_le.mp hmk).le

end TopologyByExample.OpenProblems.Resolved.TbeOp0942

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0942

open TbeOp0723

variable {I : Type} [LinearOrder I] [Nonempty I] (S : Stages I)

/-- In particular the gap requirements can witness 𝔤 ≤ 𝔯 without any
hypothesis about traces of ultrafilters. -/
public theorem groupwise_le_reaping (hsmall : reapingNumber < Order.cof I)
    (hg : S.gaps) : groupwiseDensityNumber ≤ reapingNumber := by
  obtain ⟨R, hr, hc⟩ := reapingNumber_exists_witness
  exact (groupwise_bound S hr (bounded_of_cof (hc.trans_lt hsmall)) hg).trans_eq hc

private theorem reaping_le_ultrafilter : reapingNumber ≤ ultrafilterNumber := by
  have ne : {κ : Cardinal.{0} | ∃ (U : Ultrafilter ℕ) (B : Set (Set ℕ)),
      IsFreeUltrafilter U ∧ #B = κ ∧ (∀ b ∈ B, b ∈ U) ∧ ∀ a ∈ U, ∃ b ∈ B, b ⊆ a}.Nonempty :=
    ⟨_, hyperfilter ℕ, (hyperfilter ℕ).sets, hyperfilter_le_cofinite,
      rfl, fun _ hb ↦ hb, fun a ha ↦ ⟨a, ha, Subset.rfl⟩⟩
  obtain ⟨U, B, hu, hB, hb, base⟩ := csInf_mem ne
  change #B = ultrafilterNumber at hB
  have hi (b : Set ℕ) (hbb : b ∈ B) : b.Infinite := fun hfin ↦
    Ultrafilter.compl_mem_iff_notMem.mp (hu hfin.compl_mem_cofinite) (hb b hbb)
  rw [← hB]
  apply reapingNumber_le_of_witness
  refine ⟨hi, ?_⟩
  rintro ⟨x, -, hs⟩
  rcases U.mem_or_compl_mem x with hx | hx
  · obtain ⟨b, hbb, h⟩ := base x hx
    exact (hs b hbb).2 (finite_empty.subset fun m hm ↦ (hm.2 (h hm.1)).elim)
  obtain ⟨b, hbb, h⟩ := base xᶜ hx
  exact (hs b hbb).1 (finite_empty.subset fun m hm ↦ (h hm.1 hm.2).elim)

/-- Negative direction of TBE-OP-0942 under the stage criterion. -/
public theorem of_stages {B : Set (Set ℕ)} (hb : IsReapingFamily B) (hsmall : #B < Order.cof I)
    (hs : S.separates B) (hg : S.gaps) :
    ¬ NearCoherenceOfFiltersImpliesUltrafilterLessThanGroupwiseDensity := by
  have ht := (reapingNumber_le_of_witness hb).trans_lt hsmall
  exact fun h ↦ (h (S.ncf hb hs)).not_ge
    ((groupwise_le_reaping S ht hg).trans reaping_le_ultrafilter)

end TopologyByExample.OpenProblems.Resolved.TbeOp0942

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0723

open BlockSequences

/-- Nonempty finite unions of blocks. -/
public def fu (z : ℕ → Finset ℕ) : Set (Finset ℕ) :=
  {x | ∃ e : Finset ℕ, e.Nonempty ∧ x = e.biUnion z}

private theorem unions {A : Set (Finset ℕ)} {L : Ultrafilter (Finset ℕ)}
    (hl : ∀ n, ∀ᶠ E : Finset ℕ in L, E.Nonempty ∧ ∀ i ∈ E, n ≤ i)
    (hi : ∀ p : Finset ℕ → Prop, (∀ᶠ E in L, p E) ↔ ∀ᶠ E in L, ∀ᶠ F in L, p (E ∪ F))
    (ha : A ∈ L) : ∃ w, IsBlock w ∧ fu w ⊆ A := by
  classical
  let P (s : Finset ℕ) := ∀ᶠ e in L, s ∪ e ∈ A
  let State := {T : Finset (Finset ℕ) // ∀ s ∈ T, P s}
  have step (T : State) : ∃ e : Finset ℕ, e.Nonempty ∧
      (∀ s ∈ T.val, ∀ x ∈ s, ∀ y ∈ e, x < y) ∧
      ∀ s ∈ T.val, s ∪ e ∈ A ∧ P (s ∪ e) := by
    have hg : ∀ᶠ e in L, ∀ s ∈ (T.val : Set (Finset ℕ)), s ∪ e ∈ A ∧ P (s ∪ e) := by
      apply (eventually_all_finite (Finset.finite_toSet _)).mpr
      intro s hs
      refine (T.property s hs).and ?_
      simpa only [P, Finset.union_assoc] using
        (hi (fun e ↦ s ∪ e ∈ A)).mp (T.property s hs)
    obtain ⟨e, ⟨he, ht⟩, h⟩ := ((hl ((T.val.biUnion id).sup id + 1)).and hg).exists
    exact ⟨e, he, fun s hs x hx y hy ↦ Nat.lt_of_succ_le
      ((Nat.succ_le_succ (Finset.le_sup (f := id)
        (Finset.mem_biUnion.mpr ⟨s, hs, hx⟩))).trans (ht y hy)), h⟩
  choose next hn hlt hA using step
  let advance (T : State) : State := ⟨T.val ∪ T.val.image (· ∪ next T), by
    intro t ht
    rcases Finset.mem_union.mp ht with h | h
    · exact T.property _ h
    obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp h
    exact (hA _ _ hs).2⟩
  let T : ℕ → State := Nat.rec ⟨{∅}, by simpa [P] using ha⟩ fun _ ↦ advance
  let w (j) := next (T j)
  have mem (j : ℕ) (s : Finset ℕ) (hs : ∀ i ∈ s, i < j) : s.biUnion w ∈ (T j).val := by
    induction j generalizing s with
    | zero =>
      have he : s = ∅ :=
        Finset.eq_empty_iff_forall_notMem.mpr fun i hi ↦ Nat.not_lt_zero _ (hs i hi)
      rw [he, Finset.biUnion_empty]
      exact Finset.mem_singleton_self _
    | succ j ih =>
      apply Finset.mem_union.mpr
      by_cases h : j ∈ s
      · right
        refine Finset.mem_image.mpr ⟨_, ih (s.erase j) (fun i hi ↦ ?_), ?_⟩
        · obtain ⟨hne, him⟩ := Finset.mem_erase.mp hi
          exact lt_of_le_of_ne (Nat.le_of_lt_succ (hs i him)) hne
        change (s.erase j).biUnion w ∪ w j = s.biUnion w
        rw [Finset.union_comm, ← Finset.biUnion_insert, Finset.insert_erase h]
      · exact .inl (ih _ fun i hi ↦ lt_of_le_of_ne (Nat.le_of_lt_succ (hs i hi))
          (fun e ↦ h (e ▸ hi)))
  refine ⟨w, ⟨fun _ ↦ hn _, fun {i j} hij ↦ ?_⟩, ?_⟩
  · have hi : w i ∈ (T j).val := by
      simpa using mem j {i} (by simpa using hij)
    exact hlt _ _ hi
  rintro _ ⟨s, hs, rfl⟩
  let j := s.max' hs
  have hm := mem j (s.erase j) fun i hi ↦ s.lt_max'_of_mem_erase_max' hs hi
  have h : (s.erase j).biUnion w ∪ w j ∈ A := (hA _ _ hm).1
  rwa [Finset.union_comm, ← Finset.biUnion_insert, Finset.insert_erase (s.max'_mem hs)] at h

private theorem refine_color {z : ℕ → Finset ℕ} (hz : IsBlock z) (A : Set (Finset ℕ)) :
    ∃ w, IsBlock w ∧ Below w z ∧ (fu w ⊆ A ∨ fu w ⊆ Aᶜ) := by
  obtain ⟨L, hl, hi⟩ := exists_union_ultrafilter
  let u (e : Finset ℕ) := e.biUnion z
  have aux (D : Set (Finset ℕ)) (hD : u ⁻¹' D ∈ L) :
      ∃ w, IsBlock w ∧ Below w z ∧ fu w ⊆ D := by
    obtain ⟨w, hw, he⟩ := unions hl hi hD
    refine ⟨u ∘ w, ⟨fun i ↦ ?_, fun {i j} hij a ha b hb ↦ ?_⟩,
      .of_forall fun i ↦ ⟨w i, rfl⟩, ?_⟩
    · obtain ⟨k, hk⟩ := hw.nonempty i
      obtain ⟨m, hm⟩ := hz.nonempty k
      exact ⟨m, Finset.mem_biUnion.mpr ⟨k, hk, hm⟩⟩
    · obtain ⟨k, hk, hka⟩ := Finset.mem_biUnion.mp ha
      obtain ⟨l, hlf, hlb⟩ := Finset.mem_biUnion.mp hb
      exact hz.lt (hw.lt hij _ hk _ hlf) a hka b hlb
    rintro _ ⟨s, hs, rfl⟩
    have h : (s.biUnion w).biUnion z ∈ D := he ⟨s, hs, rfl⟩
    rw [Finset.biUnion_biUnion] at h
    exact h
  rcases L.mem_or_compl_mem (u ⁻¹' A) with h | h
  · obtain ⟨w, hw, hz', hd⟩ := aux A h
    exact ⟨_, hw, hz', .inl hd⟩
  obtain ⟨w, hw, hz', hd⟩ := aux Aᶜ h
  exact ⟨_, hw, hz', .inr hd⟩

/-- The image of a support under a relation on the naturals. -/
public def shadow (R : Set (ℕ × ℕ)) (X : Set ℕ) := {n | ∃ x ∈ X, (x, n) ∈ R}

/-- A relation having only finitely many edges at each vertex. -/
public def locallyFinite (R : Set (ℕ × ℕ)) : Prop :=
  (∀ x, {n | (x, n) ∈ R}.Finite) ∧ (∀ n, {x | (x, n) ∈ R}.Finite)

private theorem refine_avoid {z : ℕ → Finset ℕ} (hz : IsBlock z) (U : Ultrafilter ℕ)
    {R : Set (ℕ × ℕ)} (hr : locallyFinite R) :
    ∃ w, IsBlock w ∧ Below w z ∧ shadow R (tot w) ∉ U := by
  let N (i) := shadow R (z i)
  have hN (i) : (N i).Finite := by
    refine ((z i).finite_toSet.biUnion fun j _ ↦ hr.1 j).subset ?_
    rintro n ⟨j, hj, hn⟩
    exact mem_iUnion₂.mpr ⟨j, hj, hn⟩
  have step (s : Finset ℕ) (_ : ∀ i ∈ s, True) :
      ∃ j : ℕ, True ∧ ∀ i ∈ s, i < j ∧ Disjoint (N i) (N j) := by
    have hf := s.finite_toSet.biUnion fun i _ ↦ (hN i).biUnion fun n _ ↦ hr.2 n
    obtain ⟨k, hk⟩ := hf.bddAbove
    refine ⟨max k (s.sup id) + 1, trivial, fun i hi ↦ ⟨Nat.lt_succ_of_le
      ((Finset.le_sup (f := id) hi).trans (le_max_right _ _)), ?_⟩⟩
    apply disjoint_left.mpr
    rintro n hn ⟨x, hx, he⟩
    have hle := hk (mem_iUnion₂.mpr ⟨i, hi, mem_iUnion₂.mpr ⟨n, hn, he⟩⟩)
    have := hz.le_of_mem hx
    omega
  obtain ⟨f, -, h⟩ := exists_seq_of_forall_finset_exists (fun _ ↦ True)
    (fun i j ↦ i < j ∧ Disjoint (N i) (N j)) step
  have hf : StrictMono f := fun i j hij ↦ (h i j hij).1
  have even : StrictMono (fun i : ℕ ↦ f (2 * i)) := fun i j hij ↦ hf (by omega)
  have odd : StrictMono (fun i : ℕ ↦ f (2 * i + 1)) := fun i j hij ↦ hf (by omega)
  by_contra! hn
  have he := hn _ (hz.subseq even) (below_of_subseq _)
  have ho := hn _ (hz.subseq odd) (below_of_subseq _)
  obtain ⟨n, ⟨a, ⟨i, hi⟩, ha⟩, b, ⟨j, hj⟩, hb⟩ := U.nonempty_of_mem (inter_mem he ho)
  have ha' : n ∈ N (f (2 * i)) := ⟨a, hi, ha⟩
  have hb' : n ∈ N (f (2 * j + 1)) := ⟨b, hj, hb⟩
  rcases le_or_gt i j with h' | h'
  · exact disjoint_left.mp (h _ _ (show 2 * i < 2 * j + 1 by omega)).2 ha' hb'
  exact disjoint_left.mp (h _ _ (show 2 * j + 1 < 2 * i by omega)).2 hb' ha'

private theorem avoid_down {z w : ℕ → Finset ℕ} (hw : IsBlock w) (h : Below w z)
    {U : Ultrafilter ℕ} (hu : IsFreeUltrafilter U)
    {R : Set (ℕ × ℕ)} (hr : locallyFinite R) (hs : shadow R (tot z) ∉ U) :
    shadow R (tot w) ∉ U := by
  obtain ⟨k, hk⟩ := eventually_atTop.mp (h.tot hw)
  have hf := (finite_Iio k).biUnion fun i _ ↦ hr.1 i
  intro he
  apply hs
  filter_upwards [he, hu hf.compl_mem_cofinite] with n hn hn'
  obtain ⟨x, hx, hxn⟩ := hn
  exact ⟨x, hk x (le_of_not_gt fun h ↦ hn' (mem_iUnion₂.mpr ⟨x, h, hxn⟩)) hx, hxn⟩

private theorem refine_many {z : ℕ → Finset ℕ} (hz : IsBlock z)
    (F : Finset (Ultrafilter ℕ)) (hf : ∀ U ∈ F, IsFreeUltrafilter U)
    {R : Set (ℕ × ℕ)} (hr : locallyFinite R) :
    ∃ w, IsBlock w ∧ Below w z ∧ ∀ U ∈ F, shadow R (tot w) ∉ U := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨z, hz, .refl _, by simp⟩
  | @insert U F _ ih =>
    obtain ⟨w, hw, hwz, h⟩ := ih fun V hv ↦ hf V (Finset.mem_insert_of_mem hv)
    obtain ⟨v, hv, hvw, he⟩ := refine_avoid hw U hr
    refine ⟨v, hv, hvw.trans hw hv hwz, fun V hV ↦ ?_⟩
    rcases Finset.mem_insert.mp hV with rfl | h'
    · exact he
    exact avoid_down hv hvw (hf V hV) hr (h V h')

/-- A decreasing sequence of reservoirs deciding every subset of FIN by
homogeneous finite unions and avoiding every finite-to-finite relation for F. -/
public structure Reservoirs (F : Finset (Ultrafilter ℕ)) where
  /-- The sequence of block sequences. -/
  z : OmegaOne → ℕ → Finset ℕ
  /-- Each sequence consists of ordered nonempty blocks. -/
  block : ∀ i, IsBlock (z i)
  /-- Later sequences almost condense earlier ones. -/
  lower : ∀ i j, i < j → Below (z j) (z i)
  /-- Each set or its complement contains all finite unions at some stage. -/
  homogeneous : ∀ A, ∃ i, fu (z i) ⊆ A ∨ fu (z i) ⊆ Aᶜ
  /-- Each relation is avoided simultaneously for the prescribed traces. -/
  avoid : ∀ R, locallyFinite R → ∃ i, ∀ U ∈ F, shadow R (tot (z i)) ∉ U

private abbrev Task := Set (ℕ × ℕ) × Set (Finset ℕ)

/-- The CH construction with a finite list of ultrafilters to be avoided by
the core. This handles the case with no earlier witnesses to extend. -/
public theorem reservoirs_of_ch (hc : CHProp) (F : Finset (Ultrafilter ℕ))
    (hf : ∀ U ∈ F, IsFreeUltrafilter U) : Nonempty (Reservoirs F) := by
  classical
  have hcard : #Task ≤ #OmegaOne := by
    have hx : #(Set (ℕ × ℕ)) = 𝔠 := by simp
    have hy : #(Set (Finset ℕ)) ≤ 𝔠 := by
      rw [mk_set, ← two_power_aleph0]
      exact power_le_power_left two_ne_zero (mk_le_aleph0 (α := Finset ℕ))
    have hz : #OmegaOne = 𝔠 := by simp [OmegaOne, hc]
    rw [hz, mk_prod, lift_id, lift_id, hx]
    exact mul_le_of_le aleph0_le_continuum le_rfl hy
  obtain ⟨e⟩ := hcard
  let task (a : OmegaOne) := Function.invFun e a
  have he : Function.Surjective task := Function.invFun_surjective e.injective
  obtain ⟨f, h⟩ := TowerRecursion.exists_transfinite
    (fun (a : OmegaOne) (prev : Iio a → ℕ → Finset ℕ) (y : ℕ → Finset ℕ) ↦
      IsBlock y ∧ (∀ b, Below y (prev b)) ∧
      (fu y ⊆ (task a).2 ∨ fu y ⊆ (task a).2ᶜ) ∧
      (locallyFinite (task a).1 → ∀ U ∈ F, shadow (task a).1 (tot y) ∉ U))
    fun a prev hp ↦ by
      have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
      have chain (i j : Iio a) : Below (prev i) (prev j) ∨ Below (prev j) (prev i) := by
        rcases lt_trichotomy i.val j.val with h | h | h
        · exact .inr ((hp j).2.1 ⟨i.val, h⟩)
        · rw [Subtype.ext h]
          exact .inl (.refl _)
        exact .inl ((hp i).2.1 ⟨j.val, h⟩)
      obtain ⟨z, hz, hz'⟩ := exists_below prev (fun i ↦ (hp i).1) chain
      have ex : ∃ w, IsBlock w ∧ Below w z ∧
          (locallyFinite (task a).1 → ∀ U ∈ F, shadow (task a).1 (tot w) ∉ U) := by
        by_cases hr : locallyFinite (task a).1
        · obtain ⟨w, hw, hwz, h⟩ := refine_many hz F hf hr
          exact ⟨w, hw, hwz, fun _ ↦ h⟩
        exact ⟨z, hz, .refl _, fun h ↦ (hr h).elim⟩
      obtain ⟨w, hw, hwz, h⟩ := ex
      obtain ⟨v, hv, hvw, hh⟩ := refine_color hw (task a).2
      exact ⟨v, hv, fun i ↦ (hvw.trans hw hv hwz).trans hz hv (hz' i), hh,
        fun hr U hu ↦ avoid_down hv hvw (hf U hu) hr (h hr U hu)⟩
  refine ⟨f, fun a ↦ (h a).1, fun i j hij ↦ (h j).2.1 ⟨i, hij⟩, fun A ↦ ?_,
    fun R hr ↦ ?_⟩
  · obtain ⟨i, hi⟩ := he (∅, A)
    exact ⟨i, by simpa [hi] using (h i).2.2.1⟩
  obtain ⟨i, hi⟩ := he (R, ∅)
  exact ⟨i, by simpa [hi] using (h i).2.2.2 (by simpa [hi] using hr)⟩

/-- A stable ordered-union ultrafilter on finite sets of natural numbers. -/
public structure Stable (L : Ultrafilter (Finset ℕ)) : Prop where
  /-- Ordered finite-union sets form a base. -/
  base : ∀ A ∈ L, ∃ z, IsBlock z ∧ fu z ∈ L ∧ fu z ⊆ A
  /-- Countably many large ordered sequences have a common almost condensation. -/
  stable : ∀ w : ℕ → ℕ → Finset ℕ, (∀ j, IsBlock (w j)) → (∀ j, fu (w j) ∈ L) →
    ∃ z, IsBlock z ∧ fu z ∈ L ∧ ∀ j, Below z (w j)

/-- The generated ultrafilter is stable, and has core supports whose images
under any given finite-to-finite relation are small for the prescribed ultrafilters. -/
public theorem Reservoirs.exists_stable {F : Finset (Ultrafilter ℕ)} (T : Reservoirs F) :
    ∃ L, Stable L ∧ (∀ i, fu (T.z i) ∈ L) ∧ ∀ R, locallyFinite R →
      ∃ z, IsBlock z ∧ fu z ∈ L ∧
      ∀ U ∈ F, shadow R (tot z) ∉ U := by
  let G : Filter (Finset ℕ) :=
    (atTop : Filter OmegaOne).bind fun i ↦ Filter.map (T.z i) atTop
  have : G.NeBot := by
    rw [neBot_iff, Ne, ← empty_mem_iff_bot]
    intro h
    change ∀ᶠ i in atTop, ∀ᶠ k in atTop, T.z i k ∈ (∅ : Set (Finset ℕ)) at h
    obtain ⟨i, hi⟩ := h.exists
    obtain ⟨k, hk⟩ := hi.exists
    exact hk
  let L := Ultrafilter.of G
  have mem (i) : fu (T.z i) ∈ L := by
    apply Ultrafilter.of_le G
    change ∀ᶠ j in atTop, ∀ᶠ k in atTop, T.z j k ∈ fu (T.z i)
    filter_upwards [eventually_gt_atTop i] with j hj
    filter_upwards [T.lower i j hj] with k hk
    obtain ⟨e, he⟩ := hk
    refine ⟨e, ?_, he⟩
    obtain ⟨x, hx⟩ := (T.block j).nonempty k
    obtain ⟨m, hm, -⟩ := Finset.mem_biUnion.mp (he ▸ hx)
    exact ⟨m, hm⟩
  have base (A : Set (Finset ℕ)) (ha : A ∈ L) : ∃ i, fu (T.z i) ⊆ A := by
    obtain ⟨i, hi | hi⟩ := T.homogeneous A
    · exact ⟨i, hi⟩
    exact (Ultrafilter.compl_mem_iff_notMem.mp (mem_of_superset (mem i) hi) ha).elim
  refine ⟨L, ⟨fun A ha ↦ ?_, fun w hw hm ↦ ?_⟩, mem, fun R hr ↦ ?_⟩
  · obtain ⟨i, hi⟩ := base A ha
    exact ⟨_, T.block i, mem i, hi⟩
  · choose i hi using fun j ↦ base _ (hm j)
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range i)
    obtain ⟨b, hb⟩ := exists_gt a
    refine ⟨_, T.block b, mem b, fun j ↦ ?_⟩
    have h : Below (T.z (i j)) (w j) := by
      refine .of_forall fun n ↦ ?_
      obtain ⟨e, -, he⟩ := hi j (show T.z (i j) n ∈ fu (T.z (i j)) from
        ⟨{n}, Finset.singleton_nonempty _, Finset.singleton_biUnion.symm⟩)
      exact ⟨e, he⟩
    exact (T.lower _ b ((ha (mem_range_self j)).trans_lt hb)).trans (T.block _) (T.block _) h
  obtain ⟨i, hi⟩ := T.avoid R hr
  exact ⟨_, T.block i, mem i, hi⟩

/-- The cut x prevents n from reaching a member of b. -/
public def blocks (b : Set ℕ) : Set (ℕ × ℕ) :=
  {p | p.2 < p.1 ∧ ∀ t ∈ b, p.2 < t → p.1 ≤ t}

/-- Every point belongs to only finitely many of the obstructed intervals. -/
public theorem blocks_finite {b : Set ℕ} (hb : b.Infinite) : locallyFinite (blocks b) := by
  refine ⟨fun x ↦ (finite_Iio x).subset fun n hn ↦ hn.1, fun n ↦ ?_⟩
  obtain ⟨t, ht, hnt⟩ := hb.exists_gt n
  exact (finite_Iic t).subset fun _ hx ↦ hx.2 t ht hnt

/-- Avoidance of the obstruction relation is the required gap condition. -/
public theorem reaches_eq {b : Set ℕ} (hb : b.Infinite) (X : Set ℕ) :
    reaches b X = (shadow (blocks b) X)ᶜ := by
  classical
  ext n
  refine ⟨?_, fun hn ↦ ?_⟩
  · rintro ⟨t, ht, hnt, h⟩ ⟨x, hx, hnx, hall⟩
    exact hnx.not_ge (h x hx (hall t ht hnt))
  have he := hb.exists_gt n
  refine ⟨Nat.find he, (Nat.find_spec he).1, (Nat.find_spec he).2,
    fun x hx hxt ↦ le_of_not_gt fun h ↦ hn ⟨x, hx, h, fun t ht hnt ↦ ?_⟩⟩
  exact hxt.trans (Nat.find_min' he ⟨ht, hnt⟩)

/-- It suffices to avoid the designated relations for two traces at a time.
Only the shadows of old supports under these particular relations are tested. -/
public theorem Stages.separates_of_shadows {I : Type} (S : Stages I)
    {B : Set (Set ℕ)} (hb : IsReapingFamily B)
    (h : ∀ U V : Ultrafilter ℕ, IsFreeUltrafilter U → IsFreeUltrafilter V → ∃ i,
      ∀ b ∈ B, ∃ c ∈ S.C i, shadow (blocks b) c ∉ U ∧ shadow (blocks b) c ∉ V) :
    S.separates B := by
  intro U V hu hv
  obtain ⟨i, hi⟩ := h U V hu hv
  refine ⟨i, fun b hbb ↦ ?_⟩
  obtain ⟨c, hc, hU, hV⟩ := hi b hbb
  exact ⟨⟨c, hc, by rwa [reaches_eq (hb.1 b hbb), Ultrafilter.compl_mem_iff_notMem]⟩,
    ⟨c, hc, by rwa [reaches_eq (hb.1 b hbb), Ultrafilter.compl_mem_iff_notMem]⟩⟩

variable {L : Ultrafilter (Finset ℕ)}

private theorem Stable.high (h : Stable L) (k : ℕ) : ∀ᶠ s : Finset ℕ in L, ∀ i ∈ s, k ≤ i := by
  by_contra hn
  obtain ⟨z, hz, -, he⟩ := h.base _ (Ultrafilter.compl_mem_iff_notMem.mpr hn)
  exact he (show z k ∈ fu z from ⟨{k}, Finset.singleton_nonempty _, Finset.singleton_biUnion.symm⟩)
    fun _ hi ↦ hz.le_of_mem hi

private theorem Stable.persist (h : Stable L) {A : Set (Finset ℕ)} (ha : A ∈ L) :
    ∀ᶠ s in L, s ∈ A ∧ ∀ᶠ t in L, s ∪ t ∈ A := by
  obtain ⟨z, -, hm, hs⟩ := h.base A ha
  filter_upwards [hm] with s hsz
  refine ⟨hs hsz, ?_⟩
  filter_upwards [hm] with t htz
  obtain ⟨a, ha, rfl⟩ := hsz
  obtain ⟨b, -, rfl⟩ := htz
  exact hs ⟨a ∪ b, ha.mono Finset.subset_union_left, by rw [Finset.union_biUnion]⟩

private theorem tail_fu {w z : ℕ → Finset ℕ} (hw : IsBlock w) (h : Below w z) :
    ∃ k, ∀ s : Finset ℕ, s.Nonempty → (∀ i ∈ s, k ≤ i) → s.biUnion w ∈ fu z := by
  obtain ⟨k, hk⟩ := eventually_atTop.mp h
  choose! E he using hk
  refine ⟨k, fun s hs hsk ↦ ⟨s.biUnion E, ?_, ?_⟩⟩
  · obtain ⟨i, hi⟩ := hs
    obtain ⟨m, hm⟩ := hw.nonempty i
    rw [he i (hsk _ hi)] at hm
    obtain ⟨j, hj, -⟩ := Finset.mem_biUnion.mp hm
    exact ⟨j, Finset.mem_biUnion.mpr ⟨i, hi, hj⟩⟩
  rw [Finset.biUnion_biUnion]
  exact Finset.biUnion_congr rfl fun i hi ↦ he i (hsk i hi)

private theorem Stable.diagonal (h : Stable L) {A : Set (Finset ℕ)} (ha : A ∈ L)
    (D : ℕ → Set (Finset ℕ)) (hd : ∀ n, D n ∈ L) :
    ∃ w, IsBlock w ∧ fu w ∈ L ∧ fu w ⊆ A ∧ ∀ n, ∃ k, ∀ s : Finset ℕ,
      s.Nonempty → (∀ i ∈ s, k ≤ i) → s.biUnion w ∈ D n := by
  choose z hz hm he using fun n ↦ h.base _ (inter_mem ha (hd n))
  obtain ⟨v, hv, hvL, hvz⟩ := h.stable z hz hm
  obtain ⟨w, hw, hwL, hw'⟩ := h.base _ (inter_mem ha hvL)
  have hwv : Below w v := by
    refine .of_forall fun i ↦ ?_
    obtain ⟨s, -, hs⟩ := (hw' (show w i ∈ fu w from
      ⟨{i}, Finset.singleton_nonempty _, Finset.singleton_biUnion.symm⟩)).2
    exact ⟨s, hs⟩
  refine ⟨w, hw, hwL, hw'.trans inter_subset_left, fun n ↦ ?_⟩
  obtain ⟨k, hk⟩ := tail_fu hw (hwv.trans hv hw (hvz n))
  exact ⟨k, fun s hs hsk ↦ (he n (hk s hs hsk)).2⟩

private theorem pseudo {E : Ultrafilter ℕ} (he : IsPPointUltrafilter E) (A : ℕ → Set ℕ)
    (ha : ∀ n, A n ∈ E) : ∃ X ∈ E, ∀ n, (X \ A n).Finite := by
  classical
  by_cases h : (⋂ n, A n) ∈ E
  · exact ⟨_, h, fun n ↦ finite_empty.subset fun _ hx ↦ (hx.2 (mem_iInter.mp hx.1 n)).elim⟩
  let f (m : ℕ) := if h : ∃ n, m ∉ A n then Nat.find h + 1 else 0
  let u (i : ℕ) := f ⁻¹' {i}
  have hu : IsIndexedPartition u := by
    refine ⟨eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨f x, rfl⟩, fun i j hij ↦ ?_⟩
    exact eq_empty_of_forall_notMem fun x hx ↦ hij ((show f x = i from hx.1).symm.trans hx.2)
  rcases he.2 u hu with ⟨i, hi, -⟩ | ⟨X, hx, hm⟩
  · cases i with
    | zero =>
      apply (h (mem_of_superset hi ?_)).elim
      intro m hm
      refine mem_iInter.mpr fun n ↦ by_contra fun hn ↦ ?_
      have ex : ∃ n, m ∉ A n := ⟨n, hn⟩
      exact Nat.succ_ne_zero _ (by simpa only [f, dite_eq_left ex] using (show f m = 0 from hm))
    | succ i =>
      obtain ⟨m, hm, hm'⟩ := E.nonempty_of_mem (inter_mem hi (ha i))
      change f m = i + 1 at hm
      unfold f at hm
      split at hm
      · rename_i hex
        exact ((Nat.find_spec hex) ((Nat.succ.inj hm).symm ▸ hm')).elim
      omega
  refine ⟨X, hx, fun n ↦ ((finite_Iic (n + 1)).biUnion fun i _ ↦ hm i).subset ?_⟩
  intro m hmn
  refine mem_iUnion₂.mpr ⟨f m, ?_, hmn.1, rfl⟩
  have ex : ∃ n, m ∉ A n := ⟨n, hmn.2⟩
  change f m ≤ n + 1
  simp only [f, dite_eq_left ex]
  exact Nat.succ_le_succ (Nat.find_min' ex hmn.2)

/-- The core of the block ultrafilter avoids E under every finite-to-finite relation. -/
public def Avoids (L : Ultrafilter (Finset ℕ)) (E : Ultrafilter ℕ) : Prop :=
  ∀ R, locallyFinite R → ∃ z, IsBlock z ∧ fu z ∈ L ∧ shadow R (tot z) ∉ E

private theorem choose_color {α : Type} (U : Ultrafilter α) (f : α → Bool) :
    ∃ b, ∀ᶠ x in U, f x = b := by
  rcases U.mem_or_compl_mem {x | f x = true} with h | h
  · exact ⟨true, h⟩
  exact ⟨false, Eventually.mono h fun x hx ↦ Bool.eq_false_iff.mpr hx⟩

private def hull (w : ℕ → Finset ℕ) (k g : ℕ → ℕ) : Set (ℕ × ℕ) :=
  {p | ∃ j, p.1 ∈ w j ∧ j < g p.2 ∧ p.2 < k j}

private theorem hull_finite {w : ℕ → Finset ℕ} (hw : IsBlock w) (k g : ℕ → ℕ) :
    locallyFinite (hull w k g) := by
  constructor
  · intro x
    refine ((finite_Iic x).biUnion fun i _ ↦ finite_Iio (k i)).subset ?_
    rintro n ⟨j, hj, -, hn⟩
    exact mem_iUnion₂.mpr ⟨j, hw.le_of_mem hj, hn⟩
  intro n
  refine ((finite_Iio (g n)).biUnion fun i _ ↦ (w i).finite_toSet).subset ?_
  rintro x ⟨j, hj, hn, -⟩
  exact mem_iUnion₂.mpr ⟨j, hn, hj⟩

private theorem agrees_early {E : Ultrafilter ℕ} (he : IsPPointUltrafilter E)
    {w : ℕ → Finset ℕ} {c : Finset ℕ → ℕ → Bool} {b : Bool}
    (hm : ∀ t ∈ fu w, ∀ᶠ n in E, c t n = b) :
    ∃ X ∈ E, ∃ k : ℕ → ℕ, ∀ j n, n ∈ X → k j ≤ n →
      ∀ s : Finset ℕ, s.Nonempty → (∀ i ∈ s, i ≤ j) →
        c (s.biUnion w) n = b ∧ ∀ x ∈ s.biUnion w, x < n := by
  classical
  let A (j : ℕ) := {n | ∀ s ∈ (Finset.range (j + 1)).powerset, s.Nonempty →
    c (s.biUnion w) n = b ∧ ∀ x ∈ s.biUnion w, x < n}
  have ha (j : ℕ) : A j ∈ E := by
    refine (eventually_all_finite (Finset.finite_toSet _)).mpr ?_
    intro s _
    by_cases hs : s.Nonempty
    · filter_upwards [hm _ ⟨s, hs, rfl⟩,
        he.1 (finite_Iic ((s.biUnion w).sup id)).compl_mem_cofinite] with n hn hn'
      exact fun _ ↦ ⟨hn, fun x hx ↦ (Finset.le_sup (f := id) hx).trans_lt (not_le.mp hn')⟩
    exact Eventually.of_forall fun _ h ↦ (hs h).elim
  obtain ⟨X, hx, hf⟩ := pseudo he A ha
  choose k hk using fun j ↦ (hf j).bddAbove
  refine ⟨X, hx, fun i ↦ k i + 1, fun j n hn hle s hs hj ↦ ?_⟩
  have hn' : n ∈ A j := by_contra fun h ↦ Nat.not_succ_le_self _
    (hle.trans (hk j (show n ∈ X \ A j from ⟨hn, h⟩)))
  exact hn' s (Finset.mem_powerset.mpr fun i hi ↦ Finset.mem_range.mpr
    (Nat.lt_succ_of_le (hj i hi))) hs

private theorem constant {E : Ultrafilter ℕ} (he : IsPPointUltrafilter E) (h : Stable L)
    (avoid : Avoids L E) (c : Finset ℕ → ℕ → Bool)
    (hc : ∀ t n, ∀ᶠ e in L, c (t ∪ e) n = c t n)
    (b : Bool) (hb : ∀ᶠ n in E, c ∅ n = b) (hm : ∀ᶠ t in L, ∀ᶠ n in E, c t n = b) :
    ∃ X ∈ E, ∀ᶠ t in L, ∀ n ∈ X, c t n = b := by
  classical
  let D (n : ℕ) := {e | ∀ t ∈ (Finset.range n).powerset, c (t ∪ e) n = c t n}
  have hd (n : ℕ) : D n ∈ L :=
    (eventually_all_finite (Finset.finite_toSet _)).mpr fun t _ ↦ hc t n
  obtain ⟨w, hw, hwL, hw', hg⟩ := h.diagonal hm D hd
  choose g hg using hg
  obtain ⟨X, hx, k, hk⟩ := agrees_early he (w := w) (c := c) (b := b) fun t ht ↦ hw' ht
  obtain ⟨z, -, hz, hze⟩ := avoid _ (hull_finite hw k g)
  refine ⟨_, inter_mem (inter_mem hx hb) (Ultrafilter.compl_mem_iff_notMem.mpr hze), ?_⟩
  filter_upwards [hwL, hz] with e ew ez
  have sub (x) (hxe : x ∈ e) : x ∈ tot z := by
    obtain ⟨s, -, eq⟩ := ez
    obtain ⟨j, -, hj⟩ := Finset.mem_biUnion.mp (eq ▸ hxe)
    exact ⟨j, hj⟩
  obtain ⟨s, -, rfl⟩ := ew
  rintro n ⟨⟨hn, hn'⟩, hn''⟩
  let a := s.filter (· < g n)
  let d := s.filter (¬ · < g n)
  have early : c (a.biUnion w) n = b ∧ ∀ x ∈ a.biUnion w, x < n := by
    rcases a.eq_empty_or_nonempty with ha | ha
    · simpa [ha] using hn'
    let j := a.max' ha
    obtain ⟨hjs, hjg⟩ := Finset.mem_filter.mp (a.max'_mem ha)
    obtain ⟨x, hxj⟩ := hw.nonempty j
    refine hk j n hn (le_of_not_gt fun hlt ↦ hn'' ⟨x, sub x ?_, j, hxj, hjg, hlt⟩) a ha
      (fun _ hi ↦ Finset.le_max' _ _ hi)
    exact Finset.mem_biUnion.mpr ⟨j, hjs, hxj⟩
  have union : a ∪ d = s := Finset.filter_union_filter_not_eq _ _
  rw [← union, Finset.union_biUnion]
  rcases d.eq_empty_or_nonempty with he | he
  · simpa [he] using early.1
  have late : d.biUnion w ∈ D n :=
    hg n d he fun i hi ↦ le_of_not_gt (Finset.mem_filter.mp hi).2
  exact (late _ (Finset.mem_powerset.mpr fun i hi ↦
    Finset.mem_range.mpr (early.2 i hi))).trans early.1

/-- Conditions for Matet forcing restricted to the block ultrafilter L. We allow
any union-closed large reservoir, since finite-union reservoirs are dense. -/
public structure Matet (L : Ultrafilter (Finset ℕ)) where
  /-- The elements already selected. -/
  stem : Finset ℕ
  /-- Possible increments of the stem. -/
  A : Set (Finset ℕ)
  /-- The reservoir is large. -/
  mem : A ∈ L
  /-- Increments may be combined. -/
  union : ∀ e ∈ A, ∀ f ∈ A, e ∪ f ∈ A
  /-- Every increment lies past the stem. -/
  above : ∀ e ∈ A, ∀ i ∈ stem, ∀ j ∈ e, i < j

namespace Matet

/-- A stronger condition adds one increment or leaves the stem unchanged. -/
public def Ext (q p : Matet L) : Prop :=
  q.A ⊆ p.A ∧ (q.stem = p.stem ∨ ∃ e ∈ p.A, q.stem = p.stem ∪ e)

/-- Each condition extends itself. -/
public theorem Ext.refl (p : Matet L) : Ext p p := ⟨Subset.rfl, .inl rfl⟩

/-- Extension is transitive by closure under unions. -/
public theorem Ext.trans {p q r : Matet L} (h : Ext r q) (g : Ext q p) : Ext r p := by
  refine ⟨h.1.trans g.1, ?_⟩
  rcases h.2 with h | ⟨e, he, h⟩
  · rw [h]
    exact g.2
  rcases g.2 with g' | ⟨f, hf, g'⟩
  · exact .inr ⟨e, g.1 he, h.trans (congrArg (· ∪ e) g')⟩
  exact .inr ⟨_, p.union f hf e (g.1 he), by rw [h, g', Finset.union_assoc]⟩

/-- Equal stems give compatible conditions, so conditions are a countable
union of centered families. -/
public theorem compatible {q p : Matet L} (h : q.stem = p.stem) :
    ∃ r, Ext r q ∧ Ext r p := by
  let r : Matet L := ⟨q.stem, q.A ∩ p.A, inter_mem q.mem p.mem,
    fun e he f hf ↦ ⟨q.union e he.1 f hf.1, p.union e he.2 f hf.2⟩,
    fun e he ↦ q.above e he.1⟩
  exact ⟨r, ⟨inter_subset_left, .inl rfl⟩, inter_subset_right, .inl h⟩

private theorem refine_stem (h : Stable L) (p : Matet L)
    (s : Finset ℕ) (hs : s = p.stem ∨ ∃ e ∈ p.A, s = p.stem ∪ e)
    {B : Set (Finset ℕ)} (hb : B ∈ L) :
    ∃ q, Ext q p ∧ q.stem = s ∧ q.A ⊆ B := by
  obtain ⟨w, -, hw, ha⟩ := h.base _ (inter_mem (inter_mem p.mem hb) (h.high (s.sup id + 1)))
  have union (e) (he : e ∈ fu w) (f) (hf : f ∈ fu w) : e ∪ f ∈ fu w := by
    obtain ⟨a, ha, rfl⟩ := he
    obtain ⟨b, -, rfl⟩ := hf
    exact ⟨a ∪ b, ha.mono Finset.subset_union_left, by rw [Finset.union_biUnion]⟩
  refine ⟨⟨s, fu w, hw, union, fun e he i hi j hj ↦ ?_⟩,
    ⟨fun _ he ↦ (ha he).1.1, hs⟩, rfl, fun _ he ↦ (ha he).1.2⟩
  exact Nat.lt_of_succ_le ((Nat.succ_le_succ (Finset.le_sup (f := id) hi)).trans
    ((ha he).2 j hj))

/-- It is dense to shrink the reservoir to any prescribed member of L. -/
public theorem shrink (h : Stable L) (p : Matet L) {B : Set (Finset ℕ)} (hb : B ∈ L) :
    ∃ q, Ext q p ∧ q.A ⊆ B := by
  obtain ⟨q, hq, -, hB⟩ := refine_stem h p p.stem (.inl rfl) hb
  exact ⟨q, hq, hB⟩

/-- It is dense to add a point above any prescribed bound. -/
public theorem grow (h : Stable L) (p : Matet L) (k : ℕ) :
    ∃ q, Ext q p ∧ ∃ n ∈ q.stem, k < n := by
  obtain ⟨w, hw, -, hs⟩ := h.base _ p.mem
  have he : w (k + 1) ∈ fu w :=
    ⟨{k + 1}, Finset.singleton_nonempty _, Finset.singleton_biUnion.symm⟩
  obtain ⟨q, hq, hst, -⟩ := refine_stem h p _ (.inr ⟨_, hs he, rfl⟩) p.mem
  obtain ⟨n, hn⟩ := hw.nonempty (k + 1)
  exact ⟨q, hq, n, by rw [hst]; exact Finset.mem_union_right _ hn, hw.le_of_mem hn⟩

/-- Decisions made by conditions cannot be reversed or conflict. -/
public structure Decisions (L : Ultrafilter (Finset ℕ)) where
  /-- A condition decides bit n to equal b. -/
  yes : Matet L → ℕ → Bool → Prop
  /-- Stronger conditions retain decisions. -/
  mono : ∀ p q, Ext q p → ∀ n b, yes p n b → yes q n b
  /-- A bit cannot have two values. -/
  unique : ∀ p n b d, yes p n b → yes p n d → b = d

private theorem predictor (h : Stable L) (D : Decisions L) :
    ∃ c : Finset ℕ → ℕ → Bool, (∀ t n, ∀ᶠ e in L, c (t ∪ e) n = c t n) ∧
      ∀ p n b, D.yes p n b → c p.stem n = b := by
  classical
  let a (s : Finset ℕ) (n : ℕ) := decide (∃ p, p.stem = s ∧ D.yes p n true)
  have agrees (p : Matet L) (n : ℕ) (b : Bool) (hp : D.yes p n b) : a p.stem n = b := by
    apply Bool.eq_iff_iff.mpr
    rw [show (a p.stem n = true) ↔ _ from decide_eq_true_iff]
    refine ⟨?_, fun he ↦ ⟨p, rfl, he ▸ hp⟩⟩
    rintro ⟨q, hq, hqt⟩
    obtain ⟨r, hr, hr'⟩ := compatible hq
    exact D.unique _ _ _ _ (D.mono _ _ hr' _ _ hp) (D.mono _ _ hr _ _ hqt)
  choose c hc using fun s n ↦ choose_color L fun e ↦ a (s ∪ e) n
  refine ⟨c, fun s n ↦ ?_, fun p n b hp ↦ ?_⟩
  · filter_upwards [h.persist (hc s n)] with t ht
    obtain ⟨e, he, he'⟩ := ((hc (s ∪ t) n).and ht.2).exists
    rw [Finset.union_assoc] at he
    exact he.symm.trans he'
  obtain ⟨e, he, he'⟩ := ((hc p.stem n).and p.mem).exists
  obtain ⟨q, hq, hs, -⟩ := refine_stem h p _ (.inr ⟨e, he', rfl⟩) p.mem
  rw [← hs] at he
  exact he.symm.trans (agrees q n b (D.mono _ _ hq _ _ hp))

/-- The decision form of P-point preservation for the restricted Matet order.
Below a stronger condition no extension can decide any bit on an E-large set
to have the other color. -/
public theorem preserve {E : Ultrafilter ℕ} (he : IsPPointUltrafilter E)
    (h : Stable L) (avoid : Avoids L E) (D : Decisions L) (p : Matet L) :
    ∃ q, Ext q p ∧ ∃ X ∈ E, ∃ b, ∀ r, Ext r q → ∀ n ∈ X, ∀ d, D.yes r n d → d = b := by
  obtain ⟨c, hc, hdec⟩ := predictor h D
  choose b hb using fun t ↦ choose_color E (c (p.stem ∪ t))
  obtain ⟨i, hi⟩ := choose_color L b
  obtain ⟨a, ⟨ha, ha'⟩, hp⟩ := ((h.persist hi).and p.mem).exists
  let s := p.stem ∪ a
  have hs : ∀ᶠ n in E, c s n = i := ha ▸ hb a
  have htail : ∀ᶠ t in L, ∀ᶠ n in E, c (s ∪ t) n = i := by
    filter_upwards [ha'] with t ht
    simpa only [s, Finset.union_assoc, ht] using hb (a ∪ t)
  obtain ⟨X, hx, hx'⟩ := constant he h avoid (fun t ↦ c (s ∪ t))
    (fun t n ↦ by simpa only [← Finset.union_assoc] using hc (s ∪ t) n)
    i (by simpa using hs) htail
  obtain ⟨q, hq, hqs, hsub⟩ := refine_stem h p s (.inr ⟨a, hp, rfl⟩)
    (inter_mem hx' p.mem)
  have hx'' : {n | c s n = i} ∈ E := hs
  refine ⟨q, hq, X ∩ {n | c s n = i}, inter_mem hx hx'', i, fun r hr n hn d hd ↦ ?_⟩
  rw [← hdec r n d hd]
  rcases hr.2 with h | ⟨t, ht, he⟩
  · rw [h, hqs]
    exact hn.2
  rw [he, hqs]
  exact (hsub ht).1 n hn.1

/-- The union of the stems in the generic family. -/
public def real (G : Set (Matet L)) : Set ℕ := {n | ∃ p ∈ G, n ∈ p.stem}

/-- The only requirements on genericity for diagonalizing the supports of W. -/
public structure Meets (G : Set (Matet L)) (W : Set (ℕ → Finset ℕ)) : Prop where
  /-- A common extension lies in the family. -/
  directed : ∀ p ∈ G, ∀ q ∈ G, ∃ r ∈ G, Ext r p ∧ Ext r q
  /-- Every length requirement is met. -/
  unbounded : ∀ k, ∃ q ∈ G, ∃ n ∈ q.stem, k < n
  /-- Every prescribed restriction of the reservoir is met. -/
  shrinks : ∀ z ∈ W, ∃ p ∈ G, p.A ⊆ fu z

variable {G : Set (Matet L)} {W : Set (ℕ → Finset ℕ)}

/-- Meeting the growth requirements gives an infinite union of stems. -/
public theorem Meets.infinite (h : Meets G W) : (real G).Infinite := by
  refine infinite_of_forall_exists_gt fun k ↦ ?_
  obtain ⟨p, hp, n, hn, hk⟩ := h.unbounded k
  exact ⟨n, ⟨p, hp, hn⟩, hk⟩

private theorem stem_subset {p q : Matet L} (h : Ext q p) : p.stem ⊆ q.stem := by
  rcases h.2 with he | ⟨e, -, he⟩
  · rw [he]
  rw [he]
  exact Finset.subset_union_left

private theorem whole (h : Meets G W) {z : ℕ → Finset ℕ} (hz : z ∈ W) :
    ∃ s : Finset ℕ, ∀ n ∈ real G, n ∉ s → ∃ i, n ∈ z i ∧ ∀ m ∈ z i, m ∈ real G := by
  obtain ⟨p, hp, hs⟩ := h.shrinks z hz
  refine ⟨p.stem, ?_⟩
  rintro n ⟨q, hq, hn⟩ hnp
  obtain ⟨r, hr, hrp, hrq⟩ := h.directed p hp q hq
  have hnr := stem_subset hrq hn
  rcases hrp.2 with he | ⟨e, he, he'⟩
  · exact (hnp (he ▸ hnr)).elim
  obtain ⟨s, -, rfl⟩ := hs he
  rw [he'] at hnr
  obtain ⟨i, hi, hni⟩ := Finset.mem_biUnion.mp ((Finset.mem_union.mp hnr).resolve_left hnp)
  refine ⟨i, hni, fun m hm ↦ ⟨r, hr, ?_⟩⟩
  rw [he']
  exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨i, hi, hm⟩)

/-- The generic union diagonalizes all the prescribed supports. -/
public theorem Meets.diag (h : Meets G W) {z : ℕ → Finset ℕ} (hz : z ∈ W) :
    (real G \ tot z).Finite := by
  obtain ⟨s, hs⟩ := whole h hz
  refine s.finite_toSet.subset fun n hn ↦ by_contra fun hne ↦ ?_
  obtain ⟨i, hi, -⟩ := hs n hn.1 hne
  exact hn.2 ⟨i, hi⟩

/-- Send each point of the i-th block of z to the R-image of the i-th block of d. -/
public def shift (z d : ℕ → Finset ℕ) (R : Set (ℕ × ℕ)) : Set (ℕ × ℕ) :=
  {p | ∃ i, p.1 ∈ z i ∧ p.2 ∈ shadow R (d i)}

private theorem shadow_finite {R : Set (ℕ × ℕ)} (h : locallyFinite R)
    {X : Set ℕ} (hx : X.Finite) : (shadow R X).Finite := by
  refine (hx.biUnion fun i _ ↦ h.1 i).subset ?_
  rintro n ⟨x, hx', hn⟩
  exact mem_iUnion₂.mpr ⟨x, hx', hn⟩

/-- Shifting along two block sequences preserves local finiteness. -/
public theorem shift_finite {z d : ℕ → Finset ℕ} (hz : IsBlock z) (hd : IsBlock d)
    {R : Set (ℕ × ℕ)} (h : locallyFinite R) : locallyFinite (shift z d R) := by
  constructor
  · intro x
    refine ((finite_Iic x).biUnion fun i _ ↦ shadow_finite h (d i).finite_toSet).subset ?_
    rintro n ⟨i, hi, he⟩
    exact mem_iUnion₂.mpr ⟨i, hz.le_of_mem hi, he⟩
  intro n
  refine ((h.2 n).biUnion fun y _ ↦ (finite_Iic y).biUnion fun i _ ↦
    (z i).finite_toSet).subset ?_
  rintro x ⟨i, hi, y, hy, he⟩
  exact mem_iUnion₂.mpr ⟨y, he, mem_iUnion₂.mpr ⟨i, hd.le_of_mem hy, hi⟩⟩

/-- Transfer all witnesses represented by shifts from the same z. For each relation
and each old set the controlling reservoir may be different. -/
public theorem Meets.transfer (h : Meets G W) {z d : ℕ → Finset ℕ} (hz : IsBlock z)
    (hzw : z ∈ W) (hd : IsBlock d) (Rs : Set (Set (ℕ × ℕ))) (A : Set (Set ℕ))
    (hr : ∀ R ∈ Rs, locallyFinite R)
    (ha : ∀ R ∈ Rs, ∀ a ∈ A, ∃ w ∈ W, (shadow (shift z d R) (tot w) \ a).Finite) :
    ∃ v, IsBlock v ∧ Below v d ∧ ∀ R ∈ Rs, ∀ a ∈ A, (shadow R (tot v) \ a).Finite := by
  classical
  let J := {i | ∀ m ∈ z i, m ∈ real G}
  have hi : J.Infinite := by
    intro hfin
    obtain ⟨s, hs⟩ := whole h hzw
    apply h.infinite
    refine (s.finite_toSet.union (hfin.biUnion fun i _ ↦ (z i).finite_toSet)).subset ?_
    intro n hn
    by_cases hm : n ∈ s
    · exact .inl hm
    obtain ⟨i, hin, hi⟩ := hs n hn hm
    exact .inr (mem_iUnion₂.mpr ⟨i, hi, hin⟩)
  let f := Nat.nth (· ∈ J)
  refine ⟨_, hd.subseq (Nat.nth_strictMono hi), below_of_subseq _, fun R hR a hA ↦ ?_⟩
  obtain ⟨w, hw, hw'⟩ := ha R hR a hA
  have hf := shadow_finite (shift_finite hz hd (hr _ hR)) (h.diag hw)
  refine (hw'.union hf).subset ?_
  rintro n ⟨⟨x, ⟨i, hi'⟩, hxn⟩, hna⟩
  obtain ⟨y, hy⟩ := hz.nonempty (f i)
  have hys : (y, n) ∈ shift z d R := ⟨f i, hy, x, hi', hxn⟩
  by_cases hyw : y ∈ tot w
  · exact .inl ⟨⟨y, hyw, hys⟩, hna⟩
  have hfJ : f i ∈ J := Nat.nth_mem_of_infinite hi _
  exact .inr ⟨y, ⟨hfJ _ hy, hyw⟩, hys⟩

end Matet

/-- Long gaps used at the ordinary stages between the distinguished cuts. -/
public def gapSet (s m : ℕ → ℕ) : Set ℕ :=
  ⋃ i, Ico (s (m i + 1)) (s (m (i + 1)))

/-- Each distinguished cut leaves a full interval out of the new set. -/
public theorem misses {s m : ℕ → ℕ} (hs : StrictMono s) (hm : StrictMono m) (k : ℕ) :
    ∃ i ≥ k, Disjoint (gapSet s m) (Ico (s i) (s (i + 1))) := by
  refine ⟨m k, hm.le_apply, disjoint_left.mpr fun n hn hx ↦ ?_⟩
  obtain ⟨i, hi, hi'⟩ := mem_iUnion.mp hn
  rcases lt_or_ge i k with h | h
  · exact hi'.not_ge ((hs.monotone (hm.monotone h)).trans hx.1)
  exact hx.2.not_ge ((hs.monotone (Nat.succ_le_succ (hm.monotone h))).trans hi)

private theorem upper (s : ℕ → ℕ) {z : ℕ → Finset ℕ} (hz : IsBlock z)
    (R : ℕ → Set (ℕ × ℕ)) (hr : ∀ i, locallyFinite (R i)) (n : ℕ) :
    ∃ j ≥ n, ∃ k, ∀ i ≤ n, ∀ y ∈ shadow (R i) (z j), s (n + 1) ≤ y ∧ y ≤ k := by
  have h₀ := (finite_Iic n).biUnion fun i _ ↦
    (finite_Iio (s (n + 1))).biUnion fun x _ ↦ (hr i).2 x
  obtain ⟨l, hl⟩ := h₀.bddAbove
  let j := max n (l + 1)
  have h₁ := (finite_Iic n).biUnion fun i _ ↦ Matet.shadow_finite (hr i) (z j).finite_toSet
  obtain ⟨k, hk⟩ := h₁.bddAbove
  refine ⟨j, le_max_left _ _, k, fun i hi y hy ↦ ⟨?_, hk (mem_iUnion₂.mpr ⟨i, hi, hy⟩)⟩⟩
  by_contra! h
  obtain ⟨x, hx, hxy⟩ := hy
  have hx' := hl (mem_iUnion₂.mpr ⟨i, hi, mem_iUnion₂.mpr ⟨y, h, hxy⟩⟩)
  exact (Nat.not_succ_le_self l) (((le_max_right _ _).trans (hz.le_of_mem hx)).trans hx')

/-- The ordinary successor step. A single old bound suffices for each old sequence
of blocks and countable family of relations. The chosen subsequence keeps all
previous almost inclusions and acquires the one for the new gap set. -/
public theorem ordinary {s : ℕ → ℕ} (hs : StrictMono s) {z : ℕ → Finset ℕ} (hz : IsBlock z)
    (R : ℕ → Set (ℕ × ℕ)) (hr : ∀ i, locallyFinite (R i)) :
    ∃ f : ℕ → ℕ, ∀ m : ℕ → ℕ, StrictMono m → {i | f (m i) < m (i + 1)}.Infinite →
      ∃ v, IsBlock v ∧ Below v z ∧ tot v ⊆ tot z ∧
        ∀ i, (shadow (R i) (tot v) \ gapSet s m).Finite := by
  classical
  choose j hj f hf using upper s hz R hr
  refine ⟨f, fun m hm h ↦ ?_⟩
  let T := {a : ℕ | ∃ i, f (m i) < m (i + 1) ∧ a = j (m i)}
  have ht : T.Infinite := by
    refine infinite_of_forall_exists_gt fun k ↦ ?_
    obtain ⟨i, hi, hik⟩ := h.exists_gt k
    exact ⟨j (m i), ⟨i, hi, rfl⟩, hik.trans_le (hm.le_apply.trans (hj _))⟩
  let e := Nat.nth (· ∈ T)
  have he : StrictMono e := Nat.nth_strictMono ht
  have heT (n) : e n ∈ T := Nat.nth_mem_of_infinite ht n
  let v (n) := z (e n)
  refine ⟨v, hz.subseq he, below_of_subseq _, ?_, fun i ↦ ?_⟩
  · rintro x ⟨n, hn⟩
    exact ⟨e n, hn⟩
  have hfin := (finite_Iio i).biUnion fun a _ ↦
    Matet.shadow_finite (hr i) (z (j a)).finite_toSet
  refine hfin.subset ?_
  rintro y ⟨⟨x, ⟨n, hn⟩, hxy⟩, hny⟩
  obtain ⟨l, hl, hel⟩ := heT n
  have hy : y ∈ shadow (R i) (z (j (m l))) := ⟨x, hel ▸ hn, hxy⟩
  rcases lt_or_ge (m l) i with hi | hi
  · exact mem_iUnion₂.mpr ⟨m l, hi, hy⟩
  obtain ⟨h₁, h₂⟩ := hf _ _ hi y hy
  exact (hny (mem_iUnion.mpr ⟨l, h₁, (h₂.trans_lt hl).trans_le hs.le_apply⟩)).elim

/-- In particular the new set meets every old infinite set infinitely often. -/
public theorem ordinary_meets {s : ℕ → ℕ} (hs : StrictMono s) {B : Set ℕ} (hb : B.Infinite) :
    ∃ f : ℕ → ℕ, ∀ m : ℕ → ℕ, StrictMono m → {i | f (m i) < m (i + 1)}.Infinite →
      (B ∩ gapSet s m).Infinite := by
  choose f hf h using fun n ↦ hb.exists_gt (s (n + 1))
  refine ⟨f, fun m hm hg ↦ infinite_of_forall_exists_gt fun k ↦ ?_⟩
  obtain ⟨i, hi, hik⟩ := hg.exists_gt k
  exact ⟨f (m i), ⟨hf _, mem_iUnion.mpr ⟨i, (h _).le, lt_of_lt_of_le hi hs.le_apply⟩⟩,
    hik.trans_le (hm.le_apply.trans ((Nat.le_succ _).trans (hs.le_apply.trans (h _).le)))⟩

/-- At a limit of countable cofinality take a common lower bound. Earlier
requirements need only be met once on the descending sequence. -/
public theorem countable_limit (z : ℕ → ℕ → Finset ℕ) (hz : ∀ n, IsBlock (z n))
    (hd : ∀ n, Below (z (n + 1)) (z n)) :
    ∃ w, IsBlock w ∧ (∀ n, Below w (z n)) ∧
      ∀ R, locallyFinite R → ∀ a : Set ℕ, (∃ n, (shadow R (tot (z n)) \ a).Finite) →
        (shadow R (tot w) \ a).Finite := by
  have chain (i j : ℕ) (h : i ≤ j) : Below (z j) (z i) := by
    induction j, h using Nat.le_induction with
    | base => exact .refl _
    | succ j _ ih => exact (hd _).trans (hz _) (hz _) ih
  obtain ⟨w, hw, he⟩ := exists_below z hz fun i j ↦
    (le_total j i).imp (chain _ _) (chain _ _)
  refine ⟨w, hw, he, fun R hr a h ↦ ?_⟩
  obtain ⟨n, hn⟩ := h
  obtain ⟨k, hk⟩ := eventually_atTop.mp ((he n).tot hw)
  refine (hn.union (Matet.shadow_finite hr (finite_Iio k))).subset ?_
  rintro y ⟨⟨x, hx, hxy⟩, hy⟩
  rcases lt_or_ge x k with h | h
  · exact .inr ⟨x, h, hxy⟩
  exact .inl ⟨⟨x, hk x h hx, hxy⟩, hy⟩

/-- A single restricted order preserving the P-point E and equipped to deal
with both traces U and V. -/
public theorem special (hc : CHProp) {E U V : Ultrafilter ℕ} (he : IsPPointUltrafilter E)
    (hu : IsFreeUltrafilter U) (hv : IsFreeUltrafilter V) :
    ∃ L, Stable L ∧
      (∀ b : Set ℕ, b.Infinite → ∃ z, IsBlock z ∧ fu z ∈ L ∧
        shadow (blocks b) (tot z) ∉ U ∧ shadow (blocks b) (tot z) ∉ V) ∧
      ∀ D : Matet.Decisions L, ∀ p : Matet L, ∃ q, Matet.Ext q p ∧ ∃ X ∈ E, ∃ b,
        ∀ r, Matet.Ext r q → ∀ n ∈ X, ∀ d, D.yes r n d → d = b := by
  classical
  obtain ⟨T⟩ := reservoirs_of_ch hc {E, U, V} (by
    simp only [Finset.mem_insert, Finset.mem_singleton]
    rintro _ (rfl | rfl | rfl)
    exacts [he.1, hu, hv])
  obtain ⟨L, hL, -, h⟩ := T.exists_stable
  have ha : Avoids L E := by
    intro R hr
    obtain ⟨z, hz, hm, he⟩ := h R hr
    exact ⟨z, hz, hm, he E (by simp)⟩
  refine ⟨L, hL, fun b hb ↦ ?_, Matet.preserve he hL ha⟩
  obtain ⟨z, hz, hm, hd⟩ := h _ (blocks_finite hb)
  exact ⟨z, hz, hm, hd U (by simp), hd V (by simp)⟩

/-- The joint reduction to supports in a sequence of restricted Matet extensions.
The sets W i list the old reservoirs relevant to the two requirements. -/
public theorem matet_stages {I : Type} [LinearOrder I] [Nonempty I]
    {B : Set (Set ℕ)} (hb : IsReapingFamily B) (hsmall : #B < Order.cof I)
    (L : I → Ultrafilter (Finset ℕ)) (G : ∀ i, Set (Matet (L i)))
    (W : I → Set (ℕ → Finset ℕ)) (hm : ∀ i, Matet.Meets (G i) (W i))
    (hp : ∀ U V : Ultrafilter ℕ, IsFreeUltrafilter U → IsFreeUltrafilter V → ∃ i,
      ∀ b ∈ B, ∃ z ∈ W i, shadow (blocks b) (tot z) ∉ U ∧ shadow (blocks b) (tot z) ∉ V)
    (hg : ∀ s : ℕ → ℕ, StrictMono s → ∃ m : ℕ → ℕ, StrictMono m ∧
      ∀ᶠ j in atTop, ∃ z ∈ W j, (tot z \ gapSet s m).Finite) :
    ¬ NearCoherenceOfFiltersImpliesFilterDichotomy ∧
    ¬ NearCoherenceOfFiltersImpliesUltrafilterLessThanGroupwiseDensity := by
  let S : Stages I := ⟨fun i ↦ tot '' W i, fun i ↦ Matet.real (G i),
    fun i ↦ (hm i).infinite, by rintro i _ ⟨z, hz, rfl⟩; exact (hm i).diag hz⟩
  have hsep : S.separates B := by
    apply S.separates_of_shadows hb
    intro U V hu hv
    obtain ⟨i, hi⟩ := hp U V hu hv
    refine ⟨i, fun b hbb ↦ ?_⟩
    obtain ⟨z, hz, he⟩ := hi b hbb
    exact ⟨_, mem_image_of_mem _ hz, he⟩
  have hgap : S.gaps := by
    intro s hs
    obtain ⟨m, hms, hj⟩ := hg s hs
    refine ⟨gapSet s m, misses hs hms, ?_⟩
    filter_upwards [hj] with i hi
    obtain ⟨z, hz, he⟩ := hi
    exact ⟨_, mem_image_of_mem _ hz, he⟩
  exact ⟨of_stages S hb hsmall hsep hgap, TbeOp0942.of_stages S hb hsmall hsep hgap⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0723


namespace TopologyByExample.OpenProblems.Resolved.TbeOp0723

open BlockSequences

/-- Along an increasing sequence, the intervals prescribed by f eventually
lie in A. -/
public def Covers (f m : ℕ → ℕ) (A : Set ℕ) : Prop :=
  ∀ᶠ n in atTop, Icc (m n) (f (m n)) ⊆ A

/-- Inserting a later sequence preserves the old interval requirements. -/
public theorem Covers.comp {f m p : ℕ → ℕ} {A : Set ℕ} (h : Covers f m A)
    (hp : StrictMono p) : Covers f (m ∘ p) A :=
  hp.tendsto_atTop.eventually h

/-- A later task for the composed bound suffices to extend an earlier task. -/
public theorem Covers.extend {f m p : ℕ → ℕ} {A : Set ℕ} (h : Covers (f ∘ m) p A)
    (hm : StrictMono m) : Covers f (m ∘ p) A := by
  filter_upwards [h] with n hn
  exact fun x hx ↦ hn ⟨hm.le_apply.trans hx.1, hx.2⟩

/-- An ordinary successor preserves each old interval task provided the
new gaps beat the corresponding ground function infinitely often. -/
public theorem Covers.gap (f m : ℕ → ℕ) (hm : StrictMono m)
    (s : ℕ → ℕ) (hs : StrictMono s) :
    ∃ g : ℕ → ℕ, ∀ r : ℕ → ℕ, StrictMono r → {i | g (r i) < r (i+1)}.Infinite →
      ∃ p : ℕ → ℕ, StrictMono p ∧ Covers f (m ∘ p) (gapSet s r) := by
  refine ⟨fun n ↦ f (m (s (n+1))), fun r hr hi ↦ ?_⟩
  let q := Nat.nth (· ∈ {i | f (m (s (r i + 1))) < r (i + 1)})
  refine ⟨fun n ↦ s (r (q n) + 1), fun _ _ h ↦ hs (Nat.succ_lt_succ
    (hr (Nat.nth_strictMono hi h))), .of_forall fun n x hx ↦ ?_⟩
  have hn : f (m (s (r (q n) + 1))) < r (q n + 1) := Nat.nth_mem_of_infinite hi n
  exact mem_iUnion.mpr ⟨q n, hm.le_apply.trans hx.1, hx.2.trans_lt (hn.trans_le hs.le_apply)⟩

/-- At countable limits a diagonal range suffices to meet all old requirements. -/
public theorem Covers.limit (f : ℕ → ℕ) (m : ℕ → ℕ → ℕ) (hm : ∀ i, StrictMono (m i))
    (hd : ∀ i, range (m (i + 1)) ⊆ range (m i)) :
    ∃ p : ℕ → ℕ, StrictMono p ∧ ∀ A : Set ℕ, (∃ i, Covers f (m i) A) → Covers f p A := by
  have aux (i j : ℕ) (h : i ≤ j) : range (m j) ⊆ range (m i) := by
    induction j, h using Nat.le_induction with
    | base => exact Subset.rfl
    | succ j _ ih => exact (hd j).trans ih
  obtain ⟨X, hx, hs⟩ := TowerRecursion.exists_pseudointersection (fun i ↦ range (m i))
    (fun i ↦ infinite_range_of_injective (hm i).injective) fun i j ↦ by
      rcases le_total i j with h | h
      · exact .inr (finite_empty.subset (sdiff_eq_empty.mpr (aux i j h)).subset)
      exact .inl (finite_empty.subset (sdiff_eq_empty.mpr (aux j i h)).subset)
  let p := Nat.nth (· ∈ X)
  have hp : StrictMono p := Nat.nth_strictMono hx
  refine ⟨p, hp, fun A hA ↦ ?_⟩
  obtain ⟨i, hi⟩ := hA
  obtain ⟨k, hk⟩ := eventually_atTop.mp hi
  obtain ⟨b, hb⟩ := (hs i).bddAbove
  filter_upwards [eventually_gt_atTop b, eventually_ge_atTop (m i k)] with n hn hn'
  have h : p n ∈ range (m i) :=
    by_contra fun h ↦ (hn.trans_le hp.le_apply).not_ge
      (hb ⟨Nat.nth_mem_of_infinite hx n, h⟩)
  obtain ⟨j, hj⟩ := h
  change Icc (p n) (f (p n)) ⊆ A
  rw [← hj]
  exact hk j ((hm i).le_iff_le.mp (hn'.trans (hp.le_apply.trans hj.ge)))

/-- The task for f uses an increasing change of index p. -/
public structure IntervalTask where
  /-- Prescribed right endpoints. -/
  f : ℕ → ℕ
  /-- Change of index. -/
  p : ℕ → ℕ
  /-- The index grows strictly. -/
  inc : StrictMono p

namespace IntervalTask

/-- A trivial task used to impose plain almost inclusion on the reservoir. -/
public def unit : IntervalTask := ⟨id, id, strictMono_id⟩

/-- The largest right endpoint of the intervals indexed by one block. -/
public def bound (t : IntervalTask) (z : ℕ → Finset ℕ) (n : ℕ) :=
  (z n).sup (t.f ∘ t.p)

/-- All sufficiently late points in the support respect the given task. -/
public def On (t : IntervalTask) (z : ℕ → Finset ℕ) (A : Set ℕ) :=
  ∀ᶠ x in atTop, x ∈ tot z → Icc (t.p x) (t.f (t.p x)) ⊆ A

/-- The prescribed interval lies in some interval of m with bound g. -/
public def good (t : IntervalTask) (m g : ℕ → ℕ) : Set ℕ :=
  {x | ∃ i, m i ≤ t.p x ∧ t.f (t.p x) ≤ g (m i)}

private theorem down {t : IntervalTask} {z v : ℕ → Finset ℕ} {A : Set ℕ}
    (h : t.On z A) (hv : IsBlock v) (hl : Below v z) : t.On v A := by
  filter_upwards [h, hl.tot hv] with x hx he
  exact fun h ↦ hx (he h)

private theorem on_of_good {t : IntervalTask} {z : ℕ → Finset ℕ} {A : Set ℕ}
    {m g : ℕ → ℕ} (h : Covers g m A)
    (hg : ∀ᶠ x in atTop, x ∈ tot z → x ∈ t.good m g) : t.On z A := by
  obtain ⟨k, hk⟩ := eventually_atTop.mp h
  let b := (Finset.range k).sup (g ∘ m)
  filter_upwards [hg, eventually_gt_atTop b] with x hx hbx hxz
  obtain ⟨i, hi, hi'⟩ := hx hxz
  intro y hy
  have hy' : y ≤ g (m i) := hy.2.trans hi'
  have hki : k ≤ i := by
    by_contra! he
    exact hbx.not_ge ((t.inc.le_apply.trans (hy.1.trans hy')).trans
      (Finset.le_sup (f := g ∘ m) (Finset.mem_range.mpr he)))
  exact hk i hki ⟨hi.trans hy.1, hy'⟩

end IntervalTask

private abbrev Seq := ℕ → Finset ℕ

/-- A common lower reservoir whose support also respects the interval bounds. -/
public def Fits (Z : Set (ℕ → Finset ℕ)) (T : Set IntervalTask) (m g : ℕ → ℕ)
    (v : ℕ → Finset ℕ) : Prop :=
  IsBlock v ∧ (∀ z ∈ Z, Below v z) ∧
    ∀ t ∈ T, ∀ᶠ x in atTop, x ∈ tot v → x ∈ t.good m g

private theorem lower_finite (Z : Set Seq) (hz : ∀ z ∈ Z, IsBlock z)
    (hc : ∀ z ∈ Z, ∀ w ∈ Z, Below z w ∨ Below w z) (e : ℕ → Z) (n : ℕ) :
    ∃ z ∈ Z, ∀ i ≤ n, Below z (e i) := by
  induction n with
  | zero => exact ⟨_, (e 0).property, fun i hi ↦ by obtain rfl := Nat.le_zero.mp hi; exact .refl _⟩
  | succ n ih =>
    obtain ⟨v, hv, h⟩ := ih
    rcases hc v hv _ (e (n+1)).property with h' | h'
    · refine ⟨v, hv, fun i hi ↦ ?_⟩
      rcases Nat.le_succ_iff.mp hi with hi | rfl
      · exact h i hi
      exact h'
    refine ⟨_, (e (n+1)).property, fun i hi ↦ ?_⟩
    rcases Nat.le_succ_iff.mp hi with hi | rfl
    · exact h'.trans (hz _ hv) (hz _ (e _).property) (h i hi)
    exact .refl _

private theorem exists_fits {Z : Set Seq} {T : Set IntervalTask} {g m : ℕ → ℕ}
    (hzc : Z.Countable) (htc : T.Countable) (hzn : Z.Nonempty) (htn : T.Nonempty)
    (hz : ∀ z ∈ Z, IsBlock z) (hc : ∀ z ∈ Z, ∀ w ∈ Z, Below z w ∨ Below w z)
    (hm : StrictMono m)
    (hg : ∀ z ∈ Z, ∀ t ∈ T, ∀ᶠ i in atTop, t.bound z i ≤ g i) :
    ∃ v, Fits Z T m g v := by
  have : Countable Z := hzc.to_subtype
  have : Countable T := htc.to_subtype
  have : Nonempty Z := hzn.to_subtype
  have : Nonempty T := htn.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat Z
  obtain ⟨u, hu⟩ := exists_surjective_nat T
  have step (n N : ℕ) : ∃ s : Finset ℕ, s.Nonempty ∧ (∀ x ∈ s, N < x) ∧
      (∀ i ≤ n, ∃ d : Finset ℕ, s = d.biUnion (e i).val) ∧
      ∀ i ≤ n, ∀ x ∈ s, x ∈ (u i).val.good m g := by
    obtain ⟨z, hzz, hlow⟩ := lower_finite Z hz hc e n
    have slow : ∀ᶠ k in atTop, ∀ i ∈ Iic n, ∃ d : Finset ℕ, z k = d.biUnion (e i).val :=
      (eventually_all_finite (finite_Iic n)).mpr fun i hi ↦ hlow i hi
    have fast : ∀ᶠ k in atTop, ∀ i ∈ Iic n, (u i).val.bound z k ≤ g k :=
      (eventually_all_finite (finite_Iic n)).mpr fun i _ ↦ hg z hzz _ (u i).property
    obtain ⟨k, ⟨h₀, h₁⟩, h₂⟩ := ((hm.tendsto_atTop.eventually (slow.and fast)).and
      (eventually_gt_atTop N)).exists
    have hb := hz z hzz
    exact ⟨_, hb.nonempty (m k), fun x hx ↦ h₂.trans_le (hm.le_apply.trans (hb.le_of_mem hx)),
      h₀, fun i hi x hx ↦ ⟨k, (hb.le_of_mem hx).trans (u i).val.inc.le_apply,
        (Finset.le_sup (f := (u i).val.f ∘ (u i).val.p) hx).trans (h₁ i hi)⟩⟩
  choose s hn hN hbelow hgood using step
  let N : ℕ → ℕ := Nat.rec 0 fun n M ↦ (s n M).sup id + 1
  let v n := s n (N n)
  have hv : IsBlock v := isBlock_of_bounds N (fun _ ↦ hn _ _) fun n x hx ↦
    ⟨hN _ _ _ hx, Nat.lt_succ_of_le (Finset.le_sup (f := id) hx)⟩
  refine ⟨v, hv, fun z hzz ↦ ?_, fun t htt ↦ ?_⟩
  · obtain ⟨i, hi⟩ := he ⟨z, hzz⟩
    filter_upwards [eventually_ge_atTop i] with j hj
    simpa only [hi] using hbelow j (N j) i hj
  obtain ⟨i, hi⟩ := hu ⟨t, htt⟩
  filter_upwards [eventually_ge_atTop (lo v i)] with x hx hxt
  obtain ⟨j, hj⟩ := hxt
  have hij := le_of_not_gt fun h ↦ (hv.lt_lo (k := i) h hj).not_ge hx
  simpa only [hi] using hgood j (N j) i hij x hj

/-- A filtration by intermediate extensions at a limit of cofinality ω₁.
The fields express locality of the block operations and a countable covering
consequence for functions present at a single stage. The levels of functions
and blocks refer to the first models containing them. -/
public structure Filtration where
  /-- The sets added between model i and the next model. -/
  A : OmegaOne → Set (Set ℕ)
  /-- Stage of appearance of a function. -/
  level : (ℕ → ℕ) → OmegaOne
  /-- Stage of appearance of a block sequence. -/
  stage : (ℕ → Finset ℕ) → OmegaOne
  /-- The identity is present from the start. -/
  identity : ∀ i, level id ≤ i
  /-- The singleton blocks are present from the start. -/
  single : ∀ i, stage (fun n ↦ {n}) ≤ i
  /-- The maximum over a block is available from its parameters. -/
  maximum : ∀ i z t, stage z ≤ i → level t.f ≤ i → level t.p ≤ i →
    level (IntervalTask.bound t z) ≤ i
  /-- Every countable collection of old functions has an old eventual bound. -/
  bounded : ∀ i (D : Set (ℕ → ℕ)), D.Countable → (∀ f ∈ D, level f ≤ i) →
    ∃ g, level g ≤ i ∧ ∀ f ∈ D, ∀ᶠ n in atTop, f n ≤ g n
  /-- Once the countable history is coded, block choices for additional m and
  g can be made in any model containing those two reals. -/
  choose : ∀ Z T, Z.Countable → T.Countable → ∀ᶠ i in atTop, ∀ m g,
    level m ≤ i → level g ≤ i → (∃ v, Fits Z T m g v) →
    ∃ v, Fits Z T m g v ∧ stage v ≤ i
  /-- Finite-union refinement is local once the coloring is available. -/
  color : ∀ B, ∀ᶠ i in atTop, ∀ z, IsBlock z → stage z ≤ i →
    ∃ v, IsBlock v ∧ stage v ≤ i ∧ Below v z ∧ (fu v ⊆ B ∨ fu v ⊆ Bᶜ)
  /-- Two refinements with disjoint images are available locally. -/
  split : ∀ R, locallyFinite R → ∀ᶠ i in atTop, ∀ z, IsBlock z → stage z ≤ i →
    ∃ v w, IsBlock v ∧ IsBlock w ∧ stage v ≤ i ∧ stage w ≤ i ∧ Below v z ∧ Below w z ∧
      Disjoint (shadow R (tot v)) (shadow R (tot w))

namespace Filtration

variable (M : Filtration)

/-- The induction hypothesis on intervals, with upper limit any earlier model. -/
public def Intervals : Prop :=
  ∀ f γ, M.level f ≤ γ → ∃ p, StrictMono p ∧ M.level p ≤ γ ∧
    ∀ a, M.level f ≤ a → a < γ → ∀ A ∈ M.A a, Covers f p A

private def Thins (F : Finset (Ultrafilter ℕ)) (R : Set (ℕ × ℕ)) (γ : OmegaOne) :=
  ∀ z, IsBlock z → M.stage z ≤ γ → ∃ v, IsBlock v ∧ M.stage v ≤ γ ∧ Below v z ∧
    (locallyFinite R → ∀ U ∈ F, shadow R (tot v) ∉ U)

private theorem thins (F : Finset (Ultrafilter ℕ)) (hf : ∀ U ∈ F, IsFreeUltrafilter U)
    (R : Set (ℕ × ℕ)) : ∀ᶠ γ in atTop, M.Thins F R γ := by
  classical
  by_cases hr : locallyFinite R
  · induction F using Finset.induction_on with
    | empty =>
      exact .of_forall fun _ z hz h ↦ ⟨_, hz, h, .refl z, by simp⟩
    | @insert U F _ ih =>
      filter_upwards [M.split R hr, ih fun V h ↦ hf V (Finset.mem_insert_of_mem h)]
        with γ hs hi z hz h
      obtain ⟨y, hy, hγ, hyz, ha⟩ := hi z hz h
      obtain ⟨v, w, hv, hw, hvγ, hwγ, hvy, hwy, hd⟩ := hs y hy hγ
      have ex : ∃ t, IsBlock t ∧ M.stage t ≤ γ ∧ Below t y ∧ shadow R (tot t) ∉ U := by
        by_cases hh : shadow R (tot v) ∈ U
        · refine ⟨w, hw, hwγ, hwy, fun hn ↦ ?_⟩
          obtain ⟨n, hv', hw'⟩ := U.nonempty_of_mem (inter_mem hh hn)
          exact disjoint_left.mp hd hv' hw'
        exact ⟨v, hv, hvγ, hvy, hh⟩
      obtain ⟨t, ht, htγ, hty, hu⟩ := ex
      refine ⟨t, ht, htγ, hty.trans hy ht hyz, fun _ V hV ↦ ?_⟩
      rcases Finset.mem_insert.mp hV with rfl | hv'
      · exact hu
      exact avoid_down ht hty (hf V hV) hr (ha hr V hv')
  exact .of_forall fun _ z hz h ↦ ⟨_, hz, h, .refl z, fun h' ↦ (hr h').elim⟩

private structure Record where
  γ : OmegaOne
  z : Seq
  t : IntervalTask

private instance : Nonempty Record := ⟨⟨Classical.arbitrary _, fun n ↦ {n}, .unit⟩⟩

private def old {i : OmegaOne} (p : Iio i → Record) :=
  insert IntervalTask.unit (range fun k ↦ (p k).t)

private def previous {i : OmegaOne} (p : Iio i → Record) :=
  insert (fun n ↦ ({n} : Finset ℕ)) (range fun k ↦ (p k).z)

private structure Step (F : Finset (Ultrafilter ℕ)) (e : OmegaOne → (ℕ → ℕ) × Task)
    (i : OmegaOne) (prev : Iio i → Record) (r : Record) : Prop where
  grows : i < r.γ
  increases : ∀ k, (prev k).γ ≤ r.γ
  block : IsBlock r.z
  ready : M.stage r.z ≤ r.γ
  lower : ∀ k, Below r.z (prev k).z
  task : r.t.f = (e i).1
  first : M.level r.t.f ≤ r.γ
  second : M.level r.t.p ≤ r.γ
  hom : fu r.z ⊆ (e i).2.2 ∨ fu r.z ⊆ (e i).2.2ᶜ
  avoid : locallyFinite (e i).2.1 → ∀ U ∈ F, shadow (e i).2.1 (tot r.z) ∉ U
  holds : ∀ t ∈ insert r.t (old prev), ∀ a, M.level t.f ≤ a → a < r.γ →
    ∀ A ∈ M.A a, t.On r.z A

private theorem advance (hi : M.Intervals) (F : Finset (Ultrafilter ℕ))
    (hf : ∀ U ∈ F, IsFreeUltrafilter U) (e : OmegaOne → (ℕ → ℕ) × Task)
    (i : OmegaOne) (prev : Iio i → Record)
    (hp : ∀ k : Iio i, M.Step F e k.val
      (fun j ↦ prev ⟨j.val, lt_trans (show j.val < k.val from j.property) k.property⟩)
      (prev k)) : ∃ r, M.Step F e i prev r := by
  classical
  have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
  let Z := previous prev
  let T := old prev
  have hZ : Z.Countable := (countable_range _).insert _
  have hT : T.Countable := (countable_range _).insert _
  have hb : ∀ z ∈ Z, IsBlock z := by
    rintro _ (rfl | ⟨k, rfl⟩)
    · exact ⟨fun _ ↦ Finset.singleton_nonempty _, by simp⟩
    exact (hp k).block
  have bot (z : Seq) : Below z (fun n ↦ {n}) :=
    .of_forall fun n ↦ ⟨z n, by ext; simp⟩
  have hc : ∀ z ∈ Z, ∀ w ∈ Z, Below z w ∨ Below w z := by
    rintro _ (rfl | ⟨j, rfl⟩) w hw
    · exact .inr (bot _)
    rcases hw with rfl | ⟨k, rfl⟩
    · exact .inl (bot _)
    rcases lt_trichotomy j.val k.val with h | h | h
    · exact .inr ((hp k).lower ⟨j.val, h⟩)
    · rw [Subtype.ext h]
      exact .inl (.refl _)
    exact .inl ((hp j).lower ⟨k.val, h⟩)
  let D := {a | ∀ j, (prev j).γ ≤ a}
  obtain ⟨b, hbb⟩ := OmegaOne.bddAbove_of_countable (countable_range fun j ↦ (prev j).γ)
  have hD : D.Nonempty := ⟨b, fun j ↦ hbb (mem_range_self j)⟩
  let δ := wellFounded_lt.min D hD
  have hδ : ∀ j, (prev j).γ ≤ δ := wellFounded_lt.min_mem D hD
  let B : Set (ℕ → ℕ) := (fun p : IntervalTask × Seq ↦ p.1.bound p.2) '' (T ×ˢ Z)
  have hB : B.Countable := (hT.prod hZ).image _
  have hbo : ∀ f ∈ B, M.level f ≤ δ := by
    rintro _ ⟨⟨t,z⟩, ⟨ht, hz⟩, rfl⟩
    refine M.maximum _ _ _ ?_ ?_ ?_
    · rcases hz with rfl | ⟨k, rfl⟩
      · exact M.single _
      exact (hp k).ready.trans (hδ k)
    · rcases ht with rfl | ⟨k, rfl⟩
      · exact M.identity _
      exact (hp k).first.trans (hδ k)
    rcases ht with rfl | ⟨k, rfl⟩
    · exact M.identity _
    exact (hp k).second.trans (hδ k)
  obtain ⟨g, hgδ, hg⟩ := M.bounded δ B hB hbo
  obtain ⟨γ, ⟨⟨⟨⟨⟨hc', hcol⟩, hth⟩, hiγ⟩, hδγ⟩, hfγ⟩⟩ :=
    ((((((M.choose Z T hZ hT).and (M.color (e i).2.2)).and (M.thins F hf (e i).2.1)).and
      (eventually_gt_atTop i)).and (eventually_ge_atTop δ)).and
      (eventually_ge_atTop (M.level (e i).1))).exists
  obtain ⟨m, hm, hmγ, hmA⟩ := hi g γ (hgδ.trans hδγ)
  obtain ⟨p, hpm, hpγ, hpA⟩ := hi _ γ hfγ
  have ex := exists_fits hZ hT (insert_nonempty _ _) (insert_nonempty _ _) hb hc hm
    (g := g) fun z hz t ht ↦ hg _ ⟨⟨t,z⟩, ⟨ht,hz⟩, rfl⟩
  obtain ⟨v, ⟨hv, hl, hg'⟩, hvγ⟩ := hc' m g hmγ (hgδ.trans hδγ) ex
  obtain ⟨w, hw, hwγ, hwv, ha⟩ := hth v hv hvγ
  obtain ⟨y, hy, hyγ, hyw, hyh⟩ := hcol w hw hwγ
  have hyv := hyw.trans hw hy hwv
  have low (j) : Below y (prev j).z :=
    hyv.trans hv hy (hl _ (.inr (mem_range_self j)))
  refine ⟨⟨γ,y,⟨(e i).1, p, hpm⟩⟩, hiγ, fun j ↦ (hδ j).trans hδγ, hy, hyγ, low, rfl,
    hfγ, hpγ, hyh, fun hr U hu ↦ avoid_down hy hyw (hf U hu) hr (ha hr U hu), ?_⟩
  intro t ht a hfa haγ A hA
  rcases ht with rfl | ht
  · filter_upwards [hpA a hfa haγ A hA] with x hx _
    exact hx
  rcases le_or_gt δ a with h | h
  · exact IntervalTask.down (IntervalTask.on_of_good
      (hmA a (hgδ.trans h) haγ A hA) (hg' _ ht)) hy hyv
  have he : ∃ j, a < (prev j).γ := by
    by_contra! hh
    exact wellFounded_lt.not_lt_min D hh h
  obtain ⟨j, hj⟩ := he
  rcases ht with rfl | ⟨k, rfl⟩
  · exact IntervalTask.down ((hp j).holds _ (.inr (.inl rfl)) a hfa hj A hA) hy (low j)
  rcases lt_or_ge k.val j.val with hkj | hkj
  · exact IntervalTask.down ((hp j).holds _ (.inr (.inr ⟨⟨k.val,hkj⟩, rfl⟩)) a hfa hj A hA)
      hy (low j)
  have hak : a < (prev k).γ := by
    rcases hkj.eq_or_lt with h' | h'
    · rwa [← Subtype.ext h']
    exact hj.trans_le ((hp k).increases ⟨j.val, h'⟩)
  exact IntervalTask.down ((hp k).holds _ (.inl rfl) a hfa hak A hA) hy (low k)


/-- Under CH, all old tasks can be assigned increasing indices. The
reservoirs respect these assignments while avoiding the prescribed traces. -/
public theorem reservoirs (hi : M.Intervals) (hc : CHProp) (F : Finset (Ultrafilter ℕ))
    (hf : ∀ U ∈ F, IsFreeUltrafilter U) :
    ∃ R : Reservoirs F,
      (∀ a, ∀ A ∈ M.A a, ∃ i, (tot (R.z i) \ A).Finite) ∧
      ∀ f, ∃ t : IntervalTask, t.f = f ∧ ∀ a, M.level f ≤ a →
        ∀ A ∈ M.A a, ∃ i, t.On (R.z i) A := by
  classical
  have hcard : #((ℕ → ℕ) × Task) ≤ #OmegaOne := by
    have hx : #(Set (ℕ × ℕ)) = 𝔠 := by simp
    have hy : #(Set (Finset ℕ)) ≤ 𝔠 := by
      rw [mk_set, ← two_power_aleph0]
      exact power_le_power_left two_ne_zero (mk_le_aleph0 (α := Finset ℕ))
    have hz : #OmegaOne = 𝔠 := by simp [OmegaOne, hc]
    rw [hz, mk_prod, lift_id, lift_id, ← power_def ℕ ℕ, mk_nat, aleph0_power_aleph0]
    apply mul_le_of_le aleph0_le_continuum le_rfl
    rw [mk_prod, lift_id, lift_id, hx]
    exact mul_le_of_le aleph0_le_continuum le_rfl hy
  obtain ⟨u⟩ := hcard
  let e := Function.invFun u
  have he : Function.Surjective e := Function.invFun_surjective u.injective
  obtain ⟨r, hr⟩ := TowerRecursion.exists_transfinite (M.Step F e) (M.advance hi F hf e)
  have hom (A : Set (Finset ℕ)) : ∃ i, fu (r i).z ⊆ A ∨ fu (r i).z ⊆ Aᶜ := by
    obtain ⟨i, h⟩ := he (id, ∅, A)
    exact ⟨i, by simpa [h] using (hr i).hom⟩
  have avoid (R : Set (ℕ × ℕ)) (hR : locallyFinite R) :
      ∃ i, ∀ U ∈ F, shadow R (tot (r i).z) ∉ U := by
    obtain ⟨i, h⟩ := he (id,R,∅)
    exact ⟨i, by simpa [h] using (hr i).avoid (by simpa [h] using hR)⟩
  refine ⟨⟨fun i ↦ (r i).z, fun i ↦ (hr i).block,
    fun i j hij ↦ (hr j).lower ⟨i,hij⟩, hom, avoid⟩, fun a A hA ↦ ?_, fun f ↦ ?_⟩
  · have ht := (hr a).holds _ (.inr (.inl rfl)) a (M.identity a) (hr a).grows A hA
    obtain ⟨k, hk⟩ := eventually_atTop.mp ht
    refine ⟨a, (finite_Iio k).subset fun x hx ↦ ?_⟩
    exact lt_of_not_ge fun h ↦ hx.2 (hk x h hx.1 (left_mem_Icc.mpr le_rfl))
  obtain ⟨i, h⟩ := he (f,∅,∅)
  have ht : (r i).t.f = f := (hr i).task.trans (by rw [h])
  refine ⟨_, ht, fun a ha A hA ↦ ?_⟩
  obtain ⟨j, hj⟩ := exists_gt (max i a)
  have hij := (le_max_left _ _).trans_lt hj
  have haj := (le_max_right _ _).trans_lt hj
  exact ⟨j, (hr j).holds _ (.inr (.inr ⟨⟨i,hij⟩, rfl⟩)) a (ht ▸ ha)
    (haj.trans (hr j).grows) A hA⟩

/-- A special stage for two traces and a single designated P-point. All
earlier interval tasks and all earlier sets are imposed on the same order. -/
public theorem specialStage (hi : M.Intervals) (hc : CHProp) {E U V : Ultrafilter ℕ}
    (he : IsPPointUltrafilter E) (hu : IsFreeUltrafilter U) (hv : IsFreeUltrafilter V) :
    ∃ L, Stable L ∧
      (∀ a, ∀ A ∈ M.A a, ∃ z, IsBlock z ∧ fu z ∈ L ∧ (tot z \ A).Finite) ∧
      (∀ f, ∃ t : IntervalTask, t.f = f ∧ ∀ a, M.level f ≤ a →
        ∀ A ∈ M.A a, ∃ z, IsBlock z ∧ fu z ∈ L ∧ t.On z A) ∧
      (∀ b : Set ℕ, b.Infinite → ∃ z, IsBlock z ∧ fu z ∈ L ∧
        shadow (blocks b) (tot z) ∉ U ∧ shadow (blocks b) (tot z) ∉ V) ∧
      ∀ D : Matet.Decisions L, ∀ p : Matet L, ∃ q, Matet.Ext q p ∧ ∃ X ∈ E, ∃ b,
        ∀ r, Matet.Ext r q → ∀ n ∈ X, ∀ d, D.yes r n d → d = b := by
  classical
  obtain ⟨R, hA, ht⟩ := M.reservoirs hi hc {E,U,V} (by
    simp only [Finset.mem_insert, Finset.mem_singleton]
    rintro _ (rfl | rfl | rfl)
    exacts [he.1, hu, hv])
  obtain ⟨L, hL, hmem, h⟩ := R.exists_stable
  have ha : Avoids L E := by
    intro T hr
    obtain ⟨z, hz, hm, he⟩ := h T hr
    exact ⟨z, hz, hm, he E (by simp)⟩
  refine ⟨L, hL, fun a A hAa ↦ ?_, fun f ↦ ?_, fun b hb ↦ ?_, Matet.preserve he hL ha⟩
  · obtain ⟨i, h'⟩ := hA a A hAa
    exact ⟨_, R.block i, hmem i, h'⟩
  · obtain ⟨t, hf, h'⟩ := ht f
    refine ⟨t, hf, fun a ha A hA ↦ ?_⟩
    obtain ⟨i, hh⟩ := h' a ha A hA
    exact ⟨_, R.block i, hmem i, hh⟩
  obtain ⟨z, hz, hm, hd⟩ := h _ (blocks_finite hb)
  exact ⟨z, hz, hm, hd U (by simp), hd V (by simp)⟩

end Filtration

/-- The generic supplies a new interval witness for every task scheduled
on the old reservoirs. The same real works simultaneously for all tasks. -/
public theorem Matet.Meets.intervals {L : Ultrafilter (Finset ℕ)}
    {G : Set (Matet L)} {W : Set (ℕ → Finset ℕ)} (h : Matet.Meets G W) :
    ∃ m : ℕ → ℕ, StrictMono m ∧ ∀ t : IntervalTask, ∀ A,
      (∃ z ∈ W, t.On z A) → Covers t.f (t.p ∘ m) A := by
  let m := Nat.nth (· ∈ Matet.real G)
  have hm : StrictMono m := Nat.nth_strictMono h.infinite
  refine ⟨m, hm, fun t A he ↦ ?_⟩
  obtain ⟨z, hz, ha⟩ := he
  obtain ⟨k, hk⟩ := (h.diag hz).bddAbove
  filter_upwards [hm.tendsto_atTop.eventually ha, eventually_gt_atTop k] with n hn hnk
  exact hn (by_contra fun hne ↦ (hnk.trans_le hm.le_apply).not_ge
    (hk ⟨Nat.nth_mem_of_infinite h.infinite n, hne⟩))

open TopologyByExample.Forcing
open TopologyByExample.Forcing.PPointLimit

/-- The limit theorem suffices when only one fixed P-point survives
each successor. Over CH the same ground set is a small reaping family. -/
public theorem iterate_one {M : CTM} {κ U : ZFSet} {S : CSIterSpec M κ}
    (hprop : CSIterAllProper M S) (hu : IsPPointIn M.carrier U) (hc : CHIn M.carrier)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K),
      IsPPointIn (M.extend _ hK).carrier (generatedPPoint (M.extend _ hK).carrier U) →
      ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        Generates ((M.extend _ hK).extend _ hH).carrier
          (generatedPPoint (M.extend _ hK).carrier U)) :
    ∀ β (hβ : β ∈ insert κ κ) (G : Set ZFSet) (hG : IsGeneric (csIterPoset M S hβ) G),
      Generates (M.extend _ hG).carrier U ∧ MillerReapingIn (M.extend _ hG).carrier := by
  have aux : ∀ β (hβ : β ∈ insert κ κ) (G : Set ZFSet) (hG : IsGeneric (csIterPoset M S hβ) G),
      Generates (M.extend _ hG).carrier U := by
    refine ProperPreservation.extension_induction (C := fun N ↦ Generates N.carrier U) hu.generates
      (fun γ hγ K hK ih H hH ↦ ?_) fun β hβ hne hl ih G hG ↦ csIter_pPoint_limit S
        hprop hu hβ hne hl (fun k hk _ hK ↦ ih k hk _ _ hK) hG
    have hp := csIter_isProper_of_shelahIH S (ZFSet.mem_insert_of_mem _ hγ)
      (csIter_shelah_extension S hprop (ZFSet.mem_insert_of_mem _ hγ))
    have hk := hu.extend hp hK ih
    exact (hk.extend (hprop γ hγ K hK) hH (hS γ hγ K hK hk H hH)).generates_of_generated
  intro β hβ G hG
  have hp := csIter_isProper_of_shelahIH S hβ (csIter_shelah_extension S hprop hβ)
  exact ⟨aux β hβ G hG, hu.reaping hc hp hG (aux β hβ G hG)⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0723

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0723

open TopologyByExample.Forcing TopologyByExample.IndependentSplitting
open TransitiveModel ProperIteration StageReflect FarRelationRows MillerReflect

universe u

/-- Read one of the two traces by fixing the other coordinate at ω. -/
public noncomputable def slice (N : Set ZFSet.{u}) [TransitiveModel N]
    (Y : ZFSet.{u}) (first : Bool) : ZFSet.{u} :=
  if first then ZFSet.sep (fun x ↦ ZFSet.pair x ZFSet.omega ∈ Y) (powersetIn N ZFSet.omega)
  else ZFSet.sep (fun x ↦ ZFSet.pair ZFSet.omega x ∈ Y) (powersetIn N ZFSet.omega)

/-- The restriction of a free ultrafilter to the old reals is an
ultrafilter in the smaller model as soon as that trace is a set there. -/
private theorem trace_ultra {N K : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel K]
    (hNK : N ⊆ K) {U W : ZFSet.{u}} (hu : IsUltrafilterIn K U)
    (hw : W ∈ N) (he : ∀ x, x ∈ W ↔ x ∈ N ∧ x ⊆ ZFSet.omega ∧ x ∈ U) :
    IsUltrafilterIn N W where
  mem := hw
  often x hx := hu.often x ((he x).mp hx).2.2
  inter x hx y hy := by
    obtain ⟨hxN, hsub, hxU⟩ := (he x).mp hx
    obtain ⟨hyN, -, hyU⟩ := (he y).mp hy
    exact (he _).mpr ⟨TransitiveModel.inter_mem hxN hyN,
      fun _ h ↦ hsub (ZFSet.mem_inter.mp h).1, hu.inter x hxU y hyU⟩
  upward x hx y hy hsub hxy := (he _).mpr ⟨hy, hsub,
    hu.upward x ((he x).mp hx).2.2 y (hNK hy) hsub hxy⟩
  ultra x hx hsub := by
    rcases hu.ultra x (hNK hx) hsub with h | h
    · exact .inl ((he _).mpr ⟨hx, hsub, h⟩)
    exact .inr ((he _).mpr ⟨sdiff_mem omega_mem hx, fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1, h⟩)

/-- Reading the two guesses at the stage itself, using only its poset and
the ground bookkeeping parameters. -/
public noncomputable def traceGuess {M : CTM.{u}} (B : Book M) (α P : ZFSet.{u})
    (K : Set ZFSet.{u}) (N : Set ZFSet.{u}) [TransitiveModel N] : Bool → ZFSet.{u} :=
  slice N (decodeRel N α (val K (guessName B α P)))

/-- In every iteration with small conditions satisfying the proper isomorphism
condition over GCH with the given guessing book, a single stage of uncountable
cofinality correctly guesses both final ultrafilter traces as free ultrafilters. -/
public theorem guess_two {M : CTM.{u}} (B : Book M) {S : CSIterSpec M (aleph2In M.carrier)}
    (hAll : AllPic S) (hGCH : GCHIn M.carrier)
    (hs : (full S).P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G)
    {a : ZFSet.{u}} (ha : a ∈ aleph2In M.carrier)
    {U V : ZFSet.{u}} (hu : IsUltrafilterIn (finalModel hG).carrier U)
    (hv : IsUltrafilterIn (finalModel hG).carrier V) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, a ⊆ α ∧ CountablyBounded (finalModel hG).carrier α ∧
      let N := (stage hG hα).carrier
      let t := traceGuess B α (csIterP M S α) (upTo (S := S) α G) N
      IsUltrafilterIn N (t true) ∧ IsUltrafilterIn N (t false) ∧
      ∀ x ∈ powersetIn N ZFSet.omega, (x ∈ t true ↔ x ∈ U) ∧ (x ∈ t false ↔ x ∈ V) := by
  let K := (finalModel hG).carrier
  let P := powersetIn K ZFSet.omega
  have hP : P ∈ K := powersetIn_mem omega_mem
  let R := ZFSet.prod (U ∩ P) (V ∩ P)
  have hR : R ∈ K := prod_mem (TransitiveModel.inter_mem hu.mem hP)
    (TransitiveModel.inter_mem hv.mem hP)
  have hRs : R ⊆ ZFSet.prod P P := by
    intro z hz
    obtain ⟨x,hx,y,hy,rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_inter.mp hx).2, (ZFSet.mem_inter.mp hy).2⟩
  obtain ⟨l, hl, ⟨hlf, hls⟩, hll⟩ :=
    exists_list_of_small hGCH B.W_mem B.listing B.e_mem B.pairing hs
  obtain ⟨ν, -, -, hν, hνG⟩ := exists_guessing_relations hAll (gchIn_implies_chIn hGCH)
    B.g_mem B.guessing B.e_mem B.pairing hl hlf hls B.i_mem B.tripling
  have haN : a ∈ K := ground_subset hG (trans aleph2In_mem ha)
  obtain ⟨α, hα, hb, hQ, hdec⟩ := hνG G hG _ hR hRs (fun _ y ↦ a ⊆ y)
    (((PureDelta0.subset 2 1).toDefinable2 (M := K) [a]
      (by simp [haN])).of_iff fun _ _ ↦ Iff.rfl)
    (fun _ _ ↦ ⟨a, ha, fun _ h ↦ h⟩) fun _ _ _ _ _ _ h h' ↦ h'.trans h
  obtain ⟨β, hβ, -⟩ := hb ∅ (empty_mem _) (ZFSet.empty_subset _)
    (hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _))
  obtain ⟨-, -, -, hle⟩ := hQ β hβ
  refine ⟨α, hα, hle, hb, ?_⟩
  let N := (stage hG hα).carrier
  let Y := val (upTo (S := S) α G) (apply ν α)
  have hY : Y ∈ N :=
    ⟨_, trans (codes_mem _ triples_mem) (hν α hα).1, code_name _ triples_mem (hν α hα).1, rfl⟩
  have hE := val_guessName_later B hG hα hα (fun _ h ↦ h) hll (hν α hα).1 (hν α hα).2
  let T := decodeRel N α Y
  have hT : T ∈ N := decodeRel_mem (ground_stage hG hα (trans aleph2In_mem hα)) hY
  have hNK : N ⊆ K := stage_subset hG hα
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hωP : ZFSet.omega ∈ P := (mem_powersetIn (hNK hω)).mpr ⟨hNK hω, fun _ h ↦ h⟩
  have ht : ∀ x ∈ powersetIn N ZFSet.omega, (x ∈ slice N T true ↔ x ∈ U) ∧
      (x ∈ slice N T false ↔ x ∈ V) := by
    intro x hx
    obtain ⟨hxN, hxω⟩ := (mem_powersetIn hω).mp hx
    have hxP : x ∈ P := (mem_powersetIn (hNK hω)).mpr ⟨hNK hxN, hxω⟩
    change ∀ z, z ∈ T ↔ z ∈ R ∧ z ∈ N at hdec
    simp only [slice, ↓reduceIte, Bool.false_eq_true, ZFSet.mem_sep, and_iff_right hx]
    unfold R at hdec
    constructor
    · rw [hdec, and_iff_left (TransitiveModel.pair_mem hxN hω), ZFSet.pair_mem_prod,
        ZFSet.mem_inter, ZFSet.mem_inter]
      exact ⟨fun h ↦ h.1.1, fun h ↦ ⟨⟨h,hxP⟩, hv.omega_mem', hωP⟩⟩
    rw [hdec, and_iff_left (TransitiveModel.pair_mem hω hxN), ZFSet.pair_mem_prod,
      ZFSet.mem_inter, ZFSet.mem_inter]
    exact ⟨fun h ↦ h.2.1, fun h ↦ ⟨⟨hu.omega_mem', hωP⟩, h,hxP⟩⟩
  dsimp only [traceGuess]
  rw [hE]
  have h₁ : slice N T true ∈ N := by
    simp only [slice, ↓reduceIte]
    exact sep_mem_of_definable (by zfdef) (powersetIn_mem hω)
  have h₂ : slice N T false ∈ N := by
    simp only [slice, Bool.false_eq_true, ↓reduceIte]
    exact sep_mem_of_definable (by zfdef) (powersetIn_mem hω)
  refine ⟨trace_ultra hNK hu h₁ ?_,
    trace_ultra hNK hv h₂ ?_, ht⟩
  · intro x
    refine ⟨fun h ↦ ?_, fun h ↦ (ht _ ((mem_powersetIn hω).mpr ⟨h.1,h.2.1⟩)).1.mpr h.2.2⟩
    simp only [slice, ↓reduceIte] at h
    have hx := (ZFSet.mem_sep.mp h).1
    have h' := (mem_powersetIn hω).mp hx
    exact ⟨h'.1, h'.2, (ht _ hx).1.mp h⟩
  intro x
  refine ⟨fun h ↦ ?_, fun h ↦ (ht _ ((mem_powersetIn hω).mpr ⟨h.1,h.2.1⟩)).2.mpr h.2.2⟩
  simp only [slice, Bool.false_eq_true, ↓reduceIte] at h
  have hx := (ZFSet.mem_sep.mp h).1
  have h' := (mem_powersetIn hω).mp hx
  exact ⟨h'.1, h'.2, (ht _ hx).2.mp h⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0723

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0723

/-- The two properties of the family D left by the iteration. Every partition
has infinitely many blocks omitted by one member. Small families of members
have simultaneous diagonalizations compatible with any two ultrafilters. -/
public structure Joint (B D : Set (Set ℕ)) : Prop where
  /-- Large gaps relative to each requested bound. -/
  gap : ∀ f : ℕ → ℕ, ∃ A ∈ D, ∀ k, ∃ n > k, Disjoint A (Icc n (f n))
  /-- The same infinite set witnesses the trace and diagonalization requirements. -/
  joint : ∀ U V : Ultrafilter ℕ, IsFreeUltrafilter U → IsFreeUltrafilter V →
    ∀ C ⊆ D, #C ≤ ℵ₁ → ∃ X : Set ℕ, X.Infinite ∧ (∀ A ∈ C, (X \ A).Finite) ∧
      ∀ b ∈ B, reaches b X ∈ U ∧ reaches b X ∈ V

private structure JointIndex (D : Set (Set ℕ)) where
  val : Set (Set ℕ) × Set ℕ
  property : val.1 ⊆ D ∧ #val.1 ≤ ℵ₁ ∧ val.2.Infinite ∧ ∀ A ∈ val.1, (val.2 \ A).Finite

private instance {D : Set (Set ℕ)} : Preorder (JointIndex D) :=
  Preorder.lift fun i ↦ i.val.1

/-- Consequences of the joint diagonalization principle. The index of a
stage now consists of a small set of requirements and one diagonalization. -/
public theorem Joint.negations {B D : Set (Set ℕ)} (h : Joint B D)
    (hb : IsReapingFamily B) (hs : #B ≤ ℵ₁) :
    ¬ NearCoherenceOfFiltersImpliesFilterDichotomy ∧
    ¬ NearCoherenceOfFiltersImpliesUltrafilterLessThanGroupwiseDensity := by
  classical
  let I := JointIndex D
  let c (i : I) := i.val.1
  have ex (C : Set (Set ℕ)) (hd : C ⊆ D) (hc : #C ≤ ℵ₁) : ∃ i, c i = C := by
    obtain ⟨X,hx,hc',-⟩ := h.joint _ _ hyperfilter_le_cofinite hyperfilter_le_cofinite C hd hc
    exact ⟨⟨(C,X), hd, hc, hx, hc'⟩, rfl⟩
  have : Nonempty I := (ex ∅ (empty_subset _) (by simp)).nonempty
  have : IsDirectedOrder I := by
    refine ⟨fun i j ↦ ?_⟩
    obtain ⟨k, hk⟩ := ex (c i ∪ c j) (union_subset i.property.1 j.property.1)
      ((mk_union_le _ _).trans
        (add_le_of_le aleph0_lt_aleph_one.le i.property.2.1 j.property.2.1))
    exact ⟨k, show c i ⊆ c k by rw [hk]; exact subset_union_left,
      show c j ⊆ c k by rw [hk]; exact subset_union_right⟩
  have bound {E : Set (Set ℕ)} (he : #E ≤ ℵ₁) (j : E → I) : ∃ i, ∀ b, j b ≤ i := by
    obtain ⟨i, hi⟩ := ex (⋃ b, c (j b)) (iUnion_subset fun b ↦ (j b).property.1)
      ((mk_iUnion_le _).trans (mul_le_of_le aleph0_lt_aleph_one.le he
        (ciSup_le' fun b ↦ (j b).property.2.1)))
    exact ⟨i, fun b ↦ show c (j b) ⊆ c i by rw [hi]; exact subset_iUnion (fun j' ↦ c (j j')) b⟩
  let S : Stages I := ⟨fun i ↦ {i.val.2}, fun i ↦ i.val.2, fun i ↦ i.property.2.2.1,
    by rintro i _ rfl; simp⟩
  have hsep : S.separates B := by
    intro U V hu hv
    obtain ⟨X,hx,ha,hr⟩ := h.joint U V hu hv ∅ (empty_subset _) (by simp)
    exact ⟨⟨(∅,X), empty_subset _, by simp, hx, ha⟩, fun b hbb ↦
      ⟨⟨X,rfl,(hr b hbb).1⟩, X,rfl,(hr b hbb).2⟩⟩
  have hg : S.gaps := by
    intro s hmono
    obtain ⟨A,ha,hdis⟩ := h.gap (fun n ↦ s (n + 1))
    refine ⟨A, fun k ↦ ?_, ?_⟩
    · obtain ⟨n,hn,hh⟩ := hdis k
      exact ⟨n, hn.le, hh.mono_right (show Ico (s n) (s (n + 1)) ⊆ Icc n (s (n + 1)) from
        fun _ hx ↦ ⟨hmono.le_apply.trans hx.1, hx.2.le⟩)⟩
    obtain ⟨i, hi⟩ := ex {A} (singleton_subset_iff.mpr ha)
      (by rw [mk_singleton]; exact one_le_aleph0.trans aleph0_lt_aleph_one.le)
    filter_upwards [eventually_ge_atTop i] with j hj
    exact ⟨j.val.2, rfl, j.property.2.2.2 A (hj (show A ∈ c i by simp [hi]))⟩
  have hn := S.ncf hb hsep
  refine ⟨fun h ↦ S.not_fd hb (bound hs) hsep hg (h hn), fun h ↦ ?_⟩
  obtain ⟨E,he,heq⟩ := reapingNumber_exists_witness
  have hes := heq.trans_le ((reapingNumber_le_of_witness hb).trans hs)
  exact (h hn).not_ge ((TbeOp0942.groupwise_bound S he (bound hes) hg).trans
    (heq.trans_le TbeOp0942.reaping_le_ultrafilter))

open TopologyByExample.Forcing TopologyByExample.IndependentSplitting
open TransitiveModel

universe u

/-- The facts needed of an internal free ultrafilter. -/
public def Ultra (N : Set ZFSet.{u}) [TransitiveModel N] (U : ZFSet.{u}) : Prop :=
  U ⊆ powersetIn N ZFSet.omega ∧
    (∀ A ∈ U, IsInfiniteSubOmega A) ∧ (∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U) ∧
    (∀ A ∈ U, ∀ B ∈ powersetIn N ZFSet.omega, A ⊆ B → B ∈ U) ∧
    ∀ A ∈ powersetIn N ZFSet.omega, A ∈ U ∨ ZFSet.omega \ A ∈ U

/-- A member of U witnesses that each of its starting points sees b
without crossing a cut of X. -/
public def ReachesIn (b X U : ZFSet.{u}) : Prop :=
  ∃ A ∈ U, ∀ m ∈ A, ∃ t ∈ b, m ∈ t ∧ ∀ x ∈ X, x ⊆ t → x ⊆ m

/-- The joint diagonalization statement inside a transitive model. -/
public def JointIn (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∃ B ∈ N, HasInjectionIn N B (aleph1In N) ∧ (∀ b ∈ B, IsInfiniteSubOmega b) ∧
    (∀ x ∈ powersetIn N ZFSet.omega, ∃ b ∈ B, b ⊆ x ∨ b ∩ x = ∅) ∧
    ∃ D ∈ N, D ⊆ powersetIn N ZFSet.omega ∧
    (∀ f ∈ omegaFunsIn N, ∃ A ∈ D, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      k ∈ n ∧ ∀ x ∈ A, n ⊆ x → ¬ x ⊆ apply f n) ∧
    ∀ U ∈ N, ∀ V ∈ N, Ultra N U → Ultra N V →
      ∀ C ∈ N, C ⊆ D → HasInjectionIn N C (aleph1In N) →
      ∃ X ∈ N, IsInfiniteSubOmega X ∧ (∀ A ∈ C, Forcing.AlmostSubset X A) ∧
        ∀ b ∈ B, ReachesIn b X U ∧ ReachesIn b X V

/-- The model hypothesis is expressible by a closed set-theoretic sentence. -/
public theorem sentence : HasSentence JointIn.{0} :=
  HasSentence.of_uniform (by unfold JointIn Ultra ReachesIn; uform_auto)


open UniverseCode MillerBridge

private noncomputable def encodeUltra (W : Ultrafilter ℕ) : ZFSet.{0} :=
  R.subsetCode {s | s ∈ W}

private theorem encoded {W : Ultrafilter ℕ} (hw : IsFreeUltrafilter W) :
    Ultra MillerBridge.U (encodeUltra W) := by
  refine ⟨R.subsetCode_subset _, ?_, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨A,hA,rfl⟩ := R.mem_subsetCode.mp hx
    exact infinite_iff.mpr (fun hf ↦
      Ultrafilter.compl_mem_iff_notMem.mp (hw hf.compl_mem_cofinite) hA)
  · intro x hx y hy
    obtain ⟨A,hA,rfl⟩ := R.mem_subsetCode.mp hx
    obtain ⟨B,hB,rfl⟩ := R.mem_subsetCode.mp hy
    have he : R.enc A ∩ R.enc B = R.enc (A ∩ B) := by
      ext z
      rw [ZFSet.mem_inter]
      constructor
      · rintro ⟨hz,hz'⟩
        obtain ⟨i,hi,rfl⟩ := nat.mem_subsetCode.mp hz
        exact nat.enc_mem.mpr ⟨hi,nat.enc_mem.mp hz'⟩
      intro hz
      obtain ⟨i,hi,rfl⟩ := nat.mem_subsetCode.mp hz
      exact ⟨nat.enc_mem.mpr hi.1,nat.enc_mem.mpr hi.2⟩
    rw [he]
    exact R.enc_mem.mpr (show A ∩ B ∈ W from inter_mem (show A ∈ W from hA) (show B ∈ W from hB))
  · intro x hx y hy hs
    obtain ⟨A,hA,rfl⟩ := R.mem_subsetCode.mp hx
    obtain ⟨B,rfl⟩ := (R.mem_iff _).mp hy
    exact R.enc_mem.mpr (mem_of_superset (f := W) hA (MillerBridge.subset_iff.mp hs))
  intro x hx
  obtain ⟨A,rfl⟩ := (R.mem_iff _).mp hx
  rcases W.mem_or_compl_mem A with ha | ha
  · exact .inl (R.enc_mem.mpr ha)
  have he : ZFSet.omega \ R.enc A = R.enc Aᶜ := by
    ext z
    rw [ZFSet.mem_sdiff]
    constructor
    · rintro ⟨hz,hn⟩
      obtain ⟨i,rfl⟩ := (nat.mem_iff _).mp hz
      exact nat.enc_mem.mpr (fun h ↦ hn (nat.enc_mem.mpr h))
    intro hz
    obtain ⟨i,hi,rfl⟩ := nat.mem_subsetCode.mp hz
    exact ⟨nat.mem i, fun h ↦ hi (nat.enc_mem.mp h)⟩
  exact .inr (he ▸ R.enc_mem.mpr ha)

private theorem reach_mem {W : Ultrafilter ℕ} {b X : Set ℕ}
    (h : ReachesIn (R.enc b) (R.enc X) (encodeUltra W)) : reaches b X ∈ W := by
  obtain ⟨A,hA,hh⟩ := h
  obtain ⟨s,hs,rfl⟩ := R.mem_subsetCode.mp hA
  refine mem_of_superset (show s ∈ W from hs) fun m hm ↦ ?_
  obtain ⟨t,ht,hmt,ht'⟩ := hh _ (nat.enc_mem.mpr hm)
  obtain ⟨i,hi,rfl⟩ := nat.mem_subsetCode.mp ht
  exact ⟨i,hi,nat_mem_nat.mp hmt,fun x hx he ↦ zfNat_subset_iff.mp
    (ht' _ (nat.enc_mem.mpr hx) (zfNat_subset_iff.mpr he))⟩

/-- The common hypothesis expressed by the joint diagonalization sentence. -/
public def Hypothesis : Prop := JointIn (Set.univ : Set ZFSet.{0})

/-- The joint diagonalization hypothesis implies the exact two negative answers. -/
public theorem negative (h : Hypothesis) :
    ¬ NearCoherenceOfFiltersImpliesFilterDichotomy ∧
    ¬ NearCoherenceOfFiltersImpliesUltrafilterLessThanGroupwiseDensity := by
  obtain ⟨B, -, hs, hi, hr, D, -, hd, hg, hj⟩ := h
  have hB : B ⊆ powersetIn MillerBridge.U ZFSet.omega :=
    fun b hb ↦ mem_powersetIn_univ.mpr (hi b hb).1
  obtain ⟨B,rfl⟩ := (R.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hB)
  obtain ⟨D,rfl⟩ := (R.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hd)
  have hb : IsReapingFamily B := by
    refine ⟨fun b hbb ↦ infinite_iff.mp (hi _ (R.enc_mem.mpr hbb)), ?_⟩
    rintro ⟨x, -, hsplit⟩
    obtain ⟨b,hb,h⟩ := hr _ (R.mem x)
    obtain ⟨a,ha,rfl⟩ := R.mem_subsetCode.mp hb
    rcases h with h | h
    · exact (hsplit _ ha).2 (finite_empty.subset fun m hm ↦
        (hm.2 (MillerBridge.subset_iff.mp h hm.1)).elim)
    apply (hsplit _ ha).1
    refine finite_empty.subset fun m hm ↦ ?_
    have hv : nat.enc m ∈ R.enc a ∩ R.enc x :=
      ZFSet.mem_inter.mpr ⟨nat.enc_mem.mpr hm.1,nat.enc_mem.mpr hm.2⟩
    exact (ZFSet.notMem_empty _ (h ▸ hv)).elim
  refine Joint.negations (D := D) ⟨fun f ↦ ?_, fun U V hu hv C hc hsmall ↦ ?_⟩
    hb (R.small_iff.mp hs)
  · obtain ⟨A,hA,hg'⟩ := hg _ ((nat.maps nat).mem f)
    obtain ⟨A,ha,rfl⟩ := R.mem_subsetCode.mp hA
    refine ⟨_,ha,fun k ↦ ?_⟩
    obtain ⟨n,hn,hkn,hn'⟩ := hg' _ (nat.mem k)
    obtain ⟨i,rfl⟩ := (nat.mem_iff _).mp hn
    refine ⟨i,nat_mem_nat.mp hkn,disjoint_left.mpr fun x hx hx' ↦ ?_⟩
    have hx'' := hn' _ (nat.enc_mem.mpr hx) (zfNat_subset_iff.mpr hx'.1)
    apply hx''
    change nat.enc x ⊆ apply (nat.graph nat f) (nat.enc i)
    rw [nat.apply_graph]
    exact zfNat_subset_iff.mpr hx'.2
  obtain ⟨X, -, hx, hd', ht⟩ := hj _ (mem_univ _) _ (mem_univ _) (encoded hu) (encoded hv)
    _ (mem_univ _) (R.subsetCode_subset_iff.mpr hc) (R.small_iff.mpr hsmall)
  obtain ⟨X,rfl⟩ := (R.mem_iff _).mp (mem_powersetIn_univ.mpr hx.1)
  refine ⟨X,infinite_iff.mp hx,fun A hA ↦ ?_,fun b hbb ↦ ?_⟩
  · obtain ⟨k,hk⟩ := almost_iff.mp (hd' _ (R.enc_mem.mpr hA))
    exact (finite_Iio k).subset fun x he ↦ lt_of_not_ge fun h ↦ he.2 (hk x he.1 h)
  obtain ⟨h₁,h₂⟩ := ht _ (R.enc_mem.mpr hbb)
  exact ⟨reach_mem h₁,reach_mem h₂⟩


open ProperIteration StageReflect FarRelationRows MillerReflect PPointLimit

private theorem Ultra.internal {N : Set ZFSet.{u}} [TransitiveModel N]
    {U : ZFSet.{u}} (h : Ultra N U) (hm : U ∈ N) : IsUltrafilterIn N U where
  mem := hm
  often A ha k hk := by
    obtain ⟨n, hn, hkn⟩ := (h.2.1 A ha).2 k hk
    exact ⟨n, (h.2.1 A ha).1 hn, hkn, hn⟩
  inter := h.2.2.1
  upward A ha B hb hs := h.2.2.2.1 A ha B ((mem_powersetIn omega_mem).mpr ⟨hb,hs⟩)
  ultra A ha hs := h.2.2.2.2 A ((mem_powersetIn omega_mem).mpr ⟨ha,hs⟩)

/-- Every function in the last model is guessed at an earlier limit. Its
ordered pairs are pairs of sets of naturals belonging to every model. -/
public theorem guess_function {M : CTM.{u}} (B : Book M) {S : CSIterSpec M (aleph2In M.carrier)}
    (hAll : AllPic S) (hGCH : GCHIn M.carrier)
    (hs : (full S).P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G)
    {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn (finalModel hG).carrier) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
      f = decodeRel (stage hG hα).carrier α
        (val (upTo (S := S) α G) (guessName B α (csIterP M S α))) := by
  let K := (finalModel hG).carrier
  let P := powersetIn K ZFSet.omega
  obtain ⟨hf, hfunc⟩ := mem_omegaFunsIn.mp hf
  have hn : ZFSet.omega ⊆ P := fun _ hx ↦ (mem_powersetIn (M := K) omega_mem).mpr
    ⟨trans omega_mem hx, isOrdinal_omega.isTransitive _ hx⟩
  have hfs : f ⊆ ZFSet.prod P P := by
    intro z hz
    obtain ⟨x,hx,y,hy,rfl⟩ := ZFSet.mem_prod.mp (hfunc.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn hx, hn hy⟩
  obtain ⟨l, hl, ⟨hlf, hls⟩, hll⟩ :=
    exists_list_of_small hGCH B.W_mem B.listing B.e_mem B.pairing hs
  obtain ⟨ν, -, -, hν, hνG⟩ := exists_guessing_relations hAll (gchIn_implies_chIn hGCH)
    B.g_mem B.guessing B.e_mem B.pairing hl hlf hls B.i_mem B.tripling
  obtain ⟨α, hα, hb, -, hdec⟩ := hνG G hG _ hf hfs (fun _ _ ↦ True) (by zfdef)
    (fun x hx ↦ ⟨x,hx,trivial⟩) (fun _ _ _ _ _ _ _ _ ↦ trivial)
  refine ⟨α,hα,hb,?_⟩
  rw [val_guessName_later B hG hα hα (fun _ h ↦ h) hll (hν α hα).1 (hν α hα).2]
  ext z
  rw [hdec, iff_self_and]
  exact fun hz ↦ trans (prod_mem omega_mem omega_mem) (hfunc.1 hz)

/-- A sequence of possibly empty lists of old gap sets. -/
public def ListsGaps (N : Set ZFSet.{u}) [TransitiveModel N] (κ d : ZFSet.{u}) : Prop :=
  d ∈ N ∧ d ⊆ ZFSet.prod κ (powersetIn N ZFSet.omega)

/-- At a special stage the real has the prescribed old diagonalizations and
both guessed traces contain sets witnessing the cut condition. -/
public def SolvesStage (N : Set ZFSet.{u}) (E d α U V : ZFSet.{u}) : Prop :=
  ∃ X ∈ N, IsInfiniteSubOmega X ∧
    (∀ ξ ∈ α, ∀ A, ZFSet.pair ξ A ∈ d → Forcing.AlmostSubset X A) ∧
    ∀ b ∈ E, ReachesIn b X U ∧ ReachesIn b X V

/-- The second model only needs to contain the first trace as a subfamily. -/
private theorem ReachesIn.sub {U V X b : ZFSet.{u}} (h : ReachesIn b X U)
    (hs : U ⊆ V) : ReachesIn b X V :=
  let ⟨A,ha,hA⟩ := h
  ⟨A,hs ha,hA⟩

/-- Given a stage list in the last model it suffices that the iterands
preserve a single ground P-point, meet the function guesses and diagonalize
at stages correctly guessing two ultrafilters. -/
public theorem joint_of_iteration {M : CTM.{u}} (B : Book M)
    {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S) (hGCH : GCHIn M.carrier)
    (hs : (full S).P ⊆ PartitionForcing.Small M.carrier)
    {E : ZFSet.{u}} (he : IsPPointIn M.carrier E)
    (hkeep : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      IsPPointIn (M.extend _ hK).carrier (generatedPPoint (M.extend _ hK).carrier E) →
      ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        Generates ((M.extend _ hK).extend _ hH).carrier
          (generatedPPoint (M.extend _ hK).carrier E))
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G)
    {d : ZFSet.{u}} (hd : ListsGaps (finalModel hG).carrier (aleph2In M.carrier) d)
    (hgap : ∀ α (hα : α ∈ aleph2In M.carrier), CountablyBounded (finalModel hG).carrier α →
      let f := decodeRel (stage hG hα).carrier α
        (val (upTo (S := S) α G) (guessName B α (csIterP M S α)))
      ZFSet.IsFunc ZFSet.omega ZFSet.omega f →
      ∃ A ∈ ran d, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
        k ∈ n ∧ ∀ x ∈ A, n ⊆ x → ¬ x ⊆ apply f n)
    (hspec : ∀ α (hα : α ∈ aleph2In M.carrier), CountablyBounded (finalModel hG).carrier α →
      let N := (stage hG hα).carrier
      let t := traceGuess B α (csIterP M S α) (upTo (S := S) α G) N
      IsUltrafilterIn N (t true) → IsUltrafilterIn N (t false) →
      ∀ H (hH : IsGeneric ((csIterStageQ M S hα).eval (generic_upTo hG hα)) H),
        SolvesStage ((stage hG hα).extend _ hH).carrier E d α (t true) (t false)) :
    JointIn (finalModel hG).carrier := by
  let N := (finalModel hG).carrier
  have hCH := gchIn_implies_chIn hGCH
  have hN : M.carrier ⊆ N := ground_subset hG
  have h1 : aleph1In N = aleph1In M.carrier := hAll.alephNatIn_eq hCH hG 1
  have h2 : aleph2In N = aleph2In M.carrier := hAll.alephNatIn_eq hCH hG 2
  have hgen : Generates N E :=
    (iterate_one hAll.proper he hCH hkeep _ (ZFSet.mem_insert _ _) _ hG).1
  have hsmall : HasInjectionIn N E (aleph1In N) := by
    have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
    have hs' : E ⊆ powersetIn M.carrier ZFSet.omega :=
      fun _ h ↦ (mem_powersetIn hw).mpr ⟨he.mem_model h,he.subset h⟩
    obtain ⟨f,hf,hi⟩ := hasInjectionIn_trans he.mem (powersetIn_mem hw) aleph1In_mem
      (hasInjectionIn_of_subset he.mem hs') hCH
    rw [h1]
    exact ⟨f,hN hf,hi⟩
  have hdN : d ∈ N := hd.1
  have hds : ran d ⊆ powersetIn N ZFSet.omega := by
    intro x hx
    obtain ⟨ξ,hξ⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hd.2 hξ)).2
  refine ⟨E,hN he.mem,hsmall,fun _ h ↦ he.infinite h,fun x hx ↦ ?_,
    ran d,ran_mem hdN,hds,fun f hf ↦ ?_,fun U hU V hV hu hv C hC hc hsC ↦ ?_⟩
  · obtain ⟨hm,hsub⟩ := (mem_powersetIn omega_mem).mp hx
    exact hgen x hm hsub
  · obtain ⟨α,hα,hb,hf'⟩ := guess_function B hAll hGCH hs hG hf
    exact hf'.symm ▸ hgap α hα hb (hf' ▸ (mem_omegaFunsIn.mp hf).2)
  have hC' : C ∈ N := hC
  obtain ⟨a,ha,haC⟩ := exists_common_of_mono (N := N) aleph2In_mem
    PartitionForcing.aleph2_regular aleph1In_mem_aleph2In hC' hsC
    (T := fun x y ↦ ∃ i ∈ y, ZFSet.pair i x ∈ d) (by zfdef)
    (fun _ _ _ _ _ _ h ⟨i,hi,hix⟩ ↦ ⟨i,h hi,hix⟩) fun x hx ↦ by
      obtain ⟨i,hi⟩ := mem_ran.mp (hc hx)
      have hi' : i ∈ aleph2In N := h2.symm ▸ (ZFSet.pair_mem_prod.mp (hd.2 hi)).1
      exact ⟨_,isLimitOrdinal_aleph2In.2.2 _ hi',i,ZFSet.mem_insert _ _,hi⟩
  obtain ⟨α,hα,hle,hb,hu',hv',ht⟩ := guess_two B hAll hGCH hs hG
    (show a ∈ aleph2In M.carrier by rwa [← h2]) (hu.internal hU) (hv.internal hV)
  obtain ⟨H,hH,hin⟩ := ProperIteration.exists_step hG hα
  obtain ⟨X,hX,hxi,hxa,hxuv⟩ := hspec α hα hb hu' hv' H hH
  refine ⟨X,hin hX,hxi,fun A hA ↦ ?_,fun b hbe ↦ ?_⟩
  · obtain ⟨i,hi,hia⟩ := haC A hA
    exact hxa i (hle hi) A hia
  obtain ⟨huX,hvX⟩ := hxuv b hbe
  refine ⟨huX.sub ?_,hvX.sub ?_⟩
  · intro x hx
    simp only [traceGuess, slice, ↓reduceIte, ZFSet.mem_sep] at hx
    apply (ht _ hx.1).1.mp
    simpa only [traceGuess, slice, ↓reduceIte, ZFSet.mem_sep] using hx
  intro x hx
  simp only [traceGuess, slice, Bool.false_eq_true, ↓reduceIte, ZFSet.mem_sep] at hx
  apply (ht _ hx.1).2.mp
  simpa only [traceGuess, slice, Bool.false_eq_true, ↓reduceIte, ZFSet.mem_sep] using hx

end TopologyByExample.OpenProblems.Resolved.TbeOp0723

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0723.Internal

open TopologyByExample.Forcing TransitiveModel StageReflect FilterMiller MergeTree

universe u
variable {N : Set ZFSet.{u}} [TransitiveModel N] {α β : Type} [Coded α] [Coded β]

private theorem term_en {t : (ℕ → ZFSet.{u}) → α} (h : Term N t) :
    DefTerm N (fun ρ ↦ en (t ρ)) := by
  refine ⟨fun _ _ ↦ trans omega_mem (en_mem_omega _), ?_⟩
  have hm : DefinablePred N (fun ρ ↦ ρ 0 ∈ (ZFSet.omega : ZFSet.{u})) := by zfdef
  refine (hm.and h).of_iff fun ρ _ ↦ ⟨fun ⟨h₁,h₂⟩ ↦ ?_, fun h₁ ↦ ?_⟩
  · rw [← h₂, en_de h₁]
  rw [h₁]
  exact ⟨en_mem_omega _, de_en _⟩

private theorem fn_apply {g : ZFSet.{u}} (hg : g ∈ N) :
    Fn N (fun a : α ↦ de β (apply g (en a))) := by
  refine Term.ofDef ?_
  have h := term_en (Term.ofDef (α := α) (N := N) (.var 0))
  zfdef [h]

/-- A path in a definable countable graph can be chosen in the model.
Prune the dead ends up to the first uncountable ordinal of the model. -/
public theorem path {R : α → α → Prop}
    (hR : Definable2 N (fun x y ↦ R (de α x) (de α y)))
    (p : ℕ → α) (hp : ∀ n, R (p n) (p (n + 1))) :
    ∃ q : ℕ → α, Fn N q ∧ q 0 = p 0 ∧ ∀ n, R (q n) (q (n + 1)) := by
  have hκ : aleph1In N ∈ N := aleph1In_mem
  have ho : ZFSet.IsOrdinal (aleph1In N) := isOrdinal_aleph1In
  have hP : powersetIn N ZFSet.omega ∈ N := powersetIn_mem omega_mem
  have h₀ := (mem_powersetIn (M := N) omega_mem).mpr ⟨omega_mem, fun _ h ↦ h⟩
  obtain ⟨f,hf,hs⟩ := exists_ord_seq_of_step hκ ho hP h₀
    (Step := fun a r v ↦ ∀ x ∈ ZFSet.omega, x ∈ v ↔
      ∀ b ∈ a, ∃ y ∈ apply r b, R (de α x) (de α y))
    (by zfdef [hR]) fun a ha r hr _ _ ↦ by
      have ha' := trans hκ ha
      refine ⟨ZFSet.sep (fun x ↦ ∀ b ∈ a,
        ∃ y ∈ apply r b, R (de α x) (de α y)) ZFSet.omega,
        (mem_powersetIn omega_mem).mpr
          ⟨sep_mem_of_definable (by zfdef [hR]) omega_mem,ZFSet.sep_subset⟩,fun x hx ↦ ?_⟩
      simp only [ZFSet.mem_sep, hx, true_and]
  obtain ⟨hfN,hff⟩ := (mem_funsIn hκ hP).mp hf
  have hsub {a} (ha : a ∈ aleph1In N) : apply f a ⊆ ZFSet.omega :=
    ((mem_powersetIn omega_mem).mp (apply_mem_codomain hff ha)).2
  have hiff {a x} (ha : a ∈ aleph1In N) (hx : x ∈ ZFSet.omega) :
      x ∈ apply f a ↔ ∀ b ∈ a, ∃ y ∈ apply f b, R (de α x) (de α y) := by
    refine (hs a ha x hx).trans (forall₂_congr fun b hb ↦ ?_)
    rw [apply_restrict (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ ho.isTransitive _ ha hb) hb]
  let D := ZFSet.sep (fun x ↦ ∀ a ∈ aleph1In N, x ∈ apply f a) ZFSet.omega
  have hD : D ∈ N := sep_mem_of_definable (by zfdef) omega_mem
  have h0 : en (p 0) ∈ D := by
    refine ZFSet.mem_sep.mpr ⟨en_mem_omega _,?_⟩
    suffices ∀ a ∈ aleph1In N, ∀ n, en (p n) ∈ apply f a from fun a ha ↦ this a ha 0
    intro a
    induction a using ZFSet.inductionOn with
    | _ a ih =>
      intro ha n
      refine (hiff ha (en_mem_omega _)).mpr fun b hb ↦
        ⟨_,ih b hb (ho.isTransitive _ ha hb) (n + 1),?_⟩
      simpa using hp n
  have hnext (x) (hx : x ∈ D) : ∃ y ∈ D, R (de α x) (de α y) := by
    obtain ⟨hx,hxa⟩ := ZFSet.mem_sep.mp hx
    have hxN := trans (M := N) omega_mem hx
    by_contra! h
    obtain ⟨a,ha,hb⟩ := exists_common_of_mono hκ isRegularCardinalIn_aleph1In
      omega_mem_aleph1In omega_mem (hasInjectionIn_refl omega_mem)
      (T := fun y a ↦ R (de α x) (de α y) → y ∉ apply f a) (by zfdef [hR])
      (fun y hy a ha b hb hab ha' hr hyb ↦
        ha' hr ((hiff ha hy).mpr fun c hc ↦ (hiff hb hy).mp hyb c (hab hc))) fun y hy ↦ by
          by_cases hr : R (de α x) (de α y)
          · by_contra! he
            exact h y (ZFSet.mem_sep.mpr ⟨hy,fun a ha ↦ (he a ha).2⟩) hr
          exact ⟨_,omega_mem_aleph1In,fun h' ↦ (hr h').elim⟩
    have ha' := isLimitOrdinal_aleph1In.2.2 a ha
    obtain ⟨y,hy,hr⟩ := (hiff ha' hx).mp (hxa _ ha') a (ZFSet.mem_insert _ _)
    exact hb y (hsub ha hy) hr hy
  obtain ⟨g,hg,hg0,hgs⟩ := exists_omega_chain_of_step hD h0
    (Step := fun _ x y ↦ R (de α x) (de α y)) (by zfdef [hR]) (fun _ _ ↦ hnext)
  refine ⟨_,fn_apply (α := ℕ) (β := α) ((mem_funsIn omega_mem hD).mp hg).1,?_,hgs⟩
  change de α (apply g ∅) = p 0
  rw [hg0,de_en]


open BlockSequences

private theorem real_fu {z : Seq} (hz : Fn N z) : Real N (fu z) := by
  have he : fu z = {s : Finset ℕ | ∃ E : Finset ℕ, E.Nonempty ∧
      ∀ x, x ∈ s ↔ ∃ i ∈ E, x ∈ z i} := by
    ext s
    simp only [fu, mem_ofPred_eq, Finset.ext_iff, Finset.mem_biUnion]
  rw [he]
  apply STerm.real
  rdef [hz.app]

private theorem block_of_succ {z : Seq} (hn : ∀ n, (z n).Nonempty)
    (h : ∀ n, FilterMiller.Below (z n) (z (n + 1))) : IsBlock z := by
  refine ⟨hn, fun {i j} hij a ha b hb ↦ ?_⟩
  induction j, hij using Nat.le_induction generalizing b with
  | base => exact h _ _ ha _ hb
  | succ j _ ih =>
    obtain ⟨c,hc⟩ := hn j
    exact (ih c hc).trans (h j _ hc _ hb)

private def extendState (Z A : Set (Finset ℕ)) (s t : Finset ℕ × Finset ℕ) : Prop :=
  t.1.Nonempty ∧ FilterMiller.Below s.1 t.1 ∧ t.1 ∈ Z ∧ s.2 ⊆ t.2 ∧
  ∀ a, FilterMiller.code a ∈ s.2 → FilterMiller.code (t.1 ∪ a) ∈ t.2 ∧ t.1 ∪ a ∈ A

private theorem colored_path {Z A : Set (Finset ℕ)} {w : Seq}
    (hw : IsBlock w) (hz : ∀ n, w n ∈ Z) (hc : fu w ⊆ A) :
    ∃ p : ℕ → Finset ℕ × Finset ℕ, FilterMiller.code ∅ ∈ (p 0 : Finset ℕ × Finset ℕ).2 ∧
      ∀ n : ℕ, extendState Z A (p n) (p (n + 1)) := by
  let T (n : ℕ) := (Finset.range n).powerset.image
    fun (E : Finset ℕ) ↦ FilterMiller.code (E.biUnion w)
  let p (n : ℕ) := (Nat.casesOn (motive := fun _ ↦ Finset ℕ) n ∅ w, T n)
  refine ⟨p, Finset.mem_image.mpr ⟨∅, Finset.mem_powerset.mpr (Finset.empty_subset _),
    by simp⟩, fun n ↦ ⟨hw.nonempty n, ?_, hz n, ?_, ?_⟩⟩
  · cases n with
    | zero => exact fun a ha ↦ (Finset.notMem_empty a ha).elim
    | succ n => exact hw.lt (Nat.lt_succ_self n)
  · intro a ha
    obtain ⟨E,hE,rfl⟩ := Finset.mem_image.mp ha
    exact Finset.mem_image.mpr ⟨E,Finset.mem_powerset.mpr
      ((Finset.mem_powerset.mp hE).trans (Finset.range_mono n.le_succ)),rfl⟩
  intro a ha
  obtain ⟨E,hE,he⟩ := Finset.mem_image.mp ha
  change FilterMiller.code (E.biUnion w) = FilterMiller.code a at he
  obtain rfl := code_inj he
  have h : insert n E ⊆ Finset.range (n + 1) := Finset.insert_subset
    (Finset.mem_range.mpr n.lt_succ_self)
    ((Finset.mem_powerset.mp hE).trans (Finset.range_mono n.le_succ))
  exact ⟨Finset.mem_image.mpr ⟨insert n E,Finset.mem_powerset.mpr h,
    congrArg FilterMiller.code Finset.biUnion_insert⟩, hc ⟨insert n E, Finset.insert_nonempty _ _,
      Finset.biUnion_insert.symm⟩⟩

private theorem color_of_path {Z A : Set (Finset ℕ)} {p : ℕ → Finset ℕ × Finset ℕ}
    (hp : FilterMiller.code ∅ ∈ (p 0).2) (hs : ∀ n, extendState Z A (p n) (p (n + 1))) :
    fu (fun n ↦ (p (n + 1)).1) ⊆ A := by
  let w : Seq := fun n ↦ (p (n + 1)).1
  have key (n : ℕ) (E : Finset ℕ) (he : E ⊆ Finset.range n) :
      FilterMiller.code (E.biUnion w) ∈ (p n).2 ∧ (E.Nonempty → E.biUnion w ∈ A) := by
    induction n generalizing E with
    | zero =>
      obtain rfl : E = ∅ :=
        Finset.Subset.antisymm (by simpa using he) (Finset.empty_subset _)
      simpa using hp
    | succ n ih =>
      by_cases h : n ∈ E
      · have he' : E.erase n ⊆ Finset.range n := by
          intro i hi
          obtain ⟨hne,hi⟩ := Finset.mem_erase.mp hi
          have := Finset.mem_range.mp (he hi)
          exact Finset.mem_range.mpr (by omega)
        have hh := (hs n).2.2.2.2 _ (ih _ he').1
        rw [← Finset.insert_erase h,Finset.biUnion_insert]
        exact ⟨hh.1,fun _ ↦ hh.2⟩
      have he' : E ⊆ Finset.range n := by
        intro i hi
        have := Finset.mem_range.mp (he hi)
        have hne : i ≠ n := fun he ↦ h (he ▸ hi)
        exact Finset.mem_range.mpr (by omega)
      exact ⟨(hs n).2.2.2.1 (ih E he').1,(ih E he').2⟩
  rintro _ ⟨E,hE,rfl⟩
  exact (key (E.max' hE + 1) E fun i hi ↦
    Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_max' E _ hi))).2 hE

private theorem internal_color {z : Seq} {A : Set (Finset ℕ)} (hz : Fn N z)
    (ha : Real N A) {v : Seq} (hv : IsBlock v) (hb : BlockSequences.Below v z)
    (hc : fu v ⊆ A) : ∃ w : Seq, Fn N w ∧ IsBlock w ∧ BlockSequences.Below w z ∧
      fu w ⊆ A := by
  obtain ⟨k,hk⟩ := tail_fu hv hb
  let w (n : ℕ) := v (k + n)
  have hw : IsBlock w := ⟨fun _ ↦ hv.nonempty _, fun {_ _} h ↦ hv.lt (Nat.add_lt_add_left h k)⟩
  have he (n : ℕ) : w n ∈ fu z := by
    simpa [w] using hk {k + n} (Finset.singleton_nonempty _) (by simp)
  have hf : fu w ⊆ A := by
    rintro _ ⟨E,hE,rfl⟩
    exact hc ⟨E.image (k + ·),hE.image _,Finset.image_biUnion.symm⟩
  obtain ⟨p,hp,hps⟩ := colored_path hw he hf
  have hz' := real_fu hz
  obtain ⟨q,hq,hq0,hqs⟩ := path (N := N) (R := extendState (fu z) A)
    (by unfold Definable2 extendState; rdef) p hps
  refine ⟨fun n ↦ (q (n + 1)).1, (hq.app (.succ (.ofDef (.var 0)))).fst,
    block_of_succ (fun n ↦ (hqs n).1) (fun n ↦ (hqs (n + 1)).2.1),
    .of_forall fun n ↦ ?_, color_of_path (hq0.symm ▸ hp) hqs⟩
  obtain ⟨E,_,hE⟩ := (hqs n).2.2.1
  exact ⟨E,hE⟩

/-- Finite-union homogeneity holds for every coloring and reservoir of the model. -/
public theorem refine {z : ℕ → Finset ℕ} {A : Set (Finset ℕ)} (hz : Fn N z)
    (hb : IsBlock z) (ha : Real N A) :
    ∃ v, Fn N v ∧ IsBlock v ∧ BlockSequences.Below v z ∧ (fu v ⊆ A ∨ fu v ⊆ Aᶜ) := by
  obtain ⟨w,hw,hwz,hc|hc⟩ := refine_color hb A
  · obtain ⟨v,hv,hb',hvz,hv'⟩ := internal_color hz ha hw hwz hc
    exact ⟨v,hv,hb',hvz,.inl hv'⟩
  obtain ⟨v,hv,hb',hvz,hv'⟩ := internal_color hz (STerm.real (.compl (.const ha))) hw hwz hc
  exact ⟨v,hv,hb',hvz,.inr hv'⟩


private theorem chain {R : α → α → Prop}
    (hR : Definable2 N (fun x y ↦ R (de α x) (de α y)))
    (a : α) (ht : ∀ x, ∃ y, R x y) :
    ∃ q : ℕ → α, Fn N q ∧ q 0 = a ∧ ∀ n, R (q n) (q (n + 1)) := by
  choose f hf using ht
  exact path hR (Nat.rec a (fun _ ↦ f)) (fun _ ↦ hf _)

private def sparse (R : Set (ℕ × ℕ)) (z : Seq) (s t : ℕ × ℕ) :=
  s.1 < t.1 ∧ s.2 < t.2 ∧ ∀ x ∈ z t.1, ∀ y, (x,y) ∈ R → s.2 < y ∧ y < t.2

/-- Split a reservoir into two subsequences having disjoint shadows under
a locally finite relation of the model. -/
public theorem split {R : Set (ℕ × ℕ)} (hR : Real N R) (hr : locallyFinite R)
    {z : ℕ → Finset ℕ} (hz : Fn N z) (hb : IsBlock z) :
    ∃ v w, Fn N v ∧ Fn N w ∧ IsBlock v ∧ IsBlock w ∧ BlockSequences.Below v z ∧
      BlockSequences.Below w z ∧ Disjoint (shadow R (tot v)) (shadow R (tot w)) := by
  obtain ⟨q,hq,_,hs⟩ := chain (N := N) (R := sparse R z)
    (by unfold Definable2 sparse; rdef [hz.app]) (0,0) fun s ↦ by
      obtain ⟨a,ha⟩ := ((finite_Iic s.2).biUnion (fun n _ ↦ hr.2 n)).bddAbove
      let j := max a s.1 + 1
      obtain ⟨b,hb'⟩ := (Matet.shadow_finite hr (z j).finite_toSet).bddAbove
      refine ⟨(j,max b s.2 + 1), Nat.lt_succ_of_le (le_max_right _ _),
        Nat.lt_succ_of_le (le_max_right _ _), fun x hx y hy ↦ ⟨?_,?_⟩⟩
      · by_contra! h
        have hle := ha (mem_iUnion₂.mpr ⟨y,h,hy⟩)
        exact Nat.not_succ_le_self _ (((hb.le_of_mem hx).trans hle).trans (le_max_left _ _))
      exact Nat.lt_succ_of_le ((hb' (show y ∈ shadow R (z j) from ⟨x,hx,hy⟩)).trans
        (le_max_left _ _))
  have h₁ : StrictMono (fun n ↦ (q n).1) := strictMono_nat_of_lt_succ fun n ↦ (hs n).1
  have h₂ : StrictMono (fun n ↦ (q n).2) := strictMono_nat_of_lt_succ fun n ↦ (hs n).2.1
  let φ (n : ℕ) := (q (2 * n + 1)).1
  let ψ (n : ℕ) := (q (2 * n + 1 + 1)).1
  have hφ : StrictMono φ := fun i j h ↦ h₁ (show 2 * i + 1 < 2 * j + 1 by omega)
  have hψ : StrictMono ψ := fun i j h ↦ h₁ (show 2 * i + 1 + 1 < 2 * j + 1 + 1 by omega)
  refine ⟨fun n ↦ z (φ n),fun n ↦ z (ψ n), ?_, ?_, hb.subseq hφ, hb.subseq hψ,
    below_of_subseq φ, below_of_subseq ψ, disjoint_left.mpr ?_⟩
  · unfold Fn φ
    rdef [hz.app,hq.app]
  · unfold Fn ψ
    rdef [hz.app,hq.app]
  rintro y ⟨x,⟨i,hi⟩,hx⟩ ⟨x',⟨j,hj⟩,hx'⟩
  obtain ⟨ha,hb'⟩ := (hs (2 * i)).2.2 x hi y hx
  obtain ⟨hc,hd⟩ := (hs (2 * j + 1)).2.2 x' hj y hx'
  rcases le_or_gt i j with h | h
  · exact hc.not_ge (hb'.le.trans (h₂.monotone (show 2 * i + 1 ≤ 2 * j + 1 by omega)))
  exact ha.not_ge (hd.le.trans (h₂.monotone (show 2 * j + 1 + 1 ≤ 2 * i by omega)))

private theorem select {D : Set (ℕ × Finset ℕ)} (hd : Real N D)
    (hex : ∀ n k : ℕ, ∃ s, (n,s) ∈ D ∧ s.Nonempty ∧ ∀ i ∈ s, k < i) :
    ∃ z : Seq, Fn N z ∧ IsBlock z ∧ ∀ n, (n,z n) ∈ D := by
  obtain ⟨q,hq,hq0,hs⟩ := chain (N := N) (α := ℕ × Finset ℕ)
    (R := fun s t ↦ t.1 = s.1 + 1 ∧ (s.1,t.2) ∈ D ∧ t.2.Nonempty ∧
      FilterMiller.Below s.2 t.2) (by unfold Definable2; rdef) (0,∅) fun s ↦ by
      obtain ⟨t,ht,hn,h⟩ := hex s.1 (s.2.sup id)
      exact ⟨(s.1 + 1,t),rfl,ht,hn,fun i hi j hj ↦
        (Finset.le_sup (f := id) hi).trans_lt (h j hj)⟩
  have he (n : ℕ) : (q n).1 = n := by
    induction n with
    | zero => rw [hq0]
    | succ n ih => rw [(hs n).1,ih]
  exact ⟨fun n ↦ (q (n + 1)).2,(hq.app (.succ (.ofDef (.var 0)))).snd,
    block_of_succ (fun n ↦ (hs n).2.2.1) (fun n ↦ (hs (n + 1)).2.2.2), fun n ↦ by
      simpa only [he] using (hs n).2.1⟩

private def blockReq (e : ℕ → Seq) (u : ℕ → IntervalTask) (m g : ℕ → ℕ) :=
  {p : ℕ × Finset ℕ | ∀ i ≤ p.1, (∃ d : Finset ℕ,
    ∀ x, x ∈ p.2 ↔ ∃ j ∈ d, x ∈ e i j) ∧ ∀ x ∈ p.2, ∃ k, m k ≤ (u i).p x ∧
      (u i).f ((u i).p x) ≤ g (m k)}

private theorem real_req {e : ℕ → Seq} {u : ℕ → IntervalTask} {m g : ℕ → ℕ}
    (he : Fn N (fun s : ℕ × ℕ ↦ e s.1 s.2))
    (hu : Fn N (fun s : ℕ × ℕ ↦ (u s.1).p s.2))
    (hf : Fn N (fun s : ℕ × ℕ ↦ (u s.1).f s.2))
    (hm : Fn N m) (hg : Fn N g) : Real N (blockReq e u m g) := by
  have he' {a b : (ℕ → ZFSet.{u}) → ℕ} (ha : Term N a) (hb : Term N b) :
      Term N (fun ρ ↦ e (a ρ) (b ρ)) := he.app (ha.prodMk hb)
  have hp' {a b : (ℕ → ZFSet.{u}) → ℕ} (ha : Term N a) (hb : Term N b) :
      Term N (fun ρ ↦ (u (a ρ)).p (b ρ)) := hu.app (ha.prodMk hb)
  have hf' {a b : (ℕ → ZFSet.{u}) → ℕ} (ha : Term N a) (hb : Term N b) :
      Term N (fun ρ ↦ (u (a ρ)).f (b ρ)) := hf.app (ha.prodMk hb)
  apply STerm.real
  unfold blockReq
  rdef [he',hp',hf',hm.app,hg.app]


/-- If a countable system of bounds on blocks has a solution, one can be
chosen in any model containing the enumerations and interval parameters. -/
public theorem fits {e : ℕ → ℕ → Finset ℕ} {u : ℕ → IntervalTask} {m g : ℕ → ℕ}
    (he : Fn N (fun s : ℕ × ℕ ↦ e s.1 s.2))
    (hu : Fn N (fun s : ℕ × ℕ ↦ (u s.1).p s.2))
    (hf : Fn N (fun s : ℕ × ℕ ↦ (u s.1).f s.2))
    (hm : Fn N m) (hg : Fn N g) {v} (hv : Fits (range e) (range u) m g v) :
    ∃ w, Fn N w ∧ Fits (range e) (range u) m g w := by
  obtain ⟨w,hw,hb,hD⟩ := select (real_req he hu hf hm hg) fun n k ↦ by
    have h₁ := (eventually_all_finite (finite_Iic n)).mpr fun i _ ↦
      hv.2.1 _ (mem_range_self (f := e) i)
    have h₂ := (eventually_all_finite (finite_Iic n)).mpr fun i _ ↦
      hv.2.2 _ (mem_range_self (f := u) i)
    obtain ⟨a,ha⟩ := eventually_atTop.mp h₂
    obtain ⟨j,hj,h⟩ := (h₁.and (eventually_gt_atTop (max k a))).exists
    refine ⟨v j,fun i hi ↦ ⟨?_,fun x hx ↦ ha x
      (((le_max_right _ _).trans h.le).trans (hv.1.le_of_mem hx)) i hi ⟨j,hx⟩⟩,
      hv.1.nonempty j,fun _ hx ↦ ((le_max_left _ _).trans_lt h).trans_le
        (hv.1.le_of_mem hx)⟩
    obtain ⟨d,hd⟩ := hj i hi
    exact ⟨d,fun x ↦ by rw [hd,Finset.mem_biUnion]⟩
  refine ⟨w,hw,hb,?_,?_⟩
  · rintro _ ⟨i,rfl⟩
    filter_upwards [eventually_ge_atTop i] with n hn
    obtain ⟨d,hd⟩ := (hD n i hn).1
    exact ⟨d, Finset.ext fun x ↦ by rw [Finset.mem_biUnion]; exact hd x⟩
  rintro _ ⟨i,rfl⟩
  filter_upwards [eventually_ge_atTop (lo w i)] with x hx h
  obtain ⟨j,hj⟩ := h
  exact (hD j i (le_of_not_gt fun h ↦ (hb.lt_lo h hj).not_ge hx)).2 x hj

end TopologyByExample.OpenProblems.Resolved.TbeOp0723.Internal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0723.Internal

open TopologyByExample.Forcing TransitiveModel StageReflect FilterMiller MergeTree BlockSequences
open FarRelationRows (fst snd fst_pair snd_pair fst_mem snd_mem definable_fst definable_snd)

universe u
variable {N K : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel K]
  {α β : Type} [Coded α] [Coded β]

private noncomputable def read (β : Type) [Coded β] (f : ZFSet.{u}) (x : ℕ) : β :=
  de β (apply f (en x))

private theorem term_read {t : (ℕ → ZFSet.{u}) → ℕ} {f : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hf : DefTerm N f) (ht : Term N t) : Term N (fun ρ ↦ read β (f ρ) (t ρ)) := by
  have he := term_en ht
  apply Term.ofDef
  zfdef [hf,he]

private theorem code_fn {f : ℕ → β} (hf : Fn N f) :
    ∃ g ∈ omegaFunsIn N, read β g = f := by
  obtain ⟨g,hg,hgf,he⟩ := exists_selector_of_definable (M := N) omega_mem omega_mem
    (P := fun x y ↦ de β y = f (de ℕ x))
    (by unfold Definable2; rdef [hf.app])
    (fun _ _ ↦ ⟨_,en_mem_omega _,de_en _⟩)
  exact ⟨_,mem_omegaFunsIn.mpr ⟨hg,hgf⟩,funext fun n ↦ by
    simpa [read] using he _ (en_mem_omega n)⟩

private theorem fn_up {f : ℕ → β} (hs : K ⊆ N) (hf : Fn K f) : Fn N f := by
  obtain ⟨g,hg,rfl⟩ := code_fn hf
  exact fn_apply (hs (mem_omegaFunsIn.mp hg).1)

private theorem def_fst {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm N t) :
    DefTerm N (fun ρ ↦ fst (t ρ)) := .app1 definable_fst (fun _ ↦ fst_mem) ht

private theorem def_snd {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm N t) :
    DefTerm N (fun ρ ↦ snd (t ρ)) := .app1 definable_snd (fun _ ↦ snd_mem) ht

private theorem fn_bound {z : Seq} {t : IntervalTask} (hz : Fn N z)
    (hf : Fn N t.f) (hp : Fn N t.p) : Fn N (t.bound z) := by
  have h : Definable2 N (fun a b ↦ (∀ x ∈ z (de ℕ b), t.f (t.p x) ≤ de ℕ a) ∧
      ∀ k, (∀ x ∈ z (de ℕ b), t.f (t.p x) ≤ k) → de ℕ a ≤ k) := by
    unfold Definable2
    rdef [hz.app,hf.app,hp.app]
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h₁,h₂⟩ ↦ ?_,fun he ↦ ?_⟩
  · exact le_antisymm (h₂ _ fun _ hx ↦ Finset.le_sup (f := t.f ∘ t.p) hx)
      (Finset.sup_le h₁)
  beta_reduce
  rw [he]
  exact ⟨fun _ hx ↦ Finset.le_sup (f := t.f ∘ t.p) hx,fun _ h ↦ Finset.sup_le h⟩

private theorem def_block : Definable1 N (fun z ↦ IsBlock (read (Finset ℕ) z)) := by
  have hd : Definable1 N (fun z ↦ (∀ i, (read (Finset ℕ) z i).Nonempty) ∧
      ∀ i j : ℕ, i < j → FilterMiller.Below (read (Finset ℕ) z i) (read (Finset ℕ) z j)) := by
    unfold Definable1
    rdef [term_read, DefTerm.var]
  exact hd.of_iff fun _ _ ↦ ⟨fun h ↦ ⟨h.1, fun {_ _} ↦ h.2 _ _⟩,
    fun h ↦ ⟨h.nonempty, fun _ _ h' ↦ h.lt h'⟩⟩

private theorem def_below : Definable2 N (fun z w ↦
    BlockSequences.Below (read (Finset ℕ) z) (read (Finset ℕ) w)) := by
  have h : Definable2 N (fun z w ↦ ∃ k, ∀ n, k ≤ n → ∃ E : Finset ℕ,
      ∀ x, x ∈ read (Finset ℕ) z n ↔ ∃ i ∈ E, x ∈ read (Finset ℕ) w i) := by
    unfold Definable2
    rdef [term_read, DefTerm.var]
  refine h.of_iff fun ρ _ ↦ ?_
  simp only [BlockSequences.Below, eventually_atTop, Finset.ext_iff, Finset.mem_biUnion]

private theorem def_inc : Definable1 N (fun p ↦ StrictMono (read ℕ p)) := by
  have h : Definable1 N (fun p ↦ ∀ i j, i < j → read ℕ p i < read ℕ p j) := by
    unfold Definable1
    rdef [term_read, DefTerm.var]
  exact h.of_iff fun _ _ ↦ ⟨fun h {_ _} ↦ h _ _,fun h _ _ hij ↦ h hij⟩

private theorem def_colors : Definable2 N (fun z a ↦ fu (read (Finset ℕ) z) ⊆
    rd (Finset ℕ) a ∨ fu (read (Finset ℕ) z) ⊆ (rd (Finset ℕ) a)ᶜ) := by
  have h : STerm N (fun ρ ↦ fu (read (Finset ℕ) (ρ 0))) := by
    unfold STerm fu
    simp only [mem_ofPred_eq,Finset.ext_iff,Finset.mem_biUnion]
    rdef [term_read,DefTerm.var]
  unfold Definable2
  rdef [h]

private theorem def_shadow {U : ZFSet.{u}} (hu : U ∈ N) :
    Definable2 N (fun z r ↦ st (shadow (rd (ℕ × ℕ) r) (tot (read (Finset ℕ) z))) ∉ U) := by
  apply DefinablePred.not
  apply STerm.memFam _ hu
  unfold shadow tot
  rdef [term_read,DefTerm.var]

private theorem def_finite :
    Definable1 N (fun r ↦ locallyFinite (rd (ℕ × ℕ) r)) := by
  have hd : Definable1 N (fun r ↦
      (∀ x, ∃ k, ∀ n, (x,n) ∈ rd (ℕ × ℕ) r → n ≤ k) ∧
      (∀ n, ∃ k, ∀ x, (x,n) ∈ rd (ℕ × ℕ) r → x ≤ k)) := by
    unfold Definable1
    rdef
  refine hd.of_iff fun ρ _ ↦ ⟨fun ⟨h₁,h₂⟩ ↦ ⟨?_,?_⟩,
    fun h ↦ ⟨fun i ↦ (h.1 i).bddAbove,fun j ↦ (h.2 j).bddAbove⟩⟩
  · intro i
    obtain ⟨k,hk⟩ := h₁ i
    exact (finite_Iic k).subset fun _ hx ↦ hk _ hx
  intro i
  obtain ⟨k,hk⟩ := h₂ i
  exact (finite_Iic k).subset fun _ hx ↦ hk _ hx


open MillerReflect

/-- Intermediate models for a special stage, with the gap sets indexed by
their stages of introduction. The covering assumption concerns a sequence
of old functions whose enumeration is only available in the last model. -/
public structure Levels (N : Set ZFSet.{u}) [TransitiveModel N] (κ d : ZFSet.{u}) where
  /-- The intermediate models. -/
  M : ZFSet.{u} → Set ZFSet.{u}
  /-- These models are transitive. -/
  tm : ∀ i, TransitiveModel (M i)
  /-- The length belongs to the last model. -/
  length : κ ∈ N
  /-- The length is an ordinal. -/
  ord : κ.IsOrdinal
  /-- Every countable set of stages in the model is bounded. -/
  cof : CountablyBounded N κ
  /-- The list of gap sets belongs to the last model. -/
  gaps : d ∈ N
  /-- Models are nested. -/
  mono : ∀ i ∈ κ, ∀ j ∈ κ, i ⊆ j → M i ⊆ M j
  /-- Each is included in the last model. -/
  sub : ∀ i ∈ κ, M i ⊆ N
  /-- All functions in the last model occur earlier. -/
  late : ∀ f ∈ omegaFunsIn N, ∃ i ∈ κ, f ∈ M i
  /-- A definable test for belonging to an earlier model on functions. -/
  old : ZFSet.{u} → ZFSet.{u} → Prop
  /-- Definability of that test. -/
  test : Definable2 N old
  /-- The test recognizes exactly the earlier functions. -/
  spec : ∀ i ∈ κ, ∀ f ∈ omegaFunsIn N, old i f ↔ f ∈ M i
  /-- Countable collections of functions in one earlier model can be
  eventually bounded in that model. -/
  bound : ∀ i ∈ κ, ∀ h : ℕ → ℕ → ℕ, Fn N (fun s : ℕ × ℕ ↦ h s.1 s.2) →
    (∀ k, Fn (M i) (h k)) → ∃ g, Fn (M i) g ∧ ∀ k, ∀ᶠ n in atTop, h k n ≤ g n
  /-- The induction hypothesis on intervals for the initial segments. -/
  intervals : ∀ i ∈ κ, ∀ j ∈ κ, i ⊆ j → ∀ f : ℕ → ℕ, Fn (M i) f →
    ∃ p, Fn (M j) p ∧ StrictMono p ∧
      ∀ a ∈ j, i ⊆ a → Covers f p (rd ℕ (apply d a))

attribute [local instance] Levels.tm

variable {κ d : ZFSet.{u}} {F : Finset ZFSet.{u}}

private theorem least_stage {P : ZFSet.{u} → Prop} (ho : κ.IsOrdinal)
    (h : ∃ a ∈ κ, P a) : ∃ a ∈ κ, P a ∧ ∀ b ∈ κ, P b → a ⊆ b := by
  obtain ⟨a,ha,h⟩ := h
  induction a using ZFSet.inductionOn with
  | _ a ih =>
    by_cases he : ∃ b ∈ a, P b
    · obtain ⟨b,hb,h⟩ := he
      exact ih b hb (ho.isTransitive _ ha hb) h
    exact ⟨a,ha,h,fun b hb h ↦ ((ho.mem hb).mem_or_subset (ho.mem ha)).resolve_left
      fun hh ↦ he ⟨b,hh,h⟩⟩

namespace Levels

variable (S : Levels N κ d)

private theorem late_fn {f : ℕ → β} (hf : Fn N f) :
    ∃ i ∈ κ, Fn (S.M i) f := by
  obtain ⟨g,hg,rfl⟩ := code_fn hf
  obtain ⟨i,hi,h⟩ := S.late g hg
  exact ⟨i,hi,fn_apply h⟩

private theorem late_real {B : Set α} (hb : Real N B) :
    ∃ i ∈ κ, Real (S.M i) B := by
  classical
  let f (n : ℕ) := if Coded.dec n ∈ B then 1 else 0
  have hf : Fn N f := by
    unfold Fn f
    rdef [Term.dec]
  obtain ⟨i,hi,hf'⟩ := S.late_fn hf
  refine ⟨i,hi,?_⟩
  have he : B = {a | f (Coded.enc a) = 1} := by ext a; simp [f]
  rw [he]
  apply STerm.real
  rdef [hf'.app, Term.enc]

private theorem later {f : ℕ → β} {a} (ha : a ∈ κ) (hf : Fn N f) :
    ∃ i ∈ κ, a ⊆ i ∧ Fn (S.M i) f := by
  obtain ⟨i,hi,h⟩ := S.late_fn hf
  rcases (S.ord.mem hi).mem_or_subset (S.ord.mem ha) with h'|h'
  · exact ⟨a,ha,fun _ h ↦ h,fn_up (S.mono i hi a ha ((S.ord.mem ha).subset_of_mem h')) h⟩
  exact ⟨i,hi,h',h⟩

private theorem later_real {A : Set α} {a} (ha : a ∈ κ) (hf : Real N A) :
    ∃ i ∈ κ, a ⊆ i ∧ Real (S.M i) A := by
  obtain ⟨i,hi,h⟩ := S.late_real hf
  rcases (S.ord.mem hi).mem_or_subset (S.ord.mem ha) with h'|h'
  · exact ⟨a,ha,fun _ h ↦ h,S.mono i hi a ha ((S.ord.mem ha).subset_of_mem h') h⟩
  exact ⟨i,hi,h',h⟩

end Levels

/-- The reservoir of a coded tower entry. -/
public noncomputable def block (y : ZFSet.{u}) := read (Finset ℕ) (fst (snd y))
private noncomputable def index (y : ZFSet.{u}) := read ℕ (fst (snd (snd y)))
private noncomputable def task (y : ZFSet.{u}) := read ℕ (snd (snd (snd y)))

private def onSupport (z y a : ZFSet.{u}) : Prop :=
  ∀ᶠ x in atTop, x ∈ tot (block z) → Icc (index y x) (task y (index y x)) ⊆ rd ℕ a

private theorem def_on : Definable3 N onSupport := by
  have h : Definable3 N (fun z y a ↦ ∃ k, ∀ x, k ≤ x →
      (∃ i, x ∈ block z i) → ∀ n, index y x ≤ n ∧ n ≤ task y (index y x) → n ∈ rd ℕ a) := by
    unfold Definable3 block index task
    rdef [term_read,def_fst,def_snd,DefTerm.var]
  refine h.of_iff fun _ _ ↦ ?_
  simp only [onSupport, eventually_atTop]
  rfl

private def coversCode (y a : ZFSet.{u}) : Prop :=
  Covers (task y) (index y) (rd ℕ a)

private theorem def_covers : Definable2 N coversCode := by
  have h : Definable2 N (fun y a ↦ ∃ k, ∀ x, k ≤ x →
      ∀ n, index y x ≤ n ∧ n ≤ task y (index y x) → n ∈ rd ℕ a) := by
    unfold Definable2 index task
    rdef [term_read,def_fst,def_snd,DefTerm.var]
  refine h.of_iff fun _ _ ↦ ?_
  simp only [coversCode, Covers, eventually_atTop]
  rfl

private def supported (z a : ZFSet.{u}) : Prop :=
  ∀ᶠ x in atTop, x ∈ tot (block z) → x ∈ rd ℕ a

private theorem def_supported : Definable2 N supported := by
  have h : Definable2 N (fun z a ↦ ∃ k, ∀ x, k ≤ x →
      (∃ i, x ∈ block z i) → x ∈ rd ℕ a) := by
    unfold Definable2 block
    rdef [term_read,def_fst,def_snd,DefTerm.var]
  refine h.of_iff fun _ _ ↦ ?_
  simp only [supported, eventually_atTop]
  rfl

private def escapes (F : Finset ZFSet.{u}) (z r : ZFSet.{u}) : Prop :=
  ∀ U ∈ F, st (shadow (rd (ℕ × ℕ) r) (tot (read (Finset ℕ) z))) ∉ U

private theorem def_escapes (hf : ∀ U ∈ F, U ∈ N) : Definable2 N (escapes F) := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    have he : escapes (∅ : Finset ZFSet.{u}) = fun _ _ ↦ True := by
      funext z r
      simp [escapes]
    rw [he]
    zfdef
  | @insert U F _ ih =>
    have hU := hf U (Finset.mem_insert_self _ _)
    have h := ih fun V h ↦ hf V (Finset.mem_insert_of_mem h)
    refine ((def_shadow hU).and h).of_iff fun _ _ ↦ ?_
    simp [escapes]


private theorem real_shadow {R : Set (ℕ × ℕ)} {z : Seq}
    (hr : Real N R) (hz : Fn N z) : Real N (shadow R (tot z)) := by
  apply STerm.real
  unfold shadow tot
  rdef [hz.app]

private theorem real_mem {X : Set α} (hx : Real N X) :
    st X ∈ powersetIn N ZFSet.omega :=
  (mem_powersetIn omega_mem).mpr ⟨hx, st_subset X⟩

private theorem disjoint_not {U : ZFSet.{u}} (hu : Ultra N U) {A B : Set ℕ}
    (ha : st A ∈ U) (hb : st B ∈ U) (h : (A ∩ B).Finite) : False := by
  obtain ⟨b,hb'⟩ := h.bddAbove
  obtain ⟨x,hx,hbx⟩ := (hu.2.1 _ (hu.2.2.1 _ ha _ hb)).2 _ (zfNat_mem_omega b)
  obtain ⟨hx,hy⟩ := ZFSet.mem_inter.mp hx
  obtain ⟨n,hn,rfl⟩ := mem_st.mp hx
  exact (zfNat_mem_iff.mp hbx).not_ge (hb' (show n ∈ A ∩ B from ⟨hn,en_mem_st.mp hy⟩))

private theorem avoid_lower {U : ZFSet.{u}} (hu : Ultra N U) {R : Set (ℕ × ℕ)}
    (hr : Real N R) (hR : locallyFinite R) {z w : Seq} (hz : Fn N z) (hw : IsBlock w)
    (hl : BlockSequences.Below w z) (hs : st (shadow R (tot z)) ∉ U) :
    st (shadow R (tot w)) ∉ U := by
  intro h
  have h' : st (shadow R (tot z))ᶜ ∈ U := by
    have hh := (hu.2.2.2.2 _ (real_mem (real_shadow hr hz))).resolve_left hs
    convert hh using 1
    ext x
    simp only [ZFSet.mem_sdiff,st,ZFSet.mem_sep,mem_compl_iff]
    tauto
  obtain ⟨k,hk⟩ := eventually_atTop.mp (hl.tot hw)
  refine disjoint_not hu h h' (((finite_Iio k).biUnion fun i _ ↦ hR.1 i).subset ?_)
  rintro n ⟨⟨x,hx,hxn⟩,hne⟩
  exact mem_iUnion₂.mpr ⟨x, lt_of_not_ge fun h ↦ hne ⟨x,hk _ h hx,hxn⟩, hxn⟩

private theorem thin {F : Finset ZFSet.{u}} (hs : K ⊆ N) (hf : ∀ U ∈ F, Ultra N U)
    {R : Set (ℕ × ℕ)} (hr : Real K R) {z : Seq} (hz : Fn K z) (hb : IsBlock z) :
    ∃ v, Fn K v ∧ IsBlock v ∧ BlockSequences.Below v z ∧
      (locallyFinite R → ∀ U ∈ F, st (shadow R (tot v)) ∉ U) := by
  classical
  by_cases hR : locallyFinite R
  · induction F using Finset.induction_on with
    | empty => exact ⟨_,hz,hb,.refl z,by simp⟩
    | @insert U F _ ih =>
      obtain ⟨x,hx,hxb,hxz,havoid⟩ := ih (fun _ h ↦ hf _ (Finset.mem_insert_of_mem h))
      obtain ⟨v,w,hv,hw,hvb,hwb,hvx,hwx,hd⟩ := split hr hR hx hxb
      obtain ⟨t,ht,htb,htx,htu⟩ : ∃ t, Fn K t ∧ IsBlock t ∧ BlockSequences.Below t x ∧
          st (shadow R (tot t)) ∉ U := by
        by_cases he : st (shadow R (tot v)) ∈ U
        · refine ⟨w,hw,hwb,hwx,fun h ↦ disjoint_not
            (hf U (Finset.mem_insert_self _ _)) he h ?_⟩
          rw [disjoint_iff_inter_eq_empty.mp hd]
          exact finite_empty
        exact ⟨v,hv,hvb,hvx,he⟩
      refine ⟨t,ht,htb,htx.trans hxb htb hxz,fun _ V hV ↦ ?_⟩
      rcases Finset.mem_insert.mp hV with rfl|h
      · exact htu
      exact avoid_lower (hf V hV) (hs hr) hR (fn_up hs hx) htb htx (havoid hR _ h)
  exact ⟨_,hz,hb,.refl z,fun h ↦ (hR h).elim⟩

private noncomputable def values (N : Set ZFSet.{u}) [TransitiveModel N] (κ : ZFSet.{u}) :=
  ZFSet.prod κ (ZFSet.prod (omegaFunsIn N) (ZFSet.prod (omegaFunsIn N) (omegaFunsIn N)))

private theorem val_parts {y : ZFSet.{u}} (hy : y ∈ values N κ) :
    fst y ∈ κ ∧ fst (snd y) ∈ omegaFunsIn N ∧ fst (snd (snd y)) ∈ omegaFunsIn N ∧
      snd (snd (snd y)) ∈ omegaFunsIn N := by
  obtain ⟨i,hi,v,hv,rfl⟩ := ZFSet.mem_prod.mp hy
  obtain ⟨z,hz,t,ht,rfl⟩ := ZFSet.mem_prod.mp hv
  obtain ⟨p,hp,f,hf,rfl⟩ := ZFSet.mem_prod.mp ht
  simpa only [fst_pair,snd_pair] using And.intro hi ⟨hz,hp,hf⟩

private structure Schedule where
  list : ZFSet.{u}
  color : ZFSet.{u}
  stage : ZFSet.{u}

private def Ready (S : Levels N κ d) (y : ZFSet.{u}) : Prop :=
  S.old (fst y) (fst (snd y)) ∧ S.old (fst y) (fst (snd (snd y))) ∧
  S.old (fst y) (snd (snd (snd y))) ∧ IsBlock (block y) ∧ StrictMono (index y) ∧
  ∀ a ∈ fst y, supported y (apply d a) ∧
    (S.old a (snd (snd (snd y))) → coversCode y (apply d a))

private def After (S : Levels N κ d) (y v : ZFSet.{u}) : Prop :=
  fst v ⊆ fst y ∧ BlockSequences.Below (block y) (block v) ∧
  ∀ a ∈ fst y, S.old a (snd (snd (snd v))) → onSupport y v (apply d a)

private def Step (S : Levels N κ d) (F : Finset ZFSet.{u}) (e : Schedule.{u})
    (a r y : ZFSet.{u}) : Prop :=
  Ready S y ∧ (∀ i ∈ a, After S y (apply r i)) ∧
  apply e.stage a ∈ fst y ∧ snd (snd (snd y)) = apply e.list a ∧
  (fu (block y) ⊆ rd (Finset ℕ) (apply e.color a) ∨
    fu (block y) ⊆ (rd (Finset ℕ) (apply e.color a))ᶜ) ∧
  (locallyFinite (rd (ℕ × ℕ) (apply e.color a)) →
    escapes F (fst (snd y)) (apply e.color a))

private theorem def_ready (S : Levels N κ d) : Definable1 N (Ready S) := by
  have h := S.test
  have hd := S.gaps
  unfold Ready block index
  zfdef [h,def_block,def_inc,def_supported,def_covers]
  all_goals rdef [def_fst,def_snd,DefTerm.var]

private theorem def_after (S : Levels N κ d) : Definable2 N (After S) := by
  have h := S.test
  have hd := S.gaps
  unfold After block
  zfdef [h,def_below,def_on]
  all_goals rdef [def_fst,def_snd,DefTerm.var]

private theorem def_step (S : Levels N κ d) (hf : ∀ U ∈ F, U ∈ N) {e : Schedule.{u}}
    (hl : e.list ∈ N) (hc : e.color ∈ N) (hs : e.stage ∈ N) : Definable3 N (Step S F e) := by
  unfold Step block
  zfdef [def_ready S,def_after S,def_colors,def_finite,def_escapes hf]
  all_goals rdef [def_fst,def_snd,DefTerm.var]


private theorem omega_up {f : ZFSet.{u}} (hs : K ⊆ N) (hf : f ∈ omegaFunsIn K) :
    f ∈ omegaFunsIn N :=
  mem_omegaFunsIn.mpr ⟨hs (mem_omegaFunsIn.mp hf).1,(mem_omegaFunsIn.mp hf).2⟩

private theorem values_mem (S : Levels N κ d) : values N κ ∈ N :=
  prod_mem S.length (prod_mem omegaFunsIn_mem (prod_mem omegaFunsIn_mem omegaFunsIn_mem))

private theorem dummy (S : Levels N κ d) :
    ∃ y ∈ values N κ, Ready S y ∧ (index y = id ∧ task y = id) ∧ ∀ z, Ready S z → After S z y := by
  obtain ⟨a,ha,_⟩ := S.cof ∅ (empty_mem N) (ZFSet.empty_subset _)
    (hasInjectionIn_of_subset (empty_mem N) (ZFSet.empty_subset _))
  have h0 : ∅ ∈ κ := ZFSet.isOrdinal_empty.mem_of_subset_of_mem S.ord (ZFSet.empty_subset _) ha
  have hb : Fn (S.M ∅) (fun n : ℕ ↦ ({n} : Finset ℕ)) := by
    have h : (fun n : ℕ ↦ ({n} : Finset ℕ)) = fun n ↦ insert n ∅ := by ext; simp
    rw [h]
    unfold Fn
    rdef
  obtain ⟨b,hb,hbe⟩ := code_fn hb
  obtain ⟨f,hf,hfe⟩ := code_fn (f := (id : ℕ → ℕ)) (N := S.M ∅) (Term.ofDef (.var 0))
  have hb' := omega_up (S.sub _ h0) hb
  have hf' := omega_up (S.sub _ h0) hf
  refine ⟨ZFSet.pair ∅ (ZFSet.pair b (ZFSet.pair f f)),
    ZFSet.pair_mem_prod.mpr ⟨h0,ZFSet.pair_mem_prod.mpr
      ⟨hb', ZFSet.pair_mem_prod.mpr ⟨hf',hf'⟩⟩⟩,?_,?_,?_⟩
  · simp only [Ready,block,index,fst_pair,snd_pair,hbe,hfe]
    have ho := (S.spec _ h0 _ hf').mpr (mem_omegaFunsIn.mp hf).1
    exact ⟨(S.spec _ h0 _ hb').mpr (mem_omegaFunsIn.mp hb).1,ho,ho,
      ⟨fun _ ↦ Finset.singleton_nonempty _,by simp⟩,strictMono_id,
      fun i hi ↦ (ZFSet.notMem_empty _ hi).elim⟩
  · simp [index,task,hfe]
  intro z hz
  simp only [After,onSupport,block,index,task,fst_pair,snd_pair,hbe,hfe]
  refine ⟨ZFSet.empty_subset _,.of_forall fun n ↦ ⟨block z n,by ext; simp [block]⟩,fun i hi _ ↦ ?_⟩
  filter_upwards [(hz.2.2.2.2.2 i hi).1] with x hx h
  simpa using hx h

private theorem After.refl {S : Levels N κ d} {y} (h : Ready S y) : After S y y := by
  refine ⟨fun _ h ↦ h, .refl _,fun a ha ho ↦ ?_⟩
  filter_upwards [(h.2.2.2.2.2 a ha).2 ho] with x hx _
  exact hx

private structure History (S : Levels N κ d) (T : ZFSet.{u}) : Prop where
  mem : T ∈ N
  count : IsCountableIn N T
  nz : ∃ y ∈ T, index y = id ∧ task y = id
  sub : T ⊆ values N κ
  ready : ∀ y ∈ T, Ready S y
  chain : ∀ y ∈ T, ∀ z ∈ T, After S y z ∨ After S z y

private theorem history (S : Levels N κ d) (F : Finset ZFSet.{u}) (e : Schedule.{u})
    {a r} (ha : a ∈ aleph1In N) (hr : r ∈ N) (hrf : ZFSet.IsFunc a (values N κ) r)
    (hrs : ∀ i ∈ a, Step S F e i (restrict r i) (apply r i)) :
    ∃ T, History S T ∧ ∀ i ∈ a, apply r i ∈ T := by
  obtain ⟨y,hy,hy',hid,hd⟩ := dummy S
  have hym := trans (values_mem S) hy
  have ha' := trans aleph1In_mem ha
  have hrc := isCountableIn_ran ha' (isCountableIn_of_mem_aleph1In ha) hr hrf
  have hval {z} (hz : z ∈ ran r) : ∃ i ∈ a, z = apply r i := by
    obtain ⟨i,hi⟩ := mem_ran.mp hz
    exact ⟨i,(ZFSet.pair_mem_prod.mp (hrf.1 hi)).1,
      (apply_eq_of_mem (isFunction_of_isFunc hrf) hi).symm⟩
  have hready (z) (hz : z ∈ insert y (ran r)) : Ready S z := by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | h
    · exact hy'
    obtain ⟨i,hi,rfl⟩ := hval h
    exact (hrs i hi).1
  refine ⟨insert y (ran r),⟨insert_mem hym (ran_mem hr),
    isCountableIn_insert hym (ran_mem hr) hrc,⟨_,ZFSet.mem_insert _ _,hid⟩,
    ?_,hready,?_⟩,fun i hi ↦ ZFSet.mem_insert_of_mem _
      (mem_ran.mpr ⟨i,pair_apply_mem (isFunction_of_isFunc hrf)
        ((dom_eq_of_isFunc hrf).symm ▸ hi)⟩)⟩
  · intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact hy
    obtain ⟨i,hi,rfl⟩ := hval hz
    exact apply_mem_codomain hrf hi
  intro z hz w hw
  rcases ZFSet.mem_insert_iff.mp hz with rfl|hz'
  · exact .inr (hd _ (hready _ hw))
  rcases ZFSet.mem_insert_iff.mp hw with rfl|hw'
  · exact .inl (hd _ (hready _ hz))
  obtain ⟨i,hi,rfl⟩ := hval hz'
  obtain ⟨j,hj,rfl⟩ := hval hw'
  have step {i j} (hi : i ∈ a) (hj : j ∈ a) (h : i ∈ j) :
      After S (apply r j) (apply r i) := by
    have he := (hrs j hj).2.1 i h
    rwa [apply_restrict (isFunction_of_isFunc hrf) ((dom_eq_of_isFunc hrf).symm ▸ hi) h] at he
  have ho := isOrdinal_aleph1In.mem ha
  rcases (ho.mem hi).mem_trichotomous (ho.mem hj) with h|rfl|h
  · exact .inr (step hi hj h)
  · exact .inl (After.refl (hrs _ hi).1)
  exact .inl (step hj hi h)

namespace History

variable {S : Levels N κ d} {T : ZFSet.{u}} (H : History S T)

private theorem stage {y} (hy : y ∈ T) (H : History S T) : fst y ∈ κ :=
  (val_parts (H.sub hy)).1

include H in
private theorem sup_stage : ∃ δ ∈ κ, (∀ y ∈ T, fst y ⊆ δ) ∧
    ∀ a ∈ δ, ∃ y ∈ T, a ∈ fst y := by
  obtain ⟨b,hb,h⟩ := S.cof.bound S.length H.mem H.count (P := fun y a ↦ a = fst y)
    (by zfdef [definable_fst]) (fun y hy ↦ ⟨_,H.stage hy,rfl⟩)
  obtain ⟨δ,hδ,hb',hl⟩ := least_stage S.ord (P := fun i ↦ ∀ y ∈ T, fst y ⊆ i)
    ⟨b,hb,fun y hy ↦ by
      obtain ⟨_,hi,rfl⟩ := h y hy
      exact (S.ord.mem hb).subset_of_mem hi⟩
  refine ⟨δ,hδ,hb',fun a ha ↦ ?_⟩
  by_contra! hh
  have ha' := S.ord.isTransitive _ hδ ha
  exact ZFSet.mem_irrefl _ (hl _ ha' (fun y hy ↦
    ((S.ord.mem ha').mem_or_subset (S.ord.mem (H.stage hy))).resolve_left (hh y hy)) ha)

end History

private def Table (N : Set ZFSet.{u}) (e : ℕ → Seq) (u : ℕ → IntervalTask) : Prop :=
  Fn N (fun s : ℕ × ℕ ↦ (e s.1 s.2,(u s.1).p s.2,(u s.1).f s.2))

private theorem Table.blockFn {e : ℕ → Seq} {u : ℕ → IntervalTask} (h : Table N e u) :
    Fn N (fun s : ℕ × ℕ ↦ e s.1 s.2) := by
  unfold Table Fn at h
  exact Term.fst h

private theorem Table.indexFn {e : ℕ → Seq} {u : ℕ → IntervalTask} (h : Table N e u) :
    Fn N (fun s : ℕ × ℕ ↦ (u s.1).p s.2) := by
  unfold Table Fn at h
  exact Term.fst (Term.snd h)

private theorem Table.taskFn {e : ℕ → Seq} {u : ℕ → IntervalTask} (h : Table N e u) :
    Fn N (fun s : ℕ × ℕ ↦ (u s.1).f s.2) := by
  unfold Table Fn at h
  exact Term.snd (Term.snd h)

private theorem Table.bounds {e : ℕ → Seq} {u : ℕ → IntervalTask} (h : Table N e u) :
    Fn N (fun s : ℕ × ℕ ↦ (u s.1.unpair.1).bound (e s.1.unpair.2) s.2) := by
  have hF {a b : (ℕ → ZFSet.{u}) → ℕ} (ha : Term N a) (hb : Term N b) :
      Term N (fun ρ ↦ (u (a ρ).unpair.1).f ((u (a ρ).unpair.1).p (b ρ))) := by
    have ht := (Term.dec (α := ℕ × ℕ) ha).fst
    exact h.taskFn.app (ht.prodMk (h.indexFn.app (ht.prodMk hb)))
  have hZ {s : (ℕ → ZFSet.{u}) → ℕ × ℕ} (hs : Term N s) :
      Term N (fun ρ ↦ e (s ρ).1.unpair.2 (s ρ).2) :=
    h.blockFn.app (((Term.dec (α := ℕ × ℕ) hs.fst).snd).prodMk hs.snd)
  let Z (s : ℕ × ℕ) := e s.1.unpair.2 s.2
  let F (n : ℕ) (x : ℕ) := (u n.unpair.1).f ((u n.unpair.1).p x)
  have hd : Definable2 N (fun a b ↦
      (∀ x ∈ Z (de (ℕ × ℕ) b), F (de (ℕ × ℕ) b).1 x ≤ de ℕ a) ∧
      ∀ k, (∀ x ∈ Z (de (ℕ × ℕ) b), F (de (ℕ × ℕ) b).1 x ≤ k) → de ℕ a ≤ k) := by
    unfold Definable2 Z F
    rdef [hF,hZ]
  refine hd.of_iff fun ρ _ ↦ ⟨fun ⟨h₁,h₂⟩ ↦ ?_,fun he ↦ ?_⟩
  · exact le_antisymm (h₂ _ fun _ hx ↦ Finset.le_sup (f := F _) hx) (Finset.sup_le h₁)
  beta_reduce
  rw [he]
  exact ⟨fun _ hx ↦ Finset.le_sup (f := F _) hx,fun _ h ↦ Finset.sup_le h⟩

private theorem Table.later {e : ℕ → Seq} {u : ℕ → IntervalTask} (h : Table N e u)
    (S : Levels N κ d) {a} (ha : a ∈ κ) : ∃ i ∈ κ, a ⊆ i ∧ Table (S.M i) e u := by
  let t (s : ℕ × ℕ) := (e s.1 s.2,(u s.1).p s.2,(u s.1).f s.2)
  have ht : Fn N t := h
  obtain ⟨i,hi,ha',h'⟩ := S.later ha (f := fun n ↦ t (Coded.dec n))
    (ht.app (.dec (.ofDef (.var 0))))
  refine ⟨i,hi,ha',?_⟩
  have hm := h'.app (Term.enc (Term.ofDef (α := ℕ × ℕ) (.var 0)))
  simp only [Coded.dec_enc] at hm
  exact hm

private noncomputable def it (y : ZFSet.{u}) (h : StrictMono (index y)) : IntervalTask :=
  ⟨task y,index y,h⟩

namespace History

variable {S : Levels N κ d} {T : ZFSet.{u}} (H : History S T)

include H in
private theorem enumeration :
    ∃ v : ℕ → ZFSet.{u}, (∀ i, v i ∈ T) ∧ (∀ y ∈ T, ∃ i, v i = y) ∧
    ∀ h : ∀ i, StrictMono (index (v i)), Table N (fun i ↦ block (v i))
      (fun i ↦ it (v i) (h i)) := by
  obtain ⟨y,hy,_⟩ := H.nz
  obtain ⟨g,hg,hgf,hgs⟩ := hasSurjectionIn_of_hasInjectionIn H.mem omega_mem hy H.count
  refine ⟨fun i ↦ apply g (en i), fun i ↦ apply_mem_codomain hgf (en_mem_omega i),
    fun x hx ↦ ?_,fun h ↦ ?_⟩
  · obtain ⟨k,hk,he⟩ := hgs _ hx
    exact ⟨de ℕ k, by beta_reduce; rw [en_de hk,apply_eq_of_mem (isFunction_of_isFunc hgf) he]⟩
  have hd : Term N (fun ρ ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have he := DefTerm.apply (.const hg) (term_en hd.fst)
  exact Term.prodMk (term_read (def_fst (def_snd he)) hd.snd)
    (.prodMk (term_read (def_fst (def_snd (def_snd he))) hd.snd)
      (term_read (def_snd (def_snd (def_snd he))) hd.snd))

private theorem ready_in (H : History S T) {δ} (hδ : δ ∈ κ) {y} (hy : y ∈ T)
    (h : fst y ⊆ δ) : Fn (S.M δ) (block y) ∧ Fn (S.M δ) (index y) ∧ Fn (S.M δ) (task y) := by
  obtain ⟨hyκ,hz,hp,hf⟩ := val_parts (H.sub hy)
  obtain ⟨hz',hp',hf',_⟩ := H.ready _ hy
  have hm := S.mono _ hyκ _ hδ h
  exact ⟨fn_apply (hm ((S.spec _ hyκ _ hz).mp hz')),
    fn_apply (hm ((S.spec _ hyκ _ hp).mp hp')),fn_apply (hm ((S.spec _ hyκ _ hf).mp hf'))⟩


private def Admissible (S : Levels N κ d) (T γ : ZFSet.{u}) (v : Seq) : Prop :=
  IsBlock v ∧ (∀ a ∈ γ, IntervalTask.unit.On v (rd ℕ (apply d a))) ∧
  ∀ y ∈ T, fst y ⊆ γ ∧ BlockSequences.Below v (block y) ∧
    ∀ a ∈ γ, S.old a (snd (snd (snd y))) →
      ∀ᶠ x in atTop, x ∈ tot v → Icc (index y x) (task y (index y x)) ⊆ rd ℕ (apply d a)

private theorem Admissible.down {v w : Seq} {γ}
    (ha : Admissible S T γ v) (hw : IsBlock w) (hl : BlockSequences.Below w v) :
    Admissible S T γ w := by
  refine ⟨hw,fun a h ↦ IntervalTask.down (ha.2.1 a h) hw hl,fun y hy ↦ ?_⟩
  obtain ⟨hs,hb,h⟩ := ha.2.2 y hy
  refine ⟨hs,hl.trans ha.1 hw hb,fun a h' ho ↦ ?_⟩
  filter_upwards [h a h' ho,hl.tot hw] with x hx he h
  exact hx (he h)

include H in
private theorem lower {b} (hb : b ∈ κ) :
    ∃ γ ∈ κ, b ⊆ γ ∧ ∃ w, Fn (S.M γ) w ∧ Admissible S T γ w := by
  obtain ⟨δ,hδ,hd,hco⟩ := H.sup_stage
  obtain ⟨v,hv,hv',ht⟩ := H.enumeration
  have hinc (i) := (H.ready _ (hv i)).2.2.2.2.1
  let u (i) := it (v i) (hinc i)
  let e (i) := block (v i)
  have he : Table N e u := ht hinc
  let B (i : ℕ) := (u i.unpair.1).bound (e i.unpair.2)
  obtain ⟨g,hg,hg'⟩ := S.bound δ hδ B he.bounds fun i ↦ by
    have hz := (H.ready_in hδ (hv i.unpair.2) (hd _ (hv i.unpair.2))).1
    have hp := (H.ready_in hδ (hv i.unpair.1) (hd _ (hv i.unpair.1))).2
    exact fn_bound (t := u i.unpair.1) hz hp.2 hp.1
  obtain ⟨b',hb',hδb,hbb⟩ : ∃ a ∈ κ, δ ⊆ a ∧ b ⊆ a := by
    rcases (S.ord.mem hδ).mem_or_subset (S.ord.mem hb) with h|h
    · exact ⟨_,hb,(S.ord.mem hb).subset_of_mem h,fun _ h ↦ h⟩
    exact ⟨_,hδ,fun _ h ↦ h,h⟩
  obtain ⟨γ,hγ,hbγ,hγt⟩ := he.later S hb'
  have hδγ := hδb.trans hbγ
  obtain ⟨m,hm,hm',hc⟩ := S.intervals δ hδ γ hγ hδγ g hg
  have he' (i) : IsBlock (e i) := (H.ready _ (hv i)).2.2.2.1
  have hex := exists_fits (Z := range e) (T := range u) (g := g)
    (countable_range _) (countable_range _) (range_nonempty _) (range_nonempty _)
    (by rintro _ ⟨i,rfl⟩; exact he' i) (by
      rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩
      exact (H.chain _ (hv i) _ (hv j)).imp (fun h ↦ h.2.1) (fun h ↦ h.2.1)) hm' (by
      rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩
      simpa only [B,Nat.unpair_pair] using hg' (Nat.pair j i))
  obtain ⟨w,hw⟩ := hex
  obtain ⟨z,hz,hzb,hzl,hzg⟩ := fits hγt.blockFn hγt.indexFn hγt.taskFn hm
    (fn_up (S.mono δ hδ γ hγ hδγ) hg) hw
  have low (y) (hy : y ∈ T) : BlockSequences.Below z (block y) := by
    obtain ⟨i,rfl⟩ := hv' y hy
    exact hzl _ (mem_range_self i)
  have good (a) (ha : a ∈ γ) (hle : δ ⊆ a) (i) :
      (u i).On z (rd ℕ (apply d a)) :=
    IntervalTask.on_of_good (hc a ha hle) (hzg _ (mem_range_self i))
  refine ⟨γ,hγ,hbb.trans hbγ,z,hz,hzb,fun a ha ↦ ?_,fun y hy ↦
    ⟨(hd _ hy).trans hδγ,low y hy,fun a ha ho ↦ ?_⟩⟩
  · rcases ((S.ord.mem hγ).mem ha).mem_or_subset (S.ord.mem hδ) with h|h
    · obtain ⟨y,hy,hay⟩ := hco a h
      filter_upwards [((H.ready _ hy).2.2.2.2.2 a hay).1,(low y hy).tot hzb] with x hx hl hxz
      simpa [IntervalTask.unit] using hx (hl hxz)
    obtain ⟨y,hy,hp,hf⟩ := H.nz
    obtain ⟨i,rfl⟩ := hv' y hy
    have hunit : u i = IntervalTask.unit := by simp [u,it,hp,hf,IntervalTask.unit]
    rw [← hunit]
    exact good a ha h i
  rcases ((S.ord.mem hγ).mem ha).mem_or_subset (S.ord.mem hδ) with h|h
  · obtain ⟨x,hx,hax⟩ := hco a h
    rcases H.chain x hx y hy with hxy|hyx
    · filter_upwards [hxy.2.2 a hax ho,(low x hx).tot hzb] with n hn hl hnz
      exact hn (hl hnz)
    filter_upwards [((H.ready _ hy).2.2.2.2.2 a (hyx.1 hax)).2 ho] with n hn _
    exact hn
  obtain ⟨i,rfl⟩ := hv' y hy
  exact good a ha h i

end History

private theorem next_choice {S : Levels N κ d} {T : ZFSet.{u}} (H : History S T)
    {f c s : ZFSet.{u}} (hf : f ∈ omegaFunsIn N) (hc : c ∈ powersetIn N ZFSet.omega)
    (hs : s ∈ κ) (hF : ∀ U ∈ F, Ultra N U) :
    ∃ y ∈ values N κ, Ready S y ∧ (∀ z ∈ T, After S y z) ∧ s ∈ fst y ∧
      snd (snd (snd y)) = f ∧
      (fu (block y) ⊆ rd (Finset ℕ) c ∨ fu (block y) ⊆ (rd (Finset ℕ) c)ᶜ) ∧
      (locallyFinite (rd (ℕ × ℕ) c) → escapes F (fst (snd y)) c) := by
  obtain ⟨i,hi,hfi,hmin⟩ := least_stage S.ord (P := fun i ↦ f ∈ S.M i) (S.late f hf)
  have hs' := (isLimitOrdinal_of_countablyBounded S.ord S.length S.cof).2.2 _ hs
  obtain ⟨b,hb,hib,hsb⟩ : ∃ b ∈ κ, i ⊆ b ∧ s ∈ b := by
    rcases (S.ord.mem hs).mem_or_subset (S.ord.mem hi) with h|h
    · exact ⟨_,hi,fun _ h ↦ h,h⟩
    exact ⟨_,hs',h.trans (fun _ h ↦ ZFSet.mem_insert_of_mem _ h),ZFSet.mem_insert _ _⟩
  obtain ⟨hcm,hcs⟩ := (mem_powersetIn omega_mem).mp hc
  obtain ⟨a,ha,hba,hca⟩ := S.later_real hb (real_rd (α := Finset ℕ) hcm)
  obtain ⟨γ,hγ,haγ,z,hz,hz'⟩ := H.lower ha
  have hiγ := hib.trans (hba.trans haγ)
  have hsγ := haγ (hba hsb)
  have hcγ : c ∈ S.M γ := by
    rw [← st_rd (α := Finset ℕ) hcs]
    exact S.mono _ ha _ hγ haγ hca
  obtain ⟨p,hp,hpi,hcov⟩ := S.intervals i hi γ hγ hiγ (read ℕ f) (fn_apply hfi)
  obtain ⟨w,hw,hwb,hwz,hw'⟩ := thin (S.sub _ hγ) hF
    (real_rd (α := ℕ × ℕ) hcγ) hz hz'.1
  obtain ⟨v,hv,hvb,hvw,hh⟩ := refine hw hwb (real_rd (α := Finset ℕ) hcγ)
  have hv' := hz'.down hvb (hvw.trans hwb hvb hwz)
  obtain ⟨x,hx,he⟩ := code_fn hv
  obtain ⟨q,hq,hq'⟩ := code_fn hp
  have hx' := omega_up (S.sub _ hγ) hx
  have hqN := omega_up (S.sub _ hγ) hq
  refine ⟨ZFSet.pair γ (ZFSet.pair x (ZFSet.pair q f)),
    ZFSet.pair_mem_prod.mpr ⟨hγ,ZFSet.pair_mem_prod.mpr
      ⟨hx',ZFSet.pair_mem_prod.mpr ⟨hqN,hf⟩⟩⟩,?_⟩
  simp only [Ready,After,onSupport,block,index,task,supported,coversCode,escapes,
    fst_pair,snd_pair,he,hq']
  refine ⟨⟨(S.spec _ hγ _ hx').mpr (mem_omegaFunsIn.mp hx).1,
    (S.spec _ hγ _ hqN).mpr (mem_omegaFunsIn.mp hq).1,
    (S.spec _ hγ _ hf).mpr (S.mono _ hi _ hγ hiγ hfi),hvb,hpi,fun a ha ↦
      ⟨?_,fun ho ↦ hcov a ha (hmin _ (S.ord.isTransitive _ hγ ha)
        ((S.spec _ (S.ord.isTransitive _ hγ ha) _ hf).mp ho))⟩⟩,hv'.2.2,
      hsγ,trivial,hh,fun hr U hu ↦ ?_⟩
  · filter_upwards [hv'.2.1 a ha] with n hn hn'
    exact hn hn' ⟨le_rfl,le_rfl⟩
  exact avoid_lower (hF U hu) (real_rd hcm) hr (fn_up (S.sub _ hγ) hw)
    hvb hvw (hw' hr U hu)

private theorem run (S : Levels N κ d) (hF : ∀ U ∈ F, U ∈ N ∧ Ultra N U)
    {e : Schedule.{u}} (hl : e.list ∈ N) (hc : e.color ∈ N) (hs : e.stage ∈ N)
    (hlf : ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) e.list)
    (hcf : ZFSet.IsFunc (aleph1In N) (powersetIn N ZFSet.omega) e.color)
    (hsf : ZFSet.IsFunc (aleph1In N) κ e.stage) :
    ∃ t ∈ funsIn N (aleph1In N) (values N κ),
      ∀ i ∈ aleph1In N, Step S F e i (restrict t i) (apply t i) := by
  obtain ⟨_,h,_⟩ := dummy S
  refine exists_ord_seq_of_step aleph1In_mem isOrdinal_aleph1In (values_mem S) h
    (def_step S (fun U h ↦ (hF U h).1) hl hc hs) fun a ha r hr hrf hrs ↦ ?_
  obtain ⟨T,H,hT⟩ := history S F e ha hr hrf hrs
  obtain ⟨y,hy,hy',hz,h⟩ := next_choice H (apply_mem_codomain hlf ha)
    (apply_mem_codomain hcf ha) (apply_mem_codomain hsf ha) (fun U h ↦ (hF U h).2)
  exact ⟨y,hy,hy',fun i hi ↦ hz _ (hT i hi),h⟩


/-- A decreasing sequence of reservoirs of length ω₁ in a transitive model.
The basic containment test is definable, so that countable lists of its
positive instances can be bounded in the model. -/
public structure Tower (N : Set ZFSet.{u}) [TransitiveModel N] where
  /-- Reservoirs. -/
  z : ZFSet.{u} → ℕ → Finset ℕ
  /-- The sequences belong to the model. -/
  fn : ∀ i ∈ aleph1In N, Fn N (z i)
  /-- The sequences consist of blocks. -/
  block : ∀ i ∈ aleph1In N, IsBlock (z i)
  /-- A later reservoir almost condenses into each earlier one. -/
  lower : ∀ j ∈ aleph1In N, ∀ i ∈ j, BlockSequences.Below (z j) (z i)
  /-- Containment in a family is definable uniformly in the index. -/
  test : Definable2 N (fun i a ↦ fu (z i) ⊆ rd (Finset ℕ) a)
  /-- Every old coloring is decided somewhere along the tower. -/
  color : ∀ A : Set (Finset ℕ), Real N A →
    ∃ i ∈ aleph1In N, fu (z i) ⊆ A ∨ fu (z i) ⊆ Aᶜ

private theorem test_fu {t : ZFSet.{u}} (ht : t ∈ N) :
    Definable2 N (fun i a ↦ fu (block (apply t i)) ⊆ rd (Finset ℕ) a) := by
  have h : STerm N (fun ρ ↦ fu (block (apply t (ρ 0)))) := by
    unfold STerm fu block
    simp only [mem_ofPred_eq,Finset.ext_iff,Finset.mem_biUnion]
    rdef [term_read,def_fst,def_snd,DefTerm.var,DefTerm.apply]
    exact .const ht
  exact h.subset (.ofDef (.var 1))

/-- Build the sequence of reservoirs for a special stage, with restrictions
for every earlier gap set, every old function and all the designated traces. -/
public theorem Levels.tower (S : Levels N κ d) (hCH : CHIn N)
    (hs : HasInjectionIn N κ (aleph1In N)) (hF : ∀ U ∈ F, U ∈ N ∧ Ultra N U) :
    ∃ W : Tower N, (∃ t ∈ N, ∀ i, W.z i = block (apply t i)) ∧
      (∀ a ∈ κ, ∃ i ∈ aleph1In N, (tot (W.z i) \ rd ℕ (apply d a)).Finite) ∧
      (∀ R : Set (ℕ × ℕ), Real N R → locallyFinite R →
        ∃ i ∈ aleph1In N, ∀ U ∈ F, st (shadow R (tot (W.z i))) ∉ U) ∧
      ∀ f ∈ omegaFunsIn N, ∃ p, Fn N p ∧ StrictMono p ∧
        ∀ a ∈ κ, f ∈ S.M a → ∃ i ∈ aleph1In N, ∀ᶠ x in atTop, x ∈ tot (W.z i) →
          Icc (p x) (de ℕ (apply f (en (p x)))) ⊆ rd ℕ (apply d a) := by
  obtain ⟨a,ha,_⟩ := S.cof ∅ (empty_mem N) (ZFSet.empty_subset _)
    (hasInjectionIn_of_subset (empty_mem N) (ZFSet.empty_subset _))
  obtain ⟨s,hsm,hsf,hss⟩ := hasSurjectionIn_of_hasInjectionIn S.length aleph1In_mem ha hs
  obtain ⟨c,hcm,hcf,hcs⟩ := chIn_iff_hasSurjectionIn.mp hCH
  obtain ⟨f,hf⟩ := Scale.exists_mem_omegaFunsIn (N := N)
  obtain ⟨l,hlm,hlf,hls⟩ := hasSurjectionIn_of_hasInjectionIn omegaFunsIn_mem
    aleph1In_mem hf (hasInjectionIn_funsIn_omega_omega_of_ch hCH)
  let e : Schedule := ⟨l,c,s⟩
  obtain ⟨t,ht,hstep⟩ := run S hF (e := e) hlm hcm hsm hlf hcf hsf
  obtain ⟨htm,htf⟩ := (mem_funsIn aleph1In_mem (values_mem S)).mp ht
  have after {i j} (hj : j ∈ aleph1In N) (hi : i ∈ j) :
      After S (apply t j) (apply t i) := by
    have h := (hstep j hj).2.1 i hi
    rwa [apply_restrict (isFunction_of_isFunc htf)
      ((dom_eq_of_isFunc htf).symm ▸ isOrdinal_aleph1In.isTransitive _ hj hi) hi] at h
  have color (A : Set (Finset ℕ)) (hA : Real N A) :
      ∃ i ∈ aleph1In N, fu (block (apply t i)) ⊆ A ∨ fu (block (apply t i)) ⊆ Aᶜ := by
    obtain ⟨i,hi,he⟩ := hcs _ (real_mem hA)
    exact ⟨i,hi, by simpa only [e,apply_eq_of_mem (isFunction_of_isFunc hcf) he,rd_st]
      using (hstep i hi).2.2.2.2.1⟩
  have stage (b) (hb : b ∈ κ) : ∃ i ∈ aleph1In N, b ∈ fst (apply t i) := by
    obtain ⟨i,hi,he⟩ := hss b hb
    exact ⟨i,hi,by simpa only [e,apply_eq_of_mem (isFunction_of_isFunc hsf) he]
      using (hstep i hi).2.2.1⟩
  refine ⟨⟨fun i ↦ block (apply t i),
    fun i hi ↦ fn_apply (fst_mem (snd_mem (apply_mem htm (trans aleph1In_mem hi)))),
    fun i hi ↦ (hstep i hi).1.2.2.2.1,fun _ hj _ hi ↦ (after hj hi).2.1,
    test_fu htm,color⟩,⟨t,htm,fun _ ↦ rfl⟩,fun b hb ↦ ?_,fun R hr hR ↦ ?_,fun g hg ↦ ?_⟩
  · obtain ⟨i,hi,h⟩ := stage b hb
    obtain ⟨k,hk⟩ := eventually_atTop.mp (((hstep i hi).1.2.2.2.2.2 b h).1)
    exact ⟨i,hi,(finite_Iio k).subset fun n hn ↦ lt_of_not_ge fun he ↦ hn.2 (hk n he hn.1)⟩
  · obtain ⟨i,hi,he⟩ := hcs _ (real_mem hr)
    have h := (hstep i hi).2.2.2.2.2
    simp only [e,escapes,apply_eq_of_mem (isFunction_of_isFunc hcf) he,rd_st] at h
    exact ⟨i,hi,h hR⟩
  obtain ⟨i,hi,he⟩ := hls g hg
  have he' : snd (snd (snd (apply t i))) = g :=
    (hstep i hi).2.2.2.1.trans (apply_eq_of_mem (isFunction_of_isFunc hlf) he)
  exact ⟨index (apply t i),fn_apply
    (fst_mem (snd_mem (snd_mem (apply_mem htm (trans aleph1In_mem hi))))),
    (hstep i hi).1.2.2.2.2.1,fun b hb hbg ↦ by
      obtain ⟨j,hj,h⟩ := stage b hb
      obtain ⟨k,hk,hi',hj'⟩ := exists_larger isOrdinal_aleph1In hi hj
      have hk' := isLimitOrdinal_aleph1In.2.2 k hk
      have h' := (after hk' hi').2.2 b ((after hk' hj').1 h)
      unfold onSupport task at h'
      rw [he'] at h'
      exact ⟨_,hk',h' ((S.spec _ hb _ hg).mpr hbg)⟩⟩


namespace Tower

variable (W : Tower N)

/-- The ultrafilter as a set in the model. -/
public noncomputable def family :=
  ZFSet.sep (fun a ↦ ∃ i ∈ aleph1In N, fu (W.z i) ⊆ rd (Finset ℕ) a)
    (powersetIn N ZFSet.omega)

/-- The family belongs to the model. -/
public theorem family_mem : W.family ∈ N := by
  have h := W.test
  have h1 : aleph1In N ∈ N := aleph1In_mem
  exact sep_mem_of_definable (by zfdef [h]) (powersetIn_mem omega_mem)

private theorem family_iff {A : Set (Finset ℕ)} :
    st A ∈ W.family ↔ Real N A ∧ ∃ i ∈ aleph1In N, fu (W.z i) ⊆ A := by
  simp only [family,ZFSet.mem_sep,rd_st,mem_powersetIn omega_mem,st_subset,
    and_true,FilterMiller.Real]

/-- A total ultrafilter extending the internal family. Its values on sets
outside the model are never used to choose conditions. -/
public theorem extension : ∃ L : Ultrafilter (Finset ℕ), ∀ i ∈ aleph1In N, fu (W.z i) ∈ L := by
  let G : Filter (Finset ℕ) :=
    { sets := {A | ∃ i ∈ aleph1In N, ∀ j ∈ aleph1In N, i ∈ j →
        ∀ᶠ n in atTop, W.z j n ∈ A}
      univ_sets := ⟨_,omega_mem_aleph1In,fun _ _ _ ↦ .of_forall fun _ ↦ trivial⟩
      sets_of_superset := by
        rintro _ _ ⟨i,hi,h⟩ h'
        exact ⟨i,hi,fun j hj hij ↦ (h j hj hij).mono fun _ hn ↦ h' hn⟩
      inter_sets := by
        rintro _ _ ⟨i,hi,h⟩ ⟨j,hj,h'⟩
        obtain ⟨k,hk,hik,hjk⟩ := exists_larger isOrdinal_aleph1In hi hj
        refine ⟨_,isLimitOrdinal_aleph1In.2.2 k hk,fun l hl he ↦ ?_⟩
        have hm := (isOrdinal_aleph1In.mem hl).subset_of_mem he
        exact (h _ hl (hm hik)).and (h' _ hl (hm hjk)) }
  have : G.NeBot := by
    rw [neBot_iff, Ne, ← empty_mem_iff_bot]
    rintro ⟨i,hi,h⟩
    obtain ⟨_,he⟩ := (h _ (isLimitOrdinal_aleph1In.2.2 i hi) (ZFSet.mem_insert _ _)).exists
    exact he
  refine ⟨Ultrafilter.of G,fun i hi ↦ Ultrafilter.of_le G ?_⟩
  refine ⟨i,hi,fun j hj hij ↦ ?_⟩
  filter_upwards [W.lower j hj i hij] with n h
  obtain ⟨E,he⟩ := h
  obtain ⟨x,hx⟩ := (W.block j hj).nonempty n
  obtain ⟨k,hk,_⟩ := Finset.mem_biUnion.mp (he ▸ hx)
  exact ⟨E,⟨k,hk⟩,he⟩

end Tower

/-- The internal ordered-union ultrafilter and its external extension agree
on every set belonging to the model. -/
public structure StableIn (N : Set ZFSet.{u}) [TransitiveModel N]
    (L : Ultrafilter (Finset ℕ)) (H : ZFSet.{u}) : Prop where
  /-- Parameter in the model. -/
  mem : H ∈ N
  /-- Agreement. -/
  spec : ∀ A : Set (Finset ℕ), st A ∈ H ↔ Real N A ∧ A ∈ L
  /-- A base consists of finite-union sets. -/
  base : ∀ A : Set (Finset ℕ), Real N A → A ∈ L →
    ∃ z, Fn N z ∧ IsBlock z ∧ fu z ∈ L ∧ fu z ⊆ A
  /-- Uniform diagonalization of definable sequences. -/
  diagonal : ∀ D : ℕ → Set (Finset ℕ), STerm N (fun ρ ↦ D (de ℕ (ρ 0))) →
    (∀ n, D n ∈ L) → ∃ z, Fn N z ∧ IsBlock z ∧ fu z ∈ L ∧ ∀ n, ∃ k,
      ∀ s : Finset ℕ, s.Nonempty → (∀ i ∈ s, k ≤ i) → s.biUnion z ∈ D n

private theorem term_st {A : (ℕ → ZFSet.{u}) → Set α} (ha : STerm N A) :
    DefTerm N (fun ρ ↦ st (A ρ)) := by
  refine ⟨fun _ h ↦ STerm.real_of ha h,?_⟩
  have hw : (ZFSet.omega : ZFSet.{u}) ∈ N := omega_mem
  have h₁ : DefinablePred N (fun ρ ↦ (ρ 0 ⊆ ZFSet.omega)) := by zfdef
  have h₂ : DefinablePred N (fun ρ ↦ ∀ x, x ∈ rd α (ρ 0) ↔ x ∈ A (fun n ↦ ρ (n + 1))) := by
    rdef [ha]
  refine (h₁.and h₂).of_iff fun ρ _ ↦ ⟨fun ⟨hs,h⟩ ↦ ?_, fun h ↦ ?_⟩
  · exact (st_rd (α := α) hs).symm.trans (congrArg st (Set.ext h))
  exact ⟨h.symm ▸ st_subset _,fun x ↦ by rw [h,rd_st]⟩

variable {L : Ultrafilter (Finset ℕ)} {H : ZFSet.{u}}

/-- Every extension of the tower measures the sets of the model in a stable way. -/
public theorem Tower.stable (W : Tower N) (hL : ∀ i ∈ aleph1In N, fu (W.z i) ∈ L) :
    StableIn N L W.family := by
  have hb (A : Set (Finset ℕ)) (ha : Real N A) (h : A ∈ L) :
      ∃ i ∈ aleph1In N, fu (W.z i) ⊆ A := by
    obtain ⟨i,hi,h'|h'⟩ := W.color A ha
    · exact ⟨i,hi,h'⟩
    exact (Ultrafilter.compl_mem_iff_notMem.mp (mem_of_superset (hL i hi) h') h).elim
  refine ⟨W.family_mem,fun A ↦ W.family_iff.trans ⟨?_,?_⟩,fun A ha h ↦ ?_,fun D hd h ↦ ?_⟩
  · rintro ⟨ha,i,hi,h'⟩
    exact ⟨ha,mem_of_superset (hL i hi) h'⟩
  · exact fun ⟨ha,h⟩ ↦ ⟨ha,hb A ha h⟩
  · obtain ⟨i,hi,h'⟩ := hb A ha h
    exact ⟨_,W.fn i hi,W.block i hi,hL i hi,h'⟩
  have ht := term_st hd
  have hm : Definable2 N (fun x i ↦ fu (W.z i) ⊆ rd (Finset ℕ) (st (D (de ℕ x)))) :=
    W.test.app (.var 1) ht
  obtain ⟨j,hj,hj'⟩ := regular_bound aleph1In_mem isRegularCardinalIn_aleph1In
    omega_mem_aleph1In omega_mem (hasInjectionIn_refl omega_mem) hm fun x hx ↦ by
      rw [rd_st]
      exact hb _ (STerm.real_of hd (ρ := fun _ ↦ x) fun _ ↦ trans omega_mem hx) (h _)
  refine ⟨_,W.fn j hj,W.block j hj,hL j hj,fun n ↦ ?_⟩
  obtain ⟨i,hi,he⟩ := hj' _ (en_mem_omega n)
  rw [de_en,rd_st] at he
  obtain ⟨k,hk⟩ := tail_fu (W.block j hj) (W.lower _ hj _ hi)
  exact ⟨k,fun s hs h ↦ he (hk s hs h)⟩


/-- The support of a member of the ordered-union ultrafilter can avoid
each prescribed locally finite relation modulo the P-point. -/
public def AvoidsIn (N : Set ZFSet.{u}) (L : Ultrafilter (Finset ℕ)) (U : ZFSet.{u}) : Prop :=
  ∀ R : Set (ℕ × ℕ), Real N R → locallyFinite R → ∃ z, Fn N z ∧ IsBlock z ∧
    fu z ∈ L ∧ st (shadow R (tot z)) ∉ U

namespace StableIn

private theorem high (h : StableIn N L H) (k : ℕ) :
    ∀ᶠ s : Finset ℕ in L, ∀ i ∈ s, k ≤ i := by
  have hA : Real N {s : Finset ℕ | ∀ i ∈ s, k ≤ i} := STerm.real (by rdef)
  by_contra hn
  obtain ⟨z,_,hz,_,he⟩ := h.base _ (STerm.real (.compl (.const hA)))
    (Ultrafilter.compl_mem_iff_notMem.mpr hn)
  exact he (show z k ∈ fu z from ⟨{k}, Finset.singleton_nonempty _, Finset.singleton_biUnion.symm⟩)
    fun _ hi ↦ hz.le_of_mem hi

private theorem persist (h : StableIn N L H) {A : Set (Finset ℕ)} (har : Real N A)
    (ha : A ∈ L) : ∀ᶠ s in L, s ∈ A ∧ ∀ᶠ t in L, s ∪ t ∈ A := by
  obtain ⟨z,_,_,hm,hs⟩ := h.base A har ha
  filter_upwards [hm] with s hsz
  refine ⟨hs hsz, ?_⟩
  filter_upwards [hm] with t htz
  obtain ⟨a, ha, rfl⟩ := hsz
  obtain ⟨b, -, rfl⟩ := htz
  exact hs ⟨a ∪ b, ha.mono Finset.subset_union_left, by rw [Finset.union_biUnion]⟩

private theorem diag (h : StableIn N L H) {A : Set (Finset ℕ)} (har : Real N A)
    (ha : A ∈ L) (D : ℕ → Set (Finset ℕ)) (hd : STerm N (fun ρ ↦ D (de ℕ (ρ 0))))
    (hm : ∀ n, D n ∈ L) :
    ∃ w, Fn N w ∧ IsBlock w ∧ fu w ∈ L ∧ fu w ⊆ A ∧ ∀ n, ∃ k, ∀ s : Finset ℕ,
      s.Nonempty → (∀ i ∈ s, k ≤ i) → s.biUnion w ∈ D n := by
  obtain ⟨z,hz,hb,hL,hz'⟩ := h.diagonal D hd hm
  obtain ⟨w,hw,hwb,hwL,hw'⟩ := h.base _ (STerm.real (.inter (.const har) (.const (real_fu hz))))
    (inter_mem ha hL)
  refine ⟨w,hw,hwb,hwL,hw'.trans inter_subset_left,fun n ↦ ?_⟩
  obtain ⟨k,hk⟩ := hz' n
  refine ⟨lo z k,fun s hs hks ↦ ?_⟩
  obtain ⟨E,hE,e⟩ := (hw' (show s.biUnion w ∈ fu w from ⟨s,hs,rfl⟩)).2
  rw [e]
  refine hk E hE fun i hi ↦ ?_
  obtain ⟨x,hx⟩ := hb.nonempty i
  have h' : x ∈ s.biUnion w := e.symm ▸ Finset.mem_biUnion.mpr ⟨i,hi,hx⟩
  obtain ⟨j,hj,hx'⟩ := Finset.mem_biUnion.mp h'
  exact le_of_not_gt fun he ↦ (hb.lt_lo he hx).not_ge ((hks j hj).trans (hwb.le_of_mem hx'))

private theorem term_union {z : Seq} (hz : Fn N z)
    {s : (ℕ → ZFSet.{u}) → Finset ℕ} (hs : Term N s) :
    Term N (fun ρ ↦ (s ρ).biUnion z) := by
  have h : DefinablePred N (fun ρ ↦ ∀ x, x ∈ de (Finset ℕ) (ρ 0) ↔
      ∃ i ∈ s (fun n ↦ ρ (n + 1)), x ∈ z i) := by
    rdef [hs,hz.app]
  refine h.of_iff fun _ _ ↦ ?_
  simp only [Finset.ext_iff,Finset.mem_biUnion]

variable {U : ZFSet.{u}} {C : Set (Finset ℕ × ℕ)}

private theorem early (hu : IsPPointIn N U) (hr : Real N C)
    {w : Seq} (hw : Fn N w)
    (hm : ∀ t ∈ fu w, st {n | (t,n) ∈ C} ∈ U) :
    ∃ X, st X ∈ U ∧ ∃ k : ℕ → ℕ, Fn N k ∧ ∀ j n, n ∈ X → k j ≤ n →
      ∀ s : Finset ℕ, s.Nonempty → (∀ i ∈ s, i ≤ j) →
        (s.biUnion w,n) ∈ C ∧ ∀ x ∈ s.biUnion w, x < n := by
  let F (s : Finset ℕ) := {n : ℕ | s.Nonempty →
    (s.biUnion w,n) ∈ C ∧ ∀ x ∈ s.biUnion w, x < n}
  have hF : ∀ s, st (F s) ∈ U := by
    intro s
    by_cases hs : s.Nonempty
    · exact st_mono hu (st_inter hu (hm _ ⟨s,hs,rfl⟩)
        (st_tail hu ((s.biUnion w).sup id + 1))) (STerm.real (by unfold F; rdef))
        (fun n hn _ ↦ ⟨hn.1,fun x hx ↦
          Nat.lt_of_succ_le ((Nat.succ_le_succ (Finset.le_sup (f := id) hx)).trans hn.2)⟩)
    exact st_mono hu (st_tail hu 0) (STerm.real (by unfold F; rdef)) fun _ _ h ↦ (hs h).elim
  obtain ⟨X,hX,h⟩ := st_pseudo hu (F := F) (by
    unfold F
    simp only [mem_ofPred_eq]
    rdef [term_union hw]) hF
  have hrX : Real N X := hu.mem_model hX
  obtain ⟨k,hk,hk'⟩ := exists_fn (N := N)
    (Q := fun j b ↦ ∀ n ∈ X, b ≤ n → ∀ s : Finset ℕ, s.Nonempty → (∀ i ∈ s, i ≤ j) →
      (s.biUnion w,n) ∈ C ∧ ∀ x ∈ s.biUnion w, x < n)
    (by rdef [term_union hw]) fun j ↦ by
      choose m hm using h
      refine ⟨((Finset.range (j + 1)).powerset.sup m),fun n hn hmn s hs hj ↦
        hm s n hn ((Finset.le_sup (f := m) (Finset.mem_powerset.mpr
          fun i hi ↦ Finset.mem_range.mpr (Nat.lt_succ_of_le (hj i hi)))).trans hmn) hs⟩
  exact ⟨X,hX,k,hk,hk'⟩

private def lateSet (C : Set (Finset ℕ × ℕ)) (n : ℕ) :=
  {e : Finset ℕ | ∀ t : Finset ℕ, (∀ x ∈ t, x < n) →
    ((t ∪ e,n) ∈ C ↔ (t,n) ∈ C)}

private def colorSet (C : Set (Finset ℕ × ℕ)) (U : ZFSet.{u}) :=
  {t | st {n | (t,n) ∈ C} ∈ U}

private theorem color_real (hr : Real N C) (hu : U ∈ N) :
    Real N (colorSet C U) := by
  apply STerm.real
  unfold STerm colorSet
  simp only [mem_ofPred_eq]
  exact STerm.memFam (by rdef) hu


private theorem constant (hu : IsPPointIn N U) (h : StableIn N L H)
    (avoid : AvoidsIn N L U) (hr : Real N C)
    (hc : ∀ t n, ∀ᶠ e in L, ((t ∪ e, n) ∈ C ↔ (t, n) ∈ C))
    (hb : st {n | (∅,n) ∈ C} ∈ U) (hm : colorSet C U ∈ L) :
    ∃ X, st X ∈ U ∧ ∀ᶠ t in L, ∀ n ∈ X, (t,n) ∈ C := by
  classical
  have hd (n) : lateSet C n ∈ L := by
    have hh := (eventually_all_finite (Finset.finite_toSet (Finset.range n).powerset)).mpr
      (fun t _ ↦ hc t n)
    filter_upwards [hh] with e he t ht
    exact he _ (Finset.mem_powerset.mpr fun i hi ↦ Finset.mem_range.mpr (ht i hi))
  obtain ⟨w,hw,hwb,hwL,hw',hg⟩ := h.diag (color_real hr hu.mem) hm (lateSet C)
    (by unfold lateSet; rdef) hd
  obtain ⟨g,hg,hg'⟩ := exists_fn (N := N)
    (Q := fun n k ↦ ∀ s : Finset ℕ, s.Nonempty → (∀ i ∈ s, k ≤ i) →
      s.biUnion w ∈ lateSet C n) (by
        unfold lateSet
        simp only [mem_ofPred_eq]
        rdef [term_union hw]) hg
  obtain ⟨X,hx,k,hk,hk'⟩ := early hu hr hw fun t ht ↦ hw' ht
  have hr' : Real N (hull w k g) := by
    apply STerm.real
    unfold hull
    rdef [hw.app,hk.app,hg.app]
  obtain ⟨z,hz,_,hzL,hz'⟩ := avoid _ hr' (hull_finite hwb k g)
  have hm' := (st_dichotomy hu (real_shadow hr' hz)).resolve_left hz'
  refine ⟨_,st_inter hu (st_inter hu hx hb) hm',?_⟩
  filter_upwards [hwL,hzL] with e ew ez
  have sub (x) (hxe : x ∈ e) : x ∈ tot z := by
    obtain ⟨s, -, eq⟩ := ez
    obtain ⟨j, -, hj⟩ := Finset.mem_biUnion.mp (eq ▸ hxe)
    exact ⟨j,hj⟩
  obtain ⟨s, -, rfl⟩ := ew
  rintro n ⟨⟨hn,hn'⟩,hn''⟩
  let a := s.filter (· < g n)
  let d := s.filter (¬ · < g n)
  have he : (a.biUnion w,n) ∈ C ∧ ∀ x ∈ a.biUnion w, x < n := by
    rcases a.eq_empty_or_nonempty with ha|ha
    · simpa [ha] using hn'
    let j := a.max' ha
    obtain ⟨hjs,hjg⟩ := Finset.mem_filter.mp (a.max'_mem ha)
    obtain ⟨x,hxj⟩ := hwb.nonempty j
    refine hk' j n hn (le_of_not_gt fun hlt ↦ hn'' ⟨x,sub x ?_,j,hxj,hjg,hlt⟩)
      a ha (fun _ hi ↦ Finset.le_max' _ _ hi)
    exact Finset.mem_biUnion.mpr ⟨j,hjs,hxj⟩
  have union : a ∪ d = s := Finset.filter_union_filter_not_eq _ _
  rw [← union, Finset.union_biUnion]
  rcases d.eq_empty_or_nonempty with hd|hd
  · simpa [hd] using he.1
  exact (hg' n d hd (fun i hi ↦ le_of_not_gt (Finset.mem_filter.mp hi).2) _ he.2).mpr he.1


variable {x y : ZFSet.{u}} {p q : Matet L}

private def cd (p : Matet L) : ZFSet.{u} := ZFSet.pair (en p.stem) (st p.A)

private def allowed (H x : ZFSet.{u}) : Prop :=
  snd x ∈ H ∧ (∀ a ∈ rd (Finset ℕ) (snd x), ∀ b ∈ rd (Finset ℕ) (snd x),
    a ∪ b ∈ rd (Finset ℕ) (snd x)) ∧
  ∀ a ∈ rd (Finset ℕ) (snd x), FilterMiller.Below (de (Finset ℕ) (fst x)) a

private noncomputable def conditions (N : Set ZFSet.{u}) [TransitiveModel N] (H : ZFSet.{u}) :=
  ZFSet.sep (allowed H) (ZFSet.prod ZFSet.omega (powersetIn N ZFSet.omega))

private def stronger (x y : ZFSet.{u}) :=
  rd (Finset ℕ) (snd x) ⊆ rd (Finset ℕ) (snd y) ∧
    (de (Finset ℕ) (fst x) = de (Finset ℕ) (fst y) ∨
      ∃ a ∈ rd (Finset ℕ) (snd y), de (Finset ℕ) (fst x) = de (Finset ℕ) (fst y) ∪ a)

private theorem def_stronger : Definable2 N stronger := by
  unfold Definable2 stronger
  rdef [STerm.ofDef,def_fst,def_snd,DefTerm.var]

private theorem stronger_iff : stronger (cd.{u} q) (cd p) ↔ q.Ext p := by
  simp only [stronger,cd,fst_pair,snd_pair,de_en,rd_st,Matet.Ext]

private theorem conditions_mem (h : StableIn N L H) : conditions N H ∈ N := by
  refine sep_mem_of_definable ?_ (prod_mem omega_mem (powersetIn_mem omega_mem))
  have h₁ : Definable1 N (fun x ↦ snd x ∈ H) := by
    have := h.mem
    zfdef [definable_snd]
    exact fun _ ↦ snd_mem
  unfold Definable1 allowed
  refine h₁.and ?_
  rdef [STerm.ofDef,def_fst,def_snd,DefTerm.var]

private theorem mem_conds (h : StableIn N L H) :
    x ∈ conditions N H ↔ ∃ p : Matet L, Real N p.A ∧ x = cd p := by
  rw [conditions,ZFSet.mem_sep]
  constructor
  · rintro ⟨hx,ha⟩
    obtain ⟨a,ha',b,hb,rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨hb',hs⟩ := (mem_powersetIn omega_mem).mp hb
    simp only [allowed,fst_pair,snd_pair] at ha
    have hl : rd (Finset ℕ) b ∈ L :=
      ((h.spec _).mp (by rw [st_rd hs]; exact ha.1)).2
    exact ⟨⟨de _ a,rd _ b,hl,ha.2.1,ha.2.2⟩,real_rd hb',by simp [cd,en_de ha',st_rd hs]⟩
  rintro ⟨p,hp,rfl⟩
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨en_mem_omega _,real_mem hp⟩, by
    simp only [cd,allowed,fst_pair,snd_pair,rd_st,de_en]
    exact ⟨(h.spec _).mpr ⟨hp,p.mem⟩,p.union,p.above⟩⟩

private def top (L : Ultrafilter (Finset ℕ)) : Matet L :=
  ⟨∅,univ,univ_mem,fun _ _ _ _ ↦ trivial,fun _ _ a ha ↦ (Finset.notMem_empty a ha).elim⟩

private theorem top_real : Real N (top L).A := STerm.real (T := univ) (.setOf (.prop' True))

private theorem top_ext (p : Matet L) : p.Ext (top L) :=
  ⟨subset_univ _,.inr ⟨p.stem,trivial,(Finset.empty_union _).symm⟩⟩

/-- The restricted Matet poset, with conditions coded by a stem and a
union-closed family belonging to the ordered-union ultrafilter. -/
public noncomputable def poset (h : StableIn N L H) : ForcingPoset N where
  P := conditions N H
  le := ZFSet.pairSep stronger (conditions N H) (conditions N H)
  one := cd (top L)
  P_mem := conditions_mem h
  le_mem := pairSep_mem def_stronger (conditions_mem h) (conditions_mem h)
  one_mem := trans (conditions_mem h) ((mem_conds h).mpr ⟨_,top_real,rfl⟩)
  one_mem_P := (mem_conds h).mpr ⟨_,top_real,rfl⟩
  le_subset := fun _ h ↦ by
    obtain ⟨x,hx,y,hy,rfl,_⟩ := ZFSet.mem_pairSep.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨hx,hy⟩
  le_refl := fun x hx ↦ by
    obtain ⟨p,_,rfl⟩ := (mem_conds h).mp hx
    exact pair_mem_pairSep.mpr ⟨hx,hx,stronger_iff.mpr (.refl p)⟩
  le_trans := fun x y z hxy hyz ↦ by
    obtain ⟨hx,hy,hxy⟩ := pair_mem_pairSep.mp hxy
    obtain ⟨_,hz,hyz⟩ := pair_mem_pairSep.mp hyz
    obtain ⟨p,_,rfl⟩ := (mem_conds h).mp hx
    obtain ⟨q,_,rfl⟩ := (mem_conds h).mp hy
    obtain ⟨r,_,rfl⟩ := (mem_conds h).mp hz
    exact pair_mem_pairSep.mpr ⟨hx,hz,stronger_iff.mpr
      ((stronger_iff.mp hxy).trans (stronger_iff.mp hyz))⟩
  le_one := fun x hx ↦ by
    obtain ⟨p,_,rfl⟩ := (mem_conds h).mp hx
    exact pair_mem_pairSep.mpr ⟨hx,(mem_conds h).mpr ⟨_,top_real,rfl⟩,
      stronger_iff.mpr (top_ext p)⟩

private theorem mem_poset (h : StableIn N L H) :
    x ∈ h.poset.P ↔ ∃ p : Matet L, Real N p.A ∧ x = cd p := mem_conds h

private theorem le_poset (h : StableIn N L H) (hq : Real N q.A) (hp : Real N p.A) :
    h.poset.Le (cd q) (cd p) ↔ q.Ext p :=
  ⟨fun he ↦ stronger_iff.mp (pair_mem_pairSep.mp he).2.2,
    fun he ↦ pair_mem_pairSep.mpr ⟨(mem_poset h).mpr ⟨_,hq,rfl⟩,
      (mem_poset h).mpr ⟨_,hp,rfl⟩,stronger_iff.mpr he⟩⟩

private theorem compatible (hq : Real N q.A) (hp : Real N p.A) (h : q.stem = p.stem) :
    ∃ r : Matet L, Real N r.A ∧ r.Ext q ∧ r.Ext p := by
  let r : Matet L := ⟨q.stem, q.A ∩ p.A, inter_mem q.mem p.mem,
    fun e he f hf ↦ ⟨q.union e he.1 f hf.1, p.union e he.2 f hf.2⟩,
    fun e he ↦ q.above e he.1⟩
  exact ⟨r, STerm.real (.inter (.const hq) (.const hp)),
    ⟨inter_subset_left,.inl rfl⟩,inter_subset_right,.inl h⟩

/-- The stems color the conditions with countably many colors. -/
public theorem ccc (h : StableIn N L H) : HasCCC N h.poset := by
  obtain ⟨f,hf,hff,he⟩ := exists_selector_of_definable h.poset.P_mem omega_mem
    (P := fun x n ↦ n = fst x) (by zfdef [definable_fst]) fun x hx ↦ by
      obtain ⟨p,_,rfl⟩ := (mem_poset h).mp hx
      exact ⟨_,en_mem_omega p.stem,by simp [cd]⟩
  refine Narrow.hasCCC_of_colouring hf hff fun x hx y hy n hxn hyn ↦ ?_
  obtain ⟨q,hq,rfl⟩ := (mem_poset h).mp hx
  obtain ⟨p,hp,rfl⟩ := (mem_poset h).mp hy
  have h' := (he _ hx).symm.trans (((apply_eq_of_mem (isFunction_of_isFunc hff) hxn).trans
    (apply_eq_of_mem (isFunction_of_isFunc hff) hyn).symm).trans (he _ hy))
  simp only [cd,fst_pair] at h'
  obtain ⟨r,hr,h₁,h₂⟩ := compatible hq hp (en_injective h')
  exact ⟨_,(mem_poset h).mpr ⟨_,hr,rfl⟩,(le_poset h hr hq).mpr h₁,(le_poset h hr hp).mpr h₂⟩

open ProperIteration

/-- Countable hereditary size of the conditions gives the proper isomorphism condition. -/
public theorem pic (h : StableIn N L H) : IsPicIn N h.poset := by
  refine isPicIn_of_countable (isProperIn_of_hasCCC _ h.ccc) fun x hx ↦ ?_
  obtain ⟨p,hp,rfl⟩ := (mem_poset h).mp hx
  have hw := omega_mem_heredCardLtIn (M := N) aleph1In_mem isCardinalIn_aleph1In
    omega_mem_aleph1In
  exact pair_mem_heredCardLtIn aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In
    (subset_mem_heredCardLtIn_of_mem aleph1In_mem isCardinalIn_aleph1In
      (trans omega_mem (en_mem_omega _)) hw (isOrdinal_omega.subset_of_mem (en_mem_omega _)))
    (subset_mem_heredCardLtIn_of_mem aleph1In_mem isCardinalIn_aleph1In hp hw (st_subset _))

/-- Under CH the set of conditions has size at most ℵ₁. -/
public theorem small (h : StableIn N L H) (hch : CHIn N) :
    HasInjectionIn N h.poset.P (aleph1In N) := by
  have hw : (ZFSet.omega : ZFSet.{u}) ∈ N := omega_mem
  have hP := prod_mem hw (powersetIn_mem hw)
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have h₁ := hasInjectionIn_prod_map hw (powersetIn_mem hw) h1 h1
    (hasInjectionIn_of_subset hw omega_subset_aleph1In) hch
  exact hasInjectionIn_trans h.poset.P_mem hP h1
    (hasInjectionIn_of_subset h.poset.P_mem ZFSet.sep_subset)
    (hasInjectionIn_trans hP (prod_mem h1 h1) h1 h₁
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))

private theorem extend (h : StableIn N L H) (hp : Real N p.A) (s : Finset ℕ)
    (hs : s = p.stem ∨ ∃ e ∈ p.A, s = p.stem ∪ e)
    {B : Set (Finset ℕ)} (hr : Real N B) (hb : B ∈ L) :
    ∃ q : Matet L, Real N q.A ∧ Matet.Ext q p ∧ q.stem = s ∧ q.A ⊆ B := by
  have hr' : Real N {e : Finset ℕ | ∀ i ∈ e, s.sup id + 1 ≤ i} := STerm.real (by rdef)
  obtain ⟨w,hw,_,hwL,ha⟩ := h.base _
    (STerm.real (.inter (.inter (.const hp) (.const hr)) (.const hr')))
    (inter_mem (inter_mem p.mem hb) (h.high (s.sup id + 1)))
  have union (e) (he : e ∈ fu w) (f) (hf : f ∈ fu w) : e ∪ f ∈ fu w := by
    obtain ⟨a,ha,rfl⟩ := he
    obtain ⟨b,_,rfl⟩ := hf
    exact ⟨a ∪ b,ha.mono Finset.subset_union_left, by rw [Finset.union_biUnion]⟩
  refine ⟨⟨s,fu w,hwL,union,fun e he i hi j hj ↦ ?_⟩,real_fu hw,
    ⟨fun _ he ↦ (ha he).1.1,hs⟩,rfl,fun _ he ↦ (ha he).1.2⟩
  exact Nat.lt_of_succ_le ((Nat.succ_le_succ (Finset.le_sup (f := id) hi)).trans ((ha he).2 j hj))

private def Can (P D : ZFSet.{u}) :=
  {t : Finset ℕ × ℕ | ∃ x ∈ P, en t.1 = fst x ∧ ZFSet.pair x (en t.2) ∈ D}

private theorem real_can {P D : ZFSet.{u}} (hp : P ∈ N) (hd : D ∈ N) : Real N (Can P D) := by
  have ht : Term N (fun ρ ↦ de (Finset ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have h₁ := term_en ht.fst
  have h₂ := term_en ht.snd
  apply STerm.real
  unfold STerm Can
  simp only [mem_ofPred_eq]
  zfdef [h₁,h₂,definable_fst]
  all_goals first | exact h₁.shift | exact h₂.shift

private def predict (H : ZFSet.{u}) (C : Set (Finset ℕ × ℕ)) :=
  {t : Finset ℕ × ℕ | st {a | (t.1 ∪ a,t.2) ∈ C} ∈ H}

private theorem prediction (h : StableIn N L H) (hr : Real N C) :
    Real N (predict H C) ∧
    (∀ t n, ∀ᶠ e in L, ((t ∪ e,n) ∈ predict H C ↔ (t,n) ∈ predict H C)) ∧
    (∀ t n, (t,n) ∈ predict H C ↔ ∀ᶠ e in L, (t ∪ e,n) ∈ C) := by
  have hA (t : Finset ℕ) (n : ℕ) : Real N {a | (t ∪ a,n) ∈ C} := STerm.real (by rdef)
  have he (t n) : (t,n) ∈ predict H C ↔ ∀ᶠ e in L, (t ∪ e,n) ∈ C :=
    (h.spec _).trans (and_iff_right (hA t n))
  refine ⟨?_,fun t n ↦ ?_,he⟩
  · apply STerm.real
    unfold STerm predict
    simp only [mem_ofPred_eq]
    exact STerm.memFam (by rdef) h.mem
  by_cases hp : (t,n) ∈ predict H C
  · filter_upwards [h.persist (hA t n) ((he t n).mp hp)] with a ha
    refine iff_of_true ((he _ _).mpr ?_) hp
    filter_upwards [ha.2] with b hb
    simpa only [Finset.union_assoc] using hb
  have hn := Ultrafilter.compl_mem_iff_notMem.mpr (mt (he t n).mpr hp)
  filter_upwards [h.persist (STerm.real (.compl (.const (hA t n)))) hn] with a ha
  refine iff_of_false (fun h ↦ ?_) hp
  obtain ⟨b,hb,hb'⟩ := (((he _ _).mp h).and ha.2).exists
  apply hb'
  simpa only [Finset.union_assoc,mem_ofPred_eq] using hb

private theorem control (hu : IsPPointIn N U) (h : StableIn N L H)
    (avoid : AvoidsIn N L U) (hr : Real N C)
    (hc : ∀ t n, ∀ᶠ e in L, ((t ∪ e, n) ∈ C ↔ (t, n) ∈ C))
    (hp : Real N p.A) (hm : {a | p.stem ∪ a ∈ colorSet C U} ∈ L) :
    ∃ q : Matet L, Real N q.A ∧ q.Ext p ∧ ∃ X, st X ∈ U ∧ ∀ r : Matet L,
      r.Ext q → ∀ n ∈ X, (r.stem,n) ∈ C := by
  have hcol := color_real hr hu.mem
  have hr' : Real N {a | p.stem ∪ a ∈ colorSet C U} := STerm.real (by rdef)
  obtain ⟨a,⟨ha,ha'⟩,hpa⟩ := ((h.persist hr' hm).and p.mem).exists
  let s := p.stem ∪ a
  let B := {t : Finset ℕ × ℕ | (s ∪ t.1,t.2) ∈ C}
  have hb : Real N B := STerm.real (by unfold B; rdef)
  have h₀ : st {n | (s,n) ∈ C} ∈ U := ha
  have htail : colorSet B U ∈ L := by
    filter_upwards [ha'] with t ht
    simpa only [colorSet,B,s,mem_ofPred_eq,Finset.union_assoc] using ht
  obtain ⟨X,hX,hL⟩ := h.constant hu avoid hb
    (fun t n ↦ by simpa only [B,mem_ofPred_eq,← Finset.union_assoc] using hc (s ∪ t) n)
    (by simpa [B] using h₀) htail
  have hXr : Real N X := hu.mem_model hX
  have hs : Real N {e | ∀ n ∈ X, (e,n) ∈ B} := STerm.real (by rdef)
  obtain ⟨q,hq,hqp,hqs,hq'⟩ := h.extend hp s (.inr ⟨a,hpa,rfl⟩) hs hL
  refine ⟨q,hq,hqp,_,st_inter hu hX h₀,fun r hr n hn ↦ ?_⟩
  rcases hr.2 with he|⟨e,he,he'⟩
  · rw [he,hqs]
    exact hn.2
  rw [he',hqs]
  exact hq' he n hn.1


open PPointLimit (Decisions Generates generates_of_decisions)

private theorem predictor (h : StableIn N L H) {D E : ZFSet.{u}} (hd : Decisions h.poset D E) :
    ∃ C : Set (Finset ℕ × ℕ), Real N C ∧
      (∀ t n, ∀ᶠ e in L, ((t ∪ e, n) ∈ C ↔ (t, n) ∈ C)) ∧
      ∀ p : Matet L, Real N p.A → ∀ n : ℕ,
      (ZFSet.pair (cd p) (en n) ∈ D → (p.stem, n) ∈ C) ∧
      (ZFSet.pair (cd p) (en n) ∈ E → (p.stem, n) ∉ C) := by
  obtain ⟨hr,hc,he⟩ := h.prediction (real_can h.poset.P_mem hd.yes.mem)
  refine ⟨_,hr,hc,fun p hp n ↦ ?_⟩
  rw [he]
  constructor
  · intro hy
    filter_upwards [p.mem] with a ha
    obtain ⟨q,hq,hqp,hqs,_⟩ := h.extend hp _ (.inr ⟨a,ha,rfl⟩) hp p.mem
    exact ⟨_,(h.mem_poset).mpr ⟨q,hq,rfl⟩,by simp [cd,hqs],
      hd.yes.mono ((h.le_poset hq hp).mpr hqp) hy⟩
  intro hn hy
  obtain ⟨a,⟨x,hx,hxs,hxd⟩,ha⟩ := (hy.and p.mem).exists
  obtain ⟨q,hq,hqp,hqs,_⟩ := h.extend hp _ (.inr ⟨a,ha,rfl⟩) hp p.mem
  obtain ⟨r,hr,rfl⟩ := h.mem_poset.mp hx
  simp only [cd,fst_pair] at hxs
  obtain ⟨v,hv,hvq,hvr⟩ := compatible hq hr (hqs.trans (en_injective hxs))
  exact hd.disjoint (hd.yes.mono ((h.le_poset hv hr).mpr hvr) hxd)
    (hd.no.mono ((h.le_poset hv hp).mpr (hvq.trans hqp)) hn)

private theorem decisions (hu : IsPPointIn N U) (h : StableIn N L H)
    (avoid : AvoidsIn N L U) {D E : ZFSet.{u}} (hd : Decisions h.poset D E)
    (hx : x ∈ h.poset.P) :
    ∃ q, h.poset.Le q x ∧ ∃ A ∈ U,
      (∀ i ∈ A, ∀ v, h.poset.Le v q → ∃ w, h.poset.Le w v ∧ ZFSet.pair w i ∈ D) ∨
      (∀ i ∈ A, ∀ v, h.poset.Le v q → ∃ w, h.poset.Le w v ∧ ZFSet.pair w i ∈ E) := by
  obtain ⟨p,hp,rfl⟩ := h.mem_poset.mp hx
  obtain ⟨C,hr,hc,hh⟩ := h.predictor hd
  rcases L.mem_or_compl_mem {a | p.stem ∪ a ∈ colorSet C U} with hm|hm
  · obtain ⟨q,hq,hqp,X,hX,hq'⟩ := h.control hu avoid hr hc hp hm
    refine ⟨_,(h.le_poset hq hp).mpr hqp,_,hX,.inl ?_⟩
    intro i hi v hv
    obtain ⟨n,hn,rfl⟩ := mem_st.mp hi
    obtain ⟨w,hw,hw'⟩ := hd.dense (pair_mem_pairSep.mp hv).1 (en_mem_omega n)
    refine ⟨w,hw,hw'.resolve_right ?_⟩
    obtain ⟨r,hr,rfl⟩ := h.mem_poset.mp (pair_mem_pairSep.mp hw).1
    exact fun he ↦ (hh r hr n).2 he (hq' r
      ((h.le_poset hr hq).mp (h.poset.le_trans hw hv)) n hn)
  have hm' : {a | p.stem ∪ a ∈ colorSet Cᶜ U} ∈ L := by
    filter_upwards [hm] with a ha
    have h' : Real N {n | (p.stem ∪ a,n) ∈ C} := STerm.real (by rdef)
    exact (st_dichotomy hu h').resolve_left ha
  obtain ⟨q,hq,hqp,X,hX,hq'⟩ := h.control hu avoid (STerm.real (.compl (.const hr)))
    (fun t n ↦ (hc t n).mono fun _ h ↦ not_congr h) hp hm'
  refine ⟨_,(h.le_poset hq hp).mpr hqp,_,hX,.inr ?_⟩
  intro i hi v hv
  obtain ⟨n,hn,rfl⟩ := mem_st.mp hi
  obtain ⟨w,hw,hw'⟩ := hd.dense (pair_mem_pairSep.mp hv).1 (en_mem_omega n)
  refine ⟨w,hw,hw'.resolve_left ?_⟩
  obtain ⟨r,hr,rfl⟩ := h.mem_poset.mp (pair_mem_pairSep.mp hw).1
  exact fun he ↦ hq' r ((h.le_poset hr hq).mp (h.poset.le_trans hw hv)) n hn
    ((hh r hr n).1 he)

/-- Preservation of the designated P-point by the coded Matet iterand. -/
public theorem generates {M : CTM.{u}} (h : StableIn M.carrier L H)
    (hu : IsPPointIn M.carrier U) (avoid : AvoidsIn M.carrier L U)
    {G : Set ZFSet.{u}} (hG : IsGeneric h.poset G) :
    Generates (M.extend _ hG).carrier U :=
  generates_of_decisions hu (fun _ _ hd _ hx ↦ h.decisions hu avoid hd hx) hG


/-- Decode the Matet conditions belonging to a generic family. -/
public def generic (L : Ultrafilter (Finset ℕ)) (G : Set ZFSet.{u}) :=
  {p : Matet L | cd p ∈ G}

private theorem of_mem (h : StableIn N L H) (hp : cd p ∈ h.poset.P) : Real N p.A := by
  obtain ⟨q,hq,he⟩ := h.mem_poset.mp hp
  have he' := (ZFSet.pair_inj.mp he).2
  exact show st p.A ∈ N by rwa [he']

variable {G : Set ZFSet.{u}}

private theorem meets (h : StableIn N L H) (hG : IsGeneric h.poset G) :
    Matet.Meets (generic L G) {z | Fn N z ∧ fu z ∈ L} := by
  constructor
  · intro p hp q hq
    obtain ⟨x,hx,hxp,hxq⟩ := hG.directed hp hq
    obtain ⟨r,hr,rfl⟩ := h.mem_poset.mp (hG.subset hx)
    exact ⟨r,hx,(h.le_poset hr (h.of_mem (hG.subset hp))).mp hxp,
      (h.le_poset hr (h.of_mem (hG.subset hq))).mp hxq⟩
  · intro k
    obtain ⟨x,hx,he,_⟩ := hG.meets_definable_denseBelow hG.one_mem
      (Q := fun y ↦ ∃ n ∈ de (Finset ℕ) (fst y), k < n)
      (by unfold Definable1; rdef [def_fst,DefTerm.var]) fun x hx _ ↦ by
        obtain ⟨p,hp,rfl⟩ := h.mem_poset.mp hx
        obtain ⟨w,_,hw,_,hw'⟩ := h.base _ hp p.mem
        have hwa := hw' (show w (k + 1) ∈ fu w from
          ⟨{k + 1},Finset.singleton_nonempty _,Finset.singleton_biUnion.symm⟩)
        obtain ⟨q,hq,hqp,hqs,_⟩ := h.extend hp _ (.inr ⟨_,hwa,rfl⟩) hp p.mem
        obtain ⟨n,hn⟩ := hw.nonempty (k + 1)
        refine ⟨_,h.mem_poset.mpr ⟨_,hq,rfl⟩,(h.le_poset hq hp).mpr hqp,n,?_,hw.le_of_mem hn⟩
        simp only [cd,fst_pair,de_en,hqs]
        exact Finset.mem_union_right _ hn
    obtain ⟨q,_,rfl⟩ := h.mem_poset.mp (hG.subset hx)
    simp only [cd,fst_pair,de_en] at he
    exact ⟨q,hx,he⟩
  rintro z ⟨hz,hl⟩
  have hz' := real_fu hz
  obtain ⟨x,hx,he,_⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun y ↦ rd (Finset ℕ) (snd y) ⊆ fu z)
    (by unfold Definable1; rdef [STerm.ofDef,def_snd,DefTerm.var]) fun x hx _ ↦ by
      obtain ⟨p,hp,rfl⟩ := h.mem_poset.mp hx
      obtain ⟨q,hq,hqp,_,hq'⟩ := h.extend hp _ (.inl rfl) hz' hl
      exact ⟨_,h.mem_poset.mpr ⟨_,hq,rfl⟩,(h.le_poset hq hp).mpr hqp,
        by simpa only [cd,snd_pair,rd_st] using hq'⟩
  obtain ⟨q,_,rfl⟩ := h.mem_poset.mp (hG.subset hx)
  exact ⟨q,hx,by simpa only [cd,snd_pair,rd_st] using he⟩

private theorem real_generic {M : CTM.{u}} (h : StableIn M.carrier L H)
    (hG : IsGeneric h.poset G) :
    Real (M.extend _ hG).carrier (Matet.real (generic L G)) := by
  have hGs : genericSet h.poset G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension h.poset hG.toIsFilter
  have ht : DefinablePred (M.extend _ hG).carrier (fun ρ ↦ ∃ x ∈ genericSet h.poset G,
      de ℕ (ρ 0) ∈ de (Finset ℕ) (fst x)) := by
    refine .bex' (.const hGs) ?_
    rdef [def_fst,DefTerm.var]
  refine STerm.real (ht.of_iff fun ρ _ ↦ ⟨?_,?_⟩)
  · rintro ⟨x,hx,he⟩
    have hx' := (mem_genericSet hG.subset).mp hx
    obtain ⟨p,_,rfl⟩ := h.mem_poset.mp (hG.subset hx')
    exact ⟨p,hx',by simpa only [cd,fst_pair,de_en] using he⟩
  rintro ⟨p,hp,he⟩
  exact ⟨_,(mem_genericSet hG.subset).mpr hp,by simpa only [cd,fst_pair,de_en] using he⟩

end StableIn

private theorem inc_sub {X : Set ℕ} (hx : Real N X) (hi : X.Infinite) :
    ∃ m, Fn N m ∧ StrictMono m ∧ ∀ n : ℕ, m n ∈ X := by
  obtain ⟨m,hm,_,h⟩ := chain (N := N) (R := fun i j : ℕ ↦ i < j ∧ j ∈ X)
    (by unfold Definable2; rdef) 0 fun i ↦ by
      obtain ⟨j,hj,he⟩ := hi.exists_gt i
      exact ⟨j,he,hj⟩
  exact ⟨fun i ↦ m (i + 1),hm.app (.succ (.ofDef (.var 0))),
    strictMono_nat_of_lt_succ (fun i ↦ (h (i+1)).1),fun i ↦ (h i).2⟩

private theorem inf_st {X : Set ℕ} (h : X.Infinite) : IsInfiniteSubOmega (st.{u} X) := by
  refine ⟨st_subset _,fun i hi ↦ ?_⟩
  obtain ⟨k,rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨n,hn,hkn⟩ := h.exists_gt k
  exact ⟨_,en_mem_st.mpr hn,zfNat_mem_iff.mpr hkn⟩

private theorem inf_rd {x : ZFSet.{u}} (h : IsInfiniteSubOmega x) : (rd ℕ x).Infinite := by
  refine infinite_of_forall_exists_gt fun i ↦ ?_
  obtain ⟨k,hk,hi⟩ := h.2 _ (zfNat_mem_omega i)
  obtain ⟨n,rfl⟩ := mem_omega_iff.mp (h.1 hk)
  exact ⟨n,hk,zfNat_mem_iff.mp hi⟩

private theorem almost_st {X : Set ℕ} {A : ZFSet.{u}} (h : (X \ rd ℕ A).Finite) :
    Forcing.AlmostSubset (st X) A := by
  obtain ⟨k,hk⟩ := h.bddAbove
  refine ⟨_,zfNat_mem_omega k,fun i hi he ↦ ?_⟩
  obtain ⟨n,hn,rfl⟩ := mem_st.mp hi
  exact by_contra fun h ↦ (zfNat_mem_iff.mp he).not_ge (hk ⟨hn,h⟩)

private theorem dichotomy {U : ZFSet.{u}} (hu : Ultra N U) {A : Set ℕ} (ha : Real N A) :
    st A ∈ U ∨ st Aᶜ ∈ U := by
  apply (hu.2.2.2.2 _ (real_mem ha)).imp_right
  intro h
  convert h using 1
  ext x
  simp only [st,ZFSet.mem_sep,ZFSet.mem_sdiff,mem_compl_iff]
  tauto

private theorem reach_in {U b : ZFSet.{u}} {X : Set ℕ} {z : Seq}
    (hu : Ultra N U) (hb : IsInfiniteSubOmega b) (hbN : b ∈ N) (hz : Fn N z)
    (hX : (X \ tot z).Finite) (ha : st (shadow (blocks (rd ℕ b)) (tot z)) ∉ U) :
    ReachesIn b (st X) U := by
  have hbr := real_rd (α := ℕ) hbN
  have hr : Real N (blocks (rd ℕ b)) := by
    apply STerm.real
    unfold blocks
    rdef
  have h' := (dichotomy hu (real_shadow hr hz)).resolve_left ha
  rw [← reaches_eq (inf_rd hb)] at h'
  obtain ⟨k,hk⟩ := hX.bddAbove
  have hkU : st {n : ℕ | k < n} ∈ U := by
    have hr' : Real N {n : ℕ | k < n} := STerm.real (by rdef)
    apply (dichotomy hu hr').resolve_right
    intro h
    obtain ⟨x,hx,hl⟩ := (inf_rd (hu.2.1 _ h)).exists_gt k
    rw [rd_st] at hx
    exact hx hl
  refine ⟨_,hu.2.2.1 _ h' _ hkU,fun m hm ↦ ?_⟩
  obtain ⟨h₁,h₂⟩ := ZFSet.mem_inter.mp hm
  obtain ⟨i,⟨t,ht,hit,he⟩,rfl⟩ := mem_st.mp h₁
  have hki : k < i := en_mem_st.mp h₂
  refine ⟨en t,ht,zfNat_mem_iff.mpr hit,fun x hx hxt ↦ ?_⟩
  obtain ⟨n,hn,rfl⟩ := mem_st.mp hx
  by_cases hh : n ∈ tot z
  · exact zfNat_subset_iff.mpr (he _ hh (zfNat_subset_iff.mp hxt))
  exact zfNat_subset_iff.mpr ((hk ⟨hn,hh⟩).trans hki.le)

/-- What the ordered-union ultrafilter must supply at a special stage. -/
public structure Requirements (S : Levels N κ d) (F : Finset ZFSet.{u})
    (L : Ultrafilter (Finset ℕ)) : Prop where
  /-- Each earlier set almost contains a support. -/
  gaps : ∀ a ∈ κ, ∃ z, Fn N z ∧ fu z ∈ L ∧ (tot z \ rd ℕ (apply d a)).Finite
  /-- All designated ultrafilters can be avoided. -/
  avoid : ∀ U ∈ F, AvoidsIn N L U
  /-- Each function admits a change of index valid on suitable supports. -/
  intervals : ∀ f ∈ omegaFunsIn N, ∃ p, Fn N p ∧ StrictMono p ∧
    ∀ a ∈ κ, f ∈ S.M a → ∃ z, Fn N z ∧ fu z ∈ L ∧ ∀ᶠ x in atTop, x ∈ tot z →
      Icc (p x) (de ℕ (apply f (en (p x)))) ⊆ rd ℕ (apply d a)

/-- Existence of the ordered-union ultrafilter with all restrictions,
in any model satisfying the inductive hypotheses at a special stage. -/
public theorem Levels.exists_stable (S : Levels N κ d) (hCH : CHIn N)
    (hs : HasInjectionIn N κ (aleph1In N)) (hF : ∀ U ∈ F, U ∈ N ∧ Ultra N U) :
    ∃ L H, StableIn N L H ∧ Requirements S F L := by
  obtain ⟨W,_,hg,ha,ht⟩ := S.tower hCH hs hF
  obtain ⟨L,hL⟩ := W.extension
  refine ⟨L,_,W.stable hL,fun a h ↦ ?_,fun U hu R hr hR ↦ ?_,fun f hf ↦ ?_⟩
  · obtain ⟨i,hi,he⟩ := hg a h
    exact ⟨_,W.fn i hi,hL i hi,he⟩
  · obtain ⟨i,hi,he⟩ := ha R hr hR
    exact ⟨_,W.fn i hi,W.block i hi,hL i hi,he _ hu⟩
  obtain ⟨p,hp,hpi,h⟩ := ht f hf
  refine ⟨p,hp,hpi,fun a ha hf ↦ ?_⟩
  obtain ⟨i,hi,he⟩ := h a ha hf
  exact ⟨_,W.fn i hi,hL i hi,he⟩

namespace Requirements

variable {M : CTM.{u}} {S : Levels M.carrier κ d} {G : Set ZFSet.{u}}

/-- A special-stage generic keeps the interval hypothesis true at the next model. -/
public theorem cover (h : Requirements S F L) (hl : StableIn M.carrier L H)
    (hG : IsGeneric hl.poset G) (f) (hf : f ∈ omegaFunsIn M.carrier) :
    ∃ p, Fn (M.extend _ hG).carrier p ∧ StrictMono p ∧
      ∀ a ∈ κ, f ∈ S.M a → Covers (fun x ↦ de ℕ (apply f (en x))) p (rd ℕ (apply d a)) := by
  have hmeets := hl.meets hG
  obtain ⟨m,hm,hmi,hm'⟩ := inc_sub (hl.real_generic hG) hmeets.infinite
  obtain ⟨p,hp,hpi,h⟩ := h.intervals f hf
  have hp' := fn_up (N := (M.extend _ hG).carrier) (subset_genericExtension _ hG.one_mem) hp
  refine ⟨p ∘ m,hp'.app hm,hpi.comp hmi,fun a ha hfa ↦ ?_⟩
  obtain ⟨z,hz,hzL,hz'⟩ := h a ha hfa
  obtain ⟨k,hk⟩ := (hmeets.diag (show z ∈ _ from ⟨hz,hzL⟩)).bddAbove
  filter_upwards [hmi.tendsto_atTop.eventually hz',eventually_gt_atTop k] with n hn hnk
  exact hn (by_contra fun hne ↦ (hnk.trans_le hmi.le_apply).not_ge (hk ⟨hm' n,hne⟩))

/-- The generic diagonalizes the listed gaps and satisfies the cut constraints
of both guessed ultrafilters. -/
public theorem solves (h : Requirements S F L) (hl : StableIn M.carrier L H)
    (hG : IsGeneric hl.poset G) {U V E : ZFSet.{u}}
    (hu : U ∈ F) (hv : V ∈ F) (hU : Ultra M.carrier U) (hV : Ultra M.carrier V)
    (he : ∀ b ∈ E, b ∈ M.carrier ∧ IsInfiniteSubOmega b)
    {D : ZFSet.{u}} (hd : ∀ a ∈ κ, ∀ A, ZFSet.pair a A ∈ D → A = apply d a) :
    SolvesStage (M.extend _ hG).carrier E D κ U V := by
  have hm := hl.meets hG
  refine ⟨_,hl.real_generic hG,inf_st hm.infinite,fun a ha A hA ↦ ?_,fun b hb ↦ ?_⟩
  · obtain ⟨z,hz,hzL,hz'⟩ := h.gaps a ha
    rw [hd a ha A hA]
    apply almost_st
    refine ((hm.diag (z := z) ⟨hz,hzL⟩).union hz').subset ?_
    intro x hx
    by_cases he : x ∈ tot z
    · exact .inr ⟨he,hx.2⟩
    exact .inl ⟨hx.1,he⟩
  obtain ⟨hbn,hbi⟩ := he _ hb
  have hbr := real_rd (α := ℕ) hbn
  have hr : Real M.carrier (blocks (rd ℕ b)) := by
    apply STerm.real
    unfold blocks
    rdef
  have aux (W) (hw : W ∈ F) (hW : Ultra M.carrier W) :
      ReachesIn b (st (Matet.real (StableIn.generic L G))) W := by
    obtain ⟨z,hz,_,hzL,hz'⟩ := h.avoid _ hw _ hr (blocks_finite (inf_rd hbi))
    exact reach_in hW hbi hbn hz (hm.diag ⟨hz,hzL⟩) hz'
  exact ⟨aux _ hu hU,aux _ hv hV⟩

end Requirements

/-- The holes prescribed by a function guess are based at the members of X. -/
public def remainder (f : ℕ → ℕ) (X : Set ℕ) :=
  {n | ∀ i ∈ X, i ≤ n → f i < n}

private theorem real_remainder {f : ℕ → ℕ} {X : Set ℕ} (hf : Fn N f) (hx : Real N X) :
    Real N (remainder f X) := by
  apply STerm.real
  unfold remainder
  rdef [hf.app]

private theorem misses_remainder {f : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
    {X : Set ℕ} (hx : X.Infinite) :
    ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧
      ∀ x ∈ st (remainder (read ℕ f) X), n ⊆ x → ¬ x ⊆ apply f n := by
  intro k hk
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨n,hn,hin⟩ := hx.exists_gt i
  refine ⟨_,zfNat_mem_omega n,zfNat_mem_iff.mpr hin,fun x hx he hs ↦ ?_⟩
  obtain ⟨j,hj,rfl⟩ := mem_st.mp hx
  have h := hj n hn (zfNat_subset_iff.mp he)
  have he' := en_de (α := ℕ) (apply_mem_codomain hf (en_mem_omega n))
  exact (zfNat_subset_iff.mp (show zfNat j ⊆ zfNat (read ℕ f n) by
    change en j ⊆ en (de ℕ (apply f (en n)))
    rw [he']
    exact hs)).not_gt h

namespace StableIn

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

private theorem many_intervals (h : StableIn M.carrier L H) (hG : IsGeneric h.poset G)
    {f g : ℕ → ℕ} (hf : Fn M.carrier f) (hg : Fn M.carrier g) :
    {n | Icc n (g n) ⊆ remainder f (Matet.real (generic L G))}.Infinite := by
  refine infinite_of_forall_exists_gt fun k ↦ ?_
  let Q (y : ZFSet.{u}) := ∃ n : ℕ, k < n ∧
    (∀ i ∈ de (Finset ℕ) (fst y), f i < n) ∧
    ∀ e ∈ rd (Finset ℕ) (snd y), ∀ j ∈ e, g n < j
  have hd : Definable1 M.carrier Q := by
    unfold Definable1 Q
    rdef [hf.app,hg.app,STerm.ofDef,def_fst,def_snd,DefTerm.var]
  obtain ⟨x,hx,he,_⟩ := hG.meets_definable_denseBelow hG.one_mem hd fun x hx _ ↦ by
    obtain ⟨p,hp,rfl⟩ := h.mem_poset.mp hx
    let n := max k (p.stem.sup f) + 1
    have hr : Real M.carrier {e : Finset ℕ | ∀ j ∈ e, g n + 1 ≤ j} := STerm.real (by rdef)
    obtain ⟨q,hq,hqp,hqs,hq'⟩ := h.extend hp _ (.inl rfl) hr (h.high _)
    refine ⟨_,h.mem_poset.mpr ⟨_,hq,rfl⟩,(h.le_poset hq hp).mpr hqp,?_⟩
    simp only [Q,cd,fst_pair,snd_pair,de_en,rd_st,hqs]
    exact ⟨n,Nat.lt_succ_of_le (le_max_left _ _),fun i hi ↦
      Nat.lt_succ_of_le ((Finset.le_sup (f := f) hi).trans (le_max_right _ _)),hq'⟩
  obtain ⟨p,hp,rfl⟩ := h.mem_poset.mp (hG.subset hx)
  simp only [Q,cd,fst_pair,snd_pair,de_en,rd_st] at he
  obtain ⟨n,hkn,hs,hA⟩ := he
  refine ⟨n,?_,hkn⟩
  rintro j hj i ⟨q,hq,hi⟩ hij
  obtain ⟨y,hy,hyp,hyq⟩ := hG.directed hx hq
  obtain ⟨r,hr,rfl⟩ := h.mem_poset.mp (hG.subset hy)
  have hir := Matet.stem_subset ((h.le_poset hr (h.of_mem (hG.subset hq))).mp hyq) hi
  refine (hs i ?_).trans_le hj.1
  rcases ((h.le_poset hr hp).mp hyp).2 with h|⟨e,he,h⟩
  · rwa [h] at hir
  rw [h] at hir
  exact (Finset.mem_union.mp hir).resolve_right fun h ↦ (hA e he i h).not_ge (hij.trans hj.2)

/-- When a function is guessed, the holes prescribed at the generic cuts
miss infinitely many intervals, while each other old function still has
intervals in the remainder along a sequence in the extension. -/
public theorem ordinary (h : StableIn M.carrier L H) (hG : IsGeneric h.poset G)
    {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn M.carrier) :
    let X := Matet.real (generic L G)
    let A := remainder (fun i ↦ de ℕ (apply f (en i))) X
    Real (M.extend _ hG).carrier A ∧
    (∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      k ∈ n ∧ ∀ x ∈ st A, n ⊆ x → ¬ x ⊆ apply f n) ∧
    ∀ g : ℕ → ℕ, Fn M.carrier g → ∃ m, Fn (M.extend _ hG).carrier m ∧
      StrictMono m ∧ Covers g m A := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hf' : Fn M.carrier (read ℕ f) := fn_apply (mem_omegaFunsIn.mp hf).1
  have hA := real_remainder (fn_up hsub hf') (h.real_generic hG)
  refine ⟨hA,misses_remainder (mem_omegaFunsIn.mp hf).2 (h.meets hG).infinite,
    fun g hg ↦ ?_⟩
  have hg' := fn_up hsub hg
  have hd : Real (M.extend _ hG).carrier
      {n | ∀ j, n ≤ j ∧ j ≤ g n → j ∈ remainder (read ℕ f) (Matet.real (generic L G))} :=
    STerm.real (by rdef [hg'.app])
  obtain ⟨m,hm,hmi,h⟩ := inc_sub hd (h.many_intervals hG hf' hg)
  exact ⟨m,hm,hmi,.of_forall fun n x hx ↦ h n x hx⟩

end StableIn

/-- The interval lifting property between two intermediate models. -/
public def Lifts (D : ZFSet.{u} → Set ZFSet.{u}) (d i j : ZFSet.{u}) : Prop :=
  ∀ f : ℕ → ℕ, Fn (D i) f → ∃ p, Fn (D j) p ∧ StrictMono p ∧
    ∀ a ∈ j, i ⊆ a → Covers f p (rd ℕ (apply d a))

private def coversRaw (f p a : ZFSet.{u}) :=
  Covers (read ℕ f) (read ℕ p) (rd ℕ a)

private theorem def_raw : Definable3 N coversRaw := by
  have hd : Definable3 N (fun f p a ↦ ∃ k, ∀ x, k ≤ x → ∀ i,
      read ℕ p x ≤ i ∧ i ≤ read ℕ f (read ℕ p x) → i ∈ rd ℕ a) := by
    unfold Definable3
    rdef [term_read,DefTerm.var]
  refine hd.of_iff fun _ _ ↦ ?_
  simp only [coversRaw,Covers,eventually_atTop]
  rfl

private def nested (x y : ZFSet.{u}) : Prop :=
  (∀ n, read ℕ x n ≤ read ℕ y n) ∧ range (read ℕ y) ⊆ range (read ℕ x)

private theorem def_nested : Definable2 N nested := by
  have h : Definable2 N (fun x y ↦ (∀ n, read ℕ x n ≤ read ℕ y n) ∧
      ∀ n, ∃ k, read ℕ x k = read ℕ y n) := by
    unfold Definable2
    rdef [term_read,DefTerm.var]
  exact h.of_iff fun _ _ ↦ ⟨fun h ↦ ⟨h.1,range_subset_iff.mpr h.2⟩,
    fun h ↦ ⟨h.1,range_subset_iff.mp h.2⟩⟩

omit [TransitiveModel N] in
private theorem diagonal {m : ℕ → ℕ → ℕ} {D : Set (Set ℕ)} {f : ℕ → ℕ}
    (hr : Fn N (fun n ↦ m n n)) (hm : ∀ n, StrictMono (m n))
    (hs : ∀ n, (∀ k, m n k ≤ m (n + 1) k) ∧ range (m (n + 1)) ⊆ range (m n))
    (hc : ∀ A ∈ D, ∃ n, Covers f (m n) A) :
    ∃ p, Fn N p ∧ StrictMono p ∧ ∀ A ∈ D, Covers f p A := by
  have ho : StrictMono (fun n ↦ m n n) := strictMono_nat_of_lt_succ fun n ↦
    ((hs n).1 n).trans_lt (hm _ n.lt_succ_self)
  refine ⟨_,hr,ho,fun A ha ↦ ?_⟩
  obtain ⟨i,hi⟩ := hc A ha
  obtain ⟨k,hk⟩ := eventually_atTop.mp hi
  filter_upwards [eventually_ge_atTop i,eventually_ge_atTop (m i k)] with n hn hn'
  have h : range (m n) ⊆ range (m i) := by
    clear hn'
    induction n, hn using Nat.le_induction with
    | base => exact Subset.rfl
    | succ n _ ih => exact (hs n).2.trans ih
  obtain ⟨j,hj⟩ := h (mem_range_self n)
  change Icc (m n n) (f (m n n)) ⊆ A
  rw [← hj]
  exact hk j ((hm i).le_iff_le.mp (hn'.trans (ho.le_apply.trans hj.ge)))

private noncomputable def available (N : Set ZFSet.{u}) [TransitiveModel N]
    (κ d i f : ZFSet.{u}) (old : ZFSet.{u} → ZFSet.{u} → Prop) :=
  ZFSet.sep (fun x ↦ i ⊆ fst x ∧ old (fst x) (snd x) ∧ StrictMono (read ℕ (snd x)) ∧
    ∀ a ∈ fst x, i ⊆ a → coversRaw f (snd x) (apply d a)) (ZFSet.prod κ (omegaFunsIn N))

private theorem available_mem {i f : ZFSet.{u}} (hk : κ ∈ N) (hd : d ∈ N) (hi : i ∈ N)
    (hf : f ∈ N) {old : ZFSet.{u} → ZFSet.{u} → Prop} (ht : Definable2 N old) :
    available N κ d i f old ∈ N := by
  refine sep_mem_of_definable ?_ (prod_mem hk omegaFunsIn_mem)
  zfdef [ht,def_inc,def_raw]
  all_goals rdef [def_fst,def_snd,DefTerm.var]

private theorem cofinal {κ : ZFSet.{u}} (hne : ¬CountablyBounded N κ)
    (hi : ∃ i, i ∈ κ) :
    ∃ g ∈ N, (∀ n ∈ ZFSet.omega, apply g n ∈ κ) ∧
      ∀ a ∈ κ, ∃ n : ℕ, apply g (en n) ∉ a := by
  unfold CountablyBounded at hne
  push Not at hne
  obtain ⟨T,hT,ht,hc,he⟩ := hne
  rcases (isCountableIn_iff_empty_or_surj hT).mp hc with rfl | ⟨g,hg,hgf,hgs⟩
  · obtain ⟨i,hi⟩ := hi
    exact (he i hi (ZFSet.empty_subset _)).elim
  refine ⟨g,hg,fun n hn ↦ ht (apply_mem_codomain hgf hn),fun a ha ↦ ?_⟩
  by_contra! hh
  apply he _ ha
  intro x hx
  obtain ⟨n,hn,he⟩ := hgs x hx
  have h := hh (de ℕ n)
  rwa [en_de hn,apply_eq_of_mem (isFunction_of_isFunc hgf) he] at h

/-- At countable cofinality, countable dependent choice inside the last
model gives a diagonal interval witness. The individual earlier models
are needed only through the membership test on functions. -/
public theorem lifts_countable {D : ZFSet.{u} → Set ZFSet.{u}}
    (htm : ∀ i, TransitiveModel (D i)) (hk : κ ∈ N) (hd : d ∈ N)
    (ho : IsLimitOrdinal κ) (hc : ¬CountablyBounded N κ)
    (hsub : ∀ i ∈ κ, D i ⊆ N) (hmono : ∀ i ∈ κ, ∀ j ∈ κ, i ⊆ j → D i ⊆ D j)
    {old : ZFSet.{u} → ZFSet.{u} → Prop} (ht : Definable2 N old)
    (hs : ∀ i ∈ κ, ∀ f ∈ omegaFunsIn N, old i f ↔ f ∈ D i)
    (ih : ∀ j ∈ κ, ∀ i ∈ j, Lifts D d i j) {i} (hi : i ∈ κ)
    {f : ℕ → ℕ} (hf : Fn (D i) f) :
    ∃ p, Fn N p ∧ StrictMono p ∧ ∀ a ∈ κ, i ⊆ a → Covers f p (rd ℕ (apply d a)) := by
  let : ∀ j, TransitiveModel (D j) := htm
  obtain ⟨F,hF,rfl⟩ := code_fn (fn_up (hsub _ hi) hf)
  obtain ⟨g,hg,hgk,hgc⟩ := cofinal hc ⟨i,hi⟩
  let A := available N κ d i F old
  have ha : A ∈ N := available_mem hk hd (trans hk hi) (mem_omegaFunsIn.mp hF).1 ht
  obtain ⟨p,hp,hp'⟩ := code_fn (N := D i) (f := (id : ℕ → ℕ)) (Term.ofDef (.var 0))
  have hpN := omega_up (hsub _ hi) hp
  have h0 : ZFSet.pair i p ∈ A := by
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi,hpN⟩,?_⟩
    simp only [fst_pair,snd_pair,hp']
    exact ⟨fun _ h ↦ h,(hs _ hi _ hpN).mpr (mem_omegaFunsIn.mp hp).1,
      strictMono_id,fun a h hh ↦ (ZFSet.mem_irrefl _ (hh h)).elim⟩
  obtain ⟨r,hr,_,hstep⟩ := exists_omega_chain_of_step ha h0
    (Step := fun n x y ↦ apply g n ∈ fst y ∧ nested (snd x) (snd y))
    (by zfdef [def_nested]; all_goals rdef [def_fst,def_snd,DefTerm.var]) fun n hn x hx ↦ by
      obtain ⟨hx,he⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨j,hj,q,hq,rfl⟩ := ZFSet.mem_prod.mp hx
      simp only [fst_pair,snd_pair] at he
      obtain ⟨hij,hq',hm,hcov⟩ := he
      obtain ⟨b,hb,hjb,hgb⟩ := exists_larger ho.1 hj (hgk _ hn)
      have hb' := ho.2.2 _ hb
      have hj' := (ho.1.mem hb').subset_of_mem hjb
      have hfj := fn_up (hmono _ hi _ hj hij) hf
      have hqj : Fn (D j) (read ℕ q) := fn_apply ((hs _ hj _ hq).mp hq')
      obtain ⟨u,hu,hu',hu''⟩ := ih _ hb' _ hjb (read ℕ F ∘ read ℕ q) (hfj.app hqj)
      obtain ⟨v,hv,hv'⟩ := code_fn (f := read ℕ q ∘ u) ((fn_up (hmono _ hj _ hb' hj') hqj).app hu)
      have hvN := omega_up (hsub _ hb') hv
      refine ⟨ZFSet.pair (insert b b) v, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hb',hvN⟩,?_⟩,?_⟩
      · simp only [fst_pair,snd_pair,hv']
        refine ⟨hij.trans hj',(hs _ hb' _ hvN).mpr (mem_omegaFunsIn.mp hv).1,hm.comp hu',
          fun a ha hia ↦ ?_⟩
        unfold coversRaw
        rw [hv']
        rcases ((ho.1.mem hb').mem ha).mem_or_subset (ho.1.mem hj) with he|he
        · exact Covers.comp (hcov a he hia) hu'
        exact Covers.extend (hu'' a ha he) hm
      simp only [fst_pair,snd_pair,nested,hv']
      exact ⟨hgb,fun k ↦ hm.monotone hu'.le_apply,range_comp_subset_range _ _⟩
  obtain ⟨hrN,hrf⟩ := (mem_funsIn omega_mem ha).mp hr
  let m (n : ℕ) := read ℕ (snd (apply r (en n)))
  have hm (n : ℕ) := (ZFSet.mem_sep.mp (apply_mem_codomain hrf (en_mem_omega n))).2
  have hf' : Fn N (fun n ↦ m n n) := by
    have hv : Term N (fun ρ ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
    exact term_read (def_snd (DefTerm.apply (.const hrN) (term_en hv))) hv
  let B := {X | ∃ a ∈ κ, i ⊆ a ∧ X = rd ℕ (apply d a)}
  obtain ⟨w,hw,hwi,h⟩ := diagonal (m := m) (f := read ℕ F) (D := B) hf'
    (fun n ↦ (hm n).2.2.1) (fun n ↦ (hstep n).2) fun X hX ↦ by
      obtain ⟨a,ha,hia,rfl⟩ := hX
      obtain ⟨n,hn⟩ := hgc a ha
      have h := ((ho.1.mem (hgk _ (en_mem_omega n))).mem_or_subset (ho.1.mem ha)).resolve_left hn
      have h' : apply g (en n) ∈ fst (apply r (en (n + 1))) := (hstep n).1
      have hj := (ZFSet.mem_sep.mp (apply_mem_codomain hrf (en_mem_omega (n + 1)))).1
      obtain ⟨j,hj,_,_,he⟩ := ZFSet.mem_prod.mp hj
      have hh : fst (apply r (en (n + 1))) ∈ κ := by rw [he,fst_pair]; exact hj
      exact ⟨n + 1,(hm _).2.2.2 _ ((ho.1.mem ha).mem_of_subset_of_mem (ho.1.mem hh) h h') hia⟩
  exact ⟨w,hw,hwi,fun a ha hia ↦ h _ ⟨a,ha,hia,rfl⟩⟩


private theorem below_read {g h : ZFSet.{u}} (hg : g ∈ omegaFunsIn K) (hh : h ∈ omegaFunsIn K)
    (hb : Scale.Below g h) : ∀ᶠ n in atTop, read ℕ g n ≤ read ℕ h n := by
  have hgf := (mem_omegaFunsIn.mp hg).2
  have hhf := (mem_omegaFunsIn.mp hh).2
  obtain ⟨m,hm,h⟩ := Scale.Below.apply_mem hgf hhf hb
  obtain ⟨m,rfl⟩ := mem_omega_iff.mp hm
  filter_upwards [eventually_ge_atTop m] with n hn
  have he := h _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn)
  apply le_of_lt
  apply zfNat_mem_iff.{u}.mp
  change en (de ℕ (apply _ (en n))) ∈ en (de ℕ (apply _ (en n)))
  rwa [en_de (apply_mem_codomain hgf (en_mem_omega n)),
    en_de (apply_mem_codomain hhf (en_mem_omega n))]

/-- The required covering bound follows from CH in the earlier model and
preservation of ω₁. Bound all the indices in an old scale at once. -/
public theorem old_bound (hsub : K ⊆ N) (he : aleph1In K = aleph1In N)
    (hc : CHIn K) (h : ℕ → ℕ → ℕ) (hr : Fn N (fun s : ℕ × ℕ ↦ h s.1 s.2))
    (ho : ∀ i, Fn K (h i)) :
    ∃ g, Fn K g ∧ ∀ k, ∀ᶠ n in atTop, h k n ≤ g n := by
  obtain ⟨t,ht,htf,hti,hts⟩ := Scale.exists_scale hc
  have hd : Definable2 N (fun x y ↦ ∃ k, ∀ n, k ≤ n → h (de ℕ x) n ≤ read ℕ (apply t y) n) := by
    have h' {a b : (ℕ → ZFSet.{u}) → ℕ} (ha : Term N a) (hb : Term N b) :
        Term N (fun ρ ↦ h (a ρ) (b ρ)) := hr.app (ha.prodMk hb)
    unfold Definable2
    rdef [h',term_read,DefTerm.apply,DefTerm.var]
    exact .const (hsub ht)
  obtain ⟨j,hj,hj'⟩ := regular_bound aleph1In_mem isRegularCardinalIn_aleph1In
    omega_mem_aleph1In omega_mem (hasInjectionIn_refl omega_mem) hd fun x _ ↦ by
      obtain ⟨f,hf,he'⟩ := code_fn (ho (de ℕ x))
      obtain ⟨i,hi,hb⟩ := hts f hf
      refine ⟨i,he ▸ hi,?_⟩
      rw [← he']
      exact eventually_atTop.mp (below_read hf (apply_mem_codomain htf hi) hb)
  rw [← he] at hj
  have hgj := apply_mem_codomain htf hj
  refine ⟨read ℕ (apply t j),fn_apply (mem_omegaFunsIn.mp hgj).1,fun k ↦ ?_⟩
  obtain ⟨i,hi,hih⟩ := hj' _ (en_mem_omega k)
  rw [de_en] at hih
  have hi' := isOrdinal_aleph1In.isTransitive _ hj hi
  filter_upwards [eventually_atTop.mpr hih,
    below_read (apply_mem_codomain htf hi') hgj (hti j hj i hi)] with n h₁ h₂
  exact h₁.trans h₂

/-- Mapping only old functions to old levels suffices at successor stages. -/
public theorem lifts_succ {D : ZFSet.{u} → Set ZFSet.{u}} {j i : ZFSet.{u}}
    (htm : ∀ i, TransitiveModel (D i)) (ho : j.IsOrdinal)
    (hio : i.IsOrdinal) (hi : i ⊆ j) (hm : D i ⊆ D j) (hm' : D j ⊆ D (insert j j))
    (ih : i ∈ j → Lifts D d i j)
    (hs : ∀ g : ℕ → ℕ, Fn (D j) g → ∃ u, Fn (D (insert j j)) u ∧ StrictMono u ∧
      Covers g u (rd ℕ (apply d j))) : Lifts D d i (insert j j) := by
  let : ∀ i, TransitiveModel (D i) := htm
  intro f hf
  obtain ⟨p,hp,hpi,hp'⟩ : ∃ p, Fn (D j) p ∧ StrictMono p ∧
      ∀ a ∈ j, i ⊆ a → Covers f p (rd ℕ (apply d a)) := by
    by_cases h : i ∈ j
    · exact ih h _ hf
    refine ⟨id, Term.ofDef (.var 0),strictMono_id,fun a ha he ↦ ?_⟩
    exact (h (hio.mem_of_subset_of_mem ho he ha)).elim
  obtain ⟨u,hu,hui,hu'⟩ := hs (f ∘ p) ((fn_up hm hf).app hp)
  refine ⟨p ∘ u,(fn_up hm' hp).app hu,hpi.comp hui,fun a ha hia ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp ha with rfl|ha
  · exact hu'.extend hpi
  exact (hp' a ha hia).comp hui


namespace Form

open Over TreePoset FormulaMeta

variable {a b : (ℕ → ZFSet.{u}) → ZFSet.{u}} {α β : Type} [Coded α] [Coded β]

private abbrev Raw (a : (ℕ → ZFSet.{u}) → ZFSet.{u}) :=
  CaptureFormula.Term (fun _ _ ρ ↦ a ρ)

private theorem raw_fst (ha : Raw a) : Raw (fun ρ ↦ fst (a ρ)) :=
  PointProduct.Single.Formula.term_fst ha

private theorem raw_snd (ha : Raw a) : Raw (fun ρ ↦ snd (a ρ)) :=
  PointProduct.Single.Formula.term_snd ha

private theorem raw_app (ha : Raw a) (hb : Raw b) : Raw (fun ρ ↦ apply (a ρ) (b ρ)) :=
  term_apply ha hb

private theorem raw_pair (ha : Raw a) (hb : Raw b) : Raw (fun ρ ↦ ZFSet.pair (a ρ) (b ρ)) :=
  ha.pair hb

private theorem uniform {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (h : Uniform fun V _ ρ ↦ R V ρ) : Over N R := by
  obtain ⟨φ,hφ⟩ := h
  refine ⟨φ.reindex (2 * ·),fun _ ↦ ∅,fun _ ↦ empty_mem _,fun V _ _ ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  simpa [Function.comp_def] using hφ V ρ hρ

private theorem mem (ha : Raw a) (hb : Raw b) : Over N (fun _ ρ ↦ a ρ ∈ b ρ) :=
  uniform (CaptureFormula.mem ha hb)

private theorem eq (ha : Raw a) (hb : Raw b) : Over N (fun _ ρ ↦ a ρ = b ρ) :=
  uniform (CaptureFormula.eq ha hb)

private theorem isFunc (ha : Raw a) :
    Over N (fun _ ρ ↦ ZFSet.IsFunc ZFSet.omega ZFSet.omega (a ρ)) := by
  apply uniform
  change CaptureFormula.Term _ at ha
  uform_auto [ha]

private theorem num_de (ha : Raw a) : Number N (fun ρ ↦ de α (a ρ)) := by
  refine (Over.and (eq (.var 0) ha.shift.shift)
    (Over.reindex (Number.var 0 (α := α) (M := N)) (fun | 0 => 1 | _ => 0))).ex
    |>.of_iff fun V _ _ ρ hρ ↦ ?_
  exact ⟨fun ⟨x,_,he,h⟩ ↦ by beta_reduce; rw [← show x = a (fun i ↦ ρ (i + 1)) from he]; exact h,
    fun h ↦ ⟨_,ha.mem V _ (fun i ↦ hρ (i + 1)),rfl,h⟩⟩

private theorem read_num {s : (ℕ → ZFSet.{u}) → ℕ} (ha : Raw a) (hs : Number N s) :
    Number N (fun ρ ↦ read α (a ρ) (s ρ)) := by
  have h : Number N (fun ρ ↦ de α (apply (a (fun i ↦ ρ (i + 1))) (ρ 0))) :=
    num_de (raw_app ha.shift (.var 0))
  refine (Over.and hs.shift (Over.reindex h
    (fun | 0 => 1 | 1 => 0 | i + 2 => i + 2))).ex.of_iff fun V _ _ ρ _ ↦ ?_
  constructor
  · rintro ⟨x,_,he,h'⟩
    change x = en (s (fun i ↦ ρ (i + 1))) at he
    subst x
    exact h'
  exact fun h' ↦ ⟨_,trans omega_mem (en_mem_omega _),rfl,h'⟩

private theorem rd_num (ha : Raw a) : Collection N (fun ρ ↦ rd α (a ρ)) := by
  refine (Over.and (eq (.var 0) ha.shift.shift)
    (Number.mem (.var 1) 0 (M := N) (α := α))).ex.of_iff fun V _ _ ρ hρ ↦ ?_
  exact ⟨fun ⟨x,_,he,h⟩ ↦ by beta_reduce; rw [← show x = a (fun i ↦ ρ (i + 1)) from he]; exact h,
    fun h ↦ ⟨_,ha.mem V _ (fun i ↦ hρ (i + 1)),rfl,h⟩⟩

private theorem num_eq {s t : (ℕ → ZFSet.{u}) → α} (hs : Number N s) (ht : Number N t) :
    Over N (fun _ ρ ↦ s ρ = t ρ) :=
  Number.rel (R := (· = ·)) (Term.eq (.ofDef (.var 0)) (.ofDef (.var 1))) hs ht

private theorem num_lt {s t : (ℕ → ZFSet.{u}) → ℕ} (hs : Number N s) (ht : Number N t) :
    Over N (fun _ ρ ↦ s ρ < t ρ) :=
  Number.rel (R := (· < ·)) (Term.lt (.ofDef (.var 0)) (.ofDef (.var 1))) hs ht

omit [TransitiveModel N] in
private theorem all {R : Set ZFSet.{u} → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (h : Over N fun V ρ ↦ R V (ρ 0) (fun i ↦ ρ (i + 1))) :
    Over N fun V ρ ↦ ∀ x ∈ V, R V x ρ := h.all

omit [TransitiveModel N] in
private theorem ex {R : Set ZFSet.{u} → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (h : Over N fun V ρ ↦ R V (ρ 0) (fun i ↦ ρ (i + 1))) :
    Over N fun V ρ ↦ ∃ x ∈ V, R V x ρ := h.ex

private theorem ball {R : Set ZFSet.{u} → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (ha : Raw a)
    (h : Over N fun V ρ ↦ R V (ρ 0) (fun i ↦ ρ (i + 1))) :
    Over N fun V ρ ↦ ∀ x ∈ a ρ, R V x ρ :=
  ((mem (.var 0) ha.shift).imp h).all.of_iff fun V _ _ ρ hρ ↦
    ⟨fun h x hx ↦ h x (trans (ha.mem V ρ hρ) hx) hx,fun h x _ ↦ h x⟩

private theorem bex {R : Set ZFSet.{u} → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (ha : Raw a)
    (h : Over N fun V ρ ↦ R V (ρ 0) (fun i ↦ ρ (i + 1))) :
    Over N fun V ρ ↦ ∃ x ∈ a ρ, R V x ρ :=
  ((mem (.var 0) ha.shift).and h).ex.of_iff fun V _ _ ρ hρ ↦
    ⟨fun ⟨x,_,h⟩ ↦ ⟨x,h⟩,fun ⟨x,hx,h⟩ ↦ ⟨x,trans (ha.mem V ρ hρ) hx,hx,h⟩⟩


private theorem raw_var (i : ℕ) : Raw.{u} (fun ρ ↦ ρ i) := .var _

omit [TransitiveModel N] in
private theorem coll_mem {S : (ℕ → ZFSet.{u}) → Set α} {s : (ℕ → ZFSet.{u}) → α}
    (hs : Number N s) (hS : Collection N S) : Over N (fun _ ρ ↦ s ρ ∈ S ρ) :=
  hS.mem hs

private theorem st_mem {S : (ℕ → ZFSet.{u}) → Set α} (hs : Collection N S) (ha : Raw a) :
    Over N (fun _ ρ ↦ st (S ρ) ∈ a ρ) :=
  ((eq (.var 0) ha.shift).and (hs.shift.st_mem 0)).ex.of_iff fun V _ _ ρ hρ ↦
    ⟨fun ⟨x,_,he,h⟩ ↦ by rw [← show x = a ρ from he]; exact h,
      fun h ↦ ⟨_,ha.mem V _ hρ,rfl,h⟩⟩

omit [TransitiveModel N] in
private theorem coll_subset {S T : (ℕ → ZFSet.{u}) → Set α}
    (hs : Collection N S) (ht : Collection N T) : Over N (fun _ ρ ↦ S ρ ⊆ T ρ) :=
  (all_num (P := fun _ x ρ ↦ x ∈ S ρ → x ∈ T ρ) (Over.imp hs ht)).of_iff
    fun _ _ _ _ _ ↦ ⟨fun h {_} ↦ h _,fun h _ hx ↦ h hx⟩

omit [TransitiveModel N] in
private theorem coll_compl {S : (ℕ → ZFSet.{u}) → Set α}
    (hs : Collection N S) : Collection N (fun ρ ↦ (S ρ)ᶜ) := Over.not hs

private theorem fu_term (ha : Raw a) :
    Collection N (fun ρ ↦ fu (read (Finset ℕ) (a ρ))) := by
  unfold Collection fu
  simp only [mem_ofPred_eq,Finset.ext_iff,Finset.mem_biUnion]
  exact ex_num (Over.and (Number.finNonempty (.var 0))
    (all_num (Over.iff (Number.finMem (.var 0) (.var 2))
      (ex_num (Over.and (Number.finMem (.var 0) (.var 2))
        (Number.finMem (.var 1) (read_num ha.shift.shift.shift.shift (.var 0))))))))

omit [TransitiveModel N] in
private theorem coll_pred {R : (ℕ → ZFSet.{u}) → α → Prop}
    (h : Over N (fun _ ρ ↦ R (fun i ↦ ρ (i + 1)) (de α (ρ 0)))) :
    Collection N (fun ρ ↦ {a | R ρ a}) := h

local macro "odef" : tactic => `(tactic| (
  repeat' ((try beta_reduce); first
    | with_reducible exact raw_var _
    | with_reducible refine raw_fst ?_
    | with_reducible refine raw_snd ?_
    | with_reducible refine raw_pair ?_ ?_
    | with_reducible refine raw_app ?_ ?_
    | with_reducible refine read_num ?_ ?_
    | with_reducible refine num_de ?_
    | with_reducible refine Number.prodMk ?_ ?_
    | with_reducible refine Number.union ?_ ?_
    | with_reducible refine Number.finNonempty ?_
    | with_reducible refine Number.finMem ?_ ?_
    | with_reducible refine Number.below ?_ ?_
    | with_reducible refine Number.le ?_ ?_
    | with_reducible refine num_lt ?_ ?_
    | with_reducible refine num_eq ?_ ?_
    | with_reducible refine fu_term ?_
    | with_reducible refine rd_num ?_
    | with_reducible refine coll_compl ?_
    | with_reducible refine coll_pred ?_
    | with_reducible refine coll_subset ?_ ?_
    | with_reducible refine coll_mem ?_ ?_
    | with_reducible refine st_mem ?_ ?_
    | with_reducible refine mem ?_ ?_
    | with_reducible refine eq ?_ ?_
    | with_reducible refine isFunc ?_
    | with_reducible refine Over.not ?_
    | with_reducible refine Over.and ?_ ?_
    | with_reducible refine Over.or ?_ ?_
    | with_reducible refine Over.iff ?_ ?_
    | with_reducible refine all_set ?_
    | with_reducible refine ex_set ?_
    | with_reducible refine all_num ?_
    | with_reducible refine ex_num ?_
    | with_reducible refine all ?_
    | with_reducible refine ex ?_
    | with_reducible refine ball ?_ ?_
    | with_reducible refine bex ?_ ?_
    | with_reducible refine Over.imp ?_ ?_)))


private def Tall (V : Set ZFSet.{u}) (η t : ZFSet.{u}) :=
  (∀ i ∈ η, IsBlock (block (apply t i))) ∧
  (∀ j ∈ η, ∀ i ∈ j, BlockSequences.Below (block (apply t j)) (block (apply t i))) ∧
  ∀ A : Set (Finset ℕ), Real V A →
    ∃ i ∈ η, fu (block (apply t i)) ⊆ A ∨ fu (block (apply t i)) ⊆ Aᶜ

private def Free (V : Set ZFSet.{u}) (η t F : ZFSet.{u}) :=
  ∀ R : Set (ℕ × ℕ), Real V R → locallyFinite R →
    ∃ i ∈ η, ∀ U ∈ F, st (shadow R (tot (block (apply t i)))) ∉ U

private def Full (V : Set ZFSet.{u}) (η t κ d B : ZFSet.{u}) :=
  (∀ a ∈ κ, ∃ i ∈ η, ∀ᶠ x in atTop, x ∈ tot (block (apply t i)) → x ∈ rd ℕ (apply d a)) ∧
  ∀ f ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega f → ∃ p ∈ V, StrictMono (read ℕ p) ∧
    ∀ a ∈ κ, ZFSet.pair a f ∈ B → ∃ i ∈ η, ∀ᶠ x in atTop, x ∈ tot (block (apply t i)) →
      Icc (read ℕ p x) (read ℕ f (read ℕ p x)) ⊆ rd ℕ (apply d a)

private theorem tall : Over N fun V ρ ↦ Tall V (ρ 0) (ρ 1) := by
  unfold Tall
  refine Over.and ?_ (.and ?_ ?_)
  · have h : Over N fun _ ρ ↦ ∀ j ∈ ρ 0,
        (∀ n, (block (apply (ρ 1) j) n).Nonempty) ∧
        ∀ i k : ℕ, i < k → FilterMiller.Below
          (block (apply (ρ 1) j) i) (block (apply (ρ 1) j) k) := by
      unfold block
      odef
    exact h.of_iff fun _ _ _ _ _ ↦ ⟨fun h j hj ↦
      ⟨(h j hj).1,fun {_ _} ↦ (h j hj).2 _ _⟩,fun h j hj ↦
      ⟨(h j hj).nonempty,fun _ _ h' ↦ (h j hj).lt h'⟩⟩
  · unfold BlockSequences.Below block
    simp only [eventually_atTop,Finset.ext_iff,Finset.mem_biUnion]
    odef
  unfold block
  odef

private theorem free : Over N fun V ρ ↦ Free V (ρ 0) (ρ 1) (ρ 2) := by
  have h : Over N fun _ ρ ↦ locallyFinite (rd (ℕ × ℕ) (ρ 0)) := by
    have hd : Over N fun _ ρ ↦
        (∀ x, ∃ k, ∀ n, (x,n) ∈ rd (ℕ × ℕ) (ρ 0) → n ≤ k) ∧
        (∀ n, ∃ k, ∀ x, (x,n) ∈ rd (ℕ × ℕ) (ρ 0) → x ≤ k) := by
      odef
    refine hd.of_iff fun _ _ _ _ _ ↦ ⟨fun ⟨h₁,h₂⟩ ↦ ⟨?_,?_⟩,
      fun h ↦ ⟨fun i ↦ (h.1 i).bddAbove,fun j ↦ (h.2 j).bddAbove⟩⟩
    · intro i
      obtain ⟨k,hk⟩ := h₁ i
      exact (finite_Iic k).subset fun _ hx ↦ hk _ hx
    intro i
    obtain ⟨k,hk⟩ := h₂ i
    exact (finite_Iic k).subset fun _ hx ↦ hk _ hx
  unfold Free shadow tot block
  refine all_set (Over.imp h ?_)
  odef

private theorem full : Over N fun V ρ ↦ Full V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold Full tot block
  simp only [eventually_atTop,mem_ofPred_eq,Set.subset_def,Set.mem_Icc,StrictMono]
  odef


variable {t η A B : ZFSet.{u}}

private def Select (V : Set ZFSet.{u}) (t η A κ d B : ZFSet.{u}) : Prop :=
  ((∃ w ∈ V, Tall V η w ∧ Free V η w A) → Tall V η t ∧ Free V η t A) ∧
  ((∃ w ∈ V, (Tall V η w ∧ Free V η w A) ∧ Full V η w κ d B) → Full V η t κ d B)

private theorem select : Over N (fun V ρ ↦ Select V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) := by
  have h : Over N (fun V ρ ↦ Tall V (ρ 1) (ρ 0) ∧ Free V (ρ 1) (ρ 0) (ρ 2)) :=
    (tall.and free).reindex (fun | 0 => 1 | 1 => 0 | i => i)
  have hf : Over N (fun V ρ ↦ Full V (ρ 1) (ρ 0) (ρ 3) (ρ 4) (ρ 5)) :=
    full.reindex (fun | 0 => 1 | 1 => 0 | i => i + 1)
  let f : ℕ → ℕ := fun | 0 => 0 | i + 1 => i + 2
  exact (((h.reindex f).ex).imp h).and ((((h.and hf).reindex f).ex).imp hf)

private theorem exists_select (N : Set ZFSet.{u}) [TransitiveModel N] (η A κ d B : ZFSet.{u}) :
    ∃ t ∈ N, Select N t η A κ d B := by
  by_cases h : ∃ w ∈ N, (Tall N η w ∧ Free N η w A) ∧ Full N η w κ d B
  · obtain ⟨w,hw,h,h'⟩ := h
    exact ⟨_,hw,fun _ ↦ h,fun _ ↦ h'⟩
  by_cases h' : ∃ w ∈ N, Tall N η w ∧ Free N η w A
  · obtain ⟨w,hw,h'⟩ := h'
    exact ⟨_,hw,fun _ ↦ h',fun e ↦ (h e).elim⟩
  exact ⟨_,empty_mem _,fun e ↦ (h' e).elim,fun e ↦ (h e).elim⟩

private theorem ordinary_levels (hch : CHIn N) :
    ∃ d, Nonempty (Levels N (aleph1In N) d) := by
  obtain ⟨d,hd,_,he⟩ := exists_selector_of_definable (M := N) aleph1In_mem
    (powersetIn_mem omega_mem) (P := fun _ a ↦ a = ZFSet.omega) (by zfdef)
    fun _ _ ↦ ⟨_,(mem_powersetIn omega_mem).mpr ⟨omega_mem,fun _ h ↦ h⟩,rfl⟩
  refine ⟨_,⟨⟨fun _ ↦ N,fun _ ↦ inferInstance,aleph1In_mem,isOrdinal_aleph1In,
    countablyBounded_of_regular aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In,
    hd,fun _ _ _ _ _ ↦ Set.Subset.rfl,fun _ _ ↦ Set.Subset.rfl,
    fun _ hf ↦ ⟨_,omega_mem_aleph1In,(mem_omegaFunsIn.mp hf).1⟩,fun _ _ ↦ True,
    by unfold Definable2; rdef,fun _ _ _ hf ↦ iff_of_true trivial (mem_omegaFunsIn.mp hf).1,
    fun _ _ ↦ old_bound Set.Subset.rfl rfl hch,?_⟩⟩⟩
  intro i _ j hj _ f hf
  refine ⟨id,Term.ofDef (.var 0),strictMono_id,fun a ha _ ↦ ?_⟩
  rw [he a (isOrdinal_aleph1In.isTransitive _ hj ha)]
  exact Eventually.of_forall fun _ _ _ ↦ en_mem_omega _

private theorem basic (hch : CHIn N) (hs : Select N t (aleph1In N) A κ d B)
    (hA : ∀ U, U ∈ A ↔ U ∈ F) (hF : ∀ U ∈ F, U ∈ N ∧ Ultra N U) :
    Tall N (aleph1In N) t ∧ Free N (aleph1In N) t A := by
  obtain ⟨d,⟨S⟩⟩ := ordinary_levels hch
  obtain ⟨W,⟨w,hw,hw'⟩,_,ha,_⟩ := S.tower hch (hasInjectionIn_refl aleph1In_mem) hF
  apply hs.1
  refine ⟨w,hw,?_,?_⟩
  · simp only [Tall,← hw']
    exact ⟨W.block,W.lower,W.color⟩
  intro R hr h
  obtain ⟨i,hi,hi'⟩ := ha R hr h
  exact ⟨_,hi,fun U hU ↦ by rw [← hw']; exact hi' _ ((hA _).mp hU)⟩

private theorem rich (S : Levels N κ d) (hch : CHIn N)
    (hi : HasInjectionIn N κ (aleph1In N)) (hs : Select N t (aleph1In N) A κ d B)
    (hA : ∀ U, U ∈ A ↔ U ∈ F) (hF : ∀ U ∈ F, U ∈ N ∧ Ultra N U)
    (hB : ∀ a ∈ κ, ∀ f ∈ omegaFunsIn N, ZFSet.pair a f ∈ B ↔ f ∈ S.M a) :
    Full N (aleph1In N) t κ d B := by
  obtain ⟨W,⟨w,hw,hw'⟩,hg,ha,hp⟩ := S.tower hch hi hF
  apply hs.2
  refine ⟨w,hw,⟨?_,?_⟩,?_,?_⟩
  · simp only [Tall,← hw']
    exact ⟨W.block,W.lower,W.color⟩
  · intro R hr h
    obtain ⟨i,hi,hi'⟩ := ha R hr h
    exact ⟨_,hi,fun U hU ↦ by rw [← hw']; exact hi' _ ((hA _).mp hU)⟩
  · intro a ha
    obtain ⟨i,hi,hi'⟩ := hg a ha
    obtain ⟨k,hk⟩ := hi'.bddAbove
    refine ⟨_,hi,?_⟩
    rw [← hw']
    filter_upwards [eventually_gt_atTop k] with x hx he
    exact by_contra fun hne ↦ hx.not_ge (hk ⟨he,hne⟩)
  intro f hf hff
  have hf' := mem_omegaFunsIn.mpr ⟨hf,hff⟩
  obtain ⟨p,hp,hpi,hpf⟩ := hp f hf'
  obtain ⟨g,hg,he⟩ := code_fn hp
  refine ⟨g,(mem_omegaFunsIn.mp hg).1,he.symm ▸ hpi,?_⟩
  intro a ha he'
  rw [he]
  simp only [← hw']
  exact hpf a ha ((hB a ha f hf').mp he')

private noncomputable def tower (ht : t ∈ N) (h : Tall N (aleph1In N) t) : Tower N :=
  ⟨fun i ↦ block (apply t i),
    fun _ hi ↦ fn_apply (fst_mem (snd_mem (apply_mem ht (trans aleph1In_mem hi)))),
    h.1,h.2.1,test_fu ht,h.2.2⟩

private theorem needs (S : Levels N κ d) (ht : t ∈ N) (h : Tall N (aleph1In N) t)
    (hfree : Free N (aleph1In N) t A) (hfull : Full N (aleph1In N) t κ d B)
    (hA : ∀ U, U ∈ A ↔ U ∈ F)
    (hB : ∀ a ∈ κ, ∀ f ∈ omegaFunsIn N, ZFSet.pair a f ∈ B ↔ f ∈ S.M a)
    (hL : ∀ i ∈ aleph1In N, fu ((tower ht h).z i) ∈ L) : Requirements S F L := by
  refine ⟨fun a ha ↦ ?_,fun U hu R hr hR ↦ ?_,fun f hf ↦ ?_⟩
  · obtain ⟨i,hi,h⟩ := hfull.1 a ha
    obtain ⟨k,hk⟩ := eventually_atTop.mp h
    exact ⟨_,(tower ht ‹_›).fn i hi,hL i hi,
      (finite_Iio k).subset fun n hn ↦ lt_of_not_ge fun h' ↦ hn.2 (hk n h' hn.1)⟩
  · obtain ⟨i,hi,he⟩ := hfree R hr hR
    exact ⟨_,(tower ht h).fn i hi,(tower ht h).block i hi,hL i hi,he _ ((hA _).mpr hu)⟩
  obtain ⟨hm,hf'⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨p,hp,hpi,h'⟩ := hfull.2 f hm hf'
  refine ⟨_,fn_apply hp,hpi,fun a ha hfa ↦ ?_⟩
  obtain ⟨i,hi,he⟩ := h' a ha ((hB _ ha _ hf).mpr hfa)
  exact ⟨_,(tower ht h).fn i hi,hL i hi,he⟩


open StableIn ProperIteration

private noncomputable def one : ZFSet.{u} :=
  ZFSet.pair (en (∅ : Finset ℕ)) ZFSet.omega

private theorem one_mem : one ∈ N :=
  pair_mem (trans omega_mem (en_mem_omega _)) omega_mem

private noncomputable def unitOrder (N : Set ZFSet.{u}) [TransitiveModel N] :
    ForcingPoset N where
  P := {one}
  le := ZFSet.prod {one} {one}
  one := one
  P_mem := singleton_mem one_mem
  le_mem := prod_mem (singleton_mem one_mem) (singleton_mem one_mem)
  one_mem := one_mem
  one_mem_P := ZFSet.mem_singleton.mpr rfl
  le_subset := fun _ h ↦ h
  le_refl := fun _ h ↦ ZFSet.pair_mem_prod.mpr ⟨h,h⟩
  le_trans := fun _ _ _ h h' ↦
    ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp h).1,(ZFSet.pair_mem_prod.mp h').2⟩
  le_one := fun _ h ↦ ZFSet.pair_mem_prod.mpr ⟨h,ZFSet.mem_singleton.mpr rfl⟩

private theorem stable (ht : t ∈ N) (h : Tall N (aleph1In N) t) :
    StableIn N (tower ht h).extension.choose (tower ht h).family :=
  (tower ht h).stable (tower ht h).extension.choose_spec

open scoped Classical in
private noncomputable def order (ht : t ∈ N) : ForcingPoset N :=
  if h : Tall N (aleph1In N) t then (stable ht h).poset else unitOrder N

private theorem pic (ht : t ∈ N) : IsPicIn N (order ht) := by
  unfold order
  split
  · exact StableIn.pic _
  have h : HasCCC N (unitOrder N) := fun _ ha hc ↦
    isCountableIn_of_subset ha (singleton_mem one_mem) hc.1 (isCountableIn_singleton one_mem)
  refine isPicIn_of_countable (isProperIn_of_hasCCC _ h) fun x hx ↦ ?_
  rw [show x = one from ZFSet.mem_singleton.mp hx]
  have hw := omega_mem_heredCardLtIn (M := N) aleph1In_mem isCardinalIn_aleph1In
    omega_mem_aleph1In
  exact pair_mem_heredCardLtIn aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In
    (subset_mem_heredCardLtIn_of_mem aleph1In_mem isCardinalIn_aleph1In
      (trans omega_mem (en_mem_omega _)) hw (isOrdinal_omega.subset_of_mem (en_mem_omega _))) hw

private theorem one_eq (L : Ultrafilter (Finset ℕ)) : cd.{u} (StableIn.top L) = one := by
  unfold one StableIn.cd StableIn.top
  congr 1
  ext x
  simp only [st,ZFSet.mem_sep,mem_univ,and_true]

private theorem info (ht : t ∈ N) : (order ht).one = one ∧
    ∀ x ∈ (order ht).P, ∃ a, a ⊆ ZFSet.omega ∧ ∃ b, b ⊆ ZFSet.omega ∧ x = ZFSet.pair a b := by
  unfold order
  split
  · rename_i h
    refine ⟨one_eq _,fun x hx ↦ ?_⟩
    obtain ⟨p,_,rfl⟩ := (mem_poset (stable ht h)).mp hx
    exact ⟨_,isOrdinal_omega.subset_of_mem (en_mem_omega _),_,st_subset _,rfl⟩
  exact ⟨rfl,fun _ hx ↦ ⟨_,isOrdinal_omega.subset_of_mem (en_mem_omega _),_,fun _ h ↦ h,
    ZFSet.mem_singleton.mp hx⟩⟩


private def Eligible (x t η : ZFSet.{u}) : Prop :=
  (x = ZFSet.pair (fst x) (snd x) ∧ fst x ∈ ZFSet.omega ∧ snd x ⊆ ZFSet.omega) ∧
  (∃ i ∈ η, fu (block (apply t i)) ⊆ rd (Finset ℕ) (snd x)) ∧
  (∀ a ∈ rd (Finset ℕ) (snd x), ∀ b ∈ rd (Finset ℕ) (snd x),
    a ∪ b ∈ rd (Finset ℕ) (snd x)) ∧
  ∀ a ∈ rd (Finset ℕ) (snd x), FilterMiller.Below (de (Finset ℕ) (fst x)) a

private theorem eligible : Over N fun _ ρ ↦ Eligible (ρ 0) (ρ 1) (ρ 2) := by
  unfold Eligible block
  refine Over.and (uniform ?_) ?_
  · uform_auto [PointProduct.Single.Formula.term_fst,PointProduct.Single.Formula.term_snd]
  odef

private theorem eligible_iff (ht : t ∈ N) (h : Tall N (aleph1In N) t) {x} (hx : x ∈ N) :
    Eligible x t (aleph1In N) ↔ x ∈ (stable ht h).poset.P := by
  change _ ↔ x ∈ conditions N (tower ht h).family
  rw [conditions,ZFSet.mem_sep,allowed,Tower.family,ZFSet.mem_sep]
  constructor
  · rintro ⟨⟨he,ha,hb⟩,hi,hs⟩
    have h' := (mem_powersetIn omega_mem).mpr ⟨snd_mem hx,hb⟩
    exact ⟨he.symm ▸ ZFSet.pair_mem_prod.mpr ⟨ha,h'⟩,⟨h',hi⟩,hs⟩
  rintro ⟨hc,⟨_,hi⟩,hs⟩
  obtain ⟨a,ha,b,hb,rfl⟩ := ZFSet.mem_prod.mp hc
  refine ⟨?_,hi,hs⟩
  rw [fst_pair,snd_pair]
  exact ⟨rfl,ha,((mem_powersetIn omega_mem).mp hb).2⟩

private def Le (V : Set ZFSet.{u}) (x y t η : ZFSet.{u}) :=
  (Tall V η t → (Eligible x t η ∧ Eligible y t η) ∧ stronger x y) ∧
    (¬ Tall V η t → x = one ∧ y = one)

private theorem le : Over N fun V ρ ↦ Le V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have ht : Over N (fun V ρ ↦ Tall V (ρ 3) (ρ 2)) :=
    tall.reindex (fun | 0 => 3 | _ => 2)
  have he (i) : Over N fun _ ρ ↦ Eligible (ρ i) (ρ 2) (ρ 3) :=
    eligible.reindex (fun | 0 => i | 1 => 2 | _ => 3)
  refine (ht.imp ((he 0 |>.and (he 1)).and ?_)).and
    (ht.not.imp (((Over.bounded (.eq 1 0)).and (Over.bounded (.eq 2 0))).spec one_mem))
  unfold stronger
  odef

private theorem le_iff (ht : t ∈ N) {x y} (hx : x ∈ N) (hy : y ∈ N) :
    Le N x y t (aleph1In N) ↔ (order ht).Le x y := by
  unfold order Le ForcingPoset.Le
  split
  · rename_i h
    simp only [h,true_implies,not_true_eq_false,false_implies,and_true,eligible_iff ht h hx,
      eligible_iff ht h hy]
    exact and_assoc.trans pair_mem_pairSep.symm
  rename_i h
  simp only [h,false_implies,not_false_eq_true,true_implies,true_and,unitOrder,
    ZFSet.pair_mem_prod,ZFSet.mem_singleton]

end Form

end TopologyByExample.OpenProblems.Resolved.TbeOp0723.Internal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0723.Internal.Form

open TopologyByExample.Forcing TransitiveModel TreePoset ProperIteration Iterand

universe u

variable {N : Set ZFSet.{u}} [TransitiveModel N] {M : CTM.{u}}

private noncomputable def names (N : Set ZFSet.{u}) [TransitiveModel N] (P l : ZFSet.{u}) :=
  let A := niceN N (checkN ZFSet.omega) P l
  pairN A A

private theorem names_mem {p l : ZFSet.{u}} (hp : p ∈ N) (hl : l ∈ N) : names N p l ∈ N :=
  let h := niceN_mem (checkN_mem omega_mem) hp hl
  pairN_mem h h

private theorem isName_names {P : ForcingPoset N} (ho : P.one = ∅) {τ}
    (h : τ ∈ names N P.P P.le) : IsName P.P τ :=
  isName_pairN (ho ▸ P.one_mem_P)
    (fun _ ↦ isName_niceN (checkN_mem omega_mem) P.P_mem
      (fun _ ↦ isName_checkN (ho ▸ P.one_mem_P)))
    (fun _ ↦ isName_niceN (checkN_mem omega_mem) P.P_mem
      (fun _ ↦ isName_checkN (ho ▸ P.one_mem_P))) h

private theorem def_names : DefinablePred N (fun ρ ↦ ρ 2 = names N (ρ 0) (ρ 1)) := by
  have h : DefTerm N (fun ρ ↦ niceN N (checkN ZFSet.omega) (ρ 0) (ρ 1)) :=
    .app2 (F := niceN N (checkN ZFSet.omega))
      ((definable_niceN (checkN_mem omega_mem)).reindex (fun | 0 => 1 | 1 => 2 | _ => 0))
      (fun _ hp _ hl ↦ niceN_mem (checkN_mem omega_mem) hp hl) (.var 0) (.var 1)
  exact .eq' (.var 2) (defTerm_pairN h h)


private theorem compression (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    {σ : ZFSet.{u}} (hm : σ ∈ M.carrier) (hn : IsName P.P σ) :
    ∃ τ ∈ names M.carrier P.P P.le, ∀ G, IsGeneric P G → ∀ a, a ⊆ ZFSet.omega →
      ∀ b, b ⊆ ZFSet.omega → val G σ = ZFSet.pair a b → val G τ = val G σ := by
  have hc := checkN_mem (M := M.carrier) omega_mem
  have h0 : ∅ ∈ P.P := ho ▸ P.one_mem_P
  have hcn : ∀ τ ∈ checkN ZFSet.omega, IsName P.P τ := fun _ ↦ isName_checkN h0
  obtain ⟨τ,hτ,hv⟩ := exists_pairN M ho hc hcn hc hcn hm hn
  obtain ⟨x,hx,y,hy,rfl⟩ := mem_pairN.mp hτ
  obtain ⟨x',hx',hvx⟩ := exists_niceN M P ho omega_mem ((mem_powN P.P_mem hc).mp hx).1
    (isName_powN P.P_mem hc hcn hx)
  obtain ⟨y',hy',hvy⟩ := exists_niceN M P ho omega_mem ((mem_powN P.P_mem hc).mp hy).1
    (isName_powN P.P_mem hc hcn hy)
  refine ⟨_,mem_pairN.mpr ⟨_,hx',_,hy',rfl⟩,fun G hG a ha b hb he ↦ ?_⟩
  have h0 : ∅ ∈ G := ho ▸ hG.one_mem
  have h := hv G hG a b he (fun z hz ↦ ⟨_,mem_checkN.mpr ⟨z,ha hz,rfl⟩,val_check h0 z⟩)
    (fun z hz ↦ ⟨_,mem_checkN.mpr ⟨z,hb hz,rfl⟩,val_check h0 z⟩)
  rw [val_opairName h0] at h ⊢
  obtain ⟨ex,ey⟩ := ZFSet.pair_inj.mp (h.trans he)
  rwa [hvx G hG (ex.symm ▸ ha),hvy G hG (ey.symm ▸ hb)]


open FilterMiller

variable (D : StageNames M)
  (Q : ∀ {β}, β ∈ M.carrier → ∀ P : ForcingPoset M.carrier, P.one = ∅ →
    ∀ {G} (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier)
  (hQ : ∀ {β} (hβ : β ∈ M.carrier) P ho {G} (hG : IsGeneric P G),
    (Q hβ P ho hG).one = one ∧ ∀ x ∈ (Q hβ P ho hG).P,
      ∃ a, a ⊆ ZFSet.omega ∧ ∃ b, b ⊆ ZFSet.omega ∧ x = ZFSet.pair a b)

include hQ in
private noncomputable def iterand
    {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (hR : Uniform R)
    (h : ∀ {β} (hβ : β ∈ M.carrier) P ho {G} (hG : IsGeneric P G),
      ∀ x ∈ (M.extend P hG).carrier, ∀ y ∈ (M.extend P hG).carrier,
        R (M.extend P hG).carrier (envCons x (envCons y (D.value β P G))) ↔
          (Q hβ P ho hG).Le x y) : Iterand M where
  names := names M.carrier
  ForcesLe β p l r σ τ := hR.Forced M.carrier p l r (envCons σ (envCons τ (D.code β p l)))
  one := opairName ∅ (check ∅ (en (∅ : Finset ℕ))) (check ∅ ZFSet.omega)
  poset := Q
  names_mem := names_mem
  definable_names := def_names
  isName_names _ ho _ := isName_names ho
  definable_forcesLe :=
    hR.forced_def (.var 1) (.var 2) (.var 3) (.cons (.var 4) (.cons (.var 5) D.terms))
  forcesLe_iff hβ P ho G hG σ hσ τ hτ := by
    have hB := names_mem P.P_mem P.le_mem
    have hn := @isName_names _ _ P ho
    rw [← hR.truth (envCons_mem (trans hB hσ) (envCons_mem (trans hB hτ) (D.mem hβ P)))
      (envCons_mem (M := {x | IsName P.P x}) (hn hσ) (envCons_mem (M := {x | IsName P.P x})
        (hn hτ) (D.names _ hβ P ho))) hG]
    refine Iff.trans (Iff.of_eq (congrArg (R (M.extend P hG).carrier) ?_))
      (h hβ P ho hG _ ⟨σ, trans hB hσ, hn hσ, rfl⟩ _ ⟨τ, trans hB hτ, hn hτ, rfl⟩)
    funext i
    rcases i with _ | _ | i <;> rfl
  one_mem := opairName_mem (empty_mem _)
    (check_mem (empty_mem _) (trans omega_mem (en_mem_omega _))) (check_mem (empty_mem _) omega_mem)
  one_mem_names P ho := mem_pairN.mpr
    ⟨_,check_mem_niceN omega_mem P.P_mem (ho ▸ P.one_mem_P) (trans omega_mem (en_mem_omega _))
      (isOrdinal_omega.subset_of_mem (en_mem_omega _)),_,
      check_mem_niceN omega_mem P.P_mem (ho ▸ P.one_mem_P) omega_mem (fun _ h ↦ h),rfl⟩
  poset_one hβ P ho G hG := by
    have h0 : ∅ ∈ G := ho ▸ hG.one_mem
    rw [val_opairName h0,val_check h0,val_check h0]
    exact (hQ hβ P ho hG).1
  exists_name hβ P ho σ hσ hn := by
    obtain ⟨τ,hτ,h⟩ := compression P ho hσ hn
    refine ⟨_,hτ,fun {G} hG hm ↦ ?_⟩
    obtain ⟨a,ha,b,hb,he⟩ := (hQ hβ P ho hG).2 _ hm
    exact h G hG a ha b hb he


include hQ in
private theorem iteration_order (h : ∀ {β} (hβ : β ∈ M.carrier) P ho {G} (hG : IsGeneric P G),
    ∀ x ∈ (M.extend P hG).carrier, ∀ y ∈ (M.extend P hG).carrier,
      Le (M.extend P hG).carrier x y (D.value β P G 0) (D.value β P G 1) ↔
        (Q hβ P ho hG).Le x y) :
    ∃ I : Iterand M, @I.poset = @Q ∧ I.names = names M.carrier := by
  obtain ⟨φ,σ,hσ,hφ⟩ := le (N := M.carrier)
  let f : ℕ → ℕ := fun | 0 => 0 | i + 1 => consInterleaveMap i + 1
  have hu : Uniform.{u} fun V _ ρ ↦
      Realize V ((φ.reindex consInterleaveMap).reindex f) ρ :=
    ⟨_, fun _ _ _ _ ↦ Iff.rfl⟩
  refine ⟨iterand (D.withConstants σ hσ) Q hQ hu ?_, rfl, rfl⟩
  intro β hβ P ho G hG x hx y hy
  rw [realize_reindex, D.value_withConstants hσ ho hG]
  have hf : envCons x (envCons y (interleave (D.value β P G) σ)) ∘ f =
      envCons x (envCons y (interleave (D.value β P G) σ) ∘ consInterleaveMap) := by
    funext i
    cases i <;> rfl
  rw [hf, envCons_interleave_comp, realize_reindex, envCons_interleave_comp]
  exact (hφ (M.extend P hG).carrier (subset_genericExtension P hG.one_mem) _
    (envCons_mem hx (envCons_mem hy (D.value_mem hβ ho hG)))).trans (h hβ P ho hG x hx y hy)

private structure Chosen (D : StageNames M) (I : Iterand M) : Prop where
  pools : I.names = names M.carrier
  step : ∀ {β} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    {G} (hG : IsGeneric P G), ∃ t, ∃ ht : t ∈ (M.extend P hG).carrier,
      I.poset hβ P ho hG = order ht ∧
      let v := D.value β P G
      Select (M.extend P hG).carrier t (aleph1In (M.extend P hG).carrier) (v 1) (v 2) (v 3) (v 4)

private theorem chosen (hc : HasDefinableChoice M.carrier)
    (hD : ∀ β ∈ M.carrier, ∀ P : ForcingPoset M.carrier, P.one = ∅ →
      ∀ G (hG : IsGeneric P G), D.value β P G 0 = aleph1In (M.extend P hG).carrier) :
    ∃ I, Chosen D I := by
  obtain ⟨E,he⟩ := D.chooseOver hc select fun β hβ P ho G hG ↦ exists_select _ _ _ _ _ _
  let Q {β} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
      {G} (hG : IsGeneric P G) := order (E.value_mem hβ ho hG 0)
  obtain ⟨I,hi,hn⟩ := iteration_order E Q (fun hβ _ ho _ hG ↦ info (E.value_mem hβ ho hG 0))
    fun {β} hβ P ho {G} hG _ hx _ hy ↦ by
      rw [(he β hβ P ho G hG).2 0,hD β hβ P ho G hG]
      exact le_iff _ hx hy
  refine ⟨I,hn,?_⟩
  intro β hβ P ho G hG
  obtain ⟨hs,hv⟩ := he β hβ P ho G hG
  refine ⟨_,E.value_mem hβ ho hG 0,by rw [hi],?_⟩
  rw [hv 0,hv 1,hv 2,hv 3,hv 4,hD β hβ P ho G hG] at hs
  exact hs

open PartitionForcing

variable {D : StageNames M} {I : Iterand M}

private theorem Chosen.small (h : Chosen D I) :
    HasSmallNames (I.spec aleph2In_mem isOrdinal_aleph2In) := by
  intro _ P hcc hs
  change I.names P.P P.le ⊆ _
  rw [h.pools]
  have hw := omega_mem (M := M.carrier)
  have h := checkN_small hw (fun _ hx ↦ small_trans omega_small hx)
    (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1))
  have hm := niceN_small hcc hs (checkN_mem hw) h.1 h.2
  intro x hx
  obtain ⟨a,ha,b,hb,rfl⟩ := mem_pairN.mp hx
  exact PartitionPromise.small_opairName (hm ha) (hm hb)

private theorem Chosen.pic (h : Chosen D I) :
    Supplies (I.spec aleph2In_mem isOrdinal_aleph2In) fun N Q ↦ IsPicIn N.carrier Q := by
  refine I.supplies_spec _ _ ?_
  intro β hβ P ho G hG
  obtain ⟨t,ht,he,_⟩ := h.step hβ P ho hG
  rw [he]
  exact Form.pic ht


end TopologyByExample.OpenProblems.Resolved.TbeOp0723.Internal.Form

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0723.Internal.Lists

open TopologyByExample.Forcing TransitiveModel Iterand StageReflect ProperIteration
open FarRelationRows MillerReflect

universe u

variable {N : Set ZFSet.{u}} [TransitiveModel N] {M : CTM.{u}}
  {κ P a b C Z : ZFSet.{u}} {G : Set ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

private noncomputable def packet (κ P C : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :=
  ZFSet.sep (fun z ↦ ∃ a ∈ κ, ∃ σ ∈ C, ∃ p ∈ P,
    z = ZFSet.pair (opairName ∅ (check ∅ a) σ) p ∧ R a σ p)
    (ZFSet.prod (pairN (checkN κ) C) P)

private theorem packet_name (h0 : ∅ ∈ P) (hC : ∀ σ ∈ C, IsName P σ) :
    IsName P (packet κ P C R) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨_,_,_,σ,hσ,p,hp,rfl,_⟩ := ZFSet.mem_sep.mp hz
  exact ⟨_,p,rfl,hp,isName_opairName h0 (isName_check h0 _) (hC σ hσ)⟩

private theorem packet_val (h0 : ∅ ∈ G) (hs : ∀ p ∈ G, p ∈ P) :
    ZFSet.pair a b ∈ val G (packet κ P C R) ↔
      a ∈ κ ∧ ∃ σ ∈ C, ∃ p ∈ G, R a σ p ∧ val G σ = b := by
  rw [mem_val]
  constructor
  · rintro ⟨t,p,ht,hp,he⟩
    obtain ⟨_,i,hi,σ,hσ,q,_,h,hR⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName h0,val_check h0] at he
    obtain ⟨rfl,he⟩ := ZFSet.pair_inj.mp he
    exact ⟨hi,σ,hσ,p,hp,hR,(ZFSet.pair_inj.mp he).2⟩
  rintro ⟨ha,σ,hσ,p,hp,hR,rfl⟩
  refine ⟨_,p,ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨mem_pairN.mpr
      ⟨_,mem_checkN.mpr ⟨_,ha,rfl⟩,σ,hσ,rfl⟩,hs _ hp⟩,_,ha,σ,hσ,p,hs _ hp,rfl,hR⟩,hp,?_⟩
  rw [val_opairName h0,val_check h0]

variable {u₁ u₂ w : (ℕ → ZFSet.{u}) → ZFSet.{u}}

private theorem opair_term (ha : DefTerm N u₁) (hb : DefTerm N u₂) :
    DefTerm N (fun ρ ↦ opairName ∅ (u₁ ρ) (u₂ ρ)) :=
  .app2 (F := opairName ∅) ((definable3_opairName (empty_mem _)).reindex
    (fun | 0 => 1 | 1 => 2 | _ => 0)) (fun _ ha _ hb ↦ opairName_mem (empty_mem _) ha hb) ha hb

private theorem check_term (ha : DefTerm N u₁) :
    DefTerm N (fun ρ ↦ check ∅ (u₁ ρ)) :=
  .app1 ((definable2_check (empty_mem _)).reindex (fun | 0 => 1 | _ => 0))
    (fun _ hx ↦ check_mem (empty_mem _) hx) ha

private theorem packet_term {T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (ha : DefTerm N u₁) (hp : DefTerm N u₂) (hc : DefTerm N w)
    (hr : DefinablePred N (fun ρ ↦ T (u₂ (fun i ↦ ρ (i + 4))) (ρ 2) (ρ 1) (ρ 0))) :
    DefTerm N (fun ρ ↦ packet (u₁ ρ) (u₂ ρ) (w ρ) (T (u₂ ρ))) := by
  refine DefTerm.sep ((defTerm_pairN (check_term ha).dom hc).prod hp) ?_
  exact .bex' ha.shift (.bex' hc.shift.shift (.bex' hp.shift.shift.shift
    (.and (.eq' (.var 3) (.pair (opair_term (check_term (.var 2)) (.var 1)) (.var 0))) hr)))

private def cut (P a : ZFSet.{u}) := ZFSet.sep (fun p ↦ dom p ⊆ a) P

private theorem cut_term (hp : DefTerm N u₁) (ha : DefTerm N u₂) :
    DefTerm N (fun ρ ↦ cut (u₁ ρ) (u₂ ρ)) :=
  .sep hp (.subset' (.dom (.var 0)) ha.shift)

private theorem guess_term (B : FarRelationRows.Book M) (ha : DefTerm M.carrier u₁)
    (hp : DefTerm M.carrier u₂) : DefTerm M.carrier (fun ρ ↦ guessName B (u₁ ρ) (u₂ ρ)) := by
  have h : Definable3 M.carrier (fun y a p ↦ y = guessName B a p) := by
    have ht : DefTerm M.carrier (fun ρ ↦ guessName B (ρ 0) (ρ 1)) := by
      refine DefTerm.of_mem (fun _ h ↦ guessName_mem B (h 0) (h 1)) ?_
      have ht := tripleNames_mem (M := M)
      simp only [guessName,ZFSet.mem_pairSep]
      zfdef [definable_guessAt B]
      exact (definable_guessAt B).reindex (fun | 0 => 3 | 1 => 4 | 2 => 1 | _ => 0)
    exact ht.graph
  exact .app2 h (fun _ ha _ hp ↦ guessName_mem B ha hp) ha hp


private noncomputable def Y (B : FarRelationRows.Book M) (β P : ZFSet.{u}) :=
  packet (insert β β) P (powN M.carrier P (tripleNames M))
    (fun i σ p ↦ p = ∅ ∧ σ = guessName B i (cut P i))

private noncomputable def Bnd (N : Set ZFSet.{u}) [TransitiveModel N] (β P : ZFSet.{u}) :=
  let C := checkN (ZFSet.prod ZFSet.omega ZFSet.omega)
  packet β P (powN N P C) (fun i σ p ↦ p = ∅ ∧ σ ∈ powN N (cut P (insert i i)) C)

private noncomputable def Stems (N : Set ZFSet.{u}) [TransitiveModel N] (β P : ZFSet.{u}) :=
  packet β P (powN N P (checkN ZFSet.omega)) fun i σ p ↦
    p ∈ cut P (insert i i) ∧ i ∈ dom p ∧
    ∃ τ ∈ powN N P (checkN ZFSet.omega), apply p i = opairName ∅ σ τ

private noncomputable def params (B : FarRelationRows.Book M) : StageNames M where
  code β P _ := envCons (check ∅ β) (envCons (Y B β P)
    (envCons (Stems M.carrier β P) (fun _ ↦ Bnd M.carrier β P)))
  terms := by
    refine .cons (check_term (.var 0)) (.cons ?_ (.cons ?_ fun _ ↦ ?_))
    · exact packet_term (T := fun P i σ p ↦ p = ∅ ∧ σ = guessName B i (cut P i))
          (.succ (.var 0)) (.var 1)
        (.powersetIn (.prod (.const (tripleNames_mem (M := M))) (.var 1)))
        (.and (.eq' (.var 0) (.const (empty_mem _))) (.eq' (.var 1)
          (guess_term B (.var 2) (cut_term (.var 5) (.var 2)))))
    · have hc := checkN_mem (M := M.carrier) omega_mem
      exact packet_term (T := fun P i σ p ↦ p ∈ cut P (insert i i) ∧ i ∈ dom p ∧
        ∃ τ ∈ powN M.carrier P (checkN ZFSet.omega), apply p i = opairName ∅ σ τ)
        (.var 0) (.var 1) (.powersetIn (.prod (.const hc) (.var 1)))
        (.and (.mem' (.var 0) (cut_term (.var 5) (.succ (.var 2))))
          (.and (.mem' (.var 2) (.dom (.var 0)))
            (.bex' (.powersetIn (.prod (.const hc) (.var 5)))
              (.eq' (.apply (.var 1) (.var 3)) (opair_term (.var 2) (.var 0))))))
    have hc := checkN_mem (M := M.carrier) (prod_mem omega_mem omega_mem)
    exact packet_term (T := fun P i σ p ↦ p = ∅ ∧ σ ∈ powN M.carrier (cut P (insert i i))
      (checkN (ZFSet.prod ZFSet.omega ZFSet.omega)))
      (.var 0) (.var 1) (.powersetIn (.prod (.const hc) (.var 1)))
      (.and (.eq' (.var 0) (.const (empty_mem _))) (.mem' (.var 1)
        (.powersetIn (.prod (.const hc) (cut_term (.var 5) (.succ (.var 2)))))))
  names β _ P ho := by
    have h0 : ∅ ∈ P.P := ho ▸ P.one_mem_P
    refine envCons_mem (M := {x | IsName P.P x}) (isName_check h0 _)
      (envCons_mem (M := {x | IsName P.P x}) (packet_name h0 ?_)
      (envCons_mem (M := {x | IsName P.P x}) (packet_name h0 ?_) fun _ ↦ packet_name h0 ?_))
    · exact fun _ ↦ isName_powN P.P_mem tripleNames_mem (fun _ ↦ isName_checkN h0)
    · exact fun _ ↦ isName_powN P.P_mem (checkN_mem omega_mem) (fun _ ↦ isName_checkN h0)
    exact fun _ ↦ isName_powN P.P_mem (checkN_mem (prod_mem omega_mem omega_mem))
      (fun _ ↦ isName_checkN h0)

open TreePoset FilterMiller MergeTree Form

private def Decoded (V : Set ZFSet.{u}) (f i Y : ZFSet.{u}) : Prop :=
  ∀ z ∈ V, z ∈ f ↔ ∃ a ∈ V, a ⊆ ZFSet.omega ∧ ∃ b ∈ V, b ⊆ ZFSet.omega ∧
    z = ZFSet.pair a b ∧ ∃ x ∈ i, ∃ y ∈ i, ZFSet.pair x (ZFSet.pair y ZFSet.omega) ∈ apply Y i ∧
      (∀ k ∈ ZFSet.omega, k ∈ a ↔ ZFSet.pair x (ZFSet.pair k ∅) ∈ apply Y i) ∧
      ∀ k ∈ ZFSet.omega, k ∈ b ↔ ZFSet.pair y (ZFSet.pair k ∅) ∈ apply Y i

private theorem decoded {f i y : ZFSet.{u}} (hf : f ∈ N) (hi : i ∈ N) (hy : y ∈ N) :
    Decoded N f i y ↔ f = decodeRel N i (apply y i) := by
  have h := decodeRel_mem hi (apply_mem hy hi)
  have he (z) : z ∈ decodeRel N i (apply y i) ↔
      ∃ a ∈ N, a ⊆ ZFSet.omega ∧ ∃ b ∈ N, b ⊆ ZFSet.omega ∧
        z = ZFSet.pair a b ∧ ∃ x ∈ i, ∃ w ∈ i,
          ZFSet.pair x (ZFSet.pair w ZFSet.omega) ∈ apply y i ∧
          (∀ k ∈ ZFSet.omega, k ∈ a ↔ ZFSet.pair x (ZFSet.pair k ∅) ∈ apply y i) ∧
          ∀ k ∈ ZFSet.omega, k ∈ b ↔ ZFSet.pair w (ZFSet.pair k ∅) ∈ apply y i := by
    simp only [decodeRel,ZFSet.mem_sep,mem_powersetIn omega_mem,and_assoc]
    refine and_iff_right_of_imp ?_
    rintro ⟨a,ha,ha',b,hb,hb',rfl,_⟩
    exact ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨ha,ha'⟩,
      (mem_powersetIn omega_mem).mpr ⟨hb,hb'⟩⟩
  unfold Decoded
  simp only [← he]
  exact ⟨fun he ↦ ZFSet.ext fun z ↦ ⟨fun hz ↦ (he z (trans hf hz)).mp hz,
    fun hz ↦ (he z (trans h hz)).mpr hz⟩,fun h _ _ ↦ h ▸ Iff.rfl⟩

private def X (T i : ZFSet.{u}) :=
  {n : ℕ | ∃ s ∈ ZFSet.omega, ZFSet.pair i s ∈ T ∧ n ∈ de (Finset ℕ) s}

private theorem real_X {T i : ZFSet.{u}} (ht : T ∈ N) (hi : i ∈ N) : Real N (X T i) := by
  apply STerm.real
  unfold X
  refine STerm.setOf ?_
  refine DefinablePred.bex' (.const omega_mem) (.and ?_ ?_)
  · zfdef
  exact Term.finMem (.ofDef (.var 1)) (.ofDef (.var 0))

private def Defines (V : Set ZFSet.{u}) (i y T A : ZFSet.{u}) :=
  ∃ f ∈ V, Decoded V f i y ∧ ∀ n : ℕ, n ∈ rd ℕ A ↔
    ∀ j ∈ X T (insert i i), j ≤ n → Internal.read ℕ f j < n

private theorem defines : Over N (fun V ρ ↦ Defines V (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  unfold Defines
  refine Form.ex (.and (Form.uniform ?_) (Over.all_num (.iff ?_ (Over.all_num
    (.imp ?_ (.imp ?_ ?_))))))
  · unfold Decoded
    uform_auto
  · exact Over.Number.mem (.var 0) _
  · unfold X
    simp only [Set.mem_ofPred_eq]
    exact Form.bex .omega (.and (Form.uniform (by uform_auto))
      (Over.Number.finMem (.var 1) (.var 0)))
  · exact Over.Number.le (.var 0) (.var 1)
  exact Form.num_lt (Form.read_num (.var 2) (.var 0)) (.var 1)

private noncomputable def gap (N : Set ZFSet.{u}) [TransitiveModel N] (i y T : ZFSet.{u}) :=
  st.{u} (remainder (Internal.read ℕ (decodeRel N i (apply y i))) (X T (insert i i)))

private theorem defines_iff {i y T A : ZFSet.{u}} (hi : i ∈ N) (hy : y ∈ N)
    (ha : A ⊆ ZFSet.omega) : Defines N i y T A ↔ A = gap N i y T := by
  have hf := decodeRel_mem hi (apply_mem hy hi)
  constructor
  · rintro ⟨f,hf,hd,h⟩
    rw [(decoded hf hi hy).mp hd] at h
    exact (st_rd ha).symm.trans (congrArg st (Set.ext h))
  intro h
  refine ⟨_,hf,(decoded hf hi hy).mpr rfl,?_⟩
  rw [h,gap,rd_st]
  exact fun _ ↦ Iff.rfl


private theorem gaps {β y T : ZFSet.{u}} (hβ : β ∈ N) (hy : y ∈ N) (ht : T ∈ N) :
    ∃ d ∈ N, ZFSet.IsFunc β (powersetIn N ZFSet.omega) d ∧
      ∀ i ∈ β, apply d i = gap N i y T := by
  have hd : Definable2 N fun i A ↦ Defines N i y T A :=
    ((defines (N := N)).reindex (fun | 0 => 2 | 1 => 0 | 2 => 1 | _ => 3)).spec hy
      |>.spec ht |>.definable Set.Subset.rfl
  obtain ⟨d,hd,hf,he⟩ := exists_selector_of_definable hβ (powersetIn_mem omega_mem) hd
    fun i hi ↦ by
      have hi' := trans hβ hi
      have hm := decodeRel_mem hi' (apply_mem hy hi')
      have hg : gap N i y T ∈ powersetIn N ZFSet.omega :=
        real_mem (real_remainder (fn_apply hm) (real_X ht (insert_mem hi' hi')))
      exact ⟨_,hg,(defines_iff hi' hy (st_subset _)).mpr rfl⟩
  exact ⟨d,hd,hf,fun i hi ↦ (defines_iff (trans hβ hi) hy
    ((mem_powersetIn omega_mem).mp (apply_mem_codomain hf hi)).2).mp (he _ hi)⟩

private def Listed (V : Set ZFSet.{u}) (d β y T : ZFSet.{u}) :=
  ∀ i ∈ β, ∃ A ∈ V, A = apply d i ∧ A ⊆ ZFSet.omega ∧ Defines V i y T A

private theorem listed : Over N fun V ρ ↦ Listed V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Listed
  refine Form.ball (.var 1) (Form.ex (.and (Form.uniform ?_) (.and
    (Form.uniform ?_) (defines.reindex (fun | 0 => 1 | 1 => 4 | 2 => 5 | _ => 0)))))
  · uform_auto
  uform_auto

private theorem listing {β y T d : ZFSet.{u}} (hβ : β ∈ N) (hy : y ∈ N)
    (hl : Listed N d β y T) : ∀ i ∈ β, apply d i = gap N i y T := by
  intro i hi
  obtain ⟨_,_,rfl,ha,he⟩ := hl _ hi
  exact (defines_iff (trans hβ hi) hy ha).mp he

private noncomputable def targets (N : Set ZFSet.{u}) [TransitiveModel N]
    (E f : ZFSet.{u}) :=
  ZFSet.sep (Ultra N) ({generatedPPoint N E,slice N f true,slice N f false} : ZFSet.{u})

private theorem ultra_uniform : Uniform.{u} fun V _ ρ ↦ Ultra V (ρ 0) := by
  unfold Ultra
  uform_auto

private theorem targets_mem {E f : ZFSet.{u}} (he : E ∈ N) (hf : f ∈ N) :
    targets N E f ∈ N := by
  have h := powersetIn_mem (M := N) omega_mem
  have h₁ : generatedPPoint N E ∈ N := sep_mem_of_definable (by zfdef) h
  have h₂ : slice N f true ∈ N := by
    simp only [slice,↓reduceIte]
    exact sep_mem_of_definable (by zfdef) h
  have h₃ : slice N f false ∈ N := by
    simp only [slice,Bool.false_eq_true,↓reduceIte]
    exact sep_mem_of_definable (by zfdef) h
  exact sep_mem_of_definable (FormulaMeta.uniform_toDefinablePred ultra_uniform N)
    (insert_mem h₁ (insert_mem h₂ (singleton_mem h₃)))

private theorem targets_uniform : Uniform.{u} fun V _ ρ ↦
    ρ 0 = targets V (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦ ∀ U ∈ V, U ∈ ρ 0 ↔
      ((∀ a ∈ V, a ∈ U ↔ a ∈ powersetIn V ZFSet.omega ∧ ∃ A ∈ ρ 1, A ⊆ a) ∨
       (∀ a ∈ V, a ∈ U ↔ a ∈ powersetIn V ZFSet.omega ∧ ZFSet.pair a ZFSet.omega ∈ ρ 2) ∨
       (∀ a ∈ V, a ∈ U ↔ a ∈ powersetIn V ZFSet.omega ∧ ZFSet.pair ZFSet.omega a ∈ ρ 2)) ∧
       Ultra V U := by
    unfold Ultra
    uform_auto
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  have ext {a b : ZFSet.{u}} (ha : a ∈ V) (hb : b ∈ V) :
      (∀ x ∈ V, x ∈ a ↔ x ∈ b) ↔ a = b :=
    ⟨fun he ↦ ZFSet.ext fun x ↦ ⟨fun hx ↦ (he x (trans ha hx)).mp hx,
      fun hx ↦ (he x (trans hb hx)).mpr hx⟩,fun he _ _ ↦ he ▸ Iff.rfl⟩
  rw [← ext (hρ 0) (targets_mem (hρ 1) (hρ 2))]
  refine forall_congr' fun U ↦ forall_congr' fun hu ↦ ?_
  have h := powersetIn_mem (M := V) omega_mem
  have h₁ : generatedPPoint V (ρ 1) ∈ V := by
    have h' := hρ 1
    exact sep_mem_of_definable (by zfdef) h
  have hf := hρ 2
  have h₂ : slice V (ρ 2) true ∈ V := by
    simp only [slice,↓reduceIte]
    exact sep_mem_of_definable (by zfdef) h
  have h₃ : slice V (ρ 2) false ∈ V := by
    simp only [slice,Bool.false_eq_true,↓reduceIte]
    exact sep_mem_of_definable (by zfdef) h
  rw [targets,ZFSet.mem_sep,ZFSet.mem_insert_iff,ZFSet.mem_insert_iff,ZFSet.mem_singleton,
    ← ext hu h₁,← ext hu h₂,← ext hu h₃]
  simp only [slice,generatedPPoint,↓reduceIte,Bool.false_eq_true,ZFSet.mem_sep]


private noncomputable def before (B : FarRelationRows.Book M)
    {E : ZFSet.{u}} (he : E ∈ M.carrier) : StageNames M where
  code β p l := envCons (check ∅ E) ((params B).code β p l)
  terms := .cons (.const (check_mem (empty_mem _) he)) (params B).terms
  names β hβ P ho := envCons_mem (M := {x | IsName P.P x})
    (isName_check (ho ▸ P.one_mem_P) _) ((params B).names β hβ P ho)

private def Task (V : Set ZFSet.{u}) [TransitiveModel V] (A E β y : ZFSet.{u}) :=
  ∃ f ∈ V, Decoded V f β y ∧ A = targets V E f

private theorem task : Uniform.{u} fun V _ ρ ↦ Task V (ρ 0) (ρ 2) (ρ 3) (ρ 4) := by
  unfold Task
  refine CaptureFormula.ex (.and ?_
    (targets_uniform.reindex (fun | 0 => 1 | 1 => 3 | _ => 0)))
  unfold Decoded
  uform_auto

private noncomputable def arrange (D : StageNames M) : StageNames M where
  code β p l := D.code β p l ∘ (fun | 0 => 0 | 1 => 1 | 2 => 4 | 3 => 2 | _ => 7)
  terms := fun _ ↦ D.terms _
  names β hβ P ho _ := D.names β hβ P ho _

private def Ready (D : StageNames M) (B : FarRelationRows.Book M) (E : ZFSet.{u}) :=
  ∀ β ∈ M.carrier, ∀ P : ForcingPoset M.carrier, P.one = ∅ → ∀ G (hG : IsGeneric P G),
    let v := D.value β P G
    let N := (M.extend P hG).carrier
    let y := val G (Y B β P.P)
    v 0 = aleph1In N ∧ v 1 = targets N E (decodeRel N β (apply y β)) ∧
      v 2 = β ∧ (∀ i ∈ β, apply (v 3) i = gap N i y (val G (Stems M.carrier β P.P))) ∧
      v 4 = val G (Bnd M.carrier β P.P)

private theorem setup (B : FarRelationRows.Book M) {E : ZFSet.{u}} (he : E ∈ M.carrier)
    (hc : HasDefinableChoice M.carrier) : ∃ D, Ready D B E := by
  have hl : Over M.carrier fun V ρ ↦ Listed V (ρ 0) (ρ 2) (ρ 3) (ρ 4) :=
    listed.reindex (fun | 0 => 0 | i + 1 => i + 2)
  obtain ⟨D,hd⟩ := (before B he).chooseOver hc hl fun β hβ P ho G hG ↦ by
    have hm := (before B he).value_mem hβ ho hG
    obtain ⟨d,hd,hf,h⟩ := gaps (hm 1) (hm 2) (hm 3)
    refine ⟨d,hd,fun i hi ↦ ?_⟩
    have ha := (mem_powersetIn omega_mem).mp (apply_mem_codomain hf hi)
    exact ⟨_,ha.1,rfl,ha.2,(defines_iff (trans (hm 1) hi) (hm 2) ha.2).mpr (h _ hi)⟩
  obtain ⟨F,hf⟩ := D.choose hc task fun β hβ P ho G hG ↦ by
    have hm := D.value_mem hβ ho hG
    have hu := decodeRel_mem (hm 2) (apply_mem (hm 3) (hm 2))
    exact ⟨_,targets_mem (hm 1) hu,_,hu,(decoded hu (hm 2) (hm 3)).mpr rfl,rfl⟩
  have h : Uniform.{u} fun V _ ρ ↦ ρ 0 = aleph1In V := by uform_auto
  obtain ⟨L,hh⟩ := F.choose hc h fun _ _ _ _ _ _ ↦ ⟨_,aleph1In_mem,rfl⟩
  refine ⟨arrange L,fun β hβ P ho G hG ↦ ?_⟩
  obtain ⟨h₁,h₁'⟩ := hh β hβ P ho G hG
  obtain ⟨⟨f,hm,hdec,h₂⟩,h₂'⟩ := hf β hβ P ho G hG
  obtain ⟨h₃,h₃'⟩ := hd β hβ P ho G hG
  have hβ' : D.value β P G 2 = β := (h₃' 1).trans (val_check (ho ▸ hG.one_mem) _)
  have hE : D.value β P G 1 = E := (h₃' 0).trans (val_check (ho ▸ hG.one_mem) _)
  have hY : D.value β P G 3 = val G (Y B β P.P) := h₃' 2
  have hT : D.value β P G 4 = val G (Stems M.carrier β P.P) := h₃' 3
  have hdm := D.value_mem hβ ho hG
  rw [h₂' 2,h₂' 3] at hdec
  rw [h₂' 1,(decoded hm (hdm 2) (hdm 3)).mp hdec,hE,hβ',hY] at h₂
  have hg := listing (hdm 2) (hdm 3) h₃
  rw [hβ',hY,hT] at hg
  refine ⟨h₁,(h₁' 0).trans h₂,(h₁' 3).trans ((h₂' 2).trans hβ'),?_,
    (h₁' 6).trans ((h₂' 5).trans (h₃' 4))⟩
  change ∀ i ∈ β, apply (L.value β P G 2) i = _
  rwa [h₁' 1,h₂' 0]


open TopologyByExample.IndependentSplitting PPointLimit

private theorem ultra_point {U : ZFSet.{u}} (hu : IsPPointIn N U) : Ultra N U := by
  refine ⟨fun _ ha ↦ (mem_powersetIn omega_mem).mpr ⟨hu.mem_model ha,hu.subset ha⟩,
    fun _ ha ↦ hu.infinite ha,fun _ ha _ hb ↦ hu.inter ha hb,fun _ ha _ hb hs ↦ ?_,
    fun _ ha ↦ ?_⟩
  · obtain ⟨h,h'⟩ := (mem_powersetIn omega_mem).mp hb
    exact hu.upward ha h h' hs
  obtain ⟨h,h'⟩ := (mem_powersetIn omega_mem).mp ha
  exact hu.dichotomy h h'

private theorem ultra_slice {f : ZFSet.{u}} {b : Bool}
    (h : IsUltrafilterIn N (slice N f b)) : Ultra N (slice N f b) := by
  have hs : slice N f b ⊆ powersetIn N ZFSet.omega := by
    unfold slice
    split <;> exact ZFSet.sep_subset
  refine ⟨hs,fun a ha ↦ ⟨((mem_powersetIn omega_mem).mp (hs ha)).2,fun m hm ↦ ?_⟩,
    h.inter,fun a ha b hb hab ↦ ?_,fun a ha ↦ ?_⟩
  · obtain ⟨j,_,hj,hja⟩ := h.often a ha _ hm
    exact ⟨_,hja,hj⟩
  · obtain ⟨h₁,h₂⟩ := (mem_powersetIn omega_mem).mp hb
    exact h.upward _ ha b h₁ h₂ hab
  obtain ⟨h₁,h₂⟩ := (mem_powersetIn omega_mem).mp ha
  exact h.ultra a h₁ h₂

private theorem target_fin {E f : ZFSet.{u}} (he : E ∈ N) (hf : f ∈ N) :
    ∃ F : Finset ZFSet.{u}, (∀ U, U ∈ targets N E f ↔ U ∈ F) ∧
      (∀ U ∈ F, U ∈ N ∧ Ultra N U) := by
  classical
  let F := ({generatedPPoint N E,slice N f true,slice N f false} : Finset ZFSet.{u}).filter
    (Ultra N)
  have h : ∀ U, U ∈ targets N E f ↔ U ∈ F := by
    simp only [targets,F,ZFSet.mem_sep,ZFSet.mem_insert_iff,ZFSet.mem_singleton,Finset.mem_filter,
      Finset.mem_insert,Finset.mem_singleton]
    exact fun _ ↦ trivial
  exact ⟨_,h,fun _ hu ↦
    ⟨trans (targets_mem he hf) ((h _).mpr hu),(Finset.mem_filter.mp hu).2⟩⟩

private structure System (M : CTM.{u}) (B : FarRelationRows.Book M) (E : ZFSet.{u}) where
  I : Iterand M
  D : StageNames M
  ready : Ready D B E
  chosen : Chosen D I
  point : IsPPointIn M.carrier E
  ch : CHIn M.carrier

variable {B : FarRelationRows.Book M} {E : ZFSet.{u}}

namespace System

variable (W : System M B E)

private noncomputable abbrev spec := W.I.spec aleph2In_mem isOrdinal_aleph2In

private theorem pic : AllPic W.spec := by
  intro i hi K hK
  rw [W.I.stage_eval_eq aleph2In_mem isOrdinal_aleph2In hi hK]
  obtain ⟨_,ht,he,_⟩ := W.chosen.step (trans aleph2In_mem hi) _ rfl hK
  rw [he]
  exact Form.pic ht

private theorem small : (StageReflect.full W.spec).P ⊆ PartitionForcing.Small M.carrier :=
  small_conditions_of_stage _ (W.pic.aleph2CC W.ch) W.chosen.small _ (ZFSet.mem_insert _ _)

private def Data (N : Set ZFSet.{u}) [TransitiveModel N] (Q : ForcingPoset N)
    (E β y T C : ZFSet.{u}) :=
  let A := targets N E (decodeRel N β (apply y β))
  ∃ d ∈ N, (∀ i ∈ β, apply d i = gap N i y T) ∧
    ∃ F : Finset ZFSet.{u}, (∀ U, U ∈ A ↔ U ∈ F) ∧
      ∃ L H, ∃ h : StableIn N L H, Q = h.poset ∧
        (∀ U ∈ F, AvoidsIn N L U) ∧
        ∀ S : Levels N β d, HasInjectionIn N β (aleph1In N) →
          (∀ a ∈ β, ∀ f ∈ omegaFunsIn N, ZFSet.pair a f ∈ C ↔ f ∈ S.M a) → Requirements S F L

private theorem step {β} (hβ : β ∈ aleph2In M.carrier) {K}
    (hK : IsGeneric (poset (S := W.spec) hβ) K) :
    let P := csIterP M W.spec β
    Data (M.extend _ hK).carrier ((csIterStageQ M W.spec hβ).eval hK)
      E β (val K (Y B β P)) (val K (Stems M.carrier β P)) (val K (Bnd M.carrier β P)) := by
  have hb := trans aleph2In_mem hβ
  have hc := (W.pic.chStages W.ch).ch hβ hK
  let P := poset (S := W.spec) hβ
  have hy : val K (Y B β P.P) ∈ (M.extend _ hK).carrier := (params B).value_mem hb rfl hK 1
  have hk : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension P hK.one_mem
  obtain ⟨F,hF,hF'⟩ := target_fin (hk W.point.mem) (decodeRel_mem (hk hb) (apply_mem hy (hk hb)))
  obtain ⟨t,ht,he,hs⟩ := W.chosen.step hb P rfl hK
  obtain ⟨_,ha,hb',hd,he'⟩ := W.ready β hb P rfl K hK
  dsimp only at hs ha hb' hd he' ⊢
  rw [ha,hb',he'] at hs
  obtain ⟨hw,hfree⟩ := basic hc hs hF hF'
  have hl := (Form.tower ht hw).extension.choose_spec
  refine ⟨_,W.D.value_mem hb rfl hK 3,hd,F,hF,_,_,stable ht hw,?_,?_,?_⟩
  · rw [W.I.stage_eval_eq aleph2In_mem isOrdinal_aleph2In hβ hK,he,order,dite_eq_left hw]
  · intro U hu R hr hR
    obtain ⟨i,hi,hi'⟩ := hfree R hr hR
    exact ⟨_,(Form.tower ht hw).fn i hi,(Form.tower ht hw).block i hi,hl i hi,hi' _ ((hF _).mpr hu)⟩
  intro S hi hB
  exact needs S ht hw hfree (rich S hc hi hs hF hF' hB) hF hB hl

private theorem keep {β} (hβ : β ∈ aleph2In M.carrier) {K}
    (hK : IsGeneric (poset (S := W.spec) hβ) K)
    (hu : IsPPointIn (M.extend _ hK).carrier (generatedPPoint (M.extend _ hK).carrier E)) :
    ∀ H (hH : IsGeneric ((csIterStageQ M W.spec hβ).eval hK) H),
      Generates ((M.extend _ hK).extend _ hH).carrier
        (generatedPPoint (M.extend _ hK).carrier E) := by
  obtain ⟨_,_,_,F,hF,L,H,hl,he,hf,_⟩ := W.step hβ hK
  rw [he]
  exact fun _ hH ↦ hl.generates hu (hf _ ((hF _).mp (ZFSet.mem_sep.mpr
    ⟨ZFSet.mem_insert_iff.mpr (.inl rfl),ultra_point hu⟩))) hH


variable {G : Set ZFSet.{u}} (hG : IsGeneric (StageReflect.full W.spec) G)
  {i j β : ZFSet.{u}}

private theorem mono {i β} (hi : i ∈ aleph2In M.carrier)
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) (h : i ⊆ β) :
    csIterP M W.spec i ⊆ csIterP M W.spec β :=
  csIterP_mono W.spec (trans aleph2In_mem hi) (csIter_mem_M W.spec hβ) h

private theorem cut_eq (hi : i ∈ aleph2In M.carrier)
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) (h : i ⊆ β) :
    cut (csIterP M W.spec β) i = csIterP M W.spec i := by
  ext p
  rw [cut,ZFSet.mem_sep]
  change _ ↔ p ∈ (poset (S := W.spec) hi).P
  rw [poset_iff hi]
  have hp := csIterP_mono W.spec (csIter_mem_M W.spec hβ) aleph2In_mem
    (csIter_subset_kappa W.spec hβ)
  exact ⟨fun h ↦ ⟨hp h.1,h.2⟩,fun hp ↦ ⟨W.mono hi hβ h ((poset_iff hi).mpr hp),hp.2⟩⟩

private theorem pow_mono {P Q C σ : ZFSet.{u}} (hp : P ∈ N) (hq : Q ∈ N)
    (hc : C ∈ N) (hs : P ⊆ Q) (h : σ ∈ powN N P C) : σ ∈ powN N Q C := by
  obtain ⟨hm,h⟩ := (mem_powN hp hc).mp h
  refine (mem_powN hq hc).mpr ⟨hm,fun z hz ↦ ?_⟩
  obtain ⟨a,ha,b,hb,rfl⟩ := ZFSet.mem_prod.mp (h hz)
  exact ZFSet.pair_mem_prod.mpr ⟨ha,hs hb⟩

private theorem stage_sub (hi : i ∈ aleph2In M.carrier) (hβ : β ∈ aleph2In M.carrier)
    (h : i ⊆ β) : (stage hG hi).carrier ⊆ (stage hG hβ).carrier := by
  intro x hx
  obtain ⟨σ,hm,hn,rfl⟩ := hx
  have h' := (csIterInclEmbedding M W.spec (ZFSet.mem_insert_of_mem _ hi)
    (ZFSet.mem_insert_of_mem _ hβ) h).genericExtension_subset (upTo (S := W.spec) β G)
  rw [csIterInclEmbedding_preimage] at h'
  have he : {p | p ∈ csIterP M W.spec i ∧ p ∈ upTo (S := W.spec) β G} =
      upTo (S := W.spec) i G := by
    ext p
    exact ⟨fun h ↦ ⟨h.1,h.2.2⟩,fun hh ↦
      ⟨hh.1,W.mono hi (ZFSet.mem_insert_of_mem _ hβ) h hh.1,hh.2⟩⟩
  erw [he] at h'
  exact h' ⟨_,hm,hn,rfl⟩

include hG in
private theorem val_prefix {K : Set ZFSet.{u}} {σ : ZFSet.{u}}
    (hi : i ∈ aleph2In M.carrier)
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) (h : i ⊆ β)
    (hK : IsGeneric (csIterPoset M W.spec hβ) K)
    (he : K = upTo (S := W.spec) β G) (hz : Z ∈ M.carrier)
    (hs : σ ∈ codes (poset (S := W.spec) hi) Z) :
    val K σ = val (upTo (S := W.spec) i G) σ := by
  have hm : σ ∈ codes (csIterPoset M W.spec hβ) Z :=
    pow_mono (poset (S := W.spec) hi).P_mem (csIterPoset M W.spec hβ).P_mem
      (checkN_mem hz) (W.mono hi hβ h) hs
  ext z
  rw [bit _ hK.one_mem hz hm,bit _ (generic_upTo hG hi).one_mem hz hs,he]
  exact ⟨fun ⟨p,hp,hh⟩ ↦ ⟨p,⟨(ZFSet.pair_mem_prod.mp
    (((mem_codes _ hz).mp hs).2 hh)).2,hp.2⟩,hh⟩,
    fun ⟨p,hp,hh⟩ ↦ ⟨p,⟨W.mono hi hβ h hp.1,hp.2⟩,hh⟩⟩


private theorem apply_at {f x y : ZFSet.{u}} (h : ∀ z, ZFSet.pair x z ∈ f ↔ z = y) :
    apply f x = y := by
  ext a
  rw [apply,ZFSet.mem_sUnion]
  exact ⟨fun ⟨z,hz,ha⟩ ↦ ((h _).mp (ZFSet.mem_sep.mp hz).2) ▸ ha,
    fun ha ↦ ⟨_,ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_,(h _).mpr rfl⟩,(h _).mpr rfl⟩,ha⟩⟩

include hG in
private theorem read_y {K : Set ZFSet.{u}}
    (hi : i ∈ aleph2In M.carrier)
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (h : i ⊆ β) (hiβ : i ∈ insert β β)
    (hK : IsGeneric (csIterPoset M W.spec hβ) K)
    (he : K = upTo (S := W.spec) β G) :
    apply (val K (Y B β (csIterP M W.spec β))) i =
      val (upTo (S := W.spec) i G) (guessName B i (csIterP M W.spec i)) := by
  have h0 : ∅ ∈ K := hK.one_mem
  have hc := guessName_mem_codes B (poset (S := W.spec) hi) rfl (trans aleph2In_mem hi)
  have hv := W.val_prefix hG hi hβ h hK he triples_mem hc
  apply apply_at
  intro z
  rw [Y,packet_val (P := csIterP M W.spec β) h0 (fun _ h ↦ hK.subset h),W.cut_eq hi hβ h]
  constructor
  · rintro ⟨_,_,_,_,_,⟨_,rfl⟩,rfl⟩
    exact hv
  rintro rfl
  exact ⟨hiβ,_,pow_mono (poset (S := W.spec) hi).P_mem (csIterPoset M W.spec hβ).P_mem
    tripleNames_mem (W.mono hi hβ h) hc,∅,h0,⟨rfl,rfl⟩,hv⟩

private theorem next (hi : i ∈ aleph2In M.carrier) :
    insert i i ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hi

private theorem bnd (hβ : β ∈ aleph2In M.carrier)
    (hi : i ∈ β) (hs : insert i i ⊆ β) {f} (hf : f ∈ omegaFunsIn (stage hG hβ).carrier) :
    ZFSet.pair i f ∈ val (upTo (S := W.spec) β G) (Bnd M.carrier β (csIterP M W.spec β)) ↔
      f ∈ (stage hG (next (isOrdinal_aleph2In.isTransitive _ hβ hi))).carrier := by
  have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
  have hsi := next (isOrdinal_aleph2In.isTransitive _ hβ hi)
  have hK := generic_upTo hG hβ
  have hz := prod_mem (M := M.carrier) omega_mem omega_mem
  have h0 : ∅ ∈ upTo (S := W.spec) β G := hK.one_mem
  rw [Bnd,packet_val (P := csIterP M W.spec β) h0 (fun _ h ↦ hK.subset h),W.cut_eq hsi hβ' hs]
  constructor
  · rintro ⟨_,σ,_,_,_,⟨_,hc⟩,rfl⟩
    rw [W.val_prefix hG hsi hβ' hs hK rfl hz hc]
    let P := poset (S := W.spec) hsi
    exact ⟨σ,trans (codes_mem P hz) hc,code_name P hz hc,rfl⟩
  intro hm
  obtain ⟨σ,hσ,he⟩ := exists_code _ (generic_upTo hG hsi) hz hm (mem_omegaFunsIn.mp hf).2.1
  exact ⟨hi,σ,pow_mono (poset (S := W.spec) hsi).P_mem (poset (S := W.spec) hβ).P_mem
    (checkN_mem hz) (W.mono hsi hβ' hs) hσ,∅,h0,⟨rfl,hσ⟩,
    (W.val_prefix hG hsi hβ' hs hK rfl hz hσ).trans he⟩

private def Projected (i : ZFSet.{u}) (G H : Set ZFSet.{u}) :=
  ∀ x, x ∈ H ↔ ∃ p ∈ upTo (S := W.spec) (insert i i) G, i ∈ dom p ∧
    val (upTo (S := W.spec) i G) (apply p i) = x

private theorem split (hi : i ∈ aleph2In M.carrier) :
    ∃ H, ∃ hH : IsGeneric ((csIterStageQ M W.spec hi).eval (generic_upTo hG hi)) H,
      (stage hG (next hi)).carrier = ((stage hG hi).extend _ hH).carrier ∧
      W.Projected i G H := by
  let s : CSIterSucc.Stage :=
    ⟨M,_,W.spec,i,hi,ZFSet.mem_insert_of_mem _ (next hi),_,generic_upTo hG (next hi)⟩
  have hk : s.K = upTo (S := W.spec) i G := by
    refine Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1,h.2.2⟩,fun h ↦ ⟨h.1,?_,h.2⟩⟩
    exact csIterP_mono W.spec s.index_mem (csIter_mem_M W.spec s.hi) s.lo_subset h.1
  have aux {K} (hK : IsGeneric s.pre K) (hk : s.K = K) :
      ∃ H, ∃ hH : IsGeneric (s.Q.eval hK) H,
        s.after.carrier = ((s.M.extend s.pre hK).extend _ hH).carrier ∧
        ∀ x, x ∈ H ↔ ∃ p ∈ s.J, s.α ∈ dom p ∧ val K (apply p s.α) = x := by
    subst K
    exact ⟨s.H,s.hH,s.after_eq_step,fun _ ↦ Iff.rfl⟩
  exact aux (generic_upTo hG hi) hk


include hG in
private theorem coord {K : Set ZFSet.{u}}
    (hi : i ∈ aleph2In M.carrier)
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (h : i ⊆ β) (hK : IsGeneric (csIterPoset M W.spec hβ) K)
    (he : K = upTo (S := W.spec) β G)
    {p} (hp : p ∈ upTo (S := W.spec) (insert i i) G) (ha : i ∈ dom p) :
    let C := powN M.carrier (csIterP M W.spec β) (checkN ZFSet.omega)
    (∃ σ ∈ C, ∃ τ ∈ C, apply p i = opairName ∅ σ τ) ∧
      val K (apply p i) = val (upTo (S := W.spec) i G) (apply p i) := by
  have hb := (((mem_csIterP W.spec (ZFSet.mem_insert_of_mem _ (next hi))).mp
    hp.1).2.2.2.2 i (ZFSet.mem_insert _ _) ha).1
  rw [csIterStageQ_B] at hb
  change apply p i ∈ W.I.names _ _ at hb
  rw [W.chosen.pools] at hb
  obtain ⟨σ,hσ,τ,hτ,hh⟩ := mem_pairN.mp hb
  have hx := (ZFSet.mem_sep.mp hσ).1
  have hy := (ZFSet.mem_sep.mp hτ).1
  refine ⟨⟨σ,pow_mono (poset (S := W.spec) hi).P_mem (csIterPoset M W.spec hβ).P_mem
    (checkN_mem omega_mem) (W.mono hi hβ h) hx,τ,
    pow_mono (poset (S := W.spec) hi).P_mem (csIterPoset M W.spec hβ).P_mem
      (checkN_mem omega_mem) (W.mono hi hβ h) hy,hh⟩,?_⟩
  have h0 : ∅ ∈ K := hK.one_mem
  have h0' : ∅ ∈ upTo (S := W.spec) i G := (generic_upTo hG hi).one_mem
  rw [hh,val_opairName h0,val_opairName h0',W.val_prefix hG hi hβ h hK he omega_mem hx,
    W.val_prefix hG hi hβ h hK he omega_mem hy]

include hG in
private theorem stems {K H : Set ZFSet.{u}}
    (hi : i ∈ aleph2In M.carrier)
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (ha : i ∈ β) (hb : β.IsOrdinal) (hK : IsGeneric (csIterPoset M W.spec hβ) K)
    (he : K = upTo (S := W.spec) β G) (hh : W.Projected i G H) (s : ZFSet.{u}) :
    ZFSet.pair i s ∈ val K (Stems M.carrier β (csIterP M W.spec β)) ↔
      ∃ x ∈ H, fst x = s := by
  have h := hb.isTransitive _ ha
  have hs : insert i i ⊆ β := by
    intro x hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl|hx
    · exact ha
    exact h hx
  have h0 : ∅ ∈ K := hK.one_mem
  rw [Stems,packet_val (P := csIterP M W.spec β) h0 (fun _ h ↦ hK.subset h),
    W.cut_eq (next hi) hβ hs]
  constructor
  · rintro ⟨_,σ,_,p,hp,⟨hp',hi',τ,_,he'⟩,rfl⟩
    have hp'' : p ∈ upTo (S := W.spec) (insert i i) G := ⟨hp',(he ▸ hp :
      p ∈ upTo (S := W.spec) β G).2⟩
    refine ⟨_,(hh _).mpr ⟨p,hp'',hi',rfl⟩,?_⟩
    rw [← (W.coord hG hi hβ h hK he hp'' hi').2,he',val_opairName h0,fst_pair]
  rintro ⟨x,hx,rfl⟩
  obtain ⟨p,hp,hi',rfl⟩ := (hh _).mp hx
  obtain ⟨⟨σ,hσ,τ,hτ,he'⟩,hv⟩ := W.coord hG hi hβ h hK he hp hi'
  have hp' : p ∈ K := he.symm ▸
    (show p ∈ upTo (S := W.spec) β G from ⟨W.mono (next hi) hβ hs hp.1,hp.2⟩)
  refine ⟨ha,σ,hσ,p,hp',⟨hp.1,hi',τ,hτ,he'⟩,?_⟩
  rw [← hv,he',val_opairName h0,fst_pair]

include hG in
private theorem read_X {K H : Set ZFSet.{u}}
    (hi : i ∈ aleph2In M.carrier)
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (ha : i ∈ β) (hb : β.IsOrdinal) (hK : IsGeneric (csIterPoset M W.spec hβ) K)
    (he : K = upTo (S := W.spec) β G) (hh : W.Projected i G H)
    {L : Ultrafilter (Finset ℕ)} {U : ZFSet.{u}}
    (hl : StableIn (stage hG hi).carrier L U) (hH : IsGeneric hl.poset H) :
    X (val K (Stems M.carrier β (csIterP M W.spec β))) i =
      Matet.real (StableIn.generic L H) := by
  ext n
  constructor
  · rintro ⟨s,_,hs,hn⟩
    obtain ⟨x,hx,rfl⟩ := (W.stems hG hi hβ ha hb hK he hh s).mp hs
    obtain ⟨p,_,rfl⟩ := (hl.mem_poset).mp (hH.subset hx)
    exact ⟨p,hx,by simpa only [StableIn.cd,fst_pair,de_en] using hn⟩
  rintro ⟨p,hp,hn⟩
  exact ⟨en p.stem,en_mem_omega _,(W.stems hG hi hβ ha hb hK he hh _).mpr
    ⟨_,hp,fst_pair⟩,by simpa only [de_en]⟩


private noncomputable def y (G : Set ZFSet.{u}) (β : ZFSet.{u}) :=
  val (upTo (S := W.spec) β G) (Y B β (csIterP M W.spec β))

private noncomputable def stemsAt (G : Set ZFSet.{u}) (β : ZFSet.{u}) :=
  val (upTo (S := W.spec) β G) (Stems M.carrier β (csIterP M W.spec β))

private noncomputable def ask (G : Set ZFSet.{u}) (i : ZFSet.{u}) :=
  val (upTo (S := W.spec) i G) (guessName B i (csIterP M W.spec i))

private noncomputable def forecast (hi : i ∈ aleph2In M.carrier) :=
  decodeRel (stage hG hi).carrier i (W.ask G i)

private theorem ask_mem (hi : i ∈ aleph2In M.carrier) :
    W.ask G i ∈ (stage hG hi).carrier := by
  let P := poset (S := W.spec) hi
  have hc := guessName_mem_codes B P rfl (trans aleph2In_mem hi)
  exact ⟨_,trans (codes_mem P triples_mem) hc,code_name P triples_mem hc,rfl⟩

private theorem forecast_mem (hi : i ∈ aleph2In M.carrier) :
    W.forecast hG hi ∈ (stage hG hi).carrier :=
  decodeRel_mem (ground_stage hG hi (trans aleph2In_mem hi)) (W.ask_mem hG hi)

include hG in
private theorem end_eq : G = upTo (S := W.spec) (aleph2In M.carrier) G :=
  Set.ext fun _ ↦ ⟨fun h ↦ ⟨hG.subset h,h⟩,fun h ↦ h.2⟩

private noncomputable def finalGap (i : ZFSet.{u}) :=
  gap (finalModel hG).carrier i (W.y G (aleph2In M.carrier))
    (W.stemsAt G (aleph2In M.carrier))

private theorem finalGap_eq (hi : i ∈ aleph2In M.carrier) :
    W.finalGap hG i = st (remainder (Internal.read ℕ (W.forecast hG hi))
      (X (W.stemsAt G (aleph2In M.carrier)) (insert i i))) := by
  have he : apply (W.y G (aleph2In M.carrier)) i = W.ask G i := by
    unfold y
    rw [← W.end_eq hG]
    exact W.read_y hG hi (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hi)
      (ZFSet.mem_insert_of_mem _ hi) hG (W.end_eq hG)
  rw [finalGap,gap,he,decodeRel_eq (stage_subset hG hi)
    (ground_stage hG hi (trans aleph2In_mem hi)) (W.ask_mem hG hi)]
  rfl

private theorem local_eq (hβ : β ∈ aleph2In M.carrier) (ho : IsLimitOrdinal β) (hi : i ∈ β) :
    gap (stage hG hβ).carrier i (W.y G β) (W.stemsAt G β) = W.finalGap hG i := by
  have hi' := isOrdinal_aleph2In.isTransitive _ hβ hi
  have his := ho.1.isTransitive _ hi
  have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
  have hy : apply (W.y G β) i = W.ask G i :=
    W.read_y hG hi' hβ' his (ZFSet.mem_insert_of_mem _ hi) (generic_upTo hG hβ) rfl
  have ht : X (W.stemsAt G β) (insert i i) =
      X (W.stemsAt G (aleph2In M.carrier)) (insert i i) := by
    obtain ⟨H,_,_,hh⟩ := W.split hG (next hi')
    ext x
    unfold stemsAt X
    simp only [Set.mem_ofPred_eq]
    refine exists_congr fun s ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦ ?_
    rw [W.stems hG (next hi') hβ' (ho.2.2 _ hi) ho.1 (generic_upTo hG hβ) rfl hh,
      ← W.end_eq hG]
    exact (W.stems hG (next hi') (ZFSet.mem_insert _ _) (next hi') isOrdinal_aleph2In
      hG (W.end_eq hG) hh s).symm
  rw [W.finalGap_eq hG hi',gap,ht,hy,decodeRel_eq (W.stage_sub hG hi' hβ his)
    (ground_stage hG hi' (trans aleph2In_mem hi')) (W.ask_mem hG hi')]
  rfl

private theorem last :
    ∃ d ∈ (finalModel hG).carrier,
      ZFSet.IsFunc (aleph2In M.carrier) (powersetIn (finalModel hG).carrier ZFSet.omega) d ∧
        ∀ i ∈ aleph2In M.carrier, apply d i = W.finalGap hG i := by
  have hm := (params B).value_mem aleph2In_mem rfl hG
  have hy : W.y G (aleph2In M.carrier) ∈ (finalModel hG).carrier := by
    rw [y,← W.end_eq hG]
    exact hm 1
  have ht : W.stemsAt G (aleph2In M.carrier) ∈ (finalModel hG).carrier := by
    rw [stemsAt,← W.end_eq hG]
    exact hm 2
  exact gaps (ground_subset hG aleph2In_mem) hy ht

open scoped Classical in
private noncomputable def post (i : ZFSet.{u}) : Set ZFSet.{u} :=
  if hi : i ∈ aleph2In M.carrier then (stage hG (next hi)).carrier else M.carrier

private theorem post_eq (hi : i ∈ aleph2In M.carrier) :
    W.post hG i = (stage hG (next hi)).carrier := by rw [post,dite_eq_left hi]

private theorem tm (i) : TransitiveModel (W.post hG i) := by
  unfold post
  split <;> infer_instance

private theorem sub (hβ : β ∈ aleph2In M.carrier) (hi : i ∈ β) :
    W.post hG i ⊆ (stage hG hβ).carrier := by
  have hi' := isOrdinal_aleph2In.isTransitive _ hβ hi
  rw [W.post_eq hG hi']
  apply W.stage_sub hG (next hi') hβ
  intro x hx
  rcases ZFSet.mem_insert_iff.mp hx with rfl|hx
  · exact hi
  exact (isOrdinal_aleph2In.mem hβ).isTransitive _ hi hx

private theorem pre_sub (hi : i ∈ aleph2In M.carrier) :
    (stage hG hi).carrier ⊆ W.post hG i := by
  rw [W.post_eq hG hi]
  exact W.stage_sub hG hi (next hi) fun _ h ↦ ZFSet.mem_insert_of_mem _ h

private theorem post_mono (hi : i ∈ aleph2In M.carrier) (hj : j ∈ aleph2In M.carrier)
    (hs : i ⊆ j) : W.post hG i ⊆ W.post hG j := by
  by_cases he : i = j
  · rw [he]
  have h' := ((isOrdinal_aleph2In.mem hi).mem_or_subset (isOrdinal_aleph2In.mem hj))
  exact (W.sub hG hj (h'.resolve_right fun h ↦ he (ZFSet.ext fun _ ↦
    ⟨fun hx ↦ hs hx,fun hx ↦ h hx⟩))).trans (W.pre_sub hG hj)


private theorem ordinary (hi : i ∈ aleph2In M.carrier) :
    let f := W.forecast hG hi
    let A := W.finalGap hG i
    (ZFSet.IsFunc ZFSet.omega ZFSet.omega f →
      ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∀ x ∈ A, n ⊆ x → ¬ x ⊆ apply f n) ∧
    ∀ g : ℕ → ℕ, Fn (W.post hG i) g → ∃ u, Fn (W.post hG (insert i i)) u ∧
      StrictMono u ∧ TbeOp0723.Covers g u (rd ℕ A) := by
  obtain ⟨_,_,_,_,_,L,U,hl,he,_⟩ := W.step (next hi) (generic_upTo hG (next hi))
  have hs := W.split hG (next hi)
  rw [he] at hs
  obtain ⟨H,hH,hm,hp⟩ := hs
  have hx : X (W.stemsAt G (aleph2In M.carrier)) (insert i i) =
      Matet.real (StableIn.generic L H) := by
    rw [stemsAt,← W.end_eq hG]
    exact W.read_X hG (next hi) (ZFSet.mem_insert _ _) (next hi) isOrdinal_aleph2In hG
      (W.end_eq hG) hp hl hH
  dsimp only
  rw [W.finalGap_eq hG hi,hx,W.post_eq hG hi,W.post_eq hG (next hi),hm,rd_st]
  refine ⟨fun hf ↦ misses_remainder hf (hl.meets hH).infinite,?_⟩
  have hf := W.pre_sub hG hi (W.forecast_mem hG hi)
  rw [W.post_eq hG hi] at hf
  obtain ⟨f,hf,he⟩ := code_fn (f := Internal.read ℕ (W.forecast hG hi)) (fn_apply hf)
  rw [← he]
  exact (hl.ordinary hH hf).2.2

private theorem all_bnd (hβ : β ∈ aleph2In M.carrier)
    (hi : i ∈ β) {f} (hf : f ∈ omegaFunsIn (stage hG hβ).carrier) :
    ZFSet.pair i f ∈ val (upTo (S := W.spec) β G) (Bnd M.carrier β (csIterP M W.spec β)) ↔
      f ∈ W.post hG i := by
  have hi' := isOrdinal_aleph2In.isTransitive _ hβ hi
  rw [W.post_eq hG hi']
  exact W.bnd hG hβ hi (by
    intro x hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl|hx
    · exact hi
    exact (isOrdinal_aleph2In.mem hβ).isTransitive _ hi hx) hf

private theorem aleph (hi : i ∈ aleph2In M.carrier) :
    aleph1In (stage hG hi).carrier = aleph1In M.carrier :=
  iter_aleph1 W.pic.proper _ (generic_upTo hG hi)

private theorem injection (hβ : β ∈ aleph2In M.carrier) :
    HasInjectionIn (stage hG hβ).carrier β (aleph1In (stage hG hβ).carrier) := by
  rw [W.aleph hG hβ]
  obtain ⟨f,hf,hf'⟩ := hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hβ
  exact ⟨_,ground_stage hG hβ hf,hf'⟩

private theorem cofinal (hβ : β ∈ aleph2In M.carrier) :
    CountablyBounded (stage hG hβ).carrier β ↔ CountablyBounded (finalModel hG).carrier β := by
  constructor
  · intro h
    have hc : CountablyBounded M.carrier β := by
      intro A ha hs ht
      obtain ⟨f,hf,hf'⟩ := ht
      exact h A (ground_stage hG hβ ha) hs ⟨_,ground_stage hG hβ hf,hf'⟩
    exact hc.extend _ ((W.pic.chStages W.ch).isProper_stage _) hG (trans aleph2In_mem hβ)
  intro h A ha hs ht
  obtain ⟨f,hf,hf'⟩ := ht
  exact h A (stage_subset hG hβ ha) hs ⟨_,stage_subset hG hβ hf,hf'⟩

private theorem late (hβ : β ∈ aleph2In M.carrier)
    (hc : CountablyBounded (stage hG hβ).carrier β) {f}
    (hf : f ∈ omegaFunsIn (stage hG hβ).carrier) : ∃ i ∈ β, f ∈ W.post hG i := by
  have hw := omega_mem (M := M.carrier)
  have hz := prod_mem hw hw
  have hzc := isCountableIn_prod hw hw (hasInjectionIn_refl hw) (hasInjectionIn_refl hw)
  obtain ⟨hm,hf⟩ := mem_omegaFunsIn.mp hf
  have h := (appears_iff hG hβ hz hf.1).mpr hm
  obtain ⟨i,hi,hi'⟩ := earlier hG (isOrdinal_aleph2In.isTransitive _ hβ)
    (isOrdinal_aleph2In.mem hβ) (trans aleph2In_mem hβ) ((W.cofinal hG hβ).mp hc)
    hz hzc (stage_subset hG hβ hm) hf.1 h
  have h' := isOrdinal_aleph2In.isTransitive _ hβ hi
  exact ⟨i,hi,W.pre_sub hG h' ((appears_iff hG h' hz hf.1).mp hi')⟩


private noncomputable def old (G : Set ZFSet.{u}) (β i f : ZFSet.{u}) :=
  ZFSet.pair i f ∈ val (upTo (S := W.spec) β G) (Bnd M.carrier β (csIterP M W.spec β))

private theorem test (hβ : β ∈ aleph2In M.carrier) :
    Definable2 (stage hG hβ).carrier (W.old G β) := by
  have hm := (params B).value_mem (trans aleph2In_mem hβ) rfl (generic_upTo hG hβ) 3
  exact .mem' (.pair (.var 0) (.var 1)) (.const hm)

private theorem bound (hβ : β ∈ aleph2In M.carrier) (hi : i ∈ β)
    (h : ℕ → ℕ → ℕ) (hr : Fn (stage hG hβ).carrier (fun s : ℕ × ℕ ↦ h s.1 s.2))
    (ho : ∀ n, Fn (W.post hG i) (h n)) :
    ∃ g, Fn (W.post hG i) g ∧ ∀ k, ∀ᶠ n in Filter.atTop, h k n ≤ g n := by
  have hsub := W.sub hG hβ hi
  have hi' := isOrdinal_aleph2In.isTransitive _ hβ hi
  rw [W.post_eq hG hi'] at hsub ho ⊢
  exact old_bound hsub ((W.aleph hG (next hi')).trans (W.aleph hG hβ).symm)
    ((W.pic.chStages W.ch).ch (next hi') (generic_upTo hG (next hi'))) h hr ho

private def Past (d β : ZFSet.{u}) :=
  ∀ j ∈ β, ∀ i ∈ j, Lifts (W.post hG) d i j

variable {d e : ZFSet.{u}}

private theorem prior (ho : β.IsOrdinal) (h : W.Past hG d β) (he : ∀ i ∈ β, apply e i = apply d i) :
    W.Past hG e β := by
  intro j hj i hi f hf
  obtain ⟨p,hp,hpi,hp'⟩ := h j hj i hi f hf
  refine ⟨p,hp,hpi,fun a ha hia ↦ ?_⟩
  rw [he a (ho.isTransitive _ hj ha)]
  exact hp' a ha hia


private theorem init_mono (hβ : β ∈ aleph2In M.carrier) :
    ∀ i ∈ β, ∀ j ∈ β, i ⊆ j → W.post hG i ⊆ W.post hG j :=
  fun _ hi _ hj ↦ W.post_mono hG (isOrdinal_aleph2In.isTransitive _ hβ hi)
    (isOrdinal_aleph2In.isTransitive _ hβ hj)

private noncomputable def levels (hβ : β ∈ aleph2In M.carrier)
    (hc : CountablyBounded (stage hG hβ).carrier β) (he : e ∈ (stage hG hβ).carrier)
    (hp : W.Past hG e β) : Levels (stage hG hβ).carrier β e where
  M := W.post hG
  tm := W.tm hG
  length := ground_stage hG hβ (trans aleph2In_mem hβ)
  ord := isOrdinal_aleph2In.mem hβ
  cof := hc
  gaps := he
  mono := W.init_mono hG hβ
  sub := fun _ hi ↦ W.sub hG hβ hi
  late := fun _ hf ↦ W.late hG hβ hc hf
  old := W.old G β
  test := W.test hG hβ
  spec := fun _ hi _ hf ↦ W.all_bnd hG hβ hi hf
  bound := fun _ hi ↦ W.bound hG hβ hi
  intervals := by
    intro i hi j hj hs f hf
    by_cases h : i ∈ j
    · exact hp j hj i h f hf
    have ho := isOrdinal_aleph2In.mem hβ
    let := W.tm hG j
    exact ⟨id,Term.ofDef (.var 0),strictMono_id,fun a ha he ↦
      (h ((ho.mem hi).mem_of_subset_of_mem (ho.mem hj) he ha)).elim⟩

private theorem step_eq (hβ : β ∈ aleph2In M.carrier) (ho : IsLimitOrdinal β)
    (hd : ∀ i ∈ aleph2In M.carrier, apply d i = W.finalGap hG i)
    (he : ∀ i ∈ β, apply e i = gap (stage hG hβ).carrier i (W.y G β) (W.stemsAt G β)) :
    ∀ i ∈ β, apply e i = apply d i := by
  intro i hi
  rw [he _ hi,W.local_eq hG hβ ho hi,hd i (isOrdinal_aleph2In.isTransitive _ hβ hi)]

private theorem at_limit (hβ : β ∈ aleph2In M.carrier) (ho : IsLimitOrdinal β)
    (hd : ∀ i ∈ aleph2In M.carrier, apply d i = W.finalGap hG i)
    (hp : W.Past hG d β) (hi : i ∈ β) : Lifts (W.post hG) d i β := by
  obtain ⟨e,he,he',F,_,L,U,hl,hq,_,hreq⟩ := W.step hβ (generic_upTo hG hβ)
  have hv := W.step_eq hG hβ ho hd he'
  have hp' := W.prior hG ho.1 hp hv
  intro f hf
  by_cases hc : CountablyBounded (stage hG hβ).carrier β
  · let S := W.levels hG hβ hc he hp'
    have hs := W.split hG hβ
    rw [hq] at hs
    obtain ⟨H,hH,hm,_⟩ := hs
    have hr := hreq S (W.injection hG hβ) (fun _ hi _ hf ↦ W.all_bnd hG hβ hi hf)
    let := W.tm hG i
    obtain ⟨g,hg,hgf⟩ := code_fn hf
    obtain ⟨p,hp,hpi,hp'⟩ := hr.cover hl hH g (omega_up (W.sub hG hβ hi) hg)
    rw [W.post_eq hG hβ,hm]
    refine ⟨_,hp,hpi,fun a ha hia ↦ ?_⟩
    rw [← hv _ ha,← hgf]
    exact hp' a ha (W.init_mono hG hβ i hi a ha hia (mem_omegaFunsIn.mp hg).1)
  obtain ⟨p,hp,hpi,hp'⟩ := lifts_countable (W.tm hG)
    (ground_stage hG hβ (trans aleph2In_mem hβ)) he ho hc
    (fun _ hi ↦ W.sub hG hβ hi) (W.init_mono hG hβ) (W.test hG hβ)
    (fun _ hi _ hf ↦ W.all_bnd hG hβ hi hf) hp' hi hf
  let := W.tm hG β
  exact ⟨_,fn_up (W.pre_sub hG hβ) hp,hpi,fun a ha hia ↦ by rw [← hv _ ha]; exact hp' _ ha hia⟩

private theorem at_succ (hj : j ∈ aleph2In M.carrier)
    (hd : ∀ i ∈ aleph2In M.carrier, apply d i = W.finalGap hG i)
    (hp : W.Past hG d (insert j j)) (hi : i ∈ insert j j) :
    Lifts (W.post hG) d i (insert j j) := by
  have hi' := isOrdinal_aleph2In.isTransitive _ (next hj) hi
  have hs : i ⊆ j := by
    rcases ZFSet.mem_insert_iff.mp hi with rfl|hi
    · exact fun _ h ↦ h
    exact (isOrdinal_aleph2In.mem hj).isTransitive _ hi
  refine lifts_succ (W.tm hG) (isOrdinal_aleph2In.mem hj) (isOrdinal_aleph2In.mem hi') hs
    (W.post_mono hG hi' hj hs) (W.post_mono hG hj (next hj)
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)) (hp j (ZFSet.mem_insert _ _) i) ?_
  rw [hd _ hj]
  exact (W.ordinary hG hj).2

private theorem past (hd : ∀ i ∈ aleph2In M.carrier, apply d i = W.finalGap hG i)
    (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) : W.Past hG d β := by
  induction β using ZFSet.inductionOn with
  | h β ih =>
    intro j hj i hi
    have hj' := isOrdinal_aleph2In.isTransitive _ hβ hj
    have hp := ih j hj hj'
    by_cases hs : ∃ k ∈ j, j = insert k k
    · obtain ⟨k,hk,rfl⟩ := hs
      exact W.at_succ hG (isOrdinal_aleph2In.isTransitive _ hj' hk) hd hp hi
    have ho := isOrdinal_aleph2In.mem hj'
    refine W.at_limit hG hj' ⟨ho,fun h ↦ ZFSet.notMem_empty _ (h ▸ hi),?_⟩ hd hp hi
    intro k hk
    have hsub : insert k k ⊆ j := by
      intro x hx
      rcases ZFSet.mem_insert_iff.mp hx with rfl|hx
      · exact hk
      exact ho.isTransitive _ hk hx
    exact ((ZFSet.isOrdinal_succ (ho.mem hk)).mem_or_subset ho).resolve_right fun h ↦
      hs ⟨_,hk,ZFSet.ext fun _ ↦ ⟨fun hx ↦ h hx,fun hx ↦ hsub hx⟩⟩


private theorem special (hβ : β ∈ aleph2In M.carrier)
    (hc : CountablyBounded (finalModel hG).carrier β)
    (hf : ZFSet.IsFunc (aleph2In M.carrier) (powersetIn (finalModel hG).carrier ZFSet.omega) d)
    (hd : ∀ i ∈ aleph2In M.carrier, apply d i = W.finalGap hG i)
    (hu : IsUltrafilterIn (stage hG hβ).carrier (slice (stage hG hβ).carrier
      (W.forecast hG hβ) true))
    (hv : IsUltrafilterIn (stage hG hβ).carrier (slice (stage hG hβ).carrier
      (W.forecast hG hβ) false)) :
    ∀ H (hH : IsGeneric ((csIterStageQ M W.spec hβ).eval (generic_upTo hG hβ)) H),
      SolvesStage ((stage hG hβ).extend _ hH).carrier E d β
        (slice (stage hG hβ).carrier (W.forecast hG hβ) true)
        (slice (stage hG hβ).carrier (W.forecast hG hβ) false) := by
  have hc' := (W.cofinal hG hβ).mpr hc
  have ho := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hβ)
    (ground_stage hG hβ (trans aleph2In_mem hβ)) hc'
  obtain ⟨e,he,he',F,hF,L,U,hl,hq,_,hreq⟩ := W.step hβ (generic_upTo hG hβ)
  have hw := W.step_eq hG hβ ho hd he'
  let S := W.levels hG hβ hc' he (W.prior hG ho.1 (W.past hG hd β hβ) hw)
  have hr := hreq S (W.injection hG hβ) (fun _ hi _ hf ↦ W.all_bnd hG hβ hi hf)
  have hy := W.read_y hG hβ (ZFSet.mem_insert_of_mem _ hβ) (fun _ h ↦ h)
    (ZFSet.mem_insert _ _) (generic_upTo hG hβ) rfl
  rw [hy] at hF
  rw [hq]
  intro H hH
  refine hr.solves hl hH ?_ ?_ (ultra_slice hu) (ultra_slice hv) ?_ ?_
  · exact (hF _).mp (ZFSet.mem_sep.mpr ⟨ZFSet.mem_insert_iff.mpr
      (.inr (ZFSet.mem_insert_iff.mpr (.inl rfl))),ultra_slice hu⟩)
  · exact (hF _).mp (ZFSet.mem_sep.mpr ⟨ZFSet.mem_insert_iff.mpr
      (.inr (ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_singleton.mpr rfl)))),ultra_slice hv⟩)
  · exact fun _ hb ↦ ⟨ground_stage hG hβ (W.point.mem_model hb),W.point.infinite hb⟩
  exact fun a ha _ h ↦ (apply_eq_of_mem (isFunction_of_isFunc hf) h).symm.trans (hw a ha).symm

private theorem joint (hg : GCHIn M.carrier) : JointIn (finalModel hG).carrier := by
  obtain ⟨d,hm,hf,hd⟩ := W.last hG
  refine joint_of_iteration B W.pic hg W.small W.point (fun _ hi _ hK ↦ W.keep hi hK)
    hG ⟨hm,hf.1⟩ ?_ (fun _ hi hc ↦ W.special hG hi hc hf hd)
  intro i hi _ f h
  refine ⟨apply d i,mem_ran.mpr ⟨i,pair_apply_mem (isFunction_of_isFunc hf)
    ((dom_eq_of_isFunc hf).symm ▸ hi)⟩,?_⟩
  rw [hd i hi]
  exact (W.ordinary hG hi).1 h

end System

private theorem model : ∃ N : CTM.{0}, JointIn N.carrier := by
  obtain ⟨M,hL,hg,_⟩ := exists_ctm_constructible.{0}
  obtain ⟨B⟩ := FarRelationRows.exists_book M (diamondStatIn_of_satisfies_axL hL)
  have hc := hasDefinableChoice_of_axL (M := M) hL
  have hch := gchIn_implies_chIn hg
  obtain ⟨E,he⟩ := exists_pPoint_of_ch hch
  obtain ⟨D,hD⟩ := setup B he.mem hc
  obtain ⟨I,hi⟩ := Form.chosen D hc (fun β hb P ho G hG ↦ (hD β hb P ho G hG).1)
  let W : System M B E := ⟨I,D,hD,hi,he,hch⟩
  obtain ⟨G,hG,_⟩ := exists_generic M (StageReflect.full W.spec)
    (StageReflect.full W.spec).one_mem_P
  exact ⟨_,W.joint hG hg⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0723.Internal.Lists

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0723

open TopologyByExample.Forcing TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-- Consistency of the joint interval and trace diagonalization hypothesis. -/
public noncomputable def consistent : ConsistentWithZFC Hypothesis :=
  Classical.choice (sentence.consistent Iff.rfl Internal.Lists.model)

/-- The near coherence principle can hold together with failure of the filter dichotomy. -/
public theorem disproved0723 (h : Hypothesis) :
    ¬ NearCoherenceOfFiltersImpliesFilterDichotomy :=
  (negative h).1

/-- The near coherence principle can hold while 𝔤 ≤ 𝔲. -/
public theorem disproved0942 (h : Hypothesis) :
    ¬ NearCoherenceOfFiltersImpliesUltrafilterLessThanGroupwiseDensity :=
  (negative h).2

end TopologyByExample.OpenProblems.Resolved.TbeOp0723
