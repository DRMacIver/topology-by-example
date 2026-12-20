/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Data.Finsupp.Encodable

/-!
# A rigid locally Euclidean line

At each rational coordinate the number of branches codes that coordinate
and the entire history strictly before it. A homeomorphism must preserve
the size of each family of mutually nonseparable points. Comparing paths
at slightly later rational coordinates therefore recovers every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.RigidBranchLine

private abbrev History := ℚ →₀ ℕ

private def code : ℚ × History → ℕ :=
  (Countable.exists_injective_nat (ℚ × History)).choose

private def past (h : History) (q : ℚ) := h.filter (· < q)

private def width (h : History) (q : ℚ) := code (q, past h q) + 2

private theorem width_eq {h k : History} {q : ℚ} (he : ∀ r < q, h r = k r) :
    width h q = width k q := by
  have hh : past h q = past k q := by
    ext r
    by_cases hr : r < q
    · simp [past, hr, he r hr]
    · simp [past, hr]
  rw [width, width, hh]

private structure Branch where
  log : History
  valid : ∀ q, log q < width log q

/-- A point remembers the branch choices up to and including its coordinate. -/
structure Space where
  private mk ::
  /-- The coordinate on the underlying line. -/
  time : ℝ
  private branch : Branch
  private later : ∀ q : ℚ, time < q → branch.log q = 0

private theorem equal {x y : Space} (ht : x.time = y.time)
    (he : ∀ q : ℚ, x.branch.log q = y.branch.log q) : x = y := by
  have hh : x.branch.log = y.branch.log := Finsupp.ext he
  obtain ⟨t, ⟨a, ha⟩, hu⟩ := x
  obtain ⟨s, ⟨b, hb⟩, hv⟩ := y
  change t = s at ht
  change a = b at hh
  subst s b
  rfl

private def path (b : Branch) (t : ℝ) : Space where
  time := t
  branch := ⟨b.log.filter (fun q ↦ (q : ℝ) ≤ t), by
    intro q
    by_cases hq : (q : ℝ) ≤ t
    · rw [Finsupp.filter_apply, ite_eq_left hq, width_eq (k := b.log)]
      · exact b.valid q
      exact fun r hr ↦ Finsupp.filter_apply_pos _ _ ((Rat.cast_lt.mpr hr).le.trans hq)
    · rw [Finsupp.filter_apply, ite_eq_right hq]
      exact Nat.zero_lt_succ _⟩
  later q hq := Finsupp.filter_apply_neg _ _ hq.not_ge

private theorem read_path {q : ℚ} {t : ℝ} (b : Branch) (hq : (q : ℝ) ≤ t) :
    (path b t).branch.log q = b.log q := Finsupp.filter_apply_pos _ _ hq

private theorem through (x : Space) : path x.branch x.time = x := by
  refine equal rfl ?_
  intro q
  rcases le_or_gt (q : ℝ) x.time with h|h
  · exact read_path _ h
  exact ((path x.branch x.time).later q h).trans (x.later q h).symm

instance : Nonempty Space :=
  ⟨path ⟨0, fun _ ↦ Nat.zero_lt_succ _⟩ 0⟩

