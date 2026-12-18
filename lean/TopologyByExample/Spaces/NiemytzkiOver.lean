/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Theorems.SparseTwin059
import Mathlib.Tactic.TypeStar

/-!
# The Niemytzki plane over a set of reals

For `A ⊆ ℝ`, the subspace `NiemytzkiOver A` of the Niemytzki plane consists of the open upper
half-plane together with the points `(a, 0)`, `a ∈ A`. It is Hausdorff, completely regular,
first countable and separable, and the points of the `x`-axis form a closed discrete subset of
cardinality `#A`.

If `A` is a `Q`-set (every subset of `A` is an `F_σ` of `A` in the Euclidean topology), the space
is perfectly normal, hence normal and (by Dowker's theorem) countably paracompact. The proof
uses the countable-cover criterion `hasSeparatingCovers_iff_separatedNhds`: for a set `S` and a
closed set `K` disjoint from it, the points of `S` off the axis are covered by countably many
Euclidean balls whose closures miss `K`, and the points of `S` on the axis, a countable union of
relatively closed sets `F n ∩ A`, by the unions of the half-size tangent discs at the points of
each `F n ∩ A`. The closure of such a union adds only axis points over the Euclidean closure of
`F n ∩ A` and points inside the full-size discs (`closure_iUnion_insert_disc_subset`).

The arguments are standard; nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

namespace Niemytzki

/-- A point of a half-size tangent disc near a point `z` of the open upper half-plane forces `z`
into the full-size disc: if `q ∈ planeDisc x ρ` and `q` is within `z.2 / 12` of `z` (in the sup
metric), then `z ∈ planeDisc x (2 ρ)`. -/
theorem mem_planeDisc_two_mul_of_dist_lt {x ρ : ℝ} {q z : ℝ × ℝ} (hρ : 0 < ρ)
    (hq : q ∈ planeDisc x ρ) (hz : 0 < z.2) (hd : dist q z < z.2 / 12) :
    z ∈ planeDisc x (2 * ρ) := by
  have hb := pos_of_mem_planeDisc hq hρ.le
  simp only [planeDisc, mem_ofPred_eq] at hq ⊢
  rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq] at hd
  obtain ⟨hs, ht⟩ := hd
  set η := z.2 / 12 with hη
  set e := q.1 - x with he_def
  set s := z.1 - q.1 with hs_def
  set t := z.2 - q.2 with ht_def
  have hηpos : 0 < η := by positivity
  have hs' : |s| < η := by rw [hs_def, abs_sub_comm]; exact hs
  have ht' : |t| < η := by rw [ht_def, abs_sub_comm]; exact ht
  have hb2 : q.2 < 2 * ρ := by nlinarith [sq_nonneg e]
  have he : |e| < ρ := abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg (ρ - q.2)]) hρ.le
  have hb11 : 11 * η < q.2 := by
    have h12 : z.2 = 12 * η := by rw [hη]; ring
    have h := le_abs_self t
    rw [ht_def] at h
    linarith
  have hηρ : η < ρ := by linarith
  have h1 : e * s ≤ ρ * η := by
    calc e * s ≤ |e * s| := le_abs_self _
      _ = |e| * |s| := abs_mul e s
      _ ≤ ρ * η := mul_le_mul he.le hs'.le (abs_nonneg _) hρ.le
  have h2 : q.2 * t ≤ q.2 * η := mul_le_mul_of_nonneg_left ((le_abs_self t).trans ht'.le) hb.le
  have h2' : q.2 * η ≤ 2 * ρ * η := mul_le_mul_of_nonneg_right hb2.le hηpos.le
  have h3 : -(ρ * η) ≤ ρ * t := by
    have h := mul_le_mul_of_nonneg_left (show -η ≤ t by linarith [neg_abs_le t]) hρ.le
    linarith
  have h4 : s ^ 2 ≤ η ^ 2 := by
    rw [← sq_abs s]; exact pow_le_pow_left₀ (abs_nonneg _) hs'.le 2
  have h5 : t ^ 2 ≤ η ^ 2 := by
    rw [← sq_abs t]; exact pow_le_pow_left₀ (abs_nonneg _) ht'.le 2
  have h6 : 11 * (ρ * η) < ρ * q.2 := by nlinarith
  have h7 : η ^ 2 < ρ * η := by nlinarith
  have hz1 : z.1 - x = e + s := by rw [he_def, hs_def]; ring
  have hz2 : z.2 = q.2 + t := by rw [ht_def]; ring
  rw [hz1, hz2]
  nlinarith

/-- **Closures of unions of tangent discs.** Let `C ⊆ ℝ` and let `r` take values in `(0, 1]` on
`C`. The closure of the union of the discs of radius `r x / 2` tangent at the points `x ∈ C`,
with their points of tangency, is contained in the union of the axis points over the Euclidean
closure of `C` and the discs of radius `r x`. -/
theorem closure_iUnion_insert_disc_subset {C : Set ℝ} {r : ℝ → ℝ} (hr : ∀ x ∈ C, 0 < r x)
    (hr1 : ∀ x ∈ C, r x ≤ 1) :
    closure (⋃ x ∈ C, insert (axisPt x) (disc x (r x / 2))) ⊆
      axisPt '' closure C ∪ ⋃ x ∈ C, disc x (r x) := by
  intro z hz
  by_contra hzn
  simp only [mem_union, mem_image, mem_iUnion, not_or, not_exists, not_and] at hzn
  obtain ⟨hz1, hz2⟩ := hzn
  rcases z.snd_nonneg.lt_or_eq with hpos | hzero
  · -- `z` lies in the open upper half-plane: a small Euclidean ball around it meets no
    -- half-size disc.
    set V := Metric.ball z.toPlane (z.toPlane.2 / 12)
    have hVpos : ∀ q ∈ V, 0 < q.2 := fun q hq ↦ by
      have h1 := Metric.mem_ball.1 hq
      rw [Prod.dist_eq] at h1
      have h2 : dist q.2 z.toPlane.2 < z.toPlane.2 / 12 := lt_of_le_of_lt (le_max_right _ _) h1
      rw [Real.dist_eq] at h2
      linarith [neg_abs_le (q.2 - z.toPlane.2)]
    have hU := isOpen_preimage_toPlane Metric.isOpen_ball hVpos
    obtain ⟨w, hwU, hw⟩ := mem_closure_iff.1 hz _ hU
      (Metric.mem_ball_self (by positivity) : z.toPlane ∈ V)
    simp only [mem_iUnion] at hw
    obtain ⟨x, hxC, hw⟩ := hw
    rcases hw with rfl | hw
    · have := hVpos _ hwU
      simp only [toPlane_axisPt, lt_self_iff_false] at this
    · refine hz2 x hxC ?_
      have hρ : 0 < r x / 2 := half_pos (hr x hxC)
      have := mem_planeDisc_two_mul_of_dist_lt hρ (q := w.toPlane) hw hpos hwU
      rwa [mul_div_cancel₀ _ two_ne_zero] at this
  · -- `z = (a, 0)` with `a` outside the closure of `C`.
    have hza : z = axisPt z.toPlane.1 := eq_axisPt hzero.symm
    set a := z.toPlane.1
    have ha : a ∉ closure C := fun h ↦ hz1 a h hza.symm
    obtain ⟨δ, hδ, hδC⟩ : ∃ δ > 0, ∀ x ∈ C, δ ≤ dist a x := by
      by_contra! h
      exact ha (Metric.mem_closure_iff.2 h)
    set s := min (δ / 4) (δ ^ 2 / 8)
    have hs : 0 < s := lt_min (by positivity) (by positivity)
    have hN := isOpen_insert_disc a hs
    rw [← hza] at hN
    obtain ⟨w, hwN, hw⟩ := mem_closure_iff.1 hz _ hN (mem_insert _ _)
    simp only [mem_iUnion] at hw
    obtain ⟨x, hxC, hw⟩ := hw
    have hxa : x ≠ a := fun h ↦ ha (h ▸ subset_closure hxC)
    rcases hwN with rfl | hwN
    · rcases hw with h | h
      · exact hxa (by simpa only [toPlane_axisPt, a] using (congrArg (fun p ↦ p.toPlane.1) h).symm)
      · exact notMem_disc_of_mem_axis (show w ∈ axis from hzero.symm) h
    · rcases hw with rfl | hw
      · exact notMem_disc_of_mem_axis (show axisPt x ∈ axis by simp [axis]) hwN
      · have hv := pos_of_mem_disc hwN
        simp only [disc, mem_ofPred_eq] at hwN hw
        set u := w.toPlane.1
        set v := w.toPlane.2
        have hrx := hr1 x hxC
        have hs1 : s ≤ δ / 4 := min_le_left _ _
        have hs2 : s ≤ δ ^ 2 / 8 := min_le_right _ _
        have hv2 : v < 2 * s := by nlinarith [sq_nonneg (u - a)]
        have hua : |u - a| < δ / 2 := by
          refine abs_lt_of_sq_lt_sq ?_ (by positivity)
          nlinarith [sq_nonneg v]
        have hux : |u - x| < δ / 2 := by
          refine abs_lt_of_sq_lt_sq ?_ (by positivity)
          have : r x / 2 * v ≤ v / 2 := by nlinarith
          nlinarith [sq_nonneg v]
        have := hδC x hxC
        rw [Real.dist_eq] at this
        have htri : |a - x| ≤ |u - a| + |u - x| := by
          calc |a - x| = |(u - x) - (u - a)| := by ring_nf
            _ ≤ |u - x| + |u - a| := abs_sub _ _
            _ = |u - a| + |u - x| := add_comm _ _
        linarith

/-- The points of the Niemytzki plane over `A`: the open upper half-plane and the points `(a, 0)`
with `a ∈ A`. -/
def overSet (A : Set ℝ) : Set Niemytzki := {p | p.toPlane.2 = 0 → p.toPlane.1 ∈ A}

/-- The point `(a, 0)` lies over `A` when `a ∈ A`. -/
theorem axisPt_mem_overSet {A : Set ℝ} {a : ℝ} (ha : a ∈ A) : axisPt a ∈ overSet A := by
  simp only [overSet, mem_ofPred_eq, toPlane_axisPt, ha, imp_self]

/-- The open upper half-plane lies over every set. -/
theorem compl_axis_subset_overSet (A : Set ℝ) : axisᶜ ⊆ overSet A := fun _ hp h ↦ (hp h).elim

end Niemytzki

open Niemytzki

/-- **The Niemytzki plane over a set of reals** `A`: the subspace of the Niemytzki plane consisting
of the open upper half-plane and the points `(a, 0)`, `a ∈ A`. -/
abbrev NiemytzkiOver (A : Set ℝ) : Type := ↥(Niemytzki.overSet A)

/-- A set `A ⊆ ℝ` is a *`Q`-set* if every subset of `A` is an `F_σ` of `A`, in the Euclidean
topology: the trace on `A` of a countable union of closed sets of `ℝ`. -/
def IsRealQSet (A : Set ℝ) : Prop :=
  ∀ S ⊆ A, ∃ F : ℕ → Set ℝ, (∀ n, IsClosed (F n)) ∧ S = ⋃ n, F n ∩ A

/-- A set covered by a countable family of open sets whose closures miss `t` has a separating
cover. -/
theorem HasSeparatingCover.of_countable {X ι : Type*} [TopologicalSpace X] {s t : Set X}
    {T : Set ι} (hT : T.Countable) (u : ι → Set X) (hcov : s ⊆ ⋃ i ∈ T, u i)
    (ho : ∀ i ∈ T, IsOpen (u i)) (hd : ∀ i ∈ T, Disjoint (closure (u i)) t) :
    HasSeparatingCover s t := by
  rcases T.eq_empty_or_nonempty with rfl | hne
  · simp only [mem_empty_iff_false, iUnion_of_empty, iUnion_empty, subset_empty_iff] at hcov
    exact hcov ▸ Set.hasSeparatingCover_empty_left t
  · obtain ⟨f, rfl⟩ := hT.exists_eq_range hne
    refine ⟨fun n ↦ u (f n), fun y hy ↦ ?_, fun n ↦ ⟨ho _ ⟨n, rfl⟩, hd _ ⟨n, rfl⟩⟩⟩
    obtain ⟨i, ⟨n, rfl⟩, hi⟩ := mem_iUnion₂.1 (hcov hy)
    exact mem_iUnion.2 ⟨n, hi⟩

/-- Separating covers of two sets combine to one of their union. -/
theorem HasSeparatingCover.union {X : Type*} [TopologicalSpace X] {s₁ s₂ t : Set X}
    (h₁ : HasSeparatingCover s₁ t) (h₂ : HasSeparatingCover s₂ t) :
    HasSeparatingCover (s₁ ∪ s₂) t := by
  obtain ⟨u, hu, hu'⟩ := h₁
  obtain ⟨v, hv, hv'⟩ := h₂
  refine ⟨fun n ↦ u n ∪ v n, union_subset (hu.trans ?_) (hv.trans ?_), fun n ↦
    ⟨(hu' n).1.union (hv' n).1, by rw [closure_union]; exact (hu' n).2.union_left (hv' n).2⟩⟩
  · exact iUnion_mono fun n ↦ subset_union_left
  · exact iUnion_mono fun n ↦ subset_union_right

namespace NiemytzkiOver

variable {A : Set ℝ}

/-- The open upper half-plane, with its Euclidean topology, maps into the Niemytzki plane over
`A`. -/
def ofUpper (A : Set ℝ) (q : {q : ℝ × ℝ // 0 < q.2}) : NiemytzkiOver A :=
  ⟨Niemytzki.ofUpper q, compl_axis_subset_overSet A (range_ofUpper ▸ mem_range_self q)⟩

/-- The inclusion of the open upper half-plane is continuous. -/
theorem continuous_ofUpper : Continuous (ofUpper A) :=
  isOpenEmbedding_ofUpper.continuous.subtype_mk _

/-- The open upper half-plane is dense in the Niemytzki plane over `A`. -/
theorem denseRange_ofUpper : DenseRange (ofUpper A) := by
  refine dense_iff_inter_open.2 fun U hU ⟨y, hy⟩ ↦ ?_
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨p, hpV, q, rfl⟩ := Niemytzki.denseRange_ofUpper.inter_open_nonempty V hV ⟨y, hy⟩
  exact ⟨ofUpper A q, hpV, q, rfl⟩

/-- **The Niemytzki plane over `A` is separable**: the open upper half-plane is dense. -/
instance separableSpace : SeparableSpace (NiemytzkiOver A) :=
  denseRange_ofUpper.separableSpace continuous_ofUpper

/-- The points of the `x`-axis of the Niemytzki plane over `A`. -/
def axisOver (A : Set ℝ) : Set (NiemytzkiOver A) := {y | y.val.toPlane.2 = 0}

/-- The axis is closed. -/
theorem isClosed_axisOver : IsClosed (axisOver A) :=
  isClosed_axis.preimage continuous_subtypeVal

/-- **The axis is discrete**: `{(a, 0)} ∪ disc a 1` meets it only in `(a, 0)`. -/
theorem isDiscrete_axisOver : IsDiscrete (axisOver A) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hy ↦ ?_
  have hya : y.val = axisPt y.val.toPlane.1 := eq_axisPt hy
  refine ⟨Subtype.val ⁻¹' insert (axisPt y.val.toPlane.1) (disc y.val.toPlane.1 1),
    (isOpen_insert_disc _ one_pos).preimage continuous_subtypeVal, ?_⟩
  ext z
  simp only [mem_inter_iff, mem_preimage, mem_insert_iff, mem_singleton_iff, axisOver,
    mem_ofPred_eq]
  constructor
  · rintro ⟨h | h, hz⟩
    · exact Subtype.ext (h.trans hya.symm)
    · exact (notMem_disc_of_mem_axis (show z.val ∈ axis from hz) h).elim
  · rintro rfl
    exact ⟨Or.inl hya, hy⟩

/-- **The axis has cardinality `#A`.** -/
theorem mk_axisOver : #(axisOver A) = #A := by
  refine Equiv.cardinal_eq ⟨fun y ↦ ⟨y.val.val.toPlane.1, y.val.property y.property⟩,
    fun a ↦ ⟨⟨axisPt a, axisPt_mem_overSet a.property⟩, by simp [axisOver]⟩, ?_, ?_⟩
  · rintro ⟨y, hy⟩
    exact Subtype.ext (Subtype.ext (eq_axisPt hy).symm)
  · intro a
    simp only [toPlane_axisPt, Subtype.coe_eta]

/-- The points of `S` off the axis are covered by countably many open sets whose closures miss
a closed set `K` disjoint from `S`. -/
theorem hasSeparatingCover_upper {S K : Set (NiemytzkiOver A)} (hK : IsClosed K)
    (hSK : Disjoint S K) : HasSeparatingCover (S ∩ (axisOver A)ᶜ) K := by
  have hpick : ∀ y ∈ S ∩ (axisOver A)ᶜ, ∃ ε > 0, ε < y.val.toPlane.2 ∧
      Disjoint (Subtype.val ⁻¹' (toPlane ⁻¹' Metric.closedBall y.val.toPlane ε)) K := by
    rintro y ⟨hyS, hy⟩
    have hpos : 0 < y.val.toPlane.2 := lt_of_le_of_ne y.val.snd_nonneg (Ne.symm hy)
    have hmem : Kᶜ ∈ 𝓝 y := hK.isOpen_compl.mem_nhds (disjoint_left.1 hSK hyS)
    rw [nhds_subtype, nhds_of_pos hpos, comap_comap,
      ((Metric.nhds_basis_ball).comap _).mem_iff] at hmem
    obtain ⟨ε, hε, hεK⟩ := hmem
    refine ⟨min (ε / 2) (y.val.toPlane.2 / 2), lt_min (half_pos hε) (half_pos hpos),
      (min_le_right _ _).trans_lt (half_lt_self hpos), disjoint_left.2 fun z hz hzK ↦ ?_⟩
    refine hεK ?_ hzK
    simp only [mem_preimage, comp_apply, Metric.mem_closedBall] at hz ⊢
    exact Metric.mem_ball.2 (hz.trans_lt ((min_le_left _ _).trans_lt (half_lt_self hε)))
  choose! ε hε hεy hεK using hpick
  set B : NiemytzkiOver A → Set (ℝ × ℝ) := fun y ↦ Metric.ball y.val.toPlane (ε y)
  obtain ⟨T, hTc, hT⟩ := isOpen_iUnion_countable (fun y : ↥(S ∩ (axisOver A)ᶜ) ↦ B y)
    fun _ ↦ Metric.isOpen_ball
  have hBpos : ∀ y ∈ S ∩ (axisOver A)ᶜ, ∀ q ∈ B y, 0 < q.2 := fun y hy q hq ↦ by
    have h2 := Metric.mem_ball.1 hq
    rw [Prod.dist_eq] at h2
    have h3 : dist q.2 y.val.toPlane.2 < ε y := lt_of_le_of_lt (le_max_right _ _) h2
    rw [Real.dist_eq] at h3
    linarith [neg_abs_le (q.2 - y.val.toPlane.2), hεy y hy]
  refine HasSeparatingCover.of_countable hTc
    (fun y : ↥(S ∩ (axisOver A)ᶜ) ↦ Subtype.val ⁻¹' (toPlane ⁻¹' B y)) ?_ ?_ ?_
  · intro z hz
    have hzB : z.val.toPlane ∈ ⋃ y : ↥(S ∩ (axisOver A)ᶜ), B y :=
      mem_iUnion.2 ⟨⟨z, hz⟩, Metric.mem_ball_self (hε z hz)⟩
    rw [← hT] at hzB
    obtain ⟨y, hyT, hy⟩ := mem_iUnion₂.1 hzB
    exact mem_iUnion₂.2 ⟨y, hyT, hy⟩
  · exact fun y _ ↦ (isOpen_preimage_toPlane Metric.isOpen_ball (hBpos y y.property)).preimage
      continuous_subtypeVal
  · intro y _
    refine (hεK y y.property).mono_left ?_
    refine closure_minimal (preimage_mono (preimage_mono Metric.ball_subset_closedBall)) ?_
    exact (Metric.isClosed_closedBall.preimage continuous_toPlane).preimage continuous_subtypeVal

/-- The points of `S` on the axis are covered by countably many open sets whose closures miss a
closed set `K` disjoint from `S`, if `A` is a `Q`-set. -/
theorem hasSeparatingCover_axis (hA : IsRealQSet A) {S K : Set (NiemytzkiOver A)} (hK : IsClosed K)
    (hSK : Disjoint S K) : HasSeparatingCover (S ∩ axisOver A) K := by
  set S₀ : Set ℝ := {x | ∃ h : axisPt x ∈ overSet A, (⟨axisPt x, h⟩ : NiemytzkiOver A) ∈ S}
  have hS₀A : S₀ ⊆ A := fun x ⟨h, _⟩ ↦ by simpa using h (by simp)
  obtain ⟨F, hFc, hFeq⟩ := hA S₀ hS₀A
  have hpick : ∀ x ∈ S₀, ∃ r > 0, r ≤ 1 ∧ Disjoint
      (Subtype.val ⁻¹' insert (axisPt x) (disc x r) : Set (NiemytzkiOver A)) K := by
    rintro x ⟨h, hxS⟩
    have hmem : Kᶜ ∈ 𝓝 (⟨axisPt x, h⟩ : NiemytzkiOver A) :=
      hK.isOpen_compl.mem_nhds (disjoint_left.1 hSK hxS)
    rw [nhds_subtype, ((hasBasis_nhds_axisPt x).comap _).mem_iff] at hmem
    obtain ⟨r, hr, hrK⟩ := hmem
    refine ⟨min r 1, lt_min hr one_pos, min_le_right _ _, disjoint_left.2 fun z hz hzK ↦ ?_⟩
    refine hrK ?_ hzK
    rcases hz with hz | hz
    · exact Or.inl hz
    · exact Or.inr (disc_mono (min_le_left _ _) hz)
  choose! r hr hr1 hrK using hpick
  have hCS : ∀ n, F n ∩ A ⊆ S₀ := fun n ↦ hFeq ▸ subset_iUnion (fun n ↦ F n ∩ A) n
  refine ⟨fun n ↦ Subtype.val ⁻¹' ⋃ x ∈ F n ∩ A, insert (axisPt x) (disc x (r x / 2)), ?_,
    fun n ↦ ⟨?_, ?_⟩⟩
  · rintro y ⟨hyS, hy⟩
    have hya : y.val = axisPt y.val.toPlane.1 := eq_axisPt hy
    have hyS₀ : y.val.toPlane.1 ∈ S₀ := ⟨hya ▸ y.property, by convert hyS; exact hya.symm⟩
    rw [hFeq] at hyS₀
    obtain ⟨n, hn⟩ := mem_iUnion.1 hyS₀
    exact mem_iUnion.2 ⟨n, mem_iUnion₂.2 ⟨_, hn, Or.inl hya⟩⟩
  · refine IsOpen.preimage continuous_subtypeVal (isOpen_biUnion fun x hx ↦ ?_)
    exact isOpen_insert_disc x (half_pos (hr x (hCS n hx)))
  · refine disjoint_left.2 fun y hy hyK ↦ ?_
    have hy' := continuous_subtypeVal.closure_preimage_subset _ hy
    have hsub := closure_iUnion_insert_disc_subset (C := F n ∩ A) (r := r)
      (fun x hx ↦ hr x (hCS n hx)) (fun x hx ↦ hr1 x (hCS n hx)) hy'
    rcases hsub with ⟨a, ha, hya⟩ | hy''
    · have haF : a ∈ F n := closure_minimal inter_subset_left (hFc n) ha
      have haA : a ∈ A := by
        have := y.property
        simp only [overSet, mem_ofPred_eq, ← hya, toPlane_axisPt] at this
        exact this trivial
      obtain ⟨h, haS⟩ := hCS n ⟨haF, haA⟩
      have : y = ⟨axisPt a, h⟩ := Subtype.ext hya.symm
      exact disjoint_left.1 hSK (this ▸ haS) hyK
    · obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 hy''
      exact disjoint_left.1 (hrK x (hCS n hx)) (Or.inr hyx) hyK

/-- **Separating covers in the Niemytzki plane over a `Q`-set.** If `K` is closed and disjoint
from `S`, then `S` is covered by countably many open sets whose closures miss `K`. -/
theorem hasSeparatingCover (hA : IsRealQSet A) {S K : Set (NiemytzkiOver A)} (hK : IsClosed K)
    (hSK : Disjoint S K) : HasSeparatingCover S K := by
  have h := HasSeparatingCover.union (hasSeparatingCover_upper hK hSK)
    (hasSeparatingCover_axis hA hK hSK)
  refine h.mono (fun y hy ↦ ?_) subset_rfl
  by_cases hya : y ∈ axisOver A
  · exact Or.inr ⟨hy, hya⟩
  · exact Or.inl ⟨hy, hya⟩

/-- **The Niemytzki plane over a `Q`-set is normal.** -/
theorem normalSpace (hA : IsRealQSet A) : NormalSpace (NiemytzkiOver A) :=
  ⟨fun _ _ hs ht hst ↦ hasSeparatingCovers_iff_separatedNhds.1
    ⟨hasSeparatingCover hA ht hst, hasSeparatingCover hA hs hst.symm⟩⟩

/-- **The Niemytzki plane over a `Q`-set is perfectly normal**: the complement of a closed set
`h` is covered by countably many open sets whose closures miss `h`, so `h` is the intersection
of the complements of those closures. -/
theorem perfectlyNormalSpace (hA : IsRealQSet A) : PerfectlyNormalSpace (NiemytzkiOver A) := by
  have := normalSpace hA
  refine ⟨fun h hh ↦ ?_⟩
  obtain ⟨u, hu, hu'⟩ := hasSeparatingCover hA hh (disjoint_compl_left (a := h))
  convert IsGδ.iInter_of_isOpen fun n ↦ (isClosed_closure (s := u n)).isOpen_compl
  ext y
  simp only [mem_iInter, mem_compl_iff]
  constructor
  · exact fun hy n hyu ↦ disjoint_left.1 (hu' n).2 hyu hy
  · intro hy
    by_contra hyh
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hu hyh)
    exact hy n (subset_closure hn)

/-- **The Niemytzki plane over a `Q`-set is countably paracompact** (Dowker's theorem, from
perfect normality). -/
theorem countablyParacompactSpace (hA : IsRealQSet A) :
    CountablyParacompactSpace (NiemytzkiOver A) :=
  have := perfectlyNormalSpace hA
  inferInstance

end NiemytzkiOver

end TopologyByExample
