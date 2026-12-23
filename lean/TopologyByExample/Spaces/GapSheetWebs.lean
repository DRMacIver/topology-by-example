/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.MetricGraph
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.GapSheets
public import TopologyByExample.Spaces.RationalGrid
public import TopologyByExample.Spaces.SheetWedge
public import TopologyByExample.Spaces.SineContinuumNetwork
public import TopologyByExample.Theorems.LocalPathlessCompactness

/-!
# Countable webs of edges over the sheets of a gap

The space `GapSheets s` consists of the countable ordinals, two copies of the natural numbers and
one or two apices. In the web every natural number of the first copy is joined to every natural
number of the second, each apex is joined to the points of its own copy, and the ordinal zero is
joined to one natural number. A small neighbourhood of an apex contains no edges except those
ending at the apex, and the ordinals have countable neighbourhood bases, so the web is
Fréchet–Urysohn. In the fan all natural numbers and the ordinal zero are joined to one new point.

The edges of the web are copies of a rational grid or of a locally connected net without paths. The
edges of the fan are copies of a meagre biconnected space whose dispersion point is glued to the
new point.

## Main definitions

* `TopologyByExample.GapSheets.Web`: the web with given edges.
* `TopologyByExample.GapSheets.GridWeb`, `TopologyByExample.GapSheets.NetWeb`: the webs with
  rational grids and with nets as edges.
* `TopologyByExample.GapSheets.Fan`: the fan with a dispersion point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GapSheets

open OrdinalGap MetricGraph

variable {s : Set Bool}

/-! ### Convergence in the sheets -/

private theorem countablyGenerated_edge {a : OmegaOne} (ha : ⊥ < a) :
    (𝓝 (edge a : GapSheets s)).IsCountablyGenerated := by
  let W (p : Iio a × Finset (Bool × ℕ)) : Set (GapSheets s) :=
    (segment s a ∩ (segment s p.1)ᶜ) ∩ ((fun q : Bool × ℕ ↦ pt q.1 q.2) '' p.2)ᶜ
  have hW (p) : W p ∈ 𝓝 (edge a) :=
    (((isClopen_segment a).inter (isClopen_segment p.1).compl).isOpen.inter
      (p.2.finite_toSet.image _).isClosed.isOpen_compl).mem_nhds
        ⟨⟨self_mem_segment a, (show (p.1 : OmegaOne) < a from p.1.property).not_ge⟩, by simp⟩
  have hb : (𝓝 (edge a : GapSheets s)).HasBasis (fun _ ↦ True) W := by
    refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨p, _, hp⟩ ↦ mem_of_superset (hW p) hp⟩⟩
    obtain ⟨V, hVU, hV, hx⟩ := mem_nhds_iff.1 hU
    obtain ⟨b, hb, he, hf⟩ := hV.1 a ha hx
    have hfin : {q : Bool × ℕ | q.2 ∈ g.A a ∧ q.2 ∉ g.A b ∧ pt q.1 q.2 ∉ V}.Finite :=
      (finite_iUnion fun l ↦ (hf l).image (Prod.mk l)).subset fun q hq ↦
        mem_iUnion.2 ⟨q.1, q.2, hq, rfl⟩
    refine ⟨⟨⟨b, hb⟩, hfin.toFinset⟩, trivial, fun y hy ↦ hVU ?_⟩
    cases y with
    | pt l n =>
      by_contra h
      exact hy.2 ⟨(l, n), by simpa using ⟨hy.1.1, hy.1.2, h⟩, rfl⟩
    | edge t => exact he t (lt_of_not_ge hy.1.2) hy.1.1
    | apex l => exact hy.1.1.elim
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact hb.isCountablyGenerated

private theorem countablyGenerated_of_isOpen {Y : Type*} [TopologicalSpace Y] {y : Y}
    (h : IsOpen {y}) : (𝓝 y).IsCountablyGenerated := by
  rw [(isOpen_singleton_iff_nhds_eq_pure y).mp h]
  infer_instance

/-- The isolated points, the least ordinal and the apices. -/
def ends (s : Set Bool) : Set (GapSheets s) :=
  range (fun q : Bool × ℕ ↦ pt q.1 q.2) ∪ insert (edge ⊥) (range apex)

theorem countable_ends : (ends s).Countable :=
  (countable_range _).union ((countable_range _).insert _)

private theorem dense_isolated :
    Dense (insert (edge ⊥) (range fun q : Bool × ℕ ↦ pt q.1 q.2) : Set (GapSheets s)) := by
  refine dense_iff_inter_open.2 ?_
  rintro U hU ⟨⟨l, n⟩ | a | l, hx⟩
  · exact ⟨_, hx, Or.inr ⟨(l, n), rfl⟩⟩
  · rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
    · exact ⟨_, hx, Or.inl rfl⟩
    · obtain ⟨n, hn⟩ := exists_pt_mem hU ha hx true
      exact ⟨_, hn, Or.inr ⟨(true, n), rfl⟩⟩
  · obtain ⟨c, hc⟩ := exists_infinite
    obtain ⟨n, hn, hn'⟩ := (hc.sdiff (hU.2 l hx c)).nonempty
    exact ⟨pt l n, by_contra fun h ↦ hn' ⟨hn, h⟩, Or.inr ⟨(l, n), rfl⟩⟩

