/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.MixingSuspension
import TopologyByExample.OpenProblems.Resolved.RankOneShift
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Tactic

/-!
# A decomposable continuum with many tendril classes, all dense

Glue two copies of the suspension of a minimal subshift along the cross-section of phase zero.
The two copies are proper subcontinua, so the space is decomposable. A flow line of the
suspension gives a chain of circles, its leaf. All leaves are dense, any two points of a leaf lie in
a nowhere dense subcontinuum, and every nowhere dense subcontinuum lies in one leaf. So the tendril
classes are the leaves, and there are uncountably many of them.

The space is realised as the set of all pairs `(x, v)` such that `|v|` is the distance of the
phase of `x` from zero.

C. Mouron and N. Ordoñez, *Meager composants of continua*, Topology Appl. 210 (2016) 292–310, are
reported to have given a decomposable plane continuum with these properties; the example here is a
different one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.TendrilClasses

open MixingSuspension MixingSystem

variable {Ω : Type} [TopologicalSpace Ω]

/-- The two copies of the suspension glued along the section of phase zero. -/
private def Dbl (S : System Ω) : Type := {p : Susp S × ℝ // |p.2| = ‖phase S p.1‖}

variable {S : System Ω}

private instance : TopologicalSpace (Dbl S) := instTopologicalSpaceSubtype

private def base (z : Dbl S) : Susp S := z.val.1

private def height (z : Dbl S) : ℝ := z.val.2

private theorem continuous_base : Continuous (base (S := S)) :=
  continuous_fst.comp continuous_subtypeVal

private theorem continuous_height : Continuous (height (S := S)) :=
  continuous_snd.comp continuous_subtypeVal

private theorem ext' {z w : Dbl S} (h1 : base z = base w) (h2 : height z = height w) : z = w :=
  Subtype.ext (Prod.ext h1 h2)

private theorem abs_height (z : Dbl S) : |height z| = ‖phase S (base z)‖ := z.property

/-- The upper copy. -/
private noncomputable def up (x : Susp S) : Dbl S := ⟨(x, ‖phase S x‖), abs_norm _⟩

/-- The lower copy. -/
private noncomputable def dn (x : Susp S) : Dbl S :=
  ⟨(x, -‖phase S x‖), (abs_neg _).trans (abs_norm _)⟩

private theorem continuous_up : Continuous (up (S := S)) :=
  (continuous_id.prodMk continuous_phase.norm).subtype_mk _

private theorem continuous_dn : Continuous (dn (S := S)) :=
  (continuous_id.prodMk continuous_phase.norm.neg).subtype_mk _

private theorem eq_up {z : Dbl S} (h : 0 ≤ height z) : z = up (base z) :=
  ext' rfl ((abs_of_nonneg h).symm.trans (abs_height z))

private theorem eq_dn {z : Dbl S} (h : height z ≤ 0) : z = dn (base z) :=
  ext' rfl (by
    have h1 := abs_height z
    rw [abs_of_nonpos h] at h1
    change height z = -‖phase S (base z)‖
    rw [← h1, neg_neg])

private theorem eq_up_or_dn (z : Dbl S) : z = up (base z) ∨ z = dn (base z) :=
  (le_total 0 (height z)).imp eq_up eq_dn

private theorem phase_int (ω : Ω) (n : ℤ) : phase S (pt S ω n) = 0 := by
  rw [phase_pt]; exact (AddCircle.coe_eq_zero_iff 1).2 ⟨n, by simp⟩

private theorem up_eq_dn (ω : Ω) (n : ℤ) : up (pt S ω n) = dn (pt S ω n) :=
  ext' rfl (by
    change ‖phase S (pt S ω n)‖ = -‖phase S (pt S ω n)‖
    rw [phase_int, norm_zero, neg_zero])

variable [CompactSpace Ω] [T2Space Ω]

private instance : CompactSpace (Dbl S) := by
  have : (univ : Set (Dbl S)) = range up ∪ range dn := by
    refine (eq_univ_of_forall fun z ↦ ?_).symm
    exact (eq_up_or_dn z).imp (fun h ↦ ⟨_, h.symm⟩) fun h ↦ ⟨_, h.symm⟩
  exact ⟨this ▸ (isCompact_range continuous_up).union (isCompact_range continuous_dn)⟩

