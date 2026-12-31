/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Serve
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Meeting every request in a descending sequence

Choose conditions by recursion, fulfilling at step n the request specified by
the timetable on a previous support. After the recursion, select the witnessing
tests as a function of n inside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {p τ n t f G H q u : ZFSet.{u}}

/-- The requested triple read from the earlier part f of the sequence. -/
def ask (G H f n : ZFSet.{u}) :=
  apply (apply G (apply f (stage H n))) (slot H n)

/-- At time n the test must be among those in the nth cover and must serve the
scheduled request, if any. -/
def Scheduled (M : Set ZFSet.{u}) [TransitiveModel M] (τ G H f n q u : ZFSet.{u}) : Prop :=
  u ∈ tests M (labels q) ∧ Chosen M τ q n u ∧
    (stage H n ∈ n → ask G H f n ∈ tasks M (labels (apply f (stage H n))) →
      Done q (ask G H f n) u)

/-- The next condition extends the entire sequence so far and admits a suitable test. -/
def Move (M : Set ZFSet.{u}) [TransitiveModel M] (τ p G H n f q : ZFSet.{u}) : Prop :=
  Extends q p ∧ (∀ k ∈ n, Extends q (apply f k)) ∧
    ∃ u ∈ M, Scheduled M τ G H f n q u

theorem move_def (ht : τ ∈ M) (hp : p ∈ M) (hg : G ∈ M) (hh : H ∈ M) :
    Definable3 M (Move M τ p G H) := by
  have hk := km M
  have hf := definable1_isFiniteIn (M := M)
  have hch := chosen_def ht
  have he := extends_def (M := M)
  have hd := done_def (M := M)
  unfold Move Scheduled tasks ask tests finSubsetsIn labels bits stage slot left right
  zfdef [hf, hch, he, hd]

