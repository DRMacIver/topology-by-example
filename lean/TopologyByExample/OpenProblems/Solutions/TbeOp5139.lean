/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# TBE-OP-5139: every countable core-compact Scott space is second countable (hence first countable)

We prove `disproved :`
`¬NonHausdorffDomainTheoryRowMUA4x021ScottAndCoreCompactAndCountableAndNotFHB176F0`
by showing `secondCountableTopology_of_countable_of_coreCompact_of_scott`: every countable
core-compact space carrying the Scott topology of its specialisation preorder has a countable basis
of sets `interior (saturation (F : Set X))` indexed by finite subsets `F : Finset X` (hence is
second countable, first countable, and locally compact).

The key lemma `exists_finset_saturation_of_wayBelowOpen` proves that whenever `V ≪ U` are open
sets in a countable Scott space, there is a finite subset `F ⊆ U` with `V ⊆ saturation F`:
1. If not, enumerate the countable nonempty open set `U = {u₀, u₁, …}` and pick
   `yₙ ∈ V \ saturation {u₀, …, uₙ}` for each `n`.
2. Let `Eₙ = {z | ∃ k ≥ n, SpecLE z yₖ}` and `Wₙ = U \ Eₙ`.
3. Each `Wₙ` is Scott-open: it is clearly saturated, and if a nonempty directed set `D` has
   specialisation least upper bound `s ∈ Wₙ` while missing `Wₙ`, then `D` meets `U` at some `uⱼ`,
   every `d ∈ D` above `uⱼ` lies in `Eₙ` and can only lie below `yₖ` with `n ≤ k < j`, so
   directedness gives a single `k₀ ∈ [n, j)` with `y_{k₀}` an upper bound of `D`, forcing
   `s ≤ y_{k₀}` and `s ∈ Eₙ`, contradiction.
4. The increasing Scott-open sets `Wₙ` cover `U` (since `uₘ ∉ E_{m+1}`), so `V ≪ U` gives `V ⊆ Wₙ`
   for some `N`, contradicting `y_N ∈ V ∩ E_N`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5139

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

private theorem exists_upper_bound_finset {X : Type*} {r : X → X → Prop}
    (hr : ∀ {a b c}, r a b → r b c → r a c)
    {D : Set X} (hDne : D.Nonempty) (hDdir : DirectedOn r D)
    {ι : Type*} (s : Finset ι) (f : ι → X) (hf : ∀ i ∈ s, f i ∈ D) :
    ∃ d ∈ D, ∀ i ∈ s, r (f i) d := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    obtain ⟨d₀, hd₀⟩ := hDne
    exact ⟨d₀, hd₀, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
  | @insert a s _ ih =>
    obtain ⟨d₁, hd₁, h1⟩ := ih fun i hi ↦ hf i (Finset.mem_insert_of_mem hi)
    obtain ⟨d₂, hd₂, h12, ha2⟩ := hDdir d₁ hd₁ (f a) (hf a (Finset.mem_insert_self a s))
    refine ⟨d₂, hd₂, fun i hi ↦ ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | his
    · exact ha2
    · exact hr (h1 i his) h12

