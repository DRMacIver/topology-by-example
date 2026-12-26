/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Ground
public import TopologyByExample.Forcing.OstaszewskiFull.Basic
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.OstaszewskiFull.Families
import all TopologyByExample.Forcing.SubOstaszewski.Internal

/-!
# A full system of neighbourhoods from diamond

Let `f` be a map of `ω₁` onto the finite subsets of `ω₁`. A diamond sequence `D` gives the list of
the families `f[D b]`. We take a system which treats at each infinite stage the families of the list
with smaller or equal indices. If no finitely many sets of the system meet all members of a family,
then this holds up to `b` for the subsets of `b` with indices below `b`, for all `b` in a closed
unbounded set. The list guesses the family at such an ordinal, so that all later points are limits
of the family. A full system is dense and countably compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel NeighbourhoodSystem TreePoset PPointLimit

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T Y b d f s w : ZFSet.{u}}

/-- All members of the finite set `s` of indices are bounded in a limit ordinal. -/
private theorem exists_below (hs : s ∈ codes M) (hsb : Below s d ZFSet.omega) (hd0 : d ≠ ∅)
    {C : ZFSet.{u}} (ho : ZFSet.IsOrdinal d) (hd : d ∈ aleph1In M)
    (h : ∀ β ∈ d, ∃ γ ∈ C, β ∈ γ ∧ γ ∈ d) : ∃ γ ∈ C, γ ∈ d ∧ Below s γ ZFSet.omega := by
  have hWo := isOrdinal_aleph1In (M := M)
  have hdd {β : ZFSet.{u}} (hβ : β ∈ d) := hWo.isTransitive.mem_trans hβ hd
  obtain ⟨t, ht⟩ := exists_decode (prod_mem aleph1In_mem omega_mem) (M := M) (z := s) (by
    rw [mem_nsvFinSubsetsIn (prod_mem aleph1In_mem omega_mem), ← mem_b3FinSubsetsIn
      (prod_mem aleph1In_mem omega_mem)]
    exact hs)
  have hmem {p : ZFSet.{u}} (hp : p ∈ s) : ∃ q ∈ t, q.1.toZFSet ∈ d ∧
      p = ZFSet.pair q.1.toZFSet (zfNat q.2) := by
    obtain ⟨a, ha, k, hk, rfl⟩ := hsb p hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    have he := (ho.mem ha).toZFSet_rank_eq
    rw [← he] at hp ha ⊢
    exact ⟨(a.rank, k), (ht _ _).mp hp, ha, rfl⟩
  rcases t.eq_empty_or_nonempty with rfl | hne
  · obtain ⟨β, hβ⟩ := (ZFSet.eq_empty_or_nonempty d).resolve_left hd0
    obtain ⟨γ, hγ, -, hγd⟩ := h β hβ
    exact ⟨γ, hγ, hγd, fun p hp ↦ by simpa using hmem hp⟩
  obtain ⟨q, hq, hmax⟩ := t.exists_max_image Prod.fst hne
  have hqd : q.1.toZFSet ∈ d := by
    obtain ⟨a, ha, k, -, he⟩ := hsb _ ((ht q.1 q.2).mpr hq)
    exact (ZFSet.pair_inj.mp he).1 ▸ ha
  obtain ⟨γ, hγ, hqγ, hγd⟩ := h _ hqd
  refine ⟨γ, hγ, hγd, fun p hp ↦ ?_⟩
  obtain ⟨q', hq', -, rfl⟩ := hmem hp
  refine ⟨_, ?_, _, zfNat_mem_omega q'.2, rfl⟩
  rcases (hmax q' hq').lt_or_eq with hlt | he
  · exact (ho.mem hγd).isTransitive.mem_trans (Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt) hqγ
  · exact he ▸ hqγ

