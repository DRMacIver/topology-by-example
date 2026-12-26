/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# Two ordinal sides over a Hausdorff gap

The space in Bardyla, Nyikos and Zdomskyy, *Countably compact extensions and
cardinal characteristics of the continuum*, Lemma 6.1. We complement their
decreasing family so that both sides are increasing modulo finite sets. We
allow empty initial layers as well. The two copies of the first uncountable
ordinal have the same countable set of isolated points attached along a gap.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TwoSidedGap

/-- Two increasing sides of a Hausdorff gap with disjoint representatives at
each ordinal. The first side has label false. -/
structure Data where
  /-- The subsets of the natural numbers on each side. -/
  layer : Bool → OmegaOne → Set ℕ
  /-- Earlier layers are almost contained in later ones. -/
  mono : ∀ s ⦃a b⦄, a ≤ b → (layer s a \ layer s b).Finite
  /-- Later layers have infinitely many new elements. -/
  strict : ∀ s ⦃a b⦄, a < b → (layer s b \ layer s a).Infinite
  /-- The representatives at a fixed ordinal are disjoint. -/
  disjoint : ∀ a, Disjoint (layer false a) (layer true a)
  /-- No single set almost separates the two families. -/
  gap : ∀ L, ¬∀ a, (layer false a \ L).Finite ∧ (L ∩ layer true a).Finite

namespace Data

variable (G : Data)

/-- Layers on opposite sides meet only in finite sets. -/
theorem cross {s t : Bool} (hne : s ≠ t) (a b : OmegaOne) :
    (G.layer s a ∩ G.layer t b).Finite := by
  have h : Disjoint (G.layer s (max a b)) (G.layer t (max a b)) := by
    cases s <;> cases t
    · exact (hne rfl).elim
    · exact G.disjoint _
    · exact (G.disjoint _).symm
    · exact (hne rfl).elim
  apply ((G.mono s (le_max_left a b)).union (G.mono t (le_max_right a b))).subset
  rintro n ⟨hn, hm⟩
  by_cases hu : n ∈ G.layer s (max a b)
  · exact .inr ⟨hm, disjoint_left.mp h hu⟩
  exact .inl ⟨hn, hu⟩

/-- Every infinite subset of the natural numbers meets some layer
outside the bottom layer of its side in infinitely many points. -/
def Captures : Prop :=
  ∀ D : Set ℕ, D.Infinite → ∃ s a, (D ∩ (G.layer s a \ G.layer s ⊥)).Infinite

/-- The isolated natural points and the two ordinal sides. -/
inductive Space (G : Data)
  /-- A natural point. -/
  | point : ℕ → Space G
  /-- An ordinal point on one of the two sides. -/
  | index : Bool → OmegaOne → Space G

/-- The natural points for a given gap. -/
abbrev pt : ℕ → G.Space := Space.point

/-- The ordinal points on either side of the gap. -/
abbrev edge : Bool → OmegaOne → G.Space := Space.index

instance : Nontrivial G.Space := ⟨G.pt 0, G.edge false ⊥, by nofun⟩

/-- The block on a side at a given upper endpoint, lower endpoint and finite
set of omitted natural points. -/
def block (s : Bool) (a b : OmegaOne) (F : Finset ℕ) : Set G.Space :=
  {x | match x with
    | .point n => n ∈ G.layer s a ∧ n ∉ G.layer s b ∧ n ∉ F
    | .index t i => t = s ∧ b < i ∧ i ≤ a}

/-- Membership of a natural point in a block. -/
theorem pt_mem_block {n : ℕ} {s : Bool} {a b : OmegaOne} {F : Finset ℕ} :
    G.pt n ∈ G.block s a b F ↔ n ∈ G.layer s a ∧ n ∉ G.layer s b ∧ n ∉ F := Iff.rfl

/-- Membership of an ordinal point in a block. -/
theorem edge_mem_block {t s : Bool} {i a b : OmegaOne} {F : Finset ℕ} :
    G.edge t i ∈ G.block s a b F ↔ t = s ∧ b < i ∧ i ≤ a := Iff.rfl

