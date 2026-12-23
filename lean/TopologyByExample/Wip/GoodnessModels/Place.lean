/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.GoodnessModels.Families
public import TopologyByExample.Wip.GoodnessModels3.GuessData
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TreePoset.Params
import TopologyByExample.Forcing.GoodnessModels.Bounded

/-!
# Right guesses in good submodels

Let `d` be a family of guessed proposals for the places in an ordinal, and let `K` be a submodel of
height `δ`. The guess at the place `δ` is right for `K` if the proposals at this place are the
restrictions of extendable proposals in `K`, and if the tables at `δ` say correctly which patterns
miss a finite set and which patterns show a hit. We show that all proposals at `δ` are good,
together with the requirements from earlier places, if `K` is good at `δ` and the guess is right.
Hence an ultrafilter which treats the proposals at good places treats the proposals in `K`.

* `GuessData.Right`: right guesses;
* `GuessData.Right.goodAtPlace`: good submodels give good places.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

open Set

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.PPointLimit IndependentSplitting

namespace GuessData

/-- The guess at the place `δ` is right for the submodel `K`, the indexing `e` and the sets of
numbers coded by `h`. The members of `B` are sections of labelled sets in `K`. -/
structure Right (d : GuessData.{u}) (K B O e h δ : ZFSet.{u}) : Prop where
  /-- The table for the points which miss an index belongs to the submodel. -/
  missing_mem : d.missing ∈ K
  /-- The table for the hit points belongs to the submodel. -/
  hitting_mem : d.hitting ∈ K
  /-- The table for the indices belongs to the submodel. -/
  indices_mem : d.indices ∈ K
  /-- The proposals at earlier places belong to the submodel. -/
  family_mem : ∀ ξ ∈ δ, ∀ g, ZFSet.pair g ξ ∈ d.family →
    g ∈ K ∧ g ⊆ ZFSet.prod (fins ZFSet.omega) (GoodnessModels.items O)
  /-- The indices of earlier places belong to the submodel. -/
  index_mem : ∀ ξ ∈ δ, ∀ H, ZFSet.pair H ξ ∈ d.indices → H ∈ K ∧ H ∈ fins O
  /-- The proposals at the place are restrictions of extendable proposals in the submodel. -/
  family : ∀ g, ZFSet.pair g δ ∈ d.family → ∃ f ∈ K,
    f ⊆ ZFSet.prod (fins ZFSet.omega) (GoodnessModels.items O) ∧
    (∀ s σ Y, ZFSet.pair s (ZFSet.pair σ Y) ∈ f → ∀ H ∈ fins O, ∃ Y',
      ZFSet.pair s (ZFSet.pair σ Y') ∈ f ∧ ∀ y' ∈ Y', ∃ y ∈ Y, Grows O H y' y) ∧
    ∀ s σ Y, ZFSet.pair s (ZFSet.pair σ Y) ∈ g ↔ ZFSet.pair s (ZFSet.pair σ Y) ∈ f ∧ Y ∈ K
  /-- The indices of the place are the finite subsets. -/
  indices : ∀ H, ZFSet.pair H δ ∈ d.indices ↔ H ∈ fins δ
  /-- The table says which patterns miss a finite set. -/
  missing : ∀ y ∈ patterns O, ∀ H ∈ fins δ,
    ZFSet.pair (ZFSet.pair y H) δ ∈ d.missing ↔ Misses O H y
  /-- The table says which patterns show a hit. -/
  hitting : ∀ y ∈ patterns O, ZFSet.pair y δ ∈ d.hitting ↔ Shows O e h δ y
  /-- The members of `B` are sections of labelled sets of numbers in the submodel. -/
  base : ∀ A ∈ B, ∃ α ∈ K, α ⊆ ZFSet.prod stemSet ZFSet.omega ∧ ∃ a ∈ d.labels,
    ∀ n, zfNat n ∈ A ↔ zfNat n ∈ zsect α a

end GuessData

variable {N : Set ZFSet.{u}} [TransitiveModel N] {d : GuessData.{u}}
variable {K B O e f g h r a z δ θ ξ H : ZFSet.{u}}

/-- The requirement `S` is given by a labelled set in the submodel. -/
def IsReq (O K a : ZFSet.{u}) (S : Set (Finset ℕ)) (t : ZFSet.{u}) : Prop :=
  IsFamily O K t ∧ (∀ σ s Y, ZFSet.pair σ (ZFSet.pair s Y) ∈ t → Y = ∅) ∧
    ∀ s : Finset ℕ, s ∈ S ↔ ZFSet.pair (code s) ∅ ∈ zsect t a

/-- Sections of labelled sets of finite sets of numbers are given by families of pairs. -/
theorem exists_isReq (hK : Model N θ K) (hW : Ample O K) (hr : r ∈ K)
    (hrs : r ⊆ ZFSet.prod stemSet (fins ZFSet.omega)) {S : Set (Finset ℕ)}
    (hS : ∀ s : Finset ℕ, s ∈ S ↔ ∃ σ, StemOf a σ ∧ ZFSet.pair σ (code s) ∈ r) :
    ∃ t, IsReq O K a S t := by
  have hP := TreePoset.model_prod_mem hK hW.stems (TreePoset.model_prod_mem hK hW.numbers hW.sets)
  have h0 := hK.countable_subset (hK.omega_mem hr) isCountableIn_omega ZFSet.omega_zero
  let t := ZFSet.sep (fun p ↦ ∃ σ ∈ stemSet, ∃ s ∈ fins ZFSet.omega,
    p = ZFSet.pair σ (ZFSet.pair s ∅) ∧ ZFSet.pair σ s ∈ r)
    (ZFSet.prod stemSet (ZFSet.prod (fins ZFSet.omega) (fins (patterns O))))
  have ht {σ s Y : ZFSet.{u}} :
      ZFSet.pair σ (ZFSet.pair s Y) ∈ t ↔ Y = ∅ ∧ ZFSet.pair σ s ∈ r := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, σ', -, s', -, h1, h2⟩
      obtain ⟨rfl, h3⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, h4⟩ := ZFSet.pair_inj.mp h3
      exact ⟨h4, h2⟩
    · rintro ⟨rfl, h2⟩
      obtain ⟨h3, h4⟩ := ZFSet.pair_mem_prod.mp (hrs h2)
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨h3, ZFSet.pair_mem_prod.mpr ⟨h4, empty_mem_fins⟩⟩, σ, h3, s,
        h4, rfl, h2⟩
  refine ⟨t, ⟨hK.sep hP (R := fun ρ ↦ ∃ σ ∈ ρ 1, ∃ s ∈ ρ 2,
      ρ 0 = ZFSet.pair σ (ZFSet.pair s (ρ 3)) ∧ ZFSet.pair σ s ∈ ρ 4) (by bounded)
    [stemSet, fins ZFSet.omega, ∅, r] (by simp [hW.stems, hW.numbers, h0, hr]) fun _ _ ↦ Iff.rfl,
      ZFSet.sep_subset, fun σ s Y h1 H _ ↦ ?_⟩, fun σ s Y h1 ↦ (ht.mp h1).1, fun s ↦ ?_⟩
  · obtain ⟨rfl, h2⟩ := ht.mp h1
    exact ⟨∅, h1, fun y' hy' ↦ (ZFSet.notMem_empty y' hy').elim⟩
  · rw [hS, mem_zsect]
    simp only [ht, true_and]

namespace GuessData

variable {S : Set (Finset ℕ)}

theorem mem_req_iff (hg : ∀ s σ Y, ZFSet.pair s (ZFSet.pair σ Y) ∈ g → {y | y ∈ Y}.Finite)
    {H : {H : ZFSet.{u} // ZFSet.pair H ξ ∈ d.indices}} {s : Finset ℕ} :
    s ∈ Proposal.req (d.proposal ξ g z) H ↔ ∃ σ, StemOf z σ ∧ ∃ Y,
      ZFSet.pair (code s) (ZFSet.pair σ Y) ∈ g ∧
        ∀ y ∈ Y, ZFSet.pair (ZFSet.pair y H.val) ξ ∈ d.missing := by
  constructor
  · rintro ⟨⟨s, T⟩, ⟨σ, Y, h1, h2, -, h3⟩, rfl⟩
    exact ⟨σ, h2, Y, h1, h3⟩
  · rintro ⟨σ, h2, Y, h1, h3⟩
    exact ⟨(s, (hg _ _ _ h1).toFinset), ⟨σ, Y, h1, h2, fun y ↦ (Finite.mem_toFinset _).symm, h3⟩,
      rfl⟩

theorem mem_hits_iff (hg : ∀ s σ Y, ZFSet.pair s (ZFSet.pair σ Y) ∈ g → {y | y ∈ Y}.Finite)
    {s : Finset ℕ} : s ∈ Proposal.hits (d.hitSet ξ) (d.proposal ξ g z) ↔ ∃ σ, StemOf z σ ∧
      ∃ H, ZFSet.pair H ξ ∈ d.indices ∧ ∃ Y, ZFSet.pair (code s) (ZFSet.pair σ Y) ∈ g ∧
        ∀ y ∈ Y, ZFSet.pair (ZFSet.pair y H) ξ ∈ d.missing ∧ ZFSet.pair y ξ ∈ d.hitting := by
  constructor
  · rintro ⟨H, T, ⟨σ, Y, h1, h2, h3, h4⟩, h5⟩
    exact ⟨σ, h2, H, H.property, Y, h1, fun y hy ↦ ⟨h4 y hy, h5 y ((h3 y).mp hy)⟩⟩
  · rintro ⟨σ, h2, H, hH, Y, h1, h3⟩
    exact ⟨⟨H, hH⟩, (hg _ _ _ h1).toFinset, ⟨σ, Y, h1, h2, fun y ↦ (Finite.mem_toFinset _).symm,
      fun y hy ↦ (h3 y hy).1⟩, fun y hy ↦ (h3 y ((Finite.mem_toFinset _).mp hy)).2⟩

/-- The components of the members of a proposal. -/
theorem mem_of_subset (hg : g ⊆ ZFSet.prod (fins ZFSet.omega) (GoodnessModels.items O))
    {s σ Y : ZFSet.{u}} (h : ZFSet.pair s (ZFSet.pair σ Y) ∈ g) :
    s ∈ fins ZFSet.omega ∧ σ ∈ stemSet ∧ Y ∈ fins (patterns O) := by
  have h1 := ZFSet.pair_mem_prod.mp (hg h)
  exact ⟨h1.1, ZFSet.pair_mem_prod.mp h1.2⟩

/-- A requirement from an earlier place is given by a labelled set in the submodel. -/
theorem Right.exists_isReq_earlier (hr : d.Right K B O e h (Model.height N K)) (hK : Model N θ K)
    (hW : Ample O K) (hS : S ∈ d.earlier (Model.height N K)) : ∃ t, ∃ a ∈ d.labels,
      IsReq O K a S t := by
  obtain ⟨ξ, hξ, hS⟩ := hS
  have hξK : ξ ∈ K := (ZFSet.mem_inter.mp hξ).1
  have hP := TreePoset.model_prod_mem hK hW.stems hW.numbers
  rcases hS with ⟨_, ⟨g, z, hg, hz, rfl⟩, H, rfl⟩ | ⟨_, ⟨g, z, hg, hz, rfl⟩, rfl⟩
  · obtain ⟨hgK, hgs⟩ := hr.family_mem ξ hξ g hg
    have hHK := (hr.index_mem ξ hξ H.val H.property).1
    refine ⟨_, z, hz, (exists_isReq hK hW (r := ZFSet.sep (fun p ↦ ∃ σ ∈ stemSet,
      ∃ s ∈ fins ZFSet.omega, p = ZFSet.pair σ s ∧ ∃ Y ∈ fins (patterns O),
        ZFSet.pair s (ZFSet.pair σ Y) ∈ g ∧ ∀ y ∈ Y, ZFSet.pair (ZFSet.pair y H.val) ξ ∈ d.missing)
          (ZFSet.prod stemSet (fins ZFSet.omega))) ?_ ZFSet.sep_subset fun s ↦ ?_).choose_spec⟩
    · exact hK.sep hP (R := fun ρ ↦ ∃ σ ∈ ρ 1, ∃ s ∈ ρ 2, ρ 0 = ZFSet.pair σ s ∧ ∃ Y ∈ ρ 3,
        ZFSet.pair s (ZFSet.pair σ Y) ∈ ρ 4 ∧ ∀ y ∈ Y, ZFSet.pair (ZFSet.pair y (ρ 5)) (ρ 6) ∈ ρ 7)
        (by bounded) [stemSet, fins ZFSet.omega, fins (patterns O), g, H.val, ξ, d.missing]
        (by simp [hW.stems, hW.numbers, hW.sets, hgK, hHK, hξK, hr.missing_mem]) fun _ _ ↦ Iff.rfl
    · rw [mem_req_iff fun s σ Y h1 ↦ (mem_fins.mp (mem_of_subset hgs h1).2.2).2]
      refine exists_congr fun σ ↦ and_congr_right fun _ ↦ ?_
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨Y, h1, h2⟩
        obtain ⟨h3, h4, h5⟩ := mem_of_subset hgs h1
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨h4, h3⟩, σ, h4, _, h3, rfl, Y, h5, h1, h2⟩
      · rintro ⟨-, σ', -, s', -, h1, Y, -, h2⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        exact ⟨Y, h2⟩
  · obtain ⟨hgK, hgs⟩ := hr.family_mem ξ hξ g hg
    refine ⟨_, z, hz, (exists_isReq hK hW (r := ZFSet.sep (fun p ↦ ∃ σ ∈ stemSet,
      ∃ s ∈ fins ZFSet.omega, p = ZFSet.pair σ s ∧ ∃ H ∈ fins O, ZFSet.pair H ξ ∈ d.indices ∧
        ∃ Y ∈ fins (patterns O), ZFSet.pair s (ZFSet.pair σ Y) ∈ g ∧ ∀ y ∈ Y,
          ZFSet.pair (ZFSet.pair y H) ξ ∈ d.missing ∧ ZFSet.pair y ξ ∈ d.hitting)
          (ZFSet.prod stemSet (fins ZFSet.omega))) ?_ ZFSet.sep_subset fun s ↦ ?_).choose_spec⟩
    · exact hK.sep hP (R := fun ρ ↦ ∃ σ ∈ ρ 1, ∃ s ∈ ρ 2, ρ 0 = ZFSet.pair σ s ∧ ∃ H ∈ ρ 5,
        ZFSet.pair H (ρ 6) ∈ ρ 8 ∧ ∃ Y ∈ ρ 3, ZFSet.pair s (ZFSet.pair σ Y) ∈ ρ 4 ∧ ∀ y ∈ Y,
          ZFSet.pair (ZFSet.pair y H) (ρ 6) ∈ ρ 7 ∧ ZFSet.pair y (ρ 6) ∈ ρ 9) (by bounded)
        [stemSet, fins ZFSet.omega, fins (patterns O), g, fins O, ξ, d.missing, d.indices,
          d.hitting] (by simp [hW.stems, hW.numbers, hW.sets, hgK, hW.fins, hξK, hr.missing_mem,
            hr.indices_mem, hr.hitting_mem]) fun _ _ ↦ Iff.rfl
    · rw [mem_hits_iff fun s σ Y h1 ↦ (mem_fins.mp (mem_of_subset hgs h1).2.2).2]
      refine exists_congr fun σ ↦ and_congr_right fun _ ↦ ?_
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨H, hH, Y, h1, h2⟩
        obtain ⟨h3, h4, h5⟩ := mem_of_subset hgs h1
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨h4, h3⟩, σ, h4, _, h3, rfl, H, (hr.index_mem ξ hξ H hH).2,
          hH, Y, h5, h1, h2⟩
      · rintro ⟨-, σ', -, s', -, h1, H, -, hH, Y, -, h2⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        exact ⟨H, hH, Y, h2⟩

/-- A requirement from a proposal at the place is given by a labelled set in the submodel. -/
theorem Right.exists_isReq_now (hr : d.Right K B O e h (Model.height N K)) (hK : Model N θ K)
    (hW : Ample O K) (hS : S ∈ Proposal.reqs (d.proposals (Model.height N K))) :
    ∃ t, ∃ a ∈ d.labels, IsReq O K a S t := by
  have hP := TreePoset.model_prod_mem hK hW.stems hW.numbers
  obtain ⟨_, ⟨g, z, hg, hz, rfl⟩, H, rfl⟩ := hS
  obtain ⟨f, hf, hfs, -, hfg⟩ := hr.family g hg
  have hH := (hr.indices H.val).mp H.property
  have hHK := fins_height_subset hK hf hH
  refine ⟨_, z, hz, (exists_isReq hK hW (r := ZFSet.sep (fun p ↦ ∃ σ ∈ stemSet,
    ∃ s ∈ fins ZFSet.omega, p = ZFSet.pair σ s ∧ ∃ Y ∈ fins (patterns O),
      ZFSet.pair s (ZFSet.pair σ Y) ∈ f ∧ ∀ y ∈ Y, Misses O H.val y)
        (ZFSet.prod stemSet (fins ZFSet.omega))) ?_ ZFSet.sep_subset fun s ↦ ?_).choose_spec⟩
  · exact hK.sep hP (R := fun ρ ↦ ∃ σ ∈ ρ 1, ∃ s ∈ ρ 2, ρ 0 = ZFSet.pair σ s ∧ ∃ Y ∈ ρ 3,
      ZFSet.pair s (ZFSet.pair σ Y) ∈ ρ 4 ∧ ∀ y ∈ Y, ∃ k ∈ ρ 6, ∃ t ∈ ρ 6, y = ZFSet.pair k t ∧
        (∀ x ∈ ρ 5, x ∈ k ∧ x ∉ t) ∧ ∃ x ∈ t, x ∈ k)
      (by bounded) [stemSet, fins ZFSet.omega, fins (patterns O), f, H.val, fins O]
      (by simp [hW.stems, hW.numbers, hW.sets, hf, hHK, hW.fins]) fun _ _ ↦ Iff.rfl
  · rw [mem_req_iff fun s σ Y h1 ↦
      (mem_fins.mp (mem_of_subset hfs ((hfg s σ Y).mp h1).1).2.2).2]
    refine exists_congr fun σ ↦ and_congr_right fun hσ ↦ ?_
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨Y, h1, h2⟩
      have h1 := ((hfg _ _ _).mp h1).1
      obtain ⟨h3, h4, h5⟩ := mem_of_subset hfs h1
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨h4, h3⟩, σ, h4, _, h3, rfl, Y, h5, h1, fun y hy ↦
        (hr.missing y ((mem_fins.mp h5).1 hy) _ hH).mp (h2 y hy)⟩
    · rintro ⟨-, σ', -, s', hs', h1, Y, hY, h2, h3⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      have hsK : code s ∈ K := by
        have hωK := hK.countable_subset (hK.omega_mem hf) isCountableIn_omega
        exact hK.finite_mem hf (mem_fins.mp hs').2 fun x hx ↦ hωK ((mem_fins.mp hs').1 hx)
      obtain ⟨Y, hYK, hY, h2, h3⟩ := hK.witness hW.sets
        (P := fun Y ↦ ZFSet.pair (code s) (ZFSet.pair σ Y) ∈ f ∧ ∀ y ∈ Y, Misses O H.val y)
        (R := fun ρ ↦ ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 0)) ∈ ρ 3 ∧ ∀ y ∈ ρ 0, ∃ k ∈ ρ 4,
          ∃ t ∈ ρ 4, y = ZFSet.pair k t ∧ (∀ x ∈ ρ 5, x ∈ k ∧ x ∉ t) ∧ ∃ x ∈ t, x ∈ k) (by bounded)
        [code s, σ, f, fins O, H.val] (by simp [hsK, hσ.mem hK hf, hf, hW.fins, hHK])
        (fun _ _ ↦ Iff.rfl) ⟨Y, hY, h2, h3⟩
      exact ⟨Y, (hfg _ _ _).mpr ⟨h2, hYK⟩, fun y hy ↦
        (hr.missing y ((mem_fins.mp hY).1 hy) _ hH).mpr (h3 y hy)⟩

