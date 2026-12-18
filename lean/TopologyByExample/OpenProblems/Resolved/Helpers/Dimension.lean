/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.GroupTheory.Index
public import Mathlib.Topology.Algebra.Nonarchimedean.Basic
public import Mathlib.Topology.Algebra.OpenSubgroup
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.LocallyFinite
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.Resolved.Helpers.FreeBoolean
public import Mathlib.Order.CompletePartialOrder
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.Theorems.Consolidated.Dimension

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.Dimension`

Consolidated from 10 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Dimension/CozeroDim.lean
section _Consolidated_001

/-!
# Cozero covering dimension zero is strong zero-dimensionality

The cozero (Katětov–Smirnov) covering dimension `dim₀ X ≤ n`
(`TopologyByExample.OpenProblems.CozeroCoveringDimLe`) is defined as the Čech–Lebesgue covering
dimension of the Stone–Čech compactification `βX`. This file proves
`cozeroCoveringDimLe_zero_iff`: `dim₀ X = 0` exactly when `X` is strongly zero-dimensional
(`TopologyByExample.OpenProblems.StronglyZeroDimensional`: every finite cozero cover has a finite
clopen refinement).

* If `X` is strongly zero-dimensional, shrink a finite open cover of `βX` twice, take Urysohn
  functions, pull them back to `X`, refine there by finitely many disjoint clopen sets, and extend
  the resulting locally constant map `X → Fin m` to `βX`. Its fibres are a disjoint open
  refinement of the original cover.
* Conversely, normalise a finite cozero cover `{fᵢ ≠ 0}` of `X` to a partition of unity
  `|fᵢ| / ∑ⱼ |fⱼ|`, extend it to `βX`, refine the resulting open cover of `βX` by pairwise
  disjoint open (hence clopen) sets, and pull these back to `X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A finite cover by clopen sets can be replaced by a locally constant map to `Fin m` whose
