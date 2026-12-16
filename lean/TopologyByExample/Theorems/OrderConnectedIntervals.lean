/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Topology.Order.IntermediateValue
public import TopologyByExample.Theorems.MapConsequences
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Connected intervals and arcs in linearly ordered spaces

Let `X` be a linear order with its order topology.

* `TopologyByExample.isPreconnected_Icc_or_exists_isClopen`: for `x < y`, either the interval
  `[x, y]` is connected or a clopen lower set contains `x` and not `y`. Consequently a totally
  disconnected linearly ordered space is totally separated
  (`TopologyByExample.totallySeparatedSpace_of_orderTopology`).
* `TopologyByExample.not_isMeagre_univ_of_isPreconnected_Icc`: if some `[x, y]` with `x < y` is
  connected, then `X` is not meagre in itself. The proof is the nested interval argument, with
  connectedness of `[x, y]` standing in for completeness. Consequently a linearly ordered space
  that is meagre in itself is totally separated
  (`TopologyByExample.totallySeparatedSpace_of_isMeagre_univ`).
  In particular a nonempty connected linearly ordered space is of the second category in itself
  (`TopologyByExample.not_isMeagre_univ_of_preconnectedSpace`).
* `TopologyByExample.totallyPathDisconnectedSpace_of_rigidSpace`: a rigid linearly ordered space
  is totally path disconnected. An arc in `X` is a strictly monotone image of the unit interval,
  so it is an order interval `[a, b]`; reparametrising it by `t ↦ t ^ 2` and fixing every other
  point is a strictly increasing bijection of `X`, hence a homeomorphism other than the identity.

These are standard facts about ordered spaces.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
The corollary `not_isMeagre_univ_of_preconnectedSpace` was added by Claude Opus 5.5 (Anthropic's
AI model) working under the direction of David R. MacIver, who reviews it and is responsible for
it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

universe u

variable {X : Type u} [LinearOrder X] [TopologicalSpace X] [OrderTopology X]

/-! ### Clopen cuts -/

