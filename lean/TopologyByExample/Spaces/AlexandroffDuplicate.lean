/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Separation.Regular
import Mathlib.Tactic.TypeStar

/-!
# The Alexandroff duplicate

The outer points are isolated. A neighbourhood of an inner point contains both
copies of a neighbourhood in the base, with finitely many outer points removed.
Over a T₁ space we can shrink the neighbourhood in the base so that only the
outer point directly above the given point needs to be removed.

The inverse image of a compact set is compact without a separation hypothesis.
An ultrafilter that avoids the isolated outer points ignores all finite exceptions.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-- The Alexandroff duplicate of `Y`, with an inner and an isolated outer copy of `Y`. -/
def AlexandroffDuplicate (Y : Type*) : Type _ := Y × Bool

namespace AlexandroffDuplicate

variable {Y : Type*}

/-- The generating open sets: the preimages of open sets of `Y` under the first coordinate, the
outer singletons and their complements. -/
def generators (Y : Type*) [TopologicalSpace Y] : Set (Set (Y × Bool)) :=
  {s | ∃ U : Set Y, IsOpen U ∧ s = Prod.fst ⁻¹' U} ∪ {s | ∃ y, s = {(y, true)}} ∪
    {s | ∃ y, s = {(y, true)}ᶜ}

/-- The topology of the Alexandroff duplicate. -/
instance instTopologicalSpace [TopologicalSpace Y] : TopologicalSpace (AlexandroffDuplicate Y) :=
  generateFrom (generators Y)

/-- The inner point `(y, false)`. -/
def inner (y : Y) : AlexandroffDuplicate Y := (y, false)

/-- The outer point `(y, true)`. -/
def outer (y : Y) : AlexandroffDuplicate Y := (y, true)

/-- The first coordinate. -/
def fst (p : AlexandroffDuplicate Y) : Y := Prod.fst (α := Y) (β := Bool) p

@[simp] theorem fst_inner (y : Y) : fst (inner y) = y := rfl
@[simp] theorem fst_outer (y : Y) : fst (outer y) = y := rfl

@[simp] theorem inner_ne_outer (y z : Y) : inner y ≠ outer z := fun h ↦
  Bool.false_ne_true (congrArg (Prod.snd : Y × Bool → Bool) h)
@[simp] theorem outer_ne_inner (y z : Y) : outer y ≠ inner z := fun h ↦
  Bool.false_ne_true (congrArg (Prod.snd : Y × Bool → Bool) h).symm
@[simp] theorem inner_inj {y z : Y} : inner y = inner z ↔ y = z :=
  ⟨fun h ↦ congrArg (Prod.fst : Y × Bool → Y) h, fun h ↦ h ▸ rfl⟩
@[simp] theorem outer_inj {y z : Y} : outer y = outer z ↔ y = z :=
  ⟨fun h ↦ congrArg (Prod.fst : Y × Bool → Y) h, fun h ↦ h ▸ rfl⟩

/-- Every point is inner or outer. -/
@[elab_as_elim]
theorem induction {motive : AlexandroffDuplicate Y → Prop} (inner : ∀ y, motive (inner y))
    (outer : ∀ y, motive (outer y)) (p : AlexandroffDuplicate Y) : motive p := by
  obtain ⟨y, b⟩ := p
  cases b
  · exact inner y
  · exact outer y

variable [TopologicalSpace Y]

theorem isOpen_fst_preimage {U : Set Y} (hU : IsOpen U) : IsOpen (fst ⁻¹' U) :=
  isOpen_generateFrom_of_mem (.inl (.inl ⟨U, hU, rfl⟩))

/-- The outer points are isolated. -/
theorem isOpen_singleton_outer (y : Y) : IsOpen ({outer y} : Set (AlexandroffDuplicate Y)) :=
  isOpen_generateFrom_of_mem (.inl (.inr ⟨y, rfl⟩))

theorem isOpen_compl_singleton_outer (y : Y) :
    IsOpen ({outer y}ᶜ : Set (AlexandroffDuplicate Y)) :=
  isOpen_generateFrom_of_mem (.inr ⟨y, rfl⟩)

/-- Each outer singleton is open and closed. -/
theorem isClopen_singleton_outer (y : Y) : IsClopen ({outer y} : Set (AlexandroffDuplicate Y)) :=
  ⟨isOpen_compl_iff.1 (isOpen_compl_singleton_outer y), isOpen_singleton_outer y⟩

theorem continuous_fst : Continuous (fst : AlexandroffDuplicate Y → Y) :=
  continuous_def.2 fun _ hU ↦ isOpen_fst_preimage hU

/-- The inclusion of the inner copy is continuous. -/
theorem continuous_inner : Continuous (inner : Y → AlexandroffDuplicate Y) := by
  refine continuous_generateFrom_iff.2 ?_
  rintro s ((⟨U, hU, rfl⟩ | ⟨y, rfl⟩) | ⟨y, rfl⟩)
  · exact hU
  · rw [show inner ⁻¹' ({(y, true)} : Set (Y × Bool)) = ∅ from
      eq_empty_of_forall_notMem fun z h ↦ inner_ne_outer z y h]
    exact isOpen_empty
  · rw [show inner ⁻¹' ({(y, true)}ᶜ : Set (Y × Bool)) = univ from
      eq_univ_of_forall fun z h ↦ inner_ne_outer z y h]
    exact isOpen_univ

section

variable {X : Type*} [TopologicalSpace X]

/-- A cylinder over `U` with the outer points over `F` removed. -/
def block (U F : Set X) : Set (AlexandroffDuplicate X) :=
  (fst ⁻¹' U) \ (outer '' F)

/-- A block over an open set is open if the exceptional set is finite. -/
theorem isOpen_block {U F : Set X} (hu : IsOpen U) (hf : F.Finite) :
    IsOpen (block U F) := by
  apply (isOpen_fst_preimage hu).sdiff
  rw [← biUnion_of_singleton (outer '' F)]
  exact (hf.image outer).isClosed_biUnion
    (by rintro _ ⟨x, _, rfl⟩; exact (isClopen_singleton_outer x).1)

/-- Every open neighbourhood of an inner point contains a basic open block. -/
theorem exists_block {W : Set (AlexandroffDuplicate X)} (hw : IsOpen W)
    {x : X} (hx : inner x ∈ W) :
    ∃ U F : Set X, IsOpen U ∧ x ∈ U ∧ F.Finite ∧ block U F ⊆ W := by
  change GenerateOpen (generators X) W at hw
  induction hw with
  | basic W h =>
    rcases h with (⟨U, hu, rfl⟩ | ⟨y, rfl⟩) | ⟨y, rfl⟩
    · exact ⟨U, ∅, hu, hx, finite_empty, sdiff_subset⟩
    · exact (inner_ne_outer x y hx).elim
    · exact ⟨univ, {y}, isOpen_univ, trivial, finite_singleton y, fun _ h he ↦
        h.2 ⟨y, rfl, (show _ = outer y from he).symm⟩⟩
  | univ => exact ⟨univ, ∅, isOpen_univ, trivial, finite_empty, subset_univ _⟩
  | inter A B _ _ ha hb =>
    obtain ⟨U, F, hu, hxu, hf, huA⟩ := ha hx.1
    obtain ⟨V, G, hv, hxv, hg, hvB⟩ := hb hx.2
    refine ⟨U ∩ V, F ∪ G, hu.inter hv, ⟨hxu, hxv⟩, hf.union hg, fun p hp ↦ ?_⟩
    exact ⟨huA ⟨hp.1.1, fun h ↦ hp.2 (image_mono subset_union_left h)⟩,
      hvB ⟨hp.1.2, fun h ↦ hp.2 (image_mono subset_union_right h)⟩⟩
  | sUnion S _ ih =>
    obtain ⟨W, hw, hx⟩ := hx
    obtain ⟨U, F, hu, hxu, hf, h⟩ := ih W hw hx
    exact ⟨U, F, hu, hxu, hf, h.trans (subset_sUnion_of_mem hw)⟩

/-- Cylinders of compact sets are compact. -/
theorem isCompact_fst_preimage {K : Set X} (hK : IsCompact K) :
    IsCompact (fst ⁻¹' K : Set (AlexandroffDuplicate X)) := by
  refine isCompact_iff_ultrafilter_le_nhds.mpr fun 𝒰 h𝒰 ↦ ?_
  obtain ⟨x, hx, hle⟩ := isCompact_iff_ultrafilter_le_nhds.mp hK (𝒰.map fst)
    (le_principal_iff.mpr (show fst ⁻¹' K ∈ 𝒰 from le_principal_iff.mp h𝒰))
  by_cases hp : ∃ y, {outer y} ∈ 𝒰
  · obtain ⟨y, hy⟩ := hp
    refine ⟨outer y, ?_, le_trans (le_pure_iff.mpr hy) (pure_le_nhds _)⟩
    obtain ⟨q, hq, rfl⟩ := 𝒰.nonempty_of_mem (inter_mem (le_principal_iff.mp h𝒰) hy)
    exact hq
  · refine ⟨inner x, hx, fun s hs ↦ ?_⟩
    obtain ⟨o, hos, ho', hxo⟩ := mem_nhds_iff.mp hs
    obtain ⟨W, F, hW, hxW, hF, hsub⟩ := exists_block ho' hxo
    refine mem_of_superset (sdiff_mem (hle (hW.mem_nhds hxW)) ?_) (hsub.trans hos)
    refine Ultrafilter.compl_mem_iff_notMem.mpr fun h ↦ hp ?_
    obtain ⟨_, ⟨y, -, rfl⟩, hy⟩ := (Ultrafilter.finite_biUnion_mem_iff (hF.image outer)
      (s := fun q ↦ {q})).mp (by rwa [biUnion_of_singleton])
    exact ⟨y, hy⟩

end

/-- Every set containing the points other than `(y, true)` over a neighbourhood of `y` is a
neighbourhood of `(y, false)`, for `Y` a T₁ space. -/
theorem le_nhds_inner [T1Space Y] (y : Y) :
    comap fst (𝓝 y) ⊓ 𝓟 {outer y}ᶜ ≤ 𝓝 (inner y) := by
  intro s hs
  obtain ⟨W, hWs, ho, hw⟩ := mem_nhds_iff.mp hs
  obtain ⟨U, F, hu, hy, hf, hb⟩ := exists_block ho hw
  have hv : U \ (F \ {y}) ∈ 𝓝 y :=
    (hu.sdiff hf.sdiff.isClosed).mem_nhds ⟨hy, fun h ↦ h.2 rfl⟩
  refine mem_of_superset (inter_mem (mem_inf_of_left (preimage_mem_comap hv))
    (mem_inf_of_right (mem_principal_self _))) ?_
  rintro q ⟨⟨hq, hF⟩, hne⟩
  refine hWs (hb ⟨hq, ?_⟩)
  rintro ⟨z, hz, rfl⟩
  exact hF ⟨hz, fun he ↦ hne (congrArg outer (show z = y from he))⟩

/-- The neighbourhoods of an inner point of the duplicate of a T₁ space: a set is a neighbourhood of
`(y, false)` iff it contains every point other than `(y, true)` whose first coordinate lies in some
neighbourhood `W` of `y`. -/
theorem mem_nhds_inner_iff [T1Space Y] {y : Y} {s : Set (AlexandroffDuplicate Y)} :
    s ∈ 𝓝 (inner y) ↔ ∃ W ∈ 𝓝 y, ∀ q, fst q ∈ W → q ≠ outer y → q ∈ s := by
  constructor
  · intro hs
    have hs := le_nhds_inner y hs
    obtain ⟨t₁, ht₁, t₂, ht₂, rfl⟩ := mem_inf_iff.1 hs
    obtain ⟨W, hW, hWt⟩ := mem_comap.1 ht₁
    exact ⟨W, hW, fun q hqW hq ↦ ⟨hWt hqW, mem_principal.1 ht₂ hq⟩⟩
  · rintro ⟨W, hW, hWs⟩
    obtain ⟨U, hUW, hU, hyU⟩ := mem_nhds_iff.1 hW
    refine mem_of_superset (inter_mem ((isOpen_fst_preimage hU).mem_nhds hyU)
      ((isOpen_compl_singleton_outer y).mem_nhds (inner_ne_outer y y))) fun q hq ↦
      hWs q (hUW hq.1) hq.2

/-- The neighbourhood filter of an inner point: the preimage of the neighbourhoods of `y`, with
`(y, true)` removed. -/
theorem nhds_inner [T1Space Y] (y : Y) :
    𝓝 (inner y) = comap fst (𝓝 y) ⊓ 𝓟 {outer y}ᶜ :=
  le_antisymm (le_inf (continuous_fst.tendsto (inner y)).le_comap
    (le_principal_iff.2 ((isOpen_compl_singleton_outer y).mem_nhds (inner_ne_outer y y))))
    (le_nhds_inner y)

/-- The neighbourhood filter of an outer point is principal. -/
theorem nhds_outer (y : Y) : 𝓝 (outer y) = pure (outer y) :=
  isOpen_singleton_iff_nhds_eq_pure _ |>.1 (isOpen_singleton_outer y)

/-- The neighbourhoods of the points, for `Y` a T₁ space: the outer points are isolated, and a set
is a neighbourhood of `(y, false)` iff it contains every point other than `(y, true)` whose first
coordinate lies in some neighbourhood of `y`. -/
theorem isOpen_singleton_outer_and_mem_nhds_inner_iff [T1Space Y] :
    (∀ y : Y, IsOpen ({outer y} : Set (AlexandroffDuplicate Y))) ∧
    ∀ (y : Y) (s : Set (AlexandroffDuplicate Y)),
      s ∈ 𝓝 (inner y) ↔ ∃ W ∈ 𝓝 y, ∀ q, fst q ∈ W → q ≠ outer y → q ∈ s :=
  ⟨isOpen_singleton_outer, fun _ _ ↦ mem_nhds_inner_iff⟩

/-- The duplicate of a Hausdorff space is Hausdorff: an outer point is separated from anything by
its singleton and the complement; two inner points by the preimages of disjoint open sets. -/
instance t2Space [T2Space Y] : T2Space (AlexandroffDuplicate Y) := by
  refine ⟨fun p q hpq ↦ ?_⟩
  induction p using induction with
  | outer y =>
    exact ⟨{outer y}, {outer y}ᶜ, isOpen_singleton_outer y, isOpen_compl_singleton_outer y, rfl,
      fun h ↦ hpq h.symm, disjoint_compl_right⟩
  | inner y =>
    induction q using induction with
    | outer z =>
      exact ⟨{outer z}ᶜ, {outer z}, isOpen_compl_singleton_outer z, isOpen_singleton_outer z,
        fun h ↦ hpq h, rfl, disjoint_compl_left⟩
    | inner z =>
      have hyz : y ≠ z := fun h ↦ hpq (h ▸ rfl)
      obtain ⟨U, V, hU, hV, hyU, hzV, hUV⟩ := t2_separation hyz
      exact ⟨fst ⁻¹' U, fst ⁻¹' V, isOpen_fst_preimage hU, isOpen_fst_preimage hV, hyU, hzV,
        hUV.preimage fst⟩

/-- The duplicate of a compact space is compact. -/
instance compactSpace [CompactSpace Y] : CompactSpace (AlexandroffDuplicate Y) :=
  ⟨isCompact_fst_preimage (K := univ) isCompact_univ⟩

/-- The duplicate of a first countable T₁ space is first countable. -/
instance firstCountableTopology [FirstCountableTopology Y] [T1Space Y] :
    FirstCountableTopology (AlexandroffDuplicate Y) := ⟨fun p ↦ by
  induction p using induction with
  | inner y =>
    rw [nhds_inner]
    infer_instance
  | outer y =>
    rw [nhds_outer]
    infer_instance⟩

/-- The duplicate of a completely normal T₁ space is completely normal.

Let `s` and `t` be separated. Their inner parts are separated in `Y`, so they have disjoint
neighbourhoods `U₀` and `V₀`. Each inner point `(y, false)` of `s` has a neighbourhood `W_y` of `y`
such that no point other than `(y, true)` over `W_y` lies in `t`; the outer points of `s` together
with the points other than `(y, true)` over `W_y ∩ U₀`, for `(y, false) ∈ s`, form a neighbourhood
of `s`. Likewise for `t`, and the two are disjoint. -/
instance completelyNormalSpace [CompletelyNormalSpace Y] [T1Space Y] :
    CompletelyNormalSpace (AlexandroffDuplicate Y) := by
  refine ⟨fun s t hst hts ↦ ?_⟩
  have h₀ : Disjoint (closure (inner ⁻¹' s)) (inner ⁻¹' t) :=
    (hst.preimage inner).mono_left (continuous_inner.closure_preimage_subset s)
  have h₁ : Disjoint (inner ⁻¹' s) (closure (inner ⁻¹' t)) :=
    (hts.preimage inner).mono_right (continuous_inner.closure_preimage_subset t)
  obtain ⟨U₀, hU₀, V₀, hV₀, hUV⟩ :=
    Filter.disjoint_iff.1 (CompletelyNormalSpace.completely_normal h₀ h₁)
  -- neighbourhoods of the inner points of `s` avoiding `t`, and conversely
  have hs : ∀ y ∈ inner ⁻¹' s, ∃ W ∈ 𝓝 y, ∀ q, fst q ∈ W → q ≠ outer y → q ∉ t := fun y hy ↦
    mem_nhds_inner_iff.1 (isClosed_closure.isOpen_compl.mem_nhds
      (disjoint_left.1 hts hy)) |>.imp fun W ⟨hW, hWt⟩ ↦
        ⟨hW, fun q hq hqy hqt ↦ hWt q hq hqy (subset_closure hqt)⟩
  have ht : ∀ y ∈ inner ⁻¹' t, ∃ W ∈ 𝓝 y, ∀ q, fst q ∈ W → q ≠ outer y → q ∉ s := fun y hy ↦
    mem_nhds_inner_iff.1 (isClosed_closure.isOpen_compl.mem_nhds
      (disjoint_right.1 hst hy)) |>.imp fun W ⟨hW, hWs⟩ ↦
        ⟨hW, fun q hq hqy hqs ↦ hWs q hq hqy (subset_closure hqs)⟩
  choose! Ws hWs hWst using hs
  choose! Wt hWt hWts using ht
  have hst' : Disjoint s t := hts.mono_right subset_closure
  let Os : Set (AlexandroffDuplicate Y) := {q | q ∈ s ∧ q.2 = true} ∪
    {q | ∃ y ∈ inner ⁻¹' s, fst q ∈ Ws y ∩ U₀ ∧ q ≠ outer y}
  let Ot : Set (AlexandroffDuplicate Y) := {q | q ∈ t ∧ q.2 = true} ∪
    {q | ∃ y ∈ inner ⁻¹' t, fst q ∈ Wt y ∩ V₀ ∧ q ≠ outer y}
  have key : ∀ (u : Set (AlexandroffDuplicate Y)) (W : Y → Set Y) (U : Set Y),
      U ∈ 𝓝ˢ (inner ⁻¹' u) → (∀ y ∈ inner ⁻¹' u, W y ∈ 𝓝 y) →
      ({q | q ∈ u ∧ q.2 = true} ∪ {q | ∃ y ∈ inner ⁻¹' u, fst q ∈ W y ∩ U ∧ q ≠ outer y}) ∈
        𝓝ˢ u := by
    intro u W U hU hW
    refine mem_nhdsSet_iff_forall.2 fun p hp ↦ ?_
    induction p using induction with
    | outer y =>
      rw [nhds_outer]
      exact mem_pure.2 (.inl ⟨hp, rfl⟩)
    | inner y =>
      exact mem_nhds_inner_iff.2 ⟨W y ∩ U, inter_mem (hW y hp)
        (mem_nhdsSet_iff_forall.1 hU y hp), fun q hq hqy ↦ .inr ⟨y, hp, hq, hqy⟩⟩
  refine Filter.disjoint_iff.2 ⟨Os, key s Ws U₀ hU₀ hWs, Ot, key t Wt V₀ hV₀ hWt, ?_⟩
  refine disjoint_left.2 fun q hqs hqt ↦ ?_
  rcases hqs with ⟨hqs, -⟩ | ⟨y, hy, ⟨hqy, hqU⟩, hqne⟩ <;>
    rcases hqt with ⟨hqt, -⟩ | ⟨z, hz, ⟨hqz, hqV⟩, hqne'⟩
  · exact disjoint_left.1 hst' hqs hqt
  · exact hWts z hz q hqz hqne' hqs
  · exact hWst y hy q hqy hqne hqt
  · exact disjoint_left.1 hUV hqU hqV

/-- The duplicate of a nonempty space is not connected: an outer singleton is open and closed. -/
theorem not_preconnectedSpace [Nonempty Y] : ¬PreconnectedSpace (AlexandroffDuplicate Y) := by
  intro _
  obtain ⟨y⟩ := ‹Nonempty Y›
  rcases isClopen_iff.1 (isClopen_singleton_outer y) with h | h
  · exact (singleton_nonempty _).ne_empty h
  · have hm : inner y ∈ ({outer y} : Set (AlexandroffDuplicate Y)) := by
      rw [h]
      exact mem_univ _
    exact inner_ne_outer y y hm

/-- The duplicate of a nonempty T₁ space without isolated points is not locally connected: the
component of an inner point lies in the complement of every outer singleton, but every
neighbourhood of the point contains outer points. -/
theorem not_locallyConnectedSpace [Nonempty Y] [T1Space Y] [∀ y : Y, (𝓝[≠] y).NeBot] :
    ¬LocallyConnectedSpace (AlexandroffDuplicate Y) := by
  intro _
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨W, hW, hWC⟩ := mem_nhds_inner_iff.1
    (isOpen_connectedComponent.mem_nhds (mem_connectedComponent (x := inner y)))
  have hmem : W ∩ {y}ᶜ ∈ 𝓝[≠] y := inter_mem (mem_nhdsWithin_of_mem_nhds hW) self_mem_nhdsWithin
  obtain ⟨z, hzW, hzy⟩ := Filter.nonempty_of_mem hmem
  have h := hWC (outer z) hzW fun h ↦ hzy (outer_inj.1 h)
  exact (isClopen_singleton_outer z).compl.connectedComponent_subset
    (fun h ↦ inner_ne_outer y z h) h (mem_singleton _)

/-- The duplicate of an uncountable space does not satisfy the countable chain condition: the outer
singletons are uncountably many pairwise disjoint nonempty open sets. -/
theorem not_countableChainCondition (hY : ¬Countable Y) :
    ¬∀ S : Set (Set (AlexandroffDuplicate Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  have hS := h (range fun y ↦ {outer y})
    (by rintro _ ⟨y, rfl⟩; exact ⟨isOpen_singleton_outer y, singleton_nonempty _⟩)
    (by
      rintro _ ⟨y, rfl⟩ _ ⟨z, rfl⟩ hne
      exact disjoint_singleton.2 fun h ↦ hne (by simp only [h]))
  refine hY (countable_univ_iff.1 ((hS.preimage fun y z h ↦ ?_).mono fun y _ ↦
    mem_range_self (f := fun y ↦ ({outer y} : Set (AlexandroffDuplicate Y))) y))
  exact outer_inj.1 (singleton_eq_singleton_iff.1 h)

end AlexandroffDuplicate

end TopologyByExample
