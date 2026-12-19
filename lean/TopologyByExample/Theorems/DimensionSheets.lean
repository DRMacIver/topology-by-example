/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitIntervals
public import TopologyByExample.Theorems.SparseTwin032
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Covering.Quotient
import all TopologyByExample.Theorems.CWTorus
import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Tactic.TypeStar

/-!
# Equivariant sheet labels in finite covering dimension

Over a compact closed subset of the base, shrink a finite family of covering
charts to control its order. Choosing representatives for subgroup orbits on
the deck group gives equivariant labels for the sheets in each chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CoverSheetColour

variable {Γ : Type*} [Group Γ]

/-- Choose one representative of each orbit of the left action of the subgroup.
The coefficient expressing a group element in terms of its representative is equivariant. -/
private theorem coefficient (H : Subgroup Γ) :
    ∃ q : Γ → H, ∀ (h : H) g, q (h.val * g) = h * q g := by
  classical
  let pick (s : Set Γ) := if hs : s.Nonempty then hs.choose else 1
  let r (g : Γ) := pick (MulAction.orbit H g)
  have hr (g : Γ) : r g ∈ MulAction.orbit H g := by
    have hs : (MulAction.orbit H g).Nonempty := MulAction.nonempty_orbit g
    unfold r pick
    rw [dite_eq_left hs]
    exact hs.choose_spec
  have hm (g : Γ) : g * (r g)⁻¹ ∈ H := by
    obtain ⟨h, hh⟩ := hr g
    change h.val * g = r g at hh
    rw [← hh, mul_inv_rev, ← mul_assoc, mul_inv_cancel, one_mul]
    exact H.inv_mem h.property
  refine ⟨fun g ↦ ⟨_, hm g⟩, fun h g ↦ ?_⟩
  have he : r (h.val * g) = r g := congrArg pick (MulAction.orbit_smul h g)
  apply Subtype.ext
  change h.val * g * (r (h.val * g))⁻¹ = h.val * (g * (r g)⁻¹)
  rw [he, mul_assoc]

variable {X E : Type*} [TopologicalSpace X] [TopologicalSpace E] [MulAction Γ E]
  {p : E → X}

/-- A continuous invariant map with locally constant equivariant labels over
neighbourhoods of all points in the target. The map need not be open or
surjective, as when projecting a cover of a path component to the whole space. -/
structure LocalLabels (p : E → X) (Γ : Type*) [Group Γ] [MulAction Γ E] : Prop where
  /-- Projection to the target is continuous. -/
  continuous : Continuous p
  /-- Translates have the same projection. -/
  map_smul : ∀ (g : Γ) (e : E), p (g • e) = p e
  /-- A local label distinguishes the translates of each point. -/
  coords : ∀ x : X, ∃ (V : Set X) (c : E → Γ), IsOpen V ∧ x ∈ V ∧
    (∀ e, p e ∈ V → ∀ᶠ d in 𝓝 e, c d = c e) ∧
    ∀ e, p e ∈ V → ∀ g : Γ, c (g • e) = g * c e

/-- A quotient covering has local labels from the sheets of the covering. -/
theorem LocalLabels.of_cover (hp : IsQuotientCoveringMap p Γ) : LocalLabels p Γ :=
  ⟨hp.continuous, fun g _ ↦ hp.map_smul g, CWComplexes.CoverComparison.coords hp⟩

/-- Each open neighbourhood assignment admits a finite open refinement
covering `K`, of order at most `n+1` throughout the ambient space. -/
def BoundedRefinements (K : Set X) (n : ℕ) : Prop :=
  ∀ W : X → Set X, (∀ x, IsOpen (W x)) → (∀ x, x ∈ W x) →
    ∃ (m : ℕ) (T : Fin m → Set X) (r : Fin m → X),
      (∀ i, IsOpen (T i)) ∧ (∀ i, T i ⊆ W (r i)) ∧
      (∀ x ∈ K, ∃ i, x ∈ T i) ∧ ∀ x, {i | x ∈ T i}.ncard ≤ n + 1