fibres refine it. -/
theorem exists_continuous_fin_of_clopen_cover {m : ℕ} (D : Fin m → Set X)
    (hD : ∀ j, IsClopen (D j)) (hcov : ⋃ j, D j = univ) :
    ∃ Φ : X → Fin m, Continuous Φ ∧ ∀ x, x ∈ D (Φ x) := by
  classical
  have hex : ∀ x, ∃ j, x ∈ D j := fun x => mem_iUnion.1 (hcov ▸ mem_univ x)
  -- the least index of a member containing `x`
  have hmin : ∀ x, ∃ j, x ∈ D j ∧ ∀ l < j, x ∉ D l := by
    intro x
    obtain ⟨j, hj, hmin⟩ := WellFounded.has_min wellFounded_lt {j | x ∈ D j} (hex x)
    exact ⟨j, hj, fun l hl hlD => hmin l hlD hl⟩
  choose Φ hΦ using hmin
  refine ⟨Φ, continuous_discrete_rng.2 fun j => ?_, fun x => (hΦ x).1⟩
  have : Φ ⁻¹' {j} = D j ∩ ⋂ (l : Fin m) (_ : l < j), (D l)ᶜ := by
    ext x
    simp only [mem_preimage, mem_singleton_iff, mem_inter_iff, mem_iInter, mem_compl_iff]
    constructor
    · rintro rfl
      exact ⟨(hΦ x).1, (hΦ x).2⟩
    · rintro ⟨hx, hl⟩
      rcases lt_trichotomy (Φ x) j with h | h | h
      · exact absurd (hΦ x).1 (hl _ h)
      · exact h
      · exact absurd hx ((hΦ x).2 j h)
  rw [this]
  exact (hD j).isOpen.inter (isOpen_biInter_finset' fun l _ => (hD l).compl.isOpen)
where
  isOpen_biInter_finset' {p : Fin m → Prop} {s : Fin m → Set X}
      (h : ∀ l, p l → IsOpen (s l)) : IsOpen (⋂ (l : Fin m) (_ : p l), s l) :=
    isOpen_iInter_of_finite fun l => by
      by_cases hl : p l
      · simpa only [hl, iInter_true] using h l hl
      · simp only [hl, iInter_of_empty, isOpen_univ]

/-- A strongly zero-dimensional space has cozero covering dimension `0`. -/
theorem cozeroCoveringDimLe_zero_of_stronglyZeroDimensional (h : StronglyZeroDimensional X) :
    CozeroCoveringDimLe 0 X := by
  intro k U hUo hUcov
  obtain ⟨W, hWcov, hWo, hWU⟩ :=
    exists_iUnion_eq_closure_subset hUo (fun _ => toFinite _) hUcov
  obtain ⟨V, hVcov, -, hVW⟩ :=
    exists_iUnion_eq_closure_subset hWo (fun _ => toFinite _) hWcov
  have hφ : ∀ i, ∃ φ : C(StoneCech X, ℝ), EqOn φ 0 (W i)ᶜ ∧ EqOn φ 1 (closure (V i)) ∧
      ∀ x, φ x ∈ Icc (0 : ℝ) 1 := fun i =>
    exists_continuous_zero_one_of_isClosed (hWo i).isClosed_compl isClosed_closure
      (disjoint_compl_left_iff_subset.2 (hVW i))
  choose φ hφ0 hφ1 _ using hφ
  let u : C(X, StoneCech X) := ⟨stoneCechUnit, continuous_stoneCechUnit⟩
  have hφW : ∀ i p, φ i p ≠ 0 → p ∈ W i := fun i p hp => by
    by_contra hpW
    exact hp (hφ0 i hpW)
  obtain ⟨m, D, hD, hDcov⟩ := h k (fun i => (φ i).comp u) (by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hVcov ▸ mem_univ (stoneCechUnit x) :
      stoneCechUnit x ∈ ⋃ i, V i)
    refine mem_iUnion.2 ⟨i, ?_⟩
    change φ i (stoneCechUnit x) ≠ 0
    rw [hφ1 i (subset_closure hi)]
    exact one_ne_zero)
  choose idx hidx using fun j => (hD j).2
  obtain ⟨Φ, hΦc, hΦD⟩ := exists_continuous_fin_of_clopen_cover D (fun j => (hD j).1) hDcov
  let Ψ : StoneCech X → Fin m := stoneCechExtend hΦc
  have hΨc : Continuous Ψ := continuous_stoneCechExtend hΦc
  refine ⟨m, fun j => Ψ ⁻¹' {j}, fun j => ⟨(isOpen_discrete _).preimage hΨc, idx j, ?_⟩, ?_, ?_⟩
  · -- the fibre over `j` lies in the closure of the image of `D j`
    have hsub : Ψ ⁻¹' {j} ⊆ closure (Ψ ⁻¹' {j} ∩ range stoneCechUnit) :=
      denseRange_stoneCechUnit.open_subset_closure_inter ((isOpen_discrete _).preimage hΨc)
    refine hsub.trans ((closure_mono ?_).trans (hWU (idx j)))
    rintro _ ⟨hp, x, rfl⟩
    have hΦx : Φ x = j := by
      have := hp
      simp only [mem_preimage, mem_singleton_iff, Ψ, stoneCechExtend_stoneCechUnit] at this
      exact this
    have hx : x ∈ D j := hΦx ▸ hΦD x
    exact hφW _ _ (hidx j hx)
  · exact eq_univ_of_forall fun p => mem_iUnion.2 ⟨Ψ p, rfl⟩
  · intro p
    have : {j : Fin m | p ∈ Ψ ⁻¹' {j}} = {Ψ p} := by
      ext j
      simp only [mem_preimage, mem_singleton_iff, eq_comm, ofPred_eq_eq_singleton]
    rw [this, ncard_singleton]

/-- A space of cozero covering dimension `0` is strongly zero-dimensional. -/
theorem stronglyZeroDimensional_of_cozeroCoveringDimLe_zero (h : CozeroCoveringDimLe 0 X) :
    StronglyZeroDimensional X := by
  intro k f hf
  -- the normalised partition of unity
  let S : X → ℝ := fun x => ∑ j, |f j x|
  have hSpos : ∀ x, 0 < S x := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hf ▸ mem_univ x : x ∈ ⋃ i, {x | f i x ≠ 0})
    exact lt_of_lt_of_le (abs_pos.2 hi)
      (Finset.single_le_sum (fun j _ => abs_nonneg (f j x)) (Finset.mem_univ i))
  have hSc : Continuous S := continuous_finsetSum _ fun j _ => (f j).continuous.abs
  let h' : Fin k → X → ℝ := fun i x => |f i x| / S x
  have hh'c : ∀ i, Continuous (h' i) := fun i =>
    (f i).continuous.abs.div hSc fun x => (hSpos x).ne'
  have hh'mem : ∀ i x, h' i x ∈ Icc (0 : ℝ) 1 := by
    intro i x
    refine ⟨div_nonneg (abs_nonneg _) (hSpos x).le, (div_le_one (hSpos x)).2 ?_⟩
    exact Finset.single_le_sum (fun j _ => abs_nonneg (f j x)) (Finset.mem_univ i)
  let g : Fin k → X → Icc (0 : ℝ) 1 := fun i x => ⟨h' i x, hh'mem i x⟩
  have hgc : ∀ i, Continuous (g i) := fun i => (hh'c i).subtype_mk _
  let G : Fin k → StoneCech X → Icc (0 : ℝ) 1 := fun i => stoneCechExtend (hgc i)
  have hGc : ∀ i, Continuous (G i) := fun i => continuous_stoneCechExtend (hgc i)
  -- the extensions still sum to `1`
  have hsum : ∀ p, ∑ i, (G i p : ℝ) = 1 := by
    have heq : (fun p => ∑ i, (G i p : ℝ)) = fun _ => (1 : ℝ) := by
      refine stoneCech_hom_ext (continuous_finsetSum _ fun i _ =>
        continuous_subtypeVal.comp (hGc i)) continuous_const ?_
      funext x
      simp only [Function.comp_apply, G, stoneCechExtend_stoneCechUnit, g, h']
      rw [← Finset.sum_div, div_self (hSpos x).ne']
    exact fun p => congrFun heq p
  have hGcov : ⋃ i, {p | (G i p : ℝ) ≠ 0} = univ := by
    refine eq_univ_of_forall fun p => ?_
    by_contra hp
    simp only [mem_iUnion, mem_ofPred_eq, not_exists, not_not] at hp
    have := hsum p
    simp only [hp, Finset.sum_const_zero, zero_ne_one] at this
  obtain ⟨m, V, hV, hVcov, hVord⟩ := h k (fun i => {p | (G i p : ℝ) ≠ 0})
    (fun i => isOpen_ne_fun (continuous_subtypeVal.comp (hGc i)) continuous_const) hGcov
  -- the refinement is pairwise disjoint
  have hdisj : ∀ a b p, p ∈ V a → p ∈ V b → a = b := by
    intro a b p ha hb
    by_contra hab
    have hsub : ({a, b} : Set (Fin m)) ⊆ {j | p ∈ V j} := by
      rintro j (rfl | rfl) <;> assumption
    have := (ncard_le_ncard hsub (toFinite _)).trans (hVord p)
    rw [ncard_pair hab] at this
    omega
  have hVclopen : ∀ j, IsClopen (V j) := by
    intro j
    refine ⟨?_, (hV j).1⟩
    have : (V j)ᶜ = ⋃ (l : Fin m) (_ : l ≠ j), V l := by
      ext p
      simp only [mem_compl_iff, mem_iUnion]
      constructor
      · intro hp
        obtain ⟨l, hl⟩ := mem_iUnion.1 (hVcov ▸ mem_univ p : p ∈ ⋃ l, V l)
        exact ⟨l, fun h => hp (h ▸ hl), hl⟩
      · rintro ⟨l, hlj, hl⟩ hp
        exact hlj (hdisj l j p hl hp)
    rw [← isOpen_compl_iff, this]
    exact isOpen_iUnion fun l => isOpen_iUnion fun _ => (hV l).1
  refine ⟨m, fun j => stoneCechUnit ⁻¹' V j,
    fun j => ⟨(hVclopen j).preimage continuous_stoneCechUnit, ?_⟩, ?_⟩
  · obtain ⟨i, hi⟩ := (hV j).2
    refine ⟨i, fun x hx => ?_⟩
    have := hi hx
    simp only [mem_ofPred_eq, G, stoneCechExtend_stoneCechUnit, g, h'] at this
    intro hfx
    apply this
    simp only [hfx, abs_zero, zero_div]
  · rw [← preimage_iUnion, hVcov, preimage_univ]

/-- The cozero covering dimension of `X` is `0` exactly when `X` is strongly zero-dimensional. -/
theorem cozeroCoveringDimLe_zero_iff : CozeroCoveringDimLe 0 X ↔ StronglyZeroDimensional X :=
  ⟨stronglyZeroDimensional_of_cozeroCoveringDimLe_zero,
    cozeroCoveringDimLe_zero_of_stronglyZeroDimensional⟩

end TopologyByExample.Dimension

end
end _Consolidated_001

-- Source: Dimension/StarLindelof.lean
section _Consolidated_002

/-!
# Star-Lindelöf spaces: Lindelöf spaces and discrete families of clopen sets

Two elementary facts about star-Lindelöf spaces (every open cover `𝒰` has a countable set `C`
whose star `St(C, 𝒰)` is the whole space):

* `starLindelofSpace_of_lindelofSpace`: a Lindelöf space is star-Lindelöf (pick a point in each
  member of a countable subcover);
* `not_starLindelofSpace_of_locallyFinite`: a space with an uncountable locally finite family of
  pairwise disjoint nonempty clopen sets is not star-Lindelöf (cover by the family and the
  complement of its union, which is closed by local finiteness; a countable set meets only
  countably many members of the family, so its star misses a member).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologyByExample.OpenProblems

namespace TopologyByExample.StarLindelof

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- A Lindelöf space is star-Lindelöf. -/
theorem starLindelofSpace_of_lindelofSpace [LindelofSpace X] : StarLindelofSpace X := by
  intro 𝒰 hopen hcover
  obtain ⟨𝒱, h𝒱c, h𝒱cov⟩ :=
    isLindelof_univ.elim_countable_subcover (fun U : 𝒰 => (U : Set X))
      (fun U => hopen U U.property) (by rw [← hcover, sUnion_eq_iUnion])
  classical
  let pick : 𝒰 → Set X := fun U => if h : (U : Set X).Nonempty then {h.some} else ∅
  refine ⟨⋃ U ∈ 𝒱, pick U, h𝒱c.biUnion fun U _ => ?_, eq_univ_of_forall fun x => ?_⟩
  · by_cases h : (U : Set X).Nonempty
    · simp only [pick, h, ↓reduceDIte]; exact countable_singleton _
    · simp only [pick, h, ↓reduceDIte]; exact countable_empty
  obtain ⟨U, hU𝒱, hxU⟩ := mem_iUnion₂.1 (h𝒱cov (mem_univ x))
  have hne : (U : Set X).Nonempty := ⟨x, hxU⟩
  refine mem_sUnion.2 ⟨U, ⟨U.property, hne.some, mem_iUnion₂.2 ⟨U, hU𝒱, ?_⟩, hne.some_mem⟩, hxU⟩
  simp only [pick, hne, ↓reduceDIte, mem_singleton_iff]

/-- A space with an uncountable locally finite family of pairwise disjoint nonempty clopen sets is
not star-Lindelöf. -/
theorem not_starLindelofSpace_of_locallyFinite {ι : Type v} [Uncountable ι] {U : ι → Set X}
    (hU : ∀ i, IsClopen (U i)) (hne : ∀ i, (U i).Nonempty) (hdisj : Pairwise (Disjoint on U))
    (hlf : LocallyFinite U) : ¬ StarLindelofSpace X := by
  intro h
  have hclosed : IsClosed (⋃ i, U i) := hlf.isClosed_iUnion fun i => (hU i).1
  obtain ⟨C, hCc, hC⟩ := h (range U ∪ {(⋃ i, U i)ᶜ})
    (by
      rintro V (⟨i, rfl⟩ | hV)
      · exact (hU i).2
      · rw [mem_singleton_iff.1 hV]; exact hclosed.isOpen_compl)
    (eq_univ_of_forall fun x => by
      by_cases hx : x ∈ ⋃ i, U i
      · obtain ⟨i, hi⟩ := mem_iUnion.1 hx
        exact mem_sUnion.2 ⟨U i, Or.inl ⟨i, rfl⟩, hi⟩
      · exact mem_sUnion.2 ⟨_, Or.inr rfl, hx⟩)
  -- only countably many members of the family meet `C`
  have hJ : {i | (C ∩ U i).Nonempty}.Countable := by
    have hsub : {i | (C ∩ U i).Nonempty} ⊆ ⋃ c ∈ C, {i | c ∈ U i} := by
      rintro i ⟨c, hcC, hci⟩
      exact mem_iUnion₂.2 ⟨c, hcC, hci⟩
    refine (hCc.biUnion fun c _ => ?_).mono hsub
    refine Subsingleton.countable fun i hi j hj => ?_
    by_contra hij
    exact disjoint_left.1 (hdisj hij) hi hj
  obtain ⟨i, hi⟩ : ∃ i, i ∉ {i | (C ∩ U i).Nonempty} := by
    by_contra hall
    push Not at hall
    exact not_countable_univ (hJ.mono fun i _ => hall i)
  obtain ⟨y, hy⟩ := hne i
  obtain ⟨V, ⟨hV, hVC⟩, hyV⟩ := mem_sUnion.1 (hC ▸ mem_univ y)
  rcases hV with ⟨j, rfl⟩ | hV
  · have hij : i = j := by
      by_contra hij
      exact disjoint_left.1 (hdisj hij) hy hyV
    subst hij
    exact hi hVC
  · rw [mem_singleton_iff.1 hV] at hyV
    exact hyV (mem_iUnion.2 ⟨i, hy⟩)

end TopologyByExample.StarLindelof

end
end _Consolidated_002

-- Source: Dimension/StronglyZeroDim.lean
section _Consolidated_003

/-!
# Strongly zero-dimensional spaces: retracts and nonarchimedean groups

A space is *strongly zero-dimensional* (`TopologyByExample.OpenProblems.StronglyZeroDimensional`)
if every finite cover by cozero sets has a finite clopen refinement. This file proves:

* `exists_clopen_refinement_of_antitone_setoid`: if a decreasing sequence of partitions into
  open classes is eventually finer than a finite open cover at every point, the cover has a
  refinement by finitely many pairwise disjoint clopen sets, one inside each member.
* `StronglyZeroDimensional.of_retract`: a retract of a strongly zero-dimensional space is
  strongly zero-dimensional.
* `stronglyZeroDimensional_of_isRFactorizableGroup`: an `ℝ`-factorizable nonarchimedean group
  (one whose identity has a neighbourhood base of open subgroups) is strongly zero-dimensional.
  Factor each function of a cozero cover through a second-countable group, pull back a countable
  neighbourhood base of the identity, shrink to open subgroups, and apply the first result to
  their left cosets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension

universe u v

section Refinement

variable {X : Type u}

/-- If `s` is a decreasing sequence of equivalence relations on `X` whose classes are open, and
every point has, at some level, its class inside a member of the finite family `U`, then there are
pairwise disjoint clopen sets `V i ⊆ U i` covering `X`. -/
theorem exists_clopen_refinement_of_antitone_setoid [TopologicalSpace X] {k : ℕ}
    (U : Fin k → Set X) (s : ℕ → Setoid X) (hs : Antitone s)
    (hopen : ∀ n x, IsOpen {y | s n y x}) (hcov : ∀ x, ∃ n i, {y | s n y x} ⊆ U i) :
    ∃ V : Fin k → Set X, (∀ i, IsClopen (V i) ∧ V i ⊆ U i) ∧ (⋃ i, V i = univ) ∧
      Pairwise (fun i j => Disjoint (V i) (V j)) := by
  classical
  -- the least good level of a point, and its class at that level
  let N : X → ℕ := fun x => Nat.find (hcov x)
  let C : X → Set X := fun x => {y | s (N x) y x}
  have hNspec : ∀ x, ∃ i, C x ⊆ U i := fun x => Nat.find_spec (hcov x)
  have hmemC : ∀ x, x ∈ C x := fun x => (s (N x)).refl x
  -- points in the same class at level `N x` have the same class
  have key : ∀ x y, y ∈ C x → C y = C x := by
    intro x y hy
    have hy' : s (N x) y x := hy
    -- the classes of `x` and `y` at level `N x` coincide
    have hcl : ∀ n, s n y x → {z | s n z y} = {z | s n z x} := by
      intro n h
      ext z
      exact ⟨fun hz => (s n).trans hz h, fun hz => (s n).trans hz ((s n).symm h)⟩
    have h1 : N y ≤ N x := Nat.find_min' (hcov y) (by rw [hcl _ hy']; exact hNspec x)
    have hy'' : s (N y) y x := Setoid.le_def.1 (hs h1) hy'
    have h2 : N x ≤ N y :=
      Nat.find_min' (hcov x) (by rw [← hcl _ hy'']; exact hNspec y)
    have hN : N y = N x := le_antisymm h1 h2
    change {z | s (N y) z y} = {z | s (N x) z x}
    rw [hN]
    exact hcl _ hy'
  -- the least index of a member containing the class
  let V : Fin k → Set X := fun i => {x | C x ⊆ U i ∧ ∀ j < i, ¬ C x ⊆ U j}
  have hVsat : ∀ i x y, x ∈ V i → y ∈ C x → y ∈ V i := by
    intro i x y hx hy
    change C y ⊆ U i ∧ ∀ j < i, ¬ C y ⊆ U j
    rw [key x y hy]
    exact hx
  have hVopen : ∀ i, IsOpen (V i) := by
    intro i
    rw [isOpen_iff_mem_nhds]
    intro x hx
    exact Filter.mem_of_superset ((hopen (N x) x).mem_nhds (hmemC x))
      (fun y hy => hVsat i x y hx hy)
  have hVcov : ⋃ i, V i = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi, hmin⟩ := WellFounded.has_min wellFounded_lt {i | C x ⊆ U i} (hNspec x)
    exact mem_iUnion.2 ⟨i, hi, fun j hj hjU => hmin j hjU hj⟩
  have hVdisj : Pairwise (fun i j => Disjoint (V i) (V j)) := by
    intro i j hij
    rw [Set.disjoint_left]
    intro x hxi hxj
    rcases lt_or_gt_of_ne hij with h | h
    · exact hxj.2 i h hxi.1
    · exact hxi.2 j h hxj.1
  refine ⟨V, fun i => ⟨⟨?_, hVopen i⟩, fun x hx => hx.1 (hmemC x)⟩, hVcov, hVdisj⟩
  -- the complement of `V i` is the union of the other members
  have : (V i)ᶜ = ⋃ (j : Fin k) (_ : j ≠ i), V j := by
    ext x
    simp only [mem_compl_iff, mem_iUnion]
    constructor
    · intro hx
      obtain ⟨j, hj⟩ := mem_iUnion.1 (hVcov ▸ mem_univ x : x ∈ ⋃ i, V i)
      exact ⟨j, fun h => hx (h ▸ hj), hj⟩
    · rintro ⟨j, hji, hj⟩ hi
      exact Set.disjoint_left.1 (hVdisj hji) hj hi
  rw [← isOpen_compl_iff, this]
  exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hVopen j

end Refinement

/-- A retract of a strongly zero-dimensional space is strongly zero-dimensional: if `r ∘ s = id`
with `s : Y → X` and `r : X → Y` continuous, and `X` is strongly zero-dimensional, so is `Y`. -/
theorem StronglyZeroDimensional.of_retract {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : StronglyZeroDimensional X) {s : Y → X} {r : X → Y}
    (hs : Continuous s) (hr : Continuous r) (hrs : ∀ y, r (s y) = y) :
    StronglyZeroDimensional Y := by
  intro k f hf
  obtain ⟨m, V, hV, hVcov⟩ := hX k (fun i => (f i).comp ⟨r, hr⟩) (by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hf ▸ mem_univ (r x) : r x ∈ ⋃ i, {y | f i y ≠ 0})
    exact mem_iUnion.2 ⟨i, hi⟩)
  refine ⟨m, fun j => s ⁻¹' V j, fun j => ⟨(hV j).1.preimage hs, ?_⟩, ?_⟩
  · obtain ⟨i, hi⟩ := (hV j).2
    refine ⟨i, fun y hy => ?_⟩
    have := hi hy
    simpa only [ne_eq, mem_ofPred_eq, ContinuousMap.comp_apply, ContinuousMap.coe_mk,
        hrs] using this
  · rw [← preimage_iUnion, hVcov, preimage_univ]

section Groups

variable {G : Type u} [Group G] [TopologicalSpace G]

/-- An `ℝ`-factorizable nonarchimedean group is strongly zero-dimensional. -/
theorem stronglyZeroDimensional_of_isRFactorizableGroup [NonarchimedeanGroup G]
    (hG : IsRFactorizableGroup G) : StronglyZeroDimensional G := by
  classical
  intro k f hf
  -- factor every function of the cover
  have hfac := fun i => hG (f i) (f i).continuous
  choose H _ _ π g hHtop _ hH2 hπ _ hg hfg using hfac
  -- countable neighbourhood bases of the identity in the factors
  have hbasis : ∀ i, ∃ W : ℕ → Set (H i), (𝓝 (1 : H i)).HasAntitoneBasis W := fun i =>
    (𝓝 (1 : H i)).exists_antitone_basis
  choose W hW using hbasis
  -- open subgroups of `G` inside the preimages
  have hO : ∀ i m, ∃ O : OpenSubgroup G, (O : Set G) ⊆ π i ⁻¹' W i m := by
    intro i m
    refine NonarchimedeanGroup.is_nonarchimedean _ ?_
    have : (π i) ⁻¹' W i m ∈ 𝓝 (1 : G) := by
      have h := (hπ i).tendsto (1 : G)
      rw [map_one] at h
      exact h ((hW i).mem m)
    exact this
  choose O hOsub using hO
  -- the decreasing chain of open subgroups
  let P : ℕ → Subgroup G := fun n => ⨅ (i : Fin k) (m : ℕ) (_ : m ≤ n), (O i m : Subgroup G)
  have hPle : ∀ n i m, m ≤ n → P n ≤ (O i m : Subgroup G) := fun n i m hm =>
    (iInf_le _ i).trans ((iInf_le _ m).trans (iInf_le _ hm))
  have hPanti : Antitone P := fun n n' hnn' =>
    le_iInf fun i => le_iInf fun m => le_iInf fun hm => hPle n' i m (hm.trans hnn')
  have hPopen : ∀ n, IsOpen (P n : Set G) := by
    intro n
    refine Subgroup.isOpen_of_mem_nhds _ (g := 1) ?_
    have : (⋂ (i : Fin k) (m ∈ Finset.range (n + 1)), (O i m : Set G)) ⊆ (P n : Set G) := by
      intro x hx
      simp only [mem_iInter, Finset.mem_range] at hx
      simp only [P, Subgroup.coe_iInf, mem_iInter, SetLike.mem_coe]
      intro i m hm
      exact hx i m (Nat.lt_succ_of_le hm)
    refine Filter.mem_of_superset ?_ this
    refine Filter.iInter_mem.2 fun i => (Filter.biInter_finset_mem _).2 fun m _ => ?_
    exact (O i m).isOpen.mem_nhds (O i m).one_mem
  -- the partitions into left cosets
  let s : ℕ → Setoid G := fun n => QuotientGroup.leftRel (P n)
  have hclass : ∀ n x, {y | s n y x} = (fun y => y⁻¹ * x) ⁻¹' (P n : Set G) := by
    intro n x
    ext y
    simp only [mem_ofPred_eq, mem_preimage, SetLike.mem_coe]
    exact QuotientGroup.leftRel_apply
  obtain ⟨V, hV, hVcov, -⟩ := exists_clopen_refinement_of_antitone_setoid
    (fun i => {x | f i x ≠ 0}) s
    (fun n n' h => Setoid.le_def.2 fun {x y} hxy => by
      change (QuotientGroup.leftRel (P n')) x y at hxy
      change (QuotientGroup.leftRel (P n)) x y
      rw [QuotientGroup.leftRel_apply] at hxy ⊢
      exact hPanti h hxy)
    (fun n x => by
      rw [hclass]
      exact (hPopen n).preimage (by fun_prop))
    (by
      intro x
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hf ▸ mem_univ x : x ∈ ⋃ i, {x | f i x ≠ 0})
      -- a neighbourhood of `π i x` on which `g i` does not vanish
      have hgx : g i (π i x) ≠ 0 := by rw [← hfg]; exact hi
      have hnhds : {h : H i | g i h ≠ 0} ∈ 𝓝 (π i x) :=
        (isOpen_ne_fun (hg i) continuous_const).mem_nhds hgx
      have hnhds1 : (fun h => π i x * h) ⁻¹' {h : H i | g i h ≠ 0} ∈ 𝓝 (1 : H i) := by
        have hc : Continuous (fun h : H i => π i x * h) := by fun_prop
        have := hc.tendsto 1
        simp only [mul_one] at this
        exact this hnhds
      obtain ⟨m, hm⟩ := (hW i).mem_iff.1 hnhds1
      refine ⟨m, i, fun y hy => ?_⟩
      rw [hclass] at hy
      -- `y = x * p⁻¹` with `p = y⁻¹ * x ∈ P m`
      have hp : y⁻¹ * x ∈ (O i m : Set G) := hPle m i m le_rfl hy
      have hp' : x⁻¹ * y ∈ (O i m : Set G) := by
        have := (O i m).inv_mem hp
        simpa only [SetLike.mem_coe, mul_inv_rev, inv_inv, OpenSubgroup.mem_toSubgroup] using this
      have hw : π i (x⁻¹ * y) ∈ W i m := hOsub i m hp'
      have := hm hw
      simp only [mem_preimage, mem_ofPred_eq, map_mul, map_inv, mul_inv_cancel_left] at this
      simp only [mem_ofPred_eq, hfg]
      exact this)
  exact ⟨k, V, fun i => ⟨(hV i).1, i, (hV i).2⟩, hVcov⟩

end Groups

end TopologyByExample.Dimension

end
end _Consolidated_003

-- Source: Dimension/RetractObstruction.lean
section _Consolidated_004

/-!
# Dimension obstructions for nonarchimedean groups

Consequences of `stronglyZeroDimensional_of_isRFactorizableGroup` for nonarchimedean groups
(topological groups whose identity has a neighbourhood base of open subgroups):

* subgroups of nonarchimedean groups are nonarchimedean (`nonarchimedeanGroup_subgroup`);
* a Lindelöf nonarchimedean group is strongly zero-dimensional, so has cozero covering dimension
  `0` (`stronglyZeroDimensional_of_lindelofSpace`, `cozeroCoveringDimLe_zero_of_lindelofSpace`);
* if a nonarchimedean group has a retract `Z` that is not strongly zero-dimensional, then the
  group is neither strongly zero-dimensional nor `ℝ`-factorizable
  (`not_stronglyZeroDimensional_of_retract`, `not_isRFactorizableGroup_of_retract`).

The last item is the mechanism behind Sipacheva's non-`ℝ`-factorizable product of
`ℝ`-factorizable groups: there `Z` is a product space of positive cozero dimension. Sipacheva
argues through z-embedded subspaces (Hernández–Sanchis–Tkachenko 2000, Theorem 3.2, and
Charalambous, *Dimension Theory*, Theorem 11.22) and Morita's theorem on products of
second-countable zero-dimensional spaces (1973); those sources were not consulted. For
nonarchimedean groups the direct argument of `stronglyZeroDimensional_of_isRFactorizableGroup`
is used instead.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension

universe u v

variable {G : Type u} [Group G] [TopologicalSpace G]

/-- A subgroup of a nonarchimedean group is nonarchimedean. -/
theorem nonarchimedeanGroup_subgroup [NonarchimedeanGroup G] (H : Subgroup G) :
    NonarchimedeanGroup H where
  is_nonarchimedean U hU := by
    rw [nhds_subtype, Filter.mem_comap] at hU
    obtain ⟨U', hU', hsub⟩ := hU
    obtain ⟨O, hO⟩ := NonarchimedeanGroup.is_nonarchimedean U' (by simpa using hU')
    refine ⟨⟨O.toSubgroup.comap H.subtype, O.isOpen.preimage continuous_subtypeVal⟩, ?_⟩
    intro x hx
    exact hsub (hO hx)

