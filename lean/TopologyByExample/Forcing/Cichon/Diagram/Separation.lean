/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Diagram.Continuum
public import TopologyByExample.Forcing.Cichon.Diagram.NameClosure
public import TopologyByExample.Forcing.Cichon.Thinning.Thin

/-!
# Forcing all nine values in a complete subalgebra

The two endpoints of each pair require opposite estimates. A small cofinal
family giving common bounds for small sets provides one inequality for each
endpoint. Escape sequences of the two lengths give the other two inequalities.
The Boolean values below concern all names in the smaller forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Cardinal Preparation Thinning

namespace Cichon

variable {B : Type u} [CompleteBooleanAlgebra B]

open BooleanRelation

/-- Exact values in the four relational presentations, followed by the continuum. -/
structure Forces (B : Type u) [CompleteBooleanAlgebra B] (p : Targets.{u} 4) : Prop where
  /-- Localization, null-code avoidance, domination and eventual difference, on the left. -/
  left : ∀ i, Minimum (dual (@rel B _ i)) (p.b i)
  /-- The opposite endpoints, in reverse cardinal order. -/
  right : ∀ i, Minimum (@rel B _ i) (p.d i)
  /-- The continuum includes Cantor and Baire reals, here represented in Baire space. -/
  reals : Minimum (@realEq B _) p.c

variable {p : Targets.{u} 4}

/-- The nine cardinals are determined by a single nontrivial algebra. -/
theorem Forces.unique [Nontrivial B] {q : Targets.{u} 4}
    (h : Forces B p) (k : Forces B q) : p = q := by
  have h₁ := funext fun i => (h.left i).unique (k.left i)
  have h₂ := funext fun i => (h.right i).unique (k.right i)
  have h₃ := h.reals.unique k.reals
  cases p
  cases q
  congr

private theorem bounded_family (A : CompleteSubalgebra B) (i : Fin 4)
    (h : Witnesses (bound i) (escape i) (p.b i) (p.d i) (Set.range (mapReal A.incl))) :
    Minimum (@rel A _ i) (p.d i) := by
  refine minimum_of_range (rel i) (mapReal A.incl) (mapReal A.incl)
    (mapReal_injective A.incl_injective) ?_ ?_ ?_ ?_
  · intro x y hxy
    apply A.incl_injective
    rw [Preparation.map_rel, hxy, map_top]
  · intro x y hxy
    apply A.incl_injective
    rw [Preparation.map_rel, hxy, map_bot]
  · obtain ⟨D, hD, hsize, hb⟩ := h.bounds
    refine ⟨D, hD, hsize, fun x hx => ?_⟩
    have hs : #({x} : Set (RealName B)) < p.b i := by
      rw [mk_singleton]
      exact one_lt_aleph0.trans (p.uncountable i)
    obtain ⟨y, hy, hxy⟩ := hb {x} (Set.singleton_subset_iff.mpr hx) hs
    exact ⟨y, hy, hxy x (Set.mem_singleton _)⟩
  · exact fun _ hs hsize => h.right.common (p.d_regular i) hs hsize

private theorem escaping_family (A : CompleteSubalgebra B) (i : Fin 4)
    (h : Witnesses (bound i) (escape i) (p.b i) (p.d i) (Set.range (mapReal A.incl))) :
    Minimum (dual (@rel A _ i)) (p.b i) := by
  refine minimum_of_range (dual (rel i)) (mapReal A.incl) (mapReal A.incl)
    (mapReal_injective A.incl_injective) ?_ ?_ ?_ ?_
  · intro x y hxy
    apply A.incl_injective
    rw [dual, map_compl', Preparation.map_rel, map_top]
    exact hxy
  · intro x y hxy
    apply A.incl_injective
    rw [dual, map_compl', Preparation.map_rel, map_bot]
    exact hxy
  · obtain ⟨f, hf, he⟩ := h.left
    refine ⟨Set.range f, Set.range_subset_iff.mpr hf,
      mk_range_le.trans (mk_ord_toType _).le, fun y hy => ?_⟩
    obtain ⟨j, hj⟩ := he y hy
    exact ⟨f j, Set.mem_range_self _, by rw [dual, show rel i (f j) y = ⊥ from hj j le_rfl,
      compl_bot]⟩
  · intro s hs hsize
    obtain ⟨D, hD, _, hb⟩ := h.bounds
    obtain ⟨y, hy, hxy⟩ := hb s hs hsize
    exact ⟨y, hD hy, fun x hx => by rw [dual, show rel i x y = ⊤ from hxy x hx, compl_top]⟩

/-- A simultaneous restriction of an ambient prepared forcing. The full
cofinal and escape witnesses remain available for subsequent constructions. -/
theorem subalgebra_including (h : Heights p) (hc : BooleanCCC B)
    (prep : Prepared h (@bound B _) (@escape B _))
    (f : p.c.ord.ToType → RealName B) (hd : Pairwise fun i j => realEq (f i) (f j) = ⊥)
    (s : Set (RealName B)) (hsize : #s ≤ p.c) :
    ∃ A : CompleteSubalgebra B, #(RealName A) ≤ p.c ∧ s ⊆ Set.range (mapReal A.incl) ∧
      Set.range f ⊆ Set.range (mapReal A.incl) ∧
      Realises p bound escape (Set.range (mapReal A.incl)) ∧ Forces A p := by
  obtain ⟨ops, hops, halg⟩ := exists_nameOps hc
  let seed := {code (⊥ : B)} ∪ (s ∪ Set.range f)
  have hs : #seed ≤ p.c := Size.union p.c_uncountable.le
    (by rw [mk_singleton]; exact one_lt_aleph0.le.trans p.c_uncountable.le)
    (Size.union p.c_uncountable.le hsize (mk_range_le.trans (mk_ord_toType _).le))
  obtain ⟨Y, hY, hsize, hcl, hrel⟩ :=
    thin h bound escape ops seed (hops.trans p.c_uncountable.le) hs prep
  obtain ⟨A, rfl⟩ := halg Y (hY (Or.inl (Set.mem_singleton _))) hcl
  have hf : Set.range f ⊆ Set.range (mapReal A.incl) := fun _ hy => hY (Or.inr (Or.inr hy))
  refine ⟨A, ?_, fun _ hy => hY (Or.inr (Or.inl hy)), hf, hrel,
    fun i => escaping_family A i (hrel i), fun i => bounded_family A i (hrel i), ?_⟩
  · rwa [mk_congr (Equiv.ofInjective _ (mapReal_injective A.incl_injective))]
  · exact continuum_subalgebra p.c_uncountable A hc hsize f
      (fun i => hf (Set.mem_range_self i)) hd

/-- A simultaneous restriction of an ambient prepared forcing. The full
cofinal and escape witnesses remain available for subsequent constructions. -/
theorem subalgebra_of_prepared (h : Heights p) (hc : BooleanCCC B)
    (prep : Prepared h (@bound B _) (@escape B _))
    (f : p.c.ord.ToType → RealName B) (hd : Pairwise fun i j => realEq (f i) (f j) = ⊥) :
    ∃ A : CompleteSubalgebra B, #(RealName A) ≤ p.c ∧
      Set.range f ⊆ Set.range (mapReal A.incl) ∧
      Realises p bound escape (Set.range (mapReal A.incl)) ∧ Forces A p := by
  obtain ⟨A, hs, -, hf, hp⟩ :=
    subalgebra_including h hc prep f hd ∅ (by simp)
  exact ⟨A, hs, hf, hp⟩

end Cichon

end TopologyByExample.Forcing
