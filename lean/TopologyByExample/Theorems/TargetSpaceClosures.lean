/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Topology.Compactness.SigmaCompact
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
import all TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.PolishSpacesClassic1

/-!
# Target-space closures and general covering/chart/Toronto theorems

Provides general implications and target-space properties that close the remaining ZFC-decidable
unknowns on canonical characterised spaces (`ℕ → Bool`, `ℕ → ℕ`, `(ℕ → Bool) × ℕ`,
`(ℕ → Bool) × ℚ`, `ℝ`, `unitInterval`, `Set.Ico (0 : ℝ) 1`, and `Circle`), plus homeomorphism
invariance of `VanDouwenDSpace`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TargetSpaceClosures

universe u v

/-! ### Homeomorphism invariance and second-countable theorem for `VanDouwenDSpace` -/

section VanDouwen

private theorem vanDouwenDSpace_map {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : VanDouwenDSpace X) : VanDouwenDSpace Y := by
  intro N hN
  obtain ⟨D, hDcl, hDdisc, hDcov⟩ :=
    h (fun x ↦ e ⁻¹' N (e x)) fun x ↦ ⟨(hN (e x)).1, (hN (e x)).2.preimage e.continuous⟩
  refine ⟨e '' D, e.isClosedMap D hDcl, ?_, ?_⟩
  · rw [isDiscrete_iff_discreteTopology] at hDdisc ⊢
    exact (e.image D).symm.discreteTopology_iff.2 hDdisc
  · ext y
    simp only [mem_iUnion, mem_univ, iff_true]
    have hx : e.symm y ∈ ⋃ d ∈ D, e ⁻¹' N (e d) := hDcov ▸ mem_univ _
    simp only [mem_iUnion, mem_preimage] at hx
    obtain ⟨d, hd, hy⟩ := hx
    exact ⟨e d, mem_image_of_mem e hd, by simpa using hy⟩

/-- The D-space property is invariant under homeomorphism. -/
theorem vanDouwenDSpace_iff {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    VanDouwenDSpace X ↔ VanDouwenDSpace Y :=
  ⟨vanDouwenDSpace_map e, vanDouwenDSpace_map e.symm⟩

open Classical in
private noncomputable def greedyPick {X : Type u} (N : X → Set X) (S : ℕ → Set X) : ℕ → Option X
  | k =>
    let covered : Set X := ⋃ j : Fin k,
      match greedyPick N S j.val with
      | some d => N d
      | none => ∅
    if h : (S k \ covered).Nonempty then some h.choose else none
termination_by k => k

/-- Every second-countable `T₁` space is a D-space (van Douwen). -/
theorem vanDouwenDSpace_of_secondCountable_t1 {X : Type u} [TopologicalSpace X]
    [SecondCountableTopology X] [T1Space X] : VanDouwenDSpace X := by
  classical
  intro N hN
  by_cases hne : IsEmpty X
  · refine ⟨∅, isClosed_empty, ?_, by ext x; exact hne.elim x⟩
    rw [isDiscrete_iff_discreteTopology]
    infer_instance
  have : Nonempty X := not_isEmpty_iff.1 hne
  obtain ⟨B, hBcount, _, hBbasis⟩ := exists_countable_basis X
  have hBne : B.Nonempty := by
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨U, hUB, _, _⟩ := hBbasis.mem_nhds_iff.1 (Filter.univ_mem : univ ∈ 𝓝 x)
    exact ⟨U, hUB⟩
  obtain ⟨b, hb⟩ := hBcount.exists_eq_range hBne
  let S : ℕ → Set X := fun k ↦ {x ∈ b k | b k ⊆ N x}
  let pick : ℕ → Option X := greedyPick N S
  let D : Set X := {x | ∃ k, pick k = some x}
  have hcov : ⋃ d ∈ D, N d = univ := by
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨U, hUB, hxU, hUN⟩ := hBbasis.mem_nhds_iff.1 ((hN x).2.mem_nhds (hN x).1)
    rw [hb] at hUB
    obtain ⟨k, rfl⟩ := hUB
    have hxS : x ∈ S k := ⟨hxU, hUN⟩
    by_cases hprev : x ∈ ⋃ j : Fin k, match pick j.val with | some d => N d | none => ∅
    · simp only [mem_iUnion] at hprev
      obtain ⟨j, hj⟩ := hprev
      cases hpk : pick j.val with
      | none => simp [hpk] at hj
      | some d =>
        simp only [hpk] at hj
        exact ⟨d, ⟨j.val, hpk⟩, hj⟩
    · have hne' : (S k \ ⋃ j : Fin k,
          match pick j.val with | some d => N d | none => ∅).Nonempty := ⟨x, hxS, hprev⟩
      have hpk : pick k = some hne'.choose := by
        change greedyPick N S k = some hne'.choose
        conv_lhs => rw [greedyPick]
        exact dite_eq_left hne'
      exact ⟨hne'.choose, ⟨k, hpk⟩, hne'.choose_spec.1.2 hxU⟩
  have hfin_nhds : ∀ x : X, ∃ U, IsOpen U ∧ x ∈ U ∧ (U ∩ D).Finite := by
    intro x
    have hx : x ∈ ⋃ d ∈ D, N d := hcov ▸ mem_univ x
    simp only [mem_iUnion] at hx
    obtain ⟨d, ⟨k, hpk⟩, hxd⟩ := hx
    refine ⟨N d, (hN d).2, hxd, ?_⟩
    have hsub : N d ∩ D ⊆ (Finset.range (k + 1)).image (fun j ↦ (pick j).getD d) := by
      rintro y ⟨hyN, ⟨m, hpm⟩⟩
      have hmk : m ≤ k := by
        by_contra hlt
        push Not at hlt
        have hspec : greedyPick N S m = some y := hpm
        conv at hspec => lhs; rw [greedyPick]
        dsimp only at hspec
        split_ifs at hspec with hne'
        have hy_eq : hne'.choose = y := Option.some.inj hspec
        have hnotcov := hne'.choose_spec.2
        rw [hy_eq] at hnotcov
        apply hnotcov
        rw [mem_iUnion]
        refine ⟨⟨k, hlt⟩, ?_⟩
        change y ∈ match pick k with | some z => N z | none => ∅
        simpa [hpk] using hyN
      exact Finset.mem_coe.2 (Finset.mem_image.2 ⟨m, Finset.mem_range.2 (Nat.lt_succ_of_le hmk),
        by simp [hpm]⟩)
    exact (Finset.finite_toSet _).subset hsub
  refine ⟨D, ?_, ?_, hcov⟩
  · rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨U, hUo, hxU, hfin⟩ := hfin_nhds x
    refine ⟨U \ (U ∩ D), fun y hy hyD ↦ hy.2 ⟨hy.1, hyD⟩,
      hUo.sdiff hfin.isClosed, hxU, fun h ↦ hx h.2⟩
  · rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
    rintro ⟨x, hxD⟩
    obtain ⟨U, hUo, hxU, hfin⟩ := hfin_nhds x
    have hopen : IsOpen (U \ ((U ∩ D) \ {x})) := hUo.sdiff (hfin.subset sdiff_subset).isClosed
    have heq : ({⟨x, hxD⟩} : Set D) = Subtype.val ⁻¹' (U \ ((U ∩ D) \ {x})) := by
      ext ⟨y, hyD⟩
      simp only [mem_singleton_iff, Subtype.mk.injEq, mem_preimage, Set.mem_sdiff, mem_inter_iff]
      constructor
      · intro h; subst h; exact ⟨hxU, fun h2 ↦ h2.2 rfl⟩
      · rintro ⟨hyU, h⟩
        by_contra hne
        exact h ⟨⟨hyU, hyD⟩, hne⟩
    rw [heq]
    exact hopen.preimage continuous_subtypeVal

end VanDouwen

/-! ### Covering games: `ω`-Lindelöf, `ω`-Menger, and Rothberger -/

section CoverGames

/-- Every second-countable space is `ω`-Lindelöf. -/
theorem omegaLindelof_of_secondCountable {X : Type u} [TopologicalSpace X]
    [SecondCountableTopology X] : CoverGames.CountableSubcover .omega X := by
  classical
  constructor
  intro U hU
  obtain ⟨B, hBcount, _, hBbasis⟩ := exists_countable_basis X
  have : Countable B := hBcount.to_subtype
  let finUnions : Set (Set X) := range (fun F : Finset B ↦ ⋃ b ∈ F, (b : Set X))
  have hcount : finUnions.Countable := countable_range _
  let good : Set (Set X) := {W ∈ finUnions | ∃ u ∈ U, W ⊆ u}
  have hgood_count : good.Countable := hcount.mono fun _ h ↦ h.1
  let chooseU : good → Set X := fun W ↦ W.property.2.choose
  have : Countable good := hgood_count.to_subtype
  refine ⟨range chooseU, ?_, Set.countable_range chooseU, ?_⟩
  · rintro _ ⟨W, rfl⟩
    exact W.property.2.choose_spec.1
  · intro F hF
    obtain ⟨u, huU, hFu⟩ := hU.2.2.2 F hF
    have hcov : ∀ x ∈ F, ∃ b : B, x ∈ (b : Set X) ∧ (b : Set X) ⊆ u := fun x hx ↦ by
      obtain ⟨V, hVB, hxV, hVu⟩ := hBbasis.mem_nhds_iff.1 ((hU.2.1 u huU).mem_nhds (hFu hx))
      exact ⟨⟨V, hVB⟩, hxV, hVu⟩
    choose f hf using hcov
    let G : Finset B := hF.toFinset.attach.image (fun x ↦ f x.val (hF.mem_toFinset.1 x.property))
    let W : Set X := ⋃ b ∈ G, (b : Set X)
    have hWgood : W ∈ good := by
      refine ⟨⟨G, rfl⟩, u, huU, ?_⟩
      rintro y hy
      simp only [W, mem_iUnion] at hy
      obtain ⟨b, hbG, hyb⟩ := hy
      simp only [G, Finset.mem_image, Finset.mem_attach, true_and, Subtype.exists] at hbG
      obtain ⟨x, hxF, rfl⟩ := hbG
      exact (hf x (hF.mem_toFinset.1 hxF)).2 hyb
    refine ⟨chooseU ⟨W, hWgood⟩, mem_range_self _, ?_⟩
    intro x hxF
    apply hWgood.2.choose_spec.2
    simp only [W, mem_iUnion]
    exact ⟨f x hxF, Finset.mem_image.2 ⟨⟨x, hF.mem_toFinset.2 hxF⟩, Finset.mem_attach _ _, rfl⟩,
      (hf x hxF).1⟩

/-- Every `σ`-compact space is `ω`-Menger. -/
theorem omegaMenger_of_sigmaCompact {X : Type u} [TopologicalSpace X]
    [SigmaCompactSpace X] : CoverGames.Wins .omega .fin .sequence X := by
  classical
  constructor
  let L : ℕ → Set X := fun m ↦ ⋃ i ≤ m, compactCovering X i
  have hLcomp : ∀ m, IsCompact (L m) := fun m ↦
    (finite_le_nat m).isCompact_biUnion fun i _ ↦ isCompact_compactCovering X i
  have hLmono : Monotone L := fun _ _ hab ↦
    iUnion₂_mono' fun i hi ↦ ⟨i, le_trans hi hab, subset_rfl⟩
  have hLcov : ∀ x : X, ∃ m, x ∈ L m := fun x ↦ by
    have hx : x ∈ ⋃ n, compactCovering X n := by
      rw [iUnion_compactCovering]
      exact mem_univ x
    obtain ⟨m, hm⟩ := mem_iUnion.1 hx
    exact ⟨m, mem_iUnion₂.2 ⟨m, le_rfl, hm⟩⟩
  have hstep : ∀ (m k : ℕ) (U : Set (Set X)), CoverGames.Legal .omega U →
      ∃ F ⊆ U, F.Finite ∧ ∀ s : Set X, s ⊆ L m → s.Finite → s.ncard ≤ k → ∃ u ∈ F, s ⊆ u := by
    intro m k U hU
    obtain ⟨u₀, hu₀⟩ := hU.1
    let T : Set (Fin k → X) := Set.pi univ (fun _ ↦ L m)
    have hTcomp : IsCompact T := isCompact_univ_pi fun _ ↦ hLcomp m
    have hTcov : T ⊆ ⋃ u : U, Set.pi univ (fun _ : Fin k ↦ (u : Set X)) := by
      intro f _
      obtain ⟨u, huU, hru⟩ := hU.2.2.2 (range f) (finite_range f)
      exact mem_iUnion.2 ⟨⟨u, huU⟩, fun i _ ↦ hru ⟨i, rfl⟩⟩
    obtain ⟨G, hGT⟩ := hTcomp.elim_finite_subcover
      (fun u : U ↦ Set.pi univ (fun _ : Fin k ↦ (u : Set X)))
      (fun u ↦ isOpen_set_pi finite_univ fun _ _ ↦ hU.2.1 u.val u.property) hTcov
    refine ⟨insert u₀ (G.image Subtype.val : Set (Set X)), ?_,
      (Finset.finite_toSet _).insert u₀, ?_⟩
    · refine insert_subset hu₀ ?_
      rintro u hu
      simp only [Finset.coe_image, mem_image, Finset.mem_coe] at hu
      obtain ⟨v, _, rfl⟩ := hu
      exact v.property
    · intro s hsL hsfin hscard
      by_cases hsne : s.Nonempty
      · obtain ⟨x₀, hx₀⟩ := hsne
        have : Finite s := hsfin.to_subtype
        let f0 : Fin s.ncard ≃ s :=
          (Finite.equivFinOfCardEq (Nat.card_coe_set_eq s)).symm
        let g : Fin k → X := fun i ↦ if h : i.val < s.ncard then (f0 ⟨i.val, h⟩).val else x₀
        have hgT : g ∈ T := fun i _ ↦ by
          dsimp only [g]
          split_ifs with h
          · exact hsL (f0 ⟨i.val, h⟩).property
          · exact hsL hx₀
        have hmem := hGT hgT
        simp only [mem_iUnion] at hmem
        obtain ⟨u, huG, hgu⟩ := hmem
        refine ⟨u.val, mem_insert_of_mem _ (Finset.mem_coe.2 (Finset.mem_image_of_mem _ huG)),
          fun x hx ↦ ?_⟩
        let i0 := f0.symm ⟨x, hx⟩
        have hilt : i0.val < k := lt_of_lt_of_le i0.isLt hscard
        have hgx : g ⟨i0.val, hilt⟩ = x := by
          dsimp only [g]
          rw [dite_eq_left i0.isLt]
          exact congrArg Subtype.val (f0.apply_symm_apply ⟨x, hx⟩)
        simpa [hgx] using hgu ⟨i0.val, hilt⟩ (mem_univ _)
      · have hse : s = ∅ := Set.not_nonempty_iff_eq_empty.1 hsne
        exact ⟨u₀, mem_insert _ _, by simp [hse]⟩
  refine ⟨fun U n ↦ if h : CoverGames.Legal .omega (U n) then
      (hstep (Nat.unpair n).1 (Nat.unpair n).2 (U n) h).choose else ∅,
    fun U V n hUV ↦ by dsimp only; rw [hUV n trivial], fun U hU ↦ ?_⟩
  refine ⟨fun n ↦ ?_, ?_⟩
  · simp only [dite_eq_left (hU n)]
    exact ⟨(hstep (Nat.unpair n).1 (Nat.unpair n).2 (U n) (hU n)).choose_spec.1,
      (hstep (Nat.unpair n).1 (Nat.unpair n).2 (U n) (hU n)).choose_spec.2.1⟩
  · intro s hsfin
    have hex : ∀ x ∈ s, ∃ m, x ∈ L m := fun x _ ↦ hLcov x
    choose fm hfm using hex
    let M : ℕ := hsfin.toFinset.sup (fun x ↦ if hx : x ∈ s then fm x hx else 0)
    have hsL : s ⊆ L M := fun x hx ↦ by
      have hle : fm x hx ≤ M := by
        have hmem : x ∈ hsfin.toFinset := hsfin.mem_toFinset.2 hx
        simpa [dite_eq_left hx] using
          Finset.le_sup (f := fun y ↦ if hy : y ∈ s then fm y hy else 0) hmem
      exact hLmono hle (hfm x hx)
    let n := Nat.pair M s.ncard
    have hunp : Nat.unpair n = (M, s.ncard) := Nat.unpair_pair M s.ncard
    obtain ⟨u, huF, hsu⟩ :=
      (hstep (Nat.unpair n).1 (Nat.unpair n).2 (U n) (hU n)).choose_spec.2.2
        s (by simpa [hunp] using hsL) hsfin (by simp [hunp])
    exact ⟨u, mem_iUnion.2 ⟨n, by simpa [dite_eq_left (hU n)] using huF⟩, hsu⟩

/-- Every `ω`-Menger space is Menger. -/
theorem menger_of_omegaMenger {X : Type u} [TopologicalSpace X]
    (h : CoverGames.Wins .omega .fin .sequence X) : CoverGames.Wins .point .fin .sequence X := by
  classical
  obtain ⟨F, _, hF⟩ := h.out
  let expand : Set (Set X) → Set (Set X) := fun U ↦
    {W | ∃ G : Finset (Set X), (↑G : Set (Set X)) ⊆ U ∧ W = ⋃ u ∈ G, u}
  have hexp_open : ∀ U, (∀ u ∈ U, IsOpen u) → ∀ W ∈ expand U, IsOpen W := by
    rintro U hUo _ ⟨G, hGU, rfl⟩
    exact isOpen_biUnion fun u hu ↦ hUo u (hGU hu)
  have hexp_cov : ∀ U, CoverGames.Covers .point U → CoverGames.Covers .omega (expand U) := by
    intro U hU s hsfin
    have hpt : ∀ x ∈ s, ∃ u ∈ U, x ∈ u := fun x _ ↦ by
      obtain ⟨u, huU, hxu⟩ := hU {x} ⟨x, rfl⟩
      exact ⟨u, huU, hxu rfl⟩
    choose fu hfu using hpt
    let G : Finset (Set X) :=
      hsfin.toFinset.attach.image (fun x ↦ fu x.val (hsfin.mem_toFinset.1 x.property))
    refine ⟨⋃ u ∈ G, u, ⟨G, ?_, rfl⟩, fun x hx ↦ ?_⟩
    · rintro u hu
      obtain ⟨x, hxF, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hu)
      exact (hfu x.val (hsfin.mem_toFinset.1 x.property)).1
    · exact mem_biUnion (Finset.mem_image.2
        ⟨⟨x, hsfin.mem_toFinset.2 hx⟩, Finset.mem_attach _ _, rfl⟩) (hfu x hx).2
  let pickFin : (U : Set (Set X)) → (W : Set X) → Set (Set X) := fun U W ↦
    if hW : W ∈ expand U then (hW.choose : Set (Set X)) else ∅
  refine ⟨⟨fun U n ↦
    if hfin : ∃ m, univ ∈ expand (U m) then
      if n = hfin.choose then (hfin.choose_spec.choose : Set (Set X)) else ∅
    else
      ⋃ W ∈ F (fun k ↦ expand (U k)) n, pickFin (U n) W,
    fun U V n hUV ↦ by
      have heq : U = V := funext fun i ↦ hUV i trivial
      rw [heq],
    fun U hU ↦ ?_⟩⟩
  by_cases hfin : ∃ m, univ ∈ expand (U m)
  · simp only [dite_eq_left hfin]
    refine ⟨fun n ↦ ?_, ?_⟩
    · split_ifs with hn
      · subst hn
        exact ⟨hfin.choose_spec.choose_spec.1, Finset.finite_toSet _⟩
      · exact ⟨empty_subset _, finite_empty⟩
    · rintro _ ⟨x, rfl⟩
      have hx : x ∈ ⋃ u ∈ hfin.choose_spec.choose, u := by
        rw [← hfin.choose_spec.choose_spec.2]
        exact mem_univ x
      simp only [mem_iUnion] at hx
      obtain ⟨u, hu, hxu⟩ := hx
      exact ⟨u, mem_iUnion.2 ⟨hfin.choose, by simpa using hu⟩, singleton_subset_iff.2 hxu⟩
  · simp only [dite_eq_right hfin]
    have hleg : ∀ n, CoverGames.Legal .omega (expand (U n)) := fun n ↦ by
      refine ⟨?_, hexp_open (U n) (hU n).2.1, ?_, hexp_cov (U n) (hU n).2.2.2⟩
      · obtain ⟨u, hu⟩ := (hU n).1
        exact ⟨u, {u}, by simpa using hu, by simp⟩
      · intro _ huniv
        exact hfin ⟨n, huniv⟩
    obtain ⟨hFn, hFcov⟩ := hF (fun k ↦ expand (U k)) hleg
    refine ⟨fun n ↦ ⟨?_, ?_⟩, ?_⟩
    · rintro u hu
      simp only [mem_iUnion] at hu
      obtain ⟨W, hWF, huW⟩ := hu
      have hWexp : W ∈ expand (U n) := (hFn n).1 hWF
      simp only [pickFin, dite_eq_left hWexp] at huW
      exact hWexp.choose_spec.1 huW
    · exact (hFn n).2.biUnion fun W _ ↦ by
        dsimp only [pickFin]
        split_ifs
        · exact Finset.finite_toSet _
        · exact finite_empty
    · rintro _ ⟨x, rfl⟩
      obtain ⟨W, hW, hxW⟩ := hFcov {x} (finite_singleton x)
      obtain ⟨n, hWn⟩ := mem_iUnion.1 hW
      have hWexp : W ∈ expand (U n) := (hFn n).1 hWn
      have hx : x ∈ ⋃ u ∈ hWexp.choose, u := by
        rw [← hWexp.choose_spec.2]
        exact hxW rfl
      simp only [mem_iUnion] at hx
      obtain ⟨u, hu, hxu⟩ := hx
      refine ⟨u, mem_iUnion.2 ⟨n, mem_biUnion hWn ?_⟩, singleton_subset_iff.2 hxu⟩
      simpa [pickFin, dite_eq_left hWexp] using hu

