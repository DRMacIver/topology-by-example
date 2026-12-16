/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Karp.All
public import VaughtConjecture.AmalgamationPlan.Part01
public import VaughtConjecture.Core.All
public import VaughtConjecture.Knight.Part01
public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Knight.Part03
public import VaughtConjecture.Knight.Part04
public import VaughtConjecture.Knight.Part05
public import VaughtConjecture.Knight.Part06

/-!
# `VaughtConjecture.Knight.Part07`

Consolidated from 20 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.FiniteCoverReceivingCore
section _Consolidated_001

/-! # Finite-cover receiving at one stage

**Transfer of an arbitrary finite legal donor over an exact realized root**, retaining the donor's
literal scheme and agreeing with it below a requested cutoff, without spending stage blocks
(newapproach17 new33 §3): finite-cut receiving (supplied independently of modelhood) is
applied one point at a time along a saturated chain of visible faces of the donor's plan
(`IsPlan.exists_visible_card_succ_superface`), at one auxiliary cap `γ` self-visible at the
donor's point count and above the requested cutoff.  Before each application the donor is
**repaired to the actual current receiving root**: bountifulness of the donor's own scheme
(`exists_respects_extends_capped_emb`, the arbitrary-embedding form of
`exists_respects_extends_capped`) installs the received face literally while retaining every
`γ`-cap, and the stage bound is restored by strict truncation (`truncExt`), which does not
disturb the `γ`-caps since `γ` lies below the stage.  Agreement below the cap is never treated
as equality of the intermediate roots: the next candidate restricts to the actual received type
exactly.  `finiteCoverReceiving` then chooses the cap `ofOrd (ν + m)` for the requested cutoff
`ofOrd ν` and caps down.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FiniteCoverReceiving

open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CellScheme.restrictFace

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}