/-- In a countable Scott space, whenever `V ≪ U` are open sets, there exists a finite subset
`F ⊆ U` whose saturation covers `V`. -/
public theorem exists_finset_saturation_of_wayBelowOpen {X : Type*} [TopologicalSpace X]
    [Countable X] [ScottTopologySpace X] {V U : Set X} (hU : IsOpen U)
    (hVU : WayBelowOpen V U) :
    ∃ F : Finset X, (F : Set X) ⊆ U ∧ V ⊆ saturation (F : Set X) := by
  classical
  by_cases hUne : U.Nonempty
  · by_contra hno
    push Not at hno
    have : Nonempty U := hUne.to_subtype
    obtain ⟨u, hu_surj⟩ := exists_surjective_nat U
    let F : ℕ → Finset X := fun n ↦ (Finset.range (n + 1)).image fun i ↦ (u i).val
    have hFU : ∀ n, (F n : Set X) ⊆ U := by
      intro n x hx
      simp only [F, Finset.coe_image, Finset.coe_range, mem_image, mem_Iio] at hx
      obtain ⟨i, _, rfl⟩ := hx
      exact (u i).property
    have hpick : ∀ n : ℕ, ∃ y ∈ V, y ∉ saturation (F n : Set X) := fun n ↦
      not_subset.mp (hno (F n) (hFU n))
    choose y hyV hyNot using hpick
    have hnot_le : ∀ {i k : ℕ}, i ≤ k → ¬ SpecLE (u i).val (y k) := by
      intro i k hik hle
      refine hyNot k (mem_saturation_iff.2 ⟨(u i).val, ?_, hle⟩)
      simp only [F, Finset.coe_image, Finset.coe_range, mem_image, mem_Iio]
      exact ⟨i, Nat.lt_succ_of_le hik, rfl⟩
    let E : ℕ → Set X := fun n ↦ { z : X | ∃ k : ℕ, n ≤ k ∧ SpecLE z (y k) }
    let W : ℕ → Set X := fun n ↦ U \ E n
    have hWmono : Monotone W := by
      intro m n hmn z hz
      exact ⟨hz.1, fun ⟨k, hnk, hzk⟩ ↦ hz.2 ⟨k, hmn.trans hnk, hzk⟩⟩
    have hWopen : ∀ n : ℕ, IsOpen (W n) := by
      intro n
      rw [ScottTopologySpace.isOpen_iff_isScottOpenSpec]
      refine ⟨isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ ?_, fun D hDne hDdir s hs hsW ↦ ?_⟩
      · exact ⟨isSaturated_iff_forall_specLE.1 hU.isSaturated a ha.1 b hab,
          fun ⟨k, hnk, hbk⟩ ↦ ha.2 ⟨k, hnk, hab.trans hbk⟩⟩
      · by_contra hempty
        rw [Set.not_nonempty_iff_eq_empty] at hempty
        have hUscott : IsScottOpenSpec U :=
          (ScottTopologySpace.isOpen_iff_isScottOpenSpec U).1 hU
        obtain ⟨d₀, hd₀D, hd₀U⟩ := hUscott.2 D hDne hDdir s hs hsW.1
        obtain ⟨j, hj⟩ := hu_surj ⟨d₀, hd₀U⟩
        have hdj : (u j).val = d₀ := congrArg Subtype.val hj
        have hEx : ∃ k : ℕ, n ≤ k ∧ ∀ d ∈ D, SpecLE d (y k) := by
          by_contra hall
          push Not at hall
          let I : Finset ℕ := (Finset.range j).filter fun k ↦ n ≤ k
          have hbad : ∀ k ∈ I, ∃ d ∈ D, ¬ SpecLE d (y k) := fun k hk ↦
            hall k (Finset.mem_filter.1 hk).2
          choose bad hbadD hbadNot using hbad
          let f : ↥I → X := fun k ↦ bad k.val k.property
          obtain ⟨d₁, hd₁D, hd₁bound⟩ :=
            exists_upper_bound_finset (fun h1 h2 ↦ h1.trans h2) hDne hDdir Finset.univ f
              fun k _ ↦ hbadD k.val k.property
          obtain ⟨d, hdD, hd₀d, hd₁d⟩ := hDdir d₀ hd₀D d₁ hd₁D
          have hdU : d ∈ U := isSaturated_iff_forall_specLE.1 hU.isSaturated d₀ hd₀U d hd₀d
          have hdNotW : d ∉ W n := fun hdW ↦ by
            have : d ∈ D ∩ W n := ⟨hdD, hdW⟩
            rw [hempty] at this
            exact this
          have hdE : d ∈ E n := by
            by_contra hdNotE
            exact hdNotW ⟨hdU, hdNotE⟩
          obtain ⟨k, hnk, hdk⟩ := hdE
          have hkj : k < j := by
            by_contra hjk
            have hle : SpecLE (u j).val (y k) := hdj.symm ▸ (hd₀d.trans hdk)
            exact hnot_le (Nat.le_of_not_lt hjk) hle
          have hkI : k ∈ I := Finset.mem_filter.2 ⟨Finset.mem_range.2 hkj, hnk⟩
          have hbad_le_d : SpecLE (bad k hkI) d :=
            (hd₁bound ⟨k, hkI⟩ (Finset.mem_univ _)).trans hd₁d
          exact hbadNot k hkI (hbad_le_d.trans hdk)
        obtain ⟨k₀, hnk₀, hk₀ub⟩ := hEx
        exact hsW.2 ⟨k₀, hnk₀, hs.2 (y k₀) hk₀ub⟩
    have hcov : U ⊆ ⋃₀ (range W) := by
      intro z hzU
      obtain ⟨m, hm⟩ := hu_surj ⟨z, hzU⟩
      refine mem_sUnion.2 ⟨W (m + 1), ⟨m + 1, rfl⟩, hzU, ?_⟩
      rintro ⟨k, hmk, hzk⟩
      have hzm : (u m).val = z := congrArg Subtype.val hm
      exact hnot_le (Nat.le_of_succ_le hmk) (hzm.symm ▸ hzk)
    obtain ⟨ℱ, hℱsub, hℱfin, hVcov⟩ := hVU.2 (range W) (by rintro _ ⟨n, rfl⟩; exact hWopen n) hcov
    have hpickIdx : ∀ A : ℱ, ∃ n : ℕ, W n = A.val := fun A ↦ hℱsub A.property
    choose idx hidx using hpickIdx
    let N : ℕ := (hℱfin.toFinset.attach.image fun A ↦
      idx ⟨A.val, hℱfin.mem_toFinset.1 A.property⟩).sup id
    obtain ⟨A, hAℱ, hyNA⟩ := mem_sUnion.1 (hVcov (hyV N))
    have hidx_le : idx ⟨A, hAℱ⟩ ≤ N := by
      have hmem : idx ⟨A, hAℱ⟩ ∈ hℱfin.toFinset.attach.image fun B ↦
          idx ⟨B.val, hℱfin.mem_toFinset.1 B.property⟩ :=
        Finset.mem_image.2 ⟨⟨A, hℱfin.mem_toFinset.2 hAℱ⟩, Finset.mem_attach _ _, rfl⟩
      exact Finset.le_sup (f := id) hmem
    have hyNW : y N ∈ W N := hWmono hidx_le (by rwa [hidx ⟨A, hAℱ⟩])
    exact hyNW.2 ⟨N, le_rfl, specLE_refl (y N)⟩
  · rw [Set.not_nonempty_iff_eq_empty] at hUne
    refine ⟨∅, by simp, fun x hxV ↦ ?_⟩
    exact (hUne ▸ hVU.1 hxV).elim

