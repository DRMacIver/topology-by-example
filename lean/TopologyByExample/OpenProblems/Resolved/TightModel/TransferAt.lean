/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.OpenProblems.Resolved.TightModel.OldStationary
public import TopologyByExample.OpenProblems.Resolved.TightModel.Subsets

/-!
# Preservation of diamond at a fixed regular cardinal by small forcing

Use one coordinate below κ for each pair of a condition and an ordinal.
On a ground club, every coordinate needed to decide the initial segment
is below the cut. Read the guess using the generic filter.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.HighDiamond

open TransitiveModel MillerReflect

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ μ P : ZFSet.{u}}
open NoNewReals

private theorem coordinates (hk : κ ∈ V) (hr : IsRegularUncountableIn V κ)
    (h1 : aleph1In V ∈ κ) (hp : P ∈ V) (hm : μ ∈ κ) (hs : HasInjectionIn V P μ) :
    ∃ e ∈ V, IsInjection (ZFSet.prod P κ) κ e ∧ ∃ C ∈ V, IsClubInAt κ C ∧
      ∀ a ∈ C, ∀ x ∈ a, ∀ p ∈ P, ∃ y ∈ a, ZFSet.pair (ZFSet.pair p x) y ∈ e := by
  have hpk := hasInjectionIn_trans hp (trans hk hm) hk hs
    (hasInjectionIn_of_subset (trans hk hm) (hr.1.1.1.isTransitive _ hm))
  obtain ⟨e, he, hi⟩ := hasInjectionIn_trans (prod_mem hp hk) (prod_mem hk hk) hk
    (hasInjectionIn_prod_map hp hk hk hk hpk (hasInjectionIn_refl hk))
    (hasInjectionIn_card_prod_self hk hr.1.1 hr.1.2.1)
  let T x p y := ZFSet.pair (ZFSet.pair p x) y ∈ e
  have ht : Definable3 V T := by unfold T; zfdef
  obtain ⟨C, hc, hC, hc'⟩ := club_witnesses hk hr h1 hp hm hs ht
  refine ⟨e, he, hi, C, hc, hC, fun a ha x hx p hpp ↦ (hc' a ha).2 x hx p hpp ?_⟩
  have hpx := ZFSet.pair_mem_prod.mpr ⟨hpp, hr.1.1.1.isTransitive _ (hC.1 ha) hx⟩
  exact ⟨_, apply_mem_codomain hi.1 hpx,
    pair_apply_mem (isFunction_of_isFunc hi.1) ((dom_eq_of_isFunc hi.1).symm ▸ hpx)⟩

/-- If the ground model satisfies diamond on every stationary subset of κ,
the same holds in any extension by a forcing smaller than κ, for regular κ above ω₁. -/
theorem transfer_at (hk : κ ∈ V) (hr : IsRegularUncountableIn V κ)
    (h1 : aleph1In V ∈ κ) {Q : ForcingPoset V} (hm : μ ∈ κ) (hs : HasInjectionIn V Q.P μ)
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) (hd : AllSets V κ) :
    AllSets (genericExtension V Q.P G) κ := by
  let W := genericExtension V Q.P G
  let : TransitiveModel W := transitiveModel_genericExtension hG
  have sub : V ⊆ W := subset_genericExtension Q hG.one_mem
  have hp := Q.P_mem
  obtain ⟨e, he, hi, B, hb, hB, hclose⟩ := coordinates hk hr h1 hp hm hs
  intro S hS hstat
  obtain ⟨T, ht, hT, hts⟩ := old_stationary hk hr h1 hm hs hG hS hstat
  obtain ⟨D, hd, hg⟩ := hd T ht hT
  let U (a x : ZFSet.{u}) := ∃ p ∈ genericSet Q G, ∃ y ∈ κ,
    ZFSet.pair (ZFSet.pair p x) y ∈ e ∧ ZFSet.pair a y ∈ D
  have hu : Definable2 W U := by
    have hgm : genericSet Q G ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
    have he' := sub he
    have hk' := sub hk
    have hd' := sub hd
    unfold U
    zfdef
  refine ⟨_, pairSep_mem hu (sub hk) (sub hk), fun A ha hak C hc hC ↦ ?_⟩
  obtain ⟨R, hR, hA⟩ := ground_relation hG hk ha hak
  let L (y : ZFSet.{u}) := ∃ p ∈ Q.P, ∃ x ∈ κ,
    ZFSet.pair p x ∈ R ∧ ZFSet.pair (ZFSet.pair p x) y ∈ e
  have hl : Definable1 V L := by unfold L; zfdef
  obtain ⟨E, hE, hEc, hec⟩ := old_club hk hr h1 hm hs hG hc hC
  obtain ⟨hbe, hBE⟩ := isClubInAt_inter hk hr hb hE hB hEc
  obtain ⟨a, hat, ha', hguess⟩ := hg _ (sep_mem_of_definable hl hk) ZFSet.sep_subset
    _ hbe hBE
  obtain ⟨hab, hae⟩ := ZFSet.mem_inter.mp ha'
  have haκ := hT.1 hat
  refine ⟨a, hts hat, hec hae, fun x hx ↦ ?_⟩
  have hxκ := hr.1.1.1.isTransitive _ haκ hx
  rw [pair_mem_pairSep, hA]
  constructor
  · rintro ⟨-, -, p, hpG, y, _, hpy, hdy⟩
    have hpg := (mem_genericSet hG.subset).mp hpG
    have hpp := hG.subset hpg
    obtain ⟨z, hz, hpz⟩ := hclose a hab x hx p hpp
    obtain rfl := (isFunction_of_isFunc hi.1).2 _ _ _ hpy hpz
    obtain ⟨hy, q, hq, w, hw, hrw, hqwy⟩ := ZFSet.mem_sep.mp ((hguess _ hz).mp hdy)
    have heq := hi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hpp, hxκ⟩)
      _ (ZFSet.pair_mem_prod.mpr ⟨hq, hw⟩) _ hy hpy hqwy
    exact ⟨hxκ, p, hpg, heq.symm ▸ hrw⟩
  rintro ⟨-, p, hpG, hpx⟩
  have hpp := hG.subset hpG
  obtain ⟨y, hy, hpy⟩ := hclose a hab x hx p hpp
  have hyκ := hr.1.1.1.isTransitive _ haκ hy
  exact ⟨haκ, hxκ, p, (mem_genericSet hG.subset).mpr hpG, y, hyκ, hpy, (hguess y hy).mpr
    (ZFSet.mem_sep.mpr ⟨hyκ, p, hpp, x, hxκ, hpx, hpy⟩)⟩

end TopologyByExample.Forcing.HighDiamond