/-- `ℕ → Bool` is not Rothberger, and neither is any product `(ℕ → Bool) × α` with `α` nonempty. -/
theorem not_rothberger_cantorSet_prod {α : Type u} [TopologicalSpace α] [Nonempty α] :
    ¬ CoverGames.Wins .point .one .sequence ((ℕ → Bool) × α) := by
  intro h
  obtain ⟨F, _, hF⟩ := h.out
  let a₀ : α := Classical.arbitrary α
  let cl : ℕ → Bool → Set ((ℕ → Bool) × α) := fun n b ↦ {p | p.1 n = b}
  let U : ℕ → Set (Set ((ℕ → Bool) × α)) := fun n ↦ {cl n false, cl n true}
  have hU : ∀ n, CoverGames.Legal .point (U n) := fun n ↦ by
    refine ⟨⟨cl n false, Or.inl rfl⟩, ?_, fun hne ↦ absurd rfl hne, ?_⟩
    · rintro _ (rfl | rfl)
      · change IsOpen ((fun p : (ℕ → Bool) × α ↦ p.1 n) ⁻¹' {false})
        exact (isOpen_discrete _).preimage ((continuous_apply n).comp continuous_fst)
      · change IsOpen ((fun p : (ℕ → Bool) × α ↦ p.1 n) ⁻¹' {true})
        exact (isOpen_discrete _).preimage ((continuous_apply n).comp continuous_fst)
    · rintro _ ⟨p, rfl⟩
      cases hpn : p.1 n with
      | false => exact ⟨cl n false, Or.inl rfl, singleton_subset_iff.2 hpn⟩
      | true => exact ⟨cl n true, Or.inr rfl, singleton_subset_iff.2 hpn⟩
  obtain ⟨hFn, hFcov⟩ := hF U hU
  have hbit : ∀ n, ∃ b : Bool, F U n = {cl n b} := fun n ↦ by
    obtain ⟨W, hW⟩ := (hFn n).2
    have hWU : W ∈ U n := (hFn n).1 (hW ▸ mem_singleton W)
    rcases hWU with rfl | rfl
    · exact ⟨false, hW⟩
    · exact ⟨true, hW⟩
  choose b hb using hbit
  let y : (ℕ → Bool) × α := (fun n ↦ !(b n), a₀)
  obtain ⟨W, hW, hyW⟩ := hFcov {y} ⟨y, rfl⟩
  obtain ⟨n, hWn⟩ := mem_iUnion.1 hW
  rw [hb n, mem_singleton_iff] at hWn
  subst hWn
  have hy : y.1 n = b n := hyW rfl
  simp [y] at hy

/-- The Cantor set `ℕ → Bool` is not Rothberger. -/
theorem not_rothberger_cantorSet : ¬ CoverGames.Wins .point .one .sequence (ℕ → Bool) := by
  intro h
  have e : ((ℕ → Bool) × Unit) ≃ₜ (ℕ → Bool) := Homeomorph.prodPUnit (ℕ → Bool)
  exact not_rothberger_cantorSet_prod ((CoverGames.wins_iff e).2 h)

end CoverGames

/-! ### Toronto space exclusions -/

section Toronto

/-- Every infinite compact Hausdorff space is not a Toronto space. -/
theorem not_toronto_of_compact_t2_infinite {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hinf : ¬ Finite X) : ¬ TorontoSpace X := by
  classical
  have : Infinite X := not_finite_iff_infinite.1 hinf
  intro hT
  have hex : ∃ x : X, ¬ IsOpen ({x} : Set X) := by
    by_contra hall
    push Not at hall
    have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.2 hall
    exact hinf finite_of_compact_of_discrete
  obtain ⟨x, hx⟩ := hex
  let s : Set X := ({x} : Set X)ᶜ
  have heq : Nonempty (X ≃ s) := by
    have hcard : Cardinal.mk s = Cardinal.mk X := by
      have h2 : Cardinal.mk ({x} : Set X) + Cardinal.mk s = Cardinal.mk X := by
        simpa [Cardinal.mk_sum, Cardinal.lift_id] using
          Cardinal.mk_congr (Equiv.Set.sumCompl ({x} : Set X))
      have hsinf : Infinite s := by
        have h1 : (univ \ ({x} : Set X)).Infinite :=
          (infinite_univ_iff.2 ‹Infinite X›).sdiff (finite_singleton x)
        have h2 : univ \ ({x} : Set X) = s := by ext y; simp [s]
        rw [h2] at h1
        exact h1.to_subtype
      have hle : Cardinal.mk ({x} : Set X) ≤ Cardinal.mk s := by
        rw [Cardinal.mk_singleton]
        exact Cardinal.one_le_iff_ne_zero.2 (Cardinal.mk_ne_zero _)
      rw [← h2, Cardinal.add_eq_right (Cardinal.aleph0_le_mk _) hle]
    exact Cardinal.eq.1 hcard.symm
  obtain ⟨e⟩ := hT.out s heq
  have : CompactSpace s := e.compactSpace
  have hcomp : IsCompact s := isCompact_iff_compactSpace.2 inferInstance
  exact hx (isClosed_compl_iff.1 hcomp.isClosed)

/-- A non-compact space containing a compact subspace of the same cardinality is not Toronto. -/
theorem not_toronto_of_not_compact_of_compact_subspace {X : Type u} [TopologicalSpace X]
    (hnc : ¬ CompactSpace X) (K : Set X) (hK : IsCompact K) (heq : Nonempty (X ≃ K)) :
    ¬ TorontoSpace X := fun hT ↦ by
  obtain ⟨e⟩ := hT.out K heq
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  exact hnc e.symm.compactSpace

/-- `ℝ` is not a Toronto space. -/
theorem not_toronto_real : ¬ TorontoSpace ℝ :=
  not_toronto_of_not_compact_of_compact_subspace
    (by
      intro h
      obtain ⟨r, hr⟩ := isCompact_univ.isBounded.subset_closedBall (0 : ℝ)
      have hmem := hr (mem_univ (|r| + 1))
      rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_pos (by positivity)] at hmem
      linarith [le_abs_self r])
    (Icc (0 : ℝ) 1) isCompact_Icc
    (Cardinal.eq.1 (by rw [Cardinal.mk_real, Cardinal.mk_Icc_real zero_lt_one]))

/-- `[0, 1)` is not a Toronto space. -/
theorem not_toronto_halfOpenInterval : ¬ TorontoSpace (Ico (0 : ℝ) 1) := by
  have hnc : ¬ CompactSpace (Ico (0 : ℝ) 1) := fun h ↦ by
    have hcl : IsClosed (Ico (0 : ℝ) 1) := (isCompact_iff_compactSpace.2 h).isClosed
    have h1 : (1 : ℝ) ∈ closure (Ico (0 : ℝ) 1) := by
      rw [closure_Ico zero_ne_one]
      exact right_mem_Icc.2 zero_le_one
    rw [hcl.closure_eq] at h1
    exact lt_irrefl 1 h1.2
  let K : Set (Ico (0 : ℝ) 1) := Subtype.val ⁻¹' Icc 0 (1 / 2)
  have hK : IsCompact K := by
    have hsub : Icc (0 : ℝ) (1 / 2) ⊆ Ico 0 1 := fun x hx ↦ ⟨hx.1, by linarith [hx.2]⟩
    have heq : Subtype.val '' K = Icc (0 : ℝ) (1 / 2) := by
      ext x
      simp only [K, mem_image, mem_preimage, Subtype.exists, exists_and_right, exists_eq_right]
      exact ⟨fun ⟨_, hx⟩ ↦ hx, fun hx ↦ ⟨hsub hx, hx⟩⟩
    exact Topology.IsInducing.subtypeVal.isCompact_iff.2 (heq.symm ▸ isCompact_Icc)
  have hcardK : Cardinal.mk K = Cardinal.continuum := by
    have hsub : Icc (0 : ℝ) (1 / 2) ⊆ Ico 0 1 := fun x hx ↦ ⟨hx.1, by linarith [hx.2]⟩
    let e : K ≃ Icc (0 : ℝ) (1 / 2) :=
      ⟨fun x ↦ ⟨x.val.val, x.property⟩, fun y ↦ ⟨⟨y.val, hsub y.property⟩, y.property⟩,
       fun _ ↦ rfl, fun _ ↦ rfl⟩
    rw [Cardinal.mk_congr e, Cardinal.mk_Icc_real (by norm_num : (0 : ℝ) < 1 / 2)]
  have hcardX : Cardinal.mk (Ico (0 : ℝ) 1) = Cardinal.continuum :=
    Cardinal.mk_Ico_real zero_lt_one
  exact not_toronto_of_not_compact_of_compact_subspace hnc K hK
    (Cardinal.eq.1 (hcardX.trans hcardK.symm))

/-- `ℕ → ℕ` is not a Toronto space. -/
theorem not_toronto_baireSpace : ¬ TorontoSpace (ℕ → ℕ) := by
  have hnc : ¬ CompactSpace (ℕ → ℕ) := fun h ↦ by
    have : CompactSpace (ℕ → ℕ) := h
    have hcomp : IsCompact (univ : Set ℕ) := by
      have huniv : (univ : Set ℕ) = (fun f : ℕ → ℕ ↦ f 0) '' univ := by
        ext n; exact ⟨fun _ ↦ ⟨fun _ ↦ n, mem_univ _, rfl⟩, fun _ ↦ mem_univ _⟩
      rw [huniv]
      exact isCompact_univ.image (continuous_apply 0)
    have : CompactSpace ℕ := isCompact_univ_iff.1 hcomp
    have _ : Finite ℕ := finite_of_compact_of_discrete
    exact _root_.not_finite ℕ
  let K : Set (ℕ → ℕ) := Set.pi univ (fun _ ↦ ({0, 1} : Set ℕ))
  have hK : IsCompact K := isCompact_univ_pi fun _ ↦ (finite_singleton 1 |>.insert 0).isCompact
  have hcardK : Cardinal.mk K = Cardinal.continuum := by
    let e : (ℕ → Bool) ≃ K :=
      ⟨fun f ↦ ⟨fun n ↦ if f n then 1 else 0, fun n _ ↦ by cases f n <;> simp⟩,
       fun g n ↦ decide (g.val n = 1),
       fun f ↦ by ext n; cases h : f n <;> simp [h],
       fun g ↦ Subtype.ext (funext fun n ↦ by
         have hmem : g.val n = 0 ∨ g.val n = 1 := g.property n (mem_univ n)
         rcases hmem with h0 | h1
         · simp [h0]
         · simp [h1])⟩
    rw [← Cardinal.mk_congr e, Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id,
      Cardinal.mk_bool, Cardinal.mk_denumerable ℕ, Cardinal.lift_aleph0, Cardinal.two_power_aleph0]
  have hcardX : Cardinal.mk (ℕ → ℕ) = Cardinal.continuum := by
    rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.mk_denumerable ℕ,
      Cardinal.aleph0_power_aleph0]
  exact not_toronto_of_not_compact_of_compact_subspace hnc K hK
    (Cardinal.eq.1 (hcardX.trans hcardK.symm))

