/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Deklan Webster,
  Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Topology.Separation.AlexandrovDiscrete
public import Mathlib.Topology.UniformSpace.HeineCantor
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.ColumnRefinement
public import TopologyByExample.Spaces.CompactT1HomogeneousInt.Rigid
public import TopologyByExample.Spaces.CompleteQBranchingTree.FixedPoint
public import TopologyByExample.Spaces.CompleteQBranchingTree.Noncompact
public import TopologyByExample.Spaces.OmegaOneInitialCantor
public import TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew
public import TopologyByExample.Spaces.SparseTwin024
public import TopologyByExample.Spaces.VanMillPolBaire.BaireStationary
public import TopologyByExample.Spaces.VanMillPolBaire.Basic
public import TopologyByExample.Spaces.VanMillPolBaire.Product
import all TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Consolidated.RigidPseudoArcTree
public import TopologyByExample.Theorems.Consolidated.TreeLike
public import TopologyByExample.Theorems.MillerGlobalSeparator
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PuncturedLoops
import TopologyByExample.Theorems.SparseTwin016
import TopologyByExample.Theorems.SubmetrizableRadial

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer025`

DAG-level domain-clustered bundle of 17 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: BranchingTree/FixedPoint.lean
section _Consolidated_001

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.CompleteQBranchingTree.FixedPoint`
-/

end _Consolidated_001

