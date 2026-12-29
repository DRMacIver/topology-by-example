/-
Copyright (c) 2026 Vadim. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vadim
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.Resolution
public import TopologyByExample.OpenProblems.Resolved.CosetSpace
public import Mathlib.Topology.Instances.AddCircle.Real
public import Mathlib.Analysis.SpecificLimits.Basic

/-! # A homogeneous compactum which is not a retract of a coset space

A variant of the circle resolution of van Mill and Ridderbos, using finite
cyclic groups of increasing orders in place of binary coordinates.
Reference: J. van Mill and G. J. Ridderbos, Notes on Retracts of Coset Spaces
(2005), Example 4.1, https://staff.fnwi.uva.nl/j.vanmill/papers/papers2005/powerhom.pdf.
The construction and its homogeneity are proved here, rather than assumed.

This file was written by ChatGPT (OpenAI's GPT-6.2 model) under Vadim's direction.
-/

open Set Filter Function Topology
open TopologyByExample.OpenProblems.Resolved

public noncomputable section
namespace TopologyByExample.OpenProblems.Resolved.HomogeneousCosetCounterexample

/-- The finite cyclic group at the n-th level. -/
abbrev A (n : ℕ) := ZMod (n + 2)
/-- The zero-dimensional compact base of the resolution. -/
abbrev B := (n : ℕ) → A n
/-- The circle used as the connected fibre. -/
abbrev K := UnitAddCircle

/-- Each finite cyclic coordinate has the discrete topology. -/
local instance (n : ℕ) : TopologicalSpace (A n) := ⊥
local instance (n : ℕ) : DiscreteTopology (A n) := ⟨rfl⟩

private def code (n : ℕ) : {a : A n // a ≠ 0} ≃ ZMod (n + 1) :=
  Fintype.equivOfCardEq (by simp [Fintype.card_subtype_compl])

private theorem exists_diff {x y : B} (h : x ≠ y) : ∃ n, x n ≠ y n := by
  by_contra! hn
  exact h (funext hn)

private def first {x y : B} (h : x ≠ y) : ℕ := Nat.find (exists_diff h)

private theorem first_ne {x y : B} (h : x ≠ y) : x (first h) ≠ y (first h) :=
  Nat.find_spec (exists_diff h)

private theorem before_first {x y : B} (h : x ≠ y) {i : ℕ} (hi : i < first h) : x i = y i :=
  not_not.mp (Nat.find_min (exists_diff h) hi)

private theorem first_eq {x y : B} (h : x ≠ y) {n : ℕ}
    (hn : x n ≠ y n) (hb : ∀ i < n, x i = y i) : first h = n := by
  apply le_antisymm (Nat.find_min' (exists_diff h) hn)
  by_contra! hh
  exact first_ne h (hb _ hh)

private def labAt (n : ℕ) (a b : A n) : K :=
  if h : b - a ≠ 0 then ZMod.toAddCircle (code n ⟨b - a, h⟩) else 0

open Classical in
private def label (x y : B) : K :=
  if h : x ≠ y then labAt (first h) (x (first h)) (y (first h)) else 0

private theorem label_eq {x y : B} (h : x ≠ y) :
    label x y = labAt (first h) (x (first h)) (y (first h)) := dite_eq_left h

private theorem eventually_agree (x : B) (n : ℕ) :
    ∀ᶠ y in 𝓝 x, ∀ i ≤ n, y i = x i := by
  induction n with
  | zero =>
    filter_upwards [(continuous_apply (0 : ℕ)).continuousAt.preimage_mem_nhds
      ((isOpen_discrete ({x 0} : Set (A 0))).mem_nhds (by simp))] with y hy i hi
    obtain rfl : i = 0 := Nat.eq_zero_of_le_zero hi
    exact hy
  | succ n ih =>
    have hn : ∀ᶠ y in 𝓝 x, y (n + 1) = x (n + 1) :=
      (continuous_apply (n + 1)).continuousAt.preimage_mem_nhds
        ((isOpen_discrete ({x (n + 1)} : Set (A (n + 1)))).mem_nhds (by simp))
    filter_upwards [ih, hn] with y hy hy' i hi
    rcases eq_or_lt_of_le hi with rfl | hlt
    · exact hy'
    · exact hy i (Nat.le_of_lt_succ hlt)

private theorem label_local {x y : B} (h : x ≠ y) :
    ∀ᶠ z in 𝓝 y, label x z = label x y := by
  filter_upwards [eventually_agree y (first h)] with z hz
  have hn : x (first h) ≠ z (first h) := by rw [hz _ le_rfl]; exact first_ne h
  have hne : x ≠ z := fun e ↦ hn (congrFun e _)
  have hfirst : first hne = first h :=
    first_eq hne hn fun i hi ↦ (before_first h hi).trans (hz i hi.le).symm
  rw [label_eq hne, label_eq h, hfirst, hz _ le_rfl]

private theorem label_continuousOn (x : B) : ContinuousOn (label x) {x}ᶜ := by
  intro y hy
  have h : x ≠ y := fun e ↦ hy e.symm
  have he : label x =ᶠ[𝓝 y] (fun _ ↦ label x y) := label_local h
  exact ((continuousAt_const (y := label x y)).congr he.symm).continuousWithinAt

private abbrev X := Resolution.Res (id : B → B) label
private abbrev proj : X → B := Resolution.proj
private abbrev coord (x : B) : X → K := Resolution.coord x
private abbrev fib (x : B) (z : K) : X := Resolution.fib id label x z

private instance : CompactSpace X := Resolution.compactSpace label_continuousOn
private instance : Nonempty X := ⟨fib 0 0⟩


private theorem proj_fib (b : B) (z : K) : proj (fib b z) = b := rfl

private theorem coord_fib (b : B) (z : K) : coord b (fib b z) = z :=
  Resolution.coord_fib b z

private theorem fiber_eta (w : X) : fib (proj w) (coord (proj w) w) = w :=
  (Resolution.eq_fib Function.injective_id rfl).symm

private theorem coord_off {b : B} {w : X} (h : b ≠ proj w) :
    coord b w = label b (proj w) :=
  Resolution.coord_eq h.symm

private theorem continuous_project : Continuous (proj : X → B) :=
  Resolution.continuous_proj

private theorem continuous_coordinate (b : B) : Continuous (coord b : X → K) :=
  Resolution.continuous_coord b

private theorem continuous_by_coords {f : X → X} (hp : Continuous (proj ∘ f))
    (hc : ∀ b, Continuous (coord b ∘ f)) : Continuous f := by
  have h : Continuous (fun w : X ↦ (proj (f w), fun b ↦ coord b (f w))) :=
    hp.prodMk (continuous_pi hc)
  exact h.subtype_mk (fun w ↦ (f w).property)

private theorem eventually_first {x y : B} (h : x ≠ y) :
    ∀ᶠ z in 𝓝 y, ∃ hz : x ≠ z, first hz = first h ∧ z (first h) = y (first h) := by
  filter_upwards [eventually_agree y (first h)] with z hz
  have hn : x (first h) ≠ z (first h) := by rw [hz _ le_rfl]; exact first_ne h
  have hne : x ≠ z := fun e ↦ hn (congrFun e _)
  exact ⟨hne, first_eq hne hn fun i hi ↦
    (before_first h hi).trans (hz i hi.le).symm, hz _ le_rfl⟩

private theorem label_translate (t x y : B) :
    label (x + t) (y + t) = label x y := by
  by_cases h : x = y
  · subst y; simp [label]
  · have h' : x+t ≠ y+t := fun hh ↦ h (add_right_cancel hh)
    have hn : first h' = first h :=
      first_eq h' (by exact fun hh ↦ first_ne h (add_right_cancel hh))
        (fun i hi ↦ by change x i + t i = y i + t i; rw [before_first h hi])
    rw [label_eq h', label_eq h, hn]
    simp [labAt, Pi.add_apply]

private def shift (t : B) (w : X) : X :=
  fib (proj w + t) (coord (proj w) w)

private theorem shift_coord (t b : B) (w : X) :
    coord (b + t) (shift t w) = coord b w := by
  by_cases h : b = proj w
  · subst b; exact coord_fib _ _
  · rw [coord_off (w := shift t w) (by exact fun hh ↦ h (add_right_cancel hh)),
      coord_off h]
    exact label_translate t b (proj w)

private theorem shift_continuous (t : B) : Continuous (shift t) := by
  apply continuous_by_coords
  · exact continuous_pi fun i ↦ (continuous_of_discreteTopology (f := fun a : A i ↦ a+t i)).comp
      ((continuous_apply i).comp continuous_project)
  · intro b
    have e : b = (b - t)+t := by abel
    rw [e]
    exact (continuous_coordinate (b - t)).congr (fun w ↦ (shift_coord t (b - t) w).symm)

private theorem shift_inverse (t : B) (w : X) : shift (-t) (shift t w) = w := by
  unfold shift
  rw [proj_fib, coord_fib]
  simp only [add_neg_cancel_right]
  exact fiber_eta w

private def shiftHomeo (t : B) : X ≃ₜ X :=
  ⟨⟨shift t, shift (-t), shift_inverse t,
    fun w ↦ by simpa only [neg_neg] using shift_inverse (-t) w⟩,
    shift_continuous t, shift_continuous (-t)⟩

private def approx (g : K) (n : ℕ) : ZMod (n + 1) :=
  (⌊(AddCircle.equivIco (1 : ℝ) 0 g : ℝ) * (n + 1)⌋₊ : ℕ)

private theorem approx_tendsto (g : K) :
    Tendsto (fun n ↦ ZMod.toAddCircle (approx g n)) atTop (𝓝 g) := by
  let a : ℝ := AddCircle.equivIco (1 : ℝ) 0 g
  have ha : 0 ≤ a := (AddCircle.equivIco (1 : ℝ) 0 g).property.1
  have ht : Tendsto (fun n : ℕ ↦ (n : ℝ) + 1) atTop atTop :=
    tendsto_atTop_add_const_right atTop 1 tendsto_natCast_atTop_atTop
  have h := (tendsto_nat_floor_mul_div_atTop ha).comp ht
  have hcoe : (a : K) = g := AddCircle.coe_equivIco (p := 1) (a := 0)
  rw [← hcoe]
  exact (AddCircle.continuous_mk' (1 : ℝ)).continuousAt.tendsto.comp h |>.congr
    (fun n ↦ by simp [approx, a, ZMod.toAddCircle_natCast])

private def rot (n : ℕ) (k : ZMod (n + 1)) (a : A n) : A n :=
  if h : a ≠ 0 then ((code n).symm (code n ⟨a, h⟩ + k)).val else 0

private theorem rot_ne (n : ℕ) (k : ZMod (n + 1)) {a : A n} (ha : a ≠ 0) :
    rot n k a ≠ 0 := by
  rw [rot, dite_eq_left ha]
  exact ((code n).symm _).property

private theorem rot_zero (n : ℕ) (k : ZMod (n + 1)) : rot n k 0 = 0 := by simp [rot]

private theorem rot_inverse (n : ℕ) (k : ZMod (n + 1)) (a : A n) :
    rot n (-k) (rot n k a) = a := by
  by_cases ha : a ≠ 0
  · rw [rot, dite_eq_left (rot_ne n k ha)]
    simp only [rot, dite_eq_left ha]
    simp
  · simp [not_ne_iff.mp ha, rot_zero]

private theorem rot_label (n : ℕ) (k : ZMod (n + 1)) {a : A n} (ha : a ≠ 0) :
    labAt n 0 (rot n k a) = labAt n 0 a + ZMod.toAddCircle k := by
  simp only [labAt, sub_zero, dite_eq_left ha, dite_eq_left (rot_ne n k ha)]
  simp [rot, ha, map_add]

open Classical in
private def baseRot (k : (n : ℕ) → ZMod (n + 1)) (b : B) : B :=
  if h : 0 ≠ b then Function.update b (first h) (rot (first h) (k (first h)) (b (first h)))
  else 0

private theorem baseRot_eq_at (k : (n : ℕ) → ZMod (n + 1)) {b : B} (h : 0 ≠ b)
    {n : ℕ} (hn : first h = n) :
    baseRot k b = Function.update b n (rot n (k n) (b n)) := by
  subst n
  exact dite_eq_left h

private theorem baseRot_zero (k : (n : ℕ) → ZMod (n + 1)) : baseRot k 0 = 0 := by
  simp [baseRot]

private theorem baseRot_ne (k : (n : ℕ) → ZMod (n + 1)) {b : B} (h : 0 ≠ b) :
    0 ≠ baseRot k b := by
  intro he
  have hh := first_ne h
  have hr := rot_ne (first h) (k (first h)) hh.symm
  apply hr
  have e := congrFun he (first h)
  simpa [baseRot, dite_eq_left h] using e.symm

private theorem baseRot_first (k : (n : ℕ) → ZMod (n + 1)) {b : B} (h : 0 ≠ b) :
    first (baseRot_ne k h) = first h := by
  apply first_eq
  · simp only [baseRot, dite_eq_left h, Function.update_self]
    exact (rot_ne _ _ (first_ne h).symm).symm
  · intro i hi
    rw [baseRot, dite_eq_left h, Function.update_of_ne hi.ne]
    exact before_first h hi

private theorem baseRot_inverse (k : (n : ℕ) → ZMod (n + 1)) (b : B) :
    baseRot (-k) (baseRot k b) = b := by
  by_cases h : 0 ≠ b
  · rw [baseRot, dite_eq_left (baseRot_ne k h), baseRot_first k h]
    funext i
    by_cases hi : i = first h
    · subst i; simp [baseRot, dite_eq_left h, rot_inverse]
    · simp [Function.update_of_ne hi, baseRot, dite_eq_left h]
  · rw [← not_ne_iff.mp h, baseRot_zero, baseRot_zero]

private theorem baseRot_continuous (k : (n : ℕ) → ZMod (n + 1)) : Continuous (baseRot k) := by
  rw [continuous_iff_continuousAt]
  intro b
  apply continuousAt_pi.2
  intro i
  by_cases h : 0 ≠ b
  · apply (continuousAt_const (y := baseRot k b i)).congr
    filter_upwards [eventually_first h, eventually_agree b i] with z hz hzi
    obtain ⟨hz, hf, he⟩ := hz
    rw [baseRot_eq_at k hz hf, baseRot_eq_at k h rfl]
    by_cases hi : i = first h
    · subst i; simp [he]
    · simp [Function.update_of_ne hi, hzi i le_rfl]
  · obtain rfl : b = 0 := (not_ne_iff.mp h).symm
    apply (continuousAt_const (y := baseRot k 0 i)).congr
    filter_upwards [eventually_agree (0 : B) i] with z hz
    by_cases h : 0 ≠ z
    · have hi : i < first h := by
        by_contra! hh
        exact first_ne h (hz _ hh).symm
      rw [baseRot_zero, baseRot, dite_eq_left h, Function.update_of_ne hi.ne]
      exact (hz i le_rfl).symm
    · rw [← not_ne_iff.mp h]


private theorem baseRot_injective (k : (n : ℕ) → ZMod (n + 1)) :
    Injective (baseRot k) :=
  (show LeftInverse (baseRot (-k)) (baseRot k) from baseRot_inverse k).injective

private theorem label_baseRot_zero (k : (n : ℕ) → ZMod (n + 1)) {b : B} (h : 0 ≠ b) :
    label 0 (baseRot k b) = label 0 b + ZMod.toAddCircle (k (first h)) := by
  rw [label_eq (baseRot_ne k h), label_eq h, baseRot_first k h]
  simp only [baseRot, dite_eq_left h, Function.update_self]
  exact rot_label _ _ (first_ne h).symm

private theorem label_baseRot_local (k : (n : ℕ) → ZMod (n + 1)) {b : B}
    (h : 0 ≠ b) : ∀ᶠ c in 𝓝 b, label (baseRot k b) (baseRot k c) = label b c := by
  filter_upwards [eventually_first h] with c hc
  obtain ⟨hc, hn, he⟩ := hc
  by_cases hbc : b = c
  · subst c; simp [label]
  · have hbc' : baseRot k b ≠ baseRot k c := fun hh ↦ hbc (baseRot_injective k hh)
    have hlt : first h ≠ first hbc := fun hh ↦ first_ne hbc (hh ▸ he.symm)
    have hfirst : first hbc' = first hbc := by
      apply first_eq
      · simpa only [baseRot_eq_at k h rfl, baseRot_eq_at k hc hn, Function.update_of_ne hlt.symm]
          using first_ne hbc
      · intro i hi
        rw [baseRot_eq_at k h rfl, baseRot_eq_at k hc hn]
        by_cases hj : i = first h
        · subst i; simp [he]
        · simp only [Function.update_of_ne hj]
          exact before_first hbc hi
    rw [label_eq hbc', label_eq hbc, hfirst]
    rw [baseRot_eq_at k h rfl, baseRot_eq_at k hc hn,
      Function.update_of_ne hlt.symm, Function.update_of_ne hlt.symm]

open Classical in
private def delta (g : K) (b : B) : K :=
  if h : 0 ≠ b then ZMod.toAddCircle (approx g (first h)) else g

private theorem delta_zero (g : K) : delta g 0 = g := by simp [delta]

private theorem delta_continuousAt (g : K) : ContinuousAt (delta g) 0 := by
  rw [ContinuousAt, delta_zero]
  intro U hU
  change ∀ᶠ b in 𝓝 (0 : B), delta g b ∈ U
  obtain ⟨N, hN⟩ := eventually_atTop.1 ((approx_tendsto g).eventually_mem hU)
  filter_upwards [eventually_agree (0 : B) N] with b hb
  by_cases h : 0 ≠ b
  · have hlt : N < first h := by
      by_contra! hf
      exact first_ne h (hb _ hf).symm
    simpa only [delta, dite_eq_left h] using hN _ hlt.le
  · rw [← not_ne_iff.mp h, delta_zero]
    exact mem_of_mem_nhds hU

open Classical in
private def rotate (g : K) (w : X) : X :=
  fib (baseRot (approx g) (proj w))
    (if proj w = 0 then coord (proj w) w + g else coord (proj w) w)

private theorem rotate_proj (g : K) (w : X) :
    proj (rotate g w) = baseRot (approx g) (proj w) := rfl

private theorem rotate_zero_coord (g : K) (w : X) :
    coord 0 (rotate g w) = coord 0 w + delta g (proj w) := by
  by_cases hw : proj w = 0
  · simp only [rotate, hw, ite_eq_left, baseRot_zero, coord_fib, delta_zero]
  · have h : 0 ≠ proj w := Ne.symm hw
    rw [coord_off (w := rotate g w) (by rw [rotate_proj]; exact baseRot_ne _ h),
      coord_off h, rotate_proj, label_baseRot_zero _ h]
    simp [delta, h]

private theorem rotate_local (g : K) {w : X} {b : B} (hb : b = proj w) (h : 0 ≠ b) :
    ∀ᶠ v in 𝓝 w, coord (baseRot (approx g) b) (rotate g v) = coord b v := by
  have hl := continuous_project.continuousAt (x := w)
  have hlocal := label_baseRot_local (approx g) h
  rw [hb] at hlocal
  filter_upwards [hl.eventually hlocal] with v hv
  by_cases hvb : b = proj v
  · have hv0 : proj v ≠ 0 := hvb ▸ h.symm
    simp [rotate, ← hvb, Ne.symm h]
  · rw [coord_off (w := rotate g v) (by
        rw [rotate_proj]; exact fun e ↦ hvb (baseRot_injective _ e)), coord_off hvb,
      rotate_proj]
    simpa only [hb] using hv

private theorem rotate_continuous (g : K) : Continuous (rotate g) := by
  apply continuous_by_coords
  · exact (baseRot_continuous _).comp continuous_project
  · intro c
    obtain ⟨b, rfl⟩ : ∃ b, baseRot (approx g) b = c :=
      ⟨baseRot (-approx g) c, by simpa only [neg_neg] using baseRot_inverse (-approx g) c⟩
    rw [continuous_iff_continuousAt]
    intro w
    by_cases hb : b = proj w
    · by_cases h : 0 ≠ b
      · have he : (fun v ↦ coord (baseRot (approx g) b) (rotate g v)) =ᶠ[𝓝 w] coord b :=
          rotate_local g hb h
        exact (continuous_coordinate b).continuousAt.congr he.symm
      · have hb0 := (not_ne_iff.mp h).symm
        rw [hb0, baseRot_zero]
        have hh0 : ContinuousAt (delta g) (proj w) := by
          rw [hb, hb0] at *
          exact delta_continuousAt g
        have hh : ContinuousAt (fun v : X ↦ delta g (proj v)) w :=
          hh0.comp continuous_project.continuousAt
        exact ((continuous_coordinate 0).continuousAt.add hh).congr
          (Eventually.of_forall fun v ↦ (rotate_zero_coord g v).symm)
    · have hne : baseRot (approx g) b ≠ baseRot (approx g) (proj w) :=
        fun e ↦ hb (baseRot_injective _ e)
      have hproj := (baseRot_continuous (approx g)).comp continuous_project
      have hlocal := hproj.continuousAt (x := w) |>.eventually (label_local hne)
      have hdiff : ∀ᶠ v in 𝓝 w, baseRot (approx g) b ≠ baseRot (approx g) (proj v) := by
        have he : ∀ᶠ z in 𝓝 (baseRot (approx g) (proj w)), z ≠ baseRot (approx g) b :=
          isOpen_compl_singleton.mem_nhds hne.symm
        exact hproj.continuousAt.eventually (he.mono fun _ hz ↦ Ne.symm hz)
      apply (continuousAt_const (y := label (baseRot (approx g) b)
        (baseRot (approx g) (proj w)))).congr
      filter_upwards [hlocal, hdiff] with v hv hd
      change _ = coord (baseRot (approx g) b) (rotate g v)
      rw [coord_off (w := rotate g v) hd, rotate_proj]
      exact hv.symm

private theorem rotate_bijective (g : K) : Bijective (rotate g) := by
  classical
  constructor
  · intro u v h
    have hp : proj u = proj v := baseRot_injective _ (congrArg proj h)
    have hc := congrArg (coord (baseRot (approx g) (proj u))) h
    rw [rotate, coord_fib, rotate, ← hp, coord_fib] at hc
    have hcv : coord (proj u) u = coord (proj v) v := by
      by_cases hz : proj u = 0
      · simp [hz] at hc
        simpa [← hp, hz] using hc
      · rw [← hp]
        simpa [hz] using hc
    calc
      u = fib (proj u) (coord (proj u) u) := (fiber_eta u).symm
      _ = fib (proj v) (coord (proj v) v) := by rw [hcv, hp]
      _ = v := fiber_eta v
  · intro v
    let b := baseRot (-approx g) (proj v)
    have hb : baseRot (approx g) b = proj v := by
      simpa only [b, neg_neg] using baseRot_inverse (-approx g) (proj v)
    let z := if b = 0 then coord (proj v) v - g else coord (proj v) v
    refine ⟨fib b z, ?_⟩
    unfold rotate
    rw [proj_fib, coord_fib, hb]
    have hz : (if b = 0 then z + g else z) = coord (proj v) v := by
      by_cases h : b = 0 <;> simp [z, h]
    rw [hz, fiber_eta]

private def rotateHomeo (g : K) : X ≃ₜ X :=
  (rotate_continuous g).homeoOfEquivCompactToT2 (f := Equiv.ofBijective _ (rotate_bijective g))

private theorem homogeneous : TopologyByExample.OpenProblems.IsHomogeneousSpace X := by
  intro u v
  let a := proj u
  let b := proj v
  let z := coord a u
  let t := coord b v
  refine ⟨((shiftHomeo (-a)).trans (rotateHomeo (t - z))).trans (shiftHomeo b), ?_⟩
  change shift b (rotate (t - z) (shift (-a) u)) = v
  unfold shift rotate
  simp only [proj_fib, coord_fib]
  have ha : proj u + -a = 0 := by simp [a]
  simp only [ha, baseRot_zero, zero_add]
  have hz : coord (proj u) u + (t - z) = t := by dsimp [z]; abel
  rw [hz]
  exact fiber_eta v


-- A sequence converging to one point of the zero fibre, while all of its fibres
-- miss an open set meeting the zero fibre.
private def spike (n : ℕ) : B :=
  Function.update 0 n ((code n).symm 0).val

private theorem spike_ne (n : ℕ) : 0 ≠ spike n := by
  intro h
  have he := congrFun h n
  exact ((code n).symm 0).property (by simpa [spike] using he.symm)

private theorem spike_first (n : ℕ) : first (spike_ne n) = n := by
  apply first_eq
  · simpa [spike] using ((code n).symm 0).property.symm
  · intro i hi
    simp [spike, Function.update_of_ne hi.ne]

private theorem spike_label (n : ℕ) : label 0 (spike n) = 0 := by
  rw [label_eq (spike_ne n), spike_first n]
  simp [labAt, spike, ((code n).symm 0).property]

private theorem spike_tendsto : Tendsto spike atTop (𝓝 (0 : B)) := by
  apply tendsto_pi_nhds.2
  intro i
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop i] with n hn
  simp [spike, Function.update_of_ne hn.ne]

private theorem spike_fib_tendsto : Tendsto (fun n ↦ fib (spike n) 0) atTop (𝓝 (fib 0 0)) := by
  have ht : Tendsto (fun n ↦ proj (fib (spike n) 0)) atTop (𝓝 (proj (fib 0 0))) :=
    spike_tendsto
  have hc : ∀ b : B, Tendsto (fun n ↦ coord b (fib (spike n) 0)) atTop
      (𝓝 (coord b (fib 0 0))) := by
    intro b
    by_cases hb : b = 0
    · subst b
      rw [coord_fib]
      apply tendsto_const_nhds.congr
      intro n
      exact (coord_off (spike_ne n)).trans (spike_label n) |>.symm
    · rw [coord_off (w := fib 0 0) hb]
      have hl := spike_tendsto.eventually (label_local hb)
      have hn : ∀ᶠ n in atTop, b ≠ spike n := by
        have he : ∀ᶠ c in 𝓝 (0 : B), c ≠ b := isOpen_compl_singleton.mem_nhds (Ne.symm hb)
        exact spike_tendsto.eventually (he.mono fun _ h ↦ Ne.symm h)
      apply tendsto_const_nhds.congr'
      filter_upwards [hl, hn] with n hln hnn
      rw [coord_off (w := fib (spike n) 0) hnn]
      exact hln.symm
  have hpair := ht.prodMk_nhds (tendsto_pi_nhds.2 hc)
  exact (IsInducing.tendsto_nhds_iff (g := (Subtype.val : X → B × (B → K)))
    (f := fun n ↦ fib (spike n) 0) (y := fib 0 0) ⟨rfl⟩).mpr hpair

private theorem saturation_not_open :
    ∃ U : Set X, IsOpen U ∧ ¬ IsOpen (proj ⁻¹' (proj '' U)) := by
  let U : Set X := {w | coord 0 w ≠ 0}
  refine ⟨U, isOpen_compl_singleton.preimage (continuous_coordinate 0), ?_⟩
  intro ho
  obtain ⟨z, hz⟩ := exists_ne (0 : K)
  have hmem : fib 0 0 ∈ proj ⁻¹' (proj '' U) :=
    ⟨fib 0 z, by simpa [U, coord_fib] using hz, rfl⟩
  have hev := spike_fib_tendsto.eventually_mem (ho.mem_nhds hmem)
  obtain ⟨n, hn⟩ := hev.exists
  obtain ⟨w, hw, he⟩ := hn
  have he' : proj w = spike n := he
  have hne : 0 ≠ proj w := he' ▸ spike_ne n
  exact hw ((coord_off hne).trans (he' ▸ spike_label n))

open TopologyByExample.OpenProblems QagtPartQ2

/-- The projection with connected fibres to a totally disconnected space is
open on saturated sets if the domain is a retract of a coset space. -/
private theorem saturation_open_of_retract {D Q C : Type}
    [TopologicalSpace D] [TopologicalSpace Q] [TopologicalSpace C]
    [TotallyDisconnectedSpace C] {p : D → C} (hp : Continuous p)
    (hf : ∀ c, IsPreconnected (p ⁻¹' {c})) {e : D → Q} {r : Q → D}
    (he : Continuous e) (hr : Continuous r) (hre : ∀ x, r (e x) = x)
    (hqcs : IsCompactCosetSpace Q) (U : Set D) (hU : IsOpen U) :
    IsOpen (p ⁻¹' (p '' U)) := by
  classical
  obtain ⟨_, _, G, instG, instTG, H, q, instTopG, _, _, hq, hqH⟩ := hqcs
  let lift : Q → G := fun a ↦ Classical.choose (hq.surjective a)
  have hlift (a : Q) : q (lift a) = a := Classical.choose_spec (hq.surjective a)
  let act : G → Q → Q := fun g a ↦ q (g * lift a)
  have hact (g b : G) : act g (q b) = q (g * b) := by
    apply (hqH _ _).2
    have heq := (hqH (lift (q b)) b).1 (hlift _)
    simpa [mul_inv_rev, mul_assoc, act] using heq
  have hact_one (a : Q) : act 1 a = a := by simp [act, hlift]
  have hcont (g : G) : Continuous (act g) := by
    apply hq.continuous_iff.2
    exact (hq.continuous.comp (continuous_const_mul g)).congr (fun b ↦ (hact g b).symm)
  have horbit (a : Q) : IsOpenMap (fun g ↦ act g a) :=
    (CompactCosets.isOpenMap hq hqH).comp (isOpenMap_mul_right (lift a))
  rw [isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨z, hz, hzx⟩ := hx
  let W : Set G := {g | r (act g (e z)) ∈ U}
  have hWo : IsOpen W := hU.preimage (hr.comp (hq.continuous.comp (continuous_mul_const _)))
  have hW1 : (1 : G) ∈ W := by
    change r (act 1 (e z)) ∈ U
    rwa [hact_one, hre]
  let V : Set D := e ⁻¹' ((fun g ↦ act g (e x)) '' W)
  have hVo : IsOpen V := ((horbit (e x)) W hWo).preimage he
  have hxV : x ∈ V := ⟨1, hW1, hact_one _⟩
  apply mem_of_superset (hVo.mem_nhds hxV)
  intro y hy
  obtain ⟨g, hg, hgy⟩ := hy
  have hconn := (hf (p x)).image (p ∘ r ∘ act g ∘ e)
    (hp.comp (hr.comp ((hcont g).comp he))).continuousOn
  have hsame : p (r (act g (e z))) = p (r (act g (e x))) :=
    hconn.subsingleton ⟨z, hzx, rfl⟩ ⟨x, rfl, rfl⟩
  change p y ∈ p '' U
  refine ⟨r (act g (e z)), hg, ?_⟩
  change act g (e x) = e y at hgy
  rw [hsame, hgy, hre]

/-- TBE-OP-1790: a homogeneous compactum need not be a retract of a compact
coset space (van Mill–Ridderbos, 2005, Example 4.1, variant). -/
theorem op1790_disproved : ¬ ArhangelskiiHomogeneousCompactRetractOfCosetSpace := by
  intro h
  obtain ⟨Q, instQ, e, r, hQ, he, hr, hre⟩ :=
    h X inferInstance inferInstance inferInstance homogeneous
  have hf (b : B) : IsPreconnected (proj ⁻¹' {b}) := by
    have heq : proj ⁻¹' {b} = range (fib b) := by
      ext w
      constructor
      · intro hw
        have hp : proj w = b := hw
        exact ⟨coord b w, by simpa [hp] using fiber_eta w⟩
      · rintro ⟨z, rfl⟩
        exact rfl
    rw [heq]
    exact isPreconnected_range (Resolution.continuous_fib b)
  obtain ⟨U, hU, hn⟩ := saturation_not_open
  exact hn (saturation_open_of_retract continuous_project hf he.continuous hr hre hQ U hU)

/-- TBE-OP-1361: a nonempty direct factor of a compact coset space is a
retract, so the same counterexample excludes the proposed product. -/
theorem op1361_disproved : ¬ ArhangelskiiHomogeneousCompactProductIsCosetSpace := by
  intro h
  apply op1790_disproved
  intro D instD hn hc ht hh
  obtain ⟨Y, instY, hy, _, _, hcoset⟩ := h D hn hc ht hh
  obtain ⟨y⟩ := hy
  exact ⟨D × Y, inferInstance, fun d ↦ (d, y), Prod.fst, hcoset,
    isEmbedding_prodMkLeft y, continuous_fst, fun _ ↦ rfl⟩

end TopologyByExample.OpenProblems.Resolved.HomogeneousCosetCounterexample
