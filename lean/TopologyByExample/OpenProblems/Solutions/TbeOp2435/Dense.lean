/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2435.Normal
public import TopologyByExample.OpenProblems.Solutions.PermTopology.Symmetric
public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Dense subgroups of an infinite symmetric group are totally minimal

Let `X` be an infinite type and `G` a subgroup of `Equiv.Perm X` that is dense for the topology of
pointwise convergence. Then `G`, with the subspace topology, is a minimal topological group and
has no closed normal subgroups other than `⊥` and `⊤`; hence it is totally minimal. Shakhmatov
(arXiv:0901.0175) attributes these facts to Dierolf and Schwanengel (1977); that paper was not
consulted.

The argument given here is our own. Gaughan's theorem is available in the library in the form
`TopologyByExample.GroupTopologies.zariskiTopology_perm_eq_pointwiseTopology` (after Banakh,
Guran and Protasov). Given a coarser Hausdorff group topology `τ` on `G`, the closures in
`Equiv.Perm X` of the `τ`-neighbourhoods of `1` form a group filter basis on `Equiv.Perm X`. (For
the conjugation axiom, conjugation by `s` is written as conjugation by an element `g ∈ G`
followed by conjugation by `s * g⁻¹`, an element which fixes a prescribed finite set and so lies
in the closure of any given neighbourhood.) The intersection of the basis is a closed normal
subgroup of `Equiv.Perm X` meeting `G` trivially, so it is trivial. Hence the topology of the
basis is a Hausdorff group topology on `Equiv.Perm X`, so by Gaughan's theorem it is finer than
the pointwise topology; pulling back to `G` shows that `τ` is the subspace topology.

## Main results

* `TbeOp2435.continuous_of_dense`: the key step, stated for an injective homomorphism with dense
  range.
* `TbeOp2435.isMinimalGroup_of_dense`: a dense subgroup is a minimal group.
* `TbeOp2435.normal_eq_bot_or_eq_top_of_dense`: its closed normal subgroups are `⊥` and `⊤`.
* `TbeOp2435.isTotallyMinimalGroup_of_dense`: it is totally minimal.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter TopologicalSpace Topology Equiv Equiv.Perm
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2435

universe u

variable {X : Type u}

theorem perm_inv_apply_self (f : Perm X) (x : X) : f⁻¹ (f x) = x := Perm.inv_eq_iff_eq.mpr rfl

theorem perm_apply_inv_self (f : Perm X) (x : X) : f (f⁻¹ x) = x := (eq_symm_apply f).mp rfl

section Pointwise

attribute [local instance] pointwiseTopology isTopologicalGroup_pointwiseTopology
  t2Space_pointwiseTopology

/-- If `a * b * c⁻¹ ∈ D` for all `a ∈ A`, `b ∈ B`, `c ∈ C`, the same holds for the closures. -/
theorem mul_mul_inv_mem_closure {A B C D : Set (Perm X)}
    (h : ∀ a ∈ A, ∀ b ∈ B, ∀ c ∈ C, a * b * c⁻¹ ∈ D) {a b c : Perm X} (ha : a ∈ closure A)
    (hb : b ∈ closure B) (hc : c ∈ closure C) : a * b * c⁻¹ ∈ closure D := by
  have hcont : Continuous fun p : Perm X × Perm X × Perm X => p.1 * p.2.1 * p.2.2⁻¹ := by
    fun_prop
  have hmem : (a, b, c) ∈ closure (A ×ˢ B ×ˢ C) := by
    rw [closure_prod_eq, closure_prod_eq]
    exact ⟨ha, hb, hc⟩
  exact map_mem_closure (f := fun p : Perm X × Perm X × Perm X => p.1 * p.2.1 * p.2.2⁻¹) hcont
    hmem fun p hp => h _ hp.1 _ hp.2.1 _ hp.2.2

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- In a topological group, every neighbourhood `V` of `1` contains `a * b * c⁻¹` for all `a`, `b`,
`c` in some smaller neighbourhood. -/
theorem exists_nhds_one_mul_mul_inv {V : Set G} (hV : V ∈ 𝓝 (1 : G)) :
    ∃ W ∈ 𝓝 (1 : G), ∀ a ∈ W, ∀ b ∈ W, ∀ c ∈ W, a * b * c⁻¹ ∈ V := by
  obtain ⟨V₂, hV₂, h₂⟩ := exists_nhds_one_split hV
  obtain ⟨V₃, hV₃, h₃⟩ := exists_nhds_one_split hV₂
  refine ⟨V₃ ∩ V₂⁻¹, inter_mem hV₃ (inv_mem_nhds_one G hV₂), ?_⟩
  intro a ha b hb c hc
  exact h₂ _ (h₃ _ ha.1 _ hb.1) _ (Set.mem_inv.1 hc.2)

