/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer019
public import VaughtConjecture.Layer031
public import VaughtConjecture.Layer046
public import VaughtConjecture.Layer053
public import VaughtConjecture.Layer149

/-!
# `VaughtConjecture.Layer158`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.LowOnlyResidualReceivingCore
section _Consolidated_001

/-! # Exact receiving in the finite-characteristic residual

V-C's first-loss acquisition supplies the actual private context and strict
source gaps. Reidentifying its common root with the literal coface map feeds
the constructed legal LOW receiver. Finite-cover receiving plus its selected
separator certificate returns the enlarged donor exactly; restriction then
returns the original donor over the original tuple with a genuinely fresh point.

No receiver interface, physical chart, selected display, or cutoff is assumed.
A positive constant top-grade tail, absence of a globally rigid core, and the
donor's top-grade bound remain explicit. The target supplies exact consistency and finite-cut
receiving; no realization covering or modelhood is needed. The growth branch is separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyResidualReceiving
open TypeTower StageType KnightRealization Value ExtOrd CappedDonor LowOnly
noncomputable section
universe w

/-- In the residual finite-characteristic branch, every legal donor coface
whose tops have grade at most the characteristic occurs exactly over its root. -/
theorem receive_of_tail {M : Type w} {α : LimitStage} {W : KnightRealization α M}
    (hcons : W.IsExactParentConsistent) (hFC : FiniteCutReceiving W) {K : ℕ}
    (hcoin : KnightRealization.IsCoinitial {x : W.LabelledExt | x.type.topGrade = K}) (hKpos : 0 <
      K)
    (hres : ∀ {k : ℕ} (B : Fin k ↪ M), ¬ TopSupportRigidCore.RigidCore W B)
    {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (hp : W.eval t = some p)
    (q : S α.1 (n + 1)) (hq : IsCoface p q)
    (hqK : ∀ d, q.label d = ⊤ → q.scheme.scheme.grade d ≤ K) :
    ∃ (y : M) (hy : y ∉ Set.range t), W.eval (snoc t y hy) = some q := by
  obtain ⟨k, u, CT, e, pR, Q, hu, hut, hCT, hQ, hQe, F, hFp, -, hFB, hc, hr, hadm⟩ :=
    FirstLossLowFamily.exists_lowOnlyFamily_of_tail hcons hcoin hKpos hres t p hp q hq hqK
  have hshared : F.root.Shared F.p CT.label := by
    rw [hFp]
    exact (hadm 0 ⊥ (selfVis_bot _)).shared
  obtain ⟨v, hv, hroot⟩ := LowOnlyCofaceAttachment.receive_of_shared_of_receiving hQ hCT hcons hFC
    u hu
    F hFB hFp hshared hc hr
  let v₀ : Fin (n + 1) ↪ M := (FixedHeight.extendFace e).trans v
  have hval : W.eval v₀ = some q := (hcons v Q (FixedHeight.extendFace e) hv).trans hQe
  have hprefix : Fin.castSuccEmb.trans v₀ = t := by
    change Fin.castSuccEmb.trans ((FixedHeight.extendFace e).trans v) = t
    rw [← Function.Embedding.trans_assoc, FixedHeight.castSuccEmb_trans_extendFace,
      Function.Embedding.trans_assoc, hroot, ← Function.Embedding.trans_assoc, hut]
  have hy : v₀ (Fin.last n) ∉ Set.range t := by
    rintro ⟨i, hi⟩
    have he : v₀ i.castSucc = v₀ (Fin.last n) :=
      (congrArg (fun f : Fin n ↪ M => f i) hprefix).trans hi
    exact (Fin.castSucc_lt_last i).ne (v₀.injective he)
  have heq : snoc t (v₀ (Fin.last n)) hy = v₀ := by
    apply Function.Embedding.ext
    intro i
    induction i using Fin.lastCases with
    | last => exact snoc_apply_last _ _ _
    | cast j =>
      exact (snoc_apply_castSucc _ _ _ j).trans
        (congrArg (fun f : Fin n ↪ M => f j) hprefix).symm
  exact ⟨v₀ (Fin.last n), hy, heq.symm ▸ hval⟩

end
end VaughtConjecture.Knight.LowOnlyResidualReceiving

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.LowOnlyResidualCoverCore
section _Consolidated_002

/-! # Exact finite-cover receiving in the residual branch

Walk the donor's saturated visible-face chain using exact one-point receiving.
Unlike finite-cut receiving, every intermediate root stays exact, so the donor
needs no repair and the conclusion is literal equality of stage types.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyResidualReceiving
open TypeTower StageType KnightRealization Value ExtOrd CappedDonor
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}
  (hcons : W.IsExactParentConsistent) (hFC : FiniteCutReceiving W) {K : ℕ}
  (hcoin : KnightRealization.IsCoinitial {x : W.LabelledExt | x.type.topGrade = K}) (hKpos : 0 < K)
  (hres : ∀ {k : ℕ} (B : Fin k ↪ M), ¬ TopSupportRigidCore.RigidCore W B)

