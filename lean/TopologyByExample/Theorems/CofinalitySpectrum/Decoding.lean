/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Tests
public import TopologyByExample.Theorems.CofinalitySpectrum.Language

/-!
# Coding four coordinates in a product order

Two applications of pairing for the same order give a code for an arbitrary letter.
No monotonicity of the projections is used.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

universe v

namespace Language

variable {A : Type v} {X : A → Type u} {M : Language X} {a : A}

/-- Index of a distinguished order whose elements code quadruples. -/
def quad (M : Language X) (a : A) := M.prod (M.prod a a) (M.prod a a)

/-- Read a product code as a quadruple. -/
def decode (M : Language X) (a : A) (x : X (M.quad a)) : Entry (X a) :=
  let c := M.pair (M.prod a a) (M.prod a a) x
  ⟨(M.pair a a c.1).1, (M.pair a a c.1).2, (M.pair a a c.2).1, (M.pair a a c.2).2⟩

theorem decode_bijective (M : Language X) (a : A) : Function.Bijective (M.decode a) := by
  let g (x : Entry (X a)) := (M.pair (M.prod a a) (M.prod a a)).symm
    ((M.pair a a).symm (x.x, x.y), (M.pair a a).symm (x.q, x.d))
  have h : Function.LeftInverse g (M.decode a) := by
    intro x
    simp [g, decode]
  have k : Function.RightInverse g (M.decode a) := by
    intro x
    simp [g, decode]
  exact ⟨h.injective, k.surjective⟩

/-- Read the word at its actual length using the four coordinates. -/
def unpack (M : Language X) (a : A) (w : M.W (M.quad a)) : Word (X (M.quad a)) (X a) :=
  ⟨M.len w, fun i ↦ M.decode a (M.read w i)⟩

variable {Γ : List (Kind A)} {F : M.Env Γ → X (M.quad a)}

/-- Every coordinate of a decoded term is a term. -/
theorem decode_coord (hf : M.Expr Γ (.point (M.quad a)) F)
    {g : Entry (X a) → X a} (hg : Coord g) :
    M.Expr Γ (.point a) (fun e ↦ g (M.decode a (F e))) := by
  cases hg with
  | x => exact .left (.left hf)
  | y => exact .right (.left hf)
  | q => exact .left (.right hf)
  | d => exact .right (.right hf)
  | param x => exact .param (s := .point a) x

variable {G H : M.Env Γ → X (M.quad a)}

theorem decode_term (hF : M.Expr Γ (.point (M.quad a)) F)
    (hG : M.Expr Γ (.point (M.quad a)) G) (hH : M.Expr Γ (.point (M.quad a)) H)
    {f} (hf : Term (X := X a) f) : M.Expr Γ (.point a) (fun e ↦
      f (M.decode a (F e)) (M.decode a (G e)) (M.decode a (H e))) := by
  cases hf with
  | a h => exact decode_coord hF h
  | b h => exact decode_coord hG h
  | c h => exact decode_coord hH h

variable [∀ i, LinearOrder (X i)]

theorem decode_comparison (hF : M.Expr Γ (.point (M.quad a)) F)
    (hG : M.Expr Γ (.point (M.quad a)) G) (hH : M.Expr Γ (.point (M.quad a)) H)
    {Q} (h : Comparison (X := X a) Q) : M.Form Γ (fun e ↦
      Q (M.decode a (F e)) (M.decode a (G e)) (M.decode a (H e))) := by
  induction h with
  | le f g => exact .le (decode_term hF hG hH f) (decode_term hF hG hH g)
  | eq f g => exact .eq (decode_term hF hG hH f) (decode_term hF hG hH g)
  | and _ _ p q => exact .and p q
  | or _ _ p q => exact .or p q
  | imp _ _ p q => exact .imp p q

end Language

end TopologyByExample.CofinalitySpectrum
