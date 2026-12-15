/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Order.Filter.CountablyGenerated
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Algebra.FilterBasis
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A countable Boolean group whose topology is given by a free ultrafilter

Let `𝓤` be a free ultrafilter on `ℕ` and let `G` be the Boolean group of finitely supported
functions `ℕ → ZMod 2`. For `A ∈ 𝓤` the elements supported in `A` form a subgroup `H A`, and these
subgroups form a basis of neighbourhoods of the identity for a group topology on `G`.

The group `G` is countable and Hausdorff, it is not discrete, and it has no injective convergent
sequence: if `g n → 1` with `g` injective, the largest element of the support of `g n` pushes the
cofinite filter forward onto `𝓤`, which would make the free ultrafilter `𝓤` countably generated.

The construction is standard; nothing here is claimed as new.

## Main results

* `CountableUltrafilterGroup`: the group, with its topology.
* `CountableUltrafilterGroup.admitsTopologicalGroupStructure`, `countable`, `t2Space`,
  `not_discreteTopology`, `not_hasNontrivialConvergentSequence`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Filter Set Topology

namespace TopologyByExample

/-- A free ultrafilter on `ℕ` is not countably generated. -/
theorem not_isCountablyGenerated_hyperfilter_nat :
    ¬ (hyperfilter ℕ : Filter ℕ).IsCountablyGenerated := by
  intro hcg
  obtain ⟨u, hu⟩ := exists_antitone_basis (hyperfilter ℕ : Filter ℕ)
  have hinf : ∀ k, (u k).Infinite := fun k hfin ↦
    notMem_hyperfilter_of_finite hfin (hu.mem k)
  -- a strictly increasing sequence with `a k ∈ u k`
  let a : ℕ → ℕ := fun k ↦ Nat.rec (hinf 0).nonempty.some
    (fun k ak ↦ ((hinf (k + 1)).exists_gt ak).choose) k
  have ha_mem : ∀ k, a k ∈ u k := by
    intro k
    cases k with
    | zero => exact (hinf 0).nonempty.some_mem
    | succ k => exact ((hinf (k + 1)).exists_gt (a k)).choose_spec.1
  have ha_lt : ∀ k, a k < a (k + 1) := fun k ↦
    ((hinf (k + 1)).exists_gt (a k)).choose_spec.2
  have ha_mono : StrictMono a := strictMono_nat_of_lt_succ ha_lt
  have ha_basis : ∀ k j, k ≤ j → a j ∈ u k := fun k j hkj ↦
    (hu.antitone hkj) (ha_mem j)
  let B : Set ℕ := a '' {j | Even j}
  have hB : ∀ s ∈ (hyperfilter ℕ : Filter ℕ),
      (∃ j, Even j ∧ a j ∈ s) ∧ ∃ j, ¬Even j ∧ a j ∈ s := by
    intro s hs
    obtain ⟨k, -, hk⟩ := hu.toHasBasis.mem_iff.1 hs
    refine ⟨⟨2 * k, even_two_mul k, hk (ha_basis k (2 * k) (by omega))⟩,
      ⟨2 * k + 1, fun ⟨r, hr⟩ ↦ by omega, hk (ha_basis k (2 * k + 1) (by omega))⟩⟩
  rcases (hyperfilter ℕ).mem_or_compl_mem B with h | h
  · obtain ⟨j, hj, hjB⟩ := (hB B h).2
    obtain ⟨i, hi, hij⟩ := hjB
    exact hj (ha_mono.injective hij ▸ hi)
  · obtain ⟨j, hj, hjB⟩ := (hB _ h).1
    exact hjB ⟨j, hj, rfl⟩

/-- The Boolean group of finitely supported functions `ℕ → ZMod 2`, written multiplicatively. -/
def CountableUltrafilterGroup : Type := Multiplicative (ℕ →₀ ZMod 2)

namespace CountableUltrafilterGroup

instance : CommGroup CountableUltrafilterGroup :=
  inferInstanceAs (CommGroup (Multiplicative (ℕ →₀ ZMod 2)))

instance countable : Countable CountableUltrafilterGroup :=
  inferInstanceAs (Countable (ℕ →₀ ZMod 2))

/-- The support of an element, as a set of natural numbers. -/
def supp (x : CountableUltrafilterGroup) : Finset ℕ := (Multiplicative.toAdd x).support

theorem supp_mul_subset (x y : CountableUltrafilterGroup) : supp (x * y) ⊆ supp x ∪ supp y := by
  change (Multiplicative.toAdd x + Multiplicative.toAdd y).support ⊆ _
  exact Finsupp.support_add

theorem supp_inv (x : CountableUltrafilterGroup) : supp x⁻¹ = supp x := by
  change (-Multiplicative.toAdd x).support = _
  exact Finsupp.support_neg _

theorem supp_eq_empty {x : CountableUltrafilterGroup} : supp x = ∅ ↔ x = 1 := by
  change (Multiplicative.toAdd x).support = ∅ ↔ _
  rw [Finsupp.support_eq_empty]
  exact toAdd_eq_zero

/-- The subgroup of elements supported in `A`. -/
def H (A : Set ℕ) : Set CountableUltrafilterGroup := {x | (supp x : Set ℕ) ⊆ A}

