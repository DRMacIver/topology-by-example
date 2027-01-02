/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTree.Branches
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# The branch characterization of α₂

An address can depend on the earlier choices. The countably many rows
indexed by these addresses can still be handled all at once. Conversely
assign one old row to each level of the tree, repeating each infinitely
often.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Obstruction

open Games

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}

/-- On arbitrary supports, α₂ is exactly the existence of a convergent
branch in every injectively labelled tree with convergent successor rows. -/
theorem two_iff_tree :
    SelectsOn .two x D ↔
      ∀ t : Edge → X, Injective t → range t ⊆ D →
        (∀ v, Converges x (range fun n ↦ t (v, n))) →
        ∃ a : ℕ → ℕ, Converges x (range fun i ↦ t (past a i, a i)) := by
  constructor
  · intro h t ht hd hr
    obtain ⟨b, hb⟩ := exists_surjective_nat (List ℕ)
    let S (i) := range fun n ↦ t (b i, n)
    have hs : Rows x S := fun i ↦ ⟨countable_range _,
      infinite_range_of_injective fun _ _ he ↦ (Prod.mk.inj (ht he)).2, hr _⟩
    have hsd (i) : S i ⊆ D := by
      rintro _ ⟨n, rfl⟩
      exact hd (mem_range_self (b i, n))
    obtain ⟨A, -, -, -, hl, ha⟩ := h S hs hsd (by simp only [reduceCtorEq, false_implies])
    have hit (v : List ℕ) : ∃ n, t (v, n) ∈ A := by
      obtain ⟨i, rfl⟩ := hb v
      obtain ⟨_, ⟨n, rfl⟩, hm⟩ := (ha i).nonempty
      exact ⟨n, hm⟩
    choose r hr using hit
    obtain ⟨a, ha⟩ := follow r
    refine ⟨a, fun U hu ↦ (hl U hu).subset (sdiff_subset_sdiff_left ?_)⟩
    rintro _ ⟨i, rfl⟩
    exact show t (past a i, a i) ∈ A by rw [ha]; exact hr _
  intro h S hs hd _
  obtain ⟨b⟩ : Nonempty (Edge ≃ ℕ) := nonempty_equiv_of_countable
  let idx (v : List ℕ) := (Nat.unpair v.length).1
  obtain ⟨g, hg, hm⟩ := choose_distinct (fun m ↦ S (idx (b.symm m).1)) (fun _ ↦ (hs _).2.1)
  let t := g ∘ b
  have ht : Injective t := hg.comp b.injective
  have mem (e : Edge) : t e ∈ S (idx e.1) := by
    simpa only [t, comp_apply, Equiv.symm_apply_apply] using hm (b e)
  have hr (v) : Converges x (range fun n ↦ t (v, n)) := by
    intro U hu
    refine ((hs (idx v)).2.2 U hu).subset (sdiff_subset_sdiff_left ?_)
    rintro _ ⟨n, rfl⟩
    exact mem (v, n)
  have htd : range t ⊆ D := by
    rintro _ ⟨e, rfl⟩
    exact hd _ (mem e)
  obtain ⟨a, ha⟩ := h t ht htd hr
  let u (i) := t (past a i, a i)
  have hi : Injective u := injective_path ht a
  refine ⟨range u, ?_, countable_range _, infinite_range_of_injective hi, ha, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact mem_iUnion.mpr ⟨_, mem (past a i, a i)⟩
  intro n
  have hj : Injective (fun j ↦ u (Nat.pair n j)) :=
    fun _ _ he ↦ (Prod.mk.inj (Nat.pairEquiv.injective (hi he))).2
  refine (infinite_range_of_injective hj).mono ?_
  rintro _ ⟨j, rfl⟩
  refine ⟨?_, mem_range_self (Nat.pair n j)⟩
  simpa only [idx, past_length, Nat.unpair_pair] using
    mem (past a (Nat.pair n j), a (Nat.pair n j))

/-- On every subtree, convergence is equivalent to the absence of a branch.
The root itself has no label. -/
def ReadsTrees (x : X) (t : Edge → X) : Prop :=
  ∀ H : List ℕ → Prop, (∀ n v, H (n :: v) → H v) →
    (Converges x (t '' active H) ↔ ¬ ∃ a : ℕ → ℕ, ∀ i, H (past a i))

variable {t : Edge → X}

/-- The union of any bounded number of levels converges. -/
theorem ReadsTrees.levels (h : ReadsTrees x t) (N : ℕ) :
    Converges x (t '' {e | e.1.length ≤ N}) := by
  have he : {e : Edge | e.1.length ≤ N} = active (fun v ↦ v.length ≤ N + 1) := by
    ext e
    exact Nat.succ_le_succ_iff.symm
  rw [he]
  apply (h _ (fun _ _ hs ↦ Nat.le_of_succ_le hs)).mpr
  rintro ⟨a, ha⟩
  have he := ha (N + 2)
  simp only [past_length, Nat.not_succ_le_self] at he

/-- No branch has a convergent set of labels. -/
theorem ReadsTrees.diverges (h : ReadsTrees x t) (a : ℕ → ℕ) :
    ¬ Converges x (range fun i ↦ t (past a i, a i)) := by
  let H (v) := v ∈ range (past a)
  have hh : ∀ n v, H (n :: v) → H v := by
    rintro n v ⟨i, hi⟩
    cases i with
    | zero => exact (List.cons_ne_nil _ _ hi.symm).elim
    | succ i => exact ⟨i, (List.cons.inj hi).2⟩
  intro hl
  apply (h H hh).mp _ ⟨a, fun i ↦ mem_range_self i⟩
  intro U hu
  refine (hl U hu).subset (sdiff_subset_sdiff_left ?_)
  rintro _ ⟨⟨v, n⟩, ⟨i, he⟩, rfl⟩
  cases i with
  | zero => exact (List.cons_ne_nil _ _ he.symm).elim
  | succ i =>
    obtain ⟨hn, hv⟩ : a i = n ∧ past a i = v := List.cons.inj he
    exact ⟨i, congr_arg t (Prod.ext hv hn)⟩

/-- A tree reading well-foundedness precludes α₂ without any definability
or separation assumption. -/
theorem ReadsTrees.not_two (h : ReadsTrees x t) (ht : Injective t) (hd : range t ⊆ D) :
    ¬ SelectsOn .two x D := by
  intro h₂
  obtain ⟨a, ha⟩ := two_iff_tree.mp h₂ t ht hd fun v U hu ↦
    (h.levels v.length U hu).subset (sdiff_subset_sdiff_left fun _ ⟨n, he⟩ ↦
      ⟨(v, n), show v.length ≤ v.length from le_rfl, he⟩)
  exact h.diverges a ha

end TopologyByExample.Alpha.Obstruction
