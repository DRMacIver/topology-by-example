/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SemiProximal.Game
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic

/-!
# Countable products of semi-proximal spaces

For the kth row choose a sequence approximating the first k + 1
coordinates. Successive selections thin the rows one coordinate at a
time, preserving all previous convergence properties and making every
choice from sufficiently late rows good in the new coordinate. A final
diagonal selection gives convergence in the entire product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.OpenProblems.Resolved.SemiProximal

open QagtPartQ2

variable {X : ℕ → Type} [∀ i, TopologicalSpace (X i)]

private def Rows (p : ∀ i, X i) (S : ℕ → Set (∀ i, X i)) : Prop :=
  ∀ k, ∃ a : ℕ → (∀ i, X i), (∀ j, a j ∈ S k) ∧
    ∀ i ≤ k, Tendsto (fun j ↦ a j i) atTop (𝓝 (p i))

private theorem start (hf : ∀ F : Finset ℕ, FrechetUrysohnSpace (∀ i : F, X i.val))
    {A : Set (∀ i, X i)} {p : ∀ i, X i} (hp : p ∈ closure A) :
    Rows p (fun _ ↦ A) := by
  intro k
  let F := Finset.range (k + 1)
  let f (z : ∀ i, X i) (i : F) := z i.val
  have : FrechetUrysohnSpace (∀ i : F, X i.val) := hf F
  have hc : Continuous f := continuous_pi fun i ↦ continuous_apply _
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp (mem_closure_image hc.continuousAt hp)
  choose a ha he using hu
  refine ⟨a, ha, fun i hi ↦ ?_⟩
  let b : F := ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le hi)⟩
  exact (((continuous_apply b).tendsto _).comp ht).congr fun j ↦
    congrFun (he j).symm b

private theorem thin {p : ∀ i, X i} (i : ℕ) (hs : Selects (X i))
    (S : {S // Rows p S}) :
    ∃ T : {T // Rows p T}, T.val ≤ S.val ∧
      ∀ U ∈ 𝓝 (p i), ∀ᶠ k in atTop, ∀ z ∈ T.val k, z i ∈ U := by
  choose a ha ht using S.property
  let E (k j : ℕ) := if i ≤ k then (fun n ↦ a k n i) '' Ici j else {p i}
  have hE (k j) : p i ∈ closure (E k j) := by
    unfold E
    split
    · rename_i hik
      refine isClosed_closure.mem_of_tendsto (ht k i hik) ?_
      filter_upwards [eventually_ge_atTop j] with n hn
      exact subset_closure ⟨n, hn, rfl⟩
    · exact subset_closure (mem_singleton _)
  obtain ⟨b, hb, hb'⟩ := hs (p i) (fun n ↦ E n.unpair.1 n.unpair.2)
    fun n ↦ hE _ _
  have pick (k j : ℕ) : ∃ n, j ≤ n ∧ (i ≤ k → a k n i = b (Nat.pair k j)) := by
    by_cases h : i ≤ k
    · have hm := hb (Nat.pair k j)
      simp only [Nat.unpair_pair, E, h, ite_true] at hm
      obtain ⟨n, hn, he⟩ := hm
      exact ⟨n, hn, fun _ ↦ he⟩
    exact ⟨j, le_rfl, fun h' ↦ (h h').elim⟩
  choose u hu he using pick
  let T (k) := range (a k ∘ u k)
  have hr : Rows p T := by
    refine fun k ↦ ⟨a k ∘ u k, fun _ ↦ mem_range_self _, fun l hl ↦ ?_⟩
    exact (ht k l hl).comp (tendsto_atTop_mono (hu k) tendsto_id)
  refine ⟨⟨T, hr⟩, fun k ↦ ?_, fun U hU ↦ ?_⟩
  · rintro _ ⟨j, rfl⟩
    exact ha k _
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hb'.eventually_mem hU)
  filter_upwards [eventually_ge_atTop i, eventually_ge_atTop N] with k hi hk
  rintro _ ⟨j, rfl⟩
  rw [comp_apply, he k j hi]
  exact hN _ (hk.trans (Nat.left_le_pair k j))

/-- The Fréchet property of all finite subproducts extends to the whole product
if each factor admits convergent selections. -/
public theorem countable_product (hs : ∀ i, Selects (X i))
    (hf : ∀ F : Finset ℕ, FrechetUrysohnSpace (∀ i : F, X i.val)) :
    FrechetUrysohnSpace (∀ i, X i) := by
  constructor
  intro A p hp
  choose step hstep hlim using fun i ↦ thin (p := p) i (hs i)
  let T : ℕ → {S // Rows p S} := Nat.rec ⟨fun _ ↦ A, start hf hp⟩ step
  have hT : Antitone (fun n ↦ (T n).val) :=
    antitone_nat_of_succ_le fun n ↦ hstep n (T n)
  choose a ha _ using fun k ↦ (T k).property k
  refine ⟨fun k ↦ a k 0, fun k ↦ hT (Nat.zero_le k) k (ha k 0), tendsto_pi_nhds.mpr ?_⟩
  intro i U hu
  change ∀ᶠ k in atTop, a k 0 i ∈ U
  filter_upwards [eventually_ge_atTop (i + 1), hlim i (T i) U hu] with k hk h
  exact h _ (hT hk k (ha k 0))

/-- TBE-OP-4357. -/
public theorem op4357 : NyikosCountableProductSemiProximalFiniteFrechet :=
  fun _ _ hs hf ↦ countable_product (fun i ↦ selects (hs i)) hf

/-- TBE-OP-4358. -/
public theorem op4358 : NyikosCountableProductSemiProximalFrechet := by
  intro X _ hs
  refine countable_product (fun i ↦ ?_) fun F ↦ (selects (hs F)).frechet
  let F : Finset ℕ := {i}
  let _ : Unique (↥F) :=
    ⟨⟨⟨i, Finset.mem_singleton_self i⟩⟩, fun j ↦ Subtype.ext (Finset.mem_singleton.mp j.property)⟩
  exact (selects (hs F)).homeomorph (Homeomorph.piUnique (fun j : F ↦ X j.val))

end TopologyByExample.OpenProblems.Resolved.SemiProximal
