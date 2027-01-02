/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Bound
public import TopologyByExample.Theorems.BiconnectedFiniteRemoval

/-!
# Cuts supported in a chart

For a continuous map to a second countable space, assume the cuts come from that
space, have boundary inside a fixed chart, and the part outside the chart is compact.
A countable set of pairs of anchors suffices if the marks are clopen-separable
in the chart. Neither compactness of the original space nor properness of the map
is required.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open Cardinal CardinalCharacteristics

variable {X K : Type*} [TopologicalSpace X] [TopologicalSpace K] {d : ℕ → X}

/-- A countable stock of open anchors suffices to cut the space using marks
of one colour, for every colouring. -/
def HasLocalizedCuts (d : ℕ → X) : Prop :=
  ∃ A : Set (Anchors d), A.Countable ∧ ∀ c, ∃ a ∈ A, ∃ b, c ∈ a.colours b

/-- The lower bound for any analytic space with these cuts. -/
theorem HasLocalizedCuts.cov_eq [SecondCountableTopology X] [T2Space X]
    (h : HasLocalizedCuts d) (hx : ∀ F : Set X, F.Finite → F ⊆ range d → IsPreconnected Fᶜ)
    (ht : AnalyticSet (univ : Set X)) : meagreCoveringNumber = ℵ₁ := by
  obtain ⟨A, hc, ha⟩ := h
  have : Countable A := hc.to_subtype
  refine cov_eq_of_cuts (fun a : A ↦ a.val) hx ht fun c ↦ ?_
  obtain ⟨a, hmem, hb⟩ := ha c
  exact ⟨⟨a, hmem⟩, hb⟩

/-- In particular, such a Polish solution to the biconnectedness problem
forces `cov(ℳ) = ℵ₁`. -/
theorem HasLocalizedCuts.cov_eq_of_polish [PolishSpace X]
    [Nontrivial X] [BiconnectedSpace X] (h : HasLocalizedCuts d)
    (hn : ¬HasDispersionPoint X) : meagreCoveringNumber = ℵ₁ :=
  h.cov_eq (fun _ hf _ ↦
    isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hn hf)
      isClosed_univ.analyticSet

private theorem stock [SecondCountableTopology K] :
    ∃ B : Set (Set K), B.Countable ∧ ∀ (S U : Set K), IsCompact S → IsOpen U → S ⊆ U →
      ∃ V ∈ B, IsOpen V ∧ S ⊆ V ∧ V ⊆ U := by
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis K
  refine ⟨sUnion '' {T | T.Finite ∧ T ⊆ B}, (countable_ofPred_finite_subset hc).image _,
    fun S U hs hu hsu ↦ ?_⟩
  let A := {V ∈ B | V ⊆ U}
  have hA : S ⊆ ⋃ V ∈ A, id V := by
    intro x hx
    obtain ⟨V, hv, hm, ht⟩ := hb.exists_subset_of_mem_open (hsu hx) hu
    exact mem_iUnion₂.mpr ⟨V, ⟨hv, ht⟩, hm⟩
  obtain ⟨T, ht, hf, hs'⟩ := hs.elim_finite_subcover_image (b := A) (c := id)
    (fun _ h ↦ hb.isOpen h.1) hA
  refine ⟨⋃₀ T, ⟨T, ⟨hf, fun _ hv ↦ (ht hv).1⟩, rfl⟩, ?_, ?_, ?_⟩
  · exact isOpen_sUnion fun _ hv ↦ hb.isOpen (ht hv).1
  · simpa only [id_eq, ← sUnion_eq_biUnion] using hs'
  · exact sUnion_subset fun _ hv ↦ (ht hv).2

