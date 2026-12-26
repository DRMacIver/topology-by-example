/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Diagram.NewReal
public import TopologyByExample.Forcing.Cichon.Diagram.Poset
public import TopologyByExample.Forcing.Cichon.Preparation.Prepared
public import TopologyByExample.Forcing.Cichon.Thinning.Patterns

/-!
# Cichoń’s maximum by restriction of one Boolean algebra

We choose a single ccc forcing for any upper bound on
the desired continua. For every admissible tuple below that bound,
and every prescribed family of at most continuum many names, there
is a complete subalgebra containing those names that forces the tuple.

The input cardinals and their order are those of Goldstern, Kellner,
Mejía and Shelah, *Cichoń's maximum without large cardinals*, Theorem 3.1.
Here we first state the theorem in the four relational presentations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Cardinal Preparation Thinning

namespace Cichon

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- The full witnesses are retained for later constructions. -/
structure Realization (A : CompleteSubalgebra B) (p : Targets.{u} 4) : Prop where
  /-- There is room to keep every name in a further restriction. -/
  size : #(RealName A) ≤ p.c
  /-- Bounds and escape sequences, in the common algebra. -/
  witnesses : Realises p bound escape (Set.range (mapReal A.incl))
  /-- Exact truth values computed in the smaller algebra. -/
  values : Forces A p
  /-- The restriction still adds a real, even if all the cardinal values stay fixed. -/
  adds : ∃ x : RealName A, NewReal x

/-- Restricting one forcing suffices for every admissible tuple up to `κ`.
The prescribed names are kept as names, without any requirement on their
values at generics. -/
def Universal (B : Type u) [CompleteBooleanAlgebra B] (κ : Cardinal.{u}) : Prop :=
  ∀ p : Targets.{u} 4, p.c ≤ κ → ∀ s : Set (RealName B), #s ≤ p.c →
    ∃ A : CompleteSubalgebra B, s ⊆ Set.range (mapReal A.incl) ∧ Realization A p

/-- Supply any prescribed number of pairwise distinct names in addition
to the universal property. -/
theorem universal_with_reals (κ : Cardinal.{u}) (ι : Type u) :
    ∃ (B : Type u) (_ : CompleteBooleanAlgebra B),
      Nontrivial B ∧ BooleanCCC B ∧ Universal B κ ∧
        ∃ x : ι → RealName B, Pairwise fun i j => realEq (x i) (x j) = ⊥ := by
  let q : Targets.{u} 4 := Targets.constant (jump ℵ₀)
    (jump_regular le_rfl) (jump_gt _) (jump_power le_rfl)
  obtain ⟨h, hlo, ht⟩ := exists_heights_above q (max κ #ι)
  obtain ⟨r⟩ := Construction.roots h ι ((le_max_right _ _).trans ht.le)
  refine ⟨Construction.Algebra h, inferInstance, inferInstance, Construction.ccc h ⊤,
    ?_, r.reals, r.distinct⟩
  intro p hp s hs
  have hp := hp.trans (le_max_left κ #ι)
  let h' : Heights p := { h with above := fun i => hp.trans_lt (hlo i) }
  obtain ⟨a⟩ := Construction.roots h p.c.ord.ToType ((mk_ord_toType _).le.trans (hp.trans ht.le))
  have prep :
      Prepared h' (@bound (Construction.Algebra h) _) (@escape (Construction.Algebra h) _) :=
    ⟨(Construction.prepared h).bounds, (Construction.prepared h).self,
      (Construction.prepared h).longer, (Construction.prepared h).top⟩
  obtain ⟨A, hA, hmem, he, hw, hv⟩ :=
    subalgebra_including h' (Construction.ccc h ⊤) prep a.reals a.distinct s hs
  obtain ⟨i⟩ : Nonempty p.c.ord.ToType :=
    mk_ne_zero_iff.mp (by rw [mk_ord_toType]; exact (aleph0_pos.trans p.c_uncountable).ne')
  obtain ⟨x, hx⟩ := he (Set.mem_range_self i)
  refine ⟨A, hmem, hA, hw, hv, x, NewReal.pull A.incl_injective ?_⟩
  rw [hx]
  exact new_of_root a i

/-- The preparatory iterations can be used before deciding what to realize. -/
theorem universal (κ : Cardinal.{u}) :
    ∃ (B : Type u) (_ : CompleteBooleanAlgebra B),
      Nontrivial B ∧ BooleanCCC B ∧ Universal B κ := by
  obtain ⟨B, _, hB, hc, h, _⟩ := universal_with_reals κ PUnit
  exact ⟨B, inferInstance, hB, hc, h⟩

/-- Simultaneous realization of the nine cardinal parameters by a ccc
complete Boolean algebra. -/
theorem maximum (p : Targets.{u} 4) :
    ∃ (B : Type u) (_ : CompleteBooleanAlgebra B),
      Nontrivial B ∧ BooleanCCC B ∧ Forces B p := by
  obtain ⟨B, _, hB, hccc, hu⟩ := universal p.c
  obtain ⟨A, -, hA⟩ := hu p le_rfl ∅ (by simp)
  exact ⟨A, inferInstance, inferInstance, A.ccc hccc, hA.values⟩

/-- The same assertion for the completion of a ccc forcing poset. -/
theorem forcing (p : Targets.{u} 4) :
    ∃ P : ForcingPoset (Set.univ : Set ZFSet.{u}), HasCCC Set.univ P ∧ Forces P.SmallValues p := by
  obtain ⟨B, _, hB, hccc, hv⟩ := maximum p
  exact ⟨_, hv.poset hccc⟩

end Cichon

end TopologyByExample.Forcing
