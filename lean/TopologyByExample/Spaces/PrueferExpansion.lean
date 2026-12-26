/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferAtlas

/-!
# Thickening interior sets without adding boundary limits

Perturb the coordinates x/y and 1/y by less than y. Along a sequence
tending to the boundary both errors go to zero, and the perturbation
therefore preserves the limit in every chart.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open Set Topology TopologicalSpace Filter

variable {A : Set ℝ}

/-- The perturbation neighbourhood at an interior centre. -/
def near (q : Upper) : Set Upper :=
  {p | |q.1 - p.1| < p.2.val ∧ |q.2.val⁻¹ - p.2.val⁻¹| < p.2.val}

private theorem isOpen_near (q : Upper) : IsOpen (near q) := by
  have hy : Continuous fun p : Upper ↦ p.2.val := continuous_subtypeVal.comp continuous_snd
  exact (isOpen_lt (continuous_const.sub continuous_fst).abs hy).inter
    (isOpen_lt (continuous_const.sub (hy.inv₀ fun p ↦
      (show 0 < p.2.val from p.2.property).ne')).abs hy)

private theorem tendsto_coords (a : A) (s : ℝ) (p : ℕ → Upper) :
    Tendsto (fun n ↦ sky A (p n)) atTop (𝓝 (edge a s)) ↔
      Tendsto (fun n ↦ (p n).1 - a.val / (p n).2.val) atTop (𝓝 s) ∧
      Tendsto (fun n ↦ (p n).2.val) atTop (𝓝 0) := by
  have he : Tendsto (fun n ↦ sky A (p n)) atTop (𝓝 (edge a s)) ↔
      Tendsto (fun n ↦ coords a (p n)) atTop (𝓝 (s, (⟨0, le_rfl⟩ : Ici (0 : ℝ)))) := by
    rw [(isOpenEmbedding_patch a).isEmbedding.tendsto_nhds_iff]
    simp only [Function.comp_def, patch_coords, patch_zero]
  rw [he]
  constructor
  · intro h
    have ht : Tendsto (fun n ↦ (coords a (p n)).2) atTop
        (𝓝 (⟨0, le_rfl⟩ : Ici (0 : ℝ))) := h.snd_nhds
    exact ⟨h.fst_nhds, IsEmbedding.subtypeVal.tendsto_nhds_iff.mp ht⟩
  rintro ⟨h, hy⟩
  exact h.prodMk_nhds (IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr hy)

private theorem tendsto_height (p q : ℕ → Upper) (h : ∀ n, p n ∈ near (q n))
    (hy : Tendsto (fun n ↦ (p n).2.val) atTop (𝓝 0)) :
    Tendsto (fun n ↦ (q n).2.val) atTop (𝓝 0) := by
  let e (n : ℕ) := (q n).2.val⁻¹ - (p n).2.val⁻¹
  have he : Tendsto e atTop (𝓝 0) :=
    squeeze_zero_norm (fun n ↦ by simpa [e] using (h n).2.le) hy
  have hd : Tendsto (fun n ↦ 1 + e n * (p n).2.val) atTop (𝓝 1) := by
    simpa using (he.mul hy).const_add 1
  have ht := hy.div hd one_ne_zero
  rw [zero_div] at ht
  apply ht.congr
  intro n
  have hp : 0 < (p n).2.val := (p n).2.property
  have hq : 0 < (q n).2.val := (q n).2.property
  have hden : 1 + e n * (p n).2.val = (p n).2.val / (q n).2.val := by
    simp only [e, sub_mul, inv_mul_cancel₀ hp.ne']
    ring
  simp only [Pi.div_apply, hden]
  field_simp

private theorem tendsto_centre {a : A} {s : ℝ} {p q : ℕ → Upper}
    (h : ∀ n, p n ∈ near (q n))
    (hp : Tendsto (fun n ↦ sky A (p n)) atTop (𝓝 (edge a s))) :
    Tendsto (fun n ↦ sky A (q n)) atTop (𝓝 (edge a s)) := by
  obtain ⟨hu, hy⟩ := (tendsto_coords a s p).mp hp
  have he : Tendsto (fun n ↦ (q n).2.val⁻¹ - (p n).2.val⁻¹) atTop (𝓝 0) :=
    squeeze_zero_norm (fun n ↦ by simpa using (h n).2.le) hy
  have hx : Tendsto (fun n ↦ (q n).1 - (p n).1) atTop (𝓝 0) :=
    squeeze_zero_norm (fun n ↦ by simpa using (h n).1.le) hy
  refine (tendsto_coords a s q).mpr ⟨?_, tendsto_height p q h hy⟩
  have ht := (hu.add hx).sub (he.const_mul a.val)
  rw [add_zero, mul_zero, sub_zero] at ht
  apply ht.congr
  intro n
  simp only [div_eq_mul_inv]
  ring

/-- Thicken the interior points of F in slope and reciprocal height. -/
def expansion (F : Set (Space A)) : Set (Space A) :=
  {x | ∃ p q : Upper, x = sky A p ∧ sky A q ∈ F ∧ p ∈ near q}

/-- The expanded set is open in the surface. -/
theorem isOpen_expansion (F : Set (Space A)) : IsOpen (expansion F) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨p, q, rfl, hq, hp⟩
  apply Filter.mem_of_superset (((isOpenEmbedding_sky A).isOpenMap _ (isOpen_near q)).mem_nhds
    (mem_image_of_mem _ hp))
  rintro _ ⟨p, hp, rfl⟩
  exact ⟨p, q, rfl, hq, hp⟩

/-- The expanded set contains all interior points of F. -/
theorem sky_mem_expansion {F : Set (Space A)} {p : Upper} (hp : sky A p ∈ F) :
    sky A p ∈ expansion F := by
  have h : 0 < p.2.val := p.2.property
  exact ⟨p, p, rfl, hp, by simp [near, h]⟩

/-- The closure of the expansion introduces no new boundary points. -/
theorem edge_mem_of_mem_closure_expansion {F : Set (Space A)} (hf : IsClosed F)
    {a : A} {s : ℝ} (h : edge a s ∈ closure (expansion F)) : edge a s ∈ F := by
  have := firstCountable A
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp h
  choose p q he hq hn using hu
  have hp : Tendsto (fun n ↦ sky A (p n)) atTop (𝓝 (edge a s)) :=
    ht.congr he
  exact hf.mem_of_tendsto (tendsto_centre hn hp) (Eventually.of_forall hq)

end TopologyByExample.Pruefer
