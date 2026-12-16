/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.UpperNatRigidSum`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CuratedPruningPass3Spaces
section _Consolidated_001

/-!
# Curated-100 pruning pass 3 spaces

1. `TopologyByExample.RigidBetaNat`: a rigid space containing a topological copy of
   $\beta\mathbb{N}$, obtained by attaching a finite upper-set chain of length $n + 1$ at each
   principal ultrafilter $n \in \mathbb{N} \subset \beta\mathbb{N}$. Witnesses
   `contains-beta-nat, rigid`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Set Topology

namespace TopologyByExample

/-! ### Rigid space containing $\beta\mathbb{N}$ (`contains-beta-nat, rigid`) -/

/-- A rigid space containing an embedded copy of `βℕ`: free ultrafilters `free u` together with
`UpperSetSigma ℕ`, where `fib ⟨n, ⟨0, _⟩⟩` represents the principal ultrafilter `pure n`. -/
inductive RigidBetaNat : Type
  | free (u : {u : Ultrafilter ℕ // ∀ n : ℕ, u ≠ pure n})
  | fib (p : UpperSetSigma ℕ)

namespace RigidBetaNat

/-- Canonical embedding of `Ultrafilter ℕ` into `RigidBetaNat`. -/
noncomputable def emb (u : Ultrafilter ℕ) : RigidBetaNat :=
  letI := Classical.propDecidable
  if h : ∃ n : ℕ, u = pure n then
    let n := Classical.choose h
    fib ⟨n, ⟨0, mem_Iic.mpr (Nat.zero_le n)⟩⟩
  else
    free ⟨u, fun n hn ↦ h ⟨n, hn⟩⟩

theorem emb_pure (n : ℕ) : emb (pure n) = fib ⟨n, ⟨0, mem_Iic.mpr (Nat.zero_le n)⟩⟩ := by
  unfold emb
  have hex : ∃ m : ℕ, (pure n : Ultrafilter ℕ) = pure m := ⟨n, rfl⟩
  simp only [hex, ↓reduceDIte]
  have hEq : Classical.choose hex = n := Ultrafilter.pure_injective (Classical.choose_spec hex).symm
  congr 1
  exact UpperSetSigma.ext hEq rfl

theorem emb_free (u : {u : Ultrafilter ℕ // ∀ n : ℕ, u ≠ pure n}) : emb u.val = free u := by
  unfold emb
  have hne : ¬ ∃ n : ℕ, u.val = pure n := by
    rintro ⟨n, hn⟩
    exact u.property n hn
  simp only [hne, ↓reduceDIte]

theorem emb_injective : Function.Injective emb := by
  intro u v huv
  by_cases hu : ∃ n : ℕ, u = pure n
  · obtain ⟨n, rfl⟩ := hu
    rw [emb_pure] at huv
    by_cases hv : ∃ m : ℕ, v = pure m
    · obtain ⟨m, rfl⟩ := hv
      rw [emb_pure] at huv
      cases huv
      rfl
    · have hv' : ∀ m : ℕ, v ≠ pure m := fun m hm ↦ hv ⟨m, hm⟩
      rw [emb_free ⟨v, hv'⟩] at huv
      cases huv
  · have hu' : ∀ n : ℕ, u ≠ pure n := fun n hn ↦ hu ⟨n, hn⟩
    rw [emb_free ⟨u, hu'⟩] at huv
    by_cases hv : ∃ m : ℕ, v = pure m
    · obtain ⟨m, rfl⟩ := hv
      rw [emb_pure] at huv
      cases huv
    · have hv' : ∀ m : ℕ, v ≠ pure m := fun m hm ↦ hv ⟨m, hm⟩
      rw [emb_free ⟨v, hv'⟩] at huv
      cases huv
      rfl

theorem fib_injective : Function.Injective fib := fun _ _ h ↦ by cases h; rfl

/-- Open sets are those whose preimage in `UpperSetSigma ℕ` is open and whose preimage in
`Ultrafilter ℕ` under `emb` is open. -/
instance instTopologicalSpace : TopologicalSpace RigidBetaNat where
  IsOpen U :=
    @IsOpen (UpperSetSigma ℕ) _ (fib ⁻¹' U) ∧ IsOpen (emb ⁻¹' U)
  isOpen_univ := ⟨@isOpen_univ (UpperSetSigma ℕ) _, isOpen_univ⟩
  isOpen_inter _ _ hs ht :=
    ⟨@IsOpen.inter (UpperSetSigma ℕ) _ _ _ hs.1 ht.1, hs.2.inter ht.2⟩
  isOpen_sUnion _ hS :=
    ⟨by
      rw [preimage_sUnion]
      exact @isOpen_biUnion (UpperSetSigma ℕ) _ _ _ _ fun U hUS ↦ (hS U hUS).1,
     by
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).2⟩

instance instNonempty : Nonempty RigidBetaNat :=
  ⟨fib ⟨0, ⟨0, mem_Iic.mpr le_rfl⟩⟩⟩

instance instNontrivial : Nontrivial RigidBetaNat :=
  ⟨⟨fib ⟨0, ⟨0, mem_Iic.mpr le_rfl⟩⟩, fib ⟨1, ⟨0, mem_Iic.mpr (Nat.zero_le 1)⟩⟩,
    fun h ↦ by cases h⟩⟩

/-- Lift an open set `W ⊆ Ultrafilter ℕ` to an open set of `RigidBetaNat` whose `emb`-preimage
is `W`. -/
def liftOpen (W : Set (Ultrafilter ℕ)) : Set RigidBetaNat :=
  {x | match x with
    | free u => u.val ∈ W
    | fib p => (pure p.idx : Ultrafilter ℕ) ∈ W}

theorem emb_preimage_liftOpen (W : Set (Ultrafilter ℕ)) : emb ⁻¹' liftOpen W = W := by
  ext u
  by_cases hu : ∃ n : ℕ, u = pure n
  · obtain ⟨n, rfl⟩ := hu
    simp [liftOpen, emb_pure]
  · have hu' : ∀ n : ℕ, u ≠ pure n := fun n hn ↦ hu ⟨n, hn⟩
    change emb u ∈ liftOpen W ↔ u ∈ W
    rw [emb_free ⟨u, hu'⟩]
    rfl

theorem isOpen_liftOpen {W : Set (Ultrafilter ℕ)} (hW : IsOpen W) : IsOpen (liftOpen W) := by
  refine ⟨?_, by rw [emb_preimage_liftOpen]; exact hW⟩
  rintro α β γ h _
  exact h

theorem isEmbedding_emb : IsEmbedding emb := by
  refine ⟨{ eq_induced := ?_ }, emb_injective⟩
  ext W
  constructor
  · intro hW
    exact ⟨liftOpen W, isOpen_liftOpen hW, emb_preimage_liftOpen W⟩
  · rintro ⟨U, hU, rfl⟩
    exact hU.2

instance instContainsBetaNat : ContainsBetaNat RigidBetaNat :=
  ⟨⟨emb, isEmbedding_emb⟩⟩

theorem isOpenEmbedding_fib : IsOpenEmbedding fib := by
  refine ⟨⟨{ eq_induced := ?_ }, fib_injective⟩, ?_⟩
  · ext U
    constructor
    · intro hUo
      refine ⟨fib '' U, ⟨?_, ?_⟩, preimage_image_eq U fib_injective⟩
      · rwa [preimage_image_eq U fib_injective]
      · have hsub : emb ⁻¹' (fib '' U) ⊆ range (pure : ℕ → Ultrafilter ℕ) := by
          intro u hu
          by_cases h : ∃ n : ℕ, u = pure n
          · obtain ⟨n, rfl⟩ := h; exact ⟨n, rfl⟩
          · exfalso
            have h' : ∀ n : ℕ, u ≠ pure n := fun n hn ↦ h ⟨n, hn⟩
            rw [mem_preimage, emb_free ⟨u, h'⟩] at hu
            obtain ⟨_, _, hc⟩ := hu; cases hc
        have hopen_sing : ∀ u ∈ emb ⁻¹' (fib '' U), IsOpen ({u} : Set (Ultrafilter ℕ)) := by
          intro u hu
          obtain ⟨n, rfl⟩ := hsub hu
          have h1 : ({pure n} : Set (Ultrafilter ℕ)) = {v : Ultrafilter ℕ | ({n} : Set ℕ) ∈ v} := by
            ext v
            simp only [mem_singleton_iff, mem_ofPred_eq]
            constructor
            · rintro rfl; exact rfl
            · intro hmem
              exact Ultrafilter.eq_of_le (le_pure_iff.mpr hmem)
          rw [h1]
          exact ultrafilter_isOpen_basic {n}
        rw [isOpen_iff_forall_mem_open]
        intro u hu
        exact ⟨{u}, singleton_subset_iff.mpr hu, hopen_sing u hu, rfl⟩
    · rintro ⟨V, hVo, rfl⟩
      exact hVo.1
  · refine ⟨fun {_ _ _} _ _ ↦ ⟨_, rfl⟩, ?_⟩
    have hpre : emb ⁻¹' range fib = range (pure : ℕ → Ultrafilter ℕ) := by
      ext u
      constructor
      · intro hu
        by_cases h : ∃ n : ℕ, u = pure n
        · obtain ⟨n, rfl⟩ := h; exact ⟨n, rfl⟩
        · exfalso
          have h' : ∀ n : ℕ, u ≠ pure n := fun n hn ↦ h ⟨n, hn⟩
          rw [mem_preimage, emb_free ⟨u, h'⟩] at hu
          obtain ⟨_, hc⟩ := hu; cases hc
      · rintro ⟨n, rfl⟩
        rw [mem_preimage, emb_pure]
        exact ⟨_, rfl⟩
    rw [hpre]
    rw [isOpen_iff_forall_mem_open]
    rintro _ ⟨n, rfl⟩
    refine ⟨{pure n}, singleton_subset_iff.mpr ⟨n, rfl⟩, ?_, rfl⟩
    have h1 : ({pure n} : Set (Ultrafilter ℕ)) = {v : Ultrafilter ℕ | ({n} : Set ℕ) ∈ v} := by
      ext v
      simp only [mem_singleton_iff, mem_ofPred_eq]
      constructor
      · rintro rfl; exact rfl
      · intro hmem; exact Ultrafilter.eq_of_le (le_pure_iff.mpr hmem)
    rw [h1]
    exact ultrafilter_isOpen_basic {n}

/-- A point of `RigidBetaNat` has a finite open neighbourhood iff it lies in `range fib`. -/
theorem has_finite_open_iff (x : RigidBetaNat) :
    (∃ U : Set RigidBetaNat, IsOpen U ∧ x ∈ U ∧ U.Finite) ↔ x ∈ range fib := by
  constructor
  · rintro ⟨U, hUo, hxU, hUfin⟩
    cases x with
    | fib p => exact ⟨p, rfl⟩
    | free u =>
      exfalso
      have hu_open : IsOpen (emb ⁻¹' U) := hUo.2
      have hu_mem : u.val ∈ emb ⁻¹' U := by
        rw [mem_preimage, emb_free u]; exact hxU
      have hfin_pre : (emb ⁻¹' U).Finite := hUfin.preimage emb_injective.injOn
      let S : Set (Ultrafilter ℕ) := (emb ⁻¹' U) ∩ range (pure : ℕ → Ultrafilter ℕ)
      have hSfin : S.Finite := hfin_pre.subset inter_subset_left
      have hScl : IsClosed S := hSfin.isClosed
      have hu_not_S : u.val ∉ S := fun h ↦ by
        obtain ⟨n, hn⟩ := h.2
        exact u.property n hn.symm
      obtain ⟨v, ⟨hvU, hvS⟩, n, rfl⟩ :=
        Dense.inter_open_nonempty denseRange_pure ((emb ⁻¹' U) ∩ Sᶜ)
          (hu_open.inter hScl.isOpen_compl) ⟨u.val, hu_mem, hu_not_S⟩
      exact hvS ⟨hvU, ⟨n, rfl⟩⟩
  · rintro ⟨p, rfl⟩
    let F : Set (UpperSetSigma ℕ) := {q | q.idx = p.idx}
    have hFfin : F.Finite := by
      have hsub : F ⊆ (fun b : Set.Iic p.idx ↦ (⟨p.idx, b⟩ : UpperSetSigma ℕ)) '' univ := by
        intro q hq
        cases q with | mk i e =>
        change i = p.idx at hq
        subst i
        exact ⟨e, trivial, rfl⟩
      have : Finite (Set.Iic p.idx) := (Set.finite_Iic p.idx).to_subtype
      exact (finite_univ.image _).subset hsub
    exact ⟨fib '' F, isOpenEmbedding_fib.isOpenMap F (UpperSetSigma.isOpen_fiber p.idx),
      ⟨p, rfl, rfl⟩, hFfin.image fib⟩

instance instRigidSpace : RigidSpace RigidBetaNat := by
  refine ⟨fun e ↦ ?_⟩
  have hfib_iff : ∀ x : RigidBetaNat, x ∈ range fib ↔ e x ∈ range fib := fun x ↦ by
    rw [← has_finite_open_iff, ← has_finite_open_iff]
    constructor
    · rintro ⟨U, hUo, hxU, hUfin⟩
      exact ⟨e '' U, e.isOpenMap U hUo, ⟨x, hxU, rfl⟩, hUfin.image e⟩
    · rintro ⟨V, hVo, hexV, hVfin⟩
      exact ⟨e ⁻¹' V, hVo.preimage e.continuous, hexV, hVfin.preimage e.injective.injOn⟩
  have he_fib : ∀ p : UpperSetSigma ℕ, ∃ q, fib q = e (fib p) := fun p ↦
    (hfib_iff (fib p)).mp ⟨p, rfl⟩
  have hes_fib : ∀ q : UpperSetSigma ℕ, ∃ p, fib p = e.symm (fib q) := fun q ↦ by
    have h1 : e (e.symm (fib q)) ∈ range fib := by simp
    exact (hfib_iff (e.symm (fib q))).mpr h1
  let f : UpperSetSigma ℕ → UpperSetSigma ℕ := fun p ↦ Classical.choose (he_fib p)
  let g : UpperSetSigma ℕ → UpperSetSigma ℕ := fun q ↦ Classical.choose (hes_fib q)
  have hf : ∀ p, fib (f p) = e (fib p) := fun p ↦ Classical.choose_spec (he_fib p)
  have hg : ∀ q, fib (g q) = e.symm (fib q) := fun q ↦ Classical.choose_spec (hes_fib q)
  let e' : UpperSetSigma ℕ ≃ₜ UpperSetSigma ℕ :=
    { toFun := f
      invFun := g
      left_inv := fun p ↦ fib_injective (by rw [hg, hf, e.symm_apply_apply])
      right_inv := fun q ↦ fib_injective (by rw [hf, hg, e.apply_symm_apply])
      continuous_toFun := by
        rw [isOpenEmbedding_fib.isInducing.continuous_iff]
        have hcomp : fib ∘ f = e ∘ fib := funext hf
        rw [hcomp]
        exact e.continuous.comp isOpenEmbedding_fib.continuous
      continuous_invFun := by
        rw [isOpenEmbedding_fib.isInducing.continuous_iff]
        have hcomp : fib ∘ g = e.symm ∘ fib := funext hg
        rw [hcomp]
        exact e.symm.continuous.comp isOpenEmbedding_fib.continuous }
  have he_on_fib : ∀ p : UpperSetSigma ℕ, e (fib p) = fib p := fun p ↦ by
    have hfp : f p = p := UpperSetSigma.homeo_eq_id e' p
    rw [← hf p, hfp]
  ext x
  cases x with
  | fib p => exact he_on_fib p
  | free u =>
    cases h : e (free u) with
    | fib q =>
      have : free u ∈ range fib := (hfib_iff (free u)).mpr ⟨q, h.symm⟩
      obtain ⟨_, hc⟩ := this; cases hc
    | free v =>
      by_contra hne
      have huv : u.val ≠ v.val := fun heq ↦ hne (congrArg free (Subtype.ext heq.symm))
      obtain ⟨W₁, W₂, hW₁o, hW₂o, huW₁, hvW₂, hdisj⟩ := t2_separation huv
      let U₁ := liftOpen W₁
      let U₂ := liftOpen W₂
      have hU₁o : IsOpen U₁ := isOpen_liftOpen hW₁o
      have hU₂o : IsOpen U₂ := isOpen_liftOpen hW₂o
      have hu_mem : free u ∈ U₁ ∩ e ⁻¹' U₂ := ⟨huW₁, by rw [mem_preimage, h]; exact hvW₂⟩
      have hpre_o : IsOpen (emb ⁻¹' (U₁ ∩ e ⁻¹' U₂)) :=
        (hU₁o.inter (hU₂o.preimage e.continuous)).2
      have hu_pre : u.val ∈ emb ⁻¹' (U₁ ∩ e ⁻¹' U₂) := by
        rw [mem_preimage, emb_free u]; exact hu_mem
      obtain ⟨_, ⟨h1, h2⟩, n, rfl⟩ :=
        Dense.inter_open_nonempty denseRange_pure _ hpre_o ⟨u.val, hu_pre⟩
      have h1' : (pure n : Ultrafilter ℕ) ∈ W₁ := by
        simpa [U₁, liftOpen, emb_pure] using h1
      have h2' : (pure n : Ultrafilter ℕ) ∈ W₂ := by
        have he_pure : e (emb (pure n)) = emb (pure n) := by
          rw [emb_pure]; exact he_on_fib _
        have h2'' : emb (pure n) ∈ U₂ := by rwa [mem_preimage, he_pure] at h2
        simpa [U₂, liftOpen, emb_pure] using h2''
      exact Set.disjoint_left.mp hdisj h1' h2'

instance instT0Space : T0Space RigidBetaNat where
  t0 x y hxy := by
    cases x with
    | fib p =>
      cases y with
      | fib q =>
        have h1 : Inseparable p q := by
          change 𝓝 p = 𝓝 q
          rw [isOpenEmbedding_fib.isInducing.nhds_eq_comap,
            isOpenEmbedding_fib.isInducing.nhds_eq_comap]
          exact congrArg (Filter.comap fib) hxy
        exact congrArg fib (UpperSetSigma.instT0Space.t0 h1)
      | free v =>
        have hmem : free v ∈ range fib :=
          mem_of_mem_nhds (hxy.symm ▸ isOpenEmbedding_fib.isOpen_range.mem_nhds ⟨p, rfl⟩)
        obtain ⟨_, hc⟩ := hmem; cases hc
    | free u =>
      cases y with
      | fib q =>
        have hmem : free u ∈ range fib :=
          mem_of_mem_nhds (hxy ▸ isOpenEmbedding_fib.isOpen_range.mem_nhds ⟨q, rfl⟩)
        obtain ⟨_, hc⟩ := hmem; cases hc
      | free v =>
        by_contra hne
        have huv : u.val ≠ v.val := fun heq ↦ hne (congrArg free (Subtype.ext heq))
        obtain ⟨W₁, W₂, hW₁o, _, huW₁, hvW₂, hdisj⟩ := t2_separation huv
        have hmem : free v ∈ liftOpen W₁ :=
          mem_of_mem_nhds (hxy.symm ▸ (isOpen_liftOpen hW₁o).mem_nhds huW₁)
        exact Set.disjoint_left.mp hdisj hmem hvW₂

theorem not_t1Space : ¬ T1Space RigidBetaNat := by
  intro hT1
  let p : RigidBetaNat := fib ⟨1, ⟨0, mem_Iic.mpr (Nat.zero_le 1)⟩⟩
  let q : RigidBetaNat := fib ⟨1, ⟨1, mem_Iic.mpr le_rfl⟩⟩
  have hqo : IsOpen ({q}ᶜ : Set RigidBetaNat) := (isClosed_singleton (x := q)).isOpen_compl
  have hpmem : p ∈ ({q}ᶜ : Set RigidBetaNat) := fun h ↦ by
    have h1 : (0 : ℕ) = 1 := congrArg (fun x : UpperSetSigma ℕ ↦ x.el.val) (fib_injective h)
    omega
  have hqmem : q ∈ ({q}ᶜ : Set RigidBetaNat) := hqo.1 hpmem (Nat.zero_le 1)
  exact hqmem rfl

theorem not_preconnectedSpace : ¬ PreconnectedSpace RigidBetaNat := by
  intro hconn
  let F : Set RigidBetaNat := liftOpen {v : Ultrafilter ℕ | ({0} : Set ℕ) ∈ v}
  have hWcl : IsClopen {v : Ultrafilter ℕ | ({0} : Set ℕ) ∈ v} := by
    refine ⟨?_, ultrafilter_isOpen_basic {0}⟩
    rw [← isOpen_compl_iff]
    have hcomp : ({v : Ultrafilter ℕ | ({0} : Set ℕ) ∈ v})ᶜ =
        {v : Ultrafilter ℕ | ({0} : Set ℕ)ᶜ ∈ v} := by
      ext v
      simp only [mem_compl_iff, mem_ofPred_eq, Ultrafilter.compl_mem_iff_notMem]
    rw [hcomp]
    exact ultrafilter_isOpen_basic {0}ᶜ
  have hFcl : IsClopen F := by
    refine ⟨?_, isOpen_liftOpen hWcl.isOpen⟩
    rw [← isOpen_compl_iff]
    have hcomp : Fᶜ = liftOpen ({v : Ultrafilter ℕ | ({0} : Set ℕ) ∈ v}ᶜ) := by
      ext x; cases x <;> rfl
    rw [hcomp]
    exact isOpen_liftOpen hWcl.isClosed.isOpen_compl
  rcases isClopen_iff.mp hFcl with he | hu
  · have hmem : fib ⟨0, ⟨0, mem_Iic.mpr le_rfl⟩⟩ ∈ F := by
      change ({0} : Set ℕ) ∈ (pure 0 : Ultrafilter ℕ); exact rfl
    rw [he] at hmem; exact hmem
  · have hmem : fib ⟨1, ⟨0, mem_Iic.mpr (Nat.zero_le 1)⟩⟩ ∈ F := by rw [hu]; trivial
    change (1 : ℕ) = 0 at hmem
    omega

end RigidBetaNat

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.UpperNatRigidSum
section _Consolidated_002

/-!
# A rigid space containing `βℕ` that is not a `d`-space

Let `Up` be `ℕ` whose open sets are the upper sets, and take the sum `RigidBetaNat ⊕ Up` with the
library's rigid space `RigidBetaNat` containing `βℕ`.

* `Up` is rigid: its specialisation order is the order of `ℕ`, which has no nontrivial
  automorphism.
* The points of `Up` are characterised topologically: they have no finite open neighbourhood, and
  some other point without a finite open neighbourhood lies in each of their open neighbourhoods.
  Points of `RigidBetaNat` either have finite open neighbourhoods or are free ultrafilters, which
  are separated from all other free ultrafilters by open sets. So a homeomorphism of the sum
  preserves both summands, and is the identity on each.
* The directed set `Up` has no upper bound in the specialisation order, so the sum is not a
  `d`-space.

The declarations are in the namespace `TopologyByExample.UpperNatRigidSum`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UpperNatRigidSum

/-- `ℕ`, to be given the topology of upper sets. -/
def Up : Type := ℕ

/-- The identity from `ℕ`. -/
def up : ℕ → Up := id

/-- The identity to `ℕ`. -/
def down : Up → ℕ := id

instance : TopologicalSpace Up where
  IsOpen U := IsUpperSet (up ⁻¹' U)
  isOpen_univ := isUpperSet_univ
  isOpen_inter _ _ hs ht := hs.inter ht
  isOpen_sUnion _ h := by
    rw [preimage_sUnion]
    exact isUpperSet_iUnion₂ fun U hU ↦ h U hU

theorem isOpen_Up {U : Set Up} : IsOpen U ↔ IsUpperSet (up ⁻¹' U) := Iff.rfl

theorem specializes_iff {m n : ℕ} : up m ⤳ up n ↔ n ≤ m := by
  rw [specializes_iff_forall_open]
  refine ⟨fun h ↦ h {x | n ≤ down x} (fun a b hab ha ↦ le_trans ha hab) (le_refl n), ?_⟩
  intro hnm U hU hn
  exact hU hnm hn

theorem rigidSpace_Up : RigidSpace Up := by
  refine ⟨fun φ ↦ ?_⟩
  have hmono : ∀ ψ : Up ≃ₜ Up, StrictMono fun n ↦ down (ψ (up n)) := by
    intro ψ
    refine Monotone.strictMono_of_injective (fun m n hmn ↦ ?_) fun m n h ↦ ψ.injective h
    have : up n ⤳ up m := specializes_iff.2 hmn
    exact specializes_iff.1 (this.map ψ.continuous)
  ext x
  change down (φ x) = down x
  have h1 : down x ≤ down (φ (up (down x))) := (hmono φ).id_le (down x)
  have h2 : down x ≤ down (φ.symm (up (down x))) := (hmono φ.symm).id_le (down x)
  have h3 := (hmono φ).monotone h2
  have h4 : down (φ (up (down (φ.symm (up (down x)))))) = down x := by
    change down (φ (φ.symm x)) = down x
    rw [φ.apply_symm_apply]
  exact le_antisymm (h4 ▸ h3) h1

section Invariants

variable {X : Type*} [TopologicalSpace X]

/-- The point has a finite open neighbourhood. -/
def P1 (x : X) : Prop := ∃ U, IsOpen U ∧ x ∈ U ∧ U.Finite

/-- Some other point without a finite open neighbourhood lies in every open neighbourhood. -/
def P2 (x : X) : Prop := ∃ y, y ≠ x ∧ ¬P1 y ∧ ∀ U, IsOpen U → x ∈ U → y ∈ U

/-- The combined invariant singling out the points of `Up` in the sum. -/
def T (x : X) : Prop := ¬P1 x ∧ P2 x

theorem P1_map (h : X ≃ₜ X) {x : X} (hx : P1 x) : P1 (h x) :=
  let ⟨U, hU, hxU, hUf⟩ := hx
  ⟨h '' U, h.isOpenMap U hU, mem_image_of_mem h hxU, hUf.image h⟩

theorem P1_iff (h : X ≃ₜ X) (x : X) : P1 (h x) ↔ P1 x :=
  ⟨fun H ↦ by simpa using P1_map h.symm H, P1_map h⟩

theorem T_map (h : X ≃ₜ X) {x : X} (hx : T x) : T (h x) := by
  obtain ⟨hx1, y, hyx, hy, hyU⟩ := hx
  exact ⟨(P1_iff h x).not.2 hx1, h y, h.injective.ne hyx, (P1_iff h y).not.2 hy,
    fun U hU hxU ↦ hyU (h ⁻¹' U) (hU.preimage h.continuous) hxU⟩

theorem T_iff (h : X ≃ₜ X) (x : X) : T (h x) ↔ T x :=
  ⟨fun H ↦ by simpa using T_map h.symm H, T_map h⟩

end Invariants

/-- The sum of the rigid space containing `βℕ` with `Up`. -/
abbrev S : Type := RigidBetaNat ⊕ Up

open Sum

theorem not_P1_inr (n : Up) : ¬P1 (inr n : S) := by
  rintro ⟨U, hU, hnU, hUf⟩
  have hV : IsUpperSet (up ⁻¹' (inr ⁻¹' U : Set Up)) := isOpen_Up.1 (hU.preimage continuous_inr)
  have hfin : (inr ⁻¹' U : Set Up).Finite := hUf.preimage inr_injective.injOn
  refine ((Set.Ici_infinite (down n)).image (f := up) (fun _ _ _ _ h ↦ h)) (hfin.subset ?_)
  rintro _ ⟨k, hk, rfl⟩
  exact hV hk hnU

theorem T_inr (n : Up) : T (inr n : S) := by
  refine ⟨not_P1_inr n, inr (up (down n + 1)), fun h ↦ ?_, not_P1_inr _, fun U hU hnU ↦ ?_⟩
  · exact Nat.succ_ne_self (down n) (inr_injective h)
  · exact isOpen_Up.1 (hU.preimage continuous_inr) (Nat.le_succ (down n)) hnU

theorem P1_inl_fib (p : UpperSetSigma ℕ) : P1 (inl (RigidBetaNat.fib p) : S) := by
  obtain ⟨U, hU, hpU, hUf⟩ := (RigidBetaNat.has_finite_open_iff _).2 ⟨p, rfl⟩
  exact ⟨inl '' U, isOpenMap_inl U hU, mem_image_of_mem _ hpU, hUf.image _⟩

theorem not_P2_inl_free (u : {u : Ultrafilter ℕ // ∀ n : ℕ, u ≠ pure n}) :
    ¬P2 (inl (RigidBetaNat.free u) : S) := by
  rintro ⟨y, hyx, hy, hyU⟩
  obtain ⟨b, rfl⟩ : y ∈ range inl := hyU _ isOpen_range_inl (mem_range_self _)
  cases b with
  | fib p => exact hy (P1_inl_fib p)
  | free v =>
    have hvu : v.val ≠ u.val := fun h ↦ hyx (by rw [Subtype.ext h])
    have key : ∀ w, RigidBetaNat.emb w ∈ RigidBetaNat.liftOpen ({v.val}ᶜ) ↔ w ≠ v.val :=
      fun w ↦ by rw [← mem_preimage, RigidBetaNat.emb_preimage_liftOpen]; rfl
    obtain ⟨c, hc, hcv⟩ := hyU (inl '' RigidBetaNat.liftOpen {v.val}ᶜ)
      (isOpenMap_inl _ (RigidBetaNat.isOpen_liftOpen isOpen_compl_singleton))
      ⟨_, by rw [← RigidBetaNat.emb_free u]; exact (key _).2 hvu.symm, rfl⟩
    rw [inl_injective hcv, ← RigidBetaNat.emb_free v, key] at hc
    exact hc rfl

theorem T_iff_mem_range (x : S) : T x ↔ x ∈ range inr := by
  refine ⟨fun hT ↦ ?_, ?_⟩
  · rcases x with (a | n)
    · cases a with
      | fib p => exact absurd (P1_inl_fib p) hT.1
      | free u => exact absurd hT.2 (not_P2_inl_free u)
    · exact ⟨n, rfl⟩
  · rintro ⟨n, rfl⟩
    exact T_inr n

theorem mem_range_inl_iff (x : S) : x ∈ range inl ↔ x ∉ range inr := by
  rcases x with (a | n) <;> simp

theorem rigidSpace_S : RigidSpace S := by
  refine ⟨fun h ↦ ?_⟩
  have hr : ∀ x : S, x ∈ range inr ↔ h x ∈ range inr := fun x ↦ by
    rw [← T_iff_mem_range, ← T_iff_mem_range, T_iff]
  have hl : ∀ x : S, x ∈ range inl ↔ h x ∈ range inl := fun x ↦ by
    rw [mem_range_inl_iff, mem_range_inl_iff, hr]
  let eA := (IsEmbedding.inl (X := RigidBetaNat) (Y := Up)).toHomeomorph
  let eB := (IsEmbedding.inr (X := RigidBetaNat) (Y := Up)).toHomeomorph
  have hA := (inferInstance : RigidSpace RigidBetaNat).out (eA.trans ((h.subtype hl).trans eA.symm))
  have hB := rigidSpace_Up.out (eB.trans ((h.subtype hr).trans eB.symm))
  ext x
  rcases x with (a | n)
  · have := congrArg Subtype.val (congrArg eA (DFunLike.congr_fun hA a))
    simpa [eA] using this
  · have := congrArg Subtype.val (congrArg eB (DFunLike.congr_fun hB n))
    simpa [eB] using this

theorem specLE_inr {m n : ℕ} : SpecLE (inr (up m) : S) (inr (up n)) ↔ m ≤ n := by
  rw [specLE_iff_specializes, IsEmbedding.inr.isInducing.specializes_iff, specializes_iff]

theorem not_dSpace_S : ¬DSpace S := by
  intro hD
  obtain ⟨s, ⟨hub, -⟩, -⟩ := hD.exists_lub_and_mem_closure (range inr)
    ⟨inr (up 0), mem_range_self _⟩ (by
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
      refine ⟨inr (up (max (down a) (down b))), mem_range_self _, ?_, ?_⟩
      · exact specLE_inr.2 (le_max_left _ _)
      · exact specLE_inr.2 (le_max_right _ _))
  rcases s with (a | m)
  · have h0 : (inr (up 0) : S) ∈ closure {inl a} := hub _ (mem_range_self _)
    have hsub : closure {(inl a : S)} ⊆ range inl :=
      isClosed_range_inl.closure_subset_iff.2 (singleton_subset_iff.2 (mem_range_self a))
    obtain ⟨b, hb⟩ := hsub h0
    exact inl_ne_inr hb
  · have := specLE_inr.1 (hub (inr (up (down m + 1))) (mem_range_self _))
    exact Nat.not_succ_le_self _ this

end TopologyByExample.UpperNatRigidSum

end
end _Consolidated_002
