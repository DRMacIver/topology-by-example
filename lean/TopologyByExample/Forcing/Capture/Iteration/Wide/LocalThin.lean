/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Interpret
public import TopologyByExample.Forcing.Capture.Frame.Formula.Logic
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Readings

/-!
# Localizing a chain condition in a generic extension

Represent a graph on a ground set by an event on each pair of vertices.
If every independent set in the extension is countable, one member of
the generic filter ensures that statement in all extensions through it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {G H H' : Set ZFSet.{u}}
variable {Y A E σ p q x y : ZFSet.{u}}

open CaptureEvents CaptureFormula TreePoset

variable {P : ForcingPoset M.carrier}

/-- A graph has no uncountable independent set. -/
def Sparse (V : Set ZFSet.{u}) [TransitiveModel V] (Y A : ZFSet.{u}) :=
  Thin V Y fun x y ↦ ZFSet.pair x y ∉ A

/-- This graph condition is uniform in transitive models. -/
theorem sparse_uniform : Uniform.{u} fun V _ ρ ↦ Sparse V (ρ 0) (ρ 1) := by
  unfold Sparse Thin IsCountableIn
  uform [has_injection]

/-- Formulate sparsity directly using events. -/
def NoClique (V : Set ZFSet.{u}) [TransitiveModel V] (Y E : ZFSet.{u}) (G : Set ZFSet.{u}) :=
  Thin V Y fun x y ↦ ¬ Happens E G (ZFSet.pair x y)

/-- A single condition suffices. -/
theorem local_sparse (hG : IsGeneric P G) (hy : Y ∈ M.carrier)
    (ha : A ∈ (M.extend _ hG).carrier) (hs : Sparse (M.extend _ hG).carrier Y A) :
    ∃ E, Code P (ZFSet.prod Y Y) E ∧
      (∀ x ∈ Y, ∀ y ∈ Y, Happens E G (ZFSet.pair x y) ↔ ZFSet.pair x y ∈ A) ∧
      ∃ p ∈ G, ∀ H (hH : IsGeneric P H), p ∈ H →
        NoClique (M.extend P hH).carrier Y E H := by
  obtain ⟨σ, hm, hn, rfl⟩ := ha
  obtain ⟨E, hE, hh⟩ := read_name P (prod_mem hy hy) hm hn
  let ρ : ℕ → ZFSet.{u} := fun i ↦ if i = 0 then check P.one Y else σ
  have hv (i) : ρ i ∈ M.carrier := by
    unfold ρ
    split
    · exact check_mem P.one_mem hy
    exact hm
  have hn' (i) : IsName P.P (ρ i) := by
    unfold ρ
    split
    · exact isName_check P.one_mem_P _
    exact hn
  obtain ⟨φ, hφ⟩ := sparse_uniform.{u}
  have hr {H} (hH : IsGeneric P H) : Realize (genericExtension M.carrier P.P H) φ (val H ∘ ρ) ↔
      Sparse (M.extend P hH).carrier Y (val H σ) := by
    refine (hφ (M.extend P hH).carrier _ (fun i ↦ ⟨_, hv i, hn' i, rfl⟩)).trans ?_
    simp only [ρ, ite_true, Nat.one_ne_zero, ite_false, val_check hH.one_mem]
  obtain ⟨p, hp, hp'⟩ := (truth_lemma hG φ hv hn').mp ((hr hG).mpr hs)
  refine ⟨E, hE, fun _ hx _ hy ↦ hh _ hG _ (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩), p, hp,
    fun H hH hg B hB hsub h ↦ ?_⟩
  have hs' := (hr hH).mp ((truth_lemma hH φ hv hn').mpr ⟨p, hg, hp'⟩)
  exact hs' B hB hsub fun x hx y hy hn h' ↦ h x hx y hy hn
    ((hh _ hH _ (ZFSet.pair_mem_prod.mpr ⟨hsub hx, hsub hy⟩)).mpr h')

end TopologyByExample.Forcing.CaptureWide
