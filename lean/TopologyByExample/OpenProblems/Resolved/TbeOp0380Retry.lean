/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.Forcing.Principles.Coding
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Submodels.HTheta
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Cardinals.SmallSets
import TopologyByExample.Forcing.FarRelationRows.Components
import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.Preservation.Aleph2CC
import TopologyByExample.Forcing.CohenSymmetry.Delta
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Cardinals.Alephs
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.OstaszewskiFull.Split
import TopologyByExample.Forcing.CountableTests.Conditions
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Combinatorics.ClubRegular
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.OpenProblems.Resolved.TbeOp0380
public import TopologyByExample.Spaces.MooreGraphTwoSets
import TopologyByExample.Spaces.MooreGraphDevelopment
import TopologyByExample.Spaces.MooreGraphNormalRecord
import TopologyByExample.OpenProblems.Resolved.TransversalFanAdapter
import TopologyByExample.Theorems.Consolidated.GeneralLayer014
import TopologyByExample.Theorems.SubmetrizableMaps
import TopologyByExample.Theorems.FirstCountableNormalCwhSingular

/-!
# A component test for Reed's question

Keep an edge only when it reaches prescribed thresholds at both endpoints.
For a normal Moore graph the existence of a coarser metric is equivalent to
the existence of countably many such choices of thresholds whose component
partitions separate the vertices.

As a consequence, it suffices to obstruct the simultaneous separation of
large subsets of an uncountable family. The individual sets in the family
may themselves be separated.

The consistency proof uses the component test directly. Shakhmatov, Tall
and Watson's consistency result is reported in Gruenhage, *Metrizable
spaces and generalizations*, §7. The construction here starts from the
matrix approach of `TbeOp0380` and adapts its graph, name and hereditary
size calculations. The obstruction used here concerns a whole sequence of
partitions. It allows large separated subsets.

At each β below ω₂, choose a sequence in β eventually at least as large
as each ordinal below β, if possible. A lower neighbor at level n must lie
strictly above the nth term. When there is no such sequence, forbid lower
neighbors. The countably closed poset builds the matrix and cutoffs for names of
countable colorings. A high edge for such thresholds needs witnessed
agreement of colors. Each new vertex must have bounded levels to the
previous vertices. This ensures that a projection forgetting some names
can lift extensions.

Suppose there are countably many component partitions distinguishing
vertices. Label a component by one of its vertices. For every β take a
condition deciding all its thresholds and labels and witnessing its colors
for the names present. Encode these records as a countable set. Under CH
one can find an ordinal γ below ω₂ closed under the relevant choices from
countable subsets. A second such cut δ bounds an earlier vertex α realizing
the same records below γ as β. Outside that common part their supports are
disjoint. The cut δ is taken from a sequence cofinal in β. Thus α can be
taken above the required ladder term while differing from β in a selected
label. The two conditions amalgamate with a high edge between these
vertices, contradicting the difference. The argument without the edge also
proves the ℵ₂ chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry

open Set Topology TopologicalSpace Cardinal MooreGraphs MooreGraphs.Data MooreGraphs.Data.Space

variable {V : Type} (A : Data V)

/-- Components of the graph after deleting edges below either endpoint's threshold. -/
public def Linked (k : V → ℕ) : V → V → Prop :=
  Relation.EqvGen fun x y ↦ (A.star x (k x) ∩ A.star y (k y)).Nonempty

/-- A sequence of threshold assignments whose components distinguish vertices. -/
public def Resolves : Prop :=
  ∃ k : ℕ → V → ℕ, ∀ x y, (∀ n, Linked A (k n) x y) → x = y

variable {A} {k : V → ℕ}

private theorem linked_eq {L : Type} {f : V → L} (h : ∀ x y,
    (A.star x (k x) ∩ A.star y (k y)).Nonempty → f x = f y)
    {x y} (e : Linked A k x y) : f x = f y := by
  induction e with
  | rel _ _ he => exact h _ _ he
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ h₁ h₂ => exact h₁.trans h₂

