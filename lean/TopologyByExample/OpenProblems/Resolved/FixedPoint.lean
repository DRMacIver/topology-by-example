/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.RaikovCompleteAbelian
import Mathlib.NumberTheory.Padics.ProperSpace
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Topology.MetricSpace.Contracting

/-!
# Groups of contractions of the 2-adic integers

A map `w` of the 2-adic integers with `‖w s - w t‖ ≤ ‖s - t‖ / 2` has exactly one fixed point, and
these maps form a group under pointwise addition. If the group topology makes the value `w t`
locally constant for every point `t` that occurs as a fixed point, then the fixed point is a
locally constant function of `w`, and the fixed points give a partition of the group into open sets.

* The pairs of functions `a`, `b` to the integers such that `s ↦ a s + b s * s` is such a map form a
  closed subgroup of a product of countable discrete groups. It is Raikov complete and `ω`-narrow,
  and each 2-adic integer is a fixed point. So it is the union of a discrete family of continuum
  many nonempty open sets. This proves TBE-OP-2780, which is Open Problem 3.6.2 of *Topological
  Groups and Related Structures* by Arhangel'skii and Tkachenko.
* Restricting such pairs to the union of the integers and a set of cardinality `ℵ₁`, one obtains a
  subgroup of the power of the integers with exponent `ω₁` that is not `ℝ`-factorizable. This
  refutes TBE-OP-2430, a question in Tkachenko's survey in *Recent Progress in General Topology II*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.FixedPoint

private abbrev Z₂ : Type := ℤ_[2]

/-- The contractions with constant one half. -/
private def Contr : AddSubgroup (Z₂ → Z₂) where
  carrier := {w | ∀ s t, ‖w s - w t‖ ≤ ‖s - t‖ / 2}
  zero_mem' s t := by
    rw [Pi.zero_apply, Pi.zero_apply, sub_zero, norm_zero]
    positivity
  add_mem' {v w} hv hw s t := by
    rw [Pi.add_apply, Pi.add_apply, add_sub_add_comm]
    exact (PadicInt.nonarchimedean _ _).trans (max_le (hv s t) (hw s t))
  neg_mem' {w} hw s t := by
    rw [Pi.neg_apply, Pi.neg_apply, neg_sub_neg, norm_sub_rev s t]
    exact hw t s

private theorem contracting {w : Z₂ → Z₂} (hw : w ∈ Contr) : ContractingWith (1 / 2) w := by
  refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun s t ↦ ?_⟩
  rw [dist_eq_norm, dist_eq_norm]
  refine (hw s t).trans_eq ?_
  push_cast
  ring

private theorem exists_fixed {w : Z₂ → Z₂} (hw : w ∈ Contr) : ∃ s, w s = s :=
  ⟨_, (contracting hw).fixedPoint_isFixedPt⟩

private theorem fixed_unique {w : Z₂ → Z₂} (hw : w ∈ Contr) {s t : Z₂} (hs : w s = s)
    (ht : w t = t) : s = t := (contracting hw).fixedPoint_unique' hs ht

private theorem exists_int (s : Z₂) {r : ℝ} (hr : 0 < r) : ∃ k : ℤ, ‖(k : Z₂) - s‖ ≤ r := by
  obtain ⟨k, hk⟩ := (PadicInt.denseRange_intCast (p := 2)).exists_dist_lt s hr
  exact ⟨k, by rw [← dist_eq_norm, dist_comm]; exact hk.le⟩

