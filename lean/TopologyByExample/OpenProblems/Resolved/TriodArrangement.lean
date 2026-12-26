/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TriodComponents
public import TopologyByExample.OpenProblems.Resolved.ComponentOrder
import Mathlib.Topology.ClopenBox

/-!
# Compact spaces which are cleavable over the simple triod

Let `X` be a compact metrizable space which is cleavable over the simple triod. Every component of
`X` is a point, an arc or a simple triod. Suppose that all the bad points, that is, the centres of
the triods and the inner points of arcs which are limits of points outside of the arc, belong to
one component. We show that the other components can be arranged along a line, that the complement
of a component can be divided into three parts, and how to combine these to a map to the triod.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.TriodCleavable

/-! ### Dividing the complement of a component -/

section Parts

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

theorem exists_isClopen_separating {x y : X} (h : y ∉ connectedComponent x) :
    ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ y ∉ V := by
  rw [connectedComponent_eq_iInter_isClopen, mem_iInter] at h
  push Not at h
  obtain ⟨V, hV⟩ := h
  exact ⟨V.val, V.property.1, V.property.2, hV⟩

theorem exists_isClopen_disjoint {p : X} {Q : Set X} (hQ : IsClosed Q)
    (h : Disjoint (connectedComponent p) Q) :
    ∃ G : Set X, IsClopen G ∧ connectedComponent p ⊆ G ∧ Disjoint G Q := by
  choose V hV hpV hVx using fun x : Q ↦ exists_isClopen_separating
    (x := p) (y := x.val) fun hx ↦ h.le_bot ⟨hx, x.property⟩
  obtain ⟨t, ht⟩ := hQ.isCompact.elim_finite_subcover (fun x : Q ↦ (V x)ᶜ)
    (fun x ↦ (hV x).compl.isOpen) fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, hVx ⟨x, hx⟩⟩
  refine ⟨⋂ x ∈ t, V x, t.finite_toSet.isClopen_biInter fun x _ ↦ hV x,
    subset_iInter₂ fun x _ ↦ (hV x).connectedComponent_subset (hpV x),
    Set.disjoint_left.2 fun x hx hxQ ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (ht hxQ)
  exact hxy (mem_iInter₂.1 hx y hy)

/-- The complement of the set `K` is divided into three open sets, each of which has at most one
prescribed limit point in `K`. -/
structure Parts (K : Set X) (d : Fin 3 → X) (U : Fin 3 → Set X) : Prop where
  /-- The parts are open. -/
  isOpen : ∀ i, IsOpen (U i)
  /-- The parts are disjoint. -/
  disj : ∀ i j x, x ∈ U i → x ∈ U j → i = j
  /-- The parts cover the complement. -/
  cover : ∀ x, x ∉ K ↔ ∃ i, x ∈ U i
  /-- The limit points. -/
  limit : ∀ i, ∀ x ∈ K, x ∈ closure (U i) → x = d i

