/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.HeisQuotient
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic

/-!
# Lifting self-maps of the Heisenberg quotient

Every continuous self-map of the quotient of the real times the `2`-adic Heisenberg group by the
diagonal lattice lifts to the product. A map on a compact zero-dimensional space lifts because
the space is a finite union of small congruence cosets, and the real factor is contractible.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.HeisenbergNilmanifold

/-- The congruence subgroup of level `2 ^ K` of the `2`-adic Heisenberg group. -/
@[expose] public noncomputable def congSubgroup (K : ℕ) : Subgroup (Heis ℤ_[2]) :=
  (Heis.map (PadicInt.toZModPow K : ℤ_[2] →+* ZMod (2 ^ K))).ker

public instance (K : ℕ) : (congSubgroup K).Normal := by unfold congSubgroup; infer_instance

private theorem mem_ker_iff (K : ℕ) (x : ℤ_[2]) :
    PadicInt.toZModPow K x = 0 ↔ (2 : ℤ_[2]) ^ K ∣ x := by
  rw [← RingHom.mem_ker, PadicInt.ker_toZModPow, Ideal.mem_span_singleton]
  norm_cast

/-- Membership in the congruence subgroup in terms of coordinates. -/
public theorem mem_congSubgroup {K : ℕ} {u : Heis ℤ_[2]} : u ∈ congSubgroup K ↔
    (2 : ℤ_[2]) ^ K ∣ u.a ∧ (2 : ℤ_[2]) ^ K ∣ u.b ∧ (2 : ℤ_[2]) ^ K ∣ u.c := by
  rw [congSubgroup, MonoidHom.mem_ker, Heis.ext_iff]
  simp [mem_ker_iff]

private theorem isOpen_dvd (K : ℕ) : IsOpen {x : ℤ_[2] | (2 : ℤ_[2]) ^ K ∣ x} := by
  have : {x : ℤ_[2] | (2 : ℤ_[2]) ^ K ∣ x} = Metric.closedBall 0 ((2 : ℝ) ^ (-K : ℤ)) := by
    ext x
    rw [mem_ofPred_eq, mem_closedBall_zero_iff, ← Ideal.mem_span_singleton]
    exact_mod_cast (PadicInt.norm_le_pow_iff_mem_span_pow (p := 2) x K).symm
  rw [this]
  exact IsUltrametricDist.isOpen_closedBall _ (by positivity)

/-- The congruence subgroups are open. -/
public theorem isOpen_congSubgroup (K : ℕ) : IsOpen (congSubgroup K : Set (Heis ℤ_[2])) := by
  have : (congSubgroup K : Set (Heis ℤ_[2])) = Heis.a ⁻¹' {x | (2 : ℤ_[2]) ^ K ∣ x} ∩
      (Heis.b ⁻¹' {x | (2 : ℤ_[2]) ^ K ∣ x} ∩ Heis.c ⁻¹' {x | (2 : ℤ_[2]) ^ K ∣ x}) := by
    ext u; exact mem_congSubgroup
  rw [this]
  exact ((isOpen_dvd K).preimage (by fun_prop)).inter (((isOpen_dvd K).preimage (by fun_prop)).inter
    ((isOpen_dvd K).preimage (by fun_prop)))

private theorem congSubgroup_anti {K L : ℕ} (h : K ≤ L) : congSubgroup L ≤ congSubgroup K := by
  intro u hu
  rw [mem_congSubgroup] at hu ⊢
  have := pow_dvd_pow (2 : ℤ_[2]) h
  exact ⟨this.trans hu.1, this.trans hu.2.1, this.trans hu.2.2⟩

