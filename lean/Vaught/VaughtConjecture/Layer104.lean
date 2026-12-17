/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer053
public import VaughtConjecture.Layer058
public import VaughtConjecture.Layer101
public import VaughtConjecture.Layer102

/-!
# `VaughtConjecture.Layer104`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.GrowthStableCalibration
section _Consolidated_001

/-! # Actual reference acquisition for a proper stable marker

Old-block references are acquired in the original model. The new stable block
uses the attained marker itself. A subsequent growth cover contains both and
places them below an actual top cap of sufficiently high grade. No occurrence
of the chosen stable donor is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthStableCalibration
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}

/-- The stable cap bound, with the proof from integration's
`SameStageCalibration.stable_ge_of_top`, without its guard dependencies. -/
theorem stable_cap_bound (hM : W.IsModel) {m : ℕ} {u : Fin m ↪ M} {Q : S α.1 m}
    (hQ : W.eval u = some Q) {c : Cell Q.scheme.scheme} (hc : Q.label c = ⊤) :
    ofOrd (α.1 + Q.scheme.scheme.grade c) ≤ W.stableValue u Q c := by
  have hα := le_stableValue_of_top (R := W) hQ hc
  have hvis : SelfVis (Q.scheme.scheme.grade c) (W.stableValue u Q c) :=
    ((stableLiftRespects hM hQ).orderly c).symm
  rcases ExtOrd.cases (W.stableValue u Q c) with hb | ht | ⟨γ, hγ⟩
  · rw [hb] at hα; exact absurd hα (not_ofOrd_le_bot _)
  · rw [ht]; exact le_top
  · rw [hγ] at hα hvis ⊢
    rw [selfVis_ofOrd_iff] at hvis
    have hlim := limitPart_mono (ofOrd_le_ofOrd.mp hα)
    rw [limitPart_eq_self_of_isNonSuccessor (Or.inr α.2)] at hlim
    apply ofOrd_le_ofOrd.mpr
    calc α.1 + (Q.scheme.scheme.grade c : Ordinal.{0})
        ≤ limitPart γ + (Q.scheme.scheme.grade c : Ordinal.{0}) := add_le_add_left hlim _
      _ ≤ limitPart γ + finitePart γ := add_le_add_right (Nat.cast_le.mpr hvis) _
      _ = γ := limitPart_add_finitePart γ

