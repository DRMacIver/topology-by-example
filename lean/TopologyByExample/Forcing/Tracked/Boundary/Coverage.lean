/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Boundary.Lifting
public import TopologyByExample.Forcing.Tracked.Exception.Closed
import TopologyByExample.Forcing.Tracked.Compact
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Saturation prevents compact sets from escaping all exceptions

Suppose a closed subset of the remainder is contained in no exception.
The closures of its parts outside the individual exceptions have a common
point. The code meeting that closed set therefore reaches the common point
outside every exception. Saturation places an old terminal point inside
the closed set, contradicting containment in the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A : Boundary.{u}} {T : Space.{u}}
  {H G p : ZFSet.{u}}

private theorem escaping_point (h : T.Good V) (hG : G ∈ V) (hg : T.Closed G)
    (hu : ∀ J ∈ exceptions V, ¬ G ⊆ J) :
    ∃ p ∈ G, ∀ J ∈ exceptions V, T.Adh (G \ J) p := by
  let F := ZFSet.sep (fun D ↦ ∃ J ∈ exceptions V, ∀ x ∈ T.K, x ∈ D ↔
    ∀ B ∈ T.B, x ∈ B → ∃ y ∈ G, y ∉ J ∧ y ∈ B) (powersetIn V T.K)
  have hk := h.k_mem
  have hb := h.b_mem
  have hj := exceptions_mem (V := V)
  have hF : F ∈ V := sep_mem_of_definable (by zfdef) (powersetIn_mem hk)
  have eq (D) : D ∈ F ↔ ∃ J ∈ exceptions V, D = T.closure (G \ J) := by
    unfold F
    rw [ZFSet.mem_sep, mem_powersetIn hk]
    constructor
    · rintro ⟨⟨-, hs⟩, J, hJ, he⟩
      refine ⟨J, hJ, ZFSet.ext fun x ↦ ?_⟩
      constructor
      · intro hx
        refine Space.mem_closure.mpr ⟨hs hx, fun B hB hxb ↦ ?_⟩
        obtain ⟨y, hy, hn, hyb⟩ := (he x (hs hx)).mp hx _ hB hxb
        exact ⟨y, ZFSet.mem_sdiff.mpr ⟨hy, hn⟩, hyb⟩
      intro hx
      obtain ⟨hxK, ht⟩ := Space.mem_closure.mp hx
      refine (he x hxK).mpr fun _ hB hxb ↦ ?_
      obtain ⟨y, hy, hyb⟩ := ht _ hB hxb
      exact ⟨y, (ZFSet.mem_sdiff.mp hy).1, (ZFSet.mem_sdiff.mp hy).2, hyb⟩
    rintro ⟨J, hJ, rfl⟩
    refine ⟨⟨Space.closure_mem h.toInternal (sdiff_mem hG (trans hj hJ)),
      (Space.closed_closure _ _).1⟩, J, hJ, fun x hx ↦ ?_⟩
    rw [Space.mem_closure, and_iff_right hx]
    unfold Space.Adh
    simp only [ZFSet.mem_sdiff, and_assoc]
  have hd (D) (hD : D ∈ F) (E) (hE : E ∈ F) : ∃ L ∈ F, L ⊆ D ∧ L ⊆ E := by
    obtain ⟨J, hJ, rfl⟩ := (eq _).mp hD
    obtain ⟨K, hK, rfl⟩ := (eq _).mp hE
    obtain ⟨L, hL, hJL, hKL⟩ := exceptions_union hJ hK
    have hm (S) (hs : S ⊆ L) : T.closure (G \ L) ⊆ T.closure (G \ S) := by
      intro x hx
      obtain ⟨hxK, ht⟩ := Space.mem_closure.mp hx
      refine Space.mem_closure.mpr ⟨hxK, ht.mono ?_⟩
      intro y hy
      obtain ⟨hyG, hn⟩ := ZFSet.mem_sdiff.mp hy
      exact ZFSet.mem_sdiff.mpr ⟨hyG, fun he ↦ hn (hs he)⟩
    exact ⟨_, (eq _).mpr ⟨L, hL, rfl⟩, hm J hJL, hm K hKL⟩
  obtain ⟨J, hJ⟩ := exists_exception (V := V)
  have hne : ∃ D, D ∈ F := ⟨_, (eq _).mpr ⟨J, hJ, rfl⟩⟩
  have hclosed (D) (hd : D ∈ F) : T.Closed D := by
    obtain ⟨_, -, rfl⟩ := (eq D).mp hd
    exact Space.closed_closure _ _
  have hi (D) (hd : D ∈ F) : ∃ x ∈ G, x ∈ D := by
    obtain ⟨J, hJ, rfl⟩ := (eq D).mp hd
    by_contra! hn
    exact hu J hJ fun x hx ↦ by_contra fun he ↦ hn _ hx
      (Space.mem_closure.mpr ⟨hg.1 hx, fun _ _ hxb ↦
        ⟨x, ZFSet.mem_sdiff.mpr ⟨hx, he⟩, hxb⟩⟩)
  obtain ⟨x, hx, hh⟩ := Space.directed_compact h hG hg hF hclosed hne hd hi
  exact ⟨x, hx, fun _ hj ↦
    (Space.mem_closure.mp (hh _ ((eq _).mpr ⟨_, hj, rfl⟩))).2⟩