private instance : T2Space (Dbl S) := instT2SpaceSubtype

omit [CompactSpace Ω] [T2Space Ω] in
/-- Two copies of a connected set with a point of phase zero form a connected set. -/
private theorem isConnected_double {A : Set (Susp S)} (hA : IsConnected A) {ω : Ω} {n : ℤ}
    (h : pt S ω n ∈ A) : IsConnected (up '' A ∪ dn '' A) :=
  (hA.image _ continuous_up.continuousOn).union ⟨up (pt S ω n), mem_image_of_mem _ h,
    up_eq_dn ω n ▸ mem_image_of_mem _ h⟩ (hA.image _ continuous_dn.continuousOn)

variable [TotallyDisconnectedSpace Ω] [Nontrivial Ω]

omit [TotallyDisconnectedSpace Ω] in
private theorem isContinuum [SecondCountableTopology Ω] (S : System Ω) :
    IsMetricContinuum (Dbl S) := by
  have := (isMetricContinuum S).2
  obtain ⟨ω⟩ : Nonempty Ω := inferInstance
  have h1 := isConnected_double (S := S) isConnected_univ (mem_univ (pt S ω (0 : ℤ)))
  have h2 : up '' univ ∪ dn '' univ = (univ : Set (Dbl S)) := eq_univ_of_forall fun z ↦
    (eq_up_or_dn z).imp (fun h ↦ ⟨_, mem_univ _, h.symm⟩) fun h ↦ ⟨_, mem_univ _, h.symm⟩
  obtain ⟨x, y, hxy⟩ := (isMetricContinuum S).1.1
  exact ⟨⟨⟨up x, up y, fun h ↦ hxy (congrArg base h)⟩, inferInstance,
    connectedSpace_iff_univ.2 (h2 ▸ h1), inferInstance⟩,
    IsEmbedding.subtypeVal.metrizableSpace⟩

omit [CompactSpace Ω] [T2Space Ω] [TotallyDisconnectedSpace Ω] [Nontrivial Ω] in
private theorem half_phase (ω : Ω) : 0 < ‖phase S (pt S ω (1 / 2))‖ := by
  rw [norm_pos_iff, phase_pt]
  intro h
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff 1).1 h
  rw [zsmul_eq_mul, mul_one] at hn
  have h2 : ((2 * n : ℤ) : ℝ) = (1 : ℤ) := by push_cast; linarith
  have h3 : 2 * n = 1 := by exact_mod_cast h2
  omega

omit [TotallyDisconnectedSpace Ω] in
private theorem isDecomposable [SecondCountableTopology Ω] (S : System Ω) :
    IsDecomposableContinuum (Dbl S) := by
  obtain ⟨ω⟩ : Nonempty Ω := inferInstance
  have := (isMetricContinuum S).1.2.2.1
  refine ⟨(isContinuum S).1, range up, range dn, isCompact_range continuous_up,
    isConnected_range continuous_up, ?_, isCompact_range continuous_dn,
    isConnected_range continuous_dn, ?_, ?_⟩
  · intro h
    obtain ⟨x, hx⟩ : dn (pt S ω (1 / 2)) ∈ range (up (S := S)) := h ▸ mem_univ _
    have h1 : ‖phase S x‖ = -‖phase S (pt S ω (1 / 2))‖ := congrArg height hx
    linarith [half_phase (S := S) ω, norm_nonneg (phase S x)]
  · intro h
    obtain ⟨x, hx⟩ : up (pt S ω (1 / 2)) ∈ range (dn (S := S)) := h ▸ mem_univ _
    have h1 : -‖phase S x‖ = ‖phase S (pt S ω (1 / 2))‖ := congrArg height hx
    linarith [half_phase (S := S) ω, norm_nonneg (phase S x)]
  · exact eq_univ_of_forall fun z ↦
      (eq_up_or_dn z).imp (fun h ↦ ⟨_, h.symm⟩) fun h ↦ ⟨_, h.symm⟩

