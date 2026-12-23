/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTransition.World
public import TopologyByExample.Forcing.CapturePatterns.Commute

/-!
# Preservation of countable sets through the two factors

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages CaptureLift

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q : ForcingPoset M.carrier} {R : ForcedPosetData M P} {G J H : Set ZFSet.{u}}
  {A B C D E F I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {t₀ : Presented R i}

open CaptureStart

/-- Countable transitive models with the same underlying sets agree. -/
theorem model_eq {N : CTM.{u}} (he : M.carrier = N.carrier) : M = N := by
  cases M
  cases N
  cases he
  rfl

/-- No new countable sets implies preservation of the first uncountable ordinal. -/
theorem preserves_one (h : CaptureMarks.Quiet P) : PreservesOne P :=
  fun G hg ↦ (h G hg).aleph1

/-- The no-new-countable-sets property of the vertical forcing holds
after a horizontal forcing which stays ccc. -/
theorem quiet_vertical (h : CaptureMarks.Quiet P) (hc : Keeps P Q) (hg : IsGeneric Q G) :
    CaptureMarks.Quiet (M := M.extend Q hg)
      (later P (subset_genericExtension _ hg.one_mem)) :=
  fun J hj ↦ ⟨subset_genericExtension _ hj.one_mem,
    CapturePatterns.noNew_after (P := P) (Q := Q) (fun _ hp ↦ (h _ hp).old) hc hg J hj⟩

/-- Conversely, if both forcings add no countable sets, the horizontal
forcing still adds none in the vertical extension. -/
theorem quiet_horizontal (hp : CaptureMarks.Quiet P) (hq : CaptureMarks.Quiet Q)
    (hc : Keeps P Q) (hg : IsGeneric P G) :
    CaptureMarks.Quiet (M := M.extend P hg)
      (later Q (subset_genericExtension _ hg.one_mem)) := by
  let U := M.extend P hg
  let Q' := later Q (W := U.carrier) (subset_genericExtension _ hg.one_mem)
  intro J hj
  obtain ⟨hj₀, hh⟩ := prod_generic_comm M P Q hg Q' rfl rfl rfl hj
  let P' := later P (W := (M.extend Q hj₀).carrier) (subset_genericExtension _ hj₀.one_mem)
  obtain ⟨hg', he⟩ := hh P' rfl rfl rfl
  have hv := (hq _ hj₀).transitive (quiet_vertical hp hc hj₀ _ hg')
  rw [← he] at hv
  have hw : U.carrier ⊆ (U.extend Q' hj).carrier := subset_genericExtension Q' hj.one_mem
  refine ⟨hw, fun A ha X hx hs hcnt ↦
    CapturePatterns.old_of_old_ordinals hw ha hx hs hcnt ?_⟩
  intro α hα ho x hxx hsub hct
  exact (hp _ hg).sub (hv.old α ((isOrdinal_mem_genericExtension_iff hg ho).mp hα)
    _ hxx hsub hct)

/-- The vertical forcing stays quiet in the full horizontal extension. -/
theorem quiet_across (c : Cut P Q) (hg : IsGeneric Q G)
    {R : ForcingPoset (M.extend P (c.generic hg)).carrier}
    (h : CaptureMarks.Quiet R) (hc : Keeps R (quotient c (c.generic hg))) :
    CaptureMarks.Quiet (M := M.extend Q hg) (later R (c.extension G)) := by
  have hf := quiet_vertical h hc (quotient_generic c hg)
  have he := model_eq (M := (M.extend _ (c.generic hg)).extend _ (quotient_generic c hg))
    (N := M.extend Q hg) (quotient_world c hg)
  have ht {U W : CTM.{u}} (he : U = W)
      {h₁ : (M.extend P (c.generic hg)).carrier ⊆ U.carrier}
      {h₂ : (M.extend P (c.generic hg)).carrier ⊆ W.carrier}
      (hv : CaptureMarks.Quiet (M := U) (later R h₁)) :
      CaptureMarks.Quiet (M := W) (later R h₂) := by
    subst W
    exact hv
  exact ht he hf

/-- Two successive quiet forcings give a quiet tagged step. -/
theorem step_quiet (t : Presented R i) (hn : Normal P) (hp : CaptureMarks.Quiet P)
    (hr : ∀ G, ∀ hg : IsGeneric P G, CaptureMarks.Quiet (R.eval hg)) :
    CaptureMarks.Quiet t.poset := by
  intro J hj
  have hg := (CaptureLift.cut t hn).generic hj
  rw [step_world t hn hj hg]
  exact (hp _ hg).transitive (hr _ hg _ (second_generic t hj hg))

/-- Preservation of the chain condition composes. -/
theorem step_keeps (t : Presented R i) (hn : Normal P)
    (hr : ∀ G, ∀ hg : IsGeneric P G,
      Keeps (R.eval hg) (later Q (subset_genericExtension _ hg.one_mem))) :
    Keeps t.poset Q := by
  intro J hj A ha hA
  have hg := (CaptureLift.cut t hn).generic hj
  have he := step_world t hn hj hg
  have h := hr _ hg _ (second_generic t hj hg) A (he ▸ ha) hA
  rwa [← he] at h

end TopologyByExample.Forcing.CaptureMixed

