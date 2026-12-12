/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3453.Basic

/-!
# Replacing a homeomorphism off a closed set by piecewise moves

Let `e` be a self-homeomorphism of `Z = ℕ → ℕ → Bool` and `L` a closed set. We build a
homeomorphism `e'` which agrees with `e` on `L`, is as close to `e` as we like (both `e'` and its
inverse agree with `e` and its inverse on any prescribed finite set of entries), and which near
every point outside `L` is a single move.

The complement of `L` is cut into maximal uniform neighbourhoods (a Whitney decomposition): for
`x ∉ L` take the least admissible depth `N ≥ n₀` with `U N x` disjoint from `L`. These sets
partition the complement of `L`, and they become small near `L`. The image of each piece under
`e` is clopen; we cut it into finitely many boxes, cut the piece into equally many boxes, and map
box to box by moves. The resulting map is a continuous bijection of a compact Hausdorff space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

/-- A continuous self-map of `Z` is uniformly continuous with respect to the sets `U n`. -/
theorem exists_depth_map (f : Z → Z) (hf : Continuous f) (n : ℕ) :
    ∃ N, ∀ x, ∀ y ∈ U N x, f y ∈ U n (f x) := by
  have h : ∀ p : Fin n × Fin n, ∃ N, ∀ x, ∀ y ∈ U N x, f y p.1 p.2 = f x p.1 p.2 := fun p ↦
    exists_depth (fun z ↦ f z p.1 p.2)
      ((continuous_apply (p.2 : ℕ)).comp ((continuous_apply (p.1 : ℕ)).comp hf))
  choose N hN using h
  refine ⟨Finset.univ.sup N, fun x y hy i hi j hj ↦ ?_⟩
  exact hN (⟨i, hi⟩, ⟨j, hj⟩) x y (U_mono (Finset.le_sup (Finset.mem_univ _)) x hy)

/-! ### The Whitney decomposition -/

section Whitney

variable {L : Set Z} {n₀ : ℕ}

theorem exists_whitney (hL : IsClosed L) {x : Z} (hx : x ∉ L) :
    ∃ N, n₀ ≤ N ∧ U N x ⊆ Lᶜ := by
  obtain ⟨N, hN⟩ := exists_U_subset hL.isOpen_compl hx
  exact ⟨max N n₀, le_max_right _ _, (U_mono (le_max_left _ _) x).trans hN⟩

open Classical in
/-- The depth of the Whitney piece of `x`. -/
def wN (L : Set Z) (n₀ : ℕ) (x : Z) : ℕ :=
  if h : ∃ N, n₀ ≤ N ∧ U N x ⊆ Lᶜ then Nat.find h else 0

/-- The Whitney piece of `x`. -/
def wV (L : Set Z) (n₀ : ℕ) (x : Z) : Set Z := U (wN L n₀ x) x

theorem wN_spec (hL : IsClosed L) {x : Z} (hx : x ∉ L) :
    n₀ ≤ wN L n₀ x ∧ U (wN L n₀ x) x ⊆ Lᶜ := by
  classical
  have h := exists_whitney (n₀ := n₀) hL hx
  rw [wN, dite_eq_left h]
  exact Nat.find_spec h

theorem wN_le (hL : IsClosed L) {x : Z} (hx : x ∉ L) {N : ℕ} (hN : n₀ ≤ N) (hU : U N x ⊆ Lᶜ) :
    wN L n₀ x ≤ N := by
  classical
  have h := exists_whitney (n₀ := n₀) hL hx
  rw [wN, dite_eq_left h]
  exact Nat.find_min' h ⟨hN, hU⟩

theorem mem_wV_self (L : Set Z) (n₀ : ℕ) (x : Z) : x ∈ wV L n₀ x := mem_U_self _ _

theorem wV_subset_compl (hL : IsClosed L) {x : Z} (hx : x ∉ L) : wV L n₀ x ⊆ Lᶜ :=
  (wN_spec hL hx).2

theorem wV_subset_U (hL : IsClosed L) {x : Z} (hx : x ∉ L) : wV L n₀ x ⊆ U n₀ x :=
  U_mono (wN_spec hL hx).1 x