/-- The closures of the images of the neighbourhoods of `1`. -/
def hatSets (ι : G →* Perm X) : Set (Set (Perm X)) :=
  {U | ∃ V ∈ 𝓝 (1 : G), U = closure (ι '' V)}

variable (ι : G →* Perm X)

omit [TopologicalSpace G] [IsTopologicalGroup G] in
/-- Conjugating by a fixed element of `G` maps closures of images into closures of images. -/
theorem conj_mem_closure_image {V W : Set G} (g : G) (hW : ∀ w ∈ W, g * w * g⁻¹ ∈ V) {w : Perm X}
    (hw : w ∈ closure (ι '' W)) : ι g * w * (ι g)⁻¹ ∈ closure (ι '' V) := by
  refine mul_mul_inv_mem_closure (A := ι '' {g}) (C := ι '' {g}) ?_
    (subset_closure ⟨g, rfl, rfl⟩) hw (subset_closure ⟨g, rfl, rfl⟩)
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ _ ⟨c, hc, rfl⟩
  rw [mem_singleton_iff] at ha hc
  rw [ha, hc]
  exact ⟨g * b * g⁻¹, hW b hb, by simp⟩

omit [TopologicalSpace G] [IsTopologicalGroup G] in
/-- Closures of images are closed under `(a, b, c) ↦ a * b * c⁻¹` when the sets are. -/
theorem mul_mul_inv_mem_closure_image {V W : Set G}
    (hW : ∀ a ∈ W, ∀ b ∈ W, ∀ c ∈ W, a * b * c⁻¹ ∈ V)
    {a b c : Perm X} (ha : a ∈ closure (ι '' W)) (hb : b ∈ closure (ι '' W))
    (hc : c ∈ closure (ι '' W)) : a * b * c⁻¹ ∈ closure (ι '' V) := by
  refine mul_mul_inv_mem_closure ?_ ha hb hc
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ _ ⟨c, hc, rfl⟩
  exact ⟨a * b * c⁻¹, hW a ha b hb c hc, by simp⟩

omit [IsTopologicalGroup G] in
/-- `1` lies in the closure of the image of a neighbourhood of `1`. -/
theorem one_mem_closure_image {V : Set G} (hV : V ∈ 𝓝 (1 : G)) : (1 : Perm X) ∈ closure (ι '' V) :=
  subset_closure ⟨1, mem_of_mem_nhds hV, map_one ι⟩

/-- The standing hypotheses: `ι` has dense range, and every neighbourhood of `1` contains the
elements whose images fix a finite set pointwise. -/
structure DenseCoarse (ι : G →* Perm X) : Prop where
  dense : ∀ (p : Perm X) (F : Finset X), ∃ g : G, ι g ∈ agreeSet p F
  coarse : ∀ V ∈ 𝓝 (1 : G), ∃ F : Finset X, ∀ g : G, (∀ x ∈ F, ι g x = x) → g ∈ V

variable {ι}