omit [CompactSpace Ω] [T2Space Ω] [TotallyDisconnectedSpace Ω] [Nontrivial Ω] in
/-- A nonempty open set contains points at a fixed time on a fixed copy, for an open set of flow
lines. -/
private theorem exists_transversal {O : Set (Dbl S)} (hO : IsOpen O) (hne : O.Nonempty) :
    ∃ (V : Set Ω) (t : ℝ), IsOpen V ∧ V.Nonempty ∧
      ((∀ ω ∈ V, up (pt S ω t) ∈ O) ∨ ∀ ω ∈ V, dn (pt S ω t) ∈ O) := by
  obtain ⟨z, hz⟩ := hne
  obtain ⟨ω, t, h⟩ := pt_surjective (base z)
  have hc : Continuous fun ω ↦ pt S ω t :=
    continuous_pt.comp (by fun_prop : Continuous fun ω : Ω ↦ (ω, t))
  rcases eq_up_or_dn z with h1 | h1
  · refine ⟨_, t, hO.preimage (continuous_up.comp hc), ⟨ω, ?_⟩, Or.inl fun _ ↦ id⟩
    change up (pt S ω t) ∈ O
    rw [h, ← h1]; exact hz
  · refine ⟨_, t, hO.preimage (continuous_dn.comp hc), ⟨ω, ?_⟩, Or.inr fun _ ↦ id⟩
    change dn (pt S ω t) ∈ O
    rw [h, ← h1]; exact hz

omit [CompactSpace Ω] [TotallyDisconnectedSpace Ω] in
/-- The part of a leaf over an arc of a flow line is nowhere dense. -/
private theorem isNowhereDense (ω : Ω) (a b : ℝ) :
    IsNowhereDense (up '' (pt S ω '' Icc a b) ∪ dn '' (pt S ω '' Icc a b)) := by
  have hK := isCompact_Icc (a := a) (b := b) |>.image (continuous_line (S := S) ω)
  have hcl := ((hK.image continuous_up).union (hK.image continuous_dn)).isClosed
  rw [IsNowhereDense, hcl.closure_eq]
  by_contra hne
  obtain ⟨V, t, hV, hVne, h⟩ := exists_transversal isOpen_interior
    (ne_empty_iff_nonempty.1 hne)
  obtain ⟨n, hn, hnV⟩ := S.forward ω V hV hVne (⌈b - t⌉ + 1)
  have h0 : b < t + n := by
    have h1 : b - t ≤ ⌈b - t⌉ := Int.le_ceil _
    have h2 : ((⌈b - t⌉ + 1 : ℤ) : ℝ) ≤ n := Int.cast_le.2 hn
    push_cast at h2
    linarith
  have h1 : pt S (S.s n ω) t ∉ pt S ω '' Icc a b := by
    rw [pt_s]
    rintro ⟨s, hs, h1⟩
    have := line_injective ω h1
    linarith [hs.2]
  have h2 : ∀ z, base z ∉ pt S ω '' Icc a b →
      z ∉ up '' (pt S ω '' Icc a b) ∪ dn '' (pt S ω '' Icc a b) := by
    rintro z hz (⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩) <;> exact hz hx
  rcases h with h | h
  · exact h2 (up _) h1 (interior_subset (h _ hnV))
  · exact h2 (dn _) h1 (interior_subset (h _ hnV))

