/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.OstaszewskiModels.Runs
public import TopologyByExample.Forcing.Poset.Meets
public import TopologyByExample.Forcing.SubOstaszewski.Preserve
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinFree.Catch

/-!
# Relations which keep a dense system of neighbourhoods

Let `T` be a dense system of neighbourhoods on `ω₁` and let `X` be a relation on a set `B`. A bad
sequence for `X` consists of `ω₁` members of `B` and `ω₁` points such that the second point is
outside a given neighbourhood of a late point whenever the two members have a common lower bound.
The relation *keeps* the system if there is no bad sequence. A poset with this property is ccc, and
the system is dense in its extensions. The property passes to smaller models with the same `ω₁`.

If any sequence of `ω₁` conditions has two uncountable sets of indices such that each condition with
an index in the first set is compatible with each condition with an index in the second set, then
the poset keeps every dense system. In particular `σ`-centred posets have this property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel NeighbourhoodSystem Runs CanjarIteration

/-- There is no bad sequence for the relation `X` on `B`. -/
@[expose] def Keeps (N : Set ZFSet.{u}) [TransitiveModel N] (T B X : ZFSet.{u}) : Prop :=
  ∀ ρ ∈ N, ∀ υ ∈ N, ZFSet.IsFunc (aleph1In N) B ρ →
    ¬ IsBad (aleph1In N) T υ fun c c' ↦ Meets B X (apply ρ c) (apply ρ c')

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T B X : ZFSet.{u}}