theorem exists_parts {p : X} (d : Fin 3 → X) (O : Fin 3 → Set X) (hO : ∀ i, IsOpen (O i))
    (hd : ∀ i j x, x ∈ O i → x ∈ O j → i = j)
    (h : ∀ x ∈ connectedComponent p, x ∈ closure (connectedComponent p)ᶜ →
      ∃ i, x = d i ∧ x ∈ O i) :
    ∃ U, Parts (connectedComponent p) d U := by
  classical
  obtain ⟨G, hG, hpG, hGQ⟩ := exists_isClopen_disjoint (p := p)
    (Q := closure (connectedComponent p)ᶜ \ ⋃ i, O i)
    (isClosed_closure.sdiff (isOpen_iUnion hO)) (Set.disjoint_left.2 fun x hx hx' ↦ by
      obtain ⟨i, -, hi⟩ := h x hx hx'.1
      exact hx'.2 (mem_iUnion.2 ⟨i, hi⟩))
  have hK : IsClosed (connectedComponent p) := isClosed_connectedComponent
  refine ⟨fun i ↦ {x | x ∈ G ∧ x ∉ connectedComponent p ∧ x ∈ O i ∨ x ∉ G ∧ i = 0}, ?_, ?_, ?_, ?_⟩
  · intro i
    have h1 : IsOpen {x | x ∈ G ∧ x ∉ connectedComponent p ∧ x ∈ O i} :=
      hG.isOpen.inter (hK.isOpen_compl.inter (hO i))
    by_cases hi : i = 0
    · convert h1.union hG.compl.isOpen using 1
      ext x
      simp only [hi, and_true]
      rfl
    · simpa only [hi, and_false, or_false] using h1
  · rintro i j x (hi | hi) (hj | hj)
    · exact hd i j x hi.2.2 hj.2.2
    · exact (hj.1 hi.1).elim
    · exact (hi.1 hj.1).elim
    · exact hi.2.trans hj.2.symm
  · intro x
    constructor
    · intro hx
      by_cases hxG : x ∈ G
      · by_contra! hc
        refine hGQ.le_bot ⟨hxG, subset_closure hx, fun hxO ↦ ?_⟩
        obtain ⟨i, hi⟩ := mem_iUnion.1 hxO
        exact hc i (.inl ⟨hxG, hx, hi⟩)
      · exact ⟨0, .inr ⟨hxG, rfl⟩⟩
    · rintro ⟨i, hi | hi⟩
      · exact hi.2.1
      · exact fun hx ↦ hi.1 (hpG hx)
  · intro i x hx hxU
    have h1 : x ∈ closure (connectedComponent p)ᶜ := by
      refine closure_mono ?_ hxU
      rintro y (hy | hy)
      · exact hy.2.1
      · exact fun h' ↦ hy.1 (hpG h')
    obtain ⟨j, hj, hjO⟩ := h x hx h1
    obtain ⟨y, ⟨hyG, hyO⟩, hy⟩ := mem_closure_iff_nhds.1 hxU _
      (inter_mem (hG.isOpen.mem_nhds (hpG hx)) ((hO j).mem_nhds hjO))
    rcases hy with hy | hy
    · rw [hd i j y hy.2.2 hyO]
      exact hj
    · exact (hy.1 hyG).elim

