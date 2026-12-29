/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.NewRows

/-!
# Sparsity after simultaneous activation

Different new rows never conflict at related centres. Each new row avoids all of any
comparable higher old row eventually. In the other direction, every sufficiently late
old block can be touched by at most one batch of the new row, and that batch has size
at most the index of the old block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {t u r q f m n k d : ZFSet.{u}}

private theorem thin_of_clear (V : Set ZFSet.{u}) [TransitiveModel V]
    (h : ∀ d ∈ block r n, ¬ Occurs q (low r) d) :
    HasInjectionIn V (lost r q n) n := by
  have he : lost r q n = ∅ := by
    ext d
    exact iff_of_false (fun hd ↦ h d (mem_lost.mp hd).1 (mem_lost.mp hd).2)
      (ZFSet.notMem_empty d)
  rw [he]
  exact hasInjectionIn_of_subset (empty_mem V) (ZFSet.empty_subset _)

namespace Plan

/-- A batch of the new row touches a particular old block. -/
def Touch (B : Plan V) (f t r m n : ZFSet.{u}) : Prop :=
  ∃ x ∈ B.read f t n, x ∩ low r ∈ block r m

namespace Run

variable {B : Plan V} (h : B.Run f)

include h

theorem new_old (ht : t ∈ B.T) (hr : r ∈ B.R) : Sparse V (B.newRow f t) r := by
  intro _ hl hc
  rw [low_new] at hl
  rw [low_new, centre_new] at hc
  refine (late_window B.ig hr).mono fun n hn hw ↦ thin_of_clear V ?_
  rw [h.block_eq ht hn, low_new]
  exact fun _ hd ↦ h.read_free ht hn hd _ hw hl hc