/-- A Lindelöf nonarchimedean group is strongly zero-dimensional. -/
theorem stronglyZeroDimensional_of_lindelofSpace [NonarchimedeanGroup G] [LindelofSpace G] :
    StronglyZeroDimensional G :=
  stronglyZeroDimensional_of_isRFactorizableGroup FreeBoolean.isRFactorizableGroup_of_lindelofSpace

/-- A Lindelöf nonarchimedean group has cozero covering dimension `0`. -/
theorem cozeroCoveringDimLe_zero_of_lindelofSpace [NonarchimedeanGroup G] [LindelofSpace G] :
    CozeroCoveringDimLe 0 G :=
  cozeroCoveringDimLe_zero_iff.2 stronglyZeroDimensional_of_lindelofSpace

/-- A space with a retract that is not strongly zero-dimensional is not strongly
zero-dimensional. -/
theorem not_stronglyZeroDimensional_of_retract {X : Type u} [TopologicalSpace X] {Z : Type v}
    [TopologicalSpace Z] (hZ : ¬ StronglyZeroDimensional Z) {s : Z → X} {r : X → Z}
    (hs : Continuous s) (hr : Continuous r) (hrs : ∀ z, r (s z) = z) :
    ¬ StronglyZeroDimensional X := fun hX => hZ (StronglyZeroDimensional.of_retract hX hs hr hrs)

