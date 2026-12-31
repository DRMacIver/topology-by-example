/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Separation
public import TopologyByExample.Forcing.SplittingLimit.Build.Local

/-!
# Relative closedness of the prescribed colours

At any point other than the split point a sufficiently small neighbourhood meets
choices of only finitely many rows, and finitely many blocks from each of those.
The remaining finite collection of closed fibres is harmless.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

namespace Scene

variable {V : Set ZFSet.{u}} [TransitiveModel V] {f x y r q k n : ZFSet.{u}}
  {p : ZFSet.{u} → ZFSet.{u}}

/-- The prescribed colour class obtained by taking the given component of each kept pair. -/
def marks (C : Scene V) (f : ZFSet.{u}) (p : ZFSet.{u} → ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ r ∈ C.R, ∃ n ∈ ZFSet.omega, C.Keep f r n ∧
    x ∩ low r ∈ p (atPair f r n)) C.K

variable {C : Scene V}

theorem mem_marks : x ∈ C.marks f p ↔ x ∈ C.K ∧
    ∃ r ∈ C.R, ∃ n ∈ ZFSet.omega, C.Keep f r n ∧ x ∩ low r ∈ p (atPair f r n) :=
  ZFSet.mem_sep

private theorem definable_keep (C : Scene V) (hf : f ∈ V) : Definable2 V (C.Keep f) := by
  have hr := C.act.mem
  have hg := C.gm
  have hk := C.km
  unfold Keep Claim both atPair low window
  zfdef [definable_fst, definable_snd] <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

theorem marks_mem (C : Scene V) (hf : f ∈ V) (hp : Definable2 V fun y z ↦ y = p z)
    (hm : ∀ z ∈ V, p z ∈ V) : C.marks f p ∈ V := by
  have hr := C.act.mem
  apply sep_mem_of_definable _ C.km
  unfold low atPair
  zfdef [C.definable_keep hf, definable_fst, hp] <;>
    first | exact fun _ ↦ fst_mem | exact hm

theorem take_fst (w : ZFSet.{u}) : fst w ⊆ both w := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)

theorem take_snd (w : ZFSet.{u}) : snd w ⊆ both w := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

namespace Table

variable (h : C.Table f)

include h

theorem marks_away (hp : ∀ w, p w ⊆ both w) (hx : x ∈ C.marks f p) :
    x ∈ C.K ∧ x ≠ C.s := by
  obtain ⟨hx, r, hr, n, hn, _, hd⟩ := mem_marks.mp hx
  exact ⟨hx, fun he ↦ h.not_claim hr hn (show Claim f r n C.s from he ▸ hp _ hd)⟩

theorem marks_disjoint (hx : x ∈ C.marks f snd) : x ∉ C.marks f fst := by
  obtain ⟨hx, r, hr, n, hn, hi, hd⟩ := mem_marks.mp hx
  intro hy
  obtain ⟨-, q, hq, m, hm, hj, he⟩ := mem_marks.mp hy
  obtain ⟨rfl, rfl⟩ := h.kept_unique hr hq hn hm hi hj hx (take_snd _ hd) (take_fst _ he)
  exact (h.init r hr n hn).1 _ he hd

private theorem avoid_block (hp : ∀ w, p w ⊆ both w) (hx : x ∈ C.K)
    (hm : x ∉ C.marks f p) (hr : r ∈ C.R) (hn : n ∈ ZFSet.omega) :
    Late fun k ↦ C.Keep f r n → ∀ y, Hits y (disc C.a C.e x k) →
      y ∩ low r ∉ p (atPair f r n) := by
  by_cases hi : C.Keep f r n
  · have hs := C.act.sound r hr
    have hv := C.row_mem hr
    have hd {d} (hd : d ∈ p (atPair f r n)) : d ∈ block r n :=
      ((h.init r hr n hn).2 _ (hp _ hd)).1
    have hf : {d | d ∈ p (atPair f r n)}.Finite :=
      (hs.finite hv hn).subset fun _ hx ↦ hd hx
    refine (late_fin (p := fun d k ↦ ∀ y, Hits y (disc C.a C.e x k) → y ∩ low r ≠ d)
      hf (fun d he ↦ disc_separates C.ie hs.sub (hs.below hv hn (hd he)) (fun eq ↦
        hm (mem_marks.mpr ⟨hx, r, hr, n, hn, hi, eq ▸ he⟩)))).mono fun _ _ hf _ y hy hd ↦
          hf _ hd y hy rfl
  exact .of_all fun _ _ h ↦ (hi h).elim