private theorem shrink_block (s : Bool) {a b c : OmegaOne} (h : b ≤ c)
    (F : Finset ℕ) : ∃ K : Finset ℕ, G.block s a c K ⊆ G.block s a b F := by
  refine ⟨F ∪ (G.mono s h).toFinset, ?_⟩
  rintro (n | ⟨t, i⟩) hx
  · obtain ⟨hn, hc, hF⟩ := (G.pt_mem_block).mp hx
    exact G.pt_mem_block.mpr ⟨hn, fun hb ↦ hF (Finset.mem_union_right _
      ((G.mono s h).mem_toFinset.mpr ⟨hb, hc⟩)), fun hf ↦ hF (Finset.mem_union_left _ hf)⟩
  obtain ⟨ht, hi, hia⟩ := G.edge_mem_block.mp hx
  exact G.edge_mem_block.mpr ⟨ht, h.trans_lt hi, hia⟩

private theorem add_exceptions (s : Bool) (a b : OmegaOne) {F K : Finset ℕ}
    (h : F ⊆ K) : G.block s a b K ⊆ G.block s a b F := by
  rintro (n | ⟨t, i⟩) hx
  · exact G.pt_mem_block.mpr ⟨hx.1, hx.2.1, fun hn ↦ hx.2.2 (h hn)⟩
  exact hx

instance : TopologicalSpace G.Space where
  IsOpen U := ∀ s a, ⊥ < a → G.edge s a ∈ U →
    ∃ b < a, ∃ F : Finset ℕ, G.block s a b F ⊆ U
  isOpen_univ s a ha _ := ⟨⊥, ha, ∅, subset_univ _⟩
  isOpen_inter U V hU hV s a ha h := by
    obtain ⟨b, hb, F, hF⟩ := hU s a ha h.1
    obtain ⟨c, hc, K, hK⟩ := hV s a ha h.2
    obtain ⟨F', hf⟩ := G.shrink_block (a := a) s (le_max_left b c) F
    obtain ⟨K', hk⟩ := G.shrink_block (a := a) s (le_max_right b c) K
    exact ⟨_, max_lt hb hc, F' ∪ K', subset_inter
      ((G.add_exceptions _ _ _ Finset.subset_union_left).trans (hf.trans hF))
      ((G.add_exceptions _ _ _ Finset.subset_union_right).trans (hk.trans hK))⟩
  isOpen_sUnion U h s a ha hx := by
    obtain ⟨V, hV, hv⟩ := hx
    obtain ⟨b, hb, F, hF⟩ := h V hV s a ha hv
    exact ⟨b, hb, F, hF.trans (subset_sUnion_of_mem hV)⟩

/-- The natural points are isolated. -/
theorem isOpen_pt (n : ℕ) : IsOpen {G.pt n} := by
  intro s a _ h
  cases (mem_singleton_iff.mp h)

/-- Each bottom ordinal point is isolated. -/
theorem isOpen_bottom (s : Bool) : IsOpen {G.edge s ⊥} := by
  intro t a ha h
  obtain ⟨_, e⟩ := Space.index.inj (mem_singleton_iff.mp h)
  exact (ha.ne e.symm).elim

instance : T1Space G.Space where
  t1 y := by
    apply isOpen_compl_iff.mp
    intro s a ha h
    cases y with
    | point n =>
      refine ⟨⊥, ha, {n}, ?_⟩
      rintro x hx rfl
      exact (G.pt_mem_block.mp hx).2.2 (Finset.mem_singleton_self n)
    | index t i =>
      by_cases hi : i < a
      · refine ⟨i, hi, ∅, ?_⟩
        rintro x hx rfl
        exact (lt_irrefl i) (G.edge_mem_block.mp hx).2.1
      refine ⟨⊥, ha, ∅, ?_⟩
      rintro x hx rfl
      obtain ⟨rfl, _, hia⟩ := G.edge_mem_block.mp hx
      exact h (congrArg (G.edge _) (le_antisymm (le_of_not_gt hi) hia))

/-- Blocks are open, since going down to a smaller upper endpoint costs
only finitely many more exceptions. -/
theorem isOpen_block (s : Bool) (a b : OmegaOne) (F : Finset ℕ) :
    IsOpen (G.block s a b F) := by
  intro t i _ h
  obtain ⟨rfl, hi, hia⟩ := G.edge_mem_block.mp h
  refine ⟨b, hi, F ∪ (G.mono t hia).toFinset, ?_⟩
  rintro (n | ⟨u, j⟩) hx
  · obtain ⟨hn, hb, hF⟩ := G.pt_mem_block.mp hx
    refine G.pt_mem_block.mpr ⟨?_, hb, fun hf ↦ hF (Finset.mem_union_left _ hf)⟩
    exact Classical.byContradiction fun hna ↦
      hF (Finset.mem_union_right _ ((G.mono t hia).mem_toFinset.mpr ⟨hn, hna⟩))
  obtain ⟨hu, hj, hji⟩ := G.edge_mem_block.mp hx
  exact G.edge_mem_block.mpr ⟨hu, hj, hji.trans hia⟩

