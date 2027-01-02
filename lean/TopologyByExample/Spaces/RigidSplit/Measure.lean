/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Basic.ENNReal.Basic
public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.Topology.Clopen
public import TopologyByExample.Spaces.RigidSplit.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.MeasureTheory.Measure.Regular

/-!
# Continuous injections do not decrease the measure

We measure a subset of the group of sequences with the points of the rigid subgroup `G` doubled by
the Haar measure of its projection to the group of sequences. Let `u` be a continuous injection of a
clopen set `C` into the space. With countably many exceptions the two points over a member of `G`
have images over the same sequence. So `u` induces a function `g` on the projection of `C`, which
is continuous outside a countable set and maps `G` to `G`. By the rigidity of `G` it is made up
of countably many pieces on each of which it is a constant or a translation. Each fibre
of the projection has at most two points, and so a point has at most one inverse image under `g` if
one of the inverse images belongs to `G`. Hence `g` is constant only on countable sets, and the
images of two pieces with different translations have a countable intersection. It follows that
the measure of `C` is not greater than the measure of the image of `C` under `u`.

In particular a continuous injection of a clopen set into itself is surjective.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

noncomputable section

open Set Function Filter Topology TopologicalSpace MeasureTheory
open scoped ENNReal

namespace TopologyByExample.RigidSplit

open RigidGroup

instance : BorelSpace Seq := Pi.borelSpace

/-- The Haar measure on the group of sequences. -/
def mu : Measure Seq := Measure.addHaarMeasure ⊤

instance : mu.IsAddHaarMeasure :=
  inferInstanceAs (Measure.addHaarMeasure (⊤ : PositiveCompacts Seq)).IsAddHaarMeasure

instance : (𝓝[≠] (0 : Seq)).NeBot := by
  refine mem_closure_iff_nhdsWithin_neBot.1
    (mem_closure_of_tendsto (f := fun n ↦ Pi.single n (1 : ZMod 2)) (b := atTop) ?_ ?_)
  · refine tendsto_pi_nhds.2 fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    simp [hn.ne]
  · refine .of_forall fun n h ↦ ?_
    exact absurd (Pi.single_eq_zero_iff.1 h) one_ne_zero

theorem countable_null {N : Set Seq} (hN : N.Countable) : mu N = 0 := hN.measure_zero mu

/-- The measure of the projection of a set. -/
public def size (C : Set Split) : ℝ≥0∞ := mu (proj '' C)

public theorem size_mono {C D : Set Split} (h : C ⊆ D) : size C ≤ size D :=
  measure_mono (image_mono h)

public theorem size_empty : size ∅ = 0 := by
  rw [size, image_empty, measure_empty]

public theorem size_ne_top (C : Set Split) : size C ≠ ∞ := measure_ne_top _ _

public theorem size_union_le (C D : Set Split) : size (C ∪ D) ≤ size C + size D := by
  rw [size, image_union]
  exact measure_union_le _ _

/-- Nonempty open sets have positive measure. -/
public theorem size_pos {U : Set Split} (hU : IsOpen U) (hn : U.Nonempty) : 0 < size U := by
  obtain ⟨p, hp⟩ := hn
  obtain ⟨c, k, h⟩ := exists_cylinder (hU.mem_nhds hp)
  refine lt_of_lt_of_le ?_ (size_mono h)
  have h1 : proj '' cylinder c k = {x | ∀ i < k, x i = c i} := by
    ext x
    constructor
    · rintro ⟨q, hq, rfl⟩
      exact hq
    · intro hx
      exact ⟨pt x 0, hx, proj_pt x 0⟩
  have h2 : IsOpen {x : Seq | ∀ i < k, x i = c i} := by
    have : {x : Seq | ∀ i < k, x i = c i} = ⋂ i ∈ Iio k, {x : Seq | x i = c i} := by
      ext x
      simp
    rw [this]
    exact (finite_Iio k).isOpen_biInter fun i _ ↦ (isClopen_eq (continuous_apply i) (c i)).isOpen
  rw [size, h1]
  exact h2.measure_pos mu ⟨c, fun i _ ↦ rfl⟩

