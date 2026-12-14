/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
import Mathlib.Data.Rat.Denumerable
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Finset.Nat

/-!
# Tagged heights over the Hofmann–Lawson space

Replace each vertical fiber with a sequence of admissible heights meeting
every interval, repeating every chosen height infinitely often. At a point,
pull back a neighbourhood of the corresponding height and delete all earlier
terms of its own fiber. This separates successive occurrences of the same
height, while each deletion is finite.

The way-below relation lifts because basic neighbourhoods omit only finitely
many points of the corresponding inverse images. A late copy of the lower
of two witness heights makes the intersection argument work.

The height selection adapts the Hofmann–Lawson construction by Antigravity
under the direction of David R. MacIver. The finite-cover argument adapts
Lucas Wiman's T1CoreCompactCopies (Codex and Claude). The compactness
criterion comes from David R. MacIver's CoreCompactPower (Codex).
Codex (OpenAI GPT-6) wrote this file under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.TaggedHeights

/-- Horizontal coordinates. -/
abbrev Base := Set.Icc (0 : ℝ) 1

/-- A coordinate together with a position in its sequence. -/
@[ext] structure Point where
  /-- The fiber. -/
  base : Base
  /-- Position in that fiber. -/
  tag : ℕ

namespace Point

private theorem exists_matching_lowerOpenUnit (x : ℝ) {a b : ℝ} (ha : 0 ≤ a) (hab : a < b)
    (hb : b ≤ 1) :
    ∃ y : LowerOpenUnit, a < y.val.val ∧ y.val.val < b ∧
      (x ∈ hofmannLawsonDiagSet ↔ ∃ q : ℚ, (q : ℝ) = y.val.val) := by
  by_cases hx : x ∈ hofmannLawsonDiagSet
  · obtain ⟨q, haq, hqb⟩ := exists_rat_btwn hab
    exact ⟨⟨⟨(q : ℝ), lt_of_le_of_lt ha haq, lt_of_lt_of_le hqb hb⟩⟩, haq, hqb,
      ⟨fun _ ↦ ⟨q, rfl⟩, fun _ ↦ hx⟩⟩
  · obtain ⟨r, hirr, har, hrb⟩ := exists_irrational_btwn hab
    exact ⟨⟨⟨r, lt_of_le_of_lt ha har, lt_of_lt_of_le hrb hb⟩⟩, har, hrb,
      ⟨fun h ↦ (hx h).elim, fun h ↦ (hirr h).elim⟩⟩

theorem select (x : Base) (q : ℚ × ℚ) :
    ∃ p : HofmannLawsonSpace, p.val.1 = x ∧
      (0 ≤ (q.1 : ℝ) → (q.1 : ℝ) < q.2 → (q.2 : ℝ) ≤ 1 →
        (q.1 : ℝ) < p.val.2.val.val ∧ p.val.2.val.val < q.2) := by
  by_cases h : 0 ≤ (q.1 : ℝ) ∧ (q.1 : ℝ) < q.2 ∧ (q.2 : ℝ) ≤ 1
  · obtain ⟨y, ha, hb, hy⟩ := exists_matching_lowerOpenUnit x h.1 h.2.1 h.2.2
    exact ⟨⟨(x, y), hy⟩, rfl, fun _ _ _ ↦ ⟨ha, hb⟩⟩
  obtain ⟨y, _, _, hy⟩ := exists_matching_lowerOpenUnit x le_rfl zero_lt_one le_rfl
  exact ⟨⟨(x, y), hy⟩, rfl, fun ha hab hb ↦ (h ⟨ha, hab, hb⟩).elim⟩

/-- Enumerate rational endpoint pairs, with a separate coordinate for repetitions. -/
def code : ℕ ≃ (ℚ × ℚ) × ℕ := nonempty_equiv_of_countable.some

/-- Projection onto the selected heights. -/
def proj (x : Point) := (select x.base (code x.tag).1).choose

