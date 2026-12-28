/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactLSpaces.Principle
import Mathlib.Topology.Compactness.Compact
import all TopologyByExample.Theorems.CompactLSpaces.Principle

/-!
# Nodes with finite covers

For each `d < ω₁` let `t d n`, `n < ω`, be nodes as in the definition of the space `nodeSpace t`.
Each active node gives a point of this space, which is `false` after `d`. The structure
`CoveredNodes` requires that for each uncountable family of basic open sets one of them is covered
by finitely many earlier ones, where only the points given by nodes are considered. This is a
condition on finite sets. It implies that each closed subset of the space is determined by countably
many coordinates. So the space is perfectly normal, and it is not separable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CompactLSpaces

open OrdinalCombinatorics

/-- The point given by the node with number `n` at `d`. -/
@[expose] noncomputable def nodePoint (t : OmegaOne → ℕ → OmegaOne → Bool) (d : OmegaOne) (n : ℕ)
    (x : OmegaOne) : Bool := if x ≤ d then t d n x else false

/-- The function `f` has the value `true` on `y` and the value `false` on `z`. -/
@[expose] def Fits (f : OmegaOne → Bool) (y z : Finset OmegaOne) : Prop :=
  (∀ x ∈ y, f x = true) ∧ ∀ x ∈ z, f x = false

/-- Countably many nodes at each countable ordinal such that uncountable families of basic open sets
have finite covers. -/
structure CoveredNodes (t : OmegaOne → ℕ → OmegaOne → Bool) : Prop where
  /-- Initial parts of nodes are nodes. -/
  coherent : ∀ e d, e < d → ∀ n, ∃ k, ∀ x ≤ e, t d n x = t e k x
  /-- There is an active node at each ordinal. -/
  active : ∀ d, ∃ n, t d n d = true
  /-- In an uncountable family of pairs of finite sets there is one such that each point given by an
  active node which fits it also fits one of finitely many earlier ones. The same is true for the
  function which is `false` everywhere. -/
  covered : ∀ (I : Set OmegaOne) (y z : OmegaOne → Finset OmegaOne), (∀ b, ∃ ξ ∈ I, b < ξ) →
    ∃ ξ ∈ I, ∃ B : Finset OmegaOne, (∀ η ∈ B, η ∈ I ∧ η < ξ) ∧
      (∀ d n, t d n d = true → Fits (nodePoint t d n) (y ξ) (z ξ) →
        ∃ η ∈ B, Fits (nodePoint t d n) (y η) (z η)) ∧ (y ξ = ∅ → ∃ η ∈ B, y η = ∅)

/-- There are nodes such that uncountable families of basic open sets have finite covers. -/
@[expose] def CoveredNodesPrinciple : Prop := ∃ t, CoveredNodes t

variable {t : OmegaOne → ℕ → OmegaOne → Bool} {F : Set (OmegaOne → Bool)}

namespace CoveredNodes

