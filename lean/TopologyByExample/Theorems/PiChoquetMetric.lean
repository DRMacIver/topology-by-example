/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.CompletelyMetrizableUnion
import all TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.CompleteProperties
import Mathlib.Topology.ShrinkingLemma

/-!
# Strong Choquet games and complete metrizability

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Metric Set Filter

namespace TopologyByExample.StronglyChoquetSpace

variable {X : Type*} [MetricSpace X]

private def finiteNear {A : Type*} (f : X → A) :=
  ∀ x : X, ∃ U ∈ 𝓝 x, (f '' U).Finite

private theorem combine {A B : Type*} {p : X → A} (hp : finiteNear p)
    {g : A → X → B} (hg : ∀ a, finiteNear (g a)) :
    finiteNear (fun x ↦ g (p x) x) := by
  intro x
  obtain ⟨U, hu, hf⟩ := hp x
  choose V hv hV using fun a ↦ hg a x
  refine ⟨U ∩ ⋂ a ∈ p '' U, V a, inter_mem hu ((biInter_mem hf).mpr fun a _ ↦ hv a), ?_⟩
  apply (hf.biUnion fun a _ ↦ hV a).subset
  rintro _ ⟨y, hy, rfl⟩
  have h := mem_image_of_mem p hy.1
  exact mem_iUnion₂.mpr ⟨_, h, mem_image_of_mem _ (mem_iInter₂.mp hy.2 _ h)⟩

private abbrev Mark (X : Type*) := X × Set X
private abbrev Strategy (X : Type*) := (n : ℕ) → (Fin n → Mark X) → Mark X → Set X

private def answer (V : Strategy X) : (n : ℕ) → (Fin n → Mark X) → Set X
  | 0, _ => univ
  | n+1, t => V n (fun i ↦ t i.castSucc) (t (Fin.last n))

