/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.NovakScattered
public import TopologyByExample.Spaces.DeletedFortCube
public import TopologyByExample.Spaces.OrdinalFan
public import TopologyByExample.Spaces.RankExtension
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.WilanskyUltrafilterSpace
public import TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
public import TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace
import all TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
import all TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace
import all TopologyByExample.Spaces.WilanskyUltrafilterSpace
import all TopologyByExample.Spaces.OrdinalFan

/-!
# Scattered spaces and obstructions to scatteredness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.ScatteredGaps

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A point is the only candidate for an isolated point of its own closure. -/
theorem td [ScatteredSpace X] : TDSpace X := by
  constructor
  intro x
  obtain ⟨y, hy, U, hu, h⟩ := ScatteredSpace.exists_isolated
    (s := closure ({x} : Set X)) ⟨x, subset_closure rfl⟩
  obtain ⟨V, hvu, hv, hyv⟩ := mem_nhds_iff.mp hu
  obtain ⟨z, hzv, he⟩ := mem_closure_iff.mp hy V hv hyv
  have hxv : x ∈ V := (show z = x from he) ▸ hzv
  have he : x = y := h ⟨hvu hxv, subset_closure rfl⟩
  subst y
  exact ⟨V, _, hv, isClosed_closure, Subset.antisymm
    (singleton_subset_iff.mpr ⟨hxv, subset_closure rfl⟩) (inter_subset_inter_left _ hvu |>.trans h)⟩

