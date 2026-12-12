/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0898.Essential
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# The closed-graph criterion for minimality in a compact group

`minimal_of_essential`: a dense essential subgroup of a compact Hausdorff group is minimal (the
converse is `essential_of_minimal`). Given a coarser Hausdorff group topology, the closure of
the graph of the identity map in `H × K` meets `{1} × K` in a closed normal subgroup which misses
`G`, hence is trivial; so the inverse map has closed graph into the compact space `K` and is
continuous.

`minimal_square_of_compact_subgroups` combines this with `square_essential`.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and adapted by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0898

private theorem inverse_continuous {K H : Type} [Group K] [TopologicalSpace K]
    [IsTopologicalGroup K] [CompactSpace K] [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [T2Space H] (G : Subgroup K) (hd : Dense (G : Set K))
    (ess : Essential G) (f : G →* H) (hf : Continuous f) (bij : Bijective f) :
    Continuous (fun h ↦ ((Equiv.ofBijective f bij).symm h).val) := by
  let p := f.prod G.subtype
  let R := p.range.topologicalClosure
  let N := R.comap (MonoidHom.inr H K)
  have rc : IsClosed (R : Set (H × K)) := p.range.isClosed_topologicalClosure
  have nc : IsClosed (N : Set K) := rc.preimage (continuous_const.prodMk continuous_id)
  have normal : N.Normal := by
    constructor
    intro n hn k
    let S := {k : K | k * n * k⁻¹ ∈ N}
    have hs : IsClosed S := nc.preimage ((continuous_id.mul continuous_const).mul continuous_id.inv)
    apply closure_minimal (s := (G : Set K)) (t := S) _ hs (hd k)
    intro a ha
    let z : G := ⟨a, ha⟩
    have mem := p.range.le_topologicalClosure (show p z ∈ p.range from ⟨z, rfl⟩)
    have conj := R.mul_mem (R.mul_mem mem hn) (R.inv_mem mem)
    change (f z * 1 * (f z)⁻¹, a * n * a⁻¹) ∈ R at conj
    change (1, a * n * a⁻¹) ∈ R
    simpa using conj
  have onG (g : G) : g.val ∈ N → g = 1 := by
    intro hg
    let q (w : H × G) := (w.1, w.2.val)
    have indu : IsInducing q := IsInducing.id.prodMap (show IsInducing G.subtype from ⟨rfl⟩)
    let S := {w : H × G | w.1 = f w.2}
    have hs : IsClosed S := isClosed_eq continuous_fst (hf.comp continuous_snd)
    have img : q '' S = (p.range : Set (H × K)) := by
      ext y
      constructor
      · rintro ⟨⟨u, z⟩, hz, rfl⟩
        exact ⟨z, Prod.ext hz.symm rfl⟩
      · rintro ⟨z, rfl⟩
        exact ⟨(f z, z), rfl, rfl⟩
    have h : (1, g) ∈ closure S := by
      rw [indu.closure_eq_preimage_closure_image, img]
      exact hg
    rw [hs.closure_eq] at h
    exact bij.1 (h.symm.trans (map_one f).symm)
  have trivial : N = ⊥ := by
    by_contra ne
    obtain ⟨k, hk, hg, hne⟩ := ess N normal nc ne
    exact hne (congrArg Subtype.val (onG ⟨k, hg⟩ hk))
  let inv (h : H) := ((Equiv.ofBijective f bij).symm h).val
  apply continuous_of_isClosed_graph
  have eqn : inv.graph = (R : Set (H × K)) := by
    ext w
    obtain ⟨h, k⟩ := w
    obtain ⟨z, rfl⟩ := bij.2 h
    have iz : inv (f z) = z.val :=
      congrArg Subtype.val ((Equiv.ofBijective f bij).symm_apply_apply z)
    have mem : (f z, z.val) ∈ R := p.range.le_topologicalClosure ⟨z, rfl⟩
    change inv (f z) = k ↔ (f z, k) ∈ R
    rw [iz]
    constructor
    · rintro rfl
      exact mem
    · intro h
      have m := R.mul_mem (R.inv_mem mem) h
      change ((f z)⁻¹ * f z, z.val⁻¹ * k) ∈ R at m
      rw [inv_mul_cancel] at m
      have mn : z.val⁻¹ * k ∈ N := m
      rw [trivial, Subgroup.mem_bot] at mn
      exact (inv_mul_eq_one.mp mn)
  exact eqn ▸ rc

/-- A dense essential subgroup of a compact Hausdorff group is minimal. -/
theorem minimal_of_essential {K : Type} [Group K] [TopologicalSpace K] [T2Space K]
    [IsTopologicalGroup K] [CompactSpace K] (G : Subgroup K) (hd : Dense (G : Set K))
    (ess : Essential G) : IsMinimalGroup G := by
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro t hle hg ht
  have back := @inverse_continuous K G _ _ _ _ _ t hg ht G hd ess (MonoidHom.id G)
    (continuous_id_iff_le.mpr hle) bijective_id
  have h : @Continuous G K t _ Subtype.val := back.congr fun x ↦
    congrArg Subtype.val ((Equiv.ofBijective (MonoidHom.id G) bijective_id).symm_apply_apply x)
  exact le_antisymm (continuous_iff_le_induced.mp h) hle

/-- The subgroup square is minimal under the compact subgroup condition on the center
of the completion squared. -/
theorem minimal_square_of_compact_subgroups {K : Type} [Group K] [TopologicalSpace K]
    [T2Space K] [IsTopologicalGroup K] [CompactSpace K] (G : Subgroup K)
    (hd : Dense (G : Set K)) (minG : IsMinimalGroup G) (hcc : IsCountablyCompact (G : Set K))
    (small : ∀ N : Subgroup (K × K), IsClosed (N : Set (K × K)) →
      N ≤ Subgroup.center (K × K) → N ≠ ⊥ → ∃ C : Subgroup (K × K), C ≤ N ∧ C ≠ ⊥ ∧
        IsCompact (C : Set (K × K)) ∧ FirstCountableTopology C) :
    IsMinimalGroup (G.prod G) :=
  minimal_of_essential _ (hd.prod hd)
    (square_essential G (essential_of_minimal G hd minG) hcc small)

end TopologyByExample.OpenProblems.Solutions.TbeOp0898