/-- Infinitely many natural numbers such that every point of the sheets has a neighbourhood missing
one of the two copies of each of them. -/
private theorem exists_pairs : ∃ e : ℕ → ℕ, Function.Injective e ∧ ∀ x : GapSheets s, ∃ U ∈ 𝓝 x,
    ∀ n, ¬(pt true (e n) ∈ U ∧ pt false (e n) ∈ U) := by
  obtain ⟨c, hc⟩ := exists_infinite
  refine ⟨_, Subtype.val_injective.comp (hc.natEmbedding _).injective, fun x ↦ ?_⟩
  cases x with
  | pt l n =>
    refine ⟨_, (isOpen_pt l n).mem_nhds rfl, fun k h ↦ ?_⟩
    have h1 := (pt.inj (mem_singleton_iff.mp h.1)).1
    exact Bool.noConfusion (h1.trans (pt.inj (mem_singleton_iff.mp h.2)).1.symm)
  | apex l =>
    refine ⟨_, (isOpen_sheet l).mem_nhds rfl, fun k h ↦ ?_⟩
    exact Bool.noConfusion ((show true = (l : Bool) from h.1).trans (Eq.symm h.2))
  | edge a =>
    refine ⟨segment s a ∩ (pt true '' (g.A a ∩ g.B c))ᶜ, ((isClopen_segment a).isOpen.inter
      ((finite_inter a c).image _).isClosed.isOpen_compl).mem_nhds
        ⟨self_mem_segment a, by simp⟩, fun k h ↦ h.1.2 ?_⟩
    exact ⟨_, ⟨h.1.1, (hc.natEmbedding _ k).property⟩, rfl⟩

/-! ### The web -/

/-- The pairs joined in the web. -/
def Joins : GapSheets s → GapSheets s → Prop
  | pt l _, pt m _ => l = true ∧ m = false
  | pt l _, apex m => l = m
  | edge a, pt l n => a = ⊥ ∧ l = true ∧ n = 0
  | _, _ => False

/-- The edges of the web. -/
def webEdges (s : Set Bool) : Set (Edge (GapSheets s)) :=
  {i | Joins i.a.val i.b.val ∧ i.index = 0}

private theorem joins_pt (m n : ℕ) : Joins (pt true m : GapSheets s) (pt false n) := ⟨rfl, rfl⟩

private theorem joins_bot : Joins (edge ⊥ : GapSheets s) (pt true 0) := ⟨rfl, rfl, rfl⟩

private theorem joins_apex (l : s) (n : ℕ) : Joins (pt l n) (apex l) := rfl

theorem ends_of_joins {x y : GapSheets s} (h : Joins x y) : x ∈ ends s ∧ y ∈ ends s := by
  rcases x with ⟨_ | _, n⟩ | a | l <;> rcases y with ⟨_ | _, m⟩ | b | m <;>
    simp_all [Joins, ends]

private theorem countable_of_ends {X : Type*} {R : Set (Edge X)} {D : Set X} (hD : D.Countable)
    (h : ∀ i ∈ R, i.a.val ∈ D ∧ i.b.val ∈ D ∧ i.index = 0) : R.Countable := by
  refine MapsTo.countable_of_injOn (f := fun i ↦ (i.a.val, i.b.val)) (t := D ×ˢ D)
    (fun i hi ↦ ⟨(h i hi).1, (h i hi).2.1⟩) ?_ (hD.prod hD)
  rintro ⟨a, b, _, k⟩ hi ⟨a', b', _, k'⟩ hj hij
  obtain rfl : a = a' := Subtype.ext (Prod.ext_iff.mp hij).1
  obtain rfl : b = b' := Subtype.ext (Prod.ext_iff.mp hij).2
  obtain rfl : k = 0 := (h _ hi).2.2
  obtain rfl : k' = 0 := (h _ hj).2.2
  rfl

theorem countable_webEdges : (webEdges s).Countable :=
  countable_of_ends countable_ends fun _ hi ↦
    ⟨(ends_of_joins hi.1).1, (ends_of_joins hi.1).2, hi.2⟩

private theorem webEdge {x y : GapSheets s} (h : Joins x y) (hxy : x ≠ y) :
    Edge.mk' hxy ∈ webEdges s := ⟨h, rfl⟩

private theorem adj {x y : GapSheets s} (h : Joins x y) (hxy : x ≠ y) : Adj (webEdges s) x y :=
  ⟨_, webEdge h hxy, Or.inl ⟨rfl, rfl⟩⟩

