/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondCapture
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Single selections from open compact covers

One guessed sequence covers the finite blocks. If it misses a compact
set, one witness for each index of the sequence would yield a countable
family in that compact set that escapes every block.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

variable {G : Agenda} {s : State}

theorem Complete.choose_cyl (h : Complete G s) (T : CoverTable)
    (ht : ∀ n (d : Finset R), ∀ x ∈ block s.M d, holds (T n d) x) :
    ∃ o ∈ s.req, ∀ n, ∃ d, o n = T n d := by
  obtain ⟨a,ha⟩ := G.covers T
  obtain ⟨t,u,hb,hu,he⟩ := h.step a
  have e := hu.ext.trans he
  have hv : ValidCover t (G.cover a) := by
    intro n d hd
    obtain ⟨hT,hl⟩ := ha n d (hb.rows ▸ hd)
    rw [hT]
    have hl' : ↑(T n d).1 ⊆ t.cols := by rw [hb.cols]; exact hl
    refine ⟨hl',?_⟩
    rintro _ ⟨c,hc,rfl⟩
    exact (holds_congr ((e.eqOn (hc.mono hd)).mono hl')).mpr (ht n d _ (val_mem _ hc))
  obtain ⟨o,ho,hf⟩ := hu.cover hv
  refine ⟨o,he.req ho,fun n ↦ ?_⟩
  obtain ⟨d,hd,he'⟩ := hf n
  exact ⟨d,he'.trans (ha n d (hb.rows ▸ hd)).1⟩

theorem exists_cylinder (s : State) (d : Finset R) (U : Set (Points s))
    (hu : IsOpen U) (h : part s d ⊆ U) :
    ∃ o : Cyl, (∀ x ∈ block s.M d, holds o x) ∧ ∀ x : Points s, holds o x.val → x ∈ U := by
  obtain ⟨V,hv,rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨o,ho,ho'⟩ := compact_cyl (block_compact s.M d.finite_toSet) hv
    (fun x hx ↦ h (show (⟨x,block_mono _ (subset_univ _) hx⟩ : Points s) ∈ part s d from hx))
  exact ⟨o,ho,fun _ hx ↦ ho' _ hx⟩

theorem Complete.covers_compact (h : Complete G s)
    (U : ℕ → Set (Set (Points s))) (hu : ∀ n, CoverGames.Legal .compact (U n)) :
    ∃ W : ℕ → Set (Points s), (∀ n, W n ∈ U n) ∧ ∀ K, IsCompact K → ∃ n, K ⊆ W n := by
  choose V hv hs using fun n d ↦ (hu n).2.2.2 _ (part_compact s d)
  choose T ht ht' using fun n d ↦
    exists_cylinder s d (V n d) ((hu n).2.1 _ (hv n d)) (hs n d)
  obtain ⟨o,ho,hf⟩ := h.choose_cyl T ht
  choose e he using hf
  refine ⟨fun n ↦ V n (e n),fun n ↦ hv _ _,fun K hk ↦ ?_⟩
  by_contra hb
  choose y hy hn using fun n ↦ not_subset.mp (not_exists.mp hb n)
  obtain ⟨d,hd⟩ := h.sequence K hk y hy
  obtain ⟨i,hi⟩ := h.good.cover o ho d (by rw [h.rows]; exact subset_univ _)
  have hh := hi (y i).val (hd i)
  rw [he] at hh
  exact hn i (ht' i (e i) _ hh)

theorem Complete.kRothberger (h : Complete G s) :
    CoverGames.Wins .compact .one .sequence (Points s) := by
  classical
  choose! V hv hc using h.covers_compact
  refine ⟨fun U n ↦ {V U n}, ?_, ?_⟩
  · intro U W n he
    rw [show U = W from funext fun i ↦ he i trivial]
  intro U hu
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hv U hu n), _, rfl⟩, fun K hk ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc U hu K hk
  exact ⟨_,mem_iUnion.mpr ⟨n,rfl⟩,hn⟩

end TopologyByExample.Alpha.DiamondGroup
