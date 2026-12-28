/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.RayChains
import TopologyByExample.OpenProblems.Resolved.RealCurves

/-!
# Weakly chainable real curves without a common preimage

A real curve is a metric continuum which is a continuous one-to-one image of the real line. Lelek
asked whether some real curve can be mapped onto every weakly chainable real curve. There is none.

Let `e` be a continuous bijection of the line onto a continuum `X`. Either some compact interval
contains the limits of both ends of the line, or, after a reflection, the limits of the positive
end lie outside every bounded interval on the negative side. A curve of the first kind has no map
onto a line whose one end approaches the other, entire end, and a curve of the second kind has no
map onto two copies of a ray, oscillating towards an arc in itself, joined at their first points.
Both of these curves are images of chainable continua.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Metric
open TopologyByExample.LineCurve TopologyByExample.LineEnds TopologyByExample.RayChains
open TopologyByExample.RealCurves

namespace TopologyByExample.OpenProblems.Resolved.LelekCurves

private theorem thin_curve {E : Type*} [MetricSpace E] {a : ℝ → E} (ha : Continuous a) {s : ℝ}
    (hs : 0 ≤ s) {Q : Set E} (hQ : IsClosed Q) (haQ : ∀ t ≥ 1, a t ∈ Q)
    (h : ∀ ε > 0, ∃ ψ : E → ℝ, Continuous ψ ∧ (∀ x ∈ Q, 0 ≤ ψ x) ∧ (∀ n : ℕ, ψ (a (n + 1)) = 0) ∧
      ∀ x ∈ Q, ∀ y ∈ Q, ψ x = ψ y → dist x y < ε) :
    Thin (chain fun t ↦ curve a (t - s)) (0, curve a (0 - s)) := by
  refine thin_chain ((continuous_curve ha).comp (by fun_prop)) fun ε hε T₀ ↦ ?_
  obtain ⟨ψ, hψ, h0, h1, h2⟩ := h ε hε
  obtain ⟨n, hn⟩ := exists_nat_ge (max T₀ (ε⁻¹))
  have hn0 : (0 : ℝ) ≤ n := n.cast_nonneg
  have hδ : ((n : ℝ) + 1)⁻¹ < ε := by
    rw [inv_lt_comm₀ (by linarith) hε]
    linarith [le_max_right T₀ (ε⁻¹)]
  refine ⟨n + 1 + s, by linarith [le_max_left T₀ (ε⁻¹)],
    Q ×ˢ Icc 0 ((n : ℝ) + 1)⁻¹ ×ˢ Icc 0 ((n : ℝ) + 1)⁻¹,
    hQ.prod (isClosed_Icc.prod isClosed_Icc), fun t ht ↦ ?_, fun z ↦ ψ z.1, by fun_prop,
    fun z hz ↦ h0 _ hz.1, ?_, fun x hx y hy hxy ↦ ?_⟩
  · have h3 : (n : ℝ) + 1 ≤ t - s := by linarith [ht.le]
    have h4 := lev_le_inv (t := t - s) (by linarith)
    have h5 : (t - s)⁻¹ ≤ ((n : ℝ) + 1)⁻¹ := inv_anti₀ (by linarith) h3
    exact ⟨haQ _ (by linarith), ⟨lev_nonneg _, h4.1.trans h5⟩, mid_nonneg _, h4.2.trans h5⟩
  · change ψ (a (n + 1 + s - s)) = 0
    rw [add_sub_cancel_right, h1]
  · have h3 := Real.dist_le_of_mem_Icc hx.2.1 hy.2.1
    have h4 := Real.dist_le_of_mem_Icc hx.2.2 hy.2.2
    rw [sub_zero] at h3 h4
    exact max_lt (h2 _ hx.1 _ hy.1 hxy) (max_lt (h3.trans_lt hδ) (h4.trans_lt hδ))

/-- The ray, seen as a chainable continuum. -/
private noncomputable def rayChain : Set (ℝ × ℝ × ℝ × ℝ) := chain fun t ↦ ray (t - 2)

private theorem thin_rayChain : Thin rayChain (0, ray (-2)) := by
  rw [← zero_sub (2 : ℝ)]
  refine thin_curve continuous_rayBase zero_le_two (Q := Iic 0) isClosed_Iic
    (fun t _ ↦ (rayBase_mem t).2) fun ε hε ↦ ⟨fun x ↦ -x, by fun_prop,
      fun x hx ↦ neg_nonneg.mpr hx, fun n ↦ ?_, fun x _ y _ hxy ↦ ?_⟩
  · rw [rayBase_of_nonneg (by positivity), wave_natCast, neg_zero]
    exact neg_zero
  · rw [neg_inj.mp hxy, dist_self]
    exact hε