theorem new_new (ht : t ∈ B.T) (hu : u ∈ B.T) :
    Sparse V (B.newRow f t) (B.newRow f u) := by
  intro hne hl hc
  rw [low_new, low_new] at hl
  rw [low_new, centre_new, centre_new] at hc
  refine .of_all fun n hn ↦ thin_of_clear V ?_
  rw [h.block_eq ht hn, low_new]
  rintro d hd ⟨m, hm, y, hy, he⟩
  rw [h.block_eq hu hm] at hy
  rcases (isOrdinal_omega.mem (B.time_omega ht hn)).mem_trichotomous
    (isOrdinal_omega.mem (B.time_omega hu hm)) with hl' | he' | hg
  · have hs := h.sound ht
    have hd' : d ∈ block (B.newRow f t) n := by rwa [h.block_eq ht hn]
    have heq : d ≠ centre u ∩ low t := by
      rw [hc, ← centre_new (B := B) (f := f)]
      exact hs.away hn hd'
    exact (h.read_before hu hm ht hn hl' hy hd).2 hl heq he
  · exact hne (congrArg (B.newRow f) (B.time_eq ht hn hu hm he').1)
  exact (h.read_before ht hn hu hm hg hd hy).1 he

private theorem late_touch (ht : t ∈ B.T) (hr : r ∈ B.R) :
    Late fun m ↦ ∀ n ∈ ZFSet.omega, B.Touch f t r m n → r ∈ window B.R B.g n := by
  obtain ⟨j, hj, hw⟩ := late_window B.ig hr
  have hl : Late fun m ↦ ∀ n ∈ j, ∀ x ∈ B.read f t n, x ∩ low r ∉ block r m := by
    refine late_fin (omega_fin hj) fun n hn ↦ ?_
    have hf := pool_finite (low_mem (trans B.tm ht)) (h.read_pool ht (omega_sub hj hn))
    exact late_fin hf fun _ _ ↦ late_notin (B.act.sound r hr) _
  refine hl.mono fun _ _ he n hn hh ↦ ?_
  rcases omega_comp hn hj with hle | hlt
  · exact hw n hn hle
  obtain ⟨x, hx, hd⟩ := hh
  exact (he n hlt x hx hd).elim

private theorem no_second (ht : t ∈ B.T) (hn : n ∈ ZFSet.omega)
    (hm : m ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega)
    (hl : low r ⊆ low t) (hc : centre t ∩ low r = centre r)
    (hw : r ∈ window B.R B.g n) (hn' : B.Touch f t r m n) (hk' : B.Touch f t r m k) :
    B.time t k ∉ B.time t n := by
  intro he
  obtain ⟨A, hh, hi⟩ := h.2 t ht n hn
  obtain ⟨x, hx, hd⟩ := hn'
  obtain ⟨y, hy, hy'⟩ := hk'
  refine (Batch.fits hh hx).2.2.2.1 r hw hl hc m hm (.inr
    ⟨_, hi t ht k hk he, y, ?_, hy'⟩) hd
  rwa [snd_pair]

private theorem touch_cost (ht : t ∈ B.T) (hn : n ∈ ZFSet.omega)
    (hm : m ∈ ZFSet.omega) (hl : low r ⊆ low t) (hc : centre t ∩ low r = centre r)
    (hw : r ∈ window B.R B.g n) (hn' : B.Touch f t r m n) : num (B.read f t n) ≤ num m := by
  obtain ⟨A, hh, _⟩ := h.2 t ht n hn
  obtain ⟨x, hx, hd⟩ := hn'
  refine (Batch.cost hh (trans B.tm ht) hn).trans ((cube_injects (V := V) hn hm).mp ?_)
  by_contra he
  exact (Batch.fits hh hx).2.2.2.1 r hw hl hc m hm (.inl he) hd

theorem old_new (hr : r ∈ B.R) (ht : t ∈ B.T) : Sparse V r (B.newRow f t) := by
  intro _ hl hc
  rw [low_new] at hl
  rw [centre_new] at hc
  have hv := trans B.act.mem hr
  have hm' := B.new_mem h.1 (trans B.tm ht)
  refine (h.late_touch ht hr).mono fun m hm hw ↦ ?_
  by_cases hi : ∃ n ∈ ZFSet.omega, B.Touch f t r m n
  · obtain ⟨n, hn, hh⟩ := hi
    have ht' : ∀ k ∈ ZFSet.omega, B.Touch f t r m k → k = n := by
      intro k hk hh'
      rcases (isOrdinal_omega.mem (B.time_omega ht hk)).mem_trichotomous
        (isOrdinal_omega.mem (B.time_omega ht hn)) with hlt | he | hgt
      · exact (h.no_second ht hn hm hk hl hc (hw n hn hh) hh hh' hlt).elim
      · exact (B.time_eq ht hk ht hn he).2
      exact (h.no_second ht hk hm hn hl hc (hw k hk hh') hh' hh hgt).elim
    have hf := pool_finite (low_mem (trans B.tm ht)) (h.read_pool ht hn)
    let π := fun x : ZFSet.{u} ↦ x ∩ low r
    have hs : {d | d ∈ lost r (B.newRow f t) m} ⊆ π '' {x | x ∈ B.read f t n} := by
      intro d hd
      obtain ⟨hd, k, hk, x, hx, rfl⟩ := mem_lost.mp hd
      rw [h.block_eq ht hk] at hx
      obtain rfl := ht' k hk ⟨x, hx, hd⟩
      exact ⟨x, hx, rfl⟩
    apply (thin_iff hm (lost_mem hv hm' hm) ((B.act.sound r hr).lost_finite hv hm)).mpr
    exact (Set.ncard_le_ncard hs (hf.image π)).trans
      ((Set.ncard_image_le hf).trans (h.touch_cost ht hn hm hl hc (hw n hn hh) hh))
  refine thin_of_clear V ?_
  rintro d hd ⟨n, hn, x, hx, rfl⟩
  rw [h.block_eq ht hn] at hx
  exact hi ⟨n, hn, x, hx, hd⟩

end Run

end Plan

end TopologyByExample.Forcing.SplittingLimit.Build
