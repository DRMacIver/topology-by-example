/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoarseningGlobal
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# The globally coarsened Hilbert cube

Apply the moving fibre criterion to Pavlov's deformation. Its time coordinate can be
read off up to countably many possibilities in the image before the final collapse.
An unused row gives paths inside an arbitrary nonempty open subset.

Adapted from ThinContraction, written by Codex (OpenAI's AI model) under the direction
of Evgenii Pavlov. The generalisation and adaptation were written by Codex (OpenAI's AI
model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.CocountableOpens

/-- No arc embeds into any global cocountable coarsening. -/
theorem no_interval {X : Type*} [TopologicalSpace X] (f : I → CocountableOpens X) :
    ¬IsEmbedding f := by
  intro hf
  have hcard := Cardinal.mk_le_aleph0_iff.mpr (countable_of_embedding hf)
  change Cardinal.mk (Icc (0 : ℝ) 1) ≤ Cardinal.aleph0 at hcard
  rw [Cardinal.mk_Icc_real zero_lt_one] at hcard
  exact (not_le.mpr Cardinal.aleph0_lt_continuum) hcard

namespace Hilbert

/-- The Hilbert cube in countable array coordinates. -/
abbrev Cube := ℕ → ℕ → I

/-- The same arrays with only the empty and cocountable open sets retained. -/
abbrev Space := CocountableOpens Cube

private noncomputable def a (t : I) (i : ℕ) : ℝ :=
  (1 - t.val) * max 0 (1 - (i + 1 : ℝ) * t.val)

private noncomputable def b (t : I) : ℝ := t.val * (1 - t.val)

private def prev (x : Cube) (i : ℕ) : ℕ → I
  | 0 => 1
  | j + 1 => x i j

private noncomputable def shrink (t : I) (x : Cube) : Cube := fun i j ↦
  ⟨a t i * (x i j).val + b t * (prev x i j).val, by
    have ht := t.prop.1
    have ht' := sub_nonneg.mpr t.prop.2
    have ha : 0 ≤ a t i := mul_nonneg ht' (le_max_left _ _)
    have hb : 0 ≤ b t := mul_nonneg ht ht'
    have h₁ : a t i ≤ 1 - t.val := mul_le_of_le_one_right ht'
      (max_le zero_le_one (sub_le_self _ (mul_nonneg (by positivity) ht)))
    have h₂ : b t ≤ t.val := mul_le_of_le_one_right ht (sub_le_self _ ht)
    exact ⟨add_nonneg (mul_nonneg ha (x i j).prop.1) (mul_nonneg hb (prev x i j).prop.1),
      (add_le_add ((mul_le_of_le_one_right ha (x i j).prop.2).trans h₁)
        ((mul_le_of_le_one_right hb (prev x i j).prop.2).trans h₂)).trans (by simp)⟩⟩

private theorem shrink_zero (x : Cube) : shrink 0 x = x := by
  ext i j
  simp [shrink, a, b]

private theorem shrink_one (x : Cube) : shrink 1 x = 0 := by
  ext i j
  simp [shrink, a, b]

private theorem shrink_continuous : Continuous (fun p : I × Cube ↦ shrink p.1 p.2) := by
  refine continuous_pi fun i ↦ continuous_pi fun j ↦ ?_
  cases j <;> unfold shrink a b <;> simp only [prev] <;> fun_prop

private theorem shrink_injective {t : I} (ht : t ≠ 1) : Function.Injective (shrink t) := by
  intro x y h
  by_cases h0 : t = 0
  · simpa [h0, shrink_zero] using h
  have ht₀ : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun e ↦ h0 (Subtype.ext e.symm))
  have ht₁ : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun e ↦ ht (Subtype.ext e))
  have hb : b t ≠ 0 := (mul_pos ht₀ (sub_pos.mpr ht₁)).ne'
  have eq (i j : ℕ) : a t i * (x i j).val + b t * (prev x i j).val =
      a t i * (y i j).val + b t * (prev y i j).val :=
    congrArg Subtype.val (congrFun (congrFun h i) j)
  funext i j
  by_cases ha : a t i = 0
  · have e := eq i (j + 1)
    simp only [ha, zero_mul, zero_add, prev] at e
    exact Subtype.ext (mul_left_cancel₀ hb e)
  induction j with
  | zero => exact Subtype.ext (mul_left_cancel₀ ha (add_right_cancel (eq i 0)))
  | succ j ih =>
    have e := eq i (j + 1)
    simp only [prev, ih] at e
    exact Subtype.ext (mul_left_cancel₀ ha (add_right_cancel e))

