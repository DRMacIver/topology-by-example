/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Order.KonigLemma
public import Mathlib.Topology.MetricSpace.Completion
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Order.CompletePartialOrder
public import TopologyByExample.Theorems.Consolidated.GeneralLayer019
public import TopologyByExample.Theorems.Consolidated.GeneralLayer034
public import TopologyByExample.Theorems.Consolidated.TbeOp2248
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer007
public import TopologyByExample.OpenProblems.Resolved.Helpers.WijsmanBaire
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part02
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part03

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part04`

Consolidated from 36 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ZTopologyCounterexample.lean
section _Consolidated_001

/-!
# A locally compact Tychonoff space separating `Z`-compact-open and `Z`-Isbell topologies

We construct a closed (hence locally compact, Tychonoff, Hausdorff) subspace
`Space ⊆ OnePoint DiscOmegaOne × LongRay`, where `DiscOmegaOne` is `ω₁` with the discrete topology
and `LongRay` is the long ray `ω₁ × [0, 1)`:
`Y = ({∞} × L) ∪ ⋃_{α < ω₁} ({α} × [α, ω₁)_L)`.

Every fiber `F_∞ = {∞} × L` and `F_α = {α} × [α, ω₁)_L` is connected, and every open subset of `Y`
that is a union of fibers and contains `F_∞` must contain all but finitely many fibers `F_α`
(otherwise infinitely many missed fibers would accumulate below some countable ordinal `β`,
contradicting the finiteness of the excluded set in a neighborhood of `(∞, β)`).

Consequently, for every totally disconnected space `Z`:

* every `Z`-open subset of `Y` is a union of fibers, so `Set.univ` is `Z`-compact and `{Set.univ}`
  is Scott-open in `𝒪_Z(Y)`;
* yet `Y` is the increasing union of the open slabs `slab β = {p ∈ Y | p.2 < (β, 0)}`, where each
  `slab β` is disjoint from the clopen fiber `F_β`.

Whenever `Z` has an isolated point `z₀` and another point `z₁ ≠ z₀` (in particular, `Z = Bool` and
`Z = OnePoint ℕ`), the singleton `{const z₀}` is open in both `zCompactOpenTopology Y Z` and
`zIsbellTopology Y Z`, but open in neither `ContinuousMap.compactOpen` nor `stdIsbellTopology Y Z`.
Moreover, `Y ⊕ Unit` is `Bool`-corecompact, yet composition
`C(Y, Y ⊕ Unit) × C(Y ⊕ Unit, Bool) → C(Y, Bool)` fails to be continuous for the `Z`-Isbell
topologies.

This construction is used to resolve four `Z`-Isbell questions of Georgiou, Megaritis and
Papadopoulos (*Questions and Answers in General Topology* 32 (2014), pp. 31–32): `TBE-OP-4659`,
`TBE-OP-4730`, `TBE-OP-4760`, and `TBE-OP-4797`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample
open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.ZTopologyCounterexample

/-! ### The discrete `ω₁` and its one-point compactification -/

/-- The first uncountable ordinal equipped with the discrete topology. -/
structure DiscOmegaOne : Type where
  /-- The underlying countable ordinal. -/
  val : OmegaOne

instance instTopologicalSpaceDiscOmegaOne : TopologicalSpace DiscOmegaOne := ⊥

instance instDiscreteTopologyDiscOmegaOne : DiscreteTopology DiscOmegaOne := ⟨rfl⟩

/-- The one-point compactification of discrete `ω₁`. -/
abbrev Q : Type := OnePoint DiscOmegaOne

/-- Embed `α : OmegaOne` into `Q`. -/
def toQ (α : OmegaOne) : Q := (⟨α⟩ : DiscOmegaOne)

theorem toQ_injective : Injective toQ := fun _ _ h ↦ by
  have h1 : (⟨_⟩ : DiscOmegaOne) = ⟨_⟩ := OnePoint.coe_injective h
  exact congrArg DiscOmegaOne.val h1

theorem toQ_ne_infty (α : OmegaOne) : toQ α ≠ (OnePoint.infty : Q) :=
  OnePoint.coe_ne_infty _

theorem isOpen_singleton_toQ (α : OmegaOne) : IsOpen ({toQ α} : Set Q) := by
  have h : ({toQ α} : Set Q) = OnePoint.some '' ({⟨α⟩} : Set DiscOmegaOne) := by
    simp only [toQ, image_singleton]
  rw [h]
  exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)

theorem isClosed_singleton_toQ (α : OmegaOne) : IsClosed ({toQ α} : Set Q) :=
  isClosed_singleton

theorem isClopen_singleton_toQ (α : OmegaOne) : IsClopen ({toQ α} : Set Q) :=
  ⟨isClosed_singleton_toQ α, isOpen_singleton_toQ α⟩

/-- An open neighborhood of `∞` in `OnePoint DiscOmegaOne` misses only finitely many ordinals. -/
theorem finite_compl_preimage_toQ {U : Set Q} (hU : IsOpen U) (hinf : (OnePoint.infty : Q) ∈ U) :
    {α : OmegaOne | toQ α ∉ U}.Finite := by
  have hcomp : IsCompact ((OnePoint.some ⁻¹' U)ᶜ : Set DiscOmegaOne) :=
    ((OnePoint.isOpen_iff_of_mem hinf).mp hU).2
  have hfin : ((OnePoint.some ⁻¹' U)ᶜ : Set DiscOmegaOne).Finite :=
    isCompact_iff_finite.mp hcomp
  refine (hfin.image DiscOmegaOne.val).subset fun α hα ↦ ?_
  exact ⟨⟨α⟩, hα, rfl⟩

/-! ### The space `Y ⊆ Q × LongRay` and its fibers -/

/-- The closed subset `({∞} × L) ∪ ⋃_{α < ω₁} ({α} × [α, ω₁)_L)` of `Q × LongRay`. -/
def Carrier : Set (Q × LongRay) :=
  {p | ∀ α : OmegaOne, p.1 = toQ α → LongRay.ofOmegaOne α ≤ p.2}

/-- The counterexample space `Y`. -/
abbrev Space : Type := Carrier

/-- The fiber over `∞`. -/
def inftyFiber : Set Space := {p | p.val.1 = (OnePoint.infty : Q)}

/-- The fiber over `α : OmegaOne`. -/
def fiber (α : OmegaOne) : Set Space := {p | p.val.1 = toQ α}

/-- A point `(∞, t)` on `inftyFiber`. -/
noncomputable def inftyPt (t : LongRay) : Space :=
  ⟨(OnePoint.infty, t), fun α h ↦ absurd h.symm (toQ_ne_infty α)⟩

/-- The base point `(α, ofOmegaOne α)` on `fiber α`. -/
noncomputable def fiberBasePt (α : OmegaOne) : Space :=
  ⟨(toQ α, LongRay.ofOmegaOne α), fun β h ↦ by
    have hβα : β = α := toQ_injective h.symm
    subst hβα
    exact le_rfl⟩

theorem mem_inftyFiber_inftyPt (t : LongRay) : inftyPt t ∈ inftyFiber := rfl

theorem mem_fiber_fiberBasePt (α : OmegaOne) : fiberBasePt α ∈ fiber α := rfl

theorem isClopen_fiber (α : OmegaOne) : IsClopen (fiber α) := by
  have h : fiber α = (fun p : Space ↦ p.val.1) ⁻¹' {toQ α} := rfl
  rw [h]
  exact (isClopen_singleton_toQ α).preimage (continuous_fst.comp continuous_subtypeVal)

theorem isConnected_inftyFiber : IsConnected inftyFiber := by
  have hcont : Continuous inftyPt :=
    Continuous.subtype_mk (continuous_const.prodMk continuous_id) _
  have hrange : range inftyPt = inftyFiber := by
    ext ⟨⟨q, t⟩, hp⟩
    constructor
    · rintro ⟨t', h⟩
      have hq : (OnePoint.infty : Q) = q := congrArg (fun p : Space ↦ p.val.1) h
      exact hq.symm
    · intro hq
      exact ⟨t, Subtype.ext (Prod.ext hq.symm rfl)⟩
  have : ConnectedSpace LongRay :=
    { toPreconnectedSpace := inferInstance, toNonempty := inferInstance }
  rw [← hrange]
  exact isConnected_range hcont

theorem isConnected_fiber (α : OmegaOne) : IsConnected (fiber α) := by
  let g : Set.Ici (LongRay.ofOmegaOne α) → Space := fun t ↦
    ⟨(toQ α, t.val), fun β h ↦ by
      have hβα : β = α := toQ_injective h.symm
      subst hβα
      exact t.property⟩
  have hcont : Continuous g :=
    Continuous.subtype_mk (continuous_const.prodMk continuous_subtypeVal) _
  have hrange : range g = fiber α := by
    ext ⟨⟨q, t⟩, hp⟩
    constructor
    · rintro ⟨⟨t', ht'⟩, h⟩
      have hq : toQ α = q := congrArg (fun p : Space ↦ p.val.1) h
      exact hq.symm
    · intro hq
      refine ⟨⟨t, hp α hq⟩, Subtype.ext (Prod.ext hq.symm rfl)⟩
  have hIci : IsConnected (Set.Ici (LongRay.ofOmegaOne α)) :=
    ⟨⟨LongRay.ofOmegaOne α, mem_Ici.mpr le_rfl⟩, isPreconnected_Ici⟩
  have : ConnectedSpace (Set.Ici (LongRay.ofOmegaOne α)) :=
    Subtype.connectedSpace hIci
  rw [← hrange]
  exact isConnected_range hcont

/-- Every point of `Space` lies either in `inftyFiber` or in `fiber α` for some `α`. -/
theorem mem_inftyFiber_or_exists_fiber (p : Space) :
    p ∈ inftyFiber ∨ ∃ α : OmegaOne, p ∈ fiber α := by
  rcases p with ⟨⟨q, t⟩, hp⟩
  cases q with
  | none => exact Or.inl rfl
  | some d => exact Or.inr ⟨d.val, rfl⟩

/-- Every open union of fibers containing `inftyFiber` contains all but finitely many `fiber α`. -/
theorem finite_missed_fibers {W : Set Space} (hW : IsOpen W)
    (hinf : inftyFiber ⊆ W)
    (hfib : ∀ α : OmegaOne, (fiber α ∩ W).Nonempty → fiber α ⊆ W) :
    {α : OmegaOne | ¬ fiber α ⊆ W}.Finite := by
  set S : Set OmegaOne := {α : OmegaOne | ¬ fiber α ⊆ W}
  have hIic : ∀ β : OmegaOne, (S ∩ Set.Iic β).Finite := by
    intro β
    have hmem : inftyPt (LongRay.ofOmegaOne β) ∈ W := hinf (mem_inftyFiber_inftyPt _)
    rw [isOpen_induced_iff] at hW
    obtain ⟨O, hO, rfl⟩ := hW
    obtain ⟨U, V, hU, hV, hinfU, hβV, hUV⟩ :=
      isOpen_prod_iff.mp hO (OnePoint.infty : Q) (LongRay.ofOmegaOne β) hmem
    refine (finite_compl_preimage_toQ hU hinfU).subset fun α hα ↦ ?_
    rcases hα with ⟨hαS, hαβ⟩
    intro hαU
    let q : Space := ⟨(toQ α, LongRay.ofOmegaOne β), fun γ hγ ↦ by
      have hγα : γ = α := toQ_injective hγ.symm
      subst hγα
      exact LongRay.strictMono_ofOmegaOne.monotone hαβ⟩
    have hqW : q ∈ Subtype.val ⁻¹' O := hUV (mk_mem_prod hαU hβV)
    exact hαS (hfib α ⟨q, rfl, hqW⟩)
  by_contra hSinf
  have hInf : S.Infinite := hSinf
  let e : ℕ ↪ S := hInf.natEmbedding
  let f : ℕ → OmegaOne := fun n ↦ (e n).val
  have hf_inj : Injective f := Subtype.val_injective.comp e.injective
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (Set.countable_range f)
  have hsub : range f ⊆ S ∩ Set.Iic β := by
    rintro _ ⟨n, rfl⟩
    exact ⟨(e n).property, hβ ⟨n, rfl⟩⟩
  exact (Set.infinite_range_of_injective hf_inj) ((hIic β).subset hsub)

/-! ### `Z`-compactness and `Z`-Scott-openness for totally disconnected `Z` -/

theorem subset_preimage_of_isConnected_of_totallyDisconnected {Z : Type} [TopologicalSpace Z]
    [TotallyDisconnectedSpace Z] {f : C(Space, Z)} {U : Set Z} {A : Set Space}
    (hA : IsConnected A) (hinter : (A ∩ f ⁻¹' U).Nonempty) : A ⊆ f ⁻¹' U := by
  obtain ⟨x, hxA, hxU⟩ := hinter
  intro y hyA
  have hsub : (f '' A).Subsingleton :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ (f '' A) (subset_univ _)
      (hA.isPreconnected.image f f.continuous.continuousOn)
  have hfy : f y = f x := hsub ⟨y, hyA, rfl⟩ ⟨x, hxA, rfl⟩
  simpa only [mem_preimage, hfy] using hxU

/-- For any totally disconnected space `Z`, `Set.univ : Set Space` is `Z`-compact. -/
theorem isZCompact_univ (Z : Type) [TopologicalSpace Z] [TotallyDisconnectedSpace Z] :
    IsZCompact Z (Set.univ : Set Space) := by
  classical
  intro 𝒰 h𝒰 hcov
  have h0 : inftyPt (⊥ : LongRay) ∈ ⋃₀ 𝒰 := hcov (mem_univ _)
  obtain ⟨W₀, hW₀𝒰, hptW₀⟩ := mem_sUnion.mp h0
  obtain ⟨f₀, U₀, hU₀, rfl⟩ := h𝒰 W₀ hW₀𝒰
  have hinfW₀ : inftyFiber ⊆ f₀ ⁻¹' U₀ :=
    subset_preimage_of_isConnected_of_totallyDisconnected isConnected_inftyFiber
      ⟨inftyPt ⊥, mem_inftyFiber_inftyPt ⊥, hptW₀⟩
  have hfibW₀ : ∀ α : OmegaOne, (fiber α ∩ f₀ ⁻¹' U₀).Nonempty → fiber α ⊆ f₀ ⁻¹' U₀ :=
    fun α hne ↦ subset_preimage_of_isConnected_of_totallyDisconnected (isConnected_fiber α) hne
  have hSfin : {α : OmegaOne | ¬ fiber α ⊆ f₀ ⁻¹' U₀}.Finite :=
    finite_missed_fibers (hU₀.preimage f₀.continuous) hinfW₀ hfibW₀
  have hpick : ∀ α : OmegaOne, ∃ W ∈ 𝒰, fiber α ⊆ W := fun α ↦ by
    obtain ⟨W, hW𝒰, hptW⟩ := mem_sUnion.mp (hcov (mem_univ (fiberBasePt α)))
    obtain ⟨f, U, _, rfl⟩ := h𝒰 W hW𝒰
    exact ⟨f ⁻¹' U, hW𝒰,
      subset_preimage_of_isConnected_of_totallyDisconnected (isConnected_fiber α)
        ⟨fiberBasePt α, mem_fiber_fiberBasePt α, hptW⟩⟩
  choose g hg𝒰 hgfib using hpick
  refine ⟨insert (f₀ ⁻¹' U₀) (hSfin.toFinset.image g), ?_, ?_⟩
  · intro W hW
    rcases Finset.mem_insert.mp hW with rfl | hW'
    · exact hW₀𝒰
    · obtain ⟨α, _, rfl⟩ := Finset.mem_image.mp hW'
      exact hg𝒰 α
  · intro p _
    rcases mem_inftyFiber_or_exists_fiber p with hp | ⟨α, hp⟩
    · exact mem_biUnion (Finset.mem_insert_self _ _) (hinfW₀ hp)
    · by_cases hα : fiber α ⊆ f₀ ⁻¹' U₀
      · exact mem_biUnion (Finset.mem_insert_self _ _) (hα hp)
      · have hαS : α ∈ hSfin.toFinset := hSfin.mem_toFinset.mpr hα
        exact mem_biUnion (Finset.mem_insert_of_mem (Finset.mem_image_of_mem g hαS)) (hgfib α hp)

/-- For any nonempty totally disconnected `Z`, `{Set.univ}` is Scott-open in `𝒪_Z(Space)`. -/
theorem isZScottOpen_singleton_univ (Z : Type) [TopologicalSpace Z] [TotallyDisconnectedSpace Z]
    [Nonempty Z] : IsZScottOpen Space Z ({Set.univ} : Set (Set Space)) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro W rfl
    exact ⟨ContinuousMap.const Space (Classical.arbitrary Z), Set.univ, isOpen_univ, rfl⟩
  · rintro W₁ W₂ rfl _ hsub
    exact eq_univ_of_univ_subset hsub
  · intro 𝒰 h𝒰 hU
    obtain ⟨F, hF𝒰, hcov⟩ := isZCompact_univ Z 𝒰 h𝒰 hU.symm.subset
    exact ⟨F, hF𝒰, eq_univ_of_univ_subset hcov⟩

/-! ### The increasing open slabs `slab β` and switching maps -/

/-- The open slab `{p ∈ Space | p.2 < ofOmegaOne β}`. -/
def slab (β : OmegaOne) : Set Space := {p | p.val.2 < LongRay.ofOmegaOne β}

theorem isOpen_slab (β : OmegaOne) : IsOpen (slab β) :=
  isOpen_Iio.preimage (continuous_snd.comp continuous_subtypeVal)

theorem slab_mono : Monotone slab := fun _ _ h _ hp ↦
  lt_of_lt_of_le hp (LongRay.strictMono_ofOmegaOne.monotone h)

theorem iUnion_slab : (⋃ β : OmegaOne, slab β) = Set.univ := by
  ext p
  simp only [mem_iUnion, slab, mem_ofPred_eq, mem_univ, iff_true]
  refine ⟨Order.succ (ofLex p.val.2).1, ?_⟩
  obtain ⟨⟨γ, t⟩, ht⟩ := toLex.surjective p.val.2
  rw [← ht]
  exact Prod.Lex.toLex_lt_toLex.2 (Or.inl (Order.lt_succ γ))

theorem disjoint_slab_fiber (α : OmegaOne) : Disjoint (slab α) (fiber α) := by
  rw [Set.disjoint_left]
  intro p hpSlab hpFib
  have hle : LongRay.ofOmegaOne α ≤ p.val.2 := p.property α hpFib
  exact not_lt_of_ge hle hpSlab

/-- Every compact subset of `Space` is contained in some `slab α`. -/
theorem exists_slab_superset_of_isCompact {K : Set Space} (hK : IsCompact K) :
    ∃ α : OmegaOne, K ⊆ slab α := by
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover slab isOpen_slab
    (by rw [iUnion_slab]; exact subset_univ _)
  refine ⟨F.sup id, hF.trans ?_⟩
  exact iUnion₂_subset fun β hβ ↦ slab_mono (Finset.le_sup (f := id) hβ)

/-- The continuous map sending `fiber α` to `z₁` and everything else to `z₀`. -/
noncomputable def switchMap {Z : Type} [TopologicalSpace Z] (α : OmegaOne) (z₀ z₁ : Z) :
    C(Space, Z) := by
  classical
  refine ⟨fun p ↦ if p ∈ fiber α then z₁ else z₀, ?_⟩
  rw [continuous_def]
  intro U _
  by_cases h1 : z₁ ∈ U <;> by_cases h0 : z₀ ∈ U
  · convert isOpen_univ using 1
    ext p; by_cases hp : p ∈ fiber α <;> simp [hp, h1, h0]
  · convert (isClopen_fiber α).isOpen using 1
    ext p; by_cases hp : p ∈ fiber α <;> simp [hp, h1, h0]
  · convert (isClopen_fiber α).compl.isOpen using 1
    ext p; by_cases hp : p ∈ fiber α <;> simp [hp, h1, h0]
  · convert isOpen_empty using 1
    ext p; by_cases hp : p ∈ fiber α <;> simp [hp, h1, h0]

theorem switchMap_apply_of_mem {Z : Type} [TopologicalSpace Z] (α : OmegaOne) (z₀ z₁ : Z)
    {p : Space} (hp : p ∈ fiber α) : switchMap α z₀ z₁ p = z₁ := by
  classical
  simp only [switchMap, ContinuousMap.coe_mk, hp, ↓reduceIte]

theorem switchMap_apply_of_not_mem {Z : Type} [TopologicalSpace Z] (α : OmegaOne) (z₀ z₁ : Z)
    {p : Space} (hp : p ∉ fiber α) : switchMap α z₀ z₁ p = z₀ := by
  classical
  simp only [switchMap, ContinuousMap.coe_mk, hp, ↓reduceIte]

/-! ### General separation theorems for `zCompactOpenTopology` and `zIsbellTopology` -/

/-- For any totally disconnected `Z` with an isolated point `z₀` and another point `z₁ ≠ z₀`,
`zCompactOpenTopology Space Z ≠ ContinuousMap.compactOpen`. -/
theorem zCompactOpenTopology_ne_compactOpen (Z : Type) [TopologicalSpace Z]
    [TotallyDisconnectedSpace Z] (z₀ z₁ : Z) (hz₀ : IsOpen ({z₀} : Set Z)) (hne : z₁ ≠ z₀) :
    zCompactOpenTopology Space Z ≠ ContinuousMap.compactOpen := by
  intro heq
  let c₀ : C(Space, Z) := ContinuousMap.const Space z₀
  have hS_eq : ({c₀} : Set C(Space, Z)) =
      {f : C(Space, Z) | (f : Space → Z) '' Set.univ ⊆ {z₀}} := by
    ext f
    simp only [mem_singleton_iff, mem_ofPred_eq, image_univ, range_subset_iff,
      ContinuousMap.ext_iff, ContinuousMap.const_apply, c₀]
  have hS_zopen : @IsOpen C(Space, Z) (zCompactOpenTopology Space Z) {c₀} := by
    rw [hS_eq]
    exact isOpen_generateFrom_of_mem ⟨Set.univ, {z₀}, isZCompact_univ Z, hz₀, rfl⟩
  have hS_co : @IsOpen C(Space, Z) ContinuousMap.compactOpen {c₀} := by
    rwa [← heq]
  rw [ContinuousMap.compactOpen_eq] at hS_co
  have hB := @TopologicalSpace.isTopologicalBasis_of_subbasis C(Space, Z)
    (TopologicalSpace.generateFrom
      (image2 (fun (K : Set Space) (U : Set Z) ↦ {f : C(Space, Z) | MapsTo f K U})
        {K | IsCompact K} {U | IsOpen U})) _ rfl
  obtain ⟨B, ⟨F, ⟨hFfin, hFsub⟩, rfl⟩, hc₀B, hBsub⟩ :=
    (hB.isOpen_iff).mp hS_co c₀ rfl
  have hFspec : ∀ s ∈ F, ∃ K U, IsCompact K ∧ IsOpen U ∧
      s = {f : C(Space, Z) | MapsTo f K U} := fun s hs ↦ by
    obtain ⟨K, hK, U, hU, rfl⟩ := hFsub hs
    exact ⟨K, U, hK, hU, rfl⟩
  let Ks : F → Set Space := fun s ↦ (hFspec s.val s.property).choose
  have : Finite F := hFfin.to_subtype
  have hKunion : IsCompact (⋃ s : F, Ks s) := isCompact_iUnion fun s ↦
    (hFspec s.val s.property).choose_spec.choose_spec.1
  obtain ⟨α, hα⟩ := exists_slab_superset_of_isCompact hKunion
  let f : C(Space, Z) := switchMap α z₀ z₁
  have hfB : f ∈ ⋂₀ F := by
    intro s hs
    have hc₀s : c₀ ∈ s := hc₀B s hs
    set K := (hFspec s hs).choose
    set U := (hFspec s hs).choose_spec.choose
    have hseq : s = {g : C(Space, Z) | MapsTo g K U} :=
      (hFspec s hs).choose_spec.choose_spec.2.2
    rw [hseq] at hc₀s ⊢
    intro p hpK
    have hpSlab : p ∈ slab α := hα (mem_iUnion.mpr ⟨⟨s, hs⟩, hpK⟩)
    have hpNotFib : p ∉ fiber α := Set.disjoint_left.mp (disjoint_slab_fiber α) hpSlab
    have hfp : f p = c₀ p := by
      simp only [switchMap_apply_of_not_mem α z₀ z₁ hpNotFib, ContinuousMap.const_apply, f, c₀]
    rw [hfp]
    exact hc₀s hpK
  have hfeq : f = c₀ := hBsub hfB
  have hval := DFunLike.congr_fun hfeq (fiberBasePt α)
  rw [switchMap_apply_of_mem α z₀ z₁ (mem_fiber_fiberBasePt α)] at hval
  exact hne hval

/-- For any totally disconnected `Z` with an isolated point `z₀` and another point `z₁ ≠ z₀`,
`zIsbellTopology Space Z ≠ stdIsbellTopology Space Z`. -/
theorem zIsbellTopology_ne_stdIsbellTopology (Z : Type) [TopologicalSpace Z]
    [TotallyDisconnectedSpace Z] (z₀ z₁ : Z) (hz₀ : IsOpen ({z₀} : Set Z)) (hne : z₁ ≠ z₀) :
    zIsbellTopology Space Z ≠ stdIsbellTopology Space Z := by
  classical
  have : Nonempty Z := ⟨z₀⟩
  intro heq
  let c₀ : C(Space, Z) := ContinuousMap.const Space z₀
  have hS_eq : ({c₀} : Set C(Space, Z)) =
      {f : C(Space, Z) | (f : Space → Z) ⁻¹' {z₀} ∈ ({Set.univ} : Set (Set Space))} := by
    ext f
    simp only [mem_singleton_iff, mem_ofPred_eq, ContinuousMap.ext_iff, ContinuousMap.const_apply,
      c₀]
    constructor
    · intro h
      ext p
      simp only [mem_preimage, h p, mem_singleton_iff, mem_univ]
    · intro h p
      have hp : p ∈ (f : Space → Z) ⁻¹' {z₀} := by rw [h]; exact mem_univ p
      exact hp
  have hS_zopen : @IsOpen C(Space, Z) (zIsbellTopology Space Z) {c₀} := by
    rw [hS_eq]
    exact isOpen_generateFrom_of_mem
      ⟨{Set.univ}, {z₀}, isZScottOpen_singleton_univ Z, hz₀, rfl⟩
  have hS_std : @IsOpen C(Space, Z) (stdIsbellTopology Space Z) {c₀} := by
    rwa [← heq]
  have hB := @TopologicalSpace.isTopologicalBasis_of_subbasis C(Space, Z)
    (stdIsbellTopology Space Z) _ rfl
  obtain ⟨B, ⟨F, ⟨hFfin, hFsub⟩, rfl⟩, hc₀B, hBsub⟩ :=
    (@TopologicalSpace.IsTopologicalBasis.isOpen_iff _ (stdIsbellTopology Space Z) _ _ hB).mp
      hS_std c₀ rfl
  have hpick_β : ∀ s ∈ F, ∃ β : OmegaOne,
      ∀ f : C(Space, Z), (∀ p ∈ slab β, f p = c₀ p) → f ∈ s := by
    intro s hs
    obtain ⟨H, U, _, hHup, hHscott, hUopen, rfl⟩ := hFsub hs
    have hc₀s : c₀ ⁻¹' U ∈ H := hc₀B _ hs
    let 𝒰 : Set (Set Space) := range fun β : OmegaOne ↦ c₀ ⁻¹' U ∩ slab β
    have h𝒰open : ∀ W ∈ 𝒰, IsOpen W := by
      rintro W ⟨β, rfl⟩
      exact (hUopen.preimage c₀.continuous).inter (isOpen_slab β)
    have h𝒰union : ⋃₀ 𝒰 = c₀ ⁻¹' U := by
      rw [sUnion_range, ← inter_iUnion, iUnion_slab, inter_univ]
    obtain ⟨E, hEsub, hEmem⟩ := hHscott 𝒰 h𝒰open (by rw [h𝒰union]; exact hc₀s)
    have hEidx : ∀ W ∈ E, ∃ β : OmegaOne, W = c₀ ⁻¹' U ∩ slab β := fun W hW ↦ by
      obtain ⟨β, hβ⟩ := hEsub W hW
      exact ⟨β, hβ.symm⟩
    let β₀ : OmegaOne := E.attach.sup fun W ↦ (hEidx W.val W.property).choose
    refine ⟨β₀, fun f hf ↦ ?_⟩
    have hsub1 : (⋃ W ∈ E, W) ⊆ c₀ ⁻¹' U ∩ slab β₀ := by
      refine iUnion₂_subset fun W hW ↦ ?_
      have hWeq : W = c₀ ⁻¹' U ∩ slab (hEidx W hW).choose := (hEidx W hW).choose_spec
      rw [hWeq]
      have hle : (hEidx W hW).choose ≤ β₀ :=
        Finset.le_sup (f := fun W : {x // x ∈ E} ↦ (hEidx W.val W.property).choose)
          (Finset.mem_attach E ⟨W, hW⟩)
      exact inter_subset_inter_right _ (slab_mono hle)
    have hsub2 : c₀ ⁻¹' U ∩ slab β₀ ⊆ f ⁻¹' U := by
      rintro p ⟨hpU, hpSlab⟩
      simpa only [mem_preimage, hf p hpSlab] using hpU
    exact hHup _ _ hEmem (hUopen.preimage f.continuous) (hsub1.trans hsub2)
  let α : OmegaOne := hFfin.toFinset.attach.sup fun s ↦
    (hpick_β s.val (hFfin.mem_toFinset.mp s.property)).choose
  let f : C(Space, Z) := switchMap α z₀ z₁
  have hfB : f ∈ ⋂₀ F := by
    intro s hs
    have hsFin : s ∈ hFfin.toFinset := hFfin.mem_toFinset.mpr hs
    have hle : (hpick_β s hs).choose ≤ α :=
      Finset.le_sup (f := fun t : {x // x ∈ hFfin.toFinset} ↦
        (hpick_β t.val (hFfin.mem_toFinset.mp t.property)).choose)
        (Finset.mem_attach _ ⟨s, hsFin⟩)
    refine (hpick_β s hs).choose_spec f fun p hp ↦ ?_
    have hpα : p ∈ slab α := slab_mono hle hp
    have hpNotFib : p ∉ fiber α := Set.disjoint_left.mp (disjoint_slab_fiber α) hpα
    simp only [switchMap_apply_of_not_mem α z₀ z₁ hpNotFib, ContinuousMap.const_apply, f, c₀]
  have hfeq : f = c₀ := hBsub hfB
  have hval := DFunLike.congr_fun hfeq (fiberBasePt α)
  rw [switchMap_apply_of_mem α z₀ z₁ (mem_fiber_fiberBasePt α)] at hval
  exact hne hval

/-! ### `OnePoint ℕ` is totally disconnected with isolated point `0` -/

theorem isOpen_singleton_onePoint_nat (n : ℕ) :
    IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  have h : ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) = OnePoint.some '' ({n} : Set ℕ) := by simp
  rw [h]
  exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)

theorem isClopen_singleton_onePoint_nat (n : ℕ) :
    IsClopen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) :=
  ⟨isClosed_singleton, isOpen_singleton_onePoint_nat n⟩

theorem totallyDisconnectedSpace_onePoint_nat : TotallyDisconnectedSpace (OnePoint ℕ) := by
  refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
  by_contra hxy
  cases x with
  | infty =>
    cases y with
    | infty => exact hxy rfl
    | coe n =>
      have hsub := hs.subset_isClopen (isClopen_singleton_onePoint_nat n)
        ⟨(n : OnePoint ℕ), hy, rfl⟩
      exact OnePoint.coe_ne_infty n (hsub hx).symm
  | coe n =>
    have hsub := hs.subset_isClopen (isClopen_singleton_onePoint_nat n)
      ⟨(n : OnePoint ℕ), hx, rfl⟩
    exact hxy (hsub hy).symm

/-! ### Failure of continuity of composition for `Z`-Isbell topologies under `Z`-corecompactness -/

/-- `Space ⊕ Unit` is `Bool`-compact: every `Bool`-open cover has a finite subcover. -/
theorem isZCompact_univ_sum_unit_bool : IsZCompact Bool (Set.univ : Set (Space ⊕ Unit)) := by
  classical
  intro 𝒰 h𝒰 hcov
  let 𝒰₁ : Set (Set Space) := (fun W : Set (Space ⊕ Unit) ↦ Sum.inl ⁻¹' W) '' 𝒰
  have h𝒰₁ : ∀ V ∈ 𝒰₁, V ∈ zOpenSets Space Bool := by
    rintro V ⟨W, hW𝒰, rfl⟩
    obtain ⟨f, U, hU, rfl⟩ := h𝒰 W hW𝒰
    exact ⟨f.comp ⟨Sum.inl, continuous_inl⟩, U, hU, rfl⟩
  have hcov₁ : (Set.univ : Set Space) ⊆ ⋃₀ 𝒰₁ := by
    intro p _
    obtain ⟨W, hW𝒰, hpW⟩ := mem_sUnion.mp (hcov (mem_univ (Sum.inl p)))
    exact mem_sUnion.mpr ⟨Sum.inl ⁻¹' W, ⟨W, hW𝒰, rfl⟩, hpW⟩
  obtain ⟨F₁, hF₁sub, hF₁cov⟩ := isZCompact_univ Bool 𝒰₁ h𝒰₁ hcov₁
  have hlift : ∀ V ∈ F₁, ∃ W ∈ 𝒰, Sum.inl ⁻¹' W = V := fun V hV ↦ hF₁sub V hV
  obtain ⟨W_r, hW_r𝒰, hpt_r⟩ := mem_sUnion.mp (hcov (mem_univ (Sum.inr ())))
  refine ⟨insert W_r (F₁.attach.image fun V ↦ (hlift V.val V.property).choose), ?_, ?_⟩
  · intro W hW
    rcases Finset.mem_insert.mp hW with rfl | hW'
    · exact hW_r𝒰
    · obtain ⟨V, _, rfl⟩ := Finset.mem_image.mp hW'
      exact (hlift V.val V.property).choose_spec.1
  · intro x _
    cases x with
    | inr u =>
      cases u
      exact mem_biUnion (Finset.mem_insert_self _ _) hpt_r
    | inl p =>
      obtain ⟨V, hVF₁, hpV⟩ := mem_iUnion₂.mp (hF₁cov (mem_univ p))
      refine mem_biUnion (Finset.mem_insert_of_mem
        (Finset.mem_image_of_mem (fun V : {V // V ∈ F₁} ↦ (hlift V.val V.property).choose)
          (Finset.mem_attach F₁ ⟨V, hVF₁⟩))) ?_
      have heq := (hlift V hVF₁).choose_spec.2
      change p ∈ Sum.inl ⁻¹' (hlift V hVF₁).choose
      rw [heq]
      exact hpV

/-- `Space ⊕ Unit` is `Bool`-corecompact. -/
theorem isZCoreCompact_sum_unit_bool : IsZCoreCompact (Space ⊕ Unit) Bool := by
  classical
  intro y U hU hyU
  refine ⟨U, hU, hyU, subset_rfl, fun 𝒰 h𝒰 hUcov ↦ ?_⟩
  obtain ⟨f, O, _, rfl⟩ := hU
  have hUc : (f ⁻¹' O)ᶜ ∈ zOpenSets (Space ⊕ Unit) Bool :=
    ⟨f, Oᶜ, isOpen_discrete _, rfl⟩
  let 𝒰' : Set (Set (Space ⊕ Unit)) := insert (f ⁻¹' O)ᶜ 𝒰
  have h𝒰' : ∀ W ∈ 𝒰', W ∈ zOpenSets (Space ⊕ Unit) Bool := by
    intro W hW
    rcases mem_insert_iff.mp hW with rfl | hW𝒰
    · exact hUc
    · exact h𝒰 W hW𝒰
  have hcov' : (Set.univ : Set (Space ⊕ Unit)) ⊆ ⋃₀ 𝒰' := by
    intro x _
    by_cases hx : x ∈ f ⁻¹' O
    · obtain ⟨W, hW𝒰, hxW⟩ := mem_sUnion.mp (hUcov hx)
      exact mem_sUnion.mpr ⟨W, mem_insert_of_mem _ hW𝒰, hxW⟩
    · exact mem_sUnion.mpr ⟨(f ⁻¹' O)ᶜ, mem_insert _ _, hx⟩
  obtain ⟨F', hF'sub, hF'cov⟩ := isZCompact_univ_sum_unit_bool 𝒰' h𝒰' hcov'
  refine ⟨F'.filter (· ∈ 𝒰), fun W hW ↦ (Finset.mem_filter.mp hW).2, ?_⟩
  intro x hx
  obtain ⟨W, hWF', hxW⟩ := mem_iUnion₂.mp (hF'cov (mem_univ x))
  have hW𝒰 : W ∈ 𝒰 := by
    rcases mem_insert_iff.mp (hF'sub W hWF') with rfl | hW𝒰
    · exact absurd hx hxW
    · exact hW𝒰
  exact mem_biUnion (Finset.mem_filter.mpr ⟨hWF', hW𝒰⟩) hxW

/-- Every open subset of `Space` is `(Space ⊕ Unit)`-open (via `Sum.inl`). -/
theorem mem_zOpenSets_sum_unit_of_isOpen {W : Set Space} (hW : IsOpen W) :
    W ∈ zOpenSets Space (Space ⊕ Unit) :=
  ⟨⟨Sum.inl, continuous_inl⟩, Sum.inl '' W, isOpenMap_inl _ hW,
    (preimage_image_eq W Sum.inl_injective).symm⟩

/-- Composition `C(Space, Space ⊕ Unit) × C(Space ⊕ Unit, Bool) → C(Space, Bool)` is not continuous
with respect to the `Z`-Isbell topologies, even though `Space ⊕ Unit` is `Bool`-corecompact. -/
theorem not_continuous_comp_zIsbell :
    ¬ @Continuous (C(Space, Space ⊕ Unit) × C(Space ⊕ Unit, Bool)) C(Space, Bool)
      (@instTopologicalSpaceProd _ _
        (zIsbellTopology Space (Space ⊕ Unit)) (zIsbellTopology (Space ⊕ Unit) Bool))
      (zIsbellTopology Space Bool)
      (fun p ↦ p.2.comp p.1) := by
  classical
  intro hcont
  let f₀ : C(Space, Space ⊕ Unit) := ⟨Sum.inl, continuous_inl⟩
  let g₀ : C(Space ⊕ Unit, Bool) :=
    ⟨Sum.elim (fun _ ↦ true) (fun _ ↦ false),
      Continuous.sumElim continuous_const continuous_const⟩
  let c₀ : C(Space, Bool) := ContinuousMap.const Space true
  have hgf : g₀.comp f₀ = c₀ := by
    ext p; rfl
  have hS_eq : ({c₀} : Set C(Space, Bool)) =
      {h : C(Space, Bool) | (h : Space → Bool) ⁻¹' {true} ∈ ({Set.univ} : Set (Set Space))} := by
    ext h
    simp only [mem_singleton_iff, mem_ofPred_eq, ContinuousMap.ext_iff, ContinuousMap.const_apply,
      c₀]
    constructor
    · intro hh
      ext p
      simp only [mem_preimage, hh p, mem_singleton_iff, mem_univ]
    · intro hh p
      have hp : p ∈ (h : Space → Bool) ⁻¹' {true} := by rw [hh]; exact mem_univ p
      exact hp
  have hS_open : @IsOpen C(Space, Bool) (zIsbellTopology Space Bool) {c₀} := by
    rw [hS_eq]
    exact isOpen_generateFrom_of_mem
      ⟨{Set.univ}, {true}, isZScottOpen_singleton_univ Bool, isOpen_discrete _, rfl⟩
  let t1 : TopologicalSpace C(Space, Space ⊕ Unit) := zIsbellTopology Space (Space ⊕ Unit)
  let t2 : TopologicalSpace C(Space ⊕ Unit, Bool) := zIsbellTopology (Space ⊕ Unit) Bool
  let t3 : TopologicalSpace C(Space, Bool) := zIsbellTopology Space Bool
  let tprod : TopologicalSpace (C(Space, Space ⊕ Unit) × C(Space ⊕ Unit, Bool)) :=
    @instTopologicalSpaceProd _ _ t1 t2
  have hpre_open : @IsOpen _ tprod
      ((fun p : C(Space, Space ⊕ Unit) × C(Space ⊕ Unit, Bool) ↦ p.2.comp p.1) ⁻¹' {c₀}) :=
    @Continuous.isOpen_preimage _ _ tprod t3 _ hcont {c₀} hS_open
  let slice : Set C(Space, Space ⊕ Unit) := {f | g₀.comp f = c₀}
  have hmk : @Continuous C(Space, Space ⊕ Unit)
      (C(Space, Space ⊕ Unit) × C(Space ⊕ Unit, Bool)) t1 tprod (fun f ↦ (f, g₀)) :=
    @Continuous.prodMk _ _ _ t1 t2 t1 _ _ (@continuous_id _ t1) (@continuous_const _ _ t1 t2 g₀)
  have hslice_open : @IsOpen C(Space, Space ⊕ Unit) t1 slice :=
    @Continuous.isOpen_preimage _ _ t1 tprod _ hmk _ hpre_open
  have hB := @TopologicalSpace.isTopologicalBasis_of_subbasis C(Space, Space ⊕ Unit) t1 _ rfl
  obtain ⟨B, ⟨F, ⟨hFfin, hFsub⟩, rfl⟩, hf₀B, hBsub⟩ :=
    (@TopologicalSpace.IsTopologicalBasis.isOpen_iff _ t1 _ _ hB).mp hslice_open f₀ hgf
  have hpick_β : ∀ s ∈ F, ∃ β : OmegaOne,
      ∀ f : C(Space, Space ⊕ Unit), (∀ p ∈ slab β, f p = f₀ p) → f ∈ s := by
    intro s hs
    obtain ⟨H, V, ⟨_, hHup, hHscott⟩, hVopen, rfl⟩ := hFsub hs
    have hf₀s : f₀ ⁻¹' V ∈ H := hf₀B _ hs
    let 𝒰 : Set (Set Space) := range fun β : OmegaOne ↦ f₀ ⁻¹' V ∩ slab β
    have h𝒰z : ∀ W ∈ 𝒰, W ∈ zOpenSets Space (Space ⊕ Unit) := by
      rintro W ⟨β, rfl⟩
      exact mem_zOpenSets_sum_unit_of_isOpen
        ((hVopen.preimage f₀.continuous).inter (isOpen_slab β))
    have h𝒰union : ⋃₀ 𝒰 = f₀ ⁻¹' V := by
      rw [sUnion_range, ← inter_iUnion, iUnion_slab, inter_univ]
    obtain ⟨E, hEsub, hEmem⟩ := hHscott 𝒰 h𝒰z (by rw [h𝒰union]; exact hf₀s)
    have hEidx : ∀ W ∈ E, ∃ β : OmegaOne, W = f₀ ⁻¹' V ∩ slab β := fun W hW ↦ by
      obtain ⟨β, hβ⟩ := hEsub W hW
      exact ⟨β, hβ.symm⟩
    let β₀ : OmegaOne := E.attach.sup fun W ↦ (hEidx W.val W.property).choose
    refine ⟨β₀, fun f hf ↦ ?_⟩
    have hsub1 : (⋃ W ∈ E, W) ⊆ f₀ ⁻¹' V ∩ slab β₀ := by
      refine iUnion₂_subset fun W hW ↦ ?_
      have hWeq : W = f₀ ⁻¹' V ∩ slab (hEidx W hW).choose := (hEidx W hW).choose_spec
      rw [hWeq]
      have hle : (hEidx W hW).choose ≤ β₀ :=
        Finset.le_sup (f := fun W : {x // x ∈ E} ↦ (hEidx W.val W.property).choose)
          (Finset.mem_attach E ⟨W, hW⟩)
      exact inter_subset_inter_right _ (slab_mono hle)
    have hsub2 : f₀ ⁻¹' V ∩ slab β₀ ⊆ f ⁻¹' V := by
      rintro p ⟨hpV, hpSlab⟩
      simpa only [mem_preimage, hf p hpSlab] using hpV
    exact hHup _ _ hEmem ⟨f, V, hVopen, rfl⟩ (hsub1.trans hsub2)
  let α : OmegaOne := hFfin.toFinset.attach.sup fun s ↦
    (hpick_β s.val (hFfin.mem_toFinset.mp s.property)).choose
  let f' : C(Space, Space ⊕ Unit) :=
    ⟨fun p ↦ if p ∈ fiber α then Sum.inr () else Sum.inl p, by
      rw [continuous_def]
      intro V hV
      have h1 : (fun p : Space ↦ if p ∈ fiber α then Sum.inr () else Sum.inl p) ⁻¹' V =
          (if Sum.inr () ∈ V then fiber α else ∅) ∪ ((fiber α)ᶜ ∩ Sum.inl ⁻¹' V) := by
        ext p
        by_cases hp : p ∈ fiber α <;> by_cases hr : (Sum.inr () : Space ⊕ Unit) ∈ V <;>
          simp [hp, hr]
      rw [h1]
      apply IsOpen.union
      · split_ifs
        · exact (isClopen_fiber α).isOpen
        · exact isOpen_empty
      · exact (isClopen_fiber α).compl.isOpen.inter (hV.preimage continuous_inl)⟩
  have hf'B : f' ∈ ⋂₀ F := by
    intro s hs
    have hsFin : s ∈ hFfin.toFinset := hFfin.mem_toFinset.mpr hs
    have hle : (hpick_β s hs).choose ≤ α :=
      Finset.le_sup (f := fun t : {x // x ∈ hFfin.toFinset} ↦
        (hpick_β t.val (hFfin.mem_toFinset.mp t.property)).choose)
        (Finset.mem_attach _ ⟨s, hsFin⟩)
    refine (hpick_β s hs).choose_spec f' fun p hp ↦ ?_
    have hpα : p ∈ slab α := slab_mono hle hp
    have hpNotFib : p ∉ fiber α := Set.disjoint_left.mp (disjoint_slab_fiber α) hpα
    simp only [ContinuousMap.coe_mk, hpNotFib, ↓reduceIte, f', f₀]
  have hcomp_eq : g₀.comp f' = c₀ := hBsub hf'B
  have hval := DFunLike.congr_fun hcomp_eq (fiberBasePt α)
  simp only [ContinuousMap.comp_apply, ContinuousMap.coe_mk, mem_fiber_fiberBasePt α, ↓reduceIte,
      Sum.elim_inr, ContinuousMap.const_apply, Bool.false_eq_true, g₀, f', c₀] at hval

end TopologyByExample.OpenProblems.Solutions.ZTopologyCounterexample

end
end _Consolidated_001

-- Source: TbeOp1835/Construction.lean
section _Consolidated_002

/-!
# A compatible metric with a non-Baire Wijsman hyperspace

Let `(X, d₀)` be a metric space which is not Baire. We build a metric `d` on `X` inducing the same
topology whose Wijsman hyperspace is not Baire (`exists_bad_metric`).

Some nonempty open set `M ⊆ B(c, 1/2)` is covered by closed sets `H n` with empty interior. It has
a second point `v`; for small `ρ` the balls `B(c, ρ)` and `B(v, ρ)` lie in `M` and are far apart.
The closure of `B(v, ρ)` is not compact, so it contains an injective sequence `q j` with no
accumulation point. Around `q j` we take a ball of radius `r j ≤ 2⁻ʲ` containing no other `q i`
and missing `B(c, ρ)`; these balls form a locally finite family. Put
`F n = (H n ∩ closedBall c (1/2)) \ ⋃ j, B(q j, r j)`, which covers `B(c, ρ)`. For each `j`, with
`n = (Nat.unpair j).1`, let `τ j` be the function equal to `1` at `q j` and to
`-min(1/4, d₀(·, F n))` off the ball `B(q j, r j)`. The new metric is
`d(x, y) = max (d₀(x, y)) (sup j, |τ j x - τ j y|)`, the metric pulled back along the embedding
`x ↦ (x, (τ j x)ⱼ)` into `X × (ℕ →ᵇ ℝ)`. The points `p n k = q (Nat.pair n k)` then satisfy the
hypotheses of `not_baireSpace_wijsman`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric Topology Filter BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1835

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2

variable {X : Type*}

/-- A metric space which is not Baire carries a compatible metric whose Wijsman hyperspace is not
Baire. -/
theorem exists_bad_metric [m₀ : MetricSpace X] (hX : ¬ BaireSpace X) :
    ∃ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace =
        m₀.toUniformSpace.toTopologicalSpace ∧
      ¬ @BaireSpace (@VietorisHyperspace X m.toUniformSpace.toTopologicalSpace)
        (@wijsmanTopology X m) := by
  obtain ⟨M₀, hM₀o, ⟨c, hc⟩, H, hHc, hH, hM₀H⟩ := exists_meagre_open hX
  set M := M₀ ∩ ball c (1 / 2) with hMdef
  have hMo : IsOpen M := hM₀o.inter isOpen_ball
  have hcM : c ∈ M := ⟨hc, mem_ball_self (by norm_num)⟩
  have hMH : M ⊆ ⋃ n, H n := inter_subset_left.trans hM₀H
  obtain ⟨v, hvM, hvc⟩ := exists_ne_of_meagre hMo hH hMH hcM
  obtain ⟨ρ₁, hρ₁, hρ₁M⟩ := Metric.isOpen_iff.1 hMo c hcM
  obtain ⟨ρ₂, hρ₂, hρ₂M⟩ := Metric.isOpen_iff.1 hMo v hvM
  have hcv : 0 < dist c v := dist_pos.2 hvc.symm
  set ρ := min (min ρ₁ ρ₂) (dist c v / 3) with hρdef
  have hρ : 0 < ρ := lt_min (lt_min hρ₁ hρ₂) (by positivity)
  have hρc : ball c ρ ⊆ M :=
    (ball_subset_ball ((min_le_left _ _).trans (min_le_left _ _))).trans hρ₁M
  have hρv : ball v ρ ⊆ M :=
    (ball_subset_ball ((min_le_left _ _).trans (min_le_right _ _))).trans hρ₂M
  have hρ3 : 3 * ρ ≤ dist c v := by
    have := min_le_right (min ρ₁ ρ₂) (dist c v / 3)
    linarith
  have hK := not_isCompact_closure isOpen_ball ⟨v, mem_ball_self hρ⟩ hHc hH (hρv.trans hMH)
  obtain ⟨q, hqinj, hqK, hqloc⟩ := exists_discrete_seq isClosed_closure hK
  have hqv : ∀ j, dist (q j) v ≤ ρ := fun j => closure_ball_subset_closedBall (hqK j)
  have hqc : ∀ j, dist (q j) c ≤ 1 / 2 := fun j => by
    have : closure (ball v ρ) ⊆ closedBall c (1 / 2) :=
      (closure_mono (hρv.trans inter_subset_right)).trans closure_ball_subset_closedBall
    exact this (hqK j)
  -- radii: small, below `ρ`, and isolating `q j` from the other terms
  have hrad : ∀ j, ∃ r > 0, r ≤ (1 / 2) ^ j ∧ r ≤ ρ ∧ ∀ i, i ≠ j → r ≤ dist (q i) (q j) := by
    intro j
    obtain ⟨ε, hε, hεq⟩ := exists_isolating_radius hqinj hqloc j
    refine ⟨min (min ε ((1 / 2) ^ j)) ρ, lt_min (lt_min hε (by positivity)) hρ,
      (min_le_left _ _).trans (min_le_right _ _), min_le_right _ _, fun i hij => ?_⟩
    by_contra hlt
    push Not at hlt
    exact hij (hεq i (mem_ball.2 (hlt.trans_le ((min_le_left _ _).trans (min_le_left _ _)))))
  choose r hr hrpow hrρ hrsep using hrad
  -- the balls `B(q j, r j)` form a locally finite family
  have hLF : ∀ x, ∃ δ > 0, {j | (ball x δ ∩ ball (q j) (r j)).Nonempty}.Finite := by
    intro x
    obtain ⟨δ₀, hδ₀, hfin⟩ := hqloc x
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (half_pos hδ₀) (by norm_num : (1 / 2 : ℝ) < 1)
    refine ⟨δ₀ / 2, half_pos hδ₀, (hfin.union (finite_lt_nat N)).subset ?_⟩
    rintro j ⟨y, hy1, hy2⟩
    by_cases hjN : j < N
    · exact Or.inr hjN
    · left
      change dist (q j) x < δ₀
      have : r j ≤ (1 / 2) ^ N :=
        (hrpow j).trans (pow_le_pow_of_le_one (by norm_num) (by norm_num) (not_lt.1 hjN))
      have := dist_triangle (q j) y x
      rw [mem_ball] at hy1 hy2
      rw [dist_comm] at hy2
      linarith
  set Bs : Set X := ⋃ j, ball (q j) (r j) with hBs
  set F : ℕ → Set X := fun n => (H n ∩ closedBall c (1 / 2)) \ Bs with hFdef
  have hFc : ∀ n, IsClosed (F n) := fun n =>
    ((hHc n).inter isClosed_closedBall).sdiff (isOpen_iUnion fun _ => isOpen_ball)
  have hFH : ∀ n, F n ⊆ H n := fun n => sdiff_subset.trans inter_subset_left
  -- the coordinate functions
  set τ : ℕ → X → ℝ := fun j => bump (q j) (r j) (cap (F (Nat.unpair j).1)) with hτdef
  have hτmem : ∀ j x, - (1 / 4) ≤ τ j x ∧ τ j x ≤ 1 := fun j x =>
    bump_mem _ (hr j) (cap_nonneg _ _) (cap_le _ _)
  have hτoff : ∀ j x, r j ≤ dist x (q j) → τ j x = - cap (F (Nat.unpair j).1) x :=
    fun j x h => bump_eq_of_le (hr j) (cap_le _ _) h
  have hτself : ∀ j, τ j (q j) = 1 := fun j => bump_self _ _ (cap_nonneg _ _)
  have hτc : ∀ j, Continuous (τ j) := fun j => continuous_bump _ _ (continuous_cap _)
  let T : X → (ℕ →ᵇ ℝ) := fun x => mkOfDiscrete (fun j => τ j x) (5 / 4) (fun i j => by
    rw [Real.dist_eq, abs_le]
    have := hτmem i x
    have := hτmem j x
    constructor <;> linarith)
  have hTapp : ∀ x j, T x j = τ j x := fun _ _ => rfl
  have hT : Continuous T := by
    rw [Metric.continuous_iff']
    intro x ε hε
    obtain ⟨δ, hδ, hfin⟩ := hLF x
    have h1 : ∀ᶠ y in 𝓝 x, ∀ j ∈ {j | (ball x δ ∩ ball (q j) (r j)).Nonempty},
        dist (τ j y) (τ j x) < ε / 2 :=
      (eventually_all_finite hfin).2 fun j _ =>
        (Metric.continuous_iff'.1 (hτc j)) x (ε / 2) (by positivity)
    have h2 : ∀ᶠ y in 𝓝 x, y ∈ ball x (min δ (ε / 2)) := ball_mem_nhds x (by positivity)
    filter_upwards [h1, h2] with y hy1 hy2
    rw [mem_ball] at hy2
    refine lt_of_le_of_lt ((dist_le (by positivity)).2 fun j => ?_) (half_lt_self hε)
    rw [hTapp, hTapp]
    by_cases hj : (ball x δ ∩ ball (q j) (r j)).Nonempty
    · exact (hy1 j hj).le
    · have hy : r j ≤ dist y (q j) := not_lt.1 fun h =>
        hj ⟨y, mem_ball.2 (hy2.trans_le (min_le_left _ _)), mem_ball.2 h⟩
      have hx : r j ≤ dist x (q j) := not_lt.1 fun h => hj ⟨x, mem_ball_self hδ, mem_ball.2 h⟩
      rw [hτoff j y hy, hτoff j x hx, dist_neg_neg]
      exact (dist_cap_le _ y x).trans (hy2.trans_le (min_le_right _ _)).le
  let Φ : X → X × (ℕ →ᵇ ℝ) := fun x => (x, T x)
  have hΦ : IsEmbedding Φ := isEmbedding_graph hT
  -- the new metric; not introduced with `let`, which would make it a local instance
  refine ⟨hΦ.comapMetricSpace Φ, rfl, @not_baireSpace_wijsman X (hΦ.comapMetricSpace Φ) c ρ hρ F
    ?_ ?_ (fun n k => q (Nat.pair n k)) ?_ ?_⟩
  · -- the ball `B(c, ρ)` is covered by the sets `F n`
    intro y hy
    change max (dist y c) (dist (T y) (T c)) < ρ at hy
    have hy' : dist y c < ρ := (le_max_left _ _).trans_lt hy
    have hyM := hρc (mem_ball.2 hy')
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hMH hyM)
    refine ⟨n, ⟨hn, mem_closedBall.2 (mem_ball.1 hyM.2).le⟩, ?_⟩
    simp only [hBs, mem_iUnion, not_exists]
    intro j hj
    rw [mem_ball] at hj
    have := dist_triangle c y (q j)
    have := dist_triangle c (q j) v
    have := hqv j
    have := hrρ j
    rw [dist_comm] at hy'
    linarith
  · -- each `F n` has dense complement
    intro n y ε hε
    by_contra hcon
    push Not at hcon
    have hev : ∀ᶠ e in 𝓝 y, dist (Φ e) (Φ y) < ε :=
      (Metric.continuous_iff'.1 hΦ.continuous) y ε hε
    have hmem : F n ∈ 𝓝 y := hev.mono fun e he => by
      by_contra hne
      have h := hcon e hne
      change ε ≤ dist (Φ y) (Φ e) at h
      rw [dist_comm] at h
      linarith
    have := interior_mono (hFH n) (mem_interior_iff_mem_nhds.2 hmem)
    rw [hH n] at this
    exact this
  · -- the points `p n k` are within `1` of `F n`
    intro n k z hz
    change max (dist (q (Nat.pair n k)) z) (dist (T (q (Nat.pair n k))) (T z)) ≤ 1
    have hzB : ∀ j, r j ≤ dist z (q j) := fun j =>
      not_lt.1 fun h => hz.2 (mem_iUnion.2 ⟨j, mem_ball.2 h⟩)
    refine max_le ?_ ((dist_le zero_le_one).2 fun j => ?_)
    · have := dist_triangle (q (Nat.pair n k)) c z
      have := hqc (Nat.pair n k)
      have := mem_closedBall.1 hz.1.2
      rw [dist_comm z c] at this
      linarith
    · rw [hTapp, hTapp, hτoff j z (hzB j)]
      by_cases hj : j = Nat.pair n k
      · subst hj
        rw [hτself]
        simp only [Nat.unpair_pair]
        rw [cap_eq_zero hz]
        norm_num [Real.dist_eq]
      · rw [hτoff j _ (hrsep j _ (Ne.symm hj)), Real.dist_eq, abs_le]
        have := cap_nonneg (F (Nat.unpair j).1) (q (Nat.pair n k))
        have := cap_le (F (Nat.unpair j).1) (q (Nat.pair n k))
        have := cap_nonneg (F (Nat.unpair j).1) z
        have := cap_le (F (Nat.unpair j).1) z
        constructor <;> linarith
  · -- every finite set missing `F n` is farther than `1` from some `p n k`
    intro n E hE hEF
    have hJ : (⋃ e ∈ E, {j | e ∈ ball (q j) (r j)}).Finite := hE.biUnion fun e _ => by
      obtain ⟨δ, hδ, hfin⟩ := hLF e
      exact hfin.subset fun j hj => ⟨e, mem_ball_self hδ, hj⟩
    obtain ⟨k, hk⟩ :=
      (hJ.preimage (f := Nat.pair n) fun a _ b _ h => (Nat.pair_eq_pair.1 h).2).exists_notMem
    refine ⟨k, fun e he => ?_⟩
    have hout : r (Nat.pair n k) ≤ dist e (q (Nat.pair n k)) :=
      not_lt.1 fun h => hk (mem_iUnion₂.2 ⟨e, he, mem_ball.2 h⟩)
    have hpos := cap_pos (hFc n) (hEF e he)
    change 1 < max (dist (q (Nat.pair n k)) e) (dist (T (q (Nat.pair n k))) (T e))
    refine lt_of_lt_of_le ?_ ((dist_coe_le_dist (Nat.pair n k)).trans (le_max_right _ _))
    rw [hTapp, hTapp, hτself, hτoff _ _ hout, Real.dist_eq]
    simp only [Nat.unpair_pair]
    rw [abs_of_pos] <;> linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1835

end
end _Consolidated_002

-- Source: TbeOp4123/Patterns.lean
section _Consolidated_003

/-!
# Finite open tests in a Wijsman π-base

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4123

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2 TbeOp2247 Metric

variable {X : Type} [MetricSpace X]

/-- The Wijsman topology on the hyperspace, used locally in this file. -/
local instance instWijsmanPatterns : TopologicalSpace (VietorisHyperspace X) :=
  wijsmanTopology X

/-- A π-base consists of nonempty opens and refines every nonempty open. -/
@[expose] def PiBase {Z : Type} [TopologicalSpace Z] (G : Set (Set Z)) : Prop :=
  (∀ P ∈ G, IsOpen P ∧ P.Nonempty) ∧
    ∀ U : Set Z, IsOpen U → U.Nonempty → ∃ P ∈ G, P ⊆ U

/-- A finite set obtained by selecting one point at each index. -/
@[expose] def finiteTuple {J : Type} [Finite J] [Nonempty J] (f : J → X) : VietorisHyperspace X :=
  ⟨range f, (finite_range _).isClosed, range_nonempty _⟩

private theorem continuous_tuple {J : Type} [Finite J] [Nonempty J] :
    Continuous (finiteTuple (X := X) (J := J)) := by
  classical
  let := Fintype.ofFinite J
  apply continuous_induced_rng.mpr
  apply continuous_pi
  intro y
  have h := Continuous.finset_inf'_apply (s := (Finset.univ : Finset J)) Finset.univ_nonempty
    (f := fun i (p : J → X) ↦ dist y (p i)) (fun i _ ↦ continuous_const.dist (continuous_apply i))
  apply h.congr
  intro p
  change Finset.univ.inf' _ (fun i ↦ dist y (p i)) = sInf (dist y '' range p)
  rw [((isGLB_infDist (range_nonempty p)).csInf_eq ((range_nonempty p).image _))]
  apply le_antisymm
  · apply (le_infDist (range_nonempty p)).mpr
    rintro _ ⟨i, rfl⟩
    exact Finset.inf'_le _ (Finset.mem_univ i)
  · exact Finset.le_inf' _ _ fun i _ ↦ infDist_le_dist_of_mem (mem_range_self i)

/-- Finite open tests from a prescribed π-base. -/
structure Pattern (X : Type) [MetricSpace X] (G : Set (Set X)) where
  /-- The prescribed tests. -/
  parts : Finset (Set X)
  /-- At least one test is imposed. -/
  inhabited : parts.Nonempty
  /-- Each test is from the prescribed family. -/
  fromBase : ∀ P ∈ parts, P ∈ G
  /-- The corresponding hyperspace open set. -/
  target : Set (VietorisHyperspace X)
  /-- It is open and nonempty. -/
  proper : IsOpen[wijsmanTopology X] target ∧ target.Nonempty
  /-- Each member must meet all tests. -/
  hits : ∀ F ∈ target, ∀ P ∈ parts, (F.val ∩ P).Nonempty
  /-- Arbitrary choices of points in the parts are permitted if every test is hit. -/
  free : ∀ F : VietorisHyperspace X, (∀ x ∈ F.val, ∃ P ∈ parts, x ∈ P) →
    (∀ P ∈ parts, (F.val ∩ P).Nonempty) → F ∈ target

/-- Every nonempty Wijsman open contains an independent pattern from any π-base. -/
theorem pattern_inside {G : Set (Set X)} (hG : PiBase G) {U : Set (VietorisHyperspace X)}
    (ho : IsOpen U) (hne : U.Nonempty) : ∃ p : Pattern X G, p.target ⊆ U := by
  classical
  obtain ⟨A, ha⟩ := hne
  let w := (window_exists ho ha).some
  let J := ↥w.needs
  choose y hy hyo using fun i : J ↦ (w.tests i i.property).2
  choose P hP hsub using fun i : J ↦ hG.2 (i.val ∩ w.room)
    ((w.tests i i.property).1.inter w.room_nhds.1) ⟨y i, hyo i, w.room_nhds.2 (hy i)⟩
  let B := Finset.univ.image P
  let W := w.lower ∩ ⋂ i : J, {F : VietorisHyperspace X | (F.val ∩ P i).Nonempty}
  have hmem (i : J) : P i ∈ B := Finset.mem_image_of_mem _ (Finset.mem_univ i)
  have free (F : VietorisHyperspace X) (hb : ∀ x ∈ F.val, ∃ S ∈ B, x ∈ S)
      (ht : ∀ S ∈ B, (F.val ∩ S).Nonempty) : F ∈ W := by
    refine ⟨w.free F ?_, mem_iInter.mpr fun i ↦ ht _ (hmem i)⟩
    intro x hx
    obtain ⟨S, hS, hxs⟩ := hb x hx
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hS
    exact (hsub i hxs).2
  let : Nonempty J := w.inhabited.to_subtype
  choose z hz using fun i : J ↦ (hG.1 _ (hP i)).2
  refine ⟨⟨B, Finset.univ_nonempty.image _, ?_, W, ⟨?_, ?_⟩, ?_, free⟩, ?_⟩
  · intro S hS
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hS
    exact hP i
  · exact w.neighborhood.1.inter (isOpen_iInter_of_finite fun i ↦ open_hits (hG.1 _ (hP i)).1)
  · refine ⟨finiteTuple z, free _ ?_ ?_⟩
    · rintro _ ⟨i, rfl⟩
      exact ⟨_, hmem i, hz i⟩
    · intro S hS
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hS
      exact ⟨z i, mem_range_self i, hz i⟩
  · intro F hF S hS
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hS
    exact mem_iInter.mp hF.2 i
  · intro F hF
    apply w.capture F (w.inside F hF.1)
    intro S hS
    let i : J := ⟨S, hS⟩
    obtain ⟨z, hz, hzi⟩ := mem_iInter.mp hF.2 i
    exact ⟨z, hz, (hsub i hzi).1⟩

/-- Forcing a hit throughout the closure of a pattern encloses a whole closed test. -/
theorem force_closure {G : Set (Set X)} (p : Pattern X G) (S : Set X)
    (h : ∀ F ∈ closure p.target, (F.val ∩ S).Nonempty) :
    ∃ P ∈ p.parts, closure P ⊆ S := by
  classical
  by_contra! hn
  let J := ↥p.parts
  let : Nonempty J := p.inhabited.to_subtype
  choose z hz hzS using fun i : J ↦ not_subset.mp (hn i.val i.property)
  let T : Set (J → X) := Set.pi univ fun i ↦ i.val
  have hcl : z ∈ closure T := mem_closure_pi.mpr fun i _ ↦ hz i
  have hsub : finiteTuple '' T ⊆ p.target := by
    rintro _ ⟨v, hv, rfl⟩
    refine p.free _ ?_ ?_
    · rintro _ ⟨i, rfl⟩
      exact ⟨i, i.property, hv i trivial⟩
    · intro P hP
      let i : J := ⟨P, hP⟩
      exact ⟨v i, mem_range_self i, hv i trivial⟩
  have hF := (closure_mono hsub) (image_closure_subset_closure_image continuous_tuple ⟨z, hcl, rfl⟩)
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := h (finiteTuple z) hF
  exact hzS i hi

end

end TopologyByExample.OpenProblems.Solutions.TbeOp4123

end
end _Consolidated_003

-- Source: TbeOp2248/ChoquetComplete.lean
section _Consolidated_004

/-!
# Complete metrizability from a strong Choquet strategy

The locally finite covers obtained from the strategy extend to the metric completion. On a
G-delta neighborhood of the original space the active nodes at every level form a nonempty
finite set. Kőnig's lemma supplies a coherent play; its common point is the given point of
the completion.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public noncomputable section

open Set Metric Filter Topology TopologicalSpace Function UniformSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

private def lifted {X Y : Type} [TopologicalSpace Y] (e : X → Y) (U : Set X) : Set Y :=
  (closure (e '' Uᶜ))ᶜ

private theorem open_lifted {X Y : Type} [TopologicalSpace Y] (e : X → Y) (U : Set X) :
    IsOpen (lifted e U) := isClosed_closure.isOpen_compl

private theorem lifted_mono {X Y : Type} [TopologicalSpace Y] {e : X → Y} {U V : Set X}
    (hu : U ⊆ V) : lifted e U ⊆ lifted e V :=
  compl_subset_compl.mpr (closure_mono (image_mono (compl_subset_compl.mpr hu)))

private theorem trace_lifted {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {e : X → Y} (he : IsEmbedding e) {U : Set X} (ho : IsOpen U) :
    e ⁻¹' lifted e U = U := by
  rw [lifted, preimage_compl, ← he.closure_eq_preimage_closure_image, ho.isClosed_compl.closure_eq,
    compl_compl]

private def regularPart {I Y : Type} [TopologicalSpace Y] (V : I → Set Y) : Set Y :=
  {y | ∃ W, IsOpen W ∧ y ∈ W ∧ {i | (V i ∩ W).Nonempty}.Finite}

private theorem open_regularPart {I Y : Type} [TopologicalSpace Y] (V : I → Set Y) :
    IsOpen (regularPart V) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro y ⟨W, hW, hy, hfin⟩
  exact ⟨W, fun z hz => ⟨W, hW, hz, hfin⟩, hW, hy⟩

private theorem regularPart_finite {I Y : Type} [TopologicalSpace Y] {V : I → Set Y} {y : Y}
    (h : y ∈ regularPart V) : {i | y ∈ V i}.Finite := by
  obtain ⟨W, _, hy, hfin⟩ := h
  exact hfin.subset fun i hi => ⟨y, hi, hy⟩

private theorem mem_regularPart {I X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {e : X → Y} (he : IsEmbedding e) (hd : DenseRange e)
    (U : I → Set X) (ho : ∀ i, IsOpen (U i)) (hf : LocallyFinite U) (x : X) :
    e x ∈ regularPart (fun i => lifted e (U i)) := by
  obtain ⟨D, hx, hfin⟩ := hf x
  obtain ⟨H, hHD, hH, hxH⟩ := mem_nhds_iff.mp hx
  have tr (z : X) {V : Set X} (hv : IsOpen V) : e z ∈ lifted e V ↔ z ∈ V :=
    Set.ext_iff.mp (trace_lifted he hv) z
  refine ⟨lifted e H, open_lifted .., (tr _ hH).mpr hxH, hfin.subset ?_⟩
  intro i hi
  obtain ⟨z, hz₁, hz₂⟩ := hd.exists_mem_open ((open_lifted ..).inter (open_lifted ..)) hi
  exact ⟨z, (tr _ (ho _)).mp hz₁, hHD ((tr _ hH).mp hz₂)⟩

private theorem mem_lifted_closure {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {e : X → Y} (he : IsEmbedding e) (hd : DenseRange e) {U : Set X} (hU : IsOpen U)
    {y : Y} (hy : y ∈ lifted e U) : y ∈ closure (e '' U) := by
  apply _root_.mem_closure_iff.mpr
  intro W hW hyW
  obtain ⟨z, hz₁, hz₂⟩ := hd.exists_mem_open (hW.inter (open_lifted e U)) ⟨y, hyW, hy⟩
  exact ⟨e z, hz₁, z, (Set.ext_iff.mp (trace_lifted he hU) z).mp hz₂, rfl⟩

private theorem finite_branch {A : ℕ → Type} [∀ n, Finite (A n)] [∀ n, Nonempty (A n)]
    (p : ∀ n, A (n + 1) → A n) : ∃ a : ∀ n, A n, ∀ n, p n (a (n + 1)) = a n := by
  let proj {i j : ℕ} (h : i ≤ j) (a : A j) := Nat.decreasingInduction
    (motive := fun n _ => A n) (fun n _ => p n) a h
  obtain ⟨a, ha⟩ := exists_seq_forall_proj_of_forall_finite (α := A) (fun h x => proj h x)
    (fun a => by simp [proj]) (fun {_ _ _} hij hjk a =>
      (Nat.decreasingInduction_trans (motive := fun n _ => A n) hij hjk (fun n _ => p n) a).symm)
    (fun _ _ => toFinite _)
  exact ⟨a, fun n => by simpa [proj] using ha (Nat.le_succ n)⟩

private theorem range_gdelta {X : Type} [MetricSpace X] (h : QagtPartQ2.IsStronglyChoquet X) :
    IsGδ (range ((↑) : X → Completion X)) := by
  let e : X → Completion X := (↑)
  have he : IsEmbedding e := Completion.coe_isometry.isEmbedding
  have hd : DenseRange e := Completion.denseRange_coe
  obtain ⟨U, p, ho, hc, hf, hs, hwin⟩ := exists_choquet_covers h
  let V (n : ℕ) (i : X) := lifted e (U n i)
  let G (n : ℕ) := regularPart (V n) ∩ ⋃ i, V n i
  have eq : range e = ⋂ n, G n := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      apply mem_iInter.mpr
      intro n
      obtain ⟨i, hi⟩ := hc n x
      exact ⟨mem_regularPart he hd (U n) (ho n) (hf n) x, mem_iUnion.mpr
        ⟨i, (Set.ext_iff.mp (trace_lifted he (ho n i)) x).mpr hi⟩⟩
    · intro hy
      have hn (n : ℕ) : y ∈ G n := mem_iInter.mp hy n
      let I (n : ℕ) := {i : X // y ∈ V n i}
      have (n : ℕ) : Finite (I n) := (regularPart_finite (hn n).1).to_subtype
      have (n : ℕ) : Nonempty (I n) := nonempty_subtype.mpr (mem_iUnion.mp (hn n).2)
      let par (n : ℕ) (a : I (n + 1)) : I n := ⟨p n a.val, lifted_mono (hs n _) a.prop⟩
      obtain ⟨a, ha⟩ := finite_branch par
      obtain ⟨z, hz⟩ := hwin (fun n => (a n).val) (fun n => congrArg Subtype.val (ha n))
      refine ⟨z, ?_⟩
      change (z : Completion X) = y
      by_contra hne
      have hpos := dist_pos.mpr (Ne.symm hne)
      obtain ⟨n, hn'⟩ := exists_nat_one_div_lt (half_pos hpos)
      have hyc := mem_lifted_closure he hd (ho n (a n).val) (a n).prop
      have hsub : e '' U n (a n).val ⊆ closedBall (e z) (2 / ((n : ℝ) + 1)) := by
        rintro _ ⟨w, hw, rfl⟩
        exact (Completion.dist_eq w z).trans_le (hz n w hw)
      have hle := closure_minimal hsub isClosed_closedBall hyc
      change dist y (z : Completion X) ≤ 2 / ((n : ℝ) + 1) at hle
      have h2 : 2 / ((n : ℝ) + 1) = 2 * (1 / ((n : ℝ) + 1)) := by ring
      rw [h2] at hle
      linarith
  rw [show range ((↑) : X → Completion X) = ⋂ n, G n from eq]
  exact IsGδ.iInter_of_isOpen fun n =>
    (open_regularPart _).inter (isOpen_iUnion fun _ => open_lifted ..)

/-- A metrizable strong Choquet space admits a compatible complete metric. -/
theorem complete_of_stronglyChoquet {X : Type} [TopologicalSpace X] [MetrizableSpace X]
    (h : QagtPartQ2.IsStronglyChoquet X) : IsCompletelyMetrizableSpace X := by
  let := TopologicalSpace.metrizableSpaceMetric X
  have := (range_gdelta h).isCompletelyMetrizableSpace
  exact (Completion.coe_isometry (α := X)).isEmbedding.toHomeomorph.isClosedEmbedding
    |>.IsCompletelyMetrizableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp2248

end
end _Consolidated_004

-- Source: TbeOp2252.lean
section _Consolidated_005

/-!
# TBE-OP-2252: a nearly metacompact countably compact Hausdorff space that is not compact

We disprove `QagtPartQ2.TartirNearlyMetacompactCountablyCompactIsCompact`. Let `J = 2^ℝ` and
`K = 2^J × J`, a compact Hausdorff space, and let `A ⊆ K` be the set of points whose first
coordinate is constantly `1` and whose second coordinate has countable support. Refine the
topology of `K` by declaring `A` closed (`Adjoined`). The refinement is Hausdorff; it is
countably compact because `A` is countably compact and every open cover covers `K \ A` by
finitely many members; it is not compact because `A` is not closed in `K`. The points whose first
coordinate has finite support form a dense set on which the refinement obtained by cutting each
member through the coordinate indexed by a point of `A` is point-finite.

The space is Hausdorff but not regular, which the question as stated allows; for regular spaces
the answer is yes by an elementary argument (a refinement point-finite on a dense set has a finite
subfamily covering that dense set). The construction was proposed by OpenAI's Codex; no published
source recording this answer was found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2252

private abbrev Cube (I : Type) := I → Fin 2
private abbrev J := Cube ℝ
private abbrev K := Cube J × J
private abbrev ones (I : Type) : Cube I := fun _ => 1
private abbrev supp {I : Type} (v : Cube I) : Set I := {i | v i ≠ 0}
private abbrev A : Set K := {x | x.1 = ones J ∧ (supp x.2).Countable}
private abbrev X := Adjoined A
private abbrev D : Set X := {x | (supp x.val.1).Finite}

private theorem dense_finite_support (I : Type) : Dense {v : Cube I | (supp v).Finite} := by
  classical
  refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ => ?_
  obtain ⟨_, ⟨V, F, _, rfl⟩, hxF, hFU⟩ :=
    (isTopologicalBasis_pi fun _ : I => isTopologicalBasis_opens).exists_subset_of_mem_open hx hU
  let y : Cube I := fun i => if i ∈ F then x i else 0
  refine ⟨y, hFU (fun i hi => ?_), F.finite_toSet.subset fun i hi => ?_⟩
  · change i ∈ F at hi
    simpa [y, hi] using hxF i hi
  · by_contra h
    change i ∉ F at h
    exact hi (ite_eq_right h)

private theorem countablyCompact_A : IsCountablyCompact A := by
  refine IsCountablyCompact.of_seq_clusterPt fun u hu => ?_
  let B := ⋃ n ∈ {n | u n ∈ A}, supp (u n).2
  have hB : B.Countable := (to_countable _).biUnion fun n hn => hn.2
  let C : Set J := ⋂ i ∈ Bᶜ, (Function.eval i) ⁻¹' {0}
  have hC : IsClosed C :=
    isClosed_iInter fun i => isClosed_iInter fun _ =>
      isClosed_singleton.preimage (continuous_apply i)
  have hcompact : IsCompact ({ones J} ×ˢ C) := isCompact_singleton.prod hC.isCompact
  have hsub : {ones J} ×ˢ C ⊆ A := by
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    refine ⟨ha, hB.mono fun i hi => ?_⟩
    by_contra hiB
    exact hi (mem_iInter₂.mp hb i hiB)
  obtain ⟨p, hp, hpu⟩ := hcompact.isCountablyCompact.seq_clusterPt u (hu.mono fun n hn => by
    refine ⟨hn.1, mem_iInter₂.mpr fun i hi => ?_⟩
    change (u n).2 i = 0
    by_contra h
    exact hi (mem_iUnion₂.mpr ⟨n, hn, h⟩))
  exact ⟨p, hsub hp, hpu⟩

private theorem not_closed_A : ¬IsClosed A := by
  intro h
  let f (b : J) : K := (ones J, b)
  have hf : Continuous f := continuous_const.prodMk continuous_id
  have hd : Dense (f ⁻¹' A) := (dense_finite_support ℝ).mono (by
    intro b hb
    exact ⟨rfl, Set.Finite.countable hb⟩)
  have hh : ones ℝ ∈ f ⁻¹' A := (h.preimage hf).closure_subset (hd _)
  have hu : (supp (ones ℝ)) = univ := by ext i; simp only [supp, ones, Fin.isValue, ne_eq,
      one_ne_zero, not_false_eq_true, ofPred_true, mem_univ]
  exact not_countable_univ (α := ℝ) (hu ▸ hh.2)

private theorem dense_D : Dense D := by
  apply dense_iff_inter_open.mpr
  rintro U hU ⟨x, hx⟩
  obtain ⟨V, hV, hxV, hVU⟩ := hU x hx
  obtain ⟨V₁, V₂, ho₁, _, hx₁, hx₂, hsub⟩ := isOpen_prod_iff.mp hV _ _ hxV
  obtain ⟨b, hb, hbf⟩ := dense_iff_inter_open.mp (dense_finite_support J) V₁ ho₁ ⟨_, hx₁⟩
  have hne : b ≠ ones J := by
    rintro rfl
    have hu : supp (ones J) = univ := by ext j; simp only [supp, ones, Fin.isValue, ne_eq,
        one_ne_zero, not_false_eq_true, ofPred_true, mem_univ]
    change (supp (ones J)).Finite at hbf
    exact infinite_univ (hu ▸ hbf)
  let y : X := ⟨(b, x.val.2)⟩
  exact ⟨y, hVU y (hsub ⟨hb, hx₂⟩) (.inr fun ha => hne ha.1), hbf⟩

private theorem nearlyOn : IsNearlyMetacompactOn X D := by
  classical
  refine ⟨dense_D, fun U hU hcover => ?_⟩
  have hfull : ∀ x : X, ∃ u : U, x ∈ u.val := by
    intro x
    obtain ⟨u, hu, hxu⟩ := sUnion_eq_univ_iff.mp hcover x
    exact ⟨⟨u, hu⟩, hxu⟩
  obtain ⟨s, hs⟩ := Adjoined.outside_finite_cover (fun u : U => u.val)
    (fun u => hU u u.property) hfull
  choose c hc using hfull
  let p (j : J) : X := ⟨(ones J, j)⟩
  let V (j : J) : Set X := (c (p j)).val ∩ {x | x.val.1 j = 1}
  have ho (j : J) : IsOpen (V j) := by
    have hbit : IsOpen ({1} : Set (Fin 2)) := isOpen_discrete _
    apply (hU _ (c (p j)).property).inter
    change IsOpen ((fun x : X => x.val.1 j) ⁻¹' {1})
    exact hbit.preimage ((continuous_apply j).comp (continuous_fst.comp Adjoined.continuous_val))
  let T := Subtype.val '' (s : Set U)
  refine ⟨T ∪ range V, ?_, ?_, ?_⟩
  · rintro Z (⟨u, _, rfl⟩ | ⟨j, rfl⟩)
    · exact ⟨hU _ u.property, u, u.property, Subset.rfl⟩
    · exact ⟨ho j, c (p j), (c (p j)).property, inter_subset_left⟩
  · apply sUnion_eq_univ_iff.mpr
    intro x
    by_cases hx : x.val ∈ A
    · have he : p x.val.2 = x := by cases x with | mk x => cases x; simp_all only [A,
        mem_ofPred_eq, not_and, Subtype.exists, exists_and_right, p]
      exact ⟨V x.val.2, .inr (mem_range_self _), he ▸ hc (p x.val.2), by simp [hx.1]⟩
    · obtain ⟨u, hu, hxU⟩ := hs x hx
      exact ⟨u.val, .inl ⟨u, hu, rfl⟩, hxU⟩
  · intro x hx
    apply ((s.finite_toSet.image Subtype.val).union (hx.image V)).subset
    rintro Z ⟨hZ, hxZ⟩
    rcases hZ with h | ⟨j, rfl⟩
    · exact .inl h
    · have hj : x.val.1 j = 1 := hxZ.2
      exact .inr ⟨j, by change x.val.1 j ≠ 0; rw [hj]; decide, rfl⟩

private theorem nearly : IsNearlyMetacompact X := fun U hU hcover => by
  obtain ⟨V, hV, hcov, hfin⟩ := nearlyOn.2 U hU hcover
  exact ⟨D, V, nearlyOn.1, hV, hcov, hfin⟩

/-- There is a countably compact Hausdorff space, nearly metacompact on a fixed dense set, that is
not compact. -/
theorem exists_nearlyMetacompactOn_not_compactSpace :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ CountablyCompactSpace Y ∧
      (∃ E : Set Y, IsNearlyMetacompactOn Y E) ∧ ¬ CompactSpace Y :=
  ⟨X, inferInstance, inferInstance, Adjoined.countablyCompactSpace countablyCompact_A,
    ⟨D, nearlyOn⟩, Adjoined.not_compactSpace not_closed_A⟩

/-- Tartir's compactness implication fails for a Hausdorff refinement of a product of cubes. -/
theorem disproved : ¬ TartirNearlyMetacompactCountablyCompactIsCompact := by
  intro h
  exact Adjoined.not_compactSpace not_closed_A
    (h X inferInstance (Adjoined.countablyCompactSpace countablyCompact_A) nearly)

end TopologyByExample.OpenProblems.Solutions.TbeOp2252

end
end _Consolidated_005

-- Source: TbeOp2708.lean
section _Consolidated_006

/-!
# A subspace of a `Σ`-product of first countable spaces without a point-countable `π`-base

Problem TBE-OP-2708 (Tkachuk, Problem 58, first clause) asks whether every Tychonoff space that
embeds in a `Σ`-product of first countable spaces has a point-countable `π`-base. The answer is
no. A first countable space `X` is itself such a `Σ`-product with a single factor: the map
`X → (Unit → X)` is a homeomorphism, and every point has countable (indeed at most one-point)
support. The Juhász–Soukup–Szentmiklóssy space `JSSSpace` is first countable
and Tychonoff, and has no point-countable `π`-base.

## References and sources

* I. Juhász, L. Soukup and Z. Szentmiklóssy, "First countable spaces without point-countable
  π-bases", *Fundamenta Mathematicae* 196 (2007), 139–149, Theorem 2 (read, in the arXiv
  preprint math/0703728): a first countable, zero-dimensional Hausdorff space whose π-bases all
  have order at least `ℵ_ω`. The space is theirs; the proof that it has no point-countable
  π-base reorganizes their counting into a direct argument.
* V. V. Tkachuk, "Sixteen years of `C_p`-theory", *Questions and Answers in General Topology*
  35 (2017), Problem 58, p. 32 (read), whose first clause asks whether every space embedding in
  a `Σ`-product of first countable spaces has a point-countable π-base; a first countable space
  is itself such a `Σ`-product with one factor.

This answers the first clause of Problem 58 as printed, via the one-factor embedding, using
the example of Juhász, Soukup and Szentmiklóssy. The question for topological groups (the
second clause, which covers spaces `C_p(X)` and other function spaces) is not addressed.

The observation that a single factor suffices was made by an AI model (OpenAI's Codex, GPT-6.2
Astra) asked for help on this problem, and checked by the agents and by Lean. Not claimed as
new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2708

open TopologyByExample.OpenProblems.QagtPartQ2

/-- A first countable space embeds in a `Σ`-product of first countable spaces with one
factor. -/
theorem embedsInSigmaProdFirstCountable_of_firstCountable (X : Type) [TopologicalSpace X]
    [FirstCountableTopology X] [Nonempty X] : EmbedsInSigmaProdFirstCountable X :=
  ⟨Unit, fun _ => X, fun _ => inferInstance, fun _ => Classical.arbitrary X,
    (Homeomorph.funUnique Unit X).symm, fun _ => inferInstance,
    (Homeomorph.funUnique Unit X).symm.isEmbedding, fun _ => Set.to_countable _⟩

/-- The Juhász–Soukup–Szentmiklóssy space has no point-countable `π`-base. -/
theorem not_hasPointCountablePiBase_jssSpace : ¬ HasPointCountablePiBase JSSSpace :=
  JSSSpace.not_hasPointCountablePiBase

/-- Tkachuk's question has a negative answer: the Juhász–Soukup–Szentmiklóssy space is a
Tychonoff space embedding in a `Σ`-product of first countable spaces without a point-countable
`π`-base. -/
theorem disproved :
    ¬ OpenProblems.QagtPartQ2.TkachukSubspaceSigmaProdFirstCountablePointCountablePiBase :=
  fun h => not_hasPointCountablePiBase_jssSpace
    (h JSSSpace inferInstance (embedsInSigmaProdFirstCountable_of_firstCountable JSSSpace))

end TopologyByExample.OpenProblems.Solutions.TbeOp2708

end
end _Consolidated_006

-- Source: TbeOp2294.lean
section _Consolidated_007

/-!
# The Sokolov property of the ω-modification of a scattered compactum

Tkachuk's Problem 52 requires one map preserving closed sets in all finite powers.
The construction for Problem 51 (TBE-OP-2737) provides a retraction preserving
any prescribed countable family of closed sets in the space itself. It also
bounds the range by a countable set D that respects increasing countable unions.

For each tuple in D outside a prescribed closed set, choose a product neighborhood
missing the closed set. Add the complements of its coordinate neighborhoods to the
family. After countably many rounds every tuple in the final range was considered
at a finite stage. If it lies in one of the forbidden boxes, its preimage lies in
that box too, by preservation of the complements.

Antigravity (Gemini 4 Neon) proposed using Problem 51. Codex (GPT-6) developed
the finite-power argument and wrote this file under Evgenii Pavlov's direction.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2294

open Set QagtPartQ2

private def Family {X : Type} [TopologicalSpace X] (A : Set (Set X)) : Prop :=
  A.Countable ∧ ∀ s ∈ A, IsClosed s

/-- Countably many closed sets suffice to test preservation for images in D. -/
private theorem tests {X : Type} [TopologicalSpace X]
    (F : (n : ℕ) → Set (Fin (n + 1) → X)) (hF : ∀ n, IsClosed (F n))
    (D : Set X) (hD : D.Countable) :
    ∃ A : Set (Set X), Family A ∧ ∀ f : X → X, (∀ s ∈ A, ∀ x ∈ s, f x ∈ s) →
      ∀ n, ∀ p ∈ F n, (∀ i, f (p i) ∈ D) → f ∘ p ∈ F n := by
  classical
  have box (n : ℕ) (y : Fin (n + 1) → D) :
      ∃ U : Fin (n + 1) → Set X, (∀ i, IsOpen (U i) ∧ (y i).val ∈ U i) ∧
        ((fun i ↦ (y i).val) ∉ F n → univ.pi U ⊆ (F n)ᶜ) := by
    by_cases h : (fun i ↦ (y i).val) ∈ F n
    · exact ⟨fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, trivial⟩, fun hn ↦ (hn h).elim⟩
    obtain ⟨U, ho, hs⟩ := isOpen_pi_iff'.mp (hF n).isOpen_compl _ h
    exact ⟨U, ho, fun _ ↦ hs⟩
  choose U ho hs using box
  have : Countable D := hD.to_subtype
  refine ⟨⋃ n, ⋃ y, range (fun i ↦ (U n y i)ᶜ), ⟨countable_iUnion fun _ ↦
    countable_iUnion fun _ ↦ countable_range _, ?_⟩, ?_⟩
  · intro s h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    obtain ⟨y, i, rfl⟩ := mem_iUnion.mp hn
    exact (ho n y i).1.isClosed_compl
  intro f hf n p hp hd
  let y : Fin (n + 1) → D := fun i ↦ ⟨f (p i), hd i⟩
  by_contra h
  apply hs n y h (show p ∈ univ.pi (U n y) from ?_) hp
  intro i _
  by_contra hi
  exact hf _ (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨y, i, rfl⟩⟩) _ hi (ho n y i).2

/-- Close a countable family under the tests for every finite tuple in its range bound. -/
private theorem sokolov {X : Type} [TopologicalSpace X] (ht : T35Space X)
    (D : Set (Set X) → Set X)
    (hr : ∀ A, Family A → (D A).Countable ∧
      ∃ f : X → X, Continuous f ∧ range f ⊆ D A ∧ ∀ s ∈ A, ∀ x ∈ s, f x ∈ s)
    (hm : ∀ A B, Family A → Family B → A ⊆ B → D A ⊆ D B)
    (hc : ∀ A : ℕ → Set (Set X), Monotone A → (∀ n, Family (A n)) →
      D (⋃ n, A n) = ⋃ n, D (A n)) : IsSokolovSpace X := by
  classical
  refine ⟨ht, fun F hF ↦ ?_⟩
  choose T hT htst using fun A (h : Family A) ↦ tests F hF (D A) (hr A h).1
  let step (a : {A : Set (Set X) // Family A}) : {A : Set (Set X) // Family A} :=
    ⟨a.val ∪ T a.val a.property, a.property.1.union (hT _ a.property).1,
      fun s hs ↦ hs.elim (a.property.2 s) ((hT _ a.property).2 s)⟩
  let a : ℕ → {A : Set (Set X) // Family A} :=
    Nat.rec ⟨∅, countable_empty, by simp⟩ (fun _ ↦ step)
  let A := fun n ↦ (a n).val
  have hA : ∀ n, Family (A n) := fun n ↦ (a n).property
  have mono : Monotone A := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have h : Family (⋃ n, A n) := by
    refine ⟨countable_iUnion fun n ↦ (hA n).1, fun s hs ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hs
    exact (hA n).2 s hn
  obtain ⟨hd, f, hf, hfd, hpres⟩ := hr _ h
  refine ⟨f, hf, ?_, fun n p hp ↦ ?_⟩
  · have : Countable (range f) := (hd.mono hfd).to_subtype
    refine ⟨range (fun y : range f ↦ ({y} : Set (range f))), countable_range _, ?_⟩
    intro U _ x hx
    exact ⟨{x}, ⟨x, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩
  have hout (i : Fin (n + 1)) : ∃ k, f (p i) ∈ D (A k) := by
    apply mem_iUnion.mp
    rw [← hc A mono hA]
    exact hfd (mem_range_self _)
  choose k hk using hout
  let m := Finset.univ.sup k
  refine htst (A m) (hA m) f (fun s hs ↦ hpres s ?_) n p hp ?_
  · exact mem_iUnion.mpr ⟨m + 1, Or.inr hs⟩
  · intro i
    exact hm _ _ (hA (k i)) (hA m) (mono (Finset.le_sup (f := k) (Finset.mem_univ i))) (hk i)

/-- TBE-OP-2294, Tkachuk, Sixteen years of Cₚ-theory, Problem 52. -/
public theorem proved : TkachukScatteredCompactOmegaModSokolov := by
  intro K t hK hT hS
  obtain ⟨r, D, hr, hm, hc⟩ := TbeOp2737.hasMonoSokolovData_of_isClopen
    (TbeOp2737.cbRank (univ : Set K)) univ isClopen_univ rfl
  refine @sokolov K (omegaModTopology K) TbeOp2737.t35Space_omegaMod D ?_ ?_ hc
  · intro A hA
    obtain ⟨hcont, _, _, hpres, hd, hfd⟩ := hr A hA.1 hA.2
    let : TopologicalSpace K := @omegaModTopology K t
    refine ⟨hd, r A, continuous_iff_continuousAt.mpr (fun x ↦ hcont x trivial), ?_, ?_⟩
    · rintro _ ⟨x, rfl⟩
      exact hfd x trivial
    · exact fun s hs x hx ↦ hpres s hs x ⟨hx, trivial⟩
  · exact fun A B hA hB ↦ hm A B hA.1 hB.1 hA.2 hB.2

end TopologyByExample.OpenProblems.Solutions.TbeOp2294

end _Consolidated_007

-- Source: TbeOp2848/Absorption.lean
section _Consolidated_008

/-!
# Absorbing a clopen summand

If a space is a sum of countably many copies of itself, it absorbs another copy of each of its
clopen summands. This identifies the fundamental domains of the two actions in Question 1.1.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2848

open Function Set Topology
open _root_.Homeomorph (sumAssoc sumComm)

private noncomputable def splitClopen {X : Type*} [TopologicalSpace X] {S : Set X}
    (hs : IsClopen S) : S ⊕ ↥Sᶜ ≃ₜ X := by
  classical
  exact (Equiv.Set.sumCompl S).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (hs.isOpen.isOpenMap_subtypeVal.sumElim hs.compl.isOpen.isOpenMap_subtypeVal)

private noncomputable def absorbOne (R : Type*) [TopologicalSpace R] :
    (ℕ × R) ⊕ R ≃ₜ ℕ × R :=
  let singleton : R ≃ₜ PUnit.{1} × R := (Homeomorph.punitProd R).symm
  let index : ℕ ⊕ PUnit.{1} ≃ₜ ℕ := Homeomorph.ofDiscrete Equiv.natEquivNatSumPUnit.symm
  ((Homeomorph.refl (ℕ × R)).sumCongr singleton).trans
    (Homeomorph.sumProdDistrib.symm.trans (index.prodCongr (Homeomorph.refl R)))

private noncomputable def absorb {X R C : Type*} [TopologicalSpace X] [TopologicalSpace R]
    [TopologicalSpace C] (many : X ≃ₜ ℕ × X) (split : R ⊕ C ≃ₜ X) : X ⊕ R ≃ₜ X :=
  let d := many.trans (((Homeomorph.refl ℕ).prodCongr split.symm).trans Homeomorph.prodSumDistrib)
  let a := ℕ × R
  let b := ℕ × C
  (sumComm X R).trans (((Homeomorph.refl R).sumCongr d).trans
    ((sumAssoc R a b).symm.trans
      ((((sumComm R a).trans (absorbOne R)).sumCongr (Homeomorph.refl b)).trans d.symm)))

private noncomputable def repeatCopies {X B : Type*} [TopologicalSpace X] [TopologicalSpace B]
    (tiles : ℕ × B ≃ₜ X) : X ≃ₜ ℕ × X :=
  let indices : ℕ × ℕ ≃ₜ ℕ := Homeomorph.ofDiscrete (Equiv.prodEquivOfEquivNat (Equiv.refl ℕ))
  tiles.symm.trans ((indices.symm.prodCongr (Homeomorph.refl B)).trans
    ((Homeomorph.prodAssoc ℕ ℕ B).trans ((Homeomorph.refl ℕ).prodCongr tiles)))

/-- A clopen set containing a clopen copy of all the tiles is homeomorphic to the whole sum. -/
noncomputable def clopenCopyOfTiles {X B : Type*} [TopologicalSpace X] [TopologicalSpace B]
    (tiles : ℕ × B ≃ₜ X) {F : Set X} (hF : IsClopen F) (g : ℕ × B → X)
    (hg : IsOpenEmbedding g) (hc : IsClosed (range g)) (hs : range g ⊆ F) : F ≃ₜ X := by
  let j (p : ℕ × B) : F := ⟨g p, hs ⟨p, rfl⟩⟩
  have hj : IsOpenEmbedding j :=
    isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
      ⟨hg.continuous.subtype_mk _, fun _ _ e => hg.injective (congrArg Subtype.val e),
        hg.isOpenMap.subtype_mk _⟩
  have he : range j = Subtype.val ⁻¹' range g := by
    ext x
    constructor
    · rintro ⟨p, rfl⟩
      exact ⟨p, rfl⟩
    · rintro ⟨p, hp⟩
      exact ⟨p, Subtype.ext hp⟩
  have hS : IsClopen (range j) := ⟨he ▸ hc.preimage continuous_subtypeVal, hj.isOpen_range⟩
  let R : Set F := (range j)ᶜ
  let e : X ≃ₜ range j := tiles.symm.trans hj.isEmbedding.toHomeomorph
  let u : X ⊕ R ≃ₜ F := (e.sumCongr (Homeomorph.refl R)).trans (splitClopen hS)
  let v : R ⊕ (X ⊕ ↥Fᶜ) ≃ₜ X :=
    (sumAssoc _ _ _).symm.trans (((sumComm R X).sumCongr (Homeomorph.refl _)).trans
      ((u.sumCongr (Homeomorph.refl _)).trans (splitClopen hF)))
  exact u.symm.trans (absorb (repeatCopies tiles) v)

end TopologyByExample.OpenProblems.Solutions.TbeOp2848

end
end _Consolidated_008

-- Source: TbeOp3889/Pairs.lean
section _Consolidated_009

/-!
# A transfinite family of pairs

Support for TBE-OP-3889.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3889

variable {X : Type}

/-- The coordinates of pairs with index below a given ordinal. -/
def endpoints {α : OmegaOne} (f : Iio α → X × X) : Set X :=
  range (fun i => (f i).1) ∪ range (fun i => (f i).2)

/-- An initial collection of endpoints is countable. -/
theorem endpoints_count {α : OmegaOne} (f : Iio α → X × X) : (endpoints f).Countable := by
  let := (OmegaOne.countable_Iio α).to_subtype
  exact (countable_range _).union (countable_range _)

/-- The initial collection associated with a full sequence. -/
def before (p : OmegaOne → X × X) (α : OmegaOne) := endpoints (fun i : Iio α => p i.val)

/-- Initial collections are increasing. -/
theorem before_mono (p : OmegaOne → X × X) : Monotone (before p) := by
  intro a b hab x hx
  rcases hx with ⟨i, rfl⟩ | ⟨i, rfl⟩
  · exact Or.inl ⟨⟨i.val, i.property.trans_le hab⟩, rfl⟩
  · exact Or.inr ⟨⟨i.val, i.property.trans_le hab⟩, rfl⟩

/-- Both endpoints of an earlier pair belong to the initial collection. -/
theorem mem_before (p : OmegaOne → X × X) {β α} (h : β < α) :
    (p β).1 ∈ before p α ∧ (p β).2 ∈ before p α :=
  ⟨Or.inl ⟨⟨β, h⟩, rfl⟩, Or.inr ⟨⟨β, h⟩, rfl⟩⟩

/-- All retractions belonging to earlier initial collections identify the new pair. -/
structure PairFamily [TopologicalSpace X] (s : Scheme X) where
  /-- Pairs indexed by countable ordinals. -/
  p : OmegaOne → X × X
  /-- The pairs lie off the diagonal. -/
  ne : ∀ α, (p α).1 ≠ (p α).2
  /-- Initial retractions identify all subsequent pairs. -/
  collapse : ∀ α β, β ≤ α → s.r (before p β) (p α).1 = s.r (before p β) (p α).2

variable [TopologicalSpace X] {s : Scheme X}

/-- A space without a countable network supplies a family of length ω₁. -/
theorem family_exists [T2Space X] (hn : ¬ HasCountableNetwork X) : Nonempty (PairFamily s) := by
  classical
  let sets (α : OmegaOne) (f : Iio α → X × X) (β : Iic α) :=
    endpoints (fun i : Iio β.val =>
      f ⟨i.val, lt_of_lt_of_le (mem_Iio.mp i.property) (mem_Iic.mp β.property)⟩)
  have pick (α : OmegaOne) (f : Iio α → X × X) :
      ∃ q : X × X, q.1 ≠ q.2 ∧
        ∀ β : Iic α, s.r (sets α f β) q.1 = s.r (sets α f β) q.2 := by
    let := (OmegaOne.countable_Iic α).to_subtype
    exact exists_pair s hn _ fun _ => endpoints_count _
  let step (α : OmegaOne) (f : ∀ β, β < α → X × X) := (pick α (fun i => f i.val i.property)).choose
  let p : OmegaOne → X × X := wellFounded_lt.fix step
  have eqn (α) : p α = (pick α (fun i => p i.val)).choose := wellFounded_lt.fix_eq step α
  refine ⟨⟨p, fun α => ?_, fun α β h => ?_⟩⟩
  · rw [eqn α]
    exact (pick α (fun i => p i.val)).choose_spec.1
  · have he := (pick α (fun i => p i.val)).choose_spec.2 ⟨β, h⟩
    change s.r (before p β) _ = s.r (before p β) _ at he
    rwa [← eqn α] at he

/-- Each pair occurs just once, since a later retraction fixes both earlier endpoints. -/
theorem PairFamily.injective (F : PairFamily s) : Injective F.p := by
  have hne {α β} (h : α < β) : F.p α ≠ F.p β := by
    intro he
    obtain ⟨hx, hy⟩ := mem_before F.p h
    have hh := F.collapse β β le_rfl
    have hc : (before F.p β).Countable := endpoints_count _
    rw [← he, s.fixes _ hc _ hx, s.fixes _ hc _ hy] at hh
    exact F.ne α hh
  intro α β h
  exact le_antisymm (le_of_not_gt fun e => hne e h.symm) (le_of_not_gt fun e => hne e h)

end TopologyByExample.OpenProblems.Solutions.TbeOp3889

end
end _Consolidated_009

-- Source: WijsmanBaire/Reduction.lean
section _Consolidated_010

/-!
# From a non-Baire Vietoris hyperspace to a non-Baire Wijsman hyperspace

Let `X` be a metric space all of whose finite powers are Baire, and whose Vietoris hyperspace
`CL(X)` of nonempty closed sets is not Baire. We show that the auxiliary metric space
`Y = AuxSpace X` (see `AuxSpace.lean`) has all finite powers Baire, while its Wijsman hyperspace
is not Baire (`auxSpace_baire_powers`, `not_baireSpace_wijsman_auxSpace`). Consequently the
existence of such an `X` refutes Cao's questions `QagtPartQ2.CaoAllFinitePowersBaireWijsmanBaire`
and `QagtPartQ2.CaoZsilinszkyBaireMetricWijsmanBaire` (`not_caoAllFinitePowers_of`,
`not_caoZsilinszky_of`).

This is the argument of B. Beyer de Ryke, *On Baireness of the Wijsman topology*, preprint,
arXiv:2610.35921 (2026), Lemma 3.1 and Theorem 4.1, read directly. That argument shows that the
ball topology on `CL(Y)` restricts to the Vietoris topology on the open set `CL(X)` and then
quotes Zsilinszky's theorem that the ball and Wijsman topologies are Baire together. We take a
shorter route with the same auxiliary space: the map `e : CL(X) → CL(Y)`, `F ↦ F`, is continuous
from the Vietoris topology to the Wijsman topology, its range `{B | d(q, B) > 1}` is
Wijsman-open, and every nonempty Vietoris-open set contains a nonempty set `e ⁻¹' W` with `W`
Wijsman-open (`W` is cut out by the conditions `d(p F, B) > 1` and `d(a, B) < r`). The lemma
`baireSpace_of_pi_embedding` then transfers Baireness from the Wijsman hyperspace of `Y` to the
Vietoris hyperspace of `X`. The finite powers of `Y` are Baire because every point of `Y ^ n`
lies in the range of a continuous open map `X ^ n → Y ^ n` which is the inclusion in some
coordinates and constant (at an isolated point) in the others.