@[simp] theorem proj_base (x : Point) : x.proj.val.1 = x.base :=
  (select _ _).choose_spec.1

theorem repeat_above (x : Point) (m : ℕ) :
    ∃ y : Point, m < y.tag ∧ y.proj = x.proj := by
  let f (n : ℕ) := code.symm ((code x.tag).1, n)
  have hi : Function.Injective f := fun _ _ h ↦ congrArg Prod.snd (code.symm.injective h)
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := (infinite_range_of_injective hi).exists_gt m
  exact ⟨⟨x.base, f k⟩, hk, by simp [proj, f]⟩

theorem interval (x : Base) {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1) :
    ∃ y : Point, y.base = x ∧ a < y.proj.val.2.val.val ∧ y.proj.val.2.val.val < b := by
  obtain ⟨u, hu, hub⟩ := exists_rat_btwn hab
  obtain ⟨v, huv, hv⟩ := exists_rat_btwn hub
  have h := (select x (u, v)).choose_spec.2 (ha.trans hu.le) huv (hv.le.trans hb)
  refine ⟨⟨x, code.symm ((u, v), 0)⟩, rfl, ?_⟩
  simpa only [proj, Equiv.apply_symm_apply] using And.intro (hu.trans h.1) (h.2.trans hv)

/-- At a fixed base remove an initial segment. -/
def tail (b : Base) (n : ℕ) : Set Point := {y | y.base = b → n ≤ y.tag}

theorem finite_compl_tail (b : Base) (n : ℕ) : (tail b n)ᶜ.Finite := by
  refine ((finite_Iio n).image (Point.mk b)).subset fun y hy ↦ ?_
  have h : ¬(y.base = b → n ≤ y.tag) := hy
  push Not at h
  exact ⟨y.tag, h.2, Point.ext h.1.symm rfl⟩

/-- A basic neighbourhood about a point. -/
def patch (x : Point) (U : Set HofmannLawsonSpace) := proj ⁻¹' U ∩ tail x.base x.tag

instance : TopologicalSpace Point where
  IsOpen V := ∀ x ∈ V, ∃ U, IsOpen U ∧ x.proj ∈ U ∧ x.patch U ⊆ V
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter _ _ hv hw x hx := by
    obtain ⟨U, hu, hxU, hU⟩ := hv x hx.1
    obtain ⟨V, hv, hxV, hV⟩ := hw x hx.2
    exact ⟨_, hu.inter hv, ⟨hxU, hxV⟩, fun _ hy ↦
      ⟨hU ⟨hy.1.1, hy.2⟩, hV ⟨hy.1.2, hy.2⟩⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨V, hv, hxV, hs⟩ := h U hu x hxU
    exact ⟨_, hv, hxV, hs.trans (subset_sUnion_of_mem hu)⟩

theorem continuous_proj : Continuous proj :=
  continuous_def.mpr fun U hu _ hx ↦ ⟨U, hu, hx, inter_subset_left⟩

theorem isOpen_tail (b : Base) (n : ℕ) : IsOpen (tail b n) := by
  intro x hx
  by_cases he : x.base = b
  · exact ⟨univ, isOpen_univ, trivial, fun y hy h ↦ (hx he).trans (hy.2 (h.trans he.symm))⟩
  have hc : Continuous (fun p : HofmannLawsonSpace ↦ p.val.1) :=
    continuous_fst.comp HofmannLawsonSpace.isEmbedding_val.continuous
  refine ⟨_, (isClosed_singleton (x := b)).isOpen_compl.preimage hc, ?_, ?_⟩
  · simpa using he
  · intro y hy h
    have hn : y.proj.val.1 ≠ b := hy.1
    exact (hn (y.proj_base.trans h)).elim

theorem isOpen_patch (x : Point) {U : Set HofmannLawsonSpace} (hu : IsOpen U) :
    IsOpen (x.patch U) := (hu.preimage continuous_proj).inter (isOpen_tail _ _)

