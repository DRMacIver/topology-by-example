/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HiddenTree
public import TopologyByExample.Theorems.DispersionPoint

/-!
# A sequentially compact space with a countable dispersion set

Let `I` be an uncountable set. We consider the functions from `I` to the Cantor set that are
constant outside a countable set. The value `u` that is taken outside a countable set is the root
value. Some of its digits give a number in the unit interval, the *height* of the function. We take
the functions whose height is neither `0` nor `1`, and one further point for each of these two
heights. The topology is that of pointwise convergence at the points of the first kind, and at the
two further points only the height matters.

The resulting space is connected, but the points of the first kind form a totally separated space.
The remaining digits of the root value give the labels of a layered topology.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- If a map to a power of a second countable space takes all values on countable sets of
coordinates, then every clopen set is the preimage of a clopen set. -/
theorem DenseProduct.exists_isClopen {C K X : Type*} [TopologicalSpace K]
    [SecondCountableTopology K] [TopologicalSpace X] {F : X → C → K} (hF : IsInducing F)
    (hd : DenseRange F) (h : ∀ J : Set C, J.Countable → ∀ f, ∃ x, EqOn f (F x) J) {D : Set X}
    (hD : IsClopen D) : ∃ W, IsClopen W ∧ F ⁻¹' W = D := by
  obtain ⟨U, hU, hUD⟩ := hF.isOpen_iff.1 hD.isOpen
  obtain ⟨V, hV, hVD⟩ := hF.isOpen_iff.1 hD.compl.isOpen
  obtain ⟨J, hJ, hJU⟩ := exists_countable_control hU
  obtain ⟨J', hJ', hJV⟩ := exists_countable_control hV
  have h1 : F ⁻¹' closure U = D := by rw [← closure_preimage hF hd hU, hUD, hD.isClosed.closure_eq]
  have h2 : F ⁻¹' closure V = Dᶜ := by
    rw [← closure_preimage hF hd hV, hVD, hD.compl.isClosed.closure_eq]
  have hc : (closure V)ᶜ = closure U := by
    ext f
    obtain ⟨x, hx⟩ := h _ (hJ.union hJ') f
    have hU' : f ∈ closure U ↔ x ∈ D := by
      rw [← h1]
      exact ⟨hJU _ _ (hx.mono subset_union_left), hJU _ _ (hx.mono subset_union_left).symm⟩
    have hV' : f ∈ closure V ↔ x ∈ Dᶜ := by
      rw [← h2]
      exact ⟨hJV _ _ (hx.mono subset_union_right), hJV _ _ (hx.mono subset_union_right).symm⟩
    rw [mem_compl_iff, hU', hV', mem_compl_iff, not_not]
  exact ⟨closure U, ⟨isClosed_closure, hc ▸ isClosed_closure.isOpen_compl⟩, h1⟩

namespace HiddenCone

open HiddenTree

/-! ### Heights and labels of root values -/

/-- The number with the binary digits at the even places. -/
noncomputable def height (u : Cantor) : ℝ :=
  Real.ofDigits fun n ↦ if u (2 * n) then (1 : Fin 2) else 0

/-- The height is continuous. -/
theorem continuous_height : Continuous height := by
  refine Real.continuous_ofDigits.comp (continuous_pi fun n ↦ ?_)
  have h : Continuous fun b : Bool ↦ if b then (1 : Fin 2) else 0 := continuous_of_discreteTopology
  exact h.comp (continuous_apply (2 * n))

/-- The height is in the unit interval. -/
theorem height_mem (u : Cantor) : height u ∈ Icc (0 : ℝ) 1 :=
  ⟨Real.ofDigits_nonneg _, Real.ofDigits_le_one _⟩

/-- The digits that give the label. -/
def tail (u : Cantor) : Cantor := fun n ↦ u (2 * n + 3)

/-- The digits for the label depend continuously on the root value. -/
theorem continuous_tail : Continuous tail := continuous_pi fun n ↦ continuous_apply (2 * n + 3)

/-- All combinations of a height, one further digit and a label occur. -/
theorem exists_root {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (b : Bool) (w : Cantor) :
    ∃ u, height u = s ∧ u 1 = b ∧ tail u = w := by
  obtain ⟨d, -, hd⟩ := Real.ofDigits_SurjOn (b := 2) (by norm_num) hs
  refine ⟨fun n ↦ if n % 2 = 0 then decide (d (n / 2) = 1) else
    if n = 1 then b else w ((n - 3) / 2), ?_, by simp, funext fun n ↦ ?_⟩
  · refine (congrArg Real.ofDigits (funext fun n ↦ ?_)).trans hd
    simp only [Nat.mul_mod_right, ite_true, Nat.mul_div_right n (Nat.zero_lt_two)]
    generalize d n = i
    fin_cases i <;> rfl
  · simp [tail, Nat.add_mod]

/-- The root value of an end: all digits that contribute to the height are equal to `b`, and all
other digits are zero. -/
def endRoot (b : Bool) : Cantor := fun n ↦ b && decide (n % 2 = 0)

/-- The height of an end. -/
def endHeight (b : Bool) : ℝ := if b then 1 else 0

/-- The root value of an end has the height of the end. -/
theorem height_endRoot (b : Bool) : height (endRoot b) = endHeight b := by
  cases b
  · simp [height, endRoot, endHeight, Real.ofDigits, Real.ofDigitsTerm]
  · simp only [height, endRoot, endHeight]
    simpa using Real.ofDigits_const_last_eq_one' (b := 2) (by norm_num)

/-! ### Points -/

variable {I : Type}

/-- The rule of the constant functions. -/
@[simps!]
def rule (I : Type) : Rule I Cantor Cantor := .flat I id

/-- The functions that are constant outside a countable set. -/
def Points (I : Type) : Type := (rule I).Point

/-- The value outside a countable set. -/
def root (x : Points I) : Cantor := Rule.Point.root x

/-- The value at an index. -/
def val (x : Points I) : I → Cantor := Rule.Point.val x

/-- The function with given values on a countable set that is constant elsewhere. -/
noncomputable def fill {A : Set I} (hA : A.Countable) (u : Cantor) (g : I → Cantor) : Points I :=
  Rule.Point.ofFill (ρ := rule I) hA u g

/-- The given values. -/
theorem val_fill_of_mem {A : Set I} (hA : A.Countable) (u : Cantor) (g : I → Cantor) {i : I}
    (h : i ∈ A) : val (fill hA u g) i = g i := (rule I).fill_of_mem h

/-- The values outside the given set. -/
theorem val_fill_of_notMem {A : Set I} (hA : A.Countable) (u : Cantor) (g : I → Cantor) {i : I}
    (h : i ∉ A) : val (fill hA u g) i = u := (rule I).fill_of_notMem h

/-- Countably many points take their root values at some index. -/
theorem exists_index [Uncountable I] {C : Set (Points I)} (hC : C.Countable) {J : Set I}
    (hJ : J.Countable) : ∃ i ∉ J, ∀ x ∈ C, val x i = root x := by
  have hD : (⋃ x ∈ C, {i | val x i ≠ root x}).Countable :=
    hC.biUnion fun x _ ↦ Rule.Point.countable x
  by_contra! h
  refine not_countable_univ (α := I) ((hJ.union hD).mono fun i _ ↦
    or_iff_not_imp_left.2 fun hi ↦ ?_)
  obtain ⟨x, hx, hxi⟩ := h i hi
  exact mem_biUnion hx hxi

/-- A digit as a real number. -/
def bit (b : Bool) : ℝ := if b then 1 else 0

/-- The distance from the ends. -/
noncomputable def gap (s : ℝ) : ℝ := s * (1 - s)

/-- The coordinates that define the topology. -/
noncomputable def code (x : Points I) : ℝ × (I × ℕ → ℝ) :=
  (height (root x), fun p ↦ gap (height (root x)) * bit (val x p.1 p.2))

/-- The topology given by the coordinates. -/
noncomputable instance : TopologicalSpace (Points I) := .induced code inferInstance

/-- The coordinates determine the topology. -/
theorem isInducing_code : IsInducing (code : Points I → _) := ⟨rfl⟩

/-- The points whose height is neither `0` nor `1`. -/
def inner : Set (Points I) := {x | height (root x) ∈ Ioo (0 : ℝ) 1}

/-- The two ends. -/
noncomputable def tip (b : Bool) : Points I := fill countable_empty (endRoot b) fun _ ↦ zero

/-- The root value of an end. -/
theorem root_tip (b : Bool) : root (tip b : Points I) = endRoot b := rfl

/-- The height of an end. -/
theorem height_tip (b : Bool) : height (root (tip b : Points I)) = endHeight b := height_endRoot b

variable {P : Type} (e : ℕ → P) (o : P)

/-- The label of a point. -/
noncomputable def level (x : Points I) : P := Rule.label e o (tail (root x))

/-- A set of points is ample if it consists of inner points and possibly the ends, and if its inner
points attain every combination of countably many values, a height and a label. -/
structure Ample (A : Set (Points I)) : Prop where
  subset : ∀ x ∈ A, x ∈ inner ∨ ∃ b, x = tip b
  exists_mem : ∀ J : Set I, J.Countable → ∀ f : I → Cantor, ∀ s ∈ Ioo (0 : ℝ) 1, ∀ p, ∃ x ∈ A,
    EqOn (val x) f J ∧ height (root x) = s ∧ level e o x = p

variable {e o}

/-- The inner points outside a countable set with a given digit of the root value. -/
theorem exists_inner [Uncountable I] (he : Function.Surjective e) {J : Set I} (hJ : J.Countable)
    (f : I → Cantor) {s : ℝ} (hs : s ∈ Ioo (0 : ℝ) 1) (p : P) (b : Bool) {D : Set (Points I)}
    (hD : D.Countable) : ∃ x : Points I, EqOn (val x) f J ∧ height (root x) = s ∧
      level e o x = p ∧ root x 1 = b ∧ x ∉ D := by
  classical
  obtain ⟨w, rfl⟩ := Rule.label_surjective (o := o) he p
  obtain ⟨u, hu, hub, huw⟩ := exists_root (Ioo_subset_Icc_self hs) b w
  obtain ⟨i, hi⟩ : ∃ i, i ∉ J := by
    by_contra! h
    exact not_countable_univ (hJ.mono fun i _ ↦ h i)
  obtain ⟨c, hcD⟩ : ∃ c, c ∉ (fun x ↦ val x i) '' D := by
    by_contra! h
    have : Uncountable Cantor := by
      rw [← not_countable_iff, ← Cardinal.mk_le_aleph0_iff, not_le]
      simpa using Cardinal.aleph0_lt_continuum
    exact not_countable_univ ((hD.image fun x ↦ val x i).mono fun a _ ↦ h a)
  refine ⟨fill (hJ.insert i) u fun j ↦ if j = i then c else f j, fun j hj ↦ ?_, hu,
    congrArg _ huw, hub, fun h ↦ hcD ⟨_, h, ?_⟩⟩
  · have h : j ≠ i := fun h ↦ hi (h ▸ hj)
    exact (val_fill_of_mem _ _ _ (mem_insert_of_mem i hj)).trans (by simp only [h, ite_false])
  · exact (val_fill_of_mem _ _ _ (mem_insert i J)).trans (by simp only [ite_true])

/-! ### Clopen sets -/

section Ample

variable {A : Set (Points I)}

/-- The inner points of a set with functions that extend them to a power. -/
def Lift (A : Set (Points I)) : Type := {y : Points I × (Option I → Cantor × Ioo (0 : ℝ) 1) //
  y.1 ∈ A ∧ ((y.2 none).2 : ℝ) = height (root y.1) ∧ ∀ i, (y.2 (some i)).1 = val y.1 i}

/-- The function of an element. -/
def Lift.fn (y : Lift A) : Option I → Cantor × Ioo (0 : ℝ) 1 := y.val.2

/-- The point of an element. -/
def Lift.pt (y : Lift A) : A := ⟨y.val.1, y.property.1⟩

/-- The topology of pointwise convergence of the functions. -/
instance : TopologicalSpace (Lift A) := .induced Lift.fn inferInstance

/-- The functions determine the topology. -/
theorem Lift.isInducing : IsInducing (Lift.fn : Lift A → _) := ⟨rfl⟩

/-- The point depends continuously on the element. -/
theorem Lift.continuous_pt : Continuous (Lift.pt : Lift A → A) := by
  refine continuous_induced_rng.2 (isInducing_code.continuous_iff.2 ?_)
  have h (j : Option I) : Continuous fun y : Lift A ↦ y.fn j :=
    (continuous_apply j).comp Lift.isInducing.continuous
  have h1 : Continuous fun y : Lift A ↦ height (root y.pt.val) :=
    (continuous_subtypeVal.comp (continuous_snd.comp (h none))).congr fun y ↦ y.property.2.1
  refine h1.prodMk (continuous_pi fun p ↦ ?_)
  have hb : Continuous bit := continuous_of_discreteTopology
  have h2 : Continuous fun y : Lift A ↦ bit (val y.pt.val p.1 p.2) :=
    (hb.comp ((continuous_apply p.2).comp (continuous_fst.comp (h (some p.1))))).congr
      fun y ↦ congrArg (fun z : Cantor ↦ bit (z p.2)) (y.property.2.2 p.1)
  exact (h1.mul (continuous_const.sub h1)).mul h2

/-- Every inner point of the set comes from an element. -/
theorem Lift.exists_eq {x : Points I} (hx : x ∈ A) (hi : x ∈ inner)
    (f : Option I → Cantor × Ioo (0 : ℝ) 1) : ∃ y : Lift A, y.val.1 = x ∧
      (y.fn none).1 = (f none).1 ∧ ∀ i, (y.fn (some i)).2 = (f (some i)).2 := by
  refine ⟨⟨(x, fun j ↦ j.elim ((f none).1, ⟨_, hi⟩) fun i ↦ (val x i, (f (some i)).2)), hx, rfl,
    fun i ↦ rfl⟩, rfl, rfl, fun i ↦ rfl⟩

/-- Elements with given values and label. -/
theorem Ample.exists_lift (hA : Ample e o A) {J : Set (Option I)} (hJ : J.Countable)
    (f : Option I → Cantor × Ioo (0 : ℝ) 1) (p : P) :
    ∃ y : Lift A, EqOn f y.fn J ∧ level e o y.val.1 = p := by
  obtain ⟨x, hxA, hxJ, hxs, hxp⟩ := hA.exists_mem (some ⁻¹' J)
    (hJ.preimage (Option.some_injective I)) (fun i ↦ (f (some i)).1) _ (f none).2.property p
  obtain ⟨y, rfl, hy, hy'⟩ := Lift.exists_eq hxA
    (show height (root x) ∈ _ from hxs ▸ (f none).2.property) f
  refine ⟨y, ?_, hxp⟩
  rintro (_ | i) hj
  · exact Prod.ext hy.symm (Subtype.ext (hxs.symm.trans y.property.2.1.symm))
  · exact Prod.ext ((y.property.2.2 i).trans (hxJ hj)).symm (hy' i).symm

/-- The elements with a given label are dense in the power. -/
theorem Ample.dense_lift (hA : Ample e o A) (p : P) :
    DenseRange fun y : {y : Lift A // level e o y.val.1 = p} ↦ y.val.fn := by
  refine dense_iff_inter_open.2 fun U hU ⟨k, hk⟩ ↦ ?_
  obtain ⟨s, B, hB, hs⟩ := isOpen_pi_iff.1 hU k hk
  obtain ⟨y, hy, hyp⟩ := hA.exists_lift s.countable_toSet k p
  exact ⟨_, hs fun t ht ↦ (show y.fn t ∈ B t from hy ht ▸ (hB t ht).2), ⟨y, hyp⟩, rfl⟩

/-- A neighbourhood of an end contains all points of nearly the same height. -/
theorem exists_height {b : Bool} {U : Set (Points I)} (hU : U ∈ 𝓝 (tip b)) :
    ∃ δ > 0, ∀ x, |height (root x) - endHeight b| < δ → x ∈ U := by
  obtain ⟨V, hV, hVU⟩ := isInducing_code.nhds_eq_comap (tip b) ▸ hU
  have hg : gap (endHeight b) = 0 := by cases b <;> simp [gap, endHeight]
  have ht : code (tip b : Points I) = (endHeight b, fun _ ↦ 0) :=
    Prod.ext (height_tip b) (funext fun p ↦ by simp only [code, height_tip, hg, zero_mul])
  rw [ht, nhds_prod_eq] at hV
  obtain ⟨S, hS, T, hT, hST⟩ := mem_prod_iff.1 hV
  obtain ⟨F, B, hB, hFB⟩ := isOpen_pi_iff.1 isOpen_interior _ (mem_interior_iff_mem_nhds.2 hT)
  obtain ⟨ε, hε, hεB⟩ : ∃ ε > 0, ∀ p ∈ F, Metric.ball (0 : ℝ) ε ⊆ B p := by
    have h : ⋂ p ∈ F, B p ∈ 𝓝 (0 : ℝ) :=
      (biInter_finset_mem F).2 fun p hp ↦ (hB p hp).1.mem_nhds (hB p hp).2
    obtain ⟨ε, hε, h⟩ := Metric.mem_nhds_iff.1 h
    exact ⟨ε, hε, fun p hp ↦ h.trans (biInter_subset_of_mem hp)⟩
  have hc : Tendsto gap (𝓝 (endHeight b)) (𝓝 0) := by
    have h : Continuous gap := continuous_id.mul (continuous_const.sub continuous_id)
    exact hg ▸ h.tendsto _
  obtain ⟨δ, hδ, h⟩ := Metric.mem_nhds_iff.1 (inter_mem hS (hc (Metric.ball_mem_nhds 0 hε)))
  refine ⟨δ, hδ, fun x hx ↦ hVU (hST ⟨(h hx).1, interior_subset (hFB fun p hp ↦ hεB p hp ?_)⟩)⟩
  have h2 : ‖gap (height (root x))‖ < ε := by simpa using (h hx).2
  have h3 : ‖bit (val x p.1 p.2)‖ ≤ 1 := by unfold bit; split_ifs <;> simp
  rw [mem_ball_zero_iff]
  exact (norm_mul_le _ _).trans_lt ((mul_le_of_le_one_right (norm_nonneg _) h3).trans_lt h2)

/-- There are heights close to that of an end. -/
theorem exists_close (b : Bool) {δ : ℝ} (hδ : 0 < δ) :
    ∃ s ∈ Ioo (0 : ℝ) 1, |s - endHeight b| < δ := by
  have h0 : 0 < min (δ / 2) (1 / 2) := by positivity
  have h1 := min_le_left (δ / 2) (1 / 2)
  have h2 := min_le_right (δ / 2) (1 / 2)
  cases b
  · refine ⟨min (δ / 2) (1 / 2), ⟨h0, by linarith⟩, ?_⟩
    rw [endHeight, ite_eq_right (by simp), sub_zero, abs_of_pos h0]
    linarith
  · refine ⟨1 - min (δ / 2) (1 / 2), ⟨by linarith, by linarith⟩, ?_⟩
    rw [endHeight, ite_eq_left rfl, abs_lt]
    constructor <;> linarith

/-- The nonempty open sets of an ample set contain inner points. -/
theorem Ample.exists_inner_mem (hA : Ample e o A) {U : Set A} (hU : IsOpen U) (hn : U.Nonempty) :
    ∃ x ∈ U, x.val ∈ inner := by
  obtain ⟨x, hx⟩ := hn
  rcases hA.subset x x.property with h | ⟨b, hb⟩
  · exact ⟨x, hx, h⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨δ, hδ, h⟩ := exists_height (hb ▸ hV.mem_nhds hx)
  obtain ⟨s, hs, hsδ⟩ := exists_close b hδ
  obtain ⟨y, hyA, -, hys, -⟩ := hA.exists_mem ∅ countable_empty (fun _ ↦ zero) s hs o
  exact ⟨⟨y, hyA⟩, h y (hys ▸ hsδ), show height (root y) ∈ _ from hys ▸ hs⟩

/-- The open sets of an ample set contain inner points with every label. -/
theorem Ample.denseLayers (hA : Ample e o A) : DenseLayers fun x : A ↦ level e o x.val where
  exists_mem U hU hn p := by
    obtain ⟨x, hx, hxi⟩ := hA.exists_inner_mem hU hn
    obtain ⟨y, hy, -⟩ := Lift.exists_eq x.property hxi fun _ ↦ (zero, ⟨_, hxi⟩)
    obtain ⟨W, hW, hWU⟩ := Lift.isInducing.isOpen_iff.1 (hU.preimage Lift.continuous_pt)
    have hyW : y ∈ Lift.fn ⁻¹' W := hWU ▸ (show y.pt ∈ U from (Subtype.ext hy : y.pt = x) ▸ hx)
    obtain ⟨_, hz, ⟨z, rfl⟩⟩ := (hA.dense_lift p).inter_open_nonempty W hW ⟨_, hyW⟩
    exact ⟨z.val.pt, (hWU ▸ hz : z.val ∈ Lift.pt ⁻¹' U), z.property⟩

/-- A clopen set that contains an end is everything. -/
theorem Ample.eq_univ (hA : Ample e o A) {b : Bool} (hb : tip b ∈ A) {D : Set A} (hD : IsClopen D)
    (hbD : (⟨tip b, hb⟩ : A) ∈ D) : D = univ := by
  classical
  let p : P := level e o (tip b : Points I)
  have hd : DenseRange (Lift.fn : Lift A → _) := (hA.dense_lift p).mono (by
    rintro _ ⟨y, rfl⟩; exact ⟨y.val, rfl⟩)
  obtain ⟨W, hW, hWD⟩ := DenseProduct.exists_isClopen Lift.isInducing hd (fun J hJ f ↦
    (hA.exists_lift hJ f p).imp fun _ h ↦ h.1) (hD.preimage Lift.continuous_pt)
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hD.isOpen
  obtain ⟨δ, hδ, h⟩ := exists_height (hV.mem_nhds hbD)
  have hin (x : A) (hx : x.val ∈ inner) : x.val ∈ V := by
    obtain ⟨y, hy, -⟩ := Lift.exists_eq x.property hx fun _ ↦ (zero, ⟨_, hx⟩)
    let g (s : Ioo (0 : ℝ) 1) : Option I → Cantor × Ioo (0 : ℝ) 1 :=
      Function.update y.fn none ((y.fn none).1, s)
    have hg : Continuous g :=
      continuous_const.update none (continuous_const.prodMk continuous_id)
    have : PreconnectedSpace (Ioo (0 : ℝ) 1) :=
      Subtype.preconnectedSpace isPreconnected_Ioo
    have hall : g ⁻¹' W = univ := by
      refine (isClopen_iff.1 (hW.preimage hg)).resolve_left (Nonempty.ne_empty ?_)
      obtain ⟨s, hs, hsδ⟩ := exists_close b hδ
      refine ⟨⟨s, hs⟩, by_contra fun hn ↦ ?_⟩
      have ho : IsOpen (Wᶜ ∩ {k : Option I → Cantor × Ioo (0 : ℝ) 1 |
          |((k none).2 : ℝ) - endHeight b| < δ}) := hW.compl.isOpen.inter (isOpen_lt
        (((continuous_subtypeVal.comp (continuous_snd.comp (continuous_apply none))).sub
          continuous_const).abs) continuous_const)
      obtain ⟨_, ⟨hz, hz'⟩, ⟨z, rfl⟩⟩ := hd.inter_open_nonempty _ ho
        ⟨g ⟨s, hs⟩, hn, by simpa [g] using hsδ⟩
      refine hz (hWD.ge (h _ ?_))
      have hz1 : ((z.fn none).2 : ℝ) = height (root z.pt.val) := z.property.2.1
      rw [← hz1]
      exact hz'
    have hy' : g (y.fn none).2 = y.fn := Function.update_eq_self none y.fn
    have h1 : y.fn ∈ W := hy' ▸ (hall.ge (mem_univ (y.fn none).2))
    exact hy ▸ (hWD.le h1 : y.pt.val ∈ V)
  have := hA.denseLayers
  refine eq_univ_of_forall fun x ↦ by_contra fun hx ↦ ?_
  obtain ⟨δ', hδ', h'⟩ : ∃ δ' > 0, ∃ b', ∀ y : A, |height (root y.val) - endHeight b'| < δ' →
      y.val ∉ V := by
    rcases hA.subset x x.property with hi | ⟨b', hb'⟩
    · exact (hx (hin x hi)).elim
    obtain ⟨V', hV', hVV⟩ := isOpen_induced_iff.1 hD.compl.isOpen
    obtain ⟨δ', hδ', h'⟩ := exists_height (hb' ▸ hV'.mem_nhds (hVV.ge hx : x.val ∈ V'))
    exact ⟨δ', hδ', b', fun y hy ↦ hVV.le (h' _ hy)⟩
  obtain ⟨b', h'⟩ := h'
  obtain ⟨s, hs, hsδ⟩ := exists_close b' hδ'
  obtain ⟨y, hyA, -, hys, -⟩ := hA.exists_mem ∅ countable_empty (fun _ ↦ zero) s hs p
  exact h' ⟨y, hyA⟩ (hys ▸ hsδ) (hin ⟨y, hyA⟩ (show height (root y) ∈ _ from hys ▸ hs))

/-- The layered topology on an ample set with an end is connected. -/
theorem Ample.preconnectedSpace [Preorder P] (ho : ∀ p, o ≤ p) (hA : Ample e o A) {b : Bool}
    (hb : tip b ∈ A) : PreconnectedSpace (Layered fun x : A ↦ level e o x.val) := by
  have := hA.denseLayers
  have : PreconnectedSpace A := by
    refine preconnectedSpace_iff_clopen.2 fun D hD ↦ ?_
    by_cases h : (⟨tip b, hb⟩ : A) ∈ D
    · exact .inr (hA.eq_univ hb hD h)
    · exact .inl (compl_univ_iff.1 (hA.eq_univ hb hD.compl h))
  exact DenseLayers.preconnectedSpace ho

/-- The countable chain condition. -/
theorem Ample.ccc (hA : Ample e o A) : ∀ S : Set (Set A), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  have hd : DenseRange (Lift.fn : Lift A → _) := (hA.dense_lift o).mono (by
    rintro _ ⟨y, rfl⟩; exact ⟨y.val, rfl⟩)
  refine ccc_of_continuous_denseRange Lift.continuous_pt ?_
    (DenseProduct.countableChainCondition Lift.isInducing hd)
  refine dense_iff_inter_open.2 fun U hU hn ↦ ?_
  obtain ⟨x, hx, hxi⟩ := hA.exists_inner_mem hU hn
  obtain ⟨y, hy, -⟩ := Lift.exists_eq x.property hxi fun _ ↦ (zero, ⟨_, hxi⟩)
  exact ⟨x, hx, y, Subtype.ext hy⟩

end Ample

/-! ### The space -/

/-- The inner points and the two ends. -/
def full (I : Type) : Set (Points I) := {x | x ∈ inner ∨ ∃ b, x = tip b}

/-- The space with the topology of the coordinates. -/
abbrev Base (I : Type) : Type := full I

/-- The space with the layered topology. -/
abbrev Space (I : Type) {P : Type} (e : ℕ → P) (o : P) : Type :=
  Layered fun x : Base I ↦ level e o x.val

/-- An end is not an inner point. -/
theorem tip_notMem (b : Bool) : (tip b : Points I) ∉ inner := fun h ↦ by
  rw [inner, mem_ofPred_eq, height_tip] at h
  cases b <;> simp [endHeight] at h

/-- The two ends are different. -/
theorem tip_injective : Function.Injective (tip : Bool → Points I) := fun b c h ↦ by
  have h' := congrArg (fun x ↦ height (root x)) h
  simp only [height_tip] at h'
  cases b <;> cases c <;> simp_all [endHeight]

section Space

variable [Uncountable I]

/-- The set of all inner points and ends is ample. -/
theorem ample_full (he : Function.Surjective e) : Ample e o (full I) where
  subset _ h := h
  exists_mem J hJ f s hs p := by
    obtain ⟨x, hx, hxs, hxp, -⟩ := exists_inner (o := o) he hJ f hs p false countable_empty
    exact ⟨x, .inl (show height (root x) ∈ _ from hxs ▸ hs), hx, hxs, hxp⟩

/-- Points with the same values are equal. -/
theorem eq_of_val {x y : Points I} (h : val x = val y) : x = y := by
  obtain ⟨i, -, hi⟩ := exists_index (C := {x, y}) ((countable_singleton y).insert x) countable_empty
  refine Rule.Point.ext ?_ h
  exact (hi x (.inl rfl)).symm.trans ((congrFun h i).trans (hi y (.inr rfl)))

omit [Uncountable I] in
/-- Inner points have a positive distance from the ends. -/
theorem gap_pos {x : Points I} (hx : x ∈ inner) : gap (height (root x)) ≠ 0 :=
  mul_ne_zero hx.1.ne' (sub_pos.2 hx.2).ne'

/-- A digit is determined by its real value. -/
theorem bit_injective : Function.Injective bit := by
  intro a b h
  cases a <;> cases b <;> simp_all [bit]

/-- A point is determined by its coordinates. -/
theorem code_injOn : InjOn code (full I) := by
  intro x hx y hy h
  have h1 : height (root x) = height (root y) := congrArg Prod.fst h
  rcases hx with hx | ⟨b, rfl⟩
  · refine eq_of_val (funext fun i ↦ funext fun n ↦ bit_injective ?_)
    have h2 : gap (height (root x)) * _ = gap (height (root y)) * _ :=
      congrFun (congrArg Prod.snd h) (i, n)
    rw [← h1] at h2
    exact mul_left_cancel₀ (gap_pos hx) h2
  · rw [height_tip] at h1
    rcases hy with hy | ⟨c, rfl⟩
    · rw [inner, mem_ofPred_eq, ← h1] at hy
      cases b <;> simp [endHeight] at hy
    · rw [height_tip] at h1
      cases b <;> cases c <;> simp_all [endHeight]

/-- The coordinates embed the space in a power of the real line. -/
theorem isEmbedding_code : IsEmbedding fun x : Base I ↦ code x.val :=
  ⟨isInducing_code.comp .subtypeVal, fun x y h ↦ Subtype.ext (code_injOn x.property y.property h)⟩

/-- The space is completely regular and Hausdorff. -/
instance : T35Space (Base I) := isEmbedding_code.t35Space

omit [Uncountable I] in
/-- The height is a continuous function on the space. -/
theorem continuous_heightRoot : Continuous fun x : Points I ↦ height (root x) :=
  continuous_fst.comp isInducing_code.continuous

omit [Uncountable I] in
/-- The digits are continuous at the inner points. -/
theorem continuousOn_digit (i : I) (n : ℕ) :
    ContinuousOn (fun x : Points I ↦ bit (val x i n)) inner := by
  have h1 : Continuous fun x : Points I ↦ gap (height (root x)) * bit (val x i n) :=
    (continuous_apply (i, n)).comp (continuous_snd.comp isInducing_code.continuous)
  have hg : Continuous fun x : Points I ↦ gap (height (root x)) :=
    continuous_heightRoot.mul (continuous_const.sub continuous_heightRoot)
  refine (h1.continuousOn.div hg.continuousOn fun x hx ↦ gap_pos hx).congr fun x hx ↦ ?_
  exact (mul_div_cancel_left₀ _ (gap_pos hx)).symm

omit [Uncountable I] in
/-- A finite connected set has at most one point. -/
theorem subsingleton_of_finite {X : Type*} [TopologicalSpace X] [T1Space X] {S : Set X}
    (hS : IsPreconnected S) (hf : S.Finite) : S.Subsingleton :=
  not_nontrivial_iff.1 fun h ↦ hS.infinite_of_nontrivial h hf

/-- A connected set of inner points has at most one point. -/
theorem subsingleton_of_inner {S : Set (Base I)} (hS : IsPreconnected S)
    (hi : ∀ x ∈ S, x.val ∈ inner) : S.Subsingleton := by
  intro x hx y hy
  refine Subtype.ext (eq_of_val (funext fun i ↦ funext fun n ↦ bit_injective ?_))
  have hc : ContinuousOn (fun x : Base I ↦ bit (val x.val i n)) S :=
    (continuousOn_digit i n).comp continuous_subtypeVal.continuousOn hi
  have hr : (range bit).Finite := finite_range bit
  exact subsingleton_of_finite (hS.image _ hc) (hr.subset (by rintro _ ⟨z, -, rfl⟩; exact ⟨_, rfl⟩))
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

/-- The space has a countable dispersion set. -/
theorem hasCountableDispersionSet [Preorder P] : HasCountableDispersionSet (Space I e o) := by
  let D : Set (Space I e o) := range fun b ↦ ⟨⟨tip b, .inr ⟨b, rfl⟩⟩⟩
  refine ⟨D, countable_range _, fun S hS hSc x hx y hy ↦ Layered.base_injective ?_⟩
  refine subsingleton_of_inner (hSc.image _ Layered.continuous_base.continuousOn) ?_
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  rintro _ ⟨z, hz, rfl⟩
  refine z.base.property.resolve_right fun ⟨b, hb⟩ ↦ hS hz ⟨b, ?_⟩
  exact congrArg Layered.mk (Subtype.ext hb.symm)

omit [Uncountable I] in
/-- Ample subsets that contain an end are connected in the space. -/
theorem isPreconnected_of_ample [Preorder P] (ho : ∀ p, o ≤ p) {A : Set (Points I)}
    (hA : Ample e o A) {b : Bool} (hb : tip b ∈ A) :
    IsPreconnected {x : Space I e o | x.base.val ∈ A} := by
  have := hA.preconnectedSpace ho hb
  let j (x : Layered fun x : A ↦ level e o x.val) : Space I e o :=
    ⟨⟨x.base.val, hA.subset _ x.base.property⟩⟩
  have hj : Continuous j := by
    refine continuous_iff_continuousAt.2 fun x s hs ↦ ?_
    obtain ⟨V, hV, hxV, hVs⟩ := Layered.mem_nhds_iff'.1 hs
    refine mem_map.2 (Layered.mem_nhds_iff'.2 ⟨_, hV.preimage
      (continuous_subtypeVal.subtype_mk fun x : A ↦ hA.subset _ x.property), hxV, fun y hy hl ↦ ?_⟩)
    exact hVs _ hy hl
  convert isPreconnected_range hj using 1
  ext x
  exact ⟨fun hx ↦ ⟨⟨⟨x.base.val, hx⟩⟩, rfl⟩, by rintro ⟨y, rfl⟩; exact y.base.property⟩

variable [Preorder P]

/-- The space is connected. -/
theorem preconnectedSpace (he : Function.Surjective e) (ho : ∀ p, o ≤ p) :
    PreconnectedSpace (Space I e o) :=
  (ample_full he).preconnectedSpace ho (b := false) (.inr ⟨_, rfl⟩)

/-- The space does not have a dispersion point. -/
theorem not_hasDispersionPoint (he : Function.Surjective e) (ho : ∀ p, o ≤ p) :
    ¬HasDispersionPoint (Space I e o) := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  have hA : Ample e o (full I \ {p.base.val}) := by
    refine ⟨fun x hx ↦ hx.1, fun J hJ f s hs q ↦ ?_⟩
    obtain ⟨x, hx, hxs, hxp, -, hxn⟩ := exists_inner (o := o) he hJ f hs q false
      (countable_singleton p.base.val)
    exact ⟨x, ⟨.inl (show height (root x) ∈ _ from hxs ▸ hs), hxn⟩, hx, hxs, hxp⟩
  obtain ⟨b, hb⟩ : ∃ b, tip b ≠ p.base.val := by
    by_contra! h
    exact absurd (tip_injective ((h true).trans (h false).symm)) (by simp)
  have hbA : (tip b : Points I) ∈ full I \ {p.base.val} := ⟨.inr ⟨b, rfl⟩, hb⟩
  have hs := hp {x | x.base.val ∈ full I \ {p.base.val}}
    (fun x hx h ↦ hx.2 (congrArg (fun y : Space I e o ↦ y.base.val) h))
    (isPreconnected_of_ample ho hA hbA)
  obtain ⟨x, hx, -, hxs, -⟩ := hA.exists_mem ∅ countable_empty (fun _ ↦ zero) (1 / 2)
    ⟨by norm_num, by norm_num⟩ o
  have h' := hs (show (⟨⟨x, hx.1⟩⟩ : Space I e o) ∈ _ from hx)
    (show (⟨⟨tip b, hbA.1⟩⟩ : Space I e o) ∈ _ from hbA)
  refine tip_notMem b (?_ : (tip b : Points I) ∈ inner)
  rw [← show x = tip b from congrArg (fun y : Space I e o ↦ y.base.val) h', inner, mem_ofPred_eq,
    hxs]
  constructor <;> norm_num

/-- The space is the union of two disjoint connected sets with more than one point. -/
theorem not_biconnectedSpace (he : Function.Surjective e) (ho : ∀ p, o ≤ p) :
    ¬BiconnectedSpace (Space I e o) := by
  intro h
  let A (b : Bool) : Set (Points I) := {x | (x ∈ inner ∧ root x 1 = b) ∨ x = tip b}
  have hA (b : Bool) : Ample e o (A b) := by
    refine ⟨fun x hx ↦ hx.imp (fun h ↦ h.1) fun h ↦ ⟨b, h⟩, fun J hJ f s hs q ↦ ?_⟩
    obtain ⟨x, hx, hxs, hxp, hxb, -⟩ := exists_inner (o := o) he hJ f hs q b countable_empty
    exact ⟨x, .inl ⟨show height (root x) ∈ _ from hxs ▸ hs, hxb⟩, hx, hxs, hxp⟩
  have hn (b : Bool) : ¬{x : Space I e o | x.base.val ∈ A b}.Subsingleton := fun hs ↦ by
    obtain ⟨x, hx, -, hxs, -⟩ := (hA b).exists_mem ∅ countable_empty (fun _ ↦ zero) (1 / 2)
      ⟨by norm_num, by norm_num⟩ o
    have h' := hs (show (⟨⟨x, (hA b).subset x hx⟩⟩ : Space I e o) ∈ _ from hx)
      (show (⟨⟨tip b, .inr ⟨b, rfl⟩⟩⟩ : Space I e o) ∈ _ from .inr rfl)
    refine tip_notMem b (?_ : (tip b : Points I) ∈ inner)
    rw [← show x = tip b from congrArg (fun y : Space I e o ↦ y.base.val) h', inner, mem_ofPred_eq,
      hxs]
    constructor <;> norm_num
  refine (h.partition_subsingleton _ _ (isPreconnected_of_ample ho (hA false) (.inr rfl))
    (isPreconnected_of_ample ho (hA true) (.inr rfl)) ?_ ?_).elim (hn false) (hn true)
  · refine disjoint_left.2 ?_
    rintro x (⟨h1, h2⟩ | h1) (⟨h3, h4⟩ | h3)
    · rw [h2] at h4; exact absurd h4 (by simp)
    · exact tip_notMem _ (h3 ▸ h1)
    · exact tip_notMem _ (h1 ▸ h3)
    · exact absurd (tip_injective (h1.symm.trans h3)) (by simp)
  · refine eq_univ_of_forall fun x ↦ ?_
    rcases x.base.property with hx | ⟨b, hb⟩
    · cases hb : root x.base.val 1
      exacts [.inl (.inl ⟨hx, hb⟩), .inr (.inl ⟨hx, hb⟩)]
    · cases b
      exacts [.inl (.inr hb), .inr (.inr hb)]

omit [Uncountable I] in
/-- The space is sequentially compact. -/
theorem seqCompactSpace (ho : ∀ p, o ≤ p) : SeqCompactSpace (Space I e o) := by
  refine DenseLayers.seqCompactSpace fun x ↦ ?_
  obtain ⟨y, φ, hφ, hr, hy⟩ := Rule.Point.exists_subseq (ρ := rule I) continuous_id continuous_id
    fun n ↦ (x n).val
  have hr' : Tendsto (fun n ↦ root (x (φ n)).val) atTop (𝓝 (root y)) := hr
  have hh := (continuous_height.tendsto _).comp hr'
  have hb : Continuous bit := continuous_of_discreteTopology
  have hbit (p : I × ℕ) : Tendsto (fun n ↦ bit (val (x (φ n)).val p.1 p.2)) atTop
      (𝓝 (bit (val y p.1 p.2))) :=
    ((hb.comp (continuous_apply (A := fun _ ↦ Bool) p.2)).tendsto _).comp (hy p.1)
  have hg : Continuous gap := continuous_id.mul (continuous_const.sub continuous_id)
  have hlim : Tendsto (fun n ↦ (x (φ n)).val) atTop (𝓝 y) :=
    isInducing_code.tendsto_nhds_iff.2 (hh.prodMk_nhds (tendsto_pi_nhds.2 fun p ↦
      ((hg.tendsto _).comp hh).mul (hbit p)))
  by_cases hi : y ∈ inner
  · exact ⟨⟨y, .inl hi⟩, φ, hφ, tendsto_subtype_rng.2 hlim,
      ((continuous_tail.tendsto _).comp hr').eventually (Rule.eventually_label_le ho _)⟩
  obtain ⟨b, hb⟩ : ∃ b, height (root y) = endHeight b := by
    have h := height_mem (root y)
    rcases h.1.eq_or_lt with h0 | h0
    · exact ⟨false, h0.symm⟩
    · exact ⟨true, (h.2.eq_or_lt).resolve_right fun h1 ↦ hi ⟨h0, h1⟩⟩
  refine ⟨⟨tip b, .inr ⟨b, rfl⟩⟩, φ, hφ, tendsto_subtype_rng.2 fun U hU ↦ ?_, .of_forall fun n ↦ ?_⟩
  · obtain ⟨δ, hδ, h⟩ := exists_height hU
    refine mem_map.2 ?_
    filter_upwards [Metric.tendsto_nhds.1 (hb ▸ hh) δ hδ] with n hn
    exact h _ hn
  · have h : level e o (tip b : Points I) = o := by
      rw [level, Rule.label, dite_eq_right]
      simp [root_tip, tail, endRoot, Nat.add_mod]
    exact h.trans_le (ho _)

/-- The space is semiregular if the order is separative. -/
theorem semiregularSpace (he : Function.Surjective e)
    (hP : ∀ p q : P, ¬p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬r ≤ s) : SemiregularSpace (Space I e o) :=
  have := (ample_full (I := I) (o := o) he).denseLayers
  DenseLayers.semiregularSpace hP

/-- The countable chain condition. -/
theorem ccc [Countable P] (he : Function.Surjective e) : ∀ S : Set (Set (Space I e o)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := (ample_full (I := I) (o := o) he).denseLayers
  DenseLayers.ccc (ample_full (o := o) he).ccc

/-- The space is not separable. -/
theorem not_separableSpace (he : Function.Surjective e) : ¬SeparableSpace (Space I e o) := by
  classical
  intro h
  have := (Layered.equiv fun x : Base I ↦ level e o x.val).surjective.denseRange.separableSpace
    Layered.continuous_base
  obtain ⟨C, hC, hCd⟩ := this
  obtain ⟨i, -, hi⟩ := exists_index (hC.image Subtype.val) countable_empty
  obtain ⟨j, hij, hj⟩ := exists_index (hC.image Subtype.val) (countable_singleton i)
  have hc (i : I) : Continuous fun x : Base I ↦ gap (height (root x.val)) * bit (val x.val i 0) :=
    ((continuous_apply (i, 0)).comp (continuous_snd.comp isInducing_code.continuous)).comp
      continuous_subtypeVal
  have hcl := closure_minimal (s := C) (fun x hx ↦ ?_) (isClosed_eq (hc i) (hc j))
  · obtain ⟨x, hxA, hx, hxs, -⟩ := (ample_full (I := I) (o := o) he).exists_mem {i, j}
      ((countable_singleton j).insert i) (fun k ↦ if k = i then zero else fun _ ↦ true) (1 / 2)
      ⟨by norm_num, by norm_num⟩ o
    have h1 : gap (height (root x)) * bit (val x i 0) = gap (height (root x)) * bit (val x j 0) :=
      hcl (hCd ⟨x, hxA⟩)
    have hxi : x ∈ inner := by
      rw [inner, mem_ofPred_eq, hxs]
      constructor <;> norm_num
    have h2 := bit_injective (mul_left_cancel₀ (gap_pos hxi) h1)
    rw [hx (.inl rfl), hx (.inr rfl)] at h2
    simp [show j ≠ i from hij] at h2
  · exact congrArg (fun z : Cantor ↦ gap (height (root x.val)) * bit (z 0))
      ((hi _ (mem_image_of_mem _ hx)).trans (hj _ (mem_image_of_mem _ hx)).symm)

/-- The space is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace (Space I e o) := by
  classical
  intro ht
  obtain ⟨u, hu, hu1, hut⟩ := exists_root (s := 1 / 2) ⟨by norm_num, by norm_num⟩ false zero
  obtain ⟨w, hw, hw1, hwt⟩ := exists_root (s := 1 / 2) ⟨by norm_num, by norm_num⟩ true zero
  have hhalf : (1 / 2 : ℝ) ∈ Ioo (0 : ℝ) 1 := ⟨by norm_num, by norm_num⟩
  let x (A : {A : Set I // A.Countable}) (r : Cantor) (hr : height r = 1 / 2) : Space I e o :=
    ⟨⟨fill A.property r fun _ ↦ u, .inl (show height r ∈ _ from hr ▸ hhalf)⟩⟩
  let x₀ := x ⟨∅, countable_empty⟩ u hu
  have h0 (i : I) : val x₀.base.val i = u := val_fill_of_notMem countable_empty _ _ (notMem_empty i)
  have hx : x₀ ∈ closure (range fun A ↦ x A w hw) := by
    refine Layered.mem_closure_iff'.2 fun V hV hxV ↦ ?_
    obtain ⟨V', hV', rfl⟩ := isOpen_induced_iff.1 hV
    obtain ⟨W, hW, rfl⟩ := isInducing_code.isOpen_iff.1 hV'
    obtain ⟨S, T, hS, hT, hxS, hxT, hST⟩ := isOpen_prod_iff.1 hW _ _ hxV
    obtain ⟨F, B, hB, hs⟩ := isOpen_pi_iff.1 hT _ hxT
    refine ⟨x ⟨Prod.fst '' (F : Set (I × ℕ)), F.countable_toSet.image _⟩ w hw, ⟨_, rfl⟩,
      hST ⟨?_, hs fun p hp ↦ ?_⟩, ?_⟩
    · have h1 : height u ∈ S := hxS
      change height w ∈ S
      rwa [hw, ← hu]
    · have h1 : val (x ⟨Prod.fst '' (F : Set (I × ℕ)), F.countable_toSet.image _⟩ w hw).base.val p.1
          = u := val_fill_of_mem (F.countable_toSet.image Prod.fst) _ _ (mem_image_of_mem _ hp)
      have h2 := (hB p hp).2
      change gap (height u) * bit (val x₀.base.val p.1 p.2) ∈ B p at h2
      change gap (height w) * bit (val _ p.1 p.2) ∈ B p
      rw [h0] at h2
      rwa [h1, hw, ← hu]
    · exact (congrArg _ (hut.trans hwt.symm)).le
  obtain ⟨C, hCy, hC, hxC⟩ := ht.out _ _ hx
  obtain ⟨i, -, hi⟩ := exists_index (hC.image fun c ↦ c.base.val) countable_empty
  have hcl : IsClosed {z : Space I e o | gap (height (root z.base.val)) * bit (val z.base.val i 1) =
      gap (height (root z.base.val))} := by
    have h1 := (continuous_heightRoot (I := I)).comp (continuous_subtypeVal.comp
      (Layered.continuous_base (ℓ := fun x : Base I ↦ level e o x.val)))
    have h2 : Continuous gap := continuous_id.mul (continuous_const.sub continuous_id)
    exact isClosed_eq (((continuous_apply (i, 1)).comp
      (continuous_snd.comp isInducing_code.continuous)).comp (continuous_subtypeVal.comp
        Layered.continuous_base)) (h2.comp h1)
  have hx1 := closure_minimal (fun z hz ↦ ?_) hcl hxC
  · have h3 : gap (height u) * bit (val x₀.base.val i 1) = gap (height u) := hx1
    rw [h0, hu1, hu] at h3
    norm_num [gap, bit] at h3
  · obtain ⟨A, rfl⟩ := hCy hz
    have h3 : val (x A w hw).base.val i = w := hi _ (mem_image_of_mem _ hz)
    change gap (height w) * bit (val (x A w hw).base.val i 1) = gap (height w)
    rw [h3, hw1, bit, ite_eq_left rfl, mul_one]

/-- Paths are constant. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace (Space I e o) := by
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  have : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  have hγ : Continuous fun s ↦ (γ s).base := Layered.continuous_base.comp γ.continuous
  have hinner : IsOpen {z : Base I | z.val ∈ inner} :=
    isOpen_Ioo.preimage (continuous_heightRoot.comp continuous_subtypeVal)
  have key (r : unitInterval) (hr : (γ r).base.val ∈ inner) (s) : (γ s).base = (γ r).base := by
    have hclopen : IsClopen {s | (γ s).base = (γ r).base} := by
      refine ⟨isClosed_eq hγ continuous_const, isOpen_iff_mem_nhds.2 fun s hs ↦ ?_⟩
      have hsi : (γ s).base.val ∈ inner := (show (γ s).base = _ from hs) ▸ hr
      obtain ⟨V, ⟨hV, hVc⟩, hVs⟩ := (locallyConnectedSpace_iff_connected_basis.1
        (inferInstance : LocallyConnectedSpace unitInterval) s).mem_iff.1
          ((hinner.preimage hγ).mem_nhds hsi)
      filter_upwards [hV] with t ht
      exact (subsingleton_of_inner (hVc.image _ hγ.continuousOn)
        (by rintro _ ⟨t, ht, rfl⟩; exact hVs ht) (mem_image_of_mem _ ht)
          (mem_image_of_mem _ (mem_of_mem_nhds hV))).trans hs
    exact (hclopen.eq_univ ⟨r, rfl⟩).ge (mem_univ s)
  have hall (r s) : (γ r).base = (γ s).base := by
    by_cases h : ∃ r, (γ r).base.val ∈ inner
    · obtain ⟨t, ht⟩ := h
      exact (key t ht r).trans (key t ht s).symm
    · push Not at h
      have hf : (range fun s ↦ (γ s).base).Finite := by
        refine (finite_range fun b ↦ (⟨tip b, .inr ⟨b, rfl⟩⟩ : Base I)).subset ?_
        rintro _ ⟨s, rfl⟩
        obtain ⟨b, hb⟩ := (γ s).base.property.resolve_left (h s)
        exact ⟨b, Subtype.ext hb.symm⟩
      exact subsingleton_of_finite (isPreconnected_range hγ) hf ⟨r, rfl⟩ ⟨s, rfl⟩
  have h := Layered.base_injective (hall 0 1)
  rwa [γ.source, γ.target] at h

/-- The space is not locally connected. -/
theorem not_locallyConnectedSpace (he : Function.Surjective e) (ho : ∀ p, o ≤ p) :
    ¬LocallyConnectedSpace (Space I e o) := by
  intro _
  have := (ample_full (I := I) (o := o) he).denseLayers
  obtain ⟨x, hx, -, hxs, -⟩ := (ample_full (I := I) (o := o) he).exists_mem ∅ countable_empty
    (fun _ ↦ zero) (1 / 2) ⟨by norm_num, by norm_num⟩ o
  have hxi : x ∈ inner := by
    rw [inner, mem_ofPred_eq, hxs]
    constructor <;> norm_num
  have hinner : IsOpen {z : Space I e o | z.base.val ∈ inner} :=
    isOpen_Ioo.preimage (continuous_heightRoot.comp (continuous_subtypeVal.comp
      Layered.continuous_base))
  obtain ⟨V, hV, hVo, hxV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
    ‹LocallyConnectedSpace (Space I e o)› ⟨⟨x, hx⟩⟩ _ (hinner.mem_nhds hxi)
  have hsub := subsingleton_of_inner
    (hVc.isPreconnected.image _ Layered.continuous_base.continuousOn)
    (by rintro _ ⟨t, ht, rfl⟩; exact hV ht)
  have hVx : V = {⟨⟨x, hx⟩⟩} := eq_singleton_iff_unique_mem.2 ⟨hxV, fun y hy ↦
    Layered.base_injective (hsub (mem_image_of_mem _ hy) (mem_image_of_mem _ hxV))⟩
  have := preconnectedSpace (I := I) (o := o) he ho
  have hu : V = univ := IsClopen.eq_univ ⟨hVx ▸ isClosed_singleton, hVo⟩ ⟨_, hxV⟩
  have h := (hVx ▸ hu.ge) (mem_univ (⟨⟨tip false, .inr ⟨false, rfl⟩⟩⟩ : Space I e o))
  have h' : tip false = x := congrArg (fun y : Space I e o ↦ y.base.val) h
  exact tip_notMem false (h' ▸ hxi)

omit [Preorder P] in
/-- The number of points if there are at most `𝔠` indices. -/
theorem mk_space (hI : Cardinal.mk I ≤ Cardinal.continuum) :
    Cardinal.mk (Space I e o) = Cardinal.continuum := by
  classical
  have hC : Cardinal.mk Cantor = Cardinal.continuum := by simp
  have hinj : Function.Injective fun x : Space I e o ↦ x.base.val := fun x y h ↦
    Layered.base_injective (Subtype.ext h)
  refine le_antisymm ((Cardinal.mk_le_of_injective hinj).trans (Rule.Point.mk_le (ρ := rule I)
    Cardinal.continuum_power_aleph0 hI hC.le hC.le (Cardinal.nat_lt_continuum 2).le)) ?_
  obtain ⟨i⟩ : Nonempty I := inferInstance
  obtain ⟨u, hu, -⟩ := exists_root (s := 1 / 2) ⟨by norm_num, by norm_num⟩ false zero
  have hi : height u ∈ Ioo (0 : ℝ) 1 := by rw [hu]; constructor <;> norm_num
  rw [← hC]
  refine Cardinal.mk_le_of_injective (f := fun c : Cantor ↦
    (⟨⟨fill (countable_singleton i) u fun _ ↦ c, .inl hi⟩⟩ : Space I e o)) fun c d h ↦ ?_
  have h' := congrArg (fun x : Space I e o ↦ val x.base.val i) h
  simpa only [val_fill_of_mem _ _ _ (mem_singleton i)] using h'

end Space

end HiddenCone

end TopologyByExample