/-- A nonarchimedean group with a retract that is not strongly zero-dimensional is not
`ℝ`-factorizable. -/
theorem not_isRFactorizableGroup_of_retract [NonarchimedeanGroup G] {Z : Type v}
    [TopologicalSpace Z] (hZ : ¬ StronglyZeroDimensional Z) {s : Z → G} {r : G → Z}
    (hs : Continuous s) (hr : Continuous r) (hrs : ∀ z, r (s z) = z) :
    ¬ IsRFactorizableGroup G := fun hG =>
  not_stronglyZeroDimensional_of_retract hZ hs hr hrs
    (stronglyZeroDimensional_of_isRFactorizableGroup hG)

end TopologyByExample.Dimension

end
end _Consolidated_004

-- Source: Dimension/WageProduct.lean
section _Consolidated_005

/-!
# Wage's product of a Lindelöf zero-dimensional space and a separable metrizable one

For data `d : WageData`, the product `Refined d × d.A` of the refined Cantor space and the
subspace `d.A` of the Cantor space carries the continuous function `wageFun`: on the diagonal it
is the supremum function `sup01`, off the diagonal an inf-convolution of `sup01` at the scale of
the distance of the two coordinates. Its level sets at `1/3` and `2/3` cannot be separated by a
clopen set (`not_exists_isClopen_separating`), so the product is not strongly zero-dimensional
(`not_stronglyZeroDimensional_prod`).

The argument: a clopen separator restricted to the diagonal over `A` splits `A` into two parts
whose `rho`-closures meet in a countable set (the convergent sequences attached to points of `A`
realise every splitting of `D` with uncountable common closure, and a clopen set cannot contain a
point and miss infinitely many terms of its sequence). The complement of the closure of the part
containing the level `2/3` is then a `rho`-open set containing points of height `1/3` and none of
height `2/3`, whose frontier lies in that countable set, contradicting
`not_countable_closure_diff`.