include hcons hFC hcoin hKpos hres

/-- Exact receiving along a specified finite number of one-point face steps. -/
theorem receive_cover_steps_of_tail (r : ℕ) :
    ∀ {n m : ℕ} (Q : S α.1 m),
      (∀ d, Q.label d = ⊤ → Q.scheme.scheme.grade d ≤ K) →
      ∀ (f : Fin n ↪ Fin m), n + r = m →
      ∀ (t : Fin n ↪ M) (p : S α.1 n), typeMap f Q = some p → W.eval t = some p →
        ∃ u : Fin m ↪ M, f.trans u = t ∧ W.eval u = some Q := by
  induction r with
  | zero =>
    intro n m Q _ f hcard t p hp ht
    subst hcard
    have hbij : Function.Bijective f := Finite.injective_iff_bijective.mp f.injective
    let e : Fin n ≃ Fin (n + 0) := Equiv.ofBijective f hbij
    let g : Fin (n + 0) ↪ Fin n := e.symm.toEmbedding
    have hfg : f.trans g = Function.Embedding.refl _ :=
      Function.Embedding.ext fun i => e.symm_apply_apply i
    have hgf : g.trans f = Function.Embedding.refl _ :=
      Function.Embedding.ext fun i => e.apply_symm_apply i
    refine ⟨g.trans t, ?_, ?_⟩
    · rw [← Function.Embedding.trans_assoc, hfg, Function.Embedding.refl_trans]
    · rw [hcons t p g ht]
      change typeMap g p = some Q
      rw [typeMap_trans g f Q p hp, hgf, typeMap_refl]
  | succ r ih =>
    intro n m Q hQK f hcard t p hp ht
    have hvis : Finset.univ.image f ∈ Q.scheme.scheme.plan :=
      (typeMap_isSome_iff f Q).mp (by rw [hp]; rfl)
    have hcardF : (Finset.univ.image f).card = n := by
      rw [Finset.card_image_of_injective _ f.injective, Finset.card_univ, Fintype.card_fin]
    have hne : Finset.univ.image f ≠ (Finset.univ : Finset (Fin m)) := by
      intro heq
      rw [heq, Finset.card_univ, Fintype.card_fin] at hcardF
      omega
    obtain ⟨C, hC, hsub, hcardC⟩ :=
      Q.scheme.scheme.isPlan.exists_visible_card_succ_superface hvis hne
    obtain ⟨c, hcC, hcF⟩ := Finset.exists_of_ssubset hsub
    have hcf : c ∉ Set.range f := by
      rintro ⟨i, rfl⟩
      exact hcF (Finset.mem_image_of_mem f (Finset.mem_univ i))
    have himage : Finset.univ.image (snoc f c hcf) = C := by
      apply Finset.eq_of_subset_of_card_le
      · intro x hx
        obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hx
        induction i using Fin.lastCases with
        | last => rw [snoc_apply_last]; exact hcC
        | cast j => rw [snoc_apply_castSucc]; exact hsub.subset (Finset.mem_image_of_mem _
            (Finset.mem_univ j))
      · rw [hcardC, hcardF, Finset.card_image_of_injective _ (snoc f c hcf).injective,
          Finset.card_univ, Fintype.card_fin]
    let g : Fin (n + 1) ↪ Fin m := snoc f c hcf
    have hvg : Finset.univ.image g ∈ Q.scheme.scheme.plan := himage ▸ hC
    let p' : S α.1 (n + 1) := Q.restrictFace g hvg
    have hp' : typeMap g Q = some p' := typeMap_eq_some g Q hvg
    have hcof : IsCoface p p' := by
      change typeMap Fin.castSuccEmb p' = some p
      rw [typeMap_trans Fin.castSuccEmb g Q p' hp',
        show Fin.castSuccEmb.trans g = f from castSuccEmb_trans_snoc f c hcf]
      exact hp
    have hp'K : ∀ d, p'.label d = ⊤ → p'.scheme.scheme.grade d ≤ K := by
      intro d hd
      exact (congrArg Prod.snd
        (CellScheme.restrictFace.pushGraded_cell Q.scheme.scheme g hvg d)).trans_le (hQK _ hd)
    obtain ⟨y, hy, hq⟩ := receive_of_tail hcons hFC hcoin hKpos hres t p ht p' hcof hp'K
    obtain ⟨u, hgu, hu⟩ := ih Q hQK g (by omega) (snoc t y hy) p' hp' hq
    refine ⟨u, ?_, hu⟩
    have hf : f = Fin.castSuccEmb.trans g := (castSuccEmb_trans_snoc f c hcf).symm
    rw [hf, Function.Embedding.trans_assoc, hgu, castSuccEmb_trans_snoc]

