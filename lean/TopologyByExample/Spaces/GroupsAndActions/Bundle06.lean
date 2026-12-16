/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.General.Bundle14
public import TopologyByExample.Spaces.General.Bundle19
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle01
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle09
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Theorems.CompactHausdorff.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle05
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.GroupsAndActions.Bundle06`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CompactBooleanHomeoSpace
section _Consolidated_001

/-!
# Compact Hausdorff space with uncountable Boolean homeomorphism group

The one-point compactification of $\bigsqcup_{n \in \mathbb{N}} (R_n \sqcup R_n)$, where
$R_n = \mathrm{RigidSubtree}\; n$ are pairwise non-homeomorphic compact connected rigid metrizable
spaces. Every homeomorphism fixes the point at infinity and swaps or fixes the two copies of each
$R_n$, so $\operatorname{Homeo}(X) \cong (\mathbb{Z}/2\mathbb{Z})^{\mathbb{N}}$ is uncountable,
abelian, and torsion of exponent $2$.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Spaces.CompactBooleanHomeoSpace

/-- Carrier of the compact Hausdorff space with homeomorphism group `(ℤ/2)^ℕ`. -/
inductive Point where
  | apex
  | piece (n : ℕ) (b : Bool) (x : RigidSubtree n)

open Point

/-- Basic open neighbourhood of `apex`. -/
def hood (N : ℕ) : Set Point :=
  {p | match p with
    | apex => True
    | piece n _ _ => N ≤ n}

private theorem hood_anti {M N : ℕ} (h : M ≤ N) : hood N ⊆ hood M := by
  rintro (_ | ⟨n, b, x⟩) hp
  · trivial
  · exact h.trans hp

instance : TopologicalSpace Point where
  IsOpen U :=
    (∀ n b, IsOpen {x : RigidSubtree n | piece n b x ∈ U}) ∧
    (apex ∈ U → ∃ N, hood N ⊆ U)
  isOpen_univ := ⟨fun _ _ ↦ isOpen_univ, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n b ↦ (hU.1 n b).inter (hV.1 n b), fun h ↦ ?_⟩
    obtain ⟨M, hM⟩ := hU.2 h.1
    obtain ⟨N, hN⟩ := hV.2 h.2
    exact ⟨max M N, subset_inter ((hood_anti (le_max_left ..)).trans hM)
      ((hood_anti (le_max_right ..)).trans hN)⟩
  isOpen_sUnion F hF := by
    refine ⟨fun n b ↦ ?_, ?_⟩
    · have : {x : RigidSubtree n | piece n b x ∈ ⋃₀ F} =
          ⋃ U ∈ F, {x : RigidSubtree n | piece n b x ∈ U} := by ext; simp
      rw [this]
      exact isOpen_biUnion fun U hU ↦ (hF U hU).1 n b
    · rintro ⟨U, hUF, ha⟩
      obtain ⟨N, hN⟩ := (hF U hUF).2 ha
      exact ⟨N, hN.trans (subset_sUnion_of_mem hUF)⟩

/-- `Point` is nonempty. -/
instance nonempty : Nonempty Point := ⟨apex⟩

/-- `Point` is nontrivial. -/
instance nontrivial : Nontrivial Point :=
  ⟨⟨apex, piece 0 false (RigidSubtree.root 0), fun h ↦ by cases h⟩⟩

private theorem isOpen_hood (N : ℕ) : IsOpen (hood N) := by
  refine ⟨fun n b ↦ ?_, fun _ ↦ ⟨N, Subset.rfl⟩⟩
  by_cases h : N ≤ n
  · have heq : {x : RigidSubtree n | piece n b x ∈ hood N} = univ := by ext x; simp [hood, h]
    rw [heq]; exact isOpen_univ
  · have heq : {x : RigidSubtree n | piece n b x ∈ hood N} = ∅ := by ext x; simp [hood, h]
    rw [heq]; exact isOpen_empty

private theorem isClosed_hood (N : ℕ) : IsClosed (hood N) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun n b ↦ ?_, fun h ↦ (h trivial).elim⟩
  by_cases h : N ≤ n
  · have heq : {x : RigidSubtree n | piece n b x ∈ (hood N)ᶜ} = ∅ := by ext x; simp [hood, h]
    rw [heq]; exact isOpen_empty
  · have heq : {x : RigidSubtree n | piece n b x ∈ (hood N)ᶜ} = univ := by ext x; simp [hood, h]
    rw [heq]; exact isOpen_univ

private theorem isOpen_piece_image (n : ℕ) (b : Bool) {V : Set (RigidSubtree n)} (hV : IsOpen V) :
    IsOpen (piece n b '' V) := by
  refine ⟨fun m c ↦ ?_, by rintro ⟨_, _, h⟩; cases h⟩
  by_cases hm : m = n
  · subst hm
    by_cases hc : c = b
    · subst hc
      have heq : {x : RigidSubtree m | piece m c x ∈ piece m c '' V} = V := by
        ext x; simp [piece.injEq]
      rw [heq]; exact hV
    · have heq : {x : RigidSubtree m | piece m c x ∈ piece m b '' V} = ∅ := by
        ext x; simp [piece.injEq, Ne.symm hc]
      rw [heq]; exact isOpen_empty
  · have heq : {x : RigidSubtree m | piece m c x ∈ piece n b '' V} = ∅ := by
      ext x; simp [piece.injEq, Ne.symm hm]
    rw [heq]; exact isOpen_empty

private theorem continuous_piece (n : ℕ) (b : Bool) : Continuous (piece n b) := by
  rw [continuous_def]
  intro U hU
  exact hU.1 n b

private theorem isOpenEmbedding_piece (n : ℕ) (b : Bool) : IsOpenEmbedding (piece n b) :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_piece n b)
    (fun _ _ h ↦ by injection h) (fun _ hV ↦ isOpen_piece_image n b hV)

/-- `Point` is Hausdorff. -/
theorem t2Space : T2Space Point := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | apex =>
    cases y with
    | apex => exact (hxy rfl).elim
    | piece n b z =>
      refine ⟨hood (n + 1), piece n b '' univ, isOpen_hood (n + 1),
        isOpen_piece_image n b isOpen_univ, trivial, ⟨z, mem_univ _, rfl⟩, ?_⟩
      refine Set.disjoint_left.2 ?_
      rintro _ hp ⟨w, -, rfl⟩
      exact Nat.not_succ_le_self n hp
  | piece n b z =>
    cases y with
    | apex =>
      refine ⟨piece n b '' univ, hood (n + 1), isOpen_piece_image n b isOpen_univ,
        isOpen_hood (n + 1), ⟨z, mem_univ _, rfl⟩, trivial, ?_⟩
      refine Set.disjoint_left.2 ?_
      rintro _ ⟨w, -, rfl⟩ hp
      exact Nat.not_succ_le_self n hp
    | piece m c w =>
      by_cases hmn : n = m
      · subst hmn
        by_cases hbc : b = c
        · subst hbc
          have hzw : z ≠ w := fun h ↦ hxy (h ▸ rfl)
          obtain ⟨U, V, hUo, hVo, hzU, hwV, hUV⟩ := t2_separation hzw
          refine ⟨piece n b '' U, piece n b '' V, isOpen_piece_image n b hUo,
            isOpen_piece_image n b hVo, ⟨z, hzU, rfl⟩, ⟨w, hwV, rfl⟩, ?_⟩
          refine Set.disjoint_left.2 ?_
          rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, heq⟩
          have huv : v = u := by injection heq
          exact Set.disjoint_left.1 hUV hu (huv ▸ hv)
        · refine ⟨piece n b '' univ, piece n c '' univ, isOpen_piece_image n b isOpen_univ,
            isOpen_piece_image n c isOpen_univ, ⟨z, mem_univ _, rfl⟩, ⟨w, mem_univ _, rfl⟩, ?_⟩
          refine Set.disjoint_left.2 ?_
          rintro _ ⟨_, -, rfl⟩ ⟨_, -, heq⟩
          have hcb : c = b := by injection heq
          exact hbc hcb.symm
      · refine ⟨piece n b '' univ, piece m c '' univ, isOpen_piece_image n b isOpen_univ,
          isOpen_piece_image m c isOpen_univ, ⟨z, mem_univ _, rfl⟩, ⟨w, mem_univ _, rfl⟩, ?_⟩
        refine Set.disjoint_left.2 ?_
        rintro _ ⟨_, -, rfl⟩ ⟨_, -, heq⟩
        have hmn' : m = n := by injection heq
        exact hmn hmn'.symm

/-- `Point` is compact. -/
theorem compactSpace : CompactSpace Point := by
  classical
  refine ⟨isCompact_iff_finite_subcover.2 fun U hUo hcov ↦ ?_⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (mem_univ apex))
  obtain ⟨N, hN⟩ := (hUo i₀).2 hi₀
  have hcomp : IsCompact (⋃ (n : Fin N) (b : Bool), piece n.val b '' univ) :=
    isCompact_iUnion fun n ↦ isCompact_iUnion fun b ↦
      isCompact_univ.image (continuous_piece n.val b)
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover U hUo fun p _ ↦ hcov (mem_univ p)
  refine ⟨insert i₀ t, fun p _ ↦ ?_⟩
  cases p with
  | apex => exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self .., hi₀⟩
  | piece n b x =>
    by_cases hn : N ≤ n
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self .., hN hn⟩
    · have hmem : piece n b x ∈ ⋃ (m : Fin N) (c : Bool), piece m.val c '' univ :=
        mem_iUnion.2 ⟨⟨n, by omega⟩, mem_iUnion.2 ⟨b, x, mem_univ _, rfl⟩⟩
      obtain ⟨j, hj, hpj⟩ := mem_iUnion₂.1 (ht hmem)
      exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hpj⟩

private theorem homeomorph_image_connectedComponent (h : Point ≃ₜ Point) (p : Point) :
    h '' connectedComponent p = connectedComponent (h p) := by
  apply Subset.antisymm
  · exact (isPreconnected_connectedComponent.image _
      h.continuous.continuousOn).subset_connectedComponent ⟨p, mem_connectedComponent, rfl⟩
  · intro q hq
    have hpre : h.symm '' connectedComponent (h p) ⊆ connectedComponent p :=
      (isPreconnected_connectedComponent.image _
        h.symm.continuous.continuousOn).subset_connectedComponent
        ⟨h p, mem_connectedComponent, h.symm_apply_apply p⟩
    exact ⟨h.symm q, hpre ⟨q, hq, rfl⟩, h.apply_symm_apply q⟩

private theorem connectedComponent_apex : connectedComponent apex = {apex} := by
  apply Subset.antisymm _ (singleton_subset_iff.2 mem_connectedComponent)
  intro p hp
  cases p with
  | apex => rfl
  | piece n b x =>
    have hcl : IsClopen (hood (n + 1)) := ⟨isClosed_hood (n + 1), isOpen_hood (n + 1)⟩
    have hsub : connectedComponent apex ⊆ hood (n + 1) :=
      hcl.connectedComponent_subset trivial
    exact (Nat.not_succ_le_self n (hsub hp)).elim

private theorem connectedComponent_piece (n : ℕ) (b : Bool) (x : RigidSubtree n) :
    connectedComponent (piece n b x) = piece n b '' univ := by
  apply Subset.antisymm
  · have hcl : IsClopen (piece n b '' univ) := by
      refine ⟨?_, isOpen_piece_image n b isOpen_univ⟩
      rw [← isOpen_compl_iff]
      refine ⟨fun m c ↦ ?_, fun _ ↦ ⟨n + 1, ?_⟩⟩
      · by_cases hm : m = n
        · subst hm
          by_cases hc : c = b
          · subst hc
            have heq : {z : RigidSubtree m | piece m c z ∈ (piece m c '' univ)ᶜ} = ∅ := by
              ext z; simp [piece.injEq]
            rw [heq]; exact isOpen_empty
          · have heq : {z : RigidSubtree m | piece m c z ∈ (piece m b '' univ)ᶜ} = univ := by
              ext z; simp [piece.injEq, Ne.symm hc]
            rw [heq]; exact isOpen_univ
        · have heq : {z : RigidSubtree m | piece m c z ∈ (piece n b '' univ)ᶜ} = univ := by
            ext z; simp [piece.injEq, Ne.symm hm]
          rw [heq]; exact isOpen_univ
      · rintro (_ | ⟨m, c, z⟩) hp ⟨_, -, heq⟩
        · cases heq
        · have hmn : n = m := by injection heq
          exact Nat.not_succ_le_self n (hmn ▸ hp)
    exact hcl.connectedComponent_subset ⟨x, mem_univ _, rfl⟩
  · exact (isPreconnected_univ.image _
      (continuous_piece n b).continuousOn).subset_connectedComponent ⟨x, mem_univ _, rfl⟩

private theorem homeomorph_apex (h : Point ≃ₜ Point) : h apex = apex := by
  by_contra hne
  cases hx : h apex with
  | apex => exact hne hx
  | piece n b x =>
    have himg := homeomorph_image_connectedComponent h apex
    rw [connectedComponent_apex, hx, connectedComponent_piece, image_singleton, hx] at himg
    obtain ⟨y, hy⟩ := exists_ne x
    have hmem : piece n b y ∈ ({piece n b x} : Set Point) :=
      himg.symm ▸ ⟨y, mem_univ _, rfl⟩
    exact hy (by injection mem_singleton_iff.1 hmem)

private theorem homeomorph_piece_action (h : Point ≃ₜ Point) (n : ℕ) (b : Bool) :
    ∃ c : Bool, ∀ x : RigidSubtree n, h (piece n b x) = piece n c x := by
  have hx0 : h (piece n b (RigidSubtree.root n)) ≠ apex := fun heq ↦ by
    have := h.injective (heq.trans (homeomorph_apex h).symm)
    cases this
  cases hval : h (piece n b (RigidSubtree.root n)) with
  | apex => exact (hx0 hval).elim
  | piece m c y =>
    have himg : h '' (piece n b '' univ) = piece m c '' univ := by
      have := homeomorph_image_connectedComponent h (piece n b (RigidSubtree.root n))
      rwa [connectedComponent_piece, hval, connectedComponent_piece] at this
    have hmem : ∀ x : RigidSubtree n, ∃ z : RigidSubtree m, h (piece n b x) = piece m c z := by
      intro x
      have : h (piece n b x) ∈ piece m c '' univ :=
        himg ▸ ⟨piece n b x, ⟨x, mem_univ _, rfl⟩, rfl⟩
      obtain ⟨z, -, hz⟩ := this
      exact ⟨z, hz.symm⟩
    have hmem_inv : ∀ z : RigidSubtree m,
        ∃ x : RigidSubtree n, h.symm (piece m c z) = piece n b x := by
      intro z
      have hz : piece m c z ∈ h '' (piece n b '' univ) := himg.symm ▸ ⟨z, mem_univ _, rfl⟩
      obtain ⟨p, ⟨x, -, rfl⟩, hp⟩ := hz
      exact ⟨x, by simpa [hp] using h.symm_apply_apply (piece n b x)⟩
    choose f hf using hmem
    choose g hg using hmem_inv
    let e : RigidSubtree n ≃ₜ RigidSubtree m :=
      { toFun := f
        invFun := g
        left_inv := fun x ↦ by
          have : piece n b (g (f x)) = piece n b x := by
            rw [← hg (f x), ← hf x, h.symm_apply_apply]
          injection this
        right_inv := fun z ↦ by
          have : piece m c (f (g z)) = piece m c z := by
            rw [← hf (g z), ← hg z, h.apply_symm_apply]
          injection this
        continuous_toFun := (isOpenEmbedding_piece m c).isInducing.continuous_iff.2
          (by simpa [Function.comp_def, hf] using h.continuous.comp (continuous_piece n b))
        continuous_invFun := (isOpenEmbedding_piece n b).isInducing.continuous_iff.2
          (by simpa [Function.comp_def, hg] using h.symm.continuous.comp (continuous_piece m c)) }
    have hnm : n = m := RigidSubtree.homeomorph_eq e
    subst hnm
    have hid : e = Homeomorph.refl (RigidSubtree n) := (RigidSubtree.rigidSpace n).out e
    refine ⟨c, fun x ↦ ?_⟩
    have hfx : f x = x := congrArg (fun k : RigidSubtree n ≃ₜ RigidSubtree n ↦ k x) hid
    simpa [hfx] using hf x

private theorem homeomorph_involutive (h : Point ≃ₜ Point) : ∀ p : Point, h (h p) = p := by
  intro p
  cases p with
  | apex => rw [homeomorph_apex h, homeomorph_apex h]
  | piece n b x =>
    obtain ⟨c1, hc1⟩ := homeomorph_piece_action h n b
    obtain ⟨c2, hc2⟩ := homeomorph_piece_action h n c1
    rw [hc1, hc2]
    by_cases hbc : c1 = b
    · have : c2 = b := by
        have h1 := (hc1 (RigidSubtree.root n)).symm.trans (hbc ▸ hc2 (RigidSubtree.root n))
        have h2 : c1 = c2 := by injection h1
        exact h2.symm.trans hbc
      rw [this]
    · have hne : c2 ≠ c1 := fun heq ↦ by
        have h1 : h (piece n c1 (RigidSubtree.root n)) = h (piece n b (RigidSubtree.root n)) := by
          rw [hc2, hc1, heq]
        have h2 := h.injective h1
        exact hbc (by injection h2)
      have : c2 = b := by cases b <;> cases c1 <;> cases c2 <;> simp_all
      rw [this]

/-- Every homeomorphism of `Point` has order dividing `2`, so the homeomorphism group is torsion. -/
theorem torsionHomeomorphismGroup : TorsionHomeomorphismGroup Point := by
  refine ⟨fun h ↦ ⟨2, by norm_num, ?_⟩⟩
  funext p
  exact homeomorph_involutive h p

/-- The homeomorphism group of `Point` is abelian (every element has order dividing `2`). -/
theorem abelianHomeomorphismGroup : AbelianHomeomorphismGroup Point := by
  refine ⟨fun f g ↦ ?_⟩
  apply Homeomorph.ext
  intro p
  have h1 : f (g (f (g p))) = p := homeomorph_involutive (g.trans f) p
  have h2 := congrArg f h1
  rw [homeomorph_involutive f] at h2
  have h3 := congrArg g h2
  rw [homeomorph_involutive g] at h3
  exact h3.symm

private def swapFun (s : ℕ → Bool) : Point → Point
  | apex => apex
  | piece n b x => piece n (if s n then !b else b) x

private theorem swapFun_involutive (s : ℕ → Bool) : Involutive (swapFun s) := by
  intro p
  cases p with
  | apex => rfl
  | piece n b x =>
    simp only [swapFun]
    cases s n <;> simp

private theorem continuous_swapFun (s : ℕ → Bool) : Continuous (swapFun s) := by
  rw [continuous_def]
  intro U hU
  refine ⟨fun n b ↦ ?_, fun ha ↦ ?_⟩
  · change IsOpen {x : RigidSubtree n | piece n (if s n then !b else b) x ∈ U}
    exact hU.1 n (if s n then !b else b)
  · obtain ⟨N, hN⟩ := hU.2 ha
    refine ⟨N, fun p hp ↦ ?_⟩
    cases p with
    | apex => exact hN trivial
    | piece n b x => exact hN hp

private def swapHomeo (s : ℕ → Bool) : Point ≃ₜ Point where
  toFun := swapFun s
  invFun := swapFun s
  left_inv := swapFun_involutive s
  right_inv := swapFun_involutive s
  continuous_toFun := continuous_swapFun s
  continuous_invFun := continuous_swapFun s

/-- The homeomorphism group of `Point` is uncountable. -/
theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup Point := by
  intro h
  have : Countable (Point ≃ₜ Point) := h.out
  have hinj : Injective swapHomeo := by
    intro s t hst
    funext n
    have hpt := congrArg (fun f : Point ≃ₜ Point ↦ f (piece n false (RigidSubtree.root n))) hst
    change piece n (if s n then true else false) (RigidSubtree.root n) =
      piece n (if t n then true else false) (RigidSubtree.root n) at hpt
    have hb : (if s n then true else false) = (if t n then true else false) := by
      injection hpt
    cases hs : s n <;> cases ht : t n <;> simp [hs, ht] at hb ⊢
  have : Countable (ℕ → Bool) := hinj.countable
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
  let g : ℕ → Bool := fun n ↦ !(f n n)
  obtain ⟨n, hn⟩ := hf g
  have hnn := congrFun hn n
  cases hfn : f n n <;> simp [g, hfn] at hnn

end TopologyByExample.Spaces.CompactBooleanHomeoSpace

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.DuncanSpaceHomeomorphisms
section _Consolidated_002

/-!
# Compact-open inversion on Duncan's space

Toggling membership of finitely many positive integers preserves asymptotic density
and defines an involutive homeomorphism. Thus deleting a finite block of terms leaves
the point in its original orbit. A compact set bounds each coordinate, so deleting a
sufficiently long block far out in the sequence escapes the compact set while keeping
the point in a prescribed neighbourhood. Hence Duncan's space does not have a
compact-open topological homeomorphism group.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.DuncanSpace

open HomeoGroups

private theorem range_ext {x y : DuncanSpace} (h : range x.val.1 = range y.val.1) : x = y := by
  apply sequence_injective
  funext i
  exact eq_of_agree_range y.property.1 x.property.1 (N := i) (fun _ _ ↦ by rw [h]) le_rfl

/-- Two points of Duncan's space whose ranges agree above some bound lie in one orbit of the
homeomorphism group. -/
theorem exists_homeomorph_of_range_agree_above {x y : DuncanSpace} {M : ℕ}
    (h : ∀ k ≥ M, k ∈ range x.val.1 ↔ k ∈ range y.val.1) :
    ∃ e : DuncanSpace ≃ₜ DuncanSpace, e x = y := by
  -- At each number where x and y disagree, reverse the membership bit of z.
  let S (z : DuncanSpace) := {k | (k ∈ range x.val.1 ↔ k ∈ range y.val.1) ↔ k ∈ range z.val.1}
  have htail (z : DuncanSpace) (k : ℕ) (hk : M ≤ k) : k ∈ range z.val.1 ↔ k ∈ S z :=
    ⟨fun hz ↦ iff_of_true (h k hk) hz, fun hz ↦ hz.mp (h k hk)⟩
  have h0 (z : DuncanSpace) : 0 ∉ S z :=
    fun hz ↦ zero_notMem_range z (hz.mp (iff_of_false (zero_notMem_range x) (zero_notMem_range y)))
  have hinf (z : DuncanSpace) : (S z).Infinite := by
    apply ((infinite_range_of_injective z.property.1.injective).sdiff (finite_Iio M)).mono
    exact fun k hk ↦ (htail z k (not_lt.mp hk.2)).mp hk.1
  let t (z : DuncanSpace) := ofSet (S z) (h0 z) (hinf z) z.val.2
    ((hasDensity_range z).of_agree_above M (htail z))
  have ht (z : DuncanSpace) : range (t z).val.1 = S z := range_ofSet
  have hi : Function.Involutive t := by
    intro z
    apply range_ext
    ext k
    rw [ht]
    simp only [S, mem_ofPred_eq, ht]
    tauto
  have hc : Continuous t := by
    apply continuous_iff_continuousAt.mpr
    intro z U hU
    obtain ⟨N, ε, hε, hsub⟩ := exists_agree_range_subset hU
    apply mem_of_superset (prefix_density_mem_nhds z N hε)
    intro w hw
    refine hsub (t w) (fun k hk ↦ ?_) hw.2
    have hr : k ∈ range w.val.1 ↔ k ∈ range z.val.1 := by
      constructor
      · rintro ⟨i, rfl⟩
        exact ⟨i, (hw.1 i ((w.property.1.id_le i).trans_lt hk)).symm⟩
      · rintro ⟨i, rfl⟩
        exact ⟨i, hw.1 i ((z.property.1.id_le i).trans_lt hk)⟩
    rw [ht, ht]
    exact iff_congr Iff.rfl hr
  refine ⟨⟨⟨t, t, hi, hi⟩, hc, hc⟩, ?_⟩
  change t x = y
  apply range_ext
  ext k
  rw [ht]
  simp only [S, mem_ofPred_eq]
  tauto

/-- Duncan's space does not have a compact-open topological homeomorphism group: inversion is
discontinuous. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup DuncanSpace := by
  apply not_compactOpenHomeoGroup_of_totallySeparated_escaping_orbit positiveIntegers
  rintro z ⟨e, he⟩ K V hK hV hz
  have hb (n : ℕ) : ∃ b, ∀ u ∈ K, u.val.1 n ≤ b := by
    obtain ⟨b, hb⟩ :=
      (hK.image ((continuous_apply n).comp continuous_sequence)).finite_of_discrete.bddAbove
    exact ⟨b, fun u hu ↦ hb (mem_image_of_mem _ hu)⟩
  choose b hb using hb
  obtain ⟨n, hn⟩ := ((tendsto_deleteBlock z (fun i ↦ b i + 1)).eventually
    (hV.mem_nhds hz)).exists
  let m := b n + 1
  obtain ⟨f, hf⟩ := exists_homeomorph_of_range_agree_above (x := z) (y := deleteBlock z n m)
    (M := z.val.1 (n + m))
    (range_skipBlock_agree_above z.property.1 n m)
  refine ⟨deleteBlock z n m, hn, ?_, e.trans f, by rw [Homeomorph.trans_apply, he, hf]⟩
  intro hmem
  have hle := hb n _ hmem
  change z.val.1 (if n < n then n else n + m) ≤ b n at hle
  rw [ite_eq_right (lt_irrefl _)] at hle
  have hlarge : n + (b n + 1) ≤ z.val.1 (n + m) := z.property.1.id_le _
  omega

end TopologyByExample.DuncanSpace

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.LambdaHomeoFixed
section _Consolidated_003

/-!
# A fixed-point-free homeomorphism of Gillman–Jerison Λ

Translation by one extends to the Stone–Čech compactification of the line. It preserves
the natural-number remainder and acts by a half-turn on a circle factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.GillmanJerisonLambda

private theorem exists_shift : ∃ e : StoneCech ℝ ≃ₜ StoneCech ℝ,
    ∀ x : ℝ, e (stoneCechUnit x) = stoneCechUnit (x + 1) := by
  have h : Continuous (fun x : ℝ ↦ stoneCechUnit (x + 1)) :=
    continuous_stoneCechUnit.comp (continuous_id.add continuous_const)
  have hd : DenseRange (fun x : ℝ ↦ stoneCechUnit (x + 1)) :=
    denseRange_stoneCechUnit.comp
      (show Function.Surjective (fun x : ℝ ↦ x + 1) from
        fun y ↦ ⟨y - 1, sub_add_cancel _ _⟩).denseRange continuous_stoneCechUnit
  have k : Continuous (fun x : ℝ ↦ stoneCechUnit (x - 1)) :=
    continuous_stoneCechUnit.comp (continuous_id.sub continuous_const)
  have hi : stoneCechExtend k ∘ (fun x : ℝ ↦ stoneCechUnit (x + 1)) = stoneCechUnit := by
    funext x
    simp
  exact ⟨StoneCechConstruction.homeomorphOfExtension h hd (continuous_stoneCechExtend k) hi,
    stoneCechExtend_stoneCechUnit h⟩

private theorem shift_preserves_deletion (e : StoneCech ℝ ≃ₜ StoneCech ℝ)
    (he : ∀ x : ℝ, e (stoneCechUnit x) = stoneCechUnit (x + 1)) :
    e '' (closure (range lambdaNat) \ range lambdaNat) =
      closure (range lambdaNat) \ range lambdaNat := by
  let R := range (stoneCechUnit : ℝ → StoneCech ℝ)
  have hR : e '' R = R := by
    ext p
    constructor
    · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
      exact ⟨x + 1, (he x).symm⟩
    · rintro ⟨x, rfl⟩
      exact ⟨_, ⟨x - 1, rfl⟩, by rw [he, sub_add_cancel]⟩
  have hdel : closure (range lambdaNat) \ range lambdaNat = closure (range lambdaNat) \ R := by
    ext p
    constructor
    · rintro ⟨hc, hn⟩
      refine ⟨hc, ?_⟩
      rintro ⟨x, rfl⟩
      exact real_mem x ⟨hc, hn⟩
    · rintro ⟨hc, hr⟩
      exact ⟨hc, by rintro ⟨n, rfl⟩; exact hr ⟨n, rfl⟩⟩
  have hs (n : ℕ) : e (lambdaNat n) = lambdaNat (n + 1) := by
    simp [lambdaNat, he]
  have hA : range lambdaNat = insert (lambdaNat 0) (e '' range lambdaNat) := by
    ext p
    constructor
    · rintro ⟨_ | n, rfl⟩
      · exact Or.inl rfl
      · exact Or.inr ⟨_, ⟨n, rfl⟩, hs n⟩
    · rintro (rfl | ⟨_, ⟨n, rfl⟩, rfl⟩)
      · exact ⟨0, rfl⟩
      · exact ⟨n + 1, (hs n).symm⟩
  have hc := congrArg closure hA
  rw [insert_eq, closure_union, isClosed_singleton.closure_eq, ← insert_eq] at hc
  rw [hdel, image_sdiff e.injective, e.image_closure, hR]
  have hzero : lambdaNat 0 ∈ R := ⟨(↑(0 : ℕ) : ℝ), rfl⟩
  exact ((congrArg (· \ R) hc).trans (insert_sdiff_of_mem _ hzero)).symm

private theorem shift_ne (e : StoneCech ℝ ≃ₜ StoneCech ℝ)
    (he : ∀ x : ℝ, e (stoneCechUnit x) = stoneCechUnit (x + 1)) (p : StoneCech ℝ) : e p ≠ p := by
  have hc : Continuous (fun x : ℝ ↦ Circle.exp (x * Real.pi)) :=
    Circle.exp.continuous.comp (continuous_id.mul continuous_const)
  let F := stoneCechExtend hc
  have hF : Continuous F := continuous_stoneCechExtend hc
  have h : F ∘ e = fun z ↦ F z * Circle.exp Real.pi := by
    apply stoneCech_hom_ext (hF.comp e.continuous) (hF.mul continuous_const)
    funext x
    simp [F, he, add_mul]
  intro hp
  have h' : F p = F p * Circle.exp Real.pi := by
    simpa only [Function.comp_apply, hp] using congrFun h p
  exact Circle.exp_pi_ne_one (mul_left_cancel (h'.symm.trans (mul_one _).symm))

/-- Translation by one restricts to a fixed-point-free homeomorphism of Λ. -/
theorem not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty GillmanJerisonLambda := by
  obtain ⟨e, he⟩ := exists_shift
  let A := closure (range lambdaNat) \ range lambdaNat
  have hm (p : StoneCech ℝ) : p ∉ A ↔ e p ∉ A := by
    apply not_congr
    exact (e.injective.mem_set_image (s := A)).symm.trans
      (by rw [show e '' A = A from shift_preserves_deletion e he])
  intro h
  let f : GillmanJerisonLambda ≃ₜ GillmanJerisonLambda := e.subtype hm
  obtain ⟨p, hp⟩ := h.out f
  exact shift_ne e he p.val (congrArg Subtype.val hp)

end TopologyByExample.GillmanJerisonLambda

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace
section _Consolidated_004

/-!
# Hausdorff space with infinitely many open orbits and non-compact-open homeomorphism group

The disjoint union of the countable box power of `ℝ` (`BoxRealPower.Space`) with the countable
disjoint union $\bigsqcup_{n \in \mathbb{N}} \mathbb{R}^{\mathrm{IterSet}(n + 2)}$, where
$\mathrm{IterSet}(0) = \mathbb{N}$ and
$\mathrm{IterSet}(k + 1) = \mathrm{Set}(\mathrm{IterSet}(k))$.

Each summand $\mathbb{R}^{\mathrm{IterSet}(n + 2)}$ is a connected Hausdorff topological additive
group of cardinality $\beth_{n + 3}$, while `BoxRealPower.Space` is a homogeneous Hausdorff space
of cardinality $\beth_1 < \beth_3$. Hence every homeomorphism preserves `BoxRealPower.Space` and
each connected component $\mathbb{R}^{\mathrm{IterSet}(n + 2)}$ setwise, so the homeomorphism
orbits are precisely the clopen summands (infinitely many open orbits). Because the homeomorphism
group of `BoxRealPower.Space` embeds into that of the disjoint union in the compact-open topology,
the compact-open topology fails to make the homeomorphism group a topological group.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Function Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace

/-- Iterated power set of `ℕ`: `IterSet 0 = ℕ`, `IterSet (k + 1) = Set (IterSet k)`. -/
def IterSet : ℕ → Type
  | 0 => ℕ
  | k + 1 => Set (IterSet k)

private theorem mk_iterSet_lt_succ (k : ℕ) : #(IterSet k) < #(IterSet (k + 1)) := by
  change #(IterSet k) < #(Set (IterSet k))
  rw [Cardinal.mk_set]
  exact Cardinal.cantor _

private theorem mk_iterSet_strictMono : StrictMono (fun k ↦ #(IterSet k)) :=
  strictMono_nat_of_lt_succ mk_iterSet_lt_succ

private theorem aleph0_le_mk_iterSet (k : ℕ) : ℵ₀ ≤ #(IterSet k) := by
  have h0 : #(IterSet 0) = ℵ₀ := Cardinal.mk_nat
  rw [← h0]
  exact mk_iterSet_strictMono.monotone (Nat.zero_le k)

private theorem mk_iterSet_real_arrow (k : ℕ) : #(IterSet k → ℝ) = #(IterSet (k + 1)) := by
  rw [Cardinal.mk_arrow, Cardinal.mk_real, ← Cardinal.two_power_aleph0]
  simp only [Cardinal.lift_id]
  rw [← Cardinal.power_mul,
    Cardinal.mul_eq_right (aleph0_le_mk_iterSet k) (aleph0_le_mk_iterSet k)
      Cardinal.aleph0_ne_zero]
  change (2 : Cardinal) ^ #(IterSet k) = #(Set (IterSet k))
  rw [Cardinal.mk_set]

/-- The `n`-th connected homogeneous summand `IterSet (n + 2) → ℝ`. -/
abbrev RealPow (n : ℕ) : Type := IterSet (n + 2) → ℝ

/-- Carrier of the space: `BoxRealPower.Space ⊕ Σ n : ℕ, RealPow n`. -/
abbrev Point : Type := BoxRealPower.Space ⊕ (Σ n : ℕ, RealPow n)

instance : Nonempty Point := ⟨Sum.inl ⟨0⟩⟩

instance : Nontrivial Point := ⟨⟨Sum.inl ⟨0⟩, Sum.inr ⟨0, 0⟩, by intro h; cases h⟩⟩

/-- `Point` is Hausdorff. -/
theorem t2Space : T2Space Point := by
  have : T2Space BoxRealPower.Space :=
    T2Space.of_injective_continuous (fun _ _ h ↦ BoxRealPower.Space.ext h)
      BoxRealPower.continuous_toProduct
  exact inferInstance

private theorem mk_boxRealPower : #(BoxRealPower.Space) = #(IterSet 1) := by
  have e : BoxRealPower.Space ≃ (ℕ → ℝ) :=
    { toFun := BoxRealPower.Space.coord
      invFun := BoxRealPower.Space.mk
      left_inv := fun ⟨_⟩ ↦ rfl
      right_inv := fun _ ↦ rfl }
  rw [Cardinal.mk_congr e]
  exact mk_iterSet_real_arrow 0

private theorem connectedComponent_inr (n : ℕ) (f : RealPow n) :
    connectedComponent (Sum.inr ⟨n, f⟩ : Point) =
      Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n))) := by
  let S : Set Point := Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n)))
  have hSconn : IsPreconnected S :=
    (isPreconnected_univ.image _ continuous_sigmaMk.continuousOn).image _
      continuous_inr.continuousOn
  have hSopen : IsOpen S := by
    rw [isOpen_sum_iff]
    refine ⟨?_, ?_⟩
    · have : Sum.inl ⁻¹' S = ∅ := by ext x; simp [S]
      rw [this]; exact isOpen_empty
    · have : Sum.inr ⁻¹' S = Sigma.mk n '' (univ : Set (RealPow n)) := by
        ext ⟨k, g⟩; simp [S]
      rw [this]
      exact isOpen_sigma_iff.2 fun k ↦ by
        by_cases hk : k = n
        · subst hk; convert isOpen_univ; ext g; simp
        · convert isOpen_empty; ext g; simp [hk]
  have hSclosed : IsClosed S := by
    rw [← isOpen_compl_iff, isOpen_sum_iff]
    refine ⟨?_, ?_⟩
    · have : Sum.inl ⁻¹' Sᶜ = univ := by ext x; simp [S]
      rw [this]; exact isOpen_univ
    · have : Sum.inr ⁻¹' Sᶜ = (Sigma.mk n '' (univ : Set (RealPow n)))ᶜ := by
        ext ⟨k, g⟩; simp [S]
      rw [this]
      exact isOpen_sigma_iff.2 fun k ↦ by
        by_cases hk : k = n
        · subst hk; convert isOpen_empty; ext g; simp
        · convert isOpen_univ; ext g; simp [hk]
  have hmem : (Sum.inr ⟨n, f⟩ : Point) ∈ S := ⟨⟨n, f⟩, ⟨f, mem_univ _, rfl⟩, rfl⟩
  apply Subset.antisymm
  · exact isPreconnected_connectedComponent.subset_left_of_subset_union hSopen
      hSclosed.isOpen_compl disjoint_compl_right (union_compl_self S ▸ subset_univ _)
      ⟨_, mem_connectedComponent, hmem⟩
  · exact hSconn.subset_connectedComponent hmem

private theorem mk_connectedComponent_inr (n : ℕ) (f : RealPow n) :
    #(connectedComponent (Sum.inr ⟨n, f⟩ : Point)) = #(IterSet (n + 3)) := by
  rw [connectedComponent_inr n f]
  have hinj : Injective (fun g : RealPow n ↦ (Sum.inr ⟨n, g⟩ : Point)) :=
    fun _ _ h ↦ by cases h; rfl
  have heq : Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n))) =
      range (fun g : RealPow n ↦ (Sum.inr ⟨n, g⟩ : Point)) := by
    ext p; simp [range]
  rw [heq, Cardinal.mk_range_eq _ hinj]
  exact mk_iterSet_real_arrow (n + 2)

private theorem mk_connectedComponent_inl_le (x : BoxRealPower.Space) :
    #(connectedComponent (Sum.inl x : Point)) ≤ #(IterSet 1) := by
  have hsub : connectedComponent (Sum.inl x : Point) ⊆
      range (Sum.inl : BoxRealPower.Space → Point) :=
    isPreconnected_connectedComponent.subset_left_of_subset_union isOpen_range_inl
      isClosed_range_inl.isOpen_compl disjoint_compl_right
      (union_compl_self _ ▸ subset_univ _)
      ⟨_, mem_connectedComponent, ⟨x, rfl⟩⟩
  calc #(connectedComponent (Sum.inl x : Point))
      ≤ #(range (Sum.inl : BoxRealPower.Space → Point)) := Cardinal.mk_le_mk_of_subset hsub
    _ = #(BoxRealPower.Space) := Cardinal.mk_range_eq Sum.inl Sum.inl_injective
    _ = #(IterSet 1) := mk_boxRealPower

private theorem homeomorph_image_connectedComponent (h : Point ≃ₜ Point) (p : Point) :
    h '' connectedComponent p = connectedComponent (h p) := by
  apply Subset.antisymm
  · exact (isPreconnected_connectedComponent.image _
      h.continuous.continuousOn).subset_connectedComponent ⟨p, mem_connectedComponent, rfl⟩
  · intro y hy
    refine ⟨h.symm y, ?_, h.apply_symm_apply y⟩
    have := (isPreconnected_connectedComponent.image _
      h.symm.continuous.continuousOn).subset_connectedComponent
      ⟨h p, mem_connectedComponent, h.symm_apply_apply p⟩
    exact this ⟨y, hy, rfl⟩

private theorem mk_connectedComponent_homeomorph (h : Point ≃ₜ Point) (p : Point) :
    #(connectedComponent (h p)) = #(connectedComponent p) := by
  rw [← homeomorph_image_connectedComponent h p]
  exact Cardinal.mk_image_eq h.injective

private theorem homeomorph_inr_same_index (h : Point ≃ₜ Point) (n : ℕ) (f : RealPow n) :
    ∃ g : RealPow n, h (Sum.inr ⟨n, f⟩) = Sum.inr ⟨n, g⟩ := by
  have hmk := mk_connectedComponent_homeomorph h (Sum.inr ⟨n, f⟩)
  rw [mk_connectedComponent_inr] at hmk
  cases hval : h (Sum.inr ⟨n, f⟩) with
  | inl y =>
    rw [hval] at hmk
    have hle := mk_connectedComponent_inl_le y
    rw [hmk] at hle
    exact (not_lt_of_ge hle (mk_iterSet_strictMono (by omega : 1 < n + 3))).elim
  | inr p =>
    rcases p with ⟨m, g⟩
    rw [hval, mk_connectedComponent_inr] at hmk
    have hmn : m + 3 = n + 3 := mk_iterSet_strictMono.injective hmk
    have : m = n := by omega
    subst this
    exact ⟨g, rfl⟩

private theorem homeomorph_inl_inl (h : Point ≃ₜ Point) (x : BoxRealPower.Space) :
    ∃ y : BoxRealPower.Space, h (Sum.inl x) = Sum.inl y := by
  cases hval : h (Sum.inl x) with
  | inl y => exact ⟨y, rfl⟩
  | inr p =>
    rcases p with ⟨n, g⟩
    obtain ⟨f, hf⟩ := homeomorph_inr_same_index h.symm n g
    have : (Sum.inl x : Point) = Sum.inr ⟨n, f⟩ := by
      have := congrArg h.symm hval
      rw [h.symm_apply_apply, hf] at this
      exact this
    cases this

/-- Every `Homeo(Point)`-orbit is open (precisely the clopen summands). -/
theorem openOrbitsSpace : OpenOrbitsSpace Point := by
  refine ⟨fun p ↦ ?_⟩
  cases p with
  | inl x =>
    have horb : {q : Point | ∃ h : Point ≃ₜ Point, h (Sum.inl x) = q} =
        range (Sum.inl : BoxRealPower.Space → Point) := by
      ext q
      simp only [mem_ofPred_eq, mem_range]
      constructor
      · rintro ⟨h, rfl⟩
        obtain ⟨y, hy⟩ := homeomorph_inl_inl h x
        exact ⟨y, hy.symm⟩
      · rintro ⟨y, rfl⟩
        refine ⟨Homeomorph.sumCongr (Homeomorph.addRight (y - x)) (Homeomorph.refl _), ?_⟩
        simp [Homeomorph.sumCongr]
    rw [horb]
    exact isOpen_range_inl
  | inr q =>
    rcases q with ⟨n, f⟩
    have horb : {r : Point | ∃ h : Point ≃ₜ Point, h (Sum.inr ⟨n, f⟩) = r} =
        Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n))) := by
      ext r
      simp only [mem_ofPred_eq, mem_image, mem_univ, true_and]
      constructor
      · rintro ⟨h, rfl⟩
        obtain ⟨g, hg⟩ := homeomorph_inr_same_index h n f
        exact ⟨⟨n, g⟩, ⟨g, rfl⟩, hg.symm⟩
      · rintro ⟨_, ⟨g, rfl⟩, rfl⟩
        let e : (Σ k : ℕ, RealPow k) ≃ₜ (Σ k : ℕ, RealPow k) :=
          { toFun := fun ⟨k, u⟩ ↦ ⟨k, if hk : k = n then u + (hk ▸ (g - f)) else u⟩
            invFun := fun ⟨k, u⟩ ↦ ⟨k, if hk : k = n then u - (hk ▸ (g - f)) else u⟩
            left_inv := fun ⟨k, u⟩ ↦ by
              by_cases hk : k = n
              · subst hk; simp
              · simp [hk]
            right_inv := fun ⟨k, u⟩ ↦ by
              by_cases hk : k = n
              · subst hk; simp
              · simp [hk]
            continuous_toFun := continuous_sigma fun k ↦ by
              by_cases hk : k = n
              · simp only [hk, ↓reduceDIte]
                exact continuous_sigmaMk.comp (continuous_id.add continuous_const)
              · simp only [hk, ↓reduceDIte]
                exact continuous_sigmaMk
            continuous_invFun := continuous_sigma fun k ↦ by
              by_cases hk : k = n
              · simp only [hk, ↓reduceDIte]
                exact continuous_sigmaMk.comp (continuous_id.sub continuous_const)
              · simp only [hk, ↓reduceDIte]
                exact continuous_sigmaMk }
        refine ⟨Homeomorph.sumCongr (Homeomorph.refl _) e, ?_⟩
        simp [e, Homeomorph.sumCongr]
    rw [horb, isOpen_sum_iff]
    refine ⟨?_, ?_⟩
    · have : (Sum.inl : BoxRealPower.Space → Point) ⁻¹'
          (Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n)))) = ∅ := by
        ext x; simp
      rw [this]; exact isOpen_empty
    have : (Sum.inr : (Σ k, RealPow k) → Point) ⁻¹'
        (Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n)))) =
        Sigma.mk n '' (univ : Set (RealPow n)) := by ext ⟨k, g⟩; simp
    rw [this]
    exact isOpen_sigma_iff.2 fun k ↦ by
      by_cases hk : k = n
      · subst hk; convert isOpen_univ; ext g; simp
      · convert isOpen_empty; ext g; simp [hk]

/-- `Point` has infinitely many `Homeo(Point)`-orbits. -/
theorem not_finitelyManyOrbitsSpace : ¬FinitelyManyOrbitsSpace Point := by
  intro h
  have : Finite (Quotient (homeoOrbitSetoid Point)) := h.out
  have hinj : Injective (fun n : ℕ ↦ Quotient.mk (homeoOrbitSetoid Point) (Sum.inr ⟨n, 0⟩)) := by
    intro m n hmn
    obtain ⟨e, he⟩ := Quotient.exact hmn
    obtain ⟨g, hg⟩ := homeomorph_inr_same_index e m 0
    have h1 : (Sum.inr ⟨m, g⟩ : Point) = Sum.inr ⟨n, 0⟩ := hg.symm.trans he
    injection h1 with h2
    injection h2
  have : Finite ℕ := Finite.of_injective _ hinj
  exact _root_.not_finite ℕ

/-- The compact-open topology on `Homeo(Point)` fails to make it a topological group,
inheriting the failure from the clopen summand `BoxRealPower.Space`. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup Point := by
  intro h
  apply BoxRealPower.not_compactOpenHomeoGroup
  let : TopologicalSpace (BoxRealPower.Space ≃ₜ BoxRealPower.Space) :=
    compactOpenHomeoTopology BoxRealPower.Space
  let : TopologicalSpace (Point ≃ₜ Point) := compactOpenHomeoTopology Point
  let lift : (BoxRealPower.Space ≃ₜ BoxRealPower.Space) → (Point ≃ₜ Point) :=
    fun f ↦ Homeomorph.sumCongr f (Homeomorph.refl _)
  have hAind : IsInducing (fun f : BoxRealPower.Space ≃ₜ BoxRealPower.Space ↦ f.toContinuousMap) :=
    .induced _
  have hPind : IsInducing (fun f : Point ≃ₜ Point ↦ f.toContinuousMap) := .induced _
  have hlift_cont : Continuous lift := by
    rw [continuous_iff_continuousAt]
    intro f
    rw [hPind.continuousAt_iff, ContinuousAt, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hK U hU hKU
    let KA : Set BoxRealPower.Space := Sum.inl ⁻¹' K
    let UA : Set BoxRealPower.Space := Sum.inl ⁻¹' U
    have hKA : IsCompact KA := Topology.IsClosedEmbedding.inl.isCompact_preimage hK
    have hUA : IsOpen UA := hU.preimage continuous_inl
    have hKUA : MapsTo f KA UA := fun x hx ↦ hKU (by exact hx)
    have hnhds : {g : BoxRealPower.Space ≃ₜ BoxRealPower.Space | MapsTo g KA UA} ∈ 𝓝 f := by
      have hopen : IsOpen {g : C(BoxRealPower.Space, BoxRealPower.Space) | MapsTo g KA UA} :=
        ContinuousMap.isOpen_setOfPred_mapsTo hKA hUA
      exact (hopen.preimage hAind.continuous).mem_nhds hKUA
    filter_upwards [hnhds] with g hg p hp
    cases p with
    | inl x => exact hg hp
    | inr y =>
      have := hKU hp
      simpa [lift, Homeomorph.sumCongr] using this
  have hlift_ind : IsInducing lift := by
    rw [isInducing_iff_nhds]
    intro f
    apply le_antisymm (Filter.tendsto_iff_comap.1 hlift_cont.continuousAt)
    intro S hS
    rw [hAind.nhds_eq_comap, Filter.mem_comap] at hS
    obtain ⟨T, hT, hTS⟩ := hS
    have hT' : ∀ᶠ g : BoxRealPower.Space ≃ₜ BoxRealPower.Space in
        Filter.comap lift (𝓝 (lift f)), g.toContinuousMap ∈ T := by
      have hconv : Filter.Tendsto
          (fun g : BoxRealPower.Space ≃ₜ BoxRealPower.Space ↦ g.toContinuousMap)
          (Filter.comap lift (𝓝 (lift f))) (𝓝 f.toContinuousMap) := by
        rw [ContinuousMap.tendsto_nhds_compactOpen]
        intro K hK U hU hKU
        have hK' : IsCompact (Sum.inl '' K : Set Point) := hK.image continuous_inl
        have hU' : IsOpen (Sum.inl '' U : Set Point) := Topology.IsOpenEmbedding.inl.isOpenMap U hU
        have hKU' : MapsTo (lift f) (Sum.inl '' K) (Sum.inl '' U) := by
          rintro _ ⟨x, hx, rfl⟩
          exact ⟨f x, hKU hx, rfl⟩
        have hmem : {e : Point ≃ₜ Point | MapsTo e (Sum.inl '' K) (Sum.inl '' U)} ∈ 𝓝 (lift f) :=
          ((ContinuousMap.isOpen_setOfPred_mapsTo hK' hU').preimage hPind.continuous).mem_nhds hKU'
        refine Filter.mem_comap.2 ⟨_, hmem, fun g hg x hx ↦ ?_⟩
        obtain ⟨y, hy, heq⟩ := hg ⟨x, hx, rfl⟩
        have : y = g x := Sum.inl_injective heq
        exact this ▸ hy
      exact hconv hT
    exact Filter.mem_of_superset hT' (fun g hg ↦ hTS hg)
  refine ⟨?_, ?_⟩
  · -- `continuous_comp`
    rw [hlift_ind.continuous_iff]
    have hcomp : lift ∘ (fun p : (BoxRealPower.Space ≃ₜ BoxRealPower.Space) ×
        (BoxRealPower.Space ≃ₜ BoxRealPower.Space) ↦ p.1.trans p.2) =
        (fun p : (Point ≃ₜ Point) × (Point ≃ₜ Point) ↦ p.1.trans p.2) ∘
          Prod.map lift lift := by
      funext ⟨f, g⟩
      apply Homeomorph.ext
      intro p
      cases p <;> rfl
    rw [hcomp]
    exact h.continuous_comp.comp (hlift_cont.prodMap hlift_cont)
  · -- `continuous_symm`
    rw [hlift_ind.continuous_iff]
    have hinv : lift ∘ (fun f : BoxRealPower.Space ≃ₜ BoxRealPower.Space ↦ f.symm) =
        (fun e : Point ≃ₜ Point ↦ e.symm) ∘ lift := by
      funext f
      apply Homeomorph.ext
      intro p
      cases p <;> rfl
    rw [hinv]
    exact h.continuous_symm.comp hlift_cont

end TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.OrdinalSupportHomeo
section _Consolidated_005

/-!
# Compact-open composition on the finite-support ordinal power

Swapping zero and one in finitely many coordinates gives points of the orbit of
the zero sequence. In every neighbourhood of zero these points escape any compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.FiniteSupportOrdinalPower

private theorem isolated (a : OmegaOne) (ha : IsOpen ({a} : Set OmegaOne)) :
    IsOpen ({(a : Coord)} : Set Coord) := by
  simpa using OnePoint.isOpenEmbedding_coe.isOpenMap _ ha

private theorem open_base : IsOpen ({base} : Set Coord) :=
  isolated ⊥ (by simp)

private theorem move_base : ∃ e : Coord ≃ₜ Coord, e base ≠ base := by
  classical
  let b : Coord := ((Order.succ (⊥ : OmegaOne) : OmegaOne) : Coord)
  have hb : IsOpen ({b} : Set Coord) :=
    isolated _ (OmegaOnePlusOneDoubledEndpoint.isOpen_singleton_succ _)
  have hc : Continuous (Equiv.swap base b : Coord → Coord) := by
    rw [continuous_iff_continuousAt]
    intro y
    by_cases hy : y ∈ ({base, b} : Set Coord)
    · have ho : IsOpen ({y} : Set Coord) := by
        rcases hy with rfl | hy
        · exact open_base
        · exact (show y = b from hy).symm ▸ hb
      rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp ho, tendsto_pure_left]
      exact fun _ h ↦ mem_of_mem_nhds h
    · apply continuousAt_id.congr
      filter_upwards [(isClosed_singleton.union isClosed_singleton).isOpen_compl.mem_nhds
        (show y ∈ ({base, b}ᶜ : Set Coord) from hy)] with z hz
      exact (Equiv.swap_apply_of_ne_of_ne (fun h ↦ hz (Or.inl h)) (fun h ↦ hz (Or.inr h))).symm
  refine ⟨⟨Equiv.swap base b, hc, by simpa [Equiv.symm_swap] using hc⟩, ?_⟩
  change Equiv.swap base b base ≠ base
  rw [Equiv.swap_apply_left]
  exact fun h ↦ (Order.lt_succ (⊥ : OmegaOne)).ne' (OnePoint.coe_injective h)

private noncomputable def origin : Space := ⟨fun _ ↦ base, 0, fun _ _ ↦ rfl⟩

private theorem escape_origin (K V : Set Space) (hK : IsCompact K) (hV : IsOpen V)
    (h : origin ∈ V) : ∃ e : Space ≃ₜ Space, e origin ∈ V ∧ e origin ∉ K := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hV
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hW origin.val h
  let J := {i : ℕ // i ∉ I}
  let U : J → Set Space := fun i ↦ ev i.val ⁻¹' {base}
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U
    (fun i ↦ open_base.preimage (continuous_ev i.val)) (by
      intro x _
      obtain ⟨n, hn⟩ := x.property
      obtain ⟨i, hi⟩ := exists_gt (max n (I.sup id))
      have hi' : i ∉ I := fun h ↦ (max_lt_iff.mp hi).2.not_ge (Finset.le_sup (f := id) h)
      exact mem_iUnion.mpr ⟨⟨i, hi'⟩, hn i (max_lt_iff.mp hi).1.le⟩)
  let t := s.image (fun i ↦ i.val)
  obtain ⟨σ, hσ⟩ := move_base
  let e : (ℕ → Coord) ≃ₜ (ℕ → Coord) :=
    Homeomorph.piCongrRight (fun i ↦ if i ∈ t then σ else Homeomorph.refl Coord)
  have eval (x : ℕ → Coord) (i : ℕ) :
      e x i = (if i ∈ t then σ else Homeomorph.refl Coord) (x i) := rfl
  have preserves (x : ℕ → Coord) :
      (∃ n, ∀ i ≥ n, x i = base) ↔ ∃ n, ∀ i ≥ n, e x i = base := by
    have eq (i : ℕ) (hi : i > t.sup id) : e x i = x i := by
      rw [eval, ite_eq_right (show i ∉ t from fun h ↦ hi.not_ge (Finset.le_sup (f := id) h))]
      rfl
    constructor <;> rintro ⟨n, hn⟩ <;> refine ⟨max n (t.sup id + 1), fun i hi ↦ ?_⟩
    · exact (eq i (max_le_iff.mp hi).2).trans (hn i (max_le_iff.mp hi).1)
    · exact (eq i (max_le_iff.mp hi).2).symm.trans (hn i (max_le_iff.mp hi).1)
  refine ⟨e.subtype preserves, hsub ?_, ?_⟩
  · intro i hi
    have hit : i ∉ t := by
      intro h
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp h
      exact j.property hi
    change e origin.val i ∈ u i
    rw [eval, ite_eq_right hit]
    exact (hu i hi).2
  · intro hk
    obtain ⟨i, hi, hzero⟩ := mem_iUnion₂.mp (hs hk)
    change e origin.val i.val = base at hzero
    rw [eval, ite_eq_left (Finset.mem_image_of_mem _ hi)] at hzero
    exact hσ hzero

/-- Composition is discontinuous for the compact-open topology on the homeomorphism group. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup Space := by
  apply HomeoGroups.not_compactOpenHomeoGroup_of_escaping_orbit origin
  rintro _ ⟨f, rfl⟩ K V hK hV hz
  obtain ⟨e, he, hn⟩ := escape_origin (f ⁻¹' K) (f ⁻¹' V)
    (f.isCompact_preimage.mpr hK) (hV.preimage f.continuous) hz
  exact ⟨f (e origin), he, hn, e.trans f, rfl⟩

end TopologyByExample.FiniteSupportOrdinalPower

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.RigidCompactCombAttachment
section _Consolidated_006

/-!
# A rigid compact contractible space which is not locally connected

Crossing a connected space with the interval removes its cut points. The rigid
attachment construction then supplies a rigid space which retracts onto the
original space. Starting from the compact planar comb, the result is compact,
metrizable and contractible. It cannot be locally connected, since the comb is
its continuous image and every continuous surjection between compact Hausdorff
spaces is a quotient map.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/
public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Spaces.RigidCompactCombAttachment

/-- No point cuts the product of two nontrivial preconnected spaces. -/
theorem preconnected_punctured_product {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [PreconnectedSpace X] [PreconnectedSpace Y] [Nontrivial X] [Nontrivial Y] (p : X × Y) :
    IsPreconnected ({p}ᶜ : Set (X × Y)) := by
  obtain ⟨a, ha⟩ := exists_ne p.1
  obtain ⟨b, hb⟩ := exists_ne p.2
  let col (x : X) : Set (X × Y) := {x} ×ˢ univ
  let row (y : Y) : Set (X × Y) := univ ×ˢ {y}
  have hcol (x : X) : IsPreconnected (col x) := isPreconnected_singleton.prod isPreconnected_univ
  have hrow (y : Y) : IsPreconnected (row y) := isPreconnected_univ.prod isPreconnected_singleton
  have hC {x} (hx : x ≠ p.1) : col x ⊆ {p}ᶜ := by
    rintro z hz rfl
    exact hx (mem_singleton_iff.1 hz.1).symm
  have hR {y} (hy : y ≠ p.2) : row y ⊆ {p}ᶜ := by
    rintro z hz rfl
    exact hy (mem_singleton_iff.1 hz.2).symm
  apply isPreconnected_of_forall (a, b)
  rintro ⟨x, y⟩ hxy
  by_cases hx : x = p.1
  · have hy : y ≠ p.2 := fun h ↦ hxy (Prod.ext hx h)
    refine ⟨col a ∪ row y, union_subset (hC ha) (hR hy), Or.inl ⟨rfl, trivial⟩,
      Or.inr ⟨trivial, rfl⟩, (hcol a).union (a, y) ⟨rfl, trivial⟩ ⟨trivial, rfl⟩ (hrow y)⟩
  · refine ⟨row b ∪ col x, union_subset (hR hb) (hC hx), Or.inl ⟨trivial, rfl⟩,
      Or.inr ⟨rfl, trivial⟩, (hrow b).union (x, b) ⟨trivial, rfl⟩ ⟨rfl, trivial⟩ (hcol x)⟩

/-- An infinite separable Hausdorff space has an injective dense sequence. -/
private theorem dense_injection (X : Type*) [TopologicalSpace X] [SeparableSpace X]
    [T1Space X] [Infinite X] : ∃ d : ℕ → X, Injective d ∧ Dense (range d) := by
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense X
  have : Countable S := hSc.to_subtype
  have : Infinite S := hSd.infinite.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ S) := nonempty_equiv_of_countable
  exact ⟨Subtype.val ∘ e, Subtype.val_injective.comp e.injective,
    by simpa [range_comp, e.surjective.range_eq] using hSd⟩

private theorem combProd_infinite : Infinite (CombSpace × unitInterval) :=
  have : Infinite unitInterval := Set.infinite_coe_iff.mpr (Set.Icc_infinite zero_lt_one)
  Infinite.of_injective (fun t : unitInterval ↦ (CombSpace.origin, t))
    (fun _ _ h ↦ congrArg Prod.snd h)

private theorem exists_combProdDenseSeq :
    ∃ d : ℕ → CombSpace × unitInterval, Injective d ∧ Dense (range d) :=
  let : Infinite (CombSpace × unitInterval) := combProd_infinite
  dense_injection (CombSpace × unitInterval)

/-- A chosen dense injection `ℕ → CombSpace × I`. -/
public noncomputable def combProdDenseSeq : ℕ → CombSpace × unitInterval :=
  exists_combProdDenseSeq.choose

private theorem combProdDenseSeq_injective : Injective combProdDenseSeq :=
  exists_combProdDenseSeq.choose_spec.1

private theorem combProdDenseSeq_dense : Dense (range combProdDenseSeq) :=
  exists_combProdDenseSeq.choose_spec.2

/-- A rigid, compact, contractible Polish space obtained by rigid attachment to
`CombSpace × I`. -/
public abbrev Space : Type := RigidAttachment (CombSpace × unitInterval) combProdDenseSeq

/-- `Space` is compact. -/
public theorem compactSpace : CompactSpace Space := RigidAttachment.compactSpace

/-- `Space` is Polish. -/
public theorem polishSpace : PolishSpace Space := RigidAttachment.polishSpace

/-- `Space` is separable. -/
public theorem separableSpace : SeparableSpace Space :=
  let := polishSpace; inferInstance

/-- `Space` is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space :=
  let := polishSpace; inferInstance

/-- `Space` is contractible. -/
public theorem contractibleSpace : ContractibleSpace Space := by
  have : ContractibleSpace unitInterval := PolishSpaces.unitInterval_contractible
  exact RigidAttachment.contractibleSpace

/-- `Space` is rigid. -/
public theorem rigidSpace : RigidSpace Space :=
  RigidAttachment.rigidSpace preconnected_punctured_product
    combProdDenseSeq_injective combProdDenseSeq_dense

/-- `Space` is not locally connected. -/
public theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace Space := by
  let r : Space → CombSpace := Prod.fst ∘ RigidAttachment.baseRetract
  have hr : Continuous r := continuous_fst.comp RigidAttachment.baseRetract.continuous
  have hs : Surjective r := fun x ↦ ⟨RigidAttachment.baseIncl (d := combProdDenseSeq) (x, 0), rfl⟩
  have : CompactSpace Space := compactSpace
  intro hl
  exact CombSpace.not_locallyConnectedSpace
    ((IsQuotientMap.of_surjective_continuous hs hr).isCoinducing.locallyConnectedSpace)

/-- A rigid, compact, contractible Polish space with no local connectedness. -/
public theorem exists_rigid_compact_contractible_not_locallyConnected :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ PolishSpace Y ∧
      ContractibleSpace Y ∧ RigidSpace Y ∧ ¬LocallyConnectedSpace Y :=
  ⟨Space, inferInstance, compactSpace, polishSpace, contractibleSpace, rigidSpace,
    not_locallyConnectedSpace⟩

end TopologyByExample.Spaces.RigidCompactCombAttachment

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.IntegerShiftRigidSpace
section _Consolidated_007

/-!
# Integer-shift chain of rigid squares

A $\mathbb{Z}$-indexed chain of copies of `RigidSquare`, identifying the corner $(1,1)$ of copy
$m$ with the corner $(0,0)$ of copy $m + 1$. A point disconnects the chain into two non-compact
open sets if and only if it is one of the gluing points $g_m$. Hence every homeomorphism permutes
the gluing points and the open interiors of the copies; by rigidity of `RigidSquare` it restricts
to the canonical identification on each copy and is therefore an integer shift. Thus the space is
Hausdorff with $\operatorname{Homeo}(X) \cong \mathbb{Z}$ (countable, abelian, non-torsion).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Spaces.IntegerShiftRigidSpace

/-- The lower-left base corner `(0, 0)` of `RigidSquare`. -/
noncomputable def ptA : RigidSquare := RigidAttachment.baseIncl ((0 : I), (0 : I))

/-- The upper-right base corner `(1, 1)` of `RigidSquare`. -/
noncomputable def ptB : RigidSquare := RigidAttachment.baseIncl ((1 : I), (1 : I))

private theorem ptA_ne_ptB : ptA ≠ ptB := fun h ↦
  zero_ne_one (congrArg (fun p : RigidSquare ↦ (RigidAttachment.baseRetract p).1) h)

/-- Carrier of the `ℤ`-chain of rigid squares: each point has a unique representative
`(m, x)` with `x ≠ ptB`. -/
abbrev Point : Type := ℤ × {x : RigidSquare // x ≠ ptB}

/-- The `m`-th gluing point `[(m, ptA)] = [(m - 1, ptB)]`. -/
noncomputable def glue (m : ℤ) : Point := (m, ⟨ptA, ptA_ne_ptB⟩)

instance : Nonempty Point := ⟨glue 0⟩

instance : Nontrivial Point := ⟨⟨glue 0, glue 1, by simp [glue]⟩⟩

/-- Canonical inclusion of the `m`-th copy of `RigidSquare` into `Point`. -/
noncomputable def copy (m : ℤ) (x : RigidSquare) : Point := by
  classical
  exact if hx : x = ptB then glue (m + 1) else (m, ⟨x, hx⟩)

private theorem copy_ptA (m : ℤ) : copy m ptA = glue m := by
  simp [copy, glue, ptA_ne_ptB]

private theorem copy_ptB (m : ℤ) : copy m ptB = glue (m + 1) := by
  simp [copy]

private theorem copy_injective (m : ℤ) : Injective (copy m) := by
  intro x y hxy
  by_cases hx : x = ptB <;> by_cases hy : y = ptB
  · exact hx.trans hy.symm
  · simp only [copy, hx, hy, ↓reduceDIte, glue] at hxy
    have hm : m + 1 = m := congrArg Prod.fst hxy
    omega
  · simp only [copy, hx, hy, ↓reduceDIte, glue] at hxy
    have hm : m = m + 1 := congrArg Prod.fst hxy
    omega
  · simp only [copy, hx, hy, ↓reduceDIte] at hxy
    exact congrArg Subtype.val (congrArg Prod.snd hxy)

/-- Weak topology induced by the copies `copy m : RigidSquare → Point`. -/
instance : TopologicalSpace Point where
  IsOpen U := ∀ m : ℤ, IsOpen (copy m ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hU hV m := (hU m).inter (hV m)
  isOpen_sUnion F hF m := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ hF U hU m

/-- `Point` is nonempty. -/
instance nonempty : Nonempty Point := ⟨glue 0⟩

/-- `Point` is nontrivial. -/
instance nontrivial : Nontrivial Point :=
  ⟨⟨glue 0, glue 1, fun h ↦ by
    have := congrArg Prod.fst h
    simp [glue] at this⟩⟩

private theorem continuous_copy (m : ℤ) : Continuous (copy m) := by
  rw [continuous_def]
  intro U hU
  exact hU m

private theorem isOpen_interior_image (m : ℤ) {V : Set RigidSquare} (hV : IsOpen V)
    (hA : ptA ∉ V) (hB : ptB ∉ V) : IsOpen (copy m '' V) := by
  intro k
  by_cases hkm : k = m
  · subst hkm
    rw [preimage_image_eq _ (copy_injective k)]
    exact hV
  · convert isOpen_empty
    ext x
    simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
    intro y hy hxy
    have hyB : y ≠ ptB := fun h ↦ hB (h ▸ hy)
    have hyA : y ≠ ptA := fun h ↦ hA (h ▸ hy)
    by_cases hxB : x = ptB
    · simp only [copy, hyB, hxB, ↓reduceDIte, glue] at hxy
      exact hyA (congrArg Subtype.val (congrArg Prod.snd hxy))
    · simp only [copy, hyB, hxB, ↓reduceDIte] at hxy
      exact hkm (congrArg Prod.fst hxy).symm

private theorem isOpen_glue_nbhd (m : ℤ) {U V : Set RigidSquare} (hU : IsOpen U) (hV : IsOpen V)
    (hUA : ptA ∈ U) (hUB : ptB ∉ U) (hVA : ptA ∉ V) (hVB : ptB ∈ V) :
    IsOpen (copy (m - 1) '' V ∪ copy m '' U) := by
  intro k
  by_cases hk1 : k = m - 1
  · subst hk1
    have hpre : copy (m - 1) ⁻¹' (copy (m - 1) '' V ∪ copy m '' U) = V := by
      ext x
      simp only [mem_preimage, mem_union, mem_image]
      constructor
      · rintro (⟨y, hy, hxy⟩ | ⟨y, hy, hxy⟩)
        · exact (copy_injective (m - 1) hxy) ▸ hy
        · have hyB : y ≠ ptB := fun h ↦ hUB (h ▸ hy)
          by_cases hxB : x = ptB
          · exact hxB ▸ hVB
          · simp only [copy, hyB, hxB, ↓reduceDIte] at hxy
            have := congrArg Prod.fst hxy; omega
      · intro hx; exact Or.inl ⟨x, hx, rfl⟩
    rw [hpre]; exact hV
  · by_cases hk2 : k = m
    · rw [hk2]
      have hpre : copy m ⁻¹' (copy (m - 1) '' V ∪ copy m '' U) = U := by
        ext x
        simp only [mem_preimage, mem_union, mem_image]
        constructor
        · rintro (⟨y, hy, hxy⟩ | ⟨y, hy, hxy⟩)
          · by_cases hyB : y = ptB
            · subst hyB
              rw [copy_ptB, sub_add_cancel] at hxy
              have hxA : x = ptA := by
                rw [← copy_ptA m] at hxy
                exact (copy_injective m hxy).symm
              exact hxA ▸ hUA
            · by_cases hxB : x = ptB
              · simp only [copy, hyB, hxB, ↓reduceDIte, glue] at hxy
                have := congrArg Prod.fst hxy; omega
              · simp only [copy, hyB, hxB, ↓reduceDIte] at hxy
                have := congrArg Prod.fst hxy; omega
          · exact (copy_injective m hxy) ▸ hy
        · intro hx; exact Or.inr ⟨x, hx, rfl⟩
      rw [hpre]; exact hU
    · convert isOpen_empty
      ext x
      simp only [mem_preimage, mem_union, mem_image, mem_empty_iff_false, iff_false, not_or,
        not_exists, not_and]
      refine ⟨fun y hy hxy ↦ ?_, fun y hy hxy ↦ ?_⟩
      · have hyA : y ≠ ptA := fun h ↦ hVA (h ▸ hy)
        by_cases hyB : y = ptB
        · subst hyB; rw [copy_ptB, sub_add_cancel] at hxy
          by_cases hxB : x = ptB
          · simp only [copy, hxB, ↓reduceDIte, glue] at hxy
            have := congrArg Prod.fst hxy; omega
          · simp only [copy, hxB, ↓reduceDIte, glue] at hxy
            exact hk2 (congrArg Prod.fst hxy).symm
        · by_cases hxB : x = ptB
          · simp only [copy, hyB, hxB, ↓reduceDIte, glue] at hxy
            exact hyA (congrArg Subtype.val (congrArg Prod.snd hxy))
          · simp only [copy, hyB, hxB, ↓reduceDIte] at hxy
            exact hk1 (congrArg Prod.fst hxy).symm
      · have hyB : y ≠ ptB := fun h ↦ hUB (h ▸ hy)
        by_cases hxB : x = ptB
        · simp only [copy, hyB, hxB, ↓reduceDIte, glue] at hxy
          have := congrArg Prod.fst hxy; omega
        · simp only [copy, hyB, hxB, ↓reduceDIte] at hxy
          exact hk2 (congrArg Prod.fst hxy).symm

/-- `Point` is Hausdorff. -/
theorem t2Space : T2Space Point := by
  have hT2 : T2Space RigidSquare := RigidAttachment.t2Space
  refine ⟨fun p q hpq ↦ ?_⟩
  rcases p with ⟨m, ⟨x, hxB⟩⟩
  rcases q with ⟨n, ⟨y, hyB⟩⟩
  by_cases hxA : x = ptA <;> by_cases hyA : y = ptA
  · subst hxA; subst hyA
    have hmn : m ≠ n := fun h ↦ hpq (Prod.ext h rfl)
    obtain ⟨U1, V1, hU1, hV1, hA1, hB1, hD1⟩ := t2_separation ptA_ne_ptB
    refine ⟨copy (m - 1) '' V1 ∪ copy m '' U1, copy (n - 1) '' V1 ∪ copy n '' U1,
      isOpen_glue_nbhd m hU1 hV1 hA1 (Set.disjoint_left.1 hD1.symm hB1)
        (Set.disjoint_left.1 hD1 hA1) hB1,
      isOpen_glue_nbhd n hU1 hV1 hA1 (Set.disjoint_left.1 hD1.symm hB1)
        (Set.disjoint_left.1 hD1 hA1) hB1,
      Or.inr ⟨ptA, hA1, copy_ptA m⟩, Or.inr ⟨ptA, hA1, copy_ptA n⟩, ?_⟩
    refine Set.disjoint_left.2 fun z hz1 hz2 ↦ ?_
    have hcopy_disj : ∀ k₁ k₂ u₁ u₂, u₁ ∈ U1 → u₂ ∈ U1 → copy k₁ u₁ = copy k₂ u₂ → k₁ = k₂ := by
      intro k₁ k₂ u₁ u₂ hu₁ hu₂ heq
      have h1 : u₁ ≠ ptB := fun h ↦ Set.disjoint_left.1 hD1 hu₁ (h ▸ hB1)
      have h2 : u₂ ≠ ptB := fun h ↦ Set.disjoint_left.1 hD1 hu₂ (h ▸ hB1)
      simp only [copy, h1, h2, ↓reduceDIte] at heq
      exact congrArg Prod.fst heq
    have hcopyV_disj : ∀ k₁ k₂ v₁ v₂, v₁ ∈ V1 → v₂ ∈ V1 → copy k₁ v₁ = copy k₂ v₂ → k₁ = k₂ := by
      intro k₁ k₂ v₁ v₂ hv₁ hv₂ heq
      have h1 : v₁ ≠ ptA := fun h ↦ Set.disjoint_left.1 hD1 (h ▸ hA1) hv₁
      have h2 : v₂ ≠ ptA := fun h ↦ Set.disjoint_left.1 hD1 (h ▸ hA1) hv₂
      by_cases hb1 : v₁ = ptB <;> by_cases hb2 : v₂ = ptB
      · simp only [copy, hb1, hb2, ↓reduceDIte, glue] at heq
        have := congrArg Prod.fst heq; omega
      · simp only [copy, hb1, hb2, ↓reduceDIte, glue] at heq
        exact absurd (congrArg Subtype.val (congrArg Prod.snd heq)).symm h2
      · simp only [copy, hb1, hb2, ↓reduceDIte, glue] at heq
        exact absurd (congrArg Subtype.val (congrArg Prod.snd heq)) h1
      · simp only [copy, hb1, hb2, ↓reduceDIte] at heq
        exact congrArg Prod.fst heq
    have hcopyUV : ∀ k₁ k₂ u v, u ∈ U1 → v ∈ V1 → k₁ ≠ k₂ + 1 → copy k₁ u = copy k₂ v → False := by
      intro k₁ k₂ u v hu hv hne heq
      have huB : u ≠ ptB := fun h ↦ Set.disjoint_left.1 hD1 hu (h ▸ hB1)
      have hvA : v ≠ ptA := fun h ↦ Set.disjoint_left.1 hD1 (h ▸ hA1) hv
      by_cases hvB : v = ptB
      · subst hvB; simp only [copy, huB, ↓reduceDIte, glue] at heq
        exact hne (congrArg Prod.fst heq)
      · simp only [copy, huB, hvB, ↓reduceDIte] at heq
        have huv : u = v := congrArg Subtype.val (congrArg Prod.snd heq)
        exact Set.disjoint_left.1 hD1 hu (huv ▸ hv)
    rcases hz1 with ⟨v₁, hv₁, rfl⟩ | ⟨u₁, hu₁, rfl⟩ <;>
    rcases hz2 with ⟨v₂, hv₂, heq⟩ | ⟨u₂, hu₂, heq⟩
    · exact hmn (by have := hcopyV_disj _ _ _ _ hv₁ hv₂ heq.symm; omega)
    · exact hcopyUV n (m - 1) u₂ v₁ hu₂ hv₁ (by omega) heq
    · exact hcopyUV m (n - 1) u₁ v₂ hu₁ hv₂ (by omega) heq.symm
    · exact hmn (hcopy_disj _ _ _ _ hu₁ hu₂ heq.symm)
  · subst hxA
    obtain ⟨U1, W1, hU1, hW1, hA1, hy1, hD1⟩ := t2_separation (Ne.symm hyA)
    obtain ⟨V1, W2, hV1, hW2, hB1, hy2, hD2⟩ := t2_separation (Ne.symm hyB)
    obtain ⟨U2, V2, hU2, hV2, hA2, hB2, hD3⟩ := t2_separation ptA_ne_ptB
    let U := U1 ∩ U2
    let V := V1 ∩ V2
    let W := W1 ∩ W2
    refine ⟨copy (m - 1) '' V ∪ copy m '' U, copy n '' W,
      isOpen_glue_nbhd m (hU1.inter hU2) (hV1.inter hV2) ⟨hA1, hA2⟩
        (fun h ↦ Set.disjoint_left.1 hD3 h.2 hB2) (fun h ↦ Set.disjoint_left.1 hD3 hA2 h.2)
        ⟨hB1, hB2⟩,
      isOpen_interior_image n (hW1.inter hW2) (fun h ↦ Set.disjoint_left.1 hD1 hA1 h.1)
        (fun h ↦ Set.disjoint_left.1 hD2 hB1 h.2),
      Or.inr ⟨ptA, ⟨hA1, hA2⟩, copy_ptA m⟩, ⟨y, ⟨hy1, hy2⟩, by simp [copy, hyB]⟩, ?_⟩
    refine Set.disjoint_left.2 fun z hz1 ⟨w, hw, hwz⟩ ↦ ?_
    have hwA : w ≠ ptA := fun h ↦ Set.disjoint_left.1 hD1 hA1 (h ▸ hw.1)
    have hwB : w ≠ ptB := fun h ↦ Set.disjoint_left.1 hD2 hB1 (h ▸ hw.2)
    rcases hz1 with ⟨v, hv, hvz⟩ | ⟨u, hu, huz⟩
    · have heq := hvz.trans hwz.symm
      by_cases hvB : v = ptB
      · simp only [copy, hvB, hwB, ↓reduceDIte, glue] at heq
        exact hwA (congrArg Subtype.val (congrArg Prod.snd heq)).symm
      · simp only [copy, hvB, hwB, ↓reduceDIte] at heq
        have hvw : v = w := congrArg Subtype.val (congrArg Prod.snd heq)
        exact Set.disjoint_left.1 hD2 hv.1 (hvw ▸ hw.2)
    · have heq := huz.trans hwz.symm
      have huB : u ≠ ptB := fun h ↦ Set.disjoint_left.1 hD3 hu.2 (h ▸ hB2)
      simp only [copy, huB, hwB, ↓reduceDIte] at heq
      have huw : u = w := congrArg Subtype.val (congrArg Prod.snd heq)
      exact Set.disjoint_left.1 hD1 hu.1 (huw ▸ hw.1)
  · subst hyA
    obtain ⟨U1, W1, hU1, hW1, hA1, hx1, hD1⟩ := t2_separation (Ne.symm hxA)
    obtain ⟨V1, W2, hV1, hW2, hB1, hx2, hD2⟩ := t2_separation (Ne.symm hxB)
    obtain ⟨U2, V2, hU2, hV2, hA2, hB2, hD3⟩ := t2_separation ptA_ne_ptB
    let U := U1 ∩ U2
    let V := V1 ∩ V2
    let W := W1 ∩ W2
    refine ⟨copy m '' W, copy (n - 1) '' V ∪ copy n '' U,
      isOpen_interior_image m (hW1.inter hW2) (fun h ↦ Set.disjoint_left.1 hD1 hA1 h.1)
        (fun h ↦ Set.disjoint_left.1 hD2 hB1 h.2),
      isOpen_glue_nbhd n (hU1.inter hU2) (hV1.inter hV2) ⟨hA1, hA2⟩
        (fun h ↦ Set.disjoint_left.1 hD3 h.2 hB2) (fun h ↦ Set.disjoint_left.1 hD3 hA2 h.2)
        ⟨hB1, hB2⟩,
      ⟨x, ⟨hx1, hx2⟩, by simp [copy, hxB]⟩, Or.inr ⟨ptA, ⟨hA1, hA2⟩, copy_ptA n⟩, ?_⟩
    refine Set.disjoint_left.2 fun z ⟨w, hw, hwz⟩ hz2 ↦ ?_
    have hwA : w ≠ ptA := fun h ↦ Set.disjoint_left.1 hD1 hA1 (h ▸ hw.1)
    have hwB : w ≠ ptB := fun h ↦ Set.disjoint_left.1 hD2 hB1 (h ▸ hw.2)
    rcases hz2 with ⟨v, hv, hvz⟩ | ⟨u, hu, huz⟩
    · have heq := hvz.trans hwz.symm
      by_cases hvB : v = ptB
      · simp only [copy, hvB, hwB, ↓reduceDIte, glue] at heq
        exact hwA (congrArg Subtype.val (congrArg Prod.snd heq)).symm
      · simp only [copy, hvB, hwB, ↓reduceDIte] at heq
        have hvw : v = w := congrArg Subtype.val (congrArg Prod.snd heq)
        exact Set.disjoint_left.1 hD2 hv.1 (hvw ▸ hw.2)
    · have heq := huz.trans hwz.symm
      have huB : u ≠ ptB := fun h ↦ Set.disjoint_left.1 hD3 hu.2 (h ▸ hB2)
      simp only [copy, huB, hwB, ↓reduceDIte] at heq
      have huw : u = w := congrArg Subtype.val (congrArg Prod.snd heq)
      exact Set.disjoint_left.1 hD1 hu.1 (huw ▸ hw.1)
  · by_cases hmn : m = n
    · subst hmn
      have hxy : x ≠ y := fun h ↦ hpq (Prod.ext rfl (Subtype.ext h))
      obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
      let U' := U \ {ptA, ptB}
      let V' := V \ {ptA, ptB}
      have hclAB : IsClosed ({ptA, ptB} : Set RigidSquare) :=
        (isClosed_singleton).union isClosed_singleton
      refine ⟨copy m '' U', copy m '' V',
        isOpen_interior_image m (hU.sdiff hclAB) (fun h ↦ h.2 (Or.inl rfl))
          (fun h ↦ h.2 (Or.inr rfl)),
        isOpen_interior_image m (hV.sdiff hclAB) (fun h ↦ h.2 (Or.inl rfl))
          (fun h ↦ h.2 (Or.inr rfl)),
        ⟨x, ⟨hxU, by simp [hxA, hxB]⟩, by simp [copy, hxB]⟩,
        ⟨y, ⟨hyV, by simp [hyA, hyB]⟩, by simp [copy, hyB]⟩, ?_⟩
      refine Set.disjoint_left.2 ?_
      rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, heq⟩
      exact Set.disjoint_left.1 hUV hu.1 ((copy_injective m heq.symm) ▸ hv.1)
    · have hclAB : IsClosed ({ptA, ptB} : Set RigidSquare) :=
        isClosed_singleton.union isClosed_singleton
      refine ⟨copy m '' ({ptA, ptB}ᶜ : Set RigidSquare), copy n '' ({ptA, ptB}ᶜ : Set RigidSquare),
        isOpen_interior_image m hclAB.isOpen_compl (fun h ↦ h (Or.inl rfl))
          (fun h ↦ h (Or.inr rfl)),
        isOpen_interior_image n hclAB.isOpen_compl (fun h ↦ h (Or.inl rfl))
          (fun h ↦ h (Or.inr rfl)),
        ⟨x, by simp [hxA, hxB], by simp [copy, hxB]⟩,
        ⟨y, by simp [hyA, hyB], by simp [copy, hyB]⟩, ?_⟩
      refine Set.disjoint_left.2 ?_
      rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, heq⟩
      have huB : u ≠ ptB := fun h ↦ hu (Or.inr h)
      have hvB : v ≠ ptB := fun h ↦ hv (Or.inr h)
      simp only [copy, huB, hvB, ↓reduceDIte] at heq
      exact hmn (congrArg Prod.fst heq).symm

/-! ### The integer shift homeomorphism (infinite order) -/

/-- The `+1` shift homeomorphism `(m, x) ↦ (m + 1, x)`. -/
def shift : Point ≃ₜ Point where
  toFun p := (p.1 + 1, p.2)
  invFun p := (p.1 - 1, p.2)
  left_inv p := by ext <;> simp
  right_inv p := by ext <;> simp
  continuous_toFun := by
    rw [continuous_def]
    intro U hU m
    have hpre : copy m ⁻¹' ((fun p : Point ↦ (p.1 + 1, p.2)) ⁻¹' U) = copy (m + 1) ⁻¹' U := by
      ext x
      by_cases hx : x = ptB <;> simp [copy, glue, hx]
    rw [hpre]; exact hU (m + 1)
  continuous_invFun := by
    rw [continuous_def]
    intro U hU m
    have hpre : copy m ⁻¹' ((fun p : Point ↦ (p.1 - 1, p.2)) ⁻¹' U) = copy (m - 1) ⁻¹' U := by
      ext x
      by_cases hx : x = ptB
      · simp [copy, glue, hx]
      · simp [copy, hx]
    rw [hpre]; exact hU (m - 1)

/-- `Point` does not have a torsion homeomorphism group: `shift` has infinite order. -/
theorem not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup Point := by
  intro htor
  obtain ⟨n, hn, hpow⟩ := htor.out shift
  have hiter : ∀ k : ℕ, (shift : Point → Point)^[k] (glue 0) = glue k := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [Function.iterate_succ_apply', ih]
      simp [shift, glue]
  have h1 := congrFun hpow (glue 0)
  rw [hiter n] at h1
  have h2 := congrArg Prod.fst h1
  simp [glue] at h2
  omega

/-! ### Every homeomorphism is an integer shift (countability) -/

/-- Left half-chain `{p | p.1 < m}`. -/
private def leftHalf (m : ℤ) : Set Point := {p | p.1 < m}

/-- Right half-chain `{p | m ≤ p.1} \ {glue m}`. -/
private noncomputable def rightHalf (m : ℤ) : Set Point := {p | m ≤ p.1} \ {glue m}

private theorem isOpen_leftHalf (m : ℤ) : IsOpen (leftHalf m) := by
  intro k
  by_cases hk : k < m - 1
  · convert isOpen_univ; ext x
    by_cases hx : x = ptB <;> simp [copy, glue, leftHalf, hx] <;> omega
  · by_cases hkeq : k = m - 1
    · subst hkeq
      have hpre : copy (m - 1) ⁻¹' leftHalf m = ({ptB}ᶜ : Set RigidSquare) := by
        ext x; by_cases hx : x = ptB <;> simp [copy, glue, leftHalf, hx]
      rw [hpre]
      have : T2Space RigidSquare := RigidAttachment.t2Space
      exact isClosed_singleton.isOpen_compl
    · convert isOpen_empty; ext x
      by_cases hx : x = ptB <;> simp [copy, glue, leftHalf, hx] <;> omega

private theorem isOpen_rightHalf (m : ℤ) : IsOpen (rightHalf m) := by
  intro k
  by_cases hk : m < k
  · convert isOpen_univ; ext x
    by_cases hx : x = ptB
    · simp only [mem_preimage, copy, hx, ↓reduceDIte, rightHalf, mem_sdiff, mem_ofPred_eq,
        mem_singleton_iff, glue, mem_univ, iff_true]
      refine ⟨by omega, fun h ↦ by have := congrArg Prod.fst h; omega⟩
    · simp only [mem_preimage, copy, hx, ↓reduceDIte, rightHalf, mem_sdiff, mem_ofPred_eq,
        mem_singleton_iff, glue, mem_univ, iff_true]
      refine ⟨by omega, fun h ↦ by have := congrArg Prod.fst h; omega⟩
  · by_cases hkeq : k = m
    · rw [hkeq]
      have hpre : copy m ⁻¹' rightHalf m = ({ptA}ᶜ : Set RigidSquare) := by
        ext x
        by_cases hx : x = ptB
        · subst hx
          simp only [mem_preimage, copy_ptB, rightHalf, mem_sdiff, mem_ofPred_eq,
            mem_singleton_iff, glue, mem_compl_iff, ptA_ne_ptB.symm, not_false_eq_true, iff_true]
          exact ⟨by omega, fun h ↦ by have := congrArg Prod.fst h; omega⟩
        · simp [copy, rightHalf, glue, hx]
      rw [hpre]
      have : T2Space RigidSquare := RigidAttachment.t2Space
      exact isClosed_singleton.isOpen_compl
    · convert isOpen_empty; ext x
      by_cases hx : x = ptB
      · simp only [mem_preimage, copy, hx, ↓reduceDIte, rightHalf, mem_sdiff, mem_ofPred_eq,
          mem_singleton_iff, glue, mem_empty_iff_false, iff_false, not_and, not_not]
        intro hle; exact Prod.ext (by omega) rfl
      · simp only [mem_preimage, copy, hx, ↓reduceDIte, rightHalf, mem_sdiff, mem_ofPred_eq,
          mem_singleton_iff, glue, mem_empty_iff_false, iff_false, not_and, not_not]
        intro hle; omega

private theorem not_isCompact_leftHalf (m : ℤ) : ¬IsCompact (leftHalf m) := by
  intro hc
  let U : ℕ → Set Point := fun n ↦ rightHalf (m - (n : ℤ) - 1)
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ isOpen_rightHalf _
  have hcov : leftHalf m ⊆ ⋃ n, U n := by
    intro p hp
    refine mem_iUnion.2 ⟨(m - p.1).toNat, ?_⟩
    have hlt : p.1 < m := hp
    have h1 : m - ((m - p.1).toNat : ℤ) = p.1 := by omega
    refine ⟨by change m - ((m - p.1).toNat : ℤ) - 1 ≤ p.1; omega, fun heq ↦ ?_⟩
    have := congrArg Prod.fst heq
    simp [glue] at this
    omega
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hUo hcov
  let N : ℕ := t.sup id + 1
  have hmem : glue (m - (N : ℤ) - 1) ∈ leftHalf m := by
    change m - (N : ℤ) - 1 < m; omega
  obtain ⟨n, hn, hgn⟩ := mem_iUnion₂.1 (ht hmem)
  have hnle : n ≤ t.sup id := Finset.le_sup (f := id) hn
  have hge : m - (n : ℤ) - 1 ≤ m - (N : ℤ) - 1 := hgn.1
  omega

private theorem not_isCompact_rightHalf (m : ℤ) : ¬IsCompact (rightHalf m) := by
  intro hc
  let U : ℕ → Set Point := fun n ↦ leftHalf (m + (n : ℤ) + 1)
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ isOpen_leftHalf _
  have hcov : rightHalf m ⊆ ⋃ n, U n := by
    intro p hp
    refine mem_iUnion.2 ⟨(p.1 - m).toNat, ?_⟩
    have hle : m ≤ p.1 := hp.1
    change p.1 < m + ((p.1 - m).toNat : ℤ) + 1
    omega
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hUo hcov
  let N : ℕ := t.sup id + 1
  have hmem : glue (m + (N : ℤ) + 1) ∈ rightHalf m := by
    refine ⟨by change m ≤ m + (N : ℤ) + 1; omega, fun heq ↦ ?_⟩
    have := congrArg Prod.fst heq; simp [glue] at this; omega
  obtain ⟨n, hn, hgn⟩ := mem_iUnion₂.1 (ht hmem)
  have hnle : n ≤ t.sup id := Finset.le_sup (f := id) hn
  have hlt : m + (N : ℤ) + 1 < m + (n : ℤ) + 1 := hgn
  omega

/-- Topological invariant characterizing gluing points: `p` splits `Point \ {p}` into two
disjoint open sets whose closures are both non-compact. -/
private def IsCutIntoTwoNonCompact (p : Point) : Prop :=
  ∃ U V : Set Point, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∪ V = {p}ᶜ ∧
    ¬IsCompact (closure U) ∧ ¬IsCompact (closure V)

private theorem isCutIntoTwoNonCompact_glue (m : ℤ) : IsCutIntoTwoNonCompact (glue m) := by
  have hT2 : T2Space Point := t2Space
  refine ⟨leftHalf m, rightHalf m, isOpen_leftHalf m, isOpen_rightHalf m, ?_, ?_, ?_, ?_⟩
  · refine Set.disjoint_left.2 fun p h1 h2 ↦ ?_
    have : p.1 < m := h1; have : m ≤ p.1 := h2.1; omega
  · ext p
    simp only [mem_union, leftHalf, rightHalf, mem_sdiff, mem_ofPred_eq, mem_singleton_iff,
      mem_compl_iff]
    constructor
    · rintro (h | ⟨_, h⟩) rfl
      · simp [glue] at h
      · exact h rfl
    · intro hp
      by_cases h : p.1 < m
      · exact Or.inl h
      · exact Or.inr ⟨by omega, hp⟩
  · intro hc
    have hcl : IsClosed (insert (glue m) (leftHalf m)) := by
      have : (insert (glue m) (leftHalf m))ᶜ = rightHalf m := by
        ext p; simp only [mem_compl_iff, mem_insert_iff, leftHalf, rightHalf, mem_sdiff,
          mem_ofPred_eq, mem_singleton_iff]; constructor
        · intro h; refine ⟨?_, fun heq ↦ h (Or.inl heq)⟩
          have : ¬(p.1 < m) := fun hlt ↦ h (Or.inr hlt); omega
        · rintro ⟨hle, hne⟩ (rfl | hlt)
          · exact hne rfl
          · omega
      rw [← isOpen_compl_iff, this]; exact isOpen_rightHalf m
    have hsub : closure (leftHalf m) ⊆ insert (glue m) (leftHalf m) :=
      closure_minimal (subset_insert ..) hcl
    have hcov : closure (leftHalf m) ⊆ ⋃ n : ℕ, rightHalf (m - (n : ℤ) - 1) := by
      intro p hp
      rcases hsub hp with rfl | hp'
      · refine mem_iUnion.2 ⟨0, by change m - (0 : ℤ) - 1 ≤ m; omega, fun heq ↦ ?_⟩
        have := congrArg Prod.fst heq; simp [glue] at this; omega
      · refine mem_iUnion.2 ⟨(m - p.1).toNat, ?_⟩
        have hlt : p.1 < m := hp'
        refine ⟨by change m - ((m - p.1).toNat : ℤ) - 1 ≤ p.1; omega, fun heq ↦ ?_⟩
        have := congrArg Prod.fst heq; simp [glue] at this; omega
    obtain ⟨t, ht⟩ := hc.elim_finite_subcover (fun n : ℕ ↦ rightHalf (m - (n : ℤ) - 1))
      (fun n ↦ isOpen_rightHalf _) hcov
    let N : ℕ := t.sup id + 1
    have hmem : glue (m - (N : ℤ) - 1) ∈ closure (leftHalf m) :=
      subset_closure (by change m - (N : ℤ) - 1 < m; omega)
    obtain ⟨n, hn, hgn⟩ := mem_iUnion₂.1 (ht hmem)
    have hnle : n ≤ t.sup id := Finset.le_sup (f := id) hn
    have hge : m - (n : ℤ) - 1 ≤ m - (N : ℤ) - 1 := hgn.1
    omega
  · intro hc
    have hcl : IsClosed (insert (glue m) (rightHalf m)) := by
      have : (insert (glue m) (rightHalf m))ᶜ = leftHalf m := by
        ext p; simp only [mem_compl_iff, mem_insert_iff, leftHalf, rightHalf, mem_sdiff,
          mem_ofPred_eq, mem_singleton_iff]; constructor
        · intro h
          by_contra hge
          exact h (Or.inr ⟨by omega, fun heq ↦ h (Or.inl heq)⟩)
        · rintro hlt (rfl | ⟨hle, _⟩)
          · simp [glue] at hlt
          · omega
      rw [← isOpen_compl_iff, this]; exact isOpen_leftHalf m
    have hsub : closure (rightHalf m) ⊆ insert (glue m) (rightHalf m) :=
      closure_minimal (subset_insert ..) hcl
    have hcov : closure (rightHalf m) ⊆ ⋃ n : ℕ, leftHalf (m + (n : ℤ) + 1) := by
      intro p hp
      rcases hsub hp with rfl | hp'
      · exact mem_iUnion.2 ⟨0, by change m < m + (0 : ℤ) + 1; omega⟩
      · refine mem_iUnion.2 ⟨(p.1 - m).toNat, ?_⟩
        have hle : m ≤ p.1 := hp'.1
        change p.1 < m + ((p.1 - m).toNat : ℤ) + 1; omega
    obtain ⟨t, ht⟩ := hc.elim_finite_subcover (fun n : ℕ ↦ leftHalf (m + (n : ℤ) + 1))
      (fun n ↦ isOpen_leftHalf _) hcov
    let N : ℕ := t.sup id + 1
    have hmem : glue (m + (N : ℤ) + 1) ∈ closure (rightHalf m) :=
      subset_closure ⟨by change m ≤ m + (N : ℤ) + 1; omega, fun heq ↦ by
        have := congrArg Prod.fst heq; simp [glue] at this; omega⟩
    obtain ⟨n, hn, hgn⟩ := mem_iUnion₂.1 (ht hmem)
    have hnle : n ≤ t.sup id := Finset.le_sup (f := id) hn
    have hlt : m + (N : ℤ) + 1 < m + (n : ℤ) + 1 := hgn
    omega

private theorem isPreconnected_copy (m : ℤ) : IsPreconnected (copy m '' univ) := by
  have : ContractibleSpace RigidSquare := RigidSquare.contractibleSpace
  have : ConnectedSpace RigidSquare := inferInstance
  exact isPreconnected_univ.image _ (continuous_copy m).continuousOn

private theorem isPreconnected_leftClosed (m : ℤ) :
    IsPreconnected (insert (glue m) (leftHalf m)) := by
  let S (k : ℕ) : Set Point := ⋃ (i : Fin (k + 1)), copy (m - 1 - (i.val : ℤ)) '' univ
  have hS : ∀ k, IsPreconnected (S k) := by
    intro k
    induction k with
    | zero =>
      have : S 0 = copy (m - 1) '' univ := by
        ext p; simp [S]
      rw [this]; exact isPreconnected_copy (m - 1)
    | succ k ih =>
      have heq : S (k + 1) = S k ∪ copy (m - 1 - ((k + 1 : ℕ) : ℤ)) '' univ := by
        ext p
        simp only [S, mem_iUnion, mem_union]
        constructor
        · rintro ⟨i, hi⟩
          by_cases hlt : i.val < k + 1
          · exact Or.inl ⟨⟨i.val, hlt⟩, hi⟩
          · have : i.val = k + 1 := by omega
            exact Or.inr (this ▸ hi)
        · rintro (⟨i, hi⟩ | h)
          · exact ⟨⟨i.val, by omega⟩, hi⟩
          · exact ⟨⟨k + 1, by omega⟩, h⟩
      rw [heq]
      refine ih.union (glue (m - 1 - (k : ℤ))) ?_ ?_ (isPreconnected_copy _)
      · exact mem_iUnion.2 ⟨⟨k, by omega⟩, ptA, mem_univ _, copy_ptA _⟩
      · refine ⟨ptB, mem_univ _, ?_⟩
        rw [copy_ptB]; congr 1; omega
  have hunion : insert (glue m) (leftHalf m) = ⋃ k : ℕ, S k := by
    ext p
    simp only [mem_insert_iff, leftHalf, mem_ofPred_eq, mem_iUnion, S]
    constructor
    · rintro (rfl | hp)
      · exact ⟨0, ⟨0, by omega⟩, ptB, mem_univ _, by rw [copy_ptB]; simp⟩
      · refine ⟨(m - 1 - p.1).toNat, ⟨(m - 1 - p.1).toNat, by omega⟩, p.2.val, mem_univ _, ?_⟩
        have h1 : m - 1 - ((m - 1 - p.1).toNat : ℤ) = p.1 := by omega
        rw [h1]; simp [copy, p.2.property]
    · rintro ⟨k, i, x, -, rfl⟩
      by_cases hx : x = ptB
      · subst hx; rw [copy_ptB]
        by_cases hi0 : i.val = 0
        · left; rw [hi0]; simp
        · right; change m - 1 - (i.val : ℤ) + 1 < m; omega
      · right; simp only [copy, hx, ↓reduceDIte]; omega
  rw [hunion, ← sUnion_range]
  exact isPreconnected_sUnion (glue m) _
    (by
      rintro _ ⟨k, rfl⟩
      exact mem_iUnion.2 ⟨⟨0, by omega⟩, ptB, mem_univ _, by rw [copy_ptB]; simp⟩)
    (by rintro _ ⟨k, rfl⟩; exact hS k)

private theorem isPreconnected_rightClosed (m : ℤ) :
    IsPreconnected (insert (glue m) (rightHalf m)) := by
  let S (k : ℕ) : Set Point := ⋃ (i : Fin (k + 1)), copy (m + (i.val : ℤ)) '' univ
  have hS : ∀ k, IsPreconnected (S k) := by
    intro k
    induction k with
    | zero =>
      have : S 0 = copy m '' univ := by ext p; simp [S]
      rw [this]; exact isPreconnected_copy m
    | succ k ih =>
      have heq : S (k + 1) = S k ∪ copy (m + ((k + 1 : ℕ) : ℤ)) '' univ := by
        ext p
        simp only [S, mem_iUnion, mem_union]
        constructor
        · rintro ⟨i, hi⟩
          by_cases hlt : i.val < k + 1
          · exact Or.inl ⟨⟨i.val, hlt⟩, hi⟩
          · have : i.val = k + 1 := by omega
            exact Or.inr (this ▸ hi)
        · rintro (⟨i, hi⟩ | h)
          · exact ⟨⟨i.val, by omega⟩, hi⟩
          · exact ⟨⟨k + 1, by omega⟩, h⟩
      rw [heq]
      refine ih.union (glue (m + (k : ℤ) + 1)) ?_ ?_ (isPreconnected_copy _)
      · exact mem_iUnion.2 ⟨⟨k, by omega⟩, ptB, mem_univ _, copy_ptB _⟩
      · refine ⟨ptA, mem_univ _, ?_⟩
        rw [copy_ptA]; congr 1; omega
  have hunion : insert (glue m) (rightHalf m) = ⋃ k : ℕ, S k := by
    ext p
    simp only [mem_insert_iff, rightHalf, mem_sdiff, mem_ofPred_eq, mem_singleton_iff,
      mem_iUnion, S]
    constructor
    · rintro (rfl | ⟨hp, _⟩)
      · exact ⟨0, ⟨0, by omega⟩, ptA, mem_univ _, by rw [copy_ptA]; simp⟩
      · refine ⟨(p.1 - m).toNat, ⟨(p.1 - m).toNat, by omega⟩, p.2.val, mem_univ _, ?_⟩
        have h1 : m + ((p.1 - m).toNat : ℤ) = p.1 := by omega
        rw [h1]; simp [copy, p.2.property]
    · rintro ⟨k, i, x, -, rfl⟩
      by_cases hx : x = ptB
      · subst hx; rw [copy_ptB]
        right; refine ⟨by change m ≤ m + (i.val : ℤ) + 1; omega, fun heq ↦ ?_⟩
        have := congrArg Prod.fst heq; simp [glue] at this; omega
      · by_cases h0 : i.val = 0 ∧ x = ptA
        · left; rw [h0.1, h0.2, copy_ptA]; simp
        · right
          simp only [copy, hx, ↓reduceDIte]
          refine ⟨by omega, fun heq ↦ h0 ⟨?_, ?_⟩⟩
          · have hfst : m + (i.val : ℤ) = m := congrArg Prod.fst heq
            omega
          · exact congrArg Subtype.val (congrArg Prod.snd heq)
  rw [hunion, ← sUnion_range]
  exact isPreconnected_sUnion (glue m) _
    (by
      rintro _ ⟨k, rfl⟩
      exact mem_iUnion.2 ⟨⟨0, by omega⟩, ptA, mem_univ _, by rw [copy_ptA]; simp⟩)
    (by rintro _ ⟨k, rfl⟩; exact hS k)

private theorem not_isCutIntoTwoNonCompact_of_ne_glue {m : ℤ} {x : RigidSquare}
    (hxA : x ≠ ptA) (hxB : x ≠ ptB) : ¬IsCutIntoTwoNonCompact (copy m x) := by
  rintro ⟨U, V, hUo, hVo, hUV, hcov, hUn, hVn⟩
  let baseIncl : I × I → RigidSquare := RigidAttachment.baseIncl
  have hbase_cont : Continuous baseIncl :=
    (continuous_id.prodMk continuous_const).subtype_mk _
  let B : Set RigidSquare := range baseIncl \ {x}
  have hBconn : IsPreconnected B := by
    by_cases hxbase : x ∈ range baseIncl
    · obtain ⟨q, rfl⟩ := hxbase
      have himg : baseIncl '' ({q}ᶜ : Set (I × I)) = B := by
        ext y
        simp only [B, mem_image, mem_compl_iff, mem_singleton_iff, mem_sdiff, mem_range]
        constructor
        · rintro ⟨r, hrq, rfl⟩
          exact ⟨⟨r, rfl⟩, fun h ↦ hrq (congrArg RigidAttachment.baseRetract h)⟩
        · rintro ⟨⟨r, rfl⟩, hne⟩
          exact ⟨r, fun h ↦ hne (h ▸ rfl), rfl⟩
      rw [← himg]
      exact (RigidCompactCombAttachment.preconnected_punctured_product q).image _
        hbase_cont.continuousOn
    · have : B = range baseIncl := sdiff_singleton_eq_self hxbase
      rw [this]
      exact isPreconnected_range hbase_cont
  have hA_B : ptA ∈ B := ⟨⟨(0, 0), rfl⟩, hxA.symm⟩
  have hB_B : ptB ∈ B := ⟨⟨(1, 1), rfl⟩, hxB.symm⟩
  let C : Set Point :=
    (insert (glue m) (leftHalf m) ∪ copy m '' B) ∪ insert (glue (m + 1)) (rightHalf (m + 1))
  have hCconn : IsPreconnected C := by
    have h1 : IsPreconnected (insert (glue m) (leftHalf m) ∪ copy m '' B) :=
      (isPreconnected_leftClosed m).union (glue m) (mem_insert ..)
        ⟨ptA, hA_B, copy_ptA m⟩ (hBconn.image _ (continuous_copy m).continuousOn)
    exact h1.union (glue (m + 1)) (Or.inr ⟨ptB, hB_B, copy_ptB m⟩) (mem_insert ..)
      (isPreconnected_rightClosed (m + 1))
  have hCsub : C ⊆ {copy m x}ᶜ := by
    rintro p ((hp | ⟨y, hy, rfl⟩) | hp) heq
    · rcases hp with rfl | hp
      · exact hxA (copy_injective m ((copy_ptA m).trans heq)).symm
      · simp only [copy, hxB, ↓reduceDIte] at heq
        have : p.1 = m := congrArg Prod.fst heq
        have : p.1 < m := hp
        omega
    · exact hy.2 (copy_injective m heq)
    · rcases hp with rfl | hp
      · exact hxB (copy_injective m ((copy_ptB m).trans heq)).symm
      · simp only [copy, hxB, ↓reduceDIte] at heq
        have : p.1 = m := congrArg Prod.fst heq
        have : m + 1 ≤ p.1 := hp.1
        omega
  have hcomp_sub : Cᶜ ⊆ copy m '' univ := by
    intro p hp
    have h1 : ¬(p.1 < m) := fun hlt ↦ hp (Or.inl (Or.inl (Or.inr hlt)))
    have h2 : ¬(m + 1 ≤ p.1) := fun hge ↦ by
      by_cases hgl : p = glue (m + 1)
      · exact hp (Or.inr (Or.inl hgl))
      · exact hp (Or.inr (Or.inr ⟨hge, hgl⟩))
    have hpm : p.1 = m := by omega
    refine ⟨p.2.val, mem_univ _, ?_⟩
    simp only [copy, p.2.property, ↓reduceDIte]
    exact Prod.ext hpm.symm rfl
  have : T2Space Point := t2Space
  have : CompactSpace RigidSquare := RigidSquare.compactSpace
  have hcopy_comp : IsCompact (copy m '' univ) := isCompact_univ.image (continuous_copy m)
  have hcopy_closed : IsClosed (copy m '' univ) := hcopy_comp.isClosed
  have hCU_or_CV : C ⊆ U ∨ C ⊆ V := by
    by_cases hCU : (C ∩ U).Nonempty
    · by_cases hCV : (C ∩ V).Nonempty
      · obtain ⟨z, -, hzU, hzV⟩ := hCconn U V hUo hVo (hCsub.trans hcov.symm.subset) hCU hCV
        exact absurd hzV (Set.disjoint_left.1 hUV hzU)
      · left; intro z hz
        rcases (hCsub.trans hcov.symm.subset) hz with hzU | hzV
        · exact hzU
        · exact absurd ⟨z, hz, hzV⟩ hCV
    · right; intro z hz
      rcases (hCsub.trans hcov.symm.subset) hz with hzU | hzV
      · exact absurd ⟨z, hz, hzU⟩ hCU
      · exact hzV
  rcases hCU_or_CV with hCU | hCV
  · apply hVn
    have hVsub : V ⊆ copy m '' univ := fun p hpV ↦ hcomp_sub fun hpC ↦
      Set.disjoint_left.1 hUV (hCU hpC) hpV
    exact hcopy_comp.of_isClosed_subset isClosed_closure (closure_minimal hVsub hcopy_closed)
  · apply hUn
    have hUsub : U ⊆ copy m '' univ := fun p hpU ↦ hcomp_sub fun hpC ↦
      Set.disjoint_left.1 hUV hpU (hCV hpC)
    exact hcopy_comp.of_isClosed_subset isClosed_closure (closure_minimal hUsub hcopy_closed)

private theorem isCutIntoTwoNonCompact_iff (p : Point) :
    IsCutIntoTwoNonCompact p ↔ ∃ m : ℤ, p = glue m := by
  constructor
  · intro hcut
    rcases p with ⟨m, ⟨x, hxB⟩⟩
    by_cases hxA : x = ptA
    · exact ⟨m, Prod.ext rfl (Subtype.ext hxA)⟩
    · exfalso
      have hcopy : copy m x = (m, ⟨x, hxB⟩) := by simp [copy, hxB]
      exact not_isCutIntoTwoNonCompact_of_ne_glue hxA hxB (hcopy ▸ hcut)
  · rintro ⟨m, rfl⟩
    exact isCutIntoTwoNonCompact_glue m

private theorem homeomorph_glue (h : Point ≃ₜ Point) (m : ℤ) :
    ∃ n : ℤ, h (glue m) = glue n := by
  refine (isCutIntoTwoNonCompact_iff (h (glue m))).1 ?_
  obtain ⟨U, V, hUo, hVo, hUV, hcov, hUn, hVn⟩ := isCutIntoTwoNonCompact_glue m
  refine ⟨h '' U, h '' V, h.isOpenMap U hUo, h.isOpenMap V hVo, ?_, ?_, ?_, ?_⟩
  · refine Set.disjoint_left.2 ?_
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, heq⟩
    exact Set.disjoint_left.1 hUV ha (h.injective heq ▸ hb)
  · ext p
    simp only [mem_union, mem_image, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro (⟨a, ha, rfl⟩ | ⟨a, ha, rfl⟩) heq
      · have hmem : a ∈ ({glue m}ᶜ : Set Point) := hcov ▸ Or.inl ha
        exact hmem (h.injective heq)
      · have hmem : a ∈ ({glue m}ᶜ : Set Point) := hcov ▸ Or.inr ha
        exact hmem (h.injective heq)
    · intro hp
      have hmem : h.symm p ∈ U ∪ V := by
        rw [hcov]; intro heq; exact hp (by rw [← heq, h.apply_symm_apply])
      rcases hmem with hU | hV
      · exact Or.inl ⟨h.symm p, hU, h.apply_symm_apply p⟩
      · exact Or.inr ⟨h.symm p, hV, h.apply_symm_apply p⟩
  · intro hc
    have hcl : h '' closure U = closure (h '' U) := h.image_closure U
    rw [← hcl] at hc
    have hsub : closure U = h.symm '' (h '' closure U) := by
      ext p; constructor
      · intro hp; exact ⟨h p, ⟨p, hp, rfl⟩, h.symm_apply_apply p⟩
      · rintro ⟨_, ⟨q, hq, rfl⟩, rfl⟩; simpa using hq
    exact hUn (hsub ▸ hc.image h.symm.continuous)
  · intro hc
    have hcl : h '' closure V = closure (h '' V) := h.image_closure V
    rw [← hcl] at hc
    have hsub : closure V = h.symm '' (h '' closure V) := by
      ext p; constructor
      · intro hp; exact ⟨h p, ⟨p, hp, rfl⟩, h.symm_apply_apply p⟩
      · rintro ⟨_, ⟨q, hq, rfl⟩, rfl⟩; simpa using hq
    exact hVn (hsub ▸ hc.image h.symm.continuous)

private theorem isPreconnected_rigidSquare_diff_AB :
    IsPreconnected (({ptA, ptB}ᶜ : Set RigidSquare)) := by
  let baseIncl : I × I → RigidSquare := RigidAttachment.baseIncl
  have hbase_cont : Continuous baseIncl := (continuous_id.prodMk continuous_const).subtype_mk _
  let B0 : Set (I × I) := ({((0 : I), (0 : I)), ((1 : I), (1 : I))}ᶜ : Set (I × I))
  have hB0 : IsPreconnected B0 := by
    let p0 : I × I := (0, 1)
    have hp0 : p0 ∈ B0 := by
      simp [B0, p0]
    refine isPreconnected_of_forall p0 fun q hq ↦ ?_
    by_cases hq1 : q.1 = 0
    · -- Segment `{0} × I` minus `(0, 0)`: `q.2 > 0`
      have hq2 : q.2 ≠ 0 := fun h ↦ hq (Or.inl (Prod.ext hq1 h))
      let S : Set (I × I) := ({0} : Set I) ×ˢ ({0}ᶜ : Set I)
      refine ⟨S, ?_, ⟨rfl, one_ne_zero⟩, ⟨hq1, hq2⟩, ?_⟩
      · rintro ⟨a, b⟩ ⟨rfl, hb⟩ (h | h)
        · exact hb (congrArg Prod.snd h)
        · exact zero_ne_one (congrArg Prod.fst h)
      · have hI : IsPreconnected ({0}ᶜ : Set I) := by
          have : ({0}ᶜ : Set I) = Set.Ioi (0 : I) := by
            ext t; simp [lt_iff_le_and_ne, eq_comm]
          rw [this]; exact isPreconnected_Ioi
        exact isPreconnected_singleton.prod hI
    · -- Connect `p0 = (0, 1)` to `(q.1, 1)` along `I × {1}` (if `q.1 ≠ 1`), or to `(q.1, q.2)` via
      -- `{q.1} × I` minus `(1, 1)`
      by_cases hq1' : q.1 = 1
      · have hq2 : q.2 ≠ 1 := fun h ↦ hq (Or.inr (Prod.ext hq1' h))
        let S1 : Set (I × I) := ({0} : Set I) ×ˢ ({0}ᶜ : Set I)
        let S2 : Set (I × I) := (univ : Set I) ×ˢ ({q.2} : Set I)
        -- If `q.2 = 0`, connect `(0, 1) → (1/2, 1) → (1/2, 0) → (1, 0)`!
        let mid : I := ⟨1 / 2, by norm_num, by norm_num⟩
        have hmid0 : mid ≠ 0 := by intro h; have := congrArg Subtype.val h; norm_num [mid] at this
        have hmid1 : mid ≠ 1 := by intro h; have := congrArg Subtype.val h; norm_num [mid] at this
        let T1 : Set (I × I) := ({1}ᶜ : Set I) ×ˢ ({1} : Set I)
        let T2 : Set (I × I) := ({mid} : Set I) ×ˢ univ
        let T3 : Set (I × I) := ({0}ᶜ : Set I) ×ˢ ({q.2} : Set I)
        have hI0 : IsPreconnected ({0}ᶜ : Set I) := by
          have : ({0}ᶜ : Set I) = Set.Ioi (0 : I) := by
            ext t; simp [lt_iff_le_and_ne, eq_comm]
          rw [this]; exact isPreconnected_Ioi
        have hI1 : IsPreconnected ({1}ᶜ : Set I) := by
          have : ({1}ᶜ : Set I) = Set.Iio (1 : I) := by
            ext t
            simp only [mem_compl_iff, mem_singleton_iff, mem_Iio, lt_iff_le_and_ne]
            exact ⟨fun h ↦ ⟨t.property.2, h⟩, fun h ↦ h.2⟩
          rw [this]; exact isPreconnected_Iio
        have hT12 : IsPreconnected (T1 ∪ T2) :=
          (hI1.prod isPreconnected_singleton).union (mid, 1) ⟨hmid1, rfl⟩ ⟨rfl, trivial⟩
            (isPreconnected_singleton.prod isPreconnected_univ)
        have hT123 : IsPreconnected ((T1 ∪ T2) ∪ T3) :=
          hT12.union (mid, q.2) (Or.inr ⟨rfl, trivial⟩) ⟨hmid0, rfl⟩
            (hI0.prod isPreconnected_singleton)
        refine ⟨(T1 ∪ T2) ∪ T3, ?_, Or.inl (Or.inl ⟨zero_ne_one, rfl⟩),
          Or.inr ⟨hq1, rfl⟩, hT123⟩
        rintro ⟨a, b⟩ ((⟨ha1, rfl⟩ | ⟨rfl, -⟩) | ⟨ha0, rfl⟩) (h | h)
        · exact zero_ne_one (congrArg Prod.snd h).symm
        · exact ha1 (congrArg Prod.fst h)
        · exact hmid0 (congrArg Prod.fst h)
        · exact hmid1 (congrArg Prod.fst h)
        · exact ha0 (congrArg Prod.fst h)
        · exact hq2 (congrArg Prod.snd h)
      · let T1 : Set (I × I) := ({1}ᶜ : Set I) ×ˢ ({1} : Set I)
        let T2 : Set (I × I) := ({q.1} : Set I) ×ˢ univ
        have hI1 : IsPreconnected ({1}ᶜ : Set I) := by
          have : ({1}ᶜ : Set I) = Set.Iio (1 : I) := by
            ext t
            simp only [mem_compl_iff, mem_singleton_iff, mem_Iio, lt_iff_le_and_ne]
            exact ⟨fun h ↦ ⟨t.property.2, h⟩, fun h ↦ h.2⟩
          rw [this]; exact isPreconnected_Iio
        refine ⟨T1 ∪ T2, ?_, Or.inl ⟨zero_ne_one, rfl⟩, Or.inr ⟨rfl, trivial⟩,
          (hI1.prod isPreconnected_singleton).union (q.1, 1) ⟨hq1', rfl⟩ ⟨rfl, trivial⟩
            (isPreconnected_singleton.prod isPreconnected_univ)⟩
        rintro ⟨a, b⟩ (⟨ha1, rfl⟩ | ⟨rfl, -⟩) (h | h)
        · exact zero_ne_one (congrArg Prod.snd h).symm
        · exact ha1 (congrArg Prod.fst h)
        · exact hq1 (congrArg Prod.fst h)
        · exact hq1' (congrArg Prod.fst h)
  have hB0_sub : baseIncl '' B0 ⊆ ({ptA, ptB}ᶜ : Set RigidSquare) := by
    rintro _ ⟨q, hq, rfl⟩ (h | h)
    · exact hq (Or.inl (congrArg RigidAttachment.baseRetract h))
    · exact hq (Or.inr (congrArg RigidAttachment.baseRetract h))
  have hB0_img : IsPreconnected (baseIncl '' B0) := hB0.image _ hbase_cont.continuousOn
  -- Every point of `RigidSquare \ {ptA, ptB}` either lies in `baseIncl '' B0` or in the `n`-th
  -- attached `RigidSubtree n` rooted at `baseIncl (squareDenseSeq n) ∈ baseIncl '' B0`.
  have hcover : ({ptA, ptB}ᶜ : Set RigidSquare) =
      baseIncl '' B0 ∪ ⋃ n : ℕ, (fun z : RigidSubtree n ↦
        (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
          Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ := by
    ext x
    simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, mem_union, mem_image, mem_iUnion,
      mem_univ, true_and]
    constructor
    · intro hx
      rcases x.property with h0 | ⟨n, h1, hsub⟩
      · left
        refine ⟨x.val.1, ?_, Subtype.ext (Prod.ext rfl h0.symm)⟩
        rintro (h | h)
        · exact hx (Or.inl (Subtype.ext (Prod.ext h h0)))
        · exact hx (Or.inr (Subtype.ext (Prod.ext h h0)))
      · right
        exact ⟨n, ⟨x.val.2, hsub⟩, Subtype.ext (Prod.ext h1.symm rfl)⟩
    · rintro (⟨q, hq, rfl⟩ | ⟨n, z, rfl⟩)
      · exact hB0_sub ⟨q, hq, rfl⟩
      · rintro (h | h)
        · have h1 : RigidDendriteConstruction.dyadic (Nat.unpair n).1 = 0 :=
            congrArg (fun p : RigidSquare ↦ (p.val.1.1 : ℝ)) h
          have hpos := RigidAttachmentsConstruction.dyadic_pos (Nat.unpair n).1
          linarith
        · have h1 : RigidDendriteConstruction.dyadic (Nat.unpair n).1 = 1 :=
            congrArg (fun p : RigidSquare ↦ (p.val.1.1 : ℝ)) h
          have hlt := RigidAttachmentsConstruction.dyadic_lt_one (Nat.unpair n).1
          linarith
  rw [hcover]
  have htree : ∀ n : ℕ, IsPreconnected ((fun z : RigidSubtree n ↦
      (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
        Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ) := fun n ↦
    isPreconnected_univ.image _
      ((continuous_const.prodMk continuous_subtypeVal).subtype_mk _).continuousOn
  have hbase_mem : ∀ n : ℕ,
      baseIncl (RigidAttachmentsConstruction.squareDenseSeq n) ∈ baseIncl '' B0 := fun n ↦ by
    refine ⟨RigidAttachmentsConstruction.squareDenseSeq n, ?_, rfl⟩
    rintro (h | h)
    · have h1 : RigidDendriteConstruction.dyadic (Nat.unpair n).1 = 0 :=
        congrArg (fun p : I × I ↦ (p.1 : ℝ)) h
      have hpos := RigidAttachmentsConstruction.dyadic_pos (Nat.unpair n).1
      linarith
    · have h1 : RigidDendriteConstruction.dyadic (Nat.unpair n).1 = 1 :=
        congrArg (fun p : I × I ↦ (p.1 : ℝ)) h
      have hlt := RigidAttachmentsConstruction.dyadic_lt_one (Nat.unpair n).1
      linarith
  have hmeet : ∀ n : ℕ, baseIncl (RigidAttachmentsConstruction.squareDenseSeq n) ∈
      (fun z : RigidSubtree n ↦ (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
        Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ := fun n ↦
    ⟨RigidSubtree.root n, mem_univ _, rfl⟩
  have hstep : ∀ n : ℕ, IsPreconnected (baseIncl '' B0 ∪
      (fun z : RigidSubtree n ↦ (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
        Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ) := fun n ↦
    hB0_img.union _ (hbase_mem n) (hmeet n) (htree n)
  have hun : baseIncl '' B0 ∪ ⋃ n : ℕ, (fun z : RigidSubtree n ↦
      (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
        Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ =
      ⋃ n : ℕ, (baseIncl '' B0 ∪ (fun z : RigidSubtree n ↦
        (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
          Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ) := by
    ext x
    simp only [mem_union, mem_iUnion]
    exact ⟨fun hx ↦ hx.elim (fun h ↦ ⟨0, Or.inl h⟩) (fun ⟨i, hi⟩ ↦ ⟨i, Or.inr hi⟩),
      fun ⟨i, hi⟩ ↦ hi.elim Or.inl (fun h ↦ Or.inr ⟨i, h⟩)⟩
  rw [hun, ← sUnion_range]
  exact isPreconnected_sUnion (baseIncl (0, 1)) _
    (by rintro _ ⟨n, rfl⟩; exact Or.inl ⟨(0, 1), by simp [B0], rfl⟩)
    (by rintro _ ⟨n, rfl⟩; exact hstep n)

private theorem isClosedEmbedding_copy (m : ℤ) : IsClosedEmbedding (copy m) := by
  have : CompactSpace RigidSquare := RigidSquare.compactSpace
  have : T2Space Point := t2Space
  exact (continuous_copy m).isClosedEmbedding (copy_injective m)

private theorem closure_copy_interior (m : ℤ) :
    closure (copy m '' ({ptA, ptB}ᶜ : Set RigidSquare)) = copy m '' univ := by
  have hT2 : T2Space RigidSquare := RigidAttachment.t2Space
  have hdense : Dense ({ptA, ptB}ᶜ : Set RigidSquare) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    by_cases hx : x ∈ ({ptA, ptB}ᶜ : Set RigidSquare)
    · exact ⟨x, hxU, hx⟩
    · have : ContractibleSpace RigidSquare := RigidSquare.contractibleSpace
      have : ConnectedSpace RigidSquare := inferInstance
      have : Nontrivial RigidSquare := ⟨⟨ptA, ptB, ptA_ne_ptB⟩⟩
      -- Every nonempty open set in a connected T1 nontrivial space is infinite.
      have hinf : U.Infinite := by
        intro hfin
        have hcl : IsClosed U := hfin.isClosed
        have hclop : IsClopen U := ⟨hcl, hUo⟩
        have huniv := hclop.eq_univ ⟨x, hxU⟩
        have hfin_u : (univ : Set RigidSquare).Finite := huniv ▸ hfin
        have : Finite RigidSquare := Set.finite_univ_iff.mp hfin_u
        have hinf_I : Infinite I := Set.infinite_coe_iff.mpr (Set.Icc_infinite zero_lt_one)
        have hinf_R : Infinite RigidSquare :=
          Infinite.of_injective (fun t : I ↦ RigidAttachment.baseIncl ((0 : I), t))
            (fun a b h ↦ congrArg (fun p : RigidSquare ↦ (RigidAttachment.baseRetract p).2) h)
        exact not_finite RigidSquare
      obtain ⟨y, hyU, hyAB⟩ := (hinf.sdiff (Set.toFinite ({ptA, ptB} : Set RigidSquare))).nonempty
      exact ⟨y, hyU, hyAB⟩
  have hcl : closure ({ptA, ptB}ᶜ : Set RigidSquare) = univ := hdense.closure_eq
  rw [(isClosedEmbedding_copy m).closure_image_eq, hcl]

private theorem homeomorph_is_shift (h : Point ≃ₜ Point) :
    ∃ k : ℤ, ∀ p : Point, h p = (p.1 + k, p.2) := by
  have hT2 : T2Space RigidSquare := RigidAttachment.t2Space
  have hclAB : IsClosed ({ptA, ptB} : Set RigidSquare) :=
    isClosed_singleton.union isClosed_singleton
  have hcopy_action : ∀ m : ℤ, ∃ σm : ℤ, ∀ x : RigidSquare, h (copy m x) = copy σm x := by
    intro m
    let mid : RigidSquare := RigidAttachment.baseIncl ((0 : I), (1 : I))
    have hmidA : mid ≠ ptA := fun h ↦
      one_ne_zero (congrArg (fun p : RigidSquare ↦ (RigidAttachment.baseRetract p).2) h)
    have hmidB : mid ≠ ptB := fun h ↦
      zero_ne_one (congrArg (fun p : RigidSquare ↦ (RigidAttachment.baseRetract p).1) h)
    have hmid_not_glue : ∀ k : ℤ, h (copy m mid) ≠ glue k := by
      intro k heq
      obtain ⟨l, hl⟩ := homeomorph_glue h.symm k
      have h1 : copy m mid = glue l := by
        have := congrArg h.symm heq; rwa [h.symm_apply_apply, hl] at this
      exact not_isCutIntoTwoNonCompact_of_ne_glue hmidA hmidB
        (h1 ▸ isCutIntoTwoNonCompact_glue l)
    rcases hval : h (copy m mid) with ⟨σm, ⟨y0, hy0B⟩⟩
    have hy0A : y0 ≠ ptA := fun heq ↦
      hmid_not_glue σm (hval.trans (Prod.ext rfl (Subtype.ext heq)))
    have himg_sub : h '' (copy m '' ({ptA, ptB}ᶜ : Set RigidSquare)) ⊆
        copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare) := by
      have hconn : IsPreconnected (h '' (copy m '' ({ptA, ptB}ᶜ : Set RigidSquare))) :=
        (isPreconnected_rigidSquare_diff_AB.image _ (continuous_copy m).continuousOn).image _
          h.continuous.continuousOn
      let W : Set Point := copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare)
      have hWo : IsOpen W := isOpen_interior_image σm hclAB.isOpen_compl
        (fun h ↦ h (Or.inl rfl)) (fun h ↦ h (Or.inr rfl))
      have hWcompl : IsOpen
          (⋃ k : ℤ, if k = σm then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare)) :=
        isOpen_iUnion fun k ↦ by
          split_ifs
          · exact isOpen_empty
          · exact isOpen_interior_image k hclAB.isOpen_compl
              (fun h ↦ h (Or.inl rfl)) (fun h ↦ h (Or.inr rfl))
      have hsub_union : h '' (copy m '' ({ptA, ptB}ᶜ : Set RigidSquare)) ⊆
          W ∪ ⋃ k : ℤ, if k = σm then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare) := by
        rintro _ ⟨_, ⟨x, hxAB, rfl⟩, rfl⟩
        rcases hp : h (copy m x) with ⟨k, ⟨z, hzB⟩⟩
        have hzA : z ≠ ptA := by
          intro hA
          have hgl : h (copy m x) = glue k := hp.trans (Prod.ext rfl (Subtype.ext hA))
          obtain ⟨l, hl⟩ := homeomorph_glue h.symm k
          have h1 : copy m x = glue l := by
            have := congrArg h.symm hgl; rwa [h.symm_apply_apply, hl] at this
          exact not_isCutIntoTwoNonCompact_of_ne_glue (fun h ↦ hxAB (Or.inl h))
            (fun h ↦ hxAB (Or.inr h)) (h1 ▸ isCutIntoTwoNonCompact_glue l)
        have hzmem : (k, ⟨z, hzB⟩) ∈ copy k '' ({ptA, ptB}ᶜ : Set RigidSquare) :=
          ⟨z, by simp [hzA, hzB], by simp [copy, hzB]⟩
        by_cases hk : k = σm
        · subst hk; exact Or.inl hzmem
        · exact Or.inr (mem_iUnion.2 ⟨k, by simp [hk, hzmem]⟩)
      have hdisj : Disjoint W
          (⋃ k : ℤ, if k = σm then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare)) := by
        refine Set.disjoint_left.2 fun p hpW hpO ↦ ?_
        obtain ⟨u, huAB, rfl⟩ := hpW
        obtain ⟨k, hk⟩ := mem_iUnion.1 hpO
        by_cases hkeq : k = σm
        · simp [hkeq] at hk
        · simp only [hkeq, ↓reduceIte] at hk
          obtain ⟨v, hvAB, heq⟩ := hk
          have huB : u ≠ ptB := fun h ↦ huAB (Or.inr h)
          have hvB : v ≠ ptB := fun h ↦ hvAB (Or.inr h)
          simp only [copy, huB, hvB, ↓reduceDIte] at heq
          exact hkeq (congrArg Prod.fst heq)
      exact hconn.subset_left_of_subset_union hWo hWcompl hdisj hsub_union
        ⟨h (copy m mid), ⟨copy m mid, ⟨mid, by simp [hmidA, hmidB], rfl⟩, rfl⟩,
          by rw [hval]; exact ⟨y0, by simp [hy0A, hy0B], by simp [copy, hy0B]⟩⟩
    have himg_cl : h '' (copy m '' univ) ⊆ copy σm '' univ := by
      have := (h.image_closure (copy m '' ({ptA, ptB}ᶜ : Set RigidSquare))).symm
      rw [closure_copy_interior m] at this
      rw [← this]
      have hsub := closure_mono himg_sub
      rwa [closure_copy_interior σm] at hsub
    -- Same for `h.symm` on `σm` gives equality `h '' (copy m '' univ) = copy σm '' univ`!
    have himg_eq : h '' (copy m '' univ) = copy σm '' univ := by
      apply Subset.antisymm himg_cl
      have hconn_inv : IsPreconnected (h.symm '' (copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare))) :=
        (isPreconnected_rigidSquare_diff_AB.image _ (continuous_copy σm).continuousOn).image _
          h.symm.continuous.continuousOn
      let W : Set Point := copy m '' ({ptA, ptB}ᶜ : Set RigidSquare)
      have hWo : IsOpen W := isOpen_interior_image m hclAB.isOpen_compl
        (fun h ↦ h (Or.inl rfl)) (fun h ↦ h (Or.inr rfl))
      have hWcompl : IsOpen
          (⋃ k : ℤ, if k = m then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare)) :=
        isOpen_iUnion fun k ↦ by
          split_ifs
          · exact isOpen_empty
          · exact isOpen_interior_image k hclAB.isOpen_compl
              (fun h ↦ h (Or.inl rfl)) (fun h ↦ h (Or.inr rfl))
      have hsub_u : h.symm '' (copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare)) ⊆
          W ∪ ⋃ k : ℤ, if k = m then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare) := by
        rintro _ ⟨_, ⟨x, hxAB, rfl⟩, rfl⟩
        rcases hp : h.symm (copy σm x) with ⟨k, ⟨z, hzB⟩⟩
        have hzA : z ≠ ptA := by
          intro hA
          have hgl : h.symm (copy σm x) = glue k := hp.trans (Prod.ext rfl (Subtype.ext hA))
          obtain ⟨l, hl⟩ := homeomorph_glue h k
          have h1 : copy σm x = glue l := by
            have := congrArg h hgl; rwa [h.apply_symm_apply, hl] at this
          exact not_isCutIntoTwoNonCompact_of_ne_glue (fun h ↦ hxAB (Or.inl h))
            (fun h ↦ hxAB (Or.inr h)) (h1 ▸ isCutIntoTwoNonCompact_glue l)
        have hzmem : (k, ⟨z, hzB⟩) ∈ copy k '' ({ptA, ptB}ᶜ : Set RigidSquare) :=
          ⟨z, by simp [hzA, hzB], by simp [copy, hzB]⟩
        by_cases hk : k = m
        · subst hk; exact Or.inl hzmem
        · exact Or.inr (mem_iUnion.2 ⟨k, by simp [hk, hzmem]⟩)
      have hdisj : Disjoint W
          (⋃ k : ℤ, if k = m then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare)) := by
        refine Set.disjoint_left.2 fun p hpW hpO ↦ ?_
        obtain ⟨u, huAB, rfl⟩ := hpW
        obtain ⟨k, hk⟩ := mem_iUnion.1 hpO
        by_cases hkeq : k = m
        · simp [hkeq] at hk
        · simp only [hkeq, ↓reduceIte] at hk
          obtain ⟨v, hvAB, heq⟩ := hk
          have huB : u ≠ ptB := fun h ↦ huAB (Or.inr h)
          have hvB : v ≠ ptB := fun h ↦ hvAB (Or.inr h)
          simp only [copy, huB, hvB, ↓reduceDIte] at heq
          exact hkeq (congrArg Prod.fst heq)
      have hinv_sub : h.symm '' (copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare)) ⊆ W :=
        hconn_inv.subset_left_of_subset_union hWo hWcompl hdisj hsub_u
          ⟨copy m mid, ⟨h (copy m mid),
            by rw [hval]; exact ⟨y0, by simp [hy0A, hy0B], by simp [copy, hy0B]⟩,
            h.symm_apply_apply _⟩, ⟨mid, by simp [hmidA, hmidB], rfl⟩⟩
      have hinv_cl : h.symm '' (copy σm '' univ) ⊆ copy m '' univ := by
        have := (h.symm.image_closure (copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare))).symm
        rw [closure_copy_interior σm] at this
        rw [← this]
        have hsub := closure_mono hinv_sub
        rwa [closure_copy_interior m] at hsub
      intro p hp
      have hq : h.symm p ∈ copy m '' univ := hinv_cl ⟨p, hp, rfl⟩
      exact ⟨h.symm p, hq, h.apply_symm_apply p⟩
    -- Induce a self-homeomorphism of `RigidSquare`; rigidity forces it to be `id`!
    have hmem : ∀ x : RigidSquare, ∃ z : RigidSquare, h (copy m x) = copy σm z := by
      intro x
      have hx : h (copy m x) ∈ copy σm '' univ :=
        himg_eq ▸ ⟨copy m x, ⟨x, mem_univ _, rfl⟩, rfl⟩
      obtain ⟨z, -, hz⟩ := hx
      exact ⟨z, hz.symm⟩
    have hmem_inv : ∀ z : RigidSquare, ∃ x : RigidSquare, h.symm (copy σm z) = copy m x := by
      intro z
      have hz : copy σm z ∈ h '' (copy m '' univ) := himg_eq.symm ▸ ⟨z, mem_univ _, rfl⟩
      obtain ⟨p, ⟨x, -, rfl⟩, hp⟩ := hz
      exact ⟨x, by simpa [hp] using h.symm_apply_apply (copy m x)⟩
    choose f hf using hmem
    choose g hg using hmem_inv
    let e : RigidSquare ≃ₜ RigidSquare :=
      { toFun := f
        invFun := g
        left_inv := fun x ↦ copy_injective m (by rw [← hg (f x), ← hf x, h.symm_apply_apply])
        right_inv := fun z ↦ copy_injective σm (by rw [← hf (g z), ← hg z, h.apply_symm_apply])
        continuous_toFun := (isClosedEmbedding_copy σm).isInducing.continuous_iff.2
          (by simpa [Function.comp_def, hf] using h.continuous.comp (continuous_copy m))
        continuous_invFun := (isClosedEmbedding_copy m).isInducing.continuous_iff.2
          (by simpa [Function.comp_def, hg] using h.symm.continuous.comp (continuous_copy σm)) }
    have hid : e = Homeomorph.refl RigidSquare := RigidSquare.rigidSpace.out e
    refine ⟨σm, fun x ↦ ?_⟩
    have hfx : f x = x := congrArg (fun k : RigidSquare ≃ₜ RigidSquare ↦ k x) hid
    simpa [hfx] using hf x
  let shiftIdx : ℤ → ℤ := fun m ↦ (hcopy_action m).choose
  have hshiftIdx : ∀ m x, h (copy m x) = copy (shiftIdx m) x :=
    fun m ↦ (hcopy_action m).choose_spec
  have hstep : ∀ m : ℤ, shiftIdx (m + 1) = shiftIdx m + 1 := by
    intro m
    have h1 : h (copy m ptB) = copy (shiftIdx m) ptB := hshiftIdx m ptB
    have h2 : h (copy (m + 1) ptA) = copy (shiftIdx (m + 1)) ptA := hshiftIdx (m + 1) ptA
    rw [copy_ptB, copy_ptB] at h1
    rw [copy_ptA, copy_ptA] at h2
    have h3 : glue (shiftIdx m + 1) = glue (shiftIdx (m + 1)) := h1.symm.trans h2
    exact (congrArg Prod.fst h3).symm
  have hshiftIdx_eq : ∀ m : ℤ, shiftIdx m = m + shiftIdx 0 := by
    intro m
    induction m using Int.induction_on with
    | zero => simp
    | succ n ih => rw [hstep n, ih]; omega
    | pred n ih =>
      have := hstep (-(n : ℤ) - 1)
      have h1 : -(n : ℤ) - 1 + 1 = -(n : ℤ) := by omega
      rw [h1] at this
      omega
  refine ⟨shiftIdx 0, fun ⟨m, ⟨x, hxB⟩⟩ ↦ ?_⟩
  have h1 := hshiftIdx m x
  rw [hshiftIdx_eq m] at h1
  simp only [copy, hxB, ↓reduceDIte] at h1
  exact h1

/-- The homeomorphism group of `Point` is countable (isomorphic to `ℤ`). -/
theorem countableHomeomorphismGroup : CountableHomeomorphismGroup Point := by
  refine ⟨?_⟩
  have hinj : Injective (fun h : Point ≃ₜ Point ↦ (homeomorph_is_shift h).choose) := by
    intro h₁ h₂ heq
    apply Homeomorph.ext
    intro p
    have h1 := (homeomorph_is_shift h₁).choose_spec p
    have h2 := (homeomorph_is_shift h₂).choose_spec p
    dsimp only at heq
    rw [h1, h2, heq]
  exact hinj.countable

end TopologyByExample.Spaces.IntegerShiftRigidSpace

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.RigidContinuumCube
section _Consolidated_008

/-!
# Rigid continuum cube

The rigid dendrite attachment along a countable dense sequence in the product of the continuum
cube $I^I$ with the unit interval $I$. It is a compact, Hausdorff, rigid, non-metrizable
(in fact non-sequentially-compact) space.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Spaces.RigidContinuumCube

/-- An infinite separable $T_1$ space has an injective dense sequence. -/
private theorem dense_injection (X : Type*) [TopologicalSpace X] [SeparableSpace X]
    [T1Space X] [Infinite X] : ∃ d : ℕ → X, Injective d ∧ Dense (range d) := by
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense X
  have : Countable S := hSc.to_subtype
  have : Infinite S := hSd.infinite.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ S) := nonempty_equiv_of_countable
  exact ⟨Subtype.val ∘ e, Subtype.val_injective.comp e.injective,
    by simpa [range_comp, e.surjective.range_eq] using hSd⟩

private theorem continuumCubeProd_infinite : Infinite (ContinuumCube × unitInterval) :=
  have : Infinite unitInterval := Set.infinite_coe_iff.mpr (Set.Icc_infinite zero_lt_one)
  Infinite.of_injective (fun t : unitInterval ↦ (fun _ ↦ (0 : unitInterval), t))
    (fun _ _ h ↦ congrArg Prod.snd h)

private theorem exists_continuumCubeProdDenseSeq :
    ∃ d : ℕ → ContinuumCube × unitInterval, Injective d ∧ Dense (range d) := by
  have : SeparableSpace ContinuumCube := ContinuumCube.separableSpace
  have : Infinite (ContinuumCube × unitInterval) := continuumCubeProd_infinite
  exact dense_injection (ContinuumCube × unitInterval)

/-- A chosen injective dense sequence in `ContinuumCube × unitInterval`. -/
noncomputable def continuumCubeProdDenseSeq : ℕ → ContinuumCube × unitInterval :=
  exists_continuumCubeProdDenseSeq.choose

private theorem continuumCubeProdDenseSeq_injective : Injective continuumCubeProdDenseSeq :=
  exists_continuumCubeProdDenseSeq.choose_spec.1

theorem continuumCubeProdDenseSeq_dense : Dense (range continuumCubeProdDenseSeq) :=
  exists_continuumCubeProdDenseSeq.choose_spec.2

/-- A compact, Hausdorff, rigid, non-metrizable space obtained by rigid dendrite attachment to
`ContinuumCube × unitInterval`. -/
abbrev Space : Type := RigidAttachment (ContinuumCube × unitInterval) continuumCubeProdDenseSeq

/-- `Space` is nonempty. -/
instance nonempty : Nonempty Space :=
  ⟨RigidAttachment.baseIncl (fun _ ↦ 0, 0)⟩

/-- `Space` is nontrivial. -/
instance nontrivial : Nontrivial Space :=
  ⟨⟨RigidAttachment.baseIncl (fun _ ↦ 0, 0), RigidAttachment.baseIncl (fun _ ↦ 0, 1), fun h ↦
    zero_ne_one (congrArg (fun x ↦ (RigidAttachment.baseRetract x).2) h)⟩⟩

/-- `Space` is compact. -/
theorem compactSpace : CompactSpace Space :=
  RigidAttachment.compactSpace

/-- `Space` is Hausdorff. -/
theorem t2Space : T2Space Space :=
  RigidAttachment.t2Space

/-- `Space` is rigid. -/
theorem rigidSpace : RigidSpace Space := by
  have : InjectivelyPathConnectedSpace ContinuumCube := ContinuumCube.injectivelyPathConnectedSpace
  have : ConnectedSpace ContinuumCube := inferInstance
  have : Nontrivial ContinuumCube :=
    ⟨⟨fun _ ↦ 0, fun _ ↦ 1, fun h ↦ zero_ne_one (congrFun h 0)⟩⟩
  exact RigidAttachment.rigidSpace RigidCompactCombAttachment.preconnected_punctured_product
    continuumCubeProdDenseSeq_injective continuumCubeProdDenseSeq_dense

/-- `Space` is not sequentially compact, since it retracts continuously onto the continuum cube. -/
theorem not_seqCompactSpace : ¬SeqCompactSpace Space := by
  intro h
  let r : Space → ContinuumCube :=
    Prod.fst ∘ RigidAttachment.baseRetract (d := continuumCubeProdDenseSeq)
  have hr : Continuous r := continuous_fst.comp RigidAttachment.baseRetract.continuous
  have hsurj : Surjective r := fun x ↦ ⟨RigidAttachment.baseIncl (x, 0), rfl⟩
  have hseq : IsSeqCompact (univ : Set ContinuumCube) := by
    rw [← hsurj.range_eq, ← image_univ]
    exact h.isSeqCompact_univ.image hr.seqContinuous
  exact ContinuumCube.not_seqCompactSpace ⟨hseq⟩

end TopologyByExample.Spaces.RigidContinuumCube

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace
section _Consolidated_009

/-!
# Hausdorff cyclic-torsion non-compact-open space

A Hausdorff space whose homeomorphism group is isomorphic to $\bigoplus_{j \in \mathbb{N}}
\mathbb{Z}/3\mathbb{Z}$ (countable, abelian, torsion of exponent $3$), yet fails to be a
topological group in the compact-open topology.

For each $j \in \mathbb{N}$, the $j$-th connected component $C_j$ consists of three hub points
$\mathrm{hub}(j, c)$ ($c \in \mathrm{Fin}\, 3$) together with, for each $c \in \mathrm{Fin}\, 3$
and $m \in \mathbb{N}$, a copy of the compact connected rigid dendrite subtree
`RigidSubtree (Nat.pair j m)` rooted at $\mathrm{hub}(j, c)$ whose upper stem region
($\mathrm{stemRatio} > 3/4$) accumulates at $\mathrm{hub}(j, c + 1)$ as $m \to \infty$. The hub
points are characterized as the points with no compact neighbourhood, and rigidity forces every
homeomorphism to act on each $C_j$ as a cyclic shift $c \mapsto c + r_j \pmod 3$. Adding an apex
point whose $n$-th basic neighbourhood contains the $0$-th star neighbourhoods for $j \ge n$ and
the $1$-st star neighbourhoods for $(\mathrm{unpair}\, j)_1 \ge n$ forces every homeomorphism to
have finite support ($r_j = 0$ for all sufficiently large $j$), while the single-component cyclic
shifts $c_{\mathrm{pair}(n, k)}$ converge to the identity in the compact-open topology along
$\mathrm{atTop} \times_{\mathrm{curry}} \mathrm{atTop}$ even though their squares do not.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Set Function Topology TopologicalSpace

namespace TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace

/-- Cyclic successor on `Fin 3`. -/
def next3 (c : Fin 3) : Fin 3 := ⟨(c.val + 1) % 3, Nat.mod_lt _ (by decide)⟩

/-- Cyclic predecessor on `Fin 3`. -/
def prev3 (c : Fin 3) : Fin 3 := ⟨(c.val + 2) % 3, Nat.mod_lt _ (by decide)⟩

/-- Cyclic addition on `Fin 3`. -/
def add3 (c r : Fin 3) : Fin 3 := ⟨(c.val + r.val) % 3, Nat.mod_lt _ (by decide)⟩

private theorem next3_prev3 (c : Fin 3) : next3 (prev3 c) = c := by fin_cases c <;> decide
private theorem prev3_next3 (c : Fin 3) : prev3 (next3 c) = c := by fin_cases c <;> decide
private theorem add3_zero (c : Fin 3) : add3 c 0 = c := by fin_cases c <;> decide
private theorem add3_one (c : Fin 3) : add3 c 1 = next3 c := by fin_cases c <;> decide
private theorem add3_assoc (c r s : Fin 3) : add3 (add3 c r) s = add3 c (add3 r s) := by
  fin_cases c <;> fin_cases r <;> fin_cases s <;> decide
private theorem add3_comm (r s : Fin 3) : add3 r s = add3 s r := by
  fin_cases r <;> fin_cases s <;> decide
private theorem add3_three (c r : Fin 3) : add3 (add3 (add3 c r) r) r = c := by
  fin_cases c <;> fin_cases r <;> decide
private theorem add3_next3 (c r : Fin 3) : add3 (next3 c) r = next3 (add3 c r) := by
  fin_cases c <;> fin_cases r <;> decide
private theorem add3_prev3 (c r : Fin 3) : add3 (prev3 c) r = prev3 (add3 c r) := by
  fin_cases c <;> fin_cases r <;> decide

/-- Punctured `RigidSubtree n`, removing `root n`. -/
abbrev BranchPt (n : ℕ) : Type := {z : RigidSubtree n // z ≠ RigidSubtree.root n}

/-- Carrier of the Hausdorff cyclic-torsion non-compact-open space. -/
inductive Point : Type
  | apex
  | hub (j : ℕ) (c : Fin 3)
  | branch (j : ℕ) (c : Fin 3) (m : ℕ) (x : BranchPt (Nat.pair j m))

instance : Nonempty Point := ⟨Point.apex⟩

instance : Nontrivial Point := ⟨⟨Point.apex, Point.hub 0 0, by intro h; cases h⟩⟩

/-- Canonical star neighbourhood of `hub j c` inside the `j`-th component. -/
def starNbhd (j : ℕ) (c : Fin 3) : Set Point :=
  {p | match p with
    | .apex => False
    | .hub j' c' => j' = j ∧ c' = c
    | .branch j' c' m x => j' = j ∧
        ((c' = c ∧ RigidSubtree.stemRatio (Nat.pair j' m) x.val < 1 / 4) ∨
         (c' = prev3 c ∧ 3 / 4 < RigidSubtree.stemRatio (Nat.pair j' m) x.val))}

/-- The `n`-th basic open neighbourhood of `apex`. -/
def hood (n : ℕ) : Set Point :=
  {p | p = .apex ∨ (∃ j, n ≤ j ∧ p ∈ starNbhd j 0) ∨
    (∃ j, n ≤ (Nat.unpair j).1 ∧ p ∈ starNbhd j 1)}

private theorem hood_anti {m n : ℕ} (h : m ≤ n) : hood n ⊆ hood m := by
  rintro p (rfl | ⟨j, hj, hp⟩ | ⟨j, hj, hp⟩)
  · exact Or.inl rfl
  · exact Or.inr (Or.inl ⟨j, h.trans hj, hp⟩)
  · exact Or.inr (Or.inr ⟨j, h.trans hj, hp⟩)

private theorem starNbhd_disjoint {j₁ j₂ : ℕ} {c₁ c₂ : Fin 3} (hne : (j₁, c₁) ≠ (j₂, c₂)) :
    Disjoint (starNbhd j₁ c₁) (starNbhd j₂ c₂) := by
  refine Set.disjoint_left.2 fun p h1 h2 ↦ ?_
  cases p with
  | apex => exact h1
  | hub j c =>
    rcases h1 with ⟨rfl, rfl⟩
    rcases h2 with ⟨rfl, rfl⟩
    exact hne rfl
  | branch j c m x =>
    rcases h1 with ⟨rfl, ⟨rfl, hlt⟩ | ⟨hc1, hgt⟩⟩ <;>
    rcases h2 with ⟨rfl, ⟨hc2, hlt2⟩ | ⟨hc2, hgt2⟩⟩
    · exact hne (Prod.ext rfl hc2)
    · linarith
    · linarith
    · have hprev : prev3 c₁ = prev3 c₂ := hc1.symm.trans hc2
      have : c₁ = c₂ := by rw [← next3_prev3 c₁, hprev, next3_prev3]
      exact hne (Prod.ext rfl this)

private theorem hub_mem_starNbhd (j : ℕ) (c : Fin 3) : Point.hub j c ∈ starNbhd j c :=
  ⟨rfl, rfl⟩

/-- Topology on `Point`. -/
instance : TopologicalSpace Point where
  IsOpen U :=
    (∀ j c m, IsOpen (Point.branch j c m ⁻¹' U)) ∧
    (∀ j c, Point.hub j c ∈ U →
      (∃ δ > 0, ∀ m (x : BranchPt (Nat.pair j m)),
        RigidSubtree.stemRatio (Nat.pair j m) x.val < δ → Point.branch j c m x ∈ U) ∧
      (∃ N : ℕ, ∀ m ≥ N, ∀ (x : BranchPt (Nat.pair j m)),
        3 / 4 < RigidSubtree.stemRatio (Nat.pair j m) x.val →
          Point.branch j (prev3 c) m x ∈ U)) ∧
    (Point.apex ∈ U → ∃ n : ℕ, hood n ⊆ U)
  isOpen_univ :=
    ⟨fun _ _ _ ↦ isOpen_univ,
     fun _ _ _ ↦ ⟨⟨1, zero_lt_one, fun _ _ _ ↦ trivial⟩, ⟨0, fun _ _ _ _ ↦ trivial⟩⟩,
     fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨fun j c m ↦ (hs.1 j c m).inter (ht.1 j c m), ?_, ?_⟩
    · intro j c ⟨hsu, htu⟩
      obtain ⟨⟨δ₁, hδ₁, hs₁⟩, ⟨N₁, hs₂⟩⟩ := hs.2.1 j c hsu
      obtain ⟨⟨δ₂, hδ₂, ht₁⟩, ⟨N₂, ht₂⟩⟩ := ht.2.1 j c htu
      exact ⟨⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun m x hx ↦
          ⟨hs₁ m x (lt_of_lt_of_le hx (min_le_left _ _)),
           ht₁ m x (lt_of_lt_of_le hx (min_le_right _ _))⟩⟩,
        ⟨max N₁ N₂, fun m hm x hx ↦
          ⟨hs₂ m ((le_max_left _ _).trans hm) x hx,
           ht₂ m ((le_max_right _ _).trans hm) x hx⟩⟩⟩
    · rintro ⟨hsa, hta⟩
      obtain ⟨n₁, hn₁⟩ := hs.2.2 hsa
      obtain ⟨n₂, hn₂⟩ := ht.2.2 hta
      exact ⟨max n₁ n₂, subset_inter ((hood_anti (le_max_left _ _)).trans hn₁)
        ((hood_anti (le_max_right _ _)).trans hn₂)⟩
  isOpen_sUnion S hS := by
    refine ⟨fun j c m ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1 j c m
    · rintro j c ⟨s, hs, hcs⟩
      obtain ⟨⟨δ, hδ, h1⟩, ⟨N, h2⟩⟩ := (hS s hs).2.1 j c hcs
      exact ⟨⟨δ, hδ, fun m x hx ↦ ⟨s, hs, h1 m x hx⟩⟩,
        ⟨N, fun m hm x hx ↦ ⟨s, hs, h2 m hm x hx⟩⟩⟩
    · rintro ⟨s, hs, has⟩
      obtain ⟨n, hn⟩ := (hS s hs).2.2 has
      exact ⟨n, hn.trans (subset_sUnion_of_mem hs)⟩

private theorem continuous_branch (j : ℕ) (c : Fin 3) (m : ℕ) :
    Continuous (Point.branch j c m) :=
  continuous_def.2 fun _ hU ↦ hU.1 j c m

private theorem isOpen_branch_image (j : ℕ) (c : Fin 3) (m : ℕ)
    {W : Set (BranchPt (Nat.pair j m))} (hW : IsOpen W) :
    IsOpen (Point.branch j c m '' W) := by
  refine ⟨fun j' c' m' ↦ ?_, fun _ _ h ↦ (by rcases h with ⟨_, _, h⟩; cases h),
    fun h ↦ (by rcases h with ⟨_, _, h⟩; cases h)⟩
  by_cases heq : j' = j ∧ c' = c ∧ m' = m
  · rcases heq with ⟨rfl, rfl, rfl⟩
    have hpre : Point.branch j' c' m' ⁻¹' (Point.branch j' c' m' '' W) = W :=
      preimage_image_eq W (fun _ _ h ↦ by injection h)
    rwa [hpre]
  · have hpre : Point.branch j' c' m' ⁻¹' (Point.branch j c m '' W) = ∅ := by
      ext x; simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
        not_and]
      intro y _ hy
      injection hy with hj hc hm
      exact heq ⟨hj.symm, hc.symm, hm.symm⟩
    rw [hpre]; exact isOpen_empty

private theorem isOpenEmbedding_branch (j : ℕ) (c : Fin 3) (m : ℕ) :
    IsOpenEmbedding (Point.branch j c m) :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_branch j c m)
    (fun _ _ h ↦ by injection h) (fun _ hW ↦ isOpen_branch_image j c m hW)

private theorem isOpen_starNbhd (j : ℕ) (c : Fin 3) : IsOpen (starNbhd j c) := by
  refine ⟨fun j' c' m' ↦ ?_, ?_, fun h ↦ h.elim⟩
  · by_cases hj : j' = j
    · subst j'
      by_cases hc1 : c' = c
      · subst c'
        have hpre : Point.branch j c m' ⁻¹' starNbhd j c =
            {x : BranchPt (Nat.pair j m') |
              RigidSubtree.stemRatio (Nat.pair j m') x.val < 1 / 4} := by
          ext x; simp only [mem_preimage, starNbhd, mem_ofPred_eq]
          constructor
          · rintro ⟨_, ⟨_, hlt⟩ | ⟨hprev, _⟩⟩
            · exact hlt
            · exfalso; revert hprev; fin_cases c <;> decide
          · intro hlt; exact ⟨trivial, Or.inl ⟨trivial, hlt⟩⟩
        rw [hpre]
        exact isOpen_lt ((RigidSubtree.continuous_stemRatio _).comp continuous_subtypeVal)
          continuous_const
      · by_cases hc2 : c' = prev3 c
        · subst c'
          have hpre : Point.branch j (prev3 c) m' ⁻¹' starNbhd j c =
              {x : BranchPt (Nat.pair j m') |
                3 / 4 < RigidSubtree.stemRatio (Nat.pair j m') x.val} := by
            ext x; simp only [mem_preimage, starNbhd, mem_ofPred_eq]
            constructor
            · rintro ⟨_, ⟨heq, _⟩ | ⟨_, hgt⟩⟩
              · exact (hc1 heq).elim
              · exact hgt
            · intro hgt; exact ⟨trivial, Or.inr ⟨trivial, hgt⟩⟩
          rw [hpre]
          exact isOpen_lt continuous_const
            ((RigidSubtree.continuous_stemRatio _).comp continuous_subtypeVal)
        · have hpre : Point.branch j c' m' ⁻¹' starNbhd j c = ∅ := by
            ext x; simp only [mem_preimage, starNbhd, mem_ofPred_eq, mem_empty_iff_false, iff_false]
            rintro ⟨_, ⟨h1, _⟩ | ⟨h2, _⟩⟩
            · exact hc1 h1
            · exact hc2 h2
          rw [hpre]; exact isOpen_empty
    · have hpre : Point.branch j' c' m' ⁻¹' starNbhd j c = ∅ := by
        ext x; simp [starNbhd, hj]
      rw [hpre]; exact isOpen_empty
  · rintro j' c' ⟨rfl, rfl⟩
    exact ⟨⟨1 / 4, by norm_num, fun m x hx ↦ ⟨rfl, Or.inl ⟨rfl, hx⟩⟩⟩,
      ⟨0, fun m _ x hx ↦ ⟨rfl, Or.inr ⟨rfl, hx⟩⟩⟩⟩

private theorem isOpen_hood (n : ℕ) : IsOpen (hood n) := by
  refine ⟨fun j c m ↦ ?_, ?_, fun _ ↦ ⟨n, Subset.rfl⟩⟩
  · have hpre : Point.branch j c m ⁻¹' hood n =
        (if n ≤ j then Point.branch j c m ⁻¹' starNbhd j 0 else ∅) ∪
        (if n ≤ (Nat.unpair j).1 then Point.branch j c m ⁻¹' starNbhd j 1 else ∅) := by
      ext x
      simp only [mem_preimage, hood, mem_ofPred_eq, mem_union, reduceCtorEq, false_or]
      constructor
      · rintro (⟨j', hj', hx⟩ | ⟨j', hj', hx⟩)
        · have hjj : j = j' := hx.1
          subst hjj; left; simp [hj', hx]
        · have hjj : j = j' := hx.1
          subst hjj; right; simp [hj', hx]
      · rintro (h | h)
        · split_ifs at h with hj
          · exact Or.inl ⟨j, hj, h⟩
          · exact h.elim
        · split_ifs at h with hj
          · exact Or.inr ⟨j, hj, h⟩
          · exact h.elim
    rw [hpre]
    apply IsOpen.union
    · split_ifs
      · exact (isOpen_starNbhd j 0).1 j c m
      · exact isOpen_empty
    · split_ifs
      · exact (isOpen_starNbhd j 1).1 j c m
      · exact isOpen_empty
  · rintro j c (h | ⟨j', hj', h1⟩ | ⟨j', hj', h1⟩)
    · cases h
    · rcases h1 with ⟨rfl, rfl⟩
      exact ⟨⟨1 / 4, by norm_num, fun m x hx ↦ Or.inr (Or.inl ⟨j, hj', rfl, Or.inl ⟨rfl, hx⟩⟩)⟩,
        ⟨0, fun m _ x hx ↦ Or.inr (Or.inl ⟨j, hj', rfl, Or.inr ⟨rfl, hx⟩⟩)⟩⟩
    · rcases h1 with ⟨rfl, rfl⟩
      exact ⟨⟨1 / 4, by norm_num, fun m x hx ↦ Or.inr (Or.inr ⟨j, hj', rfl, Or.inl ⟨rfl, hx⟩⟩)⟩,
        ⟨0, fun m _ x hx ↦ Or.inr (Or.inr ⟨j, hj', rfl, Or.inr ⟨rfl, hx⟩⟩)⟩⟩

/-- The `j`-th component of `Point`. -/
def comp (j : ℕ) : Set Point :=
  {p | match p with
    | .apex => False
    | .hub j' _ => j' = j
    | .branch j' _ _ _ => j' = j}

private theorem isOpen_comp (j : ℕ) : IsOpen (comp j) := by
  refine ⟨fun j' c' m' ↦ ?_, fun j' c' h ↦ ?_, fun h ↦ h.elim⟩
  · by_cases hj : j' = j
    · subst j'
      have hpre : Point.branch j c' m' ⁻¹' comp j = univ := by ext x; simp [comp]
      rw [hpre]; exact isOpen_univ
    · have hpre : Point.branch j' c' m' ⁻¹' comp j = ∅ := by ext x; simp [comp, hj]
      rw [hpre]; exact isOpen_empty
  · change j' = j at h; subst j'
    exact ⟨⟨1, zero_lt_one, fun _ _ _ ↦ rfl⟩, ⟨0, fun _ _ _ _ ↦ rfl⟩⟩

private theorem hood_disjoint_comp (j : ℕ) : Disjoint (hood (j + 1)) (comp j) := by
  refine Set.disjoint_left.2 fun p hp1 hp2 ↦ ?_
  cases p with
  | apex => exact hp2
  | hub j' c' =>
    change j' = j at hp2; subst j'
    rcases hp1 with h | ⟨k, hk, h1⟩ | ⟨k, hk, h1⟩
    · cases h
    · rcases h1 with ⟨rfl, _⟩; omega
    · rcases h1 with ⟨rfl, _⟩; have := Nat.unpair_left_le j; omega
  | branch j' c' m x =>
    change j' = j at hp2; subst j'
    rcases hp1 with h | ⟨k, hk, h1⟩ | ⟨k, hk, h1⟩
    · cases h
    · rcases h1 with ⟨rfl, _⟩; omega
    · rcases h1 with ⟨rfl, _⟩; have := Nat.unpair_left_le j; omega

private theorem isClosed_comp (j : ℕ) : IsClosed (comp j) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun j' c' m' ↦ ?_, fun j' c' h ↦ ?_,
    fun _ ↦ ⟨j + 1, (hood_disjoint_comp j).subset_compl_right⟩⟩
  · by_cases hj : j' = j
    · subst j'
      have hpre : Point.branch j c' m' ⁻¹' (comp j)ᶜ = ∅ := by ext x; simp [comp]
      rw [hpre]; exact isOpen_empty
    · have hpre : Point.branch j' c' m' ⁻¹' (comp j)ᶜ = univ := by ext x; simp [comp, hj]
      rw [hpre]; exact isOpen_univ
  · change j' ≠ j at h
    exact ⟨⟨1, zero_lt_one, fun _ _ _ ↦ h⟩, ⟨0, fun _ _ _ _ ↦ h⟩⟩

/-- `Point` is Hausdorff. -/
theorem t2Space : T2Space Point := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | apex =>
    cases y with
    | apex => exact (hxy rfl).elim
    | hub j c => exact ⟨hood (j + 1), comp j, isOpen_hood _, isOpen_comp _, Or.inl rfl, rfl,
        hood_disjoint_comp j⟩
    | branch j c m z => exact ⟨hood (j + 1), comp j, isOpen_hood _, isOpen_comp _, Or.inl rfl, rfl,
        hood_disjoint_comp j⟩
  | hub j₁ c₁ =>
    cases y with
    | apex => exact ⟨comp j₁, hood (j₁ + 1), isOpen_comp _, isOpen_hood _, rfl, Or.inl rfl,
        (hood_disjoint_comp j₁).symm⟩
    | hub j₂ c₂ =>
      have hne : (j₁, c₁) ≠ (j₂, c₂) := fun h ↦ hxy (by cases h; rfl)
      exact ⟨starNbhd j₁ c₁, starNbhd j₂ c₂, isOpen_starNbhd _ _, isOpen_starNbhd _ _,
        hub_mem_starNbhd _ _, hub_mem_starNbhd _ _, starNbhd_disjoint hne⟩
    | branch j₂ c₂ m₂ z₂ =>
      let r := RigidSubtree.stemRatio (Nat.pair j₂ m₂) z₂.val
      have hrpos : 0 < r := (RigidSubtree.stemRatio_pos_iff _ _).2 z₂.property
      let δ := min (r / 2) (1 / 4)
      have hδ : 0 < δ := lt_min (half_pos hrpos) (by norm_num)
      let U : Set Point :=
        {p | match p with
          | .apex => False
          | .hub j' c' => j' = j₁ ∧ c' = c₁
          | .branch j' c' m x => j' = j₁ ∧
              ((c' = c₁ ∧ RigidSubtree.stemRatio (Nat.pair j' m) x.val < δ) ∨
               (c' = prev3 c₁ ∧ m ≥ m₂ + 1 ∧
                 3 / 4 < RigidSubtree.stemRatio (Nat.pair j' m) x.val))}
      have hUo : IsOpen U := by
        refine ⟨fun j' c' m' ↦ ?_, ?_, fun h ↦ h.elim⟩
        · by_cases hj : j' = j₁
          · subst j'
            by_cases hc1 : c' = c₁
            · subst c'
              have hpre : Point.branch j₁ c₁ m' ⁻¹' U =
                  {x : BranchPt (Nat.pair j₁ m') |
                    RigidSubtree.stemRatio (Nat.pair j₁ m') x.val < δ} := by
                ext x; simp only [mem_preimage, U, mem_ofPred_eq]
                constructor
                · rintro ⟨_, ⟨_, hlt⟩ | ⟨hp, _⟩⟩
                  · exact hlt
                  · exfalso; revert hp; fin_cases c₁ <;> decide
                · intro hlt; exact ⟨trivial, Or.inl ⟨trivial, hlt⟩⟩
              rw [hpre]
              exact isOpen_lt ((RigidSubtree.continuous_stemRatio _).comp continuous_subtypeVal)
                continuous_const
            · by_cases hc2 : c' = prev3 c₁
              · subst c'
                by_cases hm : m' ≥ m₂ + 1
                · have hpre : Point.branch j₁ (prev3 c₁) m' ⁻¹' U =
                      {x : BranchPt (Nat.pair j₁ m') |
                        3 / 4 < RigidSubtree.stemRatio (Nat.pair j₁ m') x.val} := by
                    ext x; simp only [mem_preimage, U, mem_ofPred_eq]
                    constructor
                    · rintro ⟨_, ⟨h1, _⟩ | ⟨_, _, hgt⟩⟩
                      · exact (hc1 h1).elim
                      · exact hgt
                    · intro hgt; exact ⟨trivial, Or.inr ⟨trivial, hm, hgt⟩⟩
                  rw [hpre]
                  exact isOpen_lt continuous_const
                    ((RigidSubtree.continuous_stemRatio _).comp continuous_subtypeVal)
                · have hpre : Point.branch j₁ (prev3 c₁) m' ⁻¹' U = ∅ := by
                    ext x
                    simp only [mem_preimage, U, mem_ofPred_eq, mem_empty_iff_false, iff_false]
                    rintro ⟨_, ⟨h1, _⟩ | ⟨_, hm', _⟩⟩
                    · exact hc1 h1
                    · exact hm hm'
                  rw [hpre]; exact isOpen_empty
              · have hpre : Point.branch j₁ c' m' ⁻¹' U = ∅ := by
                  ext x; simp only [mem_preimage, U, mem_ofPred_eq, mem_empty_iff_false, iff_false]
                  rintro ⟨_, ⟨h1, _⟩ | ⟨h2, _⟩⟩
                  · exact hc1 h1
                  · exact hc2 h2
                rw [hpre]; exact isOpen_empty
          · have hpre : Point.branch j' c' m' ⁻¹' U = ∅ := by ext x; simp [U, hj]
            rw [hpre]; exact isOpen_empty
        · rintro j' c' ⟨rfl, rfl⟩
          exact ⟨⟨δ, hδ, fun m x hx ↦ ⟨rfl, Or.inl ⟨rfl, hx⟩⟩⟩,
            ⟨m₂ + 1, fun m hm x hx ↦ ⟨rfl, Or.inr ⟨rfl, hm, hx⟩⟩⟩⟩
      let V : Set Point := Point.branch j₂ c₂ m₂ ''
        {x : BranchPt (Nat.pair j₂ m₂) | δ < RigidSubtree.stemRatio (Nat.pair j₂ m₂) x.val}
      have hVo : IsOpen V := isOpen_branch_image j₂ c₂ m₂
        (isOpen_lt continuous_const
          ((RigidSubtree.continuous_stemRatio _).comp continuous_subtypeVal))
      have hyV : Point.branch j₂ c₂ m₂ z₂ ∈ V :=
        ⟨z₂, lt_of_le_of_lt (min_le_left _ _) (half_lt_self hrpos), rfl⟩
      refine ⟨U, V, hUo, hVo, ⟨rfl, rfl⟩, hyV, ?_⟩
      refine Set.disjoint_left.2 ?_
      rintro _ hpU ⟨x, hx, rfl⟩
      rcases hpU with ⟨rfl, ⟨rfl, hlt⟩ | ⟨_, hm, _⟩⟩
      · exact not_lt_of_gt hlt hx
      · omega
  | branch j₁ c₁ m₁ z₁ =>
    cases y with
    | apex => exact ⟨comp j₁, hood (j₁ + 1), isOpen_comp _, isOpen_hood _, rfl, Or.inl rfl,
        (hood_disjoint_comp j₁).symm⟩
    | hub j₂ c₂ =>
      let r := RigidSubtree.stemRatio (Nat.pair j₁ m₁) z₁.val
      have hrpos : 0 < r := (RigidSubtree.stemRatio_pos_iff _ _).2 z₁.property
      let δ := min (r / 2) (1 / 4)
      have hδ : 0 < δ := lt_min (half_pos hrpos) (by norm_num)
      let U : Set Point :=
        {p | match p with
          | .apex => False
          | .hub j' c' => j' = j₂ ∧ c' = c₂
          | .branch j' c' m x => j' = j₂ ∧
              ((c' = c₂ ∧ RigidSubtree.stemRatio (Nat.pair j' m) x.val < δ) ∨
               (c' = prev3 c₂ ∧ m ≥ m₁ + 1 ∧
                 3 / 4 < RigidSubtree.stemRatio (Nat.pair j' m) x.val))}
      have hUo : IsOpen U := by
        refine ⟨fun j' c' m' ↦ ?_, ?_, fun h ↦ h.elim⟩
        · by_cases hj : j' = j₂
          · subst j'
            by_cases hc1 : c' = c₂
            · subst c'
              have hpre : Point.branch j₂ c₂ m' ⁻¹' U =
                  {x : BranchPt (Nat.pair j₂ m') |
                    RigidSubtree.stemRatio (Nat.pair j₂ m') x.val < δ} := by
                ext x; simp only [mem_preimage, U, mem_ofPred_eq]
                constructor
                · rintro ⟨_, ⟨_, hlt⟩ | ⟨hp, _⟩⟩
                  · exact hlt
                  · exfalso; revert hp; fin_cases c₂ <;> decide
                · intro hlt; exact ⟨trivial, Or.inl ⟨trivial, hlt⟩⟩
              rw [hpre]
              exact isOpen_lt ((RigidSubtree.continuous_stemRatio _).comp continuous_subtypeVal)
                continuous_const
            · by_cases hc2 : c' = prev3 c₂
              · subst c'
                by_cases hm : m' ≥ m₁ + 1
                · have hpre : Point.branch j₂ (prev3 c₂) m' ⁻¹' U =
                      {x : BranchPt (Nat.pair j₂ m') |
                        3 / 4 < RigidSubtree.stemRatio (Nat.pair j₂ m') x.val} := by
                    ext x; simp only [mem_preimage, U, mem_ofPred_eq]
                    constructor
                    · rintro ⟨_, ⟨h1, _⟩ | ⟨_, _, hgt⟩⟩
                      · exact (hc1 h1).elim
                      · exact hgt
                    · intro hgt; exact ⟨trivial, Or.inr ⟨trivial, hm, hgt⟩⟩
                  rw [hpre]
                  exact isOpen_lt continuous_const
                    ((RigidSubtree.continuous_stemRatio _).comp continuous_subtypeVal)
                · have hpre : Point.branch j₂ (prev3 c₂) m' ⁻¹' U = ∅ := by
                    ext x
                    simp only [mem_preimage, U, mem_ofPred_eq, mem_empty_iff_false, iff_false]
                    rintro ⟨_, ⟨h1, _⟩ | ⟨_, hm', _⟩⟩
                    · exact hc1 h1
                    · exact hm hm'
                  rw [hpre]; exact isOpen_empty
              · have hpre : Point.branch j₂ c' m' ⁻¹' U = ∅ := by
                  ext x; simp only [mem_preimage, U, mem_ofPred_eq, mem_empty_iff_false, iff_false]
                  rintro ⟨_, ⟨h1, _⟩ | ⟨h2, _⟩⟩
                  · exact hc1 h1
                  · exact hc2 h2
                rw [hpre]; exact isOpen_empty
          · have hpre : Point.branch j' c' m' ⁻¹' U = ∅ := by ext x; simp [U, hj]
            rw [hpre]; exact isOpen_empty
        · rintro j' c' ⟨rfl, rfl⟩
          exact ⟨⟨δ, hδ, fun m x hx ↦ ⟨rfl, Or.inl ⟨rfl, hx⟩⟩⟩,
            ⟨m₁ + 1, fun m hm x hx ↦ ⟨rfl, Or.inr ⟨rfl, hm, hx⟩⟩⟩⟩
      let V : Set Point := Point.branch j₁ c₁ m₁ ''
        {x : BranchPt (Nat.pair j₁ m₁) | δ < RigidSubtree.stemRatio (Nat.pair j₁ m₁) x.val}
      have hVo : IsOpen V := isOpen_branch_image j₁ c₁ m₁
        (isOpen_lt continuous_const
          ((RigidSubtree.continuous_stemRatio _).comp continuous_subtypeVal))
      have hxV : Point.branch j₁ c₁ m₁ z₁ ∈ V :=
        ⟨z₁, lt_of_le_of_lt (min_le_left _ _) (half_lt_self hrpos), rfl⟩
      refine ⟨V, U, hVo, hUo, hxV, ⟨rfl, rfl⟩, ?_⟩
      refine Set.disjoint_left.2 ?_
      rintro _ ⟨x, hx, rfl⟩ hpU
      rcases hpU with ⟨rfl, ⟨rfl, hlt⟩ | ⟨_, hm, _⟩⟩
      · exact not_lt_of_gt hlt hx
      · omega
    | branch j₂ c₂ m₂ z₂ =>
      by_cases heq : j₁ = j₂ ∧ c₁ = c₂ ∧ m₁ = m₂
      · rcases heq with ⟨rfl, rfl, rfl⟩
        have hne : z₁ ≠ z₂ := fun h ↦ hxy (by rw [h])
        obtain ⟨U, V, hUo, hVo, hz1, hz2, hUV⟩ := t2_separation hne
        refine ⟨Point.branch j₁ c₁ m₁ '' U, Point.branch j₁ c₁ m₁ '' V,
          isOpen_branch_image _ _ _ hUo, isOpen_branch_image _ _ _ hVo,
          ⟨z₁, hz1, rfl⟩, ⟨z₂, hz2, rfl⟩, ?_⟩
        refine Set.disjoint_left.2 ?_
        rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
        injection hab with _ _ _ hab'
        exact Set.disjoint_left.1 hUV ha (hab' ▸ hb)
      · refine ⟨Point.branch j₁ c₁ m₁ '' univ, Point.branch j₂ c₂ m₂ '' univ,
          isOpen_branch_image _ _ _ isOpen_univ, isOpen_branch_image _ _ _ isOpen_univ,
          ⟨z₁, mem_univ _, rfl⟩, ⟨z₂, mem_univ _, rfl⟩, ?_⟩
        refine Set.disjoint_left.2 ?_
        rintro _ ⟨_, _, rfl⟩ ⟨_, _, hab⟩
        injection hab with hj hc hm
        exact heq ⟨hj.symm, hc.symm, hm.symm⟩

/-! ### Embeddings of each `RigidSubtree (Nat.pair j m)` and connectedness -/

/-- Canonical inclusion of `RigidSubtree (Nat.pair j m)` into `Point` at `(j, c, m)`,
sending `root` to `hub j c`. -/
noncomputable def incl (j : ℕ) (c : Fin 3) (m : ℕ) (z : RigidSubtree (Nat.pair j m)) : Point := by
  classical
  exact if hz : z = RigidSubtree.root _ then .hub j c else .branch j c m ⟨z, hz⟩

private theorem incl_root (j : ℕ) (c : Fin 3) (m : ℕ) :
    incl j c m (RigidSubtree.root _) = .hub j c := by
  simp [incl]

private theorem incl_injective (j : ℕ) (c : Fin 3) (m : ℕ) : Injective (incl j c m) := by
  intro a b hab
  by_cases ha : a = RigidSubtree.root _ <;> by_cases hb : b = RigidSubtree.root _
  · exact ha.trans hb.symm
  · simp only [incl, ha, hb, ↓reduceDIte] at hab; cases hab
  · simp only [incl, ha, hb, ↓reduceDIte] at hab; cases hab
  · simp only [incl, ha, hb, ↓reduceDIte] at hab
    injection hab with _ _ _ hsub
    exact congrArg Subtype.val hsub

private theorem continuous_incl (j : ℕ) (c : Fin 3) (m : ℕ) : Continuous (incl j c m) := by
  rw [continuous_iff_continuousAt]
  intro z
  rw [continuousAt_def]
  intro U hU
  obtain ⟨W, hWU, hWo, hzW⟩ := mem_nhds_iff.1 hU
  by_cases hz : z = RigidSubtree.root _
  · subst hz
    rw [incl_root] at hzW
    obtain ⟨⟨δ, hδ, h1⟩, -⟩ := hWo.2.1 j c hzW
    refine mem_nhds_iff.2 ⟨{x | RigidSubtree.stemRatio (Nat.pair j m) x < δ}, ?_,
      isOpen_lt (RigidSubtree.continuous_stemRatio _) continuous_const,
      by simp [RigidSubtree.stemRatio_root, hδ]⟩
    intro x hx
    apply hWU
    by_cases hx0 : x = RigidSubtree.root _
    · subst hx0; rwa [incl_root]
    · simp only [incl, hx0, ↓reduceDIte]
      exact h1 m ⟨x, hx0⟩ hx
  · have hzW' : Point.branch j c m ⟨z, hz⟩ ∈ W := by simpa [incl, hz] using hzW
    have hpre_open : IsOpen (Point.branch j c m ⁻¹' W) := hWo.1 j c m
    have hsub_open : IsOpen
        ((Subtype.val : BranchPt (Nat.pair j m) → RigidSubtree (Nat.pair j m)) ''
          (Point.branch j c m ⁻¹' W)) :=
      (isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal) _ hpre_open
    refine mem_nhds_iff.2 ⟨_, ?_, hsub_open, ⟨⟨z, hz⟩, hzW', rfl⟩⟩
    rintro _ ⟨⟨x, hx0⟩, hxW, rfl⟩
    exact hWU (by simpa [incl, hx0] using hxW)

private theorem isClosedEmbedding_incl (j : ℕ) (c : Fin 3) (m : ℕ) :
    IsClosedEmbedding (incl j c m) := by
  have : T2Space Point := t2Space
  exact (continuous_incl j c m).isClosedEmbedding (incl_injective j c m)

private theorem tendsto_tip_hub (j : ℕ) (c : Fin 3) :
    Tendsto (fun m ↦ incl j c m (RigidSubtree.stemPt (Nat.pair j m) 1 zero_le_one le_rfl))
      atTop (𝓝 (.hub j (next3 c))) := by
  rw [tendsto_nhds]
  intro U hUo hU
  obtain ⟨-, ⟨N, hN⟩⟩ := hUo.2.1 j (next3 c) hU
  filter_upwards [eventually_ge_atTop N] with m hm
  have hratio : RigidSubtree.stemRatio (Nat.pair j m)
      (RigidSubtree.stemPt (Nat.pair j m) 1 zero_le_one le_rfl) = 1 :=
    RigidSubtree.stemRatio_stemPt _ zero_le_one le_rfl
  have hne : RigidSubtree.stemPt (Nat.pair j m) 1 zero_le_one le_rfl ≠ RigidSubtree.root _ :=
    (RigidSubtree.stemRatio_pos_iff _ _).1 (by rw [hratio]; norm_num)
  have h1 := hN m hm ⟨_, hne⟩ (by rw [hratio]; norm_num)
  simp only [prev3_next3] at h1
  simpa [incl, hne] using h1

private theorem isPreconnected_comp (j : ℕ) : IsPreconnected (comp j) := by
  let W (c : Fin 3) : Set Point := ⋃ m : ℕ, incl j c m '' univ
  have hWconn : ∀ c : Fin 3, IsPreconnected (W c) := fun c ↦ by
    dsimp only [W]
    rw [← sUnion_range]
    exact isPreconnected_sUnion (.hub j c) _
      (by rintro _ ⟨m, rfl⟩; exact ⟨RigidSubtree.root _, mem_univ _, incl_root j c m⟩)
      (by rintro _ ⟨m, rfl⟩; exact isPreconnected_univ.image _ (continuous_incl j c m).continuousOn)
  have hWnext : ∀ c : Fin 3, IsPreconnected (insert (.hub j (next3 c)) (W c)) := fun c ↦ by
    have hmem : Point.hub j (next3 c) ∈ closure (W c) := by
      refine mem_closure_of_tendsto (tendsto_tip_hub j c) (Eventually.of_forall fun m ↦ ?_)
      exact mem_iUnion.2 ⟨m, _, mem_univ _, rfl⟩
    exact (hWconn c).subset_closure (subset_insert _ _)
      (insert_subset hmem subset_closure)
  have h01 : IsPreconnected (insert (.hub j 1) (W 0) ∪ insert (.hub j 2) (W 1)) :=
    (hWnext 0).union (.hub j 1) (mem_insert _ _)
      (Or.inr (mem_iUnion.2 ⟨0, RigidSubtree.root _, mem_univ _, incl_root j 1 0⟩)) (hWnext 1)
  have h012 : IsPreconnected ((insert (.hub j 1) (W 0) ∪ insert (.hub j 2) (W 1)) ∪ W 2) :=
    h01.union (.hub j 2) (Or.inr (mem_insert _ _))
      (mem_iUnion.2 ⟨0, RigidSubtree.root _, mem_univ _, incl_root j 2 0⟩) (hWconn 2)
  have heq : (insert (.hub j 1) (W 0) ∪ insert (.hub j 2) (W 1)) ∪ W 2 = comp j := by
    ext p
    simp only [mem_union, mem_insert_iff, W, mem_iUnion, mem_image, mem_univ, true_and, comp,
      mem_ofPred_eq]
    constructor
    · rintro (((rfl | ⟨m, z, rfl⟩) | (rfl | ⟨m, z, rfl⟩)) | ⟨m, z, rfl⟩)
      · rfl
      · by_cases hz : z = RigidSubtree.root _ <;> simp [incl, hz]
      · rfl
      · by_cases hz : z = RigidSubtree.root _ <;> simp [incl, hz]
      · by_cases hz : z = RigidSubtree.root _ <;> simp [incl, hz]
    · cases p with
      | apex => intro h; exact h.elim
      | hub j' c' =>
        intro h; change j' = j at h; subst j'
        fin_cases c'
        · exact Or.inl (Or.inl (Or.inr ⟨0, RigidSubtree.root _, incl_root j 0 0⟩))
        · exact Or.inl (Or.inl (Or.inl rfl))
        · exact Or.inl (Or.inr (Or.inl rfl))
      | branch j' c' m z =>
        intro h; change j' = j at h; subst j'
        fin_cases c'
        · exact Or.inl (Or.inl (Or.inr ⟨m, z.val, by simp [incl, z.property]⟩))
        · exact Or.inl (Or.inr (Or.inr ⟨m, z.val, by simp [incl, z.property]⟩))
        · exact Or.inr ⟨m, z.val, by simp [incl, z.property]⟩
  rwa [← heq]

private theorem connectedComponent_apex : connectedComponent Point.apex = {Point.apex} := by
  apply Subset.antisymm _ (singleton_subset_iff.2 mem_connectedComponent)
  intro p hp
  cases p with
  | apex => rfl
  | hub j c =>
    have hclop : IsClopen (comp j) := ⟨isClosed_comp j, isOpen_comp j⟩
    have hsub : connectedComponent Point.apex ⊆ (comp j)ᶜ :=
      isPreconnected_connectedComponent.subset_left_of_subset_union hclop.compl.isOpen
        hclop.isOpen (disjoint_compl_left) (by simp) ⟨.apex, mem_connectedComponent, fun h ↦ h⟩
    exact (hsub hp rfl).elim
  | branch j c m x =>
    have hclop : IsClopen (comp j) := ⟨isClosed_comp j, isOpen_comp j⟩
    have hsub : connectedComponent Point.apex ⊆ (comp j)ᶜ :=
      isPreconnected_connectedComponent.subset_left_of_subset_union hclop.compl.isOpen
        hclop.isOpen (disjoint_compl_left) (by simp) ⟨.apex, mem_connectedComponent, fun h ↦ h⟩
    exact (hsub hp rfl).elim

private theorem homeomorph_apex (h : Point ≃ₜ Point) : h .apex = .apex := by
  have himg : h '' connectedComponent Point.apex = connectedComponent (h .apex) := by
    apply Subset.antisymm
    · exact (isPreconnected_connectedComponent.image _
        h.continuous.continuousOn).subset_connectedComponent
        ⟨.apex, mem_connectedComponent, rfl⟩
    · intro y hy
      refine ⟨h.symm y, ?_, h.apply_symm_apply y⟩
      have := (isPreconnected_connectedComponent.image _
        h.symm.continuous.continuousOn).subset_connectedComponent
        ⟨h .apex, mem_connectedComponent, h.symm_apply_apply .apex⟩
      exact this ⟨y, hy, rfl⟩
  rw [connectedComponent_apex, image_singleton] at himg
  cases hval : h .apex with
  | apex => rfl
  | hub j c =>
    have hsub : comp j ⊆ connectedComponent (h .apex) :=
      (isPreconnected_comp j).subset_connectedComponent (by rw [hval]; rfl)
    have hmem : Point.hub j (next3 c) ∈ ({h .apex} : Set Point) := himg ▸ hsub rfl
    rw [mem_singleton_iff, hval] at hmem
    injection hmem with _ hc
    fin_cases c <;> cases hc
  | branch j c m x =>
    have hsub : comp j ⊆ connectedComponent (h .apex) :=
      (isPreconnected_comp j).subset_connectedComponent (by rw [hval]; rfl)
    have hmem : Point.hub j c ∈ ({h .apex} : Set Point) := himg ▸ hsub rfl
    rw [mem_singleton_iff, hval] at hmem
    cases hmem

/-! ### Characterization of hubs via failure of local compactness -/

private theorem has_compact_nbhd_branch (j : ℕ) (c : Fin 3) (m : ℕ)
    (x : BranchPt (Nat.pair j m)) :
    ∃ K : Set Point, K ∈ 𝓝 (Point.branch j c m x) ∧ IsCompact K := by
  have hpos : 0 < RigidSubtree.stemRatio (Nat.pair j m) x.val :=
    (RigidSubtree.stemRatio_pos_iff _ _).2 x.property
  let ε := RigidSubtree.stemRatio (Nat.pair j m) x.val / 2
  have hε : 0 < ε := half_pos hpos
  let S : Set (RigidSubtree (Nat.pair j m)) :=
    {z | ε ≤ RigidSubtree.stemRatio (Nat.pair j m) z}
  have hScomp : IsCompact S :=
    IsClosed.isCompact
      (isClosed_le (continuous_const (y := ε)) (RigidSubtree.continuous_stemRatio _))
  have hKcomp : IsCompact (incl j c m '' S) := hScomp.image (continuous_incl j c m)
  refine ⟨incl j c m '' S, ?_, hKcomp⟩
  let V : Set (BranchPt (Nat.pair j m)) :=
    {z | ε < RigidSubtree.stemRatio (Nat.pair j m) z.val}
  have hVo : IsOpen (Point.branch j c m '' V) :=
    isOpen_branch_image j c m
      (isOpen_lt continuous_const
        ((RigidSubtree.continuous_stemRatio _).comp continuous_subtypeVal))
  refine mem_nhds_iff.2 ⟨Point.branch j c m '' V, ?_, hVo, ⟨x, half_lt_self hpos, rfl⟩⟩
  rintro _ ⟨z, hz, rfl⟩
  have hz' : ε < RigidSubtree.stemRatio (Nat.pair j m) z.val := hz
  exact ⟨z.val, le_of_lt hz', by simp [incl, z.property]⟩

private theorem not_has_compact_nbhd_hub (j : ℕ) (c : Fin 3) :
    ¬∃ K : Set Point, K ∈ 𝓝 (Point.hub j c) ∧ IsCompact K := by
  rintro ⟨K, hKnhds, hKcomp⟩
  obtain ⟨U, hUK, hUo, hUc⟩ := mem_nhds_iff.1 hKnhds
  obtain ⟨⟨δ, hδ, hδU⟩, -⟩ := hUo.2.1 j c hUc
  let t : ℝ := min (δ / 2) (1 / 8)
  have ht0 : 0 < t := lt_min (half_pos hδ) (by norm_num)
  have ht1 : t ≤ 1 := le_trans (min_le_right _ _) (by norm_num)
  have htδ : t < δ := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hδ)
  have ht34 : t < 3 / 4 := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
  let pt (m : ℕ) : Point :=
    Point.branch j c m ⟨RigidSubtree.stemPt (Nat.pair j m) t ht0.le ht1,
      (RigidSubtree.stemRatio_pos_iff _ _).1 (by rw [RigidSubtree.stemRatio_stemPt]; exact ht0)⟩
  have hptU : ∀ m, pt m ∈ U := fun m ↦
    hδU m _ (by rw [RigidSubtree.stemRatio_stemPt]; exact htδ)
  let A : Set Point := range pt
  have hAclosed : IsClosed A := by
    rw [← isOpen_compl_iff]
    refine ⟨fun j' c' m' ↦ ?_, fun j' c' h ↦ ?_, ?_⟩
    · by_cases heq : j' = j ∧ c' = c
      · rcases heq with ⟨rfl, rfl⟩
        have hpre : Point.branch j' c' m' ⁻¹' Aᶜ =
            ({⟨RigidSubtree.stemPt (Nat.pair j' m') t ht0.le ht1,
              (RigidSubtree.stemRatio_pos_iff _ _).1
                (by rw [RigidSubtree.stemRatio_stemPt]; exact ht0)⟩}ᶜ :
              Set (BranchPt (Nat.pair j' m'))) := by
          ext x
          simp only [mem_preimage, mem_compl_iff, A, mem_range, mem_singleton_iff, not_exists]
          constructor
          · intro hx heq'; exact hx m' (by simp [pt, heq'])
          · intro hx m hm
            have hmm : m = m' := by injection hm
            subst m
            apply hx
            injection hm with _ _ _ hsub
            exact hsub.symm
        rw [hpre]
        exact isClosed_singleton.isOpen_compl
      · have hpre : Point.branch j' c' m' ⁻¹' Aᶜ = univ := by
          ext x; simp only [mem_preimage, mem_compl_iff, A, mem_range, mem_univ, iff_true,
            not_exists]
          intro m hm; injection hm with hj hc; exact heq ⟨hj.symm, hc.symm⟩
        rw [hpre]; exact isOpen_univ
    · refine ⟨⟨t / 2, half_pos ht0, fun m x hx hA ↦ ?_⟩,
        ⟨0, fun m _ x hx hA ↦ ?_⟩⟩
      · rcases hA with ⟨m', hm'⟩
        injection hm' with hj hc hm hsub
        subst j' c' m'
        cases hsub
        rw [RigidSubtree.stemRatio_stemPt] at hx
        linarith
      · rcases hA with ⟨m', hm'⟩
        injection hm' with hj hc hm hsub
        subst j' m'
        cases hsub
        rw [RigidSubtree.stemRatio_stemPt] at hx
        linarith
    · intro _
      refine ⟨j + 1, fun p hp hA ↦ ?_⟩
      rcases hA with ⟨m, rfl⟩
      exact Set.disjoint_left.1 (hood_disjoint_comp j) hp rfl
  have hAcomp : IsCompact A :=
    hKcomp.of_isClosed_subset hAclosed (range_subset_iff.2 fun m ↦ hUK (hptU m))
  let cov (m : ℕ) : Set Point := Point.branch j c m '' univ
  obtain ⟨s, hs⟩ := hAcomp.elim_finite_subcover cov
    (fun m ↦ isOpen_branch_image j c m isOpen_univ)
    (by rintro _ ⟨m, rfl⟩; exact mem_iUnion.2 ⟨m, _, mem_univ _, rfl⟩)
  let M : ℕ := s.sup id + 1
  obtain ⟨m, hm, ⟨_, _, heq⟩⟩ := mem_iUnion₂.1 (hs ⟨M, rfl⟩)
  have hMm : m = M := by injection heq
  have hle : m ≤ s.sup id := Finset.le_sup (f := id) hm
  omega

private theorem homeomorph_hub (h : Point ≃ₜ Point) (j : ℕ) (c : Fin 3) :
    ∃ j' c', h (.hub j c) = .hub j' c' := by
  cases hval : h (.hub j c) with
  | apex =>
    have : Point.hub j c = .apex := by
      have := congrArg h.symm hval
      rw [h.symm_apply_apply, homeomorph_apex h.symm] at this
      exact this
    cases this
  | hub j' c' => exact ⟨j', c', rfl⟩
  | branch j' c' m' x' =>
    exfalso
    obtain ⟨K, hKnhds, hKcomp⟩ := has_compact_nbhd_branch j' c' m' x'
    apply not_has_compact_nbhd_hub j c
    refine ⟨h.symm '' K, ?_, hKcomp.image h.symm.continuous⟩
    have hpre : h.symm '' K = h ⁻¹' K := by
      ext p; constructor
      · rintro ⟨q, hq, rfl⟩; simpa using hq
      · intro hp; exact ⟨h p, hp, h.symm_apply_apply p⟩
    rw [hpre]
    exact h.continuous.continuousAt.preimage_mem_nhds (hval.symm ▸ hKnhds)

/-! ### Full classification of `Homeo(Point)` -/

private theorem closure_branch_univ (j : ℕ) (c : Fin 3) (m : ℕ) :
    closure (Point.branch j c m '' univ) = incl j c m '' univ := by
  have hdense : Dense ({RigidSubtree.root (Nat.pair j m)}ᶜ :
      Set (RigidSubtree (Nat.pair j m))) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    by_cases hx : x = RigidSubtree.root _
    · subst hx
      obtain ⟨δ, hδ, hδU⟩ := RigidSubtree.exists_stemRatio_lt_subset _ hUo hxU
      let t := min (δ / 2) 1
      have ht0 : 0 < t := lt_min (half_pos hδ) zero_lt_one
      have ht1 : t ≤ 1 := min_le_right _ _
      refine ⟨RigidSubtree.stemPt _ t ht0.le ht1, hδU _ ?_, ?_⟩
      · rw [RigidSubtree.stemRatio_stemPt]
        exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hδ)
      · exact (RigidSubtree.stemRatio_pos_iff _ _).1
          (by rw [RigidSubtree.stemRatio_stemPt]; exact ht0)
    · exact ⟨x, hxU, hx⟩
  have himg : incl j c m '' ({RigidSubtree.root (Nat.pair j m)}ᶜ :
      Set (RigidSubtree (Nat.pair j m))) = Point.branch j c m '' univ := by
    ext p
    simp only [mem_image, mem_compl_iff, mem_singleton_iff, mem_univ, true_and]
    constructor
    · rintro ⟨z, hz, rfl⟩; exact ⟨⟨z, hz⟩, by simp [incl, hz]⟩
    · rintro ⟨⟨z, hz⟩, rfl⟩; exact ⟨z, hz, by simp [incl, hz]⟩
  rw [← himg, (isClosedEmbedding_incl j c m).closure_image_eq, hdense.closure_eq]

private theorem homeomorph_branch_action (h : Point ≃ₜ Point) (j : ℕ) (c : Fin 3) (m : ℕ) :
    ∃ c' : Fin 3, ∀ z : RigidSubtree (Nat.pair j m), h (incl j c m z) = incl j c' m z := by
  let B : Set Point := Point.branch j c m '' univ
  have hBconn : IsPreconnected B := by
    have hpre : B = incl j c m '' ({RigidSubtree.root (Nat.pair j m)}ᶜ :
        Set (RigidSubtree (Nat.pair j m))) := by
      ext p
      simp only [B, mem_image, mem_univ, true_and, mem_compl_iff, mem_singleton_iff]
      exact ⟨fun ⟨⟨z, hz⟩, hp⟩ ↦ ⟨z, hz, by simpa [incl, hz] using hp⟩,
        fun ⟨z, hz, hp⟩ ↦ ⟨⟨z, hz⟩, by simpa [incl, hz] using hp⟩⟩
    rw [hpre]
    exact (RigidSubtree.isPreconnected_compl_root _).image _ (continuous_incl j c m).continuousOn
  let x0 : BranchPt (Nat.pair j m) :=
    ⟨RigidSubtree.stemPt (Nat.pair j m) 1 zero_le_one le_rfl,
      (RigidSubtree.stemRatio_pos_iff _ _).1 (by rw [RigidSubtree.stemRatio_stemPt]; norm_num)⟩
  have hx0_ne_apex : h (Point.branch j c m x0) ≠ .apex := fun heq ↦ by
    have := congrArg h.symm heq; rw [h.symm_apply_apply, homeomorph_apex h.symm] at this; cases this
  have hx0_ne_hub : ∀ j' c', h (Point.branch j c m x0) ≠ .hub j' c' := fun j' c' heq ↦ by
    obtain ⟨j'', c'', h''⟩ := homeomorph_hub h.symm j' c'
    have := congrArg h.symm heq; rw [h.symm_apply_apply, h''] at this; cases this
  rcases hval : h (Point.branch j c m x0) with _ | ⟨j', c'⟩ | ⟨j', c', m', y0⟩
  · exact (hx0_ne_apex hval).elim
  · exact (hx0_ne_hub j' c' hval).elim
  · -- `h '' B` is connected and avoids `apex` and all `hub`s, hence lies in `branch j' c' m'`.
    let W : Set Point := Point.branch j' c' m' '' univ
    let Wc : Set Point := ⋃ (p : ℕ × Fin 3 × ℕ),
      if p = (j', c', m') then ∅ else Point.branch p.1 p.2.1 p.2.2 '' univ
    have hWo : IsOpen W := isOpen_branch_image j' c' m' isOpen_univ
    have hWco : IsOpen Wc := isOpen_iUnion fun p ↦ by
      split_ifs
      · exact isOpen_empty
      · exact isOpen_branch_image p.1 p.2.1 p.2.2 isOpen_univ
    have hdisj : Disjoint W Wc := by
      refine Set.disjoint_left.2 ?_
      rintro _ ⟨_, _, rfl⟩ hWc
      obtain ⟨⟨jj, cc, mm⟩, hp⟩ := mem_iUnion.1 hWc
      by_cases heq : (jj, cc, mm) = (j', c', m')
      · simp [heq] at hp
      · simp only [heq, ↓reduceIte] at hp
        rcases hp with ⟨_, _, hab⟩
        injection hab with hj hc hm
        exact heq (by rw [hj, hc, hm])
    have hsub_u : h '' B ⊆ W ∪ Wc := by
      rintro _ ⟨_, ⟨x, -, rfl⟩, rfl⟩
      rcases hpx : h (Point.branch j c m x) with _ | ⟨jj, cc⟩ | ⟨jj, cc, mm, yy⟩
      · have := congrArg h.symm hpx
        rw [h.symm_apply_apply, homeomorph_apex h.symm] at this; cases this
      · obtain ⟨j'', c'', h''⟩ := homeomorph_hub h.symm jj cc
        have := congrArg h.symm hpx; rw [h.symm_apply_apply, h''] at this; cases this
      · by_cases heq : (jj, cc, mm) = (j', c', m')
        · rcases Prod.mk.inj heq with ⟨rfl, hcm⟩
          rcases Prod.mk.inj hcm with ⟨rfl, rfl⟩
          exact Or.inl ⟨yy, mem_univ _, rfl⟩
        · exact Or.inr (mem_iUnion.2
            ⟨(jj, cc, mm), by simp only [heq, ↓reduceIte]; exact ⟨yy, mem_univ _, rfl⟩⟩)
    have himg_sub : h '' B ⊆ W :=
      (hBconn.image _ h.continuous.continuousOn).subset_left_of_subset_union hWo hWco hdisj hsub_u
        ⟨h (Point.branch j c m x0), ⟨Point.branch j c m x0, ⟨x0, mem_univ _, rfl⟩, rfl⟩,
          by rw [hval]; exact ⟨y0, mem_univ _, rfl⟩⟩
    have himg_cl : h '' (incl j c m '' univ) ⊆ incl j' c' m' '' univ := by
      have h1 := (h.image_closure B).symm
      rw [closure_branch_univ j c m] at h1
      rw [← h1]
      exact (closure_mono himg_sub).trans (by rw [closure_branch_univ j' c' m'])
    -- Symmetrically for `h.symm` on `W`:
    have himg_symm_cl : h.symm '' (incl j' c' m' '' univ) ⊆ incl j c m '' univ := by
      have hWconn : IsPreconnected W := by
        have hpre : W = incl j' c' m' '' ({RigidSubtree.root (Nat.pair j' m')}ᶜ :
            Set (RigidSubtree (Nat.pair j' m'))) := by
          ext p
          simp only [W, mem_image, mem_univ, true_and, mem_compl_iff, mem_singleton_iff]
          exact ⟨fun ⟨⟨z, hz⟩, hp⟩ ↦ ⟨z, hz, by simpa [incl, hz] using hp⟩,
            fun ⟨z, hz, hp⟩ ↦ ⟨⟨z, hz⟩, by simpa [incl, hz] using hp⟩⟩
        rw [hpre]
        exact (RigidSubtree.isPreconnected_compl_root _).image _
          (continuous_incl j' c' m').continuousOn
      let Bc : Set Point := ⋃ (p : ℕ × Fin 3 × ℕ),
        if p = (j, c, m) then ∅ else Point.branch p.1 p.2.1 p.2.2 '' univ
      have hBo : IsOpen B := isOpen_branch_image j c m isOpen_univ
      have hBco : IsOpen Bc := isOpen_iUnion fun p ↦ by
        split_ifs
        · exact isOpen_empty
        · exact isOpen_branch_image p.1 p.2.1 p.2.2 isOpen_univ
      have hdisj' : Disjoint B Bc := by
        refine Set.disjoint_left.2 ?_
        rintro _ ⟨_, _, rfl⟩ hBc
        obtain ⟨⟨jj, cc, mm⟩, hp⟩ := mem_iUnion.1 hBc
        by_cases heq : (jj, cc, mm) = (j, c, m)
        · simp [heq] at hp
        · simp only [heq, ↓reduceIte] at hp
          rcases hp with ⟨_, _, hab⟩
          injection hab with hj hc hm
          exact heq (by rw [hj, hc, hm])
      have hsub_u' : h.symm '' W ⊆ B ∪ Bc := by
        rintro _ ⟨_, ⟨x, -, rfl⟩, rfl⟩
        rcases hpx : h.symm (Point.branch j' c' m' x) with _ | ⟨jj, cc⟩ | ⟨jj, cc, mm, yy⟩
        · have := congrArg h hpx
          rw [h.apply_symm_apply, homeomorph_apex h] at this; cases this
        · obtain ⟨j'', c'', h''⟩ := homeomorph_hub h jj cc
          have := congrArg h hpx; rw [h.apply_symm_apply, h''] at this; cases this
        · by_cases heq : (jj, cc, mm) = (j, c, m)
          · rcases Prod.mk.inj heq with ⟨rfl, hcm⟩
            rcases Prod.mk.inj hcm with ⟨rfl, rfl⟩
            exact Or.inl ⟨yy, mem_univ _, rfl⟩
          · exact Or.inr (mem_iUnion.2
            ⟨(jj, cc, mm), by simp only [heq, ↓reduceIte]; exact ⟨yy, mem_univ _, rfl⟩⟩)
      have hsymm_sub : h.symm '' W ⊆ B :=
        (hWconn.image _ h.symm.continuous.continuousOn).subset_left_of_subset_union hBo hBco
          hdisj' hsub_u'
          ⟨Point.branch j c m x0,
            ⟨Point.branch j' c' m' y0, ⟨y0, mem_univ _, rfl⟩,
              by rw [← hval, h.symm_apply_apply]⟩,
            ⟨x0, mem_univ _, rfl⟩⟩
      have h1 := (h.symm.image_closure W).symm
      rw [closure_branch_univ j' c' m'] at h1
      rw [← h1]
      exact (closure_mono hsymm_sub).trans (by rw [closure_branch_univ j c m])
    -- Build the induced homeomorphism between the two `RigidSubtree`s.
    have hf_ex : ∀ z, ∃ w, h (incl j c m z) = incl j' c' m' w := fun z ↦ by
      obtain ⟨w, -, hw⟩ := himg_cl ⟨incl j c m z, ⟨z, mem_univ _, rfl⟩, rfl⟩
      exact ⟨w, hw.symm⟩
    have hg_ex : ∀ w, ∃ z, h.symm (incl j' c' m' w) = incl j c m z := fun w ↦ by
      obtain ⟨z, -, hz⟩ := himg_symm_cl ⟨incl j' c' m' w, ⟨w, mem_univ _, rfl⟩, rfl⟩
      exact ⟨z, hz.symm⟩
    let f : RigidSubtree (Nat.pair j m) → RigidSubtree (Nat.pair j' m') :=
      fun z ↦ (hf_ex z).choose
    let g : RigidSubtree (Nat.pair j' m') → RigidSubtree (Nat.pair j m) :=
      fun w ↦ (hg_ex w).choose
    have hf : ∀ z, h (incl j c m z) = incl j' c' m' (f z) := fun z ↦ (hf_ex z).choose_spec
    have hg : ∀ w, h.symm (incl j' c' m' w) = incl j c m (g w) := fun w ↦ (hg_ex w).choose_spec
    let e : RigidSubtree (Nat.pair j m) ≃ₜ RigidSubtree (Nat.pair j' m') :=
      { toFun := f
        invFun := g
        left_inv := fun z ↦ incl_injective j c m (by rw [← hg (f z), ← hf z, h.symm_apply_apply])
        right_inv := fun w ↦
          incl_injective j' c' m' (by rw [← hf (g w), ← hg w, h.apply_symm_apply])
        continuous_toFun := (isClosedEmbedding_incl j' c' m').isInducing.continuous_iff.2
          (by simpa [Function.comp_def, hf] using h.continuous.comp (continuous_incl j c m))
        continuous_invFun := (isClosedEmbedding_incl j c m).isInducing.continuous_iff.2
          (by simpa [Function.comp_def, hg] using
            h.symm.continuous.comp (continuous_incl j' c' m')) }
    have hpair : Nat.pair j m = Nat.pair j' m' := RigidSubtree.homeomorph_eq e
    have hjj : j = j' := by
      have := congrArg (fun k ↦ (Nat.unpair k).1) hpair
      simpa using this
    have hmm : m = m' := by
      have := congrArg (fun k ↦ (Nat.unpair k).2) hpair
      simpa using this
    subst hjj hmm
    have hid : e = Homeomorph.refl _ := RigidSubtree.rigidSpace _ |>.out e
    refine ⟨c', fun z ↦ ?_⟩
    have hfz : f z = z := congrArg (fun k : RigidSubtree _ ≃ₜ RigidSubtree _ ↦ k z) hid
    simpa [hfz] using hf z

private theorem homeomorph_classification (h : Point ≃ₜ Point) :
    ∃ (r : ℕ → Fin 3), (∃ N : ℕ, ∀ j ≥ N, r j = 0) ∧
      (∀ j c, h (.hub j c) = .hub j (add3 c (r j))) ∧
      (∀ j c m x, h (.branch j c m x) = .branch j (add3 c (r j)) m x) := by
  have hπ_ex : ∀ j c, ∃ c' : Fin 3,
      h (.hub j c) = .hub j c' ∧ ∀ m x, h (.branch j c m x) = .branch j c' m x := by
    intro j c
    obtain ⟨c0, hc0⟩ := homeomorph_branch_action h j c 0
    have hhub : h (.hub j c) = .hub j c0 := by
      simpa [incl_root] using hc0 (RigidSubtree.root _)
    refine ⟨c0, hhub, fun m x ↦ ?_⟩
    obtain ⟨cm, hcm⟩ := homeomorph_branch_action h j c m
    have hhubm : h (.hub j c) = .hub j cm := by
      simpa [incl_root] using hcm (RigidSubtree.root _)
    have hc_eq : cm = c0 := by
      have := hhubm.symm.trans hhub; injection this
    subst hc_eq
    simpa [incl, x.property] using hcm x.val
  let π (j : ℕ) (c : Fin 3) : Fin 3 := (hπ_ex j c).choose
  have hπ_hub : ∀ j c, h (.hub j c) = .hub j (π j c) := fun j c ↦ (hπ_ex j c).choose_spec.1
  have hπ_br : ∀ j c m x, h (.branch j c m x) = .branch j (π j c) m x :=
    fun j c ↦ (hπ_ex j c).choose_spec.2
  have hπ_next : ∀ j c, π j (next3 c) = next3 (π j c) := fun j c ↦ by
    have : T2Space Point := t2Space
    have h1 : Tendsto (fun m ↦ h (incl j c m
        (RigidSubtree.stemPt (Nat.pair j m) 1 zero_le_one le_rfl)))
        atTop (𝓝 (h (.hub j (next3 c)))) :=
      (h.continuous.tendsto _).comp (tendsto_tip_hub j c)
    have h2 : Tendsto (fun m ↦ incl j (π j c) m
        (RigidSubtree.stemPt (Nat.pair j m) 1 zero_le_one le_rfl))
        atTop (𝓝 (.hub j (next3 (π j c)))) :=
      tendsto_tip_hub j (π j c)
    have hfun : (fun m ↦ h (incl j c m
        (RigidSubtree.stemPt (Nat.pair j m) 1 zero_le_one le_rfl))) =
        (fun m ↦ incl j (π j c) m
          (RigidSubtree.stemPt (Nat.pair j m) 1 zero_le_one le_rfl)) := by
      funext m
      have hne : RigidSubtree.stemPt (Nat.pair j m) 1 zero_le_one le_rfl ≠
          RigidSubtree.root _ :=
        (RigidSubtree.stemRatio_pos_iff _ _).1
          (by rw [RigidSubtree.stemRatio_stemPt]; norm_num)
      simp only [incl, hne, ↓reduceDIte]
      exact hπ_br j c m ⟨_, hne⟩
    rw [hfun, hπ_hub] at h1
    have heq := tendsto_nhds_unique h1 h2
    injection heq
  let r (j : ℕ) : Fin 3 := π j 0
  have hπ_eq : ∀ j c, π j c = add3 c (r j) := fun j c ↦ by
    fin_cases c
    · exact Fin.ext (by simp [r, add3, Nat.mod_eq_of_lt (r j).isLt])
    · have h1 := hπ_next j 0
      change π j 1 = next3 (r j) at h1
      rw [h1]; generalize r j = a; fin_cases a <;> decide
    · have h1 := hπ_next j 0
      have h2 := hπ_next j 1
      change π j 1 = next3 (r j) at h1
      change π j 2 = next3 (π j 1) at h2
      rw [h2, h1]; generalize r j = a; fin_cases a <;> decide
  -- Finite support via continuity of `h` and `h.symm` at `apex`.
  have hhub0_tendsto : Tendsto (fun j ↦ Point.hub j 0) atTop (𝓝 Point.apex) := by
    rw [tendsto_nhds]
    intro U hUo hUa
    obtain ⟨N, hN⟩ := hUo.2.2 hUa
    filter_upwards [eventually_ge_atTop N] with j hj
    exact hN (Or.inr (Or.inl ⟨j, hj, hub_mem_starNbhd j 0⟩))
  have hne2 : ∀ᶠ j in atTop, r j ≠ 2 := by
    have h1 : Tendsto (fun j ↦ h (.hub j 0)) atTop (𝓝 Point.apex) := by
      simpa [Function.comp_def, homeomorph_apex h] using
        (h.continuous.tendsto .apex).comp hhub0_tendsto
    filter_upwards [(tendsto_nhds.1 h1) (hood 0) (isOpen_hood 0) (Or.inl rfl)] with j hj hr2
    change h (.hub j 0) ∈ hood 0 at hj
    rw [hπ_hub j 0] at hj
    change Point.hub j (r j) ∈ hood 0 at hj
    rw [hr2] at hj
    rcases hj with h0 | ⟨j', _, h1'⟩ | ⟨j', _, h1'⟩
    · cases h0
    · exact (by decide : (2 : Fin 3) ≠ 0) h1'.2
    · exact (by decide : (2 : Fin 3) ≠ 1) h1'.2
  have hne1 : ∀ᶠ j in atTop, r j ≠ 1 := by
    have h1 : Tendsto (fun j ↦ h.symm (.hub j 0)) atTop (𝓝 Point.apex) := by
      simpa [Function.comp_def, homeomorph_apex h.symm] using
        (h.symm.continuous.tendsto .apex).comp hhub0_tendsto
    filter_upwards [(tendsto_nhds.1 h1) (hood 0) (isOpen_hood 0) (Or.inl rfl)] with j hj hr1
    change h.symm (.hub j 0) ∈ hood 0 at hj
    have hsymm : h.symm (.hub j 0) = .hub j 2 := by
      apply h.injective
      rw [h.apply_symm_apply, hπ_hub j 2, hπ_eq j 2, hr1]
      rfl
    rw [hsymm] at hj
    rcases hj with h0 | ⟨j', _, h1'⟩ | ⟨j', _, h1'⟩
    · cases h0
    · exact (by decide : (2 : Fin 3) ≠ 0) h1'.2
    · exact (by decide : (2 : Fin 3) ≠ 1) h1'.2
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hne1.and hne2)
  refine ⟨r, ⟨N, fun j hj ↦ ?_⟩, fun j c ↦ by rw [hπ_hub, hπ_eq],
    fun j c m x ↦ by rw [hπ_br, hπ_eq]⟩
  obtain ⟨h1, h2⟩ := hN j hj
  match hval : r j with
  | ⟨0, _⟩ => rfl
  | ⟨1, _⟩ => exact (h1 hval).elim
  | ⟨2, _⟩ => exact (h2 hval).elim

/-- Every homeomorphism of `Point` has order dividing `3`, so the homeomorphism group is torsion. -/
theorem torsionHomeomorphismGroup : TorsionHomeomorphismGroup Point := by
  refine ⟨fun h ↦ ⟨3, by norm_num, ?_⟩⟩
  obtain ⟨r, -, hhub, hbr⟩ := homeomorph_classification h
  funext p
  change h (h (h p)) = p
  cases p with
  | apex => simp [homeomorph_apex h]
  | hub j c => rw [hhub, hhub, hhub, add3_three]
  | branch j c m x => rw [hbr, hbr, hbr, add3_three]

/-- The homeomorphism group of `Point` is abelian. -/
theorem abelianHomeomorphismGroup : AbelianHomeomorphismGroup Point := by
  refine ⟨fun h₁ h₂ ↦ ?_⟩
  obtain ⟨r₁, -, hhub₁, hbr₁⟩ := homeomorph_classification h₁
  obtain ⟨r₂, -, hhub₂, hbr₂⟩ := homeomorph_classification h₂
  apply Homeomorph.ext
  intro p
  cases p with
  | apex => simp [Homeomorph.trans_apply, homeomorph_apex]
  | hub j c =>
    simp only [Homeomorph.trans_apply, hhub₁, hhub₂, add3_assoc]
    rw [add3_comm (r₁ j) (r₂ j)]
  | branch j c m x =>
    simp only [Homeomorph.trans_apply, hbr₁, hbr₂, add3_assoc]
    rw [add3_comm (r₁ j) (r₂ j)]

/-- The homeomorphism group of `Point` is countable (isomorphic to `⨁_ℕ ℤ/3ℤ`). -/
theorem countableHomeomorphismGroup : CountableHomeomorphismGroup Point := by
  refine ⟨?_⟩
  let toFinset (h : Point ≃ₜ Point) : Finset (ℕ × Fin 3) :=
    let r := (homeomorph_classification h).choose
    let N := (homeomorph_classification h).choose_spec.1.choose
    ((Finset.range N).filter (fun j ↦ r j ≠ 0)).image (fun j ↦ (j, r j))
  have hmem : ∀ (h : Point ≃ₜ Point) j v, (j, v) ∈ toFinset h ↔
      (homeomorph_classification h).choose j = v ∧ v ≠ 0 := by
    intro h j v
    simp only [toFinset, Finset.mem_image, Finset.mem_filter, Finset.mem_range, Prod.mk.injEq]
    constructor
    · rintro ⟨j', ⟨_, hne⟩, rfl, rfl⟩
      exact ⟨rfl, hne⟩
    · rintro ⟨hr, hne⟩
      refine ⟨j, ⟨?_, hr.symm ▸ hne⟩, rfl, hr⟩
      by_contra hlt
      exact (hr.symm ▸ hne)
        ((homeomorph_classification h).choose_spec.1.choose_spec j (by omega))
  have hinj : Injective toFinset := by
    intro h₁ h₂ heq
    have hfun : ∀ j, (homeomorph_classification h₁).choose j =
        (homeomorph_classification h₂).choose j := fun j ↦ by
      by_cases h1 : (homeomorph_classification h₁).choose j = 0
      · by_cases h2 : (homeomorph_classification h₂).choose j = 0
        · exact h1.trans h2.symm
        · have hm2 : (j, (homeomorph_classification h₂).choose j) ∈ toFinset h₂ :=
            (hmem h₂ j _).2 ⟨rfl, h2⟩
          rw [← heq] at hm2
          have := (hmem h₁ j _).1 hm2
          exact (this.2 (this.1.symm.trans h1)).elim
      · have hm1 : (j, (homeomorph_classification h₁).choose j) ∈ toFinset h₁ :=
          (hmem h₁ j _).2 ⟨rfl, h1⟩
        rw [heq] at hm1
        exact ((hmem h₂ j _).1 hm1).1.symm
    apply Homeomorph.ext
    intro p
    cases p with
    | apex => rw [homeomorph_apex h₁, homeomorph_apex h₂]
    | hub j c =>
      rw [(homeomorph_classification h₁).choose_spec.2.1,
        (homeomorph_classification h₂).choose_spec.2.1, hfun j]
    | branch j c m x =>
      rw [(homeomorph_classification h₁).choose_spec.2.2,
        (homeomorph_classification h₂).choose_spec.2.2, hfun j]
  exact hinj.countable

/-- `Point` has infinitely many `Homeo(Point)`-orbits (distinct components lie in distinct
orbits). -/
theorem not_finitelyManyOrbitsSpace : ¬FinitelyManyOrbitsSpace Point := by
  intro h
  have : Finite (Quotient (homeoOrbitSetoid Point)) := h.out
  have hinj : Injective (fun j : ℕ ↦ Quotient.mk (homeoOrbitSetoid Point) (Point.hub j 0)) := by
    intro j₁ j₂ heq
    obtain ⟨e, hheq⟩ := Quotient.exact heq
    obtain ⟨r, -, hhub, -⟩ := homeomorph_classification e
    rw [hhub] at hheq
    injection hheq
  have : Finite ℕ := Finite.of_injective _ hinj
  exact _root_.not_finite ℕ

/-! ### Failure of compact-open continuity of composition -/

/-- Cyclic shift `c ↦ next3 c` on component `j`, fixing all other components and `apex`. -/
def rotFun (j : ℕ) : Point → Point
  | .apex => .apex
  | .hub j' c => if j' = j then .hub j' (next3 c) else .hub j' c
  | .branch j' c m x => if j' = j then .branch j' (next3 c) m x else .branch j' c m x

/-- Inverse cyclic shift `c ↦ prev3 c` on component `j`. -/
def rotInvFun (j : ℕ) : Point → Point
  | .apex => .apex
  | .hub j' c => if j' = j then .hub j' (prev3 c) else .hub j' c
  | .branch j' c m x => if j' = j then .branch j' (prev3 c) m x else .branch j' c m x

private theorem rotFun_left_inv (j : ℕ) : LeftInverse (rotInvFun j) (rotFun j) := by
  intro p; cases p with
  | apex => rfl
  | hub j' c => by_cases h : j' = j <;> simp [rotFun, rotInvFun, h, prev3_next3]
  | branch j' c m x => by_cases h : j' = j <;> simp [rotFun, rotInvFun, h, prev3_next3]

private theorem rotFun_right_inv (j : ℕ) : RightInverse (rotInvFun j) (rotFun j) := by
  intro p; cases p with
  | apex => rfl
  | hub j' c => by_cases h : j' = j <;> simp [rotFun, rotInvFun, h, next3_prev3]
  | branch j' c m x => by_cases h : j' = j <;> simp [rotFun, rotInvFun, h, next3_prev3]

private theorem continuous_rotFun (j : ℕ) : Continuous (rotFun j) := by
  rw [continuous_def]
  intro U hUo
  refine ⟨fun j' c' m' ↦ ?_, fun j' c' hU ↦ ?_, fun hUa ↦ ?_⟩
  · by_cases hj : j' = j
    · subst j'
      have hpre : Point.branch j c' m' ⁻¹' (rotFun j ⁻¹' U) =
          Point.branch j (next3 c') m' ⁻¹' U := by
        ext x; simp [rotFun]
      rw [hpre]; exact hUo.1 j (next3 c') m'
    · have hpre : Point.branch j' c' m' ⁻¹' (rotFun j ⁻¹' U) = Point.branch j' c' m' ⁻¹' U := by
        ext x; simp [rotFun, hj]
      rw [hpre]; exact hUo.1 j' c' m'
  · by_cases hj : j' = j
    · subst j'
      have hU' : Point.hub j (next3 c') ∈ U := by simpa [rotFun] using hU
      obtain ⟨⟨δ, hδ, h1⟩, ⟨N, h2⟩⟩ := hUo.2.1 j (next3 c') hU'
      refine ⟨⟨δ, hδ, fun m x hx ↦ ?_⟩, ⟨N, fun m hm x hx ↦ ?_⟩⟩
      · simpa [rotFun] using h1 m x hx
      · have := h2 m hm x hx
        rw [prev3_next3] at this
        simpa [rotFun, next3_prev3] using this
    · have hU' : Point.hub j' c' ∈ U := by simpa [rotFun, hj] using hU
      obtain ⟨⟨δ, hδ, h1⟩, ⟨N, h2⟩⟩ := hUo.2.1 j' c' hU'
      exact ⟨⟨δ, hδ, fun m x hx ↦ by simpa [rotFun, hj] using h1 m x hx⟩,
        ⟨N, fun m hm x hx ↦ by simpa [rotFun, hj] using h2 m hm x hx⟩⟩
  · obtain ⟨N, hN⟩ := hUo.2.2 hUa
    refine ⟨max N (j + 1), fun p hp ↦ ?_⟩
    have hdisj : p ∉ comp j := Set.disjoint_left.1 (hood_disjoint_comp j)
      (hood_anti (le_max_right N (j + 1)) hp)
    have hfix : rotFun j p = p := by
      cases p with
      | apex => rfl
      | hub j' c => simp [rotFun, show j' ≠ j from hdisj]
      | branch j' c m x => simp [rotFun, show j' ≠ j from hdisj]
    exact hN (by rw [hfix]; exact hood_anti (le_max_left N (j + 1)) hp)

private theorem continuous_rotInvFun (j : ℕ) : Continuous (rotInvFun j) := by
  rw [continuous_def]
  intro U hUo
  refine ⟨fun j' c' m' ↦ ?_, fun j' c' hU ↦ ?_, fun hUa ↦ ?_⟩
  · by_cases hj : j' = j
    · subst j'
      have hpre : Point.branch j c' m' ⁻¹' (rotInvFun j ⁻¹' U) =
          Point.branch j (prev3 c') m' ⁻¹' U := by
        ext x; simp [rotInvFun]
      rw [hpre]; exact hUo.1 j (prev3 c') m'
    · have hpre : Point.branch j' c' m' ⁻¹' (rotInvFun j ⁻¹' U) =
          Point.branch j' c' m' ⁻¹' U := by
        ext x; simp [rotInvFun, hj]
      rw [hpre]; exact hUo.1 j' c' m'
  · by_cases hj : j' = j
    · subst j'
      have hU' : Point.hub j (prev3 c') ∈ U := by simpa [rotInvFun] using hU
      obtain ⟨⟨δ, hδ, h1⟩, ⟨N, h2⟩⟩ := hUo.2.1 j (prev3 c') hU'
      refine ⟨⟨δ, hδ, fun m x hx ↦ ?_⟩, ⟨N, fun m hm x hx ↦ ?_⟩⟩
      · simpa [rotInvFun] using h1 m x hx
      · have := h2 m hm x hx
        simpa [rotInvFun] using this
    · have hU' : Point.hub j' c' ∈ U := by simpa [rotInvFun, hj] using hU
      obtain ⟨⟨δ, hδ, h1⟩, ⟨N, h2⟩⟩ := hUo.2.1 j' c' hU'
      exact ⟨⟨δ, hδ, fun m x hx ↦ by simpa [rotInvFun, hj] using h1 m x hx⟩,
        ⟨N, fun m hm x hx ↦ by simpa [rotInvFun, hj] using h2 m hm x hx⟩⟩
  · obtain ⟨N, hN⟩ := hUo.2.2 hUa
    refine ⟨max N (j + 1), fun p hp ↦ ?_⟩
    have hdisj : p ∉ comp j := Set.disjoint_left.1 (hood_disjoint_comp j)
      (hood_anti (le_max_right N (j + 1)) hp)
    have hfix : rotInvFun j p = p := by
      cases p with
      | apex => rfl
      | hub j' c => simp [rotInvFun, show j' ≠ j from hdisj]
      | branch j' c m x => simp [rotInvFun, show j' ≠ j from hdisj]
    exact hN (by rw [hfix]; exact hood_anti (le_max_left N (j + 1)) hp)

private def rot (j : ℕ) : Point ≃ₜ Point where
  toFun := rotFun j
  invFun := rotInvFun j
  left_inv := rotFun_left_inv j
  right_inv := rotFun_right_inv j
  continuous_toFun := continuous_rotFun j
  continuous_invFun := continuous_rotInvFun j

private theorem compact_finite_comps {K : Set Point} (hK : IsCompact K) (ha : Point.apex ∉ K) :
    ∃ N : ℕ, ∀ j ≥ N, Disjoint K (comp j) := by
  have hcov : K ⊆ ⋃ j : ℕ, comp j := by
    intro p hp
    cases p with
    | apex => exact (ha hp).elim
    | hub j _ => exact mem_iUnion.2 ⟨j, rfl⟩
    | branch j _ _ _ => exact mem_iUnion.2 ⟨j, rfl⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover comp isOpen_comp hcov
  refine ⟨t.sup id + 1, fun j hj ↦ Set.disjoint_left.2 fun p hpK hpj ↦ ?_⟩
  obtain ⟨j', hj', hpj'⟩ := mem_iUnion₂.1 (ht hpK)
  have hjj : j' = j := by
    cases p with
    | apex => exact hpj.elim
    | hub k _ => exact hpj'.symm.trans hpj
    | branch k _ _ _ => exact hpj'.symm.trans hpj
  have hle : j' ≤ t.sup id := Finset.le_sup (f := id) hj'
  omega

private theorem rotFun_maps_starNbhd0 (j : ℕ) :
    MapsTo (rotFun j) (starNbhd j 0) (starNbhd j 1) := by
  intro p hp
  cases p with
  | apex => exact hp
  | hub j' c' =>
    rcases hp with ⟨rfl, rfl⟩
    simp only [starNbhd, mem_ofPred_eq, rotFun, ↓reduceIte]
    exact ⟨trivial, by decide⟩
  | branch j' c' m x =>
    rcases hp with ⟨rfl, ⟨rfl, hlt⟩ | ⟨hc, hgt⟩⟩
    · simp only [starNbhd, mem_ofPred_eq, rotFun, ↓reduceIte]
      exact ⟨trivial, Or.inl ⟨by decide, hlt⟩⟩
    · simp only [starNbhd, mem_ofPred_eq, rotFun, ↓reduceIte]
      exact ⟨trivial, Or.inr ⟨by rw [hc]; decide, hgt⟩⟩

private def along : Filter (ℕ × ℕ) := (atTop : Filter ℕ).curry atTop

private def step (v : ℕ × ℕ) : Point ≃ₜ Point := rot (Nat.pair v.1 v.2)

private theorem step_tendsto_refl :
    letI : TopologicalSpace (Point ≃ₜ Point) := compactOpenHomeoTopology Point
    Tendsto step along (𝓝 (Homeomorph.refl Point)) := by
  let : TopologicalSpace (Point ≃ₜ Point) := compactOpenHomeoTopology Point
  have induced : IsInducing (fun f : Point ≃ₜ Point ↦ f.toContinuousMap) := .induced _
  rw [induced.tendsto_nhds_iff, ContinuousMap.tendsto_nhds_compactOpen]
  intro K hK U hU hKU
  apply eventually_curry_iff.mpr
  by_cases ha : Point.apex ∈ K
  · obtain ⟨N, hN⟩ := hU.2.2 (hKU ha)
    filter_upwards [eventually_ge_atTop N] with n hn
    obtain ⟨M, hM⟩ := compact_finite_comps (hK.diff (isOpen_hood (n + 1)))
      (fun h ↦ h.2 (Or.inl rfl))
    filter_upwards [eventually_ge_atTop M] with k hk x hx
    let j := Nat.pair n k
    by_cases hxc : x ∈ comp j
    · have hxhood : x ∈ hood (n + 1) := by
        by_contra hnot
        exact Set.disjoint_left.1 (hM j (hk.trans (Nat.right_le_pair n k))) ⟨hx, hnot⟩ hxc
      have hxstar0 : x ∈ starNbhd j 0 := by
        rcases hxhood with rfl | ⟨j', hj', h1⟩ | ⟨j', hj', h1⟩
        · exact hxc.elim
        · have hjj : j = j' := by
            cases x with
            | apex => exact hxc.elim
            | hub _ _ => exact hxc.symm.trans h1.1
            | branch _ _ _ _ => exact hxc.symm.trans h1.1
          rwa [hjj]
        · have hjj : j = j' := by
            cases x with
            | apex => exact hxc.elim
            | hub _ _ => exact hxc.symm.trans h1.1
            | branch _ _ _ _ => exact hxc.symm.trans h1.1
          subst hjj
          have : (Nat.unpair j).1 = n := by simp [j]
          omega
      exact hN (Or.inr (Or.inr ⟨j, by simpa [j] using hn, rotFun_maps_starNbhd0 j hxstar0⟩))
    · have hfix : rotFun j x = x := by
        cases x with
        | apex => rfl
        | hub j' c => simp [rotFun, show j' ≠ j from hxc]
        | branch j' c m z => simp [rotFun, show j' ≠ j from hxc]
      change rotFun j x ∈ U
      rw [hfix]
      exact hKU hx
  · obtain ⟨N, hN⟩ := compact_finite_comps hK ha
    filter_upwards [eventually_ge_atTop N] with n hn
    apply Eventually.of_forall
    intro k x hx
    let j := Nat.pair n k
    have hxc : x ∉ comp j :=
      fun h ↦ Set.disjoint_left.1 (hN j (hn.trans (Nat.left_le_pair n k))) hx h
    have hfix : rotFun j x = x := by
      cases x with
      | apex => rfl
      | hub j' c => simp [rotFun, show j' ≠ j from hxc]
      | branch j' c m z => simp [rotFun, show j' ≠ j from hxc]
    change rotFun j x ∈ U
    rw [hfix]
    exact hKU hx

/-- Composition fails to be continuous on `Homeo(Point)` in the compact-open topology. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup Point := by
  intro h
  let : TopologicalSpace (Point ≃ₜ Point) := compactOpenHomeoTopology Point
  have induced : IsInducing (fun f : Point ≃ₜ Point ↦ f.toContinuousMap) := .induced _
  have hc := h.continuous_comp.continuousAt.tendsto.comp
    (step_tendsto_refl.prodMk_nhds step_tendsto_refl)
  have hseq_tendsto : Tendsto (fun j ↦ Point.hub j 0) atTop (𝓝 Point.apex) := by
    rw [tendsto_nhds]
    intro U hUo hUa
    obtain ⟨N, hN⟩ := hUo.2.2 hUa
    filter_upwards [eventually_ge_atTop N] with j hj
    exact hN (Or.inr (Or.inl ⟨j, hj, hub_mem_starNbhd j 0⟩))
  let S : Set Point := insert Point.apex (range fun j ↦ Point.hub j 0)
  have hScomp : IsCompact S := hseq_tendsto.isCompact_insert_range
  have hSsub : S ⊆ hood 0 := by
    rintro _ (rfl | ⟨j, rfl⟩)
    · exact Or.inl rfl
    · exact Or.inr (Or.inl ⟨j, Nat.zero_le _, hub_mem_starNbhd j 0⟩)
  have ev := ContinuousMap.tendsto_nhds_compactOpen.mp (induced.tendsto_nhds_iff.mp hc)
    S hScomp (hood 0) (isOpen_hood 0) hSsub
  obtain ⟨n, hn⟩ := (eventually_curry_iff.mp ev).exists
  obtain ⟨k, hk⟩ := hn.exists
  have bad := hk (x := Point.hub (Nat.pair n k) 0) (Or.inr ⟨Nat.pair n k, rfl⟩)
  change rotFun (Nat.pair n k) (rotFun (Nat.pair n k) (Point.hub (Nat.pair n k) 0)) ∈ hood 0 at bad
  simp only [rotFun, ↓reduceIte] at bad
  have h2 : next3 (next3 0) = 2 := by decide
  rw [h2] at bad
  rcases bad with h0 | ⟨j', _, h1⟩ | ⟨j', _, h1⟩
  · cases h0
  · exact (by decide : (2 : Fin 3) ≠ 0) h1.2
  · exact (by decide : (2 : Fin 3) ≠ 1) h1.2

end TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace

end

end _Consolidated_009
