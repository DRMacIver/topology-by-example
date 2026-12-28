/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.ClubRegular
public import TopologyByExample.Forcing.Submodels.SkolemHullSize
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Clubs of closure points of Skolem hulls

Let `κ` be a regular uncountable cardinal of a transitive model, `A ⊇ κ` a set with a strict
well-order, and `p ⊆ A` a set of fewer than `κ` parameters. The ordinals `α < κ` such that the
Skolem hull of `p ∪ α` in `A` meets `κ` exactly in `α` form a club.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A R p α κ x : ZFSet.{u}}

/-- If `α` has no largest member, the hull of `p ∪ α` is the union of the hulls of `p ∪ γ` for
`γ ∈ α`. -/
theorem mem_skolemHull_union_iff (hpA : p ⊆ A) (hαA : α ⊆ A) (ho : ZFSet.IsOrdinal α) (hne : α ≠ ∅)
    (hl : ∀ β ∈ α, ∃ γ ∈ α, β ∈ γ) :
    x ∈ skolemHull A R (p ∪ α) ↔ ∃ γ ∈ α, x ∈ skolemHull A R (p ∪ γ) := by
  have : Nonempty {γ // γ ∈ α} := ⟨⟨∅, empty_mem_of_isOrdinal ho hne⟩⟩
  refine (skolemHull_directed_union (fun γ : {γ // γ ∈ α} ↦ p ∪ γ.val) (fun γ z hz ↦ ?_)
    (fun γ δ ↦ ?_) (fun z ↦ ?_) x).trans (by simp only [Subtype.exists, exists_prop])
  · exact (ZFSet.mem_union.mp hz).elim (hpA ·) fun h ↦ hαA (ho.isTransitive _ γ.property h)
  · have hsub {β γ : ZFSet.{u}} (h : β ⊆ γ) : p ∪ β ⊆ p ∪ γ := fun z hz ↦
      ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hz).imp_right (h ·))
    rcases (ho.mem γ.property).mem_trichotomous (ho.mem δ.property) with h | h | h
    · exact ⟨δ, hsub ((ho.mem δ.property).isTransitive _ h), subset_rfl⟩
    · exact ⟨δ, hsub h.subset, subset_rfl⟩
    · exact ⟨γ, subset_rfl, hsub ((ho.mem γ.property).isTransitive _ h)⟩
  · simp only [ZFSet.mem_union, Subtype.exists, exists_prop]
    refine ⟨fun h ↦ ?_, fun ⟨γ, hγ, h⟩ ↦ h.imp_right (ho.isTransitive _ hγ ·)⟩
    rcases h with h | h
    · exact ⟨∅, empty_mem_of_isOrdinal ho hne, .inl h⟩
    · obtain ⟨γ, hγ, h'⟩ := hl z h
      exact ⟨γ, hγ, .inr h'⟩

/-- For a regular uncountable cardinal `κ ⊆ A` and a set `p ⊆ A` of fewer than `κ` parameters, the
ordinals `α < κ` such that `ω < α` and the Skolem hull of `p ∪ α` meets `κ` exactly in `α` form a
club. -/
theorem isClubInAt_skolemHull (hA : A ∈ M) (hR : R ∈ M) (hW : IsStrictWellOrder A R) (hκ : κ ∈ M)
    (hr : IsRegularUncountableIn M κ) (hκA : κ ⊆ A) (hp : p ∈ M) (hpA : p ⊆ A)
    (hpc : ∃ μ ∈ κ, HasInjectionIn M p μ) :
    ZFSet.sep (fun α ↦ α ≠ ∅ ∧ ZFSet.omega ∈ α ∧
        ∀ ξ ∈ κ, ξ ∈ skolemHull A R (p ∪ α) ↔ ξ ∈ α) κ ∈ M ∧
      IsClubInAt κ (ZFSet.sep (fun α ↦ α ≠ ∅ ∧ ZFSet.omega ∈ α ∧
        ∀ ξ ∈ κ, ξ ∈ skolemHull A R (p ∪ α) ↔ ξ ∈ α) κ) := by
  have ho := hr.1.1.1
  have hsub {α : ZFSet.{u}} (hα : α ∈ κ) : p ∪ α ⊆ A := fun z hz ↦
    (ZFSet.mem_union.mp hz).elim (hpA ·) fun h ↦ hκA (ho.isTransitive _ hα h)
  have hHM {α : ZFSet.{u}} (hα : α ∈ κ) : skolemHull A R (p ∪ α) ∈ M :=
    skolemHull_mem hA hR (union_mem hp (trans hκ hα))
  have hω := omega_mem (M := M)
  -- membership in the hull is definable
  have hD : Definable2 M fun ξ α ↦ α ∈ κ ∧ ξ ∈ skolemHull A R (p ∪ α) := by
    obtain ⟨H, hHd, hH⟩ : ∃ H, Definable2 M H ∧ ∀ Y K, H Y K ↔ K = skolemHull A R Y :=
      ⟨_, definable2_skolemHull hA hR, fun _ _ ↦ Iff.rfl⟩
    refine DefinablePred.of_iff (show DefinablePred M fun ρ ↦ ρ 1 ∈ κ ∧
      ∃ K ∈ powersetIn M A, H (p ∪ ρ 1) K ∧ ρ 0 ∈ K by zfdef [hHd]) fun ρ _ ↦
      and_congr_right fun hα ↦ ⟨fun ⟨K, _, hK, h⟩ ↦ (hH _ _).mp hK ▸ h, fun h ↦
        ⟨_, (mem_powersetIn hA).mpr ⟨hHM hα, skolemHull_subset_ambient⟩, (hH _ _).mpr rfl, h⟩⟩
  obtain ⟨E, hE, hEd⟩ : ∃ E : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 M E ∧
      ∀ α ∈ κ, ∀ ξ, E ξ α ↔ ξ ∈ skolemHull A R (p ∪ α) :=
    ⟨_, hD, fun _ hα _ ↦ and_iff_right hα⟩
  have he : ZFSet.sep (fun α ↦ α ≠ ∅ ∧ ZFSet.omega ∈ α ∧
      ∀ ξ ∈ κ, ξ ∈ skolemHull A R (p ∪ α) ↔ ξ ∈ α) κ =
      ZFSet.sep (fun α ↦ α ≠ ∅ ∧ ZFSet.omega ∈ α ∧ ∀ ξ ∈ κ, E ξ α ↔ ξ ∈ α) κ := by
    ext α
    simp only [ZFSet.mem_sep]
    exact and_congr_right fun hα ↦ by simp only [hEd α hα]
  -- the only thing to show at a limit is that the hull adds no ordinal
  have hself {α : ZFSet.{u}} (hα : α ∈ κ) {ξ : ZFSet.{u}} (h : ξ ∈ α) :
      ξ ∈ skolemHull A R (p ∪ α) :=
    skolemHull_subset_base (hsub hα) (ZFSet.mem_union.mpr (.inr h))
  rw [he]
  refine isClubInAt_sep hκ hr (R := fun γ β ↦ ZFSet.omega ∈ β ∧ ∀ ξ ∈ κ, E ξ γ → ξ ∈ β)
    (by zfdef [hE]) (by zfdef [hE]) (fun γ hγ ↦ ?_) (fun δ hδ h0 hcl ↦ ?_) fun α hα hne hlim ↦ ?_
  · -- the hull of a set of size below `κ` has size below `κ`
    obtain ⟨ν, hν, hpν⟩ := hpc
    have hm : ν ∪ (γ ∪ ZFSet.omega) ∈ κ :=
      union_mem_of_isOrdinal ho hν (union_mem_of_isOrdinal ho hγ hr.2)
    obtain ⟨μ, hμκ, hμ, hμc, hωμ, hi⟩ := exists_infinite_cardinal_mem hκ ho hm fun _ h ↦
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h)))
    have hνM := trans hκ hν
    have hγM := trans hκ hγ
    have hmM := trans hκ hm
    have hYM := union_mem hp hγM
    have hY := hasInjectionIn_union_of_card hμ hμc hωμ hp hγM
      (hasInjectionIn_trans hp hνM hμ hpν (hasInjectionIn_trans hνM hmM hμ
        (hasInjectionIn_of_subset hνM fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hi))
      (hasInjectionIn_trans hγM hmM hμ (hasInjectionIn_of_subset hγM fun _ h ↦
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl h)))) hi)
    have hS := inter_mem (hHM hγ) hκ
    obtain ⟨β, hβ, hb⟩ := exists_bound_lt_of_regular hκ hr.1 hr.2 hS
      (fun _ h ↦ (ZFSet.mem_inter.mp h).2) ⟨μ, hμκ, hasInjectionIn_trans hS (hHM hγ) hμ
        (hasInjectionIn_of_subset hS fun _ h ↦ (ZFSet.mem_inter.mp h).1)
        (hasInjectionIn_skolemHull hA hR hYM (hsub hγ) hW hμ hμc hωμ hY)⟩
    have hl := isLimitOrdinal_of_isCardinalIn hκ hr.1.1 (ho.isTransitive _ hr.2)
    refine ⟨β ∪ insert ZFSet.omega ZFSet.omega,
      union_mem_of_isOrdinal ho hβ (hl.2.2 _ hr.2), ZFSet.mem_union.mpr
        (.inr (ZFSet.mem_insert _ _)), fun ξ hξ h ↦ ZFSet.mem_union.mpr (.inl ?_)⟩
    exact hb ξ (ZFSet.mem_inter.mpr ⟨(hEd γ hγ ξ).mp h, hξ⟩)
  · have hoδ := ho.mem hδ
    have hne : δ ≠ ∅ := fun h ↦ ZFSet.notMem_empty _ (h ▸ h0)
    refine ⟨hne, ?_, fun ξ hξ ↦ ⟨fun h ↦ ?_, fun h ↦ (hEd δ hδ ξ).mpr (hself hδ h)⟩⟩
    · obtain ⟨β, hβ, -, β', hβ', h, -⟩ := hcl _ h0
      exact hoδ.mem_trans h (hoδ.mem_trans hβ' hβ)
    · obtain ⟨γ, hγ, h⟩ := (mem_skolemHull_union_iff hpA (fun _ h ↦ hκA (ho.isTransitive _ hδ h))
        hoδ hne fun β hβ ↦ (hcl β hβ).imp fun _ h ↦ ⟨h.1, h.2.1⟩).mp ((hEd δ hδ ξ).mp h)
      obtain ⟨β, hβ, -, β', hβ', -, h'⟩ := hcl γ hγ
      exact hoδ.mem_trans (h' ξ hξ ((hEd γ (ho.mem_trans hγ hδ) ξ).mpr h)) (hoδ.mem_trans hβ' hβ)
  · have hoα := ho.mem hα
    refine ⟨hne, ?_, fun ξ hξ ↦ ⟨fun h ↦ ?_, fun h ↦ (hEd α hα ξ).mpr (hself hα h)⟩⟩
    · obtain ⟨γ, -, hγ, -, hγα⟩ := hlim _ (empty_mem_of_isOrdinal hoα hne)
      exact hoα.mem_trans hγ.2.1 hγα
    · obtain ⟨γ, hγ, h⟩ := (mem_skolemHull_union_iff hpA (fun _ h ↦ hκA (ho.isTransitive _ hα h))
        hoα hne fun β hβ ↦ (hlim β hβ).imp fun _ h ↦ ⟨h.2.2.2, h.2.2.1⟩).mp ((hEd α hα ξ).mp h)
      obtain ⟨δ, hδ, hQ, hγδ, hδα⟩ := hlim γ hγ
      refine hoα.mem_trans ((hQ.2.2 ξ hξ).mp ((hEd δ hδ ξ).mpr ?_)) hδα
      refine skolemHull_mono (hsub (ho.mem_trans hγ hα)) (hsub hδ) (fun z hz ↦ ?_) h
      exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hz).imp_right
        ((ho.mem hδ).isTransitive _ hγδ ·))

end TopologyByExample.Forcing
