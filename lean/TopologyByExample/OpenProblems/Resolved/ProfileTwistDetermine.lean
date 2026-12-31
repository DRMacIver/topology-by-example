/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileTwistDual
import Mathlib.Tactic

/-!
# The twisted group is determined

Convergence of restrictions eventually forces exact agreement on the
horizontal generator. Then compact-open convergence reduces to pointwise
convergence at a single translated vertical generator, since the vertical
integer has finite image on each compactum.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.TwistedDetermination


namespace Parameters

variable (p : Parameters)

theorem ratio (χ ψ : CharDual p.G) (he : ψ.val p.x = χ.val p.x)
    (a b d : ℤ) :
    ψ.val (p.x ^ a * p.y ^ b) = χ.val (p.x ^ a * p.y ^ b) *
      (ψ.val (p.x ^ d * p.y) / χ.val (p.x ^ d * p.y)) ^ b := by
  rw [ψ.property, χ.property, ψ.property, χ.property, char_pow, char_pow, char_pow,
    char_pow, char_pow, char_pow, he, mul_div_mul_left_eq_div, div_zpow]
  rw [mul_assoc, mul_div_cancel]

theorem reflects_convergence {D : Subgroup p.G} (hd : Dense (D : Set p.G))
    {I : Type} {l : Filter I} {f : I → CharDual p.G} {χ : CharDual p.G}
    (ht : Tendsto (rest D ∘ f) l (𝓝 (rest D χ))) : Tendsto f l (𝓝 χ) := by
  obtain ⟨d, hy⟩ := p.lift_y hd
  let w := p.x ^ d * p.y
  have he : Tendsto (fun i => (f i).val w) l (𝓝 (χ.val w)) :=
    ((eval_continuous (⟨w,hy⟩ : D)).tendsto _).comp ht
  have hq : Tendsto (fun i => (f i).val w / χ.val w) l (𝓝 1) := by
    simpa using he.div' (tendsto_const_nhds (x := χ.val w))
  have hi : IsInducing (Subtype.val : CharDual p.G → C(p.G,Circle)) := ⟨rfl⟩
  apply hi.tendsto_nhds_iff.mpr
  rw [ContinuousMap.tendsto_nhds_compactOpen]
  intro K hk U hu h
  obtain ⟨V, hv, hv'⟩ := compact_open_separated_mul_right (hk.image χ.val.continuous) hu
    h.image_subset
  have hfin := (p.large_finite hk).preimage p.P_injective.injOn
  have hpow : ∀ᶠ i in l, ∀ b ∈ (fun n : ℤ => n • p.P) ⁻¹' (p.large '' K),
      ((f i).val w / χ.val w) ^ b ∈ V :=
    (eventually_all_finite hfin).mpr fun b _ =>
      (hq.zpow b) (by simpa using hv)
  filter_upwards [p.eventually_x hd ht, hpow] with i hi hi'
  intro z hz
  obtain ⟨a,b,rfl⟩ := p.rep z
  have hb : b • p.P ∈ p.large '' K := ⟨_, hz, p.large_rep a b⟩
  change (f i).val _ ∈ U
  rw [p.ratio χ _ hi a b d]
  exact hv' ⟨_, mem_image_of_mem _ hz, _, hi' b hb, rfl⟩

/-- Every dense subgroup determines the twisted group. -/
public theorem determined : IsDeterminedAbelianGroup p.G := by
  have : T2Space p.K := inferInstanceAs (T2Space (A × p.B))
  refine ⟨inferInstance, inferInstance, fun D hd => ?_⟩
  let e := Equiv.ofBijective (rest D) (rest_bijective hd)
  have hc : Continuous e.symm := by
    rw [continuous_iff_continuousAt]
    intro ψ
    change Tendsto _ _ _
    apply p.reflects_convergence hd
    change Tendsto (e ∘ e.symm) _ (𝓝 (e (e.symm ψ)))
    simpa using (tendsto_id (x := 𝓝 ψ))
  have he : IsOpenMap (rest D) := IsOpenMap.of_inverse hc e.apply_symm_apply
    e.symm_apply_apply
  exact ⟨rest_bijective hd, continuous_pull D.subtype continuous_subtypeVal, he⟩

end Parameters

end TopologyByExample.OpenProblems.Resolved.TwistedDetermination
