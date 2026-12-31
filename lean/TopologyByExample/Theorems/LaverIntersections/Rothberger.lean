/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HurewiczSelection
public import TopologyByExample.Theorems.SchreierSelectors
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.HurewiczGroupable

/-!
# Rothberger spaces under the selection principles for Schreier sets

Given a large indexed cover, apply the principles to the family of subfamilies
which cover some point only finitely often. This produces countably many
infinite subfamilies such that each point belongs to almost every member of
one of them. For simultaneous refinements of initial segments of a sequence
of covers this gives the Hurewicz property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section


namespace TopologyByExample.Schreier

open Set Filter CoverGames SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

private theorem once [Nonempty X] (hr : Wins .point .one .sequence X)
    (U : ℕ → ℕ → Set X) (A : ℕ → Set ℕ) (ho : ∀ i j, IsOpen (U i j))
    (hc : ∀ i x, ∃ j ∈ A i, x ∈ U i j) :
    ∃ g : ℕ → ℕ, (∀ i, g i ∈ A i) ∧ ∀ x, ∃ i, x ∈ U i (g i) := by
  let V (n : ℕ) := U n '' A n
  have hl (n) : Legal .point (V n) := by
    obtain ⟨j, hj, -⟩ := hc n (Classical.arbitrary X)
    refine ⟨⟨_, mem_image_of_mem _ hj⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ ⟨i, -, rfl⟩
      exact ho n i
    rintro _ ⟨x, rfl⟩
    obtain ⟨i, hi, hx⟩ := hc n x
    exact ⟨_, mem_image_of_mem _ hi, singleton_subset_iff.mpr hx⟩
  obtain ⟨R, -, hR⟩ := hr.out
  obtain ⟨hr', hv⟩ := hR V hl
  choose u hu using fun n ↦ (hr' n).2
  choose g hg he using fun n ↦ (hr' n).1 (show u n ∈ R V n by rw [hu]; exact rfl)
  refine ⟨g, hg, fun x ↦ ?_⟩
  obtain ⟨v, hv, hx⟩ := hv {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  rw [hu, mem_singleton_iff] at hn
  exact ⟨n, (he n).symm ▸ hn ▸ hx rfl⟩

private theorem often [Nonempty X] (hr : Wins .point .one .sequence X)
    (U : ℕ → ℕ → Set X) (A : ℕ → Set ℕ) (ho : ∀ i j, IsOpen (U i j))
    (hc : ∀ i x, ∃ j ∈ A i, x ∈ U i j) :
    ∃ g : ℕ → ℕ, (∀ i, g i ∈ A i) ∧ ∀ x m, ∃ i ≥ m, x ∈ U i (g i) := by
  choose g hg ht using fun n ↦ once hr (U ∘ Nat.pair n) (A ∘ Nat.pair n)
    (fun _ ↦ ho _) (fun _ ↦ hc _)
  refine ⟨fun i ↦ g i.unpair.1 i.unpair.2, fun i ↦ ?_, fun x m ↦ ?_⟩
  · simpa only [Function.comp_apply, Nat.pair_unpair] using hg i.unpair.1 i.unpair.2
  obtain ⟨i, hi⟩ := ht m x
  exact ⟨Nat.pair m i, Nat.left_le_pair _ _, by
    simpa only [Nat.unpair_pair, Function.comp_apply] using hi⟩

private theorem tests [Nonempty X] (hp : Principles) (hr : Wins .point .one .sequence X)
    (V : ℕ → Set X) (ho : ∀ i, IsOpen (V i))
    (hc : ∀ x m, ∃ i ≥ m, x ∈ V i) :
    ∃ A : ℕ → Set ℕ, (∀ i, (A i).Infinite) ∧
      ∀ x, ∃ i, {j ∈ A i | x ∉ V j}.Finite := by
  let J := {B : Set ℕ | ∃ x, {j ∈ B | x ∈ V j}.Finite}
  have hs : Selects J := by
    intro A ha
    let W (i : ℕ) := A i ∩ Ici i
    obtain ⟨g, hg, ht⟩ := often hr (fun _ ↦ V) W (fun _ ↦ ho) fun i x ↦ by
      have hi : {j ∈ A i | x ∈ V j}.Infinite := fun hf ↦ ha i ⟨x, hf⟩
      obtain ⟨j, ⟨hj, hx⟩, hj'⟩ := hi.exists_gt i
      exact ⟨j, ⟨hj, hj'.le⟩, hx⟩
    refine ⟨g, fun i ↦ (hg i).1, ?_⟩
    rintro ⟨x, hx⟩
    obtain ⟨m, hm⟩ := hx.bddAbove
    obtain ⟨i, hi, hxi⟩ := ht x (m + 1)
    exact (Nat.not_succ_le_self m) (hi.trans ((hg i).2.trans (hm ⟨mem_range_self i, hxi⟩)))
  have hn : univ ∉ J := by
    rintro ⟨x, hx⟩
    obtain ⟨m, hm⟩ := hx.bddAbove
    obtain ⟨i, hi, hxi⟩ := hc x (m + 1)
    exact (Nat.not_succ_le_self m) (hi.trans (hm ⟨mem_univ i, hxi⟩))
  have ht := hp.not_hitting hs hn (by
    rintro B ⟨x, hx⟩ F hf A ha
    exact ⟨x, (hx.union hf).subset fun j hj ↦ (ha hj.1).imp_left fun h ↦ ⟨h, hj.2⟩⟩)
  unfold Alpha.OmegaHitting at ht
  push Not at ht
  obtain ⟨A, ha, he⟩ := ht
  refine ⟨A, ha, fun x ↦ ?_⟩
  exact he {j | x ∉ V j} ⟨x, finite_empty.subset fun _ h ↦ (h.1 h.2).elim⟩

/-- Under the selection principles for Schreier sets, Rothberger implies Hurewicz. -/
theorem Principles.hurewicz (hp : Principles) (hr : Wins .point .one .sequence X) :
    Hurewicz X := by
  refine hurewicz_iff_lindelof_boundedCovers.mpr ⟨menger_lindelof hr.finite, ?_⟩
  intro U ho hc
  cases isEmpty_or_nonempty X with
  | inl _ => exact ⟨fun _ ↦ 0, isEmptyElim⟩
  | inr _ =>
    let V (n j : ℕ) := ⋂ i ∈ Iic n, ⋃ k ∈ Iic j, U i k
    have hv {n j x} : x ∈ V n j ↔ ∀ i ≤ n, ∃ k ≤ j, x ∈ U i k := by
      simp only [V, mem_iInter₂, mem_iUnion₂, mem_Iic, exists_prop]
    obtain ⟨g, -, hg⟩ := often hr V (fun _ ↦ univ) (fun n j ↦
      (finite_Iic n).isOpen_biInter fun i _ ↦ isOpen_biUnion fun k _ ↦ ho i k) fun n x ↦ by
        choose k hk using fun i ↦ hc i x
        obtain ⟨j, hj⟩ := ((finite_Iic n).image k).bddAbove
        exact ⟨j, mem_univ _, hv.mpr fun i hi ↦ ⟨_, hj (mem_image_of_mem _ hi), hk i⟩⟩
    obtain ⟨A, ha, ht⟩ := tests hp hr (fun n ↦ V n (g n))
      (fun n ↦ (finite_Iic n).isOpen_biInter fun i _ ↦ isOpen_biUnion fun k _ ↦ ho i k) hg
    choose r hr' he using fun i n ↦ (ha i).exists_gt n
    refine ⟨fun n ↦ (Finset.range (n + 1)).sup fun j ↦ g (r j n), fun x ↦ ?_⟩
    obtain ⟨i, hi⟩ := ht x
    obtain ⟨m, hm⟩ := hi.bddAbove
    filter_upwards [eventually_ge_atTop i, eventually_ge_atTop m] with n hn hn'
    have hx : x ∈ V (r i n) (g (r i n)) := by
      by_contra h
      exact (hn'.trans_lt (he i n)).not_ge (hm ⟨hr' i n, h⟩)
    obtain ⟨k, hk, hxk⟩ := hv.mp hx n (he i n).le
    exact ⟨k, hk.trans (Finset.le_sup (f := fun j ↦ g (r j n))
      (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))), hxk⟩

end TopologyByExample.Schreier