/-- If two disjoint open sets cover `[p, q]`, the first containing `p` and the second `q`, then a
clopen lower set contains `p` and not `q`. -/
theorem exists_isClopen_isLowerSet_of_cover {p q : X} {u v : Set X} (hu : IsOpen u)
    (hv : IsOpen v) (hcov : Icc p q ⊆ u ∪ v) (hdisj : ∀ z ∈ Icc p q, z ∈ u → z ∉ v)
    (hpq : p < q) (hp : p ∈ u) (hq : q ∈ v) :
    ∃ C : Set X, IsClopen C ∧ IsLowerSet C ∧ p ∈ C ∧ q ∉ C := by
  let C : Set X := {z | z < p ∨ (z ≤ q ∧ Icc p z ⊆ u)}
  have hlow : IsLowerSet C := by
    intro z w hwz hz
    rcases lt_or_ge w p with hwp | hpw
    · exact Or.inl hwp
    · rcases hz with hz | ⟨hzq, hzu⟩
      · exact absurd (hpw.trans_lt (hwz.trans_lt hz)) (lt_irrefl _)
      · exact Or.inr ⟨hwz.trans hzq, (Icc_subset_Icc_right hwz).trans hzu⟩
  have hpC : p ∈ C := Or.inr ⟨hpq.le, by simpa using hp⟩
  have hqC : q ∉ C := by
    rintro (h | ⟨-, h⟩)
    · exact lt_asymm h hpq
    · exact hdisj q (right_mem_Icc.2 hpq.le) (h (right_mem_Icc.2 hpq.le)) hq
  have hopen : IsOpen C := by
    refine isOpen_iff_mem_nhds.2 fun z hz ↦ ?_
    rcases lt_or_ge z p with hzp | hpz
    · exact mem_of_superset (Iio_mem_nhds hzp) fun w hw ↦ Or.inl hw
    · rcases hz with hz | ⟨hzq, hzu⟩
      · exact absurd (hpz.trans_lt hz) (lt_irrefl _)
      · have hzu' : z ∈ u := hzu (right_mem_Icc.2 hpz)
        have hzq' : z < q := lt_of_le_of_ne hzq fun h ↦ hdisj z ⟨hpz, hzq⟩ hzu' (h ▸ hq)
        obtain ⟨d, hzd, hd⟩ := exists_Ico_subset_of_mem_nhds (hu.mem_nhds hzu') ⟨q, hzq'⟩
        refine mem_of_superset (Iio_mem_nhds (lt_min hzd hzq')) fun w hw ↦ ?_
        have hwd : w < d := lt_of_lt_of_le hw (min_le_left _ _)
        have hwq : w < q := lt_of_lt_of_le hw (min_le_right _ _)
        refine Or.inr ⟨hwq.le, fun t ht ↦ ?_⟩
        rcases le_or_gt t z with htz | hzt
        · exact hzu ⟨ht.1, htz⟩
        · exact hd ⟨hzt.le, ht.2.trans_lt hwd⟩
  have hclosed : IsClosed C := by
    refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun z hz ↦ ?_)
    have hpz : p ≤ z := not_lt.1 fun h ↦ hz (Or.inl h)
    rcases lt_or_ge q z with hqz | hzq
    · refine mem_of_superset (Ioi_mem_nhds hqz) fun w hw ↦ ?_
      rintro (h | ⟨h, -⟩)
      · exact lt_asymm h (hpq.trans hw)
      · exact not_le_of_gt hw h
    · have hnot : ¬ Icc p z ⊆ u := fun h ↦ hz (Or.inr ⟨hzq, h⟩)
      obtain ⟨w, hw, hwu⟩ := not_subset.1 hnot
      have hwv : w ∈ v := (hcov ⟨hw.1, hw.2.trans hzq⟩).resolve_left hwu
      have hpw : p < w := lt_of_le_of_ne hw.1 fun h ↦ hwu (h ▸ hp)
      rcases lt_or_eq_of_le hw.2 with hwz | rfl
      · refine mem_of_superset (Ioi_mem_nhds hwz) fun t ht ↦ ?_
        rintro (h | ⟨-, h⟩)
        · exact lt_asymm h (hpw.trans ht)
        · exact hwu (h ⟨hpw.le, le_of_lt ht⟩)
      · obtain ⟨c, hcw, hc⟩ := exists_Ioc_subset_of_mem_nhds (hv.mem_nhds hwv) ⟨p, hpw⟩
        refine mem_of_superset (Ioi_mem_nhds (max_lt hcw hpw)) fun t ht ↦ ?_
        have hct : c < t := lt_of_le_of_lt (le_max_left _ _) ht
        have hpt : p < t := lt_of_le_of_lt (le_max_right _ _) ht
        rintro (h | ⟨htq, h⟩)
        · exact lt_asymm h hpt
        · rcases le_or_gt t w with htw | hwt
          · exact hdisj t ⟨hpt.le, htq⟩ (h (right_mem_Icc.2 hpt.le)) (hc ⟨hct, htw⟩)
          · exact hwu (h ⟨hpw.le, hwt.le⟩)
  exact ⟨C, ⟨hclosed, hopen⟩, hlow, hpC, hqC⟩

/-- In a linearly ordered space, either `[x, y]` is connected or a clopen set contains `x` and
not `y`. -/
theorem isPreconnected_Icc_or_exists_isClopen (x y : X) :
    IsPreconnected (Icc x y) ∨ ∃ C : Set X, IsClopen C ∧ x ∈ C ∧ y ∉ C := by
  by_cases h : IsPreconnected (Icc x y)
  · exact Or.inl h
  refine Or.inr ?_
  simp only [IsPreconnected, not_forall] at h
  obtain ⟨u, v, hu, hv, hcov, ⟨p, hp, hpu⟩, ⟨q, hq, hqv⟩, hne⟩ := h
  have hdisj : ∀ z ∈ Icc x y, z ∈ u → z ∉ v := fun z hz hzu hzv ↦ hne ⟨z, hz, hzu, hzv⟩
  rcases lt_trichotomy p q with hpq | rfl | hqp
  · obtain ⟨C, hC, hlow, hpC, hqC⟩ := exists_isClopen_isLowerSet_of_cover hu hv
      ((Icc_subset_Icc hp.1 hq.2).trans hcov)
      (fun z hz ↦ hdisj z (Icc_subset_Icc hp.1 hq.2 hz)) hpq hpu hqv
    exact ⟨C, hC, hlow hp.1 hpC, fun h ↦ hqC (hlow hq.2 h)⟩
  · exact absurd hqv (hdisj p hp hpu)
  · obtain ⟨C, hC, hlow, hqC, hpC⟩ := exists_isClopen_isLowerSet_of_cover hv hu
      ((Icc_subset_Icc hq.1 hp.2).trans (union_comm u v ▸ hcov))
      (fun z hz hzv hzu ↦ hdisj z (Icc_subset_Icc hq.1 hp.2 hz) hzu hzv) hqp hqv hpu
    exact ⟨C, hC, hlow hq.1 hqC, fun h ↦ hpC (hlow hp.2 h)⟩

/-- A linearly ordered space in which no interval `[x, y]` with `x < y` is connected is totally
separated. -/
theorem totallySeparatedSpace_of_forall_not_isPreconnected_Icc
    (h : ∀ x y : X, x < y → ¬ IsPreconnected (Icc x y)) : TotallySeparatedSpace X := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun a b hab ↦ ?_
  rcases hab.lt_or_gt with hab | hab
  · obtain ⟨C, hC, ha, hb⟩ := (isPreconnected_Icc_or_exists_isClopen a b).resolve_left (h a b hab)
    exact ⟨C, hC, ha, hb⟩
  · obtain ⟨C, hC, hb, ha⟩ := (isPreconnected_Icc_or_exists_isClopen b a).resolve_left (h b a hab)
    exact ⟨Cᶜ, hC.compl, ha, fun h ↦ h hb⟩

/-- A totally disconnected linearly ordered space is totally separated. -/
theorem totallySeparatedSpace_of_orderTopology [TotallyDisconnectedSpace X] :
    TotallySeparatedSpace X :=
  totallySeparatedSpace_of_forall_not_isPreconnected_Icc fun _ _ hxy h ↦
    hxy.ne (h.subsingleton (left_mem_Icc.2 hxy.le) (right_mem_Icc.2 hxy.le))

/-! ### A connected interval is not meagre -/

/-- A connected interval of a linearly ordered space is densely ordered. -/
theorem nonempty_Ioo_of_isPreconnected_Icc {x y c d : X} (h : IsPreconnected (Icc x y))
    (hc : x ≤ c) (hcd : c < d) (hd : d ≤ y) : (Ioo c d).Nonempty := by
  obtain ⟨z, -, hzd, hcz⟩ := h (Iio d) (Ioi c) isOpen_Iio isOpen_Ioi
    (fun z _ ↦ (lt_or_ge z d).imp id fun hdz ↦ hcd.trans_le hdz)
    ⟨c, ⟨hc, hcd.le.trans hd⟩, hcd⟩ ⟨d, ⟨hc.trans hcd.le, hd⟩, hcd⟩
  exact ⟨z, hcz, hzd⟩

/-- Inside a connected interval, a dense open set contains a closed subinterval of any open
subinterval. -/
theorem exists_Icc_subset_of_dense {x y c d : X} (h : IsPreconnected (Icc x y)) {G : Set X}
    (hGo : IsOpen G) (hGd : Dense G) (hc : x ≤ c) (hcd : c < d) (hd : d ≤ y) :
    ∃ c' d', c < c' ∧ c' < d' ∧ d' < d ∧ Icc c' d' ⊆ G := by
  obtain ⟨z, hz, hzG⟩ := hGd.inter_open_nonempty (Ioo c d) isOpen_Ioo
    (nonempty_Ioo_of_isPreconnected_Icc h hc hcd hd)
  obtain ⟨e, hze, he⟩ := exists_Ico_subset_of_mem_nhds (hGo.mem_nhds hzG) ⟨d, hz.2⟩
  have hze' : z < min e d := lt_min hze hz.2
  have hxz : x ≤ z := hc.trans hz.1.le
  have hed : min e d ≤ y := (min_le_right _ _).trans hd
  obtain ⟨c', hc'⟩ := nonempty_Ioo_of_isPreconnected_Icc h hxz hze' hed
  obtain ⟨d', hd'⟩ := nonempty_Ioo_of_isPreconnected_Icc h (hxz.trans hc'.1.le) hc'.2 hed
  refine ⟨c', d', hz.1.trans hc'.1, hd'.1, hd'.2.trans_le (min_le_right _ _), fun t ht ↦ ?_⟩
  exact he ⟨hc'.1.le.trans ht.1, ht.2.trans_lt (hd'.2.trans_le (min_le_left _ _))⟩

/-- A connected interval `[x, y]` with `x < y` meets the intersection of any sequence of dense
open sets. -/
theorem exists_mem_iInter_of_isPreconnected_Icc {x y : X} (hxy : x < y)
    (h : IsPreconnected (Icc x y)) (G : ℕ → Set X) (hGo : ∀ n, IsOpen (G n))
    (hGd : ∀ n, Dense (G n)) : ∃ z, ∀ n, z ∈ G n := by
  classical
  let S := {p : X × X // x ≤ p.1 ∧ p.1 < p.2 ∧ p.2 ≤ y}
  have step : ∀ (n : ℕ) (s : S),
      ∃ t : S, s.val.1 < t.val.1 ∧ t.val.2 < s.val.2 ∧ Icc t.val.1 t.val.2 ⊆ G n := by
    rintro n ⟨⟨c, d⟩, hc, hcd, hd⟩
    obtain ⟨c', d', h1, h2, h3, h4⟩ := exists_Icc_subset_of_dense h (hGo n) (hGd n) hc hcd hd
    exact ⟨⟨(c', d'), hc.trans h1.le, h2, h3.le.trans hd⟩, h1, h3, h4⟩
  choose next hnext using step
  let s : ℕ → S := fun n ↦ Nat.rec ⟨(x, y), le_rfl, hxy, le_rfl⟩ (fun k t ↦ next k t) n
  let c : ℕ → X := fun n ↦ (s n).val.1
  let d : ℕ → X := fun n ↦ (s n).val.2
  have hs : ∀ n, c n < c (n + 1) ∧ d (n + 1) < d n ∧ Icc (c (n + 1)) (d (n + 1)) ⊆ G n :=
    fun n ↦ hnext n (s n)
  have hcd : ∀ n, c n < d n := fun n ↦ (s n).property.2.1
  have hcm : Monotone c := monotone_nat_of_le_succ fun n ↦ (hs n).1.le
  have hdm : Antitone d := antitone_nat_of_succ_le fun n ↦ (hs n).2.1.le
  have hlt : ∀ n m, c n < d m := fun n m ↦
    (hcm (le_max_left n m)).trans_lt ((hcd _).trans_le (hdm (le_max_right n m)))
  have hex : ∃ z, ∀ n, c n ≤ z ∧ z ≤ d n := by
    by_contra hno
    push Not at hno
    obtain ⟨z, -, hzu, hzv⟩ := h (⋃ n, Iio (c n)) (⋃ n, Ioi (d n))
      (isOpen_iUnion fun _ ↦ isOpen_Iio) (isOpen_iUnion fun _ ↦ isOpen_Ioi)
      (fun z _ ↦ by
        obtain ⟨n, hn⟩ := hno z
        rcases lt_or_ge z (c n) with hz | hz
        · exact Or.inl (mem_iUnion.2 ⟨n, hz⟩)
        · exact Or.inr (mem_iUnion.2 ⟨n, hn hz⟩))
      ⟨x, left_mem_Icc.2 hxy.le,
        mem_iUnion.2 ⟨1, lt_of_le_of_lt (s 0).property.1 (hs 0).1⟩⟩
      ⟨y, right_mem_Icc.2 hxy.le,
        mem_iUnion.2 ⟨1, lt_of_lt_of_le (hs 0).2.1 (s 0).property.2.2⟩⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 hzu
    obtain ⟨m, hm⟩ := mem_iUnion.1 hzv
    exact lt_asymm (hlt n m) ((mem_Ioi.1 hm).trans (mem_Iio.1 hn))
  obtain ⟨z, hz⟩ := hex
  exact ⟨z, fun n ↦ (hs n).2.2 ⟨(hz (n + 1)).1, (hz (n + 1)).2⟩⟩

/-- A linearly ordered space with a connected interval `[x, y]`, `x < y`, is not meagre in
itself. -/
theorem not_isMeagre_univ_of_isPreconnected_Icc {x y : X} (hxy : x < y)
    (h : IsPreconnected (Icc x y)) : ¬ IsMeagre (univ : Set X) := by
  intro hm
  obtain ⟨S, hSo, hSd, hSc, hS⟩ := mem_residual_iff.1 hm
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact hS (mem_sInter.2 fun t ht ↦ absurd ht (notMem_empty t)) (mem_univ x)
  · obtain ⟨G, rfl⟩ := hSc.exists_eq_range hne
    obtain ⟨z, hz⟩ := exists_mem_iInter_of_isPreconnected_Icc hxy h G
      (fun n ↦ hSo _ (mem_range_self n)) (fun n ↦ hSd _ (mem_range_self n))
    exact hS (mem_sInter.2 fun t ⟨n, hn⟩ ↦ hn ▸ hz n) (mem_univ z)

/-- A linearly ordered space that is meagre in itself is totally separated. -/
theorem totallySeparatedSpace_of_isMeagre_univ (h : IsMeagre (univ : Set X)) :
    TotallySeparatedSpace X :=
  totallySeparatedSpace_of_forall_not_isPreconnected_Icc fun _ _ hxy hc ↦
    not_isMeagre_univ_of_isPreconnected_Icc hxy hc h

/-- A nonempty connected linearly ordered space is of the second category in itself. If it were
meagre it would be totally separated, hence a single point, and a point of a one-point space lies
in no nowhere dense set. -/
theorem not_isMeagre_univ_of_preconnectedSpace [PreconnectedSpace X] [Nonempty X] :
    ¬IsMeagre (univ : Set X) := by
  intro h
  have := totallySeparatedSpace_of_isMeagre_univ h
  have := subsingleton_of_preconnected_totallyDisconnected (α := X)
  obtain ⟨x⟩ := ‹Nonempty X›
  rw [isMeagre_iff_countable_union_isNowhereDense] at h
  obtain ⟨S, hS, -, hsub⟩ := h
  obtain ⟨t, htS, hxt⟩ := mem_sUnion.1 (hsub (mem_univ x))
  have ht : t = univ := eq_univ_of_forall fun y ↦ Subsingleton.elim x y ▸ hxt
  have hint : interior (closure t) = ∅ := hS t htS
  rw [ht, closure_univ, interior_univ] at hint
  exact (univ_nonempty.ne_empty hint)

/-! ### Arcs and rigidity -/

/-- Squaring, as a self-map of the unit interval. -/
def unitIntervalSq (t : unitInterval) : unitInterval :=
  ⟨(t : ℝ) ^ 2, pow_nonneg t.property.1 2, pow_le_one₀ t.property.1 t.property.2⟩

theorem strictMono_unitIntervalSq : StrictMono unitIntervalSq := fun s _ hst ↦
  Subtype.mk_lt_mk.2 (pow_lt_pow_left₀ (Subtype.coe_lt_coe.2 hst) s.property.1 two_ne_zero)

theorem surjective_unitIntervalSq : Function.Surjective unitIntervalSq := fun s ↦
  ⟨⟨√(s : ℝ), Real.sqrt_nonneg _, Real.sqrt_le_one.2 s.property.2⟩,
    Subtype.ext (Real.sq_sqrt s.property.1)⟩

/-- A linearly ordered space containing a strictly monotone continuous image of the unit
interval has a homeomorphism other than the identity. -/
theorem exists_homeomorph_ne_refl_of_strictMono {g : unitInterval → X} (hg : Continuous g)
    (hm : StrictMono g) : ∃ h : X ≃ₜ X, h ≠ Homeomorph.refl X := by
  classical
  have hrange : range g = Icc (g 0) (g 1) := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨t, rfl⟩
      exact ⟨hm.monotone unitInterval.nonneg', hm.monotone unitInterval.le_one'⟩
    · exact (isPreconnected_range hg).Icc_subset (mem_range_self 0) (mem_range_self 1)
  let k : X → X := fun z ↦
    if hz : z ∈ range g then g (unitIntervalSq (Classical.choose hz)) else z
  have hk : ∀ t, k (g t) = g (unitIntervalSq t) := by
    intro t
    have hmem : g t ∈ range g := mem_range_self t
    have hch : Classical.choose hmem = t := hm.injective (Classical.choose_spec hmem)
    simp only [k, hmem, ↓reduceDIte, hch]
  have hk' : ∀ z, z ∉ range g → k z = z := fun z hz ↦ by simp only [k, hz, ↓reduceDIte]
  have hin : ∀ t, g 0 ≤ g t ∧ g t ≤ g 1 := fun t ↦
    ⟨hm.monotone unitInterval.nonneg', hm.monotone unitInterval.le_one'⟩
  have hkm : StrictMono k := by
    intro z w hzw
    by_cases hz : z ∈ range g <;> by_cases hw : w ∈ range g
    · obtain ⟨s, rfl⟩ := hz
      obtain ⟨t, rfl⟩ := hw
      rw [hk, hk]
      exact hm (strictMono_unitIntervalSq (hm.lt_iff_lt.1 hzw))
    · obtain ⟨s, rfl⟩ := hz
      rw [hk, hk' w hw]
      have hbw : g 1 < w := by
        by_contra hcon
        exact hw (hrange ▸ ⟨(hin s).1.trans hzw.le, not_lt.1 hcon⟩)
      exact (hin _).2.trans_lt hbw
    · obtain ⟨t, rfl⟩ := hw
      rw [hk, hk' z hz]
      have hza : z < g 0 := by
        by_contra hcon
        exact hz (hrange ▸ ⟨not_lt.1 hcon, hzw.le.trans (hin t).2⟩)
      exact hza.trans_le (hin _).1
    · rwa [hk' z hz, hk' w hw]
  have hks : Function.Surjective k := by
    intro w
    by_cases hw : w ∈ range g
    · obtain ⟨t, rfl⟩ := hw
      obtain ⟨s, rfl⟩ := surjective_unitIntervalSq t
      exact ⟨g s, hk s⟩
    · exact ⟨w, hk' w hw⟩
  let e : X ≃o X := hkm.orderIsoOfSurjective k hks
  refine ⟨e.toHomeomorph, fun he ↦ ?_⟩
  let m : unitInterval := ⟨1 / 2, by norm_num, by norm_num⟩
  have h1 : e.toHomeomorph (g m) = g m := by rw [he]; rfl
  have h2 : e.toHomeomorph (g m) = g (unitIntervalSq m) := hk m
  have h3 : unitIntervalSq m = m := hm.injective (h2.symm.trans h1)
  have h4 : ((1 : ℝ) / 2) ^ 2 = 1 / 2 := congrArg Subtype.val h3
  norm_num at h4

/-- A rigid linearly ordered space is totally path disconnected. -/
theorem totallyPathDisconnectedSpace_of_rigidSpace [RigidSpace X] :
    TotallyPathDisconnectedSpace X := by
  by_contra hn
  obtain ⟨f, hf⟩ := MapConsequences.closedArc hn
  have key : ∃ g : unitInterval → X, Continuous g ∧ StrictMono g := by
    rcases hf.continuous.strictMono_of_inj hf.injective with hm | ha
    · exact ⟨f, hf.continuous, hm⟩
    · exact ⟨f ∘ unitInterval.symm, hf.continuous.comp unitInterval.continuous_symm,
        ha.comp unitInterval.strictAnti_symm⟩
  obtain ⟨g, hg, hm⟩ := key
  obtain ⟨h, hh⟩ := exists_homeomorph_ne_refl_of_strictMono hg hm
  exact hh (RigidSpace.out h)

end TopologyByExample
