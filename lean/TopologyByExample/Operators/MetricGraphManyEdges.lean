/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.MetricGraph

/-!
# Graphs with many selected edges

Further properties of the graph `TopologyByExample.MetricGraph`, whose edges are copies of a
connected metric space `K`. The results here allow uncountably many edges, and they allow vertices
without a countable neighbourhood base in every neighbourhood of which there are edges.

## Main statements

* `TopologyByExample.MetricGraph.exists_tendsto_of_edges`: the choice of a convergent sequence with
  one point from each of countably many sets.
* `TopologyByExample.MetricGraph.meagre_of_dense`: if `K` is meagre and the ends of the edges are
  dense, then the graph is meagre.
* `TopologyByExample.MetricGraph.not_hasCountableDispersionSet`: with uncountably many edges there
  is no countable dispersion set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.MetricGraph

universe u w

variable {X : Type u} [TopologicalSpace X] {K : Type w} [MetricSpace K] {p q : K}
  {R : Set (Edge X)}

/-- Edges accumulate at a point if every neighbourhood contains both ends of one of them. -/
@[expose] def Accumulate (T : Set (Edge X)) (x : X) : Prop :=
  ∀ U ∈ 𝓝 x, ∃ i ∈ T, i.a.val ∈ U ∧ i.b.val ∈ U