instance : TDSpace Point where
  isLocallyClosed_singleton x := by
    refine ⟨_, _, isOpen_tail x.base x.tag, (isOpen_tail x.base (x.tag+1)).isClosed_compl, ?_⟩
    ext y
    simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff, tail, mem_ofPred_eq,
      not_imp, not_le]
    exact ⟨fun h ↦ by subst y; simp, fun h ↦
      Point.ext h.2.1 (le_antisymm (Nat.le_of_lt_succ h.2.2) (h.1 h.2.1))⟩

instance : T0Space Point := t0Space_of_tdSpace

instance : FirstCountableTopology Point where
  nhds_generated_countable x := by
    obtain ⟨B, hc, -, hb⟩ := exists_countable_basis HofmannLawsonSpace
    have : Countable B := hc
    have h : (𝓝 x).HasBasis (fun V : B ↦ x.proj ∈ V.val) (fun V ↦ x.patch V.val) := by
      constructor
      intro N
      constructor
      · intro hn
        obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hn
        obtain ⟨U, hu, hxu, hsub⟩ := ho x hx
        obtain ⟨V, hv, hxv, hvu⟩ := hb.exists_subset_of_mem_open hxu hu
        exact ⟨⟨V, hv⟩, hxv, fun y hy ↦ hw (hsub ⟨hvu hy.1, hy.2⟩)⟩
      · rintro ⟨V, hx, hsub⟩
        exact Filter.mem_of_superset ((isOpen_patch x (hb.isOpen V.property)).mem_nhds
          ⟨hx, fun _ ↦ le_rfl⟩) hsub
    exact h.isCountablyGenerated

private theorem base_uncountable : ¬Countable Base := by
  intro _
  have h := Cardinal.mk_le_aleph0 (α := Base)
  rw [Cardinal.mk_Icc_real zero_lt_one] at h
  exact Cardinal.aleph0_lt_continuum.not_ge h

theorem not_countable : ¬Countable Point :=
  fun _ ↦ base_uncountable (Function.Injective.countable (f := fun b ↦ Point.mk b 0)
    fun _ _ h ↦ congrArg base h)

/-- A pair of basis elements, one upstairs and one downstairs, can witness
the deletion of the zeroth term of at most one fiber. -/
theorem not_second : ¬SecondCountableTopology Point := by
  intro _
  obtain ⟨A, ha, -, hA⟩ := exists_countable_basis Point
  obtain ⟨B, hb, -, hB⟩ := exists_countable_basis HofmannLawsonSpace
  have : Countable A := ha
  have : Countable B := hb
  have pick (b : Base) : ∃ p : A × B, proj ⟨b, 0⟩ ∈ p.2.val ∧
      Point.mk b 0 ∉ p.1.val ∧ ∀ y : Point, y.proj ∈ p.2.val → y.base ≠ b → y ∈ p.1.val := by
    obtain ⟨x, hx, he⟩ := repeat_above ⟨b, 0⟩ 0
    have xb : x.base = b := x.proj_base.symm.trans ((congrArg (fun p ↦ p.val.1) he).trans
      (proj_base ⟨b, 0⟩))
    obtain ⟨U, hu, hxu, hs⟩ := hA.exists_subset_of_mem_open
      (show x ∈ tail b 1 from fun _ ↦ hx) (isOpen_tail _ _)
    obtain ⟨O, ho, hxo, hw⟩ := hA.isOpen hu x hxu
    obtain ⟨V, hv, hxv, hvo⟩ := hB.exists_subset_of_mem_open hxo ho
    exact ⟨(⟨U, hu⟩, ⟨V, hv⟩), he ▸ hxv, fun h ↦ Nat.not_succ_le_zero 0 (hs h rfl),
      fun _ hy hn ↦ hw ⟨hvo hy, fun h ↦ (hn (h.trans xb)).elim⟩⟩
  choose f hf using pick
  apply base_uncountable
  refine Function.Injective.countable (f := f) ?_
  intro a b h
  by_contra hn
  have ha := hf a
  rw [h] at ha
  exact ha.2.1 ((hf b).2.2 _ ha.1 hn)

