/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Data.ENat.Lattice
public import VaughtConjecture.Layer029
public import VaughtConjecture.Layer030
public import VaughtConjecture.Layer043
public import VaughtConjecture.Layer044

/-!
# `VaughtConjecture.Layer047`

DAG-level consolidated bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.ProvisionalLeastLift
section _Consolidated_001

/-! # The provisional vector is the least lawful lift

Finite band readback identifies every competing value below the reduct's top-grade
threshold. Above that threshold the provisional bound gives leastness. The minimum
is attained simultaneously by the lawful provisional lift on the unchanged scheme.

These are finite-type statements, with no model or receiving hypothesis. The finite
supplier excludes the `ExpansionUniqueness` and `ProvisionalRatchet` import
cones. Model definitions remain upstream through `Terminal`. No closure under
pointwise minima is asserted.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.StageType

open TypeTower Value ExtOrd
open CellScheme.restrictFace (toCell)

variable {α β : Ordinal.{0}} {n : ℕ}

/-- Every label of a higher type equals its reduct's provisional value, or is at
least the reduct's top-grade threshold. The higher stage need only be above `α`. -/
theorem label_eq_provisional_or_threshold_le (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    (q : S β n) (d : Cell q.scheme.scheme) :
    q.label d = (reduceType hα hαβ q).someProvisionalValue d ∨
      ofOrd (α + (reduceType hα hαβ q).topGrade) ≤ q.label d := by
  let p := reduceType hα hαβ q
  by_cases htop : p.label d = ⊤
  · by_cases hlarge : ofOrd (α + p.topGrade) ≤ q.label d
    · exact Or.inr hlarge
    · have hge : ofOrd α ≤ q.label d := truncExt_eq_top_iff.mp htop
      have hlt : q.label d < ofOrd (α + Ordinal.omega0) :=
        (lt_of_not_ge hlarge).trans (ofOrd_lt_ofOrd.mpr
          ((add_lt_add_iff_left α).mpr (Ordinal.natCast_lt_omega0 p.topGrade)))
      obtain ⟨i, hi⟩ := exists_nat_of_mem_band hge hlt
      have hiK : i < p.topGrade := by
        have h := lt_of_not_ge hlarge
        rw [hi, ofOrd_lt_ofOrd, add_lt_add_iff_left] at h
        exact_mod_cast h
      left
      exact hi.trans (isProvisionalValue_iff.mp
        (isProvisionalValue_band_of_expansion hα hαβ d hi hiK))
  · have hlt : q.label d < ofOrd α := lt_of_not_ge
      (fun h => htop (truncExt_eq_top_of_ge h))
    left
    rw [someProvisionalValue_of_ne_top htop]
    exact (truncExt_id_of_lt hlt).symm

/-- The provisional value is a lower bound for every lawful higher lift of its
literal reduct, coordinate by coordinate in the common scalar value space. -/
theorem provisional_reduct_le_label (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    (q : S β n) (d : Cell q.scheme.scheme) :
    (reduceType hα hαβ q).someProvisionalValue d ≤ q.label d := by
  rcases label_eq_provisional_or_threshold_le hα hαβ q d with h | h
  · exact h.ge
  · exact (someProvisionalValue_le _ _).trans h

/-- Fixed-scheme form: every lawful bounded vector reducing to `p` dominates its
provisional vector. Rows and cells are literally those of `p`. -/
theorem provisional_le_of_lawful_lift (p : S α n) (hα : Order.IsSuccLimit α)
    (hαβ : α ≤ β) (v : Cell p.scheme.scheme → ExtOrd)
    (hbound : ∀ d, v d < ofOrd β ∨ v d = ⊤)
    (hlawful : RespectsSemantics p.scheme.rows v)
    (hreduce : ∀ d, truncExt α (v d) = p.label d) :
    ∀ d, p.someProvisionalValue d ≤ v d := by
  let q : S β n := ⟨p.scheme, v, hbound, hlawful⟩
  have hred : reduceType hα hαβ q = p :=
    StageType.ext rfl (heq_of_eq (funext hreduce))
  have he : (reduceType hα hαβ q).someProvisionalValue = p.someProvisionalValue :=
    eq_of_heq (congr_arg_heq (fun t : S α n => t.someProvisionalValue) hred)
  intro d
  simpa only [he] using provisional_reduct_le_label hα hαβ q d

/-- Fixed-scheme fibre gap: a competing label can change only by reaching the
old top-grade threshold. This makes no assertion about arbitrary pointwise minima. -/
theorem eq_provisional_or_threshold_le_of_lawful_lift (p : S α n)
    (hα : Order.IsSuccLimit α) (hαβ : α ≤ β) (v : Cell p.scheme.scheme → ExtOrd)
    (hbound : ∀ d, v d < ofOrd β ∨ v d = ⊤)
    (hlawful : RespectsSemantics p.scheme.rows v)
    (hreduce : ∀ d, truncExt α (v d) = p.label d) (d : Cell p.scheme.scheme) :
    v d = p.someProvisionalValue d ∨ ofOrd (α + p.topGrade) ≤ v d := by
  let q : S β n := ⟨p.scheme, v, hbound, hlawful⟩
  have hred : reduceType hα hαβ q = p :=
    StageType.ext rfl (heq_of_eq (funext hreduce))
  have he : (reduceType hα hαβ q).someProvisionalValue = p.someProvisionalValue :=
    eq_of_heq (congr_arg_heq (fun t : S α n => t.someProvisionalValue) hred)
  simpa only [he, hred] using label_eq_provisional_or_threshold_le hα hαβ q d

/-- The minimum in the next-band reduction fibre is attained by one lawful
vector simultaneously at all coordinates, including for empty schemes. -/
theorem isLeast_provisional_lift (p : S α n) (hα : Order.IsSuccLimit α) :
    IsLeast {v : Cell p.scheme.scheme → ExtOrd |
      (∀ d, v d < ofOrd (α + Ordinal.omega0) ∨ v d = ⊤) ∧
      RespectsSemantics p.scheme.rows v ∧
      ∀ d, truncExt α (v d) = p.label d} p.someProvisionalValue := by
  refine ⟨⟨fun d => Or.inl (p.someProvisionalValue_lt_add_omega d),
    p.provisionalLift_respects hα, p.truncExt_someProvisionalValue⟩, ?_⟩
  rintro v ⟨hb, hl, hr⟩
  exact provisional_le_of_lawful_lift p hα (le_add_of_nonneg_right zero_le) v hb hl hr

/-- The same least vector lies in every higher-stage fibre containing the whole
next band. Increasing the ambient stage does not change this finite minimum. -/
theorem isLeast_provisional_lift_at (p : S α n) (hα : Order.IsSuccLimit α)
    (hstage : α + Ordinal.omega0 ≤ β) :
    IsLeast {v : Cell p.scheme.scheme → ExtOrd |
      (∀ d, v d < ofOrd β ∨ v d = ⊤) ∧
      RespectsSemantics p.scheme.rows v ∧
      ∀ d, truncExt α (v d) = p.label d} p.someProvisionalValue := by
  refine ⟨⟨fun d => Or.inl ((p.someProvisionalValue_lt_add_omega d).trans_le
    (ofOrd_le_ofOrd.mpr hstage)), p.provisionalLift_respects hα,
    p.truncExt_someProvisionalValue⟩, ?_⟩
  rintro v ⟨hb, hl, hr⟩
  exact provisional_le_of_lawful_lift p hα
    ((le_add_of_nonneg_right zero_le).trans hstage) v hb hl hr

/-- A universal lower bound over next-band lawful lifts is exactly a lower bound
on the single provisional vector. The reverse test uses that same vector at all
coordinates, not separately selected minimizing lifts. -/
theorem forall_lawful_lifts_le_iff (p : S α n) (hα : Order.IsSuccLimit α)
    (d : Cell p.scheme.scheme) (x : ExtOrd) :
    (∀ v : Cell p.scheme.scheme → ExtOrd,
      (∀ e, v e < ofOrd (α + Ordinal.omega0) ∨ v e = ⊤) →
      RespectsSemantics p.scheme.rows v →
      (∀ e, truncExt α (v e) = p.label e) → x ≤ v d) ↔
      x ≤ p.someProvisionalValue d := by
  constructor
  · intro h
    exact h p.someProvisionalValue
      (fun e => Or.inl (p.someProvisionalValue_lt_add_omega e))
      (p.provisionalLift_respects hα) p.truncExt_someProvisionalValue
  · intro h v hb hl hr
    exact h.trans (provisional_le_of_lawful_lift p hα
      (le_add_of_nonneg_right zero_le) v hb hl hr d)

/-- Universal thresholds at any ambient stage containing the next band are
tested on the same attained finite minimum. -/
theorem forall_lawful_lifts_le_iff_at (p : S α n) (hα : Order.IsSuccLimit α)
    (hstage : α + Ordinal.omega0 ≤ β) (d : Cell p.scheme.scheme) (x : ExtOrd) :
    (∀ v : Cell p.scheme.scheme → ExtOrd,
      (∀ e, v e < ofOrd β ∨ v e = ⊤) →
      RespectsSemantics p.scheme.rows v →
      (∀ e, truncExt α (v e) = p.label e) → x ≤ v d) ↔
      x ≤ p.someProvisionalValue d := by
  have hleast := isLeast_provisional_lift_at p hα hstage
  exact ⟨fun h => h _ hleast.1.1 hleast.1.2.1 hleast.1.2.2,
    fun h v hb hl hr => h.trans (hleast.2 ⟨hb, hl, hr⟩ d)⟩

/-- Restricting a larger provisional lift gives a lawful lift of the face.
Leastness therefore proves provisional monotonicity without invoking the
existing ratchet theorem. Equality of the two provisional vectors is not asserted. -/
theorem provisional_le_restrict_of_least {m : ℕ} (q : S α n)
    (hα : Order.IsSuccLimit α) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ q.scheme.scheme.plan) :
    ∀ d : Cell (q.scheme.scheme.restrictFace f hr),
      (q.restrictFace f hr).someProvisionalValue d ≤
        q.someProvisionalValue (toCell q.scheme.scheme f hr d) := by
  apply provisional_le_of_lawful_lift (q.restrictFace f hr) hα
    (β := α + Ordinal.omega0) (le_add_of_nonneg_right zero_le)
  · intro d
    exact Or.inl (q.someProvisionalValue_lt_add_omega _)
  · exact ((q.provisionalLift hα).restrictFace f hr).respects
  · intro d
    exact q.truncExt_someProvisionalValue _

/-- The strong restriction ratchet follows by applying the fibre gap to the
restriction of the larger lawful provisional lift. -/
theorem provisional_restrict_gap_of_least {m : ℕ} (q : S α n)
    (hα : Order.IsSuccLimit α) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ q.scheme.scheme.plan)
    (d : Cell (q.scheme.scheme.restrictFace f hr)) :
    (q.restrictFace f hr).someProvisionalValue d =
        q.someProvisionalValue (toCell q.scheme.scheme f hr d) ∨
      ofOrd (α + (q.restrictFace f hr).topGrade) ≤
        q.someProvisionalValue (toCell q.scheme.scheme f hr d) := by
  have h := eq_provisional_or_threshold_le_of_lawful_lift (q.restrictFace f hr) hα
    (β := α + Ordinal.omega0) (le_add_of_nonneg_right zero_le)
    (fun e => q.someProvisionalValue (toCell q.scheme.scheme f hr e))
    (fun e => Or.inl (q.someProvisionalValue_lt_add_omega _))
    ((q.provisionalLift hα).restrictFace f hr).respects
    (fun e => q.truncExt_someProvisionalValue _) d
  exact h.imp Eq.symm id

