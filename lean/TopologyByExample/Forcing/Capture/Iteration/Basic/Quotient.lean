/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lift
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Antichains
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Projection

/-!
# The quotient over an initial segment

Keep precisely the conditions whose restrictions belong to the prefix
filter. With the induced order this is the usual quotient. A generic
for the longer iteration is itself generic for the quotient over its
projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel
open LaverHitting (definable2_positive)

open CapturePatterns

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
variable {G H : Set ZFSet.{u}}

/-- To meet a definable class it suffices that every member of the filter has
a strengthening in it, possibly outside the filter. -/
theorem generic_hit (hG : IsGeneric P G) {R : ZFSet.{u} → Prop} (hR : Definable1 V R)
    (h : ∀ p ∈ G, ∃ q, P.Le q p ∧ R q) : ∃ q ∈ G, R q := by
  by_contra! hn
  obtain ⟨p, hp, hp'⟩ := eventually_below hG (R := fun p ↦ ¬ R p) hR.not hn
  obtain ⟨q, hl, hq⟩ := h p hp
  exact hp' q hl.mem_left hl hq

namespace Plan.Iter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
variable {i j f p q : ZFSet.{u}} (I : C.Iter f i) (J : C.Iter f j)

/-- The underlying set of conditions of the quotient. -/
def remaining (_ : C.Iter f i) (J : C.Iter f j) (G : Set ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ restrict p j ∈ genericSet J.poset G) (C.pool i)

/-- Membership in the quotient is tested by restricting to the prefix. -/
theorem mem_remaining (hG : IsGeneric J.poset G) :
    p ∈ I.remaining J G ↔ C.Valid i p ∧ restrict p j ∈ G := by
  rw [remaining, ZFSet.mem_sep, mem_pool, mem_genericSet hG.subset]

/-- The set of remaining conditions is internal to the intermediate extension. -/
theorem remaining_mem (hG : IsGeneric J.poset G) :
    I.remaining J G ∈ (M.extend _ hG).carrier := by
  have h := subset_genericExtension J.poset hG.one_mem
  have hj : j ∈ (M.extend _ hG).carrier := h J.mem
  have ha : genericSet J.poset G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  exact sep_mem_of_definable (by zfdef) (h I.poset.P_mem)

/-- The quotient poset in the intermediate extension. -/
def quotient (hG : IsGeneric J.poset G) : ForcingPoset (M.extend _ hG).carrier where
  P := I.remaining J G
  le := ZFSet.pairSep I.poset.Le (I.remaining J G) (I.remaining J G)
  one := ∅
  P_mem := I.remaining_mem J hG
  le_mem := by
    have h : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
    exact pairSep_mem (definable_le (I.poset.lift h)) (I.remaining_mem J hG) (I.remaining_mem J hG)
  one_mem := empty_mem _
  one_mem_P := by
    refine (I.mem_remaining J hG).mpr ⟨C.empty_valid i, ?_⟩
    rw [(C.empty_valid j).cut_eq fun _ h ↦ h]
    exact hG.one_mem
  le_subset := by
    intro z hz
    obtain ⟨p, hp, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  le_refl := fun _ hp ↦ pair_mem_pairSep.mpr ⟨hp, hp,
    I.poset.le_refl _ (ZFSet.mem_sep.mp hp).1⟩
  le_trans := by
    intro p q r hpq hqr
    obtain ⟨hp, -, hl⟩ := pair_mem_pairSep.mp hpq
    obtain ⟨-, hr, hl'⟩ := pair_mem_pairSep.mp hqr
    exact pair_mem_pairSep.mpr ⟨hp, hr, I.poset.le_trans hl hl'⟩
  le_one := by
    intro p hp
    refine pair_mem_pairSep.mpr ⟨hp, (I.mem_remaining J hG).mpr ⟨C.empty_valid i, ?_⟩,
      I.poset.le_one _ (ZFSet.mem_sep.mp hp).1⟩
    rw [(C.empty_valid j).cut_eq fun _ h ↦ h]
    exact hG.one_mem