theorem IsBad.mono {O υ : ZFSet.{u}} {C C' : ZFSet.{u} → ZFSet.{u} → Prop} (h : IsBad O T υ C)
    (hC : ∀ c ∈ O, ∀ c' ∈ O, C' c c' → C c c') : IsBad O T υ C' := by
  refine ⟨h.1, fun c hc ↦ ?_⟩
  obtain ⟨h₁, x, hx, hcx, n, hn, h⟩ := h.2 c hc
  exact ⟨h₁, x, hx, hcx, n, hn, fun c' hc' hcc ↦ h c' hc' (hC c hc c' hc' hcc)⟩

/-- A bad sequence has no two unbounded sets of indices such that the relation holds between all
members of the first and all members of the second. -/
theorem IsBad.false_of_rectangle {υ E E' : ZFSet.{u}} {C : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : IsBad (aleph1In N) T υ C) (hT : IsDenseIn N T) (hυ : υ ∈ N) (hE : E ⊆ aleph1In N)
    (hEu : ∀ β ∈ aleph1In N, ∃ c ∈ E, β ∈ c) (hE' : E' ∈ N) (hEs : E' ⊆ aleph1In N)
    (hEu' : ∀ β ∈ aleph1In N, ∃ c ∈ E', β ∈ c) (hC : ∀ c ∈ E, ∀ c' ∈ E', C c c') : False := by
  obtain ⟨hf, h⟩ := h
  have h1 := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  let Y := ZFSet.sep (fun y ↦ ∃ c ∈ E', ZFSet.pair c y ∈ υ) (aleph1In N)
  have hY : Y ∈ N := sep_mem' h1 (by zfdef)
  have hYm {c : ZFSet.{u}} (hc : c ∈ E') : apply υ c ∈ Y :=
    ZFSet.mem_sep.mpr ⟨apply_mem_codomain hf (hEs hc), c, hc,
      pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hEs hc)⟩
  have hYc : ¬ IsCountableIn N Y := fun hYc ↦ by
    obtain ⟨b, hb, hYb⟩ := exists_bound_of_isCountableIn_aleph1 hY ZFSet.sep_subset hYc
    obtain ⟨c, hc, hbc⟩ := hEu' b hb
    exact ZFSet.mem_asymm ((ho.mem (hEs hc)).isTransitive.mem_trans (hYb _ (hYm hc)) hbc)
      (h c (hEs hc)).1
  obtain ⟨b, hb, hd⟩ := hT Y hY ZFSet.sep_subset hYc
  obtain ⟨c, hc, hbc⟩ := hEu b hb
  obtain ⟨-, x, hx, hcx, n, hn, hno⟩ := h c (hE hc)
  obtain ⟨y, hy, hxy⟩ := hd x hx ((ho.mem hx).isTransitive.mem_trans hbc hcx) n hn
  obtain ⟨-, c', hc', hy'⟩ := ZFSet.mem_sep.mp hy
  refine hno c' (hEs hc') (hC c hc c' hc') ?_
  rwa [apply_eq_of_mem (isFunction_of_isFunc hf) hy']

/-- The full relation keeps every dense system. -/
theorem keeps_prod (hT : IsDenseIn N T) : Keeps N T B (ZFSet.prod B B) :=
  fun ρ _ υ hυ hρf hbad ↦ by
    have hu : ∀ β ∈ aleph1In N, ∃ c ∈ aleph1In N, β ∈ c := fun β hβ ↦
      ⟨_, isLimitOrdinal_aleph1In.2.2 β hβ, ZFSet.mem_insert _ _⟩
    refine hbad.false_of_rectangle hT hυ subset_rfl hu aleph1In_mem subset_rfl hu
      fun c hc c' hc' ↦ ?_
    have h := apply_mem_codomain hρf hc
    exact ⟨_, h, ZFSet.pair_mem_prod.mpr ⟨h, h⟩,
      ZFSet.pair_mem_prod.mpr ⟨h, apply_mem_codomain hρf hc'⟩⟩

/-- The property passes to smaller models with the same `ω₁`. -/
theorem Keeps.anti {N' : Set ZFSet.{u}} [TransitiveModel N'] (h : Keeps N' T B X) (hN : N ⊆ N')
    (h1 : aleph1In N' = aleph1In N) : Keeps N T B X := by
  unfold Keeps at h
  rw [h1] at h
  exact fun ρ hρ υ hυ ↦ h ρ (hN hρ) υ (hN hυ)

/-- The property passes to the relation induced by a surjection. -/
theorem Keeps.pullback {A π l : ZFSet.{u}} (h : Keeps N T B X) (hA : A ∈ N) (hB : B ∈ N)
    (hπ : π ∈ N) (hπf : ZFSet.IsFunc A B π) (hπs : ∀ p ∈ B, ∃ ξ ∈ A, apply π ξ = p)
    (hl : ∀ ξ ∈ A, ∀ η ∈ A, ZFSet.pair ξ η ∈ l ↔ ZFSet.pair (apply π ξ) (apply π η) ∈ X) :
    Keeps N T A l := by
  intro ρ hρ υ hυ hρf hbad
  have hπi := isFunction_of_isFunc hπf
  have h1 := aleph1In_mem (M := N)
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := N)
    (P := fun c p ↦ ∃ ξ ∈ A, ZFSet.pair c ξ ∈ ρ ∧ ZFSet.pair ξ p ∈ π) h1 hB
      (by unfold Definable2; zfdef) fun c hc ↦ by
        have h := apply_mem_codomain hρf hc
        exact ⟨_, apply_mem_codomain hπf h, _, h, pair_apply_mem (isFunction_of_isFunc hρf)
          ((dom_eq_of_isFunc hρf).symm ▸ hc), pair_apply_mem hπi ((dom_eq_of_isFunc hπf).symm ▸ h)⟩
  have hgv {c : ZFSet.{u}} (hc : c ∈ aleph1In N) : apply g c = apply π (apply ρ c) := by
    obtain ⟨ξ, -, h₁, h₂⟩ := hgs c hc
    rw [apply_eq_of_mem (isFunction_of_isFunc hρf) h₁, apply_eq_of_mem hπi h₂]
  refine h g hg υ hυ hgf (hbad.mono fun c hc c' hc' ⟨w, hw, h₁, h₂⟩ ↦ ?_)
  obtain ⟨ζ, hζ, rfl⟩ := hπs w hw
  rw [hgv hc] at h₁
  rw [hgv hc'] at h₂
  exact ⟨ζ, hζ, (hl _ hζ _ (apply_mem_codomain hρf hc)).mpr h₁,
    (hl _ hζ _ (apply_mem_codomain hρf hc')).mpr h₂⟩

section Poset

variable {P : ForcingPoset N}

/-- A poset which keeps a system is ccc. -/
theorem Keeps.hasCCC (h : Keeps N T P.P P.le) (hT : IsSystem (sys T)) : HasCCC N P := by
  intro A hA hAa
  by_contra hc
  obtain ⟨i, hi, hif, hii⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hc
  have h1 := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hs {c : ZFSet.{u}} (hc : c ∈ aleph1In N) : insert c c ∈ aleph1In N :=
    isLimitOrdinal_aleph1In.2.2 c hc
  have hii' := isFunction_of_isFunc hif
  have hip {c : ZFSet.{u}} (hc : c ∈ aleph1In N) : ZFSet.pair c (apply i c) ∈ i :=
    pair_apply_mem hii' ((dom_eq_of_isFunc hif).symm ▸ hc)
  obtain ⟨υ, hυ, hυf, hυs⟩ := exists_selector_of_definable (M := N)
    (P := fun c y ↦ ∃ x ∈ aleph1In N, c ∈ x ∧ (∀ z ∈ x, z ∈ c ∨ z = c) ∧ x ∈ y) h1 h1
      (by unfold Definable2; zfdef) fun c hc ↦ ⟨_, hs (hs hc), _, hs hc,
        ZFSet.mem_insert _ _, fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).symm, ZFSet.mem_insert _ _⟩
  refine h i hi υ hυ ⟨fun z hz ↦ ?_, hif.2⟩ ⟨hυf, fun c hc ↦ ?_⟩
  · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hif.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hAa.1 hy⟩
  obtain ⟨x, hx, hcx, -, hxy⟩ := hυs c hc
  have hy := apply_mem_codomain hυf hc
  refine ⟨(hWo.mem hy).isTransitive.mem_trans hcx hxy, x, hx, hcx, _, zfNat_mem_omega 0,
    fun c' hc' hm hnb ↦ ?_⟩
  obtain rfl : c = c' := by
    by_contra hne
    refine hAa.2 _ (apply_mem_codomain hif hc) _ (apply_mem_codomain hif hc') (fun he ↦ hne ?_) hm
    exact hii c hc c' hc' _ (apply_mem_codomain hif hc) (hip hc) (he ▸ hip hc')
  -- the point is above the centre of the neighbourhood
  obtain ⟨a, -, rfl⟩ := exists_toZFSet_eq (o := (aleph1In N).rank)
    (hWo.toZFSet_rank_eq.symm ▸ hx)
  obtain ⟨b, -, hb⟩ := exists_toZFSet_eq (o := (aleph1In N).rank)
    (hWo.toZFSet_rank_eq.symm ▸ hy)
  rw [← hb] at hnb hxy
  have : b ≤ a := (hT a).le (n := 0) (b := b) (Or.inr hnb)
  exact this.not_gt (Ordinal.toZFSet_mem_toZFSet_iff.mp hxy)

/-- A poset keeps all dense systems if each sequence of `ω₁` conditions has two unbounded sets of
indices such that all conditions of the first are compatible with all conditions of the second. -/
theorem keeps_of_rectangles (hT : IsDenseIn N T)
    (h : ∀ ρ ∈ N, ZFSet.IsFunc (aleph1In N) P.P ρ → ∃ E, E ⊆ aleph1In N ∧
      (∀ β ∈ aleph1In N, ∃ c ∈ E, β ∈ c) ∧ ∃ E' ∈ N, E' ⊆ aleph1In N ∧
        (∀ β ∈ aleph1In N, ∃ c ∈ E', β ∈ c) ∧
          ∀ c ∈ E, ∀ c' ∈ E', P.Compat (apply ρ c) (apply ρ c')) : Keeps N T P.P P.le := by
  intro ρ hρ υ hυ hρf hbad
  obtain ⟨E, hE, hu, E', hE', hEs, hu', hC⟩ := h ρ hρ hρf
  exact hbad.false_of_rectangle hT hυ hE hu hE' hEs hu' hC

/-- `σ`-centred posets keep all dense systems. -/
theorem keeps_of_isSigmaCentredIn (hT : IsDenseIn N T) (hP : IsSigmaCentredIn N P) :
    Keeps N T P.P P.le := by
  refine keeps_of_rectangles hT fun ρ hρ hρf ↦ ?_
  obtain ⟨S, hS, hSc, hcen, hcov⟩ := hP
  have h1 := aleph1In_mem (M := N)
  have hρi := isFunction_of_isFunc hρf
  have hu : ∀ β ∈ aleph1In N, ∃ c ∈ aleph1In N, β ∈ c := fun β hβ ↦
    ⟨_, isLimitOrdinal_aleph1In.2.2 β hβ, ZFSet.mem_insert _ _⟩
  obtain ⟨C, hC, hCu⟩ := exists_unbounded_piece (N := N) hS hSc h1
    (R := fun C c ↦ ∃ p ∈ C, ZFSet.pair c p ∈ ρ) (by unfold Definable2; zfdef) hu
      subset_rfl fun c hc ↦ by
        obtain ⟨C, hC, h⟩ := hcov _ (apply_mem_codomain hρf hc)
        exact ⟨C, hC, _, h, pair_apply_mem hρi ((dom_eq_of_isFunc hρf).symm ▸ hc)⟩
  have hCN := trans hS hC
  let E := ZFSet.sep (fun c ↦ ∃ p ∈ C, ZFSet.pair c p ∈ ρ) (aleph1In N)
  have hE : E ∈ N := sep_mem' h1 (by zfdef)
  have hEu : ∀ β ∈ aleph1In N, ∃ c ∈ E, β ∈ c := fun β hβ ↦ by
    obtain ⟨c, hc, h, hβc⟩ := hCu β hβ
    exact ⟨c, ZFSet.mem_sep.mpr ⟨hc, h⟩, hβc⟩
  have hEC {c : ZFSet.{u}} (hc : c ∈ E) : apply ρ c ∈ C := by
    obtain ⟨-, p, hp, h⟩ := ZFSet.mem_sep.mp hc
    rwa [apply_eq_of_mem hρi h]
  refine ⟨E, ZFSet.sep_subset, hEu, E, hE, ZFSet.sep_subset, hEu, fun c hc c' hc' ↦ ?_⟩
  have h2 := trans hCN (hEC hc)
  have h3 := trans hCN (hEC hc')
  obtain ⟨ζ, hζ, hle⟩ := (hcen C hC).2 {apply ρ c, apply ρ c'} (upair_mem h2 h3)
    (fun z hz ↦ (ZFSet.mem_pair.mp hz).elim (· ▸ hEC hc) (· ▸ hEC hc'))
    (isFiniteIn_insert h2 (singleton_mem h3) (by
      rw [← insert_empty_eq]
      exact isFiniteIn_insert h3 (empty_mem _) isFiniteIn_empty))
  exact ⟨ζ, hζ, hle _ (ZFSet.mem_pair.mpr (.inl rfl)), hle _ (ZFSet.mem_pair.mpr (.inr rfl))⟩

end Poset

/-- A poset which keeps a dense system preserves it. -/
theorem Keeps.isDenseSystemIn_extend (M : CTM.{u}) {P : ForcingPoset M.carrier}
    (h : Keeps M.carrier T P.P P.le) (hT : T ∈ M.carrier) (hd : IsDenseSystemIn M.carrier T)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : IsDenseSystemIn (M.extend P hG).carrier T := by
  have hP := h.hasCCC hd.2.2.1
  refine hd.mono (subset_genericExtension _ hG.one_mem) (ccc_aleph1In_eq M P hP hG) ?_
  by_contra hn
  obtain ⟨ρ, hρ, υ, hυ, hρf, hb⟩ := exists_isBad M P hP hG hT hn
  exact h ρ hρ υ hυ hρf hb

end TopologyByExample.Forcing.SubOstaszewski