/-- The infinite ordinals `b` such that no finitely many sets below `b` meet all members of `Y`
which are subsets of `b` with an index below `b`. -/
private theorem isClubIn_reflect (hT : T ∈ M) (hf : f ∈ M)
    (hff : IsSurjection (aleph1In M) (finSets M) f) (hY : Y ∈ M) (hYs : Y ⊆ finSets M)
    (hYu : Unbdd M T Y) :
    ∃ C ∈ M, IsClubIn M C ∧ ∀ b ∈ C, ZFSet.omega ⊆ b ∧ ∀ s ∈ codes M, Below s b ZFSet.omega →
      ∃ F ∈ Y, F ⊆ b ∧ (∃ x ∈ b, ZFSet.pair x F ∈ f) ∧ Miss M T s F := by
  have h1 := aleph1In_mem (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hc := codes_mem (N := M)
  have hms := definable_miss hT
  have hWo := isOrdinal_aleph1In (M := M)
  let P (b : ZFSet.{u}) := ZFSet.omega.{u} ⊆ b ∧ ∀ s ∈ codes M, Below s b ZFSet.omega →
    ∃ F ∈ Y, F ⊆ b ∧ (∃ x ∈ b, ZFSet.pair x F ∈ f) ∧ Miss M T s F
  refine ⟨ZFSet.sep P (aleph1In M), sep_mem_of_definable (by unfold P Below; zfdef [hms]) h1,
    ⟨ZFSet.sep_subset, fun α hα ↦ ?_,
      fun α hα hα0 h ↦ ZFSet.mem_sep.mpr ⟨hα, ?_, fun s hs hsb ↦ ?_⟩⟩,
    fun b hb ↦ (ZFSet.mem_sep.mp hb).2⟩
  · obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := M) [codes M, T, Y, f, α, finSets M]
      (by simp [hc, hT, hY, hf, trans h1 hα, finSets_mem])
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
    obtain ⟨hCK, hTK, hYK, hfK, hαK, hSK⟩ := hk
    have h1K := hK.aleph1 hCK
    have hwK := hK.omega_mem hCK
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hK.height_mem, fun n hn ↦ mem_height
      (hK.countable_subset hwK isCountableIn_omega hn) (omega_subset_alephNatIn 1 hn),
      fun s hs hsb ↦ ?_⟩, mem_height hαK hα⟩
    have hsK : s ∈ K := hK.finite_mem hCK (mem_codes.mp hs).2 fun p hp ↦ by
      obtain ⟨a, ha, k, hk, rfl⟩ := hsb p hp
      exact hK.pair (ZFSet.mem_inter.mp ha).1 (hK.countable_subset hwK isCountableIn_omega hk)
    obtain ⟨F, hFK, hF, hsF⟩ := hK.witness hYK (P := Miss M T s)
      (PureDelta0.ball 0 (delta0_cov 2 3 4 0 5).not) [aleph1In M, T, s, ZFSet.omega]
      (by simp [h1K, hTK, hsK, hwK]) (fun _ _ ↦ Iff.rfl) (hYu s hs)
    obtain ⟨x, hxK, hx, hxF⟩ := hK.witness h1K (P := fun x ↦ ZFSet.pair x F ∈ f)
      (PureDelta0.pair_mem 0 1 2) [F, f] (by simp [hFK, hfK]) (fun _ _ ↦ Iff.rfl)
      (hff.2 F (hYs hF))
    have hFm := mem_finSets.mp (hYs hF)
    have hFc := CccPrecaliber.isCountableIn_of_finite (trans finSets_mem (hYs hF)) hFm.2
    exact ⟨F, hF, fun y hy ↦ mem_height (hK.countable_subset hFK hFc hy) (hFm.1 hy),
      ⟨x, mem_height hxK hx, hxF⟩, hsF⟩
  · obtain ⟨β, hβ⟩ := (ZFSet.eq_empty_or_nonempty α).resolve_left hα0
    obtain ⟨γ, hγ, -, hγα⟩ := h β hβ
    exact (ZFSet.mem_sep.mp hγ).2.1.trans ((hWo.mem hα).isTransitive _ hγα)
  · have hαo := hWo.mem hα
    obtain ⟨γ, hγ, hγα, hsγ⟩ := exists_below hs hsb hα0 hαo hα h
    obtain ⟨F, hF, hFγ, ⟨x, hx, hxF⟩, hsF⟩ := (ZFSet.mem_sep.mp hγ).2.2 s hs hsγ
    have hγs := hαo.isTransitive _ hγα
    exact ⟨F, hF, hFγ.trans hγs, ⟨x, hγs hx, hxF⟩, hsF⟩