/-- `(ℕ → Bool) × α` is not a Toronto space whenever `α` is countable, nonempty, and not compact. -/
theorem not_toronto_cantorSet_prod {α : Type} [TopologicalSpace α] [Countable α] [Nonempty α]
    (hnc : ¬ CompactSpace α) : ¬ TorontoSpace ((ℕ → Bool) × α) := by
  have hnc' : ¬ CompactSpace ((ℕ → Bool) × α) := fun h ↦ by
    have : CompactSpace ((ℕ → Bool) × α) := h
    have hcomp : IsCompact (univ : Set α) := by
      have huniv : (univ : Set α) = Prod.snd '' (univ : Set ((ℕ → Bool) × α)) := by
        ext a
        exact ⟨fun _ ↦ ⟨(fun _ ↦ false, a), mem_univ _, rfl⟩, fun _ ↦ mem_univ _⟩
      rw [huniv]
      exact isCompact_univ.image continuous_snd
    exact hnc (isCompact_univ_iff.1 hcomp)
  let a₀ : α := Classical.arbitrary α
  let K : Set ((ℕ → Bool) × α) := univ ×ˢ {a₀}
  have hK : IsCompact K := isCompact_univ.prod isCompact_singleton
  have hcardC : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := by
    rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.mk_bool,
      Cardinal.mk_denumerable ℕ, Cardinal.lift_aleph0, Cardinal.two_power_aleph0]
  have hcardK : Cardinal.mk K = Cardinal.continuum := by
    let e : (ℕ → Bool) ≃ K :=
      ⟨fun f ↦ ⟨(f, a₀), mem_univ _, rfl⟩, fun x ↦ x.val.1, fun _ ↦ rfl,
       fun ⟨⟨f, a⟩, ⟨_, ha⟩⟩ ↦ by
         have ha' : a = a₀ := ha
         subst ha'
         rfl⟩
    rw [← Cardinal.mk_congr e, hcardC]
  have hcardX : Cardinal.mk ((ℕ → Bool) × α) = Cardinal.continuum := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hcardC]
    apply le_antisymm
    · calc Cardinal.continuum * Cardinal.mk α
          ≤ Cardinal.continuum * Cardinal.aleph0 :=
            mul_le_mul_of_nonneg_left Cardinal.mk_le_aleph0 (OrderBot.bot_le _)
        _ = Cardinal.continuum :=
            Cardinal.mul_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
              Cardinal.aleph0_ne_zero
    · exact le_mul_of_one_le_right (OrderBot.bot_le _)
        (Cardinal.one_le_iff_ne_zero.2 (Cardinal.mk_ne_zero _))
  exact not_toronto_of_not_compact_of_compact_subspace hnc' K hK
    (Cardinal.eq.1 (hcardX.trans hcardK.symm))

