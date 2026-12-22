/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedCommuting
public import TopologyByExample.Theorems.ArtinianMarkedCommutingSet
public import TopologyByExample.Theorems.ArtinianMarkedCutBase
public import TopologyByExample.Theorems.ArtinianMarkedPeriodic

/-!
# Finite sets of doubletons over an abelian quotient

One singleton in a suitable orbit forces a common fixed point.
Doubled endpoints can be chosen individually when they are controlled
by middle points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

variable [T0Space X] [ArtinianSpace X] [Infinite X] [AbelianHomeomorphismGroup X]

/-- Choose the isolated and closed points left as singletons.
The total group is abelian with nontrivial stabilizers and a common
fixed point. Finiteness and periodicity pass in both directions. -/
theorem realize_commuting (A B P : Prop)
    (ho : ¬A → Controlled {x : X | IsOpen ({x} : Set X)})
    (hl : ¬B → Controlled {x : X | IsClosed ({x} : Set X)})
    (hbad : P → ¬CollectionwiseHausdorffSpace X) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y),
      Nonempty (SeparationQuotient Y ≃ₜ X) ∧ ArtinianSpace Y ∧ ¬T0Space Y ∧ #Y = #X ∧
      ¬Finite (Opens Y) ∧ (SecondCountableTopology Y ↔ Countable X) ∧
      (WeightAtMostContinuum Y ↔ #X ≤ 𝔠) ∧
      (LocallyFiniteSpace Y ↔ LocallyFiniteSpace X) ∧
      (LocallyCountableSpace Y ↔ LocallyCountableSpace X) ∧
      (PseudonormalSpace Y ↔ PseudonormalSpace X) ∧ (¬HasCutPoint X → ¬HasCutPoint Y) ∧
      ¬LocallyInjectivelyPathConnectedSpace Y ∧
      (A → IsolatedCuts X → HasCutPoint X → HasCutPoint Y) ∧
      (HasIsolatedPoint Y ↔ A ∨ (B ∧ ∃ x, IsClopen ({x} : Set X))) ∧
      (HasClosedPoint Y ↔ (B ∧ HasClosedPoint X) ∨ P) ∧
      (VanDouwenDSpace Y ↔ B ∧ VanDouwenDSpace X) ∧
      (CollectionwiseHausdorffSpace Y ↔ ¬B ∨ CollectionwiseHausdorffSpace X) ∧
      AbelianHomeomorphismGroup Y ∧ (FiniteHomeomorphismGroup X ↔ FiniteHomeomorphismGroup Y) ∧
      (TorsionHomeomorphismGroup X ↔ TorsionHomeomorphismGroup Y) ∧
      (∀ y : Y, ∃ f : Y ≃ₜ Y, f y = y ∧ f ≠ Homeomorph.refl Y) ∧
      HomeomorphismFixedPointProperty Y := by
  classical
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  obtain ⟨_, _, hd, -⟩ := two_middle (X := X)
  obtain ⟨a, b, c, ha, hna, hpair⟩ := choose hd
  have hb (hP : P) := (hpair (hbad hP)).1
  have hnb (hP : P) := (hpair (hbad hP)).2.2.2.2.1
  let D := {x : X | (¬A ∧ IsOpen ({x} : Set X) ∧ ¬IsClosed ({x} : Set X)) ∨
    (¬B ∧ IsClosed ({x} : Set X) ∧ ¬(P ∧ x = b))}
  have hf : D.Finite := (finite_ends X).subset fun _ h ↦
    h.imp (fun h ↦ h.2.1) (fun h ↦ h.2.1)
  have hc : Controlled D := by
    rintro x (hx | hx)
    · exact ho hx.1 x hx.2.1
    exact hl hx.1 x hx.2.1
  obtain ⟨E, d, e, z, hE, hd, he, hed, hz, hend, hforce⟩ :=
    controlled_marks hf hc (fun _ hx h ↦
      hx.elim (fun h' ↦ h.1 h'.2.1) (fun h' ↦ h.2 h'.2.1))
  obtain ⟨Y, t, p, m, h, hs, hr, -⟩ :=
    with_marks (fun x ↦ x ∉ E) (show (1 : Cardinal.{u}) < 2 from Cardinal.one_lt_two)
  have h₂ (x : X) (hx : x ∈ E) : m x ≠ 1 := fun h' ↦ (hs x).mp h' hx
  have hm (x : X) : m x ≤ 2 := by
    by_cases hx : m x = 1
    · exact hx.trans_le Cardinal.one_lt_two.le
    exact (hr _ hx).le
  have hfin (x : X) : m x < ℵ₀ := (hm x).trans_lt ofNat_lt_aleph0
  have hcl (x : X) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ B ∨ (P ∧ x = b) := by
    rw [hs, hend x (fun h' ↦ h'.2 hx)]
    by_cases hB : B <;> simp [D, hx, hB]
  have hC (hB : B) (x : X) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ B :=
    iff_of_true ((hcl x hx).mpr (Or.inl hB)) hB
  have hi (f : X ≃ₜ X) (hsize : ∀ x, m x = m (f x)) (x : X) : x ∈ E ↔ f x ∈ E :=
    not_iff_not.mp (by rw [← hs, ← hs, hsize])
  have hX := aleph0_le_mk X
  have hcut : A → IsolatedCuts X → HasCutPoint X → HasCutPoint Y := by
    apply keep_isolated_cut h
    intro x hA hx hn
    rw [hs, hend _ (fun h' ↦ h'.1 hx)]
    simp [D, hA, hn]
  refine ⟨Y, t, ⟨h.quotientHomeomorph⟩, h.artinian_iff.mpr inferInstance,
    fun hy ↦ h₂ d hd (h.t0_iff.mp hy d), ?_, ?_, h.second_iff, h.weight_iff,
    h.locallyFinite_iff.trans (and_iff_left hfin),
    h.locallyCountable_iff.trans (and_iff_left (fun x ↦ (hfin x).le)),
    pseudo_countable h (fun x ↦ (hfin x).le), no_cut h, ?_, hcut, ?_, ?_, ?_, ?_, ?_,
    finite_group_iff h (hE.subset fun x hx ↦ by_contra fun he ↦ hx ((hs x).mpr he)) hfin,
    periodic_iff h hE (κ := 1) (fun x hx ↦ (hs x).mpr hx) (n := 2) (by simpa using hm),
    two_nontrivial h (h₂ _ hd) (h₂ _ he) hed, ?_⟩
  · exact le_antisymm ((h.cardinality_le hX).mpr
      ⟨le_rfl, fun x ↦ (hfin x).le.trans hX⟩) (mk_le_of_surjective h.surjective)
  · intro hfin
    have := h.finiteOpens_iff.mp hfin
    exact _root_.not_finite X
  · intro hl
    exact hna (h.local_paths_iff.mp hl a ha ((hfin a).trans aleph0_lt_continuum)).1
  · rw [h.endpoints.1]
    constructor
    · rintro ⟨x, hx, h₁⟩
      by_cases h' : IsClosed ({x} : Set X)
      · rcases (hcl _ h').mp h₁ with hB | ⟨hP, rfl⟩
        · exact Or.inr ⟨hB, x, h', hx⟩
        exact (hnb hP hx).elim
      exact Or.inl (by_contra fun hA ↦ (hs _).mp h₁
        ((hend _ (fun h' ↦ h'.1 hx)).mpr (Or.inl ⟨hA, hx, h'⟩)))
    rintro (hA | ⟨hB, x, h'⟩)
    · refine ⟨a, ha, (hs a).mpr ?_⟩
      rw [hend _ (fun h' ↦ h'.1 ha)]
      simp [D, hA, hna]
    exact ⟨x, h'.2, (hcl _ h'.1).mpr (Or.inl hB)⟩
  · rw [h.endpoints.2]
    constructor
    · rintro ⟨x, hx, h₁⟩
      exact ((hcl x hx).mp h₁).imp (fun hB ↦ ⟨hB, ⟨x, hx⟩⟩) And.left
    rintro (⟨hB, hX⟩ | hP)
    · obtain ⟨x, hx⟩ := hX.exists_isClosed
      exact ⟨x, hx, (hcl _ hx).mpr (Or.inl hB)⟩
    exact ⟨b, hb hP, (hcl _ (hb hP)).mpr (Or.inr ⟨hP, rfl⟩)⟩
  · by_cases hB : B
    · exact dSpace_all h (hC hB)
    refine iff_of_false ?_ (fun h' ↦ hB h'.1)
    apply not_dSpace h (a := a) (b := b) (c := c) (B := P)
    · exact fun x hx ↦ (hcl x hx).trans (or_iff_right hB)
    intro hP
    obtain ⟨-, hcl, -, -, -, hcb⟩ := hpair (hbad hP)
    exact ⟨hcl, hcb⟩
  · by_cases hB : B
    · exact cwh_all h (hC hB)
    refine iff_of_true (h.collectionwiseHausdorff_iff.mpr ?_) (Or.inl hB)
    intro x y z _ _ hy h₁ hz h₂
    exact (((hcl y hy).mp h₁).resolve_left hB).2.trans
      (((hcl z hz).mp h₂).resolve_left hB).2.symm
  · exact abelian_restricted h hm fun f hsize x hx ↦
      (hforce f (hi f hsize)).2 x (by_contra fun h' ↦ hx ((hs x).mpr h'))
  exact h.hfpp_iff.mpr fun f hsize ↦ ⟨z, (hforce f (hi f hsize)).1, (hs z).mpr hz⟩

end TopologyByExample.MarkedFibres.InfiniteBase
