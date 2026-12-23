/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathlessGraphLaws

/-!
# Winning strategies at a point, and convergence in graphs with many edges

Two players choose in turn a neighbourhood of a point `x` and a point of that neighbourhood. If
the first player can force the chosen points to converge to `x`, then every set with `x` in its
closure contains a sequence that converges to `x`. The first player has a winning strategy at
points with a countable neighbourhood base and at points with a neighbourhood that is almost
contained in every other one. A winning strategy in a space of vertices gives one in every graph
over this space, whether or not the graph is first countable.

## Main statements

* `TopologyByExample.IsWinningPoint`: the first player has a winning strategy at the point.
* `TopologyByExample.IsWinningPoint.mem_seqClosure`, `TopologyByExample.frechetUrysohnSpace_of_win`.
* `TopologyByExample.isWinningPoint_of_isCountablyGenerated`,
  `TopologyByExample.isWinningPoint_of_finite`.
* `TopologyByExample.EdgeGraph.isWinningPoint_v`, `TopologyByExample.EdgeGraph.isWinningPoint`,
  `TopologyByExample.EdgeGraph.frechetUrysohnSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

/-- The first player has a winning strategy at `x`: neighbourhoods of `x` can be assigned to the
finite sequences of points in such a way that a sequence converges to `x` if each of its terms lies
in the neighbourhood assigned to the terms before it. -/
def IsWinningPoint {X : Type*} [TopologicalSpace X] (x : X) : Prop :=
  ∃ σ : List X → Set X, (∀ l, σ l ∈ 𝓝 x) ∧
    ∀ s : ℕ → X, (∀ n, s n ∈ σ ((List.range n).map s)) → Tendsto s atTop (𝓝 x)

section Basic

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- A winning strategy can be chosen to win also when the first player is shown additional
points. -/
theorem IsWinningPoint.exists_strategy (h : IsWinningPoint x) :
    ∃ τ : List X → Set X, (∀ l, τ l ∈ 𝓝 x) ∧ ∀ (s : ℕ → X) (L : ℕ → List X),
      (∀ n, ((List.range n).map s).Sublist (L n)) → (∀ n, s n ∈ τ (L n)) →
        Tendsto s atTop (𝓝 x) := by
  obtain ⟨σ, hσ, h⟩ := h
  refine ⟨fun l ↦ ⋂ l' ∈ {l' | l' ∈ l.sublists}, σ l', fun l ↦
    (biInter_mem (List.finite_toSet _)).2 fun l' _ ↦ hσ l', fun s L hL hs ↦ h s fun n ↦ ?_⟩
  exact mem_iInter₂.1 (hs n) _ (List.mem_sublists.2 (hL n))

/-- If the first player has a winning strategy at a point of the closure of a set, then some
sequence in the set converges to the point. -/
theorem IsWinningPoint.mem_seqClosure (h : IsWinningPoint x) {A : Set X} (hx : x ∈ closure A) :
    x ∈ seqClosure A := by
  obtain ⟨σ, hσ, h⟩ := h
  choose p hp hpA using fun l ↦ mem_closure_iff_nhds.1 hx (σ l) (hσ l)
  let L : ℕ → List X := fun n ↦ Nat.rec [] (fun _ l ↦ l ++ [p l]) n
  have hL (n : ℕ) : (List.range n).map (fun n ↦ p (L n)) = L n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [List.range_succ, List.map_append, ih]; rfl
  exact ⟨fun n ↦ p (L n), fun n ↦ hpA _, h _ fun n ↦ (hL n).symm ▸ hp (L n)⟩

/-- A space in which the first player has a winning strategy at every point is
Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_of_win (h : ∀ x : X, IsWinningPoint x) : FrechetUrysohnSpace X :=
  ⟨fun _ x hx ↦ (h x).mem_seqClosure hx⟩

/-- The first player wins at a point with a countable neighbourhood base. -/
theorem isWinningPoint_of_isCountablyGenerated (h : (𝓝 x).IsCountablyGenerated) :
    IsWinningPoint x := by
  obtain ⟨B, hB⟩ := (𝓝 x).exists_antitone_basis
  refine ⟨fun l ↦ B l.length, fun l ↦ hB.toHasBasis.mem_of_mem trivial, fun s hs ↦ ?_⟩
  exact hB.tendsto fun n ↦ by simpa using hs n

/-- The first player wins at a point with a neighbourhood that is contained in every other
neighbourhood up to a finite set. -/
theorem isWinningPoint_of_finite [T1Space X] {N : Set X} (hN : N ∈ 𝓝 x)
    (h : ∀ U ∈ 𝓝 x, (N \ U).Finite) : IsWinningPoint x := by
  refine ⟨fun l ↦ N \ {y | y ∈ l ∧ y ≠ x}, fun l ↦ ?_, fun s hs ↦ ?_⟩
  · have hf : {y | y ∈ l ∧ y ≠ x}.Finite := (List.finite_toSet l).subset fun y hy ↦ hy.1
    exact inter_mem hN (hf.isClosed.isOpen_compl.mem_nhds fun hx ↦ hx.2 rfl)
  · intro U hU
    rw [mem_map, ← Nat.cofinite_eq_atTop, mem_cofinite]
    refine Finite.of_finite_image ((h U hU).subset ?_) (f := s) ?_
    · rintro _ ⟨n, hn, rfl⟩
      exact ⟨(hs n).1, hn⟩
    · have key {m n : ℕ} (hm : s m ∉ U) (hmn : m < n) : s m ≠ s n := fun he ↦
        (hs n).2 ⟨List.mem_map.2 ⟨m, List.mem_range.2 hmn, he⟩,
          fun hx ↦ hm (he.trans hx ▸ mem_of_mem_nhds hU)⟩
      intro m hm n hn he
      rcases lt_trichotomy m n with hlt | heq | hlt
      exacts [(key hm hlt he).elim, heq, (key hn hlt he.symm).elim]

/-- The first player wins at a point with a countable neighbourhood base, and at a point with a
neighbourhood that is contained in every other one up to a finite set. -/
theorem isWinningPoint_of_cases [T1Space X] (h : (𝓝 x).IsCountablyGenerated ∨
    ∃ N ∈ 𝓝 x, ∀ U ∈ 𝓝 x, (N \ U).Finite) : IsWinningPoint x :=
  h.elim isWinningPoint_of_isCountablyGenerated fun ⟨_, hN, h⟩ ↦ isWinningPoint_of_finite hN h

end Basic

section Transfer

variable {Z Y : Type*} [TopologicalSpace Z] [TopologicalSpace Y]

/-- Neighbourhoods of a point of a closed quotient come from neighbourhoods of its fibre. -/
theorem nhds_eq_map_of_isClosedMap {q : Z → Y} (hq : IsClosedMap q) (hc : Continuous q)
    (hs : Function.Surjective q) (y : Y) : 𝓝 y = map q (𝓝ˢ (q ⁻¹' {y})) := by
  ext V
  rw [mem_map, mem_nhdsSet_iff_exists]
  constructor
  · intro hV
    obtain ⟨O, hOV, hO, hy⟩ := mem_nhds_iff.1 hV
    exact ⟨q ⁻¹' O, hO.preimage hc, fun z (hz : q z = y) ↦ (hz ▸ hy : q z ∈ O), preimage_mono hOV⟩
  · rintro ⟨O, hO, hf, hOV⟩
    refine mem_of_superset ((isClosedMap_iff_kernImage.1 hq hO).mem_nhds fun z hz ↦ hf hz) ?_
    intro w hw
    obtain ⟨z, rfl⟩ := hs w
    exact hOV (hw rfl)

/-- A property of filters that is preserved by binary suprema passes from the points of a finite
set to its neighbourhood filter. -/
theorem nhdsSet_induction {P : Filter Z → Prop} (h0 : P ⊥)
    (hsup : ∀ F F', P F → P F' → P (F ⊔ F')) {s : Set Z} (hs : s.Finite)
    (h : ∀ z ∈ s, P (𝓝 z)) : P (𝓝ˢ s) := by
  induction s, hs using Set.Finite.induction_on with
  | empty => rwa [nhdsSet_empty]
  | @insert a s _ _ ih =>
    rw [nhdsSet_insert]
    exact hsup _ _ (h a (mem_insert _ _)) (ih fun z hz ↦ h z (mem_insert_of_mem _ hz))

/-- A point of a closed quotient has a countable neighbourhood base if its fibre is finite and
consists of such points. -/
theorem isCountablyGenerated_nhds_of_isClosedMap {q : Z → Y} (hq : IsClosedMap q)
    (hc : Continuous q) (hs : Function.Surjective q) {y : Y} (hf : (q ⁻¹' {y}).Finite)
    (h : ∀ z, q z = y → (𝓝 z).IsCountablyGenerated) : (𝓝 y).IsCountablyGenerated := by
  have := nhdsSet_induction (P := fun F ↦ F.IsCountablyGenerated) inferInstance
    (fun _ _ _ _ ↦ inferInstance) hf h
  rw [nhds_eq_map_of_isClosedMap hq hc hs]
  infer_instance

/-- A point of a closed quotient has a neighbourhood almost contained in every other one if its
fibre is finite and consists of such points. -/
theorem exists_nhds_finite_of_isClosedMap {q : Z → Y} (hq : IsClosedMap q)
    (hc : Continuous q) (hs : Function.Surjective q) {y : Y} (hf : (q ⁻¹' {y}).Finite)
    (h : ∀ z, q z = y → ∃ N ∈ 𝓝 z, ∀ U ∈ 𝓝 z, (N \ U).Finite) :
    ∃ N ∈ 𝓝 y, ∀ U ∈ 𝓝 y, (N \ U).Finite := by
  obtain ⟨N, hN, hU⟩ := nhdsSet_induction (P := fun F ↦ ∃ N ∈ F, ∀ U ∈ F, (N \ U).Finite)
    ⟨∅, mem_bot, fun U _ ↦ by simp⟩ (by
      rintro F F' ⟨N, hN, h⟩ ⟨N', hN', h'⟩
      refine ⟨N ∪ N', mem_sup.2 ⟨mem_of_superset hN subset_union_left,
        mem_of_superset hN' subset_union_right⟩, fun U hU ↦ ?_⟩
      rw [union_sdiff_distrib]
      exact (h U (mem_sup.1 hU).1).union (h' U (mem_sup.1 hU).2)) hf h
  rw [nhds_eq_map_of_isClosedMap hq hc hs]
  refine ⟨q '' N, image_mem_map hN, fun U hV ↦ ((hU _ hV).image q).subset ?_⟩
  rintro _ ⟨⟨z, hz, rfl⟩, hzU⟩
  exact ⟨z, ⟨hz, hzU⟩, rfl⟩

end Transfer

namespace EdgeGraph

universe u

variable {X : Type u} [TopologicalSpace X] {S : Set X} {E G : Type*} [TopologicalSpace E]
  [TopologicalSpace G] (O : EdgeGraph S E G)

/-- Two ends of an edge, or a vertex counted twice. -/
private def ends : DenseGraph S → X × X
  | .v x => (x, x)
  | .edge i _ => (i.a.val, i.b.val)

include O

private theorem exists_ends {z : G} {U : Set X} {r : ℝ} (hz : z ∈ O.tube U r) :
    ∃ c d : X, (c = (ends (O.π z)).1 ∨ c = (ends (O.π z)).2) ∧
      (d = (ends (O.π z)).1 ∨ d = (ends (O.π z)).2) ∧ c ∈ U ∧ d ∈ U ∧
      ∀ (U' : Set X) (r' : ℝ), r' ≤ r → c ∈ U' → d ∈ U' → z ∈ O.tube U' r' := by
  rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
  · rw [O.π_v]
    have hx := O.v_mem_tube.1 hz
    exact ⟨x, x, Or.inl rfl, Or.inl rfl, hx, hx, fun U' r' _ h _ ↦ O.v_mem_tube.2 h⟩
  · rw [O.π_e]
    rcases O.e_mem_tube.1 hz with h | h | h
    · exact ⟨i.a.val, i.b.val, Or.inl rfl, Or.inr rfl, h.1, h.2,
        fun U' r' _ h1 h2 ↦ O.e_mem_tube.2 (Or.inl ⟨h1, h2⟩)⟩
    · exact ⟨i.a.val, i.a.val, Or.inl rfl, Or.inl rfl, h.1, h.1,
        fun U' r' hr h1 _ ↦ O.e_mem_tube.2 (Or.inr (Or.inl ⟨h1, by linarith [h.2]⟩))⟩
    · exact ⟨i.b.val, i.b.val, Or.inr rfl, Or.inr rfl, h.1, h.1,
        fun U' r' hr h1 _ ↦ O.e_mem_tube.2 (Or.inr (Or.inr ⟨h1, by linarith [h.2]⟩))⟩

omit O [TopologicalSpace X] in
private theorem sublist_flatMap {ι : Type*} {f : ι → List X} {c : ι → X} (h : ∀ i, c i ∈ f i)
    (l : List ι) : (l.map c).Sublist (l.flatMap f) := by
  induction l with
  | nil => exact List.Sublist.refl _
  | cons a l ih =>
    rw [List.map_cons, List.flatMap_cons]
    exact (List.singleton_sublist.2 (h a)).append ih

/-- A winning strategy at a point of the space of vertices gives one at the corresponding vertex
of the graph. -/
theorem isWinningPoint_v {x : X} (h : IsWinningPoint x) : IsWinningPoint (O.v x) := by
  obtain ⟨τ, hτ, h⟩ := h.exists_strategy
  let f (z : G) : List X := [(ends (O.π z)).1, (ends (O.π z)).2]
  refine ⟨fun l ↦ O.tube (interior (τ (l.flatMap f))) (l.length + 1), fun l ↦
    (O.isOpen_tube isOpen_interior (by positivity)).mem_nhds
      (O.v_mem_tube.2 (mem_interior_iff_mem_nhds.2 (hτ _))), fun z hz ↦ ?_⟩
  choose c d hc hd hcU hdU hU using fun n ↦ O.exists_ends (hz n)
  have key {c : ℕ → X} (hc : ∀ n, c n = (ends (O.π (z n))).1 ∨ c n = (ends (O.π (z n))).2)
      (hcU : ∀ n, c n ∈ interior (τ (((List.range n).map z).flatMap f))) :
      Tendsto c atTop (𝓝 x) := by
    refine h c _ (fun n ↦ ?_) fun n ↦ interior_subset (hcU n)
    rw [List.flatMap_map]
    exact sublist_flatMap (fun i ↦ by simpa [f] using hc i) _
  intro W hW
  obtain ⟨V, hV, hxV, r, _, hVW⟩ := O.exists_tube hW
  change ∀ᶠ n in atTop, z n ∈ W
  filter_upwards [(key hc hcU) (hV.mem_nhds hxV), (key hd hdU) (hV.mem_nhds hxV),
    eventually_ge_atTop ⌈r⌉₊] with n h1 h2 h3
  refine hVW (hU n V r ?_ h1 h2)
  have := (Nat.le_ceil r).trans (Nat.cast_le.2 h3)
  simp only [List.length_map, List.length_range]
  linarith

/-- If the first player wins at every point of the space of vertices and the edges are first
countable, then the first player wins at every point of the graph. -/
theorem isWinningPoint [FirstCountableTopology E] (h : ∀ x : X, IsWinningPoint x) (z : G) :
    IsWinningPoint z := by
  rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
  · exact O.isWinningPoint_v (h x)
  · refine isWinningPoint_of_isCountablyGenerated ?_
    rw [← (O.isOpenEmbedding_e i).map_nhds_eq]
    infer_instance

/-- The graph is Fréchet–Urysohn if the edges are first countable and the first player wins at
every point of the space of vertices. -/
theorem frechetUrysohnSpace [FirstCountableTopology E] (h : ∀ x : X, IsWinningPoint x) :
    FrechetUrysohnSpace G :=
  frechetUrysohnSpace_of_win (O.isWinningPoint h)

end EdgeGraph

end TopologyByExample
