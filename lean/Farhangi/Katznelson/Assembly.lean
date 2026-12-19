/-
Copyright (c) 2026 Sohail Farhangi, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Sohail Farhangi, Evgenii Pavlov

Adapted from Sohail Farhangi's Lean-Certificates, produced by OpenAI Codex.
Modified for Topology by Example by OpenAI Codex (GPT-6) under the direction
of Evgenii Pavlov. See README.md for the source revision and port details.
-/
module
public import Katznelson.Layers

/-! Assembling the local maps. -/
@[expose] public section
noncomputable section
namespace Katznelson.FiniteRotation.Layers
variable {m n : ℕ} [NeZero n] {κ : ℝ}
  {O : Outer m κ} {I : Inner O n} {X : Type}
  {edge : X → X → Move n → Prop} (L : Layers I edge)

def atLevel (k : ℕ) (x : X) :=
  inspectAt O.mid O.S (L.aux k x) fun c =>
    lookup I.core I.T (L.height k x) fun d => L.raw k x (combine k c d)

theorem level_ok {x y : X} {a : Move n} (h : edge x y a) (k : ℕ) (hk : k ≤ n)
    (hx : |L.level x-k| < 1) (hy : |L.level y-k| < 1) :
    dist (L.atLevel k y) (twist O.top.s (mult a) * L.atLevel k x) ≤ O.top.tol := by
  apply inspect_ok _ _ _ _ _ _ _ _ (current_bound a k) (L.now _ _ _ h k hk)
  intro c c' hc hc' he
  apply lookup_ok _ _ _ _ _ _ _ _ (early_bound a k) (L.prev _ _ _ h k hk hx hy)
  intro d d' hd hd' he'
  rw [split_pulse]
  exact L.after _ _ _ h k hk hx hy _ _ (Inner.combine_bound k hd hc)
    (Inner.combine_bound k hd' hc') (combine_shift he he')

def output (x : X) :=
  O.top.g (wt (L.level x/2)) (fun b => L.atLevel (layer (L.level x) b) x)

theorem output_ok {x y : X} {a : Move n} (h : edge x y a) :
    dist (L.output y) (twist m (mult a) * L.output x) ≤ κ := by
  have hs := L.slow _ _ _ h
  refine O.top.ok _ _ _ _ _ (wt_peak _) (wt_peak _) (layer_change hs) ?_
  intro b hx hy
  obtain ⟨hk,hx'⟩ := layer_error (L.low _) (L.high _) hx
  have hy' := (layer_error (L.low _) (L.high _) hy).2
  simp only [layer_same hs hx hy] at hy' ⊢
  exact L.level_ok h _ hk hx' hy'

end Katznelson.FiniteRotation.Layers
end
