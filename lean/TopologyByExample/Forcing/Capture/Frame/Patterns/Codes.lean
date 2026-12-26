/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Antichains

/-!
# Countable codes for countable sets in a ccc extension

For a countable subset of a ground set, use a name for an enumeration.
At each input choose a maximal antichain among conditions forcing a value.
A countable relation between conditions and ground elements then represents
the subset in the given generic extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel
open LaverHitting (definable2_positive)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
variable {M : CTM.{u}} {G : Set ZFSet.{u}}
variable {A B C D X p q r a b s t v y z w τ : ZFSet.{u}}

private theorem countable_predense (hc : HasCCC V P)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R) :
    ∃ C ∈ V, C ⊆ P.P ∧ IsCountableIn V C ∧
      ∀ n ∈ ZFSet.omega, ∀ p ∈ P.P, R n p → ∃ q ∈ C, R n q ∧ P.Compat p q := by
  let L (n A : ZFSet.{u}) := (∀ p ∈ A, R n p) ∧
    ∀ p ∈ P.P, R n p → ∃ q ∈ A, P.Compat p q
  have hP := P.P_mem
  have hc' : Definable2 V P.Compat := (P.delta0_compat 0 1).toDefinable
  have hL : Definable2 V L := by unfold L; zfdef [hR, hc']
  have hA : ∀ n ∈ ZFSet.omega, ∃ A ∈ antichainsIn V P, L n A := by
    intro n hn
    have hnm := trans (omega_mem (M := V)) hn
    have hm : ZFSet.sep (R n) P.P ∈ V := sep_mem_of_definable (by zfdef [hR]) hP
    obtain ⟨A, ha, hsub, hmax⟩ := exists_max_antichain_in_subset P hm ZFSet.sep_subset
    exact ⟨A, ha, fun _ h ↦ (ZFSet.mem_sep.mp (hsub h)).2,
      fun p hp hr ↦ hmax p (ZFSet.mem_sep.mpr ⟨hp, hr⟩)⟩
  obtain ⟨f, hfm, hf, h⟩ := exists_selector_of_definable omega_mem (antichainsIn_mem P) hL hA
  have he {A} (ha : A ∈ ran f) := (mem_antichainsIn P).mp
    (ZFSet.pair_mem_prod.mp (hf.1 (mem_ran.mp ha).choose_spec)).2
  refine ⟨_, sUnion_mem (ran_mem hfm), fun z hz ↦ ?_,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hfm)
      (hasInjectionIn_ran_of_func omega_mem hfm hf) (fun _ ha ↦ hc _ (he ha).1 (he ha).2),
    fun n hn p hp hr ↦ ?_⟩
  · obtain ⟨A, ha, hz⟩ := ZFSet.mem_sUnion.mp hz
    exact (he ha).2.1 hz
  obtain ⟨q, hq, hcomp⟩ := (h n hn).2 p hp hr
  have hfn : apply f n ∈ ran f := mem_ran.mpr ⟨n, pair_apply_mem (isFunction_of_isFunc hf)
    ((dom_eq_of_isFunc hf).symm ▸ hn)⟩
  exact ⟨q, ZFSet.mem_sUnion.mpr ⟨_, hfn, hq⟩, (h n hn).1 q hq, hcomp⟩

private theorem countable_witnesses (hc : HasCCC V P) (hG : IsGeneric P G)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (hm : ∀ n ∈ ZFSet.omega, ∀ p q, P.Le q p → R n p → R n q) :
    ∃ C ∈ V, C ⊆ P.P ∧ IsCountableIn V C ∧
      ∀ n ∈ ZFSet.omega, (∃ p ∈ G, R n p) → ∃ q ∈ C, q ∈ G ∧ R n q := by
  obtain ⟨C, hC, hsub, hcc, h⟩ := countable_predense hc hR
  refine ⟨C, hC, hsub, hcc, ?_⟩
  rintro n hn ⟨p, hp, hr⟩
  have hnm := trans (omega_mem (M := V)) hn
  have hd : Definable1 V (fun q ↦ ∃ t ∈ C, R n t ∧ P.Le q t) := by zfdef [hR, definable_le P]
  obtain ⟨q, hq, ⟨t, ht, hrt, hqt⟩, -⟩ := hG.meets_definable_denseBelow hp hd (by
    intro r hs hl
    obtain ⟨t, ht, hrt, u, hu, hur, hut⟩ := h n hn r hs (hm n hn p r hl hr)
    exact ⟨u, hu, hur, t, ht, hrt, hut⟩)
  exact ⟨t, ht, hG.upward hq (hsub ht) hqt, hrt⟩

