/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle010
import all TopologyByExample.Spaces.IncidenceChain
import all TopologyByExample.Spaces.LeafBundle010
public import TopologyByExample.Spaces.LeafBundle024
import all TopologyByExample.Spaces.LeafBundle024
public import TopologyByExample.Theorems.BlockWordsConnected
public import TopologyByExample.Spaces.LayeredMooreValues

/-!
# Two spaces of words

The words over the layered Moore space and over the incidence chain. Covering properties and the
size of the letters distinguish them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Cardinal

namespace TopologyByExample

open BlockWords.Block.Space

namespace MooreWords

open LayeredMoore LayeredMoore.Space

private theorem ne_pole {z : LayeredMoore.Space} (h : ∀ e, z ≠ pole e) (e) : z ≠ block.pole e :=
  h e

/-- The space of words over the layered Moore space is metacompact. -/
theorem metacompactSpace : MetacompactSpace Words :=
  block.metacompactSpace (O := fun a ↦ U 0 a.val) (fun _ ↦ ⟨basic_open 0 _, self _ 0⟩)
    fun b ↦ (finite_centres b.val).preimage Subtype.val_injective.injOn

/-- The space of words over the layered Moore space is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Words := by
  obtain ⟨q, hq, h⟩ := tangled
  exact block.not_countablyParacompactSpace (fun m n h ↦ hq (vertex.inj h).2)
    (fun i ↦ ne_pole fun e ↦ by simp)
    (fun S hS ↦ isClosed_of_subset_level (hS.trans (range_subset_iff.mpr fun n ↦ ⟨q n, rfl⟩))) h

private def letterEdge (x : Label) : block.Letter := ⟨edge 0 x x, ne_pole fun e ↦ by simp⟩

private theorem letterEdge_injective : Function.Injective letterEdge :=
  fun _ _ h ↦ (edge.inj (congrArg Subtype.val h)).2.1

/-- The space of words over the layered Moore space has uncountable cellularity. -/
theorem not_countableChainCondition : ¬∀ S : Set (Set Words), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro h
  have := block.countable_of_countableChainCondition h (A := range letterEdge) (by
    rintro _ ⟨x, rfl⟩
    exact ⟨isClosed_singleton, edge_open 0 x x⟩)
  refine labels_large (countable_univ_iff.mpr ?_)
  have := this.to_subtype
  exact (rangeFactorization_injective.mpr letterEdge_injective).countable

/-- The space of words over the layered Moore space has the cardinality of the continuum. -/
theorem mk_words : #Words = 𝔠 := by
  have h : 𝔠 ≤ #block.Letter := mk_label ▸ mk_le_of_injective letterEdge_injective
  have : Infinite block.Letter := infinite_iff.mpr (aleph0_le_continuum.trans h)
  exact block.mk_space.trans (le_antisymm (LayeredMoore.mk_space ▸ mk_subtype_le _) h)

end MooreWords

namespace AlephWords

open IncidenceChain IncidenceChain.Space

private theorem ne_pole {z : IncidenceChain.Space} (h : ∀ e, z ≠ pole e) (e) : z ≠ block.pole e :=
  h e

/-- The space of words over the incidence chain is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Words := by
  refine block.not_countablyParacompactSpace (p := point) point_inj
    (fun i ↦ ne_pole fun e ↦ by simp [point])
    (fun S hS ↦ row_closed (hS.trans (range_subset_iff.mpr in_row))) fun W hW ↦ ?_
  obtain ⟨A, hA, h⟩ := intersects 0 W (fun n ↦ (hW n).1) fun n ↦ (hW n).2
  obtain ⟨r, hr⟩ := outside_level hA 0
  exact ⟨vertex (0, r), fun V hV ↦ (h _ hr (by simp) V hV).frequently⟩

