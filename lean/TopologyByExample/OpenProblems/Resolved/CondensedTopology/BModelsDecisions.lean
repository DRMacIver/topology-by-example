/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsReading

/-!
# Dense decision cylinders from a universal Baire test

A reading can be guided below any given condition in a single step.
Consequently each dense open requirement for the reading can be met
below any stronger condition. The same argument gives a dense family of
cylinders on which the open approximation is constant.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {L G f x y m n p A O D : ZFSet.{u}}

theorem Same.refl (n x : ZFSet.{u}) : Same n x x := fun _ _ ↦ rfl

theorem Same.symm (h : Same n x y) : Same n y x := fun i hi ↦ (h i hi).symm

theorem Same.trans {z : ZFSet.{u}} (h : Same n x y) (h' : Same n y z) : Same n x z :=
  fun i hi ↦ (h i hi).trans (h' i hi)

theorem Same.mono (h : Same n x y) (hm : m ⊆ n) : Same m x y :=
  fun i hi ↦ h i (hm hi)

/-- The entire cylinder is contained in the indicated set. -/
def Inside (X E x n : ZFSet.{u}) : Prop :=
  ∀ y ∈ X, Same n x y → y ∈ E

/-- The cylinder decides the given open set. -/
def Decides (X O x n : ZFSet.{u}) (side : Prop) : Prop :=
  ∀ y ∈ X, Same n x y → (y ∈ O ↔ side)

/-- Reading together with an approximation to the inverse image. -/
structure Advice (Q : ForcingPoset V) (L A G f O D : ZFSet.{u}) : Prop extends Reading Q L G f where
  opens : O ∈ powersetIn V (inputs Q)
  tests : D ∈ funsIn V ZFSet.omega (powersetIn V (inputs Q))
  approx : Approximates (inputs Q) f A O D

theorem UniversalIn.advice (h : UniversalIn V A) (ht : DigitTable Q L) :
    ∃ G f O D, Advice Q L A G f O D := by
  obtain ⟨G, f, hr⟩ := ht.reading
  obtain ⟨O, ho, D, hd, ha⟩ := h Q.P Q.P_mem f hr.output (hr.continuous ht)
  exact ⟨G, f, O, D, hr, ho, hd, ha⟩

theorem Reading.descend (h : Reading Q L G f) (hx : x ∈ inputs Q)
    (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) (hle : n ⊆ m) :
    Q.Le (position G x m) (position G x n) := by
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hm
  induction j, zfNat_subset_iff.mp hle using Nat.le_induction with
  | base => exact .refl (h.pos hx (zfNat_mem_omega _))
  | succ k hik ih =>
    exact (h.desc _ hx _ (zfNat_mem_omega k)).trans
      (ih (zfNat_mem_omega _) (zfNat_subset_iff.mpr hik))

private theorem prompt (hx : x ∈ inputs Q) (hn : n ∈ ZFSet.omega) (hp : p ∈ Q.P) :
    ∃ y ∈ inputs Q, Same n x y ∧ apply y n = p := by
  obtain ⟨hxm, hxf⟩ := mem_inputs.mp hx
  have hpm := trans Q.P_mem hp
  have hnm : n ∈ V := trans omega_mem hn
  let R i t := (i ∈ n → t = apply x i) ∧ (i ∉ n → t = p)
  have hd : Definable2 V R := by unfold R; zfdef
  obtain ⟨y, hy, hyf, hr⟩ := exists_selector_of_definable omega_mem Q.P_mem hd
    (fun i hi ↦ by
      by_cases h : i ∈ n
      · exact ⟨_, apply_mem_codomain hxf hi, fun _ ↦ rfl, fun h' ↦ (h' h).elim⟩
      exact ⟨p, hp, fun h' ↦ (h h').elim, fun _ ↦ rfl⟩)
  exact ⟨y, mem_inputs.mpr ⟨hy, hyf⟩,
    fun i hi ↦ ((hr i (isOrdinal_omega.isTransitive _ hn hi)).1 hi).symm,
    (hr n hn).2 (ZFSet.mem_irrefl _)⟩

