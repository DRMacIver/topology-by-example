/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Tasks
public import TopologyByExample.Forcing.Preservation.PowerSetNames
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Fulfilling a request

A request for density is reduced to a request to cover a point. Add a new
point copying the relevant prefix and realizing the prescribed finite tail.
As the prefix agreement persists in every extension, a basic neighborhood
of this point is the required witness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {p q r τ n x d e t u : ZFSet.{u}}

/-- A ground-model decision that u belongs to the cover at n. -/
def Chosen (M : Set ZFSet.{u}) [TransitiveModel M] (τ p n u : ZFSet.{u}) : Prop :=
  ForcesMem (poset M) p (check (poset M).one (pair n u)) τ

theorem chosen_def (ht : τ ∈ M) : Definable3 M (Chosen M τ) :=
  definable3_forcesCheckPairMem (poset M) ht

/-- Below p we can always reach a test covering any given point. -/
def Covering (M : Set ZFSet.{u}) [TransitiveModel M] (τ p : ZFSet.{u}) : Prop :=
  ∀ q ∈ pool M, Extends q p → ∀ n ∈ omega, ∀ x ∈ K M, ∃ r ∈ pool M, Extends r q ∧
    x ∈ labels r ∧ ∃ u ∈ tests M (labels r), Chosen M τ r n u ∧ Hits (row r x) u

theorem covering_def (ht : τ ∈ M) : Definable1 M (Covering M τ) := by
  have hp := pool_mem M
  have hk := km M
  have hf := definable1_isFiniteIn (M := M)
  have hch := chosen_def ht
  have he := extends_def (M := M)
  unfold Covering Hits EqOn tests finSubsetsIn row line mat labels bits left right
  zfdef [hf, hch, he]

theorem Covering.down (h : Covering M τ p) (he : Extends q p) : Covering M τ q :=
  fun _ hr h' ↦ h _ hr (h'.trans he)

theorem clone (hp : p ∈ pool M) (hx : x ∈ labels p) (hd : d ∈ labels p)
    (hdx : d ⊆ x) (he : e ∈ tests M (labels p)) :
    ∃ q ∈ pool M, Extends q p ∧ ∃ z ∈ labels q, EqOn (bits d) (row q x) (row q z) ∧
      ∀ b ∈ left e, b ∉ bits d → (b ∈ right e ↔ b ∈ row q z) := by
  let c := prm M
  have ha := labels_mem (obj hp)
  obtain ⟨z, hz, hsup⟩ := exists_bound_lt_of_regular c.km c.kr c.ok ha (sub hp)
    ⟨_, c.ok, small hp⟩
  have hn : z ∉ labels p := fun h ↦ mem_irrefl _ (hsup _ h)
  obtain ⟨w, hw, hf, hpre, htail⟩ := choose_fresh hp hx (trans ha hd)
    ((ord M).mem (sub hp hd)) hdx he
  obtain ⟨hq, _, hl⟩ := le_iff.mp (add hp hz hn hw hf)
  refine ⟨_, hq, hl, z, by rw [labels_pack]; exact mem_insert _ _, ?_, ?_⟩
  · intro i hi
    rw [row_pack, row_pack]
    by_cases h : i ∈ bits (labels p)
    · exact (plus_old hx hn h).trans ((hpre _ hi).symm.trans (plus_new h).symm)
    have hi' : i ∉ bits (insert z (labels p)) := by
      obtain ⟨j, hj, n, _, rfl⟩ := mem_prod.mp hi
      intro he
      rcases mem_insert_iff.mp (pair_mem_bits.mp he).1 with rfl | hj'
      · exact mem_irrefl _ (((ord M).mem hz).subset_of_mem (hsup _ hd) hj)
      exact h (pair_mem_bits.mpr ⟨hj', (pair_mem_bits.mp he).2⟩)
    have hh (a) : i ∉ line (plus p z w) a := by
      have hs := row_sub hq a
      rw [labels_pack, row_pack] at hs
      exact fun he ↦ hi' (hs he)
    exact iff_of_false (hh _) (hh _)
  intro b hb hbd
  rw [row_pack, plus_new (test_sub ha he hb)]
  exact (htail _ hb hbd).symm

theorem Covering.serve (h : Covering M τ p) (hp : p ∈ pool M) (hn : n ∈ omega)
    (ht : t ∈ tasks M (labels p)) :
    ∃ q ∈ pool M, Extends q p ∧ ∃ u ∈ tests M (labels q), Chosen M τ q n u ∧ Done q t u := by
  obtain ⟨x, hx, s, hs, rfl⟩ := mem_prod.mp ht
  obtain ⟨d, hd, e, he, rfl⟩ := mem_prod.mp hs
  simp only [Done, left_pair, right_pair]
  by_cases hdx : d ⊆ x
  case neg =>
    obtain ⟨q, hq, hl, _, u, hu, hc, hv⟩ := h p hp (.refl _) n hn x (sub hp hx)
    exact ⟨q, hq, hl, u, hu, hc, fun e ↦ (hdx e).elim, fun _ ↦ hv⟩
  have hd' : d ∈ labels p := (mem_insert_iff.mp hd).resolve_left
    fun hd ↦ mem_irrefl _ (hdx (hd.symm ▸ sub hp hx))
  obtain ⟨q, hq, hl, z, hz, hpre, htail⟩ := clone hp hx hd' hdx he
  obtain ⟨r, hr, hle, _, u, hu, hc, hh⟩ := h q hq hl n hn z (sub hq hz)
  refine ⟨r, hr, hle.trans hl, u, hu, hc, fun _ b hb ↦ ?_, fun e ↦ (e hdx).elim⟩
  refine ⟨fun hd ↦ (hle.2.2.2 _ (hl.1 hx) _ hz _ (hl.1 hd') hpre b hd).trans (hh _ hb),
    fun hd hbe ↦ (htail _ hbe hd).trans (Iff.trans ?_ (hh _ hb))⟩
  exact (hle.2.2.1 _ hz _ (bits_mono hl.1 (test_sub (labels_mem (obj hp)) he hbe))).symm

end TopologyByExample.Forcing.CoverRows
