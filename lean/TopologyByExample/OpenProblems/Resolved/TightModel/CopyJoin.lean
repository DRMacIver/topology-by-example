/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.CopyDown

/-!
# Combining projected lists

The lifting test inside the countable submodel can forget the
original entries below the distinguished height. The label
implications are the only external conditions left to impose.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

variable {D : Deck V} {x y z a b c d e f i j k p q r u v w m n K L θ h α β δ γ : ZFSet.{u}}

namespace Copies

variable (A : Copies D)

/-- The pattern of candidates sought inside K uses only the initial
segment cut and the projected finite list. -/
def Pattern (D : Deck V) (r α p : ZFSet.{u}) :=
  D.Keeps p r ∧ D.Initial p r α ∧ ∀ x ∈ p, D.Fits x r

namespace Projection

variable {A} (P : A.Projection K m q r)
include P

/-- The original list has the required pattern. -/
theorem original (hα : α ∈ D.ht m) (hq : q ∈ D.lists) (H : A.Represents K m) :
    Pattern D r α q := by
  refine ⟨P.back, ?_, fun x hx y hy ↦ D.flip (P.joint _ hy _ hx)⟩
  intro x hx hl
  obtain ⟨y, hy, he, -⟩ := P.copy x hx
    ((D.ordinal (D.entry hq hx)).mem_of_subset_of_mem (D.ordinal H.valid) hl hα)
  exact ⟨y, hy, he.symm⟩

/-- Testing compatibility with the projected list suffices inside K. -/
theorem lift (H : A.Represents K m) (hq : q ∈ D.lists) (hm : D.Fits m q)
    (hk : x ∈ K) (hx : x ∈ D.X) (hf : D.Fits x r) : D.Fits x q := by
  intro y hy
  have hy' := D.entry hq hy
  have high (ht : D.ht m ⊆ D.ht y) := H.above hk hx hy' ht (hm _ hy)
  rcases (D.ordinal hy').mem_trichotomous (D.ordinal H.valid) with h | h | h
  · obtain ⟨z, hz, hyz, hs⟩ := P.copy _ hy h
    have he := D.ht_eq hyz
    exact D.flip (A.relabel (D.entry P.list hz) hy' hx hyz.symm ((A.equiv _).symm hs)
      (D.ht_sub H.valid (he ▸ h)) (D.ht_sub H.valid (H.height _ hk hx).1) (D.flip (hf _ hz)))
  · exact high (by rw [h])
  exact high (D.ht_sub hy' h)

/-- Any internal solution of the pattern and the neighbourhood tests
gives a common extension with the old condition. -/
theorem join (H : A.Represents K m) (hq : q ∈ D.lists) (hm : D.Fits m q)
    (hd : e ∈ q) (he : D.label e = D.label m)
    (hα : α ∈ D.ht m) (hg : D.Gap q e α)
    (hp : p ∈ D.lists) (hk : p ⊆ K) (hpat : Pattern D r α p)
    (ha : ∀ i ∈ p, ¬ D.ht i ⊆ α → D.Accepts q e i) :
    D.poset.Le (p ∪ q) p ∧ D.poset.Le (p ∪ q) q := by
  refine D.amalgamate hp hq hd hg ?_ ?_ ?_
    (fun x hx ↦ P.lift H hq hm (hk hx) (D.entry hp hx) (hpat.2.2 x hx)) ha
  · intro x hx hh
    obtain ⟨y, hy, hyx⟩ := hpat.2.1 x hx hh
    obtain ⟨z, hz, hzy⟩ := P.back y hy
    exact ⟨z, hz, hzy.trans hyx⟩
  · intro x hx hh
    obtain ⟨y, hy, hyx⟩ := (P.original hα hq H).2.1 x hx hh
    obtain ⟨z, hz, hzy⟩ := hpat.1 y hy
    exact ⟨z, hz, hzy.trans hyx⟩
  intro i hi
  rw [D.ht_eq he]
  exact (H.height i (hk hi) (D.entry hp hi)).1

end Projection

end Copies

end TopologyByExample.Forcing.LevelSelection
