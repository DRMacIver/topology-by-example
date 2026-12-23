/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.DenseProduct

/-!
# Step functions on the closed ordinal space

For a space `K` let `StepFunctions K` be the set of all functions `g` from the ordinals up to `ω₁`
to `K` for which there are finitely many countable ordinals `a₁ < … < aₙ` such that `g` is constant
on each of the intervals `[0, a₁]`, `(a₁, a₂]`, …, `(aₙ, ω₁]`. It has the topology of pointwise
convergence.

For a separable metrizable space `K` this is a metacompact Fréchet–Urysohn space with the countable
chain condition. It is connected, locally connected or path connected when `K` is. The functions
with one given value up to an ordinal and another one after it form a thick family.

## Main definitions

* `TopologyByExample.StepFunctions`: the space.
* `TopologyByExample.StepFunctions.jumps`: the last points of the intervals.
* `TopologyByExample.StepFunctions.step`: functions with two given values.

## Main statements

* `TopologyByExample.StepFunctions.metacompactSpace`
* `TopologyByExample.StepFunctions.exists_tendsto`
* `TopologyByExample.StepFunctions.isThick_step`
* `TopologyByExample.StepFunctions.meagre`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace StepFunctions

/-- The ordinals up to `ω₁`. -/
abbrev Coord := WithTop OmegaOne

/-- The members of `s` that are not less than `x`. -/
def trace (s : Finset OmegaOne) (x : Coord) : Finset OmegaOne :=
  open Classical in s.filter fun a ↦ x ≤ (a : Coord)

/-- The elements of the trace. -/
theorem mem_trace {s : Finset OmegaOne} {x : Coord} {a : OmegaOne} :
    a ∈ trace s x ↔ a ∈ s ∧ x ≤ (a : Coord) := by
  simp [trace]

/-- Two ordinals have the same trace if and only if they compare in the same way with all members
of the set. -/
theorem trace_eq_iff {s : Finset OmegaOne} {x y : Coord} :
    trace s x = trace s y ↔ ∀ a ∈ s, x ≤ (a : Coord) ↔ y ≤ (a : Coord) := by
  simp only [Finset.ext_iff, mem_trace]
  exact ⟨fun h a ha ↦ by simpa [ha] using h a, fun h a ↦ and_congr_right fun ha ↦ h a ha⟩

/-- Equal traces on a set give equal traces on its subsets. -/
theorem trace_mono_eq {s t : Finset OmegaOne} (h : s ⊆ t) {x y : Coord}
    (hxy : trace t x = trace t y) : trace s x = trace s y :=
  trace_eq_iff.2 fun a ha ↦ trace_eq_iff.1 hxy a (h ha)

/-- Finitely many ordinals are distinguished by their traces on a finite set. -/
theorem exists_injOn (s : Finset Coord) : ∃ t : Finset OmegaOne, InjOn (trace t) s := by
  refine ⟨(s.finite_toSet.preimage WithTop.coe_injective.injOn).toFinset, fun x hx y hy h ↦ ?_⟩
  have key {x y : Coord} (hx : x ∈ s) (hxy : x < y)
      (h : trace (s.finite_toSet.preimage WithTop.coe_injective.injOn).toFinset x =
        trace (s.finite_toSet.preimage WithTop.coe_injective.injOn).toFinset y) : False := by
    obtain ⟨a, rfl⟩ := WithTop.ne_top_iff_exists.1 hxy.ne_top
    exact hxy.not_ge ((trace_eq_iff.1 h a (by simpa using hx)).1 le_rfl)
  rcases lt_trichotomy x y with hxy | hxy | hxy
  · exact (key hx hxy h).elim
  · exact hxy
  · exact (key hy hxy h.symm).elim

end StepFunctions

open StepFunctions

/-- The functions on the ordinals up to `ω₁` that are constant on each of finitely many intervals
`[0, a₁]`, `(a₁, a₂]`, …, `(aₙ, ω₁]`. -/
def StepFunctions (K : Type*) : Type _ :=
  {g : Coord → K | ∃ s : Finset OmegaOne, ∃ φ : Finset OmegaOne → K, g = φ ∘ trace s}

namespace StepFunctions

variable {K : Type*}

instance : CoeFun (StepFunctions K) fun _ ↦ Coord → K := ⟨Subtype.val⟩

/-- Step functions with the same values are equal. -/
@[ext]
theorem ext {g h : StepFunctions K} (H : ∀ x, g x = h x) : g = h := Subtype.ext (funext H)

/-- A function that depends only on the trace factors through the trace. -/
theorem exists_factor {g : Coord → K} {s : Finset OmegaOne}
    (h : ∀ x y, trace s x = trace s y → g x = g y) :
    ∃ φ : Finset OmegaOne → K, g = φ ∘ trace s := by
  classical
  refine ⟨fun t ↦ if ht : ∃ x, trace s x = t then g ht.choose else g ⊤, funext fun x ↦ ?_⟩
  have hx : ∃ y, trace s y = trace s x := ⟨x, rfl⟩
  rw [Function.comp_apply, dite_eq_left hx]
  exact h _ _ hx.choose_spec.symm

/-- A function is a step function if it only depends on the trace on some finite set. -/
def ofTrace (g : Coord → K) (s : Finset OmegaOne)
    (h : ∀ x y, trace s x = trace s y → g x = g y) : StepFunctions K :=
  ⟨g, s, exists_factor h⟩

/-- Every step function depends only on the trace on some finite set. -/
theorem exists_trace (g : StepFunctions K) :
    ∃ s : Finset OmegaOne, ∀ x y, trace s x = trace s y → g x = g y := by
  obtain ⟨g, s, φ, rfl⟩ := g
  exact ⟨s, fun x y h ↦ congrArg φ h⟩

/-- The constant functions. -/
def const (k : K) : StepFunctions K := ofTrace (fun _ ↦ k) ∅ fun _ _ _ ↦ rfl

/-- The value of a constant function. -/
@[simp] theorem const_apply (k : K) (x : Coord) : const k x = k := rfl

/-- The function with the value `p` up to `a` and the value `q` after `a`. -/
def step (p q : K) (a : OmegaOne) : StepFunctions K :=
  ofTrace (fun x ↦ open Classical in if x ≤ (a : Coord) then p else q) {a} fun x y h ↦ by
    have := trace_eq_iff.1 h a (Finset.mem_singleton_self a)
    simp only [this]

/-- The value up to the jump. -/
theorem step_of_le {p q : K} {a : OmegaOne} {x : Coord} (h : x ≤ a) : step p q a x = p :=
  ite_eq_left h

