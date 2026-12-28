/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpRowsCompact
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

/-!
# The ordinal quotient of the diamond compactum

We realize the ordinal interval by its final segments. For the obstruction of
Arhangel'skii and Uspenskii, take countable subcovers and close a countable
ordinal under the resulting bounds. Every evaluation there agrees with the
one at the last point.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DiamondCp

open Filter OrdinalCombinatorics Opit1MobiOrderedCpMauldin

attribute [local instance] levelOrderBot

/-- The final segment starting at level a. -/
def step (a b : Level) : ℝ := if a ≤ b then 1 else 0

private theorem obstruction {Z : Set (Level → ℝ)} (hz : (0 : Level → ℝ) ∈ Z)
    (hs : ∀ a, step a ∈ Z) : ¬ IsCoLindelof Z := by
  classical
  rintro ⟨X, _, f, _, _, hf⟩
  let z : Z := ⟨0, hz⟩
  let p (a : Level) : Z := ⟨step a, hs a⟩
  have lim : Tendsto p atTop (𝓝 z) := by
    refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun b ↦ tendsto_const_nhds.congr' ?_)
    filter_upwards [eventually_gt_atTop b] with a ha
    exact (ite_eq_right ha.not_ge).symm
  let U (n : ℕ) (a : Level) := {x : X | dist ((f (p a)).val x) ((f z).val x) < 1 / (n + 1 : ℝ)}
  have bound (r : Level) : ∃ b : Level, ∀ (n : ℕ) (x : X), ∃ a, r < a ∧ a < b ∧ x ∈ U n a := by
    have sub (n : ℕ) : ∃ A : Set Level, A.Countable ∧
        ∀ x : X, ∃ a ∈ A, r < a ∧ x ∈ U n a := by
      have cov : (univ : Set X) ⊆ ⋃ a ∈ Ioi r, U n a := by
        intro x _
        have l : Tendsto (fun a ↦ (f (p a)).val x) atTop (𝓝 ((f z).val x)) :=
          (((continuous_apply x).comp continuous_subtypeVal).comp
            hf.continuous).continuousAt.tendsto.comp lim
        obtain ⟨a, ha, h⟩ := ((eventually_gt_atTop r).and
          (Metric.tendsto_nhds.mp l _ (Nat.one_div_pos_of_nat (n := n)))).exists
        exact mem_iUnion₂.mpr ⟨a, ha, h⟩
      obtain ⟨A, hA, hc, hc'⟩ := isLindelof_univ.elim_countable_subcover_image
        (fun a _ ↦ isOpen_lt ((f (p a)).prop.dist (f z).prop) continuous_const) cov
      refine ⟨A, hc, fun x ↦ ?_⟩
      obtain ⟨a, ha, hx⟩ := mem_iUnion₂.mp (hc' (mem_univ x))
      exact ⟨a, ha, hA ha, hx⟩
    choose A ha hA using sub
    obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_iUnion ha)
    refine ⟨b, fun n x ↦ ?_⟩
    obtain ⟨a, hac, hr, hx⟩ := hA n x
    exact ⟨a, hr, hb (mem_iUnion.mpr ⟨n, hac⟩), hx⟩
  choose B hB using bound
  have hcf : Order.cof Level ≠ ℵ₀ := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hc : IsClub {b | ∀ r < b, B r < b} := IsClub.diag hcf fun r ↦ isClub_Ioi (B r)
  obtain ⟨b, ⟨hb, hb'⟩, -⟩ := (hc.inter hcf (isClub_Ioi ⊥)).isCofinal ⊥
  have eq : f (p b) = f z := by
    refine Subtype.ext (funext fun x ↦ ?_)
    by_contra hn
    obtain ⟨n, hn'⟩ := exists_nat_one_div_lt (dist_pos.mpr hn)
    let V := {y : Z | 1 / (n + 1 : ℝ) < dist ((f y).val x) ((f z).val x)}
    have hv : IsOpen V := isOpen_lt continuous_const
      ((((continuous_apply x).comp continuous_subtypeVal).comp hf.continuous).dist continuous_const)
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp hv
    have hw' : step b ∈ W := show p b ∈ Subtype.val ⁻¹' W by rw [he]; exact hn'
    obtain ⟨F, D, hD, hs'⟩ := isOpen_pi_iff.mp hw _ hw'
    let r := (F.filter (· < b)).sup id
    have hr : r < b := (Finset.sup_lt_iff hb').mpr fun i hi ↦ (Finset.mem_filter.mp hi).2
    obtain ⟨a, hra, hab, hx⟩ := hB r n x
    have ha : p a ∈ Subtype.val ⁻¹' W := by
      apply hs'
      intro i hi
      have hstep : step a i = step b i := by
        rcases lt_or_ge i b with h | h
        · have hle : i ≤ r := Finset.le_sup (f := id) (Finset.mem_filter.mpr ⟨hi, h⟩)
          simp [step, (hle.trans_lt hra).not_ge, h.not_ge]
        · simp [step, h, (hab.trans (hb r hr)).le.trans h]
      change step a i ∈ D i
      rw [hstep]
      exact (hD i hi).2
    rw [he] at ha
    change dist ((f (p a)).val x) ((f z).val x) < _ at hx
    exact hx.not_ge (le_of_lt (show _ < dist ((f (p a)).val x) ((f z).val x) from ha))
  have e := congrArg (fun y : Z ↦ y.val b) (hf.injective eq)
  simp [p, z, step] at e

variable {G : System}

/-- Complementary evaluations give the characteristic function of the final segment. -/
def Tower.proj (h : Tower G) (k : K G) (a : Level) : ℝ :=
  k.val.val (h.row a (observe 0 true)) + k.val.val (h.row a (observe 0 false))

/-- The ordinal quotient is continuous. -/
theorem Tower.cont (h : Tower G) : Continuous h.proj :=
  continuous_pi fun _ ↦ (Tower.cont_eval _).add (Tower.cont_eval _)

/-- The quotient cannot embed in any pointwise space over a Lindelöf space. -/
theorem Tower.bad (h : Tower G) : ¬ IsCoLindelof (range h.proj) := by
  apply obstruction
  · exact ⟨⟨zeroPt G, .inl rfl⟩, funext fun _ ↦ zero_add _⟩
  intro a
  let x : Col := (a, fun _ ↦ false)
  refine ⟨⟨col G x, .inr (mem_range_self _)⟩, funext fun b ↦ ?_⟩
  by_cases hab : a ≤ b
  · cases e : G b x 0 <;> simp [Tower.proj, col, Tower.row, cut, observe, bit, step,
      show x.1 ≤ b from hab, hab, e]
  · simp [Tower.proj, col, Tower.row, cut, bit, step, show ¬ x.1 ≤ b from hab, hab]

/-- The compact co-Lindelöf space has a continuous image which fails to be co-Lindelöf. -/
theorem op0428 : Diamond → ¬ CpTheoryAndFunctionSpaces.CompactCoLindelofContinuousImage := by
  intro hd hp
  obtain ⟨G, h, hl⟩ := exists_tower hd
  have : CompactSpace (K G) := isCompact_iff_compactSpace.mp h.compact
  have : CompactSpace (range h.proj) := isCompact_iff_compactSpace.mp (isCompact_range h.cont)
  have : T2Space (CpSpace (space G)) := by unfold CpSpace; infer_instance
  exact h.bad (hp _ (K G) (range h.proj) inferInstance hl inferInstance inferInstance
    inferInstance inferInstance ⟨Subtype.val, IsEmbedding.subtypeVal⟩
    ⟨rangeFactorization h.proj, h.cont.subtype_mk _, rangeFactorization_surjective⟩)

/-- The quotient map from the compactum is perfect. -/
theorem op2725 : Diamond → ¬ CoLindelofPerfectImage := by
  intro hd hp
  obtain ⟨G, h, hl⟩ := exists_tower hd
  have : CompactSpace (K G) := isCompact_iff_compactSpace.mp h.compact
  have hc : Continuous (rangeFactorization h.proj) := h.cont.subtype_mk _
  exact h.bad (hp (K G) (range h.proj) ⟨space G, inferInstance, Subtype.val,
    inferInstance, hl, IsEmbedding.subtypeVal⟩ inferInstance _ ⟨hc, hc.isClosedMap,
      rangeFactorization_surjective, fun _ ↦ (isClosed_singleton.preimage hc).isCompact⟩)

end TopologyByExample.OpenProblems.Resolved.DiamondCp
