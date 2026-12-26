/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.RuleHonours
public import TopologyByExample.Forcing.Capture.Steps.Cone.Scheme
public import TopologyByExample.Forcing.Capture.Steps.Cone.Closure
public import TopologyByExample.Forcing.Capture.Signs.Small.JointAnswers
public import TopologyByExample.Forcing.Capture.Signs.Small.ChainEarly

/-!
# Successful stages of a signed guide

At a stage satisfying the club conditions the actual guide and its
comparison tables witness feasibility. Hence the recorded construction
accepted a scheme for some trial filter. The decisions already taken
force agreement on all earlier requests, so the accepted scheme gives
an answer also for the actual guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointCheck

open Filter TransitiveModel Capture.Trace CaptureTraces CaptureFrame Germ Program

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S X B D m U Y Z k l r δ q A J f : ZFSet.{u}}
  {C : PositiveCone V X m} {N : Device.{u}}

/-- A marked row meeting the earlier tests receives a single realized answer. -/
def AtRow (V : Set ZFSet.{u}) (N : Device.{u}) (S B D A r s w q J U E Q c δ : ZFSet.{u}) :=
  ∀ k ∈ S, ∀ Z ∈ B, ∀ Y ∈ V, apply J δ = Levels.mark k Y Z → ZFSet.omega ⊆ Y →
    Rule.Grading N S B r q δ Y Z → Answer N S B D (early B r δ) A s w q k Y Z U E Q c

theorem at_row_formula (N : Device.{u}) (S B D A r s w q J U E Q c δ : ℕ) :
    TreePoset.Uniform.{u} fun V _ ρ ↦ AtRow V N (ρ S) (ρ B) (ρ D) (ρ A) (ρ r) (ρ s) (ρ w)
      (ρ q) (ρ J) (ρ U) (ρ E) (ρ Q) (ρ c) (ρ δ) := by
  unfold AtRow Levels.mark
  uform [CaptureFormula.Term.value, Rule.grading N, answer_formula N]

theorem at_rows (p : JointStation V S X (tests V X S) U l)
    (h : Base V X S) (hs : Sections V X) (hf : FreshSections V X)
    (hcc : TraceCCC V X) (hc : CHIn V) (hr : Ranked V (tests V X S) r)
    (hn : N.Correct q) (hq : q ∈ V) (g : C.Guide U)
    (hp : p.s = restrict r (arraysOn S (tests V X S) S))
    (hst : Levels.Standard S (tests V X S) r (arraysOn S (tests V X S) S) p.E p.c)
    (hR : Chain.Record V S (tests V X S) C.accepts C.base A
      (Action V N S (tests V X S) C.base (arraysOn S (tests V X S) S) r p.s p.w q J) U f) :
    ∀ᶠ δ in clubs V, AtRow V N S (tests V X S) C.base (arraysOn S (tests V X S) S)
      r p.s p.w q J U p.E p.Q p.c δ := by
  have hd : C.base ⊆ S := fun _ hz ↦ h.tuples_sub C.arity (C.base_subset hz)
  have hr' : Ranked V (arraysOn S (tests V X S) S) p.s := hp.symm ▸ hr.jointArrays p.stored
  filter_upwards [club_limit V, joint_monitor p.frame p.stored hr hn hq,
    hR.locked p.stored C.base_mem hr, hR.confined p.stored hr,
    closure C h hs hf hcc hc hr hn hq] with δ hδ hm hl hconf hcl k hk Z hZ Y hY he hy hg
  have ht := hR.contains _ hδ.1
  have ha := trial (g.testFilter h hs) ht p.tables hst
  obtain ⟨ha', hc', hv⟩ := (Chain.state_iff p.stored).mp (hR.state hδ.1)
  obtain ⟨b, hb, hs', hu, hh⟩ := (p.retag hk).scheme h hs hf hr hδ.1 hm.toJointOps hcl
    hn hq g hZ hY hy ((Rule.grading_iff hn).mp hg) ha' hc' hconf ht
  obtain ⟨a, hh', k', _, Y', _, Z', _, he', U', _, E', _, Q', _, c', _, ha'', hh''⟩ :=
    Chain.Stages.accept hR.toSchedule p.stored hδ.1 hb hs' hu
      ⟨k, trans p.stored.domain hk, Y, hY, Z, trans hr.mem hZ, he, U, g.mem,
        p.E, p.tables.eq_mem, p.Q, p.tables.fix_mem, p.c, p.book.choices, ha, hh⟩
  have eq := he.symm.trans he'
  simp only [Levels.mark, ZFSet.pair_inj] at eq
  obtain ⟨rfl, rfl, rfl⟩ := eq
  have hsuc := (isLimitOrdinal_aleph1In (M := V)).2.2 _ hδ.1
  obtain ⟨hb', ht'⟩ := ZFSet.mem_sep.mp (hR.contains _ hsuc hh')
  have hagr := ha.agrees ha'' hd hv.sub hl
  refine ⟨a, hb', ht', Requests.transfer p.frame.alg hr hr' hp hδ.1 hZ hm hagr ?_
    (fun _ hf _ hx ↦ p.book.refl hf hx) hh''⟩
  rw [hp]
  exact hagr.tables p.frame.alg hr hm.toJointOps ha ha''

end TopologyByExample.Forcing.CaptureSmall.JointCheck