/-- Radial functions with values close to the centre are contractions. -/
private theorem radial_mem {s : Z₂} {g : ℝ → Z₂}
    (hg : ∀ r r', 0 ≤ r' → r' < r → g r = g r' ∨ (‖g r - s‖ ≤ r / 2 ∧ ‖g r' - s‖ ≤ r / 2)) :
    (fun t ↦ g ‖t - s‖) ∈ Contr := by
  have key (t t' : Z₂) (h : ‖t' - s‖ < ‖t - s‖) :
      ‖g ‖t - s‖ - g ‖t' - s‖‖ ≤ ‖t - t'‖ / 2 := by
    have h1 : ‖t - t'‖ = ‖t - s‖ := by
      rw [show t - t' = (t - s) + -(t' - s) by ring,
        PadicInt.norm_add_eq_max_of_ne (by rw [norm_neg]; exact h.ne'), norm_neg,
        max_eq_left h.le]
    rw [h1]
    rcases hg _ _ (norm_nonneg _) h with h2 | ⟨h2, h3⟩
    · rw [h2, sub_self, norm_zero]
      positivity
    · rw [show g ‖t - s‖ - g ‖t' - s‖ = (g ‖t - s‖ - s) + -(g ‖t' - s‖ - s) by ring]
      exact (PadicInt.nonarchimedean _ _).trans (max_le h2 (by rwa [norm_neg]))
  intro t t'
  rcases lt_trichotomy ‖t - s‖ ‖t' - s‖ with h | h | h
  · dsimp only
    rw [norm_sub_rev (g _), norm_sub_rev t t']
    exact key t' t h
  · dsimp only
    rw [h, sub_self, norm_zero]
    positivity
  · exact key t t' h

/-- Integers that approximate a given 2-adic integer. -/
private noncomputable def approx (s : Z₂) (r : ℝ) : ℤ :=
  if h : 0 < r then (exists_int s (half_pos h)).choose else 0

private theorem norm_approx (s : Z₂) {r : ℝ} (h : 0 < r) : ‖(approx s r : Z₂) - s‖ ≤ r / 2 := by
  rw [approx, dite_eq_left h]
  exact (exists_int s (half_pos h)).choose_spec

/-- A contraction that fixes `s` and takes integer values elsewhere. -/
private noncomputable def fix (s t : Z₂) : Z₂ :=
  open scoped Classical in if t = s then s else (approx s ‖t - s‖ : Z₂)

private theorem fix_self (s : Z₂) : fix s s = s := by simp [fix]

private theorem fix_ne {s t : Z₂} (h : t ≠ s) : fix s t = (approx s ‖t - s‖ : Z₂) := by
  simp [fix, h]

private theorem fix_mem (s : Z₂) : fix s ∈ Contr := by
  classical
  have h1 : fix s = fun t ↦ (fun r : ℝ ↦ if r = 0 then s else (approx s r : Z₂)) ‖t - s‖ := by
    funext t
    by_cases h : t = s
    · simp [fix, h]
    · have h2 : ‖t - s‖ ≠ 0 := norm_ne_zero_iff.2 (sub_ne_zero.2 h)
      exact (fix_ne h).trans (ite_eq_right h2).symm
  rw [h1]
  refine radial_mem (g := fun r : ℝ ↦ if r = 0 then s else (approx s r : Z₂))
    fun r r' h0 h ↦ .inr ⟨?_, ?_⟩
  · simp only [(h0.trans_lt h).ne', ite_false]
    exact norm_approx s (h0.trans_lt h)
  · by_cases h2 : r' = 0
    · simp only [h2, ite_true, sub_self, norm_zero]
      linarith
    · simp only [h2, ite_false]
      exact (norm_approx s (lt_of_le_of_ne h0 (Ne.symm h2))).trans (by linarith)

/-- A contraction with integer values. -/
private theorem step_mem (s : Z₂) {ε : ℝ} (hε : 0 < ε) :
    (fun t ↦ (approx s (max ε ‖t - s‖) : Z₂)) ∈ Contr := by
  refine radial_mem (g := fun r ↦ (approx s (max ε r) : Z₂)) fun r r' h0 h ↦ ?_
  by_cases h1 : r ≤ ε
  · exact .inl (by simp only [max_eq_left h1, max_eq_left (h.le.trans h1)])
  · have h1 := not_le.1 h1
    refine .inr ⟨?_, ?_⟩
    · simp only [max_eq_right h1.le]
      exact norm_approx s (hε.trans h1)
    · have h2 : max ε r' < r := max_lt h1 h
      exact (norm_approx s (lt_max_of_lt_left hε)).trans (by linarith)

private theorem continuum_le : Cardinal.continuum ≤ Cardinal.mk Z₂ := by
  have h : IsOpen {x : ℚ_[2] | ‖x‖ ≤ 1} := by
    have : {x : ℚ_[2] | ‖x‖ ≤ 1} = Metric.closedBall 0 1 := by ext; simp
    rw [this]
    exact IsUltrametricDist.isOpen_closedBall _ one_ne_zero
  exact continuum_le_cardinal_of_isOpen ℚ_[2] h ⟨0, by simp⟩

/-! ### The Raikov complete group -/

/-- The product of countable discrete groups. -/
private abbrev P (I : Type) : Type := I → ℤ × ℤ

/-- The function given by two coefficient functions. -/
private noncomputable def val {I : Type} (ρ : I → Z₂) : P I →+ (I → Z₂) where
  toFun f i := (f i).1 + (f i).2 * ρ i
  map_zero' := by ext; simp
  map_add' f g := by
    funext i
    simp only [Pi.add_apply, Prod.fst_add, Prod.snd_add]
    push_cast
    ring

private theorem isOpen_val {I : Type} (ρ : I → Z₂) (i : I) (s : Set Z₂) :
    IsOpen {f : P I | val ρ f i ∈ s} := by
  have h : Continuous fun f : P I ↦ f i := continuous_apply i
  exact (isOpen_discrete {x : ℤ × ℤ | (x.1 : Z₂) + x.2 * ρ i ∈ s}).preimage h

/-- The group of coefficient functions of contractions. -/
private noncomputable def G : AddSubgroup (P Z₂) := Contr.comap (val id)

private theorem isClosed_G : IsClosed (G : Set (P Z₂)) := by
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun f hf ↦ ?_)
  have h1 : ∃ s t, ¬ ‖val id f s - val id f t‖ ≤ ‖s - t‖ / 2 := by
    by_contra! h
    exact hf h
  obtain ⟨s, t, h⟩ := h1
  filter_upwards [(isOpen_val id s {val id f s}).mem_nhds rfl,
    (isOpen_val id t {val id f t}).mem_nhds rfl] with g hs ht hg
  have h2 := hg s t
  have hs' : val id g s = val id f s := hs
  have ht' : val id g t = val id f t := ht
  rw [hs', ht'] at h2
  exact h h2

private instance : CompleteSpace G := isClosed_G.completeSpace_coe

private theorem narrow {I : Type} (H : AddSubgroup (P I)) :
    IsOmegaNarrowGroup (Multiplicative H) := by
  refine ⟨inferInstance, fun U hU h1 ↦ ?_⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 (show IsOpen (X := H) U from hU)
  obtain ⟨J, u, hu, hJ⟩ := isOpen_pi_iff.1 hV 0 h1
  let q : H → (J → ℤ × ℤ) := fun f j ↦ f.val j
  let c : range q → H := fun x ↦ x.property.choose
  have hc (f : H) : q (c ⟨q f, f, rfl⟩) = q f := (⟨q f, f, rfl⟩ : range q).property.choose_spec
  refine ⟨range fun x ↦ Multiplicative.ofAdd (c x), countable_range _,
    eq_univ_of_forall fun f' ↦ ?_⟩
  let f : H := Multiplicative.toAdd f'
  let d : H := -(c ⟨q f, f, rfl⟩) + f
  refine mem_iUnion₂.2 ⟨_, ⟨⟨q f, f, rfl⟩, rfl⟩, Multiplicative.ofAdd d, hJ fun j hj ↦ ?_,
    add_neg_cancel_left (c ⟨q f, f, rfl⟩) f⟩
  have h2 : d.val j = 0 := by
    have := congrFun (hc f) ⟨j, hj⟩
    change -(c ⟨q f, f, rfl⟩).val j + f.val j = 0
    rw [neg_add_eq_zero]
    exact this
  change d.val j ∈ u j
  rw [h2]
  exact (hu j hj).2

/-- **TBE-OP-2780** is true: there is a Raikov complete `ω`-narrow group with a discrete family of
continuum many nonempty open sets. -/
public theorem op2780 :
    ArhangelskiiTkachenkoGroups1.At362ZfcRaikovCompleteOmegaNarrowDiscreteOpenContinuum := by
  obtain ⟨e⟩ : Nonempty ((ℕ → Bool) ↪ Z₂) := by
    rw [← Cardinal.le_def]
    simpa using continuum_le
  let U (x : ℕ → Bool) : Set (Multiplicative G) :=
    {f : G | val id f.val (e x) ∈ ({e x} : Set Z₂)}
  refine ⟨Multiplicative G, inferInstance, inferInstance, raikovCompleteGroup_multiplicative G,
    narrow G, ℕ → Bool, U, by simp, fun x ↦ ⟨?_, ?_⟩, fun f ↦ ?_⟩
  · exact (isOpen_val id (e x) {e x}).preimage continuous_subtypeVal
  · classical
    let g : P Z₂ := fun t ↦ if t = e x then (0, 1) else (approx (e x) ‖t - e x‖, 0)
    have hg : val id g = fix (e x) := by
      funext t
      by_cases h : t = e x
      · simp [val, g, fix, h]
      · simp [val, g, fix, h]
    have h1 : g ∈ G := by
      change val id g ∈ Contr
      rw [hg]
      exact fix_mem _
    refine ⟨(⟨g, h1⟩ : G), ?_⟩
    change val id g (e x) = e x
    rw [hg, fix_self]
  · obtain ⟨s, hs⟩ := exists_fixed (w := val id (Multiplicative.toAdd f).val)
      (Multiplicative.toAdd f).property
    refine ⟨{f : G | val id f.val s ∈ ({s} : Set Z₂)},
      (isOpen_val id s {s}).preimage continuous_subtypeVal, hs, ?_⟩
    have h1 (x) (h : ({f : G | val id f.val s ∈ ({s} : Set Z₂)} ∩ U x).Nonempty) : e x = s := by
      obtain ⟨g, hg, hx⟩ := h
      exact fixed_unique (w := val id (Multiplicative.toAdd g).val)
        (Multiplicative.toAdd g).property hx hg
    exact fun x y hx hy ↦ e.injective ((h1 x hx).trans (h1 y hy).symm)

/-! ### The subgroup that is not `ℝ`-factorizable -/

/-- The index set: the integers and `ℵ₁` further points. -/
private abbrev I : Type := ℤ ⊕ OmegaOne

private theorem mk_omegaOne : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by simp [OmegaOne]

private theorem mk_I : Cardinal.mk (I × Bool) = Cardinal.aleph 1 := by
  have h2 : Cardinal.aleph0 ≤ Cardinal.aleph 1 := Cardinal.aleph0_le_aleph 1
  rw [Cardinal.mk_prod, Cardinal.mk_sum, mk_omegaOne]
  simp only [Cardinal.mk_int, Cardinal.lift_id, Cardinal.mk_bool]
  rw [Cardinal.add_eq_right h2 h2, Cardinal.mul_eq_left h2 _ two_ne_zero]
  exact (Cardinal.natCast_le_aleph0 (n := 2)).trans h2

variable {Ω Z : Type} [CommGroup Z] [TopologicalSpace Z] [DiscreteTopology Z]
  (σ : I × Bool ≃ Ω) (ρ : I → Z₂) (e : Multiplicative ℤ ≃* Z)

/-- The pair of coefficient functions coded by an element of the power. -/
private noncomputable def decode : (Ω → Z) →* Multiplicative (P I) where
  toFun f := Multiplicative.ofAdd fun i ↦
    ((e.symm (f (σ (i, false)))).toAdd, (e.symm (f (σ (i, true)))).toAdd)
  map_one' := by
    refine Multiplicative.toAdd.injective (funext fun i ↦ ?_)
    simp
  map_mul' f g := by
    refine Multiplicative.toAdd.injective (funext fun i ↦ ?_)
    simp

private noncomputable def coeff (f : Ω → Z) : P I := (decode σ e f).toAdd

omit [TopologicalSpace Z] [DiscreteTopology Z] in
private theorem coeff_mul (f g : Ω → Z) :
    coeff σ e (f * g) = coeff σ e f + coeff σ e g := by
  rw [coeff, map_mul]
  rfl

omit [TopologicalSpace Z] [DiscreteTopology Z] in
private theorem coeff_apply (f : Ω → Z) (i : I) : coeff σ e f i =
    ((e.symm (f (σ (i, false)))).toAdd, (e.symm (f (σ (i, true)))).toAdd) := rfl

/-- Elements with prescribed coefficients. -/
private noncomputable def encode (a : P I) (α : Ω) : Z :=
  e (.ofAdd (if (σ.symm α).2 then (a (σ.symm α).1).2 else (a (σ.symm α).1).1))

omit [TopologicalSpace Z] [DiscreteTopology Z] in
private theorem coeff_encode (a : P I) : coeff σ e (encode σ e a) = a := by
  funext i
  rw [coeff_apply]
  simp [encode]

/-- The contraction `w` extends the function coded by `f` and takes integer values outside the
index set. -/
private def Codes (w : Z₂ → Z₂) (f : Ω → Z) : Prop :=
  w ∈ Contr ∧ (∀ i, w (ρ i) = val ρ (coeff σ e f) i) ∧ ∀ t ∉ range ρ, ∃ k : ℤ, w t = k

/-- The subgroup of all elements that code a contraction. -/
private def H : Subgroup (Ω → Z) where
  carrier := {f | ∃ w, Codes σ ρ e w f}
  one_mem' := by
    refine ⟨0, Contr.zero_mem, fun i ↦ ?_, fun _ _ ↦ ⟨0, by simp⟩⟩
    have : coeff σ e 1 = 0 := by rw [coeff, map_one]; rfl
    rw [this, map_zero]
    rfl
  mul_mem' := by
    rintro f g ⟨v, hv, hv', h1⟩ ⟨w, hw, hw', h2⟩
    refine ⟨v + w, Contr.add_mem hv hw, fun i ↦ ?_, fun t ht ↦ ?_⟩
    · rw [coeff_mul, map_add, Pi.add_apply, Pi.add_apply, hv', hw']
    · obtain ⟨k, hk⟩ := h1 t ht
      obtain ⟨l, hl⟩ := h2 t ht
      exact ⟨k + l, by rw [Pi.add_apply, hk, hl]; push_cast; rfl⟩
  inv_mem' := by
    rintro f ⟨v, hv, hv', h1⟩
    refine ⟨-v, Contr.neg_mem hv, fun i ↦ ?_, fun t ht ↦ ?_⟩
    · have : coeff σ e f⁻¹ = -coeff σ e f := by rw [coeff, map_inv]; rfl
      rw [this, map_neg, Pi.neg_apply, Pi.neg_apply, hv']
    · obtain ⟨k, hk⟩ := h1 t ht
      exact ⟨-k, by rw [Pi.neg_apply, hk]; push_cast; rfl⟩

omit [DiscreteTopology Z] in
/-- A point of the index set that is not seen by countably many coordinates. -/
private theorem exists_unseen (hσ : Injective fun α ↦ ρ (.inr α)) (J : ℕ → Finset Ω) :
    ∃ α : OmegaOne, (∀ n, ∀ β ∈ J n, ρ (σ.symm β).1 ≠ ρ (.inr α)) ∧
      ∀ k : ℤ, (k : Z₂) ≠ ρ (.inr α) := by
  let C : Set Z₂ := ((fun β ↦ ρ (σ.symm β).1) '' ⋃ n, (J n : Set Ω)) ∪
    range ((↑) : ℤ → Z₂)
  have hC : C.Countable := ((countable_iUnion fun n ↦ (J n).countable_toSet).image _).union
    (countable_range _)
  obtain ⟨α, hα⟩ : ∃ α, ρ (.inr α) ∉ C := by
    by_contra! h
    exact not_countable_univ (α := OmegaOne)
      ((hC.preimage_of_injOn hσ.injOn).mono fun x _ ↦ h x)
  exact ⟨α, fun n β hβ h ↦ hα (.inl ⟨β, mem_iUnion.2 ⟨n, hβ⟩, h⟩), fun k h ↦ hα (.inr ⟨k, h⟩)⟩

private theorem not_factorizable (hσ : Injective fun α ↦ ρ (.inr α))
    (hρ : ∀ k : ℤ, ρ (.inl k) = k) : ¬ IsRFactorizableGroup (H σ ρ e) := by
  classical
  intro h
  choose w hw using fun f : H σ ρ e ↦ f.property
  choose p hp using fun f ↦ exists_fixed (hw f).1
  have hpr (f) : p f ∈ range ρ := by
    by_contra h
    obtain ⟨k, hk⟩ := (hw f).2.2 _ h
    exact h ⟨.inl k, by rw [hρ, ← hk, hp]⟩
  have hopen (i : I) (s : Set Z₂) : IsOpen {f : H σ ρ e | w f (ρ i) ∈ s} := by
    have h1 : {f : H σ ρ e | w f (ρ i) ∈ s} = {f | val ρ (coeff σ e f.val) i ∈ s} := by
      ext f
      exact iff_of_eq (congrArg (· ∈ s) ((hw f).2.1 i))
    rw [h1]
    have h2 : Continuous fun f : H σ ρ e ↦
        (f.val (σ (i, false)), f.val (σ (i, true))) :=
      ((continuous_apply _).comp continuous_subtypeVal).prodMk
        ((continuous_apply _).comp continuous_subtypeVal)
    exact (isOpen_discrete {x : Z × Z | ((e.symm x.1).toAdd : Z₂) +
      ((e.symm x.2).toAdd : ℤ) * ρ i ∈ s}).preimage h2
  let F : H σ ρ e → ℝ := fun f ↦ if p f ∈ range ((↑) : ℤ → Z₂) then 0 else 1
  have hF : Continuous F := by
    refine continuous_iff_continuousAt.2 fun f ↦ ?_
    obtain ⟨i, hi⟩ := hpr f
    refine (continuousAt_const (y := F f)).congr ?_
    filter_upwards [(hopen i {ρ i}).mem_nhds (show w f (ρ i) = ρ i by rw [hi, hp])] with g hg
    simp only [F]
    rw [fixed_unique (hw g).1 (hp g) (show w g (ρ i) = ρ i from hg), hi]
  obtain ⟨K, _, _, π, g, _, _, _, hπ, -, hg, hfg⟩ := h F hF
  obtain ⟨U, hU⟩ := (𝓝 (1 : K)).exists_antitone_basis
  have h1 (n : ℕ) : ∃ J : Finset Ω, ∀ f : H σ ρ e, (∀ α ∈ J, f.val α = 1) → π f ∈ U n := by
    have h2 : π ⁻¹' U n ∈ 𝓝 (1 : H σ ρ e) :=
      hπ.continuousAt.preimage_mem_nhds (by rw [map_one]; exact hU.mem n)
    obtain ⟨V, hV, hVU⟩ := (mem_nhds_subtype _ _ _).1 h2
    obtain ⟨V', hV', ho, h1⟩ := mem_nhds_iff.1 hV
    obtain ⟨J, u, hu, hJ⟩ := isOpen_pi_iff.1 ho 1 h1
    exact ⟨J, fun f hf ↦ hVU (hV' (hJ fun a ha ↦ by rw [hf a ha]; exact (hu a ha).2))⟩
  choose J hJ using h1
  obtain ⟨α, hα, hint⟩ := exists_unseen σ ρ hσ J
  generalize hs : ρ (.inr α) = s at hα hint
  -- an element whose contraction fixes `s`
  let x : P I := fun i ↦ if ρ i = s then (0, 1) else (approx s ‖ρ i - s‖, 0)
  have hx (i) : val ρ x i = fix s (ρ i) := by
    by_cases h : ρ i = s
    · simp [val, x, fix, h]
    · simp [val, x, fix, h]
  let X : H σ ρ e := ⟨encode σ e x, fix s, fix_mem s, fun i ↦ by rw [coeff_encode, hx],
    fun t ht ↦ ⟨_, fix_ne fun h ↦ ht ⟨.inr α, by rw [hs, h]⟩⟩⟩
  have hX : F X = 1 := by
    have h2 : p X = s := by
      refine fixed_unique (hw X).1 (hp X) ?_
      have := (hw X).2.1 (.inr α)
      rw [show X.val = encode σ e x from rfl, coeff_encode, hx, hs, fix_self] at this
      exact this
    refine ite_eq_right ?_
    rintro ⟨k, hk⟩
    exact hint k (hk.trans h2)
  -- a neighbourhood on which the factor map is close to its value
  have h2 : {z | (1 : ℝ) / 2 < g (π X * z)} ∈ 𝓝 (1 : K) := by
    have h3 : Continuous fun z ↦ g (π X * z) := hg.comp (continuous_const.mul continuous_id)
    refine (isOpen_lt continuous_const h3).mem_nhds ?_
    rw [mem_ofPred_eq, mul_one, ← hfg, hX]
    norm_num
  obtain ⟨n, hn⟩ := hU.mem_iff.1 h2
  obtain ⟨ε, hε, hεJ⟩ : ∃ ε : ℝ, 0 < ε ∧ ∀ β ∈ J n, ε < ‖ρ (σ.symm β).1 - s‖ := by
    have h3 : ∀ᶠ ε : ℝ in 𝓝[>] 0, ∀ β ∈ J n, ε < ‖ρ (σ.symm β).1 - s‖ :=
      (Filter.eventually_all_finset _).2 fun β hβ ↦ (eventually_lt_nhds
        (norm_pos_iff.2 (sub_ne_zero.2 (hα n β hβ)))).filter_mono nhdsWithin_le_nhds
    exact ((eventually_mem_nhdsWithin (a := (0 : ℝ)) (s := Ioi 0)).and h3).exists
  -- an element with an integer fixed point in this neighbourhood
  let y : P I := fun i ↦ (approx s (max ε ‖ρ i - s‖), 0)
  have hy (i) : val ρ y i = (approx s (max ε ‖ρ i - s‖) : Z₂) := by simp [val, y]
  let Y : H σ ρ e := ⟨encode σ e y, _, step_mem s hε, fun i ↦ by rw [coeff_encode, hy],
    fun t _ ↦ ⟨_, rfl⟩⟩
  have hY : F Y = 0 := by
    refine ite_eq_left ?_
    obtain ⟨i, hi⟩ := hpr Y
    have h3 := (hw Y).2.1 i
    rw [show Y.val = encode σ e y from rfl, coeff_encode, hy, hi, hp] at h3
    exact ⟨_, h3.symm⟩
  have h3 : π (X⁻¹ * Y) ∈ U n := by
    refine hJ n _ fun β hβ ↦ ?_
    change (encode σ e x β)⁻¹ * encode σ e y β = 1
    have h4 : x (σ.symm β).1 = y (σ.symm β).1 := by
      have h5 : ρ (σ.symm β).1 ≠ s := hα n β hβ
      simp only [x, y, h5, ite_false, max_eq_right (hεJ β hβ).le]
    rw [inv_mul_eq_one, encode, encode, h4]
  have h4 : (1 : ℝ) / 2 < g (π X * π (X⁻¹ * Y)) := hn h3
  rw [← map_mul, mul_inv_cancel_left, ← hfg, hY] at h4
  norm_num at h4

/-- **TBE-OP-2430** is false: the power of the discrete group of integers with exponent `ω₁` has a
subgroup that is not `ℝ`-factorizable. -/
public theorem op2430 : ¬ RecentProgress2.TkachenkoIntPowOmegaOneHereditarilyRFactorizable := by
  intro h
  obtain ⟨-, -, h⟩ := h (Multiplicative ℤ) inferInstance ⟨Multiplicative.ofAdd, fun _ _ ↦ rfl⟩
  obtain ⟨σ⟩ : Nonempty (I × Bool ≃ OrdinalCombinatorics.OmegaOne) :=
    Cardinal.eq.1 (mk_I.trans (by simp [OrdinalCombinatorics.OmegaOne]))
  obtain ⟨j⟩ : Nonempty (OmegaOne ↪ Z₂) := by
    rw [← Cardinal.le_def, mk_omegaOne]
    exact Cardinal.aleph_one_le_continuum.trans continuum_le
  exact not_factorizable σ (Sum.elim (fun k : ℤ ↦ (k : Z₂)) j) (MulEquiv.refl _) j.injective
    (fun _ ↦ rfl) (h _)

end TopologyByExample.OpenProblems.Resolved.FixedPoint
