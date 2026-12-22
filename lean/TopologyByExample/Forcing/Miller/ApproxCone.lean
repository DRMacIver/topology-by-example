/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Fibre
public import TopologyByExample.Forcing.Miller.DangerDef
public import TopologyByExample.Forcing.Miller.CodeEncode
public import TopologyByExample.Forcing.Miller.Cone

/-!
# Lifting the finite family of limits to names

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace MillerApprox

open TransitiveModel

attribute [local instance] millerTreeIteration

namespace Site

variable (a : Site.{u}) {K : Set ZFSet.{u}} {p s x : ZFSet.{u}}
  {n : ℕ} {L : Finset ZFSet.{u}}

/-- The predictions work above the threshold b on every retained child
of s. C is a ground set of possible continuations. -/
structure Converges (K : Set ZFSet.{u}) (x s T U V l C b : ZFSet.{u}) : Prop where
  /-- No test is active below the threshold. -/
  late : ∀ i ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ z,
    Fault (val K U) (val K V) l i k z → b ∈ i
  /-- Each remaining high child is covered by a safe continuation. -/
  branch : ∀ i ∈ ZFSet.omega, b ∈ i → snoc s i ∈ T →
    ∃ c ∈ C, restrict c a.α ∈ K ∧ millerSubtree T (snoc s i) ⊆ val K (apply c a.α) ∧
      ∀ k ∈ ZFSet.omega, ∀ z ∈ powersetIn a.M.carrier ZFSet.omega, z ⊆ k →
        Possible a.R x k z c → ¬ Fault (val K U) (val K V) l i k z

/-- Every unmodified condition preserves the required levels. -/
theorem self_candidate (hp : p ∈ a.R.P) (hl : ∀ ξ ∈ L, ξ ∈ dom p) :
    Candidate a n L p p := by
  refine ⟨.refl hp, fun ξ hξ h G hG hg ↦ ?_⟩
  have hb := (mem_csIterP a.S a.top).mp hp
  obtain ⟨hm, hf⟩ := hb.2.2.2.2 ξ hξ (hl ξ h)
  let B := csIterStageQ a.M a.S hξ
  apply TreeIteration.refl
  rw [← TreeIteration.eval a.M hξ hG]
  change val G (apply p ξ) ∈ (B.eval hG).P
  rw [B.eval_P hG]
  exact (truth_mem hG (a.M.model.trans B.B_mem hm) B.Q_P_mem (B.B_names _ hm)
    B.Q_P_name).mpr ⟨_, hg, hf⟩

private theorem cover_candidates (hK : IsGeneric a.P K) (hp : p ∈ a.R.P)
    (hl : ∀ ξ ∈ L, ξ ∈ dom p) {C : ZFSet.{u}} (hc : C ∈ (a.M.extend _ hK).carrier)
    (hcnt : IsCountableIn (a.M.extend _ hK).carrier C)
    (hs : ∀ c ∈ C, Candidate a n L p c) :
    ∃ D ∈ a.M.carrier, IsCountableIn a.M.carrier D ∧ p ∈ D ∧ C ⊆ D ∧
      ∀ c ∈ D, Candidate a n L p c := by
  obtain ⟨E, he, hco, hce⟩ := TreeIteration.countable_cover a.M a.hα hK a.R.P_mem hc
    (fun _ h ↦ (hs _ h).1.mem_left) hcnt
  let A := ZFSet.sep (Candidate a n L p) E
  have hm : A ∈ a.M.carrier := sep_mem_of_definable (candidate_def a hp n L hl) he
  have hp' := a.M.model.trans a.R.P_mem hp
  refine ⟨insert p A, insert_mem hp' hm, isCountableIn_insert hp' hm
    (isCountableIn_of_subset hm he ZFSet.sep_subset hco), ZFSet.mem_insert _ _,
    fun c h ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨hce h, hs _ h⟩), ?_⟩
  intro c h
  rcases ZFSet.mem_insert_iff.mp h with rfl | h
  · exact a.self_candidate hp hl
  exact (ZFSet.mem_sep.mp h).2