/-- `(ℕ → Bool) × ℕ` is not a Toronto space. -/
theorem not_toronto_cantorSet_prod_nat : ¬ TorontoSpace ((ℕ → Bool) × ℕ) :=
  not_toronto_cantorSet_prod fun h ↦ by
    have : CompactSpace ℕ := h
    have _ : Finite ℕ := finite_of_compact_of_discrete
    exact _root_.not_finite ℕ

/-- `(ℕ → Bool) × ℚ` is not a Toronto space. -/
theorem not_toronto_cantorSet_prod_rat : ¬ TorontoSpace ((ℕ → Bool) × ℚ) :=
  not_toronto_cantorSet_prod fun h ↦ by
    have : CompactSpace ℚ := h
    have hcont : Continuous ((↑) : ℚ → ℝ) := continuous_induced_dom
    have hcl : IsClosed (range ((↑) : ℚ → ℝ)) := by
      have hcomp : IsCompact (range ((↑) : ℚ → ℝ)) := by
        rw [← image_univ]
        exact isCompact_univ.image hcont
      exact hcomp.isClosed
    have hdense : Dense (range ((↑) : ℚ → ℝ)) := Rat.denseRange_cast
    have huniv : range ((↑) : ℚ → ℝ) = univ := hcl.closure_eq ▸ hdense.closure_eq
    have hsq : Real.sqrt 2 ∈ range ((↑) : ℚ → ℝ) := huniv ▸ mem_univ _
    exact irrational_sqrt_two hsq

end Toronto

/-! ### Local 1-Euclidean charts, boundary charts, and non-manifold endpoints -/

section Charts

/-- Every locally 1-Euclidean space is locally homeomorphic to the half-line `[0, ∞)`. -/
theorem locallyHalfLine_of_locallyOneEuclidean {X : Type u} [TopologicalSpace X]
    (h : LocalModels.Charts X ℝ) : LocalModels.Charts X (Ici (0 : ℝ)) := by
  constructor
  intro x
  let f : ℝ → Ici (0 : ℝ) := fun t ↦ ⟨Real.exp t, (Real.exp_pos t).le⟩
  have hf_open : IsOpenEmbedding f := by
    let g : Ioi (0 : ℝ) → Ici (0 : ℝ) := Set.inclusion Ioi_subset_Ici_self
    have hg : IsOpenEmbedding g := by
      refine ⟨Topology.IsEmbedding.inclusion Ioi_subset_Ici_self, ?_⟩
      have hrng : range g = Subtype.val ⁻¹' Ioi (0 : ℝ) := by
        ext ⟨y, hy⟩
        simp only [mem_range, mem_preimage, mem_Ioi, g, Set.inclusion, Subtype.mk.injEq,
          Subtype.exists, exists_prop, exists_eq_right]
      rw [hrng]
      exact isOpen_Ioi.preimage continuous_subtypeVal
    have hfeq : f = g ∘ Real.expOrderIso.toHomeomorph := rfl
    rw [hfeq]
    exact hg.comp Real.expOrderIso.toHomeomorph.isOpenEmbedding
  obtain ⟨e, he⟩ := h.out x
  exact ⟨e.trans (hf_open.toOpenPartialHomeomorph f), by
    rw [OpenPartialHomeomorph.trans_source]
    exact ⟨he, mem_univ _⟩⟩

/-- Every space locally modelled on `[0, ∞)` is locally `n`-Euclidean with boundary (`n = 1`). -/
theorem locallyNEuclideanHalfSpace_of_locallyHalfLine {X : Type u} [TopologicalSpace X]
    (h : LocalModels.Charts X (Ici (0 : ℝ))) : LocalModels.Fixed true X := by
  refine ⟨1, fun x ↦ ?_⟩
  let e0 : Ici (0 : ℝ) ≃ₜ (Fin 0 → ℝ) × Ici (0 : ℝ) := {
    toFun := fun t ↦ (Fin.elim0, t)
    invFun := fun p ↦ p.2
    left_inv := fun _ ↦ rfl
    right_inv := fun p ↦ Prod.ext (funext fun i ↦ Fin.elim0 i) rfl
    continuous_toFun := continuous_const.prodMk continuous_id
    continuous_invFun := continuous_snd }
  exact (h.out x).change e0

/-- Every locally 1-Euclidean space is locally orderable. -/
theorem locallyOrderable_of_locallyOneEuclidean {X : Type u} [TopologicalSpace X]
    (h : LocalModels.Charts X ℝ) : LocallyOrderableSpace X := by
  constructor
  intro x
  obtain ⟨e, he⟩ := h.out x
  obtain ⟨a, b, hxab, hsub⟩ :=
    mem_nhds_iff_exists_Ioo_subset.1 (e.open_target.mem_nhds (e.map_source he))
  let U : Set X := e.source ∩ e ⁻¹' Ioo a b
  have hUo : IsOpen U := e.continuousOn_toFun.isOpen_inter_preimage e.open_source isOpen_Ioo
  have hxU : x ∈ U := ⟨he, hxab⟩
  let hU : U ≃ₜ Ioo a b := {
    toFun := fun y ↦ ⟨e y.val, y.property.2⟩
    invFun := fun t ↦ ⟨e.symm t.val, e.map_target (hsub t.property), by
      simp [e.right_inv (hsub t.property), t.property]⟩
    left_inv := fun y ↦ Subtype.ext (e.left_inv y.property.1)
    right_inv := fun t ↦ Subtype.ext (e.right_inv (hsub t.property))
    continuous_toFun := (e.continuousOn_toFun.comp_continuous continuous_subtypeVal
      fun y ↦ y.property.1).subtype_mk _
    continuous_invFun := (e.continuousOn_invFun.comp_continuous continuous_subtypeVal
      fun t ↦ hsub t.property).subtype_mk _ }
  have hIoo_ord : ∃ o : LinearOrder (Ioo a b), @OrderTopology (Ioo a b) _ o.toPreorder :=
    ⟨inferInstance, inferInstance⟩
  exact ⟨U, hUo.mem_nhds hxU, (Homeomorph.linearlyOrderable_iff hU).2 hIoo_ord⟩

/-- Helper: `0` in `[0, 1]` or `[0, 1)` has no open chart into `Fin 0 → ℝ`. -/
private theorem not_at_zero_dim0 {S : Set ℝ} (h0 : (0 : ℝ) ∈ S)
    (hpos : ∃ δ > 0, Ico (0 : ℝ) δ ⊆ S) :
    ¬ LocalModels.At (⟨0, h0⟩ : S) (Fin 0 → ℝ) := by
  intro hAt
  obtain ⟨e, he⟩ := hAt
  obtain ⟨δ₀, hδ₀pos, hδ₀sub⟩ := hpos
  have hopen : IsOpen ({(⟨0, h0⟩ : S)} : Set S) := by
    have heq : ({(⟨0, h0⟩ : S)} : Set S) = e.source ∩ e ⁻¹' {e ⟨0, h0⟩} := by
      ext y
      simp only [mem_singleton_iff, mem_inter_iff, mem_preimage]
      exact ⟨fun h ↦ by subst h; exact ⟨he, rfl⟩, fun ⟨hy, hye⟩ ↦ e.injOn hy he hye⟩
    rw [heq]
    exact e.continuousOn_toFun.isOpen_inter_preimage e.open_source (isOpen_discrete _)
  rw [isOpen_induced_iff] at hopen
  obtain ⟨V, hVo, hVeq⟩ := hopen
  have h0V : (0 : ℝ) ∈ V := by
    have hmem : (⟨0, h0⟩ : S) ∈ Subtype.val ⁻¹' V := by rw [hVeq]; exact mem_singleton _
    exact hmem
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.1 hVo 0 h0V
  let t : ℝ := min (ε / 2) (δ₀ / 2)
  have htpos : 0 < t := lt_min (half_pos hεpos) (half_pos hδ₀pos)
  have htS : t ∈ S := hδ₀sub ⟨htpos.le, lt_of_le_of_lt (min_le_right _ _) (half_lt_self hδ₀pos)⟩
  have htV : t ∈ V := hεsub (by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos htpos]
    exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hεpos))
  have hteq : (⟨t, htS⟩ : S) = ⟨0, h0⟩ := by
    have : (⟨t, htS⟩ : S) ∈ Subtype.val ⁻¹' V := htV
    rwa [hVeq, mem_singleton_iff] at this
  exact ne_of_gt htpos (congrArg Subtype.val hteq)

