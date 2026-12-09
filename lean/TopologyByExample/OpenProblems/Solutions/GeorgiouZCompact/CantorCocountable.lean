/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Theorems.CocountableTopology
public import Mathlib.Topology.MetricSpace.PiNat
public import TopologyByExample.OpenProblems.Solutions.ZCompactOpen

/-!
# The Cantor space refined by the cocountable topology, and `Z`-compact-open topologies

`CantorCocountable` is the Cantor space `ℕ → Bool` with the coarsest topology finer than both the
product topology and the cocountable topology. Its compact sets are finite, but its clopen sets are
clopen in the Cantor space. Consequently, for `Z = Bool` and for
`Z = OnePoint ℕ` (a convergent sequence with its limit), the `Z`-open sets of `CantorCocountable`
are open in the Cantor space, so the whole space is `Z`-compact, while it is not compact. For a
point `a` of `Z` with `{a}` open and any other point `b`, the set of maps with image in `{a}` is
then open for the `Z`-compact-open topology but not for the compact-open topology: a compact-open
neighbourhood of the constant map controls only finitely many points, and a clopen set of the
Cantor space separates them from any other point. This gives positive answers to Question 3.1, and
to parts 10(i) and 11(i), of D. Georgiou, A. Megaritis and K. Papadopoulos (*Admissible topologies
on `C(Y, Z)` and `𝒪_Z(Y)`*, arXiv:1710.06878, read directly; Questions and Answers in General
Topology 32 (2014)); for discrete `Y` the two topologies agree
(`zCompactOpenTopology_eq_of_discrete`), so in Questions 10(i) and 11(i) the answer depends on `Y`.

