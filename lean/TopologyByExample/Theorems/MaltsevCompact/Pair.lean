/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Bidisk
public import TopologyByExample.Theorems.MaltsevCompact.Labels

/-!
# Pairing cyclic actions on three-spheres

Pull the bidisk map back on a fundamental pair of labelled disks and
extend to all pairs by equivariance. Independence of the label choices
on each boundary face gives a continuous map on the original spheres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

namespace Labels

variable {m : ℕ} (B : Labels (m * m))

private def phase (x : Q) (a : Circle) : Disk := rim a⁻¹ * B.coord x

private theorem cont_phase :
    Continuous (fun q : Q × Circle ↦ B.phase q.1 q.2) :=
  (continuous_rim.comp continuous_snd.inv).mul (B.coord.continuous.comp continuous_fst)

private theorem phase_change {x : Q} {a b : Circle} (ha : (x, a) ∈ B.graph)
    (hb : (x, b) ∈ B.graph) {f : Disk → Q}
    (hf : ∀ u : Circle, u ^ (m * m) = 1 → ∀ z ∈ range rim,
      f (rim u * z) = scalar (u ^ m) * f z) :
    scalar (b ^ m) * f (B.phase x b) = scalar (a ^ m) * f (B.phase x a) := by
  by_cases h : a = b
  · rw [h]
  have ht : B.phase x a ∈ range rim := by
    obtain ⟨u, hu⟩ := B.unique ha hb h
    exact ⟨a⁻¹ * u, by rw [map_mul, hu]; rfl⟩
  have he := hf (b⁻¹ * a) (by rw [mul_pow, inv_pow, B.root hb, B.root ha, inv_one, one_mul])
    _ ht
  have e : rim (b⁻¹ * a) * B.phase x a = B.phase x b := by
    unfold phase
    rw [← mul_assoc, ← map_mul, mul_inv_cancel_right]
  rw [e] at he
  rw [he, ← mul_assoc, ← map_mul, ← mul_pow, mul_inv_cancel_left]

private def value (F : C(Disk × Disk, Q)) (x : Q) (a : Circle) (y : Q) (b : Circle) : Q :=
  scalar (a ^ m * b ^ m) * F (B.phase x a, B.phase y b)

private theorem cont_value (F : C(Disk × Disk, Q)) :
    Continuous (fun q : (Q × Circle) × (Q × Circle) ↦ B.value F q.1.1 q.1.2 q.2.1 q.2.2) :=
  (continuous_scalar.comp ((continuous_fst.snd.pow m).mul (continuous_snd.snd.pow m))).mul
    (F.continuous.comp ((B.cont_phase.comp continuous_fst).prodMk
      (B.cont_phase.comp continuous_snd)))

private theorem descends (F : C(Disk × Disk, Q))
    (hF : ∀ u : Circle, u ^ (m * m) = 1 →
      (∀ z ∈ range rim, ∀ w : Disk, F (rim u * z, w) = scalar (u ^ m) * F (z, w)) ∧
      ∀ w ∈ range rim, ∀ z : Disk, F (z, rim u * w) = scalar (u ^ m) * F (z, w)) :
    ∃ f : C(Q × Q, Q), ∀ (x : Q) (a : Circle), (x, a) ∈ B.graph →
      ∀ (y : Q) (b : Circle), (y, b) ∈ B.graph → f (x, y) = B.value F x a y b := by
  choose l hl using B.exists_label
  let f := fun q : Q × Q ↦ B.value F q.1 (l q.1) q.2 (l q.2)
  have eq (x : Q) (a : Circle) (ha : (x, a) ∈ B.graph) (y : Q) (b : Circle)
      (hb : (y, b) ∈ B.graph) : f (x, y) = B.value F x a y b := by
    have ex := B.phase_change ha (hl x) (f := fun z ↦ F (z, B.phase y (l y)))
      (fun u hu z hz ↦ (hF u hu).1 _ hz _)
    have ey := B.phase_change hb (hl y) (f := fun w ↦ F (B.phase x a, w))
      (fun u hu w hw ↦ (hF u hu).2 _ hw _)
    change B.value F x (l x) y (l y) = _
    unfold value
    rw [mul_comm (l x ^ m), map_mul, mul_assoc, ex, ← mul_assoc, ← map_mul, mul_comm,
      map_mul, mul_assoc, ey, ← mul_assoc, ← map_mul]
  have := compact_Q
  have : CompactSpace B.graph := isCompact_iff_compactSpace.mp B.closed.isCompact
  let π : B.graph × B.graph → Q × Q := fun q ↦ (q.1.val.1, q.2.val.1)
  have hπ : IsQuotientMap π := .of_surjective_continuous
    (fun q ↦ ⟨(⟨_, hl q.1⟩, ⟨_, hl q.2⟩), rfl⟩)
    (continuous_fst.subtypeVal.fst.prodMk continuous_snd.subtypeVal.fst)
  have hc : Continuous f := hπ.continuous_iff.mpr
    (((B.cont_value F).comp (continuous_fst.subtypeVal.prodMk continuous_snd.subtypeVal)).congr
      (fun q ↦ (eq _ _ q.1.property _ _ q.2.property).symm))
  exact ⟨⟨f, hc⟩, eq⟩

private theorem phase_rotate {u : Circle} (hu : u ^ (m * m * (m * m) * (m * m)) = 1)
    (x : Q) (a : Circle) :
    B.phase (scalar u * x) (u ^ (m * m * (m * m)) * a) = B.phase x a := by
  unfold phase
  rw [(B.transform u hu x).1, ← mul_assoc, ← map_mul, mul_inv_rev, inv_mul_cancel_right]

end Labels

/-- The order of the larger cyclic group needed to realize the pairing. -/
def next (m : ℕ) : ℕ := m * m * (m * m) * (m * m)

/-- The power map from the larger cyclic group to the smaller one. -/
def reduce (m : ℕ) (u : Circle) : Circle := (u ^ (m * m * (m * m))) ^ m

/-- An equivariant pairing of spheres after passing to a larger cyclic group. -/
theorem pairing {m : ℕ} (hm : 0 < m) :
    ∃ f : C(Q × Q, Q), ∀ (u v : Circle), u ^ next m = 1 → v ^ next m = 1 →
      ∀ x y, f (scalar u * x, scalar v * y) =
        scalar (reduce m u * reduce m v) * f (x, y) := by
  obtain ⟨B⟩ := Labels.nonempty (Nat.mul_pos hm hm)
  obtain ⟨F, hF⟩ := bidisk m
  obtain ⟨f, hf⟩ := B.descends F hF
  refine ⟨f, fun u v hu hv x y ↦ ?_⟩
  obtain ⟨a, ha⟩ := B.exists_label x
  obtain ⟨b, hb⟩ := B.exists_label y
  rw [hf _ _ ((B.transform u hu x).2 a ha) _ _ ((B.transform v hv y).2 b hb), hf x a ha y b hb]
  unfold Labels.value reduce
  rw [B.phase_rotate hu, B.phase_rotate hv, mul_pow, mul_pow, mul_mul_mul_comm,
    map_mul scalar (_ * _) (_ * _), mul_assoc (scalar _)]

end TopologyByExample.MaltsevCompact
