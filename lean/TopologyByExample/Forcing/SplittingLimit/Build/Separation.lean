/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Diagonal

/-!
# Thinning the choices to disjoint fibres

A row eventually avoids every projection of a fixed higher row. Hence, against a lower
row, only a finite initial segment could cause trouble. Its finitely many fibres miss
the split point. By shrinking we avoid these too. Each row has to defer to only finitely
many others.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {f r q k n m x U : ZFSet.{u}}

/-- The chosen points claim their entire fibres. -/
def Claim (f r n x : ZFSet.{u}) : Prop :=
  x ∩ low r ∈ both (atPair f r n)

namespace Scene

/-- Keep the choices in a block only when no earlier row claims a common point. -/
def Keep (C : Scene V) (f r n : ZFSet.{u}) : Prop :=
  ∀ q ∈ window C.R C.g (apply C.g r), ∀ m ∈ ZFSet.omega,
    ∀ x ∈ C.K, Claim f r n x → ¬ Claim f q m x

namespace Table

variable {C : Scene V} (h : C.Table f)

include h

theorem block_of_claim (hr : r ∈ C.R) (hn : n ∈ ZFSet.omega) (hx : Claim f r n x) :
    x ∩ low r ∈ block r n :=
  ((h.init r hr n hn).2 _ hx).1

theorem claim_ball (hr : r ∈ C.R) (hn : n ∈ ZFSet.omega)
    (hx : x ∈ C.K) (hc : Claim f r n x) : Hits x (C.ball (apply C.g r)) :=
  ((h.init r hr n hn).2 _ hc).2 x hx rfl

theorem not_claim (hr : r ∈ C.R) (hn : n ∈ ZFSet.omega) : ¬ Claim f r n C.s := by
  have hs := C.act.sound r hr
  exact fun hc ↦ hs.away hn (h.block_of_claim hr hn hc) ((C.relevant r hr).centre_eq hs)

theorem late_ball (hr : r ∈ C.R) (hk : k ∈ ZFSet.omega) :
    Late (fun n ↦ ∀ x ∈ C.K, Claim f r n x → Hits x (C.ball k)) :=
  (h.late r hr k hk).mono fun _ _ hd _ hx hc ↦ (hd.2.2 _ hc).1 _ hx rfl

theorem late_higher (hr : r ∈ C.R) (hq : q ∈ C.R) (hne : r ≠ q) (hle : low r ⊆ low q) :
    Late (fun n ↦ ∀ m ∈ ZFSet.omega, ∀ x, Claim f r n x → ¬ Claim f q m x) := by
  obtain ⟨k, hk, hw⟩ := (late_window C.ig hq).exists
  have hh := C.mem_higher.mpr ⟨hw, hne, hle⟩
  exact (h.late r hr k hk).mono fun _ _ hd m hm x hx hy ↦
    (hd.2.2 _ hx).2 _ hh ⟨m, hm, _, h.block_of_claim hq hm hy, cut_cut hle⟩

theorem late_apart (hr : r ∈ C.R) (hq : q ∈ C.R) (hm : m ∈ ZFSet.omega) :
    Late (fun n ↦ ∀ x ∈ C.K, Claim f r n x → ¬ Claim f q m x) := by
  have hs := C.act.sound q hq
  have hv := C.row_mem hq
  obtain ⟨k, hk, hsep⟩ := (late_fin (p := fun d k ↦
    ∀ x, Hits x (C.ball k) → x ∩ low q ≠ d) (hs.finite hv hm) fun d hd ↦
      disc_separates C.ie hs.sub (hs.below hv hm hd) (fun he ↦
        hs.away hm hd (he.symm.trans ((C.relevant q hq).centre_eq hs)))).exists
  exact (h.late_ball hr hk).mono fun _ _ hb x hx hc hd ↦
    hsep _ (h.block_of_claim hq hm hd) x (hb x hx hc) rfl

theorem late_other (hr : r ∈ C.R) (hq : q ∈ C.R) (hne : r ≠ q) :
    Late (fun n ↦ ∀ m ∈ ZFSet.omega, ∀ x ∈ C.K, Claim f r n x → ¬ Claim f q m x) := by
  rcases (C.act.sound r hr).ord.mem_trichotomous (C.act.sound q hq).ord with hlt | he | hgt
  · exact (h.late_higher hr hq hne ((C.act.sound q hq).ord.subset_of_mem hlt)).mono
      fun _ _ hd m hm x _ ↦ hd m hm x
  · exact (h.late_higher hr hq hne (fun _ hi ↦ he ▸ hi)).mono fun _ _ hd m hm x _ ↦ hd m hm x
  obtain ⟨k, hk, ha⟩ := h.late_higher hq hr hne.symm ((C.act.sound r hr).ord.subset_of_mem hgt)
  refine (late_fin (p := fun m n ↦ ∀ x ∈ C.K, Claim f r n x → ¬ Claim f q m x)
    (omega_fin hk) (fun _ hm ↦ h.late_apart hr hq (omega_sub hk hm))).mono
      fun n hn hb m hm x hx hc hd ↦ ?_
  rcases omega_comp hm hk with hle | hl
  · exact ha m hm hle n hn x hd hc
  exact hb m hl x hx hc hd

theorem late_keep (hr : r ∈ C.R) : Late (C.Keep f r) := by
  unfold Keep
  refine late_fin (window_finite C.ig (C.num_omega hr)) fun q hq ↦ ?_
  obtain ⟨hq, hlt⟩ := mem_window.mp hq
  exact h.late_other hr hq fun he ↦ ZFSet.mem_irrefl _ (he ▸ hlt)

theorem kept_unique (hr : r ∈ C.R) (hq : q ∈ C.R) (hn : n ∈ ZFSet.omega)
    (hm : m ∈ ZFSet.omega) (hi : C.Keep f r n) (hj : C.Keep f q m)
    (hx : x ∈ C.K) (hc : Claim f r n x) (hd : Claim f q m x) : r = q ∧ n = m := by
  rcases (isOrdinal_omega.mem (C.num_omega hr)).mem_trichotomous
    (isOrdinal_omega.mem (C.num_omega hq)) with hl | he | hg
  · exact (hj _ (mem_window.mpr ⟨hr, hl⟩) _ hn _ hx hd hc).elim
  · obtain rfl := index_inj C.ig hr hq he
    exact ⟨rfl, (C.act.sound r hr).disjoint hn hm
      (h.block_of_claim hr hn hc) (h.block_of_claim hq hm hd)⟩
  exact (hi _ (mem_window.mpr ⟨hq, hg⟩) _ hm _ hx hc hd).elim

end Table

end Scene

end TopologyByExample.Forcing.SplittingLimit.Build
