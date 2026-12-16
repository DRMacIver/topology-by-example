/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Presentation.Results
public import TopologyByExample.Spaces.PointStar
import all TopologyByExample.Spaces.PointStar
public import TopologyByExample.Spaces.CocountableCopies
import all TopologyByExample.Theorems.PairLoops

/-!
# Torsion in an acyclic presentation complex

We use Lucas Wiman's five-sheeted covering of his compact acyclic
presentation complex. The attaching relations themselves yield torsion
in the fundamental group. We also use the star of pointed copies to
produce an acyclic space with infinitely generated fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample
namespace FivePresentation

open Presentation Presentation.Five Presentation.MapCone

/-- The relations imply a tenth power relation in any group. -/
theorem tenth {G : Type*} [Group G] (x t : G) (h : t ^ 5 = x ^ 2)
    (hc : (t⁻¹ * x) ^ 3 = x ^ 2) : t ^ 10 = 1 := by
  have hx : Commute (t ^ 5) x := h.symm ▸ (Commute.refl x).pow_left 2
  have ht : Commute (t ^ 5) t := (Commute.refl t).pow_left 5
  have h1 : t * x * t = x * t⁻¹ * x := by
    calc
      _ = t * x ^ 2 * x⁻¹ * t := by group
      _ = t * (t⁻¹ * x) ^ 3 * x⁻¹ * t := by rw [hc]
      _ = _ := by rw [pow_succ _ 2, pow_two]; group
  have h2 : t * x * t ^ 2 * x * t = x * t ^ 3 * x := by
    calc
      _ = (t * x * t) ^ 2 := by simp only [pow_two, mul_assoc]
      _ = x * t⁻¹ * x ^ 2 * t⁻¹ * x := by rw [h1]; simp only [pow_two, mul_assoc]
      _ = _ := by rw [← h]; group
  let w := x * t ^ 2 * x * (t⁻¹) ^ 2 * x
  have hw : t * w * t = w := by
    calc
      _ = (t * x * t ^ 2 * x * t) * (t⁻¹) ^ 3 * x * t := by unfold w; group
      _ = x * (t⁻¹) ^ 2 * (t ^ 5 * x) * (t⁻¹) ^ 3 * x * t := by rw [h2]; group
      _ = x * (t⁻¹) ^ 3 * (t * x * t ^ 2 * x * t) := by rw [hx.eq]; group
      _ = x * (t⁻¹) ^ 3 * (x * t ^ 5) * (t⁻¹) ^ 2 * x := by rw [h2]; group
      _ = w := by rw [← hx.eq]; unfold w; group
  have he (n : ℕ) : t ^ n * w * t ^ n = w := by
    induction n with
    | zero => simp
    | succ n ih =>
      calc
        _ = (t * t ^ n) * w * (t ^ n * t) := by rw [← pow_succ', ← pow_succ]
        _ = t * (t ^ n * w * t ^ n) * t := by simp only [mul_assoc]
        _ = w := by rw [ih, hw]
  have hw' : Commute (t ^ 5) w :=
    (((hx.mul_right (ht.pow_right 2)).mul_right hx).mul_right
      (ht.inv_right.pow_right 2)).mul_right hx
  apply mul_left_cancel (a := w)
  rw [mul_one, show t ^ 10 = t ^ 5 * t ^ 5 from pow_add t 5 5, ← mul_assoc, ← hw'.eq]
  exact he 5

private abbrev loop (p : Path o o) : FundamentalGroup Space (incl attaching o) :=
  FundamentalGroup.fromPath (.mk (p.map (continuous_incl attaching)))

private theorem loop_trans (p q : Path o o) : loop (p.trans q) = loop q * loop p := by
  unfold loop
  rw [Path.map_trans, Path.Homotopic.Quotient.mk_trans]
  rfl

private theorem loop_symm (p : Path o o) : loop p.symm = (loop p)⁻¹ := by
  unfold loop
  rw [← Path.map_symm, Path.Homotopic.Quotient.mk_symm]
  rfl

private theorem word_null (j : Bool) : loop (word j) = 1 := by
  let H : C(I × I, Space) :=
    ⟨fun z ↦ cyl attaching (petalLoop j z.1, z.2), by fun_prop⟩
  have hp : ((word j).map (continuous_incl attaching)).Homotopic (Path.refl _) := by
    apply Detection.null_of_square H
    · intro s
      simp [H]
    · intro t
      change cyl attaching (petalLoop j 0, t) = cyl attaching (petalLoop j 1, t)
      rw [(petalLoop j).source, (petalLoop j).target]
    · intro s
      change incl attaching (word j s) = cyl attaching (petalLoop j s, 0)
      rw [cyl_zero]
      simp [attaching]
  exact congrArg CategoryTheory.End.of (Quotient.sound hp)

/-- The two generator classes satisfy the attaching relations. -/
theorem relations : gen false ^ 2 = gen true ^ 3 ∧
    gen false ^ 2 = (gen false * (gen true)⁻¹) ^ 5 := by
  have h := word_null false
  have h' := word_null true
  simp only [word, loop_trans, loop_symm] at h h'
  simp only [pow_succ', pow_zero, mul_one]
  exact ⟨(inv_mul_eq_one.mp h).symm, (inv_mul_eq_one.mp h').symm⟩

/-- The two generator classes are different, as detected on the five-sheeted cover. -/
theorem generators_ne : gen false ≠ gen true := by
  obtain ⟨E⟩ := marking.exists_extension
  intro h
  have he := E.monodromy_gen false 0
  rw [h, E.monodromy_gen] at he
  have hz := congrArg (fun z ↦ z.val.val.2.1.1) he
  change ((0 : Fin 5).val : ℝ) = ((1 : Fin 5).val : ℝ) at hz
  norm_num at hz

/-- This acyclic complex has a nontrivial finite-order loop. -/
theorem not_torsionFree : ¬TorsionFreeFundamentalGroupSpace Space := by
  intro h
  let x := gen false
  let t := x * (gen true)⁻¹
  have he : t⁻¹ * x = gen true := by unfold t; group
  have ht := tenth x t relations.2.symm (by rw [he]; exact relations.1.symm)
  exact generators_ne (mul_inv_eq_one.mp (h.out _ t 10 (by decide) ht))



/-- The cocountable copies of the complex contain a central vertex. -/
theorem copies_nonempty : Nonempty (CocountableCopies Space) :=
  ⟨CocountableCopies.centre (incl attaching o)⟩

/-- The presentation complex contains the common vertex. -/
theorem nonempty : Nonempty Space := ⟨incl attaching o⟩

/-- The common vertex and the cone apex are distinct. -/
theorem nontrivial : Nontrivial Space :=
  ⟨incl attaching o, apex attaching, incl_ne_apex attaching o⟩

end FivePresentation

namespace PointStar

variable {X : Type*} [TopologicalSpace X]

private theorem project_loop (i : ℕ × X) (p : Path i.2 i.2) :
    ∃ q : Path hub (hub : PointStar X),
      (q.map (retract i).continuous).Homotopic p := by
  classical
  let s : Path hub (inc i i.2) := {
    toFun := ({1} : Set I).piecewise (fun _ ↦ branch i i.2) (fun _ ↦ hub)
    continuous_toFun := isClosed_singleton.continuous_piecewise_of_specializes
      continuous_const continuous_const fun _ ↦ jump i
    source' := by simp
    target' := by simp [inc] }
  let q := (s.trans (p.map (inc i).continuous)).trans s.symm
  refine ⟨q, ?_⟩
  let f := retract i
  let g : Path (f hub) (f (inc i i.2)) := s.map f.continuous
  have h : f (branch i i.2) = i.2 := leftInverse i i.2
  let a : Path (f hub) (f hub) := (g.trans ((p.map (inc i).continuous).map f.continuous)).trans
    g.symm
  have he : a = ((Path.refl i.2).trans p).trans (Path.refl i.2) := by
    apply Path.ext
    funext t
    change (g.trans ((p.map (inc i).continuous).map f.continuous)).trans g.symm t =
      ((Path.refl i.2).trans p).trans (Path.refl i.2) t
    have hg (u : I) : g u = i.2 := by
      change project i (if u ∈ ({1} : Set I) then branch i i.2 else hub) = i.2
      split
      · exact h
      rfl
    simp only [Path.trans_apply, Path.symm_apply, Path.refl_apply, hg]
    split
    · split
      · rfl
      exact leftInverse i _
    exact hg _
  unfold q
  rw [Path.map_trans, Path.map_trans, ← Path.map_symm]
  change a.Homotopic p
  rw [he]
  exact (Path.Homotopic.trans_refl _).trans (.refl_trans _)

/-- If the fundamental group at the hub is finitely generated,
every branch has trivial fundamental group at every point. -/
theorem subsingleton_of_fg_hub (h : Group.FG (FundamentalGroup (PointStar X) hub)) (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  classical
  let G := FundamentalGroup (PointStar X) hub
  have : Nonempty X := ⟨x⟩
  obtain ⟨S, hs, hf⟩ := Group.fg_iff.mp h
  have rep (g : G) : ∃ p : Path hub (hub : PointStar X), FundamentalGroup.fromPath ⟦p⟧ = g := by
    obtain ⟨q⟩ := g
    exact Quotient.inductionOn q fun p ↦ ⟨p, rfl⟩
  choose p hp using rep
  obtain ⟨F, hF⟩ := compact_region (⋃ g ∈ S, range (p g))
    (hf.isCompact_biUnion fun g _ ↦ isCompact_range (p g).continuous)
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (F.image Prod.fst)
  let i : ℕ × X := (n, x)
  let f := retract i
  let φ := FundamentalGroup.map f hub
  have hk : (⊤ : Subgroup G) ≤ φ.ker := by
    rw [← hs]
    apply (Subgroup.closure_le _).mpr
    intro g hg
    have he : (p g).map f.continuous = Path.refl (f hub) := by
      apply Path.ext
      funext t
      change project i (p g t) = i.2
      have hv := hF (mem_iUnion₂.mpr ⟨g, hg, mem_range_self t⟩)
      cases hw : p g t with
      | hub => rfl
      | branch j y =>
        rw [hw] at hv
        have hj : j ≠ i := by
          rintro rfl
          exact hn (Finset.mem_image_of_mem _ ((mem_region F _ y).mp hv))
        simp [project, hj]
    change φ g = 1
    rw [← hp g]
    change FundamentalGroup.fromPath ⟦(p g).map f.continuous⟧ = _
    rw [he]
    rfl
  apply LocalHomotopy.subsingleton_of_loops
  intro r
  obtain ⟨q, hq⟩ := project_loop i r
  have hv : φ (FundamentalGroup.fromPath ⟦q⟧) = 1 := hk (Subgroup.mem_top _)
  have hn : (q.map f.continuous).Homotopic (Path.refl (f hub)) :=
    Quotient.exact (congrArg CategoryTheory.End.asHom hv)
  exact hq.symm.trans hn

/-- Finite generation on the star forces abelian fundamental groups on the input. -/
theorem abelian_of_fg (h : FinitelyGeneratedFundamentalGroupSpace (PointStar X)) :
    AbelianFundamentalGroupSpace X :=
  ⟨fun x _ _ ↦ (subsingleton_of_fg_hub (h.out hub) x).elim _ _⟩

/-- Finite generation on the star rules out torsion in the input fundamental groups. -/
theorem torsionFree_of_fg (h : FinitelyGeneratedFundamentalGroupSpace (PointStar X)) :
    TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (subsingleton_of_fg_hub (h.out hub) x).elim _ _⟩

/-- Finite generation on the star forces finite fundamental groups on the input. -/
theorem finite_of_fg (h : FinitelyGeneratedFundamentalGroupSpace (PointStar X)) :
    FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := subsingleton_of_fg_hub (h.out hub) x
  infer_instance

/-- The star detects trivial groups on all branches by finite generation. -/
theorem trivial_groups_of_fg (h : FinitelyGeneratedFundamentalGroupSpace (PointStar X)) :
    FiniteFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace X ∧
      AbelianFundamentalGroupSpace X :=
  ⟨finite_of_fg h, torsionFree_of_fg h, abelian_of_fg h⟩

end PointStar

end TopologyByExample
