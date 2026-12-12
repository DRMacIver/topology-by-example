/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Sequences

/-!
# Essentiality of the square in a compact group

Let `G` be a subgroup of a compact Hausdorff group `K`. Call `G` *essential* if it meets every
nontrivial closed normal subgroup of `K` nontrivially (`Essential`). `square_essential`: if `G`
is essential and countably compact, and every nontrivial closed central subgroup of `K × K`
contains a nontrivial compact first-countable subgroup, then `G × G` is essential in `K × K`.

A closed normal subgroup `N` of `K × K` meeting a coordinate axis nontrivially meets `G × G` by
essentiality of `G`. Otherwise `N` is central and both projections are injective on `N`. Take a
nontrivial compact first-countable subgroup `C` of `N`; essentiality of `G` gives an element of
`C` with first coordinate in `G` other than `1`. The elements of `C` with first coordinate in
`G` form a closed subgroup of `C` (a countably compact set has sequentially closed preimages),
and essentiality of `G` applied to its second projection finishes the proof.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and adapted by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0898

/-- A subgroup of a compact group is essential if it meets each nontrivial closed
normal subgroup nontrivially. -/
def Essential {K : Type} [Group K] [TopologicalSpace K] (G : Subgroup K) : Prop :=
  ∀ N : Subgroup K, N.Normal → IsClosed (N : Set K) → N ≠ ⊥ → ∃ x ∈ N, x ∈ G ∧ x ≠ 1