/-- The value after the jump. -/
theorem step_of_lt {p q : K} {a : OmegaOne} {x : Coord} (h : a < x) : step p q a x = q :=
  ite_eq_right h.not_ge

/-! ### Jumps -/

/-- The ordinals `a` such that the function has different values at `a` and at `a + 1`. -/
def jumps (g : StepFunctions K) : Set OmegaOne := {a | g a ≠ g (Order.succ a : OmegaOne)}

/-- The definition of a jump. -/
theorem mem_jumps {g : StepFunctions K} {a : OmegaOne} :
    a ∈ jumps g ↔ g a ≠ g (Order.succ a : OmegaOne) := Iff.rfl

/-- All jumps lie in a finite set that determines the function. -/
theorem jumps_subset {g : StepFunctions K} {s : Finset OmegaOne}
    (h : ∀ x y, trace s x = trace s y → g x = g y) : jumps g ⊆ s := by
  refine fun a ha ↦ by_contra fun has ↦ ha (h _ _ (trace_eq_iff.2 fun b hb ↦ ?_))
  have hab : a ≠ b := fun h ↦ has (h ▸ hb)
  simp only [WithTop.coe_le_coe, Order.succ_le_iff]
  exact ⟨fun h ↦ h.lt_of_ne hab, le_of_lt⟩

/-- A step function has only finitely many jumps. -/
theorem finite_jumps (g : StepFunctions K) : (jumps g).Finite := by
  obtain ⟨s, hs⟩ := g.exists_trace
  exact s.finite_toSet.subset (jumps_subset hs)

/-- A step function is constant on an interval without jumps. -/
theorem eq_of_forall_notMem (g : StepFunctions K) {x y : Coord} (hxy : x ≤ y)
    (h : ∀ a : OmegaOne, x ≤ a → (a : Coord) < y → a ∉ jumps g) : g x = g y := by
  classical
  obtain ⟨s, hs⟩ := g.exists_trace
  induction hn : (s.filter fun a : OmegaOne ↦ x ≤ a ∧ (a : Coord) < y).card using
    Nat.strong_induction_on generalizing x with
  | _ n ih =>
  rcases (s.filter fun a : OmegaOne ↦ x ≤ a ∧ (a : Coord) < y).eq_empty_or_nonempty with he | hne
  · refine hs _ _ (trace_eq_iff.2 fun a ha ↦ ⟨fun hxa ↦ not_lt.1 fun hay ↦ ?_, hxy.trans⟩)
    exact Finset.notMem_empty a (he ▸ Finset.mem_filter.2 ⟨ha, hxa, hay⟩)
  · obtain ⟨a, ha, hmin⟩ := Finset.exists_min_image _ id hne
    obtain ⟨has, hxa, hay⟩ := Finset.mem_filter.1 ha
    have h1 : g x = g a := hs _ _ (trace_eq_iff.2 fun b hb ↦ ⟨fun hxb ↦ ?_, hxa.trans⟩)
    · have h2 : g a = g (Order.succ a : OmegaOne) := not_not.1 (h a hxa hay)
      have hsy : ((Order.succ a : OmegaOne) : Coord) ≤ y := by
        cases y with
        | none => exact le_top
        | some y => exact WithTop.coe_le_coe.2 (Order.succ_le_of_lt (WithTop.coe_lt_coe.1 hay))
      have hle : (a : Coord) ≤ (Order.succ a : OmegaOne) := WithTop.coe_le_coe.2 (Order.le_succ a)
      refine h1.trans (h2.trans (ih _ ?_ hsy (fun b hb ↦ h b (hxa.trans (hle.trans hb))) rfl))
      refine hn ▸ Finset.card_lt_card (Finset.ssubset_iff_subset_ne.2 ⟨fun b hb ↦ ?_, fun he ↦ ?_⟩)
      · obtain ⟨hbs, hb, hby⟩ := Finset.mem_filter.1 hb
        exact Finset.mem_filter.2 ⟨hbs, hxa.trans (hle.trans hb), hby⟩
      · have := (Finset.mem_filter.1 (he.symm ▸ ha)).2.1
        exact (Order.lt_succ a).not_ge (WithTop.coe_le_coe.1 this)
    · by_cases hby : (b : Coord) < y
      · exact WithTop.coe_le_coe.2 (hmin b (Finset.mem_filter.2 ⟨hb, hxb, hby⟩))
      · exact hay.le.trans (not_lt.1 hby)

/-- The least element of a set of ordinals with last element `ω₁` that is not less than `x`. -/
theorem exists_least {J : Set Coord} (hJ : ⊤ ∈ J) (x : Coord) :
    ∃ y ∈ J, x ≤ y ∧ ∀ z ∈ J, x ≤ z → y ≤ z := by
  obtain ⟨y, ⟨hy, hxy⟩, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := Coord))
    (J ∩ Ici x) ⟨⊤, hJ, mem_Ici.2 le_top⟩
  exact ⟨y, hy, hxy, fun z hz hxz ↦ not_lt.1 (hmin z ⟨hz, hxz⟩)⟩

/-- The value at `x` agrees with the value at the next element of any set that contains `ω₁` and
all jumps. -/
theorem eq_least {J : Set Coord} {x y : Coord} (hxy : x ≤ y) (hy : ∀ z ∈ J, x ≤ z → y ≤ z)
    (g : StepFunctions K) (hg : (↑) '' jumps g ⊆ J) : g x = g y :=
  g.eq_of_forall_notMem hxy fun _ hxa hay ha ↦ hay.not_ge (hy _ (hg (mem_image_of_mem _ ha)) hxa)

/-- A function with one step has one jump. -/
theorem jumps_step {p q : K} (hpq : p ≠ q) (a : OmegaOne) : jumps (step p q a) = {a} := by
  refine Subset.antisymm (fun b hb ↦ ?_) (singleton_subset_iff.2 ?_)
  · by_contra hab
    rcases lt_or_gt_of_ne hab with h | h
    · refine hb ?_
      rw [step_of_le (WithTop.coe_le_coe.2 h.le),
        step_of_le (WithTop.coe_le_coe.2 (Order.succ_le_of_lt h))]
    · refine hb ?_
      rw [step_of_lt (WithTop.coe_lt_coe.2 h),
        step_of_lt (WithTop.coe_lt_coe.2 (h.trans (Order.lt_succ b)))]
  · rw [mem_jumps, step_of_le le_rfl, step_of_lt (WithTop.coe_lt_coe.2 (Order.lt_succ a))]
    exact hpq