/-- Every finite legal donor with top grades bounded by the characteristic is
received exactly over any literal realized face. -/
theorem receive_cover_of_tail {n m : ℕ} (Q : S α.1 m)
    (hQK : ∀ d, Q.label d = ⊤ → Q.scheme.scheme.grade d ≤ K)
    (f : Fin n ↪ Fin m) (t : Fin n ↪ M) (p : S α.1 n)
    (hp : typeMap f Q = some p) (ht : W.eval t = some p) :
    ∃ u : Fin m ↪ M, f.trans u = t ∧ W.eval u = some Q := by
  have hnm : n ≤ m := by
    have := Fintype.card_le_of_embedding f
    simpa only [Fintype.card_fin] using this
  exact receive_cover_steps_of_tail hcons hFC hcoin hKpos hres (m - n) Q hQK f (by omega) t p hp ht

end
end VaughtConjecture.Knight.LowOnlyResidualReceiving

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.LowOnlyResidualClassificationCore
section _Consolidated_003

/-! # Cap-native rooted classification of the residual

A directional step needs source consistency, covering and a top-grade bound. The target
supplies consistency, finite-cut receiving, an eventual constant top-grade tail, and
flexibility. Two-sided comparison uses these data on each side and preserves the supplied
common root coordinatewise. No old-model reconstruction is used.

A constant tail here is `KnightRealization.IsCoinitial`: above every context is a context
whose every extension has the stated grade. The zero-grade converse is not part of this API.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyResidualClassification
open TypeTower StageType KnightRealization Value ExtOrd
noncomputable section
universe w
variable {α : LimitStage} {M₁ M₂ : Type w}
  {W₁ : KnightRealization α M₁} {W₂ : KnightRealization α M₂}