/-- On a finite set each point of the space agrees with a point given by an active node or with the
function which is `false` everywhere. -/
private theorem exists_node {f : OmegaOne → Bool} (hf : f ∈ nodeSpace t) (a : Finset OmegaOne) :
    (∀ x ∈ a, f x = false) ∨ ∃ d n, t d n d = true ∧ ∀ x ∈ a, nodePoint t d n x = f x := by
  classical
  by_cases h : (a.filter (f · = true)).Nonempty
  · obtain ⟨hma, hm⟩ := Finset.mem_filter.mp ((a.filter (f · = true)).max'_mem h)
    obtain ⟨n, hn, hna⟩ := hf _ hm a
    refine .inr ⟨_, n, hn, fun x hx ↦ ?_⟩
    unfold nodePoint
    split_ifs with hxm
    · rcases hxm.lt_or_eq with h' | h'
      · exact hna x hx h'
      · rw [h', hn, hm]
    · refine (Bool.eq_false_iff.mpr fun h' ↦ hxm ?_).symm
      exact Finset.le_max' _ x (Finset.mem_filter.mpr ⟨hx, h'⟩)
  · rw [Finset.not_nonempty_iff_eq_empty, Finset.filter_eq_empty_iff] at h
    exact .inl fun x hx ↦ Bool.eq_false_iff.mpr (h hx)

/-- A closed subset of the space is determined by countably many coordinates. -/
private theorem exists_level (ht : CoveredNodes t) (hF : IsClosed F) :
    ∃ e, ∀ f ∈ nodeSpace t, Near F (Iic e) f → f ∈ F := by
  classical
  by_contra! hcon
  obtain ⟨s, e, hs⟩ := exists_seq (P := fun e d ↦ ∃ f ∈ nodeSpace t, Near F (Iic e) f ∧
      ∃ a : Finset OmegaOne, (∀ x ∈ a, x < d) ∧ ∀ g ∈ F, ¬ ∀ x ∈ a, g x = f x) fun e ↦ by
    obtain ⟨f, hf, hn, hfF⟩ := hcon e
    have h : ¬ Near F univ f := fun h ↦ hfF (h.mem hF)
    simp only [Near, not_forall, not_exists, not_and] at h
    obtain ⟨a, -, h⟩ := h
    obtain ⟨d, hd⟩ := exists_bound_of_countable (insert e a).countable_toSet
    exact ⟨d, hd (Finset.mem_insert_self _ _), f, hf, hn, a,
      fun x hx ↦ hd (Finset.mem_insert_of_mem hx), fun g hg h' ↦ by
        obtain ⟨x, hx, hne⟩ := h g hg
        exact hne (h' x hx)⟩
  choose hlt _ f hf hn a ha hfa using hs
  obtain ⟨ξ, -, B, hB, hc, h0⟩ := ht.covered univ (fun ξ ↦ (a ξ).filter (f ξ · = true))
    (fun ξ ↦ (a ξ).filter (f ξ · = false)) fun b ↦ by
      obtain ⟨d, hd⟩ := exists_bound_of_countable (countable_singleton b)
      exact ⟨d, mem_univ _, hd rfl⟩
  have hfit {g : OmegaOne → Bool} {η : OmegaOne} : Fits g ((a η).filter (f η · = true))
      ((a η).filter (f η · = false)) ↔ ∀ x ∈ a η, g x = f η x := by
    simp only [Fits, Finset.mem_filter, and_imp]
    refine ⟨fun h x hx ↦ ?_, fun h ↦ ⟨fun x hx h' ↦ (h x hx).trans h',
      fun x hx h' ↦ (h x hx).trans h'⟩⟩
    cases h' : f η x with
    | true => exact h.1 x hx h'
    | false => exact h.2 x hx h'
  -- the point `f ξ` agrees with an earlier one on its finite set
  have key : ∃ η ∈ B, ∀ x ∈ a η, f ξ x = f η x := by
    rcases exists_node (hf ξ) (a ξ ∪ B.biUnion a) with h | ⟨d, n, hd, h⟩
    · obtain ⟨η, hη, h'⟩ := h0 (Finset.filter_eq_empty_iff.mpr fun x hx ↦
        Bool.eq_false_iff.mp (h x (Finset.mem_union_left _ hx)))
      refine ⟨η, hη, fun x hx ↦ ?_⟩
      rw [h x (Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨η, hη, hx⟩))]
      exact (Bool.eq_false_iff.mpr (Finset.filter_eq_empty_iff.mp h' hx)).symm
    · obtain ⟨η, hη, h'⟩ := hc d n hd (hfit.mpr fun x hx ↦ h x (Finset.mem_union_left _ hx))
      exact ⟨η, hη, fun x hx ↦ (h x (Finset.mem_union_right _
        (Finset.mem_biUnion.mpr ⟨η, hη, hx⟩))).symm.trans (hfit.mp h' x hx)⟩
  obtain ⟨η, hη, h⟩ := key
  obtain ⟨g, hg, hga⟩ := hn ξ (a η) fun x hx ↦ ((ha η x hx).trans (hlt ξ η (hB η hη).2)).le
  exact hfa η g hg fun x hx ↦ (hga x hx).trans (h x hx)

/-- The space of the nodes is perfectly normal. -/
theorem perfectlyNormalSpace (ht : CoveredNodes t) : PerfectlyNormalSpace (nodeSpace t) where
  closed_gdelta C hC := by
    let F : Set (OmegaOne → Bool) := Subtype.val '' C
    have hF : IsClosed F := isClosed_nodeSpace.isClosedEmbedding_subtypeVal.isClosedMap C hC
    obtain ⟨e, he⟩ := ht.exists_level hF
    have := countable_Iic e
    have h : C = ⋂ a : Finset (Iic e), {f : nodeSpace t | ∃ g ∈ F, ∀ x ∈ a, g x = f.val x} := by
      ext f
      simp only [mem_iInter, mem_ofPred_eq]
      refine ⟨fun hf a ↦ ⟨f, ⟨f, hf, rfl⟩, fun _ _ ↦ rfl⟩, fun hf ↦ ?_⟩
      obtain ⟨g, hg, hgf⟩ := he f f.property fun a ha ↦ by
        obtain ⟨g, hg, h⟩ := hf (a.subtype (· ∈ Iic e))
        exact ⟨g, hg, fun x hx ↦ h ⟨x, ha x hx⟩ (Finset.mem_subtype.mpr hx)⟩
      exact Subtype.val_injective hgf ▸ hg
    rw [h]
    refine .iInter fun a ↦ IsOpen.isGδ ?_
    classical
    refine (isOpen_of_finset (A := {f | ∃ g ∈ F, ∀ x ∈ a, g x = f x}) (a.image Subtype.val)
      fun f ⟨g, hg, h⟩ f' hf ↦ ⟨g, hg, fun x hx ↦ (h x hx).trans
        (hf x (Finset.mem_image_of_mem _ hx))⟩).preimage continuous_subtypeVal

/-- The points of the space have countable support. -/
private theorem exists_support (ht : CoveredNodes t) {f : OmegaOne → Bool}
    (hf : f ∈ nodeSpace t) : ∃ e, ∀ c, e < c → f c = false := by
  obtain ⟨e, he⟩ := ht.exists_level (isClosed_singleton (x := f))
  refine ⟨e, fun c hc ↦ ?_⟩
  have h : (fun x ↦ if x < c then f x else false) = f :=
    he _ (cut_mem hf c) fun a ha ↦ ⟨f, rfl, fun x hx ↦ (ite_eq_left ((ha x hx).trans_lt hc)).symm⟩
  exact (congrFun h c).symm.trans (ite_eq_right (lt_irrefl c))

/-- Each active node gives a point of the space. -/
private theorem nodePoint_mem (ht : CoveredNodes t) {c : OmegaOne} {n : ℕ} :
    nodePoint t c n ∈ nodeSpace t := by
  intro d hd a
  have hdc : d ≤ c := by
    by_contra h
    simp only [nodePoint, ite_eq_right h, Bool.false_eq_true] at hd
  rw [nodePoint, ite_eq_left hdc] at hd
  obtain ⟨m, hm⟩ : ∃ m, ∀ x ≤ d, t c n x = t d m x := by
    rcases hdc.lt_or_eq with h | rfl
    exacts [ht.coherent d c h n, ⟨n, fun _ _ ↦ rfl⟩]
  exact ⟨m, (hm d le_rfl).symm.trans hd, fun x _ hx ↦ by
    rw [nodePoint, ite_eq_left (hx.le.trans hdc), hm x hx.le]⟩

/-- The space of the nodes is not separable. -/
theorem not_separableSpace (ht : CoveredNodes t) : ¬SeparableSpace (nodeSpace t) := by
  rintro ⟨D, hD, hd⟩
  choose e he using fun f : nodeSpace t ↦ ht.exists_support f.property
  obtain ⟨b, hb⟩ := exists_bound_of_countable (hD.image e)
  obtain ⟨n, hn⟩ := ht.active b
  have ho : IsOpen {f : nodeSpace t | f.val b = true} :=
    (isOpen_of_finset (A := {f | f b = true}) {b} fun _ hf _ hg ↦
      (hg b (Finset.mem_singleton_self b)).symm.trans hf).preimage continuous_subtypeVal
  obtain ⟨g, hg, hgD⟩ := hd.inter_open_nonempty _ ho
    ⟨⟨nodePoint t b n, ht.nodePoint_mem⟩, (ite_eq_left le_rfl).trans hn⟩
  exact Bool.false_ne_true ((he g b (hb (mem_image_of_mem e hgD))).symm.trans hg)

end CoveredNodes

/-- **A compact L-space.** The principle gives a compact Hausdorff space which is perfectly normal
and not separable. -/
theorem CoveredNodesPrinciple.exists_space (h : CoveredNodesPrinciple) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ PerfectlyNormalSpace X ∧
      ¬SeparableSpace X :=
  let ⟨t, ht⟩ := h
  ⟨nodeSpace t, inferInstance, inferInstance, inferInstance, ht.perfectlyNormalSpace,
    ht.not_separableSpace⟩

/-- The principle refutes the statement that every perfectly normal compact Hausdorff space is
separable. -/
theorem CoveredNodesPrinciple.not_forall_separableSpace (h : CoveredNodesPrinciple) :
    ¬∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → PerfectlyNormalSpace X →
      SeparableSpace X := fun hL ↦
  let ⟨X, _, h1, h2, h3, h⟩ := h.exists_space
  h (hL X h1 h2 h3)

assert_standard_axioms CoveredNodesPrinciple.not_forall_separableSpace

end TopologyByExample.CompactLSpaces