/-- The position of the step is determined by the function. -/
theorem step_injective {p q : K} (hpq : p ≠ q) : Function.Injective (step p q) := fun a b h ↦ by
  have := congrArg jumps h
  rwa [jumps_step hpq, jumps_step hpq, singleton_eq_singleton_iff] at this

/-- Different values give different constant functions. -/
theorem const_injective : Function.Injective (const : K → StepFunctions K) := fun _ _ h ↦
  congrArg (fun g : StepFunctions K ↦ g ⊤) h

/-- Finitely many values can be prescribed. -/
theorem exists_eqOn (s : Finset Coord) (f : Coord → K) : ∃ g : StepFunctions K, EqOn g f s := by
  classical
  obtain ⟨t, ht⟩ := exists_injOn s
  let φ (u : Finset OmegaOne) : K := if h : ∃ x ∈ s, trace t x = u then f h.choose else f ⊤
  refine ⟨⟨φ ∘ trace t, t, φ, rfl⟩, fun x hx ↦ ?_⟩
  have h : ∃ y ∈ s, trace t y = trace t x := ⟨x, hx, rfl⟩
  change φ (trace t x) = f x
  rw [show φ (trace t x) = f h.choose from dite_eq_left h]
  exact congrArg f (ht h.choose_spec.1 hx h.choose_spec.2)

/-! ### Topology -/

variable [TopologicalSpace K]

instance : TopologicalSpace (StepFunctions K) := instTopologicalSpaceSubtype

/-- The topology is that of pointwise convergence. -/
theorem isInducing_val : IsInducing (Subtype.val : StepFunctions K → Coord → K) := ⟨rfl⟩

/-- The evaluations are continuous. -/
theorem continuous_eval (x : Coord) : Continuous fun g : StepFunctions K ↦ g x :=
  (continuous_apply x).comp continuous_subtypeVal

instance [T2Space K] : T2Space (StepFunctions K) :=
  inferInstanceAs (T2Space (Subtype _))

instance [T3Space K] : T3Space (StepFunctions K) :=
  inferInstanceAs (T3Space (Subtype _))

instance [CompletelyRegularSpace K] : CompletelyRegularSpace (StepFunctions K) :=
  isInducing_val.completelyRegularSpace

instance [TotallySeparatedSpace K] : TotallySeparatedSpace (StepFunctions K) :=
  totallySeparatedSpace_iff_exists_isClopen.2 fun g h hgh ↦ by
    obtain ⟨x, hx⟩ : ∃ x, g x ≠ h x := by
      by_contra! H
      exact hgh (ext H)
    obtain ⟨U, hU, h1, h2⟩ := exists_isClopen_of_totally_separated hx
    exact ⟨_, hU.preimage (continuous_eval x), h1, h2⟩

instance [Nonempty K] : Nonempty (StepFunctions K) := ⟨const (Classical.arbitrary K)⟩

instance [Nontrivial K] : Nontrivial (StepFunctions K) := const_injective.nontrivial

/-- The constant function depends continuously on its value. -/
theorem continuous_const' : Continuous (const : K → StepFunctions K) :=
  Continuous.subtype_mk (continuous_pi fun _ ↦ continuous_id) _

/-- The step functions are dense in the power. -/
theorem denseRange_val : DenseRange (Subtype.val : StepFunctions K → Coord → K) := by
  refine fun f ↦ mem_closure_iff.2 fun O hO hf ↦ ?_
  obtain ⟨s, A, hA, hs⟩ := isOpen_pi_iff.1 hO f hf
  obtain ⟨g, hg⟩ := exists_eqOn s f
  exact ⟨g, hs fun x hx ↦ (hg hx).symm ▸ (hA x hx).2, mem_range_self g⟩

