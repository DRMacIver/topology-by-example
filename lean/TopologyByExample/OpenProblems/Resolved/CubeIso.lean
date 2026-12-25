/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeHomology

/-!
# Isotypic parts of the homology of the cubical space

The sign changes of the coordinates act on the rational homology of the cubical space of a
graph. For a set `S` of vertices consider the classes which are reversed by the coordinates in
`S` and fixed by the other ones. This part does not change when a coordinate outside `S` is
removed, nor when a coordinate of `S` dominated by another coordinate of `S` is removed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CubeManifold

variable {V : Type} {adj : V → V → Prop} {S T : Set V} [DecidableEq V] {n : ℕ}

/-- The classes reversed by the coordinates in `S` and fixed by the other ones. -/
def Iso (adj : V → V → Prop) (T S : Set V) (n : ℕ) :
    Submodule ℚ (SingularHomology ℚ (Cubes adj T) n) where
  carrier := {z | ∀ v (hv : v ∈ T), (v ∈ S → hm (flip v hv) n z = -z) ∧
    (v ∉ S → hm (flip v hv) n z = z)}
  zero_mem' := fun v hv ↦ ⟨fun _ ↦ by simp, fun _ ↦ by simp⟩
  add_mem' := fun {a b} ha hb v hv ↦
    ⟨fun h ↦ by rw [map_add, (ha v hv).1 h, (hb v hv).1 h, neg_add],
      fun h ↦ by rw [map_add, (ha v hv).2 h, (hb v hv).2 h]⟩
  smul_mem' := fun c {a} ha v hv ↦
    ⟨fun h ↦ by rw [map_smul, (ha v hv).1 h, smul_neg],
      fun h ↦ by rw [map_smul, (ha v hv).2 h]⟩

theorem mem_iso {z : SingularHomology ℚ (Cubes adj T) n} : z ∈ Iso adj T S n ↔
    ∀ v (hv : v ∈ T), (v ∈ S → hm (flip v hv) n z = -z) ∧
      (v ∉ S → hm (flip v hv) n z = z) := Iff.rfl

theorem iso_eq_bot (h : Vanish adj T S n) : Iso adj T S n = ⊥ :=
  (Submodule.eq_bot_iff _).mpr fun z hz ↦
    h z (fun v hv ↦ (hz v hv).1) fun v hv ↦ (hz v hv).2

variable {v : V}

theorem drop_comp_flip (u : V) (hu : u ∈ T) (h : u ≠ v) :
    (drop (adj := adj) v).comp (flip u hu) =
      (flip u (S := T \ {v}) ⟨hu, h⟩).comp (drop v) := by
  ext x : 1
  apply Subtype.ext
  funext t
  change Function.update (Function.update x.val u (-x.val u)) v 1 t =
    Function.update (Function.update x.val v 1) u (-(Function.update x.val v 1 u)) t
  by_cases a : t = v
  · subst a; simp [h.symm]
  · by_cases b : t = u
    · subst b; simp [h]
    · simp [a, b]

theorem drop_comp_flip_self (hv : v ∈ T) :
    (drop (adj := adj) v).comp (flip v hv) = drop v := by
  ext x : 1
  apply Subtype.ext
  funext t
  change Function.update (Function.update x.val v (-x.val v)) v 1 t =
    Function.update x.val v 1 t
  rw [Function.update_idem]

theorem put_comp_flip (e : ℝ) (he : |e| = 1) (hv : v ∈ T) (u : V) (hu : u ∈ T \ {v}) :
    (put (adj := adj) v e he hv).comp (flip u hu) =
      (flip u hu.1).comp (put v e he hv) := by
  have h : u ≠ v := hu.2
  ext x : 1
  apply Subtype.ext
  funext t
  change Function.update (Function.update x.val u (-x.val u)) v e t =
    Function.update (Function.update x.val v e) u (-(Function.update x.val v e u)) t
  by_cases a : t = v
  · subst a; simp [h.symm]
  · by_cases b : t = u
    · subst b; simp [h]
    · simp [a, b]