private theorem covered (hA : A.T.Internal V) (h : T.Good V) (hl : A.Lifting T)
    (hj : A.J = exceptions V) (hJ : ∀ J ∈ exceptions V, T.Closed J)
    (hn : ∀ p ∈ A.T.R, ∀ a ∈ aleph1In V, ∃ x ∈ A.T.X, A.T.At p a x)
    (ho : A.Holds V) (hG : G ∈ V) (hg : T.Closed G) (hs : G ⊆ T.R) :
    ∃ J ∈ A.J, G ⊆ J := by
  rw [hj]
  by_contra! hu
  obtain ⟨p, hp, ht⟩ := escaping_point h hG hg hu
  have hr : G ⊆ A.T.R := hl.rem ▸ hs
  let E := ZFSet.sep (fun b ↦ ∃ x ∈ G, x ∈ b) A.T.B
  have hE : E ∈ V := sep_mem_of_definable (by zfdef) hA.b_mem
  have he : A.Hit E := by
    refine ⟨ZFSet.sep_subset, fun b hb F _ hF hsub ↦ ?_⟩
    obtain ⟨y, hy, hyb⟩ := (ZFSet.mem_sep.mp hb).2
    obtain ⟨c, hc, hyc⟩ := ZFSet.mem_sUnion.mp (hsub hyb)
    exact ⟨c, hc, ZFSet.mem_sep.mpr ⟨hF hc, y, hy, hyc⟩⟩
  have hreach : A.Reaches p E := by
    intro b hb hpb J hj'
    have hje := hj ▸ hj'
    obtain ⟨U, hU, rfl⟩ := hl.lift _ hb
    obtain ⟨x, hx, hxu⟩ := ht J hje _ hU (ZFSet.mem_inter.mp hpb).1
    obtain ⟨hxG, hxJ⟩ := ZFSet.mem_sdiff.mp hx
    obtain ⟨C, hC, hxc, hc⟩ := (hJ J hje).avoid (hg.1 hxG) hxJ
    obtain ⟨B, hB, hxb, hsub⟩ := h.refine _ hU _ hC _ hxu hxc
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hl.trace _ hB, x, hxG,
      ZFSet.mem_inter.mpr ⟨hxb, hl.oldR (hr hxG)⟩⟩, ?_⟩
    intro y hy
    obtain ⟨hyB, hyK⟩ := ZFSet.mem_inter.mp hy
    obtain ⟨hyU, hyC⟩ := ZFSet.mem_inter.mp (hsub hyB)
    exact ZFSet.mem_sdiff.mpr ⟨ZFSet.mem_inter.mpr ⟨hyU, hyK⟩, hc y hyC⟩
  obtain ⟨a, ha, ha'⟩ := ho E hE he p (hr hp) hreach
  obtain ⟨x, hx, hx'⟩ := hn p (hr hp) a ha
  have hxX := (h.at_sub (hl.fibre hx')).2.2
  have hxG := hg.2 x (h.x_sub hxX) fun B hB hxb ↦ by
    have hb := ha' x hx hx' _ (hl.trace B hB) (ZFSet.mem_inter.mpr ⟨hxb, hl.oldX hx⟩)
    obtain ⟨y, hy, hyb⟩ := (ZFSet.mem_sep.mp hb).2
    exact ⟨y, hy, (ZFSet.mem_inter.mp hyb).1⟩
  exact (ZFSet.mem_sdiff.mp (h.rem ▸ hs hxG)).2 hxX

/-- Every compact set consisting only of branches lies in one exception. -/
theorem covered_of_holds (hA : A.T.Internal V) (h : (space V H).Good V)
    (hl : A.Lifting (space V H)) (hj : A.J = exceptions V)
    (hs : Splits V H (aleph1In V)) (hf : Lines V H (aleph1In V))
    (hn : ∀ p ∈ A.T.R, ∀ a ∈ aleph1In V, ∃ x ∈ A.T.X, A.T.At p a x)
    (ho : A.Holds V) : ∀ G ∈ V, (space V H).Closed G → G ⊆ (space V H).R → ∃ J ∈ A.J, G ⊆ J :=
  fun _ hG ↦ covered hA h hl hj (fun _ hJ ↦ exception_closed hs hf hJ) hn ho hG

end TopologyByExample.Forcing.Tracked.Boundary