/-- The space satisfies the countable chain condition if the values are separable. -/
theorem countableChainCondition [SeparableSpace K] : ∀ S : Set (Set (StepFunctions K)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  DenseProduct.countableChainCondition isInducing_val denseRange_val

instance : Uncountable Coord := (WithTop.coe_injective (α := OmegaOne)).uncountable

/-- The space is not first countable. -/
theorem not_firstCountableTopology [T2Space K] [Nontrivial K] :
    ¬FirstCountableTopology (StepFunctions K) := fun h ↦
  let ⟨k, _⟩ := exists_pair_ne K
  DenseProduct.not_isCountablyGenerated_nhds isInducing_val denseRange_val
    (const k) (h.nhds_generated_countable _)

/-! ### Connectedness -/

/-- The functions with values in given sets at finitely many ordinals. -/
def box (s : Finset Coord) (A : Coord → Set K) : Set (StepFunctions K) := {g | ∀ x ∈ s, g x ∈ A x}

/-- A box with open sides is open. -/
theorem isOpen_box {s : Finset Coord} {A : Coord → Set K} (hA : ∀ x ∈ s, IsOpen (A x)) :
    IsOpen (box s A) := by
  have : box s A = ⋂ x ∈ s, (fun g : StepFunctions K ↦ g x) ⁻¹' A x := by
    ext g; simp [box]
  rw [this]
  exact isOpen_biInter_finset fun x hx ↦ (hA x hx).preimage (continuous_eval x)

/-- Every neighbourhood contains a box with open sides. -/
theorem exists_box {g : StepFunctions K} {U : Set (StepFunctions K)} (hU : U ∈ 𝓝 g) :
    ∃ (s : Finset Coord) (A : Coord → Set K), (∀ x ∈ s, IsOpen (A x) ∧ g x ∈ A x) ∧
      box s A ⊆ U := by
  obtain ⟨W, hW, hWU⟩ := (isInducing_val.nhds_eq_comap g ▸ hU : U ∈ comap _ (𝓝 _))
  obtain ⟨O, hOW, hO, hg⟩ := mem_nhds_iff.1 hW
  obtain ⟨s, A, hA, hs⟩ := isOpen_pi_iff.1 hO _ hg
  exact ⟨s, A, hA, fun h hh ↦ hWU (hOW (hs hh))⟩

omit [TopologicalSpace K] in
/-- Two points of a box lie in the set of all points of the box with traces on a common finite
set. -/
private theorem exists_common (s : Finset Coord) (A : Coord → Set K) {g h : StepFunctions K}
    (hg : g ∈ box s A) (hh : h ∈ box s A) : ∃ t : Finset OmegaOne, InjOn (trace t) s ∧
      ({f : Coord → K | (∃ φ : Finset OmegaOne → K, f = φ ∘ trace t) ∧ ∀ x ∈ s, f x ∈ A x} ⊆
        Subtype.val '' box s A) ∧
      ∀ f ∈ ({g, h} : Set (StepFunctions K)), f.val ∈
        {f : Coord → K | (∃ φ : Finset OmegaOne → K, f = φ ∘ trace t) ∧ ∀ x ∈ s, f x ∈ A x} := by
  classical
  obtain ⟨t, ht⟩ := exists_injOn s
  obtain ⟨t₁, h₁⟩ := g.exists_trace
  obtain ⟨t₂, h₂⟩ := h.exists_trace
  refine ⟨t ∪ (t₁ ∪ t₂), fun x hx y hy hxy ↦ ht hx hy
    (trace_mono_eq Finset.subset_union_left hxy), fun f hf ↦ ⟨⟨f, _, hf.1⟩, hf.2, rfl⟩, ?_⟩
  rintro f (rfl | rfl)
  · exact ⟨exists_factor fun x y hxy ↦ h₁ x y (trace_mono_eq
      (Finset.subset_union_left.trans Finset.subset_union_right) hxy), hg⟩
  · exact ⟨exists_factor fun x y hxy ↦ h₂ x y (trace_mono_eq
      (Finset.subset_union_right.trans Finset.subset_union_right) hxy), hh⟩

/-- A box with connected sides is connected. -/
theorem isPreconnected_box [PreconnectedSpace K] {s : Finset Coord} {A : Coord → Set K}
    (hA : ∀ x ∈ s, IsPreconnected (A x)) : IsPreconnected (box s A) := by
  refine isInducing_val.isPreconnected_image.1 (isPreconnected_of_forall_pair ?_)
  rintro _ ⟨g, hg, rfl⟩ _ ⟨h, hh, rfl⟩
  obtain ⟨t, ht, hts, hgh⟩ := exists_common s A hg hh
  exact ⟨_, hts, hgh g (Or.inl rfl), hgh h (Or.inr rfl),
    DenseProduct.isPreconnected_factor (trace t) ht hA⟩

/-- A box with path connected sides is path connected. -/
theorem isPathConnected_box [PathConnectedSpace K] {s : Finset Coord} {A : Coord → Set K}
    (hA : ∀ x ∈ s, IsPathConnected (A x)) (hne : (box s A).Nonempty) :
    IsPathConnected (box s A) := by
  refine isInducing_val.isPathConnected_iff.2 (isPathConnected_iff.2 ⟨hne.image _, ?_⟩)
  rintro _ ⟨g, hg, rfl⟩ _ ⟨h, hh, rfl⟩
  obtain ⟨t, ht, hts, hgh⟩ := exists_common s A hg hh
  exact ((DenseProduct.isPathConnected_factor (trace t) ht hA).joinedIn _
    (hgh g (Or.inl rfl)) _ (hgh h (Or.inr rfl))).mono hts

omit [TopologicalSpace K] in
/-- A box without conditions is the whole power. -/
private theorem box_empty : box ∅ (fun _ ↦ univ : Coord → Set K) = univ := by
  ext; simp [box]

instance [PreconnectedSpace K] : PreconnectedSpace (StepFunctions K) :=
  ⟨box_empty (K := K) ▸ isPreconnected_box (by simp)⟩

instance [ConnectedSpace K] : ConnectedSpace (StepFunctions K) where
  toNonempty := inferInstance

instance [PathConnectedSpace K] : PathConnectedSpace (StepFunctions K) := by
  have := PathConnectedSpace.nonempty (X := K)
  rw [pathConnectedSpace_iff_univ, ← box_empty]
  exact isPathConnected_box (by simp) (box_empty (K := K) ▸ univ_nonempty)

instance [PreconnectedSpace K] [LocallyConnectedSpace K] :
    LocallyConnectedSpace (StepFunctions K) := by
  refine locallyConnectedSpace_iff_connected_subsets.2 fun g U hU ↦ ?_
  obtain ⟨s, A, hA, hs⟩ := exists_box hU
  refine ⟨box s fun x ↦ connectedComponentIn (A x) (g x), ?_,
    isPreconnected_box fun _ _ ↦ isPreconnected_connectedComponentIn,
    fun h hh ↦ hs fun x hx ↦ connectedComponentIn_subset _ _ (hh x hx)⟩
  exact (isOpen_box fun x hx ↦ (hA x hx).1.connectedComponentIn).mem_nhds
    fun x hx ↦ mem_connectedComponentIn (hA x hx).2

instance [PathConnectedSpace K] [LocallyPathConnectedSpace K] :
    LocallyPathConnectedSpace (StepFunctions K) := by
  refine ⟨fun g ↦ hasBasis_self.2 fun U hU ↦ ?_⟩
  obtain ⟨s, A, hA, hs⟩ := exists_box hU
  have hg : g ∈ box s fun x ↦ pathComponentIn (A x) (g x) :=
    fun x hx ↦ mem_pathComponentIn_self (hA x hx).2
  refine ⟨box s fun x ↦ pathComponentIn (A x) (g x), ?_,
    isPathConnected_box (fun x hx ↦ isPathConnected_pathComponentIn (hA x hx).2) ⟨g, hg⟩,
    fun h hh ↦ hs fun x hx ↦ pathComponentIn_subset (hh x hx)⟩
  exact (isOpen_box fun x hx ↦ (hA x hx).1.pathComponentIn _).mem_nhds hg

instance [TotallyPathDisconnectedSpace K] : TotallyPathDisconnectedSpace (StepFunctions K) :=
  ⟨fun _ _ ⟨γ⟩ ↦ ext fun x ↦ TotallyPathDisconnectedSpace.eq_of_joined _ _
    ⟨γ.map (continuous_eval x)⟩⟩

/-- If `K` is connected and has two points, then the space contains uncountably many disjoint
connected sets with more than one point. -/
theorem not_hasCountableDispersionSet [PreconnectedSpace K] [Nontrivial K] :
    ¬HasCountableDispersionSet (StepFunctions K) := by
  classical
  rintro ⟨D, hD, hd⟩
  obtain ⟨p, q, hpq⟩ := exists_pair_ne K
  let e (a : OmegaOne) (k : K) : StepFunctions K := ofTrace (fun x ↦ if x ≤ (a : Coord) then k else
    if x ≤ (Order.succ a : OmegaOne) then p else q) {a, Order.succ a} fun x y h ↦ by
      have h1 := trace_eq_iff.1 h a (by simp)
      have h2 := trace_eq_iff.1 h (Order.succ a) (by simp)
      simp only [h1, h2]
  have he (a k) : e a k a = k := ite_eq_left le_rfl
  have he1 (a k) : e a k (Order.succ a : OmegaOne) = p := by
    refine (ite_eq_right ?_).trans (ite_eq_left le_rfl)
    exact (WithTop.coe_lt_coe.2 (Order.lt_succ a)).not_ge
  have he2 (a k) {x : Coord} (hx : (Order.succ a : OmegaOne) < x) : e a k x = q := by
    refine (ite_eq_right ?_).trans (ite_eq_right hx.not_ge)
    exact ((WithTop.coe_lt_coe.2 (Order.lt_succ a)).trans hx).not_ge
  have hinj {a b : OmegaOne} {k l : K} (h : e a k = e b l) : a = b := by
    by_contra hab
    rcases lt_or_gt_of_ne hab with hab | hab
    · refine hpq ((he1 b l).symm.trans ((congrArg (fun g : StepFunctions K ↦
        g (Order.succ b : OmegaOne)) h).symm.trans (he2 a k ?_)))
      exact WithTop.coe_lt_coe.2 (Order.succ_lt_succ hab)
    · refine hpq ((he1 a k).symm.trans ((congrArg (fun g : StepFunctions K ↦
        g (Order.succ a : OmegaOne)) h).trans (he2 b l ?_)))
      exact WithTop.coe_lt_coe.2 (Order.succ_lt_succ hab)
  have hc (a : OmegaOne) : Continuous (e a) := by
    refine Continuous.subtype_mk (continuous_pi fun x ↦ ?_) _
    split_ifs
    · exact continuous_id
    · exact continuous_const
    · exact continuous_const
  obtain ⟨a, ha⟩ : ∃ a, ∀ k, e a k ∉ D := by
    by_contra! h
    choose k hk using h
    exact not_countable_univ (α := OmegaOne) ((hD.preimage
      (f := fun a ↦ e a (k a)) fun a b h ↦ hinj h).mono fun a _ ↦ hk a)
  have hs := hd (range (e a)) (range_subset_iff.2 ha) (isPreconnected_range (hc a))
  have := hs (mem_range_self p) (mem_range_self q)
  exact hpq (by simpa [he] using congrArg (fun g : StepFunctions K ↦ g a) this)

/-! ### Metacompactness -/

/-- The functions with a given jump form an open set. -/
theorem isOpen_jump [T2Space K] (a : OmegaOne) : IsOpen {g : StepFunctions K | a ∈ jumps g} :=
  isOpen_ne_fun (continuous_eval _) (continuous_eval _)

/-- The space of step functions with values in a metrizable space is metacompact. -/
theorem metacompactSpace [MetrizableSpace K] : MetacompactSpace (StepFunctions K) := by
  classical
  let T (J : Finset OmegaOne) : Finset Coord := insert ⊤ (J.image (↑))
  refine metacompactSpace_of_pieces (ι := Finset OmegaOne) (D := fun J ↦ {g | jumps g = J})
    (W := fun J ↦ {g | ↑J ⊆ jumps g}) (R := fun J ↦ T J → K) (ρ := fun J g x ↦ g x)
    (fun J ↦ ?_) (fun J g hg ↦ ?_) (fun g ↦ ⟨g.finite_jumps.toFinset, ?_⟩) (fun g ↦ ?_)
    (fun J ↦ continuous_pi fun x ↦ continuous_eval _) fun J g hg U hU ↦ ?_
  · have : {g : StepFunctions K | ↑J ⊆ jumps g} = ⋂ a ∈ J, {g | a ∈ jumps g} := by
      ext; simp [subset_def]
    rw [this]
    exact isOpen_biInter_finset fun a _ ↦ isOpen_jump a
  · exact (show jumps g = J from hg).ge
  · simp
  · exact (g.finite_jumps.finite_subsets.preimage Finset.coe_injective.injOn)
  · obtain ⟨s, A, hA, hs⟩ := exists_box hU
    have htop : (⊤ : Coord) ∈ (T J : Set Coord) := by simp [T]
    choose m hm hxm hmin using exists_least htop
    have hJ {h : StepFunctions K} (hh : jumps h = J) (x : Coord) : h x = h (m x) :=
      eq_least (hxm x) (hmin x) h (by
        rw [hh]
        rintro _ ⟨a, ha, rfl⟩
        simpa [T] using ha)
    refine ⟨{v | ∀ x ∈ s, v ⟨m x, hm x⟩ ∈ A x}, ?_, fun h hh ↦ hs fun x hx ↦ ?_⟩
    · have : {v : T J → K | ∀ x ∈ s, v ⟨m x, hm x⟩ ∈ A x} =
          ⋂ x ∈ s, (fun v : T J → K ↦ v ⟨m x, hm x⟩) ⁻¹' A x := by ext; simp
      rw [this]
      refine (isOpen_biInter_finset fun x hx ↦ (hA x hx).1.preimage
        (continuous_apply _)).mem_nhds ?_
      exact mem_iInter₂.2 fun x hx ↦ show g (m x) ∈ A x from hJ hg x ▸ (hA x hx).2
    · exact hJ hh.1 x ▸ hh.2 x hx

/-! ### Convergent sequences -/

/-- A point in the closure of every term of a sequence of sets is the limit of a sequence with one
point from each of them. -/
theorem exists_tendsto [FirstCountableTopology K] {g : StepFunctions K}
    {S : ℕ → Set (StepFunctions K)} (hS : ∀ n, g ∈ closure (S n)) :
    ∃ u : ℕ → StepFunctions K, (∀ n, u n ∈ S n) ∧ Tendsto u atTop (𝓝 g) := by
  classical
  choose V hV using fun k : K ↦ (𝓝 k).exists_antitone_basis
  have h (T : Finset Coord) (n : ℕ) : ∃ h ∈ S n, ∀ x ∈ T, h x ∈ V (g x) n := by
    obtain ⟨h, hh, hS⟩ := mem_closure_iff_nhds.1 (hS n)
      (⋂ x ∈ T, (fun f : StepFunctions K ↦ f x) ⁻¹' V (g x) n)
      ((biInter_finset_mem T).2 fun x _ ↦ (continuous_eval x).continuousAt ((hV (g x)).mem n))
    exact ⟨h, hS, fun x hx ↦ mem_iInter₂.1 hh x hx⟩
  choose a haS haV using h
  -- A countable set of ordinals that contains the jumps of all functions chosen for its subsets.
  let N (J : Set Coord) : Set Coord :=
    J ∪ ⋃ T ∈ {T : Finset Coord | ↑T ⊆ J}, ⋃ n, (↑) '' jumps (a T n)
  let J : ℕ → Set Coord := Nat.rec (insert ⊤ ((↑) '' jumps g)) fun _ J ↦ N J
  have hJs (k) : J (k + 1) = N (J k) := rfl
  have hJc (k) : (J k).Countable := by
    induction k with
    | zero => exact ((g.finite_jumps.image _).insert _).countable
    | succ k ih =>
      refine hJs k ▸ ih.union (Countable.biUnion ?_ fun T _ ↦ countable_iUnion fun n ↦
        ((a T n).finite_jumps.image _).countable)
      exact ((countable_ofPred_finite_subset ih).preimage
        (f := fun T : Finset Coord ↦ (T : Set Coord)) Finset.coe_injective).mono
          fun T hT ↦ show _ ∧ _ from ⟨T.finite_toSet, hT⟩
  have hJm : Monotone J := monotone_nat_of_le_succ fun k ↦ hJs k ▸ subset_union_left
  have hne : (⋃ k, J k).Nonempty := ⟨⊤, mem_iUnion.2 ⟨0, mem_insert _ _⟩⟩
  obtain ⟨e, he⟩ := (countable_iUnion hJc).exists_eq_range hne
  let T (n : ℕ) : Finset Coord := (Finset.range (n + 1)).image e
  have hT (n) : (↑) '' jumps (a (T n) n) ⊆ ⋃ k, J k := by
    obtain ⟨k, hk⟩ : ∃ k, ↑(T n) ⊆ J k := by
      refine hJm.directed_le.exists_mem_subset_of_finset_subset_biUnion ?_
      simp only [T, he, Finset.coe_image]
      exact image_subset_range _ _
    refine subset_trans ?_ (subset_iUnion J (k + 1))
    exact fun x hx ↦ Or.inr (mem_iUnion₂.2 ⟨T n, hk, mem_iUnion.2 ⟨n, hx⟩⟩)
  refine ⟨fun n ↦ a (T n) n, fun n ↦ haS _ _, ?_⟩
  refine isInducing_val.tendsto_nhds_iff.2 (tendsto_pi_nhds.2 fun x ↦ ?_)
  obtain ⟨y, hy, hxy, hmin⟩ := exists_least (J := ⋃ k, J k)
    (mem_iUnion.2 ⟨0, mem_insert _ _⟩) x
  have h0 : g x = g y := eq_least hxy hmin g fun z hz ↦ mem_iUnion.2 ⟨0, Or.inr hz⟩
  have h1 (n) : a (T n) n x = a (T n) n y := eq_least hxy hmin _ (hT n)
  obtain ⟨m, rfl⟩ := he ▸ hy
  change Tendsto (fun n ↦ a (T n) n x) atTop (𝓝 (g x))
  simp only [h0, h1]
  refine (hV (g (e m))).toHasBasis.tendsto_right_iff.2 fun i _ ↦ ?_
  filter_upwards [eventually_ge_atTop (max i m)] with n hn
  refine (hV (g (e m))).antitone ((le_max_left _ _).trans hn) (haV _ _ _ ?_)
  exact Finset.mem_image_of_mem _ (Finset.mem_range.2
    (Nat.lt_succ_of_le ((le_max_right _ _).trans hn)))

instance [FirstCountableTopology K] : FrechetUrysohnSpace (StepFunctions K) := by
  refine ⟨fun S x hx ↦ ?_⟩
  obtain ⟨u, hu, h⟩ := exists_tendsto (S := fun _ ↦ S) fun _ ↦ hx
  exact ⟨u, hu, h⟩

/-! ### The functions with two values -/

/-- The functions with the value `p` up to an ordinal and the value `q` after it form a thick
family. -/
theorem isThick_step [T2Space K] [SecondCountableTopology K] {p q : K} (hpq : p ≠ q) :
    IsThick (step p q) where
  injective := step_injective hpq
  uncountable := inferInstance
  isClosed := by
    refine isClosed_image_of_subsingleton fun g ↦ ?_
    rcases (jumps g).eq_empty_or_nonempty with he | ⟨a, ha⟩
    · have hg (x) : g x = g ⊤ := g.eq_of_forall_notMem le_top fun a _ _ h ↦ by
        simp [he] at h
      by_cases hp : g ⊤ = p
      · refine ⟨{f | f ⊤ ≠ q}, (isOpen_ne.preimage (continuous_eval ⊤)).mem_nhds
          (show g ⊤ ≠ q from hp ▸ hpq), ?_⟩
        rintro _ ⟨hf, a, rfl⟩
        exact (hf (step_of_lt (WithTop.coe_lt_top a))).elim
      · refine ⟨{f | f (⊥ : OmegaOne) ≠ p}, (isOpen_ne.preimage (continuous_eval _)).mem_nhds
          (show g _ ≠ p from hg _ ▸ hp), ?_⟩
        rintro _ ⟨hf, a, rfl⟩
        exact (hf (step_of_le (WithTop.coe_le_coe.2 bot_le))).elim
    · refine ⟨_, (isOpen_jump a).mem_nhds ha, ?_⟩
      rintro _ ⟨hb, b, rfl⟩ _ ⟨hc, c, rfl⟩
      have hb' : a ∈ jumps (step p q b) := hb
      have hc' : a ∈ jumps (step p q c) := hc
      rw [jumps_step hpq, mem_singleton_iff] at hb' hc'
      rw [← hb', ← hc']
  closure U hU hc := by
    refine DenseProduct.closure_of_const isInducing_val denseRange_val (fun J hJ ↦ ?_) hU hc
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hJ.preimage WithTop.coe_injective)
    refine ⟨fun x ↦ open Classical in if x = ⊤ then q else p,
      (OmegaOne.countable_Iio b).mono fun a ha ↦ mem_Iio.2 <| not_le.1 fun hba ↦ ha fun x hx ↦ ?_⟩
    cases x with
    | none => exact (step_of_lt (WithTop.coe_lt_top a)).trans (ite_eq_left rfl).symm
    | some x =>
      refine (step_of_le (WithTop.coe_le_coe.2 ((hb hx).trans hba))).trans ?_
      exact (ite_eq_right WithTop.coe_ne_top).symm

/-! ### Size and category -/

/-- The space is not separable. -/
theorem not_separableSpace [T2Space K] [Nontrivial K] : ¬SeparableSpace (StepFunctions K) := by
  rintro ⟨D, hD, hd⟩
  obtain ⟨p, q, hpq⟩ := exists_pair_ne K
  obtain ⟨a, ha⟩ : ∃ a, a ∉ ⋃ g ∈ D, jumps g := by
    by_contra! h
    exact not_countable_univ (α := OmegaOne) ((hD.biUnion fun g _ ↦
      g.finite_jumps.countable).mono fun a _ ↦ h a)
  obtain ⟨g, hg, hgD⟩ := hd.inter_open_nonempty _ (isOpen_jump (K := K) a)
    ⟨step p q a, show a ∈ jumps _ from jumps_step hpq a ▸ rfl⟩
  exact ha (mem_biUnion hgD hg)

omit [TopologicalSpace K] in
/-- Any finite set of values can be prescribed together with any number of jumps. -/
theorem exists_jumps [Nontrivial K] (g : StepFunctions K) (s : Finset Coord) (n : ℕ) :
    ∃ h : StepFunctions K, EqOn h g s ∧ ∃ J : Finset OmegaOne, J.card = n ∧ ↑J ⊆ jumps h := by
  classical
  obtain ⟨p, q, hpq⟩ := exists_pair_ne K
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    ((s.countable_toSet.preimage WithTop.coe_injective))
  obtain ⟨J, hJ, hJn⟩ := (Ioi_infinite b).exists_subset_card_eq n
  have hs {a : OmegaOne} (ha : b < a) : (a : Coord) ∉ s := fun h ↦ ha.not_ge (hb h)
  obtain ⟨h, hh⟩ := exists_eqOn (s ∪ (J.image (↑) ∪ J.image fun a ↦ (Order.succ a : OmegaOne)))
    fun x ↦ if x ∈ s then g x else
      if ∃ a : OmegaOne, x = a ∧ OmegaOne.toOrd a % 2 = 0 then p else q
  refine ⟨h, fun x hx ↦ (hh (by simp [hx])).trans (ite_eq_left hx), J, hJn, fun a ha ↦ ?_⟩
  have h1 := hh (show (a : Coord) ∈ _ from by simp [Finset.mem_coe.1 ha])
  have h2 := hh (show ((Order.succ a : OmegaOne) : Coord) ∈ _ from by simp [Finset.mem_coe.1 ha])
  have hba : b < a := hJ ha
  rw [mem_jumps, h1, h2]
  dsimp only
  rw [ite_eq_right (hs hba), ite_eq_right (hs (hba.trans (Order.lt_succ a)))]
  have hsucc : OmegaOne.toOrd (Order.succ a) % 2 = (OmegaOne.toOrd a % 2 + 1) % 2 := by
    rw [OmegaOne.toOrd_succ, Ordinal.add_one_mod_two]
  rcases Ordinal.mod_two_eq_zero_or_one (OmegaOne.toOrd a) with h | h
  · simp [h, hsucc, hpq, Ordinal.mod_eq_of_lt]
  · simp [h, hsucc, hpq.symm, one_add_one_eq_two]

/-- The space is meagre in itself. -/
theorem meagre [T2Space K] [Nontrivial K] : IsMeagre (univ : Set (StepFunctions K)) := by
  have hc (n : ℕ) : IsClosed {g : StepFunctions K | ¬∃ J : Finset OmegaOne, J.card = n ∧
      ↑J ⊆ jumps g} := by
    refine isOpen_compl_iff.1 (isOpen_iff_forall_mem_open.2 fun g hg ↦ ?_)
    obtain ⟨J, hJ, hg⟩ := not_not.1 hg
    refine ⟨⋂ a ∈ J, {g : StepFunctions K | a ∈ jumps g}, fun h hh ↦ not_not.2
      ⟨J, hJ, fun a ha ↦ mem_iInter₂.1 hh a ha⟩,
      isOpen_biInter_finset fun a _ ↦ isOpen_jump a, mem_iInter₂.2 fun a ha ↦ hg ha⟩
  have hu : (univ : Set (StepFunctions K)) = ⋃ n : ℕ, {g : StepFunctions K |
      ¬∃ J : Finset OmegaOne, J.card = n ∧ ↑J ⊆ jumps g} := by
    refine (eq_univ_of_forall fun g ↦ mem_iUnion.2 ⟨g.finite_jumps.toFinset.card + 1, ?_⟩).symm
    rintro ⟨J, hJ, hg⟩
    have := Finset.card_le_card (show J ⊆ g.finite_jumps.toFinset from fun a ha ↦ by
      simpa using hg ha)
    omega
  rw [hu]
  refine isMeagre_iUnion fun n ↦ ?_
  refine IsNowhereDense.isMeagre ?_
  rw [(hc n).isNowhereDense_iff]
  refine eq_empty_of_forall_notMem fun g hg ↦ ?_
  obtain ⟨s, A, hA, hs⟩ := exists_box (mem_interior_iff_mem_nhds.1 hg)
  obtain ⟨h, hh, hJ⟩ := exists_jumps g s n
  exact hs (show h ∈ box s A from fun x hx ↦ hh hx ▸ (hA x hx).2) hJ

/-- The space for a set of the size of the continuum has this size. -/
theorem mk_eq {K : Type} (h : Cardinal.mk K = Cardinal.continuum) :
    Cardinal.mk (StepFunctions K) = Cardinal.continuum := by
  classical
  have hΩ : Cardinal.mk OmegaOne ≤ Cardinal.continuum :=
    (Cardinal.mk_toType _).trans_le (by simpa using Cardinal.aleph_one_le_continuum)
  refine le_antisymm ?_ (h ▸ Cardinal.mk_le_of_injective const_injective)
  let D (g : StepFunctions K) : Finset Coord := insert ⊤ (g.finite_jumps.toFinset.image (↑))
  have hD (g : StepFunctions K) {x : Coord} (hx : x ∈ (↑) '' jumps g) : x ∈ D g := by
    obtain ⟨a, ha, rfl⟩ := hx
    exact Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (by simpa using ha))
  have hinj : Function.Injective fun g : StepFunctions K ↦ (D g).image fun x ↦ (x, g x) := by
    intro f g hfg
    have h1 (x : Coord) (k : K) : x ∈ D f ∧ f x = k ↔ x ∈ D g ∧ g x = k := by
      have := Finset.ext_iff.1 hfg (x, k)
      simpa [Prod.ext_iff] using this
    ext x
    obtain ⟨y, hy, hxy, hmin⟩ := exists_least (J := D f) (Finset.mem_insert_self _ _) x
    have h2 := (h1 y (f y)).1 ⟨hy, rfl⟩
    have h3 (z : Coord) : z ∈ D f ↔ z ∈ D g :=
      ⟨fun hz ↦ ((h1 z (f z)).1 ⟨hz, rfl⟩).1, fun hz ↦ ((h1 z (g z)).2 ⟨hz, rfl⟩).1⟩
    rw [eq_least hxy hmin f fun z hz ↦ hD f hz, eq_least hxy hmin g fun z hz ↦
      (h3 z).2 (hD g hz), h2.2]
  refine (Cardinal.mk_le_of_injective hinj).trans ?_
  have : Infinite (Coord × K) := by
    have : Infinite K := Cardinal.infinite_iff.2 (h ▸ Cardinal.aleph0_le_continuum)
    infer_instance
  have hC : Cardinal.mk Coord ≤ Cardinal.continuum := by
    change Cardinal.mk (Option OmegaOne) ≤ _
    rw [Cardinal.mk_option]
    exact Cardinal.add_le_of_le Cardinal.aleph0_le_continuum hΩ
      (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)
  rw [Cardinal.mk_finset_of_infinite, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, h]
  exact (mul_le_mul_left hC _).trans Cardinal.continuum_mul_self.le