The existence of a suitable `X` is J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers
and the Vietoris topology*, Proc. Amer. Math. Soc. 135 (2007), Example 3.3; it is proved in
`CaoTomita.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2

universe u

variable {X : Type u} [MetricSpace X]

/-- The map `CL(X) → CL(AuxSpace X)` sending a closed set to its image. -/
def hyperIncl (A : VietorisHyperspace X) : VietorisHyperspace (AuxSpace X) :=
  ⟨auxIncl '' A.val, isClosed_image_auxIncl A.property.1, A.property.2.image _⟩

/-- The map underlying the Wijsman topology: a closed set goes to its distance function. -/
noncomputable def wijsmanMap (Y : Type u) [MetricSpace Y] (B : VietorisHyperspace Y) : Y → ℝ :=
  fun y => sInf ((fun b : Y => dist y b) '' B.val)

theorem wijsmanMap_hyperIncl (A : VietorisHyperspace X) (y : AuxSpace X) :
    wijsmanMap (AuxSpace X) (hyperIncl A) y = sInf ((fun a => dist y (auxIncl a)) '' A.val) := by
  simp only [wijsmanMap, hyperIncl, image_image]

/-- `hyperIncl` is continuous from the Vietoris topology to the Wijsman topology. -/
theorem continuous_hyperIncl :
    Continuous[_, wijsmanTopology (AuxSpace X)] (hyperIncl (X := X)) := by
  refine continuous_induced_rng.2 (continuous_pi fun y => ?_)
  have := continuous_sInf_image (X := X) (g := fun a => dist y (auxIncl a))
    (continuous_const.dist continuous_auxIncl) (fun a => dist_nonneg)
  refine this.congr fun A => ?_
  exact (wijsmanMap_hyperIncl A y).symm

theorem isOpen_wijsman_preimage {S : Set (AuxSpace X → ℝ)} (hS : IsOpen S) :
    IsOpen[wijsmanTopology (AuxSpace X)] (wijsmanMap (AuxSpace X) ⁻¹' S) :=
  isOpen_induced hS

/-- The range of `hyperIncl` is the Wijsman-open set `{B | 1 < d(q, B)}`. -/
theorem range_hyperIncl : range (hyperIncl (X := X)) =
    wijsmanMap (AuxSpace X) ⁻¹' {f | 1 < f (auxPt none)} := by
  ext B
  simp only [mem_range, mem_preimage, mem_ofPred_eq]
  constructor
  · rintro ⟨A, rfl⟩
    rw [wijsmanMap_hyperIncl]
    have : (fun a => dist (auxPt (X := X) none) (auxIncl a)) '' A.val = {2} := by
      simp only [dist_q_auxIncl]
      exact A.property.2.image_const 2
    rw [this, csInf_singleton]
    norm_num
  · intro h
    have hsub : B.val ⊆ range auxIncl := by
      intro b hb
      have := lt_of_lt_sInf_image (fun _ => dist_nonneg) h hb
      rcases auxSpace_cases b with ⟨x, rfl⟩ | ⟨p, rfl⟩
      · exact mem_range_self x
      · exact absurd this (not_lt.2 (dist_q_auxPt_le p))
    obtain ⟨b, hb⟩ := B.property.2
    obtain ⟨x, rfl⟩ := hsub hb
    refine ⟨⟨auxIncl ⁻¹' B.val, B.property.1.preimage continuous_auxIncl, ⟨x, hb⟩⟩, ?_⟩
    exact Subtype.ext (image_preimage_eq_of_subset hsub)

theorem isOpen_range_hyperIncl :
    IsOpen[wijsmanTopology (AuxSpace X)] (range (hyperIncl (X := X))) := by
  rw [range_hyperIncl]
  exact isOpen_wijsman_preimage (isOpen_lt continuous_const (continuous_apply _))

/-- Every nonempty Vietoris-open subset of `CL(X)` contains a nonempty set `hyperIncl ⁻¹' W`
with `W` Wijsman-open. -/
theorem exists_wijsman_open_inside {U : Set (VietorisHyperspace X)} (hU : IsOpen U)
    (hne : U.Nonempty) :
    ∃ W : Set (VietorisHyperspace (AuxSpace X)), IsOpen[wijsmanTopology (AuxSpace X)] W ∧
      (hyperIncl ⁻¹' W).Nonempty ∧ hyperIncl ⁻¹' W ⊆ U := by
  obtain ⟨A, hA⟩ := hne
  obtain ⟨U₀, 𝒱, hU₀, hAU₀, hfin, h𝒱, hbasic⟩ := exists_basic_nhd hU hA
  have hpt : ∀ V : 𝒱, ∃ a ∈ A.val, ∃ r : ℝ, 0 < r ∧ r ≤ 1 ∧ ball a r ⊆ V.val := by
    intro V
    obtain ⟨hVo, a, haA, haV⟩ := h𝒱 V.val V.property
    obtain ⟨r, hr, hrV⟩ := Metric.isOpen_iff.1 hVo a haV
    exact ⟨a, haA, min r 1, lt_min hr one_pos, min_le_right _ _,
      (ball_subset_ball (min_le_left _ _)).trans hrV⟩
  choose a haA r hr hr1 hrV using hpt
  obtain ⟨p, hp⟩ := exists_auxPt_sep hU₀
  have : Finite 𝒱 := hfin.to_subtype
  let S : Set (AuxSpace X → ℝ) :=
    {f | 1 < f (auxPt p)} ∩ ⋂ V : 𝒱, {f | f (auxIncl (a V)) < r V}
  have hS : IsOpen S :=
    (isOpen_lt continuous_const (continuous_apply _)).inter
      (isOpen_iInter_of_finite fun V => isOpen_lt (continuous_apply _) continuous_const)
  refine ⟨wijsmanMap (AuxSpace X) ⁻¹' S, isOpen_wijsman_preimage hS, ?_, ?_⟩
  · -- the finite set `T = {a₀} ∪ range a` lies in `hyperIncl ⁻¹' W`
    obtain ⟨a₀, ha₀⟩ := A.property.2
    let T : Set X := insert a₀ (range a)
    have hTfin : T.Finite := (finite_range a).insert a₀
    have hTA : T ⊆ A.val := by
      rintro t (rfl | ⟨V, rfl⟩)
      exacts [ha₀, haA V]
    let AT : VietorisHyperspace X := ⟨T, hTfin.isClosed, ⟨a₀, mem_insert _ _⟩⟩
    refine ⟨AT, ?_, mem_iInter.2 fun V => ?_⟩
    · change 1 < wijsmanMap (AuxSpace X) (hyperIncl AT) (auxPt p)
      rw [wijsmanMap_hyperIncl]
      obtain ⟨t, ht, heq⟩ := (AT.property.2.image
        (fun a => dist (auxPt p) (auxIncl a))).csInf_mem (hTfin.image _)
      rw [← heq]
      exact (hp t).2 (hAU₀ (hTA ht))
    · change wijsmanMap (AuxSpace X) (hyperIncl AT) (auxIncl (a V)) < r V
      rw [wijsmanMap_hyperIncl]
      refine (sInf_image_le (fun _ => dist_nonneg) (show a V ∈ T from
        mem_insert_of_mem _ ⟨V, rfl⟩)).trans_lt ?_
      simpa only [dist_self] using hr V
  · rintro B ⟨hBp, hBV⟩
    refine hbasic B (fun b hb => (hp b).1 ?_) fun V hV => ?_
    · have h := hBp
      simp only [mem_ofPred_eq, wijsmanMap_hyperIncl] at h
      exact lt_of_lt_sInf_image (fun _ => dist_nonneg) h hb
    · have h := mem_iInter.1 hBV ⟨V, hV⟩
      simp only [mem_ofPred_eq, wijsmanMap_hyperIncl] at h
      obtain ⟨b, hb, hlt⟩ := exists_lt_of_sInf_image_lt B.property.2 h
      refine ⟨b, hb, hrV ⟨V, hV⟩ ?_⟩
      rw [dist_auxIncl] at hlt
      rw [mem_ball, dist_comm]
      rcases min_cases (dist (a ⟨V, hV⟩) b) 1 with ⟨h', -⟩ | ⟨h', -⟩ <;> rw [h'] at hlt
      · exact hlt
      · exact absurd (hlt.trans_le (hr1 _)) (lt_irrefl _)

/-- If the Wijsman hyperspace of `AuxSpace X` is Baire, so is the Vietoris hyperspace of `X`. -/
theorem baireSpace_vietoris_of_wijsman
    (h : @BaireSpace (VietorisHyperspace (AuxSpace X)) (wijsmanTopology (AuxSpace X))) :
    BaireSpace (VietorisHyperspace X) :=
  @baireSpace_of_pi_embedding _ _ _ (wijsmanTopology (AuxSpace X)) h hyperIncl
    continuous_hyperIncl isOpen_range_hyperIncl fun _ hU hne => exists_wijsman_open_inside hU hne

/-- The map `X → AuxSpace X` used in a coordinate of a slice through `c`: the inclusion if `c`
lies in `X`, the constant map at `c` otherwise. -/
def sliceMap (c : AuxSpace X) : X → AuxSpace X :=
  Sum.elim (fun _ => auxIncl) (fun p _ => auxPt p) c

theorem continuous_sliceMap (c : AuxSpace X) : Continuous (sliceMap c) := by
  rcases auxSpace_cases c with ⟨x, rfl⟩ | ⟨p, rfl⟩
  exacts [continuous_auxIncl, continuous_const]

theorem isOpenMap_sliceMap (c : AuxSpace X) : IsOpenMap (sliceMap c) := by
  rcases auxSpace_cases c with ⟨x, rfl⟩ | ⟨p, rfl⟩
  · exact isOpenMap_auxIncl
  · intro U _
    rcases U.eq_empty_or_nonempty with rfl | hU
    · simp only [image_empty, isOpen_empty]
    · change IsOpen ((fun _ => auxPt p) '' U)
      rw [hU.image_const]
      exact isOpen_singleton_auxPt p

theorem mem_range_sliceMap [Nonempty X] (c : AuxSpace X) : c ∈ range (sliceMap c) := by
  rcases auxSpace_cases c with ⟨x, rfl⟩ | ⟨p, rfl⟩
  · exact ⟨x, rfl⟩
  · exact ⟨Classical.arbitrary X, rfl⟩

/-- If all finite powers of a nonempty `X` are Baire, so are all finite powers of
`AuxSpace X`. -/
theorem auxSpace_baire_powers [Nonempty X] (hX : ∀ n : ℕ, BaireSpace (Fin n → X)) (n : ℕ) :
    BaireSpace (Fin n → AuxSpace X) := by
  refine baireSpace_of_forall_isOpenMap fun y => ⟨Fin n → X, inferInstance, hX n,
    Pi.map fun i => sliceMap (y i), Continuous.piMap fun i => continuous_sliceMap (y i),
    IsOpenMap.piMap (fun i => isOpenMap_sliceMap (y i)) (by simp [cofinite_eq_bot]), ?_⟩
  choose x hx using fun i => mem_range_sliceMap (y i)
  exact ⟨x, funext hx⟩

/-- If all finite powers of `X` are Baire, then `AuxSpace X` is Baire. -/
theorem auxSpace_baire [Nonempty X] (hX : ∀ n : ℕ, BaireSpace (Fin n → X)) :
    BaireSpace (AuxSpace X) :=
  have := auxSpace_baire_powers hX 1
  (Homeomorph.funUnique (Fin 1) (AuxSpace X)).baireSpace

/-- A metric space with a non-Baire Vietoris hyperspace is nonempty. -/
theorem nonempty_of_not_baireSpace_vietoris (hV : ¬ BaireSpace (VietorisHyperspace X)) :
    Nonempty X := by
  by_contra h
  rw [not_nonempty_iff] at h
  have : IsEmpty (VietorisHyperspace X) := ⟨fun A => h.elim A.property.2.some⟩
  exact hV baire_of_finite

/-- **De Ryke's reduction.** If all finite powers of `X` are Baire and the Vietoris hyperspace
of `X` is not Baire, then all finite powers of `AuxSpace X` are Baire, `AuxSpace X` is Baire,
and the Wijsman hyperspace of `AuxSpace X` is not Baire. -/
theorem not_baireSpace_wijsman_auxSpace (hX : ∀ n : ℕ, BaireSpace (Fin n → X))
    (hV : ¬ BaireSpace (VietorisHyperspace X)) :
    (∀ n : ℕ, BaireSpace (Fin n → AuxSpace X)) ∧ BaireSpace (AuxSpace X) ∧
      ¬ @BaireSpace (VietorisHyperspace (AuxSpace X)) (wijsmanTopology (AuxSpace X)) := by
  have := nonempty_of_not_baireSpace_vietoris hV
  exact ⟨auxSpace_baire_powers hX, auxSpace_baire hX,
    fun h => hV (baireSpace_vietoris_of_wijsman h)⟩

/-- A metric space `X : Type` with all finite powers Baire and non-Baire Vietoris hyperspace
refutes Cao's Question 4.4 as formalized. -/
theorem not_caoAllFinitePowers_of (X : Type) [MetricSpace X]
    (hX : ∀ n : ℕ, BaireSpace (Fin n → X)) (hV : ¬ BaireSpace (VietorisHyperspace X)) :
    ¬ QagtPartQ2.CaoAllFinitePowersBaireWijsmanBaire := fun h =>
  (not_baireSpace_wijsman_auxSpace hX hV).2.2 (h (AuxSpace X) (not_baireSpace_wijsman_auxSpace
    hX hV).1)

/-- A metric space `X : Type` with all finite powers Baire and non-Baire Vietoris hyperspace
refutes Zsilinszky's question (Cao's Question 4.5) as formalized. -/
theorem not_caoZsilinszky_of (X : Type) [MetricSpace X]
    (hX : ∀ n : ℕ, BaireSpace (Fin n → X)) (hV : ¬ BaireSpace (VietorisHyperspace X)) :
    ¬ QagtPartQ2.CaoZsilinszkyBaireMetricWijsmanBaire := fun h =>
  (not_baireSpace_wijsman_auxSpace hX hV).2.2 (h (AuxSpace X) (not_baireSpace_wijsman_auxSpace
    hX hV).2.1)

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire

end
end _Consolidated_010

-- Source: GeorgiouZCompact/CantorCocountable.lean
section _Consolidated_011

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
  isOpen_univ := ⟨univ, isOpen_univ, ∅, countable_empty, by simp only [sdiff_empty]⟩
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
    · exact ⟨∅, isOpen_empty, ∅, countable_empty, by simp only [_root_.sdiff_self, bot_eq_empty]⟩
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
  continuous_def.2 fun U hU ↦ isOpen_iff.2 ⟨U, hU, ∅, countable_empty, by simp only [sdiff_empty]⟩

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
    simpa only [Equiv.apply_symm_apply, Set.mem_sdiff] using And.intro (hn hz) hzC)⟩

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
  simp only [indMap, cond_eq_ite, ContinuousMap.coe_mk,
      (Set.mem_iff_boolIndicator (s := C) _).1 hy, ↓reduceIte]

