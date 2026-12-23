/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTransition.Marking
public import TopologyByExample.Forcing.CaptureIteration.Reflect
public import TopologyByExample.Forcing.CoherentTree.ProductChain
public import TopologyByExample.Forcing.CoherentTree.Iteration

/-!
# Control of the vertical orders by the remaining patterns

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

open CaptureMarks

/-- Commuting a product test past the quotient. -/
theorem keeps_after {N : CTM.{u}} {P Z B : ForcingPoset N.carrier}
    (hc : Keeps P (prodPoset Z B)) (hg : IsGeneric Z G) :
    Keeps (M := N.extend Z hg) (later P (subset_genericExtension _ hg.one_mem))
      (later B (subset_genericExtension _ hg.one_mem)) := by
  intro J hj A ha hd
  let P' := later P (W := (N.extend Z hg).carrier) (subset_genericExtension _ hg.one_mem)
  obtain ⟨hj₀, hh⟩ := prod_generic_comm N Z P hg P' rfl rfl rfl hj
  have hw : N.carrier ⊆ (N.extend P hj₀).carrier := subset_genericExtension _ hj₀.one_mem
  obtain ⟨hg', he⟩ := hh (later Z hw) rfl rfl rfl
  have h : HasCCC (N.extend P hj₀).carrier (prodPoset (later Z hw) (later B hw)) :=
    fun x hx hh ↦ hc J hj₀ x hx hh
  have h' := thinIn_of_prod_hasCCC ((ReflectsCompat.left _ _).ccc h)
    (CoherentTree.prod_hasCCC_comm h) hg' A (he ▸ ha) hd.1 hd.2
  rwa [← he] at h'

/-- The same statement expressed in the given horizontal universe. -/
theorem keeps_across (c : Cut P Q) (hg : IsGeneric Q G)
    {R B : ForcingPoset (M.extend P (c.generic hg)).carrier}
    (hc : Keeps R (prodPoset (quotient c (c.generic hg)) B)) :
    Keeps (M := M.extend Q hg) (later R (c.extension G)) (later B (c.extension G)) := by
  have he := model_eq (M := (M.extend _ (c.generic hg)).extend _ (quotient_generic c hg))
    (N := M.extend Q hg) (quotient_world c hg)
  have ht {U W : CTM.{u}} (he : U = W)
      {h₁ : (M.extend P (c.generic hg)).carrier ⊆ U.carrier}
      {h₂ : (M.extend P (c.generic hg)).carrier ⊆ W.carrier}
      (hv : Keeps (M := U) (later R h₁) (later B h₁)) :
      Keeps (M := W) (later R h₂) (later B h₂) := by
    subst W
    exact hv
  exact ht he (keeps_after hc (quotient_generic c hg))

/-- Keeping a product ccc keeps its first factor ccc. -/
theorem Keeps.left {B : ForcingPoset M.carrier} (h : Keeps P (prodPoset Q B)) : Keeps P Q :=
  fun J hj ↦ (ReflectsCompat.left _ (later B (W := (M.extend P hj).carrier)
    (subset_genericExtension _ hj.one_mem))).ccc (fun A ha hd ↦ h J hj A ha hd)

end TopologyByExample.Forcing.CaptureMixed