/-- A countable relation in the ground model can code any countable subset
of a ground set in a ccc extension. -/
theorem countable_code {P : ForcingPoset M.carrier} (hc : HasCCC M.carrier P)
    (hG : IsGeneric P G) (hA : A ∈ M.carrier) (hX : X ∈ (M.extend _ hG).carrier)
    (hsub : X ⊆ A) (hcnt : IsCountableIn (M.extend _ hG).carrier X) :
    ∃ B ∈ M.carrier, B ⊆ ZFSet.prod P.P A ∧ IsCountableIn M.carrier B ∧
      ∀ y ∈ A, y ∈ X ↔ ∃ p ∈ G, ZFSet.pair p y ∈ B := by
  rcases ZFSet.eq_empty_or_nonempty X with rfl | ⟨x, hx⟩
  · exact ⟨_, empty_mem _, ZFSet.empty_subset _, isCountableIn_empty, fun _ _ ↦
      ⟨fun h ↦ (ZFSet.notMem_empty _ h).elim, fun ⟨_, _, h⟩ ↦ (ZFSet.notMem_empty _ h).elim⟩⟩
  have hV : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension P hG.one_mem
  obtain ⟨f, hf, rfl⟩ := exists_funsIn_ran_eq_of_isCountableIn hX (hV hA) hsub hcnt hx
  obtain ⟨⟨τ, hτ, hn, rfl⟩, hf⟩ := (mem_funsIn omega_mem (hV hA)).mp hf
  let F (p n y : ZFSet.{u}) := ForcesMem P p (check P.one (ZFSet.pair n y)) τ
  have hF : Definable3 M.carrier F := by
    unfold F
    zfdef [definable2_positive P hτ]
  have hr {n y} (h₁ : n ∈ ZFSet.omega) (h₂ : y ∈ A) :
      ZFSet.pair n y ∈ val G τ ↔ ∃ p ∈ G, F p n y := by
    have h := truth_mem hG (check_mem P.one_mem (pair_mem (trans omega_mem h₁) (trans hA h₂)))
      hτ (isName_check P.one_mem_P (ZFSet.pair n y)) hn
    rw [val_check hG.one_mem] at h
    exact h
  let Unique (p : ZFSet.{u}) := ∀ n ∈ ZFSet.omega, ∀ y ∈ A, ∀ z ∈ A, F p n y → F p n z → y = z
  have hu : Definable1 M.carrier Unique := by unfold Unique; zfdef [hF]
  obtain ⟨p₀, hp₀, hgood⟩ := eventually_below hG hu (fun p hp n h₁ y hy z hz h h' ↦
    (isFunction_of_isFunc hf).2 n y z ((hr h₁ hy).mpr ⟨p, hp, h⟩)
      ((hr h₁ hz).mpr ⟨p, hp, h'⟩))
  have hpm := trans P.P_mem (hG.subset hp₀)
  let R (n p : ZFSet.{u}) := P.Le p p₀ ∧ ∃ y ∈ A, F p n y
  have hR : Definable2 M.carrier R := by unfold R; zfdef [hF, definable_le P]
  obtain ⟨C, hC, hs, hcc, hall⟩ := countable_witnesses hc hG hR
    (fun _ _ _ _ hl ⟨h, y, hy, hf⟩ ↦ ⟨hl.trans h, y, hy, ForcesMem.mono hf hl⟩)
  let L (p y : ZFSet.{u}) := P.Le p p₀ ∧ ∃ n ∈ ZFSet.omega, F p n y
  let B := ZFSet.pairSep L C A
  have hB : B ∈ M.carrier := pairSep_mem (by unfold L; zfdef [definable_le P, hF]) hC hA
  refine ⟨B, hB, ?_, ?_, fun y hy ↦ ?_⟩
  · intro x hx
    obtain ⟨p, hp, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hs hp, hy⟩
  · let T (x r : ZFSet.{u}) := ∃ p ∈ C, ∃ n ∈ ZFSet.omega, ∃ y ∈ A,
      x = ZFSet.pair p y ∧ r = ZFSet.pair p n ∧ F p n y
    have hT : Definable2 M.carrier T := by unfold T; zfdef [hF]
    refine SouslinPair.countable_of_relation hB (prod_mem hC omega_mem)
      (isCountableIn_prod hC omega_mem hcc isCountableIn_omega) hT ?_ ?_
    · intro x hx
      obtain ⟨p, hp, y, hy, rfl, -, n, hn, h⟩ := ZFSet.mem_pairSep.mp hx
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp, hn⟩, p, hp, n, hn, y, hy, rfl, rfl, h⟩
    · rintro x hx x' _ r _ ⟨p, hp, n, hn, y, hy, rfl, rfl, h⟩
        ⟨p', _, n', _, z, hz, rfl, hr, h'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
      have hl := (pair_mem_pairSep.mp hx).2.2.1
      exact congrArg (ZFSet.pair p) (hgood p (hs hp) hl n hn y hy z hz h h')
  · constructor
    · intro hy'
      obtain ⟨n, hny⟩ := mem_ran.mp hy'
      have hn := (ZFSet.pair_mem_prod.mp (hf.1 hny)).1
      obtain ⟨p, hp, h⟩ := (hr hn hy).mp hny
      obtain ⟨q, hq, hqp, hq₀⟩ := hG.directed hp hp₀
      obtain ⟨r, hrC, hrG, hl, z, hz, hrz⟩ := hall n hn
        ⟨q, hq, hq₀, y, hy, ForcesMem.mono h hqp⟩
      have he := (isFunction_of_isFunc hf).2 n z y ((hr hn hz).mpr ⟨r, hrG, hrz⟩) hny
      exact ⟨r, hrG, pair_mem_pairSep.mpr ⟨hrC, hy, hl, n, hn, he ▸ hrz⟩⟩
    · rintro ⟨p, hp, h⟩
      obtain ⟨-, -, -, n, hn, h⟩ := pair_mem_pairSep.mp h
      exact mem_ran.mpr ⟨n, (hr hn hy).mpr ⟨p, hp, h⟩⟩

end TopologyByExample.Forcing.CapturePatterns
