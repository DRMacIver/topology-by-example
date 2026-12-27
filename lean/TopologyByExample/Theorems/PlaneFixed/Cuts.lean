/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneFixed.Arbor
public import TopologyByExample.Theorems.PlaneFixed.Banks
public import TopologyByExample.Theorems.PlaneFixed.PlaneLift
import Mathlib.Tactic.Linarith

/-!
# Cut coordinates and the order of the banks

Join one exterior tip to each of the others by the unique arc in the enlarged tree.
Normalize arcwise lifts of the cut coordinates on the base. The possible simultaneous
limits from the exterior differ from the canonical values by totally ordered labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PlaneFixed

/-! ## Normalizing a cut on an arc tree

The lower bank determines a representative on the part of the tree lying on the
cut. Extend it to all points by path lifting. Off the cut this choice differs
from the argument increment by either zero or one.
-/

section

open Set Filter Function Topology Complex unitInterval

variable {X : Set ℂ} {a : I → ℂ} {u : ℂ → ℝ}

theorem along_step (h : Along X u)
    (he : ∀ x ∈ X, (u x : Turn) = bearing (a 1) x - bearing (a 0) x)
    {p : I → ℂ} (hp : Continuous p) (hs : range p ⊆ X) {t : I}
    (h₀ : p t ≠ a 0) (h₁ : p t ≠ a 1) :
    ∀ᶠ s in 𝓝 t, u (p s) = u (p t) + stepAngle (a 0) (a 1) (p t) (p s) := by
  have hr := (tendsto_const_nhds (x := u (p t))).add
    (stepAngle_tendsto tendsto_const_nhds (hp.tendsto t) h₀ h₁)
  rw [add_zero] at hr
  filter_upwards [eventually_turn_eq ((h.comp hp hs).tendsto t) hr] with s h'
  apply h'
  rw [AddCircle.coe_add, he _ (hs (mem_range_self t)), he _ (hs (mem_range_self s)),
    stepAngle_coe]
  abel

