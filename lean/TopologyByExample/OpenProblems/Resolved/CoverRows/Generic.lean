/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Fusion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The generic matrix

Every point and finite pattern occurs in the domain of some condition in the
generic filter. Meeting a basic test on an old row is absolute once the
relevant columns and the row are present.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {G : Set ZFSet.{u}} {x j b p q n u τ : ZFSet.{u}}

/-- The union of the matrices in the filter. -/
def matrix (M : Set ZFSet.{u}) [TransitiveModel M] (G : Set ZFSet.{u}) :=
  ZFSet.pairSep (fun x b ↦ ∃ p ∈ genericSet (poset M) G, b ∈ row p x) (K M) (bits (K M))

theorem matrix_mem {N : Set ZFSet.{u}} [TransitiveModel N] (hsub : M ⊆ N)
    (hm : genericSet (poset M) G ∈ N) : matrix M G ∈ N :=
  pairSep_mem (by unfold row line mat left right; zfdef)
    (hsub (km M)) (bits_mem (hsub (km M)))

theorem matrix_old (hg : IsGeneric (poset M) G) (hp : p ∈ G) (hx : x ∈ labels p) :
    EqOn (bits (labels p)) (line (matrix M G) x) (row p x) := by
  intro b hb
  have h := sub (hg.subset hp)
  rw [mem_line, matrix, pair_mem_pairSep]
  refine ⟨?_, fun e ↦ ⟨h hx, bits_mono h hb, p, (mem_genericSet hg.subset).mpr hp, e⟩⟩
  rintro ⟨_, _, q, hq, he⟩
  have hq' := (mem_genericSet hg.subset).mp hq
  obtain ⟨r, _, hrp, hrq⟩ := hg.directed hp hq'
  obtain ⟨hxq, hbq⟩ := pair_mem_prod.mp (mat_sub (hg.subset hq') (mem_line.mp he))
  exact ((le_iff.mp hrp).2.2.2.2.1 _ hx _ hb).mp
    (((le_iff.mp hrq).2.2.2.2.1 _ hxq _ hbq).mpr he)

theorem covered (hg : IsGeneric (poset M) G) (hx : x ∈ K M) :
    ∃ p ∈ G, x ∈ labels p := by
  have hm := trans (km M) hx
  refine hg.meets_of_refinements (F := fun p ↦ x ∈ labels p)
    (by unfold labels left; zfdef) ?_
  intro p hp
  obtain ⟨q, he, hq⟩ := include_point (hg.subset hp) hx
  exact ⟨q, he.mem_left, he, hq⟩

theorem matrix_diag (hg : IsGeneric (poset M) G) (hx : x ∈ K M) (hj : j ∈ K M) :
    (∃ n ∈ omega, pair j n ∈ line (matrix M G) x) ↔ x ≠ j := by
  obtain ⟨p, hp, hxp⟩ := covered hg hx
  obtain ⟨q, hq, hjq⟩ := covered hg hj
  obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp hq
  have hxr := (le_iff.mp hrp).2.2.1 hxp
  have hjr := (le_iff.mp hrq).2.2.1 hjq
  rw [← diag (hg.subset hr) hxr hjr]
  exact exists_congr fun _ ↦ and_congr_right
    fun hn ↦ matrix_old hg hr hxr _ (pair_mem_bits.mpr ⟨hjr, hn⟩)

theorem all_bits (hg : IsGeneric (poset M) G) (hp : p ∈ G)
    (hu : u ∈ finSubsetsIn M (bits (K M))) :
    ∃ r ∈ G, Extends r p ∧ u ∈ finSubsetsIn M (bits (labels r)) := by
  have hm := bits_mem (km M)
  obtain ⟨r, hr, he, h⟩ := filter_finite_lower_bound _ hg.toIsFilter hm hu hp
    (P := fun b t ↦ b ∈ bits (labels t)) (by
      intro b hb
      obtain ⟨j, hj, n, hn, rfl⟩ := mem_prod.mp (subset_of_mem_finSubsetsIn hm hu hb)
      obtain ⟨t, ht, h'⟩ := covered hg hj
      exact ⟨t, ht, pair_mem_bits.mpr ⟨h', hn⟩⟩)
  refine ⟨r, hr, (le_iff.mp he).2.2,
    mem_finSubsetsIn_of_finite (bits_mem (labels_mem (obj (hg.subset hr))))
      (finite_of_mem_finSubsetsIn hm hu) ?_⟩
  intro b hb
  obtain ⟨t, _, hbt, hrt⟩ := h _ hb
  exact bits_mono (le_iff.mp hrt).2.2.1 hbt

theorem all_tests (hg : IsGeneric (poset M) G) (hp : p ∈ G) (hu : u ∈ tests M (K M)) :
    ∃ r ∈ G, Extends r p ∧ u ∈ tests M (labels r) := by
  obtain ⟨s, hs, t, ht, rfl⟩ := mem_prod.mp hu
  obtain ⟨r, hr, he, hu⟩ := all_bits hg hp (union_mem_finSubsetsIn (bits_mem (km M)) hs ht)
  have hm := bits_mem (labels_mem (obj (hg.subset hr)))
  exact ⟨r, hr, he, pair_mem_prod.mpr
    ⟨mem_finSubsetsIn_of_subset hm hu (fun _ h ↦ mem_union.mpr (.inl h)),
      mem_finSubsetsIn_of_subset hm hu (fun _ h ↦ mem_union.mpr (.inr h))⟩⟩

theorem chosen_iff (hg : IsGeneric (poset M) G) (ht : τ ∈ M) (hname : IsName (pool M) τ)
    (hn : n ∈ omega) (hu : u ∈ tests M (K M)) :
    pair n u ∈ val G τ ↔ ∃ p ∈ G, Chosen M τ p n u := by
  have hm := pair_mem (trans (omega_mem (M := M)) hn) (trans (tests_mem (km M)) hu)
  have h := truth_mem hg (check_mem (poset M).one_mem hm) ht
    (isName_check (poset M).one_mem_P _) hname
  rwa [val_check hg.one_mem] at h

theorem reaches (hg : IsGeneric (poset M) G) (ht : τ ∈ M) (hname : IsName (pool M) τ)
    (hcov : ∀ n ∈ omega, ∀ x ∈ K M, ∃ u ∈ tests M (K M),
      pair n u ∈ val G τ ∧ Hits (line (matrix M G) x) u) (hp : p ∈ G) : Reaches M τ p := by
  intro n hn x hx
  obtain ⟨u, hu, huv, hh⟩ := hcov _ hn _ hx
  obtain ⟨q, hq, hch⟩ := (chosen_iff hg ht hname hn hu).mp huv
  obtain ⟨a, ha, hap, haq⟩ := hg.directed hp hq
  obtain ⟨b, hb, hxb⟩ := covered hg hx
  obtain ⟨c, hc, hca, hcb⟩ := hg.directed ha hb
  obtain ⟨r, hr, he, hu'⟩ := all_tests hg hc hu
  have hxr := he.1 ((le_iff.mp hcb).2.2.1 hxb)
  have hl := le_iff.mpr ⟨hg.subset hr, hg.subset hc, he⟩
  exact ⟨r, hg.subset hr, (le_iff.mp ((hl.trans hca).trans hap)).2.2, hxr, u, hu',
    ForcesMem.mono hch ((hl.trans hca).trans haq),
    hh.of_eq ((matrix_old hg hr hxr).symm.mono
      (test_sub (labels_mem (obj (hg.subset hr))) hu'))⟩

theorem hits_promise (hg : IsGeneric (poset M) G) (hp : p ∈ G) (hc : u ∈ promises p)
    (hx : x ∈ K M) : ∃ v ∈ u, Hits (line (matrix M G) x) v := by
  obtain ⟨q, hq, hxq⟩ := covered hg hx
  obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp hq
  have hcr := (le_iff.mp hrp).2.2.2.1 hc
  have hxr := (le_iff.mp hrq).2.2.1 hxq
  have h := hg.subset hr
  obtain ⟨v, hv, he⟩ := (sound h hcr hxr).1
  exact ⟨v, hv, he.of_eq ((matrix_old hg hr hxr).mono
    (test_sub (labels_mem (obj h)) (supported h hcr hv)))⟩

end TopologyByExample.Forcing.CoverRows
