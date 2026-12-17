/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.SparseTwin001
public import TopologyByExample.Spaces.SparseTwin011
public import TopologyByExample.Spaces.SparseTwin016
public import TopologyByExample.Spaces.SparseTwin017
public import TopologyByExample.Spaces.SparseTwin046
public import TopologyByExample.Spaces.SparseTwin052
public import TopologyByExample.Spaces.SparseTwin055
public import TopologyByExample.Spaces.UpperSetFinsetReal
public import TopologyByExample.Spaces.UpperUnitIntervalHalf
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CompleteArcSpace
public import TopologyByExample.Theorems.DoubleJonesConnected
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.PathToArc

/-!
# A binary tree with countable deletions at its leaves

The branches split at heights tending to one. Removing countably many leaves from
basic neighbourhoods destroys countable tightness and preserves the arcs through
common ancestors. Rational heights below one form a countable dispersion set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- Heights of the branch points. -/
def BinaryLeafTree.level (n : ℕ) : ℝ := 1 - 1 / ((n : ℝ) + 1)

/-- A point of the binary tree records the choices made below its height.
All as yet undecided bits are stored as `false`. -/
@[ext] structure BinaryLeafTree where
  /-- The height above the root. -/
  height : ℝ
  /-- The root has height zero. -/
  nonneg : 0 ≤ height
  /-- Leaves have height one. -/
  le_one : height ≤ 1
  /-- Successive branch choices. -/
  bit : ℕ → Bool
  /-- The convention for branch choices not yet made. -/
  inactive : ∀ n, height ≤ BinaryLeafTree.level n → bit n = false

namespace BinaryLeafTree

/-- All branch points are at or above the root. -/
theorem level_nonneg (n : ℕ) : 0 ≤ level n := by
  unfold level
  apply sub_nonneg.mpr
  rw [div_le_iff₀ (by positivity)]
  simp

/-- Every split precedes the leaves. -/
theorem level_lt_one (n : ℕ) : level n < 1 :=
  sub_lt_self _ (by positivity)

/-- Branching heights increase with the index. -/
theorem level_mono : Monotone level := by
  intro i j h
  unfold level
  exact sub_le_sub_left (one_div_le_one_div_of_le (by positivity)
    (by exact_mod_cast Nat.add_le_add_right h 1)) _

/-- There are branch points above any height short of the leaves. -/
theorem exists_level {a : ℝ} (ha : a < 1) : ∃ n, a < level n := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr ha)
  exact ⟨n, by unfold level; linarith⟩

/-- Every infinite binary sequence defines a leaf. -/
def leaf (s : ℕ → Bool) : BinaryLeafTree :=
  ⟨1, zero_le_one, le_rfl, s, fun n h ↦ ((level_lt_one n).not_ge h).elim⟩

instance : Nontrivial BinaryLeafTree :=
  ⟨leaf (fun _ ↦ false), leaf (fun _ ↦ true), fun e ↦ by
    have : false = true := congrArg (fun x : BinaryLeafTree ↦ x.bit 0) e
    contradiction⟩

/-- An interval of heights with a prescribed initial word and exceptional set. -/
def box (x : BinaryLeafTree) (a b : ℝ) (F : Set BinaryLeafTree) : Set BinaryLeafTree :=
  {y | a < y.height ∧ y.height < b ∧ (∀ i, level i ≤ a → y.bit i = x.bit i) ∧ y ∉ F}

/-- A box about the given point is contained in the set. -/
def OpenAt (U : Set BinaryLeafTree) (x : BinaryLeafTree) : Prop :=
  ∃ (a b : ℝ) (F : Set BinaryLeafTree), a < x.height ∧ x.height < b ∧ x ∉ F ∧
    F.Countable ∧ (∀ y ∈ F, y.height = 1) ∧ box x a b F ⊆ U