No published source recording these answers was found. The space and the argument are the agents'
own; they are not claimed to be new, and may well be known or folklore. They have not been checked
by a human. The refinement of a topology by the cocountable sets is classical (compare the
countable complement extension topology of Steen and Seebach, Example 63). The description of the
open sets (`extensionTopology`, `inf_eq_extensionTopology`, `isOpen_iff`) is adapted from
`TopologyByExample.Spaces.CountableComplementExtension`, with the Cantor space in place of `ℝ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.GeorgiouZCompact

/-- The Cantor space with the coarsest topology finer than the product topology and the
cocountable topology. -/
def CantorCocountable : Type := ℕ → Bool

/-- The identity map to the Cantor space. -/
def toCantor : CantorCocountable ≃ (ℕ → Bool) := Equiv.refl _

/-- The coarsest topology finer than the product topology and the cocountable topology. -/
instance : TopologicalSpace CantorCocountable := induced toCantor
  ((inferInstance : TopologicalSpace (ℕ → Bool)) ⊓ TopologyByExample.cocountableTopology (ℕ → Bool))

/-- The topology on `ℕ → Bool` whose open sets are the sets `U \ C`, `U` open, `C` countable. -/
@[instance_reducible]
def extensionTopology : TopologicalSpace (ℕ → Bool) where
  IsOpen s := ∃ U : Set (ℕ → Bool), IsOpen U ∧ ∃ C : Set (ℕ → Bool), C.Countable ∧ s = U \ C
  isOpen_univ := ⟨univ, isOpen_univ, ∅, countable_empty, by simp⟩
  isOpen_inter := by
    rintro _ _ ⟨U, hU, C, hC, rfl⟩ ⟨V, hV, D, hD, rfl⟩
    exact ⟨U ∩ V, hU.inter hV, C ∪ D, hC.union hD, by ext; simp; tauto⟩
  isOpen_sUnion S hS := by
    choose U hU C hC hs using hS
    obtain ⟨T, hTc, hTU⟩ :=
      isOpen_iUnion_countable (fun s : S ↦ U s s.property) fun s ↦ hU s s.property
    refine ⟨⋃ s : S, U s s.property, isOpen_iUnion fun s ↦ hU s s.property,
      (⋃ s : S, U s s.property) \ ⋃₀ S, ((hTc.biUnion fun s _ ↦ hC s s.property).mono ?_), ?_⟩
    · rintro x ⟨hxU, hxS⟩
      rw [← hTU] at hxU
      obtain ⟨s, hsT, hxs⟩ := mem_iUnion₂.1 hxU
      refine mem_iUnion₂.2 ⟨s, hsT, by_contra fun hxC ↦ hxS ⟨s, s.property, ?_⟩⟩
      rw [hs s s.property]
      exact ⟨hxs, hxC⟩
    · ext x
      refine ⟨fun hx ↦ ⟨?_, fun h ↦ h.2 hx⟩, fun hx ↦ by_contra fun h ↦ hx.2 ⟨hx.1, h⟩⟩
      obtain ⟨s, hsS, hxs⟩ := hx
      rw [hs s hsS] at hxs
      exact mem_iUnion.2 ⟨⟨s, hsS⟩, hxs.1⟩

/-- The join of the product and cocountable topologies (in Mathlib's order on topologies, where
finer is smaller, their infimum) is `extensionTopology`. -/
theorem inf_eq_extensionTopology :
    (inferInstance : TopologicalSpace (ℕ → Bool)) ⊓ TopologyByExample.cocountableTopology _ =
      extensionTopology := by
  refine le_antisymm (TopologicalSpace.le_def.2 fun s hs ↦ ?_)
    (le_inf (TopologicalSpace.le_def.2 fun U hU ↦ ⟨U, hU, ∅, countable_empty, by simp⟩)
      (TopologicalSpace.le_def.2 fun s hs ↦ ?_))
  · obtain ⟨U, hU, C, hC, rfl⟩ := hs
    have hC' : IsOpen[TopologyByExample.cocountableTopology (ℕ → Bool)] Cᶜ := fun _ ↦ by
      rwa [compl_compl]
    rw [sdiff_eq]
    exact @IsOpen.inter (ℕ → Bool) (_ ⊓ _) _ _ (TopologicalSpace.le_def.1 inf_le_left U hU)
      (TopologicalSpace.le_def.1 inf_le_right _ hC')
  · rcases s.eq_empty_or_nonempty with rfl | hne
    · exact ⟨∅, isOpen_empty, ∅, countable_empty, by simp⟩
    · exact ⟨univ, isOpen_univ, sᶜ, hs hne, by simp⟩

/-- The open sets are the sets `U \ C` with `U` open in the Cantor space and `C` countable. -/
theorem isOpen_iff {s : Set CantorCocountable} :
    IsOpen s ↔ ∃ U : Set (ℕ → Bool), IsOpen U ∧ ∃ C : Set (ℕ → Bool), C.Countable ∧
      s = toCantor ⁻¹' (U \ C) := by
  have h : IsOpen s ↔ ∃ t, IsOpen[extensionTopology] t ∧ toCantor ⁻¹' t = s := by
    change IsOpen[induced toCantor (_ ⊓ _)] s ↔ _
    rw [inf_eq_extensionTopology]
    rfl
  rw [h]
  constructor
  · rintro ⟨t, ⟨U, hU, C, hC, rfl⟩, rfl⟩
    exact ⟨U, hU, C, hC, rfl⟩
  · rintro ⟨U, hU, C, hC, rfl⟩
    exact ⟨_, ⟨U, hU, C, hC, rfl⟩, rfl⟩

/-- The identity map to the Cantor space is continuous. -/
theorem continuous_toCantor : Continuous toCantor :=
  continuous_def.2 fun U hU ↦ isOpen_iff.2 ⟨U, hU, ∅, countable_empty, by simp⟩

/-- A set with countable complement is open. -/
theorem isOpen_of_countable_compl {s : Set CantorCocountable} (hs : sᶜ.Countable) : IsOpen s :=
  isOpen_iff.2 ⟨univ, isOpen_univ, toCantor.symm ⁻¹' sᶜ, hs.preimage toCantor.symm.injective,
    by ext; simp⟩

/-- Neighbourhoods in the Cantor space are given by cylinders. -/
theorem mem_nhds_cantor {x : ℕ → Bool} {W : Set (ℕ → Bool)} :
    W ∈ 𝓝 x ↔ ∃ n, PiNat.cylinder x n ⊆ W := by
  rw [(PiNat.isTopologicalBasis_cylinders (E := fun _ : ℕ => Bool)).mem_nhds_iff]
  constructor
  · rintro ⟨_, ⟨z, n, rfl⟩, hx, hW⟩
    exact ⟨n, (PiNat.mem_cylinder_iff_eq.1 hx) ▸ hW⟩
  · rintro ⟨n, hn⟩
    exact ⟨_, ⟨x, n, rfl⟩, PiNat.self_mem_cylinder x n, hn⟩

/-- A neighbourhood of a point contains a cylinder minus a countable set. -/
theorem exists_of_mem_nhds {y : CantorCocountable} {s : Set CantorCocountable} (hs : s ∈ 𝓝 y) :
    ∃ n, ∃ N : Set (ℕ → Bool), N.Countable ∧
      ∀ z ∈ PiNat.cylinder (toCantor y) n, z ∉ N → toCantor.symm z ∈ s := by
  obtain ⟨o, hos, ho, hyo⟩ := mem_nhds_iff.1 hs
  obtain ⟨U, hU, C, hC, rfl⟩ := isOpen_iff.1 ho
  obtain ⟨n, hn⟩ := mem_nhds_cantor.1 (hU.mem_nhds hyo.1)
  exact ⟨n, C, hC, fun z hz hzC => hos (show toCantor (toCantor.symm z) ∈ U \ C by
    simpa using And.intro (hn hz) hzC)⟩

/-- Cylinders of the Cantor space are uncountable. -/
theorem not_countable_cylinder (x : ℕ → Bool) (n : ℕ) : ¬ (PiNat.cylinder x n).Countable := by
  intro hc
  have : Countable (PiNat.cylinder x n) := hc.to_subtype
  let g : (ℕ → Bool) → PiNat.cylinder x n := fun w =>
    ⟨fun i => if i < n then x i else w (i - n), PiNat.mem_cylinder_iff.2 fun i hi => by simp [hi]⟩
  have hg : Function.Injective g := by
    intro w w' h
    funext j
    have := congrFun (congrArg Subtype.val h) (j + n)
    simpa [g] using this
  have : Countable (ℕ → Bool) := hg.countable
  have h1 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  rw [← Cardinal.power_def, Cardinal.mk_bool, Cardinal.mk_nat] at h1
  exact (Cardinal.cantor _).not_ge h1

/-- A clopen set of `CantorCocountable` is open in the Cantor space. -/
theorem isOpen_cantor_of_isClopen {C : Set CantorCocountable} (hC : IsClopen C) :
    IsOpen (toCantor.symm ⁻¹' C) := by
  refine isOpen_iff_mem_nhds.2 fun x hx => mem_nhds_cantor.2 ?_
  obtain ⟨n, N, hN, hxN⟩ := exists_of_mem_nhds (hC.isOpen.mem_nhds hx)
  refine ⟨n, fun y hy => by_contra fun hyC => ?_⟩
  obtain ⟨m, M, hM, hyM⟩ := exists_of_mem_nhds (hC.compl.isOpen.mem_nhds hyC)
  have hsub : PiNat.cylinder y (max n m) ⊆ PiNat.cylinder x n := by
    rw [← PiNat.mem_cylinder_iff_eq.1 hy]
    exact PiNat.cylinder_anti y (le_max_left n m)
  obtain ⟨z, hz, hzNM⟩ : ∃ z ∈ PiNat.cylinder y (max n m), z ∉ N ∪ M := by
    by_contra h
    push Not at h
    exact not_countable_cylinder y (max n m) ((hN.union hM).mono h)
  exact hyM z (PiNat.cylinder_anti y (le_max_right n m) hz) (fun h => hzNM (Or.inr h))
    (hxN z (hsub hz) fun h => hzNM (Or.inl h))

/-- A clopen set of `CantorCocountable` is clopen in the Cantor space. -/
theorem isClopen_cantor_of_isClopen {C : Set CantorCocountable} (hC : IsClopen C) :
    IsClopen (toCantor.symm ⁻¹' C) :=
  ⟨isOpen_compl_iff.1 (by simpa using isOpen_cantor_of_isClopen hC.compl),
    isOpen_cantor_of_isClopen hC⟩

/-- Compact subsets of `CantorCocountable` are finite: a countably infinite subset would be
closed and discrete. -/
theorem finite_of_isCompact {K : Set CantorCocountable} (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  let e : ℕ ↪ K := Set.Infinite.natEmbedding K hinf
  let D : Set CantorCocountable := range fun i => (e i : CantorCocountable)
  have hD : D.Countable := countable_range _
  have hcov : K ⊆ ⋃ i, (D \ {(e i : CantorCocountable)})ᶜ := by
    intro y _
    refine mem_iUnion.2 ?_
    by_cases hy : y ∈ D
    · obtain ⟨i, rfl⟩ := hy
      exact ⟨i, fun h => h.2 rfl⟩
    · exact ⟨0, fun h => hy h.1⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover _ (fun i => isOpen_of_countable_compl
    (by rw [compl_compl]; exact hD.mono sdiff_subset)) hcov
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset t
  obtain ⟨i, hi, hji⟩ := mem_iUnion₂.1 (ht (e j).property)
  have hij : (e j : CantorCocountable) = e i := by
    by_contra hne
    exact hji ⟨⟨j, rfl⟩, hne⟩
  exact hj (e.injective (Subtype.ext hij) ▸ hi)

/-! ### Clopen sets and maps -/

/-- A finite set of the Cantor space and a point outside it are separated by a clopen set. -/
theorem exists_isClopen {F : Set (ℕ → Bool)} (hF : F.Finite) {y : ℕ → Bool} (hy : y ∉ F) :
    ∃ C : Set (ℕ → Bool), IsClopen C ∧ F ⊆ C ∧ y ∉ C := by
  have hne : ∀ x ∈ F, ∃ n, x n ≠ y n := fun x hx => by
    by_contra h
    push Not at h
    exact hy (funext h ▸ hx)
  choose! d hd using hne
  have hc : ∀ x, IsClopen {z : ℕ → Bool | z (d x) = x (d x)} := fun x =>
    (isClopen_discrete {x (d x)}).preimage (continuous_apply (d x))
  refine ⟨⋃ x ∈ F, {z | z (d x) = x (d x)},
    ⟨hF.isClosed_biUnion fun x _ => (hc x).isClosed, isOpen_biUnion fun x _ => (hc x).isOpen⟩,
    fun x hx => mem_iUnion₂.2 ⟨x, hx, rfl⟩, ?_⟩
  simp only [mem_iUnion, mem_ofPred_eq, not_exists]
  exact fun x hx h => hd x hx h.symm

/-- The map equal to `a` on a clopen set `C` of the Cantor space and to `b` off it. -/
def indMap {Z : Type} [TopologicalSpace Z] (C : Set (ℕ → Bool)) (hC : IsClopen C) (a b : Z) :
    C(CantorCocountable, Z) where
  toFun y := cond (C.boolIndicator (toCantor y)) a b
  continuous_toFun := (continuous_of_discreteTopology (f := fun t : Bool => cond t a b)).comp
    (((continuous_boolIndicator_iff_isClopen C).2 hC).comp continuous_toCantor)

/-- `indMap` takes the value `a` on `C`. -/
theorem indMap_of_mem {Z : Type} [TopologicalSpace Z] {C : Set (ℕ → Bool)} (hC : IsClopen C)
    (a b : Z) {y : CantorCocountable} (hy : toCantor y ∈ C) : indMap C hC a b y = a := by
  simp [indMap, (Set.mem_iff_boolIndicator (s := C) _).1 hy]

/-- `indMap` takes the value `b` off `C`. -/
theorem indMap_of_notMem {Z : Type} [TopologicalSpace Z] {C : Set (ℕ → Bool)} (hC : IsClopen C)
    (a b : Z) {y : CantorCocountable} (hy : toCantor y ∉ C) : indMap C hC a b y = b := by
  simp [indMap, (Set.notMem_iff_boolIndicator (s := C) _).1 hy]

/-! ### The two topologies on `C(CantorCocountable, Z)` -/

variable {Z : Type} [TopologicalSpace Z]

/-- If every `Z`-open set is open in the Cantor space, the whole space is `Z`-compact. -/
theorem isZCompact_univ
    (hZ : ∀ W ∈ zOpenSets CantorCocountable Z, IsOpen (toCantor.symm ⁻¹' W)) :
    IsZCompact Z (univ : Set CantorCocountable) := by
  intro 𝒰 h𝒰 hcov
  have hcu : IsCompact (univ : Set (ℕ → Bool)) := isCompact_univ
  obtain ⟨b, hb, hbf, hKb⟩ := hcu.elim_finite_subcover_image (b := 𝒰)
    (c := fun U => toCantor.symm ⁻¹' U)
    (fun U hU => hZ U (h𝒰 U hU)) (by
      intro x _
      obtain ⟨U, hU, hxU⟩ := hcov (mem_univ (toCantor.symm x))
      exact mem_iUnion₂.2 ⟨U, hU, hxU⟩)
  refine ⟨hbf.toFinset, fun U hU => hb (by simpa using hU), fun y _ => ?_⟩
  obtain ⟨U, hU, hyU⟩ := mem_iUnion₂.1 (hKb (mem_univ (toCantor y)))
  exact mem_iUnion₂.2 ⟨U, by simpa using hU, by simpa using hyU⟩

/-- Every compact-open neighbourhood of the constant map `a` contains all maps that agree with
`a` on some finite set. -/
theorem exists_finite_of_isOpen (a : Z) {O : Set C(CantorCocountable, Z)} (hO : IsOpen O)
    (ha : ContinuousMap.const _ a ∈ O) :
    ∃ F : Set CantorCocountable, F.Finite ∧
      ∀ f : C(CantorCocountable, Z), (∀ y ∈ F, f y = a) → f ∈ O := by
  rw [ContinuousMap.compactOpen_eq] at hO
  induction hO with
  | basic s hs =>
    obtain ⟨K, hK, U, -, rfl⟩ := hs
    refine ⟨K, finite_of_isCompact hK, fun f hf y hy => ?_⟩
    rw [hf y hy]
    exact ha hy
  | univ => exact ⟨∅, finite_empty, fun _ _ => trivial⟩
  | inter s t _ _ ihs iht =>
    obtain ⟨F, hF, h1⟩ := ihs ha.1
    obtain ⟨G, hG, h2⟩ := iht ha.2
    exact ⟨F ∪ G, hF.union hG, fun f hf =>
      ⟨h1 f fun y hy => hf y (Or.inl hy), h2 f fun y hy => hf y (Or.inr hy)⟩⟩
  | sUnion S _ ih =>
    obtain ⟨s, hs, hcs⟩ := ha
    obtain ⟨F, hF, h⟩ := ih s hs hcs
    exact ⟨F, hF, fun f hf => ⟨s, hs, h f hf⟩⟩

/-- The set of maps with image in `{a}` is not open for the compact-open topology. -/
theorem not_isOpen_compactOpen {a b : Z} (hab : a ≠ b) :
    ¬ IsOpen {f : C(CantorCocountable, Z) | (f : CantorCocountable → Z) '' univ ⊆ {a}} := by
  intro hO
  obtain ⟨F, hF, hFO⟩ := exists_finite_of_isOpen a hO (by rintro _ ⟨y, -, rfl⟩; rfl)
  have : Infinite (ℕ → Bool) :=
    Infinite.of_injective (fun n m => decide (m = n)) fun n n' h => by
      simpa using congrFun h n
  obtain ⟨y, hy⟩ := (hF.image toCantor).infinite_compl.nonempty
  obtain ⟨C, hC, hFC, hyC⟩ := exists_isClopen (hF.image toCantor) hy
  have h := hFO (indMap C hC a b) fun x hx => indMap_of_mem hC a b (hFC ⟨x, hx, rfl⟩)
  have hy' := h ⟨toCantor.symm y, mem_univ _, rfl⟩
  rw [indMap_of_notMem hC a b (by simpa using hyC)] at hy'
  exact hab (mem_singleton_iff.1 hy').symm

/-- **The `Z`-compact-open topology differs from the compact-open topology** on
`C(CantorCocountable, Z)` whenever the `Z`-open sets are open in the Cantor space and `Z` has an
isolated point `a` and a point `b ≠ a`. -/
theorem zCompactOpenTopology_ne
    (hZ : ∀ W ∈ zOpenSets CantorCocountable Z, IsOpen (toCantor.symm ⁻¹' W)) {a b : Z}
    (ha : IsOpen ({a} : Set Z)) (hab : a ≠ b) :
    zCompactOpenTopology CantorCocountable Z ≠ ContinuousMap.compactOpen := by
  intro h
  have hO : IsOpen[zCompactOpenTopology CantorCocountable Z]
      {f : C(CantorCocountable, Z) | (f : CantorCocountable → Z) '' univ ⊆ {a}} :=
    TopologicalSpace.isOpen_generateFrom_of_mem ⟨univ, {a}, isZCompact_univ hZ, ha, rfl⟩
  rw [h] at hO
  exact not_isOpen_compactOpen hab hO

/-! ### `Z = Bool` and `Z = OnePoint ℕ` -/

/-- If `{z}` is clopen in `Z`, the preimage of `z` under a continuous map is clopen in the Cantor
space. -/
theorem isClopen_cantor_preimage_singleton (f : C(CantorCocountable, Z)) {z : Z}
    (hz : IsClopen ({z} : Set Z)) : IsClopen (toCantor.symm ⁻¹' (f ⁻¹' {z})) :=
  isClopen_cantor_of_isClopen (hz.preimage f.continuous)

/-- The `Bool`-open sets of `CantorCocountable` are open in the Cantor space. -/
theorem isOpen_cantor_of_mem_zOpenSets_bool {W : Set CantorCocountable}
    (hW : W ∈ zOpenSets CantorCocountable Bool) : IsOpen (toCantor.symm ⁻¹' W) := by
  obtain ⟨f, U, -, rfl⟩ := hW
  rw [← biUnion_preimage_singleton (⇑f) U, preimage_iUnion₂]
  exact isOpen_biUnion fun b _ =>
    (isClopen_cantor_preimage_singleton f (isClopen_discrete {b})).isOpen

/-- The `OnePoint ℕ`-open sets of `CantorCocountable` are open in the Cantor space. -/
theorem isOpen_cantor_of_mem_zOpenSets_onePoint {W : Set CantorCocountable}
    (hW : W ∈ zOpenSets CantorCocountable (OnePoint ℕ)) : IsOpen (toCantor.symm ⁻¹' W) := by
  obtain ⟨f, U, hU, rfl⟩ := hW
  have hcl : ∀ n : ℕ, IsClopen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := fun n =>
    ⟨isClosed_singleton, by simpa using OnePoint.isOpen_image_coe.2 (isOpen_discrete {n})⟩
  by_cases hinf : (OnePoint.infty : OnePoint ℕ) ∈ U
  · obtain ⟨-, hc⟩ := (OnePoint.isOpen_iff_of_mem hinf).1 hU
    have hfin : ((↑) ⁻¹' U : Set ℕ)ᶜ.Finite := hc.finite_of_discrete
    have : toCantor.symm ⁻¹' (f ⁻¹' U) = (⋃ n ∈ ((↑) ⁻¹' U : Set ℕ)ᶜ,
        toCantor.symm ⁻¹' (f ⁻¹' {(n : OnePoint ℕ)}))ᶜ := by
      ext y
      simp only [mem_preimage, mem_compl_iff, mem_iUnion, mem_singleton_iff, exists_prop,
        not_exists, not_and]
      constructor
      · rintro h n hn heq
        exact hn (heq ▸ h)
      · intro h
        induction hw : f (toCantor.symm y) using OnePoint.rec with
        | infty => exact hinf
        | coe n => exact by_contra fun hn => h n hn hw
    rw [this]
    exact (hfin.isClosed_biUnion fun n _ =>
      (isClopen_cantor_preimage_singleton f (hcl n)).isClosed).isOpen_compl
  · rw [← biUnion_preimage_singleton (⇑f) U, preimage_iUnion₂]
    refine isOpen_biUnion fun z hz => ?_
    induction z using OnePoint.rec with
    | infty => exact absurd hz hinf
    | coe n => exact (isClopen_cantor_preimage_singleton f (hcl n)).isOpen

/-! ### Discrete spaces: the topologies agree -/

/-- For a discrete space `Y` and a space `Z` with an isolated point `a` and a point `b ≠ a`, the
`Z`-compact-open topology on `C(Y, Z)` is the compact-open topology: every subset of `Y` is
`Z`-open. So the relation `t_co ≠ t_co^Z` does not hold for every `Y`. -/
theorem zCompactOpenTopology_eq_of_discrete (Y : Type) [TopologicalSpace Y] [DiscreteTopology Y]
    {a b : Z} (ha : IsOpen ({a} : Set Z)) (hab : a ≠ b) :
    zCompactOpenTopology Y Z = ContinuousMap.compactOpen := by
  classical
  refine ZCompactOpen.zCompactOpenTopology_eq_compactOpen
    (ZCompactOpen.eq_generateFrom_zOpenSets_of_le (TopologicalSpace.le_def.2 fun s _ => ?_))
  let f : C(Y, Z) := ⟨fun y => if y ∈ s then a else b, continuous_of_discreteTopology⟩
  refine TopologicalSpace.isOpen_generateFrom_of_mem ⟨f, {a}, ha, ?_⟩
  ext y
  by_cases hy : y ∈ s <;> simp [f, hy, hab.symm]

end TopologyByExample.OpenProblems.Solutions.GeorgiouZCompact
