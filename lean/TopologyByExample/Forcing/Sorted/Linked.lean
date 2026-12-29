/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sorted.Orders
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Linked families of conditions

Let `p₀` be a condition of an order `P`, and let `Gd` be a relation between countable ordinals and
conditions. The relation is linked at `p₀` if each unbounded family of conditions `g v` such that
`Gd v (g v)` holds contains finitely many conditions with the following property: for almost all
`u`, each condition `q` such that `Gd u q` holds has a common extension with `p₀` and one of them.

There are two examples.

* `IsSorted.isLinked`: the conditions of one sort of a sorted order;
* `isLinked_of_hasSupports`: for finite supports, the conditions whose supports begin at `u`. Here
  one condition is sufficient.

The reflection to a model is carried out for all linked relations at once.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Sorted

open TransitiveModel CccPrecaliber IndependentSplitting

variable {N N' T : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] [TransitiveModel T]
  {H : Set ZFSet.{u}} {P R C A p p₀ ξ σ : ZFSet.{u}}
  {Cl : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {Bd Gd : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The relation `Gd` is linked at the condition `p₀`. -/
structure IsLinked (N : Set ZFSet.{u}) [TransitiveModel N] (P R C p₀ : ZFSet.{u})
    (Gd : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  club_mem : C ∈ N
  club : IsClubIn N C
  definable : Definable2 N Gd
  link : ∀ I ∈ N, I ⊆ aleph1In N → (∀ α ∈ aleph1In N, ∃ v ∈ I, α ∈ v) → ∀ g ∈ N,
    ZFSet.IsFunc I P g → (∀ v ∈ I, Gd v (apply g v)) → ∀ β ∈ aleph1In N,
      ∃ m : ℕ, ∃ v : ℕ → ZFSet.{u}, ∃ γ ∈ aleph1In N, β ∈ γ ∧
        (∀ i < m, v i ∈ I ∧ β ∈ v i ∧ v i ∈ γ) ∧ ∀ u ∈ C, γ ∈ u → ∀ q ∈ P, Gd u q →
          ∃ i < m, ∃ r ∈ P, ZFSet.pair r (apply g (v i)) ∈ R ∧ ZFSet.pair r q ∈ R ∧
            ZFSet.pair r p₀ ∈ R

/-- A chain is bounded by one countable ordinal. -/
private theorem exists_chain_bound (h : IsSorted N P R C Cl Bd) {v p : ℕ → ZFSet.{u}}
    {m : ℕ} (hv : ∀ i < m, v i ∈ aleph1In N) (hp : ∀ i < m, p i ∈ P) {α : ZFSet.{u}}
    (hα : α ∈ aleph1In N) : ∃ β ∈ aleph1In N, α ∈ β ∧ ∀ i < m, v i ∈ β ∧ ∃ γ ∈ β, Bd (p i) γ := by
  induction m with
  | zero => exact ⟨_, succ_mem_aleph1 hα, ZFSet.mem_insert _ _, by simp⟩
  | succ m ih =>
    obtain ⟨β, hβ, hαβ, hb⟩ := ih (fun i hi ↦ hv i (by lia)) fun i hi ↦ hp i (by lia)
    obtain ⟨γ, hγ, hbd⟩ := h.exists_bound _ (hp m (by lia))
    obtain ⟨δ, hδ, hγδ, hvδ⟩ := exists_mem_aleph1In_above hγ (hv m (by lia))
    obtain ⟨ε, hε, hβε, hδε⟩ := exists_mem_aleph1In_above hβ hδ
    refine ⟨ε, hε, mem_aleph1In_trans hε hαβ hβε, fun i hi ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · obtain ⟨h₁, γ', h₂, h₃⟩ := hb i hi
      exact ⟨mem_aleph1In_trans hε h₁ hβε, γ', mem_aleph1In_trans hε h₂ hβε, h₃⟩
    · exact ⟨mem_aleph1In_trans hε hvδ hδε, γ, mem_aleph1In_trans hε hγδ hδε, hbd⟩

/-- The conditions of one sort below `p₀` are linked. -/
theorem IsSorted.isLinked (h : IsSorted N P R C Cl Bd) (hP : P ∈ N) (hR : R ∈ N)
    (hrefl : ∀ p ∈ P, ZFSet.pair p p ∈ R) (htrans : ∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P,
      ZFSet.pair p q ∈ R → ZFSet.pair q r ∈ R → ZFSet.pair p r ∈ R) (hξ : ξ ∈ aleph1In N)
    (hp₀ : p₀ ∈ P) :
    IsLinked N P R C p₀ (fun u p ↦ ZFSet.pair p p₀ ∈ R ∧ Cl u p ξ) := by
  have hCl := h.definable_sort
  have hp₀N := trans hP hp₀
  have hξN := trans aleph1In_mem hξ
  refine ⟨h.club_mem, h.club, by tvdef [hCl], fun I hI hIs hIu g hg hgf hgs β hβ ↦ ?_⟩
  obtain ⟨m, hlink⟩ := h.link ξ hξ
  obtain ⟨v, hv, hvI⟩ := h.exists_chain hP hR hrefl hg m hI hIs hIu hgf (fun _ h ↦ h) hβ
  obtain ⟨γ, hγ, hβγ, hb⟩ := exists_chain_bound h (fun i hi ↦ hIs (hvI i hi).1) hv.mem hβ
  refine ⟨m, v, γ, hγ, hβγ, fun i hi ↦ ⟨(hvI i hi).1, (hvI i hi).2, (hb i hi).1⟩,
    fun u hu hγu q hq ⟨h₁, h₂⟩ ↦ ?_⟩
  have huO := h.club.1 hu
  obtain ⟨i, hi, r, hr, hrp, hrq⟩ := hlink v _ u q hv (fun i hi ↦
    let ⟨h₄, γ, h₅, h₆⟩ := hb i hi
    ⟨hIs (hvI i hi).1, (hgs _ (hvI i hi).1).2, mem_aleph1In_trans huO h₄ hγu, γ,
      mem_aleph1In_trans huO h₅ hγu, h₆⟩) hu hq h₂
  exact ⟨i, hi, r, hr, hrp, hrq, htrans r hr q hq p₀ hp₀ hrq h₁⟩

/-- The conditions whose supports begin at `u` are linked. -/
theorem isLinked_of_hasSupports (hs : HasSupports N P R σ) (htrans : ∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P,
      ZFSet.pair p q ∈ R → ZFSet.pair q r ∈ R → ZFSet.pair p r ∈ R) (hp₀ : p₀ ∈ P) :
    ∃ C, IsLinked N P R C p₀ (fun u p ↦ ∀ η ∈ u, ZFSet.pair p η ∉ σ) := by
  have hσ := hs.mem
  obtain ⟨h₁, h₂⟩ := isClubIn_above (M := N) zero_mem_aleph1
  refine ⟨_, h₁, h₂, by tvdef, fun I _ hIs hIu g _ hgf hgs β hβ ↦ ?_⟩
  obtain ⟨δ₀, hδ₀, hb₀⟩ := hs.exists_bound hp₀
  obtain ⟨β', hβ', hββ', hδβ'⟩ := exists_mem_aleph1In_above hβ hδ₀
  obtain ⟨v, hv, hβv⟩ := hIu β' hβ'
  have hvO := hIs hv
  have hgP : apply g v ∈ P := apply_mem_codomain hgf hv
  obtain ⟨δ, hδ, hb⟩ := hs.exists_bound hgP
  obtain ⟨γ, hγ, hvγ, hδγ⟩ := exists_mem_aleph1In_above hvO hδ
  refine ⟨1, fun _ ↦ v, γ, hγ, mem_aleph1In_trans hγ (mem_aleph1In_trans hvO hββ' hβv) hvγ,
    fun _ _ ↦ ⟨hv, mem_aleph1In_trans hvO hββ' hβv, hvγ⟩, fun u hu hγu q hq hqs ↦ ⟨0, one_pos, ?_⟩⟩
  have huO := h₂.1 hu
  obtain ⟨r, hr, h₃, h₄, h₅⟩ := hs.amalg _ hgP q hq fun η h h' ↦
    hqs η (mem_aleph1In_trans huO (mem_aleph1In_trans hγ (hb η h) hδγ) hγu) h'
  obtain ⟨w, hw, h₆, h₇, -⟩ := hs.amalg p₀ hp₀ r hr fun η h h' ↦ by
    have hηv := mem_aleph1In_trans hvO (mem_aleph1In_trans hβ' (hb₀ η h) hδβ') hβv
    exact (h₅ η h').elim (hgs v hv η hηv)
      (hqs η (mem_aleph1In_trans huO (mem_aleph1In_trans hγ hηv hvγ) hγu))
  exact ⟨w, hw, htrans w hw r hr _ hgP h₇ h₃, htrans w hw r hr q hq h₇ h₄, h₆⟩

/-- Conditions of the filter with a definable property, which are attached to the members of a
stationary set, have the same sort on a stationary subset. -/
theorem IsSorted.press (h : IsSorted N P R C Cl Bd) (hX : IsGenExt N N' P R H) (hNT : N' ⊆ T)
    (h1T : aleph1In T = aleph1In N) (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) (hA : A ∈ T)
    (hAs : IsStationaryIn T A) {Φ : ZFSet.{u} → ZFSet.{u} → Prop} (hΦ : Definable2 T Φ)
    (hex : ∀ u ∈ A, ∃ p ∈ H, Φ p u) :
    ∃ ξ ∈ aleph1In N, ∃ A' ∈ T, A' ⊆ A ∧ A' ⊆ C ∧ IsStationaryIn T A' ∧
      ∀ u ∈ A', ∃ p ∈ H, Cl u p ξ ∧ Φ p u := by
  have hP := hX.P_mem
  have hO := aleph1In_mem (M := N)
  have hN : N ⊆ T := fun _ h ↦ hNT (hX.subset_model h)
  obtain ⟨G, hG, hGm⟩ := hH
  have hGT := hNT hG
  have hsort := h.definable_sort
  let W := ZFSet.sep (fun z ↦ ∃ u ∈ aleph1In N, ∃ p ∈ P, ∃ ξ ∈ aleph1In N,
    z = ZFSet.pair (ZFSet.pair u p) ξ ∧ Cl u p ξ)
      (ZFSet.prod (ZFSet.prod (aleph1In N) P) (aleph1In N))
  have hW : W ∈ N := sep_mem_of_definable (by tvdef [hsort]) (prod_mem (prod_mem hO hP) hO)
  have hWT := hN hW
  have hWm {u p ξ : ZFSet.{u}} : ZFSet.pair (ZFSet.pair u p) ξ ∈ W ↔
      u ∈ aleph1In N ∧ p ∈ P ∧ ξ ∈ aleph1In N ∧ Cl u p ξ := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, u', hu, p', hp, ξ', hξ, he, h⟩ ↦ ?_,
      fun ⟨hu, hp, hξ, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hp⟩, hξ⟩,
        u, hu, p, hp, ξ, hξ, rfl, h⟩⟩
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨hu, hp, hξ, h⟩
  have hCT := hN h.club_mem
  have hAC := hAs.inter_club hCT ((isClubIn_congr h1T).mpr h.club)
  obtain ⟨ξ, hξ, hs⟩ := hAC.press (inter_mem hA hCT)
    (R := fun ξ u ↦ ∃ p ∈ G, ZFSet.pair (ZFSet.pair u p) ξ ∈ W ∧ Φ p u)
      (by tvdef [hΦ]) fun u hu ↦ by
      obtain ⟨huA, huC⟩ := ZFSet.mem_inter.mp hu
      obtain ⟨p, hp, h'⟩ := hex u huA
      obtain ⟨ξ, hξ, hc⟩ := h.exists_sort u huC p (hX.subset p hp)
      have huO := h.club.1 huC
      exact ⟨ξ, hξ, p, (hGm p).mpr hp, hWm.mpr ⟨huO, hX.subset p hp, mem_aleph1_trans hξ huO, hc⟩,
        h'⟩
  have hξT := trans (aleph1In_mem (M := T)) hξ
  refine ⟨ξ, h1T ▸ hξ, _, sep_mem_of_definable (P := fun u ↦ ∃ p ∈ G,
    ZFSet.pair (ZFSet.pair u p) ξ ∈ W ∧ Φ p u) (by tvdef [hΦ]) (inter_mem hA hCT),
      fun u hu ↦ (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hu).1).1,
        fun u hu ↦ (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hu).1).2, hs, fun u hu ↦ ?_⟩
  obtain ⟨-, p, hp, h₁, h₂⟩ := ZFSet.mem_sep.mp hu
  exact ⟨p, (hGm p).mp hp, (hWm.mp h₁).2.2.2, h₂⟩

end TopologyByExample.Forcing.Sorted
