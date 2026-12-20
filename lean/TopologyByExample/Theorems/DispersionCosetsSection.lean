/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Data.Set.Countable
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Sections over countable zero-dimensional spaces

For open surjections onto countable zero-dimensional T₁ spaces, a countable
local base modulo inverse images suffices to extend a section from any closed
set. Closed maps from regular spaces with first countable fibres have such
bases. At each stage we shrink the open sets of permitted lifts near just one
point, keeping the prescribed choices and the choices at all earlier points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.DispersionCosets

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private structure Stage (f : X → Y) (p : Y → X) (E : Set Y) where
  allowed : Y → Set X
  isOpen : ∀ y, IsOpen (allowed y)
  locally : ∀ y, ∀ᶠ z in 𝓝 y, allowed z = allowed y
  lift : Y → X
  mem : ∀ y, lift y ∈ allowed y
  proj : ∀ y, f (lift y) = y
  agree : EqOn lift p E

variable {f : X → Y} [T1Space Y] [ZeroDimensionalSpace Y]
variable {p : Y → X} {E : Set Y}

private theorem refineStage (ho : IsOpenMap f) (hE : IsClosed E) (hc : ContinuousOn p E)
    (s : Stage f p E) (y : Y) {F : Set Y} (hF : F.Finite) {W : Set X} (hW : W ∈ 𝓝 (s.lift y)) :
    ∃ t : Stage f p E, (∀ z, t.allowed z ⊆ s.allowed z) ∧
      (∀ z ∈ insert y F, t.lift z = s.lift z) ∧ ∀ᶠ z in 𝓝 y, t.allowed z ⊆ W := by
  classical
  obtain ⟨U, hU, hUo, hUmem⟩ :=
    mem_nhds_iff.mp (inter_mem hW ((s.isOpen y).mem_nhds (s.mem y)))
  have hp : f '' U ∈ 𝓝 y := (ho U hUo).mem_nhds ⟨_, hUmem, s.proj y⟩
  have hmiss : (F \ {y})ᶜ ∈ 𝓝 y :=
    (hF.sdiff.isClosed.isOpen_compl).mem_nhds (by simp)
  have hfixed : ∀ᶠ z in 𝓝 y, z ∈ E → p z ∈ U := by
    by_cases hy : y ∈ E
    · rw [s.agree hy] at hUmem
      exact eventually_nhdsWithin_iff.mp ((hc y hy).eventually (hUo.mem_nhds hUmem))
    · filter_upwards [hE.isOpen_compl.mem_nhds hy] with z hz he using (hz he).elim
  obtain ⟨V, ⟨hV, hy⟩, hsub⟩ :=
    (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp inferInstance y).mem_iff.mp
      (inter_mem (inter_mem (inter_mem hp hmiss) hfixed) (s.locally y))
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
  have lift (z : Y) : ∃ x ∈ A z, f x = z ∧ (z ∈ insert y F ∪ E → x = s.lift z) := by
    by_cases hz : z ∈ V
    · rw [show A z = U by simp [A, hz]]
      by_cases he : z ∈ insert y F ∪ E
      · refine ⟨s.lift z, ?_, s.proj z, fun _ ↦ rfl⟩
        rcases he with (rfl | hf) | he
        · exact hUmem
        · by_cases hyz : z = y
          · exact hyz.symm ▸ hUmem
          · exact ((hsub hz).1.1.2 ⟨hf, hyz⟩).elim
        · rw [s.agree he]
          exact (hsub hz).1.2 he
      obtain ⟨x, hx, hfx⟩ := (hsub hz).1.1.1
      exact ⟨x, hx, hfx, fun hm ↦ (he hm).elim⟩
    · exact ⟨s.lift z, by simpa [A, hz] using s.mem z, s.proj z, fun _ ↦ rfl⟩
  choose g hg hproj using lift
  have agree : EqOn g p E := fun z hz ↦ ((hproj z).2 (Or.inr hz)).trans (s.agree hz)
  refine ⟨⟨A, ha, hc, g, hg, fun z ↦ (hproj z).1, agree⟩,
    fun z ↦ ?_, fun z hz ↦ (hproj z).2 (Or.inl hz), ?_⟩
  · change A z ⊆ _
    by_cases hz : z ∈ V
    · rw [show A z = U by simp [A, hz], (hsub hz).2]
      exact hU.trans inter_subset_right
    · simp [A, hz]
  · filter_upwards [hV.isOpen.mem_nhds hy] with z hz
    rw [show A z = U by simp [A, hz]]
    exact hU.trans inter_subset_left