/-- Construct all block references under one actual cap, while retaining both
the requested root and the independently supplied attained marker. The floor
`L` is chosen before this construction; the physical grade is strictly larger.
The root may be empty. -/
theorem exists_calibration (hM : W.IsModel) (hg : W.HasTopGradeGrowth)
    {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n} (hp : W.eval t = some p)
    (a : Cell p.scheme.scheme) (hatop : p.label a = ⊤) {i : ℕ}
    (ha : W.stableValue t p a = ofOrd (α.1 + i))
    {k : ℕ} (s : Fin k ↪ M) (p₀ : S α.1 k) (hs : W.eval s = some p₀)
    (S : Finset Ordinal.{0}) (hS : ∀ μ ∈ S, limitPart μ = μ)
    (hle : ∀ μ ∈ S, μ ≤ α.1) (L : ℕ) :
    ∃ (m : ℕ) (u : Fin m ↪ M) (Q : Knight.S α.1 m), W.eval u = some Q ∧
      ∃ (g : Fin k ↪ Fin m) (f : Fin n ↪ Fin m), g.trans u = s ∧ f.trans u = t ∧
        typeMap g Q = some p₀ ∧ ∃ hf : typeMap f Q = some p,
          ∃ (c : Cell Q.scheme.scheme), Q.scheme.scheme.scope c = Finset.univ ∧
            Q.label c = ⊤ ∧ L < Q.scheme.scheme.grade c ∧ i < Q.scheme.scheme.grade c ∧
            ∃ hab : GradedLe (Q.scheme.scheme.cell (mapCell hf a)) (Q.scheme.scheme.cell c),
              W.stableValue u Q (mapCell hf a) = ofOrd (α.1 + i) ∧
              ofOrd (α.1 + L) < W.stableValue u Q c ∧
              ofOrd (α.1 + i) < W.stableValue u Q c ∧
              ∃ (ref : Ordinal.{0} → Q.scheme.scheme.below (Q.scheme.scheme.cell c))
                (off : Ordinal.{0} → ℕ),
                (∀ μ ∈ S, off μ < Q.scheme.scheme.grade c ∧
                  W.stableValue u Q (ref μ).1 = ofOrd (μ + off μ) ∧
                  ofOrd (μ + off μ) < W.stableValue u Q c) ∧
                ref α.1 = ⟨mapCell hf a, hab⟩ ∧ off α.1 = i := by
  classical
  let old := S.filter (fun μ => μ < α.1)
  have hold : ∀ μ ∈ old, IsNonSuccessor μ ∧ μ < α.1 := by
    intro μ hμ
    have hm := Finset.mem_filter.mp hμ
    exact ⟨hS μ hm.1 ▸ CappedDonor.isNonSuccessor_limitPart μ, hm.2⟩
  obtain ⟨C⟩ := exists_rawReferenceContext hM p₀ hs old hold
  obtain ⟨z, hxz, ⟨g, hgu⟩, hhigh, c, hsc, hgr, hc⟩ :=
    exists_high_common_cover hM.consistent hM.covering hg ⟨n, t, p, hp⟩ C.ctx
      (max (max L C.m) (max C.offsetBound i))
  obtain ⟨f, hfu, hf⟩ := hxz
  let m := z.arity
  let u := z.tuple
  let Q := z.type
  have hQ : W.eval u = some Q := z.eval_eq
  have hfloor : max (max L C.m) (max C.offsetBound i) < Q.topGrade := hhigh
  have hi : i < Q.topGrade := by omega
  have hab : GradedLe (Q.scheme.scheme.cell (mapCell hf a)) (Q.scheme.scheme.cell c) := by
    constructor
    · change Q.scheme.scheme.scope (mapCell hf a) ⊆ Q.scheme.scheme.scope c
      rw [hsc]; exact Finset.subset_univ _
    · change Q.scheme.scheme.grade (mapCell hf a) ≤ Q.scheme.scheme.grade c
      rw [grade_mapCell, hgr]
      exact (le_csSup p.topGrades_bddAbove (grade_mem_topGrades hatop)).trans
        (topGrade_le_of_typeMap_eq_some hf)
  have hgQ : typeMap g Q = some C.p₀ := by
    have h := hM.consistent u Q g hQ
    rw [hgu, C.eval_ctx, knightTower_pull] at h
    exact h.symm
  have hroot : (C.proj.trans g).trans u = s := by
    rw [Function.Embedding.trans_assoc, hgu, C.proj_ctx]
  have hrootQ : typeMap (C.proj.trans g) Q = some p₀ := by
    have h := hM.consistent u Q (C.proj.trans g) hQ
    rw [hroot, hs, knightTower_pull] at h
    exact h.symm
  have hL : L < Q.scheme.scheme.grade c := by rw [hgr]; omega
  have hi' : i < Q.scheme.scheme.grade c := by rwa [hgr]
  have hm : C.m < Q.scheme.scheme.grade c := by rw [hgr]; omega
  have hoff : C.offsetBound < Q.scheme.scheme.grade c := by rw [hgr]; omega
  have hbound := stable_cap_bound hM hQ hc
  have hcut : ofOrd (α.1 + L) < W.stableValue u Q c :=
    (ofOrd_lt_ofOrd.mpr (add_lt_add_right (Nat.cast_lt.mpr hL) _)).trans_le hbound
  have hai : ofOrd (α.1 + i) < W.stableValue u Q c :=
    (ofOrd_lt_ofOrd.mpr (add_lt_add_right (Nat.cast_lt.mpr hi') _)).trans_le hbound
  have hmarker : W.stableValue u Q (mapCell hf a) = ofOrd (α.1 + i) := by
    rw [stableValue_mapCell' hM.consistent hQ hfu hf, ha]
  have hbelow (d : Cell C.p₀.scheme.scheme) :
      GradedLe (Q.scheme.scheme.cell (mapCell hgQ d)) (Q.scheme.scheme.cell c) := by
    constructor
    · change Q.scheme.scheme.scope (mapCell hgQ d) ⊆ Q.scheme.scheme.scope c
      rw [hsc]; exact Finset.subset_univ _
    · change Q.scheme.scheme.grade (mapCell hgQ d) ≤ Q.scheme.scheme.grade c
      rw [grade_mapCell]
      exact (C.p₀.scheme.scheme.grade_le_card_scope d).trans
        ((Finset.card_le_univ _).trans (by simpa using hm.le))
  let ref : Ordinal.{0} → Q.scheme.scheme.below (Q.scheme.scheme.cell c) := fun μ =>
    if μ = α.1 then ⟨mapCell hf a, hab⟩ else
      if hμ : μ ∈ old then ⟨mapCell hgQ (C.repBase ⟨μ, hμ⟩), hbelow _⟩ else
        ⟨c, GradedLe.refl _⟩
  let off : Ordinal.{0} → ℕ := fun μ => if μ = α.1 then i else
    if hμ : μ ∈ old then C.repOff ⟨μ, hμ⟩ else 0
  refine ⟨m, u, Q, hQ, C.proj.trans g, f, hroot, hfu, hrootQ, hf, c, hsc, hc,
    hL, hi', hab, hmarker, hcut, hai, ref, off, ?_, ?_, by simp [off]⟩
  swap
  · apply Subtype.ext
    simp [ref]
  intro μ hμ
  by_cases heq : μ = α.1
  · subst μ; simpa [ref, off] using And.intro hi' (And.intro hmarker hai)
  · have hmα := lt_of_le_of_ne (hle μ hμ) heq
    have hmem : μ ∈ old := Finset.mem_filter.mpr ⟨hμ, hmα⟩
    let b : old := ⟨μ, hmem⟩
    have hlab := C.rep_label b
    have hnt : C.p₀.label (C.repBase b) ≠ ⊤ := hlab ▸ ofOrd_ne_top _
    have hstable : W.stableValue u Q (mapCell hgQ (C.repBase b)) =
        ofOrd (μ + C.repOff b) := by
      rw [stableValue_mapCell' hM.consistent hQ hgu hgQ,
        stableValue_of_ne_top hM.consistent hM.covering C.eval_ctx hnt, hlab]
    have hlt : ofOrd (μ + C.repOff b) < W.stableValue u Q c := by
      have hb := (C.p₀.label_bound (C.repBase b)).resolve_right hnt
      rw [hlab] at hb
      exact hb.trans_le ((ofOrd_le_ofOrd.mpr le_self_add).trans hbound)
    simpa [ref, off, heq, hmem, b] using
      And.intro ((C.rep_off_le b).trans_lt hoff) (And.intro hstable hlt)

end
end VaughtConjecture.Knight.GrowthStableCalibration

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthFiniteCapRequests
section _Consolidated_002

/-! # Calibrated requests for a chosen next-block donor

The finite cutoff is chosen from the entire donor vector, not only its root.
Correctness gives separate exact-proper and high-value receipts; it does not
force donor tops to remain top.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthFiniteCapRequests
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CappedDonor
noncomputable section

theorem block_le {α : LimitStage} {β : Ordinal.{0}} (hβ : β < α.nextBlock.1) :
    limitPart β ≤ α.1 := by
  rcases lt_or_ge β α.1 with h | h
  · exact (limitPart_le β).trans h.le
  · obtain ⟨k, rfl⟩ := exists_nat_of_lt_add_omega h hβ
    rw [limitPart_add_nat_of_limit (limitPart_eq_self_of_isNonSuccessor (Or.inr α.2))]

theorem blocks_limit {α : LimitStage} {n : ℕ} (q : S α.nextBlock.1 (n + 1))
    (μ : Ordinal.{0}) (hμ : μ ∈ blocks q) : limitPart μ = μ := by
  obtain ⟨r, hr, rfl⟩ := mem_blocks.mp hμ
  exact limitPart_eq_self_of_isNonSuccessor (donorRequests_ok q r hr).1

theorem blocks_le {α : LimitStage} {n : ℕ} (q : S α.nextBlock.1 (n + 1))
    (μ : Ordinal.{0}) (hμ : μ ∈ blocks q) : μ ≤ α.1 := by
  obtain ⟨r, hr, rfl⟩ := mem_blocks.mp hμ
  obtain ⟨d, β, hd, rfl⟩ := mem_donorRequests.mp hr
  exact block_le (ofOrd_lt_ofOrd.mp (hd ▸ (q.label_bound d).resolve_right
    (hd ▸ ofOrd_ne_top _)))

/-- One finite cutoff dominates every proper donor label and every represented
offset, with an independently requested floor. -/
theorem exists_cut {α : LimitStage} {n : ℕ} (q : S α.nextBlock.1 (n + 1)) (floor : ℕ) :
    ∃ L : ℕ, floor < L ∧ n + 1 < L ∧
      (∀ d β, q.label d = ofOrd β → finitePart β < L) ∧
      ∀ d, q.label d ≠ ⊤ → q.label d < ofOrd (α.1 + L) := by
  classical
  let L := max floor (max (n + 1)
    (Finset.univ.sup (fun d : Cell q.scheme.scheme => finitePart (ordOf (q.label d))))) + 1
  have hfp (d) (β) (hd : q.label d = ofOrd β) : finitePart β < L := by
    have h := Finset.le_sup (f := fun d : Cell q.scheme.scheme =>
      finitePart (ordOf (q.label d))) (Finset.mem_univ d)
    rw [hd, ordOf_ofOrd] at h
    dsimp [L]; omega
  refine ⟨L, by dsimp [L]; omega, by dsimp [L]; omega, hfp, ?_⟩
  intro d hnt
  rcases ExtOrd.cases (q.label d) with hb | ht | ⟨β, hd⟩
  · rw [hb]; exact bot_lt_ofOrd _
  · exact (hnt ht).elim
  · have hb := block_le (ofOrd_lt_ofOrd.mp (hd ▸ (q.label_bound d).resolve_right hnt))
    rw [hd]
    apply ofOrd_lt_ofOrd.mpr
    calc β = limitPart β + finitePart β := (limitPart_add_finitePart β).symm
      _ < limitPart β + (L : Ordinal.{0}) := add_lt_add_right (Nat.cast_lt.mpr (hfp d β hd)) _
      _ ≤ α.1 + (L : Ordinal.{0}) := add_le_add_left hb _

variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}

def requests (c : Cell DA) (L : ℕ) (hL : L < DA.grade c)
    (a : DA.below (DA.cell c)) (ref : Ordinal.{0} → DA.below (DA.cell c))
    (P : Cell DQ → ExtOrd) : Requests DA DQ where
  C := c
  N := DA.grade c
  R := L
  R_lt_N := hL
  Z := {d | P d = ⊥}
  F := {d | P d ≠ ⊥ ∧ P d ≠ ⊤}
  T := {d | P d = ⊤}
  ρ d := ref (limitPart (ordOf (P d)))
  off d := finitePart (ordOf (P d))
  a := a

variable (c : Cell DA) (L : ℕ) (hL : L < DA.grade c)
  (a : DA.below (DA.cell c)) (ref : Ordinal.{0} → DA.below (DA.cell c))
  (P : Cell DQ → ExtOrd) (w : Cell DA → ExtOrd)
  {α : Ordinal.{0}} (hα : limitPart α = α) {i : ℕ} (hi : i < DA.grade c)
  (ha : w a.1 = ofOrd (α + i)) (hcut : ofOrd (α + L) < w c)
  (off : Ordinal.{0} → ℕ)
  (href : ∀ d β, P d = ofOrd β → off (limitPart β) < DA.grade c ∧
    w (ref (limitPart β)).1 = ofOrd (limitPart β + off (limitPart β)))
  (hproper : ∀ d, P d ≠ ⊤ → P d < ofOrd (α + L))

include href in
theorem tOf_eq {d : Cell DQ} (hd : P d ≠ ⊥ ∧ P d ≠ ⊤) :
    (requests c L hL a ref P).tOf ((requests c L hL a ref P).sec w) d =
      min (P d) (w c) := by
  rcases ExtOrd.cases (P d) with hb | ht | ⟨β, hβ⟩
  · exact (hd.1 hb).elim
  · exact (hd.2 ht).elim
  obtain ⟨ho, hr⟩ := href d β hβ
  change min (extVisibilityReplace (w (ref (limitPart (ordOf (P d)))).1)
    (DA.grade c) (finitePart (ordOf (P d)))) (w c) = _
  rw [hβ, ordOf_ofOrd, hr, extVisibilityReplace_of_finitePart_lt (by
    rw [finitePart_limitPart_add_nat]; exact ho), limitPart_limitPart_add_nat,
    limitPart_add_finitePart]

include hα hi ha hcut in
theorem dOf_eq :
    (requests c L hL a ref P).dOf ((requests c L hL a ref P).sec w) = ofOrd (α + L) := by
  change min (extVisibilityReplace (w a.1) (DA.grade c) L) (w c) = _
  rw [ha, extVisibilityReplace_of_finitePart_lt (by
    rw [finitePart_add_nat_of_limit hα]; exact hi), limitPart_add_nat_of_limit hα,
    min_eq_left hcut.le]

include href in
/-- The same compatible vector satisfies the activated receiving relation.
This is derived from reference readings, not assumed as admission. -/
theorem correct : (requests c L hL a ref P).Correct
    ((requests c L hL a ref P).sec w) P := by
  refine ⟨?_, ?_, ?_⟩
  · intro d hd
    change min (P d) (w c) = ⊥
    rw [hd]; exact min_eq_left bot_le
  · intro d hd
    exact (tOf_eq c L hL a ref P w off href hd).symm
  · intro d hd
    change min (extVisibilityReplace (w a.1) (DA.grade c) L) (w c) ≤ min (P d) (w c)
    rw [hd, min_top_left]
    exact min_le_right _ _

include href hproper hcut in
/-- Exact proper readback is separate from the high-request inequality. -/
theorem proper_readback {v : Cell DQ → ExtOrd}
    (h : (requests c L hL a ref P).Correct ((requests c L hL a ref P).sec w) v)
    {d : Cell DQ} (hd : P d ≠ ⊥ ∧ P d ≠ ⊤) : v d = P d := by
  have he := h.2.1 d hd
  rw [tOf_eq c L hL a ref P w off href hd] at he
  have hlt := (hproper d hd.2).trans hcut
  rw [min_eq_left hlt.le] at he
  exact eq_of_min_eq_of_lt' he hlt

include hα hi ha hcut in
/-- High requests need not be literal tops: their separate receipt is a value
at least the calibrated cutoff. -/
theorem high_readback {v : Cell DQ → ExtOrd}
    (h : (requests c L hL a ref P).Correct ((requests c L hL a ref P).sec w) v)
    {d : Cell DQ} (hd : P d = ⊤) : ofOrd (α + L) ≤ v d := by
  have he := h.2.2 d hd
  rw [dOf_eq c L hL a ref P w hα hi ha hcut] at he
  exact he.trans (min_le_left _ _)

end
end VaughtConjecture.Knight.GrowthFiniteCapRequests

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthStableTemplate
section _Consolidated_003

/-! # The relative datum on a calibrated actual context

Construct the cleaned native source, shorter donor encoding, literal root
restoration and relative datum on the same private scheme. The admitted state
is the stable private vector paired with the chosen donor, not the native
encoded template. There is no physical-receiving assertion here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthStableTemplate
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CappedDonor
open CellScheme.restrictFace
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}

theorem exists_input_at (hM : W.IsModel) {n J : ℕ} (hn : 0 < n)
    {t : Fin n ↪ M} {p : S α.1 n} (hp : W.eval t = some p)
    {u : Fin J ↪ M} {C : S α.1 J} (hC : W.eval u = some C)
    {f : Fin n ↪ Fin J} (hfu : f.trans u = t) (hf : typeMap f C = some p)
    (q : S α.nextBlock.1 (n + 1)) (hq : IsCoface (stableLiftType hM t p hp) q)
    (c : Cell C.scheme.scheme) (hsc : C.scheme.scheme.scope c = Finset.univ)
    (hc : C.label c = ⊤) (L : ℕ) (hnL : n + 1 < L) (hLN : L < C.scheme.scheme.grade c)
    (a : C.scheme.scheme.below (C.scheme.scheme.cell c)) {i : ℕ}
    (hi : i < C.scheme.scheme.grade c) (ha : W.stableValue u C a.1 = ofOrd (α.1 + i))
    (hai : ofOrd (α.1 + i) < W.stableValue u C c)
    (hcut : ofOrd (α.1 + L) < W.stableValue u C c)
    (ref : Ordinal.{0} → C.scheme.scheme.below (C.scheme.scheme.cell c))
    (off : Ordinal.{0} → ℕ)
    (href : ∀ μ ∈ blocks q, off μ < C.scheme.scheme.grade c ∧
      W.stableValue u C (ref μ).1 = ofOrd (μ + off μ) ∧
      ofOrd (μ + off μ) < W.stableValue u C c)
    (hfp : ∀ d β, q.label d = ofOrd β → finitePart β < L)
    (hproper : ∀ d, q.label d ≠ ⊤ → q.label d < ofOrd (α.1 + L)) :
    ∃ (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
      (hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme)
      (hvC : Finset.univ.image f ∈ C.scheme.scheme.plan)
      (hF : C.scheme.restrictFace f hvC = p.scheme)
      (X : RelativeData C.scheme.scheme C.scheme.rows q.scheme.scheme q.scheme.rows),
      X.req = GrowthFiniteCapRequests.requests c L hLN a ref q.label ∧
      X.top = (Finset.univ, n + 1) ∧
      Nonempty (Growth.RootAttachment p.scheme Fin.castSuccEmb hvP hP f hvC hF X) ∧
      (∀ j, Growth.Admitted X j (GrowthStableSelectedInput.state
        (W := W) (u := u) (C := C) (q := q))) ∧
      HEq X.ZA {d : C.scheme.scheme.below (C.scheme.scheme.cell c) | C.label d.1 = ⊥} := by
  classical
  obtain ⟨hvP, hvC, hP, hF⟩ := GrowthStableSelectedInput.common_faces hM hp hf hq
  let root : Finset (Fin (n + 1)) × ℕ := (Finset.univ.image Fin.castSuccEmb, n)
  let top : Finset (Fin (n + 1)) × ℕ := (Finset.univ, n + 1)
  have hbelow : GradedLe (Finset.univ.image f, n) (C.scheme.scheme.cell c) := by
    constructor
    · change Finset.univ.image f ⊆ C.scheme.scheme.scope c
      rw [hsc]; exact Finset.subset_univ _
    · exact (Nat.le_succ n).trans (hnL.le.trans hLN.le)
  let κ := Growth.literalKappa p.scheme Fin.castSuccEmb hvP hP f hvC hF c hbelow
  have hlit (d : q.scheme.scheme.below root) : q.label d.1 = W.stableValue u C (κ d).1 := by
    have hP' := restrictFace_eq_of_typeMap_eq_some hq
    have hC' := restrictFace_eq_of_typeMap_eq_some
      (GrowthStableSelectedInput.stable_face hM hp hC hfu)
    change q.label d.1 = W.stableValue u C (commonFace Fin.castSuccEmb hvP hP f hvC hF n d).1
    rw [commonFace_val]
    exact ((StageType.label_castCell hC'.symm _).trans
      ((StageType.label_castCell hP' _).trans
        (congrArg q.label (toCell_belowEquiv_symm_val _ _ _ _ d)))).symm
  have hroot : ∀ s, RespectsSemanticsBelow C.scheme.rows (C.scheme.scheme.cell c) s →
      RespectsSemanticsBelow q.scheme.rows root (fun d => s (κ d)) :=
    fun _ hs => Growth.literalKappa_lawful _ _ _ _ _ _ _ _ _ hs
  have hrmem : root ∈ Plan.gradedPlan q.scheme.scheme.plan :=
    Plan.mem_gradedPlan.mpr ⟨hvP, hn, by
      change n ≤ (Finset.univ.image Fin.castSuccEmb).card
      rw [Finset.card_image_of_injective _ Fin.castSuccEmb.injective]
      simp⟩
  have htmem : top ∈ Plan.gradedPlan q.scheme.scheme.plan :=
    Plan.mem_gradedPlan.mpr ⟨q.scheme.scheme.isPlan.domain_mem,
      Nat.succ_pos n, by simp [top]⟩
  have hrt : GradedLe root top := ⟨Finset.subset_univ _, Nat.le_succ _⟩
  have hrne : root ≠ top := fun h => Nat.succ_ne_self n (congrArg Prod.snd h).symm
  have htop (d) : GradedLe (q.scheme.scheme.cell d) top := by
    refine ⟨Finset.subset_univ _, (q.scheme.scheme.grade_le_card_scope d).trans ?_⟩
    simpa using Finset.card_le_univ (q.scheme.scheme.scope d)
  let req := GrowthFiniteCapRequests.requests c L hLN a ref q.label
  obtain ⟨e, he, hebot, heeq, τ, hτ, -, hchart⟩ :=
    GrowthStableSelectedInput.exists_cleaned_source_chart hM hC c hc
  have heproper (d) : e d ≠ ⊤ := by
    by_cases hb : C.label d.1 = ⊥
    · rw [(hebot d).mpr hb]; exact bot_ne_top
    · rw [heeq d hb]
      rcases C.scheme.rows_coded c d with h | ⟨i, j, _, h⟩
      · rw [h]; exact bot_ne_top
      · rw [h]; exact ofOrd_ne_top _
  have hebot' (d) : e d = ⊥ ↔ W.stableValue u C d.1 = ⊥ :=
    (hebot d).trans (GrowthStableSelectedInput.private_bottom hM hC d.1).symm
  have hblocks (d β) (hd : q.label d = ofOrd β) :
      limitPart β ∈ blocks q ∧ finitePart β < L :=
    ⟨mem_blocks.mpr ⟨_, mem_donorRequests.mpr ⟨d, β, hd, rfl⟩, rfl⟩, hfp d β hd⟩
  have hread (μ) (hμ : μ ∈ blocks q) : τ (e (ref μ)) = ofOrd (μ + off μ) := by
    rw [hchart, (href μ hμ).2.1, min_eq_left (href μ hμ).2.2.le]
  have hfields (d) (hd : d ∈ req.F) : ∃ β, q.label d = ofOrd β ∧
      req.ρ d = ref (limitPart β) ∧ req.off d = finitePart β := by
    rcases ExtOrd.cases (q.label d) with hb | ht | ⟨β, hβ⟩
    · exact (hd.1 hb).elim
    · exact (hd.2 ht).elim
    refine ⟨β, hβ, ?_, ?_⟩ <;>
      simp only [req, GrowthFiniteCapRequests.requests, hβ, ordOf_ofOrd]
  obtain ⟨V, hV, hVr, hVc, hframe, -, -, -⟩ :=
    GrowthFiniteCapTemplate.exists_template req e he heproper (W.stableValue u C) hebot' hτ
      hchart (limitPart_eq_self_of_isNonSuccessor (Or.inr α.2)) hi ha hai hcut
      (blocks q) (GrowthFiniteCapRequests.blocks_limit q) (GrowthFiniteCapRequests.blocks_le q)
      ref off (fun μ hμ => (href μ hμ).1) hread q.respects hblocks hproper
      hrmem htmem hrt hrne htop hnL κ hroot q.scheme.bountiful hlit
      (fun _ h => h) (fun _ h => h) hfields
  have href' (d β) (hd : q.label d = ofOrd β) :
      off (limitPart β) < C.scheme.scheme.grade c ∧
        W.stableValue u C (ref (limitPart β)).1 = ofOrd (limitPart β + off (limitPart β)) :=
    ⟨(href _ (hblocks d β hd).1).1, (href _ (hblocks d β hd).1).2.1⟩
  let X : RelativeData C.scheme.scheme C.scheme.rows q.scheme.scheme q.scheme.rows := {
    req := req
    grade_C := rfl
    ZA := {d | C.label d.1 = ⊥}
    C_notin := by change C.label c ≠ ⊥; rw [hc]; exact top_ne_bot
    a_notin := by
      intro hb
      have h := (GrowthStableSelectedInput.private_bottom hM hC a.1).mpr hb
      rw [ha] at h; exact ofOrd_ne_bot _ h
    ρ_notin := by
      intro d hd hb
      obtain ⟨β, hβ, hρ, -⟩ := hfields d hd
      have h := (GrowthStableSelectedInput.private_bottom hM hC (req.ρ d).1).mpr hb
      rw [hρ, (href' d β hβ).2] at h
      exact ofOrd_ne_bot _ h
    off_lt := by
      intro d hd
      obtain ⟨β, hβ, -, ho⟩ := hfields d hd
      rw [ho]; exact (hfp d β hβ).le.trans hLN.le
    e := e
    e_bot := hebot
    e_eq := heeq
    root := root
    top := top
    root_mem := hrmem
    top_mem := htmem
    root_le := hrt
    root_ne := hrne
    below_top := htop
    top_le_N := hnL.le.trans hLN.le
    κ := κ
    hroot := hroot
    bountiful := q.scheme.bountiful
    cover := fun d => by
      by_cases hb : q.label d = ⊥
      · exact Or.inl hb
      by_cases ht : q.label d = ⊤
      · exact Or.inr (Or.inr (Or.inl ht))
      exact Or.inr (Or.inl ⟨hb, ht⟩)
    V := V
    V_respects := hV
    V_root := hVr
    V_correct := hVc
    frame := hframe }
  refine ⟨hvP, hP, hvC, hF, X, rfl, rfl, ⟨⟨rfl, fun _ => rfl⟩⟩, ?_, HEq.rfl⟩
  intro j
  refine ⟨(stableLiftRespects hM hC).toBelow _, q.respects.toBelow _, ?_, hlit, ?_⟩
  · intro d
    cases d with
    | inl d =>
      have hv : SelfVis (C.scheme.scheme.grade d) (W.stableValue u C d) :=
        ((stableLiftRespects hM hC).orderly d).symm
      exact hv.mono (C.scheme.scheme.grade_pos d)
    | inr d =>
      have hv : SelfVis (q.scheme.scheme.grade d) (q.label d) := (q.respects.orderly d).symm
      exact hv.mono (q.scheme.scheme.grade_pos d)
  · intro _ _
    exact GrowthFiniteCapRequests.correct c L hLN a ref q.label (W.stableValue u C) off href'

/-- End-to-end scalar input acquisition. The marker is an attained proper
stable value at an actual top, and growth supplies the later cap. No calibrated
context, source alignment, encoded template or activated admission is supplied.

The final two receipts deliberately differ: non-top donor labels are recovered
exactly, whereas donor tops are only forced strictly above the requested cut.
The positive-root restriction belongs to the existing `RelativeData` geometry.
-/
theorem exists_input (hM : W.IsModel) (hg : W.HasTopGradeGrowth)
    {k : ℕ} {s : Fin k ↪ M} {p₀ : S α.1 k} (hs : W.eval s = some p₀)
    (a₀ : Cell p₀.scheme.scheme) (hatop : p₀.label a₀ = ⊤) {i : ℕ}
    (ha₀ : W.stableValue s p₀ a₀ = ofOrd (α.1 + i))
    {n : ℕ} (hn : 0 < n) {t : Fin n ↪ M} {p : S α.1 n} (hp : W.eval t = some p)
    (q : S α.nextBlock.1 (n + 1)) (hq : IsCoface (stableLiftType hM t p hp) q)
    (γ : Ordinal.{0}) (hγ : γ < α.nextBlock.1) :
    ∃ (J : ℕ) (u : Fin J ↪ M) (C : S α.1 J), W.eval u = some C ∧
      ∃ (f : Fin n ↪ Fin J), f.trans u = t ∧ typeMap f C = some p ∧
        ∃ (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
          (hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme)
          (hvC : Finset.univ.image f ∈ C.scheme.scheme.plan)
          (hF : C.scheme.restrictFace f hvC = p.scheme)
          (X : RelativeData C.scheme.scheme C.scheme.rows q.scheme.scheme q.scheme.rows),
          X.top = (Finset.univ, n + 1) ∧ n + 1 < X.req.N ∧
          C.scheme.scheme.scope X.req.C = Finset.univ ∧ C.label X.req.C = ⊤ ∧
          Nonempty (Growth.RootAttachment p.scheme Fin.castSuccEmb hvP hP f hvC hF X) ∧
          X.ZA = {d | C.label d.1 = ⊥} ∧
          (∀ j, Growth.Admitted X j (GrowthStableSelectedInput.state
            (W := W) (u := u) (C := C) (q := q))) ∧
          (∀ v : Cell q.scheme.scheme → ExtOrd,
            X.req.Correct (X.req.sec (W.stableValue u C)) v →
              (∀ d, q.label d ≠ ⊤ → v d = q.label d) ∧
              (∀ d, q.label d = ⊤ → ofOrd γ < v d)) := by
  classical
  have hfloor : ∃ b : ℕ, γ < α.1 + b := by
    rcases lt_or_ge γ α.1 with h | h
    · exact ⟨0, by simpa using h⟩
    · obtain ⟨b, rfl⟩ := exists_nat_of_lt_add_omega h hγ
      exact ⟨b + 1, add_lt_add_right (Nat.cast_lt.mpr (Nat.lt_succ_self b)) _⟩
  obtain ⟨b, hb⟩ := hfloor
  obtain ⟨L, hbL, hnL, hfp, hproper⟩ := GrowthFiniteCapRequests.exists_cut q b
  have hγL : ofOrd γ < ofOrd (α.1 + L) :=
    ofOrd_lt_ofOrd.mpr (hb.trans (add_lt_add_right (Nat.cast_lt.mpr hbL) _))
  obtain ⟨J, u, C, hC, f, g, hfu, -, hf, hg₀, c, hsc, hc, hLN, hi,
    hab, ha, hcut, hai, ref, off, href, -, -⟩ :=
    GrowthStableCalibration.exists_calibration hM hg hs a₀ hatop ha₀ t p hp (blocks q)
      (GrowthFiniteCapRequests.blocks_limit q) (GrowthFiniteCapRequests.blocks_le q) L
  let a : C.scheme.scheme.below (C.scheme.scheme.cell c) := ⟨mapCell hg₀ a₀, hab⟩
  obtain ⟨hvP, hP, hvC, hF, X, hreq, htop, hattach, hadmit, hclass⟩ :=
    exists_input_at hM hn hp hC hfu hf q hq c hsc hc L hnL hLN a hi ha hai hcut
      ref off href hfp hproper
  have hcap : X.req.C = c := congrArg Requests.C hreq
  have hN : X.req.N = C.scheme.scheme.grade c := congrArg Requests.N hreq
  refine ⟨J, u, C, hC, f, hfu, hf, hvP, hP, hvC, hF, X, htop,
    by rw [hN]; exact hnL.trans hLN, hcap.symm ▸ hsc, hcap.symm ▸ hc, hattach,
    ?_, hadmit, ?_⟩
  · cases hcap
    exact eq_of_heq hclass
  · intro v hv
    rw [hreq] at hv
    have href' (d β) (hd : q.label d = ofOrd β) :
        off (limitPart β) < C.scheme.scheme.grade c ∧
          W.stableValue u C (ref (limitPart β)).1 = ofOrd (limitPart β + off (limitPart β)) := by
      have hm := mem_blocks.mpr ⟨_, mem_donorRequests.mpr ⟨d, β, hd, rfl⟩, rfl⟩
      exact ⟨(href _ hm).1, (href _ hm).2.1⟩
    constructor
    · intro d hnt
      by_cases hb : q.label d = ⊥
      · have he := hv.1 d hb
        change min (v d) (W.stableValue u C c) = ⊥ at he
        have hcb : W.stableValue u C c ≠ ⊥ := ne_of_gt ((bot_lt_ofOrd _).trans hcut)
        exact ((min_eq_bot.mp he).resolve_right hcb).trans hb.symm
      · exact GrowthFiniteCapRequests.proper_readback c L hLN a ref q.label
          (W.stableValue u C) hcut off href' hproper hv ⟨hb, hnt⟩
    · intro d hd
      exact hγL.trans_le (GrowthFiniteCapRequests.high_readback c L hLN a ref q.label
        (W.stableValue u C) (limitPart_eq_self_of_isNonSuccessor (Or.inr α.2))
        hi ha hcut hv hd)

/-- The two downstream selected-donor receipts, kept separate. `B` can be
the literal new singleton face. The full-grade receipt does not use that
face's existence or same-grade availability. Physical correctness must still
be established before this scalar consequence is applied to stable labels.
-/
theorem selected_receipts {n : ℕ} {q : S α.nextBlock.1 (n + 1)}
    {v : Cell q.scheme.scheme → ExtOrd} {γ : Ordinal.{0}}
    (hexact : ∀ d, q.label d ≠ ⊤ → v d = q.label d)
    (hhigh : ∀ d, q.label d = ⊤ → ofOrd γ < v d) (B : Finset (Fin (n + 1))) :
    (∀ d, q.scheme.scheme.scope d ⊆ B → q.label d ≠ ⊤ → v d = q.label d) ∧
      (∀ d, q.scheme.scheme.grade d = n + 1 → ofOrd (γ + 1) ≤ q.label d → ofOrd γ < v d) := by
  refine ⟨fun d _ hd => hexact d hd, fun d _ hle => ?_⟩
  by_cases hd : q.label d = ⊤
  · exact hhigh d hd
  · rw [hexact d hd]
    exact (ofOrd_lt_ofOrd.mpr (Order.lt_add_one_iff.mpr le_rfl)).trans_le hle

end
end VaughtConjecture.Knight.GrowthStableTemplate

end

end _Consolidated_003