/-- The space is not pseudocompact if the space of the values is not. -/
theorem not_pseudocompactSpace (h : ¬PseudocompactSpace K) :
    ¬PseudocompactSpace (StepFunctions K) := by
  refine fun hS ↦ h ⟨fun f ↦ ?_⟩
  have h1 := hS.bddAbove_and_bddBelow_range ⟨_, f.continuous.comp (continuous_eval ⊤)⟩
  have h2 : range (f ∘ fun g : StepFunctions K ↦ g ⊤) = range f :=
    (show Function.Surjective fun g : StepFunctions K ↦ g ⊤ from
      fun k ↦ ⟨const k, rfl⟩).range_comp f
  exact h2 ▸ h1

/-- If the space of the values is not pseudocompact, then there is an unbounded function that
vanishes at the functions with two given values. -/
theorem exists_unbounded (h : ¬PseudocompactSpace K) (p q : K) : ∃ f : StepFunctions K → ℝ,
    Continuous f ∧ (∀ a, f (step p q a) = 0) ∧ ¬BddAbove (range f) := by
  obtain ⟨g, hg⟩ : ∃ g : C(K, ℝ), ¬(BddAbove (range g) ∧ BddBelow (range g)) := by
    by_contra! h'
    exact h ⟨h'⟩
  refine ⟨fun x ↦ |g (x ⊤) - g q|, ((g.continuous.comp (continuous_eval ⊤)).sub
    continuous_const).abs, fun a ↦ ?_, fun ⟨r, hr⟩ ↦ hg ?_⟩
  · dsimp only
    rw [step_of_lt (WithTop.coe_lt_top a), sub_self, abs_zero]
  · have h1 (k : K) := abs_le.1 (show |g k - g q| ≤ r from hr ⟨const k, rfl⟩)
    exact ⟨⟨g q + r, by rintro _ ⟨k, rfl⟩; linarith [h1 k]⟩,
      ⟨g q - r, by rintro _ ⟨k, rfl⟩; linarith [h1 k]⟩⟩

