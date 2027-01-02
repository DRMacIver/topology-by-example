/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.Substitution

/-!
# Images by definable expressions

`imageOf a f` is a set of values. Its membership rule has no graph or
partial-function side conditions. The `zfdef` rule checks membership
and definability with a fresh bound variable, including for nested images.
No function object coding the external expression is assumed in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The image of a set under a set-valued expression. -/
def imageOf (a : ZFSet.{u}) (f : ZFSet.{u} → ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun x : a ↦ f x.val

theorem mem_imageOf {a y : ZFSet.{u}} {f : ZFSet.{u} → ZFSet.{u}} :
    y ∈ imageOf a f ↔ ∃ x ∈ a, y = f x := by
  rw [imageOf, ZFSet.mem_range]
  exact ⟨fun ⟨x, h⟩ ↦ ⟨x, x.property, h.symm⟩, fun ⟨x, hx, h⟩ ↦ ⟨⟨x, hx⟩, h.symm⟩⟩

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- For a restricted domain it suffices to prove closure only on that domain. -/
theorem imageOf_mem {a : ZFSet.{u}} {f : ZFSet.{u} → ZFSet.{u}} (ha : a ∈ M)
    (hm : ∀ x ∈ a, f x ∈ M) (hd : Definable2 M fun y x ↦ y = f x) :
    imageOf a f ∈ M := by
  have hr : Definable2 M (fun x y ↦ y = f x) := hd.reindex (fun | 0 => 1 | _ => 0)
  obtain ⟨b, hb, he⟩ := replacement_of_definable hr ha fun x hx ↦
    ⟨_, ⟨hm x hx, rfl⟩, fun _ h ↦ h.2⟩
  suffices imageOf a f = b from this.symm ▸ hb
  ext y
  rw [mem_imageOf, he]
  exact ⟨fun ⟨x, hx, h⟩ ↦ ⟨h.symm ▸ hm x hx, x, hx, h⟩, And.right⟩

/-- Form an image with a varying set and parameters. -/
theorem DefTerm.imageOf {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    {F : ZFSet.{u} → (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M t)
    (hf : DefTerm M fun ρ ↦ F (ρ 0) (fun i ↦ ρ (i + 1))) :
    DefTerm M fun ρ ↦ Forcing.imageOf (t ρ) (fun x ↦ F x ρ) := by
  refine of_mem (fun ρ hρ ↦ ?_) ?_
  · have h : DefTerm M fun η ↦ F (η 0) ρ := hf.substitute (.cons (.var 0) (.params hρ))
    exact imageOf_mem (ht.mem _ hρ) (fun x hx ↦ h.mem (fun _ ↦ x) fun _ ↦
      trans (ht.mem _ hρ) hx) h.graph
  · have h : DefinablePred M fun ρ ↦ ∃ x ∈ t (fun i ↦ ρ (i + 1)),
        ρ 0 = F x (fun i ↦ ρ (i + 1)) :=
      .bex' ht.shift (.eq' (.var 1) (hf.reindex fun | 0 => 0 | i + 1 => i + 2))
    exact h.of_iff fun _ _ ↦ mem_imageOf.symm

macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible refine DefTerm.imageOf ?_ ?_)

/-- Infer membership of a closed expression by checking its construction. -/
theorem DefTerm.const_mem {x : ZFSet.{u}} (h : DefTerm M fun _ ↦ x) : x ∈ M :=
  h.mem (fun _ ↦ ∅) (fun _ ↦ empty_mem M)

/-- Check an internal construction using the same term rules as `zfdef`. -/
macro "zfmem" : tactic => `(tactic| (apply DefTerm.const_mem; zfdef))

end TopologyByExample.Forcing