/-- Suppose that at each point of `X` one can choose a convergent sequence with one term from each
of countably many sets accumulating there, and that this is also true for sets of edges at the
points without a countable neighbourhood base. Then the graph has the first property. -/
theorem exists_tendsto_of_edges
    (hX : ∀ (x : X) (S : ℕ → Set X), (∀ n, x ∈ closure (S n)) →
      ∃ u : ℕ → X, (∀ n, u n ∈ S n) ∧ Tendsto u atTop (𝓝 x))
    (hR : ∀ x : X, (𝓝 x).IsCountablyGenerated ∨ ∀ T : ℕ → Set (Edge X), (∀ n, T n ⊆ R) →
      (∀ n, Accumulate (T n) x) → ∃ i : ℕ → Edge X, (∀ n, i n ∈ T n) ∧
        Tendsto (fun n ↦ (i n).a.val) atTop (𝓝 x) ∧ Tendsto (fun n ↦ (i n).b.val) atTop (𝓝 x))
    {y : MetricGraph R p q} {S : ℕ → Set (MetricGraph R p q)} (hS : ∀ n, y ∈ closure (S n)) :
    ∃ u : ℕ → MetricGraph R p q, (∀ n, u n ∈ S n) ∧ Tendsto u atTop (𝓝 y) := by
  classical
  have hcount (h : (𝓝 y).IsCountablyGenerated) :
      ∃ u : ℕ → MetricGraph R p q, (∀ n, u n ∈ S n) ∧ Tendsto u atTop (𝓝 y) := by
    obtain ⟨V, hV⟩ := (𝓝 y).exists_antitone_basis
    choose u huV huS using fun i ↦ mem_closure_iff_nhds.1 (hS i) _ (hV.mem i)
    exact ⟨u, huS, hV.tendsto huV⟩
  cases y with
  | edge i t =>
    refine hcount ?_
    rw [← (isOpenEmbedding_edge i).map_nhds_eq]
    infer_instance
  | v x =>
    rcases hR x with h | hR
    · obtain ⟨V, hV⟩ := (𝓝 x).exists_antitone_basis
      refine hcount (HasBasis.isCountablyGenerated (p := fun _ : ℕ ↦ True)
        (s := fun n ↦ tube (interior (V n)) (1 / (n + 1))) ⟨fun W ↦ ⟨fun hW ↦ ?_,
          fun ⟨n, _, h⟩ ↦ mem_of_superset ((isOpen_tube isOpen_interior
            Nat.one_div_pos_of_nat).mem_nhds
              (v_mem_tube.mpr (mem_interior_iff_mem_nhds.mpr (hV.mem n)))) h⟩⟩)
      obtain ⟨U, hU, hx, ε, hε, h⟩ := exists_tube hW
      obtain ⟨m, -, hm⟩ := hV.toHasBasis.mem_iff.mp (hU.mem_nhds hx)
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
      refine ⟨max m k, trivial, (tube_mono (interior_subset.trans
        ((hV.antitone (le_max_left m k)).trans hm)) ?_).trans h⟩
      exact (Nat.one_div_le_one_div (le_max_right m k)).trans hk.le
    -- The point `z` is close to the vertex `c`.
    let P (n : ℕ) (c : X) (z : MetricGraph R p q) : Prop :=
      ∀ (U : Set X) (ε : ℝ), 1 / ((n : ℝ) + 1) < ε → c ∈ U → z ∈ tube U ε
    let A (n : ℕ) : Set X := {c | ∃ z ∈ S n, P n c z}
    let T (n : ℕ) : Set (Edge X) := {i | ∃ (h : i ∈ R) (t : Inner p q), edge ⟨i, h⟩ t ∈ S n}
    have key (n : ℕ) : x ∈ closure (A n) ∨ Accumulate (T n) x := by
      by_contra! h
      obtain ⟨U₁, hU₁, h1⟩ : ∃ U ∈ 𝓝 x, U ∩ A n = ∅ := by
        simpa only [mem_closure_iff_nhds, not_forall, not_nonempty_iff_eq_empty, exists_prop]
          using h.1
      obtain ⟨U₂, hU₂, h2⟩ : ∃ U ∈ 𝓝 x, ∀ i ∈ T n, ¬(i.a.val ∈ U ∧ i.b.val ∈ U) := by
        simpa only [Accumulate, not_forall, not_exists, not_and, exists_prop] using h.2
      obtain ⟨z, hz, hzS⟩ := mem_closure_iff.mp (hS n) _
        (isOpen_tube (isOpen_interior (s := U₁ ∩ U₂)) (Nat.one_div_pos_of_nat (n := n)))
        (v_mem_tube.mpr (mem_interior_iff_mem_nhds.mpr (inter_mem hU₁ hU₂)))
      have hA {c : X} (hc : c ∈ interior (U₁ ∩ U₂)) (h : P n c z) : False :=
        (h1 ▸ (⟨(interior_subset hc).1, z, hzS, h⟩ : c ∈ U₁ ∩ A n) : c ∈ (∅ : Set X))
      cases z with
      | v c => exact hA hz fun V ε _ hc ↦ hc
      | edge i t =>
        rcases edge_mem_tube.mp hz with ⟨ha, hb⟩ | ⟨ha, ht⟩ | ⟨hb, ht⟩
        · exact h2 i ⟨i.property, t, hzS⟩ ⟨(interior_subset ha).2, (interior_subset hb).2⟩
        · exact hA ha fun V ε hε hc ↦ Or.inr (Or.inl ⟨hc, ht.trans hε⟩)
        · exact hA hb fun V ε hε hc ↦ Or.inr (Or.inr ⟨hc, ht.trans hε⟩)
    obtain ⟨c, hc, hlim⟩ := hX x (fun n ↦ if x ∈ closure (A n) then A n else univ) fun n ↦ by
      split_ifs with h
      · exact h
      · simp
    -- Vertices close to points of `S n` or edges with a point of `S n`.
    have hz : ∃ z : ℕ → MetricGraph R p q, (∀ n, z n ∈ S n) ∧ ∀ U ∈ 𝓝 x, ∀ᶠ n : ℕ in atTop,
        ∀ ε : ℝ, 1 / ((n : ℝ) + 1) < ε → z n ∈ tube U ε := by
      by_cases h : ∀ n, x ∈ closure (A n)
      · choose z hzS hz using fun n ↦ (by simpa only [ite_eq_left (h n)] using hc n : c n ∈ A n)
        exact ⟨z, hzS, fun U hU ↦ (hlim.eventually hU).mono fun n hn ε hε ↦ hz n U ε hε hn⟩
      push Not at h
      obtain ⟨m, hm⟩ := h
      obtain ⟨i, hi, ha, hb⟩ := hR (fun n ↦ if x ∈ closure (A n) then T m else T n)
        (fun n ↦ by split_ifs <;> exact fun _ h ↦ h.1) fun n ↦ by
          split_ifs with h
          · exact (key m).resolve_left hm
          · exact (key n).resolve_left h
      have hex (n : ℕ) : ∃ z ∈ S n, ∀ U : Set X, c n ∈ U → (i n).a.val ∈ U → (i n).b.val ∈ U →
          ∀ ε : ℝ, 1 / ((n : ℝ) + 1) < ε → z ∈ tube U ε := by
        by_cases h : x ∈ closure (A n)
        · obtain ⟨z, hzS, hz⟩ := (by simpa only [ite_eq_left h] using hc n : c n ∈ A n)
          exact ⟨z, hzS, fun U hU _ _ ε hε ↦ hz U ε hε hU⟩
        · obtain ⟨hiR, t, ht⟩ := (by simpa only [ite_eq_right h] using hi n : i n ∈ T n)
          exact ⟨_, ht, fun U _ ha hb ε _ ↦ Or.inl ⟨ha, hb⟩⟩
      choose z hzS hz using hex
      refine ⟨z, hzS, fun U hU ↦ ?_⟩
      filter_upwards [hlim.eventually hU, ha.eventually hU, hb.eventually hU] with n h1 h2 h3
      exact hz n U h1 h2 h3
    obtain ⟨z, hzS, hz⟩ := hz
    refine ⟨z, hzS, fun W hW ↦ ?_⟩
    obtain ⟨U, hU, hx, ε, hε, h⟩ := exists_tube hW
    change ∀ᶠ n in atTop, z n ∈ W
    filter_upwards [hz U (hU.mem_nhds hx),
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually (gt_mem_nhds hε)] with n h1 h2
    exact h (h1 ε h2)