/-- If the space of the values has a base of clopen sets, then so has the space of step
functions. -/
theorem exists_isClopen (hK : ∀ k : K, ∀ U ∈ 𝓝 k, ∃ V, IsClopen V ∧ k ∈ V ∧ V ⊆ U)
    (g : StepFunctions K) (U : Set (StepFunctions K)) (hU : U ∈ 𝓝 g) :
    ∃ V, IsClopen V ∧ g ∈ V ∧ V ⊆ U := by
  obtain ⟨s, A, hA, hs⟩ := exists_box hU
  have h (x : Coord) : ∃ V, IsClopen V ∧ g x ∈ V ∧ (x ∈ s → V ⊆ A x) := by
    by_cases hx : x ∈ s
    · obtain ⟨V, hV⟩ := hK (g x) (A x) ((hA x hx).1.mem_nhds (hA x hx).2)
      exact ⟨V, hV.1, hV.2.1, fun _ ↦ hV.2.2⟩
    · exact ⟨univ, isClopen_univ, trivial, fun h ↦ (hx h).elim⟩
  choose V hV hgV hVA using h
  exact ⟨⋂ x ∈ s, (fun f : StepFunctions K ↦ f x) ⁻¹' V x, isClopen_biInter_finset
    fun x _ ↦ (hV x).preimage (continuous_eval x), mem_iInter₂.2 fun x _ ↦ hgV x,
    fun f hf ↦ hs fun x hx ↦ hVA x hx (mem_iInter₂.1 hf x hx)⟩

