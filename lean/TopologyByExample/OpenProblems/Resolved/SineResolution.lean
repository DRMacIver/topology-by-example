/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Topology.Connected.Clopen

/-!
# A resolution of the unit interval by sine curves

Replace every point `p` of the unit interval `I` by a copy of the interval `J = [-1, 1]`, in such a
way that the points `q` near `p` approach the point `s` of this copy when `sin (1 / |q - p|)`
approaches `s`. The resulting space is realized here as a closed subspace of the product of `I` and
the power `J^I`. It is a Hausdorff continuum. Every nonempty open subset contains the preimage of a
nondegenerate interval, which is a subcontinuum with nonempty interior; hence the space is almost
connected im kleinen at each point. No point has arbitrarily small connected neighbourhoods, so the
space is connected im kleinen at no point.

The question whether this is possible is Problem 158, due to H. S. Davis and P. H. Doyle, in
W. Lewis's list of problems in continuum theory. Resolutions of this kind go back to V. V. Fedorchuk
and S. Watson.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SineResolution

open PearlTopologyProceedings2

/-- The base interval. -/
abbrev I : Type := unitInterval

/-- The fibre. -/
abbrev J : Type := Icc (-1 : ℝ) 1

/-- The attaching function at `p`. -/
noncomputable def f (p q : I) : J :=
  ⟨Real.sin |(q : ℝ) - p|⁻¹, Real.neg_one_le_sin _, Real.sin_le_one _⟩

theorem continuousAt_f {p q : I} (h : q ≠ p) : ContinuousAt (f p) q := by
  refine IsEmbedding.subtypeVal.continuousAt_iff.2 ?_
  have h1 : |(q : ℝ) - p| ≠ 0 := abs_ne_zero.2 (sub_ne_zero.2 fun h' ↦ h (Subtype.ext h'))
  have h2 : ContinuousAt (fun q : I ↦ |(q : ℝ) - p|) q := by fun_prop
  exact Real.continuous_sin.continuousAt.comp (h2.inv₀ h1)