/-- The list of the families of finite sets which a list of sets of countable ordinals gives under
a map of `ω₁` onto the finite sets. -/
private theorem exists_list {D : ZFSet.{u}} (hD : D ∈ M)
    (hDf : ZFSet.IsFunc (aleph1In M) (powersetIn M (aleph1In M)) D) :
    ∃ f ∈ M, IsSurjection (aleph1In M) (finSets M) f ∧ ∃ L ∈ M,
      L ⊆ ZFSet.prod (aleph1In M) (finSets M) ∧ ∀ {b F}, b ∈ aleph1In M →
        (ZFSet.pair b F ∈ L ↔ F ∈ finSets M ∧ ∃ x ∈ apply D b, ZFSet.pair x F ∈ f) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hDF := isFunction_of_isFunc hDf
  have hDm {b : ZFSet.{u}} (hb : b ∈ aleph1In M) : ZFSet.pair b (apply D b) ∈ D :=
    pair_apply_mem hDF ((dom_eq_of_isFunc hDf).symm ▸ hb)
  obtain ⟨f, hf, hff⟩ : HasSurjectionIn M (aleph1In M) (finSets M) :=
    hasSurjectionIn_of_hasInjectionIn finSets_mem h1
      (mem_finSets.mpr ⟨ZFSet.empty_subset _, by simp⟩)
      (b3_hasInjectionIn_finSubsetsIn h1 h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
        (hasInjectionIn_refl h1))
  have hrD := ran_mem hD
  have hS := finSets_mem (N := M)
  refine ⟨f, hf, hff, ZFSet.sep (fun p ↦ ∃ b ∈ aleph1In M, ∃ F ∈ finSets M, p = ZFSet.pair b F ∧
    ∃ z ∈ ran D, ZFSet.pair b z ∈ D ∧ ∃ x ∈ z, ZFSet.pair x F ∈ f)
    (ZFSet.prod (aleph1In M) (finSets M)), sep_mem_of_definable (by zfdef) (prod_mem h1 hS),
    ZFSet.sep_subset, fun {b F} hb ↦ ?_⟩
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hF, x, hx, hxF⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hF⟩, b,
    hb, F, hF, rfl, _, mem_ran.mpr ⟨_, hDm hb⟩, hDm hb, x, hx, hxF⟩⟩
  rintro ⟨-, b', -, F', hF, hp, z, -, hz, x, hx, hxF⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact ⟨hF, x, (apply_eq_of_mem hDF hz).symm ▸ hx, hxF⟩

