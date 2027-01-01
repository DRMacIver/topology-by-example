/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Hard.Paths
public import Mathlib.Topology.Constructions
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Logic.Equiv.List
import Mathlib.Order.Interval.Finset.Nat

/-!
# A finite-to-one labelling from a refinement

Forbid finitely many small labels at each node. Then each label is
used only finitely often, so a branch carries infinitely many labels.
The stabilised digits along a branch give a single code whose image
contains all those labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation.Direct.Hard

private abbrev Code := ℕ → ℕ

variable {X : Type} {f : Code → Set X}

/-- Each branch produces one code, by stabilisation of digits. -/
private theorem branch_code (hf : ∀ x, IsClosed {a | x ∈ f a})
    (d : List ℕ → X) (U : List ℕ → Set Code) (k : List ℕ → ℕ)
    (hn : ∀ s, (U s).Nonempty)
    (hs : ∀ s m, U (m :: s) ⊆ {a ∈ U s | a s.length = k s ∧ d s ∈ f a})
    (p : Code) : ∃ a, ∀ n, d (node p n) ∈ f a := by
  let V (n : ℕ) := U (node p n)
  have hv (n : ℕ) : V (n + 1) ⊆ {a ∈ V n | a n = k (node p n) ∧ d (node p n) ∈ f a} := by
    simpa only [V, node, length_node] using hs (node p n) (p n)
  have hm : Antitone V := antitone_nat_of_succ_le fun n _ h ↦ (hv n h).1
  choose a ha using fun n ↦ hn (node p n)
  let u (n : ℕ) := k (node p n)
  have he (n m : ℕ) (h : n + 1 ≤ m) : a m n = u n ∧ d (node p n) ∈ f (a m) :=
    (hv n (hm h (ha m))).2
  have ht : Tendsto a atTop (𝓝 u) := by
    refine tendsto_pi_nhds.mpr fun n ↦ tendsto_const_nhds.congr' ?_
    exact (eventually_ge_atTop (n + 1)).mono fun m h ↦ (he n m h).1.symm
  refine ⟨u, fun n ↦ (hf _).mem_of_tendsto ht ?_⟩
  exact (eventually_ge_atTop (n + 1)).mono fun m h ↦ (he n m h).2

private theorem no_branch {d : List ℕ → X} (hd : ∀ x, (d ⁻¹' {x}).Finite)
    (hc : ∀ p, ∃ a, ∀ n, d (node p n) ∈ f a)
    {T : Set (List ℕ)} (hb : d '' T ∈ orth (range f)) :
    ¬ ∃ p, ∀ n, node p n ∈ T := by
  rintro ⟨p, hp⟩
  obtain ⟨a, ha⟩ := hc p
  have hf := (hb _ (mem_range_self a)).preimage' (f := d) (fun x _ ↦ hd x)
  have hi : Function.Injective (node p) := Function.LeftInverse.injective (length_node p)
  apply infinite_range_of_injective hi
  exact hf.subset (range_subset_iff.mpr fun n ↦ ⟨mem_image_of_mem d (hp n), ha n⟩)

private structure State (P : Set Code → Set X → Prop) where
  U : Set Code
  K : Set X
  large : P U K

/-- A refinement supplies a finite-to-one labelling which takes precisely
the well-founded trees into the orthogonal. -/
public theorem exists_labels [Countable X] {f : (ℕ → ℕ) → Set X}
    (hf : ∀ x, IsClosed {a | x ∈ f a}) (P : Set (ℕ → ℕ) → Set X → Prop)
    (h₀ : ∃ U K, P U K) (hn : ∀ U K, P U K → U.Nonempty)
    (hs : ∀ U K, P U K → ∀ L : Set X, L.Finite → ∀ n : ℕ,
      ∃ d ∈ K, d ∉ L ∧ ∃ (k : ℕ) (D : ℕ → Set X),
        (∀ m, D m ⊆ K ∧ P {a ∈ U | a n = k ∧ d ∈ f a} (D m)) ∧
        ∀ B : ℕ → Set X, (∀ m, B m ∈ orth (range f)) → (∀ m, B m ⊆ D m) →
          insert d (⋃ m, B m) ∈ orth (range f)) :
    ∃ d : List ℕ → X, (∀ x, (d ⁻¹' {x}).Finite) ∧
      (∀ p : ℕ → ℕ, ∃ a, ∀ n, d (node p n) ∈ f a) ∧ ∀ T : Set (List ℕ),
      (∀ s m, m :: s ∈ T → s ∈ T) →
      (d '' T ∈ orth (range f) ↔ ¬ ∃ p, ∀ n, node p n ∈ T) := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (List ℕ)
  obtain ⟨r, hr⟩ := Countable.exists_injective_nat X
  choose d hd high k D hp hu using fun (s : List ℕ) (a : State P) ↦
    hs _ _ a.large _ ((finite_Iio (e s)).preimage hr.injOn) s.length
  obtain ⟨U, K, h⟩ := h₀
  let step (m : ℕ) (s : List ℕ) (a : State P) : State P :=
    ⟨{b ∈ a.U | b s.length = k s a ∧ d s a ∈ f b}, D s a m, (hp s a m).2⟩
  let S : List ℕ → State P := List.rec (motive := fun _ ↦ State P) ⟨U, K, h⟩ step
  let l (s : List ℕ) := d s (S s)
  have hl (x : X) : (l ⁻¹' {x}).Finite := by
    refine ((finite_Iic (r x)).preimage he.injOn).subset ?_
    rintro s (rfl : l s = x)
    change e s ≤ r (l s)
    exact Nat.le_of_not_gt (fun h ↦ high s (S s) h)
  have hc := branch_code hf l (fun s ↦ (S s).U) (fun s ↦ k s (S s))
    (fun s ↦ hn _ _ (S s).large) (fun _ _ ↦ Subset.rfl)
  refine ⟨l, hl, hc, fun T ht ↦ ⟨no_branch hl hc, fun hnb ↦ ?_⟩⟩
  by_contra hb
  exact hnb (branch_of_bad ht l (fun s ↦ (S s).K) (fun s ↦ hd s (S s))
    (fun s m ↦ (hp s (S s) m).1) (fun s ↦ hu s (S s)) hb)

end TopologyByExample.Alpha.Transversal.Separation.Direct.Hard