omit [TopologicalSpace X] in
private theorem smaller_side {B : Set (Set K)}
    (hb : ∀ (S U : Set K), IsCompact S → IsOpen U → S ⊆ U →
      ∃ W ∈ B, IsOpen W ∧ S ⊆ W ∧ W ⊆ U)
    {R U V : Set K} (hc : IsCompact Rᶜ) (hu : IsOpen U) (hv : IsOpen V)
    (hcov : Rᶜ ⊆ U ∪ V) {f : X → K} (hne : (f ⁻¹' U).Nonempty) :
    ∃ W ∈ B, IsOpen W ∧ (f ⁻¹' W).Nonempty ∧ Rᶜ \ V ⊆ W ∧ W ⊆ U := by
  obtain ⟨x, hx⟩ := hne
  have hsub : insert (f x) (Rᶜ \ V) ⊆ U :=
    insert_subset hx fun _ h ↦ (hcov h.1).resolve_right h.2
  obtain ⟨W, hw, ho, h₁, h₂⟩ := hb _ _ ((hc.diff hv).insert _) hu hsub
  exact ⟨W, hw, ho, ⟨x, h₁ (mem_insert _ _)⟩, (subset_insert _ _).trans h₁, h₂⟩

/-- Properties of the map and of the pairs of open sets needed to localize cuts. -/
structure ChartCuts (d : ℕ → X) (f : X → K) (R : Set K) : Prop where
  /-- The projection is continuous. -/
  continuous : Continuous f
  /-- Only the part of the target outside the chart has to be compact. -/
  compact : IsCompact Rᶜ
  /-- The marks can be split on the inverse image of the chart. -/
  split : SplitMarks (fun i ↦ {x : ↥(f ⁻¹' R) | x.val = d i})
  /-- The sides cover the part outside the chart and omit marks of only one colour. -/
  cuts : ∀ c : Colouring, ∃ (U V : Set K) (b : Bool), IsOpen U ∧ IsOpen V ∧
    (f ⁻¹' U).Nonempty ∧ (f ⁻¹' V).Nonempty ∧ Disjoint U V ∧ Rᶜ ⊆ U ∪ V ∧
    ∀ x : X, f x ∉ U ∪ V → ∃ i, x = d i ∧ c i = b

/-- A continuous projection with chart cuts gives countably many pairs of anchors. -/
theorem ChartCuts.localized [SecondCountableTopology K] {R : Set K} {f : X → K}
    (h : ChartCuts d f R) : HasLocalizedCuts d := by
  obtain ⟨B, hc, hb⟩ := stock (K := K)
  let W := (preimage f) '' B
  have hw : W.Countable := hc.image _
  let pick : Anchors d → Set X × Set X := fun a ↦ (a.left, a.right)
  have hp : Function.Injective pick := by
    rintro ⟨⟨l, r, _⟩, _⟩ ⟨⟨l', r', _⟩, _⟩ he
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    rfl
  refine ⟨pick ⁻¹' (W ×ˢ W), (hw.prod hw).preimage hp, fun c ↦ ?_⟩
  obtain ⟨U, V, b, hu, hv, h₁, h₂, hd, he, hm⟩ := h.cuts c
  obtain ⟨L, hl, hlo, hln, hls, hlt⟩ := smaller_side hb h.compact hu hv he h₁
  obtain ⟨T, ht, hto, htn, hts, htt⟩ := smaller_side hb h.compact hv hu
    (by rwa [union_comm]) h₂
  have hs : (f ⁻¹' L ∪ f ⁻¹' T)ᶜ ⊆ f ⁻¹' R := by
    intro x hx
    by_contra hxr
    by_cases hy : f x ∈ V
    · exact hx (Or.inr (hts ⟨hxr, fun hy' ↦ disjoint_left.mp hd hy' hy⟩))
    · exact hx (Or.inl (hls ⟨hxr, hy⟩))
  have hs' : SplitMarks (fun i ↦ {x : ↥(f ⁻¹' L ∪ f ⁻¹' T)ᶜ | x.val = d i}) := by
    intro m
    obtain ⟨k, hk, hsplit⟩ := h.split m
    refine ⟨k, hk, fun l ↦ ?_⟩
    obtain ⟨H, hH, hl', hr'⟩ := hsplit l
    exact ⟨Set.inclusion hs ⁻¹' H, hH.preimage (continuous_inclusion hs),
      fun i hi x hx ↦ hl' i hi (a := Set.inclusion hs x) hx,
      fun i hi hi' x hx ↦ hr' i hi hi' (a := Set.inclusion hs x) hx⟩
  let a : Anchors d := ⟨⟨_, _, hlo.preimage h.continuous, hto.preimage h.continuous,
    hln, htn, (hd.mono hlt htt).preimage f⟩, hs'⟩
  exact ⟨a, ⟨⟨L, hl, rfl⟩, ⟨T, ht, rfl⟩⟩, b, _, _, hu.preimage h.continuous,
    hv.preimage h.continuous, preimage_mono hlt, preimage_mono htt, hd.preimage f, hm⟩

end TopologyByExample.LiphamComplexity
