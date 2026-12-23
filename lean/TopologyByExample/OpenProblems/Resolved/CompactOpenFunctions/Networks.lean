/-
Copyright (c) 2026 Yoshito Ishiki. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Yoshito Ishiki
-/
module

public import Mathlib.Order.SetAccumulate
public import Mathlib.Tactic.Choose
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.MetricSpace.Pseudo.Basic
public import Mathlib.Topology.MetricSpace.Sequences
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.UniformSpace.CompactConvergence

/-!
# Countable networks and compact tests on function spaces

Control the compact-open topology with pairs of basic open sets and reduce countably
many open tests to one countable collection of supports.

This file was written by Codex (OpenAI’s GPT-6) working under the direction of Yoshito Ishiki.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions

namespace M1M3.CountableTopologyNetworks

open Set Topology TopologicalSpace

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]

/-- A countable family refining all open neighbourhoods pointwise. -/
structure Network (X : Type*) [TopologicalSpace X] where
  /-- The sets of the network. -/
  sets : Set (Set X)
  countable : sets.Countable
  refine : ∀ {U : Set X}, IsOpen U → ∀ x ∈ U, ∃ A ∈ sets, x ∈ A ∧ A ⊆ U

theorem of_basis (X : Type*) [TopologicalSpace X] [SecondCountableTopology X] :
    Nonempty (Network X) :=
  ⟨⟨countableBasis X, countable_countableBasis X,
    fun op _ hx => (isBasis_countableBasis X).exists_subset_of_mem_open hx op⟩⟩