/-- Extend an exact common chart to cover a scheduled point on the first side.
Only the receiving side needs to be in the residual branch. -/
theorem exists_step_left_of_receiving
    (hcons₁ : W₁.IsExactParentConsistent) (hcov₁ : W₁.IsInitialSegmentCovering)
    (hcons₂ : W₂.IsExactParentConsistent) (hFC₂ : FiniteCutReceiving W₂) {K : ℕ}
    (hbound₁ : ∀ x : W₁.LabelledExt, x.type.topGrade ≤ K)
    (hcoin₂ : KnightRealization.IsCoinitial {x : W₂.LabelledExt | x.type.topGrade = K})
    (hKpos : 0 < K)
    (hres₂ : ∀ {k : ℕ} (B : Fin k ↪ M₂), ¬ TopSupportRigidCore.RigidCore W₂ B)
    (nd : CommonChartNode (A₁ := W₁) (A₂ := W₂)) (x : M₁) :
    ∃ (next : CommonChartNode (A₁ := W₁) (A₂ := W₂)) (emb : Fin nd.arity ↪ Fin next.arity),
      emb.trans next.tuple₁ = nd.tuple₁ ∧ emb.trans next.tuple₂ = nd.tuple₂ ∧
      ∃ i, next.tuple₁ i = x := by
  classical
  by_cases hx : x ∈ Set.range nd.tuple₁
  · obtain ⟨i, hi⟩ := hx
    exact ⟨nd, Function.Embedding.refl _, Function.Embedding.refl_trans _,
      Function.Embedding.refl_trans _, i, hi⟩
  -- Use the least actual support of the old chart and the requested point.
  obtain ⟨c, g, hg, _hull⟩ := FiniteHull.exists_hull_chart
    hcons₁ hcov₁ (snoc nd.tuple₁ x hx)
  let f : Fin nd.arity ↪ Fin c.arity := Fin.castSuccEmb.trans g
  have hfs : f.trans c.tuple = nd.tuple₁ := by
    change (Fin.castSuccEmb.trans g).trans c.tuple = _
    rw [Function.Embedding.trans_assoc, hg, castSuccEmb_trans_snoc]
  have hfp : typeMap f c.type = some nd.type := by
    have h := hcons₁ c.tuple c.type f c.eval_eq
    rw [hfs, nd.eval₁] at h
    exact h.symm
  have hPK : ∀ d, c.type.label d = ⊤ → c.type.scheme.scheme.grade d ≤ K := fun _ hd =>
    (le_csSup c.type.topGrades_bddAbove (grade_mem_topGrades hd)).trans (hbound₁ c)
  obtain ⟨u, hfu, hu⟩ := LowOnlyResidualReceiving.receive_cover_of_tail hcons₂ hFC₂ hcoin₂ hKpos
    hres₂ c.type hPK f
    nd.tuple₂ nd.type hfp nd.eval₂
  refine ⟨⟨c.arity, c.tuple, u, c.type, c.eval_eq, hu⟩, f, hfs, hfu,
    g (Fin.last nd.arity), ?_⟩
  have hlast := congrArg (fun t : Fin (nd.arity + 1) ↪ M₁ => t (Fin.last nd.arity)) hg
  simpa only [Function.Embedding.trans_apply, snoc_apply_last] using hlast

/-- Exact chart density follows from the constructed receiver on both sides. -/
theorem stepSupply_of_receiving (hcons₁ : W₁.IsExactParentConsistent)
    (hcov₁ : W₁.IsInitialSegmentCovering)
    (hFC₁ : FiniteCutReceiving W₁) (hcons₂ : W₂.IsExactParentConsistent)
    (hcov₂ : W₂.IsInitialSegmentCovering) (hFC₂ : FiniteCutReceiving W₂) {K : ℕ}
    (hcoin₁ : KnightRealization.IsCoinitial {x : W₁.LabelledExt | x.type.topGrade = K})
    (hcoin₂ : KnightRealization.IsCoinitial {x : W₂.LabelledExt | x.type.topGrade = K})
    (hKpos : 0 < K)
    (hres₁ : ∀ {k : ℕ} (B : Fin k ↪ M₁), ¬ TopSupportRigidCore.RigidCore W₁ B)
    (hres₂ : ∀ {k : ℕ} (B : Fin k ↪ M₂), ¬ TopSupportRigidCore.RigidCore W₂ B) :
    CommonChartStepSupply (A₁ := W₁) (A₂ := W₂) := by
  intro nd z
  rcases z with x | y
  · obtain ⟨next, emb, h₁, h₂, hx⟩ := exists_step_left_of_receiving hcons₁ hcov₁ hcons₂ hFC₂
      (topGrade_le_of_isCoinitial hcoin₁) hcoin₂ hKpos hres₂ nd x
    exact ⟨⟨next, emb, h₁, h₂, fun _ hx' => (Sum.inl.inj hx') ▸ hx,
      fun _ hy => absurd hy Sum.inl_ne_inr⟩⟩
  · obtain ⟨next, emb, h₂, h₁, hy⟩ := exists_step_left_of_receiving hcons₂ hcov₂ hcons₁ hFC₁
      (topGrade_le_of_isCoinitial hcoin₂) hcoin₁ hKpos hres₁
      (TopSupportRigidCore.swapNode nd) y
    exact ⟨⟨TopSupportRigidCore.swapNode next, emb, h₁, h₂,
      fun _ hx => absurd hx Sum.inr_ne_inl, fun _ hy' => (Sum.inr.inj hy') ▸ hy⟩⟩