private theorem exists_congSubgroup_subset {V : Set (Heis ℤ_[2])} (hV : V ∈ 𝓝 1) :
    ∃ K, (congSubgroup K : Set (Heis ℤ_[2])) ⊆ V := by
  have h1 : Heis.coordsHomeo.symm ⁻¹' V ∈ 𝓝 ((0, 0, 0) : ℤ_[2] × ℤ_[2] × ℤ_[2]) :=
    Heis.coordsHomeo.symm.continuous.continuousAt.preimage_mem_nhds hV
  obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.1 h1
  obtain ⟨K, hK⟩ := PadicInt.exists_pow_neg_lt 2 hε
  refine ⟨K, fun u hu ↦ ?_⟩
  have small {x : ℤ_[2]} (hx : (2 : ℤ_[2]) ^ K ∣ x) : dist x 0 < ε := by
    rw [dist_zero_right]
    refine lt_of_le_of_lt ?_ hK
    rw [PadicInt.norm_le_pow_iff_mem_span_pow, Ideal.mem_span_singleton]
    exact_mod_cast hx
  have hu' := mem_congSubgroup.1 hu
  have : (u.a, u.b, u.c) ∈ Heis.coordsHomeo.symm ⁻¹' V := by
    refine hb ?_
    rw [Metric.mem_ball, Prod.dist_eq, Prod.dist_eq]
    exact max_lt (small hu'.1) (max_lt (small hu'.2.1) (small hu'.2.2))
  exact this

/-- A property of small sets holds on all cosets of some congruence subgroup. -/
public theorem exists_level (P : Set (Heis ℤ_[2]) → Prop) (mono : ∀ S T, S ⊆ T → P T → P S)
    (h : ∀ c, ∃ N ∈ 𝓝 c, P N) : ∃ K, ∀ c, P {d | c⁻¹ * d ∈ congSubgroup K} := by
  choose N hN hP using h
  have h1 (c : Heis ℤ_[2]) : ∃ K, ∀ u ∈ congSubgroup K, c * u ∈ N c := by
    have : (fun u ↦ c * u) ⁻¹' N c ∈ 𝓝 (1 : Heis ℤ_[2]) :=
      (continuous_const_mul c).continuousAt.preimage_mem_nhds (by simpa using hN c)
    obtain ⟨K, hK⟩ := exists_congSubgroup_subset this
    exact ⟨K, hK⟩
  choose k hk using h1
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover
    (fun c ↦ (fun d ↦ c⁻¹ * d) ⁻¹' (congSubgroup (k c) : Set (Heis ℤ_[2])))
    (fun c ↦ (isOpen_congSubgroup _).preimage (continuous_const_mul _))
    (fun c _ ↦ mem_iUnion.2 ⟨c, by simp⟩)
  refine ⟨t.sup k, fun c ↦ ?_⟩
  obtain ⟨e, he, hc⟩ := mem_iUnion₂.1 (ht (mem_univ c))
  refine mono _ _ (fun d hd ↦ ?_) (hP e)
  have : e⁻¹ * d ∈ congSubgroup (k e) := by
    have := mul_mem hc (congSubgroup_anti (Finset.le_sup he) hd)
    simpa [mul_assoc] using this
  simpa using hk e _ this

private theorem lift_zeroDim (q : C(Heis ℤ_[2], Nil)) :
    ∃ l : C(Heis ℤ_[2], Big), ∀ c, (l c : Nil) = q c := by
  obtain ⟨K, hK⟩ := exists_level
    (fun S ↦ ∃ s : Heis ℤ_[2] → Big, ContinuousOn s S ∧ ∀ c ∈ S, (s c : Nil) = q c)
    (fun S T hST ⟨s, hs, h⟩ ↦ ⟨s, hs.mono hST, fun c hc ↦ h c (hST hc)⟩) (by
      intro c
      obtain ⟨w, hw⟩ := QuotientGroup.mk_surjective (q c)
      obtain ⟨e, he, hq⟩ := isCoveringMap_mk.isLocalHomeomorph w
      refine ⟨q ⁻¹' e.target, (e.open_target.preimage q.continuous).mem_nhds ?_,
        e.symm ∘ q, ?_, ?_⟩
      · change q c ∈ e.target
        rw [← hw, hq]
        exact e.map_source he
      · exact e.continuousOn_symm.comp q.continuous.continuousOn (fun _ h ↦ h)
      · intro d hd
        rw [hq]
        exact e.right_inv hd)
  choose s hs h using hK
  let r (c : Heis ℤ_[2]) : Heis ℤ_[2] := (c : Heis ℤ_[2] ⧸ congSubgroup K).out
  have hr (c : Heis ℤ_[2]) : (r c)⁻¹ * c ∈ congSubgroup K := by
    rw [← QuotientGroup.eq]
    exact Quotient.out_eq _
  refine ⟨⟨fun c ↦ s (r c) c, ?_⟩, fun c ↦ h (r c) c (hr c)⟩
  rw [continuous_iff_continuousAt]
  intro c
  have ho : {d | (r c)⁻¹ * d ∈ congSubgroup K} ∈ 𝓝 c :=
    ((isOpen_congSubgroup K).preimage (continuous_const_mul _)).mem_nhds (hr c)
  refine ((hs (r c)).continuousAt ho).congr ?_
  filter_upwards [ho] with d hd
  have : r d = r c := by
    have h1 : (d : Heis ℤ_[2] ⧸ congSubgroup K) = c := by
      rw [eq_comm, QuotientGroup.eq]
      have := mul_mem (inv_mem (hr c)) hd
      simpa [mul_assoc] using this
    exact congrArg Quotient.out h1
  rw [this]

/-- Every continuous self-map of the quotient lifts to the product of Heisenberg groups. -/
public theorem exists_lift (h : C(Nil, Nil)) : ∃ L : C(Big, Big), ∀ w, (L w : Nil) = h w := by
  obtain ⟨l, hl⟩ := lift_zeroDim (h.comp ⟨fun c ↦ (((1, c) : Big) : Nil), by fun_prop⟩)
  let sc (t : ℝ) (x : Heis ℝ) : Heis ℝ := ⟨t * x.a, t * x.b, t * x.c⟩
  let H : C(I × Big, Nil) :=
    ⟨fun p ↦ h ((((sc p.1 p.2.1, p.2.2) : Big)) : Nil), by
      refine h.continuous.comp (QuotientGroup.continuous_mk.comp ?_)
      refine Continuous.prodMk ?_ (by fun_prop)
      exact Heis.continuous_mk (by fun_prop) (by fun_prop) (by fun_prop)⟩
  let f : C(Big, Big) := ⟨fun w ↦ l w.2, by fun_prop⟩
  have H0 : ∀ w, H (0, w) = ((f w : Big) : Nil) := by
    intro w
    refine Eq.trans ?_ (hl w.2).symm
    have : sc 0 w.1 = 1 := by ext <;> simp [sc]
    simp [H, this]
  let F := isCoveringMap_mk.liftHomotopy H f H0
  refine ⟨F.comp ⟨fun w ↦ (1, w), by fun_prop⟩, fun w ↦ ?_⟩
  refine (congrFun (isCoveringMap_mk.liftHomotopy_lifts H f H0) (1, w)).trans ?_
  have : sc 1 w.1 = w.1 := by ext <;> simp [sc]
  simp [H, this]

end TopologyByExample.OpenProblems.Resolved.HeisenbergNilmanifold
