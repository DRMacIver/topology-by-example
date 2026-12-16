/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Sapirovskii.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle01

/-!
# `TopologyByExample.Theorems.DeLaVega.Bundle01`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.DeLaVega.GdeltaDensity
section _Consolidated_001

/-!
# Closed `G_δ` sets inside closures of countable sets

A compact Hausdorff space `X` of countable tightness contains a nonempty closed `G_δ` set `H` with
`H ⊆ closure S` for some countable `S` (Juhász; Arhangel'skiĭ). If `X` is moreover homogeneous,
every point lies in such a set.

## Proof

Suppose not. By recursion on `α < ω₁` choose points `x α` and closed `G_δ` sets `H α`: the
intersection `F α = ⋂_{β < α} H β` is a nonempty closed `G_δ` set (a countable intersection of a
decreasing family of nonempty compact sets), so it is not contained in the closure of the countable
set `S α = {x β | β < α}`; pick `x α ∈ F α \ closure (S α)` and let `H α` be `F α` intersected with
a zero set containing `x α` and missing `closure (S α)`. A point `p` in every
`closure {x β | β ≥ α}` lies in `closure (S γ)` for some `γ` by countable tightness, and also in
`H γ`, which misses `closure (S γ)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0080

universe u

section Zero

variable {X : Type u} [TopologicalSpace X]

/-- In a normal `T₁` space, a point outside a closed set `K` lies in a closed `G_δ` set disjoint
from `K`. -/
theorem exists_isClosed_isGδ_mem_disjoint [NormalSpace X] [T1Space X] {x : X} {K : Set X}
    (hK : IsClosed K) (hx : x ∉ K) :
    ∃ Z : Set X, IsClosed Z ∧ IsGδ Z ∧ x ∈ Z ∧ Disjoint Z K := by
  obtain ⟨f, hf0, hf1, -⟩ :=
    exists_continuous_zero_one_of_isClosed isClosed_singleton hK (disjoint_singleton_left.2 hx)
  refine ⟨f ⁻¹' {0}, isClosed_singleton.preimage f.continuous,
    (isClosed_singleton (x := (0 : ℝ))).isGδ.preimage f.continuous, hf0 rfl, ?_⟩
  refine disjoint_left.2 fun y hy hyK ↦ ?_
  have h1 : f y = 1 := hf1 hyK
  have h0 : f y = 0 := hy
  rw [h0] at h1
  exact zero_ne_one h1

end Zero

section Recursion

variable {X : Type} [TopologicalSpace X] [Nonempty X]

open Classical in
/-- One step of the recursion: a point together with a closed `G_δ` set containing it, inside `F`
and disjoint from `closure S`, if there is one. -/
def nextPair (F S : Set X) : X × Set X :=
  if h : ∃ p : X × Set X, p.1 ∈ p.2 ∧ p.2 ⊆ F ∧ IsClosed p.2 ∧ IsGδ p.2 ∧
      Disjoint p.2 (closure S) then h.choose
  else (Classical.arbitrary X, ∅)

/-- The step of the recursion succeeds whenever a suitable pair exists. -/
theorem nextPair_spec {F S : Set X} (h : ∃ p : X × Set X, p.1 ∈ p.2 ∧ p.2 ⊆ F ∧ IsClosed p.2 ∧
      IsGδ p.2 ∧ Disjoint p.2 (closure S)) :
    (nextPair F S).1 ∈ (nextPair F S).2 ∧ (nextPair F S).2 ⊆ F ∧ IsClosed (nextPair F S).2 ∧
      IsGδ (nextPair F S).2 ∧ Disjoint (nextPair F S).2 (closure S) := by
  simp only [nextPair, h, ↓reduceDIte]
  exact h.choose_spec

/-- The recursively chosen pairs `(x α, H α)`, `α < ω₁`. -/
def freePairs (X : Type) [TopologicalSpace X] [Nonempty X] : OmegaOne → X × Set X :=
  wellFounded_lt.fix fun a rec ↦
    nextPair (⋂ b : Iio a, (rec b.val b.prop).2) (range fun b : Iio a ↦ (rec b.val b.prop).1)

/-- The intersection of the earlier sets. -/
def pastInter (a : OmegaOne) : Set X := ⋂ b : Iio a, (freePairs X b.val).2

/-- The earlier points. -/
def pastPoints (a : OmegaOne) : Set X := range fun b : Iio a ↦ (freePairs X b.val).1

/-- The recursion equation for `freePairs`. -/
theorem freePairs_eq (a : OmegaOne) :
    freePairs X a = nextPair (pastInter a) (pastPoints a) := by
  rw [freePairs, wellFounded_lt.fix_eq]
  rfl

/-- Countably many earlier points. -/
theorem countable_pastPoints (a : OmegaOne) : (pastPoints (X := X) a).Countable := by
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact countable_range _

/-- The pairs have the required properties, as long as no nonempty closed `G_δ` set lies in the
closure of a countable set. -/
theorem freePairs_spec [CompactSpace X] [T2Space X]
    (hno : ∀ H : Set X, IsClosed H → IsGδ H → H.Nonempty → ∀ S : Set X, S.Countable →
      ¬ H ⊆ closure S) (a : OmegaOne) :
    (freePairs X a).1 ∈ (freePairs X a).2 ∧ (freePairs X a).2 ⊆ pastInter a ∧
      IsClosed (freePairs X a).2 ∧ IsGδ (freePairs X a).2 ∧
      Disjoint (freePairs X a).2 (closure (pastPoints a)) := by
  induction a using WellFoundedLT.induction with
  | _ a ih =>
  rw [freePairs_eq]
  apply nextPair_spec
  have hcl : IsClosed (pastInter (X := X) a) := isClosed_iInter fun b ↦ (ih b.val b.prop).2.2.1
  have hGδ : IsGδ (pastInter (X := X) a) := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    exact IsGδ.iInter fun b ↦ (ih b.val b.prop).2.2.2.1
  have hmono : ∀ b c : Iio a, b.val ≤ c.val → (freePairs X c.val).2 ⊆ (freePairs X b.val).2 := by
    intro b c hbc
    rcases hbc.lt_or_eq with hlt | heq
    · exact (ih c.val c.prop).2.1.trans (iInter_subset_of_subset ⟨b.val, hlt⟩ Subset.rfl)
    · rw [heq]
  have hne : (pastInter (X := X) a).Nonempty := by
    rcases isEmpty_or_nonempty (Iio a) with hI | hI
    · simp [pastInter]
    · refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ ?_
        (fun b ↦ ⟨_, (ih b.val b.prop).1⟩) (fun b ↦ (ih b.val b.prop).2.2.1.isCompact)
        (fun b ↦ (ih b.val b.prop).2.2.1)
      intro b c
      rcases le_total b.val c.val with h | h
      · exact ⟨c, hmono b c h, Subset.rfl⟩
      · exact ⟨b, Subset.rfl, hmono c b h⟩
  have hnot := hno _ hcl hGδ hne _ (countable_pastPoints a)
  obtain ⟨x, hxF, hxS⟩ := not_subset.1 hnot
  obtain ⟨Z, hZc, hZg, hxZ, hZd⟩ := exists_isClosed_isGδ_mem_disjoint isClosed_closure hxS
  exact ⟨(x, pastInter a ∩ Z), ⟨hxF, hxZ⟩, inter_subset_left, hcl.inter hZc, hGδ.inter hZg,
    hZd.mono_left inter_subset_right⟩

/-- **Juhász's lemma.** A nonempty compact Hausdorff space of countable tightness contains a
nonempty closed `G_δ` set lying in the closure of a countable set. -/
theorem exists_isClosed_isGδ_subset_closure_countable [CompactSpace X] [T2Space X]
    [CountablyTightSpace X] :
    ∃ H : Set X, IsClosed H ∧ IsGδ H ∧ H.Nonempty ∧ ∃ S : Set X, S.Countable ∧
      H ⊆ closure S := by
  by_contra hcon
  have hno : ∀ H : Set X, IsClosed H → IsGδ H → H.Nonempty → ∀ S : Set X, S.Countable →
      ¬ H ⊆ closure S := fun H h1 h2 h3 S hS h4 ↦ hcon ⟨H, h1, h2, h3, S, hS, h4⟩
  have hspec := freePairs_spec hno
  set x : OmegaOne → X := fun a ↦ (freePairs X a).1
  -- the sets decrease
  have hmono : ∀ b c : OmegaOne, b ≤ c → (freePairs X c).2 ⊆ (freePairs X b).2 := by
    intro b c hbc
    rcases hbc.lt_or_eq with hlt | heq
    · exact (hspec c).2.1.trans (iInter_subset_of_subset ⟨b, hlt⟩ Subset.rfl)
    · rw [heq]
  let T : OmegaOne → Set X := fun a ↦ closure (x '' Ici a)
  have hT : (⋂ a, T a).Nonempty := by
    refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed T ?_
      (fun a ↦ ⟨x a, subset_closure ⟨a, self_mem_Ici, rfl⟩⟩)
      (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
    intro b c
    exact ⟨max b c, closure_mono (image_mono (Ici_subset_Ici.2 (le_max_left _ _))),
      closure_mono (image_mono (Ici_subset_Ici.2 (le_max_right _ _)))⟩
  obtain ⟨p, hp⟩ := hT
  have hp0 : p ∈ closure (range x) :=
    closure_mono (image_subset_range _ _) (mem_iInter.1 hp (Classical.arbitrary _))
  obtain ⟨C, hCx, hCc, hpC⟩ := CountablyTightSpace.out _ p hp0
  have hidx : ∀ c : C, ∃ b, x b = c.val := fun c ↦ hCx c.prop
  choose idx hidx using hidx
  have : Countable C := hCc.to_subtype
  obtain ⟨m, hm⟩ := OmegaOne.bddAbove_of_countable (countable_range idx)
  obtain ⟨γ, hγ⟩ := exists_gt m
  have hCS : C ⊆ pastPoints γ := fun c hc ↦
    ⟨⟨idx ⟨c, hc⟩, (hm ⟨⟨c, hc⟩, rfl⟩).trans_lt hγ⟩, hidx ⟨c, hc⟩⟩
  have hp1 : p ∈ closure (pastPoints γ) := closure_mono hCS hpC
  have hp2 : p ∈ (freePairs X γ).2 := by
    have hTγ : T γ ⊆ (freePairs X γ).2 := by
      refine closure_minimal ?_ (hspec γ).2.2.1
      rintro _ ⟨d, hd, rfl⟩
      exact hmono γ d hd (hspec d).1
    exact hTγ (mem_iInter.1 hp γ)
  exact disjoint_left.1 (hspec γ).2.2.2.2 hp2 hp1

end Recursion

/-- In a homogeneous compact Hausdorff space of countable tightness, every point lies in a closed
`G_δ` set contained in the closure of a countable set. -/
theorem exists_mem_isClosed_isGδ_subset_closure_countable {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [CountablyTightSpace X] (hX : IsHomogeneousSpace X) (z : X) :
    ∃ H : Set X, IsClosed H ∧ IsGδ H ∧ z ∈ H ∧ ∃ S : Set X, S.Countable ∧ H ⊆ closure S := by
  have : Nonempty X := ⟨z⟩
  obtain ⟨H, hHc, hHg, ⟨e, he⟩, S, hS, hHS⟩ :=
    exists_isClosed_isGδ_subset_closure_countable (X := X)
  obtain ⟨h, rfl⟩ := hX e z
  refine ⟨h '' H, ?_, ?_, mem_image_of_mem _ he, h '' S, hS.image _, ?_⟩
  · rw [h.image_eq_preimage_symm]; exact hHc.preimage h.symm.continuous
  · rw [h.image_eq_preimage_symm]; exact hHg.preimage h.symm.continuous
  · rw [← h.image_closure]; exact image_mono hHS

end TopologyByExample.OpenProblems.Solutions.TbeOp0080

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.DeLaVega.Traces
section _Consolidated_002

/-!
# Closed subspaces of density at most `𝔠` in countably tight compacta

Let `X` be a compact Hausdorff space of countable tightness and `Y ⊆ X` a closed set with a dense
subset `D` of at most `𝔠` points. Then there is a family `𝒪` of at most `𝔠` open sets of `X` such
that every compact `T ⊆ Y` and open `G ⊇ T` admit `O ∈ 𝒪` with `T ⊆ O` and `O ∩ Y ⊆ G`. (This is
the content of `w(Y) ≤ 𝔠`, through the equality of weight and network weight for compacta.)
Consequently the traces `H ∩ Y` of closed `G_δ` sets `H` of `X` number at most `𝔠`.

## Proof

For each pair of countable sets `C₁, C₂ ⊆ D` with disjoint closures fix disjoint open sets
`U ⊇ closure C₁` and `V ⊇ closure C₂`. Distinct points of `Y` are separated by some such pair (by
regularity and countable tightness), so by compactness of `Y \ G` each point of `G ∩ Y` has a finite
intersection of the `U`'s as a neighbourhood whose trace on `Y` lies in `G`; by compactness of `T`,
finitely many of these cover `T`. The family `𝒪` of finite unions of finite intersections of these
sets has at most `𝔠` members.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0080

section Cardinal

/-- Finite subsets of a type of size at most `𝔠` number at most `𝔠`. -/
theorem mk_finset_le_continuum {α : Type} (h : #α ≤ 𝔠) : #(Finset α) ≤ 𝔠 := by
  classical
  exact calc #(Finset α) ≤ #(List α) := mk_le_of_surjective List.toFinset_surjective
    _ ≤ max ℵ₀ #α := mk_list_le_max α
    _ ≤ 𝔠 := max_le aleph0_le_continuum h

/-- Sequences in a type of size at most `𝔠` number at most `𝔠`. -/
theorem mk_nat_arrow_le_continuum {α : Type} (h : #α ≤ 𝔠) : #(ℕ → α) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, mk_nat, lift_aleph0]
  exact (power_le_power_right h).trans_eq continuum_power_aleph0

/-- Countable subsets of a set of size at most `𝔠` number at most `𝔠`. -/
theorem mk_countable_subsets_le {X : Type} {D : Set X} (hD : #D ≤ 𝔠) :
    #{C : Set X // C ⊆ D ∧ C.Countable} ≤ 𝔠 := by
  have h := TbeOp0521.mk_smallSubsets_le (κ := ℵ₀) le_rfl (S := D)
    (by rwa [two_power_aleph0])
  rw [two_power_aleph0] at h
  refine le_trans ?_ h
  refine mk_le_of_injective (f := fun C ↦ ⟨C.val, C.property.1,
    le_aleph0_iff_set_countable.2 C.property.2⟩) ?_
  intro C C' hCC'
  have h' := congrArg Subtype.val hCC'
  exact Subtype.ext h'

end Cardinal

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Pairs of countable subsets of `D` with disjoint closures. -/
def SepPair (D : Set X) : Type :=
  {p : Set X × Set X // p.1 ⊆ D ∧ p.1.Countable ∧ p.2 ⊆ D ∧ p.2.Countable ∧
    Disjoint (closure p.1) (closure p.2)}

omit [CompactSpace X] [T2Space X] in
/-- There are at most `𝔠` separating pairs. -/
theorem mk_sepPair_le {D : Set X} (hD : #D ≤ 𝔠) : #(SepPair D) ≤ 𝔠 := by
  let g : SepPair D → {C : Set X // C ⊆ D ∧ C.Countable} × {C : Set X // C ⊆ D ∧ C.Countable} :=
    fun p ↦ (⟨p.val.1, p.property.1, p.property.2.1⟩, ⟨p.val.2, p.property.2.2.1,
      p.property.2.2.2.1⟩)
  have hg : Injective g := by
    intro p p' h
    simp only [g, Prod.mk.injEq, Subtype.mk.injEq] at h
    exact Subtype.ext (Prod.ext h.1 h.2)
  calc #(SepPair D) ≤ #({C : Set X // C ⊆ D ∧ C.Countable} ×
        {C : Set X // C ⊆ D ∧ C.Countable}) := mk_le_of_injective hg
    _ = #{C : Set X // C ⊆ D ∧ C.Countable} * #{C : Set X // C ⊆ D ∧ C.Countable} := by
        simp only [mk_prod, lift_id]
    _ ≤ 𝔠 * 𝔠 := mul_le_mul' (mk_countable_subsets_le hD) (mk_countable_subsets_le hD)
    _ = 𝔠 := continuum_mul_self

/-- Disjoint open sets around the closures of a separating pair. -/
theorem exists_sepOpen {D : Set X} (p : SepPair D) :
    ∃ UV : Set X × Set X, IsOpen UV.1 ∧ IsOpen UV.2 ∧ closure p.val.1 ⊆ UV.1 ∧
      closure p.val.2 ⊆ UV.2 ∧ Disjoint UV.1 UV.2 := by
  obtain ⟨U, V, hU, hV, hpU, hpV, hUV⟩ :=
    normal_separation isClosed_closure isClosed_closure p.property.2.2.2.2
  exact ⟨(U, V), hU, hV, hpU, hpV, hUV⟩

/-- The chosen separating open sets. -/
def sepOpen {D : Set X} (p : SepPair D) : Set X × Set X := (exists_sepOpen p).choose

/-- The basic open sets: `inl p` gives the first separating open set of `p`, `inr p` the second. -/
def sepSet {D : Set X} : SepPair D ⊕ SepPair D → Set X
  | Sum.inl p => (sepOpen p).1
  | Sum.inr p => (sepOpen p).2

/-- The basic sets are open. -/
theorem isOpen_sepSet {D : Set X} (i : SepPair D ⊕ SepPair D) : IsOpen (sepSet i) := by
  rcases i with p | p
  · exact (exists_sepOpen p).choose_spec.1
  · exact (exists_sepOpen p).choose_spec.2.1

/-- Two distinct points of `Y` are separated by a separating pair. -/
theorem exists_sepPair [CountablyTightSpace X]
    {Y D : Set X} (hYD : Y ⊆ closure D) {x y : X} (hx : x ∈ Y) (hy : y ∈ Y)
    (hxy : x ≠ y) : ∃ p : SepPair D, x ∈ (sepOpen p).1 ∧ y ∈ (sepOpen p).2 := by
  obtain ⟨A', B', hA', hB', hxA', hyB', hAB'⟩ := t2_separation hxy
  obtain ⟨t, ht, htc, htA⟩ := exists_mem_nhds_isClosed_subset (hA'.mem_nhds hxA')
  obtain ⟨s, hs, hsc, hsB⟩ := exists_mem_nhds_isClosed_subset (hB'.mem_nhds hyB')
  have hxD : x ∈ closure (interior t ∩ D) :=
    isOpen_interior.inter_closure ⟨mem_interior_iff_mem_nhds.2 ht, hYD hx⟩
  have hyD : y ∈ closure (interior s ∩ D) :=
    isOpen_interior.inter_closure ⟨mem_interior_iff_mem_nhds.2 hs, hYD hy⟩
  obtain ⟨C₁, hC₁, hC₁c, hxC₁⟩ := CountablyTightSpace.out _ x hxD
  obtain ⟨C₂, hC₂, hC₂c, hyC₂⟩ := CountablyTightSpace.out _ y hyD
  have h1 : closure C₁ ⊆ A' :=
    (closure_minimal (hC₁.trans (inter_subset_left.trans interior_subset)) htc).trans htA
  have h2 : closure C₂ ⊆ B' :=
    (closure_minimal (hC₂.trans (inter_subset_left.trans interior_subset)) hsc).trans hsB
  let p : SepPair D := ⟨(C₁, C₂), hC₁.trans inter_subset_right, hC₁c,
    hC₂.trans inter_subset_right, hC₂c, hAB'.mono h1 h2⟩
  have hspec := (exists_sepOpen p).choose_spec
  exact ⟨p, hspec.2.2.1 hxC₁, hspec.2.2.2.1 hyC₂⟩

/-- A point of `Y ∩ G` has a finite intersection of basic open sets as a neighbourhood whose
trace on `Y` lies in `G`. -/
theorem exists_finset_inter [CountablyTightSpace X]
    {Y D : Set X} (hY : IsClosed Y) (hYD : Y ⊆ closure D) {G : Set X}
    (hG : IsOpen G) {x : X} (hxY : x ∈ Y) (hxG : x ∈ G) :
    ∃ f : Finset (SepPair D ⊕ SepPair D), x ∈ (⋂ i ∈ f, sepSet i) ∧
      (⋂ i ∈ f, sepSet i) ∩ Y ⊆ G := by
  classical
  have hK : IsCompact (Y \ G) := (hY.inter hG.isClosed_compl).isCompact
  have hsep : ∀ y : ↥(Y \ G), ∃ p : SepPair D, x ∈ (sepOpen p).1 ∧ y.val ∈ (sepOpen p).2 :=
    fun y ↦ exists_sepPair hYD hxY y.property.1 fun h ↦ y.property.2 (h ▸ hxG)
  choose p hp using hsep
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun y ↦ (sepOpen (p y)).2)
    (fun y ↦ isOpen_sepSet (Sum.inr (p y))) fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, (hp ⟨y, hy⟩).2⟩
  refine ⟨t.image fun y ↦ Sum.inl (p y), ?_, ?_⟩
  · simp only [Finset.mem_image, iInter_exists, biInter_and', iInter_iInter_eq_right]
    exact mem_iInter₂.2 fun y _ ↦ (hp y).1
  · rintro z ⟨hz, hzY⟩
    by_contra hzG
    obtain ⟨y, hyt, hzy⟩ := mem_iUnion₂.1 (ht ⟨hzY, hzG⟩)
    have hzU : z ∈ (sepOpen (p y)).1 :=
      mem_iInter₂.1 hz (Sum.inl (p y)) (Finset.mem_image_of_mem _ hyt)
    exact disjoint_left.1 (exists_sepOpen (p y)).choose_spec.2.2.2.2 hzU hzy

/-- The family of finite unions of finite intersections of basic open sets. -/
def basicFamily (D : Set X) : Set (Set X) :=
  range fun F : Finset (Finset (SepPair D ⊕ SepPair D)) ↦ ⋃ f ∈ F, ⋂ i ∈ f, sepSet i

/-- The basic family has at most `𝔠` members. -/
theorem mk_basicFamily_le {D : Set X} (hD : #D ≤ 𝔠) : #(basicFamily D) ≤ 𝔠 := by
  have h1 : #(SepPair D ⊕ SepPair D) ≤ 𝔠 := by
    simp only [mk_sum, lift_id]
    exact (add_le_add (mk_sepPair_le hD) (mk_sepPair_le hD)).trans_eq continuum_add_self
  exact mk_range_le.trans (mk_finset_le_continuum (mk_finset_le_continuum h1))

/-- Members of the basic family are open. -/
theorem isOpen_of_mem_basicFamily {D : Set X} {O : Set X} (hO : O ∈ basicFamily D) : IsOpen O := by
  obtain ⟨F, rfl⟩ := hO
  exact isOpen_biUnion fun f _ ↦ isOpen_biInter_finset fun i _ ↦ isOpen_sepSet i

/-- **The approximation property.** A compact subset `T` of `Y` inside an open set `G` lies in a
member `O` of the basic family whose trace on `Y` lies in `G`. -/
theorem exists_mem_basicFamily [CountablyTightSpace X]
    {Y D : Set X} (hY : IsClosed Y) (hYD : Y ⊆ closure D) {T G : Set X}
    (hT : IsCompact T) (hTY : T ⊆ Y) (hG : IsOpen G) (hTG : T ⊆ G) :
    ∃ O ∈ basicFamily D, T ⊆ O ∧ O ∩ Y ⊆ G := by
  classical
  have hloc : ∀ x : T, ∃ f : Finset (SepPair D ⊕ SepPair D), x.val ∈ (⋂ i ∈ f, sepSet i) ∧
      (⋂ i ∈ f, sepSet i) ∩ Y ⊆ G := fun x ↦
    exists_finset_inter hY hYD hG (hTY x.property) (hTG x.property)
  choose f hf using hloc
  obtain ⟨t, ht⟩ := hT.elim_finite_subcover (fun x ↦ ⋂ i ∈ f x, sepSet i)
    (fun x ↦ isOpen_biInter_finset fun i _ ↦ isOpen_sepSet i)
    fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, (hf ⟨x, hx⟩).1⟩
  refine ⟨_, ⟨t.image f, rfl⟩, ?_, ?_⟩
  · intro z hz
    obtain ⟨x, hxt, hzx⟩ := mem_iUnion₂.1 (ht hz)
    exact mem_iUnion₂.2 ⟨f x, Finset.mem_image_of_mem _ hxt, hzx⟩
  · rintro z ⟨hz, hzY⟩
    obtain ⟨g, hg, hzg⟩ := mem_iUnion₂.1 hz
    obtain ⟨x, -, rfl⟩ := Finset.mem_image.1 hg
    exact (hf x).2 ⟨hzg, hzY⟩

/-- **Counting traces.** If `Y` is closed with a dense subset of at most `𝔠` points, then the
traces on `Y` of any family of closed `G_δ` sets number at most `𝔠`. -/
theorem mk_range_inter_le [CountablyTightSpace X]
    {Y D : Set X} (hY : IsClosed Y) (hYD : Y ⊆ closure D) (hD : #D ≤ 𝔠)
    {ι : Type} (H : ι → Set X) (hH : ∀ i, IsClosed (H i) ∧ IsGδ (H i)) :
    #(range fun i ↦ H i ∩ Y) ≤ 𝔠 := by
  have hsub : (range fun i ↦ H i ∩ Y) ⊆
      range fun c : ℕ → basicFamily D ↦ (⋂ n, (c n).val) ∩ Y := by
    rintro _ ⟨i, rfl⟩
    obtain ⟨G, hGo, hGe⟩ := isGδ_iff_eq_iInter_nat.1 (hH i).2
    have hT : IsCompact (H i ∩ Y) := ((hH i).1.inter hY).isCompact
    have hO : ∀ n, ∃ O ∈ basicFamily D, H i ∩ Y ⊆ O ∧ O ∩ Y ⊆ G n := fun n ↦
      exists_mem_basicFamily hY hYD hT inter_subset_right (hGo n)
        (inter_subset_left.trans (hGe ▸ iInter_subset _ n))
    choose O hOm hOT hOG using hO
    refine ⟨fun n ↦ ⟨O n, hOm n⟩, ?_⟩
    apply Subset.antisymm
    · rintro z ⟨hz, hzY⟩
      refine ⟨?_, hzY⟩
      rw [hGe]
      exact mem_iInter.2 fun n ↦ hOG n ⟨mem_iInter.1 hz n, hzY⟩
    · intro z hz
      exact ⟨mem_iInter.2 fun n ↦ hOT n hz, hz.2⟩
  exact (mk_le_mk_of_subset hsub).trans
    (mk_range_le.trans (mk_nat_arrow_le_continuum (mk_basicFamily_le hD)))

/-- If `X` has a dense subset of at most `𝔠` points, then `X` has at most `𝔠` closed `G_δ`
subsets. -/
theorem mk_closedGδ_le [CountablyTightSpace X] {D : Set X} (hD : #D ≤ 𝔠) (hdense : Dense D) :
    #{H : Set X // IsClosed H ∧ IsGδ H} ≤ 𝔠 := by
  have h := mk_range_inter_le (Y := univ) isClosed_univ (fun x _ ↦ hdense x) hD
    (fun H : {H : Set X // IsClosed H ∧ IsGδ H} ↦ H.val) fun H ↦ H.property
  refine le_trans (mk_le_of_injective (f := fun H ↦ ⟨H.val ∩ univ, H, rfl⟩) ?_) h
  intro H H' hHH'
  have := congrArg Subtype.val hHH'
  simp only [inter_univ] at this
  exact Subtype.ext this

end TopologyByExample.OpenProblems.Solutions.TbeOp0080

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.DeLaVega.Pseudobase
section _Consolidated_003

/-!
# Pseudobases of size `𝔠` on closed subspaces of density at most `𝔠`

A family `𝓑` of sets is a *pseudobase at `y`* if for every `z ≠ y` some member of `𝓑` contains `y`
but not `z`.

* If `H = ⋂ₙ Gₙ` with `Gₙ` open and `H ⊆ closure S` with `S` countable, then the sets `Gₙ` together
  with the complements of the closures of subsets of `S` form a family of at most `𝔠` open sets
  that is a pseudobase at every point of `H`.
* In a compact Hausdorff space of countable tightness in which every point lies in such a set `H`,
  every closed set `Y` with a dense subset of at most `𝔠` points carries a family of at most `𝔠`
  open sets that is a pseudobase at every point of `Y`: by `mk_range_inter_le`, at most `𝔠` of the
  sets `H` are needed to cover `Y`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0080

variable {X : Type} [TopologicalSpace X]

/-- `𝓑` is a pseudobase at `y`: every point other than `y` is excluded by a member of `𝓑`
containing `y`. -/
def IsPseudobaseAt (𝓑 : Set (Set X)) (y : X) : Prop :=
  ∀ z, z ≠ y → ∃ P ∈ 𝓑, y ∈ P ∧ z ∉ P

/-- The family attached to `H = ⋂ₙ Gₙ ⊆ closure S`. -/
def psiFamily (G : ℕ → Set X) (S : Set X) : Set (Set X) :=
  range G ∪ (fun C ↦ (closure C)ᶜ) '' 𝒫 S

/-- The family attached to `H` consists of open sets. -/
theorem isOpen_of_mem_psiFamily {G : ℕ → Set X} (hG : ∀ n, IsOpen (G n)) {S P : Set X}
    (hP : P ∈ psiFamily G S) : IsOpen P := by
  rcases hP with ⟨n, rfl⟩ | ⟨C, -, rfl⟩
  · exact hG n
  · exact isClosed_closure.isOpen_compl

/-- The family attached to `H` has at most `𝔠` members when `S` is countable. -/
theorem mk_psiFamily_le (G : ℕ → Set X) {S : Set X} (hS : S.Countable) :
    #(psiFamily G S) ≤ 𝔠 := by
  have h1 : #(range G) ≤ 𝔠 :=
    (mk_le_aleph0_iff.2 (countable_range G).to_subtype).trans aleph0_le_continuum
  have h2 : #((fun C ↦ (closure C)ᶜ) '' 𝒫 S) ≤ 𝔠 := by
    refine mk_image_le.trans ?_
    have hP : #(𝒫 S) = #(Set S) := by
      rw [← mk_congr (Equiv.Set.powerset S)]
    rw [hP, mk_set, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero (mk_le_aleph0_iff.2 hS.to_subtype)
  exact (mk_union_le _ _).trans ((add_le_add h1 h2).trans_eq continuum_add_self)

/-- **Arhangel'skiĭ–van Mill–Ridderbos, Lemma 3.1 (for `κ = ω`).** The family attached to
`H = ⋂ₙ Gₙ ⊆ closure S` is a pseudobase at every point of `H`, in a Hausdorff space. -/
theorem isPseudobaseAt_psiFamily [T2Space X] {G : ℕ → Set X} {S : Set X}
    (hS : ⋂ n, G n ⊆ closure S) {x : X} (hx : x ∈ ⋂ n, G n) :
    IsPseudobaseAt (psiFamily G S) x := by
  intro z hzx
  by_cases hz : z ∈ ⋂ n, G n
  · obtain ⟨U, V, hU, hV, hxU, hzV, hUV⟩ := t2_separation hzx.symm
    refine ⟨(closure (S ∩ V))ᶜ, Or.inr ⟨S ∩ V, inter_subset_left, rfl⟩, ?_, ?_⟩
    · intro hxc
      have hxc' : x ∈ closure (S ∩ V) := hxc
      have : x ∈ closure V := closure_mono inter_subset_right hxc'
      exact disjoint_left.1 (hUV.closure_right hU) hxU this
    · intro hzc
      apply hzc
      have := hV.inter_closure ⟨hzV, hS hz⟩
      rwa [inter_comm] at this
  · obtain ⟨n, hn⟩ := mem_iInter.not.1 hz |> not_forall.1
    exact ⟨G n, Or.inl ⟨n, rfl⟩, mem_iInter.1 hx n, hn⟩

variable [CompactSpace X] [T2Space X] [CountablyTightSpace X]

/-- **Arhangel'skiĭ–van Mill–Ridderbos, Lemma 3.4 (for `κ = ω`).** If every point of a compact
Hausdorff space of countable tightness lies in a closed `G_δ` set contained in the closure of a
countable set, then every closed `Y` with a dense subset of at most `𝔠` points carries a family of
at most `𝔠` open sets which is a pseudobase at every point of `Y`. -/
theorem exists_pseudobase
    (hG : ∀ z : X, ∃ H : Set X, IsClosed H ∧ IsGδ H ∧ z ∈ H ∧ ∃ S : Set X, S.Countable ∧
      H ⊆ closure S)
    {Y D : Set X} (hY : IsClosed Y) (hYD : Y ⊆ closure D) (hD : #D ≤ 𝔠) :
    ∃ 𝓑 : Set (Set X), #𝓑 ≤ 𝔠 ∧ (∀ P ∈ 𝓑, IsOpen P) ∧ ∀ y ∈ Y, IsPseudobaseAt 𝓑 y := by
  have hG' : ∀ z : X, ∃ g : (ℕ → Set X) × Set X, (∀ n, IsOpen (g.1 n)) ∧
      IsClosed (⋂ n, g.1 n) ∧ z ∈ ⋂ n, g.1 n ∧ g.2.Countable ∧ ⋂ n, g.1 n ⊆ closure g.2 := by
    intro z
    obtain ⟨H, hHc, hHg, hzH, S, hS, hHS⟩ := hG z
    obtain ⟨g, hgo, rfl⟩ := isGδ_iff_eq_iInter_nat.1 hHg
    exact ⟨(g, S), hgo, hHc, hzH, hS, hHS⟩
  choose g hgo hgc hzg hgS hgcl using hG'
  let H : X → Set X := fun z ↦ ⋂ n, (g z).1 n
  have hH : ∀ z, IsClosed (H z) ∧ IsGδ (H z) := fun z ↦
    ⟨hgc z, IsGδ.iInter fun n ↦ (hgo z n).isGδ⟩
  let t : X → Set X := fun z ↦ H z ∩ Y
  have ht : #(range t) ≤ 𝔠 := mk_range_inter_le hY hYD hD H hH
  let 𝓑 : Set (Set X) := ⋃ τ : range t, psiFamily (g (rangeSplitting t τ)).1
    (g (rangeSplitting t τ)).2
  refine ⟨𝓑, ?_, ?_, ?_⟩
  · refine (TbeOp0521.mk_iUnion_le_of_le _ fun τ ↦ mk_psiFamily_le _ (hgS _)).trans ?_
    exact (mul_le_mul' ht le_rfl).trans_eq continuum_mul_self
  · intro P hP
    obtain ⟨τ, hτ⟩ := mem_iUnion.1 hP
    exact isOpen_of_mem_psiFamily (hgo _) hτ
  · intro y hy z hzy
    let τ : range t := ⟨t y, y, rfl⟩
    have hτ : t (rangeSplitting t τ) = t y := apply_rangeSplitting t τ
    have hyH : y ∈ H (rangeSplitting t τ) := by
      have : y ∈ t (rangeSplitting t τ) := by rw [hτ]; exact ⟨hzg y, hy⟩
      exact this.1
    obtain ⟨P, hP, hyP, hzP⟩ := isPseudobaseAt_psiFamily (hgcl _) hyH z hzy
    exact ⟨P, mem_iUnion.2 ⟨τ, hP⟩, hyP, hzP⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0080

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.DeLaVega.ClosingOff
section _Consolidated_004

/-!
# Density at most `𝔠` by a closing-off argument

Let `X` be a nonempty compact Hausdorff space of countable tightness in which every point lies in a
closed `G_δ` set contained in the closure of a countable set. Then `X` has a dense subset of at most
`𝔠` points. This is the closing-off argument of Arhangel'skiĭ, van Mill and Ridderbos (their
Theorem 3.5, for `κ = ω`), which replaces de la Vega's elementary submodel.

## Construction

By recursion on `α < ω₁` we build sets `E α` of at most `𝔠` points: `E α` contains a fixed point
`x₀`, the earlier sets `E β`, and, for every finite subfamily `𝒰` of the earlier pseudobase
families `pseudo (closure (E β))` (`β < α`) whose union misses a point, a point outside `⋃ 𝒰`. By
`exists_pseudobase`, `pseudo (closure (E α))` is a family of at most `𝔠` open sets which is a
pseudobase at every point of `closure (E α)`.

The union `Y` of the sets `closure (E α)` is closed by countable tightness and regularity of `ω₁`.
If some `x ∉ Y`, cover the compact set `Y` by finitely many members of the pseudobase families that
miss `x`; they all come from stages before some `γ`, and the point added for them at stage `γ` lies
in `Y` but outside their union, a contradiction. So `Y = X` and `⋃ α, E α` is dense.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0080

/-- `ω₁` has `ℵ₁` elements. -/
theorem mk_omegaOne : #OmegaOne = aleph 1 := by
  change #(Ordinal.omega 1).ToType = _
  rw [mk_toType, Ordinal.card_omega]

variable {X : Type} [TopologicalSpace X]

open Classical in
/-- A family of at most `𝔠` open sets forming a pseudobase at every point of `Y`, if there is one
(and `∅` otherwise). -/
def pseudo (Y : Set X) : Set (Set X) :=
  if h : ∃ 𝓑 : Set (Set X), #𝓑 ≤ 𝔠 ∧ (∀ P ∈ 𝓑, IsOpen P) ∧ ∀ y ∈ Y, IsPseudobaseAt 𝓑 y then
    h.choose
  else ∅

/-- The chosen pseudobase families have at most `𝔠` members. -/
theorem mk_pseudo_le (Y : Set X) : #(pseudo Y) ≤ 𝔠 := by
  unfold pseudo
  split_ifs with h
  · exact h.choose_spec.1
  · simp

/-- The chosen pseudobase families consist of open sets. -/
theorem isOpen_of_mem_pseudo {Y P : Set X} (hP : P ∈ pseudo Y) : IsOpen P := by
  unfold pseudo at hP
  split_ifs at hP with h
  · exact h.choose_spec.2.1 P hP
  · exact absurd hP (notMem_empty P)

/-- The chosen family is a pseudobase at the points of `Y` whenever such a family exists. -/
theorem isPseudobaseAt_pseudo {Y : Set X}
    (h : ∃ 𝓑 : Set (Set X), #𝓑 ≤ 𝔠 ∧ (∀ P ∈ 𝓑, IsOpen P) ∧ ∀ y ∈ Y, IsPseudobaseAt 𝓑 y)
    {y : X} (hy : y ∈ Y) : IsPseudobaseAt (pseudo Y) y := by
  simp only [pseudo, h, ↓reduceDIte]
  exact h.choose_spec.2.2 y hy

open Classical in
/-- A point outside `⋃₀ 𝒰` if there is one, and `x₀` otherwise. -/
def outside (x₀ : X) (𝒰 : Set (Set X)) : X :=
  if h : (⋃₀ 𝒰)ᶜ.Nonempty then h.some else x₀

omit [TopologicalSpace X] in
/-- The chosen point lies outside `⋃₀ 𝒰` whenever possible. -/
theorem outside_notMem {x₀ : X} {𝒰 : Set (Set X)} (h : (⋃₀ 𝒰)ᶜ.Nonempty) :
    outside x₀ 𝒰 ∉ ⋃₀ 𝒰 := by
  simp only [outside, h, ↓reduceDIte]
  exact h.some_mem

/-- The sets of `X` listed by a finite family of elements of `𝓕`. -/
def finFam {𝓕 : Set (Set X)} (𝒰 : Finset 𝓕) : Set (Set X) := {P | ∃ Q ∈ 𝒰, Q.val = P}

/-- The stages `E α` of the closing-off construction. -/
def stage (x₀ : X) : OmegaOne → Set X :=
  wellFounded_lt.fix fun a rec ↦
    insert x₀ ((⋃ b : Iio a, rec b.val b.prop) ∪
      range fun 𝒰 : Finset ↥(⋃ b : Iio a, pseudo (closure (rec b.val b.prop))) ↦
        outside x₀ (finFam 𝒰))

/-- The pseudobase families of the earlier stages. -/
def pastFamily (x₀ : X) (a : OmegaOne) : Set (Set X) :=
  ⋃ b : Iio a, pseudo (closure (stage x₀ b.val))

/-- The recursion equation for the stages. -/
theorem stage_eq (x₀ : X) (a : OmegaOne) :
    stage x₀ a = insert x₀ ((⋃ b : Iio a, stage x₀ b.val) ∪
      range fun 𝒰 : Finset (pastFamily x₀ a) ↦ outside x₀ (finFam 𝒰)) := by
  rw [stage, wellFounded_lt.fix_eq]
  rfl

/-- The stages increase. -/
theorem stage_mono (x₀ : X) {a b : OmegaOne} (h : b ≤ a) : stage x₀ b ⊆ stage x₀ a := by
  rcases h.lt_or_eq with h | rfl
  · rw [stage_eq x₀ a]
    exact (subset_iUnion (fun c : Iio a ↦ stage x₀ c.val) ⟨b, h⟩).trans
      (subset_union_left.trans (subset_insert _ _))
  · exact Subset.rfl

/-- The witness added at stage `a` for a finite subfamily of the earlier pseudobase families. -/
theorem outside_mem_stage (x₀ : X) (a : OmegaOne) (𝒰 : Finset (pastFamily x₀ a)) :
    outside x₀ (finFam 𝒰) ∈ stage x₀ a := by
  rw [stage_eq]
  exact mem_insert_of_mem _ (Or.inr ⟨𝒰, rfl⟩)

/-- Each stage has at most `𝔠` points. -/
theorem mk_stage_le (x₀ : X) (a : OmegaOne) : #(stage x₀ a) ≤ 𝔠 := by
  induction a using WellFoundedLT.induction with
  | _ a ih =>
  have hIio : #(Iio a) ≤ 𝔠 :=
    (mk_le_aleph0_iff.2 (OmegaOne.countable_Iio a).to_subtype).trans aleph0_le_continuum
  have h1 : #(⋃ b : Iio a, stage x₀ b.val) ≤ 𝔠 :=
    (TbeOp0521.mk_iUnion_le_of_le _ fun b ↦ ih b.val b.prop).trans
      ((mul_le_mul' hIio le_rfl).trans_eq continuum_mul_self)
  have h2 : #(pastFamily x₀ a) ≤ 𝔠 :=
    (TbeOp0521.mk_iUnion_le_of_le _ fun b ↦ mk_pseudo_le _).trans
      ((mul_le_mul' hIio le_rfl).trans_eq continuum_mul_self)
  have h3 : #(range fun 𝒰 : Finset (pastFamily x₀ a) ↦
      outside x₀ (finFam 𝒰)) ≤ 𝔠 :=
    mk_range_le.trans (mk_finset_le_continuum h2)
  rw [stage_eq]
  refine (mk_insert_le).trans ?_
  calc #↑((⋃ b : Iio a, stage x₀ b.val) ∪ range fun 𝒰 : Finset (pastFamily x₀ a) ↦
        outside x₀ (finFam 𝒰)) + 1 ≤ (𝔠 + 𝔠) + 𝔠 :=
        add_le_add ((mk_union_le _ _).trans (add_le_add h1 h3))
          (one_le_aleph0.trans aleph0_le_continuum)
    _ = 𝔠 := by rw [continuum_add_self, continuum_add_self]

variable [CompactSpace X] [T2Space X] [CountablyTightSpace X]

/-- **Density at most `𝔠`** (Arhangel'skiĭ–van Mill–Ridderbos, Theorem 3.5, for `κ = ω`). A
nonempty compact Hausdorff space of countable tightness in which every point lies in a closed `G_δ`
set contained in the closure of a countable set has a dense subset of at most `𝔠` points. -/
theorem exists_dense_mk_le_continuum (x₀ : X)
    (hG : ∀ z : X, ∃ H : Set X, IsClosed H ∧ IsGδ H ∧ z ∈ H ∧ ∃ S : Set X, S.Countable ∧
      H ⊆ closure S) :
    ∃ D : Set X, #D ≤ 𝔠 ∧ Dense D := by
  classical
  let E := stage x₀
  have hps : ∀ a : OmegaOne, ∀ y ∈ closure (E a), IsPseudobaseAt (pseudo (closure (E a))) y :=
    fun a y hy ↦ isPseudobaseAt_pseudo
      (exists_pseudobase hG isClosed_closure Subset.rfl (mk_stage_le x₀ a)) hy
  let Y : Set X := ⋃ a, closure (E a)
  -- `Y` is closed
  have hYc : IsClosed Y := by
    rw [← closure_subset_iff_isClosed]
    intro x hx
    obtain ⟨C, hCY, hCc, hxC⟩ := CountablyTightSpace.out _ x hx
    have hidx : ∀ c : C, ∃ a, c.val ∈ closure (E a) := fun c ↦ mem_iUnion.1 (hCY c.property)
    choose idx hidx using hidx
    have : Countable C := hCc.to_subtype
    obtain ⟨m, hm⟩ := OmegaOne.bddAbove_of_countable (countable_range idx)
    have hCE : C ⊆ closure (E m) := fun c hc ↦
      closure_mono (stage_mono x₀ (hm ⟨⟨c, hc⟩, rfl⟩)) (hidx ⟨c, hc⟩)
    exact mem_iUnion.2 ⟨m, closure_minimal hCE isClosed_closure hxC⟩
  -- `Y` is everything
  have hYu : Y = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_contra hxY
    have hloc : ∀ y : Y, ∃ a : OmegaOne, ∃ P ∈ pseudo (closure (E a)), y.val ∈ P ∧ x ∉ P := by
      intro y
      obtain ⟨a, ha⟩ := mem_iUnion.1 y.property
      obtain ⟨P, hP, hyP, hxP⟩ := hps a y.val ha x fun h ↦ hxY (h ▸ y.property)
      exact ⟨a, P, hP, hyP, hxP⟩
    choose a P hP hyP hxP using hloc
    obtain ⟨t, ht⟩ := hYc.isCompact.elim_finite_subcover (fun y : Y ↦ P y)
      (fun y ↦ isOpen_of_mem_pseudo (hP y)) fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, hyP ⟨y, hy⟩⟩
    obtain ⟨γ, hγ⟩ := Sapirovskii.isRegularIndex_omegaOne.exists_gt_finset (t.image a)
    let f : t → pastFamily x₀ γ := fun y ↦
      ⟨P y.val, mem_iUnion.2 ⟨⟨a y.val, hγ _ (Finset.mem_image_of_mem _ y.property)⟩, hP _⟩⟩
    let 𝒰 : Finset (pastFamily x₀ γ) := t.attach.image f
    have hxU : x ∉ ⋃₀ finFam 𝒰 := by
      rintro ⟨_, ⟨Q, hQ, rfl⟩, hxQ⟩
      obtain ⟨y, -, rfl⟩ := Finset.mem_image.1 hQ
      exact hxP _ hxQ
    have hw := outside_notMem (x₀ := x₀) ⟨x, hxU⟩
    have hwY : outside x₀ (finFam 𝒰) ∈ Y :=
      mem_iUnion.2 ⟨γ, subset_closure (outside_mem_stage x₀ γ 𝒰)⟩
    obtain ⟨y, hyt, hwy⟩ := mem_iUnion₂.1 (ht hwY)
    exact hw ⟨P y, ⟨f ⟨y, hyt⟩, Finset.mem_image_of_mem _ (Finset.mem_attach _ _), rfl⟩, hwy⟩
  refine ⟨⋃ a, E a, ?_, ?_⟩
  · refine (TbeOp0521.mk_iUnion_le_of_le _ fun a ↦ mk_stage_le x₀ a).trans ?_
    rw [mk_omegaOne]
    exact (mul_le_mul' aleph_one_le_continuum le_rfl).trans_eq continuum_mul_self
  · rw [dense_iff_closure_eq, eq_univ_iff_forall]
    intro x
    have hx : x ∈ Y := hYu ▸ mem_univ x
    obtain ⟨a, ha⟩ := mem_iUnion.1 hx
    exact closure_mono (subset_iUnion E a) ha

end TopologyByExample.OpenProblems.Solutions.TbeOp0080

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.DeLaVega.VanMill
section _Consolidated_005

/-!
# From density at most `𝔠` to cardinality at most `𝔠` in homogeneous compacta

Let `X` be a homogeneous compact Hausdorff space of countable tightness with a dense subset `D` of
at most `𝔠` points. Then `|X| ≤ 𝔠`. This is van Mill's counting argument (the inequality
`|X| ≤ w(X)^{πχ(X)}` for homogeneous compacta), in the form used by Arhangel'skiĭ, van Mill and
Ridderbos, with closed `G_δ` sets as the invariant family.

## Proof

There are at most `𝔠` closed `G_δ` sets (`mk_closedGδ_le`). By Šapirovskiĭ's theorem each point
`m` has a countable local `π`-base, and shrinking its members gives a sequence of nonempty closed
`G_δ` sets such that every neighbourhood of `m` contains one of them. For a countable set `M` these
sequences combine into one sequence `φ` of closed `G_δ` sets with the same property at every point
of `closure M`. In a Hausdorff space the map
`x ↦ {A ⊆ ℕ | x ∈ closure (⋃_{n ∈ A} φ n)}` is then injective on `closure M`. Moving `x` to a fixed
point `x₀` by a homeomorphism `h` turns this set into the one computed at `x₀` for the sequence
`h⁻¹ ∘ φ`, again of closed `G_δ` sets. So `|closure M| ≤ 𝔠 ^ ℵ₀ = 𝔠`, and `X` is the union of the
closures of the at most `𝔠` countable subsets of `D`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0080

variable {X : Type} [TopologicalSpace X]

/-- The closed `G_δ` subsets of `X`. -/
abbrev ClosedGδ (X : Type) [TopologicalSpace X] : Type := {H : Set X // IsClosed H ∧ IsGδ H}

/-- The set of `A ⊆ ℕ` such that `x` lies in the closure of `⋃_{n ∈ A} ψ n`. -/
def code (x : X) (ψ : ℕ → ClosedGδ X) : Set (Set ℕ) :=
  {A | x ∈ closure (⋃ n ∈ A, (ψ n).val)}

/-- A sequence `φ` of nonempty sets such that every open neighbourhood of `x` contains some `φ n`
is recorded injectively by `code`, in a Hausdorff space. -/
theorem eq_of_code_eq [T2Space X] {φ : ℕ → ClosedGδ X} (hne : ∀ n, (φ n).val.Nonempty) {x y : X}
    (hx : ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, (φ n).val ⊆ U) (h : code x φ = code y φ) :
    x = y := by
  by_contra hxy
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
  let A : Set ℕ := {n | (φ n).val ⊆ U}
  have hxA : A ∈ code x φ := by
    rw [code, mem_ofPred_eq, mem_closure_iff]
    intro W hW hxW
    obtain ⟨n, hn⟩ := hx (W ∩ U) (hW.inter hU) ⟨hxW, hxU⟩
    obtain ⟨z, hz⟩ := hne n
    exact ⟨z, (hn hz).1, mem_iUnion₂.2 ⟨n, hn.trans inter_subset_right, hz⟩⟩
  rw [h] at hxA
  have hsub : (⋃ n ∈ A, (φ n).val) ⊆ Vᶜ := iUnion₂_subset fun n hn ↦
    hn.trans (subset_compl_iff_disjoint_right.2 hUV)
  exact closure_minimal hsub hV.isClosed_compl hxA hyV

/-- The image of a closed `G_δ` set under the inverse of a homeomorphism. -/
def pullback (h : X ≃ₜ X) (H : ClosedGδ X) : ClosedGδ X :=
  ⟨h ⁻¹' H.val, H.property.1.preimage h.continuous, H.property.2.preimage h.continuous⟩

/-- Homogeneity moves codes to a fixed base point. -/
theorem code_eq_code_pullback (h : X ≃ₜ X) (x₀ : X) (ψ : ℕ → ClosedGδ X) :
    code (h x₀) ψ = code x₀ (pullback h ∘ ψ) := by
  ext A
  simp only [code, mem_ofPred_eq, comp_apply, pullback]
  rw [← preimage_iUnion₂, ← h.preimage_closure, mem_preimage]

variable [CompactSpace X] [T2Space X] [CountablyTightSpace X]

/-- Every point has a sequence of nonempty closed `G_δ` sets such that every open neighbourhood
of the point contains one of them (Šapirovskiĭ). -/
theorem exists_closedGδ_piNet (x : X) :
    ∃ ν : ℕ → ClosedGδ X, (∀ n, (ν n).val.Nonempty) ∧
      ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, (ν n).val ⊆ U := by
  obtain ⟨𝒱, h𝒱, hc⟩ := Sapirovskii.exists_countable_isLocalPiBase_of_countablyTightSpace x
  have hne : 𝒱.Nonempty := by
    obtain ⟨V, hV, -⟩ := h𝒱.2 univ isOpen_univ (mem_univ x)
    exact ⟨V, hV⟩
  obtain ⟨v, rfl⟩ := hc.exists_eq_range hne
  have hZ : ∀ n, ∃ Z : ClosedGδ X, Z.val.Nonempty ∧ Z.val ⊆ v n := by
    intro n
    obtain ⟨hvo, z, hz⟩ := h𝒱.1 (v n) ⟨n, rfl⟩
    obtain ⟨Z, hZc, hZg, hzZ, hZd⟩ :=
      exists_isClosed_isGδ_mem_disjoint hvo.isClosed_compl (notMem_compl_iff.2 hz)
    exact ⟨⟨Z, hZc, hZg⟩, ⟨z, hzZ⟩, subset_compl_iff_disjoint_right.2 hZd |>.trans
      (compl_compl (v n)).subset⟩
  choose ν hνne hνv using hZ
  refine ⟨ν, hνne, fun U hU hxU ↦ ?_⟩
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := h𝒱.2 U hU hxU
  exact ⟨n, (hνv n).trans hn⟩

/-- **Closures of countable sets are small.** In a homogeneous compact Hausdorff space of
countable tightness with at most `𝔠` closed `G_δ` sets, the closure of a countable set has at most
`𝔠` points. -/
theorem mk_closure_le (hX : IsHomogeneousSpace X) (hB : #(ClosedGδ X) ≤ 𝔠) {M : Set X}
    (hM : M.Countable) : #(closure M) ≤ 𝔠 := by
  rcases M.eq_empty_or_nonempty with rfl | hMne
  · simp
  obtain ⟨s, rfl⟩ := hM.exists_eq_range hMne
  choose ν hνne hνU using exists_closedGδ_piNet (X := X)
  let φ : ℕ → ClosedGδ X := fun n ↦ ν (s (Nat.unpair n).1) (Nat.unpair n).2
  have hφne : ∀ n, (φ n).val.Nonempty := fun n ↦ hνne _ _
  have hφU : ∀ x ∈ closure (range s), ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, (φ n).val ⊆ U := by
    intro x hx U hU hxU
    obtain ⟨_, hyU, i, rfl⟩ := mem_closure_iff.1 hx U hU hxU
    obtain ⟨k, hk⟩ := hνU (s i) U hU hyU
    exact ⟨Nat.pair i k, by simpa [φ, Nat.unpair_pair] using hk⟩
  obtain ⟨x₀⟩ : Nonempty X := ⟨s 0⟩
  have hmem : ∀ x : closure (range s), code x.val φ ∈ range fun ψ : ℕ → ClosedGδ X ↦ code x₀ ψ := by
    intro x
    obtain ⟨h, hh⟩ := hX x₀ x.val
    exact ⟨pullback h ∘ φ, by simp only; rw [← code_eq_code_pullback, hh]⟩
  let g : closure (range s) → range fun ψ : ℕ → ClosedGδ X ↦ code x₀ ψ :=
    fun x ↦ ⟨code x.val φ, hmem x⟩
  have hg : Injective g := by
    intro x y hxy
    exact Subtype.ext (eq_of_code_eq hφne (hφU x.val x.property) (congrArg Subtype.val hxy))
  exact (mk_le_of_injective hg).trans (mk_range_le.trans (mk_nat_arrow_le_continuum hB))

/-- **Van Mill's counting argument.** A homogeneous compact Hausdorff space of countable tightness
with a dense subset of at most `𝔠` points has at most `𝔠` points. -/
theorem mk_le_continuum_of_dense (hX : IsHomogeneousSpace X) {D : Set X} (hD : #D ≤ 𝔠)
    (hdense : Dense D) : #X ≤ 𝔠 := by
  have hB := mk_closedGδ_le hD hdense
  have hcov : (univ : Set X) ⊆ ⋃ C : {C : Set X // C ⊆ D ∧ C.Countable}, closure C.val := by
    intro x _
    obtain ⟨C, hCD, hCc, hxC⟩ := CountablyTightSpace.out D x (hdense x)
    exact mem_iUnion.2 ⟨⟨C, hCD, hCc⟩, hxC⟩
  rw [← mk_univ]
  refine (mk_le_mk_of_subset hcov).trans ?_
  refine (TbeOp0521.mk_iUnion_le_of_le _ fun C ↦ mk_closure_le hX hB C.property.2).trans ?_
  exact (mul_le_mul' (mk_countable_subsets_le hD) le_rfl).trans_eq continuum_mul_self

end TopologyByExample.OpenProblems.Solutions.TbeOp0080

end

end _Consolidated_005
