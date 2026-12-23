/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Subalgebra
public import TopologyByExample.Wip.BooleanThinning.Spec
public import TopologyByExample.Wip.BooleanPreparation.Projection
public import Mathlib.Data.Nat.Pairing

/-!
# Recovering a complete subalgebra from names

Each Boolean value can be read off an integer-valued name. We can therefore
run the thinning argument on real names alone. Countably many operations
ensure that the remaining names are precisely those coming from a complete
subalgebra. This equality matters for bounds quantified over all names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Cardinal Preparation Thinning

namespace Cichon

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- The constant sequence of a two-valued name coding a Boolean value. -/
def code (b : B) : RealName B := fun _ => NatName.binary b

/-- A Boolean value read from a real name. -/
def read (x : RealName B) : B := (x 0).val 0

@[simp]
theorem read_code (b : B) : read (code b) = b := rfl

private def flatten (x : RealName B) (n : ℕ) : B := (x n.unpair.1).val n.unpair.2

private theorem flatten_injective : Function.Injective (@flatten B _) := by
  intro x y h
  funext n
  apply NatName.ext
  funext k
  simpa only [flatten, Nat.unpair_pair] using congrFun h (Nat.pair n k)

private def pack (a : ℕ → RealName B) : RealName B :=
  Function.invFun flatten (fun n => read (a n))

private def join (a : ℕ → RealName B) : RealName B := code (⨆ n, read (a n))

private def neg (a : ℕ → RealName B) : RealName B := code (read (a 0))ᶜ

private def project (nk : ℕ × ℕ) (a : ℕ → RealName B) : RealName B :=
  code ((a 0 nk.1).val nk.2)

/-- Operations needed in the simultaneous thinning lemma. -/
private def nameOps (B : Type u) [CompleteBooleanAlgebra B] : Set ((ℕ → RealName B) → RealName B) :=
  insert pack (insert join (insert neg (Set.range project)))

private theorem nameOps_small : #(nameOps B) ≤ ℵ₀ :=
  (((Set.countable_range _).insert _).insert _).insert _ |>.le_aleph0

variable {Y : Set (RealName B)}

/-- Read the Boolean values whose codes remain in the restricted set. -/
private def algebra (hc : BooleanCCC B) (hbot : code ⊥ ∈ Y) (h : ClosedUnder (nameOps B) Y) :
    CompleteSubalgebra B :=
  CompleteSubalgebra.ofCountable hc {b | code b ∈ Y} hbot
    (fun b hb => h neg (by simp [nameOps]) (fun _ => code b) fun _ => hb)
    (fun f hf => h join (by simp [nameOps]) (fun n => code (f n)) hf)

private theorem code_of_mem (h : ClosedUnder (nameOps B) Y) {x : RealName B} (hx : x ∈ Y)
    (n k : ℕ) : code ((x n).val k) ∈ Y :=
  h (project (n, k)) (by
    apply Set.mem_insert_of_mem
    apply Set.mem_insert_of_mem
    apply Set.mem_insert_of_mem
    exact Set.mem_range_self _) (fun _ => x) fun _ => hx

private theorem mem_of_code (h : ClosedUnder (nameOps B) Y) {x : RealName B}
    (hx : ∀ n k, code ((x n).val k) ∈ Y) : x ∈ Y := by
  have hx' : pack (fun n => code (flatten x n)) ∈ Y :=
    h pack (Set.mem_insert _ _) _ fun _ => hx _ _
  have he : pack (fun n => code (flatten x n)) = x :=
    Function.leftInverse_invFun flatten_injective x
  rwa [he] at hx'

/-- Equality of names reflects along an embedding coordinate by coordinate. -/
theorem mapReal_injective {C : Type*} [CompleteBooleanAlgebra C]
    {e : CompleteLatticeHom B C} (he : Function.Injective e) :
    Function.Injective (mapReal e) := by
  intro x y h
  funext n
  apply NatName.ext
  funext k
  exact he (congrArg (fun t : NatName C => t.val k) (congrFun h n))

/-- A real name descends to a complete subalgebra if and only if every
coordinate value belongs to it. -/
theorem in_range (A : CompleteSubalgebra B) (x : RealName B) :
    x ∈ Set.range (mapReal A.incl) ↔ ∀ n k, (x n).val k ∈ A := by
  constructor
  · rintro ⟨y, rfl⟩ n k
    exact ((y n).val k).property
  intro h
  let v (n k : ℕ) : A := ⟨(x n).val k, h n k⟩
  have ht (n : ℕ) : (⨆ k, v n k) = ⊤ := by
    apply A.incl_injective
    rw [map_iSup, map_top]
    exact (x n).total
  have hd (n : ℕ) : Pairwise fun i j => Disjoint (v n i) (v n j) := by
    intro i j hij
    apply disjoint_iff.mpr
    apply A.incl_injective
    rw [map_inf, map_bot]
    exact disjoint_iff.mp ((x n).disjoint hij)
  refine ⟨fun n => ⟨v n, ht n, hd n⟩, ?_⟩
  funext n
  exact NatName.ext rfl

/-- A countable list of operations turns closed sets of names containing
the bottom code into complete subalgebras with exactly those names. -/
theorem exists_nameOps (hc : BooleanCCC B) :
    ∃ ops : Set ((ℕ → RealName B) → RealName B), #ops ≤ ℵ₀ ∧
      ∀ Y, code ⊥ ∈ Y → ClosedUnder ops Y →
        ∃ A : CompleteSubalgebra B, Set.range (mapReal A.incl) = Y := by
  refine ⟨nameOps B, nameOps_small, fun Y hbot h => ⟨algebra hc hbot h, ?_⟩⟩
  ext x
  rw [in_range]
  exact ⟨fun hx => mem_of_code h hx, code_of_mem h⟩

end Cichon

end TopologyByExample.Forcing