omit [CompactSpace X] [T2Space X] in
/-- Gluing continuous functions on the set `K` and on the parts of the complement. -/
theorem Parts.continuous {Y : Type} [TopologicalSpace Y] {K : Set X} {d : Fin 3 → X}
    {U : Fin 3 → Set X} (hU : Parts K d U) {F g : X → Y} {ψ : Fin 3 → X → Y} (hg : Continuous g)
    (hψ : ∀ i, Continuous (ψ i)) (hF : ∀ x ∈ K, F x = g x) (hF' : ∀ i, ∀ x ∈ U i, F x = ψ i x)
    (hd : ∀ i, ψ i (d i) = g (d i)) : Continuous F := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  by_cases hx : x ∈ K
  · have h1 : (𝓝 x) = 𝓝[K] x ⊔ ⨆ i, 𝓝[U i] x := by
      rw [← nhdsWithin_iUnion, ← nhdsWithin_union, ← nhdsWithin_univ]
      congr 1
      refine (eq_univ_of_forall fun y ↦ ?_).symm
      by_cases hy : y ∈ K
      · exact .inl hy
      · exact .inr (mem_iUnion.2 ((hU.cover y).1 hy))
    rw [ContinuousAt, h1, tendsto_sup, tendsto_iSup]
    refine ⟨?_, fun i ↦ ?_⟩
    · rw [hF x hx]
      exact (hg.continuousAt.mono_left nhdsWithin_le_nhds).congr'
        (eventually_nhdsWithin_of_forall fun y hy ↦ (hF y hy).symm)
    · by_cases hi : x ∈ closure (U i)
      · have h2 := hU.limit i x hx hi
        rw [hF x hx, h2, ← hd i, ← h2]
        exact ((hψ i).continuousAt.mono_left nhdsWithin_le_nhds).congr'
          (eventually_nhdsWithin_of_forall fun y hy ↦ (hF' i y hy).symm)
      · rw [notMem_closure_iff_nhdsWithin_eq_bot.1 hi]
        exact tendsto_bot
  · obtain ⟨i, hi⟩ := (hU.cover x).1 hx
    refine (hψ i).continuousAt.congr ?_
    filter_upwards [(hU.isOpen i).mem_nhds hi] with y hy using (hF' i y hy).symm

open ComponentOrder

/-- A component on which there is a coordinate, and which meets the closure of its complement at
most in the two end-points, has a left part and a right part. -/
theorem exists_split {p : X} {g : X → ℝ} (hg : Continuous g)
    (hi : InjOn g (connectedComponent p)) (hnt : (connectedComponent p).Nontrivial)
    (h : ∀ x ∈ connectedComponent p, x ∈ closure (connectedComponent p)ᶜ →
      (∀ y ∈ connectedComponent p, g x ≤ g y) ∨ ∀ y ∈ connectedComponent p, g y ≤ g x) :
    ∃ D : Split X, D.K = connectedComponent p ∧ InjOn D.φ D.K := by
  classical
  have hK : IsCompact (connectedComponent p) := isClosed_connectedComponent.isCompact
  obtain ⟨lo, hlo, hlo'⟩ := hK.exists_isMinOn hnt.nonempty hg.continuousOn
  obtain ⟨hi', hhi, hhi'⟩ := hK.exists_isMaxOn hnt.nonempty hg.continuousOn
  have h1 : ∀ x ∈ connectedComponent p, g lo ≤ g x := fun x hx ↦ hlo' hx
  have h2 : ∀ x ∈ connectedComponent p, g x ≤ g hi' := fun x hx ↦ hhi' hx
  have hlt : g lo < g hi' := by
    obtain ⟨x, hx, y, hy, hxy⟩ := hnt
    by_contra! hc
    exact hxy (hi hx hy (le_antisymm (((h2 x hx).trans hc).trans (h1 y hy))
      (((h2 y hy).trans hc).trans (h1 x hx))))
  obtain ⟨m, hm1, hm2⟩ := exists_between hlt
  obtain ⟨U, hU⟩ := exists_parts (p := p) ![lo, hi', hi'] ![{x | g x < m}, {x | m < g x}, ∅]
    (by
      intro i
      fin_cases i
      · exact isOpen_lt hg continuous_const
      · exact isOpen_lt continuous_const hg
      · exact isOpen_empty)
    (by
      have h3 : ∀ x, g x < m → m < g x → False := fun x h4 h5 ↦ (h4.trans h5).false
      intro i j x hx hx'
      fin_cases i <;> fin_cases j
      · rfl
      · exact (h3 x hx hx').elim
      · exact hx'.elim
      · exact (h3 x hx' hx).elim
      · rfl
      · exact hx'.elim
      · exact hx.elim
      · exact hx.elim
      · rfl)
    (by
      intro x hx hxc
      rcases h x hx hxc with h3 | h3
      · have h4 : x = lo := hi hx hlo (le_antisymm (h3 lo hlo) (h1 x hx))
        exact ⟨0, h4, h4 ▸ hm1⟩
      · have h4 : x = hi' := hi hx hhi (le_antisymm (h2 x hx) (h3 hi' hhi))
        exact ⟨1, h4, h4 ▸ hm2⟩)
  have hpos : 0 < g hi' - g lo := sub_pos.2 hlt
  let φ : X → ℝ := fun x ↦ if x ∈ connectedComponent p then (g x - g lo) / (g hi' - g lo)
    else if x ∈ U 0 then 0 else 1
  have hφ : ∀ x ∈ connectedComponent p, φ x = (g x - g lo) / (g hi' - g lo) :=
    fun x hx ↦ ite_eq_left hx
  have hφ0 : ∀ x ∈ U 0, φ x = 0 := fun x hx ↦
    (ite_eq_right ((hU.cover x).2 ⟨0, hx⟩)).trans (ite_eq_left hx)
  have hφ1 : ∀ i, i ≠ 0 → ∀ x ∈ U i, φ x = 1 := fun i h0 x hx ↦
    (ite_eq_right ((hU.cover x).2 ⟨i, hx⟩)).trans
      (ite_eq_right fun h' ↦ h0 (hU.disj i 0 x hx h'))
  refine ⟨⟨connectedComponent p, U 0, U 1 ∪ U 2, φ, ⟨p, rfl⟩, hU.isOpen 0,
    (hU.isOpen 1).union (hU.isOpen 2), fun x ↦ ?_, ?_, ?_, fun x ↦ ?_, hφ0, ?_⟩, rfl, ?_⟩
  · rw [hU.cover x, Fin.exists_fin_succ, Fin.exists_fin_two]
    rfl
  · rw [Set.disjoint_left]
    rintro x hx (hx' | hx')
    · exact absurd (hU.disj _ _ x hx hx') (by decide)
    · exact absurd (hU.disj _ _ x hx hx') (by decide)
  · refine hU.continuous (g := fun x ↦ (g x - g lo) / (g hi' - g lo))
      (ψ := ![fun _ ↦ 0, fun _ ↦ 1, fun _ ↦ 1]) ((hg.sub continuous_const).div_const _) ?_ hφ ?_ ?_
    · intro i
      fin_cases i
      · exact continuous_const
      · exact continuous_const
      · exact continuous_const
    · intro i x hx
      fin_cases i
      · exact hφ0 x hx
      · exact hφ1 1 (by decide) x hx
      · exact hφ1 2 (by decide) x hx
    · intro i
      fin_cases i
      · change (0 : ℝ) = (g lo - g lo) / _
        rw [sub_self, zero_div]
      · exact (div_self hpos.ne').symm
      · exact (div_self hpos.ne').symm
  · by_cases hx : x ∈ connectedComponent p
    · rw [hφ x hx]
      exact ⟨div_nonneg (sub_nonneg.2 (h1 x hx)) hpos.le,
        (div_le_one hpos).2 (sub_le_sub_right (h2 x hx) _)⟩
    · obtain ⟨i, hi⟩ := (hU.cover x).1 hx
      by_cases h0 : i = 0
      · rw [hφ0 x (h0 ▸ hi)]
        exact ⟨le_rfl, zero_le_one⟩
      · rw [hφ1 i h0 x hi]
        exact ⟨zero_le_one, le_rfl⟩
  · rintro x (hx | hx)
    · exact hφ1 1 (by decide) x hx
    · exact hφ1 2 (by decide) x hx
  · intro x hx y hy hxy
    change φ x = φ y at hxy
    rw [hφ x hx, hφ y hy, div_left_inj₀ hpos.ne'] at hxy
    exact hi hx hy (sub_left_injective hxy)

end Parts

/-! ### Points of the triod -/

namespace Tri

/-- The point with the coordinate `t` in the leg `i`. -/
noncomputable def leg (i : Fin 3) (t : ℝ) : Tri :=
  ⟨fun j ↦ if j = i then max 0 (min 1 t) else 0, fun j ↦ by
    by_cases h : j = i
    · simp only [h, ite_true]
      exact ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩
    · simp only [h, ite_false]
      exact ⟨le_rfl, zero_le_one⟩, fun j k hjk ↦ by
    by_cases h : j = i
    · exact .inr (ite_eq_right fun h' ↦ hjk (h.trans h'.symm))
    · exact .inl (ite_eq_right h)⟩

theorem leg_same {i : Fin 3} {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : (leg i t).val i = t := by
  change (if i = i then _ else _) = t
  rw [ite_eq_left rfl, min_eq_right ht.2, max_eq_right ht.1]

theorem leg_ne {i j : Fin 3} (h : j ≠ i) (t : ℝ) : (leg i t).val j = 0 := ite_eq_right h

theorem continuous_leg (i : Fin 3) : Continuous (leg i) := by
  refine Continuous.subtype_mk (continuous_pi fun j ↦ ?_) _
  by_cases h : j = i
  · simp only [h, ite_true]
    fun_prop
  · simp only [h, ite_false]
    exact continuous_const

theorem eq_leg {x : Tri} {i : Fin 3} (h : ∀ j, j ≠ i → x.val j = 0) : x = leg i (x.val i) := by
  refine Subtype.ext (funext fun j ↦ ?_)
  by_cases hj : j = i
  · rw [hj, leg_same (x.property.1 i)]
  · rw [h j hj, leg_ne hj]

end Tri

variable {X : Type} [MetricSpace X] [CompactSpace X] {f : X → Tri} {S : Set X}

open ComponentOrder

omit [CompactSpace X] in
/-- An embedding from a map of one component and a function which arranges the other components
along a line. -/
theorem exists_map {K : Set X} {d : Fin 3 → X} {U : Fin 3 → Set X} (hU : Parts K d U)
    {H : X → ℝ} (hH : Continuous H) (hH0 : ∀ x ∈ K, H x = 0) (hHpos : ∀ x ∉ K, 0 < H x)
    (hHi : InjOn H Kᶜ) (hH1 : ∀ x, H x ≤ 1) {e : X → Tri} (he : Continuous e) (hei : InjOn e K)
    (hdK : ∀ i, d i ∈ K) (hmax : ∀ i, ∀ x ∈ K, (e x).val i ≤ (e (d i)).val i)
    (hleg : ∀ i j, j ≠ i → (e (d i)).val j = 0) (hle : ∀ i, (e (d i)).val i ≤ 1 / 2) :
    ∃ F : X → Tri, Continuous F ∧ Function.Injective F := by
  classical
  choose! c hc using fun x ↦ (hU.cover x).1
  let ψ : Fin 3 → X → Tri := fun i x ↦ Tri.leg i ((e (d i)).val i + H x / 2)
  let F : X → Tri := fun x ↦ if x ∈ K then e x else ψ (c x) x
  have hF : ∀ x ∈ K, F x = e x := fun x hx ↦ ite_eq_left hx
  have hF' : ∀ i, ∀ x ∈ U i, F x = ψ i x := fun i x hx ↦ by
    have h1 : x ∉ K := (hU.cover x).2 ⟨i, hx⟩
    rw [hU.disj i (c x) x hx (hc x h1)]
    exact ite_eq_right h1
  have h0 : ∀ x, 0 ≤ H x := fun x ↦ by
    by_cases hx : x ∈ K
    · exact (hH0 x hx).ge
    · exact (hHpos x hx).le
  have hψ : ∀ i x, (ψ i x).val i = (e (d i)).val i + H x / 2 := fun i x ↦
    Tri.leg_same ⟨by linarith [Tri.nonneg (e (d i)) i, h0 x], by linarith [hle i, hH1 x]⟩
  refine ⟨F, hU.continuous he (fun i ↦ (Tri.continuous_leg i).comp
    (continuous_const.add (hH.div_const 2))) hF hF' fun i ↦ ?_, ?_⟩
  · change Tri.leg i ((e (d i)).val i + H (d i) / 2) = _
    rw [hH0 _ (hdK i), zero_div, add_zero]
    exact (Tri.eq_leg (hleg i)).symm
  · have key : ∀ x ∈ K, ∀ y ∉ K, F x ≠ F y := by
      intro x hx y hy hxy
      obtain ⟨i, hi⟩ := (hU.cover y).1 hy
      rw [hF x hx, hF' i y hi] at hxy
      have h1 := congrArg (fun w : Tri ↦ w.val i) hxy
      have h2 : (e x).val i = (e (d i)).val i + H y / 2 := h1.trans (hψ i y)
      linarith [hmax i x hx, hHpos y hy]
    intro x y hxy
    by_cases hx : x ∈ K
    · by_cases hy : y ∈ K
      · rw [hF x hx, hF y hy] at hxy
        exact hei hx hy hxy
      · exact (key x hx y hy hxy).elim
    · by_cases hy : y ∈ K
      · exact (key y hy x hx hxy.symm).elim
      · obtain ⟨i, hi⟩ := (hU.cover x).1 hx
        obtain ⟨j, hj⟩ := (hU.cover y).1 hy
        rw [hF' i x hi, hF' j y hj] at hxy
        have h1 : (ψ i x).val i = (ψ j y).val i := congrArg (fun w : Tri ↦ w.val i) hxy
        have h2 : i = j := by
          by_contra hij
          rw [hψ i x, show (ψ j y).val i = 0 from Tri.leg_ne hij _] at h1
          linarith [Tri.nonneg (e (d i)) i, hHpos x hx]
        subst h2
        rw [hψ, hψ] at h1
        exact hHi hx hy (by linarith)

/-! ### Coordinates on components -/

/-- The point `x` is an inner point, with respect to a coordinate, of its component, and it is a
limit of points outside of the component. -/
def Limit (x : X) : Prop :=
  x ∈ closure (connectedComponent x)ᶜ ∧ ∃ u : X → ℝ, Continuous u ∧
    InjOn u (connectedComponent x) ∧ (∃ y ∈ connectedComponent x, u y < u x) ∧
      ∃ y ∈ connectedComponent x, u x < u y

omit [CompactSpace X] in
theorem Limit.bad {x : X} (h : Limit x) (f : X → Tri) : Bad f x := by
  obtain ⟨h1, u, hu, hi, h2, h3⟩ := h
  exact .inr ⟨⟨_, u, Subset.rfl, isPreconnected_connectedComponent, isClosed_connectedComponent,
    hu, hi, mem_connectedComponent, h2, h3⟩, h1⟩

omit [CompactSpace X] in
theorem exists_coordinate (hf : Continuous f) {K : Set X} (hi : InjOn f K) {k : Fin 3}
    (hk : ∀ x ∈ K, (f x).val k = 0) :
    ∃ u : X → ℝ, Continuous u ∧ InjOn u K ∧ ∀ x, |u x| ≤ 1 := by
  obtain ⟨i, j, hij, hik, hjk, hall⟩ : ∃ i j : Fin 3, i ≠ j ∧ i ≠ k ∧ j ≠ k ∧
      ∀ l, l = i ∨ l = j ∨ l = k :=
    (by decide : ∀ k : Fin 3, ∃ i j : Fin 3, i ≠ j ∧ i ≠ k ∧ j ≠ k ∧
      ∀ l, l = i ∨ l = j ∨ l = k) k
  refine ⟨fun x ↦ (f x).val i - (f x).val j, ((Tri.continuous_coord i).comp hf).sub
    ((Tri.continuous_coord j).comp hf), fun x hx y hy hxy ↦ hi hx hy ?_, fun x ↦ ?_⟩
  · have h1 : (f x).val i - (f x).val j = (f y).val i - (f y).val j := hxy
    have h2 : (f x).val i = (f y).val i ∧ (f x).val j = (f y).val j := by
      have := Tri.nonneg (f x) i
      have := Tri.nonneg (f x) j
      have := Tri.nonneg (f y) i
      have := Tri.nonneg (f y) j
      rcases (f x).property.2 i j hij with h3 | h3 <;>
        rcases (f y).property.2 i j hij with h4 | h4 <;> constructor <;> linarith
    refine Subtype.ext (funext fun l ↦ ?_)
    rcases hall l with rfl | rfl | rfl
    · exact h2.1
    · exact h2.2
    · rw [hk x hx, hk y hy]
  · rw [abs_le]
    constructor <;> linarith [Tri.nonneg (f x) i, Tri.nonneg (f x) j, Tri.le_one (f x) i,
      Tri.le_one (f x) j]

omit [CompactSpace X] in
theorem exists_centre (hf : Continuous f) {p : X}
    (h : ∀ i, ∃ x ∈ connectedComponent p, 0 < (f x).val i) :
    ∃ z ∈ connectedComponent p, Centre f (connectedComponent z) z := by
  have hg : ∀ i, Continuous fun x ↦ (f x).val i := fun i ↦ (Tri.continuous_coord i).comp hf
  suffices h1 : ∃ z ∈ connectedComponent p, ∀ i, (f z).val i = 0 by
    obtain ⟨z, hz, hz0⟩ := h1
    exact ⟨z, hz, hz0, connectedComponent_eq hz ▸ h⟩
  by_contra! hc
  obtain ⟨x, hx, hx0⟩ := h 0
  obtain ⟨y, hy, hy1⟩ := h 1
  obtain ⟨z, -, hz0, hz1⟩ := isPreconnected_connectedComponent (x := p) _ _
    (isOpen_lt continuous_const (hg 0)) (isOpen_iUnion fun j : {j : Fin 3 // j ≠ 0} ↦
      isOpen_lt continuous_const (hg j.val)) (fun z hz ↦ by
      obtain ⟨i, hi⟩ := hc z hz
      have hi' := lt_of_le_of_ne (Tri.nonneg (f z) i) hi.symm
      by_cases h0 : i = 0
      · exact .inl (h0 ▸ hi')
      · exact .inr (mem_iUnion.2 ⟨⟨i, h0⟩, hi'⟩)) ⟨x, hx, hx0⟩
    ⟨y, hy, mem_iUnion.2 ⟨⟨1, by decide⟩, hy1⟩⟩
  obtain ⟨j, hj⟩ := mem_iUnion.1 hz1
  have hj' : 0 < (f z).val j.val := hj
  exact hj'.ne' (Tri.eq_zero j.property hz0)

/-- There are only countably many nontrivial components. -/
theorem countable_components (hf : Generic f S ∅) :
    {K : Set X | K.Nontrivial ∧ ∃ p, K = connectedComponent p}.Countable := by
  have key : ∀ K : {K : Set X | K.Nontrivial ∧ ∃ p, K = connectedComponent p},
      ∃ c : Fin 3 × ℚ × ℚ, (c.2.1 : ℝ) < c.2.2 ∧
        ∀ s ∈ Ioo (c.2.1 : ℝ) c.2.2, 0 < s ∧ ∃ x ∈ K.val, (f x).val c.1 = s := by
    rintro ⟨K, ⟨x, hx, y, hy, hxy⟩, p, rfl⟩
    have h1 : ∃ x ∈ connectedComponent p, ∃ y ∈ connectedComponent p, ∃ i,
        (f x).val i < (f y).val i := by
      by_contra! hc
      exact hxy (hf.injOn isPreconnected_connectedComponent isClosed_connectedComponent hx hy
        (Subtype.ext (funext fun i ↦ le_antisymm (hc y hy x hx i) (hc x hx y hy i))))
    obtain ⟨x, hx, y, hy, i, hi⟩ := h1
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hi
    obtain ⟨r, hr, hr'⟩ := exists_rat_btwn hq'
    exact ⟨(i, q, r), hr, fun s hs ↦ ⟨(Tri.nonneg _ _).trans_lt (hq.trans hs.1),
      isPreconnected_connectedComponent.intermediate_value hx hy
        ((Tri.continuous_coord i).comp hf.cont).continuousOn
          ⟨(hq.trans hs.1).le, (hs.2.trans hr').le⟩⟩⟩
  choose c hc hc' using key
  refine (Function.Injective.countable (f := c) fun K K' h ↦ ?_)
  by_contra hne
  refine not_small_of_values (fun w : Tri ↦ w.val (c K).1) (hc K) (fun s hs ↦ ?_) hf.doubled
  obtain ⟨hs0, x, hx, hxs⟩ := hc' K s hs
  obtain ⟨-, y, hy, hys⟩ := hc' K' s (h ▸ hs)
  rw [← h] at hys
  refine ⟨f x, ⟨x, y, notMem_empty _, notMem_empty _, fun hxy ↦ hne (Subtype.ext ?_), rfl,
    (Tri.ext_pos (hxs.trans hys.symm) (hxs ▸ hs0)).symm⟩, hxs⟩
  obtain ⟨-, p, hp⟩ := K.property
  obtain ⟨-, q, hq⟩ := K'.property
  rw [hp] at hx ⊢
  rw [hq] at hy ⊢
  rw [connectedComponent_eq hx, connectedComponent_eq hy, hxy]

/-- If all bad points belong to one component, then the other components can be arranged along a
line. -/
theorem exists_height (hf : Generic f S ∅) {p : X}
    (hcen : ∀ x, Centre f (connectedComponent x) x → x ∈ connectedComponent p)
    (hlim : ∀ x, Limit x → x ∈ connectedComponent p) :
    ∃ H : X → ℝ, Continuous H ∧ (∀ x ∈ connectedComponent p, H x = 0) ∧
      (∀ x ∉ connectedComponent p, 0 < H x) ∧ InjOn H (connectedComponent p)ᶜ ∧
      ∀ x, H x ≤ 1 := by
  classical
  let 𝒞 : Set (Set X) := {K | K.Nontrivial ∧ ∃ p, K = connectedComponent p}
  have h1 : ∀ K ∈ 𝒞, K ≠ connectedComponent p →
      ∃ D : Split X, D.K = K ∧ InjOn D.φ D.K := by
    rintro _ ⟨hnt, q, rfl⟩ hne
    have hout : ∀ x ∈ connectedComponent q, x ∉ connectedComponent p := fun x hx hx' ↦
      hne ((connectedComponent_eq hx).trans (connectedComponent_eq hx').symm)
    have h2 : ∃ k, ∀ x ∈ connectedComponent q, (f x).val k = 0 := by
      by_contra! hc
      obtain ⟨z, hz, hz'⟩ := exists_centre hf.cont fun i ↦ by
        obtain ⟨x, hx, hx'⟩ := hc i
        exact ⟨x, hx, lt_of_le_of_ne (Tri.nonneg _ _) hx'.symm⟩
      exact hout z hz (hcen z hz')
    obtain ⟨k, hk⟩ := h2
    obtain ⟨u, hu, hui, -⟩ := exists_coordinate hf.cont
      (hf.injOn isPreconnected_connectedComponent isClosed_connectedComponent) hk
    refine exists_split hu hui hnt fun x hx hxc ↦ ?_
    by_contra! hc
    obtain ⟨⟨y, hy, hyx⟩, z, hz, hxz⟩ := hc
    refine hout x hx (hlim x ?_)
    rw [Limit, ← connectedComponent_eq hx]
    exact ⟨hxc, u, hu, hui, ⟨y, hy, hyx⟩, z, hz, hxz⟩
  let D₀ : Split X := ⟨connectedComponent p, ∅, (connectedComponent p)ᶜ, fun _ ↦ 1, ⟨p, rfl⟩,
    isOpen_empty, isClosed_connectedComponent.isOpen_compl,
    fun x ↦ ⟨.inr, fun h ↦ h.resolve_left id⟩,
    empty_disjoint _, continuous_const, fun _ ↦ ⟨zero_le_one, le_rfl⟩, fun _ h ↦ h.elim,
    fun _ _ ↦ rfl⟩
  have h2 : ∀ K : Set X, ∃ D : Split X, (K = connectedComponent p → D = D₀) ∧
      (K ∈ 𝒞 → D.K = K ∧ (K ≠ connectedComponent p → InjOn D.φ D.K)) := by
    intro K
    by_cases hK : K = connectedComponent p
    · exact ⟨D₀, fun _ ↦ rfl, fun _ ↦ ⟨hK.symm, fun h ↦ (h hK).elim⟩⟩
    · by_cases hK' : K ∈ 𝒞
      · obtain ⟨D, hD, hD'⟩ := h1 K hK' hK
        exact ⟨D, fun h ↦ (hK h).elim, fun _ ↦ ⟨hD, fun _ ↦ hD'⟩⟩
      · exact ⟨D₀, fun _ ↦ rfl, fun h ↦ (hK' h).elim⟩
  choose E hE hE' using h2
  have hE0 : E (connectedComponent p) = D₀ := hE _ rfl
  have hEK : ∀ K ∈ insert (connectedComponent p) 𝒞, (E K).K = K := by
    rintro K (rfl | hK)
    · rw [hE0]
    · exact (hE' K hK).1
  obtain ⟨c, hc⟩ := ((countable_components hf).insert (connectedComponent p)).exists_eq_range
    (insert_nonempty _ _)
  have hcmem : ∀ n, c n ∈ insert (connectedComponent p) 𝒞 := fun n ↦ by
    change c n ∈ insert _ {K : Set X | K.Nontrivial ∧ ∃ p, K = connectedComponent p}
    rw [hc]
    exact ⟨n, rfl⟩
  let D : ℕ → Split X := fun n ↦ n.casesOn D₀ fun n ↦ E (c n)
  have hDE : ∀ n, D n = E (D n).K := by
    rintro (_ | n)
    · exact hE0.symm
    · change E (c n) = E (E (c n)).K
      rw [hEK _ (hcmem n)]
  -- the clopen sets
  have hsep : ∃ C : ℕ → Set X, (∀ n, IsClopen (C n)) ∧
      ∀ x y, y ∉ connectedComponent x → ∃ n, x ∈ C n ∧ y ∉ C n := by
    have h4 : ∀ s : TopologicalSpace.Clopens X, ∃ t : Finset (TopologicalSpace.countableBasis X),
        s.carrier = (SetLike.coe t).sUnion := fun s ↦
      eq_sUnion_finset_of_isTopologicalBasis_of_isCompact_open _
        (TopologicalSpace.isBasis_countableBasis X) s.carrier s.isClopen'.1.isCompact s.isClopen'.2
    choose t ht using h4
    have h3 : Countable (TopologicalSpace.Clopens X) :=
      Function.Injective.countable (f := t) fun s s' h ↦
        TopologicalSpace.Clopens.ext ((ht s).trans (h ▸ (ht s').symm))
    obtain ⟨C, hC⟩ := exists_surjective_nat (TopologicalSpace.Clopens X)
    refine ⟨fun n ↦ C n, fun n ↦ (C n).isClopen, fun x y hxy ↦ ?_⟩
    obtain ⟨V, hV, hx, hy⟩ := exists_isClopen_separating hxy
    obtain ⟨n, hn⟩ := hC ⟨V, hV⟩
    have h5 : (C n : Set X) = V := congrArg SetLike.coe hn
    exact ⟨n, h5.symm.subset hx, fun h ↦ hy (h5.subset h)⟩
  obtain ⟨C, hC, hsep⟩ := hsep
  refine exists_line D C hC hsep (fun i j hij ↦ ?_) (fun x y hx hxy hne ↦ ?_) rfl fun _ ↦ rfl
  · rw [hDE i, hDE j, hij]
  · have h3 : connectedComponent x ∈ 𝒞 :=
      ⟨⟨x, mem_connectedComponent, y, hxy, hne⟩, x, rfl⟩
    have h4 : connectedComponent x ≠ connectedComponent p := fun h ↦
      hx (show x ∈ connectedComponent p from h ▸ mem_connectedComponent)
    have h5 : connectedComponent x ∈ range c := by
      rw [← hc]
      exact .inr h3
    obtain ⟨n, hn⟩ := h5
    have h6 : D (n + 1) = E (connectedComponent x) := congrArg E hn
    refine ⟨n + 1, ?_, ?_⟩
    · rw [h6, (hE' _ h3).1]
      exact mem_connectedComponent
    · rw [h6]
      exact (hE' _ h3).2 h4

end TopologyByExample.OpenProblems.Resolved.TriodCleavable
