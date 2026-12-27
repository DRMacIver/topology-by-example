/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Samples
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.TreePoset.Model

/-!
# Recognising dense traces in the smaller model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

/-- Density tested on a specified set of conditions and a specified relation. -/
def DenseOn (I E D : ZFSet.{u}) :=
  ∀ p ∈ I, ∃ q ∈ D, ZFSet.pair q p ∈ E

/-- Density of a model set is equivalent to density on the model conditions. -/
theorem dense_iff (hk : Model V θ K) (hp : P.P ∈ K) (hl : P.le ∈ K) (hd : D ∈ K) :
    P.IsDense D ↔ DenseOn (P.P ∩ K) P.le (D ∩ (P.P ∩ K)) := by
  constructor
  · intro h p hpk
    obtain ⟨ha, hb⟩ := ZFSet.mem_inter.mp hpk
    obtain ⟨q, hqk, hq, hqp⟩ := hk.witness hd (PureDelta0.pair_mem 0 1 2)
      [p, P.le] (by simp [hb, hl]) (P := fun q ↦ P.Le q p) (fun _ _ ↦ Iff.rfl) (h p ha)
    exact ⟨_, ZFSet.mem_inter.mpr ⟨hq, ZFSet.mem_inter.mpr ⟨hqp.mem_left, hqk⟩⟩, hqp⟩
  intro h p hpp
  by_contra hn
  obtain ⟨q, hqk, hq, hh⟩ := hk.witness hp (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).not
    [D, P.le] (by simp [hd, hl]) (P := fun p ↦ ¬∃ q ∈ D, P.Le q p)
    (fun _ _ ↦ Iff.rfl) ⟨_, hpp, hn⟩
  obtain ⟨r, hr, hl'⟩ := h _ (ZFSet.mem_inter.mpr ⟨hq, hqk⟩)
  exact hh ⟨_, (ZFSet.mem_inter.mp hr).1, hl'⟩

/-- The family of dense traces is countable and available in the indicated universe. -/
def Traced (W : Set ZFSet.{u}) (P : ForcingPoset V) (K : ZFSet.{u}) :=
  ∃ Z ∈ W, IsCountableIn W Z ∧
    ∀ z, z ∈ Z ↔ ∃ D ∈ K, D ⊆ P.P ∧ P.IsDense D ∧ z = D ∩ K

/-- A bounded collection of intersections suffices for obtaining all
the dense traces, using only the restricted order. -/
theorem filter_dense (hk : Model V θ K) (hp : P.P ∈ K) (hl : P.le ∈ K)
    (hi : P.P ∩ K ∈ W) (he : E ∈ W)
    (ho : ∀ p ∈ P.P ∩ K, ∀ q ∈ P.P ∩ K, ZFSet.pair p q ∈ E ↔ P.Le p q)
    (ht : T ∈ W) (hc : IsCountableIn W T)
    (hs : ∀ z, z ∈ T ↔ ∃ D ∈ K, z = D ∩ (P.P ∩ K)) :
    Traced W P K := by
  let Z := ZFSet.sep (DenseOn (P.P ∩ K) E) T
  have hz : Z ∈ W := sep_mem_of_definable (by unfold DenseOn; zfdef) ht
  have hv (D) (hd : D ∈ K) :
      DenseOn (P.P ∩ K) E (D ∩ (P.P ∩ K)) ↔ P.IsDense D := by
    rw [dense_iff hk hp hl hd]
    exact forall_congr' fun p ↦ forall_congr' fun hpk ↦ exists_congr fun q ↦
      and_congr_right fun hq ↦ ho _ (ZFSet.mem_inter.mp hq).2 _ hpk
  refine ⟨_, hz, isCountableIn_of_subset hz ht ZFSet.sep_subset hc, fun z ↦ ?_⟩
  rw [ZFSet.mem_sep, hs]
  constructor
  · rintro ⟨⟨D, hd, rfl⟩, h⟩
    have hm : D ∩ P.P ∈ K := hk.sep hd (PureDelta0.mem 0 1) [P.P] (by simp [hp])
      (P := fun p ↦ p ∈ P.P) (fun _ _ ↦ Iff.rfl)
    refine ⟨_, hm, fun _ hq ↦ (ZFSet.mem_inter.mp hq).2, fun p hpp ↦ ?_, ?_⟩
    · obtain ⟨q, hq, hl⟩ := (hv D hd).mp h p hpp
      exact ⟨q, ZFSet.mem_inter.mpr ⟨hq, hl.mem_left⟩, hl⟩
    ext x
    simp only [ZFSet.mem_inter, and_assoc]
  rintro ⟨D, hd, hsub, hh, rfl⟩
  have hh' : D ∩ K = D ∩ (P.P ∩ K) := by
    ext x
    rw [ZFSet.mem_inter, ZFSet.mem_inter, ZFSet.mem_inter]
    exact and_congr_right fun h ↦ (and_iff_right (hsub h)).symm
  rw [hh']
  exact ⟨⟨_, hd, rfl⟩, (hv D hd).mpr hh⟩

end TopologyByExample.Forcing.CaptureMixed
