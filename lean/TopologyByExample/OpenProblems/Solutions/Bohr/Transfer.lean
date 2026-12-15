/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Bohr.Syndetic
import TopologyByExample.OpenProblems.Solutions.Bohr.Radix
public import Mathlib.Topology.Instances.AddCircle.Real
public import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Algebra.Order.Round
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# From the finite cyclic construction to the syndetic difference problem

Following Section 2 of *A Bohr recurrent set of integers with a finitely
colorable distance graph*, Hexagon 2612.01885v1 (Ryan Alweiss, submitting
contributor), test the generating character along with rounded frequencies.
A small value of the generating character gives a short representative of
the shift. This bounds the accumulated rounding error.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr

open Opit2Ch38To55 Filter Topology
noncomputable section

private theorem short {q : ℕ} [NeZero q] (s : ZMod q) :
    ∃ a : ℤ, (a : ZMod q) = s ∧ |(a : ℝ)| / q = ‖ZMod.toAddCircle s‖ := by
  obtain ⟨z,rfl⟩ := ZMod.intCast_surjective s
  have hq : (0 : ℝ) < q := by exact_mod_cast NeZero.pos q
  refine ⟨z - round ((z : ℝ) / q) * (q : ℤ), by simp, ?_⟩
  rw [ZMod.toAddCircle_intCast, UnitAddCircle.norm_eq]
  push_cast
  rw [← abs_of_pos hq, ← abs_div, abs_of_pos hq]
  congr 1
  field_simp

private theorem rounded (q : ℕ) [NeZero q] (b : UnitAddCircle) :
    ∃ χ : ZMod q →+ UnitAddCircle, ∀ a : ℤ,
      ‖a • b - χ a‖ ≤ |(a : ℝ)| / q := by
  have hq : (0 : ℝ) < q := by exact_mod_cast NeZero.pos q
  obtain ⟨x,rfl⟩ := QuotientAddGroup.mk_surjective b
  let j := round ((q : ℝ)*x)
  refine ⟨j • (ZMod.toAddCircle : ZMod q →+ UnitAddCircle), fun a ↦ ?_⟩
  rw [AddMonoidHom.smul_apply, ZMod.toAddCircle_intCast, ← AddCircle.coe_zsmul,
    ← AddCircle.coe_zsmul, ← AddCircle.coe_sub, zsmul_eq_mul, zsmul_eq_mul,
    UnitAddCircle.norm_eq]
  refine (round_le _ 0).trans ?_
  rw [Int.cast_zero, sub_zero, show (a : ℝ)*x - j*(a/q) =
    a/q * (q*x - j) by field_simp, abs_mul, abs_div, abs_of_pos hq]
  exact mul_le_of_le_one_right (by positivity) ((abs_sub_round _).trans (by norm_num))

/-- The finite cyclic assertion required in the proof. -/
@[expose] public def CyclicTests (k : ℕ) : Prop :=
  ∀ (d : ℕ) (ε : ℝ), 0 < ε → ∃ (q : ℕ) (_ : NeZero q) (c : ZMod q → Fin k), Odd q ∧
    ∀ χ : Fin d → ZMod q →+ UnitAddCircle, ∃ s,
      (∀ i, ‖χ i s‖ < ε) ∧ ∀ x, c (x + s) ≠ c x

private def test (n : ℕ) (D : Set ℤ) : Prop :=
  ∀ b : Fin n → UnitAddCircle, ∃ s ∈ D, ∀ i, ‖s • b i‖ < 1 / ((n : ℝ) + 1)

private theorem digit {k : ℕ} [NeZero k] (h : CyclicTests k) (n : ℕ) (m : ℤ) :
    ∃ q : ℤ, 0 < q ∧ Odd q ∧
      ∃ (c : ℤ → ZMod k) (D : Set ℤ), test n D ∧ (∀ x t, c (x + q * t) = c x) ∧
        ∀ s ∈ D, ∃ a, s = m * a ∧ 2 * |a| ≤ q ∧ ∀ x, c (x + a) ≠ c x := by
  let δ := 1 / ((n : ℝ) + 1)
  have hd : 0 < δ := by unfold δ; positivity
  have hd' : δ ≤ 1 := div_le_self (by norm_num) (by simp)
  obtain ⟨q,hq,c,ho,hc⟩ := h (n+1) (δ / 2) (half_pos hd)
  let f (x : ℤ) := ZMod.finEquiv k (c (x : ZMod q))
  let D : Set ℤ := {s | ∃ a : ℤ, s = m * a ∧ 2 * |a| ≤ (q : ℤ) ∧ ∀ x, f (x + a) ≠ f x}
  refine ⟨q, by exact_mod_cast NeZero.pos q, by exact_mod_cast ho, f, D, ?_,
    by intros; simp [f], fun _ hs ↦ hs⟩
  intro b
  choose χ hχ using fun i ↦ rounded q (m • b i)
  obtain ⟨s,hs,he⟩ := hc (Fin.cons ZMod.toAddCircle χ)
  obtain ⟨a,rfl,ha⟩ := short s
  have hl : |(a : ℝ)| / q < δ / 2 := ha.trans_lt (by simpa using hs 0)
  refine ⟨m * a, ⟨a,rfl,?_,?_⟩, ?_⟩
  · have hp : (0 : ℝ) < q := by exact_mod_cast NeZero.pos q
    have hh := (div_lt_iff₀ hp).mp (hl.trans_le (by linarith : δ / 2 ≤ 1 / 2))
    exact_mod_cast (by linarith : 2 * |(a : ℝ)| ≤ q)
  · intro x hx
    apply he (x : ZMod q)
    simpa using (ZMod.finEquiv k).injective hx
  · intro i
    have hi : ‖χ i (a : ZMod q)‖ < δ / 2 := by simpa using hs i.succ
    rw [mul_comm m, mul_smul]
    exact lt_of_le_of_lt (norm_le_norm_sub_add _ (χ i (a : ZMod q)))
      ((add_lt_add ((hχ i a).trans_lt hl) hi).trans_eq (add_halves δ))