theorem flip_comp_put (e e' : ℝ) (he : |e| = 1) (he' : |e'| = 1) (h : e' = -e) (hv : v ∈ T) :
    (flip (adj := adj) v hv).comp (put v e he hv) = put v e' he' hv := by
  subst h
  ext x : 1
  apply Subtype.ext
  funext t
  change Function.update (Function.update x.val v e) v (-(Function.update x.val v e v)) t =
    Function.update x.val v (-e) t
  rw [Function.update_idem, Function.update_self]

theorem drop_comp_put (e : ℝ) (he : |e| = 1) (hv : v ∈ T) :
    (drop (adj := adj) v).comp (put v e he hv) = ContinuousMap.id _ := by
  ext x : 1
  apply Subtype.ext
  funext t
  change Function.update (Function.update x.val v e) v 1 t = x.val t
  rw [Function.update_idem]
  by_cases a : t = v
  · subst a
    rw [Function.update_self, x.property.2.1 t fun h ↦ h.2 rfl]
  · rw [Function.update_of_ne a]

/-- Two maps which are inverse up to a factor two. -/
theorem equiv_of_two {A B : Type*} [AddCommGroup A] [Module ℚ A] [AddCommGroup B] [Module ℚ B]
    {P : Submodule ℚ A} {Q : Submodule ℚ B} (f : A →ₗ[ℚ] B) (g : B →ₗ[ℚ] A)
    (hf : ∀ z ∈ P, f z ∈ Q) (hg : ∀ z ∈ Q, g z ∈ P) (h : ∀ z ∈ P, g (f z) = (2 : ℚ) • z)
    (h' : ∀ z ∈ Q, f (g z) = (2 : ℚ) • z) : Nonempty (P ≃ₗ[ℚ] Q) := by
  refine ⟨LinearEquiv.ofBijective (f.restrict hf) ⟨?_, fun y ↦ ?_⟩⟩
  · rw [injective_iff_map_eq_zero]
    intro z hz
    have h1 : f z = 0 := congrArg Subtype.val hz
    have h2 := h z z.property
    rw [h1, map_zero] at h2
    exact Subtype.ext ((smul_eq_zero.mp h2.symm).resolve_left two_ne_zero)
  · refine ⟨⟨(1 / 2 : ℚ) • g y, P.smul_mem _ (hg y y.property)⟩, Subtype.ext ?_⟩
    change f ((1 / 2 : ℚ) • g y) = y
    rw [map_smul, h' y y.property, smul_smul]
    norm_num

theorem abs_one_eq : |(1 : ℝ)| = 1 := by simp

theorem abs_neg_one_eq : |(-1 : ℝ)| = 1 := by simp

theorem drop_turn (hv : v ∈ T) (hd : Dominated adj T v none) (a b c d : Bool) :
    (drop v).comp (turn hv hd a b c d) = drop v := by
  ext x : 1
  apply Subtype.ext
  funext t
  change Function.update (turnFun v none a b c d x.val) v 1 t = Function.update x.val v 1 t
  by_cases e : t = v
  · subst e; simp
  · simp [e, turnFun]

/-- Removing a coordinate which does not belong to `S`. -/
theorem equiv_of_notMem (hv : v ∈ T) (hS : v ∉ S) :
    Nonempty (Iso adj T S n ≃ₗ[ℚ] Iso adj (T \ {v}) S n) := by
  have hd : Dominated adj T v none := fun _ e ↦ by simp at e
  refine equiv_of_two (hm (drop v) n)
    (hm (put v 1 abs_one_eq hv) n + hm (put v (-1) abs_neg_one_eq hv) n) ?_ ?_ ?_ ?_
  · intro z hz u hu
    rw [← hm_comp, ← drop_comp_flip u hu.1 hu.2, hm_comp]
    exact ⟨fun h ↦ by rw [(hz u hu.1).1 h, map_neg], fun h ↦ by rw [(hz u hu.1).2 h]⟩
  · intro z hz u hu
    by_cases e : u = v
    · subst e
      refine ⟨fun h ↦ absurd h hS, fun _ ↦ ?_⟩
      rw [LinearMap.add_apply, map_add, ← hm_comp, ← hm_comp,
        flip_comp_put 1 (-1) abs_one_eq abs_neg_one_eq rfl hv,
        flip_comp_put (-1) 1 abs_neg_one_eq abs_one_eq (by norm_num) hv, add_comm]
    · rw [LinearMap.add_apply, map_add, ← hm_comp, ← hm_comp,
        ← put_comp_flip 1 abs_one_eq hv u ⟨hu, e⟩,
        ← put_comp_flip (-1) abs_neg_one_eq hv u ⟨hu, e⟩, hm_comp, hm_comp]
      exact ⟨fun h ↦ by rw [(hz u ⟨hu, e⟩).1 h, map_neg, map_neg, neg_add],
        fun h ↦ by rw [(hz u ⟨hu, e⟩).2 h]⟩
  · intro z hz
    have h1 := turn_swap hv hd false false false false true false true false n z
    have h2 : turn hv hd true false true false =
        (flip v hv).comp (turn hv hd false false false false) := by
      ext x : 1
      apply Subtype.ext
      funext t
      change turnFun v none true false true false x.val t = Function.update
        (turnFun v none false false false false x.val) v
        (-turnFun v none false false false false x.val v) t
      by_cases e : t = v
      · subst e
        simp only [turnFun, ite_true, Function.update_self, sg]
        norm_num
        ring
      · simp [turnFun, e]
    rw [h2, hm_comp, hm_homotopic (turn_id hv hd), hm_id, (hz v hv).2 hS,
      hm_homotopic (homotopic_push _ v hv (-1) abs_neg_one_eq (turn_neg hv hd _ _)),
      hm_homotopic (homotopic_push _ v hv 1 abs_one_eq (turn_pos hv hd _ _)),
      drop_turn, drop_turn, hm_comp, hm_comp] at h1
    rw [LinearMap.add_apply, two_smul, h1, add_comm]
  · intro z _
    rw [LinearMap.add_apply, map_add, ← hm_comp, ← hm_comp, drop_comp_put, drop_comp_put, hm_id,
      two_smul]

section Dominated

variable {w : V} (hv : v ∈ T) (hd : Dominated adj T v (some w))

theorem drop_turn_congr (a b c d a' c' : Bool) :
    (drop v).comp (turn hv hd a b c d) = (drop v).comp (turn hv hd a' b c' d) := by
  ext x : 1
  apply Subtype.ext
  funext t
  change Function.update (turnFun v (some w) a b c d x.val) v 1 t =
    Function.update (turnFun v (some w) a' b c' d x.val) v 1 t
  by_cases e : t = v
  · subst e; simp
  · simp only [Function.update_of_ne e, turnFun, e, ite_false]

theorem turn_flip_other (hvw : w ≠ v) (hwT : w ∈ T) :
    turn hv hd false true false true =
      (flip w hwT).comp (turn hv hd false false false false) := by
  ext x : 1
  apply Subtype.ext
  funext t
  change turnFun v (some w) false true false true x.val t = Function.update
    (turnFun v (some w) false false false false x.val) w
    (-turnFun v (some w) false false false false x.val w) t
  by_cases e : t = w
  · subst e
    simp only [turnFun, hvw, ite_false, ite_true, Function.update_self, sg]
    norm_num
    ring
  · have e' : some w ≠ some t := fun a ↦ e (Option.some_injective _ a).symm
    simp [turnFun, e, e']

/-- The two halves of the map which removes a dominated coordinate. -/
theorem side_put (hvw : w ≠ v) (hw : w ∈ T \ {v}) :
    ((drop v).comp (turn hv hd false false false true)).comp
        (put v (-1) abs_neg_one_eq hv) = ContinuousMap.id _ ∧
      ((drop v).comp (turn hv hd false false false true)).comp
        (put v 1 abs_one_eq hv) = flip w hw := by
  have l1 : lo 1 = 0 := by norm_num [lo]
  have l2 : lo (-1) = -1 := by norm_num [lo]
  have h1 : hi 1 = 1 := by norm_num [hi]
  have h2 : hi (-1) = 0 := by norm_num [hi]
  constructor <;> ext x : 1 <;> apply Subtype.ext <;> funext t
  · change Function.update (turnFun v (some w) false false false true
      (Function.update x.val v (-1))) v 1 t = x.val t
    by_cases e : t = v
    · subst e
      rw [Function.update_self, x.property.2.1 t fun h ↦ h.2 rfl]
    · rw [Function.update_of_ne e]
      simp only [turnFun, e, ite_false, Function.update_self, l2, h2, sg,
        Function.update_of_ne e, Bool.false_eq_true, ite_true]
      split_ifs <;> norm_num
  · change Function.update (turnFun v (some w) false false false true
      (Function.update x.val v 1)) v 1 t = Function.update x.val w (-x.val w) t
    by_cases e : t = v
    · subst e
      rw [Function.update_self, Function.update_of_ne hvw.symm,
        x.property.2.1 t fun h ↦ h.2 rfl]
    · rw [Function.update_of_ne e]
      simp only [turnFun, e, ite_false, Function.update_self, l1, h1, sg,
        Function.update_of_ne e]
      by_cases a : t = w
      · subst a; simp
      · have e' : some w ≠ some t := fun h ↦ a (Option.some_injective _ h).symm
        simp [a, e']

include hv hd in
/-- Removing a coordinate of `S` dominated by another coordinate of `S`. -/
theorem equiv_of_dominated (hS : v ∈ S) (hw : w ∈ S) (hvw : w ≠ v) :
    Nonempty (Iso adj T S n ≃ₗ[ℚ] Iso adj (T \ {v}) S n) := by
  have hwT : w ∈ T := (hd w rfl).1
  let D := (drop v).comp (turn hv hd false false false true)
  have hD (u : V) (hu : u ∈ T \ {v}) : D.comp (flip u hu.1) = (flip u hu).comp D := by
    have : (turn hv hd false false false true).comp (flip u hu.1) =
        (flip u hu.1).comp (turn hv hd false false false true) := by
      ext x : 1
      exact turn_flip hv hd _ _ _ _ u hu.1 hu.2 x
    rw [ContinuousMap.comp_assoc, this, ← ContinuousMap.comp_assoc, drop_comp_flip u hu.1 hu.2,
      ContinuousMap.comp_assoc]
  refine equiv_of_two (hm D n)
    (hm (put v (-1) abs_neg_one_eq hv) n - hm (put v 1 abs_one_eq hv) n) ?_ ?_ ?_ ?_
  · intro z hz u hu
    rw [← hm_comp, ← hD u hu, hm_comp]
    exact ⟨fun h ↦ by rw [(hz u hu.1).1 h, map_neg], fun h ↦ by rw [(hz u hu.1).2 h]⟩
  · intro z hz u hu
    by_cases e : u = v
    · subst e
      refine ⟨fun _ ↦ ?_, fun h ↦ absurd hS h⟩
      rw [LinearMap.sub_apply, map_sub, ← hm_comp, ← hm_comp,
        flip_comp_put 1 (-1) abs_one_eq abs_neg_one_eq rfl hv,
        flip_comp_put (-1) 1 abs_neg_one_eq abs_one_eq (by norm_num) hv, neg_sub]
    · rw [LinearMap.sub_apply, map_sub, ← hm_comp, ← hm_comp,
        ← put_comp_flip 1 abs_one_eq hv u ⟨hu, e⟩,
        ← put_comp_flip (-1) abs_neg_one_eq hv u ⟨hu, e⟩, hm_comp, hm_comp]
      exact ⟨fun h ↦ by rw [(hz u ⟨hu, e⟩).1 h, map_neg, map_neg]; abel,
        fun h ↦ by rw [(hz u ⟨hu, e⟩).2 h]⟩
  · intro z hz
    have h0 : hm (drop v) n z = 0 := by
      have h := hm_comp (drop v) (flip v hv) n z
      rw [drop_comp_flip_self, (hz v hv).1 hS, map_neg] at h
      have : (2 : ℚ) • hm (drop v) n z = 0 := by
        rw [two_smul]
        nth_rewrite 1 [h]
        exact neg_add_cancel _
      exact (smul_eq_zero.mp this).resolve_left two_ne_zero
    have hA : hm ((drop v).comp (turn hv hd false false false false)) n z = 0 := by
      rw [hm_comp, hm_homotopic (turn_id hv hd), hm_id, h0]
    have hA' : hm ((drop v).comp (turn hv hd false true false true)) n z = 0 := by
      rw [turn_flip_other hv hd hvw hwT, ← ContinuousMap.comp_assoc,
        drop_comp_flip w hwT hvw, ContinuousMap.comp_assoc, hm_comp, hA, map_zero]
    have p1 : hm (turn hv hd true false false false) n z = 0 := by
      rw [hm_homotopic (homotopic_push _ v hv 1 abs_one_eq (turn_pos hv hd _ _)),
        drop_turn_congr hv hd true false false false false false, hm_comp, hA, map_zero]
    have p2 : hm (turn hv hd true false false true) n z =
        hm (put v 1 abs_one_eq hv) n (hm D n z) := by
      rw [hm_homotopic (homotopic_push _ v hv 1 abs_one_eq (turn_pos hv hd _ _)),
        drop_turn_congr hv hd true false false true false false, hm_comp]
    have p3 : hm (turn hv hd false true true true) n z = 0 := by
      rw [hm_homotopic (homotopic_push _ v hv (-1) abs_neg_one_eq (turn_neg hv hd _ _)),
        drop_turn_congr hv hd false true true true false false, hm_comp, hA', map_zero]
    have p4 : hm (turn hv hd false false true true) n z =
        hm (put v (-1) abs_neg_one_eq hv) n (hm D n z) := by
      rw [hm_homotopic (homotopic_push _ v hv (-1) abs_neg_one_eq (turn_neg hv hd _ _)),
        drop_turn_congr hv hd false false true true false false, hm_comp]
    have h1 := turn_swap hv hd false false false false true false false true n z
    have h2 := turn_swap hv hd false false false true false true true true n z
    rw [hm_homotopic (turn_id hv hd), hm_id, p1, p2, add_zero] at h1
    rw [p3, p4, turn_flip_other hv hd hvw hwT, hm_comp (flip w hwT),
      hm_homotopic (turn_id hv hd), hm_id,
      (hz w hwT).1 hw, ← h1, add_zero] at h2
    rw [LinearMap.sub_apply, two_smul, sub_eq_iff_eq_add]
    rw [← sub_eq_add_neg, eq_sub_iff_add_eq] at h2
    rw [← h2]
    abel
  · intro z hz
    have hs := side_put hv hd hvw ⟨hwT, hvw⟩
    rw [LinearMap.sub_apply, map_sub, ← hm_comp, ← hm_comp, hs.1, hs.2, hm_id,
      (hz w ⟨hwT, hvw⟩).1 hw, sub_neg_eq_add, two_smul]

end Dominated

/-- If the whole homology is a line and all other isotypic parts vanish, the remaining part is
everything. -/
theorem iso_eq_top (h : Module.finrank ℚ (SingularHomology ℚ (Cubes adj T) n) = 1)
    (H : ∀ S' ⊆ T, S' ≠ T → Vanish adj T S' n) : Iso adj T T n = ⊤ := by
  obtain ⟨z, h0, hz⟩ := finrank_eq_one_iff'.mp h
  have hs (v : V) (hv : v ∈ T) : hm (flip v hv) n z = z ∨ hm (flip v hv) n z = -z := by
    obtain ⟨c, hc⟩ := hz (hm (flip v hv) n z)
    have h2 : hm (flip v hv) n (hm (flip v hv) n z) = z := by
      rw [← hm_comp]
      have : (flip (adj := adj) v hv).comp (flip v hv) = ContinuousMap.id _ := by
        ext x : 1
        apply Subtype.ext
        funext t
        simp only [ContinuousMap.comp_apply, flip_val]
        by_cases a : t = v
        · subst a; simp
        · simp [a]
      rw [this, hm_id]
    rw [← hc, map_smul, ← hc, smul_smul] at h2
    have h3 : (c * c - 1) • z = 0 := by rw [sub_smul, h2, one_smul, sub_self]
    have h4 := (smul_eq_zero.mp h3).resolve_right h0
    rcases mul_self_eq_one_iff.mp (sub_eq_zero.mp h4) with e | e
    · left; rw [← hc, e, one_smul]
    · right; rw [← hc, e, neg_one_smul]
  let S' : Set V := {v | ∃ hv : v ∈ T, hm (flip v hv) n z = -z}
  have hT : S' = T := by
    by_contra hne
    refine h0 (H S' (fun v hv ↦ hv.elim fun h _ ↦ h) hne z
      (fun v _ hv ↦ hv.elim fun _ h ↦ h) fun v hv hv' ↦ ?_)
    exact (hs v hv).resolve_right fun e ↦ hv' ⟨hv, e⟩
  have hm' : z ∈ Iso adj T T n := fun v hv ↦
    ⟨fun _ ↦ (hT.symm.subset hv).elim fun _ h ↦ h, fun h ↦ absurd hv h⟩
  refine eq_top_iff.mpr fun y _ ↦ ?_
  obtain ⟨c, rfl⟩ := hz y
  exact Submodule.smul_mem _ c hm'

section Check

variable [DecidableRel adj]

/-- Check an order of removal of coordinates leading from one set to another. A coordinate
outside `S` is removed without a reason, any other one is dominated by the given one. -/
def reduce (adj : V → V → Prop) [DecidableRel adj] (S T₀ : Finset V) :
    List (V × Option V) → Finset V → Bool
  | [], T => decide (T = T₀)
  | (v, none) :: l, T => decide (v ∈ T ∧ v ∉ S) && reduce adj S T₀ l (T.erase v)
  | (v, some w) :: l, T => decide (v ∈ T ∧ v ∈ S ∧ w ∈ S ∧ w ≠ v ∧ w ∈ T ∧
      ∀ u ∈ T, u ≠ w → (u = v ∨ adj v u) → adj u w ∧ adj w u) &&
        reduce adj S T₀ l (T.erase v)

theorem equiv_of_reduce (S T₀ : Finset V) (l : List (V × Option V)) :
    ∀ T : Finset V, reduce adj S T₀ l T = true →
      Nonempty (Iso adj (↑T : Set V) (↑S : Set V) n ≃ₗ[ℚ]
        Iso adj (↑T₀ : Set V) (↑S : Set V) n) := by
  induction l with
  | nil =>
    intro T h
    obtain rfl : T = T₀ := by simpa [reduce] using h
    exact ⟨LinearEquiv.refl _ _⟩
  | cons p l ih =>
    obtain ⟨v, w⟩ := p
    intro T h
    cases w with
    | none =>
      simp only [reduce, Bool.and_eq_true, decide_eq_true_eq] at h
      have := ih _ h.2
      rw [Finset.coe_erase] at this
      exact (equiv_of_notMem (by simpa using h.1.1) (by simpa using h.1.2)).map2
        LinearEquiv.trans this
    | some w =>
      simp only [reduce, Bool.and_eq_true, decide_eq_true_eq] at h
      obtain ⟨⟨h1, h2, h3, h4, h5, h6⟩, h7⟩ := h
      have := ih _ h7
      rw [Finset.coe_erase] at this
      refine (equiv_of_dominated (w := w) (by simpa using h1) ?_ (by simpa using h2)
        (by simpa using h3) h4).map2 LinearEquiv.trans this
      intro w' hw'
      obtain rfl := Option.some_injective _ hw'
      exact ⟨by simpa using h5, fun u hu ↦ h6 u (by simpa using hu)⟩

end Check

end TopologyByExample.OpenProblems.Resolved.CubeManifold
