/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KannanPropagation
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.CWComplexProperties
public import Mathlib.Topology.CompactOpen

/-!
# A contractible space without a multiplication with homotopy unit

At successive integer heights, collapse all labels to a single one. Sliding
one unit forward gives a map through the real line. Near any proposed
homotopy unit, one of the label coordinates would acquire a strict unit,
which is impossible by rigidity of the Kannan–Rajagopalan–Hart space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter
open scoped unitInterval

namespace TopologyByExample
namespace KannanRamp

/-- The space of labels. -/
abbrev Label := ℕ → Kannan.Space

/-- The distinguished label on the central line. -/
def origin : Label := fun _ ↦ Kannan.Space.bot

/-- An integer interval carries a fresh set of labels. -/
structure Space where
  /-- Real coordinate. -/
  height : ℝ
  /-- Label at the current level. -/
  label : Label

instance : Nontrivial Space := ⟨⟨0, origin⟩, ⟨1, origin⟩, by simp⟩

/-- At the top of the interval all labels collapse to the distinguished one. -/
def chart (x : ℤ × Label × I) : Space :=
  ⟨x.1 + (x.2.2 : ℝ), if x.2.2 = 1 then origin else x.2.1⟩

instance : TopologicalSpace Space := .coinduced chart inferInstance

private def frac (r : ℝ) : I :=
  ⟨r - ⌊r⌋, sub_nonneg.mpr (Int.floor_le r), by linarith [Int.lt_floor_add_one r]⟩

private theorem frac_ne (r : ℝ) : frac r ≠ 1 := by
  intro h
  have : r - ⌊r⌋ = 1 := congrArg Subtype.val h
  linarith [Int.lt_floor_add_one r]

private theorem recover (x : Space) :
    chart (⌊x.height⌋, x.label, frac x.height) = x := by
  cases x with
  | mk r d => simp [chart, frac_ne, show (frac r : ℝ) = r - ⌊r⌋ from rfl]

/-- The topology is the quotient topology from the labelled intervals. -/
theorem quotient : IsQuotientMap chart :=
  ⟨⟨rfl⟩, fun x ↦ ⟨_, recover x⟩⟩

/-- The height coordinate is continuous. -/
theorem height : Continuous Space.height := by
  rw [quotient.continuous_iff]
  change Continuous (fun z : ℤ × Label × I ↦ (z.1 : ℝ) + (z.2.2 : ℝ))
  exact ((continuous_of_discreteTopology (f := (Int.cast : ℤ → ℝ))).comp continuous_fst).add
    (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd))

private def line (r : ℝ) : Space := ⟨r, origin⟩