theorem Covering.next (h : Covering M τ p) (hp : p ∈ pool M) (G H : ZFSet.{u}) (hn : n ∈ omega)
    (hf : IsFunc n (pool M) f) (hi : ∀ k ∈ n, Move M τ p G H k (restrict f k) (apply f k)) :
    ∃ q ∈ pool M, Move M τ p G H n f q := by
  have prev : ∃ r ∈ pool M, Extends r p ∧ ∀ k ∈ n, Extends r (apply f k) := by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    cases m with
    | zero => exact ⟨p, hp, .refl _, fun _ h ↦ (notMem_empty _ h).elim⟩
    | succ m =>
      have hlast : zfNat.{u} m ∈ zfNat (m + 1) := mem_insert _ _
      have hh := hi _ hlast
      refine ⟨_, apply_mem_codomain hf hlast, hh.1, fun k hk ↦ ?_⟩
      rcases mem_insert_iff.mp hk with rfl | hkm
      · exact .refl _
      have e := hh.2.1 _ hkm
      rwa [apply_restrict (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hk) hkm] at e
  obtain ⟨r, hr, hrp, hr'⟩ := prev
  have ht : ∃ t ∈ tasks M (labels r), stage H n ∈ n →
      ask G H f n ∈ tasks M (labels (apply f (stage H n))) → t = ask G H f n := by
    by_cases he : stage H n ∈ n ∧ ask G H f n ∈ tasks M (labels (apply f (stage H n)))
    · exact ⟨_, tasks_mono (labels_mem (obj (apply_mem_codomain hf he.1)))
        (labels_mem (obj hr)) (hr' _ he.1).1 he.2, fun _ _ ↦ rfl⟩
    obtain ⟨t, ht⟩ := tasks_nonempty hr
    exact ⟨t, ht, fun h₁ h₂ ↦ (he ⟨h₁, h₂⟩).elim⟩
  obtain ⟨t, ht, ht'⟩ := ht
  obtain ⟨q, hq, hqr, u, hu, hc, hd⟩ := (h.down hrp).serve hr hn ht
  exact ⟨q, hq, hqr.trans hrp, fun _ hk ↦ hqr.trans (hr' _ hk),
    u, trans (tests_mem (labels_mem (obj hq))) hu, hu, hc, fun h₁ h₂ ↦ (ht' h₁ h₂) ▸ hd⟩

theorem scheduled_restrict (hf : IsFunc omega (pool M) f) (hn : n ∈ omega)
    (hs : Scheduled M τ G H (restrict f n) n q u) : Scheduled M τ G H f n q u := by
  refine ⟨hs.1, hs.2.1, fun he ↦ ?_⟩
  have h := hs.2.2 he
  unfold ask at h ⊢
  rwa [apply_restrict (isFunction_of_isFunc hf)
    ((dom_eq_of_isFunc hf).symm ▸ isOrdinal_omega.subset_of_mem hn he) he] at h

theorem choose_tests (ht : τ ∈ M) (hg : G ∈ M) (hh : H ∈ M)
    (hf : f ∈ M) (hff : IsFunc omega (pool M) f)
    (h : ∀ n ∈ omega, ∃ u ∈ M, Scheduled M τ G H f n (apply f n) u) :
    ∃ g ∈ M, IsFunc omega (tests M (K M)) g ∧
      ∀ n ∈ omega, Scheduled M τ G H f n (apply f n) (apply g n) := by
  have hk := km M
  have hfin := definable1_isFiniteIn (M := M)
  have hch := chosen_def ht
  have hd := done_def (M := M)
  refine exists_selector_of_definable omega_mem (tests_mem hk)
    (P := fun n u ↦ Scheduled M τ G H f n (apply f n) u) ?_ ?_
  · unfold Scheduled tasks ask tests finSubsetsIn labels bits stage slot left right
    zfdef [hfin, hch, hd]
  intro n hn
  obtain ⟨u, _, hu⟩ := h _ hn
  have hp := apply_mem_codomain hff hn
  exact ⟨u, tests_mono (labels_mem (obj hp)) hk (sub hp) hu.1, hu⟩

theorem Covering.run (h : Covering M τ p) (hp : p ∈ pool M) (ht : τ ∈ M) :
    ∃ f, Chain M f ∧ Extends (apply f ∅) p ∧ ∃ g ∈ M, IsFunc omega (tests M (K M)) g ∧
      (∀ n ∈ omega, apply g n ∈ tests M (labels (apply f n)) ∧
        Chosen M τ (apply f n) n (apply g n)) ∧
      ∀ k ∈ omega, ∀ t ∈ tasks M (labels (apply f k)),
        ∃ n ∈ omega, k ∈ n ∧ Done (apply f n) t (apply g n) := by
  obtain ⟨G, hg, hlist⟩ := list_tasks (M := M)
  obtain ⟨H, hh, htable⟩ := timetable (M := M)
  obtain ⟨f, hf, hr⟩ := exists_ord_seq_of_step omega_mem isOrdinal_omega (pool_mem M) hp
    (move_def ht (obj hp) hg hh) fun _ hn _ _ ↦ h.next hp G H hn
  obtain ⟨hf, hff⟩ := (mem_funsIn omega_mem (pool_mem M)).mp hf
  have hchain : Chain M f := by
    refine ⟨hf, hff, fun n ↦ ?_⟩
    have hx : zfNat.{u} n ∈ zfNat (n + 1) := mem_insert _ _
    have e := (hr _ (zfNat_mem_omega (n + 1))).2.1 _ hx
    rw [apply_restrict (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n) hx] at e
    exact le_iff.mpr ⟨apply_mem_codomain hff (zfNat_mem_omega _),
      apply_mem_codomain hff (zfNat_mem_omega _), e⟩
  obtain ⟨g, hm, hgf, hs⟩ := choose_tests ht hg hh hf hff fun n hn ↦ by
    obtain ⟨u, hu, hs⟩ := (hr _ hn).2.2
    exact ⟨u, hu, scheduled_restrict hff hn hs⟩
  refine ⟨f, hchain, (hr _ omega_zero).1, g, hm, hgf,
    fun _ hn ↦ ⟨(hs _ hn).1, (hs _ hn).2.1⟩, fun k hk t he ↦ ?_⟩
  have hG := hlist _ (apply_mem_codomain hff hk)
  obtain ⟨j, hj, he'⟩ := hG.2 t he
  obtain ⟨n, hn, hkn, he₁, he₂⟩ := htable _ hk _ hj
  have h := (hs _ hn).2.2
  unfold ask at h
  rw [he₁, he₂, apply_eq_of_mem (isFunction_of_isFunc hG.1) he'] at h
  exact ⟨n, hn, hkn, h hkn he⟩

end TopologyByExample.Forcing.CoverRows