theorem wV_eq (hL : IsClosed L) {x y : Z} (hx : x ∉ L) (hy : y ∈ wV L n₀ x) :
    wV L n₀ y = wV L n₀ x := by
  have hyL : y ∉ L := wV_subset_compl hL hx hy
  have hUeq : U (wN L n₀ x) y = U (wN L n₀ x) x := U_eq_of_mem hy
  have h₁ : wN L n₀ y ≤ wN L n₀ x :=
    wN_le hL hyL (wN_spec hL hx).1 (hUeq ▸ (wN_spec hL hx).2)
  have h₂ : wN L n₀ x ≤ wN L n₀ y := by
    refine wN_le hL hx (wN_spec hL hyL).1 ?_
    rw [U_eq_of_mem (U_mono h₁ y (mem_U_comm.1 (show y ∈ U (wN L n₀ x) x from hy)))]
    exact (wN_spec hL hyL).2
  have : wN L n₀ y = wN L n₀ x := le_antisymm h₁ h₂
  rw [wV, wV, this, hUeq]

theorem wV_near (hL : IsClosed L) {x₀ y : Z} (hx₀ : x₀ ∈ L) {M : ℕ} (hy : y ∈ U M x₀)
    (hyL : y ∉ L) : wV L n₀ y ⊆ U M x₀ := by
  have hlt : M < wN L n₀ y := by
    by_contra hle
    have := (U_mono (not_lt.1 hle) y).trans (wN_spec hL hyL).2
    exact this (mem_U_comm.1 hy) hx₀
  rw [wV, ← U_eq_of_mem hy]
  exact U_mono hlt.le y

theorem wV_eq_box (L : Set Z) (n₀ : ℕ) (x : Z) : wV L n₀ x = box (code (wN L n₀ x) x) :=
  (box_code _ _).symm

end Whitney

/-! ### Piecewise moves -/

open Classical in
/-- Apply the move of the first pair of `l` whose first box contains the point. -/
def pmap (l : List (List (List Bool) × List (List Bool))) (y : Z) : Z :=
  if h : ∃ p ∈ l, y ∈ box p.1 then move (Classical.choose h).1 (Classical.choose h).2 y else y

theorem pmap_eq {l : List (List (List Bool) × List (List Bool))}
    (hl : l.Pairwise fun p q ↦ DisjBox p.1 q.1) {p : List (List Bool) × List (List Bool)}
    (hp : p ∈ l) {y : Z} (hy : y ∈ box p.1) : pmap l y = move p.1 p.2 y := by
  have h : ∃ p ∈ l, y ∈ box p.1 := ⟨p, hp, hy⟩
  rw [pmap, dite_eq_left h]
  obtain ⟨hq, hyq⟩ := Classical.choose_spec h
  by_contra hne
  have hpq : Classical.choose h ≠ p := fun e ↦ hne (by rw [e])
  have : Std.Symm fun p q : List (List Bool) × List (List Bool) ↦ DisjBox p.1 q.1 :=
    ⟨fun _ _ h ↦ Disjoint.symm h⟩
  exact disjoint_left.1 (hl.forall hq hp hpq) hyq hy

open Classical in
/-- The pieces chosen for a set `V` and its image under `e`. -/
def pc (e : Z ≃ₜ Z) (V : Set Z) : List (List (List Bool) × List (List Bool)) :=
  if h : ∃ l, Pieces V (e '' V) l then Classical.choose h else []

section Refit

variable (e : Z ≃ₜ Z) {L : Set Z} (hL : IsClosed L) (n₀ : ℕ)

theorem pieces_pc (L : Set Z) (x : Z) :
    Pieces (wV L n₀ x) (e '' wV L n₀ x) (pc e (wV L n₀ x)) := by
  have h : ∃ l, Pieces (wV L n₀ x) (e '' wV L n₀ x) l := by
    rw [wV_eq_box]
    refine exists_pieces _ ?_ ((box_nonempty _).image _)
    rw [← wV_eq_box]
    exact ⟨e.isClosedMap _ (isClopen_U _ _).1, e.isOpenMap _ (isClopen_U _ _).2⟩
  rw [pc, dite_eq_left h]
  exact Classical.choose_spec h

open Classical in
/-- The refitted map. -/
def refit (e : Z ≃ₜ Z) (L : Set Z) (n₀ : ℕ) (x : Z) : Z :=
  if x ∈ L then e x else pmap (pc e (wV L n₀ x)) x

include hL