/-- The proposal `p` is given by a labelled set in the submodel. -/
def IsGiven (O K a : ZFSet.{u}) {ι : Type*} (p : Proposal ι ZFSet.{u}) (t : ZFSet.{u}) : Prop :=
  IsFamily O K t ∧ (∀ H s T, (s, T) ∈ p H → ∃ Y, ZFSet.pair (code s) Y ∈ zsect t a ∧
    ∀ y, y ∈ Y ↔ y ∈ T) ∧
    ∀ (s : Finset ℕ) (T : Finset ZFSet.{u}), ∀ Y ∈ K, ZFSet.pair (code s) Y ∈ zsect t a →
      (∀ y, y ∈ Y ↔ y ∈ T) → ∃ H, (s, T) ∈ p H

/-- The proposals at the place are given by labelled sets in the submodel. -/
theorem Right.exists_isGiven (hr : d.Right K B O e h (Model.height N K)) (hK : Model N θ K)
    (hW : Ample O K) {p : Proposal _ ZFSet.{u}} (hp : p ∈ d.proposals (Model.height N K)) :
    ∃ t, ∃ a ∈ d.labels, IsGiven O K a p t := by
  have hP := TreePoset.model_prod_mem hK hW.stems (TreePoset.model_prod_mem hK hW.numbers hW.sets)
  obtain ⟨g, z, hg, hz, rfl⟩ := hp
  obtain ⟨f, hf, hfs, hfe, hfg⟩ := hr.family g hg
  have h0 := hK.countable_subset (hK.omega_mem hf) isCountableIn_omega ZFSet.omega_zero
  have h0δ : ∅ ∈ fins (Model.height N K) := empty_mem_fins
  let t := ZFSet.sep (fun p ↦ ∃ σ ∈ stemSet, ∃ s ∈ fins ZFSet.omega, ∃ Y ∈ fins (patterns O),
    p = ZFSet.pair σ (ZFSet.pair s Y) ∧ ZFSet.pair s (ZFSet.pair σ Y) ∈ f ∧ ∀ y ∈ Y, Misses O ∅ y)
    (ZFSet.prod stemSet (ZFSet.prod (fins ZFSet.omega) (fins (patterns O))))
  have ht {σ s Y : ZFSet.{u}} : ZFSet.pair σ (ZFSet.pair s Y) ∈ t ↔
      ZFSet.pair s (ZFSet.pair σ Y) ∈ f ∧ ∀ y ∈ Y, Misses O ∅ y := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, σ', -, s', -, Y', -, h1, h2⟩
      obtain ⟨rfl, h3⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
      exact h2
    · intro h2
      obtain ⟨h3, h4, h5⟩ := mem_of_subset hfs h2.1
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨h4, ZFSet.pair_mem_prod.mpr ⟨h3, h5⟩⟩, σ, h4, s, h3, Y, h5,
        rfl, h2⟩
  refine ⟨t, z, hz, ⟨hK.sep hP (R := fun ρ ↦ ∃ σ ∈ ρ 1, ∃ s ∈ ρ 2, ∃ Y ∈ ρ 3,
      ρ 0 = ZFSet.pair σ (ZFSet.pair s Y) ∧ ZFSet.pair s (ZFSet.pair σ Y) ∈ ρ 4 ∧ ∀ y ∈ Y,
        ∃ k ∈ ρ 6, ∃ t ∈ ρ 6, y = ZFSet.pair k t ∧ (∀ x ∈ ρ 5, x ∈ k ∧ x ∉ t) ∧ ∃ x ∈ t, x ∈ k)
      (by bounded) [stemSet, fins ZFSet.omega, fins (patterns O), f, ∅, fins O]
      (by simp [hW.stems, hW.numbers, hW.sets, hf, h0, hW.fins]) fun _ _ ↦ Iff.rfl,
      ZFSet.sep_subset, fun σ s Y h1 H hH ↦ ?_⟩, ?_, ?_⟩
  · obtain ⟨h2, h3⟩ := ht.mp h1
    obtain ⟨Y', h4, h5⟩ := hfe s σ Y h2 H hH
    refine ⟨Y', ht.mpr ⟨h4, fun y' hy' ↦ ?_⟩, h5⟩
    obtain ⟨y, hy, k, hk, t, ht, k', hk', t', ht', rfl, rfl, rfl, h6⟩ := h5 y' hy'
    obtain ⟨k₁, -, t₁, -, h7, -, x, h8, h9⟩ := h3 _ hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h7
    exact ⟨_, hk', _, ht', rfl, fun x hx ↦ (ZFSet.notMem_empty x hx).elim, x, (h6 x h9).mpr h8,
      ZFSet.mem_union.mpr (.inl h9)⟩
  · rintro H s T ⟨σ, Y, h1, h2, h3, h4⟩
    have h1 := ((hfg _ _ _).mp h1).1
    have h5 := (mem_of_subset hfs h1).2.2
    refine ⟨Y, mem_zsect.mpr ⟨σ, h2, ht.mpr ⟨h1, fun y hy ↦ ?_⟩⟩, h3⟩
    obtain ⟨k, hk, t, ht, h6, -, h7⟩ :=
      (hr.missing y ((mem_fins.mp h5).1 hy) _ ((hr.indices H.val).mp H.property)).mp (h4 y hy)
    exact ⟨k, hk, t, ht, h6, fun x hx ↦ (ZFSet.notMem_empty x hx).elim, h7⟩
  · intro s T Y hYK hY hT
    obtain ⟨σ, hσ, h1⟩ := mem_zsect.mp hY
    obtain ⟨h1, h2⟩ := ht.mp h1
    have h5 := (mem_of_subset hfs h1).2.2
    exact ⟨⟨∅, (hr.indices ∅).mpr h0δ⟩, σ, Y, (hfg _ _ _).mpr ⟨h1, hYK⟩, hσ, hT, fun y hy ↦
      (hr.missing y ((mem_fins.mp h5).1 hy) _ h0δ).mpr (h2 y hy)⟩