/-! ### Category and dispersion sets -/

/-- The union of all open edges is an open copy of a disjoint sum. -/
theorem isOpenEmbedding_edges :
    IsOpenEmbedding (fun z : Σ _ : R, Inner p q ↦ (edge z.1 z.2 : MetricGraph R p q)) := by
  refine .of_continuous_injective_isOpenMap (continuous_sigma fun i ↦ continuous_edge i) ?_
    (isOpenMap_sigma.2 fun i ↦ (isOpenEmbedding_edge i).isOpenMap)
  rintro ⟨i, t⟩ ⟨j, r⟩ h
  obtain rfl := edge_index h
  exact congrArg _ (edge_injective i h)

/-- The graph is meagre if `K` is meagre and the ends of the edges are dense in `X`. -/
theorem meagre_of_dense [PreconnectedSpace K] (hpq : p ≠ q) (hK : IsMeagre (univ : Set K))
    (hd : Dense {x : X | ∃ i ∈ R, i.a.val = x ∨ i.b.val = x}) :
    IsMeagre (univ : Set (MetricGraph R p q)) := by
  have : ConnectedSpace K := ⟨⟨p⟩⟩
  have : Nontrivial K := ⟨p, q, hpq⟩
  have ho : IsOpen {z : K | z ≠ p ∧ z ≠ q} := isOpen_ne.inter isOpen_ne
  have hD : Dense {z : K | z ≠ p ∧ z ≠ q} := by
    exact (dense_compl_singleton p).inter_of_isOpen_left (dense_compl_singleton q) isOpen_ne
  let E : Set (MetricGraph R p q) := range fun z : Σ _ : R, Inner p q ↦ edge z.1 z.2
  have hE : Dense E := by
    have h1 (i : R) (z : K) : branch hpq i z ∈ closure E := by
      refine closure_mono ?_
        ((continuous_branch hpq i).range_subset_closure_image_dense hD ⟨z, rfl⟩)
      rintro _ ⟨t, ht, rfl⟩
      exact ⟨⟨i, ⟨t, ht⟩⟩, (branch_edge hpq i ⟨t, ht⟩).symm⟩
    intro z
    cases z with
    | edge i t => exact subset_closure ⟨⟨i, t⟩, rfl⟩
    | v x =>
      have h2 : closure {x : X | ∃ i ∈ R, i.a.val = x ∨ i.b.val = x} ⊆
          v ⁻¹' closure E := by
        refine closure_minimal ?_ (isClosed_closure.preimage continuous_v)
        rintro _ ⟨i, hi, rfl | rfl⟩
        · exact mem_preimage.2 (by simpa only [branch_p] using h1 ⟨i, hi⟩ p)
        · exact mem_preimage.2 (by simpa only [branch_q] using h1 ⟨i, hi⟩ q)
      exact h2 (hd x)
  have huniv : (univ : Set (MetricGraph R p q)) = Eᶜ ∪ E := (compl_union_self E).symm
  rw [huniv]
  refine IsMeagre.union ?_ ?_
  · apply IsNowhereDense.isMeagre
    rw [isOpenEmbedding_edges.isOpen_range.isClosed_compl.isNowhereDense_iff]
    exact hE.interior_compl
  · have h : IsMeagre (univ : Set (Inner p q)) :=
      hK.preimage_of_isOpenMap continuous_subtypeVal ho.isOpenMap_subtypeVal
    have h' : IsMeagre (univ : Set (Σ _ : R, Inner p q)) :=
      h.preimage_of_isOpenMap (f := fun z : Σ _ : R, Inner p q ↦ z.2)
        (continuous_sigma fun _ ↦ continuous_id) (isOpenMap_sigma.2 fun _ ↦ IsOpenMap.id)
    simpa only [image_univ] using isOpenEmbedding_edges.isInducing.isMeagre_image h'