/-- Add the complement of the compact closed set before shrinking the cover. -/
theorem boundedRefinements_of_closed {n : ℕ} (hd : CoveringDimLe X n)
    {K : Set X} (hk : IsCompact K) (hc : IsClosed K) : BoundedRefinements K n := by
  classical
  intro W ho hw
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover W ho fun x _ ↦ mem_iUnion.mpr ⟨x, hw x⟩
  let m := Fintype.card s
  let e : Fin m ≃ s := (Fintype.equivFin _).symm
  let V : Fin (m + 1) → Set X := Fin.cons Kᶜ fun i ↦ W (e i)
  have hV : ∀ i, IsOpen (V i) := Fin.cases hc.isOpen_compl fun i ↦ ho (e i)
  have hcov : (⋃ i, V i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ K
    · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hs hx)
      obtain ⟨i, hi⟩ := e.surjective ⟨y, hy⟩
      exact mem_iUnion.mpr ⟨i.succ, show x ∈ W (e i) by rw [hi]; exact hxy⟩
    exact mem_iUnion.mpr ⟨0, hx⟩
  obtain ⟨T, ht, hsub, hfull, hord⟩ := hd _ V hV hcov
  refine ⟨m, fun i ↦ T i.succ, fun i ↦ e i, fun i ↦ ht i.succ, fun i ↦ hsub i.succ, ?_, ?_⟩
  · intro x hx
    obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp hfull x
    exact Fin.cases (fun h ↦ (hsub 0 h hx).elim) (fun i hi ↦ ⟨i, hi⟩) j hj
  · intro x
    refine le_trans ?_ (hord x)
    exact ncard_le_ncard_of_injOn Fin.succ (fun _ hi ↦ hi) (Fin.succ_injective m).injOn