/-- The bit bound propagates away from the trace of the cut. -/
theorem banks_along (ha : Continuous a) (h₀ : a 0 ∉ X) (h₁ : a 1 ∉ X)
    (h : Along X u) (he : ∀ x ∈ X, (u x : Turn) = bearing (a 1) x - bearing (a 0) x)
    (hm : ∀ x ∈ X ∩ range a, Banks a x (u x)) (hx : IsPathConnected X)
    (hn : (X ∩ range a).Nonempty) : ∀ x ∈ X, Banks a x (u x) := by
  intro x hx'
  by_cases hxa : x ∈ range a
  · exact hm x ⟨hx', hxa⟩
  obtain ⟨r, hr, hr'⟩ := hn
  obtain ⟨p, hp⟩ := hx.joinedIn r hr x hx'
  let S := {t | p t ∉ range a → isBit (change a (p t) - u (p t))}
  have hl (t : I) : ∀ᶠ s in 𝓝 t, s ∈ S ↔ t ∈ S := by
    have h₀' : p t ≠ a 0 := fun e ↦ h₀ (e ▸ hp t)
    have h₁' : p t ≠ a 1 := fun e ↦ h₁ (e ▸ hp t)
    have hw := along_step h he p.continuous (range_subset_iff.mpr hp) h₀' h₁'
    by_cases ht : p t ∈ range a
    · filter_upwards [hw, (p.continuous.tendsto t).eventually (hm _ ⟨hp t, ht⟩).bound]
        with s hs hs'
      exact iff_of_true (fun hne ↦ by rw [hs]; exact hs' hne) (fun hne ↦ (hne ht).elim)
    have hz := (p.continuous.tendsto t).eventually (change_eq_near ha ht)
    have hw' := (isCompact_range ha).isClosed.isOpen_compl.eventually_mem ht
    filter_upwards [hw, hz, (p.continuous.tendsto t).eventually hw'] with s hs hs' ho
    change (p s ∉ range a → _) ↔ (p t ∉ range a → _)
    rw [hs, hs', add_sub_add_right_eq_sub]
    exact ⟨fun hh _ ↦ hh ho, fun hh _ ↦ hh ht⟩
  have hc : IsClopen S :=
    ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun t ht ↦
      (hl t).mono fun s he' hs ↦ ht (he'.mp hs)),
      isOpen_iff_mem_nhds.mpr fun t ht ↦ (hl t).mono fun _ he' ↦ he'.mpr ht⟩
  have h0 : (0 : I) ∈ S := fun hne ↦ (hne (p.source.symm ▸ hr')).elim
  have hh : (1 : I) ∈ S := (hc.eq_univ ⟨0, h0⟩).symm ▸ mem_univ (1 : I)
  change p 1 ∉ range a → isBit (change a (p 1) - u (p 1)) at hh
  rw [p.target] at hh
  exact banks_outside ha hxa (hh hxa)

/-- The normalized real argument on a domain meeting the cut in a connected set. -/
theorem normalization (hX : ArcTree X) (ha : Continuous a) (hi : Injective a)
    (h₀ : a 0 ∉ X) (h₁ : a 1 ∉ X) (hm : IsConnected (X ∩ range a))
    (hcX : IsCompact (X ∩ range a)) :
    ∃ u : ℂ → ℝ, Along X u ∧ ∀ x ∈ X, Banks a x (u x) := by
  obtain ⟨F⟩ := exists_secants ha hi
  have hθ : ContinuousOn (fun x ↦ bearing (a 1) x - bearing (a 0) x) X :=
    fun x hx ↦ ((bearing_at (show x ≠ a 1 from fun e ↦ h₁ (e ▸ hx))).sub
      (bearing_at (show x ≠ a 0 from fun e ↦ h₀ (e ▸ hx)))).continuousWithinAt
  obtain ⟨v, hv, he⟩ := hX.lift hθ
  let S := a ⁻¹' (X ∩ range a)
  have hc : IsPreconnected S :=
    hm.isPreconnected.preimage_of_isClosedMap hi ha.isClosedMap inter_subset_right
  have hs {t} (ht : t ∈ S) : t ∈ Ioo (0 : I) 1 :=
    ⟨lt_of_le_of_ne (show 0 ≤ t from t.property.1) (fun e ↦ h₀ (e ▸ ht.1)),
      lt_of_le_of_ne (show t ≤ 1 from t.property.2) (fun e ↦ h₁ (e ▸ ht.1))⟩
  obtain ⟨z, hz, t, rfl⟩ := hm.nonempty
  have ht : t ∈ S := ⟨hz, mem_range_self _⟩
  have hvs : ContinuousOn (fun t ↦ v (a t)) S := by
    have hp (p q : I) (hp : p ∈ S) (hq : q ∈ S) :
        ContinuousOn v (a '' uIcc p q) := by
      have hsub : uIcc p q ⊆ S := hc.ordConnected.uIcc_subset hp hq
      let b : Path (a 0) (a 1) := ⟨⟨a, ha⟩, rfl, rfl⟩
      have he' : range (b.subpath p q) = a '' uIcc p q := b.range_subpath _ _
      rw [← he']
      apply hv _ (b.subpath p q).continuous
      rw [he']
      exact image_subset_iff.mpr fun _ hx ↦ (hsub hx).1
    have hcs : IsCompact S := by
      exact (hcX.isClosed.preimage ha).isCompact
    obtain ⟨l, hl, hle⟩ := hcs.exists_isLeast ⟨t, ht⟩
    obtain ⟨r, hr, hre⟩ := hcs.exists_isGreatest ⟨t, ht⟩
    exact (hp l r hl hr).comp ha.continuousOn (fun s h ↦
      mem_image_of_mem a (mem_uIcc_of_le (hle h) (hre h)))
  have hF : ContinuousOn F.lower S := fun s h ↦ (F.lower_continuousAt (hs h)).continuousWithinAt
  have hw (s) (h : s ∈ S) : (F.lower s : Turn) = (v (a s) : Turn) :=
    (F.lower_coe hi (hs h)).trans (he _ h.1).symm
  let d := F.lower t - v (a t)
  have hd : (d : Turn) = 0 := by simp [d, hw t ht]
  have hc' : Along X (fun x ↦ d + v x) :=
    fun p hp hsp ↦ continuousOn_const.add (hv p hp hsp)
  refine ⟨_, hc', banks_along ha h₀ h₁ hc' ?_ ?_ hX.path hm.nonempty⟩
  · intro x hx
    rw [AddCircle.coe_add, hd, zero_add, he _ hx]
  · rintro _ ⟨h, s, rfl⟩
    have h' : s ∈ S := ⟨h, mem_range_self _⟩
    have eq : F.lower s - v (a s) = d := turn_sub_const hc hF hvs hw h' ht
    rw [← sub_eq_iff_eq_add.mp eq]
    exact F.banks ha hi (hs h')

end

/-! ## Cuts joining exterior points

Choose a simple arc between every two exterior endpoints. A cut uses only its
two arms and the compactum, including both complete arms. Its argument has a
canonical normalization on the common truncated domain.
-/

section

open Set Function Topology unitInterval

namespace Arms

variable {ι : Type} (A : Arms ι)

theorem exists_cut (i j : ι) :
    ∃ p : Path (A.tip i) (A.tip j), range p ⊆ A.carrier ∧ (i ≠ j → Injective p) := by
  have h := A.carrier_path.joinedIn _ (A.tip_carrier i) _ (A.tip_carrier j)
  by_cases e : i = j
  · exact ⟨h.somePath, range_subset_iff.mpr h.somePath_mem, fun hne ↦ (hne e).elim⟩
  obtain ⟨p, hi, hs⟩ := simple_in h
    (fun eq ↦ e (A.cell_unique (A.tip_cell i) (eq ▸ A.tip_cell j)))
  exact ⟨p, hs, fun _ ↦ hi⟩

/-- A chosen simple cut between two distinct tips. -/
def cut (i j : ι) := (A.exists_cut i j).choose

theorem cut_le (i j : ι) : range (A.cut i j) ⊆ A.carrier :=
  (A.exists_cut i j).choose_spec.1

theorem cut_inj {i j : ι} (h : i ≠ j) : Injective (A.cut i j) :=
  (A.exists_cut i j).choose_spec.2 h

theorem cut_pair {i j : ι} (h : i ≠ j) :
    range (A.cut i j) ⊆ A.base ∪ A.arm i ∪ A.arm j :=
  A.arc_pair (A.cut_inj h) (A.cut_le _ _) (.inr (A.tip_arm i)) (.inr (A.tip_arm j))

theorem cut_cell {i j k : ι} (h : i ≠ j)
    {z : ℂ} (hz : z ∈ range (A.cut i j)) (hc : z ∈ A.cell k) : k = i ∨ k = j := by
  rcases A.cut_pair h hz with (h | h) | h
  · exact (A.cell_out hc h).elim
  · exact .inl (A.cell_unique hc (A.arm_cell h (A.cell_out hc)))
  exact .inr (A.cell_unique hc (A.arm_cell h (A.cell_out hc)))

theorem cut_source {i j : ι} : A.tip i ∈ range (A.cut i j) := ⟨0, (A.cut i j).source⟩

theorem cut_target {i j : ι} : A.tip j ∈ range (A.cut i j) := ⟨1, (A.cut i j).target⟩

theorem left_arm {i j : ι} (h : i ≠ j) : A.arm i ⊆ range (A.cut i j) := by
  have hr := A.through_root (A.cut_le i j) (isPreconnected_range (A.cut i j).continuous)
    A.cut_source A.cut_target (A.tip_cell i) (fun hc ↦ h (A.cell_unique hc (A.tip_cell j)))
  let : Nonempty ι := ⟨i⟩
  exact A.carrier_tree.contains (A.cont i) (A.inj i) (A.arm_le i) (A.cut_le _ _)
    (curve_path (A.cut i j).continuous) hr A.cut_source

theorem right_arm {i j : ι} (h : i ≠ j) : A.arm j ⊆ range (A.cut i j) := by
  have hr := A.through_root (A.cut_le i j) (isPreconnected_range (A.cut i j).continuous)
    A.cut_target A.cut_source (A.tip_cell j) (fun hc ↦ h (A.cell_unique (A.tip_cell i) hc))
  let : Nonempty ι := ⟨i⟩
  exact A.carrier_tree.contains (A.cont j) (A.inj j) (A.arm_le j) (A.cut_le _ _)
    (curve_path (A.cut i j).continuous) hr A.cut_target

theorem root_on_left {i j : ι} (h : i ≠ j) : A.a i 0 ∈ range (A.cut i j) :=
  A.left_arm h (mem_range_self _)

theorem cut_triangle (i : ι) {j k : ι} (h : j ≠ k) :
    range (A.cut j k) ⊆ range (A.cut i j) ∪ range (A.cut i k) := by
  let : Nonempty ι := ⟨i⟩
  apply A.carrier_tree.contains (A.cut _ _).continuous (A.cut_inj h) (A.cut_le _ _)
    (union_subset (A.cut_le _ _) (A.cut_le _ _))
  · exact (curve_path (A.cut i j).continuous).union (curve_path (A.cut i k).continuous)
      ⟨_, A.cut_source, A.cut_source⟩
  · rw [(A.cut j k).source]
    exact .inl A.cut_target
  · rw [(A.cut j k).target]
    exact .inr A.cut_target

theorem cut_compact {i j : ι} (h : i ≠ j) :
    IsCompact (A.core ∩ range (A.cut i j)) := by
  let D := A.base ∪ A.a i '' Iic half ∪ A.a j '' Iic half
  have hd : IsCompact D :=
    (A.compact.union (isClosed_Iic.isCompact.image (A.cont i))).union
      (isClosed_Iic.isCompact.image (A.cont j))
  have he : A.core ∩ range (A.cut i j) = D ∩ range (A.cut i j) := by
    refine Subset.antisymm (fun x hx ↦ ⟨?_, hx.2⟩)
      (inter_subset_inter_left _ ?_)
    · by_cases hb : x ∈ A.base
      · exact .inl (.inl hb)
      obtain ⟨k, hk⟩ := mem_iUnion.mp (hx.1.resolve_left hb)
      rcases A.cut_cell h hx.2 (A.arm_cell (image_subset_range _ _ hk) hb) with rfl | rfl
      · exact .inl (.inr hk)
      exact .inr hk
    rintro x ((hx | hx) | hx)
    · exact .inl hx
    · exact .inr (mem_iUnion.mpr ⟨i, hx⟩)
    exact .inr (mem_iUnion.mpr ⟨j, hx⟩)
  rw [he]
  exact hd.inter_right (isCompact_range (A.cut _ _).continuous).isClosed

theorem exists_value (i j : ι) :
    ∃ u : ℂ → ℝ, Along A.core u ∧ (i ≠ j → ∀ x ∈ A.core, Banks (A.cut i j) x (u x)) := by
  by_cases h : i = j
  · exact ⟨fun _ ↦ 0, fun _ _ _ ↦ continuousOn_const, fun h' ↦ (h' h).elim⟩
  let : Nonempty ι := ⟨i⟩
  have hm := A.carrier_tree.meet A.core_carrier (A.cut_le i j) A.core_path
    (curve_path (A.cut i j).continuous)
    ⟨_, A.base_core (A.start i), A.root_on_left h⟩
  obtain ⟨u, hu, he⟩ := normalization A.core_tree (A.cut i j).continuous (A.cut_inj h)
    (by rw [(A.cut i j).source]; exact A.tip_not_core _)
    (by rw [(A.cut i j).target]; exact A.tip_not_core _) hm.isConnected (A.cut_compact h)
  exact ⟨u, hu, fun _ ↦ he⟩

/-- The normalized real argument of the two endpoints. -/
def value (i j : ι) := (A.exists_value i j).choose

theorem value_along (i j : ι) : Along A.core (A.value i j) :=
  (A.exists_value i j).choose_spec.1

theorem banks {i j : ι} (h : i ≠ j) {x : ℂ} (hx : x ∈ A.core) :
    Banks (A.cut i j) x (A.value i j x) :=
  (A.exists_value i j).choose_spec.2 h _ hx

theorem value_coe {i j : ι} (h : i ≠ j) {x : ℂ} (hx : x ∈ A.core) :
    (A.value i j x : Turn) = bearing (A.tip j) x - bearing (A.tip i) x := by
  simpa only [Path.source, Path.target] using (A.banks h hx).coe

end Arms

end

/-! ## Differences of angular increments on a tree

Subtracting two cuts from the same root gives the increment along the cut joining
their other tips. It suffices to normalize lifts on two intersecting arcs.
-/

section

open Set Function Topology unitInterval

namespace Arms

variable {ι : Type} (A : Arms ι)

theorem away_lift {i j : ι} (h : i ≠ j) {z : ℂ} (hz : z ∉ range (A.cut i j)) :
    LiftsOn (fun x ↦ bearing x z) (range (A.cut i j)) :=
  lift_subarc (A.cut i j).continuous (A.cut_inj h)
    (isCompact_range (A.cut _ _).continuous).isClosed subset_rfl
    (fun x hx ↦ (bearing_in (show z ≠ x from fun e ↦ hz (e ▸ hx))).continuousWithinAt)

theorem change_eq {D : Set ℂ} {z : ℂ} {u : ℂ → ℝ} (hu : ContinuousOn u D)
    (he : ∀ x ∈ D, (u x : Turn) = bearing x z)
    {i j : ι} (hs : range (A.cut i j) ⊆ D) :
    change (A.cut i j) z = u (A.tip j) - u (A.tip i) := by
  have hc := hu.comp_continuous (A.cut i j).continuous (fun t ↦ hs (mem_range_self t))
  rw [change, increment_eq hc (fun t ↦ he _ (hs (mem_range_self t)))]
  simp

theorem change_sub {o i j : ι} (hi : o ≠ i) (hj : o ≠ j) (h : i ≠ j)
    {z : ℂ} (hz : z ∉ range (A.cut o i)) (hz' : z ∉ range (A.cut o j)) :
    change (A.cut o i) z - change (A.cut o j) z = change (A.cut j i) z := by
  let : Nonempty ι := ⟨o⟩
  obtain ⟨u, hu, he⟩ := (A.away_lift hj hz').union
    (isCompact_range (A.cut _ _).continuous).isClosed
    (isCompact_range (A.cut o i).continuous).isClosed
    (A.carrier_tree.preconnected (A.cut_le o j) (A.cut_le o i)
      (curve_path (A.cut o j).continuous) (curve_path (A.cut o i).continuous))
    (A.away_lift hi hz)
  rw [A.change_eq hu he (show range (A.cut o i) ⊆ _ from subset_union_right),
    A.change_eq hu he (show range (A.cut o j) ⊆ _ from subset_union_left),
    A.change_eq hu he (A.cut_triangle o h.symm), sub_sub_sub_cancel_right]

theorem value_offset {o i j : ι} (hi : o ≠ i) (hj : o ≠ j) (h : i ≠ j)
    {x y : ℂ} (hx : x ∈ A.core) (hy : y ∈ A.core) :
    A.value o i x - A.value o j x - A.value j i x =
      A.value o i y - A.value o j y - A.value j i y := by
  have hv : Along A.core (fun z ↦ A.value o i z - A.value o j z) := fun p hp hs ↦
    (A.value_along _ _ p hp hs).sub (A.value_along _ _ p hp hs)
  apply Along.const hv (A.value_along _ _) subset_rfl A.core_path _ hx hy
  intro z hz
  rw [AddCircle.coe_sub, A.value_coe hi hz, A.value_coe hj hz,
    A.value_coe h.symm hz, sub_sub_sub_cancel_right]

end Arms

end

/-! ## An arc tree has empty interior in the plane

A circle about an interior point would be an arc tree in its own right. Its
angular map contradicts the simultaneous path lifting theorem.
-/

section

open Set Function Topology unitInterval

/-- The complement of every uniquely arcwise connected planar set is dense. -/
theorem ArcTree.dense_compl {X : Set ℂ} (h : ArcTree X) : Dense Xᶜ := by
  by_contra hn
  obtain ⟨p, hp⟩ := not_forall.mp hn
  have hh : X ∈ 𝓝 p := by
    exact Filter.mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds hp)
      (fun _ he ↦ Classical.byContradiction (fun h' ↦ he (subset_closure h')))
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hh
  let a (t : I) := orbit p (r / 2) (turnAt t)
  have ha : Continuous a := (orbit_continuous _ _).comp turnAt_continuous
  have hr' := _root_.half_pos hr
  have hs' : range a ⊆ X := by
    rintro _ ⟨t, rfl⟩
    apply hs
    exact (Metric.sphere_subset_ball (half_lt_self hr)) (orbit_mem p hr' _)
  have hb : ContinuousOn (bearing p) (range a) := by
    rintro _ ⟨t, rfl⟩
    have hn : a t ≠ p := by
      have hd : dist (a t) p = r / 2 := orbit_mem p hr' _
      exact ne_of_apply_ne (fun x ↦ dist x p) (by simpa [hd] using hr'.ne')
    exact (bearing_at hn).continuousWithinAt
  obtain ⟨v, hv, he⟩ := (h.sub hs' (curve_path ha)).lift hb
  have e (t : I) : (v (a t) : Turn) = (t.val : Turn) :=
    (he _ (mem_range_self t)).trans (bearing_orbit _ hr' _)
  have hf := turn_sub_const isPreconnected_univ (hv.comp ha subset_rfl).continuousOn
    continuous_subtypeVal.continuousOn (fun t _ ↦ e t) (mem_univ 1) (mem_univ 0)
  have ha' : a 1 = a 0 := by simp [a, turnAt, turn_one]
  simp [ha'] at hf

end

/-! ## Bank labels for a family of cuts

Single out one exterior tip as an anchor. All the increments measured from that
tip admit simultaneous limits from the complement. Their differences are the
corresponding limits for the pair cuts.
-/

section

open Set Function Filter Topology unitInterval

namespace Arms

variable {ι : Type} (A : Arms (Option ι))

/-- The anchor's attachment to the base. -/
def root := A.a none 0

theorem anchor_ne {i : ι} : none ≠ some i := nofun

/-- The planar trace of a cut from the anchor. -/
def trace (i : ι) := range (A.cut none (some i))

/-- The cut between two other tips, oriented from the second to the first. -/
def bridge (i j : ι) := range (A.cut (some j) (some i))

/-- Argument increments, observed off the cuts. -/
def raw (z : ℂ) (i : ι) := change (A.cut none (some i)) z

/-- Canonical real lifts on the base and truncated arms. -/
def canonical (z : ℂ) (i : ι) := A.value none (some i) z

/-- The constant integer relating the three choices of real lift. -/
def offset (i j : ι) :=
  A.canonical A.root i - A.canonical A.root j - A.value (some j) (some i) A.root

theorem offset_eq {x : ℂ} (hx : x ∈ A.core) {i j : ι} (h : i ≠ j) :
    A.offset i j =
      A.canonical x i - A.canonical x j - A.value (some j) (some i) x :=
  A.value_offset anchor_ne anchor_ne (Option.some_injective _ |>.ne h)
    (A.base_core (A.start none)) hx

/-- Approach a point from the complement of the entire augmented tree. -/
def Observes (x : ℂ) (U : Ultrafilter ℂ) :=
  A.carrierᶜ ∈ U ∧ ↑U ≤ 𝓝 x

/-- Simultaneous bank choices at x, expressed as differences from the canonical lifts. -/
def Arrives (x : ℂ) (b : ι → ℝ) :=
  ∃ U : Ultrafilter ℂ, A.Observes x U ∧
    ∀ i, Tendsto (fun z ↦ A.raw z i) U (𝓝 (A.canonical x i + b i))

variable {A} {x : ℂ} {U : Ultrafilter ℂ} {b : ι → ℝ} {i j : ι}

theorem Observes.off (h : A.Observes x U) (i j : Option ι) :
    ∀ᶠ z in U, z ∉ range (A.cut i j) :=
  Filter.mem_of_superset h.1 fun _ hz h' ↦ hz (A.cut_le _ _ h')

theorem Observes.choose (h : A.Observes x U) (hx : x ∈ A.core) :
    ∃ b : ι → ℝ, ∀ i, Tendsto (fun z ↦ A.raw z i) U (𝓝 (A.canonical x i + b i)) := by
  have e (i : ι) := (A.banks (i := none) (j := some i) anchor_ne hx).select h.2
    (h.off none (some i))
  choose b _ hb using e
  exact ⟨b, hb⟩

theorem arrival_exists (hx : x ∈ A.core) : ∃ b, A.Arrives x b := by
  obtain ⟨U, hU⟩ := mem_closure_iff_ultrafilter.mp (A.carrier_tree.dense_compl x)
  obtain ⟨b, hb⟩ := Observes.choose (A := A) hU hx
  exact ⟨b, U, hU, hb⟩

theorem Arrives.bit (hb : A.Arrives x b) (hx : x ∈ A.core) (i : ι) : isBit (b i) := by
  obtain ⟨U, hU, he⟩ := hb
  obtain ⟨k, hk, ht⟩ := (A.banks (i := none) (j := some i) anchor_ne hx).select hU.2
    (hU.off none (some i))
  have : b i = k := add_left_cancel (tendsto_nhds_unique (he i) ht)
  exact this.symm ▸ hk

theorem Arrives.away (hb : A.Arrives x b) (h : x ∉ A.trace i) :
    A.canonical x i + b i = A.raw x i := by
  obtain ⟨U, hU, he⟩ := hb
  exact tendsto_nhds_unique (he i)
    ((change_continuousAt (A.cut none (some i)).continuous h).tendsto.mono_left hU.2)

theorem Observes.pair (hU : A.Observes x U) (hx : x ∈ A.core)
    (he : ∀ i, Tendsto (fun z ↦ A.raw z i) U (𝓝 (A.canonical x i + b i))) (h : i ≠ j) :
    Tendsto (change (A.cut (some j) (some i))) U
      (𝓝 (A.value (some j) (some i) x + (A.offset i j + (b i - b j)))) := by
  rw [A.offset_eq hx h, show A.value (some j) (some i) x +
    (A.canonical x i - A.canonical x j - A.value (some j) (some i) x + (b i - b j)) =
    A.canonical x i + b i - (A.canonical x j + b j) by abel]
  refine ((he i).sub (he j)).congr' ?_
  filter_upwards [hU.off none (some i), hU.off none (some j)] with _ hi hj
  exact A.change_sub anchor_ne anchor_ne ((Option.some_injective _).ne h) hi hj

theorem Arrives.pair_bit (hb : A.Arrives x b) (hx : x ∈ A.core) (h : i ≠ j) :
    isBit (A.offset i j + (b i - b j)) := by
  obtain ⟨U, hU, he⟩ := hb
  obtain ⟨k, hk, ht⟩ := (A.banks ((Option.some_injective _).ne h.symm) hx).select
    hU.2 (hU.off _ _)
  exact (show A.offset i j + (b i - b j) = k from
    add_left_cancel (tendsto_nhds_unique (hU.pair hx he h) ht)).symm ▸ hk

theorem Arrives.pair_away (hb : A.Arrives x b) (hx : x ∈ A.core) (h : i ≠ j)
    (hz : x ∉ A.bridge i j) :
    A.value (some j) (some i) x + (A.offset i j + (b i - b j)) =
      change (A.cut (some j) (some i)) x := by
  obtain ⟨U, hU, he⟩ := hb
  exact tendsto_nhds_unique (hU.pair hx he h)
    ((change_continuousAt (A.cut _ _).continuous hz).tendsto.mono_left hU.2)

theorem arrival_single (hx : x ∈ A.core) (hi : x ∈ A.trace i) {k : ℝ} (hk : isBit k) :
    ∃ b, A.Arrives x b ∧ b i = k := by
  obtain ⟨U, hu, ht, he⟩ := (A.banks (i := none) (j := some i) anchor_ne hx).observe
    (A.cut _ _).continuous hi A.carrier_tree.dense_compl hk
  obtain ⟨b, hb⟩ := Observes.choose (A := A) ⟨hu, ht⟩ hx
  exact ⟨b, ⟨U, ⟨hu, ht⟩, hb⟩, add_left_cancel (tendsto_nhds_unique (hb i) he)⟩

theorem arrival_pair (hx : x ∈ A.core) (h : i ≠ j) (hi : x ∈ A.bridge i j)
    {k : ℝ} (hk : isBit k) :
    ∃ b, A.Arrives x b ∧ A.offset i j + (b i - b j) = k := by
  obtain ⟨U, hu, ht, he⟩ := (A.banks ((Option.some_injective _).ne h.symm) hx).observe
    (A.cut _ _).continuous hi A.carrier_tree.dense_compl hk
  have hU : A.Observes x U := ⟨hu, ht⟩
  obtain ⟨b, hb⟩ := hU.choose hx
  exact ⟨b, ⟨U, hU, hb⟩, add_left_cancel (tendsto_nhds_unique (hU.pair hx hb h) he)⟩

end Arms

end

/-! ## Ordered bank labels

A normalized difference is a bit for every pair of cuts. This prevents two labels
from being ordered in opposite directions at two different coordinates.
-/

section

open Set Function Filter Topology unitInterval

theorem isBit.bounds {x : ℝ} (hx : isBit x) : 0 ≤ x ∧ x ≤ 1 := by
  rcases hx with rfl | rfl <;> simp

theorem isBit.lt {x y : ℝ} (hx : isBit x) (hy : isBit y) (h : x < y) :
    x = 0 ∧ y = 1 := by
  exact ⟨hx.resolve_right (h.trans_le hy.bounds.2).ne,
    hy.resolve_left (hx.bounds.1.trans_lt h).ne'⟩

theorem closed_bit : IsClosed {x | isBit x} :=
  (show IsClosed ({0, 1} : Set ℝ) from (Set.finite_singleton _ |>.insert _).isClosed)

namespace Arms

variable {ι : Type} (A : Arms (Option ι))

/-- A global choice of banks respecting all pairwise comparisons. -/
structure Label (b : ι → ℝ) : Prop where
  /-- Individual coordinates are bits. -/
  bit : ∀ i, isBit (b i)
  /-- Pairwise comparisons are bits after normalization. -/
  pair : ∀ {i j}, i ≠ j → isBit (A.offset i j + (b i - b j))

/-- The compact space of allowed labels. -/
def labels := {b | A.Label b}

theorem compact_labels : IsCompact A.labels := by
  have hc : IsCompact (Set.pi univ (fun _ : ι ↦ ({0, 1} : Set ℝ))) :=
    isCompact_univ_pi fun _ ↦ (Set.finite_singleton (1 : ℝ) |>.insert 0).isCompact
  have he : A.labels = (⋂ i : ι, {b : ι → ℝ | isBit (b i)}) ∩
      ⋂ i : ι, ⋂ j : ι, ⋂ (_ : i ≠ j), {b | isBit (A.offset i j + (b i - b j))} := by
    ext b
    simp only [mem_inter_iff, mem_iInter, mem_ofPred_eq]
    exact ⟨fun h ↦ ⟨h.bit, fun _ _ e ↦ h.pair e⟩, fun h ↦ ⟨h.1, fun e ↦ h.2 _ _ e⟩⟩
  refine hc.of_isClosed_subset ?_ (fun b hb i _ ↦ (show A.Label b from hb).bit i)
  rw [he]
  exact (isClosed_iInter fun i ↦ closed_bit.preimage (continuous_apply i)).inter
    (isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
      closed_bit.preimage (continuous_const.add
        ((continuous_apply i).sub (continuous_apply j))))

variable {A} {a b c d : ι → ℝ} {x : ℂ}

theorem Arrives.label (h : A.Arrives x b) (hx : x ∈ A.core) : A.Label b :=
  ⟨h.bit hx, fun e ↦ h.pair_bit hx e⟩

theorem Label.le_of_lt (ha : A.Label a) (hb : A.Label b) {i : ι} (h : a i < b i) : a ≤ b := by
  intro j
  by_contra! h'
  have he : i ≠ j := by rintro rfl; exact h.asymm h'
  obtain ⟨hai, hbi⟩ := (ha.bit i).lt (hb.bit i) h
  obtain ⟨hbj, haj⟩ := (hb.bit j).lt (ha.bit j) h'
  linarith [(ha.pair he).bounds, (hb.pair he).bounds]

theorem Label.chain (ha : A.Label a) (hb : A.Label b) : a ≤ b ∨ b ≤ a := by
  by_cases h : a ≤ b
  · exact .inl h
  obtain ⟨i, hi⟩ := not_forall.mp h
  exact .inr (hb.le_of_lt ha (lt_of_not_ge hi))

private theorem Label.difference_aux (ha : A.Label a) (hb : A.Label b)
    (hc : A.Label c) (hd : A.Label d)
    {j : ι} (h : b j < a j) (he : a j - b j = c j - d j)
    {i : ι} (hi : a i - b i = c i - d i) :
    a i = c i ∧ b i = d i := by
  obtain ⟨hbj, haj⟩ := (hb.bit j).lt (ha.bit j) h
  obtain ⟨hdj, hcj⟩ := (hd.bit j).lt (hc.bit j) (by linarith)
  have hbc := hb.le_of_lt hc (i := j) (by linarith)
  have hda := hd.le_of_lt ha (i := j) (by linarith)
  have eq : a i = c i := by
    rcases lt_trichotomy (a i) (c i) with h' | h' | h'
    · obtain ⟨hai, hci⟩ := (ha.bit i).lt (hc.bit i) h'
      linarith [hda i, (hb.bit i).bounds.1]
    · exact h'
    obtain ⟨hci, hai⟩ := (hc.bit i).lt (ha.bit i) h'
    linarith [hbc i, (hd.bit i).bounds.1]
  exact ⟨eq, by linarith⟩

/-- A nonzero difference of two labels determines both of them, also on finite
coordinate restrictions. -/
theorem Label.difference (ha : A.Label a) (hb : A.Label b)
    (hc : A.Label c) (hd : A.Label d)
    {j : ι} (h : a j ≠ b j) (he : a j - b j = c j - d j)
    {i : ι} (hi : a i - b i = c i - d i) :
    a i = c i ∧ b i = d i := by
  rcases lt_or_gt_of_ne h with h | h
  · exact (hb.difference_aux ha hd hc h (by linarith) (i := i) (by linarith)).symm
  exact ha.difference_aux hb hc hd h he hi

/-- A realized coordinate that increases forces the same order everywhere. -/
theorem Label.forced {i j : ι} (ha : A.Label a) (hb : A.Label b) (h : a i = 1)
    (h' : a j = 0) : b j ≤ b i := by
  by_contra! he
  obtain ⟨hbi, hbj⟩ := (hb.bit i).lt (hb.bit j) he
  exact (show ¬ b ≤ a from fun e ↦ by linarith [e j])
    (hb.le_of_lt ha (i := i) (by linarith))

end Arms

end

end TopologyByExample.PlaneFixed
