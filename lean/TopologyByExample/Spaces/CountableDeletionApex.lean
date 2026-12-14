/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CountableComplementMetacompact
public import TopologyByExample.Theorems.OnePointCompactification
public import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# A sequentially discrete space with a dispersion point

Refine the lower limit topology on the real line by allowing countable deletions
from basic intervals. Adjoin one point whose neighborhoods have countable complement.
Every neighborhood of this point is dense, yet the complementary rays still separate
any pair of real points. Countable sets are closed, forcing convergent sequences to
stabilize.

## Main results

* `CountableDeletionApex.hasDispersionPoint`: the added point is a dispersion point.
* `CountableDeletionApex.sequentiallyDiscreteSpace`, `anticompactSpace`,
  `hereditarilyLindelofSpace`, `fixedPointProperty`.
* `CountableDeletionApex.not_countablyMetacompactSpace`, `not_radialSpace`,
  `not_semiregularSpace`, `not_separableSpace`, `not_homogeneousSpace`, `not_rigidSpace`.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The real line with one additional point: real points have half-open intervals with
countably many points deleted as neighbourhoods, and neighbourhoods of the added point
have countable complement. -/
def CountableDeletionApex : Type := Option ℝ

namespace CountableDeletionApex

/-- The inclusion of the real points. -/
def e : ℝ → CountableDeletionApex := Option.some

/-- The dispersion point. -/
def p : CountableDeletionApex := Option.none

/-- Distinct real numbers give distinct points. -/
theorem e_injective : Function.Injective e := Option.some_injective ℝ

/-- The added point is outside the real line. -/
theorem e_ne_p (x : ℝ) : e x ≠ p := Option.some_ne_none x

/-- There is a point other than the dispersion point. -/
instance nontrivial : Nontrivial CountableDeletionApex := ⟨⟨e 0, p, e_ne_p 0⟩⟩

/-- Every point is either the dispersion point or an ordinary real point. -/
theorem eq_p_or_exists (z : CountableDeletionApex) : z = p ∨ ∃ x, z = e x := by
  cases z with
  | none => exact .inl rfl
  | some x => exact .inr ⟨x, rfl⟩

