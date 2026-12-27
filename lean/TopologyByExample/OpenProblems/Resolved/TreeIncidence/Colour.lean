/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Separation

/-!
# Countable incidence and escape from compact sets

A uniform ultrafilter on the indices has a limit in the compact space. If a
family of open sets has countable incidence, the limit misses its union.
A countable neighbourhood basis therefore witnesses simultaneous escape from
all closed sets inside the union. This gives the topological input to the
finite-colouring argument in the model of Larson and Todorčević.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.CompactHausdorff

open Set Filter Topology Order
open scoped Cardinal

local notation "I" => OrdinalCombinatorics.OmegaOne

/-- For each uniform ultrafilter there are countably many members such that each
column of the incidence relation misses one of them. -/
def Escape (T : I → Set I) : Prop :=
  ∀ D : Ultrafilter I, (∀ s ∈ D, ¬ (s : Set I).Countable) →
    ∃ U : ℕ → Set I, (∀ n, U n ∈ D) ∧ ∀ b, ∃ n, Disjoint (U n) (T b)

/-- Every family of countable columns with the escape property admits a labelling
by natural numbers with each label occurring finitely often in each column. -/
def FiniteIncidence : Prop :=
  ∀ T : I → Set I, (∀ b, (T b).Countable) → Escape T →
    ∃ h : I → ℕ, ∀ n b, {a | a ∈ T b ∧ h a = n}.Finite

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [FirstCountableTopology X] {B : Set I} {y : I → X} {U : I → Set X}

omit [T2Space X] in
/-- Compact first countable spaces give the escape property for incidences with
closed sets inside an open set of locally countable incidence. -/
theorem escape_of_compact (ho : ∀ b, IsOpen (U b))
    (hc : ∀ b, {a | a ∈ B ∧ y a ∈ U b}.Countable)
    {K : I → Set X} (hk : ∀ b, IsClosed (K b)) (hku : ∀ b, K b ⊆ ⋃ i, U i) :
    Escape fun b ↦ {a | a ∈ B ∧ y a ∈ K b} := by
  intro D hd
  rcases D.mem_or_compl_mem B with hB | hB
  · let x := (D.map y).lim
    have hlim : Tendsto y D (𝓝 x) := (D.map y).le_nhds_lim
    have hout : x ∉ ⋃ i, U i := by
      intro h
      obtain ⟨b, hb⟩ := mem_iUnion.mp h
      exact hd _ (inter_mem hB (hlim ((ho b).mem_nhds hb))) (hc b)
    obtain ⟨V, hv⟩ := (𝓝 x).exists_antitone_basis
    refine ⟨fun n ↦ y ⁻¹' V n, fun n ↦ hlim (hv.mem n), fun b ↦ ?_⟩
    have hx : x ∈ (K b)ᶜ := fun h ↦ hout (hku b h)
    obtain ⟨n, hn⟩ := hv.mem_iff.mp ((hk b).isOpen_compl.mem_nhds hx)
    exact ⟨n, disjoint_left.mpr fun _ h h' ↦ hn h h'.2⟩
  exact ⟨fun _ ↦ Bᶜ, fun _ ↦ hB, fun _ ↦ ⟨0, disjoint_left.mpr fun _ h h' ↦ h h'.1⟩⟩

omit [FirstCountableTopology X] in
private theorem exhaust {V : Set X} (ho : IsOpen V) (hs : IsSigmaCompact V) :
    ∃ K : ℕ → Set X, (∀ n, IsClosed (K n)) ∧ (∀ n, K n ⊆ V) ∧ V ⊆ ⋃ n, interior (K n) := by
  have : SigmaCompactSpace V := isSigmaCompact_iff_sigmaCompactSpace.mp hs
  have : LocallyCompactSpace V := ho.locallyCompactSpace
  let L := CompactExhaustion.choice V
  refine ⟨fun n ↦ Subtype.val '' L n,
    fun n ↦ ((L.isCompact n).image continuous_subtypeVal).isClosed,
    fun _ _ h ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨z, -, rfl⟩ := h
    exact z.property
  obtain ⟨n, hn⟩ := L.exists_mem ⟨x, hx⟩
  exact mem_iUnion.mpr ⟨n+1, interior_maximal (image_mono interior_subset)
    (ho.isOpenMap_subtypeVal _ isOpen_interior) ⟨⟨x, hx⟩, L.subset_interior_succ n hn, rfl⟩⟩

private theorem enum_pairs : ∃ e : I → I × ℕ, Function.Surjective e := by
  have hw : Cardinal.mk I = ℵ₁ := by simp
  have hl : Cardinal.mk (I × ℕ) ≤ Cardinal.mk I := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat, hw,
      Cardinal.mul_aleph0_eq Cardinal.aleph0_lt_aleph_one.le]
  obtain ⟨e⟩ := hl
  exact ⟨_, Function.invFun_surjective e.injective⟩

/-- A stationary set of indices can be thinned to a stationary set of locally
finite incidence throughout the union of the open σ-compact sets. -/
theorem stationary_locally_finite_marks (hc : FiniteIncidence)
    (hb : IsStationary B) (ho : ∀ b, IsOpen (U b)) (hs : ∀ b, IsSigmaCompact (U b))
    (ht : ∀ b, {a | a ∈ B ∧ y a ∈ U b}.Countable) :
    ∃ A ⊆ B, IsStationary A ∧ ∀ x ∈ ⋃ b, U b,
      ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ {a | a ∈ A ∧ y a ∈ V}.Finite := by
  choose L hl hsub hcov using fun b ↦ exhaust (ho b) (hs b)
  obtain ⟨e, he⟩ := enum_pairs
  let K (b : I) := L (e b).1 (e b).2
  have hku (b : I) : K b ⊆ U (e b).1 := hsub _ _
  obtain ⟨h, hh⟩ := hc (fun b ↦ {a | a ∈ B ∧ y a ∈ K b})
    (fun b ↦ (ht (e b).1).mono (by intro a ha; exact ⟨ha.1, hku b ha.2⟩))
    (escape_of_compact ho ht (K := K) (fun b ↦ hl _ _)
      fun b ↦ (hku b).trans (subset_iUnion U _))
  let C (n : ℕ) := {a | a ∈ B ∧ h a = n}
  have hcof : Order.cof I ≠ ℵ₀ := by rw [RudinDowker.cof_index 0]; simp
  obtain ⟨n, hn⟩ := (isStationary_iUnion_iff_of_countable (f := C) hcof).mp
    (hb.mono fun a ha ↦ mem_iUnion.mpr ⟨h a, ha, rfl⟩)
  refine ⟨C n, fun _ ha ↦ ha.1, hn, fun x hx ↦ ?_⟩
  obtain ⟨b, hb⟩ := mem_iUnion.mp hx
  obtain ⟨m, hm⟩ := mem_iUnion.mp (hcov b hb)
  obtain ⟨i, hi⟩ := he (b, m)
  refine ⟨interior (K i), isOpen_interior, by simpa only [K, hi] using hm, (hh n i).subset ?_⟩
  exact fun _ ha ↦ ⟨⟨ha.1.1, interior_subset ha.2⟩, ha.1.2⟩

end TopologyByExample.CompactHausdorff
