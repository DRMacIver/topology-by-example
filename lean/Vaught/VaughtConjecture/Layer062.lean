/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer015
public import VaughtConjecture.Layer029
public import VaughtConjecture.Layer047

/-!
# `VaughtConjecture.Layer062`

DAG-level consolidated bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.StableBandVector
section _Consolidated_001

/-! # Finite band vectors and their decoding

This is the algebraic interface for provisional and stable band vectors.
Definitions and declarations are shared by the finite-jump and topological
proofs of stable lawfulness. No band-closedness proof is imported here.
Stable values are decoded from suprema in the completed band, not ordinal
suprema. Proper source labels remain literal.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd StageType

universe w

namespace StageType

variable {β : Ordinal.{0}} {n : ℕ}

/-- The source-top cells of a stage type: the coordinates of its band vectors. -/
abbrev TopCell (p : S β n) := {Xi : Cell p.scheme.scheme // p.label Xi = ⊤}

/-- The labelling decoded from a band vector: a source-top cell reads `bandValue β` of its
coordinate; every other cell keeps its literal label, bottom included. -/
noncomputable def bandLabel (p : S β n) (r : p.TopCell → ℕ∞) (Xi : Cell p.scheme.scheme) :
    ExtOrd :=
  if h : p.label Xi = ⊤ then bandValue β (r ⟨Xi, h⟩) else p.label Xi

/-- The lawful band vectors: those whose decoded labelling respects the rows. -/
def LawfulBand (p : S β n) : Set (p.TopCell → ℕ∞) :=
  {r | RespectsSemantics p.scheme.rows (p.bandLabel r)}

/-- The band jump at `K` decodes to the label jump at `β + K`. -/
theorem bandLabel_jump (p : S β n) (K : ℕ) (r : p.TopCell → ℕ∞) :
    p.bandLabel (JumpClosed.jump K r) =
      fun Xi => ExtOrd.jump (ofOrd (β + K)) (p.bandLabel r Xi) := by
  funext Xi
  unfold bandLabel
  by_cases h : p.label Xi = ⊤
  · rw [dite_eq_left h, dite_eq_left h]
    change bandValue β (if r ⟨Xi, h⟩ ≤ K then r ⟨Xi, h⟩ else ⊤) = _
    induction r ⟨Xi, h⟩ using ENat.recTopCoe with
    | top => simp [ExtOrd.jump]
    | coe k =>
      by_cases hk : k ≤ K
      · rw [ite_eq_left (Nat.cast_le.mpr hk), bandValue_natCast,
          jump_of_le (ofOrd_le_ofOrd.mpr ((add_le_add_iff_left β).mpr (Nat.cast_le.mpr hk)))]
      · rw [ite_eq_right (fun h' => hk (Nat.cast_le.mp h')), bandValue_top, bandValue_natCast,
          jump_of_not_le fun h' =>
            hk (Nat.cast_le.mp (le_of_add_le_add_left (ofOrd_le_ofOrd.mp h')))]
  · rw [dite_eq_right h, dite_eq_right h, jump_of_le]
    exact (((p.label_bound Xi).resolve_right h).trans_le
      (ofOrd_le_ofOrd.mpr le_self_add)).le

/-- Once the threshold bounds the grades, jumping a lawful band vector remains
lawful. This finite closure fact is shared by both stable-lawfulness proofs. -/
theorem jump_mem_lawfulBand (p : S β n) (hβ : Order.IsSuccLimit β) (K : ℕ)
    (hK : ∀ d : Cell p.scheme.scheme, p.scheme.scheme.grade d ≤ K)
    {r : p.TopCell → ℕ∞} (hr : r ∈ p.LawfulBand) :
    JumpClosed.jump K r ∈ p.LawfulBand := by
  change RespectsSemantics p.scheme.rows (p.bandLabel (JumpClosed.jump K r))
  rw [bandLabel_jump]
  exact RespectsSemantics.jump hr hβ K hK

end StageType

/-- The provisional labelling restricted along an actual face is lawful. -/
theorem respects_someProvisionalValue_mapCell {β : Ordinal.{0}} (hβ : Order.IsSuccLimit β)
    {m n : ℕ} {p : S β n} {q : S β m} {f : Fin n ↪ Fin m} (hpq : typeMap f q = some p) :
    RespectsSemantics p.scheme.rows (fun Xi => q.someProvisionalValue (mapCell hpq Xi)) := by
  obtain ⟨hr, rfl⟩ : ∃ hr, q.restrictFace f hr = p :=
    ⟨visible_of_typeMap_eq_some hpq, restrictFace_eq_of_typeMap_eq_some hpq⟩
  exact (provisionalLift_respects q hβ).restrictFace f hr

namespace KnightRealization

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

namespace RootedCover

variable {x : R.LabelledExt}

/-- The provisional band vector at a rooted cover: the offsets of the source tops. -/
noncomputable def provisionalBand (y : RootedCover x) : x.type.TopCell → ℕ∞ :=
  fun i => offset i.1 i.2 y

/-- The stable band vector: the suprema of the offsets, in the completed band. -/
noncomputable def stableBand (x : R.LabelledExt) : x.type.TopCell → ℕ∞ :=
  fun i => ⨆ y : RootedCover x, (offset i.1 i.2 y : ℕ∞)

/-- The provisional band vector decodes to the provisional values along the rooted cover. -/
theorem bandLabel_provisionalBand (y : RootedCover x) :
    x.type.bandLabel (provisionalBand y) = fun Xi => value y Xi := by
  funext Xi
  unfold StageType.bandLabel
  by_cases h : x.type.label Xi = ⊤
  · rw [dite_eq_left h, value_eq_offset Xi h y]
    exact bandValue_natCast α.1 (offset Xi h y)
  · rw [dite_eq_right h]
    change x.type.label Xi = y.1.type.someProvisionalValue (cell y Xi)
    rw [someProvisionalValue_of_ne_top (by rw [label_cell]; exact h), label_cell]

/-- Provisional band vectors are lawful. -/
theorem provisionalBand_mem_lawfulBand (y : RootedCover x) :
    provisionalBand y ∈ x.type.LawfulBand := by
  change RespectsSemantics _ _
  rw [bandLabel_provisionalBand]
  exact respects_someProvisionalValue_mapCell α.2 (emb_typeMap y)

variable (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering)

include hcons hcov in
/-- The stable band vector decodes to the stable labelling (`StableBand` for source tops,
`stableValue_of_ne_top` for the other cells). -/
theorem bandLabel_stableBand :
    x.type.bandLabel (stableBand x) = fun Xi => R.stableValue x.tuple x.type Xi := by
  funext Xi
  unfold StageType.bandLabel
  by_cases h : x.type.label Xi = ⊤
  · rw [dite_eq_left h, stableValue_eq_bandValue_iSup Xi h hcons hcov]
    rfl
  · rw [dite_eq_right h, stableValue_of_ne_top hcons hcov x.eval_eq h]

end RootedCover

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.StableBandFiniteLawful
section _Consolidated_002

/-! # Stable lawfulness from one finite observation and a jump

The stable band vector is a jump of one provisional vector above any requested
base cover. The jump cutoff can be fixed before choosing that base: choose it
beyond the finitely many finite stable offsets. Monotonicity and directedness
then synchronize finite attainments and infinite escape. This is finite
synchronization, not its elimination, and it uses no topology.

The decoded stable labels are therefore lawful by finite provisional lawfulness
and jump preservation. Only source consistency and covering are required;
receiving and successor modelhood remain separate. Face coherence is unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd StageType

universe w

namespace KnightRealization

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

namespace RootedCover

variable {x : R.LabelledExt}

/-- A fixed sufficiently high jump reconstructs the stable band from a finite
observation above any chosen cover. The observation can depend on the base. -/
theorem exists_jump_eq_stableBand_above (hc : R.IsExactParentConsistent)
    (hv : R.IsInitialSegmentCovering) (K0 : ℕ) :
    ∃ K : ℕ, K0 ≤ K ∧ ∀ base : RootedCover x, ∃ y : RootedCover x, base ≤ y ∧
      JumpClosed.jump K (provisionalBand y) = stableBand x := by
  have := isDirectedOrder hc hv x
  exact DirectedFiniteJump.exists_jump_eq_iSup_above
    (fun d : x.type.TopCell => offset d.1 d.2) (fun d => offset_mono d.1 d.2) K0

/-- The same finite observation gives all stable labels after one lawful jump.
It retains proper source labels, including bottom, without introducing offsets
for them. This is not exact finite attainment of stable top before the jump. -/
theorem exists_jump_eq_stableValue_above (hc : R.IsExactParentConsistent)
    (hv : R.IsInitialSegmentCovering) (K0 : ℕ) :
    ∃ K : ℕ, K0 ≤ K ∧ ∀ base : RootedCover x, ∃ y : RootedCover x, base ≤ y ∧
      (fun d => ExtOrd.jump (ofOrd (α.1 + K)) (value y d)) =
        (fun d => R.stableValue x.tuple x.type d) := by
  obtain ⟨K, hK, h⟩ := exists_jump_eq_stableBand_above hc hv (x := x) K0
  refine ⟨K, hK, fun base => ?_⟩
  obtain ⟨y, hy, hband⟩ := h base
  refine ⟨y, hy, ?_⟩
  have decoded := congrArg x.type.bandLabel hband
  rwa [StageType.bandLabel_jump, bandLabel_provisionalBand, bandLabel_stableBand hc hv] at decoded

/-- Jump-invariance above the maximum grade passes finite lawfulness to the
completed-band supremum. The general finite-vector lemma carries the entire
synchronization argument; no closed-set theorem or occurrence scheduler is used. -/
theorem stableBand_mem_lawfulBand_of_finiteJump (hc : R.IsExactParentConsistent)
    (hv : R.IsInitialSegmentCovering) : stableBand x ∈ x.type.LawfulBand := by
  classical
  have := isDirectedOrder hc hv x
  exact DirectedFiniteJump.predicate_iSup_of_jump
    (fun d : x.type.TopCell => offset d.1 d.2) (fun d => offset_mono d.1 d.2)
    (Finset.univ.sup fun d => x.type.scheme.scheme.grade d)
    (fun r => r ∈ x.type.LawfulBand)
    (fun K hK _ hr => x.type.jump_mem_lawfulBand α.2 K (fun d =>
      (Finset.le_sup (f := fun d => x.type.scheme.scheme.grade d)
        (Finset.mem_univ d)).trans hK) hr)
    provisionalBand_mem_lawfulBand

end RootedCover

/-- Stable lawfulness by finite-vector synchronization and one jump. The
statement matches the structural core's existing lawfulness interface. -/
theorem stableLiftRespects_of_finiteJump (hc : R.IsExactParentConsistent)
    (hv : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hp : R.eval t = some p) :
    RespectsSemantics p.scheme.rows (fun d => R.stableValue t p d) := by
  let x : R.LabelledExt := ⟨n, t, p, hp⟩
  have h := RootedCover.stableBand_mem_lawfulBand_of_finiteJump (x := x) hc hv
  change RespectsSemantics _ _ at h
  rwa [RootedCover.bandLabel_stableBand hc hv] at h

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.StableLiftCore
section _Consolidated_003

/-! # Structural stable lift

Synchronization, lawful stable labels, and the stable realization with its literal
reduct, evaluation, consistency and covering equations. No occurrence supply or
modelhood construction for the stable candidate is imported. The model-facing names
remain definitional compatibility wrappers around the consistency-and-covering core.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd StageType

universe w

namespace KnightRealization

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}
/-- **The synchronizing cover** (the "sufficiently large cover" of Lemma 5.3.10, made exact):
above any realized tuple there is a labelled cover at which every cell with a proper stable
value carries it as its provisional value, and every nonstabilizing `∞`-cell has provisional
value strictly above `α + K`.  This is the occurrence-map adapter of the finite eventual
condition `RootedCover.eventually_syncValues`: the rooted covers of the root form a nonempty
directed preorder, so the condition has a witness, and the rooted cover's own embedding
(`RootedCover.emb`) is the required face.

`K` is only the escape threshold for the nonstabilizing `∞`-cells; no bound on the proper
stable values is needed for synchronization itself (that bound enters only the later jump
argument, `stableLiftRespects_of_consistent`). -/
theorem exists_syncCover' (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) (K : ℕ) :
    ∃ (y : R.LabelledExt) (f : Fin n ↪ Fin y.arity) (_ : f.trans y.tuple = t)
      (hpq : typeMap f y.type = some p),
      ∀ Xi : Cell p.scheme.scheme,
        (R.stableValue t p Xi ≠ ⊤ →
          y.type.someProvisionalValue (mapCell hpq Xi) = R.stableValue t p Xi) ∧
        (p.label Xi = ⊤ → R.stableValue t p Xi = ⊤ →
          ofOrd (α.1 + K) < y.type.someProvisionalValue (mapCell hpq Xi)) := by
  let x : R.LabelledExt := ⟨n, t, p, hpt⟩
  have := RootedCover.isDirectedOrder hcons hcov x
  obtain ⟨y, hy⟩ := (RootedCover.eventually_syncValues hcons hcov x K).exists
  exact ⟨y.1, RootedCover.emb y, RootedCover.emb_trans y, RootedCover.emb_typeMap y, hy⟩

/-- The synchronizing cover, in its original interface.  The stable-value bound `hK` was never
used; it is retained only for compatibility (see `exists_syncCover'`). -/
theorem exists_syncCover (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) (K : ℕ)
    (_hK : ∀ Xi : Cell p.scheme.scheme,
      R.stableValue t p Xi ≠ ⊤ → R.stableValue t p Xi ≤ ofOrd (α.1 + K)) :
    ∃ (y : R.LabelledExt) (f : Fin n ↪ Fin y.arity) (_ : f.trans y.tuple = t)
      (hpq : typeMap f y.type = some p),
      ∀ Xi : Cell p.scheme.scheme,
        (R.stableValue t p Xi ≠ ⊤ →
          y.type.someProvisionalValue (mapCell hpq Xi) = R.stableValue t p Xi) ∧
        (p.label Xi = ⊤ → R.stableValue t p Xi = ⊤ →
          ofOrd (α.1 + K) < y.type.someProvisionalValue (mapCell hpq Xi)) :=
  exists_syncCover' hcons hcov hpt K

/-- **Gate 3, the decisive theorem — Lemma 5.3.10's semantic half**: stable
labels respect their unchanged semantics. Monotone natural observations on a
finite coordinate set synchronize, and one sufficiently high jump reconstructs
their completed-band supremum from a lawful finite observation.

Only source exact parent consistency and initial-segment covering are used.
The finite-vector argument is shared and topology-free; the occurrence-level
synchronizing-cover interface remains available for its other clients.
Successor modelhood is a separate result. -/
theorem stableLiftRespects_of_consistent (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) :
    RespectsSemantics p.scheme.rows (fun Xi => R.stableValue t p Xi) :=
  stableLiftRespects_of_finiteJump hcons hcov hpt

/-- Gate 3 in its original interface: the source is a model. -/
theorem stableLiftRespects (hR : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) :
    RespectsSemantics p.scheme.rows (fun Xi => R.stableValue t p Xi) :=
  stableLiftRespects_of_consistent hR.consistent hR.covering hpt

/-! ### Gates 4–6: the stable type, the realization, the model clauses

The stable type and the stabilized realization are built from exact parent consistency and
initial-segment covering of the source alone (`stableLiftTypeOf`, `stableLiftOf`); the
model-hypothesis names `stableLiftType`, `stableLift` are definitional wrappers, so every
existing statement about them is unchanged. -/

/-- **Gate 4: the stable lift of a realized type** — same scheme and rows, labels the stable
values; a genuine stage type of `S^{α+ω}` by gate 3.  Consistency-and-covering form. -/
noncomputable def stableLiftTypeOf (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n)
    (hpt : R.eval t = some p) : S (α.1 + Ordinal.omega0) n where
  scheme := p.scheme
  label Xi := R.stableValue t p Xi
  label_bound Xi := by
    rcases R.hasStableValue_stableValue t p Xi with ⟨hlt, -⟩ | ⟨heq, -⟩
    · exact Or.inl hlt
    · exact Or.inr heq
  respects := stableLiftRespects_of_consistent hcons hcov hpt

/-- **Gate 4** in its original interface: the source is a model. -/
noncomputable def stableLiftType (hR : R.IsModel) {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n)
    (hpt : R.eval t = some p) : S (α.1 + Ordinal.omega0) n :=
  stableLiftTypeOf hR.consistent hR.covering t p hpt

/-- Stable values truncate to the source labels. -/
theorem truncExt_stableValue (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) (Xi : Cell p.scheme.scheme) :
    truncExt α.1 (R.stableValue t p Xi) = p.label Xi := by
  by_cases htop : p.label Xi = ⊤
  · rw [truncExt_eq_top_of_ge (le_stableValue_of_top hpt htop), htop]
  · rw [stableValue_of_ne_top hcons hcov hpt htop]
    exact truncExt_id_of_lt ((p.label_bound Xi).resolve_right htop)

section Of
variable (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering)

/-- The stable lift reduces literally to the source type. -/
theorem reduceType_stableLiftTypeOf {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) (hle : α.1 ≤ α.1 + Ordinal.omega0) :
    reduceType α.2 hle (stableLiftTypeOf hcons hcov t p hpt) = p :=
  StageType.ext rfl (heq_of_eq (funext fun Xi => truncExt_stableValue hcons hcov hpt Xi))

/-- **The stabilized realization `M⁺`**: label exactly the source-defined tuples, by their
stable lifts.  Consistency-and-covering form. -/
noncomputable def stableLiftOf : KnightRealization α.nextBlock M where
  eval {_n} t :=
    match h : R.eval t with
    | none => none
    | some p => some (stableLiftTypeOf hcons hcov t p h)

theorem stableLiftOf_eval_none {n : ℕ} {t : Fin n ↪ M}
    (h : R.eval t = none) : (stableLiftOf hcons hcov).eval t = none := by
  change (match h' : R.eval t with
    | none => none
    | some p => some (stableLiftTypeOf hcons hcov t p h')) = none
  split
  · rfl
  · next p' h' => rw [h] at h'; cases h'

theorem stableLiftOf_eval_some {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (h : R.eval t = some p) :
    (stableLiftOf hcons hcov).eval t = some (stableLiftTypeOf hcons hcov t p h) := by
  change (match h' : R.eval t with
    | none => none
    | some p => some (stableLiftTypeOf hcons hcov t p h')) = _
  split
  · next h' => rw [h] at h'; cases h'
  · next p' h' =>
      have : p' = p := Option.some_injective _ (h'.symm.trans h)
      subst this
      rfl

/-- The inverse eval equation. -/
theorem stableLiftOf_eval_eq_some {n : ℕ} {t : Fin n ↪ M}
    {q : S α.nextBlock.1 n} (h : (stableLiftOf hcons hcov).eval t = some q) :
    ∃ (p : S α.1 n) (hp : R.eval t = some p), q = stableLiftTypeOf hcons hcov t p hp := by
  by_cases hs : (R.eval t).isSome
  · obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp hs
    refine ⟨p, hp, ?_⟩
    rw [stableLiftOf_eval_some hcons hcov hp] at h
    exact (Option.some_injective _ h).symm
  · rw [Option.not_isSome_iff_eq_none] at hs
    rw [stableLiftOf_eval_none hcons hcov hs] at h
    cases h

/-- **The reduct of the stabilized realization is literally the source.** -/
theorem stableLiftOf_reduct : (stableLiftOf hcons hcov).reduct α.le_nextBlock = R := by
  apply Realization.ext
  intro n t
  rw [Realization.reduct_eval]
  by_cases hs : (R.eval t).isSome
  · obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp hs
    rw [stableLiftOf_eval_some hcons hcov hp, hp]
    change some (reduceType α.2 α.le_nextBlock (stableLiftTypeOf hcons hcov t p hp)) = some p
    exact congrArg some (reduceType_stableLiftTypeOf hcons hcov hp α.le_nextBlock)
  · rw [Option.not_isSome_iff_eq_none] at hs
    rw [stableLiftOf_eval_none hcons hcov hs, hs]
    rfl

/-- **Exact parent consistency of the stabilized realization** (gate 2's face naturality at
the level of evaluations). -/
theorem stableLiftOf_consistent : (stableLiftOf hcons hcov).IsExactParentConsistent := by
  intro m n t q' f hq'
  obtain ⟨p, hp, rfl⟩ := stableLiftOf_eval_eq_some hcons hcov hq'
  have hRf := hcons t p f hp
  change (stableLiftOf hcons hcov).eval (f.trans t) =
    typeMap f (stableLiftTypeOf hcons hcov t p hp)
  by_cases hr : Finset.univ.image f ∈ p.scheme.scheme.plan
  · -- the face is visible: both sides are the stable lift of the restricted type
    have hRf' : R.eval (f.trans t) = some (p.restrictFace f hr) := by
      rw [hRf]
      exact typeMap_eq_some f p hr
    rw [stableLiftOf_eval_some hcons hcov hRf',
      typeMap_eq_some f (stableLiftTypeOf hcons hcov t p hp) hr]
    congr 1
    refine StageType.ext rfl (heq_of_eq (funext fun Xi => ?_))
    have hpq : typeMap f p = some (p.restrictFace f hr) := typeMap_eq_some f p hr
    exact (stableValue_mapCell hcons hcov hRf' hp (rfl : f.trans t = f.trans t) hpq Xi).symm
  · -- the face is invisible: both sides are undefined
    have h3 : typeMap f p = none := by
      by_contra hne
      obtain ⟨q'', hq''⟩ := Option.ne_none_iff_exists'.mp hne
      exact hr ((typeMap_isSome_iff f p).mp (by rw [hq'']; rfl))
    have h4 : typeMap f (stableLiftTypeOf hcons hcov t p hp) = none := by
      by_contra hne
      obtain ⟨q'', hq''⟩ := Option.ne_none_iff_exists'.mp hne
      exact hr ((typeMap_isSome_iff f (stableLiftTypeOf hcons hcov t p hp)).mp
        (by rw [hq'']; rfl))
    have hRf' : R.eval (f.trans t) = none := by
      rw [hRf]
      exact h3
    rw [stableLiftOf_eval_none hcons hcov hRf']
    exact h4.symm

/-- Covering of the stabilized realization. -/
theorem stableLiftOf_covering : (stableLiftOf hcons hcov).IsInitialSegmentCovering := by
  intro n t
  obtain ⟨k, s, hs, hsome⟩ := hcov t
  obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp hsome
  refine ⟨k, s, hs, ?_⟩
  rw [stableLiftOf_eval_some hcons hcov hp]
  rfl

end Of

/-! #### The model-hypothesis interface, as definitional wrappers -/

/-- The stable lift reduces literally to the source type. -/
theorem reduceType_stableLiftType (hR : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) (hle : α.1 ≤ α.1 + Ordinal.omega0) :
    reduceType α.2 hle (stableLiftType hR t p hpt) = p :=
  reduceType_stableLiftTypeOf hR.consistent hR.covering hpt hle

/-- **The stabilized realization `M⁺`**, in its original interface: the source is a model. -/
noncomputable def stableLift (hR : R.IsModel) : KnightRealization α.nextBlock M :=
  stableLiftOf hR.consistent hR.covering

theorem stableLift_eval_none (hR : R.IsModel) {n : ℕ} {t : Fin n ↪ M}
    (h : R.eval t = none) : (stableLift hR).eval t = none :=
  stableLiftOf_eval_none hR.consistent hR.covering h

theorem stableLift_eval_some (hR : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (h : R.eval t = some p) :
    (stableLift hR).eval t = some (stableLiftType hR t p h) :=
  stableLiftOf_eval_some hR.consistent hR.covering h

/-- The inverse eval equation. -/
theorem stableLift_eval_eq_some (hR : R.IsModel) {n : ℕ} {t : Fin n ↪ M}
    {q : S α.nextBlock.1 n} (h : (stableLift hR).eval t = some q) :
    ∃ (p : S α.1 n) (hp : R.eval t = some p), q = stableLiftType hR t p hp :=
  stableLiftOf_eval_eq_some hR.consistent hR.covering h

/-- **The reduct of the stabilized realization is literally the source.** -/
theorem stableLift_reduct (hR : R.IsModel) :
    (stableLift hR).reduct α.le_nextBlock = R :=
  stableLiftOf_reduct hR.consistent hR.covering

/-- **Exact parent consistency of the stabilized realization** (gate 2's face naturality at
the level of evaluations). -/
theorem stableLift_consistent (hR : R.IsModel) :
    (stableLift hR).IsExactParentConsistent :=
  stableLiftOf_consistent hR.consistent hR.covering

/-- Covering of the stabilized realization. -/
theorem stableLift_covering (hR : R.IsModel) :
    (stableLift hR).IsInitialSegmentCovering :=
  stableLiftOf_covering hR.consistent hR.covering

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.StableActualLabelling
section _Consolidated_004

/-! # Stable labels as an evaluator, before stable modelhood

Lawfulness needs consistency and covering of the source. Literal restriction
compatibility needs only consistency. No occurrence supply for the stable lift
or modelhood of that lift is used here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.KnightRealization
open TypeTower StageType
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}

/-- Stable labels form a lawful evaluator of actual source occurrences. -/
def stableActualLabelling (hcons : W.IsExactParentConsistent)
    (hcov : W.IsInitialSegmentCovering) : W.ActualLabelling where
  label := W.stableValue
  lawful := by intro n u p hp; exact stableLiftRespects_of_consistent hcons hcov hp
  mapCell := by
    intro n m u p v q hv f hfu hpq d
    exact stableValue_mapCell' hcons hv hfu hpq d

end
end VaughtConjecture.Knight.KnightRealization

end

end _Consolidated_004
