/-
Copyright (c) 2026 Sohail Farhangi, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Sohail Farhangi, Evgenii Pavlov

Adapted from Sohail Farhangi's Lean-Certificates, produced by OpenAI Codex.
Modified for Topology by Example by OpenAI Codex (GPT-6) under the direction
of Evgenii Pavlov. See README.md for the source revision and port details.
-/
module
public import Katznelson.Remainder

/-! Round a tick of size 1/r in a long cyclic meter. -/
@[expose] public section
noncomputable section
namespace Katznelson.FiniteRotation
open Finset

variable {P p r : ℕ} {ν : ℝ}

def meterUnit (p P r : ℕ) : ℤ := round ((p:ℝ)/(r*P))
def rate (p P r : ℕ) := (meterUnit p P r:ℝ)*P/p

theorem rate_ok (hp : 0 < p) (hP : 0 < P) (hr : 0 < r)
    (hl : (r:ℝ)*P ≤ ν*p) : |(r:ℝ)*rate p P r - 1| ≤ ν := by
  have hc : (0:ℝ) < p := by positivity
  have ht : |(meterUnit p P r:ℝ)-(p:ℝ)/(r*P)| ≤ 1 := by
    rw [abs_sub_comm]
    exact (abs_sub_round _).trans (by norm_num)
  rw [show (r:ℝ)*rate p P r - 1 = ((meterUnit p P r:ℝ)-(p:ℝ)/(r*P)) * (r*P) / p by
    unfold rate; field_simp,abs_div,abs_of_pos hc,abs_mul,
    abs_of_pos (by positivity : 0 < (r:ℝ)*P),div_le_iff₀ hc]
  exact (mul_le_of_le_one_left (by positivity) ht).trans hl

def readout (P r : ℕ) (x : ZMod p) : ℝ := x.val * rate p P r

theorem readout_ok [NeZero p] {x y : ZMod p} {e b : ℤ} (h : y = x + (e:ZMod p))
    (hd : |(e:ℝ)*rate p P r - b| ≤ ν) :
    Tracks P ν (readout P r x) (readout P r y) b := by
  obtain ⟨j,hj⟩ := lift_step h
  have he : (y.val:ℝ)-x.val = j*(p:ℝ)+e := by exact_mod_cast hj
  have hp : (p:ℝ) ≠ 0 := by exact_mod_cast NeZero.ne p
  refine ⟨j*meterUnit p P r,?_⟩
  rw [readout,readout,← sub_mul,he,Int.cast_mul]
  convert hd using 2
  unfold rate
  field_simp
  ring

end Katznelson.FiniteRotation
end
