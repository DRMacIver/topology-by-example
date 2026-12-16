/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Logic.Equiv.Nat
public import Mathlib.Order.Interval.Set.OrdConnectedComponent
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Algebra.InfiniteSum.Constructions
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Instances.Discrete
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.MonotoneConvergence
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.Polish.Bundle01`

Consolidated from 16 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BaireMetricC
section _Consolidated_001

/-!
# The Baire space of weight continuum

The countable power `ℕ → WithDiscreteTopology ℝ` of the real numbers with the discrete topology.
Its row of properties follows from the transfer theorems of the countable power; this file proves
the results about its metric shown on its page:

* `TopologyByExample.BaireMetricC.exists_metricSpace_baireDist`: the Baire metric `baireDist`
  (distance `(1/2)^n` between distinct sequences, `n` the first index at which they differ) is a
  metric inducing the product topology;
* `TopologyByExample.BaireMetricC.baireDist_le_max`: it is an ultrametric.

Both come from Mathlib's `PiNat` metric on countable products of discrete spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology

namespace TopologyByExample

namespace BaireMetricC

/-- The space: sequences of reals, each coordinate carrying the discrete topology. -/
abbrev Space : Type := ℕ → WithDiscreteTopology ℝ

open scoped Classical in
/-- The Baire metric: the distance between distinct sequences is `(1/2)^n`, where `n` is the first
index at which they differ, and the distance from a sequence to itself is `0`. -/
noncomputable def baireDist (x y : Space) : ℝ :=
  if x = y then 0 else (1 / 2 : ℝ) ^ PiNat.firstDiff x y

attribute [local instance] PiNat.dist in
/-- `baireDist` is the distance `PiNat.dist` of Mathlib's metric on countable products of discrete
spaces. -/
theorem baireDist_eq_dist (x y : Space) : baireDist x y = dist x y := by
  by_cases h : x = y
  · subst h
    simp [baireDist, PiNat.dist_self]
  · simp [baireDist, h, PiNat.dist_eq_of_ne h]

/-- The Baire metric is a metric whose open sets are exactly those of the product topology: there
is a metric space structure on the sequences whose distance is `baireDist` and whose topology is
the product topology. -/
theorem exists_metricSpace_baireDist :
    ∃ m : MetricSpace Space, (∀ x y, m.dist x y = baireDist x y) ∧
      m.toUniformSpace.toTopologicalSpace = (inferInstance : TopologicalSpace Space) :=
  ⟨PiNat.metricSpace, fun x y ↦ (baireDist_eq_dist x y).symm, rfl⟩

/-- The Baire metric is an ultrametric: `d(x, z) ≤ max (d(x, y)) (d(y, z))`. -/
theorem baireDist_le_max (x y z : Space) :
    baireDist x z ≤ max (baireDist x y) (baireDist y z) := by
  simp only [baireDist_eq_dist]
  exact PiNat.dist_triangle_nonarch x y z

end BaireMetricC

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.BernsteinMichaelLine
section _Consolidated_002

/-!
# The real line with the points of a Bernstein set isolated

Choose a Bernstein set `B ⊆ ℝ`: both `B` and its complement meet every uncountable closed subset
of `ℝ`. Refine the usual topology of the real line by making every point of `B` isolated. The
usual topology is coarser and metrizable, and the uncountably many isolated points of `B` violate
the countable chain condition. For Lindelöfness, given an open cover, the points outside `B` are
covered by usual open sets inside members of the cover; countably many of them already cover their
union `W`, and `ℝ \ W` is a closed subset of `B`, hence countable.

The declarations are in the namespace `TopologyByExample.BernsteinMichaelLine`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.BernsteinMichaelLine

open TopologyByExample.BernsteinUncountableClosed

/-- The real line in which the points of the Bernstein set are isolated. -/
@[ext]
structure Pt : Type where
  /-- The underlying real number. -/
  val : ℝ

/-- Open sets: every point outside the Bernstein set has a usual neighbourhood inside. -/
instance : TopologicalSpace Pt where
  IsOpen s := ∀ x ∈ s, x.val ∉ bern → ∃ U : Set ℝ, IsOpen U ∧ x.val ∈ U ∧ Pt.val ⁻¹' U ⊆ s
  isOpen_univ x _ _ := ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter s t hs ht x hx hb := by
    obtain ⟨U, hU, hxU, hUs⟩ := hs x hx.1 hb
    obtain ⟨V, hV, hxV, hVt⟩ := ht x hx.2 hb
    exact ⟨U ∩ V, hU.inter hV, ⟨hxU, hxV⟩, fun y hy ↦ ⟨hUs hy.1, hVt hy.2⟩⟩
  isOpen_sUnion S hS x hx hb := by
    obtain ⟨s, hsS, hxs⟩ := mem_sUnion.1 hx
    obtain ⟨U, hU, hxU, hUs⟩ := hS s hsS x hxs hb
    exact ⟨U, hU, hxU, hUs.trans (subset_sUnion_of_mem hsS)⟩

/-- The space is submetrizable. -/
theorem submetrizableSpace : SubmetrizableSpace Pt := by
  have hc : Continuous Pt.val := ⟨fun U hU x hx _ ↦ ⟨U, hU, hx, subset_rfl⟩⟩
  refine ⟨⟨TopologicalSpace.induced Pt.val inferInstance, continuous_iff_le_induced.1 hc, ?_⟩⟩
  exact @Topology.IsEmbedding.metrizableSpace Pt ℝ (TopologicalSpace.induced Pt.val inferInstance)
    _ _ Pt.val (@Topology.IsEmbedding.mk Pt ℝ (TopologicalSpace.induced Pt.val inferInstance) _
      Pt.val (@Topology.IsInducing.mk Pt ℝ (TopologicalSpace.induced Pt.val inferInstance) _
        Pt.val rfl) fun _ _ h ↦ Pt.ext h)

/-- The space does not satisfy the countable chain condition. -/
theorem not_ccc : ¬(∀ S : Set (Set Pt), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable) := by
  intro h
  let S : Set (Set Pt) := (fun x ↦ {x}) '' (Pt.val ⁻¹' bern)
  have hS := h S (by
    rintro _ ⟨x, hx, rfl⟩
    refine ⟨fun y hy hyb ↦ ?_, singleton_nonempty x⟩
    rw [mem_singleton_iff.1 hy] at hyb
    exact absurd hx hyb) (by
    rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩ hxy
    exact disjoint_singleton.2 fun h ↦ hxy (by rw [h]))
  have hc : (Pt.val ⁻¹' bern).Countable :=
    (hS.preimage (f := fun x : Pt ↦ ({x} : Set Pt)) singleton_injective).mono
      fun x hx ↦ show ({x} : Set Pt) ∈ S from ⟨x, hx, rfl⟩
  apply not_countable_bern
  have : bern = Pt.val '' (Pt.val ⁻¹' bern) := by
    ext r
    exact ⟨fun hr ↦ ⟨⟨r⟩, hr, rfl⟩, fun ⟨x, hx, hxr⟩ ↦ hxr ▸ hx⟩
  rw [this]
  exact hc.image _

/-- The space is Lindelöf. -/
theorem lindelofSpace : LindelofSpace Pt := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hU hcov ↦ ?_⟩
  have hx : ∀ x : {x : Pt // x.val ∉ bern}, ∃ i, ∃ V : Set ℝ,
      IsOpen V ∧ x.val.val ∈ V ∧ Pt.val ⁻¹' V ⊆ U i := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ x.val))
    obtain ⟨V, hV, hxV, hVU⟩ := hU i x.val hi x.property
    exact ⟨i, V, hV, hxV, hVU⟩
  choose idx V hV hxV hVU using hx
  obtain ⟨T, hT, hTU⟩ := isOpen_iUnion_countable V hV
  have hWc : ((⋃ x, V x)ᶜ).Countable := by
    by_contra hunc
    obtain ⟨r, hrW, hrb⟩ := meets_compl (isOpen_iUnion hV).isClosed_compl hunc
    exact hrW (mem_iUnion.2 ⟨⟨⟨r⟩, hrb⟩, hxV _⟩)
  have hy : ∀ r : ↥((⋃ x, V x)ᶜ), ∃ i, (⟨r.val⟩ : Pt) ∈ U i := fun r ↦
    mem_iUnion.1 (hcov (mem_univ _))
  choose jdx hjdx using hy
  have : Countable ↥((⋃ x, V x)ᶜ) := hWc.to_subtype
  refine ⟨idx '' T ∪ range jdx, (hT.image _).union (countable_range _), fun z _ ↦ ?_⟩
  by_cases hz : z.val ∈ ⋃ x, V x
  · rw [← hTU] at hz
    obtain ⟨x, hxT, hzx⟩ := mem_iUnion₂.1 hz
    exact mem_iUnion₂.2 ⟨idx x, Or.inl ⟨x, hxT, rfl⟩, hVU x hzx⟩
  · exact mem_iUnion₂.2 ⟨jdx ⟨z.val, hz⟩, Or.inr ⟨_, rfl⟩, hjdx _⟩

end TopologyByExample.BernsteinMichaelLine

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CantorBranchRefinement
section _Consolidated_003

/-!
# A hereditarily Lindelöf refinement of the Cantor topology of weight above `𝔠`

Let `κ` be the least cardinal with `𝔠 < 2 ^ κ`, so that `κ ≤ 𝔠` and `2 ^ λ ≤ 𝔠` for every
`λ < κ`. The binary tree of height `κ` (the binary strings indexed by initial segments
`[0, w]` of a well-order of type `κ`) then has at most `𝔠` nodes, so it injects into the Cantor
space. Refine the induced topology by declaring open the complement of the set of nodes of each of
the `2 ^ κ` branches.

Distinct branches meet in an initial segment of each, so on one branch every basic open set
traces a set of the form `C ∩ [w, κ)` with `C` open in the Cantor topology. Choosing, for each
member of a countable base of the Cantor space, the least such `w` shows that each branch is
hereditarily Lindelöf; choosing one basic set for each base member leaves uncovered only points of
countably many branches, so the whole space is hereditarily Lindelöf. It is Hausdorff and totally
disconnected because it refines a subspace of the Cantor space. Finally, in a hereditarily
Lindelöf space every open set is a countable union of members of any base, so a base of size at
most `𝔠` would give at most `𝔠` open sets, whereas the `2 ^ κ > 𝔠` branch complements are
distinct open sets.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.CantorBranchRefinement

/-- The least cardinal `κ` with `𝔠 < 2 ^ κ`. -/
def kappa : Cardinal.{0} := sInf {c : Cardinal.{0} | 𝔠 < 2 ^ c}

theorem continuum_lt_two_pow_kappa : 𝔠 < 2 ^ kappa :=
  csInf_mem (s := {c : Cardinal.{0} | 𝔠 < 2 ^ c}) ⟨𝔠, cantor 𝔠⟩

theorem two_pow_le_of_lt_kappa {c : Cardinal.{0}} (h : c < kappa) : 2 ^ c ≤ 𝔠 :=
  not_lt.1 fun h' ↦ notMem_of_lt_csInf' h h'

theorem kappa_le_continuum : kappa ≤ 𝔠 :=
  csInf_le' (s := {c : Cardinal.{0} | 𝔠 < 2 ^ c}) (cantor 𝔠)

theorem aleph0_le_kappa : ℵ₀ ≤ kappa := by
  by_contra h
  have h2 : 2 ^ kappa < ℵ₀ := power_lt_aleph0 (by simp) (not_le.1 h)
  exact (h2.trans aleph0_lt_continuum).not_gt continuum_lt_two_pow_kappa

/-- The levels of the tree: a well-order of type `kappa`. -/
abbrev W : Type := kappa.ord.ToType

theorem mk_W : #W = kappa := mk_ord_toType kappa

theorem mk_Iic_lt (w : W) : #(Iic w) < kappa := by
  have h1 : #(Iio w) < kappa := by
    have := Cardinal.mk_Iio_lt w (by rw [mk_W, Ordinal.type_toType])
    rwa [mk_W] at this
  rw [← insert_Iio]
  exact mk_insert_le.trans_lt
    (add_lt_of_lt aleph0_le_kappa h1 (one_lt_aleph0.trans_le aleph0_le_kappa))

/-- A node of the binary tree of height `kappa`: a level and a binary string on the levels up to
it, recorded as a function on all levels that vanishes beyond the level. -/
@[ext] structure Node where
  /-- The level of the node. -/
  len : W
  /-- The bits of the node, `false` beyond its level. -/
  bits : W → Bool
  /-- The bits vanish beyond the level. -/
  bits_eq : ∀ v, len < v → bits v = false

theorem mk_node_le : #Node ≤ 𝔠 := by
  have hfib (w : W) : #(Node.len ⁻¹' {w}) ≤ 𝔠 := by
    refine (mk_le_of_injective
      (f := fun p : (Node.len ⁻¹' {w}) ↦ fun v : Iic w ↦ p.val.bits v) ?_).trans ?_
    · intro p q h
      have hp : p.val.len = w := p.property
      have hq : q.val.len = w := q.property
      refine Subtype.ext (Node.ext (hp.trans hq.symm) (funext fun v ↦ ?_))
      by_cases hv : v ≤ w
      · exact congrFun h ⟨v, hv⟩
      · rw [p.val.bits_eq v (by rw [hp]; exact lt_of_not_ge hv),
          q.val.bits_eq v (by rw [hq]; exact lt_of_not_ge hv)]
    · have : #(Iic w → Bool) = 2 ^ #(Iic w) := by simp
      rw [this]
      exact two_pow_le_of_lt_kappa (mk_Iic_lt w)
  calc #Node ≤ #W * 𝔠 := mk_le_mk_mul_of_mk_preimage_le Node.len hfib
    _ ≤ 𝔠 * 𝔠 := by rw [mk_W]; exact mul_le_mul' kappa_le_continuum le_rfl
    _ = 𝔠 := continuum_mul_self

/-- The node of the branch `b` at level `w`. -/
def node (b : W → Bool) (w : W) : Node where
  len := w
  bits v := if v ≤ w then b v else false
  bits_eq v hv := by simp [not_le.2 hv]

/-- The set of nodes of the branch `b`. -/
def br (b : W → Bool) : Set Node := range (node b)

theorem node_eq_node {b c : W → Bool} {w w' : W} (h : node b w = node c w') :
    w = w' ∧ ∀ v ≤ w, b v = c v := by
  have hl : w = w' := congrArg Node.len h
  subst hl
  refine ⟨rfl, fun v hv ↦ ?_⟩
  have := congrFun (congrArg Node.bits h) v
  simpa [node, hv] using this

theorem node_mem_br_of_le {b d : W → Bool} {w v : W} (h : node b w ∈ br d) (hv : v ≤ w) :
    node b v ∈ br d := by
  obtain ⟨w', hw'⟩ := h
  obtain ⟨rfl, hbd⟩ := node_eq_node hw'
  refine ⟨v, Node.ext rfl (funext fun u ↦ ?_)⟩
  by_cases hu : u ≤ v
  · simp [node, hu, hbd u (hu.trans hv)]
  · simp [node, hu]

theorem br_injective : Function.Injective br := fun b d h ↦ funext fun w ↦ by
  have : node b w ∈ br d := h ▸ mem_range_self w
  obtain ⟨w', hw'⟩ := this
  obtain ⟨rfl, hdb⟩ := node_eq_node hw'
  exact (hdb w' le_rfl).symm

/-- The Cantor space. -/
abbrev Cantor : Type := ℕ → Bool

theorem exists_embedding : Nonempty (Node ↪ Cantor) := by
  rw [← Cardinal.le_def]
  have : #Cantor = 𝔠 := by simp [Cantor]
  rw [this]
  exact mk_node_le

/-- A fixed injection of the tree into the Cantor space. -/
def emb : Node ↪ Cantor := exists_embedding.some

/-- The union of the node sets of finitely many branches. -/
def out (F : Finset (W → Bool)) : Set Node := ⋃ b ∈ F, br b

theorem mem_out {x : Node} {F : Finset (W → Bool)} : x ∈ out F ↔ ∃ b ∈ F, x ∈ br b := by
  simp [out]

/-- A basic open set: the trace of a set of the Cantor space with finitely many branches
removed. -/
def basic (c : Set Cantor) (F : Finset (W → Bool)) : Set Node := emb ⁻¹' c \ out F

/-- A set of nodes is open if each of its points has a basic neighbourhood inside it, built from
the countable base of the Cantor space. -/
def IsOpenNode (V : Set Node) : Prop :=
  ∀ x ∈ V, ∃ c ∈ countableBasis Cantor, ∃ F : Finset (W → Bool), x ∈ basic c F ∧ basic c F ⊆ V

theorem exists_basis_mem (x : Node) : ∃ c ∈ countableBasis Cantor, emb x ∈ c := by
  obtain ⟨c, hc, hxc, -⟩ := (isBasis_countableBasis Cantor).exists_subset_of_mem_open
    (mem_univ (emb x)) isOpen_univ
  exact ⟨c, hc, hxc⟩

instance : TopologicalSpace Node where
  IsOpen := IsOpenNode
  isOpen_univ x _ := by
    obtain ⟨c, hc, hxc⟩ := exists_basis_mem x
    exact ⟨c, hc, ∅, ⟨hxc, by simp [mem_out]⟩, subset_univ _⟩
  isOpen_inter V V' hV hV' x hx := by
    classical
    obtain ⟨c, hc, F, hxF, hF⟩ := hV x hx.1
    obtain ⟨c', hc', F', hxF', hF'⟩ := hV' x hx.2
    obtain ⟨c'', hc'', hx'', hsub⟩ := (isBasis_countableBasis Cantor).exists_subset_of_mem_open
      (show emb x ∈ c ∩ c' from ⟨hxF.1, hxF'.1⟩)
      (((isBasis_countableBasis Cantor).isOpen hc).inter
        ((isBasis_countableBasis Cantor).isOpen hc'))
    have hsplit (y : Node) (hy : y ∉ out (F ∪ F')) : y ∉ out F ∧ y ∉ out F' := by
      simp only [mem_out, Finset.mem_union, not_exists, not_and] at hy ⊢
      exact ⟨fun b hb ↦ hy b (Or.inl hb), fun b hb ↦ hy b (Or.inr hb)⟩
    refine ⟨c'', hc'', F ∪ F', ⟨hx'', ?_⟩, fun y hy ↦
      ⟨hF ⟨(hsub hy.1).1, (hsplit y hy.2).1⟩, hF' ⟨(hsub hy.1).2, (hsplit y hy.2).2⟩⟩⟩
    simp only [mem_out, Finset.mem_union, not_exists, not_and]
    intro b hb
    rcases hb with hb | hb
    · exact fun h ↦ hxF.2 (mem_out.2 ⟨b, hb, h⟩)
    · exact fun h ↦ hxF'.2 (mem_out.2 ⟨b, hb, h⟩)
  isOpen_sUnion S hS x hx := by
    obtain ⟨V, hVS, hxV⟩ := hx
    obtain ⟨c, hc, F, hxF, hsub⟩ := hS V hVS x hxV
    exact ⟨c, hc, F, hxF, hsub.trans (subset_sUnion_of_mem hVS)⟩

theorem isOpen_iff {V : Set Node} : IsOpen V ↔ IsOpenNode V := Iff.rfl

theorem continuous_emb : Continuous emb := by
  refine continuous_def.2 fun O hO x hx ↦ ?_
  obtain ⟨c, hc, hxc, hcO⟩ := (isBasis_countableBasis Cantor).exists_subset_of_mem_open hx hO
  exact ⟨c, hc, ∅, ⟨hxc, by simp [mem_out]⟩, fun y hy ↦ hcO hy.1⟩

instance : T2Space Node := T2Space.of_injective_continuous emb.injective continuous_emb

instance : TotallyDisconnectedSpace Node where
  isTotallyDisconnected_univ S _ hS := by
    have h := (hS.image emb continuous_emb.continuousOn)
    have hsub : (emb '' S).Subsingleton :=
      TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) h
    exact (emb.injective.subsingleton_image_iff).1 hsub

/-- On one branch, countably many members of an open family cover all the branch points covered
by the family. -/
theorem exists_countable_of_branch (b : W → Bool) {ι : Type*} (U : ι → Set Node)
    (hU : ∀ i, IsOpen (U i)) :
    ∃ r : Set ι, r.Countable ∧ ∀ i w, node b w ∈ U i → node b w ∈ ⋃ j ∈ r, U j := by
  classical
  let S : countableBasis Cantor → Set W :=
    fun c ↦ {w | ∃ i F, node b w ∈ basic c F ∧ basic c F ⊆ U i}
  have key (c : countableBasis Cantor) :
      ∃ r : Set ι, r.Countable ∧ ∀ w ∈ S c, node b w ∈ ⋃ j ∈ r, U j := by
    by_cases hne : (S c).Nonempty
    · obtain ⟨i, F, hx, hsub⟩ : WellFoundedLT.min (S c) hne ∈ S c :=
        WellFounded.min_mem _ _ _
      refine ⟨{i}, countable_singleton i, fun w hw ↦ mem_biUnion (mem_singleton i) (hsub ⟨?_, ?_⟩)⟩
      · obtain ⟨i', F', hx', -⟩ := hw
        exact hx'.1
      · intro hw'
        obtain ⟨d, hd, hwd⟩ := mem_out.1 hw'
        exact hx.2 (mem_out.2 ⟨d, hd, node_mem_br_of_le hwd (WellFoundedLT.min_le hw)⟩)
    · exact ⟨∅, countable_empty, fun w hw ↦ (hne ⟨w, hw⟩).elim⟩
  choose r hr hcov using key
  have : Countable (countableBasis Cantor) := (countable_countableBasis Cantor).to_subtype
  refine ⟨⋃ c, r c, countable_iUnion hr, fun i w hw ↦ ?_⟩
  obtain ⟨c, hc, F, hxF, hsub⟩ := hU i _ hw
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hcov ⟨c, hc⟩ w ⟨i, F, hxF, hsub⟩)
  exact mem_iUnion₂.2 ⟨j, mem_iUnion.2 ⟨_, hj⟩, hxj⟩

/-- Every family of open sets has a countable subfamily with the same union. -/
theorem exists_countable {ι : Type*} (U : ι → Set Node) (hU : ∀ i, IsOpen (U i)) :
    ∃ r : Set ι, r.Countable ∧ ⋃ i, U i ⊆ ⋃ j ∈ r, U j := by
  classical
  have pick (c : countableBasis Cantor) : ∃ r : Set ι, r.Countable ∧
      ∃ G : Finset (W → Bool), ∀ i F, basic c F ⊆ U i →
        ∀ x ∈ basic c F, x ∈ ⋃ j ∈ r, U j ∨ x ∈ out G := by
    by_cases h : ∃ i F, basic c F ⊆ U i
    · obtain ⟨i, F, h⟩ := h
      refine ⟨{i}, countable_singleton i, F, fun _ _ _ x hx ↦ ?_⟩
      by_cases hxF : x ∈ out F
      · exact Or.inr hxF
      · exact Or.inl (mem_biUnion (mem_singleton i) (h ⟨hx.1, hxF⟩))
    · simp only [not_exists] at h
      exact ⟨∅, countable_empty, ∅, fun i F hF ↦ absurd hF (h i F)⟩
  choose r hr G hG using pick
  choose rb hrb hcov using fun b : W → Bool ↦ exists_countable_of_branch b U hU
  have : Countable (countableBasis Cantor) := (countable_countableBasis Cantor).to_subtype
  let B : Set (W → Bool) := ⋃ c, (G c : Set (W → Bool))
  have hB : B.Countable := countable_iUnion fun c ↦ (G c).countable_toSet
  refine ⟨(⋃ c, r c) ∪ ⋃ b ∈ B, rb b, (countable_iUnion hr).union (hB.biUnion fun b _ ↦ hrb b),
    fun x hx ↦ ?_⟩
  obtain ⟨i, hxi⟩ := mem_iUnion.1 hx
  obtain ⟨c, hc, F, hxF, hsub⟩ := hU i x hxi
  rcases hG ⟨c, hc⟩ i F hsub x hxF with h | h
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 h
    exact mem_iUnion₂.2 ⟨j, Or.inl (mem_iUnion.2 ⟨_, hj⟩), hxj⟩
  · obtain ⟨d, hd, w, rfl⟩ := mem_out.1 h
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hcov d i w hxi)
    exact mem_iUnion₂.2 ⟨j, Or.inr (mem_biUnion (mem_iUnion.2 ⟨_, hd⟩) hj), hxj⟩

instance : HereditarilyLindelofSpace Node where
  isHereditarilyLindelof_univ _ _ := isLindelof_of_countable_subcover fun U hU hs ↦ by
    obtain ⟨r, hr, hsub⟩ := exists_countable U hU
    exact ⟨r, hr, hs.trans hsub⟩

theorem isOpen_compl_br (b : W → Bool) : IsOpen (br b)ᶜ := fun x hx ↦ by
  obtain ⟨c, hc, hxc⟩ := exists_basis_mem x
  refine ⟨c, hc, {b}, ⟨hxc, fun h ↦ ?_⟩, fun y hy hyb ↦ hy.2 (mem_out.2 ⟨b, by simp, hyb⟩)⟩
  obtain ⟨d, hd, hxd⟩ := mem_out.1 h
  rw [Finset.mem_singleton] at hd
  exact hx (hd ▸ hxd)

/-- The tree does not have weight at most `𝔠`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Node := by
  rintro ⟨B, hB, hcard⟩
  have rep (b : W → Bool) :
      ∃ r : Set B, r.Countable ∧ (br b)ᶜ = ⋃ s ∈ r, (s : Set Node) := by
    obtain ⟨r, hr, hsub⟩ := exists_countable
      (fun s : {s : B // (s : Set Node) ⊆ (br b)ᶜ} ↦ (s.val : Set Node))
      (fun s ↦ hB.isOpen s.val.property)
    refine ⟨Subtype.val '' r, hr.image _, subset_antisymm ?_ ?_⟩
    · intro x hx
      obtain ⟨s, hsB, hxs, hs⟩ := hB.exists_subset_of_mem_open hx (isOpen_compl_br b)
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hsub (mem_iUnion.2 ⟨⟨⟨s, hsB⟩, hs⟩, hxs⟩))
      exact mem_iUnion₂.2 ⟨j.val, mem_image_of_mem _ hj, hxj⟩
    · intro x hx
      obtain ⟨s, ⟨j, -, rfl⟩, hxs⟩ := mem_iUnion₂.1 hx
      exact j.property hxs
  choose R hR hRe using rep
  have hinj : Function.Injective fun b : W → Bool ↦
      (⟨R b, (hR b).le_aleph0⟩ : {t : Set B // #t ≤ ℵ₀}) := by
    intro b d h
    have h' : R b = R d := congrArg Subtype.val h
    apply br_injective
    rw [← compl_inj_iff, hRe b, hRe d, h']
  have hle := (mk_le_of_injective hinj).trans (mk_bounded_set_le B ℵ₀)
  have h2 : #(W → Bool) = 2 ^ kappa := by rw [← mk_W]; simp
  rw [h2] at hle
  have h3 : max #B ℵ₀ ^ ℵ₀ ≤ 𝔠 := by
    calc max #B ℵ₀ ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := power_le_power_right (max_le hcard aleph0_le_continuum)
      _ = 𝔠 := continuum_power_aleph0
  exact (hle.trans h3).not_gt continuum_lt_two_pow_kappa

end TopologyByExample.CantorBranchRefinement

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.CantorCocountableExtension
section _Consolidated_004

/-!
# The countable-complement extension of the Cantor set

The space `TopologyByExample.CantorCocountableExtension`.

Refine the Cantor space `ℕ → Bool` by declaring a set open when each of its points has a Cantor
neighbourhood that it contains up to countably many points (the countable-complement extension).
Clopen cylinders stay clopen, so the space is totally separated. For a cover of a subset by open
sets, the corresponding Cantor neighbourhoods have a countable subcover, which covers by the
original sets up to a countable remainder, so the space is hereditarily Lindelöf. Every countable
set is closed, while every Cantor neighbourhood is uncountable; so a point lies in the closure of
its complement but not in the closure of any countable part of it, and tightness is not countable.

This witness differs from the one proposed with the claim (copies of Moore's L-space with an
added point); no regularity is required by the statement.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The Cantor set `ℕ → Bool` with the countable-complement extension of its topology. -/
def CantorCocountableExtension : Type := ℕ → Bool

namespace CantorCocountableExtension

/-- The identification of `CantorCocountableExtension` with the Cantor set. -/
def toCantor : CantorCocountableExtension ≃ (ℕ → Bool) := Equiv.refl _

/-- A set is open when each of its points has a Cantor neighbourhood contained in it up to
countably many points. -/
instance : TopologicalSpace CantorCocountableExtension where
  IsOpen s := ∀ x ∈ s, ∃ U : Set (ℕ → Bool), IsOpen U ∧ toCantor x ∈ U ∧
    (toCantor ⁻¹' U \ s).Countable
  isOpen_univ x _ := ⟨univ, isOpen_univ, mem_univ _, by simp⟩
  isOpen_inter s t hs ht x hx := by
    obtain ⟨U, hU, hxU, hUs⟩ := hs x hx.1
    obtain ⟨V, hV, hxV, hVt⟩ := ht x hx.2
    refine ⟨U ∩ V, hU.inter hV, ⟨hxU, hxV⟩, (hUs.union hVt).mono ?_⟩
    rintro y ⟨⟨hyU, hyV⟩, hy⟩
    by_cases hys : y ∈ s
    · exact Or.inr ⟨hyV, fun hyt => hy ⟨hys, hyt⟩⟩
    · exact Or.inl ⟨hyU, hys⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨s, hsS, hxs⟩ := mem_sUnion.1 hx
    obtain ⟨U, hU, hxU, hUs⟩ := hS s hsS x hxs
    exact ⟨U, hU, hxU, hUs.mono (sdiff_subset_sdiff_right (subset_sUnion_of_mem hsS))⟩

/-- The open sets of `CantorCocountableExtension`. -/
theorem isOpen_iff (s : Set CantorCocountableExtension) :
    IsOpen s ↔ ∀ x ∈ s, ∃ U : Set (ℕ → Bool), IsOpen U ∧ toCantor x ∈ U ∧
      (toCantor ⁻¹' U \ s).Countable :=
  Iff.rfl

/-- Preimages of open subsets of the Cantor set are open. -/
theorem isOpen_preimage {s : Set (ℕ → Bool)} (hs : IsOpen s) : IsOpen (toCantor ⁻¹' s) :=
  (isOpen_iff _).2 fun x hx => ⟨s, hs, hx, by simp⟩

/-- Countable sets are closed. -/
theorem isClosed_of_countable {C : Set CantorCocountableExtension} (hC : C.Countable) :
    IsClosed C :=
  ⟨(isOpen_iff _).2 fun x _ => ⟨univ, isOpen_univ, mem_univ _, by simpa using hC⟩⟩

/-- The space is totally separated. -/
instance : TotallySeparatedSpace CantorCocountableExtension := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy => ?_
  have hxy' : toCantor x ≠ toCantor y := toCantor.injective.ne hxy
  obtain ⟨n, hn⟩ := Function.ne_iff.1 hxy'
  let K : Set (ℕ → Bool) := {z | z n = toCantor x n}
  have hK : IsClopen K := (isClopen_discrete {toCantor x n}).preimage (continuous_apply n)
  refine ⟨toCantor ⁻¹' K, ⟨⟨?_⟩, isOpen_preimage hK.isOpen⟩, rfl, fun h => hn h.symm⟩
  rw [← preimage_compl]
  exact isOpen_preimage hK.isClosed.isOpen_compl

/-- Every subset is Lindelöf. -/
theorem isLindelof (t : Set CantorCocountableExtension) : IsLindelof t := by
  refine isLindelof_of_countable_subcover fun {ι} U hU htU => ?_
  have h : ∀ x : t, ∃ i, ∃ V : Set (ℕ → Bool), IsOpen V ∧ (x : CantorCocountableExtension) ∈ U i ∧
      toCantor x ∈ V ∧ (toCantor ⁻¹' V \ U i).Countable := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.1 (htU x.property)
    obtain ⟨V, hV, hxV, hVc⟩ := (isOpen_iff _).1 (hU i) x hi
    exact ⟨i, V, hV, hi, hxV, hVc⟩
  choose i V hVo hxU hxV hVc using h
  have hL : IsLindelof (toCantor '' t) := HereditarilyLindelofSpace.isLindelof _
  obtain ⟨r, hrc, hr⟩ := hL.elim_countable_subcover V hVo
    (by rintro _ ⟨x, hx, rfl⟩; exact mem_iUnion.2 ⟨⟨x, hx⟩, hxV _⟩)
  let R : Set t := {y | (y : CantorCocountableExtension) ∉ ⋃ x ∈ r, U (i x)}
  have hRc : R.Countable := by
    refine ((hrc.biUnion fun x _ => hVc x).preimage Subtype.val_injective).mono ?_
    intro y hy
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 (hr ⟨y, y.property, rfl⟩)
    exact mem_iUnion₂.2 ⟨x, hx, hyx, fun h => hy (mem_iUnion₂.2 ⟨x, hx, h⟩)⟩
  refine ⟨i '' (r ∪ R), (hrc.union hRc).image i, fun y hy => ?_⟩
  by_cases h : y ∈ ⋃ x ∈ r, U (i x)
  · obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 h
    exact mem_iUnion₂.2 ⟨i x, ⟨x, Or.inl hx, rfl⟩, hyx⟩
  · exact mem_iUnion₂.2 ⟨i ⟨y, hy⟩, ⟨⟨y, hy⟩, Or.inr h, rfl⟩, hxU _⟩

/-- The space is hereditarily Lindelöf. -/
instance : HereditarilyLindelofSpace CantorCocountableExtension := ⟨fun t _ => isLindelof t⟩

/-- Every Cantor neighbourhood of a point is uncountable. -/
theorem not_countable_of_mem_nhds {p : ℕ → Bool} {V : Set (ℕ → Bool)} (hV : V ∈ 𝓝 p) :
    ¬ V.Countable := by
  have h2 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := by simp
  intro hVc
  obtain ⟨t, ⟨x, n, rfl⟩, hpt, htV⟩ :=
    (PiNat.isTopologicalBasis_cylinders fun _ : ℕ => Bool).mem_nhds_iff.1 hV
  let ψ : (ℕ → Bool) → (ℕ → Bool) := fun w k => if k < n then p k else w (k - n)
  have hψ : Function.Injective ψ := by
    intro w w' h
    funext m
    have := congrFun h (m + n)
    simpa [ψ] using this
  have hψV : range ψ ⊆ V := by
    rintro _ ⟨w, rfl⟩
    refine htV fun i hi => ?_
    simp only [ψ, hi, ite_true]
    exact hpt i hi
  have hcount : Countable (ℕ → Bool) := by
    have := ((hVc.mono hψV).preimage hψ)
    rw [preimage_range] at this
    exact countable_univ_iff.1 this
  exact absurd (h2 ▸ Cardinal.mk_le_aleph0_iff.2 hcount)
    (not_le.2 Cardinal.aleph0_lt_continuum)

/-- The space does not have countable tightness. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace CantorCocountableExtension := by
  intro h
  let p : CantorCocountableExtension := fun _ => false
  have hp : p ∈ closure ({p}ᶜ : Set CantorCocountableExtension) := by
    refine mem_closure_iff.2 fun o ho hpo => ?_
    obtain ⟨V, hV, hpV, hVc⟩ := (isOpen_iff _).1 ho p hpo
    by_contra hne
    refine not_countable_of_mem_nhds (hV.mem_nhds hpV) ?_
    rw [← toCantor.image_preimage V]
    refine Countable.image (((hVc.union (countable_singleton p))).mono ?_) _
    intro y hy
    by_cases hyo : y ∈ o
    · exact Or.inr (by_contra fun hyp => hne ⟨y, hyo, hyp⟩)
    · exact Or.inl ⟨hy, hyo⟩
  obtain ⟨C, hCA, hCc, hpC⟩ := h.out _ p hp
  rw [(isClosed_of_countable hCc).closure_eq] at hpC
  exact hCA hpC rfl

end CantorCocountableExtension

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CantorSetCofiniteArcs
section _Consolidated_005

/-!
# Cantor set with cofinite arcs across dyadic gaps

We construct the space `TopologyByExample.CantorCofiniteArcs`, obtained from the unit interval
`[0, 1]` by replacing the topology on each complementary gap of the middle-thirds Cantor set with
the cofinite topology while requiring every neighbourhood of a gap endpoint to contain the whole
gap.

The Cantor set is represented via the Cantor function `cantorFun : ℝ → ℝ` as the complement of the
open set `locConst` of points near which `cantorFun` is locally constant. The identity from `[0, 1]`
is a continuous bijection, which immediately yields compactness, connectedness and arc
connectedness. We also prove `PrespectralSpace`, `LocallyArcConnectedSpace`, `T0Space`,
`¬ T1Space`, `¬ FSpace`, and `¬ IsMeagre Set.univ`.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it, incorporating the Cantor function and gap space
definitions drafted by Claude (Anthropic's AI model).
-/

@[expose] public section

open Set Filter Topology unitInterval

namespace TopologyByExample

namespace CantorCofiniteArcs

/-! ### The Cantor function -/

/-- One step of the self-similar iteration defining the Cantor function. -/
noncomputable def step (f : ℝ → ℝ) (t : ℝ) : ℝ :=
  if t ≤ 1 / 3 then f (3 * t) / 2 else if t ≤ 2 / 3 then 1 / 2 else (1 + f (3 * t - 2)) / 2

/-- The iterates, started at the clamp of the identity to `[0, 1]`. -/
noncomputable def approx : ℕ → ℝ → ℝ
  | 0 => fun t ↦ max 0 (min t 1)
  | n + 1 => step (approx n)

/-- The conditions preserved by `step`. -/
private structure Good (f : ℝ → ℝ) : Prop where
  cont : Continuous f
  mono : Monotone f
  zero : ∀ t ≤ 0, f t = 0
  one : ∀ t, 1 ≤ t → f t = 1

private theorem Good.nonneg {f : ℝ → ℝ} (h : Good f) (t : ℝ) : 0 ≤ f t := by
  have := h.mono (min_le_left t 0)
  rw [h.zero _ (min_le_right t 0)] at this
  exact this

private theorem Good.le_one {f : ℝ → ℝ} (h : Good f) (t : ℝ) : f t ≤ 1 := by
  have := h.mono (le_max_left t 1)
  rw [h.one _ (le_max_right t 1)] at this
  exact this

private theorem Good.step {f : ℝ → ℝ} (h : Good f) : Good (step f) := by
  have h0 := h.zero 0 le_rfl
  have h1 := h.one 1 le_rfl
  refine ⟨?_, ?_, ?_, ?_⟩
  · have hg2 : Continuous fun t : ℝ ↦
        if t ≤ 2 / 3 then (1 / 2 : ℝ) else (1 + f (3 * t - 2)) / 2 := by
      refine Continuous.if_le continuous_const ?_ continuous_id continuous_const ?_
      · exact (continuous_const.add (h.cont.comp (by fun_prop))).div_const 2
      · intro x hx
        have : x = 2 / 3 := hx
        subst this
        norm_num [h0]
    unfold CantorCofiniteArcs.step
    refine Continuous.if_le ((h.cont.comp (by fun_prop)).div_const 2) hg2 continuous_id
      continuous_const ?_
    intro x hx
    have : x = 1 / 3 := hx
    subst this
    norm_num [h1]
  · intro a b hab
    unfold CantorCofiniteArcs.step
    have m1 : f (3 * a) ≤ f (3 * b) := h.mono (by linarith)
    have m2 : f (3 * a - 2) ≤ f (3 * b - 2) := h.mono (by linarith)
    have a1 := h.le_one (3 * a)
    have a2 := h.nonneg (3 * b - 2)
    have a3 := h.nonneg (3 * a - 2)
    have a4 := h.le_one (3 * b)
    split_ifs <;> linarith
  · intro t ht
    have h3 : t ≤ 1 / 3 := by linarith
    simp only [CantorCofiniteArcs.step, h3, ↓reduceIte, h.zero (3 * t) (by linarith)]
    norm_num
  · intro t ht
    have h3 : ¬ t ≤ 1 / 3 := by linarith
    have h4 : ¬ t ≤ 2 / 3 := by linarith
    simp only [CantorCofiniteArcs.step, h3, h4, ↓reduceIte, h.one (3 * t - 2) (by linarith)]
    norm_num

private theorem good_approx (n : ℕ) : Good (approx n) := by
  induction n with
  | zero =>
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact continuous_const.max (continuous_id.min continuous_const)
    · intro a b hab
      exact max_le_max le_rfl (min_le_min hab le_rfl)
    · intro t ht
      simp [approx, ht]
    · intro t ht
      simp [approx, ht]
  | succ n ih => exact ih.step

private theorem step_sub_le {f g : ℝ → ℝ} {δ : ℝ} (h : ∀ s, |f s - g s| ≤ δ) (t : ℝ) :
    |step f t - step g t| ≤ δ / 2 := by
  unfold CantorCofiniteArcs.step
  have h1 := abs_le.1 (h (3 * t))
  have h2 := abs_le.1 (h (3 * t - 2))
  rw [abs_le]
  split_ifs <;> constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]

private theorem approx_sub_le (n : ℕ) (t : ℝ) : |approx (n + 1) t - approx n t| ≤ (1 / 2) ^ n := by
  induction n generalizing t with
  | zero =>
    have h0 := good_approx 0
    have h1 := good_approx 1
    rw [abs_le]
    have := h0.nonneg t; have := h0.le_one t; have := h1.nonneg t; have := h1.le_one t
    constructor <;> simp <;> linarith
  | succ n ih =>
    have := step_sub_le (f := approx (n + 1)) (g := approx n) ih t
    simpa [approx, pow_succ, mul_comm, div_eq_mul_inv] using this

private theorem summable_approx_sub (t : ℝ) : Summable fun n ↦ approx (n + 1) t - approx n t :=
  Summable.of_norm_bounded (summable_geometric_of_lt_one (by norm_num) (by norm_num))
    fun n ↦ approx_sub_le n t

/-- The Cantor function on `ℝ`, extended by `0` on `(-∞, 0]` and `1` on `[1, ∞)`. -/
noncomputable def cantorFun (t : ℝ) : ℝ := approx 0 t + ∑' n, (approx (n + 1) t - approx n t)

theorem continuous_cantorFun : Continuous cantorFun := by
  have h0 : Continuous (approx 0) := (good_approx 0).cont
  have : Continuous fun t ↦ ∑' n, (approx (n + 1) t - approx n t) :=
    continuous_tsum (fun n ↦ ((good_approx (n + 1)).cont.sub (good_approx n).cont))
      (summable_geometric_of_lt_one (by norm_num) (by norm_num : (1 / 2 : ℝ) < 1))
      fun n t ↦ by simpa using approx_sub_le n t
  exact h0.add this

private theorem tendsto_approx (t : ℝ) : Tendsto (fun n ↦ approx n t) atTop (𝓝 (cantorFun t)) := by
  have h := (summable_approx_sub t).hasSum.tendsto_sum_nat
  have h2 := h.const_add (approx 0 t)
  refine h2.congr fun n ↦ ?_
  rw [Finset.sum_range_sub (fun i ↦ approx i t)]
  ring

theorem cantorFun_monotone : Monotone cantorFun := fun a b hab ↦
  le_of_tendsto_of_tendsto' (tendsto_approx a) (tendsto_approx b) fun n ↦ (good_approx n).mono hab

theorem cantorFun_eq_zero {t : ℝ} (ht : t ≤ 0) : cantorFun t = 0 :=
  tendsto_nhds_unique (tendsto_approx t)
    (tendsto_const_nhds.congr fun n ↦ ((good_approx n).zero t ht).symm)

theorem cantorFun_eq_one {t : ℝ} (ht : 1 ≤ t) : cantorFun t = 1 :=
  tendsto_nhds_unique (tendsto_approx t)
    (tendsto_const_nhds.congr fun n ↦ ((good_approx n).one t ht).symm)

private theorem cantorFun_step (t : ℝ) : cantorFun t = step cantorFun t := by
  have h1 : Tendsto (fun n ↦ approx (n + 1) t) atTop (𝓝 (cantorFun t)) :=
    (tendsto_approx t).comp (tendsto_add_atTop_nat 1)
  have h2 : Tendsto (fun n ↦ approx (n + 1) t) atTop (𝓝 (step cantorFun t)) := by
    simp only [approx, step]
    split_ifs
    · exact (tendsto_approx _).div_const 2
    · exact tendsto_const_nhds
    · exact ((tendsto_approx _).const_add 1).div_const 2
  exact tendsto_nhds_unique h1 h2

theorem cantorFun_of_le_third {t : ℝ} (ht : t ≤ 1 / 3) : cantorFun t = cantorFun (3 * t) / 2 := by
  conv_lhs => rw [cantorFun_step t]
  simp only [step, ht, ↓reduceIte]

theorem cantorFun_of_two_thirds_lt {t : ℝ} (ht : 2 / 3 < t) :
    cantorFun t = (1 + cantorFun (3 * t - 2)) / 2 := by
  have h3 : ¬ t ≤ 1 / 3 := by linarith
  have h4 : ¬ t ≤ 2 / 3 := by linarith
  conv_lhs => rw [cantorFun_step t]
  simp only [step, h3, h4, ↓reduceIte]

theorem cantorFun_of_mem_Icc {t : ℝ} (ht : t ∈ Icc (1 / 3 : ℝ) (2 / 3)) : cantorFun t = 1 / 2 := by
  rcases eq_or_lt_of_le ht.1 with h | h
  · rw [← h, cantorFun_of_le_third (by norm_num)]
    norm_num [cantorFun_eq_one]
  · have h3 : ¬ t ≤ 1 / 3 := by linarith
    conv_lhs => rw [cantorFun_step t]
    simp only [step, h3, ht.2, ↓reduceIte]

theorem cantorFun_pow_third (n : ℕ) : cantorFun ((1 / 3 : ℝ) ^ n) = (1 / 2 : ℝ) ^ n := by
  induction n with
  | zero => simp [cantorFun_eq_one le_rfl]
  | succ n ih =>
    have hle : (1 / 3 : ℝ) ^ (n + 1) ≤ 1 / 3 := by
      calc (1 / 3 : ℝ) ^ (n + 1) = (1 / 3 : ℝ) ^ n * (1 / 3) := pow_succ _ _
        _ ≤ 1 * (1 / 3) := by gcongr; exact pow_le_one₀ (by norm_num) (by norm_num)
        _ = 1 / 3 := one_mul _
    rw [cantorFun_of_le_third hle]
    have hmul : 3 * (1 / 3 : ℝ) ^ (n + 1) = (1 / 3 : ℝ) ^ n := by
      rw [pow_succ]; ring
    rw [hmul, ih, pow_succ]
    ring

theorem cantorFun_one_sub_pow_third (n : ℕ) :
    cantorFun (1 - (1 / 3 : ℝ) ^ n) = 1 - (1 / 2 : ℝ) ^ n := by
  induction n with
  | zero => simp [cantorFun_eq_zero le_rfl]
  | succ n ih =>
    cases n with
    | zero =>
      norm_num [cantorFun_of_mem_Icc]
    | succ m =>
      have hpow : (1 / 3 : ℝ) ^ (m + 2) < 1 / 3 := by
        calc (1 / 3 : ℝ) ^ (m + 2) = (1 / 3 : ℝ) ^ (m + 1) * (1 / 3) := pow_succ _ _
          _ < 1 * (1 / 3) := by
            gcongr
            exact pow_lt_one₀ (by norm_num) (by norm_num) (Nat.succ_ne_zero m)
          _ = 1 / 3 := one_mul _
      rw [cantorFun_of_two_thirds_lt (by linarith)]
      have hmul : 3 * (1 - (1 / 3 : ℝ) ^ (m + 2)) - 2 = 1 - (1 / 3 : ℝ) ^ (m + 1) := by
        rw [pow_succ]; ring
      rw [hmul, ih, pow_succ]
      ring

/-- The set of points near which the Cantor function is locally constant. -/
def locConst : Set ℝ :=
  {t | ∃ a b, a < t ∧ t < b ∧ ∀ s ∈ Ioo a b, cantorFun s = cantorFun t}

theorem isOpen_locConst : IsOpen locConst := by
  refine isOpen_iff_forall_mem_open.2 fun t ⟨a, b, hat, htb, h⟩ ↦
    ⟨Ioo a b, ?_, isOpen_Ioo, hat, htb⟩
  intro t' ht'
  exact ⟨a, b, ht'.1, ht'.2, fun s hs ↦ (h s hs).trans (h t' ht').symm⟩

private theorem dense_aux (n : ℕ) :
    ∀ u v : ℝ, (1 / 3) ^ n < v - u → ∃ t ∈ Ioo u v, t ∈ locConst := by
  induction n with
  | zero =>
    intro u v huv
    simp only [pow_zero] at huv
    by_cases hu : u < 0
    · have hmin : u < min v 0 := lt_min (by linarith) hu
      have h0 := min_le_right v 0
      have h1 := min_le_left v 0
      refine ⟨(u + min v 0) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      refine ⟨(u + min v 0) / 2 - 1, 0, by linarith, by linarith, fun s hs ↦ ?_⟩
      rw [cantorFun_eq_zero hs.2.le, cantorFun_eq_zero (by linarith)]
    · have hv : 1 < v := by linarith [not_lt.1 hu]
      have : max u 1 < v := max_lt (by linarith) hv
      have h1 := le_max_right u 1
      have h2 := le_max_left u 1
      refine ⟨(max u 1 + v) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      refine ⟨1, (max u 1 + v) / 2 + 1, by linarith, by linarith, fun s hs ↦ ?_⟩
      rw [cantorFun_eq_one hs.1.le, cantorFun_eq_one (by linarith)]
  | succ n ih =>
    intro u v huv
    have hpow : (1 / 3 : ℝ) ^ (n + 1) = (1 / 3) ^ n / 3 := by ring
    by_cases hu : u < 0
    · have : u < min v 0 := lt_min
        (by rw [pow_succ] at huv; nlinarith [pow_pos (by norm_num : (0 : ℝ) < 1 / 3) n]) hu
      have h0 := min_le_right v 0
      have h1 := min_le_left v 0
      refine ⟨(u + min v 0) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      refine ⟨(u + min v 0) / 2 - 1, 0, by linarith, by linarith, fun s hs ↦ ?_⟩
      rw [cantorFun_eq_zero hs.2.le, cantorFun_eq_zero (by linarith)]
    by_cases hv : 1 < v
    · have : max u 1 < v :=
        max_lt (by linarith [pow_pos (by norm_num : (0 : ℝ) < 1 / 3) (n + 1)]) hv
      have h1 := le_max_right u 1
      have h2 := le_max_left u 1
      refine ⟨(max u 1 + v) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      refine ⟨1, (max u 1 + v) / 2 + 1, by linarith, by linarith, fun s hs ↦ ?_⟩
      rw [cantorFun_eq_one hs.1.le, cantorFun_eq_one (by linarith)]
    push Not at hu hv
    by_cases hm : u < 2 / 3 ∧ 1 / 3 < v
    · obtain ⟨hm1, hm2⟩ := hm
      have hpos3 : (0 : ℝ) < (1 / 3 : ℝ) ^ (n + 1) := by positivity
      have hlt : max u (1 / 3) < min v (2 / 3) :=
        max_lt_iff.2 ⟨lt_min (by linarith) hm1, lt_min hm2 (by norm_num)⟩
      have a1 := le_max_left u (1 / 3)
      have a2 := le_max_right u (1 / 3)
      have a3 := min_le_left v (2 / 3)
      have a4 := min_le_right v (2 / 3)
      refine ⟨(max u (1 / 3) + min v (2 / 3)) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      refine ⟨1 / 3, 2 / 3, by linarith, by linarith, fun s hs ↦ ?_⟩
      rw [cantorFun_of_mem_Icc ⟨hs.1.le, hs.2.le⟩, cantorFun_of_mem_Icc ⟨by linarith, by linarith⟩]
    · rw [not_and_or] at hm
      push Not at hm
      rcases hm with hm | hm
      · have hlen : (1 / 3 : ℝ) ^ n < (3 * v - 2) - (3 * u - 2) := by linarith
        obtain ⟨t', ht', a', b', ha', hb', h'⟩ := ih (3 * u - 2) (3 * v - 2) hlen
        refine ⟨(t' + 2) / 3, ⟨by linarith [ht'.1], by linarith [ht'.2]⟩, ?_⟩
        refine ⟨max ((a' + 2) / 3) (2 / 3), (b' + 2) / 3, ?_, by linarith, fun s hs ↦ ?_⟩
        · exact max_lt (by linarith) (by linarith [ht'.1])
        · have h23 : 2 / 3 < s := lt_of_le_of_lt (le_max_right _ _) hs.1
          have hmem : 3 * s - 2 ∈ Ioo a' b' :=
            ⟨by linarith [le_max_left ((a' + 2) / 3) (2 / 3), hs.1], by linarith [hs.2]⟩
          have e1 := cantorFun_of_two_thirds_lt h23
          have e2 := cantorFun_of_two_thirds_lt (t := (t' + 2) / 3) (by linarith [ht'.1])
          rw [show 3 * ((t' + 2) / 3) - 2 = t' by ring] at e2
          rw [e1, e2, h' _ hmem]
      · have hlen : (1 / 3 : ℝ) ^ n < 3 * v - 3 * u := by linarith
        obtain ⟨t', ht', a', b', ha', hb', h'⟩ := ih (3 * u) (3 * v) hlen
        refine ⟨t' / 3, ⟨by linarith [ht'.1], by linarith [ht'.2]⟩, ?_⟩
        refine ⟨a' / 3, min (b' / 3) (1 / 3), by linarith,
          lt_min (by linarith) (by linarith [ht'.2]), fun s hs ↦ ?_⟩
        have hs3 : s ≤ 1 / 3 := (hs.2.le).trans (min_le_right _ _)
        have hmem : 3 * s ∈ Ioo a' b' :=
          ⟨by linarith [hs.1], by linarith [hs.2, min_le_left (b' / 3) (1 / 3)]⟩
        have e1 := cantorFun_of_le_third hs3
        have e2 := cantorFun_of_le_third (t := t' / 3) (by linarith [ht'.2])
        rw [show 3 * (t' / 3) = t' by ring] at e2
        rw [e1, e2, h' _ hmem]

/-- The set of points near which the Cantor function is locally constant is dense. -/
theorem exists_locConst_mem_Ioo {u v : ℝ} (huv : u < v) : ∃ t ∈ Ioo u v, t ∈ locConst := by
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (sub_pos.2 huv) (by norm_num : (1 / 3 : ℝ) < 1)
  exact dense_aux n u v hn

theorem zero_notMem_locConst : (0 : ℝ) ∉ locConst := by
  rintro ⟨a, b, ha, hb, h⟩
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hb (by norm_num : (1 / 3 : ℝ) < 1)
  have hpos : (0 : ℝ) < (1 / 3 : ℝ) ^ n := by positivity
  have hmem : (1 / 3 : ℝ) ^ n ∈ Ioo a b := ⟨by linarith, hn⟩
  have heq := h _ hmem
  rw [cantorFun_pow_third, cantorFun_eq_zero le_rfl] at heq
  exact (show (0 : ℝ) < (1 / 2 : ℝ) ^ n by positivity).ne' heq

theorem one_notMem_locConst : (1 : ℝ) ∉ locConst := by
  rintro ⟨a, b, ha, hb, h⟩
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (sub_pos.2 ha) (by norm_num : (1 / 3 : ℝ) < 1)
  have hpos : (0 : ℝ) < (1 / 3 : ℝ) ^ n := by positivity
  have hmem : 1 - (1 / 3 : ℝ) ^ n ∈ Ioo a b := ⟨by linarith, by linarith⟩
  have heq := h _ hmem
  rw [cantorFun_one_sub_pow_third, cantorFun_eq_one le_rfl] at heq
  have : (1 / 2 : ℝ) ^ n = 0 := by linarith
  exact (show (0 : ℝ) < (1 / 2 : ℝ) ^ n by positivity).ne' this

/-! ### The Cantor set and its gaps in `I` -/

/-- The Cantor set inside `I`, defined as the complement of `locConst`. -/
def cantorSetI : Set I := (Subtype.val ⁻¹' locConst)ᶜ

/-- The gap through `x` in `I`: the order-connected component of `x` in the complement of the
Cantor set (empty when `x ∈ cantorSetI`). -/
noncomputable def gap (x : I) : Set I := ordConnectedComponent cantorSetIᶜ x

theorem mem_cantorSetI_compl {x : I} : x ∈ cantorSetIᶜ ↔ x.val ∈ locConst := by
  simp [cantorSetI]

theorem isOpen_cantorSetI_compl : IsOpen (cantorSetIᶜ : Set I) := by
  simpa [cantorSetI] using isOpen_locConst.preimage continuous_subtypeVal

theorem zero_mem_cantorSetI : (0 : I) ∈ cantorSetI := zero_notMem_locConst

theorem one_mem_cantorSetI : (1 : I) ∈ cantorSetI := one_notMem_locConst

theorem mem_gap_self {x : I} : x ∈ gap x ↔ x ∈ cantorSetIᶜ := by
  rw [gap, mem_ordConnectedComponent, uIcc_self, singleton_subset_iff]

theorem gap_subset (x : I) : gap x ⊆ cantorSetIᶜ := ordConnectedComponent_subset

theorem gap_eq_of_mem {x y : I} (hy : y ∈ gap x) : gap y = gap x :=
  (ordConnectedComponent_eq (mem_ordConnectedComponent.1 hy)).symm

theorem gap_eq_empty_of_notMem {x : I} (hx : x ∉ cantorSetIᶜ) : gap x = ∅ := by
  ext y
  simp only [mem_empty_iff_false, iff_false]
  intro hy
  exact hx (mem_ordConnectedComponent.1 hy left_mem_uIcc)

theorem gap_ordConnected (x : I) : (gap x).OrdConnected := by
  refine ⟨fun u hu v hv z hz ↦ ?_⟩
  rw [gap, mem_ordConnectedComponent] at hu hv ⊢
  intro w hw
  rcases le_total x z with hxz | hzx
  · rw [uIcc_of_le hxz] at hw
    rcases le_total x v with hxv | hvx
    · exact hv (by rw [uIcc_of_le hxv]; exact ⟨hw.1, hw.2.trans hz.2⟩)
    · have : z = x := le_antisymm (hz.2.trans hvx) hxz
      subst this
      have : w = z := le_antisymm hw.2 hw.1
      subst this
      exact hv (left_mem_uIcc)
  · rw [uIcc_of_ge hzx] at hw
    rcases le_total u x with hux | hxu
    · exact hu (by rw [uIcc_of_ge hux]; exact ⟨hz.1.trans hw.1, hw.2⟩)
    · have : z = x := le_antisymm hzx (hxu.trans hz.1)
      subst this
      have : w = z := le_antisymm hw.2 hw.1
      subst this
      exact hu (left_mem_uIcc)

theorem subset_gap_of_ordConnected {x : I} {s : Set I} (hs : s.OrdConnected) (hx : x ∈ s)
    (hsub : s ⊆ cantorSetIᶜ) : s ⊆ gap x := fun _ hy ↦
  mem_ordConnectedComponent.2 ((hs.uIcc_subset hx hy).trans hsub)

theorem gap_zero : gap 0 = ∅ := gap_eq_empty_of_notMem (by simp [zero_mem_cantorSetI])

theorem gap_one : gap 1 = ∅ := gap_eq_empty_of_notMem (by simp [one_mem_cantorSetI])

theorem isOpen_gap (x : I) : IsOpen (gap x) := by
  rw [isOpen_iff_forall_mem_open]
  intro y hy
  obtain ⟨a, b, ha, hb, hloc⟩ := mem_cantorSetI_compl.1 (gap_subset x hy)
  refine ⟨Subtype.val ⁻¹' Ioo a b, ?_, isOpen_Ioo.preimage continuous_subtypeVal, ha, hb⟩
  have hsub : Subtype.val ⁻¹' Ioo a b ⊆ cantorSetIᶜ := fun z hz ↦
    mem_cantorSetI_compl.2 ⟨a, b, hz.1, hz.2, fun s hs ↦ (hloc s hs).trans (hloc z.val hz).symm⟩
  have hord : (Subtype.val ⁻¹' Ioo a b : Set I).OrdConnected :=
    ordConnected_Ioo.preimage_mono (Subtype.mono_coe _)
  rw [← gap_eq_of_mem hy]
  exact subset_gap_of_ordConnected hord ⟨ha, hb⟩ hsub

theorem cantorFun_const_on_gap {x y : I} (hy : y ∈ gap x) : cantorFun y.val = cantorFun x.val := by
  have hconn : IsPreconnected (gap x) := (gap_ordConnected x).isPreconnected
  let U : Set I := {z | cantorFun z.val = cantorFun x.val}
  let V : Set I := {z | cantorFun z.val ≠ cantorFun x.val}
  have hU : IsOpen (gap x ∩ U) := by
    rw [isOpen_iff_forall_mem_open]
    intro z ⟨hzg, hzu⟩
    obtain ⟨a, b, ha, hb, hloc⟩ := mem_cantorSetI_compl.1 (gap_subset x hzg)
    refine ⟨gap x ∩ Subtype.val ⁻¹' Ioo a b, ?_,
      (isOpen_gap x).inter (isOpen_Ioo.preimage continuous_subtypeVal), hzg, ha, hb⟩
    intro w ⟨hwg, hwa, hwb⟩
    exact ⟨hwg, (hloc w.val ⟨hwa, hwb⟩).trans hzu⟩
  have hV : IsOpen (gap x ∩ V) := by
    rw [isOpen_iff_forall_mem_open]
    intro z ⟨hzg, hzv⟩
    obtain ⟨a, b, ha, hb, hloc⟩ := mem_cantorSetI_compl.1 (gap_subset x hzg)
    refine ⟨gap x ∩ Subtype.val ⁻¹' Ioo a b, ?_,
      (isOpen_gap x).inter (isOpen_Ioo.preimage continuous_subtypeVal), hzg, ha, hb⟩
    intro w ⟨hwg, hwa, hwb⟩
    exact ⟨hwg, fun h ↦ hzv ((hloc w.val ⟨hwa, hwb⟩).symm.trans h)⟩
  have hcov : gap x ⊆ (gap x ∩ U) ∪ (gap x ∩ V) := fun z hz ↦ by
    by_cases h : cantorFun z.val = cantorFun x.val
    · exact Or.inl ⟨hz, h⟩
    · exact Or.inr ⟨hz, h⟩
  have hx : x ∈ gap x := mem_gap_self.2 (by
    by_contra h
    rw [gap_eq_empty_of_notMem h] at hy
    exact hy)
  by_contra hne
  obtain ⟨z, _, ⟨_, hz1⟩, ⟨_, hz2⟩⟩ :=
    hconn (gap x ∩ U) (gap x ∩ V) hU hV hcov ⟨x, hx, hx, rfl⟩ ⟨y, hy, hy, hne⟩
  exact hz2 hz1

theorem closure_gap_diff_gap_subset_cantorSetI (y : I) :
    closure (gap y) \ gap y ⊆ cantorSetI := by
  intro x ⟨hxcl, hxg⟩
  by_contra hx
  have hxmem : x ∈ gap x := mem_gap_self.2 hx
  obtain ⟨z, hzx, hzy⟩ := mem_closure_iff.1 hxcl (gap x) (isOpen_gap x) hxmem
  have heq : gap x = gap y := (gap_eq_of_mem hzx).symm.trans (gap_eq_of_mem hzy)
  exact hxg (heq ▸ hxmem)

/-! ### The space `CantorCofiniteArcs` -/

/-- The Cantor set with a cofinite arc of size continuum attached across each dyadic gap,
realised on the underlying set `I = [0, 1]`. -/
def Space : Type := I

end CantorCofiniteArcs

/-- The Cantor set with a cofinite arc of size continuum attached across each dyadic gap. -/
abbrev CantorCofiniteArcs : Type := CantorCofiniteArcs.Space

namespace CantorCofiniteArcs

instance : Nonempty Space := inferInstanceAs (Nonempty I)

instance : Nontrivial Space := inferInstanceAs (Nontrivial I)

instance : TopologicalSpace Space where
  IsOpen U :=
    @IsOpen I _ (U : Set I) ∧
    (∀ y : I, y ∈ (U : Set I) → (gap y \ (U : Set I)).Finite) ∧
    ∀ x : I, x ∈ (U : Set I) → ∀ y : I, x ∈ @closure I _ (gap y) → x ∉ gap y → gap y ⊆ (U : Set I)
  isOpen_univ :=
    ⟨isOpen_univ, fun _ _ ↦ finite_empty.subset fun _ h ↦ h.2 trivial,
      fun _ _ _ _ _ ↦ subset_univ _⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun y hy ↦ ?_, fun x hx y hxy hxg ↦ ?_⟩
    · refine ((hs.2.1 y hy.1).union (ht.2.1 y hy.2)).subset fun z hz ↦ ?_
      by_cases h : z ∈ (s : Set I)
      · exact Or.inr ⟨hz.1, fun h' ↦ hz.2 ⟨h, h'⟩⟩
      · exact Or.inl ⟨hz.1, h⟩
    · exact subset_inter (hs.2.2 x hx.1 y hxy hxg) (ht.2.2 x hx.2 y hxy hxg)
  isOpen_sUnion S hS := by
    refine ⟨isOpen_sUnion fun U hU ↦ (hS U hU).1, fun y ⟨U, hUS, hyU⟩ ↦ ?_,
      fun x ⟨U, hUS, hxU⟩ y hxy hxg ↦ ?_⟩
    · exact ((hS U hUS).2.1 y hyU).subset fun z hz ↦ ⟨hz.1, fun h ↦ hz.2 ⟨U, hUS, h⟩⟩
    · exact ((hS U hUS).2.2 x hxU y hxy hxg).trans (subset_sUnion_of_mem hUS)

private theorem isOpen_space_iff (U : Set Space) :
    IsOpen U ↔
      @IsOpen I _ (U : Set I) ∧
      (∀ y : I, y ∈ (U : Set I) → (gap y \ (U : Set I)).Finite) ∧
      ∀ x : I, x ∈ (U : Set I) → ∀ y : I, x ∈ @closure I _ (gap y) → x ∉ gap y →
        gap y ⊆ (U : Set I) := Iff.rfl

/-- The identity map from the unit interval `I` to `CantorCofiniteArcs`. -/
def toSpace : I → Space := id

theorem continuous_toSpace : Continuous toSpace := continuous_def.2 fun _ hU ↦ hU.1

instance compactSpace : CompactSpace Space := by
  have h : toSpace '' (univ : Set I) = univ := by
    ext x; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨x, trivial, rfl⟩⟩
  exact ⟨h ▸ (isCompact_univ (X := I)).image continuous_toSpace⟩

instance connectedSpace : ConnectedSpace Space :=
  (show Function.Surjective toSpace from fun x ↦ ⟨x, rfl⟩).connectedSpace continuous_toSpace

/-- Linear interpolation path in `I`. -/
private noncomputable def linearPathI (x y : I) : Path x y where
  toFun t := ⟨(1 - t.val) * x.val + t.val * y.val, by
    have hx0 := x.prop.1; have hx1 := x.prop.2; have hy0 := y.prop.1; have hy1 := y.prop.2
    have ht0 := t.prop.1; have ht1 := t.prop.2
    constructor <;> nlinarith⟩
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    fun_prop
  source' := by ext; simp
  target' := by ext; simp

private theorem linearPathI_injective {x y : I} (hxy : x ≠ y) :
    Function.Injective (linearPathI x y) := by
  intro s t hst
  have hval : (1 - s.val) * x.val + s.val * y.val = (1 - t.val) * x.val + t.val * y.val :=
    congrArg Subtype.val hst
  have hne : y.val - x.val ≠ 0 := sub_ne_zero.2 fun h ↦ hxy (Subtype.ext h.symm)
  have hmul : (s.val - t.val) * (y.val - x.val) = 0 := by linarith
  exact Subtype.ext (sub_eq_zero.1 ((mul_eq_zero.1 hmul).resolve_right hne))

private theorem linearPathI_mem_Icc (x y t : I) :
    linearPathI x y t ∈ Icc (min x y) (max x y) := by
  have ht0 := t.prop.1; have ht1 := t.prop.2
  rcases le_total x y with hxy | hyx
  · rw [min_eq_left hxy, max_eq_right hxy]
    have hxy' : x.val ≤ y.val := hxy
    exact ⟨show x.val ≤ (1 - t.val) * x.val + t.val * y.val by nlinarith,
      show (1 - t.val) * x.val + t.val * y.val ≤ y.val by nlinarith⟩
  · rw [min_eq_right hyx, max_eq_left hyx]
    have hyx' : y.val ≤ x.val := hyx
    exact ⟨show y.val ≤ (1 - t.val) * x.val + t.val * y.val by nlinarith,
      show (1 - t.val) * x.val + t.val * y.val ≤ x.val by nlinarith⟩

instance arcConnectedSpace : InjectivelyPathConnectedSpace Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  refine ⟨(linearPathI x y).map continuous_toSpace, ?_⟩
  exact linearPathI_injective hxy

/-! ### Cofinite open subsets of a gap -/

private theorem isOpen_cofinite_gap {x : I} {U : Set Space} (hU : (U : Set I) ⊆ gap x)
    (hfin : (gap x \ (U : Set I)).Finite) : IsOpen U := by
  rw [isOpen_space_iff]
  refine ⟨?_, ?_, ?_⟩
  · have heq : (U : Set I) = gap x \ (gap x \ (U : Set I)) := by
      ext z
      exact ⟨fun hz ↦ ⟨hU hz, fun h ↦ h.2 hz⟩,
        fun ⟨hzg, h⟩ ↦ by_contra fun hnu ↦ h ⟨hzg, hnu⟩⟩
    rw [heq]
    exact (isOpen_gap x).sdiff hfin.isClosed
  · intro y hy
    rw [gap_eq_of_mem (hU hy)]
    exact hfin
  · intro z hz y hzcl hzg
    exfalso
    have hzmem : z ∈ cantorSetI := closure_gap_diff_gap_subset_cantorSetI y ⟨hzcl, hzg⟩
    exact gap_subset x (hU hz) hzmem

private theorem isCompact_cofinite_gap {x : I} {U : Set Space} (hU : (U : Set I) ⊆ gap x) :
    IsCompact U := by
  rw [isCompact_iff_finite_subcover]
  intro ι O hO hcov
  rcases U.eq_empty_or_nonempty with rfl | ⟨u₀, hu₀⟩
  · exact ⟨∅, by simp⟩
  · obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov hu₀)
    have hrem : (U \ O i₀).Finite := by
      have hge : gap u₀ = gap x := gap_eq_of_mem (hU hu₀)
      have h1 : (gap x \ (O i₀ : Set I)).Finite := hge ▸ (hO i₀).2.1 u₀ hi₀
      exact h1.subset fun z hz ↦ ⟨hU hz.1, hz.2⟩
    have hchoose : ∀ z ∈ U \ O i₀, ∃ i, z ∈ O i := fun z hz ↦ mem_iUnion.1 (hcov hz.1)
    choose f hf using hchoose
    classical
    refine ⟨insert i₀ (hrem.toFinset.attach.image fun z ↦ f z.val (hrem.mem_toFinset.1 z.prop)), ?_⟩
    intro z hz
    by_cases h0 : z ∈ O i₀
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, h0⟩
    · have hzm : z ∈ U \ O i₀ := ⟨hz, h0⟩
      refine mem_iUnion₂.2 ⟨f z hzm, Finset.mem_insert_of_mem ?_, hf z hzm⟩
      exact Finset.mem_image.2 ⟨⟨z, hrem.mem_toFinset.2 hzm⟩, Finset.mem_attach _ _, rfl⟩

/-- Any open interval in `ℝ` minus a finite set contains a nonempty open subinterval. -/
private theorem exists_Ioo_subset_Ioo_diff_finite {a b : ℝ} (hab : a < b) {F : Set ℝ}
    (hF : F.Finite) : ∃ c d : ℝ, c < d ∧ Ioo c d ⊆ Ioo a b \ F := by
  induction F, hF using Set.Finite.induction_on generalizing a b with
  | empty => exact ⟨a, b, hab, by simp⟩
  | @insert r s _ _ ih =>
    by_cases hr : r ∈ Ioo a b
    · obtain ⟨c, d, hcd, hsub⟩ := ih hr.1
      refine ⟨c, d, hcd, fun z hz ↦ ?_⟩
      have hz' := hsub hz
      refine ⟨⟨hz'.1.1, hz'.1.2.trans hr.2⟩, ?_⟩
      rintro (rfl | hzs)
      · exact hz'.1.2.ne rfl
      · exact hz'.2 hzs
    · obtain ⟨c, d, hcd, hsub⟩ := ih hab
      refine ⟨c, d, hcd, fun z hz ↦ ?_⟩
      have hz' := hsub hz
      refine ⟨hz'.1, ?_⟩
      rintro (rfl | hzs)
      · exact hr hz'.1
      · exact hz'.2 hzs

private theorem arcConnectedSpace_cofinite_gap {x : I} {U : Set Space} (hU : (U : Set I) ⊆ gap x)
    (hfin : (gap x \ (U : Set I)).Finite) : InjectivelyPathConnectedSpace U := by
  refine ⟨fun p q hpq ↦ ?_⟩
  have hpx : (p.val : I) ∈ gap x := hU p.prop
  obtain ⟨a, b, ha, hb, hloc⟩ := mem_cantorSetI_compl.1 (gap_subset x hpx)
  have hsubI : Subtype.val ⁻¹' Ioo a b ⊆ gap x := by
    have h1 : Subtype.val ⁻¹' Ioo a b ⊆ cantorSetIᶜ := fun z hz ↦
      mem_cantorSetI_compl.2 ⟨a, b, hz.1, hz.2, fun s hs ↦ (hloc s hs).trans (hloc z.val hz).symm⟩
    have hord : (Subtype.val ⁻¹' Ioo a b : Set I).OrdConnected :=
      ordConnected_Ioo.preimage_mono (Subtype.mono_coe _)
    rw [← gap_eq_of_mem hpx]
    exact subset_gap_of_ordConnected hord ⟨ha, hb⟩ h1
  have hlt : max a 0 < min b 1 := by
    have hp0 := (p.val : I).prop.1; have hp1 := (p.val : I).prop.2
    exact max_lt (lt_min (ha.trans hb) (by linarith)) (lt_min (by linarith) zero_lt_one)
  let F : Set ℝ := (Subtype.val '' (gap x \ (U : Set I))) ∪ {(p.val : I).val, (q.val : I).val}
  have hF : F.Finite := (hfin.image _).union ((finite_singleton _).union (finite_singleton _))
  obtain ⟨c, d, hcd, hcd_sub⟩ := exists_Ioo_subset_Ioo_diff_finite hlt hF
  classical
  let g : I → U := fun t ↦
    if ht0 : t = 0 then p
    else if ht1 : t = 1 then q
    else
      ⟨⟨c + (d - c) * t.val, by
        have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        have ht1' : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * t.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have h0 : 0 ≤ max a 0 := le_max_right _ _
        have h1 : min b 1 ≤ 1 := min_le_right _ _
        exact ⟨by linarith [hmem.1.1], by linarith [hmem.1.2]⟩⟩, by
        have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        have ht1' : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * t.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        let w : I := ⟨c + (d - c) * t.val,
          ⟨by linarith [hmem.1.1, le_max_right a 0], by linarith [hmem.1.2, min_le_right b 1]⟩⟩
        have hg : w ∈ gap x :=
          hsubI ⟨lt_of_le_of_lt (le_max_left _ _) hmem.1.1,
            lt_of_lt_of_le hmem.1.2 (min_le_left _ _)⟩
        by_contra hnu
        exact hmem.2 (Or.inl ⟨w, ⟨hg, hnu⟩, rfl⟩)⟩
  have hginj : Function.Injective g := by
    intro s t hst
    by_cases hs0 : s = 0 <;> by_cases ht0 : t = 0
    · exact hs0.trans ht0.symm
    · exfalso
      by_cases ht1 : t = 1
      · simp only [g, hs0, ht1, one_ne_zero, ↓reduceDIte] at hst
        exact hpq hst
      · simp only [g, hs0, ht0, ht1, ↓reduceDIte] at hst
        have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        have ht1' : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * t.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have heq : (p.val : I).val = c + (d - c) * t.val :=
          congrArg (fun z : U ↦ (z.val : I).val) hst
        exact hmem.2 (Or.inr (Or.inl heq.symm))
    · exfalso
      by_cases hs1 : s = 1
      · simp only [g, hs1, ht0, one_ne_zero, ↓reduceDIte] at hst
        exact hpq hst.symm
      · simp only [g, hs0, hs1, ht0, ↓reduceDIte] at hst
        have hs0' : 0 < s.val := lt_of_le_of_ne s.prop.1 (fun h ↦ hs0 (Subtype.ext h.symm))
        have hs1' : s.val < 1 := lt_of_le_of_ne s.prop.2 (fun h ↦ hs1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * s.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have heq : c + (d - c) * s.val = (p.val : I).val :=
          congrArg (fun z : U ↦ (z.val : I).val) hst
        exact hmem.2 (Or.inr (Or.inl heq))
    · by_cases hs1 : s = 1 <;> by_cases ht1 : t = 1
      · exact hs1.trans ht1.symm
      · exfalso
        simp only [g, hs1, ht0, ht1, one_ne_zero, ↓reduceDIte] at hst
        have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        have ht1' : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * t.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have heq : (q.val : I).val = c + (d - c) * t.val :=
          congrArg (fun z : U ↦ (z.val : I).val) hst
        exact hmem.2 (Or.inr (Or.inr heq.symm))
      · exfalso
        simp only [g, hs0, hs1, ht1, one_ne_zero, ↓reduceDIte] at hst
        have hs0' : 0 < s.val := lt_of_le_of_ne s.prop.1 (fun h ↦ hs0 (Subtype.ext h.symm))
        have hs1' : s.val < 1 := lt_of_le_of_ne s.prop.2 (fun h ↦ hs1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * s.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have heq : c + (d - c) * s.val = (q.val : I).val :=
          congrArg (fun z : U ↦ (z.val : I).val) hst
        exact hmem.2 (Or.inr (Or.inr heq))
      · simp only [g, hs0, hs1, ht0, ht1, ↓reduceDIte] at hst
        have heq : c + (d - c) * s.val = c + (d - c) * t.val :=
          congrArg (fun z : U ↦ (z.val : I).val) hst
        have hne : d - c ≠ 0 := (sub_pos.2 hcd).ne'
        exact Subtype.ext (mul_left_cancel₀ hne (by linarith))
  have hgcont : Continuous g := by
    rw [continuous_def]
    intro W hW
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hW
    rcases (g ⁻¹' (Subtype.val ⁻¹' O)).eq_empty_or_nonempty with hemp | ⟨t₀, ht₀⟩
    · rw [hemp]; exact isOpen_empty
    · have hgt₀ : (g t₀).val ∈ O := ht₀
      have hge : gap (g t₀).val = gap x := gap_eq_of_mem (hU (g t₀).prop)
      have hfinO : (gap x \ (O : Set I)).Finite := hge ▸ hO.2.1 (g t₀).val hgt₀
      have hcompl : (g ⁻¹' (Subtype.val ⁻¹' O))ᶜ.Finite := by
        have hsub : (g ⁻¹' (Subtype.val ⁻¹' O))ᶜ ⊆ g ⁻¹' (Subtype.val ⁻¹' (gap x \ (O : Set I))) :=
          fun s hs ↦ ⟨hU (g s).prop, hs⟩
        exact (hfinO.preimage (Subtype.val_injective.comp hginj).injOn).subset hsub
      exact by simpa using hcompl.isClosed.isOpen_compl
  refine ⟨⟨⟨g, hgcont⟩, ?_, ?_⟩, hginj⟩
  · simp [g]
  · simp [g, show (1 : I) ≠ 0 by exact one_ne_zero]

/-! ### Basic open intervals around Cantor points -/

/-- The basic open neighbourhood of a Cantor-set segment `[a, b]`, obtained by adjoining the gaps
through `a` and `b`. -/
noncomputable def basicInterval (a b : I) : Set I := Icc a b ∪ gap a ∪ gap b

/-- The basic open neighbourhood of a Cantor-set segment `[a, b]` viewed as a subset of `Space`. -/
noncomputable def basicIntervalSpace (a b : I) : Set Space := basicInterval a b

private theorem ordConnected_basicInterval {a b : I} (hab : a ≤ b)
    (ha : a = 0 ∨ a ∈ cantorSetIᶜ) (hb : b = 1 ∨ b ∈ cantorSetIᶜ) :
    (basicInterval a b).OrdConnected := by
  refine ⟨fun u hu v hv z hz ↦ ?_⟩
  by_cases hza : z < a
  · rcases hu with (⟨hau, _⟩ | hua) | hub
    · exact absurd (hau.trans hz.1) (not_le.2 hza)
    · have ha' : a ∈ gap a := by
        rcases ha with rfl | ha'
        · rw [gap_zero] at hua; exact hua.elim
        · exact mem_gap_self.2 ha'
      exact Or.inl (Or.inr ((gap_ordConnected a).out hua ha' ⟨hz.1, hza.le⟩))
    · have hb' : b ∈ gap b := by
        rcases hb with rfl | hb'
        · rw [gap_one] at hub; exact hub.elim
        · exact mem_gap_self.2 hb'
      exact Or.inr ((gap_ordConnected b).out hub hb' ⟨hz.1, hza.le.trans hab⟩)
  · push Not at hza
    by_cases hzb : b < z
    · rcases hv with (⟨_, hvb⟩ | hva) | hvb
      · exact absurd (hz.2.trans hvb) (not_le.2 hzb)
      · have ha' : a ∈ gap a := by
          rcases ha with rfl | ha'
          · rw [gap_zero] at hva; exact hva.elim
          · exact mem_gap_self.2 ha'
        exact Or.inl (Or.inr ((gap_ordConnected a).out ha' hva ⟨hab.trans hzb.le, hz.2⟩))
      · have hb' : b ∈ gap b := by
          rcases hb with rfl | hb'
          · rw [gap_one] at hvb; exact hvb.elim
          · exact mem_gap_self.2 hb'
        exact Or.inr ((gap_ordConnected b).out hb' hvb ⟨hzb.le, hz.2⟩)
    · push Not at hzb
      exact Or.inl (Or.inl ⟨hza, hzb⟩)

private theorem isOpen_I_basicInterval {a b : I} (hab : a ≤ b)
    (ha : a = 0 ∨ a ∈ cantorSetIᶜ) (hb : b = 1 ∨ b ∈ cantorSetIᶜ) :
    IsOpen (basicInterval a b) := by
  rw [isOpen_iff_forall_mem_open]
  intro z hz
  rcases hz with (⟨haz, hzb⟩ | hza) | hzb
  · rcases eq_or_lt_of_le haz with rfl | hlt1
    · rcases ha with rfl | hac
      · rcases eq_or_lt_of_le hab with rfl | hltb
        · rcases hb with h01 | h0c
          · exact absurd h01 zero_ne_one
          · exact ⟨gap 0, fun w hw ↦ Or.inr hw, isOpen_gap 0, mem_gap_self.2 h0c⟩
        · exact ⟨Iio b, fun w hw ↦ Or.inl (Or.inl ⟨unitInterval.nonneg w, hw.le⟩),
            isOpen_Iio, hltb⟩
      · exact ⟨gap a, fun w hw ↦ Or.inl (Or.inr hw), isOpen_gap a, mem_gap_self.2 hac⟩
    · rcases eq_or_lt_of_le hzb with rfl | hlt2
      · rcases hb with rfl | hbc
        · exact ⟨Ioi a, fun w hw ↦ Or.inl (Or.inl ⟨hw.le, unitInterval.le_one w⟩),
            isOpen_Ioi, hlt1⟩
        · exact ⟨gap z, fun w hw ↦ Or.inr hw, isOpen_gap z, mem_gap_self.2 hbc⟩
      · exact ⟨Ioo a b, fun w hw ↦ Or.inl (Or.inl ⟨hw.1.le, hw.2.le⟩), isOpen_Ioo, hlt1, hlt2⟩
  · exact ⟨gap a, fun w hw ↦ Or.inl (Or.inr hw), isOpen_gap a, hza⟩
  · exact ⟨gap b, fun w hw ↦ Or.inr hw, isOpen_gap b, hzb⟩

private theorem gap_subset_basicInterval {a b y : I}
    (hy : y ∈ basicInterval a b) : gap y ⊆ basicInterval a b := by
  rcases hy with (⟨hay, hyb⟩ | hya) | hyb
  · by_cases hyc : y ∈ cantorSetIᶜ
    · by_cases hga : y ∈ gap a
      · rw [gap_eq_of_mem hga]
        exact fun z hz ↦ Or.inl (Or.inr hz)
      · by_cases hgb : y ∈ gap b
        · rw [gap_eq_of_mem hgb]
          exact fun z hz ↦ Or.inr hz
        · intro z hz
          have hna : a ∉ gap y := fun h ↦ hga (gap_eq_of_mem h ▸ mem_gap_self.2 hyc)
          have hnb : b ∉ gap y := fun h ↦ hgb (gap_eq_of_mem h ▸ mem_gap_self.2 hyc)
          have hy' : y ∈ gap y := mem_gap_self.2 hyc
          have haz : a ≤ z := by
            by_contra hlt
            push Not at hlt
            exact hna ((gap_ordConnected y).out hz hy' ⟨hlt.le, hay⟩)
          have hzb : z ≤ b := by
            by_contra hlt
            push Not at hlt
            exact hnb ((gap_ordConnected y).out hy' hz ⟨hyb, hlt.le⟩)
          exact Or.inl (Or.inl ⟨haz, hzb⟩)
    · rw [gap_eq_empty_of_notMem hyc]
      exact empty_subset _
  · rw [gap_eq_of_mem hya]
    exact fun z hz ↦ Or.inl (Or.inr hz)
  · rw [gap_eq_of_mem hyb]
    exact fun z hz ↦ Or.inr hz

private theorem isOpen_basicInterval {a b : I} (hab : a ≤ b)
    (ha : a = 0 ∨ a ∈ cantorSetIᶜ) (hb : b = 1 ∨ b ∈ cantorSetIᶜ) :
    IsOpen (basicIntervalSpace a b) := by
  refine ⟨isOpen_I_basicInterval hab ha hb, ?_, ?_⟩
  · intro y hy
    have hsub := gap_subset_basicInterval hy
    exact finite_empty.subset fun z hz ↦ (hz.2 (hsub hz.1)).elim
  · intro x hx y hxcl _
    obtain ⟨z, hzb, hzy⟩ :=
      mem_closure_iff.1 hxcl (basicInterval a b) (isOpen_I_basicInterval hab ha hb) hx
    rw [← gap_eq_of_mem hzy]
    exact gap_subset_basicInterval hzb

private theorem sSup_gap_mem_closure_diff {a x : I} (ha : a ∈ cantorSetIᶜ) (hx : x ∈ cantorSetI)
    (hax : a < x) :
    sSup (gap a) ∈ Icc a x ∧ sSup (gap a) ∈ closure (gap a) ∧ sSup (gap a) ∉ gap a := by
  have hne : (gap a).Nonempty := ⟨a, mem_gap_self.2 ha⟩
  have hle : ∀ z ∈ gap a, z ≤ x := by
    intro z hz
    by_contra hlt
    push Not at hlt
    have hxmem : x ∈ gap a :=
      (gap_ordConnected a).out (mem_gap_self.2 ha) hz ⟨hax.le, hlt.le⟩
    exact gap_subset a hxmem hx
  have hsup_le : sSup (gap a) ≤ x := csSup_le hne hle
  have ha_le : a ≤ sSup (gap a) := le_csSup (OrderTop.bddAbove _) (mem_gap_self.2 ha)
  have hcl : sSup (gap a) ∈ closure (gap a) := csSup_mem_closure hne (OrderTop.bddAbove _)
  have hnotmem : sSup (gap a) ∉ gap a := by
    intro hmem
    have hlt1 : (sSup (gap a)).val < 1 := by
      rcases eq_or_lt_of_le (sSup (gap a)).prop.2 with heq | hlt
      · exfalso
        have h1 : sSup (gap a) = 1 := Subtype.ext heq
        exact gap_subset a (h1 ▸ hmem) one_mem_cantorSetI
      · exact hlt
    obtain ⟨r, hr, hrsub⟩ := Metric.isOpen_iff.1 (isOpen_gap a) (sSup (gap a)) hmem
    let δ : ℝ := min (r / 2) ((1 - (sSup (gap a)).val) / 2)
    have hδ : 0 < δ := lt_min (by linarith) (by linarith)
    let w : I := ⟨(sSup (gap a)).val + δ, ⟨by linarith [(sSup (gap a)).prop.1],
      by linarith [min_le_right (r / 2) ((1 - (sSup (gap a)).val) / 2)]⟩⟩
    have hwmem : w ∈ gap a := hrsub (by
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      have : w.val - (sSup (gap a)).val = δ := by simp [w]
      rw [this, abs_of_pos hδ]
      linarith [min_le_left (r / 2) ((1 - (sSup (gap a)).val) / 2)])
    have hwle : w ≤ sSup (gap a) := le_csSup (OrderTop.bddAbove _) hwmem
    have hwgt : (sSup (gap a)).val < w.val := by simp [w, hδ]
    exact (not_le.2 hwgt) hwle
  exact ⟨⟨ha_le, hsup_le⟩, hcl, hnotmem⟩

private theorem sInf_gap_mem_closure_diff {b x : I} (hb : b ∈ cantorSetIᶜ) (hx : x ∈ cantorSetI)
    (hxb : x < b) :
    sInf (gap b) ∈ Icc x b ∧ sInf (gap b) ∈ closure (gap b) ∧ sInf (gap b) ∉ gap b := by
  have hne : (gap b).Nonempty := ⟨b, mem_gap_self.2 hb⟩
  have hge : ∀ z ∈ gap b, x ≤ z := by
    intro z hz
    by_contra hlt
    push Not at hlt
    have hxmem : x ∈ gap b :=
      (gap_ordConnected b).out hz (mem_gap_self.2 hb) ⟨hlt.le, hxb.le⟩
    exact gap_subset b hxmem hx
  have hx_le : x ≤ sInf (gap b) := le_csInf hne hge
  have hinf_le : sInf (gap b) ≤ b := csInf_le (OrderBot.bddBelow _) (mem_gap_self.2 hb)
  have hcl : sInf (gap b) ∈ closure (gap b) := csInf_mem_closure hne (OrderBot.bddBelow _)
  have hnotmem : sInf (gap b) ∉ gap b := by
    intro hmem
    have hgt0 : 0 < (sInf (gap b)).val := by
      rcases eq_or_lt_of_le (sInf (gap b)).prop.1 with heq | hlt
      · exfalso
        have h0 : sInf (gap b) = 0 := Subtype.ext heq.symm
        exact gap_subset b (h0 ▸ hmem) zero_mem_cantorSetI
      · exact hlt
    obtain ⟨r, hr, hrsub⟩ := Metric.isOpen_iff.1 (isOpen_gap b) (sInf (gap b)) hmem
    let δ : ℝ := min (r / 2) ((sInf (gap b)).val / 2)
    have hδ : 0 < δ := lt_min (by linarith) (by linarith)
    let w : I := ⟨(sInf (gap b)).val - δ,
      ⟨by linarith [min_le_right (r / 2) ((sInf (gap b)).val / 2)],
        by linarith [(sInf (gap b)).prop.2]⟩⟩
    have hwmem : w ∈ gap b := hrsub (by
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      have : w.val - (sInf (gap b)).val = -δ := by simp [w]
      rw [this, abs_neg, abs_of_pos hδ]
      linarith [min_le_left (r / 2) ((sInf (gap b)).val / 2)])
    have hwge : sInf (gap b) ≤ w := csInf_le (OrderBot.bddBelow _) hwmem
    have hwlt : w.val < (sInf (gap b)).val := by simp [w, hδ]
    exact (not_le.2 hwlt) hwge
  exact ⟨⟨hx_le, hinf_le⟩, hcl, hnotmem⟩

private theorem isCompact_basicInterval {a b x : I} (hx : x ∈ cantorSetI)
    (ha : a = 0 ∨ (a ∈ cantorSetIᶜ ∧ a < x)) (hb : b = 1 ∨ (b ∈ cantorSetIᶜ ∧ x < b))
    (hax : a ≤ x) (hxb : x ≤ b) : IsCompact (basicIntervalSpace a b) := by
  rw [isCompact_iff_finite_subcover]
  intro ι O hO hcov
  have hcomp : IsCompact (toSpace '' Icc a b) :=
    (isCompact_Icc (a := a) (b := b)).image continuous_toSpace
  have hcov_icc : (toSpace '' Icc a b) ⊆ ⋃ i, O i := by
    rintro _ ⟨z, hz, rfl⟩
    exact hcov (Or.inl (Or.inl hz))
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover O hO hcov_icc
  refine ⟨t, fun z hz ↦ ?_⟩
  rcases hz with (hz | hza) | hzb
  · exact ht ⟨z, hz, rfl⟩
  · rcases ha with rfl | ⟨hac, halt⟩
    · rw [gap_zero] at hza; exact hza.elim
    · obtain ⟨hmem, hcl, hng⟩ := sSup_gap_mem_closure_diff hac hx halt
      obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht ⟨sSup (gap a), ⟨hmem.1, hmem.2.trans hxb⟩, rfl⟩)
      exact mem_iUnion₂.2 ⟨i, hit, (hO i).2.2 _ hi a hcl hng hza⟩
  · rcases hb with rfl | ⟨hbc, hblt⟩
    · rw [gap_one] at hzb; exact hzb.elim
    · obtain ⟨hmem, hcl, hng⟩ := sInf_gap_mem_closure_diff hbc hx hblt
      obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht ⟨sInf (gap b), ⟨hax.trans hmem.1, hmem.2⟩, rfl⟩)
      exact mem_iUnion₂.2 ⟨i, hit, (hO i).2.2 _ hi b hcl hng hzb⟩

private theorem arcConnectedSpace_basicInterval {a b : I} (hab : a ≤ b)
    (ha : a = 0 ∨ a ∈ cantorSetIᶜ) (hb : b = 1 ∨ b ∈ cantorSetIᶜ) :
    InjectivelyPathConnectedSpace (basicIntervalSpace a b) := by
  have hord := ordConnected_basicInterval hab ha hb
  refine ⟨fun p q hpq ↦ ?_⟩
  let pI : I := p.val
  let qI : I := q.val
  have hmem : ∀ t : I, (toSpace (linearPathI pI qI t)) ∈ basicIntervalSpace a b := fun t ↦ by
    have hm := linearPathI_mem_Icc pI qI t
    rcases le_total pI qI with h | h
    · rw [min_eq_left h, max_eq_right h] at hm
      exact hord.out p.prop q.prop hm
    · rw [min_eq_right h, max_eq_left h] at hm
      exact hord.out q.prop p.prop hm
  let g : Path p q :=
    { toFun := fun t ↦ ⟨toSpace (linearPathI pI qI t), hmem t⟩
      continuous_toFun :=
        (continuous_toSpace.comp (linearPathI pI qI).continuous).subtype_mk hmem
      source' := Subtype.ext (linearPathI pI qI).source
      target' := Subtype.ext (linearPathI pI qI).target }
  refine ⟨g, fun s t hst ↦ ?_⟩
  exact linearPathI_injective (fun h ↦ hpq (Subtype.ext h)) (congrArg Subtype.val hst)

private theorem exists_basicInterval_subset {x : I} {U : Set Space} (hx : x ∈ cantorSetI)
    (hU : IsOpen U) (hxU : x ∈ U) :
    ∃ a b : I, a ≤ x ∧ x ≤ b ∧
      (a = 0 ∨ (a ∈ cantorSetIᶜ ∧ a < x)) ∧
      (b = 1 ∨ (b ∈ cantorSetIᶜ ∧ x < b)) ∧
      basicInterval a b ⊆ U := by
  obtain ⟨r, hr, hrsub⟩ := Metric.isOpen_iff.1 hU.1 x hxU
  have hball : ∀ z : I, |z.val - x.val| < r → z ∈ U :=
    fun z hz ↦ hrsub (by
      change dist z x < r
      rw [Subtype.dist_eq, Real.dist_eq]
      exact hz)
  have ha : ∃ a : I, a ≤ x ∧ (a = 0 ∨ (a ∈ cantorSetIᶜ ∧ a < x)) ∧ Icc a x ⊆ U := by
    by_cases hx0 : x = 0
    · subst hx0
      exact ⟨0, le_rfl, Or.inl rfl, fun z hz ↦ by
        have : z = 0 := le_antisymm hz.2 hz.1
        subst this; exact hxU⟩
    · have hxpos : 0 < x.val := lt_of_le_of_ne x.prop.1 (fun h ↦ hx0 (Subtype.ext h.symm))
      have hlt : max (x.val - r) 0 < x.val := max_lt (by linarith) hxpos
      obtain ⟨t, ht, htloc⟩ := exists_locConst_mem_Ioo hlt
      let a : I := ⟨t, ⟨(le_max_right _ _).trans ht.1.le, ht.2.le.trans x.prop.2⟩⟩
      refine ⟨a, ht.2.le, Or.inr ⟨mem_cantorSetI_compl.2 htloc, ht.2⟩, fun z hz ↦ hball z ?_⟩
      rw [abs_lt]
      have h1 : x.val - r < a.val := lt_of_le_of_lt (le_max_left _ _) ht.1
      have h2 : a.val ≤ z.val := hz.1
      have h3 : z.val ≤ x.val := hz.2
      constructor <;> linarith
  have hb : ∃ b : I, x ≤ b ∧ (b = 1 ∨ (b ∈ cantorSetIᶜ ∧ x < b)) ∧ Icc x b ⊆ U := by
    by_cases hx1 : x = 1
    · subst hx1
      exact ⟨1, le_rfl, Or.inl rfl, fun z hz ↦ by
        have : z = 1 := le_antisymm hz.2 hz.1
        subst this; exact hxU⟩
    · have hxlt1 : x.val < 1 := lt_of_le_of_ne x.prop.2 (fun h ↦ hx1 (Subtype.ext h))
      have hlt : x.val < min (x.val + r) 1 := lt_min (by linarith) hxlt1
      obtain ⟨t, ht, htloc⟩ := exists_locConst_mem_Ioo hlt
      let b : I := ⟨t, ⟨x.prop.1.trans ht.1.le, ht.2.le.trans (min_le_right _ _)⟩⟩
      refine ⟨b, ht.1.le, Or.inr ⟨mem_cantorSetI_compl.2 htloc, ht.1⟩, fun z hz ↦ hball z ?_⟩
      rw [abs_lt]
      have h1 : b.val < x.val + r := lt_of_lt_of_le ht.2 (min_le_left _ _)
      have h2 : x.val ≤ z.val := hz.1
      have h3 : z.val ≤ b.val := hz.2
      constructor <;> linarith
  obtain ⟨a, hax, ha', haU⟩ := ha
  obtain ⟨b, hxb, hb', hbU⟩ := hb
  refine ⟨a, b, hax, hxb, ha', hb', ?_⟩
  intro z hz
  rcases hz with (⟨haz, hzb⟩ | hza) | hzb
  · rcases le_total z x with hzx | hxz
    · exact haU ⟨haz, hzx⟩
    · exact hbU ⟨hxz, hzb⟩
  · rcases ha' with rfl | ⟨hac, halt⟩
    · rw [gap_zero] at hza; exact hza.elim
    · obtain ⟨hmem, hcl, hng⟩ := sSup_gap_mem_closure_diff hac hx halt
      exact hU.2.2 _ (haU hmem) a hcl hng hza
  · rcases hb' with rfl | ⟨hbc, hblt⟩
    · rw [gap_one] at hzb; exact hzb.elim
    · obtain ⟨hmem, hcl, hng⟩ := sInf_gap_mem_closure_diff hbc hx hblt
      exact hU.2.2 _ (hbU hmem) b hcl hng hzb

instance prespectralSpace : PrespectralSpace Space := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
  intro x U hxU hU
  by_cases hx : x ∈ cantorSetI
  · obtain ⟨a, b, hax, hxb, ha, hb, hsub⟩ := exists_basicInterval_subset hx hU hxU
    have ha' : a = 0 ∨ a ∈ cantorSetIᶜ := ha.imp_right And.left
    have hb' : b = 1 ∨ b ∈ cantorSetIᶜ := hb.imp_right And.left
    refine ⟨basicIntervalSpace a b,
      ⟨isOpen_basicInterval (hax.trans hxb) ha' hb',
        isCompact_basicInterval hx ha hb hax hxb⟩,
      Or.inl (Or.inl ⟨hax, hxb⟩), hsub⟩
  · have hxmem : (x : I) ∈ gap x := mem_gap_self.2 hx
    let W : Set Space := U ∩ (gap x : Set Space)
    have hfin : (gap x \ (W : Set I)).Finite := by
      refine (hU.2.1 x hxU).subset fun z hz ↦ ⟨hz.1, fun hzu ↦ hz.2 ⟨hzu, hz.1⟩⟩
    refine ⟨W, ⟨isOpen_cofinite_gap inter_subset_right hfin,
      isCompact_cofinite_gap inter_subset_right⟩, ⟨hxU, hxmem⟩, inter_subset_left⟩

instance locallyArcConnectedSpace : LocallyInjectivelyPathConnectedSpace Space := by
  refine ⟨fun x U hU hxU ↦ ?_⟩
  by_cases hx : (x : I) ∈ cantorSetI
  · obtain ⟨a, b, hax, hxb, ha, hb, hsub⟩ := exists_basicInterval_subset hx hU hxU
    have ha' : a = 0 ∨ a ∈ cantorSetIᶜ := ha.imp_right And.left
    have hb' : b = 1 ∨ b ∈ cantorSetIᶜ := hb.imp_right And.left
    refine ⟨basicIntervalSpace a b, isOpen_basicInterval (hax.trans hxb) ha' hb',
      Or.inl (Or.inl ⟨hax, hxb⟩), hsub,
      arcConnectedSpace_basicInterval (hax.trans hxb) ha' hb'⟩
  · have hxmem : (x : I) ∈ gap x := mem_gap_self.2 hx
    let W : Set Space := U ∩ (gap x : Set Space)
    have hfin : (gap x \ (W : Set I)).Finite := by
      refine (hU.2.1 x hxU).subset fun z hz ↦ ⟨hz.1, fun hzu ↦ hz.2 ⟨hzu, hz.1⟩⟩
    refine ⟨W, isOpen_cofinite_gap inter_subset_right hfin,
      ⟨hxU, hxmem⟩, inter_subset_left,
      arcConnectedSpace_cofinite_gap inter_subset_right hfin⟩

/-! ### Separation axioms: T₀ and not T₁ -/

instance t0Space : T0Space Space := by
  rw [t0Space_iff_inseparable]
  intro x y hxy
  by_contra hne
  let xI : I := x
  let yI : I := y
  have hneI : xI ≠ yI := hne
  by_cases hx : xI ∈ cantorSetI
  · by_cases hy : yI ∈ cantorSetI
    · have hsep : ∀ u v : I, u ∈ cantorSetI → v ∈ cantorSetI → u < v →
          ¬ Inseparable (toSpace u) (toSpace v) := by
        intro u v hu hv huv hinsep
        obtain ⟨t, ht, htloc⟩ := exists_locConst_mem_Ioo huv
        let b : I := ⟨t, ⟨u.prop.1.trans ht.1.le, ht.2.le.trans v.prop.2⟩⟩
        have hopen : IsOpen (basicIntervalSpace 0 b) :=
          isOpen_basicInterval (unitInterval.nonneg b) (Or.inl rfl)
            (Or.inr (mem_cantorSetI_compl.2 htloc))
        have hu_mem : toSpace u ∈ basicIntervalSpace 0 b :=
          Or.inl (Or.inl ⟨unitInterval.nonneg u, ht.1.le⟩)
        have hv_not : toSpace v ∉ basicIntervalSpace 0 b := by
          rintro ((⟨_, hvb⟩ | hv0) | hvb)
          · exact (not_le.2 ht.2) hvb
          · rw [gap_zero] at hv0; exact hv0
          · exact gap_subset b hvb hv
        exact hv_not ((hinsep.mem_open_iff hopen).1 hu_mem)
      rcases lt_or_gt_of_ne hneI with hlt | hgt
      · exact hsep xI yI hx hy hlt hxy
      · exact hsep yI xI hy hx hgt hxy.symm
    · let Gy : Set Space := gap yI
      have hyopen : IsOpen Gy :=
        isOpen_cofinite_gap (U := Gy) Subset.rfl (finite_empty.subset fun z hz ↦ (hz.2 hz.1).elim)
      have hymem : y ∈ Gy := mem_gap_self.2 hy
      have hxnot : x ∉ Gy := fun h ↦ gap_subset yI h hx
      exact hxnot ((hxy.mem_open_iff hyopen).2 hymem)
  · let Gx : Set Space := (gap xI \ {yI} : Set I)
    have hfin : (gap xI \ (Gx : Set I)).Finite :=
      (finite_singleton yI).subset fun z hz ↦ by
        simp only [Gx, Set.mem_sdiff, not_and, not_not] at hz
        exact hz.2 hz.1
    have hxopen : IsOpen Gx := isOpen_cofinite_gap (U := Gx) Set.sdiff_subset hfin
    have hxmem : x ∈ Gx := ⟨mem_gap_self.2 hx, hneI⟩
    have hynot : y ∉ Gx := fun h ↦ h.2 rfl
    exact hynot ((hxy.mem_open_iff hxopen).1 hxmem)

theorem not_t1Space : ¬ T1Space Space := by
  intro ht1
  let mid : I := ⟨1 / 2, by norm_num, by norm_num⟩
  have hmid : mid ∈ cantorSetIᶜ := mem_cantorSetI_compl.2 <| by
    refine ⟨1 / 3, 2 / 3, by norm_num, by norm_num, fun s hs ↦ ?_⟩
    rw [cantorFun_of_mem_Icc ⟨hs.1.le, hs.2.le⟩, cantorFun_of_mem_Icc ⟨by norm_num, by norm_num⟩]
  have h0lt : (0 : I) < mid := show (0 : ℝ) < 1 / 2 by norm_num
  obtain ⟨_, hcl, hng⟩ := sInf_gap_mem_closure_diff hmid zero_mem_cantorSetI h0lt
  have hne : sInf (gap mid) ≠ mid := by
    intro h
    rw [h] at hng
    exact hng (mem_gap_self.2 hmid)
  have hopen : IsOpen (({mid}ᶜ : Set Space)) := isClosed_singleton.isOpen_compl
  have hsub := hopen.2.2 (sInf (gap mid)) hne mid hcl hng
  exact hsub (mem_gap_self.2 hmid) rfl

/-! ### Not an F-space -/

/-- The Cantor function viewed as a continuous real-valued function on `CantorCofiniteArcs`. -/
noncomputable def cantorFunSpace : C(Space, ℝ) where
  toFun x := cantorFun (x : I).val
  continuous_toFun := by
    rw [continuous_def]
    intro V hV
    rw [isOpen_space_iff]
    refine ⟨(continuous_cantorFun.comp continuous_subtypeVal).isOpen_preimage V hV, ?_, ?_⟩
    · intro y hy
      refine finite_empty.subset fun z hz ↦ ?_
      have hconst : cantorFun z.val = cantorFun y.val := cantorFun_const_on_gap hz.1
      exact hz.2 (by change cantorFun z.val ∈ V; rw [hconst]; exact hy)
    · intro x hx y hxcl _ z hz
      have hconst : cantorFun z.val = cantorFun x.val := by
        have hmem : cantorFun x.val ∈ closure ((fun w : I ↦ cantorFun w.val) '' gap y) :=
          image_closure_subset_closure_image (continuous_cantorFun.comp continuous_subtypeVal)
            (mem_image_of_mem _ hxcl)
        have himg : (fun w : I ↦ cantorFun w.val) '' gap y ⊆ {cantorFun z.val} := by
          rintro _ ⟨w, hw, rfl⟩
          rw [mem_singleton_iff]
          exact (cantorFun_const_on_gap hw).trans (cantorFun_const_on_gap hz).symm
        have hsing : cantorFun x.val ∈ ({cantorFun z.val} : Set ℝ) := by
          rw [← isClosed_singleton.closure_eq]
          exact closure_mono himg hmem
        exact hsing.symm
      change cantorFun z.val ∈ V
      rw [hconst]
      exact hx

private noncomputable def oscFun (y : ℝ) : ℝ := (y - 1 / 2) * Real.sin (1 / (y - 1 / 2))

private theorem continuous_oscFun : Continuous oscFun := by
  rw [continuous_iff_continuousAt]
  intro y
  by_cases hy : y = 1 / 2
  · subst hy
    rw [ContinuousAt, Metric.tendsto_nhds_nhds]
    intro ε hε
    refine ⟨ε, hε, fun z hz ↦ ?_⟩
    simp only [oscFun, sub_self, zero_mul, Real.dist_eq, sub_zero, abs_mul] at hz ⊢
    calc |z - 1 / 2| * |Real.sin (1 / (z - 1 / 2))|
        ≤ |z - 1 / 2| * 1 := by gcongr; exact Real.abs_sin_le_one _
      _ = |z - 1 / 2| := mul_one _
      _ < ε := hz
  · have hsub : y - 1 / 2 ≠ 0 := sub_ne_zero.2 hy
    unfold oscFun
    fun_prop (disch := assumption)

theorem not_fSpace : ¬ FSpace Space := by
  intro hF
  let f : C(Space, ℝ) :=
    ⟨fun x ↦ max 0 (oscFun (cantorFunSpace x)),
      continuous_const.max (continuous_oscFun.comp cantorFunSpace.continuous)⟩
  let g : C(Space, ℝ) :=
    ⟨fun x ↦ max 0 (-oscFun (cantorFunSpace x)),
      continuous_const.max (continuous_oscFun.neg.comp cantorFunSpace.continuous)⟩
  have hdisj : Disjoint {x : Space | f x ≠ 0} {x : Space | g x ≠ 0} := by
    rw [Set.disjoint_left]
    intro x hfx hgx
    have h1 : 0 < oscFun (cantorFunSpace x) := by
      by_contra hle; push Not at hle; exact hfx (max_eq_left hle)
    have h2 : 0 < -oscFun (cantorFunSpace x) := by
      by_contra hle; push Not at hle; exact hgx (max_eq_left hle)
    linarith
  have hcl_disj := hF.out f g hdisj
  let pI : I := ⟨1 / 3, by norm_num, by norm_num⟩
  let p : Space := pI
  have hp_val : cantorFun pI.val = 1 / 2 := cantorFun_of_mem_Icc ⟨le_rfl, by norm_num⟩
  have hmem_cl : ∀ (s : ℝ) (_hs : s = 1 ∨ s = -1),
      p ∈ closure {x : Space | 0 < s * oscFun (cantorFunSpace x)} := by
    intro s hs
    rw [mem_closure_iff]
    intro U hU hpU
    obtain ⟨r, hr, hrsub⟩ := Metric.isOpen_iff.1 hU.1 pI hpU
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show 0 < 3 * r by linarith)
      (by norm_num : (1 / 3 : ℝ) < 1)
    let sn : ℝ := (1 - (1 / 3 : ℝ) ^ (n + 1)) / 3
    have hsn_lt : sn < 1 / 3 := by
      have hpos : (0 : ℝ) < (1 / 3 : ℝ) ^ (n + 1) := by positivity
      dsimp only [sn]; linarith
    have hsn_gt : 1 / 3 - r < sn := by
      have hpow : (1 / 3 : ℝ) ^ (n + 1) < (1 / 3 : ℝ) ^ n := by
        rw [pow_succ]; nlinarith [pow_pos (by norm_num : (0 : ℝ) < 1 / 3) n]
      dsimp only [sn]; linarith
    have hsn_nonneg : 0 ≤ sn := by
      have hle : (1 / 3 : ℝ) ^ (n + 1) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
      dsimp only [sn]; linarith
    have hcf_sn : cantorFun sn = 1 / 2 - (1 / 2 : ℝ) ^ (n + 2) := by
      rw [cantorFun_of_le_third hsn_lt.le]
      have h3 : 3 * sn = 1 - (1 / 3 : ℝ) ^ (n + 1) := by dsimp only [sn]; ring
      rw [h3, cantorFun_one_sub_pow_third, pow_succ]
      ring
    have hδ : (0 : ℝ) < (1 / 2 : ℝ) ^ (n + 2) := by positivity
    obtain ⟨k, hk⟩ := exists_nat_gt (1 / ((1 / 2 : ℝ) ^ (n + 2) * (2 * Real.pi)))
    let θ : ℝ := if s = 1 then 2 * (k + 1) * Real.pi + Real.pi / 2
                 else 2 * (k + 1) * Real.pi + 3 * Real.pi / 2
    have hθ_pos : 0 < θ := by
      have hpi := Real.pi_pos
      simp only [θ]; split_ifs <;> positivity
    have hθ_gt : 1 / (1 / 2 : ℝ) ^ (n + 2) < θ := by
      have hpi := Real.pi_pos
      have h1 : 1 / (1 / 2 : ℝ) ^ (n + 2) < (k : ℝ) * (2 * Real.pi) := by
        rw [div_lt_iff₀ (by positivity)] at hk
        rw [div_lt_iff₀ hδ]
        nlinarith
      simp only [θ]; split_ifs <;> nlinarith
    let y : ℝ := 1 / 2 - 1 / θ
    have hy_mem : y ∈ Icc (cantorFun sn) (cantorFun pI.val) := by
      rw [hcf_sn, hp_val]
      constructor
      · have : 1 / θ < (1 / 2 : ℝ) ^ (n + 2) := by
          rw [div_lt_iff₀ hθ_pos]
          rw [div_lt_iff₀ hδ] at hθ_gt
          linarith
        dsimp only [y]; linarith
      · have : 0 < 1 / θ := by positivity
        dsimp only [y]; linarith
    obtain ⟨x₀, hx₀_icc, hx₀_eq⟩ :=
      intermediate_value_Icc hsn_lt.le continuous_cantorFun.continuousOn hy_mem
    let xI : I := ⟨x₀, ⟨hsn_nonneg.trans hx₀_icc.1, hx₀_icc.2.trans (by norm_num)⟩⟩
    have hxU : xI ∈ U := by
      refine hrsub ?_
      change dist xI pI < r
      rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
      change -r < x₀ - 1 / 3 ∧ x₀ - 1 / 3 < r
      exact ⟨by linarith [hx₀_icc.1], by linarith [hx₀_icc.2]⟩
    refine ⟨xI, hxU, ?_⟩
    change 0 < s * oscFun (cantorFun x₀)
    rw [hx₀_eq]
    have hsub : y - 1 / 2 = -(1 / θ) := by simp [y]
    have hinv : 1 / (y - 1 / 2) = -θ := by rw [hsub]; field_simp
    unfold oscFun
    rw [hinv, hsub, Real.sin_neg]
    rcases hs with rfl | rfl
    · simp only [θ, ↓reduceIte]
      have hsin : Real.sin (2 * (↑k + 1) * Real.pi + Real.pi / 2) = 1 := by
        have : 2 * ((k : ℝ) + 1) * Real.pi + Real.pi / 2 =
            Real.pi / 2 + ((k + 1 : ℕ) : ℝ) * (2 * Real.pi) := by push_cast; ring
        rw [this, Real.sin_add_nat_mul_two_pi, Real.sin_pi_div_two]
      rw [hsin]
      have hpi := Real.pi_pos
      have : 0 < 1 / (2 * ((k : ℝ) + 1) * Real.pi + Real.pi / 2) := by positivity
      linarith
    · simp only [θ, show (-1 : ℝ) ≠ 1 by norm_num, ↓reduceIte]
      have hsin : Real.sin (2 * (↑k + 1) * Real.pi + 3 * Real.pi / 2) = -1 := by
        have : 2 * ((k : ℝ) + 1) * Real.pi + 3 * Real.pi / 2 =
            3 * Real.pi / 2 + ((k + 1 : ℕ) : ℝ) * (2 * Real.pi) := by push_cast; ring
        rw [this, Real.sin_add_nat_mul_two_pi]
        rw [show (3 : ℝ) * Real.pi / 2 = Real.pi / 2 + Real.pi by ring,
          Real.sin_add_pi, Real.sin_pi_div_two]
      rw [hsin]
      have hpi := Real.pi_pos
      have : 0 < 1 / (2 * ((k : ℝ) + 1) * Real.pi + 3 * Real.pi / 2) := by positivity
      linarith
  have hp1 : p ∈ closure {x : Space | f x ≠ 0} := by
    refine closure_mono (fun x hx ↦ ?_) (hmem_cl 1 (Or.inl rfl))
    have : 0 < oscFun (cantorFunSpace x) := by simpa using hx
    exact (lt_of_lt_of_le this (le_max_right _ _)).ne'
  have hp2 : p ∈ closure {x : Space | g x ≠ 0} := by
    refine closure_mono (fun x hx ↦ ?_) (hmem_cl (-1) (Or.inr rfl))
    have : 0 < -oscFun (cantorFunSpace x) := by simpa using hx
    exact (lt_of_lt_of_le this (le_max_right _ _)).ne'
  exact Set.disjoint_left.1 hcl_disj hp1 hp2

/-! ### Second category -/

theorem not_isMeagre_univ : ¬ IsMeagre (Set.univ : Set Space) := by
  intro hmeagre
  let mid : I := ⟨1 / 2, by norm_num, by norm_num⟩
  have hmid : mid ∈ cantorSetIᶜ := mem_cantorSetI_compl.2 <| by
    refine ⟨1 / 3, 2 / 3, by norm_num, by norm_num, fun s hs ↦ ?_⟩
    rw [cantorFun_of_mem_Icc ⟨hs.1.le, hs.2.le⟩, cantorFun_of_mem_Icc ⟨by norm_num, by norm_num⟩]
  have hGopen : @IsOpen Space _ (gap mid) := isOpen_cofinite_gap Subset.rfl (by simp)
  have hGsub : Subtype.val ⁻¹' Ioo (1 / 3 : ℝ) (2 / 3) ⊆ gap mid := by
    have h1 : Subtype.val ⁻¹' Ioo (1 / 3 : ℝ) (2 / 3) ⊆ cantorSetIᶜ := fun z hz ↦
      mem_cantorSetI_compl.2 ⟨1 / 3, 2 / 3, hz.1, hz.2, fun s hs ↦
        (cantorFun_of_mem_Icc ⟨hs.1.le, hs.2.le⟩).trans
          (cantorFun_of_mem_Icc ⟨hz.1.le, hz.2.le⟩).symm⟩
    have hord : (Subtype.val ⁻¹' Ioo (1 / 3 : ℝ) (2 / 3) : Set I).OrdConnected :=
      ordConnected_Ioo.preimage_mono (Subtype.mono_coe _)
    exact subset_gap_of_ordConnected hord (by norm_num [mid]) h1
  have hGuncount : ¬ (gap mid).Countable := by
    intro hcount
    have hIoo_count : (Ioo (1 / 3 : ℝ) (2 / 3)).Countable := by
      let emb : Ioo (1 / 3 : ℝ) (2 / 3) → gap mid := fun t ↦
        ⟨⟨t.val, ⟨by linarith [t.prop.1], by linarith [t.prop.2]⟩⟩, hGsub t.prop⟩
      have hinj : Function.Injective emb := fun s t h ↦
        Subtype.ext (congrArg (fun z : gap mid ↦ z.val.val) h)
      have : Countable (gap mid) := hcount.to_subtype
      exact Set.countable_coe_iff.1 (hinj.countable)
    have hcard : Cardinal.mk (Ioo (1 / 3 : ℝ) (2 / 3)) = Cardinal.continuum :=
      Cardinal.mk_Ioo_real (by norm_num)
    have hle : Cardinal.mk (Ioo (1 / 3 : ℝ) (2 / 3)) ≤ Cardinal.aleph0 :=
      Cardinal.mk_le_aleph0_iff.2 hIoo_count.to_subtype
    rw [hcard] at hle
    exact not_le.2 Cardinal.aleph0_lt_continuum hle
  let G : Set Space := gap mid
  have hGopen : IsOpen G := isOpen_cofinite_gap (U := G) Subset.rfl (by simp [G])
  have hnd_fin : ∀ S : Set Space, IsNowhereDense S → (S ∩ G).Finite := by
    intro S hS
    by_contra hinf
    have hcl : G ⊆ closure S := by
      intro x hx
      rw [mem_closure_iff]
      intro U hU hxU
      have hge : gap x = gap mid := gap_eq_of_mem hx
      have hfinU : (gap mid \ (U : Set I)).Finite := hge ▸ hU.2.1 x hxU
      have hne : ((S ∩ G) \ (gap mid \ (U : Set I) : Set Space)).Nonempty :=
        (Set.Infinite.sdiff hinf hfinU).nonempty
      obtain ⟨z, ⟨hzS, hzG⟩, hzn⟩ := hne
      have hzU : z ∈ U := by
        by_contra h
        exact hzn ⟨hzG, h⟩
      exact ⟨z, hzU, hzS⟩
    have hne_int : (interior (closure S)).Nonempty :=
      ⟨mid, mem_interior.2 ⟨G, hcl, hGopen, mem_gap_self.2 hmid⟩⟩
    rw [hS] at hne_int
    exact hne_int.ne_empty rfl
  obtain ⟨S, hSnd, hSc, huniv⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hmeagre
  have hGcov : G ⊆ ⋃ T ∈ S, (T ∩ G) := fun x hx ↦ by
    obtain ⟨T, hTS, hxT⟩ := mem_sUnion.1 (huniv (mem_univ x))
    exact mem_iUnion₂.2 ⟨T, hTS, hxT, hx⟩
  exact hGuncount ((hSc.biUnion fun T hT ↦ (hnd_fin T (hSnd T hT)).countable).mono hGcov)

end CantorCofiniteArcs

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.CantorWithFiniteSets
section _Consolidated_006

/-!
# The Cantor space with an open copy of the finite-set indicators

The space `TopologyByExample.CantorWithFiniteSets`.

Let `K = ℕ → Bool` be the Cantor space and `D ⊆ K` the countable set of indicator functions of
finite subsets of `ℕ`. The space has a lower copy of `K` and an upper copy of `D`. The upper copy
is open, with the topology of `D` as a subspace of `K`; a basic neighbourhood of a lower point
`c` consists of the lower points of an open set `U ∋ c` of `K` together with the upper points
over `U` other than the upper twin of `c`.

The projection to `K` is continuous. The space is compact: an ultrafilter either contains a
single upper point, or converges to the lower point over the limit of its projection. It is
totally disconnected: a preconnected set lies over a single point of `K`, and the two points over
a point of `K` are separated by the upper copy and a basic neighbourhood of the lower point.
Finally each upper point is closed and not isolated (the indicators of `s ∪ {n}` converge to that
of `s`), so the nonempty open upper copy is a countable union of nowhere dense sets: the space is
not a Baire space. Being compact, it is locally relatively compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace CantorWithFiniteSets

/-- The indicator function of a finite subset of `ℕ`, as a point of the Cantor space. -/
def ind (s : Finset ℕ) : ℕ → Bool := fun n ↦ decide (n ∈ s)

/-- Distinct finite sets have distinct indicators. -/
theorem ind_injective : Function.Injective ind := fun s t h ↦
  Finset.ext fun n ↦ by simpa [ind] using congrFun h n

/-- The indicators of `insert n s` converge to the indicator of `s`. -/
theorem tendsto_ind_insert (s : Finset ℕ) :
    Tendsto (fun n ↦ ind (insert n s)) atTop (𝓝 (ind s)) := by
  rw [tendsto_pi_nhds]
  intro i
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop i] with n hn
  simp [ind, show i ≠ n by omega]

end CantorWithFiniteSets

/-- The Cantor space with an open upper copy of the indicators of finite sets. -/
inductive CantorWithFiniteSets
  /-- A point of the Cantor space. -/
  | lower : (ℕ → Bool) → CantorWithFiniteSets
  /-- The upper copy of the indicator of a finite set. -/
  | upper : Finset ℕ → CantorWithFiniteSets

namespace CantorWithFiniteSets

/-- The projection to the Cantor space. -/
def proj : CantorWithFiniteSets → ℕ → Bool
  | lower c => c
  | upper s => ind s

/-- Whether a point is in the upper copy. -/
def IsUpper : CantorWithFiniteSets → Prop
  | lower _ => False
  | upper _ => True

/-- The upper points over an open set. -/
def upperOver (W : Set (ℕ → Bool)) : Set CantorWithFiniteSets := {x | IsUpper x ∧ proj x ∈ W}

/-- All points over `U` except the upper point over `c`. -/
def nbhdOver (U : Set (ℕ → Bool)) (c : ℕ → Bool) : Set CantorWithFiniteSets :=
  {x | proj x ∈ U ∧ (IsUpper x → proj x ≠ c)}

/-- The generating family of open sets. -/
def generators : Set (Set CantorWithFiniteSets) :=
  {s | (∃ W, IsOpen W ∧ s = upperOver W) ∨ ∃ U c, IsOpen U ∧ s = nbhdOver U c}

/-- The topology generated by `generators`. -/
instance : TopologicalSpace CantorWithFiniteSets := generateFrom generators

/-- The upper points over an open set form an open set. -/
theorem isOpen_upperOver {W : Set (ℕ → Bool)} (hW : IsOpen W) : IsOpen (upperOver W) :=
  isOpen_generateFrom_of_mem (Or.inl ⟨W, hW, rfl⟩)

/-- The basic neighbourhoods of lower points are open. -/
theorem isOpen_nbhdOver {U : Set (ℕ → Bool)} (hU : IsOpen U) (c : ℕ → Bool) :
    IsOpen (nbhdOver U c) :=
  isOpen_generateFrom_of_mem (Or.inr ⟨U, c, hU, rfl⟩)

/-- The projection to the Cantor space is continuous. -/
theorem continuous_proj : Continuous proj := by
  refine continuous_def.2 fun U hU ↦ ?_
  have : proj ⁻¹' U = upperOver U ∪ nbhdOver U (fun _ ↦ false) := by
    ext x
    cases x
    · simp [upperOver, nbhdOver, IsUpper, proj]
    · simp only [upperOver, nbhdOver, IsUpper, proj, mem_preimage, mem_union, mem_ofPred_eq]
      tauto
  rw [this]
  exact (isOpen_upperOver hU).union (isOpen_nbhdOver hU _)

/-- Upper points are closed. -/
theorem isClosed_singleton_upper (s : Finset ℕ) :
    IsClosed ({upper s} : Set CantorWithFiniteSets) := by
  have : ({upper s} : Set CantorWithFiniteSets)ᶜ = upperOver {ind s}ᶜ ∪ nbhdOver univ (ind s) := by
    ext x
    cases x with
    | lower c => simp [upperOver, nbhdOver, IsUpper]
    | upper t =>
      simp only [mem_compl_iff, mem_singleton_iff, upper.injEq, upperOver, nbhdOver, IsUpper, proj,
        mem_union, mem_ofPred_eq, true_and, mem_univ, forall_const]
      exact ⟨fun h ↦ Or.inl fun h' ↦ h (ind_injective h'),
        by rintro (h | h) rfl <;> exact h rfl⟩
  rw [← isOpen_compl_iff, this]
  exact (isOpen_upperOver isClosed_singleton.isOpen_compl).union (isOpen_nbhdOver isOpen_univ _)

/-- Upper points are not isolated. -/
theorem not_isOpen_singleton_upper (s : Finset ℕ) :
    ¬ IsOpen ({upper s} : Set CantorWithFiniteSets) := by
  intro h
  have ht : Tendsto (fun n ↦ upper (insert n s)) atTop (𝓝 (upper s)) := by
    rw [tendsto_nhds_generateFrom_iff]
    rintro _ (⟨W, hW, rfl⟩ | ⟨U, c, hU, rfl⟩) hs
    · exact ((tendsto_ind_insert s).eventually (hW.mem_nhds hs.2)).mono fun n hn ↦ ⟨trivial, hn⟩
    · filter_upwards [(tendsto_ind_insert s).eventually (hU.mem_nhds hs.1),
        (tendsto_ind_insert s).eventually_ne (hs.2 trivial)] with n hn hn'
      exact ⟨hn, fun _ ↦ hn'⟩
  obtain ⟨n, hn, hns⟩ := ((ht.eventually (h.mem_nhds rfl)).and (eventually_gt_atTop (s.sup id)))
    |>.exists
  have hmem : n ∈ s := by
    rw [upper.injEq] at hn
    rw [← hn]
    exact Finset.mem_insert_self n s
  exact absurd (Finset.le_sup (f := id) hmem) (not_le.2 hns)

/-- The space is compact. -/
instance : CompactSpace CantorWithFiniteSets := by
  refine ⟨isCompact_iff_ultrafilter_le_nhds.2 fun 𝒰 _ ↦ ?_⟩
  obtain ⟨c, -, hc⟩ := isCompact_univ.ultrafilter_le_nhds (𝒰.map proj) (by simp)
  by_cases hup : ∃ s, ind s = c ∧ ({upper s} : Set _) ∈ 𝒰
  · obtain ⟨s, -, hs⟩ := hup
    exact ⟨upper s, mem_univ _, fun N hN ↦ mem_of_superset hs
      (singleton_subset_iff.2 (mem_of_mem_nhds hN))⟩
  push Not at hup
  refine ⟨lower c, mem_univ _, ?_⟩
  rw [nhds_generateFrom]
  refine le_iInf₂ fun G hG ↦ le_principal_iff.2 ?_
  obtain ⟨hcG, (⟨W, -, rfl⟩ | ⟨U, c', hU, rfl⟩)⟩ := hG
  · exact hcG.1.elim
  have hU' : proj ⁻¹' U ∈ 𝒰 := hc (hU.mem_nhds hcG.1)
  have hE : {x | IsUpper x ∧ proj x = c'} ∉ 𝒰 := by
    intro hE
    have h1 : ({c'} : Set (ℕ → Bool)) ∈ 𝒰.map proj :=
      Ultrafilter.mem_map.2 (mem_of_superset hE fun x hx ↦ mem_preimage.2 hx.2)
    have hcc' : c' = c := by
      refine pure_le_nhds_iff.1 fun N hN ↦ ?_
      obtain ⟨y, hyN, hy⟩ := (𝒰.map proj).nonempty_of_mem (Filter.inter_mem (hc hN) h1)
      rw [mem_singleton_iff.1 hy] at hyN
      exact hyN
    subst hcc'
    obtain ⟨x, hx⟩ := 𝒰.nonempty_of_mem hE
    cases x with
    | lower _ => exact hx.1.elim
    | upper s =>
      refine hup s hx.2 (mem_of_superset hE fun y hy ↦ ?_)
      cases y with
      | lower _ => exact hy.1.elim
      | upper t => exact congrArg upper (ind_injective (hy.2.trans hx.2.symm))
  filter_upwards [hU', Ultrafilter.compl_mem_iff_notMem.2 hE] with x hx hxE
  exact ⟨hx, fun hu h ↦ hxE ⟨hu, h⟩⟩

/-- The space is totally disconnected. -/
instance : TotallyDisconnectedSpace CantorWithFiniteSets := by
  refine ⟨fun S _ hS x hx y hy ↦ ?_⟩
  have hsub := (hS.image proj continuous_proj.continuousOn).subsingleton
  have hxy : proj x = proj y := hsub (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  have key : ∀ c t, lower c ∈ S → upper t ∈ S → False := by
    intro c t hc ht
    have hct : ind t = c := hsub (mem_image_of_mem _ ht) (mem_image_of_mem _ hc)
    obtain ⟨z, hzS, hzu, hzv⟩ := hS (upperOver univ) (nbhdOver univ c)
      (isOpen_upperOver isOpen_univ)
      (isOpen_nbhdOver isOpen_univ c) (fun z _ ↦ by
        cases z with
        | lower _ => exact Or.inr ⟨trivial, fun h ↦ h.elim⟩
        | upper _ => exact Or.inl ⟨trivial, trivial⟩)
      ⟨upper t, ht, trivial, trivial⟩ ⟨lower c, hc, trivial, fun h ↦ h.elim⟩
    exact hzv.2 hzu.1 (hsub (mem_image_of_mem _ hzS) (mem_image_of_mem _ hc))
  cases x with
  | lower c =>
    cases y with
    | lower d => exact congrArg lower hxy
    | upper t => exact (key c t hx hy).elim
  | upper s =>
    cases y with
    | lower d => exact (key d s hy hx).elim
    | upper t => exact congrArg upper (ind_injective hxy)

/-- The space is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace CantorWithFiniteSets := by
  intro hB
  obtain ⟨e, he⟩ := exists_surjective_nat (Finset ℕ)
  have hd := dense_iInter_of_isOpen_nat (f := fun n ↦ ({upper (e n)} : Set _)ᶜ)
    (fun n ↦ (isClosed_singleton_upper (e n)).isOpen_compl)
    fun n ↦ dense_compl_singleton_iff_not_open.2 (not_isOpen_singleton_upper (e n))
  obtain ⟨x, hx, hxI⟩ := hd.inter_open_nonempty (upperOver univ) (isOpen_upperOver isOpen_univ)
    ⟨upper ∅, trivial, trivial⟩
  cases x with
  | lower _ => exact hx.1
  | upper s =>
    obtain ⟨n, rfl⟩ := he s
    exact mem_iInter.1 hxI n rfl

end CantorWithFiniteSets

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.CoarseCantorSequenceProduct
section _Consolidated_007

/-!
# The Cantor space times a convergent sequence, with a coarser topology

The space `TopologyByExample.CoarseCantorSequenceProduct`.

Let `C = ℕ → Bool` be the Cantor space and `S ⊆ C` the convergent sequence of the indicator
functions of singletons together with its limit `0`. On `C × S` take the topology generated by

* the preimages `π₁⁻¹ V` of open sets `V` of `C`,
* the complements of the horizontal layers `C × {s}`, and
* the complements of the sets `{c} × F` with `F` closed in `S`.

These sets are open in the product topology, so the new topology is coarser, and the space is
sequentially compact because the compact metrizable product is. A preconnected set projects to a
single point of `C`, and on a vertical fibre `{c} × S` the topology is that of `S`, which is
totally disconnected; so the space is totally disconnected. Finally every open set containing a
point contains all points `(c, s)` with `c` in an open subset of `C`, `c` outside a finite set and
`s` outside a finite set. As nonempty open sets of `C` are infinite and `S` is infinite, each
layer has dense complement, and the countably many layers cover the space: it is not Baire.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace CoarseCantorSequenceProduct

/-- Cantor space. -/
abbrev C : Type := ℕ → Bool

/-- The indicator function of `{n}`. -/
def ind (n : ℕ) : C := fun k ↦ decide (k = n)

/-- The indicator functions of singletons converge to `0`. -/
theorem tendsto_ind : Tendsto ind atTop (𝓝 fun _ ↦ false) := by
  refine tendsto_pi_nhds.mpr fun k ↦ tendsto_nhds_of_eventually_eq ?_
  filter_upwards [eventually_gt_atTop k] with n hn
  simp [ind, hn.ne]

/-- The convergent sequence `{ind n} ∪ {0}` in Cantor space. -/
def Sset : Set C := insert (fun _ ↦ false) (range ind)

/-- The convergent sequence as a space. -/
abbrev S : Type := Sset

/-- Distinct singletons have distinct indicator functions. -/
theorem ind_injective : Function.Injective ind := fun m n h ↦ by
  have := congrFun h m
  simpa [ind, eq_comm] using this

/-- The convergent sequence is compact. -/
theorem compactSpace_S : CompactSpace S :=
  isCompact_iff_compactSpace.mp tendsto_ind.isCompact_insert_range

/-- The convergent sequence is infinite. -/
theorem infinite_S : Infinite S :=
  Set.infinite_coe_iff.mpr ((infinite_range_of_injective ind_injective).mono (subset_insert _ _))

/-- The convergent sequence is countable. -/
theorem countable_S : Countable S := ((countable_range ind).insert _).to_subtype

attribute [local instance] compactSpace_S infinite_S countable_S

/-- The generating sets of the topology. -/
def gens : Set (Set (C × S)) :=
  {U | ∃ V : Set C, IsOpen V ∧ U = Prod.fst ⁻¹' V} ∪
  {U | ∃ s : S, U = (Prod.snd ⁻¹' {s})ᶜ} ∪
  {U | ∃ (c : C) (F : Set S), IsClosed F ∧ U = ({c} ×ˢ F)ᶜ}

end CoarseCantorSequenceProduct

open CoarseCantorSequenceProduct in
/-- `C × S` with the coarser topology. -/
def CoarseCantorSequenceProduct : Type := C × S

namespace CoarseCantorSequenceProduct

attribute [local instance] compactSpace_S infinite_S countable_S

/-- The coarser topology on `C × S`. -/
instance : TopologicalSpace CoarseCantorSequenceProduct := generateFrom gens

/-- The identity from the product. -/
def toSpace (p : C × S) : CoarseCantorSequenceProduct := p

/-- The identity from the product topology is continuous. -/
theorem continuous_toSpace : Continuous toSpace := by
  refine continuous_generateFrom_iff.mpr fun U hU ↦ ?_
  rcases hU with (⟨V, hV, rfl⟩ | ⟨s, rfl⟩) | ⟨c, F, hF, rfl⟩
  · exact hV.preimage continuous_fst
  · exact (isClosed_singleton.preimage continuous_snd).isOpen_compl
  · exact (isClosed_singleton.prod hF).isOpen_compl

/-- `CoarseCantorSequenceProduct` is sequentially compact. -/
instance : SeqCompactSpace CoarseCantorSequenceProduct := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨a, -, φ, hφ, ha⟩ := (SeqCompactSpace.isSeqCompact_univ : IsSeqCompact
    (univ : Set (C × S))) (x := fun n ↦ (u n : C × S)) fun _ ↦ mem_univ _
  exact ⟨toSpace a, mem_univ _, φ, hφ, (continuous_toSpace.tendsto a).comp ha⟩

/-- The first projection is continuous. -/
theorem continuous_coe_fst : Continuous fun p : CoarseCantorSequenceProduct ↦ (p : C × S).1 :=
  continuous_def.mpr fun V hV ↦ isOpen_generateFrom_of_mem (Or.inl (Or.inl ⟨V, hV, rfl⟩))

/-- `CoarseCantorSequenceProduct` is totally disconnected. -/
instance : TotallyDisconnectedSpace CoarseCantorSequenceProduct := by
  refine ⟨fun t _ ht p hp q hq ↦ ?_⟩
  have h1 : (fun p : CoarseCantorSequenceProduct ↦ (p : C × S).1) '' t |>.Subsingleton :=
    (ht.image _ continuous_coe_fst.continuousOn).subsingleton
  have hpq1 : (p : C × S).1 = (q : C × S).1 := h1 (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
  have hcont : ContinuousOn (fun p : CoarseCantorSequenceProduct ↦ (p : C × S).2) t := by
    refine continuousOn_iff'.mpr fun W hW ↦ ⟨({(p : C × S).1} ×ˢ Wᶜ)ᶜ,
      isOpen_generateFrom_of_mem (Or.inr ⟨_, Wᶜ, hW.isClosed_compl, rfl⟩), ?_⟩
    ext r
    simp only [mem_inter_iff, mem_preimage]
    constructor
    · rintro ⟨hrW, hrt⟩
      exact ⟨fun h ↦ h.2 hrW, hrt⟩
    · rintro ⟨hr, hrt⟩
      refine ⟨?_, hrt⟩
      by_contra hrW
      exact hr ⟨h1 (mem_image_of_mem _ hrt) (mem_image_of_mem _ hp), hrW⟩
  have h2 : (fun p : CoarseCantorSequenceProduct ↦ (p : C × S).2) '' t |>.Subsingleton :=
    (ht.image _ hcont).subsingleton
  have hpq2 : (p : C × S).2 = (q : C × S).2 := h2 (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
  exact Prod.ext hpq1 hpq2

/-- Every nonempty open set of Cantor space is infinite. -/
theorem infinite_of_isOpen {W : Set C} (hW : IsOpen W) {x : C} (hx : x ∈ W) : W.Infinite := by
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.mp hW x hx
  have hinf : Infinite {n : ℕ // n ∉ I} := (I.finite_toSet.infinite_compl).to_subtype
  let y : {n : ℕ // n ∉ I} → C := fun n ↦ Function.update x n.val (!x n.val)
  have hy : Function.Injective y := by
    intro m n hmn
    by_contra hne
    have := congrFun hmn m.val
    simp only [y, Function.update_self] at this
    rw [Function.update_of_ne (fun h ↦ hne (Subtype.ext h))] at this
    cases h : x m.val <;> simp [h] at this
  refine infinite_of_injective_forall_mem hy fun n ↦ hIu fun a ha ↦ ?_
  have hna : a ≠ n.val := fun h ↦ n.property (h ▸ ha)
  simp only [y, Function.update_of_ne hna]
  exact (hu a ha).2

/-- Every open set of `CoarseCantorSequenceProduct` contains, around each of its points, all
points whose first coordinate lies in an open set and outside a finite set and whose second
coordinate lies outside a finite set. -/
theorem exists_box {U : Set CoarseCantorSequenceProduct} (hU : IsOpen U)
    {x : CoarseCantorSequenceProduct} (hx : x ∈ U) :
    ∃ W : Set C, IsOpen W ∧ (x : C × S).1 ∈ W ∧ ∃ E : Set C, E.Finite ∧ ∃ T : Set S, T.Finite ∧
      ∀ p : C × S, p.1 ∈ W → p.1 ∉ E → p.2 ∉ T → toSpace p ∈ U := by
  induction hU generalizing x with
  | basic U hU =>
    rcases hU with (⟨V, hV, rfl⟩ | ⟨s, rfl⟩) | ⟨c, F, hF, rfl⟩
    · exact ⟨V, hV, hx, ∅, finite_empty, ∅, finite_empty, fun p hp _ _ ↦ hp⟩
    · exact ⟨univ, isOpen_univ, mem_univ _, ∅, finite_empty, {s}, finite_singleton s,
        fun p _ _ hp h ↦ hp h⟩
    · exact ⟨univ, isOpen_univ, mem_univ _, {c}, finite_singleton c, ∅, finite_empty,
        fun p _ hp _ h ↦ hp h.1⟩
  | univ => exact ⟨univ, isOpen_univ, mem_univ _, ∅, finite_empty, ∅, finite_empty,
      fun _ _ _ _ ↦ mem_univ _⟩
  | inter U V _ _ ihU ihV =>
    obtain ⟨W, hW, hxW, E, hE, T, hT, h⟩ := ihU hx.1
    obtain ⟨W', hW', hxW', E', hE', T', hT', h'⟩ := ihV hx.2
    exact ⟨W ∩ W', hW.inter hW', ⟨hxW, hxW'⟩, E ∪ E', hE.union hE', T ∪ T', hT.union hT',
      fun p hp hpE hpT ↦ ⟨h p hp.1 (fun h ↦ hpE (Or.inl h)) (fun h ↦ hpT (Or.inl h)),
        h' p hp.2 (fun h ↦ hpE (Or.inr h)) (fun h ↦ hpT (Or.inr h))⟩⟩
  | sUnion F _ ih =>
    obtain ⟨U, hUF, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨W, hW, hxW, E, hE, T, hT, h⟩ := ih U hUF hxU
    exact ⟨W, hW, hxW, E, hE, T, hT, fun p hp hpE hpT ↦ mem_sUnion.mpr ⟨U, hUF, h p hp hpE hpT⟩⟩

/-- The complement of a horizontal layer is dense. -/
theorem dense_compl_layer (s : S) :
    Dense {p : CoarseCantorSequenceProduct | (p : C × S).2 ≠ s} := by
  refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_
  obtain ⟨W, hW, hxW, E, hE, T, hT, h⟩ := exists_box hU hx
  obtain ⟨c, hcW, hcE⟩ := ((infinite_of_isOpen hW hxW).sdiff hE).nonempty
  obtain ⟨s', hs'⟩ := (hT.insert s).infinite_compl.nonempty
  have hs's : s' ≠ s := fun h ↦ hs' (Or.inl h)
  exact ⟨toSpace (c, s'), h (c, s') hcW hcE fun h ↦ hs' (Or.inr h), hs's⟩

/-- `CoarseCantorSequenceProduct` is not a Baire space. -/
theorem not_baireSpace : ¬BaireSpace CoarseCantorSequenceProduct := by
  intro _
  have hopen : ∀ s : S, IsOpen {p : CoarseCantorSequenceProduct | (p : C × S).2 ≠ s} := fun s ↦
    isOpen_generateFrom_of_mem (Or.inl (Or.inr ⟨s, rfl⟩))
  have hd := dense_iInter_of_isOpen hopen dense_compl_layer
  have hempty : (⋂ s : S, {p : CoarseCantorSequenceProduct | (p : C × S).2 ≠ s}) = ∅ :=
    eq_empty_of_forall_notMem fun p hp ↦ mem_iInter.mp hp (p : C × S).2 rfl
  rw [hempty] at hd
  have : Nonempty CoarseCantorSequenceProduct := ⟨toSpace (fun _ ↦ false, ⟨_, mem_insert _ _⟩)⟩
  exact not_nonempty_empty hd.nonempty

end CoarseCantorSequenceProduct

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.CompleteErdos
section _Consolidated_008

/-!
# The reciprocal-coordinate model of complete Erdős space

We take the closed subspace of real ℓ² whose coordinates are zero or reciprocals of
positive integers. `ErdosClosure` identifies it with the closure of the strictly
positive reciprocal-coordinate subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open scoped ENNReal

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace CompleteErdos

/-- The allowed coordinates, including their limit zero. -/
def coordinates : Set ℝ := insert 0 (range fun n : ℕ ↦ 1 / ((n : ℝ) + 1))

/-- The coordinate alphabet is compact. -/
theorem isCompact_coordinates : IsCompact coordinates :=
  tendsto_one_div_add_atTop_nhds_zero_nat.isCompact_insert_range

/-- The coordinate alphabet is countable. -/
theorem countable_coordinates : coordinates.Countable :=
  (countable_range _).insert _

/-- The ambient real Hilbert sequence space. -/
abbrev Ambient : Type := lp (fun _ : ℕ ↦ ℝ) (2 : ℝ≥0∞)

/-- The reciprocal-coordinate subset of the Hilbert sequence space. -/
def carrier : Set Ambient := {x | ∀ n, x n ∈ coordinates}

set_option backward.isDefEq.respectTransparency false in
/-- Coordinate restrictions define a closed subset in the norm topology. -/
theorem isClosed_carrier : IsClosed carrier := by
  simpa only [carrier, ofPred_forall, preimage, Function.comp_def] using
    isClosed_iInter fun n ↦ isCompact_coordinates.isClosed.preimage
      ((continuous_apply n).comp
      (lp.uniformContinuous_coe (E := fun _ : ℕ ↦ ℝ) (p := 2)).continuous)

end CompleteErdos

/-- The reciprocal-coordinate model of complete Erdős space. -/
def CompleteErdos := CompleteErdos.carrier

namespace CompleteErdos

noncomputable instance : MetricSpace CompleteErdos :=
  inferInstanceAs (MetricSpace carrier)

instance : CompleteSpace CompleteErdos :=
  isClosed_carrier.completeSpace_coe

/-- Zero belongs to the reciprocal-coordinate model. -/
def origin : CompleteErdos := ⟨0, fun _ ↦ Or.inl rfl⟩

instance : Nonempty CompleteErdos := ⟨origin⟩

/-- Evaluation on complete Erdős space is continuous for every coordinate. -/
theorem continuous_coordinate (n : ℕ) :
    Continuous (fun x : CompleteErdos ↦ (x.val : Ambient) n) :=
  ((continuous_apply n).comp
      (lp.uniformContinuous_coe (E := fun _ : ℕ ↦ ℝ) (p := 2)).continuous).comp
    continuous_subtypeVal

/-- Distinct points can be separated by their coordinates. -/
instance : TotallyDisconnectedSpace CompleteErdos := by
  rw [totallyDisconnectedSpace_iff]
  intro s _ hs x hx y hy
  apply Subtype.ext
  apply lp.ext
  funext n
  exact countable_coordinates.isTotallyDisconnected _
    (by rintro _ ⟨z, _, rfl⟩; exact z.property n)
    (hs.image _ (continuous_coordinate n).continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

/-- Points supported in the first `n` coordinates. -/
def finiteStage (n : ℕ) : Set CompleteErdos := {x | ∀ i, n ≤ i → x.val i = 0}

/-- Each finite-coordinate stage is countable. -/
theorem countable_finiteStage (n : ℕ) : (finiteStage n).Countable := by
  have : Countable coordinates := countable_coordinates.to_subtype
  let f : finiteStage n → (Fin n → coordinates) :=
    fun x i ↦ ⟨x.val.val i, x.val.property i⟩
  have hf : Function.Injective f := by
    intro x y h
    apply Subtype.ext
    apply Subtype.ext
    apply lp.ext
    funext i
    by_cases hi : i < n
    · exact congrArg Subtype.val (congrFun h ⟨i, hi⟩)
    · exact (x.property i (Nat.le_of_not_gt hi)).trans
        (y.property i (Nat.le_of_not_gt hi)).symm
  have : Countable (finiteStage n) := hf.countable
  exact to_countable _

/-- The truncation of a point to its first `n` coordinates. -/
def truncate (x : CompleteErdos) (n : ℕ) : CompleteErdos :=
  ⟨∑ i ∈ Finset.range n, lp.single 2 i (x.val i), by
    intro j
    simp only [lp.coeFn_sum, lp.coeFn_single, Finset.sum_apply,
      Finset.sum_pi_single, Finset.mem_range]
    split_ifs
    · exact x.property j
    · exact Or.inl rfl⟩

/-- Truncations have the prescribed finite support. -/
theorem truncate_mem_finiteStage (x : CompleteErdos) (n : ℕ) :
    truncate x n ∈ finiteStage n := by
  intro i hi
  change (∑ j ∈ Finset.range n, lp.single 2 j (x.val j) : Ambient) i = 0
  simp only [lp.coeFn_sum, lp.coeFn_single, Finset.sum_apply, Finset.sum_pi_single,
    Finset.mem_range, Nat.not_lt.mpr hi, ite_false]

/-- Finite truncations converge in the norm topology. -/
theorem tendsto_truncate (x : CompleteErdos) :
    Tendsto (truncate x) atTop (𝓝 x) := by
  apply tendsto_subtype_rng.mpr
  exact (lp.hasSum_single (by norm_num : (2 : ℝ≥0∞) ≠ ⊤) x.val).tendsto_sum_nat

/-- The union of the finite-coordinate stages is dense. -/
theorem dense_finiteStages : Dense (⋃ n, finiteStage n) := by
  intro x
  exact mem_closure_of_tendsto (tendsto_truncate x) (.of_forall fun n ↦
    mem_iUnion.mpr ⟨n, truncate_mem_finiteStage x n⟩)

instance : SeparableSpace CompleteErdos :=
  ⟨⟨_, countable_iUnion countable_finiteStage, dense_finiteStages⟩⟩

end CompleteErdos

end TopologyByExample

end
end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.CountableDeletionCantor
section _Consolidated_009

/-!
# A homogeneous totally separated space that is not completely regular

The space is the Cantor set `ℕ → Bool` with the topology whose basic open sets are the usual open
sets minus countable sets.

* The topology is finer than the usual one, so the space is totally separated.
* Translations `z ↦ z xor a` are homeomorphisms of the usual topology preserving countable sets,
  hence homeomorphisms of the new topology, and they act transitively.
* The countable set `D` of eventually-`false` sequences is closed. If `U ⊇ D` and `V ∋ 1` (the
  constant `true` sequence) were disjoint open sets, `V` would contain a cylinder around `1`
  minus a countable set, `U` a cylinder around a point of `D` in that cylinder minus a countable
  set, and the smaller of the two cylinders minus both countable sets is nonempty by a diagonal
  argument. So the space is not regular.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletionCantor

/-- A cylinder in `ℕ → Bool` minus a countable set is nonempty. -/
theorem exists_agree_notMem (d : ℕ → Bool) (N : ℕ) {K : Set (ℕ → Bool)} (hK : K.Countable) :
    ∃ z : ℕ → Bool, (∀ i < N, z i = d i) ∧ z ∉ K := by
  obtain ⟨k, hk⟩ := (hK.insert d).exists_eq_range (insert_nonempty _ _)
  refine ⟨fun i ↦ if i < N then d i else !(k (i - N) i), fun i hi ↦ by simp [hi], fun hz ↦ ?_⟩
  obtain ⟨j, hj⟩ : _ ∈ range k := hk ▸ mem_insert_of_mem _ hz
  have := congrFun hj (N + j)
  simp at this

/-- Every open set of `ℕ → Bool` contains a cylinder around each of its points. -/
theorem exists_cylinder {U : Set (ℕ → Bool)} (hU : IsOpen U) {x : ℕ → Bool} (hx : x ∈ U) :
    ∃ N, ∀ z : ℕ → Bool, (∀ i < N, z i = x i) → z ∈ U := by
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU x hx
  refine ⟨I.sup id + 1, fun z hz ↦ hsub fun a ha ↦ ?_⟩
  rw [hz a (Nat.lt_succ_of_le (Finset.le_sup (f := id) ha))]
  exact (hu a ha).2

/-- The Cantor set, to be given the countable-deletion topology. -/
def Space : Type := ℕ → Bool

/-- The identity map to the Cantor set. -/
def toC (x : Space) : ℕ → Bool := x

/-- The identity map from the Cantor set. -/
def ofC (x : ℕ → Bool) : Space := x

/-- Basic open sets: usual open sets minus countable sets. -/
def basis : Set (Set Space) :=
  {S | ∃ U : Set (ℕ → Bool), IsOpen U ∧ ∃ K : Set Space, K.Countable ∧ S = toC ⁻¹' U \ K}

/-- The countable-deletion topology. -/
instance : TopologicalSpace Space := generateFrom basis

/-- The basic sets form a basis of the topology. -/
theorem isTopologicalBasis : IsTopologicalBasis basis := by
  refine ⟨?_, ?_, rfl⟩
  · rintro _ ⟨U₁, hU₁, K₁, hK₁, rfl⟩ _ ⟨U₂, hU₂, K₂, hK₂, rfl⟩ x hx
    refine ⟨toC ⁻¹' (U₁ ∩ U₂) \ (K₁ ∪ K₂), ⟨_, hU₁.inter hU₂, _, hK₁.union hK₂, rfl⟩, ?_, ?_⟩
    · exact ⟨⟨hx.1.1, hx.2.1⟩, fun h ↦ h.elim hx.1.2 hx.2.2⟩
    · rintro y ⟨⟨h1, h2⟩, h3⟩
      exact ⟨⟨h1, fun h ↦ h3 (Or.inl h)⟩, ⟨h2, fun h ↦ h3 (Or.inr h)⟩⟩
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.2 ⟨univ, ⟨univ, isOpen_univ, ∅,
      countable_empty, by simp⟩, mem_univ x⟩

/-- An open set of the Cantor topology minus a countable set is open. -/
theorem isOpen_basic {U : Set (ℕ → Bool)} (hU : IsOpen U) {K : Set Space} (hK : K.Countable) :
    IsOpen (toC ⁻¹' U \ K) :=
  GenerateOpen.basic _ ⟨U, hU, K, hK, rfl⟩

/-- The topology is finer than the Cantor topology. -/
theorem continuous_toC : Continuous toC :=
  continuous_def.2 fun U hU ↦ by simpa using isOpen_basic hU countable_empty

/-- Every neighbourhood of `x` contains a cylinder around `x` minus a countable set. -/
theorem exists_nhd {V : Set Space} (hV : IsOpen V) {x : Space} (hx : x ∈ V) :
    ∃ N, ∃ K : Set Space, K.Countable ∧
      ∀ z : Space, (∀ i < N, toC z i = toC x i) → z ∉ K → z ∈ V := by
  obtain ⟨_, ⟨U, hU, K, hK, rfl⟩, hxt, hsub⟩ := isTopologicalBasis.mem_nhds_iff.1 (hV.mem_nhds hx)
  obtain ⟨N, hN⟩ := exists_cylinder hU hxt.1
  exact ⟨N, K, hK, fun z hz hzK ↦ hsub ⟨hN _ hz, hzK⟩⟩

/-- The space is totally separated. -/
theorem totallySeparatedSpace : TotallySeparatedSpace Space := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨n, hn⟩ : ∃ n, toC x n ≠ toC y n := by
    by_contra h
    push Not at h
    exact hxy (funext h)
  refine ⟨toC ⁻¹' {z | z n = toC x n}, ?_, rfl, hn.symm⟩
  exact (isClopen_discrete {b : Bool | b = toC x n}).preimage
    ((continuous_apply n).comp continuous_toC)

/-- Translation by `a`. -/
def translate (a : ℕ → Bool) (z : Space) : Space := ofC fun n ↦ xor (toC z n) (a n)

/-- Translating twice by the same sequence is the identity. -/
theorem translate_translate (a : ℕ → Bool) (z : Space) : translate a (translate a z) = z := by
  funext n
  simp [translate, toC, ofC]

/-- Translations are continuous. -/
theorem continuous_translate (a : ℕ → Bool) : Continuous (translate a) := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ ⟨U, hU, K, hK, rfl⟩
  let g : (ℕ → Bool) → (ℕ → Bool) := fun z n ↦ xor (z n) (a n)
  have hg : Continuous g := continuous_pi fun n ↦
    (continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (a n))).comp (continuous_apply n)
  have hinj : Function.Injective (translate a) := fun z w h ↦ by
    rw [← translate_translate a z, h, translate_translate]
  have : translate a ⁻¹' (toC ⁻¹' U \ K) = toC ⁻¹' (g ⁻¹' U) \ translate a ⁻¹' K := rfl
  rw [this]
  exact isOpen_basic (hU.preimage hg) (hK.preimage hinj)

/-- Translation as a homeomorphism. -/
def translateHomeomorph (a : ℕ → Bool) : Space ≃ₜ Space where
  toFun := translate a
  invFun := translate a
  left_inv := translate_translate a
  right_inv := translate_translate a
  continuous_toFun := continuous_translate a
  continuous_invFun := continuous_translate a

/-- The space is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace Space := by
  refine ⟨fun x y ↦ ⟨translateHomeomorph fun n ↦ xor (toC x n) (toC y n), ?_⟩⟩
  funext n
  simp [translateHomeomorph, translate, toC, ofC]

/-- The space is not regular. -/
theorem not_regularSpace : ¬ RegularSpace Space := by
  intro hreg
  let D : Set Space := range fun l : List Bool ↦ ofC fun i ↦ l.getD i false
  let x₀ : Space := ofC fun _ ↦ true
  have hDc : D.Countable := countable_range _
  have hx₀ : x₀ ∉ D := by
    rintro ⟨l, hl⟩
    have := congrFun hl l.length
    simp [x₀, ofC] at this
  have hD : IsClosed D := by
    have h := isOpen_basic isOpen_univ hDc
    rw [preimage_univ, ← compl_eq_univ_sdiff] at h
    exact isOpen_compl_iff.1 h
  obtain ⟨U, ⟨hU, hDU⟩, V, ⟨hx₀V, hV⟩, hUV⟩ :=
    ((hasBasis_nhdsSet D).disjoint_iff (nhds_basis_opens x₀)).1 (hreg.regular hD hx₀)
  obtain ⟨N, K, hK, hNV⟩ := exists_nhd hV hx₀V
  let d : Space := ofC fun i ↦ (List.replicate N true).getD i false
  have hdD : d ∈ D := ⟨_, rfl⟩
  obtain ⟨M, K', hK', hMU⟩ := exists_nhd hU (hDU hdD)
  obtain ⟨z, hz, hzK⟩ := exists_agree_notMem (toC d) (max N M)
    ((hK.union hK').image toC)
  have hzV : ofC z ∈ V := by
    refine hNV _ (fun i hi ↦ ?_) fun h ↦ hzK ⟨ofC z, Or.inl h, rfl⟩
    rw [show toC (ofC z) i = z i from rfl, hz i (lt_max_of_lt_left hi)]
    simp [d, x₀, toC, ofC, hi]
  have hzU : ofC z ∈ U := by
    refine hMU _ (fun i hi ↦ ?_) fun h ↦ hzK ⟨ofC z, Or.inr h, rfl⟩
    exact hz i (lt_max_of_lt_right hi)
  exact Set.disjoint_left.1 hUV hzU hzV

end TopologyByExample.CountableDeletionCantor

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.CountablyClosedCantor
section _Consolidated_010

/-!
# The Cantor space with all countable sets made closed

On `ℕ → Bool` take the topology generated by the open sets of the product topology and the
complements of countable sets: a set `W` is open when each of its points has a product-open
neighbourhood `U` and a countable set `K` not containing the point with `U \ K ⊆ W`.

* Coordinatewise addition of a fixed sequence (mod 2) is a product homeomorphism preserving
  countable sets, so the space is homogeneous. Product clopen sets stay clopen, so it is totally
  separated.
* Nonempty product-open sets are uncountable, so `U \ K` is product-dense in `U`. Hence the
  closure of a new open set `R` contains its product closure, and a regular open set `R` of the
  new topology is product-open: around each of its points it contains a set `U \ K`, hence `U`.
* The complement of a countable product-dense set is open in the new topology but contains no
  nonempty product-open set, so it contains no regular open neighbourhood of its points: the space
  is not semiregular.

The declarations are in the namespace `TopologyByExample.CountablyClosedCantor`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountablyClosedCantor

/-- The set `ℕ → Bool`, to be given a finer topology. -/
def CR : Type := ℕ → Bool

/-- The identity from the Cantor space. -/
def ofC : (ℕ → Bool) → CR := id

/-- The identity to the Cantor space. -/
def toC : CR → (ℕ → Bool) := id

instance : TopologicalSpace CR where
  IsOpen W := ∀ x ∈ W, ∃ U : Set (ℕ → Bool), IsOpen U ∧ toC x ∈ U ∧
    ∃ K : Set (ℕ → Bool), K.Countable ∧ toC x ∉ K ∧ ∀ y ∈ U \ K, ofC y ∈ W
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, ∅, countable_empty, id, fun _ _ ↦ trivial⟩
  isOpen_inter W W' hW hW' x hx := by
    obtain ⟨U, hU, hxU, K, hK, hxK, hUW⟩ := hW x hx.1
    obtain ⟨U', hU', hxU', K', hK', hxK', hUW'⟩ := hW' x hx.2
    refine ⟨U ∩ U', hU.inter hU', ⟨hxU, hxU'⟩, K ∪ K', hK.union hK',
      fun h ↦ h.elim hxK hxK', fun y hy ↦ ⟨hUW y ⟨hy.1.1, fun h ↦ hy.2 (Or.inl h)⟩,
        hUW' y ⟨hy.1.2, fun h ↦ hy.2 (Or.inr h)⟩⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨W, hW, hxW⟩ := mem_sUnion.1 hx
    obtain ⟨U, hU, hxU, K, hK, hxK, hUW⟩ := hS W hW x hxW
    exact ⟨U, hU, hxU, K, hK, hxK, fun y hy ↦ mem_sUnion.2 ⟨W, hW, hUW y hy⟩⟩

theorem isOpen_preimage_toC {U : Set (ℕ → Bool)} (hU : IsOpen U) : IsOpen (toC ⁻¹' U) :=
  fun _ hx ↦ ⟨U, hU, hx, ∅, countable_empty, id, fun _ hy ↦ hy.1⟩

theorem continuous_toC : Continuous toC := continuous_def.2 fun _ hU ↦ isOpen_preimage_toC hU

theorem isOpen_compl_countable {K : Set (ℕ → Bool)} (hK : K.Countable) :
    IsOpen (toC ⁻¹' Kᶜ) :=
  fun _ hx ↦ ⟨univ, isOpen_univ, trivial, K, hK, hx, fun _ hy ↦ hy.2⟩

/-- The Cantor space is uncountable. -/
theorem not_countable_cantor : ¬Countable (ℕ → Bool) := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨m, hm⟩ := hf fun n ↦ !f n n
  have := congrFun hm m
  cases h' : f m m <;> simp [h'] at this

/-- Nonempty open sets of the Cantor space are uncountable. -/
theorem not_countable_of_isOpen {U : Set (ℕ → Bool)} (hU : IsOpen U) (hne : U.Nonempty) :
    ¬U.Countable := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.1 hU x hx
  set n := I.sup id + 1
  let g : (ℕ → Bool) → (ℕ → Bool) := fun w i ↦ if i < n then x i else w (i - n)
  have hg : Function.Injective g := by
    intro w w' h
    funext j
    have := congrFun h (j + n)
    simpa [g] using this
  intro hc
  refine not_countable_cantor ?_
  have hr : (range g).Countable := hc.mono fun _ ⟨w, hw⟩ ↦ hw ▸ hIU fun a ha ↦ by
    have han : a < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) (Finset.mem_coe.1 ha))
    simp only [g, han, ite_true]
    exact (hu a ha).2
  have := hr.to_subtype
  exact Function.Injective.countable (f := fun w ↦ (⟨g w, w, rfl⟩ : range g))
    fun w w' h ↦ hg (congrArg Subtype.val h)

/-- Removing a countable set from an open set of the Cantor space keeps it dense in it. -/
theorem subset_closure_diff {U K : Set (ℕ → Bool)} (hU : IsOpen U) (hK : K.Countable) :
    U ⊆ closure (U \ K) := by
  intro x hx
  rw [mem_closure_iff]
  intro V hV hxV
  by_contra h
  refine not_countable_of_isOpen (hV.inter hU) ⟨x, hxV, hx⟩ (hK.mono fun y hy ↦ ?_)
  by_contra hyK
  exact h ⟨y, hy.1, hy.2, hyK⟩

/-- The new closure of a new open set contains its product closure. -/
theorem mem_closure_of_isOpen {R : Set CR} (hR : IsOpen R) {z : CR}
    (hz : toC z ∈ closure (ofC ⁻¹' R)) : z ∈ closure R := by
  rw [mem_closure_iff]
  intro W hW hzW
  obtain ⟨U, hU, hzU, K, hK, hzK, hUW⟩ := hW z hzW
  obtain ⟨r, hrU, hrR⟩ := mem_closure_iff.1 hz U hU hzU
  obtain ⟨U', hU', hrU', K', hK', -, hUR⟩ := hR (ofC r) hrR
  have hnc := not_countable_of_isOpen (hU.inter hU') ⟨r, hrU, hrU'⟩
  obtain ⟨y, hy, hyK⟩ : ∃ y ∈ U ∩ U', y ∉ K ∪ K' := by
    by_contra! h
    exact hnc ((hK.union hK').mono h)
  exact ⟨ofC y, hUW y ⟨hy.1, fun h ↦ hyK (Or.inl h)⟩, hUR y ⟨hy.2, fun h ↦ hyK (Or.inr h)⟩⟩

/-- Regular open sets of the new topology are open in the product topology. -/
theorem isOpen_of_isRegularOpen {R : Set CR} (hR : interior (closure R) = R) :
    IsOpen (ofC ⁻¹' R) := by
  have hRo : IsOpen R := hR ▸ isOpen_interior
  set V := interior (closure (ofC ⁻¹' R))
  have hVR : V ⊆ ofC ⁻¹' R := by
    have hsub : toC ⁻¹' V ⊆ R := by
      rw [← hR]
      refine interior_maximal (fun z hz ↦ mem_closure_of_isOpen hRo (interior_subset hz))
        (isOpen_preimage_toC isOpen_interior)
    exact fun u hu ↦ hsub hu
  refine isOpen_iff_forall_mem_open.2 fun x hx ↦ ?_
  have hx' : ofC x ∈ interior (closure R) := by rw [hR]; exact hx
  obtain ⟨W, hWR, hW, hxW⟩ := mem_interior.1 hx'
  obtain ⟨U, hU, hxU, K, hK, -, hUW⟩ := hW (ofC x) hxW
  have hfine : ofC ⁻¹' closure R ⊆ closure (ofC ⁻¹' R) :=
    continuous_toC.closure_preimage_subset (ofC ⁻¹' R)
  have hUV : U ⊆ V := by
    refine interior_maximal ?_ hU
    refine (subset_closure_diff hU hK).trans ?_
    rw [← closure_closure (s := ofC ⁻¹' R)]
    exact closure_mono fun y hy ↦ hfine (hWR (hUW y hy))
  exact ⟨U, hUV.trans hVR, hU, hxU⟩

theorem not_semiregularSpace : ¬SemiregularSpace CR := by
  intro hS
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (ℕ → Bool)
  obtain ⟨x, hx⟩ : ∃ x, x ∉ D := by
    by_contra! h
    exact not_countable_cantor (countable_univ_iff.1 (hDc.mono fun y _ ↦ h y))
  obtain ⟨R, hR, hxR, hRW⟩ := hS.isTopologicalBasis.exists_subset_of_mem_open
    (a := ofC x) hx (isOpen_compl_countable hDc)
  obtain ⟨d, hdR, hdD⟩ := hDd.inter_open_nonempty _ (isOpen_of_isRegularOpen hR) ⟨x, hxR⟩
  exact hRW hdR hdD

/-- A product homeomorphism of the Cantor space that is injective is continuous for the new
topology. -/
theorem continuous_lift {t : (ℕ → Bool) → (ℕ → Bool)} (ht : Continuous t)
    (hi : Function.Injective t) : Continuous (ofC ∘ t ∘ toC) := by
  refine continuous_def.2 fun W hW x hx ↦ ?_
  obtain ⟨U, hU, hxU, K, hK, hxK, hUW⟩ := hW _ hx
  exact ⟨t ⁻¹' U, hU.preimage ht, hxU, t ⁻¹' K, hK.preimage hi, hxK,
    fun y hy ↦ hUW (t y) ⟨hy.1, hy.2⟩⟩

/-- Adding `c` coordinatewise. -/
def addC (c : ℕ → Bool) (y : ℕ → Bool) : ℕ → Bool := fun i ↦ xor (y i) (c i)

theorem addC_addC (c y : ℕ → Bool) : addC c (addC c y) = y := by
  funext i
  simp [addC]

theorem continuous_addC (c : ℕ → Bool) : Continuous (addC c) :=
  continuous_pi fun i ↦ (continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (c i))).comp
    (continuous_apply i)

/-- The homeomorphism of the new space given by adding `c`. -/
def addHomeomorph (c : ℕ → Bool) : CR ≃ₜ CR where
  toFun := ofC ∘ addC c ∘ toC
  invFun := ofC ∘ addC c ∘ toC
  left_inv y := addC_addC c y
  right_inv y := addC_addC c y
  continuous_toFun := continuous_lift (continuous_addC c)
    (Function.LeftInverse.injective (addC_addC c))
  continuous_invFun := continuous_lift (continuous_addC c)
    (Function.LeftInverse.injective (addC_addC c))

instance : HomogeneousSpace CR := by
  refine ⟨fun a b ↦ ⟨addHomeomorph fun i ↦ xor (toC a i) (toC b i), ?_⟩⟩
  change addC _ (toC a) = toC b
  funext i
  change xor (toC a i) (xor (toC a i) (toC b i)) = toC b i
  cases toC a i <;> cases toC b i <;> rfl

theorem isClopen_coord (i : ℕ) (b : Bool) : IsClopen {z : ℕ → Bool | z i = b} :=
  (isClopen_discrete ({b} : Set Bool)).preimage (continuous_apply i)

instance : TotallySeparatedSpace CR := by
  rw [totallySeparatedSpace_iff_exists_isClopen]
  intro x y hxy
  obtain ⟨i, hi⟩ : ∃ i, toC x i ≠ toC y i := by
    by_contra! h
    exact hxy (funext h)
  refine ⟨toC ⁻¹' {z | z i = toC x i}, ⟨?_, ?_⟩, rfl, hi.symm⟩
  · rw [← isOpen_compl_iff, ← preimage_compl]
    exact isOpen_preimage_toC (isClopen_coord i (toC x i)).isClosed.isOpen_compl
  · exact isOpen_preimage_toC (isClopen_coord i (toC x i)).isOpen

end TopologyByExample.CountablyClosedCantor

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.ErdosClosure
section _Consolidated_011

/-!
# The original closure definition of complete Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- The positive reciprocal-coordinate subspace in the original construction. -/
def positiveCarrier : Set Ambient :=
  {x | ∀ i, ∃ n : ℕ, x i = 1 / ((n : ℝ) + 1)}

/-- Positive reciprocal sequences satisfy the closed coordinate restriction. -/
theorem positiveCarrier_subset : positiveCarrier ⊆ carrier := by
  intro x hx i
  obtain ⟨n, hn⟩ := hx i
  exact Or.inr ⟨n, hn.symm⟩

/-- A fixed square-summable sequence of positive reciprocals. -/
def geometric : Ambient := ⟨fun i ↦ (1 / 2 : ℝ) ^ i, by
  have h : Memℓp (fun i : ℕ ↦ (1 / 2 : ℝ) ^ i) 1 := by
    apply memℓp_gen
    simpa using summable_geometric_of_norm_lt_one (by norm_num : ‖(1 / 2 : ℝ)‖ < 1)
  exact h.of_exponent_ge (by norm_num)⟩

/-- Dividing the geometric sequence by a positive integer preserves positive reciprocals. -/
theorem scaled_geometric_mem (k : ℕ) :
    (1 / ((k : ℝ) + 1)) • geometric ∈ positiveCarrier := by
  intro i
  let m : ℕ := (k + 1) * 2 ^ i
  have hm : 0 < m := by dsimp [m]; positivity
  refine ⟨m - 1, ?_⟩
  have he : ((m - 1 : ℕ) : ℝ) + 1 = (k + 1 : ℝ) * 2 ^ i := by
    simp [Nat.cast_sub hm, m]
  simp [geometric, lp.coeFn_smul, he, one_div, inv_pow, mul_comm]

/-- Fill only the zero coordinates with a small positive geometric sequence. -/
def positiveApproximation (x : CompleteErdos) (k : ℕ) : Ambient :=
  x.val + ⟨fun i ↦ if x.val i = 0 then ((1 / ((k : ℝ) + 1)) • geometric) i else 0,
    (lp.memℓp ((1 / ((k : ℝ) + 1)) • geometric)).mono' fun i ↦ by
      split_ifs
      · exact le_rfl
      · exact by simpa only [norm_zero] using norm_nonneg _⟩

/-- Every approximation has strictly positive reciprocal coordinates. -/
theorem positiveApproximation_mem (x : CompleteErdos) (k : ℕ) :
    positiveApproximation x k ∈ positiveCarrier := by
  intro i
  change ∃ n : ℕ, x.val i + (if x.val i = 0 then
    ((1 / ((k : ℝ) + 1)) • geometric) i else 0) = 1 / ((n : ℝ) + 1)
  by_cases hi : x.val i = 0
  · simpa only [hi, ite_true, zero_add] using scaled_geometric_mem k i
  · obtain h | ⟨n, hn⟩ := x.property i
    · exact (hi h).elim
    · exact ⟨n, by simpa only [ite_eq_right hi, add_zero] using hn.symm⟩

/-- The modification has norm bounded by that of the scaled geometric sequence. -/
theorem norm_positiveApproximation_sub_le (x : CompleteErdos) (k : ℕ) :
    ‖positiveApproximation x k - x.val‖ ≤ ‖(1 / ((k : ℝ) + 1)) • geometric‖ := by
  apply lp.norm_mono (by norm_num)
  intro i
  by_cases hi : x.val i = 0
  · simp [positiveApproximation, hi]
  · simp only [positiveApproximation, lp.coeFn_add, lp.coeFn_sub, Pi.add_apply,
      Pi.sub_apply, ite_eq_right hi, add_zero, sub_self, norm_zero]
    exact norm_nonneg _

/-- The strictly positive approximations converge to the original point in norm. -/
theorem tendsto_positiveApproximation (x : CompleteErdos) :
    Tendsto (positiveApproximation x) atTop (𝓝 x.val) := by
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  apply squeeze_zero (fun k ↦ norm_nonneg _) (norm_positiveApproximation_sub_le x)
  have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).smul_const geometric
  simpa using h.norm

/-- The coordinate-restricted model is exactly the closure in Erdős's definition. -/
theorem closure_positiveCarrier : closure positiveCarrier = carrier := by
  apply Subset.antisymm
  · exact closure_minimal positiveCarrier_subset isClosed_carrier
  · intro x hx
    exact mem_closure_of_tendsto (tendsto_positiveApproximation ⟨x, hx⟩)
      (.of_forall fun k ↦ positiveApproximation_mem ⟨x, hx⟩ k)

/-- Positive reciprocal sequences are dense also in the relative topology. -/
theorem dense_positiveCarrier : Dense {x : CompleteErdos | x.val ∈ positiveCarrier} := by
  intro x
  let u : ℕ → CompleteErdos := fun k ↦
    ⟨positiveApproximation x k, positiveCarrier_subset (positiveApproximation_mem x k)⟩
  have hu : Tendsto u atTop (𝓝 x) := tendsto_subtype_rng.mpr (tendsto_positiveApproximation x)
  exact mem_closure_of_tendsto hu (.of_forall fun k ↦ positiveApproximation_mem x k)

/-- No singleton is open: an isolated point would be both finitely supported and positive. -/
theorem not_isOpen_singleton (x : CompleteErdos) : ¬IsOpen ({x} : Set CompleteErdos) := by
  intro hx
  have hp := dense_positiveCarrier.mem_of_isOpen_singleton hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp (dense_finiteStages.mem_of_isOpen_singleton hx)
  obtain ⟨m, hm⟩ := hp n
  have hz := hn n le_rfl
  have hpos : 0 < 1 / ((m : ℝ) + 1) := by positivity
  rw [hz] at hm
  exact (ne_of_gt hpos) hm.symm

instance : PerfectSpace CompleteErdos := by
  rw [perfectSpace_iff_forall_not_isolated]
  intro x
  exact ⟨fun h ↦ not_isOpen_singleton x ((isOpen_singleton_iff_punctured_nhds x).mpr h)⟩

end TopologyByExample.CompleteErdos

end
end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.ErdosMonotone
section _Consolidated_012

/-!
# Monotone convergence in the real Hilbert sequence space

This supplies the convergence step in the boundary argument for Erdős space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- Squared norms of real ℓ² sequences are sums of coordinate squares. -/
theorem norm_sq_eq_tsum (x : Ambient) : ‖x‖ ^ 2 = ∑' i, ‖x i‖ ^ 2 := by
  simpa using lp.norm_rpow_eq_tsum (by norm_num : 0 < (2 : ℝ≥0∞).toReal) x

/-- Pointwise convergence dominated by a nonnegative ℓ² limit is norm convergence. -/
theorem tendsto_of_nonneg_le_limit (u : ℕ → Ambient) (x : Ambient)
    (h₀ : ∀ n i, 0 ≤ u n i) (hle : ∀ n i, u n i ≤ x i)
    (hlim : ∀ i, Tendsto (fun n ↦ u n i) atTop (𝓝 (x i))) :
    Tendsto u atTop (𝓝 x) := by
  have hsum : Summable (fun i ↦ ‖x i‖ ^ 2) := by
    simpa using (lp.memℓp x).summable (by norm_num : 0 < (2 : ℝ≥0∞).toReal)
  have hs : Tendsto (fun n ↦ ∑' i, ‖u n i - x i‖ ^ 2) atTop (𝓝 0) := by
    simpa using tendsto_tsum_of_dominated_convergence hsum
      (g := fun _ ↦ (0 : ℝ))
      (fun i ↦ by simpa using ((hlim i).sub_const (x i)).norm.pow 2)
      (.of_forall fun n i ↦ by
        have hx : 0 ≤ x i := (h₀ n i).trans (hle n i)
        simp only [Real.norm_eq_abs, abs_pow, sq_abs]
        nlinarith [h₀ n i, hle n i])
  have hn : Tendsto (fun n ↦ ‖u n - x‖ ^ 2) atTop (𝓝 0) := by
    simpa only [norm_sq_eq_tsum, lp.coeFn_sub, Pi.sub_apply] using hs
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  simpa only [Real.sqrt_sq_eq_abs, abs_norm, Real.sqrt_zero] using hn.sqrt

/-- Nonnegative, coordinatewise increasing, norm-bounded sequences converge in ℓ². -/
theorem exists_limit_of_monotone_bounded (u : ℕ → Ambient)
    (h₀ : ∀ n i, 0 ≤ u n i) (hmono : ∀ i, Monotone (fun n ↦ u n i))
    (C : ℝ) (hC : ∀ n, ‖u n‖ ≤ C) :
    ∃ x : Ambient, Tendsto u atTop (𝓝 x) ∧ ‖x‖ ≤ C ∧
      (∀ i, 0 ≤ x i) ∧ (∀ n i, u n i ≤ x i) := by
  have hb : ∀ i, BddAbove (range (fun n ↦ u n i)) := by
    intro i
    refine ⟨C, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact (le_abs_self _).trans ((lp.norm_apply_le_norm (by norm_num) (u n) i).trans (hC n))
  let f : ℕ → ℝ := fun i ↦ ⨆ n, u n i
  have hf : ∀ i, Tendsto (fun n ↦ u n i) atTop (𝓝 (f i)) :=
    fun i ↦ tendsto_atTop_ciSup (hmono i) (hb i)
  have hb' : Bornology.IsBounded (range u) :=
    isBounded_iff_forall_norm_le.mpr ⟨C, by rintro _ ⟨n, rfl⟩; exact hC n⟩
  let x : Ambient := ⟨f, lp.memℓp_of_tendsto hb' (tendsto_pi_nhds.mpr hf)⟩
  have hle : ∀ n i, u n i ≤ x i := fun n i ↦ (hmono i).ge_of_tendsto (hf i) n
  refine ⟨x, tendsto_of_nonneg_le_limit u x h₀ hle hf, ?_, ?_, hle⟩
  · exact lp.norm_le_of_tendsto (.of_forall hC) (tendsto_pi_nhds.mpr hf)
  · intro i
    exact (h₀ 0 i).trans (hle 0 i)

/-- Coordinates of an ℓ² sequence tend to zero. -/
theorem tendsto_coordinate_zero (x : Ambient) : Tendsto x atTop (𝓝 0) := by
  have hs : Summable (fun i ↦ ‖x i‖ ^ 2) := by
    simpa using (lp.memℓp x).summable (by norm_num : 0 < (2 : ℝ≥0∞).toReal)
  have h := hs.tendsto_atTop_zero.sqrt
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  simpa only [Real.sqrt_sq_eq_abs, abs_norm, Real.sqrt_zero] using h

/-- Changing one coordinate by an amount tending to zero is a vanishing norm perturbation. -/
theorem tendsto_single_zero (a : ℕ → ℝ) (ha : Tendsto a atTop (𝓝 0)) :
    Tendsto (fun n ↦ lp.single (E := fun _ : ℕ ↦ ℝ) 2 n (a n)) atTop (𝓝 (0 : Ambient)) := by
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  simpa only [lp.norm_single (by norm_num : (0 : ℝ≥0∞) < 2), norm_zero] using ha.norm

end TopologyByExample.CompleteErdos

end
end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.ErdosBoundaryStep
section _Consolidated_013

/-!
# The coordinate step in the Erdős boundary construction

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- Replace a zero coordinate with a positive reciprocal. -/
def insertReciprocal (x : CompleteErdos) (i : ℕ) (hi : x.val i = 0)
    (n : ℕ) : CompleteErdos :=
  ⟨x.val + lp.single 2 i (1 / ((n : ℝ) + 1)), by
    intro j
    by_cases hj : i = j
    · subst j
      simpa only [lp.coeFn_add, Pi.add_apply, lp.single_apply, Pi.single_eq_same, hi, zero_add]
        using (show (1 / ((n : ℝ) + 1)) ∈ coordinates from Or.inr ⟨n, rfl⟩)
    · simpa only [lp.coeFn_add, Pi.add_apply, lp.single_apply, Pi.single_eq_of_ne (Ne.symm hj),
        add_zero] using x.property j⟩

/-- The inserted coordinate has its prescribed value. -/
theorem insertReciprocal_at (x : CompleteErdos) (i : ℕ) (hi : x.val i = 0) (n : ℕ) :
    (insertReciprocal x i hi n).val i = 1 / ((n : ℝ) + 1) := by
  simp [insertReciprocal, hi]

/-- All other coordinates are unchanged. -/
theorem insertReciprocal_away (x : CompleteErdos) (i : ℕ) (hi : x.val i = 0)
    (n j : ℕ) (hj : j ≠ i) : (insertReciprocal x i hi n).val j = x.val j := by
  simp [insertReciprocal, lp.single_apply, Ne.symm hj]

/-- Small reciprocal insertions converge to the original point in norm. -/
theorem tendsto_insertReciprocal (x : CompleteErdos) (i : ℕ) (hi : x.val i = 0) :
    Tendsto (insertReciprocal x i hi) atTop (𝓝 x) := by
  apply tendsto_subtype_rng.mpr
  have h := (lp.isometry_single (E := fun _ : ℕ ↦ ℝ) (p := 2) i).continuous
    |>.continuousAt.tendsto.comp (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  simpa [insertReciprocal] using tendsto_const_nhds.add h

/-- An open neighbourhood admits some reciprocal insertion at a zero coordinate. -/
theorem exists_insertReciprocal_mem {U : Set CompleteErdos} (hU : IsOpen U)
    (x : CompleteErdos) (hx : x ∈ U) (i : ℕ) (hi : x.val i = 0) :
    ∃ n, insertReciprocal x i hi n ∈ U :=
  ((tendsto_insertReciprocal x i hi).eventually (hU.mem_nhds hx)).exists

/-- Inside the unit ball, the least successful denominator is not the denominator one. -/
theorem exists_boundary_step {U : Set CompleteErdos} (hU : IsOpen U)
    (hbound : ∀ y ∈ U, ‖y.val‖ < 1) (x : CompleteErdos) (hx : x ∈ U)
    (i : ℕ) (hi : x.val i = 0) :
    ∃ n : ℕ, 0 < n ∧ insertReciprocal x i hi n ∈ U ∧
      insertReciprocal x i hi (n - 1) ∉ U := by
  classical
  have hex := exists_insertReciprocal_mem hU x hx i hi
  let n := Nat.find hex
  have hn : insertReciprocal x i hi n ∈ U := Nat.find_spec hex
  have hpos : 0 < n := by
    by_contra h
    have hn0 : n = 0 := Nat.eq_zero_of_not_pos h
    have hnorm := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0)
      (insertReciprocal x i hi n).val i
    rw [insertReciprocal_at, hn0] at hnorm
    norm_num at hnorm
    exact (not_lt_of_ge hnorm) (hbound _ (hn0 ▸ hn))
  exact ⟨n, hpos, hn, Nat.find_min hex (Nat.sub_lt hpos (by decide))⟩

end TopologyByExample.CompleteErdos

end
end

end _Consolidated_013

-- Source: TopologyByExample.Spaces.ErdosBoundary
section _Consolidated_014

/-!
# The recursive boundary construction for complete Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- A point inside the neighbourhood with its tail still zero. -/
def BoundaryState (U : Set CompleteErdos) (n : ℕ) := {x : CompleteErdos //
  x ∈ U ∧ x ∈ finiteStage n}

/-- The reciprocal index selected at a state. -/
def boundaryIndex {U : Set CompleteErdos} (hU : IsOpen U)
    (hb : ∀ x ∈ U, ‖x.val‖ < 1) (n : ℕ) (s : BoundaryState U n) : ℕ :=
  Classical.choose (exists_boundary_step hU hb s.val s.property.1 n (s.property.2 n le_rfl))

/-- The chosen reciprocal lies inside; its predecessor lies outside. -/
theorem boundaryIndex_spec {U : Set CompleteErdos} (hU : IsOpen U)
    (hb : ∀ x ∈ U, ‖x.val‖ < 1) (n : ℕ) (s : BoundaryState U n) :
    0 < boundaryIndex hU hb n s ∧
    insertReciprocal s.val n (s.property.2 n le_rfl) (boundaryIndex hU hb n s) ∈ U ∧
    insertReciprocal s.val n (s.property.2 n le_rfl) (boundaryIndex hU hb n s - 1) ∉ U :=
  Classical.choose_spec (exists_boundary_step hU hb s.val s.property.1 n
    (s.property.2 n le_rfl))

/-- Advance by filling the next zero coordinate. -/
def boundaryNext {U : Set CompleteErdos} (hU : IsOpen U)
    (hb : ∀ x ∈ U, ‖x.val‖ < 1) (n : ℕ) (s : BoundaryState U n) :
    BoundaryState U (n + 1) :=
  ⟨insertReciprocal s.val n (s.property.2 n le_rfl) (boundaryIndex hU hb n s),
    (boundaryIndex_spec hU hb n s).2.1, by
      intro i hi
      rw [insertReciprocal_away _ _ _ _ _ (by omega)]
      exact s.property.2 i (by omega)⟩

/-- The increasing sequence obtained by successive coordinate choices. -/
def boundaryStates {U : Set CompleteErdos} (hU : IsOpen U)
    (hb : ∀ x ∈ U, ‖x.val‖ < 1) (hzero : origin ∈ U) : ∀ n, BoundaryState U n
  | 0 => ⟨origin, hzero, fun _ _ ↦ rfl⟩
  | n + 1 => boundaryNext hU hb n (boundaryStates hU hb hzero n)

/-- Every coordinate in the model is nonnegative. -/
theorem coordinate_nonneg (x : CompleteErdos) (i : ℕ) : 0 ≤ x.val i := by
  obtain h | ⟨n, hn⟩ := x.property i
  · exact h ▸ le_rfl
  · rw [← hn]; positivity

/-- The recursive sequence increases coordinatewise. -/
theorem boundaryStates_monotone {U : Set CompleteErdos} (hU : IsOpen U)
    (hb : ∀ x ∈ U, ‖x.val‖ < 1) (hzero : origin ∈ U) (i : ℕ) :
    Monotone (fun n ↦ (boundaryStates hU hb hzero n).val.val i) := by
  apply monotone_nat_of_le_succ
  intro n
  change (boundaryStates hU hb hzero n).val.val i ≤
    (insertReciprocal (boundaryStates hU hb hzero n).val n
      ((boundaryStates hU hb hzero n).property.2 n le_rfl)
      (boundaryIndex hU hb n (boundaryStates hU hb hzero n))).val i
  by_cases hi : i = n
  · subst i
    rw [insertReciprocal_at, (boundaryStates hU hb hzero n).property.2 n le_rfl]
    positivity
  · rw [insertReciprocal_away _ _ _ _ _ hi]

/-- The recursive sequence converges in the norm topology. -/
theorem boundaryStates_converge {U : Set CompleteErdos} (hU : IsOpen U)
    (hb : ∀ x ∈ U, ‖x.val‖ < 1) (hzero : origin ∈ U) :
    ∃ x : CompleteErdos,
      Tendsto (fun n ↦ (boundaryStates hU hb hzero n).val) atTop (𝓝 x) ∧
      (∀ n i, (boundaryStates hU hb hzero n).val.val i ≤ x.val i) := by
  obtain ⟨x, hx, _, _, hle⟩ := exists_limit_of_monotone_bounded
    (fun n ↦ (boundaryStates hU hb hzero n).val.val)
    (fun n i ↦ coordinate_nonneg _ i) (boundaryStates_monotone hU hb hzero)
    1 (fun n ↦ (hb _ (boundaryStates hU hb hzero n).property.1).le)
  have hxc : x ∈ carrier := isClosed_carrier.mem_of_tendsto hx
    (.of_forall fun n ↦ (boundaryStates hU hb hzero n).val.property)
  exact ⟨⟨x, hxc⟩, tendsto_subtype_rng.mpr hx, hle⟩

/-- The adjacent point excluded by minimality at the next coordinate. -/
def boundaryOutside {U : Set CompleteErdos} (hU : IsOpen U)
    (hb : ∀ x ∈ U, ‖x.val‖ < 1) (hzero : origin ∈ U) (n : ℕ) : CompleteErdos :=
  insertReciprocal (boundaryStates hU hb hzero n).val n
    ((boundaryStates hU hb hzero n).property.2 n le_rfl)
    (boundaryIndex hU hb n (boundaryStates hU hb hzero n) - 1)

/-- The adjacent reciprocal gap is at most twice the smaller reciprocal. -/
theorem reciprocal_gap_bound (d : ℕ) (hd : 0 < d) :
    |1 / (d : ℝ) - 1 / ((d : ℝ) + 1)| ≤ 2 * (1 / ((d : ℝ) + 1)) := by
  have hd' : (0 : ℝ) < d := by exact_mod_cast hd
  have hd1 : (1 : ℝ) ≤ d := by exact_mod_cast hd
  have hle : 1 / ((d : ℝ) + 1) ≤ 1 / (d : ℝ) :=
    one_div_le_one_div_of_le hd' (by linarith)
  rw [abs_of_nonneg (sub_nonneg.mpr hle)]
  have htwo : 1 / (d : ℝ) ≤ 2 / ((d : ℝ) + 1) :=
    (div_le_div_iff₀ hd' (by positivity)).mpr (by nlinarith)
  have hpos : 0 ≤ 1 / ((d : ℝ) + 1) := by positivity
  simp only [div_eq_mul_inv, one_mul] at *
  linarith

/-- The exterior sequence is asymptotically close to the interior sequence. -/
theorem boundaryOutside_converges {U : Set CompleteErdos} (hU : IsOpen U)
    (hb : ∀ x ∈ U, ‖x.val‖ < 1) (hzero : origin ∈ U) (x : CompleteErdos)
    (hx : Tendsto (fun n ↦ (boundaryStates hU hb hzero n).val) atTop (𝓝 x))
    (hle : ∀ n i, (boundaryStates hU hb hzero n).val.val i ≤ x.val i) :
    Tendsto (boundaryOutside hU hb hzero) atTop (𝓝 x) := by
  let d : ℕ → ℕ := fun n ↦ boundaryIndex hU hb n (boundaryStates hU hb hzero n)
  have hd : ∀ n, 0 < d n := fun n ↦
    (boundaryIndex_spec hU hb n (boundaryStates hU hb hzero n)).1
  let a : ℕ → ℝ := fun n ↦ 1 / (d n : ℝ) - 1 / ((d n : ℝ) + 1)
  have ha : Tendsto a atTop (𝓝 0) := by
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    apply squeeze_zero (fun n ↦ norm_nonneg _) (g := fun n ↦ 2 * x.val n)
    · intro n
      have hc := hle (n + 1) n
      change (insertReciprocal (boundaryStates hU hb hzero n).val n
        ((boundaryStates hU hb hzero n).property.2 n le_rfl) (d n)).val n ≤ x.val n at hc
      rw [insertReciprocal_at] at hc
      exact (reciprocal_gap_bound (d n) (hd n)).trans (by gcongr)
    · simpa using (tendsto_coordinate_zero x.val).const_mul 2
  have he : ∀ n, (boundaryOutside hU hb hzero n).val =
      (boundaryStates hU hb hzero (n + 1)).val.val + lp.single 2 n (a n) := by
    intro n
    have hc : ((d n - 1 : ℕ) : ℝ) + 1 = (d n : ℝ) := by
      rw [Nat.cast_sub (hd n)]
      simp
    apply lp.ext
    funext i
    change ((boundaryStates hU hb hzero n).val.val +
      lp.single 2 n (1 / (((d n - 1 : ℕ) : ℝ) + 1)) : Ambient) i =
      ((boundaryStates hU hb hzero n).val.val +
        lp.single 2 n (1 / ((d n : ℝ) + 1)) + lp.single 2 n (a n) : Ambient) i
    simp only [lp.coeFn_add, Pi.add_apply, lp.single_apply, hc]
    by_cases hi : i = n
    · subst i
      simp [a]
    · simp [Pi.single_eq_of_ne hi]
  apply tendsto_subtype_rng.mpr
  have hu := (continuous_subtypeVal.tendsto x).comp (hx.comp (tendsto_add_atTop_nat 1))
  have hv := hu.add (tendsto_single_zero a ha)
  simpa only [Function.comp_apply, ← he, add_zero] using hv

/-- The origin has no clopen neighbourhood contained in the norm unit ball. -/
theorem no_small_clopen {U : Set CompleteErdos} (hU : IsClopen U)
    (hzero : origin ∈ U) (hb : ∀ x ∈ U, ‖x.val‖ < 1) : False := by
  obtain ⟨x, hx, hle⟩ := boundaryStates_converge hU.isOpen hb hzero
  have hxin := hU.isClosed.mem_of_tendsto hx
    (.of_forall fun n ↦ (boundaryStates hU.isOpen hb hzero n).property.1)
  have hxout := hU.isOpen.isClosed_compl.mem_of_tendsto
    (boundaryOutside_converges hU.isOpen hb hzero x hx hle)
    (.of_forall fun n ↦ (boundaryIndex_spec hU.isOpen hb n
      (boundaryStates hU.isOpen hb hzero n)).2.2)
  exact hxout hxin

/-- Complete Erdős space is not zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace CompleteErdos := by
  intro h
  let := h
  have ho : IsOpen {x : CompleteErdos | ‖x.val‖ < 1} :=
    isOpen_lt continuous_subtypeVal.norm continuous_const
  obtain ⟨U, hU, hzero, hsub⟩ := exists_isClopen_mem_of_isOpen ho
    (show origin ∈ {x : CompleteErdos | ‖x.val‖ < 1} by simp [origin])
  exact no_small_clopen hU hzero (fun x hx ↦ hsub hx)

end TopologyByExample.CompleteErdos

end
end

end _Consolidated_014

-- Source: TopologyByExample.Spaces.ErdosNonSigmaCompact
section _Consolidated_015

/-!
# Compact subsets of complete Erdős space have empty interior

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology Metric
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- Inserting a reciprocal at a zero coordinate changes distance by exactly that reciprocal. -/
theorem dist_insertReciprocal (x : CompleteErdos) (i : ℕ) (hi : x.val i = 0) (n : ℕ) :
    dist (insertReciprocal x i hi n) x = 1 / ((n : ℝ) + 1) := by
  rw [Subtype.dist_eq, dist_eq_norm]
  simp [insertReciprocal, lp.norm_single (by norm_num : (0 : ℝ≥0∞) < 2),
    abs_of_nonneg (by positivity : 0 ≤ (n : ℝ) + 1)]

/-- A compact metric set cannot contain an infinite uniformly separated sequence. -/
theorem no_compact_separated_sequence {X : Type*} [MetricSpace X] {K : Set X}
    (hK : IsCompact K) (u : ℕ → X) (hu : ∀ n, u n ∈ K) (ε : ℝ) (hε : 0 < ε)
    (hsep : ∀ n m, n ≠ m → ε ≤ dist (u n) (u m)) : False := by
  obtain ⟨z, _, φ, hφ, hz⟩ := hK.tendsto_subseq hu
  have hd : Tendsto (fun n ↦ dist (u (φ n)) (u (φ (n + 1)))) atTop (𝓝 (0 : ℝ)) := by
    simpa only [Function.comp_apply, dist_self] using
      hz.dist (hz.comp (tendsto_add_atTop_nat 1))
  have hle : ε ≤ 0 := ge_of_tendsto hd
    (.of_forall fun n ↦ hsep (φ n) (φ (n + 1)) (ne_of_lt (hφ (Nat.lt_succ_self n))))
  exact (not_le_of_gt hε) hle

/-- Every compact subset has empty interior. -/
theorem interior_eq_empty_of_isCompact {K : Set CompleteErdos} (hK : IsCompact K) :
    interior K = ∅ := by
  by_contra hne
  obtain ⟨x, hx, hxK⟩ := dense_finiteStages.exists_mem_open isOpen_interior
    (Set.ne_empty_iff_nonempty.mp hne)
  obtain ⟨N, hN⟩ := mem_iUnion.mp hx
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp (isOpen_interior.mem_nhds hxK)
  obtain ⟨k, hk⟩ : ∃ k : ℕ, 1 / ((k : ℝ) + 1) < ε :=
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hε).exists
  let u : ℕ → CompleteErdos := fun n ↦ insertReciprocal x (N + n)
    (hN (N + n) (Nat.le_add_right N n)) k
  have huK : ∀ n, u n ∈ K := by
    intro n
    apply interior_subset
    apply hball
    change dist (insertReciprocal x (N + n) _ k) x < ε
    rw [dist_insertReciprocal]
    exact hk
  have hsep : ∀ n m, n ≠ m → 1 / ((k : ℝ) + 1) ≤ dist (u n) (u m) := by
    intro n m hnm
    have h := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0)
      ((u n).val - (u m).val) (N + n)
    have hn : (u n).val (N + n) = 1 / ((k : ℝ) + 1) := insertReciprocal_at _ _ _ _
    have hm : (u m).val (N + n) = 0 := by
      rw [insertReciprocal_away _ _ _ _ _ (by omega)]
      exact hN _ (by omega)
    simpa only [Subtype.dist_eq, dist_eq_norm, lp.coeFn_sub, Pi.sub_apply, hn, hm,
      sub_zero, Real.norm_eq_abs, abs_of_pos (by positivity : 0 < 1 / ((k : ℝ) + 1))] using h
  exact no_compact_separated_sequence hK u huK (1 / ((k : ℝ) + 1))
    (by positivity) hsep

/-- Complete Erdős space is not σ-compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace CompleteErdos := by
  intro h
  let := h
  obtain ⟨n, hn⟩ := nonempty_interior_of_iUnion_of_closed
    (fun n ↦ (isCompact_compactCovering CompleteErdos n).isClosed)
    (iUnion_compactCovering CompleteErdos)
  rw [interior_eq_empty_of_isCompact (isCompact_compactCovering CompleteErdos n)] at hn
  exact Set.not_nonempty_empty hn

end TopologyByExample.CompleteErdos

end
end

end _Consolidated_015

-- Source: TopologyByExample.Spaces.ErdosSquare
section _Consolidated_016

/-!
# Coordinate splitting for complete Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology Equiv
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- Restrict an ℓ² sequence along an injection of its coordinates. -/
def restrictLinear {α β : Type*} (f : α → β) (hf : Function.Injective f) :
    lp (fun _ : β ↦ ℝ) 2 →ₗ[ℝ] lp (fun _ : α ↦ ℝ) 2 where
  toFun x := ⟨fun i ↦ x (f i), memℓp_gen
    (((lp.memℓp x).summable (by norm_num)).comp_injective hf)⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- Coordinate restriction cannot increase the norm. -/
theorem norm_restrictLinear_le {α β : Type*} (f : α → β) (hf : Function.Injective f)
    (x : lp (fun _ : β ↦ ℝ) 2) : ‖restrictLinear f hf x‖ ≤ ‖x‖ := by
  apply lp.norm_le_of_tsum_le (by norm_num) (norm_nonneg _)
  rw [lp.norm_rpow_eq_tsum (by norm_num)]
  exact (((lp.memℓp x).summable (by norm_num)).comp_injective hf).tsum_le_tsum_of_inj
    f hf (fun _ _ ↦ by positivity) (fun _ ↦ le_rfl)
    ((lp.memℓp x).summable (by norm_num))

/-- Coordinate restriction as a continuous linear map. -/
def restrictCLM {α β : Type*} (f : α → β) (hf : Function.Injective f) :
    lp (fun _ : β ↦ ℝ) 2 →L[ℝ] lp (fun _ : α ↦ ℝ) 2 :=
  (restrictLinear f hf).mkContinuous 1 (fun x ↦ by
    simpa using norm_restrictLinear_le f hf x)

/-- Joining two square-summable sequences on a disjoint sum of indices. -/
def joinLinear : Ambient × Ambient →ₗ[ℝ] lp (fun _ : ℕ ⊕ ℕ ↦ ℝ) 2 where
  toFun x := ⟨Sum.elim x.1 x.2, memℓp_gen (Summable.sum _
    ((lp.memℓp x.1).summable (by norm_num))
    ((lp.memℓp x.2).summable (by norm_num)))⟩
  map_add' x y := by apply lp.ext; funext i; cases i <;> rfl
  map_smul' r x := by apply lp.ext; funext i; cases i <;> rfl

/-- The squared norm of a joined sequence is the sum of the squared norms. -/
theorem norm_join_sq (x : Ambient × Ambient) :
    ‖joinLinear x‖ ^ 2 = ‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 := by
  have h : (∑' i, ‖(joinLinear x) i‖ ^ (2 : ℝ≥0∞).toReal) =
      (∑' i, ‖x.1 i‖ ^ (2 : ℝ≥0∞).toReal) +
      (∑' i, ‖x.2 i‖ ^ (2 : ℝ≥0∞).toReal) :=
    Summable.tsum_sum ((lp.memℓp x.1).summable (by norm_num))
      ((lp.memℓp x.2).summable (by norm_num))
  rw [← lp.norm_rpow_eq_tsum (by norm_num),
    ← lp.norm_rpow_eq_tsum (by norm_num), ← lp.norm_rpow_eq_tsum (by norm_num)] at h
  simpa only [ENNReal.toReal_ofNat, Real.rpow_two] using h

/-- Joining is bounded for the usual maximum norm on the product. -/
theorem norm_join_le (x : Ambient × Ambient) : ‖joinLinear x‖ ≤ 2 * ‖x‖ := by
  have h := norm_join_sq x
  have h₁ := norm_fst_le x
  have h₂ := norm_snd_le x
  have h₀ := norm_nonneg (joinLinear x)
  have h₃ := norm_nonneg x.1
  have h₄ := norm_nonneg x.2
  have h₅ := norm_nonneg x
  nlinarith [sq_nonneg (‖x‖ - ‖x.1‖), sq_nonneg (‖x‖ - ‖x.2‖)]

/-- Joining as a continuous linear map. -/
def joinCLM : Ambient × Ambient →L[ℝ] lp (fun _ : ℕ ⊕ ℕ ↦ ℝ) 2 :=
  joinLinear.mkContinuous 2 norm_join_le

/-- Merge two sequences using the standard even/odd bijection. -/
def mergeCLM : Ambient × Ambient →L[ℝ] Ambient :=
  (restrictCLM natSumNatEquivNat.symm natSumNatEquivNat.symm.injective).comp joinCLM

/-- The first coordinate subsequence. -/
def leftCLM : Ambient →L[ℝ] Ambient :=
  restrictCLM (fun i ↦ natSumNatEquivNat (Sum.inl i))
    (natSumNatEquivNat.injective.comp Sum.inl_injective)

/-- The second coordinate subsequence. -/
def rightCLM : Ambient →L[ℝ] Ambient :=
  restrictCLM (fun i ↦ natSumNatEquivNat (Sum.inr i))
    (natSumNatEquivNat.injective.comp Sum.inr_injective)

/-- Complete Erdős space is homeomorphic to its square. -/
def squareHomeomorph : CompleteErdos ≃ₜ CompleteErdos × CompleteErdos where
  toFun x := (⟨leftCLM x.val, fun i ↦ x.property _⟩,
    ⟨rightCLM x.val, fun i ↦ x.property _⟩)
  invFun x := ⟨mergeCLM (x.1.val, x.2.val), by
    intro i
    change Sum.elim x.1.val x.2.val (natSumNatEquivNat.symm i) ∈ coordinates
    cases natSumNatEquivNat.symm i with
    | inl j => exact x.1.property j
    | inr j => exact x.2.property j⟩
  left_inv x := by
    apply Subtype.ext
    apply lp.ext
    funext i
    change Sum.elim (fun j ↦ x.val (natSumNatEquivNat (Sum.inl j)))
      (fun j ↦ x.val (natSumNatEquivNat (Sum.inr j))) (natSumNatEquivNat.symm i) = x.val i
    have h := natSumNatEquivNat.apply_symm_apply i
    cases he : natSumNatEquivNat.symm i <;> simpa [he] using congrArg x.val h
  right_inv x := by
    apply Prod.ext <;> apply Subtype.ext <;> apply lp.ext <;> funext i
    · change Sum.elim x.1.val x.2.val
        (natSumNatEquivNat.symm (natSumNatEquivNat (Sum.inl i))) = x.1.val i
      simp
    · change Sum.elim x.1.val x.2.val
        (natSumNatEquivNat.symm (natSumNatEquivNat (Sum.inr i))) = x.2.val i
      simp
  continuous_toFun := ((leftCLM.continuous.comp continuous_subtypeVal).subtype_mk _).prodMk
    ((rightCLM.continuous.comp continuous_subtypeVal).subtype_mk _)
  continuous_invFun := continuous_induced_rng.mpr (mergeCLM.continuous.comp
    ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd)))

end TopologyByExample.CompleteErdos

end
end

end _Consolidated_016
