/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWCircleBase
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
import all TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# A relative contraction for maps into a high sphere

On a normal space of covering dimension at most `n`, a map to Euclidean
`(n+1)`-space can be moved off zero while keeping every value of norm one.
For the auxiliary nonvanishing map choose the correct sign at each largest
coordinate of each unit vector, then interpolate with a cutoff. Applied to
the straight-line homotopy this keeps both ends and the marked fibre fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval
namespace TopologyByExample.IndependentProjection.Twin

open PolishSpaces

variable {X : Type} [TopologicalSpace X] {n : ℕ}

/-- Ambient Euclidean space of the `n`-sphere. -/
abbrev V (n : ℕ) := EuclideanSpace ℝ (Fin (n + 1))

private theorem maximal_ne {v : V n} (hv : ‖v‖ = 1) {i : Fin (n + 1)}
    (hi : ∀ j, |v j| ≤ |v i|) : v i ≠ 0 := by
  intro hz
  have he : v = 0 := by
    ext j
    have := hi j
    simpa [hz] using this
  simp [he] at hv

private theorem auxiliary [NormalSpace X] (hd : CoveringDimLe X n) (v : C(X, V n)) :
    ∃ g : C(X, V n), (∀ x, g x ≠ 0) ∧
      ∀ x, ‖v x‖ = 1 → ∀ t : I, (1 - t.val) • v x + t.val • g x ≠ 0 := by
  let M (i : Fin (n + 1)) := {x | ‖v x‖ = 1 ∧ ∀ j, |v x j| ≤ |v x i|}
  have hc (i : Fin (n + 1)) : Continuous (fun x ↦ v x i) :=
    (PiLp.continuous_apply 2 (fun _ ↦ ℝ) i).comp v.continuous
  have hm (i : Fin (n + 1)) : IsClosed (M i) := by
    change IsClosed ({x | ‖v x‖ = 1} ∩ {x | ∀ j, |v x j| ≤ |v x i|})
    refine (isClosed_eq v.continuous.norm continuous_const).inter ?_
    simp only [ofPred_forall]
    exact isClosed_iInter fun j ↦ isClosed_le (hc j).abs (hc i).abs
  let idx (m : ℕ) : Fin (n + 1) := ⟨m % (n+1), Nat.mod_lt _ n.succ_pos⟩
  have hi (i : Fin (n + 1)) : idx i.val = i := Fin.ext (Nat.mod_eq_of_lt i.isLt)
  let A (m : ℕ) := M (idx m) ∩ {x | v x (idx m) ≤ 0}
  let B (m : ℕ) := M (idx m) ∩ {x | 0 ≤ v x (idx m)}
  have hab (m : ℕ) : IsClosed (A m) ∧ IsClosed (B m) ∧ Disjoint (A m) (B m) :=
    ⟨(hm _).inter (isClosed_le (hc _) continuous_const),
      (hm _).inter (isClosed_le continuous_const (hc _)),
      disjoint_left.mpr fun _ ha hb ↦ maximal_ne ha.1.1 ha.1.2 (le_antisymm ha.2 hb.2)⟩
  have : Nonempty (SepSeq A B) := (nonempty_sepSeq A B hab).to_subtype
  obtain ⟨w, δ, hδ, hw⟩ :=
    (dense_avoidCenter hd A B (Finset.range (n + 1)) (Finset.card_range _)).nonempty
  let g : C(X, V n) := ⟨fun x ↦ WithLp.toLp 2 (fun i ↦ w.val i.val x - 1 / 2),
    (PiLp.continuous_toLp 2 _).comp
      (continuous_pi fun i ↦ (w.val i.val).continuous.sub continuous_const)⟩
  refine ⟨g, ?_, ?_⟩
  · intro x hx
    obtain ⟨m, hm, hh⟩ := hw x
    let i : Fin (n + 1) := ⟨m, Finset.mem_range.mp hm⟩
    have he : w.val m x - 1 / 2 = 0 := congrArg (fun z : V n ↦ z i) hx
    rw [he, abs_zero] at hh
    exact hδ.not_ge hh
  intro x hx t ht
  obtain ⟨i, _, hm'⟩ := Finset.exists_max_image Finset.univ (fun i ↦ |v x i|)
    Finset.univ_nonempty
  have hm : x ∈ M i := ⟨hx, fun j ↦ hm' j (Finset.mem_univ _)⟩
  have e : (1 - t.val) * v x i + t.val * (w.val i.val x - 1 / 2) = 0 :=
    congrArg (fun z : V n ↦ z i) ht
  rcases (maximal_ne hx hm.2).lt_or_gt with h | h
  · have ha : x ∈ A i.val := by
      simpa only [A, hi, mem_inter_iff, mem_ofPred] using And.intro hm h.le
    rw [(w.prop i.val).2.1 x ha] at e
    nlinarith [t.prop.1, t.prop.2, mul_nonpos_of_nonneg_of_nonpos
      (sub_nonneg.mpr t.prop.2) h.le]
  · have hb : x ∈ B i.val := by
      simpa only [B, hi, mem_inter_iff, mem_ofPred] using And.intro hm h.le
    rw [(w.prop i.val).2.2 x hb] at e
    nlinarith [t.prop.1, t.prop.2, mul_nonneg (sub_nonneg.mpr t.prop.2) h.le]

