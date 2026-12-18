/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A contractible interval cube with no arcs

Keep only ordinary open subsets of the Hilbert cube with countable
complement, together with the empty set. A sequence missing an ordinary
neighbourhood infinitely often has a subsequence converging off that
neighbourhood. Removing this subsequence and its limit shows that no new
sequential limits appear. An embedded arc is impossible since its open
neighbourhoods would all be cocountable.

To get a contraction in the coarser topology we use an ordinary contraction
whose restriction to times before 1 has countable fibres. Indeed, along
a closed time interval the inputs that meet a closed countable forbidden
set form a closed set by compactness and a countable set by the fibre
bound, provided the final collapse is excluded or avoids the forbidden set.

View a point as an array with rows indexed by natural numbers. At positive
times the high rows shift one place to the right and display a marker in
the first column. The marker determines time up to two choices. At fixed
time each row can be recovered, either by undoing the shift or recursively
from left to right.

Local path connectedness uses a different feature of the array. Choose
a row absent from every forbidden array. From any point in an open set
one can freely vary a sufficiently high row, so insert the chosen row
there. Keeping this row fixed gives a path to the constant array without
ever meeting a forbidden point.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.ThinContraction

open FrontierMined

private abbrev Cube := ℕ → ℕ → I

private def Space := Cube

private def of : Cube ≃ Space := Equiv.refl _

private instance : TopologicalSpace Space where
  IsOpen U := IsOpen (of ⁻¹' U) ∧ (U.Nonempty → Uᶜ.Countable)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, ?_⟩
    rintro ⟨x, hx, hy⟩
    rw [compl_inter]
    exact (hu.2 ⟨x, hx⟩).union (hv.2 ⟨x, hy⟩)
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro ⟨x, U, hu, hx⟩
      exact ((hs U hu).2 ⟨x, hx⟩).mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu))

private theorem continuous_of : Continuous of := continuous_def.mpr fun _ h ↦ h.1
private theorem lift_sequence {u : ℕ → Space} {x : Space} (h : Tendsto u atTop (𝓝 x)) :
    Tendsto (of.symm ∘ u) atTop (𝓝 (of.symm x)) := by
  rw [tendsto_nhds]
  intro U ho hx
  by_contra hn
  have hfreq : ∃ᶠ n in atTop, of.symm (u n) ∈ Uᶜ := not_eventually.mp hn
  obtain ⟨φ, hφ, hf⟩ := frequently_iff_seq_forall.mp hfreq
  obtain ⟨a, ψ, hψ, ht⟩ := CompactSpace.tendsto_subseq (of.symm ∘ u ∘ φ)
  let v := (of.symm ∘ u ∘ φ) ∘ ψ
  let K := insert a (range v)
  have hsub : K ⊆ Uᶜ := insert_subset
    (ho.isClosed_compl.mem_of_tendsto ht (Eventually.of_forall fun n ↦ hf (ψ n)))
    (range_subset_iff.mpr fun n ↦ hf (ψ n))
  have hv : IsOpen (of.symm ⁻¹' Kᶜ) := by
    constructor
    · exact ht.isCompact_insert_range.isClosed.isOpen_compl
    · intro _
      rw [← preimage_compl, compl_compl]
      exact ((countable_range v).insert a).preimage of.symm.injective
  have hm : x ∈ of.symm ⁻¹' Kᶜ := fun hk ↦ hsub hk hx
  obtain ⟨n, hn⟩ := ((h.comp (hφ.comp hψ.tendsto_atTop)).eventually (hv.mem_nhds hm)).exists
  exact hn (mem_insert_of_mem a (mem_range_self (f := v) n))

private theorem unique : UniqueSequentialLimitsSpace Space :=
  ⟨fun hx hy ↦ of.symm.injective (tendsto_nhds_unique (lift_sequence hx) (lift_sequence hy))⟩

private theorem no_arcs {X : Type} [TopologicalSpace X] {f : X → Space}
    (he : IsEmbedding f) {x y : X} (hn : x ≠ y) : ¬ ArcConnectedSpace X := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_arc x y hn
  let U := {x : I | (x : ℝ) < 1 / 2}
  have hu : IsOpen U := isOpen_lt continuous_subtypeVal continuous_const
  obtain ⟨V, hv, e⟩ := (he.comp hp).isInducing.isOpen_iff.mp hu
  have hx : (f ∘ p) 0 ∈ V := by
    change 0 ∈ (f ∘ p) ⁻¹' V
    rw [e]
    exact (by norm_num : (0 : ℝ) < 1 / 2)
  have hc : Uᶜ.Countable := by
    rw [← e, ← preimage_compl]
    exact (hv.2 ⟨_, hx⟩).preimage (he.comp hp).injective
  have hsub : Icc (1 / 2 : ℝ) 1 ⊆ Subtype.val '' Uᶜ := fun t ht ↦
    ⟨⟨t, (by norm_num : (0 : ℝ) ≤ 1 / 2).trans ht.1, ht.2⟩, not_lt.mpr ht.1, rfl⟩
  have hcard := Cardinal.mk_le_aleph0_iff.mpr ((hc.image Subtype.val).mono hsub).to_subtype
  rw [Cardinal.mk_Icc_real (by norm_num : (1 / 2 : ℝ) < 1)] at hcard
  exact (not_le.mpr Cardinal.aleph0_lt_continuum) hcard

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
    Continuous (fun p : I × Space ↦ of (shrink p.1 (of.symm p.2))) := by
  refine continuous_iff_continuousAt.mpr ?_
  rintro ⟨t, x⟩
  apply tendsto_nhds.mpr
  intro U hu hx
  let K := (of ⁻¹' U)ᶜ
  have hk : IsClosed K := hu.1.isClosed_compl
  have hkc : K.Countable := (hu.2 ⟨_, hx⟩).preimage of.injective
  have hall : ∀ s ∈ ({t} : Set I), shrink s (of.symm x) ∉ K := by
    rintro _ rfl
    exact fun h ↦ h hx
  have ho : IsOpen {s : I | shrink s (of.symm x) ∉ K} :=
    hk.isOpen_compl.preimage (shrink_continuous.comp (continuous_id.prodMk continuous_const))
  obtain ⟨T, hT, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    (ho.mem_nhds (hall t rfl))
  let B := Prod.snd '' ((Prod.fst ⁻¹' T) ∩
    ((fun p : I × Cube ↦ shrink p.1 p.2) ⁻¹' K))
  have hb : IsClosed B := isClosedMap_snd_of_compactSpace _
    ((hc.preimage continuous_fst).inter (hk.preimage shrink_continuous))
  have hbc : B.Countable := by
    refine (forbidden_countable hkc).mono ?_
    rintro _ ⟨⟨s, y⟩, ⟨ht, hy⟩, rfl⟩
    refine ⟨s, fun e ↦ (hs ht) ?_, hy⟩
    change shrink s y ∈ K at hy
    change shrink s (of.symm x) ∈ K
    simpa [e, shrink_one] using hy
  have hv : IsOpen (of.symm ⁻¹' Bᶜ) := by
    refine ⟨hb.isOpen_compl, fun _ ↦ ?_⟩
    rw [← preimage_compl, compl_compl]
    exact hbc.preimage of.symm.injective
  have hm : x ∈ of.symm ⁻¹' Bᶜ := by
    rintro ⟨⟨s, y⟩, ⟨ht, hy⟩, he⟩
    exact (hs ht) ((show y = of.symm x from he) ▸ hy)
  filter_upwards [continuous_fst.continuousAt hT, continuous_snd.continuousAt (hv.mem_nhds hm)]
    with p hp hq
  by_contra h
  exact hq ⟨(p.1, of.symm p.2), ⟨hp, h⟩, rfl⟩

private theorem contractible : ContractibleSpace Space := by
  apply (contractible_iff_id_nullhomotopic _).mpr
  exact ⟨of 0, ⟨⟨⟨_, continuous_shrink⟩, fun x ↦ congrArg of (shrink_zero (of.symm x)),
    fun x ↦ congrArg of (shrink_one (of.symm x))⟩⟩⟩

private theorem not_arc : ¬ ArcConnectedSpace Space :=
  no_arcs (IsEmbedding.id : IsEmbedding (id : Space → Space))
    (x := of 0) (y := of 1) (of.injective.ne zero_ne_one)

/-- TBE-OP-11223. A path-connected space with unique sequential limits and no arcs. -/
public theorem op11223 : Curated100Frontier11223 := by
  have := contractible
  exact ⟨Space, inferInstance, inferInstance, unique, not_arc⟩

/-- TBE-OP-11224. The same example is simply connected. -/
public theorem op11224 : Curated100Frontier11224 := by
  have := contractible
  exact ⟨Space, inferInstance, inferInstance, unique, not_arc⟩

/-- TBE-OP-11225. The high-row shift supplies a continuous contraction. -/
public theorem op11225 : Curated100Frontier11225 :=
  ⟨Space, inferInstance, contractible, unique, not_arc⟩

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

private theorem path_connected {U : Set Space} (ho : IsOpen U) (hn : U.Nonempty) :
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

private theorem locally_path : LocallyPathConnectedSpace Space := by
  constructor
  intro x
  rw [hasBasis_self]
  intro S hS
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hS
  exact ⟨U, ho.mem_nhds hx, path_connected ho ⟨x, hx⟩, hu⟩

private theorem not_local : ¬ LocallyArcConnectedSpace Space := by
  intro h
  obtain ⟨U, ho, hx, _, ha⟩ := h.exists_open (of 0) univ isOpen_univ (mem_univ _)
  obtain ⟨i, hi⟩ := free_row ho.1 (x := 0) hx
  let y : U := ⟨of (Function.update (0 : Cube) i 1), hi 1⟩
  let x : U := ⟨of 0, hx⟩
  have hn : x ≠ y := by
    intro hxy
    have eq : (0 : Cube) = Function.update (0 : Cube) i 1 :=
      of.injective (congrArg Subtype.val hxy)
    have h := congrFun (congrFun eq i) 0
    simp at h
  exact no_arcs IsEmbedding.subtypeVal hn ha

/-- TBE-OP-11226. Every nonempty open set is path connected but contains no arc. -/
public theorem op11226 : Curated100Frontier11226 :=
  ⟨Space, inferInstance, locally_path, unique, not_local⟩

assert_standard_axioms op11223
assert_standard_axioms op11224
assert_standard_axioms op11225
assert_standard_axioms op11226

end TopologyByExample.OpenProblems.Solutions.ThinContraction
