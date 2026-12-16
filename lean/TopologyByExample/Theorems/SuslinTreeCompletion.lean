/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.Completion
public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Theorems.SparseTwin083
public import TopologyByExample.Theorems.SuslinCarrier

/-!
# `TopologyByExample.Theorems.SuslinTreeCompletion`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.SuslinTreeOrder
section _Consolidated_001

/-!
# The nonseparable ccc order obtained from a binary Souslin tree

Every nonempty open interval contains a whole tree cone. Disjoint open families
therefore give antichains. A countable family of nodes has bounded heights;
an open interval at a higher node misses it, so the lexicographic order is
nonseparable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.SuslinLine.BinarySouslinTree

variable (T : BinarySouslinTree)

instance : TopologicalSpace T.Node := Preorder.topology _
instance : OrderTopology T.Node := ⟨rfl⟩

/-- Every nonempty open set contains the full extension cone of a node. -/
theorem exists_prefix_cone_subset_open {U : Set T.Node} (hU : IsOpen U) (hn : U.Nonempty) :
    ∃ r : T.Node, ∀ u, T.Prefix r u → u ∈ U := by
  obtain ⟨s, t, hst, hsub⟩ := hU.exists_Ioo_subset hn
  obtain ⟨r, hr⟩ := T.exists_prefix_cone_subset hst
  exact ⟨r, fun u hu ↦ hsub (hr u hu)⟩

/-- Countable tree antichains give the topological countable chain condition. -/
theorem ccc : ∀ S : Set (Set T.Node), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro S hS hd
  choose r hr using fun U : S ↦ T.exists_prefix_cone_subset_open
    (hS U.val U.property).1 (hS U.val U.property).2
  have hinj : Function.Injective r := by
    intro U V he
    apply Subtype.ext
    by_contra hn
    exact Set.disjoint_left.mp (hd U.property V.property hn)
      (hr U _ (T.prefix_refl _)) (he ▸ hr V _ (T.prefix_refl _))
  have hc : (range r).Countable := T.antichains _ (by
    rintro _ ⟨U, rfl⟩ _ ⟨V, rfl⟩ hne hp
    have hUV : U.val ≠ V.val := fun h ↦ hne (congrArg r (Subtype.ext h))
    exact Set.disjoint_left.mp (hd U.property V.property hUV)
      (hr U _ hp) (hr V _ (T.prefix_refl _)))
  have : Countable S := countable_univ_iff.mp
    (countable_of_injective_of_countable_image hinj.injOn (by simpa only [image_univ] using hc))
  exact to_countable S

/-- Between two points with a common initial segment, every coordinate in that
segment is unchanged. -/
theorem prefix_coordinates_of_between {s t z : T.Node} {a : OmegaOne}
    (he : ∀ b < a, s.val b = t.val b) (hsz : s ≤ z) (hzt : z ≤ t) :
    ∀ b < a, z.val b = s.val b := by
  intro b
  induction b using WellFoundedLT.induction with
  | ind b ih =>
    intro hb
    have hearlier : ∀ c < b, z.val c = s.val c := fun c hc ↦ ih c hc (hc.trans hb)
    have hl : s.val b ≤ z.val b :=
      Pi.apply_le_of_toLex hsz (fun c hc ↦ (hearlier c hc).symm)
    have hu : z.val b ≤ t.val b :=
      Pi.apply_le_of_toLex hzt (fun c hc ↦ (hearlier c hc).trans (he c (hc.trans hb)))
    exact le_antisymm (hu.trans_eq (he b hb).symm) hl

/-- An interval around a node excludes every node of smaller height. -/
theorem height_le_of_mem_child_interval {r z : T.Node}
    (hz : z ∈ Ioo (T.left r) (T.right r)) : T.height r ≤ T.height z := by
  have he : ∀ a < T.height r, (T.left r).val a = (T.right r).val a :=
    fun a ha ↦ ((T.prefix_left r).2 a ha).symm.trans ((T.prefix_right r).2 a ha)
  have hcoords := T.prefix_coordinates_of_between he hz.1.le hz.2.le
  by_contra hn
  have hh : T.height z < T.height r := lt_of_not_ge hn
  have hc : z.val (T.height z) = r.val (T.height z) :=
    (hcoords _ hh).trans ((T.prefix_left r).2 _ hh).symm
  exact T.nonzero hh (hc.symm.trans (T.zero z _ le_rfl))

/-- A countable set of nodes cannot be dense in the lexicographic order. -/
theorem not_separable : ¬SeparableSpace T.Node := by
  intro h
  let := h
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense T.Node
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hDc.image T.height)
  let t : T.Node := Classical.arbitrary T.Node
  let b := max (T.height t) (Order.succ a)
  obtain ⟨r, hr, _⟩ := T.normal t b (le_max_left _ _)
  obtain ⟨z, hzD, hz⟩ := hDd.exists_mem_open isOpen_Ioo
    ⟨r, T.left_lt r, T.lt_right r⟩
  have hza : T.height z ≤ a := ha (mem_image_of_mem _ hzD)
  have har : a < T.height r := by
    rw [hr]
    exact (Order.lt_succ a).trans_le (le_max_right _ _)
  exact (not_lt_of_ge hza) (har.trans_le (T.height_le_of_mem_child_interval hz))

end TopologyByExample.SuslinLine.BinarySouslinTree

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SuslinTreeCompletion
section _Consolidated_002