private theorem line_interval (n : ℤ) : ContinuousOn line (Icc (n : ℝ) (n + 1)) := by
  let u : ℝ → I := fun r ↦ projIcc 0 1 zero_le_one (r - (n : ℝ))
  have hu : Continuous u := continuous_projIcc.comp (continuous_id.sub continuous_const)
  apply (quotient.continuous.comp (continuous_const.prodMk
    (continuous_const.prodMk hu)) : Continuous fun r ↦ chart (n, origin, u r)).continuousOn.congr
  rintro r ⟨hr,hr'⟩
  have h : r - (n : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  simp [u, projIcc_of_mem zero_le_one h, chart, line]

private theorem line_cont : Continuous line := by
  apply continuous_iff_continuousAt.mpr
  intro r
  have h₁ := line_interval (⌊r⌋ - 1)
  have h₂ := line_interval ⌊r⌋
  apply (h₁.union_of_isClosed h₂ isClosed_Icc isClosed_Icc).continuousAt
  have he : ((⌊r⌋ - 1 : ℤ) : ℝ) = (⌊r⌋ : ℝ) - 1 := by push_cast; rfl
  refine Filter.mem_of_superset (Ioo_mem_nhds
    (show (⌊r⌋ : ℝ) - 1 < r by linarith [Int.floor_le r]) (Int.lt_floor_add_one r)) ?_
  rintro z ⟨hz,hz'⟩
  rcases le_total z (⌊r⌋ : ℝ) with h | h
  · exact Or.inl ⟨by linarith, by linarith⟩
  exact Or.inr ⟨h, hz'.le⟩

private def move (t : I) (x : Space) : Space :=
  ⟨x.height + t, if x.height + t < (⌊x.height⌋ : ℝ) + 1 then x.label else origin⟩

private theorem chart_lt {t : I} (ht : t ≠ 1) : (t : ℝ) < 1 :=
  lt_of_le_of_ne t.property.2 fun he ↦ ht (Subtype.ext he)

private theorem floor_chart (n : ℤ) {t : I} (ht : t ≠ 1) :
    ⌊(n : ℝ) + t⌋ = n :=
  Int.floor_eq_iff.mpr ⟨le_add_of_nonneg_right t.property.1,
    add_lt_add_right (chart_lt ht) _⟩

private theorem move_chart (s : I) (n : ℤ) (d : Label) (t : I) :
    move s (chart (n, d, t)) =
      ⟨(n : ℝ) + ((t : ℝ) + s), if (t : ℝ) + s < 1 then d else origin⟩ := by
  by_cases ht : t = 1
  · subst t
    have h : ¬ (1 : ℝ) + s < 1 := by linarith [s.property.1]
    simp [move, chart, h, add_assoc]
  simp [move, chart, ht, floor_chart n ht, add_assoc]

private theorem move_cont : Continuous (fun p : I × Space ↦ move p.1 p.2) := by
  apply quotient.continuous_lift_prod_right
  let R := I × ℤ × Label × I
  let u : R → ℝ := fun p ↦ (p.2.2.2 : ℝ) + p.1
  have hu : Continuous u :=
    (continuous_subtypeVal.comp (continuous_snd.comp (continuous_snd.comp continuous_snd))).add
      (continuous_subtypeVal.comp continuous_fst)
  apply continuousOn_univ.mp
  rw [show (univ : Set R) = u ⁻¹' Iic 1 ∪ u ⁻¹' Ici 1 from
    (eq_univ_of_forall fun p ↦ le_total (u p) 1).symm]
  apply ContinuousOn.union_of_isClosed _ _ (isClosed_Iic.preimage hu) (isClosed_Ici.preimage hu)
  · let c : R → I := fun p ↦ projIcc 0 1 zero_le_one (u p)
    have hc : Continuous c := continuous_projIcc.comp hu
    let k : R → ℤ × Label × I := fun p ↦ (p.2.1, p.2.2.1, c p)
    have hk : Continuous k := (continuous_fst.comp continuous_snd).prodMk
      ((continuous_fst.comp (continuous_snd.comp continuous_snd)).prodMk hc)
    apply (quotient.continuous.comp hk).continuousOn.congr
    rintro ⟨s,n,d,t⟩ hp
    have h : (t : ℝ) + s ∈ Icc (0 : ℝ) 1 := ⟨add_nonneg t.property.1 s.property.1, hp⟩
    change move s (chart (n,d,t)) = chart (n,d,projIcc 0 1 zero_le_one ((t : ℝ) + s))
    rw [move_chart, projIcc_of_mem zero_le_one h]
    by_cases he : (t : ℝ) + s < 1
    · have hne : (⟨(t : ℝ) + s, h⟩ : I) ≠ 1 := fun h ↦ he.ne (congrArg Subtype.val h)
      simp [chart, hne, he]
    simp [chart, le_antisymm h.2 (not_lt.mp he)]
  · have h : Continuous (fun p : R ↦ line ((p.2.1 : ℝ) + u p)) :=
      line_cont.comp (((continuous_of_discreteTopology (f := (Int.cast : ℤ → ℝ))).comp
        (continuous_fst.comp continuous_snd)).add hu)
    apply h.continuousOn.congr
    rintro ⟨s,n,d,t⟩ hp
    change move s (chart (n,d,t)) = _
    rw [move_chart, ite_eq_right (not_lt.mpr (show (1 : ℝ) ≤ (t : ℝ) + s from hp))]
    rfl


/-- Sliding one level forward and contracting along the central line. -/
theorem contractible : ContractibleSpace Space := by
  let f : C(Space, Space) := ⟨fun x ↦ line (x.height + 1),
    line_cont.comp (height.add continuous_const)⟩
  have h : (ContinuousMap.id Space).Homotopic f := by
    refine ⟨{
      toFun := fun p ↦ move p.1 p.2
      continuous_toFun := move_cont
      map_zero_left := ?_
      map_one_left := ?_ }⟩
    · rintro ⟨r, d⟩
      simp [move, Int.lt_floor_add_one]
    rintro ⟨r, d⟩
    have hr := Int.floor_le r
    simp [move, f, line, hr]
  apply (contractible_iff_id_nullhomotopic Space).mpr
  refine ⟨line 0, h.trans ⟨{
    toFun := fun p ↦ line ((1 - (p.1 : ℝ)) * (p.2.height + 1))
    continuous_toFun := line_cont.comp ((continuous_const.sub
      (continuous_subtypeVal.comp continuous_fst)).mul
      ((height.comp continuous_snd).add continuous_const))
    map_zero_left := fun x ↦ by simp [f]
    map_one_left := fun x ↦ by simp }⟩⟩

private def below (n : ℤ) : Set Space := {x | x.height < (n : ℝ) + 1}

private theorem open_below (n : ℤ) : IsOpen (below n) := isOpen_lt height continuous_const

private def read (n : ℤ) (x : Space) : Label :=
  if ⌊x.height⌋ = n then x.label else origin

private theorem read_cont (n : ℤ) : ContinuousOn (read n) (below n) := by
  rw [quotient.continuousOn_isOpen_iff (open_below n)]
  let A := {x : ℤ × Label × I | x.1 = n}
  have ha : IsClopen A := (isClopen_discrete {n}).preimage continuous_fst
  have h : Continuous (A.piecewise (fun x ↦ x.2.1) (fun _ ↦ origin)) :=
    Continuous.piecewise (by simp [ha.frontier_eq])
      (continuous_fst.comp continuous_snd) continuous_const
  apply h.continuousOn.congr
  rintro ⟨m, d, t⟩ hx
  by_cases ht : t = 1
  · subst t
    have hm : m ≠ n := by
      rintro rfl
      exact lt_irrefl _ (show (m : ℝ) + 1 < m + 1 from hx)
    simp [read, chart, A, hm, Set.piecewise]
  simp [A, read, chart, ht, floor_chart m ht, Set.piecewise]

private def vary (e : Space) (d : Label) : Space := ⟨e.height, d⟩

private theorem vary_cont (e : Space) : Continuous (vary e) := by
  have he : vary e = fun d ↦ chart (⌊e.height⌋, d, frac e.height) :=
    funext fun d ↦ (recover (vary e d)).symm
  rw [he]
  exact quotient.continuous.comp (continuous_const.prodMk
    (continuous_id.prodMk continuous_const))

private theorem free (e : Space) {V : Set Space} (hv : V ∈ 𝓝 e) :
    ∃ i : ℕ, ∀ a : Kannan.Space, vary e (update e.label i a) ∈ V := by
  by_contra! hn
  choose a ha using hn
  have h : Tendsto (fun i : ℕ ↦ update e.label i (a i)) atTop (𝓝 e.label) := by
    apply tendsto_pi_nhds.mpr
    intro j
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop j] with i hi
    exact (update_of_ne hi.ne _ _).symm
  have hv' : V ∈ 𝓝 (vary e e.label) := hv
  exact (h.eventually ((vary_cont e).continuousAt hv')).exists.elim fun i hi ↦ ha i hi


/-- The separated labels and the height distinguish any two points. -/
instance : T2Space Space := by
  constructor
  intro x y h
  by_cases he : x.height = y.height
  · have hd : x.label ≠ y.label := by
      intro e
      exact h (by cases x; cases y; congr)
    obtain ⟨A, B, ha, hb, hx, hy, hdis⟩ := t2_separation hd
    let n := ⌊x.height⌋
    have ho := open_below n
    have hr := (continuousOn_open_iff ho).mp (read_cont n)
    refine ⟨_, _, hr A ha, hr B hb, ⟨Int.lt_floor_add_one x.height, ?_⟩, ⟨?_, ?_⟩,
      disjoint_left.mpr fun _ hu hv ↦ disjoint_left.mp hdis hu.2 hv.2⟩
    · simpa [n, read] using hx
    · exact (show y.height < (⌊x.height⌋ : ℝ) + 1 by rw [he]; exact Int.lt_floor_add_one _)
    simpa [n, read, he] using hy
  obtain ⟨A, B, ha, hb, hx, hy, hdis⟩ := t2_separation he
  exact ⟨_, _, ha.preimage height, hb.preimage height, hx, hy, hdis.preimage _⟩

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem unit_tube {e : X} {U : Set X} (hu : IsOpen U) (he : e ∈ U)
    {f : C(X, X)} (H : f.HomotopyRel (ContinuousMap.id X) {e}) :
    ∃ V ∈ 𝓝 e, ∀ x ∈ V, ∀ t, H (t, x) ∈ U := by
  have hs : (univ : Set I) ×ˢ {e} ⊆ H ⁻¹' U := by
    rintro ⟨t,x⟩ ⟨_, hx⟩
    have hxe : x = e := hx
    subst x
    have ht : H (t, e) = H (1, e) := (H.prop' t e rfl).trans (H.prop' 1 e rfl).symm
    change H (t, e) ∈ U
    rw [ht, H.apply_one]
    exact he
  obtain ⟨_, V, _, hv, h₁, h₂, h⟩ := generalized_tube_lemma isCompact_univ
    isCompact_singleton (hu.preimage H.continuous) hs
  exact ⟨V, hv.mem_nhds (h₂ rfl), fun x hx t ↦ h ⟨h₁ trivial, hx⟩⟩

private theorem unit_read [TotallyPathDisconnectedSpace Y] {e : X}
    {U : Set X} {r : X → Y} (hr : ContinuousOn r U)
    {f : C(X, X)} (H : f.HomotopyRel (ContinuousMap.id X) {e}) {x : X}
    (hx : ∀ t, H (t, x) ∈ U) : r (f x) = r x := by
  apply TotallyPathDisconnectedSpace.eq_of_joined
  exact ⟨{
    toFun := fun t ↦ r (H (t,x))
    continuous_toFun := hr.comp_continuous
      (H.continuous.comp (continuous_id.prodMk continuous_const)) hx
    source' := congrArg r (H.apply_zero x)
    target' := congrArg r (H.apply_one x) }⟩

/-- Arbitrarily small copies of a totally path disconnected space admitting left inverses
on a fixed neighbourhood of the unit inherit a multiplication with a strict unit. -/
theorem local_unit [TotallyPathDisconnectedSpace Y] (H : HSpace X) {U : Set X}
    (hu : IsOpen U) (he : H.e ∈ U)
    (h : ∀ V ∈ 𝓝 H.e, ∃ (i : C(Y, X)) (r : X → Y), ContinuousOn r U ∧
      LeftInverse r i ∧ H.e ∈ range i ∧ range i ⊆ V) :
    ∃ (u : Y) (m : C(Y × Y, Y)), ∀ y, m (u, y) = y ∧ m (y, u) = y := by
  obtain ⟨A, ha, ht⟩ := unit_tube hu he H.eHmul
  obtain ⟨B, hb, hs⟩ := unit_tube hu he H.hmulE
  have hm : H.hmul ⁻¹' U ∈ 𝓝 (H.e, H.e) :=
    (hu.preimage H.hmul.continuous).mem_nhds
      (show H.hmul (H.e, H.e) ∈ U by rw [H.hmul_e_e]; exact he)
  obtain ⟨L, hl, R, hr, hp⟩ := mem_nhds_prod_iff.mp hm
  obtain ⟨i, r, hrc, hi, ⟨u, hu⟩, hsub⟩ := h _
    (inter_mem (inter_mem ha hb) (inter_mem hl hr))
  let m : Y × Y → Y := fun p ↦ r (H.hmul (i p.1, i p.2))
  have hc : Continuous m := hrc.comp_continuous (H.hmul.continuous.comp
    ((i.continuous.comp continuous_fst).prodMk (i.continuous.comp continuous_snd)))
    (fun p ↦ hp ⟨(hsub (mem_range_self p.1)).2.1, (hsub (mem_range_self p.2)).2.2⟩)
  refine ⟨u, ⟨m, hc⟩, fun y ↦ ?_⟩
  change r (H.hmul (i u, i y)) = y ∧ r (H.hmul (i y, i u)) = y
  rw [hu]
  exact ⟨(unit_read hrc H.eHmul (ht _ (hsub (mem_range_self y)).1.1)).trans (hi y),
    (unit_read hrc H.hmulE (hs _ (hsub (mem_range_self y)).1.2)).trans (hi y)⟩

private theorem forbid (u : Kannan.Space) (m : C(Kannan.Space × Kannan.Space, Kannan.Space))
    (hu : ∀ y, m (u, y) = y ∧ m (y, u) = y) : False := by
  have h : ∃ x y : Kannan.Space, x ≠ u ∧ y ≠ u ∧ x ≠ y := by
    cases u with
    | bot => exact ⟨.top, .pt 0 [], by simp⟩
    | top => exact ⟨.bot, .pt 0 [], by simp⟩
    | pt i p => exact ⟨.bot, .top, by simp⟩
  obtain ⟨x, y, hx, hy, hxy⟩ := h
  have hl : m (x, y) = x := by
    rcases Kannan.rigid _ (m.continuous.comp (continuous_const.prodMk continuous_id) :
        Continuous fun z ↦ m (x,z)) with he | ⟨c, hc⟩
    · exact (hx ((hu x).2.symm.trans (congrFun he u))).elim
    exact (hc y).trans ((hc u).symm.trans (hu x).2)
  rcases Kannan.rigid _ (m.continuous.comp (continuous_id.prodMk continuous_const) :
      Continuous fun z ↦ m (z,y)) with he | ⟨c, hc⟩
  · exact hy ((hu y).1.symm.trans (congrFun he u))
  exact hxy (hl.symm.trans ((hc x).trans ((hc u).symm.trans (hu y).1)))

/-- The label factor admits no multiplication with homotopy unit. -/
theorem label_not_hspace : ¬AdmitsHSpaceStructure Kannan.Space := by
  rintro ⟨⟨H⟩⟩
  apply forbid H.e H.hmul
  intro y
  exact ⟨unit_read continuousOn_id H.eHmul (x := y) (U := univ) (fun _ ↦ trivial),
    unit_read continuousOn_id H.hmulE (x := y) (U := univ) (fun _ ↦ trivial)⟩

/-- No point can be a homotopy unit in the labelled line. -/
theorem not_hspace : ¬AdmitsHSpaceStructure Space := by
  rintro ⟨⟨H⟩⟩
  let n := ⌊H.e.height⌋
  suffices h : ∀ V ∈ 𝓝 H.e, ∃ (i : C(Kannan.Space, Space)) (r : Space → Kannan.Space),
      ContinuousOn r (below n) ∧ LeftInverse r i ∧ H.e ∈ range i ∧ range i ⊆ V by
    obtain ⟨u, m, hu⟩ := local_unit H (open_below n) (Int.lt_floor_add_one H.e.height) h
    exact forbid u m hu
  intro V hv
  obtain ⟨j, hj⟩ := free H.e hv
  let i (a : Kannan.Space) := vary H.e (update H.e.label j a)
  have hi : Continuous i := by
    apply (vary_cont H.e).comp
    apply continuous_pi
    intro k
    by_cases he : k = j
    · subst k
      simp only [update_self]
      exact continuous_id
    simpa [he] using (continuous_const (y := H.e.label k) (X := Kannan.Space))
  refine ⟨⟨i, hi⟩, fun x ↦ read n x j, (continuous_apply _).comp_continuousOn (read_cont n),
    fun a ↦ ?_, ⟨H.e.label j, ?_⟩, range_subset_iff.mpr hj⟩
  · simp [i, vary, read, n]
  simp [i, vary]

end KannanRamp

end TopologyByExample