omit [CompactSpace Ω] [TotallyDisconnectedSpace Ω] in
private theorem dense_class (z : Dbl S) :
    Dense {y : Dbl S | ∃ W : Set (Dbl S), IsCompact W ∧ IsConnected W ∧ IsNowhereDense W ∧
      z ∈ W ∧ y ∈ W} := by
  obtain ⟨ω, t, ht⟩ := pt_surjective (base z)
  refine dense_iff_inter_open.2 fun O hO hne ↦ ?_
  obtain ⟨V, s, hV, hVne, h⟩ := exists_transversal hO hne
  obtain ⟨n, -, hnV⟩ := S.forward ω V hV hVne 0
  let a := min (min t (s + n)) 0
  let b := max (max t (s + n)) 0
  have hK := isCompact_Icc (a := a) (b := b) |>.image (continuous_line (S := S) ω)
  have hc : IsConnected (pt S ω '' Icc a b) :=
    (isConnected_Icc ((min_le_right _ _).trans (le_max_right _ _))).image _
      (continuous_line ω).continuousOn
  have h0 : pt S ω (0 : ℤ) ∈ pt S ω '' Icc a b :=
    ⟨_, ⟨by rw [Int.cast_zero]; exact min_le_right _ _,
      by rw [Int.cast_zero]; exact le_max_right _ _⟩, rfl⟩
  have h1 : ∀ w, base w ∈ pt S ω '' Icc a b →
      w ∈ up '' (pt S ω '' Icc a b) ∪ dn '' (pt S ω '' Icc a b) := fun w hw ↦
    (eq_up_or_dn w).imp (fun h ↦ ⟨_, hw, h.symm⟩) fun h ↦ ⟨_, hw, h.symm⟩
  have hz := h1 z (ht ▸ ⟨t, ⟨(min_le_left _ _).trans (min_le_left _ _),
    (le_max_left _ _).trans (le_max_left _ _)⟩, rfl⟩)
  have hy : pt S (S.s n ω) s ∈ pt S ω '' Icc a b := by
    rw [pt_s]
    exact ⟨_, ⟨(min_le_left _ _).trans (min_le_right _ _),
      (le_max_right _ _).trans (le_max_left _ _)⟩, rfl⟩
  rcases h with h | h
  · exact ⟨_, h _ hnV, _, (hK.image continuous_up).union (hK.image continuous_dn),
      isConnected_double hc h0, isNowhereDense ω a b, hz, h1 (up _) hy⟩
  · exact ⟨_, h _ hnV, _, (hK.image continuous_up).union (hK.image continuous_dn),
      isConnected_double hc h0, isNowhereDense ω a b, hz, h1 (dn _) hy⟩

omit [CompactSpace Ω] [T2Space Ω] [TotallyDisconnectedSpace Ω] [Nontrivial Ω] in
/-- A nowhere dense closed set misses both copies at suitable times, for an open set of flow
lines. -/
private theorem exists_cut {M : Set (Dbl S)} (hM : IsClosed M) (hMn : IsNowhereDense M)
    [Nonempty Ω] :
    ∃ (V : Set Ω) (t₁ t₂ : ℝ), IsOpen V ∧ V.Nonempty ∧ t₁ ∈ Ioo (0 : ℝ) 1 ∧ t₂ ∈ Ioo (0 : ℝ) 1 ∧
      (∀ ω ∈ V, up (pt S ω t₁) ∉ M) ∧ ∀ ω ∈ V, dn (pt S ω t₂) ∉ M := by
  have hd : Dense Mᶜ := by
    rw [← interior_eq_empty_iff_dense_compl]
    rwa [IsNowhereDense, hM.closure_eq] at hMn
  have hopen (V : Set Ω) (hV : IsOpen V) :
      IsOpen ((fun a : Ω × ℝ ↦ pt S a.1 a.2) '' (V ×ˢ Ioo 0 1)) :=
    isOpenMap_pt _ (hV.prod isOpen_Ioo)
  have hhalf : (1 / 2 : ℝ) ∈ Ioo (0 : ℝ) 1 := ⟨by norm_num, by norm_num⟩
  have hct (t : ℝ) : Continuous fun ω ↦ pt S ω t :=
    continuous_pt.comp (by fun_prop : Continuous fun ω : Ω ↦ (ω, t))
  obtain ⟨ω₀⟩ := ‹Nonempty Ω›
  obtain ⟨z, ⟨hz1, ⟨⟨ω₁, t₁⟩, ⟨-, ht₁⟩, hz2⟩⟩, hzM⟩ := dense_iff_inter_open.1 hd
    ({z | 0 < height z} ∩ base ⁻¹' _) ((isOpen_lt continuous_const continuous_height).inter
      ((hopen univ isOpen_univ).preimage continuous_base))
    ⟨up (pt S ω₀ (1 / 2)), half_phase ω₀, (ω₀, 1 / 2), ⟨mem_univ _, hhalf⟩, rfl⟩
  have hV₁ : IsOpen {ω | up (pt S ω t₁) ∉ M} :=
    hM.isOpen_compl.preimage (continuous_up.comp (hct t₁))
  have hω₁ : up (pt S ω₁ t₁) ∉ M := by
    simp only at hz2
    rw [hz2, ← eq_up (le_of_lt hz1)]; exact hzM
  obtain ⟨w, ⟨hw1, ⟨⟨ω₂, t₂⟩, ⟨hω₂, ht₂⟩, hw2⟩⟩, hwM⟩ := dense_iff_inter_open.1 hd
    ({z | height z < 0} ∩ base ⁻¹' _) ((isOpen_lt continuous_height continuous_const).inter
      ((hopen _ hV₁).preimage continuous_base))
    ⟨dn (pt S ω₁ (1 / 2)), neg_neg_of_pos (half_phase ω₁), (ω₁, 1 / 2), ⟨hω₁, hhalf⟩, rfl⟩
  have hV₂ : IsOpen {ω | dn (pt S ω t₂) ∉ M} :=
    hM.isOpen_compl.preimage (continuous_dn.comp (hct t₂))
  refine ⟨_, t₁, t₂, hV₁.inter hV₂, ⟨ω₂, hω₂, ?_⟩, ht₁, ht₂, fun ω h ↦ h.1, fun ω h ↦ h.2⟩
  change dn (pt S ω₂ t₂) ∉ M
  simp only at hw2
  rw [hw2, ← eq_dn (le_of_lt hw1)]; exact hwM

