/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.MeasureTheory.Group.Integral
public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.MeasureTheory.Measure.Haar.Basic
import Mathlib.SetTheory.Cardinal.SchroederBernstein
import Mathlib.Topology.Compactness.Lindelof

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0879`

Consolidated from 2 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0879/Basis.lean
section _Consolidated_001

/-!
# Countable Hilbert bases

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

open Set

/-- Every orthonormal subset of a separable Hilbert space is countable. -/
public theorem basis_countable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [TopologicalSpace.SeparableSpace H] {B : Set H}
    (hn : Orthonormal ℂ (Subtype.val : B → H)) : B.Countable := by
  have hdisc : IsDiscrete B := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    intro x hx
    refine ⟨{y | inner ℂ x y ≠ 0},
      isOpen_ne_fun (continuous_const.inner continuous_id) continuous_const, ?_⟩
    ext y
    rw [mem_singleton_iff]
    constructor
    · rintro ⟨hne, hy⟩
      by_contra he
      exact hne (hn.inner_eq_zero (i := ⟨x, hx⟩) (j := ⟨y, hy⟩)
        (fun e ↦ he (congrArg Subtype.val e.symm)))
    · intro he
      subst y
      exact ⟨show inner ℂ x x ≠ 0 from by
        simp [inner_self_eq_norm_sq_to_K, show ‖x‖ = 1 from hn.norm_eq_one ⟨x, hx⟩], hx⟩
  have hc : B.Countable :=
    (isLindelof_iff_lindelofSpace.mpr (inferInstance : LindelofSpace B)).countable_of_isDiscrete
      hdisc
  exact hc

/-- A separable infinite-dimensional Hilbert space has a basis indexed by ℕ. -/
public theorem countable_basis {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] [TopologicalSpace.SeparableSpace H] (h : ¬ FiniteDimensional ℂ H) :
    Nonempty (HilbertBasis ℕ ℂ H) := by
  classical
  obtain ⟨B, b, hb⟩ := exists_hilbertBasis ℂ H
  have hi : B.Infinite := by
    intro hf
    let := hf.fintype
    exact h (FiniteDimensional.of_finite_basis b.toOrthonormalBasis.toBasis hf)
  have hn := b.orthonormal
  rw [hb] at hn
  have hc := basis_countable hn
  obtain ⟨f, hf⟩ := countable_coe_iff.mpr hc
  obtain ⟨g, hg⟩ := Function.Embedding.schroeder_bernstein hf (hi.natEmbedding B).injective
  exact ⟨b.reindex (Equiv.ofBijective g hg)⟩

end TopologyByExample.OpenProblems.Solutions.PestovUnitary

end _Consolidated_001

-- Source: TbeOp0879/Concentration.lean
section _Consolidated_002

/-!
# Concentration for products of compact groups

A bounded differences estimate for continuous functions on finite powers of a compact group.
We integrate one coordinate at a time against normalized left Haar measure. The final
consequence controls an arbitrary coloring into a compact metric space under a finite
collection of diagonal translations. Only nearby tuples must have close colors.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

open MeasureTheory

private structure Average (G : Type) [TopologicalSpace G] [Group G] where
  ev : (G → ℝ) → ℝ
  const : ∀ c, ev (fun _ => c) = c
  add : ∀ {f g}, Continuous f → Continuous g →
    ev (fun x => f x + g x) = ev f + ev g
  mono : ∀ {f g}, Continuous f → Continuous g → (∀ x, f x ≤ g x) → ev f ≤ ev g
  shift : ∀ {f}, Continuous f → ∀ a : G, ev (fun x => f (a * x)) = ev f

variable {K : Type} [TopologicalSpace K] [Group K] [IsTopologicalGroup K]
  [CompactSpace K] [SecondCountableTopology K]

private def pack {n : ℕ} (k : K) (v : Fin n → K) : Fin (n + 1) → K :=
  Fin.cons k v

omit [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K] [SecondCountableTopology K] in
private theorem pack_mul {n : ℕ} (a : Fin (n + 1) → K) (k : K) (v : Fin n → K) :
    a * pack k v = pack (a 0 * k) (Fin.tail a * v) := by
  funext i
  cases i using Fin.cases <;> simp [pack, Fin.tail]

omit [Group K] [IsTopologicalGroup K] [CompactSpace K] [SecondCountableTopology K] in
private theorem pack_cont {n : ℕ} {Y : Type} [TopologicalSpace Y] {f : Y → K}
    {g : Y → Fin n → K} (hf : Continuous f) (hg : Continuous g) :
    Continuous fun y => pack (f y) (g y) := hf.finCons (A := fun _ => K) hg

section Integral

variable [MeasurableSpace K] [BorelSpace K] (μ : Measure K) [IsProbabilityMeasure μ]
  [μ.IsMulLeftInvariant] {n : ℕ}

private def step (f : (Fin (n + 1) → K) → ℝ) (v : Fin n → K) : ℝ :=
  ∫ x, f (pack x v) ∂μ

omit [μ.IsMulLeftInvariant] in
private theorem step_cont {f : (Fin (n + 1) → K) → ℝ} (hf : Continuous f) :
    Continuous (step μ f) := by
  have h : Continuous (Function.uncurry (fun v x => f (pack x v))) :=
    hf.comp (pack_cont continuous_snd continuous_fst)
  unfold step
  simpa using continuous_parametric_integral_of_continuous (μ := μ) h
    isCompact_univ

omit [μ.IsMulLeftInvariant] [Group K] [IsTopologicalGroup K] [SecondCountableTopology K] in
private theorem step_int {f : (Fin (n + 1) → K) → ℝ} (hf : Continuous f) (v : Fin n → K) :
    Integrable (fun x => f (pack x v)) μ :=
  (hf.comp (pack_cont continuous_id continuous_const)).integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _)

private def liftAvg (A : Average (Fin n → K)) : Average (Fin (n + 1) → K) where
  ev f := A.ev (step μ f)
  const c := by unfold step; simpa using A.const c
  add {f g} hf hg := by
    have h : step μ (fun x => f x + g x) = fun v => step μ f v + step μ g v :=
      funext fun v => integral_add (step_int μ hf v) (step_int μ hg v)
    rw [h, A.add (step_cont μ hf) (step_cont μ hg)]
  mono {f g} hf hg h :=
    A.mono (step_cont μ hf) (step_cont μ hg) fun v =>
      integral_mono (step_int μ hf v) (step_int μ hg v) fun _ => h _
  shift {f} hf a := by
    have h : step μ (fun x => f (a * x)) = fun v => step μ f (Fin.tail a * v) := by
      funext v
      simp only [step, pack_mul]
      exact integral_mul_left_eq_self (fun k => f (pack k (Fin.tail a * v))) _
    rw [h, A.shift (step_cont μ hf)]

private def Osc {m : ℕ} (f : (Fin m → K) → ℝ) (D : ℝ) : Prop :=
  ∀ (i : Fin m) (v w : Fin m → K), (∀ j, j ≠ i → v j = w j) → f v ≤ f w + D

omit [μ.IsMulLeftInvariant] [Group K] [IsTopologicalGroup K] [SecondCountableTopology K] in
private theorem osc_step {f : (Fin (n + 1) → K) → ℝ} (hf : Continuous f)
    {D : ℝ} (ho : Osc f D) : Osc (step μ f) D := by
  intro i v w h
  have h' : ∀ x, f (pack x v) ≤ f (pack x w) + D := by
    intro x
    apply ho i.succ
    intro j hj
    cases j using Fin.cases with
    | zero => simp [pack]
    | succ j => simpa [pack] using h j (by simpa using hj)
  have hb := integral_mono (step_int μ hf v)
    ((step_int μ hf w).add (integrable_const D)) h'
  simpa [step, integral_add (step_int μ hf w) (integrable_const D)] using hb

omit [μ.IsMulLeftInvariant] [Group K] [IsTopologicalGroup K] [SecondCountableTopology K] in
private theorem step_sq {f : (Fin (n + 1) → K) → ℝ} (hf : Continuous f)
    {D : ℝ} (ho : Osc f D) (v : Fin n → K) :
    step μ (fun x => f x ^ 2) v ≤ step μ f v ^ 2 + D ^ 2 := by
  let g := fun x => f (pack x v)
  have hg : Integrable g μ := step_int μ hf v
  let c := step μ f v
  have ho' : ∀ x y, g x ≤ g y + D := by
    intro x y
    apply ho 0
    intro j hj
    cases j using Fin.cases <;> simp_all [pack]
  have h : ∀ x, (g x) ^ 2 ≤ 2 * c * g x + (D ^ 2 - c ^ 2) := by
    intro x
    have h₁ : g x ≤ c + D := by
      have := integral_mono (integrable_const (μ := μ) (g x)) (hg.add (integrable_const D)) (ho' x)
      simpa [integral_add hg (integrable_const D), c, step, g] using this
    have h₂ : c ≤ g x + D := by
      have := integral_mono hg (integrable_const (g x + D)) fun y => ho' y x
      simpa [c, step, g] using this
    nlinarith [mul_nonneg (sub_nonneg.mpr h₁) (sub_nonneg.mpr h₂)]
  have hb := integral_mono (step_int μ (hf.pow 2) v)
    ((hg.const_mul (2*c)).add (integrable_const (D ^ 2 - c ^ 2))) h
  simp only [Pi.add_apply] at hb
  rw [integral_add (hg.const_mul _) (integrable_const _), integral_const_mul] at hb
  simp only [integral_const, probReal_univ, one_smul] at hb
  change _ ≤ 2 * c * c + (D ^ 2 - c ^ 2) at hb
  exact hb.trans_eq (by change 2 * c * c + (D ^ 2 - c ^ 2) = c ^ 2 + D ^ 2; ring)

include μ in
private theorem exists_average (m : ℕ) :
    ∃ A : Average (Fin m → K), ∀ {f : (Fin m → K) → ℝ}, Continuous f →
      ∀ {D : ℝ}, Osc f D → A.ev (fun v => f v ^ 2) ≤ A.ev f ^ 2 + m * D ^ 2 := by
  induction m with
  | zero =>
    refine ⟨⟨fun f => f 1, fun _ => rfl, fun _ _ => rfl, fun _ _ h => h 1,
      fun {_} _ a => congrArg _ (Subsingleton.elim (a * 1) 1)⟩, ?_⟩
    simp
  | succ m ih =>
    obtain ⟨A, hA⟩ := ih
    refine ⟨liftAvg μ A, ?_⟩
    intro f hf D ho
    have hs := step_cont μ hf
    have hb := A.mono (step_cont μ (hf.pow 2)) ((hs.pow 2).add (continuous_const
      (y := D ^ 2))) (step_sq μ hf ho)
    change A.ev (step μ (f ^ 2)) ≤ A.ev (step μ f) ^ 2 + _
    refine hb.trans ?_
    change A.ev (fun x => (step μ f ^ 2) x + D ^ 2) ≤ _
    rw [A.add (hs.pow 2) continuous_const, A.const, Nat.cast_succ]
    refine (add_le_add_left (hA hs (osc_step μ hf ho)) _).trans_eq ?_
    ring

end Integral

private theorem exists_average_haar (m : ℕ) :
    ∃ A : Average (Fin m → K), ∀ {f : (Fin m → K) → ℝ}, Continuous f →
      ∀ {D : ℝ}, Osc f D → A.ev (fun v => f v ^ 2) ≤ A.ev f ^ 2 + m * D ^ 2 := by
  borelize K
  let U : TopologicalSpace.PositiveCompacts K :=
    ⟨⟨univ, isCompact_univ⟩, by simp⟩
  let μ := Measure.haarMeasure U
  have : IsProbabilityMeasure μ := ⟨Measure.haarMeasure_self (K₀ := U)⟩
  exact exists_average μ m

private theorem average_sum {G I : Type} [TopologicalSpace G] [Group G] (A : Average G)
    (f : I → G → ℝ) (hf : ∀ i, Continuous (f i)) (s : Finset I) :
    A.ev (fun x => ∑ i ∈ s, f i x) = ∑ i ∈ s, A.ev (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [A.const]
  | @insert i s hi ih =>
    simp only [Finset.sum_insert hi]
    rw [A.add (hf i) (continuous_finsetSum _ fun j _ => hf j), ih]

private theorem concentrate {n : ℕ} {I J : Type} [Fintype I] [Fintype J]
    (f : I → (Fin n → K) → ℝ) (hf : ∀ i, Continuous (f i)) {D : ℝ}
    (ho : ∀ i, Osc (f i) D) (a : J → Fin n → K)
    (hb : (Fintype.card (I × J) : ℝ) * (n * D ^ 2) < 1 / 16) :
    ∃ z : Fin n → K, ∀ i j k, f i (a j * z) < f i (a k * z) + 1 / 2 := by
  obtain ⟨A, hA⟩ := exists_average_haar (K := K) n
  let F (i : I) (z : Fin n → K) := f i z + -A.ev (f i)
  have hF (i : I) : Continuous (F i) := (hf i).add continuous_const
  have hosc (i : I) : Osc (F i) D := by
    intro k v w h
    unfold F
    linarith [ho i k v w h]
  let g (p : I × J) (z : Fin n → K) := F p.1 (a p.2 * z) ^ 2
  have hg (p : I × J) : Continuous (g p) :=
    ((hF p.1).comp (continuous_const.mul continuous_id)).pow _
  have he (p : I × J) : A.ev (g p) ≤ n * D ^ 2 := by
    have hzero : A.ev (F p.1) = 0 := by
      unfold F
      rw [A.add (hf p.1) continuous_const, A.const, add_neg_cancel]
    have h := hA (hF p.1) (hosc p.1)
    rw [hzero, zero_pow (by decide : 2 ≠ 0), zero_add] at h
    exact (A.shift ((hF p.1).pow 2) (a p.2)).le.trans h
  have hex : ∃ z, ∑ p, g p z < 1/16 := by
    by_contra! h
    have hl := A.mono continuous_const (continuous_finsetSum _ fun p _ => hg p) h
    rw [A.const, average_sum A g hg] at hl
    have hl' := hl.trans (Finset.sum_le_sum (fun p _ => he p))
    exact hb.not_ge (by simpa using hl')
  obtain ⟨z, hz⟩ := hex
  have hsq (p : I × J) : g p z < 1/16 :=
    lt_of_le_of_lt (Finset.single_le_sum (f := fun q => g q z)
      (fun _ _ => sq_nonneg _) (Finset.mem_univ p)) hz
  refine ⟨z, fun i j k => ?_⟩
  have h₁ := hsq (i, j)
  have h₂ := hsq (i, k)
  simp only [g, F] at h₁ h₂
  nlinarith [sq_nonneg ((f i (a j * z) + -A.ev (f i)) - 1/4),
    sq_nonneg ((f i (a k * z) + -A.ev (f i)) + 1/4)]

private theorem finite_cover {Y : Type} [TopologicalSpace Y] [CompactSpace Y] (U : Y → Set Y)
    (h : ∀ y, U y ∈ 𝓝 y) : ∃ t : Finset Y, ∀ y : Y, ∃ x ∈ t, y ∈ U x := by
  obtain ⟨t, ht⟩ := CompactSpace.elim_nhds_subcover U h
  exact ⟨t, fun y => by simpa using (show y ∈ ⋃ x ∈ t, U x by rw [ht]; trivial)⟩

/-- For large powers of a compact group, any map with uniformly small oscillation on
low-cost pairs is nearly constant on some translate of a prescribed finite configuration.
The cost need only be continuous in the first variable with bounded coordinate oscillation. -/
theorem concentrate_translates {X J : Type} [MetricSpace X] [CompactSpace X] [Finite J]
    {η : ℝ} (hη : 0 < η) (M : ℝ) :
    ∃ n : ℕ, 0 < n ∧
      ∀ (d : (Fin n → K) → (Fin n → K) → ℝ), (∀ z, Continuous (fun w => d w z)) →
      (∀ z, d z z = 0) → (∀ z w, 0 ≤ d z w) →
      (∀ (z : Fin n → K) (i : Fin n) (v w : Fin n → K),
        (∀ j, j ≠ i → v j = w j) → d v z ≤ d w z + M / n) →
      ∀ (h : (Fin n → K) → X), (∀ z w, d z w < 1 → dist (h z) (h w) < η) →
      ∀ a : J → (Fin n → K), ∃ z, ∀ j k, dist (h (a j * z)) (h (a k * z)) < 4 * η := by
  classical
  let := Fintype.ofFinite J
  obtain ⟨t, ht⟩ := finite_cover (fun x : X => Metric.ball x η) fun _ => Metric.ball_mem_nhds _ hη
  obtain ⟨n, hn⟩ := exists_nat_gt (16 * (Fintype.card (↥t × J) : ℝ) * M ^ 2)
  have hn' : 0 < (n : ℝ) := lt_of_le_of_lt (by positivity) hn
  have hb : (Fintype.card (↥t × J) : ℝ) * (n * (M / n) ^ 2) < 1 / 16 := by
    field_simp
    nlinarith
  refine ⟨n, by exact_mod_cast hn', fun d hc hzero hpos hd h hh a => ?_⟩
  obtain ⟨q, hq⟩ := finite_cover (fun x => {z | d z x < 1/4}) fun x =>
    (isOpen_lt (hc x) continuous_const).mem_nhds (show d x x < 1 / 4 by rw [hzero]; norm_num)
  have hne : q.Nonempty := (hq 1).imp fun _ hp => hp.1
  let cost (i : t) (u z : Fin n → K) := d z u + if dist (h u) i.val < η then 0 else 1
  let f (i : t) (z : Fin n → K) := q.inf' hne (fun u => cost i u z)
  have hf (i : t) : Continuous (f i) := by
    have := Continuous.finset_inf' (f := cost i) hne fun u _ => (hc u).add continuous_const
    rw [show f i = q.inf' hne (cost i) by funext z; simp [f, Finset.inf'_apply]]
    exact this
  have ho (i : t) : Osc (f i) (M / n) := by
    intro k v w hvw
    obtain ⟨u, hu, hmin⟩ := Finset.exists_mem_eq_inf' hne (fun u => cost i u w)
    unfold f
    rw [hmin]
    refine (Finset.inf'_le _ hu).trans ?_
    unfold cost
    linarith [hd u k v w hvw]
  obtain ⟨z, hz⟩ := concentrate f hf ho a hb
  refine ⟨z, fun j k => ?_⟩
  obtain ⟨u, hu, hu'⟩ := hq (a j * z)
  change d (a j * z) u < 1/4 at hu'
  obtain ⟨x, hx, hx'⟩ := ht (h u)
  change dist (h u) x < η at hx'
  let i : t := ⟨x, hx⟩
  have hj : f i (a j * z) < 1/4 := by
    refine lt_of_le_of_lt (Finset.inf'_le _ hu) ?_
    simpa [cost, i, hx'] using hu'
  obtain ⟨v, _, hv⟩ := Finset.exists_mem_eq_inf' hne (fun v => cost i v (a k * z))
  change f i (a k * z) = _ at hv
  have hk : cost i v (a k * z) < 1 := by linarith [hz i k j]
  simp only [cost, i] at hk
  split at hk
  · rename_i hv'
    have h₁ := hh _ _ (show d (a j * z) u < 1 by linarith)
    have h₂ := hh _ _ (show d (a k * z) v < 1 by linarith)
    linarith [dist_triangle (h (a j * z)) (h u) x, dist_triangle (h (a k * z)) (h v) x,
      dist_triangle_right (h (a j * z)) (h (a k * z)) x]
  · linarith [hpos (a k * z) v]

end TopologyByExample.OpenProblems.Solutions.PestovUnitary

end
end
end _Consolidated_002
