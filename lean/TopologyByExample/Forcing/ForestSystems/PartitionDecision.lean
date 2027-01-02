/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.PartitionRooted
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finite decision with initial levels fixed

Apply rooted finite decision above every node of the next level. After filling the finitely many
refinements to a common domain, graft them to the initial levels of the original system.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit CccPrecaliber

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R p D : ZFSet.{u}}

/-- Finite predensity below a refinement that fixes the initial levels and keeps a prescribed
lower bound on the remaining norms. -/
theorem exists_finite_predense_above_level (hT : IsThinTree V T R) (hne : ∃ x, x ∈ T)
    (hp : p ∈ conds V T R) (n k : ℕ) (hn : NormFrom T R p (3 ^ (n + 2)) k)
    (hD : D ∈ V) (hDsub : D ⊆ conds V T R)
    (hopen : ∀ r ∈ D, ∀ q ∈ conds V T R, Below q r → q ∈ D)
    (hdense : ∀ r ∈ conds V T R, Below r p → ∃ d ∈ D, Below d r) :
    ∃ q ∈ conds V T R, Below q p ∧ (∀ j ≤ k, ∀ E a, Nd q j E a ↔ Nd p j E a) ∧
      NormFrom T R q n k ∧ ∃ H ∈ fin V (conds V T R), H ⊆ D ∧ Predense V T R q H := by
  have hC := conds_mem hT.mem hT.rel_mem
  obtain ⟨hpV, hps⟩ := (mem_conds hT.mem).mp hp
  let D' := ZFSet.sep (fun r ↦ r ∈ D ∨ ¬ ∃ d ∈ conds V T R, Below d r ∧ Below d p)
    (conds V T R)
  have hD' : D' ∈ V := sep_mem_of_definable (by zfdef [def_below]) hC
  have hopen' : ∀ r ∈ D', ∀ q ∈ conds V T R, Below q r → q ∈ D' := by
    intro r hr q hq hqr
    refine ZFSet.mem_sep.mpr ⟨hq, (ZFSet.mem_sep.mp hr).2.imp
      (fun h ↦ hopen r h q hq hqr) ?_⟩
    exact fun h h' ↦ h (h'.imp fun d h ↦ ⟨h.1, h.2.1.trans hqr, h.2.2⟩)
  have hdense' : ∀ r ∈ conds V T R, ∃ d ∈ D', Below d r := by
    intro r hr
    by_cases h : ∃ d ∈ conds V T R, Below d r ∧ Below d p
    · obtain ⟨d, hd, hdr, hdp⟩ := h
      obtain ⟨q, hq, hqd⟩ := hdense d hd hdp
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hDsub hq, .inl hq⟩, hqd.trans hdr⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr h⟩, .refl⟩
  let ι := {z : ZFSet.{u} // ∃ E a, z = ZFSet.pair E a ∧ Nd p (k + 1) E a}
  have hι : Finite ι := (hps.level (k + 1)).to_subtype
  choose E a he hE using fun s : ι ↦ s.property
  have hnd {E' a'} (h : Nd p (k + 1) E' a') : ∃ s : ι, E s = E' ∧ a s = a' := by
    let s : ι := ⟨_, E', a', rfl, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (he s)
    exact ⟨s, h1.symm, h2.symm⟩
  have hpart (s : ι) : ∃ t ∈ conds V T R, Below t p ∧ Nd t 0 (E s) (a s) ∧
      NormFrom T R t n 0 ∧ ∃ U ∈ fin V (conds V T R), U ⊆ D' ∧ Predense V T R t U := by
    obtain ⟨r, hr, hrp, -, hrE, hnorm, -⟩ := exists_part hT hp (hE s)
    obtain ⟨t, ht, htr, htE, htn, U, hU, hUD, hpre⟩ := exists_rooted_finite_predense hT hne hr
      hrE n (hnorm _ k hn (Nat.le_succ k)) hD' ZFSet.sep_subset hopen' hdense'
    exact ⟨t, ht, htr.trans hrp, htE, htn, U, hU, hUD, hpre⟩
  choose t ht htp htr htn U hU hUD hpre using hpart
  obtain ⟨A, hA, hAs⟩ := exists_cone hT.mem fun s : ι ↦ isCone_dm hT.mem (ht s)
  have hAt s x (hx : InDom (t s) x) : x ∈ A :=
    hAs s ((mem_dm ((mem_conds hT.mem).mp (ht s)).2).mpr hx)
  have hAp x (hx : InDom p x) : x ∈ A := by
    obtain ⟨E', a', hn⟩ := hps.exists_nd (k + 1)
    obtain ⟨s, -, -⟩ := hnd hn
    exact hAt s x ((htp s).1 x hx)
  choose q hq hqt hqA hqr hqn _ _ using fun s ↦ exists_fill (e₀ := ∅) hT (ht s) (htr s)
    hA (hAt s) (by simp) (ZFSet.empty_subset _) (fun x hx ↦ (ZFSet.notMem_empty x hx).elim) 0
  have hem (F : ZFSet.{u}) : F ∪ ∅ = F := ZFSet.ext fun x ↦ ZFSet.mem_union.trans
    (or_iff_left (ZFSet.notMem_empty x))
  simp only [hem] at hqr
  have hqs s := ((mem_conds hT.mem).mp (hq s)).2
  have hroot' {s E' a'} (h : Nd (q s) 0 E' a') : E' = E s ∧ a' = a s := by
    obtain ⟨F, b, _, he⟩ := (hqs s).root
    exact ⟨(he _ _ h).1.trans (he _ _ (hqr s)).1.symm,
      (he _ _ h).2.trans (he _ _ (hqr s)).2.symm⟩
  obtain ⟨C, hCV, -, hCe⟩ := exists_isFiniteIn_of_finite (M := V) (Set.finite_range q) (by
    rintro _ ⟨s, rfl⟩
    exact ((mem_conds hT.mem).mp (hq s)).1)
  have hCe' : {q | q ∈ C} = Set.range q := Set.ext hCe
  have hCq s : q s ∈ C := (hCe _).mpr ⟨s, rfl⟩
  have hgr : Grafts T R p k C (· ∈ A) := by
    refine ⟨hps, fun r hr ↦ ?_, hCe' ▸ Set.finite_range q, fun r hr x ↦ ?_, hAp,
      fun r hr E' a' h ↦ ?_, fun r hr r' hr' E₁ a₁ E₂ a₂ h1 h2 hc ↦ ?_, fun E' a' h ↦ ?_⟩
    · obtain ⟨s, rfl⟩ := (hCe r).mp hr
      exact hqs s
    · obtain ⟨s, rfl⟩ := (hCe r).mp hr
      exact hqA s x
    · obtain ⟨s, rfl⟩ := (hCe r).mp hr
      obtain ⟨rfl, rfl⟩ := hroot' h
      exact hps.pred (hE s)
    · obtain ⟨s, rfl⟩ := (hCe r).mp hr
      obtain ⟨s', rfl⟩ := (hCe r').mp hr'
      obtain ⟨rfl, rfl⟩ := hroot' h1
      obtain ⟨rfl, rfl⟩ := hroot' h2
      obtain ⟨h3, h4⟩ := hps.sep (hE s) (hE s') hc
      rw [show s = s' from Subtype.ext (by rw [he s, he s', h3, h4])]
    · obtain ⟨E₁, a₁, h1, h2⟩ := hps.exists_above (Nat.le_succ k) h
      obtain ⟨s, rfl, rfl⟩ := hnd h1
      exact ⟨q s, hCq s, _, _, hqr s, h2⟩
  obtain ⟨q', hq'V, hq'⟩ := exists_graft hT.mem hpV hCV hgr
  have hq'C := (mem_conds hT.mem).mpr ⟨hq'V, hq'.isSys hgr⟩
  have hq'p : Below q' p := hq'.below hgr (fun r hr ↦ by
    obtain ⟨s, rfl⟩ := (hCe r).mp hr
    exact (hqt s).trans (htp s)) fun j _ E' a' h ↦ ⟨j, E', a', h, .self⟩
  have htail : NormFrom T R q' n (k + 1) := hq'.normFrom (i := 0) fun r hr ↦ by
    obtain ⟨s, rfl⟩ := (hCe r).mp hr
    exact hqn s n 0 0 (htn s) fun _ _ ↦ Nat.zero_le _
  have hnorm : NormFrom T R q' n k := by
    intro j hj E' a' h
    by_cases hj' : j = k
    · subst j
      refine hq'.norm_mid fun Y hY hc ↦ ?_
      have hn' := hn k le_rfl E' a' ((hq'.low le_rfl).mp h)
      have hle : n ≤ 3 ^ (n + 2) := (Nat.lt_pow_self (by decide : 1 < 3)).le.trans
        (Nat.pow_le_pow_right (by decide : 0 < 3) (by omega))
      obtain ⟨F, b, hF, ha⟩ := (hn'.mono hle) Y hY hc
      obtain ⟨s, rfl, rfl⟩ := hnd hF
      exact ⟨q s, hCq s, _, _, hqr s, ha⟩
    · exact htail j (by omega) E' a' h
  let J : Set ZFSet.{u} := {u | ∃ s : ι, u ∈ U s ∧ u ∈ D}
  have hJ : J.Finite := (Set.finite_iUnion fun s : ι ↦ ((mem_fin hC).mp (hU s)).2).subset
    fun u ⟨s, hu, _⟩ ↦ Set.mem_iUnion.mpr ⟨s, hu⟩
  obtain ⟨H, hHV, -, hHe⟩ := exists_isFiniteIn_of_finite (M := V) hJ fun u ⟨_, _, hu⟩ ↦
    TransitiveModel.trans hD hu
  have hHD : H ⊆ D := by
    intro u hu
    obtain ⟨_, _, h⟩ := (hHe u).mp hu
    exact h
  refine ⟨q', hq'C, hq'p, fun j hj _ _ ↦ hq'.low hj, hnorm, H,
    (mem_fin hC).mpr ⟨fun u hu ↦ hDsub (hHD hu), hJ.subset fun u hu ↦ (hHe u).mp hu⟩,
    hHD, fun r hr hrq ↦ ?_⟩
  obtain ⟨r₁, hr₁, i, hi⟩ := hq'.exists_partBelow hgr ((mem_conds hT.mem).mp hr).2 hrq
  obtain ⟨s, rfl⟩ := (hCe r₁).mp hr₁
  obtain ⟨F, b, hF, hb⟩ := hi i le_rfl
  obtain ⟨r₂, hr₂, hr₂r, -, -, -, hr₂s⟩ := exists_part hT hr hF
  obtain ⟨g, hg, r₃, hr₃, h₁, h₂⟩ := hpre s r₂ hr₂ ((hr₂s _ hb).trans (hqt s))
  have hgD : g ∈ D := (ZFSet.mem_sep.mp (hUD s hg)).2.resolve_right fun h ↦
    h ⟨r₃, hr₃, h₂, ((h₁.trans hr₂r).trans hrq).trans hq'p⟩
  exact ⟨g, (hHe g).mpr ⟨s, hg, hgD⟩, r₃, hr₃, h₁.trans hr₂r, h₂⟩

assert_standard_axioms exists_finite_predense_above_level

end TopologyByExample.Forcing.CompactLSpaces
