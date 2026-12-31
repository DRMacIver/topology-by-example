/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Resolved.ProfileUltraLimits
import TopologyByExample.OpenProblems.Resolved.ProfileCommutator
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Continuous bijections from closed subgroups of countably compact products

The restricted direct product of countably many copies of the symmetric
group on three letters refutes TBE-OP-3968. A continuous bijective
homomorphism from a closed subgroup of a product of countably compact
groups would force the partial products of a nonidentity coordinate
commutator to converge in the restricted direct product.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.TailCommutators


open RecentProgress2

theorem ulam {X : Type} [Countable X] [Nonempty X] : IsUlamNonMeasurable X := by
  intro u hu
  obtain ⟨f, hf⟩ := exists_surjective_nat X
  obtain ⟨x, hx⟩ : ∃ x : X, {x} ∈ u := by
    by_contra! h
    have h' := hu (fun n => {f n}ᶜ) (fun _ => Ultrafilter.compl_mem_iff_notMem.mpr (h _))
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem h'
    obtain ⟨n, rfl⟩ := hf x
    exact mem_iInter.mp hx n rfl
  refine ⟨x, ?_⟩
  ext A
  rw [Ultrafilter.mem_pure]
  constructor
  · intro ha
    obtain ⟨y, hy, e⟩ := Filter.nonempty_of_mem (inter_mem ha hx)
    exact (show y = x from e) ▸ hy
  exact fun h => mem_of_superset hx (singleton_subset_iff.mpr h)

theorem countable_restricted (A : Type) [Group A] [Finite A] : Countable (restricted A) := by
  let f (n : ℕ) (v : Fin n → A) (i : ℕ) : A := if h : i < n then v ⟨i,h⟩ else 1
  have hs : (restricted A : Set (ℕ → A)) ⊆ ⋃ n, range (f n) := by
    intro x hx
    obtain ⟨n, hn⟩ := eventually_atTop.mp (show ∀ᶠ i in atTop, x i = 1 from hx)
    refine mem_iUnion.mpr ⟨n, (fun i => x i.val), ?_⟩
    funext i
    by_cases hi : i < n
    · simp [f, hi]
    simp [f, hi, hn i (le_of_not_gt hi)]
  exact ((countable_iUnion fun n => countable_range (f n)).mono hs).to_subtype

variable {A : Type} [Group A] [TopologicalSpace A] [T2Space A]

theorem no_limit (a b : A) (hab : comm a b ≠ 1)
    (x : restricted A) (h : Tendsto (partials a b) atTop (𝓝 x)) : False := by
  obtain ⟨i, hi⟩ := x.property.exists
  have ht : Tendsto (fun n => (partials a b n).val i) atTop (𝓝 (x.val i)) :=
    ((continuous_apply i).comp continuous_subtypeVal).continuousAt.tendsto.comp h
  have ht' : Tendsto (fun n => (partials a b n).val i) atTop (𝓝 (comm a b)) :=
    tendsto_nhds_of_eventually_eq ((eventually_gt_atTop i).mono fun _ hn => by simp [partials, hn])
  exact hab ((tendsto_nhds_unique ht' ht).trans hi)

theorem impossible (a b : A) (hab : comm a b ≠ 1)
    {ι : Type} (K : ι → Type) [∀ i, Group (K i)] [∀ i, TopologicalSpace (K i)]
    (H : Subgroup (∀ i, K i)) (φ : H →* restricted A)
    (hk : ∀ i, IsTopologicalGroup (K i) ∧ T2Space (K i) ∧ CountablyCompactSpace (K i))
    (hh : IsClosed (H : Set (∀ i, K i))) (hc : Continuous φ) (hb : Bijective φ) : False := by
  let e := (MulEquiv.ofBijective φ hb).symm
  let s := e ∘ partials a b
  have he (i) : ∃ z : K i, Tendsto (fun n => (s n).val i) atTop (𝓝 z) := by
    have := (hk i).1
    have := (hk i).2.2
    exact partials_converge (((Pi.evalMonoidHom K i).comp H.subtype).comp e.toMonoidHom) a b
  choose z hz using he
  have ht : Tendsto (fun n => (s n).val) atTop (𝓝 z) := tendsto_pi_nhds.mpr hz
  have hm : z ∈ H := hh.mem_of_tendsto ht (Eventually.of_forall fun n => (s n).property)
  have ht' : Tendsto s atTop (𝓝 (⟨z,hm⟩ : H)) := IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr ht
  have hs : φ ∘ s = partials a b := funext fun n => (MulEquiv.ofBijective φ hb).apply_symm_apply _
  exact no_limit a b hab _ (hs ▸ ((hc.tendsto _).comp ht'))

/-- The obstruction to TBE-OP-3968 already occurs on a countable group. -/
public theorem op3968 : ¬ TkachenkoMaPrecompactGroupImageClosedSubgroupProductCC := by
  intro h
  let A := Equiv.Perm (Fin 3)
  let : TopologicalSpace A := ⊥
  have : DiscreteTopology A := ⟨rfl⟩
  let a : A := Equiv.swap 0 1
  let b : A := Equiv.swap 1 2
  have hab : comm a b ≠ 1 := by
    intro e
    have he := congrArg (fun g : A => g 0) e
    revert he
    decide
  have := countable_restricted A
  obtain ⟨ι, K, _, _, H, φ, hk, hh, hc, hb⟩ :=
    h (restricted A) inferInstance inferInstance (UltraWords.precompact _) ulam
  exact impossible a b hab K H φ hk hh hc hb

assert_standard_axioms op3968

end TopologyByExample.OpenProblems.Resolved.TailCommutators