private theorem Adj.symm {X : Type*} {R : Set (Edge X)} {x y : X} (h : Adj R x y) : Adj R y x := by
  obtain ⟨i, hi, h⟩ := h
  exact ⟨i, hi, h.symm⟩

private theorem adj_pt (l : Bool) (m n : ℕ) :
    Adj (webEdges s) (pt l m) (pt (!l) n) := by
  cases l
  · exact Adj.symm (adj (joins_pt n m) (by simp))
  · exact adj (joins_pt m n) (by simp)

private theorem web_local (x : GapSheets s) : (𝓝 x).IsCountablyGenerated ∨ ∃ U ∈ 𝓝 x,
    ∀ i ∈ webEdges s, i.a.val ∈ U → i.b.val ∈ U → i.a.val = x ∨ i.b.val = x := by
  cases x with
  | pt l n => exact Or.inl (countablyGenerated_of_isOpen (isOpen_pt l n))
  | edge a =>
    rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
    · exact Or.inl (countablyGenerated_of_isOpen isClopen_edge_bot.isOpen)
    · exact Or.inl (countablyGenerated_edge ha)
  | apex l =>
    refine Or.inr ⟨_, (isOpen_sheet l).mem_nhds rfl, fun i hi ha hb ↦ Or.inr ?_⟩
    have h := hi.1
    generalize i.a.val = x at *
    generalize i.b.val = y at *
    rcases x with ⟨k, n⟩ | a | k
    · rcases y with ⟨j, m⟩ | b | m
      · obtain rfl : k = l := ha
        obtain rfl : j = l := hb
        exact Bool.noConfusion ((Eq.symm h.1).trans h.2)
      · exact hb.elim
      · exact congrArg apex (Subtype.ext hb)
    · exact ha.elim
    · rcases y with ⟨j, m⟩ | b | m <;> exact h.elim

/-- A neighbourhood of a positive ordinal contains a sequence that alternates between the copies
and converges to the ordinal. -/
private theorem exists_chain {U : Set (GapSheets s)} (hU : IsOpen U) {a : OmegaOne} (ha : ⊥ < a)
    (h : edge a ∈ U) (l : Bool) : ∃ u : ℕ → GapSheets s, (∀ n, u n ∈ U) ∧
      (∀ n, Adj (webEdges s) (u n) (u (n + 1))) ∧ (∃ n, u 0 = pt l n) ∧
        Tendsto u atTop (𝓝 (edge a)) := by
  have := countablyGenerated_edge (s := s) ha
  obtain ⟨V, hV⟩ := (𝓝 (edge a : GapSheets s)).exists_antitone_basis
  let c (n : ℕ) : Bool := Nat.rec l (fun _ b ↦ !b) n
  choose k hk using fun n ↦ exists_pt_mem (hU.inter isOpen_interior) ha
    ⟨h, mem_interior_iff_mem_nhds.mpr (hV.mem n)⟩ (c n)
  exact ⟨fun n ↦ pt (c n) (k n), fun n ↦ (hk n).1, fun n ↦ adj_pt _ _ _, ⟨k 0, rfl⟩,
    hV.tendsto fun n ↦ interior_subset (hk n).2⟩

private theorem linked_univ : Linked (webEdges s) univ (pt true 0 : GapSheets s) := by
  intro C hC hadj hlim
  have hf (n : ℕ) : pt false n ∈ C := (hadj _ trivial _ trivial (adj_pt true 0 n)).mp hC
  have ht (n : ℕ) : pt true n ∈ C := (hadj _ trivial _ trivial (adj_pt false 0 n)).mp (hf 0)
  have hp (l : Bool) (n : ℕ) : pt l n ∈ C := by
    cases l
    · exact hf n
    · exact ht n
  rintro (⟨l, n⟩ | a | l) -
  · exact hp l n
  · rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
    · exact (hadj _ trivial _ trivial (adj joins_bot (by simp))).mpr hC
    · obtain ⟨u, hu, hR, ⟨n, hn⟩, h⟩ := exists_chain isOpen_univ ha trivial true
      exact (hlim u _ trivial hu hR h).mp (hn ▸ ht n)
  · exact (hadj _ trivial _ trivial (adj (joins_apex l 0) (by simp))).mp (hp l 0)

