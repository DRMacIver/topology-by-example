/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.MaskAction.Erase
import Mathlib.Tactic

/-!
# Comparison along small translations

Erase increasingly many patches at one leaf. Keep an open set of possible
translations, narrowing it so the current and the fully erased states
agree locally at each successive group element. This builds two sequences
of translates which stabilize at the same limit.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.MaskAction

open TopologicalSpace

@[expose] public section

variable {G : Type} [Group G] [TopologicalSpace G]


/-- A finite set of possibly nonzero masks. -/
def Supported (p : State G) (F : Set (Node G)) : Prop :=
  ∀ j ∉ F, ∀ t, p j t = false

variable [ZeroDimensionalSpace G] [IsTopologicalGroup G]

variable {f : Board G → ℝ} {hf : Continuous f} {q : State G} {i : Node G} {r ε : ℝ}

private structure Stage (hf : Continuous f) (q : State G) (i : Node G) (r ε : ℝ) where
  p : State G
  valid : Valid p
  leaf : Leaf p i
  fixed : ∀ j, j ≠ i → p j = q j
  close : dist (readValue hf p) r < ε
  V : Set G
  opened : IsOpen V
  inhabited : V.Nonempty

private def Advances (t : G) (s z : Stage hf q i r ε) : Prop :=
  z.V ⊆ s.V ∧ (∀ w, s.p i w = false → z.p i w = false) ∧
  ∃ U ∈ 𝓝 t, ∃ b : Node G → Bool, ∀ j, ∀ u ∈ U, ∀ v ∈ z.V,
    z.p j (u * v) = b j ∧ q j (u * v) = b j

variable [Countable G] [T1Space G]