/-- All values are taken between two points, arbitrarily near to the first one. -/
theorem exists_between_value {p q : I} (h : p ≠ q) (s : J) {ε : ℝ} (hε : 0 < ε) :
    ∃ r : I, f p r = s ∧ |(r : ℝ) - p| < ε ∧ (p < r ∧ r < q ∨ q < r ∧ r < p) := by
  have hd : 0 < |(q : ℝ) - p| := abs_pos.2 (sub_ne_zero.2 fun h' ↦ h (Subtype.ext h'.symm))
  set d := |(q : ℝ) - p|
  obtain ⟨n, hn⟩ := exists_nat_gt (d⁻¹ + ε⁻¹ + 2)
  let θ : ℝ := Real.arcsin s + n * (2 * Real.pi)
  have hsin : Real.sin θ = s := by
    rw [Real.sin_add_nat_mul_two_pi, Real.sin_arcsin s.property.1 s.property.2]
  have hd' := inv_pos.2 hd
  have hε' := inv_pos.2 hε
  have hθ : d⁻¹ + ε⁻¹ < θ := by
    have h1 := Real.neg_pi_div_two_le_arcsin (s : ℝ)
    have h2 := Real.two_le_pi
    have h3 := Real.pi_le_four
    have h4 : (n : ℝ) * 1 ≤ n * (2 * Real.pi) := by gcongr; linarith
    have : -2 ≤ Real.arcsin s := by linarith
    linarith
  have hθ0 : 0 < θ := by linarith
  have h1 : θ⁻¹ < d := inv_lt_of_inv_lt₀ hd (by linarith)
  have h2 : θ⁻¹ < ε := inv_lt_of_inv_lt₀ hε (by linarith)
  have h0 := inv_pos.2 hθ0
  have hval (r : I) (hr : |(r : ℝ) - p| = θ⁻¹) : f p r = s := by
    refine Subtype.ext ?_
    change Real.sin |(r : ℝ) - p|⁻¹ = s
    rw [hr, inv_inv, hsin]
  rcases lt_or_gt_of_ne h with hlt | hlt
  · have hlt' : (p : ℝ) < q := hlt
    have h3 : d = q - p := abs_of_pos (sub_pos.2 hlt')
    let r : I := ⟨p + θ⁻¹, by linarith [p.property.1], by linarith [q.property.2]⟩
    have hr : |(r : ℝ) - p| = θ⁻¹ := by
      rw [show (r : ℝ) - p = θ⁻¹ from add_sub_cancel_left _ _, abs_of_pos h0]
    refine ⟨r, hval r hr, hr ▸ h2, Or.inl ⟨?_, ?_⟩⟩
    · exact show (p : ℝ) < p + θ⁻¹ by linarith
    · exact show (p : ℝ) + θ⁻¹ < q by linarith
  · have hlt' : (q : ℝ) < p := hlt
    have h3 : d = p - q := by
      rw [← abs_of_pos (sub_pos.2 hlt'), abs_sub_comm]
    let r : I := ⟨p - θ⁻¹, by linarith [q.property.1], by linarith [p.property.2]⟩
    have hr : |(r : ℝ) - p| = θ⁻¹ := by
      rw [show (r : ℝ) - p = -θ⁻¹ from by simp [r], abs_neg, abs_of_pos h0]
    refine ⟨r, hval r hr, hr ▸ h2, Or.inr ⟨?_, ?_⟩⟩
    · exact show (q : ℝ) < p - θ⁻¹ by linarith
    · exact show (p : ℝ) - θ⁻¹ < p by linarith

theorem frequently_value (p : I) (s : J) : ∃ᶠ q in 𝓝[≠] p, f p q = s := by
  rw [frequently_iff]
  intro U hU
  obtain ⟨ε, hε, hεU⟩ := Metric.mem_nhdsWithin_iff.1 hU
  obtain ⟨q, hq⟩ := exists_ne p
  obtain ⟨r, hr, hrε, hr'⟩ := exists_between_value hq.symm s hε
  refine ⟨r, hεU ⟨?_, ?_⟩, hr⟩
  · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    exact hrε
  · rcases hr' with h | h
    · exact h.1.ne'
    · exact h.2.ne

/-- The underlying set of the resolution. -/
def carrier : Set (I × (I → J)) := {z | ∀ p, z.1 = p ∨ z.2 p = f p z.1}

/-- The resolution of the interval. -/
abbrev S : Type := carrier

theorem isClosed_carrier : IsClosed carrier := by
  have h : carrier = ⋂ p, {z | z.1 = p ∨ z.2 p = f p z.1} := by
    ext z
    simp [carrier]
  rw [h]
  refine isClosed_iInter fun p ↦ isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun z hz ↦ ?_)
  have hz : ¬ (z.1 = p ∨ z.2 p = f p z.1) := hz
  rw [not_or] at hz
  have h1 : ∀ᶠ w : I × (I → J) in 𝓝 z, w.1 ≠ p :=
    continuous_fst.continuousAt.eventually_ne hz.1
  have h2 : ContinuousAt (fun w : I × (I → J) ↦ (w.2 p, f p w.1)) z :=
    ((continuous_apply p).comp continuous_snd).continuousAt.prodMk
      ((continuousAt_f hz.1).comp (f := fun w : I × (I → J) ↦ w.1) continuous_fst.continuousAt)
  have h3 : ∀ᶠ w : I × (I → J) in 𝓝 z, w.2 p ≠ f p w.1 :=
    h2.eventually (isClosed_diagonal.isOpen_compl.mem_nhds hz.2)
  filter_upwards [h1, h3] with w hw1 hw3 hw
  exact hw.elim hw1 hw3

instance : CompactSpace S := isCompact_iff_compactSpace.1 isClosed_carrier.isCompact

/-- The projection to the interval. -/
def π (z : S) : I := z.val.1

theorem continuous_π : Continuous π := continuous_fst.comp continuous_subtypeVal

theorem coord_eq {z : S} {p : I} (h : π z ≠ p) : z.val.2 p = f p (π z) :=
  (z.property p).resolve_left h

open Classical in
/-- The point of the fibre over `p` with parameter `s`. -/
noncomputable def pt (p : I) (s : J) : S :=
  ⟨(p, fun p' ↦ if p = p' then s else f p' p), fun p' ↦ by
    by_cases h : p = p'
    · exact Or.inl h
    · exact Or.inr (ite_eq_right h)⟩

theorem pt_coord (p : I) (s : J) : (pt p s).val.2 p = s := by
  simp [pt]

theorem eq_pt (z : S) : z = pt (π z) (z.val.2 (π z)) := by
  refine Subtype.ext (Prod.ext rfl (funext fun p ↦ ?_))
  by_cases h : π z = p
  · subst h
    exact (pt_coord _ _).symm
  · rw [coord_eq h]
    exact (coord_eq (z := pt (π z) (z.val.2 (π z))) h).symm

theorem continuous_pt (p : I) : Continuous (pt p) := by
  classical
  refine Continuous.subtype_mk (continuous_const.prodMk (continuous_pi fun p' ↦ ?_)) _
  by_cases h : p = p'
  · simpa only [h, ite_true] using continuous_id'
  · simpa only [h, ite_false] using continuous_const

theorem isConnected_fibre (p : I) : IsConnected (π ⁻¹' {p}) := by
  have h : π ⁻¹' {p} = range (pt p) := by
    ext z
    constructor
    · intro hz
      have hz : π z = p := hz
      subst hz
      exact ⟨_, (eq_pt z).symm⟩
    · rintro ⟨s, rfl⟩
      rfl
  rw [h]
  have : ConnectedSpace J := Subtype.connectedSpace (isConnected_Icc (by norm_num))
  exact isConnected_range (continuous_pt p)

theorem isConnected_preimage {A : Set I} (hA : IsClosed A) (hc : IsConnected A) :
    IsConnected (π ⁻¹' A) := by
  have hs : Function.Surjective π := fun p ↦ ⟨pt p ⟨0, by norm_num, by norm_num⟩, rfl⟩
  exact (continuous_π.isClosedMap.isQuotientMap continuous_π
    hs).isCoinducing.isConnected_preimage_of_isClosed isConnected_fibre hA hc

theorem isContinuum : IsContinuum S := by
  refine ⟨?_, inferInstance, ?_, inferInstance⟩
  · let s : J := ⟨0, by norm_num, by norm_num⟩
    exact ⟨pt 0 s, pt 1 s, fun h ↦ zero_ne_one (congrArg π h)⟩
  · rw [connectedSpace_iff_univ, ← preimage_univ (f := π)]
    exact isConnected_preimage isClosed_univ isConnected_univ

/-- An open set contains all fibres over an open set of parameters accumulating at the projection of
a given point. -/
theorem frequently_fibre_subset {O : Set S} (hO : IsOpen O) {z : S} (hz : z ∈ O) :
    ∃ᶠ q in 𝓝[≠] (π z), ∀ᶠ r in 𝓝 q, π ⁻¹' {r} ⊆ O := by
  obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hO
  obtain ⟨W, V', hW, hV', hzW, hzV', hWV⟩ := isOpen_prod_iff.1 hO' z.val.1 z.val.2 hz
  obtain ⟨F, V, hV, hFV⟩ := isOpen_pi_iff.1 hV' _ hzV'
  set p := π z
  have h1 : ∀ᶠ q in 𝓝[≠] p, q ∈ W := nhdsWithin_le_nhds (hW.mem_nhds hzW)
  have h2 : ∀ᶠ q in 𝓝[≠] p, ∀ p' ∈ F, p' ≠ p → q ≠ p' ∧ f p' q ∈ V p' := by
    refine nhdsWithin_le_nhds ((Finset.eventually_all F).2 fun p' hp' ↦ ?_)
    by_cases hpp : p' = p
    · exact Eventually.of_forall fun q h ↦ (h hpp).elim
    · have h3 : f p' p ∈ V p' := by
        rw [← coord_eq (z := z) (Ne.symm hpp)]
        exact (hV p' hp').2
      filter_upwards [eventually_ne_nhds (Ne.symm hpp),
        (continuousAt_f (Ne.symm hpp)).eventually ((hV p' hp').1.mem_nhds h3)] with q hq hq' _
      exact ⟨hq, hq'⟩
  have h4 : ∀ᶠ q in 𝓝[≠] p, q ≠ p := self_mem_nhdsWithin
  refine ((frequently_value p (z.val.2 p)).and_eventually (h1.and (h2.and h4))).mono ?_
  rintro q ⟨hqs, hqW, hqF, hqp⟩
  have h5 : ∀ᶠ r in 𝓝 q, ∀ p' ∈ F, r ≠ p' ∧ f p' r ∈ V p' := by
    refine (Finset.eventually_all F).2 fun p' hp' ↦ ?_
    have h6 : q ≠ p' ∧ f p' q ∈ V p' := by
      by_cases hpp : p' = p
      · rw [hpp]
        refine ⟨hqp, ?_⟩
        rw [hqs]
        exact (hV p (hpp ▸ hp')).2
      · exact hqF p' hp' hpp
    exact (eventually_ne_nhds h6.1).and
      ((continuousAt_f h6.1).eventually ((hV p' hp').1.mem_nhds h6.2))
  filter_upwards [hW.mem_nhds hqW, h5] with r hrW hr w hw
  have hw : π w = r := hw
  refine hWV ⟨show π w ∈ W from hw ▸ hrW, hFV fun p' hp' ↦ ?_⟩
  obtain ⟨h7, h8⟩ := hr p' hp'
  rw [coord_eq (hw ▸ h7), hw]
  exact h8

/-- Every point is a point of almost connectedness im kleinen. -/
theorem almost_connected (p : S) (A : Set S) (hA : IsClosed A) (hp : p ∈ interior (JonesT A)) :
    p ∈ interior A := by
  by_contra hpA
  obtain ⟨z, hz, hzA⟩ : ∃ z ∈ interior (JonesT A), z ∉ A := by
    by_contra hall
    push Not at hall
    exact hpA (interior_maximal hall isOpen_interior hp)
  obtain ⟨q, hq⟩ := (frequently_fibre_subset (isOpen_interior.sdiff hA) ⟨hz, hzA⟩).exists
  obtain ⟨b, c, hqb, hbc, hsub⟩ := exists_Icc_mem_subset_of_mem_nhds hq
  have hW : π ⁻¹' Icc b c ⊆ interior (JonesT A) \ A := fun w hw ↦ hsub hw rfl
  let w : S := pt q ⟨0, by norm_num, by norm_num⟩
  have hw : w ∈ interior (π ⁻¹' Icc b c) :=
    mem_interior_iff_mem_nhds.2 (continuous_π.continuousAt.preimage_mem_nhds hbc)
  obtain ⟨v, hv, hvA⟩ := interior_subset (hW (interior_subset hw)).1 (π ⁻¹' Icc b c)
    (isClosed_Icc.preimage continuous_π).isCompact
    (isConnected_preimage isClosed_Icc (isConnected_Icc (hqb.1.trans hqb.2))) hw
  exact (hW hv).2 hvA

/-- No point has arbitrarily small connected neighbourhoods. -/
theorem not_connected (z : S) : ∃ U : Set S, IsOpen U ∧ z ∈ U ∧
    ∀ K : Set S, IsPreconnected K → z ∈ interior K → ¬ K ⊆ U := by
  set p := π z
  have hc : Continuous fun w : S ↦ ((w.val.2 p : J) : ℝ) :=
    continuous_subtypeVal.comp
      ((continuous_apply p).comp (continuous_snd.comp continuous_subtypeVal))
  refine ⟨{w | |((w.val.2 p : J) : ℝ) - z.val.2 p| < 1 / 2},
    isOpen_lt (hc.sub continuous_const).abs continuous_const, by simp, fun K hK hzK hKU ↦ ?_⟩
  obtain ⟨s, hs⟩ : ∃ s : J, 1 / 2 ≤ |(s : ℝ) - z.val.2 p| := by
    rcases le_total ((z.val.2 p : J) : ℝ) 0 with h | h
    · refine ⟨⟨1, by norm_num, le_rfl⟩, le_trans ?_ (le_abs_self _)⟩
      change 1 / 2 ≤ (1 : ℝ) - z.val.2 p
      linarith
    · refine ⟨⟨-1, le_rfl, by norm_num⟩, le_trans ?_ (neg_le_abs _)⟩
      change 1 / 2 ≤ -((-1 : ℝ) - z.val.2 p)
      linarith
  obtain ⟨q, hq, hqp⟩ := ((frequently_fibre_subset isOpen_interior hzK).and_eventually
    (self_mem_nhdsWithin : ∀ᶠ q in 𝓝[≠] p, q ≠ p)).exists
  obtain ⟨r, hr, -, hrb⟩ := exists_between_value (Ne.symm hqp) s one_pos
  have hqK : q ∈ π '' K :=
    ⟨pt q s, interior_subset (hq.self_of_nhds (show pt q s ∈ π ⁻¹' {q} from rfl)), rfl⟩
  have hpK : p ∈ π '' K := ⟨z, interior_subset hzK, rfl⟩
  have ho := (hK.image π continuous_π.continuousOn).ordConnected
  have hrK : r ∈ π '' K := by
    rcases hrb with h | h
    · exact ho.out hpK hqK ⟨h.1.le, h.2.le⟩
    · exact ho.out hqK hpK ⟨h.1.le, h.2.le⟩
  obtain ⟨w, hw, rfl⟩ := hrK
  have hwp : π w ≠ p := by
    rcases hrb with h | h
    · exact h.1.ne'
    · exact h.2.ne
  have h1 : |((w.val.2 p : J) : ℝ) - z.val.2 p| < 1 / 2 := hKU hw
  rw [coord_eq hwp, hr] at h1
  exact not_le.2 h1 hs

/-- TBE-OP-3797: a Hausdorff continuum which is almost connected im kleinen at every point need not
be connected im kleinen at any point. -/
theorem op3797 : ¬ Lewis158DavisDoyleAlmostCikImpliesCikPoint := by
  intro h
  obtain ⟨p, hp⟩ := h S isContinuum almost_connected
  obtain ⟨U, hU, hpU, hK⟩ := not_connected p
  obtain ⟨K, -, hKc, hpK, hKU⟩ := hp U hU hpU
  exact hK K hKc.isPreconnected hpK hKU

end TopologyByExample.OpenProblems.Resolved.SineResolution
