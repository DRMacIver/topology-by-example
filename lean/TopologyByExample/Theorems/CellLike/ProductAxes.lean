/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.WeightExtraction
public import TopologyByExample.Theorems.CellLike.AcyclicProduct
public import TopologyByExample.Theorems.CellLike.ProductDescent
public import TopologyByExample.Theorems.CellLike.SkeletonLayer

/-!
# A class vanishing on both axes of a product

For a base with a single vertex and a fibre whose first
possible positive cohomology degree is n, a degree n class
is determined by its restrictions to both axes. No finite
type assumption enters the argument.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X B E : SSet.{0}} {p : Simplex 0 ⟶ B} {n : ℕ}

theorem Charts.detect {f : E ⟶ B} (C : Charts f X) (e : B ⟶ E) (he : e ≫ f = 𝟙 _)
    (hx : ScalarZero X) (h : Gap X (n + 1)) {a : Co E}
    (ha : Pure (n + 1) a) (hd : d a = 0) (hw : W f 1 a) :
    act f (act e (cl a)) = cl a := by
  obtain ⟨b, hb, hb', hw', hc⟩ := C.promote h ha hd hw (Nat.succ_pos n) le_rfl
  obtain ⟨z, _, t, ht⟩ := C.scalar_layer hx hb hb' hw'
  have hz : d (pull f z) = 0 := by
    rwa [ht, map_add, d_d, add_zero] at hb'
  rw [← hc, ht, map_add, cl_d, add_zero, act_cl e hz, ← pull_comp, he, pull_id]
  have hz' := congrArg (pull e) hz
  rw [← d_pull, ← pull_comp, he, pull_id, map_zero] at hz'
  exact act_cl _ hz'

theorem first_weight (hp : ∀ q, q = p) {a : Co (B ⊗ X)}
    (ha : pull (fibreAt p X) a = 0) : W (fst _ _) 1 a := by
  apply W.mk
  rintro n ⟨b, x⟩ h
  rcases simplex_hits_layer (p := 0) b h with h' | ⟨i, y, rfl⟩
  · rw [B.skeleton_zero] at h'
    exact (show False from h').elim
  rw [hp (SSet.yonedaEquiv.symm i.val)]
  have he : y = (toPoint X).app _ x := by
    apply SSet.stdSimplex.ext
    intro l
    exact @Subsingleton.elim (Fin 1) inferInstance _ _
  rw [he]
  exact congrFun ha (.mk x)

theorem product_axes (hp : ∀ q, q = p) (hx : ScalarZero X) (h : Gap X (n + 1))
    (q : Simplex 0 ⟶ X) {x : H (B ⊗ X)} (hn : Pure (n + 1) x.val)
    (hr : act (fibreAt p X) x = 0) (hl : act (sectionAt q B) x = 0) : x = 0 := by
  let a := pull (fibreAt p X) x.val
  have hd : d a = 0 := by unfold a; rw [d_pull, x.d_val, map_zero]
  let b := x.val + pull (snd B X) a
  have hb : d b = 0 := by unfold b; rw [map_add, x.d_val, d_pull, hd, map_zero, add_zero]
  have he : pull (fibreAt p X) b = 0 := by
    unfold b
    rw [map_add, ← pull_comp, fibreAt_snd, pull_id]
    exact twice_zero a
  have hc : cl b = x := by
    unfold b
    rw [map_add, H.cl_val_eq, ← act_cl _ hd, show cl a = 0 from hr, map_zero, add_zero]
  have hv := (joint_product B X).charts.detect (sectionAt q B) rfl hx h
    (hn.add ((hn.pull _).pull _)) hb (first_weight hp he)
  rw [hc, hl, map_zero] at hv
  exact hv.symm

end TopologyByExample.CellLike
