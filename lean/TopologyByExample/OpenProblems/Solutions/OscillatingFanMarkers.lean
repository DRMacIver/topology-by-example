/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.OscillatingFanRays
public import TopologyByExample.Theorems.MarkerRigidity
import Mathlib.Data.Set.Card

/-!
# Placing markers at prescribed points of a product

In a product with a marked tree, retain each marker's ends only over a single
prescribed point. Its attaching point remains in every copy. The ends are
intrinsically recognizable as the isolated points within quasicomponents.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.MarkerTree

namespace TopologyByExample.OpenProblems.Solutions.OscillatingFan

noncomputable section

variable {X : Type} [TopologicalSpace X]

private def Spot (x : X) : Prop :=
  ∃ O : Set X, IsOpen O ∧ x ∈ O ∧ ∀ y ∈ O, y ∈ qclass x → y = x

private theorem spot_map (h : X ≃ₜ X) {x : X} (hx : Spot x) : Spot (h x) := by
  obtain ⟨O, ho, hxo, hs⟩ := hx
  refine ⟨h '' O, h.isOpenMap _ ho, mem_image_of_mem _ hxo, ?_⟩
  rintro _ ⟨y, hy, rfl⟩ hq
  rw [← image_qclass, h.injective.mem_set_image] at hq
  exact congrArg h (hs y hy hq)

private def spots (x : X) := {y | y ∈ qclass x ∧ Spot y}

private theorem spots_map (h : X ≃ₜ X) (x : X) : h '' spots x = spots (h x) := by
  ext y
  obtain ⟨z, rfl⟩ := h.surjective y
  rw [h.injective.mem_set_image]
  simp only [spots, mem_ofPred, ← image_qclass, h.injective.mem_set_image]
  exact and_congr_right fun _ ↦ ⟨spot_map h, fun hz ↦ by simpa using spot_map h.symm hz⟩

private theorem map_qclass {Y : Type} [TopologicalSpace Y] {f : X → Y} (hf : Continuous f)
    {x y : X} (h : y ∈ qclass x) : f y ∈ qclass (f x) :=
  fun _ hu hx ↦ h _ (hu.preimage hf) hx

variable {V : Type} [NormedAddCommGroup V] {D : Data V} (M : Marking D)

/-- Index of a non-root piece of the tree. -/
public abbrev Branch := ℕ × List ℕ

private def node (i : Branch) := i.1 :: i.2

private theorem node_inj : Injective node := by
  rintro ⟨a, b⟩ ⟨c, d⟩ h
  simpa [node] using h

private def joint (D : Data V) (i : Branch) : D.carrier :=
  D.vecMap (node i) ⟨0, D.zero_mem _ _⟩

private theorem joint_mem (i : Branch) : joint D i ∈ M.M (node i) := by
  refine ⟨Data.passes_vec _ _, ?_⟩
  change D.vec (node i) 0 (node i) ∈ M.R _
  rw [Data.vec_apply_self]
  exact M.zero_mem_R _ _

private def tips (i : Branch) := M.M (node i) \ {joint D i}

private theorem tips_count (i : Branch) : (tips M i).ncard + 1 = M.m (node i) := by
  rw [tips, ncard_sdiff_singleton_of_mem (joint_mem M i), node, M.ncard_M]
  have := M.two_le i.1 i.2
  omega

private theorem fin_marker (i : Branch) : (M.M (node i)).Finite := by
  apply finite_of_ncard_pos
  rw [node, M.ncard_M]
  exact lt_of_lt_of_le (by decide) (M.two_le _ _)

private theorem tips_ne (i : Branch) : (tips M i).Nonempty := by
  apply (ncard_pos (show (tips M i).Finite from (fin_marker M i).sdiff)).mp
  have := tips_count M i
  have : 2 ≤ M.m (node i) := M.two_le _ _
  omega

