/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Data.Set.Countable

/-!
# Sections over countable zero-dimensional spaces

An open surjection from a first countable space to a countable zero-dimensional
T₁ space has a continuous section. At each stage we shrink the open sets of
permitted lifts near just one point, keeping the choices at all earlier points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.DispersionCosets

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private structure Stage (f : X → Y) where
  allowed : Y → Set X
  isOpen : ∀ y, IsOpen (allowed y)
  locally : ∀ y, ∀ᶠ z in 𝓝 y, allowed z = allowed y
  lift : Y → X
  mem : ∀ y, lift y ∈ allowed y
  proj : ∀ y, f (lift y) = y

variable {f : X → Y} [T1Space Y] [ZeroDimensionalSpace Y]

private theorem refineStage (ho : IsOpenMap f) (s : Stage f) (y : Y) {F : Set Y} (hF : F.Finite)
    {W : Set X} (hW : W ∈ 𝓝 (s.lift y)) :
    ∃ t : Stage f, (∀ z, t.allowed z ⊆ s.allowed z) ∧
      (∀ z ∈ insert y F, t.lift z = s.lift z) ∧ ∀ᶠ z in 𝓝 y, t.allowed z ⊆ W := by
  classical
  obtain ⟨U, hU, hUo, hUmem⟩ :=
    mem_nhds_iff.mp (inter_mem hW ((s.isOpen y).mem_nhds (s.mem y)))
  have hp : f '' U ∈ 𝓝 y := (ho U hUo).mem_nhds ⟨_, hUmem, s.proj y⟩
  have hmiss : (F \ {y})ᶜ ∈ 𝓝 y :=
    (hF.sdiff.isClosed.isOpen_compl).mem_nhds (by simp)
  obtain ⟨V, ⟨hV, hy⟩, hsub⟩ :=
    (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp inferInstance y).mem_iff.mp
      (inter_mem (inter_mem hp hmiss) (s.locally y))
  let A z := if z ∈ V then U else s.allowed z
  have ha (z : Y) : IsOpen (A z) := by
    unfold A
    split <;> [exact hUo; exact s.isOpen z]
  have hc (z : Y) : ∀ᶠ w in 𝓝 z, A w = A z := by
    by_cases hz : z ∈ V
    · filter_upwards [hV.isOpen.mem_nhds hz] with w hw
      simp [A, hw, hz]
    · filter_upwards [hV.isClosed.isOpen_compl.mem_nhds hz, s.locally z] with w hw he
      simp [A, show w ∉ V from hw, hz, he]
  have lift (z : Y) : ∃ x ∈ A z, f x = z ∧ (z ∈ insert y F → x = s.lift z) := by
    by_cases hz : z ∈ V
    · rw [show A z = U by simp [A, hz]]
      by_cases he : z = y
      · subst z
        exact ⟨_, hUmem, s.proj y, fun _ ↦ rfl⟩
      obtain ⟨x, hx, hfx⟩ := (hsub hz).1.1
      exact ⟨x, hx, hfx, fun hm ↦ ((hsub hz).1.2 ⟨hm.resolve_left he, he⟩).elim⟩
    · exact ⟨s.lift z, by simpa [A, hz] using s.mem z, s.proj z, fun _ ↦ rfl⟩
  choose g hg hproj using lift
  refine ⟨⟨A, ha, hc, g, hg, fun z ↦ (hproj z).1⟩, fun z ↦ ?_, fun z ↦ (hproj z).2, ?_⟩
  · change A z ⊆ _
    by_cases hz : z ∈ V
    · rw [show A z = U by simp [A, hz], (hsub hz).2]
      exact hU.trans inter_subset_right
    · simp [A, hz]
  · filter_upwards [hV.isOpen.mem_nhds hy] with z hz
    rw [show A z = U by simp [A, hz]]
    exact hU.trans inter_subset_left

/-- An open surjection onto a countable zero-dimensional T₁ space has a continuous
section if its source is first countable. -/
theorem exists_section [FirstCountableTopology X] [Countable Y] (ho : IsOpenMap f)
    (hs : Surjective f) : ∃ g : C(Y, X), ∀ y, f (g y) = y := by
  classical
  rcases isEmpty_or_nonempty Y with h | h
  · exact ⟨⟨isEmptyElim, continuous_of_discreteTopology⟩, fun y ↦ isEmptyElim y⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Y × ℕ)
  choose B hB hb using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  let F (n : ℕ) := (fun k ↦ (e k).1) '' Iio n
  have hF (n : ℕ) : (F n).Finite := (finite_Iio n).image _
  let start : Stage f :=
    ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ Eventually.of_forall fun _ ↦ rfl,
    surjInv hs, fun _ ↦ mem_univ _, rightInverse_surjInv hs⟩
  let step (n : ℕ) (s : Stage f) := refineStage ho s (e n).1 (hF n)
    ((hB (s.lift (e n).1) (e n).2).2.mem_nhds (hB _ _).1)
  let S : ℕ → Stage f := Nat.rec start fun n s ↦ (step n s).choose
  have dec (n : ℕ) (y : Y) : (S (n + 1)).allowed y ⊆ (S n).allowed y :=
    (step n (S n)).choose_spec.1 y
  have stable (y : Y) (n : ℕ) (hy : (e n).1 = y) (m : ℕ) (hm : n ≤ m) :
      (S m).lift y = (S n).lift y := by
    induction m, hm using Nat.le_induction with
    | base => rfl
    | succ m hm ih =>
      have hmem : y ∈ insert (e m).1 (F m) := by
        rcases hm.eq_or_lt with rfl | hl
        · exact Or.inl hy.symm
        · exact Or.inr ⟨n, hl, hy⟩
      exact ((step m (S m)).choose_spec.2.1 y hmem).trans ih
  choose k hk using fun y : Y ↦ he (y, 0)
  have hk' (y : Y) : (e (k y)).1 = y := by rw [hk]
  let g (y : Y) := (S (k y)).lift y
  have eq (y : Y) (n : ℕ) (hy : (e n).1 = y) : g y = (S n).lift y :=
    (stable y (k y) (hk' y) _ (le_max_left _ n)).symm.trans
      (stable y n hy _ (le_max_right _ _))
  have hmem (n : ℕ) (y : Y) : g y ∈ (S n).allowed y := by
    have anti : Antitone fun i ↦ (S i).allowed y :=
      antitone_nat_of_succ_le fun i ↦ dec i y
    rw [← show (S (max (k y) n)).lift y = g y from stable y _ (hk' y) _ (le_max_left _ _)]
    exact anti (le_max_right _ _) ((S _).mem y)
  refine ⟨⟨g, continuous_iff_continuousAt.mpr fun y ↦ ?_⟩, fun y ↦ (S _).proj y⟩
  intro W hW
  obtain ⟨i, hi⟩ := (hb (g y)).mem_iff.mp hW
  obtain ⟨n, hn⟩ := he (y, i)
  have hnear : ∀ᶠ z in 𝓝 (e n).1,
      (S (n + 1)).allowed z ⊆ B ((S n).lift (e n).1) (e n).2 :=
    (step n (S n)).choose_spec.2.2
  rw [hn] at hnear
  rw [eq y n (by rw [hn])] at hi
  exact hnear.mono fun z hz ↦ hi (hz (hmem (n + 1) z))

end TopologyByExample.DispersionCosets
