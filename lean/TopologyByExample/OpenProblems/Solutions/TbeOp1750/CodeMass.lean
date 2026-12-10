/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp1750.Codes

/-!
# Bernoulli masses under codeword substitution

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1750

namespace Tile

private def join : Bool → (Tile → Test) → Test
  | false, f => .fork (.fork (f c) (f b)) (f a)
  | true, f => .fork (f b) (.fork (f c) (f a))

private theorem run_join (m : Bool) (f : Tile → Test) (t : Tile) (x : Stream) :
    (join m f).run (paste m t x) = (f t).run x := by cases m <;> cases t <;> rfl

private def residual (m : Bool) (u : Test) (t : Tile) : Test :=
  let v := u.branch (bits m t).1
  match (bits m t).2 with | none => v | some bit => v.branch bit

private theorem run_residual (m : Bool) (u : Test) (t : Tile) (x : Stream) :
    (residual m u t).run x = u.run (paste m t x) := by
  cases m <;> cases t <;> simp only [residual, bits, Test.run_branch, paste]

private theorem recover_mass (m : Bool) (u : Test) (r : ℝ) :
    (join m (residual m u)).mass r = u.mass r := by
  apply Test.mass_congr
  intro x
  calc
    _ = (join m (residual m u)).run (paste m (read m x) (rest m x)) := by rw [paste_read_rest]
    _ = _ := by rw [run_join, run_residual, paste_read_rest]

private def score : Bool → ℝ → (Tile → ℝ) → ℝ
  | false, s, f => (1 - s) * ((1 - s) * f c + s * f b) + s * f a
  | true, s, f => (1 - s) * f b + s * ((1 - s) * f c + s * f a)

private theorem mass_join (m : Bool) (f : Tile → Test) (s : ℝ) :
    (join m f).mass s = score m s (fun t ↦ (f t).mass s) := by cases m <;> rfl

private theorem depth_residual {n : ℕ} {u : Test} (h : u.depth ≤ n + 1)
    (m : Bool) (t : Tile) : (residual m u t).depth ≤ n := by
  have hbr {v : Test} {n : ℕ} (hv : v.depth ≤ n + 1) (bit : Bool) : (v.branch bit).depth ≤ n := by
    cases v <;> cases bit <;> simp_all [Test.depth, Test.branch]
  have hfirst := hbr h (bits m t).1
  unfold residual
  split
  · exact hfirst
  · exact hbr (hfirst.trans (Nat.le_succ _)) _

private theorem preserves_of_match (m k : Bool) (r s : ℝ)
    (hw : ∀ f, score m s f = score k r f) : Preserves r s (recode m k) := by
  have aux (n : ℕ) : ∀ u : Test, u.depth ≤ n → ∃ v : Test,
      (∀ x, v.run x = u.run (recode m k x)) ∧ v.mass s = u.mass r := by
    induction n with
    | zero =>
      intro u hu
      cases u with
      | leaf bit => exact ⟨.leaf bit, fun _ ↦ rfl, rfl⟩
      | fork l h => simp [Test.depth] at hu
    | succ n ih =>
      intro u hu
      choose v hv hm using fun t : Tile ↦ ih (residual k u t) (depth_residual hu k t)
      refine ⟨join m v, fun x ↦ ?_, ?_⟩
      · let t := read m x
        let z := rest m x
        have he : paste m t z = x := paste_read_rest m x
        calc
          _ = (join m v).run (paste m t z) := by rw [he]
          _ = (residual k u t).run (recode m k z) := by rw [run_join, hv]
          _ = u.run (recode m k x) := by rw [run_residual, ← recode_paste, he]
      · rw [mass_join, hw]
        simp only [hm]
        rw [← mass_join, recover_mass]
  exact fun u ↦ aux u.depth u le_rfl

private def coordTest : ℕ → Test
  | 0 => .fork (.leaf false) (.leaf true)
  | n + 1 => .fork (coordTest n) (coordTest n)

private theorem run_coord (n : ℕ) (x : Stream) : (coordTest n).run x = x n := by
  induction n generalizing x with
  | zero => cases h : x 0 <;> simp [coordTest, Test.run, h]
  | succ n ih => simp [coordTest, Test.run, ih, tail]

private theorem continuous_run (t : Test) : Continuous t.run := by
  obtain ⟨n, E, he, _⟩ := t.presentation
  rw [continuous_bool_rng true]
  have h : t.run ⁻¹' {true} = initial n ⁻¹' (E : Set (Word n)) := Set.ext fun x ↦ he x
  rw [h]
  exact (isClopen_discrete _).preimage (continuous_pi fun i ↦ continuous_apply i.val)

private theorem continuous_of_preserves {f : Stream → Stream} {r s : ℝ} (h : Preserves r s f) :
    Continuous f := by
  apply continuous_pi
  intro n
  obtain ⟨u, hu, _⟩ := h (coordTest n)
  have he : (fun x ↦ f x n) = u.run := funext fun x ↦ by rw [hu, run_coord]
  rw [he]
  exact continuous_run u

/-- Codeword substitution sends the squared parameter to the cubic root parameter. -/
theorem square_homeomorphic {r : ℝ} (hr : r ^ 3 + r ^ 2 - 1 = 0) :
    BernoulliHomeomorphic r (r ^ 2) := by
  have hw (f : Tile → ℝ) : score false (r ^ 2) f = score true r f := by
    unfold score
    linear_combination (1 - r) * (f b - f c) * hr
  have hp := preserves_of_match false true r (r ^ 2) hw
  have hi := preserves_of_match true false (r ^ 2) r (fun f ↦ (hw f).symm)
  let h : Stream ≃ₜ Stream :=
    { toFun := recode false true
      invFun := recode true false
      left_inv := recode_inverse false true
      right_inv := recode_inverse true false
      continuous_toFun := continuous_of_preserves hp
      continuous_invFun := continuous_of_preserves hi }
  exact ⟨h, pushforward_iff.mpr ⟨h.continuous, hp⟩⟩

end Tile

end TopologyByExample.OpenProblems.Solutions.TbeOp1750