/-- Lift a bounded refinement to invariant opens with locally constant
equivariant subgroup labels. -/
theorem sheets_of_refinements {n : ℕ} (hp : LocalLabels p Γ)
    (H : Subgroup Γ) {K : Set X} (href : BoundedRefinements K n) :
    ∃ (m : ℕ) (U : Fin m → Set E) (a : Fin m → E → H),
      (∀ i, IsOpen (U i)) ∧ (∀ x, p x ∈ K → ∃ i, x ∈ U i) ∧
      (∀ x, {i | x ∈ U i}.ncard ≤ n + 1) ∧
      (∀ i (h : H) x, h • x ∈ U i ↔ x ∈ U i) ∧
      (∀ i (h : H) x, x ∈ U i → a i (h • x) = h * a i x) ∧
      (∀ i (S : Set E), IsPreconnected S → S ⊆ U i → ∀ x ∈ S, ∀ y ∈ S, a i x = a i y) := by
  classical
  obtain ⟨q, hq⟩ := coefficient H
  choose W c ho hw hl he using hp.coords
  obtain ⟨m, T, e, ht, hsub, hfull, hord⟩ := href W ho hw
  let U (i : Fin m) := p ⁻¹' T i
  have hw' (i : Fin m) {x : E} (hx : x ∈ U i) : p x ∈ W (e i) := hsub i hx
  refine ⟨m, U, fun i ↦ q ∘ c (e i), fun i ↦ (ht i).preimage hp.continuous,
    fun x hx ↦ hfull (p x) hx, fun x ↦ hord (p x), ?_, ?_, ?_⟩
  · intro i h x
    change p (h.val • x) ∈ T i ↔ p x ∈ T i
    rw [hp.map_smul]
  · intro i h x hx
    change q (c (e i) (h.val • x)) = h * q (c (e i) x)
    rw [he _ _ (hw' i hx), hq]
  · intro i S hS hSU x hx y hy
    have : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
    have hconst : IsLocallyConstant (fun z : S ↦ c (e i) z.val) := by
      apply (IsLocallyConstant.iff_eventually_eq _).mpr
      exact fun z ↦ continuous_subtypeVal.continuousAt.eventually
        (hl _ _ (hw' i (hSU z.property)))
    exact congrArg q (hconst.apply_eq_of_preconnectedSpace ⟨x, hx⟩ ⟨y, hy⟩)

/-- The inverse image of a compact closed subset of a space of dimension at most `n`
has a finite cover of order at most `n+1` by invariant open sets. Each has equivariant
subgroup labels constant on its preconnected subsets. -/
theorem sheets {n : ℕ} (hd : CoveringDimLe X n) (hp : LocalLabels p Γ)
    (H : Subgroup Γ) {K : Set X} (hk : IsCompact K) (hc : IsClosed K) :
    ∃ (m : ℕ) (U : Fin m → Set E) (a : Fin m → E → H),
      (∀ i, IsOpen (U i)) ∧ (∀ x, p x ∈ K → ∃ i, x ∈ U i) ∧
      (∀ x, {i | x ∈ U i}.ncard ≤ n + 1) ∧
      (∀ i (h : H) x, h • x ∈ U i ↔ x ∈ U i) ∧
      (∀ i (h : H) x, x ∈ U i → a i (h • x) = h * a i x) ∧
      (∀ i (S : Set E), IsPreconnected S → S ⊆ U i → ∀ x ∈ S, ∀ y ∈ S, a i x = a i y) :=
  sheets_of_refinements hp H (boundedRefinements_of_closed hd hk hc)

end TopologyByExample.CoverSheetColour

end

/-! ## Ranks and colours of small singular simplices -/

@[expose] public noncomputable section

open Set Convexity

namespace TopologyByExample.CWComplexes.CyclicChains

variable {E G : Type*} [TopologicalSpace E] [Group G] [MulAction G E] {N : ℕ}

/-- A finite family of invariant open sets, with a locally constant equivariant
colouring on each member. Only the relevant simplices need be covered. -/
structure SheetCover (E G : Type*) [TopologicalSpace E] [Group G] [MulAction G E] (N : ℕ) where
  /-- Number of sets in the family. -/
  m : ℕ
  /-- Inverse images of the chosen open sets on the base. -/
  U : Fin m → Set E
  /-- Sheet labels, with arbitrary values outside the indicated set. -/
  a : Fin m → E → G
  isOpen : ∀ i, IsOpen (U i)
  order : ∀ x, {i | x ∈ U i}.ncard ≤ N + 1
  stable : ∀ i (h : G) x, h • x ∈ U i ↔ x ∈ U i
  equivariant : ∀ i (h : G) x, x ∈ U i → a i (h • x) = h * a i x
  constant : ∀ i (S : Set E), IsPreconnected S → S ⊆ U i → ∀ x ∈ S, ∀ y ∈ S, a i x = a i y

namespace SheetCover

/-- A singular simplex in the covering space. -/
abbrev Simplex (E : Type*) [TopologicalSpace E] (j : ℕ) :=
  C(StdSimplex ℝ (Fin (j + 1)), E)

variable (C : SheetCover E G N) {j k : ℕ}

/-- All cover members containing the entire simplex. -/
def indices (s : Simplex E j) : Set (Fin C.m) := {i | range s ⊆ C.U i}

/-- A simplex is small if it lies in some member of the family. -/
def Small (s : Simplex E j) := (C.indices s).Nonempty

/-- Choose one index for each nonempty index set. -/
def colour (s : Simplex E j) : G := by
  classical
  exact if h : (C.indices s).Nonempty then C.a h.choose (s (.single 0)) else 1

/-- The number of available indices is bounded by the order. -/
theorem rank_le (s : Simplex E j) : (C.indices s).ncard ≤ N + 1 :=
  (ncard_le_ncard (show C.indices s ⊆ {i | s (.single 0) ∈ C.U i} from
    fun _ hi ↦ hi (mem_range_self _)) (toFinite _)).trans (C.order _)

/-- Restriction can only add indices. -/
theorem indices_mono {s : Simplex E j} {t : Simplex E k} (ht : range t ⊆ range s) :
    C.indices s ⊆ C.indices t := fun _ h ↦ ht.trans h

/-- Equal rank on restriction forces equal colour. -/
theorem colour_eq {s : Simplex E j} {t : Simplex E k} (hs : C.Small s)
    (ht : range t ⊆ range s) (he : (C.indices t).ncard ≤ (C.indices s).ncard) :
    C.colour t = C.colour s := by
  classical
  have eq := eq_of_subset_of_ncard_le (C.indices_mono ht) he (toFinite _)
  have ht' : (C.indices t).Nonempty := hs.mono (C.indices_mono ht)
  have same : ht'.choose = (show (C.indices s).Nonempty from hs).choose := by
    have aux : ∀ {I J : Set (Fin C.m)} (_ : I = J) (hi : I.Nonempty) (hj : J.Nonempty),
        hi.choose = hj.choose := by rintro _ _ rfl _ _; rfl
    exact aux eq.symm _ _
  unfold colour
  rw [dite_eq_left ht', dite_eq_left (show (C.indices s).Nonempty from hs), same]
  exact C.constant _ _ (isPreconnected_range s.continuous)
    (show (C.indices s).Nonempty from hs).choose_spec
    _ (ht (mem_range_self _)) _ (mem_range_self _)

variable [ContinuousConstSMul G E]

/-- Translate the simplex without changing the set of available indices. -/
theorem indices_smul (h : G) (s : Simplex E j) : C.indices (h • s) = C.indices s := by
  ext i
  simp only [indices, mem_ofPred_eq, range_subset_iff, ContinuousMap.smul_apply, C.stable]

/-- Colours transform equivariantly on small simplices. -/
theorem colour_smul (h : G) {s : Simplex E j} (hs : C.Small s) :
    C.colour (h • s) = h * C.colour s := by
  classical
  unfold colour
  simp only [C.indices_smul, dite_eq_left (show (C.indices s).Nonempty from hs)]
  exact C.equivariant _ h _ ((show (C.indices s).Nonempty from hs).choose_spec
    (mem_range_self _))

end SheetCover

end TopologyByExample.CWComplexes.CyclicChains

end

/-! ## Covering finite supports -/

public section

open Set Topology Convexity

namespace TopologyByExample.CWComplexes.CyclicChains

universe u

variable {E X Γ : Type u} [TopologicalSpace E] [TopologicalSpace X] [Group Γ]
  [MulAction Γ E] {p : E → X} {n : ℕ}

/-- The simplex domain is compact and sequential, so separation of closed points
from closed discrete sets together with closed specialisations suffices. -/
theorem compact_simplex_closure (hs : OrbitIntervals.SeparatesClosedPoints X)
    (pts : ∀ x : X, ∃ y : X, IsClosed ({y} : Set X) ∧ x ⤳ y)
    (j : ℕ) (s : SheetCover.Simplex X j) : IsCompact (closure (range s)) := by
  have := (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (j + 1))).firstCountableTopology
  exact OrbitIntervals.compact_closure_of_sequential hs s.continuous (fun x _ ↦ pts x)

/-- A single finite invariant family covers all support simplices through degree
`n+1` and has order at most `n+1` everywhere in the covering space. -/
theorem support_cover (hd : CoveringDimLe X n) (hp : CoverSheetColour.LocalLabels p Γ)
    (H : Subgroup Γ)
    (hc : ∀ j : ℕ, ∀ s : SheetCover.Simplex X j, IsCompact (closure (range s)))
    (z : ∀ j, ConcreteChain ℤ E j) :
    ∃ C : SheetCover E H n, ∀ j ≤ n + 1, ∀ s ∈ (z j).support, ∀ y, ∃ i, s y ∈ C.U i := by
  let f : C(E, X) := ⟨p, hp.continuous⟩
  let K := ⋃ j ∈ Finset.range (n + 2), ⋃ s ∈ (z j).support, closure (range (f.comp s))
  have hk : IsCompact K := Finset.isCompact_biUnion _ fun j _ ↦
    Finset.isCompact_biUnion _ fun s _ ↦ hc j (f.comp s)
  have hclosed : IsClosed K := isClosed_biUnion_finset fun _ _ ↦
    isClosed_biUnion_finset fun _ _ ↦ isClosed_closure
  obtain ⟨m, U, a, ho, hcover, hord, hst, he, hconst⟩ :=
    CoverSheetColour.sheets hd hp H hk hclosed
  refine ⟨⟨m, U, a, ho, hord, hst, he, hconst⟩, fun j hj s hs y ↦ hcover (s y) ?_⟩
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_range.mpr (Nat.lt_succ_of_le hj),
    mem_iUnion₂.mpr ⟨s, hs, subset_closure (mem_range_self y)⟩⟩

end TopologyByExample.CWComplexes.CyclicChains