/-- **Diamond gives a full system of neighbourhoods on `ω₁`.** -/
theorem exists_fullSystem_of_diamondIn (hD : DiamondIn M) :
    ∃ T ∈ M, IsDenseSystemIn M T ∧ IsFullIn M T := by
  obtain ⟨D, hD, hDf, -, hDg⟩ := hD
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hord := isOrdinal_aleph1In (M := M)
  obtain ⟨f, hf, hff, L, hL, hLs, hLm⟩ := exists_list hD hDf
  have hfF := isFunction_of_isFunc hff.1
  -- at each infinite stage the families with smaller or equal indices are treated
  let R := ZFSet.pairSep (fun d b ↦ ZFSet.omega ⊆ d ∧ (b ∈ d ∨ b = d)) (aleph1In M) (aleph1In M)
  have hRm {d b : ZFSet.{u}} : ZFSet.pair d b ∈ R ↔
      d ∈ aleph1In M ∧ b ∈ aleph1In M ∧ ZFSet.omega ⊆ d ∧ (b ∈ d ∨ b = d) := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨hd, hb, h⟩ ↦ ⟨d, hd, b, hb, rfl, h⟩⟩
    rintro ⟨d', hd, b', hb, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hd, hb, h⟩
  obtain ⟨T, hT, hTd, hTn⟩ := exists_system hL hLs h1 (pairSep_mem (by zfdef) h1 h1 : R ∈ M)
    (fun d hd ↦ by
      have hd' := isLimitOrdinal_aleph1In.2.2 d hd
      have hdM := trans h1 hd
      have hRM : R ∈ M := pairSep_mem (by zfdef) h1 h1
      exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef) h1) (trans h1 hd')
        (fun b hb ↦ ZFSet.mem_insert_iff.mpr (hRm.mp (ZFSet.mem_sep.mp hb).2).2.2.2.symm)
        (isCountableIn_of_mem_aleph1In hd'))
    (fun d b h ↦ (hRm.mp h).2.2.1) fun d hd d' hd' hdd b h ↦ by
      obtain ⟨-, hb, hwd, hbd⟩ := hRm.mp h
      rcases hdd with hdd | rfl
      · have ht := (hord.mem hd').isTransitive
        exact hRm.mpr ⟨hd', hb, hwd.trans (ht _ hdd), .inl (hbd.elim (ht.mem_trans · hdd)
          (· ▸ hdd))⟩
      · exact h
  have hfull : IsFullIn M T := by
    intro Y hY hYs _ hYu
    obtain ⟨C, hC, hCc, hCr⟩ := isClubIn_reflect hT hf hff hY hYs hYu
    let X := ZFSet.sep (fun x ↦ ∃ G ∈ Y, ZFSet.pair x G ∈ f) (aleph1In M)
    have hX : X ∈ M := sep_mem_of_definable (by zfdef) h1
    obtain ⟨b, hbS, hbC⟩ := (hDg X ((mem_powersetIn h1).mpr ⟨hX, ZFSet.sep_subset⟩)).2 C hC hCc
    obtain ⟨hb, hbX⟩ := ZFSet.mem_sep.mp hbS
    obtain ⟨hwb, hbr⟩ := hCr b hbC
    have hfam {G : ZFSet.{u}} : ZFSet.pair b G ∈ L ↔ G ∈ Y ∧ ∃ x ∈ b, ZFSet.pair x G ∈ f := by
      rw [hLm hb, hbX]
      constructor
      · rintro ⟨-, x, hx, hxG⟩
        obtain ⟨hxX, hxb⟩ := ZFSet.mem_inter.mp hx
        obtain ⟨-, G', hG', h⟩ := ZFSet.mem_sep.mp hxX
        exact ⟨hfF.2 _ _ _ h hxG ▸ hG', x, hxb, hxG⟩
      · rintro ⟨hG, x, hxb, hxG⟩
        exact ⟨hYs hG, x, ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr
          ⟨hord.isTransitive.mem_trans hxb hb, G, hG, hxG⟩, hxb⟩, hxG⟩
    refine ⟨b, hb, fun a ha hba n hn ↦ ?_⟩
    obtain ⟨G, hG, h⟩ := hTn b hb b hb (hRm.mpr ⟨hb, hb, hwb, .inr rfl⟩) (fun s hs hsb ↦ by
      obtain ⟨G, hG, hGb, hx, hsG⟩ := hbr s hs hsb
      exact ⟨G, hfam.mpr ⟨hG, hx⟩, hGb, hsG⟩) a ha (.inl hba) n hn
    exact ⟨G, (hfam.mp hG).1, h⟩
  exact ⟨T, hT, hTd hfull, hfull⟩

/-- **Diamond gives a dense system of neighbourhoods on `ω₁`.** -/
theorem existsDenseSystemIn_of_diamondIn (hD : DiamondIn M) : ExistsDenseSystemIn M :=
  let ⟨T, hT, h, _⟩ := exists_fullSystem_of_diamondIn hD
  ⟨T, hT, h⟩

/-- **Diamond gives a countably compact dense system of neighbourhoods on `ω₁`.** -/
theorem exists_compactSystem_of_diamondIn (hD : DiamondIn M) :
    ∃ T ∈ M, IsDenseSystemIn M T ∧ IsCompactIn M T :=
  let ⟨T, hT, h, hf⟩ := exists_fullSystem_of_diamondIn hD
  ⟨T, hT, h, h.isCompactIn hf⟩

end TopologyByExample.Forcing.SubOstaszewski
