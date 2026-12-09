/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Spaces.LongRay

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

This single construction resolves seven questions of Georgiou, Megaritis and Papadopoulos
(*Questions and Answers in General Topology* 32 (2014), pp. 31–32): `TBE-OP-4658`, `TBE-OP-4659`,
`TBE-OP-4730`, `TBE-OP-4759`, `TBE-OP-4760`, `TBE-OP-4796`, and `TBE-OP-4797`.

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
    simp [toQ]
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
  simpa [mem_preimage, hfy] using hxU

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
  simp [switchMap, hp]

theorem switchMap_apply_of_not_mem {Z : Type} [TopologicalSpace Z] (α : OmegaOne) (z₀ z₁ : Z)
    {p : Space} (hp : p ∉ fiber α) : switchMap α z₀ z₁ p = z₀ := by
  classical
  simp [switchMap, hp]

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
      simp [f, c₀, switchMap_apply_of_not_mem α z₀ z₁ hpNotFib]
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
      simp [h p]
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
      simpa [mem_preimage, hf p hpSlab] using hpU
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
    simp [f, c₀, switchMap_apply_of_not_mem α z₀ z₁ hpNotFib]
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
      simp [hh p]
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
      simpa [mem_preimage, hf p hpSlab] using hpV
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
    simp [f', f₀, hpNotFib]
  have hcomp_eq : g₀.comp f' = c₀ := hBsub hf'B
  have hval := DFunLike.congr_fun hcomp_eq (fiberBasePt α)
  simp [f', g₀, c₀, mem_fiber_fiberBasePt α] at hval

end TopologyByExample.OpenProblems.Solutions.ZTopologyCounterexample
