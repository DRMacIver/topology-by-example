/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlockTree
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Homeomorphisms and self-embeddings of a tree of blocks

For the tree of blocks `Y` with retraction `root = (lev, ang) : Y → S × P` we construct

* the homeomorphism `turn θ` which acts by `θ (lev y)` on the second coordinate `ang y`, for a
  locally constant map `θ : S → G`;
* for each block `blk a '' Y` and each `ε > 0` a homeomorphism `ν` of `Y` onto the block which
  changes `ang` by less than `ε`;
* a homeomorphism of `Y` onto the complement of a block which preserves `root`;
* the self-embedding `shift j` of `Y` given by a self-embedding `j` of the Cantor set, which
  preserves `ang`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.BlockTree

namespace Dat

variable {P G : Type} [MetricSpace P] [Group G] {D : Dat P G}

/-- The first coordinate of the root. -/
@[expose] noncomputable def lev (y : D.Tree) : Seq := (root y).1

/-- The second coordinate of the root. -/
@[expose] noncomputable def ang (y : D.Tree) : P := (root y).2

theorem root_eq (y : D.Tree) : root y = (lev y, ang y) := by rfl

theorem continuous_lev : Continuous (lev : D.Tree → Seq) := continuous_fst.comp continuous_root

theorem continuous_ang : Continuous (ang : D.Tree → P) := continuous_snd.comp continuous_root

@[simp] theorem lev_base (x : Seq × P) : lev (D.base x) = x.1 := by rw [lev, root_base]

@[simp] theorem ang_base (x : Seq × P) : ang (D.base x) = x.2 := by rw [ang, root_base]

@[simp] theorem lev_blk (a : Adr G) (y : D.Tree) : lev (blk a y) = a.1 := by
  rw [lev, root_blk]
  rfl

@[simp] theorem ang_blk (a : Adr G) (y : D.Tree) :
    ang (blk a y) = D.act a.2.1 (D.lay (root y)) := by
  rw [ang, root_blk]
  rfl

/-- The points which lie in exactly `n` iterated blocks. -/
inductive Rank : ℕ → D.Tree → Prop
  | base (x : Seq × P) : Rank 0 (D.base x)
  | blk (n : ℕ) (a : Adr G) (y : D.Tree) (h : Rank n y) : Rank (n + 1) (Dat.blk a y)

/-- The points which lie in only finitely many iterated blocks. -/
@[expose] def Shallow (y : D.Tree) : Prop := ∃ n, Rank n y

theorem rank_blk {n : ℕ} {a : Adr G} {y : D.Tree} : Rank (n + 1) (blk a y) ↔ Rank n y := by
  refine ⟨fun h ↦ ?_, .blk n a y⟩
  generalize hz : blk a y = z at h
  cases h with
  | blk _ b z h =>
    rw [(blk_inj hz).2]
    exact h

theorem Rank.map {n : ℕ} {y : D.Tree} (h : Rank n y) (R : Rel D) : Rank n (R.map y) := by
  cases h with
  | base x =>
    rw [Rel.map_base]
    exact .base _
  | blk n a y h =>
    rw [Rel.map_blk]
    exact .blk _ _ _ h

/-! ### Turning -/

private theorem continuous_turn {θ : Seq → G} (h : IsLocallyConstant θ) :
    Continuous fun x : Seq × P ↦ (x.1, D.act (θ x.1) x.2) := by
  refine continuous_fst.prodMk (continuous_iff_continuousAt.2 fun x ↦ ?_)
  have h1 : (fun z : Seq × P ↦ D.act (θ z.1) z.2) =ᶠ[𝓝 x] fun z ↦ D.act (θ x.1) z.2 := by
    filter_upwards [continuous_fst.continuousAt.eventually (h.eventually_eq x.1)] with z hz
    rw [hz]
  exact ((D.act (θ x.1)).continuous.comp continuous_snd).continuousAt.congr h1.symm

variable (D) in
private noncomputable def turnRel (θ : Seq → G) (h : IsLocallyConstant θ) : Rel D where
  sig x := (x.1, D.act (θ x.1) x.2)
  tau a := (a.1, θ a.1 * a.2.1, a.2.2)
  continuous_sig := continuous_turn h
  injective_tau := by
    rintro ⟨s, g, k⟩ ⟨s', g', k'⟩ h
    simp only [Prod.mk.injEq] at h
    obtain ⟨rfl, h2, rfl⟩ := h
    rw [mul_left_cancel h2]
  compat a x := by simp [proj]