private theorem isCompact_rayChain : IsCompact rayChain :=
  isCompact_chain isCompact_range_ray fun _ _ ↦ mem_range_self _

private theorem isConnected_rayChain : IsConnected rayChain := isConnected_chain (by fun_prop)

private theorem mem_rayChain {t : ℝ} (ht : 0 ≤ t) : (t / (1 + t), ray (t - 2)) ∈ rayChain :=
  mem_chain (p := fun t ↦ ray (t - 2)) ht

private theorem first_mem : ((0 : ℝ), ray (-2)) ∈ rayChain := by simpa using mem_rayChain le_rfl

private theorem snd_mem {z : ℝ × ℝ × ℝ × ℝ} (hz : z ∈ rayChain) : z.2 ∈ range ray :=
  closure_minimal (by rintro _ ⟨t, -, rfl⟩; exact mem_range_self _)
    (isCompact_range_ray.isClosed.preimage continuous_snd) hz

private theorem exists_rayChain {w : ℝ × ℝ × ℝ} (hw : w ∈ range ray) :
    ∃ z ∈ rayChain, z.2 = w := by
  obtain ⟨s, rfl⟩ := hw
  rcases le_total (-2) s with h | h
  · refine ⟨_, mem_rayChain (t := s + 2) (by linarith), ?_⟩
    simp
  · exact ⟨_, first_mem, (ray_of_le h).symm⟩

private theorem weaklyChainable_double : IsWeaklyChainableContinuum (range double) := by
  have hmaps (z : ↥(rayChain ×ˢ {(0, ray (-2))} ∪ {(0, ray (-2))} ×ˢ rayChain)) :
      (z.val.1.2, z.val.2.2) ∈ range double := by
    rw [range_double]
    rcases z.property with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact .inl ⟨snd_mem h1, congrArg Prod.snd h2⟩
    · exact .inr ⟨congrArg Prod.snd h1, snd_mem h2⟩
  refine ⟨(isRealCurve_range continuous_double injective_double isCompact_range_double).1,
    _, inferInstance, fun z ↦ ⟨_, hmaps z⟩,
    isChainableContinuum_wedge isCompact_rayChain isConnected_rayChain nontrivial_chain first_mem
      thin_rayChain, Continuous.subtype_mk (by fun_prop) hmaps, ?_⟩
  rintro ⟨w, hw⟩
  rw [range_double] at hw
  rcases hw with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · obtain ⟨z, hz, hzw⟩ := exists_rayChain h1
    exact ⟨⟨(z, 0, ray (-2)), .inl ⟨hz, rfl⟩⟩, Subtype.ext (Prod.ext hzw h2.symm)⟩
  · obtain ⟨z, hz, hzw⟩ := exists_rayChain h2
    exact ⟨⟨((0, ray (-2)), z), .inr ⟨rfl, hz⟩⟩, Subtype.ext (Prod.ext h1.symm hzw)⟩

/-- The base of a ray which runs back and forth in `rayChain`. -/
private noncomputable def swingBase (t : ℝ) : ℝ × ℝ × ℝ × ℝ :=
  (swing t / (1 + swing t), ray (swing t - 2))

private theorem continuous_swingBase : Continuous swingBase :=
  (continuous_swing.div (by fun_prop) fun t ↦ by linarith [swing_nonneg t]).prodMk (by fun_prop)

private theorem swingBase_mem (t : ℝ) : swingBase t ∈ rayChain := mem_rayChain (swing_nonneg t)

/-- The second curve, seen as the image of a chainable continuum. -/
private noncomputable def chaseChain : Set (ℝ × (ℝ × ℝ × ℝ × ℝ) × ℝ × ℝ) :=
  chain fun t ↦ curve swingBase (t - 0)

private theorem thin_chaseChain : Thin chaseChain (0, curve swingBase (0 - 0)) := by
  refine thin_curve continuous_swingBase le_rfl isCompact_rayChain.isClosed
    (fun t _ ↦ swingBase_mem t) fun ε hε ↦ ?_
  obtain ⟨φ, h1, h2, h3, h4⟩ := thin_rayChain ε hε
  refine ⟨φ, h1, h2, fun n ↦ ?_, h4⟩
  rw [swingBase, swing_natCast, zero_div, zero_sub, h3]