private theorem marker (t : I) (ht : t ≠ 0) (x : Cube) :
    ∃ i, (shrink t x i 0).val = b t := by
  have ht₀ : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun e ↦ ht (Subtype.ext e.symm))
  obtain ⟨i, hi⟩ := exists_nat_one_div_lt ht₀
  have hi' : 1 ≤ (i + 1 : ℝ) * t.val := by
    rw [mul_comm]
    exact ((div_lt_iff₀ (by positivity : (0 : ℝ) < i + 1)).mp hi).le
  exact ⟨i, by simp [shrink, prev, a, max_eq_left (sub_nonpos.mpr hi')]⟩

private theorem times_countable (r : ℝ) : {t : I | r = b t}.Countable := by
  rcases ({t : I | r = b t}).eq_empty_or_nonempty with e | ⟨s, hs⟩
  · rw [e]
    exact countable_empty
  refine ((countable_singleton (1 - s.val)).insert s.val).preimage Subtype.val_injective
    |>.mono ?_
  intro t ht
  have e : s.val * (1 - s.val) = t.val * (1 - t.val) :=
    (show r = b s from hs).symm.trans ht
  have he : (t.val - s.val) * (t.val - (1 - s.val)) = 0 := by nlinarith
  exact (mul_eq_zero.mp he).imp sub_eq_zero.mp sub_eq_zero.mp

private theorem forbidden_countable {K : Set Cube} (hk : K.Countable) :
    {x : Cube | ∃ t : I, t ≠ 1 ∧ shrink t x ∈ K}.Countable := by
  let T := insert (0 : I) (⋃ y ∈ K, ⋃ i : ℕ, {t : I | (y i 0).val = b t})
  have ht : T.Countable := (hk.biUnion fun y _ ↦ countable_iUnion fun i ↦
    times_countable (y i 0).val).insert _
  refine (ht.biUnion (t := fun t _ ↦ {x : Cube | t ≠ 1 ∧ shrink t x ∈ K}) ?_).mono ?_
  · intro t _
    by_cases h : t = 1
    · simp [h]
    exact (hk.preimage (shrink_injective h)).mono fun _ hx ↦ hx.2
  rintro x ⟨t, ht, h⟩
  refine mem_iUnion₂.mpr ⟨t, ?_, ht, h⟩
  by_cases h0 : t = 0
  · exact Or.inl h0
  obtain ⟨i, hi⟩ := marker t h0 x
  exact Or.inr (mem_iUnion₂.mpr ⟨_, h, mem_iUnion.mpr ⟨i, hi⟩⟩)

private theorem continuous_shrink :
    Continuous (fun p : I × Space ↦ of (shrink p.1 p.2.val)) := by
  refine continuous_family (H := shrink) shrink_continuous fun y ↦ ?_
  refine (forbidden_countable (countable_singleton y)).mono ?_
  rintro x ⟨t, ht, z, hz⟩
  refine ⟨t, fun h ↦ hz ?_, ht⟩
  rw [← ht, h, shrink_one, shrink_one]

/-- Pavlov's contraction, continuous by the countable moving fibre criterion. -/
theorem contractible : ContractibleSpace Space := by
  apply (contractible_iff_id_nullhomotopic _).mpr
  exact ⟨of 0, ⟨⟨⟨_, continuous_shrink⟩, fun x ↦ congrArg of (shrink_zero x.val),
    fun x ↦ congrArg of (shrink_one x.val)⟩⟩⟩

/-- In an ordinary open neighbourhood we may vary one sufficiently high row freely. -/
private theorem free_row {U : Set Cube} (ho : IsOpen U) {x : Cube} (hx : x ∈ U) :
    ∃ i : ℕ, ∀ r : ℕ → I, Function.update x i r ∈ U := by
  by_contra! h
  choose r hr using h
  have ht : Tendsto (fun i ↦ Function.update x i (r i)) atTop (𝓝 x) := by
    refine tendsto_pi_nhds.mpr fun j ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop j] with i hi
    exact (Function.update_of_ne hi.ne _ _).symm
  obtain ⟨i, hi⟩ := (ht.eventually (ho.mem_nhds hx)).exists
  exact hr i hi

/-- Select one row different from every row in every forbidden array. -/
private theorem fresh_row {K : Set Cube} (hc : K.Countable) :
    ∃ r : ℕ → I, ∀ x : Cube, ∀ i, x i = r → x ∉ K := by
  let B := ⋃ x ∈ K, range x
  have hb : B.Countable := hc.biUnion fun x _ ↦ countable_range x
  have h : B ≠ univ := by
    intro he
    rw [he] at hb
    have := countable_univ_iff.mp hb
    have hi : Function.Injective (fun t : I ↦ fun _ : ℕ ↦ t) :=
      fun _ _ e ↦ congrFun e 0
    have hcard := Cardinal.mk_le_aleph0_iff.mpr hi.countable
    change Cardinal.mk (Icc (0 : ℝ) 1) ≤ Cardinal.aleph0 at hcard
    rw [Cardinal.mk_Icc_real zero_lt_one] at hcard
    exact (not_le.mpr Cardinal.aleph0_lt_continuum) hcard
  obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem B).mp h
  exact ⟨r, fun x i he hx ↦ hr (mem_iUnion₂.mpr ⟨x, hx, i, he⟩)⟩