variable (D) in
/-- The homeomorphism which acts by `θ (lev y)`. -/
noncomputable def turn (θ : Seq → G) (h : IsLocallyConstant θ) : D.Tree ≃ₜ D.Tree :=
  Rel.homeo (turnRel D θ h) (turnRel D (fun s ↦ (θ s)⁻¹) (h.comp _))
    (fun x ↦ by simp [turnRel]) (fun x ↦ by simp [turnRel])
    (fun x ↦ by simp [turnRel]) (fun x ↦ by simp [turnRel])

theorem root_turn (θ : Seq → G) (h : IsLocallyConstant θ) (y : D.Tree) :
    root (turn D θ h y) = (lev y, D.act (θ (lev y)) (ang y)) := by
  rw [turn, Rel.homeo_apply, Rel.root_map]
  rfl

theorem ang_turn (θ : Seq → G) (h : IsLocallyConstant θ) (y : D.Tree) :
    ang (turn D θ h y) = D.act (θ (lev y)) (ang y) := by
  rw [ang, root_turn]

theorem turn_base (θ : Seq → G) (h : IsLocallyConstant θ) (x : Seq × P) :
    turn D θ h (D.base x) = D.base (x.1, D.act (θ x.1) x.2) := by
  rw [turn, Rel.homeo_apply, Rel.map_base]
  rfl

private theorem turn_apply (θ : Seq → G) (h : IsLocallyConstant θ) (y : D.Tree) :
    turn D θ h y = (turnRel D θ h).map y := Rel.homeo_apply _ _ _ _ _ _ y

private theorem symm_turn (θ : Seq → G) (h : IsLocallyConstant θ) (y : D.Tree) :
    (turn D θ h).symm y = (turnRel D (fun s ↦ (θ s)⁻¹) (h.comp _)).map y :=
  Rel.homeo_symm_apply _ _ _ _ _ _ y

/-! ### Embeddings onto blocks -/