/-- Real points admit intervals with countable exceptions. Neighborhoods of the
extra point must have countable complement. -/
instance : TopologicalSpace CountableDeletionApex where
  IsOpen U := (p ∈ U → Uᶜ.Countable) ∧
    ∀ x, e x ∈ U → ∃ b > x, (Ico x b \ (e ⁻¹' U)).Countable
  isOpen_univ := ⟨fun _ ↦ by simp, fun x _ ↦ ⟨x + 1, lt_add_one x, by simp⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun hp ↦ ?_, fun x hx ↦ ?_⟩
    · rw [compl_inter]
      exact (hU.1 hp.1).union (hV.1 hp.2)
    · obtain ⟨a, ha, hA⟩ := hU.2 x hx.1
      obtain ⟨b, hb, hB⟩ := hV.2 x hx.2
      refine ⟨min a b, lt_min ha hb, (hA.union hB).mono ?_⟩
      rintro y ⟨⟨hy, hy'⟩, hyn⟩
      obtain ⟨hya, hyb⟩ := lt_min_iff.mp hy'
      by_cases hu : e y ∈ U
      · exact Or.inr ⟨⟨hy, hyb⟩, fun hv ↦ hyn ⟨hu, hv⟩⟩
      · exact Or.inl ⟨⟨hy, hya⟩, hu⟩
  isOpen_sUnion S hS := by
    refine ⟨fun ⟨U, hU, hp⟩ ↦ ((hS U hU).1 hp).mono
      (compl_subset_compl.mpr (subset_sUnion_of_mem hU)), ?_⟩
    rintro x ⟨U, hU, hx⟩
    obtain ⟨b, hb, hc⟩ := (hS U hU).2 x hx
    refine ⟨b, hb, hc.mono ?_⟩
    exact fun _ h ↦ ⟨h.1, fun hy ↦ h.2 ⟨U, hU, hy⟩⟩

/-- An arbitrary countable set can be deleted from the entire space. -/
instance countableSetsClosed : CountableSetsClosed CountableDeletionApex where
  out A hA := by
    refine isOpen_compl_iff.mp ⟨fun _ ↦ by rwa [compl_compl], fun x _ ↦ ?_⟩
    refine ⟨x + 1, lt_add_one x, (hA.preimage e_injective).mono ?_⟩
    exact fun _ h ↦ not_not.mp h.2

/-- Singletons are closed. -/
instance t1Space : T1Space CountableDeletionApex where
  t1 x := CountableSetsClosed.out _ (countable_singleton x)

/-- Every compact subspace is finite. -/
instance anticompactSpace : AnticompactSpace CountableDeletionApex where
  finite_of_isCompact _ h := CountableSetsClosed.finite h.isCountablyCompact

/-- Every convergent sequence stabilizes at its limit. -/
instance sequentiallyDiscreteSpace : SequentiallyDiscreteSpace CountableDeletionApex :=
  AnticompactSpace.sequentiallyDiscreteSpace

/-- No nonempty open patch at a real point is countable. -/
theorem not_countable_of_mem {U : Set CountableDeletionApex} (hU : IsOpen U) {x : ℝ}
    (hx : e x ∈ U) :
    ¬ U.Countable := by
  intro h
  obtain ⟨b, hb, hc⟩ := hU.2 x hx
  obtain ⟨y, hy, hny⟩ := ((hc.union (h.preimage e_injective)).dense_compl ℝ).inter_open_nonempty
    (Ioo x b) isOpen_Ioo (nonempty_Ioo.mpr hb)
  exact hny (or_iff_not_imp_right.mpr fun hn ↦ ⟨⟨hy.1.le, hy.2⟩, hn⟩)

/-- Every neighborhood of the added point meets every nonempty open set. -/
theorem dense_of_mem_nhds_p (U : Set CountableDeletionApex) (hU : U ∈ 𝓝 p) : Dense U := by
  obtain ⟨V, hVU, hV, hp⟩ := mem_nhds_iff.mp hU
  refine dense_iff_inter_open.mpr fun W hW ⟨z, hz⟩ ↦ ?_
  rcases eq_p_or_exists z with rfl | ⟨x, rfl⟩
  · exact ⟨p, hz, hVU hp⟩
  · by_contra hn
    have hc : Vᶜ.Countable := hV.1 hp
    refine not_countable_of_mem hW hz (hc.mono ?_)
    exact fun y hy hv ↦ hn ⟨y, hy, hVU hv⟩

/-- Every continuous real function is constant. -/
instance stronglyConnectedSpace : StronglyConnectedSpace CountableDeletionApex where
  apply_eq_apply f x y :=
    (apply_eq_of_forall_mem_nhds_dense dense_of_mem_nhds_p f.continuous x).trans
      (apply_eq_of_forall_mem_nhds_dense dense_of_mem_nhds_p f.continuous y).symm

/-- The identity map prevents the space from being Hausdorff. -/
theorem not_t2Space : ¬ T2Space CountableDeletionApex := fun _ ↦
  e_ne_p 0 (apply_eq_of_forall_mem_nhds_dense dense_of_mem_nhds_p continuous_id (e 0))

/-- Ordinary lower-limit open sets remain open as sets of real points. -/
theorem isOpen_image {S : Set ℝ} (h : ∀ x ∈ S, ∃ b > x, Ico x b ⊆ S) :
    IsOpen (e '' S) := by
  refine ⟨fun ⟨x, _, hx⟩ ↦ (e_ne_p x hx).elim, fun x hx ↦ ?_⟩
  have hx' : x ∈ e ⁻¹' (e '' S) := hx
  rw [e_injective.preimage_image] at hx'
  obtain ⟨b, hb, hsub⟩ := h x hx'
  exact ⟨b, hb, by rw [e_injective.preimage_image, sdiff_eq_empty.mpr hsub]; simp⟩

/-- Complementary rays separate the real points. -/
theorem isTotallySeparated_compl_p : IsTotallySeparated ({p}ᶜ : Set CountableDeletionApex) := by
  have sep (x y : ℝ) (hxy : x < y) :
      ∃ U V : Set CountableDeletionApex, IsOpen U ∧ IsOpen V ∧ e x ∈ U ∧ e y ∈ V ∧
        {p}ᶜ ⊆ U ∪ V ∧ Disjoint U V := by
    refine ⟨e '' Iio y, e '' Ici y, isOpen_image fun a ha ↦ ?_,
      isOpen_image fun a ha ↦ ?_, mem_image_of_mem _ hxy, mem_image_of_mem _ le_rfl, ?_, ?_⟩
    · exact ⟨y, ha, fun _ h ↦ h.2⟩
    · exact ⟨a + 1, lt_add_one a, fun _ h ↦ le_trans ha h.1⟩
    · intro z hz
      rcases eq_p_or_exists z with rfl | ⟨a, rfl⟩
      · exact (hz rfl).elim
      exact (lt_or_ge a y).imp (mem_image_of_mem e) (mem_image_of_mem e)
    · apply disjoint_image_of_injective e_injective
      exact disjoint_left.mpr fun _ ha hb ↦ not_lt.mpr hb ha
  intro a ha b hb hne
  obtain ⟨x, rfl⟩ := (eq_p_or_exists a).resolve_left ha
  obtain ⟨y, rfl⟩ := (eq_p_or_exists b).resolve_left hb
  rcases lt_or_gt_of_ne (show x ≠ y from fun h ↦ hne (congrArg e h)) with h | h
  · exact sep x y h
  obtain ⟨U, V, hu, hv, hy, hx, hcov, hd⟩ := sep y x h
  exact ⟨V, U, hv, hu, hx, hy, by rwa [union_comm], hd.symm⟩

/-- Removing the added point from this connected space leaves a totally separated space. -/
instance hasDispersionPoint : HasDispersionPoint CountableDeletionApex where
  exists_point := ⟨p, isTotallySeparated_compl_p.isTotallyDisconnected⟩

/-- The space has cardinality continuum. -/
theorem cardinal : Cardinal.mk CountableDeletionApex = Cardinal.continuum := by
  rw [CountableDeletionApex, Cardinal.mk_option, Cardinal.mk_real,
    Cardinal.add_one_eq Cardinal.aleph0_lt_continuum.le]

/-- The complement of one real point accumulates at that point. -/
theorem mem_closure_compl (x : ℝ) : e x ∈ closure ({e x}ᶜ : Set CountableDeletionApex) := by
  refine mem_closure_iff.mpr fun U hU hx ↦ ?_
  by_contra hn
  refine not_countable_of_mem hU hx ((countable_singleton (e x)).mono ?_)
  exact fun y hy ↦ by_contra fun h ↦ hn ⟨y, hy, h⟩

/-- Countable sets cannot witness a new closure point. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace CountableDeletionApex := by
  intro h
  obtain ⟨C, hC, hc, hz⟩ := h.out _ _ (mem_closure_compl 0)
  rw [(CountableSetsClosed.out C hc).closure_eq] at hz
  exact hC hz rfl

/-- No countable subset is dense. -/
theorem not_separableSpace : ¬ SeparableSpace CountableDeletionApex := by
  intro h
  obtain ⟨A, hc, hd⟩ := exists_countable_dense CountableDeletionApex
  have heq := (CountableSetsClosed.out A hc).closure_eq.symm.trans hd.closure_eq
  exact not_countable_of_mem isOpen_univ (mem_univ (e 0)) (heq ▸ hc)

/-- A connected neighborhood inside the puncture would isolate a real point. -/
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace CountableDeletionApex := by
  intro h
  obtain ⟨V, hV, hVo, hx, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h
    (e 0) {p}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds (e_ne_p 0))
  exact not_countable_of_mem hVo hx
    (isTotallySeparated_compl_p.isTotallyDisconnected _ hV hc.isPreconnected).countable

/-- No proper regular open neighborhood exists at the extra point. -/
theorem not_semiregularSpace : ¬ SemiregularSpace CountableDeletionApex :=
  not_semiregularSpace_of_forall_mem_nhds_dense dense_of_mem_nhds_p
    (isClosed_singleton.isOpen_compl.mem_nhds (e_ne_p 0).symm)
    (fun h ↦ (show e 0 ∈ ({e 0}ᶜ : Set CountableDeletionApex) by rw [h]; trivial) rfl)

/-- The zero point is a countable intersection of open half-open intervals. -/
theorem isGδ_zero : IsGδ ({e 0} : Set CountableDeletionApex) := by
  let Q := {q : ℚ // 0 < (q : ℝ)}
  let U (q : Q) := e '' Ico (0 : ℝ) q.val
  have ho (q : Q) : IsOpen (U q) := isOpen_image fun x hx ↦
    ⟨q.val, hx.2, fun _ h ↦ ⟨hx.1.trans h.1, h.2⟩⟩
  suffices h : ({e 0} : Set CountableDeletionApex) = ⋂ q : Q, U q by
    rw [h]
    exact IsGδ.iInter_of_isOpen ho
  refine Subset.antisymm (singleton_subset_iff.mpr (mem_iInter.mpr fun q ↦
    mem_image_of_mem _ ⟨le_rfl, q.property⟩)) ?_
  intro z hz
  obtain ⟨x, hx, rfl⟩ := mem_iInter.mp hz (⟨1, by simp⟩ : Q)
  suffices x = 0 by rw [this]; rfl
  by_contra h
  obtain ⟨q, hq, hqx⟩ := exists_rat_btwn (lt_of_le_of_ne hx.1 (Ne.symm h))
  obtain ⟨y, hy, he⟩ := mem_iInter.mp hz (⟨q, hq⟩ : Q)
  exact lt_asymm hqx (e_injective he ▸ hy.2)

/-- The nonopen singleton of zero rules out the P-space property. -/
theorem not_pSpace : ¬ PSpace CountableDeletionApex := fun h ↦
  not_countable_of_mem (h.isOpen_of_isGδ _ isGδ_zero) (mem_singleton _) (countable_singleton _)

/-- A continuous map moving the dispersion point has singleton image. -/
theorem constant_of_move {f : CountableDeletionApex → CountableDeletionApex} (hf : Continuous f)
    (hp : f p ≠ p) (x : CountableDeletionApex) :
    f x = f p := by
  by_contra hx
  obtain ⟨z, hz, hz'⟩ := (dense_of_mem_nhds_p _
    ((isClosed_singleton.isOpen_compl.preimage hf).mem_nhds
      (show p ∈ f ⁻¹' {p}ᶜ from hp))).inter_open_nonempty _
        (isClosed_singleton.isOpen_compl.preimage hf) ⟨x, show f x ≠ f p from hx⟩
  obtain ⟨U, V, hU, hV, hzu, hpv, _, hd⟩ := isTotallySeparated_compl_p
    (show f z ∈ ({p}ᶜ : Set CountableDeletionApex) from hz') hp hz
  obtain ⟨w, hw, hw'⟩ := (dense_of_mem_nhds_p _ ((hV.preimage hf).mem_nhds hpv)).inter_open_nonempty
    _ (hU.preimage hf) ⟨z, hzu⟩
  exact disjoint_left.mp hd hw hw'

/-- Every continuous self-map has a fixed point. -/
instance fixedPointProperty : FixedPointProperty CountableDeletionApex where
  out f hf := by
    by_cases hp : f p = p
    · exact ⟨p, hp⟩
    exact ⟨f p, constant_of_move hf hp _⟩

/-- A homeomorphism cannot be constant and must therefore fix the added point. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace CountableDeletionApex := by
  intro h
  obtain ⟨f, hf⟩ := h.out p (e 0)
  exact e_ne_p 0 (f.injective (constant_of_move f.continuous (hf ▸ e_ne_p 0) (e 0)))

/-- There are two disjoint nonempty open subsets in the puncture. -/
theorem not_preirreducibleSpace : ¬ PreirreducibleSpace CountableDeletionApex := by
  intro h
  have hne : e 0 ≠ e 1 := e_injective.ne zero_ne_one
  obtain ⟨U, V, hU, hV, hu, hv, _, hd⟩ := isTotallySeparated_compl_p
    (e_ne_p 0) (e_ne_p 1) hne
  obtain ⟨_, _, ha, hb⟩ := h.isPreirreducible_univ U V hU hV
    ⟨_, mem_univ _, hu⟩ ⟨_, mem_univ _, hv⟩
  exact disjoint_left.mp hd ha hb

/-- Countable subsets have no accumulation points. -/
theorem not_limitPointCompact :
    ¬ (∀ s : Set CountableDeletionApex, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  let f : ℕ → CountableDeletionApex := fun n ↦ e n
  have hi : Function.Injective f := e_injective.comp Nat.cast_injective
  obtain ⟨x, hx⟩ := h _ (infinite_range_of_injective hi)
  have hcl := mem_closure_iff_nhdsWithin_neBot.mpr (accPt_principal_iff_nhdsWithin.mp hx)
  rw [(CountableSetsClosed.out _ ((countable_range f).mono sdiff_subset)).closure_eq] at hcl
  exact hcl.2 rfl

/-- Thresholds for the countably many open sets defining the singleton of zero
would be bounded, since their range is closed and avoids zero. -/
theorem not_radialSpace : ¬ RadialSpace CountableDeletionApex := by
  intro h
  obtain ⟨S, _, _, _, hs, ht⟩ := h.out _ _ (mem_closure_compl 0)
  obtain ⟨U, ho, he⟩ := isGδ_zero.eq_iInter_nat
  have hx : e 0 ∈ ⋂ n, U n := he ▸ mem_singleton _
  choose a ha using fun n ↦ eventually_atTop.mp
    (ht.eventually ((ho n).mem_nhds (mem_iInter.mp hx n)))
  let A := range fun n ↦ (a n : CountableDeletionApex)
  have hn : e 0 ∈ Aᶜ := by
    rintro ⟨n, hne⟩
    exact hs (a n).property hne
  obtain ⟨b, hb⟩ := eventually_atTop.mp
    (ht.eventually ((CountableSetsClosed.out A (countable_range _)).isOpen_compl.mem_nhds hn))
  have hle (n : ℕ) : a n ≤ b := le_of_not_ge fun hba ↦ hb (a n) hba ⟨n, rfl⟩
  have hmem : (b : CountableDeletionApex) ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦ ha n b (hle n)
  rw [← he] at hmem
  exact hs b.property hmem

/-- The ordinary lower-limit intervals admit a countable subcover of the real
points of any given subset. Their countable exceptions can then be covered separately. -/
instance hereditarilyLindelofSpace : HereditarilyLindelofSpace CountableDeletionApex where
  isHereditarilyLindelof_univ s _ := by
    refine isLindelof_of_countable_subcover fun {ι} U hU hcov ↦ ?_
    let R := e ⁻¹' s
    choose i hi using fun x : R ↦ mem_iUnion.mp (hcov (show e x ∈ s from x.property))
    choose b hb hc using fun x : R ↦ (hU (i x)).2 x (hi x)
    let V (x : R) : Set SorgenfreyLine := Ico (SorgenfreyLine.toReal.symm x)
      (SorgenfreyLine.toReal.symm (b x))
    obtain ⟨J, hJ, hcover⟩ := SorgenfreyLine.exists_countable_biUnion_eq V
      fun _ ↦ SorgenfreyLine.isOpen_Ico _ _
    let T := s \ ⋃ x ∈ J, U (i x)
    have hT : T.Countable := by
      refine (((hJ.biUnion fun x _ ↦ hc x).image e).insert p).mono ?_
      rintro z ⟨hz, hn⟩
      rcases eq_p_or_exists z with rfl | ⟨y, rfl⟩
      · exact Or.inl rfl
      have hm : SorgenfreyLine.toReal.symm y ∈ ⋃ x, V x :=
        mem_iUnion.mpr ⟨⟨y, hz⟩, left_mem_Ico.mpr (hb ⟨y, hz⟩)⟩
      rw [← hcover] at hm
      obtain ⟨x, hx, hy⟩ := mem_iUnion₂.mp hm
      exact Or.inr ⟨y, mem_iUnion₂.mpr ⟨x, hx, hy, fun h ↦ hn (mem_iUnion₂.mpr
        ⟨x, hx, h⟩)⟩, rfl⟩
    have := hT.to_subtype
    choose j hj using fun z : T ↦ mem_iUnion.mp (hcov z.property.1)
    refine ⟨i '' J ∪ range j, (hJ.image _).union (countable_range _), fun z hz ↦ ?_⟩
    by_cases h : z ∈ ⋃ x ∈ J, U (i x)
    · obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp h
      exact mem_iUnion₂.mpr ⟨i x, Or.inl (mem_image_of_mem _ hx), hzx⟩
    · let y : T := ⟨z, hz, h⟩
      exact mem_iUnion₂.mpr ⟨j y, Or.inr (mem_range_self y), hj y⟩

open CountableComplementExtension in
/-- Rational tails are closed and decrease to the empty set. Every open superset
of a tail has dense interior when viewed in the countable complement extension.
The Baire property of that extension obstructs countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace CountableDeletionApex := by
  let g := e ∘ toReal
  have hg : Function.Injective g := e_injective.comp toReal.injective
  let F (n : ℕ) := g '' rationalTail n
  have hfc (n : ℕ) : IsClosed (F n) := CountableSetsClosed.out _ (by
    unfold F rationalTail
    exact ((Set.to_countable _).image _).image _)
  have hfm : Antitone F := fun _ _ h ↦ image_mono (antitone_rationalTail h)
  have hfe : ⋂ n, F n = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_
    obtain ⟨x, _, rfl⟩ := mem_iInter.mp hz 0
    have hx : x ∈ ⋂ n, rationalTail n := mem_iInter.mpr fun n ↦ by
      have hx' : x ∈ g ⁻¹' (g '' rationalTail n) := mem_iInter.mp hz n
      rwa [hg.preimage_image] at hx'
    rw [iInter_rationalTail] at hx
    exact hx
  let : BaireSpace CountableComplementExtension := CountableComplementExtension.baireSpace
  apply not_countablyMetacompactSpace_of_dense_interiors g F hfc hfm hfe
  intro n W hW hFW
  refine dense_iff_inter_open.mpr fun V hV ⟨z, hz⟩ ↦ ?_
  obtain ⟨O, hO, D, hD, rfl⟩ := CountableComplementExtension.isOpen_iff.mp hV
  obtain ⟨_, hx, x, hxt, rfl⟩ := (dense_image_rationalTail n).inter_open_nonempty O hO
    ⟨toReal z, hz.1⟩
  obtain ⟨b, hb, hc⟩ := hW.2 (toReal x) (hFW (mem_image_of_mem g hxt))
  let E := Ico (toReal x) b \ (e ⁻¹' W)
  have hxcl : toReal x ∈ closure (Ioo (toReal x) b) := by
    rw [closure_Ioo hb.ne]
    exact left_mem_Icc.mpr hb.le
  obtain ⟨y, ⟨hyO, hyb⟩, hy⟩ := ((hD.union hc).dense_compl ℝ).inter_open_nonempty
    (O ∩ Ioo (toReal x) b) (hO.inter isOpen_Ioo) (mem_closure_iff.mp hxcl O hO hx)
  refine ⟨toReal.symm y, ?_, mem_interior_iff_mem_nhds.mpr ?_⟩
  · simpa using (show y ∈ O \ D from ⟨hyO, fun h ↦ hy (Or.inl h)⟩)
  refine mem_of_superset ((isOpen_preimage_diff (U := Ioo (toReal x) b) (C := E)
    isOpen_Ioo hc).mem_nhds ?_) ?_
  · simpa using (show y ∈ Ioo (toReal x) b \ E from ⟨hyb, fun h ↦ hy (Or.inr h)⟩)
  exact fun _ h ↦ by_contra fun hn ↦ h.2 ⟨⟨h.1.1.le, h.1.2⟩, hn⟩

/-- Translate every real point by the same amount and fix the extra point. -/
def shift (t : ℝ) : CountableDeletionApex ≃ CountableDeletionApex := (Equiv.addRight t).optionCongr

/-- Translation preserves all interval and countable-complement neighborhoods. -/
theorem continuous_shift (t : ℝ) : Continuous (shift t) := by
  refine continuous_def.mpr fun U hU ↦ ⟨fun hp ↦ ?_, fun x hx ↦ ?_⟩
  · exact (show Uᶜ.Countable from hU.1 hp).preimage (shift t).injective
  obtain ⟨b, hb, hc⟩ := hU.2 (x + t) hx
  refine ⟨b - t, lt_sub_iff_add_lt.mpr hb, (hc.preimage (Equiv.addRight t).injective).mono ?_⟩
  rintro y ⟨⟨hx', hy⟩, hn⟩
  exact ⟨⟨add_le_add_left hx' t, lt_sub_iff_add_lt.mp hy⟩, hn⟩

/-- Translation by one is a nonidentity homeomorphism. -/
theorem not_rigidSpace : ¬ RigidSpace CountableDeletionApex := by
  let f : CountableDeletionApex ≃ₜ CountableDeletionApex :=
    ⟨shift 1, continuous_shift 1, continuous_shift (-1)⟩
  intro h
  have he : e (0 + 1) = e 0 := DFunLike.congr_fun (h.out f) (e 0)
  exact (lt_add_one (0 : ℝ)).ne' (e_injective he)

end CountableDeletionApex

end TopologyByExample