private theorem linked_local (x : GapSheets s) (U : Set (GapSheets s)) (hU : IsOpen U)
    (hx : x ∈ U) : ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ Linked (webEdges s) V x := by
  have hiso {x : GapSheets s} (h : IsOpen {x}) (hx : x ∈ U) :
      ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ Linked (webEdges s) V x :=
    ⟨{x}, singleton_subset_iff.mpr hx, h, rfl, fun C hC _ _ ↦ singleton_subset_iff.mpr hC⟩
  cases x with
  | pt l n => exact hiso (isOpen_pt l n) hx
  | edge a =>
    rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
    · exact hiso isClopen_edge_bot.isOpen hx
    let V := U ∩ (segment s a ∩ {edge ⊥}ᶜ)
    have hV : IsOpen V :=
      hU.inter ((isClopen_segment a).isOpen.inter isClopen_edge_bot.compl.isOpen)
    have hxV : edge a ∈ V := ⟨hx, self_mem_segment a, by simpa using ha.ne'⟩
    refine ⟨V, inter_subset_left, hV, hxV, fun C hC hadj hlim ↦ ?_⟩
    have h0 (l : Bool) : ∃ n, pt l n ∈ V ∧ pt l n ∈ C := by
      obtain ⟨u, hu, hR, ⟨n, hn⟩, h⟩ := exists_chain hV ha hxV l
      exact ⟨n, hn ▸ hu 0, hn ▸ (hlim u _ hxV hu hR h).mpr hC⟩
    have hp (l : Bool) (n : ℕ) (h : pt l n ∈ V) : pt l n ∈ C := by
      obtain ⟨m, hm, hm'⟩ := h0 (!l)
      exact (hadj _ h _ hm (adj_pt l n m)).mpr hm'
    rintro (⟨l, n⟩ | b | l) hy
    · exact hp l n hy
    · have hb : ⊥ < b := bot_lt_iff_ne_bot.mpr fun h ↦ hy.2.2 (congrArg edge h)
      obtain ⟨u, hu, hR, ⟨n, hn⟩, h⟩ := exists_chain hV hb hy true
      exact (hlim u _ hy hu hR h).mp (hn ▸ hp true n (hn ▸ hu 0))
    · exact hy.2.1.elim
  | apex l =>
    refine ⟨U ∩ sheet s l, inter_subset_left, hU.inter (isOpen_sheet l), ⟨hx, rfl⟩,
      fun C hC hadj _ ↦ ?_⟩
    rintro (⟨k, n⟩ | b | k) hy
    · obtain rfl : k = l := hy.2
      exact (hadj _ hy _ ⟨hx, rfl⟩ (adj (joins_apex l n) (by simp))).mpr hC
    · exact hy.2.elim
    · obtain rfl : k = l := Subtype.ext hy.2
      exact hC

theorem web_dense : Dense {x : GapSheets s | ∃ i ∈ webEdges s, i.a.val = x ∨ i.b.val = x} := by
  refine dense_isolated.mono (insert_subset ?_ ?_)
  · exact ⟨_, webEdge joins_bot (by simp), Or.inl rfl⟩
  · rintro _ ⟨⟨_ | _, n⟩, rfl⟩
    · exact ⟨_, webEdge (joins_pt 0 n) (by simp), Or.inr rfl⟩
    · exact ⟨_, webEdge (joins_pt n 0) (by simp), Or.inl rfl⟩

private theorem exists_far_edges : ∃ i : ℕ → webEdges s, Function.Injective i ∧
    ∀ x : GapSheets s, ∃ U ∈ 𝓝 x, ∀ n, ¬((i n).val.a.val ∈ U ∧ (i n).val.b.val ∈ U) := by
  obtain ⟨e, he, h⟩ := exists_pairs (s := s)
  refine ⟨fun n ↦ ⟨_, webEdge (joins_pt (e n) (e n)) (by simp)⟩, fun m n h ↦ ?_, h⟩
  have h1 : (pt true (e m) : GapSheets s) = pt true (e n) :=
    congrArg (fun i : webEdges s ↦ i.val.a.val) h
  exact he (pt.inj h1).2

/-- Properties of the edges of the web: they are countably many and have a dense set of ends, the
sheets are linked and have small linked neighbourhoods, small neighbourhoods of an apex contain
only edges ending at the apex, and infinitely many edges are far from every point. -/
theorem webEdges_properties : (webEdges s).Countable ∧
    Dense {x : GapSheets s | ∃ i ∈ webEdges s, i.a.val = x ∨ i.b.val = x} ∧
    Linked (webEdges s) univ (pt true 0 : GapSheets s) ∧
    (∀ (x : GapSheets s) (U : Set (GapSheets s)), IsOpen U → x ∈ U →
      ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ Linked (webEdges s) V x) ∧
    (∀ x : GapSheets s, (𝓝 x).IsCountablyGenerated ∨ ∃ U ∈ 𝓝 x,
      ∀ i ∈ webEdges s, i.a.val ∈ U → i.b.val ∈ U → i.a.val = x ∨ i.b.val = x) ∧
    ∃ i : ℕ → webEdges s, Function.Injective i ∧
      ∀ x : GapSheets s, ∃ U ∈ 𝓝 x, ∀ n, ¬((i n).val.a.val ∈ U ∧ (i n).val.b.val ∈ U) :=
  ⟨countable_webEdges, web_dense, linked_univ, linked_local, web_local, exists_far_edges⟩

