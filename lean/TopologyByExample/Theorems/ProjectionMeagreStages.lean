/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionMeagreTree
import all TopologyByExample.Spaces.RigidDendrite

/-!
# Two exhaustions of subtrees of the rigid dendrite

Use either the finite initial trees, or the spine together with all the
branches based beyond a positive threshold. In the second case we take
non-dyadic thresholds. No branch starts exactly at the threshold, so
collapsing the omitted branches down to the spine defines a retraction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.WeakTree

open RigidDendriteConstruction

/-- The finite tree consisting of edges zero through `n`. -/
def initial (n : ℕ) : Set RigidDendrite := {x | ∀ e, n < e → coord x e = 0}

theorem initial_mono : Monotone initial := fun _ _ h _ hx e he ↦ hx e (h.trans_lt he)

private theorem trunc_mem (n : ℕ) (x : RigidDendrite) : trunc (n + 1) x ∈ initial n :=
  fun _ he ↦ coord_trunc_ge he _

private theorem trunc_eq {n : ℕ} {x : RigidDendrite} (hx : x ∈ initial n) :
    trunc (n + 1) x = x := by
  apply ext_coord
  intro e
  rcases lt_or_ge e (n + 1) with h | h
  · exact coord_trunc_lt h x
  rw [coord_trunc_ge h, hx e h]

theorem initial_root (n : ℕ) : rootPt ∈ initial n := fun _ _ ↦ rfl

private theorem initial_edge (e : ℕ) {r : ℝ} (hr : 0 ≤ r) (hr' : r ≤ edgeLen e) :
    edgePoint e r hr hr' ∈ initial e :=
  fun _ h ↦ coord_edgePoint_notMem _ _ _ _ (fun he ↦ h.not_ge (le_of_mem_ancestors he))

/-- A non-dyadic threshold converging down to zero. -/
def cutoff (n : ℕ) := nonDyadic 0 n

theorem cutoff_pos (n : ℕ) : 0 < cutoff n := by
  unfold cutoff nonDyadic
  positivity

theorem cutoff_anti : Antitone cutoff := by
  intro i j h
  unfold cutoff nonDyadic
  exact div_le_div_of_nonneg_left (by positivity) (by positivity)
    (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num) h) (by positivity))

theorem cutoff_small {r : ℝ} (h : 0 < r) : ∃ n, cutoff n < r := by
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one h (show (1 / 2 : ℝ) < 1 by norm_num)
  refine ⟨n, lt_of_le_of_lt ?_ hn⟩
  simp only [cutoff, nonDyadic, Nat.mul_zero, zero_add, Nat.cast_one, div_pow, one_pow]
  exact one_div_le_one_div_of_le (by positivity) (by linarith [show (0 : ℝ) < 2 ^ n by positivity])

private theorem on_spine {x : RigidDendrite} {n : ℕ} (h : cutoff n = coord x 0) :
    x ∈ initial 0 := by
  intro e he
  by_contra hne
  have hp := lt_of_le_of_ne (coord_nonneg x e) (Ne.symm hne)
  obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors
    (Finset.mem_erase.mpr ⟨he.ne, zero_mem_ancestors e⟩)
  have hh := coord_parent_of_pos x hc0 (coord_pos_of_ancestor x hc hp)
  have heq : branchParent (branchOf c) = 0 := by simpa [parent, hc0] using hpc
  rw [hpc, attach, branchAttach, heq, edgeLen_zero, mul_one] at hh
  exact nonDyadic_ne_dyadic 0 n _ (h.trans hh)

/-- For `full = true`, take the whole spine and all branches beyond the cutoff.
For `full = false`, take the finite initial subtree. -/
def stage (full : Bool) (n : ℕ) : Set RigidDendrite :=
  if full then initial 0 ∪ {x | cutoff n ≤ coord x 0} else initial n

theorem spine_sub (full : Bool) (n : ℕ) : initial 0 ⊆ stage full n := by
  cases full
  · exact initial_mono (Nat.zero_le n)
  exact subset_union_left

theorem stage_mono (full : Bool) : Monotone (stage full) := by
  cases full
  · exact initial_mono
  intro i j h x hx
  exact Or.imp_right ((cutoff_anti h).trans) hx

private def retract (full : Bool) (n : ℕ) (x : RigidDendrite) : RigidDendrite :=
  if full then if cutoff n ≤ coord x 0 then x else trunc 1 x else trunc (n + 1) x

private theorem continuous_retract (full : Bool) (n : ℕ) : Continuous (retract full n) := by
  cases full
  · exact continuous_trunc _
  exact continuous_id.if_le (continuous_trunc 1) continuous_const (continuous_coord 0)
    (fun x hx ↦ (trunc_eq (on_spine hx)).symm)

private theorem retract_mem (full : Bool) (n : ℕ) (x : RigidDendrite) :
    retract full n x ∈ stage full n := by
  cases full
  · exact trunc_mem _ _
  simp only [stage, retract, ↓reduceIte]
  split
  · exact Or.inr ‹_›
  exact Or.inl (trunc_mem 0 x)