/-- **Finite-cover receiving at an auxiliary cap.**  For a donor `Q` on `m` points whose face `f`
is the realized root `t ↦ p`, and a cap `γ` self-visible at `m`, proper and below the stage,
`r = m - n` applications of finite-cut receiving along a saturated visible chain of `Q`'s plan,
each preceded by a repair of the donor to the actual current root, produce an actual tuple `u`
over `t` on `Q`'s exact scheme agreeing with `Q` below `γ`. -/
theorem receive_cover_at_cap_of_receiving (hcons : R.IsExactParentConsistent)
    (hFC : FiniteCutReceiving R) {γ : ExtOrd} (hγbot : ⊥ < γ)
    (hγα : γ < ofOrd α.1) (r : ℕ) :
    ∀ {n m : ℕ} (Q : S α.1 m), SelfVis m γ → ∀ (f : Fin n ↪ Fin m), n + r = m →
      ∀ (t : Fin n ↪ M) (p : S α.1 n), typeMap f Q = some p → R.eval t = some p →
        ∃ (u : Fin m ↪ M) (Q' : S α.1 m), f.trans u = t ∧ R.eval u = some Q' ∧
          ∃ h : Q'.scheme = Q.scheme,
            ∀ d, min (Q'.label d) γ = min (Q.label (SemScheme.castCell h d)) γ := by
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
    refine ⟨g.trans t, Q, ?_, ?_, rfl, fun _ => rfl⟩
    · rw [← Function.Embedding.trans_assoc, hfg, Function.Embedding.refl_trans]
    · have h1 := hcons t p g ht
      rw [h1]
      change typeMap g p = some Q
      rw [typeMap_trans g f Q p hp, hgf, typeMap_refl]
  | succ r ih =>
    intro n m Q hγ f hcard t p hp ht
    -- a one-coordinate visible superface of `f`'s face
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
        | cast j =>
          rw [snoc_apply_castSucc]
          exact hsub.subset (Finset.mem_image_of_mem f (Finset.mem_univ j))
      · rw [hcardC, hcardF, Finset.card_image_of_injective _ (snoc f c hcf).injective,
          Finset.card_univ, Fintype.card_fin]
    set g : Fin (n + 1) ↪ Fin m := snoc f c hcf with hgdef
    have hvg : Finset.univ.image g ∈ Q.scheme.scheme.plan := himage ▸ hC
    -- the one-point candidate: the donor's restriction to the superface
    set p' : S α.1 (n + 1) := Q.restrictFace g hvg with hp'def
    have hp' : typeMap g Q = some p' := typeMap_eq_some g Q hvg
    have hcof : IsCoface p p' := by
      change typeMap Fin.castSuccEmb p' = some p
      rw [typeMap_trans Fin.castSuccEmb g Q p' hp', hgdef, castSuccEmb_trans_snoc]
      exact hp
    -- finite-cut receiving at the cap
    obtain ⟨y, hy, q', hq', h, hagree⟩ :=
      hFC t p ht p' hcof γ hγbot hγα
    -- repair the donor to the actual received root, retaining the `γ`-caps
    obtain ⟨⟨Ds, labels, bounds, lawful⟩, hDs, hQ₁g, hQ₁γ⟩ :=
      exists_stage_extends_capped_emb Q.scheme g hvg q' h.symm Q.respects hγ hγα
        (fun i => (hagree (SemScheme.castCell h.symm i)).symm)
    dsimp only at hDs
    subst Ds
    let Q₁ : S α.1 m := ⟨Q.scheme, labels, bounds, lawful⟩
    -- the induction hypothesis over the received root
    obtain ⟨u, Q', hgu, hu, h', hagree'⟩ :=
      ih Q₁ hγ g (by omega) (snoc t y hy) q' hQ₁g hq'
    refine ⟨u, Q', ?_, hu, h', fun d => (hagree' d).trans (hQ₁γ _)⟩
    have hf : f = Fin.castSuccEmb.trans g := (castSuccEmb_trans_snoc f c hcf).symm
    rw [hf, Function.Embedding.trans_assoc, hgu, castSuccEmb_trans_snoc]

/-- **Finite-cover receiving.**  Over an exact realized root `t ↦ p`, every finite legal donor
`Q` whose face `f` is `p` is received below any proper cutoff `δ` below the stage: an actual
tuple `u` over `t` on `Q`'s exact scheme agrees with `Q` below `δ`.  No stage block is spent. -/
theorem finiteCoverReceiving_of_receiving (hcons : R.IsExactParentConsistent)
    (hFC : FiniteCutReceiving R) {n m : ℕ} (Q : S α.1 m) (f : Fin n ↪ Fin m)
    (t : Fin n ↪ M) (p : S α.1 n) (hp : typeMap f Q = some p) (ht : R.eval t = some p)
    (δ : ExtOrd) (hδbot : ⊥ < δ) (hδα : δ < ofOrd α.1) :
    ∃ (u : Fin m ↪ M) (Q' : S α.1 m), f.trans u = t ∧ R.eval u = some Q' ∧
      ∃ h : Q'.scheme = Q.scheme,
        ∀ d, min (Q'.label d) δ = min (Q.label (SemScheme.castCell h d)) δ := by
  obtain ⟨ν, rfl, hν⟩ : ∃ ν : Ordinal.{0}, δ = ofOrd ν ∧ ν < α.1 := by
    rcases ExtOrd.cases δ with rfl | rfl | ⟨ν, rfl⟩
    · exact absurd hδbot (lt_irrefl _)
    · exact absurd hδα (not_lt.mpr le_top)
    · exact ⟨ν, rfl, ofOrd_lt_ofOrd.mp hδα⟩
  have hnm : n ≤ m := by
    have := Fintype.card_le_of_embedding f
    simpa only [Fintype.card_fin] using this
  obtain ⟨u, Q', hfu, hu, h, hagree⟩ :=
    receive_cover_at_cap_of_receiving hcons hFC (γ := ofOrd (ν + m))
    (bot_lt_ofOrd _) (ofOrd_lt_ofOrd.mpr (add_nat_lt_limitStage hν m)) (m - n) Q
    (selfVis_ofOrd_add_nat ν m) f (by omega) t p hp ht
  exact ⟨u, Q', hfu, hu, h, fun d => GradeTailRestoration.cap_below (hagree d)
    (ofOrd_le_ofOrd.mpr (le_add_nat ν m))⟩

end VaughtConjecture.Knight.FiniteCoverReceiving

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CapReceivingReduction
section _Consolidated_002

/-! # Direct reduction and cofinal reflection of finite-cut receiving

Reduction repairs the donor to the actual upper root using only its finite
bountifulness. Reflection needs a reduct above the observation cutoff, not above
all donor labels. Neither proof assumes old modelhood or invokes its reduction
theorem. Structural consistency and covering transfer separately.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FiniteCutReceiving
open TypeTower StageType KnightRealization Value ExtOrd FiniteCoverReceiving
universe w
variable {M : Type w} {α β : LimitStage}

private theorem label_cast {δ : Ordinal.{0}} {n : ℕ} {p q : S δ n}
    (h : p = q) (d : Cell p.scheme.scheme) :
    q.label (SemScheme.castCell (congrArg StageType.scheme h) d) = p.label d := by
  cases h
  rfl

private theorem coface_read {δ : Ordinal.{0}} {n : ℕ}
    {p : S δ n} {q : S δ (n + 1)} (h : IsCoface p q)
    (d : Cell p.scheme.scheme) : q.label (h.extendsDomain.cellOf d) = p.label d := by
  have hp : q.restrictFace Fin.castSuccEmb h.extendsDomain.visible = p :=
    Option.some.inj ((typeMap_eq_some _ q h.extendsDomain.visible).symm.trans h)
  rw [← label_cast hp.symm d]
  rfl

/-- The actual upper root is restored before receiving; lower caps need not be lawful. -/
theorem reduct {R : KnightRealization β M} (hFC : FiniteCutReceiving R) (hαβ : α ≤ β) :
    FiniteCutReceiving (R.reduct hαβ) := by
  intro n t p hp q hqp δ hδ hδα
  obtain ⟨P, hP, rfl⟩ := Option.map_eq_some_iff.mp hp
  obtain ⟨ν, rfl, hν⟩ : ∃ ν : Ordinal.{0}, δ = ofOrd ν ∧ ν < α.1 := by
    rcases ExtOrd.cases δ with rfl | rfl | ⟨ν, rfl⟩
    · exact False.elim (lt_irrefl _ hδ)
    · exact False.elim ((not_lt_of_ge le_top) hδα)
    · exact ⟨ν, rfl, ofOrd_lt_ofOrd.mp hδα⟩
  let γ := ofOrd (ν + (n + 1 : ℕ))
  have hγα : γ < ofOrd α.1 := ofOrd_lt_ofOrd.mpr (add_nat_lt_limitStage hν _)
  have hγβ : γ < ofOrd β.1 := hγα.trans_le (ofOrd_le_ofOrd.mpr hαβ)
  have hδγ : ofOrd ν ≤ γ := ofOrd_le_ofOrd.mpr (le_add_nat ν _)
  have hD : ExtendsDomain P q.scheme :=
    ⟨hqp.extendsDomain.visible, hqp.extendsDomain.restrict⟩
  have hag : ∀ d, min (q.label (hD.cellOf d)) γ = min (P.label d) γ := by
    intro d
    have hd := coface_read hqp d
    change q.label (hD.cellOf d) = truncExt α.1 (P.label d) at hd
    rw [hd, min_truncExt_of_lt hγα]
  obtain ⟨⟨Ds, labels, bounds, lawful⟩, hDs, hup, hcap⟩ :=
    exists_stage_extends_capped hD q.respects (selfVis_ofOrd_add_nat ν (n + 1)) hγβ hag
  dsimp only at hDs
  subst Ds
  let u : S β.1 (n + 1) := ⟨q.scheme, labels, bounds, lawful⟩
  obtain ⟨y, hy, s, hs, he, hscap⟩ := hFC t P hP u hup γ (bot_lt_ofOrd _) hγβ
  refine ⟨y, hy, reduceType α.2 hαβ s,
    congrArg (Option.map (reduceType α.2 hαβ)) hs, he, ?_⟩
  intro d
  change min (truncExt α.1 (s.label d)) (ofOrd ν) = _
  rw [min_truncExt_of_lt (ofOrd_lt_ofOrd.mpr hν)]
  apply GradeTailRestoration.cap_below (M := γ) _ hδγ
  rw [hscap d]
  exact hcap (SemScheme.castCell he d)

/-- Reflection from sufficiently high literal reducts, without stabilizing donor labels. -/
theorem of_cofinal_reducts {R : KnightRealization α M}
    (hcof : ∀ ν : Ordinal.{0}, ν < α.1 →
      ∃ (β : LimitStage) (hβα : β ≤ α), ν < β.1 ∧ FiniteCutReceiving (R.reduct hβα)) :
    FiniteCutReceiving R := by
  intro n t p hp q hqp δ hδ hδα
  obtain ⟨ν, rfl, hν⟩ : ∃ ν : Ordinal.{0}, δ = ofOrd ν ∧ ν < α.1 := by
    rcases ExtOrd.cases δ with rfl | rfl | ⟨ν, rfl⟩
    · exact False.elim (lt_irrefl _ hδ)
    · exact False.elim ((not_lt_of_ge le_top) hδα)
    · exact ⟨ν, rfl, ofOrd_lt_ofOrd.mp hδα⟩
  obtain ⟨β, hβα, hνβ, hFC⟩ := hcof ν hν
  have hpβ : (R.reduct hβα).eval t = some (reduceType β.2 hβα p) :=
    congrArg (Option.map (reduceType β.2 hβα)) hp
  have hqβ : IsCoface (reduceType β.2 hβα p) (reduceType β.2 hβα q) :=
    (typeMap_reduceType_comm β.2 hβα Fin.castSuccEmb q).trans
      (congrArg (Option.map (reduceType β.2 hβα)) hqp)
  obtain ⟨y, hy, s, hs, he, hcap⟩ := hFC t _ hpβ _ hqβ (ofOrd ν)
    (bot_lt_ofOrd _) (ofOrd_lt_ofOrd.mpr hνβ)
  obtain ⟨s', hs', rfl⟩ := Option.map_eq_some_iff.mp hs
  change s'.scheme = q.scheme at he
  refine ⟨y, hy, s', hs', he, ?_⟩
  intro d
  have hc := hcap d
  change min (truncExt β.1 (s'.label d)) (ofOrd ν) =
    min (truncExt β.1 (q.label (SemScheme.castCell he d))) (ofOrd ν) at hc
  exact (min_truncExt_eq_iff (ofOrd_le_ofOrd.mpr hνβ.le)).mp hc

end VaughtConjecture.Knight.FiniteCutReceiving

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.OneBlockComparison
section _Consolidated_003

/-! # Logical comparison from one-block receiving

A common labelled chart at `blockStage (ω * η)` gives back-and-forth equivalence
through `η`, and hence agreement on sentences of quantifier rank at most `η`.
A finite cover costs one block per added point. No terminal classification,
stopping-rank boundedness, or descriptive thinness result is used here.

The old `OneBlockReadback` module reexports this API together with its historical
rank applications. All moved theorem statements and proofs are unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower FirstOrder Language Structure KnightRealization Cardinal

universe w u v u'

/-! ## Common charts: reduction and symmetry -/

theorem HasCommonChart.reduct {α β : LimitStage} (h : β ≤ α) {M N : Type w}
    {R : KnightRealization α M} {R' : KnightRealization α N} {n : ℕ} {a : Fin n → M}
    {b : Fin n → N} (hc : HasCommonChart R R' a b) :
    HasCommonChart (R.reduct h) (R'.reduct h) a b := by
  obtain ⟨m, ta, tb, σ, p, hta, htb, ha, hb⟩ := hc
  refine ⟨m, ta, tb, σ, reduceType β.2 h p, ?_, ?_, ha, hb⟩
  · rw [Realization.reduct_eval, hta]; rfl
  · rw [Realization.reduct_eval, htb]; rfl

theorem HasCommonChart.symm {α : LimitStage} {M N : Type w} {R : KnightRealization α M}
    {R' : KnightRealization α N} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (hc : HasCommonChart R R' a b) : HasCommonChart R' R b a := by
  obtain ⟨m, ta, tb, σ, p, hta, htb, ha, hb⟩ := hc
  exact ⟨m, tb, ta, σ, p, htb, hta, hb, ha⟩

/-! ## Extending an embedding of coordinates by one coordinate -/

/-- A one-coordinate extension of a coordinate embedding, transported to a tuple, is the
one-point extension of the transported tuple. -/
theorem snoc_trans {M : Type w} {n m : ℕ} (f : Fin n ↪ Fin m) (c : Fin m) (hc : c ∉ Set.range f)
    (u : Fin m ↪ M) :
    (snoc f c hc).trans u =
      snoc (f.trans u) (u c) (by rintro ⟨i, hi⟩; exact hc ⟨i, u.injective hi⟩) := by
  ext i
  induction i using Fin.lastCases with
  | last => simp [Function.Embedding.trans_apply]
  | cast j => simp [Function.Embedding.trans_apply]

/-! ## The multi-point transfer: one block per point -/

/-- **Transfer of a labelled cover, one block per point.**  At `blockStage (β + r)`, with a
labelled tuple `u` of type `Q` whose coordinate face `f` is labelled `p` and matched by `tb` on
the other side, `r` applications of OBR along a saturated visible chain of `Q`'s plan produce a
tuple `ub` over `tb` whose reduction to `blockStage β` is that of `Q`. -/
theorem transfer_of_obr (h : OneBlockReadback.{w}) (β : Ordinal.{0}) (r : ℕ) :
    ∀ {M N : Type w} (W : KnightRealization (blockStage (β + r)) M)
      (W' : KnightRealization (blockStage (β + r)) N), W.IsModel → W'.IsModel →
      ∀ {n m : ℕ} (u : Fin m ↪ M) (Q : S (blockStage (β + r)).1 m), W.eval u = some Q →
        ∀ (f : Fin n ↪ Fin m), n + r = m →
          ∀ (tb : Fin n ↪ N) (p : S (blockStage (β + r)).1 n),
            W.eval (f.trans u) = some p → W'.eval tb = some p →
            ∃ (ub : Fin m ↪ N) (Q' : S (blockStage (β + r)).1 m), f.trans ub = tb ∧
              W'.eval ub = some Q' ∧
              reduceType (blockStage β).2 (blockStage_mono le_self_add) Q' =
                reduceType (blockStage β).2 (blockStage_mono le_self_add) Q := by
  induction r with
  | zero =>
    intro M N W W' hW hW' n m u Q hu f hcard tb p hta htb
    subst hcard
    have hbij : Function.Bijective f := Finite.injective_iff_bijective.mp f.injective
    let e : Fin n ≃ Fin (n + 0) := Equiv.ofBijective f hbij
    let g : Fin (n + 0) ↪ Fin n := e.symm.toEmbedding
    have hfg : f.trans g = Function.Embedding.refl _ :=
      Function.Embedding.ext fun i => e.symm_apply_apply i
    have hgf : g.trans f = Function.Embedding.refl _ :=
      Function.Embedding.ext fun i => e.apply_symm_apply i
    refine ⟨g.trans tb, Q, ?_, ?_, rfl⟩
    · rw [← Function.Embedding.trans_assoc, hfg, Function.Embedding.refl_trans]
    · have h1 := hW'.consistent tb p g htb
      have h2 : typeMap f Q = some p := by
        have := hW.consistent u Q f hu
        rw [hta] at this
        exact this.symm
      rw [h1]
      change typeMap g p = some Q
      rw [typeMap_trans g f Q p h2, hgf, typeMap_refl]
  | succ r ih =>
    intro M N W W' hW hW' n m u Q hu f hcard tb p hta htb
    -- the visible face of `f` and a one-coordinate visible superface
    have hp : typeMap f Q = some p := by
      have := hW.consistent u Q f hu
      rw [hta] at this
      exact this.symm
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
        | cast j =>
          rw [snoc_apply_castSucc]
          exact hsub.subset (Finset.mem_image_of_mem f (Finset.mem_univ j))
      · rw [hcardC, hcardF, Finset.card_image_of_injective _ (snoc f c hcf).injective,
          Finset.card_univ, Fintype.card_fin]
    have hvis' : (typeMap (snoc f c hcf) Q).isSome :=
      (typeMap_isSome_iff _ Q).mpr (himage ▸ hC)
    obtain ⟨p', hp'⟩ := Option.isSome_iff_exists.mp hvis'
    have hc' : u c ∉ Set.range (f.trans u) := by
      rintro ⟨i, hi⟩
      exact hcf ⟨i, u.injective hi⟩
    have hta' : W.eval (snoc (f.trans u) (u c) hc') = some p' := by
      rw [← snoc_trans f c hcf u]
      have := hW.consistent u Q (snoc f c hcf) hu
      rw [this]
      exact hp'
    -- OBR at block `β + r`
    have hδ : blockStage (β + ↑(r + 1)) = blockStage (β + ↑r + 1) := by
      rw [Nat.cast_succ, add_assoc]
    have hγ : blockStage (β + ↑r) ≤ blockStage (β + ↑(r + 1)) :=
      blockStage_mono (by rw [Nat.cast_succ, ← add_assoc]; exact le_self_add)
    obtain ⟨y', hy', q', hq', hred⟩ :=
      h.at (β + ↑r) hδ hγ W W' hW hW' (f.trans u) tb p hta htb (u c) hc' p' hta'
    -- reduce one block and apply the induction hypothesis
    have hu₁ : (W.reduct hγ).eval u = some (reduceType (blockStage (β + ↑r)).2 hγ Q) := by
      rw [Realization.reduct_eval, hu]; rfl
    have hta₁ : (W.reduct hγ).eval ((snoc f c hcf).trans u) =
        some (reduceType (blockStage (β + ↑r)).2 hγ p') := by
      rw [snoc_trans, Realization.reduct_eval, hta']; rfl
    have htb₁ : (W'.reduct hγ).eval (snoc tb y' hy') =
        some (reduceType (blockStage (β + ↑r)).2 hγ p') := by
      rw [Realization.reduct_eval, hq', ← hred]; rfl
    obtain ⟨ub, Q₁', hfub, hub, hred₁⟩ := ih (W.reduct hγ) (W'.reduct hγ) (hW.reduct hγ)
      (hW'.reduct hγ) u _ hu₁ (snoc f c hcf) (by omega) (snoc tb y' hy') _ hta₁ htb₁
    rw [Realization.reduct_eval] at hub
    obtain ⟨Q', hQ', hQ'red⟩ := Option.map_eq_some_iff.mp hub
    have hQ'red' : reduceType (blockStage (β + ↑r)).2 hγ Q' = Q₁' := hQ'red
    refine ⟨ub, Q', ?_, hQ', ?_⟩
    · have hf : f = Fin.castSuccEmb.trans (snoc f c hcf) := (castSuccEmb_trans_snoc f c hcf).symm
      rw [hf, Function.Embedding.trans_assoc, hfub, castSuccEmb_trans_snoc]
    · have e1 : reduceType (blockStage β).2 (blockStage_mono le_self_add) Q' =
          reduceType (blockStage β).2 (blockStage_mono le_self_add)
            (reduceType (blockStage (β + ↑r)).2 hγ Q') :=
        (reduceType_trans _ _ _ _ Q').symm
      have e2 : reduceType (blockStage β).2 (blockStage_mono le_self_add) Q =
          reduceType (blockStage β).2 (blockStage_mono le_self_add)
            (reduceType (blockStage (β + ↑r)).2 hγ Q) :=
        (reduceType_trans _ _ _ _ Q).symm
      rw [e1, e2, hQ'red']
      exact hred₁

/-! ## Back-and-forth equivalence with the `ω · η` budget -/

/-- **The forth step at depth `η + 1`**: from a common chart at `blockStage (ω · (η + 1))`, an
arbitrary carrier element is included through a labelled cover, transferred one block per point
down to `blockStage (ω · η)`, where the induction hypothesis applies. -/
theorem forth_of_obr (h : OneBlockReadback.{w}) (η : Ordinal.{0})
    (ih : ∀ {M N : Type w} (W : KnightRealization (blockStage (Ordinal.omega0 * η)) M)
      (W' : KnightRealization (blockStage (Ordinal.omega0 * η)) N), W.IsModel → W'.IsModel →
      ∀ {n : ℕ} {a : Fin n → M} {b : Fin n → N}, HasCommonChart W W' a b →
        @BFEquiv knightLang M (structureOf (W.reduct (omegaStage_le _))) N
          (structureOf (W'.reduct (omegaStage_le _))) η n a b)
    {M N : Type w} (W : KnightRealization (blockStage (Ordinal.omega0 * (η + 1))) M)
    (W' : KnightRealization (blockStage (Ordinal.omega0 * (η + 1))) N) (hW : W.IsModel)
    (hW' : W'.IsModel) {n : ℕ} {a : Fin n → M} {b : Fin n → N} (hcc : HasCommonChart W W' a b)
    (m : M) :
    ∃ m' : N, @BFEquiv knightLang M (structureOf (W.reduct (omegaStage_le _))) N
      (structureOf (W'.reduct (omegaStage_le _))) η (n + 1)
      (Fin.snoc (α := fun _ => M) a m) (Fin.snoc (α := fun _ => N) b m') := by
  have h₁ : blockStage (Ordinal.omega0 * η) ≤ blockStage (Ordinal.omega0 * (η + 1)) :=
    blockStage_mono (mul_le_mul_right le_self_add _)
  -- a common chart at `blockStage (ω · η)` for the extended pair gives the conclusion
  have key : ∀ (m' : N), HasCommonChart (W.reduct h₁) (W'.reduct h₁)
      (Fin.snoc (α := fun _ => M) a m) (Fin.snoc (α := fun _ => N) b m') →
      @BFEquiv knightLang M (structureOf (W.reduct (omegaStage_le _))) N
        (structureOf (W'.reduct (omegaStage_le _))) η (n + 1)
        (Fin.snoc (α := fun _ => M) a m) (Fin.snoc (α := fun _ => N) b m') := by
    intro m' hc
    have := ih (W.reduct h₁) (W'.reduct h₁) (hW.reduct h₁) (hW'.reduct h₁) hc
    rwa [Realization.reduct_reduct, Realization.reduct_reduct] at this
  obtain ⟨k, ta, tb, σ, p, hta, htb, ha, hb⟩ := hcc
  by_cases hmem : m ∈ Set.range ta
  · -- a repeated point of the container
    obtain ⟨j₀, hj₀⟩ := hmem
    refine ⟨tb j₀, key (tb j₀) ?_⟩
    refine (HasCommonChart.reduct h₁ ⟨k, ta, tb, Fin.snoc (α := fun _ => Fin k) σ j₀, p, hta, htb,
      ?_, ?_⟩)
    · funext i
      induction i using Fin.lastCases with
      | last => simp [hj₀]
      | cast j => simp [← ha]
    · funext i
      induction i using Fin.lastCases with
      | last => simp
      | cast j => simp [← hb]
  · -- a fresh point: cover it, transfer the cover one block per point
    obtain ⟨k', s, hs, hsome⟩ := hW.covering (snoc ta m hmem)
    obtain ⟨P, hP⟩ := Option.isSome_iff_exists.mp hsome
    have hseg : (initSeg k k').trans s = ta := initSeg_trans_of_castAdd hmem hs
    set δ₂ : LimitStage := blockStage (Ordinal.omega0 * η + ↑(k' + 1)) with hδ₂
    have h₂ : δ₂ ≤ blockStage (Ordinal.omega0 * (η + 1)) :=
      blockStage_mono (by rw [mul_add_one]; gcongr; exact (Ordinal.natCast_lt_omega0 _).le)
    have hu₂ : (W.reduct h₂).eval s = some (reduceType δ₂.2 h₂ P) := by
      rw [Realization.reduct_eval, hP]; rfl
    have hta₂ : (W.reduct h₂).eval ((initSeg k k').trans s) = some (reduceType δ₂.2 h₂ p) := by
      rw [hseg, Realization.reduct_eval, hta]; rfl
    have htb₂ : (W'.reduct h₂).eval tb = some (reduceType δ₂.2 h₂ p) := by
      rw [Realization.reduct_eval, htb]; rfl
    obtain ⟨ub, Q', hfub, hub, hred⟩ := transfer_of_obr h (Ordinal.omega0 * η) (k' + 1)
      (W.reduct h₂) (W'.reduct h₂) (hW.reduct h₂) (hW'.reduct h₂) s _ hu₂ (initSeg k k')
      (by omega) tb _ hta₂ htb₂
    have h₃ : blockStage (Ordinal.omega0 * η) ≤ δ₂ := blockStage_mono le_self_add
    refine ⟨ub (newPos k k'), key _ ?_⟩
    have hcomp : (W.reduct h₂).reduct h₃ = W.reduct h₁ := Realization.reduct_reduct _ _ W
    have hcomp' : (W'.reduct h₂).reduct h₃ = W'.reduct h₁ := Realization.reduct_reduct _ _ W'
    rw [← hcomp, ← hcomp']
    refine ⟨k + 1 + k', s, ub, Fin.snoc (α := fun _ => Fin (k + 1 + k'))
      (fun i => initSeg k k' (σ i)) (newPos k k'),
      reduceType (blockStage (Ordinal.omega0 * η)).2 h₃ (reduceType δ₂.2 h₂ P), ?_, ?_, ?_, ?_⟩
    · rw [Realization.reduct_eval, hu₂]; rfl
    · rw [Realization.reduct_eval, hub, ← hred]; rfl
    · funext i
      induction i using Fin.lastCases with
      | last =>
        have := congrArg (fun t : Fin (k + 1) ↪ M => t (Fin.last k)) hs
        simp only [Function.Embedding.trans_apply, snoc_apply_last] at this
        simpa [newPos] using this
      | cast j =>
        have := congrArg (fun t : Fin k ↪ M => t (σ j)) hseg
        simp only [Function.Embedding.trans_apply] at this
        simp [this, ← ha]
    · funext i
      induction i using Fin.lastCases with
      | last => simp
      | cast j =>
        have := congrArg (fun t : Fin k ↪ N => t (σ j)) hfub
        simp only [Function.Embedding.trans_apply] at this
        simp [this, ← hb]

/-- **Back-and-forth equivalence from OBR with the `ω · η` budget**: a common chart at
`blockStage (ω · η)` gives back-and-forth equivalence through `η` in Knight's language on the
`ω`-reducts. -/
theorem bfEquiv_of_obr (h : OneBlockReadback.{w}) (η : Ordinal.{0}) :
    ∀ {M N : Type w} (W : KnightRealization (blockStage (Ordinal.omega0 * η)) M)
      (W' : KnightRealization (blockStage (Ordinal.omega0 * η)) N), W.IsModel → W'.IsModel →
      ∀ {n : ℕ} {a : Fin n → M} {b : Fin n → N}, HasCommonChart W W' a b →
        @BFEquiv knightLang M (structureOf (W.reduct (omegaStage_le _))) N
          (structureOf (W'.reduct (omegaStage_le _))) η n a b := by
  induction η using Ordinal.limitRecOn with
  | zero =>
    intro M N W W' hW hW' n a b hcc
    let _ : knightLang.Structure M := structureOf (W.reduct (omegaStage_le _))
    let _ : knightLang.Structure N := structureOf (W'.reduct (omegaStage_le _))
    rw [BFEquiv.zero]
    exact sameAtomicType_of_commonChart (hW.consistent_reduct _) (hW'.consistent_reduct _)
      (hcc.reduct _)
  | add_one η ih =>
    intro M N W W' hW hW' n a b hcc
    have h₁ : blockStage (Ordinal.omega0 * η) ≤ blockStage (Ordinal.omega0 * (η + 1)) :=
      blockStage_mono (mul_le_mul_right le_self_add _)
    have hlow : @BFEquiv knightLang M (structureOf (W.reduct (omegaStage_le _))) N
        (structureOf (W'.reduct (omegaStage_le _))) η n a b := by
      have := ih (W.reduct h₁) (W'.reduct h₁) (hW.reduct h₁) (hW'.reduct h₁) (hcc.reduct h₁)
      rwa [Realization.reduct_reduct, Realization.reduct_reduct] at this
    let _ : knightLang.Structure M := structureOf (W.reduct (omegaStage_le _))
    let _ : knightLang.Structure N := structureOf (W'.reduct (omegaStage_le _))
    have hs := BFEquiv.succ (L := knightLang) (M := M) (N := N) η a b
    rw [Order.succ_eq_add_one] at hs
    refine hs.mpr ⟨hlow, fun m => forth_of_obr h η ih W W' hW hW' hcc m, fun m' => ?_⟩
    obtain ⟨m, hm⟩ := forth_of_obr h η ih W' W hW' hW hcc.symm m'
    exact ⟨m, hm.symm⟩
  | limit η hlim ih =>
    intro M N W W' hW hW' n a b hcc
    let _ : knightLang.Structure M := structureOf (W.reduct (omegaStage_le _))
    let _ : knightLang.Structure N := structureOf (W'.reduct (omegaStage_le _))
    rw [BFEquiv.limit η hlim]
    intro β hβ
    have h₁ : blockStage (Ordinal.omega0 * β) ≤ blockStage (Ordinal.omega0 * η) :=
      blockStage_mono (mul_le_mul_right hβ.le _)
    have := ih β hβ (W.reduct h₁) (W'.reduct h₁) (hW.reduct h₁) (hW'.reduct h₁) (hcc.reduct h₁)
    rwa [Realization.reduct_reduct, Realization.reduct_reduct] at this

/-! ## Compatibility with the general formula-rank theorem -/

/-- The quantifier rank of an `L_{ω₁ω}` formula (countable branching) is a countable ordinal. -/
theorem qrank_lt_ord_aleph_one {L : Language.{u, v}} {γ : Type u'} :
    ∀ {n : ℕ} (φ : L.BoundedFormulaInf ℕ γ n), φ.qrank < (aleph 1).ord :=
  VaughtConjecture.qrank_lt_ord_aleph_one

/-! ## Sentence agreement -/

/-- **Models at `blockStage (ω · η)` agree on Knight's sentences of rank at most `η`**, on the
theory's structures of their `ω`-reducts: the empty tuples carry the same (unique) label. -/
theorem agree_sentence_of_obr (h : OneBlockReadback.{0}) {η : Ordinal.{0}} {M N : Type}
    (W : KnightRealization (blockStage (Ordinal.omega0 * η)) M)
    (W' : KnightRealization (blockStage (Ordinal.omega0 * η)) N) (hW : W.IsModel)
    (hW' : W'.IsModel) (φ : knightLang.Sentenceω) (hφ : φ.qrank ≤ η) :
    (@Sentenceω.Realize knightLang φ M (structureOf (W.reduct (omegaStage_le _))) ↔
      @Sentenceω.Realize knightLang φ N (structureOf (W'.reduct (omegaStage_le _)))) := by
  let instM : knightLang.Structure M := structureOf (W.reduct (omegaStage_le _))
  let instN : knightLang.Structure N := structureOf (W'.reduct (omegaStage_le _))
  -- the empty common chart
  obtain ⟨p, hp⟩ := exists_eval_empty_at hW
  obtain ⟨p', hp'⟩ := exists_eval_empty_at hW'
  have hcc : HasCommonChart W W' (Fin.elim0 : Fin 0 → M) (Fin.elim0 : Fin 0 → N) := by
    refine ⟨0, Function.Embedding.ofIsEmpty, Function.Embedding.ofIsEmpty, Fin.elim0, p, hp, ?_,
      funext fun i => i.elim0, funext fun i => i.elim0⟩
    rw [hp', Subsingleton.elim p' p]
  have hbf := bfEquiv_of_obr h η W W' hW hW' hcc
  have key := BFEquiv_implies_agreeQR η Fin.elim0 Fin.elim0 hbf (ι := ℕ)
    (φ.relabelFree (Empty.elim : Empty → Fin 0))
    (by rw [BoundedFormulaInf.qrank_relabelFree]; exact hφ)
  have eM : (Fin.elim0 : Fin 0 → M) ∘ (Empty.elim : Empty → Fin 0) = Empty.elim :=
    funext fun e => e.elim
  have eN : (Fin.elim0 : Fin 0 → N) ∘ (Empty.elim : Empty → Fin 0) = Empty.elim :=
    funext fun e => e.elim
  change BoundedFormulaInf.Realize (φ.relabelFree Empty.elim) Fin.elim0 Fin.elim0 ↔
    BoundedFormulaInf.Realize (φ.relabelFree Empty.elim) Fin.elim0 Fin.elim0 at key
  rw [BoundedFormulaInf.realize_relabelFree, BoundedFormulaInf.realize_relabelFree, eM, eN] at key
  exact key

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ExpansionDomain
section _Consolidated_004

/-! # Expansion domains: countable fixed-stage exceptions without stopping ranks

`domain ξ` is the set of counted isomorphism classes admitting a model expansion to block
`ξ`.  It is defined by expansion **existence**, not by the stopping rank, and the three facts
below use no stopping rank, no termination theorem, and no canonical stopping expansion:

* **Successor losses are countable** (`loss_countable`): any expansion witnessing membership
  in `domain ξ` of a class outside `domain (ξ + 1)` is terminal, so the loss lies in the image
  of the terminal classes at block `ξ` (`loss_subset_range`), countable by the supplied
  terminal-fibre countability.  No canonical or unique expansion is chosen.
* **No loss at a countable limit** (`iInter_subset_domain`): the countable-limit expansion
  theorem `exists_model_at_limit_of_forall_lt`.
* **Fixed-stage complements are countable** (`compl_countable`): the generic
  `CountableLoss.compl_countable_of_loss`.

With the one-block readback hypothesis, classes in `domain (ω · η)` agree on every sentence of
quantifier rank at most `η` (`realizes_iff_of_mem_domain`), so every sentence has a countable
truth side (`sentence_split_countable`).  Terminal countability and receiving are explicit
hypotheses here; `ExpansionDomainThinness` discharges them.  The existing rank filtration is
untouched: under termination, `domain ξ = {q | ξ ≤ knightNatStopRank q}`, but that
identification is not used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.ExpansionDomain

open TypeTower FirstOrder Language KnightRealization Cardinal StoppingRankFiltration

/-- **The expansion domain at block `ξ`**: the counted classes admitting a model expansion
to `blockStage ξ` (up to isomorphism; on the counted carrier by normalization). -/
def domain (ξ : Ordinal.{0}) : Set Classes :=
  {q | Quotient.lift
    (fun R : KnightNatModel => R.atBlockZero.ProlongsToIn IsModelClass (blockStage_zero_le ξ))
    (fun _ _ h => propext (Realization.prolongsToIn_iff_of_iso
      (KnightNatModel.iso_atBlockZero (knightModelSetoid_r_iff.mp h)) _)) q}

theorem mem_domain_mk {ξ : Ordinal.{0}} (R : KnightNatModel) :
    Quotient.mk knightModelSetoid R ∈ domain ξ ↔
      R.atBlockZero.ProlongsToIn IsModelClass (blockStage_zero_le ξ) :=
  Iff.rfl

/-- Membership normalizes to an actual model on the counted carrier. -/
theorem exists_model_of_mem_domain {ξ : Ordinal.{0}} {R : KnightNatModel}
    (h : Quotient.mk knightModelSetoid R ∈ domain ξ) :
    ∃ W : KnightRealization (blockStage ξ) ℕ,
      W.IsModel ∧ W.reduct (blockStage_zero_le ξ) = R.atBlockZero :=
  (prolongsToIn_isModelClass_iff_on _ _).mp h

theorem mem_domain_of_model {ξ : Ordinal.{0}} {R : KnightNatModel}
    {W : KnightRealization (blockStage ξ) ℕ} (hW : W.IsModel)
    (hWr : W.reduct (blockStage_zero_le ξ) = R.atBlockZero) :
    Quotient.mk knightModelSetoid R ∈ domain ξ :=
  Realization.ProlongsToOnIn.prolongsToIn ⟨W, hW, hWr⟩

/-- Every class expands to block `0`. -/
theorem domain_zero : domain 0 = Set.univ := by
  ext q
  refine ⟨fun _ => trivial, fun _ => ?_⟩
  induction q using Quotient.inductionOn with
  | h R =>
    exact mem_domain_of_model (R := R) (R.2.reduct blockStage_zero_le_omegaStage)
      (Realization.reduct_refl _)

/-- **Expansion domains decrease**: an expansion to a higher block reduces to a lower one. -/
theorem domain_antitone : Antitone domain := by
  intro ξ η hξη q hq
  induction q using Quotient.inductionOn with
  | h R =>
    exact Realization.ProlongsToIn.mono isModelClass_reduct (blockStage_mono hξη) hq

/-! ## Successor losses -/

/-- A class lost at the next block is the class of a terminal model at this block. -/
theorem loss_subset_range (ξ : Ordinal.{0}) :
    domain ξ \ domain (ξ + 1) ⊆ Set.range (terminalToClass ξ) := by
  rintro q ⟨hq, hq'⟩
  induction q using Quotient.inductionOn with
  | h R =>
    obtain ⟨W, hWm, hWr⟩ := exists_model_of_mem_domain hq
    have hterm : W.NoProlongationToIn IsModelClass (blockStage_le_succ ξ) := by
      intro hprol
      obtain ⟨V, hVm, hVr⟩ :=
        (prolongsToIn_isModelClass_iff_on W (blockStage_le_succ ξ)).mp hprol
      refine hq' (mem_domain_of_model hVm ?_)
      rw [← Realization.reduct_reduct (blockStage_zero_le ξ) (blockStage_le_succ ξ) V, hVr,
        hWr]
    refine ⟨Quotient.mk _ ⟨W, hWm, hterm⟩, ?_⟩
    change Quotient.mk knightModelSetoid (TerminalModel.toNatModel ⟨W, hWm, hterm⟩) =
      Quotient.mk knightModelSetoid R
    congr 1
    apply Subtype.ext
    change liftBlockZero (W.reduct (blockStage_zero_le ξ)) = R.1
    rw [hWr]
    exact liftBlockZero_reduct R.1

/-- **Successor losses are countable**, given countable terminal fibres. -/
theorem loss_countable (hct : CountableTerminalFibres) {ξ : Ordinal.{0}}
    (hξ : ξ < (aleph 1).ord) : (domain ξ \ domain (ξ + 1)).Countable :=
  have : Countable (TerminalClass ξ) := Cardinal.mk_le_aleph0_iff.mp (hct ξ hξ)
  (Set.countable_range _).mono (loss_subset_range ξ)

/-! ## Limits -/

/-- **No loss at a countable limit**: the countable-limit expansion theorem. -/
theorem iInter_subset_domain {l : Ordinal.{0}} (hl : Order.IsSuccLimit l)
    (hlω : l < (aleph 1).ord) : (⋂ ξ < l, domain ξ) ⊆ domain l := by
  intro q hq
  induction q using Quotient.inductionOn with
  | h R =>
    obtain ⟨W, hWm, hWr⟩ := exists_model_at_limit_of_forall_lt hl hlω (R := R.atBlockZero)
      fun ξ hξ => exists_model_of_mem_domain (Set.mem_iInter₂.mp hq ξ hξ)
    exact mem_domain_of_model hWm hWr

/-- **Full limit continuity**: at a countable limit the domain is the intersection of the
earlier domains (decreasingness gives one inclusion, limit expansion the other). -/
theorem domain_limit_eq {l : Ordinal.{0}} (hl : Order.IsSuccLimit l)
    (hlω : l < (aleph 1).ord) : domain l = ⋂ ξ < l, domain ξ :=
  Set.Subset.antisymm (Set.subset_iInter₂ fun _ hξ => domain_antitone hξ.le)
    (iInter_subset_domain hl hlω)

/-- **Fixed-stage complements are countable.** -/
theorem compl_countable (hct : CountableTerminalFibres) {β : Ordinal.{0}}
    (hβ : β < (aleph 1).ord) : (domain β)ᶜ.Countable :=
  CountableLoss.compl_countable_of_loss domain domain_zero
    (fun _ hξ => loss_countable hct hξ) (fun _ hl hlω => iInter_subset_domain hl hlω) β hβ

/-! ## Fixed-stage comparison on a domain -/

theorem reduct_omegaStage_eq {ξ : Ordinal.{0}} {R : KnightNatModel}
    {W : KnightRealization (blockStage ξ) ℕ}
    (hWr : W.reduct (blockStage_zero_le ξ) = R.atBlockZero) :
    W.reduct (omegaStage_le _) = R.1 := by
  rw [← Realization.reduct_reduct omegaStage_le_blockStage_zero (blockStage_zero_le ξ) W, hWr]
  exact liftBlockZero_reduct R.1

/-- Classes in the domain at the comparison block agree on sentences of bounded rank. -/
theorem realizes_iff_of_mem_domain (hobr : OneBlockReadback.{0}) (φ : knightLang.Sentenceω)
    {η : Ordinal.{0}} (hφ : φ.qrank ≤ η) {q s : Classes}
    (hq : q ∈ domain (Ordinal.omega0 * η)) (hs : s ∈ domain (Ordinal.omega0 * η)) :
    realizes φ q ↔ realizes φ s := by
  revert hq hs
  refine Quotient.inductionOn₂ q s fun R S hq hs => ?_
  obtain ⟨W, hWm, hWr⟩ := exists_model_of_mem_domain hq
  obtain ⟨V, hVm, hVr⟩ := exists_model_of_mem_domain hs
  have h := agree_sentence_of_obr hobr W V hWm hVm φ hφ
  rw [reduct_omegaStage_eq hWr, reduct_omegaStage_eq hVr] at h
  exact h

/-- The comparison block of a sentence is countable (as in `SentenceMinimality.threshold_lt`). -/
theorem threshold_lt (φ : knightLang.Sentenceω) :
    Ordinal.omega0 * φ.qrank < (aleph 1).ord := by
  rw [Cardinal.lt_ord, Ordinal.card_mul, Ordinal.card_omega0]
  exact (mul_le_mul' le_rfl
    (Cardinal.lt_aleph_one_iff.mp (Cardinal.lt_ord.mp (qrank_lt_ord_aleph_one φ)))).trans_lt
    (by simpa only [aleph0_mul_aleph0] using aleph0_lt_aleph_one)

/-- **Rank-free sentence splits**: one truth side of every sentence is countable, from
countable terminal fibres and one-block readback alone. -/
theorem sentence_split_countable (hct : CountableTerminalFibres) (hobr : OneBlockReadback.{0})
    (φ : knightLang.Sentenceω) :
    ({q : Classes | realizes φ q} : Set Classes).Countable ∨
      ({q : Classes | ¬ realizes φ q} : Set Classes).Countable := by
  have hc := compl_countable hct (threshold_lt φ)
  by_cases h : ∃ q ∈ domain (Ordinal.omega0 * φ.qrank), realizes φ q
  · obtain ⟨q₀, hq₀, hr⟩ := h
    apply Or.inr
    apply hc.mono
    intro s hs hsd
    exact hs ((realizes_iff_of_mem_domain hobr φ le_rfl hsd hq₀).mpr hr)
  · apply Or.inl
    apply hc.mono
    intro q hq hqd
    exact h ⟨q, hqd, hq⟩

end VaughtConjecture.Knight.ExpansionDomain

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.ExpansionDomainLoss
section _Consolidated_005

/-! # Terminal models are precisely the successor losses

`ExpansionDomain.loss_subset_range` assigns a terminal model to a class lost at a
successor. The converse uses uniqueness of expansions: a later expansion of the
base class would, after same-carrier normalization, reduce to the given terminal
model. Neither direction requires global termination or a canonical stopping
expansion. In particular terminal models can supply nonempty losses independently
of the theorem counting terminal classes.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.ExpansionDomain

open TypeTower KnightRealization Cardinal StoppingRankFiltration

/-- The counted base of a terminal model reduces back to its block-zero reduct. -/
theorem terminal_atBlockZero {ξ : Ordinal.{0}} (W : TerminalModel ξ) :
    W.toNatModel.atBlockZero = W.1.reduct (blockStage_zero_le ξ) := by
  change (liftBlockZero (W.1.reduct (blockStage_zero_le ξ))).reduct
    blockStage_zero_le_omegaStage = _
  unfold liftBlockZero
  rw [Realization.reduct_reduct, Realization.reduct_refl]

/-- A terminal model's counted base is lost exactly at the next block. This is
the direction of the correspondence that uses injectivity of reduction. -/
theorem terminalModel_mem_loss {ξ : Ordinal.{0}} (W : TerminalModel ξ) :
    Quotient.mk knightModelSetoid W.toNatModel ∈ domain ξ \ domain (ξ + 1) := by
  refine ⟨mem_domain_of_model W.2.1 (terminal_atBlockZero W).symm, ?_⟩
  intro hnext
  obtain ⟨V, hV, hVr⟩ := exists_model_of_mem_domain hnext
  apply W.2.2
  apply Realization.ProlongsToOnIn.prolongsToIn
  refine ⟨V, hV, eq_of_reduct_eq_of_le ξ 0 zero_le _ _ (hV.reduct _) W.2.1 ?_⟩
  rw [Realization.reduct_reduct, hVr, terminal_atBlockZero W]

/-- Every terminal class maps into the corresponding successor loss. -/
theorem range_subset_loss (ξ : Ordinal.{0}) :
    Set.range (terminalToClass ξ) ⊆ domain ξ \ domain (ξ + 1) := by
  rintro q ⟨t, rfl⟩
  refine Quotient.inductionOn t fun W => ?_
  exact terminalModel_mem_loss W

/-- The successor loss equals the image of the terminal classes at that block.
No assertion that all classes eventually belong to such an image is needed. -/
theorem loss_eq_range (ξ : Ordinal.{0}) :
    domain ξ \ domain (ξ + 1) = Set.range (terminalToClass ξ) :=
  Set.Subset.antisymm (loss_subset_range ξ) (range_subset_loss ξ)

end VaughtConjecture.Knight.ExpansionDomain

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.OnePointRootedExtension
section _Consolidated_006

/-! # Literal one-point rooted transfer: interface, terminal dichotomy, iteration

## The request-local dichotomy (Lemma 5.5.1 + Prop. 7.3.3 reorganized)

The paper's two global cases — hollow/finite characteristic ⇒ requests transfer (Prop. 7.3.3);
non-hollow/infinite characteristic ⇒ the model prolongs (Lemma 5.5.1) — reorganized as one
request-local disjunction: every selected rooted one-point request is realized, or the source
prolongs to the next block.  At a terminal source the second disjunct is impossible, so every
request transfers.  The substantive direction (from a failed request, build the next-block
prolongation) is
the provisional `M⁺` construction, parked: it needs the faithful transitivity of `⇒`
(Lemma 2.3.14, blocked math).

## Iteration

`rootedExtensionOver_of_onePoint`: literal one-point rooted transfer iterates to the
finite-extension `RootedExtensionOver` (trivial admissibility): walk the plan of the target
from the face `image f` to the full face one coordinate at a time
(`IsPlan.exists_visible_card_succ_superface`), extending the enumeration by `snoc`; at the full
face the enumeration is a bijection and exact consistency reindexes the realization to `f`.
Admissibility is trivial: the paper's cutoff clauses are automatic on tail-core charts
(`FiniteCoreEnvelope`).  Hence KVC need only supply literal one-point transfer over the
selected root.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization

universe w

variable {α : LimitStage} {M : Type w}

/-- **Literal one-point rooted transfer** (Prop. 7.3.3's shape): over every evaluated tuple
containing the root, every admissible one-point extension of the realized label is realized
(the new point is the last coordinate). -/
def OnePointRootedExtensionOver (W : KnightRealization α M) {c : ℕ} (core : Fin c ↪ M)
    (Adm : RootedAdmissibility α) : Prop :=
  ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), (∃ e : Fin c ↪ Fin n, e.trans t = core) →
    W.eval t = some p →
    ∀ (P : S α.1 (n + 1)), typeMap Fin.castSuccEmb P = some p → Adm Fin.castSuccEmb p P →
      ∃ u : Fin (n + 1) ↪ M, Fin.castSuccEmb.trans u = t ∧ W.eval u = some P

/-- Finite-extension transfer specializes to one-point transfer. -/
theorem RootedExtensionOver.onePoint {W : KnightRealization α M} {c : ℕ} {core : Fin c ↪ M}
    {Adm : RootedAdmissibility α} (h : RootedExtensionOver W core Adm) :
    OnePointRootedExtensionOver W core Adm :=
  fun t p he ht P hP hadm => h t p he ht Fin.castSuccEmb P hP hadm

/-- **The request-local dichotomy at a block** (Lemma 5.5.1 + Prop. 7.3.3 merged): every
selected one-point request over the root is realized, or the source prolongs to the next
block within the models. -/
def OnePointTransferOrProlongation {ρ : Ordinal.{0}} (W : KnightRealization (blockStage ρ) M)
    {c : ℕ} (core : Fin c ↪ M) (Adm : RootedAdmissibility (blockStage ρ)) : Prop :=
  ∀ {n : ℕ} (t : Fin n ↪ M) (p : S (blockStage ρ).1 n), (∃ e : Fin c ↪ Fin n, e.trans t = core) →
    W.eval t = some p →
    ∀ (P : S (blockStage ρ).1 (n + 1)), typeMap Fin.castSuccEmb P = some p →
      Adm Fin.castSuccEmb p P →
      (∃ u : Fin (n + 1) ↪ M, Fin.castSuccEmb.trans u = t ∧ W.eval u = some P) ∨
        W.ProlongsToIn IsModelClass (blockStage_le_succ ρ)

/-- **At a terminal source every selected request transfers.** -/
theorem onePointRootedExtensionOver_of_noProlongation {ρ : Ordinal.{0}}
    {W : KnightRealization (blockStage ρ) M} {c : ℕ} {core : Fin c ↪ M}
    {Adm : RootedAdmissibility (blockStage ρ)} (h : OnePointTransferOrProlongation W core Adm)
    (hstop : W.NoProlongationToIn IsModelClass (blockStage_le_succ ρ)) :
    OnePointRootedExtensionOver W core Adm := by
  intro n t p he ht P hP hadm
  rcases h t p he ht P hP hadm with hreal | hpro
  · exact hreal
  · exact absurd hpro hstop

/-- The global dichotomy implies the request-local one: on the transfer branch every request
is realized; on the prolongation branch the second disjunct holds. -/
theorem onePointTransferOrProlongation_of_dichotomy {ρ : Ordinal.{0}}
    {W : KnightRealization (blockStage ρ) M} {c : ℕ} {core : Fin c ↪ M}
    {Adm : RootedAdmissibility (blockStage ρ)}
    (h : OnePointRootedExtensionOver W core Adm ∨
      W.ProlongsToIn IsModelClass (blockStage_le_succ ρ)) :
    OnePointTransferOrProlongation W core Adm := by
  intro n t p he ht P hP hadm
  rcases h with htr | hpro
  · exact Or.inl (htr t p he ht P hP hadm)
  · exact Or.inr hpro

/-! ### Iteration -/

open AmalgamationPlan

/-- The trivial admissibility predicate. -/
def AdmTop (α : LimitStage) : RootedAdmissibility α := fun _ _ _ => True

theorem image_snoc_univ {n N : ℕ} (e : Fin n ↪ Fin N) (x : Fin N) (hx : x ∉ Set.range e) :
    (Finset.univ : Finset (Fin (n + 1))).image (snoc e x hx) =
      insert x (Finset.univ.image e) := by
  ext y
  simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_insert]
  constructor
  · rintro ⟨i, rfl⟩
    rcases eq_or_ne i (Fin.last n) with rfl | h
    · left; exact snoc_apply_last e x hx
    · obtain ⟨j, rfl⟩ := Fin.exists_castSucc_eq.mpr h
      right; exact ⟨j, (snoc_apply_castSucc e x hx j).symm⟩
  · rintro (hy | ⟨j, rfl⟩)
    · exact ⟨Fin.last n, (snoc_apply_last e x hx).trans hy.symm⟩
    · exact ⟨j.castSucc, snoc_apply_castSucc e x hx j⟩

/-- The chain invariant at a visible face `B` of `P`: an enumeration `e` of `B` extending `f`
through `c`, and a realization of `P ↾ e` extending `t` through `c`. -/
structure FaceRealization (W : KnightRealization α M) {n N : ℕ} (t : Fin n ↪ M)
    (f : Fin n ↪ Fin N) (P : S α.1 N) (B : Finset (Fin N)) : Type w where
  k : ℕ
  e : Fin k ↪ Fin N
  image_e : Finset.univ.image e = B
  c : Fin n ↪ Fin k
  c_e : c.trans e = f
  u : Fin k ↪ M
  c_u : c.trans u = t
  hvis : Finset.univ.image e ∈ P.scheme.scheme.plan
  eval_u : W.eval u = some (P.restrictFace e hvis)

/-- The chain step: a visible superface with one more coordinate. -/
theorem FaceRealization.step {W : KnightRealization α M} {c₀ : ℕ} {core : Fin c₀ ↪ M}
    (hone : OnePointRootedExtensionOver W core (AdmTop α)) {n N : ℕ} {t : Fin n ↪ M}
    (hroot : ∃ e₀ : Fin c₀ ↪ Fin n, e₀.trans t = core) {f : Fin n ↪ Fin N} {P : S α.1 N}
    {B C : Finset (Fin N)} (R : FaceRealization W t f P B) (hC : C ∈ P.scheme.scheme.plan)
    (hBC : B ⊂ C) (hcard : C.card = B.card + 1) : Nonempty (FaceRealization W t f P C) := by
  classical
  obtain ⟨x, hxC, hxB⟩ := Finset.exists_of_ssubset hBC
  have hCeq : C = insert x B := by
    symm
    apply Finset.eq_of_subset_of_card_le
    · exact Finset.insert_subset hxC hBC.subset
    · rw [Finset.card_insert_of_notMem hxB, hcard]
  have hx : x ∉ Set.range R.e := by
    rintro ⟨i, hi⟩
    apply hxB
    rw [← R.image_e]
    exact Finset.mem_image.mpr ⟨i, Finset.mem_univ _, hi⟩
  let e' := snoc R.e x hx
  have himg : Finset.univ.image e' = C := by
    rw [image_snoc_univ, R.image_e, hCeq]
  have hvis' : Finset.univ.image e' ∈ P.scheme.scheme.plan := himg ▸ hC
  have hP' : typeMap e' P = some (P.restrictFace e' hvis') := typeMap_eq_some e' P hvis'
  have hstep : typeMap Fin.castSuccEmb (P.restrictFace e' hvis') =
      some (P.restrictFace R.e R.hvis) := by
    rw [typeMap_trans Fin.castSuccEmb e' P _ hP', castSuccEmb_trans_snoc]
    exact typeMap_eq_some R.e P R.hvis
  have hroot' : ∃ e₀ : Fin c₀ ↪ Fin R.k, e₀.trans R.u = core := by
    obtain ⟨e₀, he₀⟩ := hroot
    exact ⟨e₀.trans R.c, by rw [Function.Embedding.trans_assoc, R.c_u, he₀]⟩
  obtain ⟨u', hu'u, hu'P⟩ := hone R.u _ hroot' R.eval_u _ hstep trivial
  refine ⟨⟨R.k + 1, e', himg, R.c.trans Fin.castSuccEmb, ?_, u', ?_, hvis', hu'P⟩⟩
  · rw [Function.Embedding.trans_assoc, castSuccEmb_trans_snoc, R.c_e]
  · rw [Function.Embedding.trans_assoc, hu'u, R.c_u]

/-- A maximal realized face is full: every proper face admits a strict extension. -/
theorem FaceRealization.exists_full {α : LimitStage} {M : Type*}
    {W : KnightRealization α M} {c₀ : ℕ} {core : Fin c₀ ↪ M}
    (hone : OnePointRootedExtensionOver W core (AdmTop α)) {n N : ℕ} {t : Fin n ↪ M}
    (hroot : ∃ e₀ : Fin c₀ ↪ Fin n, e₀.trans t = core) {f : Fin n ↪ Fin N} {P : S α.1 N}
    {B : Finset (Fin N)} (hB : B ∈ P.scheme.scheme.plan)
    (R : FaceRealization W t f P B) : Nonempty (FaceRealization W t f P Finset.univ) := by
  classical
  let faces := Finset.univ.filter fun C : Finset (Fin N) =>
    C ∈ P.scheme.scheme.plan ∧ Nonempty (FaceRealization W t f P C)
  have hinit : B ∈ faces := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hB, ⟨R⟩⟩
  obtain ⟨C, hC, hmax⟩ := faces.exists_max_image Finset.card ⟨_, hinit⟩
  obtain ⟨hCvis, ⟨RC⟩⟩ := (Finset.mem_filter.mp hC).2
  by_cases hfull : C = Finset.univ
  · exact ⟨hfull ▸ RC⟩
  obtain ⟨D, hD, hCD, hcard⟩ :=
    P.scheme.scheme.isPlan.exists_visible_card_succ_superface hCvis hfull
  have hDmem : D ∈ faces := Finset.mem_filter.mpr
    ⟨Finset.mem_univ _, hD, RC.step hone hroot hD hCD hcard⟩
  have hle := hmax D hDmem
  omega

/-- Climb the plan to the full face. -/
theorem FaceRealization.exists_univ {W : KnightRealization α M} {c₀ : ℕ} {core : Fin c₀ ↪ M}
    (hone : OnePointRootedExtensionOver W core (AdmTop α)) {n N : ℕ} {t : Fin n ↪ M}
    (hroot : ∃ e₀ : Fin c₀ ↪ Fin n, e₀.trans t = core) {f : Fin n ↪ Fin N} {P : S α.1 N} :
    ∀ (m : ℕ) (B : Finset (Fin N)), B ∈ P.scheme.scheme.plan → N - B.card = m →
      FaceRealization W t f P B → Nonempty (FaceRealization W t f P Finset.univ) := by
  intro _ B hB _ R
  exact R.exists_full hone hroot hB

/-- **One-point rooted transfer iterates to finite-extension rooted transfer** (trivial
admissibility). -/
theorem rootedExtensionOver_of_onePoint {W : KnightRealization α M}
    (hcons : W.IsExactParentConsistent) {c₀ : ℕ} {core : Fin c₀ ↪ M}
    (hone : OnePointRootedExtensionOver W core (AdmTop α)) :
    RootedExtensionOver W core (AdmTop α) := by
  intro n t p hroot ht N f P hfP _
  -- the base face
  have hvis : Finset.univ.image f ∈ P.scheme.scheme.plan :=
    (typeMap_isSome_iff f P).mp (by rw [hfP]; rfl)
  have hp : P.restrictFace f hvis = p := by
    have := typeMap_eq_some f P hvis
    rw [hfP] at this
    exact (Option.some_injective _ this).symm
  let R₀ : FaceRealization W t f P (Finset.univ.image f) :=
    ⟨n, f, rfl, Function.Embedding.refl _, Function.Embedding.refl_trans _, t,
      Function.Embedding.refl_trans _, hvis, by rw [hp]; exact ht⟩
  obtain ⟨R⟩ :=
    R₀.exists_full hone hroot hvis
  -- the full face: `e` is a bijection
  have hsurj : Function.Surjective R.e := by
    intro y
    have hy : y ∈ Finset.univ.image R.e := by rw [R.image_e]; exact Finset.mem_univ y
    obtain ⟨i, -, hi⟩ := Finset.mem_image.mp hy
    exact ⟨i, hi⟩
  let eq : Fin R.k ≃ Fin N := R.e.equivOfSurjective hsurj
  let g : Fin N ↪ Fin R.k := eq.symm.toEmbedding
  have hge : g.trans R.e = Function.Embedding.refl _ :=
    Function.Embedding.ext fun y => eq.apply_symm_apply y
  have heg : R.e.trans g = Function.Embedding.refl _ :=
    Function.Embedding.ext fun i => eq.symm_apply_apply i
  refine ⟨g.trans R.u, ?_, ?_⟩
  · have hf : f.trans (g.trans R.u) = (R.c.trans R.e).trans (g.trans R.u) :=
      congrArg (fun h : Fin n ↪ Fin N => h.trans (g.trans R.u)) R.c_e.symm
    rw [hf, Function.Embedding.trans_assoc, ← Function.Embedding.trans_assoc R.e g R.u, heg,
      Function.Embedding.refl_trans, R.c_u]
  · rw [exactParent_typeMap hcons R.u _ g R.eval_u,
      typeMap_trans g R.e P _ (typeMap_eq_some R.e P R.hvis), hge, typeMap_refl]

end VaughtConjecture.Knight

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.EntailmentDomainCashout
section _Consolidated_007

/-! # The entailment-domain cash-out: Theorem 10.1.2's consumer

Proposition 7.3.3 realizes a requested one-point type `P` over a tuple `t` by building an
**entailment domain** `D*` over a context `ctx ⊇ t` (§§8–9) and showing (Lemma 10.1.1) that
every realized type with domain `D*` and the prescribed `−∞`-pattern projects literally to `P`
(Theorem 10.1.2).  Only the last step is consumed here.

The **one-request certificate** `EntailmentCertificate W t P` records: a realized context
tuple and its type; the extension domain `D*` bundled as a `SemScheme` extending the
context's domain; a respecting labelling `q'` of `D*` extending the context's labels; the
coordinate projection from the requested one-point type into the context's one-point
extension; and the Lemma 10.1.1 correctness statement — every coface of the context with
domain `D*` and the `−∞`-pattern of `q'` projects to `P`.
Clause (4)(a)(ii) of the model (`IsModel.bottomPattern`)
then realizes a coface of the context with domain `D*` and that pattern
(`BottomPatternFamily D* q'` fixes the domain as well as the pattern), correctness projects
its label to `P`, and exact consistency performs the projection on the realization
(`onePointOccurrence_of_entailmentCertificate`).

A certificate for every selected request is exactly literal one-point rooted transfer
(`onePointRootedExtensionOver_of_certificates`); the existing iteration upgrades it to
finite rooted transfer (`rootedExtensionOver_of_certificates`), and from there to the
selected common-chart step of the quotient-local terminal consumer
(`restrictedStepSupply_of_certificates`).  The construction of `D*` and the proof of its
correctness (§§8–9, Lemma 10.1.1) remain producer obligations: they are the certificate's
fields, never proved here.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization

universe w

variable {α : LimitStage} {M : Type w}

/-- **The one-request entailment certificate** (Theorem 10.1.2's input for one request): a
realized context containing the request tuple, an extension domain `D*` of the context with
a respecting labelling extending the context's labels, and the correctness statement that
every coface of the context with domain `D*` and that `−∞`-pattern projects to the requested
one-point type `P` along the coordinate projection. -/
structure EntailmentCertificate (W : KnightRealization α M) {n : ℕ} (t : Fin n ↪ M)
    (P : S α.1 (n + 1)) where
  /-- The arity of the context. -/
  m : ℕ
  /-- The context tuple. -/
  ctx : Fin m ↪ M
  /-- The realized type of the context. -/
  p₀ : S α.1 m
  /-- The context is realized. -/
  eval_ctx : W.eval ctx = some p₀
  /-- The request tuple sits inside the context. -/
  proj : Fin n ↪ Fin m
  /-- … at these coordinates. -/
  proj_ctx : proj.trans ctx = t
  /-- The entailment domain `D*`, as a domain with semantics on `m + 1` points. -/
  D : SemScheme (m + 1)
  /-- `D*` extends the context's domain: `D*⟨m,m⟩ = dom p₀`. -/
  extendsDomain : ExtendsDomain p₀ D
  /-- The prescribed labelling of `D*`. -/
  q' : Cell D.scheme → ExtOrd
  /-- It respects the semantics of `D*` (no stage bound). -/
  respects : RespectsSemantics D.rows q'
  /-- It extends the context's labels along the initial face. -/
  extends_label : ∀ d, q' (extendsDomain.cellOf d) = p₀.label d
  /-- **Lemma 10.1.1 (correctness)**: every coface of the context with domain `D*` and the
  `−∞`-pattern of `q'` projects literally to `P` (the paper's `s_y = p*`). -/
  correct : ∀ q : S α.1 (m + 1), q ∈ BottomPatternFamily D q' → IsCoface p₀ q →
    typeMap (onePointProj proj) q = some P

/-- **Theorem 10.1.2, consumed**: a certificate yields the requested occurrence — the
model's clause (4)(a)(ii) realizes a coface of the context with domain `D*` and the
prescribed pattern, correctness projects its label to `P`, and exact consistency projects
the realization. -/
theorem onePointOccurrence_of_entailmentCertificate {W : KnightRealization α M}
    (hW : W.IsModel) {n : ℕ} {t : Fin n ↪ M} {P : S α.1 (n + 1)}
    (C : EntailmentCertificate W t P) :
    ∃ u : Fin (n + 1) ↪ M, Fin.castSuccEmb.trans u = t ∧ W.eval u = some P := by
  obtain ⟨y, hy, q, hqU, hcof, hq⟩ :=
    hW.bottomPattern C.ctx C.p₀ C.eval_ctx C.D C.extendsDomain C.q' C.respects C.extends_label
  refine ⟨(onePointProj C.proj).trans (snoc C.ctx y hy), ?_, ?_⟩
  · ext i
    change snoc C.ctx y hy (onePointProj C.proj (Fin.castSucc i)) = t i
    rw [onePointProj_castSucc, snoc_apply_castSucc]
    exact congrArg (fun e : Fin n ↪ M => e i) C.proj_ctx
  · rw [exactParent_typeMap hW.consistent _ q _ hq]
    exact C.correct q hqU hcof

/-- **Certificates for every selected request = literal one-point rooted transfer**: the
producer obligation of the upper-bound route, request by request. -/
def EntailmentCertificateSupply (W : KnightRealization α M) {c : ℕ} (core : Fin c ↪ M)
    (Adm : RootedAdmissibility α) : Prop :=
  ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), (∃ e : Fin c ↪ Fin n, e.trans t = core) →
    W.eval t = some p →
    ∀ (P : S α.1 (n + 1)), typeMap Fin.castSuccEmb P = some p → Adm Fin.castSuccEmb p P →
      Nonempty (EntailmentCertificate W t P)

/-- Certificates give literal one-point rooted transfer. -/
theorem onePointRootedExtensionOver_of_certificates {W : KnightRealization α M}
    (hW : W.IsModel) {c : ℕ} {core : Fin c ↪ M} {Adm : RootedAdmissibility α}
    (h : EntailmentCertificateSupply W core Adm) : OnePointRootedExtensionOver W core Adm :=
  fun t p hroot ht P hP hadm =>
    (h t p hroot ht P hP hadm).elim fun C => onePointOccurrence_of_entailmentCertificate hW C

/-- Certificates give finite rooted transfer (trivial admissibility, by the one-point
iteration). -/
theorem rootedExtensionOver_of_certificates {W : KnightRealization α M} (hW : W.IsModel)
    {c : ℕ} {core : Fin c ↪ M} (h : EntailmentCertificateSupply W core (AdmTop α)) :
    RootedExtensionOver W core (AdmTop α) :=
  rootedExtensionOver_of_onePoint hW.consistent (onePointRootedExtensionOver_of_certificates hW h)

/-- Under trivial admissibility every realized rooted extension is admissible. -/
theorem realizedAdmissibleOver_admTop (W : KnightRealization α M) {c : ℕ} (core : Fin c ↪ M) :
    RealizedAdmissibleOver W core (AdmTop α) :=
  fun _ _ _ _ _ _ _ _ _ => trivial

/-- **The quotient-local terminal consumer from certificates**: certificate supplies over the
two selected cores give the selected common-chart step between two models. -/
theorem restrictedStepSupply_of_certificates {M₁ M₂ : Type w}
    {W₁ : KnightRealization α M₁} {W₂ : KnightRealization α M₂}
    (h₁ : W₁.IsModel) (h₂ : W₂.IsModel) {c : ℕ} (core₁ : Fin c ↪ M₁) (core₂ : Fin c ↪ M₂)
    (hc₁ : EntailmentCertificateSupply W₁ core₁ (AdmTop α))
    (hc₂ : EntailmentCertificateSupply W₂ core₂ (AdmTop α)) :
    RestrictedCommonChartStepSupply (A₁ := W₁) (A₂ := W₂) (ContainsCores core₁ core₂) :=
  restrictedStepSupply_of_rootedExtension h₁.consistent h₂.consistent h₁.covering h₂.covering
    (AdmTop α) core₁ core₂ (rootedExtensionOver_of_certificates h₁ hc₁)
    (rootedExtensionOver_of_certificates h₂ hc₂) (realizedAdmissibleOver_admTop W₁ core₁)
    (realizedAdmissibleOver_admTop W₂ core₂)

end VaughtConjecture.Knight

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.OneSidedTransfer
section _Consolidated_008

/-! # One-sided uniform transfer into one receiving realization

The transfer step of the uniform finite-cover comparison needs only the target side. A
consistent cap-receiving realization at block `β + 1` receives any finite legal donor over its
actual root, and the received cover reduces to block `β` exactly as the donor does. There is no
source model: the donor is a lawful stage type, and its face along `f` must be the target's
actual root type literally (`typeMap f Q = some p`), not merely up to a cap.

This is one direction of one back-and-forth step. It is not a back-and-forth equivalence and
does not give an isomorphism: comparison needs the step in both directions, and the two-model
wrappers in `UniformCoverComparisonCore` apply it once in each direction. It is not a new
receiving construction either; it is `finiteCoverReceiving_of_receiving` at the cutoff
`blockStage β`, read as an exact reduction. For models, the ordinary receiver still supplies
the receiving hypothesis. This module imports neither that receiver nor any modelhood endpoint.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization StageType Value ExtOrd

universe w

/-- **One-sided uniform transfer.**  Let `W'` at block `β + 1` be exactly parent-consistent and
satisfy finite-cut receiving. A lawful donor `Q` on `m` points whose face along `f` is the actual
root type `p` of `tb` in `W'` is received over `tb` literally: some cover `ub` extends `tb` and
reduces to block `β` exactly as `Q` does, whatever the size of the cover.

Only the target is used. The empty root (`n = 0`) needs no separate case. Repeated
coordinates never reach this lemma: the root is an embedding, and the forth step handles a
repeated point through the chart's selector, without transfer. One direction of one step does
not give back-and-forth equivalence. -/
theorem receive_donor_uniform (β : Ordinal.{0}) {N : Type w}
    {W' : KnightRealization (blockStage (β + 1)) N} (hcons : W'.IsExactParentConsistent)
    (hFC : FiniteCutReceiving W') {n m : ℕ} (Q : S (blockStage (β + 1)).1 m)
    (f : Fin n ↪ Fin m) (tb : Fin n ↪ N) (p : S (blockStage (β + 1)).1 n)
    (hp : typeMap f Q = some p) (htb : W'.eval tb = some p) :
    ∃ (ub : Fin m ↪ N) (Q' : S (blockStage (β + 1)).1 m), f.trans ub = tb ∧
      W'.eval ub = some Q' ∧
      reduceType (blockStage β).2 (blockStage_le_succ β) Q' =
        reduceType (blockStage β).2 (blockStage_le_succ β) Q := by
  have hlt : (blockStage β).1 < (blockStage (β + 1)).1 :=
    Subtype.coe_lt_coe.mpr (blockStage_strictMono (Order.lt_add_one_iff.mpr le_rfl))
  obtain ⟨ub, Q', hfub, hub, hs, hagree⟩ :=
    FiniteCoverReceiving.finiteCoverReceiving_of_receiving hcons hFC Q f tb p hp htb
      (ofOrd (blockStage β).1) (bot_lt_ofOrd _) (ofOrd_lt_ofOrd.mpr hlt)
  refine ⟨ub, Q', hfub, hub, ext_of_scheme_label hs fun d => ?_⟩
  change truncExt (blockStage β).1 (Q'.label d) =
    truncExt (blockStage β).1 (Q.label (SemScheme.castCell hs d))
  exact min_eq_min_iff_truncExt_eq.mp (hagree d)

end VaughtConjecture.Knight

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.RowReadback
section _Consolidated_009

/-!
# Lemma 10.1.1, finite fragment: readback from the pattern trigger, the cap, and one controller row

On the real objects: a domain `D` extending the base `p`, a prescribed labelling `q'`, and finite
reference data `R` over the cells of `D` (`Knight/RowCorrectness.lean`: cap at grade `N`, trigger,
block representatives, finite requests).  For every coface `q` of `p` with domain `D` and the
`⊥`-pattern of `q'`:

1. the pattern makes the trigger non-`⊥`;
2. availability from the cap — an old cell, so its label is pinned by `IsCoface.label_cellOf` —
   yields a controller `Ξ` at graded index `(univ, N)` with `q □ ≤ q Ξ`;
3. locality at `Ξ` gives a Def. 2.3.9 witness carrying the row of `Ξ` (correct by hypothesis) to
   `d ↦ min (q d) (q Ξ)`; the transported correctness
   (`FiniteReferenceData.Correct.transport_witness`) then reads back every requested finite
   label exactly: `q Θ = μ + i` (`ReadbackInputs.readback`).

No availability is applied at a requested cell and no same-grade "guard" is involved: full-grade
request cells are read through the controller's row.  No general transitivity of `⇒` is used; the
printed proof's chain of two transformations is replaced by one transported correctness and one
locality.  `ReadbackInputs` lists what the producer owes: the reference cells with their base
labels (Lemma 8.1.1's context enlargement), the existence of a controller at `(univ, N)`
(completeness of `D`), and correctness of every such controller's row (Def. 8.3.2's thinning).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType CellScheme Transform Value ExtOrd

variable {α : Ordinal.{0}} {m : ℕ}

/-! ## Label transport (local copies) -/

theorem IsCoface.label_cellOf {p : S α m} {q : S α (m + 1)} (h : IsCoface p q)
    (d : Cell p.scheme.scheme) : q.label (h.extendsDomain.cellOf d) = p.label d := by
  have hvis := h.extendsDomain.visible
  have hp : q.restrictFace Fin.castSuccEmb hvis = p :=
    Option.some.inj ((typeMap_eq_some _ q hvis).symm.trans h)
  rw [← StageType.label_castCell hp.symm d]
  rfl

/-! ## Rows as total functions on the cells -/

open Classical in
/-- The row of `Ξ`, extended by `⊥` off the lower set of `Ξ`. -/
noncomputable def SemScheme.rowOf (D : SemScheme (m + 1)) (Ξ : Cell D.scheme) :
    Cell D.scheme → ExtOrd :=
  fun d => if h : GradedLe (D.scheme.cell d) (D.scheme.cell Ξ) then D.rows.E Ξ ⟨d, h⟩ else ⊥

theorem SemScheme.rowOf_of_le (D : SemScheme (m + 1)) (Ξ : Cell D.scheme) {d : Cell D.scheme}
    (h : GradedLe (D.scheme.cell d) (D.scheme.cell Ξ)) : D.rowOf Ξ d = D.rows.E Ξ ⟨d, h⟩ := by
  unfold SemScheme.rowOf
  rw [dite_eq_left h]

/-- Every cell of grade `≤ N` lies below a cell at graded index `(univ, N)`. -/
theorem gradedLe_of_cell_eq_univ {D : SemScheme (m + 1)} {Ξ d : Cell D.scheme} {N : ℕ}
    (hΞ : D.scheme.cell Ξ = (Finset.univ, N)) (hd : D.scheme.grade d ≤ N) :
    GradedLe (D.scheme.cell d) (D.scheme.cell Ξ) := by
  rw [hΞ]
  exact ⟨Finset.subset_univ _, hd⟩

/-! ## The producer's inputs and the readback theorem -/

/-- **Readback inputs** for a domain `D` extending `p`, prescribed labelling `q'`, and reference
data `R`: the trigger is pattern-visible and non-`⊥` in `q'`; the cap is an old cell whose base
label dominates every requested value; each representative is an old cell whose base label is
`μ + j` with `j < N`, under the cap; requested blocks are limit parts; a controller at `(univ, N)`
exists; and every controller's row is correct. -/
structure ReadbackInputs {p : S α m} {D : SemScheme (m + 1)} (h : ExtendsDomain p D)
    (q' : Cell D.scheme → ExtOrd) (R : FiniteReferenceData (Cell D.scheme) D.scheme.grade) where
  trigger_grade_le_m : D.scheme.grade R.trigger ≤ m
  trigger_grade_le_N : D.scheme.grade R.trigger ≤ R.N
  trigger_pattern : q' R.trigger ≠ ⊥
  capBase : Cell p.scheme.scheme
  cap_eq : R.cap = h.cellOf capBase
  cap_dom : ∀ r ∈ R.requests, ofOrd (r.block + r.offset) < p.label capBase
  repBase : Ordinal.{0} → Cell p.scheme.scheme
  repOff : Ordinal.{0} → ℕ
  rep_eq : ∀ r ∈ R.requests, R.rep r.block = h.cellOf (repBase r.block)
  rep_label : ∀ r ∈ R.requests, p.label (repBase r.block) = ofOrd (r.block + repOff r.block)
  rep_off_lt : ∀ r ∈ R.requests, repOff r.block < R.N
  rep_le_cap : ∀ r ∈ R.requests, p.label (repBase r.block) ≤ p.label capBase
  block_limit : ∀ r ∈ R.requests, limitPart r.block = r.block
  controller_exists : ∃ Ξ : Cell D.scheme, D.scheme.cell Ξ = (Finset.univ, R.N)
  rows_correct : ∀ Ξ : Cell D.scheme, D.scheme.cell Ξ = (Finset.univ, R.N) →
    R.Correct (D.rowOf Ξ)

theorem min_ne_bot {a b : ExtOrd} (ha : a ≠ ⊥) (hb : b ≠ ⊥) : min a b ≠ ⊥ := by
  rcases le_total a b with h | h
  · rw [min_eq_left h]; exact ha
  · rw [min_eq_right h]; exact hb

/-- The block representative's replaced value is the requested value. -/
theorem extVisibilityReplace_rep {μ : Ordinal.{0}} {j i N : ℕ} (hμ : limitPart μ = μ)
    (hj : j < N) : extVisibilityReplace (ofOrd (μ + j)) N i = ofOrd (μ + i) := by
  rw [extVisibilityReplace_ofOrd]
  unfold visibilityReplace
  have hfp : finitePart (μ + j) = j := by
    conv_lhs => rw [← hμ]
    exact finitePart_limitPart_add_nat μ j
  rw [hfp, ite_eq_left hj]
  unfold ordinalReplace
  have hlp : limitPart (μ + j) = μ := by
    conv_lhs => rw [← hμ]
    rw [limitPart_limitPart_add_nat, hμ]
  rw [hlp]

/-- **Lemma 10.1.1, finite fragment.**  Every coface of `p` with domain `D` and the `⊥`-pattern
of `q'` reads back each requested finite label exactly. -/
theorem ReadbackInputs.readback {p : S α m} {D : SemScheme (m + 1)} {h : ExtendsDomain p D}
    {q' : Cell D.scheme → ExtOrd} {R : FiniteReferenceData (Cell D.scheme) D.scheme.grade}
    (I : ReadbackInputs h q' R) (q : S α (m + 1)) (hqD : q.scheme = D)
    (hpat : ∀ Θ : D.scheme.below (Finset.univ, m),
      q.label (SemScheme.castCell hqD.symm Θ.1) = ⊥ ↔ q' Θ.1 = ⊥)
    (hq : IsCoface p q) :
    ∀ r ∈ R.requests,
      q.label (SemScheme.castCell hqD.symm r.cell) = ofOrd (r.block + r.offset) := by
  obtain ⟨sch, lab, hb, hr⟩ := q
  dsimp only at hqD
  subst hqD
  intro r hrq
  rw [SemScheme.castCell_self]
  -- 1. the trigger fires
  have htrig : lab R.trigger ≠ ⊥ := by
    intro h0
    apply I.trigger_pattern
    have := (hpat ⟨R.trigger, ⟨Finset.subset_univ _, I.trigger_grade_le_m⟩⟩).mp
    rw [SemScheme.castCell_self] at this
    exact this h0
  -- known labels of the old reference cells
  have hcap : lab R.cap = p.label I.capBase := by
    rw [I.cap_eq]; exact hq.label_cellOf I.capBase
  have hrep : lab (R.rep r.block) = ofOrd (r.block + I.repOff r.block) := by
    rw [I.rep_eq r hrq]
    exact (hq.label_cellOf _).trans (I.rep_label r hrq)
  -- 2. availability from the cap: a controller `Ξ` with `lab cap ≤ lab Ξ`
  obtain ⟨Ξ₀, hΞ₀⟩ := I.controller_exists
  obtain ⟨Ξ, hΞ, hle⟩ := hr.availability R.cap Ξ₀
    (by rw [show sch.scheme.scope Ξ₀ = Finset.univ from congrArg Prod.fst hΞ₀]
        exact Finset.subset_univ _)
    (by rw [show sch.scheme.grade Ξ₀ = R.N from congrArg Prod.snd hΞ₀]; exact R.cap_grade)
  have hΞ' : sch.scheme.cell Ξ = (Finset.univ, R.N) := hΞ.trans hΞ₀
  -- 3. locality at `Ξ` transports the correct row of `Ξ`
  obtain ⟨g, σ, hanti, hsv, hbot, hmono, h5, hloc⟩ := hr.locality Ξ
  have hc0 : R.Correct (sch.rowOf Ξ) := I.rows_correct Ξ hΞ'
  have hc1 := hc0.transport_witness ⟨g, σ, hanti, hsv, hbot, hmono, h5⟩
  -- on every cell of grade `≤ N` the transported row is `min (lab d) (lab Ξ)`
  have hval : ∀ d : Cell sch.scheme, sch.scheme.grade d ≤ R.N →
      (TransformWitness.apply ⟨g, σ, hanti, hsv, hbot, hmono, h5⟩ sch.scheme.grade
        (sch.rowOf Ξ)) d = min (lab d) (lab Ξ) := by
    intro d hd
    have hdΞ := gradedLe_of_cell_eq_univ hΞ' hd
    show min (σ (sch.rowOf Ξ d)) (g (sch.scheme.grade d)) = min (lab d) (lab Ξ)
    rw [sch.rowOf_of_le Ξ hdΞ]
    exact (hloc ⟨d, hdΞ⟩).symm
  have hc2 : R.Correct (fun d => min (lab d) (lab Ξ)) :=
    hc1.congr (hval _ I.trigger_grade_le_N) (hval _ (by rw [R.cap_grade]))
      fun r' hr' => ⟨hval _ (R.req_grade_le r' hr'), hval _ (R.rep_grade_le r' hr')⟩
  -- the trigger of the transported row
  have hcapne : lab R.cap ≠ ⊥ := by
    rw [hcap]; exact ne_bot_of_gt (I.cap_dom r hrq)
  have hΞne : lab Ξ ≠ ⊥ := fun h0 => hcapne (le_bot_iff.mp (h0 ▸ hle))
  have heq := hc2 (min_ne_bot htrig hΞne) r hrq
  -- 4. evaluate the equation
  have hcapΞ : min (lab R.cap) (lab Ξ) = lab R.cap := min_eq_left hle
  have hrepΞ : min (lab (R.rep r.block)) (lab Ξ) = lab (R.rep r.block) :=
    min_eq_left (by
      rw [hrep, ← I.rep_label r hrq]
      exact (I.rep_le_cap r hrq).trans (hcap ▸ hle))
  dsimp only at heq
  rw [hcapΞ, hrepΞ, hrep,
    extVisibilityReplace_rep (I.block_limit r hrq) (I.rep_off_lt r hrq), hcap] at heq
  have hdom := I.cap_dom r hrq
  have hcΞ : p.label I.capBase ≤ lab Ξ := hcap ▸ hle
  rw [min_eq_left hdom.le, min_assoc, min_eq_right hcΞ] at heq
  rcases le_total (lab r.cell) (p.label I.capBase) with hΘ | hΘ
  · rwa [min_eq_left hΘ] at heq
  · rw [min_eq_right hΘ] at heq
    exact absurd (heq ▸ hdom) (lt_irrefl _)

end VaughtConjecture.Knight

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.OffsetGuard
section _Consolidated_010

/-! # The capped-offset guard: reflection, safe predicates, and two-labelling readback

After the reviewer's notes `vc-notes/newapproach2.md` and `vc-notes/README.md`
(offset-guarded comparison, 2026-09-12; ported with attribution, checked here in Lean).

**The guard.**  For a marker `a` and a cap `C` of grade `N`, `Guard N j a C f` says the capped
marker `min (f a) (f C)` is a proper ordinal of finite part `j` (`j < N`).

* **Guard reflection** (`Guard.reflect`): if `f ⇒ f'` faithfully, `Guard f'` implies `Guard f`.
  The capped coordinates of the target are one monotone scalar map of the capped coordinates of
  the source (`capped_transform`); the suppressor value is `N`-visible while the target minimum
  is not, so the shifter sends the source minimum to it under the clause-5 guard, and clause 5 at
  the source's own finite offset pins that offset to `j`.  No transitivity of transformations is
  used.
* **Safe predicates** (`Safe`, `Safe.transport`): for a predicate `Φ` preserved by faithful
  transformation, `Guard f → Φ f` is preserved too.  A row outside the guard may remain incorrect;
  no faithful retuning of it becomes guarded and incorrect.
* **Top requests** (`TopRequests`, `TopRequests.Correct`, `.transport`): the capped marker is at
  most every requested capped coordinate; preserved because the same monotone map acts on both
  sides.  Proper requests are the finite correctness predicate of `Knight/RowCorrectness.lean`.
* **Strata** (`guard_min`, `not_guard_min`): the guard and its negation are both closed under
  pointwise minimum, since the capped marker of a meet is one of the two capped markers.
* **Two-labelling readback at a selected controller** (`guarded_readback_at`): with two
  labellings respecting the same rows — `q` ordinary, `s` "stable" — a controller `Θ` labelled
  `⊤` by `q` whose row is safe, and the guard active on the stable capped target at `Θ`, the
  ordinary labelling satisfies both correctness predicates: the guard reflects along the stable
  locality to the row, safety gives the row's correctness, and ordinary locality transports it to
  `q` capped at `q Θ = ⊤`.  `select_top_controller` supplies `Θ` from ordinary availability at a
  top-labelled cap; `read_proper`/`read_top` read the exact labels.  Nothing assumes `q ⇒ s` or
  that the stable labelling satisfies model axioms.

What this does not do: construct a legal request domain whose full-scope rows are safe, nor
supply the stable labelling and its guard activation (those come from the actual model's
stable values in the reviewer's lane).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

section Guard

variable {D : Type*} {grade : D → ℕ}

/-- **The capped-offset guard**: the capped marker is a proper ordinal of finite part `j`. -/
def Guard (j : ℕ) (a C : D) (f : D → ExtOrd) : Prop :=
  ∃ δ : Ordinal.{0}, min (f a) (f C) = ofOrd δ ∧ finitePart δ = j

/-- **The capped-coordinate identity**: under a faithful witness, the target's capped coordinate
at a cell of grade at most the cap's is the shifted source capped coordinate, suppressed at the
cap's grade. -/
theorem capped_transform {f f' : D → ExtOrd} {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd}
    (hanti : ∀ n m : ℕ, n < m → g m ≤ g n) (hmono : Monotone σ)
    (hq : ∀ d, f' d = min (σ (f d)) (g (grade d))) {N : ℕ} {C d : D} (hC : grade C = N)
    (hd : grade d ≤ N) : min (f' d) (f' C) = min (σ (min (f d) (f C))) (g N) := by
  rw [hq d, hq C, hC, min_min_min_comm, ← monotone_min_apply hmono,
    min_eq_right (suppressor_le_of_grade_le hanti hd)]

/-- A label `ofOrd β` with `finitePart β < N` is not self-visible at `N`. -/
theorem not_selfVis_of_finitePart_lt {β : Ordinal.{0}} {N : ℕ} (h : finitePart β < N) :
    ¬ SelfVis N (ofOrd β) := by
  rw [selfVis_ofOrd_iff]
  omega

/-- Replacing the finite part of a label by its own finite part (below the threshold) fixes it. -/
theorem extVisibilityReplace_finitePart_self {v : Ordinal.{0}} {N : ℕ} (h : finitePart v < N) :
    extVisibilityReplace (ofOrd v) N (finitePart v) = ofOrd v := by
  have e := extVisibilityReplace_rep (limitPart_idem v) h (i := finitePart v)
  rw [limitPart_add_finitePart] at e
  exact e

/-- **Guard reflection**: a guard on the target of a faithful transformation reflects to the
source. -/
theorem Guard.reflect {f f' : D → ExtOrd} (h : TransformsTo grade f f') {N j : ℕ} {a C : D}
    (hC : grade C = N) (ha : grade a ≤ N) (hj : j < N) (hg : Guard j a C f') : Guard j a C f := by
  obtain ⟨g, σ, hanti, hsv, hbot, hmono, h5, hq⟩ := h
  obtain ⟨β, hβ, hfp⟩ := hg
  rw [capped_transform hanti hmono hq hC ha] at hβ
  set u := min (f a) (f C) with hu
  have hβvis : ¬ SelfVis N (ofOrd β) := not_selfVis_of_finitePart_lt (by omega)
  have hσu : σ u = ofOrd β := by
    rcases min_cases (σ u) (g N) with ⟨hm, -⟩ | ⟨hm, -⟩
    · rw [hm] at hβ; exact hβ
    · exfalso
      rw [hm] at hβ
      apply hβvis
      rw [← hβ]
      exact (hsv N).symm
  have hguard : σ u ≤ g N := by
    rw [hσu, ← hβ]
    exact min_le_right _ _
  have hβe : ofOrd β = ofOrd (limitPart β + (j : Ordinal)) := by
    rw [← hfp, limitPart_add_finitePart]
  rcases ExtOrd.cases u with hbot' | htop | ⟨v, hv⟩
  · exfalso
    rw [hbot', hbot] at hσu
    exact ofOrd_ne_bot β hσu.symm
  · exfalso
    have h5' := h5 u N hguard N le_rfl
    rw [htop, extVisibilityReplace_top] at h5'
    rw [htop] at hσu
    rw [hσu] at h5'
    exact hβvis h5'.symm
  · rcases lt_or_ge (finitePart v) N with hlt | hge
    · have h5' := h5 u N hguard (finitePart v) hlt.le
      rw [hv] at hσu h5'
      rw [extVisibilityReplace_finitePart_self hlt, hσu, hβe,
        extVisibilityReplace_rep (limitPart_idem β) hj] at h5'
      have h2 : j = finitePart v := by
        have := congrArg finitePart (ofOrd_inj.mp h5')
        rw [finitePart_limitPart_add_nat, finitePart_limitPart_add_nat] at this
        exact this
      exact ⟨v, by rw [← hu]; exact hv, h2.symm⟩
    · exfalso
      have hvis : SelfVis N u := by rw [hv, selfVis_ofOrd_iff]; exact hge
      have h5' := h5 u N hguard N le_rfl
      rw [evr_eq_self_of_selfVis hvis, hσu] at h5'
      exact hβvis h5'.symm

/-- **A safe predicate**: correctness whenever the guard is active. -/
def Safe (Φ : (D → ExtOrd) → Prop) (j : ℕ) (a C : D) (f : D → ExtOrd) : Prop :=
  Guard j a C f → Φ f

/-- **Safe predicates are preserved by faithful transformation** whenever the underlying
predicate is: a target guard reflects, source safety gives source correctness, and correctness
transports. -/
theorem Safe.transport {Φ : (D → ExtOrd) → Prop}
    (hΦ : ∀ f f' : D → ExtOrd, TransformsTo grade f f' → Φ f → Φ f') {f f' : D → ExtOrd}
    (h : TransformsTo grade f f') {N j : ℕ} {a C : D} (hC : grade C = N) (ha : grade a ≤ N)
    (hj : j < N) (hs : Safe Φ j a C f) : Safe Φ j a C f' :=
  fun hg => hΦ f f' h (hs (hg.reflect h hC ha hj))

/-- **Top requests**: a marker and a list of requested cells, all of grade at most the cap's. -/
structure TopRequests (D : Type*) (grade : D → ℕ) where
  /-- The threshold. -/
  N : ℕ
  /-- The cap cell, of grade `N`. -/
  cap : D
  cap_grade : grade cap = N
  /-- The trigger cell. -/
  trigger : D
  /-- The marker cell. -/
  marker : D
  marker_grade_le : grade marker ≤ N
  /-- The requested top cells. -/
  tops : List D
  top_grade_le : ∀ y ∈ tops, grade y ≤ N

/-- **Top correctness**: under a nonbottom trigger, the capped marker is at most every requested
capped coordinate. -/
def TopRequests.Correct (T : TopRequests D grade) (f : D → ExtOrd) : Prop :=
  f T.trigger ≠ ⊥ → ∀ y ∈ T.tops, min (f T.marker) (f T.cap) ≤ min (f y) (f T.cap)

/-- Top correctness is preserved by faithful transformation. -/
theorem TopRequests.Correct.transport {T : TopRequests D grade} {f f' : D → ExtOrd}
    (h : TransformsTo grade f f') (hc : T.Correct f) : T.Correct f' := by
  obtain ⟨g, σ, hanti, hsv, hbot, hmono, h5, hq⟩ := h
  intro ht' y hy
  have ht : f T.trigger ≠ ⊥ := by
    intro h0
    apply ht'
    rw [hq, h0, hbot]
    exact min_eq_left bot_le
  rw [capped_transform hanti hmono hq T.cap_grade T.marker_grade_le,
    capped_transform hanti hmono hq T.cap_grade (T.top_grade_le y hy)]
  exact min_le_min (hmono (hc ht y hy)) le_rfl

/-- The guard is closed under pointwise minimum. -/
theorem guard_min {j : ℕ} {a C : D} {f g : D → ExtOrd} (hf : Guard j a C f) (hg : Guard j a C g) :
    Guard j a C (fun d => min (f d) (g d)) := by
  obtain ⟨δ, hδ, hδj⟩ := hf
  obtain ⟨ε, hε, hεj⟩ := hg
  have e : min (min (f a) (g a)) (min (f C) (g C)) = min (min (f a) (f C)) (min (g a) (g C)) :=
    min_min_min_comm _ _ _ _
  rcases le_total (min (f a) (f C)) (min (g a) (g C)) with hle | hle
  · exact ⟨δ, by rw [e, min_eq_left hle, hδ], hδj⟩
  · exact ⟨ε, by rw [e, min_eq_right hle, hε], hεj⟩

/-- The complement of the guard is closed under pointwise minimum. -/
theorem not_guard_min {j : ℕ} {a C : D} {f g : D → ExtOrd} (hf : ¬ Guard j a C f)
    (hg : ¬ Guard j a C g) : ¬ Guard j a C (fun d => min (f d) (g d)) := by
  rintro ⟨δ, hδ, hδj⟩
  have e : min (min (f a) (g a)) (min (f C) (g C)) = min (min (f a) (f C)) (min (g a) (g C)) :=
    min_min_min_comm _ _ _ _
  rw [e] at hδ
  rcases le_total (min (f a) (f C)) (min (g a) (g C)) with hle | hle
  · rw [min_eq_left hle] at hδ
    exact hf ⟨δ, hδ, hδj⟩
  · rw [min_eq_right hle] at hδ
    exact hg ⟨δ, hδ, hδj⟩

end Guard

/-! ## Two-labelling readback at a selected controller -/

section Readback

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}

/-- **Selecting a top controller**: ordinary availability at a top-labelled cap toward an index
where the cap's grade occurs supplies a controller labelled `⊤`. -/
theorem select_top_controller {q : Cell D → ExtOrd} (hq : RespectsSemantics sem q) (C Xi₀ : Cell D)
    (hs : D.scope C ⊆ D.scope Xi₀) (hg : D.grade C = D.grade Xi₀) (hC : q C = ⊤) :
    ∃ Θ : Cell D, D.cell Θ = D.cell Xi₀ ∧ q Θ = ⊤ := by
  obtain ⟨Θ, hΘ, hle⟩ := hq.availability C Xi₀ hs hg
  exact ⟨Θ, hΘ, top_le_iff.mp (hC ▸ hle)⟩

/-- **The two-labelling readback at a selected controller.**  Two labellings respect the same
rows: `q` (ordinary) and `s` (stable).  At a controller `Θ` labelled `⊤` by `q`, whose row is safe
for the combined proper/top correctness, and at which the stable capped target is guarded, the
ordinary labelling satisfies both correctness predicates. -/
theorem guarded_readback_at {q s : Cell D → ExtOrd} (hq : RespectsSemantics sem q)
    (hs : RespectsSemantics sem s) (Θ : Cell D) (hΘ : q Θ = ⊤)
    (R : FiniteReferenceData (D.below (D.cell Θ)) fun d => D.grade d.1)
    (T : TopRequests (D.below (D.cell Θ)) fun d => D.grade d.1) {j : ℕ} (hj : j < T.N)
    (hsafe : Safe (fun f => R.Correct f ∧ T.Correct f) j T.marker T.cap (sem.E Θ))
    (hguard : Guard j T.marker T.cap (fun d => min (s d.1) (s Θ))) :
    R.Correct (fun d => q d.1) ∧ T.Correct (fun d => q d.1) := by
  have hrow : Guard j T.marker T.cap (sem.E Θ) :=
    hguard.reflect (hs.locality Θ) T.cap_grade T.marker_grade_le hj
  obtain ⟨hR, hT⟩ := hsafe hrow
  have e : (fun d : D.below (D.cell Θ) => min (q d.1) (q Θ)) = fun d => q d.1 := by
    funext d
    rw [hΘ, min_eq_left le_top]
  have hR' := hR.transport (hq.locality Θ)
  have hT' := hT.transport (hq.locality Θ)
  rw [e] at hR' hT'
  exact ⟨hR', hT'⟩

/-- Reading a proper request from correctness at a top-labelled cap: the requested label is the
visibility replacement of the representative's label. -/
theorem read_proper {D' : Type*} {grade : D' → ℕ} {R : FiniteReferenceData D' grade}
    {f : D' → ExtOrd} (hc : R.Correct f) (ht : f R.trigger ≠ ⊥) (hcap : f R.cap = ⊤)
    {r : FiniteRequest D'} (hr : r ∈ R.requests) :
    f r.cell = extVisibilityReplace (f (R.rep r.block)) R.N r.offset := by
  have h := hc ht r hr
  rw [hcap, min_eq_left le_top, min_eq_left le_top] at h
  exact h

/-- Reading a top request from top correctness at a top-labelled cap and marker. -/
theorem read_top {D' : Type*} {grade : D' → ℕ} {T : TopRequests D' grade} {f : D' → ExtOrd}
    (hc : T.Correct f) (ht : f T.trigger ≠ ⊥) (hcap : f T.cap = ⊤) (hmark : f T.marker = ⊤)
    {y : D'} (hy : y ∈ T.tops) : f y = ⊤ := by
  have h := hc ht y hy
  rw [hcap, hmark, min_self, min_eq_left le_top] at h
  exact top_le_iff.mp h

end Readback

end VaughtConjecture.Knight

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.ReferenceContext
section _Consolidated_011

/-! # The finite reference context (Lemma 8.1.1, finite labels) from `IsModel`

Lemma 8.1.1 enlarges the context of a request so that the readback of Lemma 10.1.1 has old
cells to refer to: a **cap** of full grade whose label dominates every requested finite value,
and one **block representative** per requested limit block, labelled in that block.  This module
produces exactly that finite reference geometry from the model clauses alone:

* `ReferenceContext R t reqs`: an enlarged realized context `ctx ⊇ t` with the projection back
  to the root, its realized type `p₀`, a threshold `N`, the cap `capBase` of grade `N`
  (`cap_grade`, `cap_dom`), and the representatives `repBase`/`repOff` with their labels
  `μ + j`, `j < N`, under the cap.  These are the "old cell" fields of `ReadbackInputs`
  (`capBase`, `cap_dom`, `repBase`, `repOff`, `rep_label`, `rep_off_lt`, `rep_le_cap`) and the
  context/projection fields of `CorrectCertificateData` (`m`, `ctx`, `p₀`, `eval_ctx`, `proj`,
  `proj_ctx`).
* `exists_referenceContext`: it exists in every model, over every realized root tuple, for every
  finite list of requests whose blocks are non-successors below the stage.

## The construction

Representatives first: one Uniformity step per request realizes a coface with a cell labelled in
`[μ, μ + ω)`, i.e. `μ + j` (`exists_nat_of_band`).  The offsets `j` are Skolemized only
afterwards, and the threshold `N` is then chosen above the context arity, every representative
offset and every requested offset — this quantifier order is what makes `rep_off_lt` and
`offset_lt` unconditional.  Padding steps (High-Grade Dominance at threshold `0`) enlarge the
context to arity `N - 1`, so that one final High-Grade Dominance step, at the maximum of all
requested values and representative labels (below the stage since the stage is a limit,
`add_nat_lt_stage`), yields a cell of grade exactly `N`: the cap.  Every old cell is transported
along each coface step with its label (`IsCoface.extendsDomain.cellOf`, `IsCoface.label_cellOf`),
and the projection is the composite of the initial-segment embeddings.

**"Old" is relative.**  The cap is newly created in the final context type `p₀`; it is *old*
relative to the later enlarged domain `D*` of Lemma 8.1.1, which extends `p₀` by one further
point and in which the cap and the representatives are the cells of the initial face.  Likewise
the representatives are old relative to `D*`, not to the root.

## Bridge to `ReadbackInputs.block_limit`

`limitPart_eq_self_of_isNonSuccessor`: a non-successor block satisfies `limitPart μ = μ`, which
is the `block_limit` field the readback needs for every requested block
(`ReferenceContext.block_limit`).

## What remains of the §§8–9 producer

This module discharges only the finite reference-context geometry.  The residual is: the
`FiniteReferenceData` cells *inside* `D*` (the extended domain over `p₀`) with the cap and
representatives read through the face map, the trigger `Σ♦`, the controllers at `(univ, N)` and
`(univ, K)`, the correctness of their rows (Def. 8.3.1/8.3.2), the thinning of `D*` with its
bountifulness (§9), and the `∞` branch (Lemma 8.1.1 clauses 1–2 and Def. 8.3.1 clauses 3–5).
Construction-private, not root-exported.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd Cardinal

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}

/-! ## Requests and the produced context -/

/-- A finite request: a block (to be a non-successor below the stage) and an offset. -/
structure BlockRequest where
  /-- The requested limit block. -/
  block : Ordinal.{0}
  /-- The requested finite offset. -/
  offset : ℕ

/-- The requested value `μ + i`. -/
def BlockRequest.value (r : BlockRequest) : Ordinal.{0} := r.block + r.offset

/-- **The finite reference context** over a root tuple `t`, for the requests `reqs`. -/
structure ReferenceContext (R : KnightRealization α M) {n : ℕ} (t : Fin n ↪ M)
    (reqs : List BlockRequest) : Type (max 1 w) where
  /-- Arity of the enlarged context. -/
  m : ℕ
  /-- The enlarged context tuple. -/
  ctx : Fin m ↪ M
  /-- The projection back to the root tuple. -/
  proj : Fin n ↪ Fin m
  /-- The root tuple is a face of the context. -/
  proj_ctx : proj.trans ctx = t
  /-- The realized type of the context. -/
  p₀ : S α.1 m
  /-- It is realized. -/
  eval_ctx : R.eval ctx = some p₀
  /-- The threshold. -/
  N : ℕ
  /-- The cap: an old full-grade cell. -/
  capBase : Cell p₀.scheme.scheme
  /-- The cap has grade `N`. -/
  cap_grade : p₀.scheme.scheme.grade capBase = N
  /-- The cap dominates every requested finite value. -/
  cap_dom : ∀ r ∈ reqs, ofOrd r.value < p₀.label capBase
  /-- The block representatives. -/
  repBase : Ordinal.{0} → Cell p₀.scheme.scheme
  /-- Their offsets. -/
  repOff : Ordinal.{0} → ℕ
  /-- Each representative carries its block plus a finite offset. -/
  rep_label : ∀ r ∈ reqs, p₀.label (repBase r.block) = ofOrd (r.block + repOff r.block)
  /-- The offsets are below the threshold. -/
  rep_off_lt : ∀ r ∈ reqs, repOff r.block < N
  /-- The representatives are under the cap. -/
  rep_le_cap : ∀ r ∈ reqs, p₀.label (repBase r.block) ≤ p₀.label capBase
  /-- The requested offsets are below the threshold. -/
  offset_lt : ∀ r ∈ reqs, r.offset < N

/-! ## The intermediate context state and one coface step -/

/-- An intermediate enlarged context: a realized tuple with the root as a face. -/
structure Ctx (R : KnightRealization α M) {n : ℕ} (t : Fin n ↪ M) : Type (max 1 w) where
  m : ℕ
  ctx : Fin m ↪ M
  proj : Fin n ↪ Fin m
  proj_ctx : proj.trans ctx = t
  p₀ : S α.1 m
  eval_ctx : R.eval ctx = some p₀

namespace Ctx

variable {n : ℕ} {t : Fin n ↪ M}

/-- The root context. -/
def root (p : S α.1 n) (hp : R.eval t = some p) : Ctx R t :=
  ⟨n, t, Function.Embedding.refl _, by ext i; rfl, p, hp⟩

/-- One coface step: adjoin a fresh point realizing a coface `q` of the current type. -/
def step (C : Ctx R t) (y : M) (hy : y ∉ Set.range C.ctx) (q : S α.1 (C.m + 1))
    (heval : R.eval (snoc C.ctx y hy) = some q) : Ctx R t :=
  ⟨C.m + 1, snoc C.ctx y hy, C.proj.trans Fin.castSuccEmb, by
    rw [Function.Embedding.trans_assoc, castSuccEmb_trans_snoc, C.proj_ctx], q, heval⟩

/-- Old cells transport along a coface step, with their labels. -/
theorem exists_cell_step (C : Ctx R t) {y : M} {hy : y ∉ Set.range C.ctx} {q : S α.1 (C.m + 1)}
    (hq : IsCoface C.p₀ q) (heval : R.eval (snoc C.ctx y hy) = some q)
    (d : Cell C.p₀.scheme.scheme) :
    ∃ d' : Cell (C.step y hy q heval).p₀.scheme.scheme,
      (C.step y hy q heval).p₀.label d' = C.p₀.label d :=
  ⟨hq.extendsDomain.cellOf d, hq.label_cellOf d⟩

/-- Every request in `rs` has an old cell labelled in its block: `μ + j` for some finite `j`. -/
def HasCells (C : Ctx R t) (rs : List BlockRequest) : Prop :=
  ∀ r ∈ rs, ∃ (c : Cell C.p₀.scheme.scheme) (j : ℕ), C.p₀.label c = ofOrd (r.block + j)

theorem HasCells.step {C : Ctx R t} {rs : List BlockRequest}
    (h : C.HasCells rs) {y : M} {hy : y ∉ Set.range C.ctx} {q : S α.1 (C.m + 1)}
    (hq : IsCoface C.p₀ q) (heval : R.eval (snoc C.ctx y hy) = some q) :
    (C.step y hy q heval).HasCells rs := by
  intro r hr
  obtain ⟨c, j, hc⟩ := h r hr
  obtain ⟨c', hc'⟩ := C.exists_cell_step hq heval c
  exact ⟨c', j, hc'.trans hc⟩

/-- The same, with the offsets fixed in advance. -/
def HasCellsWith (C : Ctx R t) (rs : List BlockRequest) (off : ∀ r, r ∈ rs → ℕ) : Prop :=
  ∀ r (hr : r ∈ rs), ∃ c : Cell C.p₀.scheme.scheme, C.p₀.label c = ofOrd (r.block + off r hr)

theorem HasCellsWith.step {C : Ctx R t} {rs : List BlockRequest} {off : ∀ r, r ∈ rs → ℕ}
    (h : C.HasCellsWith rs off) {y : M} {hy : y ∉ Set.range C.ctx} {q : S α.1 (C.m + 1)}
    (hq : IsCoface C.p₀ q) (heval : R.eval (snoc C.ctx y hy) = some q) :
    (C.step y hy q heval).HasCellsWith rs off := by
  intro r hr
  obtain ⟨c, hc⟩ := h r hr
  obtain ⟨c', hc'⟩ := C.exists_cell_step hq heval c
  exact ⟨c', hc'.trans hc⟩

end Ctx

/-! ## Arithmetic helpers -/

/-- A label in the band `[μ, μ + ω)` is `μ + j` for a finite `j`. -/
theorem exists_nat_of_band {μ : Ordinal.{0}} {x : ExtOrd} (h1 : ofOrd μ ≤ x)
    (h2 : x < ofOrd (μ + Ordinal.omega0)) : ∃ j : ℕ, x = ofOrd (μ + j) := by
  obtain ⟨β, rfl⟩ : ∃ β : Ordinal.{0}, x = ofOrd β := by
    rcases x with _ | _ | β
    · exact absurd h1 (not_le.mpr (bot_lt_ofOrd μ))
    · exact absurd h2 (not_lt.mpr le_top)
    · exact ⟨β, rfl⟩
  rw [ofOrd_le_ofOrd] at h1
  rw [ofOrd_lt_ofOrd] at h2
  obtain ⟨j, hj⟩ := Ordinal.lt_omega0.mp (Ordinal.sub_lt_of_lt_add h2 Ordinal.omega0_pos)
  refine ⟨j, ?_⟩
  rw [← hj, Ordinal.add_sub_cancel_of_le h1]

/-- The finite maximum of a list of ordinals. -/
noncomputable def listMax (l : List Ordinal.{0}) : Ordinal.{0} := l.foldr max 0

theorem le_listMax {l : List Ordinal.{0}} {a : Ordinal.{0}} (h : a ∈ l) : a ≤ listMax l := by
  induction l with
  | nil => simp at h
  | cons b l ih =>
    rcases List.mem_cons.mp h with rfl | h
    · exact le_max_left _ _
    · exact (ih h).trans (le_max_right _ _)

theorem listMax_lt {l : List Ordinal.{0}} {γ : Ordinal.{0}} (h0 : 0 < γ)
    (h : ∀ a ∈ l, a < γ) : listMax l < γ := by
  induction l with
  | nil => exact h0
  | cons b l ih =>
    exact max_lt (h b (List.mem_cons_self)) (ih fun a ha => h a (List.mem_cons_of_mem _ ha))

/-- Below a limit stage, a block plus a finite offset stays below the stage. -/
theorem add_nat_lt_stage {μ : Ordinal.{0}} (hμ : μ < α.1) (j : ℕ) : μ + j < α.1 :=
  lt_of_lt_of_le ((add_lt_add_iff_left μ).mpr (Ordinal.natCast_lt_omega0 j))
    (add_omega0_le_of_lt_isSuccLimit α.2 hμ)

theorem stage_pos : (0 : Ordinal.{0}) < α.1 := by
  have := α.2.bot_lt
  simpa using this

/-- **Bridge to `ReadbackInputs.block_limit`**: a non-successor block is its own limit part. -/
theorem limitPart_eq_self_of_isNonSuccessor {μ : Ordinal.{0}} (h : Value.IsNonSuccessor μ) :
    limitPart μ = μ := by
  rcases h with rfl | h
  · simp [limitPart]
  · exact le_antisymm (limitPart_le μ) (succLimit_le_limitPart h le_rfl)

/-- The finite maximum of a list of naturals. -/
def natMax (l : List ℕ) : ℕ := l.foldr max 0

theorem le_natMax {l : List ℕ} {a : ℕ} (h : a ∈ l) : a ≤ natMax l := by
  induction l with
  | nil => simp at h
  | cons b l ih =>
    rcases List.mem_cons.mp h with rfl | h
    · exact le_max_left _ _
    · exact (ih h).trans (le_max_right _ _)

/-! ## The producer -/

variable {n : ℕ} {t : Fin n ↪ M}

/-- **Representatives**: one old cell labelled in the requested block, for every request, by
Uniformity, one coface step per request. -/
theorem exists_ctx_hasCells (hM : R.IsModel) (C : Ctx R t) (rs : List BlockRequest)
    (hrs : ∀ r ∈ rs, Value.IsNonSuccessor r.block ∧ r.block < α.1) :
    ∃ C' : Ctx R t, C'.HasCells rs := by
  induction rs generalizing C with
  | nil => exact ⟨C, fun r hr => by simp at hr⟩
  | cons r rs ih =>
    obtain ⟨C₁, h₁⟩ := ih C fun r' hr' => hrs r' (List.mem_cons_of_mem _ hr')
    obtain ⟨hns, hlt⟩ := hrs r List.mem_cons_self
    obtain ⟨y, hy, q, ⟨Sig, hlo, hhi⟩, hcof, heval⟩ :=
      hM.uniformity C₁.ctx C₁.p₀ C₁.eval_ctx r.block hns hlt
    obtain ⟨j, hj⟩ := exists_nat_of_band hlo hhi
    refine ⟨C₁.step y hy q heval, fun r' hr' => ?_⟩
    rcases List.mem_cons.mp hr' with rfl | hr'
    · exact ⟨Sig, j, hj⟩
    · exact (h₁.step hcof heval) r' hr'

/-- **Padding**: enlarge the context by `k` fresh points, keeping the cells. -/
theorem exists_ctx_pad (hM : R.IsModel) (C : Ctx R t) (rs : List BlockRequest)
    (off : ∀ r, r ∈ rs → ℕ) (h : C.HasCellsWith rs off) (k : ℕ) :
    ∃ C' : Ctx R t, C'.m = C.m + k ∧ C'.HasCellsWith rs off := by
  induction k with
  | zero => exact ⟨C, rfl, h⟩
  | succ k ih =>
    obtain ⟨C₁, hm, h₁⟩ := ih
    obtain ⟨y, hy, q, -, hcof, heval⟩ :=
      hM.highGradeDominance C₁.ctx C₁.p₀ C₁.eval_ctx 0 stage_pos
    refine ⟨C₁.step y hy q heval, ?_, h₁.step hcof heval⟩
    show C₁.m + 1 = C.m + (k + 1)
    omega

/-- A request with a given block, when one exists. -/
noncomputable def pick (reqs : List BlockRequest) (μ : Ordinal.{0})
    (h : ∃ r ∈ reqs, r.block = μ) : BlockRequest := h.choose

theorem pick_mem (reqs : List BlockRequest) (μ : Ordinal.{0}) (h : ∃ r ∈ reqs, r.block = μ) :
    pick reqs μ h ∈ reqs := h.choose_spec.1

theorem pick_block (reqs : List BlockRequest) (μ : Ordinal.{0}) (h : ∃ r ∈ reqs, r.block = μ) :
    (pick reqs μ h).block = μ := h.choose_spec.2

open Classical in
/-- Totalize a request-indexed assignment over blocks, with a default off the requested blocks. -/
noncomputable def totalize {X : Type*} (reqs : List BlockRequest) (v : ∀ r, r ∈ reqs → X)
    (dflt : X) (μ : Ordinal.{0}) : X :=
  if h : ∃ r ∈ reqs, r.block = μ then v (pick reqs μ h) (pick_mem reqs μ h) else dflt

theorem totalize_of_ex {X : Type*} (reqs : List BlockRequest) (v : ∀ r, r ∈ reqs → X)
    (dflt : X) {μ : Ordinal.{0}} (h : ∃ r ∈ reqs, r.block = μ) :
    totalize reqs v dflt μ = v (pick reqs μ h) (pick_mem reqs μ h) := by
  unfold totalize
  rw [dite_eq_left h]

/-- **The finite reference context exists** in every model, over every realized root tuple, for
every finite list of non-successor blocks below the stage with arbitrary offsets. -/
theorem exists_referenceContext (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (reqs : List BlockRequest)
    (hreqs : ∀ r ∈ reqs, Value.IsNonSuccessor r.block ∧ r.block < α.1) :
    Nonempty (ReferenceContext R t reqs) := by
  classical
  -- representatives, then Skolemize their offsets
  obtain ⟨C₁, h₁⟩ := exists_ctx_hasCells hM (Ctx.root p hp) reqs hreqs
  choose cell₁ off hcell₁ using h₁
  have h₁' : C₁.HasCellsWith reqs off := fun r hr => ⟨cell₁ r hr, hcell₁ r hr⟩
  -- the threshold: above the context arity, every representative offset, every request offset
  let offs : List ℕ := reqs.attach.map fun x => off x.1 x.2
  let N : ℕ := C₁.m + 1 + natMax offs + natMax (reqs.map fun r => r.offset)
  have hN_off : ∀ r (hr : r ∈ reqs), off r hr < N := by
    intro r hr
    have : off r hr ≤ natMax offs :=
      le_natMax (List.mem_map.mpr ⟨⟨r, hr⟩, List.mem_attach _ _, rfl⟩)
    omega
  have hN_req : ∀ r ∈ reqs, r.offset < N := by
    intro r hr
    have : r.offset ≤ natMax (reqs.map fun r => r.offset) :=
      le_natMax (List.mem_map_of_mem hr)
    omega
  -- pad to arity `N - 1`
  obtain ⟨C₂, hm₂, h₂⟩ := exists_ctx_pad hM C₁ reqs off h₁' (N - 1 - C₁.m)
  have hm₂' : C₂.m + 1 = N := by omega
  -- the cap: high-grade dominance above every requested value and every representative label
  let vals : List Ordinal.{0} :=
    (reqs.map fun r => r.value) ++
      (reqs.attach.map fun x => x.1.block + ((off x.1 x.2 : ℕ) : Ordinal.{0}))
  have hvals : ∀ a ∈ vals, a < α.1 := by
    intro a ha
    rcases List.mem_append.mp ha with ha | ha
    · obtain ⟨r, hr, rfl⟩ := List.mem_map.mp ha
      exact add_nat_lt_stage (hreqs r hr).2 r.offset
    · obtain ⟨x, -, rfl⟩ := List.mem_map.mp ha
      exact add_nat_lt_stage (hreqs x.1 x.2).2 _
  have hγ : listMax vals < α.1 := listMax_lt stage_pos hvals
  obtain ⟨y, hy, q, ⟨cap, hcapg, hcapl⟩, hcof, heval⟩ :=
    hM.highGradeDominance C₂.ctx C₂.p₀ C₂.eval_ctx (listMax vals) hγ
  let C₃ := C₂.step y hy q heval
  have h₃ : ∀ r (hr : r ∈ reqs), ∃ c : Cell q.scheme.scheme,
      q.label c = ofOrd (r.block + off r hr) := h₂.step hcof heval
  choose cell₃ hcell₃ using h₃
  -- totalize over blocks
  let repBase : Ordinal.{0} → Cell q.scheme.scheme := totalize reqs cell₃ cap
  let repOff : Ordinal.{0} → ℕ := totalize reqs off 0
  have hrep_label : ∀ μ (h : ∃ r ∈ reqs, r.block = μ),
      q.label (repBase μ) = ofOrd (μ + repOff μ) := by
    intro μ h
    show q.label (totalize reqs cell₃ cap μ) =
      ofOrd (μ + ((totalize reqs off 0 μ : ℕ) : Ordinal.{0}))
    rw [totalize_of_ex reqs cell₃ cap h, totalize_of_ex reqs off 0 h]
    have e := hcell₃ (pick reqs μ h) (pick_mem reqs μ h)
    rw [pick_block reqs μ h] at e
    exact e
  have hoff_lt : ∀ μ (h : ∃ r ∈ reqs, r.block = μ), repOff μ < N := by
    intro μ h
    show totalize reqs off 0 μ < N
    rw [totalize_of_ex reqs off 0 h]
    exact hN_off _ _
  have hrep_le : ∀ μ (h : ∃ r ∈ reqs, r.block = μ), q.label (repBase μ) ≤ q.label cap := by
    intro μ h
    rw [hrep_label μ h]
    have hmem : μ + ((repOff μ : ℕ) : Ordinal.{0}) ∈ vals := by
      refine List.mem_append_right _ (List.mem_map.mpr
        ⟨⟨pick reqs μ h, pick_mem reqs μ h⟩, List.mem_attach _ _, ?_⟩)
      show (pick reqs μ h).block + ((off (pick reqs μ h) (pick_mem reqs μ h) : ℕ) : Ordinal.{0})
        = μ + ((totalize reqs off 0 μ : ℕ) : Ordinal.{0})
      rw [totalize_of_ex reqs off 0 h, pick_block reqs μ h]
    exact le_of_lt (lt_of_le_of_lt (ofOrd_le_ofOrd.mpr (le_listMax (l := vals) hmem)) hcapl)
  refine ⟨⟨C₃.m, C₃.ctx, C₃.proj, C₃.proj_ctx, C₃.p₀, C₃.eval_ctx, N, cap, ?_, ?_,
    repBase, repOff, ?_, ?_, ?_, hN_req⟩⟩
  · show q.scheme.scheme.grade cap = N
    rw [hcapg]; exact hm₂'
  · intro r hr
    show ofOrd r.value < q.label cap
    exact lt_of_le_of_lt (ofOrd_le_ofOrd.mpr (le_listMax (l := vals)
      (List.mem_append_left _ (List.mem_map_of_mem hr)))) hcapl
  · intro r hr; exact hrep_label r.block ⟨r, hr, rfl⟩
  · intro r hr; exact hoff_lt r.block ⟨r, hr, rfl⟩
  · intro r hr; exact hrep_le r.block ⟨r, hr, rfl⟩

/-- The `block_limit` field of `ReadbackInputs`, for the requests of a reference context whose
blocks are non-successors. -/
theorem ReferenceContext.block_limit {reqs : List BlockRequest}
    (hreqs : ∀ r ∈ reqs, Value.IsNonSuccessor r.block ∧ r.block < α.1)
    (_C : ReferenceContext R t reqs) : ∀ r ∈ reqs, limitPart r.block = r.block :=
  fun r hr => limitPart_eq_self_of_isNonSuccessor (hreqs r hr).1

end VaughtConjecture.Knight

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.ContextSourceRow
section _Consolidated_012

/-! # The smallest non-mute unary request: the controller row over the actual context, and
where the extension stops

The reviewer's bounded assignment (2026-09-14): attempt the smallest actually eligible non-mute
unary request with its requested value strictly below the cut, retaining its actual domain and
the receiver's actual reference context; construct the extension's rows and lawful triggering
labelling, then bountifulness and forced readback; assume nothing in a record; if the attempt
stops, isolate the first unsupported incidence or literal lifting obligation.

**The request.**  A one-point type with one cell of grade `1` labelled `γ = μ + i`, `μ` the
limit part, `i ≥ 1` the finite part (`grade_le_finitePart_of_label`: a grade-`1` cell cannot
carry a limit label), `γ < β`.  The single block request is `⟨μ, i⟩`, and the receiver's
reference context for it exists (`exists_referenceContext_single`): arity `m`, type `p₀`,
threshold `N > i`, a cap of grade `N` above `γ`, a representative of block `μ` labelled
`μ + j`, `j < N`.  **`N` is not `1` or `2`**: it is chosen after the representative offsets and
is bounded below by them and by the context arity; nothing here reduces the grade.

**Necessity, first** (`exists_controller_of_extendsDomain`).  In *any* domain `D` extending
`p₀` with *any* respecting labelling `q'` extending `p₀`'s labels — the certificate's fields, or
the labelling of any realized coface — availability from the cap produces a controller `Ξ` at
`(univ, N)` with `q' Ξ ≥ p₀(cap)`, and locality at `Ξ` transforms its row to `q' ∧ q' Ξ`.  So
the controller's own row must decode, through one Def. 2.3.9 shifter, to the context's actual
labels capped at `q' Ξ`; its diagonal is nonbottom whenever the cap is.  Rows are coded
(`ω·a + b`, `b ≤ N + 1`) while the context's labels are arbitrary below the stage, so the
shifter is a genuine block decoder.  This is what any construction owes, before any request.

**What is constructed** (`ContextSourceRow`).  Over the actual context — its cells of grade
`≤ N` with the request cell adjoined (`cellType`), carrying the actual labels and the requested
value (`actual`) — the **candidate controller row** `sourceRow` recodes every label at grade
`N` by the counted recoding of `Knight/CountedRecoding.lean` (`⊥ ↦ ⊥`, `⊤ ↦` the cap code,
`v ↦ code v`).  Proved, with nothing assumed:
* it is coded at `N` (`sourceRow_isCoded`) and orderly (`sourceRow_orderly`);
* it is **correct** for the reference data of the request (`sourceRow_correct`, Def. 8.3.1's
  finite clause): the request cell reads `code (μ + i)`, which is the visibility replacement at
  `N`, offset `i`, of the representative's `code (μ + j)` — same block, finite part replaced —
  under any cap, and without the trigger guard;
* it **decodes to the actual labels** capped at any `ρ` self-visible at `N`
  (`sourceRow_transformsTo`, from `transformsTo_of_shift` and exact decoding `shift_code`):
  exactly the locality the necessity theorem demands of the controller.

**Where it stops: the first unsupported obligation.**  Consistency (Def. 2.5.12) of the extended
domain asks that this row respect the restricted semantics of its own lower set — in particular
**locality at every inherited cell**: for each old `Sig` of grade `≤ N`,
`p₀.scheme.rows.E Sig ⇒ sourceRow ∧ sourceRow Sig`.  What is known is
`p₀.scheme.rows.E Sig ⇒ p₀.label ∧ p₀.label Sig` (`p₀.respects`), and `sourceRow` is the
recoding of `p₀.label`; the needed transformation is their composite, the transitivity of `⇒`
that the faithful calculus does not have (`Knight/Transform.lean`: the printed composite
witness is refuted).  This is a *literal lifting obligation on the inherited rows*: a coded
labelling of the old lower set that is at once the decoding source of the actual labels and a
transformation target of every inherited row — KVC's source-row contract.  Behind it stand the
rows of the remaining new cells (mixed scopes, the other full-scope grades) with availability
among them, and the bountifulness of the whole (the §9 thinning; the two-level tower candidate
is refuted, `SepThreeTower.tower_not_bountiful`).  Given the three, readback is
`ReadbackInputs.readback`.  No row of the extension beyond the candidate controller row is
constructed here, and no bountifulness is claimed.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open VaughtConjecture.AmalgamationPlan
open TypeTower StageType KnightRealization Transform Value ExtOrd
open CellScheme.restrictFace (toCell)

universe w

/-! ## Grades and finite parts -/

/-- **A cell's grade is at most the finite part of its proper label**: orderliness at the cell. -/
theorem grade_le_finitePart_of_label {α : Ordinal.{0}} {n : ℕ} (t : S α n)
    (d : Cell t.scheme.scheme) {v : Ordinal.{0}} (hv : t.label d = ofOrd v) :
    t.scheme.scheme.grade d ≤ finitePart v := by
  have h := t.respects.orderly d
  rw [hv] at h
  exact selfVis_ofOrd_iff.mp h.symm

/-! ## Necessity: every legal extension has a controller decoding above the cap -/

theorem SemScheme.grade_castCell {n : ℕ} {X Y : SemScheme n} (e : X = Y) (d : Cell X.scheme) :
    Y.scheme.grade (SemScheme.castCell e d) = X.scheme.grade d := by
  subst e
  rfl

/-- The cell map of a domain extension preserves grades. -/
theorem ExtendsDomain.grade_cellOf {α : Ordinal.{0}} {m : ℕ} {p : S α m} {D : SemScheme (m + 1)}
    (h : ExtendsDomain p D) (d : Cell p.scheme.scheme) :
    D.scheme.grade (h.cellOf d) = p.scheme.scheme.grade d := by
  change (D.restrictFace Fin.castSuccEmb h.visible).scheme.grade
    (SemScheme.castCell h.restrict.symm d) = _
  exact SemScheme.grade_castCell h.restrict.symm d

/-- **Every legal extension has a controller above the cap whose row decodes to the labels**:
for a domain `D` extending `p` and a respecting labelling `q'` extending `p`'s labels, there is
a cell `Ξ` at `(univ, grade cap)` with `q' Ξ ≥ p (cap)`, whose row transforms (Def. 2.3.9) to
`q' ∧ q' Ξ` on its lower set; its diagonal is `⊥` only if the cap's label is. -/
theorem exists_controller_of_extendsDomain {α : Ordinal.{0}} {m : ℕ} {p : S α m}
    {D : SemScheme (m + 1)} (h : ExtendsDomain p D) {q' : Cell D.scheme → ExtOrd}
    (hq : RespectsSemantics D.rows q') (hext : ∀ d, q' (h.cellOf d) = p.label d)
    (cap : Cell p.scheme.scheme) :
    ∃ Ξ : Cell D.scheme, D.scheme.cell Ξ = (Finset.univ, p.scheme.scheme.grade cap) ∧
      p.label cap ≤ q' Ξ ∧
      TransformsTo (fun d : D.scheme.below (D.scheme.cell Ξ) => D.scheme.grade d.1)
        (D.rows.E Ξ) (fun d => min (q' d.1) (q' Ξ)) ∧
      (D.rows.E Ξ ⟨Ξ, GradedLe.refl _⟩ = ⊥ → p.label cap = ⊥) := by
  have hmem : (Finset.univ, p.scheme.scheme.grade cap) ∈ Plan.gradedPlan D.scheme.plan := by
    refine Plan.mem_gradedPlan.mpr
      ⟨D.scheme.isPlan.domain_mem, p.scheme.scheme.grade_pos cap, ?_⟩
    change p.scheme.scheme.grade cap ≤ (Finset.univ : Finset (Fin (m + 1))).card
    calc p.scheme.scheme.grade cap ≤ (p.scheme.scheme.scope cap).card :=
          p.scheme.scheme.grade_le_card_scope cap
      _ ≤ Fintype.card (Fin m) := Finset.card_le_univ _
      _ ≤ (Finset.univ : Finset (Fin (m + 1))).card := by
          rw [Finset.card_univ, Fintype.card_fin, Fintype.card_fin]
          exact Nat.le_succ m
  obtain ⟨Xi₀, hXi₀⟩ := D.complete _ hmem
  obtain ⟨Ξ, hΞ, hle⟩ := hq.availability (h.cellOf cap) Xi₀
    (by
      rw [show D.scheme.scope Xi₀ = Finset.univ from congrArg Prod.fst hXi₀]
      exact Finset.subset_univ _)
    (by
      rw [show D.scheme.grade Xi₀ = p.scheme.scheme.grade cap from congrArg Prod.snd hXi₀]
      exact h.grade_cellOf cap)
  rw [hXi₀] at hΞ
  rw [hext cap] at hle
  refine ⟨Ξ, hΞ, hle, hq.locality Ξ, fun hbot => ?_⟩
  obtain ⟨g, σ, -, -, hσbot, -, -, heq⟩ := hq.locality Ξ
  have key : q' Ξ = min (σ (D.rows.E Ξ ⟨Ξ, GradedLe.refl _⟩)) (g (D.scheme.grade Ξ)) := by
    have := heq ⟨Ξ, GradedLe.refl _⟩
    simpa only [min_self] using this
  have hΞbot : q' Ξ = ⊥ := by
    rw [key, hbot, hσbot]
    exact min_eq_left bot_le
  exact le_antisymm (hle.trans hΞbot.le) bot_le

/-! ## The reference context of a single request -/

/-- The single block request of a proper value: its limit and finite parts. -/
noncomputable def blockRequestOf (γ : Ordinal.{0}) : BlockRequest := ⟨limitPart γ, finitePart γ⟩

theorem blockRequestOf_value (γ : Ordinal.{0}) : (blockRequestOf γ).value = γ :=
  decomposition γ

theorem limitPart_blockRequestOf (γ : Ordinal.{0}) :
    limitPart (blockRequestOf γ).block = (blockRequestOf γ).block :=
  limitPart_idem γ

/-- **The receiver's reference context for one proper value below the stage** exists over every
realized root tuple. -/
theorem exists_referenceContext_single {α : LimitStage} {M : Type w}
    {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M} (hM : R.IsModel) (p : S α.1 n)
    (hp : R.eval t = some p) {γ : Ordinal.{0}} (hγ : γ < α.1) :
    Nonempty (ReferenceContext R t [blockRequestOf γ]) :=
  exists_referenceContext hM p hp _ fun r hr => by
    rw [List.mem_singleton] at hr
    subst hr
    exact ⟨isNonSuccessor_iff_isSuccPrelimit.mpr
      (Ordinal.isSuccPrelimit_iff_omega0_dvd.mpr ⟨_, rfl⟩),
      lt_of_le_of_lt (limitPart_le γ) hγ⟩

/-! ## The candidate controller row over the actual context -/

namespace ContextSourceRow

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {r : BlockRequest} (C : ReferenceContext R t [r])

/-- The cells of the candidate controller row: the old cells of grade at most `N`, and the
request cell. -/
abbrev cellType : Type :=
  {d : Cell C.p₀.scheme.scheme // C.p₀.scheme.scheme.grade d ≤ C.N} ⊕ Unit

/-- The grades: the old grades, and `1` at the request cell. -/
def grade : cellType C → ℕ
  | Sum.inl d => C.p₀.scheme.scheme.grade d.1
  | Sum.inr _ => 1

/-- The actual labels: the context's labels, and the requested value at the request cell. -/
noncomputable def actual : cellType C → ExtOrd
  | Sum.inl d => C.p₀.label d.1
  | Sum.inr _ => ofOrd r.value

/-- The ordinal values of a label. -/
noncomputable def ordSet : ExtOrd → Finset Ordinal.{0}
  | some (some v) => {v}
  | _ => ∅

/-- The value set to be recoded: the requested value and every proper label of the context. -/
noncomputable def vals : Finset Ordinal.{0} :=
  insert r.value (Finset.univ.biUnion fun d : Cell C.p₀.scheme.scheme => ordSet (C.p₀.label d))

theorem value_mem_vals : r.value ∈ vals C := Finset.mem_insert_self _ _

theorem mem_vals_of_label {d : Cell C.p₀.scheme.scheme} {v : Ordinal.{0}}
    (hv : C.p₀.label d = ofOrd v) : v ∈ vals C := by
  unfold vals
  apply Finset.mem_insert_of_mem
  rw [Finset.mem_biUnion]
  refine ⟨d, Finset.mem_univ _, ?_⟩
  rw [hv]
  exact Finset.mem_singleton_self v

/-- Coding a label at grade `N` over the values: `⊥ ↦ ⊥`, `⊤ ↦` the cap code, `v ↦ code v`. -/
noncomputable def codeLabel : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ofOrd (capCode C.N (vals C))
  | some (some v) => ofOrd (code C.N (vals C) v)

/-- **The candidate controller row**: the actual labels, recoded at grade `N`. -/
noncomputable def sourceRow (c : cellType C) : ExtOrd := codeLabel C (actual C c)

theorem codeLabel_isCoded (x : ExtOrd) : IsCodedLabel C.N (codeLabel C x) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact Or.inl rfl
  · exact capCode_isCoded _ _
  · exact code_isCoded _ _ _

/-- The row is coded at grade `N`. -/
theorem sourceRow_isCoded (c : cellType C) : IsCodedLabel C.N (sourceRow C c) :=
  codeLabel_isCoded C _

/-- The row decodes to the actual label at every cell. -/
theorem shift_sourceRow (c : cellType C) : shift C.N (vals C) ⊤ (sourceRow C c) = actual C c := by
  rcases c with d | u
  · change shift C.N (vals C) ⊤ (codeLabel C (C.p₀.label d.1)) = C.p₀.label d.1
    rcases hl : C.p₀.label d.1 with _ | _ | v
    · rfl
    · exact shift_capCode _ _ _
    · exact shift_code _ _ _ (mem_vals_of_label C hl)
  · exact shift_code _ _ _ (value_mem_vals C)

section Single

variable (hμ : limitPart r.block = r.block)
include hμ

theorem finitePart_value : finitePart r.value = r.offset := by
  have := finitePart_limitPart_add_nat r.block r.offset
  rwa [hμ] at this

theorem limitPart_value : limitPart r.value = r.block := by
  have := limitPart_limitPart_add_nat r.block r.offset
  rwa [hμ] at this

theorem finitePart_rep : finitePart (r.block + C.repOff r.block) = C.repOff r.block := by
  have := finitePart_limitPart_add_nat r.block (C.repOff r.block)
  rwa [hμ] at this

theorem limitPart_rep : limitPart (r.block + C.repOff r.block) = r.block := by
  have := limitPart_limitPart_add_nat r.block (C.repOff r.block)
  rwa [hμ] at this

omit hμ in
theorem offset_lt : r.offset < C.N := C.offset_lt r (List.mem_singleton_self r)

omit hμ in
theorem repOff_lt : C.repOff r.block < C.N := C.rep_off_lt r (List.mem_singleton_self r)

omit hμ in
theorem one_le_N : 1 ≤ C.N := Nat.lt_of_le_of_lt (Nat.zero_le _) (offset_lt C)

/-- The representative has grade below the threshold: its label is `μ + j` with `j < N`. -/
theorem grade_repBase_le : C.p₀.scheme.scheme.grade (C.repBase r.block) ≤ C.N := by
  have h := grade_le_finitePart_of_label C.p₀ (C.repBase r.block)
    (C.rep_label r (List.mem_singleton_self r))
  rw [finitePart_rep C hμ] at h
  exact h.trans (repOff_lt C).le

/-- The row is orderly, provided the requested offset is positive (as the orderliness of the
request's own grade-`1` cell forces). -/
theorem sourceRow_orderly (h1 : 1 ≤ r.offset) : IsOrderly (grade C) (sourceRow C) := by
  intro c
  refine (?_ : SelfVis (grade C c) (sourceRow C c)).symm
  rcases c with d | u
  · change SelfVis (C.p₀.scheme.scheme.grade d.1) (codeLabel C (C.p₀.label d.1))
    rcases hl : C.p₀.label d.1 with _ | _ | v
    · exact selfVis_bot _
    · exact (capCode_selfVis _ _).mono d.2
    · exact code_selfVis _ _ (grade_le_finitePart_of_label C.p₀ d.1 hl) d.2
  · change SelfVis 1 (ofOrd (code C.N (vals C) r.value))
    refine code_selfVis _ _ ?_ (one_le_N C)
    rw [finitePart_value hμ]
    exact h1

/-- **The reference data of the request over the row's cells**: the context's cap,
representative (also the trigger, nonbottom), and the one request at the request cell. -/
noncomputable def refData : FiniteReferenceData (cellType C) (grade C) where
  N := C.N
  cap := Sum.inl ⟨C.capBase, C.cap_grade.le⟩
  cap_grade := C.cap_grade
  trigger := Sum.inl ⟨C.repBase r.block, grade_repBase_le C hμ⟩
  rep μ := if h : C.p₀.scheme.scheme.grade (C.repBase μ) ≤ C.N then Sum.inl ⟨C.repBase μ, h⟩
    else Sum.inl ⟨C.capBase, C.cap_grade.le⟩
  requests := [⟨Sum.inr (), r.block, r.offset⟩]
  req_grade_le q hq := by
    rw [List.mem_singleton] at hq
    subst hq
    exact one_le_N C
  rep_grade_le q hq := by
    rw [List.mem_singleton] at hq
    subst hq
    change grade C (if h : _ then _ else _) ≤ _
    rw [dite_eq_left (grade_repBase_le C hμ)]
    exact grade_repBase_le C hμ
  offset_lt q hq := by
    rw [List.mem_singleton] at hq
    subst hq
    exact offset_lt C

/-- **The candidate row is correct** (Def. 8.3.1, finite clause): the request cell reads the
visibility replacement at `N`, offset `i`, of the representative's code — same block, finite
part replaced — under any cap, without the trigger guard. -/
theorem sourceRow_correct : (refData C hμ).Correct (sourceRow C) := by
  intro _ q hq
  change q ∈ [⟨Sum.inr (), r.block, r.offset⟩] at hq
  rw [List.mem_singleton] at hq
  subst hq
  congr 1
  change ofOrd (code C.N (vals C) r.value) =
    extVisibilityReplace (sourceRow C (if h : _ then _ else _)) C.N r.offset
  rw [dite_eq_left (grade_repBase_le C hμ)]
  change ofOrd (code C.N (vals C) r.value) =
    extVisibilityReplace (codeLabel C (C.p₀.label (C.repBase r.block))) C.N r.offset
  rw [C.rep_label r (List.mem_singleton_self r)]
  change ofOrd (code C.N (vals C) r.value) =
    extVisibilityReplace (ofOrd (code C.N (vals C) (r.block + C.repOff r.block))) C.N r.offset
  rw [extVisibilityReplace_ofOrd, ofOrd_inj]
  have hi := offset_lt C
  have hj := repOff_lt C
  have hkey : blockOf C.N (vals C) r.value = blockOf C.N (vals C) (r.block + C.repOff r.block) := by
    unfold blockOf keyOrd
    rw [finitePart_value hμ, finitePart_rep C hμ, ite_eq_left hi.le, ite_eq_left hj.le,
      limitPart_value hμ, limitPart_rep C hμ]
  unfold code visibilityReplace
  rw [finitePart_value hμ, finitePart_rep C hμ, hkey, finitePart_mul_add, min_eq_left hi.le,
    min_eq_left hj.le, ite_eq_left hj]
  unfold ordinalReplace
  rw [limitPart_mul_add]

end Single

/-- **The row decodes to the actual labels capped at any `ρ` self-visible at `N`**: the locality
that the necessity theorem demands of a controller, with the counted decoder as shifter. -/
theorem sourceRow_transformsTo {ρ : ExtOrd} (hρ : SelfVis C.N ρ) :
    TransformsTo (grade C) (sourceRow C) (fun c => min (actual C c) ρ) := by
  have h := transformsTo_of_shift C.N (vals C) ⊤ (grade C) (extVisibilityReplace_top _ _)
    (fun _ _ => le_top) (sourceRow C) hρ
  convert h using 1
  funext c
  have hg : grade C c ≤ C.N := by
    rcases c with d | u
    · exact d.2
    · exact one_le_N C
  rw [ite_eq_left hg, shift_sourceRow]

end ContextSourceRow

end VaughtConjecture.Knight

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.RawReferenceContext
section _Consolidated_013

/-! # Actual block references before a cap is chosen

Uniformity supplies one actual representative per requested block. No padding,
threshold or intermediate cap is constructed. References are indexed by the
finite requested blocks: an empty root and empty request set need no default
cell. Clients choose a final cap only after observing the reference offsets.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight
open TypeTower StageType KnightRealization Value ExtOrd
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}
  {n : ℕ} {t : Fin n ↪ M}

/-- The reference-only prefix of acquisition, with no intermediate cap. -/
structure RawReferenceContext (R : KnightRealization α M) {n : ℕ} (t : Fin n ↪ M)
    (blocks : Finset Ordinal.{0}) extends Ctx R t where
  repBase : blocks → Cell p₀.scheme.scheme
  repOff : blocks → ℕ
  rep_label : ∀ μ, p₀.label (repBase μ) = ofOrd (μ.1 + repOff μ)

namespace RawReferenceContext
variable {blocks : Finset Ordinal.{0}} (C : RawReferenceContext R t blocks)

/-- A finite bound chosen after the actual offsets have been obtained. -/
def offsetBound : ℕ := Finset.univ.sup C.repOff

theorem rep_off_le (μ : blocks) : C.repOff μ ≤ C.offsetBound :=
  Finset.le_sup (f := C.repOff) (Finset.mem_univ μ)

end RawReferenceContext

/-- Acquire the root and raw representatives only. In particular the empty
request set performs no padding or high-grade dominance step. -/
theorem exists_rawReferenceContext (hM : R.IsModel) (p : S α.1 n)
    (hp : R.eval t = some p) (blocks : Finset Ordinal.{0})
    (hblocks : ∀ μ ∈ blocks, IsNonSuccessor μ ∧ μ < α.1) :
    Nonempty (RawReferenceContext R t blocks) := by
  classical
  let reqs : List BlockRequest := blocks.toList.map (fun μ => ⟨μ, 0⟩)
  have hreqs : ∀ r ∈ reqs, IsNonSuccessor r.block ∧ r.block < α.1 := by
    intro r hr
    obtain ⟨μ, hμ, rfl⟩ := List.mem_map.mp hr
    exact hblocks μ (Finset.mem_toList.mp hμ)
  obtain ⟨C, hC⟩ := exists_ctx_hasCells hM (Ctx.root p hp) reqs hreqs
  have href (μ : blocks) : ∃ (c : Cell C.p₀.scheme.scheme) (j : ℕ),
      C.p₀.label c = ofOrd (μ.1 + j) :=
    hC ⟨μ.1, 0⟩ (List.mem_map.mpr ⟨μ.1, Finset.mem_toList.mpr μ.2, rfl⟩)
  choose rep off hrep using href
  exact ⟨{ toCtx := C, repBase := rep, repOff := off, rep_label := hrep }⟩

end
end VaughtConjecture.Knight

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.ReductReferenceContext
section _Consolidated_014

/-! # The realized reference context in the reduct: a top reference from the model clauses

**The question.**  The finite-cut readback (`FiniteReferenceData.CutoffBound.readback_top`)
needs, after reduction to a lower limit stage `β`, a *top* reference: a cap whose label becomes
`⊤` and a block-`β` representative.  Is that reference obtainable inside an actual model, over
an actually realized root tuple, from the model clauses alone?  This module answers yes, on the
context and arity that the model produces — **not** on the fixed three-point protected type of
the coupled construction, with which nothing here is identified.

**The construction.**  Start from a model `R` at stage `α`, a realized root `t` with type `p`,
and a limit stage `β < α`.  The single block request `blockRequest β` (block `β`, offset `0`) is
admissible (`β` is a limit below `α`), so `exists_referenceContext` produces an enlarged realized
context `C` whose cap dominates `β` (`exists_referenceContext_block`).  In the reduct
`R.reduct hβ` (a model, `IsModel.reduct`):

* the context stays realized, with the reduced type `C.reducedType hβ` (`reduct_eval_ctx`);
* the root stays realized at the same coordinates (`reduct_eval_root`), and it is literally the
  `C.proj`-face of the reduced context (`reduct_root_face`, by exact consistency of the reduct);
* **the cap becomes `⊤`** (`reduct_cap_top`), with its grade and its cell retained — reduction
  fixes schemes (`reducedType_scheme`, `reduct_cap_grade`);
* labels below `β` are exact (`reduct_label_exact`);
* **the requested block-`β` representative also becomes `⊤`** (`reduct_rep_top`), whereas a
  representative of a genuinely lower block stays exact at `μ + j` (`reduct_rep_exact`, since a
  limit absorbs finite offsets).  The two are kept apart: after reduction the block-`β`
  reference carries no finite information, only the lower bound `≥ β` that `readback_top` reads.

**Realized extensions after reduction are reductions of realized extensions**
(`reduct_coface_lift`): a coface of the reduced context that the reduct *realizes* over the
context tuple is the reduction of a coface of `C.p₀` that `R` realizes over the same tuple, with
the same domain (realized cofaces only: the lift goes through the model's evaluation).  The
target this serves is **reduced projected correctness**: for every such coface `q` and the
requested reduced type `P_β`, `typeMap f (reduceType β q) = some P_β`.  Full upstairs
correctness — Lemma 10.1.1 at stage `α` — is *sufficient* for it through the lift, but stronger
than necessary: distinct upstairs extensions can have identical whole reductions
(`MixedReferenceTypeReadback.distinct_cofaces_same_reduction`, #339), and equality of the
projected types is needed after reduction, not before.

## The gap to an entailment domain over this context (audit)

An `EntailmentCertificate` over `C.ctx` needs an extension domain `D*` of `C.p₀.scheme` on
`C.m + 1` points with a respecting labelling `q'` extending `C.p₀`'s labels, and Lemma 10.1.1
correctness: every coface of `C.p₀` with domain `D*` and the `⊥`-pattern of `q'` projects to the
requested type.  For the finite fragment that correctness is `ReadbackInputs.readback`, whose
inputs split into two halves:

* the **context half** — cap and representatives with their labels, offsets below the threshold,
  representatives under the cap, non-successor blocks — is exactly what `ReferenceContext`
  supplies and what this module shows survives reduction as a top reference;
* the **domain half** — the reference cells *inside* `D*` read through the face map
  `ExtendsDomain.cellOf`, a trigger of grade `≤ C.m` with the pattern active, a controller at
  `(univ, N)` (completeness of `D*`), and **correctness of every `(univ, N)` controller row**
  for that reference data (`rows_correct`, Def. 8.3.2's thinning; in the inequality form
  `CutoffBound` for the `⊤`-cells after reduction).

Controller-row correctness with `D*`'s legality (complete, coded, consistent, and bountiful
*for every permitted labelling*, so that `IsModel.bottomPattern` applies) is a **sufficient
construction route**, not a proved necessary interface: `ReadbackInputs.readback` supplies
cell-label equations, and equality of the whole projected type additionally needs the
identification of the projection's domain and coverage of all its labels; the parameter-based
uniqueness proof of `MixedReferenceTypeReadback` (#339) is another route, on the fixed domain.
The model supplies a legal context scheme `C.p₀.scheme` (arity `C.m`), its respecting
labelling `C.p₀`, and the reference data, but no fixed-inventory presentation.  The **missing
producer** constructs a legal extension of that context **enforcing the requested reduced
projection**; the existing generic coface theorems already extend labellings once such a legal
extension domain is supplied.  The compiled legal domains with a readback (the assembled scheme,
its four-point duplication, the repaired coupled domain `semSchemeR`, and the readback tests on
it) are fixed-inventory presentations.  That is the domain mismatch, and it is not closed here:
no supply field is added for it and no further numerical example is begun.  **The next target** is
reduced projected correctness over the actual context — not full upstairs correctness, and not
identification with the fixed three-point protected type.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd

universe w

/-! ## Truncation at a limit: exact below, `⊤` at and above -/

section Trunc

variable {β : Ordinal.{0}}

theorem truncExt_eq_top_of_lt {x : ExtOrd} (h : ofOrd β < x) : truncExt β x = ⊤ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨δ, rfl⟩
  · exact absurd h not_lt_bot
  · exact truncExt_top β
  · exact truncExt_ofOrd_of_le (ofOrd_lt_ofOrd.mp h).le

theorem truncExt_eq_top_of_le {x : ExtOrd} (h : ofOrd β ≤ x) : truncExt β x = ⊤ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨δ, rfl⟩
  · exact absurd h (not_ofOrd_le_bot β)
  · exact truncExt_top β
  · exact truncExt_ofOrd_of_le (ofOrd_le_ofOrd.mp h)

end Trunc

/-! ## The block request at a lower limit stage -/

variable {M : Type w} {α β : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}

/-- The single block request at the limit stage `β`: block `β`, offset `0`. -/
def blockRequest (β : LimitStage) : BlockRequest := ⟨β.1, 0⟩

theorem blockRequest_block (β : LimitStage) : (blockRequest β).block = β.1 := rfl

theorem blockRequest_value (β : LimitStage) : (blockRequest β).value = β.1 := by
  change β.1 + ((0 : ℕ) : Ordinal.{0}) = β.1
  rw [Nat.cast_zero, add_zero]

/-- A lower limit stage is an admissible block: a non-successor below the stage. -/
theorem blockRequest_admissible (hβ : β < α) :
    ∀ r ∈ [blockRequest β], Value.IsNonSuccessor r.block ∧ r.block < α.1 := by
  intro r hr
  rw [List.mem_singleton] at hr
  subst hr
  exact ⟨Or.inr β.2, hβ⟩

/-- **A reference context for the block request at `β` exists** in every model, over every
realized root tuple. -/
theorem exists_referenceContext_block (hM : R.IsModel) {p : S α.1 n} (hp : R.eval t = some p)
    (hβ : β < α) : Nonempty (ReferenceContext R t [blockRequest β]) :=
  exists_referenceContext hM p hp _ (blockRequest_admissible hβ)

/-! ## The context in the reduct -/

namespace ReferenceContext

variable {reqs : List BlockRequest} (C : ReferenceContext R t reqs) (hβ : β ≤ α)

/-- The context's type in the reduct to `β`. -/
noncomputable def reducedType : S β.1 C.m := reduceType β.2 hβ C.p₀

theorem reducedType_scheme : (C.reducedType hβ).scheme = C.p₀.scheme := rfl

theorem reducedType_label (d : Cell C.p₀.scheme.scheme) :
    (C.reducedType hβ).label d = truncExt β.1 (C.p₀.label d) := rfl

/-- **The enlarged context remains realized** in the reduct, with the reduced type. -/
theorem reduct_eval_ctx : (R.reduct hβ).eval C.ctx = some (C.reducedType hβ) := by
  rw [Realization.reduct_eval, C.eval_ctx]; rfl

/-- **The root remains realized** in the reduct, at the same coordinates. -/
theorem reduct_eval_root {p : S α.1 n} (hp : R.eval t = some p) :
    (R.reduct hβ).eval t = some (reduceType β.2 hβ p) := by
  rw [Realization.reduct_eval, hp]; rfl

/-- **The root is literally the `proj`-face of the reduced context**: by exact consistency of
the reduct, the reduced root type is the partial restriction of the reduced context type along
`C.proj`, whose tuple is `t` itself (`C.proj_ctx`). -/
theorem reduct_root_face (hM : R.IsModel) {p : S α.1 n} (hp : R.eval t = some p) :
    typeMap C.proj (C.reducedType hβ) = some (reduceType β.2 hβ p) := by
  have h := hM.consistent_reduct hβ C.ctx (C.reducedType hβ) C.proj (C.reduct_eval_ctx hβ)
  rw [C.proj_ctx, reduct_eval_root hβ hp] at h
  exact h.symm

/-- **The cap becomes `⊤`** once the block request at `β` is among the requests. -/
theorem reduct_cap_top (h : blockRequest β ∈ reqs) : (C.reducedType hβ).label C.capBase = ⊤ := by
  have := C.cap_dom _ h
  rw [blockRequest_value] at this
  exact truncExt_eq_top_of_lt this

/-- The cap keeps its grade (reduction fixes schemes). -/
theorem reduct_cap_grade : (C.reducedType hβ).scheme.scheme.grade C.capBase = C.N := C.cap_grade

/-- **Labels below the cut are exact.** -/
theorem reduct_label_exact {d : Cell C.p₀.scheme.scheme} (hd : C.p₀.label d < ofOrd β.1) :
    (C.reducedType hβ).label d = C.p₀.label d :=
  truncExt_eq_self_of_lt hd

/-- **The block-`β` representative also becomes `⊤`**: its label `β + j` is at least `β`. -/
theorem reduct_rep_top (h : blockRequest β ∈ reqs) :
    (C.reducedType hβ).label (C.repBase β.1) = ⊤ := by
  have := C.rep_label _ h
  rw [blockRequest_block] at this
  rw [reducedType_label, this]
  exact truncExt_ofOrd_of_le (le_add_of_nonneg_right zero_le)

/-- **A genuinely lower representative stays exact**: for a requested block below `β`, the
representative's label `μ + j` is still below `β` (a limit absorbs finite offsets), so it is
read exactly in the reduct. -/
theorem reduct_rep_exact {r : BlockRequest} (hr : r ∈ reqs) (hlow : r.block < β.1) :
    (C.reducedType hβ).label (C.repBase r.block) = ofOrd (r.block + C.repOff r.block) := by
  rw [reducedType_label, C.rep_label r hr]
  exact truncExt_ofOrd_of_lt (add_nat_lt_stage (α := β) hlow _)

/-! ## Extensions after reduction are reductions of extensions -/

/-- **Every coface of the reduced context *realized* by the reduct over the context tuple is the
reduction of a coface of `C.p₀` realized by `R`, with the same domain** (realized cofaces only).
Hence reduced projected correctness — `typeMap f (reduceType β q) = some P_β` for the realized
cofaces — follows from Lemma 10.1.1 correctness at stage `α`; that upstairs correctness is
sufficient, not necessary (#339: distinct upstairs extensions with identical whole reductions). -/
theorem reduct_coface_lift (hM : R.IsModel) {y : M} (hy : y ∉ Set.range C.ctx)
    {q' : S β.1 (C.m + 1)} (hq' : (R.reduct hβ).eval (snoc C.ctx y hy) = some q') :
    ∃ q : S α.1 (C.m + 1), R.eval (snoc C.ctx y hy) = some q ∧ IsCoface C.p₀ q ∧
      reduceType β.2 hβ q = q' ∧ q.scheme = q'.scheme := by
  obtain ⟨q, hq, rfl⟩ := eval_reduct_eq_some hβ hq'
  refine ⟨q, hq, ?_, rfl, rfl⟩
  have h := hM.consistent (snoc C.ctx y hy) q Fin.castSuccEmb hq
  have e : Fin.castSuccEmb.trans (snoc C.ctx y hy) = C.ctx := by
    ext i
    exact snoc_apply_castSucc C.ctx y hy i
  rw [e, C.eval_ctx] at h
  exact h.symm

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.GuardActivation
section _Consolidated_015

/-! # Guard activation from the actual reference context (strict-lower-stage calibration)

The reviewer's assignment (2026-09-18, item 2): for a limit stage `β < α`, construct actual
references and a marker `β + j` inside the receiving model, choose the threshold after their
offsets are known, obtain the dominating cap, and show that **every** relevant actual coface
activates the capped-offset guard of `Knight/OffsetGuard.lean` — derived from the context, not
assumed at each step.

* The reference context of `Knight/ReferenceContext.lean` already does the construction
  (uniformity for the references and the block-`β` marker, threshold after the offsets,
  padding, high-grade dominance for the cap).  What it does not record is that the
  representatives' **grades** are below the threshold — needed for guard reflection.  That
  bound is true of the construction (the representatives are cells of a context of arity below
  `N`, transported along cofaces), so `exists_referenceContext_graded` reruns the assembly with
  the grade tracked, without changing the structure on `main`.
* `exists_controller`: in every coface `q` of the context (any extension domain), completeness
  supplies a full-scope cell of grade `N` and availability from the old cap a controller `Θ` at
  that index with `q cap ≤ q Θ`.
* `guard_active`: at such a `Θ`, the ordinary capped labelling `min (q ·) (q Θ)` satisfies
  `Guard j marker cap`, `j` the marker's offset: the old labels are literal in the coface, and
  `marker ≤ cap ≤ Θ` collapses the capped marker to `β + j`.  Here the stable labelling *is* the
  ordinary one: no stable value is needed in this regime.
* `guarded_correct_capped`: the two-labelling readback of `OffsetGuard` without the `⊤`
  hypothesis — for any transportable predicate `Φ`, safety of the controller's row plus the
  guard on the stable capped labelling gives `Φ` of the ordinary capped labelling.
* `read_proper_capped` / `read_top_capped`: from finite-value correctness resp. the cutoff
  lower bound of the capped labelling, a requested proper value strictly below the cap is read
  **exactly**, and a requested cell whose representative is the block-`β` marker reads at least
  `β`, i.e. `⊤` after reduction at `β` (the block-floor condition, never raw marker domination).

The safe rows themselves (a probe whose controller rows satisfy `Safe`) are supplied by the
separate probe-producing session; nothing here constructs them.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan Transform

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}

/-! ## The grade of the representatives is below the threshold -/

namespace Ctx

/-- Every cell of a context type has grade at most the context's arity. -/
theorem grade_le_arity (C : Ctx R t) (c : Cell C.p₀.scheme.scheme) :
    C.p₀.scheme.scheme.grade c ≤ C.m :=
  (C.p₀.scheme.scheme.grade_le_card_scope c).trans
    ((Finset.card_le_card (Finset.subset_univ _)).trans (Finset.card_fin _).le)

/-- The graded form of `HasCellsWith`: the representatives have grade at most `K`. -/
def HasCellsGraded (C : Ctx R t) (rs : List BlockRequest) (off : ∀ r, r ∈ rs → ℕ)
    (K : ℕ) : Prop :=
  ∀ r (hr : r ∈ rs), ∃ c : Cell C.p₀.scheme.scheme,
    C.p₀.label c = ofOrd (r.block + off r hr) ∧ C.p₀.scheme.scheme.grade c ≤ K

theorem HasCellsWith.graded {C : Ctx R t} {rs : List BlockRequest} {off : ∀ r, r ∈ rs → ℕ}
    (h : C.HasCellsWith rs off) : C.HasCellsGraded rs off C.m := by
  intro r hr
  obtain ⟨c, hc⟩ := h r hr
  exact ⟨c, hc, C.grade_le_arity c⟩

/-- Graded cells transport along a coface step (labels and grades of old cells are literal). -/
theorem HasCellsGraded.step {C : Ctx R t} {rs : List BlockRequest} {off : ∀ r, r ∈ rs → ℕ}
    {K : ℕ} (h : C.HasCellsGraded rs off K) {y : M} {hy : y ∉ Set.range C.ctx}
    {q : S α.1 (C.m + 1)} (hq : IsCoface C.p₀ q) (heval : R.eval (snoc C.ctx y hy) = some q) :
    (C.step y hy q heval).HasCellsGraded rs off K := by
  intro r hr
  obtain ⟨c, hc, hg⟩ := h r hr
  refine ⟨hq.extendsDomain.cellOf c, ?_, ?_⟩
  · exact (hq.label_cellOf c).trans hc
  · exact (hq.extendsDomain.grade_cellOf c).trans_le hg

/-- Padding with the grade bound kept. -/
theorem exists_pad_graded (hM : R.IsModel) (C : Ctx R t) (rs : List BlockRequest)
    (off : ∀ r, r ∈ rs → ℕ) {K : ℕ} (h : C.HasCellsGraded rs off K) (k : ℕ) :
    ∃ C' : Ctx R t, C'.m = C.m + k ∧ C'.HasCellsGraded rs off K := by
  induction k with
  | zero => exact ⟨C, rfl, h⟩
  | succ k ih =>
    obtain ⟨C₁, hm, h₁⟩ := ih
    obtain ⟨y, hy, q, -, hcof, heval⟩ :=
      hM.highGradeDominance C₁.ctx C₁.p₀ C₁.eval_ctx 0 stage_pos
    refine ⟨C₁.step y hy q heval, ?_, h₁.step hcof heval⟩
    change C₁.m + 1 = C.m + (k + 1)
    omega

end Ctx

/-- **The reference context with graded representatives**: the construction of
`exists_referenceContext`, rerun with the grade of every representative tracked; each
representative has grade at most the threshold. -/
theorem exists_referenceContext_graded (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (reqs : List BlockRequest)
    (hreqs : ∀ r ∈ reqs, Value.IsNonSuccessor r.block ∧ r.block < α.1) :
    ∃ C : ReferenceContext R t reqs,
      ∀ r ∈ reqs, C.p₀.scheme.scheme.grade (C.repBase r.block) ≤ C.N := by
  classical
  obtain ⟨C₁, h₁⟩ := exists_ctx_hasCells hM (Ctx.root p hp) reqs hreqs
  choose cell₁ off hcell₁ using h₁
  have h₁' : C₁.HasCellsWith reqs off := fun r hr => ⟨cell₁ r hr, hcell₁ r hr⟩
  have h₁g : C₁.HasCellsGraded reqs off C₁.m := h₁'.graded
  let offs : List ℕ := reqs.attach.map fun x => off x.1 x.2
  let N : ℕ := C₁.m + 1 + natMax offs + natMax (reqs.map fun r => r.offset)
  have hN_off : ∀ r (hr : r ∈ reqs), off r hr < N := by
    intro r hr
    have : off r hr ≤ natMax offs :=
      le_natMax (List.mem_map.mpr ⟨⟨r, hr⟩, List.mem_attach _ _, rfl⟩)
    omega
  have hN_req : ∀ r ∈ reqs, r.offset < N := by
    intro r hr
    have : r.offset ≤ natMax (reqs.map fun r => r.offset) :=
      le_natMax (List.mem_map_of_mem hr)
    omega
  have hm₁N : C₁.m < N := by omega
  obtain ⟨C₂, hm₂, h₂⟩ := Ctx.exists_pad_graded hM C₁ reqs off h₁g (N - 1 - C₁.m)
  have hm₂' : C₂.m + 1 = N := by omega
  let vals : List Ordinal.{0} :=
    (reqs.map fun r => r.value) ++
      (reqs.attach.map fun x => x.1.block + ((off x.1 x.2 : ℕ) : Ordinal.{0}))
  have hvals : ∀ a ∈ vals, a < α.1 := by
    intro a ha
    rcases List.mem_append.mp ha with ha | ha
    · obtain ⟨r, hr, rfl⟩ := List.mem_map.mp ha
      exact add_nat_lt_stage (hreqs r hr).2 r.offset
    · obtain ⟨x, -, rfl⟩ := List.mem_map.mp ha
      exact add_nat_lt_stage (hreqs x.1 x.2).2 _
  have hγ : listMax vals < α.1 := listMax_lt stage_pos hvals
  obtain ⟨y, hy, q, ⟨cap, hcapg, hcapl⟩, hcof, heval⟩ :=
    hM.highGradeDominance C₂.ctx C₂.p₀ C₂.eval_ctx (listMax vals) hγ
  let C₃ := C₂.step y hy q heval
  have h₃ : ∀ r (hr : r ∈ reqs), ∃ c : Cell q.scheme.scheme,
      q.label c = ofOrd (r.block + off r hr) ∧ q.scheme.scheme.grade c ≤ C₁.m :=
    h₂.step hcof heval
  choose cell₃ hcell₃ hgrade₃ using h₃
  let repBase : Ordinal.{0} → Cell q.scheme.scheme := totalize reqs cell₃ cap
  let repOff : Ordinal.{0} → ℕ := totalize reqs off 0
  have hrep_label : ∀ μ (h : ∃ r ∈ reqs, r.block = μ),
      q.label (repBase μ) = ofOrd (μ + repOff μ) := by
    intro μ h
    change q.label (totalize reqs cell₃ cap μ) =
      ofOrd (μ + ((totalize reqs off 0 μ : ℕ) : Ordinal.{0}))
    rw [totalize_of_ex reqs cell₃ cap h, totalize_of_ex reqs off 0 h]
    have e := hcell₃ (pick reqs μ h) (pick_mem reqs μ h)
    rw [pick_block reqs μ h] at e
    exact e
  have hrep_grade : ∀ μ (h : ∃ r ∈ reqs, r.block = μ),
      q.scheme.scheme.grade (repBase μ) ≤ N := by
    intro μ h
    change q.scheme.scheme.grade (totalize reqs cell₃ cap μ) ≤ N
    rw [totalize_of_ex reqs cell₃ cap h]
    exact (hgrade₃ _ _).trans hm₁N.le
  have hoff_lt : ∀ μ (h : ∃ r ∈ reqs, r.block = μ), repOff μ < N := by
    intro μ h
    change totalize reqs off 0 μ < N
    rw [totalize_of_ex reqs off 0 h]
    exact hN_off _ _
  have hrep_le : ∀ μ (h : ∃ r ∈ reqs, r.block = μ), q.label (repBase μ) ≤ q.label cap := by
    intro μ h
    rw [hrep_label μ h]
    have hmem : μ + ((repOff μ : ℕ) : Ordinal.{0}) ∈ vals := by
      refine List.mem_append_right _ (List.mem_map.mpr
        ⟨⟨pick reqs μ h, pick_mem reqs μ h⟩, List.mem_attach _ _, ?_⟩)
      change (pick reqs μ h).block + ((off (pick reqs μ h) (pick_mem reqs μ h) : ℕ) : Ordinal.{0})
        = μ + ((totalize reqs off 0 μ : ℕ) : Ordinal.{0})
      rw [totalize_of_ex reqs off 0 h, pick_block reqs μ h]
    exact le_of_lt (lt_of_le_of_lt (ofOrd_le_ofOrd.mpr (le_listMax (l := vals) hmem)) hcapl)
  refine ⟨⟨C₃.m, C₃.ctx, C₃.proj, C₃.proj_ctx, C₃.p₀, C₃.eval_ctx, N, cap, ?_, ?_,
    repBase, repOff, ?_, ?_, ?_, hN_req⟩, ?_⟩
  · change q.scheme.scheme.grade cap = N
    rw [hcapg]; exact hm₂'
  · intro r hr
    change ofOrd r.value < q.label cap
    exact lt_of_le_of_lt (ofOrd_le_ofOrd.mpr (le_listMax (l := vals)
      (List.mem_append_left _ (List.mem_map_of_mem hr)))) hcapl
  · intro r hr; exact hrep_label r.block ⟨r, hr, rfl⟩
  · intro r hr; exact hoff_lt r.block ⟨r, hr, rfl⟩
  · intro r hr; exact hrep_le r.block ⟨r, hr, rfl⟩
  · intro r hr; exact hrep_grade r.block ⟨r, hr, rfl⟩

/-! ## The controller and the guard in every coface of the context -/

namespace ReferenceContext

variable {reqs : List BlockRequest} (C : ReferenceContext R t reqs)

/-- The threshold is positive (it is the grade of the cap). -/
theorem N_pos : 0 < C.N := by
  have := C.p₀.scheme.scheme.grade_pos C.capBase
  rwa [C.cap_grade] at this

/-- The threshold is at most the context's arity (the cap is a cell of the context). -/
theorem N_le_m : C.N ≤ C.m := by
  have h := C.p₀.scheme.scheme.grade_le_card_scope C.capBase
  rw [C.cap_grade] at h
  exact h.trans ((Finset.card_le_card (Finset.subset_univ _)).trans (Finset.card_fin _).le)

/-- **The controller**: in every coface of the context, completeness supplies a full-scope cell
of grade `N`, and availability from the old cap supplies a controller at that index dominating
the cap. -/
theorem exists_controller (q : S α.1 (C.m + 1)) (hcof : IsCoface C.p₀ q) :
    ∃ Θ : Cell q.scheme.scheme, q.scheme.scheme.cell Θ = (Finset.univ, C.N) ∧
      q.label (hcof.extendsDomain.cellOf C.capBase) ≤ q.label Θ := by
  have hmem : ((Finset.univ : Finset (Fin (C.m + 1))), C.N) ∈
      Plan.gradedPlan q.scheme.scheme.plan := by
    refine Plan.mem_gradedPlan.mpr ⟨q.scheme.scheme.isPlan.domain_mem, C.N_pos, ?_⟩
    rw [Finset.card_fin]
    exact C.N_le_m.trans (Nat.le_succ _)
  obtain ⟨Xi₀, hXi₀⟩ := q.scheme.complete _ hmem
  have hg : q.scheme.scheme.grade (hcof.extendsDomain.cellOf C.capBase) =
      q.scheme.scheme.grade Xi₀ := by
    rw [hcof.extendsDomain.grade_cellOf, C.cap_grade]
    exact (congrArg Prod.snd hXi₀).symm
  have hs : q.scheme.scheme.scope (hcof.extendsDomain.cellOf C.capBase) ⊆
      q.scheme.scheme.scope Xi₀ := by
    rw [show q.scheme.scheme.scope Xi₀ = Finset.univ from congrArg Prod.fst hXi₀]
    exact Finset.subset_univ _
  obtain ⟨Θ, hΘ, hle⟩ := q.respects.availability _ Xi₀ hs hg
  exact ⟨Θ, hΘ.trans hXi₀, hle⟩

variable {β : LimitStage}

/-- The marker's label is `β + j`, `j = C.repOff β`. -/
theorem marker_label (hβ : blockRequest β ∈ reqs) :
    C.p₀.label (C.repBase β.1) = ofOrd (β.1 + C.repOff β.1) :=
  C.rep_label _ hβ

theorem marker_offset_lt (hβ : blockRequest β ∈ reqs) : C.repOff β.1 < C.N := C.rep_off_lt _ hβ

theorem marker_le_cap (hβ : blockRequest β ∈ reqs) :
    C.p₀.label (C.repBase β.1) ≤ C.p₀.label C.capBase := C.rep_le_cap _ hβ

theorem stage_lt_cap (hβ : blockRequest β ∈ reqs) : ofOrd β.1 < C.p₀.label C.capBase := by
  have := C.cap_dom _ hβ
  rwa [blockRequest_value] at this

/-- A cell of the coface of grade at most `N` lies below a controller at `(univ, N)`. -/
theorem below_controller {q : S α.1 (C.m + 1)} {Θ : Cell q.scheme.scheme}
    (hΘ : q.scheme.scheme.cell Θ = (Finset.univ, C.N)) {d : Cell q.scheme.scheme}
    (hd : q.scheme.scheme.grade d ≤ C.N) :
    GradedLe (q.scheme.scheme.cell d) (q.scheme.scheme.cell Θ) := by
  rw [hΘ]
  exact ⟨Finset.subset_univ _, hd⟩

/-- The old cap, below a controller at `(univ, N)`. -/
noncomputable def capBelow {q : S α.1 (C.m + 1)} (hcof : IsCoface C.p₀ q) {Θ : Cell q.scheme.scheme}
    (hΘ : q.scheme.scheme.cell Θ = (Finset.univ, C.N)) :
    q.scheme.scheme.below (q.scheme.scheme.cell Θ) :=
  ⟨hcof.extendsDomain.cellOf C.capBase, C.below_controller hΘ
    (by rw [hcof.extendsDomain.grade_cellOf, C.cap_grade])⟩

/-- The block-`β` marker, below a controller at `(univ, N)` (its grade is at most `N`). -/
noncomputable def markerBelow {q : S α.1 (C.m + 1)} (hcof : IsCoface C.p₀ q)
    {Θ : Cell q.scheme.scheme}
    (hΘ : q.scheme.scheme.cell Θ = (Finset.univ, C.N))
    (hgr : C.p₀.scheme.scheme.grade (C.repBase β.1) ≤ C.N) :
    q.scheme.scheme.below (q.scheme.scheme.cell Θ) :=
  ⟨hcof.extendsDomain.cellOf (C.repBase β.1), C.below_controller hΘ
    (by rw [hcof.extendsDomain.grade_cellOf]; exact hgr)⟩

theorem grade_capBelow {q : S α.1 (C.m + 1)} (hcof : IsCoface C.p₀ q)
    {Θ : Cell q.scheme.scheme} (hΘ : q.scheme.scheme.cell Θ = (Finset.univ, C.N)) :
    q.scheme.scheme.grade (C.capBelow hcof hΘ).1 = C.N := by
  change q.scheme.scheme.grade (hcof.extendsDomain.cellOf C.capBase) = C.N
  rw [hcof.extendsDomain.grade_cellOf, C.cap_grade]

theorem grade_markerBelow {q : S α.1 (C.m + 1)} (hcof : IsCoface C.p₀ q)
    {Θ : Cell q.scheme.scheme} (hΘ : q.scheme.scheme.cell Θ = (Finset.univ, C.N))
    (hgr : C.p₀.scheme.scheme.grade (C.repBase β.1) ≤ C.N) :
    q.scheme.scheme.grade (C.markerBelow hcof hΘ hgr).1 ≤ C.N := by
  change q.scheme.scheme.grade (hcof.extendsDomain.cellOf (C.repBase β.1)) ≤ C.N
  rw [hcof.extendsDomain.grade_cellOf]
  exact hgr

theorem label_capBelow {q : S α.1 (C.m + 1)} (hcof : IsCoface C.p₀ q)
    {Θ : Cell q.scheme.scheme} (hΘ : q.scheme.scheme.cell Θ = (Finset.univ, C.N)) :
    q.label (C.capBelow hcof hΘ).1 = C.p₀.label C.capBase :=
  hcof.label_cellOf _

theorem label_markerBelow (hβ : blockRequest β ∈ reqs) {q : S α.1 (C.m + 1)}
    (hcof : IsCoface C.p₀ q)
    {Θ : Cell q.scheme.scheme} (hΘ : q.scheme.scheme.cell Θ = (Finset.univ, C.N))
    (hgr : C.p₀.scheme.scheme.grade (C.repBase β.1) ≤ C.N) :
    q.label (C.markerBelow hcof hΘ hgr).1 = ofOrd (β.1 + C.repOff β.1) :=
  (hcof.label_cellOf _).trans (C.marker_label hβ)

/-- **Guard activation**: at a controller dominating the old cap, the ordinary capped labelling
of every coface of the context satisfies the guard with the marker's own offset. -/
theorem guard_active (hβ : blockRequest β ∈ reqs) {q : S α.1 (C.m + 1)}
    (hcof : IsCoface C.p₀ q) {Θ : Cell q.scheme.scheme}
    (hΘ : q.scheme.scheme.cell Θ = (Finset.univ, C.N))
    (hgr : C.p₀.scheme.scheme.grade (C.repBase β.1) ≤ C.N)
    (hcapΘ : q.label (hcof.extendsDomain.cellOf C.capBase) ≤ q.label Θ) :
    Guard (C.repOff β.1) (C.markerBelow hcof hΘ hgr) (C.capBelow hcof hΘ)
      (fun d => min (q.label d.1) (q.label Θ)) := by
  have hlim : limitPart β.1 = β.1 := limitPart_eq_self_of_isNonSuccessor (Or.inr β.2)
  have ha := C.label_markerBelow hβ hcof hΘ hgr
  have hC := C.label_capBelow hcof hΘ
  have haC : q.label (C.markerBelow hcof hΘ hgr).1 ≤ q.label (C.capBelow hcof hΘ).1 := by
    rw [ha, hC, ← C.marker_label hβ]
    exact C.marker_le_cap hβ
  have hCΘ : q.label (C.capBelow hcof hΘ).1 ≤ q.label Θ := hcapΘ
  refine ⟨β.1 + C.repOff β.1, ?_, finitePart_limitPart_add_nat' hlim _⟩
  change min (min (q.label (C.markerBelow hcof hΘ hgr).1) (q.label Θ))
    (min (q.label (C.capBelow hcof hΘ).1) (q.label Θ)) = _
  rw [min_eq_left (haC.trans hCΘ), min_eq_left hCΘ, min_eq_left haC, ha]

end ReferenceContext

/-! ## Two-labelling readback, capped at the controller -/

section Readback

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}

/-- **Two-labelling readback at a controller, capped**: for a predicate `Φ` preserved by
faithful transformation, a controller `Θ` whose row is safe, and the guard active on the stable
capped labelling at `Θ`, the ordinary capped labelling satisfies `Φ`.  (`guarded_readback_at`
is the case `q Θ = ⊤` for the two finite correctness predicates.) -/
theorem guarded_correct_capped {Θ : Cell D} {Φ : (D.below (D.cell Θ) → ExtOrd) → Prop}
    (hΦ : ∀ f f', TransformsTo (fun d : D.below (D.cell Θ) => D.grade d.1) f f' → Φ f → Φ f')
    {q s : Cell D → ExtOrd} (hq : RespectsSemantics sem q) (hs : RespectsSemantics sem s)
    {N j : ℕ} (hj : j < N) {a C : D.below (D.cell Θ)} (hC : D.grade C.1 = N)
    (ha : D.grade a.1 ≤ N) (hsafe : Safe Φ j a C (sem.E Θ))
    (hguard : Guard j a C (fun d => min (s d.1) (s Θ))) :
    Φ (fun d => min (q d.1) (q Θ)) :=
  hΦ _ _ (hq.locality Θ) (hsafe (hguard.reflect (hs.locality Θ) hC ha hj))

end Readback

/-! ## Reading the capped correctness predicates -/

/-- From `min x c = v` with `v < c`, `x = v`. -/
theorem eq_of_min_eq_of_lt {x c v : ExtOrd} (h : min x c = v) (hv : v < c) : x = v := by
  rcases le_total x c with hx | hx
  · rwa [min_eq_left hx] at h
  · rw [min_eq_right hx] at h
    rw [h] at hv
    exact absurd hv (lt_irrefl _)

variable {D' : Type*} {grade : D' → ℕ}

/-- **Exact proper readback under a cap**: from finite-value correctness of a labelling capped
at `c`, a request whose representative reads `μ + j'` (`j' < N`, `μ` a limit) and whose value
`μ + i` lies strictly below the cap, which is at most `c`, is read exactly. -/
theorem read_proper_capped {R : FiniteReferenceData D' grade} {f : D' → ExtOrd} {c : ExtOrd}
    (hc : R.Correct (fun d => min (f d) c)) (ht : f R.trigger ≠ ⊥) (hct : c ≠ ⊥)
    (hcap : f R.cap ≤ c) {r : FiniteRequest D'} (hr : r ∈ R.requests)
    (hlim : limitPart r.block = r.block) {j' : ℕ} (hj' : j' < R.N)
    (href : f (R.rep r.block) = ofOrd (r.block + j')) (hrep : f (R.rep r.block) ≤ f R.cap)
    (hlt : ofOrd (r.block + r.offset) < f R.cap) :
    f r.cell = ofOrd (r.block + r.offset) := by
  have h := hc (by
    intro h0
    change min (f R.trigger) c = ⊥ at h0
    rcases le_total (f R.trigger) c with h1 | h1
    · rw [min_eq_left h1] at h0; exact ht h0
    · rw [min_eq_right h1] at h0; exact hct h0) r hr
  change min (min (f r.cell) c) (min (f R.cap) c) =
    min (extVisibilityReplace (min (f (R.rep r.block)) c) R.N r.offset) (min (f R.cap) c) at h
  rw [min_eq_left hcap, min_eq_left (hrep.trans hcap), href,
    extVisibilityReplace_of_finitePart_lt (by rw [finitePart_limitPart_add_nat' hlim]; exact hj'),
    limitPart_add_nat_of_limitPart_eq hlim, min_eq_left hlt.le, min_assoc, min_eq_right hcap] at h
  exact eq_of_min_eq_of_lt h hlt

/-- **Threshold readback under a cap** (the block-floor condition): from the cutoff lower bound
of a labelling capped at `c`, a request with offset `0` whose representative reads `β + j`
(`j < N`, `β` a limit) below the cap, which is at most `c`, and with `β` below the cap, reads at
least `β`, i.e. `⊤` after reduction at `β`. -/
theorem read_top_capped {R : FiniteReferenceData D' grade} {f : D' → ExtOrd} {c : ExtOrd}
    (hc : R.CutoffBound (fun d => min (f d) c)) (ht : f R.trigger ≠ ⊥) (hct : c ≠ ⊥)
    (hcap : f R.cap ≤ c) {r : FiniteRequest D'} (hr : r ∈ R.requests) (h0 : r.offset = 0)
    (hlim : limitPart r.block = r.block) {j : ℕ} (hj : j < R.N)
    (href : f (R.rep r.block) = ofOrd (r.block + j)) (hrep : f (R.rep r.block) ≤ f R.cap)
    (hlt : ofOrd r.block < f R.cap) :
    ofOrd r.block ≤ f r.cell ∧ truncExt r.block (f r.cell) = ⊤ := by
  have h := hc (by
    intro h0
    change min (f R.trigger) c = ⊥ at h0
    rcases le_total (f R.trigger) c with h1 | h1
    · rw [min_eq_left h1] at h0; exact ht h0
    · rw [min_eq_right h1] at h0; exact hct h0) r hr
  change min (extVisibilityReplace (min (f (R.rep r.block)) c) R.N r.offset) (min (f R.cap) c) ≤
    min (min (f r.cell) c) (min (f R.cap) c) at h
  rw [min_eq_left hcap, min_eq_left (hrep.trans hcap), href, h0,
    extVisibilityReplace_of_finitePart_lt (by rw [finitePart_limitPart_add_nat' hlim]; exact hj),
    limitPart_add_nat_of_limitPart_eq hlim, Nat.cast_zero, add_zero, min_eq_left hlt.le, min_assoc,
    min_eq_right hcap] at h
  have hle : ofOrd r.block ≤ f r.cell := h.trans (min_le_left _ _)
  exact ⟨hle, truncExt_eq_top_of_ge hle⟩

end VaughtConjecture.Knight

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.ReducedProjectionRequest
section _Consolidated_016

/-! # One requested reduced projection over the actual context: what the request forces

Working backwards from **one** requested reduced projection `P` (a stage-`β` one-point type over
the root `t`), over the model-produced reference context `C` (arbitrary arity `C.m` and scheme
`C.p₀.scheme`), reduced at a limit `β` (`Knight/ReductReferenceContext.lean`).  The request is
served by an extension domain `D` on `C.m + 1` points together with reduced projected
correctness: every relevant coface `q` of the reduced context with domain `D` satisfies
`typeMap (onePointProj C.proj) q = some P`.  This module identifies what that target forces,
before any rows are chosen.

**1. The required domain and visible face** (`face_of_typeMap_eq_some`,
`typeMap_eq_some_iff_labels`): a projection to `P` along `f` exists only if the face
`univ.image f` is visible in the domain and the domain restricts *as a domain with semantics* to
`P.scheme` there — the request pins `D`'s plan on the request face and the rows of every cell on
it, not just labels.  Given that, projected correctness is exactly the cellwise statement: every
cell of the face reads `P`'s label at the corresponding cell (`toCell`).  **Geometry**
(`exists_pivot_outside_root`): if the request face is proper, the domain's plan has pivots
`last` and an old point `b` outside the root, and `univ.erase b` is a visible face of the
**context's own plan** — a necessary condition on the context, read off `IsPlan.pivot_pair`.

**2. Exact below `β`, at least `β` above** (`truncExt_eq_iff_of_bound`, `reduced_label_iff`):
a stage-`β` request label is either `< β` or `⊤`; an upstairs coface meets it after reduction
exactly when its label is literally the requested value (the `< β` case) or is **at least `β`**
(the `⊤` case).  So the request splits its cells into exact requirements and lower-bound
requirements, and the block-`β` representative (which reduces to `⊤`) certifies only the latter;
exact low readback must go through genuinely lower representatives (`reduct_rep_exact`).

**3. What follows from the realized context** (`projection_root_face`,
`request_root_compatible`): for every coface of the reduced context, the root part of its
projection is the realized reduced root — the labels of the request's cells on the root face are
forced by the context alone, whatever `D` is, and a request whose root face is not the reduced
root is unservable.  The cells containing the fresh point are the only ones that need the
mechanism, and none of them follows from the reference data without rows: the reference data
constrain labellings only through the controller rows that transform onto them.

## The audit: the smallest legal extension, and where it stops

The smallest candidate is a one-point extension of `C.p₀.scheme` whose plan is the step with
pivots `last` and `castSucc b` (`IsPlan.step`): the pushed context plan on the old face, a plan
`R` on `univ.erase (castSucc b)` containing the request face with the request's plan and
agreeing with the context's plan on `(univ.erase last).erase (castSucc b)`, and the full domain.
Its cells are the old cells (old rows, by the face equation), the request-face cells (the
request's rows, by the face equation), and one cell per remaining graded pair of the plan —
in particular the full-scope controllers `(univ, k)`.

**Geometry first.**  `R` is an amalgam of two support plans along the common face
`univ.image C.proj`.  The library's one-point extension (`isPlan_extend_one`,
`Plan.extendOnePlan`) adds a point along a fixed branch; the amalgam of a whole plan with a
prescribed one-point plan over one of its visible faces is `IsPlan.attach_one_over_face`
(`AmalgamationPlan/PlanAttachment.lean`), from the two plans and their agreement on the shared
face — so the geometry is supplied from its stated premises, and the pivot lemma above is a
necessary-condition check on the result, not a further hypothesis.  Instantiating it on the
actual context and request is the next step; it is verified before rows.

**Then the rows.**  With the plan in hand, every old and request-face row is fixed by the two
face equations, and the **first genuinely new obligation** is the rows of the new cells — the
full-scope controllers and any new mixed proper scopes, possibly several cells at one graded
index (one cell per remaining index is index completeness, not semantic adequacy): they must be
consistent with both the context's rows and the request's rows (mixed locality across the two
faces), correct for the reference data (equality form on the exact requests, inequality form on
the lower-bound requests) so that `ReadbackInputs.readback` and `CutoffBound.readback_top` read
every fresh cell back, and bountiful for **every** permitted labelling of the old and request
faces — the quantifier that fixed-inventory constructions discharged by hand (the coupled
semantics' no-go and single-row repair) and that no theorem in the repository discharges for a
domain given only as a scheme with rows.  Nothing here replaces
the context by the fixed coupled example, demands upstairs uniqueness, or adds a supply record.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization AmalgamationPlan Value ExtOrd
open CellScheme.restrictFace (toCell)

universe w

/-! ## Exact below `β`, at least `β` above -/

section LabelSplit

variable {β : Ordinal.{0}}

/-- A stage-`β` label `y` is met by the reduction of `x` exactly when `y = ⊤` and `x ≥ β`, or
`y < β` and `x = y`. -/
theorem truncExt_eq_iff_of_bound {x y : ExtOrd} (hy : y < ofOrd β ∨ y = ⊤) :
    truncExt β x = y ↔ (y = ⊤ ∧ ofOrd β ≤ x) ∨ (y < ofOrd β ∧ x = y) := by
  rcases hy with hy | rfl
  · have hne : y ≠ ⊤ := ne_top_of_lt hy
    constructor
    · intro h
      right
      refine ⟨hy, ?_⟩
      rcases ExtOrd.cases x with rfl | rfl | ⟨δ, rfl⟩
      · rw [truncExt_bot] at h; exact h
      · rw [truncExt_top] at h; exact absurd h.symm hne
      · rcases lt_or_ge δ β with hδ | hδ
        · rwa [truncExt_ofOrd_of_lt hδ] at h
        · rw [truncExt_ofOrd_of_le hδ] at h; exact absurd h.symm hne
    · rintro (⟨h, -⟩ | ⟨-, rfl⟩)
      · exact absurd h hne
      · exact truncExt_eq_self_of_lt hy
  · constructor
    · intro h
      left
      refine ⟨rfl, ?_⟩
      rcases ExtOrd.cases x with rfl | rfl | ⟨δ, rfl⟩
      · rw [truncExt_bot] at h; exact absurd h bot_ne_top
      · exact le_top
      · rcases lt_or_ge δ β with hδ | hδ
        · rw [truncExt_ofOrd_of_lt hδ] at h; exact absurd h (ofOrd_ne_top δ)
        · exact ofOrd_le_ofOrd.mpr hδ
    · rintro (⟨-, h⟩ | ⟨h, -⟩)
      · exact truncExt_eq_top_of_le h
      · exact absurd h not_top_lt

/-- **The label split on a coface**: the reduced label of an upstairs type meets a stage-`β`
request label exactly when it is the requested value (below `β`) or at least `β` (requested
`⊤`). -/
theorem reduced_label_iff {α : Ordinal.{0}} (hβ : Order.IsSuccLimit β) (hβα : β ≤ α) {m : ℕ}
    (q : S α m) (d : Cell q.scheme.scheme) {y : ExtOrd} (hy : y < ofOrd β ∨ y = ⊤) :
    (reduceType hβ hβα q).label d = y ↔
      (y = ⊤ ∧ ofOrd β ≤ q.label d) ∨ (y < ofOrd β ∧ q.label d = y) := by
  rw [reduceType_label]
  exact truncExt_eq_iff_of_bound hy

end LabelSplit

/-! ## The required domain and visible face -/

section RequiredFace

variable {γ : Ordinal.{0}} {k m : ℕ}

/-- **The requested projection forces the domain**: a projection along `f` to `P` exists only if
the face `univ.image f` is visible in the domain and the domain (with its rows) restricts to
`P`'s domain there. -/
theorem face_of_typeMap_eq_some (f : Fin k ↪ Fin m) {q : S γ m} {P : S γ k}
    (h : typeMap f q = some P) :
    ∃ hv : Finset.univ.image f ∈ q.scheme.scheme.plan, q.scheme.restrictFace f hv = P.scheme := by
  have hv : Finset.univ.image f ∈ q.scheme.scheme.plan :=
    (typeMap_isSome_iff f q).mp (by rw [h]; rfl)
  refine ⟨hv, ?_⟩
  rw [typeMap_eq_some f q hv] at h
  exact congrArg StageType.scheme (Option.some_injective _ h)

/-- **Projected correctness, cellwise**: once the face is visible and the domains match,
`typeMap f q = some P` says exactly that every cell of the face reads `P`'s label at the
corresponding cell. -/
theorem typeMap_eq_some_iff_labels (f : Fin k ↪ Fin m) (q : S γ m) (P : S γ k)
    (hv : Finset.univ.image f ∈ q.scheme.scheme.plan)
    (hs : q.scheme.restrictFace f hv = P.scheme) :
    typeMap f q = some P ↔
      ∀ i : Cell (q.scheme.restrictFace f hv).scheme,
        q.label (toCell q.scheme.scheme f hv i) = P.label (SemScheme.castCell hs i) := by
  rw [typeMap_eq_some f q hv, Option.some_inj]
  constructor
  · rintro rfl i
    rfl
  · intro h
    obtain ⟨Ps, Pl, Pb, Pr⟩ := P
    dsimp only at hs h
    subst hs
    exact StageType.ext rfl (heq_of_eq (funext fun i => h i))

end RequiredFace

/-! ## The root part of every projection is the realized reduced root -/

section RootPart

variable {M : Type w} {α β : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} (C : ReferenceContext R t reqs) (hβ : β ≤ α)

theorem castSucc_trans_onePointProj {k m : ℕ} (e : Fin k ↪ Fin m) :
    Fin.castSuccEmb.trans (onePointProj e) = e.trans Fin.castSuccEmb :=
  Function.Embedding.ext fun i => onePointProj_castSucc e i

/-- **Realized cofaces of the reduced context are cofaces** (exact consistency of the reduct). -/
theorem ReferenceContext.reduct_isCoface_of_eval (hM : R.IsModel) {y : M}
    (hy : y ∉ Set.range C.ctx) {q' : S β.1 (C.m + 1)}
    (hq' : (R.reduct hβ).eval (snoc C.ctx y hy) = some q') : IsCoface (C.reducedType hβ) q' :=
  isCoface_of_consistent (hM.consistent_reduct hβ) (C.reduct_eval_ctx hβ) hq'

/-- **The root part of any projection is the realized reduced root**: for every coface `q'` of
the reduced context and every projection `P'` of it along `onePointProj C.proj`, the initial
face of `P'` is the reduction of the root's type.  The labels of a request on the root face are
thus forced by the context alone, whatever the extension domain. -/
theorem ReferenceContext.projection_root_face (hM : R.IsModel) {p : S α.1 n}
    (hp : R.eval t = some p) {q' : S β.1 (C.m + 1)} (hc : IsCoface (C.reducedType hβ) q')
    {P' : S β.1 (n + 1)} (hP' : typeMap (onePointProj C.proj) q' = some P') :
    typeMap Fin.castSuccEmb P' = some (reduceType β.2 hβ p) := by
  rw [typeMap_trans _ _ q' P' hP', castSucc_trans_onePointProj,
    ← typeMap_trans _ _ q' _ hc]
  exact C.reduct_root_face hβ hM hp

/-- **A servable request has the reduced root as its initial face**: if some coface of the
reduced context projects to `P`, then `P`'s root face is the reduction of the root's type.  A
request violating this is unservable by any extension domain. -/
theorem ReferenceContext.request_root_compatible (hM : R.IsModel) {p : S α.1 n}
    (hp : R.eval t = some p) {P : S β.1 (n + 1)}
    (h : ∃ q' : S β.1 (C.m + 1), IsCoface (C.reducedType hβ) q' ∧
      typeMap (onePointProj C.proj) q' = some P) :
    typeMap Fin.castSuccEmb P = some (reduceType β.2 hβ p) := by
  obtain ⟨q', hc, hP⟩ := h
  exact C.projection_root_face hβ hM hp hc hP

end RootPart

/-! ## Geometry: the request face forces a pivot of the context's plan outside the root -/

section Geometry

variable {m : ℕ}

theorem image_castSuccEmb_univ :
    (Finset.univ : Finset (Fin m)).image Fin.castSuccEmb =
      (Finset.univ : Finset (Fin (m + 1))).erase (Fin.last m) := by
  ext x
  simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_erase, and_true,
    Fin.castSuccEmb_apply]
  exact Fin.exists_castSucc_eq

theorem erase_erase_eq_image_erase (b : Fin m) :
    ((Finset.univ : Finset (Fin (m + 1))).erase (Fin.last m)).erase (Fin.castSucc b) =
      ((Finset.univ : Finset (Fin m)).erase b).image Fin.castSuccEmb := by
  ext x
  simp only [Finset.mem_erase, Finset.mem_univ, and_true, Finset.mem_image,
    Fin.castSuccEmb_apply]
  constructor
  · rintro ⟨hxb, hxl⟩
    obtain ⟨y, rfl⟩ := Fin.exists_castSucc_eq.mpr hxl
    exact ⟨y, fun e => hxb (e ▸ rfl), rfl⟩
  · rintro ⟨y, hy, rfl⟩
    exact ⟨fun e => hy (Fin.castSucc_injective _ e), (Fin.castSucc_lt_last y).ne⟩

/-- **The request face forces a pivot of the context's plan outside the root**: if a domain on
`m + 1` points extends `p₀`'s domain and the request face `univ.image (onePointProj e)` is a
proper visible face, then the plan's pivots are `last` and an old point `b` outside the range of
`e`, and `univ.erase b` is a visible face of the context's own plan. -/
theorem exists_pivot_outside_root {k : ℕ} (e : Fin k ↪ Fin m) {γ : Ordinal.{0}} {p₀ : S γ m}
    {D : SemScheme (m + 1)} (hD : ExtendsDomain p₀ D) (hm : 1 ≤ m)
    (hF : Finset.univ.image (onePointProj e) ∈ D.scheme.plan)
    (hne : Finset.univ.image (onePointProj e) ≠ Finset.univ) :
    ∃ b : Fin m, b ∉ Set.range e ∧ Finset.univ.erase b ∈ p₀.scheme.scheme.plan := by
  classical
  have hcard : 2 ≤ (Finset.univ : Finset (Fin (m + 1))).card := by
    rw [Finset.card_univ, Fintype.card_fin]; omega
  obtain ⟨a, b, -, -, hab, hmax, hboth, hfull⟩ := D.scheme.isPlan.pivot_pair hcard
  have hO : (Finset.univ : Finset (Fin (m + 1))).erase (Fin.last m) ∈ D.scheme.plan := by
    rw [← image_castSuccEmb_univ]; exact hD.visible
  have hlast : Fin.last m = a ∨ Fin.last m = b :=
    (hmax (Fin.last m) (Finset.mem_univ _)).mp hO
  have hlastF : Fin.last m ∈ Finset.univ.image (onePointProj e) :=
    Finset.mem_image.mpr ⟨Fin.last k, Finset.mem_univ _, onePointProj_last e⟩
  -- the other pivot `c`
  obtain ⟨c, hcl, hcmem, hcF⟩ : ∃ c : Fin (m + 1), c ≠ Fin.last m ∧
      ((Finset.univ : Finset (Fin (m + 1))).erase (Fin.last m)).erase c ∈ D.scheme.plan ∧
      c ∉ Finset.univ.image (onePointProj e) := by
    rcases hlast with rfl | rfl
    · refine ⟨b, hab.symm, hboth, fun hbF => hne (hfull _ hF hlastF hbF)⟩
    · refine ⟨a, hab, ?_, fun haF => hne (hfull _ hF haF hlastF)⟩
      rwa [Finset.erase_right_comm]
  obtain ⟨b', rfl⟩ := Fin.exists_castSucc_eq.mpr hcl
  refine ⟨b', ?_, ?_⟩
  · rintro ⟨j, hj⟩
    apply hcF
    exact Finset.mem_image.mpr ⟨Fin.castSucc j, Finset.mem_univ _,
      by rw [onePointProj_castSucc, hj]⟩
  · rw [erase_erase_eq_image_erase] at hcmem
    have := (CellScheme.mem_restrictFace_plan D.scheme Fin.castSuccEmb hD.visible).mpr hcmem
    have hplan : (D.scheme.restrictFace Fin.castSuccEmb hD.visible).plan =
        p₀.scheme.scheme.plan :=
      congrArg (fun X : SemScheme m => X.scheme.plan) hD.restrict
    rw [hplan] at this
    exact this

end Geometry

end VaughtConjecture.Knight

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.ReferenceContextMargin
section _Consolidated_017

/-! # The reference context with the endpoint margin (notes32 §1, audit5 §1)

The construction of `exists_referenceContext` rerun (as `exists_referenceContext_graded` reruns
it) with two additions:

* a **threshold floor** `Nmin < N` (the request arity is below the threshold);
* the **endpoint margin** (1): the final High-Grade Dominance bound also includes every block
  endpoint `μ + N`, so the cap's label lies strictly above `μ + N` for every requested block.

The order of choices is the existing one and is not circular: the representatives are acquired
first, their offsets Skolemized, the threshold `N` chosen above the context arity, every offset
and the floor; only then is the cap requested above the finite maximum of the requested values,
the representative labels and the endpoints `μ + N` — all below the limit stage.  The cap is
positive.  This is exactly the model clause used before, with a larger finite bound.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}

/-- The intermediate-context view of a reference context. -/
def ReferenceContext.toCtx {reqs : List BlockRequest} (C : ReferenceContext R t reqs) : Ctx R t :=
  ⟨C.m, C.ctx, C.proj, C.proj_ctx, C.p₀, C.eval_ctx⟩

/-- A property of intermediate contexts preserved by every coface step. -/
def Ctx.StepClosed (Q : Ctx R t → Prop) : Prop :=
  ∀ (C : Ctx R t) (y : M) (hy : y ∉ Set.range C.ctx) (q : S α.1 (C.m + 1))
    (_hq : IsCoface C.p₀ q) (heval : R.eval (snoc C.ctx y hy) = some q),
    Q C → Q (C.step y hy q heval)

/-- `exists_ctx_hasCells`, carrying a step-closed property. -/
theorem exists_ctx_hasCells_pres (hM : R.IsModel) {Q : Ctx R t → Prop} (hQ : Ctx.StepClosed Q)
    (C : Ctx R t) (hC : Q C) (rs : List BlockRequest)
    (hrs : ∀ r ∈ rs, Value.IsNonSuccessor r.block ∧ r.block < α.1) :
    ∃ C' : Ctx R t, C'.HasCells rs ∧ Q C' := by
  induction rs generalizing C with
  | nil => exact ⟨C, fun r hr => by simp at hr, hC⟩
  | cons r rs ih =>
    obtain ⟨C₁, h₁, hQ₁⟩ := ih C hC fun r' hr' => hrs r' (List.mem_cons_of_mem _ hr')
    obtain ⟨hns, hlt⟩ := hrs r List.mem_cons_self
    obtain ⟨y, hy, q, ⟨Sig, hlo, hhi⟩, hcof, heval⟩ :=
      hM.uniformity C₁.ctx C₁.p₀ C₁.eval_ctx r.block hns hlt
    obtain ⟨j, hj⟩ := exists_nat_of_band hlo hhi
    refine ⟨C₁.step y hy q heval, fun r' hr' => ?_, hQ C₁ y hy q hcof heval hQ₁⟩
    rcases List.mem_cons.mp hr' with rfl | hr'
    · exact ⟨Sig, j, hj⟩
    · exact (h₁.step hcof heval) r' hr'

/-- `exists_ctx_pad`, carrying a step-closed property. -/
theorem exists_ctx_pad_pres (hM : R.IsModel) {Q : Ctx R t → Prop} (hQ : Ctx.StepClosed Q)
    (C : Ctx R t) (hC : Q C) (rs : List BlockRequest) (off : ∀ r, r ∈ rs → ℕ)
    (h : C.HasCellsWith rs off) (k : ℕ) :
    ∃ C' : Ctx R t, C'.m = C.m + k ∧ C'.HasCellsWith rs off ∧ Q C' := by
  induction k with
  | zero => exact ⟨C, rfl, h, hC⟩
  | succ k ih =>
    obtain ⟨C₁, hm, h₁, hQ₁⟩ := ih
    obtain ⟨y, hy, q, -, hcof, heval⟩ :=
      hM.highGradeDominance C₁.ctx C₁.p₀ C₁.eval_ctx 0 stage_pos
    refine ⟨C₁.step y hy q heval, ?_, h₁.step hcof heval, hQ C₁ y hy q hcof heval hQ₁⟩
    change C₁.m + 1 = C.m + (k + 1)
    omega

/-- **The reference context with the endpoint margin, from any intermediate context and carrying
any step-closed property**: the construction of `exists_referenceContext_margin` started at `C₀`
instead of the root, with the property `Q` of `C₀` retained by the final context, and the arity
equation `C.m = C.N` (the context is padded to arity `N - 1` and takes one coface step). -/
theorem exists_referenceContext_margin_from' (hM : R.IsModel) (reqs : List BlockRequest)
    (hreqs : ∀ r ∈ reqs, Value.IsNonSuccessor r.block ∧ r.block < α.1) (Nmin : ℕ)
    {Q : Ctx R t → Prop} (hQ : Ctx.StepClosed Q) (C₀ : Ctx R t) (hQ₀ : Q C₀) :
    ∃ C : ReferenceContext R t reqs, Nmin < C.N ∧ ⊥ < C.p₀.label C.capBase ∧
      (∀ r ∈ reqs, ofOrd (r.block + C.N) < C.p₀.label C.capBase) ∧ Q C.toCtx ∧ C.m = C.N := by
  classical
  -- representatives, then Skolemize their offsets
  obtain ⟨C₁, h₁, hQ₁⟩ := exists_ctx_hasCells_pres hM hQ C₀ hQ₀ reqs hreqs
  choose cell₁ off hcell₁ using h₁
  have h₁' : C₁.HasCellsWith reqs off := fun r hr => ⟨cell₁ r hr, hcell₁ r hr⟩
  -- the threshold: above the context arity, every offset, and the floor
  let offs : List ℕ := reqs.attach.map fun x => off x.1 x.2
  let N : ℕ := C₁.m + 1 + natMax offs + natMax (reqs.map fun r => r.offset) + Nmin
  have hN_off : ∀ r (hr : r ∈ reqs), off r hr < N := by
    intro r hr
    have : off r hr ≤ natMax offs :=
      le_natMax (List.mem_map.mpr ⟨⟨r, hr⟩, List.mem_attach _ _, rfl⟩)
    omega
  have hN_req : ∀ r ∈ reqs, r.offset < N := by
    intro r hr
    have : r.offset ≤ natMax (reqs.map fun r => r.offset) :=
      le_natMax (List.mem_map_of_mem hr)
    omega
  have hNmin : Nmin < N := by omega
  -- pad to arity `N - 1`
  obtain ⟨C₂, hm₂, h₂, hQ₂⟩ := exists_ctx_pad_pres hM hQ C₁ hQ₁ reqs off h₁' (N - 1 - C₁.m)
  have hm₂' : C₂.m + 1 = N := by omega
  -- the cap: high-grade dominance above every requested value, every representative label,
  -- and every block endpoint `μ + N`
  let vals : List Ordinal.{0} :=
    (reqs.map fun r => r.value) ++
      (reqs.attach.map fun x => x.1.block + ((off x.1 x.2 : ℕ) : Ordinal.{0})) ++
      (reqs.map fun r => r.block + (N : Ordinal.{0}))
  have hvals : ∀ a ∈ vals, a < α.1 := by
    intro a ha
    rcases List.mem_append.mp ha with ha | ha
    · rcases List.mem_append.mp ha with ha | ha
      · obtain ⟨r, hr, rfl⟩ := List.mem_map.mp ha
        exact add_nat_lt_stage (hreqs r hr).2 r.offset
      · obtain ⟨x, -, rfl⟩ := List.mem_map.mp ha
        exact add_nat_lt_stage (hreqs x.1 x.2).2 _
    · obtain ⟨r, hr, rfl⟩ := List.mem_map.mp ha
      exact add_nat_lt_stage (hreqs r hr).2 N
  have hγ : listMax vals < α.1 := listMax_lt stage_pos hvals
  obtain ⟨y, hy, q, ⟨cap, hcapg, hcapl⟩, hcof, heval⟩ :=
    hM.highGradeDominance C₂.ctx C₂.p₀ C₂.eval_ctx (listMax vals) hγ
  let C₃ := C₂.step y hy q heval
  have h₃ : ∀ r (hr : r ∈ reqs), ∃ c : Cell q.scheme.scheme,
      q.label c = ofOrd (r.block + off r hr) := h₂.step hcof heval
  choose cell₃ hcell₃ using h₃
  -- totalize over blocks
  let repBase : Ordinal.{0} → Cell q.scheme.scheme := totalize reqs cell₃ cap
  let repOff : Ordinal.{0} → ℕ := totalize reqs off 0
  have hrep_label : ∀ μ (h : ∃ r ∈ reqs, r.block = μ),
      q.label (repBase μ) = ofOrd (μ + repOff μ) := by
    intro μ h
    change q.label (totalize reqs cell₃ cap μ) =
      ofOrd (μ + ((totalize reqs off 0 μ : ℕ) : Ordinal.{0}))
    rw [totalize_of_ex reqs cell₃ cap h, totalize_of_ex reqs off 0 h]
    have e := hcell₃ (pick reqs μ h) (pick_mem reqs μ h)
    rw [pick_block reqs μ h] at e
    exact e
  have hoff_lt : ∀ μ (h : ∃ r ∈ reqs, r.block = μ), repOff μ < N := by
    intro μ h
    change totalize reqs off 0 μ < N
    rw [totalize_of_ex reqs off 0 h]
    exact hN_off _ _
  have hrep_le : ∀ μ (h : ∃ r ∈ reqs, r.block = μ), q.label (repBase μ) ≤ q.label cap := by
    intro μ h
    rw [hrep_label μ h]
    have hmem : μ + ((repOff μ : ℕ) : Ordinal.{0}) ∈ vals := by
      refine List.mem_append_left _ (List.mem_append_right _ (List.mem_map.mpr
        ⟨⟨pick reqs μ h, pick_mem reqs μ h⟩, List.mem_attach _ _, ?_⟩))
      change (pick reqs μ h).block +
          ((off (pick reqs μ h) (pick_mem reqs μ h) : ℕ) : Ordinal.{0}) =
        μ + ((totalize reqs off 0 μ : ℕ) : Ordinal.{0})
      rw [totalize_of_ex reqs off 0 h, pick_block reqs μ h]
    exact le_of_lt (lt_of_le_of_lt (ofOrd_le_ofOrd.mpr (le_listMax (l := vals) hmem)) hcapl)
  refine ⟨⟨C₃.m, C₃.ctx, C₃.proj, C₃.proj_ctx, C₃.p₀, C₃.eval_ctx, N, cap, ?_, ?_,
    repBase, repOff, ?_, ?_, ?_, hN_req⟩, hNmin, ?_, ?_, hQ C₂ y hy q hcof heval hQ₂, hm₂'⟩
  · change q.scheme.scheme.grade cap = N
    rw [hcapg]; exact hm₂'
  · intro r hr
    change ofOrd r.value < q.label cap
    exact lt_of_le_of_lt (ofOrd_le_ofOrd.mpr (le_listMax (l := vals)
      (List.mem_append_left _ (List.mem_append_left _ (List.mem_map_of_mem hr))))) hcapl
  · intro r hr; exact hrep_label r.block ⟨r, hr, rfl⟩
  · intro r hr; exact hoff_lt r.block ⟨r, hr, rfl⟩
  · intro r hr; exact hrep_le r.block ⟨r, hr, rfl⟩
  · exact (bot_lt_ofOrd _).trans hcapl
  · intro r hr
    change ofOrd (r.block + (N : Ordinal.{0})) < q.label cap
    exact lt_of_le_of_lt (ofOrd_le_ofOrd.mpr (le_listMax (l := vals)
      (List.mem_append_right _ (List.mem_map_of_mem hr)))) hcapl

/-- **The reference context with the endpoint margin, from any intermediate context and carrying
any step-closed property** (the arity equation of `exists_referenceContext_margin_from'`
dropped). -/
theorem exists_referenceContext_margin_from (hM : R.IsModel) (reqs : List BlockRequest)
    (hreqs : ∀ r ∈ reqs, Value.IsNonSuccessor r.block ∧ r.block < α.1) (Nmin : ℕ)
    {Q : Ctx R t → Prop} (hQ : Ctx.StepClosed Q) (C₀ : Ctx R t) (hQ₀ : Q C₀) :
    ∃ C : ReferenceContext R t reqs, Nmin < C.N ∧ ⊥ < C.p₀.label C.capBase ∧
      (∀ r ∈ reqs, ofOrd (r.block + C.N) < C.p₀.label C.capBase) ∧ Q C.toCtx := by
  obtain ⟨C, h1, h2, h3, h4, -⟩ := exists_referenceContext_margin_from' hM reqs hreqs Nmin hQ C₀ hQ₀
  exact ⟨C, h1, h2, h3, h4⟩

/-- **The reference context with the endpoint margin and the arity equation `m = N`**: the
construction pads to arity `N - 1` and takes one coface step carrying the cap, so the acquired
context has exactly the threshold arity. -/
theorem exists_referenceContext_margin' (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (reqs : List BlockRequest)
    (hreqs : ∀ r ∈ reqs, Value.IsNonSuccessor r.block ∧ r.block < α.1) (Nmin : ℕ) :
    ∃ C : ReferenceContext R t reqs, Nmin < C.N ∧ ⊥ < C.p₀.label C.capBase ∧
      (∀ r ∈ reqs, ofOrd (r.block + C.N) < C.p₀.label C.capBase) ∧ C.m = C.N := by
  obtain ⟨C, h1, h2, h3, -, h5⟩ := exists_referenceContext_margin_from' hM reqs hreqs Nmin
    (Q := fun _ => True) (fun _ _ _ _ _ _ _ => trivial) (Ctx.root p hp) trivial
  exact ⟨C, h1, h2, h3, h5⟩

/-- **The reference context with the endpoint margin**: `exists_referenceContext` with the
threshold above `Nmin` and the cap strictly above every block endpoint `μ + N`. -/
theorem exists_referenceContext_margin (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (reqs : List BlockRequest)
    (hreqs : ∀ r ∈ reqs, Value.IsNonSuccessor r.block ∧ r.block < α.1) (Nmin : ℕ) :
    ∃ C : ReferenceContext R t reqs, Nmin < C.N ∧ ⊥ < C.p₀.label C.capBase ∧
      ∀ r ∈ reqs, ofOrd (r.block + C.N) < C.p₀.label C.capBase := by
  obtain ⟨C, h1, h2, h3, -⟩ := exists_referenceContext_margin_from hM reqs hreqs Nmin
    (Q := fun _ => True) (fun _ _ _ _ _ _ _ => trivial) (Ctx.root p hp) trivial
  exact ⟨C, h1, h2, h3⟩

end VaughtConjecture.Knight

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.RequestAttachment
section _Consolidated_018

/-! # The common plan of the actual context and one requested one-point extension

`IsPlan.attach_one_over_face` (`AmalgamationPlan/PlanAttachment.lean`) attaches a prescribed
one-point plan over a visible face of a plan, retaining both plans literally.  This module
instantiates it on the actual model-produced reference context `C` and a requested reduced
one-point type `P` over the root:

* the **context plan** is embedded on the old coordinates (`Fin.castSuccEmb`);
* the **request plan** is embedded on the root coordinates plus the fresh point
  (`onePointProj C.proj`), its domain being the root face plus `last`
  (`univ_image_onePointProj`);
* their **agreement on the shared root face** is derived from the request's root compatibility
  (`typeMap castSucc P = some (reduce p)`) and the context's exact consistency
  (`typeMap C.proj C.p₀ = some p`): both restrict to the root's own plan, pushed
  (`plan_of_typeMap_eq_some`, `restrictPlan_image`);
* the result (`exists_common_plan`) is a support plan on all `C.m + 1` points in which the old
  face and the request face are visible and carry the context's and the request's plans
  **exactly** (`restrictPlan` equalities); in the form the explicit one-point extension of cell
  schemes consumes, `common_plan_hface`.

The pivot lemma (`exists_pivot_outside_root`) remains a necessary-condition check on any such
plan; it is not a hypothesis here — the attachment theorem supplies the geometry from the two
plans and their agreement.  For a whole finite candidate envelope rather than one fresh point,
`IsPlan.amalgamate` (#344) attaches two support plans agreeing on a common visible overlap on
their literal union; the one-point form is what one requested projection needs.

**The cell inventory** (`requestInventory`, over the common plan, by the explicit one-point
extension `CellScheme.extendOneWith`): the old cells, the request's **fresh cells** (those
containing the fresh point, pushed along `onePointProj e`), and one cell per **remaining graded
index** — in the plan, containing the fresh point, not inside the request face.  It is complete
(`requestInventory_complete`, from the context's and the request's completeness), its old face
is literally the context's domain (`requestInventory_old_face`), its request face is visible
and carries the request's plan (`requestInventory_request_face`), each fresh request cell sits
at its pushed graded index (`cell_freshCell`, injectively), and every cell is an old cell, a
fresh request cell, or a remaining-index cell (`requestInventory_cases`); the fresh request
cells are visible on the request face, the remaining-index cells are not, and an old cell is
visible on the request face exactly when it is visible on the root face of the context
(`scope_castAdd_subset_iff`).  Over the actual context and request:
`ReferenceContext.exists_requestInventory`, and the **shared root with rows**
(`ReferenceContext.shared_root`): the context's domain restricted to the root face and the
request's domain restricted to its initial face are both the root's domain, rows included, so
the rows the two faces prescribe agree on the shared root.

## Where this stops: the first genuinely new mixed-semantic obligation

The rows of the old cells and of the request's fresh cells are prescribed by the two faces (the
old face literally; the request face through the fresh-cell embedding and the shared root), and
they agree where both apply.  Not prescribed by anything are the rows of the **remaining-index
cells**: the full-scope controllers `(univ, k)` and every new mixed proper scope containing the
fresh point outside the request face.  Their rows must be consistent with the context's rows
and with the request's rows at once (mixed locality across the two faces), correct for the
reference data (equality on the exact requests, inequality on the lower-bound requests), and
bountiful for **every** permitted labelling of the two faces.  Two qualifications are part of
the obligation, not resolved by the inventory: one cell per remaining index is index
completeness, not semantic adequacy — owned witnesses or availability may require several cells
at one index — and the mixed proper scopes need the same work as the full-scope controllers.
`ReducedDeterminingProbe` (#343) is a template for a small determining set of probes; its proof
uses the fixed repaired scheme and does not transfer to this inventory.  No supply record is
added; nothing replaces the context by the fixed coupled example.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization AmalgamationPlan Value ExtOrd

universe w

/-! ## Plans of faces -/

section PlanImage

/-- Restriction commutes with the image along an injection. -/
theorem restrictPlan_image {ι κ : Type*} [DecidableEq ι] [DecidableEq κ] (g : ι ↪ κ)
    (S : Finset (Finset ι)) (T : Finset ι) :
    Plan.restrictPlan (S.image (Finset.image g)) (T.image g) =
      (Plan.restrictPlan S T).image (Finset.image g) := by
  ext U
  simp only [Plan.restrictPlan, Finset.mem_inter, Finset.mem_powerset, Finset.mem_image]
  constructor
  · rintro ⟨⟨V, hV, rfl⟩, hsub⟩
    exact ⟨V, ⟨hV, (Finset.image_subset_image_iff g.injective).mp hsub⟩, rfl⟩
  · rintro ⟨V, ⟨hV, hVT⟩, rfl⟩
    exact ⟨⟨V, hV, rfl⟩, Finset.image_subset_image hVT⟩

variable {k m : ℕ}

/-- The image of a restricted scheme's plan is the restriction of the plan to the face. -/
theorem image_restrictFace_plan (D : CellScheme (ι := Fin m) Finset.univ) (f : Fin k ↪ Fin m)
    (hr : Finset.univ.image f ∈ D.plan) :
    (D.restrictFace f hr).plan.image (Finset.image f) =
      Plan.restrictPlan D.plan (Finset.univ.image f) := by
  ext S
  simp only [Finset.mem_image, CellScheme.mem_restrictFace_plan D f hr, Plan.restrictPlan,
    Finset.mem_inter, Finset.mem_powerset]
  constructor
  · rintro ⟨T, hT, rfl⟩
    exact ⟨hT, Finset.image_subset_image (Finset.subset_univ T)⟩
  · rintro ⟨hS, hsub⟩
    obtain ⟨T, -, rfl⟩ := Finset.subset_image_iff.mp hsub
    exact ⟨T, hS, rfl⟩

/-- **The plan of a projection**: if `q` projects along `f` to `P`, then `P`'s plan, pushed
along `f`, is the restriction of `q`'s plan to the face. -/
theorem plan_of_typeMap_eq_some {γ : Ordinal.{0}} (f : Fin k ↪ Fin m) {q : S γ m} {P : S γ k}
    (h : typeMap f q = some P) :
    P.scheme.scheme.plan.image (Finset.image f) =
      Plan.restrictPlan q.scheme.scheme.plan (Finset.univ.image f) := by
  obtain ⟨hv, hs⟩ := face_of_typeMap_eq_some f h
  rw [← image_restrictFace_plan q.scheme.scheme f hv]
  have : (q.scheme.restrictFace f hv).scheme.plan = P.scheme.scheme.plan :=
    congrArg (fun X : SemScheme k => X.scheme.plan) hs
  rw [← this]
  rfl

theorem univ_image_onePointProj (e : Fin k ↪ Fin m) :
    (Finset.univ : Finset (Fin (k + 1))).image (onePointProj e) =
      Finset.univ.image (e.trans Fin.castSuccEmb) ∪ {Fin.last m} := by
  ext x
  simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_union, Finset.mem_singleton]
  constructor
  · rintro ⟨i, rfl⟩
    induction i using Fin.lastCases with
    | last => exact Or.inr (onePointProj_last e)
    | cast i => exact Or.inl ⟨i, (onePointProj_castSucc e i).symm⟩
  · rintro (⟨i, rfl⟩ | rfl)
    · exact ⟨Fin.castSucc i, onePointProj_castSucc e i⟩
    · exact ⟨Fin.last k, onePointProj_last e⟩

theorem image_castSuccEmb_union_last :
    (Finset.univ : Finset (Fin m)).image Fin.castSuccEmb ∪ {Fin.last m} = Finset.univ := by
  rw [image_castSuccEmb_univ, Finset.union_comm, ← Finset.insert_eq,
    Finset.insert_erase (Finset.mem_univ _)]

end PlanImage

/-! ## The common plan over the actual context -/

section Attach

variable {M : Type w} {α β : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} (C : ReferenceContext R t reqs) (hβ : β ≤ α)

/-- **The root face is visible in the context** (exact consistency of the model). -/
theorem ReferenceContext.typeMap_proj (hM : R.IsModel) {p : S α.1 n} (hp : R.eval t = some p) :
    typeMap C.proj C.p₀ = some p := by
  have h := hM.consistent C.ctx C.p₀ C.proj C.eval_ctx
  rw [C.proj_ctx, hp] at h
  exact h.symm

/-- **The common plan**: a support plan on the context's points plus the fresh point in which
the old face carries the context's plan and the request face carries the request's plan,
both exactly.  From `IsPlan.attach_one_over_face`, with the agreement on the shared root face
derived from the request's root compatibility and the context's exact consistency. -/
theorem ReferenceContext.exists_common_plan (hM : R.IsModel) {p : S α.1 n}
    (hp : R.eval t = some p) {P : S β.1 (n + 1)}
    (hroot : typeMap Fin.castSuccEmb P = some (reduceType β.2 hβ p)) :
    ∃ Rp : Finset (Finset (Fin (C.m + 1))), Plan.IsPlan Finset.univ Rp ∧
      Finset.univ.image Fin.castSuccEmb ∈ Rp ∧
      Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
        C.p₀.scheme.scheme.plan.image (Finset.image Fin.castSuccEmb) ∧
      Finset.univ.image (onePointProj C.proj) ∈ Rp ∧
      Plan.restrictPlan Rp (Finset.univ.image (onePointProj C.proj)) =
        P.scheme.scheme.plan.image (Finset.image (onePointProj C.proj)) := by
  classical
  -- the context plan on the old coordinates
  have hP : Plan.IsPlan (Finset.univ.image Fin.castSuccEmb)
      (C.p₀.scheme.scheme.plan.image (Finset.image Fin.castSuccEmb)) :=
    Plan.isPlan_image _ C.p₀.scheme.scheme.isPlan
  have hpt := C.typeMap_proj hM hp
  obtain ⟨hvroot, -⟩ := face_of_typeMap_eq_some C.proj hpt
  -- the root face, on the old coordinates
  have hcomp : ((Finset.univ : Finset (Fin n)).image C.proj).image Fin.castSuccEmb =
      Finset.univ.image (C.proj.trans Fin.castSuccEmb) := by
    rw [Finset.image_image]; rfl
  have hB : Finset.univ.image (C.proj.trans Fin.castSuccEmb) ∈
      C.p₀.scheme.scheme.plan.image (Finset.image Fin.castSuccEmb) :=
    Finset.mem_image.mpr ⟨Finset.univ.image C.proj, hvroot, hcomp⟩
  have hx : Fin.last C.m ∉ (Finset.univ : Finset (Fin C.m)).image Fin.castSuccEmb := by
    rw [image_castSuccEmb_univ]; exact Finset.notMem_erase _ _
  -- the request plan on the root coordinates plus the fresh point
  have hQ : Plan.IsPlan (Finset.univ.image (C.proj.trans Fin.castSuccEmb) ∪ {Fin.last C.m})
      (P.scheme.scheme.plan.image (Finset.image (onePointProj C.proj))) := by
    rw [← univ_image_onePointProj]
    exact Plan.isPlan_image _ P.scheme.scheme.isPlan
  obtain ⟨hvP, -⟩ := face_of_typeMap_eq_some Fin.castSuccEmb hroot
  have hcomp' : ((Finset.univ : Finset (Fin n)).image Fin.castSuccEmb).image (onePointProj C.proj)
      = Finset.univ.image (C.proj.trans Fin.castSuccEmb) := by
    rw [Finset.image_image]
    congr 1
    funext i
    exact onePointProj_castSucc C.proj i
  have hBQ : Finset.univ.image (C.proj.trans Fin.castSuccEmb) ∈
      P.scheme.scheme.plan.image (Finset.image (onePointProj C.proj)) :=
    Finset.mem_image.mpr ⟨Finset.univ.image Fin.castSuccEmb, hvP, hcomp'⟩
  -- agreement on the shared root face: both restrict to the root's plan, pushed
  have hL : Plan.restrictPlan (P.scheme.scheme.plan.image (Finset.image (onePointProj C.proj)))
        (Finset.univ.image (C.proj.trans Fin.castSuccEmb)) =
      p.scheme.scheme.plan.image (Finset.image (C.proj.trans Fin.castSuccEmb)) := by
    rw [← hcomp', restrictPlan_image, ← plan_of_typeMap_eq_some Fin.castSuccEmb hroot,
      Finset.image_image]
    change p.scheme.scheme.plan.image
      (Finset.image (onePointProj C.proj) ∘ Finset.image Fin.castSuccEmb) = _
    congr 1
    funext V
    change (V.image Fin.castSuccEmb).image (onePointProj C.proj) = _
    rw [Finset.image_image]
    congr 1
    funext i
    exact onePointProj_castSucc C.proj i
  have hR' : Plan.restrictPlan (C.p₀.scheme.scheme.plan.image (Finset.image Fin.castSuccEmb))
        (Finset.univ.image (C.proj.trans Fin.castSuccEmb)) =
      p.scheme.scheme.plan.image (Finset.image (C.proj.trans Fin.castSuccEmb)) := by
    rw [← hcomp, restrictPlan_image, ← plan_of_typeMap_eq_some C.proj hpt, Finset.image_image]
    congr 1
    funext V
    change (V.image C.proj).image Fin.castSuccEmb = _
    rw [Finset.image_image]
    rfl
  have hres := hL.trans hR'.symm
  obtain ⟨Rp, hR, hAR, hRA, hBR, hRB⟩ := hP.attach_one_over_face hB hx hQ hBQ hres
  rw [image_castSuccEmb_union_last] at hR
  rw [← univ_image_onePointProj] at hBR hRB
  exact ⟨Rp, hR, hAR, hRA, hBR, hRB⟩

/-- The retained old face, in the form the explicit one-point extension of cell schemes
consumes: a face of the context's points is visible in the common plan exactly when it is
visible in the context's plan. -/
theorem common_plan_hface {m : ℕ} {Rp : Finset (Finset (Fin (m + 1)))}
    {P₀ : Finset (Finset (Fin m))}
    (hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
      P₀.image (Finset.image Fin.castSuccEmb)) :
    ∀ B : Finset (Fin m), B.image Fin.castSuccEmb ∈ Rp ↔ B ∈ P₀ := by
  intro B
  have hsub : B.image Fin.castSuccEmb ⊆ Finset.univ.image Fin.castSuccEmb :=
    Finset.image_subset_image (Finset.subset_univ B)
  constructor
  · intro h
    have : B.image Fin.castSuccEmb ∈ Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) :=
      Finset.mem_inter.mpr ⟨h, Finset.mem_powerset.mpr hsub⟩
    rw [hRA, Finset.mem_image] at this
    obtain ⟨B', hB', e⟩ := this
    rwa [(Finset.image_injective Fin.castSuccEmb.injective) e] at hB'
  · intro h
    have : B.image Fin.castSuccEmb ∈ Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) := by
      rw [hRA]; exact Finset.mem_image_of_mem _ h
    exact (Finset.mem_inter.mp this).1

end Attach

/-! ## The cell inventory: old cells, the request's fresh cells, one cell per remaining index

`requestInventory` is the explicit one-point extension (`CellScheme.extendOneWith`) of the
context scheme `X` along the common plan, with two kinds of new cells: the request's **fresh
cells** (those containing the fresh point, pushed along `onePointProj e`) and one cell per
remaining graded index of the plan that contains the fresh point but is **not** inside the
request face (`OutsideIndex`).  Index completeness is by construction; the old face is literal;
the request face carries the request's plan and each fresh request cell sits at its pushed
graded index.  What this does **not** decide is semantic adequacy at the outside indices:
whether one cell per index suffices, and which rows those cells carry. -/

section Inventory

open CellScheme
open CellScheme.restrictFace (pushGraded)

variable {m n : ℕ} (X : CellScheme (ι := Fin m) Finset.univ)
  (Y : CellScheme (ι := Fin (n + 1)) Finset.univ) (e : Fin n ↪ Fin m)
  (Rp : Finset (Finset (Fin (m + 1)))) (hR : Plan.IsPlan Finset.univ Rp)
  (hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    X.plan.image (Finset.image Fin.castSuccEmb))
  (hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) =
    Y.plan.image (Finset.image (onePointProj e)))

/-- The request's fresh cells: those whose scope contains the fresh point. -/
abbrev FreshReq : Type := {c : Cell Y // Fin.last n ∈ Y.scope c}

/-- The remaining graded indices: in the common plan, containing the fresh point, not inside the
request face. -/
abbrev OutsideIndex : Type :=
  {BJ : Finset (Fin (m + 1)) × ℕ // BJ ∈ (Plan.gradedPlan Rp).filter
    (fun BJ => Fin.last m ∈ BJ.1 ∧ ¬ BJ.1 ⊆ Finset.univ.image (onePointProj e))}

/-- The new cells' graded indices. -/
def newIndex : FreshReq Y ⊕ OutsideIndex e Rp → Finset (Fin (m + 1)) × ℕ
  | Sum.inl c => pushGraded (onePointProj e) (Y.cell c.1)
  | Sum.inr BJ => BJ.1

include hRB in
theorem newIndex_mem (x : FreshReq Y ⊕ OutsideIndex e Rp) :
    newIndex Y e Rp x ∈ Plan.gradedPlan Rp := by
  classical
  rcases x with c | BJ
  · have hmem : (Y.scope c.1).image (onePointProj e) ∈ Rp := by
      have : (Y.scope c.1).image (onePointProj e) ∈
          Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) := by
        rw [hRB]; exact Finset.mem_image_of_mem _ (Y.scope_mem_plan c.1)
      exact (Finset.mem_inter.mp this).1
    have h := Plan.mem_gradedPlan.mp (Y.cell_mem c.1)
    refine Plan.mem_gradedPlan.mpr ⟨hmem, h.2.1, ?_⟩
    change (Y.cell c.1).2 ≤ ((Y.cell c.1).1.image (onePointProj e)).card
    rw [Finset.card_image_of_injective _ (onePointProj e).injective]
    exact h.2.2
  · exact (Finset.mem_filter.mp BJ.2).1

theorem newIndex_last (x : FreshReq Y ⊕ OutsideIndex e Rp) :
    Fin.last m ∈ (newIndex Y e Rp x).1 := by
  rcases x with c | BJ
  · exact Finset.mem_image.mpr ⟨Fin.last n, c.2, onePointProj_last e⟩
  · exact (Finset.mem_filter.mp BJ.2).2.1

/-- **The cell inventory** over the common plan. -/
noncomputable def requestInventory : CellScheme (ι := Fin (m + 1)) Finset.univ :=
  extendOneWith X Rp hR (common_plan_hface hRA) (newIndex Y e Rp) (newIndex_mem Y e Rp hRB)

variable {X Y e Rp hR hRA hRB}

theorem requestInventory_plan : (requestInventory X Y e Rp hR hRA hRB).plan = Rp := rfl

/-- The fresh point of the request face comes only from the request's fresh point. -/
theorem last_mem_of_mem_image {S : Finset (Fin (n + 1))}
    (h : Fin.last m ∈ S.image (onePointProj e)) : Fin.last n ∈ S := by
  obtain ⟨i, hi, hgi⟩ := Finset.mem_image.mp h
  induction i using Fin.lastCases with
  | last => exact hi
  | cast i =>
    rw [onePointProj_castSucc] at hgi
    exact absurd hgi (Fin.castSucc_ne_last _)

/-- **Index completeness**, from the context's and the request's. -/
theorem requestInventory_complete (hX : X.IsComplete) (hY : Y.IsComplete) :
    (requestInventory X Y e Rp hR hRA hRB).IsComplete := by
  classical
  refine IsComplete.extendOneWith hX fun BJ hBJ hlast => ?_
  by_cases hF : BJ.1 ⊆ Finset.univ.image (onePointProj e)
  · -- inside the request face: a fresh request cell at that index
    have h := Plan.mem_gradedPlan.mp hBJ
    have hmem : BJ.1 ∈ Y.plan.image (Finset.image (onePointProj e)) := by
      rw [← hRB]
      exact Finset.mem_inter.mpr ⟨h.1, Finset.mem_powerset.mpr hF⟩
    obtain ⟨S, hS, hSB⟩ := Finset.mem_image.mp hmem
    obtain ⟨c, hc⟩ := hY (S, BJ.2) (Plan.mem_gradedPlan.mpr ⟨hS, h.2.1, by
      have := h.2.2
      rwa [← hSB, Finset.card_image_of_injective _ (onePointProj e).injective] at this⟩)
    refine ⟨Sum.inl ⟨c, ?_⟩, ?_⟩
    · change Fin.last n ∈ (Y.cell c).1
      rw [hc]
      exact last_mem_of_mem_image (hSB.symm ▸ hlast)
    · change pushGraded (onePointProj e) (Y.cell c) = BJ
      rw [hc]
      exact Prod.ext hSB rfl
  · exact ⟨Sum.inr ⟨BJ, Finset.mem_filter.mpr ⟨hBJ, hlast, hF⟩⟩, rfl⟩

/-- **The old face is literal.** -/
theorem requestInventory_old_face :
    (requestInventory X Y e Rp hR hRA hRB).restrictFace Fin.castSuccEmb extendOneWith_visible
      = X :=
  restrictFace_extendOneWith (newIndex_last Y e Rp)

/-- **The request face is visible and carries the request's plan.** -/
theorem requestInventory_request_face :
    Finset.univ.image (onePointProj e) ∈ (requestInventory X Y e Rp hR hRA hRB).plan ∧
      Plan.restrictPlan (requestInventory X Y e Rp hR hRA hRB).plan
        (Finset.univ.image (onePointProj e)) = Y.plan.image (Finset.image (onePointProj e)) := by
  refine ⟨?_, hRB⟩
  have : Finset.univ.image (onePointProj e) ∈
      Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) := by
    rw [hRB]
    exact Finset.mem_image_of_mem _ Y.isPlan.domain_mem
  exact (Finset.mem_inter.mp this).1

/-- The request's fresh cells, as cells of the inventory. -/
noncomputable def freshCell (c : FreshReq Y) : Cell (requestInventory X Y e Rp hR hRA hRB) :=
  Fin.natAdd X.card (Fintype.equivFin (FreshReq Y ⊕ OutsideIndex e Rp) (Sum.inl c))

/-- The remaining-index cells. -/
noncomputable def outsideCell (b : OutsideIndex e Rp) :
    Cell (requestInventory X Y e Rp hR hRA hRB) :=
  Fin.natAdd X.card (Fintype.equivFin (FreshReq Y ⊕ OutsideIndex e Rp) (Sum.inr b))

/-- **Each fresh request cell sits at its pushed graded index.** -/
theorem cell_freshCell (c : FreshReq Y) :
    (requestInventory X Y e Rp hR hRA hRB).cell (freshCell c) =
      pushGraded (onePointProj e) (Y.cell c.1) := by
  unfold freshCell requestInventory
  rw [extendOneWith_cell_natAdd, Equiv.symm_apply_apply]
  rfl

theorem cell_outsideCell (b : OutsideIndex e Rp) :
    (requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b) = b.1 := by
  unfold outsideCell requestInventory
  rw [extendOneWith_cell_natAdd, Equiv.symm_apply_apply]
  rfl

theorem freshCell_injective :
    Function.Injective (freshCell (hR := hR) (hRA := hRA) (hRB := hRB) :
      FreshReq Y → Cell (requestInventory X Y e Rp hR hRA hRB)) := by
  intro c c' h
  unfold freshCell at h
  have := Fin.natAdd_injective _ _ h
  exact Sum.inl_injective ((Fintype.equivFin _).injective this)

/-- **Every cell** is an old cell, a fresh request cell, or a remaining-index cell. -/
theorem requestInventory_cases (d : Cell (requestInventory X Y e Rp hR hRA hRB)) :
    (∃ i : Cell X, d = Fin.castAdd _ i) ∨ (∃ c, d = freshCell c) ∨ ∃ b, d = outsideCell b := by
  induction d using Fin.addCases with
  | left i => exact Or.inl ⟨i, rfl⟩
  | right j =>
    rcases hx : (Fintype.equivFin (FreshReq Y ⊕ OutsideIndex e Rp)).symm j with c | b
    · refine Or.inr (Or.inl ⟨c, ?_⟩)
      unfold freshCell
      rw [← hx, Equiv.apply_symm_apply]
    · refine Or.inr (Or.inr ⟨b, ?_⟩)
      unfold outsideCell
      rw [← hx, Equiv.apply_symm_apply]

/-- A fresh request cell is visible on the request face. -/
theorem scope_freshCell_subset (c : FreshReq Y) :
    (requestInventory X Y e Rp hR hRA hRB).scope (freshCell c) ⊆
      Finset.univ.image (onePointProj e) := by
  change ((requestInventory X Y e Rp hR hRA hRB).cell (freshCell c)).1 ⊆ _
  rw [cell_freshCell]
  exact Finset.image_subset_image (Finset.subset_univ _)

/-- A remaining-index cell is **not** visible on the request face. -/
theorem scope_outsideCell_not_subset (b : OutsideIndex e Rp) :
    ¬ (requestInventory X Y e Rp hR hRA hRB).scope (outsideCell b) ⊆
      Finset.univ.image (onePointProj e) := by
  change ¬ ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)).1 ⊆ _
  rw [cell_outsideCell]
  exact (Finset.mem_filter.mp b.2).2.2

/-- An old cell is visible on the request face exactly when it is visible on the root face of
the context. -/
theorem scope_castAdd_subset_iff (i : Cell X) :
    (requestInventory X Y e Rp hR hRA hRB).scope (Fin.castAdd _ i) ⊆
        Finset.univ.image (onePointProj e) ↔
      X.scope i ⊆ Finset.univ.image e := by
  unfold requestInventory
  rw [extendOneWith_scope_castAdd]
  constructor
  · intro h x hx
    have hmem := h (Finset.mem_image_of_mem _ hx)
    obtain ⟨y, -, hy⟩ := Finset.mem_image.mp hmem
    induction y using Fin.lastCases with
    | last =>
      rw [onePointProj_last] at hy
      exact absurd hy.symm (Fin.castSucc_ne_last x)
    | cast y =>
      rw [onePointProj_castSucc] at hy
      have hyx : e y = x := Fin.castSucc_injective _ (hy.trans (Fin.castSuccEmb_apply x))
      exact Finset.mem_image.mpr ⟨y, Finset.mem_univ _, hyx⟩
  · intro h x hx
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨z, -, rfl⟩ := Finset.mem_image.mp (h hy)
    exact Finset.mem_image.mpr ⟨Fin.castSucc z, Finset.mem_univ _, onePointProj_castSucc e z⟩

end Inventory

/-! ## Over the actual context -/

section Actual

open CellScheme
open CellScheme.restrictFace (pushGraded)

variable {M : Type w} {α β : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} (C : ReferenceContext R t reqs) (hβ : β ≤ α)

/-- **The shared root, with rows**: the context's domain restricted to the root face and the
request's domain restricted to its initial face are both the root's domain — as domains with
semantics, rows included.  So the rows prescribed by the two faces agree on the shared root. -/
theorem ReferenceContext.shared_root (hM : R.IsModel) {p : S α.1 n} (hp : R.eval t = some p)
    {P : S β.1 (n + 1)} (hroot : typeMap Fin.castSuccEmb P = some (reduceType β.2 hβ p)) :
    (∃ hv, C.p₀.scheme.restrictFace C.proj hv = p.scheme) ∧
      ∃ hv', P.scheme.restrictFace Fin.castSuccEmb hv' = p.scheme :=
  ⟨face_of_typeMap_eq_some C.proj (C.typeMap_proj hM hp),
    face_of_typeMap_eq_some Fin.castSuccEmb hroot⟩

/-- **The inventory over the actual context and request**: a complete cell scheme on the
context's points plus the fresh point, whose old face is literally the context's domain, whose
request face is visible and carries the request's plan, and in which every fresh request cell
sits at its pushed graded index. -/
theorem ReferenceContext.exists_requestInventory (hM : R.IsModel) {p : S α.1 n}
    (hp : R.eval t = some p) {P : S β.1 (n + 1)}
    (hroot : typeMap Fin.castSuccEmb P = some (reduceType β.2 hβ p)) :
    ∃ (D : CellScheme (ι := Fin (C.m + 1)) Finset.univ)
      (hv : Finset.univ.image Fin.castSuccEmb ∈ D.plan), D.IsComplete ∧
      D.restrictFace Fin.castSuccEmb hv = C.p₀.scheme.scheme ∧
      Finset.univ.image (onePointProj C.proj) ∈ D.plan ∧
      Plan.restrictPlan D.plan (Finset.univ.image (onePointProj C.proj)) =
        P.scheme.scheme.plan.image (Finset.image (onePointProj C.proj)) ∧
      ∃ fresh : FreshReq P.scheme.scheme → Cell D, Function.Injective fresh ∧
        ∀ c, D.cell (fresh c) = pushGraded (onePointProj C.proj) (P.scheme.scheme.cell c.1) := by
  obtain ⟨Rp, hR, -, hRA, -, hRB⟩ := C.exists_common_plan hβ hM hp hroot
  refine ⟨requestInventory C.p₀.scheme.scheme P.scheme.scheme C.proj Rp hR hRA hRB,
    extendOneWith_visible, requestInventory_complete C.p₀.scheme.complete P.scheme.complete,
    requestInventory_old_face, (requestInventory_request_face).1,
    (requestInventory_request_face).2, freshCell (hR := hR) (hRA := hRA) (hRB := hRB),
    freshCell_injective, fun c => cell_freshCell c⟩

end Actual

end VaughtConjecture.Knight

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.RequestFaceIdentification
section _Consolidated_019

/-! # The exact identification of the request face

On the cell inventory `requestInventory` over the common plan
(`Knight/RequestAttachment.lean`), the cells visible on the request face are identified with
**all** the request's cells, not only its fresh ones: a fresh request cell is its embedding
`freshCell`; a root request cell (one not containing the fresh point) is identified through
the **shared root** — the equality of the context's restriction to the root face with the
request's restriction to its initial face — and the context's own cell map `toCell`.

* `reqCell : Cell Y → Cell (requestInventory …)` is injective (`reqCell_injective`: distinct
  request cells sharing a graded index stay distinct — index equality is not cell equality),
  lands in the cells visible on the request face (`scope_reqCell_subset`), and every visible
  cell is hit (`exists_reqCell_eq`).
* **Graded-index transport** (`cell_reqCell`): the inventory's graded index of `reqCell c` is
  the request's, pushed along `onePointProj e`.
* **Lower-domain transport** (`gradedLe_reqCell_iff`, `reqBelowEquiv`): the graded order of
  the request is the graded order of the inventory on the identified cells, and the lower set
  of a request cell corresponds bijectively to the lower set of its image.  Likewise for old
  cells (`oldBelowEquiv`): the lower set of an old cell consists of old cells.
* **The rows prescribed by both faces** (`prescribedRows`): old cells carry the context's rows,
  fresh request cells the request's rows, remaining-index cells a parameter; **literal old-face
  preservation** (`prescribedRows_old`), **request-face preservation up to the explicit
  enumeration** on fresh cells (`prescribedRows_fresh`) and on root cells through the context's
  cells (`prescribedRows_root`) — the request's row there exactly when the two faces' rows agree
  on the shared root, which is `ReferenceContext.shared_root` (rows included) over the actual
  context.
* **The first mixed scope** (section `MixedScope`): a degenerate consistent row (the mute row)
  is available but mutes the cell; the diagonal row is consistent under diagonal respect of the
  lower rows (sufficient, not an equivalence); bountifulness, realization of the prescribed
  pair, and the forced reduced projection remain three separate obligations.

Two distinctions kept throughout.  The request's **rows** are prescribed literally, but its
**labels** are prescribed after reduction: a requested `⊤` is an upstairs value at least `β`,
not a literal upstairs `⊤` (`reduced_label_iff`).  And reference-row correctness remains a
sufficient construction route for readback, not a necessary interface.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme
open CellScheme.restrictFace (toCell pushGraded gradedLe_pushGraded_iff)

/-! ## Cell transport along an equality of schemes -/

section Cast

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}

/-- Transport of a cell along an equality of schemes. -/
def CellScheme.castCellEq {D₁ D₂ : CellScheme A} (h : D₁ = D₂) (i : Cell D₁) : Cell D₂ :=
  Fin.cast (congrArg CellScheme.card h) i

theorem CellScheme.cell_castCellEq {D₁ D₂ : CellScheme A} (h : D₁ = D₂) (i : Cell D₁) :
    D₂.cell (castCellEq h i) = D₁.cell i := by
  subst h; rfl

theorem CellScheme.castCellEq_injective {D₁ D₂ : CellScheme A} (h : D₁ = D₂) :
    Function.Injective (castCellEq h) := by
  subst h; exact fun _ _ e => e

theorem CellScheme.castCellEq_symm_castCellEq {D₁ D₂ : CellScheme A} (h : D₁ = D₂)
    (i : Cell D₁) : castCellEq h.symm (castCellEq h i) = i := by
  subst h; rfl

theorem CellScheme.castCellEq_castCellEq_symm {D₁ D₂ : CellScheme A} (h : D₁ = D₂)
    (j : Cell D₂) : castCellEq h (castCellEq h.symm j) = j := by
  subst h; rfl

end Cast

/-! ## The identification -/

section Identification

variable {m n : ℕ} {X : CellScheme (ι := Fin m) Finset.univ}
  {Y : CellScheme (ι := Fin (n + 1)) Finset.univ} {e : Fin n ↪ Fin m}
  {Rp : Finset (Finset (Fin (m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
  {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    X.plan.image (Finset.image Fin.castSuccEmb)}
  {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) =
    Y.plan.image (Finset.image (onePointProj e))}
  (hvX : Finset.univ.image e ∈ X.plan) (hvY : Finset.univ.image Fin.castSuccEmb ∈ Y.plan)
  (hroot : X.restrictFace e hvX = Y.restrictFace Fin.castSuccEmb hvY)

/-- A request cell without the fresh point lies on the request's initial face. -/
theorem scope_subset_castSucc_of_not_last {c : Cell Y} (hc : Fin.last n ∉ Y.scope c) :
    Y.scope c ⊆ Finset.univ.image Fin.castSuccEmb := by
  rw [image_castSuccEmb_univ]
  intro x hx
  exact Finset.mem_erase.mpr ⟨fun e => hc (e ▸ hx), Finset.mem_univ _⟩

/-- The context cell of a root request cell: through the shared root. -/
noncomputable def rootCell (j : Cell (Y.restrictFace Fin.castSuccEmb hvY)) : Cell X :=
  toCell X e hvX (castCellEq hroot.symm j)

theorem rootCell_injective : Function.Injective (rootCell hvX hvY hroot) := fun _ _ h =>
  castCellEq_injective hroot.symm (restrictFace.toCell_injective X e hvX h)

/-- The graded index of the context cell of a root request cell is the request's index of
that cell, pulled to the root and pushed to the context. -/
theorem cell_rootCell (j : Cell (Y.restrictFace Fin.castSuccEmb hvY)) :
    X.cell (rootCell hvX hvY hroot j) =
      pushGraded e (Y.pullCell Fin.castSuccEmb (toCell Y Fin.castSuccEmb hvY j)) := by
  unfold rootCell
  rw [← restrictFace.pushGraded_cell X e hvX, cell_castCellEq]
  rfl

theorem scope_rootCell_subset (j : Cell (Y.restrictFace Fin.castSuccEmb hvY)) :
    X.scope (rootCell hvX hvY hroot j) ⊆ Finset.univ.image e :=
  restrictFace.scope_toCell_subset X e hvX _

/-- **The identification** of all request cells with inventory cells: fresh cells by their
embedding, root cells through the shared root. -/
noncomputable def reqCell (c : Cell Y) : Cell (requestInventory X Y e Rp hR hRA hRB) :=
  if hc : Fin.last n ∈ Y.scope c then freshCell ⟨c, hc⟩
  else Fin.castAdd _ (rootCell hvX hvY hroot (Classical.choose
    (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY (scope_subset_castSucc_of_not_last hc))))

theorem reqCell_of_last {c : Cell Y} (hc : Fin.last n ∈ Y.scope c) :
    reqCell hvX hvY hroot (hR := hR) (hRA := hRA) (hRB := hRB) c = freshCell ⟨c, hc⟩ := by
  unfold reqCell; exact dite_eq_left hc

theorem reqCell_of_not_last {c : Cell Y} (hc : Fin.last n ∉ Y.scope c) :
    reqCell hvX hvY hroot (hR := hR) (hRA := hRA) (hRB := hRB) c =
      Fin.castAdd _ (rootCell hvX hvY hroot (Classical.choose
        (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
          (scope_subset_castSucc_of_not_last hc)))) := by
  unfold reqCell; exact dite_eq_right hc

theorem pushGraded_pushGraded {k l p : ℕ} (f : Fin k ↪ Fin l) (g : Fin l ↪ Fin p)
    (Z : Finset (Fin k) × ℕ) : pushGraded g (pushGraded f Z) = pushGraded (f.trans g) Z := by
  unfold pushGraded
  rw [Finset.image_image]
  rfl

/-- **Graded-index transport**: the inventory's index of an identified request cell is the
request's index, pushed. -/
theorem cell_reqCell (c : Cell Y) :
    (requestInventory X Y e Rp hR hRA hRB).cell (reqCell hvX hvY hroot c) =
      pushGraded (onePointProj e) (Y.cell c) := by
  by_cases hc : Fin.last n ∈ Y.scope c
  · rw [reqCell_of_last hvX hvY hroot hc, cell_freshCell]
  · rw [reqCell_of_not_last hvX hvY hroot hc]
    unfold requestInventory
    rw [extendOneWith_cell_castAdd, cell_rootCell, pushGraded_pushGraded,
      Classical.choose_spec (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
        (scope_subset_castSucc_of_not_last hc)), ← castSucc_trans_onePointProj,
      ← pushGraded_pushGraded]
    congr 1
    exact Prod.ext (image_pullCell_fst Y Fin.castSuccEmb (scope_subset_castSucc_of_not_last hc))
      rfl

theorem natAdd_ne_castAdd {k l : ℕ} (j : Fin k) (i : Fin l) :
    Fin.natAdd l j ≠ Fin.castAdd k i :=
  Fin.ne_of_val_ne (by simp [Fin.castAdd, Fin.natAdd]; omega)

theorem reqCell_injective : Function.Injective (reqCell hvX hvY hroot (hR := hR) (hRA := hRA)
    (hRB := hRB)) := by
  intro c c' h
  by_cases hc : Fin.last n ∈ Y.scope c <;> by_cases hc' : Fin.last n ∈ Y.scope c'
  · rw [reqCell_of_last hvX hvY hroot hc, reqCell_of_last hvX hvY hroot hc'] at h
    exact congrArg Subtype.val (freshCell_injective h)
  · rw [reqCell_of_last hvX hvY hroot hc, reqCell_of_not_last hvX hvY hroot hc'] at h
    exact absurd h (by unfold freshCell; exact natAdd_ne_castAdd _ _)
  · rw [reqCell_of_not_last hvX hvY hroot hc, reqCell_of_last hvX hvY hroot hc'] at h
    exact absurd h.symm (by unfold freshCell; exact natAdd_ne_castAdd _ _)
  · rw [reqCell_of_not_last hvX hvY hroot hc, reqCell_of_not_last hvX hvY hroot hc'] at h
    have h1 := rootCell_injective hvX hvY hroot (Fin.castAdd_injective _ _ h)
    have s := Classical.choose_spec (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
      (scope_subset_castSucc_of_not_last hc))
    have s' := Classical.choose_spec (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
      (scope_subset_castSucc_of_not_last hc'))
    rw [← s, ← s', h1]

/-- Identified cells are visible on the request face. -/
theorem scope_reqCell_subset (c : Cell Y) :
    (requestInventory X Y e Rp hR hRA hRB).scope (reqCell hvX hvY hroot c) ⊆
      Finset.univ.image (onePointProj e) := by
  change ((requestInventory X Y e Rp hR hRA hRB).cell (reqCell hvX hvY hroot c)).1 ⊆ _
  rw [cell_reqCell]
  exact Finset.image_subset_image (Finset.subset_univ _)

/-- **Every cell visible on the request face is an identified request cell.** -/
theorem exists_reqCell_eq {d : Cell (requestInventory X Y e Rp hR hRA hRB)}
    (hd : (requestInventory X Y e Rp hR hRA hRB).scope d ⊆ Finset.univ.image (onePointProj e)) :
    ∃ c, reqCell hvX hvY hroot c = d := by
  rcases requestInventory_cases d with ⟨i, rfl⟩ | ⟨c, rfl⟩ | ⟨b, rfl⟩
  · -- an old cell visible on the root face: through the shared root
    have hi : X.scope i ⊆ Finset.univ.image e := (scope_castAdd_subset_iff i).mp hd
    obtain ⟨j', hj'⟩ := restrictFace.exists_toCell_eq X e hvX hi
    set j : Cell (Y.restrictFace Fin.castSuccEmb hvY) := castCellEq hroot j' with hj
    refine ⟨toCell Y Fin.castSuccEmb hvY j, ?_⟩
    have hnl : Fin.last n ∉ Y.scope (toCell Y Fin.castSuccEmb hvY j) := by
      intro h
      have := restrictFace.scope_toCell_subset Y Fin.castSuccEmb hvY j h
      rw [image_castSuccEmb_univ] at this
      exact (Finset.mem_erase.mp this).1 rfl
    rw [reqCell_of_not_last hvX hvY hroot hnl]
    have hch : Classical.choose (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
        (scope_subset_castSucc_of_not_last hnl)) = j :=
      restrictFace.toCell_injective Y Fin.castSuccEmb hvY
        (Classical.choose_spec (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
          (scope_subset_castSucc_of_not_last hnl)))
    rw [hch]
    unfold rootCell
    rw [hj, castCellEq_symm_castCellEq, hj']
  · exact ⟨c.1, by rw [reqCell_of_last hvX hvY hroot c.2]⟩
  · exact absurd hd (scope_outsideCell_not_subset b)

/-! ## Lower-domain transport -/

/-- **The graded order transports** along the identification. -/
theorem gradedLe_reqCell_iff (c c' : Cell Y) :
    GradedLe ((requestInventory X Y e Rp hR hRA hRB).cell (reqCell hvX hvY hroot c'))
        ((requestInventory X Y e Rp hR hRA hRB).cell (reqCell hvX hvY hroot c)) ↔
      GradedLe (Y.cell c') (Y.cell c) := by
  rw [cell_reqCell, cell_reqCell]
  exact gradedLe_pushGraded_iff (onePointProj e)

/-- The lower set of a request cell, transported into the inventory. -/
noncomputable def reqBelow (c : Cell Y) (d : Y.below (Y.cell c)) :
    (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (reqCell hvX hvY hroot c)) :=
  ⟨reqCell hvX hvY hroot d.1, (gradedLe_reqCell_iff hvX hvY hroot c d.1).mpr d.2⟩

theorem reqBelow_bijective (c : Cell Y) :
    Function.Bijective (reqBelow (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot c) := by
  constructor
  · intro d d' h
    exact Subtype.ext (reqCell_injective hvX hvY hroot (congrArg Subtype.val h))
  · intro d
    have hvis : (requestInventory X Y e Rp hR hRA hRB).scope d.1 ⊆
        Finset.univ.image (onePointProj e) :=
      d.2.1.trans (scope_reqCell_subset hvX hvY hroot c)
    obtain ⟨c', hc'⟩ := exists_reqCell_eq hvX hvY hroot hvis
    refine ⟨⟨c', ?_⟩, Subtype.ext hc'⟩
    rw [← gradedLe_reqCell_iff hvX hvY hroot, hc']
    exact d.2

/-- **Lower-domain transport**: the lower set of a request cell corresponds bijectively to the
lower set of its identified cell. -/
noncomputable def reqBelowEquiv (c : Cell Y) :
    Y.below (Y.cell c) ≃ (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (reqCell hvX hvY hroot c)) :=
  Equiv.ofBijective _ (reqBelow_bijective (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot c)

/-- The lower set of an old cell, transported into the inventory. -/
def oldBelow (i : Cell X) (d : X.below (X.cell i)) :
    (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (Fin.castAdd _ i)) :=
  ⟨Fin.castAdd _ d.1, by
    unfold requestInventory
    rw [extendOneWith_cell_castAdd, extendOneWith_cell_castAdd]
    exact (gradedLe_pushGraded_iff Fin.castSuccEmb).mpr d.2⟩

theorem oldBelow_bijective (i : Cell X) :
    Function.Bijective (oldBelow (Y := Y) (e := e) (hR := hR) (hRA := hRA) (hRB := hRB) i) := by
  constructor
  · intro d d' h
    exact Subtype.ext (Fin.castAdd_injective _ _ (congrArg Subtype.val h))
  · intro d
    have hold : (requestInventory X Y e Rp hR hRA hRB).scope d.1 ⊆
        Finset.univ.image Fin.castSuccEmb := by
      refine d.2.1.trans ?_
      unfold requestInventory
      rw [extendOneWith_cell_castAdd]
      exact Finset.image_subset_image (Finset.subset_univ _)
    obtain ⟨i', hi'⟩ := (extendOneWith_scope_subset_iff (newIndex_last Y e Rp) d.1).mp hold
    refine ⟨⟨i', ?_⟩, Subtype.ext hi'⟩
    have := d.2
    rw [← hi'] at this
    unfold requestInventory at this
    rw [extendOneWith_cell_castAdd, extendOneWith_cell_castAdd] at this
    exact (gradedLe_pushGraded_iff Fin.castSuccEmb).mp this

/-- **The lower set of an old cell consists of old cells**, bijectively. -/
noncomputable def oldBelowEquiv (i : Cell X) :
    X.below (X.cell i) ≃ (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (Fin.castAdd _ i)) :=
  Equiv.ofBijective _ (oldBelow_bijective (Y := Y) (e := e) (hR := hR) (hRA := hRA) (hRB := hRB) i)

/-! ## Root request cells, explicitly -/

/-- The context cell of a root request cell (one without the fresh point). -/
noncomputable def rootOf (c : Cell Y) (hc : Fin.last n ∉ Y.scope c) : Cell X :=
  rootCell hvX hvY hroot (Classical.choose (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
    (scope_subset_castSucc_of_not_last hc)))

theorem reqCell_eq_castAdd_rootOf {c : Cell Y} (hc : Fin.last n ∉ Y.scope c) :
    reqCell hvX hvY hroot (hR := hR) (hRA := hRA) (hRB := hRB) c =
      Fin.castAdd _ (rootOf hvX hvY hroot c hc) :=
  reqCell_of_not_last hvX hvY hroot hc

/-- The graded index of the context cell of a root request cell. -/
theorem cell_rootOf {c : Cell Y} (hc : Fin.last n ∉ Y.scope c) :
    X.cell (rootOf hvX hvY hroot c hc) = pushGraded e (Y.pullCell Fin.castSuccEmb c) := by
  unfold rootOf
  rw [cell_rootCell, Classical.choose_spec (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
    (scope_subset_castSucc_of_not_last hc))]

/-- A cell below a root request cell is a root request cell. -/
theorem not_last_of_gradedLe {c c' : Cell Y} (hc : Fin.last n ∉ Y.scope c)
    (h : GradedLe (Y.cell c') (Y.cell c)) : Fin.last n ∉ Y.scope c' := fun hl => hc (h.1 hl)

/-- The graded order of root request cells transports to their context cells. -/
theorem gradedLe_rootOf_iff {c c' : Cell Y} (hc : Fin.last n ∉ Y.scope c)
    (hc' : Fin.last n ∉ Y.scope c') :
    GradedLe (X.cell (rootOf hvX hvY hroot c' hc')) (X.cell (rootOf hvX hvY hroot c hc)) ↔
      GradedLe (Y.cell c') (Y.cell c) := by
  rw [cell_rootOf, cell_rootOf, gradedLe_pushGraded_iff,
    gradedLe_pullCell_iff Y Fin.castSuccEmb (scope_subset_castSucc_of_not_last hc')]

end Identification

/-! ## The rows prescribed by both faces -/

section Rows

variable {m n : ℕ} {X : CellScheme (ι := Fin m) Finset.univ}
  {Y : CellScheme (ι := Fin (n + 1)) Finset.univ} {e : Fin n ↪ Fin m}
  {Rp : Finset (Finset (Fin (m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
  {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    X.plan.image (Finset.image Fin.castSuccEmb)}
  {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) =
    Y.plan.image (Finset.image (onePointProj e))}
  (hvX : Finset.univ.image e ∈ X.plan) (hvY : Finset.univ.image Fin.castSuccEmb ∈ Y.plan)
  (hroot : X.restrictFace e hvX = Y.restrictFace Fin.castSuccEmb hvY)
  (rowsX : Semantics X) (rowsY : Semantics Y)
  (ctrl : ∀ b : OutsideIndex e Rp, (requestInventory X Y e Rp hR hRA hRB).below
    ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)) → ExtOrd)

open Classical in
/-- The row of an old cell, as a total function: the context's row on the old cells below it. -/
noncomputable def oldRowFun (i : Cell X) (d : Cell (requestInventory X Y e Rp hR hRA hRB)) :
    ExtOrd :=
  if hd : ∃ d' : X.below (X.cell i), Fin.castAdd _ d'.1 = d then rowsX.E i (Classical.choose hd)
  else ⊥

open Classical in
/-- The row of a fresh request cell, as a total function: the request's row on the identified
cells below it. -/
noncomputable def freshRowFun (c : FreshReq Y) (d : Cell (requestInventory X Y e Rp hR hRA hRB)) :
    ExtOrd :=
  if hd : ∃ d' : Y.below (Y.cell c.1), reqCell hvX hvY hroot d'.1 = d
  then rowsY.E c.1 (Classical.choose hd) else ⊥

open Classical in
/-- The row of a remaining-index cell, as a total function. -/
noncomputable def outsideRowFun (b : OutsideIndex e Rp)
    (d : Cell (requestInventory X Y e Rp hR hRA hRB)) : ExtOrd :=
  if hd : ∃ d' : (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)), d'.1 = d
  then ctrl b (Classical.choose hd) else ⊥

/-- **The prescribed row function**: by the kind of the cell. -/
noncomputable def prescribedRowFun (Sig : Cell (requestInventory X Y e Rp hR hRA hRB)) :
    Cell (requestInventory X Y e Rp hR hRA hRB) → ExtOrd :=
  Fin.addCases (motive := fun _ => Cell (requestInventory X Y e Rp hR hRA hRB) → ExtOrd)
    (fun i => oldRowFun rowsX i)
    (fun j => match (Fintype.equivFin (FreshReq Y ⊕ OutsideIndex e Rp)).symm j with
      | Sum.inl c => freshRowFun hvX hvY hroot rowsY c
      | Sum.inr b => outsideRowFun ctrl b) Sig

theorem prescribedRowFun_castAdd (i : Cell X) :
    prescribedRowFun hvX hvY hroot rowsX rowsY ctrl (Fin.castAdd _ i) = oldRowFun rowsX i :=
  Fin.addCases_left i

theorem prescribedRowFun_freshCell (c : FreshReq Y) :
    prescribedRowFun hvX hvY hroot rowsX rowsY ctrl (freshCell c) =
      freshRowFun hvX hvY hroot rowsY c := by
  unfold prescribedRowFun freshCell
  rw [Fin.addCases_right, Equiv.symm_apply_apply]

theorem prescribedRowFun_outsideCell (b : OutsideIndex e Rp) :
    prescribedRowFun hvX hvY hroot rowsX rowsY ctrl (outsideCell b) = outsideRowFun ctrl b := by
  unfold prescribedRowFun outsideCell
  rw [Fin.addCases_right, Equiv.symm_apply_apply]

/-- **Literal old-face preservation**, cellwise. -/
theorem oldRowFun_castAdd (i : Cell X) (d' : X.below (X.cell i)) :
    oldRowFun (hR := hR) (hRA := hRA) (hRB := hRB) rowsX i
        (Fin.castAdd (Fintype.card (FreshReq Y ⊕ OutsideIndex e Rp)) d'.1) =
      rowsX.E i d' := by
  unfold oldRowFun
  have hd : ∃ d'' : X.below (X.cell i), Fin.castAdd _ d''.1 =
      Fin.castAdd (Fintype.card (FreshReq Y ⊕ OutsideIndex e Rp)) d'.1 := ⟨d', rfl⟩
  rw [dite_eq_left hd]
  congr 1
  exact Subtype.ext (Fin.castAdd_injective _ _ (Classical.choose_spec hd))

/-- **Request-face preservation on fresh cells**, cellwise along the identification. -/
theorem freshRowFun_reqCell (c : FreshReq Y) (d' : Y.below (Y.cell c.1)) :
    freshRowFun hvX hvY hroot rowsY c
        (reqCell hvX hvY hroot (hR := hR) (hRA := hRA) (hRB := hRB) d'.1) =
      rowsY.E c.1 d' := by
  unfold freshRowFun
  have hd : ∃ d'' : Y.below (Y.cell c.1),
      reqCell hvX hvY hroot (hR := hR) (hRA := hRA) (hRB := hRB) d''.1 =
        reqCell hvX hvY hroot d'.1 := ⟨d', rfl⟩
  rw [dite_eq_left hd]
  congr 1
  exact Subtype.ext (reqCell_injective hvX hvY hroot (Classical.choose_spec hd))

theorem outsideRowFun_apply (b : OutsideIndex e Rp)
    (d' : (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b))) :
    outsideRowFun ctrl b d'.1 = ctrl b d' := by
  unfold outsideRowFun
  have hd : ∃ d'' : (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)), d''.1 = d'.1 := ⟨d', rfl⟩
  rw [dite_eq_left hd]
  congr 1
  exact Subtype.ext (Classical.choose_spec hd)

/-- The grade of an identified request cell is the request's. -/
theorem grade_reqCell (c : Cell Y) :
    (requestInventory X Y e Rp hR hRA hRB).grade (reqCell hvX hvY hroot c) = Y.grade c :=
  congrArg Prod.snd (cell_reqCell hvX hvY hroot c)

/-- **The prescribed rows are orderly** on every lower set, given orderly remaining-index rows. -/
theorem grade_castAdd (i : Cell X) :
    (requestInventory X Y e Rp hR hRA hRB).grade (Fin.castAdd _ i) = X.grade i :=
  congrArg Prod.snd (extendOneWith_cell_castAdd i)

/-- **The prescribed rows are orderly** on every lower set, given orderly remaining-index rows. -/
theorem prescribedRowFun_orderly
    (hctrl : ∀ b, Transform.IsOrderly
      (fun d : (requestInventory X Y e Rp hR hRA hRB).below
        ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)) =>
        (requestInventory X Y e Rp hR hRA hRB).grade d.1) (ctrl b))
    (Sig : Cell (requestInventory X Y e Rp hR hRA hRB)) :
    Transform.IsOrderly
      (fun d : (requestInventory X Y e Rp hR hRA hRB).below
        ((requestInventory X Y e Rp hR hRA hRB).cell Sig) =>
        (requestInventory X Y e Rp hR hRA hRB).grade d.1)
      (fun d => prescribedRowFun hvX hvY hroot rowsX rowsY ctrl Sig d.1) := by
  intro d
  change prescribedRowFun hvX hvY hroot rowsX rowsY ctrl Sig d.1 =
    Value.extVisibilityReplace (prescribedRowFun hvX hvY hroot rowsX rowsY ctrl Sig d.1)
      ((requestInventory X Y e Rp hR hRA hRB).grade d.1)
      ((requestInventory X Y e Rp hR hRA hRB).grade d.1)
  rcases requestInventory_cases Sig with ⟨i, rfl⟩ | ⟨c, rfl⟩ | ⟨b, rfl⟩
  · obtain ⟨d', rfl⟩ :=
      (oldBelow_bijective (Y := Y) (e := e) (hR := hR) (hRA := hRA) (hRB := hRB) i).2 d
    change prescribedRowFun hvX hvY hroot rowsX rowsY ctrl (Fin.castAdd _ i)
        (Fin.castAdd _ d'.1) =
      Value.extVisibilityReplace (prescribedRowFun hvX hvY hroot rowsX rowsY ctrl
        (Fin.castAdd _ i) (Fin.castAdd _ d'.1))
        ((requestInventory X Y e Rp hR hRA hRB).grade (Fin.castAdd _ d'.1))
        ((requestInventory X Y e Rp hR hRA hRB).grade (Fin.castAdd _ d'.1))
    rw [prescribedRowFun_castAdd, oldRowFun_castAdd, grade_castAdd]
    exact rowsX.orderly i d'
  · have hvis : (requestInventory X Y e Rp hR hRA hRB).scope d.1 ⊆
        Finset.univ.image (onePointProj e) := d.2.1.trans (scope_freshCell_subset c)
    obtain ⟨c', hc'⟩ := exists_reqCell_eq hvX hvY hroot hvis
    have hle : GradedLe (Y.cell c') (Y.cell c.1) := by
      have this := d.2
      have e3 : freshCell c = reqCell hvX hvY hroot c.1 :=
        (reqCell_of_last (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot c.2).symm
      rw [← hc', e3] at this
      exact (gradedLe_reqCell_iff hvX hvY hroot c.1 c').mp this
    have hd : d.1 = reqCell hvX hvY hroot (⟨c', hle⟩ : Y.below (Y.cell c.1)).1 := hc'.symm
    have hv := freshRowFun_reqCell (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsY c
      ⟨c', hle⟩
    have hg := grade_reqCell (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot c'
    rw [hd, prescribedRowFun_freshCell]
    erw [hv, hg]
    exact rowsY.orderly c.1 ⟨c', hle⟩
  · rw [prescribedRowFun_outsideCell, outsideRowFun_apply]
    exact hctrl b d

/-- **The rows prescribed by both faces**, with the remaining-index rows as a parameter. -/
noncomputable def prescribedRows
    (hctrl : ∀ b, Transform.IsOrderly
      (fun d : (requestInventory X Y e Rp hR hRA hRB).below
        ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)) =>
        (requestInventory X Y e Rp hR hRA hRB).grade d.1) (ctrl b)) :
    Semantics (requestInventory X Y e Rp hR hRA hRB) where
  E Sig d := prescribedRowFun hvX hvY hroot rowsX rowsY ctrl Sig d.1
  orderly := prescribedRowFun_orderly hvX hvY hroot rowsX rowsY ctrl hctrl

variable {ctrl}
variable (hctrl : ∀ b, Transform.IsOrderly
      (fun d : (requestInventory X Y e Rp hR hRA hRB).below
        ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)) =>
        (requestInventory X Y e Rp hR hRA hRB).grade d.1) (ctrl b))

/-- **Literal old-face preservation**: the row of an old cell at an old cell is the context's. -/
theorem prescribedRows_old (i : Cell X) (d' : X.below (X.cell i)) (h) :
    (prescribedRows hvX hvY hroot rowsX rowsY ctrl hctrl).E (Fin.castAdd _ i)
        ⟨Fin.castAdd _ d'.1, h⟩ =
      rowsX.E i d' := by
  change prescribedRowFun hvX hvY hroot rowsX rowsY ctrl (Fin.castAdd _ i)
    (Fin.castAdd _ d'.1) = _
  rw [prescribedRowFun_castAdd, oldRowFun_castAdd]

/-- **Request-face preservation on fresh cells**: the row of a fresh request cell at an
identified request cell is the request's. -/
theorem prescribedRows_fresh (c : FreshReq Y) (d' : Y.below (Y.cell c.1)) (h) :
    (prescribedRows hvX hvY hroot rowsX rowsY ctrl hctrl).E (freshCell c)
        ⟨reqCell hvX hvY hroot d'.1, h⟩ =
      rowsY.E c.1 d' := by
  change prescribedRowFun hvX hvY hroot rowsX rowsY ctrl (freshCell c)
    (reqCell hvX hvY hroot d'.1) = _
  rw [prescribedRowFun_freshCell, freshRowFun_reqCell]

/-- **Request-face preservation on root cells, up to the shared root**: the row of a root
request cell at an identified root cell is the context's row at the corresponding context
cells; it is the request's row exactly when the two faces' rows agree on the shared root. -/
theorem prescribedRows_root (c : Cell Y) (hc : Fin.last n ∉ Y.scope c) (d' : Y.below (Y.cell c))
    (h) (h') :
    (prescribedRows hvX hvY hroot rowsX rowsY ctrl hctrl).E (reqCell hvX hvY hroot c)
        ⟨reqCell hvX hvY hroot d'.1, h⟩ =
      rowsX.E (rootOf hvX hvY hroot c hc)
        ⟨rootOf hvX hvY hroot d'.1 (not_last_of_gradedLe hc d'.2), h'⟩ := by
  have e1 := reqCell_eq_castAdd_rootOf hvX hvY hroot (hR := hR) (hRA := hRA) (hRB := hRB) hc
  have e2 := reqCell_eq_castAdd_rootOf hvX hvY hroot (hR := hR) (hRA := hRA) (hRB := hRB)
    (not_last_of_gradedLe hc d'.2)
  change prescribedRowFun hvX hvY hroot rowsX rowsY ctrl (reqCell hvX hvY hroot c)
    (reqCell hvX hvY hroot d'.1) = _
  rw [e1, e2, prescribedRowFun_castAdd]
  exact oldRowFun_castAdd rowsX (rootOf hvX hvY hroot c hc)
    ⟨rootOf hvX hvY hroot d'.1 (not_last_of_gradedLe hc d'.2), h'⟩

/-- **The remaining-index rows are the parameter**, literally. -/
theorem prescribedRows_outside (b : OutsideIndex e Rp) (d') :
    (prescribedRows hvX hvY hroot rowsX rowsY ctrl hctrl).E (outsideCell b) d' = ctrl b d' := by
  change prescribedRowFun hvX hvY hroot rowsX rowsY ctrl (outsideCell b) d'.1 = _
  rw [prescribedRowFun_outsideCell, outsideRowFun_apply]

end Rows

/-! ## The first mixed scope: a degenerate consistent row is available; adequacy is separate

At a remaining-index cell `M` (the first mixed scope: its lower set carries old cells with the
context's rows, fresh request cells with the request's rows, and lower remaining-index cells),
two candidate rows are compiled with their witnesses.

* **The mute row** (`⊥` everywhere below `M`) is a **degenerate consistent row**, available
  unconditionally: every row transforms onto constant `⊥` (`TransformsTo.to_bot`, shifter
  constantly `⊥`), availability is trivial (`respects_bot_row`).  It is semantically inadequate:
  every labelling respecting the rows reads `⊥` at `M` (`label_eq_bot_of_bot_row`, the mute
  obstruction of `Knight/Domain.lean` at one cell), and availability then pins lower same-grade
  cells whenever `M` is the only cell at its index.  Useful nonmute rows still require their
  own consistency proofs.
* **The diagonal row** (each lower cell read at its own diagonal, a dominating orderly top at
  `M`) is consistent **under** diagonal respect of the lower rows — a sufficient condition, not
  an equivalence: each lower row transforms onto the capped diagonals of its own lower set, and
  the diagonals are available (`respects_diagonal_row`, with the identity witness at `M`).
  Diagonal respect is a condition on the input rows that coding and consistency do not imply:
  a row reading `⊥` at a lower cell whose own diagonal is not `⊥` cannot transform onto the
  capped diagonals when the capping diagonal is also not `⊥` (a shifter fixes `⊥`, and the cap
  would have to be `⊥` for the target to be); both relevant diagonals must be nonbottom for
  this bottom-source obstruction — a nonbottom lower diagonal alone is not enough.

Three obligations stay separate, as the legal-glue counterexample of the coupled construction
already showed they are: **bountifulness** of the rows (respecting extensions of every
permitted labelling of the two faces), **realization of the prescribed pair**, and the
**forced reduced projection** (reduced projected correctness), to which reference-row
correctness remains a sufficient route.  None of the three is settled by either candidate row;
additional cells at an outside index (several rows at one index) are the room availability
leaves.  The slack-cut pasting theorem (#346) takes two labellings already respecting the rows
on the common lower set and pastes them at a cap self-visible one grade above the scheme, with
availability reduced to an overlap condition on their high controllers; it can simplify the
subsequent paste at slack caps, but it does not produce the first section and it does not
discharge boundary caps. -/

section MixedScope

open Transform Value

/-- Every labelling transforms onto the constant bottom: the shifter constantly `⊥`. -/
theorem TransformsTo.to_bot {E : Type*} {grade : E → ℕ} (p : E → ExtOrd) :
    TransformsTo grade p (fun _ => ⊥) :=
  ⟨fun _ => ⊤, fun _ => ⊥, fun _ _ _ => le_rfl, fun _ => rfl, rfl, monotone_const,
    fun _ _ _ _ _ => (extVisibilityReplace_bot _ _).symm,
    fun _ => (min_eq_left bot_le).symm⟩

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} (sem : Semantics D)

/-- **The mute row at one cell is consistent**, unconditionally. -/
theorem respects_bot_row (M : Cell D) (hM : ∀ d, sem.E M d = ⊥) :
    RespectsSemanticsBelow sem (D.cell M) (sem.E M) where
  orderly d := by rw [hM]; exact (extVisibilityReplace_bot _ _).symm
  locality Sig := by
    have : (fun d => min (sem.E M (CellScheme.below.incl Sig d)) (sem.E M Sig)) =
        fun _ => (⊥ : ExtOrd) := funext fun d => by rw [hM, hM, min_self]
    rw [this]
    exact TransformsTo.to_bot _
  availability Sig Xi₀ _ _ := ⟨Xi₀, rfl, by rw [hM, hM]⟩

/-- **The mute obstruction at one cell**: a labelling respecting rows with a mute row at `M`
reads `⊥` at `M`. -/
theorem label_eq_bot_of_bot_row {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    (h : RespectsSemanticsBelow sem BJ r) (M : D.below BJ) (hM : ∀ d, sem.E M.1 d = ⊥) :
    r M = ⊥ := by
  obtain ⟨g, σ, -, -, hσ, -, -, heq⟩ := h.locality M
  have key := heq ⟨M.1, GradedLe.refl _⟩
  have hincl : CellScheme.below.incl M ⟨M.1, GradedLe.refl _⟩ = M := Subtype.ext rfl
  dsimp only at key
  have hMM : sem.E M.1 ⟨M.1, GradedLe.refl _⟩ = ⊥ := hM _
  rw [hincl, min_self, hMM, hσ] at key
  exact le_bot_iff.mp (key ▸ min_le_left _ _)

/-- The diagonal labelling: what each cell reads at itself. -/
def Semantics.diagonal (d : Cell D) : ExtOrd := sem.E d ⟨d, GradedLe.refl _⟩

/-- **The diagonal row at one cell is consistent under diagonal respect of the lower rows** (a
sufficient condition): if `M`'s row reads every lower cell at its own diagonal, is dominated by
its orderly top, every lower row transforms onto the capped diagonals of its own lower set, and
the diagonals are available below `M`. -/
theorem respects_diagonal_row (M : Cell D)
    (hM : ∀ d : D.below (D.cell M), sem.E M d = sem.diagonal d.1)
    (htop : ∀ d : D.below (D.cell M), sem.E M d ≤ sem.E M ⟨M, GradedLe.refl _⟩)
    (hord : sem.E M ⟨M, GradedLe.refl _⟩ =
      extVisibilityReplace (sem.E M ⟨M, GradedLe.refl _⟩) (D.grade M) (D.grade M))
    (hloc : ∀ Sig : D.below (D.cell M), Sig.1 ≠ M →
      TransformsTo (fun d : D.below (D.cell Sig.1) => D.grade d.1) (sem.E Sig.1)
        (fun d => min (sem.diagonal d.1) (sem.diagonal Sig.1)))
    (havail : ∀ Sig Xi₀ : D.below (D.cell M), Xi₀.1 ≠ M → D.scope Sig.1 ⊆ D.scope Xi₀.1 →
      D.grade Sig.1 = D.grade Xi₀.1 →
      ∃ Xi : D.below (D.cell M), D.cell Xi.1 = D.cell Xi₀.1 ∧
        sem.diagonal Sig.1 ≤ sem.diagonal Xi.1) :
    RespectsSemanticsBelow sem (D.cell M) (sem.E M) where
  orderly d := by
    by_cases hd : d.1 = M
    · have : d = ⟨M, GradedLe.refl _⟩ := Subtype.ext hd
      rw [this]; exact hord
    · rw [hM]
      exact sem.orderly d.1 ⟨d.1, GradedLe.refl _⟩
  locality Sig := by
    have htarget : (fun d => min (sem.E M (CellScheme.below.incl Sig d)) (sem.E M Sig)) =
        fun d : D.below (D.cell Sig.1) => min (sem.diagonal d.1) (sem.diagonal Sig.1) :=
      funext fun d => by rw [hM, hM]; rfl
    rw [htarget]
    by_cases hS : Sig.1 = M
    · -- at `M` itself: the target is the row (the top dominates), the identity witness
      have hrow : (fun d : D.below (D.cell Sig.1) => min (sem.diagonal d.1)
          (sem.diagonal Sig.1)) = sem.E Sig.1 := by
        funext d
        have e : Sig = ⟨M, GradedLe.refl _⟩ := Subtype.ext hS
        subst e
        change min (sem.diagonal d.1) (sem.diagonal M) = sem.E M d
        rw [← hM d]
        exact min_eq_left (htop d)
      rw [hrow]
      exact TransformsTo.refl _
    · exact hloc Sig hS
  availability Sig Xi₀ hsub hgr := by
    by_cases hX : Xi₀.1 = M
    · refine ⟨⟨M, GradedLe.refl _⟩, by rw [hX], htop Sig⟩
    · obtain ⟨Xi, hXi, hle⟩ := havail Sig Xi₀ hX hsub hgr
      exact ⟨Xi, hXi, by rw [hM, hM]; exact hle⟩

end MixedScope

end VaughtConjecture.Knight

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.MixedOwnValues
section _Consolidated_020

/-! # The own values of the mixed cells over the actual context

The reviewer's assignment (2026-09-15, V-C item 1): construct the mixed cells' own values over
the actual reference context by a finite assignment from same-grade lower-value bounds, keeping
every prescribed context and request label fixed, with visibility and the required inequalities
checked explicitly.

**The assignment.**  On the cell inventory `requestInventory` (old cells of the context, fresh
cells of the request, one cell per remaining graded index containing the fresh point), the
**own value** of a graded index `(B, j)` is the supremum of the labels of the same-grade cells
of both faces whose pushed scope lies in `B` (`ownValue`): the context's grade-`j` cells inside
`B` and the request's grade-`j` cells inside `B`.  The **full labelling** (`fullLabel`) keeps
the context's labels on old cells and the request's labels on fresh cells literally, and gives
each remaining-index cell its own value.

**Checked.**  The own value is self-visible at its grade (`ownValue_selfVis`: a supremum of
labels self-visible at `j`), dominates every same-grade label below it on either face
(`le_ownValue_old`, `le_ownValue_req`), is monotone in the scope (`ownValue_mono`), and is one
of the existing labels or `⊥` (`ownValue_eq_or`) — so the value set is unchanged and no new
codebook is introduced.  The full labelling is orderly (`fullLabel_selfVis`), keeps the
prescribed labels (`fullLabel_castAdd`, `fullLabel_freshCell`), takes only existing values
(`fullLabel_eq_or`), and **satisfies availability on the whole inventory**
(`fullLabel_availability`): a cell of the same grade with a larger scope is dominated at that
index, on either face and at every mixed index, by the own value; the one hypothesis is that no
old cell is visible on the root face (the empty root, `no_old_on_root_of_isEmpty`).

Rows and consistency are `Knight/MixedRows.lean`'s business; bountifulness is not touched.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd
open CellScheme.restrictFace (pushGraded)

private theorem selfVis_max' {K : ℕ} {a b : ExtOrd} (ha : SelfVis K a) (hb : SelfVis K b) :
    SelfVis K (max a b) := by
  rcases le_total a b with h | h
  · rw [max_eq_right h]; exact hb
  · rw [max_eq_left h]; exact ha

section OwnValues

variable {m n : ℕ} {X : CellScheme (ι := Fin m) Finset.univ}
  {Y : CellScheme (ι := Fin (n + 1)) Finset.univ} {e : Fin n ↪ Fin m}
  (labX : Cell X → ExtOrd) (labY : Cell Y → ExtOrd)

/-- The old cells of grade `j` whose pushed scope lies in `B`. -/
noncomputable def oldBelowIndex (B : Finset (Fin (m + 1))) (j : ℕ) : Finset (Cell X) :=
  Finset.univ.filter fun d => X.grade d = j ∧ (X.scope d).image Fin.castSuccEmb ⊆ B

/-- The request cells of grade `j` whose pushed scope lies in `B`. -/
noncomputable def reqBelowIndex (B : Finset (Fin (m + 1))) (j : ℕ) : Finset (Cell Y) :=
  Finset.univ.filter fun c => Y.grade c = j ∧ (Y.scope c).image (onePointProj e) ⊆ B

/-- **The own value of a graded index**: the supremum of the same-grade labels below it on both
faces. -/
noncomputable def ownValue (B : Finset (Fin (m + 1))) (j : ℕ) : ExtOrd :=
  max ((oldBelowIndex (X := X) B j).sup labX) ((reqBelowIndex (Y := Y) (e := e) B j).sup labY)

theorem le_ownValue_old {B : Finset (Fin (m + 1))} {j : ℕ} {d : Cell X} (hd : X.grade d = j)
    (hs : (X.scope d).image Fin.castSuccEmb ⊆ B) :
    labX d ≤ ownValue (Y := Y) (e := e) labX labY B j :=
  (Finset.le_sup (f := labX) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd, hs⟩)).trans
    (le_max_left _ _)

theorem le_ownValue_req {B : Finset (Fin (m + 1))} {j : ℕ} {c : Cell Y} (hc : Y.grade c = j)
    (hs : (Y.scope c).image (onePointProj e) ⊆ B) :
    labY c ≤ ownValue (X := X) (e := e) labX labY B j :=
  (Finset.le_sup (f := labY) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hc, hs⟩)).trans
    (le_max_right _ _)

theorem ownValue_mono {B B' : Finset (Fin (m + 1))} (h : B ⊆ B') (j : ℕ) :
    ownValue (X := X) (Y := Y) (e := e) labX labY B j ≤
      ownValue (X := X) (Y := Y) (e := e) labX labY B' j := by
  apply max_le_max
  · apply Finset.sup_mono
    intro d hd
    unfold oldBelowIndex at hd ⊢
    rw [Finset.mem_filter] at hd ⊢
    exact ⟨hd.1, hd.2.1, hd.2.2.trans h⟩
  · apply Finset.sup_mono
    intro c hc
    unfold reqBelowIndex at hc ⊢
    rw [Finset.mem_filter] at hc ⊢
    exact ⟨hc.1, hc.2.1, hc.2.2.trans h⟩

/-- The own value is self-visible at its grade. -/
theorem ownValue_selfVis (hX : ∀ d, SelfVis (X.grade d) (labX d))
    (hY : ∀ c, SelfVis (Y.grade c) (labY c)) (B : Finset (Fin (m + 1))) (j : ℕ) :
    SelfVis j (ownValue (e := e) labX labY B j) := by
  apply selfVis_max'
  · refine Finset.sup_induction (selfVis_bot j) (fun _ ha _ hb => selfVis_max' ha hb) ?_
    intro d hd
    have := hX d
    rwa [(Finset.mem_filter.mp hd).2.1] at this
  · refine Finset.sup_induction (selfVis_bot j) (fun _ ha _ hb => selfVis_max' ha hb) ?_
    intro c hc
    have := hY c
    rwa [(Finset.mem_filter.mp hc).2.1] at this

/-- The own value is `⊥` or one of the existing labels. -/
theorem ownValue_eq_or (B : Finset (Fin (m + 1))) (j : ℕ) :
    ownValue (e := e) labX labY B j = ⊥ ∨
      (∃ d, ownValue (e := e) labX labY B j = labX d) ∨
      ∃ c, ownValue (e := e) labX labY B j = labY c := by
  unfold ownValue
  have h1 : (oldBelowIndex (X := X) B j).sup labX = ⊥ ∨
      ∃ d, (oldBelowIndex (X := X) B j).sup labX = labX d := by
    rcases (oldBelowIndex (X := X) B j).eq_empty_or_nonempty with h | h
    · exact Or.inl (by rw [h, Finset.sup_empty])
    · obtain ⟨d, -, hd⟩ := Finset.exists_mem_eq_sup _ h labX
      exact Or.inr ⟨d, hd⟩
  have h2 : (reqBelowIndex (Y := Y) (e := e) B j).sup labY = ⊥ ∨
      ∃ c, (reqBelowIndex (Y := Y) (e := e) B j).sup labY = labY c := by
    rcases (reqBelowIndex (Y := Y) (e := e) B j).eq_empty_or_nonempty with h | h
    · exact Or.inl (by rw [h, Finset.sup_empty])
    · obtain ⟨c, -, hc⟩ := Finset.exists_mem_eq_sup _ h labY
      exact Or.inr ⟨c, hc⟩
  rcases max_choice ((oldBelowIndex (X := X) B j).sup labX)
      ((reqBelowIndex (Y := Y) (e := e) B j).sup labY) with h | h <;> rw [h]
  · rcases h1 with h1 | ⟨d, hd⟩
    · exact Or.inl h1
    · exact Or.inr (Or.inl ⟨d, hd⟩)
  · rcases h2 with h2 | ⟨c, hc⟩
    · exact Or.inl h2
    · exact Or.inr (Or.inr ⟨c, hc⟩)

end OwnValues

/-! ## The full labelling of the inventory -/

section FullLabel

variable {m n : ℕ} {X : CellScheme (ι := Fin m) Finset.univ}
  {Y : CellScheme (ι := Fin (n + 1)) Finset.univ} {e : Fin n ↪ Fin m}
  {Rp : Finset (Finset (Fin (m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
  {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    X.plan.image (Finset.image Fin.castSuccEmb)}
  {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) =
    Y.plan.image (Finset.image (onePointProj e))}
  (labX : Cell X → ExtOrd) (labY : Cell Y → ExtOrd)

/-- **The full labelling**: the context's labels on old cells, the request's on fresh cells,
the own value at each remaining index. -/
noncomputable def fullLabel : Cell (requestInventory X Y e Rp hR hRA hRB) → ExtOrd :=
  Fin.addCases (motive := fun _ => ExtOrd) (fun i => labX i)
    (fun j => match (Fintype.equivFin (FreshReq Y ⊕ OutsideIndex e Rp)).symm j with
      | Sum.inl c => labY c.1
      | Sum.inr b => ownValue (e := e) labX labY b.1.1 b.1.2)

theorem fullLabel_castAdd (i : Cell X) :
    fullLabel (Y := Y) (e := e) (hR := hR) (hRA := hRA) (hRB := hRB) labX labY
      (Fin.castAdd _ i) = labX i :=
  Fin.addCases_left i

theorem fullLabel_freshCell (c : FreshReq Y) :
    fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY (freshCell c) = labY c.1 := by
  unfold fullLabel freshCell
  rw [Fin.addCases_right, Equiv.symm_apply_apply]

theorem fullLabel_outsideCell (b : OutsideIndex e Rp) :
    fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY (outsideCell b) =
      ownValue (e := e) labX labY b.1.1 b.1.2 := by
  unfold fullLabel outsideCell
  rw [Fin.addCases_right, Equiv.symm_apply_apply]

theorem grade_outsideCell (b : OutsideIndex e Rp) :
    (requestInventory X Y e Rp hR hRA hRB).grade (outsideCell b) = b.1.2 :=
  congrArg Prod.snd (cell_outsideCell b)

theorem scope_outsideCell (b : OutsideIndex e Rp) :
    (requestInventory X Y e Rp hR hRA hRB).scope (outsideCell b) = b.1.1 :=
  congrArg Prod.fst (cell_outsideCell b)

theorem grade_freshCell (c : FreshReq Y) :
    (requestInventory X Y e Rp hR hRA hRB).grade (freshCell c) = Y.grade c.1 :=
  congrArg Prod.snd (cell_freshCell c)

theorem scope_freshCell (c : FreshReq Y) :
    (requestInventory X Y e Rp hR hRA hRB).scope (freshCell c) =
      (Y.scope c.1).image (onePointProj e) :=
  congrArg Prod.fst (cell_freshCell c)

/-- The full labelling is orderly. -/
theorem fullLabel_selfVis (hX : ∀ d, SelfVis (X.grade d) (labX d))
    (hY : ∀ c, SelfVis (Y.grade c) (labY c)) (d : Cell (requestInventory X Y e Rp hR hRA hRB)) :
    SelfVis ((requestInventory X Y e Rp hR hRA hRB).grade d)
      (fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d) := by
  rcases requestInventory_cases d with ⟨i, rfl⟩ | ⟨c, rfl⟩ | ⟨b, rfl⟩
  · rw [fullLabel_castAdd, grade_castAdd]
    exact hX i
  · rw [fullLabel_freshCell, grade_freshCell]
    exact hY c.1
  · rw [fullLabel_outsideCell, grade_outsideCell]
    exact ownValue_selfVis labX labY hX hY _ _

/-- The full labelling takes only the existing labels, or `⊥`. -/
theorem fullLabel_eq_or (d : Cell (requestInventory X Y e Rp hR hRA hRB)) :
    fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d = ⊥ ∨
      (∃ i, fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d = labX i) ∨
      ∃ c, fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d = labY c := by
  rcases requestInventory_cases d with ⟨i, rfl⟩ | ⟨c, rfl⟩ | ⟨b, rfl⟩
  · exact Or.inr (Or.inl ⟨i, fullLabel_castAdd labX labY i⟩)
  · exact Or.inr (Or.inr ⟨c.1, fullLabel_freshCell labX labY c⟩)
  · rw [fullLabel_outsideCell]
    exact ownValue_eq_or labX labY _ _

/-- Over the empty root no old cell is visible on the root face. -/
theorem no_old_on_root_of_isEmpty [IsEmpty (Fin n)] (i : Cell X) :
    ¬ X.scope i ⊆ Finset.univ.image e := by
  intro h
  have hpos := X.grade_le_card_scope i
  have hcard := X.grade_pos i
  have himg : (Finset.univ : Finset (Fin n)).image e = ∅ := by
    rw [Finset.univ_eq_empty, Finset.image_empty]
  have : X.scope i = ∅ := by
    rw [himg] at h
    exact Finset.subset_empty.mp h
  rw [this, Finset.card_empty] at hpos
  omega

/-- **Availability of the full labelling on the whole inventory**: a cell of the same grade
with a larger scope is dominated at its index — on the old face by the context's availability,
on the request face by the request's, and at every remaining index by the own value.  The
hypothesis is that no old cell is visible on the root face. -/
theorem fullLabel_availability
    (hn : ∀ i : Cell X, ¬ X.scope i ⊆ Finset.univ.image e)
    (hX : ∀ Sig Xi₀ : Cell X, X.scope Sig ⊆ X.scope Xi₀ → X.grade Sig = X.grade Xi₀ →
      ∃ Xi, X.cell Xi = X.cell Xi₀ ∧ labX Sig ≤ labX Xi)
    (hY : ∀ Sig Xi₀ : Cell Y, Y.scope Sig ⊆ Y.scope Xi₀ → Y.grade Sig = Y.grade Xi₀ →
      ∃ Xi, Y.cell Xi = Y.cell Xi₀ ∧ labY Sig ≤ labY Xi)
    (Sig Xi₀ : Cell (requestInventory X Y e Rp hR hRA hRB))
    (hs : (requestInventory X Y e Rp hR hRA hRB).scope Sig ⊆
      (requestInventory X Y e Rp hR hRA hRB).scope Xi₀)
    (hg : (requestInventory X Y e Rp hR hRA hRB).grade Sig =
      (requestInventory X Y e Rp hR hRA hRB).grade Xi₀) :
    ∃ Xi, (requestInventory X Y e Rp hR hRA hRB).cell Xi =
        (requestInventory X Y e Rp hR hRA hRB).cell Xi₀ ∧
      fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY Sig ≤
        fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY Xi := by
  rcases requestInventory_cases Xi₀ with ⟨i, rfl⟩ | ⟨c, rfl⟩ | ⟨b, rfl⟩
  · -- the old face
    have hold : (requestInventory X Y e Rp hR hRA hRB).scope Sig ⊆
        Finset.univ.image Fin.castSuccEmb := by
      refine hs.trans ?_
      unfold requestInventory
      rw [extendOneWith_scope_castAdd]
      exact Finset.image_subset_image (Finset.subset_univ _)
    obtain ⟨i', rfl⟩ := (extendOneWith_scope_subset_iff (newIndex_last Y e Rp) Sig).mp hold
    have hs' : X.scope i' ⊆ X.scope i := by
      have := hs
      unfold requestInventory at this
      rw [extendOneWith_scope_castAdd, extendOneWith_scope_castAdd] at this
      exact (Finset.image_subset_image_iff Fin.castSuccEmb.injective).mp this
    have hg' : X.grade i' = X.grade i := by
      rwa [grade_castAdd, grade_castAdd] at hg
    obtain ⟨Xi, hXi, hle⟩ := hX i' i hs' hg'
    refine ⟨Fin.castAdd _ Xi, ?_, ?_⟩
    · unfold requestInventory
      rw [extendOneWith_cell_castAdd, extendOneWith_cell_castAdd, hXi]
    · rw [fullLabel_castAdd, fullLabel_castAdd]
      exact hle
  · -- the request face
    have hreq : (requestInventory X Y e Rp hR hRA hRB).scope Sig ⊆
        Finset.univ.image (onePointProj e) :=
      hs.trans (scope_freshCell_subset c)
    rcases requestInventory_cases Sig with ⟨i', rfl⟩ | ⟨c', rfl⟩ | ⟨b', rfl⟩
    · exact absurd ((scope_castAdd_subset_iff i').mp hreq) (hn i')
    · have hs' : Y.scope c'.1 ⊆ Y.scope c.1 := by
        rw [scope_freshCell, scope_freshCell] at hs
        exact (Finset.image_subset_image_iff (onePointProj e).injective).mp hs
      have hg' : Y.grade c'.1 = Y.grade c.1 := by
        rwa [grade_freshCell, grade_freshCell] at hg
      obtain ⟨Xi, hXi, hle⟩ := hY c'.1 c.1 hs' hg'
      have hlast : Fin.last n ∈ Y.scope Xi := by
        change Fin.last n ∈ (Y.cell Xi).1
        rw [hXi]
        exact c.2
      refine ⟨freshCell ⟨Xi, hlast⟩, ?_, ?_⟩
      · rw [cell_freshCell, cell_freshCell, hXi]
      · rw [fullLabel_freshCell, fullLabel_freshCell]
        exact hle
    · exact absurd hreq (scope_outsideCell_not_subset b')
  · -- a remaining index: dominated by the own value
    refine ⟨outsideCell b, rfl, ?_⟩
    rw [fullLabel_outsideCell]
    rw [scope_outsideCell] at hs
    rw [grade_outsideCell] at hg
    rcases requestInventory_cases Sig with ⟨i', rfl⟩ | ⟨c', rfl⟩ | ⟨b', rfl⟩
    · rw [fullLabel_castAdd]
      rw [grade_castAdd] at hg
      refine le_ownValue_old labX labY hg ?_
      have := hs
      unfold requestInventory at this
      rwa [extendOneWith_scope_castAdd] at this
    · rw [fullLabel_freshCell]
      rw [grade_freshCell] at hg
      rw [scope_freshCell] at hs
      exact le_ownValue_req labX labY hg hs
    · rw [fullLabel_outsideCell]
      rw [grade_outsideCell] at hg
      rw [scope_outsideCell] at hs
      rw [hg]
      exact ownValue_mono labX labY hs _

end FullLabel

end VaughtConjecture.Knight

end

end _Consolidated_020