private theorem preimage_closed {C K : Type} [TopologicalSpace C] [SequentialSpace C]
    [TopologicalSpace K] [T2Space K] {B : Set K} (hb : IsCountablyCompact B)
    {f : C → K} (hf : Continuous f) : IsClosed (f ⁻¹' B) := by
  apply IsSeqClosed.isClosed
  intro v c hv hc
  obtain ⟨k, hk, hl⟩ := hb.seq_clusterPt (f ∘ v) (.of_forall hv)
  have eqn : k = f c := eq_of_nhds_neBot
    (ClusterPt.mono hl (hf.continuousAt.tendsto.comp hc)).neBot
  change f c ∈ B
  rwa [← eqn]

private theorem nonbot {K : Type} [Group K] {N : Subgroup K} {x : K} (hx : x ∈ N)
    (hn : x ≠ 1) : N ≠ ⊥ := fun eqn ↦ hn (Subgroup.mem_bot.mp (eqn ▸ hx))

private theorem meet_graph {K : Type} [Group K] [TopologicalSpace K] [T2Space K]
    (G : Subgroup K) (essential : Essential G) (count : IsCountablyCompact (G : Set K))
    (C : Subgroup (K × K)) (hc : IsCompact (C : Set (K × K))) [FirstCountableTopology C]
    (hn : C ≠ ⊥) (central : C ≤ Subgroup.center (K × K))
    (left : ∀ x : C, x.val.1 = 1 → x = 1) (right : ∀ x : C, x.val.2 = 1 → x = 1) :
    ∃ x ∈ C, x ∈ G.prod G ∧ x ≠ 1 := by
  let f := (MonoidHom.fst K K).comp C.subtype
  let g := (MonoidHom.snd K K).comp C.subtype
  have hf : Continuous f := continuous_fst.comp continuous_subtypeVal
  have hg : Continuous g := continuous_snd.comp continuous_subtypeVal
  have first (x : C) : f x ∈ Subgroup.center K := by
    apply Subgroup.mem_center_iff.mpr
    intro z
    exact congrArg Prod.fst (Subgroup.mem_center_iff.mp (central x.property) (z, 1))
  have second (x : C) : g x ∈ Subgroup.center K := by
    apply Subgroup.mem_center_iff.mpr
    intro z
    exact congrArg Prod.snd (Subgroup.mem_center_iff.mp (central x.property) (1, z))
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have range_normal : f.range.Normal := Subgroup.normal_of_le_center (by
    rintro _ ⟨x, rfl⟩
    exact first x)
  have ex : ∃ x ∈ C, x ≠ 1 := by
    by_contra! h
    exact hn (eq_bot_iff.mpr (fun x hx ↦ Subgroup.mem_bot.mpr (h x hx)))
  obtain ⟨x, hxc, hxn⟩ := ex
  let c : C := ⟨x, hxc⟩
  have hfx : f c ≠ 1 := fun h ↦ hxn (congrArg Subtype.val (left c h))
  obtain ⟨y, ⟨u, hu⟩, hy, hyn⟩ := essential f.range range_normal
    (isCompact_range hf).isClosed (nonbot (show f c ∈ f.range from ⟨c, rfl⟩) hfx)
  let B := G.comap f
  have ub : u ∈ B := (show f u ∈ G by rwa [hu])
  have gu : g u ≠ 1 := fun h ↦ hyn (hu ▸ (right u h ▸ map_one f))
  have bc : IsClosed (B : Set C) := preimage_closed count hf
  have bn : (B.map g).Normal := Subgroup.normal_of_le_center (by
    rintro _ ⟨z, _, rfl⟩
    exact second z)
  obtain ⟨v, ⟨z, hz, hv⟩, hG, hvn⟩ := essential (B.map g) bn (bc.isCompact.image hg).isClosed
    (nonbot (Subgroup.mem_map_of_mem g ub) gu)
  exact ⟨z.val, z.property, ⟨hz, (show g z ∈ G by rwa [hv])⟩,
    fun he ↦ hvn (hv ▸ congrArg Prod.snd he)⟩

/-- If every nontrivial closed central subgroup of `K × K` contains a nontrivial compact
first-countable subgroup, a countably compact essential subgroup of `K` has essential square. -/
theorem square_essential {K : Type} [Group K] [TopologicalSpace K]
    [T2Space K] (G : Subgroup K) (hG : Essential G)
    (hcc : IsCountablyCompact (G : Set K))
    (small : ∀ N : Subgroup (K × K), IsClosed (N : Set (K × K)) →
      N ≤ Subgroup.center (K × K) → N ≠ ⊥ → ∃ C : Subgroup (K × K), C ≤ N ∧ C ≠ ⊥ ∧
        IsCompact (C : Set (K × K)) ∧ FirstCountableTopology C) :
    Essential (G.prod G) := by
  intro N hn hc hne
  let A := N.comap (MonoidHom.inl K K)
  let B := N.comap (MonoidHom.inr K K)
  by_cases ha : A ≠ ⊥
  · obtain ⟨a, h, hg, h1⟩ := hG A (hn.comap _) (hc.preimage
      (continuous_id.prodMk continuous_const)) ha
    exact ⟨(a, 1), h, ⟨hg, G.one_mem⟩, fun he ↦ h1 (congrArg Prod.fst he)⟩
  by_cases hb : B ≠ ⊥
  · obtain ⟨b, h, hg, h1⟩ := hG B (hn.comap _) (hc.preimage
      (continuous_const.prodMk continuous_id)) hb
    exact ⟨(1, b), h, ⟨G.one_mem, hg⟩, fun he ↦ h1 (congrArg Prod.snd he)⟩
  have left (a : K) (h : (a, 1) ∈ N) : a = 1 := Subgroup.mem_bot.mp (not_not.mp ha ▸
    (show a ∈ A from h))
  have right (b : K) (h : (1, b) ∈ N) : b = 1 := Subgroup.mem_bot.mp (not_not.mp hb ▸
    (show b ∈ B from h))
  have cent : N ≤ Subgroup.center (K × K) := by
    intro x hx
    apply Subgroup.mem_center_iff.mpr
    intro y
    have cm (z : K × K) := N.mul_mem (hn.conj_mem x hx z) (N.inv_mem hx)
    apply Prod.ext
    · have mem := cm (y.1, 1)
      change (_, 1 * x.2 * 1⁻¹ * x.2⁻¹) ∈ N at mem
      simp only [one_mul, inv_one, mul_one, mul_inv_cancel] at mem
      exact (mul_inv_eq_iff_eq_mul.mp (mul_inv_eq_one.mp (left _ mem)))
    · have mem := cm (1, y.2)
      change (1 * x.1 * 1⁻¹ * x.1⁻¹, _) ∈ N at mem
      simp only [one_mul, inv_one, mul_one, mul_inv_cancel] at mem
      exact (mul_inv_eq_iff_eq_mul.mp (mul_inv_eq_one.mp (right _ mem)))
  obtain ⟨C, sub, nontriv, compact, _⟩ := small N hc cent hne
  obtain ⟨x, hx, hg, h1⟩ := meet_graph G hG hcc C compact nontriv (sub.trans cent)
    (fun x h ↦ Subtype.ext (Prod.ext h (right _ (h ▸ sub x.property))))
    (fun x h ↦ Subtype.ext (Prod.ext (left _ (h ▸ sub x.property)) h))
  exact ⟨x, sub hx, hg, h1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0898
