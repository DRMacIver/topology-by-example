/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.MeasureTheory.Constructions.Polish.Basic
import TopologyByExample.Spaces.RealExtensions
import TopologyByExample.OpenProblems.Resolved.DisjointChoice
import TopologyByExample.OpenProblems.Resolved.NbhdSystem

/-!
# A Čech-complete submetrizable space with no coarser completely metrizable topology

Let `T` be the set of finite binary words and `A` a set of infinite ones. In the space `T ∪ A` the
points of `T` are isolated, and the neighbourhoods of `x ∈ A` contain almost all restrictions
`x|n`. This space is locally compact and submetrizable. A complete metric for a coarser topology is
determined by its values on the dense set `T`, so there are at most `𝔠` candidates `ρ`. For each of
them there are pairwise disjoint finite sets of one of three kinds: a point `x` for which `x|n` is
not a Cauchy sequence, two points for which these sequences have distance tending to `0`, or a
point `y` whose Cauchy sequence can only converge to `y`. The set `A` contains the sets of the first
two kinds and misses those of the third.

This answers a question of C. R. Borges (Problem B31 in *Problems from Topology Proceedings*).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CompleteCoarsening

open PearlTopologyProceedings1

/-- The Cantor set. -/
private abbrev C : Type := ℕ → Bool

/-- The finite words. -/
private abbrev W : Type := List Bool

/-- The first `n` letters of an infinite word. -/
private def cut (x : C) (n : ℕ) : W := (List.range n).map x

private theorem cut_congr {x y : C} {n : ℕ} (h : ∀ i < n, x i = y i) : cut x n = cut y n :=
  List.map_inj_left.mpr fun i hi ↦ h i (List.mem_range.mp hi)

private theorem cut_getElem? (x : C) {i n : ℕ} (h : i < n) : (cut x n)[i]? = some (x i) := by
  simp [cut, h]

/-! ### Candidates for the metric -/