/-- Exact-face adapter for least-lift monotonicity, retaining the specified face
embedding and its transported cell. -/
theorem provisional_le_mapCell_of_least {m : ℕ} {p : S α m} {q : S α n}
    {f : Fin m ↪ Fin n} (hα : Order.IsSuccLimit α) (hf : typeMap f q = some p)
    (d : Cell p.scheme.scheme) :
    p.someProvisionalValue d ≤ q.someProvisionalValue (mapCell hf d) := by
  obtain ⟨hr, rfl⟩ : ∃ hr, q.restrictFace f hr = p :=
    ⟨visible_of_typeMap_eq_some hf, restrictFace_eq_of_typeMap_eq_some hf⟩
  exact provisional_le_restrict_of_least q hα f hr d

end VaughtConjecture.Knight.StageType

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.StableValue
section _Consolidated_002

/-! # The stable value as a function: reduction, face naturality, the jump closure

`M⁺(Ξ)`'s graph `HasStableValue` (Def. 5.3.9) is total and functional under the model
axioms; `stableValue` selects it.  A non-`∞` cell stabilizes at its source label
(`stableValue_of_ne_top`); an `∞` cell's stable value is at least `α`
(`le_stableValue_of_top`); and along an exact face of realized tuples corresponding cells
have equal stable values (`stableValue_mapCell'` — the paper's `s_y = p*` coherence, from exact
consistency alone: a stabilization witness over the face, requested at a tuple joining the
larger root to an arbitrary tuple, already is an actual common extension, and consistency plus
injectivity identify its embeddings; `stableValue_mapCell` keeps the original interface).
`RespectsSemantics.jump` is the jump-map closure of respect
(`comp_jump` with a vacuous high-grade side condition), and `someProvisionalValue_top_form`
the `α + j` shape of provisional values at `∞`-cells; both feed the stabilized-row theorem
(`Knight/StableLift.lean`).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd StageType

