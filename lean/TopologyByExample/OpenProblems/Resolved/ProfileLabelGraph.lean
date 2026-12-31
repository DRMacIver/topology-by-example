/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

import Mathlib.Tactic
import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.GraphSeparation
import TopologyByExample.Theorems.LuzinSets
import TopologyByExample.Theorems.SparseTwin007

/-!
# Graph compactifications with a Cantor remainder

The graph construction is adapted from Deklan Webster's `CorsonCompacta.Graph`, written by
Codex (OpenAI's AI model). We use labels for which the inverse image of every closed nowhere
dense set is σ-compact. For separated sets, the part of the old space over the interior
of the trace of one closure can be expanded in the old space. Over the frontier there are
only countably many compact pieces to treat.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace OnePoint
open TopologyByExample.GruenhageKoszmider.Space

namespace TopologyByExample.LadderCones
noncomputable section

/-- The Cantor remainder used for all our graph compactifications. -/
public abbrev Bits := ℕ → Bool

structure Paint (X : Type) [TopologicalSpace X] where
  val : X → Bits
  cont : Continuous val
  thin : ∀ F : Set Bits, IsClosed F → IsNowhereDense F → IsSigmaCompact (val ⁻¹' F)

namespace Paint

variable {X : Type} [TopologicalSpace X] (D : Paint X)

def graph : Set (OnePoint X × Bits) :=
  {z | ∀ x : X, z.1 = ↑x → D.val x = z.2}

theorem graph_closed : IsClosed D.graph := by
  let j := Prod.map ((↑) : X → OnePoint X) (id : Bits → _)
  have he : D.graphᶜ = j '' D.val.graphᶜ := by
    ext z
    constructor
    · intro hz
      change ¬ ∀ x : X, z.1 = ↑x → D.val x = z.2 at hz
      push Not at hz
      obtain ⟨x, hx, hne⟩ := hz
      exact ⟨(x, z.2), hne, Prod.ext hx.symm rfl⟩
    · rintro ⟨⟨x, y⟩, hxy, rfl⟩ h
      exact hxy (h x rfl)
  rw [← isOpen_compl_iff, he]
  exact (isOpenMap_coe.prodMap .id) _ D.cont.isClosed_graph.isOpen_compl

instance : CompactSpace D.graph := isCompact_iff_compactSpace.1 D.graph_closed.isCompact

def old (x : X) : D.graph := ⟨(↑x, D.val x), fun _ he ↦ congrArg D.val (coe_injective he).symm⟩

def extra (p : Bits) : D.graph := ⟨(∞, p), fun x he ↦ (coe_ne_infty x he.symm).elim⟩

theorem cases_graph (z : D.graph) : (∃ x, z = D.old x) ∨ ∃ p, z = D.extra p := by
  obtain ⟨⟨x, p⟩, h⟩ := z
  induction x using OnePoint.rec with
  | infty => exact Or.inr ⟨p, rfl⟩
  | coe x => exact Or.inl ⟨x, Subtype.ext (Prod.ext rfl (h x rfl).symm)⟩

theorem continuous_extra : Continuous D.extra :=
  (continuous_const.prodMk continuous_id).subtype_mk _

theorem old_embedding : IsOpenEmbedding D.old := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    ((continuous_coe.prodMk D.cont).subtype_mk _) ?_ ?_
  · intro x y h
    exact coe_injective (congrArg Prod.fst (Subtype.ext_iff.1 h))
  · intro U hu
    have he : D.old '' U = (fun z : D.graph ↦ z.val.1) ⁻¹' ((↑) '' U) := by
      ext z
      constructor
      · rintro ⟨x, hx, rfl⟩
        exact ⟨x, hx, rfl⟩
      · rintro ⟨x, hx, he⟩
        exact ⟨x, hx, Subtype.ext (Prod.ext he (z.property x he.symm))⟩
    rw [he]
    exact (isOpenMap_coe _ hu).preimage continuous_subtypeVal.fst

theorem old_ne (x : X) (p : Bits) : D.old x ≠ D.extra p :=
  fun h ↦ coe_ne_infty x (congrArg Prod.fst (Subtype.ext_iff.1 h))

theorem image_gdelta {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]
    {f : Y → Z} (ho : IsOpenMap f) (hi : Function.Injective f) {x : Y}
    (h : IsGδ ({x} : Set Y)) : IsGδ ({f x} : Set Z) := by
  obtain ⟨U, hu, he⟩ := h.eq_iInter_nat
  rw [← image_singleton, he, hi.injOn.image_iInter_eq]
  exact IsGδ.iInter_of_isOpen fun n ↦ ho _ (hu n)

variable [T2Space X] [WeaklyLocallyCompactSpace X]

theorem firstCountable (h : ∀ x : X, IsGδ ({x} : Set X)) : FirstCountableTopology D.graph := by
  refine firstCountableTopology_of_regularSpace_of_isGδ_closure (fun z ↦ ?_)
    fun _ ↦ ⟨univ, Filter.univ_mem, isCompact_univ.isCountablyCompact⟩
  rw [isClosed_singleton.closure_eq]
  rcases D.cases_graph z with ⟨x, rfl⟩ | ⟨p, rfl⟩
  · exact image_gdelta D.old_embedding.isOpenMap D.old_embedding.injective (h x)
  have : PerfectSpace Bits := perfectSpace_pi_of_infinite
  have : Filter.NeBot (𝓝[≠] p) := perfectSpace_iff_forall_not_isolated.mp ‹PerfectSpace Bits› p
  obtain ⟨K, hk, he⟩ := D.thin {p} isClosed_singleton (by
    rw [IsNowhereDense, closure_singleton, interior_singleton])
  let π := fun z : D.graph ↦ z.val.2
  have hp : {D.extra p} = (π ⁻¹' {p}) ∩ ⋂ n, (D.old '' K n)ᶜ := by
    refine Subset.antisymm (singleton_subset_iff.2 ⟨rfl, mem_iInter.2 fun n ↦ ?_⟩) ?_
    · rintro ⟨y, -, h⟩
      exact D.old_ne y p h
    · intro z hz
      rcases D.cases_graph z with ⟨x, rfl⟩ | ⟨q, rfl⟩
      · obtain ⟨n, hn⟩ := mem_iUnion.1 (he ▸ (show x ∈ D.val ⁻¹' {p} from hz.1))
        exact (mem_iInter.1 hz.2 n ⟨x, hn, rfl⟩).elim
      · exact congrArg D.extra (show q = p from hz.1)
  rw [hp]
  exact ((IsGδ.singleton p).preimage continuous_subtypeVal.snd).inter
    (IsGδ.iInter_of_isOpen fun n ↦
      ((hk n).image D.old_embedding.continuous).isClosed.isOpen_compl)

omit [T2Space X] in
theorem exceptional (H : Set D.graph) :
    ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧
      ∀ x, D.old x ∈ H → D.val x ∉ interior (D.extra ⁻¹' closure H) →
        x ∈ ⋃ n, interior (K n) := by
  let C := D.extra ⁻¹' closure H
  have hc : IsClosed C := isClosed_closure.preimage D.continuous_extra
  have hs := D.thin (frontier C) isClosed_frontier (by
    rw [IsNowhereDense, isClosed_frontier.closure_eq, interior_frontier hc])
  let B := {U : Set Bits | IsOpen U ∧
    ∃ k : Set X, IsCompact k ∧ ∀ x, D.old x ∈ H → D.val x ∈ U → x ∈ k}
  have : Nonempty B := ⟨⟨∅, isOpen_empty, ∅, isCompact_empty, fun _ _ h ↦ h.elim⟩⟩
  have hcov : Cᶜ ⊆ ⋃ b : B, b.val := by
    intro p hp
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.1
      (isClosed_closure.isOpen_compl : IsOpen (closure H)ᶜ)
    have hW : (∞, p) ∈ W := by
      change D.extra p ∈ (closure H)ᶜ at hp
      rw [← he] at hp
      exact hp
    obtain ⟨U, V, hu, hv, hi, hvp, hsub⟩ := isOpen_prod_iff.1 hw ∞ p hW
    refine mem_iUnion.2 ⟨⟨V, hv, ((↑) ⁻¹' U : Set X)ᶜ,
      ((isOpen_iff_of_mem hi).1 hu).2, fun x hx hxp hxu ↦ ?_⟩, hvp⟩
    have hh : D.old x ∈ (closure H)ᶜ := by
      rw [← he]
      exact hsub ⟨hxu, hxp⟩
    exact hh (subset_closure hx)
  obtain ⟨g, hg⟩ := (HereditarilyLindelofSpace.isLindelof Cᶜ).indexed_countable_subcover
    _ (fun b ↦ b.property.1) hcov
  choose L hL hL' using fun n ↦ (g n).property.2
  have hl := hs.isLindelof.union (isSigmaCompact_iUnion_of_isCompact L hL).isLindelof
  let A := {k : Set X | IsCompact k}
  have : Nonempty A := ⟨⟨∅, isCompact_empty⟩⟩
  have hu : (D.val ⁻¹' frontier C) ∪ (⋃ n, L n) ⊆ ⋃ b : A, interior b.val := by
    intro x _
    obtain ⟨k, hk, hx⟩ := exists_compact_mem_nhds x
    exact mem_iUnion.2 ⟨⟨k, hk⟩, mem_interior_iff_mem_nhds.2 hx⟩
  obtain ⟨f, hf⟩ := hl.indexed_countable_subcover _ (fun _ ↦ isOpen_interior) hu
  refine ⟨fun n ↦ (f n).val, fun n ↦ (f n).property, fun x hx hn ↦ hf ?_⟩
  by_cases h : D.val x ∈ C
  · exact Or.inl ⟨subset_closure h, hn⟩
  · obtain ⟨n, hh⟩ := mem_iUnion.1 (hg h)
    exact Or.inr (mem_iUnion.2 ⟨n, hL' n x hx hh⟩)


variable [CompletelyNormalSpace X]

theorem cover {H J : Set D.graph} (hd : Disjoint H (closure J))
    (hd' : Disjoint (closure H) J) :
    ∃ U : ℕ → Set D.graph, (∀ n, IsOpen (U n)) ∧ H ⊆ ⋃ n, U n ∧
      ∀ n, Disjoint (closure (U n)) J := by
  let C := D.extra ⁻¹' closure H
  have hc : IsClosed C := isClosed_closure.preimage D.continuous_extra
  have ho := D.old_embedding.isOpenMap
  have hcont := D.old_embedding.continuous
  have hsep : SeparatedNhds (D.old ⁻¹' H) (D.old ⁻¹' J) := by
    refine separatedNhds_iff_disjoint.2 (completely_normal ?_ ?_)
    · rw [← ho.preimage_closure_eq_closure_preimage hcont]
      exact hd'.preimage _
    · rw [← ho.preimage_closure_eq_closure_preimage hcont]
      exact hd.preimage _
  obtain ⟨U, W, hu, hw, hU, hW, hdis⟩ := hsep
  have hmiss (x : X) (hx : D.old x ∈ closure (D.old '' U)) (hj : D.old x ∈ J) : False := by
    have h : x ∈ closure U := by
      rw [← preimage_image_eq U D.old_embedding.injective,
        ← ho.preimage_closure_eq_closure_preimage hcont]
      exact hx
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.1 h W hw (hW hj)
    exact disjoint_left.1 hdis hy' hy
  obtain ⟨K, hk, hK⟩ := D.exceptional H
  obtain ⟨V, hv, hdV, hV⟩ := lindelof_cover
    ((HereditarilyLindelofSpace.isLindelof (D.extra ⁻¹' H)).image D.continuous_extra)
    (hd.mono_left (image_preimage_subset _ _))
  let T (n : ℕ) := U ∩ (D.val ⁻¹' interior C ∪ interior (K n))
  refine ⟨fun n ↦ D.old '' T n ∪ V n, fun n ↦ (ho _ (hu.inter
    ((isOpen_interior.preimage D.cont).union isOpen_interior))).union (hv n), ?_, ?_⟩
  · intro z hz
    rcases D.cases_graph z with ⟨x, rfl⟩ | ⟨p, rfl⟩
    · by_cases h : D.val x ∈ interior C
      · exact mem_iUnion.2 ⟨0, Or.inl ⟨x, ⟨hU hz, Or.inl h⟩, rfl⟩⟩
      obtain ⟨n, hn⟩ := mem_iUnion.1 (hK x hz h)
      exact mem_iUnion.2 ⟨n, Or.inl ⟨x, ⟨hU hz, Or.inr hn⟩, rfl⟩⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.1 (hV ⟨p, hz, rfl⟩)
      exact mem_iUnion.2 ⟨n, Or.inr hn⟩
  · intro n
    rw [closure_union]
    refine disjoint_union_left.2 ⟨disjoint_left.2 ?_, hdV n⟩
    intro z hz hj
    rcases D.cases_graph z with ⟨x, rfl⟩ | ⟨p, rfl⟩
    · exact hmiss x (closure_mono (image_mono inter_subset_left) hz) hj
    have hs : D.old '' T n ⊆
        (fun z : D.graph ↦ z.val.2) ⁻¹' C ∪ D.old '' K n := by
      rintro _ ⟨x, ⟨-, hx | hx⟩, rfl⟩
      · exact Or.inl (show D.val x ∈ C from interior_subset hx)
      · exact Or.inr ⟨x, interior_subset hx, rfl⟩
    rcases closure_minimal hs ((hc.preimage continuous_subtypeVal.snd).union
      ((hk n).image hcont).isClosed) hz with hp | ⟨x, -, he⟩
    · exact disjoint_left.1 hd' hp hj
    · exact D.old_ne x p he

theorem completelyNormal : CompletelyNormalSpace D.graph where
  completely_normal H J hd' hd := by
    obtain ⟨V, hv, hs, hdv⟩ := D.cover hd hd'
    obtain ⟨W, hw, ht, hdw⟩ := D.cover hd'.symm hd.symm
    exact separatedNhds_iff_disjoint.1
      (MrowkaQSetConstruction.separated_of_countable_open_covers hv hw hs ht hdv hdw)

end Paint
end
end TopologyByExample.LadderCones