theorem spec_iff {x y : Point} : SpecLE x y ↔ SpecLE x.proj y.proj ∧ x.tag ≤ y.tag := by
  constructor
  · intro h
    have hp := SpecLE.map continuous_proj h
    have hb := (HofmannLawsonSpace.specLE_iff.mp hp).1
    rw [proj_base, proj_base] at hb
    exact ⟨hp, specLE_iff_forall_isOpen.mp h _ (isOpen_tail x.base x.tag)
      (fun _ ↦ le_rfl) hb.symm⟩
  · rintro ⟨hp, ht⟩
    refine specLE_iff_forall_isOpen.mpr fun V hv hx ↦ ?_
    obtain ⟨U, hu, hx, hs⟩ := hv x hx
    exact hs ⟨specLE_iff_forall_isOpen.mp hp U hu hx, fun _ ↦ ht⟩

/-- Every point of an old open lies below a selected height in it in
numerical order, so it lies above that height in the specialization order. -/
theorem lift_open {U : Set HofmannLawsonSpace} (hu : IsOpen U)
    {p : HofmannLawsonSpace} (hp : p ∈ U) (n : ℕ) :
    ∃ x : Point, n < x.tag ∧ x.proj ∈ U ∧ SpecLE x.proj p := by
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨V, O, -, ho, hv, hpO, hsub⟩ := isOpen_prod_iff.mp hw p.val.1 p.val.2 hp
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.mp ho
  obtain ⟨x, hx, hlt, hxa⟩ := interval p.val.1 p.val.2.val.property.1.le hpO ha.2
  obtain ⟨y, hy, he⟩ := x.repeat_above n
  refine ⟨y, hy, ?_⟩
  rw [he]
  exact ⟨hsub ⟨(x.proj_base.trans hx).symm ▸ hv, hxa⟩,
    HofmannLawsonSpace.specLE_iff.mpr ⟨x.proj_base.trans hx, hlt.le⟩⟩

theorem not_d : ¬DSpace Point := by
  intro hd
  let x : Point := ⟨⟨0, le_rfl, zero_le_one⟩, 0⟩
  let D := {y : Point | y.proj = x.proj}
  have hdir : DirectedOn SpecLE D := by
    intro a ha b hb
    obtain ⟨y, hy, he⟩ := x.repeat_above (max a.tag b.tag)
    refine ⟨y, he, spec_iff.mpr ⟨?_, (le_max_left _ _).trans hy.le⟩,
      spec_iff.mpr ⟨?_, (le_max_right _ _).trans hy.le⟩⟩
    · rw [he, show a.proj = x.proj from ha]
      exact specLE_refl _
    · rw [he, show b.proj = x.proj from hb]
      exact specLE_refl _
  obtain ⟨s, hs, -⟩ := hd.exists_lub_and_mem_closure D ⟨x, rfl⟩ hdir
  obtain ⟨y, hy, he⟩ := x.repeat_above s.tag
  exact hy.not_ge (spec_iff.mp (hs.1 y he)).2

/-- Images of basic neighbourhoods recover the original open after saturation. -/
theorem saturation_patch (x : Point) {U : Set HofmannLawsonSpace} (hu : IsOpen U) :
    saturation (proj '' x.patch U) = U := by
  refine subset_antisymm (fun p hp ↦ hp U ⟨hu, image_subset_iff.mpr inter_subset_left⟩) ?_
  intro p hp
  obtain ⟨y, hy, he, hs⟩ := lift_open hu hp x.tag
  exact mem_saturation_iff.mpr ⟨_, ⟨y, ⟨he, fun _ ↦ hy.le⟩, rfl⟩, hs⟩