universe w

/-- The provisional value of an `∞`-cell is `α + j` for a natural `j`. -/
theorem someProvisionalValue_top_form {β : Ordinal.{0}} {n : ℕ} {p : S β n}
    {Xi : Cell p.scheme.scheme} (htop : p.label Xi = ⊤) :
    ∃ j : ℕ, p.someProvisionalValue Xi = ofOrd (β + j) := by
  by_cases hcap : p.ProvisionalCap Xi
  · exact ⟨p.topGrade, someProvisionalValue_of_cap htop hcap⟩
  · obtain ⟨i, -, -, hval⟩ := someProvisionalValue_of_band htop hcap
    exact ⟨i, hval⟩

/-- **Respect is closed under the jump map** when every grade is at most the threshold
(clause 5 above the threshold never fires: the restricted composite `comp_jump` with a
vacuous high-grade side condition). -/
theorem RespectsSemantics.jump {n : ℕ} {D : SemScheme n} {v : Cell D.scheme → ExtOrd}
    (h : RespectsSemantics D.rows v) {β : Ordinal.{0}} (hβ : Order.IsSuccLimit β) (K : ℕ)
    (hgr : ∀ d : Cell D.scheme, D.scheme.grade d ≤ K) :
    RespectsSemantics D.rows (fun d => ExtOrd.jump (ofOrd (β + K)) (v d)) where
  orderly d := by
    change ExtOrd.jump (ofOrd (β + K)) (v d) =
      extVisibilityReplace (ExtOrd.jump (ofOrd (β + K)) (v d)) (D.scheme.grade d)
        (D.scheme.grade d)
    by_cases hle : v d ≤ ofOrd (β + K)
    · rw [jump_of_le hle]; exact h.orderly d
    · rw [jump_of_not_le hle, extVisibilityReplace_top]
  locality Sig := by
    have h1 := TransformsTo.comp_jump (h.locality Sig) hβ K K le_rfl (fun d => hgr d.1)
      (fun d hd => absurd (hgr d.1) (not_le.mpr hd))
    have h2 : (fun d : D.scheme.below (D.scheme.cell Sig) =>
        ExtOrd.jump (ofOrd (β + K)) (min (v d.1) (v Sig))) =
        fun d => min (ExtOrd.jump (ofOrd (β + K)) (v d.1))
          (ExtOrd.jump (ofOrd (β + K)) (v Sig)) := by
      funext d
      exact jump_min _ _ _
    rwa [h2] at h1
  availability Sig Xi₀ hsub hgrade := by
    obtain ⟨Xi, hcell, hle⟩ := h.availability Sig Xi₀ hsub hgrade
    exact ⟨Xi, hcell, jump_mono _ hle⟩

namespace KnightRealization

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

/-! ### Gate 1: the stable value as a function -/

/-- **The stable value `M⁺(Ξ)` as a function** (Def. 5.3.9, functional under clauses (2) and
(3)): a classical choice from the total graph `HasStableValue`. -/
noncomputable def stableValue (R : KnightRealization α M) {n : ℕ} (t : Fin n ↪ M)
    (p : S α.1 n) (Xi : Cell p.scheme.scheme) : ExtOrd :=
  Classical.choose (exists_hasStableValue (R := R) t p Xi)

/-- The specification of `stableValue`. -/
theorem hasStableValue_stableValue (R : KnightRealization α M) {n : ℕ} (t : Fin n ↪ M)
    (p : S α.1 n) (Xi : Cell p.scheme.scheme) :
    R.HasStableValue t p Xi (R.stableValue t p Xi) :=
  Classical.choose_spec (exists_hasStableValue (R := R) t p Xi)

/-- Any value of the graph is the stable value. -/
theorem stableValue_eq (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p)
    {Xi : Cell p.scheme.scheme} {γ : ExtOrd} (h : R.HasStableValue t p Xi γ) :
    R.stableValue t p Xi = γ :=
  HasStableValue.unique hcons hcov hpt (R.hasStableValue_stableValue t p Xi) h

/-- A stabilizing value is the stable value. -/
theorem stableValue_of_stabilizesTo (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} {γ : ExtOrd}
    (hγ : γ < ofOrd (α.1 + Ordinal.omega0)) (h : R.StabilizesTo t p Xi γ) :
    R.stableValue t p Xi = γ :=
  stableValue_eq hcons hcov hpt (Or.inl ⟨hγ, h⟩)

/-! ### Gate 2a: reduction — a non-`∞` cell stabilizes at its label -/

/-- The stable value of a non-`∞` cell is its source label. -/
theorem stableValue_of_ne_top (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} (hne : p.label Xi ≠ ⊤) :
    R.stableValue t p Xi = p.label Xi := by
  have hlt : p.label Xi < ofOrd (α.1 + Ordinal.omega0) := by
    rcases p.label_bound Xi with h | h
    · exact h.trans (ofOrd_lt_ofOrd.mpr (lt_add_of_pos_right _ Ordinal.omega0_pos))
    · exact absurd h hne
  exact stableValue_of_stabilizesTo hcons hcov hpt hlt
    (stabilizesTo_label_of_ne_top ⟨n, t, p, hpt⟩ hne hcons hcov)