/-- Blocks are closed. A point on the other side sees only finitely many
natural points of the block in its own layer. -/
theorem isClosed_block (s : Bool) (a b : OmegaOne) (F : Finset ℕ) :
    IsClosed (G.block s a b F) := by
  apply isOpen_compl_iff.mp
  intro t i hi h
  by_cases ht : t = s
  · subst t
    by_cases hai : a < i
    · refine ⟨a, hai, ∅, ?_⟩
      rintro (n | ⟨u, j⟩) hx hy
      · exact (G.pt_mem_block.mp hx).2.1 (G.pt_mem_block.mp hy).1
      exact (G.edge_mem_block.mp hx).2.1.not_ge (G.edge_mem_block.mp hy).2.2
    have hib : i ≤ b := le_of_not_gt fun hbi ↦
      h (G.edge_mem_block.mpr ⟨rfl, hbi, le_of_not_gt hai⟩)
    refine ⟨⊥, hi, (G.mono s hib).toFinset, ?_⟩
    rintro (n | ⟨u, j⟩) hx hy
    · obtain ⟨hn, _, hF⟩ := G.pt_mem_block.mp hx
      exact hF ((G.mono s hib).mem_toFinset.mpr ⟨hn, (G.pt_mem_block.mp hy).2.1⟩)
    exact (G.edge_mem_block.mp hy).2.1.not_ge ((G.edge_mem_block.mp hx).2.2.trans hib)
  refine ⟨⊥, hi, (G.cross ht i a).toFinset, ?_⟩
  rintro (n | ⟨u, j⟩) hx hy
  · obtain ⟨hn, _, hF⟩ := G.pt_mem_block.mp hx
    exact hF ((G.cross ht i a).mem_toFinset.mpr ⟨hn, (G.pt_mem_block.mp hy).1⟩)
  exact ht ((G.edge_mem_block.mp hx).1.symm.trans (G.edge_mem_block.mp hy).1)

/-- Positive ordinal points have a neighbourhood basis of blocks. -/
theorem nhds_basis (s : Bool) {a : OmegaOne} (ha : ⊥ < a) :
    (𝓝 (G.edge s a)).HasBasis (fun _ : Iio a × Finset ℕ ↦ True)
      (fun i ↦ G.block s a i.1 i.2) := by
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hu
    obtain ⟨V, hVU, hV, hv⟩ := mem_nhds_iff.mp hu
    obtain ⟨b, hb, F, hF⟩ := hV s a ha hv
    exact ⟨(⟨b, hb⟩, F), trivial, hF.trans hVU⟩
  rintro ⟨⟨⟨b, hb⟩, F⟩, _, h⟩
  exact mem_of_superset ((G.isOpen_block s a b F).mem_nhds
    (G.edge_mem_block.mpr ⟨rfl, hb, le_rfl⟩)) h

instance : FirstCountableTopology G.Space where
  nhds_generated_countable x := by
    have isolated (y : G.Space) (h : IsOpen {y}) : (𝓝 y).IsCountablyGenerated := by
      rw [(isOpen_singleton_iff_nhds_eq_pure y).mp h]
      infer_instance
    cases x with
    | point n => exact isolated _ (G.isOpen_pt n)
    | index s a =>
      rcases (bot_le : ⊥ ≤ a).eq_or_lt with rfl | ha
      · exact isolated _ (G.isOpen_bottom s)
      have := (OmegaOne.countable_Iio a).to_subtype
      exact (G.nhds_basis s ha).isCountablyGenerated

instance : ZeroDimensionalSpace G.Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro x U hx hU
  have isolated (z : G.Space) (hz : z ∈ U) (ho : IsOpen {z}) :
      ∃ V : Set G.Space, IsClopen V ∧ z ∈ V ∧ V ⊆ U :=
    ⟨{z}, ⟨isClosed_singleton, ho⟩, rfl, singleton_subset_iff.mpr hz⟩
  cases x with
  | point n => exact isolated _ hx (G.isOpen_pt n)
  | index s a =>
    rcases (bot_le : ⊥ ≤ a).eq_or_lt with rfl | ha
    · exact isolated _ hx (G.isOpen_bottom s)
    obtain ⟨b, hb, F, hF⟩ := hU s a ha hx
    exact ⟨_, ⟨G.isClosed_block s a b F, G.isOpen_block s a b F⟩,
      G.edge_mem_block.mpr ⟨rfl, hb, le_rfl⟩, hF⟩