-- Source: BranchingTree/Noncompact.lean
section _Consolidated_002

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.CompleteQBranchingTree.Noncompact`
-/

end _Consolidated_002

-- Source: ColumnProperties.lean
section _Consolidated_003

/-!
# Consequences of the column refinement

Refining the rigid dendrite preserves its fixed point property and rigidity.
Refining the Cantor set preserves total separation. Both refinements give
submetrizable pseudocompact spaces of high weight with only finite compact sets.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set TopologicalSpace Cardinal

namespace TopologyByExample.ColumnRefinement

/-- Properties common to both refinements. -/
public structure Properties (X : Type) [TopologicalSpace X] : Prop where
  card : #X = 𝔠
  submetric : SubmetrizableSpace X
  pseudo : PseudocompactSpace X
  anti : AnticompactSpace X
  meagre : IsMeagre (univ : Set X)
  tight : ¬CountablyTightSpace X
  semi : ¬SemiregularSpace X
  weight : ¬WeightAtMostContinuum X
  lindelof : ¬LindelofSpace X
  countMeta : ¬CountablyMetacompactSpace X
  ccc : ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

private theorem properties {X : Type} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] [SecondCountableTopology X] [PerfectSpace X] (p : Frame X) :
    @Properties X p.topology :=
  @Properties.mk X p.topology p.cardinal_eq_continuum p.submetrizableSpace p.pseudocompactSpace
    p.anticompact p.meagre p.not_countablyTight p.not_semiregular p.not_weightAtMostContinuum
    p.not_lindelof p.not_countablyMetacompact p.not_ccc

/-- The column refinement of the rigid dendrite. -/
public theorem dendrite :
    ∃ (X : Type) (_ : TopologicalSpace X), Properties X ∧ FixedPointProperty X ∧ RigidSpace X := by
  have := RigidDendrite.compactSpace
  have := RigidDendrite.metrizableSpace
  have := RigidDendrite.nontrivial
  have := RigidDendrite.connectedSpace
  have := RigidDendrite.secondCountableTopology
  have := RigidDendrite.fixedPointProperty
  have := RigidDendrite.rigidSpace
  obtain ⟨p, -⟩ := Frame.rigidDendrite_frame
  exact ⟨_, p.topology, properties p, p.fixedPointProperty, p.rigidSpace⟩

/-- The column refinement of the Cantor set. -/
public theorem cantor :
    ∃ (X : Type) (_ : TopologicalSpace X), Properties X ∧ TotallySeparatedSpace X := by
  obtain ⟨p⟩ := Frame.cantor_frame
  have hid : @Continuous C C p.topology _ id := continuous_id_of_le p.finer
  exact ⟨_, p.topology, properties p,
    @totallySeparatedSpace_of_injective C C p.topology _ _ _ hid Function.injective_id⟩

namespace Properties

variable {X : Type} [TopologicalSpace X] (h : Properties X)

include h

public theorem infinite : Infinite X :=
  Cardinal.infinite_iff.mpr (h.card.symm ▸ Cardinal.aleph0_lt_continuum.le)

public theorem not_baire : ¬BaireSpace X := by
  have := h.infinite
  exact fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty h.meagre

public theorem seqDiscrete : SequentiallyDiscreteSpace X := by
  have := h.submetric
  have := h.anti
  exact AnticompactSpace.sequentiallyDiscreteSpace

public theorem not_strong : ¬StronglyConnectedSpace X := by
  have := h.submetric
  have := h.infinite
  intro hs
  exact not_subsingleton X subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace

public theorem not_separable : ¬SeparableSpace X := by
  intro hs
  apply h.ccc
  intro S ho hp
  exact hp.countable_of_isOpen (fun s hs ↦ (ho s hs).1) (fun s hs ↦ (ho s hs).2)

private theorem not_alex : ¬AlexandrovDiscrete X := by
  have := h.submetric
  intro _
  exact h.semi inferInstance

public theorem not_sequential : ¬SequentialSpace X := by
  have := h.anti
  exact fun _ ↦ h.not_alex alexandrovDiscrete_of_anticompactSpace_of_sequentialSpace

public theorem not_frechet : ¬FrechetUrysohnSpace X :=
  fun _ ↦ h.not_sequential inferInstance

public theorem not_first : ¬FirstCountableTopology X :=
  fun _ ↦ h.not_frechet inferInstance

public theorem not_radial : ¬RadialSpace X := by
  have := h.submetric
  exact fun _ ↦ h.not_frechet RadialSpace.frechetUrysohn_of_submetrizable

end Properties

end TopologyByExample.ColumnRefinement

end _Consolidated_003

-- Source: CompactCohen.lean
section _Consolidated_004

/-!
# Dow's obstruction for large separable compacta

We follow Juhász, Soukup and Szentmiklóssy, *Combinatorial principles from
adding Cohen reals*, Lemma 4.9 and Theorem 4.11. The external model supplies
the cardinal arithmetic and a two-column restriction of D(𝔠). We code small
neighbourhood traces, extract independent closed pairs and embed βℕ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.CompactHausdorff.Cohen

/-- Two columns of the matrix principle. The sets containing some entry
cofinally often are centred, here witnessed by a proper filter. -/
def TwoColumns (I : Type) [LinearOrder I] : Prop :=
  ∀ (A B : I → Set ℕ) (L : Filter ℕ), L.NeBot →
    (∀ E : Set ℕ, (∀ i, ∃ j ≥ i, A j ⊆ E ∨ B j ⊆ E) → E ∈ L) →
    ∃ u : Set ℕ → I, ∀ F G : Finset (Set ℕ), Disjoint F G →
      ∃ n : ℕ, (∀ S ∈ F, n ∈ A (u S)) ∧ (∀ S ∈ G, n ∈ B (u S))

/-- In the Cohen model take I to be ω₂. An initial segment of an
enumeration of the reals has at most ℵ₁ entries, so its subsets, even
tagged with their stage, can all be coded by reals. -/
def Hypothesis : Prop :=
  ∃ (I : Type) (_ : LinearOrder I) (C : I → Set (Set ℕ)),
    (∀ E, ∃ i, ∀ j ≥ i, E ∈ C j) ∧
    Nonempty ((Σ i, Set (C i)) ↪ Set ℕ) ∧ TwoColumns I

private theorem similar {I X : Type} (C : I → Set (Set ℕ))
    (e : (Σ i, Set (C i)) ↪ Set ℕ) (L : X → Filter ℕ) (hb : ¬ #X ≤ 𝔠) :
    ∃ x : X, ∀ i, ∃ y : X, x ≠ y ∧ ∀ E ∈ C i, E ∈ L x ↔ E ∈ L y := by
  classical
  by_contra! h
  choose i hi using h
  let code (x : X) : Σ j, Set (C j) := ⟨i x, {s | s.val ∈ L x}⟩
  have hinj : Function.Injective code := by
    intro x y he
    by_contra hne
    obtain ⟨E, hE, hd⟩ := hi x y hne
    have he' : ∀ p : Σ j, Set (C j), p = code y →
        ∀ h : E ∈ C p.1, (⟨E, h⟩ ∈ p.2 ↔ E ∈ L y) := by
      rintro _ rfl _
      exact Iff.rfl
    have hiff : E ∈ L x ↔ E ∈ L y := he' _ he hE
    exact hd.elim (fun h ↦ h.2 (hiff.mp h.1)) (fun h ↦ h.1 (hiff.mpr h.2))
  apply hb
  refine (Cardinal.mk_le_of_injective (e.injective.comp hinj)).trans ?_
  simp

/-- The topological conclusion in the Cohen model. -/
theorem containsBetaNat (h : Hypothesis) {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [SeparableSpace X]
    (hb : ¬ CardinalityAtMostContinuum X) : ContainsBetaNat X := by
  classical
  obtain ⟨I, _, C, hc, ⟨e⟩, hd⟩ := h
  have : Nonempty X := by
    by_contra hem
    have := not_nonempty_iff.mp hem
    apply hb
    simp [CardinalityAtMostContinuum]
  let d := denseSeq X
  let L := fun x : X ↦ comap d (𝓝 x)
  obtain ⟨x, hx⟩ := similar C e L hb
  have hn : (L x).NeBot := by
    apply comap_neBot_iff.mpr
    intro U hU
    obtain ⟨_, hy, n, rfl⟩ := mem_closure_iff_nhds.mp (denseRange_denseSeq X x) U hU
    exact ⟨n, hy⟩
  choose y hxy hy using hx
  have hp (i : I) : ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
      A ∈ 𝓝 x ∧ B ∈ 𝓝 (y i) := by
    obtain ⟨U, V, hu, hv, xu, yv, huv⟩ := t2_separation (hxy i)
    obtain ⟨A, ha, ca, au⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds xu)
    obtain ⟨B, hb, cb, bv⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds yv)
    exact ⟨A, B, ca, cb, huv.mono au bv, ha, hb⟩
  choose A B ca cb disj ha hB using hp
  have hm (E : Set ℕ) (he : ∀ i, ∃ j ≥ i, d ⁻¹' A j ⊆ E ∨ d ⁻¹' B j ⊆ E) : E ∈ L x := by
    obtain ⟨i, hi⟩ := hc E
    obtain ⟨j, hj, hj'⟩ := he i
    rcases hj' with h | h
    · exact ⟨A j, ha j, h⟩
    exact (hy j E (hi j hj)).mpr ⟨B j, hB j, h⟩
  obtain ⟨u, hu⟩ := hd (fun i ↦ d ⁻¹' A i) (fun i ↦ d ⁻¹' B i) (L x) hn hm
  apply containsBetaNat_of_independent_closed_pairs (A := A ∘ u) (B := B ∘ u)
    (fun S ↦ ca _) (fun S ↦ cb _) (fun S ↦ disj _)
  intro F G hfg
  obtain ⟨n, hf, hg⟩ := hu F G hfg
  exact ⟨d n, mem_iInter₂.mpr hf, mem_iInter₂.mpr hg⟩

end TopologyByExample.CompactHausdorff.Cohen

end

end _Consolidated_004

-- Source: InitialSegmentCantor/Facts.lean
section _Consolidated_005

/-!
# Facts about the countable ordinals in the Cantor set, refined by initial segments

This file gives the space `TopologyByExample.OmegaOneInitialCantor` and the five facts about it
that the catalogue applications use, under fixed names:

* `Space`: the space, a type in `Type`; its topology is the instance on `OmegaOneInitialCantor`.
* `has_submetrizable`, `has_totallySeparated`, `has_hereditarilySeparable`: it is submetrizable,
  totally separated and hereditarily separable.
* `no_lindelof`, `no_metacompact`: it is neither Lindelöf nor metacompact.

The mathematics is in `TopologyByExample.Spaces.OmegaOneInitialCantor`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.InitialFacts

/-- The countable ordinals with the topology generated by a copy of the subspace topology of the
Cantor set and the initial segments. The topology is the instance on `OmegaOneInitialCantor`. -/
abbrev Space : Type := OmegaOneInitialCantor

/-- The space refines a metrizable topology, the one pulled back from the Cantor set. -/
theorem has_submetrizable : SubmetrizableSpace Space := inferInstance

/-- Distinct points are separated by a clopen set pulled back from the Cantor set. -/
theorem has_totallySeparated : TotallySeparatedSpace Space := inferInstance

/-- Every subspace is separable. -/
theorem has_hereditarilySeparable : HereditarilySeparableSpace Space := inferInstance

/-- The countable initial segments form an open cover with no countable subcover. -/
theorem no_lindelof : ¬(LindelofSpace Space) := OmegaOneInitialCantor.not_lindelofSpace

/-- A separable metacompact space is Lindelöf, and this space is separable and not Lindelöf. -/
theorem no_metacompact : ¬(MetacompactSpace Space) := OmegaOneInitialCantor.not_metacompactSpace

end TopologyByExample.OpenProblems.Solutions.InitialSegmentCantor.InitialFacts

end

end _Consolidated_005

-- Source: PlaneFixedPoint/TreeLog.lean
section _Consolidated_006

/-!
# Continuous logarithms on tree-like compact spaces

Use small local logarithms on a finite open cover whose nerve is a tree. On every overlap
the discrepancy is constant even when the overlap is disconnected. To adjust all branches
simultaneously, solve for a potential on the vertices with prescribed edge differences.
The edge count gives surjectivity by dimension, once the value at one vertex is fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PlaneFixedPoint

open scoped Real
open TreeLike

variable {X : Type*} {m : ℕ}

/-- Propagate a vertex label along the chains of a connected cover. -/
private theorem constant_of_meeting (U : Fin m → Set X)
    (walk : ∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
      p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
      ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty)
    (v : Fin m → ℂ)
    (h : ∀ i j, (U i ∩ U j).Nonempty → v i = v j) (a b : Fin m) : v a = v b := by
  obtain ⟨l, p, rfl, rfl, hp⟩ := walk a b
  suffices ∀ i : Fin (l + 1), v (p 0) = v (p i) from this (Fin.last l)
  intro i
  induction i using Fin.induction with
  | zero => rfl
  | succ i ih => exact ih.trans (h _ _ (hp i))

/-- Prescribed edge differences on a finite tree can be integrated from any root. -/
private theorem potential (U : Fin m → Set X)
    (walk : ∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
      p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
      ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty)
    (size : {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard = m - 1)
    (o : Fin m) (d : Fin m → Fin m → ℂ) :
    ∃ v : Fin m → ℂ, v o = 0 ∧
      ∀ i j, i < j → (U i ∩ U j).Nonempty → v j - v i = d i j := by
  classical
  let E := {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}
  let L : (Fin m → ℂ) →ₗ[ℂ] ℂ × (E → ℂ) :=
    { toFun := fun v ↦ (v o, fun e ↦ v e.val.2 - v e.val.1)
      map_add' := by
        intro f g
        ext e
        all_goals simp [add_sub_add_comm]
      map_smul' := by
        intro c f
        ext e
        all_goals simp [mul_sub] }
  have hd : Module.finrank ℂ (Fin m → ℂ) = Module.finrank ℂ (ℂ × (E → ℂ)) := by
    rw [Module.finrank_prod, Module.finrank_self, Module.finrank_pi, Module.finrank_pi,
      Fintype.card_fin, ← Nat.card_eq_fintype_card]
    change m = 1 + E.ncard
    rw [show E.ncard = m - 1 from size]
    have := o.isLt
    omega
  have hi : Function.Injective L := by
    rw [injective_iff_map_eq_zero]
    intro x hx
    have hroot : x o = 0 := congrArg Prod.fst hx
    have he (i j : Fin m) (hij : i < j) (h : (U i ∩ U j).Nonempty) : x i = x j :=
      (sub_eq_zero.mp (show x j - x i = 0 from
        congrFun (congrArg Prod.snd hx) (⟨(i, j), hij, h⟩ : E))).symm
    have h (i j : Fin m) (ha : (U i ∩ U j).Nonempty) : x i = x j := by
      rcases lt_trichotomy i j with h | rfl | h
      · exact he i j h ha
      · rfl
      · exact (he j i h (inter_comm _ _ ▸ ha)).symm
    exact funext fun i ↦ (constant_of_meeting U walk x h i o).trans hroot
  have hs := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hd).mp hi
  obtain ⟨v, hv⟩ := hs (0, fun e ↦ d e.val.1 e.val.2)
  exact ⟨v, congrArg Prod.fst hv, fun i j hij h ↦
    congrFun (congrArg Prod.snd hv) (⟨(i, j), hij, h⟩ : E)⟩

variable [TopologicalSpace X]

/-- A logarithm taking values in a vertical strip of width less than π near a given point. -/
private theorem local_log (f : C(X, ℂ)) (hf : ∀ x, f x ≠ 0) (x : X) :
    ∃ (U : Set X) (g : X → ℂ), IsOpen U ∧ x ∈ U ∧ ContinuousOn g U ∧
      (∀ y ∈ U, Complex.exp (g y) = f y) ∧
      ∀ y ∈ U, ∀ z ∈ U, Complex.log (f y / f z) = g y - g z := by
  let r : X → ℂ := fun y ↦ f y / f x
  have hr : Continuous r := f.continuous.div_const _
  have hx : r x = 1 := div_self (hf x)
  let W := r ⁻¹' Complex.slitPlane
  have ho : IsOpen W := Complex.isOpen_slitPlane.preimage hr
  let b := fun y ↦ Complex.log (r y)
  have hb : ContinuousOn b W := hr.continuousOn.clog fun _ hy ↦ hy
  let U := W ∩ b ⁻¹' Metric.ball 0 (π / 2)
  have hu : IsOpen U := (continuousOn_open_iff ho).mp hb _ Metric.isOpen_ball
  let g := fun y ↦ b y + Complex.log (f x)
  have he (y : X) : Complex.exp (g y) = f y := by
    dsimp [g, b, r]
    rw [Complex.exp_add, Complex.exp_log (div_ne_zero (hf y) (hf x)), Complex.exp_log (hf x),
      div_mul_cancel₀ _ (hf x)]
  refine ⟨U, g, hu, ⟨show r x ∈ Complex.slitPlane by rw [hx]; exact Complex.one_mem_slitPlane,
    ?_⟩, (hb.mono inter_subset_left).add continuousOn_const, fun y _ ↦ he y, ?_⟩
  · change b x ∈ Metric.ball 0 (π / 2)
    simp [b, hx, Real.pi_pos]
  · intro y hy z hz
    have bound (a : X) (ha : a ∈ U) : |(b a).im| < π / 2 := by
      apply lt_of_le_of_lt (Complex.abs_im_le_norm _)
      simpa using (show b a ∈ Metric.ball 0 (π / 2) from ha.2)
    have hy' := abs_lt.mp (bound y hy)
    have hz' := abs_lt.mp (bound z hz)
    rw [← he y, ← he z, ← Complex.exp_sub]
    apply Complex.log_exp
    · simp only [g, Complex.sub_im, Complex.add_im]
      linarith
    · simp only [g, Complex.sub_im, Complex.add_im]
      linarith

/-- Small local logarithms on a finite open cover. -/
private theorem log_cover [CompactSpace X] (f : C(X, ℂ)) (hf : ∀ x, f x ≠ 0) :
    ∃ (n : ℕ) (W : Fin n → Set X) (g : Fin n → X → ℂ),
      (∀ i, IsOpen (W i)) ∧ (⋃ i, W i) = univ ∧
      ∀ i, ContinuousOn (g i) (W i) ∧ (∀ x ∈ W i, Complex.exp (g i x) = f x) ∧
        ∀ x ∈ W i, ∀ y ∈ W i, Complex.log (f x / f y) = g i x - g i y := by
  choose W g ho hx h using local_log f hf
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover W ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  let e := (Fintype.equivFin s).symm
  refine ⟨_, fun i ↦ W (e i), fun i ↦ g (e i), fun i ↦ ho _, ?_, fun i ↦ h _⟩
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  obtain ⟨i, hi⟩ := e.surjective ⟨y, hy⟩
  exact mem_iUnion.mpr ⟨i, by rw [hi]; exact hxy⟩

/-- On a compact space admitting tree refinements, each nowhere-zero continuous complex
function admits a continuous logarithm. -/
theorem exists_log [CompactSpace X] (ht : HasTreeRefinements X) (f : C(X, ℂ))
    (hf : ∀ x, f x ≠ 0) : ∃ g : C(X, ℂ), ∀ x, Complex.exp (g x) = f x := by
  classical
  obtain ⟨n, W, c, ho, hcov, hw⟩ := log_cover f hf
  obtain ⟨m, U, hm, hU, hu, _, walk, size⟩ := ht n W ho hcov
  choose k hk using fun i ↦ (hU i).2.2
  let g := fun i ↦ c (k i)
  have hc (i) : ContinuousOn (g i) (U i) := (hw _).1.mono (hk i)
  have he (i x) (hx : x ∈ U i) : Complex.exp (g i x) = f x := (hw _).2.1 _ (hk i hx)
  have diff (i j) : ∃ d : ℂ, ∀ x ∈ U i ∩ U j, g i x - g j x = d := by
    by_cases h : (U i ∩ U j).Nonempty
    · obtain ⟨y, hi, hj⟩ := h
      refine ⟨g i y - g j y, fun x hx ↦ ?_⟩
      have ha : Complex.log (f x / f y) = g i x - g i y :=
        (hw _).2.2 _ (hk i hx.1) _ (hk i hi)
      have hb : Complex.log (f x / f y) = g j x - g j y :=
        (hw _).2.2 _ (hk j hx.2) _ (hk j hj)
      linear_combination hb - ha
    · exact ⟨0, fun x hx ↦ (h ⟨x, hx⟩).elim⟩
  choose d hd using diff
  let o : Fin m := ⟨0, hm⟩
  obtain ⟨v, hv, hdiff⟩ := potential U walk size o d
  let b := fun i x ↦ g i x + v i
  have agree (i j x) (hi : x ∈ U i) (hj : x ∈ U j) : b i x = b j x := by
    have aux (r s) (hrs : r < s) (hr : x ∈ U r) (hs : x ∈ U s) : b r x = b s x := by
      dsimp [b]
      linear_combination hd r s x ⟨hr, hs⟩ - hdiff r s hrs ⟨x, hr, hs⟩
    rcases lt_trichotomy i j with h | rfl | h
    · exact aux i j h hi hj
    · rfl
    · exact (aux j i h hj hi).symm
  have ev (i j) (h : (U i ∩ U j).Nonempty) : Complex.exp (v i) = Complex.exp (v j) := by
    obtain ⟨x, hi, hj⟩ := h
    have h' := congrArg Complex.exp (agree i j x hi hj)
    simp only [b, Complex.exp_add, he i x hi, he j x hj] at h'
    exact mul_left_cancel₀ (hf x) h'
  have hmem (x : X) : ∃ i, x ∈ U i := mem_iUnion.mp (hu.symm ▸ mem_univ x)
  choose p hp using hmem
  let F := fun x ↦ b (p x) x
  have cont : Continuous F := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    have hr : ContinuousOn F (U (p x)) := ((hc (p x)).add continuousOn_const).congr
      (fun y hy ↦ agree (p y) (p x) y (hp y) hy)
    exact hr.continuousAt ((hU _).1.mem_nhds (hp x))
  refine ⟨⟨F, cont⟩, fun x ↦ ?_⟩
  change Complex.exp (g (p x) x + v (p x)) = f x
  rw [Complex.exp_add, he _ _ (hp x), constant_of_meeting U walk _ ev (p x) o, hv,
    Complex.exp_zero, mul_one]

end TopologyByExample.PlaneFixedPoint

end

end _Consolidated_006

-- Source: RegularNotCompletelyRegular.lean
section _Consolidated_007

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew`
-/