private theorem choice_on_closed (V : Strategy X)
    (hv : ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2)
    (n : ℕ) (a : Fin n → Mark X) (D : Set X) (hd : IsClosed D)
    (hs : D ⊆ interior (answer V n a)) :
    ∃ q : X → Mark X, finiteNear q ∧
      (∀ x ∈ D, (q x).2 ∈ 𝓝 (q x).1 ∧ (q x).2 ⊆ answer V n a ∧
        (q x).2 ⊆ ball (q x).1 (1 / (n + 1 : ℝ)) ∧ x ∈ (q x).2) ∧
      ∀ b, closure {x ∈ D | q x = b} ⊆ interior (V n a b) := by
  classical
  let m (x : X) : Mark X := (x, ball x (1 / (n+1 : ℝ)) ∩ interior (answer V n a))
  have hm (x : X) (hx : x ∈ D) : (m x).2 ∈ 𝓝 (m x).1 :=
    inter_mem (ball_mem_nhds _ (by positivity)) (isOpen_interior.mem_nhds (hs hx))
  let U (x : X) := if x ∈ D then interior (V n a (m x)) else Dᶜ
  have ho (x : X) : IsOpen (U x) := by
    unfold U
    split
    · exact isOpen_interior
    · exact hd.isOpen_compl
  have hu : ⋃ x, U x = univ := by
    apply eq_univ_of_forall
    intro x
    refine mem_iUnion.mpr ⟨x, ?_⟩
    unfold U
    split
    next hx => exact mem_interior_iff_mem_nhds.mpr (hv _ _ _ (hm x hx)).1
    next hx => exact hx
  have : ParacompactSpace X := paracompactSpace_of_pseudoMetrizableSpace
  obtain ⟨ι, W, hw, hc, hl, hsub⟩ := ParacompactSpace.locallyFinite_refinement X U ho hu
  obtain ⟨K, hk, hcl, hkw⟩ := exists_iUnion_eq_closed_subset hw hl.point_finite hc
  choose y hy using hsub
  choose i hi using fun z ↦ mem_iUnion.mp (hk.symm ▸ mem_univ z : z ∈ ⋃ i, K i)
  let q (x : X) := m (y (i x))
  have aux (j : ι) (h : (K j ∩ D).Nonempty) :
      y j ∈ D ∧ K j ⊆ interior (V n a (m (y j))) := by
    have ht := (hkw j).trans (hy j)
    unfold U at ht
    split at ht
    next hx => exact ⟨hx, ht⟩
    next =>
      obtain ⟨z, hz, hz'⟩ := h
      exact (ht hz hz').elim
  refine ⟨q, ?_, ?_, ?_⟩
  · intro x
    obtain ⟨T, ht, hf⟩ := hl x
    refine ⟨T, ht, (hf.image (fun j ↦ m (y j))).subset ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨i z, ⟨z, hkw _ (hi z), hz⟩, rfl⟩
  · intro x hx
    obtain ⟨h, h'⟩ := aux (i x) ⟨x, hi x, hx⟩
    exact ⟨hm _ h, inter_subset_right.trans interior_subset, inter_subset_left,
      (hv _ _ _ (hm _ h)).2 (interior_subset (h' (hi x)))⟩
  · intro b
    let J := {j : ι | (K j ∩ D).Nonempty ∧ m (y j) = b}
    have hf : LocallyFinite (fun j : J ↦ K j.val) :=
      (hl.subset hkw).comp_injective Subtype.val_injective
    refine (closure_minimal (t := ⋃ j : J, K j.val) ?_
      (hf.isClosed_iUnion fun j ↦ hcl _)).trans ?_
    · intro x hx
      exact mem_iUnion.mpr ⟨⟨i x, ⟨x, hi x, hx.1⟩, hx.2⟩, hi x⟩
    · apply iUnion_subset
      intro j
      rw [← j.property.2]
      exact (aux _ j.property.1).2

private theorem covers_of_strategy [Nonempty X] [h : StronglyChoquetSpace X] :
    CompleteCovers X := by
  classical
  obtain ⟨V, hv, hw⟩ := h.out
  let D (n : ℕ) (t : X → Fin n → Mark X) (a : Fin n → Mark X) := closure {x | t x = a}
  choose! q hq ha hc using fun n (t : X → Fin n → Mark X) a
      (hs : D n t a ⊆ interior (answer V n a)) ↦
    choice_on_closed V hv n a _ isClosed_closure hs
  let step (n : ℕ) (r : ∀ i < n, X → Mark X) (x : X) :=
    let t (y : X) (i : Fin n) := r i i.isLt y
    q n t (t x) x
  let p := Nat.lt_wfRel.wf.fix step
  let t (n : ℕ) (x : X) (i : Fin n) := p i x
  have he (n : ℕ) (x : X) : p n x = q n (t n) (t n x) x := by
    unfold p
    rw [WellFounded.fix_eq]
  have hs (n : ℕ) (a : Fin n → Mark X) : D n (t n) a ⊆ interior (answer V n a) := by
    induction n with
    | zero => simp [answer]
    | succ n ih =>
      let b (i : Fin n) := a i.castSucc
      apply (closure_mono _).trans
        (hc n (t n) b (ih b) (a (Fin.last n)))
      intro x hx
      have hb : t n x = b := funext fun i ↦ congrFun (show t (n+1) x = a from hx) i.castSucc
      refine ⟨subset_closure hb, ?_⟩
      rw [← hb, ← he]
      exact congrFun (show t (n+1) x = a from hx) (Fin.last n)
  have hf (n : ℕ) : finiteNear (p n) := by
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      have ht : finiteNear (t n) := by
        intro x
        choose W hw hfin using fun i : Fin n ↦ ih i i.isLt x
        refine ⟨⋂ i, W i, iInter_mem.mpr hw, (Set.Finite.pi hfin).subset ?_⟩
        rintro _ ⟨y, hy, rfl⟩ i _
        exact mem_image_of_mem _ (mem_iInter.mp hy i)
      rw [show p n = _ from funext (he n)]
      exact combine ht (fun a ↦ hq _ _ a (hs _ a))
  have legal (n : ℕ) (x : X) : (p n x).2 ∈ 𝓝 (p n x).1 ∧
      (p n x).2 ⊆ answer V n (t n x) ∧
      (p n x).2 ⊆ ball (p n x).1 (1 / (n + 1 : ℝ)) ∧ x ∈ (p n x).2 := by
    rw [he]
    exact ha _ _ _ (hs n (t n x)) x (subset_closure rfl)
  choose U hu hU using hf
  refine ⟨U, hu, fun F hF ↦ ?_⟩
  have marked (n : ℕ) : ∃ a, ∀ᶠ x in (F : Filter X), p n x = a := by
    obtain ⟨x, hx⟩ := hF n
    have hem : ∀ᶠ y in (F : Filter X), ∃ a ∈ p n '' U n x, p n y = a :=
      (show ∀ᶠ y in (F : Filter X), y ∈ U n x from hx).mono fun y hy ↦
        ⟨_, mem_image_of_mem _ hy, rfl⟩
    obtain ⟨a, -, hh⟩ := (hU n x).frequently_exists.mp hem.frequently
    exact ⟨a, Ultrafilter.frequently_iff_eventually.mp hh⟩
  choose a ha using marked
  have hp (n : ℕ) : (a n).2 ∈ 𝓝 (a n).1 ∧
      (a n).2 ⊆ answer V n (past a n) ∧
      (a n).2 ⊆ ball (a n).1 (1 / (n + 1 : ℝ)) ∧ (a n).2 ∈ F := by
    have hist : ∀ᶠ x in (F : Filter X), t n x = past a n := by
      have H : ∀ᶠ x in (F : Filter X), ∀ i : Fin n, p i x = a i :=
        eventually_all.mpr fun i ↦ ha i
      exact H.mono fun _ hx ↦ funext hx
    obtain ⟨x, hx, htx⟩ := ((ha n).and hist).exists
    have hl := legal n x
    rw [hx, htx] at hl
    refine ⟨hl.1, hl.2.1, hl.2.2.1, ?_⟩
    exact (ha n).mono fun y hy ↦ hy ▸ (legal n y).2.2.2
  obtain ⟨x, hx⟩ := hw a (fun n ↦ (hp n).1) (fun n ↦ (hp (n+1)).2.1)
  refine ⟨x, Metric.nhds_basis_ball.ge_iff.mpr fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨-, -, hs, hm⟩ := hp n
  refine mem_of_superset hm fun y hy ↦ mem_ball.mpr ?_
  exact lt_of_le_of_lt (dist_triangle_right y x (a n).1)
    ((add_lt_add ((mem_ball.mp (hs hy)).trans hn)
      ((mem_ball.mp (hs (hx n))).trans hn)).trans_eq (add_halves ε))

/-- A winning strategy for the strong Choquet game on a metrizable space
yields a compatible complete metric. -/
theorem completeMetric {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y]
    [StronglyChoquetSpace Y] : IsCompletelyMetrizableSpace Y := by
  let := metrizableSpaceMetric Y
  rcases isEmpty_or_nonempty Y with he | hne
  · infer_instance
  have : CechCompleteSpace Y := ⟨inferInstance, covers_of_strategy⟩
  have he := UniformSpace.Completion.isDenseEmbedding_coe (α := Y)
  have := (CechCompleteSpace.isGδ_range he).isCompletelyMetrizableSpace
  exact (Homeomorph.isCompletelyMetrizableSpace_iff he.isEmbedding.toHomeomorph).mpr this

end TopologyByExample.StronglyChoquetSpace