/-- Separation properties pass from the values to the step functions. -/
theorem separation : (T2Space K → T2Space (StepFunctions K)) ∧
    (CompletelyRegularSpace K → CompletelyRegularSpace (StepFunctions K)) ∧
    ((∀ k : K, ∀ U ∈ 𝓝 k, ∃ V, IsClopen V ∧ k ∈ V ∧ V ⊆ U) →
      ∀ (g : StepFunctions K), ∀ U ∈ 𝓝 g, ∃ V, IsClopen V ∧ g ∈ V ∧ V ⊆ U) :=
  ⟨fun _ ↦ inferInstance, fun _ ↦ inferInstance, exists_isClopen⟩

/-- Connectedness properties pass from the values to the step functions. -/
theorem connectedness : (ConnectedSpace K → ConnectedSpace (StepFunctions K)) ∧
    (ConnectedSpace K → LocallyConnectedSpace K → LocallyConnectedSpace (StepFunctions K)) ∧
    (PathConnectedSpace K → PathConnectedSpace (StepFunctions K)) ∧
    (PathConnectedSpace K → LocallyPathConnectedSpace K →
      LocallyPathConnectedSpace (StepFunctions K)) ∧
    (TotallyPathDisconnectedSpace K → TotallyPathDisconnectedSpace (StepFunctions K)) :=
  ⟨fun _ ↦ inferInstance, fun _ _ ↦ inferInstance, fun _ ↦ inferInstance,
    fun _ _ ↦ inferInstance, fun _ ↦ inferInstance⟩

/-- Density properties of the space of step functions. -/
theorem density [T2Space K] [Nontrivial K] : ¬SeparableSpace (StepFunctions K) ∧
    ¬FirstCountableTopology (StepFunctions K) ∧
    (SeparableSpace K → ∀ S : Set (Set (StepFunctions K)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  ⟨not_separableSpace, not_firstCountableTopology, fun _ ↦ countableChainCondition⟩

end StepFunctions

end TopologyByExample