private theorem cut [NormalSpace A.Space] (S : Set V) :
    ∃ k : V → ℕ, ∀ x y, (A.star x (k x) ∩ A.star y (k y)).Nonempty → (x ∈ S ↔ y ∈ S) := by
  obtain ⟨f,g,h⟩ := A.normal_iff.mp inferInstance S Sᶜ disjoint_compl_right
  refine ⟨fun x ↦ max (f x) (g x),fun x y ⟨z,hx,hy⟩ ↦ ⟨fun hx' ↦ ?_,fun hy' ↦ ?_⟩⟩
  · by_contra ne
    exact disjoint_left.mp (h x hx' y ne) (star_anti (le_max_left _ _) hx)
      (star_anti (le_max_right _ _) hy)
  by_contra ne
  exact disjoint_left.mp (h y hy' x ne) (star_anti (le_max_left _ _) hy)
    (star_anti (le_max_right _ _) hx)

private theorem small_components [NormalSpace A.Space] {Y : Type} [MetricSpace Y]
    {f : A.Space → Y} (hf : Continuous f) {r : ℝ} (hr : 0 < r) :
    ∃ k : ℕ → V → ℕ, ∀ x, ∃ m, ∀ y, Linked A (k m) x y →
      dist (f (vertex x)) (f (vertex y)) < 2 * r := by
  classical
  let j (x : V) := f (vertex x)
  let U (x) := {y | dist (j x) (j y) < r}
  have hw := (WellOrderingRel.isWellOrder (α := V)).wf
  have ne (x) : (U x).Nonempty := ⟨x,show dist (j x) (j x) < r by simpa⟩
  let b (x) := hw.min (U x) (ne x)
  have hb (x) : dist (j x) (j (b x)) < r := hw.min_mem (U x) (ne x)
  let δ (m : ℕ) : ℝ := 1 / (m + 1 : ℝ)
  let S (m) := {x | δ m < r - dist (j x) (j (b x))}
  choose l hl using fun m ↦ cut (A := A) (S m)
  have ex (m) (x : V) : ∃ n, A.star x n ⊆ f ⁻¹' Metric.ball (j x) (δ m / 2) :=
    star_of_open (Metric.isOpen_ball.preimage hf) (Metric.mem_ball_self (by unfold δ; positivity))
  choose g hg using ex
  let k (m) (x) := max (l m x) (g m x)
  let tag (m) (x) : Option V := if x ∈ S m then some (b x) else none
  have agree (m x y) (e : (A.star x (k m x) ∩ A.star y (k m y)).Nonempty) :
      tag m x = tag m y := by
    obtain ⟨z,hx,hy⟩ := e
    have iff := hl m x y ⟨z,star_anti (le_max_left _ _) hx,star_anti (le_max_left _ _) hy⟩
    by_cases h : x ∈ S m
    · have h' := iff.mp h
      have dx : dist (f z) (j x) < δ m / 2 := hg m x (star_anti (le_max_right _ _) hx)
      have dy : dist (f z) (j y) < δ m / 2 := hg m y (star_anti (le_max_right _ _) hy)
      have e : dist (j x) (j y) < δ m := by
        linarith [dist_triangle_left (j x) (j y) (f z)]
      have p : b x ∈ U y := by
        change δ m < r - dist (j x) (j (b x)) at h
        change dist (j y) (j (b x)) < r
        linarith [dist_triangle (j y) (j x) (j (b x)),dist_comm (j x) (j y)]
      have q : b y ∈ U x := by
        change δ m < r - dist (j y) (j (b y)) at h'
        change dist (j x) (j (b y)) < r
        linarith [dist_triangle (j x) (j y) (j (b y))]
      have eq : b x = b y := by
        rcases trichotomous (r := WellOrderingRel) (b x) (b y) with lt | eq | gt
        · exact (hw.not_lt_min (U y) p lt).elim
        · exact eq
        exact (hw.not_lt_min (U x) q gt).elim
      simp only [tag,ite_eq_left h,ite_eq_left h',eq]
    simp only [tag,ite_eq_right h,ite_eq_right (mt iff.mpr h)]
  refine ⟨k,fun x ↦ ?_⟩
  obtain ⟨m,hm⟩ := exists_nat_one_div_lt (sub_pos.mpr (hb x))
  have hs : x ∈ S m := hm
  refine ⟨m,fun y he ↦ ?_⟩
  have e := linked_eq (agree m) he
  unfold tag at e
  rw [ite_eq_left hs] at e
  split at e
  · have h := hb y
    rw [← Option.some.inj e] at h
    change dist (j x) (j y) < 2 * r
    linarith [hb x,dist_triangle_right (j x) (j y) (j (b x))]
  contradiction

private theorem resolves_of_submetric [NormalSpace A.Space] [SubmetrizableSpace A.Space] :
    Resolves A := by
  obtain ⟨Y, _, f, hf, hi⟩ := Solutions.SubmetrizableDieudonne.exists_metricSpace_injective
    (Y := A.Space)
  choose k hk using fun n : ℕ ↦ small_components hf (r := 1 / (n + 1 : ℝ)) (by positivity)
  let e := Denumerable.eqv (ℕ × ℕ)
  refine ⟨fun i ↦ k (e.symm i).1 (e.symm i).2,fun x y h ↦ ?_⟩
  by_contra ne
  have hd := dist_pos.mpr (hi.ne (show (vertex x : A.Space) ≠ vertex y from
    fun e ↦ ne (vertex.inj e)))
  obtain ⟨n,hn⟩ := exists_nat_one_div_lt (half_pos hd)
  obtain ⟨m,hm⟩ := hk n x
  have hl : Linked A (k n m) x y := by simpa using h (e (n,m))
  linarith [hm y hl]

private def piece (A : Data V) (k : V → ℕ) (x : V) := {y | Linked A k x y}

private theorem piece_eq {x y : V} (h : Linked A k x y) : piece A k x = piece A k y := by
  ext z
  exact ⟨fun e ↦ .trans _ _ _ (.symm _ _ h) e, fun e ↦ .trans _ _ _ h e⟩

private def mark (A : Data V) (k : V → ℕ) (n : ℕ) (p : A.Space) : Set V × Option A.Edge :=
  ({z | ∃ x, p ∈ A.star x (k x) ∧ Linked A k x z},
    match p with
    | .vertex _ => none
    | .edge e => if e.level < n then some e else none)

private theorem mark_star {n : ℕ} {x : V} {p : A.Space} (h : p ∈ A.star x (max (k x) n)) :
    mark A k n p = (piece A k x, none) := by
  apply Prod.ext
  · have hx := star_anti (le_max_left _ _) h
    ext z
    refine ⟨fun ⟨y,hy,he⟩ ↦ ?_,fun e ↦ ⟨_,hx,e⟩⟩
    exact Relation.EqvGen.trans _ _ _ (.rel x y ⟨p,hx,hy⟩) he
  cases p with
  | vertex => rfl
  | edge e =>
    have hl := Edge.le_level (edge_mem_star.mp h)
    exact ite_eq_right (not_lt.mpr ((le_max_right _ _).trans hl))

private theorem mark_vertex (k : V → ℕ) (n : ℕ) (x : V) :
    mark A k n (vertex x) = (piece A k x, none) := mark_star (vertex_mem_star.mpr rfl)

/-- The component test is sufficient even without normality. -/
public theorem submetric_of_resolves (h : Resolves A) : SubmetrizableSpace A.Space := by
  obtain ⟨k,hk⟩ := h
  let L := Set V × Option A.Edge
  let : TopologicalSpace L := ⊥
  let : DiscreteTopology L := ⟨rfl⟩
  let f (p : A.Space) (n : ℕ) : L := mark A (k n) n p
  refine SubmetrizableSpace.of_injection (f := f) (continuous_pi fun n ↦ ?_) ?_
  · apply continuous_def.mpr
    intro S _
    refine Data.isOpen_iff.mpr fun x hx ↦ ⟨max (k n x) n,fun p hp ↦ ?_⟩
    have eq : f p n = f (vertex x) n := (mark_star hp).trans (mark_vertex _ _ _).symm
    change f p n ∈ S
    rw [eq]
    exact hx
  rintro (x|e) (y|d) he
  · refine congrArg vertex (hk x y fun n ↦ ?_)
    have eq := congrFun he n
    change mark _ _ _ _ = mark _ _ _ _ at eq
    rw [mark_vertex,mark_vertex] at eq
    have h : y ∈ piece A (k n) y := Relation.EqvGen.refl _
    rw [← (Prod.mk.inj eq).1] at h
    exact h
  · have h := congrArg Prod.snd (congrFun he (d.level + 1))
    simp [f, mark] at h
  · have h := congrArg Prod.snd (congrFun he (e.level + 1))
    simp [f, mark] at h
  have h := congrArg Prod.snd (congrFun he (max e.level d.level + 1))
  have h₁ : e.level < max e.level d.level + 1 := Nat.lt_succ_of_le (le_max_left _ _)
  have h₂ : d.level < max e.level d.level + 1 := Nat.lt_succ_of_le (le_max_right _ _)
  simp only [f, mark, ite_eq_left h₁, ite_eq_left h₂, Option.some.injEq] at h
  exact congrArg edge h

/-- Exact criterion for the existence of a coarser metric on a normal Moore graph space. -/
public theorem submetric_iff_resolves [NormalSpace A.Space] :
    SubmetrizableSpace A.Space ↔ Resolves A :=
  ⟨fun _ ↦ resolves_of_submetric,submetric_of_resolves⟩

/-- Every normal graph space on at most continuum many vertices is submetrizable. -/
public theorem submetric_of_small [NormalSpace A.Space] (h : #V ≤ 𝔠) :
    SubmetrizableSpace A.Space := by
  classical
  obtain ⟨e⟩ := h.trans_eq Cardinal.mk_set_nat.symm
  choose k hk using fun n ↦ cut (A := A) {x | n ∈ e x}
  refine submetric_of_resolves ⟨k,fun x y he ↦ e.injective (Set.ext fun n ↦ ?_)⟩
  have h' := linked_eq (f := fun x ↦ (n ∈ e x)) (fun a b h ↦ propext (hk n a b h)) (he n)
  exact Iff.of_eq h'

private theorem large_piece {k : ℕ → V → ℕ}
    (h : ∀ x y, (∀ n, Linked A (k n) x y) → x = y)
    {T : Set V} (ht : 𝔠 < #T) : ∃ n, 𝔠 < #(piece A (k n) '' T) := by
  by_contra! hn
  let e (n) : (piece A (k n) '' T) ↪ Set ℕ :=
    Classical.choice ((hn n).trans_eq Cardinal.mk_set_nat.symm)
  let f (x : T) (n : ℕ) := e n ⟨piece A (k n) x.val,mem_image_of_mem _ x.property⟩
  have hi : Function.Injective f := by
    intro x y he
    refine Subtype.ext (h _ _ fun n ↦ ?_)
    have eq : piece A (k n) x.val = piece A (k n) y.val :=
      congrArg Subtype.val ((e n).injective (congrFun he n))
    have hy : y.val ∈ piece A (k n) y.val := Relation.EqvGen.refl _
    rw [← eq] at hy
    exact hy
  have le := mk_le_of_injective hi
  rw [mk_arrow,lift_id,lift_id,mk_nat,mk_set_nat,continuum_power_aleph0] at le
  exact ht.not_ge le

private theorem many {I : Type} [Uncountable I] (n : I → ℕ) :
    ∃ m, ¬ {i | n i = m}.Countable := by
  by_contra! h
  have eq : (⋃ m, {i | n i = m}) = Set.univ := by ext; simp
  have := countable_iUnion h
  rw [eq] at this
  exact not_countable (countable_univ_iff.mp this)

/-- A coarser metric gives a single separated set meeting uncountably many large sets
in more than continuum many vertices each. -/
public theorem simultaneous [NormalSpace A.Space] [SubmetrizableSpace A.Space]
    {I : Type} [Uncountable I] (hi : #I ≤ 𝔠) (T : I → Set V) (ht : ∀ i, 𝔠 < #(T i)) :
    ∃ S, A.Separated S ∧ ¬ {i | 𝔠 < #(T i ∩ S : Set V)}.Countable := by
  obtain ⟨k,hk⟩ := resolves_of_submetric (A := A)
  choose n hn using fun i ↦ large_piece hk (ht i)
  obtain ⟨m,hm⟩ := many n
  let J := {i | n i = m}
  let B := (Order.succ continuum.{0}).ord.ToType
  have hb : #B = Order.succ 𝔠 := by simp [B]
  have hp : #(J × B) ≤ Order.succ 𝔠 := by
    have hj : #J ≤ Order.succ 𝔠 := (mk_subtype_le _).trans (hi.trans (Order.le_succ _))
    rw [mk_prod,hb,lift_id,lift_id]
    exact (mul_le_mul_left hj _).trans_eq (mul_eq_self
      (aleph0_le_continuum.trans (Order.le_succ _)))
  let P := piece A (k m)
  have hA (z : J × B) : 𝔠 < #(P '' T z.1.val) := by
    have e := hn z.1.val
    rw [show n z.1.val = m from z.1.property] at e
    exact e
  obtain ⟨d,hd,hm'⟩ := FirstCountableCwh.exists_injective_mem_of_levels
    (fun _ : J × B ↦ 𝔠) (fun z ↦ P '' T z.1.val) (fun _ ↦ aleph0_le_continuum)
    hA (by intro; simp) (by
      intro ν
      by_cases h : 𝔠 = ν
      · subst ν
        exact (mk_subtype_le _).trans hp
      simp [h])
  choose v hv he using hm'
  have inj {x y} (e : P (v x) = P (v y)) : x = y :=
    hd ((he x).symm.trans (e.trans (he y)))
  refine ⟨range v,⟨k m,fun e hx hy ↦ ?_⟩,fun h ↦ hm (h.mono ?_)⟩
  · by_contra! bad
    have eq : P e.left = P e.right := piece_eq (.rel _ _
      ⟨edge e,edge_mem_star.mpr (.inl ⟨rfl,bad.1⟩),edge_mem_star.mpr (.inr ⟨rfl,bad.2⟩)⟩)
    obtain ⟨x,hx⟩ := hx
    obtain ⟨y,hy⟩ := hy
    rw [← hx,← hy] at eq
    exact e.ne (hx.symm.trans ((congrArg v (inj eq)).trans hy))
  intro i hi
  let f (b : B) : (T i ∩ range v : Set V) :=
    ⟨v (⟨i,hi⟩,b),hv (⟨i,hi⟩,b),mem_range_self _⟩
  have hf : Function.Injective f :=
    fun b c e ↦ congrArg Prod.snd (inj (congrArg P (congrArg Subtype.val e)))
  exact (Order.lt_succ _).trans_le (hb.symm.le.trans (mk_le_of_injective hf))

/-- At the second uncountable cardinal with no separated set of that size,
the continuum hypothesis characterizes failure of submetrizability. -/
public theorem submetric_iff_not_ch [NormalSpace A.Space] (size : #V = aleph 2)
    (small : ∀ S, A.Separated S → #S ≤ ℵ₁) :
    SubmetrizableSpace A.Space ↔ continuum.{0} ≠ ℵ₁ := by
  have hs : Order.succ ℵ₁ = aleph.{0} 2 := by rw [succ_aleph, one_add_one_eq_two]
  constructor
  · intro sub ch
    have hv : 𝔠 < #(Set.univ : Set V) := by
      rw [Cardinal.mk_univ,size,← hs,ch]
      exact Order.lt_succ _
    have : Uncountable (Set ℕ) :=
      aleph0_lt_mk_iff.mp (Cardinal.mk_set_nat.symm ▸ aleph0_lt_continuum)
    obtain ⟨S,hS,hn⟩ := simultaneous (A := A) Cardinal.mk_set_nat.le (fun _ ↦ _) (fun _ ↦ hv)
    apply hn
    have he : #S ≤ 𝔠 := (small S hS).trans_eq ch.symm
    simp [not_lt.mpr he]
  intro nch
  apply submetric_of_small
  rw [size,← hs,Order.succ_le_iff]
  exact lt_of_le_of_ne aleph_one_le_continuum (Ne.symm nch)

/-- It suffices to find a closed discrete subspace in a first-countable normal space
in which disjoint open expansions simultaneously cover large parts of only countably
many members of a given family. -/
public theorem disproved_of_expansions {X : Type} [TopologicalSpace X] [T4Space X]
    [FirstCountableTopology X] {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D)
    {I : Type} [Uncountable I] (hi : #I ≤ 𝔠) (T : I → Set D) (ht : ∀ i, 𝔠 < #(T i))
    (bad : ∀ S : Set D, Expands (Subtype.val '' S) →
      {i | 𝔠 < #(T i ∩ S : Set D)}.Countable) :
    ¬ SetTheoreticFlagship.ReedNormalMooreSubmetrizable := by
  intro h
  obtain ⟨B⟩ := LocalBases.exists_of_regular hc hd
  have := B.normal hc hd
  have := h _ (CompactTraceAdapter.moore B.record.moore) inferInstance
  obtain ⟨S,hS,hc⟩ := simultaneous (A := B.record) hi T ht
  exact hc (bad S ((B.separated_iff S).mp hS))

/-! ## Matrices without separating component partitions -/

noncomputable section

open Forcing Forcing.TransitiveModel
private abbrev Z := ZFSet.{0}

local notation "Ω" => (ZFSet.omega : Z)
local notation "P₂" => ZFSet.pair
local notation "×ₛ" => ZFSet.prod

private def TableIn (M : Set Z) [TransitiveModel M] : Prop :=
  ∃ L ∈ funsIn M (×ₛ (aleph2In M) (aleph2In M)) Ω,
    (∀ f ∈ funsIn M (aleph2In M) Ω, ∃ k ∈ funsIn M (aleph2In M) Ω,
      ∀ x ∈ aleph2In M, ∀ y ∈ aleph2In M, x ≠ y →
        apply k x ∈ apply L (P₂ x y) → apply k y ∈ apply L (P₂ x y) →
          apply f x = apply f y) ∧
    ¬ ∃ k ∈ funsIn M (×ₛ (aleph2In M) Ω) Ω,
      ∃ g ∈ funsIn M (×ₛ (aleph2In M) Ω) (aleph2In M),
        (∀ x ∈ aleph2In M, ∀ y ∈ aleph2In M,
          (∀ i ∈ Ω, apply g (P₂ x i) = apply g (P₂ y i)) → x = y) ∧
        ∀ x ∈ aleph2In M, ∀ y ∈ aleph2In M, ∀ i ∈ Ω,
          apply k (P₂ x i) ∈ apply L (P₂ x y) → apply k (P₂ y i) ∈ apply L (P₂ x y) →
            apply g (P₂ x i) = apply g (P₂ y i)

private theorem sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ (M : Set Z) [TransitiveModel M]
      (ρ : ℕ → Z), (∀ i, ρ i ∈ M) → (Realize M φ ρ ↔ TableIn M) := by
  unfold TableIn
  zf_sentence

/-- A level matrix separating every countable coloring, with no countable
family of separated colorings distinguishing every pair of vertices. -/
public def Hypothesis := TableIn Set.univ

private def graph (l : V × V → ℕ) : Data V where
  pairs x y := {p | x ≠ y ∧ 0 < l (x,y) ∧ p = (l (x,y),l (x,y))}
  finite x y := (finite_singleton _).subset (fun _ h ↦ h.2.2)
  no_loops x := by simp

private theorem normal {l : V × V → ℕ}
    (sep : ∀ f : V → ℕ, ∃ k : V → ℕ, ∀ x y, x ≠ y →
      k x < l (x,y) → k y < l (x,y) → f x = f y) : NormalSpace (graph l).Space := by
  classical
  refine (graph l).normal_iff.mpr fun S T hd ↦ ?_
  let f (x) := if x ∈ S then 0 else 1
  obtain ⟨k,hk⟩ := sep f
  refine ⟨fun x ↦ k x + 1,fun x ↦ k x + 1,fun x hx y hy ↦ disjoint_left.mpr ?_⟩
  have ne := disjoint_left.mp hd hx
  have hne : x ≠ y := fun e ↦ ne (e.symm ▸ hy)
  have e : f x ≠ f y := by simp [f,hx,disjoint_right.mp hd hy]
  rintro (z|d) hp hq
  · exact hne ((vertex_mem_star.mp hp).symm.trans (vertex_mem_star.mp hq))
  have hd' : (d.l,d.r) = (l (d.left,d.right),l (d.left,d.right)) := d.ok.2.2
  obtain ⟨a,b⟩ := Prod.mk.inj hd'
  rcases Edge.ends hne (edge_mem_star.mp hp) (edge_mem_star.mp hq) with
    ⟨rfl,rfl,ha,hb⟩ | ⟨rfl,rfl,ha,hb⟩
  · exact e (hk _ _ hne (ha.trans_eq a) (hb.trans_eq b))
  exact e (hk _ _ hne.symm (ha.trans_eq a) (hb.trans_eq b)).symm

private theorem representatives {l : V × V → ℕ} (h : Resolves (graph l)) :
    ∃ k : V × ℕ → ℕ, ∃ g : V × ℕ → V,
      (∀ x y, (∀ i, g (x,i) = g (y,i)) → x = y) ∧
      ∀ x y i, k (x,i) < l (x,y) → k (y,i) < l (x,y) → g (x,i) = g (y,i) := by
  obtain ⟨k,hk⟩ := h
  let P (i) := piece (graph l) (k i)
  have ne (x) (i) : (P i x).Nonempty := ⟨x,Relation.EqvGen.refl _⟩
  let g (a : V × ℕ) := Classical.choose (ne a.1 a.2)
  refine ⟨fun a ↦ k a.2 a.1,g,fun x y h ↦ hk _ _ fun i ↦ ?_,fun x y i hx hy ↦ ?_⟩
  · have a : Linked (graph l) (k i) x (g (x,i)) := Classical.choose_spec (ne x i)
    rw [h i] at a
    exact .trans _ _ _ a (.symm _ _ (Classical.choose_spec (ne y i)))
  by_cases e : x = y
  · rw [e]
  let d : (graph l).Edge := ⟨x,y,l (x,y),l (x,y),e,Nat.zero_lt_of_lt hx,rfl⟩
  have eq : P i x = P i y := piece_eq (.rel _ _ ⟨edge d,
    edge_mem_star.mpr (.inl ⟨rfl,hx.le⟩),edge_mem_star.mpr (.inr ⟨rfl,hy.le⟩)⟩)
  have pick (S T : Set V) (hs : S.Nonempty) (ht : T.Nonempty) (e : S = T) :
      Classical.choose hs = Classical.choose ht := by subst T; rfl
  exact pick _ _ _ _ eq

/-- The matrix supplies a normal Moore space with no coarser metric. -/
public theorem disproved (h : Hypothesis) :
    ¬ SetTheoreticFlagship.ReedNormalMooreSubmetrizable := by
  intro reed
  obtain ⟨L,hL,sep,high⟩ := h
  obtain ⟨V,⟨v⟩⟩ := UniverseCode.exists_type (aleph2In Set.univ)
  obtain ⟨l,rfl⟩ := (((v.pairs v).maps UniverseCode.nat).mem_iff L).mp hL
  have e (x y) : apply ((v.pairs v).maps UniverseCode.nat |>.enc l)
      (P₂ (v.enc x) (v.enc y)) = zfNat (l (x,y)) :=
    (v.pairs v).apply_graph UniverseCode.nat l (x,y)
  have norm : NormalSpace (graph l).Space := by
    apply normal
    intro f
    obtain ⟨k,hk,hs⟩ := sep _ ((v.maps UniverseCode.nat).mem f)
    obtain ⟨k,rfl⟩ := ((v.maps UniverseCode.nat).mem_iff k).mp hk
    refine ⟨k,fun x y ne hx hy ↦ UniverseCode.nat.inj ?_⟩
    have h := hs _ (v.mem x) _ (v.mem y) (v.inj.ne ne)
    change apply (v.graph UniverseCode.nat k) _ ∈ _ →
      apply (v.graph UniverseCode.nat k) _ ∈ _ →
      apply (v.graph UniverseCode.nat f) _ = apply (v.graph UniverseCode.nat f) _ at h
    rw [e,v.apply_graph,v.apply_graph,v.apply_graph,v.apply_graph] at h
    exact h (zfNat_mem_iff.mpr hx) (zfNat_mem_iff.mpr hy)
  have := reed _ (CompactTraceAdapter.moore (graph l).moore) norm
  obtain ⟨k,g,hi,hg⟩ := representatives (resolves_of_submetric (A := graph l))
  let a := v.pairs UniverseCode.nat
  have ek (x i) : apply ((a.maps UniverseCode.nat).enc k)
      (P₂ (v.enc x) (zfNat i)) = zfNat (k (x,i)) :=
    a.apply_graph UniverseCode.nat k (x,i)
  have eg (x i) : apply ((a.maps v).enc g)
      (P₂ (v.enc x) (zfNat i)) = v.enc (g (x,i)) :=
    a.apply_graph v g (x,i)
  apply high
  refine ⟨_,(a.maps UniverseCode.nat).mem k,_,(a.maps v).mem g,?_,?_⟩
  · intro x hx y hy h
    obtain ⟨x,rfl⟩ := (v.mem_iff x).mp hx
    obtain ⟨y,rfl⟩ := (v.mem_iff y).mp hy
    refine congrArg v.enc (hi x y fun i ↦ v.inj ?_)
    have h' := h _ (zfNat_mem_omega i)
    rw [eg,eg] at h'
    exact h'
  intro x hx y hy i hi
  obtain ⟨x,rfl⟩ := (v.mem_iff x).mp hx
  obtain ⟨y,rfl⟩ := (v.mem_iff y).mp hy
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi
  rw [ek,ek,e,eg,eg,zfNat_mem_iff,zfNat_mem_iff]
  exact fun hx hy ↦ congrArg v.enc (hg _ _ _ hx hy)

/-! ## Countable conditions

A condition assigns levels to all ordered pairs of its vertices, and cutoffs
to all pairs consisting of one of its tags and one of its vertices. Tags
will be tables of antichains for names of colorings. For a tag to be active
on an edge the condition must extend witnesses for a common color.

The order puts an extra restriction on a new vertex. Its levels toward old
vertices must be bounded. Further extensions cannot change any of those
levels, so the requirement survives the union of a countable chain.
-/

namespace Ground

open FarRelationRows (fst snd fst_mem snd_mem definable_fst definable_snd)

variable {M : Set Z} [TransitiveModel M] {p q r u v t x y z a b c n k S T L B : Z}

private abbrev W (M : Set Z) [TransitiveModel M] := aleph2In M

private abbrev H (M : Set Z) [TransitiveModel M] := heredCardLtIn M (aleph3In M)

private theorem hm : H M ∈ M := heredCardLtIn_mem aleph3In_mem

private theorem reg : IsRegularCardinalIn M (aleph3In M) :=
  (isRegularCardinalIn_cardSuccIn aleph2In_mem isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2)).1

private theorem hw : Ω ∈ aleph3In M := alephNatIn_mem_of_lt (m := 0) (n := 3) (by decide)

private theorem hp (ha : a ∈ H M) (hb : b ∈ H M) : P₂ a b ∈ H M :=
  pair_mem_heredCardLtIn aleph3In_mem reg hw ha hb

private theorem hs (ha : a ∈ M) (h : a ⊆ H M) (hi : HasInjectionIn M a (aleph2In M)) :
    a ∈ H M := mem_heredCardLtIn_of_subset aleph3In_mem reg hw ha h
      ⟨_, alephNatIn_mem_succ 2, hi⟩

private theorem hc (ha : a ∈ M) (h : a ⊆ H M) (hi : IsCountableIn M a) : a ∈ H M :=
  hs ha h (hasInjectionIn_trans ha omega_mem aleph2In_mem hi
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2)))

private theorem hn (h : n ∈ Ω) : n ∈ H M :=
  ordinal_mem_heredCardLtIn aleph3In_mem isCardinalIn_aleph3In (omega_subset_alephNatIn 3 h)

private theorem hv (h : x ∈ aleph2In M) : x ∈ H M :=
  ordinal_mem_heredCardLtIn aleph3In_mem isCardinalIn_aleph3In
    (isOrdinal_aleph3In.isTransitive _ (alephNatIn_mem_succ 2) h)

private def box (u t d k : Z) := P₂ (P₂ u t) (P₂ d k)
private def verts (p : Z) := fst (fst p)
private def tags (p : Z) := snd (fst p)
private def levels (p : Z) := fst (snd p)
private def cuts (p : Z) := snd (snd p)
private def lev (p x y : Z) := apply (levels p) (P₂ x y)
private def cut (p t x : Z) := apply (cuts p) (P₂ t x)

@[simp] private theorem verts_box : verts (box u t x k) = u := by simp [verts,box]
@[simp] private theorem tags_box : tags (box u t x k) = t := by simp [tags,box]
@[simp] private theorem levels_box : levels (box u t x k) = x := by simp [levels,box]
@[simp] private theorem cuts_box : cuts (box u t x k) = k := by simp [cuts,box]
@[simp] private theorem lev_box : lev (box u t x k) a b = apply x (P₂ a b) := by simp [lev]
@[simp] private theorem cut_box : cut (box u t x k) a b = apply k (P₂ a b) := by simp [cut]

private def Bounded (p x S : Z) := ∃ n ∈ Ω, ∀ y ∈ S, lev p x y ∈ n ∧ lev p y x ∈ n

private def Ext (p q : Z) :=
  verts q ⊆ verts p ∧ tags q ⊆ tags p ∧
  (∀ x ∈ verts q, ∀ y ∈ verts q, lev p x y = lev q x y) ∧
  (∀ t ∈ tags q, ∀ x ∈ verts q, cut p t x = cut q t x) ∧
  ∀ x ∈ verts p, x ∉ verts q → Bounded p x (verts q)

private theorem Ext.refl (p : Z) : Ext p p :=
  ⟨fun _ h ↦ h,fun _ h ↦ h,fun _ _ _ _ ↦ rfl,fun _ _ _ _ ↦ rfl,fun _ h e ↦ (e h).elim⟩

private theorem Ext.trans (f : Ext p q) (g : Ext q r) : Ext p r := by
  refine ⟨fun _ h ↦ f.1 (g.1 h),fun _ h ↦ f.2.1 (g.2.1 h),
    fun x hx y hy ↦ (f.2.2.1 x (g.1 hx) y (g.1 hy)).trans (g.2.2.1 x hx y hy),
    fun t ht x hx ↦ (f.2.2.2.1 t (g.2.1 ht) x (g.1 hx)).trans (g.2.2.2.1 t ht x hx),?_⟩
  intro x hx h
  by_cases e : x ∈ verts q
  · obtain ⟨m,hm,hxy⟩ := g.2.2.2.2 _ e h
    refine ⟨m,hm,fun y hy ↦ ?_⟩
    rw [f.2.2.1 _ e _ (g.1 hy),f.2.2.1 _ (g.1 hy) _ e]
    exact hxy _ hy
  obtain ⟨m,hm,hxy⟩ := f.2.2.2.2 _ hx e
  exact ⟨m,hm,fun _ hy ↦ hxy _ (g.1 hy)⟩

private theorem ext_def : Definable2 M Ext := by
  unfold Ext Bounded lev cut levels cuts verts tags
  zfdef [definable_fst (V := M),definable_snd (V := M)] <;>
    first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

private def Says (p t x c : Z) := ∃ r ∈ apply t (P₂ x c), Ext p r

private theorem Says.mono (h : Says p t x c) (f : Ext q p) : Says q t x c :=
  h.imp fun _ e ↦ ⟨e.1,f.trans e.2⟩

private def Ok (L x y n : Z) := n = ∅ ∨ (x ∈ y ∧ apply L (P₂ y n) ∈ x)

private def Raw (M : Set Z) [TransitiveModel M] (L B p : Z) :=
  verts p ∈ cntSubsetsIn M (W M) ∧ tags p ∈ cntSubsetsIn M (H M) ∧ tags p ⊆ B ∧
  ZFSet.IsFunc (×ₛ (verts p) (verts p)) Ω (levels p) ∧
  ZFSet.IsFunc (×ₛ (tags p) (verts p)) Ω (cuts p) ∧
  (∀ x ∈ verts p, ∀ y ∈ verts p, Ok L x y (lev p x y)) ∧
  ∀ t ∈ tags p, ∀ x ∈ verts p, ∀ y ∈ verts p, cut p t x ∈ lev p x y →
    cut p t y ∈ lev p x y → ∃ c ∈ Ω, Says p t x c ∧ Says p t y c

private def conditions (M : Set Z) [TransitiveModel M] (L B : Z) :=
  ZFSet.sep (Raw M L B) (H M)

private theorem raw_def (hL : L ∈ M) :
    Definable2 M (Raw M L) := by
  have hw := cntSubsetsIn_mem (aleph2In_mem (M := M))
  have hh := cntSubsetsIn_mem (hm (M := M))
  unfold Raw Ok Says lev cut verts tags levels cuts W
  zfdef [ext_def (M := M),definable_fst (V := M),definable_snd (V := M)] <;>
    first | exact fun _ ↦ fst_mem (V := M) | exact fun _ ↦ snd_mem (V := M)

private structure Scope (M : Set Z) where
  L : Z
  B : Z
  lm : L ∈ M
  bm : B ∈ M

variable {D : Scope M}

private def Legal (D : Scope M) (p : Z) := p ∈ conditions M D.L D.B

private theorem conditions_mem (D : Scope M) : conditions M D.L D.B ∈ M :=
  by
    refine sep_mem_of_definable ?_ hm
    exact (raw_def D.lm).spec D.bm

private theorem Legal.raw (h : Legal D p) : Raw M D.L D.B p := (ZFSet.mem_sep.mp h).2
private theorem Legal.inH (h : Legal D p) : p ∈ H M := (ZFSet.mem_sep.mp h).1
private theorem Legal.mem (h : Legal D p) : p ∈ M := trans hm h.inH

private theorem Legal.vertices (h : Legal D p) :
    verts p ∈ M ∧ verts p ⊆ W M ∧ IsCountableIn M (verts p) :=
  (mem_cntSubsetsIn aleph2In_mem).mp h.raw.1

private theorem Legal.rows (h : Legal D p) :
    tags p ∈ M ∧ tags p ⊆ H M ∧ IsCountableIn M (tags p) :=
  (mem_cntSubsetsIn hm).mp h.raw.2.1

private theorem Legal.sub (h : Legal D p) : tags p ⊆ D.B := h.raw.2.2.1

private theorem Legal.vsub (h : Legal D p) : verts p ⊆ W M := h.vertices.2.1

private theorem Legal.f (h : Legal D p) : ZFSet.IsFunc (×ₛ (verts p) (verts p)) Ω (levels p) :=
  h.raw.2.2.2.1

private theorem Legal.g (h : Legal D p) : ZFSet.IsFunc (×ₛ (tags p) (verts p)) Ω (cuts p) :=
  h.raw.2.2.2.2.1

private theorem Legal.lnat (h : Legal D p) (hx : x ∈ verts p) (hy : y ∈ verts p) :
    lev p x y ∈ Ω := apply_mem_codomain h.f (ZFSet.pair_mem_prod.mpr ⟨hx,hy⟩)

private theorem Legal.knat (h : Legal D p) (ht : t ∈ tags p) (hx : x ∈ verts p) :
    cut p t x ∈ Ω := apply_mem_codomain h.g (ZFSet.pair_mem_prod.mpr ⟨ht,hx⟩)

private theorem Legal.ok (h : Legal D p) (hx : x ∈ verts p) (hy : y ∈ verts p) :
    Ok D.L x y (lev p x y) := h.raw.2.2.2.2.2.1 _ hx _ hy

private theorem Legal.matching (h : Legal D p) (ht : t ∈ tags p)
    (hx : x ∈ verts p) (hy : y ∈ verts p)
    (a : cut p t x ∈ lev p x y) (b : cut p t y ∈ lev p x y) :
    ∃ c ∈ Ω, Says p t x c ∧ Says p t y c := h.raw.2.2.2.2.2.2 _ ht _ hx _ hy a b

private theorem array_inH (hu : u ∈ M) (hv : v ∈ M) (hf : p ∈ M)
    (cu : IsCountableIn M u) (cv : IsCountableIn M v) (su : u ⊆ H M) (sv : v ⊆ H M)
    (f : ZFSet.IsFunc (×ₛ u v) Ω p) : p ∈ H M := by
  refine hc hf ?_ (isCountableIn_of_subset hf (prod_mem (prod_mem hu hv) omega_mem) f.1
    (isCountableIn_prod (prod_mem hu hv) omega_mem (isCountableIn_prod hu hv cu cv)
      (hasInjectionIn_refl omega_mem)))
  intro a ha
  obtain ⟨b,hb,c,hc,rfl⟩ := ZFSet.mem_prod.mp (f.1 ha)
  obtain ⟨x,hx,y,hy,rfl⟩ := ZFSet.mem_prod.mp hb
  exact hp (hp (su hx) (sv hy)) (hn hc)

private theorem legal_of_raw (h : Raw M D.L D.B (box u t x y)) (hx : x ∈ M) (hy : y ∈ M) :
    Legal D (box u t x y) := by
  refine ZFSet.mem_sep.mpr ⟨?_,h⟩
  simp only [Raw,verts_box,tags_box,levels_box,cuts_box] at h
  obtain ⟨hu,su,cu⟩ := (mem_cntSubsetsIn aleph2In_mem).mp h.1
  obtain ⟨ht,st,ct⟩ := (mem_cntSubsetsIn hm).mp h.2.1
  have sv : u ⊆ H M := fun _ e ↦ hv (su e)
  exact hp (hp (hc hu sv cu) (hc ht st ct))
    (hp (array_inH hu hu hx cu cu sv sv h.2.2.2.1)
      (array_inH ht hu hy ct cu st sv h.2.2.2.2.1))

private def nil := box ∅ ∅ ∅ ∅

private theorem legal_nil (D : Scope M) : Legal D nil := by
  refine legal_of_raw ?_ (empty_mem _) (empty_mem _)
  simp only [Raw,verts_box,tags_box,levels_box,cuts_box]
  refine ⟨(mem_cntSubsetsIn aleph2In_mem).mpr ⟨empty_mem _,ZFSet.empty_subset _,
    isCountableIn_empty⟩,(mem_cntSubsetsIn hm).mpr ⟨empty_mem _,ZFSet.empty_subset _,
    isCountableIn_empty⟩,ZFSet.empty_subset _,?_,?_,?_,?_⟩ <;> simp [ZFSet.IsFunc]

private def poset (D : Scope M) : ForcingPoset M where
  P := conditions M D.L D.B
  le := ZFSet.pairSep Ext (conditions M D.L D.B) (conditions M D.L D.B)
  one := nil
  P_mem := conditions_mem D
  le_mem := pairSep_mem ext_def (conditions_mem D) (conditions_mem D)
  one_mem := (legal_nil D).mem
  one_mem_P := legal_nil D
  le_subset z hz := by
    obtain ⟨a,ha,b,hb,rfl,-⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha,hb⟩
  le_refl p hp := pair_mem_pairSep.mpr ⟨hp,hp,Ext.refl _⟩
  le_trans p q r h h' := by
    obtain ⟨hp,-,h₁⟩ := pair_mem_pairSep.mp h
    obtain ⟨-,hr,h₂⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp,hr,h₁.trans h₂⟩
  le_one p hp := by
    refine pair_mem_pairSep.mpr ⟨hp,legal_nil D,?_⟩
    have ex : ∃ n, n ∈ Ω := ⟨_,ZFSet.omega_zero⟩
    simp [Ext,nil,Bounded,ex]

private theorem le : (poset D).Le p q ↔ Legal D p ∧ Legal D q ∧ Ext p q := pair_mem_pairSep

end Ground

end

end TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry

/-! ## Amalgamating matrices

For a tag on just one side we need new cutoffs at vertices on the other.
At such a vertex we must beat all its levels to common vertices. It is
enough also to beat the levels to the finitely many earlier vertices in
an enumeration of the other side, and the level of the proposed bridge.
Thus the only new edge requiring color agreement is the bridge itself,
and only the common tags matter there.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry.Ground

open Forcing Forcing.TransitiveModel
open FarRelationRows (fst snd fst_mem snd_mem definable_fst definable_snd)

local notation "Ω" => (ZFSet.omega : Z)
local notation "P₂" => ZFSet.pair
local notation "×ₛ" => ZFSet.prod

variable {M : Set Z} [TransitiveModel M] {D : Scope M}
variable {p q r u v t x y z a b c n k S T L B e d : Z}

private structure Agree (p q : Z) : Prop where
  levEq : ∀ x ∈ verts p, x ∈ verts q → ∀ y ∈ verts p, y ∈ verts q → lev p x y = lev q x y
  cutEq : ∀ t ∈ tags p, t ∈ tags q → ∀ x ∈ verts p, x ∈ verts q → cut p t x = cut q t x
  left : ∀ x ∈ verts p, x ∉ verts q → Bounded p x (verts p ∩ verts q)
  right : ∀ x ∈ verts q, x ∉ verts p → Bounded q x (verts q ∩ verts p)

private theorem Agree.symm (h : Agree p q) : Agree q p :=
  ⟨fun _ a b _ c d ↦ (h.levEq _ b a _ d c).symm,
   fun _ a b _ c d ↦ (h.cutEq _ b a _ d c).symm,h.right,h.left⟩

private def Bridge (p q L a b n : Z) := n = ∅ ∨
  (a ∈ verts p ∧ a ∉ verts q ∧ b ∈ verts q ∧ b ∉ verts p ∧ Ok L a b n ∧
    ∀ t ∈ tags p, t ∈ tags q → ∃ c ∈ Ω, Says p t a c ∧ Says q t b c)

private def both (p q : Z) := verts p ∪ verts q
private def rows (p q : Z) := tags p ∪ tags q

private def Early (q e x y : Z) := y ∈ verts q ∨ apply e y ∈ apply e x

private def Large (p q e x n k : Z) :=
  n ∈ k ∧ ∀ y ∈ verts p, Early q e x y → lev p x y ∈ k ∧ lev p y x ∈ k

private theorem large (h : Legal D p) (ha : Agree p q) (he : IsInjection (both p q) Ω e)
    (hx : x ∈ verts p) (nx : x ∉ verts q) (hn : n ∈ Ω) :
    ∃ k ∈ Ω, Large p q e x n k := by
  obtain ⟨m,hm,hb⟩ := ha.left _ hx nx
  let Y := {y | y ∈ verts p ∧ apply e y ∈ apply e x}
  have sub {y} (hy : y ∈ verts p) : y ∈ both p q := ZFSet.mem_union.mpr (.inl hy)
  have fin : Y.Finite :=
    Set.Finite.of_injOn (f := fun y ↦ apply e y) (fun _ h ↦ h.2)
      (fun _ h _ k eq ↦ he.apply_inj (sub h.1) (sub k.1) eq)
      (PropertyDCohen.finite_integer (apply_mem_codomain he.1 (sub hx)))
  have f := ((fin.image (fun y ↦ lev p x y)).union
    (fin.image (fun y ↦ lev p y x))).insert m |>.insert n
  obtain ⟨j,hj⟩ := SubOstaszewski.exists_nat_bound f (by
    rintro z (rfl|rfl|⟨y,hy,rfl⟩|⟨y,hy,rfl⟩)
    · exact hn
    · exact hm
    · exact h.lnat hx hy.1
    exact h.lnat hy.1 hx)
  refine ⟨_,zfNat_mem_omega j,hj _ (Set.mem_insert _ _),fun y hy ey ↦ ?_⟩
  rcases ey with hy'|hy'
  · have b := hb y (ZFSet.mem_inter.mpr ⟨hy,hy'⟩)
    have l := (isOrdinal_omega.mem (zfNat_mem_omega j)).isTransitive m
      (hj _ (.inr (.inl rfl)))
    exact ⟨l b.1,l b.2⟩
  exact ⟨hj _ (.inr (.inr (.inl ⟨y,⟨hy,hy'⟩,rfl⟩))),
    hj _ (.inr (.inr (.inr ⟨y,⟨hy,hy'⟩,rfl⟩)))⟩

private theorem array {A C : Z} {F : Z → Z → Z → Prop} (ha : A ∈ M) (hc : C ∈ M)
    (hd : Definable3 M F) (h : ∀ x ∈ A, ∀ y ∈ C, ∃ n ∈ Ω, F x y n) :
    ∃ f ∈ M, ZFSet.IsFunc (×ₛ A C) Ω f ∧ ∀ x ∈ A, ∀ y ∈ C, F x y (apply f (P₂ x y)) := by
  obtain ⟨f,hf,hff,hs⟩ := exists_selector_of_definable (prod_mem ha hc) omega_mem
    (P := fun z n ↦ ∀ x ∈ A, ∀ y ∈ C, z = P₂ x y → F x y n) (by zfdef [hd]) fun z hz ↦ by
      obtain ⟨x,hx,y,hy,rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨n,hn,hxy⟩ := h x hx y hy
      refine ⟨n,hn,fun a _ b _ e ↦ ?_⟩
      obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp e
      exact hxy
  exact ⟨f,hf,hff,fun x hx y hy ↦ hs _ (ZFSet.pair_mem_prod.mpr ⟨hx,hy⟩) _ hx _ hy rfl⟩

private def Keep (p q e n t x k : Z) :=
  (t ∈ tags p → x ∈ verts p → k = cut p t x) ∧
  (t ∉ tags p → x ∈ verts p → x ∉ verts q → Large p q e x n k)

private def KeepBoth (p q e n t x k : Z) := Keep p q e n t x k ∧ Keep q p e n t x k

private theorem exists_cuts (h : Legal D p) (g : Legal D q) (ha : Agree p q)
    (em : e ∈ M) (he : IsInjection (both p q) Ω e) (hn : n ∈ Ω) :
    ∃ k ∈ M, ZFSet.IsFunc (×ₛ (rows p q) (both p q)) Ω k ∧
      ∀ t ∈ rows p q, ∀ x ∈ both p q, KeepBoth p q e n t x (apply k (P₂ t x)) := by
  have pm := h.mem
  have qm := g.mem
  have nm := trans (omega_mem (M := M)) hn
  refine array (union_mem h.rows.1 g.rows.1) (union_mem h.vertices.1 g.vertices.1)
    (F := KeepBoth p q e n) ?_ ?_
  · unfold KeepBoth Keep Large Early lev cut levels cuts verts tags
    zfdef [definable_fst (V := M),definable_snd (V := M)] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  have eh : IsInjection (both q p) Ω e := by
    have h : both q p = both p q := by ext; simp [both,or_comm]
    rwa [h]
  intro t ht x hx
  rcases ZFSet.mem_union.mp hx with xp|xq
  · by_cases tp : t ∈ tags p
    · exact ⟨_,h.knat tp xp,⟨fun _ _ ↦ rfl,fun m ↦ (m tp).elim⟩,
        fun tq xq ↦ ha.cutEq _ tp tq _ xp xq,fun _ _ nx ↦ (nx xp).elim⟩
    have tq := (ZFSet.mem_union.mp ht).resolve_left tp
    by_cases xq : x ∈ verts q
    · exact ⟨_,g.knat tq xq,⟨fun m ↦ (tp m).elim,fun _ _ nx ↦ (nx xq).elim⟩,
        fun _ _ ↦ rfl,fun m ↦ (m tq).elim⟩
    obtain ⟨j,hj,r⟩ := large h ha he xp xq hn
    exact ⟨j,hj,⟨fun m ↦ (tp m).elim,fun _ _ _ ↦ r⟩,fun _ m ↦ (xq m).elim,fun m ↦ (m tq).elim⟩
  by_cases tq : t ∈ tags q
  · exact ⟨_,g.knat tq xq,⟨fun tp xp ↦ ha.symm.cutEq _ tq tp _ xq xp,
      fun _ _ nx ↦ (nx xq).elim⟩,fun _ _ ↦ rfl,fun m ↦ (m tq).elim⟩
  have tp := (ZFSet.mem_union.mp ht).resolve_right tq
  by_cases xp : x ∈ verts p
  · exact ⟨_,h.knat tp xp,⟨fun _ _ ↦ rfl,fun m ↦ (m tp).elim⟩,
      fun m ↦ (tq m).elim,fun _ _ nx ↦ (nx xp).elim⟩
  obtain ⟨j,hj,r⟩ := large g ha.symm eh xq xp hn
  exact ⟨j,hj,⟨fun _ m ↦ (xp m).elim,fun m ↦ (m tp).elim⟩,fun m ↦ (tq m).elim,fun _ _ _ ↦ r⟩

private def EdgeSpec (p q a b n x y l : Z) :=
  (x ∈ verts p → y ∈ verts p → l = lev p x y) ∧
  (x ∈ verts q → y ∈ verts q → l = lev q x y) ∧
  (n ≠ ∅ → x = a → y = b → l = n) ∧
  ((x ∈ verts p ∧ y ∈ verts p) ∨ (x ∈ verts q ∧ y ∈ verts q) ∨
    (n ≠ ∅ ∧ x = a ∧ y = b) ∨ l = ∅)

private theorem exists_levels (h : Legal D p) (g : Legal D q) (ha : Agree p q)
    (am : a ∈ M) (bm : b ∈ M) (hn : n ∈ Ω) (hb : Bridge p q D.L a b n) :
    ∃ d ∈ M, ZFSet.IsFunc (×ₛ (both p q) (both p q)) Ω d ∧
      ∀ x ∈ both p q, ∀ y ∈ both p q, EdgeSpec p q a b n x y (apply d (P₂ x y)) := by
  have pm := h.mem
  have qm := g.mem
  have nm := trans (omega_mem (M := M)) hn
  have um := union_mem h.vertices.1 g.vertices.1
  refine array um um (F := EdgeSpec p q a b n) ?_ ?_
  · unfold EdgeSpec lev levels verts
    zfdef [definable_fst (V := M),definable_snd (V := M)] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  intro x _ y _
  by_cases hp : x ∈ verts p ∧ y ∈ verts p
  · exact ⟨_,h.lnat hp.1 hp.2,fun _ _ ↦ rfl,fun a b ↦ ha.levEq _ hp.1 a _ hp.2 b,
      fun ne _ e ↦ ((hb.resolve_left ne).2.2.2.1 (e ▸ hp.2)).elim,.inl hp⟩
  by_cases hq : x ∈ verts q ∧ y ∈ verts q
  · exact ⟨_,g.lnat hq.1 hq.2,fun a b ↦ (hp ⟨a,b⟩).elim,fun _ _ ↦ rfl,
      fun ne e _ ↦ ((hb.resolve_left ne).2.1 (e ▸ hq.1)).elim,.inr (.inl hq)⟩
  by_cases eq : n ≠ ∅ ∧ x = a ∧ y = b
  · exact ⟨_,hn,fun a b ↦ (hp ⟨a,b⟩).elim,fun a b ↦ (hq ⟨a,b⟩).elim,fun _ _ _ ↦ rfl,
      .inr (.inr (.inl eq))⟩
  exact ⟨_,ZFSet.omega_zero,fun a b ↦ (hp ⟨a,b⟩).elim,fun a b ↦ (hq ⟨a,b⟩).elim,
    fun a b c ↦ (eq ⟨a,b,c⟩).elim,.inr (.inr (.inr rfl))⟩

private theorem bound_join (h : a ∈ Ω) (g : b ∈ Ω) :
    ∃ k ∈ Ω, a ∈ k ∧ b ∈ k := by
  obtain ⟨m,hm⟩ := SubOstaszewski.exists_nat_bound
    (Set.finite_singleton a |>.insert b) (by rintro z (rfl|rfl) <;> assumption)
  exact ⟨_,zfNat_mem_omega m,hm _ (.inr rfl),hm _ (.inl rfl)⟩

private theorem ext_of_merge (h : Agree p q) (hn : n ∈ Ω)
    (hu : ∀ x, x ∈ verts r ↔ x ∈ verts p ∨ x ∈ verts q)
    (ht : tags p ⊆ tags r)
    (hl : ∀ x ∈ verts p, ∀ y ∈ verts p, lev r x y = lev p x y)
    (hg : ∀ x ∈ verts q, ∀ y ∈ verts q, lev r x y = lev q x y)
    (hc : ∀ t ∈ tags p, ∀ x ∈ verts p, cut r t x = cut p t x)
    (hz : ∀ x ∈ verts r, ∀ y ∈ verts r, x ∉ verts p ∨ y ∉ verts p →
      x ∉ verts q ∨ y ∉ verts q → lev r x y = n ∨ lev r x y = ∅) :
    Ext r p := by
  have sub {x} (hx : x ∈ verts p) : x ∈ verts r := (hu _).mpr (.inl hx)
  refine ⟨fun _ ↦ sub,ht,hl,hc,?_⟩
  intro x hx nx
  have xq := ((hu _).mp hx).resolve_left nx
  obtain ⟨m,hm,hb⟩ := h.right x xq nx
  obtain ⟨j,hj,jm,jn⟩ := bound_join hm hn
  have lower : m ⊆ j := (isOrdinal_omega.mem hj).isTransitive _ jm
  have low {a} (ha : a = n ∨ a = ∅) : a ∈ j := by
    rcases ha with rfl|rfl
    · exact jn
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem ZFSet.omega_zero)
      (isOrdinal_omega.mem hn) with e|e|e
    · exact (isOrdinal_omega.mem hj).isTransitive _ jn e
    · rwa [e]
    exact (ZFSet.notMem_empty _ e).elim
  refine ⟨_,hj,fun y hy ↦ ?_⟩
  by_cases yq : y ∈ verts q
  · rw [hg _ xq _ yq,hg _ yq _ xq]
    have b := hb _ (ZFSet.mem_inter.mpr ⟨yq,hy⟩)
    exact ⟨lower b.1,lower b.2⟩
  exact ⟨low (hz _ hx _ (sub hy) (.inl nx) (.inr yq)),
    low (hz _ (sub hy) _ hx (.inr nx) (.inl yq))⟩

private theorem no_reverse (_h : a ∈ Ω) (g : b ∈ Ω) (e : a ∈ b) : b ∉ a :=
  fun f ↦ ZFSet.mem_irrefl _ ((isOrdinal_omega.mem g).isTransitive _ e f)

private theorem old_witness (hp : Legal D p) (hq : Legal D q)
    (pp : Ext r p) (qq : Ext r q)
    (he : IsInjection (both p q) Ω e)
    (h : ∀ x ∈ verts p, x ∉ verts q → t ∉ tags p → Large p q e x n (cut r t x))
    (ht : t ∈ tags p ∨ t ∈ tags q) (xp : x ∈ verts p) (yp : y ∈ verts p)
    (hx : cut r t x ∈ lev r x y) (hy : cut r t y ∈ lev r x y) :
    ∃ c ∈ Ω, Says r t x c ∧ Says r t y c := by
  by_cases tp : t ∈ tags p
  · rw [pp.2.2.2.1 _ tp _ xp,pp.2.2.1 _ xp _ yp] at hx
    rw [pp.2.2.2.1 _ tp _ yp,pp.2.2.1 _ xp _ yp] at hy
    obtain ⟨c,hc,a,b⟩ := hp.matching tp xp yp hx hy
    exact ⟨c,hc,a.mono pp,b.mono pp⟩
  have tq := ht.resolve_left tp
  by_cases xy : x ∈ verts q ∧ y ∈ verts q
  · rw [qq.2.2.2.1 _ tq _ xy.1,qq.2.2.1 _ xy.1 _ xy.2] at hx
    rw [qq.2.2.2.1 _ tq _ xy.2,qq.2.2.1 _ xy.1 _ xy.2] at hy
    obtain ⟨c,hc,a,b⟩ := hq.matching tq xy.1 xy.2 hx hy
    exact ⟨c,hc,a.mono qq,b.mono qq⟩
  rw [pp.2.2.1 _ xp _ yp] at hx hy
  have nx (a : x ∉ verts q) (b : Early q e x y) : False :=
    no_reverse (isOrdinal_omega.isTransitive _ (hp.lnat xp yp) hx) (hp.lnat xp yp) hx
      ((h _ xp a tp).2 _ yp b).1
  have ny (a : y ∉ verts q) (b : Early q e y x) : False :=
    no_reverse (isOrdinal_omega.isTransitive _ (hp.lnat xp yp) hy) (hp.lnat xp yp) hy
      ((h _ yp a tp).2 _ xp b).2
  exfalso
  by_cases xq : x ∈ verts q
  · exact ny (fun yq ↦ xy ⟨xq,yq⟩) (.inl xq)
  by_cases yq : y ∈ verts q
  · exact nx xq (.inl yq)
  have sx : x ∈ both p q := ZFSet.mem_union.mpr (.inl xp)
  have sy : y ∈ both p q := ZFSet.mem_union.mpr (.inl yp)
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (apply_mem_codomain he.1 sx))
    (isOrdinal_omega.mem (apply_mem_codomain he.1 sy)) with e|e|e
  · exact ny yq (.inr e)
  · have ne : x ∈ y := ((hp.ok xp yp).resolve_left (fun h ↦
      ZFSet.notMem_empty _ (h ▸ hx))).1
    exact ZFSet.mem_irrefl _ (he.apply_inj sx sy e ▸ ne)
  exact nx xq (.inr e)

private theorem merge (h : Legal D p) (g : Legal D q) (ha : Agree p q)
    (am : a ∈ M) (bm : b ∈ M) (hn : n ∈ Ω) (hb : Bridge p q D.L a b n) :
    ∃ r, Legal D r ∧ Ext r p ∧ Ext r q ∧ (n ≠ ∅ → lev r a b = n) := by
  obtain ⟨pm,pw,pc⟩ := h.vertices
  obtain ⟨qm,qw,qc⟩ := g.vertices
  obtain ⟨pt,ph,ptc⟩ := h.rows
  obtain ⟨qt,qh,qtc⟩ := g.rows
  have vc := isCountableIn_union pm qm pc qc
  obtain ⟨e,em,he⟩ := vc
  obtain ⟨d,dm,df,hd⟩ := exists_levels h g ha am bm hn hb
  obtain ⟨k,km,kf,hk⟩ := exists_cuts h g ha em he hn
  let r := box (both p q) (rows p q) d k
  have hu (x) : x ∈ verts r ↔ x ∈ verts p ∨ x ∈ verts q := by simp [r,both]
  have ht (t) : t ∈ tags r ↔ t ∈ tags p ∨ t ∈ tags q := by simp [r,rows]
  have lv (x) (hx : x ∈ verts r) (y) (hy : y ∈ verts r) :
      EdgeSpec p q a b n x y (lev r x y) := by
    simp only [r,verts_box,lev_box] at hx hy ⊢
    exact hd x hx y hy
  have ks (t) (hh : t ∈ tags r) (x) (hx : x ∈ verts r) :
      KeepBoth p q e n t x (cut r t x) := by
    simp only [r,verts_box,tags_box,cut_box] at hh hx ⊢
    exact hk t hh x hx
  have pl (x) (xp : x ∈ verts p) (y) (yp : y ∈ verts p) : lev r x y = lev p x y :=
    (lv _ ((hu _).mpr (.inl xp)) _ ((hu _).mpr (.inl yp))).1 xp yp
  have ql (x) (xq : x ∈ verts q) (y) (yq : y ∈ verts q) : lev r x y = lev q x y :=
    (lv _ ((hu _).mpr (.inr xq)) _ ((hu _).mpr (.inr yq))).2.1 xq yq
  have hz (x) (hx : x ∈ verts r) (y) (hy : y ∈ verts r)
      (hp : x ∉ verts p ∨ y ∉ verts p) (hq : x ∉ verts q ∨ y ∉ verts q) :
      lev r x y = n ∨ lev r x y = ∅ := by
    have l := lv _ hx _ hy
    rcases l.2.2.2 with h|h|h|h
    · exact (hp.elim (fun e ↦ e h.1) (fun e ↦ e h.2)).elim
    · exact (hq.elim (fun e ↦ e h.1) (fun e ↦ e h.2)).elim
    · exact .inl (l.2.2.1 h.1 h.2.1 h.2.2)
    exact .inr h
  have pp : Ext r p := ext_of_merge ha hn hu (fun _ h ↦ (ht _).mpr (.inl h)) pl ql
    (fun _ ht' _ hx ↦ (ks _ ((ht _).mpr (.inl ht')) _ ((hu _).mpr (.inl hx))).1.1 ht' hx) hz
  have qq : Ext r q := ext_of_merge ha.symm hn (fun _ ↦ (hu _).trans or_comm)
    (fun _ h ↦ (ht _).mpr (.inr h)) ql pl
    (fun _ ht' _ hx ↦ (ks _ ((ht _).mpr (.inr ht')) _ ((hu _).mpr (.inr hx))).2.1 ht' hx)
    (fun _ h _ g a b ↦ hz _ h _ g b a)
  refine ⟨r,legal_of_raw ?_ dm km,pp,qq,fun ne ↦ ?_⟩
  · have vu : verts r = both p q := by simp [r]
    have tr : tags r = rows p q := by simp [r]
    refine ⟨?_,?_,fun _ m ↦ ((ht _).mp m).elim (fun i ↦ h.sub i) (fun i ↦ g.sub i),
      ?_,?_,?_,?_⟩
    · rw [vu]
      exact (mem_cntSubsetsIn aleph2In_mem).mpr ⟨union_mem pm qm,fun _ m ↦
        (ZFSet.mem_union.mp m).elim (fun i ↦ pw i) (fun i ↦ qw i),⟨e,em,he⟩⟩
    · rw [tr]
      exact (mem_cntSubsetsIn hm).mpr ⟨union_mem pt qt,fun _ m ↦
        (ZFSet.mem_union.mp m).elim (fun i ↦ ph i) (fun i ↦ qh i),
        isCountableIn_union pt qt ptc qtc⟩
    · simpa only [r,verts_box,levels_box] using df
    · simpa only [r,verts_box,tags_box,cuts_box] using kf
    · intro x hx y hy
      have e := lv _ hx _ hy
      rcases e.2.2.2 with m|m|⟨ne,rfl,rfl⟩|zero
      · rw [pl _ m.1 _ m.2]
        exact h.ok m.1 m.2
      · rw [ql _ m.1 _ m.2]
        exact g.ok m.1 m.2
      · rw [e.2.2.1 ne rfl rfl]
        exact (hb.resolve_left ne).2.2.2.2.1
      exact .inl zero
    intro t ht' x hx y hy ax ay
    have l := lv _ hx _ hy
    rcases l.2.2.2 with m|m|⟨ne,rfl,rfl⟩|zero
    · exact old_witness h g pp qq he (fun _ a b c ↦
        (ks _ ht' _ (pp.1 a)).1.2 c a b) ((ht _).mp ht') m.1 m.2 ax ay
    · have eh : IsInjection (both q p) Ω e := by
        have h : both q p = both p q := by ext; simp [both,or_comm]
        rwa [h]
      exact old_witness g h qq pp eh (fun _ a b c ↦
        (ks _ ht' _ (qq.1 a)).2.2 c a b) ((ht _).mp ht').symm m.1 m.2 ax ay
    · rw [l.2.2.1 ne rfl rfl] at ax ay
      obtain ⟨xp,xq,yq,yp,_,s⟩ := hb.resolve_left ne
      have tq : t ∈ tags q := by
        by_contra nt
        exact no_reverse (isOrdinal_omega.isTransitive _ hn ay) hn ay
          ((ks _ ht' _ hy).2.2 nt yq yp).1
      have tp : t ∈ tags p := by
        by_contra nt
        exact no_reverse (isOrdinal_omega.isTransitive _ hn ax) hn ax
          ((ks _ ht' _ hx).1.2 nt xp xq).1
      obtain ⟨c,hc,w,z⟩ := s _ tp tq
      exact ⟨c,hc,w.mono pp,z.mono qq⟩
    exact (ZFSet.notMem_empty _ (zero ▸ ax)).elim
  obtain ⟨ap,_,bq,_⟩ := hb.resolve_left ne
  exact (lv _ (pp.1 ap) _ (qq.1 bq)).2.2.1 ne rfl rfl

private theorem compat (h : Legal D p) (g : Legal D q) (ha : Agree p q) :
    ∃ r, Legal D r ∧ Ext r p ∧ Ext r q := by
  obtain ⟨r,hr,a,b,-⟩ := merge h g ha (empty_mem _) (empty_mem _) ZFSet.omega_zero (.inl rfl)
  exact ⟨r,hr,a,b⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry.Ground

end

/-! ## Unions of ascending matrices and projections to fewer tags

Call a set of tags good if all its references use only those tags and
every tag has dense witnesses of some color at each vertex. Project to
a good set by restricting the cutoffs while retaining every level. A
condition extending that projection agrees with the original one on
their intersection. The boundedness clause of the order allows them to
be amalgamated. Consequently witnesses stay dense upon enlarging the
set of tags. We can take the union of all good sets.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry.Ground

open Forcing Forcing.TransitiveModel
open FarRelationRows (fst snd fst_mem snd_mem definable_fst definable_snd)

local notation "Ω" => (ZFSet.omega : Z)
local notation "P₂" => ZFSet.pair
local notation "×ₛ" => ZFSet.prod

variable {M : Set Z} [TransitiveModel M] {D : Scope M}
variable {p q r u v t x y z a b c n k S T L B e d : Z}

private theorem collect {F : Z → Z} (hs : S ∈ M) (hc : IsCountableIn M S)
    (ht : T ∈ M) (hd : Definable2 M fun p v ↦ v = F p)
    (h : ∀ p ∈ S, F p ∈ cntSubsetsIn M T) :
    ∃ U ∈ cntSubsetsIn M T, ∀ x, x ∈ U ↔ ∃ p ∈ S, x ∈ F p := by
  obtain ⟨f,hf,ff,e⟩ := exists_selector_of_definable hs (cntSubsetsIn_mem ht)
    hd fun p hp ↦ ⟨_,h p hp,rfl⟩
  have c := hasInjectionIn_sUnion_of_indexed_card omega_mem isCardinalIn_omega
    (fun _ h ↦ h) hs hc hf (isFunction_of_isFunc ff) (dom_eq_of_isFunc ff)
    (fun _ i ↦ ((mem_cntSubsetsIn ht).mp (apply_mem_codomain ff i)).2.2)
  refine ⟨_,(mem_cntSubsetsIn ht).mpr ⟨sUnion_mem (ran_mem hf),?_,c⟩,fun x ↦ ?_⟩
  · intro x hx
    obtain ⟨y,hy,hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨p,hp,rfl⟩ := (CohenSymmetry.range_iff ff).mp hy
    exact ((mem_cntSubsetsIn ht).mp (apply_mem_codomain ff hp)).2.1 hx
  constructor
  · intro hx
    obtain ⟨y,hy,hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨p,hp,rfl⟩ := (CohenSymmetry.range_iff ff).mp hy
    exact ⟨p,hp,e _ hp ▸ hx⟩
  rintro ⟨p,hp,hx⟩
  exact ZFSet.mem_sUnion.mpr ⟨_,(CohenSymmetry.range_iff ff).mpr ⟨p,hp,e _ hp⟩,hx⟩

private theorem limit (hs : S ∈ M) (hc : IsCountableIn M S) (h : ∀ p ∈ S, Legal D p)
    (hd : ∀ p ∈ S, ∀ q ∈ S, ∃ r ∈ S, Ext r p ∧ Ext r q) :
    ∃ r, Legal D r ∧ (∀ p ∈ S, Ext r p) ∧ ∀ t ∈ tags r, ∃ p ∈ S, t ∈ tags p := by
  obtain ⟨u,hu,su⟩ := collect hs hc aleph2In_mem (F := verts) (by
    unfold verts
    zfdef [definable_fst (V := M)] ; exact fun _ ↦ fst_mem) fun _ i ↦ (h _ i).raw.1
  obtain ⟨v,hv,sv⟩ := collect hs hc hm (F := tags) (by
    unfold tags
    zfdef [definable_fst (V := M),definable_snd (V := M)] ;
      exact fun _ ↦ fst_mem) fun _ i ↦ (h _ i).raw.2.1
  have um := trans (cntSubsetsIn_mem aleph2In_mem) hu
  have vm := trans (cntSubsetsIn_mem hm) hv
  have pair (x) (hx : x ∈ u) (y) (hy : y ∈ u) :
      ∃ p ∈ S, x ∈ verts p ∧ y ∈ verts p := by
    obtain ⟨p,hp,xp⟩ := (su _).mp hx
    obtain ⟨q,hq,yq⟩ := (su _).mp hy
    obtain ⟨r,hr,ep,eq⟩ := hd _ hp _ hq
    exact ⟨r,hr,ep.1 xp,eq.1 yq⟩
  obtain ⟨d,dm,df,dl⟩ := array um um (F := fun x y n ↦ ∀ p ∈ S, x ∈ verts p →
      y ∈ verts p → n = lev p x y) (by
    unfold verts lev levels
    zfdef [definable_fst (V := M),definable_snd (V := M)] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem) fun x hx y hy ↦ by
    obtain ⟨p,hp,xp,yp⟩ := pair x hx y hy
    refine ⟨_,(h _ hp).lnat xp yp,fun q hq xq yq ↦ ?_⟩
    obtain ⟨r,_,ep,eq⟩ := hd _ hp _ hq
    exact (ep.2.2.1 _ xp _ yp).symm.trans (eq.2.2.1 _ xq _ yq)
  obtain ⟨k,km,kf,kl⟩ := array vm um (F := fun t x n ↦ ∀ p ∈ S, t ∈ tags p →
      x ∈ verts p → n = cut p t x) (by
    unfold verts tags cut cuts
    zfdef [definable_fst (V := M),definable_snd (V := M)] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem) fun t ht x hx ↦ by
    obtain ⟨p,hp,tp⟩ := (sv _).mp ht
    obtain ⟨q,hq,xq⟩ := (su _).mp hx
    obtain ⟨r,hr,ep,eq⟩ := hd _ hp _ hq
    have tr := ep.2.1 tp
    have xr := eq.1 xq
    refine ⟨_,(h _ hr).knat tr xr,fun s hs ts xs ↦ ?_⟩
    obtain ⟨w,_,er,es⟩ := hd _ hr _ hs
    exact (er.2.2.2.1 _ tr _ xr).symm.trans (es.2.2.2.1 _ ts _ xs)
  let r := box u v d k
  have vu : verts r = u := by simp [r]
  have tv : tags r = v := by simp [r]
  have el (p) (hp : p ∈ S) (x) (xp : x ∈ verts p) (y) (yp : y ∈ verts p) :
      lev r x y = lev p x y := by
    simpa only [r,lev_box] using dl x ((su _).mpr ⟨_,hp,xp⟩) y ((su _).mpr ⟨_,hp,yp⟩)
      _ hp xp yp
  have ex (p) (hp : p ∈ S) : Ext r p := by
    refine ⟨fun _ xp ↦ vu.symm ▸ (su _).mpr ⟨_,hp,xp⟩,
      fun _ tp ↦ tv.symm ▸ (sv _).mpr ⟨_,hp,tp⟩,el _ hp,?_,?_⟩
    · intro t tp x xp
      simpa only [r,cut_box] using kl t ((sv _).mpr ⟨_,hp,tp⟩) x ((su _).mpr ⟨_,hp,xp⟩)
        _ hp tp xp
    intro x hx nx
    obtain ⟨q,hq,xq⟩ := (su _).mp (vu ▸ hx)
    obtain ⟨s,hs,ep,eq⟩ := hd _ hp _ hq
    obtain ⟨n,hn,b⟩ := ep.2.2.2.2 _ (eq.1 xq) nx
    refine ⟨_,hn,fun y yp ↦ ?_⟩
    rw [el _ hs _ (eq.1 xq) _ (ep.1 yp),el _ hs _ (ep.1 yp) _ (eq.1 xq)]
    exact b _ yp
  refine ⟨r,legal_of_raw ?_ dm km,ex,fun t ht ↦ (sv _).mp (tv ▸ ht)⟩
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩
  · simpa only [verts_box] using hu
  · simpa only [tags_box] using hv
  · intro t ht
    obtain ⟨p,hp,tp⟩ := (sv _).mp (tv ▸ ht)
    exact (h _ hp).sub tp
  · simpa only [levels_box,verts_box] using df
  · simpa only [cuts_box,tags_box,verts_box] using kf
  · intro x hx y hy
    obtain ⟨p,hp,xp,yp⟩ := pair x (vu ▸ hx) y (vu ▸ hy)
    rw [el _ hp _ xp _ yp]
    exact (h _ hp).ok xp yp
  intro t ht x hx y hy ax ay
  obtain ⟨p,hp,xp,yp⟩ := pair x (vu ▸ hx) y (vu ▸ hy)
  obtain ⟨q,hq,tq⟩ := (sv _).mp (tv ▸ ht)
  obtain ⟨s,hs,ep,eq⟩ := hd _ hp _ hq
  have tr := eq.2.1 tq
  have xr := ep.1 xp
  have yr := ep.1 yp
  rw [el _ hs _ xr _ yr,(ex _ hs).2.2.2.1 _ tr _ xr] at ax
  rw [el _ hs _ xr _ yr,(ex _ hs).2.2.2.1 _ tr _ yr] at ay
  obtain ⟨c,hc,a,b⟩ := (h _ hs).matching tr xr yr ax ay
  exact ⟨c,hc,a.mono (ex _ hs),b.mono (ex _ hs)⟩

private theorem closed (D : Scope M) : IsSigmaClosed M (poset D) := by
  intro s hs sf mono
  let f (i : ℕ) := apply s (zfNat i)
  have hl (i) : Legal D (f i) := apply_mem_codomain sf (zfNat_mem_omega i)
  have step (i j : ℕ) (e : i ≤ j) : Ext (f j) (f i) := by
    induction e with
    | refl => exact Ext.refl _
    | step h ih => exact (le.mp (mono _)).2.2.trans ih
  have h (p) (hp : p ∈ ran s) : ∃ i, p = f i := by
    obtain ⟨x,hx,rfl⟩ := (CohenSymmetry.range_iff sf).mp hp
    obtain ⟨i,rfl⟩ := mem_omega_iff.mp hx
    exact ⟨i,rfl⟩
  have mem (i) : f i ∈ ran s := mem_ran.mpr ⟨_,pair_apply_mem_of_isFunc sf (zfNat_mem_omega i)⟩
  obtain ⟨r,hr,he,-⟩ := limit (D := D) (ran_mem hs) (isCountableIn_ran_of_isFunc_omega hs sf)
    (fun p hp ↦ by obtain ⟨i,rfl⟩ := h p hp; exact hl i) (by
      intro p hp q hq
      obtain ⟨i,rfl⟩ := h p hp
      obtain ⟨j,rfl⟩ := h q hq
      exact ⟨_,mem (max i j),step _ _ (le_max_left _ _),step _ _ (le_max_right _ _)⟩)
  exact ⟨_,hr,fun i ↦ le.mpr ⟨hr,hl i,he _ (mem i)⟩⟩

private theorem zero_condition (D : Scope M) (hu : u ∈ cntSubsetsIn M (W M))
    (ht : t ∈ cntSubsetsIn M (H M)) (st : t ⊆ D.B) :
    ∃ p, Legal D p ∧ verts p = u ∧ tags p = t ∧ ∀ x ∈ u, ∀ y ∈ u, lev p x y = ∅ := by
  have um := trans (cntSubsetsIn_mem aleph2In_mem) hu
  have tm := trans (cntSubsetsIn_mem hm) ht
  obtain ⟨d,dm,df,hd⟩ := array um um (F := fun _ _ n ↦ n = ∅) (by zfdef)
    fun _ _ _ _ ↦ ⟨_,ZFSet.omega_zero,rfl⟩
  obtain ⟨k,km,kf,-⟩ := array tm um (F := fun _ _ n ↦ n = ∅) (by zfdef)
    fun _ _ _ _ ↦ ⟨_,ZFSet.omega_zero,rfl⟩
  refine ⟨_,legal_of_raw (D := D) (u := u) (t := t) ?_ dm km,verts_box,tags_box,?_⟩
  · simp only [Raw,verts_box,tags_box,levels_box,cuts_box,lev_box,cut_box]
    refine ⟨hu,ht,st,df,kf,fun _ i _ j ↦ .inl (hd _ i _ j),?_⟩
    intro t _ x i y j m
    exact (ZFSet.notMem_empty _ (hd _ i _ j ▸ m)).elim
  simpa only [lev_box] using hd

private theorem add_vertex (h : Legal D p) (hx : x ∈ W M) :
    ∃ q, Legal D q ∧ Ext q p ∧ x ∈ verts q := by
  by_cases xp : x ∈ verts p
  · exact ⟨_,h,Ext.refl _,xp⟩
  have xm := trans aleph2In_mem hx
  obtain ⟨q,g,vq,tq,-⟩ := zero_condition D
    ((mem_cntSubsetsIn aleph2In_mem).mpr ⟨singleton_mem xm,fun _ i ↦ ZFSet.mem_singleton.mp i ▸ hx,
      isCountableIn_singleton xm⟩)
    ((mem_cntSubsetsIn hm).mpr ⟨empty_mem _,ZFSet.empty_subset _,isCountableIn_empty⟩)
    (ZFSet.empty_subset _)
  have bad {y} (yp : y ∈ verts p) (yq : y ∈ verts q) : False :=
    xp (ZFSet.mem_singleton.mp (vq ▸ yq) ▸ yp)
  obtain ⟨r,hr,ep,eq⟩ := compat h g
    ⟨fun _ a b ↦ (bad a b).elim,fun _ _ _ _ a b ↦ (bad a b).elim,
      fun _ _ _ ↦ ⟨_,ZFSet.omega_zero,fun _ e ↦
        (bad (ZFSet.mem_inter.mp e).1 (ZFSet.mem_inter.mp e).2).elim⟩,
      fun _ _ _ ↦ ⟨_,ZFSet.omega_zero,fun _ e ↦
        (bad (ZFSet.mem_inter.mp e).2 (ZFSet.mem_inter.mp e).1).elim⟩⟩
  exact ⟨r,hr,ep,eq.1 (vq.symm ▸ ZFSet.mem_singleton.mpr rfl)⟩

private theorem add_tag (h : Legal D p) (ht : t ∈ D.B) (hh : t ∈ H M) :
    ∃ q, Legal D q ∧ Ext q p ∧ t ∈ tags q := by
  have tm := trans hm hh
  obtain ⟨q,g,vq,tq,-⟩ := zero_condition D
    ((mem_cntSubsetsIn aleph2In_mem).mpr ⟨empty_mem _,ZFSet.empty_subset _,isCountableIn_empty⟩)
    ((mem_cntSubsetsIn hm).mpr ⟨singleton_mem tm,fun _ i ↦ ZFSet.mem_singleton.mp i ▸ hh,
      isCountableIn_singleton tm⟩) (fun _ i ↦ ZFSet.mem_singleton.mp i ▸ ht)
  have bad {x} (xq : x ∈ verts q) : False := ZFSet.notMem_empty _ (vq ▸ xq)
  obtain ⟨r,hr,ep,eq⟩ := compat h g
    ⟨fun _ _ b ↦ (bad b).elim,fun _ _ _ _ _ b ↦ (bad b).elim,
      fun _ _ _ ↦ ⟨_,ZFSet.omega_zero,fun _ e ↦ (bad (ZFSet.mem_inter.mp e).2).elim⟩,
      fun _ e ↦ (bad e).elim⟩
  exact ⟨r,hr,ep,eq.2.1 (tq.symm ▸ ZFSet.mem_singleton.mpr rfl)⟩

private def Good (M : Set Z) [TransitiveModel M] (L B : Z) :=
  ∀ t ∈ B, ∀ x ∈ W M,
    (∀ c ∈ Ω, ∀ r ∈ apply t (P₂ x c), r ∈ H M ∧ Raw M L B r) ∧
    ∀ p ∈ H M, Raw M L B p → ∃ q ∈ H M, Raw M L B q ∧ Ext q p ∧ ∃ c ∈ Ω, Says q t x c

private theorem good_def (hL : L ∈ M) : Definable1 M (Good M L) := by
  have h := hm (M := M)
  have hw := aleph2In_mem (M := M)
  unfold Good Says W
  zfdef [raw_def hL,ext_def (M := M)]

private theorem promote {C : Scope M} (eq : C.L = D.L) (sub : C.B ⊆ D.B)
    (h : Legal C p) : Legal D p := by
  have a := h.raw
  rw [eq] at a
  exact ZFSet.mem_sep.mpr ⟨h.inH,a.1,a.2.1,fun _ m ↦ sub (a.2.2.1 m),a.2.2.2⟩

private theorem project {C : Scope M} (eq : C.L = D.L) (g : Good M C.L C.B) (h : Legal D p) :
    ∃ q, Legal C q ∧ Ext p q ∧ verts q = verts p ∧ tags q = tags p ∩ C.B := by
  let T := tags p ∩ C.B
  have tm : T ∈ M := inter_mem h.rows.1 C.bm
  have sub : T ⊆ tags p := fun _ i ↦ (ZFSet.mem_inter.mp i).1
  obtain ⟨k,km,kf,kh⟩ := array tm h.vertices.1 (F := fun t x z ↦ z = cut p t x)
    (by have pm := h.mem; unfold cut cuts
        zfdef [definable_snd (V := M)]<;> exact fun _ ↦ snd_mem)
    fun t ht x hx ↦ ⟨_,h.knat (sub ht) hx,rfl⟩
  let q := box (verts p) T (levels p) k
  have vq : verts q = verts p := verts_box
  have tq : tags q = T := tags_box
  have pr : Ext p q := by
    simp only [Ext,q,verts_box,tags_box,lev_box,cut_box]
    exact ⟨fun _ i ↦ i,sub,fun _ _ _ _ ↦ rfl,fun _ a _ b ↦ (kh _ a _ b).symm,
      fun _ i j ↦ (j i).elim⟩
  have keepColor (t) (ht : t ∈ T) (x) (hx : x ∈ verts p) (c) (hc : c ∈ Ω)
      (w : Says p t x c) : Says q t x c := by
    obtain ⟨r,hr,er⟩ := w
    have rleg : Legal C r := ZFSet.mem_sep.mpr
      ((g _ (ZFSet.mem_inter.mp ht).2 _ (h.vsub hx)).1 _ hc _ hr)
    refine ⟨r,hr,?_⟩
    simp only [Ext,q,verts_box,tags_box,lev_box,cut_box,Bounded]
    refine ⟨er.1,fun _ i ↦ ZFSet.mem_inter.mpr ⟨er.2.1 i,rleg.sub i⟩,er.2.2.1,?_,er.2.2.2.2⟩
    intro u hu y hy
    exact (kh _ (ZFSet.mem_inter.mpr ⟨er.2.1 hu,rleg.sub hu⟩) _ (er.1 hy)).trans
      (er.2.2.2.1 _ hu _ hy)
  refine ⟨q,legal_of_raw ?_ (fst_mem (snd_mem h.mem)) km,pr,vq,tq⟩
  simp only [Raw,verts_box,tags_box,levels_box,cuts_box,lev_box,cut_box]
  refine ⟨h.raw.1,(mem_cntSubsetsIn hm).mpr ⟨tm,fun _ i ↦ h.rows.2.1 (sub i),
    isCountableIn_of_subset tm h.rows.1 sub h.rows.2.2⟩,fun _ i ↦ (ZFSet.mem_inter.mp i).2,
    h.f,kf,?_,?_⟩
  · rw [eq]
    exact h.raw.2.2.2.2.2.1
  intro t ht x hx y hy a b
  rw [kh _ ht _ hx] at a
  rw [kh _ ht _ hy] at b
  obtain ⟨c,hc,w,z⟩ := h.matching (sub ht) hx hy a b
  exact ⟨c,hc,keepColor _ ht _ hx _ hc w,keepColor _ ht _ hy _ hc z⟩

private def Covers (D : Scope M) (t : Z) :=
  ∀ x ∈ W M, (∀ c ∈ Ω, ∀ r ∈ apply t (P₂ x c), Legal D r) ∧
    ∀ p, Legal D p → ∃ q, Legal D q ∧ Ext q p ∧ ∃ c ∈ Ω, Says q t x c

private theorem good_iff : Good M D.L D.B ↔ ∀ t ∈ D.B, Covers D t := by
  constructor
  · intro g t ht x hx
    refine ⟨fun c hc r hr ↦ ZFSet.mem_sep.mpr ((g _ ht _ hx).1 _ hc _ hr),?_⟩
    intro p hp
    obtain ⟨q,m,a,w⟩ := (g _ ht _ hx).2 _ hp.inH hp.raw
    exact ⟨q,ZFSet.mem_sep.mpr ⟨m,a⟩,w⟩
  intro g t ht x hx
  refine ⟨fun c hc r hr ↦ ZFSet.mem_sep.mp ((g _ ht _ hx).1 _ hc _ hr),?_⟩
  intro p hp raw
  obtain ⟨q,hq,w⟩ := (g _ ht _ hx).2 p (ZFSet.mem_sep.mpr ⟨hp,raw⟩)
  exact ⟨q,hq.inH,hq.raw,w⟩

private theorem lift_covers {C : Scope M} (eq : C.L = D.L) (sub : C.B ⊆ D.B)
    (g : Good M C.L C.B) (w : Covers C t) : Covers D t := by
  intro x hx
  refine ⟨fun _ a _ b ↦ promote eq sub ((w _ hx).1 _ a _ b),?_⟩
  intro p hp
  obtain ⟨q,hq,eqp,vq,tq⟩ := project eq g hp
  obtain ⟨r,hr,er,c,hc,s⟩ := (w _ hx).2 _ hq
  have vx {x} (h : x ∈ verts p) : x ∈ verts q := vq.symm ▸ h
  have ag : Agree p r := by
    refine ⟨fun _ a _ _ b _ ↦ (eqp.2.2.1 _ (vx a) _ (vx b)).trans
      (er.2.2.1 _ (vx a) _ (vx b)).symm,?_,fun _ i n ↦ (n (er.1 (vx i))).elim,?_⟩
    · intro t tp tr x xp _
      have l : t ∈ tags q := tq.symm ▸ ZFSet.mem_inter.mpr ⟨tp,hr.sub tr⟩
      exact (eqp.2.2.2.1 _ l _ (vx xp)).trans (er.2.2.2.1 _ l _ (vx xp)).symm
    intro x xr nx
    obtain ⟨n,hn,hb⟩ := er.2.2.2.2 _ xr (fun xq ↦ nx (eqp.1 xq))
    exact ⟨n,hn,fun _ hy ↦ hb _ (vx (ZFSet.mem_inter.mp hy).2)⟩
  obtain ⟨u,hu,up,ur⟩ := compat hp (promote eq sub hr) ag
  exact ⟨u,hu,up,c,hc,s.mono ur⟩

private def usable (M : Set Z) [TransitiveModel M] (L : Z) :=
  ZFSet.sep (fun t ↦ ∃ B ∈ powersetIn M (H M), Good M L B ∧ t ∈ B) (H M)

private def scope (lm : L ∈ M) : Scope M where
  L := L
  B := usable M L
  lm := lm
  bm := by
    have pm := powersetIn_mem (hm (M := M))
    refine sep_mem_of_definable ?_ hm
    zfdef [good_def lm]

private theorem mem_scope (lm : L ∈ M) : t ∈ (scope lm).B ↔
    t ∈ H M ∧ ∃ B ∈ powersetIn M (H M), Good M L B ∧ t ∈ B := by
  unfold scope usable
  simp

private theorem valid (lm : L ∈ M) : Good M L (scope lm).B := by
  apply (good_iff (D := scope lm)).mpr
  intro t ht
  obtain ⟨-,b,hb,g,tb⟩ := (mem_scope lm).mp ht
  obtain ⟨bm,bs⟩ := (mem_powersetIn hm).mp hb
  let C : Scope M := ⟨L,b,lm,bm⟩
  exact lift_covers (C := C) rfl (fun _ i ↦ (mem_scope lm).mpr ⟨bs i,b,hb,g,i⟩) g
    ((good_iff (D := C)).mp g t tb)

private theorem usable_of_covers (lm : L ∈ M) (ht : t ∈ H M) (w : Covers (scope lm) t) :
    t ∈ (scope lm).B := by
  let C := scope lm
  let F : Scope M := ⟨L,insert t C.B,lm,insert_mem (trans hm ht) C.bm⟩
  have sub : C.B ⊆ F.B := fun _ i ↦ ZFSet.mem_insert_iff.mpr (.inr i)
  have sh : F.B ⊆ H M := by
    intro x hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl|h
    · exact ht
    exact ((mem_scope lm).mp h).1
  refine (mem_scope lm).mpr ⟨ht,F.B,(mem_powersetIn hm).mpr ⟨F.bm,sh⟩,?_,ZFSet.mem_insert _ _⟩
  apply (good_iff (D := F)).mpr
  intro s hs
  apply lift_covers (C := C) (D := F) rfl sub (valid lm)
  rcases ZFSet.mem_insert_iff.mp hs with rfl|h
  · exact w
  exact (good_iff (D := C)).mp (valid lm) _ h

end TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry.Ground

end

/-! ## Reflection at two closed cuts

Each index α carries countably many records and a sequence of ordinal
labels. For a prescribed countable part R of the records and coordinate i,
ask for an index and ith label above θ such that the records contain R,
with all other records outside the square below θ. A closed cut bounds
both witnesses to successful requests and thresholds witnessing failure.

At β take R to be the records below the first closed cut γ. If the ith
label of β is at least γ, no failure threshold can lie below γ. Thus
arbitrarily high requests succeed. A second closed cut δ below β gives
the earlier index α and bounds its records. Choose θ below δ above the
keys of all β's records below δ, and also above β's ith label if it lies
below δ. This ensures both the desired intersection and distinct labels.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry.Ground

open Forcing Forcing.TransitiveModel
open FarRelationRows (fst snd fst_mem snd_mem definable_fst definable_snd)

local notation "Ω" => (ZFSet.omega : Z)
local notation "P₂" => ZFSet.pair
local notation "×ₛ" => ZFSet.prod

variable {M : Set Z} [TransitiveModel M] {D : Scope M}
variable {p q r u v t x y z a b c n k S T L B e d : Z}

variable {α β γ δ θ i f g R I Y : Z}

private def cells (x : Z) := ×ₛ (×ₛ x x) (×ₛ Ω Ω)

private theorem cells_mem (h : x ∈ M) : cells x ∈ M :=
  prod_mem (prod_mem h h) (prod_mem omega_mem omega_mem)

private theorem cells_mono (h : x ⊆ y) : cells x ⊆ cells y := by
  intro a ha
  obtain ⟨b,hb,c,hc,rfl⟩ := ZFSet.mem_prod.mp ha
  obtain ⟨u,hu,v,hv,rfl⟩ := ZFSet.mem_prod.mp hb
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h hu,h hv⟩,hc⟩

private theorem cells_small (h : x ∈ M) (s : SmallIn M x) : SmallIn M (cells x) :=
  size_product 1 (prod_mem h h) (prod_mem omega_mem omega_mem) (size_product 1 h h s s)
    (smallIn_of_isCountableIn (prod_mem omega_mem omega_mem)
      (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega))

private theorem keys (ha : α ∈ M) (hs : S ∈ cntSubsetsIn M (cells α)) :
    ∃ I ∈ cntSubsetsIn M α, S ⊆ cells I := by
  obtain ⟨sm,sub,sc⟩ := (mem_cntSubsetsIn (cells_mem ha)).mp hs
  have de : Definable2 M fun z x ↦ ∃ y ∈ α, ∃ m ∈ ×ₛ Ω Ω, z = P₂ (P₂ x y) m := by
    have h := prod_mem (omega_mem (M := M)) omega_mem
    zfdef
  have de' : Definable2 M fun z y ↦ ∃ x ∈ α, ∃ m ∈ ×ₛ Ω Ω, z = P₂ (P₂ x y) m := by
    have h := prod_mem (omega_mem (M := M)) omega_mem
    zfdef
  obtain ⟨a,am,af,ax⟩ := exists_selector_of_definable sm ha de fun z hz ↦ by
    obtain ⟨p,hp,m,hm,rfl⟩ := ZFSet.mem_prod.mp (sub hz)
    obtain ⟨x,hx,y,hy,rfl⟩ := ZFSet.mem_prod.mp hp
    exact ⟨x,hx,y,hy,m,hm,rfl⟩
  obtain ⟨b,bm,bf,bx⟩ := exists_selector_of_definable sm ha de' fun z hz ↦ by
    obtain ⟨p,hp,m,hm,rfl⟩ := ZFSet.mem_prod.mp (sub hz)
    obtain ⟨x,hx,y,hy,rfl⟩ := ZFSet.mem_prod.mp hp
    exact ⟨y,hy,x,hx,m,hm,rfl⟩
  have si {f : Z} (h : ZFSet.IsFunc S α f) : ran f ⊆ α := fun _ i ↦ by
    obtain ⟨w,hw,rfl⟩ := (CohenSymmetry.range_iff h).mp i
    exact apply_mem_codomain h hw
  refine ⟨ran a ∪ ran b,(mem_cntSubsetsIn ha).mpr ⟨union_mem (ran_mem am) (ran_mem bm),
    fun _ i ↦ (ZFSet.mem_union.mp i).elim (fun j ↦ si af j) (fun j ↦ si bf j),
    isCountableIn_union (ran_mem am) (ran_mem bm) (isCountableIn_ran sm sc am af)
      (isCountableIn_ran sm sc bm bf)⟩,?_⟩
  intro z hz
  obtain ⟨y,_,m,hm,e⟩ := ax z hz
  obtain ⟨x,_,l,_,e'⟩ := bx z hz
  have eq := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (e.symm.trans e')).1).2
  rw [e,eq]
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.mem_union.mpr (.inl (mem_ran.mpr ⟨_,pair_apply_mem_of_isFunc af hz⟩)),
      ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨_,pair_apply_mem_of_isFunc bf hz⟩))⟩,hm⟩

private theorem below (h : α ∈ W M) : α ⊆ W M := isOrdinal_aleph2In.isTransitive _ h

private theorem older (h : α ∈ W M) (e : β ∈ α) : β ⊆ α :=
  (isOrdinal_aleph2In.mem h).isTransitive _ e

private theorem next (h : α ∈ W M) : insert α α ∈ W M := isLimitOrdinal_aleph2In.2.2 α h

private theorem major (h : S ∈ cntSubsetsIn M (W M)) : ∃ γ ∈ W M, S ⊆ γ := by
  obtain ⟨sm,sub,sc⟩ := (mem_cntSubsetsIn aleph2In_mem).mp h
  obtain ⟨γ,hγ,e⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 sm sub
    (smallIn_of_isCountableIn sm sc)
  exact ⟨γ,hγ,e⟩

private def Ask (f g R i θ α : Z) := θ ∈ α ∧ θ ∈ apply (apply g α) i ∧ R ⊆ apply f α ∧
  ∀ x ∈ apply f α, x ∈ cells θ → x ∈ R

private def Bad (M : Set Z) [TransitiveModel M] (f g R i θ : Z) :=
  ∀ α ∈ W M, ¬ Ask f g R i θ α

private def Step (M : Set Z) [TransitiveModel M] (f g γ δ : Z) :=
  γ ∈ δ ∧
  (∀ α ∈ γ, apply f α ⊆ cells δ ∧ ∀ i ∈ Ω, apply (apply g α) i ∈ δ) ∧
  ∀ R ∈ cntSubsetsIn M (cells (W M)), R ⊆ cells γ → ∀ i ∈ Ω,
    ((∃ θ ∈ W M, Bad M f g R i θ) → ∃ θ ∈ δ, Bad M f g R i θ) ∧
    ∀ θ ∈ γ, (∃ α ∈ W M, Ask f g R i θ α) → ∃ α ∈ δ, Ask f g R i θ α

private theorem step_def (fm : f ∈ M) (gm : g ∈ M) : Definable2 M (Step M f g) := by
  have hm := aleph2In_mem (M := M)
  have hc := cntSubsetsIn_mem (cells_mem hm)
  unfold Step Bad Ask cells W
  unfold cells at hc
  zfdef

private structure ListData (M : Set Z) [TransitiveModel M] (f g : Z) : Prop where
  fm : f ∈ M
  gm : g ∈ M
  sets : ∀ α ∈ W M, apply f α ∈ cntSubsetsIn M (cells (W M))
  labels : ∀ α ∈ W M, apply g α ∈ funsIn M Ω (W M)

private theorem answers (hI : I ∈ M) (hc : SmallIn M I) {R : Z → Z → Prop}
    (hR : Definable2 M R) :
    ∃ δ ∈ W M, ∀ i ∈ I, (∃ x ∈ W M, R i x) → ∃ x ∈ δ, R i x := by
  have hw := aleph2In_mem (M := M)
  obtain ⟨δ,hδ,h⟩ := exists_bound_of_regular hw (isRegularCardinalIn_alephNatIn 1)
    hI ⟨_,aleph1In_mem_aleph2In,hc⟩ (R := fun i x ↦ (∃ y ∈ W M, R i y) → R i x)
    (by zfdef [hR]) fun i _ ↦ by
      by_cases e : ∃ y ∈ W M, R i y
      · obtain ⟨x,hx,w⟩ := e
        exact ⟨x,hx,fun _ ↦ w⟩
      exact ⟨_,(isRegularCardinalIn_alephNatIn (M := M) 1).2,fun h ↦ (e h).elim⟩
  refine ⟨δ,hδ,fun i hi e ↦ ?_⟩
  obtain ⟨x,hx,w⟩ := h i hi
  exact ⟨x,hx,w e⟩

private theorem combined (a : α ∈ W M) (b : β ∈ W M) :
    ∃ δ ∈ W M, α ∈ δ ∧ β ∈ δ := by
  have h := isOrdinal_aleph2In (M := M)
  rcases ZFSet.IsOrdinal.mem_trichotomous (h.mem a) (h.mem b) with e|e|e
  · exact ⟨_,next b,ZFSet.mem_insert_iff.mpr (.inr e),ZFSet.mem_insert _ _⟩
  · subst α
    exact ⟨_,next b,ZFSet.mem_insert _ _,ZFSet.mem_insert _ _⟩
  exact ⟨_,next a,ZFSet.mem_insert _ _,ZFSet.mem_insert_iff.mpr (.inr e)⟩

private theorem step_exists (ch : CHIn M) (h : ListData M f g) (hγ : γ ∈ W M) :
    ∃ δ ∈ W M, Step M f g γ δ := by
  have fm := h.fm
  have gm := h.gm
  have wm := aleph2In_mem (M := M)
  have tm := trans wm hγ
  have ts : SmallIn M γ := hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hγ
  have os : SmallIn M Ω := smallIn_of_isCountableIn omega_mem isCountableIn_omega
  have cm := cntSubsetsIn_mem (cells_mem tm)
  have cs := size_countable_subsets 0 ch (cells_mem tm) (cells_small tm ts)
  have pm := prod_mem cm omega_mem
  have ps := size_product 1 cm omega_mem cs os
  obtain ⟨a,ha,ea⟩ := answers tm ts (R := fun α δ ↦ apply f α ⊆ cells δ ∧
    ∀ i ∈ Ω, apply (apply g α) i ∈ δ) (by unfold cells; zfdef)
  obtain ⟨b,hb,eb⟩ := answers pm ps (R := fun z θ ↦
    ∀ R ∈ cntSubsetsIn M (cells γ), ∀ i ∈ Ω, z = P₂ R i → Bad M f g R i θ)
    (by unfold Bad Ask W cells; unfold cells at cm; zfdef)
  obtain ⟨c,hc,ec⟩ := answers (prod_mem pm tm) (size_product 1 pm tm ps ts)
    (R := fun z α ↦ ∀ R ∈ cntSubsetsIn M (cells γ), ∀ i ∈ Ω, ∀ θ ∈ γ,
      z = P₂ (P₂ R i) θ → Ask f g R i θ α)
    (by unfold Ask cells; unfold cells at cm; zfdef)
  obtain ⟨d,hd,td,ad⟩ := combined hγ ha
  obtain ⟨e,he,be,ce⟩ := combined hb hc
  obtain ⟨δ,hδ,dd,ed⟩ := combined hd he
  refine ⟨δ,hδ,older hδ dd td,?_,?_⟩
  · intro α hα
    have hα' := below hγ hα
    obtain ⟨I,hI,si⟩ := keys wm (h.sets _ hα')
    obtain ⟨x,hx,sx⟩ := major hI
    obtain ⟨am,af⟩ := (mem_funsIn omega_mem wm).mp (h.labels _ hα')
    obtain ⟨y,hy,sy⟩ := (isRegularCardinalIn_alephNatIn (M := M) 1).1.2.2 _
      (isRegularCardinalIn_alephNatIn (M := M) 1).2 _ am af
    obtain ⟨w,hw,xw,yw⟩ := combined hx hy
    obtain ⟨j,hj,sj,gj⟩ := ea _ hα ⟨w,hw,fun _ i ↦
      cells_mono (older hw xw) (cells_mono sx (si i)),fun _ i ↦ older hw yw (sy _ i)⟩
    have s := older hδ (older hδ dd (older hd ad hj))
    exact ⟨fun _ i ↦ cells_mono s (sj i),fun _ i ↦ s (gj _ i)⟩
  intro R hR sub i hi
  obtain ⟨rm,_,rc⟩ := (mem_cntSubsetsIn (cells_mem wm)).mp hR
  have j := (mem_cntSubsetsIn (cells_mem tm)).mpr ⟨rm,sub,rc⟩
  have z := ZFSet.pair_mem_prod.mpr ⟨j,hi⟩
  constructor
  · rintro ⟨θ,hθ,h⟩
    obtain ⟨w,hw,r⟩ := eb _ z ⟨θ,hθ,by
      intro R' _ i' _ eq
      obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp eq
      exact h⟩
    exact ⟨w,older hδ ed (older he be hw),r _ j _ hi rfl⟩
  rintro θ hθ ⟨α,hα,h⟩
  obtain ⟨w,hw,r⟩ := ec _ (ZFSet.pair_mem_prod.mpr ⟨z,hθ⟩) ⟨α,hα,by
    intro R' _ i' _ θ' _ eq
    obtain ⟨eq2,rfl⟩ := ZFSet.pair_inj.mp eq
    obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp eq2
    exact h⟩
  exact ⟨w,older hδ ed (older he ce hw),r _ j _ hi _ hθ rfl⟩

private def Fence (M : Set Z) [TransitiveModel M] (f g γ : Z) :=
  ∀ I ∈ cntSubsetsIn M (W M), I ⊆ γ → ∃ u ∈ γ, I ⊆ u ∧ ∃ v ∈ γ, Step M f g u v

private theorem fence_def (fm : f ∈ M) (gm : g ∈ M) : Definable1 M (Fence M f g) := by
  have cm := cntSubsetsIn_mem (aleph2In_mem (M := M))
  unfold Fence
  zfdef [step_def fm gm]

private theorem fence_above (ch : CHIn M) (h : ListData M f g) (ha : α ∈ W M) :
    ∃ γ ∈ W M, α ∈ γ ∧ Fence M f g γ := by
  have wm := aleph2In_mem (M := M)
  have am := trans wm ha
  have cm := cntSubsetsIn_mem wm
  obtain ⟨b,bm,bf,w⟩ := exists_selector_of_definable cm wm
    (P := fun I v ↦ ∃ u ∈ W M, α ∈ u ∧ I ⊆ u ∧ Step M f g u v)
    (by zfdef [step_def h.fm h.gm]) fun I hI ↦ by
    obtain ⟨j,hj,k⟩ := major hI
    obtain ⟨u,hu,au,ju⟩ := combined ha hj
    obtain ⟨v,hv,s⟩ := step_exists ch h hu
    exact ⟨v,hv,u,hu,au,fun _ i ↦ older hu ju (k i),s⟩
  obtain ⟨γ,hγ,cl⟩ := CohenSymmetry.closed_cut ch bm bf
  refine ⟨γ,hγ,?_,?_⟩
  · have emp := (mem_cntSubsetsIn wm).mpr ⟨empty_mem _,ZFSet.empty_subset _,isCountableIn_empty⟩
    obtain ⟨u,hu,e,_,s⟩ := w _ emp
    exact older hγ (older hγ (cl _ emp (ZFSet.empty_subset _)) s.1) e
  intro I hI sub
  obtain ⟨u,hu,_,e,s⟩ := w _ hI
  have hi := cl _ hI sub
  exact ⟨u,older hγ hi s.1,e,_,hi,s⟩

private theorem fence_bound (h : Fence M f g γ) (hγ : γ ∈ W M)
    (hr : R ∈ cntSubsetsIn M (cells γ)) :
    ∃ u ∈ γ, R ⊆ cells u ∧ ∃ v ∈ γ, Step M f g u v := by
  have wm := aleph2In_mem (M := M)
  have gm := trans wm hγ
  obtain ⟨I,hI,si⟩ := keys gm hr
  obtain ⟨im,isub,ic⟩ := (mem_cntSubsetsIn gm).mp hI
  obtain ⟨u,hu,su,v,hv,w⟩ := h _ ((mem_cntSubsetsIn wm).mpr
    ⟨im,fun _ j ↦ below hγ (isub j),ic⟩) isub
  exact ⟨u,hu,fun _ j ↦ cells_mono su (si j),v,hv,w⟩

private def Root (f α γ : Z) :=
  apply f α ∩ cells γ

private theorem root_mem (h : ListData M f g) (ha : α ∈ W M) (hc : γ ∈ W M) :
    Root f α γ ∈ cntSubsetsIn M (cells γ) := by
  have wm := aleph2In_mem (M := M)
  obtain ⟨sm,_,sc⟩ := (mem_cntSubsetsIn (cells_mem wm)).mp (h.sets _ ha)
  have cm := cells_mem (trans wm hc)
  have rm := inter_mem sm cm
  exact (mem_cntSubsetsIn cm).mpr ⟨rm,fun _ i ↦ (ZFSet.mem_inter.mp i).2,
    isCountableIn_of_subset rm sm (fun _ i ↦ (ZFSet.mem_inter.mp i).1) sc⟩

private theorem fence_step (h : Fence M f g γ) (hγ : γ ∈ W M) (ha : α ∈ γ) :
    ∃ u ∈ γ, α ∈ u ∧ ∃ v ∈ γ, Step M f g u v := by
  have am := trans aleph2In_mem (below hγ ha)
  obtain ⟨u,hu,j,w⟩ := h {α} ((mem_cntSubsetsIn aleph2In_mem).mpr
    ⟨singleton_mem am,fun _ i ↦ ZFSet.mem_singleton.mp i ▸ below hγ ha,
      isCountableIn_singleton am⟩) (fun _ i ↦ ZFSet.mem_singleton.mp i ▸ ha)
  exact ⟨u,hu,j (ZFSet.mem_singleton.mpr rfl),w⟩

private theorem fence_join (h : Fence M f g γ) (hγ : γ ∈ W M) (a : α ∈ γ) (b : β ∈ γ) :
    ∃ u ∈ γ, α ∈ u ∧ β ∈ u := by
  obtain ⟨m,hm,ma,-⟩ := fence_step h hγ a
  obtain ⟨n,hn,nb,-⟩ := fence_step h hγ b
  rcases ZFSet.IsOrdinal.mem_trichotomous ((isOrdinal_aleph2In.mem hγ).mem hm)
      ((isOrdinal_aleph2In.mem hγ).mem hn) with e|e|e
  · exact ⟨_,hn,older (below hγ hn) e ma,nb⟩
  · subst m
    exact ⟨_,hn,ma,nb⟩
  exact ⟨_,hm,ma,older (below hγ hm) e nb⟩

private structure Match (f α β γ δ θ : Z) : Prop where
  αδ : α ∈ δ
  θδ : θ ∈ δ
  γθ : γ ∈ θ
  θα : θ ∈ α
  all : apply f α ⊆ cells δ
  trim : Root f β δ ⊆ cells θ
  left : Root f α θ ⊆ Root f β γ
  right : Root f β γ ⊆ apply f α

private theorem reflect (h : ListData M f g) (hβ : β ∈ W M) (hδ : δ ∈ β)
    (hγ : γ ∈ δ) (a : Fence M f g γ) (b : Fence M f g δ) (hi : i ∈ Ω)
    (hg : apply (apply g β) i ∉ γ) {j : Z} (hj : j ∈ δ) :
    ∃ α θ, Match f α β γ δ θ ∧ j ∈ α ∧ apply (apply g α) i ≠ apply (apply g β) i := by
  have dw := below hβ hδ
  have gw := below dw hγ
  have mw := aleph2In_mem (M := M)
  let R := Root f β γ
  obtain ⟨w,hw,sw,v,hv,s⟩ := fence_bound a gw (root_mem h hβ gw)
  obtain ⟨rm,rs,rc⟩ := (mem_cntSubsetsIn (cells_mem (trans mw gw))).mp (root_mem h hβ gw)
  have r : R ∈ cntSubsetsIn M (cells (W M)) := (mem_cntSubsetsIn (cells_mem mw)).mpr
    ⟨rm,fun _ i ↦ cells_mono (below gw) (rs i),rc⟩
  have go : ZFSet.IsOrdinal (apply (apply g β) i) :=
    isOrdinal_aleph2In.mem (apply_mem_codomain
      ((mem_funsIn omega_mem mw).mp (h.labels _ hβ)).2 hi)
  have always (t) (ht : t ∈ W M) : ∃ α ∈ W M, Ask f g R i t α := by
    by_contra! ne
    obtain ⟨m,hm,fail⟩ := (s.2.2 _ r sw _ hi).1 ⟨t,ht,ne⟩
    have mg := older gw hv hm
    have mg' : m ∈ apply (apply g β) i := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem gw) go with e|e|e
      · exact go.isTransitive _ e mg
      · rwa [← e]
      exact (hg e).elim
    exact fail _ hβ ⟨older hβ hδ (older dw hγ mg),mg',fun _ h ↦ (ZFSet.mem_inter.mp h).1,
      fun _ x y ↦ ZFSet.mem_inter.mpr ⟨x,cells_mono (older gw mg) y⟩⟩
  obtain ⟨u,hu,su,-⟩ := fence_bound b dw (root_mem h hβ dw)
  obtain ⟨t,ht,tg,tj⟩ := fence_join b dw hγ hj
  obtain ⟨l,hl,lt,lu⟩ := fence_join b dw ht hu
  obtain ⟨θ,hθ,θl,θg⟩ : ∃ θ ∈ δ, l ∈ θ ∧
      (apply (apply g β) i ∈ δ → apply (apply g β) i ∈ θ) := by
    by_cases e : apply (apply g β) i ∈ δ
    · obtain ⟨θ,hθ,h₁,h₂⟩ := fence_join b dw hl e
      exact ⟨θ,hθ,h₁,fun _ ↦ h₂⟩
    obtain ⟨θ,hθ,h₁,-⟩ := fence_step b dw hl
    exact ⟨θ,hθ,h₁,fun j ↦ (e j).elim⟩
  have tw := below dw hθ
  have θt := older tw θl lt
  have θγ := older tw θt tg
  obtain ⟨z,hz,zθ,y,hy,e⟩ := fence_step b dw hθ
  have rz : R ⊆ cells z := fun _ i ↦ cells_mono
    (older (below dw hz) (older (below dw hz) zθ θγ)) (rs i)
  obtain ⟨α,ha,θα,ga,sa,at'⟩ := (e.2.2 _ r rz _ hi).2 θ zθ (always _ tw)
  have ad := older dw hy ha
  obtain ⟨z,hz,az,y,hy,e⟩ := fence_step b dw ad
  have aa := e.2.1 α az
  refine ⟨α,θ,⟨ad,hθ,θγ,θα,fun _ m ↦ cells_mono (older dw hy) (aa.1 m),
    fun _ m ↦ cells_mono (older tw (older tw θl lu)) (su m),
    fun _ m ↦ at' _ (ZFSet.mem_inter.mp m).1 (ZFSet.mem_inter.mp m).2,sa⟩,
    older (below dw ad) θα (older tw θt tj),fun eq ↦ ?_⟩
  have ge := θg (eq ▸ older dw hy (aa.2 _ hi))
  rw [eq] at ga
  exact ZFSet.mem_irrefl _ (go.isTransitive _ ga ge)

end TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry.Ground

end

/-! ## Ladders and large compatible sets -/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry.Ground

open Forcing Forcing.TransitiveModel
open FarRelationRows (fst snd fst_mem snd_mem definable_fst definable_snd)

local notation "Ω" => (ZFSet.omega : Z)
local notation "P₂" => ZFSet.pair
local notation "×ₛ" => ZFSet.prod

variable {M : Set Z} [TransitiveModel M] {D : Scope M}
variable {p q r u v t x y z a b c n k S T L B e d : Z}

variable {α β γ δ θ i f g R I Y : Z}

private def Climbs (α f : Z) := (∀ i ∈ Ω, apply f i ∈ α) ∧
  ∀ γ ∈ α, ∃ m ∈ Ω, ∀ i ∈ Ω, apply f i ∈ γ → i ∈ m

private def Reach (M : Set Z) [TransitiveModel M] (α : Z) :=
  ∃ f ∈ funsIn M Ω (W M), Climbs α f

private structure Guide (M : Set Z) [TransitiveModel M] (L : Z) : Prop where
  mem : L ∈ M
  bound : ∀ α ∈ W M, ∀ γ ∈ α, ∃ m ∈ Ω, ∀ i ∈ Ω, apply L (P₂ α i) ∈ γ → i ∈ m
  openAt : ∀ α ∈ W M, Reach M α → ∀ i ∈ Ω, apply L (P₂ α i) ∈ α

private theorem guide_exists (M : Set Z) [TransitiveModel M] : ∃ L, Guide M L := by
  have wm := aleph2In_mem (M := M)
  have fm := funsIn_mem omega_mem wm
  obtain ⟨f,hf,ff,w⟩ := exists_selector_of_definable wm fm
    (P := fun α s ↦ Climbs α s ∨ (¬ Reach M α ∧ ∀ i ∈ Ω, apply s i = α))
    (by unfold Reach Climbs; zfdef) fun α ha ↦ by
    by_cases h : Reach M α
    · obtain ⟨s,hs,g⟩ := h
      exact ⟨s,hs,.inl g⟩
    have am := trans wm ha
    obtain ⟨s,sm,sf,sh⟩ := exists_selector_of_definable omega_mem wm
      (P := fun _ x ↦ x = α) (by zfdef) fun _ _ ↦ ⟨_,ha,rfl⟩
    exact ⟨s,(mem_funsIn omega_mem wm).mpr ⟨sm,sf⟩,.inr ⟨h,sh⟩⟩
  obtain ⟨L,lm,_,lv⟩ := exists_selector_of_definable (prod_mem wm omega_mem) wm
    (P := fun z x ↦ ∀ α ∈ W M, ∀ i ∈ Ω, z = P₂ α i → x = apply (apply f α) i)
    (by zfdef) fun z hz ↦ by
    obtain ⟨α,ha,i,hi,rfl⟩ := ZFSet.mem_prod.mp hz
    have ff' := ((mem_funsIn omega_mem wm).mp (apply_mem_codomain ff ha)).2
    refine ⟨_,apply_mem_codomain ff' hi,fun b _ j _ e ↦ ?_⟩
    obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp e
    rfl
  have eq {α i} (ha : α ∈ W M) (hi : i ∈ Ω) :
      apply L (P₂ α i) = apply (apply f α) i :=
    lv _ (ZFSet.pair_mem_prod.mpr ⟨ha,hi⟩) _ ha _ hi rfl
  refine ⟨L,lm,?_,?_⟩
  · intro α ha γ hg
    rcases w _ ha with s|s
    · obtain ⟨m,hm,e⟩ := s.2 _ hg
      exact ⟨m,hm,fun _ i y ↦ e _ i (eq ha i ▸ y)⟩
    refine ⟨_,ZFSet.omega_zero,fun i hi e ↦ ?_⟩
    rw [eq ha hi,s.2 _ hi] at e
    exact (ZFSet.mem_irrefl _ (older ha hg e)).elim
  intro α ha r i hi
  rw [eq ha hi]
  exact ((w _ ha).resolve_right (fun s ↦ s.1 r)).1 _ hi

private theorem above (ch : CHIn M) (h : ListData M f g) (ha : α ∈ W M) :
    ∃ β ∈ W M, α ∈ β ∧ Reach M β ∧ ∀ j ∈ β, ∃ δ ∈ β, j ∈ δ ∧ Fence M f g δ := by
  have wm := aleph2In_mem (M := M)
  obtain ⟨s,sm,sf,h0,hs⟩ := exists_sequence_of_definable wm ha
    (R := fun _ x y ↦ x ∈ y ∧ Fence M f g y) (by zfdef [fence_def h.fm h.gm])
    fun _ _ _ hy ↦ fence_above ch h hy
  let β := ZFSet.sUnion (ran s)
  have reg := isRegularCardinalIn_alephNatIn (M := M) 1
  obtain ⟨b,hb,eb⟩ := reg.1.2.2 _ reg.2 _ sm sf
  have bw : β ∈ W M := sUnion_ran_mem_of_bound isOrdinal_aleph2In hb sf eb
  have ss (i) (hi : i ∈ Ω) : apply s i ∈ β :=
    ZFSet.mem_sUnion.mpr ⟨_,mem_ran.mpr ⟨_,pair_apply_mem_of_isFunc sf
      (ZFSet.omega_succ hi)⟩,(hs i hi).1⟩
  have st (i) : apply s (zfNat i) ∈ apply s (zfNat (i + 1)) := (hs _ (zfNat_mem_omega i)).1
  have inc (i j : ℕ) (e : i ≤ j) : apply s (zfNat i) ⊆ apply s (zfNat j) := by
    induction e with
    | refl => exact fun _ h ↦ h
    | step h ih =>
      exact fun _ i ↦ older (apply_mem_codomain sf (zfNat_mem_omega _)) (st _) (ih i)
  refine ⟨_,bw,h0 ▸ ss _ ZFSet.omega_zero,⟨s,(mem_funsIn omega_mem wm).mpr
    ⟨sm,sf⟩,ss,?_⟩,?_⟩
  · intro x hx
    obtain ⟨y,hy,xy⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨i,hi,rfl⟩ := (CohenSymmetry.range_iff sf).mp hy
    obtain ⟨m,rfl⟩ := mem_omega_iff.mp hi
    refine ⟨_,zfNat_mem_omega m,fun j hj e ↦ ?_⟩
    obtain ⟨n,rfl⟩ := mem_omega_iff.mp hj
    apply zfNat_mem_iff.mpr
    by_contra! le
    exact ZFSet.mem_irrefl _ (older (apply_mem_codomain sf hj) (inc _ _ le xy) e)
  intro j hj
  obtain ⟨y,hy,jy⟩ := ZFSet.mem_sUnion.mp hj
  obtain ⟨i,hi,rfl⟩ := (CohenSymmetry.range_iff sf).mp hy
  exact ⟨_,ss _ (ZFSet.omega_succ hi),
    older (apply_mem_codomain sf (ZFSet.omega_succ hi)) (hs _ hi).1 jy,(hs _ hi).2⟩

variable {P C K j : Z}

private structure Batch (D : Scope M) (P C K : Z) : Prop where
  pm : P ∈ M
  cm : C ∈ M
  km : K ∈ M
  legal : ∀ α ∈ W M, Legal D (apply P α)
  colors : ∀ α ∈ W M, ∀ t ∈ tags (apply P α), apply (apply C α) t ∈ Ω
  limits : ∀ α ∈ W M, ∀ i ∈ Ω, apply (apply K α) i ∈ Ω

private structure Coding (M : Set Z) [TransitiveModel M] (P j : Z) : Prop where
  jm : j ∈ M
  inj : ∃ I ∈ M, IsInjection I (W M) j ∧ ∀ α ∈ W M, tags (apply P α) ⊆ I

private theorem coding (h : Batch D P C K) : ∃ j, Coding M P j := by
  have wm := aleph2In_mem (M := M)
  have pm := h.pm
  obtain ⟨s,sm,sf,es⟩ := exists_selector_of_definable wm (cntSubsetsIn_mem hm)
    (P := fun α T ↦ T = tags (apply P α)) (by
      unfold tags
      zfdef [definable_fst (V := M),definable_snd (V := M)]; exact fun _ ↦ fst_mem)
    fun α ha ↦ ⟨_,(h.legal _ ha).raw.2.1,rfl⟩
  obtain ⟨j,jm,ji⟩ := hasInjectionIn_sUnion_of_indexed_card wm isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2) wm (hasInjectionIn_refl wm) sm (isFunction_of_isFunc sf)
    (dom_eq_of_isFunc sf) (fun α ha ↦ by
      rw [es _ ha]
      obtain ⟨tm,_,tc⟩ := (h.legal _ ha).rows
      exact hasInjectionIn_trans tm omega_mem wm tc
        (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2)))
  exact ⟨j,jm,_,sUnion_mem (ran_mem sm),ji,fun α ha _ ht ↦
    ZFSet.mem_sUnion.mpr ⟨_,(CohenSymmetry.range_iff sf).mpr ⟨α,ha,es _ ha⟩,ht⟩⟩

private def token (x y : Z) (m : ℕ) (n : Z) := P₂ (P₂ x y) (P₂ (zfNat m) n)

private def Note (p c k j z : Z) :=
  (∃ x ∈ verts p, ∃ y ∈ verts p, z = token x y 0 (lev p x y)) ∨
  (∃ t ∈ tags p, ∃ x ∈ verts p, z = token (apply j t) x 1 (cut p t x)) ∨
  (∃ t ∈ tags p, z = token (apply j t) (apply j t) 2 (apply c t)) ∨
  ∃ i ∈ Ω, z = token i i 3 (apply k i)

private theorem token_mem {m : ℕ} :
    token x y m n ∈ cells T ↔ (x ∈ T ∧ y ∈ T) ∧ n ∈ Ω := by
  simp only [token,cells,ZFSet.pair_mem_prod,zfNat_mem_omega,true_and]

private theorem notes (h : Batch D P C K) (e : Coding M P j) :
    ∃ f ∈ M, (∀ α ∈ W M, apply f α ∈ cntSubsetsIn M (cells (W M))) ∧
      ∀ α ∈ W M, ∀ z, z ∈ apply f α ↔ Note (apply P α) (apply C α) (apply K α) j z := by
  have wm := aleph2In_mem (M := M)
  have cm := cells_mem wm
  have pm := h.pm
  have cm' := h.cm
  have km := h.km
  have jm := e.jm
  have z0 := trans (omega_mem (M := M)) (zfNat_mem_omega 0)
  have z1 := trans (omega_mem (M := M)) (zfNat_mem_omega 1)
  have z2 := trans (omega_mem (M := M)) (zfNat_mem_omega 2)
  have z3 := trans (omega_mem (M := M)) (zfNat_mem_omega 3)
  let N (α) := Note (apply P α) (apply C α) (apply K α) j
  have hd : Definable2 M N := by
    unfold N Note token lev cut verts tags levels cuts
    zfdef [definable_fst (V := M),definable_snd (V := M)] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  obtain ⟨I,im,ji,sub⟩ := e.inj
  have cover (α) (ha : α ∈ W M) : ∃ U ∈ cntSubsetsIn M (W M), ∀ z, N α z → z ∈ cells U := by
    have l := h.legal _ ha
    obtain ⟨vm,vs,vc⟩ := l.vertices
    obtain ⟨T,tm,ts,tc,tw⟩ := exists_isCountableIn_image jm ji.1 wm l.rows.1
      (sub _ ha) l.rows.2.2
    let U := (verts (apply P α) ∪ T) ∪ Ω
    have a {x} (hx : x ∈ verts (apply P α)) : x ∈ U :=
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hx)))
    have b {t} (ht : t ∈ tags (apply P α)) : apply j t ∈ U :=
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
        (.inr (tw _ ht _ (pair_apply_mem_of_isFunc ji.1 (sub _ ha ht))))))
    refine ⟨U,(mem_cntSubsetsIn wm).mpr ⟨union_mem (union_mem vm tm) omega_mem,?_,
      isCountableIn_union (union_mem vm tm) omega_mem (isCountableIn_union vm tm vc tc)
        isCountableIn_omega⟩,?_⟩
    · intro x hx
      rcases ZFSet.mem_union.mp hx with hx|hx
      · exact (ZFSet.mem_union.mp hx).elim (fun i ↦ vs i) (fun i ↦ ts i)
      exact omega_subset_alephNatIn 2 hx
    rintro z (⟨x,hx,y,hy,rfl⟩|⟨t,ht,x,hx,rfl⟩|⟨t,ht,rfl⟩|⟨i,hi,rfl⟩)
    · exact token_mem.mpr ⟨⟨a hx,a hy⟩,l.lnat hx hy⟩
    · exact token_mem.mpr ⟨⟨b ht,a hx⟩,l.knat ht hx⟩
    · exact token_mem.mpr ⟨⟨b ht,b ht⟩,h.colors _ ha _ ht⟩
    exact token_mem.mpr ⟨⟨ZFSet.mem_union.mpr (.inr hi),ZFSet.mem_union.mpr (.inr hi)⟩,
      h.limits _ ha _ hi⟩
  obtain ⟨f,fm,ff,ef⟩ := exists_selector_of_definable wm (cntSubsetsIn_mem cm)
    (P := fun α S ↦ ∀ z ∈ cells (W M), z ∈ S ↔ N α z) (by zfdef [hd]) fun α ha ↦ by
    obtain ⟨U,hu,c⟩ := cover _ ha
    obtain ⟨um,us,uc⟩ := (mem_cntSubsetsIn wm).mp hu
    have m := sep_mem_of_definable (show Definable1 M (N α) from (hd.spec (trans wm ha))) cm
    refine ⟨_,(mem_cntSubsetsIn cm).mpr ⟨m,ZFSet.sep_subset,isCountableIn_of_subset m
      (cells_mem um) (fun _ i ↦ c _ (ZFSet.mem_sep.mp i).2) ?_⟩,fun _ i ↦
        ZFSet.mem_sep.trans (and_iff_right i)⟩
    exact isCountableIn_prod (prod_mem um um) (prod_mem omega_mem omega_mem)
      (isCountableIn_prod um um uc uc)
      (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega)
  refine ⟨f,fm,fun _ i ↦ apply_mem_codomain ff i,fun α ha z ↦ ⟨fun i ↦ ?_,fun i ↦ ?_⟩⟩
  · exact (ef _ ha _ (((mem_cntSubsetsIn cm).mp (apply_mem_codomain ff ha)).2.1 i)).mp i
  obtain ⟨U,hu,c⟩ := cover _ ha
  exact (ef _ ha _ (cells_mono ((mem_cntSubsetsIn wm).mp hu).2.1 (c _ i))).mpr i

end TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry.Ground

end

/-! ## Recovering matching records -/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry.Ground

open Forcing Forcing.TransitiveModel
open FarRelationRows (fst snd fst_mem snd_mem definable_fst definable_snd)

local notation "Ω" => (ZFSet.omega : Z)
local notation "P₂" => ZFSet.pair
local notation "×ₛ" => ZFSet.prod

variable {M : Set Z} [TransitiveModel M] {D : Scope M}
variable {p q r u v t x y z a b c n k S T L B e d : Z}

variable {α β γ δ θ i f g R I Y : Z}
variable {P C K j : Z}

private theorem token_eq {m l : ℕ} :
    token x y m n = token a b l c ↔ (x = a ∧ y = b) ∧ m = l ∧ n = c := by
  unfold token
  rw [ZFSet.pair_inj,ZFSet.pair_inj,ZFSet.pair_inj,zfNat_injective.eq_iff]

private theorem decode0 (w : Note p c k j (token x y 0 n)) :
    x ∈ verts p ∧ y ∈ verts p ∧ n = lev p x y := by
  simp only [Note,token_eq] at w
  rcases w with ⟨a,h,b,g,⟨rfl,rfl⟩,_,rfl⟩|⟨_,_,_,_,_,h,_⟩|⟨_,_,_,h,_⟩|⟨_,_,_,h,_⟩
  · exact ⟨h,g,rfl⟩
  all_goals contradiction

private theorem decode1 (w : Note p c k j (token (apply j t) x 1 n))
    (h : ∀ u ∈ tags p, apply j t = apply j u → t = u) :
    t ∈ tags p ∧ x ∈ verts p ∧ n = cut p t x := by
  simp only [Note,token_eq] at w
  rcases w with ⟨_,_,_,_,_,e,_⟩|⟨a,ha,b,hb,⟨e,rfl⟩,_,rfl⟩|⟨_,_,_,e,_⟩|⟨_,_,_,e,_⟩
  · contradiction
  · rw [h _ ha e]
    exact ⟨ha,hb,rfl⟩
  all_goals contradiction

private theorem decode2 (w : Note p c k j (token (apply j t) (apply j t) 2 n))
    (h : ∀ u ∈ tags p, apply j t = apply j u → t = u) :
    t ∈ tags p ∧ n = apply c t := by
  simp only [Note,token_eq] at w
  rcases w with ⟨_,_,_,_,_,e,_⟩|⟨_,_,_,_,_,e,_⟩|⟨a,ha,⟨e,_⟩,_,rfl⟩|⟨_,_,_,e,_⟩
  · contradiction
  · contradiction
  · rw [h _ ha e]
    exact ⟨ha,rfl⟩
  contradiction

private theorem decode3 (w : Note p c k j (token i i 3 n)) : n = apply k i := by
  simp only [Note,token_eq] at w
  rcases w with ⟨_,_,_,_,_,e,_⟩|⟨_,_,_,_,_,e,_⟩|⟨_,_,_,e,_⟩|⟨a,_,⟨rfl,_⟩,_,rfl⟩
  · contradiction
  · contradiction
  · contradiction
  rfl

private theorem limited (h : Legal D p) (l : Guide M D.L)
    (hx : x ∈ verts p) (hu : u ∈ x) (su : S ⊆ u) (sp : S ⊆ verts p) : Bounded p x S := by
  obtain ⟨m,hm,b⟩ := l.bound _ (h.vsub hx) _ hu
  obtain ⟨j,hj,jz,jm⟩ := bound_join ZFSet.omega_zero hm
  refine ⟨_,ZFSet.omega_succ hj,fun y hy ↦ ?_⟩
  have yt := su hy
  have yx := older (h.vsub hx) hu yt
  have yp : y ∈ verts p := sp hy
  have zero : ∅ ∈ insert j j := ZFSet.mem_insert_iff.mpr (.inr jz)
  constructor
  · rcases h.ok hx yp with z|e
    · rwa [z]
    exact (ZFSet.mem_irrefl _ (older (h.vsub hx) yx e.1)).elim
  rcases h.ok yp hx with z|e
  · rwa [z]
  have e' := b _ (h.lnat yp hx) (older (below (h.vsub hx) hu) yt e.2)
  exact ZFSet.mem_insert_iff.mpr (.inr ((isOrdinal_omega.mem hj).isTransitive _ jm e'))

private structure Traces (D : Scope M) (P C K j f g : Z) : Prop where
  batch : Batch D P C K
  code : Coding M P j
  data : ListData M f g
  read : ∀ α ∈ W M, ∀ z, z ∈ apply f α ↔ Note (apply P α) (apply C α) (apply K α) j z

private structure Twin (P C K α β : Z) : Prop where
  agree : Agree (apply P α) (apply P β)
  outside : α ∉ verts (apply P β) ∧ β ∉ verts (apply P α)
  colors : ∀ t ∈ tags (apply P α), t ∈ tags (apply P β) →
    apply (apply C α) t = apply (apply C β) t
  equal : ∀ i ∈ Ω, apply (apply K α) i = apply (apply K β) i

private theorem twins (l : Guide M D.L) (h : Traces D P C K j f g) (hβ : β ∈ W M)
    (hδ : δ ∈ β) (hγ : γ ∈ δ) (hg : Ω ∈ γ) (w : Fence M f g γ)
    (pair : Match f α β γ δ θ) : Twin P C K α β := by
  let p := apply P α
  let q := apply P β
  have dw := below hβ hδ
  have gw := below dw hγ
  have tw := below dw pair.θδ
  have aw := below dw pair.αδ
  have hp : Legal D p := h.batch.legal _ aw
  have hq : Legal D q := h.batch.legal _ hβ
  have ra := h.read _ aw
  have rb := h.read _ hβ
  have ta {x} (hx : x ∈ verts p) :
      token x x 0 (lev p x x) ∈ apply f α := (ra _).mpr (.inl ⟨x,hx,x,hx,rfl⟩)
  have tb {x} (hx : x ∈ verts q) :
      token x x 0 (lev q x x) ∈ apply f β := (rb _).mpr (.inl ⟨x,hx,x,hx,rfl⟩)
  have shared {x n m : Z} {a b : ℕ} (i : token x x a n ∈ apply f α)
      (i' : token x x b m ∈ apply f β) (hm : m ∈ Ω) :
      token x x a n ∈ Root f β γ := by
    have d := (token_mem.mp (pair.all i)).1
    have e := (token_mem.mp (pair.trim (ZFSet.mem_inter.mpr
      ⟨i',token_mem.mpr ⟨d,hm⟩⟩))).1
    exact pair.left (ZFSet.mem_inter.mpr ⟨i,token_mem.mpr ⟨e,(token_mem.mp (pair.all i)).2⟩⟩)
  have cg {x} (a : x ∈ verts p) (b : x ∈ verts q) : x ∈ γ :=
    (token_mem.mp (ZFSet.mem_inter.mp (shared (ta a) (tb b) (hq.lnat b b))).2).1.1
  have tag {t} (a : t ∈ tags p) (b : t ∈ tags q) : apply j t ∈ γ := by
    have a' : token (apply j t) (apply j t) 2 (apply (apply C α) t) ∈ apply f α :=
      (ra _).mpr (.inr (.inr (.inl ⟨t,a,rfl⟩)))
    have b' : token (apply j t) (apply j t) 2 (apply (apply C β) t) ∈ apply f β :=
      (rb _).mpr (.inr (.inr (.inl ⟨t,b,rfl⟩)))
    exact (token_mem.mp (ZFSet.mem_inter.mp (shared a' b'
      (h.batch.colors _ hβ _ b))).2).1.1
  have ap {x} (a : x ∈ verts p) (ng : x ∉ verts q) : x ∉ γ := by
    intro xg
    have xt := older tw pair.γθ xg
    have t := pair.left (ZFSet.mem_inter.mpr ⟨ta a,token_mem.mpr ⟨⟨xt,xt⟩,hp.lnat a a⟩⟩)
    exact ng (decode0 ((rb _).mp (ZFSet.mem_inter.mp t).1)).1
  have bp {x} (a : x ∈ verts q) (ng : x ∉ verts p) : x ∉ γ := by
    intro xg
    have t := pair.right (ZFSet.mem_inter.mpr ⟨tb a,token_mem.mpr ⟨⟨xg,xg⟩,hq.lnat a a⟩⟩)
    exact ng (decode0 ((ra _).mp t)).1
  obtain ⟨u,hu,sub,-⟩ := fence_bound w gw (root_mem h.data hβ gw)
  have prior {x} (xw : x ∈ W M) (xg : x ∉ γ) : u ∈ x := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem xw)
        (isOrdinal_aleph2In.mem gw) with i|i|i
    · exact (xg i).elim
    · rwa [i]
    exact older xw i hu
  have cu {x} (a : x ∈ verts p) (b : x ∈ verts q) : x ∈ u :=
    (token_mem.mp (sub (shared (ta a) (tb b) (hq.lnat b b)))).1.1
  obtain ⟨I,_,inj,isub⟩ := h.code.inj
  have ji {t} (a : t ∈ tags q) : ∀ t' ∈ tags p, apply j t = apply j t' → t = t' :=
    fun _ b ↦ inj.apply_inj (isub _ hβ a) (isub _ aw b)
  refine ⟨⟨?_,?_,?_,?_⟩,⟨?_,?_⟩,?_,?_⟩
  · intro x a b y d e
    have r := pair.right (ZFSet.mem_inter.mpr
      ⟨(rb (token x y 0 (lev q x y))).mpr (.inl ⟨x,b,y,e,rfl⟩),
        token_mem.mpr ⟨⟨cg a b,cg d e⟩,hq.lnat b e⟩⟩)
    exact (decode0 ((ra _).mp r)).2.2.symm
  · intro t a b x d e
    have r := pair.right (ZFSet.mem_inter.mpr
      ⟨(rb (token (apply j t) x 1 (cut q t x))).mpr (.inr (.inl ⟨t,b,x,e,rfl⟩)),
        token_mem.mpr ⟨⟨tag a b,cg d e⟩,hq.knat b e⟩⟩)
    exact (decode1 ((ra _).mp r) (ji b)).2.2.symm
  · intro x a b
    exact limited hp l a (prior (hp.vsub a) (ap a b))
      (fun _ i ↦ cu (ZFSet.mem_inter.mp i).1 (ZFSet.mem_inter.mp i).2)
      (fun _ i ↦ (ZFSet.mem_inter.mp i).1)
  · intro x a b
    exact limited hq l a (prior (hq.vsub a) (bp a b))
      (fun _ i ↦ cu (ZFSet.mem_inter.mp i).2 (ZFSet.mem_inter.mp i).1)
      (fun _ i ↦ (ZFSet.mem_inter.mp i).1)
  · intro a
    have t := token_mem.mp (pair.trim (ZFSet.mem_inter.mpr ⟨tb a,
      token_mem.mpr ⟨⟨pair.αδ,pair.αδ⟩,hq.lnat a a⟩⟩))
    exact ZFSet.mem_irrefl _ (older aw pair.θα t.1.1)
  · intro a
    exact ZFSet.mem_irrefl _ (older hβ hδ (token_mem.mp (pair.all (ta a))).1.1)
  · intro t a b
    have r := pair.right (ZFSet.mem_inter.mpr
      ⟨(rb (token (apply j t) (apply j t) 2 (apply (apply C β) t))).mpr
        (.inr (.inr (.inl ⟨t,b,rfl⟩))),token_mem.mpr
          ⟨⟨tag a b,tag a b⟩,h.batch.colors _ hβ _ b⟩⟩)
    exact (decode2 ((ra _).mp r) (ji b)).2.symm
  intro i hi
  have ig := older gw hg hi
  have r := pair.right (ZFSet.mem_inter.mpr
    ⟨(rb (token i i 3 (apply (apply K β) i))).mpr (.inr (.inr (.inr ⟨i,hi,rfl⟩))),
      token_mem.mpr ⟨⟨ig,ig⟩,h.batch.limits _ hβ _ hi⟩⟩)
  exact (decode3 ((ra _).mp r)).symm

private def LargeLabels (M : Set Z) [TransitiveModel M] (g : Z) :=
  ∀ γ ∈ W M, ∃ μ ∈ W M, ∀ β ∈ W M, μ ∈ β → ∃ i ∈ Ω, apply (apply g β) i ∉ γ

private theorem bridge_indices (ch : CHIn M) (l : Guide M D.L) (h : Batch D P C K)
    (gm : g ∈ M) (gl : ∀ α ∈ W M, apply g α ∈ funsIn M Ω (W M))
    (hl : LargeLabels M g) :
    ∃ α ∈ W M, ∃ β ∈ W M, ∃ i ∈ Ω, α ∈ β ∧ Twin P C K α β ∧
      apply (apply g α) i ≠ apply (apply g β) i ∧
      apply D.L (P₂ β (insert (apply (apply K β) i) (apply (apply K β) i))) ∈ α := by
  obtain ⟨j,hj⟩ := coding h
  obtain ⟨f,fm,s,r⟩ := notes h hj
  have t : Traces D P C K j f g := ⟨h,hj,⟨fm,gm,s,gl⟩,r⟩
  obtain ⟨γ,hγ,og,hg⟩ := fence_above ch t.data (isRegularCardinalIn_alephNatIn (M := M) 1).2
  obtain ⟨μ,hμ,m⟩ := hl _ hγ
  obtain ⟨a,ha,ga,ma⟩ := combined hγ hμ
  obtain ⟨β,hβ,ab,b,cof⟩ := above ch t.data ha
  obtain ⟨i,hi,gi⟩ := m _ hβ (older hβ ab ma)
  have fo := l.openAt _ hβ b _ (ZFSet.omega_succ (h.limits _ hβ _ hi))
  obtain ⟨δ,hδ,yd,d⟩ := cof _ (union_mem_of_isOrdinal (isOrdinal_aleph2In.mem hβ)
    (older hβ ab ga) fo)
  have sub : γ ∪ apply D.L (P₂ β (insert (apply (apply K β) i) (apply (apply K β) i))) ⊆ δ :=
    older (below hβ hδ) yd
  have lt {x : Z} (hx : x ∈ β) (s : x ⊆ δ) : x ∈ δ ∨ x = δ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous ((isOrdinal_aleph2In.mem hβ).mem hx)
        ((isOrdinal_aleph2In.mem hβ).mem hδ) with e|e|e
    · exact .inl e
    · exact .inr e
    exact (ZFSet.mem_irrefl _ (s e)).elim
  obtain ⟨δ',hδ',e,d'⟩ := cof _ hδ
  have lift {x : Z} (hx : x ∈ β) (s : x ⊆ δ) : x ∈ δ' :=
    (lt hx s).elim (fun m ↦ older (below hβ hδ') e m) (fun m ↦ m.symm ▸ e)
  have gd := lift (older hβ ab ga) (fun _ a ↦ sub (ZFSet.mem_union.mpr (.inl a)))
  have jd := lift fo (fun _ a ↦ sub (ZFSet.mem_union.mpr (.inr a)))
  obtain ⟨α,θ,pair,ja,ne⟩ := reflect t.data hβ hδ' gd hg d' hi gi jd
  have aw := below (below hβ hδ') pair.αδ
  exact ⟨α,aw,β,hβ,i,hi,older hβ hδ' pair.αδ,twins l t hβ hδ' gd og hg pair,ne,ja⟩

private theorem cc (ch : CHIn M) (l : Guide M D.L) : HasAleph2CC M (poset D) := by
  intro A am ac
  by_contra small
  obtain ⟨P,pm,pi⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn am aleph1In_mem small
  have mem {x} (hx : x ∈ W M) := apply_mem_codomain pi.1 hx
  have zero (x : Z) : apply ∅ x = ∅ := apply_eq_empty_of_notMem_dom (by simp [mem_dom])
  have h : Batch D P ∅ ∅ := by
    refine ⟨pm,empty_mem _,empty_mem _,fun _ i ↦ ac.1 (mem i),?_,?_⟩ <;>
      intro x _ y _ <;> rw [zero,zero] <;> exact ZFSet.omega_zero
  have wm := aleph2In_mem (M := M)
  obtain ⟨g,gm,gf,ge⟩ := exists_selector_of_definable wm (funsIn_mem omega_mem wm)
    (P := fun α v ↦ ∀ i ∈ Ω, apply v i = α) (by zfdef) fun α ha ↦ by
      have a := trans wm ha
      obtain ⟨v,vm,vf,ve⟩ := exists_selector_of_definable omega_mem wm
        (P := fun _ x ↦ x = α) (by zfdef) fun _ _ ↦ ⟨_,ha,rfl⟩
      exact ⟨v,(mem_funsIn omega_mem wm).mpr ⟨vm,vf⟩,ve⟩
  have hi : LargeLabels M g := by
    intro γ hγ
    refine ⟨_,hγ,fun β hβ m ↦ ⟨_,ZFSet.omega_zero,?_⟩⟩
    rw [ge _ hβ _ ZFSet.omega_zero]
    exact fun e ↦ ZFSet.mem_irrefl _ (older hβ m e)
  obtain ⟨α,ha,β,hb,_,_,ab,t,-⟩ := bridge_indices ch l h gm
    (fun _ i ↦ apply_mem_codomain gf i) hi
  obtain ⟨r,hr,ep,eq⟩ := compat (h.legal _ ha) (h.legal _ hb) t.agree
  refine ac.2 _ (mem ha) _ (mem hb) (fun e ↦ ?_)
    ⟨_,hr,le.mpr ⟨hr,h.legal _ ha,ep⟩,le.mpr ⟨hr,h.legal _ hb,eq⟩⟩
  exact ZFSet.mem_irrefl _ (pi.apply_inj ha hb e ▸ ab)

end TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry.Ground

end

/-! ## Total tables of color witnesses

A name interpreted as a coloring by the chosen generic filter need not
give a color at every vertex in other filters. For each vertex, enlarge
each color's antichain by the same maximal antichain of conditions
incompatible with every proposed color. This supplies dense witnesses
and changes nothing in the chosen filter.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry.Ground

open Forcing Forcing.TransitiveModel
open FarRelationRows (fst snd fst_mem snd_mem definable_fst definable_snd)

local notation "Ω" => (ZFSet.omega : Z)
local notation "P₂" => ZFSet.pair
local notation "×ₛ" => ZFSet.prod

variable {M : Set Z} [TransitiveModel M] {D : Scope M}
variable {p q r u v t x y z a b c n k S T L B e d : Z}

variable {α β γ δ θ i f g R I Y : Z}
variable {P C K j : Z}
variable {N : CTM.{0}} {G : Set Z} {F X Y : Z}

private structure Reads (D : Scope M) (G : Set Z) (F X Y t : Z) : Prop where
  nice : t ∈ funsIn M (×ₛ X Y) (antichainsIn M (poset D))
  read : ∀ x ∈ X, ∀ y ∈ Y, P₂ x y ∈ F ↔ ∃ p ∈ G, Says p t x y

private theorem name {D : Scope N.carrier} (hg : IsGeneric (poset D) G)
    (hx : X ∈ N.carrier) (hy : Y ∈ N.carrier) (hf : F ∈ (N.extend _ hg).carrier) :
    ∃ t, Reads D G F X Y t := by
  obtain ⟨τ,hτ,hτn,rfl⟩ := hf
  have hm := prod_mem hx hy
  obtain ⟨t,ht,-,hr⟩ := ccc_nice_antichain_map N (poset D) hm hτ hτn
  have htf := ((mem_funsIn hm (antichainsIn_mem _)).mp ht).2
  refine ⟨t,ht,fun x xh y yh ↦ ?_⟩
  have hxy := ZFSet.pair_mem_prod.mpr ⟨xh,yh⟩
  refine (hr _ hxy G hg).trans ⟨?_,?_⟩
  · exact fun ⟨p,hp,hpg⟩ ↦ ⟨p,hpg,p,hp,Ext.refl _⟩
  rintro ⟨p,hpg,q,hq,sub⟩
  have hq' := ((mem_antichainsIn _).mp (apply_mem_codomain htf hxy)).2.1 hq
  exact ⟨q,hq,hg.upward hpg hq' (le.mpr ⟨hg.subset hpg,hq',sub⟩)⟩

private theorem name_small (ch : CHIn M) (l : Guide M D.L)
    (h : t ∈ funsIn M (×ₛ (W M) Ω) (antichainsIn M (poset D))) :
    t ∈ H M := by
  have h₂ := aleph2In_mem (M := M)
  have hX := prod_mem h₂ omega_mem
  obtain ⟨ht,hf⟩ := (mem_funsIn hX (antichainsIn_mem (poset D))).mp h
  have hf' := isFunction_of_isFunc hf
  refine hs ht ?_ (hasInjectionIn_trans ht hX h₂
    (hasInjectionIn_of_selector ht hX (P := fun z x ↦ z = P₂ x (apply t x)) (by zfdef)
      (fun z hz ↦ ?_) (fun _ _ _ _ _ _ e e' ↦ e.trans e'.symm))
    (size_product 2 h₂ omega_mem (hasInjectionIn_refl h₂)
      (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2))))
  · intro z hz
    obtain ⟨x,hx,A,ha,rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain ⟨a,ha',b,hb,rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨hm',hant⟩ := (mem_antichainsIn (poset D)).mp ha
    exact hp (hp (hv ha') (hn hb)) (hs hm' (fun _ h ↦ Legal.inH (D := D) (hant.1 h))
      (hasInjectionIn_trans hm' aleph1In_mem h₂ (cc (D := D) ch l _ hm' hant)
        (hasInjectionIn_of_subset aleph1In_mem
          (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))))
  obtain ⟨x,hx,y,_,rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ⟨x,hx,congrArg _ (apply_eq_of_mem hf' hz).symm⟩

private def Denies (D : Scope M) (t x p : Z) :=
  ∀ c ∈ Ω, ∀ q ∈ apply t (P₂ x c), ¬ (poset D).Compat p q

private theorem padded (h : t ∈ funsIn M (×ₛ (W M) Ω) (antichainsIn M (poset D))) :
    ∃ s ∈ funsIn M (×ₛ (W M) Ω) (antichainsIn M (poset D)), Covers D s ∧
      ∀ x ∈ W M, ∀ c ∈ Ω, ∀ p ∈ apply s (P₂ x c), p ∈ apply t (P₂ x c) ∨ Denies D t x p := by
  have wm := aleph2In_mem (M := M)
  have am := antichainsIn_mem (poset D)
  have pm := (poset D).P_mem
  have lm := definable_le (poset D)
  obtain ⟨tm,tf⟩ := (mem_funsIn (prod_mem wm omega_mem) am).mp h
  have hd : Definable2 M (Denies D t) := by
    unfold Denies ForcingPoset.Compat
    zfdef [lm]
  obtain ⟨a,ma,fa,ea⟩ := exists_selector_of_definable wm am
    (P := fun x A ↦ (∀ p ∈ A, Denies D t x p) ∧
      ∀ p ∈ (poset D).P, Denies D t x p → ∃ q ∈ A, (poset D).Compat p q)
    (by unfold ForcingPoset.Compat; zfdef [hd,lm]) fun x hx ↦ by
    obtain ⟨A,hA,sub,fee⟩ := exists_max_antichain_in_subset (poset D)
      (sep_mem_of_definable (show Definable1 M (Denies D t x) from hd.spec (trans wm hx)) pm)
      ZFSet.sep_subset
    exact ⟨A,hA,fun _ i ↦ (ZFSet.mem_sep.mp (sub i)).2,
      fun _ i j ↦ fee _ (ZFSet.mem_sep.mpr ⟨i,j⟩)⟩
  obtain ⟨s,sm,sf,se⟩ := exists_selector_of_definable (prod_mem wm omega_mem) am
    (P := fun z S ↦ ∀ x ∈ W M, ∀ c ∈ Ω, z = P₂ x c → S = apply t z ∪ apply a x)
    (by zfdef) fun z hz ↦ by
    obtain ⟨x,hx,c,hc,rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨u,ac⟩ := (mem_antichainsIn (poset D)).mp (apply_mem_codomain tf hz)
    obtain ⟨v,ad⟩ := (mem_antichainsIn (poset D)).mp (apply_mem_codomain fa hx)
    refine ⟨_,(mem_antichainsIn (poset D)).mpr ⟨union_mem u v,fun _ i ↦
      (ZFSet.mem_union.mp i).elim (fun i ↦ ac.1 i) (fun i ↦ ad.1 i),?_⟩,?_⟩
    · intro p hp q hq ne
      rcases ZFSet.mem_union.mp hp with i|i <;> rcases ZFSet.mem_union.mp hq with j|j
      · exact ac.2 _ i _ j ne
      · exact fun w ↦ (ea _ hx).1 _ j _ hc _ i w.symm
      · exact (ea _ hx).1 _ i _ hc _ j
      exact ad.2 _ i _ j ne
    intro y _ w _ e
    rw [(ZFSet.pair_inj.mp e).1]
  have eq {x c} (hx : x ∈ W M) (hc : c ∈ Ω) : apply s (P₂ x c) =
      apply t (P₂ x c) ∪ apply a x := se _ (ZFSet.pair_mem_prod.mpr ⟨hx,hc⟩) _ hx _ hc rfl
  refine ⟨s,(mem_funsIn (prod_mem wm omega_mem) am).mpr ⟨sm,sf⟩,fun x hx ↦ ⟨?_,?_⟩,?_⟩
  · intro c hc
    exact fun _ i ↦ ((mem_antichainsIn _).mp (apply_mem_codomain sf
      (ZFSet.pair_mem_prod.mpr ⟨hx,hc⟩))).2.1 i
  · intro p hp
    by_cases neg : Denies D t x p
    · obtain ⟨q,hq,r,hr,rp,rq⟩ := (ea _ hx).2 p hp neg
      exact ⟨r,hr,(le.mp rp).2.2,_,ZFSet.omega_zero,q,
        (eq hx ZFSet.omega_zero).symm ▸ ZFSet.mem_union.mpr (.inr hq),(le.mp rq).2.2⟩
    unfold Denies at neg
    push Not at neg
    obtain ⟨c,hc,q,hq,r,hr,rp,rq⟩ := neg
    exact ⟨r,hr,(le.mp rp).2.2,c,hc,q,
      (eq hx hc).symm ▸ ZFSet.mem_union.mpr (.inl hq),(le.mp rq).2.2⟩
  intro x hx c hc p hp
  rw [eq hx hc] at hp
  exact (ZFSet.mem_union.mp hp).imp_right ((ea _ hx).1 _)

private theorem Reads.sound (h : Reads D G F X Y t) (_hg : IsGeneric (poset D) G)
    (hf : ZFSet.IsFunc X Y F) (hx : x ∈ X) (hc : c ∈ Y)
    (hp : p ∈ G) (w : Says p t x c) : apply F x = c :=
  apply_eq_of_mem (isFunction_of_isFunc hf) ((h.read _ hx _ hc).mpr ⟨_,hp,w⟩)

private theorem Reads.complete (h : Reads D G F X Y t) (hf : ZFSet.IsFunc X Y F)
    (hx : x ∈ X) : ∃ p ∈ G, Says p t x (apply F x) :=
  (h.read _ hx _ (apply_mem_codomain hf hx)).mp (pair_apply_mem_of_isFunc hf hx)

private theorem in_filter (hg : IsGeneric (poset D) G) (hp : p ∈ G)
    (h : Ext p q) (hq : Legal D q) : q ∈ G :=
  hg.upward hp hq (le.mpr ⟨hg.subset hp,hq,h⟩)

private theorem color_table (lm : L ∈ M) (l : Guide M L) (ch : CHIn M)
    (hg : IsGeneric (poset (scope lm)) G) (h : Reads (scope lm) G F (W M) Ω t)
    (hf : ZFSet.IsFunc (W M) Ω F) :
    ∃ s ∈ (scope lm).B, ∀ x ∈ W M, ∀ c ∈ Ω, ∀ p ∈ G, Says p s x c → apply F x = c := by
  let D := scope lm
  obtain ⟨s,hs,w,e⟩ := padded (D := D) h.nice
  refine ⟨s,usable_of_covers lm (name_small (D := D) ch l hs) w,?_⟩
  rintro x hx c hc p hp ⟨q,hq,ep⟩
  have gq := in_filter hg hp ep ((w _ hx).1 _ hc _ hq)
  rcases e x hx c hc _ hq with a|a
  · exact h.sound hg hf hx hc hp ⟨q,a,ep⟩
  obtain ⟨r,gr,u,hu,er⟩ := h.complete hf hx
  have ht := ((mem_funsIn (prod_mem aleph2In_mem omega_mem)
    (antichainsIn_mem (poset D))).mp h.nice).2
  have leg := ((mem_antichainsIn _).mp (apply_mem_codomain ht
    (ZFSet.pair_mem_prod.mpr ⟨hx,apply_mem_codomain hf hx⟩))).2.1 hu
  exact (a _ (apply_mem_codomain hf hx) _ hu (hg.compat gq (in_filter hg gr er leg))).elim

private theorem get_vertex (hg : IsGeneric (poset D) G) (hx : x ∈ W M) :
    ∃ p ∈ G, x ∈ verts p := by
  apply hg.meets_of_refinements
  · have xm := trans aleph2In_mem hx
    unfold verts
    zfdef [definable_fst (V := M)] <;> exact fun _ ↦ fst_mem
  intro p hp
  obtain ⟨q,hq,e,i⟩ := add_vertex (D := D) (hg.subset hp) hx
  exact ⟨q,hq,le.mpr ⟨hq,hg.subset hp,e⟩,i⟩

private theorem get_tag (lm : L ∈ M) (hg : IsGeneric (poset (scope lm)) G)
    (ht : t ∈ (scope lm).B) : ∃ p ∈ G, t ∈ tags p := by
  apply hg.meets_of_refinements
  · have tm := trans (scope lm).bm ht
    unfold tags
    zfdef [definable_fst (V := M),definable_snd (V := M)] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  intro p hp
  obtain ⟨q,hq,e,i⟩ := add_tag (D := scope lm) (hg.subset hp) ht ((mem_scope lm).mp ht).1
  exact ⟨q,hq,le.mpr ⟨hq,hg.subset hp,e⟩,i⟩

private def Realized (G : Set Z) (d : Z) :=
  ∀ p ∈ G, ∀ x ∈ verts p, ∀ y ∈ verts p, apply d (P₂ x y) = lev p x y

private theorem matrix {D : Scope N.carrier} (hg : IsGeneric (poset D) G) :
    ∃ d ∈ funsIn (N.extend _ hg).carrier (×ₛ (W N.carrier) (W N.carrier)) Ω, Realized G d := by
  let E := (N.extend _ hg).carrier
  let A := genericSet (poset D) G
  have wm : W N.carrier ∈ E := subset_genericExtension _ hg.one_mem aleph2In_mem
  have am : A ∈ E := genericSet_mem_genericExtension _ hg.toIsFilter
  obtain ⟨d,dm,df,de⟩ := array wm wm (F := fun x y z ↦
    ∀ p ∈ A, x ∈ verts p → y ∈ verts p → z = lev p x y) (by
      unfold verts lev levels
      zfdef [definable_fst (V := E),definable_snd (V := E)] <;>
        first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem) fun x hx y hy ↦ by
    obtain ⟨a,ga,xa⟩ := get_vertex hg hx
    obtain ⟨b,gb,yb⟩ := get_vertex hg hy
    obtain ⟨p,gp,pa,pb⟩ := hg.directed ga gb
    have xp := (le.mp pa).2.2.1 xa
    have yp := (le.mp pb).2.2.1 yb
    refine ⟨_,(le.mp pa).1.lnat xp yp,fun q hq xq yq ↦ ?_⟩
    obtain ⟨r,_,rp,rq⟩ := hg.directed gp ((mem_genericSet hg.subset).mp hq)
    exact ((le.mp rp).2.2.2.2.1 _ xp _ yp).symm.trans ((le.mp rq).2.2.2.2.1 _ xq _ yq)
  refine ⟨d,(mem_funsIn (prod_mem wm wm) omega_mem).mpr ⟨dm,df⟩,?_⟩
  intro p hp x hx y hy
  have leg : Legal D p := hg.subset hp
  exact de _ (leg.vsub hx) _ (leg.vsub hy) _ ((mem_genericSet hg.subset).mpr hp) hx hy

private theorem color_cuts (lm : L ∈ N.carrier) (l : Guide N.carrier L)
    (ch : CHIn N.carrier) (hg : IsGeneric (poset (scope lm)) G) (real : Realized G d)
    (hf : F ∈ funsIn (N.extend _ hg).carrier (W N.carrier) Ω) :
    ∃ k ∈ funsIn (N.extend _ hg).carrier (W N.carrier) Ω,
      ∀ x ∈ W N.carrier, ∀ y ∈ W N.carrier, x ≠ y →
        apply k x ∈ apply d (P₂ x y) → apply k y ∈ apply d (P₂ x y) →
          apply F x = apply F y := by
  let E := (N.extend _ hg).carrier
  let D := scope lm
  let A := genericSet (poset D) G
  have sub : N.carrier ⊆ E := subset_genericExtension _ hg.one_mem
  have wm := aleph2In_mem (M := N.carrier)
  have am : A ∈ E := genericSet_mem_genericExtension _ hg.toIsFilter
  obtain ⟨fm,ff⟩ := (mem_funsIn (sub wm) omega_mem).mp hf
  obtain ⟨t,ht⟩ := name hg wm omega_mem fm
  obtain ⟨s,hs,read⟩ := color_table lm l ch hg ht ff
  obtain ⟨p,gp,sp⟩ := get_tag lm hg hs
  have sm := sub (trans D.bm hs)
  obtain ⟨k,km,kf,ke⟩ := exists_selector_of_definable (sub wm) omega_mem
    (P := fun x n ↦ ∀ q ∈ A, s ∈ tags q → x ∈ verts q → n = cut q s x)
    (by unfold tags verts cut cuts
        zfdef [definable_fst (V := E),definable_snd (V := E)] <;>
          first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem) fun x hx ↦ by
    obtain ⟨q,gq,xq⟩ := get_vertex hg hx
    obtain ⟨r,gr,rp,rq⟩ := hg.directed gp gq
    have sr := (le.mp rp).2.2.2.1 sp
    have xr := (le.mp rq).2.2.1 xq
    refine ⟨_,(le.mp rp).1.knat sr xr,fun u hu su xu ↦ ?_⟩
    obtain ⟨v,_,vr,vu⟩ := hg.directed gr ((mem_genericSet hg.subset).mp hu)
    exact ((le.mp vr).2.2.2.2.2.1 _ sr _ xr).symm.trans ((le.mp vu).2.2.2.2.2.1 _ su _ xu)
  refine ⟨k,(mem_funsIn (sub wm) omega_mem).mpr ⟨km,kf⟩,?_⟩
  intro x hx y hy _ ax ay
  obtain ⟨a,ga,xa⟩ := get_vertex hg hx
  obtain ⟨b,gb,yb⟩ := get_vertex hg hy
  obtain ⟨q,gq,qa,qb⟩ := hg.directed ga gb
  obtain ⟨r,gr,rp,rq⟩ := hg.directed gp gq
  have sr := (le.mp rp).2.2.2.1 sp
  have xr := (le.mp rq).2.2.1 ((le.mp qa).2.2.1 xa)
  have yr := (le.mp rq).2.2.1 ((le.mp qb).2.2.1 yb)
  have h := (mem_genericSet hg.subset).mpr gr
  rw [ke _ hx _ h sr xr,real _ gr _ xr _ yr] at ax
  rw [ke _ hy _ h sr yr,real _ gr _ xr _ yr] at ay
  obtain ⟨c,hc,w,z⟩ := (le.mp rp).1.matching sr xr yr ax ay
  exact (read _ hx _ hc _ gr w).trans (read _ hy _ hc _ gr z).symm

end TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry.Ground

end

/-! ## Conditions deciding countably many values -/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry.Ground

open Forcing Forcing.TransitiveModel
open FarRelationRows (fst snd fst_mem snd_mem definable_fst definable_snd)

local notation "Ω" => (ZFSet.omega : Z)
local notation "P₂" => ZFSet.pair
local notation "×ₛ" => ZFSet.prod

variable {M : Set Z} [TransitiveModel M] {D : Scope M}
variable {p q r u v t x y z a b c n k S T L B e d : Z}

variable {α β γ δ θ i f g R I Y : Z}
variable {P C K j : Z}
variable {N : CTM.{0}} {G : Set Z} {F X Y : Z}

private theorem color_step (g : Good M D.L D.B) (hx : x ∈ W M) (hp : Legal D p) :
    ∃ q, Legal D q ∧ Ext q p ∧ ∀ t ∈ tags p, ∃ c ∈ Ω, Says q t x c := by
  rcases ZFSet.eq_empty_or_nonempty (tags p) with he|⟨t,ht⟩
  · exact ⟨p,hp,Ext.refl _,fun _ i ↦ (ZFSet.notMem_empty _ (he ▸ i)).elim⟩
  obtain ⟨s,sm,sf,surj⟩ := hasSurjectionIn_of_hasInjectionIn hp.rows.1 omega_mem ht hp.rows.2.2
  have xm := trans aleph2In_mem hx
  let R (i q : Z) := ∃ c ∈ Ω, Says q (apply s i) x c
  have hd : Definable2 M R := by
    unfold R Says
    zfdef [ext_def (M := M)]
  have dist := (closed D).closedBelow.distributive aleph1In_mem isOrdinal_aleph1In
    omega_mem_aleph1In
  obtain ⟨q,hq,ep,w⟩ := dist R hd
    (fun _ _ _ _ _ _ e ⟨c,hc,a⟩ ↦ ⟨c,hc,a.mono (le.mp e).2.2⟩) _ hp
  refine ⟨q,hq,(le.mp ep).2.2,fun t ht ↦ ?_⟩
  obtain ⟨i,hi,it⟩ := surj t ht
  rw [← apply_eq_of_mem (isFunction_of_isFunc sf) it]
  obtain ⟨r,hr,er,e⟩ := ((good_iff (D := D)).mp g _ (hp.sub
    (apply_mem_codomain sf hi)) _ hx).2 q hq
  exact (w i hi).resolve_right (fun ne ↦ ne _ hr (le.mpr ⟨hr,hq,er⟩) e)

private theorem saturated (g : Good M D.L D.B) (hx : x ∈ W M) (hp : Legal D p) :
    ∃ q, Legal D q ∧ Ext q p ∧ ∀ t ∈ tags q, ∃ c ∈ Ω, Says q t x c := by
  have xm := trans aleph2In_mem hx
  obtain ⟨s,sm,sf,h0,hs⟩ := exists_sequence_of_definable (poset D).P_mem hp
    (R := fun _ a b ↦ Ext b a ∧ ∀ t ∈ tags a, ∃ c ∈ Ω, Says b t x c)
    (by unfold tags Says
        zfdef [ext_def (M := M),definable_fst (V := M),definable_snd (V := M)] <;>
          first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem)
    (fun _ _ _ h ↦ color_step (D := D) g hx h)
  have leg : ∀ a ∈ ran s, Legal D a := by
    intro a ha
    obtain ⟨i,hi,rfl⟩ := (CohenSymmetry.range_iff sf).mp ha
    exact apply_mem_codomain sf hi
  have mem {i} (hi : i ∈ Ω) : apply s i ∈ ran s :=
    mem_ran.mpr ⟨_,pair_apply_mem_of_isFunc sf hi⟩
  have inc (m n : ℕ) (h : m ≤ n) : Ext (apply s (zfNat n)) (apply s (zfNat m)) := by
    induction h with
    | refl => exact Ext.refl _
    | step h ih => exact (hs _ (zfNat_mem_omega _)).1.trans ih
  obtain ⟨q,hq,w,st⟩ := limit (ran_mem sm) (isCountableIn_ran_of_isFunc_omega sm sf) leg (by
    intro a ha b hb
    obtain ⟨x,hx,rfl⟩ := (CohenSymmetry.range_iff sf).mp ha
    obtain ⟨y,hy,rfl⟩ := (CohenSymmetry.range_iff sf).mp hb
    obtain ⟨m,rfl⟩ := mem_omega_iff.mp hx
    obtain ⟨n,rfl⟩ := mem_omega_iff.mp hy
    exact ⟨_,mem (zfNat_mem_omega (max m n)),inc _ _ (le_max_left _ _),
      inc _ _ (le_max_right _ _)⟩)
  refine ⟨q,hq,w p (h0 ▸ mem ZFSet.omega_zero),fun t ht ↦ ?_⟩
  obtain ⟨a,ha,ta⟩ := st t ht
  obtain ⟨i,hi,rfl⟩ := (CohenSymmetry.range_iff sf).mp ha
  obtain ⟨c,hc,r⟩ := (hs _ hi).2 _ ta
  exact ⟨c,hc,r.mono (w _ (mem (ZFSet.omega_succ hi)))⟩

private def Accept (M : Set Z) [TransitiveModel M] (k g p : Z) :=
  (∀ x ∈ W M, ∀ y ∈ W M, (∀ i ∈ Ω, ∃ c ∈ W M,
    Says p g (P₂ x i) c ∧ Says p g (P₂ y i) c) → x = y) ∧
  ∀ x ∈ verts p, ∀ y ∈ verts p, ∀ i ∈ Ω, ∀ a ∈ lev p x y, ∀ b ∈ lev p x y,
    Says p k (P₂ x i) a → Says p k (P₂ y i) b →
    ∀ c ∈ W M, ∀ d ∈ W M, Says p g (P₂ x i) c → Says p g (P₂ y i) d → c = d

private theorem accept_def (km : k ∈ M) (gm : g ∈ M) : Definable1 M (Accept M k g) := by
  have wm := aleph2In_mem (M := M)
  unfold Accept Says W lev verts levels
  zfdef [ext_def (M := M),definable_fst (V := M),definable_snd (V := M)] <;>
    first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

private def Hits (M : Set Z) [TransitiveModel M] (k g x i p : Z) :=
  (∃ a ∈ Ω, Says p k (P₂ x i) a) ∧ ∃ b ∈ W M, Says p g (P₂ x i) b

private theorem Hits.mono (h : Hits M k g x i p) (e : Ext q p) : Hits M k g x i q :=
  ⟨h.1.imp fun _ a ↦ ⟨a.1,a.2.mono e⟩,h.2.imp fun _ a ↦ ⟨a.1,a.2.mono e⟩⟩

private def Ready (M : Set Z) [TransitiveModel M] (k g x p : Z) :=
  x ∈ verts p ∧ (∀ t ∈ tags p, ∃ c ∈ Ω, Says p t x c) ∧ ∀ i ∈ Ω, Hits M k g x i p

private theorem ready {D : Scope N.carrier} (good : Good N.carrier D.L D.B)
    (hg : IsGeneric (poset D) G) (hp : p ∈ G)
    (r : Reads D G X (×ₛ (W N.carrier) Ω) Ω k)
    (s : Reads D G Y (×ₛ (W N.carrier) Ω) (W N.carrier) g)
    (xf : ZFSet.IsFunc (×ₛ (W N.carrier) Ω) Ω X)
    (yf : ZFSet.IsFunc (×ₛ (W N.carrier) Ω) (W N.carrier) Y) (hx : x ∈ W N.carrier) :
    ∃ q, Legal D q ∧ Ext q p ∧ Ready N.carrier k g x q := by
  have wm := aleph2In_mem (M := N.carrier)
  have km := trans (funsIn_mem (prod_mem (prod_mem wm omega_mem) omega_mem)
    (antichainsIn_mem _)) r.nice
  have gm := trans (funsIn_mem (prod_mem (prod_mem wm omega_mem) wm)
    (antichainsIn_mem _)) s.nice
  have xm := trans wm hx
  have dist := (closed D).closedBelow.distributive aleph1In_mem isOrdinal_aleph1In
    omega_mem_aleph1In
  obtain ⟨a,ha,aw⟩ := dist.settled_in_generic omega_mem hg
    (R := Hits N.carrier k g x)
    (by unfold Hits Says W; zfdef [ext_def (M := N.carrier)])
    (fun _ _ _ _ _ _ e h ↦ h.mono (le.mp e).2.2) fun i hi ↦ by
      have z := ZFSet.pair_mem_prod.mpr ⟨hx,hi⟩
      obtain ⟨a,ha,ea⟩ := r.complete xf z
      obtain ⟨b,hb,eb⟩ := s.complete yf z
      obtain ⟨u,hu,ua,ub⟩ := hg.directed ha hb
      exact ⟨u,hu,⟨_,apply_mem_codomain xf z,ea.mono (le.mp ua).2.2⟩,
        _,apply_mem_codomain yf z,eb.mono (le.mp ub).2.2⟩
  obtain ⟨b,hb,bp,ba⟩ := hg.directed hp ha
  obtain ⟨u,hu,ub,xu⟩ := add_vertex (D := D) (hg.subset hb) hx
  obtain ⟨q,hq,qu,w⟩ := saturated good hx hu
  exact ⟨q,hq,(qu.trans ub).trans (le.mp bp).2.2,qu.1 xu,w,
    fun i hi ↦ (aw i hi).mono ((qu.trans ub).trans (le.mp ba).2.2)⟩

private theorem base (hg : IsGeneric (poset D) G) (real : Realized G d)
    (r : Reads D G X (×ₛ (W M) Ω) Ω k)
    (s : Reads D G Y (×ₛ (W M) Ω) (W M) g)
    (xf : ZFSet.IsFunc (×ₛ (W M) Ω) Ω X)
    (yf : ZFSet.IsFunc (×ₛ (W M) Ω) (W M) Y)
    (sep : ∀ x ∈ W M, ∀ y ∈ W M, (∀ i ∈ Ω, apply Y (P₂ x i) = apply Y (P₂ y i)) → x = y)
    (same : ∀ x ∈ W M, ∀ y ∈ W M, ∀ i ∈ Ω,
      apply X (P₂ x i) ∈ apply d (P₂ x y) → apply X (P₂ y i) ∈ apply d (P₂ x y) →
        apply Y (P₂ x i) = apply Y (P₂ y i)) :
    ∃ p ∈ G, ∀ q, Legal D q → Ext q p → Accept M k g q := by
  have wm := aleph2In_mem (M := M)
  have km := trans (funsIn_mem (prod_mem (prod_mem wm omega_mem) omega_mem)
    (antichainsIn_mem _)) r.nice
  have gm := trans (funsIn_mem (prod_mem (prod_mem wm omega_mem) wm)
    (antichainsIn_mem _)) s.nice
  obtain ⟨p,hp,_,w⟩ := hg.exists_decides hg.one_mem
    (Q := fun q ↦ ¬ Accept M k g q) (accept_def km gm).not
  have a : Accept M k g p := by
    have l : Legal D p := hg.subset hp
    constructor
    · intro x hx y hy h
      refine sep _ hx _ hy fun i hi ↦ ?_
      obtain ⟨c,hc,u,v⟩ := h _ hi
      exact (s.sound hg yf (ZFSet.pair_mem_prod.mpr ⟨hx,hi⟩) hc hp u).trans
        (s.sound hg yf (ZFSet.pair_mem_prod.mpr ⟨hy,hi⟩) hc hp v).symm
    intro x hx y hy i hi a ha b hb ax by' c hc e he cx ey
    have xi := ZFSet.pair_mem_prod.mpr ⟨l.vsub hx,hi⟩
    have yi := ZFSet.pair_mem_prod.mpr ⟨l.vsub hy,hi⟩
    have o := isOrdinal_omega.isTransitive _ (l.lnat hx hy)
    have h := same x (l.vsub hx) y (l.vsub hy) i hi
    rw [real _ hp _ hx _ hy,r.sound hg xf xi (o ha) hp ax,r.sound hg xf yi (o hb) hp by',
      s.sound hg yf xi hc hp cx,s.sound hg yf yi he hp ey] at h
    exact h ha hb
  exact ⟨p,hp,fun q hq e ↦ not_not.mp
    ((w.resolve_left (not_not.mpr a)) q hq (le.mpr ⟨hq,hg.subset hp,e⟩))⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry.Ground

end

/-! ## Obstructing simultaneous separations

Identical label sequences at distinct vertices would make their deciding
conditions incompatible. Every fixed sequence therefore occurs at most
ℵ₁ times. CH implies that for any γ below ω₂ only boundedly many indices
have every label below γ. This gives a coordinate to which the reflection
argument applies, even though that coordinate can depend on the index.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry.Ground

open Forcing Forcing.TransitiveModel
open FarRelationRows (fst snd fst_mem snd_mem definable_fst definable_snd)

local notation "Ω" => (ZFSet.omega : Z)
local notation "P₂" => ZFSet.pair
local notation "×ₛ" => ZFSet.prod

variable {M : Set Z} [TransitiveModel M] {D : Scope M}
variable {p q r u v t x y z a b c n k S T L B e d : Z}

variable {α β γ δ θ i f g R I Y : Z}
variable {P C K j : Z}
variable {N : CTM.{0}} {G : Set Z} {F X Y : Z}

private structure Decisions (D : Scope M) (k g p P C K f : Z) : Prop where
  batch : Batch D P C K
  fm : f ∈ M
  labels : ∀ α ∈ W M, apply f α ∈ funsIn M Ω (W M)
  below : ∀ α ∈ W M, Ext (apply P α) p
  self : ∀ α ∈ W M, α ∈ verts (apply P α)
  color : ∀ α ∈ W M, ∀ t ∈ tags (apply P α), Says (apply P α) t α (apply (apply C α) t)
  lim : ∀ α ∈ W M, ∀ i ∈ Ω, Says (apply P α) k (P₂ α i) (apply (apply K α) i)
  lab : ∀ α ∈ W M, ∀ i ∈ Ω, Says (apply P α) g (P₂ α i) (apply (apply f α) i)

private theorem decisions (km : k ∈ M) (gm : g ∈ M) (hp : Legal D p)
    (h : ∀ x ∈ W M, ∃ q, Legal D q ∧ Ext q p ∧ Ready M k g x q) :
    ∃ P C K f, Decisions D k g p P C K f := by
  have wm := aleph2In_mem (M := M)
  have pm := hp.mem
  have rd : Definable2 M (Ready M k g) := by
    unfold Ready Hits Says W tags verts
    zfdef [ext_def (M := M),definable_fst (V := M),definable_snd (V := M)] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  obtain ⟨P,Pm,Pf,ep⟩ := exists_selector_of_definable wm (poset D).P_mem
    (P := fun x q ↦ Ext q p ∧ Ready M k g x q)
    (by zfdef [ext_def (M := M),rd]) h
  have l (x) (hx : x ∈ W M) : Legal D (apply P x) := apply_mem_codomain Pf hx
  have tm := prod_mem (hm (M := M)) omega_mem
  obtain ⟨C,Cm,_,ec⟩ := exists_selector_of_definable wm (powersetIn_mem tm)
    (P := fun x c ↦ ∀ t ∈ tags (apply P x), apply c t ∈ Ω ∧ Says (apply P x) t x (apply c t))
    (by unfold tags Says
        zfdef [ext_def (M := M),definable_fst (V := M),definable_snd (V := M)] <;>
          first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem) fun x hx ↦ by
    have xm := trans wm hx
    obtain ⟨c,cm,cf,ce⟩ := exists_selector_of_definable (l _ hx).rows.1 omega_mem
      (P := fun t c ↦ Says (apply P x) t x c)
      (by unfold Says; zfdef [ext_def (M := M)]) (ep x hx).2.2.1
    refine ⟨c,(mem_powersetIn tm).mpr ⟨cm,?_⟩,fun _ i ↦ ⟨apply_mem_codomain cf i,ce _ i⟩⟩
    intro z hz
    obtain ⟨t,ht,a,ha,rfl⟩ := ZFSet.mem_prod.mp (cf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨(l _ hx).rows.2.1 ht,ha⟩
  obtain ⟨K,Km,Kf,ek⟩ := exists_selector_of_definable wm (funsIn_mem omega_mem omega_mem)
    (P := fun x c ↦ ∀ i ∈ Ω, Says (apply P x) k (P₂ x i) (apply c i))
    (by unfold Says; zfdef [ext_def (M := M)]) fun x hx ↦ by
    have xm := trans wm hx
    obtain ⟨c,cm,cf,ce⟩ := exists_selector_of_definable (omega_mem (M := M)) omega_mem
      (P := fun i c ↦ Says (apply P x) k (P₂ x i) c)
      (by unfold Says; zfdef [ext_def (M := M)]) (fun _ i ↦ ((ep _ hx).2.2.2 _ i).1)
    exact ⟨c,(mem_funsIn omega_mem omega_mem).mpr ⟨cm,cf⟩,ce⟩
  obtain ⟨f,fm,ff,ef⟩ := exists_selector_of_definable wm (funsIn_mem omega_mem wm)
    (P := fun x c ↦ ∀ i ∈ Ω, Says (apply P x) g (P₂ x i) (apply c i))
    (by unfold Says; zfdef [ext_def (M := M)]) fun x hx ↦ by
    have xm := trans wm hx
    obtain ⟨c,cm,cf,ce⟩ := exists_selector_of_definable omega_mem wm
      (P := fun i c ↦ Says (apply P x) g (P₂ x i) c)
      (by unfold Says; zfdef [ext_def (M := M)]) (fun _ i ↦ ((ep _ hx).2.2.2 _ i).2)
    exact ⟨c,(mem_funsIn omega_mem wm).mpr ⟨cm,cf⟩,ce⟩
  exact ⟨P,C,K,f,⟨Pm,Cm,Km,l,fun _ a _ b ↦ (ec _ a _ b).1,fun _ a _ b ↦
    apply_mem_codomain ((mem_funsIn omega_mem omega_mem).mp (apply_mem_codomain Kf a)).2 b⟩,
    fm,fun _ i ↦ apply_mem_codomain ff i,fun _ i ↦ (ep _ i).1,fun _ i ↦ (ep _ i).2.1,
    fun _ a _ b ↦ (ec _ a _ b).2,ek,ef⟩

private theorem fibers (ch : CHIn M) (l : Guide M D.L)
    (h : Decisions D k g p P C K f)
    (ok : ∀ q, Legal D q → Ext q p → Accept M k g q) : LargeLabels M f := by
  have wm := aleph2In_mem (M := M)
  have fm := h.fm
  have pm := h.batch.pm
  have equal {x y} (hx : x ∈ W M) (hy : y ∈ W M)
      (e : ∀ i ∈ Ω, apply (apply f x) i = apply (apply f y) i)
      (c : (poset D).Compat (apply P x) (apply P y)) : x = y := by
    obtain ⟨r,hr,rx,ry⟩ := c
    have xp := (le.mp rx).2.2
    refine (ok r hr (xp.trans (h.below _ hx))).1 _ hx _ hy (fun i hi ↦ ?_)
    have hi' := apply_mem_codomain ((mem_funsIn omega_mem wm).mp (h.labels _ hx)).2 hi
    refine ⟨_,hi',(h.lab _ hx _ hi).mono xp,?_⟩
    rw [e _ hi]
    exact (h.lab _ hy _ hi).mono (le.mp ry).2.2
  intro γ hγ
  have gm := trans wm hγ
  let S := ZFSet.sep (fun α ↦ ∀ i ∈ Ω, apply (apply f α) i ∈ γ) (W M)
  have sm : S ∈ M := sep_mem_of_definable (by zfdef) wm
  have ss : SmallIn M S := by
    refine smallIn_of_cover sm (funsIn_mem omega_mem gm)
      (CohenSymmetry.smallIn_sequences (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hγ)
        gm ch) (R := fun t α ↦ ∀ i ∈ Ω, apply t i = apply (apply f α) i) (by zfdef) ?_ ?_
    · intro α ha
      have am := trans sm ha
      obtain ⟨t,tm,tf,e⟩ := exists_selector_of_definable omega_mem gm
        (P := fun i a ↦ a = apply (apply f α) i) (by zfdef)
        (fun _ i ↦ ⟨_,(ZFSet.mem_sep.mp ha).2 _ i,rfl⟩)
      exact ⟨t,(mem_funsIn omega_mem gm).mpr ⟨tm,tf⟩,e⟩
    intro t _ U um us e
    let A := ZFSet.sep (fun q ↦ ∃ α ∈ U, q = apply P α) (poset D).P
    have am : A ∈ M := sep_mem_of_definable (by zfdef) (poset D).P_mem
    have uw : U ⊆ W M := fun _ i ↦ (ZFSet.mem_sep.mp (us i)).1
    have uniq {x y} (xh : x ∈ U) (yh : y ∈ U) := equal (uw xh) (uw yh)
      (fun _ i ↦ (e _ xh _ i).symm.trans (e _ yh _ i))
    have ant : (poset D).IsAntichain A := by
      refine ⟨ZFSet.sep_subset,?_⟩
      intro a ha b hb ne ab
      obtain ⟨x,hx,rfl⟩ := (ZFSet.mem_sep.mp ha).2
      obtain ⟨y,hy,rfl⟩ := (ZFSet.mem_sep.mp hb).2
      exact ne (congrArg (apply P) (uniq hx hy ab))
    refine hasInjectionIn_trans um am aleph1In_mem
      (hasInjectionIn_of_selector um am (P := fun α q ↦ q = apply P α) (by zfdef)
        (fun x i ↦ ⟨_,ZFSet.mem_sep.mpr ⟨h.batch.legal _ (uw i),x,i,rfl⟩,rfl⟩) ?_)
      (cc (D := D) ch l A am ant)
    intro x hx y hy a _ ex ey
    apply uniq hx hy
    rw [← ex,← ey]
    exact .refl (ex.symm ▸ (show apply P x ∈ (poset D).P from h.batch.legal _ (uw hx)))
  obtain ⟨μ,hμ,b⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 sm ZFSet.sep_subset ss
  refine ⟨μ,hμ,fun β hb e ↦ ?_⟩
  by_contra! small
  exact ZFSet.mem_irrefl _ (older hb e (b (ZFSet.mem_sep.mpr ⟨hb,small⟩)))

private theorem impossible (ch : CHIn M) (l : Guide M D.L)
    (h : Decisions D k g p P C K f) (ok : ∀ q, Legal D q → Ext q p → Accept M k g q) : False := by
  obtain ⟨α,ha,β,hb,i,hi,ab,t,ne,e⟩ := bridge_indices ch l h.batch h.fm h.labels (fibers ch l h ok)
  let n := insert (apply (apply K β) i) (apply (apply K β) i)
  have hn : n ∈ Ω := ZFSet.omega_succ (h.batch.limits _ hb _ hi)
  have bn : apply (apply K β) i ∈ n := ZFSet.mem_insert _ _
  have an : apply (apply K α) i ∈ n := (t.equal i hi).symm ▸ bn
  have br : Bridge (apply P α) (apply P β) D.L α β n := by
    refine .inr ⟨h.self _ ha,t.outside.1,h.self _ hb,t.outside.2,.inr ⟨ab,e⟩,?_⟩
    intro u ua ub
    refine ⟨_,h.batch.colors _ ha _ ua,h.color _ ha _ ua,?_⟩
    rw [t.colors _ ua ub]
    exact h.color _ hb _ ub
  obtain ⟨q,hq,qa,qb,w⟩ := merge (h.batch.legal _ ha) (h.batch.legal _ hb)
    t.agree (trans aleph2In_mem ha) (trans aleph2In_mem hb) hn br
  have both := (ok q hq (qa.trans (h.below _ ha))).2 _ (qa.1 (h.self _ ha))
    _ (qb.1 (h.self _ hb)) _ hi
  rw [w (fun e ↦ ZFSet.notMem_empty _ (e ▸ bn))] at both
  have val {x} (xh : x ∈ W M) := apply_mem_codomain
    ((mem_funsIn omega_mem aleph2In_mem).mp (h.labels _ xh)).2 hi
  exact ne (both _ an _ bn ((h.lim _ ha _ hi).mono qa) ((h.lim _ hb _ hi).mono qb)
    _ (val ha) _ (val hb) ((h.lab _ ha _ hi).mono qa) ((h.lab _ hb _ hi).mono qb))

private theorem table (lm : L ∈ N.carrier) (l : Guide N.carrier L)
    (ch : CHIn N.carrier) (hg : IsGeneric (poset (scope lm)) G) :
    TableIn (N.extend _ hg).carrier := by
  let D := scope lm
  let E := (N.extend _ hg).carrier
  have wm := aleph2In_mem (M := N.carrier)
  have sub : N.carrier ⊆ E := subset_genericExtension _ hg.one_mem
  have eq : aleph2In E = W N.carrier :=
    aleph2CC_preserves_alephNat N _ (cc (D := D) ch l) hg
      (sigmaClosed_aleph1In_eq N _ (closed D) hg) 2
  obtain ⟨d,dm,real⟩ := matrix hg
  unfold TableIn
  rw [eq]
  refine ⟨d,dm,fun _ hf ↦ color_cuts lm l ch hg real hf,?_⟩
  rintro ⟨X,hX,Y,hY,sep,same⟩
  have pm := prod_mem wm omega_mem
  obtain ⟨xm,xf⟩ := (mem_funsIn (sub pm) omega_mem).mp hX
  obtain ⟨ym,yf⟩ := (mem_funsIn (sub pm) (sub wm)).mp hY
  obtain ⟨k,r⟩ := name hg pm omega_mem xm
  obtain ⟨g,s⟩ := name hg pm wm ym
  obtain ⟨p,hp,ok⟩ := base hg real r s xf yf sep same
  have km := trans (funsIn_mem (prod_mem pm omega_mem) (antichainsIn_mem _)) r.nice
  have gm := trans (funsIn_mem (prod_mem pm wm) (antichainsIn_mem _)) s.nice
  obtain ⟨P,C,K,f,h⟩ := decisions (D := D) km gm (hg.subset hp)
    fun _ hx ↦ ready (D := D) (valid lm) hg hp r s xf yf hx
  exact impossible ch l h ok

end TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry.Ground

end

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry
noncomputable section

open Forcing Forcing.TransitiveModel

/-- The level matrix exists in a countably closed, ℵ₂-cc extension of a model of CH. -/
public def consistent : ConsistentWithZFC Hypothesis := by
  apply Classical.choice
  obtain ⟨φ,hs,hφ⟩ := sentence
  obtain ⟨N,ch⟩ := exists_ctm_ch_constructible.{0}
  obtain ⟨L,l⟩ := Ground.guide_exists N.carrier
  let D := Ground.scope l.mem
  obtain ⟨G,hg,-⟩ := exists_generic N (Ground.poset D) (Ground.legal_nil D)
  exact ⟨φ,hs,hφ _ (fun _ ↦ ∅) (fun _ ↦ empty_mem _),N.extend _ hg,
    (hφ _ (fun _ ↦ ∅) (fun _ ↦ empty_mem _)).mpr (Ground.table l.mem l ch hg)⟩

end

end TopologyByExample.OpenProblems.Resolved.TbeOp0380Retry