section Web

variable {K : Type*} [MetricSpace K] (p q : K)

/-- The web with copies of `K` from `p` to `q` as edges. -/
abbrev Web (s : Set Bool) := MetricGraph (webEdges s) p q

variable {p q}

theorem web_exists_tendsto {y : Web p q s} {S : ℕ → Set (Web p q s)}
    (hS : ∀ n, y ∈ closure (S n)) : ∃ u : ℕ → Web p q s, (∀ n, u n ∈ S n) ∧
      Tendsto u atTop (𝓝 y) :=
  MetricGraph.exists_tendsto (fun _ _ h ↦ GapSheets.exists_tendsto h) web_local hS

theorem web_not_pseudocompactSpace [Nonempty (Inner p q)] : ¬PseudocompactSpace (Web p q s) := by
  obtain ⟨i, hi, h⟩ := exists_far_edges (s := s)
  exact MetricGraph.not_pseudocompactSpace hi h

theorem web_not_regularSpace (hs : s.Nonempty) : ¬RegularSpace (Web p q s) := fun h ↦
  have := h
  not_regularSpace hs
    (MetricGraph.isClosedEmbedding_v (R := webEdges s) (p := p) (q := q)).isInducing.regularSpace

theorem web_not_t25Space : ¬T25Space (Web p q univ) := fun h ↦
  have := h
  not_t25Space (.of_injective_continuous (MetricGraph.v_injective (p := p) (q := q))
    (MetricGraph.continuous_v (R := webEdges univ)))

end Web

private theorem frechet_of_tendsto {Y : Type*} [TopologicalSpace Y]
    (h : ∀ (y : Y) (S : ℕ → Set Y), (∀ n, y ∈ closure (S n)) →
      ∃ u : ℕ → Y, (∀ n, u n ∈ S n) ∧ Tendsto u atTop (𝓝 y)) :
    FrechetUrysohnSpace Y ∧ FanTightness .one Y := by
  refine ⟨⟨fun S x hx ↦ ?_⟩, ⟨fun x S hS ↦ ?_⟩⟩
  · obtain ⟨u, hu, h⟩ := h x (fun _ ↦ S) fun _ ↦ hx
    exact ⟨u, hu, h⟩
  · obtain ⟨u, hu, h⟩ := h x S hS
    exact ⟨fun i ↦ {u i}, fun i ↦ singleton_subset_iff.2 (hu i),
      fun i ↦ CoverGames.Size.allows_singleton _ (u i),
      mem_closure_of_tendsto h (.of_forall fun i ↦ mem_iUnion.2 ⟨i, rfl⟩)⟩

private theorem inner_nonempty {K : Type*} [MetricSpace K] [PreconnectedSpace K] {p q : K}
    (h : p ≠ q) : Nonempty (Inner p q) := by
  obtain ⟨t, -⟩ := height_surjective h 0
  exact ⟨t⟩

/-! ### Rational grids as edges -/

/-- The first end of a rational grid. -/
def gridStart : RationalGrid.Space false := (exists_pair_ne _).choose

/-- The second end of a rational grid. -/
def gridEnd : RationalGrid.Space false :=
  (exists_pair_ne (RationalGrid.Space false)).choose_spec.choose

theorem gridStart_ne : gridStart ≠ gridEnd :=
  (exists_pair_ne (RationalGrid.Space false)).choose_spec.choose_spec

/-- The web with rational grids as edges. -/
abbrev GridWeb (s : Set Bool) := Web gridStart gridEnd s

namespace GridWeb

private instance : PathConnectedSpace (RationalGrid.Space false) :=
  ⟨inferInstance, PathPreconnectedSpace.joined⟩

instance : T2Space (GridWeb s) := MetricGraph.t2Space gridStart_ne

instance : FunctionallyHausdorffSpace (GridWeb {true}) :=
  MetricGraph.functionallyHausdorffSpace gridStart_ne

instance : SemiregularSpace (GridWeb s) := MetricGraph.semiregularSpace gridStart_ne

instance : CountablyParacompactSpace (GridWeb s) :=
  MetricGraph.countablyParacompactSpace gridStart_ne

instance : FrechetUrysohnSpace (GridWeb s) :=
  (frechet_of_tendsto fun _ _ h ↦ web_exists_tendsto h).1

theorem fanTightness : FanTightness .one (GridWeb s) :=
  (frechet_of_tendsto fun _ _ h ↦ web_exists_tendsto h).2

instance : PathPreconnectedSpace (GridWeb s) :=
  MetricGraph.pathPreconnectedSpace gridStart_ne linked_univ

instance : LocallyPathConnectedSpace (GridWeb s) :=
  MetricGraph.locallyPathConnectedSpace gridStart_ne linked_local

instance : HasCountableDispersionSet (GridWeb s) :=
  MetricGraph.hasCountableDispersionSet countable_webEdges