/-- Thin at s in the initial extension. Properness then covers all the
selected continuations by a single countable ground family. -/
theorem convergence (hK : IsGeneric a.P K) (hp : p ∈ a.R.P) (ha : a.α ∈ dom p)
    (hg : restrict p a.α ∈ K) (hxm : x ∈ a.M.carrier) (hxn : IsName a.R.P x)
    (hs : s ∈ finSeqs ZFSet.omega) (n : ℕ) (L : Finset ZFSet.{u})
    (hl : ∀ ξ ∈ L, ξ ∈ dom p ∧ ξ ∉ a.δ) :
    ∃ T, MillerLeAt (a.M.extend _ hK).carrier (zfNat n) T (val K (apply p a.α)) ∧
      ∃ U ∈ a.pool, ∃ V ∈ a.pool, ∃ l ∈ ZFSet.omega, l ≠ ∅ ∧
        ∃ D ∈ a.M.carrier, IsCountableIn a.M.carrier D ∧ p ∈ D ∧
          (∀ c ∈ D, Candidate a n L p c) ∧ ∃ b, a.Converges K x s T U V l D b := by
  obtain ⟨I, hi, E, he, P, hI, hE, hev, hd, hP, hcoh, hw⟩ :=
    cone_inputs a hK hp ha hg hxm hxn n L hl s
  obtain ⟨T, hT, B, hb, hsub, hne, hfin, m, hm, C, hc, hCI, hcnt, b, hbw, hmin, hrow⟩ :=
    one_cone (a.eval_tree hK hp ha hg) (zfNat_mem_omega n) hs hi he hE hd hcoh hw
  obtain ⟨u, hu, v, hv, l, hlw, hne', hus, hvs, heq⟩ :=
    exists_code hb hsub hne hfin hm
  have hw2 : ZFSet.prod ZFSet.omega ZFSet.omega ∈ a.M.carrier := prod_mem omega_mem omega_mem
  obtain ⟨U, hU, rfl⟩ := exists_subname a.M a.P hK hw2 hu hus
  obtain ⟨V, hV, rfl⟩ := exists_subname a.M a.P hK hw2 hv hvs
  obtain ⟨D, hD, hd, hpD, hCD, hcand⟩ := a.cover_candidates (n := n) hK hp
    (fun ξ h ↦ (hl ξ h).1) hc hcnt (fun c h ↦ ((hI c).mp (hCI h)).1)
  have late (i) (hi : i ∈ ZFSet.omega) (k) (hk : k ∈ ZFSet.omega) z
      (ht : Fault (val K U) (val K V) l i k z) : b ∈ i := by
    exact (isOrdinal_omega.mem hbw).mem_of_subset_of_mem (isOrdinal_omega.mem hi)
      (hmin k hk).1 (heq i hi k hk z ht).1
  refine ⟨T, hT, U, hU, V, hV, l, hlw, hne', D, hD, hd, hpD, hcand, b, late, ?_⟩
  intro i hi hbi ht
  obtain ⟨c, hcc, hsub, hgood⟩ := hrow i hi hbi ht
  have hci := hCI hcc
  rw [hev c hci] at hsub
  refine ⟨c, hCD hcc, ((hI c).mp hci).2, hsub, ?_⟩
  intro k hk z hz hzk hpos hf
  obtain ⟨hmi, hno⟩ := heq i hi k hk z hf
  have hkm : k ∈ (a.M.extend _ hK).carrier := (a.M.extend _ hK).model.trans omega_mem hk
  have hzm := (mem_powersetIn (show ZFSet.omega ∈ a.M.carrier from omega_mem)).mp hz
  have hz' := (mem_powersetIn hkm).mpr ⟨subset_genericExtension a.P hK.one_mem hzm.1, hzk⟩
  obtain ⟨y, hy, hyz⟩ := hgood k hk hmi z hz' ((hP c hci k hk z hz').mpr hpos)
  exact hno ⟨y, hy, fun j hj ↦ (hyz j hj).symm⟩

end Site

end MillerApprox

end TopologyByExample.Forcing
