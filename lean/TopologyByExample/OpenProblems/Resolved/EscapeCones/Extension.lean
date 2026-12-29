/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.EscapeCones.Lists
import all TopologyByExample.OpenProblems.Resolved.ConeRecursion

/-!
# Completing a cone system without CH

An ultrafilter on the prescribed set gives a limit point and a table of
responses to all finite tests. The lists at a stage devoted to this point
and the required rank capture infinitely many responses. If the limit
itself has excessive rank, the point added at that stage has the right one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Order Filter Function

namespace TopologyByExample.OpenProblems.Resolved.EscapeCones

open ConeSystem ConeSystem.Recursion
open LabelledLadders
open scoped Cardinal

variable {T P : Type} {R : P → P → Prop} {r : P → Ordinal.{0}}

private theorem responses (h : Cones univ R r) {S : Set P} {ε : Ordinal.{0}}
    (hs : RankLim r S ε) :
    ∃ x, ε < r x ∧ {y ∈ S | R y x}.Infinite ∧
      ∀ F : Finset P, ∃ y ∈ S, y ∉ F ∧ R y x ∧ ∀ q ∈ F, R y q ↔ R x q := by
  have : (cofinite ⊓ 𝓟 S).NeBot := cofinite_inf_principal_neBot_iff.2 hs.1
  let u := Ultrafilter.of (cofinite ⊓ 𝓟 S)
  have hu : (u : Filter P) ≤ cofinite ⊓ 𝓟 S := Ultrafilter.of_le _
  obtain ⟨x, hx, hlim⟩ := h.exists_limit u univ_mem
  have hin : {y ∈ S | R y x} ∈ u :=
    inter_mem (hu.trans inf_le_right (mem_principal_self S)) ((hlim x hx).mpr (h.refl x hx))
  have hmany : {y ∈ S | R y x}.Infinite := by
    intro hf
    exact (Ultrafilter.compl_mem_iff_notMem.mp
      (hu.trans inf_le_left hf.compl_mem_cofinite)) hin
  refine ⟨x, lt_of_not_ge fun hle ↦ hmany (h.finite_inter (subset_univ S) hs hx hle),
    hmany, fun F ↦ ?_⟩
  have hgood (q : P) : {y | R y q ↔ R x q} ∈ u := by
    by_cases hq : R x q
    · exact mem_of_superset ((hlim q trivial).mpr hq) fun _ hy ↦ iff_of_true hy hq
    · exact mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr
        (mt (hlim q trivial).mp hq)) fun _ hy ↦ iff_of_false hy hq
  obtain ⟨y, ⟨hy, hy'⟩, hf, hg⟩ := Filter.nonempty_of_mem
    (inter_mem hin (inter_mem (hu.trans inf_le_left F.finite_toSet.compl_mem_cofinite)
      ((biInter_mem F.finite_toSet).mpr fun q _ ↦ hgood q)))
  exact ⟨y, hy, hf, hy', fun q hq ↦ mem_iInter₂.mp hg q hq⟩

