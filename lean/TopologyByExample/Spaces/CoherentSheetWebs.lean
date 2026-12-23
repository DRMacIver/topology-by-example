/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.MetricGraphManyEdges
public import TopologyByExample.Spaces.CoherentSheet
public import TopologyByExample.Spaces.RationalGrid
public import TopologyByExample.Spaces.SineContinuumNetwork
public import TopologyByExample.Theorems.LocalPathlessCompactness
import TopologyByExample.Theorems.LeafBundle005
import Mathlib.Analysis.Convex.PathConnected

/-!
# Webs of edges over a coherent sheet

The space `TopologyByExample.CoherentSheet` consists of an uncountable set of isolated points, the
countable ordinals and an apex. In the web every ordered pair of different isolated points is joined
by a copy of a connected metric space, and the least ordinal is joined to one isolated point. The
other ordinals and the apex are limits of sequences of isolated points, so the web is locally
connected if its edges are.

The apex has no countable neighbourhood base, but a set of pairs of isolated points that accumulates
at the apex contains a sequence of pairs whose terms converge to the apex. So the web is
Fréchet–Urysohn. All edges between isolated points close to the apex lie in a given neighbourhood of
the apex, so the web is not semiregular.

## Main definitions

* `TopologyByExample.CoherentSheet.Web`: the web with given edges.
* `TopologyByExample.CoherentSheet.IntervalWeb`, `TopologyByExample.CoherentSheet.GridWeb`,
  `TopologyByExample.CoherentSheet.NetWeb`: the webs with intervals, rational grids and nets as
  edges.

## Main statements