/-- The group filter basis of closures of images of neighbourhoods of `1`. -/
@[instance_reducible]
def hatBasis (hι : DenseCoarse ι) : GroupFilterBasis (Perm X) where
  sets := hatSets ι
  nonempty := ⟨_, univ, univ_mem, rfl⟩
  inter_sets := by
    rintro _ _ ⟨V, hV, rfl⟩ ⟨V', hV', rfl⟩
    exact ⟨_, ⟨V ∩ V', inter_mem hV hV', rfl⟩,
      subset_inter (closure_mono (image_mono inter_subset_left))
        (closure_mono (image_mono inter_subset_right))⟩
  one' := by
    rintro _ ⟨V, hV, rfl⟩
    exact one_mem_closure_image ι hV
  mul' := by
    rintro _ ⟨V, hV, rfl⟩
    obtain ⟨W, hW, hWV⟩ := exists_nhds_one_mul_mul_inv hV
    refine ⟨_, ⟨W, hW, rfl⟩, ?_⟩
    rintro _ ⟨a, ha, b, hb, rfl⟩
    simpa using mul_mul_inv_mem_closure_image ι hWV ha hb (one_mem_closure_image ι hW)
  inv' := by
    rintro _ ⟨V, hV, rfl⟩
    obtain ⟨W, hW, hWV⟩ := exists_nhds_one_mul_mul_inv hV
    refine ⟨_, ⟨W, hW, rfl⟩, fun c hc => ?_⟩
    simpa using mul_mul_inv_mem_closure_image ι hWV (one_mem_closure_image ι hW)
      (one_mem_closure_image ι hW) hc
  conj' := by
    rintro s _ ⟨V, hV, rfl⟩
    obtain ⟨V₁, hV₁, hV₁V⟩ := exists_nhds_one_mul_mul_inv hV
    obtain ⟨F, hF⟩ := hι.coarse V₁ hV₁
    classical
    obtain ⟨g, hg⟩ := hι.dense s (F.image ⇑(s⁻¹))
    set u : Perm X := s * (ι g)⁻¹ with hu
    have hufix : ∀ y ∈ F, u y = y := by
      intro y hy
      have h1 : ι g (s⁻¹ y) = s (s⁻¹ y) := hg _ (Finset.mem_image_of_mem _ hy)
      rw [perm_apply_inv_self] at h1
      have h2 : (ι g)⁻¹ y = s⁻¹ y := Perm.inv_eq_iff_eq.2 h1.symm
      simp only [hu, Perm.coe_mul, Function.comp_apply]
      rw [h2, perm_apply_inv_self]
    have hu₁ : u ∈ closure (ι '' V₁) := by
      rw [mem_closure_pointwise_iff]
      intro F'
      obtain ⟨g', hg'⟩ := hι.dense u (F ∪ F')
      refine ⟨ι g', ⟨g', hF g' fun x hx => ?_, rfl⟩,
        fun x hx => hg' x (Finset.mem_union_right _ hx)⟩
      rw [hg' x (Finset.mem_union_left _ hx), hufix x hx]
    have hW : (fun w => g * w * g⁻¹) ⁻¹' V₁ ∈ 𝓝 (1 : G) := by
      have : ContinuousAt (fun w : G => g * w * g⁻¹) 1 := by fun_prop
      exact this.preimage_mem_nhds (by simpa using hV₁)
    refine ⟨_, ⟨_, hW, rfl⟩, fun w hw => ?_⟩
    have hgw := conj_mem_closure_image ι g (fun w hw => hw) hw
    have := mul_mul_inv_mem_closure_image ι hV₁V hu₁ hgw hu₁
    simp only [mem_preimage]
    convert this using 1
    simp only [hu]
    group

/-- The intersection of the sets of `hatBasis`, a closed normal subgroup. -/
def hatKernel (hι : DenseCoarse ι) : Subgroup (Perm X) where
  carrier := {p | ∀ U ∈ hatSets ι, p ∈ U}
  mul_mem' {p q} hp hq U hU := by
    obtain ⟨V, hV, hVU⟩ := (hatBasis hι).mul' hU
    exact hVU ⟨p, hp V hV, q, hq V hV, rfl⟩
  one_mem' U hU := (hatBasis hι).one' hU
  inv_mem' {p} hp U hU := by
    obtain ⟨V, hV, hVU⟩ := (hatBasis hι).inv' hU
    exact hVU (hp V hV)

instance hatKernel_normal (hι : DenseCoarse ι) : (hatKernel hι).Normal where
  conj_mem p hp s U hU := by
    obtain ⟨V, hV, hVU⟩ := (hatBasis hι).conj' s hU
    exact hVU (hp V hV)

theorem isClosed_hatKernel (hι : DenseCoarse ι) : IsClosed (hatKernel hι : Set (Perm X)) := by
  have : (hatKernel hι : Set (Perm X)) = ⋂ U ∈ hatSets ι, U := by
    ext p
    simp [hatKernel]
  rw [this]
  refine isClosed_biInter ?_
  rintro _ ⟨V, _, rfl⟩
  exact isClosed_closure

variable [T2Space G]

/-- The kernel meets the image of `ι` only in `1`. -/
theorem eq_one_of_mem_hatKernel (hι : DenseCoarse ι) {g : G} (hg : ι g ∈ hatKernel hι) :
    g = 1 := by
  by_contra hg1
  have := IsTopologicalGroup.regularSpace G
  obtain ⟨V, hV, hVc, hVg⟩ := exists_mem_nhds_isClosed_subset
    (compl_singleton_mem_nhds (Ne.symm hg1))
  have hgV : g ∉ V := fun h => hVg h rfl
  have hO : (fun h => g * h) ⁻¹' Vᶜ ∈ 𝓝 (1 : G) := by
    have : ContinuousAt (fun h : G => g * h) 1 := by fun_prop
    exact this.preimage_mem_nhds (by simpa using hVc.isOpen_compl.mem_nhds hgV)
  obtain ⟨F, hF⟩ := hι.coarse _ hO
  have hcl := hg _ ⟨V, hV, rfl⟩
  rw [mem_closure_pointwise_iff] at hcl
  obtain ⟨_, ⟨v, hv, rfl⟩, hvF⟩ := hcl F
  have := hF (g⁻¹ * v) fun x hx => by
    rw [map_mul, map_inv, Perm.coe_mul, Function.comp_apply, hvF x hx, perm_inv_apply_self]
  exact (show g * (g⁻¹ * v) ∉ V from this) (by rwa [mul_inv_cancel_left])

/-- Under the standing hypotheses, every stabiliser `{g | ι g x = x}` is a neighbourhood of `1`. -/
theorem stab_mem_nhds [Infinite X] (hι : DenseCoarse ι) (x : X) :
    {g : G | ι g x = x} ∈ 𝓝 (1 : G) := by
  classical
  -- the kernel is trivial
  have hbot : hatKernel hι = ⊥ := by
    rcases normal_eq_bot_or_eq_top (isClosed_hatKernel hι) with h | h
    · exact h
    obtain ⟨y, hy⟩ := Infinite.exists_notMem_finset ({x} : Finset X)
    obtain ⟨g, hg⟩ := hι.dense (swap x y) {x}
    have hgx : ι g x = y := by simpa using hg x (Finset.mem_singleton_self x)
    have hg1 := eq_one_of_mem_hatKernel hι (h ▸ Subgroup.mem_top (ι g))
    rw [hg1, map_one, Perm.one_apply] at hgx
    exact absurd hgx.symm (by simpa using hy)
  -- so the topology of `hatBasis` is a `T₁` group topology
  let B := hatBasis hι
  let tB : TopologicalSpace (Perm X) := B.topology
  have hgrp : @IsTopologicalGroup (Perm X) tB _ := B.isTopologicalGroup
  have hT1 : @T1Space (Perm X) tB := by
    refine @IsTopologicalGroup.t1Space _ tB _ hgrp.toContinuousMul ?_
    rw [← @closure_subset_iff_isClosed _ tB]
    intro p hp
    rw [@mem_closure_iff_nhds _ tB] at hp
    have : p⁻¹ ∈ hatKernel hι := by
      intro U hU
      obtain ⟨_, ⟨u, hu, hpu⟩, h1⟩ := hp _ ((B.nhds_hasBasis p).mem_of_mem hU)
      rw [mem_singleton_iff] at h1
      rw [h1] at hpu
      rw [show p⁻¹ = u from (inv_eq_of_mul_eq_one_right hpu)]
      exact hu
    rw [hbot, Subgroup.mem_bot, inv_eq_one] at this
    exact this
  -- by Gaughan's theorem it is finer than the pointwise topology
  have hle : tB ≤ pointwiseTopology X := by
    rw [← TopologyByExample.GroupTopologies.zariskiTopology_perm_eq_pointwiseTopology]
    exact @TopologyByExample.GroupTopologies.le_zariskiTopology _ _ tB hgrp hT1
  have hstab : {p : Perm X | p x = x} ∈ @nhds _ tB 1 :=
    @IsOpen.mem_nhds _ tB _ _ (hle _ (isOpen_pointwiseTopology_setOf_apply_eq x x)) rfl
  obtain ⟨_, ⟨V, hV, rfl⟩, hVU⟩ := (B.nhds_hasBasis 1).mem_iff.1 hstab
  refine Filter.mem_of_superset hV fun g hg => ?_
  exact hVU ⟨ι g, @subset_closure _ (pointwiseTopology X) _ (ι g) ⟨g, hg, rfl⟩, one_mul _⟩

/-- **Key step.** Under the standing hypotheses, `ι` is continuous for the pointwise topology. -/
theorem continuous_of_dense [Infinite X] (hι : DenseCoarse ι) : Continuous ι := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ ⟨x, y, rfl⟩
  rw [isOpen_iff_mem_nhds]
  intro g₀ hg₀
  have hS := stab_mem_nhds hι x
  have : ContinuousAt (fun h : G => g₀⁻¹ * h) g₀ := by fun_prop
  have hS' : (fun h => g₀⁻¹ * h) ⁻¹' {g : G | ι g x = x} ∈ 𝓝 g₀ :=
    this.preimage_mem_nhds (by simpa using hS)
  refine Filter.mem_of_superset hS' fun h hh => ?_
  simp only [mem_preimage, mem_ofPred_eq, map_mul, map_inv, Perm.coe_mul,
    Function.comp_apply] at hh hg₀ ⊢
  rw [Perm.inv_eq_iff_eq] at hh
  rw [← hg₀, hh]

end Pointwise

section Subgroup

attribute [local instance] pointwiseTopology isTopologicalGroup_pointwiseTopology
  t2Space_pointwiseTopology

/-- A subgroup of `Equiv.Perm X` is dense in the topology of pointwise convergence. -/
def IsPointwiseDense (Γ : Subgroup (Perm X)) : Prop :=
  ∀ (p : Perm X) (F : Finset X), ∃ g ∈ Γ, g ∈ agreeSet p F

variable [Infinite X] {Γ : Subgroup (Perm X)}

omit [Infinite X] in
/-- A dense subgroup is dense. -/
theorem mem_closure_of_isPointwiseDense (hΓ : IsPointwiseDense Γ) (s : Perm X) :
    s ∈ closure (Γ : Set (Perm X)) :=
  mem_closure_pointwise_iff.2 fun F => hΓ s F

/-- A dense subgroup of `Equiv.Perm X` is a minimal topological group. -/
theorem isMinimalGroup_of_dense (hΓ : IsPointwiseDense Γ) : IsMinimalGroup Γ := by
  refine ⟨inferInstance, inferInstance, fun t' ht' h1 h2 => le_antisymm ?_ ht'⟩
  have hcoarse : ∀ V ∈ @nhds Γ t' 1, ∃ F : Finset X,
      ∀ g : Γ, (∀ x ∈ F, Γ.subtype g x = x) → g ∈ V := by
    intro V hV
    have hV' : V ∈ @nhds Γ instTopologicalSpaceSubtype 1 := nhds_mono ht' hV
    have hV'' : V ∈ Filter.comap Subtype.val (𝓝 ((1 : Γ) : Perm X)) := by
      rw [← nhds_induced]
      exact hV'
    obtain ⟨u, hu, huV⟩ := Filter.mem_comap.1 hV''
    obtain ⟨F, hF⟩ := mem_nhds_pointwise_iff.1 hu
    exact ⟨F, fun g hg => huV (hF fun x hx => hg x hx)⟩
  let := t'
  have hι : DenseCoarse Γ.subtype := ⟨fun p F => by
    obtain ⟨g, hg, hgF⟩ := hΓ p F
    exact ⟨⟨g, hg⟩, hgF⟩, hcoarse⟩
  exact continuous_iff_le_induced.1 (continuous_of_dense hι)

/-- A dense subgroup of `Equiv.Perm X` has no closed normal subgroups other than `⊥` and `⊤`. -/
theorem normal_eq_bot_or_eq_top_of_dense (hΓ : IsPointwiseDense Γ) {N : Subgroup Γ}
    [hN : N.Normal] (hcl : IsClosed (N : Set Γ)) : N = ⊥ ∨ N = ⊤ := by
  let M : Subgroup (Perm X) := (N.map Γ.subtype).topologicalClosure
  have hMcoe : (M : Set (Perm X)) = closure (Subtype.val '' (N : Set Γ)) := by
    rw [Subgroup.topologicalClosure_coe, Subgroup.coe_map]
    rfl
  have hMn : M.Normal := by
    constructor
    intro m hm s
    have hA : IsClosed {s : Perm X | ∀ m ∈ (M : Set (Perm X)), s * m * s⁻¹ ∈ (M : Set _)} := by
      have : {s : Perm X | ∀ m ∈ (M : Set (Perm X)), s * m * s⁻¹ ∈ (M : Set _)} =
          ⋂ m ∈ (M : Set (Perm X)), (fun s => s * m * s⁻¹) ⁻¹' M := by
        ext
        simp
      rw [this]
      exact isClosed_biInter fun m _ => (N.map Γ.subtype).isClosed_topologicalClosure.preimage
        (show Continuous fun s : Perm X => s * m * s⁻¹ by fun_prop)
    have hsub : (Γ : Set (Perm X)) ⊆
        {s : Perm X | ∀ m ∈ (M : Set (Perm X)), s * m * s⁻¹ ∈ (M : Set _)} := by
      intro g hg m hm
      rw [hMcoe] at hm ⊢
      refine map_mem_closure (f := fun m => g * m * g⁻¹) (by fun_prop) hm ?_
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨⟨g, hg⟩ * n * ⟨g, hg⟩⁻¹, hN.conj_mem n hn ⟨g, hg⟩, rfl⟩
    exact (hA.closure_subset_iff.2 hsub) (mem_closure_of_isPointwiseDense hΓ s) m hm
  rcases normal_eq_bot_or_eq_top (N := M) (N.map Γ.subtype).isClosed_topologicalClosure with h | h
  · left
    rw [eq_bot_iff]
    intro n hn
    have : (n : Perm X) ∈ M := (N.map Γ.subtype).le_topologicalClosure ⟨n, hn, rfl⟩
    rw [h, Subgroup.mem_bot] at this
    exact Subgroup.mem_bot.2 (Subtype.ext this)
  · right
    rw [eq_top_iff]
    intro n _
    have hn : (n : Perm X) ∈ (M : Set (Perm X)) := by rw [h]; trivial
    rw [hMcoe] at hn
    rw [← SetLike.mem_coe, ← hcl.closure_eq,
      Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    exact hn

/-- A dense subgroup of `Equiv.Perm X`, for an infinite `X`, is a totally minimal group. -/
theorem isTotallyMinimalGroup_of_dense (hΓ : IsPointwiseDense Γ) : IsTotallyMinimalGroup Γ := by
  refine ⟨inferInstance, inferInstance, fun H _ tH φ hH1 hH2 hφ hsurj => ?_⟩
  have hmin := isMinimalGroup_of_dense hΓ
  have hker : IsClosed (φ.ker : Set Γ) := by
    have : (φ.ker : Set Γ) = φ ⁻¹' {1} := by
      ext
      simp [MonoidHom.mem_ker]
    rw [this]
    exact isClosed_singleton.preimage hφ
  rcases normal_eq_bot_or_eq_top_of_dense hΓ hker with h | h
  · have hinj : Function.Injective φ := (MonoidHom.ker_eq_bot_iff φ).1 h
    let t' : TopologicalSpace Γ := TopologicalSpace.induced φ tH
    have h1 : @IsTopologicalGroup Γ t' _ := isTopologicalGroup_induced φ
    have h2 : @T2Space Γ t' := @T2Space.of_injective_continuous Γ H t' _ _ φ hinj
      continuous_induced_dom
    have hle : (instTopologicalSpaceSubtype : TopologicalSpace Γ) ≤ t' :=
      continuous_iff_le_induced.1 hφ
    have heq : t' = _ := hmin.2.2 t' hle h1 h2
    intro U hU
    have hU' : IsOpen[t'] U := by rw [heq]; exact hU
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU'
    rw [Set.image_preimage_eq W hsurj]
    exact hW
  · have hsub : ∀ y : H, y = 1 := fun y => by
      obtain ⟨g, rfl⟩ := hsurj y
      have : g ∈ φ.ker := h ▸ Subgroup.mem_top g
      exact this
    intro U _
    rcases (φ '' U).eq_empty_or_nonempty with he | ⟨y, hy⟩
    · rw [he]
      exact isOpen_empty
    · have : φ '' U = univ := eq_univ_of_forall fun z => by rwa [hsub z, ← hsub y]
      rw [this]
      exact isOpen_univ

end Subgroup

end TopologyByExample.OpenProblems.Solutions.TbeOp2435
