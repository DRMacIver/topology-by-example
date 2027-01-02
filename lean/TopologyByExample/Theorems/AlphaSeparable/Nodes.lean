/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSeparable.Simultaneous
public import TopologyByExample.Theorems.AlphaRigidity.Compression
public import TopologyByExample.Spaces.PsiBranches

/-!
# Branches in rows and a transversal at each label

In row n use only words of length at least n. Remove the transversal
point from each copy of the branch. The transversals and remainders
then receive distinct limits in the product of a converging sequence
and the Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.Alpha.Transversal

open Ellentuck PsiPartitions

variable {T : Set Bits}

/-- In the n-th copy of the tree keep words of length at least n. -/
def node (x : T) (n m : ℕ) : ℕ := Nat.pair n (prefixCode x.val (n + m))

/-- A whole copy of one branch. -/
def row (x : T) (n : ℕ) : Set ℕ := range (node x n)

/-- The family of transversals, one per parameter. -/
def path (c : T → ℕ → ℕ) (x : T) (n : ℕ) := node x n (c x n)

/-- The two kinds of traces. -/
def trace (c : T → ℕ → ℕ) : T ⊕ ℕ × T → Set ℕ
  | .inl x => range (path c x)
  | .inr (n, x) => row x n \ {path c x n}

/-- The labels of points and tips. -/
abbrev Parameter := OnePoint ℕ × Bits

/-- The label of a node, given by its row and its finite word. -/
noncomputable def mark (i : ℕ) : Parameter := (↑i.unpair.1, (FullTree.repr i.unpair.2).1)

/-- The limit label of each trace. -/
def limit : T ⊕ ℕ × T → Parameter
  | .inl x => (∞, x.val)
  | .inr (n, x) => (↑n, x.val)

theorem first (x : T) (n m : ℕ) : (node x n m).unpair.1 = n := by
  rw [node, Nat.unpair_pair]

theorem node_injective (x : T) (n : ℕ) : Injective (node x n) :=
  fun _ _ h ↦ Nat.add_left_cancel (prefixCode_length (Nat.pair_eq_pair.mp h).2)

theorem path_injective (c : T → ℕ → ℕ) (x : T) : Injective (path c x) :=
  LeftInverse.injective (g := fun j ↦ j.unpair.1) fun _ ↦ first _ _ _

theorem infinite (c : T → ℕ → ℕ) (i : T ⊕ ℕ × T) : (trace c i).Infinite := by
  rcases i with x | ⟨n, x⟩
  · exact infinite_range_of_injective (path_injective c x)
  exact (infinite_range_of_injective (node_injective x n)).sdiff (finite_singleton _)

theorem injective : Injective (limit (T := T)) := by
  rintro (x | ⟨n, x⟩) (y | ⟨m, y⟩) h
  · exact congrArg Sum.inl (Subtype.ext (congrArg Prod.snd h))
  · exact (coe_ne_infty m (congrArg Prod.fst h).symm).elim
  · exact (coe_ne_infty n (congrArg Prod.fst h)).elim
  exact congrArg Sum.inr (Prod.ext (coe_injective (congrArg Prod.fst h))
    (Subtype.ext (congrArg Prod.snd h)))

theorem along_row (x : T) (n : ℕ) :
    Tendsto (mark ∘ node x n) atTop (𝓝 (limit (.inr (n, x)))) := by
  have hs := (PrefixIntervals.label_limit x.val).comp
    (tendsto_atTop_mono (show id ≤ fun i : ℕ ↦ n + i from fun _ ↦ Nat.le_add_left _ _) tendsto_id)
  simpa only [comp_def, mark, node, Nat.unpair_pair, limit] using
    (tendsto_const_nhds (x := (↑n : OnePoint ℕ))).prodMk_nhds hs

theorem along_path (c : T → ℕ → ℕ) (x : T) :
    Tendsto (mark ∘ path c x) atTop (𝓝 (limit (.inl x))) := by
  have ht : Tendsto ((↑) : ℕ → OnePoint ℕ) atTop (𝓝 ∞) := by
    rw [← Nat.cofinite_eq_atTop, ← cocompact_eq_cofinite, ← coclosedCompact_eq_cocompact]
    exact tendsto_coe_infty
  have hs := (PrefixIntervals.label_limit x.val).comp
    (tendsto_atTop_mono (show id ≤ fun i : ℕ ↦ i + c x i from fun _ ↦ Nat.le_add_right _ _)
      tendsto_id)
  simpa only [comp_def, mark, path, node, Nat.unpair_pair, limit, id] using ht.prodMk_nhds hs

private theorem finite_exc {a : ℕ → ℕ} {l : Parameter}
    (ha : Tendsto (mark ∘ a) atTop (𝓝 l)) {U : Set Parameter} (hu : U ∈ 𝓝 l) :
    (range a \ mark ⁻¹' U).Finite := by
  rw [← Nat.cofinite_eq_atTop] at ha
  apply ((mem_cofinite.mp (ha hu)).image a).subset
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, hn, rfl⟩

theorem along (c : T → ℕ → ℕ) (i : T ⊕ ℕ × T)
    (U : Set Parameter) (ho : IsOpen U) (hi : limit i ∈ U) :
    (trace c i \ mark ⁻¹' U).Finite := by
  rcases i with x | ⟨n, x⟩
  · exact finite_exc (along_path c x) (ho.mem_nhds hi)
  exact (finite_exc (along_row x n) (ho.mem_nhds hi)).subset
    (sdiff_subset_sdiff_left sdiff_subset)

/-- Use disjoint neighbourhoods of distinct labels to check the
almost disjointness of the corresponding traces. -/
def system (c : T → ℕ → ℕ) : Data (T ⊕ ℕ × T) where
  trace := trace c
  infinite := infinite c
  finite := by
    intro i j hij
    obtain ⟨U, V, hu, hv, hi, hj, hd⟩ := t2_separation (injective.ne hij)
    apply ((along c i U hu hi).union (along c j V hv hj)).subset
    exact fun _ h ↦ or_iff_not_imp_left.mpr fun hn ↦
      ⟨h.2, fun hv ↦ hn ⟨h.1, fun hu ↦ disjoint_left.mp hd hu hv⟩⟩

theorem label (c : T → ℕ → ℕ) :
    ∃ r : (system c).Space → Parameter × Bits, Continuous r ∧ Injective r :=
  (system c).continuous_injection_of_labels (u := mark) injective (along c)

end TopologyByExample.Alpha.Transversal
