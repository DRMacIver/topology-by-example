/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CapturePatterns.NoNew
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.CoherentTree.ProductChain
import TopologyByExample.Forcing.CoherentTree.Iteration

/-!
# Moving a distributive factor past a ccc order

A forcing adding no countable subsets of old sets still has this property
after a ccc order if that order stays ccc after the forcing. Commute the
two factors and use countable codes for names in the ccc extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
variable {A X D E : ZFSet.{u}}

/-- It suffices to check countable subsets of ordinals to prove that no
countable subsets of sets of the smaller model were added. -/
theorem old_of_old_ordinals (h : V ⊆ W) (hA : A ∈ V) (hX : X ∈ W)
    (hs : X ⊆ A) (hc : IsCountableIn W X)
    (ho : ∀ α ∈ V, ZFSet.IsOrdinal α → ∀ x ∈ W, x ⊆ α → IsCountableIn W x → x ∈ V) :
    X ∈ V := by
  obtain ⟨α, hα, hαo, f, hf, hi, hsur⟩ := exists_hasBijectionIn_ordinal hA
  let x := ZFSet.sep (fun i ↦ ∃ y ∈ X, ZFSet.pair i y ∈ f) α
  have hfw := h hf
  have hx : x ∈ W := sep_mem_of_definable (by zfdef) (h hα)
  have hxc : IsCountableIn W x := by
    refine SouslinPair.countable_of_relation hx hX hc (R := fun i y ↦ ZFSet.pair i y ∈ f)
      (by zfdef) (fun _ h ↦ (ZFSet.mem_sep.mp h).2) ?_
    exact fun i hi' j hj y hy ↦ hi.2 i (ZFSet.mem_sep.mp hi').1 j (ZFSet.mem_sep.mp hj).1 y (hs hy)
  have hxv := ho α hα hαo x hx ZFSet.sep_subset hxc
  have he : X = ZFSet.sep (fun y ↦ ∃ i ∈ x, ZFSet.pair i y ∈ f) A := by
    ext y
    rw [ZFSet.mem_sep]
    constructor
    · intro hy
      obtain ⟨i, hi, hiy⟩ := hsur.2 y (hs hy)
      exact ⟨hs hy, i, ZFSet.mem_sep.mpr ⟨hi, y, hy, hiy⟩, hiy⟩
    · rintro ⟨_, i, hi', hiy⟩
      obtain ⟨-, z, hz, hiz⟩ := ZFSet.mem_sep.mp hi'
      exact (isFunction_of_isFunc hi.1).2 i z y hiz hiy ▸ hz
  rw [he]
  exact sep_mem_of_definable (by zfdef) hA

/-- The no-new-countable-subsets property survives moving a factor past
an order which it keeps ccc. -/
theorem noNew_after (hP : NoNewReals.NoNew P)
    (hc : ∀ G (hG : IsGeneric P G), HasCCC (M.extend P hG).carrier
      (Q.lift (subset_genericExtension P hG.one_mem))) (hH : IsGeneric Q H) :
    NoNewReals.NoNew (M := M.extend Q hH)
      (P.lift (subset_genericExtension Q hH.one_mem)) := by
  let N := M.extend Q hH
  let P' : ForcingPoset N.carrier := P.lift (subset_genericExtension Q hH.one_mem)
  intro G hG A hA X hX hs hcnt
  obtain ⟨hG₀, hcomm⟩ := prod_generic_comm M Q P hH P' rfl rfl rfl hG
  let W := M.extend P hG₀
  let Q' : ForcingPoset W.carrier := Q.lift (subset_genericExtension P hG₀.one_mem)
  obtain ⟨hH', he⟩ := hcomm Q' rfl rfl rfl
  have hV : N.carrier ⊆ (N.extend P' hG).carrier := subset_genericExtension P' hG.one_mem
  refine old_of_old_ordinals hV hA hX hs hcnt ?_
  intro α hα hαo x hx hxα hxc
  have hα₀ := (isOrdinal_mem_genericExtension_iff hH hαo).mp hα
  have hMW : M.carrier ⊆ W.carrier := subset_genericExtension P hG₀.one_mem
  rw [he] at hx hxc
  obtain ⟨B, hB, hsub, hbc, h⟩ := countable_code (hc G hG₀) hH' (hMW hα₀) hx hxα hxc
  have hB₀ := hP G hG₀ _ (prod_mem Q.P_mem hα₀) B hB hsub hbc
  exact read_code hH hα₀ hB₀ hxα h

/-- The same conclusion follows from the chain condition of the product. -/
theorem noNew_after_ccc (hn : NoNewReals.NoNew P) (hP : HasCCC M.carrier P)
    (hc : HasCCC M.carrier (prodPoset P Q)) (hH : IsGeneric Q H) :
    NoNewReals.NoNew (M := M.extend Q hH)
      (P.lift (subset_genericExtension Q hH.one_mem)) := by
  refine noNew_after hn (fun G hG A hA ha ↦ ?_) hH
  exact thinIn_of_prod_hasCCC hP (CoherentTree.prod_hasCCC_comm hc) hG A hA ha.1 ha.2

/-- In particular a pattern order still adds no countable subsets after
any ccc order lifted from before the preparation. -/
theorem poset_noNew_after_ccc {hD : D ∈ M.carrier} (hG : IsGeneric (prep hD) G)
    (hE : E ∈ (M.extend _ hG).carrier) (hQ : HasCCC M.carrier Q)
    (hH : IsGeneric (Q.lift (subset_genericExtension _ hG.one_mem) :
      ForcingPoset (M.extend _ hG).carrier) H) :
    NoNewReals.NoNew (M := (M.extend _ hG).extend _ hH)
      (((generic_system hG).poset hE).lift (subset_genericExtension _ hH.one_mem)) :=
  noNew_after_ccc (poset_noNew hG hE) (poset_ccc hG hE) (poset_prod_ccc hG hE hQ) hH

end TopologyByExample.Forcing.CapturePatterns
