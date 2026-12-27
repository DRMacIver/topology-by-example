/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.FieldTerms
public import TopologyByExample.Theorems.TsabanSelection.Mycielski
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Topology.Algebra.Module.PerfectSpace

/-!
# Removing unnecessary generators over a Cantor set

Choose a Cantor set avoiding the frontiers of all equations between continuous field terms.
If one expression for a real number uses a generator that another omits, replace that
generator by a nearby rational while preserving the equality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.RealFieldTerms

/-- Every equation valid on pairwise distinct generators holds on a neighborhood
of the tuple in the ambient finite real power. -/
@[expose] def Stable (C : Set ℝ) : Prop :=
  ∀ n : ℕ, ∀ x : Fin n → ℝ, Injective x → range x ⊆ C →
    ∀ u v : Term (Fin n), u.eval x = v.eval x → x ∈ interior {y | u.eval y = v.eval y}

/-- A Cantor set avoiding all the relevant frontiers. -/
theorem exists_stable_embedding :
    ∃ e : (ℕ → Bool) → ℝ, IsEmbedding e ∧ Stable (range e) := by
  let I := Σ n : ℕ, Term (Fin n) × Term (Fin n)
  let R (i : I) := {x | i.2.1.eval x = i.2.2.eval x}
  have hc (i) : IsClosed (R i) := isClosed_eq i.2.1.continuous_eval i.2.2.continuous_eval
  have hn (i) : IsNowhereDense (frontier (R i)) := by
    rw [IsNowhereDense, isClosed_frontier.closure_eq, interior_frontier (hc i)]
  obtain ⟨e, he, h⟩ := BiconnectedGroups.Mycielski.exists_embedding
    (A := fun i : I ↦ Fin i.1) (fun i ↦ frontier (R i)) (fun _ ↦ isClosed_frontier) hn
  refine ⟨e, he, fun n x hi hs u v hx ↦ ?_⟩
  choose t ht using fun i ↦ hs (mem_range_self i)
  have heq : e ∘ t = x := funext ht
  have hti : Injective t := Injective.of_comp (f := e) (g := t) (by rwa [heq])
  have hn' := h ⟨n, u, v⟩ t hti
  rw [heq] at hn'
  exact by_contradiction fun h' ↦ hn' ⟨subset_closure hx, h'⟩

variable {C : Set ℝ}

private theorem Stable.replace (h : Stable C) {n : ℕ} {x : Fin n → ℝ}
    (hi : Injective x) (hs : range x ⊆ C) (u v : Term (Fin n)) (he : u.eval x = v.eval x)
    (i : Fin n) :
    ∃ q : ℚ, u.eval (update x i q) = v.eval (update x i q) := by
  let W := interior {y | u.eval y = v.eval y}
  have hc : Continuous fun z : ℝ ↦ update x i z :=
    (continuous_const (y := x)).update i continuous_id
  have hn : ((fun z : ℝ ↦ update x i z) ⁻¹' W).Nonempty :=
    ⟨x i, by simpa only [mem_preimage, update_eq_self] using h n x hi hs u v he⟩
  obtain ⟨q, hq⟩ := Rat.denseRange_cast.exists_mem_open (isOpen_interior.preimage hc) hn
  exact ⟨q, interior_subset hq⟩

/-- If a number has two finite sets of generators from a stable set, a generator
appearing only in the first can be removed from that set. -/
theorem Stable.mem_closure_erase (h : Stable C) {S T : Finset ℝ} {z p : ℝ}
    (hs : (S : Set ℝ) ⊆ C) (ht : (T : Set ℝ) ⊆ C) (hz : z ∈ Subfield.closure (S : Set ℝ))
    (hz' : z ∈ Subfield.closure (T : Set ℝ)) (hp : p ∈ S) (hp' : p ∉ T) :
    z ∈ Subfield.closure (S.erase p : Set ℝ) := by
  classical
  let D := S ∪ T
  let e := Fintype.equivFin D
  let x := (Subtype.val : D → ℝ) ∘ e.symm
  let j (s : S) := e ⟨s.val, Finset.mem_union_left T s.property⟩
  let k (t : T) := e ⟨t.val, Finset.mem_union_right S t.property⟩
  let i := e ⟨p, Finset.mem_union_left T hp⟩
  have hj : x ∘ j = Subtype.val := funext fun s ↦ by simp [x, j]
  have hk : x ∘ k = Subtype.val := funext fun t ↦ by simp [x, k]
  have hi : x i = p := by simp [x, i]
  have hix : Injective x := Subtype.val_injective.comp e.symm.injective
  have hx : range x ⊆ C := by
    rintro _ ⟨m, rfl⟩
    exact (Finset.mem_union.mp (e.symm m).property).elim (fun h' ↦ hs h') (fun h' ↦ ht h')
  obtain ⟨u, hu⟩ := Term.exists_eval_subtype hz
  obtain ⟨v, hv⟩ := Term.exists_eval_subtype hz'
  have he : (u.rename j).eval x = (v.rename k).eval x := by
    rw [Term.eval_rename, Term.eval_rename, hj, hk]
    exact hu.trans hv.symm
  obtain ⟨q, hq⟩ := h.replace hix hx _ _ he i
  rw [Term.eval_rename, Term.eval_rename] at hq
  have hkeep : update x i (q : ℝ) ∘ k = Subtype.val := by
    funext t
    have hne : k t ≠ i := by
      intro heq
      have ht' : t.val = p := (congrFun hk t).symm.trans ((congrArg x heq).trans hi)
      exact hp' (ht' ▸ t.property)
    exact (update_of_ne hne _ _).trans (congrFun hk t)
  rw [hkeep] at hq
  rw [← hq.trans hv]
  apply Term.eval_mem
  intro s
  by_cases heq : j s = i
  · simp only [comp_apply, heq, update_self]
    exact SubfieldClass.ratCast_mem _ _
  · rw [comp_apply, update_of_ne heq, show x (j s) = s.val from congrFun hj s]
    apply Subfield.subset_closure
    exact Finset.mem_erase.mpr ⟨fun h' ↦ heq
      (hix ((congrFun hj s).trans (h'.trans hi.symm))), s.property⟩

end TopologyByExample.RealFieldTerms
