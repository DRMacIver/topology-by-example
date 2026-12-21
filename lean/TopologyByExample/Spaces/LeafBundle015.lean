/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.TinyBundle004
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.RigidRetraction
import all TopologyByExample.Theorems.RigidRetraction
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.LeafBundle015`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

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
          ⋃ U ∈ F, {x : RigidSubtree n | piece n b x ∈ U} := by ext; simp only [mem_sUnion,
              mem_ofPred_eq, mem_iUnion, exists_prop]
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
  · have heq : {x : RigidSubtree n | piece n b x ∈ hood N} = univ := by ext x; simp only [hood,
      mem_ofPred_eq, h, ofPred_true, mem_univ]
    rw [heq]; exact isOpen_univ
  · have heq : {x : RigidSubtree n | piece n b x ∈ hood N} = ∅ := by ext x; simp only [hood,
      mem_ofPred_eq, h, ofPred_false, mem_empty_iff_false]
    rw [heq]; exact isOpen_empty

private theorem isClosed_hood (N : ℕ) : IsClosed (hood N) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun n b ↦ ?_, fun h ↦ (h trivial).elim⟩
  by_cases h : N ≤ n
  · have heq : {x : RigidSubtree n | piece n b x ∈ (hood N)ᶜ} = ∅ := by ext x; simp only [hood,
      mem_compl_iff, mem_ofPred_eq, h, not_true_eq_false, ofPred_false, mem_empty_iff_false]
    rw [heq]; exact isOpen_empty
  · have heq : {x : RigidSubtree n | piece n b x ∈ (hood N)ᶜ} = univ := by ext x; simp only [hood,
      mem_compl_iff, mem_ofPred_eq, h, not_false_eq_true, ofPred_true, mem_univ]
    rw [heq]; exact isOpen_univ

private theorem isOpen_piece_image (n : ℕ) (b : Bool) {V : Set (RigidSubtree n)} (hV : IsOpen V) :
    IsOpen (piece n b '' V) := by
  refine ⟨fun m c ↦ ?_, by rintro ⟨_, _, h⟩; cases h⟩
  by_cases hm : m = n
  · subst hm
    by_cases hc : c = b
    · subst hc
      have heq : {x : RigidSubtree m | piece m c x ∈ piece m c '' V} = V := by
        ext x; simp only [mem_image, piece.injEq, heq_eq_eq, true_and, exists_eq_right,
            ofPred_mem_eq]
      rw [heq]; exact hV
    · have heq : {x : RigidSubtree m | piece m c x ∈ piece m b '' V} = ∅ := by
        ext x; simp only [mem_image, piece.injEq, Ne.symm hc, heq_eq_eq, false_and, and_false,
            exists_const, ofPred_false, mem_empty_iff_false]
      rw [heq]; exact isOpen_empty
  · have heq : {x : RigidSubtree m | piece m c x ∈ piece n b '' V} = ∅ := by
      ext x; simp only [mem_image, piece.injEq, Ne.symm hm, false_and, and_false, exists_const,
          ofPred_false, mem_empty_iff_false]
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
              ext z; simp only [image_univ, mem_compl_iff, mem_range, piece.injEq, heq_eq_eq,
                  true_and, exists_eq, not_true_eq_false, ofPred_false, mem_empty_iff_false]
            rw [heq]; exact isOpen_empty
          · have heq : {z : RigidSubtree m | piece m c z ∈ (piece m b '' univ)ᶜ} = univ := by
              ext z; simp only [image_univ, mem_compl_iff, mem_range, piece.injEq, Ne.symm hc,
                  heq_eq_eq, false_and, and_false, exists_const, not_false_eq_true, ofPred_true,
                  mem_univ]
            rw [heq]; exact isOpen_univ
        · have heq : {z : RigidSubtree m | piece m c z ∈ (piece n b '' univ)ᶜ} = univ := by
            ext z; simp only [image_univ, mem_compl_iff, mem_range, piece.injEq, Ne.symm hm,
                false_and, exists_const, not_false_eq_true, ofPred_true, mem_univ]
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
      exact ⟨x, by simpa only [hp] using h.symm_apply_apply (piece n b x)⟩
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
          (by simpa only [comp_def, hf] using h.continuous.comp (continuous_piece n b))
        continuous_invFun := (isOpenEmbedding_piece n b).isInducing.continuous_iff.2
          (by simpa only [comp_def, hg] using h.symm.continuous.comp (continuous_piece m c)) }
    have hnm : n = m := RigidSubtree.homeomorph_eq e
    subst hnm
    have hid : e = Homeomorph.refl (RigidSubtree n) := (RigidSubtree.rigidSpace n).out e
    refine ⟨c, fun x ↦ ?_⟩
    have hfx : f x = x := congrArg (fun k : RigidSubtree n ≃ₜ RigidSubtree n ↦ k x) hid
    simpa only [hfx] using hf x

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

-- Source: TopologyByExample.Spaces.LambdaHomeoFixed
section _Consolidated_002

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
    simp only [Function.comp_apply, stoneCechExtend_stoneCechUnit, add_sub_cancel_right]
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
    simp only [lambdaNat, he, Nat.cast_add, Nat.cast_one]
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
    simp only [Function.comp_apply, he, stoneCechExtend_stoneCechUnit, add_mul, one_mul,
        Circle.exp_add, Pi.mul_apply, F]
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
end _Consolidated_002

-- Source: TopologyByExample.Spaces.RigidCozero
section _Consolidated_003

/-!
# A rigid space without cozero complements

In the rigid extension each isolated chain top agrees with its attachment
point under continuous real maps. This obstructs cozero complementation
when the attachment point is a non-isolated zero set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace RigidRetraction

open Space

/-- Pull a basis back along the collapse and add the tails of the attached chains. -/
theorem secondCountable {X : Type*} [TopologicalSpace X] [Nonempty X] [SeparableSpace X]
    [SecondCountableTopology X] : SecondCountableTopology (Space X) := by
  let tails : Set (Set (Space X)) :=
    ⋃ n : ℕ, Set.range fun i : Fin (n + 1) ↦ (node n : Fin (n + 1) → Space X) '' Ici i
  let B := (fun U : Set X ↦ (retract (X := X)) ⁻¹' U) '' countableBasis X ∪ tails
  have hc : B.Countable :=
    ((countable_countableBasis X).image _).union (countable_iUnion fun _ ↦ countable_range _)
  refine IsTopologicalBasis.secondCountableTopology ?_ hc
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ (⟨U, hU, rfl⟩ | ht)
    · exact ((isBasis_countableBasis X).isOpen hU).preimage continuous_retract
    · obtain ⟨n, i, rfl⟩ := mem_iUnion.mp ht
      exact open_tail n i
  rintro (x | ⟨n, i⟩) U hx ho
  · obtain ⟨V, hv, hxv, hs⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
      (show x ∈ includeBase ⁻¹' U from hx) ho.1
    refine ⟨_, Or.inl ⟨V, hv, rfl⟩, hxv, ?_⟩
    rintro (y | ⟨m, j⟩) hy
    · exact hs hy
    · exact ho.2.2 m (hs hy) j
  · refine ⟨_, Or.inr (mem_iUnion.mpr ⟨n, i, rfl⟩), ⟨i, Set.self_mem_Ici, rfl⟩, ?_⟩
    rintro _ ⟨j, hj, rfl⟩
    exact ho.2.1 n i j hj hx

/-- Any cozero complement over a single attachment point must contain that point. -/
theorem isolated_of_cozero {X : Type*} [TopologicalSpace X] [Nonempty X] [SeparableSpace X]
    [PerfectlyNormalSpace X] [T1Space X] (h : CozeroComplementedSpace (Space X)) :
    HasIsolatedPoint X := by
  let p := denseSeq X 0
  have hu : IsCozero ({p}ᶜ : Set X) := by
    unfold IsCozero
    rw [compl_compl]
    exact isZeroSet_of_closed_perfectlyNormal isClosed_singleton
  obtain ⟨V, hv, hd, hc⟩ := h.out _ (hu.preimage continuous_retract)
  have ho : IsOpen ({node 0 0} : Set (Space X)) := by
    convert open_tail (X := X) 0 0 using 1
    ext z
    simp only [Fin.eq_zero, Fin.isValue, mem_singleton_iff, Nat.reduceAdd, Ici_zero_eq_univ,
        univ_nonempty, Nonempty.image_const]
  obtain ⟨_, rfl, hmem⟩ := hc.inter_open_nonempty _ ho (singleton_nonempty _)
  have hn : node 0 0 ∈ V := hmem.resolve_left fun hn ↦ hn (show retract (node 0 0) = p from rfl)
  have hp : includeBase p ∈ V := by
    obtain ⟨f, hf, he⟩ := hv
    have eq : f (node 0 0) = f (includeBase p) :=
      ((node_specializes_base _ _).map hf).eq
    by_contra h
    apply (Set.ext_iff.mp he _).mp _ hn
    exact eq.trans ((Set.ext_iff.mp he _).mpr h)
  refine ⟨p, ?_⟩
  have he : includeBase ⁻¹' V = {p} := by
    ext x
    exact ⟨fun hx ↦ Classical.byContradiction fun hn ↦ disjoint_left.mp hd
      (show retract (includeBase x) ∈ ({p}ᶜ : Set X) from hn) hx, fun h ↦
        (show x = p from h).symm ▸ hp⟩
  rw [← he]
  exact hv.isOpen.preimage continuous_includeBase

end RigidRetraction

namespace RigidRationals

/-- The rational line with a finite chain at each term of a dense sequence. -/
abbrev Space := RigidRetraction.Space ℚ

/-- Attaching distinct finite chains forces rigidity. -/
theorem rigid : RigidSpace Space := RigidRetraction.rigid

/-- The attached finite chains preserve second countability. -/
theorem secondCountable : SecondCountableTopology Space :=
  RigidRetraction.secondCountable

/-- No point of the rational line is isolated. -/
theorem not_cozero : ¬ CozeroComplementedSpace Space :=
  fun h ↦ Rationals.not_hasIsolatedPoint (RigidRetraction.isolated_of_cozero h)

end RigidRationals

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.RigidDowker
section _Consolidated_004

/-!
# A rigid Dowker space

Make the points of Balogh's space roots of trees. Use the distinct cardinal
labels of the rigid cardinal tree, requiring only that an open set containing a
node contain all but a small set of its immediate children. This lets a separator
propagate down the tree until meeting one of the prescribed closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RigidDowker

open Cardinal Topology TopologicalSpace Set Spaces.BranchCard

/-- A point of Balogh's space and a finite word in the large alphabet. -/
structure Space where
  /-- The foot of the tree. -/
  foot : Balogh.Space
  /-- The path, starting at the most recent step. -/
  word : List I

/-- The alphabet is large enough to distinguish the roots. -/
theorem size : #Balogh.Space ≤ #I := by
  have h : Function.Injective (fun x : Balogh.Space ↦ (x.index, x.height)) := by
    rintro ⟨a, n⟩ ⟨b, m⟩ he
    simpa only [ne_eq, Balogh.Layers.mk.injEq, Prod.mk.injEq] using he
  refine (mk_le_of_injective h).trans ?_
  rw [mk_prod, lift_id, lift_id, mk_nat, show #Balogh.Index = 𝔠 from mk_set_nat]
  exact (mul_lt_of_lt ((aleph0_le_continuum.trans (cantor _).le).trans huge.le)
    ((cantor _).trans huge) (aleph0_le_continuum.trans_lt ((cantor _).trans huge))).le

/-- An injection of the base into the alphabet. -/
def code : Balogh.Space ↪ I := Classical.choice size

/-- The bound on omissions at a vertex. -/
def label (x : Space) : Cardinal := k (code x.foot :: x.word)

private theorem large' (x : Space) : ℵ₀ < label x := large _

private theorem unique : Function.Injective label := by
  rintro ⟨a, v⟩ ⟨b, w⟩ h
  simpa only [Space.mk.injEq, List.cons.injEq, EmbeddingLike.apply_eq_iff_eq] using inj h

/-- Include a point as a root. -/
def root (d : Balogh.Space) : Space := ⟨d, []⟩

/-- Prepend one letter to the path. -/
def child (x : Space) (i : I) : Space := ⟨x.foot, i :: x.word⟩

/-- The letters of the missing children. -/
def omitted (x : Space) (U : Set Space) := {i | child x i ∉ U}

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (root ⁻¹' U) ∧ ∀ x ∈ U, #(omitted x U) < label x
  isOpen_univ := by
    refine ⟨by simp only [preimage_univ, isOpen_univ], fun x _ ↦ ?_⟩
    simpa only [omitted, mem_univ, not_true_eq_false, ofPred_false,
        mk_eq_zero] using (aleph0_pos.trans (large' x))
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun x hx ↦ ?_⟩
    have he : omitted x (U ∩ V) ⊆ omitted x U ∪ omitted x V := by
      intro i hi
      exact or_iff_not_imp_left.mpr fun h hv ↦ hi ⟨not_not.mp h, hv⟩
    exact (mk_le_mk_of_subset he).trans_lt ((mk_union_le _ _).trans_lt
      (add_lt_of_lt (large' x).le (hu.2 x hx.1) (hv.2 x hx.2)))
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro x ⟨U, hu, hx⟩
      exact (mk_le_mk_of_subset (show omitted x (⋃₀ S) ⊆ omitted x U from
        fun _ hi hm ↦ hi (subset_sUnion_of_mem hu hm))).trans_lt ((hs U hu).2 x hx)

private theorem no_omissions (x : Space) {U : Set Space} (h : ∀ i, child x i ∈ U) :
    #(omitted x U) < label x := by
  have he : omitted x U = ∅ := eq_empty_of_forall_notMem fun i hi ↦ hi (h i)
  simpa only [he, mk_eq_zero, gt_iff_lt] using (aleph0_pos.trans (large' x))

private theorem closed_root : IsClosedEmbedding root := by
  have hr : Continuous root := continuous_def.mpr fun _ h ↦ h.1
  have hf : Continuous Space.foot := by
    apply continuous_def.mpr
    intro U hu
    exact ⟨hu, fun x hx ↦ no_omissions x fun _ ↦ hx⟩
  refine ⟨IsEmbedding.of_leftInverse (f := Space.foot) (fun _ ↦ rfl) hf hr, ?_⟩
  apply isOpen_compl_iff.mp
  exact ⟨by simp, fun x _ ↦ no_omissions x fun _ ↦ by simp [child, root]⟩

/-- The closed copy of Balogh's space obstructs countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Space :=
  fun _ ↦ Balogh.not_countablyMetacompactSpace closed_root.countablyMetacompactSpace

instance : T1Space Space where
  t1 y := by
    apply isOpen_compl_iff.mp
    constructor
    · rw [preimage_compl]
      have hs : (root ⁻¹' {y}).Subsingleton :=
        subsingleton_singleton.preimage closed_root.injective
      exact hs.isClosed.isOpen_compl
    · intro x _
      refine (mk_le_one_iff_set_subsingleton.mpr ?_).trans_lt
        (one_lt_aleph0.trans (large' x))
      intro i hi j hj
      have hei : child x i = y := not_not.mp hi
      have hej : child x j = y := not_not.mp hj
      simpa only [child, Space.mk.injEq, List.cons.injEq, and_true,
          true_and] using hei.trans hej.symm

private def extend (A B : Set Space) (U : Set Balogh.Space) (d : Balogh.Space) : List I → Prop
  | [] => d ∈ U
  | i :: l => (⟨d, i :: l⟩ ∈ A ∨ extend A B U d l) ∧ ⟨d, i :: l⟩ ∉ B

private def side (A B : Set Space) (U : Set Balogh.Space) : Set Space :=
  {x | extend A B U x.foot x.word}

private theorem contains {A B : Set Space} {U : Set Balogh.Space} (hd : Disjoint A B)
    (ha : root ⁻¹' A ⊆ U) : A ⊆ side A B U := by
  rintro ⟨d, _ | ⟨i, l⟩⟩ h
  · exact ha (a := d) h
  · exact ⟨Or.inl h, disjoint_left.mp hd h⟩

private theorem open_side {A B : Set Space} {U : Set Balogh.Space}
    (hb : IsClosed B) (hu : IsOpen U) (hd : Disjoint U (root ⁻¹' B)) :
    IsOpen (side A B U) := by
  refine ⟨hu, fun x hx ↦ ?_⟩
  have hxb : x ∈ Bᶜ := by
    rcases x with ⟨d, _ | ⟨i, l⟩⟩
    · exact disjoint_left.mp hd (show d ∈ U from hx)
    · exact (show (_ ∨ _) ∧ _ from hx).2
  refine (mk_le_mk_of_subset ?_).trans_lt (hb.isOpen_compl.2 x hxb)
  exact fun i hi h ↦ hi ⟨Or.inr hx, h⟩

instance : NormalSpace Space where
  normal A B ha hb hd := by
    obtain ⟨U, V, hu, hv, hU, hV, h⟩ := normal_separation
      (ha.preimage closed_root.continuous) (hb.preimage closed_root.continuous) (hd.preimage root)
    refine ⟨side A B U, side B A V, open_side hb hu (h.mono_right hV),
      open_side ha hv (h.symm.mono_right hU), contains hd hU, contains hd.symm hV, ?_⟩
    apply disjoint_left.mpr
    rintro ⟨d, l⟩
    change extend A B U d l → extend B A V d l → False
    induction l with
    | nil => exact fun hx hy ↦ disjoint_left.mp h (show d ∈ U from hx) hy
    | cons i l ih =>
      rw [extend, extend]
      exact fun hx hy ↦ ih (hx.1.resolve_left hy.2) (hy.1.resolve_left hx.2)

private theorem accumulate (x : Space) :
    ∃ S : Set Space, #S ≤ label x ∧ x ∉ S ∧ x ∈ closure S := by
  obtain ⟨T, ht⟩ := le_mk_iff_exists_set.mp (show label x ≤ #I from bound _)
  refine ⟨child x '' T, mk_image_le.trans ht.le, ?_, ?_⟩
  · rintro ⟨i, _, he⟩
    have h := congrArg (fun z ↦ z.word.length) he
    simp only [child, List.length_cons, Nat.add_eq_left, one_ne_zero] at h
  · rw [mem_closure_iff]
    intro U hu hx
    by_contra h
    have hs : T ⊆ omitted x U := fun i hi hc ↦ h ⟨_, hc, mem_image_of_mem _ hi⟩
    exact (hu.2 x hx).not_ge (ht.symm.le.trans (mk_le_mk_of_subset hs))

private def crown := (range root)ᶜ

private theorem lower {x : Space} (hx : x ∈ crown) {S : Set Space}
    (hs : x ∉ S) (hc : x ∈ closure S) : label x ≤ #S := by
  classical
  by_contra! h
  let f : S × ℕ → I := fun p ↦ p.1.val.word[p.2]?.getD (Classical.arbitrary I)
  let B := range f
  have hb : #B < label x := by
    apply mk_range_le.trans_lt
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_lt_of_lt (large' x).le h (large' x)
  let U := {z : Space | z = x ∨ ∃ i ∈ z.word, i ∉ B}
  have hu : IsOpen U := by
    constructor
    · have he : root ⁻¹' U = ∅ := by
        apply eq_empty_of_forall_notMem
        rintro d (he | ⟨i, hi, _⟩)
        · exact hx ⟨d, he⟩
        · exact List.not_mem_nil hi
      rw [he]
      exact isOpen_empty
    · rintro y (rfl | ⟨i, hi, hn⟩)
      · refine (mk_le_mk_of_subset ?_).trans_lt hb
        exact fun i he ↦ Classical.byContradiction fun hn ↦ he (Or.inr ⟨i, List.mem_cons_self, hn⟩)
      · exact no_omissions y fun j ↦ Or.inr ⟨i, List.mem_cons_of_mem j hi, hn⟩
  obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp hc U hu (Or.inl rfl)
  obtain rfl | ⟨i, hi, hn⟩ := hy
  · exact hs hys
  obtain ⟨n, he⟩ := List.mem_iff_getElem?.mp hi
  exact hn ⟨(⟨y, hys⟩, n), by simp only [he, Option.getD_some, f]⟩

private theorem label_le (e : Space ≃ₜ Space) (x : Space) (h : e x ∈ crown) :
    label (e x) ≤ label x := by
  obtain ⟨S, hs, hn, hc⟩ := accumulate x
  refine (lower (S := e '' S) h ?_ ?_).trans (mk_image_le.trans hs)
  · simpa only [mem_image, EmbeddingLike.apply_eq_iff_eq, exists_eq_right] using hn
  · rw [← e.image_closure]
    exact mem_image_of_mem e hc

private theorem dense_crown : Dense crown := by
  intro x
  rw [mem_closure_iff]
  intro U hu hx
  by_contra h
  have he : omitted x U = Set.univ := eq_univ_of_forall fun i hi ↦
    h ⟨child x i, hi, by simp [crown, child, root]⟩
  have ha := hu.2 x hx
  rw [he, mk_univ] at ha
  exact ha.not_ge (bound _)

instance : RigidSpace Space where
  out e := by
    have ho : IsOpen crown := closed_root.isClosed_range.isOpen_compl
    suffices he : (e : Space → Space) = id from Homeomorph.ext fun x ↦ congrFun he x
    apply Continuous.ext_on
      (dense_crown.inter_of_isOpen_left (dense_crown.preimage e.isOpenMap) ho)
      e.continuous continuous_id
    intro x hx
    apply unique
    exact le_antisymm (label_le e x hx.2) (by
      simpa using label_le e.symm (e x) (by simpa using hx.1))

end RigidDowker
end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace
section _Consolidated_005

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
        ext x; simp only [starNbhd, ne_eq, one_div, preimage_ofPred_eq, hj, false_and,
            ofPred_false, mem_empty_iff_false]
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
          subst hjj; left; simp only [hj', ↓reduceIte, Fin.isValue, mem_preimage, hx]
        · have hjj : j = j' := hx.1
          subst hjj; right; simp only [hj', ↓reduceIte, Fin.isValue, mem_preimage, hx]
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
      have hpre : Point.branch j c' m' ⁻¹' comp j = univ := by ext x; simp only [comp,
          preimage_ofPred_eq, ofPred_true, mem_univ]
      rw [hpre]; exact isOpen_univ
    · have hpre : Point.branch j' c' m' ⁻¹' comp j = ∅ := by ext x; simp only [comp,
        preimage_ofPred_eq, hj, ofPred_false, mem_empty_iff_false]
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
      have hpre : Point.branch j c' m' ⁻¹' (comp j)ᶜ = ∅ := by ext x; simp only [comp,
          preimage_compl, preimage_ofPred_eq, ofPred_true, compl_univ, mem_empty_iff_false]
      rw [hpre]; exact isOpen_empty
    · have hpre : Point.branch j' c' m' ⁻¹' (comp j)ᶜ = univ := by ext x; simp only [comp,
        preimage_compl, preimage_ofPred_eq, hj, ofPred_false, compl_empty, mem_univ]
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
          · have hpre : Point.branch j' c' m' ⁻¹' U = ∅ := by ext x; simp only [ne_eq, ge_iff_le,
              Order.add_one_le_iff, preimage_ofPred_eq, hj, false_and, ofPred_false,
              mem_empty_iff_false, U]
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
          · have hpre : Point.branch j' c' m' ⁻¹' U = ∅ := by ext x; simp only [ne_eq, ge_iff_le,
              Order.add_one_le_iff, preimage_ofPred_eq, hj, false_and, ofPred_false,
              mem_empty_iff_false, U]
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
  simp only [incl, ↓reduceDIte]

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
      by simp only [mem_ofPred_eq, RigidSubtree.stemRatio_root, hδ]⟩
    intro x hx
    apply hWU
    by_cases hx0 : x = RigidSubtree.root _
    · subst hx0; rwa [incl_root]
    · simp only [incl, hx0, ↓reduceDIte]
      exact h1 m ⟨x, hx0⟩ hx
  · have hzW' : Point.branch j c m ⟨z, hz⟩ ∈ W := by simpa only [ne_eq, incl, hz,
      ↓reduceDIte] using hzW
    have hpre_open : IsOpen (Point.branch j c m ⁻¹' W) := hWo.1 j c m
    have hsub_open : IsOpen
        ((Subtype.val : BranchPt (Nat.pair j m) → RigidSubtree (Nat.pair j m)) ''
          (Point.branch j c m ⁻¹' W)) :=
      (isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal) _ hpre_open
    refine mem_nhds_iff.2 ⟨_, ?_, hsub_open, ⟨⟨z, hz⟩, hzW', rfl⟩⟩
    rintro _ ⟨⟨x, hx0⟩, hxW, rfl⟩
    exact hWU (by simpa only [incl, hx0, ↓reduceDIte, ne_eq, mem_preimage] using hxW)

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
  simpa only [incl, ne_eq, mem_preimage, hne, ↓reduceDIte] using h1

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
  exact ⟨z.val, le_of_lt hz', by simp only [incl, ne_eq, z.property, ↓reduceDIte, Subtype.coe_eta]⟩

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
          · intro hx heq'; exact hx m' (by simp only [ne_eq, heq', pt])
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
      · rintro ⟨q, hq, rfl⟩; simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hq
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
    · rintro ⟨z, hz, rfl⟩; exact ⟨⟨z, hz⟩, by simp only [ne_eq, incl, hz, ↓reduceDIte]⟩
    · rintro ⟨⟨z, hz⟩, rfl⟩; exact ⟨z, hz, by simp only [incl, hz, ↓reduceDIte, ne_eq]⟩
  rw [← himg, (isClosedEmbedding_incl j c m).closure_image_eq, hdense.closure_eq]

private theorem homeomorph_branch_action (h : Point ≃ₜ Point) (j : ℕ) (c : Fin 3) (m : ℕ) :
    ∃ c' : Fin 3, ∀ z : RigidSubtree (Nat.pair j m), h (incl j c m z) = incl j c' m z := by
  let B : Set Point := Point.branch j c m '' univ
  have hBconn : IsPreconnected B := by
    have hpre : B = incl j c m '' ({RigidSubtree.root (Nat.pair j m)}ᶜ :
        Set (RigidSubtree (Nat.pair j m))) := by
      ext p
      simp only [B, mem_image, mem_univ, true_and, mem_compl_iff, mem_singleton_iff]
      exact ⟨fun ⟨⟨z, hz⟩, hp⟩ ↦ ⟨z, hz, by simpa only [incl, hz, ↓reduceDIte, ne_eq] using hp⟩,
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
      · simp only [heq, ↓reduceIte, mem_empty_iff_false] at hp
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
          exact ⟨fun ⟨⟨z, hz⟩, hp⟩ ↦ ⟨z, hz, by simpa only [incl, hz, ↓reduceDIte, ne_eq] using hp⟩,
            fun ⟨z, hz, hp⟩ ↦ ⟨⟨z, hz⟩, by simpa only [ne_eq, incl, hz, ↓reduceDIte] using hp⟩⟩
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
        · simp only [heq, ↓reduceIte, mem_empty_iff_false] at hp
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
      simpa only [Nat.unpair_pair] using this
    have hmm : m = m' := by
      have := congrArg (fun k ↦ (Nat.unpair k).2) hpair
      simpa only [Nat.unpair_pair] using this
    subst hjj hmm
    have hid : e = Homeomorph.refl _ := RigidSubtree.rigidSpace _ |>.out e
    refine ⟨c', fun z ↦ ?_⟩
    have hfz : f z = z := congrArg (fun k : RigidSubtree _ ≃ₜ RigidSubtree _ ↦ k z) hid
    simpa only [hfz] using hf z

private theorem homeomorph_classification (h : Point ≃ₜ Point) :
    ∃ (r : ℕ → Fin 3), (∃ N : ℕ, ∀ j ≥ N, r j = 0) ∧
      (∀ j c, h (.hub j c) = .hub j (add3 c (r j))) ∧
      (∀ j c m x, h (.branch j c m x) = .branch j (add3 c (r j)) m x) := by
  have hπ_ex : ∀ j c, ∃ c' : Fin 3,
      h (.hub j c) = .hub j c' ∧ ∀ m x, h (.branch j c m x) = .branch j c' m x := by
    intro j c
    obtain ⟨c0, hc0⟩ := homeomorph_branch_action h j c 0
    have hhub : h (.hub j c) = .hub j c0 := by
      simpa only [incl_root] using hc0 (RigidSubtree.root _)
    refine ⟨c0, hhub, fun m x ↦ ?_⟩
    obtain ⟨cm, hcm⟩ := homeomorph_branch_action h j c m
    have hhubm : h (.hub j c) = .hub j cm := by
      simpa only [incl_root] using hcm (RigidSubtree.root _)
    have hc_eq : cm = c0 := by
      have := hhubm.symm.trans hhub; injection this
    subst hc_eq
    simpa only [incl, ne_eq, x.property, ↓reduceDIte, Subtype.coe_eta] using hcm x.val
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
  | apex => simp only [homeomorph_apex h]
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
  | apex => simp only [Homeomorph.trans_apply, homeomorph_apex]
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
        ext x; simp only [mem_preimage, rotFun, ↓reduceIte]
      rw [hpre]; exact hUo.1 j (next3 c') m'
    · have hpre : Point.branch j' c' m' ⁻¹' (rotFun j ⁻¹' U) = Point.branch j' c' m' ⁻¹' U := by
        ext x; simp only [mem_preimage, rotFun, hj, ↓reduceIte]
      rw [hpre]; exact hUo.1 j' c' m'
  · by_cases hj : j' = j
    · subst j'
      have hU' : Point.hub j (next3 c') ∈ U := by simpa only [mem_preimage, rotFun,
          ↓reduceIte] using hU
      obtain ⟨⟨δ, hδ, h1⟩, ⟨N, h2⟩⟩ := hUo.2.1 j (next3 c') hU'
      refine ⟨⟨δ, hδ, fun m x hx ↦ ?_⟩, ⟨N, fun m hm x hx ↦ ?_⟩⟩
      · simpa only [mem_preimage, rotFun, ↓reduceIte] using h1 m x hx
      · have := h2 m hm x hx
        rw [prev3_next3] at this
        simpa only [mem_preimage, rotFun, ↓reduceIte, next3_prev3] using this
    · have hU' : Point.hub j' c' ∈ U := by simpa only [mem_preimage, rotFun, hj,
        ↓reduceIte] using hU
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
      | hub j' c => simp only [rotFun, show j' ≠ j from hdisj, ↓reduceIte]
      | branch j' c m x => simp only [rotFun, show j' ≠ j from hdisj, ↓reduceIte]
    exact hN (by rw [hfix]; exact hood_anti (le_max_left N (j + 1)) hp)

private theorem continuous_rotInvFun (j : ℕ) : Continuous (rotInvFun j) := by
  rw [continuous_def]
  intro U hUo
  refine ⟨fun j' c' m' ↦ ?_, fun j' c' hU ↦ ?_, fun hUa ↦ ?_⟩
  · by_cases hj : j' = j
    · subst j'
      have hpre : Point.branch j c' m' ⁻¹' (rotInvFun j ⁻¹' U) =
          Point.branch j (prev3 c') m' ⁻¹' U := by
        ext x; simp only [mem_preimage, rotInvFun, ↓reduceIte]
      rw [hpre]; exact hUo.1 j (prev3 c') m'
    · have hpre : Point.branch j' c' m' ⁻¹' (rotInvFun j ⁻¹' U) =
          Point.branch j' c' m' ⁻¹' U := by
        ext x; simp only [mem_preimage, rotInvFun, hj, ↓reduceIte]
      rw [hpre]; exact hUo.1 j' c' m'
  · by_cases hj : j' = j
    · subst j'
      have hU' : Point.hub j (prev3 c') ∈ U := by simpa only [mem_preimage, rotInvFun,
          ↓reduceIte] using hU
      obtain ⟨⟨δ, hδ, h1⟩, ⟨N, h2⟩⟩ := hUo.2.1 j (prev3 c') hU'
      refine ⟨⟨δ, hδ, fun m x hx ↦ ?_⟩, ⟨N, fun m hm x hx ↦ ?_⟩⟩
      · simpa only [mem_preimage, rotInvFun, ↓reduceIte] using h1 m x hx
      · have := h2 m hm x hx
        simpa only [mem_preimage, rotInvFun, ↓reduceIte] using this
    · have hU' : Point.hub j' c' ∈ U := by simpa only [mem_preimage, rotInvFun, hj,
        ↓reduceIte] using hU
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
      | hub j' c => simp only [rotInvFun, show j' ≠ j from hdisj, ↓reduceIte]
      | branch j' c m x => simp only [rotInvFun, show j' ≠ j from hdisj, ↓reduceIte]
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
          have : (Nat.unpair j).1 = n := by simp only [Nat.unpair_pair, j]
          omega
      exact hN (Or.inr (Or.inr ⟨j, by simpa [j] using hn, rotFun_maps_starNbhd0 j hxstar0⟩))
    · have hfix : rotFun j x = x := by
        cases x with
        | apex => rfl
        | hub j' c => simp only [rotFun, show j' ≠ j from hxc, ↓reduceIte]
        | branch j' c m z => simp only [rotFun, show j' ≠ j from hxc, ↓reduceIte]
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
      | hub j' c => simp only [rotFun, show j' ≠ j from hxc, ↓reduceIte]
      | branch j' c m z => simp only [rotFun, show j' ≠ j from hxc, ↓reduceIte]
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
end _Consolidated_005