/-!
# From a normal binary Souslin tree to a complete Suslin line

The Dedekind completion of the lexicographic node order is compact and densely
ordered. The node order embeds densely and continuously, so its countable
chain condition passes to the completion. Removing the endpoints produces a
conditionally complete, nonseparable ccc dense line without endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace DedekindCut
namespace TopologyByExample.SuslinLine.BinarySouslinTree

variable (T : BinarySouslinTree)

/-- The Dedekind completion of the lexicographic node order. -/
abbrev Completion := DedekindCut T.Node

instance : TopologicalSpace T.Completion := Preorder.topology _
instance : OrderTopology T.Completion := ⟨rfl⟩

instance : Nontrivial T.Completion :=
  (principalEmbedding (α := T.Node)).injective.nontrivial

/-- A principal cut lies strictly between any two distinct cuts after refining
the interval once. -/
theorem exists_principal_between {a b : T.Completion} (hab : a < b) :
    ∃ t : T.Node, a < principal t ∧ principal t < b := by
  obtain ⟨c, hac, hcb⟩ := exists_between hab
  obtain ⟨t, hat, htc⟩ := DedekindCut.lt_iff_exists.mp hac
  exact ⟨t, hat, htc.trans_lt hcb⟩

/-- The original node order embeds densely into its completion. -/
theorem denseRange_principal : DenseRange (principal : T.Node → T.Completion) := by
  apply dense_iff_inter_open.mpr
  intro U hU hn
  obtain ⟨a, b, hab, hsub⟩ := hU.exists_Ioo_subset hn
  obtain ⟨t, ht⟩ := T.exists_principal_between hab
  exact ⟨principal t, hsub ht, mem_range_self t⟩

/-- The completion map is a topological embedding. -/
theorem isEmbedding_principal : IsEmbedding (principal : T.Node → T.Completion) := by
  have hi := induced_orderTopology (principal : T.Node → T.Completion)
    DedekindCut.principal_lt_principal (fun h ↦ T.exists_principal_between h)
  refine ⟨⟨?_⟩, (principalEmbedding (α := T.Node)).injective⟩
  exact (OrderTopology.topology_eq_generate_intervals (α := T.Node)).trans
    hi.topology_eq_generate_intervals.symm

/-- Dense continuous images preserve the countable chain condition. -/
theorem completion_ccc : ∀ S : Set (Set T.Completion),
    (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S hS hd
  apply (countable_setOf_preimage_nonempty_of_ccc
    (DedekindCut.continuous_principal (α := T.Node)) T.ccc (fun U hU ↦ (hS U hU).1) hd).mono
  intro U hU
  exact ⟨hU, T.denseRange_principal.exists_mem_open (hS U hU).1 (hS U hU).2⟩

/-- Principal cuts are never endpoints. -/
theorem principal_mem_interior (t : T.Node) : principal t ∈ Ioo (⊥ : T.Completion) ⊤ :=
  ⟨bot_lt_iff_ne_bot.mpr (fun h ↦ (not_lt_bot
    ((DedekindCut.principal_lt_principal.mpr (T.left_lt t)).trans_eq h))),
   lt_top_iff_ne_top.mpr (fun h ↦ (not_top_lt
    (h ▸ DedekindCut.principal_lt_principal.mpr (T.lt_right t))))⟩

/-- The complete endpoint-free line inside the completion. -/
abbrev Interior := Ioo (⊥ : T.Completion) ⊤

instance : Inhabited T.Interior :=
  ⟨⟨principal (Classical.arbitrary T.Node), T.principal_mem_interior _⟩⟩

instance : Nontrivial T.Interior := by
  let t : T.Node := Classical.arbitrary T.Node
  refine ⟨⟨⟨principal t, T.principal_mem_interior t⟩,
    ⟨principal (T.right t), T.principal_mem_interior _⟩, ?_⟩⟩
  intro h
  exact (DedekindCut.principal_lt_principal.mpr (T.lt_right t)).ne
    (congrArg Subtype.val h)

/-- The nonseparable node order prevents separability of the complete interior. -/
theorem interior_not_separable : ¬SeparableSpace T.Interior := by
  intro h
  let := h
  let : SecondCountableTopology T.Interior :=
    SecondCountableTopology.of_separableSpace_orderTopology T.Interior
  have hi : IsEmbedding (fun t : T.Node ↦
      (⟨principal t, T.principal_mem_interior t⟩ : T.Interior)) :=
    T.isEmbedding_principal.codRestrict _ _
  let : SecondCountableTopology T.Node := hi.secondCountableTopology
  exact T.not_separable inferInstance

/-- The complete line constructed from the purely combinatorial tree. -/
def standardLine : StandardLine where
  Carrier := T.Interior
  order := inferInstance
  dense := inferInstance
  noMin := inferInstance
  noMax := inferInstance
  nontrivial := inferInstance
  topology := inferInstance
  orderTopology := inferInstance
  ccc := ccc_of_isOpenEmbedding isOpen_Ioo.isOpenEmbedding_subtypeVal T.completion_ccc
  nonseparable := T.interior_not_separable

end BinarySouslinTree

/-- A normal binary Souslin tree yields a complete Suslin line. -/
theorem existsSuslinLine_of_binarySouslinTree (h : ExistsBinarySouslinTree) : ExistsSuslinLine :=
  ⟨(Classical.choice h).standardLine⟩

end TopologyByExample.SuslinLine

end

end _Consolidated_002