/-- A countable local base modulo inverse images suffices to extend any section
continuous on a closed subset of a countable zero-dimensional T₁ target. -/
theorem extend_section [Countable Y] (ho : IsOpenMap f) (hs : Surjective f)
    (base : ∀ x, ∃ B : ℕ → Set X, (∀ i, B i ∈ 𝓝 x) ∧
      ∀ W ∈ 𝓝 x, ∃ i, ∃ V ∈ 𝓝 (f x), B i ∩ f ⁻¹' V ⊆ W)
    (hE : IsClosed E) (hc : ContinuousOn p E) (hp : ∀ y ∈ E, f (p y) = y) :
    ∃ g : C(Y, X), (∀ y, f (g y) = y) ∧ EqOn g p E := by
  classical
  rcases isEmpty_or_nonempty Y with h | h
  · exact ⟨⟨p, continuous_of_discreteTopology⟩, fun y ↦ isEmptyElim y, fun _ _ ↦ rfl⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Y × ℕ)
  choose B hB hb using base
  let F (n : ℕ) := (fun k ↦ (e k).1) '' Iio n
  have hF (n : ℕ) : (F n).Finite := (finite_Iio n).image _
  let start : Stage f p E :=
    ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ Eventually.of_forall fun _ ↦ rfl,
    fun y ↦ if y ∈ E then p y else surjInv hs y, fun _ ↦ mem_univ _,
    fun y ↦ by split <;> [exact hp y ‹_›; exact rightInverse_surjInv hs y],
    fun _ hy ↦ ite_eq_left hy⟩
  let step (n : ℕ) (s : Stage f p E) :=
    refineStage ho hE hc s (e n).1 (hF n) (hB (s.lift (e n).1) (e n).2)
  let S : ℕ → Stage f p E := Nat.rec start fun n s ↦ (step n s).choose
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
  have proj (y : Y) : f (g y) = y := (S _).proj y
  refine ⟨⟨g, continuous_iff_continuousAt.mpr fun y ↦ ?_⟩, proj, fun y hy ↦ (S (k y)).agree hy⟩
  intro W hW
  obtain ⟨i, V, hV, hi⟩ := hb (g y) W hW
  rw [proj] at hV
  obtain ⟨n, hn⟩ := he (y, i)
  have hnear : ∀ᶠ z in 𝓝 (e n).1,
      (S (n + 1)).allowed z ⊆ B ((S n).lift (e n).1) (e n).2 :=
    (step n (S n)).choose_spec.2.2
  rw [hn] at hnear
  rw [eq y n (by rw [hn])] at hi
  change ∀ᶠ z in 𝓝 y, g z ∈ W
  filter_upwards [hnear, hV] with z hz hzV
  exact hi ⟨hz (hmem (n + 1) z), show f (g z) ∈ V by rw [proj]; exact hzV⟩

/-- An open surjection onto a countable zero-dimensional T₁ space has a continuous
section if its source is first countable. -/
theorem exists_section [FirstCountableTopology X] [Countable Y] (ho : IsOpenMap f)
    (hs : Surjective f) : ∃ g : C(Y, X), ∀ y, f (g y) = y := by
  suffices base : ∀ x, ∃ B : ℕ → Set X, (∀ i, B i ∈ 𝓝 x) ∧
      ∀ W ∈ 𝓝 x, ∃ i, ∃ V ∈ 𝓝 (f x), B i ∩ f ⁻¹' V ⊆ W by
    obtain ⟨g, hg, -⟩ := extend_section (p := surjInv hs) ho hs base isClosed_empty
      (continuousOn_empty _) (fun y _ ↦ rightInverse_surjInv hs y)
    exact ⟨g, hg⟩
  intro x
  obtain ⟨B, hB, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  refine ⟨B, fun i ↦ (hB i).2.mem_nhds (hB i).1, fun W hW ↦ ?_⟩
  obtain ⟨i, hi⟩ := hb.mem_iff.mp hW
  exact ⟨i, univ, univ_mem, inter_subset_left.trans hi⟩

