/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Order

/-!
# Upper bounds for mutually T₁-complementary topologies

Record a non-cofinite open set for one bound. For another, use the traces
of neighbourhoods at an accumulation point of a fixed countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Cardinal Topology Filter Set

namespace TopologyByExample.Watson

variable {X I : Type}

/-- Members have discrete joint topology in pairs and only the cofinite topology
in common. The order on topologies is the reverse of inclusion of opens. -/
def Complementary (t : I → TopologicalSpace X) : Prop :=
  (∀ i, @T1Space X (t i)) ∧
  ∀ i j, i ≠ j → t i ⊓ t j = ⊥ ∧
    ∀ U : Set X, (@IsOpen X (t i ⊔ t j) U ↔ U = ∅ ∨ Uᶜ.Finite)

variable {t : I → TopologicalSpace X}

/-- In a discrete joint topology any point is isolated by two neighbourhoods. -/
theorem pair_nhds {s r : TopologicalSpace X} (h : s ⊓ r = ⊥) (x : X) :
    ∃ U ∈ @nhds X s x, ∃ V ∈ @nhds X r x, {x} = U ∩ V := by
  rw [← Filter.mem_inf_iff, ← nhds_inf, h]
  rw [@nhds_discrete X ⊥ (discreteTopology_bot X)]
  exact mem_pure.mpr rfl

private theorem cofinite_nhds {s : TopologicalSpace X}
    (h : ∀ U : Set X, @IsOpen X s U → U ≠ ∅ → Uᶜ.Finite)
    {x : X} {V : Set X} (hv : V ∈ @nhds X s x) : Vᶜ.Finite := by
  let : TopologicalSpace X := s
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
  exact (h U ho (nonempty_of_mem hx).ne_empty).subset (compl_subset_compl.mpr hu)

/-- A family on an infinite set has size at most the size of its power set. -/
theorem Complementary.power_bound [Infinite X] (h : Complementary t) : #I ≤ 2 ^ #X := by
  classical
  have pick (i : I) : ∃ U : Set X, @IsOpen X (t i) U ∧
      (U = ∅ ∧ (∀ V, @IsOpen X (t i) V → V ≠ ∅ → Vᶜ.Finite) ∨
       U ≠ ∅ ∧ Uᶜ.Infinite) := by
    by_cases hi : ∀ V : Set X, @IsOpen X (t i) V → V ≠ ∅ → Vᶜ.Finite
    · exact ⟨∅, @isOpen_empty _ (t i), Or.inl ⟨rfl, hi⟩⟩
    push Not at hi
    obtain ⟨V, hv, hn, hf⟩ := hi
    exact ⟨V, hv, Or.inr ⟨hn.ne_empty, hf⟩⟩
  choose U hU htag using pick
  suffices Function.Injective U by rw [← mk_set]; exact mk_le_of_injective this
  intro i j he
  by_contra hne
  obtain ⟨hd, ho⟩ := h.2 i j hne
  have hcommon := (ho (U i)).mp ⟨hU i, he.symm ▸ hU j⟩
  have hem : U i = ∅ := by
    rcases htag i with ⟨h₀, _⟩ | ⟨hn, hf⟩
    · exact h₀
    · exact (hf (hcommon.resolve_left hn)).elim
  have hi := (htag i).resolve_right fun e ↦ e.1 hem
  have hj := (htag j).resolve_right fun e ↦ e.1 (he ▸ hem)
  obtain ⟨x⟩ := ‹Infinite X›.nonempty
  obtain ⟨V, hv, W, hw, heq⟩ := pair_nhds hd x
  apply (finite_singleton x).infinite_compl
  rw [heq, compl_inter]
  exact (cofinite_nhds hi.2 hv).union (cofinite_nhds hj.2 hw)

/-- A code for neighbourhood traces on a fixed countable set. -/
def trace (s : TopologicalSpace X) (f : ℕ → X) (x : X) : Set (Set ℕ) :=
  {A | ∃ U ∈ @nhds X s x, f ⁻¹' U = A}

/-- Equal traces at a common adherence point outside the test set preclude a discrete join. -/
theorem trace_ne {s r : TopologicalSpace X} (hd : s ⊓ r = ⊥)
    {f : ℕ → X} {x : X} (hx : x ∉ range f) (hc : x ∈ @closure X s (range f)) :
    trace s f x ≠ trace r f x := by
  intro he
  obtain ⟨U, hu, V, hv, hmeet⟩ := pair_nhds hd x
  have hV : f ⁻¹' V ∈ trace s f x := he.symm ▸ (show f ⁻¹' V ∈ trace r f x from ⟨V, hv, rfl⟩)
  obtain ⟨W, hw, hwv⟩ := hV
  let : TopologicalSpace X := s
  obtain ⟨_, ⟨hu', hw'⟩, n, rfl⟩ := mem_closure_iff_nhds.mp hc _ (inter_mem hu hw)
  have hv' : n ∈ f ⁻¹' V := hwv ▸ (show n ∈ f ⁻¹' W from hw')
  exact hx ⟨n, show f n ∈ ({x} : Set X) by rw [hmeet]; exact ⟨hu', hv'⟩⟩

/-- Recording a point and the traces at that point bounds every family by
the larger of the ground set size and the power set of the continuum. -/
theorem Complementary.trace_bound [Infinite X] (h : Complementary t) :
    #I ≤ max #X (2 ^ 𝔠) := by
  classical
  let e := Infinite.natEmbedding X
  let f : ℕ → X := fun n ↦ e (n + 1)
  have hinf : (range f).Infinite :=
    infinite_range_of_injective (e.injective.comp Nat.succ_injective)
  have hp : (range f)ᶜ.Nonempty := by
    refine ⟨e 0, ?_⟩
    rintro ⟨n, hn⟩
    exact Nat.succ_ne_zero n (e.injective hn)
  have pick (i : I) : ∃ x, (x ∈ range f ∧ @IsOpen X (t i) (range f)ᶜ) ∨
      (x ∉ range f ∧ x ∈ @closure X (t i) (range f)) := by
    let : TopologicalSpace X := t i
    by_cases hc : IsClosed (range f)
    · exact ⟨f 0, Or.inl ⟨mem_range_self _, hc.isOpen_compl⟩⟩
    have hns : ¬ closure (range f) ⊆ range f := fun a ↦ hc (isClosed_of_closure_subset a)
    obtain ⟨x, ha, hb⟩ := not_subset.mp hns
    exact ⟨x, Or.inr ⟨hb, ha⟩⟩
  choose x hx using pick
  let code (i : I) := (x i, trace (t i) f (x i))
  have hi : Function.Injective code := by
    intro i j he
    by_contra hn
    obtain ⟨hd, ho⟩ := h.2 i j hn
    obtain ⟨heq, htr⟩ := Prod.mk.inj he
    rw [← heq] at htr
    rcases hx i with ⟨hm, hc⟩ | ⟨hm, hc⟩
    · have hj := (hx j).resolve_right fun a ↦ a.1 (heq ▸ hm)
      have hf := ((ho (range f)ᶜ).mp ⟨hc, hj.2⟩).resolve_left hp.ne_empty
      exact hinf (compl_compl (range f) ▸ hf)
    · exact trace_ne hd hm hc htr
  apply (mk_le_of_injective hi).trans
  rw [mk_prod, lift_id, lift_id, mk_set, mk_set, mk_nat, two_power_aleph0]
  exact mul_le_max_of_aleph0_le_left (aleph0_le_mk X)

end TopologyByExample.Watson
