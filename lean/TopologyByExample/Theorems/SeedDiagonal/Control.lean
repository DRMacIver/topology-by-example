/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeedDiagonal.Reservations

/-!
# Every continuous code is tested at a bounded stage

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SeedDiagonal

open Cardinal BernsteinRecursion BooleanLipham

variable {G : Type} [AddCommGroup G]

variable {d : ℕ → G} {p : Index → Entry G} {a : Index}
  {A : Index → Set G} {R : Index → AddSubgroup G → Set G} {t : Index → Job}

/-- Every job is scheduled unboundedly often. -/
def Repeats (t : Index → Job) : Prop := ∀ j a, ∃ b, a < b ∧ t b = j

variable [TopologicalSpace G] (h : Run d A R t p) (ht : Repeats t)

include h ht

theorem Run.served (r : Index) : ∃ a, (p a).1 ∉ prior d p a ∧ (p a).1 ∈ R r (prior d p a) := by
  obtain ⟨a, _, ha⟩ := ht (.inl r) r
  exact ⟨a, (h a).serve r ha⟩

theorem Run.size : #(total d p) = 𝔠 := by
  choose u _ hu using fun r : Index ↦ ht (.inl r) r
  let f : Index → total d p := fun r ↦ ⟨_, generator_mem d p (u r)⟩
  have ne (r s : Index) (hrs : u r < u s) : f r ≠ f s := by
    intro he
    have he' : (p (u r)).1 = (p (u s)).1 := congrArg Subtype.val he
    exact ((h _).serve _ (hu s)).1
      (AddSubgroup.subset_closure (.inr ⟨_, hrs, he'⟩))
  have hi : Injective f := by
    intro r s he
    rcases lt_trichotomy (u r) (u s) with hl | hl | hl
    · exact (ne _ _ hl he).elim
    · exact Sum.inl.inj ((hu r).symm.trans ((congrArg t hl).trans (hu s)))
    · exact (ne _ _ hl he.symm).elim
  exact le_antisymm (total_le _ _) (cardinal_index.ge.trans (mk_le_of_injective hi))

theorem Run.control (hG : ∀ x : G, x + x = 0) (u : ℕ → G)
    (hu : ∀ n, u n ∈ total d p)
    (he : ∀ x ∈ total d p, value d u x ∈ total d p) :
    ∃ a, ∀ x ∈ total d p, x ∉ prior d p a →
      value d u x ∈ prior d p a ∨ value d u x + x ∈ prior d p a := by
  obtain ⟨j, hj⟩ := captured hu
  obtain ⟨k, hk⟩ := sequence_complete _ (prior_small d p j) u hj
  obtain ⟨a, ha, ht'⟩ := ht (.inr (j, k)) j
  have hm : lookup d p a (t a) = u := by simp [ht', lookup, ha, hk]
  have hs := (h a).test j k ht'
  rw [hm] at hs
  rcases hs with hs | hs
  · exact ⟨a, fun x hx hn ↦ hs x (h.allowed hG hx hn)⟩
  · exact (h.reserved hG hs (he _ (generator_mem _ _ _))).elim

end TopologyByExample.SeedDiagonal
