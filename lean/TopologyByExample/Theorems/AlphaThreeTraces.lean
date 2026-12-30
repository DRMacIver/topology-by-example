/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiBranches
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Spaces.PsiPartitions

/-!
# Finite fibres over binary branches

Over the prefix of length n of branch x, place the first f x n + 1
natural numbers in its trace. The new traces inherit all partitioners
from the branch family. A set converging to infinity and meeting every
column would give a common eventual bound on the functions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha.Prefixes

open CardinalCharacteristics Ellentuck PsiPartitions PsiSpace

variable {T : Set Bits} (f : T → ℕ → ℕ)

/-- The first coordinate is a binary prefix, the second is bounded by the function. -/
def trace (x : T) : Set ℕ :=
  ⋃ n, Nat.pair (prefixCode x.val n) '' Iic (f x n)

/-- Projection onto the code of the prefix. -/
private def base (p : ℕ) : ℕ := (Nat.unpair p).1

/-- Every point of a trace projects to its branch. -/
private theorem project_trace (x : T) : trace f x ⊆ base ⁻¹' (branches T).trace x := by
  intro p hp
  obtain ⟨n, _, _, rfl⟩ := mem_iUnion.mp hp
  exact ⟨n, by rw [base, Nat.unpair_pair]⟩

/-- A finite set of prefixes on a branch accounts for only finitely many points. -/
private theorem finite_over (x : T) {Z : Set ℕ} (hz : ((branches T).trace x ∩ Z).Finite) :
    (trace f x ∩ base ⁻¹' Z).Finite := by
  have hf := hz.preimage (prefixCode_injective x.val).injOn
  refine (hf.biUnion (t := fun n ↦ Nat.pair (prefixCode x.val n) '' Iic (f x n))
    fun n _ ↦ (finite_Iic _).image _).subset ?_
  intro p hp
  obtain ⟨n, k, hk, rfl⟩ := mem_iUnion.mp hp.1
  have h : prefixCode x.val n ∈ Z := by
    simpa only [mem_preimage, base, Nat.unpair_pair] using hp.2
  exact mem_iUnion₂.mpr ⟨n, ⟨mem_range_self n, h⟩, k, hk, rfl⟩

/-- The finite fibres over distinct branches give an almost disjoint family. -/
def family : Data T where
  trace := trace f
  infinite x := by
    let g (n : ℕ) := Nat.pair (prefixCode x.val n) 0
    have hi : Injective g := fun _ _ h ↦ prefixCode_length (Nat.pair_eq_pair.mp h).1
    refine (infinite_range_of_injective hi).mono ?_
    rintro _ ⟨n, rfl⟩
    exact mem_iUnion.mpr ⟨n, 0, Nat.zero_le _, rfl⟩
  finite x y h := (finite_over f x ((branches T).finite h)).subset
    (inter_subset_inter Subset.rfl (project_trace f y))

/-- A partitioner of the branches acts on whole columns of the new family. -/
theorem normal_of_qSet (hq : QSet T) : NormalSpace (family f).Space := by
  apply (family f).normalSpace_iff.mpr
  intro S
  obtain ⟨Z, hZ, hZ'⟩ := branches.exists_partitioner (hq S) (hq Sᶜ)
  exact ⟨base ⁻¹' Z, fun x hx ↦ finite_over f x (Z := Zᶜ) (hZ x hx),
    fun x hx ↦ finite_over f x (hZ' x hx)⟩

/-- Natural points over one fixed prefix. -/
private def column (s : ℕ) : Set (family f).Space :=
  (family f).pt '' range (Nat.pair s)

/-- A column has no accumulation point in the Ψ-space. -/
private theorem closed_column (s : ℕ) : IsClosed (column f s) := by
  rw [← isOpen_compl_iff]
  refine (family f).isOpen_iff.mpr fun x _ ↦ ?_
  refine (finite_over f x (Z := {s}) ((finite_singleton s).subset inter_subset_right)).subset ?_
  intro p hp
  obtain ⟨_, ⟨k, rfl⟩, he⟩ := not_not.mp hp.2
  have he' := nat.inj he
  exact ⟨hp.1, by rw [← he']; exact show base (Nat.pair s k) = s by rw [base, Nat.unpair_pair]⟩

/-- Each column converges to infinity in the one-point compactification. -/
private theorem converges_column (s : ℕ) :
    Converges OnePoint.infty (OnePoint.some '' column f s) := by
  intro U hu
  obtain ⟨K, hk, hku⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp hu
  have hd : IsDiscrete (column f s) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨p, hp, rfl⟩
    exact ⟨_, isOpen_singleton_nat p, inter_eq_self_of_subset_left
      (singleton_subset_iff.mpr (mem_image_of_mem _ hp))⟩
  have hf := (hk.2.inter_left (closed_column f s)).finite (hd.mono inter_subset_left)
  refine (hf.image OnePoint.some).subset ?_
  rintro _ ⟨⟨p, hp, rfl⟩, hn⟩
  exact ⟨p, ⟨hp, by_contra fun h ↦ hn (hku (Or.inl ⟨p, h, rfl⟩))⟩, rfl⟩

/-- There are only finitely many possible prefix codes of a fixed length. -/
private theorem finite_codes (n : ℕ) : (range fun x : T ↦ prefixCode x.val n).Finite := by
  refine (finite_range fun a : Fin n → Bool ↦ Encodable.encode (List.ofFn a)).subset ?_
  rintro _ ⟨x, rfl⟩
  exact ⟨fun i ↦ x.val i, rfl⟩

/-- A convergent set meeting every column bounds every function indexing the traces. -/
private theorem bounded_of_meets {A : Set (OnePoint (family f).Space)}
    (ha : Converges OnePoint.infty A)
    (hh : ∀ s : ℕ, ((OnePoint.some '' column f s) ∩ A).Nonempty) :
    IsEventuallyBounded (range f) := by
  have : T2Space (family f).Space := (family f).t2Space
  have hsel (s : ℕ) : ∃ k, OnePoint.some ((family f).pt (Nat.pair s k)) ∈ A := by
    obtain ⟨_, ⟨_, ⟨_, ⟨k, rfl⟩, rfl⟩, rfl⟩, h⟩ := hh s
    exact ⟨k, h⟩
  choose g hg using hsel
  choose b hb using fun n ↦ ((finite_codes (T := T) n).image g).bddAbove
  refine ⟨b, ?_⟩
  rintro _ ⟨x, rfl⟩
  let p (n : ℕ) := prefixCode x.val n
  let z (n : ℕ) := OnePoint.some ((family f).pt (Nat.pair (p n) (g (p n))))
  have hi : Injective z := fun _ _ h ↦
    prefixCode_length (Nat.pair_eq_pair.mp (nat.inj (OnePoint.coe_injective h))).1
  let d : range (family f).trace := ⟨_, mem_range_self x⟩
  have hc := isCompact_basic d ∅
  have ho := OnePoint.isOpen_compl_image_coe.mpr ⟨hc.isClosed, hc⟩
  have hf := (ha _ (ho.mem_nhds OnePoint.infty_notMem_image_coe)).preimage hi.injOn
  rw [← Nat.cofinite_eq_atTop]
  refine hf.subset fun n hn ↦ ⟨hg _, fun h ↦ h ⟨_, inl_mem_basic_iff.mpr ⟨?_,
    Finset.notMem_empty _⟩, rfl⟩⟩
  have hle : g (p n) ≤ b n := hb n (mem_image_of_mem _ (mem_range_self x))
  exact mem_iUnion.mpr ⟨n, g (p n), hle.trans (le_of_not_ge hn), rfl⟩

/-- An unbounded family rules out the second α-property at infinity. -/
theorem not_two (hu : IsUnbounded (range f)) : ¬ Space .two (OnePoint (family f).Space) := by
  intro h
  have hs (s : ℕ) : (OnePoint.some '' column f s).Countable ∧
      (OnePoint.some '' column f s).Infinite ∧
      Converges OnePoint.infty (OnePoint.some '' column f s) := by
    have hi : Injective (Nat.pair s) := fun _ _ e ↦ (Nat.pair_eq_pair.mp e).2
    exact ⟨((countable_range _).image _).image _,
      ((infinite_range_of_injective hi).image (fun _ _ _ _ h ↦ nat.inj h)).image
        OnePoint.coe_injective.injOn, converges_column f s⟩
  obtain ⟨A, -, -, -, ha, hh⟩ := h.out _ _ hs (fun h ↦ nomatch h)
  exact hu (bounded_of_meets f ha fun s ↦ (hh s).nonempty)

end TopologyByExample.Alpha.Prefixes