/-- The restrictions of pseudometrics to the finite words. -/
private abbrev Cand : Type :=
  {ρ : W → W → ℝ // (∀ s t, 0 ≤ ρ s t) ∧ (∀ s t, ρ s t = ρ t s) ∧ ∀ s t u, ρ s u ≤ ρ s t + ρ t u}

private theorem mk_cand : #Cand ≤ 𝔠 := by
  refine (mk_subtype_le _).trans ?_
  simp only [← power_def, mk_real, mk_eq_aleph0 W]
  rw [continuum_power_aleph0, continuum_power_aleph0]

variable (ρ : Cand)

/-- The infinite words whose restrictions form a Cauchy sequence. -/
private def Dom : Set C :=
  {x | ∀ k : ℕ, ∃ N, ∀ m ≥ N, ∀ n ≥ N, ρ.val (cut x m) (cut x n) < 1 / ((k : ℝ) + 1)}

/-- The restrictions of two infinite words come together. -/
private def Rel (x y : C) : Prop := Tendsto (fun n ↦ ρ.val (cut x n) (cut y n)) atTop (𝓝 0)

/-- The restrictions of an infinite word converge to a finite word. -/
private def Lim (x : C) (t : W) : Prop := Tendsto (fun n ↦ ρ.val (cut x n) t) atTop (𝓝 0)

variable {ρ}

private theorem Rel.symm {x y : C} (h : Rel ρ x y) : Rel ρ y x :=
  h.congr fun _ ↦ ρ.property.2.1 _ _

private theorem Rel.trans {x y z : C} (h : Rel ρ x y) (h' : Rel ρ y z) : Rel ρ x z :=
  squeeze_zero (fun _ ↦ ρ.property.1 _ _) (fun _ ↦ ρ.property.2.2 _ _ _) (by simpa using h.add h')

private theorem Lim.rel {x y : C} {t : W} (h : Lim ρ x t) (h' : Lim ρ y t) : Rel ρ x y :=
  squeeze_zero (fun _ ↦ ρ.property.1 _ _) (fun _ ↦ ρ.property.2.2 _ _ _)
    (by simpa using h.add (h'.congr fun _ ↦ ρ.property.2.1 _ _))

private theorem isOpen_cut (m n : ℕ) (Q : W → W → Prop) :
    IsOpen {x : C | Q (cut x m) (cut x n)} := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  have h : ∀ᶠ y : C in 𝓝 x, ∀ i ∈ Iio (max m n), x i = y i := by
    refine (finite_Iio _).eventually_all.mpr fun i _ ↦ ?_
    exact ((continuous_apply i).tendsto x).eventually (by simp [nhds_discrete])
  refine h.mono fun y hy ↦ ?_
  have h1 : cut x m = cut y m := cut_congr fun i hi ↦ hy i (lt_max_of_lt_left hi)
  have h2 : cut x n = cut y n := cut_congr fun i hi ↦ hy i (lt_max_of_lt_right hi)
  change Q _ _
  rw [← h1, ← h2]
  exact hx

private theorem mk_compl_dom (h : ¬ (Dom ρ)ᶜ.Countable) : #((Dom ρ)ᶜ : Set C) = 𝔠 := by
  have : BorelSpace C := Pi.borelSpace
  have : IsCompletelyMetrizableSpace C :=
    IsCompletelyMetrizableSpace_of_isCompletelyPseudoMetrizableSpace
  have hm : MeasurableSet (Dom ρ) := by
    simp only [Dom, ofPred_forall, ofPred_exists]
    exact .iInter fun k ↦ .iUnion fun N ↦ .iInter fun m ↦ .iInter fun _ ↦ .iInter fun n ↦
      .iInter fun _ ↦ (isOpen_cut m n fun s t ↦ ρ.val s t < 1 / ((k : ℝ) + 1)).measurableSet
  have := hm.compl.standardBorel
  have e := PolishSpace.measurableEquivNatBoolOfNotCountable (α := ((Dom ρ)ᶜ : Set C)) h
  rw [mk_congr e.toEquiv]
  simp

/-! ### The choice of the set -/

/-- The sets of the third kind. -/
private def Alone (ρ : Cand) (P : Set C) : Prop :=
  ∃ y ∈ Dom ρ, P = {y} ∧ (∀ t, ¬ Lim ρ y t) ∧ ∀ z, Rel ρ y z → z = y

/-- The sets of the first two kinds. -/
private def Bad (ρ : Cand) (P : Set C) : Prop :=
  (∃ x ∈ P, x ∉ Dom ρ) ∨ ∃ x ∈ P, ∃ y ∈ P, x ≠ y ∧ Rel ρ x y

private theorem exists_kind (ρ : Cand) (Z : Set C) (hZ : #Z < 𝔠) :
    ∃ P ∈ {P | Alone ρ P ∨ Bad ρ P}, P.Finite ∧ Disjoint P Z := by
  by_cases hc : (Dom ρ)ᶜ.Countable
  swap
  · obtain ⟨x, hx, hxZ⟩ := not_subset.mp fun hsub : (Dom ρ)ᶜ ⊆ Z ↦
      ((mk_compl_dom hc).ge.trans (mk_le_mk_of_subset hsub)).not_gt hZ
    exact ⟨{x}, .inr (.inl ⟨x, rfl, hx⟩), finite_singleton x, disjoint_singleton_left.mpr hxZ⟩
  by_cases hR : ∃ x ∉ Z, ∃ y ∉ Z, x ≠ y ∧ Rel ρ x y
  · obtain ⟨x, hx, y, hy, hne, hxy⟩ := hR
    refine ⟨{x, y}, .inr (.inr ⟨x, .inl rfl, y, .inr rfl, hne, hxy⟩), (finite_singleton y).insert x,
      disjoint_left.mpr ?_⟩
    rintro _ (rfl | rfl)
    exacts [hx, hy]
  push Not at hR
  have hinj : ∀ x ∉ Z, ∀ y ∉ Z, Rel ρ x y → x = y := fun x hx y hy h ↦
    not_not.mp fun hne ↦ hR x hx y hy hne h
  -- the exceptional points
  have h1 : #{x | x ∉ Z ∧ ∃ z ∈ Z, Rel ρ x z} ≤ #Z := by
    choose φ hφ using fun x : {x | x ∉ Z ∧ ∃ z ∈ Z, Rel ρ x z} ↦ x.property.2
    refine mk_le_of_injective (f := fun x ↦ (⟨φ x, (hφ x).1⟩ : Z)) fun x y hxy ↦ ?_
    have he : φ x = φ y := congrArg Subtype.val hxy
    exact Subtype.ext (hinj _ x.property.1 _ y.property.1
      ((hφ x).2.trans (he ▸ (hφ y).2.symm)))
  have h2 : #{x | x ∉ Z ∧ ∃ t, Lim ρ x t} ≤ #W := by
    choose φ hφ using fun x : {x | x ∉ Z ∧ ∃ t, Lim ρ x t} ↦ x.property.2
    refine mk_le_of_injective (f := φ) fun x y hxy ↦ ?_
    exact Subtype.ext (hinj _ x.property.1 _ y.property.1 ((hφ x).rel (hxy ▸ hφ y)))
  let E : Set C := (Dom ρ)ᶜ ∪ Z ∪ {x | x ∉ Z ∧ ∃ z ∈ Z, Rel ρ x z} ∪ {x | x ∉ Z ∧ ∃ t, Lim ρ x t}
  have hE : #E < 𝔠 := by
    have hω : ℵ₀ ≤ 𝔠 := aleph0_le_continuum
    refine (mk_union_le _ _).trans_lt (add_lt_of_lt hω ((mk_union_le _ _).trans_lt
      (add_lt_of_lt hω ((mk_union_le _ _).trans_lt (add_lt_of_lt hω ?_ hZ)) (h1.trans_lt hZ))) ?_)
    · exact (le_aleph0_iff_set_countable.mpr hc).trans_lt aleph0_lt_continuum
    · exact (h2.trans mk_le_aleph0).trans_lt aleph0_lt_continuum
  obtain ⟨y, hy⟩ : ∃ y, y ∉ E := by
    by_contra! hall
    have : #C ≤ #E := by
      rw [eq_univ_of_forall hall, mk_univ]
    exact this.not_gt (hE.trans_eq (by simp))
  have hyZ : y ∉ Z := fun h ↦ hy (.inl (.inl (.inr h)))
  refine ⟨{y}, .inl ⟨y, not_not.mp fun h ↦ hy (.inl (.inl (.inl h))), rfl,
    fun t ht ↦ hy (.inr ⟨hyZ, t, ht⟩), fun z hz ↦ ?_⟩, finite_singleton y,
    disjoint_singleton_left.mpr hyZ⟩
  by_cases hzZ : z ∈ Z
  · exact (hy (.inl (.inr ⟨hyZ, z, hzZ, hz⟩))).elim
  · exact (hinj y hyZ z hzZ hz).symm

/-- The set of infinite words used in the example. -/
private theorem exists_set : ∃ A : Set C, ∀ ρ : Cand,
    (∃ x ∈ A, x ∉ Dom ρ) ∨ (∃ x ∈ A, ∃ y ∈ A, x ≠ y ∧ Rel ρ x y) ∨
    ∃ y ∈ Dom ρ, y ∉ A ∧ (∀ t, ¬ Lim ρ y t) ∧ ∀ z, Rel ρ y z → z = y := by
  obtain ⟨P, hP, hd⟩ := exists_disjoint_choice mk_cand _ exists_kind
  refine ⟨⋃ ρ : {ρ // ¬ Alone ρ (P ρ)}, P ρ.val, fun ρ ↦ ?_⟩
  by_cases ha : Alone ρ (P ρ)
  · obtain ⟨y, hy, hPy, h1, h2⟩ := ha
    refine .inr (.inr ⟨y, hy, fun hyA ↦ ?_, h1, h2⟩)
    obtain ⟨σ, hσ⟩ := mem_iUnion.mp hyA
    have hne : σ.val ≠ ρ := fun h ↦ σ.property (h ▸ ⟨y, hy, hPy, h1, h2⟩)
    have hdis : Disjoint (P σ.val) (P ρ) := hd hne
    exact disjoint_left.mp hdis hσ (hPy ▸ mem_singleton y)
  · have hsub : P ρ ⊆ ⋃ ρ : {ρ // ¬ Alone ρ (P ρ)}, P ρ.val :=
      subset_iUnion (fun ρ : {ρ // ¬ Alone ρ (P ρ)} ↦ P ρ.val) ⟨ρ, ha⟩
    rcases (hP ρ).resolve_left ha with ⟨x, hx, h⟩ | ⟨x, hx, y, hy, h⟩
    · exact .inl ⟨x, hsub hx, h⟩
    · exact .inr (.inl ⟨x, hsub hx, y, hsub hy, h⟩)

/-! ### The space -/

section Space

variable (A : Set C)

/-- The points: finite words and the infinite words in `A`. -/
private inductive X
  | w (s : W)
  | a (x : A)

/-- Basic neighbourhoods. -/
private def g (n : ℕ) : X A → Set (X A)
  | .w s => {.w s}
  | .a x => insert (.a x) (range fun m ↦ .w (cut x.val (n + m)))

private def S : NbhdSystem (X A) where
  g := g A
  self n z := by
    cases z with
    | w s => exact rfl
    | a x => exact .inl rfl
  anti z m n h := by
    cases z with
    | w s => exact Subset.rfl
    | a x =>
      refine insert_subset_insert ?_
      rintro _ ⟨k, rfl⟩
      refine ⟨n - m + k, ?_⟩
      have : m + (n - m + k) = n + k := by omega
      exact congrArg (fun i ↦ X.w (cut x.val i)) this
  nbhd n z w hw := by
    cases z with
    | w s =>
      obtain rfl : w = .w s := hw
      exact ⟨n, Subset.rfl⟩
    | a x =>
      rcases hw with rfl | ⟨m, rfl⟩
      · exact ⟨n, Subset.rfl⟩
      · exact ⟨n, singleton_subset_iff.mpr (.inr ⟨m, rfl⟩)⟩

private instance : TopologicalSpace (X A) := (S A).topology

private instance : (S A).Compatible := ⟨rfl⟩

variable {A}

private theorem tendsto_cut (x : A) : Tendsto (fun n ↦ X.w (cut x.val n)) atTop (𝓝 (X.a x)) := by
  refine ((S A).hasBasis _).tendsto_right_iff.mpr fun n _ ↦ ?_
  refine eventually_atTop.mpr ⟨n, fun m hm ↦ .inr ⟨m - n, ?_⟩⟩
  have : n + (m - n) = m := by omega
  exact congrArg (fun i ↦ X.w (cut x.val i)) this

private theorem isCompact_g (n : ℕ) (z : X A) : IsCompact ((S A).g n z) := by
  cases z with
  | w s => exact isCompact_singleton
  | a x =>
    refine Tendsto.isCompact_insert_range ((tendsto_cut x).comp ?_)
    exact tendsto_atTop_mono (fun m ↦ Nat.le_add_left m n) tendsto_id

/-- An injection into a discrete space. -/
private def enc (o : Option Bool) : Bool × Bool := (o.isSome, o.getD false)

private theorem enc_injective : Function.Injective enc := by decide

/-- The points as sequences of letters. -/
private def code : X A → ℕ → Bool × Bool
  | .w s => fun i ↦ enc s[i]?
  | .a x => fun i ↦ enc (some (x.val i))

private theorem code_injective : Function.Injective (code (A := A)) := by
  rintro (s | x) (t | y) h
  · exact congrArg X.w (List.ext_getElem? fun i ↦ enc_injective (congrFun h i))
  · have := enc_injective (congrFun h s.length)
    simp at this
  · have := enc_injective (congrFun h t.length)
    simp at this
  · exact congrArg X.a (Subtype.ext (funext fun i ↦
      Option.some_injective _ (enc_injective (congrFun h i))))

private theorem continuous_code : Continuous (code (A := A)) := by
  refine continuous_pi fun i ↦ continuous_iff_continuousAt.mpr fun z ↦ ?_
  refine tendsto_def.mpr fun V hV ↦ mem_of_superset ((S A).mem_nhds (i + 1) z) ?_
  have hz : code z i ∈ V := mem_of_mem_nhds hV
  cases z with
  | w s =>
    rintro _ rfl
    exact hz
  | a x =>
    rintro _ (rfl | ⟨m, rfl⟩)
    · exact hz
    · change enc (cut x.val (i + 1 + m))[i]? ∈ V
      rw [cut_getElem? x.val (by omega)]
      exact hz

private theorem submetrizable : SubmetrizableSpace (X A) :=
  RealExtension.submetrizableSpace_of_continuous_injective continuous_code code_injective

private theorem t2 : T2Space (X A) := .of_injective_continuous code_injective continuous_code

private theorem isClopen_g (n : ℕ) (z : X A) : IsClopen ((S A).g n z) := by
  have := t2 (A := A)
  exact ⟨(isCompact_g n z).isClosed, (S A).isOpen n z⟩

private theorem t35 : T35Space (X A) := by
  have := t2 (A := A)
  have : ZeroDimensionalSpace (X A) := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr <|
    (S A).isTopologicalBasis.of_isOpen_of_subset (fun U hU ↦ hU.isOpen) (by
      rintro _ ⟨n, z, rfl⟩
      exact isClopen_g n z)
  constructor

private theorem isOpen_range : IsOpen (range (stoneCechUnit : X A → StoneCech (X A))) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro _ ⟨z, rfl⟩
  let K : Set (X A) := (S A).g 0 z
  let χ : X A → Bool := K.boolIndicator
  have hχ : Continuous χ := (continuous_boolIndicator_iff_isClopen K).mpr (isClopen_g 0 z)
  let Φ : StoneCech (X A) → Bool := stoneCechExtend hχ
  have hΦ : Continuous Φ := continuous_stoneCechExtend hχ
  have hΦe (w : X A) : Φ (stoneCechUnit w) = χ w := stoneCechExtend_stoneCechUnit hχ w
  have hO : IsOpen (Φ ⁻¹' {true}) := (isOpen_discrete _).preimage hΦ
  have hz : stoneCechUnit z ∈ Φ ⁻¹' {true} := by
    change Φ (stoneCechUnit z) = true
    rw [hΦe]
    exact (K.mem_iff_boolIndicator z).mp ((S A).self 0 z)
  refine mem_of_superset (hO.mem_nhds hz) fun p hp ↦ ?_
  have hKc : IsClosed (stoneCechUnit '' K) :=
    ((isCompact_g 0 z).image continuous_stoneCechUnit).isClosed
  suffices p ∈ stoneCechUnit '' K from image_subset_range _ _ this
  rw [← hKc.closure_eq, mem_closure_iff]
  intro U hU hpU
  obtain ⟨_, ⟨hwU, hw⟩, w, rfl⟩ := denseRange_stoneCechUnit.inter_open_nonempty (U ∩ Φ ⁻¹' {true})
    (hU.inter hO) ⟨p, hpU, hp⟩
  exact ⟨_, hwU, w, (K.mem_iff_boolIndicator w).mpr ((hΦe w).symm.trans hw), rfl⟩

private theorem not_complete (hA : ∀ ρ : Cand,
    (∃ x ∈ A, x ∉ Dom ρ) ∨ (∃ x ∈ A, ∃ y ∈ A, x ≠ y ∧ Rel ρ x y) ∨
    ∃ y ∈ Dom ρ, y ∉ A ∧ (∀ t, ¬ Lim ρ y t) ∧ ∀ z, Rel ρ y z → z = y)
    {M : Type} [MetricSpace M] [CompleteSpace M] (e : W → M) (a : A → M)
    (ha : Function.Injective a) (hlim : ∀ x : A, Tendsto (fun n ↦ e (cut x.val n)) atTop (𝓝 (a x)))
    (hs : ∀ p, (∃ s, p = e s) ∨ ∃ x, p = a x) : False := by
  let ρ : Cand := ⟨fun s t ↦ dist (e s) (e t), fun _ _ ↦ dist_nonneg, fun _ _ ↦ dist_comm _ _,
    fun _ _ _ ↦ dist_triangle _ _ _⟩
  rcases hA ρ with ⟨x, hx, h⟩ | ⟨x, hx, y, hy, hne, h⟩ | ⟨y, hy, hyA, h1, h2⟩
  · refine h fun k ↦ ?_
    exact Metric.cauchySeq_iff.mp (hlim ⟨x, hx⟩).cauchySeq _ Nat.one_div_pos_of_nat
  · have h0 : dist (a ⟨x, hx⟩) (a ⟨y, hy⟩) = 0 :=
      tendsto_nhds_unique ((hlim ⟨x, hx⟩).dist (hlim ⟨y, hy⟩)) h
    exact hne (congrArg Subtype.val (ha (dist_eq_zero.mp h0)))
  · have hc : CauchySeq fun n ↦ e (cut y n) := by
      refine Metric.cauchySeq_iff.mpr fun ε hε ↦ ?_
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
      obtain ⟨N, hN⟩ := hy k
      exact ⟨N, fun m hm n hn ↦ (hN m hm n hn).trans hk⟩
    obtain ⟨p, hp⟩ := cauchySeq_tendsto_of_complete hc
    rcases hs p with ⟨s, rfl⟩ | ⟨x, rfl⟩
    · exact h1 s (tendsto_iff_dist_tendsto_zero.mp hp)
    · have hr : Rel ρ y x.val := by
        have := hp.dist (hlim x)
        rwa [dist_self] at this
      exact hyA (h2 _ hr ▸ x.property)

end Space

public section

/-- TBE-OP-4332: a Čech-complete submetrizable space need not have a coarser completely metrizable
topology. -/
theorem op4332 : ¬ PearlB31DieudonneCompleteSubmetrizableCompleteMetric := by
  intro h
  obtain ⟨A, hA⟩ := exists_set
  obtain ⟨t', hle, hc⟩ := h (X A) t35 isOpen_range.isGδ submetrizable
  obtain ⟨m, hm, hcomp⟩ := hc.complete
  refine @not_complete A hA (X A) m hcomp X.w X.a (fun x y hxy ↦ X.a.inj hxy) (fun x ↦ ?_) ?_
  · rw [hm]
    exact (tendsto_cut x).mono_right (nhds_mono hle)
  · rintro (s | x)
    exacts [.inl ⟨s, rfl⟩, .inr ⟨x, rfl⟩]

end

end TopologyByExample.OpenProblems.Resolved.CompleteCoarsening