private abbrev CharZ := {f : ℤ → Circle // ∀ x y : ℤ, f (x + y) = f x * f y}

private theorem real_char (χ : CharZ) :
    ∃ b : UnitAddCircle, ∀ x : ℤ, χ.val x = AddCircle.toCircle (x • b) := by
  obtain ⟨b,hb⟩ := (AddCircle.homeomorphCircle (one_ne_zero : (1 : ℝ) ≠ 0)).surjective (χ.val 1)
  rw [AddCircle.homeomorphCircle_apply] at hb
  let f : ℤ →+ Additive Circle := AddMonoidHom.mk' (fun x ↦ Additive.ofMul (χ.val x))
    (fun x y ↦ congrArg Additive.ofMul (χ.property x y))
  refine ⟨b, fun x ↦ ?_⟩
  rw [AddCircle.toCircle_zsmul, hb]
  exact congrArg Additive.toMul (show f x = x • f 1 by
    rw [← map_zsmul, zsmul_eq_mul, mul_one, Int.cast_id])

private theorem near (χ : CharZ) (V : Set ℤ)
    (hv : V ∈ @nhds ℤ (TopologicalSpace.induced χ.val inferInstance) 0) :
    ∃ b : UnitAddCircle, ∀ᶠ n : ℕ in atTop, ∀ s : ℤ,
      ‖s • b‖ < 1 / ((n : ℝ) + 1) → s ∈ V := by
  obtain ⟨b,hb⟩ := real_char χ
  rw [nhds_induced, mem_comap] at hv
  obtain ⟨U,hu,hsub⟩ := hv
  rw [hb, zero_smul] at hu
  obtain ⟨ε,hε,he⟩ := Metric.mem_nhds_iff.mp
    (AddCircle.continuous_toCircle.continuousAt.preimage_mem_nhds hu)
  refine ⟨b, ?_⟩
  filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds hε)]
    with n hn
  intro s hs
  apply hsub
  rw [Set.mem_preimage,hb]
  exact he (by simpa [Metric.mem_ball] using hs.trans hn)

private theorem recurrent (U : Set ℤ) (hu : U ∈ @nhds ℤ (addBohrTopology ℤ) 0) :
    ∃ n, ∀ D, test n D → ∃ s ∈ D, s ∈ U := by
  classical
  rw [addBohrTopology, nhds_iInf] at hu
  obtain ⟨I,hI,V,hv,rfl⟩ := Filter.mem_iInf.mp hu
  let _ := hI.fintype
  choose b hb using fun i : I ↦ near i.val (V i) (hv i)
  obtain ⟨n,hn,hnb⟩ := ((eventually_ge_atTop (Fintype.card I)).and
    (eventually_all.mpr hb)).exists
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le (α := I) (β := Fin n)
    (by simpa only [Fintype.card_fin] using hn)
  refine ⟨n, fun D hd ↦ ?_⟩
  obtain ⟨s,hs,he⟩ := hd (Function.extend e b 0)
  refine ⟨s,hs,Set.mem_iInter.mpr fun i ↦ hnb i s ?_⟩
  simpa only [e.injective.extend_apply] using he (e i)

/-- A single fixed bound on the cyclic colourings suffices for the negative answer. -/
public theorem not_syndetic_of_cyclic {k : ℕ} [NeZero k] (h : CyclicTests k) :
    ¬ PestovSyndeticDifferenceSetBohrNeighborhood := by
  obtain ⟨f,hf⟩ := assemble (k := k) test (fun n m _ ↦ digit h n m)
  apply not_syndetic_of_coloring f
  intro U hu
  obtain ⟨n,hn⟩ := recurrent U hu
  obtain ⟨D,hd,hs⟩ := hf n
  obtain ⟨s,hsd,hsu⟩ := hn D hd
  exact ⟨s,hsu,hs s hsd⟩

end
end TopologyByExample.OpenProblems.Solutions.Bohr
