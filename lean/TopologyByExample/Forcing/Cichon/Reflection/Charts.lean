/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.TailSyntax
public import TopologyByExample.Forcing.Cichon.Families.Graph

/-!
# Countable charts for sequences of open tests

A chart lists triples consisting of a coordinate and two finite partial
graphs. Testing a pair of reals at a coordinate amounts to checking
whether they extend the two graphs of some triple. Even an arbitrary
chart of this kind is fixed by sufficiently closed elementary collapses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u v

open Filter ZFSet

/-- The set occurs unchanged in all sufficiently closed collapses. -/
def Fixed (z : ZFSet.{u}) : Prop :=
  ∀ᶠ s in hulls, z ∈ s.carrier ∧ s.π z = z

namespace Fixed

theorem nat (n : ℕ) : Fixed (zfNat.{u} n) :=
  Eventually.of_forall fun s => ⟨s.nat_mem n, s.nat n⟩

theorem pair {x y : ZFSet.{u}} (hx : Fixed x) (hy : Fixed y) : Fixed (pair x y) := by
  filter_upwards [hx, hy] with s h k
  exact ⟨s.pair_mem h.1 k.1, (s.pair h.1 k.1).trans (congrArg₂ ZFSet.pair h.2 k.2)⟩

theorem range {ι : Type v} [Countable ι] [Small.{u} ι] {f : ι → ZFSet.{u}}
    (h : ∀ i, Fixed (f i)) : Fixed (range f) := by
  filter_upwards [eventually_mem (ZFSet.range f), eventually_countable_forall.mpr h] with s hs hf
  refine ⟨hs, ZFSet.ext fun z => ?_⟩
  rw [s.mem]
  constructor
  · rintro ⟨y, _, hy, rfl⟩
    obtain ⟨i, rfl⟩ := mem_range.mp hy
    rw [(hf i).2]
    exact mem_range_self i
  · intro hz
    obtain ⟨i, rfl⟩ := mem_range.mp hz
    exact ⟨_, (hf i).1, mem_range_self i, (hf i).2⟩

theorem in_ground {z : ZFSet.{u}} (h : Fixed z) :
    ∀ᶠ s in hulls, z ∈ s.model.carrier := by
  filter_upwards [h] with s hs
  exact hs.2 ▸ s.mem_model hs.1

theorem in_extension {z : ZFSet.{u}} (h : Fixed z)
    (B : Type u) [CompleteBooleanAlgebra B] [Nontrivial B] :
    ∀ᶠ t in frames B, z ∈ t.N := by
  filter_upwards [eventually_frame h] with t hs
  exact hs.2 ▸ t.collapse_mem hs.1

end Fixed

namespace Chart

/-- Test a finite list of entries of an infinite graph. -/
def Fits (a : Finset (ℕ × ℕ)) (x : ℕ → ℕ) : Prop :=
  ∀ p ∈ a, x p.1 = p.2

/-- The two finite graphs suffice for the test at n. -/
def SufficesFor (p : ℕ → (ℕ → ℕ) → (ℕ → ℕ) → Prop) (n : ℕ)
    (a b : Finset (ℕ × ℕ)) : Prop :=
  ∀ x y, Fits a x → Fits b y → p n x y

/-- Every positive instance is witnessed by two finite pieces of the inputs. -/
def OpenTest (p : ℕ → (ℕ → ℕ) → (ℕ → ℕ) → Prop) : Prop :=
  ∀ n x y, p n x y → ∃ a b, Fits a x ∧ Fits b y ∧ SufficesFor p n a b

/-- Set-theoretic code of a finite graph. -/
def graph (a : Finset (ℕ × ℕ)) : ZFSet.{u} :=
  range fun e : a => pair (zfNat e.val.1) (zfNat e.val.2)

theorem graph_fixed (a : Finset (ℕ × ℕ)) : Fixed (graph.{u} a) :=
  Fixed.range fun _ => (Fixed.nat _).pair (Fixed.nat _)

theorem graph_subset {f : ZFSet.{u}} {x : ℕ → ℕ} (h : ReadsReal f x)
    (a : Finset (ℕ × ℕ)) : graph a ⊆ f ↔ Fits a x := by
  constructor
  · intro hs e he
    exact (h _ _).mp (hs (mem_range_self (f := fun e : a =>
      pair (zfNat.{u} e.val.1) (zfNat e.val.2)) ⟨e, he⟩))
  · intro hf z hz
    obtain ⟨e, rfl⟩ := mem_range.mp hz
    exact (h _ _).mpr (hf _ e.property)

