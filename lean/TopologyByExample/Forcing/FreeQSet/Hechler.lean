/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Hechler

/-!
# Simultaneous extension of finitely many Hechler stems

Take a common upper bound of the finitely many side bounds in the ambient universe.
The dense set is met in the first model, even when this upper bound lies outside it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Hechler

private theorem upper {φ : ZFSet.{u}} (hφ : ZFSet.IsFunc natSeqs ZFSet.omega φ)
    {X : Set ZFSet.{u}} (hx : X.Finite) (h : ∀ ψ ∈ X, ZFSet.IsFunc natSeqs ZFSet.omega ψ) :
    ∃ g, ZFSet.IsFunc natSeqs ZFSet.omega g ∧ ∀ ψ ∈ X, ∀ u ∈ natSeqs, apply ψ u ⊆ apply g u := by
  induction X, hx using Set.Finite.induction_on with
  | empty => exact ⟨φ, hφ, fun _ h ↦ h.elim⟩
  | @insert ψ X _ _ ih =>
    obtain ⟨g, hg, hb⟩ := ih fun _ hx ↦ h _ (.inr hx)
    have hf {f : ZFSet.{u}} := mem_funsIn (M := Set.univ) (f := f) natSeqs_mem omega_mem
    obtain ⟨g', hg', hb'⟩ := exists_upper (hf.mpr ⟨Set.mem_univ _, hg⟩)
      (hf.mpr ⟨Set.mem_univ _, h _ (.inl rfl)⟩)
    refine ⟨g', (hf.mp hg').2, ?_⟩
    rintro χ (rfl | hχ) u hu
    · exact (hb' _ hu).2
    · exact (hb χ hχ u hu).trans (hb' _ hu).1

/-- Meet a dense set on the first side and match its new stem on every other side. -/
theorem meet_hechler {ι : Type v} [Finite ι] {V : Set ZFSet.{u}} [TransitiveModel V]
    {W : ι → Set ZFSet.{u}} [∀ i, TransitiveModel (W i)]
    {R O e p D : ZFSet.{u}} {R' e' q : ι → ZFSet.{u}}
    (h : IsCopy V R O e) (h' : ∀ i, IsCopy (W i) (R' i) O (e' i))
    (he : e ∈ V) (hr : R ∈ V) (ho : O ∈ V) (pre : IsPre O R) (hp : p ∈ O)
    (hq : ∀ i, q i ∈ O) (hm : ∀ i, Match V (W i) e (e' i) p (q i))
    (hd : D ∈ V) (dense : ∀ a ∈ O, ∃ b ∈ D, ZFSet.pair b a ∈ R) :
    ∃ r ∈ D, ZFSet.pair r p ∈ R ∧ ∀ i, ∃ z, ZFSet.pair z (q i) ∈ R' i ∧
      Match V (W i) e (e' i) r z := by
  obtain ⟨s, hs, φ, hφ, hc⟩ := h.total _ hp
  choose a f ψ ha hψ using hm
  obtain ⟨g, hg, hb⟩ := upper ((mem_funsIn natSeqs_mem omega_mem).mp hφ).2
    (Set.finite_range ψ) (by
      rintro _ ⟨i, rfl⟩
      exact ((mem_funsIn natSeqs_mem omega_mem).mp (hψ i).2.1).2)
  obtain ⟨r, hrd, hrp, t, χ, hrt, hle⟩ :=
    Hechler.meet h he hr ho hp ⟨hs, hφ, hc⟩ hd dense pre hg
  refine ⟨r, hrd, hrp, fun i ↦ ?_⟩
  have hsa := ((h.le_iff _ hp _ hp _ (ha i).1 _ hs _ (ha i).2.1 _ hφ
    (ha i).2.2 hc).mp (pre.refl _ hp)).1
  have has := ((h.le_iff _ hp _ hp _ hs _ (ha i).1 _ hφ _ (ha i).2.1
    hc (ha i).2.2).mp (pre.refl _ hp)).1
  obtain ⟨z, hz, hzt⟩ := (h' i).surj _ hrt.1 _ (hψ i).2.1
  refine ⟨z, ((h' i).le_iff _ hz _ (hq i) _ hrt.1 _ (ha i).1 _ (hψ i).2.1 _ (hψ i).2.1
    hzt (hψ i).2.2).mpr ⟨has.trans hle.1, fun _ _ _ hx ↦ hx, ?_⟩,
    t, χ, ψ i, hrt, hrt.1, (hψ i).2.1, hzt⟩
  intro u hu k hk hau hut
  exact (hb _ (Set.mem_range_self i) _ hu).trans (hle.2.2 _ hu _ hk (hsa.trans hau) hut)

end TopologyByExample.Forcing.FreeQSet