/-- Quotient membership in terms of the original conditions. -/
theorem mem_quotient (hG : IsGeneric J.poset G) :
    p ∈ (I.quotient J hG).P ↔ C.Valid i p ∧ restrict p j ∈ G := I.mem_remaining J hG

/-- The quotient order is induced by the full order. -/
theorem quotient_le (hG : IsGeneric J.poset G) : (I.quotient J hG).Le p q ↔
    p ∈ (I.quotient J hG).P ∧ q ∈ (I.quotient J hG).P ∧ I.poset.Le p q :=
  pair_mem_pairSep

/-- An original generic is a filter in the quotient over its projection. -/
theorem quotient_filter (h : j ⊆ i) (hH : IsGeneric I.poset H) :
    IsFilter (I.quotient J (I.project_generic J h hH)) H := by
  have hG := I.project_generic J h hH
  have hs : ∀ p ∈ H, p ∈ (I.quotient J hG).P := fun _ hp ↦
    (I.mem_quotient J hG).mpr ⟨I.mem_iff.mp (hH.subset hp), I.cut_mem_project J h hH hp⟩
  refine ⟨fun _ hp ↦ hs _ hp, hH.one_mem, ?_, ?_⟩
  · intro p q hp _ hpq
    have hl := ((I.quotient_le J hG).mp hpq).2.2
    exact hH.upward hp hl.mem_right hl
  intro p q hp hq
  obtain ⟨r, hr, h₁, h₂⟩ := hH.directed hp hq
  exact ⟨r, hr, (I.quotient_le J hG).mpr ⟨hs r hr, hs p hp, h₁⟩,
    (I.quotient_le J hG).mpr ⟨hs r hr, hs q hq, h₂⟩⟩

/-- An original generic is generic for the quotient over its projection. -/
theorem quotient_generic (h : j ⊆ i) (hH : IsGeneric I.poset H) :
    IsGeneric (I.quotient J (I.project_generic J h hH)) H := by
  have hG := I.project_generic J h hH
  refine ⟨I.quotient_filter J h hH, ?_⟩
  intro D hD hd
  obtain ⟨τ, hτ, hn, rfl⟩ := hD
  let R (p : ZFSet.{u}) := ∃ q ∈ I.poset.P, I.poset.Le p q ∧
    ForcesMem J.poset (restrict p j) (check J.poset.one q) τ
  have hP := I.poset.P_mem
  have hj := J.mem
  have hR : Definable1 M.carrier R := by
    unfold R
    zfdef [definable_le I.poset, definable2_positive J.poset hτ]
  have hf (q : ZFSet.{u}) (hq : q ∈ I.poset.P) :
      q ∈ val (C.project j H) τ ↔ ∃ u ∈ C.project j H,
        ForcesMem J.poset u (check J.poset.one q) τ := by
    have hh := truth_mem hG (check_mem J.poset.one_mem (trans hP hq)) hτ
      (isName_check J.poset.one_mem_P q) hn
    rw [val_check hG.one_mem] at hh
    exact hh
  have hh : ∀ p ∈ H, ∃ r, I.poset.Le r p ∧ R r := by
    intro p hp
    obtain ⟨q, hq, hqp⟩ := hd p ((I.quotient_filter J h hH).subset hp)
    obtain ⟨hq', -, hl⟩ := (I.quotient_le J hG).mp hqp
    obtain ⟨hq'', hqg⟩ := (I.mem_quotient J hG).mp hq'
    obtain ⟨u, hu, hfu⟩ := (hf q hl.mem_left).mp hq
    obtain ⟨v, hv, hvu, hvq⟩ := hG.directed hu hqg
    have hqv := I.splice_le J h hq'' hvq
    refine ⟨_, I.poset.le_trans hqv hl, q, hl.mem_left, hqv, ?_⟩
    rw [splice_cut (J.mem_iff.mp (hG.subset hv))]
    exact ForcesMem.mono hfu hvu
  obtain ⟨p, hp, q, hq, hl, hforce⟩ := generic_hit hH hR hh
  exact ⟨q, hH.upward hp hq hl, (hf q hq).mpr ⟨_, I.cut_mem_project J h hH hp, hforce⟩⟩

end Plan.Iter

end TopologyByExample.Forcing.CaptureIteration
