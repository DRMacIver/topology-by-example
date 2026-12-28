/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.Pracompactness

/-!
# Boolean arrays with hereditary exception rules

At level n an array has one block for each binary sequence b. In that
block entries default to b n but may differ on a prescribed kind of set.
A selection from the successive finite levels cannot have a convergent
subsequence, since some block prescribes alternating values and one
column of this block never differs from its default.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.ArrayCube

/-- Infinite binary strings index the blocks and also the entries within each block. -/
abbrev Bits := ℕ → Bool

/-- The unconstrained array. -/
abbrev Grid := Bits × Bits → Bool

/-- Entries that differ from the prescribed value in one block. -/
def exceptions (n : ℕ) (x : Grid) (b : Bits) := {a | x (b, a) ≠ b n}

/-- Admissible exception sets, large enough for every finite test eventually,
but too small to cover every column by choosing just one set per level. -/
structure Rules where
  /-- The sets of columns allowed to differ from the default in one block. -/
  allows : ℕ → Set Bits → Prop
  /-- Every singleton is permitted. -/
  singleton : ∀ n a, allows n {a}
  /-- A smaller exception set is permitted. -/
  mono : ∀ {n A B}, allows n A → B ⊆ A → allows n B
  /-- Each constraint on an array is closed. -/
  closed : ∀ n b, IsClosed {x : Grid | allows n (exceptions n x b)}
  /-- Any fixed finite set is eventually permitted. -/
  eventual : ∀ {F : Set Bits}, F.Finite → ∀ᶠ n in atTop, allows n F
  /-- Choosing one permitted set per level always misses a column. -/
  misses : ∀ A : ℕ → Set Bits, (∀ n, allows n (A n)) → ∃ a, ∀ n, a ∉ A n

variable (R : Rules)

/-- A valid array on a finite level satisfies all of the block constraints. -/
def Valid (n : ℕ) (x : Grid) : Prop := ∀ b : Bits, R.allows n (exceptions n x b)

/-- Restrictions apply only on the levels indexed by natural numbers. -/
def carrier := {x : OnePoint ℕ × Grid | ∀ n : ℕ, x.1 = ↑n → Valid R n x.2}

/-- The compactum of restricted arrays and their limits. -/
abbrev Space := ↥(carrier R)

/-- An array in the nth level. -/
def point {R : Rules} (n : ℕ) (x : Grid) (h : Valid R n x) : Space R :=
  ⟨(n, x), fun m he ↦ (OnePoint.coe_injective he : n = m) ▸ h⟩

theorem valid_default (n : ℕ) : Valid R n (fun p ↦ p.1 n) :=
  fun _ ↦ R.mono (R.singleton n fun _ ↦ false) fun _ h ↦ (h rfl).elim

/-- Each finite level is nonempty. -/
def standard (n : ℕ) : Space R :=
  point n (fun p ↦ p.1 n) (valid_default R n)

instance : Nontrivial (Space R) :=
  ⟨standard R 0, standard R 1, fun h ↦ Nat.zero_ne_one
    (OnePoint.coe_injective (congrArg (fun x ↦ x.val.1) h))⟩

theorem open_level (n : ℕ) : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  simpa only [image_singleton] using OnePoint.isOpenMap_coe ({n} : Set ℕ) (isOpen_discrete _)

theorem isClosed_carrier : IsClosed (carrier R) := by
  refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr ?_)
  intro x hx
  change ¬ ∀ n : ℕ, x.1 = ↑n → Valid R n x.2 at hx
  obtain ⟨n, hn⟩ := not_forall.mp hx
  obtain ⟨he, hv⟩ := not_imp.mp hn
  obtain ⟨b, hb⟩ := not_forall.mp hv
  refine ⟨_, ?_, ((open_level n).preimage continuous_fst).inter
    ((R.closed n b).isOpen_compl.preimage continuous_snd), he, hb⟩
  exact fun _ hy hy' ↦ hy.2 (hy' n hy.1 b)

instance : CompactSpace (Space R) :=
  isCompact_iff_compactSpace.mp (isClosed_carrier R).isCompact

theorem level_tendsto : Tendsto ((↑) : ℕ → OnePoint ℕ) atTop (𝓝 ∞) := by
  rw [← Nat.cofinite_eq_atTop, ← cocompact_eq_cofinite, ← coclosedCompact_eq_cocompact]
  exact OnePoint.tendsto_coe_infty

theorem uncountable_bits : Uncountable Bits := by
  rw [← not_countable_iff]
  intro h
  obtain ⟨d, hd⟩ := exists_surjective_nat Bits
  obtain ⟨n, hn⟩ := hd (fun n ↦ !(d n n))
  have he : d n n = !(d n n) := congrFun hn n
  cases h : d n n <;> simp [h] at he

private theorem splitter {φ : ℕ → ℕ} (hφ : StrictMono φ) :
    ∃ b : Bits, ∀ n, b (φ n) ≠ b (φ (n + 1)) := by
  let t : Bits := Nat.rec false (fun _ v ↦ !v)
  let b := Function.extend φ t (fun _ ↦ false)
  refine ⟨b, fun n ↦ ?_⟩
  have he (n) : b (φ n) = t n := hφ.injective.extend_apply _ _ _
  rw [he, he]
  change t n ≠ !(t n)
  cases t n <;> simp

/-- No choice through the successive finite levels has a convergent subsequence. -/
theorem not_selectivelySequentiallyPseudocompact :
    ¬ SelectivelySequentiallyPseudocompactSpace (Space R) := by
  intro h
  let U (n : ℕ) := {x : Space R | x.val.1 = ↑n}
  have ho (n) : IsOpen (U n) := (open_level n).preimage continuous_subtypeVal.fst
  obtain ⟨u, hu, x, φ, hφ, hx⟩ := h U ho (fun n ↦ ⟨standard R n, rfl⟩)
  obtain ⟨b, hb⟩ := splitter hφ
  obtain ⟨a, ha⟩ := R.misses _ fun n ↦ (u n).property n (hu n) b
  have he (n) : (u n).val.2 (b, a) = b n := by_contra (ha n)
  have ht : Continuous (fun y : Space R ↦ y.val.2 (b, a)) :=
    (continuous_apply _).comp continuous_subtypeVal.snd
  have hm := (ht.continuousAt.tendsto.comp hx).eventually
    ((isOpen_discrete _).mem_nhds (mem_singleton _))
  obtain ⟨n, hn⟩ := eventually_atTop.mp hm
  have hk (m) (h : n ≤ m) : b (φ m) = x.val.2 (b, a) :=
    (he _).symm.trans (hn m h)
  exact hb n ((hk _ le_rfl).trans (hk _ (Nat.le_succ n)).symm)

end TopologyByExample.ArrayCube
