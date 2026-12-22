/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoTelescope
public import TopologyByExample.Spaces.SeparableExtension.Semi
import all TopologyByExample.Spaces.DyadicTelescope.Base
import TopologyByExample.Spaces.CWGDegreeSphere

/-!
# A pointed contraction at the foot of the dyadic telescope

The first half-cylinder embeds by compactness. On the part avoiding the
antipode of the south pole we contract the height to zero and use
stereographic coordinates to contract the sphere, fixing the basepoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PseudoTelescope

open DyadicTelescope

private abbrev Half := {t : I // t.val ≤ 1 / 2}

private noncomputable def cylinder (z : Half × S) : DyadicTelescope.Space :=
  pt 0 z.1.val z.2

private theorem cylinder_embedding : IsEmbedding cylinder := by
  have : CompactSpace Half := isCompact_iff_compactSpace.mp
    (isClosed_le continuous_subtypeVal continuous_const).isCompact
  have hc : Continuous cylinder := (continuous_pt 0).comp
    ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
  have hn (t : Half) : t.val ≠ 1 := by
    intro he
    have h := t.property
    rw [he, Icc.coe_one] at h
    norm_num at h
  refine (hc.isClosedEmbedding ?_).isEmbedding
  rintro ⟨s, x⟩ ⟨t, y⟩ he
  obtain ⟨-, hst, hxy⟩ := inside (m := 0) (n := 0) (x := x) (y := y) (hn s) (hn t) he
  exact Prod.ext (Subtype.ext hst) hxy

private theorem cylinder_mem : range cylinder ∈ 𝓝 base := by
  have hb : height base < 1 / 2 := by simp [base]
  refine Filter.mem_of_superset
    ((isOpen_lt height.continuous continuous_const).mem_nhds hb) ?_
  intro z hz
  obtain ⟨⟨m, t, x⟩, rfl⟩ := surjective_proj z
  change (m : ℝ) + t.val < 1 / 2 at hz
  have hm : m < 1 := by exact_mod_cast (show (m : ℝ) < 1 by linarith [t.property.1])
  have : m = 0 := Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ hm)
  subst m
  exact ⟨(⟨t, by simpa using hz.le⟩, x), rfl⟩

/-- A neighbourhood of the south pole on the initial sphere contracts to
that point in the telescope while keeping it fixed. -/
theorem pointed : ∃ V ∈ 𝓝 base, ∃ H : C(I × V, DyadicTelescope.Space),
    (∀ v, H (0, v) = v.val) ∧ (∀ v, H (1, v) = base) ∧
    ∀ (t : I) (v : V), v.val = base → H (t, v) = base := by
  let p := CWManifolds.euclSphereSouthPole 5
  let a : Half × S := (⟨0, by norm_num⟩, p)
  let U : Set S := {-p}ᶜ
  have hp : p ∈ U := CWGDegree.unit_ne_neg p
  let V := cylinder '' (Prod.snd ⁻¹' U)
  have hv : V ∈ 𝓝 base := by
    change V ∈ 𝓝 (cylinder a)
    rw [← cylinder_embedding.isInducing.map_nhds_of_mem a cylinder_mem]
    exact Filter.image_mem_map
      ((isClosed_singleton.isOpen_compl.preimage continuous_snd).mem_nhds hp)
  let g (v : V) := v.property.choose
  have hg (v : V) : cylinder (g v) = v.val := v.property.choose_spec.2
  have cg : Continuous g := by
    rw [cylinder_embedding.isInducing.continuous_iff, show cylinder ∘ g = Subtype.val from
      funext hg]
    exact continuous_subtypeVal
  let s (v : V) : U := ⟨(g v).2, v.property.choose_spec.1⟩
  have cs : Continuous s := cg.snd.subtype_mk _
  let k := CWGDegree.punctured (-p) p hp
  let H : C(I × V, DyadicTelescope.Space) := {
    toFun z := pt 0 (σ z.1 * (g z.2).1.val) (k.map (σ z.1, s z.2)).val
    continuous_toFun := by
      refine (continuous_pt 0).comp (f := fun z : I × V ↦
        (σ z.1 * (g z.2).1.val, (k.map (σ z.1, s z.2)).val)) ?_
      fun_prop }
  refine ⟨V, hv, H, fun v ↦ ?_, fun v ↦ ?_, fun t v he ↦ ?_⟩
  · change pt 0 (σ 0 * (g v).1.val) (k.map (σ 0, s v)).val = v.val
    rw [unitInterval.symm_zero, one_mul, k.finish]
    exact hg v
  · change pt 0 (σ 1 * (g v).1.val) (k.map (σ 1, s v)).val = base
    rw [unitInterval.symm_one, zero_mul, k.start]
    rfl
  · have hga : g v = a := cylinder_embedding.injective ((hg v).trans he)
    have hs : s v = ⟨p, hp⟩ := Subtype.ext (congrArg Prod.snd hga)
    change pt 0 (σ t * (g v).1.val) (k.map (σ t, s v)).val = base
    rw [hga, hs, k.fixed, show a.1.val = 0 from rfl, mul_zero]
    rfl

/-- Local contractions can be chosen to keep the common specialisation fixed. -/
theorem semi : LocalHomotopy.SemiContractible Space := by
  have := DyadicTelescope.pathConnected
  exact SeparableExtension.semi base DyadicTelescope.semi pointed

end TopologyByExample.PseudoTelescope
