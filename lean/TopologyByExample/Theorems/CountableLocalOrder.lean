/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FirstLocalOrder
import all TopologyByExample.Theorems.ShrinkingPatch

/-!
# Countable strongly locally homogeneous spaces and torsion

Split open sets successively, keeping the remaining pieces away from successive
points of an enumeration. The resulting pairwise disjoint family is locally
finite, so supported homeomorphisms can be combined by finite compositions
near each point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

private theorem finite_patch {U : ℕ → Set X} (hd : Pairwise (Disjoint on U))
    (f : ℕ → X ≃ₜ X) (hf : ∀ n x, x ∉ U n → f n x = x) (N : ℕ) :
    ∃ g : X ≃ₜ X, (∀ n < N, EqOn g (f n) (U n)) ∧
      ∀ x, (∀ n < N, x ∉ U n) → g x = x := by
  induction N with
  | zero => exact ⟨Homeomorph.refl X, by simp, fun _ _ ↦ rfl⟩
  | succ N ih =>
    obtain ⟨g, hg, hfix⟩ := ih
    refine ⟨(f N).trans g, ?_, ?_⟩
    · intro n hn x hx
      rw [Homeomorph.trans_apply]
      rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hn) with rfl | hlt
      · exact hfix _ fun i hi hy ↦ disjoint_left.mp (hd hi.ne) hy (maps_patch_piece hf n hx)
      rw [hf _ _ (fun h ↦ disjoint_left.mp (hd hlt.ne) hx h)]
      exact hg n hlt hx
    · intro x hx
      rw [Homeomorph.trans_apply, hf _ _ (hx N (by omega))]
      exact hfix x fun n hn ↦ hx n (by omega)

private theorem continuous_local_patch {U : ℕ → Set X} (hd : Pairwise (Disjoint on U))
    (ht : ∀ x : X, ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint (U n) V)
    (f : ℕ → X ≃ₜ X) (hf : ∀ n x, x ∉ U n → f n x = x) : Continuous (patchMap U f) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  obtain ⟨V, hv, ht'⟩ := ht x
  obtain ⟨N, hn⟩ := eventually_atTop.mp ht'
  obtain ⟨g, hg, hfix⟩ := finite_patch hd f hf N
  apply g.continuous.continuousAt.congr
  filter_upwards [hv] with y hy
  by_cases h : ∃ i, y ∈ U i
  · obtain ⟨i, hi⟩ := h
    have hlt : i < N := lt_of_not_ge fun he ↦ disjoint_left.mp (hn i he) hi hy
    exact (hg i hlt hi).trans (patchMap_apply hd f hi).symm
  push Not at h
  exact (hfix y fun n _ ↦ h n).trans (patchMap_fixed fun n ↦ hf n y (h n)).symm

/-- Patch homeomorphisms supported on pairwise disjoint, locally finite sets. -/
theorem exists_locally_finite_patch (U : ℕ → Set X) (hd : Pairwise (Disjoint on U))
    (ht : ∀ x : X, ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint (U n) V)
    (f : ℕ → X ≃ₜ X) (hf : ∀ n x, x ∉ U n → f n x = x) :
    ∃ g : X ≃ₜ X, ∀ n, EqOn g (f n) (U n) := by
  have hs : ∀ n x, x ∉ U n → (f n).symm x = x :=
    fun n x hx ↦ (f n).symm_apply_eq.mpr (hf n x hx).symm
  exact ⟨{
    toFun := patchMap U f
    invFun := patchMap U fun n ↦ (f n).symm
    left_inv := leftInverse_patchMap hd hf
    right_inv := leftInverse_patchMap hd (f := fun n ↦ (f n).symm) hs
    continuous_toFun := continuous_local_patch hd ht f hf
    continuous_invFun := continuous_local_patch hd ht (fun n ↦ (f n).symm) hs
  }, fun _ _ hx ↦ patchMap_apply hd f hx⟩