private theorem weaklyChainable_chase : IsWeaklyChainableContinuum (range chase) := by
  have hc := continuous_swingBase
  have hcC : IsCompact chaseChain := isCompact_chain
    (isCompact_rayChain.prod (isCompact_Icc.prod isCompact_Icc)) fun t _ ↦
      ⟨swingBase_mem _, ⟨lev_nonneg _, (lev_le_one _).1⟩, mid_nonneg _, (lev_le_one _).2⟩
  let F (z : ℝ × (ℝ × ℝ × ℝ × ℝ) × ℝ × ℝ) : (ℝ × ℝ × ℝ) × ℝ × ℝ := (z.2.1.2, z.2.2)
  have hF : Continuous F := by fun_prop
  have hFt {t : ℝ} (ht : 0 ≤ t) : F (t / (1 + t), curve swingBase (t - 0)) = chase t := by
    rw [sub_zero, chase, curve, curve, chaseBase_of_nonneg ht]
    rfl
  have hmem {t : ℝ} (ht : 0 ≤ t) : chase t ∈ F '' chaseChain :=
    ⟨_, mem_chain (p := fun t ↦ curve swingBase (t - 0)) ht, hFt ht⟩
  have hmaps (z : chaseChain) : F z.val ∈ range chase := by
    refine closure_minimal ?_ (isCompact_range_chase.isClosed.preimage hF) z.property
    rintro _ ⟨t, ht, rfl⟩
    exact ⟨t, (hFt ht).symm⟩
  refine ⟨(isRealCurve_range continuous_chase injective_chase isCompact_range_chase).1,
    chaseChain, inferInstance, fun z ↦ ⟨_, hmaps z⟩, isChainableContinuum_of_maps hcC
      (isConnected_chain ((continuous_curve hc).comp (by fun_prop))) nontrivial_chain
      fun ε hε ↦ ?_, Continuous.subtype_mk (by fun_prop) hmaps, ?_⟩
  · obtain ⟨φ, h1, -, -, h4⟩ := thin_chaseChain ε hε
    exact ⟨φ, h1, h4⟩
  · suffices h : ∀ t, chase t ∈ F '' chaseChain by
      rintro ⟨_, t, rfl⟩
      obtain ⟨z, hz, hzt⟩ := h t
      exact ⟨⟨z, hz⟩, Subtype.ext hzt⟩
    intro t
    rcases le_total 0 t with ht | ht
    · exact hmem ht
    choose s hs hs1 hst using fun n : ℕ ↦ exists_swing (neg_nonneg.mpr ht) n
    have hs0 : Tendsto (fun n ↦ (s n)⁻¹) atTop (𝓝 0) :=
      tendsto_inv_atTop_zero.comp (tendsto_atTop_mono hs tendsto_natCast_atTop_atTop)
    refine (hcC.image hF).isClosed.mem_of_tendsto (f := fun n ↦ chase (s n)) (b := atTop) ?_
      (.of_forall fun n ↦ hmem (zero_le_one.trans (hs1 n)))
    have h1 : chase t = (ray (-2 - t), 0, 0) := by
      rw [chase, curve, chaseBase_of_nonpos ht, lev_of_nonpos ht, mid_of_nonpos ht]
    have h2 (n : ℕ) : chase (s n) = (ray (-2 - t), lev (s n), mid (s n)) := by
      rw [chase, curve, chaseBase_of_nonneg (zero_le_one.trans (hs1 n)), hst n]
      ring_nf
    rw [h1, funext h2]
    refine tendsto_const_nhds.prodMk_nhds (.prodMk_nhds ?_ ?_)
    · exact squeeze_zero (fun n ↦ lev_nonneg _) (fun n ↦ (lev_le_inv (hs1 n)).1) hs0
    · exact squeeze_zero (fun n ↦ mid_nonneg _) (fun n ↦ (lev_le_inv (hs1 n)).2) hs0

/-- No real curve can be mapped onto every weakly chainable real curve. -/
theorem op3613 :
    ¬ HoustonAndNadlerContinua.LelekRealCurveMappingOntoWeaklyChainableRealCurves := by
  rintro ⟨X, _, ⟨⟨⟨_, _, _, _⟩, _⟩, e, he, hb⟩, h⟩
  have hdouble := h (range double)
    (isRealCurve_range continuous_double injective_double isCompact_range_double)
    weaklyChainable_double
  obtain ⟨f, hf, hfs⟩ := hdouble
  rcases bounded_or_nested he hb with ⟨N, hN⟩ | hn | hn
  · obtain ⟨g, hg, hgs⟩ := h (range chase)
      (isRealCurve_range continuous_chase injective_chase isCompact_range_chase)
      weaklyChainable_chase
    exact not_surjective_chase he hb.2 hN hg hgs
  · exact not_surjective_double he hb.2 hn hf hfs
  · exact not_surjective_double (he.comp continuous_neg) (hb.2.comp neg_surjective) hn hf hfs

end TopologyByExample.OpenProblems.Resolved.LelekCurves