/-- If there is an edge and the space of its inner points is a nonempty Baire space, then the graph
is not meagre. -/
theorem not_meagre [Nonempty (Inner p q)] [BaireSpace (Inner p q)] (i : R) :
    ¬IsMeagre (univ : Set (MetricGraph R p q)) := fun h ↦
  not_isMeagre_of_isOpen isOpen_univ univ_nonempty
    (h.preimage_of_isOpenMap (continuous_edge i) (isOpenEmbedding_edge i).isOpenMap)

/-- If there are uncountably many edges with inner points, then the graph does not satisfy the
countable chain condition. -/
theorem not_countableChainCondition [Nonempty (Inner p q)] (hc : ¬R.Countable) :
    ¬∀ S : Set (Set (MetricGraph R p q)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  let f (i : R) : Set (MetricGraph R p q) := range (edge i)
  have hf {i j : R} (h : ¬Disjoint (f i) (f j)) : i = j := by
    obtain ⟨_, ⟨s, rfl⟩, t, ht⟩ := not_disjoint_iff.1 h
    exact (edge_index ht).symm
  have hne (i : R) : (f i).Nonempty := range_nonempty _
  have hinj : Function.Injective f := fun i j hij ↦ hf fun hd ↦ by
    rw [← hij] at hd
    exact (hne i).ne_empty (disjoint_self.1 hd)
  have hr := h (range f) (by
    rintro _ ⟨i, rfl⟩
    exact ⟨(isOpenEmbedding_edge i).isOpen_range, hne i⟩) (by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
      by_contra hd
      exact hij (congrArg f (hf hd)))
  have := hr.to_subtype
  have : Countable R := (hinj.codRestrict fun i ↦ mem_range_self i).countable
  exact hc this.to_set

/-- If there are uncountably many edges and `K` is connected and locally connected, then the graph
has no countable dispersion set. -/
theorem not_hasCountableDispersionSet [PreconnectedSpace K] [LocallyConnectedSpace K] (hpq : p ≠ q)
    (hc : ¬R.Countable) : ¬HasCountableDispersionSet (MetricGraph R p q) := by
  intro h
  have : ConnectedSpace K := ⟨⟨p⟩⟩
  have : Nontrivial K := ⟨p, q, hpq⟩
  obtain ⟨F, hF, hT⟩ := h.exists_set
  obtain ⟨i, hi⟩ : ∃ i : R, Disjoint (range (edge i)) F := by
    by_contra! h
    choose f hf hfF using fun i ↦ not_disjoint_iff.1 (h i)
    have hinj : Function.Injective fun i ↦ (⟨f i, hfF i⟩ : F) := fun i j hij ↦ by
      obtain ⟨t, ht⟩ := hf i
      obtain ⟨r, hr⟩ := hf j
      exact edge_index (ht.trans ((congrArg Subtype.val hij).trans hr.symm))
    have := hF.to_subtype
    exact hc hinj.countable.to_set
  obtain ⟨z, -⟩ := height_surjective hpq 0
  have ho : IsOpen {z : K | z ≠ p ∧ z ≠ q} := isOpen_ne.inter isOpen_ne
  have : LocallyConnectedSpace (Inner p q) := ho.isOpenEmbedding_subtypeVal.locallyConnectedSpace
  have hO : IsOpen (connectedComponent z) := isOpen_connectedComponent
  have hsub := hT (edge i '' connectedComponent z) (fun y ⟨t, _, ht⟩ ↦
    disjoint_left.1 hi ⟨t, ht⟩) (isPreconnected_connectedComponent.image _
      (continuous_edge i).continuousOn)
  have h1 : connectedComponent z = {z} := by
    refine subset_antisymm (fun y hy ↦ ?_) (singleton_subset_iff.2 mem_connectedComponent)
    exact edge_injective i (hsub ⟨y, hy, rfl⟩ ⟨z, mem_connectedComponent, rfl⟩)
  have h2 : IsOpen ({z.val} : Set K) := by
    simpa only [h1, image_singleton] using ho.isOpenMap_subtypeVal _ hO
  exact not_isOpen_singleton z.val h2

end TopologyByExample.MetricGraph