/-- **Root-preserving residual classification**: in the positive finite-characteristic
residual, every common chart of two countable models extends to an isomorphism carrying the
one tuple onto the other coordinatewise. -/
theorem exists_iso_of_commonChart_of_receiving [Countable M₁] [Countable M₂]
    [Nonempty M₁] [Nonempty M₂]
    (hcons₁ : W₁.IsExactParentConsistent) (hcov₁ : W₁.IsInitialSegmentCovering)
    (hFC₁ : FiniteCutReceiving W₁) (hcons₂ : W₂.IsExactParentConsistent)
    (hcov₂ : W₂.IsInitialSegmentCovering) (hFC₂ : FiniteCutReceiving W₂) {K : ℕ}
    (hcoin₁ : KnightRealization.IsCoinitial {x : W₁.LabelledExt | x.type.topGrade = K})
    (hcoin₂ : KnightRealization.IsCoinitial {x : W₂.LabelledExt | x.type.topGrade = K})
    (hKpos : 0 < K)
    (hres₁ : ∀ {k : ℕ} (B : Fin k ↪ M₁), ¬ TopSupportRigidCore.RigidCore W₁ B)
    (hres₂ : ∀ {k : ℕ} (B : Fin k ↪ M₂), ¬ TopSupportRigidCore.RigidCore W₂ B)
    {k : ℕ} (t₁ : Fin k ↪ M₁) (t₂ : Fin k ↪ M₂) {p : S α.1 k}
    (h₁ : W₁.eval t₁ = some p) (h₂ : W₂.eval t₂ = some p) :
    ∃ e : W₁.Iso W₂, ∀ i, e.1 (t₁ i) = t₂ i :=
  exists_iso_of_commonChartStepSupply hcons₁ hcons₂ ⟨k, t₁, t₂, p, h₁, h₂⟩
    (stepSupply_of_receiving hcons₁ hcov₁ hFC₁ hcons₂ hcov₂ hFC₂ hcoin₁ hcoin₂ hKpos hres₁ hres₂)

/-- At any limit stage, at most one countable residual class has each positive
finite characteristic. -/
theorem nonempty_iso_of_receiving [Countable M₁] [Countable M₂]
    [Nonempty M₁] [Nonempty M₂]
    (hcons₁ : W₁.IsExactParentConsistent) (hcov₁ : W₁.IsInitialSegmentCovering)
    (hFC₁ : FiniteCutReceiving W₁) (hcons₂ : W₂.IsExactParentConsistent)
    (hcov₂ : W₂.IsInitialSegmentCovering) (hFC₂ : FiniteCutReceiving W₂) {K : ℕ}
    (hcoin₁ : KnightRealization.IsCoinitial {x : W₁.LabelledExt | x.type.topGrade = K})
    (hcoin₂ : KnightRealization.IsCoinitial {x : W₂.LabelledExt | x.type.topGrade = K})
    (hKpos : 0 < K)
    (hres₁ : ∀ {k : ℕ} (B : Fin k ↪ M₁), ¬ TopSupportRigidCore.RigidCore W₁ B)
    (hres₂ : ∀ {k : ℕ} (B : Fin k ↪ M₂), ¬ TopSupportRigidCore.RigidCore W₂ B) :
    Nonempty (W₁.Iso W₂) := by
  obtain ⟨p₁, hp₁⟩ := exists_eval_empty_of_structural hcons₁ hcov₁
  obtain ⟨p₂, hp₂⟩ := exists_eval_empty_of_structural hcons₂ hcov₂
  obtain rfl : p₁ = p₂ := Subsingleton.elim _ _
  obtain ⟨e, -⟩ := exists_iso_of_commonChart_of_receiving hcons₁ hcov₁ hFC₁
    hcons₂ hcov₂ hFC₂ hcoin₁ hcoin₂ hKpos hres₁ hres₂
    Function.Embedding.ofIsEmpty Function.Embedding.ofIsEmpty hp₁ hp₂
  exact ⟨e⟩

end
end VaughtConjecture.Knight.LowOnlyResidualClassification

end

end _Consolidated_003
