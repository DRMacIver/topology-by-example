/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer022
public import VaughtConjecture.Layer028
public import VaughtConjecture.Layer055

/-!
# `VaughtConjecture.Layer058`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.ReferenceContext
section _Consolidated_001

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

end _Consolidated_001

-- Source: VaughtConjecture.Knight.ContextSourceRow
section _Consolidated_002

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

end _Consolidated_002

-- Source: VaughtConjecture.Knight.RawReferenceContext
section _Consolidated_003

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

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ReductReferenceContext
section _Consolidated_004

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

end _Consolidated_004

-- Source: VaughtConjecture.Knight.ReferenceContextMargin
section _Consolidated_005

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

end _Consolidated_005
