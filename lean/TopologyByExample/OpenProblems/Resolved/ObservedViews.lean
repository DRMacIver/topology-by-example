/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ObservedScheme
import TopologyByExample.OpenProblems.Resolved.LineProbe

/-!
# Reading the same tests on vectors and on lines

The affine view reads a vector directly. The projective view uses the
support of any representative. Every test has a specified nonzero
coefficient, so equal projective test outputs recover equal vectors.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

/-- The identity interpretation of a vector test. -/
def affineView (K : Type) [Field K] : View K (actionOn high K) (V I K) (0 : V I K) where
  π := MonoidHom.id _
  inj := Function.injective_id
  j := id
  r := height
  act _ _ _ := rfl
  rank _ _ := rfl
  read _ _ h := h
  supp _ _ h := congrArg Finsupp.support h
  low _ h := h.1.1
  recover _ _ h := h.1

theorem affine_limit (K : Type) [Field K] : (affineView K).r 0 ≤ 1 := by
  change height (0 : V I K) ≤ 1
  simp [height]

variable {K : Type} [Field K]

theorem proj_support {x : V I K} (hx : x ≠ 0) :
    (Line.proj x).rep.support = x.support := by
  rw [Line.proj_ne hx]
  obtain ⟨u, hu⟩ := Projectivization.exists_smul_eq_mk_rep K x hx
  rw [← hu]
  change ((u : K) • x).support = x.support
  rw [Finsupp.support_smul_eq u.ne_zero]

theorem proj_height {x : V I K} (hx : x ≠ 0) :
    height (Line.proj x).rep = height x := by
  rw [height, proj_support hx, height]

theorem base_proj (K : Type) [Field K] :
    Line.base I K = Line.proj (basis K (0 : I)) :=
  (Line.proj_ne (Line.basis_ne K (0 : I))).symm

theorem base_image (g : Line.groupOn high K) :
    g.val • basis K (0 : I) = delta g.val (basis K (0 : I)) + basis K (0 : I) := by
  rw [Line.linear, delta_apply, sub_add_cancel]

/-- Interpret a vector test by the line through its value. -/
def linearView (K : Type) [Field K] :
    View K (Line.groupOn high K) (Line.POn I K) (Line.base I K) where
  π := (Line.groupOn high K).subtype
  inj := Subtype.val_injective
  j := Line.proj
  r := fun x ↦ height x.rep
  act g _ hx := Line.smul_proj g hx
  rank _ hx := proj_height hx
  read hx he h := Line.same_top hx he h
  supp hx hy h := by rw [← proj_support hx, ← proj_support hy, h]
  low {n B} g hg := by
    rw [base_proj, Line.smul_proj _ (Line.basis_ne _ _),
      proj_height (Line.nonzero g (Line.basis_ne K (0 : I))), base_image]
    have hd : height (delta g.val (basis K (0 : I))) ≤ n + 1 := (hg.2 0 (Nat.zero_le _)).1
    refine Finset.sup_le fun j hj ↦ Nat.succ_le_succ (le_of_not_gt fun hn ↦ ?_)
    have h : j ≠ 0 := fun e ↦ (Nat.not_lt_zero n) (by subst j; exact hn)
    apply Finsupp.mem_support_iff.mp hj
    rw [Finsupp.add_apply, vanish (hd.trans hn), basis, Finsupp.single_eq_of_ne h, zero_add]
  recover g h he := by
    have d : delta g.val (basis K (0 : I)) = delta h.val (basis K (0 : I)) :=
      he.2 0 (Nat.zero_le _)
    rw [base_proj, Line.smul_proj _ (Line.basis_ne _ _),
      Line.smul_proj _ (Line.basis_ne _ _), base_image, base_image, d]

theorem linear_limit (K : Type) [Field K] : (linearView K).r (Line.base I K) ≤ 1 := by
  change height (Line.base I K).rep ≤ 1
  rw [base_proj, proj_height (Line.basis_ne K (0 : I))]
  refine Finset.sup_le fun j hj ↦ ?_
  have h : j = 0 := by
    by_contra hn
    exact Finsupp.mem_support_iff.mp hj (Finsupp.single_eq_of_ne hn)
  rw [h]
  exact le_rfl

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