/-- `indMap` takes the value `b` off `C`. -/
theorem indMap_of_notMem {Z : Type} [TopologicalSpace Z] {C : Set (ℕ → Bool)} (hC : IsClopen C)
    (a b : Z) {y : CantorCocountable} (hy : toCantor y ∉ C) : indMap C hC a b y = b := by
  simp only [indMap, cond_eq_ite, ContinuousMap.coe_mk,
      (Set.notMem_iff_boolIndicator (s := C) _).1 hy, Bool.false_eq_true, ↓reduceIte]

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
      simpa only [decide_true, true_eq_decide_iff] using congrFun h n
  obtain ⟨y, hy⟩ := (hF.image toCantor).infinite_compl.nonempty
  obtain ⟨C, hC, hFC, hyC⟩ := exists_isClopen (hF.image toCantor) hy
  have h := hFO (indMap C hC a b) fun x hx => indMap_of_mem hC a b (hFC ⟨x, hx, rfl⟩)
  have hy' := h ⟨toCantor.symm y, mem_univ _, rfl⟩
  rw [indMap_of_notMem hC a b (by simpa only [Equiv.apply_symm_apply] using hyC)] at hy'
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

end
end _Consolidated_011

-- Source: TbeOp4730.lean
section _Consolidated_012

/-!
# TBE-OP-4730: Composition need not be continuous in `Z`-Isbell topologies