theorem refit_local {x : Z} (hx : x ∉ L) :
    ∃ p ∈ pc e (wV L n₀ x), x ∈ box p.1 ∧ ∀ y ∈ box p.1, y ∉ L ∧
      wV L n₀ y = wV L n₀ x ∧ refit e L n₀ y = move p.1 p.2 y := by
  have hP := pieces_pc e n₀ L x
  have hxV : x ∈ ⋃ p ∈ pc e (wV L n₀ x), box p.1 := by
    rw [hP.union₁]
    exact mem_wV_self _ _ _
  obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.1 hxV
  refine ⟨p, hp, hxp, fun y hy ↦ ?_⟩
  have hyV : y ∈ wV L n₀ x := by
    rw [← hP.union₁]
    exact mem_iUnion₂.2 ⟨p, hp, hy⟩
  have hyL : y ∉ L := wV_subset_compl hL hx hyV
  have hwV : wV L n₀ y = wV L n₀ x := wV_eq hL hx hyV
  refine ⟨hyL, hwV, ?_⟩
  rw [refit, ite_eq_right hyL, hwV]
  exact pmap_eq hP.pw₁ hp hy

theorem refit_mem {x : Z} (hx : x ∉ L) : refit e L n₀ x ∈ e '' wV L n₀ x := by
  obtain ⟨p, hp, hxp, hloc⟩ := refit_local e hL n₀ hx
  rw [(hloc x hxp).2.2, ← (pieces_pc e n₀ L x).union₂]
  exact mem_iUnion₂.2 ⟨p, hp, move_mem_box _ _ _⟩