/-- Perturb a map off the origin, preserving all its values of norm one. -/
theorem avoid_zero [NormalSpace X] (hd : CoveringDimLe X n) (v : C(X, V n)) :
    ∃ w : C(X, V n), (∀ x, w x ≠ 0) ∧ ∀ x, ‖v x‖ = 1 → w x = v x := by
  obtain ⟨g, hg, hseg⟩ := auxiliary hd v
  let F (p : I × X) := (1 - p.1.val) • v p.2 + p.1.val • g p.2
  have hf : Continuous F := by unfold F; fun_prop
  let Z := Prod.snd '' (F ⁻¹' {0})
  have hz : IsClosed Z := isClosedMap_snd_of_compactSpace _ (isClosed_singleton.preimage hf)
  have hd : Disjoint {x | ‖v x‖ = 1} Z := by
    refine disjoint_left.mpr ?_
    rintro _ h ⟨⟨t, x⟩, he, rfl⟩
    exact hseg x h t he
  obtain ⟨u, hu, hu', hub⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_eq v.continuous.norm continuous_const) hz hd
  let t (x : X) : I := ⟨u x, hub x⟩
  refine ⟨⟨fun x ↦ F (t x, x), hf.comp ((u.continuous.subtype_mk _).prodMk continuous_id)⟩,
    ?_, ?_⟩
  · intro x h
    have he : u x = 1 := hu' (show x ∈ Z from ⟨(t x, x), h, rfl⟩)
    change F (t x, x) = 0 at h
    exact hg x (by simpa [F, t, he] using h)
  · intro x hx
    have he : u x = 0 := hu hx
    change F (t x, x) = v x
    simp [F, t, he]

private theorem straight_ne (p q : EuclSphere n) (h : ‖p.val - q.val‖ ≤ 1 / 2) (t : I) :
    (1 - t.val) • p.val + t.val • q.val ≠ 0 := by
  intro he
  have e : p.val = t.val • (p.val - q.val) := by
    rw [smul_sub]
    rw [sub_smul, one_smul] at he
    apply sub_eq_zero.mp
    refine Eq.trans ?_ he
    abel
  have hl := congrArg norm e
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg t.prop.1,
    mem_sphere_zero_iff_norm.mp p.prop] at hl
  nlinarith [t.prop.1, t.prop.2]

/-- Deform into a pole, fixing its inverse image throughout. For a low sphere,
it suffices that the map already takes values near the pole. -/
theorem to_pole [NormalSpace (I × X)] (p : C(X, EuclSphere n)) (b : EuclSphere n)
    (h : CoveringDimLe (I × X) n ∨ ∀ x, ‖(p x).val - b.val‖ ≤ 1 / 2) :
    ∃ H : C(I × X, EuclSphere n), (∀ x, H (0, x) = p x) ∧ (∀ x, H (1, x) = b) ∧
      ∀ t x, p x = b → H (t, x) = b := by
  let v : C(I × X, V n) :=
    ⟨fun a ↦ (1 - a.1.val) • (p a.2).val + a.1.val • b.val, by fun_prop⟩
  obtain ⟨w, hw, hv⟩ : ∃ w : C(I × X, V n), (∀ x, w x ≠ 0) ∧
      ∀ x, ‖v x‖ = 1 → w x = v x := by
    rcases h with hd | h
    · exact avoid_zero hd v
    · exact ⟨v, fun a ↦ straight_ne _ _ (h a.2) a.1, fun _ _ ↦ rfl⟩
  let H : C(I × X, EuclSphere n) :=
    ⟨fun a ↦ ⟨‖w a‖⁻¹ • w a, mem_sphere_zero_iff_norm.mpr
      (by rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr (hw a))])⟩,
      ((w.continuous.norm.inv₀ (fun a ↦ norm_ne_zero_iff.mpr (hw a))).smul
        w.continuous).subtype_mk _⟩
  have eq (a : I × X) (q : EuclSphere n) (he : v a = q.val) : H a = q := by
    apply Subtype.ext
    change ‖w a‖⁻¹ • w a = _
    have hq := mem_sphere_zero_iff_norm.mp q.prop
    rw [hv _ (he ▸ hq), he, hq, inv_one, one_smul]
  refine ⟨H, fun x ↦ eq _ _ ?_, fun x ↦ eq _ _ ?_, fun t x he ↦ eq _ _ ?_⟩
  · simp [v]
  · simp [v]
  · simp [v, he, ← add_smul]

end TopologyByExample.IndependentProjection.Twin
