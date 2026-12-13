/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0498.Base

/-!
# Transporting nonvanishing extensions along a continuum

Uniformly close boundary data give equivalent extension problems. To see
this, rescale an extension away from zero, keeping its boundary values.
Connectedness of the parameter space then suffices to transfer extension.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0498

open TopologyByExample.PseudoArcConstruction

variable {X C E : Type} [TopologicalSpace X] [TopologicalSpace C]
    [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Extend to the whole space while avoiding zero. -/
def ExtendsAway (S : Set X) (f : X → E) : Prop :=
  ∃ w : X → E, Continuous w ∧ (∀ x, w x ≠ 0) ∧ EqOn w f S

private theorem perturb {f g : X → E} {S : Set X}
    (hf : Continuous f) (hg : Continuous g) (hw : ExtendsAway S f)
    {r : ℝ} (hm : ∀ x ∈ S, r ≤ ‖f x‖)
    (hclose : ∀ x, dist (g x) (f x) < r) : ExtendsAway S g := by
  obtain ⟨w, hc, hn, he⟩ := hw
  let t := fun x => max 1 (r / ‖w x‖)
  have ht : Continuous t :=
    continuous_const.max (continuous_const.div hc.norm fun x => norm_ne_zero_iff.mpr (hn x))
  refine ⟨fun x => t x • w x - (f x - g x), (ht.smul hc).sub (hf.sub hg), ?_, ?_⟩
  · intro x hx
    have h1 : 1 ≤ t x := le_max_left _ _
    have h2 : r ≤ t x * ‖w x‖ :=
      (div_le_iff₀ (norm_pos_iff.mpr (hn x))).mp (le_max_right _ _)
    have heq := congrArg norm (sub_eq_zero.mp hx)
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (zero_le_one.trans h1)] at heq
    have hlt := hclose x
    rw [dist_comm, dist_eq_norm] at hlt
    exact hlt.not_ge (heq ▸ h2)
  · intro x hx
    have h : r ≤ ‖w x‖ := (he hx).symm ▸ hm x hx
    have ht1 : t x = 1 := max_eq_left ((div_le_one (norm_pos_iff.mpr (hn x))).mpr h)
    simp only [ht1, one_smul, he hx, sub_sub_cancel]

/-- Extension through a family parametrized by a compact connected space. -/
theorem extension [CompactSpace X] [CompactSpace C] [ConnectedSpace C]
    {S : Set X} (hS : IsClosed S) (F : X × C → E) (hF : Continuous F)
    (hn : ∀ x ∈ S, ∀ c, F (x, c) ≠ 0) (a b : C)
    (hb : ExtendsAway S (fun x => F (x, b))) :
    ExtendsAway S (fun x => F (x, a)) := by
  obtain ⟨r, hr, hmin⟩ := compact_gap (hS.prod (isClosed_univ (X := C))).isCompact
    hF.norm (fun y hy => norm_pos_iff.mpr (hn y.1 hy.1 y.2))
  let A := {c : C | ExtendsAway S (fun x => F (x, c))}
  have hc (c : C) : Continuous (fun x => F (x, c)) :=
    hF.comp (continuous_id.prodMk continuous_const)
  have localEq (c : C) : ∀ᶠ d in 𝓝 c, d ∈ A ↔ c ∈ A := by
    let T := {y : X × C | r ≤ dist (F y) (F (y.1, c))}
    have ht : IsClosed T :=
      isClosed_le continuous_const (hF.dist ((hc c).comp continuous_fst))
    have ho := (isClosedMap_snd_of_compactSpace _ ht).isOpen_compl
    have hmem : c ∈ (Prod.snd '' T)ᶜ := by
      rintro ⟨⟨x, d⟩, hx, rfl⟩
      exact hr.not_ge (by simpa [T] using hx)
    filter_upwards [ho.mem_nhds hmem] with d hd
    have hclose (x) : dist (F (x, d)) (F (x, c)) < r :=
      lt_of_not_ge fun h => hd ⟨(x, d), h, rfl⟩
    exact ⟨fun h => perturb (hc d) (hc c) h
        (fun x hx => hmin (x, d) ⟨hx, mem_univ _⟩) (fun x => by rw [dist_comm]; exact hclose x),
      fun h => perturb (hc c) (hc d) h
        (fun x hx => hmin (x, c) ⟨hx, mem_univ _⟩) hclose⟩
  have hopen : IsOpen A :=
    isOpen_iff_mem_nhds.mpr fun c hc => (localEq c).mono fun _ hd => hd.mpr hc
  have hclosed : IsClosed A :=
    isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun c hc =>
      (localEq c).mono fun _ hd => mt hd.mp hc)
  exact show a ∈ A by rw [IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨b, hb⟩]; exact mem_univ _

/-- A single scale works for every parameter, by compactness. -/
theorem uniform_scale [CompactSpace C] (H : Space × C → Space) (hH : Continuous H) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x y : Space, dist x y < δ →
      ∀ c, dist (H (x, c)) (H (y, c)) < 1 / 2 := by
  let bad := {z : (Space × Space) × C |
    1 / 2 ≤ dist (H (z.1.1, z.2)) (H (z.1.2, z.2))}
  have hbad : IsClosed bad := isClosed_le continuous_const (by fun_prop)
  have hc := hbad.isCompact.image continuous_fst
  have hn : ∀ z ∈ Prod.fst '' bad, 0 < dist z.1 z.2 := by
    rintro _ ⟨⟨⟨x, y⟩, c⟩, hz, rfl⟩
    change 0 < dist x y
    apply dist_pos.mpr
    rintro rfl
    norm_num [bad] at hz
  obtain ⟨δ, hd, hmin⟩ := compact_gap hc (continuous_fst.dist continuous_snd) hn
  refine ⟨δ, hd, fun x y h c => lt_of_not_ge fun hk => ?_⟩
  exact h.not_ge (hmin (x, y) ⟨((x, y), c), hk, rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0498