theorem refit_injective : Function.Injective (refit e L n₀) := by
  intro x y hxy
  by_cases hx : x ∈ L <;> by_cases hy : y ∈ L
  · simp only [refit, ite_eq_left hx, ite_eq_left hy] at hxy
    exact e.injective hxy
  · exfalso
    obtain ⟨z, hz, hzy⟩ := refit_mem e hL n₀ hy
    rw [refit, ite_eq_left hx, ← hzy] at hxy
    exact wV_subset_compl hL hy hz (e.injective hxy ▸ hx)
  · exfalso
    obtain ⟨z, hz, hzx⟩ := refit_mem e hL n₀ hx
    have h' : refit e L n₀ y = e y := by rw [refit, ite_eq_left hy]
    rw [h', ← hzx] at hxy
    exact wV_subset_compl hL hx hz (e.injective hxy ▸ hy)
  · have hV : wV L n₀ x = wV L n₀ y := by
      obtain ⟨z, hz, hzx⟩ := refit_mem e hL n₀ hx
      obtain ⟨w, hw, hwy⟩ := refit_mem e hL n₀ hy
      have hzw : z = w := e.injective (hzx.trans (hxy.trans hwy.symm))
      rw [← wV_eq hL hx hz, wV_eq hL hy (hzw ▸ hw)]
    obtain ⟨p, hp, hxp, hlocx⟩ := refit_local e hL n₀ hx
    obtain ⟨q, hq, hyq, hlocy⟩ := refit_local e hL n₀ hy
    rw [← hV] at hq
    have h₁ := (hlocx x hxp).2.2
    have h₂ := (hlocy y hyq).2.2
    have hpq : p = q := by
      by_contra hne
      have : Std.Symm fun p q : List (List Bool) × List (List Bool) ↦ DisjBox p.2 q.2 :=
        ⟨fun _ _ h ↦ Disjoint.symm h⟩
      refine disjoint_left.1 ((pieces_pc e n₀ L x).pw₂.forall hp hq hne)
        (move_mem_box p.1 p.2 x) ?_
      rw [← h₁, hxy, h₂]
      exact move_mem_box _ _ _
    subst hpq
    rw [← move_move (ps := p.2) hxp, ← move_move (ps := p.2) hyq, ← h₁, ← h₂, hxy]

theorem refit_surjective : Function.Surjective (refit e L n₀) := by
  intro z
  by_cases hz : e.symm z ∈ L
  · exact ⟨e.symm z, by rw [refit, ite_eq_left hz, e.apply_symm_apply]⟩
  · have hP := pieces_pc e n₀ L (e.symm z)
    have hzW : z ∈ ⋃ p ∈ pc e (wV L n₀ (e.symm z)), box p.2 := by
      rw [hP.union₂]
      exact ⟨e.symm z, mem_wV_self _ _ _, e.apply_symm_apply z⟩
    obtain ⟨p, hp, hzp⟩ := mem_iUnion₂.1 hzW
    have hy : move p.2 p.1 z ∈ wV L n₀ (e.symm z) := by
      rw [← hP.union₁]
      exact mem_iUnion₂.2 ⟨p, hp, move_mem_box _ _ _⟩
    have hyL : move p.2 p.1 z ∉ L := wV_subset_compl hL hz hy
    refine ⟨move p.2 p.1 z, ?_⟩
    rw [refit, ite_eq_right hyL, wV_eq hL hz hy, pmap_eq hP.pw₁ hp (move_mem_box _ _ _),
      move_move hzp]

theorem continuous_refit : Continuous (refit e L n₀) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  by_cases hx : x ∈ L
  · intro O hO
    rw [refit, ite_eq_left hx] at hO
    obtain ⟨t, htO, ht, hxt⟩ := mem_nhds_iff.1 hO
    obtain ⟨M, hM⟩ := exists_U_subset ht hxt
    obtain ⟨M', hM'⟩ := exists_U_subset ((isOpen_U M (e x)).preimage e.continuous)
      (mem_U_self M (e x))
    refine Filter.mem_map.2 (mem_of_superset ((isOpen_U M' x).mem_nhds (mem_U_self _ _))
      fun y hy ↦ ?_)
    refine htO (hM ?_)
    by_cases hyL : y ∈ L
    · rw [refit, ite_eq_left hyL]
      exact hM' hy
    · obtain ⟨w, hw, hwy⟩ := refit_mem e hL n₀ hyL
      rw [← hwy]
      exact hM' (wV_near hL hx hy hyL hw)
  · obtain ⟨p, -, hxp, hloc⟩ := refit_local e hL n₀ hx
    refine (continuous_move p.1 p.2).continuousAt.congr ?_
    exact eventuallyEq_of_mem ((isOpen_box _).mem_nhds hxp) fun y hy ↦ (hloc y hy).2.2.symm

end Refit

/-- **Refitting.** A homeomorphism can be changed off a closed set `L` into one which near every
point outside `L` is a single move, while staying close to the original at depth `n`. -/
theorem exists_refit (e : Z ≃ₜ Z) {L : Set Z} (hL : IsClosed L) (n : ℕ) :
    ∃ e' : Z ≃ₜ Z, (∀ x ∈ L, e' x = e x) ∧ (∀ x, e' x ∈ U n (e x)) ∧
      (∀ y, e'.symm y ∈ U n (e.symm y)) ∧
      ∀ x ∉ L, ∃ qs ps, x ∈ box qs ∧ e' x = move qs ps x := by
  obtain ⟨N, hN⟩ := exists_depth_map e e.continuous n
  set n₀ := max N n
  let f : Z ≃ Z := Equiv.ofBijective (refit e L n₀)
    ⟨refit_injective e hL n₀, refit_surjective e hL n₀⟩
  let e' : Z ≃ₜ Z := Continuous.homeoOfEquivCompactToT2 (f := f) (continuous_refit e hL n₀)
  have he' : ∀ x, e' x = refit e L n₀ x := fun _ ↦ rfl
  have hnear : ∀ x, x ∉ L → e' x ∈ e '' U n₀ x := fun x hx ↦ by
    obtain ⟨w, hw, hwx⟩ := refit_mem e hL n₀ hx
    exact ⟨w, wV_subset_U hL hx hw, by rw [he', hwx]⟩
  refine ⟨e', fun x hx ↦ by rw [he', refit, ite_eq_left hx], fun x ↦ ?_, fun y ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases hx : x ∈ L
    · rw [he', refit, ite_eq_left hx]
      exact mem_U_self _ _
    · obtain ⟨w, hw, hwx⟩ := hnear x hx
      rw [← hwx]
      exact hN x w (U_mono (le_max_left _ _) x hw)
  · set x := e'.symm y
    have hy : e' x = y := e'.apply_symm_apply y
    by_cases hx : x ∈ L
    · rw [← hy, he', refit, ite_eq_left hx, e.symm_apply_apply]
      exact mem_U_self _ _
    · obtain ⟨w, hw, hwx⟩ := hnear x hx
      rw [← hy, ← hwx, e.symm_apply_apply]
      exact mem_U_comm.1 (U_mono (le_max_right _ _) x hw)
  · obtain ⟨p, -, hxp, hloc⟩ := refit_local e hL n₀ hx
    exact ⟨p.1, p.2, hxp, (hloc x hxp).2.2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3453
