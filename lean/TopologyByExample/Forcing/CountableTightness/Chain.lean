/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.CountableTightness.Keep

/-!
# Lower bounds of sequences of conditions

Let `Q n` be a decreasing sequence of conditions in a submodel and `T n` a decreasing sequence of
sets of points, such that all points added after stage `n` are in `T n`. Suppose that each promise
of a condition is kept by some set `T n`, and that at each index of the submodel some `T n` is
separated from one of the closed sets. Then the set of all points of the sequence is small at the
indices in the submodel, and it is the first component of a lower bound of the sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit
open FarRelationRows (fst snd sup ht pro fst_pair snd_pair fst_mem snd_mem sup_mem ht_mem pro_mem
  definable_fst definable_snd definable_sup definable_ht definable_pro)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A : ZFSet.{u}}
variable {K K₁ K₂ T T' ζ a' b e f h i j p q r s t u x y z γ θ Φ : ZFSet.{u}}

/-- Uncountably many boxes in `f` contain the points in `q` but not in `u` and the points in `T`. -/
def Kept (V : Set ZFSet.{u}) [TransitiveModel V] (X U f q u T : ZFSet.{u}) : Prop :=
  Often V X (fun e ↦ Within V X U (sup q) (sup u) e ∧ Within V X U T ∅ e) f

