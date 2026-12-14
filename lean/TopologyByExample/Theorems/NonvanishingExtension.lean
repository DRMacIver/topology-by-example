/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Order.Compact

/-!
# Transporting nonvanishing extensions along a connected parameter space

A map `f : X → E` into a real normed space *extends nonvanishingly away from* `S ⊆ X` if some
continuous nowhere-zero map `X → E` agrees with `f` on `S`. Uniformly close boundary data give
equivalent extension problems: rescale an extension away from zero, keeping its boundary values.
For a family of boundary data parametrized continuously by a compact connected space and
nonvanishing on a closed `S` of a compact `X`, the parameters whose data extend form a clopen set,
so extension at one parameter gives extension at every parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample

/-- A positive continuous function on a compact set has a uniform positive lower bound there,
including when the set is empty. -/
theorem exists_pos_forall_le_of_isCompact {X : Type*} [TopologicalSpace X] {s : Set X}
    (hs : IsCompact s) {f : X → ℝ} (hf : Continuous f) (h : ∀ x ∈ s, 0 < f x) :
    ∃ r : ℝ, 0 < r ∧ ∀ x ∈ s, r ≤ f x := by
  rcases s.eq_empty_or_nonempty with h0 | h0
  · exact ⟨1, one_pos, by simp [h0]⟩
  obtain ⟨x, hx, hmin⟩ := hs.exists_isMinOn h0 hf.continuousOn
  exact ⟨_, h x hx, fun _ hy => hmin hy⟩

variable {X C E : Type*} [TopologicalSpace X] [TopologicalSpace C]
    [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The map `f` agrees on `S` with a continuous map `X → E` that never vanishes. -/
def ExtendsNonvanishing (S : Set X) (f : X → E) : Prop :=
  ∃ w : X → E, Continuous w ∧ (∀ x, w x ≠ 0) ∧ EqOn w f S

/-- Nonvanishing extension passes to uniformly close boundary data: if `‖f‖ ≥ r` on `S` and
`g` is everywhere within `r` of `f`, then `g` extends nonvanishingly whenever `f` does. -/
theorem ExtendsNonvanishing.of_dist_lt {f g : X → E} {S : Set X}
    (hf : Continuous f) (hg : Continuous g) (hw : ExtendsNonvanishing S f)
    {r : ℝ} (hm : ∀ x ∈ S, r ≤ ‖f x‖)
    (hclose : ∀ x, dist (g x) (f x) < r) : ExtendsNonvanishing S g := by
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

/-- Nonvanishing extension through a family parametrized by a compact connected space: if the
boundary data `F (·, c)` never vanish on the closed set `S` and those at `b` extend
nonvanishingly, so do those at every parameter `a`. -/
theorem ExtendsNonvanishing.of_connectedSpace [CompactSpace X] [CompactSpace C] [ConnectedSpace C]
    {S : Set X} (hS : IsClosed S) (F : X × C → E) (hF : Continuous F)
    (hn : ∀ x ∈ S, ∀ c, F (x, c) ≠ 0) (a b : C)
    (hb : ExtendsNonvanishing S (fun x => F (x, b))) :
    ExtendsNonvanishing S (fun x => F (x, a)) := by
  obtain ⟨r, hr, hmin⟩ := exists_pos_forall_le_of_isCompact
    (hS.prod (isClosed_univ (X := C))).isCompact
    hF.norm (fun y hy => norm_pos_iff.mpr (hn y.1 hy.1 y.2))
  let A := {c : C | ExtendsNonvanishing S (fun x => F (x, c))}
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
    exact ⟨fun h => h.of_dist_lt (hc d) (hc c)
        (fun x hx => hmin (x, d) ⟨hx, mem_univ _⟩) (fun x => by rw [dist_comm]; exact hclose x),
      fun h => h.of_dist_lt (hc c) (hc d)
        (fun x hx => hmin (x, c) ⟨hx, mem_univ _⟩) hclose⟩
  have hopen : IsOpen A :=
    isOpen_iff_mem_nhds.mpr fun c hc => (localEq c).mono fun _ hd => hd.mpr hc
  have hclosed : IsClosed A :=
    isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun c hc =>
      (localEq c).mono fun _ hd => mt hd.mp hc)
  exact show a ∈ A by rw [IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨b, hb⟩]; exact mem_univ _

end TopologyByExample