@[no_expose] instance : TopologicalSpace Space where
  IsOpen U := ∀ b, IsOpen (path b ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ h k b := (h b).inter (k b)
  isOpen_sUnion S h b := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun s hs ↦ h s hs b

private theorem cont_path (b : Branch) : Continuous (path b) :=
  continuous_def.mpr fun _ h ↦ h b

private theorem cont_time : Continuous Space.time :=
  continuous_def.mpr fun _ h _ ↦ h

private theorem path_eq {a b : Branch} {t : ℝ} :
    path a t = path b t ↔ ∀ q : ℚ, (q : ℝ) ≤ t → a.log q = b.log q := by
  constructor
  · intro h q hq
    rw [← read_path a hq, ← read_path b hq, h]
  intro h
  refine equal rfl ?_
  intro q
  rcases le_or_gt (q : ℝ) t with hq|hq
  · rw [read_path _ hq, read_path _ hq, h q hq]
  exact ((path a t).later q hq).trans ((path b t).later q hq).symm

private theorem path_open (b : Branch) : IsOpen (range (path b)) := by
  intro a
  let D := {q : ℚ | b.log q ≠ a.log q}
  have hd : D.Finite := (b.log.support.finite_toSet.union a.log.support.finite_toSet).subset
    (fun q hq ↦ by
      by_contra he
      simp only [mem_union, Finset.mem_coe, Finsupp.mem_support_iff, not_or, not_not] at he
      exact hq (he.1.trans he.2.symm))
  have he : path a ⁻¹' range (path b) = ⋂ q ∈ D, Iio (q : ℝ) := by
    ext t
    simp only [mem_preimage, mem_range, mem_iInter, mem_Iio]
    constructor
    · rintro ⟨s, hs⟩ q hq
      have ht : s = t := congrArg Space.time hs
      subst s
      exact lt_of_not_ge fun hn ↦ hq (path_eq.mp hs q hn)
    exact fun h ↦ ⟨t, path_eq.mpr fun q hq ↦ Classical.byContradiction fun hn ↦ (h q hn).not_ge hq⟩
  rw [he]
  exact hd.isOpen_biInter fun _ _ ↦ isOpen_Iio

/-- Each complete history gives an open copy of the line. -/
theorem locally_line : LocalModels.Charts Space ℝ := by
  constructor
  intro x
  let e : OpenPartialHomeomorph Space ℝ :=
    { toFun := Space.time
      invFun := path x.branch
      source := range (path x.branch)
      target := univ
      map_source' := fun _ _ ↦ mem_univ _
      map_target' := fun _ _ ↦ mem_range_self _
      left_inv' := by rintro _ ⟨t, rfl⟩; rfl
      right_inv' := fun _ _ ↦ rfl
      open_source := path_open _
      open_target := isOpen_univ
      continuousOn_toFun := cont_time.continuousOn
      continuousOn_invFun := (cont_path _).continuousOn }
  exact ⟨e, x.time, through x⟩

private def Near (x y : Space) : Prop :=
  ∀ U V : Set Space, IsOpen U → IsOpen V → x ∈ U → y ∈ V → (U ∩ V).Nonempty

private theorem Near.map {x y : Space} (h : Near x y) (e : Space ≃ₜ Space) :
    Near (e x) (e y) := by
  intro U V hu hv hx hy
  obtain ⟨z, hz⟩ := h _ _ (hu.preimage e.continuous) (hv.preimage e.continuous) hx hy
  exact ⟨e z, hz⟩

private theorem Near.coord {x y : Space} (h : Near x y) : x.time = y.time := by
  by_contra he
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation he
  obtain ⟨z, hzu, hzv⟩ := h _ _ (hu.preimage cont_time) (hv.preimage cont_time) hx hy
  exact disjoint_left.mp hd hzu hzv

private theorem Near.earlier {x y : Space} (h : Near x y) {q : ℚ} (hq : (q : ℝ) < x.time) :
    x.branch.log q = y.branch.log q := by
  have hu := (path_open x.branch).inter ((isOpen_Ioi (a := (q : ℝ))).preimage cont_time)
  obtain ⟨z, ⟨⟨s, hs⟩, hz⟩, ⟨t, ht⟩⟩ :=
    h _ _ hu (path_open y.branch) ⟨⟨_, through x⟩, hq⟩ ⟨_, through y⟩
  have he : s = t := congrArg Space.time (hs.trans ht.symm)
  subst t z
  exact path_eq.mp ht.symm q (le_of_lt hz)

private theorem near_of_agree {x y : Space} (ht : x.time = y.time)
    (he : ∀ q : ℚ, (q : ℝ) < x.time → x.branch.log q = y.branch.log q) : Near x y := by
  intro U V hu hv hx hy
  have ha : path x.branch ⁻¹' U ∈ 𝓝[<] x.time :=
    nhdsWithin_le_nhds ((hu.preimage (cont_path _)).mem_nhds (by simpa [through] using hx))
  have hb : path y.branch ⁻¹' V ∈ 𝓝[<] x.time := by
    rw [ht]
    exact nhdsWithin_le_nhds ((hv.preimage (cont_path _)).mem_nhds (by simpa [through] using hy))
  obtain ⟨s, ⟨hs, hs'⟩, hlt⟩ :=
    Filter.nonempty_of_mem (inter_mem (inter_mem ha hb) self_mem_nhdsWithin)
  have hp : path x.branch s = path y.branch s :=
    path_eq.mpr fun q hq ↦ he q (lt_of_le_of_lt hq hlt)
  exact ⟨_, hs, hp.symm ▸ (show path y.branch s ∈ V from hs')⟩

private def size (x : Space) := Nat.card {y : Space // Near x y}

private theorem preserves_size (e : Space ≃ₜ Space) (x : Space) : size x = size (e x) := by
  apply Nat.card_congr
  refine e.toEquiv.subtypeEquiv fun y ↦ ⟨fun h ↦ h.map e, fun h ↦ ?_⟩
  change Near (e x) (e y) at h
  simpa using h.map e.symm

private theorem size_irrational (x : Space) (hx : ∀ q : ℚ, x.time ≠ q) : size x ≤ 1 := by
  have uniq (y : {y : Space // Near x y}) : x = y.val := by
    refine equal y.property.coord fun q ↦ ?_
    rcases lt_or_gt_of_ne (hx q) with hq|hq
    · exact (x.later q hq).trans (y.val.later q (y.property.coord ▸ hq)).symm
    exact y.property.earlier hq
  have : Subsingleton {y : Space // Near x y} :=
    ⟨fun y z ↦ Subtype.ext ((uniq y).symm.trans (uniq z))⟩
  have : Nonempty {y : Space // Near x y} := ⟨x, near_of_agree rfl fun _ _ ↦ rfl⟩
  exact Nat.card_unique.le

private theorem size_rational (x : Space) (q : ℚ) (hx : x.time = q) :
    size x = width x.branch.log q := by
  let D := {y : Space // Near x y}
  have he (y : D) (r : ℚ) (hr : r < q) : x.branch.log r = y.val.branch.log r :=
    y.property.earlier (hx.symm ▸ Rat.cast_lt.mpr hr)
  let f (y : D) : Fin (width x.branch.log q) :=
    ⟨y.val.branch.log q, by rw [width_eq (he y)]; exact y.val.branch.valid q⟩
  have hi : Function.Injective f := by
    intro y z h
    apply Subtype.ext
    refine equal (y.property.coord.symm.trans z.property.coord) fun r ↦ ?_
    rcases lt_trichotomy r q with hr|rfl|hr
    · exact (he y r hr).symm.trans (he z r hr)
    · exact congrArg Fin.val h
    have ht : x.time < r := hx ▸ Rat.cast_lt.mpr hr
    exact (y.val.later r (y.property.coord ▸ ht)).trans (z.val.later r (z.property.coord ▸ ht)).symm
  have hs : Function.Surjective f := by
    intro i
    let m := x.branch.log.update q i.val
    have hm (r : ℚ) (hr : r < q) : m r = x.branch.log r := by
      simp [m, Finsupp.update_apply, hr.ne]
    have hu (r : ℚ) (hr : q < r) : m r = 0 := by
      simp [m, Finsupp.update_apply, hr.ne', x.later r (hx ▸ Rat.cast_lt.mpr hr)]
    have valid (r : ℚ) : m r < width m r := by
      rcases lt_trichotomy r q with hr|rfl|hr
      · rw [hm r hr, width_eq (k := x.branch.log) (fun s h ↦ hm s (h.trans hr))]
        exact x.branch.valid _
      · rw [width_eq hm]
        simp [m]
      rw [hu r hr]
      exact Nat.zero_lt_succ _
    let y : Space := ⟨x.time, ⟨m, valid⟩, fun r hr ↦ hu r (Rat.cast_lt.mp (hx ▸ hr))⟩
    have hn : Near x y := near_of_agree rfl fun r hr ↦ (hm r (Rat.cast_lt.mp (hx ▸ hr))).symm
    refine ⟨⟨y, hn⟩, Fin.ext ?_⟩
    change m q = i.val
    simp [m]
  exact (Nat.card_congr (Equiv.ofBijective f ⟨hi, hs⟩)).trans (Nat.card_fin _)

private theorem rational (e : Space ≃ₜ Space) (x : Space) (q : ℚ) (hx : x.time = q) :
    (e x).time = q ∧ ∀ r < q, x.branch.log r = (e x).branch.log r := by
  obtain ⟨s, hs⟩ : ∃ s : ℚ, (e x).time = s := by
    by_contra! hn
    have h := size_irrational _ hn
    rw [← preserves_size e, size_rational x q hx, width] at h
    omega
  have hw := preserves_size e x
  rw [size_rational x q hx, size_rational (e x) s hs, width, width] at hw
  have hc : Function.Injective code := (Countable.exists_injective_nat (ℚ × History)).choose_spec
  obtain ⟨rfl, he⟩ := Prod.mk.inj (hc (Nat.add_right_cancel hw))
  refine ⟨hs, fun r hr ↦ ?_⟩
  simpa [past, hr] using DFunLike.congr_fun he r

private theorem time_fixed (e : Space ≃ₜ Space) (x : Space) : (e x).time = x.time := by
  have he : Space.time ∘ e ∘ path x.branch = id := by
    apply Rat.denseRange_cast.equalizer (cont_time.comp (e.continuous.comp (cont_path _)))
      continuous_id
    exact funext fun q ↦ (rational e (path x.branch q) q rfl).1
  simpa [through] using congrFun he x.time

/-- No choice at a branch can be moved, since it is recorded at later rationals. -/
theorem rigid : RigidSpace Space := by
  constructor
  intro e
  apply Homeomorph.ext
  intro x
  have ho := (path_open (e x).branch).preimage (e.continuous.comp (cont_path x.branch))
  have hm := ho.mem_nhds (x := x.time) (by
    change e (path x.branch x.time) ∈ range (path (e x).branch)
    rw [through]
    exact ⟨_, through _⟩)
  obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hm
  obtain ⟨q, hq, hqu⟩ := exists_rat_btwn hu
  obtain ⟨s, hs⟩ := hsub ⟨hl.trans hq, hqu⟩
  change path (e x).branch s = e (path x.branch q) at hs
  obtain ⟨ht, he⟩ := rational e (path x.branch q) q rfl
  have hsq : s = q := (congrArg Space.time hs).trans ht
  subst s
  change e x = x
  refine equal (time_fixed e x) fun r ↦ ?_
  rcases le_or_gt (r : ℝ) x.time with hr|hr
  · have hrq := hr.trans_lt hq
    have h := he r (Rat.cast_lt.mp hrq)
    rw [← hs, read_path _ hrq.le, read_path _ hrq.le] at h
    exact h.symm
  exact ((e x).later r ((time_fixed e x).symm ▸ hr)).trans (x.later r hr).symm

end TopologyByExample.RigidBranchLine
