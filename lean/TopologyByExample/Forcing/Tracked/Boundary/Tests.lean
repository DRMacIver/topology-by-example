/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Boundary
public import TopologyByExample.Forcing.Tracked.Tasks
public import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.Definability.PurePairs
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countably many tests on an old fibre

Take local bases at the points of a countable dense subset of a fibre.
The resulting family of tests refines every basic clopen meeting the fibre.
If a new family of clopens covers a fibre in the sense of the hit code,
we can reflect such a refinement using only old countable sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel PPointLimit

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {A : Boundary.{u}}
  {p δ b x θ N E : ZFSet.{u}}

/-- Tests refining every basic set meeting the indicated fibre. -/
def Refines (A : Boundary.{u}) (p δ F : ZFSet.{u}) : Prop :=
  ∀ x ∈ A.T.X, A.T.At p δ x → ∀ b ∈ A.T.B, x ∈ b → ∃ c ∈ F, c ⊆ b

private theorem tests (hT : A.T.Good V) (hc : A.T.Close V) (hp : p ∈ A.T.R)
    (hδ : δ ∈ aleph1In V) :
    ∃ F ∈ cntSubsetsIn V A.T.B, A.Refines p δ F ∧
      ∀ b ∈ F, ∃ x ∈ A.T.X, A.T.At p δ x ∧ x ∈ b := by
  have ht := hT.tails_mem
  have hpV := trans hT.r_mem hp
  have hδV := trans aleph1In_mem hδ
  let D := ZFSet.sep (A.T.At p δ) A.T.X
  have hD : D ∈ V := sep_mem_of_definable (by unfold Space.At; zfdef) hT.x_mem
  obtain ⟨d, hd, hs, hdc, ha⟩ := Space.hs_of_close hT hc D hD ZFSet.sep_subset
  have hB := hT.b_mem
  obtain ⟨C, hC, hCB, hCc, hcover⟩ := Space.collect hd hdc hB
    (P := fun x B ↦ ∀ b ∈ A.T.B, x ∈ b → ∃ c ∈ B, x ∈ c ∧ c ⊆ b)
    (by zfdef) fun x hx ↦ by
      obtain ⟨B, hB', hs, hcc, hl⟩ := hT.first x (ZFSet.sep_subset (hs hx))
      exact ⟨B, (mem_cntSubsetsIn hB).mpr ⟨hB', hs, hcc⟩, hl⟩
  let F := ZFSet.sep (fun c ↦ ∃ y ∈ d, y ∈ c) C
  have hF : F ∈ V := sep_mem_of_definable (by zfdef) hC
  refine ⟨F, (mem_cntSubsetsIn hB).mpr ⟨hF, fun _ h ↦ hCB (ZFSet.sep_subset h),
    isCountableIn_of_subset hF hC ZFSet.sep_subset hCc⟩, fun x hx hax b hb hxb ↦ ?_,
      fun b hb ↦ ?_⟩
  · obtain ⟨y, hy, hyb⟩ := ha x (ZFSet.mem_sep.mpr ⟨hx, hax⟩) b hb hxb
    obtain ⟨B, hB', hh⟩ := hcover y hy
    obtain ⟨c, hc, hyc, hcb⟩ := hh b hb hyb
    exact ⟨c, ZFSet.mem_sep.mpr ⟨hB' hc, y, hy, hyc⟩, hcb⟩
  obtain ⟨-, y, hy, hyb⟩ := ZFSet.mem_sep.mp hb
  obtain ⟨hyX, hat⟩ := ZFSet.mem_sep.mp (hs hy)
  exact ⟨y, hyX, hat, hyb⟩