/-- Helper: `0` in `[0, 1]` or `[0, 1)` has no open chart into `Fin 1 → ℝ`. -/
private theorem not_at_zero_dim1 {S : Set ℝ} (h0 : (0 : ℝ) ∈ S)
    (hnonneg : ∀ x ∈ S, 0 ≤ x) (hpos : ∃ δ > 0, Ico (0 : ℝ) δ ⊆ S) :
    ¬ LocalModels.At (⟨0, h0⟩ : S) (Fin 1 → ℝ) := by
  intro hAt
  obtain ⟨e, he⟩ := hAt
  obtain ⟨δ₀, hδ₀pos, hδ₀sub⟩ := hpos
  let p0 : Fin 1 → ℝ := e ⟨0, h0⟩
  obtain ⟨r, hrpos, _⟩ := Metric.isOpen_iff.1 e.open_target p0 (e.map_source he)
  let B : Set (Fin 1 → ℝ) := Metric.ball p0 r
  let U : Set S := e.source ∩ e ⁻¹' B
  have hUo : IsOpen U :=
    e.continuousOn_toFun.isOpen_inter_preimage e.open_source Metric.isOpen_ball
  have h0U : (⟨0, h0⟩ : S) ∈ U := ⟨he, Metric.mem_ball_self hrpos⟩
  rw [isOpen_induced_iff] at hUo
  obtain ⟨V, hVo, hVeq⟩ := hUo
  have h0V : (0 : ℝ) ∈ V := by
    have : (⟨0, h0⟩ : S) ∈ Subtype.val ⁻¹' V := by rw [hVeq]; exact h0U
    exact this
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.1 hVo 0 h0V
  let η : ℝ := min ε δ₀
  have hηpos : 0 < η := lt_min hεpos hδ₀pos
  have hIcoU : ∀ t ∈ Ico (0 : ℝ) η, ∃ ht : t ∈ S, (⟨t, ht⟩ : S) ∈ U := fun t ht ↦ by
    have htS : t ∈ S := hδ₀sub ⟨ht.1, lt_of_lt_of_le ht.2 (min_le_right _ _)⟩
    have htV : t ∈ V := hεsub (by
      rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg ht.1]
      exact lt_of_lt_of_le ht.2 (min_le_left _ _))
    have htU : (⟨t, htS⟩ : S) ∈ U := by rw [← hVeq]; exact htV
    exact ⟨htS, htU⟩
  let W : Set (Fin 1 → ℝ) := e.target ∩ e.symm ⁻¹' (Subtype.val ⁻¹' Iio η)
  have hWo : IsOpen W := e.continuousOn_invFun.isOpen_inter_preimage e.open_target
    (isOpen_Iio.preimage continuous_subtypeVal)
  have hp0W : p0 ∈ W := ⟨e.map_source he, by simp [p0, e.left_inv he, hηpos]⟩
  obtain ⟨ρ, hρpos, hρsub⟩ := Metric.isOpen_iff.1 (hWo.inter Metric.isOpen_ball) p0
    ⟨hp0W, Metric.mem_ball_self hrpos⟩
  let qL : Fin 1 → ℝ := fun _ ↦ p0 0 - ρ / 2
  let qR : Fin 1 → ℝ := fun _ ↦ p0 0 + ρ / 2
  have hqL : qL ∈ W ∩ B := hρsub (by
    rw [Metric.mem_ball, dist_pi_lt_iff hρpos]
    intro i; fin_cases i
    change |p0 0 - ρ / 2 - p0 0| < ρ
    rw [show p0 0 - ρ / 2 - p0 0 = -(ρ / 2) by ring, abs_neg, abs_of_pos (half_pos hρpos)]
    exact half_lt_self hρpos)
  have hqR : qR ∈ W ∩ B := hρsub (by
    rw [Metric.mem_ball, dist_pi_lt_iff hρpos]
    intro i; fin_cases i
    change |p0 0 + ρ / 2 - p0 0| < ρ
    rw [show p0 0 + ρ / 2 - p0 0 = ρ / 2 by ring, abs_of_pos (half_pos hρpos)]
    exact half_lt_self hρpos)
  let xL : S := e.symm qL
  let xR : S := e.symm qR
  have hxL_ne : xL.val ≠ 0 := fun h ↦ by
    have : xL = ⟨0, h0⟩ := Subtype.ext h
    have hq : qL = p0 := (e.right_inv hqL.1.1).symm.trans (congrArg e this)
    have := congrFun hq 0; simp [qL] at this; linarith
  have hxR_ne : xR.val ≠ 0 := fun h ↦ by
    have : xR = ⟨0, h0⟩ := Subtype.ext h
    have hq : qR = p0 := (e.right_inv hqR.1.1).symm.trans (congrArg e this)
    have := congrFun hq 0; simp [qR] at this; linarith
  have hxL_pos : 0 < xL.val := lt_of_le_of_ne (hnonneg _ xL.property) (Ne.symm hxL_ne)
  have hxR_pos : 0 < xR.val := lt_of_le_of_ne (hnonneg _ xR.property) (Ne.symm hxR_ne)
  have hxL_lt : xL.val < η := hqL.1.2
  have hxR_lt : xR.val < η := hqR.1.2
  let a := min xL.val xR.val
  let b := max xL.val xR.val
  have ha_pos : 0 < a := lt_min hxL_pos hxR_pos
  have hb_lt : b < η := max_lt hxL_lt hxR_lt
  let γ : Icc a b → ℝ := fun t ↦
    e ⟨t.val, hδ₀sub ⟨(ha_pos.trans_le t.property.1).le,
      (t.property.2.trans_lt hb_lt).trans_le (min_le_right _ _)⟩⟩ 0
  have hγ_cont : Continuous γ := by
    have hsubU : ∀ t : Icc a b, (⟨t.val, hδ₀sub ⟨(ha_pos.trans_le t.property.1).le,
        (t.property.2.trans_lt hb_lt).trans_le (min_le_right _ _)⟩⟩ : S) ∈ e.source := fun t ↦
      (hIcoU t.val ⟨(ha_pos.trans_le t.property.1).le, t.property.2.trans_lt hb_lt⟩).2.1
    exact (continuous_apply 0).comp
      (e.continuousOn_toFun.comp_continuous (continuous_subtypeVal.subtype_mk _) hsubU)
  have hconn : IsPreconnected (range γ) := by
    have hIcc_conn : IsPreconnected (univ : Set (Icc a b)) :=
      (isPreconnected_iff_preconnectedSpace.1 isPreconnected_Icc).isPreconnected_univ
    simpa only [image_univ] using hIcc_conn.image γ hγ_cont.continuousOn
  have hmemL : p0 0 - ρ / 2 ∈ range γ := by
    refine ⟨⟨xL.val, min_le_left _ _, le_max_left _ _⟩, ?_⟩
    change e xL 0 = p0 0 - ρ / 2
    rw [e.right_inv hqL.1.1]
  have hmemR : p0 0 + ρ / 2 ∈ range γ := by
    refine ⟨⟨xR.val, min_le_right _ _, le_max_right _ _⟩, ?_⟩
    change e xR 0 = p0 0 + ρ / 2
    rw [e.right_inv hqR.1.1]
  have hp0_mem : p0 0 ∈ range γ :=
    hconn.ordConnected.out hmemL hmemR ⟨by linarith, by linarith⟩
  obtain ⟨t, ht⟩ := hp0_mem
  let ts : S := ⟨t.val, hδ₀sub ⟨(ha_pos.trans_le t.property.1).le,
    (t.property.2.trans_lt hb_lt).trans_le (min_le_right _ _)⟩⟩
  have htsrc : ts ∈ e.source :=
    (hIcoU t.val ⟨(ha_pos.trans_le t.property.1).le, t.property.2.trans_lt hb_lt⟩).2.1
  have heq0 : e ts = p0 := by ext i; fin_cases i; exact ht
  have hteq : ts = ⟨0, h0⟩ := e.injOn htsrc he heq0
  exact ne_of_gt (ha_pos.trans_le t.property.1) (congrArg Subtype.val hteq)

