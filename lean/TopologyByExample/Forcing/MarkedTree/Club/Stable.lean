/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Club.Reduction
public import TopologyByExample.Forcing.MarkedTree.Coordinate

/-!
# Stability of the finite club step

Select the height of a reflecting submodel. Applying the reduction lemma to
the downward closure of a table shows that any entry witnessed at the height
can be reflected to a compatible entry in the model at an ancestor. Applying
this to a dense subset paired with all heights gives ordinary masterhood.
Hereditary countability of conditions gives the isomorphism requirement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MarkedTree.Club

open TransitiveModel PPointLimit ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N T S Y D q p v : ZFSet.{u}}

local notation "κ" => aleph1In V
local notation "δ" => Model.height V N

section

variable (hT : T ∈ V) (hS : S ∈ V)

local notation "Q" => poset (aleph1In_mem (M := V)) hT hS

private theorem reflect_table (h : Model V θ N) (hκ : κ ∈ N) (hP : (Q).P ∈ N)
    (hTN : T ∈ N) (ht : Labels κ T) (hSN : S ∈ N) (hr : Reflects N δ (ancestors T δ))
    (hD : D ∈ N) (hp : ZFSet.pair p δ ∈ D) (hv : (Q).Le v p) (hh : ZFSet.pair δ δ ∈ v) :
    ∃ a ∈ ancestors T δ, ∃ w ∈ (Q).P, w ∈ N ∧ ZFSet.pair w a ∈ D ∧ (Q).Compat v w := by
  have hf := down_mem_model h hκ hP hD
  obtain ⟨hv', -, hpv⟩ := (le_iff _ _ _).mp hv
  have hd : ZFSet.pair v δ ∈ down κ (Q).P D :=
    mem_down.mpr ⟨hv.mem_left, h.height_mem, p, hv.mem_right, hp, hpv⟩
  obtain ⟨a, ha, w, hw, hwD, hws, hwv⟩ := reflect_entry h hκ hP hTN ht hSN hr hf
    down_closed hv' hh hd
  obtain ⟨-, -, r, hr, hra, hrw⟩ := mem_down.mp hwD
  have hrN := (supported_iff h hκ ((mem_conditions aleph1In_mem).mp hr)).mpr (hrw.trans hws)
  refine ⟨a, ha, r, hr, hrN, hra, ?_⟩
  obtain ⟨s, hs, hsv, hsw⟩ := (compat_iff aleph1In_mem hT hS).mpr hwv
  exact ⟨s, hs, hsv, hsw.trans ((le_iff _ _ _).mpr
    ⟨(mem_conditions aleph1In_mem).mp hw, (mem_conditions aleph1In_mem).mp hr, hrw⟩)⟩

private theorem master (h : Model V θ N) (hκ : κ ∈ N) (hP : (Q).P ∈ N)
    (hTN : T ∈ N) (ht : Labels κ T) (hSN : S ∈ N) (hr : Reflects N δ (ancestors T δ))
    (hq : q ∈ (Q).P) (hh : ZFSet.pair δ δ ∈ q) :
    IsNGenericIn V Q N q ∧ Keeps Q N δ (ancestors T δ) q := by
  constructor
  · refine ⟨hq, fun D hD _ hd r hrq ↦ ?_⟩
    obtain ⟨s, hs, hsr⟩ := hd r hrq.mem_left
    have hhs := ((le_iff _ _ _).mp (hsr.trans hrq)).2.2 hh
    obtain ⟨_, -, w, _, hwN, hwD, t, ht, hts, htw⟩ :=
      reflect_table hT hS h hκ hP hTN ht hSN hr (h.prod_mem hD hκ)
        (ZFSet.pair_mem_prod.mpr ⟨hs, h.height_mem⟩) ((Q).le_refl s hsr.mem_left) hhs
    exact ⟨w, ZFSet.mem_inter.mpr ⟨(ZFSet.pair_mem_prod.mp hwD).1, hwN⟩,
      t, ht, hts.trans hsr, htw⟩
  · intro D hD p _ hp v _ hvq hvp
    obtain ⟨a, ha, w, hw, _, hwD, hwv⟩ :=
      reflect_table hT hS h hκ hP hTN ht hSN hr hD hp hvp
        (((le_iff _ _ _).mp hvq).2.2 hh)
    exact ⟨a, ha, w, hw, hwD, hwv⟩

end

/-- The finite club forcing preserves reflection at paired submodels. -/
theorem stable_poset (hT : T ∈ V) (ht : Labels κ T) (hY : Y ∈ V) :
    Stable T (poset (aleph1In_mem (M := V)) hT (target_mem aleph1In_mem hY)) := by
  intro θ N N' f d H _ hP _ _ _ hκ hd hTN hr p hp hpN
  subst d
  let h : Model V θ N := ⟨H.mem, H.regular, H.large, H.left⟩
  have hS := target_mem_model h hκ ht hP
  have hp' := (mem_poset _ _ _).mp hp
  have hδ := isOrdinal_aleph1In.mem h.height_mem
  have hq := hp'.hit h.height_mem (ready_height h hS hr)
    fun _ _ hxy ↦ permits_of_support hp' hδ ((supported_iff h hκ hp').mp hpN) hxy
  have hqP := (mem_poset aleph1In_mem hT (target_mem aleph1In_mem hY)).mpr hq
  obtain ⟨hg, hk⟩ := master hT (target_mem aleph1In_mem hY) h hκ hP hTN ht hS hr
    hqP (ZFSet.mem_insert _ _)
  refine ⟨_, (le_iff _ _ _).mpr ⟨hq, hp', fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx⟩,
    hg, ?_, hk⟩
  intro a ha haP v _ hv
  rwa [H.fix ha (hereditary ((mem_poset _ _ _).mp haP))]

end TopologyByExample.Forcing.MarkedTree.Club