private theorem tip_unique {w : D.carrier} {i j : Branch} (h : w ∈ tips M i)
    (h' : w ∈ tips M j) : i = j :=
  node_inj (M.eq_of_mem_M h.1 h'.1)

private theorem vec_tip {ν : List ℕ} {p : D.piece ν} {i : Branch}
    (h : D.vecMap ν p ∈ tips M i) : node i = ν := by
  by_cases hs : node i <:+ ν
  · by_contra hn
    obtain ⟨k, hk⟩ := Data.exists_cons_suffix hs hn
    have hp : D.Passes (D.vecMap ν p).val ν := Data.passes_vec _ _
    exact M.att_not_mem _ k ((hp.of_suffix hk).2 ▸ h.1.2)
  · exfalso
    apply h.2
    apply Subtype.ext
    rw [M.eq_vec_of_mem_M h.1]
    change D.vec (node i) (D.vec ν p.val (node i)) = D.vec (node i) 0
    rw [Data.vec_apply_of_not_suffix _ hs]

private def plain := {w : D.carrier | ∀ i, w ∉ tips M i}

private theorem joint_plain (i : Branch) : joint D i ∈ plain M := by
  intro j hj
  obtain rfl := node_inj (M.eq_of_mem_M hj.1 (joint_mem M i))
  exact hj.2 rfl

variable (c : Branch → X)

private def marked : Set (X × D.carrier) :=
  {p | ∀ i, p.2 ∈ tips M i → p.1 = c i}

private def sheet (i : Branch) (p : D.piece (node i)) : marked M c :=
  ⟨(c i, D.vecMap (node i) p), fun _ hj ↦ congrArg c (node_inj (vec_tip M hj)).symm⟩

private theorem sheet_cont (i : Branch) : Continuous (sheet M c i) :=
  (continuous_const.prodMk (D.continuous_vecMap _)).subtype_mk _

private def pr (x : marked M c) := x.val.2

private theorem pr_cont : Continuous (pr M c) := continuous_subtypeVal.snd

variable {M c}

private theorem tip_q {x y : marked M c} {i : Branch}
    (hx : x.val.2 ∈ tips M i) (hy : y.val.2 ∈ tips M i) : y ∈ qclass x := by
  have he (z : marked M c) (hz : z.val.2 ∈ tips M i) :
      sheet M c i (D.coordMap (node i) z.val.2) = z :=
    Subtype.ext (Prod.ext (z.property i hz).symm
      (Subtype.ext (M.eq_vec_of_mem_M hz.1).symm))
  intro U hu hxU
  have h := M.insep (node i) (D.coordMap _ x.val.2) (D.coordMap _ y.val.2)
    hx.1.2 hy.1.2 _ (hu.preimage (sheet_cont M c i)) (by simpa [he x hx] using hxU)
  simpa [he y hy] using h

private theorem tip_spot {x : marked M c} {i : Branch} (hx : x.val.2 ∈ tips M i) : Spot x := by
  let U := M.M (node i) \ {x.val.2}
  have hc : IsClosed U := ((fin_marker M i).sdiff).isClosed
  refine ⟨pr M c ⁻¹' Uᶜ, hc.isOpen_compl.preimage (pr_cont M c), fun h ↦ h.2 rfl,
    fun y hy hq ↦ ?_⟩
  have h := map_qclass (pr_cont M c) hq
  change y.val.2 ∈ qclass x.val.2 at h
  rw [M.qclass_eq_marker hx.1] at h
  have he : y.val.2 = x.val.2 := by_contra fun hn ↦ hy ⟨h, hn⟩
  exact Subtype.ext (Prod.ext ((y.property i (he.symm ▸ hx)).trans
    (x.property i hx).symm) he)

private theorem spot_tip (hc : CrowdedQuasicomponents X) {x : marked M c} (hx : Spot x) :
    ∃ i, x.val.2 ∈ tips M i := by
  by_contra! hn
  let f (a : X) : marked M c := ⟨(a, x.val.2), fun i hi ↦ (hn i hi).elim⟩
  have hf : Continuous f := (continuous_id.prodMk continuous_const).subtype_mk _
  obtain ⟨U, hu, hm, hi⟩ := hx
  obtain ⟨a, ha, hau, haq⟩ := hc x.val.1 (f ⁻¹' U) (hu.preimage hf) hm
  exact ha (congrArg (fun z : marked M c ↦ z.val.1) (hi _ hau (map_qclass hf haq)))

private theorem spots_size (hc : CrowdedQuasicomponents X) {x : marked M c}
    {i : Branch} (hx : x.val.2 ∈ tips M i) : (spots x).ncard + 1 = M.m (node i) := by
  have he : pr M c '' spots x = tips M i := by
    ext w
    constructor
    · rintro ⟨y, ⟨hy, hs⟩, rfl⟩
      obtain ⟨j, hj⟩ := spot_tip hc hs
      have h := map_qclass (pr_cont M c) hy
      change y.val.2 ∈ qclass x.val.2 at h
      rw [M.qclass_eq_marker hx.1] at h
      obtain rfl := node_inj (M.eq_of_mem_M h hj.1)
      exact hj
    · intro h
      let y : marked M c := ⟨(c i, w), fun j hj ↦ congrArg c (tip_unique M h hj)⟩
      exact ⟨y, ⟨tip_q hx (y := y) h, tip_spot (x := y) h⟩, rfl⟩
  have hi : InjOn (pr M c) (spots x) := by
    intro y hy z hz h
    obtain ⟨j, hj⟩ := spot_tip hc hy.2
    change y.val.2 = z.val.2 at h
    exact Subtype.ext (Prod.ext ((y.property j hj).trans (z.property j (h ▸ hj)).symm) h)
  rw [← hi.ncard_image, he, tips_count]

private theorem map_tip (hc : CrowdedQuasicomponents X) (g : marked M c ≃ₜ marked M c)
    {x : marked M c} {i : Branch} (hx : x.val.2 ∈ tips M i) : (g x).val.2 ∈ tips M i := by
  obtain ⟨j, hj⟩ := spot_tip hc (spot_map g (tip_spot hx))
  have he : M.m (node j) = M.m (node i) := by
    rw [← spots_size hc hj, ← spots_size hc hx, ← spots_map,
      ncard_image_of_injective _ g.injective]
  obtain rfl : j = i := node_inj (M.m_injective _ _ _ _ he)
  exact hj

end

end TopologyByExample.OpenProblems.Solutions.OscillatingFan
