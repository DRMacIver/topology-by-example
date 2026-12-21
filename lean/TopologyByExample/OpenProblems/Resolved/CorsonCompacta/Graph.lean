/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Ccc
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.Separation
import Mathlib.Topology.Separation.GDelta

/-!
# Adding a Cantor set to a space with labelled tips

The graph of the label map into the Cantor space is closed over the open copy
of the original space. Include the whole fibre over infinity to obtain a compact
superspace. Each fibre of the second projection contains at most one tip.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology OnePoint TopologicalSpace

namespace TopologyByExample.GruenhageKoszmider

open Space MrowkaQSetConstruction CompactHausdorff

/-- Labels in the Cantor space compatible with the neighbourhoods of the tips. -/
structure Labels {A : Type} (G : System A) where
  /-- Labels of the tips. -/
  q : A → ℕ → Bool
  /-- Labels of the levels. -/
  p : ℕ → ℕ → Bool
  /-- Different tips have different labels. -/
  inj : Function.Injective q
  /-- On a sufficiently high level the branch words agree on the first `k` bits. -/
  agree : ∀ k, ∃ l, ∀ n ≥ l, ∀ a, n ∈ G.X a → ∀ i < k, p n i = q a i

namespace Labels

variable {A : Type} {G : System A} (D : Labels G)

/-- The map determined by the labels. -/
def label : Space G → ℕ → Bool
  | tip a => D.q a
  | node n _ => D.p n

theorem label_cont : Continuous D.label := by
  refine continuous_def.2 fun U h ↦ Space.isOpen_iff.2 ⟨fun n ↦ ?_, fun a ha ↦ ?_⟩
  · exact (show Continuous (fun _ : (G.L n).Pt ↦ D.p n) from continuous_const).isOpen_preimage _ h
  · obtain ⟨k, hk⟩ := exists_cyl_branchPrefix_subset h (show D.q a ∈ U from ha)
    obtain ⟨l, hl⟩ := D.agree k
    refine ⟨l, ?_⟩
    rintro (b | ⟨n, x⟩) hx
    · rw [(tip_mem _ _ _).1 hx]
      exact ha
    · exact hk ((mem_cyl_branchPrefix_iff _ _ _).2 (hl n hx.1 a hx.2.1))

/-- The graph together with the entire fibre above infinity. -/
def graph : Set (OnePoint (Space G) × (ℕ → Bool)) :=
  {z | ∀ x : Space G, z.1 = ↑x → D.label x = z.2}

theorem graph_closed : IsClosed D.graph := by
  let j := Prod.map ((↑) : Space G → OnePoint (Space G)) (id : (ℕ → Bool) → _)
  have he : D.graphᶜ = j '' D.label.graphᶜ := by
    ext z
    constructor
    · intro hz
      change ¬ ∀ x : Space G, z.1 = ↑x → D.label x = z.2 at hz
      push Not at hz
      obtain ⟨x, hx, hne⟩ := hz
      exact ⟨(x, z.2), hne, Prod.ext hx.symm rfl⟩
    · rintro ⟨⟨x, y⟩, hxy, rfl⟩ h
      exact hxy (h x rfl)
  rw [← isOpen_compl_iff, he]
  exact (isOpenMap_coe.prodMap .id) _ D.label_cont.isClosed_graph.isOpen_compl

instance : CompactSpace D.graph := isCompact_iff_compactSpace.1 D.graph_closed.isCompact

/-- Inclusion of the old space. -/
def old (x : Space G) : D.graph :=
  ⟨(↑x, D.label x), fun _ he ↦ congrArg D.label (coe_injective he).symm⟩

/-- Inclusion of the Cantor remainder. -/
def extra (p : ℕ → Bool) : D.graph :=
  ⟨(∞, p), fun x he ↦ (coe_ne_infty x he.symm).elim⟩

theorem cases_graph (z : D.graph) :
    (∃ x, z = D.old x) ∨ ∃ p, z = D.extra p := by
  obtain ⟨⟨x, p⟩, h⟩ := z
  induction x using OnePoint.rec with
  | infty => exact Or.inr ⟨p, rfl⟩
  | coe x => exact Or.inl ⟨x, Subtype.ext (Prod.ext rfl (h x rfl).symm)⟩

theorem continuous_extra : Continuous D.extra :=
  (continuous_const.prodMk continuous_id).subtype_mk _

theorem old_embedding : IsOpenEmbedding D.old := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    ((continuous_coe.prodMk D.label_cont).subtype_mk _) ?_ ?_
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

theorem ccc (hL : ∀ n, HereditarilyLindelofSpace (G.L n).Pt) :
    ∀ S : Set (Set D.graph), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S ho hd
  have h₁ := countable_setOf_preimage_nonempty_of_ccc D.old_embedding.continuous
    (ccc_open hL) (fun s hs ↦ (ho s hs).1) hd
  have h₂ := countable_setOf_preimage_nonempty_of_ccc D.continuous_extra
    countableChainCondition_of_separableSpace (fun s hs ↦ (ho s hs).1) hd
  refine (h₁.union h₂).mono fun s hs ↦ ?_
  obtain ⟨z, hz⟩ := (ho s hs).2
  rcases D.cases_graph z with ⟨x, rfl⟩ | ⟨p, rfl⟩
  · exact Or.inl ⟨hs, x, hz⟩
  · exact Or.inr ⟨hs, p, hz⟩

