/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.CubeLimit
public import TopologyByExample.Theorems.Banach.Slab

/-!
# The Hilbert cube from a compact convex set with independent coordinates

For each finite projection use the cylinder lemma on the next projection,
and then pass to the limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Banach.CubeLimit

private def split (T : Type*) [TopologicalSpace T] (n : ℕ) :
    (Fin (n + 1) → T) ≃ₜ ((Fin n → T) × T) where
  toEquiv := (Fin.snocEquiv (fun _ : Fin (n + 1) ↦ T)).symm.trans (Equiv.prodComm ..)
  continuous_toFun := (continuous_pi fun i : Fin n ↦ continuous_apply i.castSucc).prodMk
    (continuous_apply (Fin.last n))
  continuous_invFun := continuous_fst.finSnoc (A := fun _ : Fin (n + 1) ↦ T) continuous_snd

private def splitLinear (n : ℕ) : (Fin (n + 1) → ℝ) →ₗ[ℝ] ((Fin n → ℝ) × ℝ) where
  toFun := split ℝ n
  map_add' := fun _ _ ↦ rfl
  map_smul' := fun _ _ ↦ rfl

private theorem step {K : Set (ℕ → ℝ)} (hk : IsCompact K) (hc : Convex ℝ K)
    (hn : ∀ n, base K n ∈ 𝓝 0) (n : ℕ) (e : Chart K n) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : Chart K (n + 1), ∀ x : ℕ → unitInterval,
      dist (fun i : Fin n ↦ (g (head (n + 1) x)).val i.castSucc) (e (head n x)).val < ε := by
  let A := base K (n + 1)
  let B := split ℝ n '' A
  have hk' : IsCompact B :=
    (hk.image (continuous_head (n + 1))).image (split ℝ n).continuous
  let p : (ℕ → ℝ) →ₗ[ℝ] (Fin (n + 1) → ℝ) :=
    { toFun := head (n + 1)
      map_add' := fun _ _ ↦ rfl
      map_smul' := fun _ _ ↦ rfl }
  have hc' : Convex ℝ B := (hc.linear_image p).linear_image (splitLinear n)
  have h₀ : B ∈ 𝓝 0 := (split ℝ n).isOpenMap.image_mem_nhds (hn (n + 1))
  have hB : base K n = Prod.fst '' B := by
    unfold B A base
    rw [image_image, image_image]
    rfl
  obtain ⟨f, hf⟩ := exists_slab_homeomorph hk' hc' h₀ hε
  let b := (split ℝ n).image A
  let c := ((split unitInterval n).trans
    ((e.trans (.setCongr hB)).prodCongr (.refl unitInterval))).trans f
  refine ⟨c.trans b.symm, fun x ↦ ?_⟩
  have he (z : B) : (fun i : Fin n ↦ (b.symm z).val i.castSucc) = z.val.1 :=
    congrArg (fun a : B ↦ a.val.1) (b.apply_symm_apply z)
  rw [Homeomorph.trans_apply, he]
  exact hf _

/-- Keller's theorem for a compact convex set whose finite coordinate
projections all have zero in their interiors. -/
theorem convex_homeomorph {K : Set (ℕ → ℝ)} (hk : IsCompact K) (hc : Convex ℝ K)
    (hn : ∀ n, base K n ∈ 𝓝 0) : Nonempty (K ≃ₜ (ℕ → unitInterval)) := by
  obtain ⟨x, hx, -⟩ := mem_of_mem_nhds (hn 0)
  exact homeomorph hk ⟨x, hx⟩ (step hk hc hn)

end TopologyByExample.Banach.CubeLimit