/-- The set can be made smaller. -/
theorem Kept.anti (h : Kept V X U f q u T) (hT : T' ⊆ T) : Kept V X U f q u T' :=
  Often.mono h fun _ _ hf ⟨h1, h2⟩ ↦ ⟨hf, h1, fun i hi x hx hix ↦ h2 i hi x hx (hT hix)⟩

/-- The set can be made smaller. -/
theorem ApartAt.anti (h : ApartAt V U A i T) (hT : T' ⊆ T) : ApartAt V U A i T' :=
  let ⟨z, hz, h⟩ := h
  ⟨z, hz, fun x hx hA ↦ let ⟨γ, hγ, h1, h2⟩ := h x hx hA; ⟨γ, hγ, h1, fun y hy hyT ↦
    h2 y hy (hT hyT)⟩⟩

/-- Sets of pairs can be compared by their pairs. -/
theorem subset_of_pairs (hX : X ∈ V) (hT : T' ∈ powersetIn V (cells V X))
    (h : ∀ i ∈ X, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ T' → ZFSet.pair i x ∈ T) : T' ⊆ T :=
  fun e he ↦ by
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (((mem_powersetIn (cells_mem hX)).mp hT).2 he)
    exact h i hi x hx he

/-! ### Lower bounds of a sequence -/

/-- A decreasing sequence of conditions `Q n` and sets `T n`, together with a set `a'` of points
which contains exactly the points of the conditions at the indices in `K`. -/
structure Chain (V : Set ZFSet.{u}) [TransitiveModel V] (X U A K a' : ZFSet.{u})
    (Q T : ℕ → ZFSet.{u}) : Prop where
  cond : ∀ n, Q n ∈ conds V X U A
  model : ∀ n, Q n ∈ K
  le : ∀ n, CondLe V X U A (Q (n + 1)) (Q n)
  new : ∀ n, ∀ e ∈ sup (Q (n + 1)), e ∉ sup (Q n) → e ∈ T n
  anti : ∀ n, T (n + 1) ⊆ T n
  kept : ∀ n, ∀ f ∈ pro (Q n), ∃ m ≥ n, Kept V X U f (Q m) (Q n) (T m)
  apart : ∀ i ∈ X, i ∈ K → ∃ m, ApartAt V U A i (T m)
  sub : ∀ n, sup (Q n) ⊆ a'
  cov : ∀ i ∈ K, ∀ x, ZFSet.pair i x ∈ a' → ∃ n, ZFSet.pair i x ∈ sup (Q n)

namespace Chain

variable {Q T : ℕ → ZFSet.{u}} (C : Chain V X U A K a' Q T)

include C

/-- The sequence is decreasing. -/
theorem le_of {m n : ℕ} (hmn : m ≤ n) : CondLe V X U A (Q n) (Q m) := by
  induction n, hmn using Nat.le_induction with
  | base => exact .refl
  | succ n _ ih => exact (C.le n).trans ih

/-- The sets are decreasing. -/
theorem anti_of {m n : ℕ} (hmn : m ≤ n) : T n ⊆ T m := by
  induction n, hmn using Nat.le_induction with
  | base => exact fun _ h ↦ h
  | succ n _ ih => exact fun _ h ↦ ih (C.anti n h)

/-- New points belong to all earlier sets. -/
theorem new_of {m n : ℕ} (hmn : m ≤ n) : ∀ e ∈ sup (Q n), e ∉ sup (Q m) → e ∈ T m := by
  induction n, hmn using Nat.le_induction with
  | base => exact fun _ h h' ↦ (h' h).elim
  | succ n hmn ih =>
    intro e he hm
    by_cases hn : e ∈ sup (Q n)
    exacts [ih e hn hm, C.anti_of hmn (C.new n e he hn)]

/-- Points outside a condition belong to its set. -/
theorem new_all (n : ℕ) (hi : i ∈ K) (h1 : ZFSet.pair i x ∈ a')
    (h2 : ZFSet.pair i x ∉ sup (Q n)) : ZFSet.pair i x ∈ T n := by
  obtain ⟨m, hm⟩ := C.cov i hi x h1
  exact C.new_of (le_max_left n m) _ ((C.le_of (le_max_right n m)).1 hm) h2

/-- The promises are kept by the set of all points. -/
theorem promise (S : Spaces V X U A) (hK : Model V θ K) (n : ℕ) (hf : f ∈ pro (Q n)) :
    restr V X U f a' (sup (Q n)) ⊆ f ∧ Often V X (fun _ ↦ True)
      (restr V X U f a' (sup (Q n))) := by
  refine ⟨restr_subset, ?_⟩
  obtain ⟨-, hs, hc⟩ := (mem_ctbl S.proms_mem).mp (mem_conds (C.cond n)).2.2.1
  have hfK := hK.countable_subset (Spaces.pars_mem_model hK (C.cond n) (C.model n)).2.2.2.2 hc hf
  obtain ⟨w, hw, hwK, hfw⟩ := promise_indices S.index_mem hK (hs hf) hfK
  obtain ⟨m, hnm, hk⟩ := C.kept n f hf
  intro γ hγ
  obtain ⟨z, hz, b, hb, hzb, ⟨h1, h2⟩, hγz⟩ := hk γ hγ
  refine ⟨z, hz, b, hb, pair_mem_restr.mpr ⟨hzb, fun i hi x hx hix hn β hβ hib ↦ ?_⟩, trivial, hγz⟩
  have hiK := hwK (ZFSet.pair_mem_prod.mp ((hfw z hz b hb hzb).1.1 hib)).1
  by_cases h3 : ZFSet.pair i x ∈ sup (Q m)
  · exact h1 i hi x hx h3 hn β hβ hib
  · exact h2 i hi x hx (C.new_all m hiK hix h3) (ZFSet.notMem_empty _) β hβ hib

/-- The set of all points is small at the indices in the submodel. -/
theorem small (S : Spaces V X U A) (hi : i ∈ X) (hiK : i ∈ K) : ApartAt V U A i a' := by
  obtain ⟨m, z, hz, h⟩ := C.apart i hi hiK
  obtain ⟨z', hz', h'⟩ := (mem_conds (C.cond m)).2.2.2 i hi
  obtain ⟨w, hw, h1, h2⟩ := exists_aleph1In_upper hz hz'
  refine ⟨w, hw, fun x hx hA ↦ ?_⟩
  obtain ⟨γ, hγ, hγx, h3⟩ := h x hx (S.closed_le hi hw h1 hz hx hA)
  obtain ⟨β, hβ, hβx, h4⟩ := h' x hx (S.closed_le hi hw h2 hz' hx hA)
  obtain ⟨η, hη, hηx, h5⟩ := S.inter i hi x hx γ hγ β hβ hγx hβx
  refine ⟨η, hη, hηx, fun y hy hiy hηy ↦ ?_⟩
  by_cases h6 : ZFSet.pair i y ∈ sup (Q m)
  · exact h4 y hy h6 (h5 y hy hηy).2
  · exact h3 y hy (C.new_all m hiK hiy h6) (h5 y hy hηy).1

/-- The lower bound. -/
theorem lower (hX : X ∈ V) (hK : Model V θ K) (n : ℕ) (hht : ht (Q n) ⊆ t)
    (hΦ : ∀ f ∈ pro (Q n), restr V X U f a' (sup (Q n)) ∈ Φ) :
    CondLe V X U A (SpacePromise.cond X U A a' t Φ) (Q n) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [sup_mk, ht_mk, pro_mk]
  · exact C.sub n
  · exact hht
  · intro i hi x hx hix hn γ hγ hiγ
    obtain ⟨-, -, hc⟩ := (mem_ctbl (cells_mem hX)).mp (mem_conds (C.cond n)).2.1
    have hiK := (hK.unpair (hK.countable_subset
      (Spaces.pars_mem_model hK (C.cond n) (C.model n)).2.2.2.1 hc hiγ)).1
    obtain ⟨m, hm⟩ := C.cov i hiK x hix
    exact (C.le_of (le_max_left n m)).2.2.1 i hi x hx ((C.le_of (le_max_right n m)).1 hm) hn γ hγ
      hiγ
  · exact hΦ

end Chain

end TopologyByExample.Forcing.SpacePromise