omit [T1Space Y] [ZeroDimensionalSpace Y] in
/-- For closed maps, countable bases in the fibres lift to countable local
bases modulo inverse images. -/
theorem relative_basis_of_closed [RegularSpace X] (hcl : IsClosedMap f)
    (hf : ∀ y, FirstCountableTopology (f ⁻¹' {y})) (x : X) :
    ∃ B : ℕ → Set X, (∀ i, B i ∈ 𝓝 x) ∧
      ∀ W ∈ 𝓝 x, ∃ i, ∃ V ∈ 𝓝 (f x), B i ∩ f ⁻¹' V ⊆ W := by
  let D := f ⁻¹' {f x}
  let a : D := ⟨x, rfl⟩
  let : FirstCountableTopology D := hf (f x)
  obtain ⟨U, hU, hu⟩ := (nhds_basis_opens a).exists_antitone_subbasis
  have lift (i : ℕ) : ∃ B ∈ 𝓝 x, IsClosed B ∧ (Subtype.val : D → X) ⁻¹' B ⊆ U i := by
    obtain ⟨T, ht, htu⟩ := (mem_nhds_subtype D a _).mp ((hU i).2.mem_nhds (hU i).1)
    obtain ⟨B, hb, hc, hbt⟩ := exists_mem_nhds_isClosed_subset ht
    exact ⟨B, hb, hc, (preimage_mono hbt).trans htu⟩
  choose B hb hc hbu using lift
  refine ⟨B, hb, fun W hw ↦ ?_⟩
  obtain ⟨O, how, ho, hxo⟩ := mem_nhds_iff.mp hw
  obtain ⟨i, hi⟩ := hu.mem_iff.mp ((mem_nhds_subtype D a _).mpr
    ⟨O, ho.mem_nhds hxo, Subset.rfl⟩)
  refine ⟨i, (f '' (B i \ O))ᶜ, (hcl _ ((hc i).sdiff ho)).isOpen_compl.mem_nhds ?_, ?_⟩
  · rintro ⟨z, ⟨hz, hzo⟩, he⟩
    exact hzo (hi (hbu i (show (⟨z, he⟩ : D) ∈ Subtype.val ⁻¹' B i from hz)))
  · rintro z ⟨hz, hm⟩
    exact how (by_contra fun hzo ↦ hm ⟨z, ⟨hz, hzo⟩, rfl⟩)

/-- For an open and closed surjection from a regular space to a countable
zero-dimensional T₁ space, first countability of the fibres suffices for a
continuous section. -/
theorem exists_section_of_closed [RegularSpace X] [Countable Y]
    (ho : IsOpenMap f) (hcl : IsClosedMap f) (hs : Surjective f)
    (hf : ∀ y, FirstCountableTopology (f ⁻¹' {y})) :
    ∃ g : C(Y, X), ∀ y, f (g y) = y := by
  obtain ⟨g, hg, -⟩ := extend_section (p := surjInv hs) ho hs
    (relative_basis_of_closed hcl hf) isClosed_empty (continuousOn_empty _)
    (fun y _ ↦ rightInverse_surjInv hs y)
  exact ⟨g, hg⟩

omit [T1Space Y] [ZeroDimensionalSpace Y] in
/-- A continuous open and closed image of a regular space is regular. -/
theorem regular_image [RegularSpace X] (hc : Continuous f) (ho : IsOpenMap f)
    (hcl : IsClosedMap f) (hs : Surjective f) : RegularSpace Y := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro y V hv
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨U, hu, hcu, hs⟩ := exists_mem_nhds_isClosed_subset (hc.continuousAt hv)
  exact ⟨f '' U, ho.image_mem_nhds hu, hcl _ hcu, image_subset_iff.mpr hs⟩

omit [T1Space Y] [ZeroDimensionalSpace Y] in
/-- A continuous, open and closed surjection from a regular T₁ space onto
a countable space with first countable fibres extends sections from closed sets. -/
theorem extend_section_of_closed [T3Space X] [Countable Y]
    (h : Continuous f) (ho : IsOpenMap f) (hcl : IsClosedMap f) (hs : Surjective f)
    (hf : ∀ y, FirstCountableTopology (f ⁻¹' {y}))
    (hE : IsClosed E) (hc : ContinuousOn p E) (hp : ∀ y ∈ E, f (p y) = y) :
    ∃ g : C(Y, X), (∀ y, f (g y) = y) ∧ EqOn g p E := by
  have : T1Space Y := by
    constructor
    intro y
    obtain ⟨x, rfl⟩ := hs y
    simpa only [image_singleton] using hcl {x} isClosed_singleton
  have := regular_image h ho hcl hs
  have : ZeroDimensionalSpace Y := inferInstance
  exact extend_section ho hs (relative_basis_of_closed hcl hf) hE hc hp

end TopologyByExample.DispersionCosets
