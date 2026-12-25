/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.LongRay
import TopologyByExample.Theorems.FixedMore
import Mathlib.Order.ConditionallyCompleteLattice.WithTop
import Mathlib.Order.OrderIsoNat
import Mathlib.Topology.Instances.ENat
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Topology.Order.WithTop

/-!
# A locally compact fan with the fixed-point property that is not countably paracompact

Let `L` be the closed long ray. The arms of the fan are copies of `L` indexed by the points of the
convergent sequence `ℕ∞`, where the end point of the limiting arm is removed. Every arm is
sequentially compact. A continuous map that moves the apex into an arm induces a continuous map of
this arm into itself, and a fixed point of the latter is a fixed point of the original map. The end
points of the other arms form closed sets which cannot be separated from the limiting arm in the
way that countable paracompactness requires.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.LongFan

open FrontierMined

variable {L : Type} [CompleteLinearOrder L] [TopologicalSpace L]

variable (L) in
/-- The cylinder without the end point of the limiting arm. -/
private abbrev Tube : Type := {p : ℕ∞ × L // p ≠ (⊤, ⊤)}

variable (L) in
/-- The points of the fan: an apex and the points of positive height. -/
private inductive Fan : Type
  | apex
  | ray (p : Tube L) (h : ⊥ < p.val.2)

open Classical in
/-- The identification map. -/
private def q (p : Tube L) : Fan L := if h : ⊥ < p.val.2 then .ray p h else .apex

private def height : Fan L → L
  | .apex => ⊥
  | .ray p _ => p.val.2

omit [TopologicalSpace L] in
private theorem q_of_pos {p : Tube L} (h : ⊥ < p.val.2) : q p = .ray p h := dite_eq_left h

omit [TopologicalSpace L] in
private theorem q_of_eq {p : Tube L} (h : p.val.2 = ⊥) : q p = .apex :=
  dite_eq_right (h ▸ lt_irrefl _)

omit [TopologicalSpace L] in
private theorem height_q (p : Tube L) : height (q p) = p.val.2 := by
  by_cases h : ⊥ < p.val.2
  · rw [q_of_pos h]
    rfl
  · rw [not_bot_lt_iff] at h
    rw [q_of_eq h, h]
    rfl

omit [TopologicalSpace L] in
private theorem q_injective {p r : Tube L} (h : ⊥ < p.val.2) (hpr : q p = q r) : p = r := by
  have h1 : ⊥ < r.val.2 := by
    rw [← height_q r, ← hpr, height_q]
    exact h
  rw [q_of_pos h, q_of_pos h1] at hpr
  exact Fan.ray.inj hpr

omit [TopologicalSpace L] in
private theorem q_eq_apex {p : Tube L} : q p = .apex ↔ p.val.2 = ⊥ := by
  refine ⟨fun h ↦ ?_, q_of_eq⟩
  rw [← height_q, h]
  rfl

private def base : Tube L := ⟨(0, ⊥), by simp⟩

omit [TopologicalSpace L] in
private theorem q_surjective : Function.Surjective (q : Tube L → Fan L)
  | .apex => ⟨base, q_of_eq rfl⟩
  | .ray p h => ⟨p, q_of_pos h⟩

private instance : TopologicalSpace (Fan L) where
  IsOpen U := IsOpen (q ⁻¹' U) ∧
    (.apex ∈ U → ∃ O ∈ 𝓝 (⊥ : L), ∀ p : Tube L, p.val.2 ∈ O → q p ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨univ, univ_mem, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h ↦ ?_⟩
    obtain ⟨O, hO, h1⟩ := hU.2 h.1
    obtain ⟨O', hO', h2⟩ := hV.2 h.2
    exact ⟨O ∩ O', inter_mem hO hO', fun p hp ↦ ⟨h1 p hp.1, h2 p hp.2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨U, hU, h⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨O, hO, h1⟩ := (hS U hU).2 h
      exact ⟨O, hO, fun p hp ↦ ⟨U, hU, h1 p hp⟩⟩

private theorem continuous_q : Continuous (q : Tube L → Fan L) :=
  continuous_def.mpr fun _ hU ↦ hU.1

private theorem continuous_height : Continuous (height : Fan L → L) := by
  refine continuous_def.mpr fun O hO ↦ ⟨?_, fun h ↦ ⟨O, hO.mem_nhds h, fun p hp ↦ ?_⟩⟩
  · convert hO.preimage (continuous_snd.comp (continuous_subtypeVal (p := (· ≠ (⊤, ⊤))))) using 1
    ext p
    exact iff_of_eq (congrArg (· ∈ O) (height_q p))
  · exact (show height (q p) ∈ O from (height_q p).symm ▸ hp)

variable [OrderTopology L]

omit [OrderTopology L] in
/-- Open sets of points of positive height. -/
private theorem isOpen_image {U : Set (Tube L)} (hU : IsOpen U) (h : ∀ p ∈ U, ⊥ < p.val.2) :
    IsOpen (q '' U) := by
  refine ⟨?_, fun ⟨p, hp, h'⟩ ↦ absurd (q_eq_apex.mp h') (h p hp).ne'⟩
  convert hU using 1
  ext p
  refine ⟨fun ⟨r, hr, h'⟩ ↦ ?_, fun hp ↦ ⟨p, hp, rfl⟩⟩
  exact q_injective (h r hr) h' ▸ hr

private theorem isOpen_pos : IsOpen {p : Tube L | ⊥ < p.val.2} :=
  isOpen_Ioi.preimage (continuous_snd.comp continuous_subtypeVal)

private theorem isClosed_image {C : Set (Tube L)} (hC : IsCompact C) : IsClosed (q '' C) := by
  have hcl : IsClosed C := hC.isClosed
  have h0 : IsClosed {p : Tube L | p.val.2 = ⊥} :=
    isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  by_cases h : ∃ p ∈ C, p.val.2 = ⊥
  · obtain ⟨p, hp, hp'⟩ := h
    refine isOpen_compl_iff.mp ⟨?_, fun h ↦ absurd ⟨p, hp, q_of_eq hp'⟩ h⟩
    convert (hcl.union h0).isOpen_compl using 1
    ext r
    refine not_congr ⟨fun ⟨s, hs, h⟩ ↦ ?_, fun h ↦ ?_⟩
    · by_cases hs' : ⊥ < s.val.2
      · exact .inl (q_injective hs' h ▸ hs)
      · rw [not_bot_lt_iff] at hs'
        exact .inr (q_eq_apex.mp (h ▸ q_of_eq hs'))
    · rcases h with h | h
      · exact ⟨r, h, rfl⟩
      · exact ⟨p, hp, (q_of_eq hp').trans (q_of_eq h).symm⟩
  · push Not at h
    have h1 : q ⁻¹' (q '' C) = C := by
      ext r
      refine ⟨fun ⟨s, hs, h'⟩ ↦ ?_, fun hr ↦ ⟨r, hr, rfl⟩⟩
      exact q_injective (bot_lt_iff_ne_bot.mpr (h s hs)) h' ▸ hs
    refine isOpen_compl_iff.mp ⟨by rw [preimage_compl, h1]; exact hcl.isOpen_compl, fun _ ↦ ?_⟩
    have h2 : IsClosed ((fun p : Tube L ↦ p.val.2) '' C) :=
      (hC.image (continuous_snd.comp continuous_subtypeVal)).isClosed
    refine ⟨((fun p : Tube L ↦ p.val.2) '' C)ᶜ,
      h2.isOpen_compl.mem_nhds fun ⟨p, hp, hp'⟩ ↦ h p hp hp', fun p hp ⟨r, hr, hr'⟩ ↦ hp ?_⟩
    exact ⟨r, hr, by simpa only [height_q] using congrArg height hr'⟩

/-! ### Local compactness -/

private theorem locallyRelativelyCompact [Nontrivial L] [DenselyOrdered L] :
    TopologyByExample.LocallyRelativelyCompactSpace (Fan L) := by
  refine locallyRelativelyCompactSpace_iff_closed.mpr fun x ↦ ?_
  have : CompactSpace L := inferInstance
  have hopen : IsOpen {p : ℕ∞ × L | p ≠ (⊤, ⊤)} := isOpen_ne
  have : LocallyCompactSpace (Tube L) := hopen.locallyCompactSpace
  cases x with
  | ray p h =>
    obtain ⟨C, hC, hp⟩ := exists_compact_mem_nhds p
    refine ⟨q '' C, ?_, isClosed_image hC, hC.image continuous_q⟩
    have h1 := isOpen_image (U := interior C ∩ {p | ⊥ < p.val.2})
      (isOpen_interior.inter isOpen_pos) fun p hp ↦ hp.2
    refine mem_of_superset (h1.mem_nhds ⟨p, ⟨mem_interior_iff_mem_nhds.mpr hp, h⟩, q_of_pos h⟩) ?_
    exact image_mono fun p hp ↦ interior_subset hp.1
  | apex =>
    obtain ⟨c, hc, hc'⟩ := exists_between (bot_lt_top (α := L))
    let C : Set (Tube L) := {p | p.val.2 ≤ c}
    have hC : IsCompact C := by
      rw [Subtype.isCompact_iff]
      have h1 : IsCompact ((univ : Set ℕ∞) ×ˢ Iic c) := isCompact_univ.prod isClosed_Iic.isCompact
      convert h1 using 1
      ext p
      refine ⟨fun ⟨r, hr, h⟩ ↦ h ▸ ⟨trivial, hr⟩, fun hp ↦ ⟨⟨p, fun h ↦ ?_⟩, hp.2, rfl⟩⟩
      have h2 : p.2 = ⊤ := congrArg Prod.snd h
      exact hc'.not_ge (h2.symm.le.trans hp.2)
    refine ⟨q '' C, ?_, isClosed_image hC, hC.image continuous_q⟩
    have h1 : IsOpen {x : Fan L | height x < c} := isOpen_Iio.preimage continuous_height
    refine mem_of_superset (h1.mem_nhds hc) fun x hx ↦ ?_
    obtain ⟨p, rfl⟩ := q_surjective x
    exact ⟨p, (height_q p ▸ (show height (q p) < c from hx)).le, rfl⟩

/-! ### Failure of countable paracompactness -/

private def tip (n : ℕ) : Tube L := ⟨(n, ⊤), by simp⟩

private theorem not_countablyParacompact [Nontrivial L]
    (hL : ∀ a : ℕ → L, (∀ n, a n < ⊤) → ∃ b < ⊤, ∀ n, a n < b) :
    ¬ TopologyByExample.CountablyParacompactSpace (Fan L) := by
  intro h
  let F (n : ℕ) : Set (Tube L) := {p | p.val.2 = ⊤ ∧ (n : ℕ∞) ≤ p.val.1}
  let U (n : ℕ) : Set (Fan L) := (q '' F n)ᶜ
  have hF (n : ℕ) : q ⁻¹' (q '' F n) = F n := by
    ext r
    refine ⟨fun ⟨s, hs, h'⟩ ↦ ?_, fun hr ↦ ⟨r, hr, rfl⟩⟩
    exact q_injective (hs.1.symm ▸ bot_lt_top) h' ▸ hs
  have hU (n : ℕ) : IsOpen (U n) := by
    refine ⟨?_, fun _ ↦ ⟨Iio ⊤, Iio_mem_nhds bot_lt_top, fun p hp hp' ↦ ?_⟩⟩
    · rw [preimage_compl, hF]
      refine IsClosed.isOpen_compl (self := ?_)
      exact (isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)).inter
        (isClosed_Ici.preimage (continuous_fst.comp continuous_subtypeVal))
    · exact (show p.val.2 < ⊤ from hp).ne ((hF n).subset hp').1
  have hcov : ⋃₀ range U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨p, rfl⟩ := q_surjective x
    by_cases hp : p.val.2 = ⊤
    · have h1 : p.val.1 ≠ ⊤ := fun h ↦ p.property (Prod.ext h hp)
      obtain ⟨n, hn⟩ := ENat.ne_top_iff_exists.mp h1
      refine ⟨_, ⟨n + 1, rfl⟩, fun h2 ↦ ?_⟩
      have h3 := ((hF (n + 1)).subset h2).2
      rw [← hn] at h3
      exact absurd (Nat.cast_le.mp h3) (by omega)
    · exact ⟨_, ⟨0, rfl⟩, fun h2 ↦ hp ((hF 0).subset h2).1⟩
  obtain ⟨V, hV, hVc, hVf, hVU⟩ := h.locallyFinite_refinement _ (countable_range U)
    (forall_mem_range.mpr hU) hcov
  have h1 (n : ℕ) : ∃ v ∈ V, q (tip n) ∈ v ∧ ∃ a < ⊤, ∀ t, a < t → ∀ h, q ⟨(n, t), h⟩ ∈ v := by
    obtain ⟨v, hv, hn⟩ := (hVc.symm.subset (mem_univ (q (tip n))) : _ ∈ ⋃₀ V)
    refine ⟨v, hv, hn, ?_⟩
    let j (t : L) : Tube L := ⟨((n : ℕ∞), t), by simp⟩
    have hj : Continuous j := by
      refine Continuous.subtype_mk ?_ _
      fun_prop
    have h2 : IsOpen (j ⁻¹' (q ⁻¹' v)) := ((hV v hv).preimage continuous_q).preimage hj
    obtain ⟨a, ha, h3⟩ := exists_Ioc_subset_of_mem_nhds (h2.mem_nhds hn)
      (⟨⊥, bot_lt_top⟩ : ∃ l, l < (⊤ : L))
    exact ⟨a, ha, fun t ht _ ↦ h3 ⟨ht, le_top⟩⟩
  choose v hv hn a ha hav using h1
  obtain ⟨b, hb, hab⟩ := hL a ha
  have hz (m : ℕ∞) : (m, b) ≠ ((⊤, ⊤) : ℕ∞ × L) := fun h ↦ hb.ne (congrArg Prod.snd h)
  let j (m : ℕ∞) : Tube L := ⟨(m, b), hz m⟩
  have hj : Continuous j := by
    refine Continuous.subtype_mk ?_ _
    fun_prop
  obtain ⟨W, hW, hWf⟩ := hVf (q (j ⊤))
  have h2 : ∀ᶠ n : ℕ in atTop, q (j n) ∈ W :=
    ((continuous_q.comp hj).tendsto ⊤ |>.comp ENat.tendsto_natCast_nhds_top) hW
  obtain ⟨N, hN⟩ := eventually_atTop.mp h2
  have h3 : (v '' Ici N).Finite := by
    refine (hWf.image Subtype.val).subset ?_
    rintro _ ⟨n, hn', rfl⟩
    exact ⟨⟨v n, hv n⟩, ⟨_, hav n b (hab n) (hz n), hN n hn'⟩, rfl⟩
  have h4 (w : Set (Fan L)) (hw : w ∈ V) : ∃ k, ∀ m, k ≤ m → q (tip m) ∉ w := by
    obtain ⟨_, ⟨k, rfl⟩, hk⟩ := hVU w hw
    exact ⟨k, fun m hm h ↦ hk h ⟨_, ⟨rfl, Nat.cast_le.mpr hm⟩, rfl⟩⟩
  choose! k hk using h4
  obtain ⟨M, hM⟩ := (h3.image k).bddAbove
  exact hk _ (hv (max N M)) _ ((hM ⟨_, ⟨_, le_max_left N M, rfl⟩, rfl⟩).trans (le_max_right N M))
    (hn _)

/-! ### The fixed-point property -/

private def Allowed (y : ℕ∞) : Set L := {t | (y, t) ≠ (⊤, ⊤)}

omit [TopologicalSpace L] [OrderTopology L] in
private theorem allowed_of_le {y : ℕ∞} {s t : L} (ht : t ∈ Allowed y) (h : s ≤ t) :
    s ∈ Allowed y := by
  intro h'
  rw [Prod.mk.injEq] at h'
  exact ht (Prod.ext h'.1 (top_le_iff.mp (h'.2 ▸ h)))

private def arm (y : ℕ∞) (t : Allowed (L := L) y) : Fan L := q ⟨(y, t.val), t.property⟩

omit [OrderTopology L] in
private theorem continuous_arm (y : ℕ∞) : Continuous (arm (L := L) y) := by
  refine continuous_q.comp (Continuous.subtype_mk ?_ _)
  fun_prop

private theorem fixedPointProperty [DenselyOrdered L]
    (hs : ∀ y, SeqCompactSpace (Allowed (L := L) y)) :
    TopologyByExample.FixedPointProperty (Fan L) where
  out f hf := by
    classical
    cases h0 : f .apex with
    | apex => exact ⟨_, h0⟩
    | ray p₀ hp₀ =>
      obtain ⟨⟨y, t₀⟩, ht₀⟩ := p₀
      let S : Set L := Allowed y
      have hbot : ⊥ ∈ S := allowed_of_le ht₀ bot_le
      let u (s : S) : Fan L := f (arm y s)
      have hu : Continuous u := hf.comp (continuous_arm y)
      have hu0 : u ⟨⊥, hbot⟩ = .ray ⟨(y, t₀), ht₀⟩ hp₀ := by
        rw [← h0]
        exact congrArg f (q_of_eq rfl)
      -- the map stays in the arm before it meets the apex
      have hstay (s : S) (h : ∀ r ≤ s, u r ≠ .apex) : ∃ r : S, u s = arm y r := by
        have h1 (r : S) (hr : r ≤ s) : ∃ p : Tube L, ⊥ < p.val.2 ∧ q p = u r := by
          obtain ⟨p, hp⟩ := q_surjective (u r)
          exact ⟨p, bot_lt_iff_ne_bot.mpr fun h' ↦ h r hr (hp ▸ q_of_eq h'), hp⟩
        have : Nonempty (Tube L) := ⟨base⟩
        choose! g hg hg' using h1
        have h2 : ContinuousOn g (Iic s) := by
          refine continuousOn_iff_continuous_domRestrict.mpr (continuous_def.mpr fun O hO ↦ ?_)
          have h3 := (isOpen_image (hO.inter isOpen_pos) fun p hp ↦ hp.2).preimage
            (hu.comp (continuous_subtypeVal (p := (· ∈ Iic s))))
          convert h3 using 1
          ext r
          refine ⟨fun hr ↦ ⟨g r, ⟨hr, hg r r.property⟩, hg' r r.property⟩, fun ⟨p, hp, hr⟩ ↦ ?_⟩
          have h4 : p = g r := q_injective hp.2 (hr.trans (hg' r r.property).symm)
          exact show g r ∈ O from h4 ▸ hp.1
        have h5 : IsPreconnected (Iic s) := by
          have h6 : IsPreconnected (Subtype.val '' Iic s) := by
            have : Subtype.val '' Iic s = Iic s.val := by
              ext t
              exact ⟨fun ⟨r, hr, h⟩ ↦ h ▸ hr, fun ht ↦ ⟨⟨t, allowed_of_le s.property ht⟩, ht, rfl⟩⟩
            rw [this]
            exact isPreconnected_Iic
          exact IsInducing.subtypeVal.isPreconnected_image.mp h6
        have h7 := (h5.image _ ((continuous_fst.comp
          continuous_subtypeVal).comp_continuousOn h2)).subsingleton
          ⟨s, le_rfl, rfl⟩ ⟨⟨⊥, hbot⟩, (bot_le : ⊥ ≤ s.val), rfl⟩
        have h8 : g ⟨⊥, hbot⟩ = ⟨(y, t₀), ht₀⟩ := by
          refine q_injective (hg _ (bot_le : ⊥ ≤ s.val)) ?_
          rw [hg' _ (bot_le : ⊥ ≤ s.val), hu0, q_of_pos hp₀]
        have h9 : (g s).val.1 = y := h7.trans (congrArg (fun p ↦ p.val.1) h8)
        have h10 : (g s).val = (y, (g s).val.2) := Prod.ext h9 rfl
        refine ⟨⟨(g s).val.2, fun h ↦ (g s).property (h10.trans h)⟩, ?_⟩
        rw [← hg' s le_rfl]
        exact congrArg q (Subtype.ext h10)
      have hfix (s : S) (h : ∀ r ≤ s, u r ≠ .apex) (h' : height (u s) = s.val) :
          f (arm y s) = arm y s := by
        obtain ⟨r, hr⟩ := hstay s h
        have h1 : r = s := Subtype.ext (by
          rw [← h', hr]
          exact (height_q ⟨(y, r.val), r.property⟩).symm)
        exact hr.trans (h1 ▸ rfl)
      have hmem (s : S) (h : ∀ r ≤ s, u r ≠ .apex) : height (u s) ∈ S := by
        obtain ⟨r, hr⟩ := hstay s h
        rw [hr, show height (arm y r) = r.val from height_q _]
        exact r.property
      have : SeqCompactSpace S := hs y
      have : PreconnectedSpace S := by
        refine Subtype.preconnectedSpace (OrdConnected.isPreconnected ⟨fun a _ b hb c hc ↦ ?_⟩)
        exact allowed_of_le hb hc.2
      have : Nonempty S := ⟨⟨⊥, hbot⟩⟩
      have hS : TopologyByExample.FixedPointProperty S := fixedPoint_of_order
      by_cases hz : ∃ s, u s = .apex
      · -- the first zero
        let Z : Set S := {s | u s = .apex}
        have hZc : IsClosed Z := by
          have h1 : IsClosed ({.apex} : Set (Fan L)) := by
            have : ({.apex} : Set (Fan L)) = height ⁻¹' {⊥} := by
              ext x
              obtain ⟨p, rfl⟩ := q_surjective x
              exact q_eq_apex.trans (by rw [← height_q p]; rfl)
            exact this ▸ isClosed_singleton.preimage continuous_height
          exact h1.preimage hu
        obtain ⟨z, hz⟩ := hz
        have h1 : sInf (Subtype.val '' Z) ∈ closure (Subtype.val '' Z) :=
          csInf_mem_closure ⟨_, z, hz, rfl⟩ (OrderBot.bddBelow _)
        have h2 : sInf (Subtype.val '' Z) ∈ S :=
          allowed_of_le z.property (sInf_le ⟨z, hz, rfl⟩)
        let m : S := ⟨_, h2⟩
        have hm : u m = .apex := hZc.closure_subset (closure_subtype.mpr h1)
        have hm' (r : S) (hr : r < m) : u r ≠ .apex := fun h ↦
          (show r.val < m.val from hr).not_ge (sInf_le ⟨r, h, rfl⟩)
        let g (s : S) : L := if s ≤ m then height (u s) else ⊥
        have hg : Continuous g := by
          refine Continuous.if_le (continuous_height.comp hu) continuous_const continuous_id
            continuous_const fun s hs ↦ ?_
          have hs' : s = m := hs
          rw [hs', hm]
          rfl
        have hgS (s : S) : g s ∈ S := by
          by_cases h : s ≤ m
          · rw [show g s = _ from ite_eq_left h]
            rcases h.eq_or_lt with rfl | h
            · exact hm ▸ hbot
            · exact hmem s fun r hr ↦ hm' r (hr.trans_lt h)
          · rw [show g s = _ from ite_eq_right h]
            exact hbot
        obtain ⟨s, hs⟩ := hS.out (fun s ↦ ⟨g s, hgS s⟩) (hg.subtype_mk _)
        have hs' : g s = s.val := congrArg Subtype.val hs
        have hne : s ≠ ⟨⊥, hbot⟩ := by
          rintro rfl
          rw [show g _ = _ from ite_eq_left (bot_le : ⊥ ≤ m.val), hu0] at hs'
          exact hp₀.ne' hs'
        have h3 : s ≤ m := by
          by_contra h
          rw [show g s = _ from ite_eq_right h] at hs'
          exact hne (Subtype.ext hs'.symm)
        rw [show g s = _ from ite_eq_left h3] at hs'
        have h4 : s < m := h3.lt_of_ne fun h ↦ hne (Subtype.ext (by
          rw [← hs', h, hm]
          rfl))
        exact ⟨_, hfix s (fun r hr ↦ hm' r (hr.trans_lt h4)) hs'⟩
      · push Not at hz
        obtain ⟨s, hs⟩ := hS.out (fun s ↦ ⟨height (u s), hmem s fun r _ ↦ hz r⟩)
          ((continuous_height.comp hu).subtype_mk _)
        exact ⟨_, hfix s (fun r _ ↦ hz r) (congrArg Subtype.val hs)⟩

/-! ### The closed long ray -/

private theorem seqCompact : SeqCompactSpace L where
  isSeqCompact_univ x _ := by
    obtain ⟨g, hg⟩ := exists_increasing_or_nonincreasing_subseq (· < ·) x
    rcases hg with hg | hg
    · exact ⟨_, mem_univ _, g, g.strictMono,
        tendsto_atTop_iSup (strictMono_nat_of_lt_succ fun n ↦ hg n _ (Nat.lt_succ_self n)).monotone⟩
    · exact ⟨_, mem_univ _, g, g.strictMono, tendsto_atTop_iInf
        (antitone_nat_of_succ_le fun n ↦ not_lt.mp (hg n _ (Nat.lt_succ_self n)))⟩

private theorem seqCompact_allowed (hL : ∀ a : ℕ → L, (∀ n, a n < ⊤) → ∃ b < ⊤, ∀ n, a n < b)
    (y : ℕ∞) : SeqCompactSpace (Allowed (L := L) y) where
  isSeqCompact_univ x _ := by
    have := seqCompact (L := L)
    obtain ⟨t, -, φ, hφ, ht⟩ := isSeqCompact_univ (X := L) (x := fun n ↦ (x n).val)
      fun _ ↦ mem_univ _
    have h1 : t ∈ Allowed y := by
      by_cases hy : y = ⊤
      · subst hy
        obtain ⟨b, hb, h⟩ := hL (fun n ↦ (x n).val) fun n ↦
          lt_top_iff_ne_top.mpr fun h ↦ (x n).property (Prod.ext rfl h)
        have h2 : t ≤ b := le_of_tendsto' ht fun n ↦ (h _).le
        exact fun h ↦ (h2.trans_lt hb).ne (congrArg Prod.snd h)
      · exact fun h ↦ hy (congrArg Prod.fst h)
    exact ⟨⟨t, h1⟩, mem_univ _, φ, hφ, tendsto_subtype_rng.mpr ht⟩

private theorem longRay_bounded (a : ℕ → WithTop LongRay) (ha : ∀ n, a n < ⊤) :
    ∃ b < ⊤, ∀ n, a n < b := by
  choose r hr using fun n ↦ WithTop.ne_top_iff_exists.mp (ha n).ne
  obtain ⟨b, hb⟩ := LongRay.bddAbove_of_countable (countable_range r)
  obtain ⟨c, hc⟩ := exists_gt b
  exact ⟨c, WithTop.coe_lt_top c, fun n ↦ hr n ▸
    WithTop.coe_lt_coe.mpr ((hb (mem_range_self n)).trans_lt hc)⟩

/-- There is a locally compact space with the fixed-point property that is not countably
paracompact. -/
public theorem op11147 : Curated100Frontier11147 :=
  ⟨Fan (WithTop LongRay), inferInstance, fixedPointProperty (seqCompact_allowed longRay_bounded),
    locallyRelativelyCompact, not_countablyParacompact longRay_bounded⟩

end TopologyByExample.OpenProblems.Resolved.LongFan