/-- A homeomorphism onto a block which changes the second coordinate of the root by less
than `ε`. -/
structure IsNu (a : Adr G) (ε : ℝ) (ν : D.Tree → D.Tree) : Prop where
  continuous : Continuous ν
  injective : Function.Injective ν
  range_eq : range ν = range (blk a)
  near : ∀ z, dist (ang (ν z)) (ang z) < ε
  cover : ∃ R : Seq × P → Seq × P, Continuous R ∧ ∀ z, root (ν z) = R (root z)
  agree : ∀ n y y', Agree n y y' → Agree (n + 1) (ν y) (ν y')
  rank : ∀ n z, Rank (n + 1) (ν z) ↔ Rank n z

theorem IsNu.shallow {a : Adr G} {ε : ℝ} {ν : D.Tree → D.Tree} (h : IsNu a ε ν) {z : D.Tree}
    (hz : Shallow z) : Shallow (ν z) := hz.elim fun n hn ↦ ⟨n + 1, (h.rank n z).2 hn⟩

theorem exists_isNu [CompactSpace P] (a : Adr G) {ε : ℝ} (hε : 0 < ε) :
    ∃ ν : D.Tree → D.Tree, IsNu a ε ν := by
  obtain ⟨δ, hδ, h⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous (D.act a.2.1).continuous) ε hε
  obtain ⟨θ, hθ, hθ'⟩ := D.near_lay δ hδ
  have hθ2 : IsLocallyConstant fun s ↦ a.2.1 * θ s := hθ.comp fun g ↦ a.2.1 * g
  refine ⟨blk a ∘ (turn D _ hθ2).symm, (continuous_blk a).comp (Homeomorph.continuous _),
    (blk_injective a).comp (Homeomorph.injective _), ?_, fun z ↦ ?_,
    ⟨D.proj a ∘ fun x ↦ (x.1, D.act (a.2.1 * θ x.1)⁻¹ x.2), ?_, fun z ↦ ?_⟩, fun n y y' h ↦ ?_,
    fun n z ↦ ?_⟩
  · rw [range_comp, (Homeomorph.surjective _).range_eq, image_univ]
  · obtain ⟨y, rfl⟩ := (turn D _ hθ2).surjective z
    rw [Function.comp_apply, Homeomorph.symm_apply_apply, ang_blk, ang_turn, map_mul,
      Homeomorph.mul_apply, root_eq, dist_comm]
    exact h (hθ' _ _)
  · exact (D.continuous_proj a).comp (continuous_turn (hθ2.comp fun g ↦ g⁻¹))
  · rw [Function.comp_apply, symm_turn, root_blk, Rel.root_map]
    rfl
  · rw [Function.comp_apply, Function.comp_apply, symm_turn, symm_turn]
    exact (h.map _).blk a
  · rw [Function.comp_apply, rank_blk]
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · have h1 := h.map (turnRel D _ hθ2)
      rwa [← turn_apply, Homeomorph.apply_symm_apply] at h1
    · rw [symm_turn]
      exact h.map _

/-! ### Removing a block -/

open scoped Classical in
variable (D) in
private noncomputable def skipRel (a : Adr G) : Rel D where
  sig x := x
  tau b := if b.1 = a.1 ∧ b.2.1 = a.2.1 ∧ a.2.2 ≤ b.2.2 then (b.1, b.2.1, b.2.2 + 1) else b
  continuous_sig := continuous_id
  injective_tau := by
    rintro ⟨s, g, k⟩ ⟨s', g', k'⟩ h
    dsimp only at h
    split_ifs at h with h1 h2 h2
    · simp only [Prod.mk.injEq, add_left_inj] at h
      simp only [h]
    · simp only [Prod.mk.injEq] at h
      exact absurd ⟨h.1 ▸ h1.1, h.2.1 ▸ h1.2.1, by omega⟩ h2
    · simp only [Prod.mk.injEq] at h
      exact absurd ⟨h.1 ▸ h2.1, h.2.1 ▸ h2.2.1, by omega⟩ h1
    · exact h
  compat b x := by split_ifs <;> rfl

/-- A homeomorphism onto the complement of a block which preserves the root. -/
theorem exists_skip (a : Adr G) : ∃ η : D.Tree → D.Tree, Continuous η ∧ Function.Injective η ∧
    range η = (range (blk a))ᶜ ∧ ∀ z, root (η z) = root z := by
  classical
  refine ⟨(skipRel D a).map, Rel.continuous_map _, Rel.map_injective _ fun _ _ h ↦ h, ?_,
    fun z ↦ Rel.root_map _ z⟩
  ext y
  rcases base_or_blk y with ⟨x, rfl⟩ | ⟨b, z, rfl⟩
  · rw [Rel.base_mem_range]
    refine iff_of_true ⟨x, rfl⟩ ?_
    rintro ⟨z, hz⟩
    exact base_ne_blk _ _ _ hz.symm
  · rw [Rel.blk_mem_range]
    have h1 : blk b z ∈ (range (blk a))ᶜ ↔ b ≠ a := by
      refine not_congr ⟨fun ⟨z', h⟩ ↦ (blk_inj h).1.symm, ?_⟩
      rintro rfl
      exact ⟨z, rfl⟩
    rw [h1]
    obtain ⟨s, g, k⟩ := b
    obtain ⟨s', g', k'⟩ := a
    constructor
    · rintro ⟨c, hc⟩ hab
      simp only [skipRel] at hc
      split_ifs at hc with h2
      · rw [hab] at hc
        simp only [Prod.mk.injEq] at hc
        omega
      · rw [hc, hab] at h2
        simp at h2
    · intro hab
      by_cases h2 : s = s' ∧ g = g' ∧ k' ≤ k
      · obtain ⟨rfl, rfl, h3⟩ := h2
        have h4 : k' < k := lt_of_le_of_ne h3 fun h ↦ hab (by rw [h])
        refine ⟨(s, g, k - 1), ?_⟩
        have h5 : k' ≤ k - 1 := by omega
        simp only [skipRel, h5, and_self, ite_true, Prod.mk.injEq, true_and]
        omega
      · refine ⟨(s, g, k), ?_⟩
        simp only [skipRel, h2, ite_false]

/-! ### Shifts -/

variable (D) in
private noncomputable def shiftRel (j : Seq → Seq) (h : Continuous j) (hj : Function.Injective j) :
    Rel D where
  sig x := (j x.1, x.2)
  tau a := (j a.1, a.2)
  continuous_sig := (h.comp continuous_fst).prodMk continuous_snd
  injective_tau := by
    rintro ⟨s, g⟩ ⟨s', g'⟩ h
    simp only [Prod.mk.injEq] at h
    rw [hj h.1, h.2]
  compat a x := by rfl

variable (D) in
/-- The self-embedding given by a self-embedding of the Cantor set. -/
noncomputable def shift (j : Seq → Seq) (h : Continuous j) (hj : Function.Injective j)
    (y : D.Tree) : D.Tree := (shiftRel D j h hj).map y

section shift

variable {j : Seq → Seq} (h : Continuous j) (hj : Function.Injective j)

theorem continuous_shift : Continuous (shift D j h hj) := Rel.continuous_map _

theorem shift_injective : Function.Injective (shift D j h hj) :=
  Rel.map_injective _ fun x x' hx ↦ by
    simp only [shiftRel, Prod.mk.injEq] at hx
    exact Prod.ext (hj hx.1) hx.2

theorem shift_base (x : Seq × P) : shift D j h hj (D.base x) = D.base (j x.1, x.2) :=
  Rel.map_base _ x

theorem lev_shift (y : D.Tree) : lev (shift D j h hj y) = j (lev y) := by
  rw [lev, shift, Rel.root_map]
  rfl

theorem ang_shift (y : D.Tree) : ang (shift D j h hj y) = ang y := by
  rw [ang, shift, Rel.root_map]
  rfl

theorem range_shift : range (shift D j h hj) = lev ⁻¹' range j := by
  ext y
  rcases base_or_blk y with ⟨x, rfl⟩ | ⟨a, z, rfl⟩
  · rw [mem_preimage, lev_base]
    refine (Rel.base_mem_range _).trans ⟨?_, ?_⟩
    · rintro ⟨x, rfl⟩
      exact ⟨x.1, rfl⟩
    · rintro ⟨s, hs⟩
      exact ⟨(s, x.2), Prod.ext hs rfl⟩
  · rw [mem_preimage, lev_blk]
    refine (Rel.blk_mem_range _).trans ⟨?_, ?_⟩
    · rintro ⟨x, rfl⟩
      exact ⟨x.1, rfl⟩
    · rintro ⟨s, hs⟩
      exact ⟨(s, a.2), Prod.ext hs rfl⟩

end shift

variable (D) in
/-- A homeomorphism of the Cantor set gives a homeomorphism of the tree of blocks. -/
noncomputable def shiftHomeo (j : Seq ≃ₜ Seq) : D.Tree ≃ₜ D.Tree :=
  Rel.homeo (shiftRel D j j.continuous j.injective) (shiftRel D j.symm j.symm.continuous
    j.symm.injective) (fun x ↦ by simp [shiftRel]) (fun x ↦ by simp [shiftRel])
    (fun x ↦ by simp [shiftRel]) (fun x ↦ by simp [shiftRel])

theorem shiftHomeo_base (j : Seq ≃ₜ Seq) (x : Seq × P) :
    shiftHomeo D j (D.base x) = D.base (j x.1, x.2) := by
  rw [shiftHomeo, Rel.homeo_apply, Rel.map_base]
  rfl

theorem ang_shiftHomeo (j : Seq ≃ₜ Seq) (y : D.Tree) : ang (shiftHomeo D j y) = ang y := by
  rw [shiftHomeo, Rel.homeo_apply, ang, Rel.root_map]
  rfl

/-! ### Small neighbourhoods of a slice -/

open scoped Classical in
variable (D) in
private noncomputable def coreRel (s : Seq) (j : Seq → Seq) (h : Continuous j)
    (hj : Function.Injective j) (E : Set G) (m : ℕ) : Rel D where
  sig x := (j x.1, x.2)
  tau a := (j a.1, a.2.1, if a.1 = s ∧ a.2.1 ∈ E then a.2.2 + m else a.2.2)
  continuous_sig := (h.comp continuous_fst).prodMk continuous_snd
  injective_tau := by
    rintro ⟨s, g, k⟩ ⟨s', g', k'⟩ h
    simp only [Prod.mk.injEq] at h
    obtain ⟨h1, rfl, h3⟩ := h
    obtain rfl := hj h1
    split_ifs at h3 with h4
    · rw [Nat.add_right_cancel h3]
    · rw [h3]
  compat a x := by rfl

/-- If `j` is a self-embedding of the Cantor set with open range which fixes `s`, then there is a
self-embedding of the tree of blocks with open range which fixes the slice over `s`, preserves the
second coordinate of the root and avoids finitely many given blocks over `s`. -/
theorem exists_core (s : Seq) {j : Seq → Seq} (h : Continuous j) (hj : Function.Injective j)
    (hs : j s = s) (ho : IsOpen (range j)) {J : Set (Adr G)} (hJ : J.Finite) :
    ∃ ζ : D.Tree → D.Tree, Continuous ζ ∧ Function.Injective ζ ∧ IsOpen (range ζ) ∧
      (∀ z, ang (ζ z) = ang z) ∧ (∀ z, lev (ζ z) = j (lev z)) ∧
      (∀ p, ζ (D.base (s, p)) = D.base (s, p)) ∧
      ∀ a ∈ J, a.1 = s → ∀ z, ζ z ∉ range (blk a) := by
  classical
  obtain ⟨m, hm⟩ := (hJ.image fun a ↦ a.2.2).bddAbove
  let E : Set G := (fun a : Adr G ↦ a.2.1) '' J
  have hE : E.Finite := hJ.image _
  let R := coreRel D s j h hj E (m + 1)
  have hR (z : D.Tree) : root (R.map z) = (j (lev z), ang z) := by
    rw [Rel.root_map]
    rfl
  have h1 : range R.map = lev ⁻¹' range j ∩ ⋂ g ∈ E, ⋂ k ∈ Iio (m + 1),
      (range (blk (s, g, k)))ᶜ := by
    ext y
    rcases base_or_blk y with ⟨x, rfl⟩ | ⟨a, z, rfl⟩
    · have h2 : D.base x ∈ ⋂ g ∈ E, ⋂ k ∈ Iio (m + 1), (range (blk (s, g, k)))ᶜ := by
        simp only [mem_iInter]
        rintro g _ k _ ⟨z, hz⟩
        exact base_ne_blk _ _ _ hz.symm
      rw [Rel.base_mem_range, mem_inter_iff, and_iff_left h2, mem_preimage, lev_base]
      constructor
      · rintro ⟨x, rfl⟩
        exact ⟨x.1, rfl⟩
      · rintro ⟨s, hs⟩
        exact ⟨(s, x.2), Prod.ext hs rfl⟩
    · rw [Rel.blk_mem_range, mem_inter_iff, mem_preimage, lev_blk]
      obtain ⟨t, g, k⟩ := a
      constructor
      · rintro ⟨⟨t', g', k'⟩, hb⟩
        simp only [R, coreRel, Prod.mk.injEq] at hb
        obtain ⟨rfl, rfl, hk⟩ := hb
        refine ⟨⟨t', rfl⟩, ?_⟩
        simp only [mem_iInter]
        rintro g hg i hi ⟨z', hz'⟩
        have h3 := (blk_inj hz').1
        simp only [Prod.mk.injEq] at h3
        obtain ⟨h4, rfl, rfl⟩ := h3
        rw [ite_eq_left ⟨hj (h4.symm.trans hs.symm), hg⟩] at hk
        have := mem_Iio.1 hi
        omega
      · rintro ⟨⟨t', rfl⟩, h5⟩
        by_cases h6 : t' = s ∧ g ∈ E
        · obtain ⟨rfl, hg⟩ := h6
          have h7 : m + 1 ≤ k := by
            by_contra hk
            simp only [mem_iInter] at h5
            exact h5 g hg k (mem_Iio.2 (by omega)) ⟨z, by rw [hs]⟩
          refine ⟨(t', g, k - (m + 1)), ?_⟩
          simp only [R, coreRel, hg, and_true, ite_true, Prod.mk.injEq, true_and]
          omega
        · refine ⟨(t', g, k), ?_⟩
          simp only [R, coreRel, h6, ite_false]
  refine ⟨R.map, R.continuous_map, R.map_injective ?_, ?_, fun z ↦ ?_, fun z ↦ ?_, fun p ↦ ?_,
    fun a ha has z hz ↦ ?_⟩
  · intro x x' hx
    simp only [R, coreRel, Prod.mk.injEq] at hx
    exact Prod.ext (hj hx.1) hx.2
  · rw [h1]
    refine (ho.preimage continuous_lev).inter (hE.isOpen_biInter fun g _ ↦
      (finite_Iio (m + 1)).isOpen_biInter fun k _ ↦ (isClopen_range_blk _).isClosed.isOpen_compl)
  · rw [ang, hR]
  · rw [lev, hR]
  · rw [Rel.map_base]
    change D.base (j s, p) = _
    rw [hs]
  · have h2 : R.map z ∈ range R.map := ⟨z, rfl⟩
    rw [h1] at h2
    have h3 := h2.2
    simp only [mem_iInter] at h3
    refine h3 a.2.1 ⟨a, ha, rfl⟩ a.2.2 (mem_Iio.2 (Nat.lt_succ_of_le (hm ⟨a, ha, rfl⟩))) ?_
    rw [← has]
    exact hz

end Dat

end TopologyByExample.OpenProblems.Resolved.BlockTree
