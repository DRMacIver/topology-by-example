/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Alignment.Interval
public import TopologyByExample.Forcing.Capture.Mixed.Alignment.Marking
public import TopologyByExample.Forcing.Capture.Mixed.Transition.Step

/-!
# Composition of the two aligned traces

The second generic meets the interpretation of every swapped dense
set. The corresponding tagged point and its image are both in the
generic of the presentation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureAlignment

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CapturePairing

variable {Λ : Layout M} {κ : ZFSet.{u}}

open CaptureLift
open NoNewReals (names mem_names)

variable {P : ForcingPoset M.carrier} {R : ForcedPosetData M P} {t₀ : Presented R i}

namespace Step

variable (s₀ : Step t₀ θ K N h)
include s₀

/-- Transfer of membership in a tagged generic. -/
theorem paired (hj : IsGeneric t₀.poset J) (hg : IsGeneric P (part P J))
    (hp : p ∈ part P J) (hu : p ∈ aligned P K h)
    (hm : Matches P K h (part P J) (secondFilter t₀ J))
    (ha : a ∈ K) (hb : b ∈ names P K) (hh : ZFSet.pair i (ZFSet.pair a b) ∈ J) :
    apply h (ZFSet.pair i (ZFSet.pair a b)) ∈ J := by
  have h₀ := s₀.base
  have hb' := (mem_names.mp hb).1
  have hx := (tagged_iff t₀).mp (hj.subset hh)
  obtain ⟨ha', hb''⟩ := (active_tag t₀ hj hg hx).mp hh
  obtain ⟨hv, hw⟩ := mem_aligned.mp hu
  have hc := (agree_of_moves h₀.iso h₀.points h₀.order h₀.relation hv hw hg hp a
    (hg.subset ha') ha).mp ha'
  have he := s₀.full.image (h₀.iso.model₁.pair s₀.label (h₀.iso.model₁.pair ha hb'))
    (hj.subset hh)
  rw [s₀.tag_map ha hb'] at he ⊢
  exact (active_tag t₀ hj hg ((tagged_iff t₀).mp he)).mpr ⟨hc, hm _ hb hb''⟩

/-- Matching prefix and second generic filters yield an aligned master
in the full generic filter. -/
theorem reaches (hj : IsGeneric t₀.poset J) (hg : IsGeneric P (part P J))
    (hp : p ∈ part P J) (hu : p ∈ aligned P K h)
    (he : Meets (R.eval hg) (genericSubmodel P K (part P J)) (secondFilter t₀ J))
    (hm : Matches P K h (part P J) (secondFilter t₀ J)) :
    Hit J (aligned t₀.poset K h) := by
  let X := ZFSet.sep (fun τ ↦ val (part P J) τ ∈ secondFilter t₀ J) (names P K)
  have hX : ∀ E ∈ genericSubmodel P K (part P J), E ⊆ (R.eval hg).P →
      (R.eval hg).IsDense E → ∃ σ ∈ X, val (part P J) σ ∈ E := by
    intro E hE hs hd
    obtain ⟨x, hx, hv⟩ := he E hE hs hd
    obtain ⟨hx', hk⟩ := ZFSet.mem_inter.mp hv
    obtain ⟨τ, ht, hn, rfl⟩ := (mem_genericSubmodel_iff P hg.one_mem).mp hk
    exact ⟨_, ZFSet.mem_sep.mpr ⟨mem_names.mpr ⟨ht, hn⟩, hx⟩, hx'⟩
  refine hit (CaptureStages.normal R t₀.mem t₀.fresh) s₀.full hj fun D hd _ hD ↦ ?_
  have h₀ := s₀.base
  obtain ⟨d, hdk, hdD, a, ha, hak, b, hb, hbd, σ, hσ, hv⟩ :=
    s₀.tagged.lift h₀.points h₀.order h₀.pow hg ⟨_, hp, (mem_aligned.mp hu).1⟩ hd hD
      ZFSet.sep_subset hX
  have ht := (active_tag t₀ hj hg ((tagged_iff t₀).mp hbd.mem_left)).mpr
    ⟨ha, hv.symm ▸ (ZFSet.mem_sep.mp hσ).2⟩
  have hh := s₀.paired hj hg hp hu hm hak hb ht
  have hk := h₀.iso.model₁.pair s₀.label (h₀.iso.model₁.pair hak (mem_names.mp hb).1)
  have hl := s₀.full.le hk hdk hbd
  exact ⟨_, hdD, hdk, hj.upward ht hbd.mem_right hbd, hj.upward hh hl.mem_right hl⟩

/-- The paired marking construction extends the interval assertion
across the final two-step coordinate. -/
theorem interval : Align P t₀.poset K h := by
  intro x hx hk p hp hsh
  obtain ⟨d, hd, σ, hσ, he, hxd, htx⟩ := s₀.tagged.anchor hx hk
  have hv := shadow_mono P hxd hsh
  have hdp := (mem_twoStepP.mp he).1
  rw [(CaptureLift.cut t₀ s₀.normal).old_shadow hdp] at hv
  have hpd := s₀.normal ((below_iff hdp).mpr hv)
  obtain ⟨G, hg, hpg⟩ := exists_generic M P hpd.mem_left
  have hdg := hg.upward hpg hdp hpd
  have hn := mem_names.mpr ⟨hσ, R.B_names _ (mem_twoStepP.mp he).2.1⟩
  obtain ⟨r, hr, hl⟩ := s₀.last hg hpg hp hn (eval_mem hg hdg he)
  obtain ⟨J, hj, hJ, hJi⟩ := through t₀ s₀.normal hg hr.mem_left
  subst G
  have hxj := hj.upward (hJi _ hdg _ he hr) hx htx
  have hrH : r ∈ secondFilter t₀ J := by
    obtain ⟨a, ha, τ, hτ, rfl⟩ := pair_for hg hr.mem_left
    exact ((active_tag t₀ hj hg hτ).mp (hJi _ ha _ hτ (.refl hr.mem_left))).2
  obtain ⟨hH, hm⟩ := hl _ (second_generic t₀ hj hg) hrH
  obtain ⟨q, hq, hu⟩ := s₀.reaches hj hg hpg hp hH hm
  obtain ⟨u, hu', huq, hup⟩ := hj.directed hq (mem_part.mp hpg).2
  obtain ⟨v, -, hvu, hvx⟩ := hj.directed hu' hxj
  exact ⟨_, down (hvu.trans huq) hu, hvu.trans hup, hvx⟩

end Step

end TopologyByExample.Forcing.CaptureAlignment
