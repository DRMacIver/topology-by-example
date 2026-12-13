/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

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