/-- Pull the network back to a subspace. -/
def restrict (N : Network X) (A : Set X) : Network A where
  sets := (fun B : Set X => (Subtype.val : A → X) ⁻¹' B) '' N.sets
  countable := N.countable.image _
  refine := by
    intro U hu x hx
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hu
    obtain ⟨B, hB, xb, bv⟩ := N.refine hV x.val hx
    exact ⟨_, ⟨B, hB, rfl⟩, xb, preimage_mono bv⟩

/-- Push a network forward along a continuous surjection. -/
def map (N : Network X) (q : X → Z) (cq : Continuous q) (onto : Function.Surjective q) :
    Network Z where
  sets := (fun B : Set X => q '' B) '' N.sets
  countable := N.countable.image _
  refine := by
    intro U hu z hz
    obtain ⟨x, rfl⟩ := onto z
    obtain ⟨B, hB, xb, bv⟩ := N.refine (hu.preimage cq) x hz
    exact ⟨_, ⟨B, hB, rfl⟩, mem_image_of_mem _ xb, image_subset_iff.mpr bv⟩

theorem separable (N : Network X) : SeparableSpace X := by
  classical
  let B := {A : N.sets // A.val.Nonempty}
  have : Countable N.sets := N.countable.to_subtype
  let s (i : B) : X := i.property.choose
  refine ⟨⟨range s, countable_range _, dense_iff_inter_open.mpr ?_⟩⟩
  intro U op hu
  obtain ⟨x, hx⟩ := hu
  obtain ⟨V, hV, xv, vu⟩ := N.refine op x hx
  let i : B := ⟨⟨V, hV⟩, x, xv⟩
  exact ⟨s i, vu i.property.choose_spec, mem_range_self i⟩

/-- Every family of neighborhoods indexed by a specified subspace has a
countable subfamily covering the subspace. -/
theorem subcover (N : Network X) (A : Set X) (V : A → Set X)
    (op : ∀ x, IsOpen (V x)) (mem : ∀ x : A, x.val ∈ V x) :
    ∃ S : Set A, S.Countable ∧ ∀ x : A, ∃ a ∈ S, x.val ∈ V a := by
  classical
  have : Countable N.sets := N.countable.to_subtype
  let B := {i : N.sets // ∃ a : A, i.val ⊆ V a}
  let s (i : B) : A := i.property.choose
  refine ⟨range s, countable_range _, fun x => ?_⟩
  obtain ⟨D, hD, xd, dv⟩ := N.refine (op x) x.val (mem x)
  let i : B := ⟨⟨D, hD⟩, x, dv⟩
  exact ⟨s i, mem_range_self i, i.property.choose_spec xd⟩

/-- On the inverse image of one metric layer, countably many opens of the
original space suffice to recognize the traces of all coordinate opens. -/
theorem layer_tests (N : Network X) (q : X → Z) (cq : Continuous q) (M : Set Z)
    [MetrizableSpace M] :
    ∃ D : Set (Set X), D.Countable ∧ (∀ W ∈ D, IsOpen W) ∧
      ∀ V : Set Z, IsOpen V → ∀ x, q x ∈ M → q x ∈ V →
        ∃ W ∈ D, x ∈ W ∧ ∀ y ∈ W, q y ∈ M → q y ∈ V := by
  classical
  let F := q ⁻¹' M
  let := TopologicalSpace.metrizableSpaceMetric M
  let h : F → M := fun x => ⟨q x.val, x.property⟩
  have ch : Continuous h := (cq.comp continuous_subtypeVal).subtype_mk _
  let r : F → range h := rangeFactorization h
  have cr : Continuous r := ch.subtype_mk _
  let L := map (restrict N F) r cr Set.rangeFactorization_surjective
  have : SeparableSpace (range h) := separable L
  have test (B : countableBasis (range h)) : ∃ W : Set X, IsOpen W ∧
      (Subtype.val : F → X) ⁻¹' W = r ⁻¹' B.val :=
    isOpen_induced_iff.mp ((isOpen_of_mem_countableBasis B.property).preimage cr)
  choose W wo we using test
  refine ⟨range W, countable_range _, forall_mem_range.mpr wo, ?_⟩
  intro V vopen x xm xv
  let a : F := ⟨x, xm⟩
  let T : Set (range h) := (fun z : range h => z.val.val) ⁻¹' V
  have ot : IsOpen T := vopen.preimage (continuous_subtypeVal.comp continuous_subtypeVal)
  obtain ⟨B, hB, ab, bt⟩ := (isBasis_countableBasis (range h)).exists_subset_of_mem_open
    (show r a ∈ T from xv) ot
  let b : countableBasis (range h) := ⟨B, hB⟩
  have aw : a ∈ (Subtype.val : F → X) ⁻¹' W b := (we b).symm ▸ ab
  refine ⟨W b, mem_range_self b, aw, fun y yw ym => ?_⟩
  let v : F := ⟨y, ym⟩
  have vw : v ∈ (Subtype.val : F → X) ⁻¹' W b := yw
  rw [we b] at vw
  exact bt vw

end M1M3.CountableTopologyNetworks

namespace M1M3.CompactOpenPairTests

open Set Filter Topology

variable {Y E : Type*} [TopologicalSpace Y] [MetricSpace E]

/-- Pairs of continuous maps on the same domain. -/
abbrev Pair (Y E : Type*) [TopologicalSpace Y] [TopologicalSpace E] :=
  C(Y, E) × C(Y, E)

/-- A uniform proximity condition on one compact test set. -/
def near (f : C(Y, E)) (K : Set Y) (a : ℝ) : Set C(Y, E) :=
  {g | ∀ y ∈ K, dist (g y) (f y) < a}

/-- Pairs whose values are uniformly close on a test set in the pointwise strict sense. -/
def pairNear (K : Set Y) (a : ℝ) : Set (Pair Y E) :=
  {p | ∀ y ∈ K, dist (p.1 y) (p.2 y) < a}

theorem isOpen_pairNear {K : Set Y} (hk : IsCompact K) (a : ℝ) :
    IsOpen (pairNear K a : Set (Pair Y E)) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let eval₁ : Pair Y E × K → E := fun t => t.1.1 t.2.val
  let eval₂ : Pair Y E × K → E := fun t => t.1.2 t.2.val
  have ce₁ : Continuous eval₁ :=
    continuous_eval.comp (((ContinuousMap.continuous_restrict K).comp
      (continuous_fst.comp continuous_fst)).prodMk continuous_snd :
      Continuous (fun t : Pair Y E × K => (t.1.1.restrict K, t.2)))
  have ce₂ : Continuous eval₂ :=
    continuous_eval.comp (((ContinuousMap.continuous_restrict K).comp
      (continuous_snd.comp continuous_fst)).prodMk continuous_snd :
      Continuous (fun t : Pair Y E × K => (t.1.2.restrict K, t.2)))
  let B : Set (Pair Y E × K) := {t | a ≤ dist (eval₁ t) (eval₂ t)}
  have closed : IsClosed (Prod.fst '' B) :=
    isClosedMap_fst_of_compactSpace _ (isClosed_le continuous_const (ce₁.dist ce₂))
  have formula : pairNear K a = (Prod.fst '' B)ᶜ := by
    ext p
    constructor
    · rintro hp ⟨⟨q, y⟩, hb, rfl⟩
      exact (not_le.mpr (hp y.val y.property)) hb
    · intro hp y hy
      by_contra! bad
      exact hp ⟨(p, ⟨y, hy⟩), bad, rfl⟩
  rw [formula]
  exact closed.isOpen_compl

theorem isOpen_near (f : C(Y, E)) {K : Set Y} (hk : IsCompact K) (a : ℝ) :
    IsOpen (near f K a) :=
  (isOpen_pairNear (E := E) hk a).preimage
    (continuous_id.prodMk (continuous_const (y := f)))

theorem neighborhood_basis (f : C(Y, E)) :
    (𝓝 f).HasBasis (fun p : Set Y × ℕ => IsCompact p.1 ∧ True)
      (fun p => near f p.1 ((1/2 : ℝ)^p.2)) :=
  nhds_basis_uniformity ((Metric.uniformity_basis_dist_pow
    (α := E) (r := (1/2 : ℝ)) (by norm_num) (by norm_num)).compactConvergenceUniformity)

end M1M3.CompactOpenPairTests

namespace M1M3.CompactTestNetworks

open Set Filter Topology TopologicalSpace Metric
open M1M3.CountableTopologyNetworks M1M3.CompactOpenPairTests

theorem compact_open_network {Y E : Type*} [TopologicalSpace Y] [SecondCountableTopology Y]
    [MetricSpace E] [SecondCountableTopology E] : Nonempty (Network C(Y, E)) := by
  classical
  let J := countableBasis Y × countableBasis E
  let region (a : J) := {g : C(Y, E) | MapsTo g a.1.val a.2.val}
  let net (T : Finset J) := ⋂ a ∈ T, region a
  refine ⟨⟨range net, countable_range _, ?_⟩⟩
  intro U ou f fu
  obtain ⟨⟨K, n⟩, ⟨hk, _⟩, nin⟩ := (neighborhood_basis f).mem_iff.mp (ou.mem_nhds fu)
  let r := (1/2 : ℝ)^n
  have rp : 0 < r := by dsimp [r]; positivity
  have localTest (y : K) : ∃ a : J, y.val ∈ a.1.val ∧ f ∈ region a ∧
      a.2.val ⊆ ball (f y.val) (r/2) := by
    obtain ⟨V, hV, fv, small⟩ := (isBasis_countableBasis E).exists_subset_of_mem_open
      (mem_ball_self (half_pos rp) : f y.val ∈ ball (f y.val) (r/2)) isOpen_ball
    obtain ⟨A, hA, ya, atv⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open
      (show y.val ∈ f ⁻¹' V from fv) ((isOpen_of_mem_countableBasis hV).preimage f.continuous)
    exact ⟨(⟨A, hA⟩, ⟨V, hV⟩), ya, atv, small⟩
  choose a ya fa small using localTest
  obtain ⟨D, cover⟩ := hk.elim_finite_subcover (fun y : K => (a y).1.val)
    (fun y => isOpen_of_mem_countableBasis (a y).1.property)
    (fun z hz => mem_iUnion.mpr ⟨⟨z, hz⟩, ya ⟨z, hz⟩⟩)
  let T := D.image a
  have fnet : f ∈ net T := by
    refine mem_iInter₂.mpr (fun b hb => ?_)
    obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hb
    exact fa y
  refine ⟨net T, mem_range_self T, fnet, fun g hg => nin ?_⟩
  intro z hz
  obtain ⟨y, dy, zy⟩ := mem_iUnion₂.mp (cover hz)
  have ga : g ∈ region (a y) := mem_iInter₂.mp hg (a y) (Finset.mem_image_of_mem a dy)
  have dz := mem_ball.mp (small y (ga zy))
  have df := mem_ball.mp (small y (fa y zy))
  have tri := dist_triangle (g z) (f y.val) (f z)
  rw [dist_comm (f y.val) (f z)] at tri
  change dist (g z) (f z) < r
  linarith

variable {X Y E : Type*} [TopologicalSpace X]

/-- Membership is determined by the observed values on the given set. -/
def Saturated (read : X → Y → E) (K : Set Y) (V : Set X) : Prop :=
  ∀ f ∈ V, ∀ g, EqOn (read f) (read g) K → g ∈ V

/-- Each neighbourhood contains an open neighbourhood determined by a single test. -/
def HasTestBasis (read : X → Y → E) (B : Set (Set Y)) : Prop :=
  ∀ U : Set X, IsOpen U → ∀ f ∈ U, ∃ K ∈ B,
    ∃ V : Set X, IsOpen V ∧ f ∈ V ∧ V ⊆ U ∧ Saturated read K V

theorem countable_support (N : Network X) (read : X → Y → E) (B : Set (Set Y))
    (empty : ∅ ∈ B) (join : ∀ K ∈ B, ∀ L ∈ B, K ∪ L ∈ B)
    (base : HasTestBasis read B) (D : Set (Set X)) (count : D.Countable)
    (openD : ∀ W ∈ D, IsOpen W) :
    ∃ K : ℕ → Set Y, Monotone K ∧ (∀ n, K n ∈ B) ∧
      ∀ W ∈ D, ∀ f ∈ W, ∃ n, ∀ g, EqOn (read f) (read g) (K n) → g ∈ W := by
  classical
  have : Countable D := count.to_subtype
  choose k kB v vo fv vw sat using
    fun (W : D) (f : W.val) => base W.val (openD W W.property) f.val f.property
  choose S cs cover using fun W : D => subcover N W.val (v W) (vo W) (fv W)
  let family : Set (Set Y) := insert ∅ (⋃ W : D, k W '' S W)
  have cf : family.Countable := (countable_iUnion fun W : D => (cs W).image _).insert _
  obtain ⟨d, hd⟩ := cf.exists_eq_range (insert_nonempty _ _)
  have db (i : ℕ) : d i ∈ B := by
    have hf : d i ∈ family := hd.symm ▸ mem_range_self i
    obtain h | h := mem_insert_iff.mp hf
    · exact h.symm ▸ empty
    · obtain ⟨W, f, _, eq⟩ := mem_iUnion.mp h
      exact eq ▸ kB W f
  refine ⟨accumulate d, monotone_accumulate, ?_, ?_⟩
  · intro n
    induction n with
    | zero => simpa using db 0
    | succ n ih => rw [accumulate_succ]; exact join _ ih _ (db _)
  · intro W wh f fh
    let w : D := ⟨W, wh⟩
    obtain ⟨a, sa, fv₁⟩ := cover w ⟨f, fh⟩
    have member : k w a ∈ family :=
      Or.inr (mem_iUnion.mpr ⟨w, mem_image_of_mem _ sa⟩)
    obtain ⟨i, ei⟩ : k w a ∈ range d := hd ▸ member
    refine ⟨i, fun g eq => vw w a (sat w a f fv₁ g (eq.mono ?_))⟩
    rw [← ei]
    exact subset_accumulate

theorem actual_compact_tests {Y E : Type*} [TopologicalSpace Y] [MetricSpace E] :
    HasTestBasis (fun f : C(Y, E) => (f : Y → E)) {K | IsCompact K} := by
  intro U ou f fu
  obtain ⟨⟨K, n⟩, ⟨hk, _⟩, sub⟩ := (neighborhood_basis f).mem_iff.mp (ou.mem_nhds fu)
  let r := (1/2 : ℝ)^n
  refine ⟨K, hk, near f K r, isOpen_near f hk r, ?_, sub, ?_⟩
  · intro x _
    simp only [dist_self]
    dsimp [r]; positivity
  · intro a ha g eq y hy
    rw [← show a y = g y from eq hy]
    exact ha y hy

end M1M3.CompactTestNetworks

end TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions
