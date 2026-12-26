/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Theorems.NormalClosedPartitions
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.Instances.ENNReal.Lemmas

/-!
# A fibre of the Stone–Čech compactification of countably many half-lines

Let `Y` be the sum of countably many closed half-lines and let `u` be a free ultrafilter on the
natural numbers. The projection to the indices and the coordinate extend to continuous maps from
`βY` to `βℕ` and to `[0, ∞]`. Let `X` be the set of all points of `βY` over `u` with finite
coordinate. The coordinate is an unbounded continuous function on `X`.

The points of `X` in the closure of the intervals `[0, m]` form a continuum, and `X` is the union
of these continua. By Sierpiński's theorem `X` has no partition into countably many, but at least
two, nonempty closed sets.

For a continuous function `φ` on `X` we take a continuous extension `F` to the points with finite
coordinate, and truncate the functions `n F(n, t)` to values in `[-1, 1]`. Their extension to `βY`
has the value `1` where `φ` is positive and the value `-1` where `φ` is negative. So `X` is an
F-space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped NNReal ENNReal

namespace TopologyByExample.OpenProblems.Resolved.HalfLineFibre

/-- The sum of countably many half-lines. -/
private abbrev Y : Type := ℕ × ℝ≥0

private abbrev B : Type := StoneCech Y

private abbrev ι : Y → B := stoneCechUnit

private theorem continuous_index : Continuous fun y : Y ↦ (pure y.1 : Ultrafilter ℕ) :=
  continuous_of_discreteTopology.comp continuous_fst

private noncomputable def index : B → Ultrafilter ℕ := stoneCechExtend continuous_index

private theorem index_unit (y : Y) : index (ι y) = pure y.1 :=
  stoneCechExtend_stoneCechUnit continuous_index y

private theorem continuous_index' : Continuous index := continuous_stoneCechExtend continuous_index

private theorem continuous_coord : Continuous fun y : Y ↦ (y.2 : ℝ≥0∞) :=
  ENNReal.continuous_coe.comp continuous_snd

private noncomputable def coord : B → ℝ≥0∞ := stoneCechExtend continuous_coord

private theorem coord_unit (y : Y) : coord (ι y) = y.2 :=
  stoneCechExtend_stoneCechUnit continuous_coord y

private theorem continuous_coord' : Continuous coord := continuous_stoneCechExtend continuous_coord