theorem meagre : IsMeagre (univ : Set (GridWeb s)) :=
  MetricGraph.meagre gridStart_ne (RationalGrid.meagre false) countable_webEdges web_dense

theorem not_pseudocompactSpace : ¬PseudocompactSpace (GridWeb s) :=
  have := inner_nonempty gridStart_ne
  web_not_pseudocompactSpace

theorem not_regularSpace : ¬RegularSpace (GridWeb {true}) :=
  web_not_regularSpace (singleton_nonempty _)

theorem not_t25Space : ¬T25Space (GridWeb univ) := web_not_t25Space

end GridWeb

/-! ### Nets without paths as edges -/

/-- The first end of a net. -/
def netStart : SineContinuumNetwork.Space := (exists_pair_ne _).choose

/-- The second end of a net. -/
def netEnd : SineContinuumNetwork.Space :=
  (exists_pair_ne SineContinuumNetwork.Space).choose_spec.choose

theorem netStart_ne : netStart ≠ netEnd :=
  (exists_pair_ne SineContinuumNetwork.Space).choose_spec.choose_spec

/-- The web with locally connected nets without paths as edges. -/
abbrev NetWeb (s : Set Bool) := Web netStart netEnd s

namespace NetWeb

instance : T2Space (NetWeb s) := MetricGraph.t2Space netStart_ne

instance : FunctionallyHausdorffSpace (NetWeb {true}) :=
  MetricGraph.functionallyHausdorffSpace netStart_ne

instance : SemiregularSpace (NetWeb s) := MetricGraph.semiregularSpace netStart_ne

instance : CountablyParacompactSpace (NetWeb s) :=
  MetricGraph.countablyParacompactSpace netStart_ne

instance : FrechetUrysohnSpace (NetWeb s) :=
  (frechet_of_tendsto fun _ _ h ↦ web_exists_tendsto h).1

theorem fanTightness : FanTightness .one (NetWeb s) :=
  (frechet_of_tendsto fun _ _ h ↦ web_exists_tendsto h).2

instance : PreconnectedSpace (NetWeb s) := by
  refine MetricGraph.preconnectedSpace netStart_ne (x := pt true 0) fun C hC hx h ↦ ?_
  have hf (n : ℕ) : pt false n ∈ C := (h _ (webEdge (joins_pt 0 n) (by simp))).mp hx
  have ht (n : ℕ) : pt true n ∈ C := (h _ (webEdge (joins_pt n 0) (by simp))).mpr (hf 0)
  refine univ_subset_iff.mp (dense_isolated.closure_eq ▸ closure_minimal (insert_subset ?_ ?_) hC)
  · exact (h _ (webEdge joins_bot (by simp))).mpr hx
  · rintro _ ⟨⟨_ | _, n⟩, rfl⟩
    · exact hf n
    · exact ht n

instance : LocallyConnectedSpace (NetWeb s) :=
  MetricGraph.locallyConnectedSpace netStart_ne linked_local

instance : TotallyPathDisconnectedSpace (NetWeb s) := MetricGraph.totallyPathDisconnectedSpace

instance : HasCountableDispersionSet (NetWeb s) :=
  have := SineContinuumNetwork.hasCountableDispersionSet
  MetricGraph.hasCountableDispersionSet countable_webEdges

theorem meagre : IsMeagre (univ : Set (NetWeb s)) := by
  have hi : ¬HasIsolatedPoint SineContinuumNetwork.Space := by
    intro h
    obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
    have h := IsClopen.eq_univ ⟨isClosed_singleton, hx⟩ (singleton_nonempty x)
    obtain ⟨y, hy⟩ := exists_ne x
    exact hy (h ▸ mem_univ y : y ∈ ({x} : Set SineContinuumNetwork.Space))
  have := nowhereLocallyCompact_of_locallyConnected_pathless_noIsolated hi
  have : KCSpace SineContinuumNetwork.Space := ⟨fun _ h ↦ h.isClosed⟩
  exact MetricGraph.meagre netStart_ne meagre_of_sigmaCompact_kc_nowhere countable_webEdges
    web_dense

theorem not_pseudocompactSpace : ¬PseudocompactSpace (NetWeb s) :=
  have := inner_nonempty netStart_ne
  web_not_pseudocompactSpace

theorem not_regularSpace : ¬RegularSpace (NetWeb {true}) :=
  web_not_regularSpace (singleton_nonempty _)

theorem not_t25Space : ¬T25Space (NetWeb univ) := web_not_t25Space

end NetWeb

/-! ### The fan -/

/-- The pairs joined in the fan. -/
def FanJoins : GapSheets s ⊕ Unit → GapSheets s ⊕ Unit → Prop
  | .inl (pt _ _), .inr _ => True
  | .inl (edge a), .inr _ => a = ⊥
  | _, _ => False

