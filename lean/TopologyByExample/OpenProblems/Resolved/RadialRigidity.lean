/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialCountable
import TopologyByExample.OpenProblems.Resolved.RadialSelection
import TopologyByExample.OpenProblems.Resolved.RadialMixed
import TopologyByExample.OpenProblems.Resolved.RadialSparse

/-!
# Finite displacement of all homeomorphisms

Assume that a homeomorphism has infinitely many displacements. Choose
a sequence on which the mixed sums escape, then use the block assigned
to its image sequence. Select many one-coordinate changes of each image
point so that their preimages have mutually disjoint differences from
the corresponding inputs. The resulting sparse closed set has an image
violating the restriction at every term of the assigned sequence.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.Radial.Layout

variable {I : Type} {X : Set (V I)} (L : Layout I)

private theorem images (e : @Homeomorph X X (L.topology X) (L.topology X))
    (F : Set X) (h : Ordinary F ∧ L.smallTraces F) : L.smallTraces (e '' F) := by
  let _ := L.topology X
  have hf : IsClosed F := L.closed_iff.mpr (.inr h)
  rcases L.closed_iff.mp (e.isClosedMap _ hf) with he | he
  · apply L.small_mono h.2
    intro x _
    obtain ⟨y, hy, hy'⟩ : e x ∈ e '' F := by rw [he]; exact mem_univ _
    exact e.injective hy' ▸ hy
  exact he.2

public theorem finite_displacements (full : ∀ x : V I, x ≠ 0 → x ∈ X)
    (e : @Homeomorph X X (L.topology X) (L.topology X)) :
    (range fun x ↦ (e x).val + x.val).Finite := by
  classical
  let _ := L.topology X
  by_contra hi
  obtain ⟨z, s, he, mix⟩ := mixed e e.injective hi
  obtain ⟨D, hd, hs⟩ := supported ((countable_range z).union (countable_range (e ∘ z)))
  have hz (n) : z n ∈ slab X D := hs (.inl (mem_range_self n))
  have hy (n) : e (z n) ∈ slab X D := hs (.inr (mem_range_self n))
  choose w hw using fun n ↦ change_exists full (e (z n))
  let E (n : ℕ) (i : I) := {j | (e.symm (w n i)).val j ≠ (z n).val j}
  have hr (n : ℕ) (i : I) : (E n i).Finite := by
    refine (((e.symm (w n i)).val.support.finite_toSet).union
      (z n).val.support.finite_toSet).subset fun j hj ↦ ?_
    by_contra h
    rw [mem_union, not_or] at h
    exact hj ((not_ne_iff.mp (mt Finsupp.mem_support_iff.mpr h.1)).trans
      (not_ne_iff.mp (mt Finsupp.mem_support_iff.mpr h.2)).symm)
  have hc (n : ℕ) (j : I) : {i | j ∈ E n i}.Finite := by
    simpa only [E, mem_ofPred_eq, Homeomorph.symm_apply_apply] using
      L.finite_changes e.symm (e (z n)) (w n) (hw n) j
  have ha : #↥(D ∪ L.prior s) < #(L.block s) :=
    (mk_union_le _ _).trans_lt (add_lt_of_lt (L.uncountable s).le
      ((le_aleph0_iff_set_countable.mpr hd).trans_lt (L.uncountable s)) (L.small s))
  obtain ⟨a, am, ai, ad, avoid, disj⟩ := select (L.uncountable s) ha E hr hc
  let u (p : ℕ × L.block s) := e.symm (w p.1 (a p))
  have sp := L.sparse hd s z hz mix u
    (fun p j hj ↦ not_ne_iff.mp fun h ↦ disjoint_left.mp (avoid p) h hj)
    (fun p q hpq j hj ↦ not_ne_iff.mp fun h ↦ disjoint_left.mp (disj p q hpq) hj h)
  obtain ⟨n, hn⟩ := (L.images e _ sp s 0).exists
  let A := L.radial s (s n + 0) (e '' (slab X D ∪ range u))
  have hit (b : L.block s) : a (n, b) ∈ A := by
    have hne : a (n, b) ∉ D := fun h ↦ ad (n, b) (.inl h)
    have hnot : a (n, b) ∉ (e (z n)).val.support := by
      exact fun h ↦ Finsupp.mem_support_iff.mp h (hy n _ hne)
    refine ⟨am _, e (u (n, b)), ⟨u (n, b), .inr (mem_range_self _), rfl⟩, ?_⟩
    change (e (e.symm (w n (a (n, b))))).val = _
    rw [Homeomorph.apply_symm_apply, hw n _ hnot, he n, add_zero]
  let f (b : L.block s) : A := ⟨a (n, b), hit b⟩
  have hf : Function.Injective f := fun _ _ h ↦
    (Prod.mk.inj (ai (congrArg Subtype.val h))).2
  exact (not_lt_of_ge (mk_le_of_injective hf)) hn

end TopologyByExample.OpenProblems.Resolved.Radial.Layout