variable (p : ℕ → (ℕ → ℕ) → (ℕ → ℕ) → Prop)

/-- All triples witnessing positive tests. -/
abbrev Entries := {e : ℕ × Finset (ℕ × ℕ) × Finset (ℕ × ℕ) //
  SufficesFor p e.1 e.2.1 e.2.2}

/-- A chart for a sequence of open tests. -/
def code : ZFSet.{u} := range fun e : Entries p =>
  pair (zfNat e.val.1) (pair (graph e.val.2.1) (graph e.val.2.2))

theorem fixed : Fixed (code.{u} p) :=
  Fixed.range fun _ => (Fixed.nat _).pair ((graph_fixed _).pair (graph_fixed _))

/-- An open test succeeds on graphs extending both sides of one listed entry. -/
def Pass (c f g n : ZFSet.{u}) : Prop :=
  ∃ a b, pair n (pair a b) ∈ c ∧ a ⊆ f ∧ b ⊆ g

private theorem pair_parts {N : Set ZFSet.{u}} (h : IsTransitiveClass N)
    {a b : ZFSet.{u}} (hab : pair a b ∈ N) : a ∈ N ∧ b ∈ N := by
  have ht : ({a, b} : ZFSet.{u}) ∈ N := h hab (mem_pair.mpr (Or.inr rfl))
  exact ⟨h ht (mem_pair.mpr (Or.inl rfl)), h ht (mem_pair.mpr (Or.inr rfl))⟩

open PureDelta0 in
theorem pass_pure (c f g n : ℕ) :
    PureFormula (fun _ (ρ : ℕ → ZFSet.{u}) => Pass (ρ c) (ρ f) (ρ g) (ρ n)) := by
  have hp : PureFormula (fun N (ρ : ℕ → ZFSet.{u}) =>
      ∃ a ∈ N, ∃ b ∈ N, ∃ t ∈ N, t = pair a b ∧ pair (ρ n) t ∈ ρ c ∧
        a ⊆ ρ f ∧ b ⊆ ρ g) :=
    ((isPair 2 1 0).and ((pair_mem (n + 3) 0 (c + 3)).and
      ((subset 2 (f + 3)).and (subset 1 (g + 3))))).toPureFormula.ex.ex.ex
  refine hp.of_iff fun N h ρ hρ => ⟨?_, ?_⟩
  · rintro ⟨a, _, b, _, _, _, rfl, ht⟩
    exact ⟨a, b, ht⟩
  · rintro ⟨a, b, ht, hu⟩
    have hm := (pair_parts h (h (hρ c) ht)).2
    obtain ⟨ha, hb⟩ := pair_parts h hm
    exact ⟨a, ha, b, hb, _, hm, rfl, ht, hu⟩

variable {p : ℕ → (ℕ → ℕ) → (ℕ → ℕ) → Prop}

theorem pass_iff (h : OpenTest p) {f g : ZFSet.{u}} {x y : ℕ → ℕ}
    (hx : ReadsReal f x) (hy : ReadsReal g y) (n : ℕ) :
    Pass (code p) f g (zfNat n) ↔ p n x y := by
  constructor
  · rintro ⟨a, b, he, hf, hg⟩
    obtain ⟨e, he⟩ := mem_range.mp he
    obtain ⟨hm, hk⟩ := pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := pair_inj.mp hk
    rw [← zfNat_injective hm]
    exact e.property x y ((graph_subset hx _).mp hf) ((graph_subset hy _).mp hg)
  · intro hp
    obtain ⟨a, b, ha, hb, hs⟩ := h n x y hp
    exact ⟨_, _, mem_range.mpr ⟨⟨(n, a, b), hs⟩, rfl⟩, (graph_subset hx a).mpr ha,
      (graph_subset hy b).mpr hb⟩

/-- The open tests are represented by one formula with an absolute chart. -/
theorem OpenTest.reifies (h : OpenTest p) :
    Reifies.{u} (fun _ x y => ∃ m, ∀ n ≥ m, p n x y) (· = code p) := by
  refine Reifies.tail p (fun _ _ => Pass) (fun _ => pass_pure) ?_
  rintro _ _ _ _ rfl _ _ _ _ _ _ hx hy
  exact pass_iff h hx hy

end Chart

end TopologyByExample.Forcing.Reflection
