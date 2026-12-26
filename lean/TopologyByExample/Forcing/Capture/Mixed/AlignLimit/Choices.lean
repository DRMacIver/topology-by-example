/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.AlignLimit.Tables

/-!
# Extending along the cofinal sequence

Reinterpret each earlier interval in the endpoint universe,
use masterhood there to advance to the next dense trace and
project both conditions, and read the choices back at the
supremum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureAlignLimit

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CapturePairing CaptureAlignment CaptureFlow

variable {Λ : Layout M} {κ : ZFSet.{u}}

variable {s₀ : Setup Λ X}

namespace Site

variable (s : Site s₀)

/-- Any permissible choice at a cut can be extended to the next cut
while fulfilling the next obligation. -/
theorem advance (n : ℕ) (hx : x ∈ s.U) (hp : p ∈ s.choices n x) :
    ∃ y ∈ s.U, s.moves n x y ∧ ∃ q ∈ s.choices (n + 1) y, (s.old (n + 1)).Le q p := by
  obtain ⟨E, he, hs, hd, hv⟩ := (s.duties _).mp ⟨n, rfl⟩
  have ha := s₀.old s.hg s.endpoint (s.common n) (s.below n)
  have hb := s₀.old s.hg s.endpoint (s.common (n + 1)) (s.below (n + 1))
  have hI := Law.before s.endpoint s.transfer s.hg (s.common (n + 1)) (s.below _)
    (s.prior _ (ZFSet.mem_inter.mp (s.listed (n + 1))).2 (s.common _)) (s.common n) (s.step n)
    (s.below n)
  rw [← s.choices_eq n hx] at hp
  obtain ⟨y, hy, hk, ⟨hl, d, hh, hld⟩, q, hq, hlq⟩ := CaptureAlignment.advance ha hb
    (s₀.current s.hg s.endpoint) (s.far_increase n) (s.far_cut _) hI hp
    (ZFSet.mem_inter.mp hx).2 he hd
  have hy' : y ∈ s.U := ZFSet.mem_inter.mpr ⟨hy, hk⟩
  have hd' : d ∈ s.U :=
    ZFSet.mem_inter.mpr ⟨hs (ZFSet.mem_inter.mp hh).1, (ZFSet.mem_inter.mp hh).2⟩
  refine ⟨_, hy', ⟨(s.system_cut.le (s.included hy') (s.included hx)).mp hl, d, hv ▸ hh,
    (s.system_cut.le (s.included hy') (s.included hd')).mp hld⟩, q, ?_, ?_⟩
  · rw [← s.choices_eq _ hy']
    exact hq
  change (s.far (n + 1)).Le q p at hlq
  rw [s.unchanged] at hlq
  exact hlq

/-- The listed orders are cofinal among the earlier orders and give
a choice scheme for their inverse limit. -/
theorem scheme : ∃ Q : ForcingPoset s.world.carrier, ∃ D,
    Inverse Q s.ambient D ∧ Scheme Q D s.U s.old s.choices s.moves := by
  have hp := fun j hj ↦ Λ.valid (Λ.ord.mem_trans (show j ∈ s.σ from hj) s.hσ)
  let t := Layout.earlier s.here hp
  have hl := s.ladder.limit (Λ.ord.mem s.hσ)
  have he : s.ambient = t.result hl.1 (Layout.cut_mem s.here) :=
    record_inj ((Λ.live s.here).code.symm.trans (Layout.at_limit s.here hl hp).code)
  have hu : Short s.world.carrier s.σ :=
    (short_iff (s₀.base.ccc s.hσ) s.here (trans Λ.mem s.hσ) (Λ.ord.mem s.hσ)).mpr
      (s.ladder.short (Λ.ord.mem s.hσ))
  have ho (n) : s.old n = t.order (s.ladder.mem n) :=
    record_inj ((Λ.old_live s.here (s.common n).mem (s.inside n)).code.symm.trans
      ((Λ.previous_value (Λ.empty s.here) (s.ladder.mem n)).symm.trans (t.code (s.ladder.mem n))))
  let D := dom (ran (val (part (Λ.hor s.hσ) s.G) (Λ.previousNames s.σ)))
  have ha (n) : Earlier (s.old n) (t.direct hl.1) D := by
    rw [ho n]
    exact t.earlier _ _
  refine ⟨t.direct hl.1, D, ?_, s.seen, ha, s.increase, ?_, s.orders,
    s.stored_choices, s.stored_moves, ?_, ?_⟩
  · rw [he]
    exact t.inverse _ _ hu
  · intro R hR
    obtain ⟨k, hk, he'⟩ := t.carriers.mp hR.index
    obtain ⟨n, hkn⟩ := s.ladder.cofinal _ hk
    refine ⟨n, nested hR.toCut (ha n).toCut ?_⟩
    rw [he', ho n]
    exact (t.cut hk (s.ladder.mem n) ((t.ord.mem (s.ladder.mem n)).subset_of_mem hkn)).sub
  · exact fun n _ _ ↦ piece_value (s.cut n)
      (Λ.old_live s.here (s.common n).mem (s.inside n)).normal _ _ _
  intro n x hx p hp
  obtain ⟨y, hy, hm, q, hq, hl⟩ := s.advance n hx hp
  exact ⟨_, hy, hm, _, hq, (ha _).mono hl⟩

end Site

end TopologyByExample.Forcing.CaptureAlignLimit