omit [Nontrivial Ω] in
/-- A nowhere dense subcontinuum contained in the double lies in one leaf. -/
private theorem same_orbit {M : Set (Dbl S)} (hM : IsCompact M) (hMc : IsConnected M)
    (hMn : IsNowhereDense M) {ω ω' : Ω} (h : up (pt S ω 0) ∈ M) (h' : up (pt S ω' 0) ∈ M) :
    ∃ n : ℤ, ω' = S.s n ω := by
  have : Nonempty Ω := ⟨ω⟩
  by_contra hcon
  obtain ⟨V, t₁, t₂, hV, hVne, ht₁, ht₂, hV₁, hV₂⟩ := exists_cut hM.isClosed hMn
  obtain ⟨n, hn, hnV⟩ := S.backward ω V hV hVne (-1)
  obtain ⟨m, hm, hmV⟩ := S.forward ω V hV hVne 0
  have hn' : (n : ℝ) ≤ -1 := by exact_mod_cast hn
  have hm' : (0 : ℝ) ≤ m := by exact_mod_cast hm
  -- flow lines that do not reach the second point in the given time
  have hclosed : IsClosed (Prod.fst ''
      {p : Ω × ℝ | p.2 ∈ Icc (n : ℝ) (m + 1) ∧ pt S p.1 p.2 = pt S ω' 0}) := by
    refine IsCompact.isClosed (IsCompact.image ?_ continuous_fst)
    refine (isCompact_univ.prod (isCompact_Icc (a := (n : ℝ)) (b := m + 1))).of_isClosed_subset
      ((isClosed_Icc.preimage continuous_snd).inter (isClosed_eq continuous_pt continuous_const))
      fun p hp ↦ ⟨mem_univ _, hp.1⟩
  obtain ⟨U, hU, hωU, hUO⟩ := exists_isClopen_mem_of_isOpen (x := ω)
    (((hV.preimage (S.continuous_s n)).inter (hV.preimage (S.continuous_s m))).inter
      hclosed.isOpen_compl) ⟨⟨hnV, hmV⟩, by
    rintro ⟨⟨ω₁, s⟩, ⟨-, hs⟩, rfl⟩
    obtain ⟨k, hk, -⟩ := pt_eq.1 hs
    exact hcon ⟨k, hk⟩⟩
  let A (t : ℝ) : Set (Susp S) := (fun p : Ω × ℝ ↦ pt S p.1 p.2) '' (U ×ˢ Ioo (t + n) (t + m))
  let B (t : ℝ) : Set (Susp S) := (fun p : Ω × ℝ ↦ pt S p.1 p.2) '' (U ×ˢ Icc (t + n) (t + m))
  have hA (t) : IsOpen (A t) := isOpenMap_pt _ (hU.isOpen.prod isOpen_Ioo)
  have hB (t) : IsClosed (B t) :=
    ((hU.isClosed.isCompact.prod isCompact_Icc).image continuous_pt).isClosed
  have hAB (t) : A t ⊆ B t := image_mono (prod_mono_right Ioo_subset_Icc_self)
  have hO : IsOpen (({z : Dbl S | 0 < height z} ∩ base ⁻¹' A t₁) ∪
      ({z : Dbl S | height z < 0} ∩ base ⁻¹' A t₂) ∪ (base ⁻¹' A t₁ ∩ base ⁻¹' A t₂)) :=
    (((isOpen_lt continuous_const continuous_height).inter
      ((hA t₁).preimage continuous_base)).union
      ((isOpen_lt continuous_height continuous_const).inter
      ((hA t₂).preimage continuous_base))).union
      (((hA t₁).preimage continuous_base).inter ((hA t₂).preimage continuous_base))
  have hC : IsClosed (({z : Dbl S | 0 ≤ height z} ∩ base ⁻¹' B t₁) ∪
      ({z : Dbl S | height z ≤ 0} ∩ base ⁻¹' B t₂)) :=
    ((isClosed_le continuous_const continuous_height).inter
      ((hB t₁).preimage continuous_base)).union
      ((isClosed_le continuous_height continuous_const).inter
      ((hB t₂).preimage continuous_base))
  -- the tubes agree at phase zero
  have hsec {t t' : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) (ht' : t' ∈ Ioo (0 : ℝ) 1) {x : Susp S}
      (hx : phase S x = 0) (hxA : x ∈ A t) : x ∈ A t' := by
    obtain ⟨⟨ω₁, s⟩, ⟨hω₁, hs1, hs2⟩, rfl⟩ := hxA
    simp only at hx hs1 hs2
    rw [phase_pt] at hx
    obtain ⟨k, hk⟩ := (AddCircle.coe_eq_zero_iff 1).1 hx
    rw [zsmul_eq_mul, mul_one] at hk
    rw [← hk] at hs1 hs2
    have h1 : (n : ℝ) < k := by linarith [ht.1]
    have h2 : (k : ℝ) < (m + 1 : ℤ) := by push_cast; linarith [ht.2]
    have h3 : n < k := by exact_mod_cast h1
    have h4 : k < m + 1 := by exact_mod_cast h2
    have h5 : ((n + 1 : ℤ) : ℝ) ≤ k := Int.cast_le.2 (by omega)
    have h6 : (k : ℝ) ≤ m := Int.cast_le.2 (by omega)
    push_cast at h5
    refine ⟨(ω₁, s), ⟨hω₁, ?_, ?_⟩, rfl⟩
    · simp only; linarith [ht'.2]
    · simp only; linarith [ht'.1]
  have hphase {z : Dbl S} (hz : height z = 0) : phase S (base z) = 0 := by
    have := abs_height z
    rw [hz, abs_zero] at this
    exact norm_eq_zero.1 this.symm
  have hcut {t : ℝ} {x : Susp S} (hx : x ∈ B t) : x ∈ A t ∨ ∃ ω₁ ∈ V, x = pt S ω₁ t := by
    obtain ⟨⟨ω₁, s⟩, ⟨hω₁, hs1, hs2⟩, rfl⟩ := hx
    simp only at hs1 hs2 ⊢
    rcases hs1.eq_or_lt with h1 | h1
    · exact Or.inr ⟨_, (hUO hω₁).1.1, by rw [pt_s, h1]⟩
    rcases hs2.eq_or_lt with h2 | h2
    · exact Or.inr ⟨_, (hUO hω₁).1.2, by rw [pt_s, h2]⟩
    · exact Or.inl ⟨(ω₁, s), ⟨hω₁, h1, h2⟩, rfl⟩
  have hin : ∀ t ∈ Ioo (0 : ℝ) 1, pt S ω 0 ∈ A t := fun t ht ↦
    ⟨(ω, 0), ⟨hωU, by simp only; linarith [ht.2], by simp only; linarith [ht.1]⟩, rfl⟩
  have hnot : ∀ t ∈ Ioo (0 : ℝ) 1, pt S ω' 0 ∉ B t := by
    rintro t ht ⟨⟨ω₁, s⟩, ⟨hω₁, hs1, hs2⟩, hs⟩
    simp only at hs1 hs2
    exact (hUO hω₁).2 ⟨(ω₁, s), ⟨⟨by simp only; linarith [ht.1], by simp only; linarith [ht.2]⟩,
      hs⟩, rfl⟩
  obtain ⟨w, -, hw, hw'⟩ := hMc.isPreconnected _ _ hO hC.isOpen_compl (fun z hz ↦ by
    by_cases hzC : z ∈ ({z : Dbl S | 0 ≤ height z} ∩ base ⁻¹' B t₁) ∪
      ({z : Dbl S | height z ≤ 0} ∩ base ⁻¹' B t₂)
    · refine Or.inl ?_
      rcases hzC with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · rcases hcut h2 with h3 | ⟨ω₁, hω₁, h3⟩
        · rcases (show 0 ≤ height z from h1).eq_or_lt with h4 | h4
          · exact Or.inr ⟨h3, hsec ht₁ ht₂ (hphase h4.symm) h3⟩
          · exact Or.inl (Or.inl ⟨h4, h3⟩)
        · refine absurd hz ?_
          rw [eq_up h1, h3]; exact hV₁ _ hω₁
      · rcases hcut h2 with h3 | ⟨ω₁, hω₁, h3⟩
        · rcases (show height z ≤ 0 from h1).eq_or_lt with h4 | h4
          · exact Or.inr ⟨hsec ht₂ ht₁ (hphase h4) h3, h3⟩
          · exact Or.inl (Or.inr ⟨h4, h3⟩)
        · refine absurd hz ?_
          rw [eq_dn h1, h3]; exact hV₂ _ hω₁
    · exact Or.inr hzC) ⟨_, h, Or.inr ⟨hin _ ht₁, hin _ ht₂⟩⟩ ⟨_, h', by
      rintro (⟨-, h1⟩ | ⟨-, h1⟩)
      · exact hnot _ ht₁ h1
      · exact hnot _ ht₂ h1⟩
  refine hw' ?_
  rcases hw with (⟨h1, h2⟩ | ⟨h1, h2⟩) | ⟨h1, h2⟩
  · exact Or.inl ⟨(show 0 < height w from h1).le, hAB _ h2⟩
  · exact Or.inr ⟨(show height w < 0 from h1).le, hAB _ h2⟩
  · exact (le_total 0 (height w)).imp (fun h ↦ ⟨h, hAB _ h1⟩) fun h ↦ ⟨h, hAB _ h2⟩

omit [TotallyDisconnectedSpace Ω] in
/-- There is more than one orbit. -/
private theorem exists_other_orbit (S : System Ω) (ω : Ω) : ∃ ω', ∀ n : ℤ, ω' ≠ S.s n ω := by
  by_contra! hcon
  have : Nonempty Ω := ⟨ω⟩
  obtain ⟨n, x, hx⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun n : ℤ ↦ ({S.s n ω} : Set Ω)) (fun _ ↦ isClosed_singleton)
    (eq_univ_of_forall fun ω' ↦ mem_iUnion.2 (hcon ω'))
  obtain ⟨k, hk, hk'⟩ := S.forward x _ isOpen_interior ⟨x, hx⟩ 1
  have h1 : S.s k x = S.s n ω := interior_subset hk'
  have h2 : x = S.s n ω := interior_subset hx
  have := aperiodic (h1.trans h2.symm)
  omega

/-- **TBE-OP-4207.** There is a decomposable metric continuum with more than one tendril class
in which every tendril class is dense. -/
public theorem op4207 :
    ¬ Opit2Ch18To37.BellamyAllTendrilClassesDenseMultipleImpliesIndecomposable := by
  intro h
  let S := RankOneShift.system
  obtain ⟨ω, -⟩ := exists_pair_ne RankOneShift.Shift
  obtain ⟨ω', hω'⟩ := exists_other_orbit S ω
  refine (h (Dbl S) (isContinuum S) dense_class ⟨up (pt S ω 0), up (pt S ω' 0),
    fun W hW hWc hWn hmem ↦ ?_⟩).2 (isDecomposable S)
  obtain ⟨n, hn⟩ := same_orbit hW hWc hWn hmem.1 hmem.2
  exact hω' n hn

end TopologyByExample.OpenProblems.Resolved.TendrilClasses
