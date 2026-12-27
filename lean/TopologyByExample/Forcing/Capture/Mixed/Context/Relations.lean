/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Context.Choose
public import TopologyByExample.Forcing.Capture.Mixed.Context.Lifts

/-!
# Representing subsets of old sets by relations on names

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
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

/-- A subset of an old set can be read from a ground relation on
candidate names and a table of their values in the old universe. -/
def Represents (U D A E F g : ZFSet.{u}) :=
  ∀ x ∈ U, x ∈ D ↔ ∃ a ∈ A, ZFSet.pair a x ∈ F ∧ ∃ q ∈ g, ZFSet.pair a q ∈ E

/-- The representation test is bounded. -/
theorem represents_test : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    Represents (ρ 1) (ρ 2) (ρ 3) (ρ 0) (ρ 4) (ρ 5) :=
  PureDelta0.ball 1 ((PureDelta0.mem 0 3).iff
    (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 1 6).and
      (PureDelta0.bex 7 (PureDelta0.pair_mem 1 0 3)))))

/-- On any collection of names in a fixed rank segment, the truth
lemma supplies the required ground relation. -/
theorem represents {P : ForcingPoset M.carrier} (hg : IsGeneric P G)
    (ha : A ∈ M.carrier) (hn : ∀ a ∈ A, IsName P.P a)
    (ht : t ∈ M.carrier) (htt : IsName P.P t) (hα : α ∈ M.carrier)
    (hs : A ⊆ vStageIn M.carrier α) (hp : P.P ⊆ vStageIn M.carrier α)
    (hf : ∀ a ∈ A, ∀ y, ZFSet.pair a y ∈ F ↔ val G a = y)
    (hu : ∀ x ∈ I, ∃ a ∈ A, val G a = x) :
    ∃ E ∈ Layout.reservoir M.carrier α, Represents I (val G t) A E F (genericSet P G) := by
  let E := ZFSet.pairSep (fun a q ↦ ForcesMem P q a t) A P.P
  have he : E ∈ M.carrier :=
    pairSep_mem (by zfdef [definable3_forcesMem P]) ha P.P_mem
  refine ⟨E, (mem_powersetIn (prod_mem (vStageIn_mem hα) (vStageIn_mem hα))).mpr
    ⟨he, ?_⟩, fun x hx ↦ ?_⟩
  · intro z hz
    obtain ⟨a, ha', q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hs ha', hp hq⟩
  constructor
  · obtain ⟨a, h, rfl⟩ := hu _ hx
    intro hy
    obtain ⟨q, hq, hh⟩ := (truth_mem hg (trans ha h) ht (hn a h) htt).mp hy
    exact ⟨_, h, (hf a h _).mpr rfl, _, (mem_genericSet hg.subset).mpr hq,
      pair_mem_pairSep.mpr ⟨h, hg.subset hq, hh⟩⟩
  · rintro ⟨a, h, hv, q, hq, hh⟩
    rw [← (hf a h _).mp hv]
    exact (truth_mem hg (trans ha h) ht (hn a h) htt).mpr
      ⟨_, (mem_genericSet hg.subset).mp hq, (pair_mem_pairSep.mp hh).2.2⟩

/-- Read an arbitrary set in a ccc lift using a relation belonging
to the ground elementary model. -/
theorem Knows.represent {P : ForcingPoset M.carrier} (hk : Knows P θ K)
    (hc : HasCCC M.carrier P) (hg : IsGeneric P G)
    (ha : A ∈ K) (hn : ∀ a ∈ A, IsName P.P a)
    (hα : α ∈ M.carrier) (hr : Layout.reservoir M.carrier α ∈ K)
    (hs : A ⊆ vStageIn M.carrier α) (hp : P.P ⊆ vStageIn M.carrier α)
    (hf : ∀ a ∈ A, ∀ y, ZFSet.pair a y ∈ F ↔ val G a = y)
    (hu : ∀ x ∈ I, ∃ a ∈ A, val G a = x)
    (hi : I ∈ genericSubmodel P K G) (hd : D ∈ genericSubmodel P K G)
    (hF : F ∈ genericSubmodel P K G) :
    ∃ E ∈ K, Represents I D A E F (genericSet P G) := by
  obtain ⟨t, ht, ht', rfl⟩ := (mem_genericSubmodel_iff _ hg.one_mem).mp hd
  obtain ⟨E, he, he', hh⟩ := (hk.lift hc hg).witness (hk.sub hg hr) represents_test
    [I, val G t, A, F, genericSet P G]
    (by simp [hi, hF, hk.sub hg ha, hk.filter hg,
      show val G t ∈ genericSubmodel P K G from
        (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨_, ht, ht', rfl⟩])
    (P := fun E ↦ Represents I (val G t) A E F (genericSet P G)) (fun _ _ ↦ Iff.rfl)
    (represents hg (hk.toModel.trans ha) hn (hk.toModel.trans ht) ht' hα hs hp hf hu)
  exact ⟨_, hk.old hc hg hr he he', hh⟩

end TopologyByExample.Forcing.CaptureMixed