private theorem finite_remainder [T1Space Y] [ScatteredSpace X] {f : X → Y}
    (hf : IsOpenEmbedding f) (h : (range f)ᶜ.Finite) : ScatteredSpace Y := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs => ?_
  by_cases hn : (s ∩ range f).Nonempty
  · exact ScatteredSpace.exists_isolated_of_isOpenEmbedding hf hn
  have hfin := h.subset (show s ⊆ (range f)ᶜ from fun y hy hr => hn ⟨y, hy, hr⟩)
  obtain ⟨x, hx⟩ := hs
  exact ⟨x, hx, _, (hfin.sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds
    (fun h => h.2 rfl), fun z hz => by by_contra h; exact hz.1 ⟨hz.2, h⟩⟩

open RankExtension in
/-- Removing the two new points leaves the open ordinal subspace. -/
theorem rank : ScatteredSpace RankExtension := by
  have := OmegaOne.scatteredSpace
  refine finite_remainder openEmbedding_pt ((finite_range apex).subset ?_)
  rintro (a|b) h
  · exact (h (mem_range_self _)).elim
  · exact mem_range_self _

open OpenProblems.Solutions.T2NotUrysohnSeqCompact in
/-- A scattered product and two poles. -/
theorem poles : ScatteredSpace Pt := by
  have := OmegaOne.scatteredSpace
  have : ScatteredSpace (OnePoint ℕ) := scatteredSpace_onePoint_iff.mpr inferInstance
  have he : IsOpenEmbedding Pt.old :=
    .of_continuous_injective_isOpenMap continuous_old old_injective fun _ => isOpen_image_old
  refine finite_remainder he ((finite_range Pt.pole).subset ?_)
  rintro (a|b) h
  · exact (h (mem_range_self _)).elim
  · exact mem_range_self _

open Spaces.DeletedFortCube in
/-- A deleted cube embeds into a triple product of scattered spaces. -/
theorem fort : ScatteredSpace Space := by
  let K := OnePoint DiscreteReal
  have : ScatteredSpace K := scatteredSpace_onePoint_iff.mpr inferInstance
  let f : Space → K × K × K := fun x => (x.val 0, x.val 1, x.val 2)
  refine ScatteredSpace.of_injective (f := f) ?_ ?_
  · intro x y h
    simp only [f, Prod.mk.injEq] at h
    apply Subtype.ext
    funext i
    fin_cases i
    · exact h.1
    · exact h.2.1
    · exact h.2.2
  · exact ((continuous_apply _).comp continuous_subtypeVal).prodMk
      (((continuous_apply _).comp continuous_subtypeVal).prodMk
        ((continuous_apply _).comp continuous_subtypeVal))

open Spaces.CompactT1NonCompactOpenHomeoSpace Point in
/-- Every grid point is isolated and the two remaining points are relatively discrete. -/
theorem grid : ScatteredSpace Point := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs => ?_
  by_cases hc : ∃ i j, cell i j ∈ s
  · obtain ⟨i, j, hj⟩ := hc
    have ho : IsOpen ({cell i j} : Set Point) := ⟨by simp, by simp⟩
    exact ⟨_, hj, _, ho.mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x, hx⟩ := hs
  have hf : s.Finite := ((finite_singleton infinity).insert apex).subset (by
    rintro (_|_|⟨i,j⟩) h
    · exact .inl rfl
    · exact .inr rfl
    · exact (hc ⟨i,j,h⟩).elim)
  exact ⟨x, hx, _, (hf.sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds
    (fun h => h.2 rfl), fun z hz => by by_contra h; exact hz.1 ⟨hz.2, h⟩⟩

open Spaces.WilanskyUltrafilterSpace in
/-- Removing all isolated natural numbers leaves a discrete remainder. -/
theorem wilansky : ScatteredSpace Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs => ?_
  by_cases hn : ∃ n, nat n ∈ s
  · obtain ⟨n, hn⟩ := hn
    have ho : IsOpen ({nat n} : Set Space) := by
      intro b h
      cases (show tip b = nat n from h)
    exact ⟨_, hn, _, ho.mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x, hx⟩ := hs
  cases x with
  | inl n => exact (hn ⟨n, hx⟩).elim
  | inr b =>
    refine ⟨_, hx, _, (open_window b univ_mem).mem_nhds (.inl rfl), ?_⟩
    rintro y ⟨hy | ⟨n, _, rfl⟩, hs⟩
    · exact hy
    exact (hn ⟨n, hs⟩).elim

open NonCoherentAlexandrovSpace in
/-- Each natural is maximal, and the two bottom points are incomparable. -/
theorem alex : ScatteredSpace NonCoherentAlexandrovSpace := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs => ?_
  by_cases hn : ∃ n : ℕ, (⟨.inr n⟩ : NonCoherentAlexandrovSpace) ∈ s
  · obtain ⟨n, hn⟩ := hn
    have ho : IsOpen ({⟨.inr n⟩} : Set NonCoherentAlexandrovSpace) := by
      apply isOpen_iff.mpr
      rintro x (rfl : x = _) y (rfl|h)
      · rfl
      · cases h.1
    exact ⟨_, hn, _, ho.mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x, hx⟩ := hs
  have ho : IsOpen {y | ncle x y} := by
    apply isOpen_iff.mpr
    intro a ha b hb
    exact NonCoherentAlexandrovSpace.specLE_iff.mp
      ((NonCoherentAlexandrovSpace.specLE_iff.mpr ha).trans
        (NonCoherentAlexandrovSpace.specLE_iff.mpr hb))
  refine ⟨_, hx, _, ho.mem_nhds (Or.inl rfl), ?_⟩
  rintro ⟨b|n⟩ ⟨hy, hs⟩
  · exact (hy.resolve_right (fun h => by cases h.2)).symm
  · exact (hn ⟨n, hs⟩).elim

open Spaces.TorsionHomeoNonCompactOpenSpace Point in
/-- The markers form a chain with no maximal point in the specialization order. -/
theorem markers : ¬ScatteredSpace Point := by
  intro h
  obtain ⟨_, ⟨n, rfl⟩, U, hu, hh⟩ := ScatteredSpace.exists_isolated (range_nonempty mark)
  obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
  have he : mark (n+1) = mark n :=
    hh ⟨hvu (hv.1 n hx (show mark (n+1) ∈ tail n from Nat.le_succ _)), mem_range_self _⟩
  exact n.succ_ne_self (mark.inj he)

/-- A sheet contains a continuous injective copy of Novák's space. -/
theorem doubleNovak : ¬ScatteredSpace DoubleNovak.Space := fun _ =>
  NovakSpace.not_scatteredSpace
    (ScatteredSpace.of_injective (WithOrigins.chart_injective (p := DoubleNovak.point) false)
      (WithOrigins.continuous_chart _))

open OpenProblems.Solutions.TbeOp0265 in
/-- The embedding of Rudin's Dowker space obstructs scatteredness. -/
theorem dow :
    ¬ScatteredSpace OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker := by
  intro h
  apply RudinDowker.not_scatteredSpace
  refine ScatteredSpace.of_injective ?_ (continuous_iota RudinDowker.Space)
  intro x y he
  by_contra hn
  obtain ⟨C, hc, hxc, hyc⟩ := exists_isClopen_separating
    (isClosed_singleton (x := x)) (isClosed_singleton (x := y)) (by simpa)
  obtain ⟨_, _, _, _, hd, hx, hy⟩ := exists_separating_open RudinDowker.Space hc
  have e : emb RudinDowker.Space x = emb RudinDowker.Space y := congrArg Subtype.val he
  exact disjoint_left.mp hd (hx x (hxc rfl))
    (e.symm ▸ hy y (fun hh => disjoint_left.mp hyc hh rfl))

open OpenProblems.Solutions.Kulesza in
/-- Binary sequences using zero and one embed into Kulesza's space. -/
theorem kulesza : ¬ScatteredSpace KuleszaSpace := by
  intro h
  let b : Bool → OmegaOne := fun i => if i then Order.succ ⊥ else ⊥
  have hb (i) : ¬ Order.IsSuccLimit (b i) := by
    cases i
    · exact Order.not_isSuccLimit_bot
    · exact Order.not_isSuccLimit_succ _
  let f : (ℕ → Bool) → KuleszaSpace := fun x =>
    ⟨fun n => b (x n), hb _, fun _ h => (hb _ h).elim⟩
  apply not_subsingleton Bool
  apply scatteredSpace_pi_nat_iff.mp
  refine ScatteredSpace.of_injective (f := f) ?_ ?_
  · have hi : Function.Injective b := by
      intro i j he
      cases i <;> cases j <;> simp [b, (Order.lt_succ (⊥ : OmegaOne)).ne,
        (Order.lt_succ (⊥ : OmegaOne)).ne'] at *
    intro x y he
    exact funext fun n => hi (congrFun (congrArg Subtype.val he) n)
  · exact (continuous_pi fun n => (continuous_of_discreteTopology (f := b)).comp
      (continuous_apply n)).subtype_mk _

open S2MillerRefinements S2MillerRefinements.RatNiemytzki in
/-- The rational horizontal line in a single chart has no isolated points. -/
theorem corkscrew : ¬ScatteredSpace DeletedRatNiemytzkiCorkscrew := by
  intro h
  let r : ℚ → RatNiemytzki := fun q => ratPt q 1 one_pos
  have continuous_ratCast : Continuous ((↑) : ℚ → ℝ) := by
    rw [Metric.continuous_iff]
    intro x ε hε
    exact ⟨ε, hε, fun y hy => by rwa [Rat.dist_eq] at hy⟩
  have hr : Continuous r := by
    refine Continuous.subtype_mk ?_ _
    apply continuous_iff_continuousAt.mpr
    intro q
    exact (Niemytzki.continuousAt_ofPlane (q := ((q : ℝ), ((1 : ℚ) : ℝ)))
      (by simp)).comp (f := fun z : ℚ => ((z : ℝ), ((1 : ℚ) : ℝ)))
        (continuous_ratCast.prodMk continuous_const).continuousAt
  let f : ℚ → DeletedRatNiemytzkiCorkscrew := fun q =>
    ⟨ratNiemytzkiGluing.chart 0 (r q), by intro he; cases he⟩
  have hi : Function.Injective f := by
    intro q t he
    have e : r q = r t := (ratNiemytzkiGluing.closedEmbedding_chart 0).injective
      (congrArg Subtype.val he)
    have ee := congrArg (fun p : RatNiemytzki => p.val.toPlane.1) e
    simpa [r, toPlane_ratPt] using ee
  have := ScatteredSpace.of_injective hi
    (((ratNiemytzkiGluing.continuous_chart 0).comp hr).subtype_mk _)
  obtain ⟨x, _, U, hu, h⟩ := ScatteredSpace.exists_isolated (univ_nonempty (α := ℚ))
  obtain ⟨z, hz, hu⟩ := Filter.nonempty_of_mem (inter_mem_nhdsWithin ({x}ᶜ) hu)
  exact hz (h ⟨hu, trivial⟩)

open OrdinalFan in
/-- Away from the two apices the closed quotient map has singleton fibres. -/
theorem ordinal : ScatteredSpace OrdinalFan := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs => ?_
  let t := s \ range apex
  rcases t.eq_empty_or_nonempty with he | ht
  · have hf : s.Finite := (finite_range apex).subset (sdiff_eq_empty.mp he)
    obtain ⟨x, hx⟩ := hs
    exact ⟨x, hx, _, (hf.sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds
      (fun h => h.2 rfl), fun z hz => by by_contra h; exact hz.1 ⟨hz.2, h⟩⟩
  obtain ⟨x, hx, U, hu, hh⟩ := ScatteredSpace.exists_isolated
    (ht.preimage surjective_collapse)
  obtain ⟨V, hvu, hv, hxv⟩ := mem_nhds_iff.mp hu
  have hn : collapse x ∉ collapse '' Vᶜ := by
    rintro ⟨z, hz, he⟩
    have hx' : collapse x ∉ range apex := hx.2
    cases x with
    | pt a i =>
      have : z ∈ collapse ⁻¹' {OrdinalFan.grid a i} := he
      rw [preimage_grid] at this
      exact hz ((mem_singleton_iff.mp this).symm ▸ hxv)
    | tip _ _ => exact hx' (mem_range_self _)
    | top _ _ _ => exact hx' (mem_range_self _)
  refine ⟨_, hx.1, _, inter_mem
    ((isClosedMap_collapse _ hv.isClosed_compl).isOpen_compl.mem_nhds hn)
    ((finite_range apex).isClosed.isOpen_compl.mem_nhds hx.2), ?_⟩
  rintro y ⟨⟨hy, hya⟩, hys⟩
  obtain ⟨z, rfl⟩ := surjective_collapse y
  have hz : z ∈ V := by by_contra hh; exact hy ⟨z, hh, rfl⟩
  exact congrArg collapse (show z = x from hh ⟨hvu hz, hys, hya⟩)

end TopologyByExample.ScatteredGaps