private theorem avoid_row (hp : ∀ w, p w ⊆ both w) (hx : x ∈ C.K)
    (hm : x ∉ C.marks f p) (hr : r ∈ C.R) (hk : k ∈ ZFSet.omega)
    (hsep : ∀ y, Hits y (disc C.a C.e x k) → ¬ Hits y (C.ball k)) :
    Late fun i ↦ ∀ n ∈ ZFSet.omega, C.Keep f r n → ∀ y ∈ C.K,
      Hits y (disc C.a C.e x i) → y ∩ low r ∉ p (atPair f r n) := by
  obtain ⟨j, hj, hb⟩ := h.late_ball hr hk
  have he := late_fin (p := fun n i ↦ C.Keep f r n → ∀ y, Hits y (disc C.a C.e x i) →
    y ∩ low r ∉ p (atPair f r n)) (omega_fin hj)
    (fun _ hn ↦ h.avoid_block hp hx hm hr (omega_sub hj hn))
  refine (he.and (late_subset hk)).mono fun i _ ht n hn hi y hy hu hd ↦ ?_
  rcases omega_comp hn hj with hle | hlt
  · exact hsep y (disc_mono ht.2 hu) (hb n hn hle y hy (hp _ hd))
  exact ht.1 n hlt hi y hu hd

theorem marks_closed (hk : ∀ x ∈ C.K, x ⊆ C.a) (hp : ∀ w, p w ⊆ both w) :
    OffClosed C.a C.e C.K C.s (C.marks f p) := by
  intro x hx hs hm
  obtain ⟨k, hko, hsep⟩ := (disc_apart C.ie (hk x hx) (hk C.s C.hit) hs).exists
  have he := late_fin (p := fun r i ↦ ∀ n ∈ ZFSet.omega, C.Keep f r n → ∀ y ∈ C.K,
    Hits y (disc C.a C.e x i) → y ∩ low r ∉ p (atPair f r n))
    (window_finite C.ig hko)
    (fun _ hr ↦ h.avoid_row hp hx hm (mem_window.mp hr).1 hko hsep)
  obtain ⟨i, hi, ht, hle⟩ := (he.and (late_subset hko)).exists
  refine ⟨i, hi, fun y hy hu ↦ ?_⟩
  obtain ⟨hy, r, hr, n, hn, hkeep, hd⟩ := mem_marks.mp hy
  rcases omega_comp (C.num_omega hr) hko with hl | hl
  · exact hsep y (disc_mono hle hu) (C.ball_mono hl (h.claim_ball hr hn hy (hp _ hd)))
  exact ht r (mem_window.mpr ⟨hr, hl⟩) n hn hkeep y hy hu hd

theorem separator (hk : ∀ x ∈ C.K, x ⊆ C.a) :
    ∃ P ∈ V, Local V C.a C.K C.s P ∧ C.marks f snd ⊆ P ∧ ∀ x ∈ C.marks f fst, x ∉ P :=
  local_separator C.am C.em C.ie C.km hk C.hit
    (C.marks_mem h.mem definable_fst (fun _ ↦ fst_mem))
    (C.marks_mem h.mem definable_snd (fun _ ↦ snd_mem))
    (h.marks_closed hk take_fst) (h.marks_closed hk take_snd)
    (fun _ ↦ h.marks_disjoint) (fun _ ↦ h.marks_away take_snd)

end Table

end Scene

end TopologyByExample.Forcing.SplittingLimit.Build