end GuessData

/-- A numbering of a finite set, together with choices for its elements. -/
theorem exists_numbering {α β : Type*} [Inhabited α] [Inhabited β] {s : Set α} (hs : s.Finite)
    {Q : α → β → Prop} (h : ∀ x ∈ s, ∃ y, Q x y) : ∃ (n : ℕ) (x : ℕ → α) (y : ℕ → β),
      (∀ i < n, x i ∈ s ∧ Q (x i) (y i)) ∧ ∀ a ∈ s, ∃ i < n, x i = a := by
  obtain ⟨n, f, -, rfl⟩ := hs.fin_param
  choose! g hg using h
  let x (i : ℕ) : α := if h : i < n then f ⟨i, h⟩ else default
  have hx {i : ℕ} (hi : i < n) : x i = f ⟨i, hi⟩ := dite_eq_left hi
  refine ⟨n, x, fun i ↦ g (x i), fun i hi ↦ ?_, ?_⟩
  · have h1 : x i ∈ range f := hx hi ▸ mem_range_self _
    exact ⟨h1, hg _ h1⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨i, i.isLt, hx i.isLt⟩

/-- **Good submodels give good places.** If the guess at the height of a good submodel is right,
then the guessed proposals at this place are good, together with all requirements from earlier
places. -/
theorem GuessData.Right.goodAtPlace (hr : d.Right K B O e h (Model.height N K)) (hK : Model N θ K)
    (hW : Ample O K) (hZ : Proposal.Combines (labelOf '' {z | z ∈ d.labels}))
    (hgood : GoodAt K {z | z ∈ d.labels} O e h (Model.height N K)) :
    d.GoodAtPlace B (Model.height N K) := by
  classical
  set δ := Model.height N K with hδ
  intro b hb hbf r hrs hrf J hJ hJf k m hcl
  -- the labelled sets
  obtain ⟨n₁, x, y, hxy, hxs⟩ := exists_numbering (β := ZFSet.{u} × ZFSet.{u}) hbf
    (Q := fun A p ↦ (p.1 ∈ K ∧ p.1 ⊆ ZFSet.prod stemSet ZFSet.omega) ∧ p.2 ∈ d.labels ∧
      ∀ n, n ∈ A ↔ zfNat n ∈ zsect p.1 p.2) fun A hA ↦ by
        obtain ⟨A', hA', rfl⟩ := hb hA
        obtain ⟨α, h1, h2, a, h3, h4⟩ := hr.base A' hA'
        exact ⟨(α, a), ⟨h1, h2⟩, h3, h4⟩
  obtain ⟨n, p, t, hpt, hps⟩ := exists_numbering (α := Set (Finset ℕ) ⊕ Proposal _ ZFSet.{u})
    (β := ZFSet.{u} × ZFSet.{u}) ((hrf.image Sum.inl).union (hJf.image Sum.inr))
    (Q := fun p t ↦ t.2 ∈ d.labels ∧ (∀ S, p = .inl S → IsReq O K t.2 S t.1) ∧
      ∀ f, p = .inr f → IsGiven O K t.2 f t.1) (by
        rintro _ (⟨S, hS, rfl⟩ | ⟨f, hf, rfl⟩)
        · obtain ⟨t, a, ha, h1⟩ := (hrs hS).elim (hr.exists_isReq_earlier hK hW)
            (hr.exists_isReq_now hK hW)
          exact ⟨(t, a), ha, fun S' h ↦ Sum.inl_injective h ▸ h1, fun f h ↦ (Sum.inl_ne_inr h).elim⟩
        · obtain ⟨t, a, ha, h1⟩ := hr.exists_isGiven hK hW (hJ hf)
          exact ⟨(t, a), ha, fun S h ↦ (Sum.inr_ne_inl h).elim, fun f' h ↦
            Sum.inr_injective h ▸ h1⟩)
  have hfam {i : ℕ} (hi : i < n) : IsFamily O K (t i).1 := by
    obtain ⟨-, -, h1, h2⟩ := hpt i hi
    rcases h3 : p i with S | f
    exacts [(h1 S h3).1, (h2 f h3).1]
  have hbase {j : ℕ} : j ∈ ⋂₀ b ↔ ∀ i < n₁, zfNat j ∈ zsect (y i).1 (y i).2 := by
    constructor
    · exact fun hj i hi ↦ ((hxy i hi).2.2.2 j).mp (hj _ (hxy i hi).1)
    · intro h1 A hA
      obtain ⟨i, hi, rfl⟩ := hxs A hA
      exact ((hxy i hi).2.2.2 j).mpr (h1 i hi)
  have hcode {s : Finset ℕ} {j : ℕ} : zfNat.{u} j ∈ code s ↔ j ∈ s := by
    rw [mem_code]
    exact ⟨fun ⟨i, hi, h⟩ ↦ zfNat_injective h ▸ hi, fun h ↦ ⟨j, h, rfl⟩⟩
  have hYp {i : ℕ} (hi : i < n) {s Y : ZFSet.{u}} (h : ZFSet.pair s Y ∈ zsect (t i).1 (t i).2) :
      s ∈ fins ZFSet.omega ∧ Y ∈ fins (patterns O) := by
    obtain ⟨l, hl⟩ := h
    exact ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp ((hfam hi).subset hl)).2
  obtain ⟨W, hWK, hWs, hWf, hWm, hcatch⟩ := hgood.exists_catch_family hK hW hZ (n := n) (m := m)
    (n₁ := n₁) (α := fun i ↦ (y i).1) (a := fun i ↦ (y i).2) (t := fun i ↦ (t i).1)
    (b := fun i ↦ (t i).2) (k := k) (fun i hi ↦ (hxy i hi).2.1) (fun i hi ↦ (hxy i hi).2.2.1)
    (fun i hi ↦ hfam hi) (fun i hi ↦ (hpt i hi).2.1) fun H hH c ↦ by
      obtain ⟨Y₀, ⟨Z₀, hZ₀, hcat⟩, hY₀⟩ := hcl ⟨H, (hr.indices H).mpr hH⟩
      obtain ⟨e, h1, h2⟩ := hcat c
      refine ⟨e, fun i hi ↦ ?_⟩
      obtain ⟨hpi, -, h3, h4⟩ := hpt i hi
      rcases h5 : p i with S | f
      · rw [h5] at hpi
        have hS : S ∈ r := by simpa using hpi
        obtain ⟨s, hs, h6⟩ := h1 S hS
        refine ⟨code s, ∅, ((h3 S h5).2.2 s).mp hs, fun y hy ↦ (ZFSet.notMem_empty y hy).elim,
          fun j hj ↦ ?_⟩
        obtain ⟨h7, h8, h9⟩ := h6 j (hcode.mp hj)
        exact ⟨⟨h8, hbase.mp h7⟩, h9⟩
      · rw [h5] at hpi
        have hf : f ∈ J := by simpa using hpi
        obtain ⟨⟨s, T⟩, hsT, ⟨H', hH'⟩, h6⟩ := h2 f hf
        obtain ⟨Y, hY, hYT⟩ := (h4 f h5).2.1 H' s T hH'
        refine ⟨code s, Y, hY, fun y hy ↦ ?_, fun j hj ↦ ?_⟩
        · exact (hr.missing y ((mem_fins.mp (hYp hi hY).2).1 hy) H hH).mp
            (not_not.mp (hY₀ y ((hZ₀ y).mpr ⟨_, hsT, (hYT y).mp hy⟩)))
        · obtain ⟨h7, h8, h9⟩ := h6 j (hcode.mp hj)
          exact ⟨⟨h8, hbase.mp h7⟩, h9⟩
  -- the bundle of hit points
  have hdec (q : ZFSet.{u}) (hq : q ∈ W) : ∃ q' : Finset ℕ × Finset ZFSet.{u}, ∃ i Y,
      q = ZFSet.pair i (ZFSet.pair (code q'.1) Y) ∧ ∀ y, y ∈ Y ↔ y ∈ q'.2 := by
    obtain ⟨i, hi, s, Y, rfl, h1, -⟩ := hWm q hq
    obtain ⟨h2, h3⟩ := hYp hi h1
    obtain ⟨s, rfl⟩ := exists_code h2
    exact ⟨(s, (mem_fins.mp h3).2.toFinset), _, Y, rfl, fun y ↦ (Finite.mem_toFinset _).symm⟩
  choose! D hD using hdec
  let Z₁ : Finset (Finset ℕ × Finset ZFSet.{u}) := (hWf.image D).toFinset
  have hZ₁ {i s Y : ZFSet.{u}} (hq : ZFSet.pair i (ZFSet.pair s Y) ∈ W) :
      ∃ s' T, (s', T) ∈ Z₁ ∧ s = code s' ∧ ∀ y, y ∈ Y ↔ y ∈ T := by
    obtain ⟨i', Y', h1, h2⟩ := hD _ hq
    obtain ⟨-, h3⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp h3
    exact ⟨_, _, (Finite.mem_toFinset _).mpr ⟨_, hq, rfl⟩, h4, h2⟩
  refine ⟨Z₁.biUnion Prod.snd, ⟨Z₁, fun y ↦ Finset.mem_biUnion, fun c ↦ ?_⟩, fun y₀ hy₀ ↦ ?_⟩
  · obtain ⟨e, he⟩ := hcatch c
    refine ⟨e, fun S hS ↦ ?_, fun f hf ↦ ?_⟩
    · obtain ⟨i, hi, h1⟩ := hps (.inl S) (.inl ⟨S, hS, rfl⟩)
      obtain ⟨s, Y, hq, h2⟩ := he i hi
      obtain ⟨i', hi', s', Y', h3, h4, -, h5⟩ := hWm _ hq
      obtain ⟨h6, h7⟩ := ZFSet.pair_inj.mp h3
      obtain rfl := zfNat_injective h6
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h7
      obtain ⟨s, T, -, rfl, -⟩ := hZ₁ hq
      obtain ⟨h8, h9, h10⟩ := (hpt i hi).2.2.1 S h1
      obtain ⟨σ, -, h11⟩ := mem_zsect.mp h4
      obtain rfl := h9 _ _ _ h11
      refine ⟨s, (h10 s).mpr h4, fun j hj ↦ ?_⟩
      have hj := hcode.mpr hj
      exact ⟨hbase.mpr (h5 j hj).2, (h5 j hj).1, h2 j hj⟩
    · obtain ⟨i, hi, h1⟩ := hps (.inr f) (.inr ⟨f, hf, rfl⟩)
      obtain ⟨s, Y, hq, h2⟩ := he i hi
      obtain ⟨i', hi', s', Y', h3, h4, -, h5⟩ := hWm _ hq
      obtain ⟨h6, h7⟩ := ZFSet.pair_inj.mp h3
      obtain rfl := zfNat_injective h6
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h7
      obtain ⟨s, T, hsT, rfl, hYT⟩ := hZ₁ hq
      have hYK := (hK.unpair (hK.unpair (hWs hq)).2).2
      refine ⟨(s, T), hsT, ((hpt i hi).2.2.2 f h1).2.2 s T Y hYK h4 hYT, fun j hj ↦ ?_⟩
      have hj := hcode.mpr hj
      exact ⟨hbase.mpr (h5 j hj).2, (h5 j hj).1, h2 j hj⟩
  · obtain ⟨q', hq', hy⟩ := Finset.mem_biUnion.mp hy₀
    obtain ⟨q, hq, rfl⟩ := (Finite.mem_toFinset _).mp hq'
    obtain ⟨i, Y, h1, h2⟩ := hD q hq
    obtain ⟨i', hi', s', Y', h3, h4, h5, -⟩ := hWm _ hq
    obtain ⟨-, h7⟩ := ZFSet.pair_inj.mp (h1.symm.trans h3)
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h7
    have hy := (h2 y₀).mpr hy
    exact (hr.hitting y₀ ((mem_fins.mp (hYp hi' h4).2).1 hy)).mpr (h5 y₀ hy)

end TopologyByExample.GoodnessModels