The spaces are those of M. Wage's Example 1 (Proc. Natl. Acad. Sci. USA 75 (1978)). Wage does
not give the proof of this lower bound; the function `wageFun` and the argument above follow a
reconstruction produced by an OpenAI Codex literature run, checked by hand and formalized here,
not a published proof (see `WageExample`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Dimension.Wage

variable (d : WageData)

/-- **Wage's function** on the product of the refined space and the metrizable factor. -/
def wageFun (p : Refined d × d.A) : ℝ := hfun ((toRefined d).symm p.1) p.2.val

theorem continuous_pair : Continuous fun p : Refined d × d.A =>
    ((toRefined d).symm p.1, p.2.val) :=
  ((continuous_toRefined_symm d).comp continuous_fst).prodMk
    (continuous_subtypeVal.comp continuous_snd)

theorem tendsto_sup01_refined {x : ℕ → Bool} (hx : x ∈ d.A) :
    Tendsto (fun y : Refined d => sup01 ((toRefined d).symm y)) (𝓝 (toRefined d x))
      (𝓝 (sup01 x)) := by
  rw [nhds_toRefined_of_mem hx, tendsto_map'_iff]
  refine tendsto_sup.mpr ⟨?_, ?_⟩
  · simp only [Function.comp_def, Equiv.symm_apply_apply, tendsto_pure_left]
    exact fun _ h => mem_of_mem_nhds h
  · rw [tendsto_map'_iff]
    simp only [Function.comp_def, Equiv.symm_apply_apply]
    exact ((@Continuous.tendsto _ _ rho _ _ continuous_sup01_rho x).comp
      (d.seq_tendsto x hx))

theorem continuous_wageFun : Continuous (wageFun d) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨y', x'⟩
  set y := (toRefined d).symm y' with hy
  set x := x'.val with hx
  have hpair : Tendsto (fun p : Refined d × d.A => ((toRefined d).symm p.1, p.2.val))
      (𝓝 (y', x')) (𝓝 (y, x)) := (continuous_pair d).tendsto _
  have hfst : Tendsto (fun p : Refined d × d.A => (toRefined d).symm p.1) (𝓝 (y', x')) (𝓝 y) :=
    (continuous_fst.tendsto _).comp hpair
  have hsnd : Tendsto (fun p : Refined d × d.A => p.2.val) (𝓝 (y', x')) (𝓝 x) :=
    (continuous_snd.tendsto _).comp hpair
  by_cases hxy : x = y
  · -- the diagonal
    have hxA : x ∈ d.A := x'.property
    have hy'eq : y' = toRefined d x := by rw [hxy, hy, Equiv.apply_symm_apply]
    have hval : wageFun d (y', x') = sup01 x := by
      simp only [wageFun, ← hy, ← hx, hxy, hfun_self]
    rw [ContinuousAt, hval, Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨δ, hδ, hlow⟩ := exists_lt_convS x hε
    have hs : ∀ᶠ p : Refined d × d.A in 𝓝 (y', x'),
        |sup01 ((toRefined d).symm p.1) - sup01 x| < ε := by
      have hft : Tendsto (fun p : Refined d × d.A => p.1) (𝓝 (y', x')) (𝓝 (toRefined d x)) := by
        rw [← hy'eq]; exact continuous_fst.tendsto _
      have := ((tendsto_sup01_refined d hxA).comp hft).eventually
        (Metric.ball_mem_nhds _ hε)
      filter_upwards [this] with p hp
      rwa [Function.comp_apply, Real.dist_eq] at hp
    have hd1 : ∀ᶠ p : Refined d × d.A in 𝓝 (y', x'),
        cdist ((toRefined d).symm p.1) x < δ / 2 := by
      have h := hfst.eventually (eventually_cdist_lt y (half_pos hδ))
      simpa only [← hxy] using h
    have hd2 : ∀ᶠ p : Refined d × d.A in 𝓝 (y', x'), cdist p.2.val x < δ / 2 :=
      hsnd.eventually (eventually_cdist_lt x (half_pos hδ))
    filter_upwards [hs, hd1, hd2] with p hps hp1 hp2
    rw [Real.dist_eq, abs_lt]
    have hup := hfun_le ((toRefined d).symm p.1) p.2.val
    rw [abs_lt] at hps
    refine ⟨?_, by simp only [wageFun]; linarith⟩
    simp only [wageFun, hfun]
    split_ifs with he
    · rw [he]; linarith
    · have ht := cdist_pos he
      have htri := cdist_triangle p.2.val x ((toRefined d).symm p.1)
      rw [cdist_comm x] at htri
      have := hlow ((toRefined d).symm p.1) _ (by linarith) ht (by linarith)
      linarith
  · -- off the diagonal
    have hev : ∀ᶠ p : Refined d × d.A in 𝓝 (y', x'),
        wageFun d p = convS (cdist p.2.val ((toRefined d).symm p.1)) ((toRefined d).symm p.1) := by
      have hne : ∀ᶠ p : Refined d × d.A in 𝓝 (y', x'), p.2.val ≠ (toRefined d).symm p.1 :=
        hpair.eventually (isOpen_ne_fun continuous_snd continuous_fst |>.mem_nhds
          (show (y, x).2 ≠ (y, x).1 from hxy))
      filter_upwards [hne] with p hp
      simp only [wageFun, hfun, hp, ↓reduceIte]
    have hval : wageFun d (y', x') = convS (cdist x y) y := by
      simp only [wageFun, ← hy, ← hx, hfun, hxy, ↓reduceIte]
    rw [ContinuousAt, hval]
    refine Tendsto.congr' (EventuallyEq.symm hev) ?_
    refine tendsto_convS (cdist_pos hxy) ?_ hfst
    exact (continuous_cdist.tendsto (x, y)).comp (hsnd.prodMk_nhds hfst)

/-! ### No clopen separation -/

theorem tendsto_diag_seq {x : ℕ → Bool} (hx : x ∈ d.A) :
    Tendsto (fun m => (toRefined d (d.seq x m),
      (⟨d.seq x m, d.D_subset (d.seq_mem x hx m)⟩ : d.A))) atTop
      (𝓝 (toRefined d x, (⟨x, hx⟩ : d.A))) := by
  refine (tendsto_toRefined_seq hx).prodMk_nhds ?_
  rw [tendsto_subtype_rng]
  exact (@Continuous.tendsto _ _ rho _ id continuous_id_rho x).comp (d.seq_tendsto x hx)

/-- **Wage's theorem.** The level sets of `wageFun` at `1/3` and `2/3` cannot be separated by a
clopen subset of `Refined d × d.A`. -/
theorem not_exists_isClopen_separating :
    ¬ ∃ V : Set (Refined d × d.A), IsClopen V ∧ wageFun d ⁻¹' {1 / 3} ⊆ V ∧
      Disjoint V (wageFun d ⁻¹' {2 / 3}) := by
  rintro ⟨V, hV, h13, h23⟩
  classical
  let diag : ∀ x, x ∈ d.A → Refined d × d.A := fun x hx => (toRefined d x, ⟨x, hx⟩)
  have hdiag : ∀ x (hx : x ∈ d.A), wageFun d (diag x hx) = sup01 x := by
    intro x hx; simp only [wageFun, Equiv.symm_apply_apply, hfun_self, diag]
  set U := {x | ∃ hx : x ∈ d.A, diag x hx ∈ V} with hUdef
  set U' := {x | ∃ hx : x ∈ d.A, diag x hx ∉ V} with hU'def
  have hev : ∀ x (hx : x ∈ d.A) (O : Set (Refined d × d.A)), IsOpen O → diag x hx ∈ O →
      ∀ᶠ m in atTop, diag (d.seq x m) (d.D_subset (d.seq_mem x hx m)) ∈ O :=
    fun x hx O hO hxO => (tendsto_diag_seq d hx).eventually (hO.mem_nhds hxO)
  have hcl : ∀ x (hx : x ∈ d.A) (S : Set (ℕ → Bool)),
      (∀ᶠ m in atTop, d.seq x m ∈ S) → x ∈ closure[rho] S := fun x hx S hS =>
    @mem_closure_of_tendsto _ rho _ _ _ _ _ _ (d.seq_tendsto x hx) hS
  have hU : U ⊆ closure[rho] (U ∩ d.D) := by
    rintro x ⟨hx, hxV⟩
    refine hcl x hx _ ?_
    filter_upwards [hev x hx V hV.isOpen hxV] with m hm
    exact ⟨⟨_, hm⟩, d.seq_mem x hx m⟩
  have hU' : U' ⊆ closure[rho] (U' ∩ d.D) := by
    rintro x ⟨hx, hxV⟩
    refine hcl x hx _ ?_
    filter_upwards [hev x hx Vᶜ hV.isClosed.isOpen_compl hxV] with m hm
    exact ⟨⟨_, hm⟩, d.seq_mem x hx m⟩
  have hcover : d.A ⊆ U ∪ U' := fun x hx => by
    by_cases h : diag x hx ∈ V
    · exact Or.inl ⟨hx, h⟩
    · exact Or.inr ⟨hx, h⟩
  have hdisj : Disjoint U U' := by
    rw [Set.disjoint_left]
    rintro x ⟨hx, h⟩ ⟨hx', h'⟩
    exact h' h
  have h13' : ∀ x ∈ d.A, sup01 x = 1 / 3 → x ∈ U := fun x hx h =>
    ⟨hx, h13 (by rw [mem_preimage, hdiag, h]; rfl)⟩
  have h23' : ∀ x ∈ d.A, sup01 x = 2 / 3 → x ∈ U' := fun x hx h =>
    ⟨hx, fun hV' => Set.disjoint_left.mp h23 hV' (by rw [mem_preimage, hdiag, h]; rfl)⟩
  apply core d hcover hU hU' h13' h23'
  -- countability of the common closure, through the splittings realised by sequences
  by_contra hunc
  have hsplit : d.D \ (U ∩ d.D) = U' ∩ d.D := by
    ext y
    constructor
    · rintro ⟨hyD, hyU⟩
      rcases hcover (d.D_subset hyD) with h | h
      · exact absurd ⟨h, hyD⟩ hyU
      · exact ⟨h, hyD⟩
    · rintro ⟨hyU', hyD⟩
      exact ⟨hyD, fun h => Set.disjoint_left.mp hdisj h.1 hyU'⟩
  obtain ⟨x, ⟨hxA, -⟩, hfreq⟩ := d.split (U ∩ d.D) inter_subset_right (by rwa [hsplit])
  by_cases hxV : diag x hxA ∈ V
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (hev x hxA V hV.isOpen hxV)
    obtain ⟨m, hm, hmU⟩ := (hfreq N).2
    exact hmU ⟨⟨_, hN m hm⟩, d.seq_mem x hxA m⟩
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (hev x hxA Vᶜ hV.isClosed.isOpen_compl hxV)
    obtain ⟨m, hm, ⟨⟨_, hmV⟩, -⟩⟩ := (hfreq N).1
    exact hN m hm hmV

/-- **The product `Refined d × d.A` is not strongly zero-dimensional.** -/
theorem not_stronglyZeroDimensional_prod :
    ¬ TopologyByExample.OpenProblems.StronglyZeroDimensional (Refined d × d.A) := by
  intro hSZD
  let f : Fin 2 → C(Refined d × d.A, ℝ) := ![⟨fun p => wageFun d p - 1 / 3,
    (continuous_wageFun d).sub continuous_const⟩, ⟨fun p => wageFun d p - 2 / 3,
    (continuous_wageFun d).sub continuous_const⟩]
  have hcov : (⋃ i, {p | f i p ≠ 0}) = univ := by
    refine eq_univ_of_forall fun p => ?_
    simp only [mem_iUnion, mem_ofPred_eq]
    by_cases h : wageFun d p = 1 / 3
    · exact ⟨1, by simp [f, h]; norm_num⟩
    · exact ⟨0, by simpa [f, sub_eq_zero] using h⟩
  obtain ⟨m, W, hW, hWcov⟩ := hSZD 2 f hcov
  classical
  let V := ⋃ j ∈ {j : Fin m | W j ⊆ {p | f 1 p ≠ 0}}, W j
  apply not_exists_isClopen_separating d
  refine ⟨V, ?_, ?_, ?_⟩
  · have := isClopen_biUnion_finset (s := Finset.univ.filter fun j => W j ⊆ {p | f 1 p ≠ 0})
      (fun j _ => (hW j).1)
    simpa [V] using this
  · intro p hp
    rw [mem_preimage, mem_singleton_iff] at hp
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hWcov ▸ mem_univ p)
    refine mem_biUnion (x := j) ?_ hj
    obtain ⟨i, hi⟩ := (hW j).2
    fin_cases i
    · exact absurd (hi hj) (by simp [f, hp])
    · exact hi
  · rw [Set.disjoint_left]
    intro p hp hp'
    rw [mem_preimage, mem_singleton_iff] at hp'
    obtain ⟨j, hj, hpj⟩ := mem_iUnion₂.mp hp
    exact absurd (hj hpj) (by simp [f, hp'])

end TopologyByExample.Dimension.Wage

end
end _Consolidated_005

-- Source: Dimension/PartitionTopology.lean
section _Consolidated_006

/-!
# Partition topologies on free Boolean groups

Let `P` be a family of equivalence relations on a set `X`. For `s ∈ P` the quotient map
`X → X / s` induces a homomorphism `FreeBoolean X →* FreeBoolean (X / s)` whose kernel is the
subgroup `H_s` of the elements meeting every class of `s` in an even number of points. The
*partition topology* `partTopology P` is the coarsest topology making all these homomorphisms
continuous for the discrete topologies on their targets. This file proves:

* `isTopologicalGroup_partTopology` and `nonarchimedeanGroup_partTopology`: it is a group topology
  in which the finite intersections of the subgroups `H_s`, `s ∈ P`, form a neighbourhood base of
  the identity (`nhds_one_partTopology`) consisting of open subgroups.
* `continuous_ι_partTopology`: if the classes of every `s ∈ P` are open in a topology on `X`, the
  generator map is continuous; `t2Space_partTopology`: the topology is Hausdorff as soon as every
  nontrivial element has a nontrivial image under one of the homomorphisms.
* `linTopology_eq_partTopology`: the linear topology is the partition topology of the family of
  all partitions into open sets. Hence the free Boolean group with the linear topology is a
  nonarchimedean group, and it is Lindelöf whenever every finite power of `X` is
  (`lindelofSpace_linFreeBoolean`).
* The *Cantor group* `CantorFreeBoolean`: the free Boolean group over the Cantor set `ℕ → Bool`
  with the partition topology of the partitions `levelSetoid n` ("agree on the first `n`
  coordinates"). It is a Hausdorff, `σ`-compact, second-countable nonarchimedean group, in which
  the Cantor set sits continuously (`continuous_ιK`). Distinct sequences differ at a coordinate,
  so a finite set of sequences is separated by some `levelSetoid n`; the group is the union of the
  continuous images of the compact powers of the Cantor set under the word maps; and its
  identity has the countable neighbourhood base of the subgroups `H_{levelSetoid n}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace TopologyByExample.FreeBoolean
open scoped Filter

namespace TopologyByExample.Dimension

universe u

variable {X : Type u}

/-! ### Partition topologies -/

/-- If `s` refines `t`, the subgroup `H_s` is contained in `H_t`. -/
theorem partitionSubgroup_mono {s t : Setoid X} (h : s ≤ t) :
    partitionSubgroup s ≤ partitionSubgroup t := by
  intro g hg
  let q : Quotient s → Quotient t :=
    Quotient.lift (Quotient.mk t) fun _ _ hab => Quotient.sound (h hab)
  have hq : (Quotient.mk t : X → Quotient t) = q ∘ Quotient.mk s := rfl
  rw [partitionSubgroup, MonoidHom.mem_ker] at hg ⊢
  rw [hq, map_comp, MonoidHom.comp_apply, hg, map_one]

/-- The partition topology of a family `P` of equivalence relations on `X`: the coarsest topology
on `FreeBoolean X` for which every homomorphism `FreeBoolean X →* FreeBoolean (X / s)` with
`s ∈ P` is continuous for the discrete topology on the target. -/
@[instance_reducible]
def partTopology (P : Set (Setoid X)) : TopologicalSpace (FreeBoolean X) :=
  ⨅ s ∈ P, TopologicalSpace.induced (map (Quotient.mk s)) ⊥

variable {P : Set (Setoid X)}

/-- A partition topology is finer than the topology induced by each of its homomorphisms. -/
theorem partTopology_le_induced {s : Setoid X} (hs : s ∈ P) :
    partTopology P ≤ TopologicalSpace.induced (map (Quotient.mk s)) ⊥ :=
  iInf₂_le s hs

/-- The cosets of the subgroups `H_s`, `s ∈ P`, are open in the partition topology. -/
theorem isOpen_partTopology_coset {s : Setoid X} (hs : s ∈ P) (g : FreeBoolean X) :
    IsOpen[partTopology P] {h | map (Quotient.mk s) h = map (Quotient.mk s) g} :=
  (TopologicalSpace.le_def.1 (partTopology_le_induced hs)) _
    ⟨{map (Quotient.mk s) g}, trivial, rfl⟩

/-- The subgroups `H_s`, `s ∈ P`, are open in the partition topology. -/
theorem isOpen_partTopology_partitionSubgroup {s : Setoid X} (hs : s ∈ P) :
    IsOpen[partTopology P] (partitionSubgroup s : Set (FreeBoolean X)) := by
  have := isOpen_partTopology_coset hs 1
  rw [map_one] at this
  exact this

variable (P) in
/-- A partition topology is a group topology. -/
theorem isTopologicalGroup_partTopology :
    @IsTopologicalGroup (FreeBoolean X) (partTopology P) _ := by
  refine isTopologicalGroup_iInf fun s => isTopologicalGroup_iInf fun _ => ?_
  let _ : TopologicalSpace (FreeBoolean (Quotient s)) := ⊥
  have : DiscreteTopology (FreeBoolean (Quotient s)) := ⟨rfl⟩
  exact isTopologicalGroup_induced (map (Quotient.mk s))

variable (P) in
/-- The neighbourhood filter of the identity in a partition topology is generated by the
subgroups `H_s`, `s ∈ P`. -/
theorem nhds_one_partTopology :
    @nhds (FreeBoolean X) (partTopology P) 1 =
      ⨅ s ∈ P, 𝓟 (partitionSubgroup s : Set (FreeBoolean X)) := by
  rw [partTopology, nhds_iInf]
  refine iInf_congr fun s => ?_
  rw [nhds_iInf]
  refine iInf_congr fun _ => ?_
  let _ : TopologicalSpace (FreeBoolean (Quotient s)) := ⊥
  have : DiscreteTopology (FreeBoolean (Quotient s)) := ⟨rfl⟩
  rw [nhds_induced, nhds_discrete, map_one, ← Filter.principal_singleton, Filter.comap_principal]
  rfl

/-- A set is a neighbourhood of the identity in a partition topology if and only if it contains
the intersection of the subgroups `H_s` over a finite subset of `P`. -/
theorem mem_nhds_one_partTopology {U : Set (FreeBoolean X)} :
    U ∈ @nhds (FreeBoolean X) (partTopology P) 1 ↔
      ∃ I : Set (Setoid X), I.Finite ∧ I ⊆ P ∧
        ⋂ s ∈ I, (partitionSubgroup s : Set (FreeBoolean X)) ⊆ U := by
  rw [nhds_one_partTopology, Filter.mem_biInf_principal]
  rfl

variable (P) in
/-- A partition topology makes the free Boolean group a nonarchimedean group. -/
theorem nonarchimedeanGroup_partTopology :
    @NonarchimedeanGroup (FreeBoolean X) _ (partTopology P) := by
  let _ := partTopology P
  have := isTopologicalGroup_partTopology P
  refine { is_nonarchimedean := fun U hU => ?_ }
  obtain ⟨I, hIf, hIP, hIU⟩ := mem_nhds_one_partTopology.1 hU
  let H : Subgroup (FreeBoolean X) := ⨅ s ∈ I, partitionSubgroup s
  have hH : (H : Set (FreeBoolean X)) = ⋂ s ∈ I, (partitionSubgroup s : Set _) := by
    simp only [Subgroup.coe_iInf, H]
  have hmem : (H : Set (FreeBoolean X)) ∈ 𝓝 (1 : FreeBoolean X) :=
    mem_nhds_one_partTopology.2 ⟨I, hIf, hIP, hH.ge⟩
  exact ⟨⟨H, Subgroup.isOpen_of_mem_nhds H hmem⟩, hH ▸ hIU⟩

/-- If the classes of every `s ∈ P` are open, the generator map is continuous for the partition
topology. -/
theorem continuous_ι_partTopology [TopologicalSpace X] (h : ∀ s ∈ P, IsOpenSetoid s) :
    Continuous[_, partTopology P] (ι : X → FreeBoolean X) := by
  refine continuous_iInf_rng.2 fun s => continuous_iInf_rng.2 fun hsP => ?_
  have hs := h s hsP
  rw [continuous_induced_rng]
  let _ : TopologicalSpace (FreeBoolean (Quotient s)) := ⊥
  have : DiscreteTopology (FreeBoolean (Quotient s)) := ⟨rfl⟩
  refine continuous_discrete_rng.2 fun k => ?_
  by_cases hk : k ∈ range (ι : Quotient s → FreeBoolean (Quotient s))
  · obtain ⟨c, rfl⟩ := hk
    induction c using Quotient.inductionOn with
    | h x =>
      have : (map (Quotient.mk s) ∘ ι) ⁻¹' {ι (Quotient.mk s x)} = {y | s y x} := by
        ext y
        simp only [mem_preimage, Function.comp_apply, map_ι, mem_singleton_iff, ι_inj,
          mem_ofPred_eq]
        exact Quotient.eq
      rw [this]
      exact hs x
  · have : (map (Quotient.mk s) ∘ ι) ⁻¹' {k} = ∅ := by
      ext y
      simp only [mem_preimage, Function.comp_apply, map_ι, mem_singleton_iff,
        mem_empty_iff_false, iff_false]
      exact fun h => hk ⟨_, h⟩
    rw [this]
    exact isOpen_empty

/-- A partition topology is Hausdorff if every nontrivial element has a nontrivial image under
one of the homomorphisms induced by the members of `P`. -/
theorem t2Space_partTopology
    (h : ∀ g : FreeBoolean X, g ≠ 1 → ∃ s ∈ P, map (Quotient.mk s) g ≠ 1) :
    @T2Space (FreeBoolean X) (partTopology P) := by
  let _ := partTopology P
  refine ⟨fun g k hgk => ?_⟩
  obtain ⟨s, hs, hne⟩ := h (g * k) (by
    intro h'
    exact hgk (by rw [← mul_left_cancel_iff (a := g), mul_self, h']))
  refine ⟨_, _, isOpen_partTopology_coset hs g, isOpen_partTopology_coset hs k, rfl, rfl, ?_⟩
  refine Set.disjoint_left.2 fun m hm hm' => hne ?_
  simp only [mem_ofPred_eq] at hm hm'
  rw [map_mul, ← hm, ← hm', mul_self]

/-- The linear topology is the partition topology of the family of all open partitions. -/
theorem linTopology_eq_partTopology [TopologicalSpace X] :
    linTopology X = partTopology {s : Setoid X | IsOpenSetoid s} :=
  rfl

/-! ### The linear topology -/

instance [TopologicalSpace X] : NonarchimedeanGroup (LinFreeBoolean X) :=
  nonarchimedeanGroup_partTopology {s : Setoid X | IsOpenSetoid s}

/-- If every finite power of `X` is Lindelöf, so is the free Boolean group over `X` with the
linear topology. -/
theorem lindelofSpace_linFreeBoolean [TopologicalSpace X]
    (h : ∀ n : ℕ, LindelofSpace (Fin n → X)) : LindelofSpace (LinFreeBoolean X) :=
  have := FreeBoolean.lindelofSpace h
  LindelofSpace.of_continuous_surjective continuous_toLin toLin.surjective

/-! ### The Cantor group -/

/-- The partition of the Cantor set `ℕ → Bool` into the classes of sequences agreeing on the
first `n` coordinates. -/
def levelSetoid (n : ℕ) : Setoid (ℕ → Bool) :=
  Setoid.ker fun (x : ℕ → Bool) (i : Fin n) => x i

/-- Two sequences are related by `levelSetoid n` iff they agree on the first `n` coordinates. -/
theorem levelSetoid_rel_iff {n : ℕ} {x y : ℕ → Bool} :
    levelSetoid n x y ↔ ∀ i < n, x i = y i := by
  change (fun i : Fin n => x i) = (fun i : Fin n => y i) ↔ _
  exact ⟨fun h i hi => congrFun h ⟨i, hi⟩, fun h => funext fun i => h i i.isLt⟩

/-- The classes of `levelSetoid n` are open in the Cantor set. -/
theorem isOpenSetoid_levelSetoid (n : ℕ) : IsOpenSetoid (levelSetoid n) := by
  intro x
  have : {y | levelSetoid n y x} =
      (fun (y : ℕ → Bool) (i : Fin n) => y i) ⁻¹' {fun i : Fin n => x i} := by
    ext y
    exact Iff.rfl
  rw [this]
  exact (isOpen_discrete _).preimage (continuous_pi fun i => continuous_apply _)

/-- A finite set of sequences is separated by some `levelSetoid n`. -/
theorem exists_levelSetoid_injOn (F : Finset (ℕ → Bool)) :
    ∃ n, Set.InjOn (Quotient.mk (levelSetoid n)) (F : Set (ℕ → Bool)) := by
  classical
  have hd : ∀ a b : ℕ → Bool, ∃ i, a ≠ b → a i ≠ b i := fun a b => by
    by_cases hab : a = b
    · exact ⟨0, fun h => absurd hab h⟩
    · obtain ⟨i, hi⟩ := Function.ne_iff.1 hab
      exact ⟨i, fun _ => hi⟩
  choose d hd using hd
  refine ⟨(F ×ˢ F).sup fun p => d p.fst p.snd + 1, fun a ha b hb hab => ?_⟩
  by_contra hne
  have hle : d a b + 1 ≤ (F ×ˢ F).sup fun p => d p.fst p.snd + 1 :=
    Finset.le_sup (f := fun p => d p.fst p.snd + 1) (b := (a, b)) (Finset.mem_product.2 ⟨ha, hb⟩)
  exact hd a b hne (levelSetoid_rel_iff.1 (Quotient.exact hab) _ (by omega))

/-- The free Boolean group over the Cantor set, with the partition topology of the partitions
`levelSetoid n`. -/
def CantorFreeBoolean : Type := FreeBoolean (ℕ → Bool)

namespace CantorFreeBoolean

instance : CommGroup CantorFreeBoolean := inferInstanceAs (CommGroup (FreeBoolean (ℕ → Bool)))

instance instTopologicalSpace : TopologicalSpace CantorFreeBoolean :=
  partTopology (Set.range levelSetoid)

instance : IsTopologicalGroup CantorFreeBoolean :=
  isTopologicalGroup_partTopology _

instance : NonarchimedeanGroup CantorFreeBoolean :=
  nonarchimedeanGroup_partTopology _

instance : T2Space CantorFreeBoolean := by
  classical
  refine t2Space_partTopology fun g hg => ?_
  obtain ⟨n, hinj⟩ := exists_levelSetoid_injOn (support g)
  refine ⟨_, mem_range_self n, fun h => hg ?_⟩
  have := congrArg support h
  rw [support_map hinj, support_one, Finset.image_eq_empty, support_eq_empty] at this
  exact this

end CantorFreeBoolean

/-- The generator map of the Cantor group. -/
def ιK : (ℕ → Bool) → CantorFreeBoolean := ι

theorem continuous_ιK : Continuous ιK :=
  continuous_ι_partTopology fun _ ⟨n, hn⟩ => hn ▸ isOpenSetoid_levelSetoid n

/-- The subgroups `H_{levelSetoid n}` are open in the Cantor group. -/
theorem isOpen_cantor_partitionSubgroup (n : ℕ) :
    IsOpen (X := CantorFreeBoolean)
      (partitionSubgroup (levelSetoid n) : Set (FreeBoolean (ℕ → Bool))) :=
  isOpen_partTopology_partitionSubgroup (mem_range_self n)

/-- The word map `(ℕ → Bool)ⁿ → K`. -/
def wordK (n : ℕ) : (Fin n → (ℕ → Bool)) → CantorFreeBoolean := word n

/-- The word maps into the Cantor group are continuous. -/
theorem continuous_wordK (n : ℕ) : Continuous (wordK n) :=
  show Continuous fun w : Fin n → (ℕ → Bool) => ∏ i, ιK (w i) from
  continuous_finsetProd _ fun i _ => continuous_ιK.comp (continuous_apply i)

namespace CantorFreeBoolean

instance : SigmaCompactSpace CantorFreeBoolean :=
  ⟨⟨fun n => range (wordK n),
    fun n => isCompact_range (continuous_wordK n), iUnion_range_word⟩⟩

/-- The subgroups `H_{levelSetoid n}` generate the neighbourhood filter of the identity of the
Cantor group. -/
theorem nhds_one_eq :
    𝓝 (1 : CantorFreeBoolean) =
      ⨅ n : ℕ, 𝓟 (partitionSubgroup (levelSetoid n) : Set (FreeBoolean (ℕ → Bool))) := by
  rw [show 𝓝 (1 : CantorFreeBoolean) = _ from nhds_one_partTopology (Set.range levelSetoid),
    iInf_range]

instance : (𝓝 (1 : CantorFreeBoolean)).IsCountablyGenerated :=
  nhds_one_eq ▸ Filter.isCountablyGenerated_seq _

instance : SecondCountableTopology CantorFreeBoolean :=
  secondCountableTopology_of_lindelofSpace

end CantorFreeBoolean

end TopologyByExample.Dimension

end
end _Consolidated_006

-- Source: Dimension/WageExample.lean
section _Consolidated_007

/-!
# Two strongly zero-dimensional spaces with a positive-dimensional product

A ZFC example: a Hausdorff zero-dimensional space `wageC₁`, all of whose finite powers are
Lindelöf, and a subspace `wageS₂` of the Cantor space `ℕ → Bool`, whose product is not strongly
zero-dimensional. The construction is M. Wage's Example 1 (Proc. Natl. Acad. Sci. USA 75 (1978),
4671–4672), with T. Przymusiński's `n`-cardinality condition (Topology Proc. 2 (1977), 233–241)
added to the recursion that chooses `wageS₂`, so that all finite powers of `wageC₁` are Lindelöf
(as in O. Sipacheva, arXiv:2207.04961, Lemma 2).

* `wageC₁` is the Cantor space with its topology refined at the points of a Bernstein-type set
  `wageS₂` by convergent-sequence neighbourhoods (`Refined wageData`);
* `wageS₂` carries the subspace topology of the Cantor space, so it is separable metrizable and
  strongly zero-dimensional;
* `not_stronglyZeroDimensional_wage`: `wageC₁ × wageS₂` is not strongly zero-dimensional;
* `lindelofSpace_pi_wageC₁`: every finite power of `wageC₁` is Lindelöf;
* `exists_isTopologicalBasis_wageC₁`: the identity map `wageC₁ → ℕ → Bool` is continuous and
  `wageC₁` has a base of clopen sets that are closed in the Cantor space.

`wageC₁` is Hausdorff, zero-dimensional and Lindelöf by the instances on `Refined`.

## Relation to the literature

Sipacheva's examples (arXiv:2303.08878, arXiv:2507.14889) take their spaces `C₁` and `S₂` from
M. G. Charalambous, *Dimension Theory* (Springer, 2019), Theorem 27.5 and Example 27.8. That book
was not consulted; the spaces here are Wage's instead, and only the properties that Sipacheva's
construction uses are proved for them (`SipachevaSpaces`). Wage's paper describes the construction
and the function on the product, but does not give the proof that the product is not strongly
zero-dimensional. The proof formalized in `WageFrontier`, `WageInfConv`, `WageCore` and
`WageProduct` follows a reconstruction of that argument produced by an OpenAI Codex literature
run, which was checked by hand and then formalized; it is not a transcription of a published
proof.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Dimension.Wage

/-- The refined Cantor space of Wage's example. -/
abbrev wageC₁ : Type := Refined wageData

/-- The separable metrizable factor of Wage's example, a subset of the Cantor space. -/
def wageS₂ : Set (ℕ → Bool) := wageData.A

/-- **The product of Wage's two spaces is not strongly zero-dimensional.** -/
theorem not_stronglyZeroDimensional_wage :
    ¬ TopologyByExample.OpenProblems.StronglyZeroDimensional (wageC₁ × wageS₂) :=
  not_stronglyZeroDimensional_prod wageData

/-- Every finite power of the refined Cantor space is Lindelöf. -/
theorem lindelofSpace_pi_wageC₁ (n : ℕ) : LindelofSpace (Fin n → wageC₁) :=
  lindelofSpace_pi wageData n

/-- The refined Cantor space is finer than the Cantor space and has a base of clopen sets that are
closed in the Cantor space. -/
theorem exists_isTopologicalBasis_wageC₁ :
    Continuous (toRefined wageData).symm ∧ ∃ B : Set (Set wageC₁), IsTopologicalBasis B ∧
      ∀ U ∈ B, IsClopen U ∧ IsClosed ((toRefined wageData).symm '' U) :=
  ⟨continuous_toRefined_symm wageData, exists_isTopologicalBasis_isClosed_cantor wageData⟩

example : T2Space wageC₁ := inferInstance
example : ZeroDimensionalSpace wageC₁ := inferInstance
example : LindelofSpace wageC₁ := inferInstance

end TopologyByExample.Dimension.Wage

end
end _Consolidated_007

-- Source: Dimension/SipachevaPair.lean
section _Consolidated_008

/-!
# Sipacheva's pair of Boolean groups

Let `C₁` be a space with a continuous injection `a : C₁ → ℕ → Bool` into the Cantor space, such
that `C₁` has a base of open sets that are closed for the tree of `a` (every point outside has a
cell disjoint from the set). Let `S₂` be any subset of the Cantor space, with the subspace
topology. Following Sipacheva (arXiv:2303.08878), put

* `G₁ = LinFreeBoolean C₁`, the free Boolean group with the linear topology; `C₁` is a retract of
  `G₁` (`continuous_retractionG₁`, `retractionG₁_ιLin`);
* `K = CantorFreeBoolean`, a σ-compact, second-countable, nonarchimedean Hausdorff group, and its
  subgroup `supportSubgroup S₂` of the elements supported in `S₂`; for nonempty `S₂`, `S₂` is a
  retract of that subgroup (`continuous_retractionS₂`, `retractionS₂_inclS₂`).

Hence `C₁ × S₂` is a retract of `G₁ × supportSubgroup S₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.FreeBoolean

noncomputable section

namespace TopologyByExample.Dimension

universe u

/-! ### The Cantor space as a tree -/

theorem cell_id_eq_cylinder (n : ℕ) (x : ℕ → Bool) : cell id n x = PiNat.cylinder x n := rfl

theorem isOpen_cell_id (n : ℕ) (x : ℕ → Bool) : IsOpen (cell id n x) :=
  PiNat.isOpen_cylinder (fun _ => Bool) x n

theorem treeClosed_cell_id (m : ℕ) (x : ℕ → Bool) : TreeClosed id (cell id m x) := by
  intro y hy
  refine ⟨m, fun z hz hzx => hy ?_⟩
  rw [← cell_eq_of_mem hzx, cell_eq_of_mem hz]
  exact mem_cell_self m y

theorem exists_cell_id_subset {x : ℕ → Bool} {U : Set (ℕ → Bool)} (hU : U ∈ 𝓝 x) :
    ∃ n, cell id n x ⊆ U := by
  obtain ⟨t, ⟨y, n, rfl⟩, hxt, htU⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ => Bool)).mem_nhds_iff.1 hU
  refine ⟨n, ?_⟩
  rw [cell_eq_of_mem (a := id) hxt]
  exact htU

/-- The partition into a cylinder of level `m` and the maximal cells outside it is coarser than
the partition into the cylinders of level `m`. -/
theorem levelSetoid_le_gammaSetoid (m : ℕ) (x : ℕ → Bool) :
    levelSetoid m ≤ gammaSetoid id (treeClosed_cell_id m x) := by
  rw [Setoid.le_def]
  intro z y hzy
  have hzy' : z ∈ cell id m y := fun i hi => levelSetoid_rel_iff.1 hzy i hi
  rw [gammaSetoid_rel_iff]
  by_cases hy : y ∈ cell id m x
  · refine Or.inl ⟨hy, ?_⟩
    rw [← cell_eq_of_mem hy]
    exact hzy'
  · refine Or.inr ⟨hy, ?_⟩
    have hle : gammaLevel (treeClosed_cell_id m x) y ≤ m := by
      by_contra hlt
      push Not at hlt
      obtain ⟨v, hv, hvx⟩ := gammaLevel_min (treeClosed_cell_id m x) hy hlt
      apply hy
      rw [← cell_eq_of_mem hvx, cell_eq_of_mem hv]
      exact mem_cell_self m y
    exact cell_mono hle y hzy'

/-! ### The Cantor group and its support subgroups -/

/-- The elements of the Cantor group supported in `S`. -/
def supportSubgroup (S : Set (ℕ → Bool)) : Subgroup CantorFreeBoolean where
  carrier := {g | ∀ x ∈ support (g : FreeBoolean (ℕ → Bool)), x ∈ S}
  one_mem' := by
    intro x hx
    change x ∈ support (1 : FreeBoolean (ℕ → Bool)) at hx
    simp only [support_one, Finset.notMem_empty] at hx
  mul_mem' := by
    intro g h hg hh x hx
    have := (mem_support_mul (g := (g : FreeBoolean (ℕ → Bool))) (h := h) (x := x)).1 hx
    by_cases hxg : x ∈ support (g : FreeBoolean (ℕ → Bool))
    · exact hg x hxg
    · exact hh x (by tauto)
  inv_mem' := by
    intro g hg
    have : g⁻¹ = g := inv_eq_self (X := ℕ → Bool) g
    rw [this]
    exact hg

/-- The tree retraction of the Cantor group onto the Cantor space. -/
def cantorRetraction (x₀ : ℕ → Bool) : CantorFreeBoolean → ℕ → Bool := treeRetraction id x₀

/-- The tree retraction of the Cantor group is continuous. -/
theorem continuous_cantorRetraction (x₀ : ℕ → Bool) : Continuous (cantorRetraction x₀) := by
  have hγ : ∀ (F : Set (ℕ → Bool)) (hF : F ∈ {F | ∃ m x, F = cell id m x}),
      (partitionSubgroup (gammaSetoid id
        (show TreeClosed id F by obtain ⟨m, x, rfl⟩ := hF; exact treeClosed_cell_id m x)) :
        Set (FreeBoolean (ℕ → Bool))) ∈ 𝓝 (1 : CantorFreeBoolean) := by
    rintro F ⟨m, x, rfl⟩
    refine Filter.mem_of_superset ((isOpen_cantor_partitionSubgroup m).mem_nhds
      (Subgroup.one_mem _)) ?_
    exact partitionSubgroup_mono (levelSetoid_le_gammaSetoid m x)
  exact continuous_treeRetraction (a := id) Function.injective_id x₀ isOpen_cell_id
    {F | ∃ m x, F = cell id m x}
    (fun F hF => by obtain ⟨m, x, rfl⟩ := hF; exact treeClosed_cell_id m x)
    (fun x U hU => by
      obtain ⟨n, hn⟩ := exists_cell_id_subset hU
      exact ⟨cell id n x, ⟨n, x, rfl⟩, mem_cell_self n x, hn⟩)
    (partTopology (Set.range levelSetoid)) (isTopologicalGroup_partTopology _) hγ
    (Filter.mem_of_superset ((isOpen_cantor_partitionSubgroup 0).mem_nhds (Subgroup.one_mem _))
      (partitionSubgroup_mono le_top))

variable {S₂ : Set (ℕ → Bool)}

/-- The inclusion of `S₂` into its support subgroup. -/
def inclS₂ (y : S₂) : supportSubgroup S₂ :=
  ⟨ιK y.val, fun x hx => by
    have : x ∈ support (ι (y.val)) := hx
    rw [support_ι, Finset.mem_singleton] at this
    rw [this]
    exact y.property⟩

theorem continuous_inclS₂ : Continuous (inclS₂ (S₂ := S₂)) :=
  (continuous_ιK.comp continuous_subtypeVal).subtype_mk _

/-- The retraction of the support subgroup onto `S₂`. -/
def retractionS₂ (x₀ : S₂) (g : supportSubgroup S₂) : S₂ :=
  ⟨cantorRetraction x₀.val g.val, by
    unfold cantorRetraction
    rcases treeRetraction_mem_support (a := id) x₀.val (g.val : FreeBoolean (ℕ → Bool)) with h | h
    · exact g.property _ h
    · rw [h]
      exact x₀.property⟩

theorem continuous_retractionS₂ (x₀ : S₂) : Continuous (retractionS₂ x₀) :=
  by
    refine Continuous.subtype_mk ?_ _
    exact (continuous_cantorRetraction x₀.val).comp continuous_subtypeVal

theorem retractionS₂_inclS₂ (x₀ y : S₂) : retractionS₂ x₀ (inclS₂ y) = y :=
  Subtype.ext (treeRetraction_ι (a := id) x₀.val y.val)

/-! ### The group `G₁` -/

variable {C₁ : Type u} [TopologicalSpace C₁] {a : C₁ → ℕ → Bool}

theorem isOpen_cell_of_continuous (hac : Continuous a) (n : ℕ) (x : C₁) :
    IsOpen (cell a n x) :=
  (PiNat.isOpen_cylinder (fun _ => Bool) (a x) n).preimage hac

/-- A space with a continuous injection into the Cantor space is totally separated. -/
theorem totallySeparatedSpace_of_injective (ha : Function.Injective a) (hac : Continuous a) :
    TotallySeparatedSpace C₁ := by
  rw [totallySeparatedSpace_iff_exists_isClopen]
  intro x y hxy
  have hne : a x ≠ a y := fun h => hxy (ha h)
  obtain ⟨i, hi⟩ : ∃ i, a x i ≠ a y i := by
    by_contra h
    push Not at h
    exact hne (funext h)
  refine ⟨{z | a z i = a x i}, ?_, rfl, hi.symm⟩
  have hc : Continuous fun z => a z i := (continuous_apply i).comp hac
  exact ⟨isClosed_eq hc continuous_const, (isOpen_discrete {a x i}).preimage hc⟩

/-- The retraction of `LinFreeBoolean C₁` onto `C₁`. -/
def retractionG₁ (a : C₁ → ℕ → Bool) (x₀ : C₁) : LinFreeBoolean C₁ → C₁ := treeRetraction a x₀

theorem continuous_retractionG₁ (ha : Function.Injective a) (hac : Continuous a) (x₀ : C₁)
    (hbase : ∀ x, ∀ U ∈ 𝓝 x, ∃ F, IsOpen F ∧ TreeClosed a F ∧ x ∈ F ∧ F ⊆ U) :
    Continuous (retractionG₁ a x₀) :=
  continuous_treeRetraction_linTopology ha x₀ (isOpen_cell_of_continuous hac) hbase

omit [TopologicalSpace C₁] in
theorem retractionG₁_ιLin (a : C₁ → ℕ → Bool) (x₀ x : C₁) : retractionG₁ a x₀ (ιLin x) = x :=
  treeRetraction_ι x₀ x

/-! ### The data needed from the spaces -/

/-- The properties of the spaces `C₁` and `S₂ ⊆ ℕ → Bool` used in Sipacheva's examples: `C₁` has
a coarser Cantor tree with a base of tree-closed open sets, all finite powers of `C₁` are
Lindelöf, and `C₁ × S₂` is not strongly zero-dimensional. (Sipacheva takes such spaces from
Charalambous's book; here they are supplied by Wage's example, `Wage.sipachevaSpaces_wage`.) -/
structure SipachevaSpaces (C₁ : Type u) [TopologicalSpace C₁] (S₂ : Set (ℕ → Bool)) : Prop where
  exists_tree : ∃ a : C₁ → ℕ → Bool, Function.Injective a ∧ Continuous a ∧
    ∀ x, ∀ U ∈ 𝓝 x, ∃ F, IsOpen F ∧ TreeClosed a F ∧ x ∈ F ∧ F ⊆ U
  lindelofSpace_pi : ∀ n : ℕ, LindelofSpace (Fin n → C₁)
  not_stronglyZeroDimensional : ¬ OpenProblems.StronglyZeroDimensional (C₁ × S₂)

/-- An empty space is strongly zero-dimensional. -/
theorem stronglyZeroDimensional_of_isEmpty {Y : Type*} [TopologicalSpace Y] [IsEmpty Y] :
    OpenProblems.StronglyZeroDimensional Y :=
  fun _ _ _ => ⟨0, Fin.elim0, fun j => j.elim0, Subsingleton.elim _ _⟩

end TopologyByExample.Dimension

end
end
end _Consolidated_008

-- Source: Dimension/Precompact.lean
section _Consolidated_009

/-!
# Precompactness of the Cantor group and of its subgroups

The Cantor group `CantorFreeBoolean` is the Boolean group of the Cantor set with the group
topology whose neighbourhood base at the identity consists of the subgroups `H_n` of the elements
whose support meets every cylinder of length `n` in an even number of points. This is
O. Sipacheva's group `B^τ(C)` (arXiv:2303.08878, Lemma 5), where the base is indexed by the finite
disjoint clopen covers of the Cantor set. Each `H_n` is the kernel of a homomorphism onto the
finite Boolean group of the `2ⁿ` cylinders, so it has finite index; a topological group with a
neighbourhood base at the identity of subgroups of finite index is precompact, and this property
passes to every subgroup. Hence the Cantor group and all its subgroups, in particular Sipacheva's
`H = supportSubgroup S₂`, are precompact (`isPrecompactGroup_supportSubgroup`).

Sipacheva does not use the word "precompact"; the observation that her base consists of subgroups
of finite index is immediate from her Lemma 5.

## References

* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878 (v2,
  2025), Lemma 5.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.FreeBoolean TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension

universe u

/-- A group has a *finite-index base* if every neighbourhood of the identity contains a subgroup
of finite index. -/
def HasFiniteIndexBase (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ∀ U ∈ 𝓝 (1 : G), ∃ H : Subgroup G, H.FiniteIndex ∧ (H : Set G) ⊆ U

/-- Finitely many left cosets of a subgroup of finite index cover the group. -/
theorem exists_finset_cover_of_finiteIndex {G : Type u} [Group G] (H : Subgroup G)
    [H.FiniteIndex] : ∃ F : Finset G, ⋃ g ∈ F, (fun x => g * x) '' (H : Set G) = univ := by
  classical
  have : Fintype (G ⧸ H) := Fintype.ofFinite _
  refine ⟨Finset.univ.image fun q : G ⧸ H => q.out, eq_univ_of_forall fun x => ?_⟩
  obtain ⟨h, hh⟩ := QuotientGroup.mk_out_eq_mul H x
  refine mem_iUnion₂.2 ⟨(x : G ⧸ H).out, Finset.mem_image_of_mem _ (Finset.mem_univ _),
    h⁻¹, inv_mem h.property, ?_⟩
  simp only [hh, mul_inv_cancel_right]

/-- A topological group with a finite-index base is precompact. -/
theorem HasFiniteIndexBase.isPrecompactGroup {G : Type u} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] (h : HasFiniteIndexBase G) : IsPrecompactGroup G := by
  refine ⟨inferInstance, fun U hU h1 => ?_⟩
  obtain ⟨H, hH, hHU⟩ := h U (hU.mem_nhds h1)
  obtain ⟨F, hF⟩ := exists_finset_cover_of_finiteIndex H
  refine ⟨F, eq_univ_of_forall fun x => ?_⟩
  obtain ⟨g, hg, y, hy, rfl⟩ := mem_iUnion₂.1 (hF ▸ mem_univ x)
  exact mem_iUnion₂.2 ⟨g, hg, y, hHU hy, rfl⟩

/-- A finite-index base passes to subgroups. -/
theorem HasFiniteIndexBase.subgroup {G : Type u} [Group G] [TopologicalSpace G]
    (h : HasFiniteIndexBase G) (S : Subgroup G) : HasFiniteIndexBase S := by
  intro U hU
  rw [nhds_subtype, Filter.mem_comap] at hU
  obtain ⟨V, hV, hVU⟩ := hU
  obtain ⟨H, hH, hHV⟩ := h V (by simpa using hV)
  exact ⟨H.subgroupOf S, inferInstance, fun x hx => hVU (hHV hx)⟩

/-- The free Boolean group of a finite type is finite. -/
theorem finite_freeBoolean (Y : Type u) [Finite Y] : Finite (FreeBoolean Y) :=
  Finite.of_injective (fun g : FreeBoolean Y => (toFinsupp g : Y → ZMod 2))
    (fun _ _ h => toFinsupp_injective (DFunLike.coe_injective h))

/-- The quotient of the Cantor set by `levelSetoid n` is finite. -/
theorem finite_quotient_levelSetoid (n : ℕ) : Finite (Quotient (levelSetoid n)) :=
  Finite.of_injective (fun q : Quotient (levelSetoid n) =>
      Quotient.lift (fun (x : ℕ → Bool) (i : Fin n) => x i) (fun _ _ h => h) q)
    (fun p q h => by
      induction p using Quotient.inductionOn
      induction q using Quotient.inductionOn
      exact Quotient.sound h)

/-- The subgroup `H_n` of the Cantor group has finite index. -/
theorem finiteIndex_partitionSubgroup_levelSetoid (n : ℕ) :
    (partitionSubgroup (levelSetoid n)).FiniteIndex := by
  have := finite_quotient_levelSetoid n
  have := finite_freeBoolean (Quotient (levelSetoid n))
  rw [partitionSubgroup, ← MonoidHom.comap_bot]
  infer_instance

/-- The Cantor group has a finite-index base. -/
theorem CantorFreeBoolean.hasFiniteIndexBase : HasFiniteIndexBase CantorFreeBoolean := by
  intro U hU
  rw [CantorFreeBoolean.nhds_one_eq] at hU
  have hdir : Directed (· ≥ ·) fun n : ℕ =>
      𝓟 (partitionSubgroup (levelSetoid n) : Set (FreeBoolean (ℕ → Bool))) := by
    refine Antitone.directed_ge fun m n hmn => principal_mono.2 ?_
    refine partitionSubgroup_mono fun x y hxy => ?_
    rw [levelSetoid_rel_iff] at hxy ⊢
    exact fun i hi => hxy i (lt_of_lt_of_le hi hmn)
  obtain ⟨n, hn⟩ := (mem_iInf_of_directed hdir _).1 hU
  exact ⟨partitionSubgroup (levelSetoid n), finiteIndex_partitionSubgroup_levelSetoid n, hn⟩

/-- The Cantor group is precompact. -/
theorem CantorFreeBoolean.isPrecompactGroup : IsPrecompactGroup CantorFreeBoolean :=
  CantorFreeBoolean.hasFiniteIndexBase.isPrecompactGroup

/-- Every subgroup of the Cantor group is precompact. -/
theorem isPrecompactGroup_subgroup (S : Subgroup CantorFreeBoolean) : IsPrecompactGroup S :=
  (CantorFreeBoolean.hasFiniteIndexBase.subgroup S).isPrecompactGroup

/-- Sipacheva's group `H = supportSubgroup S₂` is precompact. -/
theorem isPrecompactGroup_supportSubgroup (S₂ : Set (ℕ → Bool)) :
    IsPrecompactGroup (supportSubgroup S₂) :=
  isPrecompactGroup_subgroup _

end TopologyByExample.Dimension

end
end _Consolidated_009

-- Source: Dimension/WageSipacheva.lean
section _Consolidated_010

/-!
# Wage's spaces satisfy the hypotheses of Sipacheva's construction

`sipachevaSpaces_wage`: the refined Cantor space `wageC₁` and the subspace `wageS₂` of the Cantor
space form a `SipachevaSpaces` pair: the identity map to the Cantor space is an injective
continuous tree coding with a base of tree-closed open sets, all finite powers of `wageC₁` are
Lindelöf, and `wageC₁ × wageS₂` is not strongly zero-dimensional.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Dimension.Wage

/-- A set whose image in the Cantor space is closed is tree-closed for the identity coding. -/
theorem treeClosed_of_isClosed_image {F : Set wageC₁}
    (hF : IsClosed ((toRefined wageData).symm '' F)) :
    TreeClosed (toRefined wageData).symm F := by
  intro y hy
  have hny : (toRefined wageData).symm y ∉ (toRefined wageData).symm '' F := by
    rintro ⟨z, hz, he⟩
    exact hy ((toRefined wageData).symm.injective he ▸ hz)
  obtain ⟨N, hN⟩ := mem_nhds_cantor_iff.mp (hF.isOpen_compl.mem_nhds hny)
  refine ⟨N, fun z hz hzF => hN (PiNat.mem_cylinder_iff.mpr hz) ⟨z, hzF, rfl⟩⟩

/-- **Wage's spaces form a pair as required by Sipacheva's free Boolean group construction.** -/
theorem sipachevaSpaces_wage : SipachevaSpaces wageC₁ wageS₂ where
  exists_tree := by
    obtain ⟨hc, B, hB, hBc⟩ := exists_isTopologicalBasis_wageC₁
    refine ⟨(toRefined wageData).symm, (toRefined wageData).symm.injective, hc,
      fun x U hU => ?_⟩
    obtain ⟨F, hFB, hxF, hFU⟩ := hB.mem_nhds_iff.mp hU
    exact ⟨F, (hBc F hFB).1.isOpen, treeClosed_of_isClosed_image (hBc F hFB).2, hxF, hFU⟩
  lindelofSpace_pi := lindelofSpace_pi_wageC₁
  not_stronglyZeroDimensional := not_stronglyZeroDimensional_wage

end TopologyByExample.Dimension.Wage

end
end _Consolidated_010