/-- The points with finite coordinate. -/
private abbrev Z : Type := {x : B // coord x ≠ ∞}

private theorem isOpen_finite : IsOpen {x : B | coord x ≠ ∞} :=
  isClosed_singleton.isOpen_compl.preimage continuous_coord'

private theorem sigmaCompact : SigmaCompactSpace Z := by
  refine ⟨⟨fun m : ℕ ↦ {z | coord z.val ≤ m}, fun m ↦ ?_, eq_univ_of_forall fun z ↦ ?_⟩⟩
  · rw [Subtype.isCompact_iff]
    have h : Subtype.val '' {z : Z | coord z.val ≤ m} = {x | coord x ≤ m} := by
      ext x
      refine ⟨?_, fun hx ↦ ⟨⟨x, (lt_of_le_of_lt hx (ENNReal.natCast_lt_top m)).ne⟩, hx, rfl⟩⟩
      rintro ⟨z, hz, rfl⟩
      exact hz
    rw [h]
    exact (isClosed_Iic.preimage continuous_coord').isCompact
  · obtain ⟨m, hm⟩ := ENNReal.exists_nat_gt z.property
    exact mem_iUnion.2 ⟨m, hm.le⟩

private theorem normalSpace : NormalSpace Z := by
  have := sigmaCompact
  infer_instance

variable (u : Ultrafilter ℕ)

private abbrev fibre : Set Z := {z | index z.val = u}

/-- The points with finite coordinate over a given ultrafilter. -/
private abbrev X : Type := fibre u

private theorem isClosed_fibre : IsClosed (fibre u) :=
  isClosed_singleton.preimage (continuous_index'.comp continuous_subtypeVal)

/-- Properties that hold near a point of the fibre hold for a point of the half-lines with index in
a given set of the ultrafilter. -/
private theorem exists_near {x : B} (hx : index x = u) {S : Set ℕ} (hS : S ∈ u) {p : B → Prop}
    (hp : ∀ᶠ y in 𝓝 x, p y) : ∃ y : Y, y.1 ∈ S ∧ p (ι y) := by
  have h1 : ∀ᶠ y in 𝓝 x, S ∈ index y :=
    continuous_index'.continuousAt ((ultrafilter_isOpen_basic S).mem_nhds (hx ▸ hS))
  obtain ⟨V, hV, ho, hm⟩ := mem_nhds_iff.1 (h1.and hp)
  obtain ⟨y, hy⟩ := denseRange_stoneCechUnit.exists_mem_open ho ⟨x, hm⟩
  have h2 := hV hy
  refine ⟨y, ?_, h2.2⟩
  have h3 := h2.1
  rw [index_unit] at h3
  exact Ultrafilter.mem_pure.1 h3

/-! ### The F-space property -/

variable {u}

private theorem fSpace (hu : ∀ n, u ≠ pure n) : FSpace (X u) := by
  have := normalSpace
  refine ⟨fun f g hfg ↦ ?_⟩
  let φ : C(X u, ℝ) := ⟨fun x ↦ |f x| - |g x|, by fun_prop⟩
  obtain ⟨F, hF⟩ := φ.exists_restrict_eq (isClosed_fibre u)
  have hF' (x : X u) : F x.val = φ x := DFunLike.congr_fun hF x
  let j : Y → Z := fun y ↦ ⟨ι y, by rw [coord_unit]; exact ENNReal.coe_ne_top⟩
  have hj : Continuous j := continuous_stoneCechUnit.subtype_mk _
  let q : Y → Icc (-1 : ℝ) 1 := fun y ↦ projIcc (-1) 1 (by norm_num) (y.1 * F (j y))
  have hq : Continuous q := continuous_projIcc.comp
    ((continuous_of_discreteTopology.comp continuous_fst).mul (F.continuous.comp hj))
  let Q : B → Icc (-1 : ℝ) 1 := stoneCechExtend hq
  have hQ : Continuous Q := continuous_stoneCechExtend hq
  have hQι (y : Y) : Q (ι y) = q y := stoneCechExtend_stoneCechUnit hq y
  have hlarge (k : ℕ) : Ici k ∈ u := by
    by_contra h
    have h1 : (Iio k) ∈ u := by
      have := Ultrafilter.compl_mem_iff_notMem.2 h
      rwa [compl_Ici] at this
    obtain ⟨n, -, hn⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_Iio k) h1
    exact hu n hn
  have key (x : X u) (c : ℝ) (e : Icc (-1 : ℝ) 1) (O : Set ℝ) (hO : IsOpen O) (hx : φ x ∈ O)
      (h : ∀ k : ℕ, c ≤ k → ∀ t ∈ O, projIcc (-1) 1 (by norm_num) ((k : ℝ) * t) = e) :
      Q x.val.val = e := by
    by_contra hne
    have h1 : ∀ᶠ y in 𝓝 x.val.val, Q y ≠ e :=
      hQ.continuousAt (isClosed_singleton.isOpen_compl.mem_nhds hne)
    have h2 : ∀ᶠ y in 𝓝 x.val.val, ∃ hy : coord y ≠ ∞, F ⟨y, hy⟩ ∈ O := by
      have h3 : F ⁻¹' O ∈ 𝓝 x.val := (hO.preimage F.continuous).mem_nhds (by
        change F x.val ∈ O
        rw [hF']
        exact hx)
      have h4 := (isOpen_finite.isOpenMap_subtypeVal).image_mem_nhds h3
      filter_upwards [h4]
      rintro _ ⟨z, hz, rfl⟩
      exact ⟨z.property, hz⟩
    obtain ⟨k, hk⟩ := exists_nat_ge c
    obtain ⟨y, hyk, hy1, hy, hyO⟩ := exists_near u x.property (hlarge k) (h1.and h2)
    refine hy1 ((hQι y).trans (h y.1 (hk.trans (Nat.cast_le.2 hyk)) _ hyO))
  have hpos (x : X u) (hx : f x ≠ 0) : Q x.val.val = ⟨1, by norm_num⟩ := by
    have hg : g x = 0 := by
      by_contra hg
      exact disjoint_left.1 hfg hx hg
    have h0 : 0 < φ x := by
      change 0 < |f x| - |g x|
      rw [hg, abs_zero, sub_zero]
      exact abs_pos.2 hx
    refine key x (φ x / 2)⁻¹ _ (Ioi (φ x / 2)) isOpen_Ioi (half_lt_self h0) fun k hk t ht ↦ ?_
    refine projIcc_of_right_le _ ?_
    have h1 := (inv_le_iff_one_le_mul₀ (half_pos h0)).1 hk
    exact h1.trans (mul_le_mul_of_nonneg_left (le_of_lt ht) (Nat.cast_nonneg k))
  have hneg (x : X u) (hx : g x ≠ 0) : Q x.val.val = ⟨-1, by norm_num⟩ := by
    have hf : f x = 0 := by
      by_contra hf
      exact disjoint_left.1 hfg hf hx
    have h0 : 0 < -φ x := by
      change 0 < -(|f x| - |g x|)
      rw [hf, abs_zero, zero_sub, neg_neg]
      exact abs_pos.2 hx
    refine key x (-φ x / 2)⁻¹ _ (Iio (φ x / 2)) isOpen_Iio ?_ fun k hk t ht ↦ ?_
    · change φ x < φ x / 2
      linarith
    refine projIcc_of_le_left _ ?_
    have h1 := (inv_le_iff_one_le_mul₀ (half_pos h0)).1 hk
    have h2 : (k : ℝ) * t ≤ k * (φ x / 2) :=
      mul_le_mul_of_nonneg_left (le_of_lt ht) (Nat.cast_nonneg k)
    linarith
  have hc : Continuous fun x : X u ↦ Q x.val.val :=
    hQ.comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have h1 : closure {x | f x ≠ 0} ⊆ (fun x : X u ↦ Q x.val.val) ⁻¹' {⟨1, by norm_num⟩} :=
    closure_minimal (fun x hx ↦ hpos x hx) (isClosed_singleton.preimage hc)
  have h2 : closure {x | g x ≠ 0} ⊆ (fun x : X u ↦ Q x.val.val) ⁻¹' {⟨-1, by norm_num⟩} :=
    closure_minimal (fun x hx ↦ hneg x hx) (isClosed_singleton.preimage hc)
  refine Disjoint.mono h1 h2 (Disjoint.preimage _ (disjoint_singleton.2 fun h ↦ ?_))
  have := congrArg Subtype.val h
  norm_num at this

/-! ### The coordinate -/

/-- The limit along the ultrafilter of a sequence with bounded coordinates. -/
private theorem exists_limit (u : Ultrafilter ℕ) (t : ℕ → ℝ≥0) {m : ℝ≥0} (ht : ∀ n, t n ≤ m) :
    ∃ x : X u, Tendsto (fun n ↦ ι (n, t n)) u (𝓝 x.val.val) ∧ coord x.val.val ≤ m := by
  have h1 : Tendsto (fun n ↦ ι (n, t n)) u (𝓝 (u.map fun n ↦ ι (n, t n)).lim) :=
    Ultrafilter.le_nhds_lim _
  set x := (u.map fun n ↦ ι (n, t n)).lim
  have h2 : index x = u := by
    have h3 := (continuous_index'.tendsto x).comp h1
    have h4 : Tendsto (fun n : ℕ ↦ (pure n : Ultrafilter ℕ)) u (𝓝 (index x)) :=
      h3.congr fun n ↦ index_unit _
    exact tendsto_nhds_unique h4 (Ultrafilter.tendsto_pure_self u)
  have h5 : coord x ≤ m := isClosed_Iic.mem_of_tendsto
    ((continuous_coord'.tendsto x).comp h1) (Eventually.of_forall fun n ↦ by
      change coord (ι (n, t n)) ≤ m
      rw [coord_unit]
      exact ENNReal.coe_le_coe.2 (ht n))
  exact ⟨⟨⟨x, (h5.trans_lt ENNReal.coe_lt_top).ne⟩, h2⟩, h1, h5⟩

private theorem not_pseudocompactSpace (u : Ultrafilter ℕ) : ¬PseudocompactSpace (X u) := by
  intro h
  have hc : Continuous fun x : X u ↦ (coord x.val.val).toReal := by
    refine ENNReal.continuousOn_toReal.comp_continuous (continuous_coord'.comp
      (continuous_subtypeVal.comp continuous_subtypeVal)) fun x ↦ x.val.property
  obtain ⟨M, hM⟩ := (h.bddAbove_and_bddBelow_range ⟨_, hc⟩).1
  obtain ⟨m, hm⟩ := exists_nat_gt M
  obtain ⟨x, hx, -⟩ := exists_limit u (fun _ ↦ (m : ℝ≥0)) fun _ ↦ le_rfl
  have h1 : coord x.val.val = (m : ℝ≥0) :=
    tendsto_nhds_unique ((continuous_coord'.tendsto _).comp hx)
      (tendsto_const_nhds.congr fun n ↦ (coord_unit (n, (m : ℝ≥0))).symm)
  have h2 := hM (mem_range_self x)
  change (coord x.val.val).toReal ≤ M at h2
  rw [h1, ENNReal.coe_toReal, NNReal.coe_natCast] at h2
  exact hm.not_ge h2

/-! ### Countable closed partitions -/

/-- The half-lines cut off at `m`. -/
private def cut (m : ℕ) : Set Y := {y | y.2 ≤ m}

/-- The points of the fibre in the closure of the half-lines cut off at `m`. -/
private def piece (u : Ultrafilter ℕ) (m : ℕ) : Set (X u) :=
  {x | x.val.val ∈ closure (ι '' cut m)}

private theorem mem_piece {m : ℕ} {x : X u} (h : coord x.val.val < m) : x ∈ piece u m := by
  refine mem_closure_iff_nhds.2 fun V hV ↦ ?_
  have h1 : ∀ᶠ y in 𝓝 x.val.val, coord y < m :=
    continuous_coord'.continuousAt (isOpen_Iio.mem_nhds h)
  obtain ⟨y, -, hy1, hy2⟩ := exists_near u x.property univ_mem (h1.and hV)
  refine ⟨ι y, hy2, y, ?_, rfl⟩
  rw [coord_unit] at hy1
  exact_mod_cast hy1.le

private theorem coord_le {m : ℕ} {x : X u} (h : x ∈ piece u m) : coord x.val.val ≤ m := by
  refine closure_minimal ?_ (isClosed_Iic.preimage continuous_coord') h
  rintro _ ⟨y, hy, rfl⟩
  change coord (ι y) ≤ m
  rw [coord_unit]
  exact_mod_cast hy

private theorem isCompact_piece (m : ℕ) : IsCompact (piece u m) := by
  have h1 : IsCompact ({x | index x = u} ∩ closure (ι '' cut m)) :=
    ((isClosed_singleton.preimage continuous_index').inter isClosed_closure).isCompact
  have h2 : IsEmbedding fun x : X u ↦ x.val.val := IsEmbedding.subtypeVal.comp .subtypeVal
  rw [h2.isCompact_iff]
  convert! h1
  ext x
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact ⟨x.property, hx⟩
  · rintro ⟨hx, hc⟩
    have h3 : coord x ≤ m := by
      refine closure_minimal ?_ (isClosed_Iic.preimage continuous_coord') hc
      rintro _ ⟨y, hy, rfl⟩
      change coord (ι y) ≤ m
      rw [coord_unit]
      exact_mod_cast hy
    exact ⟨⟨⟨x, (h3.trans_lt (ENNReal.natCast_lt_top m)).ne⟩, hx⟩, hc, rfl⟩

private theorem isPreconnected_piece (m : ℕ) : IsPreconnected (piece u m) := by
  have h2 : IsEmbedding fun x : X u ↦ x.val.val := IsEmbedding.subtypeVal.comp .subtypeVal
  rw [← h2.isInducing.isPreconnected_image, isPreconnected_iff_subset_of_disjoint_closed]
  intro P P' hP hP' hsub hdis
  set C := (fun x : X u ↦ x.val.val) '' piece u m
  have hC : IsClosed C := ((isCompact_piece m).image h2.continuous).isClosed
  obtain ⟨O, O', hO, hO', hPO, hPO', hOO⟩ := normal_separation
    (hC.inter hP) (hC.inter hP') (disjoint_iff_inter_eq_empty.2 (by
      rw [← hdis]
      ext x
      constructor
      · rintro ⟨⟨h1, h2⟩, -, h3⟩
        exact ⟨h1, h2, h3⟩
      · rintro ⟨h1, h2, h3⟩
        exact ⟨⟨h1, h2⟩, h1, h3⟩))
  have hCO : C ⊆ O ∪ O' := fun x hx ↦ (hsub hx).imp (fun h ↦ hPO ⟨hx, h⟩) fun h ↦ hPO' ⟨hx, h⟩
  let seg (n : ℕ) : Set B := ι '' ({n} ×ˢ Icc 0 (m : ℝ≥0))
  have hseg (n : ℕ) : IsPreconnected (seg n) :=
    (isPreconnected_singleton.prod isPreconnected_Icc).image _
      continuous_stoneCechUnit.continuousOn
  have hall : {n | seg n ⊆ O ∪ O'} ∈ u := by
    by_contra h
    have h1 := Ultrafilter.compl_mem_iff_notMem.2 h
    have h3 (n : ℕ) : ∃ t : ℝ≥0, t ≤ m ∧ (¬seg n ⊆ O ∪ O' → ι (n, t) ∉ O ∪ O') := by
      by_cases hn : seg n ⊆ O ∪ O'
      · exact ⟨0, zero_le, fun h ↦ (h hn).elim⟩
      · obtain ⟨_, ⟨⟨k, t⟩, ⟨hk, ht⟩, rfl⟩, hnot⟩ := not_subset.1 hn
        obtain rfl : k = n := hk
        exact ⟨t, ht.2, fun _ ↦ hnot⟩
    choose t ht hnt using h3
    obtain ⟨x, hx, -⟩ := exists_limit u t ht
    have h4 : x ∈ piece u m := mem_closure_of_tendsto hx
      (Eventually.of_forall fun n ↦ ⟨(n, t n), ht n, rfl⟩)
    have h5 : ∀ᶠ n in u, ι (n, t n) ∈ O ∪ O' :=
      hx ((hO.union hO').mem_nhds (hCO ⟨x, h4, rfl⟩))
    obtain ⟨n, hn1, hn2⟩ := u.nonempty_of_mem (inter_mem h1 h5)
    exact hnt n hn1 hn2
  have hside {O O' : Set B} (hOO : Disjoint O O') (hO' : IsOpen O')
      (h : {n | seg n ⊆ O} ∈ u) : Disjoint C O' := by
    rw [disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ hxO
    have h4 : {n | seg n ⊆ O} ∈ index x.val.val := by rw [x.property]; exact h
    obtain ⟨_, ⟨hy1, hy2⟩, y, hy, rfl⟩ := mem_closure_iff.1 hx
      (O' ∩ index ⁻¹' {v | {n | seg n ⊆ O} ∈ v})
      (hO'.inter ((ultrafilter_isOpen_basic _).preimage continuous_index')) ⟨hxO, h4⟩
    rw [mem_preimage, index_unit] at hy2
    have h5 : seg y.1 ⊆ O := Ultrafilter.mem_pure.1 hy2
    exact disjoint_left.1 hOO (h5 ⟨y, ⟨rfl, zero_le, hy⟩, rfl⟩) hy1
  have hsplit : {n | seg n ⊆ O} ∪ {n | seg n ⊆ O'} ∈ u := by
    filter_upwards [hall] with n hn
    exact (hseg n).subset_or_subset hO hO' hOO hn
  rcases Ultrafilter.union_mem_iff.1 hsplit with h | h
  · refine Or.inl fun x hx ↦ (hsub hx).resolve_right fun h' ↦ ?_
    exact disjoint_left.1 (hside hOO hO' h) hx (hPO' ⟨hx, h'⟩)
  · refine Or.inr fun x hx ↦ (hsub hx).resolve_left fun h' ↦ ?_
    exact disjoint_left.1 (hside hOO.symm hO h) hx (hPO ⟨hx, h'⟩)

private theorem sigmaConnected (u : Ultrafilter ℕ) : RadialMore.SigmaConnected (X u) := by
  refine ⟨fun f hf x y ↦ ?_⟩
  obtain ⟨m, hm⟩ := ENNReal.exists_nat_gt
    (max_lt x.val.property.lt_top y.val.property.lt_top).ne
  have hx : x ∈ piece u m := mem_piece ((le_max_left _ _).trans_lt hm)
  have hy : y ∈ piece u m := mem_piece ((le_max_right _ _).trans_lt hm)
  have hs := IsPreconnected.subsingleton_setOf_inter_nonempty hf
    (fun i j hij ↦ disjoint_left.2 fun z hi hj ↦ hij (Eq.symm hi |>.trans hj))
    (isPreconnected_piece m) (isCompact_piece m) fun z _ ↦ mem_iUnion.2 ⟨f z, rfl⟩
  exact hs ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩

/-- **TBE-OP-11378**: some σ-connected F-space is not pseudocompact. -/
theorem op11378 : FrontierMined.RankedTriple0554 := by
  let u : Ultrafilter ℕ := hyperfilter ℕ
  have hu (n : ℕ) : u ≠ pure n := by
    intro h
    have h1 : {n} ∈ u := by rw [h]; exact Ultrafilter.mem_pure.2 rfl
    exact Set.Finite.notMem_hyperfilter (finite_singleton n) h1
  exact ⟨X u, inferInstance, fSpace hu, not_pseudocompactSpace u, sigmaConnected u⟩

end TopologyByExample.OpenProblems.Resolved.HalfLineFibre