/-- The edges of the fan. -/
def fanEdges (s : Set Bool) : Set (Edge (GapSheets s ⊕ Unit)) :=
  {i | FanJoins i.a.val i.b.val ∧ i.index = 0}

private theorem fanJoins_iff {x y : GapSheets s ⊕ Unit} : FanJoins x y ↔
    (∃ z ∈ (insert (edge ⊥) (range fun q : Bool × ℕ ↦ pt q.1 q.2) : Set (GapSheets s)),
      x = .inl z) ∧ y = .inr () := by
  rcases x with (⟨l, n⟩ | a | l) | u <;> rcases y with y | u' <;> simp [FanJoins]

private theorem fanEdge {x : GapSheets s}
    (hx : x ∈ insert (edge ⊥) (range fun q : Bool × ℕ ↦ pt q.1 q.2)) :
    Edge.mk' (Sum.inl_ne_inr : (.inl x : GapSheets s ⊕ Unit) ≠ .inr ()) ∈ fanEdges s :=
  ⟨fanJoins_iff.mpr ⟨⟨x, hx, rfl⟩, rfl⟩, rfl⟩

theorem countable_fanEdges : (fanEdges s).Countable := by
  have hD : (insert (.inr ()) (Sum.inl '' ends s) : Set (GapSheets s ⊕ Unit)).Countable :=
    (countable_ends.image _).insert _
  refine countable_of_ends hD fun i hi ↦ ?_
  obtain ⟨⟨z, hz, h⟩, h'⟩ := fanJoins_iff.mp hi.1
  refine ⟨h ▸ Or.inr ⟨z, ?_, rfl⟩, h' ▸ Or.inl rfl, hi.2⟩
  exact hz.elim (fun h ↦ Or.inr (Or.inl h)) Or.inl