/-- Helper: punctured open ball in `ℝ^{m+2}` is preconnected. -/
private theorem isPreconnected_puncturedBall {m : ℕ} (c : Fin (m + 2) → ℝ) {r : ℝ}
    (hrpos : 0 < r) : IsPreconnected (Metric.ball c r \ {c}) := by
  let B : Set (Fin (m + 2) → ℝ) := Metric.ball c r
  let x0 : Fin (m + 2) → ℝ := fun i ↦ if i = 0 then c 0 + r / 2 else c i
  let y0 : Fin (m + 2) → ℝ := fun i ↦ if i = 1 then c 1 + r / 2 else c i
  have hx0B : x0 ∈ B := by
    rw [Metric.mem_ball, dist_pi_lt_iff hrpos]
    intro i
    by_cases hi : i = 0
    · subst hi
      change |c 0 + r / 2 - c 0| < r
      rw [show c 0 + r / 2 - c 0 = r / 2 by ring, abs_of_pos (half_pos hrpos)]
      exact half_lt_self hrpos
    · simp [x0, hi, hrpos]
  have hy0B : y0 ∈ B := by
    rw [Metric.mem_ball, dist_pi_lt_iff hrpos]
    intro i
    by_cases hi : i = 1
    · subst hi
      change |c 1 + r / 2 - c 1| < r
      rw [show c 1 + r / 2 - c 1 = r / 2 by ring, abs_of_pos (half_pos hrpos)]
      exact half_lt_self hrpos
    · simp [y0, hi, hrpos]
  have seg : ∀ u v : Fin (m + 2) → ℝ, u ∈ B → v ∈ B →
      (∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • u + t • v ≠ c) → JoinedIn (B \ {c}) u v := by
    intro u v hu hv hne
    refine ⟨{
      toFun := fun t ↦ (1 - (t : ℝ)) • u + (t : ℝ) • v
      continuous_toFun := by fun_prop
      source' := by simp
      target' := by simp }, fun t ↦ ?_⟩
    refine ⟨?_, hne t t.property⟩
    exact convex_ball c r hu hv (sub_nonneg.2 t.property.2) t.property.1 (sub_add_cancel _ _)
  have h01 : (0 : Fin (m + 2)) ≠ 1 :=
    Fin.ne_of_val_ne (by simp [Nat.mod_eq_of_lt (show 1 < m + 2 by omega)])
  have hseg_xy0 : JoinedIn (B \ {c}) x0 y0 := seg x0 y0 hx0B hy0B fun t ht heq ↦ by
    have h0' := congrFun heq 0
    have h1' := congrFun heq 1
    simp [x0, y0, h01, h01.symm] at h0' h1'
    nlinarith [ht.1, ht.2]
  have hpc : IsPathConnected (B \ {c}) := by
    refine ⟨x0, ⟨hx0B, fun heq ↦ by
      have := congrFun heq 0; simp [x0] at this; linarith⟩, fun y hy ↦ ?_⟩
    by_cases hcol : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • x0 + t • y ≠ c
    · exact seg x0 y hx0B hy.1 hcol
    · push Not at hcol
      obtain ⟨t₀, ht₀, heq₀⟩ := hcol
      have ht₀_pos : 0 < t₀ := lt_of_le_of_ne ht₀.1 fun h ↦ by
        subst h
        have h0' := congrFun heq₀ 0
        simp only [sub_zero, one_smul, zero_smul, add_zero, x0, ↓reduceIte] at h0'
        linarith
      have ht₀_lt : t₀ < 1 := lt_of_le_of_ne ht₀.2 fun h ↦ by
        subst h
        simp only [sub_self, zero_smul, one_smul, zero_add] at heq₀
        exact hy.2 heq₀
      have hy1 : y 1 = c 1 := by
        have h1' := congrFun heq₀ 1
        simp [x0, h01.symm] at h1'
        nlinarith
      have hy0_lt : y 0 < c 0 := by
        have h0' := congrFun heq₀ 0
        simp [x0] at h0'
        nlinarith [ht₀_pos, ht₀_lt, hrpos]
      exact hseg_xy0.trans (seg y0 y hy0B hy.1 fun t ht heq ↦ by
        have h0' := congrFun heq 0
        have h1' := congrFun heq 1
        simp [y0, h01, hy1] at h0' h1'
        nlinarith [ht.1, ht.2])
  exact hpc.isConnected.isPreconnected

/-- Helper: `0` in `[0, 1]` or `[0, 1)` has no open chart into `Fin (m + 2) → ℝ`. -/
private theorem not_at_zero_dimGe2 {S : Set ℝ} (h0 : (0 : ℝ) ∈ S)
    (hpos : ∃ δ > 0, Ico (0 : ℝ) δ ⊆ S) (m : ℕ) :
    ¬ LocalModels.At (⟨0, h0⟩ : S) (Fin (m + 2) → ℝ) := by
  intro hAt
  obtain ⟨e, he⟩ := hAt
  obtain ⟨δ₀, hδ₀pos, hδ₀sub⟩ := hpos
  let U : Set S := e.source
  have hUo : IsOpen U := e.open_source
  rw [isOpen_induced_iff] at hUo
  obtain ⟨V, hVo, hVeq⟩ := hUo
  have h0V : (0 : ℝ) ∈ V := by
    have : (⟨0, h0⟩ : S) ∈ Subtype.val ⁻¹' V := by rw [hVeq]; exact he
    exact this
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.1 hVo 0 h0V
  let η : ℝ := min ε δ₀
  have hηpos : 0 < η := lt_min hεpos hδ₀pos
  let pval : ℝ := η / 2
  have hpval_pos : 0 < pval := half_pos hηpos
  have hpval_lt : pval < η := half_lt_self hηpos
  have hpS : pval ∈ S := hδ₀sub ⟨hpval_pos.le, hpval_lt.trans_le (min_le_right _ _)⟩
  let p : S := ⟨pval, hpS⟩
  have hpU : p ∈ e.source := by
    have hpV : pval ∈ V := hεsub (by
      rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hpval_pos]
      exact hpval_lt.trans_le (min_le_left _ _))
    change p ∈ U
    rw [← hVeq]
    exact hpV
  obtain ⟨r, hrpos, hrsub⟩ := Metric.isOpen_iff.1 e.open_target (e p) (e.map_source hpU)
  let B : Set (Fin (m + 2) → ℝ) := Metric.ball (e p) r
  have hB_punc_conn : IsPreconnected (B \ {e p}) := isPreconnected_puncturedBall (e p) hrpos
  let W : Set S := e.symm '' B
  have hW_punc_conn : IsPreconnected (W \ {p}) := by
    have heq : W \ {p} = e.symm '' (B \ {e p}) := by
      ext x
      simp only [W, Set.mem_sdiff, mem_image, mem_singleton_iff]
      constructor
      · rintro ⟨⟨q, hqB, rfl⟩, hne⟩
        exact ⟨q, ⟨hqB, fun h ↦ hne (by rw [h, e.left_inv hpU])⟩, rfl⟩
      · rintro ⟨q, ⟨hqB, hne⟩, rfl⟩
        exact ⟨⟨q, hqB, rfl⟩, fun h ↦ hne (by rw [← h, e.right_inv (hrsub hqB)])⟩
    rw [heq]
    exact hB_punc_conn.image e.symm (e.continuousOn_invFun.mono (sdiff_subset.trans hrsub))
  have hWo : IsOpen W := by
    have heq : W = e.source ∩ e ⁻¹' B := by
      ext x
      simp only [W, mem_image, mem_inter_iff, mem_preimage]
      constructor
      · rintro ⟨q, hqB, rfl⟩
        exact ⟨e.map_target (hrsub hqB), by rwa [e.right_inv (hrsub hqB)]⟩
      · rintro ⟨hx, hxB⟩
        exact ⟨e x, hxB, e.left_inv hx⟩
    rw [heq]
    exact e.continuousOn_toFun.isOpen_inter_preimage e.open_source Metric.isOpen_ball
  have hpW : p ∈ W := ⟨e p, Metric.mem_ball_self hrpos, e.left_inv hpU⟩
  rw [isOpen_induced_iff] at hWo
  obtain ⟨V', hV'o, hV'eq⟩ := hWo
  have hpV' : pval ∈ V' := by
    have : p ∈ Subtype.val ⁻¹' V' := by rw [hV'eq]; exact hpW
    exact this
  obtain ⟨ρ, hρpos, hρsub⟩ := Metric.isOpen_iff.1 hV'o pval hpV'
  let d := min (ρ / 2) (min (pval / 2) ((η - pval) / 2))
  have hdpos : 0 < d :=
    lt_min (half_pos hρpos) (lt_min (half_pos hpval_pos) (half_pos (sub_pos.2 hpval_lt)))
  have hd1 : d ≤ ρ / 2 := min_le_left _ _
  have hd2 : d ≤ pval / 2 := (min_le_right _ _).trans (min_le_left _ _)
  have hd3 : d ≤ (η - pval) / 2 := (min_le_right _ _).trans (min_le_right _ _)
  have hη_le : η ≤ δ₀ := min_le_right _ _
  have hL_S : pval - d ∈ S := hδ₀sub ⟨by linarith, by linarith⟩
  have hR_S : pval + d ∈ S := hδ₀sub ⟨by linarith, by linarith⟩
  have hL_W : (⟨pval - d, hL_S⟩ : S) ∈ W \ {p} := by
    refine ⟨?_, fun h ↦ by have := congrArg Subtype.val h; linarith⟩
    rw [← hV'eq]
    exact hρsub (by
      rw [Metric.mem_ball, Real.dist_eq, show pval - d - pval = -d by ring, abs_neg,
        abs_of_pos hdpos]
      linarith)
  have hR_W : (⟨pval + d, hR_S⟩ : S) ∈ W \ {p} := by
    refine ⟨?_, fun h ↦ by have := congrArg Subtype.val h; linarith⟩
    rw [← hV'eq]
    exact hρsub (by
      rw [Metric.mem_ball, Real.dist_eq, show pval + d - pval = d by ring, abs_of_pos hdpos]
      linarith)
  have hsplit := hW_punc_conn (Subtype.val ⁻¹' Iio pval) (Subtype.val ⁻¹' Ioi pval)
    (isOpen_Iio.preimage continuous_subtypeVal) (isOpen_Ioi.preimage continuous_subtypeVal)
    (fun x hx ↦ lt_or_gt_of_ne (fun h ↦ hx.2 (Subtype.ext h)))
    ⟨⟨pval - d, hL_S⟩, hL_W, by change pval - d < pval; linarith⟩
    ⟨⟨pval + d, hR_S⟩, hR_W, by change pval < pval + d; linarith⟩
  obtain ⟨x, _, hxL, hxR⟩ := hsplit
  exact lt_asymm hxL hxR

/-- Helper: `0` in `[0, 1]` or `[0, 1)` has no open chart into `Fin n → ℝ` for any `n`. -/
private theorem not_at_zero_of_interval {S : Set ℝ} (h0 : (0 : ℝ) ∈ S)
    (hnonneg : ∀ x ∈ S, 0 ≤ x) (hpos : ∃ δ > 0, Ico (0 : ℝ) δ ⊆ S) (n : ℕ) :
    ¬ LocalModels.At (⟨0, h0⟩ : S) (Fin n → ℝ) := by
  match n with
  | 0 => exact not_at_zero_dim0 h0 hpos
  | 1 => exact not_at_zero_dim1 h0 hnonneg hpos
  | m + 2 => exact not_at_zero_dimGe2 h0 hpos m

/-- `unitInterval` is not locally Euclidean (at `0`). -/
theorem not_locallyEuclidean_unitInterval : ¬ LocalModels.Variable false unitInterval := by
  intro h
  obtain ⟨n, hn⟩ := h.out (0 : unitInterval)
  exact not_at_zero_of_interval (S := Icc (0 : ℝ) 1) (left_mem_Icc.2 zero_le_one)
    (fun _ hx ↦ hx.1) ⟨1, zero_lt_one, fun _ hx ↦ ⟨hx.1, hx.2.le⟩⟩ n
    (by simpa [LocalModels.ModelAt] using hn)

/-- `Set.Ico (0 : ℝ) 1` is not locally Euclidean (at `0`). -/
theorem not_locallyEuclidean_halfOpenInterval : ¬ LocalModels.Variable false (Ico (0 : ℝ) 1) := by
  intro h
  obtain ⟨n, hn⟩ := h.out ⟨0, left_mem_Ico.2 zero_lt_one⟩
  exact not_at_zero_of_interval (S := Ico (0 : ℝ) 1) (left_mem_Ico.2 zero_lt_one)
    (fun _ hx ↦ hx.1) ⟨1, zero_lt_one, subset_rfl⟩ n
    (by simpa [LocalModels.ModelAt] using hn)

end Charts

/-! ### Circle: Euclidean embeddable and not weakly contractible -/

section Circle

/-- `Circle` embeds into `Fin 2 → ℝ` (via `ℂ ≃ₜ (Fin 2 → ℝ)`). -/
theorem euclideanEmbeddable_circle : EuclideanEmbeddable Circle := by
  let f : Circle → Fin 2 → ℝ := fun z i ↦ if i = 0 then (z : ℂ).re else (z : ℂ).im
  refine ⟨Fin 2, inferInstance, f, ?_⟩
  let e : ℂ ≃ₜ (Fin 2 → ℝ) := {
    toFun := fun z i ↦ if i = 0 then z.re else z.im
    invFun := fun v ↦ Complex.equivRealProdCLM.symm (v 0, v 1)
    left_inv := fun z ↦ Complex.ext (by simp) (by simp)
    right_inv := fun v ↦ by ext i; fin_cases i <;> simp
    continuous_toFun := continuous_pi fun i ↦ by
      fin_cases i
      · exact Complex.continuous_re
      · exact Complex.continuous_im
    continuous_invFun := Complex.equivRealProdCLM.symm.continuous.comp
      ((continuous_apply 0).prodMk (continuous_apply 1)) }
  exact e.isEmbedding.comp Topology.IsEmbedding.subtypeVal

/-- `Circle` is not weakly contractible. -/
theorem not_weakContractible_circle : ¬ LocalHomotopy.WeakContractible Circle := by
  intro h
  have h1 : ∀ f : C(Metric.sphere (0 : EuclideanSpace ℝ (Fin 2)) 1, Circle), f.Nullhomotopic :=
    h.2 1
  let toC : Metric.sphere (0 : EuclideanSpace ℝ (Fin 2)) 1 → Circle := fun x ↦
    ⟨Complex.equivRealProdCLM.symm (x.val.ofLp 0, x.val.ofLp 1), by
      simp only [Submonoid.unitSphere, Submonoid.mem_mk, Subsemigroup.mem_mk,
        mem_sphere_zero_iff_norm]
      rw [Complex.norm_def, Complex.normSq_apply]
      have hx : ‖x.val‖ = 1 := mem_sphere_zero_iff_norm.1 x.property
      have hsq : ‖x.val‖ ^ 2 = 1 := by rw [hx]; norm_num
      rw [EuclideanSpace.norm_sq_eq] at hsq
      simp only [Fin.sum_univ_two, Real.norm_eq_abs, sq_abs] at hsq
      have : x.val.ofLp 0 * x.val.ofLp 0 + x.val.ofLp 1 * x.val.ofLp 1 = 1 := by linarith
      simp [this]⟩
  let ofC : Circle → Metric.sphere (0 : EuclideanSpace ℝ (Fin 2)) 1 := fun z ↦
    ⟨WithLp.toLp 2 ![((z : ℂ).re), ((z : ℂ).im)], by
      rw [mem_sphere_zero_iff_norm]
      have hz : ‖(z : ℂ)‖ = 1 := mem_sphere_zero_iff_norm.1 z.property
      have hsq : (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1 := by
        have := congrArg (· ^ 2) hz
        rw [Complex.sq_norm, Complex.normSq_apply] at this
        linarith
      rw [EuclideanSpace.norm_eq]
      simp [Fin.sum_univ_two, hsq]⟩
  let φ : Metric.sphere (0 : EuclideanSpace ℝ (Fin 2)) 1 ≃ₜ Circle := {
    toFun := toC
    invFun := ofC
    left_inv := fun x ↦ by
      apply Subtype.ext
      ext i
      fin_cases i <;> simp [toC, ofC]
    right_inv := fun z ↦ by
      apply Subtype.ext
      apply Complex.ext <;> simp [toC, ofC]
    continuous_toFun := by
      refine Continuous.subtype_mk ?_ _
      exact Complex.equivRealProdCLM.symm.continuous.comp
        (((EuclideanSpace.proj (0 : Fin 2)).continuous.comp continuous_subtypeVal).prodMk
          ((EuclideanSpace.proj (1 : Fin 2)).continuous.comp continuous_subtypeVal))
    continuous_invFun := by
      refine Continuous.subtype_mk ?_ _
      have hcoord : Continuous (fun z : Circle ↦ ![(z : ℂ).re, (z : ℂ).im]) := by
        refine continuous_pi fun i ↦ ?_
        fin_cases i
        · exact Complex.continuous_re.comp continuous_subtypeVal
        · exact Complex.continuous_im.comp continuous_subtypeVal
      exact (PiLp.continuous_toLp 2 (fun _ : Fin 2 ↦ ℝ)).comp hcoord }
  have hnull : φ.toContinuousMap.Nullhomotopic := h1 φ.toContinuousMap
  have hid : (ContinuousMap.id Circle).Nullhomotopic := by
    have hcomp := hnull.comp_left φ.symm.toContinuousMap
    have heq : φ.toContinuousMap.comp φ.symm.toContinuousMap = ContinuousMap.id Circle :=
      ContinuousMap.ext fun z ↦ φ.apply_symm_apply z
    rwa [heq] at hcomp
  obtain ⟨c, ⟨H⟩⟩ := hid
  exact PolishSpaces.circle_not_contractible ⟨⟨{
    toFun := ContinuousMap.const Circle ()
    invFun := ContinuousMap.const Unit c
    left_inv := ⟨H.symm⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩

end Circle

/-! ### `(ℕ → Bool) × ℕ` does not have a compact-open homeomorphism group -/

section CantorProdNatHomeoGroup

private def insertAt (m : ℕ) (b : Bool) (x : ℕ → Bool) : ℕ → Bool := fun i ↦
  if i < m then x i else if i = m then b else x (i - 1)

private def removeAt (m : ℕ) (x : ℕ → Bool) : ℕ → Bool := fun i ↦
  if i < m then x i else x (i + 1)

private lemma removeAt_insertAt (m : ℕ) (b : Bool) (x : ℕ → Bool) :
    removeAt m (insertAt m b x) = x := by
  ext i
  dsimp only [removeAt, insertAt]
  by_cases hi : i < m
  · simp [hi]
  · have h1 : ¬ i + 1 < m := by omega
    have h2 : i + 1 ≠ m := by omega
    simp [hi, h1, h2]

private lemma insertAt_removeAt (m : ℕ) (x : ℕ → Bool) :
    insertAt m (x m) (removeAt m x) = x := by
  ext i
  dsimp only [insertAt, removeAt]
  by_cases hi : i < m
  · simp [hi]
  · by_cases heq : i = m
    · subst heq; simp
    · have h1 : ¬ i - 1 < m := by omega
      have h2 : i - 1 + 1 = i := by omega
      simp [hi, heq, h1, h2]

private lemma continuous_insertAt (m : ℕ) (b : Bool) : Continuous (insertAt m b) := by
  refine continuous_pi fun i ↦ ?_
  dsimp only [insertAt]
  split_ifs
  · exact continuous_apply i
  · exact continuous_const
  · exact continuous_apply (i - 1)

private lemma continuous_removeAt (m : ℕ) : Continuous (removeAt m) := by
  refine continuous_pi fun i ↦ ?_
  dsimp only [removeAt]
  split_ifs
  · exact continuous_apply i
  · exact continuous_apply (i + 1)

private def shiftHomeo (m : ℕ) : ((ℕ → Bool) × ℕ) ≃ₜ ((ℕ → Bool) × ℕ) where
  toFun := fun p ↦
    if p.2 = 0 then (insertAt m true p.1, 0)
    else if p.2 ≤ m then p
    else if p.2 = m + 1 then (insertAt m false p.1, 0)
    else (p.1, p.2 - 1)
  invFun := fun p ↦
    if p.2 = 0 then
      if p.1 m then (removeAt m p.1, 0) else (removeAt m p.1, m + 1)
    else if p.2 ≤ m then p
    else (p.1, p.2 + 1)
  left_inv := fun ⟨x, j⟩ ↦ by
    dsimp only
    by_cases hj0 : j = 0
    · subst hj0
      simp [insertAt, removeAt_insertAt]
    · by_cases hjm : j ≤ m
      · simp [hj0, hjm]
      · by_cases hjm1 : j = m + 1
        · subst hjm1
          simp [insertAt, removeAt_insertAt]
        · have hgt : ¬ j - 1 = 0 := by omega
          have hgt2 : ¬ j - 1 ≤ m := by omega
          have hadd : j - 1 + 1 = j := by omega
          simp [hj0, hjm, hjm1, hgt, hgt2, hadd]
  right_inv := fun ⟨x, j⟩ ↦ by
    dsimp only
    by_cases hj0 : j = 0
    · subst hj0
      simp only [↓reduceIte]
      by_cases hxm : x m = true
      · simp only [hxm, ↓reduceIte]
        have h : insertAt m true (removeAt m x) = x := by
          rw [← hxm]; exact insertAt_removeAt m x
        exact Prod.ext h rfl
      · have hxmf : x m = false := by cases h : x m <;> simp_all
        have hm1 : ¬ m + 1 = 0 := Nat.succ_ne_zero m
        have hm2 : ¬ m + 1 ≤ m := by omega
        simp only [hxmf, Bool.false_eq_true, ↓reduceIte, hm1, hm2]
        have h : insertAt m false (removeAt m x) = x := by
          rw [← hxmf]; exact insertAt_removeAt m x
        exact Prod.ext h rfl
    · by_cases hjm : j ≤ m
      · simp [hj0, hjm]
      · have hj1 : ¬ j + 1 = 0 := Nat.succ_ne_zero j
        have hj2 : ¬ j + 1 ≤ m := by omega
        have hj3 : ¬ j + 1 = m + 1 := by omega
        simp only [hj0, hjm, ↓reduceIte, hj1, hj2, hj3, Nat.add_sub_cancel]
  continuous_toFun := by
    rw [continuous_iff_continuousAt]
    rintro ⟨x, j⟩
    have hopen : IsOpen ({p : (ℕ → Bool) × ℕ | p.2 = j}) :=
      (isOpen_discrete {j}).preimage continuous_snd
    apply ContinuousOn.continuousAt _ (hopen.mem_nhds rfl)
    by_cases hj0 : j = 0
    · subst hj0
      refine (((continuous_insertAt m true).comp continuous_fst).prodMk
        (continuous_const (y := (0 : ℕ)))).continuousOn.congr ?_
      rintro ⟨y, k⟩ hk; change k = 0 at hk; subst hk; simp
    · by_cases hjm : j ≤ m
      · refine continuous_id.continuousOn.congr ?_
        rintro ⟨y, k⟩ hk; change k = j at hk; subst hk; simp [hj0, hjm]
      · by_cases hjm1 : j = m + 1
        · subst hjm1
          refine (((continuous_insertAt m false).comp continuous_fst).prodMk
            (continuous_const (y := (0 : ℕ)))).continuousOn.congr ?_
          rintro ⟨y, k⟩ hk; change k = m + 1 at hk; subst hk; simp [hjm]
        · refine (continuous_fst.prodMk (continuous_const (y := j - 1))).continuousOn.congr ?_
          rintro ⟨y, k⟩ hk; change k = j at hk; subst hk; simp [hj0, hjm, hjm1]
  continuous_invFun := by
    rw [continuous_iff_continuousAt]
    rintro ⟨x, j⟩
    by_cases hj0 : j = 0
    · subst hj0
      have hopen : IsOpen ({p : (ℕ → Bool) × ℕ | p.2 = 0 ∧ p.1 m = x m}) := by
        have heq : {p : (ℕ → Bool) × ℕ | p.2 = 0 ∧ p.1 m = x m} =
            (Prod.snd ⁻¹' ({0} : Set ℕ)) ∩
              ((fun p : (ℕ → Bool) × ℕ ↦ p.1 m) ⁻¹' ({x m} : Set Bool)) := rfl
        rw [heq]
        exact ((isOpen_discrete _).preimage continuous_snd).inter
          ((isOpen_discrete _).preimage ((continuous_apply m).comp continuous_fst))
      apply ContinuousOn.continuousAt _ (hopen.mem_nhds ⟨rfl, rfl⟩)
      by_cases hxm : x m = true
      · refine (((continuous_removeAt m).comp continuous_fst).prodMk
          (continuous_const (y := (0 : ℕ)))).continuousOn.congr ?_
        rintro ⟨y, k⟩ ⟨hk, hym⟩
        change k = 0 at hk; subst hk
        change y m = x m at hym
        simp [hym, hxm]
      · have hxmf : x m = false := by cases h : x m <;> simp_all
        refine (((continuous_removeAt m).comp continuous_fst).prodMk
          (continuous_const (y := m + 1))).continuousOn.congr ?_
        rintro ⟨y, k⟩ ⟨hk, hym⟩
        change k = 0 at hk; subst hk
        change y m = x m at hym
        simp [hym, hxmf]
    · have hopen : IsOpen ({p : (ℕ → Bool) × ℕ | p.2 = j}) :=
        (isOpen_discrete {j}).preimage continuous_snd
      apply ContinuousOn.continuousAt _ (hopen.mem_nhds rfl)
      by_cases hjm : j ≤ m
      · refine continuous_id.continuousOn.congr ?_
        rintro ⟨y, k⟩ hk; change k = j at hk; subst hk; simp [hj0, hjm]
      · refine (continuous_fst.prodMk (continuous_const (y := j + 1))).continuousOn.congr ?_
        rintro ⟨y, k⟩ hk; change k = j at hk; subst hk; simp [hj0, hjm]

/-- The homeomorphism group of `(ℕ → Bool) × ℕ` is not a topological group in the compact-open
topology (inversion fails to be continuous at the identity). -/
theorem not_compactOpenHomeoGroup_cantorSet_prod_nat :
    ¬ CompactOpenHomeoGroup ((ℕ → Bool) × ℕ) := by
  classical
  intro h
  let : TopologicalSpace (((ℕ → Bool) × ℕ) ≃ₜ ((ℕ → Bool) × ℕ)) :=
    compactOpenHomeoTopology ((ℕ → Bool) × ℕ)
  have hcont : Continuous (fun f : ((ℕ → Bool) × ℕ) ≃ₜ ((ℕ → Bool) × ℕ) ↦ f.symm) :=
    h.continuous_symm
  let K₀ : Set ((ℕ → Bool) × ℕ) := univ ×ˢ ({0} : Set ℕ)
  have hK₀comp : IsCompact K₀ := isCompact_univ.prod isCompact_singleton
  have hK₀open : IsOpen K₀ := isOpen_univ.prod (isOpen_discrete _)
  let W₀ : Set (((ℕ → Bool) × ℕ) ≃ₜ ((ℕ → Bool) × ℕ)) :=
    {f | ∀ p ∈ K₀, f p ∈ K₀}
  have hW₀open : IsOpen W₀ := by
    have hpre : W₀ = Homeomorph.toContinuousMap ⁻¹'
        {g : C((ℕ → Bool) × ℕ, (ℕ → Bool) × ℕ) | MapsTo g K₀ K₀} := rfl
    rw [hpre]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo hK₀comp hK₀open).preimage continuous_induced_dom
  have hid_mem : Homeomorph.refl ((ℕ → Bool) × ℕ) ∈
      (fun f : ((ℕ → Bool) × ℕ) ≃ₜ ((ℕ → Bool) × ℕ) ↦ f.symm) ⁻¹' W₀ :=
    fun _ hp ↦ hp
  have hnhds : ((fun f : ((ℕ → Bool) × ℕ) ≃ₜ ((ℕ → Bool) × ℕ) ↦ f.symm) ⁻¹' W₀) ∈
      𝓝 (Homeomorph.refl ((ℕ → Bool) × ℕ)) :=
    (hW₀open.preimage hcont).mem_nhds hid_mem
  have htend : Tendsto shiftHomeo atTop (𝓝 (Homeomorph.refl ((ℕ → Bool) × ℕ))) := by
    have hind : Topology.IsInducing
        (Homeomorph.toContinuousMap :
          (((ℕ → Bool) × ℕ) ≃ₜ ((ℕ → Bool) × ℕ)) → C((ℕ → Bool) × ℕ, (ℕ → Bool) × ℕ)) :=
      ⟨rfl⟩
    rw [hind.tendsto_nhds_iff, ContinuousMap.compactOpen_eq, nhds_generateFrom]
    simp only [tendsto_iInf, tendsto_principal]
    rintro V ⟨hidV, hV⟩
    obtain ⟨K, hKcomp, U, hUopen, rfl⟩ := hV
    have hKfin : (Prod.snd '' K).Finite := (hKcomp.image continuous_snd).finite_of_discrete
    let M : ℕ := hKfin.toFinset.sup id
    have hKM : ∀ p ∈ K, p.2 ≤ M := fun p hp ↦
      Finset.le_sup (f := id) (hKfin.mem_toFinset.2 ⟨p, hp, rfl⟩)
    let K0 : Set (ℕ → Bool) := {x | (x, 0) ∈ K}
    let U0 : Set (ℕ → Bool) := {x | (x, 0) ∈ U}
    have hK0comp : IsCompact K0 := by
      have heq : K0 = Prod.fst '' (K ∩ K₀) := by
        ext x
        simp only [K0, K₀, mem_ofPred_eq, mem_image, mem_inter_iff, mem_prod, mem_univ,
          mem_singleton_iff, true_and, Prod.exists]
        exact ⟨fun h ↦ ⟨x, 0, ⟨h, rfl⟩, rfl⟩, fun ⟨_, _, ⟨h, rfl⟩, rfl⟩ ↦ h⟩
      rw [heq]
      exact (hKcomp.inter_right (isClosed_univ.prod (isClosed_discrete _))).image continuous_fst
    have hU0open : IsOpen U0 :=
      hUopen.preimage (continuous_id.prodMk continuous_const)
    have hK0U0 : K0 ⊆ U0 := fun x hx ↦ hidV hx
    have hcyl : ∀ x ∈ K0, ∃ N : ℕ, {y : ℕ → Bool | ∀ i < N, y i = x i} ⊆ U0 := fun x hx ↦ by
      have hnh := hU0open.mem_nhds (hK0U0 hx)
      rw [nhds_pi, Filter.mem_pi'] at hnh
      obtain ⟨I, t, ht, hsub⟩ := hnh
      refine ⟨I.sup id + 1, fun y hy ↦ hsub fun i hi ↦ ?_⟩
      have hilt : i < I.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
      rw [hy i hilt]
      exact mem_of_mem_nhds (ht i)
    choose Nx hNx using hcyl
    have hK0cov : K0 ⊆ ⋃ x : K0, {y : ℕ → Bool | ∀ i < Nx x.val x.property, y i = x.val i} :=
      fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, fun _ _ ↦ rfl⟩
    obtain ⟨G, hG⟩ := hK0comp.elim_finite_subcover
      (fun x : K0 ↦ {y : ℕ → Bool | ∀ i < Nx x.val x.property, y i = x.val i})
      (fun x ↦ by
        have heq : {y : ℕ → Bool | ∀ i < Nx x.val x.property, y i = x.val i} =
            ⋂ i : Fin (Nx x.val x.property), (fun y : ℕ → Bool ↦ y i.val) ⁻¹' {x.val i.val} := by
          ext y
          simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
          exact ⟨fun h i ↦ h i.val i.isLt, fun h i hi ↦ h ⟨i, hi⟩⟩
        rw [heq]
        exact isOpen_iInter_of_finite fun i ↦
          (isOpen_discrete _).preimage (continuous_apply i.val))
      hK0cov
    let N : ℕ := G.sup (fun x ↦ Nx x.val x.property)
    rw [Filter.eventually_atTop]
    refine ⟨max M N, fun m hm p hpK ↦ ?_⟩
    have hmM : M ≤ m := le_of_max_le_left hm
    have hmN : N ≤ m := le_of_max_le_right hm
    by_cases hp0 : p.2 = 0
    · rcases p with ⟨x, j⟩
      dsimp only at hp0
      subst hp0
      have hxK0 : x ∈ K0 := hpK
      have hxG := hG hxK0
      simp only [mem_iUnion] at hxG
      obtain ⟨z, hzG, hxz⟩ := hxG
      have hzN : Nx z.val z.property ≤ m :=
        le_trans (Finset.le_sup (f := fun x : K0 ↦ Nx x.val x.property) hzG) hmN
      have hmem : insertAt m true x ∈ U0 := hNx z.val z.property fun i hi ↦ by
        have him : i < m := lt_of_lt_of_le hi hzN
        simp [insertAt, him, hxz i hi]
      change shiftHomeo m (x, 0) ∈ U
      simp only [shiftHomeo]
      exact hmem
    · have hpm : p.2 ≤ m := le_trans (hKM p hpK) hmM
      have hfix : shiftHomeo m p = p := by simp [shiftHomeo, hp0, hpm]
      change shiftHomeo m p ∈ U
      rw [hfix]
      exact hidV hpK
  have hev : ∀ᶠ m in atTop, (shiftHomeo m).symm ∈ W₀ := htend hnhds
  rw [Filter.eventually_atTop] at hev
  obtain ⟨m, hm⟩ := hev
  have hmem := hm m le_rfl (fun _ ↦ false, 0) ⟨mem_univ _, rfl⟩
  have hval : (shiftHomeo m).symm (fun _ ↦ false, 0) = (removeAt m (fun _ ↦ false), m + 1) := by
    simp [shiftHomeo]
  rw [hval] at hmem
  exact Nat.succ_ne_zero m hmem.2

end CantorProdNatHomeoGroup

end TopologyByExample.TargetSpaceClosures
