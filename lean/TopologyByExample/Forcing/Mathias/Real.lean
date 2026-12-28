/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.CoidealReal
public import TopologyByExample.Forcing.Mathias.Decide

/-!
# The Mathias real

The union of the stems of the conditions in a generic filter is an increasing function from `ω`
to `ω`. It eventually dominates every function of the ground model, and its range is almost
contained in or almost disjoint from every set of natural numbers of the ground model. These are
the results for selective coideals, applied to the coideal of all infinite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel

section Filter

variable {N : Set ZFSet.{u}} [TransitiveModel N] {G : Set ZFSet.{u}}
  {s t A B Z n p g : ZFSet.{u}}

/-- A generic filter for Mathias forcing is generic for the coideal of all infinite sets. -/
theorem isGeneric_parts (hG : IsGeneric (mathiasPoset N) G) :
    IsGeneric (coidealPoset (coideal_parts (N := N))) G :=
  (coidealPoset_parts (N := N)).symm ▸ hG

/-- The filter contains conditions with arbitrarily long stems. -/
theorem exists_long_mem (hG : IsGeneric (mathiasPoset N) G) (hn : n ∈ ZFSet.omega) :
    ∃ s A, Cond N s A ∧ code s A ∈ G ∧ n ∈ dom s :=
  let ⟨s, A, h, hs⟩ := Coideal.exists_long_mem (isGeneric_parts hG) hn
  ⟨s, A, h.toCond, hs⟩

/-- Two conditions of the filter have a common extension in it. -/
theorem exists_common_mem (hG : IsGeneric (mathiasPoset N) G) (h : Cond N s A)
    (hs : code s A ∈ G) (h' : Cond N t B) (ht : code t B ∈ G) :
    ∃ v X, Cond N v X ∧ code v X ∈ G ∧ Node s A v ∧ X ⊆ A ∧ Node t B v ∧ X ⊆ B :=
  let ⟨v, X, hX, hv⟩ := Coideal.exists_common_mem (isGeneric_parts hG) h.toHCond hs h'.toHCond ht
  ⟨v, X, hX.toCond, hv⟩

/-- The generic real is a function on the natural numbers. -/
theorem isFunc_real (hG : IsGeneric (mathiasPoset N) G) :
    ZFSet.IsFunc ZFSet.omega ZFSet.omega (real N G) := Coideal.isFunc_real (isGeneric_parts hG)

/-- The part of the generic real beyond the stem of a condition of the filter. -/
theorem exists_branch (hG : IsGeneric (mathiasPoset N) G) (h : Cond N s B)
    (hs : code s B ∈ G) (hn : n ∈ ZFSet.omega) (hns : n ∉ dom s) :
    ∃ t k, Node s B t ∧ k ∈ B ∧ Above t k ∧ dom t = n ∧ apply (real N G) n = k ∧
      code (snoc t k) (tail (snoc t k) B) ∈ G :=
  Coideal.exists_branch (isGeneric_parts hG) h.toHCond hs hn hns

/-- A fusion below a condition of the filter gives a condition of the filter. -/
theorem generic_fusion (hG : IsGeneric (mathiasPoset N) G) (hp : p ∈ G)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (hs : ∀ t X Y, Cond N t X → Cond N t Y → Y ⊆ X → (mathiasPoset N).Le (code t X) p →
      R t X → R t Y)
    (hd : ∀ t X, Cond N t X → (mathiasPoset N).Le (code t X) p →
      ∃ Y, Cond N t Y ∧ Y ⊆ X ∧ R t Y) :
    ∃ s B, Cond N s B ∧ code s B ∈ G ∧ (mathiasPoset N).Le (code s B) p ∧
      ∀ t, Node s B t → R t (tail t B) := by
  obtain ⟨s, A, h, rfl⟩ := mem_mathiasP.mp (hG.subset hp)
  obtain ⟨t, B, hB, hBG, ht, hBA, hall⟩ := Coideal.generic_fusion_below (isGeneric_parts hG)
    h.toHCond hp hR (fun t X Y ht hXA hX hY hYX ↦
      hs t X Y hX.toCond hY.toCond hYX (code_le_code h hX.toCond ht hXA)) fun t X ht hXA hX ↦
        let ⟨Y, hY, h'⟩ := hd t X hX.toCond (code_le_code h hX.toCond ht hXA)
        ⟨Y, hY.toHCond, h'⟩
  exact ⟨t, B, hB.toCond, hBG, code_le_code h hB.toCond ht hBA, hall⟩

/-- The generic real eventually dominates every function of the ground model. -/
theorem real_dominates (hG : IsGeneric (mathiasPoset N) G) (hg : g ∈ omegaFunsIn N) :
    ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n → apply g n ∈ apply (real N G) n :=
  Coideal.real_dominates (isGeneric_parts hG) hg

/-- The range of the generic real is almost contained in or almost disjoint from every set of
the ground model. -/
theorem real_homogeneous (hG : IsGeneric (mathiasPoset N) G) (hZ : Z ∈ N) :
    ∃ m ∈ ZFSet.omega, (∀ n ∈ ZFSet.omega, m ⊆ n → apply (real N G) n ∈ Z) ∨
      ∀ n ∈ ZFSet.omega, m ⊆ n → apply (real N G) n ∉ Z :=
  Coideal.real_homogeneous (isGeneric_parts hG) hZ

/-- Terms of the generic real beyond a stem increase. -/
theorem real_strictMono (hG : IsGeneric (mathiasPoset N) G) {i j : ZFSet.{u}}
    (hj : j ∈ ZFSet.omega) (hij : i ∈ j) : apply (real N G) i ∈ apply (real N G) j :=
  Coideal.real_strictMono (isGeneric_parts hG) hj hij

end Filter

/-- The generic real is a function on `ω` in the generic extension. -/
theorem real_mem_omegaFunsIn (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (mathiasPoset M.carrier) G) :
    real M.carrier G ∈ omegaFunsIn (M.extend _ hG).carrier := by
  have hG' := isGeneric_parts hG
  have he : (M.extend _ hG').carrier = (M.extend _ hG).carrier :=
    congrArg (genericExtension M.carrier · G)
      (congrArg ForcingPoset.P (coidealPoset_parts (N := M.carrier)))
  exact mem_omegaFunsIn.mpr ⟨he ▸ (mem_omegaFunsIn.mp (Coideal.real_mem_omegaFunsIn M _ hG')).1,
    isFunc_real hG⟩

/-- The generic real belongs to the generic extension. -/
theorem real_mem (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (mathiasPoset M.carrier) G) :
    real M.carrier G ∈ (M.extend _ hG).carrier :=
  (mem_omegaFunsIn.mp (real_mem_omegaFunsIn M hG)).1

end TopologyByExample.Forcing.Mathias
