/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BooleanCichon.Poset
public import TopologyByExample.Wip.BooleanPreparation.Prepared
public import TopologyByExample.Wip.BooleanThinning.Patterns

/-!
# Cichoń’s maximum by restriction of one Boolean algebra

Under GCH we choose a single ccc forcing for any upper bound on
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

/-- Restricting one forcing suffices for every admissible tuple up to `κ`.
The prescribed names are kept as names, without any requirement on their
values at generics. -/
def Universal (B : Type u) [CompleteBooleanAlgebra B] (κ : Cardinal.{u}) : Prop :=
  ∀ p : Targets.{u} 4, p.c ≤ κ → ∀ s : Set (RealName B), #s ≤ p.c →
    ∃ A : CompleteSubalgebra B, s ⊆ Set.range (mapReal A.incl) ∧ Realization A p

/-- The preparatory iterations can be used before deciding what to realize. -/
theorem universal (gch : GCH.{u}) (κ : Cardinal.{u}) :
    ∃ (B : Type u) (_ : CompleteBooleanAlgebra B),
      Nontrivial B ∧ BooleanCCC B ∧ Universal B κ := by
  let q := Pattern.targets (n := 4) (fun _ => false) gch
  obtain ⟨h, -, hlo, ht⟩ := exists_heights_above q gch κ
  refine ⟨Construction.Algebra h, inferInstance, inferInstance, Construction.ccc h ⊤,
    fun p hp s hs => ?_⟩
  let h' : Heights p := { h with above := fun i => hp.trans_lt (hlo i) }
  obtain ⟨a⟩ := Construction.roots h p.c.ord.ToType ((mk_ord_toType _).le.trans (hp.trans ht.le))
  have prep :
      Prepared h' (@bound (Construction.Algebra h) _) (@escape (Construction.Algebra h) _) :=
    ⟨(Construction.prepared h).bounds, (Construction.prepared h).self,
      (Construction.prepared h).longer, (Construction.prepared h).top⟩
  obtain ⟨A, hA, hmem, -, hw, hv⟩ :=
    subalgebra_including h' (Construction.ccc h ⊤) prep a.reals a.distinct s hs
  exact ⟨A, hmem, hA, hw, hv⟩

/-- Simultaneous realization of the nine cardinal parameters by a ccc
complete Boolean algebra under GCH. -/
theorem maximum (gch : GCH.{u}) (p : Targets.{u} 4) :
    ∃ (B : Type u) (_ : CompleteBooleanAlgebra B),
      Nontrivial B ∧ BooleanCCC B ∧ Forces B p := by
  obtain ⟨B, _, hB, hccc, hu⟩ := universal gch p.c
  obtain ⟨A, -, hA⟩ := hu p le_rfl ∅ (by simp)
  exact ⟨A, inferInstance, inferInstance, A.ccc hccc, hA.values⟩

/-- The same assertion for the completion of a ccc forcing poset. -/
theorem forcing (gch : GCH.{u}) (p : Targets.{u} 4) :
    ∃ P : ForcingPoset (Set.univ : Set ZFSet.{u}), HasCCC Set.univ P ∧ Forces P.SmallValues p := by
  obtain ⟨B, _, hB, hccc, hv⟩ := maximum gch p
  exact ⟨_, hv.poset hccc⟩

/-- All 512 choices of the gaps, including the first gap above ℵ₁,
occur as different complete subalgebras of a single ccc forcing. -/
theorem all_patterns (gch : GCH.{u}) :
    ∃ (B : Type u) (_ : CompleteBooleanAlgebra B),
      Nontrivial B ∧ BooleanCCC B ∧ ∃ F : Pattern 4 ↪ CompleteSubalgebra B,
        ∀ e, Realization (F e) (Pattern.targets e gch) := by
  obtain ⟨e, -, he⟩ := Finset.univ.exists_max_image
    (fun e : Pattern 4 => (Pattern.targets e gch).c) Finset.univ_nonempty
  obtain ⟨B, _, hB, hccc, hu⟩ := universal gch (Pattern.targets e gch).c
  have hh (d : Pattern 4) : ∃ A : CompleteSubalgebra B, Realization A (Pattern.targets d gch) := by
    obtain ⟨A, -, hv⟩ := hu _ (he d (Finset.mem_univ _)) ∅
      (by simp)
    exact ⟨A, hv⟩
  choose F hF using hh
  have hi : Function.Injective F := by
    intro i j hij
    have h := hF i
    rw [hij] at h
    exact (Pattern.embedding gch).injective (h.values.unique (hF j).values)
  exact ⟨B, inferInstance, hB, hccc, ⟨F, hi⟩, hF⟩

end Cichon

end TopologyByExample.Forcing
