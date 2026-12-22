/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Maps

/-!
# Coding tagged subsets of families of reals

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

open Cardinal Coding

variable {α : Type} {I O D : ZFSet.{0}}

/-- Combine an index code and codes local to each fibre into a single real. -/
theorem tag_embedding {C : α → Set (Set ℕ)} (g : α ↪ Set ℕ)
    (hf : ∀ i, Nonempty (Set (C i) ↪ Set ℕ)) :
    Nonempty ((Σ i, Set (C i)) ↪ Set ℕ) := by
  have hp : Nonempty ((Set ℕ × Set ℕ) ↪ Set ℕ) := by
    change #(Set ℕ × Set ℕ) ≤ #(Set ℕ)
    simp [mk_prod, continuum_mul_self]
  obtain ⟨p⟩ := hp
  let f (i : α) := Classical.choice (hf i)
  refine ⟨⟨fun x ↦ p (g x.1, f x.1 x.2), ?_⟩⟩
  rintro ⟨i, x⟩ ⟨j, y⟩ h
  obtain rfl := g.injective (congrArg Prod.fst (p.injective h))
  obtain rfl := (f i).injective (congrArg Prod.snd (p.injective h))
  rfl

/-- The index injection obtained by tagging the empty set. -/
def emptyTag {C : α → Set (Set ℕ)} (g : (Σ i, Set (C i)) ↪ Set ℕ) : α ↪ Set ℕ where
  toFun i := g ⟨i, ∅⟩
  inj' _ _ h := congrArg Sigma.fst (g.injective h)

/-- Restrict the tagged injection to a single fibre. -/
def onTag {C : α → Set (Set ℕ)} (g : (Σ i, Set (C i)) ↪ Set ℕ) (i : α) :
    Set (C i) ↪ Set ℕ where
  toFun x := g ⟨i, x⟩
  inj' _ _ h := eq_of_heq (Sigma.mk.inj (g.injective h)).2

variable [LinearOrder α] (e : Coding α I)

/-- Encode a cover by its graph, separating the cardinal bounds on indices
and tagged subsets. -/
theorem encode_cover (C : α → Set (Set ℕ)) (g : (Σ i, Set (C i)) ↪ Set ℕ)
    (h : ∀ E, ∃ i, ∀ j ≥ i, E ∈ C j) :
    CoverIn Set.univ (powersetIn Set.univ ZFSet.omega) I e.order
      (e.relation reals.power C) := by
  refine ⟨(e.injection_iff reals).mpr ⟨emptyTag g⟩, fun z hz ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := e.onto _ hz
    exact ⟨reals.image (C i), Set.mem_univ _, (e.mem_relation reals.power).mpr rfl,
      reals.image_sub _, ((reals.restrict (C i)).power.injection_iff reals).mpr ⟨onTag g i⟩⟩
  obtain ⟨E, rfl⟩ := reals.onto _ hx
  obtain ⟨i, hi⟩ := h E
  refine ⟨_, e.mem i, fun y hy hij U _ hu ↦ ?_⟩
  obtain ⟨j, rfl⟩ := e.onto _ hy
  rw [← (e.mem_relation reals.power).mp hu]
  exact reals.mem_image.mpr (hi j ((e.mem_order i j).mp hij))


include e in
/-- Extract an ordinary family of subsets from the internal cover. -/
theorem read_cover (ho : ∀ i j, ZFSet.pair (e.enc i) (e.enc j) ∈ O ↔ i ≤ j)
    (hc : CoverIn Set.univ (powersetIn Set.univ ZFSet.omega) I O D) :
    ∃ C : α → Set (Set ℕ), (∀ E, ∃ i, ∀ j ≥ i, E ∈ C j) ∧
      Nonempty ((Σ i, Set (C i)) ↪ Set ℕ) := by
  obtain ⟨g⟩ := (e.injection_iff reals).mp hc.1
  choose U hu using fun i ↦ hc.2.1 _ (e.mem i)
  refine ⟨fun i ↦ reals.pre (U i), fun E ↦ ?_, tag_embedding g fun i ↦ ?_⟩
  · obtain ⟨z, hz, h⟩ := hc.2.2 _ (reals.mem E)
    obtain ⟨i, rfl⟩ := e.onto _ hz
    exact ⟨i, fun j hij ↦ h _ (e.mem j) ((ho i j).mpr hij) _ (hu j).1 (hu j).2.1⟩
  exact ((reals.fibre _ (hu i).2.2.1).power.injection_iff reals).mp (hu i).2.2.2

end TopologyByExample.Forcing.CohenSymmetry
