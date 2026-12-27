/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Climb.Climb
public import TopologyByExample.Forcing.Capture.Mixed.Climb.Series

/-!
# Choosing a cofinal walk through a tower

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages
open NoNewReals (IsChain)

open CaptureNoNew

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}

/-- One model forms a tower. -/
theorem single_chain (hk : Model V θ K) (ha : a ∈ K) : IsChain V θ {K} := by
  refine ⟨singleton_mem hk.elem.1, isCountableIn_singleton hk.elem.1, ?_, ?_, ?_⟩
  · simpa only [ZFSet.mem_singleton, forall_eq] using hk
  · simp
  intro N hn
  obtain rfl := ZFSet.mem_singleton.mp hn
  have he : ({N} : ZFSet) ∩ N = ∅ := by
    ext x
    simp only [ZFSet.mem_inter, ZFSet.mem_singleton, ZFSet.notMem_empty, iff_false]
    rintro ⟨rfl, h⟩
    exact ZFSet.mem_irrefl _ h
  rw [he]
  exact hk.finite_mem ha (by simp) (by simp)

/-- A cofinal sequence through the cuts of a single model. -/
theorem single_climb (hk : Model V θ K) (hi : i ∈ K) (ho : i.IsOrdinal)
    (hl : Limit i) (ha : a ∈ K) (hai : a ∈ i) : Nonempty (Climb V θ {K} i a) := by
  obtain ⟨η, h, h0, he⟩ := model_ladder hk hi ho hl ha hai
  have hu : ZFSet.sUnion ({K} : ZFSet) = K := by ext x; simp
  have hv : Series V fun _ ↦ K :=
    series_of_def (R := fun _ y ↦ y = K) (by have := hk.elem.1; zfdef)
      (fun _ ↦ hk.elem.1) (fun _ _ _ ↦ Iff.rfl)
  refine ⟨single_chain hk ha, ho, hl, η, fun _ ↦ K, ?_, hv, h0, ?_, ?_,
    fun _ ↦ Or.inl rfl, fun n ↦ (ZFSet.mem_inter.mp (he n)).1⟩
  · rwa [ceiling, hu]
  · exact fun _ hn ↦ Or.inl (ZFSet.mem_singleton.mp hn)
  exact fun _ ↦ ZFSet.mem_singleton.mpr rfl

/-- If the tower has no last member, every old cut and pair of
models can be passed in a single step. -/
theorem pass_both (ht : IsChain V θ T) (ho : i.IsOrdinal) (hl : Limit i)
    (hn : ∀ K ∈ T, ∃ N ∈ T, K ∈ N)
    (ha : a ∈ ZFSet.sUnion T ∩ i) (hb : b ∈ ZFSet.sUnion T ∩ i)
    (hk : K ∈ T) (hl' : L ∈ T) :
    ∃ c ∈ ZFSet.sUnion T ∩ i, ∃ N ∈ T, a ∈ c ∧ b ∈ c ∧ K ∈ N ∧ L ∈ N ∧ c ∈ N := by
  obtain ⟨N, hN, hkN, hlN⟩ := ht.exists_common hn hk hl'
  have larger (x) (hx : x ∈ ZFSet.sUnion T ∩ i) :
      ∃ c ∈ ZFSet.sUnion T ∩ i, ∃ U ∈ T, x ∈ c ∧ K ∈ U ∧ L ∈ U ∧ c ∈ U := by
    obtain ⟨h, hxi⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨A, hA, hxa⟩ := ZFSet.mem_sUnion.mp h
    obtain ⟨U, hU, hNu, hau⟩ := ht.exists_common hn hN hA
    have hu := ht.model U hU
    have hxu := ht.subset hA hU hau hxa
    have hc := elemSubmodel_insert_mem hu.mem hu.regular hu.omega hu.elem.2.2 hxu hxu
    exact ⟨_, ZFSet.mem_inter.mpr ⟨ZFSet.mem_sUnion.mpr ⟨_, hU, hc⟩, hl.succ ho hxi⟩, _,
      hU, ZFSet.mem_insert _ _, ht.subset hN hU hNu hkN, ht.subset hN hU hNu hlN, hc⟩
  have ha' := ho.mem (ZFSet.mem_inter.mp ha).2
  have hb' := ho.mem (ZFSet.mem_inter.mp hb).2
  rcases ha'.subset_total hb' with hs | hs
  · obtain ⟨c, hc, U, hu, hh, hf⟩ := larger b hb
    exact ⟨_, hc, _, hu, ha'.mem_of_subset_of_mem (ho.mem (ZFSet.mem_inter.mp hc).2) hs hh,
      hh, hf⟩
  obtain ⟨c, hc, U, hu, hh, hf⟩ := larger a ha
  exact ⟨_, hc, _, hu, hh, hb'.mem_of_subset_of_mem (ho.mem (ZFSet.mem_inter.mp hc).2) hs hh, hf⟩

end TopologyByExample.Forcing.CaptureMixed