We disprove
`TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompositionContinuousZIsbellZCoreCompact`,
answering Question 7 of Georgiou, Megaritis and Papadopoulos (*Questions and Answers in General
Topology* 32 (2014), p. 31) negatively: taking `X = ZTopologyCounterexample.Space`,
`Y = X ⊕ Unit`, and `Z = Bool`, the space `Y` is `Bool`-corecompact (indeed `Bool`-compact),
yet composition `C(X, Y) × C(Y, Z) → C(X, Z)` fails to be continuous for the `Z`-Isbell
topologies.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4730

open TopologyByExample.OpenProblems.Solutions.ZTopologyCounterexample

/-- **TBE-OP-4730** fails: `Space ⊕ Unit` is `Bool`-corecompact, yet composition
`C(Space, Space ⊕ Unit) × C(Space ⊕ Unit, Bool) → C(Space, Bool)` is not continuous for the
`Z`-Isbell topologies. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouCompositionContinuousZIsbellZCoreCompact :=
  fun h ↦ not_continuous_comp_zIsbell
    (@h Space (Space ⊕ Unit) Bool _ _ _ isZCoreCompact_sum_unit_bool)

end TopologyByExample.OpenProblems.Solutions.TbeOp4730

end
end _Consolidated_012

-- Source: TbeOp4760.lean
section _Consolidated_013