private theorem hit {T : Type} (B : T → T → Prop) (ρ : T → Ordinal.{0})
    {D : OmegaOne → Datum T} {ξ : OmegaOne} {e : ℕ → Pt T} {g : ℕ → ℕ}
    {x : Pt T} {ε : Ordinal.{0}} (he : part T (Iio ξ) = range e)
    (h : Stage B ρ e g x ε ξ D) (hx : x ∈ part T (Iio ξ)) (hlt : ε + 1 < rank ρ D x)
    {S : Set (Pt T)} (hs : RankLim (rank ρ D) S ε)
    (Y : Finset (Pt T) → Pt T) (hY : ∀ F, Y F ∈ S ∧ Y F ∉ F ∧ rel B D (Y F) x ∧
      ∀ q ∈ F, rel B D (Y F) q ↔ rel B D x q)
    (hlist : ∀ N, ∃ n ≥ N, ∃ j < g n, e j = Y (prefixSet e n)) :
    rank ρ D (.inr ξ) = ε + 1 ∧ {y ∈ S | rel B D y (.inr ξ)}.Infinite := by
  classical
  let A := S ∩ pool (rel B D) (rank ρ D) e g x ε
  have ha : A ⊆ part T (Iio ξ) := by
    rintro _ ⟨-, _, j, _, rfl, _⟩
    exact he ▸ mem_range_self j
  have hi : A.Infinite := by
    intro hf
    have hem (y) (hy : y ∈ A) : ∀ᶠ n in atTop, y ∈ prefixSet e n := by
      obtain ⟨j, rfl⟩ := he ▸ ha hy
      filter_upwards [eventually_gt_atTop j] with n hn
      exact Finset.mem_image.mpr ⟨j, Finset.mem_range.mpr hn, rfl⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hf.eventually_all.mpr hem)
    obtain ⟨n, hn, j, hj, heq⟩ := hlist N
    obtain ⟨hy, hny, hr, hp⟩ := hY (prefixSet e n)
    exact hny (hN n hn _ ⟨hy, n, j, hj, heq.symm, hs.2.1 _ hy, hr,
      fun i hi ↦ hp _ (Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr hi, rfl⟩)⟩)
  obtain ⟨hμ, hw⟩ := h.2 hx hlt A inter_subset_right (hs.subset inter_subset_left hi)
  refine ⟨hμ, ?_⟩
  apply hi.mono
  intro y hy
  refine ⟨hy.1, ?_⟩
  have hy' := hw hy
  rcases y with a | c
  · exact hy'
  · exact Or.inr (Or.inl ⟨inr_mem_part.mp (ha hy), hy'⟩)

/-- Under stationary escape a countable cone system of countable height admits
an extension witnessing every required rank limit. -/
public theorem extend [Countable T] (esc : StationaryEscape)
    {B : T → T → Prop} {ρ : T → Ordinal.{0}} (hB : Cones univ B ρ)
    {t : T} (ht : ∀ a, B a t) (hρ : ρ t < Ordinal.omega 1) :
    ∃ (R : Pt T → Pt T → Prop) (r : Pt T → Ordinal.{0}),
      Cones univ R r ∧ r (.inl t) = ρ t ∧ (∀ y, R y (.inl t)) ∧
      ∀ S : Set (Pt T), ∀ ε, RankLim r S ε →
        ∃ z, r z = ε + 1 ∧ {y ∈ S | R y z}.Infinite := by
  have : Nonempty T := ⟨t⟩
  obtain ⟨l, e, g, he, hg⟩ := schedule (T := T) esc
  obtain ⟨D, hD⟩ := stages hB l e g he
  obtain ⟨h, ht'⟩ := Recursion.complete hB (S := fun _ ↦ ∅) (D := D) (fun c ↦ (hD c).1)
  refine ⟨rel B D, rank ρ D, h, rfl, ht' t ht, fun S ε hs ↦ ?_⟩
  obtain ⟨x, hr, hinf, hy⟩ := responses h hs
  rcases (Order.succ_le_of_lt hr).eq_or_lt with heq | hlt
  · exact ⟨x, heq.symm, hinf⟩
  have htop : rank ρ D x ≤ ρ t := by
    by_cases hx : x = .inl t
    · exact hx ▸ le_rfl
    · exact (h.lt _ trivial _ trivial (ht' t ht x) hx).le
  let b := OmegaOne.mk ⟨ε, (hr.trans_le htop).trans hρ⟩
  choose Y hY using hy
  obtain ⟨ξ, hl, hx, hlists⟩ := hg x b Y
  have hstage := hD ξ
  rw [hl] at hstage
  have hb : b.toOrd = ε := OmegaOne.toOrd_mk _
  change Stage B ρ _ _ x b.toOrd _ _ at hstage
  rw [hb] at hstage
  exact ⟨.inr ξ, hit B ρ (he ξ) hstage hx hlt hs Y hY hlists⟩

end TopologyByExample.OpenProblems.Resolved.EscapeCones