private theorem advance (crowded : ∀ t : G, ¬IsOpen ({t} : Set G))
    (hq : Valid q) (hz : ∀ t, q i t = false)
    {F : Set (Node G)} (hF : F.Finite) (hs : Supported q F)
    (t : G) (s : Stage hf q i r ε) : ∃ z, Advances t s z := by
  obtain ⟨A, ha, ⟨a, ha'⟩, hsub, h⟩ :=
    small_patch crowded s.valid s.leaf ((isOpenMap_mul_left t) _ s.opened)
      (s.inhabited.image _) hf (sub_pos.mpr s.close)
  let B := A ∩ ⋂ j ∈ F, {x | q j x = q j a}
  have hb : B ∈ 𝓝 a := by
    refine inter_mem (ha.isOpen.mem_nhds ha') ((biInter_mem hF).mpr fun j _ => ?_)
    exact (hq.1 j (mem_univ _)).continuousAt.preimage_mem_nhds
      ((isOpen_discrete _).mem_nhds (mem_singleton _))
  obtain ⟨v, hv, hev⟩ := hsub ha'
  change t * v = a at hev
  have hmv : {p : G × G | p.1 * p.2 ∈ B} ∈ 𝓝 (t, v) :=
    (continuous_mul.continuousAt (x := (t, v))).preimage_mem_nhds (by
      change B ∈ 𝓝 (t * v)
      rwa [hev])
  obtain ⟨U, hu, V, hv', hm⟩ := mem_nhds_prod_iff.mp hmv
  have hclose : dist (readValue hf (erase s.p i A)) r < ε :=
    (dist_triangle _ (readValue hf s.p) _).trans_lt (by linarith)
  have fixed (j) (hj : j ≠ i) : erase s.p i A j = q j :=
    (erase_of_ne hj _ _).trans (s.fixed j hj)
  let z : Stage hf q i r ε :=
    ⟨erase s.p i A, erase_valid s.valid s.leaf ha, erased_leaf s.leaf A, fixed, hclose,
      s.V ∩ interior V, s.opened.inter isOpen_interior,
      ⟨v, hv, mem_interior_iff_mem_nhds.mpr hv'⟩⟩
  refine ⟨z, inter_subset_left, ?_, U, hu, fun j => q j a, ?_⟩
  · intro w hw
    simp [z, erase, hw]
  · intro j u hu w hw
    have hmem : u * w ∈ B :=
      hm (show (u, w) ∈ U ×ˢ V from ⟨hu, interior_subset hw.2⟩)
    have hq' : q j (u * w) = q j a := by
      by_cases hj : j ∈ F
      · exact mem_iInter₂.mp hmem.2 j hj
      · rw [hs j hj, hs j hj]
    refine ⟨?_, hq'⟩
    by_cases hj : j = i
    · subst j
      simp [z, erase, hmem.1, hz]
    · exact (congrFun (fixed j hj) _).trans hq'

/-- A state and its fully erased version admit translates stabilizing together. -/
theorem compare (crowded : ∀ t : G, ¬IsOpen ({t} : Set G))
    {p : State G} (hp : Valid p) (hi : Leaf p i)
    (hq : Valid q) (hz : ∀ t, q i t = false) (heq : ∀ j, j ≠ i → p j = q j)
    {F : Set (Node G)} (hF : F.Finite) (hs : Supported q F)
    (hf : Continuous f) (he : 0 < ε) {W : Set G} (hw : IsOpen W) (hn : W.Nonempty)
    (hu : ∀ v ∈ W, ∀ x : Board G, dist (f (act v x)) (f x) < ε) :
    dist (readValue hf p) (readValue hf q) < 4 * ε := by
  classical
  let r := readValue hf p
  let s₀ : Stage hf q i r ε :=
    ⟨p, hp, hi, heq, by simpa [r] using he, W, hw, hn⟩
  obtain ⟨e, sur⟩ := exists_surjective_nat G
  choose step hstep using fun n (s : Stage hf q i r ε) =>
    advance crowded hq hz hF hs (e n) s
  let s : ℕ → Stage hf q i r ε := Nat.rec s₀ step
  have ha (n) : Advances (e n) (s n) (s (n + 1)) := hstep n (s n)
  have hm : Antitone (fun n => (s n).V) := antitone_nat_of_succ_le fun n => (ha n).1
  have hkeep (w : G) : Monotone (fun n => (s n).p i w = false) :=
    monotone_nat_of_le_succ fun n => (ha n).2.1 w
  choose v hv using fun n => (s n).inhabited
  have hwv (n) : v n ∈ W := hm (Nat.zero_le n) (hv n)
  have stabilizes (t : G) :
      ∃ U ∈ 𝓝 t, ∃ b : Node G → Bool, ∀ᶠ n in atTop, ∀ u ∈ U, ∀ j,
        (s n).p j (u * v n) = b j ∧ q j (u * v n) = b j := by
    obtain ⟨m, rfl⟩ := sur t
    obtain ⟨U, hu, b, hb⟩ := (ha m).2.2
    refine ⟨U, hu, b, ?_⟩
    filter_upwards [eventually_ge_atTop (m + 1)] with n hn u hx j
    obtain ⟨h₁, h₂⟩ := hb j u hx _ (hm hn (hv n))
    refine ⟨?_, h₂⟩
    by_cases hj : j = i
    · subst j
      have he := h₂.symm.trans (hz _)
      exact (hkeep _ hn (h₁.trans he)).trans he.symm
    · rw [(s n).fixed j hj, h₂]
  choose U hU b hb using stabilizes
  let a : State G := fun j t => b t j
  have h₁ : Stabilizes (fun n => shift (v n) (s n).p) a :=
    fun j t => ⟨U t, hU t, (hb t).mono fun n h u hx => (h u hx j).1⟩
  have h₂ : Stabilizes (fun n => shift (v n) q) a :=
    fun j t => ⟨U t, hU t, (hb t).mono fun n h u hx => (h u hx j).2⟩
  have lim₁ := h₁.tendsto (fun n => shift_valid _ (s n).valid) hf
  have lim₂ := h₂.tendsto (fun _ => shift_valid _ hq) hf
  have hlim := lim₁.dist lim₂
  rw [dist_self] at hlim
  obtain ⟨n, hn⟩ := (hlim.eventually (gt_mem_nhds he)).exists
  have hclose : dist (readValue hf (shift (v n) (s n).p))
      (readValue hf (shift (v n) q)) < ε := hn
  have hshift := shift_bound hf _ _ (hu _ (hwv n)) (s n).valid
  have hshift' := shift_bound hf _ _ (hu _ (hwv n)) hq
  have hstart : dist (readValue hf p) (readValue hf (s n).p) < ε :=
    (dist_comm _ _).trans_lt (s n).close
  have hmid : dist (readValue hf (s n).p) (readValue hf (shift (v n) (s n).p)) < ε :=
    (dist_comm _ _).trans_lt hshift
  calc
    _ ≤ dist (readValue hf p) (readValue hf (s n).p) +
        dist (readValue hf (s n).p) (readValue hf q) := dist_triangle _ _ _
    _ < ε + (ε + (ε + ε)) := add_lt_add hstart
      ((dist_triangle _ _ _).trans_lt (add_lt_add hmid
        ((dist_triangle _ _ _).trans_lt (add_lt_add hclose hshift'))))
    _ = 4 * ε := by ring

end

end TopologyByExample.OpenProblems.Resolved.MaskAction