/-- The natural points together with both bottom points form a dense set. -/
theorem dense_isolated : Dense (range G.pt ∪ range (fun s ↦ G.edge s ⊥)) := by
  apply dense_iff_inter_open.mpr
  rintro U hU ⟨x, hx⟩
  cases x with
  | point n => exact ⟨_, hx, .inl ⟨n, rfl⟩⟩
  | index s a =>
    rcases (bot_le : ⊥ ≤ a).eq_or_lt with rfl | ha
    · exact ⟨_, hx, .inr ⟨s, rfl⟩⟩
    obtain ⟨b, hb, F, hF⟩ := hU s a ha hx
    obtain ⟨n, ⟨hn, hn'⟩, hf⟩ := ((G.strict s hb).sdiff F.finite_toSet).nonempty
    exact ⟨_, hF (G.pt_mem_block.mpr ⟨hn, hn', hf⟩), .inl ⟨n, rfl⟩⟩

instance : SeparableSpace G.Space :=
  ⟨⟨_, (countable_range _).union (countable_range _), G.dense_isolated⟩⟩

/-- Each ordinal side is a closed copy of the first uncountable ordinal. -/
theorem isClosedEmbedding_edge (s : Bool) : IsClosedEmbedding (G.edge s) := by
  refine .of_continuous_injective_isClosedMap ?_ (fun _ _ he ↦ (Space.index.inj he).2) ?_
  · apply continuous_def.mpr
    intro U hU
    apply isOpen_iff_forall_mem_open.mpr
    intro a ha
    rcases (bot_le : ⊥ ≤ a).eq_or_lt with rfl | h
    · refine ⟨Iic ⊥, ?_, OmegaOne.isOpen_Iic _, mem_Iic.mpr le_rfl⟩
      intro i hi
      rw [le_antisymm (mem_Iic.mp hi) bot_le]
      exact ha
    obtain ⟨b, hb, F, hF⟩ := hU s a h ha
    exact ⟨Ioc b a, fun _ hi ↦ hF (G.edge_mem_block.mpr ⟨rfl, hi.1, hi.2⟩),
      isOpen_Ioi.inter (OmegaOne.isOpen_Iic _), hb, le_rfl⟩
  intro D hD
  apply isOpen_compl_iff.mp
  intro t a ha h
  by_cases ht : t = s
  · subst t
    have hx : a ∈ Dᶜ := fun hd ↦ h (mem_image_of_mem _ hd)
    obtain ⟨b, hb, hs⟩ := exists_Ioc_subset_of_mem_nhds
      (hD.isOpen_compl.mem_nhds hx) ⟨⊥, ha⟩
    refine ⟨b, hb, ∅, ?_⟩
    rintro _ hi ⟨i, hd, rfl⟩
    exact hs (G.edge_mem_block.mp hi).2 hd
  refine ⟨⊥, ha, ∅, ?_⟩
  rintro _ hi ⟨i, _, rfl⟩
  exact ht (G.edge_mem_block.mp hi).1.symm

/-- The closed ordinal side precludes the Lindelöf property. -/
theorem not_lindelofSpace : ¬LindelofSpace G.Space :=
  fun _ ↦ OmegaOne.not_lindelofSpace (G.isClosedEmbedding_edge false).LindelofSpace

/-- The space has cardinality ℵ₁. -/
theorem cardinality : Cardinal.mk G.Space = Cardinal.aleph 1 := by
  let e : G.Space ≃ ℕ ⊕ (Bool × OmegaOne) :=
    { toFun := fun
        | .point n => .inl n
        | .index s a => .inr (s, a)
      invFun := Sum.elim G.pt (Function.uncurry G.edge)
      left_inv := by rintro (n | ⟨s, a⟩) <;> rfl
      right_inv := by rintro (n | ⟨s, a⟩) <;> rfl }
  have h : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by
    change Cardinal.mk (Ordinal.omega 1).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.mk_nat,
    Cardinal.mk_bool, h]
  simp only [Cardinal.lift_id]
  rw [Cardinal.mul_eq_right (Cardinal.aleph0_le_aleph _)
    ((Cardinal.ofNat_lt_aleph0 (n := 2)).le.trans (Cardinal.aleph0_le_aleph _)) two_ne_zero,
    Cardinal.add_eq_right (Cardinal.aleph0_le_aleph _) (Cardinal.aleph0_le_aleph _)]

end Data
end TopologyByExample.TwoSidedGap