* `TopologyByExample.CoherentSheet.exists_pairs`: pairs of isolated points close to the apex.
* `TopologyByExample.CoherentSheet.Web.exists_tendsto`,
  `TopologyByExample.CoherentSheet.Web.not_semiregularSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.CoherentSheet

open MetricGraph

/-! ### Pairs of points close to the apex -/

/-- A sequence of countable ordinals has a strict upper bound. -/
private theorem exists_upper (f : ℕ → OmegaOne) : ∃ b, ∀ n, f n < b := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  obtain ⟨c, hc⟩ := exists_gt b
  exact ⟨c, fun n ↦ (hb (mem_range_self n)).trans_lt hc⟩

/-- A countable family of countable ordinals has a strict upper bound. -/
private theorem exists_upper_of_countable {ι : Type*} {D : Set ι} (hD : D.Countable)
    (f : ι → OmegaOne) : ∃ b, ∀ i ∈ D, f i < b := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hD.image f)
  obtain ⟨c, hc⟩ := exists_gt b
  exact ⟨c, fun i hi ↦ (hb (mem_image_of_mem f hi)).trans_lt hc⟩

/-- If a set of pairs contains pairs above every countable ordinal, then some set `below c` contains
infinitely many of them, with different terms. -/
private theorem exists_of_unbounded {T : Set (Point × Point)}
    (h : ∀ b, ∃ x ∈ T, b ≤ x.1.1 ∧ b ≤ x.2.1) :
    ∃ c, ∀ F : Set Point, F.Finite → ∃ x ∈ T, x.1 ∈ below c \ F ∧ x.2 ∈ below c \ F := by
  -- Uncountably many pairs have the same second coordinates.
  obtain ⟨m, k, hmk⟩ : ∃ m k : ℕ, ∀ b, ∃ x ∈ T, (b ≤ x.1.1 ∧ b ≤ x.2.1) ∧ x.1.2 = m ∧
      x.2.2 = k := by
    by_contra! h'
    choose f hf using h'
    obtain ⟨b, hb⟩ := exists_upper_of_countable (countable_univ (α := ℕ × ℕ)) fun q ↦ f q.1 q.2
    obtain ⟨x, hx, h1, h2⟩ := h b
    have hlt := (hb (x.1.2, x.2.2) trivial).le
    exact hf _ _ x hx ⟨hlt.trans h1, hlt.trans h2⟩ rfl rfl
  choose g hgT hg hgm hgk using hmk
  -- Choose a sequence of pairs with increasing first coordinates.
  let next (x : Point × Point) : Point × Point := g (Order.succ (max x.1.1 x.2.1))
  let u (n : ℕ) : Point × Point := next^[n] (g ⊥)
  have hu (n : ℕ) : ∃ b, u n = g b := by
    cases n with
    | zero => exact ⟨_, rfl⟩
    | succ n => exact ⟨_, Function.iterate_succ_apply' next n _⟩
  have hstep (n : ℕ) : max (u n).1.1 (u n).2.1 < min (u (n + 1)).1.1 (u (n + 1)).2.1 := by
    have h1 : u (n + 1) = g (Order.succ (max (u n).1.1 (u n).2.1)) :=
      Function.iterate_succ_apply' next n _
    rw [h1]
    exact (Order.lt_succ _).trans_le (le_min (hg _).1 (hg _).2)
  have h1 : StrictMono fun n ↦ (u n).1.1 := strictMono_nat_of_lt_succ fun n ↦
    ((le_max_left _ _).trans_lt (hstep n)).trans_le (min_le_left _ _)
  have h2 : StrictMono fun n ↦ (u n).2.1 := strictMono_nat_of_lt_succ fun n ↦
    ((le_max_right _ _).trans_lt (hstep n)).trans_le (min_le_right _ _)
  obtain ⟨c, hc⟩ := exists_upper fun n ↦ max (u n).1.1 (u n).2.1
  refine ⟨c, fun F hF ↦ ?_⟩
  have hb1 : ((fun n ↦ (u n).1.1) ⁻¹' {ξ | ξ < c ∧ OmegaOne.coherentSeq c ξ ≤ m}).Finite :=
    (OmegaOne.finite_coherentSeq_le c m).preimage h1.injective.injOn
  have hb2 : ((fun n ↦ (u n).2.1) ⁻¹' {ξ | ξ < c ∧ OmegaOne.coherentSeq c ξ ≤ k}).Finite :=
    (OmegaOne.finite_coherentSeq_le c k).preimage h2.injective.injOn
  have hF1 : ((fun n ↦ (u n).1) ⁻¹' F).Finite :=
    hF.preimage (Function.Injective.of_comp (f := Prod.fst) h1.injective).injOn
  have hF2 : ((fun n ↦ (u n).2) ⁻¹' F).Finite :=
    hF.preimage (Function.Injective.of_comp (f := Prod.fst) h2.injective).injOn
  obtain ⟨n, hn⟩ := ((hb1.union hb2).union (hF1.union hF2)).infinite_compl.nonempty
  obtain ⟨b, hb⟩ := hu n
  have hlt := hc n
  simp only [mem_compl_iff, mem_union, mem_preimage, mem_ofPred_eq, not_or, not_and, not_le] at hn
  have h3 : (u n).1.1 < c := (le_max_left _ _).trans_lt hlt
  have h4 : (u n).2.1 < c := (le_max_right _ _).trans_lt hlt
  refine ⟨u n, hb ▸ hgT b, ⟨⟨h3, ?_⟩, hn.2.1⟩, ⟨h4, ?_⟩, hn.2.2⟩
  · exact (hb ▸ hgm b : (u n).1.2 = m) ▸ hn.1.1 h3
  · exact (hb ▸ hgk b : (u n).2.2 = k) ▸ hn.1.2 h4

/-- Let `T` be a set of pairs of points of the sheet. If every set that contains almost all points
of each `below c` contains both terms of a pair in `T`, then there is one set `below c` such that
outside every finite set it contains both terms of a pair in `T`. -/
theorem exists_pairs {T : Set (Point × Point)}
    (hT : ∀ Z : Set Point, (∀ c, (Z ∩ below c).Finite) → ∃ x ∈ T, x.1 ∉ Z ∧ x.2 ∉ Z) :
    ∃ c, ∀ F : Set Point, F.Finite → ∃ x ∈ T, x.1 ∈ below c \ F ∧ x.2 ∈ below c \ F := by
  by_contra! h
  choose F hF hTF using h
  obtain ⟨b, hb⟩ : ∃ b, ∀ x ∈ T, b ≤ x.1.1 → x.2.1 < b := by
    by_contra! h
    obtain ⟨c, hc⟩ := exists_of_unbounded h
    obtain ⟨x, hx, h1, h2⟩ := hc _ (hF c)
    exact hTF c x hx h1 h2
  -- A slice of `T` that is infinite in some `below c` for infinitely many points of `below d`.
  have slice (σ : Point → Set Point) (hσ : ∀ c, ∀ y ∈ below c \ F c, ∀ x ∈ σ y, x ∉ below c \ F c)
      (d : OmegaOne) : ({y | ∃ c, (σ y ∩ below c).Infinite} ∩ below d).Finite := by
    by_contra hinf
    choose! g hg using fun y (hy : ∃ c, (σ y ∩ below c).Infinite) ↦ hy
    obtain ⟨c, hc⟩ := exists_upper_of_countable (countable_below d) g
    have hlt : max c d < Order.succ (max c d) := Order.lt_succ _
    set e := max c d
    obtain ⟨y, ⟨⟨hy, hyd⟩, hy'⟩, hyF⟩ := ((show Set.Infinite _ from hinf).sdiff
      (below_mono (le_max_right c d))).sdiff (hF e) |>.nonempty
    have hye : y ∈ below e := by_contra fun h ↦ hy' ⟨hyd, h⟩
    obtain ⟨x, ⟨⟨hx, hxc⟩, hx'⟩, hxF⟩ := ((hg y hy).sdiff
      (below_mono ((hc y hyd.1).le.trans (le_max_left c d)))).sdiff (hF e) |>.nonempty
    exact hσ e y ⟨hye, hyF⟩ x hx ⟨by_contra fun h ↦ hx' ⟨hxc, h⟩, hxF⟩
  let σ (y : Point) : Set Point := {x | (y, x) ∈ T}
  let τ (y : Point) : Set Point := {x | (x, y) ∈ T}
  have hσ := slice σ fun c y hy x hx hx' ↦ hTF c _ hx hy hx'
  have hτ := slice τ fun c y hy x hx hx' ↦ hTF c _ hx hx' hy
  -- All other slices over points below `b` are bounded by one ordinal.
  have bound (σ : Point → Set Point) : ∃ d, ∀ y : Point, y.1 < b →
      (∀ c, (σ y ∩ below c).Finite) → ∀ x ∈ σ y, x.1 < d := by
    choose! g hg using fun y (hy : ∀ c, (σ y ∩ below c).Finite) ↦ exists_bound_of_finite hy
    obtain ⟨d, hd⟩ := exists_upper_of_countable (countable_below b) g
    exact ⟨d, fun y hy h x hx ↦ (hg y h x hx).trans (hd y hy)⟩
  obtain ⟨d₁, h₁⟩ := bound σ
  obtain ⟨d₂, h₂⟩ := bound τ
  let d := max b (max d₁ d₂)
  have hbd : b ≤ d := le_max_left _ _
  have hd₁ : d₁ ≤ d := (le_max_left _ _).trans (le_max_right _ _)
  have hd₂ : d₂ ≤ d := (le_max_right _ _).trans (le_max_right _ _)
  obtain ⟨⟨x, y⟩, hxy, hx, hy⟩ := hT (({y | ∃ c, (σ y ∩ below c).Infinite} ∪
      {y | ∃ c, (τ y ∩ below c).Infinite}) ∪ (above d ∪ F d)) fun c ↦ by
    simp only [union_inter_distrib_right]
    exact ((hσ c).union (hτ c)).union ((finite_inter d c).union ((hF d).inter_of_left _))
  simp only [mem_union, mem_ofPred_eq, not_or, not_exists, not_infinite] at hx hy
  have hlt : x.1 < d ∧ y.1 < d := by
    rcases lt_or_ge x.1 b with h | h
    · exact ⟨h.trans_le hbd, (h₁ x h hx.1.1 y hxy).trans_le hd₁⟩
    · have hy' := hb _ hxy h
      exact ⟨(h₂ y hy' hy.1.2 x hxy).trans_le hd₂, hy'.trans_le hbd⟩
  exact hTF d _ hxy ⟨(mem_or hlt.1).resolve_left hx.2.1, hx.2.2⟩
    ⟨(mem_or hlt.2).resolve_left hy.2.1, hy.2.2⟩

/-! ### The edges of the web -/

/-- The pairs joined in the web. -/
def Joins : CoherentSheet → CoherentSheet → Prop
  | pt _, pt _ => True
  | edge a, pt x => a = ⊥ ∧ x = (⊥, 0)
  | _, _ => False

/-- The edges of the web. -/
def webEdges : Set (Edge CoherentSheet) := {i | Joins i.a.val i.b.val ∧ i.index = 0}

/-- A joined pair gives an edge. -/
private theorem webEdge {x y : CoherentSheet} (h : Joins x y) (hxy : x ≠ y) :
    Edge.mk' hxy ∈ webEdges := ⟨h, rfl⟩

/-- Different points of the sheet are adjacent. -/
private theorem adj_pt {x y : Point} (h : x ≠ y) : Adj webEdges (pt x) (pt y) :=
  ⟨_, webEdge (x := pt x) (y := pt y) trivial (by simpa using h), Or.inl ⟨rfl, rfl⟩⟩

/-- The least ordinal is adjacent to a point of the sheet. -/
private theorem adj_bot : Adj webEdges (edge ⊥) (pt (⊥, 0)) :=
  ⟨_, webEdge (x := edge ⊥) (y := pt (⊥, 0)) ⟨rfl, rfl⟩ (by simp), Or.inl ⟨rfl, rfl⟩⟩

/-- Different points of one `below c` converge to the apex. -/
theorem tendsto_apex {c : OmegaOne} {u : ℕ → Point} (hu : Function.Injective u)
    (h : ∀ n, u n ∈ below c) : Tendsto (fun n ↦ pt (u n)) atTop (𝓝 apex) := by
  intro U hU
  have hf := (finite_of_mem_nhds hU c).preimage hu.injOn
  obtain ⟨N, hN⟩ := hf.bddAbove
  refine mem_map.2 ((eventually_gt_atTop N).mono fun n hn ↦ ?_)
  exact by_contra fun h' ↦ (hN ⟨h n, h'⟩).not_gt hn

/-- Edges that accumulate at the apex contain a sequence of edges whose ends converge to the
apex. -/
private theorem exists_edges {T : ℕ → Set (Edge CoherentSheet)} (hTR : ∀ n, T n ⊆ webEdges)
    (hT : ∀ n, Accumulate (T n) apex) : ∃ i : ℕ → Edge CoherentSheet, (∀ n, i n ∈ T n) ∧
      Tendsto (fun n ↦ (i n).a.val) atTop (𝓝 apex) ∧
        Tendsto (fun n ↦ (i n).b.val) atTop (𝓝 apex) := by
  let S (n : ℕ) : Set (Point × Point) := {x | ∃ i ∈ T n, i.a.val = pt x.1 ∧ i.b.val = pt x.2}
  have hS (n : ℕ) : ∃ c, ∀ F : Set Point, F.Finite →
      ∃ x ∈ S n, x.1 ∈ below c \ F ∧ x.2 ∈ below c \ F := by
    refine exists_pairs fun Z hZ ↦ ?_
    have hU : cap \ pt '' Z ∈ 𝓝 apex := by
      refine IsOpen.mem_nhds ⟨fun a _ h ↦ by simp at h, fun _ c ↦ (hZ c).subset ?_⟩ (by simp)
      rintro x ⟨hx, hx'⟩
      exact ⟨by simpa using hx', hx⟩
    obtain ⟨i, hi, ha, hb⟩ := hT n _ hU
    have hj := (hTR n hi).1
    obtain ⟨x, hx⟩ : ∃ x, i.a.val = pt x := by
      generalize i.a.val = a at *
      generalize i.b.val = b at *
      cases a with
      | pt x => exact ⟨x, rfl⟩
      | edge a => simp at ha
      | apex => exact hj.elim
    obtain ⟨y, hy⟩ : ∃ y, i.b.val = pt y := by
      rw [hx] at hj
      generalize i.b.val = b at *
      cases b with
      | pt y => exact ⟨y, rfl⟩
      | edge a => simp at hb
      | apex => exact hj.elim
    rw [hx] at ha
    rw [hy] at hb
    exact ⟨(x, y), ⟨i, hi, hx, hy⟩, by simpa using ha, by simpa using hb⟩
  choose c hc using hS
  obtain ⟨d, hd⟩ := exists_upper c
  obtain ⟨f, hf⟩ := countable_iff_exists_injOn.1 (countable_below d)
  have hex (n : ℕ) : ∃ x ∈ S n, (x.1 ∈ below d ∧ n < f x.1) ∧ x.2 ∈ below d ∧ n < f x.2 := by
    have hfin : ({x : Point | x.1 < d} ∩ f ⁻¹' Iic n).Finite :=
      Finite.of_finite_image ((finite_Iic n).subset (by rintro _ ⟨x, hx, rfl⟩; exact hx.2))
        (hf.mono inter_subset_left)
    obtain ⟨x, hx, h1, h2⟩ := hc n _ (hfin.union (below_mono (hd n).le))
    have key {y : Point} (hy : y ∈ below (c n) \
        (({x : Point | x.1 < d} ∩ f ⁻¹' Iic n) ∪ below (c n) \ below d)) :
        y ∈ below d ∧ n < f y := by
      have h3 : y ∈ below d := by_contra fun h ↦ hy.2 (Or.inr ⟨hy.1, h⟩)
      exact ⟨h3, not_le.1 fun h ↦ hy.2 (Or.inl ⟨h3.1, h⟩)⟩
    exact ⟨x, hx, key h1, key h2⟩
  choose x hxS h1 h2 using hex
  choose i hi ha hb using hxS
  have hlim {y : ℕ → Point} (hy : ∀ n, y n ∈ below d ∧ n < f (y n)) :
      Tendsto (fun n ↦ pt (y n)) atTop (𝓝 apex) := by
    intro U hU
    obtain ⟨N, hN⟩ := ((finite_of_mem_nhds hU d).image f).bddAbove
    refine mem_map.2 ((eventually_ge_atTop N).mono fun n hn ↦ ?_)
    exact by_contra fun h ↦ ((hy n).2.trans_le (hN ⟨_, ⟨(hy n).1, h⟩, rfl⟩)).not_ge hn
  exact ⟨i, hi, by simpa only [ha] using hlim h1, by simpa only [hb] using hlim h2⟩

/-- The condition on the edges for the choice of convergent sequences. -/
private theorem web_local (x : CoherentSheet) : (𝓝 x).IsCountablyGenerated ∨
    ∀ T : ℕ → Set (Edge CoherentSheet), (∀ n, T n ⊆ webEdges) → (∀ n, Accumulate (T n) x) →
      ∃ i : ℕ → Edge CoherentSheet, (∀ n, i n ∈ T n) ∧
        Tendsto (fun n ↦ (i n).a.val) atTop (𝓝 x) ∧
          Tendsto (fun n ↦ (i n).b.val) atTop (𝓝 x) := by
  cases x with
  | pt x =>
    refine Or.inl ?_
    rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (isOpen_pt x)]
    infer_instance
  | edge a => exact Or.inl (countablyGenerated_edge a)
  | apex => exact Or.inr fun T hTR hT ↦ exists_edges hTR hT

/-- A positive ordinal or the apex is the limit of a sequence of points in a given neighbourhood
whose consecutive terms are joined. -/
private theorem exists_chain {U : Set CoherentSheet} (hU : IsOpen U) {x : CoherentSheet}
    (hx : x ∈ U) (h : ¬IsOpen {x}) : ∃ u : ℕ → Point, (∀ n, pt (u n) ∈ U) ∧
      (∀ n, u n ≠ u (n + 1)) ∧ Tendsto (fun n ↦ pt (u n)) atTop (𝓝 x) := by
  cases x with
  | pt n => exact absurd (isOpen_pt n) h
  | edge a =>
    have ha : ⊥ < a := bot_lt_iff_ne_bot.2 fun h' ↦ h (h' ▸ isClopen_edge_bot.isOpen)
    have := countablyGenerated_edge a
    obtain ⟨V, hV⟩ := (𝓝 (edge a)).exists_antitone_basis
    have key (n : ℕ) : ∃ x : Point, pt x ∈ U ∩ interior (V n) ∧ x.2 % 2 = n % 2 := by
      obtain ⟨b, hb⟩ := (hU.inter isOpen_interior).1 a ha
        ⟨hx, mem_interior_iff_mem_nhds.2 (hV.mem n)⟩
      let g (k : ℕ) : Point := (b, 2 * (k + OmegaOne.coherentSeq a b) + n % 2)
      have hg : Function.Injective g := fun k l h ↦ by
        have := (Prod.ext_iff.1 h).2
        simp only [g] at this
        omega
      obtain ⟨k, hk⟩ := (hb.2.2.preimage hg.injOn).infinite_compl.nonempty
      refine ⟨g k, by_contra fun h ↦ hk ⟨⟨hb.1, ?_⟩, fun h ↦ h.1.false, h⟩, ?_⟩
      · change OmegaOne.coherentSeq a b ≤ 2 * (k + OmegaOne.coherentSeq a b) + n % 2
        omega
      · change (2 * (k + OmegaOne.coherentSeq a b) + n % 2) % 2 = n % 2
        omega
    choose u hu hp using key
    refine ⟨u, fun n ↦ (hu n).1, fun n h ↦ ?_, hV.tendsto fun n ↦ interior_subset (hu n).2⟩
    have h1 := hp n
    have h2 := hp (n + 1)
    rw [h] at h1
    omega
  | apex =>
    obtain ⟨c, hc⟩ := exists_infinite
    have hinf : ({n | n ∈ below c ∧ pt n ∈ U}).Infinite :=
      (hc.sdiff (hU.2 hx c)).mono (by
        rintro n ⟨hn, hn'⟩
        exact ⟨hn, by_contra fun h ↦ hn' ⟨hn, h⟩⟩)
    let e := hinf.natEmbedding
    have he : Function.Injective fun n ↦ (e n : Point) := Subtype.val_injective.comp e.injective
    exact ⟨fun n ↦ e n, fun n ↦ (e n).property.2, fun n h ↦ by simpa using he h,
      tendsto_apex he fun n ↦ (e n).property.1⟩

/-- An open set without the least ordinal is linked. -/
private theorem linked {V : Set CoherentSheet} (hV : IsOpen V) (h0 : edge ⊥ ∉ V)
    {x : CoherentSheet} (hx : x ∈ V) : Linked webEdges V x := by
  intro C hC hadj hlim
  have hp {y z : Point} (hy : pt y ∈ V) (hz : pt z ∈ V) (h : pt y ∈ C) : pt z ∈ C := by
    by_cases hyz : y = z
    · exact hyz ▸ h
    · exact (hadj _ hy _ hz (adj_pt hyz)).1 h
  have hiso {y : CoherentSheet} (hy : y ∈ V) (h : IsOpen {y}) : ∃ n, y = pt n := by
    cases y with
    | pt n => exact ⟨n, rfl⟩
    | edge a =>
      have ha : ⊥ < a := bot_lt_iff_ne_bot.2 fun h ↦ h0 (h ▸ hy)
      obtain ⟨n, hn⟩ := exists_pt_mem h ha rfl
      simp at hn
    | apex =>
      obtain ⟨b, hb⟩ := exists_bound (h.mem_nhds rfl)
      simpa using hb (b, 0) le_rfl
  have hex {y : CoherentSheet} (hy : y ∈ V) : ∃ n, pt n ∈ V ∧ (pt n ∈ C ↔ y ∈ C) := by
    by_cases h : IsOpen {y}
    · obtain ⟨n, rfl⟩ := hiso hy h
      exact ⟨n, hy, Iff.rfl⟩
    · obtain ⟨u, hu, hne, hlim'⟩ := exists_chain hV hy h
      exact ⟨u 0, hu 0, hlim _ _ hy hu (fun n ↦ adj_pt (hne n)) hlim'⟩
  intro y hy
  obtain ⟨n, hn, hn'⟩ := hex hx
  obtain ⟨m, hm, hm'⟩ := hex hy
  exact hm'.1 (hp hn hm (hn'.2 hC))

/-- Every point has small linked neighbourhoods. -/
private theorem linked_local (x : CoherentSheet) (U : Set CoherentSheet) (hU : IsOpen U)
    (hx : x ∈ U) : ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ Linked webEdges V x := by
  by_cases h : x = edge ⊥
  · subst h
    exact ⟨{edge ⊥}, singleton_subset_iff.2 hx, isClopen_edge_bot.isOpen, rfl,
      fun C hC _ _ ↦ singleton_subset_iff.2 hC⟩
  · have hV := hU.inter isClopen_edge_bot.compl.isOpen
    exact ⟨_, inter_subset_left, hV, ⟨hx, h⟩, linked hV (by simp) ⟨hx, h⟩⟩

/-- The whole space is linked from the apex. -/
private theorem linked_univ : Linked webEdges univ apex := by
  intro C hC hadj hlim
  have h : {edge ⊥}ᶜ ⊆ C := linked isClopen_edge_bot.compl.isOpen (by simp) (by simp) C hC
    (fun a _ b _ ↦ hadj a trivial b trivial)
    (fun u c _ _ ↦ hlim u c trivial fun _ ↦ trivial)
  intro x _
  by_cases hx : x = edge ⊥
  · exact hx ▸ (hadj _ trivial _ trivial adj_bot).2 (h (by simp))
  · exact h hx

/-- The ends of the edges of the web are dense. -/
private theorem web_dense : Dense {x | ∃ i ∈ webEdges, i.a.val = x ∨ i.b.val = x} := by
  refine dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_
  have hp (n : Point) : ∃ i ∈ webEdges, i.a.val = pt n ∨ i.b.val = pt n := by
    refine ⟨_, webEdge (x := pt n) (y := pt (n.1, n.2 + 1)) trivial (fun h ↦ ?_), Or.inl rfl⟩
    simpa using congrArg Prod.snd (pt.inj h)
  by_cases h : IsOpen {x}
  · by_cases h0 : x = edge ⊥
    · exact ⟨x, hx, _, webEdge (x := edge ⊥) (y := pt (⊥, 0)) ⟨rfl, rfl⟩ (by simp),
        Or.inl h0.symm⟩
    · cases x with
      | pt n => exact ⟨_, hx, hp n⟩
      | edge a =>
        obtain ⟨n, hn⟩ := exists_pt_mem h (bot_lt_iff_ne_bot.2 fun h ↦ h0 (h ▸ rfl)) rfl
        simp at hn
      | apex =>
        obtain ⟨b, hb⟩ := exists_bound (h.mem_nhds rfl)
        simpa using hb (b, 0) le_rfl
  · obtain ⟨u, hu, -⟩ := exists_chain hU hx h
    exact ⟨_, hu 0, hp _⟩

/-- The web has uncountably many edges. -/
private theorem not_countable_webEdges : ¬webEdges.Countable := by
  intro h
  have hne (a : OmegaOne) : pt (a, 0) ≠ pt (a, 1) := by simp
  let f (a : OmegaOne) : webEdges := ⟨_, webEdge (x := pt (a, 0)) (y := pt (a, 1)) trivial (hne a)⟩
  have hf : Function.Injective f := fun a b h ↦ by
    have : pt (a, 0) = pt (b, 0) := congrArg (fun i : webEdges ↦ i.val.a.val) h
    simpa using this
  have := h.to_subtype
  have := hf.countable
  exact not_bddAbove_univ (OmegaOne.bddAbove_of_countable (countable_univ (α := OmegaOne)))

/-- There are infinitely many edges such that every point has a neighbourhood containing both ends
of none of them. -/
private theorem exists_far_edges : ∃ i : ℕ → webEdges, Function.Injective i ∧
    ∀ x : CoherentSheet, ∃ U ∈ 𝓝 x, ∀ n, ¬((i n).val.a.val ∈ U ∧ (i n).val.b.val ∈ U) := by
  obtain ⟨b, hb⟩ := exists_gt (⊥ : OmegaOne)
  obtain ⟨c, hc⟩ := exists_infinite
  have hinf : (below c \ Prod.mk ⊥ '' Iio (OmegaOne.coherentSeq c ⊥)).Infinite :=
    hc.sdiff ((finite_Iio _).image _)
  let y (n : ℕ) : Point := hinf.natEmbedding _ n
  have hy : Function.Injective y := Subtype.val_injective.comp (hinf.natEmbedding _).injective
  have hyc (n : ℕ) : y n ∈ below c := (hinf.natEmbedding _ n).property.1
  have hy0 (n : ℕ) : (y n).1 ≠ ⊥ := fun h ↦ (hinf.natEmbedding _ n).property.2
    ⟨(y n).2, h ▸ (hyc n).2, Prod.ext h.symm rfl⟩
  let x (n : ℕ) : Point := (⊥, OmegaOne.coherentSeq b ⊥ + n)
  have hx (n : ℕ) : x n ∈ above b := ⟨hb, Nat.le_add_right _ _⟩
  have hxy (n : ℕ) : x n ≠ y n := fun h ↦ hy0 n (congrArg Prod.fst h).symm
  refine ⟨fun n ↦ ⟨_, webEdge (x := pt (x n)) (y := pt (y n)) trivial (by simpa using hxy n)⟩,
    fun m n h ↦ ?_, fun z ↦ ?_⟩
  · have : pt (y m) = pt (y n) := congrArg (fun i : webEdges ↦ i.val.b.val) h
    exact hy (pt.inj this)
  · cases z with
    | pt z =>
      refine ⟨_, (isOpen_pt z).mem_nhds rfl, fun n h ↦ hxy n ?_⟩
      exact (pt.inj h.1).trans (pt.inj h.2).symm
    | edge a =>
      refine ⟨segment a ∩ (pt '' (above a ∩ below c))ᶜ, ((isClopen_segment a).isOpen.inter
        ((finite_inter a c).image _).isClosed.isOpen_compl).mem_nhds
          ⟨self_mem_segment a, by simp⟩, fun n h ↦ h.2.2 ?_⟩
      exact ⟨_, ⟨h.2.1, hyc n⟩, rfl⟩
    | apex =>
      exact ⟨(segment b)ᶜ, (isClopen_segment b).compl.isOpen.mem_nhds id, fun n h ↦ h.1 (hx n)⟩

/-- The ends of the edges are isolated points. -/
private theorem isOpen_ends {i : Edge CoherentSheet} (hi : i ∈ webEdges) :
    IsOpen {i.a.val} ∧ IsOpen {i.b.val} := by
  have h := hi.1
  generalize i.a.val = a at *
  generalize i.b.val = b at *
  cases a with
  | pt x =>
    cases b with
    | pt y => exact ⟨isOpen_pt x, isOpen_pt y⟩
    | edge b => exact h.elim
    | apex => exact h.elim
  | edge a =>
    cases b with
    | pt y => exact ⟨h.1 ▸ isClopen_edge_bot.isOpen, isOpen_pt y⟩
    | edge b => exact h.elim
    | apex => exact h.elim
  | apex => exact h.elim

/-- Properties of the edges of the web. Their ends are dense, and there are uncountably many of
them. The space is linked and has small linked neighbourhoods. A point has a countable neighbourhood
base, or from countably many sets of edges accumulating at it one can choose edges whose ends
converge to it. Infinitely many edges are far from every point. -/
theorem webEdges_properties : Dense {x | ∃ i ∈ webEdges, i.a.val = x ∨ i.b.val = x} ∧
    ¬webEdges.Countable ∧ Linked webEdges univ apex ∧
    (∀ (x : CoherentSheet) (U : Set CoherentSheet), IsOpen U → x ∈ U →
      ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ Linked webEdges V x) ∧
    (∀ x : CoherentSheet, (𝓝 x).IsCountablyGenerated ∨
      ∀ T : ℕ → Set (Edge CoherentSheet), (∀ n, T n ⊆ webEdges) → (∀ n, Accumulate (T n) x) →
        ∃ i : ℕ → Edge CoherentSheet, (∀ n, i n ∈ T n) ∧
          Tendsto (fun n ↦ (i n).a.val) atTop (𝓝 x) ∧
            Tendsto (fun n ↦ (i n).b.val) atTop (𝓝 x)) ∧
    ∃ i : ℕ → webEdges, Function.Injective i ∧
      ∀ x : CoherentSheet, ∃ U ∈ 𝓝 x, ∀ n, ¬((i n).val.a.val ∈ U ∧ (i n).val.b.val ∈ U) :=
  ⟨web_dense, not_countable_webEdges, linked_univ, linked_local, web_local, exists_far_edges⟩

section Web

variable {K : Type*} [MetricSpace K] (p q : K)

/-- The web with copies of `K` from `p` to `q` as edges. -/
abbrev Web := MetricGraph webEdges p q

namespace Web

variable {p q}

/-- A point in the closure of every term of a sequence of sets is the limit of a sequence with one
point from each of them. -/
theorem exists_tendsto {y : Web p q} {S : ℕ → Set (Web p q)} (hS : ∀ n, y ∈ closure (S n)) :
    ∃ u : ℕ → Web p q, (∀ n, u n ∈ S n) ∧ Tendsto u atTop (𝓝 y) :=
  MetricGraph.exists_tendsto_of_edges (fun _ _ h ↦ CoherentSheet.exists_tendsto h) web_local hS

instance : FrechetUrysohnSpace (Web p q) := by
  refine ⟨fun S x hx ↦ ?_⟩
  obtain ⟨u, hu, h⟩ := exists_tendsto (S := fun _ ↦ S) fun _ ↦ hx
  exact ⟨u, hu, h⟩

/-- The web has countable strong fan tightness. -/
theorem fanTightness : FanTightness .one (Web p q) := by
  refine ⟨fun x S hS ↦ ?_⟩
  obtain ⟨u, hu, h⟩ := exists_tendsto hS
  exact ⟨fun i ↦ {u i}, fun i ↦ singleton_subset_iff.2 (hu i),
    fun i ↦ CoverGames.Size.allows_singleton _ (u i),
    mem_closure_of_tendsto h (.of_forall fun i ↦ mem_iUnion.2 ⟨i, rfl⟩)⟩

/-- The web is not regular. -/
theorem not_regularSpace : ¬RegularSpace (Web p q) := fun h ↦
  have := h
  CoherentSheet.not_regularSpace
    (MetricGraph.isClosedEmbedding_v (R := webEdges) (p := p) (q := q)).isInducing.regularSpace

/-- The web is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology (Web p q) := fun h ↦
  have := h
  CoherentSheet.not_firstCountableTopology
    (MetricGraph.isClosedEmbedding_v (R := webEdges)
      (p := p) (q := q)).isInducing.firstCountableTopology

/-- The web is not semiregular: every regular open neighbourhood of the apex contains ordinals. -/
theorem not_semiregularSpace : ¬SemiregularSpace (Web p q) := by
  intro h
  obtain ⟨U, hU, hlU, hUs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (v_mem_tube.2 apex_mem_cap : (v apex : Web p q) ∈ tube cap 1) (isOpen_tube isOpen_cap one_pos)
  have hU : interior (closure U) = U := hU
  have hUo : IsOpen U := hU ▸ isOpen_interior
  obtain ⟨V, hV, hxV, ε, hε, hVU⟩ := exists_tube (hUo.mem_nhds hlU)
  obtain ⟨W, hW, hWV, -, a, ha⟩ := exists_isOpen_subset_closure (hV.mem_nhds hxV)
  have hcl : closure V ⊆ v ⁻¹' closure U := closure_minimal
    (fun x hx ↦ subset_closure (hVU (v_mem_tube.2 hx))) (isClosed_closure.preimage continuous_v)
  have hiso {x : CoherentSheet} (hx : IsOpen {x}) (hxW : x ∈ W) : x ∈ V := by
    obtain ⟨y, rfl, hy⟩ := mem_closure_iff.1 (hWV hxW) _ hx rfl
    exact hy
  have hWU : tube W ε ⊆ U := by
    refine (interior_maximal (fun z hz ↦ ?_) (isOpen_tube hW hε)).trans hU.subset
    cases z with
    | v x => exact hcl (hWV hz)
    | edge i t =>
      obtain ⟨h1, h2⟩ := isOpen_ends i.property
      exact subset_closure (hVU (hz.imp (And.imp (hiso h1) (hiso h2))
        (Or.imp (And.imp_left (hiso h1)) (And.imp_left (hiso h2)))))
  exact edge_notMem_cap (v_mem_tube.1 (hUs (hWU (v_mem_tube.2 ha))))

end Web

end Web

/-- A connected space has a point different from two given ones. -/
private theorem inner_nonempty {K : Type*} [MetricSpace K] [PreconnectedSpace K] {p q : K}
    (h : p ≠ q) : Nonempty (Inner p q) := by
  obtain ⟨t, -⟩ := height_surjective h 0
  exact ⟨t⟩

/-- Properties of a web whose edges are copies of a connected space. -/
theorem web_properties {K : Type*} [MetricSpace K] [PreconnectedSpace K] {p q : K} (hpq : p ≠ q) :
    FunctionallyHausdorffSpace (Web p q) ∧ CountablyParacompactSpace (Web p q) ∧
      ¬PseudocompactSpace (Web p q) ∧
      (LocallyConnectedSpace K → LocallyConnectedSpace (Web p q) ∧
        ¬HasCountableDispersionSet (Web p q)) := by
  have := inner_nonempty hpq
  obtain ⟨i, hi, h⟩ := exists_far_edges
  exact ⟨MetricGraph.functionallyHausdorffSpace hpq, MetricGraph.countablyParacompactSpace hpq,
    MetricGraph.not_pseudocompactSpace hi h, fun _ ↦ ⟨MetricGraph.locallyConnectedSpace hpq
      linked_local, MetricGraph.not_hasCountableDispersionSet hpq not_countable_webEdges⟩⟩

/-- Properties of a web whose edges are copies of a path connected and locally path connected
space. -/
theorem web_paths {K : Type*} [MetricSpace K] [PathConnectedSpace K] [LocallyPathConnectedSpace K]
    {p q : K} (hpq : p ≠ q) :
    PathPreconnectedSpace (Web p q) ∧ LocallyPathConnectedSpace (Web p q) :=
  MetricGraph.paths hpq linked_univ linked_local

/-- The web is connected if its edges are. -/
theorem web_preconnectedSpace {K : Type*} [MetricSpace K] [PreconnectedSpace K] {p q : K}
    (hpq : p ≠ q) : PreconnectedSpace (Web p q) := by
  refine MetricGraph.preconnectedSpace hpq (x := pt (⊥, 0)) fun C hC hx h ↦ ?_
  have hp (y : Point) : pt y ∈ C := by
    by_cases hy : (⊥, 0) = y
    · exact hy ▸ hx
    · exact (h _ (webEdge (x := pt (⊥, 0)) (y := pt y) trivial (by simpa using hy))).1 hx
  refine univ_subset_iff.1 (web_dense.closure_eq ▸ closure_minimal ?_ hC)
  have hj {a b : CoherentSheet} (hab : Joins a b) : a ∈ C ∧ b ∈ C := by
    cases a with
    | pt x =>
      cases b with
      | pt y => exact ⟨hp x, hp y⟩
      | edge b => exact hab.elim
      | apex => exact hab.elim
    | edge a =>
      cases b with
      | pt y =>
        obtain ⟨rfl, rfl⟩ := hab
        exact ⟨(h _ (webEdge (x := edge ⊥) (y := pt (⊥, 0)) ⟨rfl, rfl⟩ (by simp))).2 hx, hp _⟩
      | edge b => exact hab.elim
      | apex => exact hab.elim
    | apex => exact hab.elim
  rintro x ⟨i, hi, rfl | rfl⟩
  · exact (hj hi.1).1
  · exact (hj hi.1).2

/-- A web whose edges are connected does not satisfy the countable chain condition. -/
theorem web_not_countableChainCondition {K : Type*} [MetricSpace K] [PreconnectedSpace K] {p q : K}
    (hpq : p ≠ q) : ¬∀ S : Set (Set (Web p q)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  have := inner_nonempty hpq
  MetricGraph.not_countableChainCondition not_countable_webEdges

/-- A web with meagre edges is meagre. -/
theorem web_meagre {K : Type*} [MetricSpace K] [PreconnectedSpace K] {p q : K} (hpq : p ≠ q)
    (hK : IsMeagre (univ : Set K)) : IsMeagre (univ : Set (Web p q)) :=
  MetricGraph.meagre_of_dense hpq hK web_dense

/-- A web has as many points as the continuum if this holds for its edges. -/
theorem web_mk_eq {K : Type} {p q : K} (hK : #K = 𝔠) : #(Web p q) = 𝔠 := by
  have hI : #(Inner p q) = 𝔠 := by
    have : Infinite K := Cardinal.infinite_iff.2 (hK ▸ Cardinal.aleph0_le_continuum)
    have h := Cardinal.mk_compl_of_infinite ({p, q} : Set K)
      ((Cardinal.mk_lt_aleph0_iff.2 (toFinite _).to_subtype).trans_le (Cardinal.aleph0_le_mk K))
    refine Eq.trans (Cardinal.mk_congr (Equiv.subtypeEquivRight fun z ↦ ?_)) (h.trans hK)
    simp
  refine le_antisymm ?_ ?_
  · let g : Edge CoherentSheet → CoherentSheet × CoherentSheet × ℕ :=
      fun i ↦ (i.a.val, i.b.val, i.index)
    have hg : Function.Injective g := by
      rintro ⟨a, b, h, n⟩ ⟨a', b', h', n'⟩ e
      obtain ⟨h1, h2, rfl⟩ : a.val = a'.val ∧ b.val = b'.val ∧ n = n' := by simpa [g] using e
      obtain rfl := Subtype.ext h1
      obtain rfl := Subtype.ext h2
      rfl
    have hE : #webEdges ≤ 𝔠 := by
      refine (Cardinal.mk_set_le _).trans ((Cardinal.mk_le_of_injective hg).trans ?_)
      simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_nat]
      exact Cardinal.mul_le_of_le Cardinal.aleph0_le_continuum mk_le (Cardinal.mul_le_of_le
        Cardinal.aleph0_le_continuum mk_le Cardinal.aleph0_le_continuum)
    let f : CoherentSheet ⊕ webEdges × Inner p q → Web p q :=
      Sum.elim v fun z ↦ MetricGraph.edge z.1 z.2
    have hf : Function.Surjective f := by
      intro z
      induction z using MetricGraph.cases with
      | v x => exact ⟨.inl x, rfl⟩
      | edge i t => exact ⟨.inr (i, t), rfl⟩
    refine (Cardinal.mk_le_of_surjective hf).trans ?_
    simp only [Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.lift_id, hI]
    exact Cardinal.add_le_of_le Cardinal.aleph0_le_continuum mk_le
      (Cardinal.mul_le_of_le Cardinal.aleph0_le_continuum hE le_rfl)
  · exact hI ▸ Cardinal.mk_le_of_injective (MetricGraph.edge_injective
      (⟨_, webEdge (x := edge ⊥) (y := pt (⊥, 0)) ⟨rfl, rfl⟩ (by simp)⟩ : webEdges))

/-- A connected separable metric space with more than one point has as many points as the
continuum. -/
private theorem mk_eq_of_connected {K : Type} [MetricSpace K] [SecondCountableTopology K]
    [PreconnectedSpace K] {p q : K} (hpq : p ≠ q) : #K = 𝔠 := by
  refine le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 ?_
  have h : Icc 0 (dist p q) ⊆ range (dist p) :=
    (isPreconnected_range (continuous_const.dist continuous_id)).Icc_subset
      ⟨p, dist_self p⟩ ⟨q, rfl⟩
  exact (Cardinal.mk_Icc_real (dist_pos.2 hpq)).symm.le.trans
    ((Cardinal.mk_le_mk_of_subset h).trans Cardinal.mk_range_le)

/-! ### Intervals as edges -/

/-- The web with unit intervals as edges. -/
abbrev IntervalWeb := Web (0 : unitInterval) 1

namespace IntervalWeb

private instance : LocallyPathConnectedSpace unitInterval :=
  (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace

private instance : PathConnectedSpace unitInterval :=
  isPathConnected_iff_pathConnectedSpace.1 ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by simp⟩)

instance : FunctionallyHausdorffSpace IntervalWeb := (web_properties zero_ne_one).1

instance : CountablyParacompactSpace IntervalWeb := (web_properties zero_ne_one).2.1

/-- The web is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace IntervalWeb :=
  (web_properties zero_ne_one).2.2.1

instance : PathConnectedSpace IntervalWeb :=
  have := (web_paths (zero_ne_one (α := unitInterval))).1
  ⟨inferInstance, PathPreconnectedSpace.joined⟩

instance : LocallyPathConnectedSpace IntervalWeb := (web_paths zero_ne_one).2

/-- The web has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet IntervalWeb :=
  ((web_properties zero_ne_one).2.2.2 inferInstance).2

/-- The web is not meagre. -/
theorem not_meagre : ¬IsMeagre (univ : Set IntervalWeb) := by
  have ho : IsOpen {z : unitInterval | z ≠ 0 ∧ z ≠ 1} := isOpen_ne.inter isOpen_ne
  have : LocallyCompactSpace (Inner (0 : unitInterval) 1) :=
    ho.isOpenEmbedding_subtypeVal.locallyCompactSpace
  have := inner_nonempty (zero_ne_one (α := unitInterval))
  exact MetricGraph.not_meagre ⟨_, webEdge (x := edge ⊥) (y := pt (⊥, 0)) ⟨rfl, rfl⟩ (by simp)⟩

/-- The web has as many points as the continuum. -/
theorem mk_eq : #IntervalWeb = 𝔠 :=
  web_mk_eq (Cardinal.mk_Icc_real one_pos)

/-- The web does not satisfy the countable chain condition. -/
theorem not_countableChainCondition : ¬∀ S : Set (Set IntervalWeb),
    (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  web_not_countableChainCondition zero_ne_one

end IntervalWeb

/-! ### Rational grids as edges -/

/-- The first end of a rational grid. -/
def gridStart : RationalGrid.Space false := (exists_pair_ne _).choose

/-- The second end of a rational grid. -/
def gridEnd : RationalGrid.Space false :=
  (exists_pair_ne (RationalGrid.Space false)).choose_spec.choose

/-- The two ends are different. -/
theorem gridStart_ne : gridStart ≠ gridEnd :=
  (exists_pair_ne (RationalGrid.Space false)).choose_spec.choose_spec

/-- The web with rational grids as edges. -/
abbrev GridWeb := Web gridStart gridEnd

namespace GridWeb

private instance : PathConnectedSpace (RationalGrid.Space false) :=
  ⟨inferInstance, PathPreconnectedSpace.joined⟩

instance : FunctionallyHausdorffSpace GridWeb := (web_properties gridStart_ne).1

instance : CountablyParacompactSpace GridWeb := (web_properties gridStart_ne).2.1

/-- The web is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace GridWeb :=
  (web_properties gridStart_ne).2.2.1

instance : PathConnectedSpace GridWeb :=
  have := (web_paths gridStart_ne).1
  ⟨inferInstance, PathPreconnectedSpace.joined⟩

instance : LocallyPathConnectedSpace GridWeb := (web_paths gridStart_ne).2

/-- The web has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet GridWeb :=
  ((web_properties gridStart_ne).2.2.2 inferInstance).2

/-- The web is meagre in itself. -/
theorem meagre : IsMeagre (univ : Set GridWeb) :=
  web_meagre gridStart_ne (RationalGrid.meagre false)

/-- The web has as many points as the continuum. -/
theorem mk_eq : #GridWeb = 𝔠 :=
  web_mk_eq (mk_eq_of_connected gridStart_ne)

/-- The web does not satisfy the countable chain condition. -/
theorem not_countableChainCondition : ¬∀ S : Set (Set GridWeb), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
    S.PairwiseDisjoint id → S.Countable :=
  web_not_countableChainCondition gridStart_ne

end GridWeb

/-! ### Nets without paths as edges -/

/-- The first end of a net. -/
def netStart : SineContinuumNetwork.Space := (exists_pair_ne _).choose

/-- The second end of a net. -/
def netEnd : SineContinuumNetwork.Space :=
  (exists_pair_ne SineContinuumNetwork.Space).choose_spec.choose

/-- The two ends are different. -/
theorem netStart_ne : netStart ≠ netEnd :=
  (exists_pair_ne SineContinuumNetwork.Space).choose_spec.choose_spec

/-- The web with locally connected nets without paths as edges. -/
abbrev NetWeb := Web netStart netEnd

namespace NetWeb

instance : FunctionallyHausdorffSpace NetWeb := (web_properties netStart_ne).1

instance : CountablyParacompactSpace NetWeb := (web_properties netStart_ne).2.1

/-- The web is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace NetWeb :=
  (web_properties netStart_ne).2.2.1

instance : PreconnectedSpace NetWeb := web_preconnectedSpace netStart_ne

instance : LocallyConnectedSpace NetWeb :=
  ((web_properties netStart_ne).2.2.2 inferInstance).1

instance : TotallyPathDisconnectedSpace NetWeb :=
  have : T2Space NetWeb := MetricGraph.t2Space netStart_ne
  MetricGraph.totallyPathDisconnectedSpace

/-- The web has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet NetWeb :=
  ((web_properties netStart_ne).2.2.2 inferInstance).2

/-- The web is meagre in itself. -/
theorem meagre : IsMeagre (univ : Set NetWeb) := by
  have hi : ¬HasIsolatedPoint SineContinuumNetwork.Space := by
    intro h
    obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
    have h := IsClopen.eq_univ ⟨isClosed_singleton, hx⟩ (singleton_nonempty x)
    obtain ⟨y, hy⟩ := exists_ne x
    exact hy (h ▸ mem_univ y : y ∈ ({x} : Set SineContinuumNetwork.Space))
  have := nowhereLocallyCompact_of_locallyConnected_pathless_noIsolated hi
  have : KCSpace SineContinuumNetwork.Space := ⟨fun _ h ↦ h.isClosed⟩
  exact web_meagre netStart_ne meagre_of_sigmaCompact_kc_nowhere

/-- The web has as many points as the continuum. -/
theorem mk_eq : #NetWeb = 𝔠 :=
  web_mk_eq (mk_eq_of_connected netStart_ne)

/-- The web does not satisfy the countable chain condition. -/
theorem not_countableChainCondition : ¬∀ S : Set (Set NetWeb), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
    S.PairwiseDisjoint id → S.Countable :=
  web_not_countableChainCondition netStart_ne

end NetWeb

end TopologyByExample.CoherentSheet
