/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.ProductTree
public import TopologyByExample.Theorems.CofinalitySpectrum.Spectrum

/-!
# Transferring treetops to the product tree

Read an increasing sequence as words on a single distinguished order. Injectivity of
the product code transfers initial-segment agreement to the original tree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

universe v

namespace Language

variable {A : Type v} {X : A → Type u} {M : Language X} {a : A}

variable [∀ i, LinearOrder (X i)]

/-- The initial-segment order in a distinguished tree. -/
def Initial (M : Language X) {a : A} (w z : M.W a) : Prop :=
  M.len w ≤ M.len z ∧ ∀ i < M.len w, M.read w i = M.read z i

/-- Every strictly increasing sequence of length κ has an upper word in this tree. -/
def BoundedChains (M : Language X) (a : A) (κ : Cardinal.{u}) : Prop :=
  ∀ f : Stage κ → M.W a,
    (∀ ⦃i j⦄, i < j → M.Initial (f i) (f j) ∧ M.len (f i) < M.len (f j)) →
      ∃ z, ∀ i, M.Initial (f i) z

/-- The treetop spectrum on infinite regular cardinals. -/
def unbounded (M : Language X) : Set Cardinal.{u} :=
  {κ | κ.IsRegular ∧ ∃ a, ¬ M.BoundedChains a κ}

/-- The treetop cardinal. -/
noncomputable def treetop (M : Language X) : Cardinal.{u} := sInf M.unbounded

theorem Represents.initial {w v : Word (X (M.quad a)) (X a)} {y z : M.W (M.quad a)}
    (hw : M.Represents a y w) (hv : M.Represents a z v) (hp : w.Prefix v) :
    M.Initial y z := by
  refine ⟨hw.1.symm.trans_le (hp.1.trans_eq hv.1), fun i hi ↦ ?_⟩
  have hi' := hi.trans_eq hw.1.symm
  apply (M.decode_bijective a).1
  exact (hw.2 i hi').symm.trans ((hp.2 i hi').trans (hv.2 i (hi'.trans_le hp.1)))

variable [∀ i, BoundedOrder (X i)]

theorem ESTT.bounds (h : M.ESTT) {κ : Cardinal.{u}}
    (hb : M.BoundedChains (M.quad a) κ) : (h.tree a).Bounds κ := by
  intro f hf hc
  choose g hg using (show ∀ i, ∃ z, M.Represents a z (f i) from hf)
  have hstep ⦃i j⦄ (hij : i < j) : M.Initial (g i) (g j) ∧ M.len (g i) < M.len (g j) :=
    ⟨(hg i).initial (hg j) (hc hij).1,
      (hg i).1.symm.trans_lt ((hc hij).2.trans_eq (hg j).1)⟩
  obtain ⟨z, hz⟩ := hb g hstep
  refine ⟨M.unpack a z, ⟨z, M.represents_unpack a z⟩, fun i ↦ ?_⟩
  refine ⟨(hg i).1.trans_le (hz i).1, fun j hj ↦ ?_⟩
  exact ((hg i).2 j hj).trans (congrArg (M.decode a) ((hz i).2 _ (hj.trans_eq (hg i).1)))

theorem ESTT.hasTrees (h : M.ESTT) {t : Cardinal.{u}}
    (ht : ∀ κ ∈ M.unbounded, t ≤ κ) : HasTrees X t := by
  refine fun a ↦ ⟨_, h.tree a, fun κ hk hr ↦ h.bounds ?_⟩
  by_contra hn
  exact hk.not_ge (ht κ ⟨hr, _, hn⟩)

end Language

end TopologyByExample.CofinalitySpectrum