/-!
# TBE-OP-4760: `t_1^{Bool}` can differ from `t_Is` on `C(Y, Bool)`

We prove `TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouTwoPointDiscreteIsbellDiffers`,
answering Question 10(ii) of Georgiou, Megaritis and Papadopoulos (*Questions and Answers in
General Topology* 32 (2014), p. 32) affirmatively via the locally compact Tychonoff space
`ZTopologyCounterexample.Space`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4760

open TopologyByExample.OpenProblems.Solutions.ZTopologyCounterexample

/-- **TBE-OP-4760** holds: on `C(ZTopologyCounterexample.Space, Bool)`, the `Bool`-Isbell
topology differs from the standard Isbell topology. -/
theorem proved :
    TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouTwoPointDiscreteIsbellDiffers :=
  ⟨Space, inferInstance,
    zIsbellTopology_ne_stdIsbellTopology Bool true false (isOpen_discrete _) (by decide)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4760

end
end _Consolidated_013

-- Source: TbeOp4797.lean
section _Consolidated_014

/-!
# TBE-OP-4797: `t_1^{OnePoint ℕ}` can differ from `t_Is` on `C(Y, OnePoint ℕ)`

We prove `TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouConvergentSequenceIsbellDiffers`,
answering Question 11(ii) of Georgiou, Megaritis and Papadopoulos (*Questions and Answers in
General Topology* 32 (2014), p. 32) affirmatively via the locally compact Tychonoff space
`ZTopologyCounterexample.Space`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4797

open TopologyByExample.OpenProblems.Solutions.ZTopologyCounterexample

/-- **TBE-OP-4797** holds: on `C(ZTopologyCounterexample.Space, OnePoint ℕ)`, the
`(OnePoint ℕ)`-Isbell topology differs from the standard Isbell topology. -/
theorem proved :
    TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouConvergentSequenceIsbellDiffers := by
  have : TotallyDisconnectedSpace (OnePoint ℕ) := totallyDisconnectedSpace_onePoint_nat
  exact ⟨Space, inferInstance,
    zIsbellTopology_ne_stdIsbellTopology (OnePoint ℕ) (0 : ℕ) OnePoint.infty
      (isOpen_singleton_onePoint_nat 0) (OnePoint.coe_ne_infty 0).symm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4797

end
end _Consolidated_014

-- Source: TbeOp3888.lean
section _Consolidated_015

/-!
# A monotonically retractable realcompact space which is not Lindelöf

Tkachuk's Problem 45 (*Questions and Answers in General Topology* 35 (2017), p. 28), originally
asked by Rojas-Hernández, is whether every realcompact monotonically retractable space is
Lindelöf. The answer is no, by M. Sakai, *A monotonically retractable realcompact space which
is not Lindelöf*, Topology Proceedings 52 (2018), 95–99, Proposition 2.2 (read). For a second
countable space `Y` of size `ω₁` and a map `φ : Y → ω₁` onto, Sakai shows that the subspace
`X = {(y, α) ∈ Y × ω₁ : α ≤ φ y}` is monotonically retractable, hereditarily realcompact and not
Lindelöf, using the retractions that truncate the ordinal coordinate.

Here `Y = ℝ`; a height function onto `ω₁` exists in ZFC
(`TopologyByExample.OpenProblems.Solutions.SakaiOrdinal.exists_height`). Realcompactness and
the failure of the Lindelöf property are the library results
`TopologyByExample.OpenProblems.Solutions.SakaiOrdinal.realcompact` and
`TopologyByExample.OpenProblems.Solutions.SakaiOrdinal.not_lindelof`. The part not already in the
library is monotone retractability: the retraction attached to a countable set `A` truncates at
the supremum of the heights of the points of `A`, and its countable network consists of the traces
of products of basic open sets of `ℝ` with ordinal intervals. These families are a variant of
Sakai's: they also include pieces around the least ordinal, and they are indexed through the set
of ordinals below the heights of the points of `A`, which makes monotonicity and continuity along
increasing chains hold exactly.

The formal proof has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3888

open SakaiOrdinal

variable {φ : ℝ → OmegaOne}

/-- The ordinals below the height of some point of `A`. -/
noncomputable def below (A : Set (X φ)) : Set OmegaOne := ⋃ a ∈ A, Iio a.val.2

/-- The truncation height of `A`: the supremum of the heights of its points. -/
noncomputable def height (A : Set (X φ)) : OmegaOne := sSup ((fun a : X φ ↦ a.val.2) '' A)

/-- The retraction attached to `A`. -/
noncomputable def retr (φ : ℝ → OmegaOne) (A : Set (X φ)) : X φ → X φ := retract φ (height A)

/-- Index pairs of ordinal intervals whose finite endpoints lie in `below A`. -/
noncomputable def index (A : Set (X φ)) : Set (WithBot OmegaOne × WithTop OmegaOne) :=
  {p | (∀ β : OmegaOne, p.1 = β → β ∈ below A) ∧ ∀ γ : OmegaOne, p.2 = γ → γ ∈ below A}

/-- The trace on `X φ` of the product of `I` with the ordinal interval with ends `p`. -/
def box (φ : ℝ → OmegaOne) (I : Set ℝ) (p : WithBot OmegaOne × WithTop OmegaOne) :
    Set (X φ) :=
  {x | x.val.1 ∈ I ∧ p.1 < (x.val.2 : WithBot OmegaOne) ∧ (x.val.2 : WithTop OmegaOne) ≤ p.2}

/-- The network attached to `A`. -/
noncomputable def net (φ : ℝ → OmegaOne) (A : Set (X φ)) : Set (Set (X φ)) :=
  image2 (box φ) (countableBasis ℝ) (index A)

/-- The set `below A` is monotone in `A`. -/
theorem below_mono {A B : Set (X φ)} (h : A ⊆ B) : below A ⊆ below B :=
  biUnion_subset_biUnion_left h

/-- The index set is monotone in `A`. -/
theorem index_mono {A B : Set (X φ)} (h : A ⊆ B) : index A ⊆ index B :=
  fun _ hp ↦ ⟨fun β hβ ↦ below_mono h (hp.1 β hβ), fun γ hγ ↦ below_mono h (hp.2 γ hγ)⟩

/-- The set `below A` is countable for countable `A`. -/
theorem below_countable {A : Set (X φ)} (hA : A.Countable) : (below A).Countable :=
  hA.biUnion fun _ _ ↦ OmegaOne.countable_Iio _

/-- The index set is countable for countable `A`. -/
theorem index_countable {A : Set (X φ)} (hA : A.Countable) : (index A).Countable := by
  refine ((((below_countable hA).image ((↑) : OmegaOne → WithBot OmegaOne)).insert ⊥).prod
    (((below_countable hA).image ((↑) : OmegaOne → WithTop OmegaOne)).insert ⊤)).mono ?_
  rintro ⟨l, h⟩ ⟨hl, hh⟩
  refine ⟨?_, ?_⟩
  · induction l using WithBot.recBotCoe with
    | bot => exact mem_insert _ _
    | coe β => exact mem_insert_of_mem _ ⟨β, hl β rfl, rfl⟩
  · induction h using WithTop.recTopCoe with
    | top => exact mem_insert _ _
    | coe γ => exact mem_insert_of_mem _ ⟨γ, hh γ rfl, rfl⟩

/-- Each point of a countable set has height at most the truncation height. -/
theorem le_height {A : Set (X φ)} (hA : A.Countable) {a : X φ} (ha : a ∈ A) :
    a.val.2 ≤ height A :=
  le_csSup (OmegaOne.bddAbove_of_countable (hA.image _)) ⟨a, ha, rfl⟩

/-- An ordinal below the truncation height lies below the height of some point of `A`. -/
theorem mem_below_of_lt {A : Set (X φ)} {γ : OmegaOne} (h : γ < height A) : γ ∈ below A := by
  rcases ((fun a : X φ ↦ a.val.2) '' A).eq_empty_or_nonempty with he | hne
  · simp only [height, he, csSup_empty, not_lt_bot] at h
  · obtain ⟨_, ⟨a, ha, rfl⟩, hγ⟩ := exists_lt_of_lt_csSup hne h
    exact mem_biUnion ha hγ

/-- The set `below` of a union is the union of the sets `below`. -/
theorem mem_below_iUnion {A : ℕ → Set (X φ)} {γ : OmegaOne} (h : γ ∈ below (⋃ n, A n)) :
    ∃ n, γ ∈ below (A n) := by
  obtain ⟨a, ha, hγ⟩ := mem_iUnion₂.1 h
  obtain ⟨n, ha⟩ := mem_iUnion.1 ha
  exact ⟨n, mem_biUnion ha hγ⟩

/-- A neighbourhood of `ζ` contains every ordinal in some interval `(l, ζ]` with `l < ζ`. -/
theorem exists_low {ζ : OmegaOne} {v : Set OmegaOne} (hv : v ∈ 𝓝 ζ) :
    ∃ l : WithBot OmegaOne, l < ζ ∧ (∀ β : OmegaOne, l = β → β < ζ) ∧
      ∀ y : OmegaOne, l < y → y ≤ ζ → y ∈ v := by
  by_cases hζ : ζ = ⊥
  · refine ⟨⊥, WithBot.bot_lt_coe ζ, fun β hβ ↦ (WithBot.bot_ne_coe hβ).elim, fun y _ hy ↦ ?_⟩
    rw [le_antisymm hy (hζ ▸ bot_le)]
    exact mem_of_mem_nhds hv
  · obtain ⟨β, hβ, hsub⟩ := exists_Ioc_subset_of_mem_nhds hv ⟨⊥, bot_lt_iff_ne_bot.2 hζ⟩
    refine ⟨β, WithBot.coe_lt_coe.2 hβ, fun γ hγ ↦ WithBot.coe_injective hγ ▸ hβ,
      fun y hy hyζ ↦ hsub ⟨WithBot.coe_lt_coe.1 hy, hyζ⟩⟩