private theorem retract_fixed (full : Bool) (n : ℕ) (x : stage full n) :
    retract full n x.val = x.val := by
  cases full
  · exact trunc_eq x.property
  simp only [retract, ↓reduceIte]
  split
  · rfl
  exact trunc_eq (Or.resolve_right x.property ‹_›)

private theorem stage_quotient (full : Bool) (n : ℕ) :
    IsQuotientMap (fun x ↦ (⟨retract full n x, retract_mem full n x⟩ : stage full n)) := by
  have := RigidDendrite.compactSpace
  have hc := (continuous_retract full n).subtype_mk (retract_mem full n)
  exact hc.isClosedMap.isQuotientMap hc (fun x ↦ ⟨x.val, Subtype.ext (retract_fixed _ _ x)⟩)

theorem compact_stage (full : Bool) (n : ℕ) : CompactSpace (stage full n) := by
  have := RigidDendrite.compactSpace
  exact (stage_quotient full n).surjective.compactSpace (stage_quotient full n).continuous

theorem locallyPathConnected_stage (full : Bool) (n : ℕ) :
    LocallyPathConnectedSpace (stage full n) := by
  have := MeagreTree.ambient_locallyPathConnected
  exact (stage_quotient full n).locallyPathConnectedSpace

private theorem zero_bound (n : ℕ) :
    ∃ r : ℝ, 0 < r ∧ ∀ x ∈ initial n, coord x 0 < r → x ∈ initial 0 := by
  induction n with
  | zero => exact ⟨1, one_pos, fun _ h _ ↦ h⟩
  | succ n ih =>
    obtain ⟨r, hr, h⟩ := ih
    let y := edgePoint (n + 1) (edgeLen (n + 1)) (edgeLen_pos _).le le_rfl
    have hy : 0 < coord y (n + 1) := by
      unfold y
      rw [coord_edgePoint_self]
      exact edgeLen_pos _
    refine ⟨min r (coord y 0), lt_min hr (coord_pos_of_ancestor y
      (zero_mem_ancestors _) hy), fun x hx hx0 ↦ h x ?_ (hx0.trans_le (min_le_left _ _))⟩
    intro e he
    by_cases he' : e = n + 1
    · subst e
      by_contra hn
      have heq := coord_eq_of_strictAncestor
        (Finset.mem_erase.mpr ⟨Nat.succ_ne_zero n |>.symm, zero_mem_ancestors (n + 1)⟩)
        (lt_of_le_of_ne (coord_nonneg x _) (Ne.symm hn)) hy
      exact (hx0.trans_le (min_le_right _ _)).ne heq
    exact hx e (by omega)

/-- In every stage the tree coincides with the spine in some neighbourhood of the root. -/
private theorem root_bound (full : Bool) (n : ℕ) :
    ∃ r : ℝ, 0 < r ∧ ∀ x ∈ stage full n, coord x 0 < r → x ∈ initial 0 := by
  cases full
  · exact zero_bound n
  exact ⟨cutoff n, cutoff_pos n, fun _ h hx ↦ Or.resolve_right h (not_le.mpr hx)⟩

theorem initial_sub (full : Bool) (m : ℕ) : ∃ n, initial m ⊆ stage full n := by
  cases full
  · exact ⟨m, Subset.rfl⟩
  obtain ⟨r, hr, h⟩ := zero_bound m
  obtain ⟨n, hn⟩ := cutoff_small hr
  exact ⟨n, fun x hx ↦ or_iff_not_imp_right.mpr fun h0 ↦ h x hx ((not_le.mp h0).trans hn)⟩

private theorem initial_geodesic {n : ℕ} {x : RigidDendrite} (h : x ∈ initial n) (s : ℝ) :
    geodesic s x ∈ initial n :=
  fun e he ↦ le_antisymm ((coord_geodesic_le _ _ _).trans_eq (h e he)) (coord_nonneg _ _)

private theorem stage_geodesic {full : Bool} {n : ℕ} {x : RigidDendrite} (h : x ∈ stage full n)
    (s : ℝ) : geodesic s x ∈ stage full n := by
  cases full
  · exact initial_geodesic h s
  rcases h with h | h
  · exact Or.inl (initial_geodesic h s)
  by_cases he : geodesic s x ∈ initial 0
  · exact Or.inl he
  have hp : ∃ e, 0 < e ∧ coord (geodesic s x) e ≠ 0 := by
    unfold initial at he
    simpa only [mem_ofPred_eq, not_forall, exists_prop] using he
  obtain ⟨e, he0, hn⟩ := hp
  have hpos := lt_of_le_of_ne (coord_nonneg _ _) (Ne.symm hn)
  have heq := coord_eq_of_strictAncestor (Finset.mem_erase.mpr ⟨he0.ne, zero_mem_ancestors e⟩)
    hpos (hpos.trans_le (coord_geodesic_le _ _ e))
  exact Or.inr (le_trans (show cutoff n ≤ coord x 0 from h) heq.ge)

end TopologyByExample.IndependentProjection.WeakTree
