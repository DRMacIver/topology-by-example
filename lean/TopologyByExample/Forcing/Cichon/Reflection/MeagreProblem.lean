/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalCategory.Codes
public import TopologyByExample.Forcing.Cichon.Reflection.BitTable
public import TopologyByExample.Forcing.Cichon.Reflection.ProblemSyntax
public import TopologyByExample.Forcing.Cichon.Reflection.Words

/-!
# First-order meagre sections

Each internal set determines countably many families of cylinders by
membership of pairs of an index and a finite word. A point is in the
section when the cylinder families are all dense and the point eventually
avoids them. This convention gives the empty section for invalid codes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet BooleanCategory

/-- Each finite word extends to one in the n-th family, for every n. -/
def denseWords (N : Set ZFSet.{u}) (d : ZFSet.{u}) : Prop :=
  ∀ n ∈ omega, ∀ s ∈ N, isWord s →
    ∃ t ∈ N, isWord t ∧ s ⊆ t ∧ pair n t ∈ d

/-- The Baire point g eventually avoids all the listed cylinders. -/
def missesWords (N : Set ZFSet.{u}) (d g : ZFSet.{u}) : Prop :=
  ∃ m ∈ omega, ∀ n ∈ omega, m ⊆ n →
    ¬∃ s ∈ N, isWord s ∧ pair n s ∈ d ∧ s ⊆ g

/-- Base for the four problems of meagre sets. Only the membership of
index-word pairs in d affects its section. -/
def meagreProblem (N : Set ZFSet.{u}) : GraphProblem.{u} :=
  ⟨fun _ => True, IsFunc omega omega, fun d g => denseWords N d ∧ missesWords N d g⟩

theorem denseWords_syntax (d : ℕ) :
    Expresses.{u} (fun N ρ => denseWords N (ρ d)) :=
  ((isWord_syntax 0).imp ((isWord_syntax 0).and
    (Expresses.of_delta ((PureDelta0.subset 1 0).and
      (PureDelta0.pair_mem 2 0 (d + 3))))).exists_set).forall_set.forall_nat

theorem missesWords_syntax (d g : ℕ) :
    Expresses.{u} (fun N ρ => missesWords N (ρ d) (ρ g)) :=
  ((Expresses.of_delta (PureDelta0.subset 1 0)).imp ((isWord_syntax 0).and
    (Expresses.of_delta ((PureDelta0.pair_mem 1 0 (d + 3)).and
      (PureDelta0.subset 0 (g + 3))))).exists_set.not).forall_nat.exists_nat

theorem meagre_syntax : ProblemSyntax.{u} meagreProblem :=
  ⟨fun i => (Expresses.of_delta (H := fun _ => True) (PureDelta0.eq i i)).of_iff
    (fun _ _ _ _ _ => iff_of_true rfl trivial),
    fun i => Expresses.baire i,
    fun d g => (denseWords_syntax d).and (missesWords_syntax d g)⟩

namespace Cylinder

/-- The point in the membership table indexed by a stage and a word. -/
def mark (p : ℕ × Word) : ZFSet.{u} := pair (zfNat p.1) (graph p.2)

theorem mark_injective : Function.Injective mark.{u} :=
  fun _ _ h => Prod.ext (zfNat_injective (pair_inj.mp h).1) (graph_injective (pair_inj.mp h).2)

/-- An absolute table translating stage-word pairs into the indices of the real code. -/
def table : ZFSet.{u} := BitTable.table mark (fun p => testIndex p.1 p.2)

theorem table_fixed : Fixed table.{u} :=
  BitTable.fixed (fun _ => (Fixed.nat _).pair (fixed _)) _

variable {N : Set ZFSet.{u}} [TransitiveModel N]
variable {f g d : ZFSet.{u}} {c x : ℕ → ℕ}

theorem reads (h : BitTable.Matches table f d) (hc : ReadsReal f c) (n : ℕ) (s : Word) :
    pair (zfNat n) (graph s) ∈ d ↔ wordCode c n s :=
  h.read hc (n, s)

theorem denseWords_iff (h : BitTable.Matches table f d) (hc : ReadsReal f c) :
    denseWords N d ↔ (wordCode c).Dense := by
  constructor
  · intro hd n s
    obtain ⟨t, _, ht, hs, he⟩ := hd _ (zfNat_mem_omega n) _ (graph_mem s) (word s)
    obtain ⟨v, rfl⟩ := onto ht
    exact ⟨v, (prefix_iff _ _).mp hs, (reads h hc n _).mp he⟩
  · intro hd n hn s _ hs
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨s, rfl⟩ := onto hs
    obtain ⟨t, ht, he⟩ := hd n s
    exact ⟨_, graph_mem t, word t, (prefix_iff _ _).mpr ht, (reads h hc n _).mpr he⟩

theorem missesWords_iff (h : BitTable.Matches table f d) (hc : ReadsReal f c)
    (hx : ReadsReal g x) : missesWords N d g ↔ (wordCode c).Misses x := by
  constructor
  · rintro ⟨m, hm, hv⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    refine ⟨m, fun n hn he => ?_⟩
    obtain ⟨s, hs, hp⟩ := he
    exact hv _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn)
      ⟨_, graph_mem s, word s, (reads h hc n s).mpr hs, (begins_iff hx s).mpr hp⟩
  · rintro ⟨m, hm⟩
    refine ⟨_, zfNat_mem_omega m, fun n hn hmn he => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨s, _, hs, hu, ht⟩ := he
    obtain ⟨s, rfl⟩ := onto hs
    exact hm n (zfNat_subset_iff.mp hmn)
      ⟨s, (reads h hc n s).mp hu, (begins_iff hx s).mp ht⟩

theorem certified (h : table ∈ N) :
    Certified N MeagreRegion (meagreProblem N) := by
  have hi : Function.Injective (fun p : ℕ × Word => testIndex p.1 p.2) :=
    fun _ _ h => Prod.ext (testIndex_injective h).1 (testIndex_injective h).2
  refine ⟨_, _, BitTable.coordinates h mark_injective hi, coordinates_eq, ?_⟩
  rintro f _ g _ d _ _ _ hf rfl c x hc hx
  exact and_congr (denseWords_iff hf hc) (missesWords_iff hf hc hx)

end Cylinder

end TopologyByExample.Forcing.Reflection