/-- The space of words over the incidence chain is not metacompact. -/
theorem not_metacompactSpace : ¬MetacompactSpace Words := by
  intro hm
  let A : Set Vertex := {x | x.1 = 0}
  have hA : ¬A.Countable := fun h ↦ by
    obtain ⟨_, hr⟩ := outside_level h 0
    exact hr rfl
  obtain ⟨W, hW, hf⟩ := block.exists_expansion (p := fun x : A ↦ vertex x.val)
    (fun x y h ↦ Subtype.ext (vertex.inj h)) (fun i ↦ ne_pole fun e ↦ by simp)
    fun S hS ↦ row_closed (hS.trans (range_subset_iff.mpr fun x ↦
      ⟨x.val.2, by rw [← show x.val.1 = 0 from x.property]⟩))
  choose d F C hF hn hC hsub using fun x ↦ (op.mp (hW x).1).1 _ (hW x).2
  obtain ⟨S, -, hS, hfree⟩ := free_set (univ : Set A)
    (fun h ↦ hA (countable_coe_iff.mp (countable_univ_iff.mp h))) (fun x ↦ Subtype.val ⁻¹' F x)
    (fun x ↦ (hF x).preimage Subtype.val_injective.injOn) hn
  choose t ht using fun x : A ↦ outside (hC x)
  let t' : Vertex → ℝ := fun x ↦ if h : x ∈ A then t ⟨x, h⟩ else 0
  let p (n) := leaf ⟨0, n, Subtype.val '' S, t'⟩
  apply hS
  refine (countable_iUnion fun n ↦ (hf (p n)).countable).mono fun x hx ↦ ?_
  refine mem_iUnion.mpr ⟨d x, hsub x ⟨?_, le_rfl, mem_image_of_mem _ hx, ?_, ?_⟩⟩
  · simp [show x.val.1 = 0 from x.property]
  · refine disjoint_left.mpr ?_
    rintro _ hz ⟨y, hy, rfl⟩
    exact disjoint_left.mp (hfree x hx) hz hy
  · simpa [t'] using ht x

private def letterLeaf (p : Leaf) : block.Letter := ⟨leaf p, ne_pole fun e ↦ by simp⟩

private theorem letterLeaf_injective : Function.Injective letterLeaf :=
  fun _ _ h ↦ leaf.inj (congrArg Subtype.val h)

/-- The space of words over the incidence chain has uncountable cellularity. -/
theorem not_countableChainCondition : ¬∀ S : Set (Set Words), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro h
  have := block.countable_of_countableChainCondition h (A := range letterLeaf) (by
    rintro _ ⟨x, rfl⟩
    exact ⟨leaf_closed x, leaf_open x⟩)
  have := this.to_subtype
  have h1 : Countable Leaf := (rangeFactorization_injective.mpr letterLeaf_injective).countable
  have h2 : Function.Injective fun r : ℝ ↦ (⟨0, 0, ∅, fun _ ↦ r⟩ : Leaf) :=
    fun r s h ↦ congrFun (Leaf.mk.inj h).2.2.2 (0, 0)
  exact not_countable h2.countable

private theorem mk_vertex : #Vertex = 𝔠 := by
  rw [mk_prod, mk_real]
  simp

/-- The space of words over the incidence chain has cardinality `2 ^ 𝔠`. -/
theorem mk_words : #Words = 2 ^ 𝔠 := by
  have hc : 𝔠 ≤ 2 ^ 𝔠 := (cantor _).le
  have h : 2 ^ 𝔠 ≤ #block.Letter := by
    have h1 : #(Set Vertex) = 2 ^ 𝔠 := by rw [mk_set, mk_vertex]
    rw [← h1]
    exact mk_le_of_injective (letterLeaf_injective.comp
      fun S T h ↦ (Leaf.mk.inj h).2.2.1 : Function.Injective fun S : Set Vertex ↦
        letterLeaf ⟨0, 0, S, fun _ ↦ 0⟩)
  have : Infinite block.Letter := infinite_iff.mpr (aleph0_le_continuum.trans (hc.trans h))
  refine block.mk_space.trans (le_antisymm ((mk_subtype_le _).trans ?_) h)
  let f : Vertex ⊕ (ℤ × ℕ × Set Vertex × (Vertex → ℝ)) ⊕ Bool → IncidenceChain.Space :=
    Sum.elim vertex (Sum.elim (fun p ↦ leaf ⟨p.1, p.2.1, p.2.2.1, p.2.2.2⟩) pole)
  have hf : Function.Surjective f := by
    rintro (x | p | e)
    · exact ⟨.inl x, rfl⟩
    · exact ⟨.inr (.inl (p.height, p.depth, p.support, p.tag)), rfl⟩
    · exact ⟨.inr (.inr e), rfl⟩
  refine (mk_le_of_surjective hf).trans (le_of_eq ?_)
  have h1 : #(Vertex → ℝ) = 2 ^ 𝔠 := by
    rw [← power_def, mk_real, mk_vertex, power_self_eq aleph0_le_continuum]
  have h2 : #(ℤ × ℕ × Set Vertex × (Vertex → ℝ)) = 2 ^ 𝔠 := by
    have h3 : ℵ₀ ≤ (2 : Cardinal) ^ 𝔠 := aleph0_le_continuum.trans hc
    simp [mk_prod, h1, mk_real, mul_eq_self h3, aleph0_mul_eq h3]
  have h5 : #Bool ≤ 2 ^ 𝔠 := (mk_le_aleph0).trans (aleph0_le_continuum.trans hc)
  rw [mk_sum, mk_sum, h2, mk_vertex]
  simp only [lift_id]
  rw [add_eq_left (aleph0_le_continuum.trans hc) h5, add_eq_right (aleph0_le_continuum.trans hc) hc]

/-- A vertex of the incidence chain lies in the closure of a set of leaves whose countable subsets
are closed. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Words := by
  intro h
  let x : Vertex := (0, 0)
  obtain ⟨f, hf, he⟩ := block.exists_continuous_letters
  let q (n : ℕ) (t : ℝ) : Leaf := ⟨0, n, {x}, fun _ ↦ t⟩
  let A : Set Words := {w | ∃ n t, w = word [letterLeaf (q n t)]}
  have hx : word [⟨vertex x, ne_pole fun e ↦ by simp⟩] ∈ closure A := by
    refine mem_closure_iff.mpr fun O hO hxO ↦ ?_
    rw [← he] at hxO
    obtain ⟨n, F, C, -, hx, hC, hs⟩ := (op.mp (hO.preimage hf)).1 x hxO
    obtain ⟨t, ht⟩ := outside hC
    refine ⟨f (leaf (q n t)), hs ⟨by simp [q, x], le_rfl, rfl, by simpa [q] using hx, ht⟩, n, t, ?_⟩
    exact he (letterLeaf (q n t))
  obtain ⟨C, hCA, hC, hxC⟩ := h.out A _ hx
  let V : Set IncidenceChain.Space := {z | ∃ n t, z = leaf (q n t) ∧ word [letterLeaf (q n t)] ∈ C}
  have hV : V.Countable := by
    refine (hC.preimage_of_injOn (f := fun p : Leaf ↦ (word [letterLeaf p] : Words))
      (fun p _ p' _ h ↦ letterLeaf_injective (by simpa using h))).image leaf |>.mono ?_
    rintro _ ⟨n, t, rfl, h⟩
    exact ⟨_, h, rfl⟩
  have hVc : IsClosed V := by
    refine isOpen_compl_iff.mp (op.mpr ⟨fun y _ ↦ ?_, fun e _ ↦ ⟨1, ?_⟩⟩)
    · let g : IncidenceChain.Space → ℝ
        | leaf p => p.tag y
        | _ => 0
      refine ⟨0, ∅, g '' V, finite_empty, by simp, hV.image _, ?_⟩
      rintro z hz ⟨n, t, rfl, h⟩
      exact hz.2.2.2.2 ⟨_, ⟨n, t, rfl, h⟩, rfl⟩
    · rintro z hz ⟨n, t, rfl, h⟩
      change (1 : ℤ) ≤ ht e 0 at hz
      cases e <;> simp [ht] at hz
  have hcl := block.isClosed_letters hVc (by rintro e ⟨n, t, h, -⟩; cases e <;> cases h)
  have hsub : C ⊆ (fun a : block.Letter ↦ (word [a] : Words)) '' {a | a.val ∈ V} := by
    intro z hz
    obtain ⟨n, t, rfl⟩ := hCA hz
    exact ⟨_, ⟨n, t, rfl, hz⟩, rfl⟩
  obtain ⟨a, ⟨n, t, ha, -⟩, h⟩ := closure_minimal hsub hcl hxC
  have : a.val = vertex x := congrArg Subtype.val (List.cons.inj (word.inj h)).1
  exact IncidenceChain.Space.noConfusion (ha.symm.trans this)

end AlephWords

end TopologyByExample