/-- The neighbourhood basis of the identity: the subgroups `H A` for `A` in a free ultrafilter. -/
@[instance_reducible]
def basis : GroupFilterBasis CountableUltrafilterGroup :=
  groupFilterBasisOfComm (H '' (hyperfilter ℕ : Filter ℕ).sets)
    ⟨H univ, univ, univ_mem, rfl⟩
    (by
      rintro _ _ ⟨A, hA, rfl⟩ ⟨B, hB, rfl⟩
      exact ⟨H (A ∩ B), ⟨A ∩ B, inter_mem hA hB, rfl⟩,
        fun x hx ↦ ⟨fun i hi ↦ (hx hi).1, fun i hi ↦ (hx hi).2⟩⟩)
    (by
      rintro _ ⟨A, -, rfl⟩
      simp [H, supp_eq_empty.2 rfl])
    (by
      rintro _ ⟨A, hA, rfl⟩
      refine ⟨H A, ⟨A, hA, rfl⟩, ?_⟩
      rintro _ ⟨x, hx, y, hy, rfl⟩ i hi
      rcases Finset.mem_union.1 (supp_mul_subset x y hi) with h | h
      exacts [hx h, hy h])
    (by
      rintro _ ⟨A, hA, rfl⟩
      refine ⟨H A, ⟨A, hA, rfl⟩, fun x hx ↦ ?_⟩
      change (supp x⁻¹ : Set ℕ) ⊆ A
      rw [supp_inv]
      exact hx)

instance : TopologicalSpace CountableUltrafilterGroup := basis.topology

instance : IsTopologicalGroup CountableUltrafilterGroup := basis.isTopologicalGroup

theorem admitsTopologicalGroupStructure :
    AdmitsTopologicalGroupStructure CountableUltrafilterGroup :=
  ⟨⟨inferInstance, inferInstance⟩⟩

theorem hasBasis_nhds_one :
    (𝓝 (1 : CountableUltrafilterGroup)).HasBasis (fun A ↦ A ∈ hyperfilter ℕ) H := by
  have := basis.nhds_one_hasBasis
  refine ⟨fun s ↦ ?_⟩
  rw [this.mem_iff]
  constructor
  · rintro ⟨_, ⟨A, hA, rfl⟩, hs⟩
    exact ⟨A, hA, hs⟩
  · rintro ⟨A, hA, hs⟩
    exact ⟨H A, ⟨A, hA, rfl⟩, hs⟩

theorem t2Space : T2Space CountableUltrafilterGroup := by
  rw [basis.t2Space_iff_sInter_subset rfl]
  intro x hx
  by_contra hne
  have hA : ((supp x : Set ℕ))ᶜ ∈ hyperfilter ℕ :=
    compl_mem_hyperfilter_of_finite (supp x).finite_toSet
  obtain ⟨i, hi⟩ : (supp x).Nonempty :=
    Finset.nonempty_of_ne_empty (fun h ↦ hne (supp_eq_empty.1 h))
  exact (hx _ ⟨_, hA, rfl⟩ hi) hi

theorem not_discreteTopology : ¬ DiscreteTopology CountableUltrafilterGroup := by
  intro hd
  obtain ⟨A, hA, hsub⟩ := hasBasis_nhds_one.mem_iff.1
    (isOpen_discrete ({1} : Set CountableUltrafilterGroup) |>.mem_nhds rfl)
  obtain ⟨a, ha⟩ := (hyperfilter ℕ).nonempty_of_mem hA
  let x : CountableUltrafilterGroup := Multiplicative.ofAdd (Finsupp.single a 1)
  have hx : x ∈ H A := by
    intro i hi
    have : i ∈ (Finsupp.single a (1 : ZMod 2)).support := hi
    rw [Finsupp.mem_support_single] at this
    exact this.1 ▸ ha
  have h1 := hsub hx
  have : (Finsupp.single a (1 : ZMod 2)) = 0 := congrArg Multiplicative.toAdd h1
  exact one_ne_zero (Finsupp.single_eq_zero.1 this)

theorem not_hasNontrivialConvergentSequence :
    ¬ HasNontrivialConvergentSequence CountableUltrafilterGroup := by
  rintro ⟨g, x, hg, hgx⟩
  -- translate the sequence to the identity
  let f : ℕ → CountableUltrafilterGroup := fun n ↦ x⁻¹ * g n
  have hf : Tendsto f atTop (𝓝 1) := by
    have := (tendsto_const_nhds (x := x⁻¹)).mul hgx
    simpa [f] using this
  have hfi : Function.Injective f := fun m n h ↦ hg (mul_left_cancel h)
  have hne : ∀ᶠ n in atTop, f n ≠ 1 := by
    have hfin : {n | f n = 1}.Finite :=
      Set.Subsingleton.finite fun m hm n hn ↦ hfi (hm.trans hn.symm)
    rw [← Nat.cofinite_eq_atTop]
    exact hfin.eventually_cofinite_notMem
  let m : ℕ → ℕ := fun n ↦ (supp (f n)).sup id
  have hle : map m atTop ≤ (hyperfilter ℕ : Filter ℕ) := by
    intro A hA
    rw [mem_map]
    filter_upwards [hf (hasBasis_nhds_one.mem_of_mem hA), hne] with n hn hn1
    obtain ⟨i, hi, hsup⟩ := Finset.exists_mem_eq_sup (supp (f n))
      (Finset.nonempty_of_ne_empty fun h ↦ hn1 (supp_eq_empty.1 h)) id
    change m n ∈ A
    simp only [m, hsup, id]
    exact hn hi
  have heq := (hyperfilter ℕ).unique hle
  apply not_isCountablyGenerated_hyperfilter_nat
  rw [← heq]
  infer_instance

end CountableUltrafilterGroup

end TopologyByExample