instance : TopologicalSpace BinaryLeafTree where
  IsOpen U := ∀ x ∈ U, OpenAt U x
  isOpen_univ x _ := ⟨-1, 2, ∅, by linarith [x.nonneg], by linarith [x.le_one],
    notMem_empty _, countable_empty, by simp, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨a, b, F, ha, hb, hxF, hF, hFl, hsub⟩ := hU x hx.1
    obtain ⟨c, d, G, hc, hd, hxG, hG, hGl, hsub'⟩ := hV x hx.2
    refine ⟨max a c, min b d, F ∪ G, max_lt ha hc, lt_min hb hd,
      fun h ↦ h.elim hxF hxG, hF.union hG, fun y h ↦ h.elim (hFl y) (hGl y), ?_⟩
    rintro y ⟨hl, hr, hw, hn⟩
    exact ⟨hsub ⟨(max_lt_iff.mp hl).1, (lt_min_iff.mp hr).1,
      fun i hi ↦ hw i (hi.trans (le_max_left ..)), fun h ↦ hn (.inl h)⟩,
      hsub' ⟨(max_lt_iff.mp hl).2, (lt_min_iff.mp hr).2,
        fun i hi ↦ hw i (hi.trans (le_max_right ..)), fun h ↦ hn (.inr h)⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp hx
    obtain ⟨a, b, F, ha, hb, hxF, hF, hFl, hsub⟩ := hS U hU x hx
    exact ⟨a, b, F, ha, hb, hxF, hF, hFl, hsub.trans (subset_sUnion_of_mem hU)⟩

variable {x y : BinaryLeafTree} {a b : ℝ} {F : Set BinaryLeafTree}

/-- The boxes obtained by deleting countably many leaves are open. -/
theorem isOpen_box (x : BinaryLeafTree) (a b : ℝ) (hF : F.Countable)
    (hFl : ∀ y ∈ F, y.height = 1) : IsOpen (box x a b F) := by
  intro y hy
  refine ⟨a, b, F, hy.1, hy.2.1, hy.2.2.2, hF, hFl, ?_⟩
  rintro z ⟨hl, hr, hw, hn⟩
  exact ⟨hl, hr, fun i hi ↦ (hw i hi).trans (hy.2.2.1 i hi), hn⟩

/-- Height varies continuously, even with the finer topology on the leaves. -/
theorem continuous_height : Continuous height := by
  refine continuous_def.mpr fun U hU x hx ↦ ?_
  obtain ⟨a, b, hx', hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hU.mem_nhds hx)
  exact ⟨a, b, ∅, hx'.1, hx'.2, notMem_empty _, countable_empty, by simp,
    fun _ h ↦ hsub ⟨h.1, h.2.1⟩⟩

private def side (n : ℕ) (b : Bool) : Set BinaryLeafTree :=
  {x | level n < x.height ∧ x.bit n = b}

private theorem isOpen_side (n : ℕ) (b : Bool) : IsOpen (side n b) := by
  intro x hx
  exact ⟨level n, 2, ∅, hx.1, by linarith [x.le_one], notMem_empty _,
    countable_empty, by simp, fun _ h ↦ ⟨h.1, (h.2.2.1 n le_rfl).trans hx.2⟩⟩

private theorem differing_bit (h : x.height = y.height) (hne : x ≠ y) :
    ∃ i, level i < x.height ∧ x.bit i ≠ y.bit i := by
  by_contra! he
  apply hne
  refine BinaryLeafTree.ext h (funext fun i ↦ ?_)
  rcases lt_or_ge (level i) x.height with hi | hi
  · exact he i hi
  · exact (x.inactive i hi).trans (y.inactive i (h ▸ hi)).symm

/-- Height and the signed displacement above each branching level. -/
def coordinates (x : BinaryLeafTree) : ℝ × (ℕ → ℝ) :=
  (x.height, fun i ↦ if x.bit i then x.height - level i else level i - x.height)