/-- Every nonempty open subset of the globally coarsened Hilbert cube is path connected. -/
theorem path_connected {U : Set Space} (ho : IsOpen U) (hn : U.Nonempty) :
    IsPathConnected U := by
  have : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  obtain ⟨r, hr⟩ := fresh_row (K := (of ⁻¹' U)ᶜ) ((ho.2 hn).preimage of.injective)
  let z : Cube := fun _ ↦ r
  have safe (x : Cube) (i : ℕ) (h : x i = r) : of x ∈ U := by
    by_contra h'
    exact hr x i h h'
  refine ⟨of z, safe z 0 rfl, ?_⟩
  intro y hy
  let x := of.symm y
  obtain ⟨i, hi⟩ := free_row ho.1 (x := x) hy
  have first : JoinedIn U (of z) (of (Function.update x i r)) := by
    let f : Cube → Space := fun a ↦ of (Function.update a i r)
    have hf : Continuous f := continuous_of.comp (continuous_id.update i continuous_const)
    have h := ((joinedIn_univ.mpr (PathConnectedSpace.joined z x)).map
      hf.continuousOn).mono (V := U) (by
        rintro _ ⟨a, _, rfl⟩
        exact safe _ i (Function.update_self _ _ _))
    have he : f z = of z := congrArg of (Function.update_eq_self i z)
    rwa [he] at h
  have second : JoinedIn U (of (Function.update x i r)) y := by
    let g : (ℕ → I) → Space := fun a ↦ of (Function.update x i a)
    have hg : Continuous g := continuous_of.comp (continuous_const.update i continuous_id)
    have h := ((joinedIn_univ.mpr (PathConnectedSpace.joined r (x i))).map
      hg.continuousOn).mono (V := U) (by
        rintro _ ⟨a, _, rfl⟩
        exact hi a)
    have he : g (x i) = y := congrArg of (Function.update_eq_self i x)
    rwa [he] at h
  exact first.trans second

/-- Local path connectedness in the coarsened topology. -/
theorem locally_path : LocallyPathConnectedSpace Space := by
  constructor
  intro x
  rw [hasBasis_self]
  intro S hS
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hS
  exact ⟨U, ho.mem_nhds hx, path_connected ho ⟨x, hx⟩, hu⟩

/-- Even the whole space, despite its local paths, contains no arc. -/
theorem not_arc : ¬ArcConnectedSpace Space := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_arc (of 0) (of 1) (of.injective.ne zero_ne_one)
  exact no_interval p hp

/-- Nonempty open sets of the globally coarsened Hilbert cube have at least two points. -/
theorem nontrivial_open {U : Set Space} (ho : IsOpen U) (hn : U.Nonempty) : U.Nontrivial := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨i, hi⟩ := free_row ho.1 (x := x.val) hx
  refine ⟨_, hi 0, _, hi 1, fun e ↦ ?_⟩
  have h := congrFun (congrFun (of.injective e) i) 0
  simp at h

/-- No nonempty open set in the globally coarsened Hilbert cube is arc connected. -/
theorem not_arc_open {U : Set Space} (ho : IsOpen U) (hn : U.Nonempty) :
    ¬ArcConnectedSpace U := by
  intro ha
  obtain ⟨x, hx, y, hy, hxy⟩ := nontrivial_open ho hn
  obtain ⟨p, hp⟩ := ha.exists_arc ⟨x, hx⟩ ⟨y, hy⟩ (fun h ↦ hxy (congrArg Subtype.val h))
  exact no_interval _ (IsEmbedding.subtypeVal.comp hp)

/-- There are no arc-connected open neighbourhoods of the zero array. -/
theorem not_local : ¬ LocallyArcConnectedSpace Space := by
  intro h
  obtain ⟨U, ho, hx, _, ha⟩ := h.exists_open (of 0) univ isOpen_univ (mem_univ _)
  exact not_arc_open ho ⟨_, hx⟩ ha

/-- The globally coarsened cube gives all four path versus arc conclusions together. -/
theorem properties :
    UniqueSequentialLimitsSpace Space ∧ ContractibleSpace Space ∧ SimplyConnectedSpace Space ∧
      PathConnectedSpace Space ∧ LocallyPathConnectedSpace Space ∧
      ¬ArcConnectedSpace Space ∧ ¬LocallyArcConnectedSpace Space := by
  have := kcSpace_of_t2Space (X := Cube)
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := Cube)
  have : ContractibleSpace Space := contractible
  have : SimplyConnectedSpace Space := SimplyConnectedSpace.ofContractible _
  exact ⟨uniqueSequentialLimits, contractible, this, inferInstance,
    locally_path, not_arc, not_local⟩

end Hilbert

end TopologyByExample.CocountableOpens