theorem corson (hc : ∀ n x, {w | x ∈ (G.L n).cone w}.Countable) :
    CorsonCompactSpace D.graph := by
  have := GruenhageKoszmider.corson G hc
  have : EberleinCompactSpace (ℕ → Bool) := compact_metrizable_eberleinCompact
  have : CorsonCompactSpace (ℕ → Bool) := eberleinCompact_corsonCompact
  obtain ⟨_, _, Γ, e, he, hs⟩ :=
    (corsonCompactSpace_prod (A := OnePoint (Space G)) (B := ℕ → Bool)).out
  exact ⟨inferInstance, inferInstance, Γ, e ∘ Subtype.val, he.comp .subtypeVal, fun z ↦ hs z⟩

theorem zeroDimensional : ZeroDimensionalSpace D.graph := by
  have := GruenhageKoszmider.zeroDimensional G
  infer_instance

theorem not_hereditarilyParacompact [Uncountable A] : ¬ HereditarilyParacompactSpace D.graph := by
  intro h
  exact not_paracompact (D.old_embedding.isEmbedding.toHomeomorph.paracompactSpace_iff.mpr
    (h.out _))

private theorem image_gdelta {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (ho : IsOpenMap f) (hi : Function.Injective f) {x : X}
    (h : IsGδ ({x} : Set X)) : IsGδ ({f x} : Set Y) := by
  obtain ⟨U, hu, he⟩ := h.eq_iInter_nat
  rw [← image_singleton, he, hi.injOn.image_iInter_eq]
  exact IsGδ.iInter_of_isOpen fun n ↦ ho _ (hu n)

private theorem old_gdelta (hL : ∀ n, HereditarilyLindelofSpace (G.L n).Pt)
    (x : Space G) : IsGδ ({D.old x} : Set D.graph) := by
  refine image_gdelta D.old_embedding.isOpenMap D.old_embedding.injective ?_
  rcases x with a | ⟨n, x⟩
  · have he : ({tip a} : Set (Space G)) = ⋂ k, tail G a k := by
      refine Subset.antisymm (singleton_subset_iff.2 (mem_iInter.2 fun _ ↦ rfl)) ?_
      rintro (b | ⟨n, y⟩) h
      · exact congrArg tip ((tip_mem _ _ _).1 (mem_iInter.1 h 0))
      · exact (Nat.not_succ_le_self _ (mem_iInter.1 h (n + 1)).1).elim
    rw [he]
    exact IsGδ.iInter_of_isOpen fun _ ↦ tail_open _ _
  · have : PerfectlyNormalSpace (G.L n).Pt :=
      perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
    exact image_gdelta (node_open n) (node_inj n) isClosed_singleton.isGδ

private theorem extra_gdelta (p : ℕ → Bool) : IsGδ ({D.extra p} : Set D.graph) := by
  have hf : {a | D.q a = p}.Finite := (finite_singleton p).preimage D.inj.injOn
  let C := ⋃ a ∈ {a | D.q a = p}, D.old '' tail G a 0
  have hc : IsCompact C := hf.isCompact_biUnion fun _ _ ↦
    (tail_compact _ _).image D.old_embedding.continuous
  let E := fun n ↦ D.old '' range (node (G := G) n)
  let π := fun z : D.graph ↦ z.val.2
  have he : {D.extra p} = (π ⁻¹' {p}) ∩ Cᶜ ∩ (⋂ n, (E n)ᶜ) := by
    refine Subset.antisymm (singleton_subset_iff.2 ⟨⟨rfl, ?_⟩, mem_iInter.2 fun n ↦ ?_⟩) ?_
    · intro h
      obtain ⟨a, -, x, -, he⟩ := mem_iUnion₂.1 h
      exact coe_ne_infty x (congrArg Prod.fst (Subtype.ext_iff.1 he))
    · rintro ⟨x, -, he⟩
      exact coe_ne_infty x (congrArg Prod.fst (Subtype.ext_iff.1 he))
    · intro z hz
      rcases D.cases_graph z with ⟨a | ⟨n, y⟩, rfl⟩ | ⟨q, rfl⟩
      · exact (hz.1.2 (mem_iUnion₂.2 ⟨a, hz.1.1, tip a, rfl, rfl⟩)).elim
      · exact (mem_iInter.1 hz.2 n ⟨_, mem_range_self y, rfl⟩).elim
      · exact congrArg D.extra (show q = p from hz.1.1)
  rw [he]
  exact (((IsGδ.singleton p).preimage continuous_subtypeVal.snd).inter
    hc.isClosed.isOpen_compl.isGδ).inter (IsGδ.iInter_of_isOpen fun n ↦
      ((level_compact n).image D.old_embedding.continuous).isClosed.isOpen_compl)

/-- Countable character at the added points follows by deleting countably many levels
and at most one tip in each fibre. -/
theorem firstCountable (hL : ∀ n, HereditarilyLindelofSpace (G.L n).Pt) :
    FirstCountableTopology D.graph := by
  refine firstCountableTopology_of_regularSpace_of_isGδ_closure (fun z ↦ ?_)
    fun _ ↦ ⟨univ, Filter.univ_mem, isCompact_univ.isCountablyCompact⟩
  rw [isClosed_singleton.closure_eq]
  rcases D.cases_graph z with ⟨x, rfl⟩ | ⟨p, rfl⟩
  · exact D.old_gdelta hL x
  · exact D.extra_gdelta p

end Labels
end TopologyByExample.GruenhageKoszmider