private theorem frontier_bit (i : ℕ) {x : BinaryLeafTree}
    (hx : x ∈ frontier {z : BinaryLeafTree | z.bit i = true}) : x.height = level i := by
  have hset : {z : BinaryLeafTree | z.bit i = true} = side i true := by
    ext z
    exact ⟨fun h ↦ ⟨lt_of_not_ge fun e ↦ Bool.false_ne_true ((z.inactive i e).symm.trans h),
      h⟩, fun h ↦ h.2⟩
  rw [hset, (isOpen_side i true).frontier_eq] at hx
  have hle : level i ≤ x.height :=
    closure_minimal (s := side i true) (t := height ⁻¹' Ici (level i))
      (fun _ h ↦ h.1.le) (isClosed_Ici.preimage continuous_height) hx.1
  refine le_antisymm (le_of_not_gt fun h ↦ ?_) hle
  have hf : x.bit i = false := Bool.eq_false_iff.mpr fun e ↦ hx.2 ⟨h, e⟩
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hx.1 _ (isOpen_side i false) ⟨h, hf⟩
  exact Bool.false_ne_true (hz.2.symm.trans hz'.2)

/-- Each coordinate is continuous since the two possible signs agree at the split. -/
theorem continuous_coordinates : Continuous coordinates := by
  refine continuous_height.prodMk (continuous_pi fun i ↦ ?_)
  refine Continuous.if ?_ (continuous_height.sub continuous_const)
    (continuous_const.sub continuous_height)
  intro x hx
  rw [frontier_bit i hx]

/-- The signs recover each active bit. -/
theorem coordinates_injective : Function.Injective coordinates := by
  intro x y he
  have h : x.height = y.height := congrArg Prod.fst he
  by_contra hne
  obtain ⟨i, hi, hb⟩ := differing_bit h hne
  have hc := congrFun (congrArg Prod.snd he) i
  cases hx : x.bit i <;> cases hy : y.bit i <;>
    simp [coordinates, hx, hy] at hb hc <;> linarith

instance : SubmetrizableSpace BinaryLeafTree :=
  RealExtension.submetrizableSpace_of_continuous_injective continuous_coordinates
    coordinates_injective

/-- Basic boxes before the leaf deletions use finitely many signs in the metrizable
coordinates. -/
private theorem box_approx {U : Set BinaryLeafTree} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set (ℝ × (ℕ → ℝ)), IsOpen V ∧ coordinates x ∈ V ∧
      (coordinates ⁻¹' V \ U).Countable := by
  obtain ⟨a, b, F, ha, hb, _, hF, _, hsub⟩ := hU x hx
  obtain ⟨n, hn⟩ := exists_level (ha.trans_le x.le_one)
  let I : Set ℕ := {i | level i ≤ a}
  have hI : I.Finite :=
    (finite_lt_nat n).subset fun _ hi ↦ lt_of_not_ge fun hj ↦
      hn.not_ge ((level_mono hj).trans hi)
  let S (i : ℕ) : Set ℝ := if x.bit i then Ioi 0 else Iio 0
  let P (i : ℕ) : Set (ℝ × (ℕ → ℝ)) := {w | w.2 i ∈ S i}
  have hP (i : ℕ) : IsOpen (P i) := by
    have h : IsOpen (S i) := by unfold S; split <;> first | exact isOpen_Ioi | exact isOpen_Iio
    exact h.preimage ((continuous_apply i).comp continuous_snd)
  have hsign {z : BinaryLeafTree} (hz : a < z.height) {i : ℕ} (hi : i ∈ I) :
      coordinates z ∈ P i ↔ z.bit i = x.bit i := by
    have hlt : level i < z.height := lt_of_le_of_lt hi hz
    cases hx' : x.bit i <;> cases hz' : z.bit i <;>
      simp [P, S, coordinates, hx', hz'] <;> linarith
  refine ⟨(Prod.fst ⁻¹' Ioo a b) ∩ ⋂ i ∈ I, P i,
    (isOpen_Ioo.preimage continuous_fst).inter (hI.isOpen_biInter (fun i _ ↦ hP i)),
    ⟨⟨ha, hb⟩, mem_iInter₂.mpr (fun _ hi ↦ (hsign ha hi).mpr rfl)⟩, hF.mono ?_⟩
  rintro z ⟨⟨⟨hl, hr⟩, hp⟩, hu⟩
  by_contra h
  exact hu (hsub ⟨hl, hr, fun i hi ↦ (hsign hl hi).mp (mem_iInter₂.mp hp i hi), h⟩)

instance : HereditarilyLindelofSpace BinaryLeafTree := by
  refine ⟨fun A _ ↦ isLindelof_of_countable_subcover fun {ι} U hU hcov ↦ ?_⟩
  choose i hi using (fun x : A ↦ mem_iUnion.mp (hcov x.property))
  choose V hV hx he using fun x : A ↦ box_approx (hU (i x)) (hi x)
  have hL := HereditarilyLindelofSpace.isLindelof (coordinates '' A)
  obtain ⟨C, hC, hsub⟩ := hL.elim_countable_subcover V hV (by
    rintro _ ⟨x, hxA, rfl⟩
    exact mem_iUnion.mpr ⟨⟨x, hxA⟩, hx _⟩)
  let D := ⋃ x ∈ C, (coordinates ⁻¹' V x \ U (i x))
  have hD : D.Countable := hC.biUnion fun x _ ↦ he x
  refine ⟨i '' (C ∪ Subtype.val ⁻¹' D),
    (hC.union (hD.preimage Subtype.val_injective)).image _, ?_⟩
  intro z hz
  obtain ⟨x, hxc, hv⟩ := mem_iUnion₂.mp (hsub ⟨z, hz, rfl⟩)
  by_cases h : z ∈ U (i x)
  · exact mem_iUnion₂.mpr ⟨_, ⟨x, .inl hxc, rfl⟩, h⟩
  · have hzD : z ∈ D := mem_iUnion₂.mpr ⟨x, hxc, hv, h⟩
    exact mem_iUnion₂.mpr ⟨_, ⟨⟨z, hz⟩, .inr hzD, rfl⟩, hi _⟩

/-- The ancestor of `x` at a specified height. -/
def below (x : BinaryLeafTree) (t : Icc 0 x.height) : BinaryLeafTree where
  height := t
  nonneg := t.property.1
  le_one := t.property.2.trans x.le_one
  bit i := if level i < t then x.bit i else false
  inactive _ hi := ite_eq_right hi.not_gt

private theorem below_bit (x : BinaryLeafTree) (t : Icc 0 x.height)
    (i : ℕ) (hi : level i < (t : ℝ)) : (below x t).bit i = x.bit i := ite_eq_left hi

private theorem below_top (x : BinaryLeafTree) (t : Icc 0 x.height)
    (ht : (t : ℝ) = x.height) : below x t = x := by
  refine BinaryLeafTree.ext ht (funext fun i ↦ ?_)
  rcases lt_or_ge (level i) (t : ℝ) with hi | hi
  · exact below_bit x t i hi
  · exact ((below x t).inactive i hi).trans (x.inactive i (ht ▸ hi)).symm

private theorem below_leaf (x : BinaryLeafTree) (t : Icc 0 x.height)
    (ht : (below x t).height = 1) : below x t = x :=
  below_top x t (le_antisymm t.property.2 (x.le_one.trans (ge_of_eq ht)))

/-- Along a branch all active bits are fixed and the only possible leaf is its top. -/
theorem continuous_below (x : BinaryLeafTree) : Continuous (below x) := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
  obtain ⟨a, b, F, ha, hb, hnot, _, hFl, hsub⟩ := hU (below x t) ht
  have havoid : ∀ᶠ u in 𝓝 t, below x u ∉ F := by
    by_cases hx : x ∈ F
    · have hlt : (t : ℝ) < 1 := lt_of_le_of_ne (below x t).le_one (fun e ↦
        hnot ((below_leaf x t e).symm ▸ hx))
      filter_upwards [(isOpen_Iio.preimage continuous_subtypeVal).mem_nhds hlt] with u hu huF
      exact (show (u : ℝ) < 1 from hu).ne (hFl _ huF)
    · exact Filter.Eventually.of_forall fun u hu ↦ hx ((below_leaf x u (hFl _ hu)) ▸ hu)
  have hmem : (t : ℝ) ∈ Ioo a b := ⟨ha, hb⟩
  filter_upwards [(isOpen_Ioo.preimage continuous_subtypeVal).mem_nhds hmem, havoid]
    with u hu huF
  refine hsub ⟨hu.1, hu.2, ?_, huF⟩
  exact fun i hi ↦ (below_bit x u i (hi.trans_lt hu.1)).trans
    (below_bit x t i (hi.trans_lt ha)).symm

variable {z : BinaryLeafTree} {c : ℝ}

private theorem ascend (hFl : ∀ w ∈ F, w.height = 1) (hy : y ∈ box x a b F)
    (hc : c ∈ Icc 0 y.height) (ha : a < c) :
    JoinedIn (box x a b F) (below y ⟨c, hc⟩) y := by
  let p := Path.segment c y.height
  have hp (t) : p t ∈ Icc c y.height := by
    rw [← segment_eq_Icc hc.2, ← Path.range_segment]
    exact mem_range_self t
  let q : unitInterval → Icc 0 y.height := fun t ↦
    ⟨p t, hc.1.trans (hp t).1, (hp t).2⟩
  have hq : Continuous q := p.continuous.subtype_mk _
  have hs : below y (q 0) = below y ⟨c, hc⟩ := congrArg (below y) (Subtype.ext p.source)
  refine ⟨⟨⟨_, (continuous_below y).comp hq⟩, hs, below_top y (q 1) p.target⟩, ?_⟩
  intro t
  have ht : a < p t := ha.trans_le (hp t).1
  change below y (q t) ∈ box x a b F
  refine ⟨ht, (hp t).2.trans_lt hy.2.1, ?_, ?_⟩
  · exact fun i hi ↦ (below_bit y (q t) i (hi.trans_lt ht)).trans (hy.2.2.1 i hi)
  · exact fun h ↦ hy.2.2.2 ((below_leaf y (q t) (hFl _ h)) ▸ h)

/-- Two points in a box are joined inside it by ascending from a common ancestor. -/
theorem joinedIn_box (hFl : ∀ w ∈ F, w.height = 1)
    (hy : y ∈ box x a b F) (hz : z ∈ box x a b F) : JoinedIn (box x a b F) y z := by
  classical
  have hex := exists_level (hy.1.trans_le y.le_one)
  let n := Nat.find hex
  let c := min (min y.height z.height) (level n)
  have hc : a < c := lt_min (lt_min hy.1 hz.1) (Nat.find_spec hex)
  have hc₀ : 0 ≤ c := le_min (le_min y.nonneg z.nonneg) (level_nonneg n)
  have hcy : c ∈ Icc 0 y.height := ⟨hc₀, (min_le_left ..).trans (min_le_left ..)⟩
  have hcz : c ∈ Icc 0 z.height := ⟨hc₀, (min_le_left ..).trans (min_le_right ..)⟩
  have e : below y ⟨c, hcy⟩ = below z ⟨c, hcz⟩ := by
    refine BinaryLeafTree.ext rfl (funext fun i ↦ ?_)
    rcases lt_or_ge (level i) c with hi | hi
    · have hin : i < n := lt_of_not_ge fun h ↦ hi.not_ge
        ((min_le_right _ (level n)).trans (level_mono h))
      have hia : level i ≤ a := le_of_not_gt (Nat.find_min hex hin)
      rw [below_bit _ _ _ hi, below_bit _ _ _ hi, hy.2.2.1 i hia, hz.2.2.1 i hia]
    · exact ((below y ⟨c, hcy⟩).inactive i hi).trans
        ((below z ⟨c, hcz⟩).inactive i hi).symm
  have h := (ascend hFl hy hcy hc).symm
  rw [e] at h
  exact h.trans (ascend hFl hz hcz hc)

instance : LocallyArcConnectedSpace BinaryLeafTree := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨a, b, F, ha, hb, hn, hF, hFl, hsub⟩ := hU x hx
  refine ⟨box x a b F, isOpen_box _ _ _ hF hFl, ⟨ha, hb, fun _ _ ↦ rfl, hn⟩, hsub, ?_⟩
  let : PathPreconnectedSpace (box x a b F) :=
    ⟨fun y z ↦ (joinedIn_box hFl y.property z.property).joined_subtype⟩
  let := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := box x a b F)
  exact .of_injectivelyPathConnectedSpace

instance : ArcConnectedSpace BinaryLeafTree := by
  have h (x y : BinaryLeafTree) : y ∈ box x (-1) 2 ∅ := by
    refine ⟨by linarith [y.nonneg], by linarith [y.le_one], ?_, notMem_empty _⟩
    exact fun i hi ↦ by linarith [level_nonneg i]
  let : PathPreconnectedSpace BinaryLeafTree :=
    ⟨fun x y ↦ (joinedIn_box (by simp) (h x x) (h x y)).joined⟩
  let := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := BinaryLeafTree)
  exact .of_injectivelyPathConnectedSpace

/-- Below the leaves, only finitely many bits can have been decided. -/
theorem finite_fibre {r : ℝ} (hr : r < 1) : {x : BinaryLeafTree | x.height = r}.Finite := by
  obtain ⟨n, hn⟩ := exists_level hr
  let f (x : BinaryLeafTree) (i : Fin n) := x.bit i
  refine Set.Finite.of_injOn (mapsTo_univ f _) ?_ finite_univ
  intro x hx y hy he
  change x.height = r at hx
  change y.height = r at hy
  refine BinaryLeafTree.ext (hx.trans hy.symm) (funext fun i ↦ ?_)
  rcases lt_or_ge i n with hi | hi
  · exact congrFun he ⟨i, hi⟩
  · have h := hn.le.trans (level_mono hi)
    exact (x.inactive i (hx.le.trans h)).trans (y.inactive i (hy.le.trans h)).symm

/-- Rational heights strictly below one. -/
def cuts : Set BinaryLeafTree :=
  ⋃ q : {q : ℚ // (q : ℝ) < 1}, {x | x.height = (q.val : ℝ)}

/-- Only countably many points occur at rational heights below the leaves. -/
theorem countable_cuts : cuts.Countable :=
  countable_iUnion fun q ↦ (finite_fibre q.property).countable

/-- The rational cuts are also dense. -/
theorem dense_cuts : Dense cuts := by
  refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_
  obtain ⟨a, b, F, ha, hb, _, _, hFl, hsub⟩ := hU x hx
  rcases x.nonneg.eq_or_lt with h | h
  · exact ⟨x, hx, mem_iUnion.mpr ⟨⟨0, by norm_num⟩, by simpa using h.symm⟩⟩
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (max_lt h ha)
  have hq₁ := hq'.trans_le x.le_one
  let t : Icc 0 x.height := ⟨q, (max_lt_iff.mp hq).1.le, hq'.le⟩
  have hat := (max_lt_iff.mp hq).2
  exact ⟨below x t, hsub ⟨hat, hq'.trans hb, fun i hi ↦ below_bit x t i (hi.trans_lt hat),
    fun h ↦ hq₁.ne (hFl _ h)⟩, mem_iUnion.mpr ⟨⟨q, hq₁⟩, rfl⟩⟩

instance : TopologicalSpace.SeparableSpace BinaryLeafTree := ⟨cuts, countable_cuts, dense_cuts⟩

private theorem height_eq {U : Set BinaryLeafTree} (hu : U ⊆ cutsᶜ) (hc : IsPreconnected U)
    (hx : x ∈ U) (hy : y ∈ U) : x.height = y.height := by
  have h {w v : BinaryLeafTree} (hw : w ∈ U) (hv : v ∈ U) : ¬ w.height < v.height := by
    intro hlt
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hlt
    obtain ⟨z, hz, he⟩ := hc.intermediate_value hw hv continuous_height.continuousOn
      ⟨hq.le, hq'.le⟩
    exact hu hz (mem_iUnion.mpr ⟨⟨q, hq'.trans_le v.le_one⟩, he⟩)
  exact le_antisymm (le_of_not_gt (h hy hx)) (le_of_not_gt (h hx hy))

/-- The complement of the rational cuts is totally disconnected. -/
theorem isTotallyDisconnected_compl_cuts : IsTotallyDisconnected cutsᶜ := by
  intro U hu hc x hx y hy
  by_contra hne
  have h := height_eq hu hc hx hy
  obtain ⟨i, hi, hb⟩ := differing_bit h hne
  have hsub : U ⊆ side i (x.bit i) ∪ side i (y.bit i) := by
    intro z hz
    have hzi := hi.trans_eq (height_eq hu hc hx hz)
    have he : z.bit i = x.bit i ∨ z.bit i = y.bit i := by
      cases hx : x.bit i <;> cases hy : y.bit i <;> cases z.bit i <;> simp_all
    exact he.imp (fun e ↦ ⟨hzi, e⟩) (fun e ↦ ⟨hzi, e⟩)
  obtain ⟨z, _, hzx, hzy⟩ := hc _ _ (isOpen_side _ _) (isOpen_side _ _) hsub
    ⟨x, hx, hi, rfl⟩ ⟨y, hy, hi.trans_eq h, rfl⟩
  exact hb (hzx.2.symm.trans hzy.2)

instance : HasCountableDispersionSet BinaryLeafTree :=
  ⟨cuts, countable_cuts, isTotallyDisconnected_compl_cuts⟩

/-- The topology allows removal of any countable family of leaves. -/
theorem isClosed_of_countable_leaves (hF : F.Countable) (hFl : ∀ y ∈ F, y.height = 1) :
    IsClosed F := by
  refine isOpen_compl_iff.mp ?_
  intro x hx
  exact ⟨-1, 2, F, by linarith [x.nonneg], by linarith [x.le_one], hx, hF, hFl,
    fun _ h ↦ h.2.2.2⟩

/-- Every neighbourhood of a leaf contains another leaf, by diagonalisation
beyond its prescribed initial word. -/
theorem mem_closure_leaves (hx : x.height = 1) :
    x ∈ closure {y | y.height = 1 ∧ y ≠ x} := by
  refine mem_closure_iff.mpr fun U hU hxU ↦ ?_
  obtain ⟨a, b, F, ha, hb, _, hF, _, hsub⟩ := hU x hxU
  obtain ⟨n, hn⟩ := exists_level (ha.trans_eq hx)
  obtain ⟨f, hf⟩ := (hF.insert x).exists_eq_range (insert_nonempty _ _)
  let y := leaf fun i ↦ if i < n then x.bit i else !(f (i - n)).bit i
  have hne : y ∉ insert x F := by
    rw [hf]
    rintro ⟨j, he⟩
    have he' := congrArg (fun z : BinaryLeafTree ↦ z.bit (j + n)) he
    simp [y, leaf] at he'
  have he : y.height = 1 := rfl
  have hw (i) (hi : level i ≤ a) : y.bit i = x.bit i :=
    ite_eq_left (lt_of_not_ge fun h ↦ hn.not_ge ((level_mono h).trans hi))
  exact ⟨y, hsub ⟨ha.trans_eq (hx.trans he.symm), (he.trans hx.symm).trans_lt hb, hw,
    fun h ↦ hne (.inr h)⟩, he, fun h ↦ hne (.inl h)⟩

/-- A leaf lies in the closure of all the other leaves and of no countable
subset of them. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace BinaryLeafTree := by
  intro h
  let x := leaf (fun _ ↦ false)
  obtain ⟨C, hC, hc, hx⟩ := h.out _ x (mem_closure_leaves (x := x) rfl)
  rw [(isClosed_of_countable_leaves hc (fun y hy ↦ (hC hy).1)).closure_eq] at hx
  exact (hC hx).2 rfl

/-- In the interior of the closure of a basic box, all the missing leaves
of that box reappear. -/
theorem box_subset_interior_closure (x : BinaryLeafTree) (a b : ℝ)
    (hFl : ∀ y ∈ F, y.height = 1) :
    box x a b ∅ ⊆ interior (closure (box x a b F)) := by
  have hopen := isOpen_box x a b countable_empty (by simp)
  refine interior_maximal ?_ hopen
  intro y hy
  refine mem_closure_iff.mpr fun U hU hyU ↦ ?_
  obtain ⟨z, ⟨hu, hz⟩, hm⟩ :=
    dense_iff_inter_open.mp dense_cuts _ (hU.inter hopen) ⟨y, hyU, hy⟩
  obtain ⟨q, hq⟩ := mem_iUnion.mp hm
  have hlt : z.height < 1 := lt_of_eq_of_lt hq q.property
  exact ⟨z, hu, hz.1, hz.2.1, hz.2.2.1, fun h ↦ hlt.ne (hFl z h)⟩

/-- Regular open neighbourhoods of the all-zero leaf cannot omit every leaf
having precisely one nonzero bit. -/
theorem not_semiregularSpace : ¬SemiregularSpace BinaryLeafTree := by
  intro ⟨h⟩
  let x := leaf fun _ ↦ false
  let e (n : ℕ) := leaf fun i ↦ decide (i = n)
  have ho : IsOpen (range e)ᶜ :=
    (isClosed_of_countable_leaves (countable_range _) (by rintro _ ⟨n, rfl⟩; rfl)).isOpen_compl
  have hx : x ∈ (range e)ᶜ := by
    rintro ⟨n, hn⟩
    have he := congrArg (fun z : BinaryLeafTree ↦ z.bit n) hn
    simp [e, x, leaf] at he
  obtain ⟨U, hr, hxU, hsub⟩ := h.isOpen_iff.mp ho x hx
  obtain ⟨a, b, F, ha, hb, _, _, hFl, hbox⟩ := h.isOpen hr x hxU
  obtain ⟨n, hn⟩ := exists_level (a := a) ha
  have he : e n ∈ box x a b ∅ := by
    refine ⟨ha, hb, fun i hi ↦ ?_, notMem_empty _⟩
    have hne : i ≠ n := fun h ↦ hn.not_ge (h ▸ hi)
    simp [e, x, leaf, hne]
  have heU : e n ∈ U := by
    rw [← show interior (closure U) = U from hr]
    exact interior_mono (closure_mono hbox) (box_subset_interior_closure x a b hFl he)
  exact hsub heU (mem_range_self n)

end BinaryLeafTree
end TopologyByExample