end _Consolidated_007

-- Source: StationaryBaire/BaireStationary.lean
section _Consolidated_008

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.VanMillPolBaire.BaireStationary`
-/

end _Consolidated_008

-- Source: StationaryBaire/Basic.lean
section _Consolidated_009

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.VanMillPolBaire.Basic`
-/

end _Consolidated_009

-- Source: StationaryBaire/Product.lean
section _Consolidated_010

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.VanMillPolBaire.Product`
-/

end _Consolidated_010

-- Source: TbeOp0801/Simplex.lean
section _Consolidated_011

/-!
# Face-preserving maps of a finite simplex

The fixed point theorem for the cube gives surjectivity by adding each coordinate's
deficit and renormalizing. This uses the face argument of Filippov's Example
(Comment. Math. Univ. Carolin. 45 (2004), pp. 735–736), also used for a product of
simplices in the solution to TBE-OP-0153.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace TopologyByExample.PolishSpaces
open scoped BigOperators
noncomputable section
namespace TopologyByExample.OpenProblems.Solutions.SelectionObstruction

/-- Probability vectors on an arbitrary finite set. -/
def Delta (I : Type) [Fintype I] : Set (I → ℝ) :=
  {x | (∀ i, 0 ≤ x i) ∧ ∑ i, x i = 1}

variable {I : Type} [Fintype I]

theorem coord_mem (x : Delta I) (i : I) : x.val i ∈ unitInterval := by
  refine ⟨x.property.1 i, ?_⟩
  rw [← x.property.2]
  exact Finset.single_le_sum (fun j _ => x.property.1 j) (Finset.mem_univ _)

instance : CompactSpace (Delta I) := by
  apply isCompact_iff_compactSpace.mp
  apply (isCompact_univ_pi fun _ => isCompact_Icc (a := (0 : ℝ)) (b := 1)).of_isClosed_subset
  · have h : IsClosed {x : I → ℝ | ∀ i, 0 ≤ x i} := by
      simp only [ofPred_forall]
      exact isClosed_iInter fun i => isClosed_le continuous_const (continuous_apply i)
    exact h.inter (isClosed_eq (continuous_finsetSum _ fun i _ => continuous_apply i)
      continuous_const)
  · exact fun x hx => mem_univ_pi.mpr (coord_mem ⟨x, hx⟩)

private def normalize (w : I → ℝ) (hw : ∀ i, 0 ≤ w i) (hs : 1 ≤ ∑ i, w i) :
    Delta I :=
  ⟨fun i => w i / ∑ j, w j, fun i => div_nonneg (hw i) (zero_le_one.trans hs),
    by rw [← Finset.sum_div, div_self (zero_lt_one.trans_le hs).ne']⟩

private theorem continuous_normalize {A : Type} [TopologicalSpace A]
    (w : A → I → ℝ) (hw : ∀ a i, 0 ≤ w a i) (hs : ∀ a, 1 ≤ ∑ i, w a i)
    (hc : ∀ i, Continuous fun a => w a i) :
    Continuous fun a => normalize (w a) (hw a) (hs a) :=
  continuous_induced_rng.mpr (continuous_pi fun i =>
    (hc i).div (continuous_finsetSum _ fun j _ => hc j) fun a =>
      (zero_lt_one.trans_le (hs a)).ne')

private theorem simplex_fixed (b : Delta I) (g : Delta I → Delta I) (hg : Continuous g) :
    ∃ x, g x = x := by
  let c : Delta I → I → unitInterval := fun x i => ⟨x.val i, coord_mem x i⟩
  have hc : Continuous c := continuous_pi fun i =>
    ((continuous_apply i).comp continuous_subtypeVal).subtype_mk _
  let w (p : I → unitInterval) (i : I) :=
    (p i : ℝ) + max 0 (1 - ∑ j, (p j : ℝ)) * b.val i
  have hw (p : I → unitInterval) (i : I) : 0 ≤ w p i :=
    add_nonneg (p i).property.1 (mul_nonneg (le_max_left _ _) (b.property.1 i))
  have hs (p : I → unitInterval) : 1 ≤ ∑ i, w p i := by
    dsimp [w]
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, b.property.2, mul_one]
    exact sub_le_iff_le_add'.mp (le_max_right _ _)
  let r (p : I → unitInterval) := normalize (w p) (hw p) (hs p)
  have hr : Continuous r := by
    apply continuous_normalize
    intro i
    unfold w
    fun_prop
  have hrc (x : Delta I) : r (c x) = x := by
    have h : w (c x) = x.val := by
      funext i
      simp [w, c, x.property.2]
    apply Subtype.ext
    funext i
    change w (c x) i / (∑ j, w (c x) j) = x.val i
    rw [h, x.property.2, div_one]
  let e := Homeomorph.piCongrLeft (Y := fun _ => unitInterval) (Fintype.equivFin I)
  obtain ⟨p, hp⟩ := (fixedPointProperty_fin_unitInterval (Fintype.card I)).out
    (e ∘ c ∘ g ∘ r ∘ e.symm)
    (e.continuous.comp (hc.comp (hg.comp (hr.comp e.symm.continuous))))
  refine ⟨r (e.symm p), ?_⟩
  have h := congrArg (r ∘ e.symm) hp
  simpa only [Function.comp_apply, Homeomorph.symm_apply_apply, hrc] using h

/-- A simplex self-map taking each face into itself hits every prescribed point. -/
theorem hits_target (b : Delta I) (f : Delta I → Delta I) (hf : Continuous f)
    (hface : ∀ x : Delta I, ∀ i, x.val i = 0 → (f x).val i = 0) :
    ∃ x, f x = b := by
  let w (x : Delta I) (i : I) := max 0 (x.val i + b.val i - (f x).val i)
  have hw (x : Delta I) (i : I) : 0 ≤ w x i := le_max_left _ _
  have hs (x : Delta I) : 1 ≤ ∑ i, w x i := by
    calc
      1 = ∑ i, (x.val i + b.val i - (f x).val i) := by
        rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, x.property.2, b.property.2,
          (f x).property.2]
        norm_num
      _ ≤ _ := Finset.sum_le_sum fun _ _ => le_max_right _ _
  have hc : ∀ i, Continuous fun x => w x i := by
    intro i
    unfold w
    exact continuous_const.max ((((continuous_apply i).comp continuous_subtypeVal).add
      continuous_const).sub ((continuous_apply i).comp (continuous_subtypeVal.comp hf)))
  obtain ⟨x, hx⟩ := simplex_fixed b _ (continuous_normalize w hw hs hc)
  have hle (i : I) : (f x).val i ≤ b.val i := by
    by_cases hi : x.val i = 0
    · rw [hface x i hi]
      exact b.property.1 i
    have h : w x i / (∑ j, w x j) = x.val i := congrFun (congrArg Subtype.val hx) i
    have hxw : x.val i ≤ w x i := by
      rw [(div_eq_iff (zero_lt_one.trans_le (hs x)).ne').mp h]
      exact le_mul_of_one_le_right (x.property.1 i) (hs x)
    rcases le_max_iff.mp hxw with h₀ | h₁
    · exact (hi (le_antisymm h₀ (x.property.1 i))).elim
    · linarith
  refine ⟨x, Subtype.ext (funext fun i => ?_)⟩
  exact (Finset.sum_eq_sum_iff_of_le (fun j _ => hle j)).mp
    ((f x).property.2.trans b.property.2.symm) i (Finset.mem_univ _)

end TopologyByExample.OpenProblems.Solutions.SelectionObstruction

end
end

end _Consolidated_011

-- Source: TbeOp0917/Geometry.lean
section _Consolidated_012

/-!
# Intersections of subcontinua in the scheduled tree of pseudo-arcs

An active coordinate determines every earlier coordinate. A subcontinuum
crossing from that active set to its complement must therefore contain
the base point of the corresponding copy of the pseudo-arc.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.RigidPseudoArcTree TopologyByExample.RigidPseudoArcTree.Schedule

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0917

noncomputable section

/-- The copy at the given node in the scheduled tree. -/
abbrev sheet := stagePiece parent_lt base attachment

/-- The points whose branch uses a given coordinate. -/
def active (j : ℕ) := {x : Space | x.val j ≠ base}

theorem isOpen_active (j : ℕ) : IsOpen (active j) :=
  isOpen_ne_fun ((continuous_apply j).comp continuous_subtypeVal) continuous_const

variable {x y z p : Space} {i j : ℕ}

/-- An active coordinate determines the preceding prefix. -/
theorem active_trunc (hx : x.val j ≠ base) : trunc parent_lt j x = sheet j base := by
  rw [← trunc_trunc parent_lt (Nat.le_succ j) x,
    eq_stagePiece_of_active parent_lt (fun n _ ↦ attachment_ne_base n)
      (trunc_mem_finiteStage parent_lt (j + 1) x) (by simpa [trunc] using hx),
    trunc_stagePiece]

theorem active_eq (hx : x.val j ≠ base) (hy : y.val j ≠ base) (hij : i < j) :
    x.val i = y.val i := by
  have he := (active_trunc hx).trans (active_trunc hy).symm
  simpa [trunc, hij] using congrArg (fun z : Space ↦ z.val i) he

/-- The active set has at most one boundary point. -/
theorem active_boundary (hx : x ∈ closure (active j)) (hn : x ∉ active j) :
    x = sheet j base := by
  have he : trunc parent_lt j x = sheet j base := by
    exact closure_minimal (t := {z : Space | trunc parent_lt j z = sheet j base})
      (fun _ h ↦ active_trunc h) (isClosed_eq (continuous_trunc parent_lt j) continuous_const) hx
  refine (trunc_eq_self parent_lt ?_).symm.trans he
  intro m hm
  by_contra hm'
  rcases hm.eq_or_lt with h | h
  · subst m
    exact hn hm'
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hx _ (isOpen_active m) hm'
  exact hn (fun hb ↦ hz' ((active_eq hz hm' h).trans hb))

variable {K L : Set Space}

/-- A connected set crossing the boundary contains the point of attachment. -/
theorem crossing (hK : IsPreconnected K) (hx : x ∈ K) (hy : y ∈ K)
    (hxj : x ∈ active j) (hyj : y ∉ active j) : sheet j base ∈ K := by
  by_contra hn
  apply hyj
  apply hK.subset_left_of_subset_union (isOpen_active j) isClosed_closure.isOpen_compl
    (disjoint_compl_right.mono_left subset_closure) _ ⟨x, hx, hxj⟩ hy
  intro z hz
  by_cases h : z ∈ active j
  · exact Or.inl h
  · exact Or.inr fun hc ↦ hn ((active_boundary hc h) ▸ hz)

/-- The projection of the tree to one pseudo-arc. -/
abbrev coord (i : ℕ) (x : Space) := x.val i

theorem continuous_coord (i : ℕ) : Continuous (coord i) :=
  (continuous_apply i).comp continuous_subtypeVal

/-- A set varies at a coordinate if its corresponding projection is nondegenerate. -/
def Varies (K : Set Space) (i : ℕ) := (coord i '' K).Nontrivial

theorem Varies.of_ne (hx : x ∈ K) (hy : y ∈ K) (hne : x.val i ≠ y.val i) :
    Varies K i := ⟨_, mem_image_of_mem _ hx, _, mem_image_of_mem _ hy, hne⟩

/-- When a subcontinuum varies at a coordinate it contains the copy of every
nonbase value of its projection on that sheet. -/
theorem sheet_mem (hK : IsPreconnected K) (hi : Varies K i)
    {t} (ht : t ∈ coord i '' K) (hne : t ≠ base) : sheet i t ∈ K := by
  classical
  obtain ⟨x, hx, rfl⟩ := ht
  have he : trunc parent_lt (i + 1) x = sheet i (coord i x) := by
    rw [eq_stagePiece_of_active parent_lt (fun n _ ↦ attachment_ne_base n)
      (trunc_mem_finiteStage parent_lt (i + 1) x) (by simpa [trunc, coord] using hne)]
    simp [trunc, sheet, coord]
  rw [← he]
  by_cases h : ∃ j, i < j ∧ x.val j ≠ base
  · let j := Nat.find h
    obtain ⟨hij, hxj⟩ := Nat.find_spec h
    have heq : trunc parent_lt (i + 1) x = trunc parent_lt j x := by
      apply Subtype.ext
      funext n
      by_cases hl : n < i + 1
      · simp [trunc, Nat.lt_succ_iff.mp hl, show n < j from hl.trans_le hij]
      by_cases hr : n < j
      · have hn : x.val n = base := by
          by_contra hne'
          exact Nat.find_min h hr ⟨by omega, hne'⟩
        simp [trunc, Nat.lt_succ_iff.not.mp hl, hr, hn]
      · simp [trunc, Nat.lt_succ_iff.not.mp hl, hr]
    rw [heq, active_trunc hxj]
    obtain ⟨u, ⟨a, ha, rfl⟩, v, ⟨b, hb, rfl⟩, huv⟩ := hi
    by_cases hax : a.val j ≠ base
    · exact crossing hK hx hb hxj fun hbx ↦ huv (active_eq hax hbx hij)
    · exact crossing hK hx ha hxj hax
  · have hs : x ∈ finiteStage (i + 1) := by
      intro n hn
      by_contra hn'
      exact h ⟨n, hn, hn'⟩
    rwa [trunc_eq_self parent_lt hs]

private theorem third_point {A : Set PseudoArcConstruction.Space}
    (ha : IsPreconnected A) (hnt : A.Nontrivial) (a : PseudoArcConstruction.Space) :
    ∃ t ∈ A, t ≠ a ∧ t ≠ base := by
  obtain ⟨x, hx, y, hy, hxy⟩ := hnt
  have hx' : (A ∩ {x}ᶜ).Nonempty := ⟨y, hy, hxy.symm⟩
  have hy' : (A ∩ {y}ᶜ).Nonempty := ⟨x, hx, hxy⟩
  obtain ⟨z, hz, hzx, hzy⟩ := ha _ _ isClosed_singleton.isOpen_compl
    isClosed_singleton.isOpen_compl (by
      intro z _
      by_cases h : z = x
      · exact Or.inr (show z ≠ y by rwa [h])
      · exact Or.inl h) hx' hy'
  change z ≠ x at hzx
  change z ≠ y at hzy
  by_contra! h
  have aux (u) (hu : u ∈ A) : u = a ∨ u = base := or_iff_not_imp_left.mpr (h u hu)
  rcases aux x hx with hc | hc <;> rcases aux y hy with h | h <;>
    rcases aux z hz with h' | h' <;> grind

/-- Two subcontinua meeting only at a point cannot both vary at one
coordinate. Their projections would be nested and lift to a second point. -/
theorem separate_variation (hc : IsCompact K) (hK : IsPreconnected K)
    (hd : IsCompact L) (hL : IsPreconnected L) (hp : p ∈ K) (hp' : p ∈ L)
    (h : ∀ x ∈ K, x ∈ L → x = p) (hk : Varies K i) (hl : Varies L i) : False := by
  have hf := continuous_coord i
  have ha := hK.image _ hf.continuousOn
  have hb := hL.image _ hf.continuousOn
  have hor := PseudoArcConstruction.hasNestedSubcontinua _ _ (hc.image hf) ha (hd.image hf) hb
    ⟨coord i p, mem_image_of_mem _ hp, mem_image_of_mem _ hp'⟩
  have hex : ∃ t ∈ coord i '' K ∩ coord i '' L, t ≠ coord i p ∧ t ≠ base := by
    rcases hor with he | he
    · rw [inter_eq_self_of_subset_left he]
      exact third_point ha hk _
    · rw [inter_eq_self_of_subset_right he]
      exact third_point hb hl _
  obtain ⟨t, ⟨ht, ht'⟩, hne, hb'⟩ := hex
  have he := h _ (sheet_mem hK hk ht hb') (sheet_mem hL hl ht' hb')
  exact hne (by rw [← he]; exact (stagePiece_self parent_lt i t).symm)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0917

end

end _Consolidated_012

-- Source: TbeOp2578/CubeFixedPoint.lean
section _Consolidated_013

/-!
# Tychonoff cubes have the fixed-point property

Every continuous self-map of a Tychonoff cube `[0, 1]^J`, for an arbitrary index type `J`, has a
fixed point (`fixedPointProperty_pi_unitInterval`).

This is the classical fixed-point property of Tychonoff cubes; it is Theorem 4 in P. Koszmider,
Canad. Math. Bull. 35 (1992), derived there from Schauder's theorem for finite subproducts and a
compactness argument for which E. Dyer (1956) is cited. The proof here is the standard reduction
to Brouwer's theorem. Given `f`, for a finite set `S` of coordinates let
`C S` be the closed set of points `x` with `f x i = x i` for every `i ∈ S`. Identifying `[0, 1]^S`
with `[0, 1]^n`, Brouwer's theorem applied to `u ↦ (i ↦ f (ext u) i)`, where `ext u` extends `u`
by `0` off `S`, shows that `C S` is nonempty. The sets `C S` form a family directed by reverse
inclusion (`C (S ∪ T) ⊆ C S ∩ C T`) in a compact space, so they have a common point, which is a
fixed point of `f`. The result is classical and not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.CompleteInvariance

open Set

/-- Brouwer's theorem for `[0, 1]^S` with `S` a finite set of coordinates. -/
theorem fixedPointProperty_finset_unitInterval {J : Type*} (S : Finset J) :
    FixedPointProperty (S → unitInterval) := by
  have := PolishSpaces.fixedPointProperty_fin_unitInterval S.card
  exact Homeomorph.fixedPointProperty_of_homeomorph
    (Homeomorph.piCongrLeft (Y := fun _ : S ↦ unitInterval) S.equivFin.symm)

/-- **Tychonoff cubes have the fixed-point property** (Dyer): every continuous self-map of
`[0, 1]^J` has a fixed point. -/
theorem fixedPointProperty_pi_unitInterval (J : Type*) :
    FixedPointProperty (J → unitInterval) := by
  classical
  refine ⟨fun f hf ↦ ?_⟩
  let C : Finset J → Set (J → unitInterval) := fun S ↦ {x | ∀ i ∈ S, f x i = x i}
  have hCcl : ∀ S, IsClosed (C S) := fun S ↦ by
    simp only [C, ofPred_forall]
    exact isClosed_biInter fun i _ ↦
      isClosed_eq ((continuous_apply i).comp hf) (continuous_apply i)
  have hCne : ∀ S, (C S).Nonempty := by
    intro S
    let ext : (S → unitInterval) → J → unitInterval :=
      fun u j ↦ if h : j ∈ S then u ⟨j, h⟩ else 0
    have hext : Continuous ext := continuous_pi fun j ↦ by
      by_cases h : j ∈ S
      · simpa [ext, h] using continuous_apply (⟨j, h⟩ : S)
      · simpa [ext, h] using continuous_const
    obtain ⟨u, hu⟩ := (fixedPointProperty_finset_unitInterval S).out
      (fun u i ↦ f (ext u) i)
      (continuous_pi fun i ↦ (continuous_apply (i : J)).comp (hf.comp hext))
    refine ⟨ext u, fun i hi ↦ ?_⟩
    have := congrFun hu ⟨i, hi⟩
    simpa [ext, hi] using this
  have hdir : Directed (· ⊇ ·) C := fun S T ↦
    ⟨S ∪ T, fun x hx i hi ↦ hx i (Finset.mem_union_left T hi),
      fun x hx i hi ↦ hx i (Finset.mem_union_right S hi)⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed C hdir hCne
    (fun S ↦ (hCcl S).isCompact) hCcl
  refine ⟨x, funext fun i ↦ ?_⟩
  exact (mem_iInter.1 hx {i}) i (Finset.mem_singleton_self i)

end TopologyByExample.CompleteInvariance

end

end _Consolidated_013

-- Source: TbeOp2578/Perturbation.lean
section _Consolidated_014

/-!
# A perturbation lemma for fixed points in Tychonoff cubes

Let `I = [0, 1]` and suppose the cube `J → I` has the fixed-point property. Let
`H : (J → I) → (J → I) → (J → I)` be jointly continuous, viewed as a family of self-maps `H z` of
the cube indexed by `z`. If a parameter `w` lies in the closure of two sets `Z₀` and `Z₁` such
that every fixed point of `H z` has coordinate `α` equal to `0` for `z ∈ Z₀` and equal to `1` for
`z ∈ Z₁`, then `H w` has a fixed point whose coordinate `α` is neither `0` nor `1`
(`false_of_perturbation` derives a contradiction from the opposite assumption).

The proof is a "continuity of fixed points" argument. On the compact slab `K` of points whose
coordinate `α` lies in `[1/4, 3/4]`, the map `H w` moves every point, and a finite subcover yields
finitely many coordinates and an `ε > 0` such that each point of `K` is moved by more than `2ε` in
one of these coordinates. By uniform convergence of `H z` to `H w` as `z → w`, there are
`z₀ ∈ Z₀` and `z₁ ∈ Z₁` with `H z₀` and `H z₁` within `ε` of `H w` in those coordinates. The map
interpolating between `H z₁` (where coordinate `α` is below `1/4`) and `H z₀` (where it is above
`3/4`) then has no fixed point, against the fixed-point property.

This is the agents' own streamlining of Lemmas 5 and 6 of Koszmider's paper on fixed-point
properties of products (Canad. Math. Bull. 35 (1992)), merging them into one interpolation step
and avoiding metrics on the cube; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompleteInvariance

/-- The cut-off function `t ↦ max 0 (min 1 (3/2 - 2t))`: equal to `1` for `t ≤ 1/4`, to `0` for
`t ≥ 3/4`, continuous, with values in `[0, 1]`. -/
noncomputable def perturbationCutoff (t : ℝ) : ℝ := max 0 (min 1 (3 / 2 - 2 * t))

/-- The cut-off is nonnegative. -/
lemma perturbationCutoff_nonneg (t : ℝ) : 0 ≤ perturbationCutoff t := le_max_left _ _

/-- The cut-off is at most `1`. -/
lemma perturbationCutoff_le_one (t : ℝ) : perturbationCutoff t ≤ 1 :=
  max_le zero_le_one (min_le_left _ _)

/-- The cut-off is continuous. -/
lemma continuous_perturbationCutoff : Continuous perturbationCutoff := by
  unfold perturbationCutoff; fun_prop

/-- The cut-off equals `1` at and below `1/4`. -/
lemma perturbationCutoff_of_le {t : ℝ} (ht : t ≤ 1 / 4) : perturbationCutoff t = 1 := by
  unfold perturbationCutoff
  rw [min_eq_left (by linarith), max_eq_right zero_le_one]

/-- The cut-off equals `0` at and above `3/4`. -/
lemma perturbationCutoff_of_ge {t : ℝ} (ht : 3 / 4 ≤ t) : perturbationCutoff t = 0 := by
  unfold perturbationCutoff
  rw [min_eq_right (by linarith), max_eq_left (by linarith)]

/-- **Perturbation lemma.** Suppose the cube `J → [0, 1]` has the fixed-point property and `H` is
a jointly continuous family of self-maps of the cube. If `w` is in the closure of `Z₀` and of
`Z₁`, every fixed point of `H z` has coordinate `α` equal to `0` for `z ∈ Z₀` and equal to `1`
for `z ∈ Z₁`, then some fixed point of `H w` has coordinate `α` different from `0` and `1`. -/
theorem false_of_perturbation {J : Type*} [FixedPointProperty (J → unitInterval)]
    (α : J) (H : (J → unitInterval) → (J → unitInterval) → (J → unitInterval))
    (hH : Continuous (Function.uncurry H)) (w : J → unitInterval)
    (Z₀ Z₁ : Set (J → unitInterval)) (h₀ : w ∈ closure Z₀) (h₁ : w ∈ closure Z₁)
    (ha₀ : ∀ z ∈ Z₀, ∀ y, H z y = y → y α = 0)
    (ha₁ : ∀ z ∈ Z₁, ∀ y, H z y = y → y α = 1)
    (hb : ∀ y, H w y = y → y α = 0 ∨ y α = 1) : False := by
  classical
  have hev : Continuous fun y : J → unitInterval => ((y α : unitInterval) : ℝ) :=
    continuous_subtypeVal.comp (continuous_apply α)
  have hHz : ∀ z, Continuous (H z) := fun z => hH.comp (Continuous.prodMk_right z)
  -- The compact slab `K` and a finite subcover by "moved in coordinate `i`" sets.
  set K : Set (J → unitInterval) := {y | (1 / 4 : ℝ) ≤ y α ∧ (y α : ℝ) ≤ 3 / 4} with hK
  have hKc : IsCompact K :=
    ((isClosed_le continuous_const hev).inter (isClosed_le hev continuous_const)).isCompact
  let O : J × ℕ → Set (J → unitInterval) :=
    fun p => {y | 1 / ((p.2 : ℝ) + 1) < dist (H w y p.1) (y p.1)}
  have hO : ∀ p, IsOpen (O p) := fun p =>
    isOpen_lt continuous_const (((continuous_apply p.1).comp (hHz w)).dist (continuous_apply p.1))
  have hcover : K ⊆ ⋃ p, O p := by
    intro y hy
    have hne : H w y ≠ y := by
      intro h
      rcases hb y h with h0 | h1
      · have := hy.1; rw [h0] at this; norm_num at this
      · have := hy.2; rw [h1] at this; norm_num at this
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hi)
    exact mem_iUnion.mpr ⟨(i, n), hn⟩
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover O hO hcover
  set N := t.sup Prod.snd
  set ε : ℝ := 1 / (2 * ((N : ℝ) + 1)) with hεdef
  have hε : 0 < ε := by positivity
  have hmoved : ∀ y ∈ K, ∃ p ∈ t, 2 * ε < dist (H w y p.1) (y p.1) := by
    intro y hy
    obtain ⟨p, hp, hyp⟩ := mem_iUnion₂.mp (ht hy)
    refine ⟨p, hp, lt_of_le_of_lt ?_ hyp⟩
    have hle : (p.2 : ℝ) + 1 ≤ N + 1 := by
      have : p.2 ≤ N := Finset.le_sup (f := Prod.snd) hp
      exact_mod_cast Nat.succ_le_succ this
    have h2 : 2 * ε = 1 / ((N : ℝ) + 1) := by
      rw [hεdef]; field_simp
    rw [h2]
    exact one_div_le_one_div_of_le (by positivity) hle
  -- Uniform closeness of `H z` to `H w` in the finitely many relevant coordinates.
  have hunif : ∀ i, ∀ᶠ z in 𝓝 w, ∀ y, dist (H z y i) (H w y i) < ε := by
    intro i
    have hc : Continuous (Function.uncurry fun z y => H z y i) := (continuous_apply i).comp hH
    have hu := Metric.tendstoUniformly_iff.mp
      (Continuous.tendstoUniformly (fun z y => H z y i) hc w) ε hε
    filter_upwards [hu] with z hz y
    rw [dist_comm]; exact hz y
  have hall : ∀ᶠ z in 𝓝 w, ∀ p ∈ t, ∀ y, dist (H z y p.1) (H w y p.1) < ε :=
    (eventually_all_finset t).2 fun p _ => hunif p.1
  obtain ⟨z₀, hz₀, hcl₀⟩ := ((mem_closure_iff_frequently.mp h₀).and_eventually hall).exists
  obtain ⟨z₁, hz₁, hcl₁⟩ := ((mem_closure_iff_frequently.mp h₁).and_eventually hall).exists
  -- The interpolated map.
  let β : (J → unitInterval) → ℝ := fun y => perturbationCutoff (y α)
  have hβ0 : ∀ y, 0 ≤ β y := fun y => perturbationCutoff_nonneg _
  have hβ1 : ∀ y, β y ≤ 1 := fun y => perturbationCutoff_le_one _
  have hmem : ∀ y i, β y * (H z₁ y i : ℝ) + (1 - β y) * (H z₀ y i : ℝ) ∈ unitInterval := by
    intro y i
    have a0 := (H z₁ y i).property.1; have a1 := (H z₁ y i).property.2
    have c0 := (H z₀ y i).property.1; have c1 := (H z₀ y i).property.2
    have b0 := hβ0 y; have b1 := hβ1 y
    constructor <;> nlinarith [mul_nonneg b0 a0, mul_nonneg (sub_nonneg.2 b1) c0,
      mul_nonneg b0 (sub_nonneg.2 a1), mul_nonneg (sub_nonneg.2 b1) (sub_nonneg.2 c1)]
  let g : (J → unitInterval) → (J → unitInterval) :=
    fun y i => ⟨β y * (H z₁ y i : ℝ) + (1 - β y) * (H z₀ y i : ℝ), hmem y i⟩
  have hβc : Continuous β := continuous_perturbationCutoff.comp hev
  have hgc : Continuous g := by
    refine continuous_pi fun i => Continuous.subtype_mk ?_ _
    have h1 : Continuous fun y => (H z₁ y i : ℝ) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp (hHz z₁))
    have h0 : Continuous fun y => (H z₀ y i : ℝ) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp (hHz z₀))
    exact (hβc.mul h1).add ((continuous_const.sub hβc).mul h0)
  obtain ⟨y, hy⟩ := FixedPointProperty.out g hgc
  have hyi : ∀ i, β y * (H z₁ y i : ℝ) + (1 - β y) * (H z₀ y i : ℝ) = y i := fun i =>
    congrArg Subtype.val (congrFun hy i)
  by_cases hlo : (y α : ℝ) < 1 / 4
  · have hβy : β y = 1 := perturbationCutoff_of_le hlo.le
    have hfix : H z₁ y = y := funext fun i => Subtype.ext (by simpa [hβy] using hyi i)
    have := ha₁ z₁ hz₁ y hfix
    rw [this] at hlo; norm_num at hlo
  by_cases hhi : 3 / 4 < (y α : ℝ)
  · have hβy : β y = 0 := perturbationCutoff_of_ge hhi.le
    have hfix : H z₀ y = y := funext fun i => Subtype.ext (by simpa [hβy] using hyi i)
    have := ha₀ z₀ hz₀ y hfix
    rw [this] at hhi; norm_num at hhi
  obtain ⟨p, hp, hfar⟩ := hmoved y ⟨not_lt.mp hlo, not_lt.mp hhi⟩
  have e1 := hcl₁ p hp y
  have e0 := hcl₀ p hp y
  rw [Subtype.dist_eq, Real.dist_eq] at e1 e0 hfar
  rw [← hyi p.1] at hfar
  set a : ℝ := (H z₁ y p.1 : ℝ)
  set c : ℝ := (H z₀ y p.1 : ℝ)
  set d : ℝ := (H w y p.1 : ℝ)
  have b0 := hβ0 y
  have b1 := hβ1 y
  have key : |d - (β y * a + (1 - β y) * c)| ≤ ε := by
    rw [abs_le]
    obtain ⟨e1l, e1r⟩ := abs_lt.mp e1
    obtain ⟨e0l, e0r⟩ := abs_lt.mp e0
    constructor <;> nlinarith [mul_nonneg b0 (sub_nonneg.2 b1)]
  linarith

end TopologyByExample.CompleteInvariance

end

end _Consolidated_014

-- Source: TbeOp4583/PuncturedLoops.lean
section _Consolidated_015

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.PuncturedLoops`
-/

end _Consolidated_015

-- Source: TbeOp4927/Basic.lean
section _Consolidated_016

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.CompactT1HomogeneousInt.Basic`
-/

end _Consolidated_016

-- Source: TbeOp4927/Rigid.lean
section _Consolidated_017

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.CompactT1HomogeneousInt.Rigid`
-/

end _Consolidated_017