theorem tasks (hT : A.T.Good V) (hc : A.T.Close V) (hp : p ∈ A.T.R)
    (hδ : δ ∈ aleph1In V) :
    ∃ e ∈ V, ∃ f : ℕ → ZFSet.{u},
      (∀ i, f i ∈ A.T.B ∧ ∃ x ∈ A.T.X, A.T.At p δ x ∧ x ∈ f i) ∧
      (∀ i b, ZFSet.pair (zfNat i) b ∈ e ↔ b = f i) ∧
      ∀ x ∈ A.T.X, A.T.At p δ x → ∀ b ∈ A.T.B, x ∈ b → ∃ i, f i ⊆ b := by
  obtain ⟨F, hf, hr, h⟩ := tests hT hc hp hδ
  obtain ⟨hF, hs, hFc⟩ := (mem_cntSubsetsIn hT.b_mem).mp hf
  obtain ⟨x, hx, hax⟩ := hT.at_nonempty p hp δ hδ
  obtain ⟨b, hb, hxb⟩ := hT.cover x (hT.x_sub hx)
  obtain ⟨c, hc, -⟩ := hr x hx hax b hb hxb
  obtain ⟨e, he, f, hf, hfe, hall⟩ := Space.enumerate hF hFc ⟨c, hc⟩
  refine ⟨e, he, f, fun i ↦ ⟨hs (hf i), h _ (hf i)⟩, hfe, fun x hx hax b hb hxb ↦ ?_⟩
  obtain ⟨c, hc, hcb⟩ := hr x hx hax b hb hxb
  obtain ⟨i, rfl⟩ := hall c hc
  exact ⟨i, hcb⟩

private theorem pure_refines (X B t p a F : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ∀ x ∈ ρ X, ZFSet.pair (ZFSet.pair (ρ p) (ρ a)) x ∈ ρ t →
      ∀ b ∈ ρ B, x ∈ b → ∃ c ∈ ρ F, c ⊆ b :=
  .ball X ((rnd_pureDelta0_pairPairMem (p + 1) (a + 1) 0 (t + 1)).imp
    (.ball (B + 1) ((PureDelta0.mem 1 0).imp (.bex (F + 2) (.subset 0 1)))))

/-- Reflection above the height of an elementary submodel. The hit code may
be new but the tests witnessing a refinement are old. -/
theorem reflect (hT : A.T.Good V) (hc : A.T.Close V) (hs : V ⊆ W) (hN : Model W θ N)
    (hX : A.T.X ∈ N) (hB : A.T.B ∈ N) (ht : A.T.tails ∈ N) (hp : p ∈ A.T.R)
    (hpN : p ∈ N) (hw : aleph1In V ∈ N) (hf : cntSubsetsIn V A.T.B ∈ N) (hE : E ∈ N)
    (hh : ∃ a ∈ aleph1In V, A.Saturates p E a) (ha : ∀ u ∈ N, u ∈ aleph1In V → u ∈ δ)
    (hxa : A.T.At p δ x) (hb : b ∈ A.T.B) (hxb : x ∈ b) :
    ∃ c ∈ E, c ∈ N ∧ c ⊆ b := by
  obtain ⟨a, haN, hav, he⟩ := hN.witness hw
    (P := fun a ↦ ∃ F ∈ cntSubsetsIn V A.T.B, F ⊆ E ∧ A.Refines p a F)
    (.bex 1 ((PureDelta0.subset 0 3).and (pure_refines 4 5 6 7 1 0)))
    [cntSubsetsIn V A.T.B, E, A.T.X, A.T.B, A.T.tails, p]
    (by simp [hf, hE, hX, hB, ht, hpN]) (fun _ _ ↦ Iff.rfl) (by
      obtain ⟨a, ha, hh⟩ := hh
      obtain ⟨F, hF, hr, h⟩ := tests hT hc hp ha
      refine ⟨a, ha, F, hF, fun c hc ↦ ?_, hr⟩
      obtain ⟨y, hy, hay, hyc⟩ := h c hc
      exact hh y hy hay c (((mem_cntSubsetsIn hT.b_mem).mp hF).2.1 hc) hyc)
  obtain ⟨F, hFN, hF, hfe, hr⟩ := hN.witness hf (P := fun F ↦ F ⊆ E ∧ A.Refines p a F)
    ((PureDelta0.subset 0 1).and (pure_refines 2 3 4 5 6 0))
    [E, A.T.X, A.T.B, A.T.tails, p, a] (by simp [hE, hX, hB, ht, hpN, haN])
    (fun _ _ ↦ Iff.rfl) he
  obtain ⟨c, hcf, hcb⟩ :=
    hr x (hT.at_sub hxa).2.2 (hT.at_mono (ha a haN hav) hxa) b hb hxb
  have hcc := ((mem_cntSubsetsIn hT.b_mem).mp hF).2.2
  exact ⟨c, hfe hcf, hN.countable_subset hFN (HasInjectionIn.mono hcc hs) hcf, hcb⟩

end TopologyByExample.Forcing.Tracked.Boundary