/-- Inside an open set without isolated points of a countable Hausdorff space,
there is an infinite locally finite family of pairwise disjoint nonempty opens. -/
theorem exists_locally_finite_pieces [Countable X] [T2Space X] (W : Set X)
    (hw : IsOpen W) (hne : W.Nonempty) (hn : ∀ x ∈ W, ¬ IsOpen ({x} : Set X)) :
    ∃ U : ℕ → Set X, Pairwise (Disjoint on U) ∧
      (∀ x : X, ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint (U n) V) ∧
      ∀ n, IsOpen (U n) ∧ (U n).Nonempty ∧ U n ⊆ W := by
  have : Nonempty X := hne.to_type
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let D := {A : Set X // IsOpen A ∧ A.Nonempty ∧ A ⊆ W}
  have fresh (A : D) (x : X) : ∃ y ∈ A.val, y ≠ x := by
    by_contra! h
    obtain ⟨y, hy⟩ := A.property.2.1
    have hx : x ∈ A.val := h y hy ▸ hy
    exact hn x (A.property.2.2 hx) ((Subset.antisymm
      (show A.val ⊆ {x} from fun z hz ↦ h z hz) (singleton_subset_iff.mpr hx)) ▸ A.property.1)
  have step (A : D) (n : ℕ) : ∃ (B C : D) (V : Set X), B.val ⊆ A.val ∧ C.val ⊆ A.val ∧
      Disjoint C.val B.val ∧ V ∈ 𝓝 (e n) ∧ Disjoint B.val V := by
    obtain ⟨x, hx, hxe⟩ := fresh A (e n)
    obtain ⟨y, hy, hyx⟩ := fresh A x
    obtain ⟨P, Q, hp, hq, hyp, hxq, hd⟩ := t2_separation hyx
    obtain ⟨R, V, hr, hv, hxr, hev, hd'⟩ := t2_separation hxe
    refine ⟨⟨A.val ∩ (Q ∩ R), A.property.1.inter (hq.inter hr), ⟨x, hx, hxq, hxr⟩,
        inter_subset_left.trans A.property.2.2⟩,
      ⟨A.val ∩ P, A.property.1.inter hp, ⟨y, hy, hyp⟩, inter_subset_left.trans A.property.2.2⟩,
      V, inter_subset_left, inter_subset_left, ?_, hv.mem_nhds hev, ?_⟩
    · exact hd.mono inter_subset_right (fun _ h ↦ h.2.1)
    · exact hd'.mono_left (fun _ h ↦ h.2.2)
  choose B C V hb hc hd hv hs using step
  let A : ℕ → D := Nat.rec ⟨W, hw, hne, Subset.rfl⟩ fun n a ↦ B a n
  have ha : Antitone (fun n ↦ (A n).val) := antitone_nat_of_succ_le (fun n ↦ hb (A n) n)
  let U (n : ℕ) := (C (A n) n).val
  have sub {i j : ℕ} (h : i < j) : U j ⊆ (B (A i) i).val :=
    (hc (A j) j).trans (ha (show i + 1 ≤ j from h))
  have sep {i j : ℕ} (h : i < j) : Disjoint (U i) (U j) :=
    (hd (A i) i).mono_right (sub h)
  refine ⟨U, fun i j hij ↦ (lt_or_gt_of_ne hij).elim sep (fun h ↦ (sep h).symm),
    fun x ↦ ?_, fun n ↦ (C (A n) n).property⟩
  obtain ⟨i, rfl⟩ := he x
  refine ⟨_, hv (A i) i, ?_⟩
  filter_upwards [eventually_gt_atTop i] with j hj
  exact (hs (A i) i).mono_left (sub hj)

/-- A countable Hausdorff strongly locally homogeneous space whose homeomorphisms
all have finite order must be finite. -/
theorem finite_of_countable_slh_torsion (X : Type*) [TopologicalSpace X] [T2Space X]
    [StronglyLocallyHomogeneousSpace X] [TorsionHomeomorphismGroup X] [Countable X] :
    Finite X := by
  suffices DiscreteTopology X from discrete_torsionHomeo_finite
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro p
  by_contra hp
  obtain ⟨W, hw, hpw, -, hm⟩ :=
    StronglyLocallyHomogeneousSpace.out p univ isOpen_univ (mem_univ _)
  have hn (x : X) (hx : x ∈ W) : ¬ IsOpen ({x} : Set X) := by
    obtain ⟨f, hf, -⟩ := hm p hpw x hx
    intro ho
    rw [← hf] at ho
    exact hp (by simpa [Set.preimage_singleton] using ho.preimage f.continuous)
  obtain ⟨U, hd, ht, hu⟩ := exists_locally_finite_pieces W hw ⟨p, hpw⟩ hn
  choose q hq using fun n ↦ (hu n).2.1
  choose f hf hr using fun n ↦ exists_local_nonreturn (q n) (hn _ ((hu n).2.2 (hq n)))
    (U n) ((hu n).1.mem_nhds (hq n)) n
  obtain ⟨g, hg⟩ := exists_locally_finite_patch U hd ht f hf
  obtain ⟨n, hpos, he⟩ := TorsionHomeomorphismGroup.out g
  have same (i : ℕ) : g^[i] (q n) = (f n)^[i] (q n) := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [iterate_succ_apply', ih, iterate_succ_apply']
      exact hg n ((maps_patch_piece hf n).iterate i (hq n))
  exact hr n n hpos le_rfl ((same n).symm.trans (congrFun he (q n)))

end TopologyByExample.HomeoGroups