/-- Every countable core-compact space carrying the Scott topology of its specialisation preorder
is second countable. -/
public theorem secondCountableTopology_of_countable_of_coreCompact_of_scott {X : Type*}
    [TopologicalSpace X] [Countable X] [CoreCompactSpace X] [ScottTopologySpace X] :
    SecondCountableTopology X := by
  let ℬ : Set (Set X) := range fun F : Finset X ↦ interior (saturation (F : Set X))
  have hbasis : IsTopologicalBasis ℬ := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨F, rfl⟩
      exact isOpen_interior
    · intro x U hxU hU
      obtain ⟨V, hVopen, hxV, hVU⟩ := CoreCompactSpace.exists_wayBelowOpen U hU x hxU
      obtain ⟨F, hFU, hVF⟩ := exists_finset_saturation_of_wayBelowOpen hU hVU
      refine ⟨interior (saturation (F : Set X)), ⟨F, rfl⟩,
        mem_interior.2 ⟨V, hVF, hVopen, hxV⟩, ?_⟩
      refine interior_subset.trans fun z hz ↦ ?_
      obtain ⟨a, haF, haz⟩ := mem_saturation_iff.1 hz
      exact isSaturated_iff_forall_specLE.1 hU.isSaturated a (hFU haF) z haz
  exact ⟨⟨ℬ, countable_range _, hbasis.eq_generateFrom⟩⟩

/-- TBE-OP-5139: no countable core-compact Scott space fails to be first countable. -/
public theorem disproved :
    ¬NonHausdorffDomainTheoryRowMUA4x021ScottAndCoreCompactAndCountableAndNotFHB176F0 := by
  rintro ⟨X, t, hcc, hcnt, hnotfc, hscott, _⟩
  have : SecondCountableTopology X := secondCountableTopology_of_countable_of_coreCompact_of_scott
  exact hnotfc inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5139