/-- Every point has arbitrarily small neighbourhoods of small measure. -/
public theorem exists_small {p : Split} {U : Set Split} (hU : U ∈ 𝓝 p) {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ V, IsClopen V ∧ p ∈ V ∧ V ⊆ U ∧ size V < ε := by
  obtain ⟨W, hW, hWo, hWe⟩ := ({proj p} : Set Seq).exists_isOpen_lt_of_lt (μ := mu) ε (by
    rw [countable_null (countable_singleton _)]
    exact hε)
  have h1 : proj ⁻¹' W ∈ 𝓝 p :=
    (hWo.preimage continuous_proj).mem_nhds (hW (mem_singleton _))
  obtain ⟨V, ⟨hV, hpV⟩, hVU⟩ := (nhds_basis_isClopen p).mem_iff.1 (inter_mem hU h1)
  refine ⟨V, hV, hpV, fun x hx ↦ (hVU hx).1, (measure_mono ?_).trans_lt hWe⟩
  rintro _ ⟨x, hx, rfl⟩
  exact (hVU hx).2

/-- A clopen set separates the two points over a sequence for finitely many sequences only. -/
public theorem finite_split {D : Set Split} (hD : IsClopen D) :
    {t : Seq | ¬(pt t 0 ∈ D ↔ pt t 1 ∈ D)}.Finite := by
  have h (p : Split) : ∃ V ∈ 𝓝 p, ∀ t, t ≠ proj p → pt t 0 ∈ V → (pt t 0 ∈ D ↔ pt t 1 ∈ D) := by
    by_cases hp : p ∈ D
    · obtain ⟨V, hV, hVD, h⟩ := exists_saturated (hD.isOpen.mem_nhds hp)
      exact ⟨V, hV, fun t ht h0 ↦
        iff_of_true (hVD h0) (hVD (h _ _ ((proj_pt _ _).trans (proj_pt _ _).symm) ht h0))⟩
    · obtain ⟨V, hV, hVD, h⟩ := exists_saturated (hD.compl.isOpen.mem_nhds hp)
      exact ⟨V, hV, fun t ht h0 ↦
        iff_of_false (hVD h0) (hVD (h _ _ ((proj_pt _ _).trans (proj_pt _ _).symm) ht h0))⟩
  choose V hV hVs using h
  obtain ⟨s, hs⟩ := CompactSpace.elim_nhds_subcover V hV
  refine (s.finite_toSet.image proj).subset fun t ht ↦ ?_
  obtain ⟨p, hp, hpt⟩ := mem_iUnion₂.1 (show pt t 0 ∈ ⋃ x ∈ s, V x from hs ▸ mem_univ _)
  by_contra h
  exact ht (hVs p t (fun h1 ↦ h ⟨p, hp, h1.symm⟩) hpt)

theorem mem_or {p : Split} {D : Set Split} (h : p ∈ D) :
    pt (proj p) 0 ∈ D ∨ pt (proj p) 1 ∈ D := by
  rcases eq_pt p with h1 | h1
  · exact .inl (by rwa [← h1])
  · exact .inr (by rwa [← h1])

/-- The measure is additive for a clopen set and a set that is disjoint from it. -/
public theorem size_union {D E : Set Split} (hD : IsClopen D) (h : Disjoint D E) :
    size (D ∪ E) = size D + size E := by
  rw [size, image_union]
  have hm := (hD.isClosed.isCompact.image continuous_proj).measurableSet
  refine measure_union₀' hm.nullMeasurableSet
    (countable_null ((finite_split hD).countable.mono ?_))
  rintro _ ⟨⟨p, hp, rfl⟩, ⟨q, hq, hpq⟩⟩ h1
  have hq' : q ∉ D := fun h2 ↦ disjoint_left.1 h h2 hq
  have h2 : pt (proj p) 0 ∈ D ∧ pt (proj p) 1 ∈ D := by
    rcases mem_or hp with h2 | h2
    · exact ⟨h2, h1.1 h2⟩
    · exact ⟨h1.2 h2, h2⟩
  rcases eq_pt q with h3 | h3 <;> rw [hpq] at h3
  · exact hq' (h3 ▸ h2.1)
  · exact hq' (h3 ▸ h2.2)

/-- Three points over the same sequence are not pairwise different. -/
theorem fibre {p q r : Split} (h1 : proj p = proj q) (h2 : proj p = proj r) :
    p = q ∨ p = r ∨ q = r := by
  have hp := eq_pt p
  have hq := eq_pt q
  have hr := eq_pt r
  rw [← h1] at hq
  rw [← h2] at hr
  rcases hp with hp | hp <;> rcases hq with hq | hq <;> rcases hr with hr | hr
  all_goals first
    | exact .inl (hp.trans hq.symm)
    | exact .inr (.inl (hp.trans hr.symm))
    | exact .inr (.inr (hq.trans hr.symm))

section Injection

variable {C : Set Split} {u : Split → Split}

/-- The sequences over which `u` does not induce a function. -/
def bad (C : Set Split) (u : Split → Split) : Set Seq :=
  {t | ¬(pt t 0 ∈ C ↔ pt t 1 ∈ C)} ∪ ⋃ n, {t | ¬(pt t 0 ∈ C ∩ {q | proj (u q) n = 0} ↔
    pt t 1 ∈ C ∩ {q | proj (u q) n = 0})}

theorem countable_bad (hC : IsClopen C) (hu : ContinuousOn u C) : (bad C u).Countable := by
  refine (finite_split hC).countable.union (countable_iUnion fun n ↦ (finite_split ?_).countable)
  have h1 : ContinuousOn (fun q ↦ proj (u q) n) C :=
    ((continuous_apply n).comp continuous_proj).comp_continuousOn hu
  exact h1.preimage_isClopen_of_isClopen hC (isClopen_discrete {0})

theorem mem_iff {t : Seq} (ht : t ∉ bad C u) : pt t 0 ∈ C ↔ pt t 1 ∈ C :=
  not_not.1 fun h ↦ ht (.inl h)

theorem proj_eq {t : Seq} (ht : t ∉ bad C u) (h : pt t 0 ∈ C) :
    proj (u (pt t 0)) = proj (u (pt t 1)) := by
  funext n
  have h1 : pt t 0 ∈ C ∩ {q | proj (u q) n = 0} ↔ pt t 1 ∈ C ∩ {q | proj (u q) n = 0} :=
    not_not.1 fun h ↦ ht (.inr (mem_iUnion.2 ⟨n, h⟩))
  have h2 : proj (u (pt t 0)) n = 0 ↔ proj (u (pt t 1)) n = 0 :=
    ⟨fun h3 ↦ (h1.1 ⟨h, h3⟩).2, fun h3 ↦ (h1.2 ⟨(mem_iff ht).1 h, h3⟩).2⟩
  have h3 : ∀ a b : ZMod 2, (a = 0 ↔ b = 0) → a = b := by decide
  exact h3 _ _ h2

open Classical in
/-- The function on the group of sequences that is induced by `u` over `C`. -/
def induced (C : Set Split) (u : Split → Split) (t : Seq) : Seq :=
  if pt t 0 ∈ C then proj (u (pt t 0)) else t

theorem induced_eq {t : Seq} (h : pt t 0 ∈ C) : induced C u t = proj (u (pt t 0)) :=
  ite_eq_left h

theorem eventually_fibre {t : Seq} {p : Split → Prop} (h0 : ∀ᶠ q in 𝓝 (pt t 0), p q)
    (h1 : ∀ᶠ q in 𝓝 (pt t 1), p q) : ∀ᶠ s in 𝓝 t, p (pt s 0) := by
  have h := continuous_proj.isClosedMap.eventually_nhds_fiber (p := p) t fun q hq ↦ by
    have hq' : proj q = t := hq
    rcases eq_pt q with h | h <;> rw [h, hq'] <;> assumption
  exact h.mono fun s hs ↦ hs _ rfl

theorem continuousOn_induced (hC : IsClopen C) (hu : ContinuousOn u C) :
    ContinuousOn (induced C u) (bad C u)ᶜ := by
  intro t ht
  refine ContinuousAt.continuousWithinAt ?_
  by_cases h : pt t 0 ∈ C
  · intro W hW
    have h1 {q : Split} (hq : q ∈ C) (he : proj (u q) = induced C u t) :
        ∀ᶠ r in 𝓝 q, r ∈ C ∧ proj (u r) ∈ W := by
      have h2 : ContinuousAt (fun r ↦ proj (u r)) q :=
        continuous_proj.continuousAt.comp (hu.continuousAt (hC.isOpen.mem_nhds hq))
      refine (hC.isOpen.eventually_mem hq).and (h2.eventually_mem ?_)
      rwa [he]
    refine mem_map.2 ((eventually_fibre (h1 h (induced_eq h).symm)
      (h1 ((mem_iff ht).1 h) ((proj_eq ht h).symm.trans (induced_eq h).symm))).mono fun s hs ↦ ?_)
    rw [induced_eq hs.1]
    exact hs.2
  · refine continuousAt_id.congr ?_
    refine (eventually_fibre (hC.compl.isOpen.eventually_mem h)
      (hC.compl.isOpen.eventually_mem fun h1 ↦ h ((mem_iff ht).2 h1))).mono fun s hs ↦ ?_
    exact (ite_eq_right hs).symm

theorem induced_mem (hi : InjOn u C) {t : Seq} (hG : t ∈ G) (ht : t ∉ bad C u) :
    induced C u t ∈ G := by
  by_cases h : pt t 0 ∈ C
  · rw [induced_eq h]
    by_contra h1
    exact pt_ne hG (hi h ((mem_iff ht).1 h) (eq_of_proj (proj_eq ht h) h1))
  · rwa [induced, ite_eq_right h]

/-- A member of the rigid subgroup does not share its value with another sequence. -/
theorem induced_ne (hi : InjOn u C) {s t : Seq} (hG : s ∈ G) (hs : s ∉ bad C u)
    (hsC : pt s 0 ∈ C) (htC : pt t 0 ∈ C) (h : s ≠ t) : induced C u s ≠ induced C u t := by
  rw [induced_eq hsC, induced_eq htC]
  intro he
  have hst (i j : ZMod 2) : pt s i ≠ pt t j := fun h1 ↦ h (congrArg proj h1)
  have hsC' := (mem_iff hs).1 hsC
  rcases fibre (proj_eq hs hsC) he with h1 | h1 | h1
  · exact pt_ne hG (hi hsC hsC' h1)
  · exact hst _ _ (hi hsC htC h1)
  · exact hst _ _ (hi hsC' htC h1)

/-- The sequences over `C` at which `u` induces a function. -/
def good (C : Set Split) (u : Split → Split) : Set Seq := {t | t ∉ bad C u ∧ pt t 0 ∈ C}

theorem isGδ_good (hC : IsClopen C) (hu : ContinuousOn u C) : IsGδ (good C u) := by
  have h1 : good C u = (bad C u)ᶜ ∩ (proj '' Cᶜ)ᶜ := by
    ext t
    refine and_congr_right fun ht ↦ ⟨fun h ↦ ?_, fun h ↦ not_not.1 fun h1 ↦ h ⟨_, h1, rfl⟩⟩
    rintro ⟨q, hq, rfl⟩
    rcases eq_pt q with h1 | h1
    · exact hq (h1 ▸ h)
    · exact hq (h1 ▸ (mem_iff ht).1 h)
  rw [h1]
  exact (countable_bad hC hu).isGδ_compl.inter
    (hC.compl.isClosed.isCompact.image continuous_proj).isClosed.isOpen_compl.isGδ

theorem isGδ_level (hC : IsClopen C) (hu : ContinuousOn u C) {f : Seq → Seq}
    (hf : ContinuousOn f (good C u)) (c : Seq) : IsGδ {t | t ∈ good C u ∧ f t = c} := by
  obtain ⟨F, hF, h⟩ := continuousOn_iff_isClosed.1 hf {c} isClosed_singleton
  have h1 : {t | t ∈ good C u ∧ f t = c} = F ∩ good C u := by
    rw [← h]
    ext t
    exact and_comm
  rw [h1]
  exact hF.isGδ.inter (isGδ_good hC hu)

/-- The induced function takes every value on a countable set only. -/
theorem countable_level (hC : IsClopen C) (hu : ContinuousOn u C) (hi : InjOn u C) (c : Seq) :
    {t | t ∈ good C u ∧ induced C u t = c}.Countable := by
  by_contra h
  have hδ := isGδ_level hC hu ((continuousOn_induced hC hu).mono fun t ht ↦ ht.1) c
  obtain ⟨s, hs, hsG, -⟩ := exists_mem hδ h countable_empty
  obtain ⟨t, ht, -, hts⟩ := exists_mem hδ h (countable_singleton s)
  exact induced_ne hi hsG hs.1.1 hs.1.2 ht.1.2 (fun h ↦ hts h.symm) (hs.2.trans ht.2.symm)

/-- A continuous injection of a clopen set does not decrease its measure. -/
public theorem size_le_image (hC : IsClopen C) (hu : ContinuousOn u C) (hi : InjOn u C) :
    size C ≤ size (u '' C) := by
  let N := bad C u
  let T := good C u
  let g := induced C u
  have hN : N.Countable := countable_bad hC hu
  have hTN : T ⊆ Nᶜ := fun t ht ↦ ht.1
  have hg : ContinuousOn g T := (continuousOn_induced hC hu).mono hTN
  obtain ⟨A, hA, hAc⟩ := exists_cover hN (continuousOn_induced hC hu)
    fun t hG ht ↦ induced_mem hi hG ht
  let S (c : Seq) : Set Seq := {t | t ∈ T ∧ g t = c}
  have hS (c : Seq) : (S c).Countable := countable_level hC hu hi c
  let P (c : Seq) : Set Seq := {t | t ∈ T ∧ t + g t = c}
  have hPδ (c : Seq) : IsGδ (P c) := isGδ_level hC hu (continuousOn_id.add hg) c
  have hPG {c : Seq} (h : ¬(P c).Countable) : c ∈ G := by
    obtain ⟨t, ht, htG, -⟩ := exists_mem (hPδ c) h countable_empty
    rw [← ht.2]
    exact G.add_mem htG (induced_mem hi htG ht.1.1)
  let Q (c : Seq) : Set Seq := (· + c) ⁻¹' P c
  have hQδ (c : Seq) : IsGδ (Q c) := (hPδ c).preimage (continuous_id.add continuous_const)
  have hQP {c : Seq} (h : ¬(Q c).Countable) : ¬(P c).Countable :=
    fun h1 ↦ h (h1.preimage (add_left_injective c))
  have hQ {c x : Seq} (hx : x ∈ Q c) : g (x + c) = x := by
    have h1 : x + c + g (x + c) = c := hx.2
    have h2 := add_add_cancel (x + c) (g (x + c))
    rw [h1, add_assoc, add_self, add_zero] at h2
    exact h2.symm
  have hd {c d : Seq} (hcd : c ≠ d) : (Q c ∩ Q d).Countable := by
    by_contra h
    have hc : c ∈ G := hPG (hQP fun h1 ↦ h (h1.mono inter_subset_left))
    obtain ⟨x, ⟨hxc, hxd⟩, hxG, -⟩ := exists_mem ((hQδ c).inter (hQδ d)) h countable_empty
    refine induced_ne hi (G.add_mem hxG hc) hxc.1.1 hxc.1.2 hxd.1.2
      (fun h1 ↦ hcd (add_left_cancel h1)) ((hQ hxc).trans (hQ hxd).symm)
  have hcov : proj '' C ⊆ (N ∪ A ∪ ⋃ c ∈ A, S c) ∪ ⋃ c : A, P c := by
    rintro _ ⟨q, hq, rfl⟩
    by_cases hqN : proj q ∈ N
    · exact .inl (.inl (.inl hqN))
    have hqT : proj q ∈ T := by
      refine ⟨hqN, ?_⟩
      rcases mem_or hq with h | h
      exacts [h, (mem_iff hqN).2 h]
    rcases hAc _ hqN with h | h | h
    · exact .inl (.inl (.inr h))
    · exact .inl (.inr (mem_biUnion h ⟨hqT, rfl⟩))
    · exact .inr (mem_iUnion.2 ⟨⟨_, h⟩, hqT, rfl⟩)
  have hnull : mu (N ∪ A ∪ ⋃ c ∈ A, S c) = 0 :=
    countable_null ((hN.union hA).union (hA.biUnion fun c _ ↦ hS c))
  have : Countable A := hA.to_subtype
  calc size C ≤ mu ((N ∪ A ∪ ⋃ c ∈ A, S c) ∪ ⋃ c : A, P c) := measure_mono hcov
    _ ≤ mu (N ∪ A ∪ ⋃ c ∈ A, S c) + mu (⋃ c : A, P c) := measure_union_le _ _
    _ = mu (⋃ c : A, P c) := by rw [hnull, zero_add]
    _ ≤ ∑' c : A, mu (P c) := measure_iUnion_le _
    _ = ∑' c : A, mu (Q c) := by
      refine tsum_congr fun c ↦ ?_
      exact (measure_preimage_add_right mu (c : Seq) (P c)).symm
    _ = mu (⋃ c : A, Q c) := by
      refine (measure_iUnion₀ (fun c d h ↦ ?_) fun c ↦ ?_).symm
      · exact countable_null (hd fun h1 ↦ h (Subtype.ext h1))
      · exact (hQδ c).measurableSet.nullMeasurableSet
    _ ≤ size (u '' C) := by
      refine measure_mono (iUnion_subset fun c x hx ↦ ?_)
      refine ⟨u (pt (x + c) 0), ⟨_, hx.1.2, rfl⟩, ?_⟩
      rw [← induced_eq hx.1.2]
      exact hQ hx

/-- A continuous injection of a clopen set into itself is surjective. -/
public theorem image_eq (hC : IsClopen C) (hu : ContinuousOn u C) (hi : InjOn u C)
    (h : u '' C ⊆ C) : u '' C = C := by
  by_contra hne
  obtain ⟨p, hp, hpu⟩ := exists_of_ssubset (h.ssubset_of_ne hne)
  have hcl : IsClosed (u '' C) := (hC.isClosed.isCompact.image_of_continuousOn hu).isClosed
  have h1 : C ∩ (u '' C)ᶜ ∈ 𝓝 p := (hC.isOpen.inter hcl.isOpen_compl).mem_nhds ⟨hp, hpu⟩
  obtain ⟨V, ⟨hV, hpV⟩, hVU⟩ := (nhds_basis_isClopen p).mem_iff.1 h1
  have h2 : size V + size (u '' C) ≤ size C := by
    rw [← size_union hV (disjoint_left.2 fun x hx ↦ (hVU hx).2)]
    exact size_mono (union_subset (fun x hx ↦ (hVU hx).1) h)
  have h3 : size V + size C ≤ 0 + size C := by
    rw [zero_add]
    exact (add_le_add_right (size_le_image hC hu hi) _).trans h2
  have h4 := (ENNReal.add_le_add_iff_right (size_ne_top C)).1 h3
  exact (size_pos hV.isOpen ⟨p, hpV⟩).not_ge h4

end Injection

/-- The size of a set is the value of the invariant probability measure at its projection. It is
positive for nonempty open sets and additive for a clopen set and a disjoint set. A continuous
injection of a clopen set does not decrease its size, and it is surjective if it maps the clopen
set into itself. -/
public theorem measure_projection :
    (∃ μ : Measure Seq, μ.IsAddHaarMeasure ∧ μ univ = 1 ∧ ∀ E, size E = μ (proj '' E)) ∧
    (∀ E : Set Split, IsOpen E → E.Nonempty → 0 < size E) ∧
    (∀ D E : Set Split, IsClopen D → Disjoint D E → size (D ∪ E) = size D + size E) ∧
    ∀ (C : Set Split) (u : Split → Split), IsClopen C → ContinuousOn u C → InjOn u C →
      size C ≤ size (u '' C) ∧ (u '' C ⊆ C → u '' C = C) :=
  ⟨⟨mu, inferInstance, Measure.addHaarMeasure_self, fun _ ↦ rfl⟩, fun _ ↦ size_pos,
    fun _ _ ↦ size_union, fun _ _ hC hu hi ↦ ⟨size_le_image hC hu hi, image_eq hC hu hi⟩⟩

end TopologyByExample.RigidSplit
