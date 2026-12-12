/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Fintype.Pigeonhole
public import Mathlib.Order.SuccPred.Fin
public import Mathlib.Topology.UnitInterval

/-!
# An infinite family of pairwise nonembeddable finite graphs

Join consecutive integers along the horizontal axis by three arcs, adding a fourth
arc at both ends of the chain. Every vertex is the root of a triod. At every other
point the horizontal projection is locally injective. Thus embeddings preserve
vertices. By the intermediate value theorem they also preserve adjacency and cannot
decrease the number of parallel arcs between adjacent vertices. Both ends must then
be used and the length of the chain is determined.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Function TopologicalSpace Topology
open scoped unitInterval
noncomputable section

namespace TopologyByExample.OpenProblems.Op0646.Chain

private def width (n i : ℕ) : ℕ := if i = 0 ∨ i = n + 2 then 4 else 3

private theorem three_le (n i : ℕ) : 3 ≤ width n i := by
  unfold width
  split <;> decide

private def vertex (i : ℕ) : ℝ × ℝ := (i, 0)

private def arc (i k : ℕ) (t : I) : ℝ × ℝ :=
  (i + t.val, k * (t.val * (1 - t.val)))

private theorem arc_zero (i k : ℕ) : arc i k 0 = vertex i := by simp [arc, vertex]

private theorem arc_one (i k : ℕ) : arc i k 1 = vertex (i + 1) := by simp [arc, vertex]

private theorem continuous_arc (i k : ℕ) : Continuous (arc i k) :=
  (continuous_const.add continuous_subtypeVal).prodMk
    (continuous_const.mul (continuous_subtypeVal.mul (continuous_const.sub continuous_subtypeVal)))

private theorem arc_eq {i k l : ℕ} {t u : I} (ht : t ∈ Ioo (0 : I) 1)
    (h : arc i k t = arc i l u) : k = l := by
  have htu : t = u := Subtype.ext (add_left_cancel (congrArg Prod.fst h : (i : ℝ) + t.val =
    (i : ℝ) + u.val))
  subst u
  have hpos := mul_pos (unitInterval.coe_pos.mpr ht.1)
    (sub_pos.mpr (unitInterval.coe_lt_one.mpr ht.2))
  exact Nat.cast_injective (R := ℝ) (mul_right_cancel₀ hpos.ne' (congrArg Prod.snd h))

private def block (n i : ℕ) : Set (ℝ × ℝ) := ⋃ k : Fin (width n i), range (arc i k)

private theorem left_mem (n i : ℕ) : vertex i ∈ block n i :=
  mem_iUnion.mpr ⟨⟨0, by have := three_le n i; omega⟩, 0, arc_zero ..⟩

private theorem right_mem (n i : ℕ) : vertex (i + 1) ∈ block n i :=
  mem_iUnion.mpr ⟨⟨0, by have := three_le n i; omega⟩, 1, arc_one ..⟩

/-- The chain of length `n + 3` realized in the plane. -/
def graph (n : ℕ) : Set (ℝ × ℝ) := ⋃ i : Fin (n + 3), block n i

private theorem vertex_mem {n i : ℕ} (hi : i ≤ n + 3) : vertex i ∈ graph n := by
  rcases hi.eq_or_lt with rfl | h
  · exact mem_iUnion.mpr ⟨⟨n + 2, by omega⟩, right_mem n (n + 2)⟩
  · exact mem_iUnion.mpr ⟨⟨i, h⟩, left_mem n i⟩

private theorem arc_mem {n i k : ℕ} (hi : i < n + 3) (hk : k < width n i) (t : I) :
    arc i k t ∈ graph n :=
  mem_iUnion.mpr ⟨⟨i, hi⟩, mem_iUnion.mpr ⟨⟨k, hk⟩, t, rfl⟩⟩

private theorem mem_graph {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ graph n) :
    ∃ (i : Fin (n + 3)) (k : Fin (width n i)) (t : I), arc i k t = p := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp hp
  obtain ⟨k, hk⟩ := mem_iUnion.mp hi
  exact ⟨i, k, hk⟩

instance (n : ℕ) : CompactSpace (graph n) :=
  isCompact_iff_compactSpace.mp (isCompact_iUnion fun _ ↦
    isCompact_iUnion fun _ ↦ isCompact_range (continuous_arc ..))

instance (n : ℕ) : ConnectedSpace (graph n) := by
  refine isConnected_iff_connectedSpace.mp ⟨⟨vertex 0, vertex_mem (by omega)⟩, ?_⟩
  apply IsPreconnected.iUnion_of_chain
  · intro i
    exact isPreconnected_iUnion ⟨vertex i, mem_iInter.mpr fun _ ↦ ⟨0, arc_zero ..⟩⟩
      fun _ ↦ isPreconnected_range (continuous_arc ..)
  · intro i
    induction i using Fin.lastCases with
    | last =>
      rw [Fin.orderSucc_last]
      exact ⟨_, left_mem .., left_mem ..⟩
    | cast j =>
      rw [Fin.orderSucc_castSucc]
      exact ⟨_, right_mem .., left_mem ..⟩

instance (n : ℕ) : Nontrivial (graph n) := by
  refine ⟨⟨⟨vertex 0, vertex_mem (by omega)⟩, ⟨vertex 1, vertex_mem (by omega)⟩, fun h ↦ ?_⟩⟩
  have : vertex 0 = vertex 1 := congrArg Subtype.val h
  simp [vertex] at this

private theorem small_interval {U : Set I} (hU : U ∈ 𝓝 (0 : I)) :
    ∃ b : I, b ∈ Ioo (0 : I) 1 ∧ Icc 0 b ⊆ U := by
  obtain ⟨ε, hε, h⟩ := Metric.mem_nhds_iff.mp hU
  obtain ⟨b, hb, hb'⟩ := exists_between (lt_min hε zero_lt_one)
  obtain ⟨hbε, hb1⟩ := lt_min_iff.mp hb'
  refine ⟨⟨b, hb.le, hb1.le⟩, ⟨hb, hb1⟩, fun t ht ↦ h ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, (show ((0 : I) : ℝ) = 0 from rfl),
    sub_zero, abs_of_nonneg t.prop.1]
  exact lt_of_le_of_lt ht.2 hbε