/-- The stable value of an `∞` cell is at least `α`. -/
theorem le_stableValue_of_top {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (_hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} (htop : p.label Xi = ⊤) :
    ofOrd α.1 ≤ R.stableValue t p Xi := by
  rcases R.hasStableValue_stableValue t p Xi with ⟨-, hs⟩ | ⟨heq, -⟩
  · obtain ⟨m', u, g, f, q, hpq, hq, hgu, hfu, hval⟩ := hs t
    have hlab : q.label (mapCell hpq Xi) = ⊤ := by rw [label_mapCell hpq Xi]; exact htop
    calc ofOrd α.1 ≤ q.someProvisionalValue (mapCell hpq Xi) :=
          le_someProvisionalValue_of_top hlab
      _ = R.stableValue t p Xi := (isProvisionalValue_iff.mp hval).symm
  · rw [heq]; exact le_top

/-! ### Gate 2b: face naturality of the stable value -/

set_option maxHeartbeats 400000 in
-- `mapCell` transports along `castCell`/`toCell`; unfolding it in set membership is defeq-heavy
/-- Membership in the coarser stable set: a member of the finer cover's stable set is one of
the face's (the witness embeddings compose). -/
theorem stableSet_mono {x y : R.LabelledExt} {f : Fin x.arity ↪ Fin y.arity}
    (hfu : f.trans y.tuple = x.tuple) (hpq : typeMap f y.type = some x.type)
    (Xi : Cell x.type.scheme.scheme) (γ : ExtOrd) :
    stableSet y (mapCell hpq Xi) γ ⊆ stableSet x Xi γ := by
  rintro z ⟨f₂, hf₂, hpq₂, hval⟩
  have hpqz : typeMap (f.trans f₂) z.type = some x.type := by
    rw [← typeMap_trans f f₂ z.type y.type hpq₂]; exact hpq
  refine ⟨f.trans f₂, ?_, hpqz, ?_⟩
  · rw [Function.Embedding.trans_assoc, hf₂, hfu]
  · exact (mapCell_trans hpq₂ hpq hpqz Xi).symm ▸ hval

/-- **Face naturality of stabilization from exact consistency alone**: along an actual face,
a cell stabilizes iff its underlying ambient cell does.  Each witness over the face, requested
at a tuple joining `u` to the requested tuple, already is an actual common extension; exact
consistency and injectivity identify its embeddings.  The face's own evaluation is not an
input. -/
theorem stabilizesTo_mapCell_iff' (hcons : R.IsExactParentConsistent) {n m : ℕ}
    {t : Fin n ↪ M} {p : S α.1 n} {u : Fin m ↪ M} {q : S α.1 m} (hqu : R.eval u = some q)
    {f : Fin n ↪ Fin m} (hfu : f.trans u = t) (hpq : typeMap f q = some p)
    (Xi : Cell p.scheme.scheme) (γ : ExtOrd) :
    R.StabilizesTo u q (mapCell hpq Xi) γ ↔ R.StabilizesTo t p Xi γ := by
  constructor
  · -- compose each witness's root embedding with the face
    intro hs k s
    obtain ⟨l, z, g, e, r, hqr, hz, hgz, hez, hv⟩ := hs s
    have hpr : typeMap (f.trans e) r = some p := by
      rw [← typeMap_trans f e r q hqr]; exact hpq
    refine ⟨l, z, g, f.trans e, r, hpr, hz, hgz, ?_, ?_⟩
    · rw [Function.Embedding.trans_assoc, hez, hfu]
    · rw [mapCell_trans hqr hpq hpr Xi]; exact hv
  · -- join `u` and `s` into one tuple; stabilization over `t` supplies its actual extension
    intro hs k s
    obtain ⟨l, w, a, hwu, hws⟩ := exists_common_tuple u s
    obtain ⟨j, z, g, e, r, hpr, hz, hgz, hez, hv⟩ := hs w
    set b : Fin m ↪ Fin j := (Fin.castAddEmb l).trans g with hb
    have hbz : b.trans z = u := by
      rw [hb, Function.Embedding.trans_assoc, hgz, hwu]
    have hqr : typeMap b r = some q := by
      have h := hcons z r b hz
      rw [hbz, hqu] at h
      exact h.symm
    have he : e = f.trans b := by
      apply Function.Embedding.ext
      intro i
      apply z.injective
      have hfb : (f.trans b).trans z = t := by
        rw [Function.Embedding.trans_assoc, hbz, hfu]
      exact (DFunLike.congr_fun hez i).trans (DFunLike.congr_fun hfb i).symm
    subst he
    refine ⟨j, z, a.trans g, b, r, hqr, hz, ?_, hbz, ?_⟩
    · rw [Function.Embedding.trans_assoc, hgz, hws]
    · rw [mapCell_trans hqr hpq hpr Xi] at hv; exact hv

/-- **Face naturality of the stable-value graph from exact consistency alone**: along an actual
face, a cell has stable value `γ` iff its underlying ambient cell does. -/
theorem hasStableValue_mapCell_iff' (hcons : R.IsExactParentConsistent) {n m : ℕ}
    {t : Fin n ↪ M} {p : S α.1 n} {u : Fin m ↪ M} {q : S α.1 m} (hqu : R.eval u = some q)
    {f : Fin n ↪ Fin m} (hfu : f.trans u = t) (hpq : typeMap f q = some p)
    (Xi : Cell p.scheme.scheme) (γ : ExtOrd) :
    R.HasStableValue u q (mapCell hpq Xi) γ ↔ R.HasStableValue t p Xi γ := by
  have h := fun δ => stabilizesTo_mapCell_iff' hcons hqu hfu hpq Xi δ
  refine or_congr (and_congr_right fun _ => h γ) (and_congr_right fun _ => ?_)
  exact forall_congr' fun δ => imp_congr_right fun _ => not_congr (h δ)

/-- **Face naturality of the stable value from exact consistency alone** (the paper's
`s_y = p*` coherence): along an actual face, corresponding cells have equal stable values. -/
theorem stableValue_mapCell' (hcons : R.IsExactParentConsistent) {n m : ℕ}
    {t : Fin n ↪ M} {p : S α.1 n} {u : Fin m ↪ M} {q : S α.1 m} (hqu : R.eval u = some q)
    {f : Fin n ↪ Fin m} (hfu : f.trans u = t) (hpq : typeMap f q = some p)
    (Xi : Cell p.scheme.scheme) :
    R.stableValue u q (mapCell hpq Xi) = R.stableValue t p Xi :=
  HasStableValue.unique_of_consistent hcons (R.hasStableValue_stableValue u q _)
    ((hasStableValue_mapCell_iff' hcons hqu hfu hpq Xi _).mpr
      (R.hasStableValue_stableValue t p Xi))

/-- **Face naturality of stabilization**, in its original interface.  The covering and
face-evaluation hypotheses are no longer used; see `stabilizesTo_mapCell_iff'`. -/
theorem stabilizesTo_mapCell_iff (hcons : R.IsExactParentConsistent)
    (_hcov : R.IsInitialSegmentCovering) {n m : ℕ} {t : Fin n ↪ M} {p : S α.1 n} {u : Fin m ↪ M}
    {q : S α.1 m} (_hpt : R.eval t = some p) (hqu : R.eval u = some q) {f : Fin n ↪ Fin m}
    (hfu : f.trans u = t) (hpq : typeMap f q = some p) (Xi : Cell p.scheme.scheme)
    (γ : ExtOrd) :
    R.StabilizesTo u q (mapCell hpq Xi) γ ↔ R.StabilizesTo t p Xi γ :=
  stabilizesTo_mapCell_iff' hcons hqu hfu hpq Xi γ

/-- **Face naturality of the stable value** (the paper's `s_y = p*` coherence), in its original
interface.  The covering and face-evaluation hypotheses are no longer used; see
`stableValue_mapCell'`. -/
theorem stableValue_mapCell (hcons : R.IsExactParentConsistent)
    (_hcov : R.IsInitialSegmentCovering) {n m : ℕ} {t : Fin n ↪ M} {p : S α.1 n} {u : Fin m ↪ M}
    {q : S α.1 m} (_hpt : R.eval t = some p) (hqu : R.eval u = some q) {f : Fin n ↪ Fin m}
    (hfu : f.trans u = t) (hpq : typeMap f q = some p) (Xi : Cell p.scheme.scheme) :
    R.stableValue u q (mapCell hpq Xi) = R.stableValue t p Xi :=
  stableValue_mapCell' hcons hqu hfu hpq Xi

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.ProvisionalOffset
section _Consolidated_003

/-! # Provisional offsets on the rooted covers of an occurrence

Fix an actual labelled cover `x` and a cell `Ξ` of its type.  The **rooted covers** of `x` are
the labelled covers above `x` in the cover order (`RootedCover x`); each carries a unique
embedding of `x` (`RootedCover.emb`, by `LabelledExt.emb_unique`), hence an actual transport
of `Ξ` (`RootedCover.cell`) and a provisional value there (`RootedCover.value`).  The
least lawful finite lift makes that value monotone along rooted covers (`value_mono`).

For a top cell the provisional value is `α + j` with a natural offset `j`
(`RootedCover.offset`), so the offsets form a monotone natural-valued observation on a
nonempty directed preorder, and the generic theory of `DirectedNat` applies:

* stabilization to `α + k` is exactly eventual constancy of the offset at `k`
  (`stabilizesTo_iff_eventually_offset_eq`);
* the stable value is `⊤` exactly when the offsets escape every finite bound
  (`stableValue_eq_top_iff_tendsto`);
* `stableValue_dichotomy` packages the two cases, and
  `exists_stabilizesTo_of_bddAbove` is the bounded case used by `AnchorStable` and
  `DefectFiniteWitness`;
* `eventually_syncValues` is **finite synchronization** as one eventual condition in the
  rooted-cover filter: every cell eventually reads its proper stable value literally, and every
  stable top eventually escapes a prescribed finite threshold strictly.  Its occurrence-level
  adapter is `exists_syncCover'` (`StableLiftCore`).

Directedness of the rooted covers needs exact parent consistency and initial-segment covering
of the source; the consistency-only uniqueness theorems of `ProvisionalRatchet` are consumed
here, not strengthened.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd StageType Filter

universe w

namespace KnightRealization

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

/-- The rooted covers of `x`: labelled covers above `x` in the cover order. -/
abbrev RootedCover (x : R.LabelledExt) := {y : R.LabelledExt // x ≤ y}

namespace RootedCover

variable {x : R.LabelledExt}

instance : Nonempty (RootedCover x) := ⟨⟨x, le_rfl⟩⟩

/-- Rooted covers are directed, from directedness of the cover order. -/
theorem isDirectedOrder (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering)
    (x : R.LabelledExt) : IsDirectedOrder (RootedCover x) :=
  ⟨fun y z => by
    obtain ⟨w, hyw, hzw⟩ := directed_labelledExt hcons hcov y.1 z.1
    exact ⟨⟨w, y.2.trans hyw⟩, hyw, hzw⟩⟩

/-! ### The transport of the root and of a fixed cell -/

/-- The embedding of `x` into a rooted cover. -/
noncomputable def emb (y : RootedCover x) : Fin x.arity ↪ Fin y.1.arity := y.2.choose

theorem emb_trans (y : RootedCover x) : (emb y).trans y.1.tuple = x.tuple := y.2.choose_spec.1

theorem emb_typeMap (y : RootedCover x) : typeMap (emb y) y.1.type = some x.type :=
  y.2.choose_spec.2

/-- The embedding is determined by the tuples. -/
theorem emb_eq (y : RootedCover x) {f : Fin x.arity ↪ Fin y.1.arity}
    (hf : f.trans y.1.tuple = x.tuple) : emb y = f :=
  LabelledExt.emb_unique (emb_trans y) hf

/-- The actual transport of a cell of `x` into a rooted cover. -/
noncomputable def cell (y : RootedCover x) (Xi : Cell x.type.scheme.scheme) :
    Cell y.1.type.scheme.scheme :=
  mapCell (emb_typeMap y) Xi

/-- The transported cell along any embedding realizing the cover relation. -/
theorem cell_eq (y : RootedCover x) {f : Fin x.arity ↪ Fin y.1.arity}
    (hf : typeMap f y.1.type = some x.type) (hft : f.trans y.1.tuple = x.tuple)
    (Xi : Cell x.type.scheme.scheme) : cell y Xi = mapCell hf Xi := by
  have h : ∀ (g : Fin x.arity ↪ Fin y.1.arity) (hg : typeMap g y.1.type = some x.type),
      g = f → mapCell hg Xi = mapCell hf Xi := by
    rintro g hg rfl
    rfl
  exact h (emb y) (emb_typeMap y) (emb_eq y hft)

/-- Transport composes along rooted covers. -/
theorem cell_trans {y z : RootedCover x} {g : Fin y.1.arity ↪ Fin z.1.arity}
    (hgt : g.trans z.1.tuple = y.1.tuple) (hg : typeMap g z.1.type = some y.1.type)
    (Xi : Cell x.type.scheme.scheme) : cell z Xi = mapCell hg (cell y Xi) := by
  have hpz : typeMap ((emb y).trans g) z.1.type = some x.type := by
    rw [← typeMap_trans (emb y) g z.1.type y.1.type hg]
    exact emb_typeMap y
  have hft : ((emb y).trans g).trans z.1.tuple = x.tuple := by
    rw [Function.Embedding.trans_assoc, hgt, emb_trans]
  rw [cell_eq z hpz hft]
  exact mapCell_trans hg (emb_typeMap y) hpz Xi

theorem label_cell (y : RootedCover x) (Xi : Cell x.type.scheme.scheme) :
    y.1.type.label (cell y Xi) = x.type.label Xi :=
  label_mapCell (emb_typeMap y) Xi

/-! ### The provisional value along rooted covers -/

/-- The provisional value of the transported cell. -/
noncomputable def value (y : RootedCover x) (Xi : Cell x.type.scheme.scheme) : ExtOrd :=
  y.1.type.someProvisionalValue (cell y Xi)

theorem isProvisionalValue_value (y : RootedCover x) (Xi : Cell x.type.scheme.scheme) :
    y.1.type.IsProvisionalValue (cell y Xi) (value y Xi) :=
  isProvisionalValue_someProvisionalValue _ _

/-- **The ratchet along rooted covers**: leastness of the lawful finite lift
proves monotonicity at the limit stage, without the old ratchet theorem. -/
theorem value_mono (Xi : Cell x.type.scheme.scheme) :
    Monotone fun y : RootedCover x => value y Xi := by
  intro y z h
  obtain ⟨g, hgt, hg⟩ := (h : y.1 ≤ z.1)
  change y.1.type.someProvisionalValue (cell y Xi) ≤
    z.1.type.someProvisionalValue (cell z Xi)
  rw [cell_trans hgt hg Xi]
  exact provisional_le_mapCell_of_least α.2 hg (cell y Xi)

/-- A rooted cover whose transported provisional value is `γ` lies in the stable set. -/
theorem mem_stableSet (y : RootedCover x) (Xi : Cell x.type.scheme.scheme) :
    y.1 ∈ stableSet x Xi (value y Xi) :=
  ⟨emb y, emb_trans y, emb_typeMap y, isProvisionalValue_value y Xi⟩

/-! ### Top cells: the natural offset -/

section Top

variable (Xi : Cell x.type.scheme.scheme) (htop : x.type.label Xi = ⊤)

include htop in
theorem exists_offset (y : RootedCover x) : ∃ j : ℕ, value y Xi = ofOrd (α.1 + j) :=
  someProvisionalValue_top_form (by rw [label_cell]; exact htop)

/-- The natural offset of the transported top cell's provisional value. -/
noncomputable def offset (y : RootedCover x) : ℕ := (exists_offset Xi htop y).choose

theorem value_eq_offset (y : RootedCover x) :
    value y Xi = ofOrd (α.1 + offset Xi htop y) :=
  (exists_offset Xi htop y).choose_spec

theorem offset_le_of_value_le {y : RootedCover x} {K : ℕ}
    (h : value y Xi ≤ ofOrd (α.1 + K)) : offset Xi htop y ≤ K := by
  rw [value_eq_offset Xi htop y, ofOrd_le_ofOrd] at h
  exact Nat.cast_le.mp (le_of_add_le_add_left h)

theorem offset_eq_of_value_eq {y : RootedCover x} {k : ℕ}
    (h : value y Xi = ofOrd (α.1 + k)) : offset Xi htop y = k := by
  have := (value_eq_offset Xi htop y).symm.trans h
  rw [ofOrd_inj] at this
  exact Nat.cast_injective (add_left_cancel this)

/-- **Monotonicity of the offset**, from the ratchet. -/
theorem offset_mono : Monotone (offset Xi htop) := by
  intro y z h
  have := value_mono Xi h
  change value y Xi ≤ value z Xi at this
  rw [value_eq_offset Xi htop y, value_eq_offset Xi htop z, ofOrd_le_ofOrd] at this
  exact Nat.cast_le.mp (le_of_add_le_add_left this)

/-! ### Stabilization is eventual constancy; stable top is escape -/

variable (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering)

include hcons hcov in
/-- An eventually constant offset stabilizes. -/
theorem stabilizesTo_of_eventually {k : ℕ} (h : ∀ᶠ y in atTop, offset Xi htop y = k) :
    R.StabilizesTo x.tuple x.type Xi (ofOrd (α.1 + k)) := by
  have := isDirectedOrder hcons hcov x
  rw [stabilizesTo_iff_isDominating hcons hcov x Xi]
  intro a
  obtain ⟨i, hi⟩ := eventually_atTop.mp h
  obtain ⟨w, haw, hiw⟩ := directed_labelledExt hcons hcov a i.1
  let w' : RootedCover x := ⟨w, i.2.trans hiw⟩
  have hw : value w' Xi = ofOrd (α.1 + k) := by
    rw [value_eq_offset Xi htop w', hi w' hiw]
  exact ⟨w, hw ▸ mem_stableSet w' Xi, haw⟩

include hcons hcov in
/-- Escaping offsets stabilize to no proper value. -/
theorem not_stabilizesTo_of_tendsto (h : Tendsto (offset Xi htop) atTop atTop)
    {δ : ExtOrd} (hs : R.StabilizesTo x.tuple x.type Xi δ) : False := by
  have := isDirectedOrder hcons hcov x
  -- the stabilized value is read off one rooted cover
  obtain ⟨m, u, g, f, q, hpq, hu, -, hfu, hval⟩ := hs x.tuple
  let y : RootedCover x := ⟨⟨m, u, q, hu⟩, f, hfu, hpq⟩
  have hδ : δ = ofOrd (α.1 + offset Xi htop y) := by
    rw [← value_eq_offset Xi htop y, isProvisionalValue_iff.mp hval]
    exact congrArg _ (cell_eq y hpq hfu Xi).symm
  -- beyond some rooted cover every offset exceeds it
  obtain ⟨i, hi⟩ := tendsto_atTop_atTop.mp h (offset Xi htop y + 1)
  obtain ⟨m', u', g', f', q', hpq', hu', hgu', hfu', hval'⟩ := hs i.1.tuple
  let z : RootedCover x := ⟨⟨m', u', q', hu'⟩, f', hfu', hpq'⟩
  have hiz : i ≤ z := by
    refine ⟨g', hgu', ?_⟩
    have hc := hcons u' q' g' hu'
    rw [hgu', i.1.eval_eq] at hc
    exact hc.symm
  have hz : offset Xi htop z = offset Xi htop y := by
    apply offset_eq_of_value_eq Xi htop
    rw [← hδ, isProvisionalValue_iff.mp hval']
    exact congrArg _ (cell_eq z hpq' hfu' Xi)
  have := hi z hiz
  omega

include hcons hcov in
/-- **Stabilization is eventual constancy of the offset.** -/
theorem stabilizesTo_iff_eventually_offset_eq (k : ℕ) :
    R.StabilizesTo x.tuple x.type Xi (ofOrd (α.1 + k)) ↔
      ∀ᶠ y in atTop, offset Xi htop y = k := by
  have := isDirectedOrder hcons hcov x
  refine ⟨fun hs => ?_, stabilizesTo_of_eventually Xi htop hcons hcov⟩
  rcases DirectedNat.eventually_constant_or_tendsto (offset_mono Xi htop) with ⟨k', hk'⟩ | ht
  · have hk : ofOrd (α.1 + k) = ofOrd (α.1 + k') :=
      StabilizesTo.unique_of_consistent hcons hs
        (stabilizesTo_of_eventually Xi htop hcons hcov hk')
    rw [ofOrd_inj] at hk
    obtain rfl : k = k' := Nat.cast_injective (add_left_cancel hk)
    exact hk'
  · exact (not_stabilizesTo_of_tendsto Xi htop hcons hcov ht hs).elim

include hcons hcov in
/-- **The bounded case**: bounded offsets stabilize at an attained offset. -/
theorem exists_stabilizesTo_of_bddAbove (hb : BddAbove (Set.range (offset Xi htop))) :
    ∃ i : RootedCover x, R.StabilizesTo x.tuple x.type Xi (ofOrd (α.1 + offset Xi htop i)) := by
  have := isDirectedOrder hcons hcov x
  obtain ⟨i, hi⟩ := DirectedNat.eventually_eq_of_bddAbove (offset_mono Xi htop) hb
  exact ⟨i, stabilizesTo_of_eventually Xi htop hcons hcov hi⟩

include hcons hcov in
/-- **Stable top is escape**: the stable value is `⊤` iff the offsets exceed every bound. -/
theorem stableValue_eq_top_iff_tendsto :
    R.stableValue x.tuple x.type Xi = ⊤ ↔ Tendsto (offset Xi htop) atTop atTop := by
  have := isDirectedOrder hcons hcov x
  constructor
  · intro htopv
    rcases DirectedNat.eventually_constant_or_tendsto (offset_mono Xi htop) with ⟨k, hk⟩ | ht
    · have hs : R.StabilizesTo x.tuple x.type Xi (ofOrd (α.1 + k)) :=
        stabilizesTo_of_eventually Xi htop hcons hcov hk
      have hval : R.stableValue x.tuple x.type Xi = ofOrd (α.1 + k) :=
        stableValue_of_stabilizesTo hcons hcov x.eval_eq (ofOrd_lt_ofOrd.mpr
          ((add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 k))) hs
      rw [htopv] at hval
      exact absurd hval.symm (ofOrd_ne_top _)
    · exact ht
  · intro ht
    rcases R.hasStableValue_stableValue x.tuple x.type Xi with ⟨-, hs⟩ | ⟨heq, -⟩
    · exact (not_stabilizesTo_of_tendsto Xi htop hcons hcov ht hs).elim
    · exact heq

include hcons hcov in
/-- **The dichotomy**: the offset is eventually constant at the stable value's offset, or it
escapes every bound and the stable value is `⊤`. -/
theorem stableValue_dichotomy :
    (∃ k : ℕ, (∀ᶠ y in atTop, offset Xi htop y = k) ∧
      R.stableValue x.tuple x.type Xi = ofOrd (α.1 + k)) ∨
    (Tendsto (offset Xi htop) atTop atTop ∧ R.stableValue x.tuple x.type Xi = ⊤) := by
  have := isDirectedOrder hcons hcov x
  rcases DirectedNat.eventually_constant_or_tendsto (offset_mono Xi htop) with ⟨k, hk⟩ | ht
  · refine Or.inl ⟨k, hk, ?_⟩
    exact stableValue_of_stabilizesTo hcons hcov x.eval_eq (ofOrd_lt_ofOrd.mpr
      ((add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 k)))
      (stabilizesTo_of_eventually Xi htop hcons hcov hk)
  · exact Or.inr ⟨ht, (stableValue_eq_top_iff_tendsto Xi htop hcons hcov).mpr ht⟩

end Top

/-! ### Finite synchronization in the rooted-cover filter -/

/-- **Finite synchronization, as an eventual condition on rooted covers.**  Eventually every
cell of `x` with a proper stable value carries it as its provisional value, and every source-top
cell with stable value `⊤` has provisional value strictly above `α + K`.  The threshold `K` only
bounds the required escape: a proper stable value is read exactly even when it lies above
`α + K`.  Top cells use `stableValue_dichotomy`; non-top cells, including bottom, are literal at
every rooted cover.  The cell family is finite, so the conditions intersect in the filter. -/
theorem eventually_syncValues (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (x : R.LabelledExt) (K : ℕ) :
    ∀ᶠ y : RootedCover x in atTop, ∀ Xi : Cell x.type.scheme.scheme,
      (R.stableValue x.tuple x.type Xi ≠ ⊤ →
        value y Xi = R.stableValue x.tuple x.type Xi) ∧
      (x.type.label Xi = ⊤ → R.stableValue x.tuple x.type Xi = ⊤ →
        ofOrd (α.1 + K) < value y Xi) := by
  have := isDirectedOrder hcons hcov x
  refine eventually_all.mpr fun Xi => ?_
  by_cases htop : x.type.label Xi = ⊤
  · rcases stableValue_dichotomy Xi htop hcons hcov with ⟨k, hk, hval⟩ | ⟨ht, hsv⟩
    · -- a proper stable value: the offset is eventually its plateau
      refine hk.mono fun y hy => ⟨fun _ => ?_, fun _ hsv => ?_⟩
      · rw [value_eq_offset Xi htop y, hy, hval]
      · exact absurd (hval.symm.trans hsv) (ofOrd_ne_top _)
    · -- a stable top: the offset eventually exceeds `K`
      refine (ht.eventually (eventually_gt_atTop K)).mono fun y hy => ?_
      refine ⟨fun hne => absurd hsv hne, fun _ _ => ?_⟩
      rw [value_eq_offset Xi htop y, ofOrd_lt_ofOrd]
      exact (add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr hy)
  · -- a non-top label is literal at every rooted cover, including bottom
    refine Eventually.of_forall fun y => ⟨fun _ => ?_, fun h => absurd h htop⟩
    rw [stableValue_of_ne_top hcons hcov x.eval_eq htop]
    change y.1.type.someProvisionalValue (cell y Xi) = x.type.label Xi
    rw [someProvisionalValue_of_ne_top (by rw [label_cell]; exact htop), label_cell]

end RootedCover

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.StableBand
section _Consolidated_004

/-! # Stable values as suprema in the completed band

Fix an actual labelled cover `x` and a source-top cell `Ξ`.  Along the rooted covers of `x` the
transported provisional value is `α + j` with a monotone natural offset `j`
(`RootedCover.offset`).  This module identifies the stable value with the supremum of those
offsets, taken in the **completed natural-number band** `ℕ∞` and then decoded:

  `stableValue x Ξ = bandValue α (⨆ y, offset Ξ y)`   (`stableValue_eq_bandValue_iSup`),

where `bandValue α` sends `k : ℕ` to `α + k` and `⊤` to `⊤`.  The definition of `stableValue`
is unchanged; the identification is a consequence of the offset dichotomy
(`RootedCover.stableValue_dichotomy`) and monotonicity.  A finite supremum is the stable offset
(`iSup_offset_eq_natCast_iff`), and an infinite supremum is stable top
(`iSup_offset_eq_top_iff`).

The supremum is taken in `ℕ∞`, never in the ordinal label space: there `⨆ n, α + n = α + ω`,
which is a proper label, not `⊤`.  Non-top source cells keep their literal labels
(`stableValue_of_ne_top`) and have no offset.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd StageType Filter

universe w

namespace ExtOrd

/-- **Decoding of the completed band above `β`**: a finite offset `k` is the label `β + k`, and
the completion point `⊤` is the label `⊤`. -/
noncomputable def bandValue (β : Ordinal.{0}) (r : ℕ∞) : ExtOrd :=
  ENat.recTopCoe ⊤ (fun k : ℕ => ofOrd (β + k)) r

@[simp] theorem bandValue_natCast (β : Ordinal.{0}) (k : ℕ) :
    bandValue β k = ofOrd (β + k) :=
  ENat.recTopCoe_natCast _ _ k

@[simp] theorem bandValue_top (β : Ordinal.{0}) : bandValue β ⊤ = ⊤ :=
  ENat.recTopCoe_top _ _

/-- Decoding the band loses nothing. -/
theorem bandValue_injective (β : Ordinal.{0}) : Function.Injective (bandValue β) := by
  intro r s h
  induction r using ENat.recTopCoe <;> induction s using ENat.recTopCoe
  · rfl
  · exact absurd h.symm (by simp)
  · exact absurd h (by simp)
  · simp only [bandValue_natCast, ofOrd_inj, add_right_inj, Nat.cast_inj] at h
    rw [h]

end ExtOrd

namespace KnightRealization

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

namespace RootedCover

variable {x : R.LabelledExt} (Xi : Cell x.type.scheme.scheme) (htop : x.type.label Xi = ⊤)
  (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering)

include hcons hcov in
/-- **The stable value of a source top is the decoded supremum of its offsets**, the supremum
taken in the completed band `ℕ∞`.  An eventually constant offset has its plateau as supremum;
an escaping offset has supremum `⊤`. -/
theorem stableValue_eq_bandValue_iSup :
    R.stableValue x.tuple x.type Xi = bandValue α.1 (⨆ y, (offset Xi htop y : ℕ∞)) := by
  have := isDirectedOrder hcons hcov x
  rcases stableValue_dichotomy Xi htop hcons hcov with ⟨k, hk, hval⟩ | ⟨ht, hsv⟩
  · obtain ⟨i, hi⟩ := eventually_atTop.mp hk
    have hsup : (⨆ y, (offset Xi htop y : ℕ∞)) = k := by
      refine le_antisymm (iSup_le fun y => ?_) ?_
      · obtain ⟨z, hyz, hiz⟩ := exists_ge_ge y i
        exact_mod_cast (offset_mono Xi htop hyz).trans (hi z hiz).le
      · exact (hi i le_rfl).symm ▸ le_iSup (fun y => (offset Xi htop y : ℕ∞)) i
    rw [hsup, bandValue_natCast, hval]
  · have hsup : (⨆ y, (offset Xi htop y : ℕ∞)) = ⊤ := by
      refine ENat.eq_top_iff_forall_ge.mpr fun k => ?_
      obtain ⟨y, hy⟩ := (ht.eventually (eventually_ge_atTop k)).exists
      exact (Nat.cast_le.mpr hy).trans (le_iSup (fun y => (offset Xi htop y : ℕ∞)) y)
    rw [hsup, bandValue_top, hsv]

include hcons hcov in
/-- A finite supremum of the offsets is exactly a proper stable value `α + k`. -/
theorem iSup_offset_eq_natCast_iff (k : ℕ) :
    (⨆ y, (offset Xi htop y : ℕ∞)) = k ↔
      R.stableValue x.tuple x.type Xi = ofOrd (α.1 + k) := by
  rw [stableValue_eq_bandValue_iSup Xi htop hcons hcov, ← bandValue_natCast,
    (bandValue_injective _).eq_iff]

include hcons hcov in
/-- An infinite supremum of the offsets is exactly stable top. -/
theorem iSup_offset_eq_top_iff :
    (⨆ y, (offset Xi htop y : ℕ∞)) = ⊤ ↔ R.stableValue x.tuple x.type Xi = ⊤ := by
  rw [stableValue_eq_bandValue_iSup Xi htop hcons hcov, ← bandValue_top α.1,
    (bandValue_injective _).eq_iff]

end RootedCover

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_004