/-- Any stronger condition can be reached by extending the suggestion sequence. -/
theorem Reading.reach (h : Reading Q L G f) (hx : x ∈ inputs Q)
    (hn : n ∈ ZFSet.omega) (hp : Q.Le p (position G x n)) :
    ∃ y ∈ inputs Q, Same n x y ∧ Q.Le (position G y (insert n n)) p := by
  obtain ⟨y, hy, hs, he⟩ := prompt hx hn hp.mem_left
  have hle : Q.Le (apply y n) (position G y n) := by rw [he, ← h.same _ hx _ hy _ hn hs]; exact hp
  exact ⟨y, hy, hs, he ▸ h.follow _ hy _ hn hle⟩

private theorem common_length (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, n ⊆ k ∧ m ⊆ k := by
  rcases (isOrdinal_omega.mem hn).subset_total (isOrdinal_omega.mem hm) with hl | hl
  · exact ⟨m, hm, hl, fun _ h ↦ h⟩
  exact ⟨n, hn, fun _ h ↦ h, hl⟩

/-- Refinements entering a dense open set are dense below the current condition. -/
theorem Reading.refine_open (h : Reading Q L G f) (hx : x ∈ inputs Q)
    (hn : n ∈ ZFSet.omega) (hp : Q.Le p (position G x n))
    (ho : BranchOpen (inputs Q) O) (hd : BranchDense (inputs Q) O) :
    ∃ y ∈ inputs Q, ∃ m ∈ ZFSet.omega, n ∈ m ∧ Same n x y ∧
      Q.Le (position G y m) p ∧ Inside (inputs Q) O y m := by
  obtain ⟨z, hz, hxz, hpz⟩ := h.reach hx hn hp
  have hn' := ZFSet.omega_succ hn
  obtain ⟨y, hy, hzy, hyo⟩ := hd z hz _ hn'
  obtain ⟨l, hl, hy'⟩ := ho y hy hyo
  obtain ⟨m, hm, hnm, hlm⟩ := common_length hn' hl
  refine ⟨y, hy, m, hm, hnm (ZFSet.mem_insert _ _),
    hxz.trans (hzy.mono fun _ hi ↦ ZFSet.mem_insert_of_mem _ hi), ?_,
    fun _ hw hys ↦ hy' _ hw (hys.mono hlm)⟩
  rw [h.same _ hz _ hy _ hn' hzy] at hpz
  exact (h.descend hy hn' hm hnm).trans hpz

/-- Dense decisions of membership in the approximation. -/
theorem Advice.decisions_dense (h : Advice Q L A G f O D) (hp : p ∈ Q.P) :
    ∃ x ∈ inputs Q, ∃ n ∈ ZFSet.omega, Q.Le (position G x n) p ∧
      ∃ side, Decides (inputs Q) O x n side := by
  have ho := Q.one_mem
  obtain ⟨w, hw, hwf, -⟩ := exists_selector_of_definable omega_mem Q.P_mem
    (P := fun _ t ↦ t = Q.one) (by zfdef) (fun _ _ ↦ ⟨_, Q.one_mem_P, rfl⟩)
  have hw' : w ∈ inputs Q := mem_inputs.mpr ⟨hw, hwf⟩
  have hp' : Q.Le p (position G w ∅) := by rw [h.start _ hw']; exact Q.le_one p hp
  obtain ⟨x, hx, -, hxp⟩ := h.reach hw' ZFSet.omega_zero hp'
  have h1 := zfNat_mem_omega.{u} 1
  by_cases hs : ∃ y ∈ inputs Q, Same (zfNat 1) x y ∧ y ∈ O
  · obtain ⟨y, hy, hxy, hyo⟩ := hs
    obtain ⟨m, hm, hmo⟩ := h.approx.1 y hy hyo
    obtain ⟨n, hn, h1n, hmn⟩ := common_length h1 hm
    have hle := h.descend hy h1 hn h1n
    rw [← h.same _ hx _ hy _ h1 hxy] at hle
    exact ⟨y, hy, n, hn, hle.trans hxp, True,
      fun z hz hyz ↦ iff_true_intro (hmo z hz (hyz.mono hmn))⟩
  exact ⟨x, hx, _, h1, hxp, False, fun z hz hxz ↦
    iff_false_intro fun hzo ↦ hs ⟨z, hz, hxz, hzo⟩⟩

end TopologyByExample.Forcing.UniversalBaire