/-- A triod in the plane cannot have locally one-to-one horizontal projection at its root. -/
private theorem triod {G U : Set (ℝ × ℝ)} {p : ℝ × ℝ} (hU : IsOpen U) (hp : p ∈ U)
    (q : Fin 3 → I → ℝ × ℝ) (hc : ∀ k, Continuous (q k)) (hg : ∀ k t, q k t ∈ G)
    (hz : ∀ k, q k 0 = p) (hn : ∀ k, ∀ t ∈ Ioo (0 : I) 1, q k t ≠ p)
    (hd : ∀ k l, ∀ t ∈ Ioo (0 : I) 1, ∀ u ∈ Ioo (0 : I) 1, q k t = q l u → k = l) :
    ¬ InjOn Prod.fst (G ∩ U) := by
  intro h
  choose b hb hu using fun k ↦ small_interval ((hc k).continuousAt.preimage_mem_nhds
    (hU.mem_nhds (show q k 0 ∈ U by rwa [hz])))
  let a (k : Fin 3) := (q k (b k)).1
  have hne (k) : a k ≠ p.1 := by
    apply mt (h (x₁ := q k (b k)) (x₂ := p)
      ⟨hg .., hu k (right_mem_Icc.mpr (hb k).1.le)⟩ ⟨hz k ▸ hg k 0, hp⟩)
    exact hn k _ (hb k)
  have cross (k : Fin 3) {r : ℝ} (hr : r ≠ p.1)
      (hbetween : p.1 ≤ r ∧ r ≤ a k ∨ a k ≤ r ∧ r ≤ p.1) :
      ∃ t ∈ Ioo (0 : I) 1, q k t ∈ U ∧ (q k t).1 = r := by
    have hc' : Continuous (Prod.fst ∘ q k) := continuous_fst.comp (hc k)
    have he : r ∈ (Prod.fst ∘ q k) '' Icc 0 (b k) := by
      rcases hbetween with h1 | h2
      · apply intermediate_value_Icc (hb k).1.le hc'.continuousOn
        simpa only [mem_Icc, comp_apply, hz, a] using h1
      · apply intermediate_value_Icc' (hb k).1.le hc'.continuousOn
        simpa only [mem_Icc, comp_apply, hz, a] using h2
    obtain ⟨t, ht, he⟩ := he
    refine ⟨t, ⟨lt_of_le_of_ne ht.1 fun h0 ↦ hr ?_, ht.2.trans_lt (hb k).2⟩, hu k ht, he⟩
    rw [← he, ← h0, comp_apply, hz]
  obtain ⟨k, l, hkl, he⟩ := Fintype.exists_ne_map_eq_of_card_lt
    (fun i ↦ decide (a i < p.1)) (by simp)
  have hex : ∃ r : ℝ, r ≠ p.1 ∧
      (p.1 ≤ r ∧ r ≤ a k ∨ a k ≤ r ∧ r ≤ p.1) ∧
      (p.1 ≤ r ∧ r ≤ a l ∨ a l ≤ r ∧ r ≤ p.1) := by
    have he' : a k < p.1 ↔ a l < p.1 := by simpa using he
    rcases (hne k).lt_or_gt with hlt | hgt
    · have hm := max_lt hlt (he'.mp hlt)
      exact ⟨_, hm.ne, .inr ⟨le_max_left .., hm.le⟩, .inr ⟨le_max_right .., hm.le⟩⟩
    · have hm := lt_min hgt ((hne l).lt_or_gt.resolve_left (mt he'.mpr hgt.not_gt))
      exact ⟨_, hm.ne', .inl ⟨hm.le, min_le_left ..⟩, .inl ⟨hm.le, min_le_right ..⟩⟩
  obtain ⟨r, hr, hk, hl⟩ := hex
  obtain ⟨t, ht, htU, hte⟩ := cross k hr hk
  obtain ⟨u, hu', huU, hue⟩ := cross l hr hl
  exact hkl (hd k l t ht u hu' (h ⟨hg .., htU⟩ ⟨hg .., huU⟩ (hte.trans hue.symm)))

private theorem same_index {i j : ℕ} {t : ℝ} {u : I} (ht : t ∈ Ioo (0 : ℝ) 1)
    (h : (i : ℝ) + t = j + u.val) : i = j := by
  have hi : i < j + 1 := by
    rw [← Nat.cast_lt (α := ℝ), Nat.cast_add_one]
    linarith [ht.1, u.prop.2]
  have hj : j < i + 1 := by
    rw [← Nat.cast_lt (α := ℝ), Nat.cast_add_one]
    linarith [ht.2, u.prop.1]
  omega

private theorem local_projection {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ graph n)
    (hn : ¬ ∃ i ≤ n + 3, p = vertex i) :
    ∃ U : Set (ℝ × ℝ), IsOpen U ∧ p ∈ U ∧ InjOn Prod.fst (graph n ∩ U) := by
  classical
  obtain ⟨i, k, t, ht⟩ := mem_graph hp
  have hit : t ∈ Ioo (0 : I) 1 := by
    refine ⟨lt_of_le_of_ne (show 0 ≤ t from t.prop.1) fun h ↦ ?_,
      lt_of_le_of_ne (show t ≤ 1 from t.prop.2) fun h ↦ ?_⟩
    · exact hn ⟨i, i.isLt.le, by rw [← ht, ← h, arc_zero]⟩
    · exact hn ⟨i + 1, i.isLt, by rw [← ht, h, arc_one]⟩
  let W (j l : ℕ) := if p ∈ range (arc j l) then univ else (range (arc j l))ᶜ
  let U := ⋂ j : Fin (n + 3), ⋂ l : Fin (width n j), W j l
  have hW (j l : ℕ) : IsOpen (W j l) := by
    unfold W
    split
    · exact isOpen_univ
    · exact (isCompact_range (continuous_arc ..)).isClosed.isOpen_compl
  have hsub : graph n ∩ U ⊆ range (arc i k) := by
    intro q hq
    obtain ⟨j, l, v, hv⟩ := mem_graph hq.1
    have hp' : p ∈ range (arc j l) := by
      by_contra h
      have hw := mem_iInter.mp (mem_iInter.mp hq.2 j) l
      rw [show W j l = (range (arc j l))ᶜ from ite_eq_right h] at hw
      exact hw ⟨v, hv⟩
    obtain ⟨u, hu⟩ := hp'
    have he := ht.trans hu.symm
    have hij : i = j := Fin.ext (same_index ⟨unitInterval.coe_pos.mpr hit.1,
      unitInterval.coe_lt_one.mpr hit.2⟩ (congrArg Prod.fst he))
    subst j
    have hkl : k = l := Fin.ext (arc_eq hit he)
    subst l
    exact ⟨v, hv⟩
  refine ⟨U, isOpen_iInter_of_finite fun _ ↦ isOpen_iInter_of_finite fun _ ↦ hW ..,
    mem_iInter.mpr fun j ↦ mem_iInter.mpr fun l ↦ ?_, InjOn.mono hsub ?_⟩
  · unfold W
    split
    · exact mem_univ _
    · assumption
  · rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩ he
    exact congrArg (arc i k) (Subtype.ext (add_left_cancel
      (show (i.val : ℝ) + u.val = i.val + v.val from he)))

variable {n m : ℕ} {f : ℝ × ℝ → ℝ × ℝ}

private theorem vertex_of_triod (hf : ContinuousOn f (graph n)) (ht : MapsTo f (graph n) (graph m))
    (hi : InjOn f (graph n)) {z : ℝ × ℝ}
    (p : Fin 3 → I → ℝ × ℝ) (hc : ∀ k, Continuous (p k)) (hg : ∀ k t, p k t ∈ graph n)
    (hz : ∀ k, p k 0 = z) (hn : ∀ k, ∀ t ∈ Ioo (0 : I) 1, p k t ≠ z)
    (hd : ∀ k l, ∀ t ∈ Ioo (0 : I) 1, ∀ u ∈ Ioo (0 : I) 1, p k t = p l u → k = l) :
    ∃ j ≤ m + 3, f z = vertex j := by
  have hzg : z ∈ graph n := hz 0 ▸ hg 0 0
  by_contra h
  obtain ⟨U, hU, hu, hπ⟩ := local_projection (ht hzg) h
  refine triod hU hu (fun k ↦ f ∘ p k) (fun k ↦ hf.comp_continuous (hc k) (hg k))
    (fun k t ↦ ht (hg k t)) (fun k ↦ congrArg f (hz k))
    (fun k t ht' he ↦ hn k t ht' (hi (hg ..) hzg he))
    (fun k l t h1 u h2 he ↦ hd k l t h1 u h2 (hi (hg ..) (hg ..) he)) hπ

private theorem vertex_image (hf : ContinuousOn f (graph n)) (ht : MapsTo f (graph n) (graph m))
    (hi : InjOn f (graph n)) (i : ℕ) (hle : i ≤ n + 3) :
    ∃ j ≤ m + 3, f (vertex i) = vertex j := by
  rcases hle.lt_or_eq with h | rfl
  · refine vertex_of_triod hf ht hi (fun k ↦ arc i k) (fun _ ↦ continuous_arc ..)
      (fun k t ↦ arc_mem h (k.isLt.trans_le (three_le ..)) t) (fun _ ↦ arc_zero ..)
      (fun k t ht' h0 ↦ ?_) (fun k l t h1 u _ he ↦ Fin.ext (arc_eq h1 he))
    have he : (i : ℝ) + t.val = i := congrArg Prod.fst h0
    linarith [unitInterval.coe_pos.mpr ht'.1]
  · have hσ (t : I) (h : t ∈ Ioo (0 : I) 1) : σ t ∈ Ioo (0 : I) 1 := by
      exact ⟨unitInterval.coe_pos.mp (sub_pos.mpr (unitInterval.coe_lt_one.mpr h.2)),
        unitInterval.coe_lt_one.mp (sub_lt_self _ (unitInterval.coe_pos.mpr h.1))⟩
    refine vertex_of_triod hf ht hi (fun k ↦ arc (n + 2) k ∘ σ)
      (fun _ ↦ (continuous_arc ..).comp unitInterval.continuous_symm)
      (fun k t ↦ arc_mem (by omega) (k.isLt.trans_le (three_le ..)) _)
      (fun k ↦ by rw [comp_apply, unitInterval.symm_zero, arc_one]) (fun k t ht' h0 ↦ ?_)
      (fun k l t h1 u _ he ↦ Fin.ext (arc_eq (hσ t h1) he))
    have he : ((n + 2 : ℕ) : ℝ) + (σ t).val = ((n + 3 : ℕ) : ℝ) := congrArg Prod.fst h0
    rw [Nat.cast_add_one (n + 2)] at he
    linarith [unitInterval.coe_lt_one.mpr (hσ t ht').2]

/-- Every first coordinate strictly between the image endpoints must accommodate
one distinct crossing per parallel arc. -/
private theorem crossing (hf : ContinuousOn f (graph n)) (ht : MapsTo f (graph n) (graph m))
    (hi : InjOn f (graph n)) {i : ℕ} (h : i < n + 3) {r : ℝ}
    (hr : (f (vertex i)).1 < r ∧ r < (f (vertex (i + 1))).1 ∨
      (f (vertex (i + 1))).1 < r ∧ r < (f (vertex i)).1) :
    ∃ g : Fin (width n i) → ℝ × ℝ, (∀ k, g k ∈ graph m ∧ (g k).1 = r) ∧ Injective g := by
  have hit (k : Fin (width n i)) :
      ∃ t ∈ Ioo (0 : I) 1, (f (arc i k t)).1 = r := by
    have hc : Continuous (Prod.fst ∘ f ∘ arc i k) :=
      continuous_fst.comp (hf.comp_continuous (continuous_arc ..) (arc_mem h k.isLt))
    have he : r ∈ range (Prod.fst ∘ f ∘ arc i k) := by
      rcases hr with h₁ | h₂
      · apply intermediate_value_univ 0 1 hc
        simp only [comp_apply, arc_zero, arc_one, mem_Icc]
        exact ⟨h₁.1.le, h₁.2.le⟩
      · apply intermediate_value_univ 1 0 hc
        simp only [comp_apply, arc_zero, arc_one, mem_Icc]
        exact ⟨h₂.1.le, h₂.2.le⟩
    obtain ⟨t, ht⟩ := he
    refine ⟨t, ⟨lt_of_le_of_ne (show 0 ≤ t from t.prop.1) fun h0 ↦ ?_,
      lt_of_le_of_ne (show t ≤ 1 from t.prop.2) fun h1 ↦ ?_⟩, ht⟩
    · rw [← h0, comp_apply, comp_apply, arc_zero] at ht
      rcases hr with h | h
      · exact h.1.ne ht
      · exact h.2.ne' ht
    · rw [h1, comp_apply, comp_apply, arc_one] at ht
      rcases hr with h | h
      · exact h.2.ne' ht
      · exact h.1.ne ht
  choose t ht' he using hit
  refine ⟨fun k ↦ f (arc i k (t k)), fun k ↦ ⟨ht (arc_mem h k.isLt _), he k⟩, ?_⟩
  intro k l hkl
  exact Fin.ext (arc_eq (ht' k) (hi (arc_mem h k.isLt _) (arc_mem h l.isLt _) hkl))

private theorem integer_fiber {p : ℝ × ℝ} (hp : p ∈ graph m) {j : ℕ} (he : p.1 = j) :
    p = vertex j := by
  obtain ⟨i, k, t, rfl⟩ := mem_graph hp
  change (i.val : ℝ) + t.val = j at he
  have hlo : i.val ≤ j := by
    rw [← Nat.cast_le (α := ℝ)]
    linarith [t.prop.1]
  have hhi : j ≤ i.val + 1 := by
    rw [← Nat.cast_le (α := ℝ), Nat.cast_add_one]
    linarith [t.prop.2]
  refine Prod.ext he ?_
  rcases (show j = i.val ∨ j = i.val + 1 by omega) with rfl | rfl
  · have hz : t.val = 0 := by linarith
    simp [arc, vertex, hz]
  · rw [Nat.cast_add_one] at he
    have ho : t.val = 1 := by linarith
    simp [arc, vertex, ho]

private theorem half_fiber {p : ℝ × ℝ} (hp : p ∈ graph m) {j : ℕ}
    (he : p.1 = (j : ℝ) + 1 / 2) :
    ∃ k : Fin (width m j), p.2 = (k.val : ℝ) * (1 / 2 * (1 - 1 / 2)) := by
  obtain ⟨⟨i, hi⟩, k, t, rfl⟩ := mem_graph hp
  change (i : ℝ) + t.val = (j : ℝ) + 1 / 2 at he
  obtain rfl : j = i := same_index (by norm_num : (1 / 2 : ℝ) ∈ Ioo 0 1) he.symm
  have hh : t.val = 1 / 2 := add_left_cancel he
  exact ⟨k, by simp only [arc, hh]⟩

private theorem consecutive (hf : ContinuousOn f (graph n)) (ht : MapsTo f (graph n) (graph m))
    (hi : InjOn f (graph n)) {i : ℕ} (h : i < n + 3) {a b : ℕ}
    (ha : f (vertex i) = vertex a) (hb : f (vertex (i + 1)) = vertex b) :
    (a + 1 = b ∨ b + 1 = a) ∧ width n i ≤ width m (min a b) := by
  have hne : a ≠ b := by
    intro he
    have eq := hi (vertex_mem h.le) (vertex_mem h) (ha.trans ((congrArg vertex he).trans hb.symm))
    have : (i : ℝ) = ((i + 1 : ℕ) : ℝ) := congrArg Prod.fst eq
    rw [Nat.cast_add_one] at this
    linarith
  have hadj : a + 1 = b ∨ b + 1 = a := by
    by_contra hd
    let j := min a b + 1
    have hmid : a < j ∧ j < b ∨ b < j ∧ j < a := by unfold j; omega
    obtain ⟨g, hg, hginj⟩ := crossing hf ht hi h (r := j) (by
      rw [ha, hb]
      simpa only [vertex, Nat.cast_lt] using hmid)
    have hconst (k) := integer_fiber (hg k).1 (hg k).2
    have h3 := three_le n i
    have he : (⟨0, by omega⟩ : Fin (width n i)) = ⟨1, by omega⟩ :=
      hginj ((hconst _).trans (hconst _).symm)
    simp at he
  refine ⟨hadj, ?_⟩
  obtain ⟨g, hg, hginj⟩ := crossing hf ht hi h (r := ((min a b : ℕ) : ℝ) + 1 / 2) (by
    rw [ha, hb]
    simp only [vertex]
    rcases hadj with rfl | rfl
    · rw [min_eq_left (Nat.le_succ _), Nat.cast_add_one]
      left
      constructor <;> linarith
    · rw [min_eq_right (Nat.le_succ _), Nat.cast_add_one]
      right
      constructor <;> linarith)
  choose k hk using fun l ↦ half_fiber (hg l).1 (hg l).2
  have hki : Injective k := by
    intro x y he
    apply hginj
    exact Prod.ext ((hg x).2.trans (hg y).2.symm) (by rw [hk x, hk y, he])
  simpa using Fintype.card_le_of_injective k hki

private theorem equal_length (c : ℕ → ℕ) (hb : ∀ i ≤ n + 3, c i ≤ m + 3)
    (hi : InjOn c (Iic (n + 3)))
    (ha : ∀ i < n + 3, (c i + 1 = c (i + 1) ∨ c (i + 1) + 1 = c i) ∧
      width n i ≤ width m (min (c i) (c (i + 1)))) : n = m := by
  have hnm : n ≤ m := by
    let d : Fin (n + 4) → Fin (m + 4) := fun i ↦ ⟨c i, Nat.lt_succ_of_le (hb i
      (Nat.le_of_lt_succ i.isLt))⟩
    have hd : Injective d := fun i j h ↦ Fin.ext (hi (Nat.le_of_lt_succ i.isLt)
      (Nat.le_of_lt_succ j.isLt) (congrArg Fin.val h))
    have h := Fintype.card_le_of_injective d hd
    simp only [Fintype.card_fin] at h
    omega
  have end_hit (i : ℕ) (he : i = 0 ∨ i = n + 2) :
      ∃ j, (j = i ∨ j = i + 1) ∧ (c j = 0 ∨ c j = m + 3) := by
    obtain ⟨hadj, hw⟩ := ha i (by omega)
    have h : min (c i) (c (i + 1)) = 0 ∨ min (c i) (c (i + 1)) = m + 2 := by
      by_contra hn
      simp only [width, ite_eq_left he, ite_eq_right hn] at hw
      omega
    by_cases h₁ : c i = 0 ∨ c i = m + 3
    · exact ⟨i, .inl rfl, h₁⟩
    · exact ⟨i + 1, .inr rfl, by omega⟩
  have span (i j : ℕ) (h : i ≤ j) (hj : j ≤ n + 3) :
      c i + i ≤ c j + j ∧ c j + i ≤ c i + j := by
    induction j, h using Nat.le_induction with
    | base => exact ⟨le_rfl, le_rfl⟩
    | succ j h ih =>
      have := ih (by omega)
      have := (ha j (by omega)).1
      omega
  obtain ⟨a, ha', ha₀⟩ := end_hit 0 (.inl rfl)
  obtain ⟨b, hb', hb₀⟩ := end_hit (n + 2) (.inr rfl)
  have hne : c a ≠ c b := fun h ↦ (show a ≠ b by omega)
    (hi (show a ≤ n + 3 by omega) (show b ≤ n + 3 by omega) h)
  have := span a b (by omega) (by omega)
  omega

private theorem equal_of_mapsTo (hf : ContinuousOn f (graph n)) (ht : MapsTo f (graph n) (graph m))
    (hi : InjOn f (graph n)) : n = m := by
  choose! c hb hc using vertex_image hf ht hi
  refine equal_length c hb ?_ fun i h ↦ consecutive hf ht hi h (hc i h.le) (hc _ h)
  intro i (h : i ≤ n + 3) j (h' : j ≤ n + 3) he
  have eq := hi (vertex_mem h) (vertex_mem h')
    ((hc i h).trans ((congrArg vertex he).trans (hc j h').symm))
  exact Nat.cast_injective (R := ℝ) (congrArg Prod.fst eq)

/-- These connected compacta form an antichain under topological embedding. -/
theorem antichain (n m : ℕ) (g : graph n → graph m) (hc : Continuous g) (hi : Injective g) :
    n = m := by
  let f : ℝ × ℝ → ℝ × ℝ := extend Subtype.val (Subtype.val ∘ g) id
  have he (x : graph n) : f x = (g x).val :=
    Subtype.val_injective.extend_apply (Subtype.val ∘ g) id x
  apply equal_of_mapsTo (f := f)
  · rw [continuousOn_iff_continuous_domRestrict,
      show (graph n).domRestrict f = Subtype.val ∘ g from funext he]
    exact continuous_subtypeVal.comp hc
  · exact fun x hx ↦ (he ⟨x, hx⟩).symm ▸ (g ⟨x, hx⟩).property
  · intro x hx y hy h
    have he' := (he ⟨x, hx⟩).symm.trans (h.trans (he ⟨y, hy⟩))
    exact congrArg Subtype.val (hi (Subtype.ext he'))

end TopologyByExample.OpenProblems.Op0646.Chain