private theorem sum_exists_tendsto (x : GapSheets s ⊕ Unit) (S : ℕ → Set (GapSheets s ⊕ Unit))
    (hS : ∀ n, x ∈ closure (S n)) :
    ∃ u : ℕ → GapSheets s ⊕ Unit, (∀ n, u n ∈ S n) ∧ Tendsto u atTop (𝓝 x) := by
  rcases x with x | ⟨⟩
  · have h (n : ℕ) : x ∈ closure (Sum.inl ⁻¹' S n) := by
      rw [← isOpenMap_inl.preimage_closure_eq_closure_preimage continuous_inl]
      exact hS n
    obtain ⟨u, hu, hx⟩ := GapSheets.exists_tendsto h
    exact ⟨_, hu, (continuous_inl.tendsto x).comp hx⟩
  · refine ⟨fun _ ↦ .inr (), fun n ↦ ?_, tendsto_const_nhds⟩
    obtain ⟨_, ⟨⟨⟩, rfl⟩, h⟩ := mem_closure_iff.mp (hS n) _ isOpen_range_inr ⟨(), rfl⟩
    exact h

private theorem fan_local (x : GapSheets s ⊕ Unit) : ∃ U ∈ 𝓝 x,
    ∀ i ∈ fanEdges s, ¬(i.a.val ∈ U ∧ i.b.val ∈ U) := by
  rcases x with x | u
  · refine ⟨_, isOpen_range_inl.mem_nhds ⟨x, rfl⟩, fun i hi h ↦ ?_⟩
    rw [(fanJoins_iff.mp hi.1).2] at h
    simp at h
  · refine ⟨_, isOpen_range_inr.mem_nhds ⟨u, rfl⟩, fun i hi h ↦ ?_⟩
    obtain ⟨⟨z, -, hz⟩, -⟩ := fanJoins_iff.mp hi.1
    rw [hz] at h
    simp at h

/-- A point of the sheets different from the dispersion point. -/
def leaf : KnasterKuratowskiSheets.Sheets := (exists_ne SheetWedge.center).choose

theorem leaf_ne : leaf ≠ SheetWedge.center := (exists_ne SheetWedge.center).choose_spec

/-- The isolated points and the least ordinal joined to one new point by copies of a meagre
biconnected space with a dispersion point. -/
abbrev Fan (s : Set Bool) := MetricGraph (fanEdges s) leaf SheetWedge.center

namespace Fan

instance : T2Space (Fan s) := MetricGraph.t2Space leaf_ne

instance : FunctionallyHausdorffSpace (Fan {true}) :=
  have : FunctionallyHausdorffSpace (GapSheets {true} ⊕ Unit) := inferInstance
  MetricGraph.functionallyHausdorffSpace leaf_ne

instance : SemiregularSpace (Fan s) := MetricGraph.semiregularSpace leaf_ne

instance : CountablyParacompactSpace (Fan s) :=
  MetricGraph.countablyParacompactSpace leaf_ne

private theorem exists_tendsto {y : Fan s} {S : ℕ → Set (Fan s)} (hS : ∀ n, y ∈ closure (S n)) :
    ∃ u : ℕ → Fan s, (∀ n, u n ∈ S n) ∧ Tendsto u atTop (𝓝 y) :=
  MetricGraph.exists_tendsto sum_exists_tendsto (fun x ↦ Or.inr ((fan_local x).imp fun _ h ↦
    ⟨h.1, fun i hi ha hb ↦ (h.2 i hi ⟨ha, hb⟩).elim⟩)) hS

instance : FrechetUrysohnSpace (Fan s) := (frechet_of_tendsto fun _ _ h ↦ exists_tendsto h).1

theorem fanTightness : FanTightness .one (Fan s) :=
  (frechet_of_tendsto fun _ _ h ↦ exists_tendsto h).2

instance : SeparableSpace (Fan s) := MetricGraph.separableSpace countable_fanEdges

instance hasDispersionPoint : HasDispersionPoint (Fan s) where
  toPreconnectedSpace := by
    refine MetricGraph.preconnectedSpace leaf_ne (x := .inr ()) fun C hC hx h ↦ ?_
    refine eq_univ_of_forall fun z ↦ ?_
    rcases z with z | ⟨⟩
    · have hd : closure _ = univ := (dense_isolated (s := s)).closure_eq
      have : closure _ ⊆ Sum.inl ⁻¹' C := closure_minimal
        (fun y hy ↦ (h _ (fanEdge hy)).mpr hx) (hC.preimage continuous_inl)
      exact this (hd ▸ mem_univ z)
    · exact hx
  exists_point := by
    refine ⟨v (.inr ()), MetricGraph.isTotallyDisconnected_compl leaf_ne ?_
      (fun i hi ↦ (fanJoins_iff.mp hi.1).2) (fun i hi ↦ ?_) fun i hi j hj h ↦ ?_⟩
    · exact KnasterKuratowskiSheets.hasDispersionPoint.exists_point.choose_spec
    · obtain ⟨⟨z, hz, h⟩, -⟩ := fanJoins_iff.mp hi.1
      rw [h, ← image_singleton]
      refine isOpenMap_inl _ ?_
      rcases hz with rfl | ⟨⟨l, n⟩, rfl⟩
      · exact isClopen_edge_bot.isOpen
      · exact isOpen_pt l n
    · have h' := (fanJoins_iff.mp hi.1).2.trans (fanJoins_iff.mp hj.1).2.symm
      obtain ⟨a, b, _, k⟩ := i
      obtain ⟨a', b', _, k'⟩ := j
      obtain rfl : a = a' := Subtype.ext h
      obtain rfl : b = b' := Subtype.ext h'
      obtain rfl : k = 0 := hi.2
      obtain rfl : k' = 0 := hj.2
      rfl

theorem meagre : IsMeagre (univ : Set (Fan s)) := by
  refine MetricGraph.meagre leaf_ne SheetWedge.firstCategory countable_fanEdges ?_
  refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_
  rcases x with x | ⟨⟩
  · obtain ⟨y, hy, hy'⟩ := (dense_isolated (s := s)).inter_open_nonempty _
      (hU.preimage continuous_inl) ⟨x, hx⟩
    exact ⟨_, hy, _, fanEdge hy', Or.inl rfl⟩
  · exact ⟨_, hx, _, fanEdge (Or.inl rfl), Or.inr rfl⟩

theorem not_pseudocompactSpace : ¬PseudocompactSpace (Fan s) := by
  have := inner_nonempty leaf_ne
  refine MetricGraph.not_pseudocompactSpace (i := fun n ↦
    ⟨_, fanEdge (Or.inr ⟨(true, n), rfl⟩)⟩) (fun m n h ↦ ?_)
    fun x ↦ (fan_local x).imp fun U h ↦ ⟨h.1, fun n ↦ h.2 _ (fanEdge (Or.inr ⟨(true, n), rfl⟩))⟩
  have h1 : (.inl (pt true m) : GapSheets s ⊕ Unit) = .inl (pt true n) :=
    congrArg (fun i : fanEdges s ↦ i.val.a.val) h
  exact (pt.inj (Sum.inl.inj h1)).2

private theorem isClosedEmbedding_inl :
    IsClosedEmbedding (v ∘ Sum.inl : GapSheets s → Fan s) :=
  MetricGraph.isClosedEmbedding_v.comp .inl

theorem not_regularSpace : ¬RegularSpace (Fan {true}) := fun h ↦
  have := h
  GapSheets.not_regularSpace (singleton_nonempty _)
    (isClosedEmbedding_inl (s := {true})).isInducing.regularSpace

theorem not_t25Space : ¬T25Space (Fan univ) := fun _ ↦
  GapSheets.not_t25Space (.of_injective_continuous isClosedEmbedding_inl.injective
    isClosedEmbedding_inl.continuous)

end Fan

end TopologyByExample.GapSheets