/-- The family `net φ A` is a network of the map `retr φ A`. -/
theorem exists_mem_net {A : Set (X φ)} (x : X φ) (W : Set (X φ)) (hW : IsOpen W)
    (hx : retr φ A x ∈ W) : ∃ M ∈ net φ A, x ∈ M ∧ retr φ A '' M ⊆ W := by
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.1 hW
  set α := height A
  set ζ := min x.val.2 α with hζdef
  have hxU : (x.val.1, ζ) ∈ U := hx
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 (hU.mem_nhds hxU)
  obtain ⟨I, hI, htI, hIu⟩ := (isBasis_countableBasis ℝ).mem_nhds_iff.1 hu
  obtain ⟨l, hlζ, hl, hlv⟩ := exists_low hv
  have hlα : ∀ β : OmegaOne, l = β → β ∈ below A :=
    fun β hβ ↦ mem_below_of_lt ((hl β hβ).trans_le (min_le_right _ _))
  -- the upper end: `ζ` itself below the truncation height, no bound at the truncation height
  obtain ⟨h, hh, hxh, hyh⟩ : ∃ h : WithTop OmegaOne, (∀ γ : OmegaOne, h = γ → γ ∈ below A) ∧
      (x.val.2 : WithTop OmegaOne) ≤ h ∧
      ∀ η : OmegaOne, (η : WithTop OmegaOne) ≤ h → min η α ≤ ζ := by
    by_cases hξ : x.val.2 < α
    · have hζ : ζ = x.val.2 := min_eq_left hξ.le
      refine ⟨x.val.2, fun γ hγ ↦ WithTop.coe_injective hγ ▸ mem_below_of_lt hξ, le_rfl,
        fun η hη ↦ (min_le_left _ _).trans (hζ ▸ WithTop.coe_le_coe.1 hη)⟩
    · have hζ : ζ = α := min_eq_right (not_lt.1 hξ)
      exact ⟨⊤, fun γ hγ ↦ (WithTop.top_ne_coe hγ).elim, le_top,
        fun η _ ↦ hζ ▸ min_le_right _ _⟩
  refine ⟨box φ I (l, h), mem_image2_of_mem hI ⟨hlα, hh⟩, ⟨htI, ?_, hxh⟩, ?_⟩
  · exact hlζ.trans_le (WithBot.coe_le_coe.2 (min_le_left _ _))
  · rintro _ ⟨y, ⟨hyI, hyl, hyh'⟩, rfl⟩
    refine huv ⟨hIu hyI, hlv _ ?_ (hyh _ hyh')⟩
    change l < ((min y.val.2 α : OmegaOne) : WithBot OmegaOne)
    rw [WithBot.coe_min]
    exact lt_min hyl (hlζ.trans_le (WithBot.coe_le_coe.2 (min_le_right _ _)))

/-- Sakai's ordinal space is monotonically retractable. -/
theorem monotonicallyRetractable (φ : ℝ → OmegaOne) :
    QagtPartQ2.IsMonotonicallyRetractable (X φ) := by
  refine ⟨inferInstance, retr φ, net φ, fun A hA ↦ ⟨continuous_retract φ _,
    retract_idem φ _, fun a ha ↦ ⟨a, retract_eq_of_le (le_height hA ha)⟩,
    (countable_countableBasis ℝ).image2 (index_countable hA) _,
    fun x W hW hx ↦ exists_mem_net x W hW hx⟩, fun A B _ _ h ↦
    image2_subset_left (index_mono h), fun A hA _ ↦ ?_⟩
  refine Subset.antisymm ?_ (iUnion_subset fun n ↦
    image2_subset_left (index_mono (subset_iUnion A n)))
  rintro _ ⟨I, hI, ⟨l, h⟩, ⟨hl, hh⟩, rfl⟩
  -- each finite endpoint lies below a height of some `A n`; take the later stage
  obtain ⟨i, hi⟩ : ∃ i, ∀ β : OmegaOne, l = β → β ∈ below (A i) := by
    induction l using WithBot.recBotCoe with
    | bot => exact ⟨0, fun β hβ ↦ (WithBot.bot_ne_coe hβ).elim⟩
    | coe β =>
      obtain ⟨i, hi⟩ := mem_below_iUnion (hl β rfl)
      exact ⟨i, fun γ hγ ↦ WithBot.coe_injective hγ ▸ hi⟩
  obtain ⟨j, hj⟩ : ∃ j, ∀ γ : OmegaOne, h = γ → γ ∈ below (A j) := by
    induction h using WithTop.recTopCoe with
    | top => exact ⟨0, fun γ hγ ↦ (WithTop.top_ne_coe hγ).elim⟩
    | coe γ =>
      obtain ⟨j, hj⟩ := mem_below_iUnion (hh γ rfl)
      exact ⟨j, fun δ hδ ↦ WithTop.coe_injective hδ ▸ hj⟩
  exact mem_iUnion.2 ⟨max i j, mem_image2_of_mem hI
    ⟨fun β hβ ↦ below_mono (hA (le_max_left i j)) (hi β hβ),
      fun γ hγ ↦ below_mono (hA (le_max_right i j)) (hj γ hγ)⟩⟩

open QagtPartQ2 in
/-- A realcompact monotonically retractable space need not be Lindelöf. -/
theorem disproved : ¬ TkachukMonotonicallyRetractableRealcompactIsLindelof := by
  obtain ⟨φ, hφ⟩ := exists_height
  have hr := realcompact φ
  exact fun h ↦ not_lindelof φ hφ (h _ (monotonicallyRetractable φ)
    ⟨inferInstance, C(X φ, ℝ), realEvaluation, hr.isClosedEmbedding_realEvaluation⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp3888

end
end _Consolidated_015

-- Source: TbeOp0809/Batch.lean
section _Consolidated_016

/-!
# Allocating the finite witnesses

Before stage n only finitely many indices have been assigned a label and a stage.
We can therefore take the union of the witness supports over all choices on these
indices. This single batch serves all branches at stage n.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0809

open Set Metric Topology TopologicalSpace Function

noncomputable section


/-- An assignment of labels and stages on part of the index set. -/
structure Plan where
  /-- The part already assigned. -/
  dom : Set O
  /-- Label at each assigned coordinate. -/
  lab : O → ℕ
  /-- Stage of allocation. -/
  lev : O → ℕ
  /-- The assigned indices have distinct labels. -/
  inj : InjOn lab dom

/-- An assignment is respected by a later one. -/
@[expose] def Extends (a b : Plan) : Prop :=
  ∀ i ∈ a.dom, i ∈ b.dom ∧ a.lab i = b.lab i ∧ a.lev i = b.lev i

/-- Successive extensions retain every earlier assignment. -/
theorem Extends.trans {a b c : Plan} (h : Extends a b) (k : Extends b c) : Extends a c := by
  intro i hi
  obtain ⟨hb, hl, hr⟩ := h i hi
  obtain ⟨hc, hl', hr'⟩ := k i hb
  exact ⟨hc, hl.trans hl', hr.trans hr'⟩

/-- Add any finite set of indices at a specified stage using fresh labels. -/
theorem extendPlan (n : ℕ) (a : Plan) (ha : a.dom.Finite)
    (S : Set O) (hs : S.Finite) :
    ∃ b : Plan, b.dom.Finite ∧ Extends a b ∧ S ⊆ b.dom ∧
      ∀ i ∈ b.dom, i ∉ a.dom → b.lev i = n := by
  classical
  obtain ⟨m, hm⟩ := (ha.image a.lab).bddAbove
  obtain ⟨e, he⟩ := Set.countable_iff_exists_injective.mp hs.countable
  let l (i : O) := if i ∈ a.dom then a.lab i else
    if h : i ∈ S then m + 1 + e ⟨i, h⟩ else 0
  have small (i : O) (h : i ∈ a.dom) : l i ≤ m := by
    simpa [l, h] using (show a.lab i ≤ m from hm (mem_image_of_mem _ h))
  have large (i : O) (h : i ∈ a.dom ∪ S) (k : i ∉ a.dom) : m < l i := by
    simp only [k, ↓reduceIte, h.resolve_left k, ↓reduceDIte, l]
    omega
  have inj : InjOn l (a.dom ∪ S) := by
    intro i hi j hj hij
    by_cases h : i ∈ a.dom <;> by_cases k : j ∈ a.dom
    · exact a.inj h k (by simpa only [h, ↓reduceIte, k, l] using hij)
    · exact ((large _ hj k).not_ge (hij ▸ small _ h)).elim
    · exact ((large _ hi h).not_ge (hij.symm ▸ small _ k)).elim
    · simp only [l, ite_eq_right h, ite_eq_right k, dite_eq_left (hi.resolve_left h),
        dite_eq_left (hj.resolve_left k), Nat.add_left_cancel_iff] at hij
      exact congrArg Subtype.val (he hij)
  refine ⟨⟨_, l, fun i ↦ if i ∈ a.dom then a.lev i else n, inj⟩,
    ha.union hs, ?_, subset_union_right, ?_⟩
  · exact fun i hi ↦ ⟨Or.inl hi, (ite_eq_left hi).symm, (ite_eq_left hi).symm⟩
  · exact fun _ _ hi ↦ ite_eq_right hi

/-- One sequence of finite batches accommodates every branch simultaneously. -/
theorem batches (F : Plan → Set O → Set O)
    (fin : ∀ a s, (F a s).Finite) :
    ∃ (a : ℕ → Plan) (b : Plan), b.dom.Countable ∧
      (∀ n, Extends (a n) b) ∧
      (∀ n i, i ∈ (a (n+1)).dom → i ∉ (a n).dom → b.lev i = n) ∧
      (∀ n s, s ⊆ (a n).dom → F (a n) s ⊆ (a (n+1)).dom) := by
  classical
  let D := {a : Plan // a.dom.Finite}
  let support (a : D) := ⋃ s ∈ 𝒫 a.val.dom, F a.val s
  have fs (a : D) : (support a).Finite :=
    a.property.powerset.biUnion fun s _ ↦ fin _ _
  have step (n : ℕ) (a : D) :
      ∃ b : D, Extends a.val b.val ∧ support a ⊆ b.val.dom ∧
        ∀ i ∈ b.val.dom, i ∉ a.val.dom → b.val.lev i = n := by
    obtain ⟨b, hb, he, hs, hl⟩ := extendPlan n _ a.property _ (fs a)
    exact ⟨⟨b, hb⟩, he, hs, hl⟩
  let a : ℕ → D := Nat.rec
    ⟨⟨∅, fun _ ↦ 0, fun _ ↦ 0, injOn_empty _⟩, finite_empty⟩
    (fun n c ↦ (step n c).choose)
  have e (n : ℕ) : Extends (a n).val (a (n+1)).val := (step n (a n)).choose_spec.1
  have mono (n m : ℕ) (h : n ≤ m) : Extends (a n).val (a m).val := by
    induction m, h using Nat.le_induction with
    | base => exact fun _ hi ↦ ⟨hi, rfl, rfl⟩
    | succ m _ ih => exact ih.trans (e m)
  let S := ⋃ n, (a n).val.dom
  have choose_stage (i : O) : ∃ n, i ∈ S → i ∈ (a n).val.dom := by
    by_cases h : i ∈ S
    · obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact ⟨n, fun _ ↦ hn⟩
    · exact ⟨0, fun k ↦ (h k).elim⟩
  choose k hk using choose_stage
  let l (i : O) := (a (k i)).val.lab i
  let r (i : O) := (a (k i)).val.lev i
  have agrees (n : ℕ) (i : O) (hi : i ∈ (a n).val.dom) :
      i ∈ S ∧ (a n).val.lab i = l i ∧ (a n).val.lev i = r i := by
    have hs : i ∈ S := mem_iUnion.mpr ⟨n, hi⟩
    rcases le_total n (k i) with h | h
    · exact ⟨hs, (mono _ _ h _ hi).2⟩
    · obtain ⟨_, h₁, h₂⟩ := mono _ _ h _ (hk i hs)
      exact ⟨hs, h₁.symm, h₂.symm⟩
  have inj : InjOn l S := by
    intro i hi j hj hij
    let m := max (k i) (k j)
    have h₁ : i ∈ (a m).val.dom := (mono _ m (le_max_left ..) _ (hk i hi)).1
    have h₂ : j ∈ (a m).val.dom := (mono _ m (le_max_right ..) _ (hk j hj)).1
    exact (a m).val.inj h₁ h₂ ((agrees m _ h₁).2.1.trans
      (hij.trans (agrees m _ h₂).2.1.symm))
  refine ⟨fun n ↦ (a n).val, ⟨S, l, r, inj⟩,
    countable_iUnion (fun n ↦ (a n).property.countable), agrees, ?_, ?_⟩
  · intro n i hi hn
    exact (agrees (n+1) i hi).2.2.symm.trans ((step n (a n)).choose_spec.2.2 i hi hn)
  · intro n s hs i hi
    exact (step n (a n)).choose_spec.2.1 (mem_biUnion hs hi)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0809

end
end _Consolidated_016

-- Source: TbeOp1835.lean
section _Consolidated_017

/-!
# A metrizable space whose Wijsman hyperspaces are all Baire is Baire

Let `X` be a metrizable space such that the hyperspace of nonempty closed subsets of `X` with the
Wijsman topology of `d` is a Baire space for every compatible metric `d`. Then `X` is a Baire
space. Contrapositively, if `X` is not Baire, a nonempty open set of `X` is meagre, and a
compatible metric built from it makes the Wijsman hyperspace non-Baire.

The problem is Question 4.7 (posed by Zsilinszky) of J. Cao, Three open problems on the Wijsman
topology, Questions and Answers in General Topology 35 (2017), 49–58 (read). The survey records
the answer for almost locally separable `X` (Zsilinszky; Theorem 4.10 there; Zsilinszky's paper
was not read). No published source recording the general answer was found. The argument (a
compatible metric built from a meagre open set) was proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not claimed
as new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1835

/-- A metrizable space whose Wijsman hyperspaces are Baire for every compatible metric is itself a
Baire space. -/
theorem proved : CaoZsilinszkyAllWijsmanBaireImpliesBaire := by
  intro X t hmet hyp
  by_contra hX
  obtain ⟨m, htop, hnb⟩ := @TopologyByExample.OpenProblems.Solutions.TbeOp1835.exists_bad_metric X
    (TopologicalSpace.metrizableSpaceMetric X) hX
  exact hnb (hyp m htop)

end TopologyByExample.OpenProblems.Solutions.TbeOp1835

end
end _Consolidated_017

-- Source: TbeOp2247/Scale.lean
section _Consolidated_018

/-!
# A positive scale detected from a single game move

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2247

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2 Metric

variable {X Y : Type} [MetricSpace X] [MetricSpace Y]

/-- The Wijsman topology on the hyperspace, used locally in this file. -/
local instance instWijsmanScale : TopologicalSpace (VietorisHyperspace Y) :=
  wijsmanTopology Y

private theorem ball_bound (b : X × ℝ) (hb : 0 < b.2) :
    ∃ t : ℝ, 0 < t ∧ ∀ c : X × ℝ, ball b.1 b.2 ⊆ ball c.1 c.2 →
      ¬ (ball c.1 c.2).Subsingleton → t ≤ c.2 := by
  classical
  by_cases h : (ball b.1 b.2).Subsingleton
  · refine ⟨b.2 / 2, by positivity, fun c hsub hn ↦ ?_⟩
    by_contra! hl
    apply hn
    apply h.anti
    intro x hx
    have ha := hsub (mem_ball_self hb)
    rw [mem_ball] at hx ha ⊢
    linarith [dist_triangle_right x b.1 c.1]
  · obtain ⟨x, hx, y, hy, hxy⟩ := Set.not_subsingleton_iff.mp h
    refine ⟨dist x y / 2, by positivity [dist_pos.mpr hxy], fun c hsub _ ↦ ?_⟩
    have hx' := mem_ball.mp (hsub hx)
    have hy' := mem_ball.mp (hsub hy)
    linarith [dist_triangle_right x y c.1]

/-- A legal move bounds below the radii of all nonsingleton balls it forces. -/
theorem forced_scale (e : X ≃ₜ Y) {A : VietorisHyperspace Y} {U : Set (VietorisHyperspace Y)}
    (hU : IsOpen U) (hA : A ∈ U) :
    ∃ t : ℝ, 0 < t ∧ ∀ c : X × ℝ, (∀ F ∈ U, Hits e F (ball c.1 c.2)) →
      ¬ (ball c.1 c.2).Subsingleton → t ≤ c.2 := by
  classical
  let f := (frame_exists e hU hA zero_lt_one).some
  choose t ht hb using fun b : ↥f.balls ↦ ball_bound b.val (f.small b b.property).2.1
  let : Nonempty ↥f.balls := f.inhabited.to_subtype
  let J : Finset ℝ := Finset.univ.image t
  have hJ : J.Nonempty := Finset.univ_nonempty.image _
  refine ⟨J.min' hJ, ?_, fun c hf hn ↦ ?_⟩
  · obtain ⟨b, -, he⟩ := Finset.mem_image.mp (J.min'_mem hJ)
    exact he ▸ ht b
  · obtain ⟨b, hb', hsub⟩ := f.forces _ fun F h ↦ hf F (f.legal.2.2 h)
    let i : ↥f.balls := ⟨b, hb'⟩
    exact (J.min'_le _ (Finset.mem_image_of_mem t (Finset.mem_univ i))).trans (hb i c hsub hn)

/-- A neighborhood records a positive scale for its stationary reply. -/
def scale (e : X ≃ₜ Y) {A : VietorisHyperspace Y} {U : Set (VietorisHyperspace Y)}
    (hU : IsOpen U) (hA : A ∈ U) : ℝ := (forced_scale e hU hA).choose

/-- At a legal move, use ball radii at most half the detected scale. -/
def reply (e : X ≃ₜ Y) {A : VietorisHyperspace Y} {U : Set (VietorisHyperspace Y)}
    (hU : IsOpen U) (hA : A ∈ U) : Frame e A U (scale e hU hA / 2) :=
  (frame_exists e hU hA (half_pos (forced_scale e hU hA).choose_spec.1)).some

/-- A nonsingleton ball forced by the current open set bounds all new radii. -/
theorem reply_small (e : X ≃ₜ Y) {A : VietorisHyperspace Y} {U : Set (VietorisHyperspace Y)}
    (hU : IsOpen U) (hA : A ∈ U) (c : X × ℝ) (hf : ∀ F ∈ U, Hits e F (ball c.1 c.2))
    (hn : ¬ (ball c.1 c.2).Subsingleton) {b : X × ℝ} (hb : b ∈ (reply e hU hA).balls) :
    b.2 ≤ c.2 / 2 :=
  ((reply e hU hA).small _ hb).2.2.trans
    (div_le_div_of_nonneg_right ((forced_scale e hU hA).choose_spec.2 c hf hn) (by norm_num))

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2247

end
end _Consolidated_018

-- Source: TbeOp4123/Levels.lean
section _Consolidated_019

/-!
# Completing descending chains that start at later levels

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4123

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2 TbeOp2247 Metric

variable {X : Type} [MetricSpace X]

/-- The Wijsman topology on the hyperspace, used locally in this file. -/
local instance instWijsmanLevels : TopologicalSpace (VietorisHyperspace X) :=
  wijsmanTopology X

/-- Retain the members of a π-base sequence that admit a nested prefix. -/
def level (G : ℕ → Set (Set X)) : ℕ → Set (Set X)
  | 0 => G 0
  | n + 1 => {P | P ∈ G (n + 1) ∧ ∃ Q ∈ level G n, closure P ⊆ Q}

private theorem level_subset (G : ℕ → Set (Set X)) (n : ℕ) : level G n ⊆ G n := by
  cases n with
  | zero => exact Subset.rfl
  | succ n => exact fun _ h ↦ h.1

/-- Shrinking at each step leaves a π-base at every level. -/
theorem level_base (G : ℕ → Set (Set X)) (hG : ∀ n, PiBase (G n)) (n : ℕ) :
    PiBase (level G n) := by
  induction n with
  | zero => exact hG 0
  | succ n ih =>
    refine ⟨fun P h ↦ (hG _).1 P (level_subset G _ h), fun U ho hU ↦ ?_⟩
    obtain ⟨Q, hQ, hQU⟩ := ih.2 U ho hU
    obtain ⟨a, ha⟩ := (ih.1 Q hQ).2
    obtain ⟨K, hK, hc, hKQ⟩ := exists_mem_nhds_isClosed_subset ((ih.1 Q hQ).1.mem_nhds ha)
    obtain ⟨P, hP, hPK⟩ := (hG (n + 1)).2 (interior K) isOpen_interior
      ⟨a, mem_interior_iff_mem_nhds.mpr hK⟩
    have sub := hPK.trans interior_subset
    exact ⟨P, ⟨hP, Q, hQ, (closure_minimal sub hc).trans hKQ⟩, sub.trans (hKQ.trans hQU)⟩

/-- A chain beginning at a later level can be prefixed to invoke pseudocompleteness. -/
theorem tail_meets (G : ℕ → Set (Set X))
    (comp : ∀ p : ℕ → Set X, (∀ j, p j ∈ G j) → (∀ j, closure (p (j + 1)) ⊆ p j) →
      (⋂ j, p j).Nonempty)
    (n : ℕ) (p : ℕ → Set X) (hp : ∀ j, p j ∈ level G (n + j))
    (hsub : ∀ j, closure (p (j + 1)) ⊆ p j) : (⋂ j, p j).Nonempty := by
  induction n generalizing p with
  | zero => exact comp p (fun j ↦ level_subset G j (by simpa only [zero_add] using hp j)) hsub
  | succ n ih =>
    obtain ⟨Q, hQ, hcl⟩ := (hp 0).2
    let q (j : ℕ) : Set X := Nat.casesOn j Q p
    have hq (j : ℕ) : q j ∈ level G (n + j) := by
      cases j with
      | zero => exact hQ
      | succ j => simpa only [Nat.succ_add, Nat.add_succ] using hp j
    have hn (j : ℕ) : closure (q (j + 1)) ⊆ q j := by
      cases j with
      | zero => exact hcl
      | succ j => exact hsub j
    obtain ⟨x, hx⟩ := ih q hq hn
    exact ⟨x, mem_iInter.mpr fun j ↦ mem_iInter.mp hx (j + 1)⟩

/-- Points that belong to some finite test at every sufficiently late level. -/
@[expose] def persistent (B : ℕ → Finset (Set X)) : Set X :=
  {x | ∀ᶠ j in atTop, ∃ P ∈ B j, x ∈ P}

/-- Every initial test meets the persistent points. -/
theorem persistent_hits (G : ℕ → Set (Set X))
    (comp : ∀ p : ℕ → Set X, (∀ j, p j ∈ G j) → (∀ j, closure (p (j + 1)) ⊆ p j) →
      (⋂ j, p j).Nonempty)
    (B : ℕ → Finset (Set X)) (hb : ∀ n, ∀ P ∈ B n, P ∈ level G n)
    (hs : ∀ n, ∀ P ∈ B n, ∃ Q ∈ B (n + 1), closure Q ⊆ P) (n : ℕ) (P : Set X) (hP : P ∈ B n) :
    (persistent B ∩ P).Nonempty := by
  classical
  choose next hn hsub using hs
  let path (j : ℕ) : ↥(B (n + j)) := Nat.rec (motive := fun k ↦ ↥(B (n + k)))
    ⟨P, hP⟩ (fun k a ↦ ⟨next _ _ a.property, hn _ _ a.property⟩) j
  obtain ⟨x, hx⟩ := tail_meets G comp n (fun j ↦ (path j).val)
    (fun j ↦ hb _ _ (path j).property) (fun j ↦ hsub _ _ (path j).property)
  refine ⟨x, eventually_atTop.mpr ⟨n, fun m hm ↦ ?_⟩, mem_iInter.mp hx 0⟩
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hm
  exact ⟨_, (path j).property, mem_iInter.mp hx j⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp4123

end
end _Consolidated_019

-- Source: TbeOp3489.lean
section _Consolidated_020

/-!
# TBE-OP-3489: nearly metacompact on a fixed dense set does not force compactness

We disprove `QagtPartQ2.TartirNearlyMetacompactOnDenseCountablyCompactIsCompact`. The
countably compact Hausdorff space of `TbeOp2252` (a refinement of a product of cubes) is nearly
metacompact on one dense set, the points whose first coordinate has finite support, for every
open cover, and it is not compact. The space is Hausdorff but not regular, which the question as
stated allows. The construction was proposed by OpenAI's Codex; no published source recording
this answer was found. It is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of Lucas
Wiman (lucaswiman), as a corollary of a construction written by OpenAI's Codex (GPT-6.2 Astra);
the proof was checked by Claude agents and by Lean.
-/

public section

open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3489

/-- A countably compact Hausdorff space nearly metacompact on a fixed dense set need not be
compact. -/
theorem disproved : ¬ TartirNearlyMetacompactOnDenseCountablyCompactIsCompact := by
  intro h
  obtain ⟨Y, _, hT2, hcc, hD, hnc⟩ := TbeOp2252.exists_nearlyMetacompactOn_not_compactSpace
  exact hnc (h Y hT2 hcc hD)

end TopologyByExample.OpenProblems.Solutions.TbeOp3489

end
end _Consolidated_020

-- Source: TbeOp2848/TransversalConjugacy.lean
section _Consolidated_021

/-!
# Conjugacy by clopen fundamental domains

Matching two clopen transversals and then extending the match along integer iterates conjugates
the actions. The clopen absorption argument supplies the match.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2848

open Function Set Topology

/-- Match the fundamental domains of a homeomorphism and a translation using clopen copies. -/
theorem conjugate_of_transversals (G : AddSubgroup ℝ) (f : G ≃ₜ G) (F : Set G)
    (hF : IsClopen F) (hf : Bijective (fun p : ℤ × F => (f ^ p.1) p.2.val)) (a : G)
    (B : Set G) (hB : IsClopen B) (hb : Bijective (fun p : ℤ × B => p.2.val + p.1 • a))
    (hc : ∀ V : Set G, IsOpen V → V.Nonempty → ∃ g : ℕ × B → G,
      IsOpenEmbedding g ∧ IsClosed (range g) ∧ range g ⊆ V) :
    ∃ t : G ≃ₜ G, ∀ x, t (f x) = t x + a := by
  classical
  let orbit (p : ℤ × F) := (f ^ p.1) p.2.val
  let shift (p : ℤ × B) := p.2.val + p.1 • a
  have h₁ : IsOpenEmbedding orbit := openEmbedding_of_slices orbit hf.1 fun n =>
    (f ^ n).isOpenEmbedding.comp hF.isOpen.isOpenEmbedding_subtypeVal
  have h₂ : IsOpenEmbedding shift := openEmbedding_of_slices shift hb.1 fun n =>
    (Homeomorph.addRight (n • a)).isOpenEmbedding.comp hB.isOpen.isOpenEmbedding_subtypeVal
  let eF := (Equiv.ofBijective orbit hf).toHomeomorphOfContinuousOpen h₁.continuous h₁.isOpenMap
  let eB := (Equiv.ofBijective shift hb).toHomeomorphOfContinuousOpen h₂.continuous h₂.isOpenMap
  let index := Homeomorph.ofDiscrete Equiv.intEquivNat.symm
  let tiles := (index.prodCongr (Homeomorph.refl B)).trans eB
  obtain ⟨p, _⟩ := hf.surjective 0
  obtain ⟨q, _⟩ := hb.surjective 0
  obtain ⟨g, hg, hg', hgF⟩ := hc F hF.isOpen ⟨p.2, p.2.property⟩
  obtain ⟨k, hk, hk', hkB⟩ := hc B hB.isOpen ⟨q.2, q.2.property⟩
  let b := (clopenCopyOfTiles tiles hF g hg hg' hgF).trans
    (clopenCopyOfTiles tiles hB k hk hk' hkB).symm
  let t := eF.symm.trans (((Homeomorph.refl ℤ).prodCongr b).trans eB)
  refine ⟨t, fun x => ?_⟩
  have hcoord (n : ℤ) (y : F) : t (eF (n, y)) = shift (n, b y) := by
    simp only [Homeomorph.trans_apply, Homeomorph.symm_apply_apply, Homeomorph.coe_prodCongr,
        Homeomorph.refl_apply, Prod.map_apply, id_eq, Equiv.toHomeomorphOfContinuousOpen_apply,
        Equiv.ofBijective_apply, t, eB]
  obtain ⟨⟨n, y⟩, rfl⟩ := eF.surjective x
  have step : f (eF (n, y)) = eF (n + 1, y) := by
    change f ((f ^ n) _) = (f ^ (n + 1)) _
    rw [add_comm n 1, zpow_add, zpow_one, Homeomorph.mul_apply]
  rw [step, hcoord, hcoord]
  simp only [add_zsmul, one_smul, add_assoc, shift]

end TopologyByExample.OpenProblems.Solutions.TbeOp2848

end
end _Consolidated_021

-- Source: TbeOp2849/Universal.lean
section _Consolidated_022

/-!
# The universal `ℕ`-valued submeasure is universal and ultrahomogeneous

The submeasure `univSubmeasure` built in `TbeOp2849.Limit` satisfies the catalogue predicate
`IsFraisseUniversalNatSubmeasure`: every finite `ℕ`-valued submeasure embeds into it (forth steps
from the empty partial bijection), and every isomorphism between finite substructures extends to
an automorphism (back and forth).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Finset
open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2849

/-- A submeasure on the finite subsets of `Fin n`, transported to the finite subsets of `ℕ`. -/
def finTransport {n : ℕ} (φ : Finset (Fin n) → ℕ) (C : Finset ℕ) : ℕ :=
  φ (univ.filter fun i => i.val ∈ C)

lemma isSubmeasure_finTransport {n : ℕ} {φ : Finset (Fin n) → ℕ} (h0 : φ ∅ = 0)
    (hm : ∀ A B, A ⊆ B → φ A ≤ φ B) (hs : ∀ A B, φ (A ∪ B) ≤ φ A + φ B) :
    IsSubmeasure (finTransport φ) := by
  refine ⟨by simpa [finTransport] using h0, fun A B hAB => hm _ _ ?_, fun A B => ?_⟩
  · exact monotone_filter_right _ fun _ _ h => hAB h
  · have : (univ.filter fun i : Fin n => i.val ∈ A ∪ B) =
        (univ.filter fun i : Fin n => i.val ∈ A) ∪ univ.filter fun i => i.val ∈ B := by
      rw [← filter_or]
      simp only [mem_union]
    simp only [finTransport, this]
    exact hs _ _

lemma good_empty (μ ν : Finset ℕ → ℕ) (hμ : μ ∅ = 0) (hν : ν ∅ = 0) : Good μ ν ∅ := by
  refine ⟨by simp, by simp, fun s hs => ?_⟩
  rw [subset_empty.1 hs]
  simp only [image_empty, hμ, hν]

/-- The universal submeasure is universal for finite `ℕ`-valued submeasures. -/
theorem univSubmeasure_universal (n : ℕ) (φ : Finset (Fin n) → ℕ) (h0 : φ ∅ = 0)
    (hm : ∀ A B, A ⊆ B → φ A ≤ φ B) (hs : ∀ A B, φ (A ∪ B) ≤ φ A + φ B) :
    ∃ e : Fin n ↪ ℕ, ∀ (A : Finset (Fin n)) (B : Finset ℕ),
      (B : Set ℕ) = e '' (A : Set (Fin n)) → univSubmeasure B = φ A := by
  classical
  have hμ := isSubmeasure_finTransport h0 hm hs
  have hP : ∀ k, ∃ P, Good (finTransport φ) univSubmeasure P ∧ range k ⊆ P.image Prod.fst := by
    intro k
    induction k with
    | zero => exact ⟨∅, good_empty _ _ hμ.1 univSubmeasure_empty, by simp⟩
    | succ k ih =>
      obtain ⟨P, hP, hk⟩ := ih
      by_cases hkP : k ∈ P.image Prod.fst
      · refine ⟨P, hP, ?_⟩
        rw [range_add_one]
        exact insert_subset hkP hk
      · obtain ⟨y, hy⟩ := good_forth hμ hasExtension_univSubmeasure hP hkP
        refine ⟨_, hy, ?_⟩
        rw [range_add_one]
        refine insert_subset (mem_image.2 ⟨(k, y), mem_insert_self _ _, rfl⟩) ?_
        exact hk.trans (image_subset_image (subset_insert _ _))
  obtain ⟨P, hP, hdom⟩ := hP n
  have hex : ∀ i : Fin n, ∃ y, (i.val, y) ∈ P := fun i => by
    obtain ⟨q, hq, he⟩ := mem_image.1 (hdom (mem_range.2 i.isLt))
    exact ⟨q.2, he ▸ hq⟩
  choose f hf using hex
  have finj : Function.Injective f := fun i j hij => by
    have := hP.2.1 (mem_coe.2 (hf i)) (mem_coe.2 (hf j)) (by simp only [hij])
    exact Fin.ext (congrArg Prod.fst this)
  refine ⟨⟨f, finj⟩, fun A B hB => ?_⟩
  have hBA : B = A.image f := by
    apply coe_injective
    rw [hB, coe_image]
    rfl
  set s := A.image fun i => (i.val, f i)
  have hs : s ⊆ P := by
    intro q hq
    obtain ⟨i, -, rfl⟩ := mem_image.1 hq
    exact hf i
  have := hP.2.2 s hs
  simp only [s, image_image, Function.comp_def] at this
  rw [hBA, ← this]
  simp only [finTransport]
  congr 1
  ext i
  simp only [mem_image, Fin.val_inj, exists_eq_right, subset_univ, filter_mem_eq_of_subset]

/-- The universal submeasure is ultrahomogeneous. -/
theorem univSubmeasure_homogeneous (n : ℕ) (e₁ e₂ : Fin n ↪ ℕ)
    (h : ∀ (A : Finset (Fin n)) (B₁ B₂ : Finset ℕ),
      (B₁ : Set ℕ) = e₁ '' (A : Set (Fin n)) →
      (B₂ : Set ℕ) = e₂ '' (A : Set (Fin n)) → univSubmeasure B₁ = univSubmeasure B₂) :
    ∃ σ : Equiv.Perm ℕ,
      (∀ F G : Finset ℕ, (G : Set ℕ) = σ '' (F : Set ℕ) → univSubmeasure G = univSubmeasure F) ∧
      ∀ i : Fin n, σ (e₁ i) = e₂ i := by
  classical
  set P₀ := (univ : Finset (Fin n)).image fun i => (e₁ i, e₂ i)
  have hgood : Good univSubmeasure univSubmeasure P₀ := by
    refine ⟨?_, ?_, fun s hs => ?_⟩
    · rintro _ hp _ hq he
      simp only [P₀, coe_image, coe_univ, Set.image_univ, Set.mem_range] at hp hq
      obtain ⟨i, rfl⟩ := hp
      obtain ⟨j, rfl⟩ := hq
      rw [e₁.injective he]
    · rintro _ hp _ hq he
      simp only [P₀, coe_image, coe_univ, Set.image_univ, Set.mem_range] at hp hq
      obtain ⟨i, rfl⟩ := hp
      obtain ⟨j, rfl⟩ := hq
      rw [e₂.injective he]
    · set A := (univ : Finset (Fin n)).filter fun i => (e₁ i, e₂ i) ∈ s
      have hsA : s = A.image fun i => (e₁ i, e₂ i) := by
        ext q
        simp only [A, mem_image, mem_filter, mem_univ, true_and]
        constructor
        · intro hq
          obtain ⟨i, -, rfl⟩ := mem_image.1 (hs hq)
          exact ⟨i, hq, rfl⟩
        · rintro ⟨i, hi, rfl⟩
          exact hi
      rw [hsA, image_image, image_image]
      exact h A _ _ (by rw [coe_image]; rfl) (by rw [coe_image]; rfl)
  obtain ⟨σ, hσ, hσP⟩ :=
    exists_perm_of_good isSubmeasure_univSubmeasure hasExtension_univSubmeasure hgood
  refine ⟨σ, fun F G hG => ?_, fun i => hσP _ (mem_image.2 ⟨i, mem_univ _, rfl⟩)⟩
  have : G = F.image σ := by
    apply coe_injective
    rw [hG, coe_image]
  rw [this, hσ]

theorem isFraisseUniversalNatSubmeasure_univSubmeasure :
    IsFraisseUniversalNatSubmeasure univSubmeasure :=
  ⟨⟨univSubmeasure_empty, fun _ _ h => univSubmeasure_mono h, univSubmeasure_union⟩,
    univSubmeasure_universal, univSubmeasure_homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2849

end
end _Consolidated_022

-- Source: TbeOp2248/Transfer.lean
section _Consolidated_023

/-!
# Complete metrizability detected by a family of distance probes

The singleton embedding is G-delta for the specially chosen metric. A winning strong
Choquet strategy on its hyperspace therefore implies completeness of the target subspace.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

/-- When all compatible Wijsman hyperspaces are strongly Choquet, any closed subspace
admitting enough disjoint discrete probes is completely metrizable. -/
theorem complete_target {X : Type} [old : MetricSpace X] {P Y : Set X}
    (hP : IsClosed P) (hY : IsClosed Y) (hd : Disjoint Y P) [DiscreteTopology P]
    (c : P → Y) (hc : DenseRange c)
    (h : ∀ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace =
        old.toUniformSpace.toTopologicalSpace →
      @QagtPartQ2.IsStronglyChoquet (@VietorisHyperspace X m.toUniformSpace.toTopologicalSpace)
        (@QagtPartQ2.wijsmanTopology X m)) :
    IsCompletelyMetrizableSpace Y := by
  obtain ⟨m, hm, hu, hl⟩ := exists_probe_metric hP hY hd c
  let D := @dist X m.toDist
  have hD (p : X) : @Continuous X ℝ old.toUniformSpace.toTopologicalSpace _ (D p) := by
    rw [← hm]
    exact continuous_const.dist continuous_id
  have hn (p x : X) : 0 ≤ D p x := @dist_nonneg X m.toPseudoMetricSpace p x
  obtain ⟨f, he, hr⟩ := @singleton_target X old Y P hY c hc D hD hn hu hl
  let _ := old
  let m' := @MetricSpace.replaceTopology X old.toUniformSpace.toTopologicalSpace m hm.symm
  have ch := h m' rfl
  exact complete_of_stronglyChoquet
    (@stronglyChoquet_of_embedding Y (VietorisHyperspace X) _ (distanceTopology D) f he hr ch)

end TopologyByExample.OpenProblems.Solutions.TbeOp2248

end
end _Consolidated_023

-- Source: TbeOp3889.lean
section _Consolidated_024

/-!
# TBE-OP-3889: monotonically retractable spaces with a small diagonal are cosmic

We prove `proved : TkachukMonotonicallyRetractableSmallDiagonalCosmic`, a positive answer to
Problem 47 of Tkachuk's survey *Sixteen years of C_p-theory* (Questions and Answers in General
Topology 35 (2017), p. 28), attributed there to Rojas-Hernández: every monotonically retractable
space with a small diagonal has a countable network. The argument is in ZFC.

Suppose `X` has no countable network. Closing off a countable set `C` under the networks of
countably many given retractions `r(Aᵢ)` and using continuity of the network assignment on
increasing unions, `r(C)` is not the identity, and any pair `x ≠ r(C) x` is identified by every
`r(Aᵢ)` (`TbeOp3889.exists_pair`). Recursion along `ω₁` gives pairs `p_α` off the diagonal
identified by every `r(B_β)`, `β ≤ α`, where `B_β` is the set of coordinates of earlier pairs; the
pairs are distinct because `r(B_α)` fixes earlier coordinates. For an uncountable set `T` of
these pairs, a closing-off argument gives `δ` such that every rectangle of members of the network
of `r(B_δ)` meeting `T` meets it below `δ`; for `p_α ∈ T` with `α ≥ δ`, whose coordinates have a
common image `z` under `r(B_δ)`, this puts `(z, z)` in the closure of `T`, contradicting the small
diagonal.

The argument and its formalization were found by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean. No published source recording this answer was found; the
result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3889

variable {X : Type} [TopologicalSpace X] {s : Scheme X}

private theorem next_stage (F : PairFamily s) (T : Set (X × X)) (α : OmegaOne) :
    ∃ δ > α, ∀ M ∈ s.net (before F.p α), ∀ N ∈ s.net (before F.p α),
      (∃ i, F.p i ∈ T ∩ (M ×ˢ N)) → ∃ i < δ, F.p i ∈ T ∩ (M ×ˢ N) := by
  classical
  let B := s.net (before F.p α)
  let J := {j : B × B // ∃ i, F.p i ∈ T ∩ (j.1.val ×ˢ j.2.val)}
  let pick (j : J) := j.property.choose
  let : Countable B := (s.count (before F.p α) (endpoints_count _)).to_subtype
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range pick)
  obtain ⟨δ, hδ⟩ := exists_gt (max α b)
  refine ⟨δ, (le_max_left ..).trans_lt hδ, ?_⟩
  intro M hm N hn h
  let j : J := ⟨(⟨M, hm⟩, ⟨N, hn⟩), h⟩
  exact ⟨pick j, (hb (mem_range_self j)).trans_lt ((le_max_right ..).trans_lt hδ),
    j.property.choose_spec⟩

private theorem reflection (F : PairFamily s) (T : Set (X × X)) :
    ∃ δ, ∀ M ∈ s.net (before F.p δ), ∀ N ∈ s.net (before F.p δ),
      (∃ i, F.p i ∈ T ∩ (M ×ˢ N)) → ∃ i < δ, F.p i ∈ T ∩ (M ×ˢ N) := by
  choose f hf hstep using next_stage F T
  let g (n : ℕ) := f^[n] ⊥
  have gs (n) : g (n+1) = f (g n) := iterate_succ_apply' ..
  have inc : Monotone g := monotone_nat_of_le_succ fun n => (gs n) ▸ (hf _).le
  have bd := OmegaOne.bddAbove_of_countable (countable_range g)
  let δ := ⨆ n, g n
  have leδ (n) : g n ≤ δ := le_ciSup bd n
  have eqn : before F.p δ = ⋃ n, before F.p (g n) := by
    apply Subset.antisymm _ (iUnion_subset fun n => before_mono F.p (leδ n))
    intro x hx
    rcases hx with ⟨i, rfl⟩ | ⟨i, rfl⟩
    · obtain ⟨n, hn⟩ := (lt_ciSup_iff bd).mp i.property
      exact mem_iUnion.mpr ⟨n, (mem_before F.p hn).1⟩
    · obtain ⟨n, hn⟩ := (lt_ciSup_iff bd).mp i.property
      exact mem_iUnion.mpr ⟨n, (mem_before F.p hn).2⟩
  have hnet : s.net (before F.p δ) = ⋃ n, s.net (before F.p (g n)) := by
    rw [eqn]
    exact s.unions _ ((before_mono F.p).comp inc) (fun _ => endpoints_count _)
  refine ⟨δ, ?_⟩
  intro M hM N hN hh
  obtain ⟨m, hm⟩ := mem_iUnion.mp (hnet ▸ hM)
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hnet ▸ hN)
  let k := max m n
  have push {j : ℕ} (hj : j ≤ k) : s.net (before F.p (g j)) ⊆ s.net (before F.p (g k)) :=
    s.mono _ _ (endpoints_count _) (endpoints_count _) (before_mono F.p (inc hj))
  obtain ⟨i, hi, hp⟩ := hstep (g k) M (push (le_max_left ..) hm) N (push (le_max_right ..) hn) hh
  exact ⟨i, hi.trans_le ((gs k) ▸ leδ (k+1)), hp⟩

private theorem diagonal_cluster (F : PairFamily s) (T : Set (X × X)) (ht : T ⊆ range F.p)
    (hunc : ¬ T.Countable) : ∃ z, (z, z) ∈ closure T := by
  obtain ⟨δ, hδ⟩ := reflection F T
  have hex : ∃ α ≥ δ, F.p α ∈ T := by
    by_contra! h
    apply hunc
    refine ((OmegaOne.countable_Iio δ).image F.p).mono ?_
    intro p hp
    obtain ⟨α, rfl⟩ := ht hp
    exact ⟨α, lt_of_not_ge fun hle => h α hle hp, rfl⟩
  obtain ⟨α, hα, hT⟩ := hex
  let A := before F.p δ
  have hA : A.Countable := endpoints_count _
  have he := F.collapse α δ hα
  refine ⟨s.r A (F.p α).1, mem_closure_iff.mpr ?_⟩
  intro W hW hw
  obtain ⟨U, V, hu, hv, hz, hz', huv⟩ := isOpen_prod_iff.mp hW _ _ hw
  obtain ⟨M, hm, hxm, hmu⟩ := s.refines A hA _ U hu hz
  obtain ⟨N, hn, hyn, hnv⟩ := s.refines A hA _ V hv (he ▸ hz')
  obtain ⟨i, hi, ht', hM, hN⟩ := hδ M hm N hn ⟨α, hT, hxm, hyn⟩
  obtain ⟨h₁, h₂⟩ := mem_before F.p hi
  have hU := hmu (mem_image_of_mem _ hM)
  have hV := hnv (mem_image_of_mem _ hN)
  rw [s.fixes A hA _ h₁] at hU
  rw [s.fixes A hA _ h₂] at hV
  exact ⟨F.p i, huv ⟨hU, hV⟩, ht'⟩

/-- A monotonically retractable space with a small diagonal has a countable network. -/
theorem proved : QagtPartQ2.TkachukMonotonicallyRetractableSmallDiagonalCosmic := by
  rintro X _ ⟨hT, r, net, h, hm, hu⟩ hsmall
  let := hT
  let s : Scheme X := {
    r := r, net := net, cont := fun A hc => (h A hc).1,
    fixes := fun A hc x hx => by
      obtain ⟨y, rfl⟩ := (h A hc).2.2.1 hx
      exact (h A hc).2.1 y
    count := fun A hc => (h A hc).2.2.2.1
    refines := fun A hc => (h A hc).2.2.2.2
    mono := hm, unions := hu }
  by_contra hn
  obtain ⟨F⟩ := family_exists (s := s) hn
  have hunc : ¬ (range F.p).Countable := by
    intro hc
    exact not_countable_univ (by simpa only [preimage_range] using hc.preimage F.injective)
  obtain ⟨T, ht, hT', hoff⟩ := hsmall (range F.p) hunc (by rintro _ ⟨i, rfl⟩; exact F.ne i)
  obtain ⟨z, hz⟩ := diagonal_cluster F T ht hT'
  exact hoff _ hz rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp3889

end
end _Consolidated_024

-- Source: TbeOp4658.lean
section _Consolidated_025

/-!
# TBE-OP-4658: the `Z`-compact-open topology can differ from the compact-open topology

We prove `GeorgiouExistsZCompactOpenDistinctCompactOpen` (Question 3.1 of D. Georgiou, A. Megaritis
and K. Papadopoulos, arXiv:1710.06878, read directly; QAGT 32 (2014)): there are spaces `Y` and `Z`
with `t_co^Z ≠ t_co` on `C(Y, Z)`. Take `Z = Bool` and for `Y` the Cantor space refined by the
cocountable topology (`GeorgiouZCompact.CantorCocountable`): its compact sets are finite, but the
whole space is `Bool`-compact, since its clopen sets are clopen in the Cantor space.

No published source recording this answer was found. The argument is the agents' own; it is not
claimed to be new, may well be known or folklore, and has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4658

open TopologyByExample.OpenProblems.QagtPartQ2 GeorgiouZCompact

/-- **TBE-OP-4658** holds: on `C(CantorCocountable, Bool)` the `Bool`-compact-open topology is
not the compact-open topology. -/
theorem proved : GeorgiouExistsZCompactOpenDistinctCompactOpen :=
  ⟨CantorCocountable, Bool, inferInstance, inferInstance,
    zCompactOpenTopology_ne (fun _ hW => isOpen_cantor_of_mem_zOpenSets_bool hW)
      (isOpen_discrete {true}) (b := false) (by decide)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4658

end
end _Consolidated_025

-- Source: TbeOp4759.lean
section _Consolidated_026

/-!
# TBE-OP-4759: `t_co ≠ t_co^{0,1}` can hold on `C(Y, {0, 1})`

Question 10(i) of D. Georgiou, A. Megaritis and K. Papadopoulos (arXiv:1710.06878, read directly;
QAGT 32 (2014)) asks, for an arbitrary space `Y` and the discrete space `Z = {0, 1}`, whether the
relation `t_co ≠ t_co^Z` on `C(Y, Z)` is true or false. The catalogue reads this as asking whether
the relation can hold, and we prove `GeorgiouTwoPointDiscreteCompactOpenDiffers`: it does for the
Cantor space refined by the cocountable topology (`GeorgiouZCompact.CantorCocountable`), whose
compact sets are finite although the whole space is `Bool`-compact. The relation does not hold for
every `Y`: for discrete `Y` the two topologies agree (`not_forall`, from
`GeorgiouZCompact.zCompactOpenTopology_eq_of_discrete`), so the answer depends on `Y`.

No published source recording this answer was found. The argument is the agents' own; it is not
claimed to be new, may well be known or folklore, and has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4759

open TopologyByExample.OpenProblems.QagtPartQ2 GeorgiouZCompact

/-- **TBE-OP-4759** holds: on `C(CantorCocountable, Bool)` the `Bool`-compact-open topology is
not the compact-open topology. -/
theorem proved : GeorgiouTwoPointDiscreteCompactOpenDiffers :=
  ⟨CantorCocountable, inferInstance,
    zCompactOpenTopology_ne (fun _ hW => isOpen_cantor_of_mem_zOpenSets_bool hW)
      (isOpen_discrete {true}) (b := false) (by decide)⟩

/-- The universal reading of Question 10(i) fails: for the discrete space `Bool` the two
topologies on `C(Bool, Bool)` agree. -/
theorem not_forall :
    ¬ ∀ (Y : Type) [TopologicalSpace Y], zCompactOpenTopology Y Bool ≠ ContinuousMap.compactOpen :=
  fun h => h Bool (zCompactOpenTopology_eq_of_discrete Bool (isOpen_discrete {true})
    (b := false) (by decide))

end TopologyByExample.OpenProblems.Solutions.TbeOp4759

end
end _Consolidated_026

-- Source: TbeOp4796.lean
section _Consolidated_027

/-!
# TBE-OP-4796: `t_co ≠ t_co^Z` can hold for `Z` a convergent sequence

Question 11(i) of D. Georgiou, A. Megaritis and K. Papadopoulos (arXiv:1710.06878, read directly;
QAGT 32 (2014)) asks, for an arbitrary space `Y` and `Z = {0, 1, 1/2, 1/3, …}` (a convergent
sequence with its limit, here `OnePoint ℕ`), whether the relation `t_co ≠ t_co^Z` on `C(Y, Z)` is
true or false. The catalogue reads this as asking whether the relation can hold, and we prove
`GeorgiouConvergentSequenceCompactOpenDiffers`: it does for the Cantor space refined by the
cocountable topology (`GeorgiouZCompact.CantorCocountable`). Its `OnePoint ℕ`-open sets are open in
the Cantor space, so the whole space is `OnePoint ℕ`-compact, while its compact sets are finite. The
relation does not hold for every `Y`: for discrete `Y` the two topologies agree (`not_forall`).

No published source recording this answer was found. The argument is the agents' own; it is not
claimed to be new, may well be known or folklore, and has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4796

open TopologyByExample.OpenProblems.QagtPartQ2 GeorgiouZCompact

/-- The point `0` of `OnePoint ℕ` is isolated. -/
theorem isOpen_singleton_zero : IsOpen ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  simpa only [Set.image_singleton] using OnePoint.isOpen_image_coe.2 (isOpen_discrete ({0} : Set ℕ))

/-- **TBE-OP-4796** holds: on `C(CantorCocountable, OnePoint ℕ)` the `OnePoint ℕ`-compact-open
topology is not the compact-open topology. -/
theorem proved : GeorgiouConvergentSequenceCompactOpenDiffers :=
  ⟨CantorCocountable, inferInstance,
    zCompactOpenTopology_ne (fun _ hW => isOpen_cantor_of_mem_zOpenSets_onePoint hW)
      isOpen_singleton_zero (b := ((1 : ℕ) : OnePoint ℕ)) (by simp)⟩

/-- The universal reading of Question 11(i) fails: for the discrete space `Bool` the two
topologies on `C(Bool, OnePoint ℕ)` agree. -/
theorem not_forall :
    ¬ ∀ (Y : Type) [TopologicalSpace Y],
      zCompactOpenTopology Y (OnePoint ℕ) ≠ ContinuousMap.compactOpen :=
  fun h => h Bool (zCompactOpenTopology_eq_of_discrete Bool isOpen_singleton_zero
    (b := ((1 : ℕ) : OnePoint ℕ)) (by simp))

end TopologyByExample.OpenProblems.Solutions.TbeOp4796

end
end _Consolidated_027

-- Source: TbeOp4659.lean
section _Consolidated_028

/-!
# TBE-OP-4659: Existence of spaces `Y, Z` with `t_1^Z ≠ t_Is` on `C(Y, Z)`

We prove `TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouExistsZIsbellDistinctIsbell`,
answering Question 3.2 of Georgiou, Megaritis and Papadopoulos (*Questions and Answers in General
Topology* 32 (2014), p. 31) affirmatively as an immediate consequence of `TbeOp4760` (with
`Z = Bool`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4659

/-- **TBE-OP-4659** holds: taking `Z = Bool` and `Y = ZTopologyCounterexample.Space` gives
`zIsbellTopology Y Z ≠ stdIsbellTopology Y Z`. -/
theorem proved :
    TopologyByExample.OpenProblems.QagtPartQ2.GeorgiouExistsZIsbellDistinctIsbell := by
  obtain ⟨Y, tY, h⟩ := TbeOp4760.proved
  exact ⟨Y, Bool, tY, inferInstance, h⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4659

end
end _Consolidated_028

-- Source: TbeOp0809/Blocks.lean
section _Consolidated_029

/-!
# Normality forbids uncountably many isolated infinite blocks

Each block can be detected by one probe with a gap to the other blocks. Pairing
blocks gives two disjoint closed families. A separation would force continuum many
branches to be discrete in the closure of a countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0809

open Set Metric Topology TopologicalSpace Function

noncomputable section


/-- Two blocks for each index. -/
abbrev Cell := O × Bool × ℕ

variable {X : Type} [MetricSpace X] {f : Spaced Cell X}

/-- Each block lies inside its own inner trace and no other block touches the outer one. -/
@[expose] def Detect (f : Spaced Cell X) : Prop :=
  ∀ i v, ∃ p : Probe X, (∀ n, (i, v, n) ∈ near f p) ∧
    ∀ j w n, (j, w, n) ∈ trace f p → i = j ∧ v = w

private def Hits (A : Spot f) := ∀ i v, ∃ n, (i, v, n) ∈ A.s

private theorem closed_hits (det : Detect f) : IsClosed {A : Spot f | Hits A} := by
  refine closed_all fun i ↦ closed_all fun v ↦ ?_
  obtain ⟨p, h, k⟩ := det i v
  have eq : {A : Spot f | ∃ n, (i, v, n) ∈ A.s} =
      {A | infDist p.x (f.pt '' A.s) ≤ p.r} := by
    ext A
    constructor
    · rintro ⟨n, hn⟩
      exact (infDist_le_dist_of_mem (mem_image_of_mem f.pt hn)).trans (h n)
    · intro hl
      obtain ⟨_, ⟨⟨j, w, n⟩, hj, rfl⟩, hd⟩ :=
        (infDist_lt_iff (A.ne.image f.pt)).mp (lt_of_le_of_lt hl p.gap)
      obtain ⟨rfl, rfl⟩ := k j w n hd
      exact ⟨n, hj⟩
  rw [eq]
  exact isClosed_le (spot_cont _) continuous_const

private def tag (A : Spot f) (i : O) (v : Bool) : Prop :=
  if v then (i, true, 0) ∉ A.s else (i, true, 0) ∈ A.s

private def Family (f : Spaced Cell X) (v : Bool) : Set (Spot f) :=
  {A | Hits A ∧ ∀ i j, i ≠ j → ∀ k, tag A i v → tag A j v →
    (i, v, k) ∈ A.s → (j, v, k) ∉ A.s}

private theorem closed_family (det : Detect f) (v : Bool) : IsClosed (Family f v) := by
  have ht (i : O) : IsClosed {A : Spot f | ¬tag A i v} := by
    cases v
    · exact closed_miss _
    · simpa only [tag, ↓reduceIte, not_not] using (closed_bit (f := f) (i, true, 0))
  refine closed_and (closed_hits det) (closed_all fun i ↦ closed_all fun j ↦
    closed_all fun _ ↦ closed_all fun k ↦ ?_)
  exact closed_imp (ht i) (closed_imp (ht j) (closed_imp (closed_miss _) (closed_miss _)))

private theorem tags_countable {v : Bool} {A : Spot f} (h : A ∈ Family f v) :
    {i | tag A i v}.Countable := by
  choose g hg using fun i : {i | tag A i v} ↦ h.1 i v
  refine Set.countable_iff_exists_injective.mpr ⟨g, ?_⟩
  intro i j he
  apply Subtype.ext
  by_contra hn
  exact h.2 _ _ hn _ i.property j.property (hg i) (he.symm ▸ hg j)

private theorem disjoint_family (f : Spaced Cell X) :
    Disjoint (Family f true) (Family f false) := by
  apply disjoint_left.mpr
  intro A ha hb
  apply not_countable_univ (α := O)
  apply Countable.mono _ ((tags_countable ha).union (tags_countable hb))
  intro i _
  exact or_iff_not_imp_left.mpr (by simp [tag])

/-- At two successive stages the choices use opposite values of a single bit. -/
private def bit (b : Branch) (n : ℕ) : Bool :=
  if n % 2 = 0 then b (n / 2) else !(b (n / 2))

private theorem bit_det {b c : Branch} (h : ∀ n, bit b n = true → bit c n = true) :
    b = c := by
  funext n
  have h₁ := h (2*n)
  have h₂ := h (2*n+1)
  have hy : (2*n+1) / 2 = n := by omega
  simp only [bit, Nat.mul_mod_right, ↓reduceIte, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
      mul_div_cancel_left₀, Nat.mul_add_mod_self_left, Nat.mod_succ, one_ne_zero, hy,
      Bool.not_eq_eq_eq_not, Bool.not_true] at h₁ h₂
  cases hb : b n <;> cases hc : c n <;> simp_all

open Classical in
private def mode (a : Plan) (b : Branch) (i : O) :=
  if i ∈ a.dom then bit b (a.lev i) else true

private theorem mode_cont (a : Plan) (i : O) : Continuous (fun b ↦ mode a b i) := by
  unfold mode bit
  split_ifs
  · exact continuous_apply _
  · exact (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply _)
  · exact continuous_const

open Classical in
private def before (f : Spaced Cell X) (a : Plan) (S : Set O) : Spot f :=
  ⟨{z | z.1 ∈ a.dom → z.2.1 = decide (z.1 ∈ S) → z.2.2 = a.lab z.1 + 1},
    (⊥, true, a.lab ⊥ + 1), fun _ _ ↦ rfl⟩

private theorem before_mem (a : Plan) (S : Set O) :
    before f a S ∈ Family f true := by
  classical
  have restrict (i : O) (h : tag (before f a S) i true) {k : ℕ}
      (hk : (i, true, k) ∈ (before f a S).s) : i ∈ a.dom ∧ k = a.lab i + 1 := by
    have hi : i ∈ a.dom := by
      by_contra hn
      exact h (fun h' _ ↦ (hn h').elim)
    have he : true = decide (i ∈ S) := by
      by_contra hn
      exact h (fun _ h' ↦ (hn h').elim)
    exact ⟨hi, hk hi he⟩
  refine ⟨fun i v ↦ ⟨a.lab i + 1, fun _ _ ↦ rfl⟩, ?_⟩
  intro i j hn k hi hj hki hkj
  obtain ⟨h₁, h₂⟩ := restrict i hi hki
  obtain ⟨h₃, h₄⟩ := restrict j hj hkj
  exact hn (a.inj h₁ h₃ (Nat.succ.inj (h₂.symm.trans h₄)))

private def after (f : Spaced Cell X) (a : Plan) (b : Branch) : Spot f :=
  ⟨{z | z.2.1 = mode a b z.1 → z.2.2 = a.lab z.1 + 1},
    (⊥, true, a.lab ⊥ + 1), fun _ ↦ rfl⟩

private theorem after_mem (a : Plan) (b : Branch) : after f a b ∈ Family f false := by
  classical
  have restrict (i : O) (h : tag (after f a b) i false) {k : ℕ}
      (hk : (i, false, k) ∈ (after f a b).s) : i ∈ a.dom ∧ k = a.lab i + 1 := by
    have hm : mode a b i ≠ true := fun he ↦ Nat.zero_ne_add_one _ (h he.symm)
    have hi : i ∈ a.dom := by
      by_contra hn
      exact hm (by simp only [mode, hn, ↓reduceIte])
    exact ⟨hi, hk (Bool.eq_false_iff.mpr hm).symm⟩
  refine ⟨fun i v ↦ ⟨a.lab i + 1, fun _ ↦ rfl⟩, ?_⟩
  intro i j hn k hi hj hki hkj
  obtain ⟨h₁, h₂⟩ := restrict i hi hki
  obtain ⟨h₃, h₄⟩ := restrict j hj hkj
  exact hn (a.inj h₁ h₃ (Nat.succ.inj (h₂.symm.trans h₄)))

private theorem cut (f : Spaced Cell X) {U : Set (Spot f)} (hu : IsOpen U)
    (hp : Family f true ⊆ U) :
    ∃ a : Plan, a.dom.Countable ∧ ∀ b c : Branch, b ≠ c →
      ∃ A ∈ U, (after f a b).s ⊆ A.s ∧ A.s ⊆ (after f a b).s ∪ (after f a c).s := by
  classical
  let t (a : Plan) (S : Set O) :=
    (getTests hu (hp (before_mem (f := f) a S))).some
  obtain ⟨p, a, hc, he, hl, hf⟩ :=
    batches (fun a S ↦ Prod.fst '' (t a S).F) (fun a S ↦ (t a S).fin.image _)
  refine ⟨a, hc, ?_⟩
  intro b c hbc
  obtain ⟨n, hb, hc⟩ : ∃ n, bit b n = true ∧ bit c n ≠ true := by
    by_contra! h
    exact hbc (bit_det h)
  let S := {i | i ∈ (p n).dom ∧ mode a b i = true}
  have hs : S ⊆ (p n).dom := fun _ h ↦ h.1
  let A : Spot f := ⟨(after f a b).s ∪ (t (p n) S).F,
    (after f a b).ne.mono subset_union_left⟩
  have eq (i : O) (hi : i ∈ (p n).dom) :
      @decide (i ∈ S) (Classical.propDecidable _) = mode a b i := by
    simp only [mem_ofPred_eq, hi, true_and, Bool.decide_eq_true, S]
  have sub : (after f a b).s ⊆ (before f (p n) S).s := by
    rintro ⟨i, v, k⟩ h hi hv
    exact (h (hv.trans (eq i hi))).trans (congrArg Nat.succ (he n i hi).2.1.symm)
  refine ⟨A, (t (p n) S).down subset_union_right (union_subset sub (t (p n) S).sub),
    subset_union_left, union_subset subset_union_left ?_⟩
  rintro ⟨i, v, k⟩ hk
  by_cases hi : i ∈ (p n).dom
  · left
    intro hv
    exact ((t (p n) S).sub hk hi (hv.trans (eq i hi).symm)).trans
      (congrArg Nat.succ (he n i hi).2.1)
  have hj : i ∈ (p (n+1)).dom := hf n S hs ⟨_, hk, rfl⟩
  have hd := (he (n+1) i hj).1
  have hr := hl n i hj hi
  cases v
  · left
    change false = mode a b i → _
    simp only [mode, hd, ↓reduceIte, hr, hb, Bool.false_eq_true, IsEmpty.forall_iff]
  · right
    change true = mode a c i → _
    simp only [mode, hd, ↓reduceIte, hr, hc, Bool.true_eq_false, IsEmpty.forall_iff]

/-- Normality rules out the paired configuration with distinguishing probes. -/
theorem no_detect (hn : WNormal X) (det : Detect f) : False := by
  classical
  have inst := normal_spots f hn
  obtain ⟨U, V, hu, hv, hp, hq, hd⟩ := normal_separation
    (closed_family det true) (closed_family det false) (disjoint_family f)
  obtain ⟨a, hdom, hcut⟩ := cut f hu hp
  let q := after f a
  have hclosed : IsClosed (range q) := by
    apply closed_branches
    rintro ⟨i, v, k⟩
    exact (isClopen_discrete {w : Bool | v = w → k = a.lab i + 1}).preimage (mode_cont a i)
  have hdisc (b : Branch) : ∃ W : Set (Spot f), IsOpen W ∧ q b ∈ W ∧
      ∀ c, q c ∈ W → b = c := by
    obtain ⟨t⟩ := getTests hv (hq (after_mem a b))
    obtain ⟨W, hw, hb, hs⟩ := t.lower
    refine ⟨W, hw, hb, fun c hc ↦ ?_⟩
    by_contra hne
    obtain ⟨A, ha, hsub, hbound⟩ := hcut b c hne
    refine disjoint_left.mp hd ha (t.capture A (t.sub.trans hsub) (fun p h ↦ ?_))
    exact (disjoint_union_right.mpr ⟨hs _ hb p h, hs _ hc p h⟩).mono_right hbound
  have hsmall : (a.dom ×ˢ (univ : Set (Bool × ℕ))).Countable :=
    hdom.prod countable_univ
  obtain ⟨D, hD, hden⟩ := common_closure q _ hsmall (by
    rintro b c ⟨i, v, k⟩ hi
    have h : i ∉ a.dom := fun h ↦ hi ⟨h, mem_univ _⟩
    simp [q, after, mode, h])
  exact jones q hclosed hdisc D hD hden

/-- A countably infinite block of points, with its positive test. -/
structure Block (f : Spaced O X) where
  /-- Probe distinguishing this block. -/
  p : Probe X
  /-- Indices of the selected points. -/
  B : Set O
  /-- Enough points to code all positive integers. -/
  inf : B.Infinite
  /-- Countability is needed in the subsequent recursions. -/
  small : B.Countable
  /-- The test sees its own points. -/
  hit : B ⊆ near f p

/-- A separated family cannot support uncountably many such infinite blocks. -/
theorem no_blocks (hn : WNormal X) {g : Spaced O X} (C : O → Block g)
    (off : ∀ i j, i ≠ j → Disjoint (trace g (C i).p) (C j).B) : False := by
  classical
  obtain ⟨e⟩ := repeat_requests
  obtain ⟨u, v, huv⟩ := exists_pair_ne O
  let code (i : O) (w : Bool) := e.symm (i, if w then u else v)
  have inj {i j : O} {w z : Bool} (h : code i w = code j z) : i = j ∧ w = z := by
    obtain ⟨h₁, h₂⟩ := Prod.mk.inj (e.symm.injective h)
    refine ⟨h₁, ?_⟩
    cases w <;> cases z <;> simp_all
  let t (i : O) := Set.Infinite.natEmbedding (C i).B (C i).inf
  let a (z : Cell) := (t (code z.1 z.2.1) z.2.2).val
  have unique {i j w z n} (h : a (j, z, n) ∈ trace g (C (code i w)).p) :
      i = j ∧ w = z := by
    apply inj
    by_contra ne
    exact disjoint_left.mp (off _ _ ne) h (t _ n).property
  have ai : Injective a := by
    rintro ⟨i, w, m⟩ ⟨j, z, n⟩ he
    have hm : a (i, w, m) ∈ trace g (C (code i w)).p :=
      near_sub _ _ ((C _).hit (t _ m).property)
    obtain ⟨rfl, rfl⟩ := unique (i := i) (w := w) (j := j) (z := z) (n := n) (he ▸ hm)
    exact congrArg (fun k ↦ (i, w, k)) ((t _).injective (Subtype.ext he))
  obtain ⟨ε, hε, hg⟩ := g.sep
  let f : Spaced Cell X := ⟨g.pt ∘ a, ε, hε, fun _ _ h ↦ hg (fun he ↦ h (ai he))⟩
  apply no_detect hn (f := f)
  intro i w
  exact ⟨(C (code i w)).p, fun n ↦ (C _).hit (t _ n).property,
    fun _ _ _ h ↦ unique h⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0809

end
end _Consolidated_029

-- Source: TbeOp2247/Branches.lean
section _Consolidated_030

/-!
# Limits along nested branches of witness balls

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2247

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2 Metric

variable {X Y : Type} [MetricSpace X] [MetricSpace Y]

/-- The Wijsman topology on the hyperspace, used locally in this file. -/
local instance instWijsmanBranches : TopologicalSpace (VietorisHyperspace Y) :=
  wijsmanTopology Y

/-- Cluster points of centers at arbitrarily late levels, in the original space. -/
@[expose] def survivors (e : X ≃ₜ Y) (B : ℕ → Finset (X × ℝ)) : Set Y :=
  ⋂ k : ℕ, closure {y | ∃ n ≥ k, ∃ b ∈ B n, e b.1 = y}

/-- The cluster set is closed. -/
theorem closed_survivors (e : X ≃ₜ Y) (B : ℕ → Finset (X × ℝ)) :
    IsClosed (survivors e B) := isClosed_iInter fun _ ↦ isClosed_closure

private theorem branch_cauchy (p : ℕ → X × ℝ) (hp : ∀ j, 0 < (p j).2)
    (hsub : ∀ j, ball (p (j + 1)).1 (p (j + 1)).2 ⊆ ball (p j).1 (p j).2)
    (hhalf : ∀ j, ¬ (ball (p j).1 (p j).2).Subsingleton → (p (j + 1)).2 ≤ (p j).2 / 2) :
    CauchySeq (fun j ↦ (p j).1) := by
  classical
  have anti : Antitone fun j ↦ ball (p j).1 (p j).2 := antitone_nat_of_succ_le hsub
  by_cases hs : ∃ j, (ball (p j).1 (p j).2).Subsingleton
  · obtain ⟨j, hj⟩ := hs
    apply Filter.Tendsto.cauchySeq (x := (p j).1)
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop j] with k hk
    exact hj (mem_ball_self (hp j)) (anti hk (mem_ball_self (hp k)))
  rw [not_exists] at hs
  have bound (j : ℕ) : (p j).2 ≤ (p 0).2 * (1 / 2 : ℝ) ^ j := by
    induction j with
    | zero => simp only [one_div, pow_zero, mul_one, Std.le_refl]
    | succ j ih =>
      rw [pow_succ]
      linarith [hhalf j (hs j)]
  apply cauchySeq_of_le_geometric (1 / 2 : ℝ) (p 0).2 (by norm_num)
  intro j
  rw [dist_comm]
  exact (mem_ball.mp (hsub j (mem_ball_self (hp _)))).le.trans (bound j)

/-- Every starting ball retains a point in the cluster set when nonsingleton radii halve. -/
theorem branch_survives [CompleteSpace X] (e : X ≃ₜ Y) (B : ℕ → Finset (X × ℝ))
    (pos : ∀ n, ∀ b ∈ B n, 0 < b.2)
    (succ : ∀ n, ∀ b ∈ B n, ∃ c ∈ B (n + 1), ball c.1 c.2 ⊆ ball b.1 b.2)
    (half : ∀ n, ∀ b ∈ B n, ¬ (ball b.1 b.2).Subsingleton → ∀ c ∈ B (n + 1), c.2 ≤ b.2 / 2)
    (n : ℕ) (b : X × ℝ) (hb : b ∈ B n) :
    ∃ x ∈ closure (ball b.1 b.2), e x ∈ survivors e B := by
  classical
  choose next hn hsub using succ
  let path (j : ℕ) : ↥(B (n + j)) := Nat.rec (motive := fun k ↦ ↥(B (n + k)))
    ⟨b, hb⟩ (fun k a ↦ ⟨next _ _ a.property, hn _ _ a.property⟩) j
  let p (j : ℕ) := (path j).val
  have hp (j : ℕ) : p j ∈ B (n + j) := (path j).property
  have nested (j : ℕ) : ball (p (j + 1)).1 (p (j + 1)).2 ⊆ ball (p j).1 (p j).2 :=
    hsub _ _ (hp j)
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete (branch_cauchy p
    (fun j ↦ pos _ _ (hp j)) nested (fun j h ↦ half _ _ (hp j) h _ (hp (j + 1))))
  have anti : Antitone fun j ↦ ball (p j).1 (p j).2 := antitone_nat_of_succ_le nested
  refine ⟨x, mem_closure_of_tendsto hx (Eventually.of_forall fun j ↦ ?_), ?_⟩
  · exact anti (Nat.zero_le j) (mem_ball_self (pos _ _ (hp j)))
  · refine mem_iInter.mpr fun k ↦ mem_closure_of_tendsto (e.continuous.continuousAt.tendsto.comp hx)
      ?_
    filter_upwards [eventually_ge_atTop k] with j hj
    exact ⟨n + j, by omega, p j, hp j, rfl⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2247

end
end _Consolidated_030

-- Source: TbeOp4123.lean
section _Consolidated_031

/-!
# Pseudocompleteness passes to the Wijsman hyperspace

J. Cao, *Three open problems on the Wijsman topology* (Questions and Answers in General
Topology 35 (2017); arXiv:1609.03119), Question 3.11 (from Cao and Junnila), asks whether the
Wijsman hyperspace of a pseudocomplete metric space is pseudocomplete. The answer is yes. From
the `π`-bases of `X` one keeps the members that start a nested chain (`level`); the hyperspace
`π`-base at level `n` consists of finite-test neighbourhoods requiring a set to hit finitely many
such members (`Pattern`). In a nested chain of these, every part has a successor part whose
closure it contains (`force_closure`), so pseudocompleteness of `X` gives points persisting in
the parts at all late levels; the closure of the set of such points lies in every member of the
chain. The buffered finite tests are those of `TbeOp2247.Window`.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents
and by Lean. No published source recording this answer was found; it may well be known. It is not
claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4123

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2 TbeOp2247 Metric

variable {X : Type} [MetricSpace X]

/-- The Wijsman topology on the hyperspace, used locally in this file. -/
local instance instWijsmanMain : TopologicalSpace (VietorisHyperspace X) :=
  wijsmanTopology X

private theorem common_point {G : ℕ → Set (Set X)} (p : ∀ n, Pattern X (G n))
    (he : ∀ n, closure (p (n + 1)).target ⊆ (p n).target)
    (hk : ∀ n, ∀ P ∈ (p n).parts, (persistent (fun j ↦ (p j).parts) ∩ P).Nonempty) :
    (⋂ n, (p n).target).Nonempty := by
  classical
  let K := persistent fun j ↦ (p j).parts
  obtain ⟨P₀, hP₀⟩ := (p 0).inhabited
  obtain ⟨x₀, hx₀, -⟩ := hk 0 P₀ hP₀
  let F : VietorisHyperspace X := ⟨closure K, isClosed_closure, x₀, subset_closure hx₀⟩
  have anti : Antitone fun n ↦ (p n).target :=
    antitone_nat_of_succ_le fun n ↦ subset_closure.trans (he n)
  suffices near : ∀ n, F ∈ closure (p n).target from
    ⟨F, mem_iInter.mpr fun n ↦ he n (near (n + 1))⟩
  intro n
  apply _root_.mem_closure_iff.mpr
  intro U ho hF
  let w := (window_exists ho hF).some
  let J := ↥w.needs
  have hit (i : J) : (i.val ∩ K).Nonempty := by
    obtain ⟨z, hz, hzo⟩ := (w.tests i i.property).2
    exact _root_.mem_closure_iff.mp hz i.val (w.tests i i.property).1 hzo
  choose z hzo hzk using hit
  have late : ∀ᶠ m in atTop, ∀ i : J, ∃ P ∈ (p m).parts, z i ∈ P :=
    eventually_all.mpr hzk
  obtain ⟨m, hmn, hm⟩ := ((eventually_ge_atTop n).and late).exists
  let I := ↥(p m).parts
  choose y hyK hyP using fun i : I ↦ hk m i.val i.property
  let T := range z ∪ range y
  have hTK : T ⊆ K := union_subset (range_subset_iff.mpr hzk) (range_subset_iff.mpr hyK)
  let : Nonempty J := w.inhabited.to_subtype
  let A : VietorisHyperspace X :=
    ⟨T, ((finite_range z).union (finite_range y)).isClosed,
      (range_nonempty z).mono subset_union_left⟩
  refine ⟨A, w.capture A (w.inside A (w.free A ((hTK.trans subset_closure).trans w.room_nhds.2)))
    (fun O hO ↦ ⟨z ⟨O, hO⟩, Or.inl (mem_range_self _), hzo ⟨O, hO⟩⟩), anti hmn ?_⟩
  apply (p m).free
  · rintro x (⟨i, rfl⟩ | ⟨i, rfl⟩)
    · exact hm i
    · exact ⟨i, i.property, hyP i⟩
  · intro P hP
    let i : I := ⟨P, hP⟩
    exact ⟨y i, Or.inr (mem_range_self i), hyP i⟩

/-- The Wijsman hyperspace of a pseudocomplete metric space is pseudocomplete. -/
theorem proved : CaoPseudocompleteWijsmanPseudocomplete := by
  classical
  intro X d h
  obtain ⟨-, G, hG, comp⟩ := h
  let : RegularSpace (VietorisHyperspace X) := regularSpace_induced
    (fun F : VietorisHyperspace X ↦ fun x : X ↦ sInf (dist x '' F.val))
  refine ⟨?_, fun n ↦ range (Pattern.target (G := level G n)), ?_, ?_⟩
  · intro U ho hne
    obtain ⟨F, hF⟩ := hne
    obtain ⟨K, hK, hc, hs⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hF)
    exact ⟨interior K, isOpen_interior, ⟨F, mem_interior_iff_mem_nhds.mpr hK⟩,
      (closure_minimal interior_subset hc).trans hs⟩
  · intro n
    refine ⟨?_, fun U ho hne ↦ ?_⟩
    · rintro _ ⟨p, rfl⟩
      exact p.proper
    · obtain ⟨p, hp⟩ := pattern_inside (level_base G hG n) ho hne
      exact ⟨_, mem_range_self p, hp⟩
  · intro U hU hn
    choose p hp using hU
    have hnest (n : ℕ) : closure (p (n + 1)).target ⊆ (p n).target := by
      rw [hp, hp]
      exact hn n
    have hs (n : ℕ) (P : Set X) (hP : P ∈ (p n).parts) :=
      force_closure (p (n + 1)) P fun F hF ↦ (p n).hits F (hnest n hF) P hP
    simpa only [hp] using common_point p hnest (persistent_hits G comp _
      (fun n ↦ (p n).fromBase) hs)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp4123

end
end _Consolidated_031

-- Source: TbeOp2848.lean
section _Consolidated_032

/-!
# TBE-OP-2848: increasing fixed-point-free homeomorphisms of subgroups of `ℝ` are shifts

Buzyakova and West (*Three questions on special homeomorphisms on subgroups of `ℝ` and `ℝ^∞`*,
arXiv:1703.01716, Question 1.1 and its re-formulation) ask whether every strictly monotonic
homeomorphism `f` of a subgroup `G ⊆ ℝ` is topologically conjugate to a shift of `G`. As in the
catalogue statement `BuzyakovaWestSubgroupRealsMonotonicHomeoConjugateShift`, `f` is taken strictly
increasing and fixed-point-free (the setting of Buzyakova's earlier theorem for `σ`-compact
subgroups that motivates the question). The answer is yes, for every subgroup.

The orbitals of `f` (convex hulls of orbits) are open and partition `G`. If there is one orbital,
the intervals between consecutive iterates of a point give translation coordinates
(`TopologyByExample.OpenProblems.Solutions.TbeOp2848.SingleOrbital`). Otherwise some orbit is
bounded with limit `L ∉ G`, so `G` is dense and proper; translating late images of a clopen block
under `f^n` into any open set shows that every nonempty clopen subset of `G` is homeomorphic to `G`
(`Shrinking`, `ClopenSums`, `Absorption`), and a homeomorphism between a clopen transversal of `f`
and one of a translation conjugates `f` to that translation (`TransversalConjugacy`). The second
case reduces to the class of zero-dimensional subgroups with homeomorphic nonempty open sets, for
which Buzyakova and West record that the result holds.

The proof was found and formalized by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by
Claude agents and by Lean. No published source recording this answer was found; the result is not
claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2848

/-- Every increasing fixed-point-free homeomorphism of a real subgroup is conjugate to a shift. -/
theorem proved : QagtPartQ2.BuzyakovaWestSubgroupRealsMonotonicHomeoConjugateShift := by
  intro S hzero hadd hneg f hm hf
  let G : AddSubgroup ℝ :=
    { carrier := S, zero_mem' := hzero, add_mem' := fun hx hy => hadd _ hx _ hy,
      neg_mem' := fun hx => hneg _ hx }
  change ∃ (t : G ≃ₜ G) (a : G), ∀ x : G, (t (f x) : ℝ) = (t x : ℝ) + (a : ℝ)
  rcases orbital_alternative G f hm hf with hall | ⟨h, u, hmono, hfree, hu, hbd⟩
  · obtain ⟨t, a, ht⟩ := conjugate_of_single_orbital G f hm hf hall
    exact ⟨t, a, fun x => congrArg Subtype.val (ht x)⟩
  · obtain ⟨hd, a, B, hB, hb, hc⟩ := shrinking_data G h hmono hfree u hu hbd
    obtain ⟨F, hF, hbij⟩ := exists_clopen_transversal G f hm hf hd
    obtain ⟨t, ht⟩ := conjugate_of_transversals G f F hF hbij a B hB hb hc
    exact ⟨t, a, fun x => congrArg Subtype.val (ht x)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2848

end
end _Consolidated_032

-- Source: TbeOp2849.lean
section _Consolidated_033

/-!
# The automorphism group of the universal `ℕ`-valued submeasure is not extremely amenable

Let `ρ` be the Fraïssé limit of the finite `ℕ`-valued submeasures: a submeasure on the finite
subsets of `ℕ` into which every finite `ℕ`-valued submeasure embeds, and for which every
isomorphism between finite substructures extends to an automorphism. Its automorphism group, with
the topology of pointwise convergence, is not extremely amenable.

Two points `a ≠ b` with `ρ {a} = ρ {b} = ρ {a, b} = 0` exist by universality, and by
ultrahomogeneity some automorphism `σ` exchanges them. The group acts continuously on the compact
Hausdorff space of tournaments on `ℕ` (orientations of all pairs of distinct points), and a
tournament fixed by `σ` would orient the pair `{a, b}` both ways; so the action has no fixed point.
This is the standard obstruction behind the Kechris–Pestov–Todorčević correspondence: an
extremely amenable group of permutations of `ℕ` fixes a point of every such compact space of
orientations or orders, so it cannot contain a permutation exchanging two points.

Since the catalogue statement quantifies over all such `ρ`, the disproof also constructs one
(`TbeOp2849.Limit`, `TbeOp2849.BackForth`, `TbeOp2849.Universal`): a chain of finite submeasures on
the initial segments of `ℕ`, each step attaching a new point by the amalgamation
`ν X = min {μ Y + ψ Z : X ⊆ Y ∪ Z}`, gives a submeasure with the one-point extension property;
universality and ultrahomogeneity follow by back and forth.

Source: M. Hrušák and D. Meza-Alcántara, Universal submeasures and ideals, Questions and Answers in
General Topology 31 (2013), Question 2.3 (read), which asks whether the automorphism group of the
universal integer-valued submeasure (and of the rational-valued one) is extremely amenable. The
structure there carries no order, and the answer for the question as printed is elementary. No
published source recording this answer was found; the argument is the agents' own, may well be
known, is not claimed as new, and has not been checked by a human. The rational-valued version is
not addressed here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Finset Topology
open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2849

/-- Tournaments on `ℕ`: orientations of all pairs of distinct points. -/
def Tournament : Type :=
  {R : ℕ × ℕ → Bool // ∀ x y, x ≠ y → R (x, y) = !R (y, x)}

instance : TopologicalSpace Tournament := instTopologicalSpaceSubtype

lemma isClosed_tournament :
    IsClosed {R : ℕ × ℕ → Bool | ∀ x y, x ≠ y → R (x, y) = !R (y, x)} := by
  simp only [Set.ofPred_forall]
  refine isClosed_iInter fun x => isClosed_iInter fun y => ?_
  by_cases hxy : x = y
  · simp only [hxy, ne_eq, not_true_eq_false, Bool.eq_not_self, Set.ofPred_false,
      Set.iInter_of_empty, isClosed_univ]
  · simp only [ne_eq, hxy, not_false_eq_true, Set.iInter_true]
    have h2 : Continuous fun R : ℕ × ℕ → Bool => !R (y, x) :=
      (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply (y, x))
    exact isClosed_eq (continuous_apply (x, y)) h2

instance : CompactSpace Tournament :=
  isCompact_iff_compactSpace.mp isClosed_tournament.isCompact

instance : T2Space Tournament := inferInstanceAs (T2Space (Subtype _))

instance : Nonempty Tournament :=
  ⟨⟨fun p => decide (p.1 < p.2), fun x y hxy => by
    rcases lt_or_gt_of_ne hxy with h | h
    · simp only [h, decide_true, h.not_gt, decide_false, Bool.not_false]
    · simp only [h.not_gt, decide_false, h, decide_true, Bool.not_true]⟩⟩

/-- An automorphism acts on tournaments by moving the vertices. -/
def tournamentAct (ρ : Finset ℕ → ℕ) (g : SubmeasureAutGroup ρ) (R : Tournament) : Tournament :=
  ⟨fun p => R.val (g.val.symm p.1, g.val.symm p.2),
    fun _ _ hxy => R.property _ _ fun h => hxy (g.val.symm.injective h)⟩

lemma continuous_symm_apply (ρ : Finset ℕ → ℕ) (x : ℕ) :
    @Continuous (SubmeasureAutGroup ρ) ℕ (submeasureAutTopology ρ) _
      fun g => g.val.symm x := by
  let _ := submeasureAutTopology ρ
  refine continuous_discrete_rng.2 fun c => isOpen_induced_iff.2
    ⟨(fun f : ℕ → ℕ => f c) ⁻¹' {x}, (continuous_apply c).isOpen_preimage _ (isOpen_discrete _),
      ?_⟩
  ext g
  simp only [Set.mem_preimage, Set.mem_singleton_iff]
  rw [Equiv.symm_apply_eq, eq_comm]

lemma continuous_eval_of_discrete {X : Type*} [TopologicalSpace X] {f : X → ℕ × ℕ}
    {h : X → ℕ × ℕ → Bool} (hf : Continuous f) (hh : Continuous h) :
    Continuous fun x => h x (f x) := by
  refine continuous_iff_continuousAt.2 fun x₀ => ?_
  refine ((continuous_apply (f x₀)).comp hh).continuousAt.congr ?_
  filter_upwards [(hf.isOpen_preimage {f x₀} (isOpen_discrete _)).mem_nhds rfl] with x hx
  simp only [Set.mem_preimage, Set.mem_singleton_iff] at hx
  simp only [Function.comp_apply, hx]

lemma continuous_tournamentAct (ρ : Finset ℕ → ℕ) :
    @Continuous (SubmeasureAutGroup ρ × Tournament) Tournament
      (@instTopologicalSpaceProd _ _ (submeasureAutTopology ρ) _) _
      (fun p => tournamentAct ρ p.1 p.2) := by
  let _ := submeasureAutTopology ρ
  refine continuous_induced_rng.2 (continuous_pi fun q => ?_)
  refine continuous_eval_of_discrete (f := fun p : SubmeasureAutGroup ρ × Tournament =>
    (p.1.val.symm q.1, p.1.val.symm q.2)) (h := fun p => p.2.val) ?_ ?_
  · exact ((continuous_symm_apply ρ q.1).comp continuous_fst).prodMk
      ((continuous_symm_apply ρ q.2).comp continuous_fst)
  · exact continuous_subtypeVal.comp continuous_snd

/-- The automorphism group of the universal `ℕ`-valued submeasure is not extremely amenable: its
action on the compact space of tournaments on `ℕ` has no fixed point, since some automorphism
exchanges two points. -/
theorem disproved : ¬ HrusakMezaUniversalSubmeasureAutExtremelyAmenable := by
  intro hP
  obtain ⟨e, he⟩ := univSubmeasure_universal 2 (fun _ => 0) rfl (fun _ _ _ => le_rfl)
    (fun _ _ => Nat.zero_le _)
  have hzero : ∀ (A : Finset (Fin 2)) (B : Finset ℕ), (B : Set ℕ) = e '' (A : Set (Fin 2)) →
      univSubmeasure B = 0 := he
  set e' : Fin 2 ↪ ℕ := (Equiv.swap (0 : Fin 2) 1).toEmbedding.trans e
  obtain ⟨σ, hσ, hσe⟩ := univSubmeasure_homogeneous 2 e e' (fun A B₁ B₂ h₁ h₂ => by
    rw [hzero A B₁ h₁, hzero (A.image (Equiv.swap (0 : Fin 2) 1)) B₂ (by
      rw [h₂, coe_image, Set.image_image]
      rfl)])
  set g : SubmeasureAutGroup univSubmeasure := ⟨σ, hσ⟩
  obtain ⟨R, hR⟩ := hP univSubmeasure isFraisseUniversalNatSubmeasure_univSubmeasure Tournament
    inferInstance inferInstance inferInstance (tournamentAct univSubmeasure)
    (continuous_tournamentAct univSubmeasure)
    (fun g R hg => by
      apply Subtype.ext
      funext p
      simp only [tournamentAct, hg]
      rfl)
    (fun g h gh R hgh => by
      apply Subtype.ext
      funext p
      simp [tournamentAct, hgh, Equiv.Perm.mul_def])
  have h0 : σ (e 0) = e 1 := by simpa [e'] using hσe 0
  have h1 : σ (e 1) = e 0 := by simpa [e'] using hσe 1
  have hne : e 0 ≠ e 1 := fun h => absurd (e.injective h) (by decide)
  have hfix := congrArg (fun R : Tournament => R.val (e 0, e 1)) (hR g)
  simp only [tournamentAct, g] at hfix
  rw [(Equiv.symm_apply_eq σ).2 h1.symm, (Equiv.symm_apply_eq σ).2 h0.symm] at hfix
  have := R.property _ _ hne
  rw [← hfix] at this
  cases h : R.val (e 1, e 0) <;> simp [h] at this

end TopologyByExample.OpenProblems.Solutions.TbeOp2849

end
end _Consolidated_033

-- Source: TbeOp2248.lean
section _Consolidated_034

/-!
# Strong Choquet Wijsman hyperspaces for all compatible metrics

J. Cao, *Three open problems on the Wijsman topology* (Questions and Answers in General
Topology 35 (2017); arXiv:1609.03119), Question 3.10, asks whether a metrizable space `X` must be
completely metrizable when its Wijsman hyperspace `(2^X, T_W(d))` of nonempty closed sets is
strongly Choquet for every compatible metric `d`; Piątkiewicz and Zsilinszky proved this for
locally separable `X`. The answer is yes in general. If `X` is not completely metrizable, there
are disjoint closed sets `P` (discrete) and `Y` (not completely metrizable) and a map `P → Y`
with dense range (`exists_probe_target`). Using the points of `P` as distance probes one builds a
compatible metric for which `y ↦ {y}` embeds `Y` as a `G_δ` subspace of the Wijsman hyperspace
(`exists_probe_metric`, `singleton_target`). A `G_δ` subspace of a strongly Choquet space is
strongly Choquet (`stronglyChoquet_of_embedding`), and a metrizable strongly Choquet space is
completely metrizable (`complete_of_stronglyChoquet`), a contradiction.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents
and by Lean. No published source recording this answer was found; it may well be known. It is not
claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

/-- If every compatible Wijsman hyperspace is strongly Choquet, the underlying metrizable
space is completely metrizable. -/
theorem proved : QagtPartQ2.CaoWijsmanStronglyChoquetImpliesCompletelyMetrizable := by
  intro X t hm h
  let _ := metrizableSpaceMetric X
  by_contra hbad
  obtain ⟨P, Y, hP, hY, hd, _, hbadY, c, hc⟩ := exists_probe_target hbad
  exact hbadY (complete_target hP hY hd c hc h)

end TopologyByExample.OpenProblems.Solutions.TbeOp2248

end
end _Consolidated_034

-- Source: TbeOp2247/Game.lean
section _Consolidated_035

/-!
# A stationary winning tactic for the Wijsman hyperspace

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2247

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2 Metric

variable {X Y : Type} [MetricSpace X] [MetricSpace Y]

/-- The Wijsman topology on the hyperspace, used locally in this file. -/
local instance instWijsmanGame : TopologicalSpace (VietorisHyperspace Y) :=
  wijsmanTopology Y

private def tactic (e : X ≃ₜ Y) (A : VietorisHyperspace Y) (U : Set (VietorisHyperspace Y)) :
    Set (VietorisHyperspace Y) := by
  classical exact if h : IsOpen U ∧ A ∈ U then (reply e h.1 h.2).answer else ∅

/-- A compatible complete metric supplies a stationary strong Choquet tactic. -/
theorem winning [CompleteSpace X] (e : X ≃ₜ Y) :
    @IsStronglyAlphaFavorable (VietorisHyperspace Y) (wijsmanTopology Y) := by
  classical
  refine ⟨tactic e, fun A U ho ha ↦ ?_, fun A U hU hh ↦ ?_⟩
  · simpa only [tactic, ho, ha, and_self, ↓reduceDIte] using (reply e ho ha).legal
  let f (n : ℕ) := reply e (hU n).1 (hU n).2
  let B (n : ℕ) := (f n).balls
  have act (n : ℕ) : tactic e (A n) (U n) = (f n).answer := by
    simp only [tactic, hU n, and_self, ↓reduceDIte, f]
  have step (n : ℕ) : U (n + 1) ⊆ (f n).answer := act n ▸ hh n
  have anti : Antitone U := antitone_nat_of_succ_le fun n ↦ (step n).trans (f n).legal.2.2
  have hits (n : ℕ) (b : X × ℝ) (hb : b ∈ B n) :
      ∀ F ∈ U (n + 1), Hits e F (ball b.1 b.2) := fun F h ↦ (f n).hits F (step n h) b hb
  have survive := branch_survives e B (fun n b hb ↦ ((f n).small b hb).2.1)
    (fun n b hb ↦ (f (n + 1)).forces _ fun F h ↦ hits n b hb F ((f (n + 1)).legal.2.2 h))
    (fun n b hb hn c hc ↦ reply_small e (hU _).1 (hU _).2 b (hits n b hb) hn hc)
  obtain ⟨b₀, hb₀⟩ := (f 0).inhabited
  obtain ⟨x₀, -, hx₀⟩ := survive 0 b₀ hb₀
  let F : VietorisHyperspace Y := ⟨survivors e B, closed_survivors e B, e x₀, hx₀⟩
  have win (n : ℕ) : F ∈ U n := by
    apply (f n).capture F _ (survive n)
    intro y hy
    apply closure_minimal _ (f n).closed_safe (mem_iInter.mp hy (n + 1))
    rintro _ ⟨m, hm, b, hb, rfl⟩
    exact (f n).inside (A m) (step n (anti hm (hU m).2)) ((f m).small b hb).1
  exact ⟨F, mem_iInter.mpr fun n ↦ hh n (win (n + 1))⟩

/-- The stationary tactic works for every original compatible metric. -/
theorem all_metrics : CaoCompletelyMetrizableWijsmanStronglyAlphaFavorable := by
  intro Y d h
  exact @winning Y Y (completelyMetrizableMetric Y) d (complete_completelyMetrizableMetric Y)
    (Homeomorph.refl Y)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2247

end
end _Consolidated_035

-- Source: TbeOp2701.lean
section _Consolidated_036

/-!
# Strongly `α`-favorable Wijsman hyperspaces for all compatible metrics

The stationary-tactic form of Question 3.10 of J. Cao, *Three open problems on the Wijsman
topology* (Questions and Answers in General Topology 35 (2017); arXiv:1609.03119): if the
Wijsman hyperspace `(2^X, T_W(d))` of a metrizable space `X` is strongly `α`-favorable for every
compatible metric `d`, must `X` be completely metrizable? Yes. A winning tactic, applied to the
last move of a finite history, is a winning strategy (`IsStronglyAlphaFavorable.isStronglyChoquet`),
so this is a corollary of the strongly Choquet form answered in `TbeOp2248`.

The argument of `TbeOp2248` was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by the agents and by Lean; the reduction in this file is elementary. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2701

open QagtPartQ2

/-- A winning tactic in the strong Choquet game gives a winning strategy: answer the last move of
the history. -/
theorem IsStronglyAlphaFavorable.isStronglyChoquet {X : Type} [TopologicalSpace X]
    (h : IsStronglyAlphaFavorable X) : IsStronglyChoquet X := by
  obtain ⟨t, legal, win⟩ := h
  exact ⟨fun n history ↦ t (history (Fin.last n)).1 (history (Fin.last n)).2,
    fun x U ↦ ⟨fun n hU _ ↦ legal _ _ (hU n le_rfl).1 (hU n le_rfl).2, win x U⟩⟩

/-- If every compatible Wijsman hyperspace of a metrizable space is strongly `α`-favorable, the
space is completely metrizable. -/
theorem proved : CaoWijsmanStronglyAlphaFavorableImpliesCompletelyMetrizable := by
  intro X t hm h
  refine TbeOp2248.proved X hm fun m he ↦ ?_
  subst t
  exact @IsStronglyAlphaFavorable.isStronglyChoquet _ (wijsmanTopology X) (h m rfl)

end TopologyByExample.OpenProblems.Solutions.TbeOp2701

end
end _Consolidated_036
