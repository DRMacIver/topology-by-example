/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Forest
import TopologyByExample.Forcing.Model.DependentChoice

/-!
# Meeting countably many dense sets in a countable forest

Choose a descending sequence of trees inside the model. The common nodes form a
pruned tree, so an internal branch through them meets every requirement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J S T I f x : ZFSet.{u}}

/-- Branch membership is definable from the tree and the point. -/
theorem definable_body : Definable2 V InTreeBody := by
  have h := rndBinSeqs_mem (M := V)
  unfold InTreeBody
  zfdef

/-- A branch through a smaller tree is also a branch through a larger tree. -/
theorem body_mono (h : InTreeBody x S) (hle : S ⊆ T) : InTreeBody x T :=
  fun _ hs h' ↦ hle (h _ hs h')

omit [TransitiveModel V] in
private theorem child (h : IsSacksTree V T) {s : ZFSet.{u}} (hs : s ∈ T) :
    ∃ b ∈ zfNat.{u} 2, snoc s b ∈ T := by
  obtain ⟨u, hu, hsu, h0, -⟩ := h.exists_split hs
  by_cases he : s = u
  · exact ⟨_, empty_mem_zfNat_two, he.symm ▸ h0⟩
  obtain ⟨hi, hle⟩ := exists_snoc_subset_of_ssubset
    (h.subset_finSeqs hs) (h.subset_finSeqs hu) hsu he
  obtain ⟨m, -, hf⟩ := mem_finSeqs.mp (h.2.1 hu)
  have hb := apply_mem_codomain hf ((dom_eq_of_isFunc hf) ▸ hi)
  exact ⟨_, hb, h.prefix_mem hu
    (rndBinSeqs_subset_finSeqs (snoc_mem_rndBinSeqs (h.2.1 hs) hb)) hle⟩

private theorem descending (hf : ∀ i ∈ ZFSet.omega.{u}, apply f (insert i i) ⊆ apply f i)
    {m n : ℕ} (h : m ≤ n) : apply f (zfNat n) ⊆ apply f (zfNat m) := by
  induction n, h using Nat.le_induction with
  | base => exact fun _ h ↦ h
  | succ n _ ih => exact fun _ h ↦ ih (hf _ (zfNat_mem_omega n) h)

/-- The intersection of a descending sequence of trees has an internal branch. -/
theorem common_branch (hf : f ∈ V) (ht : ∀ i ∈ ZFSet.omega.{u}, IsSacksTree V (apply f i))
    (hle : ∀ i ∈ ZFSet.omega.{u}, apply f (insert i i) ⊆ apply f i) :
    ∃ x ∈ cantorRealsIn V, ∀ i ∈ ZFSet.omega.{u}, InTreeBody x (apply f i) := by
  let R (s : ZFSet.{u}) := ∀ i ∈ ZFSet.omega.{u}, s ∈ apply f i
  let A := ZFSet.sep R rndBinSeqs
  have hd : Definable1 V R := by unfold R; zfdef [def_app, app_mem]
  have ha : A ∈ V := sep_mem_of_definable hd rndBinSeqs_mem
  have h (s) : s ∈ A ↔ R s := by
    refine ⟨fun e ↦ (ZFSet.mem_sep.mp e).2, fun e ↦ ZFSet.mem_sep.mpr ⟨?_, e⟩⟩
    exact (ht _ ZFSet.omega_zero).2.1 (e _ ZFSet.omega_zero)
  have hp : rndIsPrunedTree A := by
    refine ⟨⟨ZFSet.sep_subset, fun s hs m hm hl ↦ (h _).mpr fun i hi ↦ ?_⟩,
      (h _).mpr fun i hi ↦ (ht i hi).2.2.1, fun s hs ↦ ?_⟩
    · have hsi := (h s).mp hs i hi
      exact (ht _ hi).prefix_mem hsi
        (restrict_mem_finSeqs ((ht _ hi).subset_finSeqs hsi) hl hm) ZFSet.sep_subset
    by_cases h0 : R (snoc s ∅)
    · exact ⟨_, empty_mem_zfNat_two, (h _).mpr h0⟩
    refine ⟨_, zfNat_one_mem_two, (h _).mpr ?_⟩
    unfold R at h0
    push Not at h0
    obtain ⟨i, hi, h0⟩ := h0
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    intro j hj
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    have hk := zfNat_mem_omega.{u} (max i j)
    obtain ⟨b, hb, h'⟩ := child (ht _ hk) ((h s).mp hs _ hk)
    rcases mem_zfNat_two_iff.mp hb with rfl | rfl
    · exact (h0 (descending hle (le_max_left _ _) h')).elim
    exact descending hle (le_max_right _ _) h'
  obtain ⟨x, hx, hx'⟩ := exists_branch_of_rndIsPrunedTree ha hp
  exact ⟨_, hx, fun i hi ↦ body_mono hx' fun _ hs ↦ (h _).mp hs i hi⟩

/-- For each index a dense collection of trees. -/
structure DenseTests (V : Set ZFSet.{u}) (J I : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  defn : Definable2 V R
  dense : ∀ i ∈ I, ∀ T ∈ J, ∃ S ∈ J, S ⊆ T ∧ R i S

/-- An internal branch through a given tree meeting all the tests. -/
theorem DenseTests.branch {R : ZFSet.{u} → ZFSet.{u} → Prop} (h : DenseTests V J I R)
    (hJ : Forest V J) (hi : I ∈ V) (hc : IsCountableIn V I) (ht : T ∈ J) :
    ∃ x ∈ cantorRealsIn V, InTreeBody x T ∧ ∀ i ∈ I, ∃ S ∈ J, InTreeBody x S ∧ R i S := by
  obtain ⟨E, he, he'⟩ := hc
  let Step (n S U : ZFSet.{u}) := U ⊆ S ∧ ∀ i ∈ I, apply E i = n → R i U
  have hd : Definable3 V Step := by unfold Step; zfdef [def_app, app_mem, h.defn]
  obtain ⟨f, hf, hff, hf0, hstep⟩ := exists_sequence_of_definable hJ.mem ht hd
    fun n _ S hs ↦ by
      by_cases hex : ∃ i ∈ I, apply E i = n
      · obtain ⟨i, hi, rfl⟩ := hex
        obtain ⟨U, hu, hle, h'⟩ := h.dense _ hi _ hs
        exact ⟨_, hu, hle, fun _ hj heq ↦ (he'.apply_inj hj hi heq).symm ▸ h'⟩
      exact ⟨_, hs, fun _ h ↦ h, fun _ hi e ↦ (hex ⟨_, hi, e⟩).elim⟩
  obtain ⟨x, hx, hb⟩ := common_branch hf (fun _ hi ↦ hJ.tree (apply_mem_codomain hff hi))
    fun _ hi ↦ (hstep _ hi).1
  refine ⟨_, hx, hf0 ▸ hb _ ZFSet.omega_zero, fun i hi ↦ ?_⟩
  have hn := apply_mem_codomain he'.1 hi
  have hs := ZFSet.omega_succ hn
  exact ⟨_, apply_mem_codomain hff hs, hb _ hs, (hstep _ hn).2 _ hi rfl⟩

end TopologyByExample.Forcing.CaptureVertices
