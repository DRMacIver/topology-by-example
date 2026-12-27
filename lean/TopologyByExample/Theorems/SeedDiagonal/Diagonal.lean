/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeedDiagonal.Control
public import TopologyByExample.Theorems.SeedDiagonal.Displacement

/-!
# The small-set alternative from a countable dense seed

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SeedDiagonal

open Cardinal BernsteinRecursion BooleanLipham

variable {G : Type} [AddCommGroup G]

variable {d : ℕ → G} {p : Index → Entry G} {a : Index}
  {A : Index → Set G} {R : Index → AddSubgroup G → Set G} {t : Index → Job}

variable [TopologicalSpace G] [T2Space G]

/-- The initial sequence as a map to the constructed subgroup. -/
def seed (d : ℕ → G) (p : Index → Entry G) (n : ℕ) : total d p :=
  ⟨_, seed_mem d p n⟩

theorem decode (hd : DenseRange (seed d p)) {e : total d p → total d p} (hc : Continuous e)
    (x : total d p) : value d (fun n ↦ (e (seed d p n)).val) x.val = (e x).val :=
  read_value IsInducing.subtypeVal hd (continuous_subtypeVal.comp hc) x

theorem Run.small_shift (h : Run d A R t p) (ht : Repeats t)
    (hG : ∀ x : G, x + x = 0) (hd : DenseRange (seed d p))
    {e : total d p → total d p} (hc : Continuous e) : SmallShift e := by
  let u := fun n ↦ (e (seed d p n)).val
  have hr : ∀ x : total d p, value d u x.val = (e x).val := decode hd hc
  have hm : ∀ x ∈ total d p, value d u x ∈ total d p := by
    intro x hx
    exact (hr ⟨x, hx⟩).symm ▸ (e ⟨x, hx⟩).property
  obtain ⟨a, ha⟩ := h.control ht hG u (fun n ↦ (e (seed d p n)).property) hm
  let D := {x : total d p | x.val ∈ prior d p a}
  have hs : #D < 𝔠 := by
    let i : D → prior d p a := fun x ↦ ⟨x.val.val, x.property⟩
    have hi : Injective i := fun _ _ he ↦
      Subtype.ext (Subtype.ext (congrArg (fun z : prior d p a ↦ z.val) he))
    exact (mk_le_of_injective hi).trans_lt (prior_small _ _ _)
  refine ⟨D ∪ e '' D, (mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_le_continuum hs (mk_image_le.trans_lt hs)), fun x ↦ ?_⟩
  by_cases hx : x ∈ D
  · exact .inl (.inr (mem_image_of_mem _ hx))
  have hv := ha x.val x.property hx
  rw [hr] at hv
  rcases hv with hv | hv
  · exact .inl (.inl hv)
  · refine .inr (.inl ?_)
    change (e x).val - x.val ∈ prior d p a
    rwa [sub_eq_add_neg, neg_eq_of_add_eq_zero_right (hG x.val)]

end TopologyByExample.SeedDiagonal