theorem not_baire : ¬BaireSpace Point := by
  intro _
  apply HofmannLawsonSpace.not_baireSpace
  constructor
  intro f ho hd
  have h (n : ℕ) : Dense (proj ⁻¹' f n) := by
    refine dense_iff_inter_open.mpr ?_
    rintro V hv ⟨x, hx⟩
    obtain ⟨U, hu, hxu, hs⟩ := hv x hx
    obtain ⟨p, hp⟩ := dense_iff_inter_open.mp (hd n) U hu ⟨_, hxu⟩
    obtain ⟨y, hy, hm, -⟩ := lift_open (hu.inter (ho n)) hp x.tag
    exact ⟨y, hs ⟨hm.1, fun _ ↦ hy.le⟩, hm.2⟩
  have hi := BaireSpace.baire_property _ (fun n ↦ (ho n).preimage continuous_proj) h
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨p, hp⟩
  obtain ⟨x, -, hx, -⟩ := lift_open hu hp 0
  obtain ⟨y, hy, hyf⟩ := dense_iff_inter_open.mp hi _ (hu.preimage continuous_proj) ⟨x, hx⟩
  exact ⟨y.proj, hy, mem_iInter.mpr fun n ↦ mem_iInter.mp hyf n⟩

theorem not_compact : ¬CompactSpace Point := by
  intro _
  apply HofmannLawsonSpace.not_compactSpace
  have h : saturation (proj '' (univ : Set Point)) = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨x, _, _, hx⟩ := lift_open isOpen_univ (mem_univ p) 0
    exact mem_saturation_iff.mpr ⟨_, ⟨x, trivial, rfl⟩, hx⟩
  exact ⟨h ▸ IsCompact.saturation (isCompact_univ.image continuous_proj)⟩

/-- Compact neighbourhoods upstairs would supply compact neighbourhoods
downstairs by projecting and saturating. -/
theorem not_locallyCompact : ¬LocallyCompactSpace Point := by
  intro _
  apply HofmannLawsonSpace.not_locallyCompactSpace
  constructor
  intro p N hn
  obtain ⟨U, hUN, hu, hp⟩ := mem_nhds_iff.mp hn
  obtain ⟨x, _, hx, he⟩ := lift_open hu hp 0
  obtain ⟨K, hk, hku, hc⟩ := LocallyCompactSpace.local_compact_nhds x _
    ((hu.preimage continuous_proj).mem_nhds hx)
  refine ⟨saturation (proj '' K), ?_, fun y hy ↦ hUN (hy U ⟨hu, image_subset_iff.mpr hku⟩),
    IsCompact.saturation (hc.image continuous_proj)⟩
  obtain ⟨W, hwk, hw, hxw⟩ := mem_nhds_iff.mp hk
  obtain ⟨V, hv, hxv, hs⟩ := hw x hxw
  refine Filter.mem_of_superset (hv.mem_nhds
    (specLE_iff_forall_isOpen.mp he _ hv hxv)) ?_
  intro y hy O ho
  have h : y ∈ saturation (proj '' x.patch V) := by rwa [saturation_patch x hv]
  exact h O ⟨ho.1, (image_mono (hs.trans hwk)).trans ho.2⟩

theorem not_scott : ¬ScottTopologySpace Point := by
  intro _
  have : AlexandrovDiscrete Point := alexandrovDiscrete_of_tdSpace_of_scott
  have : BSpace Point := bSpace_of_alexandrovDiscrete
  have : CSpace Point := cSpace_of_bSpace
  exact not_locallyCompact locallyCompactSpace_of_cSpace

private theorem compact_iff_wayBelowOpen_self {X : Type} [TopologicalSpace X] {S : Set X} :
    IsCompact S ↔ WayBelowOpen S S := by
  classical
  constructor
  · intro hs
    refine ⟨subset_rfl, fun 𝒰 ho hc ↦ ?_⟩
    obtain ⟨F, hF, hf, h⟩ := hs.elim_finite_subcover_image ho
      (by simpa only [sUnion_eq_biUnion] using hc)
    exact ⟨F, hF, hf, by simpa only [sUnion_eq_biUnion] using h⟩
  · intro h
    apply isCompact_of_finite_subcover
    intro ι U ho hc
    obtain ⟨F, hF, hf, hsub⟩ := h.2 (range U)
      (by rintro _ ⟨i, rfl⟩; exact ho i) (by rwa [sUnion_range])
    choose f hfe using fun A : F ↦ hF A.property
    have : Finite F := hf.to_subtype
    refine ⟨(finite_range f).toFinset, fun x hx ↦ ?_⟩
    obtain ⟨B, hb, hxb⟩ := hsub hx
    exact mem_iUnion₂.mpr ⟨f ⟨B, hb⟩, by simp, by rwa [hfe]⟩

private theorem pull {S T : Set Point} {V U : Set HofmannLawsonSpace}
    (hst : S ⊆ T) (hv : proj '' S ⊆ V) (hu : U ⊆ saturation (proj '' T))
    (hVU : WayBelowOpen V U) : WayBelowOpen S T := by
  classical
  refine ⟨hst, ?_⟩
  intro 𝒰 hopen hcov
  let 𝒜 : Set (Set HofmannLawsonSpace) := {O | IsOpen O ∧ ∃ W ∈ 𝒰, ∃ E : Set Point,
    E.Finite ∧ proj ⁻¹' O \ E ⊆ W}
  have cover : U ⊆ ⋃₀ 𝒜 := by
    intro p hp
    obtain ⟨_, ⟨x, hx, rfl⟩, hs⟩ := mem_saturation_iff.mp (hu hp)
    obtain ⟨W, hw, hxw⟩ := hcov hx
    obtain ⟨O, ho, hxo, hsub⟩ := hopen W hw x hxw
    refine ⟨O, ⟨ho, W, hw, _, finite_compl_tail x.base x.tag, ?_⟩,
      specLE_iff_forall_isOpen.mp hs _ ho hxo⟩
    exact fun _ hy ↦ hsub ⟨hy.1, not_not.mp hy.2⟩
  obtain ⟨B, hBA, hB, hVB⟩ := hVU.2 𝒜 (fun _ h ↦ h.1) cover
  have : Finite B := hB.to_subtype
  choose W hw E he hEW using fun O : B ↦ (hBA O.property).2
  -- The finitely many points that the chosen members may miss are covered one at a time.
  let R := S ∩ ⋃ i : B, E i
  have hR : R.Finite := (finite_iUnion he).subset inter_subset_right
  have : Finite R := hR.to_subtype
  choose extra hExtra hxExtra using fun p : R ↦ hcov (hst p.property.1)
  refine ⟨range W ∪ range extra, union_subset ?_ ?_,
    (finite_range W).union (finite_range extra), fun p hp ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact hw i
  · rintro _ ⟨i, rfl⟩
    exact hExtra i
  · by_cases hr : p ∈ R
    · exact ⟨extra ⟨p, hr⟩, Or.inr (mem_range_self _), hxExtra ⟨p, hr⟩⟩
    · obtain ⟨O, hO, hpO⟩ := hVB (hv (mem_image_of_mem _ hp))
      let i : B := ⟨O, hO⟩
      exact ⟨W i, Or.inl (mem_range_self _), hEW i ⟨hpO, fun h ↦ hr ⟨hp, mem_iUnion.2 ⟨i, h⟩⟩⟩⟩

instance : CoreCompactSpace Point where
  exists_wayBelowOpen W hw x hx := by
    obtain ⟨U, hu, hxu, hsub⟩ := hw x hx
    obtain ⟨V, hv, hxv, h⟩ := CoreCompactSpace.exists_wayBelowOpen U hu _ hxu
    refine ⟨x.patch V, x.isOpen_patch hv, ⟨hxv, fun _ ↦ le_rfl⟩, ?_⟩
    refine WayBelowOpen.mono subset_rfl (pull ?_ ?_ ?_ h) hsub
    · exact fun _ hy ↦ ⟨h.1 hy.1, hy.2⟩
    · exact image_subset_iff.mpr inter_subset_left
    · exact (x.saturation_patch hu).ge

private theorem compact_of_sat {K : Set Point} (h : IsCompact (saturation (proj '' K))) :
    IsCompact K :=
  compact_iff_wayBelowOpen_self.mpr
    (pull subset_rfl (subset_saturation _) subset_rfl (compact_iff_wayBelowOpen_self.mp h))

/-- Once two witnesses project to comparable heights, a late copy of
the smaller height belongs to both saturated sets. -/
private theorem common {K L : Set Point} (hk : IsSaturated K) (hl : IsSaturated L)
    {x y : Point} (hx : x ∈ K) (hy : y ∈ L) (h : SpecLE x.proj y.proj)
    {p : HofmannLawsonSpace} (hp : SpecLE y.proj p) :
    p ∈ saturation (proj '' (K ∩ L)) := by
  obtain ⟨z, hz, he⟩ := y.repeat_above (max x.tag y.tag)
  have hxz : SpecLE x z := spec_iff.mpr ⟨he.symm ▸ h, (le_max_left _ _).trans hz.le⟩
  have hyz : SpecLE y z := spec_iff.mpr ⟨by rw [he]; exact specLE_refl _,
    (le_max_right _ _).trans hz.le⟩
  exact mem_saturation_iff.mpr ⟨_, ⟨z, ⟨isSaturated_iff_forall_specLE.mp hk x hx z hxz,
    isSaturated_iff_forall_specLE.mp hl y hy z hyz⟩, he⟩, hp⟩

private theorem sat_inter {K L : Set Point} (hk : IsSaturated K) (hl : IsSaturated L) :
    saturation (proj '' (K ∩ L)) = saturation (proj '' K) ∩ saturation (proj '' L) := by
  refine subset_antisymm (fun _ h ↦ ⟨fun _ hu ↦ h _ ⟨hu.1, (image_mono
    inter_subset_left).trans hu.2⟩, fun _ hu ↦ h _ ⟨hu.1, (image_mono
    inter_subset_right).trans hu.2⟩⟩) ?_
  rintro p ⟨hp, hq⟩
  obtain ⟨_, ⟨x, hx, rfl⟩, hxp⟩ := mem_saturation_iff.mp hp
  obtain ⟨_, ⟨y, hy, rfl⟩, hyp⟩ := mem_saturation_iff.mp hq
  have he := (HofmannLawsonSpace.specLE_iff.mp hxp).1.trans
    (HofmannLawsonSpace.specLE_iff.mp hyp).1.symm
  rcases le_total y.proj.val.2.val.val x.proj.val.2.val.val with h | h
  · exact common hk hl hx hy (HofmannLawsonSpace.specLE_iff.mpr ⟨he, h⟩) hyp
  · rw [inter_comm K L]
    exact common hl hk hy hx (HofmannLawsonSpace.specLE_iff.mpr ⟨he.symm, h⟩) hxp

instance : CoherentSpace Point where
  isCompact_inter K L hc hk hd hl := by
    apply compact_of_sat
    rw [sat_inter hk hl]
    exact CoherentSpace.isCompact_inter _ _ (IsCompact.saturation (hc.image continuous_proj))
      (isSaturated_saturation _) (IsCompact.saturation (hd.image continuous_proj))
      (isSaturated_saturation _)

end Point

end TopologyByExample.TaggedHeights
