/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.OpenProblems.Resolved.MissingGraphs

/-!
# A core-compact semi-Hausdorff space that is not weakly locally compact

Let `Y` be a core-compact T₁ space in which compact sets have empty interior. Add to `Y` isolated
points `(y, n)` for all `y` in `Y` and all natural numbers `n`. A neighbourhood of a point of `Y`
contains an open set `O` of `Y` and all but finitely many of the points `(y, n)` with `y` in `O`.
The new space is core-compact. The complement of `y` and all the points `(y, n)` is a regular open
set, since `y` is an accumulation point of the points `(y, n)`, so the space is semi-Hausdorff. The
projection to `Y` maps a compact neighbourhood of a point of `Y` to a compact neighbourhood in `Y`,
so there is none.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.IsolatedCopies

/-- The points of `Y` and countably many copies of each of them. -/
private inductive Copies (Y : Type) : Type
  | orig (y : Y)
  | pt (y : Y) (n : ℕ)

open Copies

variable {Y : Type} [TopologicalSpace Y]

private def proj : Copies Y → Y
  | orig y => y
  | pt y _ => y

private instance : TopologicalSpace (Copies Y) where
  IsOpen U := ∀ y, orig y ∈ U → ∃ O : Set Y, IsOpen O ∧ y ∈ O ∧ ∃ E : Set (Copies Y), E.Finite ∧
    ∀ y' ∈ O, orig y' ∈ U ∧ ∀ n, pt y' n ∉ E → pt y' n ∈ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, mem_univ _, ∅, finite_empty, fun _ _ ↦
    ⟨mem_univ _, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV y hy := by
    obtain ⟨O, hO, hyO, E, hE, h⟩ := hU y hy.1
    obtain ⟨O', hO', hyO', E', hE', h'⟩ := hV y hy.2
    exact ⟨O ∩ O', hO.inter hO', ⟨hyO, hyO'⟩, E ∪ E', hE.union hE', fun z hz ↦
      ⟨⟨(h z hz.1).1, (h' z hz.2).1⟩, fun n hn ↦
        ⟨(h z hz.1).2 n fun h ↦ hn (.inl h), (h' z hz.2).2 n fun h ↦ hn (.inr h)⟩⟩⟩
  isOpen_sUnion S hS y := by
    rintro ⟨U, hU, hy⟩
    obtain ⟨O, hO, hyO, E, hE, h⟩ := hS U hU y hy
    exact ⟨O, hO, hyO, E, hE, fun z hz ↦ ⟨⟨U, hU, (h z hz).1⟩,
      fun n hn ↦ ⟨U, hU, (h z hz).2 n hn⟩⟩⟩

private theorem isOpen_iff {U : Set (Copies Y)} : IsOpen U ↔ ∀ y, orig y ∈ U → ∃ O : Set Y,
    IsOpen O ∧ y ∈ O ∧ ∃ E : Set (Copies Y), E.Finite ∧
      ∀ y' ∈ O, orig y' ∈ U ∧ ∀ n, pt y' n ∉ E → pt y' n ∈ U := Iff.rfl

private theorem continuous_proj : Continuous (proj : Copies Y → Y) :=
  continuous_def.2 fun O hO ↦ isOpen_iff.2 fun _ hy ↦ ⟨O, hO, hy, ∅, finite_empty,
    fun _ hz ↦ ⟨hz, fun _ _ ↦ hz⟩⟩

private theorem isOpen_pt (y : Y) (n : ℕ) : IsOpen {(pt y n : Copies Y)} :=
  isOpen_iff.2 fun _ h ↦ nomatch h

private theorem isClosed_pt (y : Y) (n : ℕ) : IsClosed {(pt y n : Copies Y)} :=
  ⟨isOpen_iff.2 fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, {pt y n}, finite_singleton _,
    fun _ _ ↦ ⟨fun h ↦ (nomatch h), fun _ h ↦ h⟩⟩⟩

private theorem coreCompactSpace [CoreCompactSpace Y] : CoreCompactSpace (Copies Y) := by
  refine ⟨fun U hU x hx ↦ ?_⟩
  cases x with
  | pt y n =>
    refine ⟨_, isOpen_pt y n, rfl, singleton_subset_iff.2 hx, fun 𝒰 _ hc ↦ ?_⟩
    obtain ⟨G, hG, hy⟩ := hc hx
    exact ⟨{G}, singleton_subset_iff.2 hG, finite_singleton _,
      singleton_subset_iff.2 ⟨G, rfl, hy⟩⟩
  | orig y =>
    obtain ⟨O, hO, hyO, E, hE, h⟩ := isOpen_iff.1 hU y hx
    obtain ⟨O', hO', hyO', hsub, hw⟩ := CoreCompactSpace.exists_wayBelowOpen O hO y hyO
    let V : Set (Copies Y) := {q | proj q ∈ O' ∧ ∀ z n, q = pt z n → q ∉ E}
    have hVU : V ⊆ U := by
      rintro (z | ⟨z, n⟩) hz
      · exact (h z (hsub hz.1)).1
      · exact (h z (hsub hz.1)).2 n (hz.2 z n rfl)
    refine ⟨V, isOpen_iff.2 fun z hz ↦ ⟨O', hO', hz.1, E, hE, fun z' hz' ↦
      ⟨⟨hz', fun _ _ h ↦ nomatch h⟩, fun n hn ↦ ⟨hz', fun _ _ _ ↦ hn⟩⟩⟩,
      ⟨hyO', fun _ _ h ↦ nomatch h⟩, hVU, fun 𝒰 ho hc ↦ ?_⟩
    let 𝒲 : Set (Set Y) := {W | IsOpen W ∧ ∃ G ∈ 𝒰, ∃ F : Set (Copies Y), F.Finite ∧
      ∀ y' ∈ W, orig y' ∈ G ∧ ∀ n, pt y' n ∉ F → pt y' n ∈ G}
    obtain ⟨ℱ, hℱ, hℱf, hℱc⟩ := hw 𝒲 (fun W hW ↦ hW.1) fun z hz ↦ by
      obtain ⟨G, hG, hzG⟩ := hc (h z hz).1
      obtain ⟨W, hW, hzW, F, hF, h'⟩ := isOpen_iff.1 (ho G hG) z hzG
      exact ⟨W, ⟨hW, G, hG, F, hF, h'⟩, hzW⟩
    choose! G hG F hF hGF using fun W (hW : W ∈ ℱ) ↦ (hℱ hW).2
    choose! g hg hgq using fun q (hq : q ∈ V) ↦ mem_sUnion.1 (hc (hVU hq))
    have hR : (⋃ W ∈ ℱ, F W).Finite := hℱf.biUnion hF
    refine ⟨G '' ℱ ∪ g '' ((⋃ W ∈ ℱ, F W) ∩ V), ?_,
      (hℱf.image _).union ((hR.inter_of_left _).image _), fun q hq ↦ ?_⟩
    · rintro _ (⟨W, hW, rfl⟩ | ⟨q, hq, rfl⟩)
      · exact hG W hW
      · exact hg q hq.2
    · obtain ⟨W, hW, hqW⟩ := hℱc hq.1
      by_cases hqF : q ∈ F W
      · exact ⟨g q, .inr (mem_image_of_mem _ ⟨mem_iUnion₂.2 ⟨W, hW, hqF⟩, hq⟩), hgq q hq⟩
      · refine ⟨G W, .inl (mem_image_of_mem _ hW), ?_⟩
        cases q with
        | orig z => exact (hGF W hW z hqW).1
        | pt z n => exact (hGF W hW z hqW).2 n hqF

private theorem regularOpen {U : Set (Copies Y)} (h : IsClopen U) : IsRegularOpen U := by
  rw [IsRegularOpen, h.isClosed.closure_eq, h.isOpen.interior_eq]

private theorem semiHausdorffSpace [T1Space Y] : SemiHausdorffSpace (Copies Y) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | pt a n => exact ⟨_, regularOpen ⟨isClosed_pt a n, isOpen_pt a n⟩, rfl, hxy.symm⟩
  | orig a =>
    cases y with
    | pt b n =>
      exact ⟨_, regularOpen (IsClopen.compl ⟨isClosed_pt b n, isOpen_pt b n⟩), hxy, fun h ↦ h rfl⟩
    | orig b =>
      let U : Set (Copies Y) := proj ⁻¹' {b}ᶜ
      have hU : IsOpen U := isOpen_compl_singleton.preimage continuous_proj
      have hb (n : ℕ) : pt b n ∉ closure U := fun h ↦ by
        obtain ⟨_, rfl, h'⟩ := mem_closure_iff.1 h _ (isOpen_pt b n) rfl
        exact h' rfl
      refine ⟨U, Subset.antisymm (fun q hq ↦ ?_) (interior_maximal subset_closure hU),
        fun h : a = b ↦ hxy (congrArg orig h), fun h ↦ h rfl⟩
      intro (hqb : proj q = b)
      subst hqb
      cases q with
      | pt z n => exact hb n (interior_subset hq)
      | orig z =>
        obtain ⟨O, -, hzO, E, hE, h⟩ := isOpen_iff.1 isOpen_interior z hq
        obtain ⟨n, hn⟩ := (hE.preimage (f := pt z) fun _ _ _ _ h ↦
          Copies.pt.inj h |>.2).infinite_compl.nonempty
        exact hb n (interior_subset ((h z hzO).2 n hn))

private theorem not_weaklyLocallyCompact [Nonempty Y]
    (h : ∀ (p : Y) (K : Set Y), IsCompact K → K ∉ 𝓝 p) :
    ¬WeaklyLocallyCompactSpace (Copies Y) := by
  intro hw
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨K, hK, hy⟩ := hw.exists_compact_mem_nhds (orig y)
  obtain ⟨U, hUK, hU, hyU⟩ := mem_nhds_iff.1 hy
  obtain ⟨O, hO, hyO, E, -, h'⟩ := isOpen_iff.1 hU y hyU
  exact h y _ (hK.image continuous_proj) (mem_of_superset (hO.mem_nhds hyO)
    fun z hz ↦ ⟨orig z, hUK (h' z hz).1, rfl⟩)

open FrontierMined in
/-- **TBE-OP-11415**: some core-compact semi-Hausdorff space is not weakly locally compact. -/
theorem op11415 : RankedTriple0664 := by
  obtain ⟨Y, _, _, _, _, h⟩ := LevelSpaces.exists_coreCompact_t1
  exact ⟨Copies Y, inferInstance, coreCompactSpace, semiHausdorffSpace, not_weaklyLocallyCompact h⟩

end TopologyByExample.OpenProblems.Resolved.IsolatedCopies
