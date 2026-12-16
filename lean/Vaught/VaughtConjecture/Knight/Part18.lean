/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Knight.Part05
public import VaughtConjecture.Knight.Part06
public import VaughtConjecture.Knight.Part08
public import VaughtConjecture.Knight.Part09
public import VaughtConjecture.Knight.Part10
public import VaughtConjecture.Knight.Part13
public import VaughtConjecture.Knight.Part14
public import VaughtConjecture.Knight.Part15
public import VaughtConjecture.Knight.Part16
public import VaughtConjecture.Knight.Part17

/-!
# `VaughtConjecture.Knight.Part18`

Consolidated from 16 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.DonorFamilyCoverage
section _Consolidated_001

/-! # Row-dependent donor families on actual lower domains

Availability may choose a different admissible donor for each upper row. For a
lawful row, an admissible family covers all requests exactly when it contains
a reading-maximal donor at every nonempty index. The maximizer belongs to the
family, not merely to the unfiltered set of old cells. All occurrences remain
distinct and witnesses stay in the actual lower domain.

Grade-wise clipping retains each covering witness. For unchanged source rows,
enlarging the admissible family retains coverage. Neither fact constructs new
rows or proves that the family admits the required fresh columns.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.DonorFamily

open Transform Value ExtOrd CoherentGradeCaps

variable {ι : Type*} [DecidableEq ι] {F : Finset ι} {D : CellScheme F}
  {BJ : Finset ι × ℕ}

/-- Restricted availability with a declared admissible pool. -/
def Covers (p : D.below BJ → ExtOrd) (admissible : D.below BJ → Prop) : Prop :=
  ∀ d t : D.below BJ, D.scope d.1 ⊆ D.scope t.1 → D.grade d.1 = D.grade t.1 →
    ∃ w : D.below BJ, D.cell w.1 = D.cell t.1 ∧ admissible w ∧ p d ≤ p w

theorem Covers.mono {p : D.below BJ → ExtOrd} {a b : D.below BJ → Prop}
    (h : Covers p a) (hab : ∀ d, a d → b d) : Covers p b := by
  intro d t hs hg
  obtain ⟨w, hw, ha, hle⟩ := h d t hs hg
  exact ⟨w, hw, hab w ha, hle⟩

theorem covers_all {sem : Semantics D} {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) : Covers p (fun _ => True) := by
  intro d t hs hg
  obtain ⟨w, hw, hle⟩ := hp.availability d t hs hg
  exact ⟨w, hw, trivial, hle⟩

/-- The chosen witness is unchanged, since requester and witness have equal
grade and hence are clipped by the same cap. No monotonicity of caps is needed. -/
theorem Covers.clipped {p : D.below BJ → ExtOrd} {a : D.below BJ → Prop}
    (h : Covers p a) (U : ℕ → ExtOrd) : Covers (CoherentGradeCaps.clipped U p) a := by
  intro d t hs hg
  obtain ⟨w, hw, ha, hle⟩ := h d t hs hg
  refine ⟨w, hw, ha, ?_⟩
  have he : D.grade w.1 = D.grade d.1 := (congrArg Prod.snd hw).trans hg.symm
  change min (p d) (U (D.grade d.1)) ≤ min (p w) (U (D.grade w.1))
  rw [he]
  exact min_le_min_right _ hle

/-- A maximum over all old donors exists separately for each row and index. -/
theorem exists_index_max (p : D.below BJ → ExtOrd) (t : D.below BJ) :
    ∃ w : D.below BJ, D.cell w.1 = D.cell t.1 ∧
      ∀ v : D.below BJ, D.cell v.1 = D.cell t.1 → p v ≤ p w := by
  classical
  let _ := Fintype.ofFinite (D.below BJ)
  let s := Finset.univ.filter fun w : D.below BJ => D.cell w.1 = D.cell t.1
  have ht : t ∈ s := by simp only [s, Finset.mem_filter, Finset.mem_univ, and_true]
  obtain ⟨w, hw, hmax⟩ := Finset.exists_max_image s p ⟨t, ht⟩
  refine ⟨w, (Finset.mem_filter.mp hw).2, ?_⟩
  intro v hv
  exact hmax v (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hv⟩)

/-- Exact admissibility test: every index has an admissible donor that reaches
the maximum over ALL its old donors. An arbitrary admissible maximum is not enough. -/
theorem covers_iff_maxima {sem : Semantics D} {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) (a : D.below BJ → Prop) :
    Covers p a ↔ ∀ t : D.below BJ, ∃ w : D.below BJ,
      D.cell w.1 = D.cell t.1 ∧ a w ∧
        ∀ v : D.below BJ, D.cell v.1 = D.cell t.1 → p v ≤ p w := by
  constructor
  · intro h t
    obtain ⟨v, hv, hmax⟩ := exists_index_max p t
    obtain ⟨w, hw, ha, hle⟩ := h v t
      (by exact (congrArg Prod.fst hv).le) (congrArg Prod.snd hv)
    exact ⟨w, hw, ha, fun u hu => (hmax u hu).trans hle⟩
  · intro h d t hs hg
    obtain ⟨v, hv, hle⟩ := hp.availability d t hs hg
    obtain ⟨w, hw, ha, hmax⟩ := h t
    exact ⟨w, hw, ha, hle.trans (hmax v hv)⟩

/-- Source-row coverage of a common pool, with row-dependent witnesses.
Only rows and occurrences in the specified actual lower domain are used. -/
def SourcesCovered (sem : Semantics D) (BJ : Finset ι × ℕ)
    (a : D.below BJ → Prop) : Prop :=
  ∀ c : D.below BJ, Covers (sem.E c.1) (fun d => a (CellScheme.below.incl c d))

theorem SourcesCovered.mono {sem : Semantics D} {a b : D.below BJ → Prop}
    (h : SourcesCovered sem BJ a) (hab : ∀ d, a d → b d) : SourcesCovered sem BJ b :=
  fun c => (h c).mono (fun d hd => hab (CellScheme.below.incl c d) hd)

theorem sourcesCovered_all {sem : Semantics D} (hc : sem.IsConsistent) :
    SourcesCovered sem BJ (fun _ => True) := fun c => covers_all (hc c.1)

/-- The exact source-family test quantifies a separate admissible maximizer
for each upper row and target index, not one maximizer for all upper rows. -/
theorem sourcesCovered_iff {sem : Semantics D} (hc : sem.IsConsistent)
    (a : D.below BJ → Prop) : SourcesCovered sem BJ a ↔
      ∀ (c : D.below BJ) (t : D.below (D.cell c.1)),
        ∃ w : D.below (D.cell c.1), D.cell w.1 = D.cell t.1 ∧
          a (CellScheme.below.incl c w) ∧
          ∀ v : D.below (D.cell c.1), D.cell v.1 = D.cell t.1 → sem.E c.1 v ≤ sem.E c.1 w := by
  constructor
  · exact fun h c => (covers_iff_maxima (hc c.1) _).mp (h c)
  · exact fun h c => (covers_iff_maxima (hc c.1) _).mpr (h c)

/-- At each old controller, some admissible coindexed donor is read at least
as high as its diagonal. The choice may depend on the controller. -/
def DiagonalCover (sem : Semantics D) (BJ : Finset ι × ℕ)
    (a : D.below BJ → Prop) : Prop :=
  ∀ c : D.below BJ, ∃ w : D.below (D.cell c.1), D.cell w.1 = D.cell c.1 ∧
    a (CellScheme.below.incl c w) ∧
      sem.E c.1 ⟨c.1, GradedLe.refl _⟩ ≤ sem.E c.1 w

/-- A finite diagonal test on the unchanged sources supplies family
availability for EVERY lawful labelling, not just for the selected display. -/
theorem covers_of_diagonal {sem : Semantics D} {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) {a : D.below BJ → Prop}
    (ha : DiagonalCover sem BJ a) : Covers p a := by
  intro d t hs hg
  obtain ⟨v, hv, hdv⟩ := hp.availability d t hs hg
  obtain ⟨w, hw, haw, hrow⟩ := ha v
  refine ⟨CellScheme.below.incl v w, hw.trans hv, haw, hdv.trans ?_⟩
  have hle := hp.capped_le_of_row_le v ⟨v.1, GradedLe.refl _⟩ w hrow
    (congrArg Prod.snd hw).le
  have he : CellScheme.below.incl v (⟨v.1, GradedLe.refl _⟩ : D.below (D.cell v.1)) = v :=
    Subtype.ext rfl
  rw [he, min_self] at hle
  exact hle.trans (min_le_left _ _)

/-- Consistency reduces all source-row requests to one diagonal test per old
controller. This does not require a common maximum across different rows. -/
theorem sourcesCovered_iff_diagonal {sem : Semantics D} (hc : sem.IsConsistent)
    (a : D.below BJ → Prop) : SourcesCovered sem BJ a ↔ DiagonalCover sem BJ a := by
  constructor
  · intro h c
    exact h c ⟨c.1, GradedLe.refl _⟩ ⟨c.1, GradedLe.refl _⟩
      (Finset.Subset.refl _) rfl
  · intro h c
    apply covers_of_diagonal (hc c.1)
    intro v
    obtain ⟨w, hw, ha, hrow⟩ := h (CellScheme.below.incl c v)
    exact ⟨w, hw, ha, hrow⟩

theorem SourcesCovered.covers {sem : Semantics D} (hc : sem.IsConsistent)
    {a : D.below BJ → Prop} (h : SourcesCovered sem BJ a)
    {p : D.below BJ → ExtOrd} (hp : RespectsSemanticsBelow sem BJ p) : Covers p a :=
  covers_of_diagonal hp ((sourcesCovered_iff_diagonal hc a).mp h)

/-- Only designated indices need an admissible copy; untouched indices may
retain every old witness. This does not demand donors at mute or unused indices. -/
def Targeted (needs : (Finset ι × ℕ) → Prop) (a : D.below BJ → Prop)
    (c : D.below BJ) : Prop := needs (D.cell c.1) → a c

theorem diagonal_targeted_iff {sem : Semantics D} (needs : (Finset ι × ℕ) → Prop)
    (a : D.below BJ → Prop) : DiagonalCover sem BJ (Targeted needs a) ↔
      ∀ c : D.below BJ, needs (D.cell c.1) →
        ∃ w : D.below (D.cell c.1), D.cell w.1 = D.cell c.1 ∧
          a (CellScheme.below.incl c w) ∧
            sem.E c.1 ⟨c.1, GradedLe.refl _⟩ ≤ sem.E c.1 w := by
  constructor
  · intro h c hn
    obtain ⟨w, hw, ha, hr⟩ := h c
    exact ⟨w, hw, ha (hw.symm ▸ hn), hr⟩
  · intro h c
    classical
    by_cases hn : needs (D.cell c.1)
    · obtain ⟨w, hw, ha, hr⟩ := h c hn
      exact ⟨w, hw, fun _ => ha, hr⟩
    · exact ⟨⟨c.1, GradedLe.refl _⟩, rfl, fun hh => False.elim (hn hh), le_rfl⟩

end VaughtConjecture.Knight.DonorFamily

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.AdmissibleDonors
section _Consolidated_002

/-! # Admissible donors and the diagonal-coverage condition

The reviewer's task (2026-09-15, item 1): reuse the row-dependent coverage criterion
(`DonorFamilyCoverage`, ported) rather than reproving finite maximization; define admissibility
of a donor cell from the actual scope, representative, offset, fresh-source and cap
requirements; at the smallest supported mixed-index configuration prove the diagonal-coverage
condition or identify a controller whose diagonal cannot be covered; keep witnesses
row-dependent; transport successful old-source coverage to the actual copied occurrences,
keeping fresh-requester availability separate.

**Admissibility** (`Admissible`).  An old cell `o` is admissible for request `i` at fresh grade
`g₀` when the representative's scope lies in `o`'s and its grade at most `o`'s (the actual
scope and representative), the representative's offset is below `o`'s grade and the requested
offset at most it (offset), the representative's label is at most `o`'s (cap), and the fresh
source `o` would carry — the visibility replacement at `o`'s grade of `o`'s reading of the
representative — is compatible with every same-grade old reading of `o`'s row: an old cell of
grade `g₀` read with the very same source must carry, capped at `o`, the same output as the
requested value (the reviewer's correction: equal sources are forbidden only when the required
same-grade capped outputs differ).  The last clause is not an extra assumption: every mixed
donor satisfies it, because the donor's own exact witness reads that source as the requested
value (`MixedDonor.fresh_compat`).  Hence `Admissible` is exactly "cell of a `MixedDonor`"
(`admissible_iff`), and admissible cells have grade at least two.

**Coverage.**  The pool at an index is the admissible cells below it (`pool`).  The reviewer's
diagonal test then reads: at every old controller `c` below the index, an admissible cell at
`c`'s own index is read by `c` at least as high as `c` reads itself.

* `diagonalCover_of_admissible`: where every controller at a needed index is itself admissible,
  the condition holds with the row-dependent witness `c` itself.
* `not_covered_of_grade_one`, `not_covered_of_scope`, `not_covered_of_reading_below`: three
  kinds of controller whose diagonal no admissible family covers — a grade-one controller
  (no admissible cell has grade one), a controller whose scope misses the representative's
  scope (no admissible cell shares its index), and a non-admissible controller reading every
  admissible coindexed cell strictly below its own diagonal.
* **The smallest configuration** — one mixed donor `D` and its lower domain: the donor's own
  face carries a grade-one controller (`MixedDonor.exists_grade_one_below`, by completeness), so
  the unrestricted family never covers the donor's lower domain
  (`MixedDonor.not_diagonalCover_pool`).  Coverage must be targeted away from such indices; the
  grade-one mixed cells are served by the recoded mixed rows, not by donors (`LowLayerTests`).
* `diagonalCover_targeted_iff`: after targeting the indices where admissibility is geometrically
  possible (`IndexAdmissible`), the residual condition is exact and finite: every controller
  there whose label is below the representative's must read some coindexed cell of label at
  least the representative's at least as high as its own diagonal.  This is a condition on the
  receiver's rows; it is neither proved nor refuted here for all contexts.

**Transport** (`MixedDonor.covers_castAdd`).  Successful coverage of the donor's old lower
domain transports to the copied occurrences in the request inventory: for copied old requester
and target of equal grade with nested scopes, an admissible copied cell at the target's index
is read at least as high by the donor's mixed row.  Only the copied old cells are covered; the
fresh requester's availability toward the mixed indices is a separate obligation, not
addressed by this transport.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd DonorFamily

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs} {i : Fin reqs.length}

/-! ## Admissibility -/

variable (C i) in
/-- **An admissible donor cell** for request `i`, fresh cell of grade `g₀`: the actual scope,
representative, offset, cap and fresh-source requirements. -/
structure Admissible (g₀ : ℕ) (o : Cell C.p₀.scheme.scheme) : Prop where
  /-- The representative's scope lies in the cell's. -/
  scope_rep : C.p₀.scheme.scheme.scope (C.repBase reqs[i.val].block) ⊆ C.p₀.scheme.scheme.scope o
  /-- The representative's grade is at most the cell's. -/
  grade_rep : C.p₀.scheme.scheme.grade (C.repBase reqs[i.val].block) ≤ C.p₀.scheme.scheme.grade o
  /-- The representative's offset is below the cell's grade. -/
  rep_off_lt : C.repOff reqs[i.val].block < C.p₀.scheme.scheme.grade o
  /-- The requested offset is at most the cell's grade. -/
  offset_le : reqs[i.val].offset ≤ C.p₀.scheme.scheme.grade o
  /-- The representative's label is at most the cell's (the cap requirement). -/
  rep_le_label : C.p₀.label (C.repBase reqs[i.val].block) ≤ C.p₀.label o
  /-- The fresh source is compatible with every same-grade old reading: an old cell of the
  fresh grade read with the same source carries the requested value's capped output. -/
  fresh_compat : ∀ d : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell o),
    C.p₀.scheme.scheme.grade d.1 = g₀ →
    C.p₀.scheme.rows.E o d = extVisibilityReplace
      (C.p₀.scheme.rows.E o ⟨C.repBase reqs[i.val].block, ⟨scope_rep, grade_rep⟩⟩)
      (C.p₀.scheme.scheme.grade o) reqs[i.val].offset →
    min (C.p₀.label d.1) (C.p₀.label o) = min (ofOrd reqs[i.val].value) (C.p₀.label o)

/-- An admissible cell is a mixed donor. -/
def Admissible.toMixedDonor {g₀ : ℕ} {o : Cell C.p₀.scheme.scheme} (h : C.Admissible i g₀ o) :
    C.MixedDonor i :=
  ⟨o, ⟨h.scope_rep, h.grade_rep⟩, h.rep_off_lt, h.offset_le, h.rep_le_label⟩

theorem Admissible.toMixedDonor_cell {g₀ : ℕ} {o : Cell C.p₀.scheme.scheme}
    (h : C.Admissible i g₀ o) : h.toMixedDonor.cell = o :=
  rfl

/-- **The fresh source is compatible with every old reading of the donor's row**: a cell read
with the fresh source carries, capped at the donor, exactly the requested value — the donor's
own exact witness reads that source as the request.  No grade condition is needed. -/
theorem MixedDonor.fresh_compat (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)
    (D : C.MixedDonor i) (d : D.Old)
    (hsrc : C.p₀.scheme.rows.E D.cell d = D.mixedSource (Sum.inr ())) :
    min (C.p₀.label d.1) (C.p₀.label D.cell) =
      min (ofOrd reqs[i.val].value) (C.p₀.label D.cell) := by
  obtain ⟨τ, hτ, -, hread⟩ := D.exists_exact_witness
  rw [← hread d, hsrc, D.fresh_readback hblocks hτ hread, min_eq_left (D.request_le_donor hblocks)]

/-- **Every mixed donor is admissible** at every fresh grade. -/
theorem MixedDonor.admissible (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)
    (D : C.MixedDonor i) (g₀ : ℕ) : C.Admissible i g₀ D.cell where
  scope_rep := D.rep_le.1
  grade_rep := D.rep_le.2
  rep_off_lt := D.rep_off_lt
  offset_le := D.offset_le
  rep_le_label := D.rep_le_label
  fresh_compat d _ hsrc := D.fresh_compat hblocks d hsrc

/-- **Admissibility is exactly being a mixed donor's cell.** -/
theorem admissible_iff (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) (g₀ : ℕ)
    (o : Cell C.p₀.scheme.scheme) :
    C.Admissible i g₀ o ↔ ∃ D : C.MixedDonor i, D.cell = o :=
  ⟨fun h => ⟨h.toMixedDonor, rfl⟩, fun ⟨D, hD⟩ => hD ▸ D.admissible hblocks g₀⟩

/-- Admissible cells have grade at least two. -/
theorem Admissible.two_le_grade (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) {g₀ : ℕ}
    {o : Cell C.p₀.scheme.scheme} (h : C.Admissible i g₀ o) : 2 ≤ C.p₀.scheme.scheme.grade o :=
  two_le_grade_of_mixedDonor hblocks h.toMixedDonor

variable (C i) in
/-- **Geometric admissibility of an index**: the scope, representative and offset requirements,
which depend on the index alone. -/
def IndexAdmissible (BJ : Finset (Fin C.m) × ℕ) : Prop :=
  C.p₀.scheme.scheme.scope (C.repBase reqs[i.val].block) ⊆ BJ.1 ∧
    C.p₀.scheme.scheme.grade (C.repBase reqs[i.val].block) ≤ BJ.2 ∧
    C.repOff reqs[i.val].block < BJ.2 ∧ reqs[i.val].offset ≤ BJ.2

/-- At a geometrically admissible index, a cell is admissible exactly when its label is at
least the representative's. -/
theorem admissible_iff_rep_le_label (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) (g₀ : ℕ)
    {o : Cell C.p₀.scheme.scheme} (hgeo : C.IndexAdmissible i (C.p₀.scheme.scheme.cell o)) :
    C.Admissible i g₀ o ↔ C.p₀.label (C.repBase reqs[i.val].block) ≤ C.p₀.label o :=
  ⟨fun h => h.rep_le_label, fun h =>
    (MixedDonor.mk (C := C) (i := i) o ⟨hgeo.1, hgeo.2.1⟩ hgeo.2.2.1 hgeo.2.2.2 h).admissible
      hblocks g₀⟩

/-- At a geometrically admissible index, non-admissibility is exactly a label below the
representative's. -/
theorem not_admissible_iff (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) (g₀ : ℕ)
    {o : Cell C.p₀.scheme.scheme} (hgeo : C.IndexAdmissible i (C.p₀.scheme.scheme.cell o)) :
    ¬ C.Admissible i g₀ o ↔ C.p₀.label o < C.p₀.label (C.repBase reqs[i.val].block) := by
  rw [admissible_iff_rep_le_label hblocks g₀ hgeo, not_le]

/-! ## The admissible pool and the diagonal test -/

variable (C i) in
/-- The admissible pool below an index. -/
def pool (g₀ : ℕ) (BJ : Finset (Fin C.m) × ℕ) (w : C.p₀.scheme.scheme.below BJ) : Prop :=
  C.Admissible i g₀ w.1

/-- **Coverage where every needed controller is admissible**: the row-dependent witness is the
controller itself. -/
theorem diagonalCover_of_admissible (g₀ : ℕ) {BJ : Finset (Fin C.m) × ℕ}
    (needs : Finset (Fin C.m) × ℕ → Prop)
    (h : ∀ c : C.p₀.scheme.scheme.below BJ, needs (C.p₀.scheme.scheme.cell c.1) →
      C.Admissible i g₀ c.1) :
    DiagonalCover C.p₀.scheme.rows BJ (Targeted needs (C.pool i g₀ BJ)) :=
  fun c => ⟨⟨c.1, GradedLe.refl _⟩, rfl, fun hn => h c hn, le_rfl⟩

/-- **A grade-one controller's diagonal cannot be covered**: no admissible cell has grade one. -/
theorem not_covered_of_grade_one (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) (g₀ : ℕ)
    {BJ : Finset (Fin C.m) × ℕ} (c : C.p₀.scheme.scheme.below BJ)
    (hc : C.p₀.scheme.scheme.grade c.1 = 1) :
    ¬ ∃ w : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1),
      C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell c.1 ∧
        C.pool i g₀ BJ (CellScheme.below.incl c w) ∧
        C.p₀.scheme.rows.E c.1 ⟨c.1, GradedLe.refl _⟩ ≤ C.p₀.scheme.rows.E c.1 w := by
  rintro ⟨w, hw, ha, -⟩
  have h2 := Admissible.two_le_grade hblocks ha
  have hg : C.p₀.scheme.scheme.grade w.1 = C.p₀.scheme.scheme.grade c.1 := congrArg Prod.snd hw
  change 2 ≤ C.p₀.scheme.scheme.grade w.1 at h2
  omega

/-- **A controller whose scope misses the representative's cannot be covered**: no admissible
cell shares its index. -/
theorem not_covered_of_scope (g₀ : ℕ) {BJ : Finset (Fin C.m) × ℕ}
    (c : C.p₀.scheme.scheme.below BJ)
    (hc : ¬ C.p₀.scheme.scheme.scope (C.repBase reqs[i.val].block) ⊆
      C.p₀.scheme.scheme.scope c.1) :
    ¬ ∃ w : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1),
      C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell c.1 ∧
        C.pool i g₀ BJ (CellScheme.below.incl c w) ∧
        C.p₀.scheme.rows.E c.1 ⟨c.1, GradedLe.refl _⟩ ≤ C.p₀.scheme.rows.E c.1 w := by
  rintro ⟨w, hw, ha, -⟩
  apply hc
  have hs : C.p₀.scheme.scheme.scope w.1 = C.p₀.scheme.scheme.scope c.1 := congrArg Prod.fst hw
  rw [← hs]
  exact ha.scope_rep

/-- **A controller reading every admissible coindexed cell strictly below its diagonal cannot
be covered** (such a controller is not admissible itself, since it reads itself as its
diagonal). -/
theorem not_covered_of_reading_below (g₀ : ℕ) {BJ : Finset (Fin C.m) × ℕ}
    (c : C.p₀.scheme.scheme.below BJ)
    (hlow : ∀ w : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1),
      C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell c.1 → C.Admissible i g₀ w.1 →
        C.p₀.scheme.rows.E c.1 w < C.p₀.scheme.rows.E c.1 ⟨c.1, GradedLe.refl _⟩) :
    ¬ ∃ w : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1),
      C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell c.1 ∧
        C.pool i g₀ BJ (CellScheme.below.incl c w) ∧
        C.p₀.scheme.rows.E c.1 ⟨c.1, GradedLe.refl _⟩ ≤ C.p₀.scheme.rows.E c.1 w := by
  rintro ⟨w, hw, ha, hle⟩
  exact absurd hle (not_le.mpr (hlow w hw ha))

/-- **The residual condition after targeting the geometrically admissible indices**: every
controller there whose label is below the representative's must read some coindexed cell of
label at least the representative's at least as high as its own diagonal. -/
theorem diagonalCover_targeted_iff (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) (g₀ : ℕ)
    (BJ : Finset (Fin C.m) × ℕ) :
    DiagonalCover C.p₀.scheme.rows BJ (Targeted (C.IndexAdmissible i) (C.pool i g₀ BJ)) ↔
      ∀ c : C.p₀.scheme.scheme.below BJ, C.IndexAdmissible i (C.p₀.scheme.scheme.cell c.1) →
        C.p₀.label c.1 < C.p₀.label (C.repBase reqs[i.val].block) →
        ∃ w : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1),
          C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell c.1 ∧
            C.p₀.label (C.repBase reqs[i.val].block) ≤ C.p₀.label w.1 ∧
            C.p₀.scheme.rows.E c.1 ⟨c.1, GradedLe.refl _⟩ ≤ C.p₀.scheme.rows.E c.1 w := by
  rw [diagonal_targeted_iff]
  constructor
  · intro h c hgeo _
    obtain ⟨w, hw, ha, hr⟩ := h c hgeo
    exact ⟨w, hw, ha.rep_le_label, hr⟩
  · intro h c hgeo
    by_cases hlt : C.p₀.label c.1 < C.p₀.label (C.repBase reqs[i.val].block)
    · obtain ⟨w, hw, hlab, hr⟩ := h c hgeo hlt
      have hgeo' : C.IndexAdmissible i (C.p₀.scheme.scheme.cell w.1) := by rw [hw]; exact hgeo
      exact ⟨w, hw, (admissible_iff_rep_le_label hblocks g₀ hgeo').mpr hlab, hr⟩
    · exact ⟨⟨c.1, GradedLe.refl _⟩, rfl,
        (admissible_iff_rep_le_label hblocks g₀ hgeo).mpr (not_lt.mp hlt), le_rfl⟩

/-! ## The smallest configuration: one donor and its lower domain -/

namespace MixedDonor

variable (D : C.MixedDonor i)

/-- **The donor's own face carries a grade-one controller** (completeness of the receiver's
scheme at the graded index `(scope D, 1)`). -/
theorem exists_grade_one_below : ∃ c : D.Old, C.p₀.scheme.scheme.grade c.1 = 1 := by
  have hmem : (C.p₀.scheme.scheme.scope D.cell, 1) ∈ Plan.gradedPlan C.p₀.scheme.scheme.plan :=
    Plan.mem_gradedPlan.mpr ⟨C.p₀.scheme.scheme.scope_mem_plan D.cell, Nat.one_pos,
      (C.p₀.scheme.scheme.grade_pos D.cell).trans_le (C.p₀.scheme.scheme.grade_le_card_scope _)⟩
  obtain ⟨c, hc⟩ := C.p₀.scheme.complete _ hmem
  have hs := congrArg Prod.fst hc
  have hg := congrArg Prod.snd hc
  change C.p₀.scheme.scheme.scope c = C.p₀.scheme.scheme.scope D.cell at hs
  change C.p₀.scheme.scheme.grade c = 1 at hg
  refine ⟨⟨c, ?_⟩, hg⟩
  refine ⟨?_, ?_⟩
  · change C.p₀.scheme.scheme.scope c ⊆ C.p₀.scheme.scheme.scope D.cell
    rw [hs]
  · change C.p₀.scheme.scheme.grade c ≤ C.p₀.scheme.scheme.grade D.cell
    rw [hg]
    exact C.p₀.scheme.scheme.grade_pos D.cell

/-- **The unrestricted admissible family never covers a donor's lower domain**: the grade-one
controller on the donor's face has no admissible coindexed cell. -/
theorem not_diagonalCover_pool (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) (g₀ : ℕ) :
    ¬ DiagonalCover C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell)
      (C.pool i g₀ (C.p₀.scheme.scheme.cell D.cell)) := by
  intro h
  obtain ⟨c, hc⟩ := D.exists_grade_one_below
  exact not_covered_of_grade_one hblocks g₀ c hc (h c)

/-! ## Transport to the copied occurrences -/

variable {Y : CellScheme (ι := Fin (n + 1)) Finset.univ}
  {Rp : Finset (Finset (Fin (C.m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
  {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    C.p₀.scheme.scheme.plan.image (Finset.image Fin.castSuccEmb)}
  {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj C.proj)) =
    Y.plan.image (Finset.image (onePointProj C.proj))}

/-- **Old-source coverage transports to the copied occurrences**: if the donor's row covers its
old lower domain with the admissible pool, then for copied old cells of equal grade with nested
scopes there is an admissible copied cell at the target's index read at least as high by the
donor's mixed row.  The fresh requester is not covered by this transport. -/
theorem covers_castAdd (g₀ : ℕ)
    (hcov : Covers (C.p₀.scheme.rows.E D.cell) (C.pool i g₀ (C.p₀.scheme.scheme.cell D.cell)))
    (d e : D.Old)
    (hs : (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).scope (Fin.castAdd _ d.1) ⊆
      (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).scope (Fin.castAdd _ e.1))
    (hg : (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).grade (Fin.castAdd _ d.1) =
      (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).grade (Fin.castAdd _ e.1)) :
    ∃ w : D.Old,
      (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).cell (Fin.castAdd _ w.1) =
        (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).cell (Fin.castAdd _ e.1) ∧
      C.Admissible i g₀ w.1 ∧ D.mixedSource (Sum.inl d) ≤ D.mixedSource (Sum.inl w) := by
  rw [scope_castAdd_subset_iff'] at hs
  rw [grade_castAdd, grade_castAdd] at hg
  obtain ⟨w, hw, ha, hle⟩ := hcov d e hs hg
  refine ⟨w, ?_, ha, hle⟩
  unfold requestInventory
  rw [extendOneWith_cell_castAdd, extendOneWith_cell_castAdd, hw]

end MixedDonor

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.DonorSections
section _Consolidated_003

/-! # Sections of one mixed incidence: bottom caps and positive caps

The reviewer's task (2026-09-15, item 2): at a unique old controller, test a source refinement
that preserves the controller's own source order and retains the distinctions the selected
display erases, while adding the fresh reading; construct the incoming and outgoing faithful
witnesses explicitly, including clause 5; then prove bottom-cap sections for arbitrary lawful
prescribed old faces, not merely the selected display; if successful, test positive caps
against arbitrary lawful target-local ambients.

**The refinement is the controller's own row.**  At a mixed donor `D` the mixed row
(`MixedDonor.mixedSource`) is the donor's row itself on its old lower domain — so it preserves
the donor's source order and retains every distinction, in particular those the display's
capping erases — extended by the fresh reading, the visibility replacement of the donor's
reading of the representative at the requested offset.  Its incoming witnesses are the
receiver's own localities (`old_to_donor_locality`) and the self-visible constant at the fresh
cell (`fresh_to_donor_locality`); its outgoing witness for the selected display is the donor's
exact witness with clause 5 at the donor's grade (`mixed_transformsTo`).  At a unique old
controller the donor is the only candidate at its index, and the diagonal test of
`AdmissibleDonors` reduces to its admissibility (`unique_diagonal_iff`).

**Bottom-cap sections for arbitrary lawful old faces.**  For *every* respecting labelling `p`
of the donor's old lower domain — not only the display — the mixed row transforms to `p`
extended by the forced fresh reading `sectionFresh p` (the replacement at the donor's grade of
`p`'s capped value at the representative), capped at `p`'s value at the donor
(`section_transformsTo`, witness: the exact capped witness of `p`, clause 5 at the donor's
grade).  The forced reading is self-visible at every grade at most the requested offset
(`sectionFresh_selfVis`).  Hence every lawful section of any proper old sub-index extends,
through the receiver's own bottom-cap bountifulness, to a lawful old face and then to the mixed
carrier (`bottomCap_section`).

**Positive caps against arbitrary lawful ambients.**  Any labelling `q` of the mixed carrier
to which the mixed row transforms, capped at `q`'s value at the donor, reads the fresh cell,
capped at the donor, as the replacement of its own capped value at the representative
(`capped_fresh`, the analogue of `ReferenceOrbitRow.capped_orbit`).  Given such a `q` and a
lawful old face `p` agreeing with `q` under a cap `γ` self-visible at the donor's grade, the
repaired labelling — `p` on old cells, at the fresh cell the forced reading when it is strictly
below `p`'s donor value and otherwise the larger of that value and `q`'s fresh reading — agrees
with `q` under `γ` everywhere (`repairedFresh_agree`), is self-visible at the fresh grade
(`repairedFresh_selfVis`), and is a faithful capped target of the mixed row
(`repaired_transformsTo`).  This is the positive-cap completion at one mixed incidence: the
donor's locality, orderliness and the fresh cell's own locality.  It is not whole-domain
bountifulness: the carrier has one fresh cell and no intermediate mixed cells, and availability
toward mixed indices is the coverage obligation of `AdmissibleDonors`.

Two inequalities for capped replacement carry the case analysis: a value at least a
`K`-self-visible `γ` stays at least `γ` after replacement at threshold `K`
(`le_extVisibilityReplace_of_le`), and replacement respects agreement under such a `γ`
(`min_extVisibilityReplace_eq`).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

/-! ## Capped visibility replacement -/

/-- **Replacement stays above a self-visible cap**: if `γ ≤ y` and `γ` is `K`-self-visible,
then `γ ≤ extVisibilityReplace y K m`. -/
theorem le_extVisibilityReplace_of_le {K m : ℕ} {y γ : ExtOrd} (hγ : SelfVis K γ) (hy : γ ≤ y) :
    γ ≤ extVisibilityReplace y K m := by
  rcases ExtOrd.cases y with rfl | rfl | ⟨β, rfl⟩
  · rw [extVisibilityReplace_bot]; exact hy
  · rw [extVisibilityReplace_top]; exact le_top
  · rcases ExtOrd.cases γ with rfl | rfl | ⟨c, rfl⟩
    · exact bot_le
    · exact absurd hy (not_top_le_ofOrd β)
    · have hc : K ≤ finitePart c := selfVis_ofOrd_iff.mp hγ
      have hcβ : c ≤ β := ofOrd_le_ofOrd.mp hy
      rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
      unfold visibilityReplace
      split_ifs with hβ
      · unfold ordinalReplace
        rcases (limitPart_mono hcβ).lt_or_eq with hlt | heq
        · have h := limitPart_add_omega0_le hlt
          calc c = limitPart c + (finitePart c : Ordinal) := (decomposition c).symm
            _ ≤ limitPart c + Ordinal.omega0 :=
                add_le_add_right (Ordinal.natCast_lt_omega0 _).le _
            _ ≤ limitPart β := h
            _ ≤ limitPart β + (m : Ordinal) := le_self_add
        · exfalso
          have h1 : limitPart c + (finitePart c : Ordinal) ≤
              limitPart c + (finitePart β : Ordinal) := by
            rw [decomposition c, heq, decomposition β]
            exact hcβ
          have h2 : finitePart c ≤ finitePart β := by
            exact_mod_cast (add_le_add_iff_left _).mp h1
          omega
      · exact hcβ

/-- **Replacement respects agreement under a self-visible cap.** -/
theorem min_extVisibilityReplace_eq {K m : ℕ} {y y' γ : ExtOrd} (hγ : SelfVis K γ)
    (h : min y γ = min y' γ) :
    min (extVisibilityReplace y K m) γ = min (extVisibilityReplace y' K m) γ := by
  rcases le_or_gt γ y with hy | hy
  · rcases le_or_gt γ y' with hy' | hy'
    · rw [min_eq_right (le_extVisibilityReplace_of_le hγ hy),
        min_eq_right (le_extVisibilityReplace_of_le hγ hy')]
    · rw [min_eq_right hy, min_eq_left hy'.le] at h
      exact absurd hy' (not_lt.mpr h.le)
  · rw [min_eq_left hy.le] at h
    rcases le_or_gt γ y' with hy' | hy'
    · rw [min_eq_right hy'] at h
      exact absurd hy (not_lt.mpr h.ge)
    · rw [min_eq_left hy'.le] at h
      rw [h]

private theorem min_min_right_distrib (a b γ : ExtOrd) :
    min (min a b) γ = min (min a γ) (min b γ) := by
  rcases le_total a b with h | h
  · rw [min_eq_left h, min_eq_left (min_le_min_right γ h)]
  · rw [min_eq_right h, min_eq_right (min_le_min_right γ h)]

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs} {i : Fin reqs.length}

/-! ## A unique old controller -/

/-- **At a unique old controller the diagonal test is admissibility**: the only coindexed cell
is the controller itself. -/
theorem unique_diagonal_iff (g₀ : ℕ) {BJ : Finset (Fin C.m) × ℕ}
    (c : C.p₀.scheme.scheme.below BJ)
    (huniq : ∀ w : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1),
      C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell c.1 → w.1 = c.1) :
    (∃ w : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1),
      C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell c.1 ∧
        C.pool i g₀ BJ (CellScheme.below.incl c w) ∧
        C.p₀.scheme.rows.E c.1 ⟨c.1, GradedLe.refl _⟩ ≤ C.p₀.scheme.rows.E c.1 w) ↔
      C.Admissible i g₀ c.1 := by
  constructor
  · rintro ⟨w, hw, ha, -⟩
    have h : w.1 = c.1 := huniq w hw
    change C.Admissible i g₀ w.1 at ha
    rw [h] at ha
    exact ha
  · intro h
    exact ⟨⟨c.1, GradedLe.refl _⟩, rfl, h, le_rfl⟩

namespace MixedDonor

variable (D : C.MixedDonor i)

/-! ## The forced fresh reading under an arbitrary lawful old face -/

/-- **The forced fresh reading** under a labelling `p` of the donor's lower domain: the
replacement, at the donor's grade with the requested offset, of `p`'s capped value at the
representative. -/
noncomputable def sectionFresh (p : D.Old → ExtOrd) : ExtOrd :=
  extVisibilityReplace (min (p D.rep) (p D.owner)) (C.p₀.scheme.scheme.grade D.cell)
    reqs[i.val].offset

/-- The forced reading is at most `p`'s value at the donor. -/
theorem sectionFresh_le (p : D.Old → ExtOrd) (hvis : SelfVis (C.p₀.scheme.scheme.grade D.cell)
    (p D.owner)) : D.sectionFresh p ≤ p D.owner :=
  extVisibilityReplace_le_of_le_selfVis D.offset_le hvis (min_le_right _ _)

/-- The forced reading is self-visible at every grade at most the requested offset. -/
theorem sectionFresh_selfVis (p : D.Old → ExtOrd) {g₀ : ℕ} (hg₀ : g₀ ≤ reqs[i.val].offset) :
    SelfVis g₀ (D.sectionFresh p) := by
  unfold sectionFresh
  rcases ExtOrd.cases (min (p D.rep) (p D.owner)) with h | h | ⟨β, h⟩ <;> rw [h]
  · exact extVisibilityReplace_bot _ _
  · exact extVisibilityReplace_top _ _
  · rw [extVisibilityReplace_ofOrd, selfVis_ofOrd_iff]
    unfold visibilityReplace
    split_ifs with hβ
    · unfold ordinalReplace
      rw [finitePart_limitPart_add_nat]
      exact hg₀
    · exact hg₀.trans (D.offset_le.trans (not_lt.mp hβ))

/-- **The outgoing witness for an arbitrary lawful old face**: the mixed row transforms to `p`
extended by the forced fresh reading, capped at `p`'s value at the donor.  The witness is the
exact capped witness of `p`; clause 5 is applied at the donor's grade, where the suppressor is
`⊤`. -/
theorem section_transformsTo (p : D.Old → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p)
    (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell) :
    TransformsTo (Sum.elim (fun d : D.Old => C.p₀.scheme.scheme.grade d.1) (fun _ => g₀))
      D.mixedSource (fun x => min (Sum.elim p (fun _ => D.sectionFresh p) x) (p D.owner)) := by
  have hloc : TransformsTo (fun d : D.Old => C.p₀.scheme.scheme.grade d.1)
      (C.p₀.scheme.rows.E D.cell) (fun d => min (p d) (p D.owner)) := hp.locality D.owner
  obtain ⟨τ, hτ, -, hread⟩ : ∃ τ : ExtOrd → ExtOrd,
      Witness (gTop (C.p₀.scheme.scheme.grade D.cell)) τ ∧ (∀ x, τ x ≤ p D.owner) ∧
      ∀ d : D.Old, τ (C.p₀.scheme.rows.E D.cell d) = min (p d) (p D.owner) :=
    exists_bounded_exact_capped_witness (c := D.owner) (p := p) (fun d => d.2.2)
      (hp.orderly D.owner).symm hloc
  apply hτ.transformsTo
  intro x
  rcases x with d | u
  · change min (p d) (p D.owner) = min (τ (D.mixedSource (Sum.inl d)))
      (gTop (C.p₀.scheme.scheme.grade D.cell) (C.p₀.scheme.scheme.grade d.1))
    rw [mixedSource_old, gTop_of_le (show C.p₀.scheme.scheme.grade d.1 ≤
      C.p₀.scheme.scheme.grade D.cell from d.2.2), min_top_right, hread]
  · change min (D.sectionFresh p) (p D.owner) = min (τ (D.mixedSource (Sum.inr ())))
      (gTop (C.p₀.scheme.scheme.grade D.cell) g₀)
    rw [gTop_of_le hg₀, min_top_right, mixedSource_fresh, hτ.clause5 _ _
      (by rw [gTop_of_le le_rfl]; exact le_top) _ D.offset_le, hread D.rep]
    exact min_eq_left (D.sectionFresh_le p (hp.orderly D.owner).symm)

/-- **Bottom-cap sections for arbitrary lawful prescribed old faces**: every respecting
labelling of a proper old sub-index of the donor extends, through the receiver's own
bottom-cap bountifulness, to a respecting labelling of the donor's lower domain, which the
mixed row carries to the mixed carrier with the forced fresh reading. -/
theorem bottomCap_section (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell)
    {CI : Finset (Fin C.m) × ℕ} (hCI : CI ∈ Plan.gradedPlan C.p₀.scheme.scheme.plan)
    (hle : GradedLe CI (C.p₀.scheme.scheme.cell D.cell)) (hne : CI ≠ C.p₀.scheme.scheme.cell D.cell)
    (p : C.p₀.scheme.scheme.below CI → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows CI p) :
    ∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ d : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      TransformsTo (Sum.elim (fun d : D.Old => C.p₀.scheme.scheme.grade d.1) (fun _ => g₀))
        D.mixedSource
        (fun x => min (Sum.elim p' (fun _ => D.sectionFresh p') x) (p' D.owner)) := by
  obtain ⟨p', hp', -, hres⟩ := C.p₀.scheme.bountiful CI _ hCI
    (C.p₀.scheme.scheme.cell_mem D.cell) hle hne p (fun _ => ⊥) ⊥ hp (respectsBelow_bot _ _)
    (extVisibilityReplace_bot _ _) (fun _ => by rw [min_eq_right bot_le, min_eq_right bot_le])
  exact ⟨p', hp', hres, D.section_transformsTo p' hp' g₀ hg₀⟩

/-! ## Positive caps against arbitrary lawful ambients -/

/-- **Every faithful capped target of the mixed row reads the fresh cell by the replacement
equation** (the analogue of `ReferenceOrbitRow.capped_orbit`): capped at the donor, the fresh
reading is the replacement of the target's capped value at the representative. -/
theorem capped_fresh (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell)
    (q : D.Old ⊕ Unit → ExtOrd)
    (hvis : SelfVis (C.p₀.scheme.scheme.grade D.cell) (q (Sum.inl D.owner)))
    (hloc : TransformsTo (Sum.elim (fun d : D.Old => C.p₀.scheme.scheme.grade d.1) (fun _ => g₀))
      D.mixedSource (fun x => min (q x) (q (Sum.inl D.owner)))) :
    min (q (Sum.inr ())) (q (Sum.inl D.owner)) =
      extVisibilityReplace (min (q (Sum.inl D.rep)) (q (Sum.inl D.owner)))
        (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset := by
  have hmax : ∀ x : D.Old ⊕ Unit,
      Sum.elim (fun d : D.Old => C.p₀.scheme.scheme.grade d.1) (fun _ : Unit => g₀) x ≤
        C.p₀.scheme.scheme.grade D.cell := by
    intro x
    rcases x with d | u
    · exact d.2.2
    · exact hg₀
  obtain ⟨τ, hτ, -, hread⟩ : ∃ τ : ExtOrd → ExtOrd,
      Witness (gTop (C.p₀.scheme.scheme.grade D.cell)) τ ∧
      (∀ x, τ x ≤ q (Sum.inl D.owner)) ∧
      ∀ d, τ (D.mixedSource d) = min (q d) (q (Sum.inl D.owner)) :=
    exists_bounded_exact_capped_witness hmax hvis hloc
  have hnew := hread (Sum.inr ())
  have href := hread (Sum.inl D.rep)
  rw [mixedSource_fresh, hτ.clause5 _ (C.p₀.scheme.scheme.grade D.cell)
    (by rw [gTop_of_le le_rfl]; exact le_top) _ D.offset_le] at hnew
  rw [mixedSource_old] at href
  rw [href] at hnew
  exact hnew.symm

/-- **The repaired fresh reading** for a positive cap: the forced reading when it is strictly
below `p`'s donor value, otherwise the larger of that value and the ambient's fresh reading. -/
noncomputable def repairedFresh (p : D.Old → ExtOrd) (F : ExtOrd) : ExtOrd :=
  if D.sectionFresh p < p D.owner then D.sectionFresh p else max (p D.owner) F

/-- The repaired labelling is a faithful capped target of the mixed row (for any ambient fresh
reading). -/
theorem repaired_transformsTo (p : D.Old → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p)
    (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell) (F : ExtOrd) :
    TransformsTo (Sum.elim (fun d : D.Old => C.p₀.scheme.scheme.grade d.1) (fun _ => g₀))
      D.mixedSource
      (fun x => min (Sum.elim p (fun _ => D.repairedFresh p F) x) (p D.owner)) := by
  have h := D.section_transformsTo p hp g₀ hg₀
  convert h using 1
  funext x
  rcases x with d | u
  · rfl
  · change min (D.repairedFresh p F) (p D.owner) = min (D.sectionFresh p) (p D.owner)
    unfold repairedFresh
    split_ifs with hlt
    · rfl
    · have heq : D.sectionFresh p = p D.owner :=
        le_antisymm (D.sectionFresh_le p (hp.orderly D.owner).symm) (not_lt.mp hlt)
      rw [heq, min_eq_right (le_max_left _ _), min_self]

/-- The repaired fresh reading is self-visible at the fresh grade. -/
theorem repairedFresh_selfVis (p : D.Old → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p)
    {g₀ : ℕ} (hg₀ : g₀ ≤ reqs[i.val].offset) {F : ExtOrd} (hF : SelfVis g₀ F) :
    SelfVis g₀ (D.repairedFresh p F) := by
  unfold repairedFresh
  split_ifs
  · exact D.sectionFresh_selfVis p hg₀
  · rcases le_total (p D.owner) F with h | h
    · rw [max_eq_right h]; exact hF
    · rw [max_eq_left h]
      have hK : SelfVis (C.p₀.scheme.scheme.grade D.cell) (p D.owner) := (hp.orderly D.owner).symm
      exact hK.mono (hg₀.trans D.offset_le)

/-- **Positive-cap agreement**: for a lawful ambient `q` of the mixed carrier and a lawful old
face `p` agreeing with `q` under a cap `γ` self-visible at the donor's grade, the repaired
fresh reading agrees with `q`'s fresh reading under `γ`. -/
theorem repairedFresh_agree (g₀ : ℕ) (hg₀ : g₀ ≤ reqs[i.val].offset) {γ : ExtOrd}
    (hγ : SelfVis (C.p₀.scheme.scheme.grade D.cell) γ) (p : D.Old → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p)
    (q : D.Old ⊕ Unit → ExtOrd)
    (hqvis : SelfVis (C.p₀.scheme.scheme.grade D.cell) (q (Sum.inl D.owner)))
    (hloc : TransformsTo (Sum.elim (fun d : D.Old => C.p₀.scheme.scheme.grade d.1) (fun _ => g₀))
      D.mixedSource (fun x => min (q x) (q (Sum.inl D.owner))))
    (hagree : ∀ d : D.Old, min (q (Sum.inl d)) γ = min (p d) γ) :
    min (D.repairedFresh p (q (Sum.inr ()))) γ = min (q (Sum.inr ())) γ := by
  have hE := D.capped_fresh g₀ (hg₀.trans D.offset_le) q hqvis hloc
  have hφ : D.sectionFresh p = extVisibilityReplace (min (p D.rep) (p D.owner))
      (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset := rfl
  have hy : min (min (p D.rep) (p D.owner)) γ =
      min (min (q (Sum.inl D.rep)) (q (Sum.inl D.owner))) γ := by
    rw [min_min_right_distrib, ← hagree D.rep, ← hagree D.owner, ← min_min_right_distrib]
  have hRγ : min (D.sectionFresh p) γ = min (extVisibilityReplace
      (min (q (Sum.inl D.rep)) (q (Sum.inl D.owner))) (C.p₀.scheme.scheme.grade D.cell)
      reqs[i.val].offset) γ := by
    rw [hφ]
    exact min_extVisibilityReplace_eq hγ hy
  have ho : min (p D.owner) γ = min (q (Sum.inl D.owner)) γ := (hagree D.owner).symm
  have hφle : D.sectionFresh p ≤ p D.owner := D.sectionFresh_le p (hp.orderly D.owner).symm
  -- below the cap the donor values agree and so do the capped representative values
  have hlow : q (Sum.inl D.owner) < γ → p D.owner = q (Sum.inl D.owner) ∧
      min (p D.rep) (p D.owner) = min (q (Sum.inl D.rep)) (q (Sum.inl D.owner)) := by
    intro hlt
    have ho' : p D.owner = q (Sum.inl D.owner) := by
      rw [min_eq_left hlt.le] at ho
      rcases le_or_gt (p D.owner) γ with h | h
      · rw [min_eq_left h] at ho; exact ho
      · rw [min_eq_right h.le] at ho
        exact absurd hlt (not_lt.mpr ho.le)
    refine ⟨ho', ?_⟩
    have hr := hagree D.rep
    have hoγ : p D.owner ≤ γ := ho' ▸ hlt.le
    calc min (p D.rep) (p D.owner) = min (min (p D.rep) γ) (p D.owner) := by
          rw [min_assoc, min_eq_right hoγ]
      _ = min (min (q (Sum.inl D.rep)) γ) (p D.owner) := by rw [hr]
      _ = min (q (Sum.inl D.rep)) (p D.owner) := by rw [min_assoc, min_eq_right hoγ]
      _ = min (q (Sum.inl D.rep)) (q (Sum.inl D.owner)) := by rw [ho']
  unfold repairedFresh
  split_ifs with hlt
  · rcases le_or_gt γ (q (Sum.inl D.owner)) with h | h
    · calc min (D.sectionFresh p) γ = _ := hRγ
        _ = min (min (q (Sum.inr ())) (q (Sum.inl D.owner))) γ := by rw [hE]
        _ = min (q (Sum.inr ())) γ := by rw [min_assoc, min_eq_right h]
    · obtain ⟨ho', hyy⟩ := hlow h
      have hF : q (Sum.inr ()) = D.sectionFresh p := by
        have h1 : min (q (Sum.inr ())) (q (Sum.inl D.owner)) = D.sectionFresh p := by
          rw [hE, ← hyy, ← hφ]
        rcases le_or_gt (q (Sum.inr ())) (q (Sum.inl D.owner)) with hFo | hFo
        · rw [min_eq_left hFo] at h1; exact h1
        · rw [min_eq_right hFo.le] at h1
          have : D.sectionFresh p < q (Sum.inl D.owner) := ho' ▸ hlt
          exact absurd this (not_lt.mpr h1.le)
      rw [hF]
  · have hφo : D.sectionFresh p = p D.owner := le_antisymm hφle (not_lt.mp hlt)
    rcases le_or_gt γ (q (Sum.inl D.owner)) with h | h
    · have hγo : γ ≤ p D.owner := by
        have h' := ho
        rw [min_eq_right h] at h'
        exact min_eq_right_iff.mp h'
      have hFγ : γ ≤ q (Sum.inr ()) := by
        have h1 : min (extVisibilityReplace (min (q (Sum.inl D.rep)) (q (Sum.inl D.owner)))
            (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset) γ = γ := by
          rw [← hRγ, hφo, min_eq_right hγo]
        have h2 := min_eq_right_iff.mp h1
        have h3 : extVisibilityReplace (min (q (Sum.inl D.rep)) (q (Sum.inl D.owner)))
            (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset ≤ q (Sum.inr ()) := by
          rw [← hE]; exact min_le_left _ _
        exact h2.trans h3
      rw [min_eq_right (hγo.trans (le_max_left _ _)), min_eq_right hFγ]
    · obtain ⟨ho', hyy⟩ := hlow h
      have hFo : p D.owner ≤ q (Sum.inr ()) := by
        have h1 : min (q (Sum.inr ())) (q (Sum.inl D.owner)) = q (Sum.inl D.owner) := by
          rw [hE, ← hyy, ← hφ, hφo, ho']
        rw [ho']
        exact min_eq_right_iff.mp h1
      rw [max_eq_right hFo]

end MixedDonor

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.PrescribedFreshFace
section _Consolidated_004

/-! # Prescribed fresh faces: the exact simultaneous-section criterion at one incidence

The reviewer's task (2026-09-15): prove the exact simultaneous-section criterion at the single
incidence — prescribed old-face labels **and a fixed fresh label** — first at bottom cap, then
against an arbitrary lawful ambient at the original cap; derive the required fresh readback
equation at the actual donor cap; construct the constrained old completion when possible;
distinguish necessary from sufficient compatibility; keep the rows frozen.  The qualification
driving it: when the prescribed face already contains the fresh cell, its value may not be
repaired, and agreement below the ambient cap alone does not suffice.

**The criterion** (`simultaneous_iff`).  For a lawful labelling `p` of the donor's lower domain
and a fixed fresh label `φ`, the mixed row transforms to `(p, φ)` capped at `p`'s donor value
**iff** `min φ (p owner) = sectionFresh p`: the fresh label, capped at the donor, must equal the
forced reading.  Necessity is `capped_fresh`; sufficiency is `section_transformsTo`.  So the
literal fresh label is admitted exactly when it is the forced reading, or exceeds the donor
value while the forced reading equals it.

**At the actual donor cap** (`sectionFresh_label`, `readback_at_donor_cap`,
`prescribed_eq_value_of_lt`): with the receiver's labels the forced reading is the requested
value, so the equation is `min φ (label donor) = value`; when the requested value is strictly
below the donor's label, the only admissible fresh label is the requested value itself.

**Agreement is not enough** (`agreement_insufficient`).  A fresh label whose capped value is
not the requested value agrees with the selected display under every cap at most both, yet
admits no simultaneous section with the actual labels.  Repairing it is what `DonorSections`
did; with the fresh cell prescribed, that repair is unavailable.

**Bottom cap on a proper old sub-index** (`bottomCap_prescribed_iff`): a lawful section of a
proper old sub-index together with a fixed fresh label extends to the incidence iff some
lawful old completion satisfies the criterion — necessary and sufficient, but not checkable on
the prescribed data alone, because the donor value and the representative's value are
completed, not prescribed.

**The constrained old completion** (`constrained_completion`, sufficient).  If a lawful old
ambient `q` on the donor's lower domain satisfies the criterion with `φ`, and the prescribed
sub-index face agrees with `q` under a cap `γ`, self-visible at the donor's grade and
**strictly above `q`'s donor value**, then the receiver's own positive-cap bountifulness
supplies a lawful completion agreeing with `q` under `γ`; the strict inequality pins the donor
value and the capped representative value, so the criterion transfers.  This uses the frozen
old rows only.

**Against an arbitrary lawful ambient at the original cap** (`positiveCap_prescribed_iff`,
`positiveCap_constrained_completion`).  For an ambient `(qo, F)` of the carrier that is a
faithful capped target, a cap `γ`, and prescribed data agreeing with it under `γ`, a lawful
completion agreeing with the ambient under `γ` and carrying the literal `φ` exists iff some
lawful old completion agreeing with `qo` under `γ` satisfies the criterion (necessary and
sufficient); and it exists whenever `γ` is strictly above the ambient's donor value
(sufficient).  When the cap is at most the ambient's donor value, agreement leaves the donor
value free above the cap, and the criterion is a genuine additional condition — this is where
agreement below the cap does not suffice.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs} {i : Fin reqs.length}

namespace MixedDonor

variable (D : C.MixedDonor i)

/-- **A simultaneous section**: prescribed old-face labels `p` and a fixed fresh label `φ`, as a
faithful capped target of the mixed row at fresh grade `g₀`. -/
def SimultaneousSection (p : D.Old → ExtOrd) (φ : ExtOrd) (g₀ : ℕ) : Prop :=
  TransformsTo (Sum.elim (fun d : D.Old => C.p₀.scheme.scheme.grade d.1) (fun _ => g₀))
    D.mixedSource (fun x => min (Sum.elim p (fun _ => φ) x) (p D.owner))

/-- **The exact criterion**: a lawful old face and a fixed fresh label form a simultaneous
section iff the fresh label capped at the donor is the forced reading. -/
theorem simultaneous_iff (p : D.Old → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p)
    (φ : ExtOrd) (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell) :
    D.SimultaneousSection p φ g₀ ↔ min φ (p D.owner) = D.sectionFresh p := by
  constructor
  · intro h
    exact D.capped_fresh g₀ hg₀ (Sum.elim p (fun _ => φ)) (hp.orderly D.owner).symm h
  · intro h
    have hs := D.section_transformsTo p hp g₀ hg₀
    unfold SimultaneousSection
    convert hs using 1
    funext x
    rcases x with d | u
    · rfl
    · change min φ (p D.owner) = min (D.sectionFresh p) (p D.owner)
      rw [h, min_eq_left (D.sectionFresh_le p (hp.orderly D.owner).symm)]

/-! ## At the actual donor cap -/

include D in
/-- Under the receiver's labels the forced reading is the requested value. -/
theorem sectionFresh_label (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) :
    D.sectionFresh (fun d => C.p₀.label d.1) = ofOrd reqs[i.val].value := by
  have hr := List.getElem_mem i.isLt
  unfold sectionFresh
  change extVisibilityReplace (min (C.p₀.label (C.repBase reqs[i.val].block)) (C.p₀.label D.cell))
    (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset = _
  rw [min_eq_left D.rep_le_label, C.rep_label _ hr]
  exact extVisibilityReplace_rep (hblocks _ hr) D.rep_off_lt

/-- **The required fresh readback equation at the actual donor cap**: with the receiver's
labels, a fixed fresh label forms a simultaneous section iff its value capped at the donor's
label is the requested value. -/
theorem readback_at_donor_cap (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) (φ : ExtOrd)
    (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell) :
    D.SimultaneousSection (fun d => C.p₀.label d.1) φ g₀ ↔
      min φ (C.p₀.label D.cell) = ofOrd reqs[i.val].value := by
  rw [D.simultaneous_iff _ (C.p₀.respects.toBelow _) φ g₀ hg₀, D.sectionFresh_label hblocks]
  exact Iff.rfl

/-- When the requested value is strictly below the donor's label, the requested value is the
only admissible fixed fresh label. -/
theorem prescribed_eq_value_of_lt (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)
    (hlt : ofOrd reqs[i.val].value < C.p₀.label D.cell) (φ : ExtOrd)
    (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell) :
    D.SimultaneousSection (fun d => C.p₀.label d.1) φ g₀ ↔ φ = ofOrd reqs[i.val].value := by
  rw [D.readback_at_donor_cap hblocks φ g₀ hg₀]
  constructor
  · intro h
    rcases le_or_gt φ (C.p₀.label D.cell) with hle | hgt
    · rwa [min_eq_left hle] at h
    · rw [min_eq_right hgt.le] at h
      exact absurd hlt (not_lt.mpr h.le)
  · intro h
    rw [h, min_eq_left hlt.le]

/-- **Agreement below a cap does not suffice**: a fixed fresh label whose capped value is not
the requested value agrees with the selected display under every cap at most both, yet admits
no simultaneous section with the actual labels. -/
theorem agreement_insufficient (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) (φ : ExtOrd)
    (hφ : min φ (C.p₀.label D.cell) ≠ ofOrd reqs[i.val].value)
    (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell) :
    ¬ D.SimultaneousSection (fun d => C.p₀.label d.1) φ g₀ ∧
      ∀ γ : ExtOrd, γ ≤ φ → γ ≤ ofOrd reqs[i.val].value →
        min φ γ = min (ofOrd reqs[i.val].value) γ := by
  refine ⟨fun h => hφ ((D.readback_at_donor_cap hblocks φ g₀ hg₀).mp h), ?_⟩
  intro γ h1 h2
  rw [min_eq_right h1, min_eq_right h2]

/-! ## Bottom cap on a proper old sub-index -/

/-- **The bottom-cap criterion for prescribed data on a proper old sub-index**: a lawful
section `p` of a proper old sub-index and a fixed fresh label extend to a simultaneous section
iff some lawful old completion of `p` satisfies the criterion. -/
theorem bottomCap_prescribed_iff (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell)
    {CI : Finset (Fin C.m) × ℕ} (hle : GradedLe CI (C.p₀.scheme.scheme.cell D.cell))
    (p : C.p₀.scheme.scheme.below CI → ExtOrd) (φ : ExtOrd) :
    (∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ d : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      D.SimultaneousSection p' φ g₀) ↔
    ∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ d : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      min φ (p' D.owner) = D.sectionFresh p' := by
  constructor
  · rintro ⟨p', hp', hres, hs⟩
    exact ⟨p', hp', hres, (D.simultaneous_iff p' hp' φ g₀ hg₀).mp hs⟩
  · rintro ⟨p', hp', hres, hs⟩
    exact ⟨p', hp', hres, (D.simultaneous_iff p' hp' φ g₀ hg₀).mpr hs⟩

/-! ## The constrained old completion -/

/-- Under a cap strictly above `q`'s donor value, agreement with `q` under the cap pins the
donor value and the capped representative value, hence the forced reading. -/
theorem sectionFresh_eq_of_agree {p q : D.Old → ExtOrd} {γ : ExtOrd}
    (hlt : q D.owner < γ) (hagree : ∀ d, min (p d) γ = min (q d) γ) :
    p D.owner = q D.owner ∧ D.sectionFresh p = D.sectionFresh q := by
  have ho : p D.owner = q D.owner := by
    have h := hagree D.owner
    rw [min_eq_left hlt.le] at h
    rcases le_or_gt (p D.owner) γ with hp | hp
    · rw [min_eq_left hp] at h; exact h
    · rw [min_eq_right hp.le] at h
      exact absurd hlt (not_lt.mpr h.le)
  refine ⟨ho, ?_⟩
  have hoγ : p D.owner ≤ γ := ho ▸ hlt.le
  unfold sectionFresh
  congr 1
  calc min (p D.rep) (p D.owner) = min (min (p D.rep) γ) (p D.owner) := by
        rw [min_assoc, min_eq_right hoγ]
    _ = min (min (q D.rep) γ) (p D.owner) := by rw [hagree D.rep]
    _ = min (q D.rep) (p D.owner) := by rw [min_assoc, min_eq_right hoγ]
    _ = min (q D.rep) (q D.owner) := by rw [ho]

/-- **The constrained old completion (sufficient)**: if a lawful old ambient `q` satisfies the
criterion with the fixed fresh label, and a lawful section of a proper old sub-index agrees
with `q` under a cap self-visible at the donor's grade and strictly above `q`'s donor value,
then the receiver's own positive-cap bountifulness completes it, agreeing with `q` under the
cap, and the completion carries the literal fresh label.  The rows are frozen. -/
theorem constrained_completion (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell)
    {CI : Finset (Fin C.m) × ℕ} (hCI : CI ∈ Plan.gradedPlan C.p₀.scheme.scheme.plan)
    (hle : GradedLe CI (C.p₀.scheme.scheme.cell D.cell)) (hne : CI ≠ C.p₀.scheme.scheme.cell D.cell)
    (p : C.p₀.scheme.scheme.below CI → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows CI p)
    (q : D.Old → ExtOrd)
    (hq : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) q)
    (φ : ExtOrd) (hqφ : min φ (q D.owner) = D.sectionFresh q)
    {γ : ExtOrd} (hγ : SelfVis (C.p₀.scheme.scheme.grade D.cell) γ) (hlt : q D.owner < γ)
    (hagree : ∀ d : C.p₀.scheme.scheme.below CI,
      min (q (CellScheme.below.mono hle d)) γ = min (p d) γ) :
    ∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ d : D.Old, min (p' d) γ = min (q d) γ) ∧
      (∀ d : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      D.SimultaneousSection p' φ g₀ := by
  obtain ⟨p', hp', hagree', hres⟩ := C.p₀.scheme.bountiful CI _ hCI
    (C.p₀.scheme.scheme.cell_mem D.cell) hle hne p q γ hp hq hγ hagree
  obtain ⟨ho, hsf⟩ := D.sectionFresh_eq_of_agree hlt hagree'
  refine ⟨p', hp', hagree', hres, (D.simultaneous_iff p' hp' φ g₀ hg₀).mpr ?_⟩
  rw [ho, hsf]
  exact hqφ

/-! ## Against an arbitrary lawful ambient at the original cap -/

/-- **The positive-cap criterion for prescribed data**: given an ambient `(qo, F)` of the
carrier, a cap `γ`, and prescribed data on a proper old sub-index with a fixed fresh label
agreeing with the ambient under `γ`, a lawful completion agreeing with the ambient under `γ`
and carrying the literal fresh label exists iff some lawful old completion agreeing with `qo`
under `γ` satisfies the criterion. -/
theorem positiveCap_prescribed_iff (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell)
    {CI : Finset (Fin C.m) × ℕ} (hle : GradedLe CI (C.p₀.scheme.scheme.cell D.cell))
    (p : C.p₀.scheme.scheme.below CI → ExtOrd) (φ : ExtOrd) (qo : D.Old → ExtOrd)
    (γ : ExtOrd) :
    (∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ d : D.Old, min (p' d) γ = min (qo d) γ) ∧
      (∀ d : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      D.SimultaneousSection p' φ g₀) ↔
    ∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ d : D.Old, min (p' d) γ = min (qo d) γ) ∧
      (∀ d : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      min φ (p' D.owner) = D.sectionFresh p' := by
  constructor
  · rintro ⟨p', hp', ha, hres, hs⟩
    exact ⟨p', hp', ha, hres, (D.simultaneous_iff p' hp' φ g₀ hg₀).mp hs⟩
  · rintro ⟨p', hp', ha, hres, hs⟩
    exact ⟨p', hp', ha, hres, (D.simultaneous_iff p' hp' φ g₀ hg₀).mpr hs⟩

/-- **Positive-cap completion with a literal fresh label (sufficient)**: for an ambient
`(qo, F)` that is a faithful capped target with lawful old part, a cap self-visible at the
donor's grade and strictly above the ambient's donor value, and prescribed data agreeing with
the ambient under the cap on the old sub-index and at the fresh cell, a lawful completion
agreeing with the ambient under the cap and carrying the literal fresh label exists. -/
theorem positiveCap_constrained_completion (g₀ : ℕ)
    (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell)
    {CI : Finset (Fin C.m) × ℕ} (hCI : CI ∈ Plan.gradedPlan C.p₀.scheme.scheme.plan)
    (hle : GradedLe CI (C.p₀.scheme.scheme.cell D.cell)) (hne : CI ≠ C.p₀.scheme.scheme.cell D.cell)
    (p : C.p₀.scheme.scheme.below CI → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows CI p)
    (qo : D.Old → ExtOrd)
    (hqo : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) qo)
    (F : ExtOrd) (hamb : D.SimultaneousSection qo F g₀)
    {γ : ExtOrd} (hγ : SelfVis (C.p₀.scheme.scheme.grade D.cell) γ) (hlt : qo D.owner < γ)
    (hagree : ∀ d : C.p₀.scheme.scheme.below CI,
      min (qo (CellScheme.below.mono hle d)) γ = min (p d) γ)
    (φ : ExtOrd) (hφ : min F γ = min φ γ) :
    ∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ d : D.Old, min (p' d) γ = min (qo d) γ) ∧
      (∀ d : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      D.SimultaneousSection p' φ g₀ := by
  have hF := (D.simultaneous_iff qo hqo F g₀ hg₀).mp hamb
  have hqφ : min φ (qo D.owner) = D.sectionFresh qo := by
    rw [← hF]
    calc min φ (qo D.owner) = min (min φ γ) (qo D.owner) := by
          rw [min_assoc, min_eq_right hlt.le]
      _ = min (min F γ) (qo D.owner) := by rw [hφ]
      _ = min F (qo D.owner) := by rw [min_assoc, min_eq_right hlt.le]
  exact D.constrained_completion g₀ hg₀ hCI hle hne p hp qo hqo φ hqφ hγ hlt hagree

end MixedDonor

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.LowCapCompletion
section _Consolidated_005

/-! # The low-cap case: completing under a cap at most the ambient's donor value

The reviewer's task (2026-09-15): in the unresolved low-cap case, construct an old completion
satisfying the exact equation
`min (fresh label) (completed donor value) = sectionFresh (completed old labels)` while
retaining the prescribed fresh label and the ambient caps — or exhibit lawful inputs for which
none exists.  A failure concerns this donor construction, not every possible extension.

**Below the cap: resolved positively** (`lowCap_completion_of_lt`).  If the prescribed fresh
label is strictly below the cap, then *every* completion supplied by the receiver's own
positive-cap bountifulness satisfies the equation.  Agreement with the ambient under the cap
pins the fresh label to the ambient's, which is the ambient's forced reading, and the forced
reading of the completion agrees with the ambient's under the cap; since both sit strictly
below the cap they are equal, and the completion's donor value is at least the cap.  The rows
are frozen and no whole-ambient completion is assumed.

**Above the cap: an ambient-independent obstruction** (`owner_ge_of_unique`,
`lowCap_obstruction`).  With the donor unique at its index and the representative inside the
prescribed sub-index, every lawful completion reads the donor at least as high as every
prescribed same-grade cell (availability).  If some prescribed same-grade cell is read
strictly above both the prescribed representative value and its replacement at the requested
offset, and the prescribed fresh label is at least that cell, then **no lawful completion
satisfies the equation**, whatever the ambient and cap: the capped representative value is
the prescribed one, so the forced reading is its replacement, while the fresh label capped at
the completed donor value is at least the dominating cell.  These inputs are lawful whenever
such a section of the sub-index exists; cap-agreement with any ambient is untouched by the
three inequalities, since they concern values above any cap at most the representative's
replacement.  Whether a given receiver carries such a section is not decided here.

So under a low cap the exact equation is decidable on the prescribed data only through the
completed donor value, which agreement with the ambient does not control; the fresh label
below the cap is the case it does control.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

private theorem min_min_right_distrib' (a b γ : ExtOrd) :
    min (min a b) γ = min (min a γ) (min b γ) := by
  rcases le_total a b with h | h
  · rw [min_eq_left h, min_eq_left (min_le_min_right γ h)]
  · rw [min_eq_right h, min_eq_right (min_le_min_right γ h)]

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs} {i : Fin reqs.length}

namespace MixedDonor

variable (D : C.MixedDonor i)

/-- **Below the cap, every bountiful completion satisfies the equation**: for an ambient
`(qo, F)` that is a faithful capped target with lawful old part, a cap self-visible at the
donor's grade and at most the ambient's donor value, prescribed data on a proper old sub-index
agreeing with the ambient under the cap, and a prescribed fresh label strictly below the cap,
the receiver's own positive-cap bountifulness yields a lawful completion agreeing with the
ambient under the cap and carrying the literal fresh label. -/
theorem lowCap_completion_of_lt (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell)
    {CI : Finset (Fin C.m) × ℕ} (hCI : CI ∈ Plan.gradedPlan C.p₀.scheme.scheme.plan)
    (hle : GradedLe CI (C.p₀.scheme.scheme.cell D.cell)) (hne : CI ≠ C.p₀.scheme.scheme.cell D.cell)
    (p : C.p₀.scheme.scheme.below CI → ExtOrd)
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows CI p)
    (qo : D.Old → ExtOrd)
    (hqo : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) qo)
    (F : ExtOrd) (hamb : D.SimultaneousSection qo F g₀)
    {γ : ExtOrd} (hγ : SelfVis (C.p₀.scheme.scheme.grade D.cell) γ) (hlow : γ ≤ qo D.owner)
    (hagree : ∀ d : C.p₀.scheme.scheme.below CI,
      min (qo (CellScheme.below.mono hle d)) γ = min (p d) γ)
    (φ : ExtOrd) (hφ : min F γ = min φ γ) (hφlt : φ < γ) :
    ∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ d : D.Old, min (p' d) γ = min (qo d) γ) ∧
      (∀ d : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      D.SimultaneousSection p' φ g₀ := by
  obtain ⟨p', hp', hagree', hres⟩ := C.p₀.scheme.bountiful CI _ hCI
    (C.p₀.scheme.scheme.cell_mem D.cell) hle hne p qo γ hp hqo hγ hagree
  refine ⟨p', hp', hagree', hres, (D.simultaneous_iff p' hp' φ g₀ hg₀).mpr ?_⟩
  -- the ambient's fresh reading is the prescribed label
  have hF : F = φ := by
    rw [min_eq_left hφlt.le] at hφ
    rcases le_or_gt F γ with h | h
    · rwa [min_eq_left h] at hφ
    · rw [min_eq_right h.le] at hφ
      exact absurd hφlt (not_lt.mpr hφ.le)
  -- hence the ambient's forced reading is the prescribed label
  have hsq : D.sectionFresh qo = φ := by
    have h := (D.simultaneous_iff qo hqo F g₀ hg₀).mp hamb
    rw [hF, min_eq_left (hφlt.le.trans hlow)] at h
    exact h.symm
  -- the completion's forced reading agrees with the ambient's under the cap
  have hy : min (min (p' D.rep) (p' D.owner)) γ =
      min (min (qo D.rep) (qo D.owner)) γ := by
    rw [min_min_right_distrib', hagree' D.rep, hagree' D.owner, ← min_min_right_distrib']
  have hR : min (D.sectionFresh p') γ = min (D.sectionFresh qo) γ :=
    min_extVisibilityReplace_eq hγ hy
  rw [hsq, min_eq_left hφlt.le] at hR
  have hsp : D.sectionFresh p' = φ := by
    rcases le_or_gt (D.sectionFresh p') γ with h | h
    · rwa [min_eq_left h] at hR
    · rw [min_eq_right h.le] at hR
      exact absurd hφlt (not_lt.mpr hR.le)
  -- the completion's donor value is at least the cap
  have ho : γ ≤ p' D.owner := by
    have h := hagree' D.owner
    rw [min_eq_right hlow] at h
    exact min_eq_right_iff.mp h
  rw [hsp, min_eq_left (hφlt.le.trans ho)]

/-- **A unique donor is read at least as high as every same-grade cell of a prescribed
sub-index** by every lawful completion (availability). -/
theorem owner_ge_of_unique {CI : Finset (Fin C.m) × ℕ}
    (hle : GradedLe CI (C.p₀.scheme.scheme.cell D.cell))
    (huniq : ∀ w : D.Old, C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell D.cell →
      w.1 = D.cell)
    (d : C.p₀.scheme.scheme.below CI)
    (hd : C.p₀.scheme.scheme.grade d.1 = C.p₀.scheme.scheme.grade D.cell)
    (p' : D.Old → ExtOrd)
    (hp' : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p') :
    p' (CellScheme.below.mono hle d) ≤ p' D.owner := by
  obtain ⟨Xi, hXi, hle'⟩ := hp'.availability (CellScheme.below.mono hle d) D.owner
    (d.2.trans hle).1 hd
  have hXi' : Xi = D.owner := Subtype.ext (huniq Xi hXi)
  rwa [hXi'] at hle'

/-- **Above the cap: inputs for which no completion exists.**  With the donor unique at its
index and the representative inside the prescribed sub-index, if a prescribed same-grade cell
is read strictly above both the prescribed representative value and its replacement at the
requested offset, and the prescribed fresh label is at least that cell, then no lawful
completion of the prescribed face forms a simultaneous section with that fresh label —
whatever the ambient and the cap. -/
theorem lowCap_obstruction (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell)
    {CI : Finset (Fin C.m) × ℕ} (hle : GradedLe CI (C.p₀.scheme.scheme.cell D.cell))
    (huniq : ∀ w : D.Old, C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell D.cell →
      w.1 = D.cell)
    (hrep : GradedLe (C.p₀.scheme.scheme.cell (C.repBase reqs[i.val].block)) CI)
    (d : C.p₀.scheme.scheme.below CI)
    (hd : C.p₀.scheme.scheme.grade d.1 = C.p₀.scheme.scheme.grade D.cell)
    (p : C.p₀.scheme.scheme.below CI → ExtOrd) (φ : ExtOrd)
    (h1 : p ⟨C.repBase reqs[i.val].block, hrep⟩ < p d)
    (h2 : extVisibilityReplace (p ⟨C.repBase reqs[i.val].block, hrep⟩)
      (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset < p d)
    (h3 : p d ≤ φ) :
    ¬ ∃ p' : D.Old → ExtOrd,
      RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell) p' ∧
      (∀ e : C.p₀.scheme.scheme.below CI, p' (CellScheme.below.mono hle e) = p e) ∧
      D.SimultaneousSection p' φ g₀ := by
  rintro ⟨p', hp', hres, hs⟩
  have hcrit := (D.simultaneous_iff p' hp' φ g₀ hg₀).mp hs
  -- the completed representative value is the prescribed one
  have hrep' : p' D.rep = p ⟨C.repBase reqs[i.val].block, hrep⟩ := by
    have h := hres ⟨C.repBase reqs[i.val].block, hrep⟩
    rwa [show CellScheme.below.mono hle ⟨C.repBase reqs[i.val].block, hrep⟩ = D.rep from
      Subtype.ext rfl] at h
  -- the completed donor value dominates the prescribed cell
  have hod : p d ≤ p' D.owner := by
    have h := D.owner_ge_of_unique hle huniq d hd p' hp'
    rwa [hres d] at h
  have hlt : p' D.rep < p' D.owner := by rw [hrep']; exact h1.trans_le hod
  unfold sectionFresh at hcrit
  rw [min_eq_left hlt.le, hrep'] at hcrit
  have hge : p d ≤ min φ (p' D.owner) := le_min h3 hod
  rw [hcrit] at hge
  exact absurd h2 (not_lt.mpr hge)

end MixedDonor

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.ObstructionInstance
section _Consolidated_006

/-! # The high-fresh obstruction on an actual legal finite type

The reviewer's task (2026-09-16): test the remaining obstruction concretely — an actual legal
finite type satisfying the three inequalities of `lowCap_obstruction`, keeping realization
inside an intended receiver as a separate obligation; conclude neither that every high fresh
prescription fails nor that the general extension problem is refuted.

**The scheme-level donor construction.**  `lowCap_obstruction` is stated for a mixed donor of a
reference context, which carries a realization.  The construction it concerns needs only a
scheme with semantics, a donor cell `o`, a representative `r` below it and an offset:
`donorSource` (the donor's row plus the replacement of its reading of `r`) and `DonorSection`
(a faithful capped target with prescribed old labels and a fixed fresh label).  For a mixed
donor these are definitionally its `mixedSource` and `SimultaneousSection`
(`MixedDonor.mixedSource_eq_donorSource`).  The readback equation (`donorSection_capped`) and
the obstruction (`donorSection_obstruction`) are proved at this level with the same proofs.

**The instance.**  The repaired coupled domain `semSchemeR` (four points, unconditional) with
the mixed display `display κ κ'` (a respecting labelling for every `γ₀ ≤ κ ≤ κ'` self-visible at
grade three; extended by bottom it is the stage type `MixedReferenceCofaces.extension`) has:

* the donor `U_S` at `(univ, 2)`, the unique cell there (`eq_U_S_of_cell`);
* the prescribed sub-index `({0,1,2}, 2)`, the index of `s₀old`, a proper sub-index of the
  donor's, whose display value is `κ`;
* a representative `r` at `({1}, 1)` inside it (completeness), a proper cell, whose display
  value is `v₀ = ω + 1`: block `ω`, offset `1 < 2`, so it is a lawful representative at the
  donor's grade for every requested offset at most `2`;
* the inequalities `v₀ < κ` and `extVisibilityReplace v₀ 2 off < κ` for every offset
  `off ≤ 2`, since both sides are below `γ₀ = ω + 4 ≤ κ`.

Hence for every fresh label `φ ≥ κ` — in particular the display's own high value `κ'` or `⊤` —
**no lawful completion of the display's restriction to `({0,1,2}, 2)` forms a donor section
with the literal fresh label `φ`** (`concrete_obstruction`).  The prescribed section is the
restriction of a respecting labelling, hence lawful; the donor and representative satisfy the
mixed-donor data (`v₀ ≤ κ'` for the cap requirement).

**What this does and does not show.**  It exhibits actual lawful inputs — a legal finite type,
a lawful section of an actual sub-index, a lawful representative, a fixed fresh label above the
cap — for which the one-donor construction at `U_S` admits no completion.  It concerns this
donor row: the display's own value at the fresh cell, and any other extension of the domain,
are not addressed.  Realization of `semSchemeR` inside an intended receiver, and the reference
context that would make `U_S` a `MixedDonor` there, remain separate obligations.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

/-! ## The donor construction at scheme level -/

section Generic

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} (sem : Semantics D)

/-- **The donor row with a fresh reading**: the donor's row on its lower domain, and at the
fresh cell the replacement at the donor's grade of its reading of the representative. -/
noncomputable def donorSource (o : Cell D) (r : D.below (D.cell o)) (off : ℕ) :
    D.below (D.cell o) ⊕ Unit → ExtOrd :=
  Sum.elim (sem.E o) (fun _ => extVisibilityReplace (sem.E o r) (D.grade o) off)

/-- **A donor section**: prescribed old labels `p` and a fixed fresh label `φ` as a faithful
capped target of the donor row, the fresh cell at grade `g₀`. -/
def DonorSection (o : Cell D) (r : D.below (D.cell o)) (off g₀ : ℕ)
    (p : D.below (D.cell o) → ExtOrd) (φ : ExtOrd) : Prop :=
  TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
    (donorSource sem o r off)
    (fun x => min (Sum.elim p (fun _ => φ) x) (p ⟨o, GradedLe.refl _⟩))

variable {sem}

/-- **The readback equation**: a donor section reads the fresh cell, capped at the donor, as
the replacement of its capped value at the representative. -/
theorem donorSection_capped {o : Cell D} {r : D.below (D.cell o)} {off g₀ : ℕ}
    (hoff : off ≤ D.grade o) (hg₀ : g₀ ≤ D.grade o) {p : D.below (D.cell o) → ExtOrd}
    {φ : ExtOrd} (hvis : SelfVis (D.grade o) (p ⟨o, GradedLe.refl _⟩))
    (h : DonorSection sem o r off g₀ p φ) :
    min φ (p ⟨o, GradedLe.refl _⟩) =
      extVisibilityReplace (min (p r) (p ⟨o, GradedLe.refl _⟩)) (D.grade o) off := by
  have hmax : ∀ x : D.below (D.cell o) ⊕ Unit,
      Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ : Unit => g₀) x ≤
        D.grade o := by
    intro x
    rcases x with d | u
    · exact d.2.2
    · exact hg₀
  obtain ⟨τ, hτ, -, hread⟩ : ∃ τ : ExtOrd → ExtOrd, Witness (gTop (D.grade o)) τ ∧
      (∀ x, τ x ≤ p ⟨o, GradedLe.refl _⟩) ∧
      ∀ d, τ (donorSource sem o r off d) =
        min (Sum.elim p (fun _ => φ) d) (p ⟨o, GradedLe.refl _⟩) :=
    exists_bounded_exact_capped_witness (p := Sum.elim p (fun _ => φ))
      (c := Sum.inl ⟨o, GradedLe.refl _⟩) hmax hvis (by unfold DonorSection at h; exact h)
  have hnew := hread (Sum.inr ())
  have href := hread (Sum.inl r)
  change τ (extVisibilityReplace (sem.E o r) (D.grade o) off) = min φ _ at hnew
  change τ (sem.E o r) = min (p r) _ at href
  rw [hτ.clause5 _ (D.grade o) (by rw [gTop_of_le le_rfl]; exact le_top) _ hoff, href] at hnew
  exact hnew.symm

/-- **The obstruction at scheme level**: with the donor unique at its index and the
representative inside a prescribed sub-index, a prescribed same-grade cell read strictly above
the prescribed representative value and its replacement, with the fresh label at least that
cell, admits no lawful completion forming a donor section. -/
theorem donorSection_obstruction {o : Cell D} {r : D.below (D.cell o)} {off g₀ : ℕ}
    (hoff : off ≤ D.grade o) (hg₀ : g₀ ≤ D.grade o)
    {CI : Finset ι × ℕ} (hle : GradedLe CI (D.cell o))
    (huniq : ∀ w : D.below (D.cell o), D.cell w.1 = D.cell o → w.1 = o)
    (hr : GradedLe (D.cell r.1) CI) (d : D.below CI) (hd : D.grade d.1 = D.grade o)
    (p : D.below CI → ExtOrd) (φ : ExtOrd)
    (h1 : p ⟨r.1, hr⟩ < p d)
    (h2 : extVisibilityReplace (p ⟨r.1, hr⟩) (D.grade o) off < p d) (h3 : p d ≤ φ) :
    ¬ ∃ p' : D.below (D.cell o) → ExtOrd, RespectsSemanticsBelow sem (D.cell o) p' ∧
      (∀ e : D.below CI, p' (CellScheme.below.mono hle e) = p e) ∧
      DonorSection sem o r off g₀ p' φ := by
  rintro ⟨p', hp', hres, hs⟩
  have hcrit := donorSection_capped hoff hg₀ (hp'.orderly ⟨o, GradedLe.refl _⟩).symm hs
  have hrep' : p' r = p ⟨r.1, hr⟩ := by
    have h := hres ⟨r.1, hr⟩
    rwa [show CellScheme.below.mono hle ⟨r.1, hr⟩ = r from Subtype.ext rfl] at h
  have hod : p d ≤ p' ⟨o, GradedLe.refl _⟩ := by
    obtain ⟨Xi, hXi, hle'⟩ := hp'.availability (CellScheme.below.mono hle d)
      ⟨o, GradedLe.refl _⟩ (d.2.trans hle).1 hd
    have hXi' : Xi = ⟨o, GradedLe.refl _⟩ := Subtype.ext (huniq Xi hXi)
    rw [hXi', hres d] at hle'
    exact hle'
  have hlt : p' r < p' ⟨o, GradedLe.refl _⟩ := by rw [hrep']; exact h1.trans_le hod
  rw [min_eq_left hlt.le, hrep'] at hcrit
  have hge : p d ≤ min φ (p' ⟨o, GradedLe.refl _⟩) := le_min h3 hod
  rw [hcrit] at hge
  exact absurd h2 (not_lt.mpr hge)

end Generic

/-- A mixed donor's row is the scheme-level donor row. -/
theorem ReferenceContext.MixedDonor.mixedSource_eq_donorSource {M : Type*} {α : LimitStage}
    {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M} {reqs : List BlockRequest}
    {C : ReferenceContext R t reqs} {i : Fin reqs.length} (D : C.MixedDonor i) :
    D.mixedSource = donorSource C.p₀.scheme.rows D.cell D.rep reqs[i.val].offset :=
  rfl

/-! ## The instance on the repaired coupled domain -/

namespace ObstructionInstance

open MixedReferenceEntailment

/-- The prescribed sub-index: the index of `s₀old`, a proper sub-index of the donor's. -/
theorem s₀old_ne_U_S : D₂.cell s₀old ≠ D₂.cell U_S := by
  intro h
  have hs : D₂.scope s₀old = Finset.univ := (congrArg Prod.fst (h.trans cell_U_S))
  rw [scope_s₀old] at hs
  exact absurd (hs ▸ Finset.mem_univ (3 : Fin 4)) (by decide)

/-- The donor is unique at its index. -/
theorem U_S_unique (w : D₂.below (D₂.cell U_S)) (hw : D₂.cell w.1 = D₂.cell U_S) : w.1 = U_S :=
  eq_U_S_of_cell (hw.trans cell_U_S)

/-- A representative at `({1}, 1)` exists (completeness). -/
theorem exists_rep : ∃ x : Cell D₂, D₂.cell x = ({1}, 1) := by
  apply D₂_complete
  refine Plan.mem_gradedPlan.mpr ⟨?_, Nat.one_pos, by simp⟩
  rw [D₂_plan]
  decide

/-- The representative lies inside the prescribed sub-index. -/
theorem rep_below_s₀old {x : Cell D₂} (hx : D₂.cell x = ({1}, 1)) :
    GradedLe (D₂.cell x) (D₂.cell s₀old) := by
  rw [hx]
  refine ⟨?_, ?_⟩
  · change ({1} : Finset (Fin 4)) ⊆ D₂.scope s₀old
    rw [scope_s₀old]; decide
  · change 1 ≤ D₂.grade s₀old
    rw [grade_s₀old]; decide

/-- The display reads the prescribed grade-two cell as `κ`. -/
theorem display_s₀old (κ κ' : ExtOrd) (hle : κ ≤ κ') :
    display κ κ' ⟨s₀old, mems₀old₃⟩ = κ := by
  rw [(shape κ κ' hle).at_s₀old, min_eq_left hle]

/-- The display reads the representative as `v₀`. -/
theorem display_rep (κ κ' : ExtOrd) (hle : κ ≤ κ') {x : Cell D₂} (hx : D₂.cell x = ({1}, 1))
    (hmem : GradedLe (D₂.cell x) (Finset.univ, 3)) : display κ κ' ⟨x, hmem⟩ = v₀ := by
  rw [(shape κ κ' hle).at_proper ⟨x, hmem⟩ (isProper_of_cell_singleton x 1 hx)]
  have hg : D₂.grade x = 1 := congrArg Prod.snd hx
  rw [hg]
  exact ite_eq_right (by decide)

/-- `v₀ < κ` for every `κ ≥ γ₀`. -/
theorem v₀_lt_of_cap {κ : ExtOrd} (hκ : γ₀ ≤ κ) : v₀ < κ := by
  refine lt_of_lt_of_le ?_ hκ
  unfold v₀ γ₀
  rw [ofOrd_lt_ofOrd]
  exact add_lt_add_right (Nat.cast_lt.mpr (by decide : 1 < 4)) _

/-- The replacement of `v₀` at grade two with any offset at most two is below every `κ ≥ γ₀`. -/
theorem replace_v₀_lt_of_cap {κ : ExtOrd} (hκ : γ₀ ≤ κ) {off : ℕ} (hoff : off ≤ 2) :
    extVisibilityReplace v₀ 2 off < κ := by
  refine lt_of_lt_of_le ?_ hκ
  unfold v₀ γ₀
  rw [extVisibilityReplace_rep (limitPart_omega0_mul _) (by decide : 1 < 2), ofOrd_lt_ofOrd]
  exact add_lt_add_right (Nat.cast_lt.mpr (by omega : off < 4)) _

/-- The display's cap requirement at the donor: `v₀ ≤ κ'`. -/
theorem v₀_le_donor {κ κ' : ExtOrd} (hκ : γ₀ ≤ κ) (hle : κ ≤ κ') : v₀ ≤ κ' :=
  ((v₀_lt_of_cap hκ).le).trans hle

/-- **The obstruction on an actual legal finite type.**  On the repaired coupled domain with the
mixed display, for the donor `U_S`, a representative at `({1}, 1)`, any requested offset at most
two, any fresh grade at most two, and any fresh label at least `κ`: the display's restriction
to `({0,1,2}, 2)` is a lawful section, and no lawful completion of it forms a donor section
with that fresh label. -/
theorem concrete_obstruction {κ κ' : ExtOrd} (hκ : γ₀ ≤ κ) (hle : κ ≤ κ')
    (hvκ : SelfVis 3 κ) (hvκ' : SelfVis 3 κ') {off : ℕ} (hoff : off ≤ 2) {g₀ : ℕ} (hg₀ : g₀ ≤ 2)
    {φ : ExtOrd} (hφ : κ ≤ φ) :
    ∃ r : D₂.below (D₂.cell U_S), D₂.cell r.1 = ({1}, 1) ∧
      RespectsSemanticsBelow rowsR (D₂.cell s₀old)
        (fun e => display κ κ' (CellScheme.below.mono mems₀old₃ e)) ∧
      ¬ ∃ p' : D₂.below (D₂.cell U_S) → ExtOrd,
        RespectsSemanticsBelow rowsR (D₂.cell U_S) p' ∧
        (∀ e : D₂.below (D₂.cell s₀old), p' (CellScheme.below.mono s₀old_below_U_S e) =
          display κ κ' (CellScheme.below.mono mems₀old₃ e)) ∧
        DonorSection rowsR U_S r off g₀ p' φ := by
  obtain ⟨x, hx⟩ := exists_rep
  have hxU : GradedLe (D₂.cell x) (D₂.cell U_S) := (rep_below_s₀old hx).trans s₀old_below_U_S
  refine ⟨⟨x, hxU⟩, hx, (display_respects hκ hle hvκ hvκ').mono mems₀old₃, ?_⟩
  have hK : D₂.grade U_S = 2 := congrArg Prod.snd cell_U_S
  have hoff' : off ≤ D₂.grade U_S := by rw [hK]; exact hoff
  have hg₀' : g₀ ≤ D₂.grade U_S := by rw [hK]; exact hg₀
  refine donorSection_obstruction hoff' hg₀' s₀old_below_U_S U_S_unique (rep_below_s₀old hx)
    ⟨s₀old, GradedLe.refl _⟩ (by rw [grade_s₀old, hK]) _ φ ?_ ?_ ?_
  · change display κ κ' ⟨x, _⟩ < display κ κ' ⟨s₀old, _⟩
    rw [display_rep κ κ' hle hx, display_s₀old κ κ' hle]
    exact v₀_lt_of_cap hκ
  · change extVisibilityReplace (display κ κ' ⟨x, _⟩) (D₂.grade U_S) off <
      display κ κ' ⟨s₀old, _⟩
    rw [display_rep κ κ' hle hx, display_s₀old κ κ' hle, hK]
    exact replace_v₀_lt_of_cap hκ hoff
  · change display κ κ' ⟨s₀old, _⟩ ≤ φ
    rw [display_s₀old κ κ' hle]
    exact hφ

end ObstructionInstance

end VaughtConjecture.Knight

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.RefinedRowFamily
section _Consolidated_007

/-! # A family of refined rows with independent fresh sources

The reviewer's task (2026-09-16): freeze the obstruction instance as a regression test; on the
same old domain attempt a jointly consistent family of refined rows with independent fresh
sources, preserving every old row literally; construct sections for both the intended request
and the newly refuted prescription; test positive-cap lifting against arbitrary lawful
ambients; track reference readback separately, so that recovering section supply does not
silently discard the forcing needed for certificates.

**The spliced witness** (`spliceAt`, `witness_spliceAt`).  A witness below a block floor and a
self-visible constant from the floor on is again a witness: replacement never crosses a block
floor in either direction (`extVisibilityReplace_lt_floor`, `floor_le_extVisibilityReplace`),
and a self-visible constant is fixed by every replacement at a threshold at most its own.

**The refined row** (`topSource`).  The donor's row on its old lower domain — literally — and
at the fresh cell a block floor above every old source (`exists_block_above`: the sources are
finitely many codes).  The fresh source is independent of the representative.  Its faithful
capped targets read the fresh cell at least the donor (`topSource_fresh_ge`), and it serves
**every** fresh label at least its cap: for any lawful old face, any self-visible cap at most
the face's donor value, and any fresh label at least the cap (`topSource_transformsTo`; the
witness is the exact capped witness of the face spliced with the cap).

**The family** (`FamilySection`): two controllers at the mixed index over the same old lower
domain — the donor row with the representative-forced fresh source and the refined row with the
independent one — each transforming to the joint labelling capped at its own self-visible
label, with the old controller dominated at the index.  Both prescriptions have sections on the
same old domain, old rows literal: the intended request through the donor controller with the
refined controller mute (`family_intended`), and every fresh label at least the face's donor
value — the refuted prescriptions included — through the refined controller with the donor
controller mute (`family_top`).

**Positive caps** (`topSource_positiveCap`).  Against an arbitrary lawful ambient served by the
refined row, with a cap self-visible at the donor's grade and prescribed data agreeing with the
ambient under it, the old face completes by the receiver's own bountifulness and the refined
controller, labelled the smaller of the prescribed fresh label and the completed donor value,
agrees with the ambient under the cap and serves the literal fresh label.  No low/high split
is needed: the refined row imposes no equation.

**Readback, tracked separately.**  The refined row forces nothing: every fresh label at least
the cap is admitted (`topSource_transformsTo` itself).  The donor row forces the readback
equation at every self-visible cap at most the donor value (`donorSource_capped_at`): the fresh
label capped at the controller is the replacement of the capped representative value — the
forcing certificates need.  So the family recovers section supply exactly by letting sections
activate the refined controller, and forcing survives only in sections whose active controller
is the donor one.  The family itself does not select the controller; whether the intended
receiver's availability and bottom pattern can force that selection is the open question, not
answered here.

**Regression** (`ObstructionInstance.regression_family_intended`, `regression_family_top`).  On
the repaired coupled domain with the mixed display: the intended request `ω + off` is served
by the donor controller, and every fresh label at least the display's donor value `κ'` by the
refined controller.  The refuted prescriptions strictly between `κ` and `κ'` are not served by
either controller labelled at least `κ'` (the donor row by `concrete_obstruction`, the refined
row because the fresh source lies above sources read `κ'`); serving them needs a completion
whose donor value is at most the fresh label, which is again a constrained completion.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

/-! ## Block floors and replacement -/

/-- Replacement never crosses a block floor downward. -/
theorem extVisibilityReplace_lt_floor {μ : Ordinal.{0}} (hμ : limitPart μ = μ) {x : ExtOrd}
    (hx : x < ofOrd μ) (k i : ℕ) : extVisibilityReplace x k i < ofOrd μ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · rw [extVisibilityReplace_bot]; exact bot_lt_ofOrd _
  · exact absurd hx (not_lt.mpr le_top)
  · rw [extVisibilityReplace_ofOrd, ofOrd_lt_ofOrd]
    have hβ : β < μ := ofOrd_lt_ofOrd.mp hx
    unfold visibilityReplace
    split_ifs
    · unfold ordinalReplace
      have h1 : limitPart β < limitPart μ := by
        rw [hμ]; exact (limitPart_le β).trans_lt hβ
      have h2 := limitPart_add_omega0_le h1
      rw [hμ] at h2
      exact (add_lt_add_right (Ordinal.natCast_lt_omega0 i) _).trans_le h2
    · exact hβ

/-- Replacement never crosses a block floor upward. -/
theorem floor_le_extVisibilityReplace {μ : Ordinal.{0}} (hμ : limitPart μ = μ) {x : ExtOrd}
    (hx : ofOrd μ ≤ x) (k i : ℕ) : ofOrd μ ≤ extVisibilityReplace x k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · exact absurd hx (not_ofOrd_le_bot _)
  · rw [extVisibilityReplace_top]; exact le_top
  · rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
    have hβ : μ ≤ β := ofOrd_le_ofOrd.mp hx
    unfold visibilityReplace
    split_ifs
    · unfold ordinalReplace
      calc μ = limitPart μ := hμ.symm
        _ ≤ limitPart β := limitPart_mono hβ
        _ ≤ limitPart β + (i : Ordinal) := le_self_add
    · exact hβ

/-- A self-visible value is fixed by every replacement at a threshold at most its own. -/
theorem extVisibilityReplace_eq_of_selfVis {K k i : ℕ} {w : ExtOrd} (hw : SelfVis K w)
    (hk : k ≤ K) : extVisibilityReplace w k i = w := by
  rcases ExtOrd.cases w with rfl | rfl | ⟨c, rfl⟩
  · exact extVisibilityReplace_bot _ _
  · exact extVisibilityReplace_top _ _
  · exact extVisibilityReplace_of_le_finitePart (hk.trans (selfVis_ofOrd_iff.mp hw)) i

/-! ## The spliced witness -/

/-- A witness below a block floor, a constant from the floor on. -/
noncomputable def spliceAt (μ : Ordinal.{0}) (τ : ExtOrd → ExtOrd) (w x : ExtOrd) : ExtOrd :=
  if x < ofOrd μ then τ x else w

theorem spliceAt_of_lt {μ : Ordinal.{0}} {τ : ExtOrd → ExtOrd} {w x : ExtOrd}
    (hx : x < ofOrd μ) : spliceAt μ τ w x = τ x := by
  unfold spliceAt; exact ite_eq_left hx

theorem spliceAt_of_le {μ : Ordinal.{0}} {τ : ExtOrd → ExtOrd} {w x : ExtOrd}
    (hx : ofOrd μ ≤ x) : spliceAt μ τ w x = w := by
  unfold spliceAt; exact ite_eq_right (not_lt.mpr hx)

/-- **Splicing preserves witnesses**: a witness below a block floor and a self-visible constant
dominating it from the floor on is a witness, clause 5 included. -/
theorem witness_spliceAt {K : ℕ} {μ : Ordinal.{0}} (hμ : limitPart μ = μ)
    {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop K) τ) {w : ExtOrd} (hw : SelfVis K w)
    (hle : ∀ x, x < ofOrd μ → τ x ≤ w) : Witness (gTop K) (spliceAt μ τ w) where
  anti := hτ.anti
  vis := hτ.vis
  bot := by rw [spliceAt_of_lt (bot_lt_ofOrd μ)]; exact hτ.bot
  mono := by
    intro x y hxy
    by_cases hx : x < ofOrd μ
    · rw [spliceAt_of_lt hx]
      by_cases hy : y < ofOrd μ
      · rw [spliceAt_of_lt hy]; exact hτ.mono hxy
      · rw [spliceAt_of_le (not_lt.mp hy)]; exact hle x hx
    · have hx' := not_lt.mp hx
      rw [spliceAt_of_le hx', spliceAt_of_le (hx'.trans hxy)]
  clause5 := by
    intro α k hα i hi
    by_cases hx : α < ofOrd μ
    · rw [spliceAt_of_lt hx] at hα
      rw [spliceAt_of_lt hx, spliceAt_of_lt (extVisibilityReplace_lt_floor hμ hx k i)]
      exact hτ.clause5 α k hα i hi
    · have hx' := not_lt.mp hx
      rw [spliceAt_of_le hx'] at hα
      rw [spliceAt_of_le hx', spliceAt_of_le (floor_le_extVisibilityReplace hμ hx' k i)]
      by_cases hk : k ≤ K
      · exact (extVisibilityReplace_eq_of_selfVis hw hk).symm
      · rw [gTop_of_gt (not_le.mp hk)] at hα
        rw [le_bot_iff.mp hα, extVisibilityReplace_bot]

private theorem min_min_right_distrib'' (a b γ : ExtOrd) :
    min (min a b) γ = min (min a γ) (min b γ) := by
  rcases le_total a b with h | h
  · rw [min_eq_left h, min_eq_left (min_le_min_right γ h)]
  · rw [min_eq_right h, min_eq_right (min_le_min_right γ h)]

/-! ## The refined row -/

section Generic

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} (sem : Semantics D)

/-- **The refined row**: the donor's row on its old lower domain, literally, and at the fresh
cell of grade `g₀` the code `ω·b + g₀` in block `b`, independent of the representative.  (The
offset `g₀` is the source-legality repair: a block floor has finite part zero and is not orderly
at a positive fresh grade.) -/
noncomputable def topSource (o : Cell D) (b g₀ : ℕ) : D.below (D.cell o) ⊕ Unit → ExtOrd :=
  Sum.elim (sem.E o) (fun _ => ofOrd (Ordinal.omega0 * b + g₀))

/-- The refined row's fresh source is orderly at the fresh grade. -/
theorem topSource_fresh_selfVis (o : Cell D) (b g₀ : ℕ) :
    SelfVis g₀ (topSource sem o b g₀ (Sum.inr ())) := by
  change SelfVis g₀ (ofOrd (Ordinal.omega0 * b + g₀))
  rw [selfVis_ofOrd_iff, finitePart_mul_add]

/-- The refined row is coded at the donor's grade when its old part is and the fresh grade is at
most the donor's. -/
theorem topSource_coded (o : Cell D) (b : ℕ) {g₀ : ℕ} (hg₀ : g₀ ≤ D.grade o)
    (hc : ∀ d : D.below (D.cell o), IsCodedLabel (D.grade o) (sem.E o d)) :
    ∀ x, IsCodedLabel (D.grade o) (topSource sem o b g₀ x) := by
  intro x
  rcases x with d | u
  · exact hc d
  · exact Or.inr ⟨b, g₀, by omega, rfl⟩

/-- The fresh source lies above every old source once the block does. -/
theorem old_lt_topSource {o : Cell D} {b : ℕ}
    (hb : ∀ d : D.below (D.cell o), sem.E o d < ofOrd (Ordinal.omega0 * b)) (g₀ : ℕ)
    (d : D.below (D.cell o)) : sem.E o d < ofOrd (Ordinal.omega0 * b + g₀) :=
  (hb d).trans_le (ofOrd_le_ofOrd.mpr le_self_add)

/-- A block above every old source exists: the sources are finitely many codes. -/
theorem exists_block_above (o : Cell D)
    (hc : ∀ d : D.below (D.cell o), IsCodedLabel (D.grade o) (sem.E o d)) :
    ∃ b : ℕ, ∀ d : D.below (D.cell o), sem.E o d < ofOrd (Ordinal.omega0 * b) := by
  classical
  let _ := Fintype.ofFinite (D.below (D.cell o))
  have hblk : ∀ d : D.below (D.cell o), ∃ b : ℕ, sem.E o d < ofOrd (Ordinal.omega0 * b) := by
    intro d
    rcases hc d with h | ⟨i, j, -, h⟩
    · exact ⟨1, by rw [h]; exact bot_lt_ofOrd _⟩
    · refine ⟨i + 1, ?_⟩
      rw [h, ofOrd_lt_ofOrd, Nat.cast_succ, mul_add, mul_one]
      exact add_lt_add_right (Ordinal.natCast_lt_omega0 j) _
  choose f hf using hblk
  refine ⟨Finset.univ.sup f, fun d => (hf d).trans_le ?_⟩
  rw [ofOrd_le_ofOrd]
  exact (Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono.monotone
    (Nat.cast_le.mpr (Finset.le_sup (f := f) (Finset.mem_univ d)))

variable {sem}

/-- Any faithful capped target of the refined row reads the fresh cell at least the donor,
capped. -/
theorem topSource_fresh_ge {o : Cell D} {b : ℕ}
    (hb : ∀ d : D.below (D.cell o), sem.E o d < ofOrd (Ordinal.omega0 * b))
    {g₀ : ℕ} (hg₀ : g₀ ≤ D.grade o) {Q : D.below (D.cell o) ⊕ Unit → ExtOrd} {w : ExtOrd}
    (h : TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
      (topSource sem o b g₀) (fun x => min (Q x) w)) :
    min (Q (Sum.inl ⟨o, GradedLe.refl _⟩)) w ≤ min (Q (Sum.inr ())) w := by
  obtain ⟨g, σ, hanti, -, -, hmono, -, heq⟩ := h
  have h1 := heq (Sum.inl ⟨o, GradedLe.refl _⟩)
  have h2 := heq (Sum.inr ())
  change min (Q _) w = min (σ (sem.E o ⟨o, GradedLe.refl _⟩)) (g (D.grade o)) at h1
  change min (Q _) w = min (σ (ofOrd (Ordinal.omega0 * b + g₀))) (g g₀) at h2
  rw [h1, h2]
  have hg : g (D.grade o) ≤ g g₀ := by
    rcases eq_or_lt_of_le hg₀ with h | h
    · rw [h]
    · exact hanti _ _ h
  exact min_le_min (hmono (old_lt_topSource sem hb g₀ _).le) hg

/-- **The refined row serves every fresh label at least its cap**: for a lawful old face `p`, a
self-visible cap `w` at most `p`'s donor value, and a fresh label at least `w`, the refined row
transforms to `(p, φ)` capped at `w`.  Witness: the exact capped witness of `p` spliced with
`w` above the old sources. -/
theorem topSource_transformsTo {o : Cell D} {b : ℕ}
    (hb : ∀ d : D.below (D.cell o), sem.E o d < ofOrd (Ordinal.omega0 * b))
    (p : D.below (D.cell o) → ExtOrd) (hp : RespectsSemanticsBelow sem (D.cell o) p)
    {w : ExtOrd} (hw : SelfVis (D.grade o) w) (hwo : w ≤ p ⟨o, GradedLe.refl _⟩)
    {φ : ExtOrd} (hφ : w ≤ φ) (g₀ : ℕ) (hg₀ : g₀ ≤ D.grade o) :
    TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
      (topSource sem o b g₀) (fun x => min (Sum.elim p (fun _ => φ) x) w) := by
  have hKvis : SelfVis (D.grade o) (p ⟨o, GradedLe.refl _⟩) :=
    (hp.orderly ⟨o, GradedLe.refl _⟩).symm
  have hPo : min (p ⟨o, GradedLe.refl _⟩) w = w := min_eq_right hwo
  have hkey : ∀ y : ExtOrd, min (min y w) (min (p ⟨o, GradedLe.refl _⟩) w) = min y w := by
    intro y; rw [hPo, min_assoc, min_self]
  have hloc : TransformsTo (fun d : D.below (D.cell o) => D.grade d.1) (sem.E o)
      (fun d => min (min (p d) w) (min (p ⟨o, GradedLe.refl _⟩) w)) := by
    have h := (hp.locality ⟨o, GradedLe.refl _⟩).cap (K := D.grade o) (γ := w)
      (fun d => d.2.2) hw
    convert h using 1
    funext d
    rw [show CellScheme.below.incl (⟨o, GradedLe.refl _⟩ : D.below (D.cell o)) d = d from
      Subtype.ext rfl, hkey, min_assoc, hPo]
  obtain ⟨τ, hτ, hbound, hread⟩ : ∃ τ : ExtOrd → ExtOrd, Witness (gTop (D.grade o)) τ ∧
      (∀ x, τ x ≤ min (p ⟨o, GradedLe.refl _⟩) w) ∧
      ∀ d, τ (sem.E o d) = min (min (p d) w) (min (p ⟨o, GradedLe.refl _⟩) w) :=
    exists_bounded_exact_capped_witness (p := fun d => min (p d) w) (c := ⟨o, GradedLe.refl _⟩)
      (fun d => d.2.2) (selfVis_min hKvis hw) hloc
  have hμ : limitPart (Ordinal.omega0 * b) = Ordinal.omega0 * b := limitPart_omega0_mul _
  have hle : ∀ x, x < ofOrd (Ordinal.omega0 * b) → τ x ≤ w :=
    fun x _ => (hbound x).trans (min_le_right _ _)
  apply (witness_spliceAt hμ hτ hw hle).transformsTo
  intro x
  rcases x with d | u
  · change min (p d) w = min (spliceAt _ τ w (sem.E o d)) (gTop (D.grade o) (D.grade d.1))
    rw [gTop_of_le (show D.grade d.1 ≤ D.grade o from d.2.2), min_top_right,
      spliceAt_of_lt (hb d), hread d, hkey]
  · change min φ w = min (spliceAt _ τ w (ofOrd (Ordinal.omega0 * b + g₀))) (gTop (D.grade o) g₀)
    rw [gTop_of_le hg₀, min_top_right, spliceAt_of_le (ofOrd_le_ofOrd.mpr le_self_add),
      min_eq_right hφ]

/-! ## The forced readback of the donor row at a general cap -/

/-- **The donor row forces the readback equation at every self-visible cap at most the donor
value**: the fresh label capped at the controller is the replacement of the capped
representative value. -/
theorem donorSource_capped_at {o : Cell D} {r : D.below (D.cell o)} {off g₀ : ℕ}
    (hoff : off ≤ D.grade o) (hg₀ : g₀ ≤ D.grade o) (p : D.below (D.cell o) → ExtOrd)
    (hp : RespectsSemanticsBelow sem (D.cell o) p) {w : ExtOrd} (hw : SelfVis (D.grade o) w)
    (hwo : w ≤ p ⟨o, GradedLe.refl _⟩) {φ : ExtOrd}
    (h : TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
      (donorSource sem o r off) (fun x => min (Sum.elim p (fun _ => φ) x) w)) :
    min φ w = extVisibilityReplace (min (p r) w) (D.grade o) off := by
  have hKvis : SelfVis (D.grade o) (p ⟨o, GradedLe.refl _⟩) :=
    (hp.orderly ⟨o, GradedLe.refl _⟩).symm
  have hmax : ∀ x : D.below (D.cell o) ⊕ Unit,
      Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ : Unit => g₀) x ≤
        D.grade o := by
    intro x
    rcases x with d | u
    · exact d.2.2
    · exact hg₀
  have hPo : min (p ⟨o, GradedLe.refl _⟩) w = w := min_eq_right hwo
  have hkey : ∀ y : ExtOrd, min (min y w) (min (p ⟨o, GradedLe.refl _⟩) w) = min y w := by
    intro y; rw [hPo, min_assoc, min_self]
  obtain ⟨τ, hτ, -, hread⟩ : ∃ τ : ExtOrd → ExtOrd, Witness (gTop (D.grade o)) τ ∧
      (∀ x, τ x ≤ min (p ⟨o, GradedLe.refl _⟩) w) ∧
      ∀ d, τ (donorSource sem o r off d) =
        min (min (Sum.elim p (fun _ => φ) d) w) (min (p ⟨o, GradedLe.refl _⟩) w) :=
    exists_bounded_exact_capped_witness
      (p := fun x => min (Sum.elim p (fun _ => φ) x) w) (c := Sum.inl ⟨o, GradedLe.refl _⟩)
      hmax (selfVis_min hKvis hw) (by
        convert h using 1
        funext x
        change min (min (Sum.elim p (fun _ => φ) x) w) (min (p ⟨o, GradedLe.refl _⟩) w) =
          min (Sum.elim p (fun _ => φ) x) w
        exact hkey _)
  have hnew := hread (Sum.inr ())
  have href := hread (Sum.inl r)
  change τ (extVisibilityReplace (sem.E o r) (D.grade o) off) =
    min (min φ w) (min (p ⟨o, GradedLe.refl _⟩) w) at hnew
  change τ (sem.E o r) = min (min (p r) w) (min (p ⟨o, GradedLe.refl _⟩) w) at href
  rw [hkey] at hnew href
  rw [hτ.clause5 _ (D.grade o) (by rw [gTop_of_le le_rfl]; exact le_top) _ hoff, href] at hnew
  exact hnew.symm

/-- The donor row with the forced fresh label is a faithful capped target (the sufficiency
half of the readback equation, at the donor value). -/
theorem donorSource_forced {o : Cell D} {r : D.below (D.cell o)} {off g₀ : ℕ}
    (hoff : off ≤ D.grade o) (hg₀ : g₀ ≤ D.grade o) (p : D.below (D.cell o) → ExtOrd)
    (hp : RespectsSemanticsBelow sem (D.cell o) p) :
    TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
      (donorSource sem o r off)
      (fun x => min (Sum.elim p (fun _ => extVisibilityReplace
        (min (p r) (p ⟨o, GradedLe.refl _⟩)) (D.grade o) off) x) (p ⟨o, GradedLe.refl _⟩)) := by
  have hKvis : SelfVis (D.grade o) (p ⟨o, GradedLe.refl _⟩) :=
    (hp.orderly ⟨o, GradedLe.refl _⟩).symm
  have hloc : TransformsTo (fun d : D.below (D.cell o) => D.grade d.1) (sem.E o)
      (fun d => min (p d) (p ⟨o, GradedLe.refl _⟩)) := hp.locality ⟨o, GradedLe.refl _⟩
  obtain ⟨τ, hτ, -, hread⟩ : ∃ τ : ExtOrd → ExtOrd, Witness (gTop (D.grade o)) τ ∧
      (∀ x, τ x ≤ p ⟨o, GradedLe.refl _⟩) ∧
      ∀ d, τ (sem.E o d) = min (p d) (p ⟨o, GradedLe.refl _⟩) :=
    exists_bounded_exact_capped_witness (c := ⟨o, GradedLe.refl _⟩) (p := p)
      (fun d => d.2.2) hKvis hloc
  apply hτ.transformsTo
  intro x
  rcases x with d | u
  · change min (p d) (p ⟨o, GradedLe.refl _⟩) =
      min (τ (sem.E o d)) (gTop (D.grade o) (D.grade d.1))
    rw [gTop_of_le (show D.grade d.1 ≤ D.grade o from d.2.2), min_top_right, hread]
  · change min (extVisibilityReplace (min (p r) (p ⟨o, GradedLe.refl _⟩)) (D.grade o) off)
      (p ⟨o, GradedLe.refl _⟩) =
      min (τ (extVisibilityReplace (sem.E o r) (D.grade o) off)) (gTop (D.grade o) g₀)
    rw [gTop_of_le hg₀, min_top_right, hτ.clause5 _ _
      (by rw [gTop_of_le le_rfl]; exact le_top) _ hoff, hread]
    exact min_eq_left (extVisibilityReplace_le_of_le_selfVis hoff hKvis (min_le_right _ _))

/-! ## The family -/

variable (sem) in
/-- **A family section**: two controllers at the mixed index over the same old lower domain —
the donor row (representative-forced fresh source) labelled `wd` and the refined row
(independent fresh source in block `b`) labelled `wt` — each a faithful capped target of the
joint labelling `(p, φ)` at its own self-visible label, with the old controller dominated at
the index. -/
structure FamilySection (o : Cell D) (r : D.below (D.cell o)) (off b g₀ : ℕ)
    (p : D.below (D.cell o) → ExtOrd) (φ wd wt : ExtOrd) : Prop where
  /-- The donor controller's row. -/
  donor : TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
    (donorSource sem o r off) (fun x => min (Sum.elim p (fun _ => φ) x) wd)
  /-- The refined controller's row. -/
  top : TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
    (topSource sem o b g₀) (fun x => min (Sum.elim p (fun _ => φ) x) wt)
  /-- The donor controller's label is self-visible. -/
  donor_vis : SelfVis (D.grade o) wd
  /-- The refined controller's label is self-visible. -/
  top_vis : SelfVis (D.grade o) wt
  /-- The old controller is dominated at the mixed index. -/
  avail : p ⟨o, GradedLe.refl _⟩ ≤ max wd wt

/-- A mute controller: any row transforms to the bottom-capped labelling. -/
theorem transformsTo_min_bot {E : Type*} (grade : E → ℕ) (src q : E → ExtOrd) :
    TransformsTo grade src (fun x => min (q x) ⊥) := by
  have h := TransformsTo.to_bot (grade := grade) src
  convert h using 1
  funext x
  exact min_bot_right _

/-- **The intended request has a family section**: the donor controller at the face's donor
value serves the forced fresh label; the refined controller is mute. -/
theorem family_intended {o : Cell D} {r : D.below (D.cell o)} {off b g₀ : ℕ}
    (hoff : off ≤ D.grade o) (hg₀ : g₀ ≤ D.grade o) (p : D.below (D.cell o) → ExtOrd)
    (hp : RespectsSemanticsBelow sem (D.cell o) p) :
    FamilySection sem o r off b g₀ p
      (extVisibilityReplace (min (p r) (p ⟨o, GradedLe.refl _⟩)) (D.grade o) off)
      (p ⟨o, GradedLe.refl _⟩) ⊥ where
  donor := donorSource_forced hoff hg₀ p hp
  top := transformsTo_min_bot _ _ _
  donor_vis := (hp.orderly ⟨o, GradedLe.refl _⟩).symm
  top_vis := extVisibilityReplace_bot _ _
  avail := le_max_left _ _

/-- **Every fresh label at least the face's donor value has a family section** — the refuted
prescriptions included: the refined controller at the donor value serves it; the donor
controller is mute. -/
theorem family_top {o : Cell D} {r : D.below (D.cell o)} {off b g₀ : ℕ}
    (hb : ∀ d : D.below (D.cell o), sem.E o d < ofOrd (Ordinal.omega0 * b))
    (hg₀ : g₀ ≤ D.grade o) (p : D.below (D.cell o) → ExtOrd)
    (hp : RespectsSemanticsBelow sem (D.cell o) p) {φ : ExtOrd}
    (hφ : p ⟨o, GradedLe.refl _⟩ ≤ φ) :
    FamilySection sem o r off b g₀ p φ ⊥ (p ⟨o, GradedLe.refl _⟩) where
  donor := transformsTo_min_bot _ _ _
  top := topSource_transformsTo hb p hp (hp.orderly ⟨o, GradedLe.refl _⟩).symm le_rfl hφ g₀ hg₀
  donor_vis := extVisibilityReplace_bot _ _
  top_vis := (hp.orderly ⟨o, GradedLe.refl _⟩).symm
  avail := le_max_right _ _

/-! ## Positive caps for the refined row -/

/-- **Positive-cap lifting for the refined row against an arbitrary lawful ambient**: for an
ambient `(qo, F)` served by the refined row at the cap `qo`'s donor value, a cap self-visible at
the donor's grade, and prescribed data on a proper old sub-index with a self-visible fresh
label agreeing with the ambient under the cap, bountifulness completes the old face and the
refined controller — labelled the smaller of the fresh label and the completed donor value —
agrees with the ambient under the cap and serves the literal fresh label. -/
theorem topSource_positiveCap {o : Cell D} {b : ℕ}
    (hb : ∀ d : D.below (D.cell o), sem.E o d < ofOrd (Ordinal.omega0 * b))
    (hbount : sem.IsBountiful) {g₀ : ℕ} (hg₀ : g₀ ≤ D.grade o)
    {CI : Finset ι × ℕ} (hCI : CI ∈ Plan.gradedPlan D.plan) (hle : GradedLe CI (D.cell o))
    (hne : CI ≠ D.cell o) (p : D.below CI → ExtOrd) (hp : RespectsSemanticsBelow sem CI p)
    (qo : D.below (D.cell o) → ExtOrd) (hqo : RespectsSemanticsBelow sem (D.cell o) qo)
    {F : ExtOrd}
    (hamb : TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
      (topSource sem o b g₀) (fun x => min (Sum.elim qo (fun _ => F) x) (qo ⟨o, GradedLe.refl _⟩)))
    {γ : ExtOrd} (hγ : SelfVis (D.grade o) γ)
    (hagree : ∀ d : D.below CI, min (qo (CellScheme.below.mono hle d)) γ = min (p d) γ)
    {φ : ExtOrd} (hφvis : SelfVis (D.grade o) φ) (hφ : min F γ = min φ γ) :
    ∃ (p' : D.below (D.cell o) → ExtOrd) (wt : ExtOrd),
      RespectsSemanticsBelow sem (D.cell o) p' ∧
      (∀ d : D.below (D.cell o), min (p' d) γ = min (qo d) γ) ∧
      (∀ d : D.below CI, p' (CellScheme.below.mono hle d) = p d) ∧
      SelfVis (D.grade o) wt ∧ min wt γ = min (qo ⟨o, GradedLe.refl _⟩) γ ∧
      TransformsTo (Sum.elim (fun d : D.below (D.cell o) => D.grade d.1) (fun _ => g₀))
        (topSource sem o b g₀) (fun x => min (Sum.elim p' (fun _ => φ) x) wt) := by
  -- the ambient's fresh reading is at least its donor value
  have hF : qo ⟨o, GradedLe.refl _⟩ ≤ F := by
    have h := topSource_fresh_ge hb hg₀ hamb
    change min (qo _) (qo _) ≤ min F (qo _) at h
    rw [min_self] at h
    exact (le_min_iff.mp h).1
  obtain ⟨p', hp', hagree', hres⟩ := hbount CI _ hCI (D.cell_mem o) hle hne p qo γ hp hqo hγ hagree
  have hKvis : SelfVis (D.grade o) (p' ⟨o, GradedLe.refl _⟩) :=
    (hp'.orderly ⟨o, GradedLe.refl _⟩).symm
  refine ⟨p', min φ (p' ⟨o, GradedLe.refl _⟩), hp', hagree', hres, selfVis_min hφvis hKvis, ?_,
    topSource_transformsTo hb p' hp' (selfVis_min hφvis hKvis) (min_le_right _ _)
      (min_le_left _ _) g₀ hg₀⟩
  calc min (min φ (p' ⟨o, GradedLe.refl _⟩)) γ
      = min (min φ γ) (min (p' ⟨o, GradedLe.refl _⟩) γ) := min_min_right_distrib'' _ _ _
    _ = min (min F γ) (min (qo ⟨o, GradedLe.refl _⟩) γ) := by
        rw [← hφ, hagree' ⟨o, GradedLe.refl _⟩]
    _ = min (min F (qo ⟨o, GradedLe.refl _⟩)) γ := (min_min_right_distrib'' _ _ _).symm
    _ = min (qo ⟨o, GradedLe.refl _⟩) γ := by rw [min_eq_right hF]

end Generic

/-! ## The regression instance -/

namespace ObstructionInstance

open MixedReferenceEntailment

/-- A block above every source of the donor's row on the repaired coupled domain. -/
theorem exists_block_above_U_S :
    ∃ b : ℕ, ∀ d : D₂.below (D₂.cell U_S), rowsR.E U_S d < ofOrd (Ordinal.omega0 * b) :=
  exists_block_above rowsR U_S (fun d => rowsR_coded U_S d)

/-- The display's value at the donor is `κ'`. -/
theorem display_U_S (κ κ' : ExtOrd) (hle : κ ≤ κ') :
    display κ κ' (CellScheme.below.mono memU_S₃ ⟨U_S, GradedLe.refl _⟩) = κ' :=
  (shape κ κ' hle).at_U_S

/-- **Regression, the intended request**: on the repaired coupled domain with the mixed
display, the donor controller at `κ'` serves the request `ω + off` at the representative
`({1}, 1)`; the refined controller is mute. -/
theorem regression_family_intended {κ κ' : ExtOrd} (hκ : γ₀ ≤ κ) (hle : κ ≤ κ')
    (hvκ : SelfVis 3 κ) (hvκ' : SelfVis 3 κ') {off : ℕ} (hoff : off ≤ 2) {g₀ : ℕ}
    (hg₀ : g₀ ≤ 2) (b : ℕ) :
    ∃ r : D₂.below (D₂.cell U_S), D₂.cell r.1 = ({1}, 1) ∧
      FamilySection rowsR U_S r off b g₀
        (fun d => display κ κ' (CellScheme.below.mono memU_S₃ d))
        (ofOrd (Ordinal.omega0 * (1 : ℕ) + off)) κ' ⊥ := by
  obtain ⟨x, hx⟩ := exists_rep
  have hxU : GradedLe (D₂.cell x) (D₂.cell U_S) := (rep_below_s₀old hx).trans s₀old_below_U_S
  have hK : D₂.grade U_S = 2 := congrArg Prod.snd cell_U_S
  have hoff' : off ≤ D₂.grade U_S := by rw [hK]; exact hoff
  have hg₀' : g₀ ≤ D₂.grade U_S := by rw [hK]; exact hg₀
  have h := family_intended (r := ⟨x, hxU⟩) (b := b) hoff' hg₀'
    (fun d => display κ κ' (CellScheme.below.mono memU_S₃ d))
    ((display_respects hκ hle hvκ hvκ').mono memU_S₃)
  refine ⟨⟨x, hxU⟩, hx, ?_⟩
  have hrep : display κ κ' (CellScheme.below.mono memU_S₃ ⟨x, hxU⟩) = v₀ :=
    display_rep κ κ' hle hx _
  have hforced : extVisibilityReplace (min v₀ κ') (D₂.grade U_S) off =
      ofOrd (Ordinal.omega0 * (1 : ℕ) + off) := by
    rw [min_eq_left (v₀_le_donor hκ hle), hK]
    unfold v₀
    exact extVisibilityReplace_rep (limitPart_omega0_mul _) (by decide : 1 < 2)
  simp only [hrep, display_U_S κ κ' hle] at h
  rw [hforced] at h
  exact h

/-- **Regression, the refuted prescriptions at or above `κ'`**: every fresh label at least the
display's donor value has a family section — the refined controller at `κ'` serves it, the
donor controller mute. -/
theorem regression_family_top {κ κ' : ExtOrd} (hκ : γ₀ ≤ κ) (hle : κ ≤ κ')
    (hvκ : SelfVis 3 κ) (hvκ' : SelfVis 3 κ') (off : ℕ) {g₀ : ℕ} (hg₀ : g₀ ≤ 2)
    {φ : ExtOrd} (hφ : κ' ≤ φ) :
    ∃ (r : D₂.below (D₂.cell U_S)) (b : ℕ), D₂.cell r.1 = ({1}, 1) ∧
      FamilySection rowsR U_S r off b g₀
        (fun d => display κ κ' (CellScheme.below.mono memU_S₃ d)) φ ⊥ κ' := by
  obtain ⟨x, hx⟩ := exists_rep
  obtain ⟨b, hb⟩ := exists_block_above_U_S
  have hxU : GradedLe (D₂.cell x) (D₂.cell U_S) := (rep_below_s₀old hx).trans s₀old_below_U_S
  have hK : D₂.grade U_S = 2 := congrArg Prod.snd cell_U_S
  have hg₀' : g₀ ≤ D₂.grade U_S := by rw [hK]; exact hg₀
  have hφ' : display κ κ' (CellScheme.below.mono memU_S₃ ⟨U_S, GradedLe.refl _⟩) ≤ φ := by
    rw [display_U_S κ κ' hle]; exact hφ
  have h := family_top (r := ⟨x, hxU⟩) (off := off) hb hg₀'
    (fun d => display κ κ' (CellScheme.below.mono memU_S₃ d))
    ((display_respects hκ hle hvκ hvκ').mono memU_S₃) (φ := φ) hφ'
  simp only [display_U_S κ κ' hle] at h
  exact ⟨⟨x, hxU⟩, b, hx, h⟩

end ObstructionInstance

end VaughtConjecture.Knight

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.RelabelWitness
section _Consolidated_008

/-! # Relabelling witnesses at a non-limit cut, and relabelled decoding

The reviewer's qualification (2026-09-17): the relabelling that serves the intermediate cells
carrying a copy of `H₀old` must fix the request as well as the proper old readings; for offsets
at most two, cutting at `ω + 3` fits, and the request's position relative to the cut must be
stated explicitly.  This file provides the two generic tools.

**A witness at a non-limit cut** (`witness_cutRelabel`).  `spliceAt (ω·t + c) id w` — the
identity below `ω·t + c`, the constant `w` from there on — is a `gTop K`-witness whenever
`K < c`, `w` is self-visible at `K`, and `ω·t + c ≤ w`.  Clause 5 holds because visibility
replacement at thresholds `k ≤ K < c` with offsets `i ≤ k` never crosses the cut
(`extVisibilityReplace_lt_cut`, `cut_le_extVisibilityReplace`).  This differs from
`witness_spliceAt`, whose cut is a block floor.

**Relabelled decoding** (`recode_transformsTo_relabel`).  The decoding shifter is itself a
`gTop l`-witness (`shift_witness_top`); composed with any bottom-reflecting `gTop K`-witness
`φ` (`K ≥ l`) it yields a faithful transformation from the recoding at `l` of a keyed labelling
`p` to `φ ∘ p`.  With `φ` the identity this is `recode_transformsTo` at cap `⊤`.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Replacement does not cross a cut `ω·t + c` at thresholds below `c` -/

/-- Below the cut stays below: `x < ω·t + c` and `i < c` give `R_k^i x < ω·t + c`. -/
theorem extVisibilityReplace_lt_cut {t c : ℕ} {x : ExtOrd}
    (hx : x < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal))) {k i : ℕ} (hi : i < c) :
    extVisibilityReplace x k i < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · rw [extVisibilityReplace_bot]; exact bot_lt_ofOrd _
  · exact absurd hx not_top_lt
  · rw [extVisibilityReplace_ofOrd, ofOrd_lt_ofOrd]
    rw [ofOrd_lt_ofOrd] at hx
    obtain ⟨c', rfl⟩ : ∃ c', c = c' + 1 := ⟨c - 1, by omega⟩
    have hβ : β ≤ Ordinal.omega0 * (t : Ordinal) + (c' : Ordinal) := by
      rw [Nat.cast_succ, ← add_assoc] at hx
      exact Order.lt_add_one_iff.mp hx
    have h := visibilityReplace_le_add_of_le_of_limitPart_eq (limitPart_mul_nat t) hβ k
      (show i ≤ c' by omega)
    rw [Nat.cast_succ, ← add_assoc]
    exact Order.lt_add_one_iff.mpr h

/-- At or above the cut stays there: `ω·t + c ≤ x` and `i ≤ k ≤ c` give
`ω·t + c ≤ R_k^i x`. -/
theorem cut_le_extVisibilityReplace {t c : ℕ} {x : ExtOrd}
    (hx : ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) ≤ x) {k i : ℕ} (hk : k ≤ c)
    (hi : i ≤ k) :
    ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) ≤ extVisibilityReplace x k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · exact absurd hx (not_ofOrd_le_bot _)
  · rw [extVisibilityReplace_top]; exact le_top
  · rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
    rw [ofOrd_le_ofOrd] at hx
    rcases hx.lt_or_eq with hlt | heq
    · exact le_visibilityReplace_of_lt_of_limitPart_eq (limitPart_mul_nat t) hlt hk hi
    · rw [← heq, visibilityReplace_of_not_lt]
      rw [finitePart_mul_add]
      exact not_lt.mpr hk

/-! ## The cut relabelling -/

/-- **A witness at a non-limit cut**: the identity below `ω·t + c`, the constant `w` from there
on, is a `gTop K`-witness when `K < c`, `w` is self-visible at `K`, and `ω·t + c ≤ w`. -/
theorem witness_cutRelabel {K t c : ℕ} (hKc : K < c) {w : ExtOrd} (hw : SelfVis K w)
    (hcw : ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) ≤ w) :
    Witness (gTop K) (spliceAt (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) id w) where
  anti := (witness_id K).anti
  vis := (witness_id K).vis
  bot := by rw [spliceAt_of_lt (bot_lt_ofOrd _)]; rfl
  mono := by
    intro x y hxy
    by_cases hx : x < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal))
    · rw [spliceAt_of_lt hx]
      by_cases hy : y < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal))
      · rw [spliceAt_of_lt hy]; exact hxy
      · rw [spliceAt_of_le (not_lt.mp hy)]; exact hx.le.trans hcw
    · have hx' := not_lt.mp hx
      rw [spliceAt_of_le hx', spliceAt_of_le (hx'.trans hxy)]
  clause5 := by
    intro α k hα i hi
    by_cases hk : k ≤ K
    · by_cases hx : α < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal))
      · rw [spliceAt_of_lt hx, spliceAt_of_lt (extVisibilityReplace_lt_cut hx (by omega))]
        rfl
      · have hx' := not_lt.mp hx
        rw [spliceAt_of_le hx',
          spliceAt_of_le (cut_le_extVisibilityReplace hx' (by omega) hi)]
        exact (extVisibilityReplace_eq_of_selfVis hw hk).symm
    · rw [gTop_of_gt (not_le.mp hk)] at hα
      have h0 := le_bot_iff.mp hα
      have hαb : α = ⊥ := by
        by_cases hx : α < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal))
        · rw [spliceAt_of_lt hx] at h0; exact h0
        · rw [spliceAt_of_le (not_lt.mp hx)] at h0
          exact absurd (h0 ▸ hcw) (not_ofOrd_le_bot _)
      subst hαb
      rw [extVisibilityReplace_bot, h0, extVisibilityReplace_bot]

/-- The cut relabelling reflects bottom when its constant is above the cut. -/
theorem cutRelabel_bot_reflecting {t c : ℕ} {w : ExtOrd}
    (hcw : ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) ≤ w) (x : ExtOrd)
    (h : spliceAt (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) id w x = ⊥) : x = ⊥ := by
  by_cases hx : x < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal))
  · rw [spliceAt_of_lt hx] at h; exact h
  · rw [spliceAt_of_le (not_lt.mp hx)] at h
    exact absurd (h ▸ hcw) (not_ofOrd_le_bot _)

/-- The cut relabelling is bounded by its constant when the constant is above the cut. -/
theorem cutRelabel_le {t c : ℕ} {w : ExtOrd}
    (hcw : ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) ≤ w) (x : ExtOrd) :
    spliceAt (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) id w x ≤ w := by
  by_cases hx : x < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal))
  · rw [spliceAt_of_lt hx]; exact hx.le.trans hcw
  · rw [spliceAt_of_le (not_lt.mp hx)]

/-- The cut relabelling preserves self-visibility at thresholds where its constant is
self-visible. -/
theorem cutRelabel_selfVis {t c K : ℕ} {w : ExtOrd} (hw : SelfVis K w) {x : ExtOrd}
    (hx : SelfVis K x) :
    SelfVis K (spliceAt (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal)) id w x) := by
  by_cases h : x < ofOrd (Ordinal.omega0 * (t : Ordinal) + (c : Ordinal))
  · rw [spliceAt_of_lt h]; exact hx
  · rw [spliceAt_of_le (not_lt.mp h)]; exact hw

/-! ## Relabelled decoding -/

/-- The decoding shifter at cap `⊤` is a `gTop l`-witness. -/
theorem shift_witness_top (l : ℕ) (S : Finset Ordinal.{0}) : Witness (gTop l) (shift l S ⊤) where
  anti := (witness_id l).anti
  vis := (witness_id l).vis
  bot := shift_bot l S ⊤
  mono := shift_mono l S ⊤ (extVisibilityReplace_top _ _) (fun _ _ => le_top)
  clause5 := by
    intro α k hle i hi
    by_cases hk : k ≤ l
    · exact shift_evr_of_le l S ⊤ (extVisibilityReplace_top _ _) hk α hi
    · rw [gTop_of_gt (not_le.mp hk)] at hle
      have h0 : shift l S ⊤ α = ⊥ := le_bot_iff.mp hle
      rw [shift_evr_of_bot l S ⊤ α k i h0, h0]
      simp

/-- Decoding inverts the recoding on keyed values. -/
theorem shift_recode_of_inVals {l : ℕ} {S : Finset Ordinal.{0}} {x : ExtOrd}
    (h : InVals S x) : shift l S ⊤ (recode l S x) = x := by
  rcases h with h | h | ⟨v, hv, h⟩ <;> rw [h]
  · rw [recode_bot, shift_bot]
  · rw [recode_top, shift_capCode]
  · rw [recode_ofOrd, shift_code l S ⊤ hv]

/-- **Relabelled decoding**: the recoding at `l` of a keyed labelling `p` transforms faithfully
to `φ ∘ p` for every bottom-reflecting `gTop K`-witness `φ` with `l ≤ K`. -/
theorem recode_transformsTo_relabel {D : Type*} {l : ℕ} {S : Finset Ordinal.{0}}
    (grade : D → ℕ) (hgr : ∀ d, grade d ≤ l) (p : D → ExtOrd) (hp : ∀ d, InVals S (p d))
    {K : ℕ} (hlK : l ≤ K) {φ : ExtOrd → ExtOrd} (hφ : Witness (gTop K) φ)
    (hbot : ∀ x, φ x = ⊥ → x = ⊥) :
    TransformsTo grade (fun d => recode l S (p d)) (fun d => φ (p d)) :=
  (Witness.comp_of_bottom_reflecting (shift_witness_top l S) hφ hlK hbot).transformsTo
    (fun d => by
      change φ (p d) = min (φ (shift l S ⊤ (recode l S (p d)))) (gTop l (grade d))
      rw [shift_recode_of_inVals (hp d), gTop_of_le (hgr d), min_eq_left le_top])

/-! ## Cuts at an arbitrary limit part, and replacement-closed cuts -/

/-- Below the cut `μ + c` stays below, for `μ` a limit part. -/
theorem extVisibilityReplace_lt_cut' {μ : Ordinal.{0}} (hμ : limitPart μ = μ) {c : ℕ}
    {x : ExtOrd} (hx : x < ofOrd (μ + (c : Ordinal))) {k i : ℕ} (hi : i < c) :
    extVisibilityReplace x k i < ofOrd (μ + (c : Ordinal)) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · rw [extVisibilityReplace_bot]; exact bot_lt_ofOrd _
  · exact absurd hx not_top_lt
  · rw [extVisibilityReplace_ofOrd, ofOrd_lt_ofOrd]
    rw [ofOrd_lt_ofOrd] at hx
    obtain ⟨c', rfl⟩ : ∃ c', c = c' + 1 := ⟨c - 1, by omega⟩
    have hβ : β ≤ μ + (c' : Ordinal) := by
      rw [Nat.cast_succ, ← add_assoc] at hx
      exact Order.lt_add_one_iff.mp hx
    have h := visibilityReplace_le_add_of_le_of_limitPart_eq hμ hβ k (show i ≤ c' by omega)
    rw [Nat.cast_succ, ← add_assoc]
    exact Order.lt_add_one_iff.mpr h

/-- At or above the cut `μ + c` stays there, for `μ` a limit part. -/
theorem cut_le_extVisibilityReplace' {μ : Ordinal.{0}} (hμ : limitPart μ = μ) {c : ℕ}
    {x : ExtOrd} (hx : ofOrd (μ + (c : Ordinal)) ≤ x) {k i : ℕ} (hk : k ≤ c) (hi : i ≤ k) :
    ofOrd (μ + (c : Ordinal)) ≤ extVisibilityReplace x k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · exact absurd hx (not_ofOrd_le_bot _)
  · rw [extVisibilityReplace_top]; exact le_top
  · rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
    rw [ofOrd_le_ofOrd] at hx
    rcases hx.lt_or_eq with hlt | heq
    · exact le_visibilityReplace_of_lt_of_limitPart_eq hμ hlt hk hi
    · rw [← heq, visibilityReplace_of_not_lt]
      rw [finitePart_limitPart_add_nat' hμ]
      exact not_lt.mpr hk

/-- A cut `θ` is **replacement-closed at `K`**: at thresholds `k ≤ K` with offsets `i ≤ k`,
replacement preserves being below `θ`. -/
def CutClosed (K : ℕ) (θ : ExtOrd) : Prop :=
  ∀ (x : ExtOrd) (k i : ℕ), k ≤ K → i ≤ k → (extVisibilityReplace x k i < θ ↔ x < θ)

theorem cutClosed_ofOrd {K : ℕ} {μ : Ordinal.{0}} (hμ : limitPart μ = μ) {c : ℕ} (hKc : K < c) :
    CutClosed K (ofOrd (μ + (c : Ordinal))) := by
  intro x k i hk hi
  constructor
  · intro h
    by_contra hx
    exact absurd h (not_lt.mpr (cut_le_extVisibilityReplace' hμ (not_lt.mp hx) (by omega) hi))
  · intro h
    exact extVisibilityReplace_lt_cut' hμ h (by omega)

theorem cutClosed_top (K : ℕ) : CutClosed K ⊤ := by
  intro x k i _ _
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · rw [extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top]
  · rw [extVisibilityReplace_ofOrd]
    exact ⟨fun _ => ofOrd_lt_top _, fun _ => ofOrd_lt_top _⟩

/-- A nonbottom value self-visible at grade three is a replacement-closed cut at `2`. -/
theorem cutClosed_of_selfVis {θ : ExtOrd} (hv : SelfVis 3 θ) (hne : θ ≠ ⊥) : CutClosed 2 θ := by
  rcases ExtOrd.cases θ with rfl | rfl | ⟨ν, rfl⟩
  · exact absurd rfl hne
  · exact cutClosed_top 2
  · have hfp : 3 ≤ finitePart ν := selfVis_ofOrd_iff.mp hv
    have hμ : limitPart (limitPart ν) = limitPart ν := by
      have := limitPart_limitPart_add_nat ν 0
      rwa [Nat.cast_zero, add_zero] at this
    have hdec : ν = limitPart ν + (finitePart ν : Ordinal) := (limitPart_add_finitePart ν).symm
    rw [hdec]
    exact cutClosed_ofOrd hμ (by omega)

/-- **The cut splice**: `τ` below `θ`, the constant `w` from `θ` on. -/
noncomputable def cutIf (θ : ExtOrd) (τ : ExtOrd → ExtOrd) (w x : ExtOrd) : ExtOrd :=
  if x < θ then τ x else w

theorem cutIf_of_lt {θ : ExtOrd} {τ : ExtOrd → ExtOrd} {w x : ExtOrd} (h : x < θ) :
    cutIf θ τ w x = τ x := by
  unfold cutIf; exact ite_eq_left h

theorem cutIf_of_le {θ : ExtOrd} {τ : ExtOrd → ExtOrd} {w x : ExtOrd} (h : θ ≤ x) :
    cutIf θ τ w x = w := by
  unfold cutIf; exact ite_eq_right (not_lt.mpr h)

/-- **A witness at a replacement-closed cut**: `τ` below `θ`, the constant `w` from `θ` on, is a
`gTop K`-witness when `θ` is replacement-closed at `K` and positive, `τ` is a bottom-reflecting
`gTop K`-witness, `w` is self-visible at `K` and nonbottom, and `τ` is bounded by `w` below the
cut. -/
theorem witness_cutIf {K : ℕ} {θ : ExtOrd} (hθ : CutClosed K θ) (hθ0 : (⊥ : ExtOrd) < θ)
    {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop K) τ) (hτbot : ∀ x, τ x = ⊥ → x = ⊥)
    {w : ExtOrd} (hw : SelfVis K w) (hwne : w ≠ ⊥) (hle : ∀ x, x < θ → τ x ≤ w) :
    Witness (gTop K) (cutIf θ τ w) where
  anti := (witness_id K).anti
  vis := (witness_id K).vis
  bot := by rw [cutIf_of_lt hθ0]; exact hτ.bot
  mono := by
    intro x y hxy
    by_cases hx : x < θ
    · rw [cutIf_of_lt hx]
      by_cases hy : y < θ
      · rw [cutIf_of_lt hy]; exact hτ.mono hxy
      · rw [cutIf_of_le (not_lt.mp hy)]; exact hle x hx
    · have hx' := not_lt.mp hx
      rw [cutIf_of_le hx', cutIf_of_le (hx'.trans hxy)]
  clause5 := by
    intro α k hα i hi
    by_cases hk : k ≤ K
    · by_cases hx : α < θ
      · rw [cutIf_of_lt hx] at hα
        rw [cutIf_of_lt hx, cutIf_of_lt ((hθ α k i hk hi).mpr hx)]
        exact hτ.clause5 α k hα i hi
      · have hx' := not_lt.mp hx
        rw [cutIf_of_le hx', cutIf_of_le (not_lt.mp (fun h => hx ((hθ α k i hk hi).mp h)))]
        exact (extVisibilityReplace_eq_of_selfVis hw hk).symm
    · rw [gTop_of_gt (not_le.mp hk)] at hα
      have h0 := le_bot_iff.mp hα
      have hαb : α = ⊥ := by
        by_cases hx : α < θ
        · rw [cutIf_of_lt hx] at h0; exact hτbot α h0
        · rw [cutIf_of_le (not_lt.mp hx)] at h0; exact absurd h0 hwne
      subst hαb
      rw [extVisibilityReplace_bot, h0, extVisibilityReplace_bot]

theorem cutIf_bot_reflecting {θ : ExtOrd} {τ : ExtOrd → ExtOrd} (hτbot : ∀ x, τ x = ⊥ → x = ⊥)
    {w : ExtOrd} (hwne : w ≠ ⊥) (x : ExtOrd) (h : cutIf θ τ w x = ⊥) : x = ⊥ := by
  by_cases hx : x < θ
  · rw [cutIf_of_lt hx] at h; exact hτbot x h
  · rw [cutIf_of_le (not_lt.mp hx)] at h; exact absurd h hwne

theorem cutIf_le {θ : ExtOrd} {τ : ExtOrd → ExtOrd} {w : ExtOrd} (hle : ∀ x, x < θ → τ x ≤ w)
    (x : ExtOrd) : cutIf θ τ w x ≤ w := by
  by_cases hx : x < θ
  · rw [cutIf_of_lt hx]; exact hle x hx
  · rw [cutIf_of_le (not_lt.mp hx)]

theorem cutIf_selfVis {K : ℕ} {θ : ExtOrd} {τ : ExtOrd → ExtOrd} {w : ExtOrd} (hw : SelfVis K w)
    {x : ExtOrd} (hx : SelfVis K (τ x)) : SelfVis K (cutIf θ τ w x) := by
  by_cases h : x < θ
  · rw [cutIf_of_lt h]; exact hx
  · rw [cutIf_of_le (not_lt.mp h)]; exact hw

end VaughtConjecture.Knight

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.OrbitBlock
section _Consolidated_009

/-! # The orbit-block witness

A `gTop 2`-witness that reproduces the grade-two replacement orbit of one value `a` on one block:
`⊥` below the block floor `ω·b`, the orbit `R₂ⁱ a` at the point `ω·b + i` of the block (with
`i` clipped at `2`), and the orbit's top `R₂² a` from the next block floor on
(`orbitBlock a b`, `witness_orbitBlock`; `a` self-visible at grade one).  This is the shape a
witness table must have at a source block carrying two labels that clause 5 couples — the proper
label `ω + 1` and a request `ω + 2` — so it is the generic piece of every level-two table of the
lift.  Constants are spliced above it at limit cuts (`witness_spliceAt`).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-- The block floor `ω·b`. -/
noncomputable abbrev bfloor (b : ℕ) : Ordinal.{0} := Ordinal.omega0 * (b : Ordinal)

theorem bfloor_succ (b : ℕ) : bfloor (b + 1) = bfloor b + Ordinal.omega0 := by
  unfold bfloor; rw [Nat.cast_succ, mul_add_one]

theorem limitPart_bfloor (b : ℕ) : limitPart (bfloor b) = bfloor b :=
  limitPart_mul_nat b

/-- The limit part of a point of the block `[ω·b, ω·(b+1))` is the floor. -/
theorem limitPart_of_mem_block {b : ℕ} {α : Ordinal.{0}} (h1 : bfloor b ≤ α)
    (h2 : α < bfloor (b + 1)) : limitPart α = bfloor b := by
  have := limitPart_eq_of_mem_block (x := bfloor b) (q := α)
    (by rw [limitPart_bfloor]; exact h1) (by rw [limitPart_bfloor, ← bfloor_succ]; exact h2)
  rwa [limitPart_bfloor] at this

theorem mem_block_add {b i : ℕ} :
    bfloor b ≤ bfloor b + (i : Ordinal) ∧ bfloor b + (i : Ordinal) < bfloor (b + 1) := by
  refine ⟨le_self_add, ?_⟩
  rw [bfloor_succ]
  exact add_lt_add_right (Ordinal.natCast_lt_omega0 i) _

/-! ## Replacement orbits of a grade-one self-visible value -/

/-- The orbit is monotone in the offset. -/
theorem evr_mono_offset {a : ExtOrd} (ha : SelfVis 1 a) {i j : ℕ} (hij : i ≤ j) :
    extVisibilityReplace a 2 i ≤ extVisibilityReplace a 2 j := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · rw [extVisibilityReplace_bot, extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top, extVisibilityReplace_top]
  · by_cases h : finitePart α < 2
    · rw [extVisibilityReplace_of_finitePart_lt h, extVisibilityReplace_of_finitePart_lt h,
        ofOrd_le_ofOrd]
      exact add_le_add_right (Nat.cast_le.mpr hij) _
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp h),
        extVisibilityReplace_of_le_finitePart (not_lt.mp h)]

/-- Replacing the orbit point `R₂ʲ a` at a threshold `k ≤ 2` above `j` gives the orbit point. -/
theorem evr_evr_of_lt {a : ExtOrd} {k i j : ℕ} (hk : k ≤ 2) (hj : j < k) :
    extVisibilityReplace (extVisibilityReplace a 2 j) k i = extVisibilityReplace a 2 i := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · rw [extVisibilityReplace_bot, extVisibilityReplace_bot, extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top, extVisibilityReplace_top, extVisibilityReplace_top]
  · by_cases h : finitePart α < 2
    · rw [extVisibilityReplace_of_finitePart_lt h, extVisibilityReplace_of_finitePart_lt h,
        extVisibilityReplace_of_finitePart_lt (by rw [finitePart_limitPart_add_nat]; exact hj),
        limitPart_limitPart_add_nat]
    · have h' := not_lt.mp h
      rw [extVisibilityReplace_of_le_finitePart h', extVisibilityReplace_of_le_finitePart h',
        extVisibilityReplace_of_le_finitePart (hk.trans h')]

/-- The orbit point `R₂ᵐ a` is fixed by replacement at thresholds `k ≤ m`, `k ≤ 2`. -/
theorem evr_evr_of_le {a : ExtOrd} {k i m : ℕ} (hk : k ≤ 2) (hkm : k ≤ m) :
    extVisibilityReplace (extVisibilityReplace a 2 m) k i = extVisibilityReplace a 2 m := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · rw [extVisibilityReplace_bot, extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top, extVisibilityReplace_top]
  · by_cases h : finitePart α < 2
    · rw [extVisibilityReplace_of_finitePart_lt h,
        extVisibilityReplace_of_le_finitePart (by rw [finitePart_limitPart_add_nat]; exact hkm)]
    · have h' := not_lt.mp h
      rw [extVisibilityReplace_of_le_finitePart h',
        extVisibilityReplace_of_le_finitePart (hk.trans h')]

theorem evr_eq_bot_iff {a : ExtOrd} (k i : ℕ) : extVisibilityReplace a k i = ⊥ ↔ a = ⊥ := by
  constructor
  · intro h; by_contra ha; exact extVisibilityReplace_ne_bot ha k i h
  · rintro rfl; exact extVisibilityReplace_bot _ _

/-! ## The orbit-block map -/

/-- **The orbit block**: `⊥` below `ω·b`, the orbit of `a` on the block, its top above. -/
noncomputable def orbitBlock (a : ExtOrd) (b : ℕ) : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => extVisibilityReplace a 2 2
  | some (some α) =>
      if α < bfloor b then ⊥
      else if α < bfloor (b + 1) then extVisibilityReplace a 2 (min (finitePart α) 2)
      else extVisibilityReplace a 2 2

theorem orbitBlock_bot (a : ExtOrd) (b : ℕ) : orbitBlock a b ⊥ = ⊥ := rfl

theorem orbitBlock_top (a : ExtOrd) (b : ℕ) : orbitBlock a b ⊤ = extVisibilityReplace a 2 2 := rfl

theorem orbitBlock_of_lt (a : ExtOrd) {b : ℕ} {α : Ordinal.{0}} (h : α < bfloor b) :
    orbitBlock a b (ofOrd α) = ⊥ := by
  change (if α < bfloor b then ⊥ else _) = ⊥
  rw [ite_eq_left h]

theorem orbitBlock_of_mem (a : ExtOrd) {b : ℕ} {α : Ordinal.{0}} (h1 : bfloor b ≤ α)
    (h2 : α < bfloor (b + 1)) :
    orbitBlock a b (ofOrd α) = extVisibilityReplace a 2 (min (finitePart α) 2) := by
  change (if α < bfloor b then ⊥ else if α < bfloor (b + 1) then _ else _) = _
  rw [ite_eq_right (not_lt.mpr h1), ite_eq_left h2]

theorem orbitBlock_of_ge (a : ExtOrd) {b : ℕ} {α : Ordinal.{0}} (h : bfloor (b + 1) ≤ α) :
    orbitBlock a b (ofOrd α) = extVisibilityReplace a 2 2 := by
  have h1 : ¬ α < bfloor b := not_lt.mpr ((le_self_add.trans (bfloor_succ b).symm.le).trans h)
  change (if α < bfloor b then ⊥ else if α < bfloor (b + 1) then _ else _) = _
  rw [ite_eq_right h1, ite_eq_right (not_lt.mpr h)]

theorem orbitBlock_le_top {a : ExtOrd} (ha : SelfVis 1 a) (b : ℕ) (x : ExtOrd) :
    orbitBlock a b x ≤ extVisibilityReplace a 2 2 := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [orbitBlock_bot]; exact bot_le
  · rw [orbitBlock_top]
  · by_cases h1 : α < bfloor b
    · rw [orbitBlock_of_lt a h1]; exact bot_le
    · by_cases h2 : α < bfloor (b + 1)
      · rw [orbitBlock_of_mem a (not_lt.mp h1) h2]
        exact evr_mono_offset ha (min_le_right _ _)
      · rw [orbitBlock_of_ge a (not_lt.mp h2)]

/-- The orbit's top is self-visible at grade two. -/
theorem evr_two_two_selfVis {a : ExtOrd} (ha : SelfVis 1 a) :
    SelfVis 2 (extVisibilityReplace a 2 2) := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · rw [extVisibilityReplace_bot]; exact selfVis_bot _
  · rw [extVisibilityReplace_top]; exact extVisibilityReplace_top _ _
  · by_cases h : finitePart α < 2
    · rw [extVisibilityReplace_of_finitePart_lt h, selfVis_ofOrd_iff, finitePart_limitPart_add_nat]
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp h), selfVis_ofOrd_iff]
      exact not_lt.mp h

/-- **The orbit block is a `gTop 2`-witness** for `a` self-visible at grade one. -/
theorem witness_orbitBlock {a : ExtOrd} (ha : SelfVis 1 a) (b : ℕ) :
    Witness (gTop 2) (orbitBlock a b) where
  anti := (witness_id 2).anti
  vis := (witness_id 2).vis
  bot := orbitBlock_bot a b
  mono := by
    intro x y hxy
    rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
    · rw [orbitBlock_bot]; exact bot_le
    · rw [top_le_iff.mp hxy]
    · rcases ExtOrd.cases y with rfl | rfl | ⟨β, rfl⟩
      · exact absurd hxy (not_ofOrd_le_bot _)
      · rw [orbitBlock_top]; exact orbitBlock_le_top ha b _
      · have hαβ : α ≤ β := ofOrd_le_ofOrd.mp hxy
        by_cases h1 : α < bfloor b
        · rw [orbitBlock_of_lt a h1]; exact bot_le
        · have h1' := not_lt.mp h1
          by_cases h2 : α < bfloor (b + 1)
          · rw [orbitBlock_of_mem a h1' h2]
            by_cases h3 : β < bfloor (b + 1)
            · rw [orbitBlock_of_mem a (h1'.trans hαβ) h3]
              refine evr_mono_offset ha (min_le_min_right _ ?_)
              have eα := limitPart_add_finitePart α
              have eβ := limitPart_add_finitePart β
              rw [limitPart_of_mem_block h1' h2] at eα
              rw [limitPart_of_mem_block (h1'.trans hαβ) h3] at eβ
              have : bfloor b + (finitePart α : Ordinal) ≤ bfloor b + (finitePart β : Ordinal) := by
                rw [eα, eβ]; exact hαβ
              exact Nat.cast_le.mp ((add_le_add_iff_left _).mp this)
            · rw [orbitBlock_of_ge a (not_lt.mp h3)]
              exact evr_mono_offset ha (min_le_right _ _)
          · rw [orbitBlock_of_ge a (not_lt.mp h2), orbitBlock_of_ge a ((not_lt.mp h2).trans hαβ)]
  clause5 := by
    intro x k hx i hi
    by_cases hk : k ≤ 2
    · rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
      · rw [extVisibilityReplace_bot, orbitBlock_bot, extVisibilityReplace_bot]
      · rw [extVisibilityReplace_top, orbitBlock_top, evr_evr_of_le hk hk]
      · by_cases h1 : α < bfloor b
        · rw [orbitBlock_of_lt a h1, extVisibilityReplace_bot]
          have := extVisibilityReplace_lt_floor (limitPart_bfloor b) (ofOrd_lt_ofOrd.mpr h1) k i
          rcases ExtOrd.cases (extVisibilityReplace (ofOrd α) k i) with h | h | ⟨β, h⟩
          · rw [h, orbitBlock_bot]
          · rw [h] at this; exact absurd this not_top_lt
          · rw [h] at this ⊢; exact orbitBlock_of_lt a (ofOrd_lt_ofOrd.mp this)
        · have h1' := not_lt.mp h1
          by_cases h2 : α < bfloor (b + 1)
          · rw [orbitBlock_of_mem a h1' h2]
            by_cases hfp : finitePart α < k
            · have hmin : min (finitePart α) 2 = finitePart α := min_eq_left (by omega)
              rw [extVisibilityReplace_of_finitePart_lt hfp, limitPart_of_mem_block h1' h2,
                orbitBlock_of_mem a mem_block_add.1 mem_block_add.2, finitePart_mul_add, hmin,
                min_eq_left (by omega), evr_evr_of_lt hk hfp]
            · have hfp' := not_lt.mp hfp
              rw [extVisibilityReplace_of_le_finitePart hfp', orbitBlock_of_mem a h1' h2,
                evr_evr_of_le hk (by omega)]
          · have h2' := not_lt.mp h2
            rw [orbitBlock_of_ge a h2', evr_evr_of_le hk hk]
            have := floor_le_extVisibilityReplace (limitPart_bfloor (b + 1))
              (ofOrd_le_ofOrd.mpr h2') k i
            rcases ExtOrd.cases (extVisibilityReplace (ofOrd α) k i) with h | h | ⟨β, h⟩
            · rw [h] at this; exact absurd this (not_ofOrd_le_bot _)
            · rw [h, orbitBlock_top]
            · rw [h] at this ⊢; exact orbitBlock_of_ge a (ofOrd_le_ofOrd.mp this)
    · rw [gTop_of_gt (not_le.mp hk)] at hx
      have h0 := le_bot_iff.mp hx
      rw [h0, extVisibilityReplace_bot]
      rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
      · rw [extVisibilityReplace_bot, orbitBlock_bot]
      · rw [orbitBlock_top, evr_eq_bot_iff] at h0
        subst h0
        rw [extVisibilityReplace_top, orbitBlock_top, extVisibilityReplace_bot]
      · by_cases h1 : α < bfloor b
        · have := extVisibilityReplace_lt_floor (limitPart_bfloor b) (ofOrd_lt_ofOrd.mpr h1) k i
          rcases ExtOrd.cases (extVisibilityReplace (ofOrd α) k i) with h | h | ⟨β, h⟩
          · rw [h, orbitBlock_bot]
          · rw [h] at this; exact absurd this not_top_lt
          · rw [h] at this ⊢; exact orbitBlock_of_lt a (ofOrd_lt_ofOrd.mp this)
        · have ha0 : a = ⊥ := by
            have h1' := not_lt.mp h1
            by_cases h2 : α < bfloor (b + 1)
            · rw [orbitBlock_of_mem a h1' h2, evr_eq_bot_iff] at h0; exact h0
            · rw [orbitBlock_of_ge a (not_lt.mp h2), evr_eq_bot_iff] at h0; exact h0
          subst ha0
          rcases ExtOrd.cases (extVisibilityReplace (ofOrd α) k i) with h | h | ⟨β, h⟩
          · rw [h, orbitBlock_bot]
          · rw [h, orbitBlock_top, extVisibilityReplace_bot]
          · rw [h]
            by_cases hb1 : β < bfloor b
            · exact orbitBlock_of_lt _ hb1
            · by_cases hb2 : β < bfloor (b + 1)
              · rw [orbitBlock_of_mem _ (not_lt.mp hb1) hb2, extVisibilityReplace_bot]
              · rw [orbitBlock_of_ge _ (not_lt.mp hb2), extVisibilityReplace_bot]

end VaughtConjecture.Knight

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.RelativeLiftData
section _Consolidated_010

/-! # Data for the relative lifting theorem of pattern-guarded probes

The reviewer's notes3 (`guarded_probe_construction.md` §§1–4, 2026-09-18) separate three
things: a *reference template* (one lawful labelling of the unchanged candidate scheme), the
*allowed* inherited pairs (lawful on the old and candidate faces, agreeing on the root, and
correct whenever the old labelling has the distinguished bottom pattern), and the *relative
lifting lemma* (every allowed pair has every relative old-face lift, using the original
candidate's bountifulness).  This file fixes the data and proves the ingredients:

* scalar facts about replacement under an `N`-visible cap (`evr_min_of_selfVis`,
  `lt_of_evr_lt`, `le_evr_zero_of_le`, `evr_zero_le`);
* a whole labelling from a lawful section below the top index (`RespectsSemantics.of_below_top`);
* the **same-bottom-pattern transport** (`map_respects_of_same_bottom_pattern`, from the
  reviewer's uncompiled helper `PatternTransport.lean` in the notes3 package): a bounded
  replacement-commuting image of a lawful section with the bottom flags of a lawful section is
  lawful — this is what makes long semantic source rows harmless;
* the request data `Requests` (old cap `C` of grade `N`, the marker offset `R < N`,
  requested-bottom `Z`, exact `F` with references and offsets, high `T` with the marker `a`;
  references and marker live **below the cap**), the target relations `Correct`, the
  distinguished class `InClass` (a bottom pattern on the **lower domain below the cap**), the
  relative data `RelativeData` (old and candidate schemes, a full-scope grade-`N` cap inside a
  possibly larger private context, the cleaned donor `e` on the cap's lower domain with bottom
  set exactly the class and literal elsewhere, the root transport `κ` into that domain, the
  candidate's bountifulness, the coverage of the candidate cells, and the template `V` with its
  frame inequalities), `Allowed`;
* the root lift from candidate bountifulness (`RelativeData.lift_root`) and the capped decoder
  of a lawful old labelling at the cap (`RelativeData.decoder`);
* **the selector** `g(u) = u(C)` in the class, `⊥` outside (`selector`; the reviewer's notes7
  §3): positive exactly in the class (`selector_ne_bot_iff`), equal to the cap when positive
  (`selector_eq_cap`), retained under cap agreement (`selector_cap_agree`), and the
  positive-triggered form of `Allowed` (`allowed_iff_selector`).

**General cap (notes7, 2026-09-19).**  The old scheme may have cells above grade `N`; they are
part of the protected private context but outside the pattern test, the donor, and the
decoder, all of which live on `DA.below (DA.cell C)`.  The marker reads at offset `R < N`
(plan 21); the block-floor version is `R = 0` (`dOf_zero`).

The cleaned donor's construction and the template's construction are in
`Knight/ReceivingTemplate.lean`.  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

/-! ## Replacement under a visible cap -/

theorem evr_monotone (k i : ℕ) (hi : i ≤ k) :
    Monotone (fun x : ExtOrd => extVisibilityReplace x k i) :=
  fun _ _ h => evr_mono h hi

/-- Replacement at grade at most `N` commutes with meets against an `N`-visible value. -/
theorem evr_min_of_selfVis {γ : ExtOrd} {N : ℕ} (hγ : SelfVis N γ) {k i : ℕ} (hk : k ≤ N)
    (hi : i ≤ k) (x : ExtOrd) :
    extVisibilityReplace (min x γ) k i = min (extVisibilityReplace x k i) γ := by
  rw [(evr_monotone k i hi).map_min, evr_eq_self_of_selfVis (hγ.mono hk) i]

/-- The offset-`0` replacement is at most the value. -/
theorem evr_zero_le (x : ExtOrd) (N : ℕ) : extVisibilityReplace x N 0 ≤ x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top]
  · by_cases h : N ≤ finitePart a
    · rw [extVisibilityReplace_of_le_finitePart h]
    · rw [extVisibilityReplace_of_finitePart_lt (not_le.mp h), Nat.cast_zero, add_zero]
      exact ofOrd_le_ofOrd.mpr (limitPart_le a)

/-- A replacement strictly below an `N`-visible value comes from a value strictly below it. -/
theorem lt_of_evr_lt {x γ : ExtOrd} {N i : ℕ} (hγ : SelfVis N γ)
    (h : extVisibilityReplace x N i < γ) : x < γ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rwa [extVisibilityReplace_bot] at h
  · rw [extVisibilityReplace_top] at h; exact absurd h not_top_lt
  · by_cases hfp : N ≤ finitePart a
    · rwa [extVisibilityReplace_of_le_finitePart hfp] at h
    · rw [extVisibilityReplace_of_finitePart_lt (not_le.mp hfp)] at h
      rcases ExtOrd.cases γ with rfl | rfl | ⟨g, rfl⟩
      · exact absurd h (not_lt_bot)
      · exact lt_top_iff_ne_top.mpr (ofOrd_ne_top _)
      · rw [selfVis_ofOrd_iff] at hγ
        rw [ofOrd_lt_ofOrd] at h
        apply ofOrd_lt_ofOrd.mpr
        have hl : limitPart a ≤ limitPart g := by
          have := limitPart_mono h.le
          rwa [limitPart_limitPart_add_nat] at this
        rcases hl.lt_or_eq with hlt | heq
        · have h1 := limitPart_add_nat_le_of_lt hlt (finitePart a)
          rw [limitPart_add_finitePart] at h1
          refine lt_of_le_of_ne (h1.trans (limitPart_le g)) fun heq => hlt.ne ?_
          rw [heq]
        · have h1 : a < limitPart a + (finitePart g : Ordinal.{0}) := by
            conv_lhs => rw [← limitPart_add_finitePart a]
            exact add_lt_add_right (Nat.cast_lt.mpr ((not_le.mp hfp).trans_le hγ)) _
          rwa [heq, limitPart_add_finitePart] at h1

/-- Above an `N`-visible value, every replacement at grade `N` stays above it. -/
theorem le_evr_of_le {x γ : ExtOrd} {N : ℕ} (hγ : SelfVis N γ) (hx : γ ≤ x) (R : ℕ) :
    γ ≤ extVisibilityReplace x N R := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot]; exact hx
  · rw [extVisibilityReplace_top]; exact le_top
  · by_cases hfp : N ≤ finitePart a
    · rwa [extVisibilityReplace_of_le_finitePart hfp]
    · rw [extVisibilityReplace_of_finitePart_lt (not_le.mp hfp)]
      rcases ExtOrd.cases γ with rfl | rfl | ⟨g, rfl⟩
      · exact bot_le
      · exact absurd hx (not_le.mpr (lt_top_iff_ne_top.mpr (ofOrd_ne_top _)))
      · rw [selfVis_ofOrd_iff] at hγ
        rw [ofOrd_le_ofOrd] at hx
        apply ofOrd_le_ofOrd.mpr
        have hl : limitPart g ≤ limitPart a := limitPart_mono hx
        rcases hl.lt_or_eq with hlt | heq
        · exact (limitPart_add_nat_le_of_lt hlt (finitePart g)).trans' (by
            rw [limitPart_add_finitePart]) |>.trans le_self_add
        · exfalso
          have h1 : limitPart a + (finitePart g : Ordinal.{0}) ≤
              limitPart a + (finitePart a : Ordinal.{0}) := by
            rw [← heq, limitPart_add_finitePart]
            conv_rhs => rw [heq, limitPart_add_finitePart]
            exact hx
          have h2 : finitePart g ≤ finitePart a := Nat.cast_le.mp (le_of_add_le_add_left h1)
          exact hfp (hγ.trans h2)

/-- Above an `N`-visible value, the offset-`0` replacement stays above it. -/
theorem le_evr_zero_of_le {x γ : ExtOrd} {N : ℕ} (hγ : SelfVis N γ) (hx : γ ≤ x) :
    γ ≤ extVisibilityReplace x N 0 :=
  le_evr_of_le hγ hx 0

/-- An `N`-visible value below a replacement at offset `R < N` is below the value itself. -/
theorem le_of_le_evr {x γ : ExtOrd} {N R : ℕ} (hγ : SelfVis N γ) (hR : R < N)
    (h : γ ≤ extVisibilityReplace x N R) : γ ≤ x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rwa [extVisibilityReplace_bot] at h
  · exact le_top
  · by_cases hfp : N ≤ finitePart a
    · rwa [extVisibilityReplace_of_le_finitePart hfp] at h
    · rw [extVisibilityReplace_of_finitePart_lt (not_le.mp hfp)] at h
      rcases ExtOrd.cases γ with rfl | rfl | ⟨g, rfl⟩
      · exact bot_le
      · exact absurd h (not_le.mpr (lt_top_iff_ne_top.mpr (ofOrd_ne_top _)))
      · rw [selfVis_ofOrd_iff] at hγ
        rw [ofOrd_le_ofOrd] at h
        apply ofOrd_le_ofOrd.mpr
        have hl : limitPart g ≤ limitPart a := by
          have := limitPart_mono h
          rwa [limitPart_limitPart_add_nat] at this
        rcases hl.lt_or_eq with hlt | heq
        · exact ((limitPart_add_nat_le_of_lt hlt (finitePart g)).trans' (by
            rw [limitPart_add_finitePart])).trans (limitPart_le a)
        · exfalso
          have h1 : limitPart g + (finitePart g : Ordinal.{0}) ≤
              limitPart g + (R : Ordinal.{0}) := by
            rw [limitPart_add_finitePart, heq]; exact h
          have h2 : finitePart g ≤ R := Nat.cast_le.mp (le_of_add_le_add_left h1)
          omega

/-! ## A whole labelling from a section below the top index -/

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}

/-- A lawful section below an index dominating every cell is a lawful whole labelling. -/
theorem RespectsSemantics.of_below_top {top : Finset ι × ℕ} (htop : ∀ d, GradedLe (D.cell d) top)
    {r : D.below top → ExtOrd} (hr : RespectsSemanticsBelow sem top r) :
    RespectsSemantics sem (fun d => r ⟨d, htop d⟩) where
  orderly d := hr.orderly ⟨d, htop d⟩
  locality Sig := hr.locality ⟨Sig, htop Sig⟩
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hc, hle⟩ := hr.availability ⟨Sig, htop Sig⟩ ⟨Xi₀, htop Xi₀⟩ hs hg
    exact ⟨Xi.1, hc, hle⟩

/-- **Same-bottom-pattern transport** (the reviewer's helper, notes3): a bounded
replacement-commuting image of a lawful section having the bottom flags of a lawful section is
lawful.  No bottom reflection of the scalar map is needed. -/
theorem map_respects_of_same_bottom_pattern {BJ : Finset ι × ℕ} {r q : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) (hq : RespectsSemanticsBelow sem BJ q) {K : ℕ}
    {ν : ExtOrd → ExtOrd} (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) (hν : BoundedMap K ν)
    (hpattern : ∀ d, ν (r d) = ⊥ ↔ q d = ⊥) :
    RespectsSemanticsBelow sem BJ (fun d => ν (r d)) :=
  (map_respects_iff_rowBlockBottom hr hK hν).mpr
    (rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects hq) hpattern)

/-! ## Requests, correctness, the distinguished class -/

variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ] {A : Finset ιA} {Q : Finset ιQ}

/-- **The request data**: the old cap `C` of grade `N`, the marker offset `R < N`, the
requested-bottom cells `Z`, the exactly requested cells `F` with their old references `ρ` and
offsets `off`, the high cells `T`, and the old marker `a`.  References and marker lie below
the cap. -/
structure Requests (DA : CellScheme A) (DQ : CellScheme Q) where
  /-- The old cap. -/
  C : Cell DA
  /-- The threshold, the cap's grade. -/
  N : ℕ
  /-- The marker offset (plan 21); the block-floor version is `R = 0`. -/
  R : ℕ
  R_lt_N : R < N
  /-- Requested bottom. -/
  Z : Set (Cell DQ)
  /-- Exactly requested proper values. -/
  F : Set (Cell DQ)
  /-- High values, read by a cutoff. -/
  T : Set (Cell DQ)
  /-- The old reference of an exact request, below the cap. -/
  ρ : Cell DQ → DA.below (DA.cell C)
  /-- Its offset. -/
  off : Cell DQ → ℕ
  /-- The old marker, below the cap. -/
  a : DA.below (DA.cell C)

namespace Requests

variable {DA : CellScheme A} {DQ : CellScheme Q} (r : Requests DA DQ)

/-- The cap as a cell of its own lower domain. -/
def capCell : DA.below (DA.cell r.C) := ⟨r.C, GradedLe.refl _⟩

/-- The restriction of an old labelling to the cap's lower domain. -/
def sec (u : Cell DA → ExtOrd) (d : DA.below (DA.cell r.C)) : ExtOrd := u d.1

@[simp] theorem sec_apply (u : Cell DA → ExtOrd) (d : DA.below (DA.cell r.C)) :
    r.sec u d = u d.1 := rfl

@[simp] theorem sec_capCell (u : Cell DA → ExtOrd) : r.sec u r.capCell = u r.C := rfl

/-- `t_f(s)`: the capped replacement of the reference, for a section `s` below the cap. -/
noncomputable def tOf (s : DA.below (DA.cell r.C) → ExtOrd) (f : Cell DQ) : ExtOrd :=
  min (extVisibilityReplace (s (r.ρ f)) r.N (r.off f)) (s r.capCell)

/-- `d(s)`: the capped offset-`R` replacement of the marker. -/
noncomputable def dOf (s : DA.below (DA.cell r.C) → ExtOrd) : ExtOrd :=
  min (extVisibilityReplace (s r.a) r.N r.R) (s r.capCell)

/-- At `R = 0` the marker reads its capped block floor: the original correctness relation. -/
theorem dOf_zero (hR : r.R = 0) (s : DA.below (DA.cell r.C) → ExtOrd) :
    r.dOf s = min (extVisibilityReplace (s r.a) r.N 0) (s r.capCell) := by
  rw [dOf, hR]

/-- **The target relations** between an old section `s` below the cap and a candidate
labelling `v`. -/
def Correct (s : DA.below (DA.cell r.C) → ExtOrd) (v : Cell DQ → ExtOrd) : Prop :=
  (∀ z ∈ r.Z, min (v z) (s r.capCell) = ⊥) ∧
    (∀ f ∈ r.F, min (v f) (s r.capCell) = r.tOf s f) ∧
    ∀ y ∈ r.T, r.dOf s ≤ min (v y) (s r.capCell)

end Requests

/-- The distinguished old bottom-pattern class, tested on a lower domain only. -/
def InClass {DA : CellScheme A} {BJ : Finset ιA × ℕ} (ZA : Set (DA.below BJ))
    (u : Cell DA → ExtOrd) : Prop :=
  ∀ d : DA.below BJ, u d.1 = ⊥ ↔ d ∈ ZA

/-! ## The relative data -/

/-- **The relative data**: the old scheme with a full-scope grade-`N` cap (cells above the
cap are allowed and untouched), the cleaned donor on the cap's lower domain, the candidate
scheme with its root face, its bountifulness, and the reference template. -/
structure RelativeData (DA : CellScheme A) (semA : Semantics DA) (DQ : CellScheme Q)
    (semQ : Semantics DQ) where
  /-- The requests. -/
  req : Requests DA DQ
  /-- The cap has grade `N`. -/
  grade_C : DA.grade req.C = req.N
  /-- The distinguished bottom pattern, on the lower domain below the cap. -/
  ZA : Set (DA.below (DA.cell req.C))
  C_notin : req.capCell ∉ ZA
  a_notin : req.a ∉ ZA
  ρ_notin : ∀ f ∈ req.F, req.ρ f ∉ ZA
  off_lt : ∀ f ∈ req.F, req.off f ≤ req.N
  /-- The cleaned donor: bottom exactly on the class, the cap's row elsewhere. -/
  e : DA.below (DA.cell req.C) → ExtOrd
  e_bot : ∀ d, e d = ⊥ ↔ d ∈ ZA
  e_eq : ∀ d, d ∉ ZA → e d = semA.E req.C d
  /-- The candidate's root and top indices. -/
  root : Finset ιQ × ℕ
  top : Finset ιQ × ℕ
  root_mem : root ∈ Plan.gradedPlan DQ.plan
  top_mem : top ∈ Plan.gradedPlan DQ.plan
  root_le : GradedLe root top
  root_ne : root ≠ top
  below_top : ∀ d, GradedLe (DQ.cell d) top
  top_le_N : top.2 ≤ req.N
  /-- Root cells are old cells below the cap, and lawful old sections below the cap pull back
  to lawful root sections. -/
  κ : DQ.below root → DA.below (DA.cell req.C)
  hroot : ∀ s : DA.below (DA.cell req.C) → ExtOrd, RespectsSemanticsBelow semA (DA.cell req.C) s →
    RespectsSemanticsBelow semQ root (fun d => s (κ d))
  /-- The candidate is bountiful. -/
  bountiful : semQ.IsBountiful
  /-- Every candidate cell is requested or a root cell. -/
  cover : ∀ d, d ∈ req.Z ∨ d ∈ req.F ∨ d ∈ req.T ∨ ∃ r : DQ.below root, r.1 = d
  /-- The reference template: lawful, the donor on the root, correct against the donor. -/
  V : Cell DQ → ExtOrd
  V_respects : RespectsSemantics semQ V
  V_root : ∀ r : DQ.below root, V r.1 = e (κ r)
  V_correct : req.Correct e V
  /-- The frame inequalities, when high values are requested. -/
  frame : req.T.Nonempty → ∀ f ∈ req.F, req.tOf e f ≤ req.dOf e

namespace RelativeData

variable {DA : CellScheme A} {semA : Semantics DA} {DQ : CellScheme Q} {semQ : Semantics DQ}
  (X : RelativeData DA semA DQ semQ)

/-- An **allowed** pair: lawful on both faces, agreeing on the root, correct in the class. -/
def Allowed (u : Cell DA → ExtOrd) (v : Cell DQ → ExtOrd) : Prop :=
  RespectsSemantics semA u ∧ RespectsSemantics semQ v ∧
    (∀ r : DQ.below X.root, v r.1 = u (X.κ r).1) ∧
    (InClass X.ZA u → X.req.Correct (X.req.sec u) v)

theorem grade_le (d : Cell DQ) : DQ.grade d ≤ X.req.N :=
  (X.below_top d).2.trans X.top_le_N

/-- Lawful old labellings pull back to lawful root sections. -/
theorem hroot' (u : Cell DA → ExtOrd) (hu : RespectsSemantics semA u) :
    RespectsSemanticsBelow semQ X.root (fun d => u (X.κ d).1) :=
  X.hroot (fun d => u d.1) (hu.toBelow _)

/-- In the class the cap is nonbottom. -/
theorem cap_ne_bot {u : Cell DA → ExtOrd} (hcls : InClass X.ZA u) : u X.req.C ≠ ⊥ :=
  fun h => X.C_notin ((hcls X.req.capCell).mp h)

/-! ## The selector -/

open Classical in
/-- **The selector** `g(u)`: the cap's label in the distinguished class, bottom outside. -/
noncomputable def selector (u : Cell DA → ExtOrd) : ExtOrd :=
  if InClass X.ZA u then u X.req.C else ⊥

theorem selector_of_inClass {u : Cell DA → ExtOrd} (h : InClass X.ZA u) :
    X.selector u = u X.req.C := by
  unfold selector; exact ite_eq_left h

theorem selector_of_not_inClass {u : Cell DA → ExtOrd} (h : ¬ InClass X.ZA u) :
    X.selector u = ⊥ := by
  unfold selector; exact ite_eq_right h

/-- **Positivity of the selector is exactly membership in the class.** -/
theorem selector_ne_bot_iff (u : Cell DA → ExtOrd) : X.selector u ≠ ⊥ ↔ InClass X.ZA u := by
  constructor
  · intro h
    by_contra hn
    exact h (X.selector_of_not_inClass hn)
  · intro h
    rw [X.selector_of_inClass h]
    exact X.cap_ne_bot h

/-- A positive selector is the cap. -/
theorem selector_eq_cap {u : Cell DA → ExtOrd} (h : X.selector u ≠ ⊥) :
    X.selector u = u X.req.C :=
  X.selector_of_inClass ((X.selector_ne_bot_iff u).mp h)

/-- **The selector's cap is retained under cap agreement**: two old labellings agreeing below
`γ` have selectors agreeing below `γ`. -/
theorem selector_cap_agree {u u' : Cell DA → ExtOrd} {γ : ExtOrd}
    (hag : ∀ d, min (u' d) γ = min (u d) γ) :
    min (X.selector u') γ = min (X.selector u) γ := by
  rcases eq_or_ne γ ⊥ with rfl | hγ
  · simp
  have hcls : InClass X.ZA u' ↔ InClass X.ZA u := by
    unfold InClass
    have := fun d : DA.below (DA.cell X.req.C) => bottom_pattern_of_cap_agreement hγ hag d.1
    exact ⟨fun h d => (this d).symm.trans (h d), fun h d => (this d).trans (h d)⟩
  by_cases h : InClass X.ZA u
  · rw [X.selector_of_inClass h, X.selector_of_inClass (hcls.mpr h), hag]
  · rw [X.selector_of_not_inClass h, X.selector_of_not_inClass (fun h' => h (hcls.mp h'))]

/-- **The positive-triggered form of `Allowed`**: correctness is required exactly when the
selector is positive. -/
theorem allowed_iff_selector (u : Cell DA → ExtOrd) (v : Cell DQ → ExtOrd) :
    X.Allowed u v ↔ RespectsSemantics semA u ∧ RespectsSemantics semQ v ∧
      (∀ r : DQ.below X.root, v r.1 = u (X.κ r).1) ∧
      (X.selector u ≠ ⊥ → X.req.Correct (X.req.sec u) v) := by
  unfold Allowed
  rw [X.selector_ne_bot_iff]

/-- **The root lift**: candidate bountifulness at the root–top pair installs a lawful old root
into a lawful candidate ambient at any `N`-visible cap, retaining the ambient's cap reading. -/
theorem lift_root {u' : Cell DA → ExtOrd} (hu' : RespectsSemantics semA u')
    {w : Cell DQ → ExtOrd} (hw : RespectsSemantics semQ w) {γ : ExtOrd}
    (hγ : SelfVis X.req.N γ)
    (hagr : ∀ r : DQ.below X.root, min (w r.1) γ = min (u' (X.κ r).1) γ) :
    ∃ v' : Cell DQ → ExtOrd, RespectsSemantics semQ v' ∧
      (∀ r : DQ.below X.root, v' r.1 = u' (X.κ r).1) ∧ ∀ d, min (v' d) γ = min (w d) γ := by
  obtain ⟨q', hq', hcap, hface⟩ := X.bountiful X.root X.top X.root_mem X.top_mem X.root_le
    X.root_ne (fun d => u' (X.κ d).1) (fun d => w d.1) γ (X.hroot' u' hu') (hw.toBelow X.top)
    (hγ.mono X.top_le_N) (fun d => hagr d)
  refine ⟨fun d => q' ⟨d, X.below_top d⟩, RespectsSemantics.of_below_top X.below_top hq', ?_, ?_⟩
  · intro r
    exact hface r
  · intro d
    exact hcap ⟨d, X.below_top d⟩

/-- **The capped decoder** of a lawful old labelling at the cap: the exact capped shifter of its
locality at the cap's row, capped at the cap's label — a bounded map reading the donor as the
capped labelling on the distinguished class. -/
theorem decoder {u' : Cell DA → ExtOrd} (hu' : RespectsSemantics semA u')
    (hcls : InClass X.ZA u') :
    ∃ θ : ExtOrd → ExtOrd, BoundedMap X.req.N θ ∧ (∀ x, θ x ≤ u' X.req.C) ∧
      ∀ d, θ (X.e d) = min (X.req.sec u' d) (u' X.req.C) := by
  have hvis : SelfVis (DA.grade X.req.C) (u' X.req.C) := (hu'.orderly X.req.C).symm
  obtain ⟨τ, hbot, hmono, hread, hcomm, -⟩ := exists_exact_capped_shifter
    (D := DA.below (DA.cell X.req.C)) (grade := fun d => DA.grade d.1) (p := fun d => u' d.1)
    (c := ⟨X.req.C, GradedLe.refl _⟩) (fun d => d.2.2) hvis (hu'.locality X.req.C)
  have hvisN : SelfVis X.req.N (u' X.req.C) := by rwa [X.grade_C] at hvis
  refine ⟨fun x => min (τ x) (u' X.req.C), ⟨?_, ?_, ?_⟩, fun x => min_le_right _ _, ?_⟩
  · simp only [hbot]; exact min_eq_left bot_le
  · intro x y h; exact min_le_min_right _ (hmono h)
  · intro x k i hk hi
    rw [hcomm x k i (by rw [X.grade_C]; exact hk) hi, evr_min_of_selfVis hvisN hk hi]
  · intro d
    by_cases hd : d ∈ X.ZA
    · have h1 : X.e d = ⊥ := (X.e_bot d).mpr hd
      have h2 : u' d.1 = ⊥ := (hcls d).mpr hd
      simp only [h1, h2, hbot, Requests.sec_apply]
    · rw [X.e_eq d hd]
      change min (τ (semA.E X.req.C d)) (u' X.req.C) = min (u' d.1) (u' X.req.C)
      rw [hread d, min_assoc, min_self]

end RelativeData

end VaughtConjecture.Knight

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.BlockCode
section _Consolidated_011

/-! # The finite block-relabelling witness

The reviewer's notes7 (`mixed_proper_top_charts.md` §6, 2026-09-19): the encoding
`⊥ ↦ ⊥`, `μ + i ↦ λ_μ + i`, `⊤ ↦ h` of a candidate labelling by *source strips* must be a
bounded replacement-commuting map, so that the encoded candidate is lawful on its unchanged
rows (`map_respects_of_same_bottom_pattern`).

A **block code** assigns to every block (limit part) `μ` either no target (`Λ μ = none`: a
low block, sent to bottom) or a target strip `Λ μ = some λ`, monotonically, with the *listed*
blocks — those carrying requests — sent strictly increasingly.  On a listed block the offset
is kept up to `N`; on an unlisted block with a target the whole block is sent to `λ + N`, the
supremum of the listed image, which keeps the map monotone across the gaps.  Top goes to a
code `h` with finite part at least `R`, above every strip's `λ + N`.  The code commutes with
replacement through grade `R` (`boundedMap_code`): the top code need only be `R`-visible, so
the encoding is a grade-`R` witness, **not** a grade-`N` one — the candidate's grades must be
at most `R` (`q ≤ R < N`).

`BlockCode.ofFinset` builds a code from a finite set of listed blocks and a strip function
strictly increasing on them: every block is sent to the strip of the largest listed block
below it, and to nothing if there is none.

The code reflects bottom exactly on the blocks with a target (`code_ofOrd_eq_bot_iff`); the
candidate's values must avoid low blocks, which the requests arrange by listing every block
occurring in the candidate.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd SharpWitnessComposition

/-! ## Limit arithmetic -/

theorem limitPart_add_nat_of_limit {l : Ordinal.{0}} (hl : limitPart l = l) (n : ℕ) :
    limitPart (l + n) = l := by
  conv_lhs => rw [← hl]
  rw [limitPart_limitPart_add_nat, hl]

theorem finitePart_add_nat_of_limit {l : Ordinal.{0}} (hl : limitPart l = l) (n : ℕ) :
    finitePart (l + n) = n := by
  conv_lhs => rw [← hl]
  rw [finitePart_limitPart_add_nat]

/-- Below a larger limit, a limit plus any natural stays below. -/
theorem add_nat_lt_of_lt_limit {l l' : Ordinal.{0}} (hl : limitPart l = l)
    (hl' : limitPart l' = l') (h : l < l') (n : ℕ) : l + n < l' := by
  have h1 : limitPart l < limitPart l' := by rw [hl, hl']; exact h
  have h2 := limitPart_add_nat_le_of_lt h1 (n + 1)
  rw [hl, hl'] at h2
  refine lt_of_lt_of_le ?_ h2
  exact (add_lt_add_iff_left l).mpr (Nat.cast_lt.mpr (Nat.lt_succ_self n))

/-! ## Block codes -/

/-- **A block code**: target strips for blocks, the listed blocks, and the top code's block. -/
structure BlockCode where
  /-- The listed-offset bound. -/
  N : ℕ
  /-- The grade through which the code commutes; the top code's finite part. -/
  R : ℕ
  R_lt_N : R < N
  /-- The target strip of a block, if any. -/
  Λ : Ordinal.{0} → Option Ordinal.{0}
  /-- The listed blocks. -/
  listed : Ordinal.{0} → Prop
  [dec : DecidablePred listed]
  /-- The top code. -/
  htop : Ordinal.{0}
  R_le_htop : R ≤ finitePart htop
  Λ_limit : ∀ μ l, Λ μ = some l → limitPart l = l
  Λ_le : ∀ μ l, Λ μ = some l → l + N ≤ htop
  low_down : ∀ μ μ', μ ≤ μ' → Λ μ' = none → Λ μ = none
  Λ_mono : ∀ μ μ' l l', μ ≤ μ' → Λ μ = some l → Λ μ' = some l' → l ≤ l'
  Λ_strict : ∀ μ μ' l l', μ < μ' → listed μ' → Λ μ = some l → Λ μ' = some l' → l < l'

namespace BlockCode

variable (B : BlockCode)

attribute [instance] BlockCode.dec

/-- The offset kept on a value: its finite part up to `N` on a listed block, `N` otherwise. -/
noncomputable def off (a : Ordinal.{0}) : ℕ :=
  if B.listed (limitPart a) then min (finitePart a) B.N else B.N

theorem off_le_N (a : Ordinal.{0}) : B.off a ≤ B.N := by
  unfold off; split_ifs
  · exact min_le_right _ _
  · exact le_rfl

theorem off_of_listed {a : Ordinal.{0}} (h : B.listed (limitPart a)) :
    B.off a = min (finitePart a) B.N := by
  unfold off; exact ite_eq_left h

theorem off_of_not_listed {a : Ordinal.{0}} (h : ¬ B.listed (limitPart a)) : B.off a = B.N := by
  unfold off; exact ite_eq_right h

/-- The top code. -/
noncomputable def topCode : ExtOrd := ofOrd B.htop

/-- **The code.** -/
noncomputable def code (x : ExtOrd) : ExtOrd :=
  match x with
  | none => ⊥
  | some none => B.topCode
  | some (some a) =>
    match B.Λ (limitPart a) with
    | none => ⊥
    | some l => ofOrd (l + B.off a)

@[simp] theorem code_bot : B.code ⊥ = ⊥ := rfl

@[simp] theorem code_top : B.code ⊤ = B.topCode := rfl

theorem code_ofOrd_of_none {a : Ordinal.{0}} (h : B.Λ (limitPart a) = none) :
    B.code (ofOrd a) = ⊥ := by
  change (match B.Λ (limitPart a) with | none => ⊥ | some l => ofOrd (l + B.off a)) = ⊥
  rw [h]

theorem code_ofOrd_of_some {a l : Ordinal.{0}} (h : B.Λ (limitPart a) = some l) :
    B.code (ofOrd a) = ofOrd (l + B.off a) := by
  change (match B.Λ (limitPart a) with | none => ⊥ | some l => ofOrd (l + B.off a)) = _
  rw [h]

theorem code_ofOrd_eq_bot_iff (a : Ordinal.{0}) :
    B.code (ofOrd a) = ⊥ ↔ B.Λ (limitPart a) = none := by
  rcases h : B.Λ (limitPart a) with _ | l
  · simp [B.code_ofOrd_of_none h]
  · simp [B.code_ofOrd_of_some h]

/-- On a listed block with a target, a value with finite part at most `N` is sent to the
same offset on the target strip. -/
theorem code_listed {a l : Ordinal.{0}} (hl : B.listed (limitPart a))
    (h : B.Λ (limitPart a) = some l) (hfp : finitePart a ≤ B.N) :
    B.code (ofOrd a) = ofOrd (l + finitePart a) := by
  rw [B.code_ofOrd_of_some h, B.off_of_listed hl, min_eq_left hfp]

/-- The top code is `R`-visible. -/
theorem selfVis_topCode : SelfVis B.R B.topCode :=
  extVisibilityReplace_of_le_finitePart B.R_le_htop _

/-- Every strip value with offset at most `N` lies below the top code. -/
theorem strip_le_topCode {μ l : Ordinal.{0}} (h : B.Λ μ = some l) {n : ℕ} (hn : n ≤ B.N) :
    l + n ≤ B.htop :=
  (add_le_add_right (Nat.cast_le.mpr hn) _).trans (B.Λ_le μ l h)

/-! ## Monotonicity -/

theorem code_mono : Monotone B.code := by
  intro x y hxy
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [code_bot]; exact bot_le
  · have : y = ⊤ := top_le_iff.mp hxy
    rw [this]
  rcases ExtOrd.cases y with rfl | rfl | ⟨b, rfl⟩
  · exact absurd (le_bot_iff.mp hxy) (ofOrd_ne_bot a)
  · rw [code_top]
    rcases h : B.Λ (limitPart a) with _ | l
    · rw [B.code_ofOrd_of_none h]; exact bot_le
    · rw [B.code_ofOrd_of_some h, topCode, ofOrd_le_ofOrd]
      exact B.strip_le_topCode h (B.off_le_N a)
  rw [ofOrd_le_ofOrd] at hxy
  have hlp : limitPart a ≤ limitPart b := limitPart_mono hxy
  rcases ha : B.Λ (limitPart a) with _ | l
  · rw [B.code_ofOrd_of_none ha]; exact bot_le
  rcases hb : B.Λ (limitPart b) with _ | l'
  · exact absurd (B.low_down _ _ hlp hb) (by rw [ha]; exact Option.some_ne_none l)
  rw [B.code_ofOrd_of_some ha, B.code_ofOrd_of_some hb, ofOrd_le_ofOrd]
  have hll' : l ≤ l' := B.Λ_mono _ _ l l' hlp ha hb
  rcases hll'.lt_or_eq with hlt | heq
  · exact ((add_nat_lt_of_lt_limit (B.Λ_limit _ l ha) (B.Λ_limit _ l' hb) hlt _).trans_le
      le_self_add).le
  · subst heq
    apply add_le_add_right
    apply Nat.cast_le.mpr
    rcases hlp.lt_or_eq with hlt | heq
    · have hnl : ¬ B.listed (limitPart b) := fun hl =>
        lt_irrefl l (B.Λ_strict _ _ l l hlt hl ha hb)
      rw [B.off_of_not_listed hnl]
      exact B.off_le_N a
    · have hfp : finitePart a ≤ finitePart b := finitePart_le_of_le_of_limitPart_eq hxy heq
      unfold off
      rw [heq]
      split_ifs
      · exact min_le_min_right _ hfp
      · exact le_rfl

/-! ## Commutation with replacement through grade `R` -/

theorem code_comm (x : ExtOrd) (k i : ℕ) (hk : k ≤ B.R) (hi : i ≤ k) :
    B.code (extVisibilityReplace x k i) = extVisibilityReplace (B.code x) k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot, code_bot, extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top, code_top, topCode,
      extVisibilityReplace_of_le_finitePart (hk.trans B.R_le_htop)]
  by_cases hfp : k ≤ finitePart a
  · rw [extVisibilityReplace_of_le_finitePart hfp]
    rcases h : B.Λ (limitPart a) with _ | l
    · rw [B.code_ofOrd_of_none h, extVisibilityReplace_bot]
    · rw [B.code_ofOrd_of_some h]
      refine (extVisibilityReplace_of_le_finitePart ?_ _).symm
      rw [finitePart_add_nat_of_limit (B.Λ_limit _ l h)]
      unfold off
      split_ifs
      · exact le_min hfp (hk.trans B.R_lt_N.le)
      · exact hk.trans B.R_lt_N.le
  · have hfp' := not_le.mp hfp
    rw [extVisibilityReplace_of_finitePart_lt hfp']
    rcases h : B.Λ (limitPart a) with _ | l
    · have h' : B.Λ (limitPart (limitPart a + i)) = none := by
        rw [limitPart_limitPart_add_nat]; exact h
      rw [B.code_ofOrd_of_none h, B.code_ofOrd_of_none h', extVisibilityReplace_bot]
    · have h' : B.Λ (limitPart (limitPart a + i)) = some l := by
        rw [limitPart_limitPart_add_nat]; exact h
      rw [B.code_ofOrd_of_some h, B.code_ofOrd_of_some h']
      have hlim := B.Λ_limit _ l h
      by_cases hl : B.listed (limitPart a)
      · have hl' : B.listed (limitPart (limitPart a + i)) := by
          rw [limitPart_limitPart_add_nat]; exact hl
        rw [B.off_of_listed hl, B.off_of_listed hl', finitePart_limitPart_add_nat,
          min_eq_left (hfp'.le.trans (hk.trans B.R_lt_N.le)),
          min_eq_left ((hi.trans hk).trans B.R_lt_N.le),
          extVisibilityReplace_of_finitePart_lt
            (by rw [finitePart_add_nat_of_limit hlim]; exact hfp'),
          limitPart_add_nat_of_limit hlim]
      · have hl' : ¬ B.listed (limitPart (limitPart a + i)) := by
          rw [limitPart_limitPart_add_nat]; exact hl
        rw [B.off_of_not_listed hl, B.off_of_not_listed hl',
          extVisibilityReplace_of_le_finitePart
            (by rw [finitePart_add_nat_of_limit hlim]; exact hk.trans B.R_lt_N.le)]

/-- **The code is a bounded replacement-commuting map through grade `R`.** -/
theorem boundedMap_code : BoundedMap B.R B.code where
  bot := B.code_bot
  mono := B.code_mono
  comm := B.code_comm

/-! ## Construction from a finite set of listed blocks -/

section OfFinset

variable (N R : ℕ) (hR : R < N) (S : Finset Ordinal.{0}) (strip : Ordinal.{0} → Ordinal.{0})
  (htop : Ordinal.{0})

open Classical in
/-- The target of a block: the strip of the largest listed block at or below it. -/
noncomputable def targetOf (μ : Ordinal.{0}) : Option Ordinal.{0} :=
  if h : (S.filter fun μ' => μ' ≤ μ).Nonempty then some (strip ((S.filter fun μ' => μ' ≤ μ).max' h))
  else none

open Classical in
theorem targetOf_eq_none_iff (μ : Ordinal.{0}) :
    targetOf S strip μ = none ↔ ¬ (S.filter fun μ' => μ' ≤ μ).Nonempty := by
  unfold targetOf
  split_ifs with h
  · simp [h]
  · simp [h]

open Classical in
theorem targetOf_eq_some {μ : Ordinal.{0}} (h : (S.filter fun μ' => μ' ≤ μ).Nonempty) :
    targetOf S strip μ = some (strip ((S.filter fun μ' => μ' ≤ μ).max' h)) := by
  unfold targetOf
  rw [dite_eq_left h]

open Classical in
/-- The largest listed block at or below `μ` is listed, at most `μ`, and above every listed
block at most `μ`. -/
theorem max'_filter_spec {μ : Ordinal.{0}} (h : (S.filter fun μ' => μ' ≤ μ).Nonempty) :
    (S.filter fun μ' => μ' ≤ μ).max' h ∈ S ∧ (S.filter fun μ' => μ' ≤ μ).max' h ≤ μ ∧
      ∀ μ' ∈ S, μ' ≤ μ → μ' ≤ (S.filter fun μ' => μ' ≤ μ).max' h := by
  have hm := Finset.max'_mem _ h
  rw [Finset.mem_filter] at hm
  refine ⟨hm.1, hm.2, fun μ' hμ' hle => ?_⟩
  have hmem : μ' ∈ S.filter fun ν => ν ≤ μ := Finset.mem_filter.mpr ⟨hμ', hle⟩
  exact Finset.le_max' _ _ hmem

open Classical in
/-- **A block code from a finite set of listed blocks** with a strip function strictly
increasing on them, limit-valued, and with `strip μ + N ≤ htop`. -/
noncomputable def ofFinset (hlim : ∀ μ ∈ S, limitPart (strip μ) = strip μ)
    (hle : ∀ μ ∈ S, strip μ + N ≤ htop) (hstrict : ∀ μ ∈ S, ∀ μ' ∈ S, μ < μ' → strip μ < strip μ')
    (hRtop : R ≤ finitePart htop) : BlockCode where
  N := N
  R := R
  R_lt_N := hR
  Λ := targetOf S strip
  listed := fun μ => μ ∈ S
  dec := fun _ => Classical.propDecidable _
  htop := htop
  R_le_htop := hRtop
  Λ_limit := by
    intro μ l hl
    by_cases h : (S.filter fun μ' => μ' ≤ μ).Nonempty
    · rw [targetOf_eq_some S strip h, Option.some.injEq] at hl
      rw [← hl]
      exact hlim _ (max'_filter_spec S h).1
    · rw [(targetOf_eq_none_iff S strip μ).mpr h] at hl
      exact absurd hl (Option.some_ne_none l).symm
  Λ_le := by
    intro μ l hl
    by_cases h : (S.filter fun μ' => μ' ≤ μ).Nonempty
    · rw [targetOf_eq_some S strip h, Option.some.injEq] at hl
      rw [← hl]
      exact hle _ (max'_filter_spec S h).1
    · rw [(targetOf_eq_none_iff S strip μ).mpr h] at hl
      exact absurd hl (Option.some_ne_none l).symm
  low_down := by
    intro μ μ' hμμ' hnone
    rw [targetOf_eq_none_iff] at hnone ⊢
    intro ⟨ν, hν⟩
    rw [Finset.mem_filter] at hν
    exact hnone ⟨ν, Finset.mem_filter.mpr ⟨hν.1, hν.2.trans hμμ'⟩⟩
  Λ_mono := by
    intro μ μ' l l' hμμ' hl hl'
    by_cases h : (S.filter fun ν => ν ≤ μ).Nonempty
    swap
    · rw [(targetOf_eq_none_iff S strip μ).mpr h] at hl
      exact absurd hl (Option.some_ne_none l).symm
    by_cases h' : (S.filter fun ν => ν ≤ μ').Nonempty
    swap
    · rw [(targetOf_eq_none_iff S strip μ').mpr h'] at hl'
      exact absurd hl' (Option.some_ne_none l').symm
    rw [targetOf_eq_some S strip h, Option.some.injEq] at hl
    rw [targetOf_eq_some S strip h', Option.some.injEq] at hl'
    rw [← hl, ← hl']
    obtain ⟨hm1, hm2, -⟩ := max'_filter_spec S h
    obtain ⟨hm1', -, hm3'⟩ := max'_filter_spec S h'
    have hle' := hm3' _ hm1 (hm2.trans hμμ')
    rcases hle'.lt_or_eq with hlt | heq
    · exact (hstrict _ hm1 _ hm1' hlt).le
    · rw [heq]
  Λ_strict := by
    intro μ μ' l l' hμμ' hμ'S hl hl'
    by_cases h : (S.filter fun ν => ν ≤ μ).Nonempty
    swap
    · rw [(targetOf_eq_none_iff S strip μ).mpr h] at hl
      exact absurd hl (Option.some_ne_none l).symm
    have h' : (S.filter fun ν => ν ≤ μ').Nonempty := ⟨μ', Finset.mem_filter.mpr ⟨hμ'S, le_rfl⟩⟩
    rw [targetOf_eq_some S strip h, Option.some.injEq] at hl
    rw [targetOf_eq_some S strip h', Option.some.injEq] at hl'
    rw [← hl, ← hl']
    obtain ⟨hm1, hm2, -⟩ := max'_filter_spec S h
    obtain ⟨hm1', -, hm3'⟩ := max'_filter_spec S h'
    have hmax' : (S.filter fun ν => ν ≤ μ').max' h' = μ' :=
      le_antisymm (max'_filter_spec S h').2.1 (hm3' _ hμ'S le_rfl)
    rw [hmax']
    exact hstrict _ hm1 _ hμ'S (hm2.trans_lt hμμ')

/-- A listed block's target is its own strip. -/
theorem ofFinset_Λ_listed (hlim : ∀ μ ∈ S, limitPart (strip μ) = strip μ)
    (hle : ∀ μ ∈ S, strip μ + N ≤ htop)
    (hstrict : ∀ μ ∈ S, ∀ μ' ∈ S, μ < μ' → strip μ < strip μ')
    (hRtop : R ≤ finitePart htop) {μ : Ordinal.{0}} (hμ : μ ∈ S) :
    (ofFinset N R hR S strip htop hlim hle hstrict hRtop).Λ μ = some (strip μ) := by
  classical
  have h : (S.filter fun ν => ν ≤ μ).Nonempty := ⟨μ, Finset.mem_filter.mpr ⟨hμ, le_rfl⟩⟩
  change targetOf S strip μ = some (strip μ)
  rw [targetOf_eq_some S strip h]
  congr 2
  exact le_antisymm (max'_filter_spec S h).2.1 ((max'_filter_spec S h).2.2 _ hμ le_rfl)

theorem ofFinset_listed (hlim : ∀ μ ∈ S, limitPart (strip μ) = strip μ)
    (hle : ∀ μ ∈ S, strip μ + N ≤ htop)
    (hstrict : ∀ μ ∈ S, ∀ μ' ∈ S, μ < μ' → strip μ < strip μ')
    (hRtop : R ≤ finitePart htop) (μ : Ordinal.{0}) :
    (ofFinset N R hR S strip htop hlim hle hstrict hRtop).listed μ ↔ μ ∈ S := Iff.rfl

end OfFinset

end BlockCode

end VaughtConjecture.Knight

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.PositiveFloor
section _Consolidated_012

/-! # The common visible positive floor, and bottom-reflecting transport on long rows

The reviewer's notes5 (`plan13.md` §2, 2026-09-18).  For a nonbottom `K`-visible `w`, the
**positive floor** `F_w x = ⊥` if `x = ⊥`, `max x w` otherwise, is a bottom-reflecting
normalized grade-`K` witness (`witness_positiveFloor`): replacement at any grade at most `K`
commutes with it (`positiveFloor_evr`), because replacement is monotone and fixes `w`.  The
visibility of `w` at `K` is what makes one common floor respect every active grade below `K`;
a floor visible only at a lower grade would not.

**Transport on unchanged long rows** (`map_respects_of_bottom_reflecting`,
`positiveFloor_respects`): a bounded replacement-commuting, bottom-reflecting scalar image of a
lawful section is lawful — from the ported source-block theorem
`map_respects_iff_rowBlockBottom`, since a bottom-reflecting map preserves the row-block bottom
law.  No source-shortness is assumed.  Also `flat_section`: replacing every positive value of a
lawful section by one `K`-visible `w` is lawful (a cap at a visible value).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

/-! ## The floor -/

/-- The positive floor at `w`. -/
noncomputable def positiveFloor (w x : ExtOrd) : ExtOrd := if x = ⊥ then ⊥ else max x w

theorem positiveFloor_bot (w : ExtOrd) : positiveFloor w ⊥ = ⊥ := ite_eq_left rfl

theorem positiveFloor_of_ne {w x : ExtOrd} (hx : x ≠ ⊥) : positiveFloor w x = max x w :=
  ite_eq_right hx

theorem positiveFloor_eq_bot_iff {w x : ExtOrd} : positiveFloor w x = ⊥ ↔ x = ⊥ := by
  constructor
  · intro h
    by_contra hx
    rw [positiveFloor_of_ne hx] at h
    exact hx (le_bot_iff.mp ((le_max_left x w).trans h.le))
  · rintro rfl; exact positiveFloor_bot w

theorem positiveFloor_mono (w : ExtOrd) : Monotone (positiveFloor w) := by
  intro x y hxy
  by_cases hx : x = ⊥
  · rw [hx, positiveFloor_bot]; exact bot_le
  · have hy : y ≠ ⊥ := fun h => hx (le_bot_iff.mp (h ▸ hxy))
    rw [positiveFloor_of_ne hx, positiveFloor_of_ne hy]
    exact max_le_max hxy le_rfl

theorem le_positiveFloor {w x : ExtOrd} (hx : x ≠ ⊥) : w ≤ positiveFloor w x := by
  rw [positiveFloor_of_ne hx]; exact le_max_right _ _

theorem self_le_positiveFloor (w x : ExtOrd) : x ≤ positiveFloor w x := by
  by_cases hx : x = ⊥
  · rw [hx]; exact bot_le
  · rw [positiveFloor_of_ne hx]; exact le_max_left _ _

theorem positiveFloor_of_le {w x : ExtOrd} (hx : x ≠ ⊥) (h : w ≤ x) : positiveFloor w x = x := by
  rw [positiveFloor_of_ne hx]; exact max_eq_left h

/-- **Replacement commutes with the floor** at every grade at most the floor's visibility. -/
theorem positiveFloor_evr {w : ExtOrd} {K : ℕ} (hw : SelfVis K w) {k i : ℕ} (hk : k ≤ K)
    (hi : i ≤ k) (x : ExtOrd) :
    positiveFloor w (extVisibilityReplace x k i) =
      extVisibilityReplace (positiveFloor w x) k i := by
  by_cases hx : x = ⊥
  · rw [hx, extVisibilityReplace_bot, positiveFloor_bot, extVisibilityReplace_bot]
  · have hne : extVisibilityReplace x k i ≠ ⊥ := fun h => hx ((evr_eq_bot_iff k i).mp h)
    rw [positiveFloor_of_ne hne, positiveFloor_of_ne hx, (evr_monotone k i hi).map_max,
      evr_eq_self_of_selfVis (hw.mono hk) i]

/-- **The positive floor is a normalized grade-`K` witness.** -/
theorem witness_positiveFloor {w : ExtOrd} {K : ℕ} (hw : SelfVis K w) :
    Witness (gTop K) (positiveFloor w) where
  anti := (witness_id K).anti
  vis := (witness_id K).vis
  bot := positiveFloor_bot w
  mono := positiveFloor_mono w
  clause5 α k hle i hi := by
    by_cases hk : k ≤ K
    · exact positiveFloor_evr hw hk hi α
    · have h0 : positiveFloor w α = ⊥ := by
        rw [gTop, ite_eq_right hk] at hle
        exact le_bot_iff.mp hle
      have hα : α = ⊥ := positiveFloor_eq_bot_iff.mp h0
      rw [hα, extVisibilityReplace_bot, positiveFloor_bot, extVisibilityReplace_bot]

theorem boundedMap_positiveFloor {w : ExtOrd} {K : ℕ} (hw : SelfVis K w) :
    BoundedMap K (positiveFloor w) :=
  boundedMap_of_witness (witness_positiveFloor hw)

/-! ## Transport on unchanged long rows -/

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}

/-- **Bottom-reflecting transport**: a bounded replacement-commuting, bottom-reflecting scalar
image of a lawful section is lawful on the unchanged rows. -/
theorem map_respects_of_bottom_reflecting {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    {ν : ExtOrd → ExtOrd} (hν : BoundedMap K ν) (hrefl : ∀ x, ν x = ⊥ → x = ⊥) :
    RespectsSemanticsBelow sem BJ (fun d => ν (r d)) := by
  refine (map_respects_iff_rowBlockBottom hr hK hν).mpr ?_
  intro c d e hb hz
  have h0 := rowBlockBottom_of_respects hr c d e hb
  change min (ν (r (CellScheme.below.incl c d))) (ν (r c)) = ⊥ at hz
  change min (ν (r (CellScheme.below.incl c e))) (ν (r c)) = ⊥
  rw [← hν.mono.map_min] at hz ⊢
  rw [h0 (hrefl _ hz), hν.bot]

/-- **The floor transports lawfulness** through grade `K` on arbitrary unchanged rows. -/
theorem positiveFloor_respects {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    {w : ExtOrd} (hw : SelfVis K w) :
    RespectsSemanticsBelow sem BJ (fun d => positiveFloor w (r d)) :=
  map_respects_of_bottom_reflecting hr hK (boundedMap_positiveFloor hw)
    (fun _ h => positiveFloor_eq_bot_iff.mp h)

/-- The whole-labelling form, on a scheme dominated by a top index. -/
theorem positiveFloor_respects_whole {top : Finset ι × ℕ} (htop : ∀ d, GradedLe (D.cell d) top)
    {r : Cell D → ExtOrd} (hr : RespectsSemantics sem r) {K : ℕ} (hK : top.2 ≤ K) {w : ExtOrd}
    (hw : SelfVis K w) : RespectsSemantics sem (fun d => positiveFloor w (r d)) :=
  RespectsSemantics.of_below_top htop
    (positiveFloor_respects (hr.toBelow top) (fun d => d.2.2.trans hK) hw)

/-- **The flat section**: capping every value at a `K`-visible `w` is lawful; on a section whose
positive values are all at least `w` this replaces every positive value by `w`. -/
theorem flat_section {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} (hK : BJ.2 ≤ K) {w : ExtOrd}
    (hw : SelfVis K w) :
    RespectsSemanticsBelow sem BJ (fun d => min (r d) w) ∧
      ∀ d, w ≤ r d → min (r d) w = w :=
  ⟨hr.gradeCap (fun _ => w) (fun _ _ _ => le_rfl) (fun _ hk => hw.mono (hk.trans hK)),
    fun _ h => min_eq_right h⟩

end VaughtConjecture.Knight

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.RelativeLift
section _Consolidated_013

-- Ported from V-C 4d2e8cb. Only the unrelated model-side GuardActivation
-- import is removed; its scalar cancellation helper is proved locally.

/-! # The relative lifting theorem from one lawful reference template

The reviewer's notes3 relative lifting lemma (`guarded_probe_construction.md` §4), in full:
**every allowed pair has every relative old-face lift.**  Given an allowed pair `(u, v)`
(`RelativeData.Allowed`) and an arbitrary lawful replacement `u'` of the entire old face
agreeing with `u` below an `N`-visible cap `γ`, there is a lawful candidate labelling `v'`
with the literal root `u'|_B`, the same `γ`-reading as `v`, and `(u', v')` allowed
(`relative_lift`).  The four cases:

* **Case 0** — `u'` is outside the distinguished bottom-pattern class: install the new root by
  the candidate's bountifulness at `γ`; correctness is vacuous (`lift_case0`).
* **Case 1** — `u'` in the class, `c' = u'(C) ≤ γ`: the same lift; every relation at `c'` is
  retained since `c' ≤ γ`, `c'` is `N`-visible, and the references agree at `c'`
  (`correct_of_cap_le`).
* **Case 2** — in the class, `c' > γ`, high values requested, `d' = d(u') < γ`: the frame puts
  every exact value below `γ`, so the lift at `γ` fixes them literally; the high values keep a
  reading at least `d'` (`correct_of_dOf_lt`).
* **Case 3** — in the class, `c' > γ`, and no high values or `γ ≤ d'`: the **template image**
  `w = θ ∘ V` under the capped decoder of `u'` at the cap is lawful by same-bottom-pattern
  transport (long rows harmless: every reference is nonbottom in the class), has the
  `γ`-reading of `v`, and its root is `u'|_B ∧ c'`; the candidate's bountifulness at `c'`
  restores the literal root, retaining every `c'`-reading and hence the `γ`-reading
  (`template_image_respects`, `lift_case3`).  At `γ = ⊥` the `γ`-agreement is trivial and
  the lawfulness of `w` comes from its bottom pattern, not from a positive-cap argument.

The proof uses the **original candidate's** bountifulness and the template only; no
controller is added and no row changed.  Existence of the template and existence of the
legal guarded probe are separate conclusions, not supplied here.

**General cap (notes7).**  The cap is a full-scope grade-`N` cell of a possibly larger private
context; the pattern test, the donor and the decoder live on its lower domain, and the
correctness relations read only cells there (`Requests.sec`).  The marker reads at offset
`R < N`.  Cells above the cap are carried along untouched by `u'`, which is a lawful labelling
of the whole private scheme.  The selector's cap is retained by every lift
(`RelativeData.selector_cap_agree`).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

/-! ## Meets under nested caps -/

theorem min_cap_of_le {x x' c' γ : ExtOrd} (h : c' ≤ γ) (hag : min x γ = min x' γ) :
    min x c' = min x' c' := by
  calc min x c' = min (min x γ) c' := by rw [min_assoc, min_eq_right h]
    _ = min (min x' γ) c' := by rw [hag]
    _ = min x' c' := by rw [min_assoc, min_eq_right h]

theorem min_min_of_le {x c c' : ExtOrd} (h : c' ≤ c) : min (min x c) c' = min x c' := by
  rw [min_assoc, min_eq_right h]

/-- `min e c = v` with `v < c` forces `e = v`. -/
theorem eq_of_min_eq_of_lt' {e c v : ExtOrd} (h : min e c = v) (hv : v < c) : e = v :=
by
  rcases le_total e c with he | he
  · simpa only [min_eq_left he] using h
  · exact (hv.ne ((min_eq_right he).symm.trans h).symm).elim

namespace RelativeData

variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ] {A : Finset ιA} {Q : Finset ιQ}
  {DA : CellScheme A} {semA : Semantics DA} {DQ : CellScheme Q} {semQ : Semantics DQ}
  (X : RelativeData DA semA DQ semQ)

theorem tOf_eq (u : Cell DA → ExtOrd) (f : Cell DQ) : X.req.tOf (X.req.sec u) f =
    min (extVisibilityReplace (u (X.req.ρ f).1) X.req.N (X.req.off f)) (u X.req.C) := rfl

theorem dOf_eq (u : Cell DA → ExtOrd) : X.req.dOf (X.req.sec u) =
    min (extVisibilityReplace (u X.req.a.1) X.req.N X.req.R) (u X.req.C) := rfl

/-- The correctness relations of a whole old labelling, read at the cap's label. -/
theorem correct_sec_iff (u : Cell DA → ExtOrd) (v : Cell DQ → ExtOrd) :
    X.req.Correct (X.req.sec u) v ↔
      (∀ z ∈ X.req.Z, min (v z) (u X.req.C) = ⊥) ∧
      (∀ f ∈ X.req.F, min (v f) (u X.req.C) = X.req.tOf (X.req.sec u) f) ∧
      ∀ y ∈ X.req.T, X.req.dOf (X.req.sec u) ≤ min (v y) (u X.req.C) := Iff.rfl

theorem R_le_N : X.req.R ≤ X.req.N := X.req.R_lt_N.le

/-- The cap's label is `N`-visible. -/
theorem cap_selfVis {u : Cell DA → ExtOrd} (hu : RespectsSemantics semA u) :
    SelfVis X.req.N (u X.req.C) := by
  have := (hu.orderly X.req.C).symm
  rwa [X.grade_C] at this

/-! ## Case 0 -/

/-- **Case 0**: outside the class, the root lift at `γ` suffices. -/
theorem lift_case0 {u v u' : _} (hall : X.Allowed u v) (hu' : RespectsSemantics semA u')
    {γ : ExtOrd} (hγ : SelfVis X.req.N γ) (hag : ∀ d, min (u' d) γ = min (u d) γ)
    (hcls : ¬ InClass X.ZA u') :
    ∃ v' : Cell DQ → ExtOrd, X.Allowed u' v' ∧ ∀ d, min (v' d) γ = min (v d) γ := by
  obtain ⟨-, hv, hroot, -⟩ := hall
  obtain ⟨v', hv', hr', hcap⟩ := X.lift_root hu' hv hγ
    (fun r => by rw [hroot r]; exact (hag _).symm)
  exact ⟨v', ⟨hu', hv', hr', fun h => absurd h hcls⟩, hcap⟩

/-! ## Case 1 -/

/-- **Case 1**: in the class with `c' ≤ γ`, correctness transfers to any `γ`-agreeing lift. -/
theorem correct_of_cap_le {u v u' v' : _} (hu' : RespectsSemantics semA u')
    (hC : X.req.Correct (X.req.sec u) v) {γ : ExtOrd} (hag : ∀ d, min (u' d) γ = min (u d) γ)
    (hc'γ : u' X.req.C ≤ γ) (hcap : ∀ d, min (v' d) γ = min (v d) γ) :
    X.req.Correct (X.req.sec u') v' := by
  rw [X.correct_sec_iff] at hC ⊢
  have hvisc' := X.cap_selfVis hu'
  have hc'c : u' X.req.C ≤ u X.req.C := by
    have h := hag X.req.C
    rw [min_eq_left hc'γ] at h
    exact h.trans_le (min_le_left _ _)
  refine ⟨?_, ?_, ?_⟩
  · intro z hz
    rw [min_cap_of_le hc'γ (hcap z), ← min_min_of_le hc'c, hC.1 z hz]
    exact min_eq_left bot_le
  · intro f hf
    have hi := X.off_lt f hf
    have e3 : min (u (X.req.ρ f).1) (u' X.req.C) = min (u' (X.req.ρ f).1) (u' X.req.C) :=
      (min_cap_of_le hc'γ (hag (X.req.ρ f).1)).symm
    rw [min_cap_of_le hc'γ (hcap f), ← min_min_of_le hc'c, hC.2.1 f hf, X.tOf_eq, X.tOf_eq,
      min_min_of_le hc'c, ← evr_min_of_selfVis hvisc' le_rfl hi, e3,
      evr_min_of_selfVis hvisc' le_rfl hi]
  · intro y hy
    have e1 : min (v' y) (u' X.req.C) = min (min (v y) (u X.req.C)) (u' X.req.C) :=
      (min_cap_of_le hc'γ (hcap y)).trans (min_min_of_le hc'c).symm
    have e2 : X.req.dOf (X.req.sec u') = min (X.req.dOf (X.req.sec u)) (u' X.req.C) := by
      rw [X.dOf_eq, X.dOf_eq, ← evr_min_of_selfVis hvisc' le_rfl X.R_le_N,
        min_cap_of_le hc'γ (hag X.req.a.1), evr_min_of_selfVis hvisc' le_rfl X.R_le_N,
        min_min_of_le hc'c]
    rw [e1, e2]
    exact min_le_min_right _ (hC.2.2 y hy)

/-! ## Case 2 -/

/-- **Case 2**: in the class with `c' > γ`, high values requested, and `d' < γ`: the frame
fixes every exact value below `γ`, so correctness transfers to any `γ`-agreeing lift. -/
theorem correct_of_dOf_lt {u v u' v' : _}
    (hcls : InClass X.ZA u) (hC : X.req.Correct (X.req.sec u) v) {γ : ExtOrd}
    (hγ : SelfVis X.req.N γ) (hag : ∀ d, min (u' d) γ = min (u d) γ)
    (hγc' : γ < u' X.req.C) (hd' : X.req.dOf (X.req.sec u') < γ)
    (hframe' : ∀ f ∈ X.req.F, X.req.tOf (X.req.sec u') f ≤ X.req.dOf (X.req.sec u'))
    (hcap : ∀ d, min (v' d) γ = min (v d) γ) :
    X.req.Correct (X.req.sec u') v' := by
  rw [X.correct_sec_iff] at hC ⊢
  have hcne : u X.req.C ≠ ⊥ := X.cap_ne_bot hcls
  have hγne : γ ≠ ⊥ := ne_bot_of_gt hd'
  have hcγ : γ ≤ u X.req.C := by
    have h := hag X.req.C
    rw [min_eq_right hγc'.le] at h
    exact min_eq_right_iff.mp h.symm
  -- `d' = R_{N,R}(u' a)` and `u a = u' a`
  have hd'eq : X.req.dOf (X.req.sec u') =
      extVisibilityReplace (u' X.req.a.1) X.req.N X.req.R := by
    rw [X.dOf_eq] at hd' ⊢
    rcases le_total (extVisibilityReplace (u' X.req.a.1) X.req.N X.req.R) (u' X.req.C)
      with h | h
    · rw [min_eq_left h]
    · rw [min_eq_right h] at hd'; exact absurd (hγc'.trans hd') (lt_irrefl _)
  have hua : u X.req.a.1 = u' X.req.a.1 := by
    have hlt : u' X.req.a.1 < γ := lt_of_evr_lt hγ (hd'eq ▸ hd')
    have h := hag X.req.a.1
    rw [min_eq_left hlt.le] at h
    exact eq_of_min_eq_of_lt' h.symm hlt
  have hdu : X.req.dOf (X.req.sec u) = X.req.dOf (X.req.sec u') := by
    rw [X.dOf_eq, hua, hd'eq]
    exact min_eq_left ((hd'eq ▸ hd').le.trans hcγ)
  refine ⟨?_, ?_, ?_⟩
  · intro z hz
    have hvz : v z = ⊥ := by
      rcases min_eq_bot.mp (hC.1 z hz) with h | h
      · exact h
      · exact absurd h hcne
    have h := hcap z
    rw [hvz, min_eq_left bot_le] at h
    rcases min_eq_bot.mp h with h' | h'
    · rw [h']; exact min_eq_left bot_le
    · exact absurd h' hγne
  · intro f hf
    have ht' : X.req.tOf (X.req.sec u') f < γ := (hframe' f hf).trans_lt hd'
    have ht'eq : X.req.tOf (X.req.sec u') f =
        extVisibilityReplace (u' (X.req.ρ f).1) X.req.N (X.req.off f) := by
      rw [X.tOf_eq] at ht' ⊢
      rcases le_total (extVisibilityReplace (u' (X.req.ρ f).1) X.req.N (X.req.off f))
        (u' X.req.C) with h | h
      · rw [min_eq_left h]
      · rw [min_eq_right h] at ht'; exact absurd (hγc'.trans ht') (lt_irrefl _)
    have huρ : u (X.req.ρ f).1 = u' (X.req.ρ f).1 := by
      have hlt : u' (X.req.ρ f).1 < γ := lt_of_evr_lt hγ (ht'eq ▸ ht')
      have h := hag (X.req.ρ f).1
      rw [min_eq_left hlt.le] at h
      exact eq_of_min_eq_of_lt' h.symm hlt
    have htu : X.req.tOf (X.req.sec u) f = X.req.tOf (X.req.sec u') f := by
      rw [X.tOf_eq, huρ, ht'eq]
      exact min_eq_left ((ht'eq ▸ ht').le.trans hcγ)
    have hvf : v f = X.req.tOf (X.req.sec u') f :=
      eq_of_min_eq_of_lt' ((hC.2.1 f hf).trans htu) (ht'.trans_le hcγ)
    have hv'f : v' f = X.req.tOf (X.req.sec u') f := by
      have h := hcap f
      rw [hvf, min_eq_left ht'.le] at h
      exact eq_of_min_eq_of_lt' h ht'
    rw [hv'f]
    exact min_eq_left (ht'.trans hγc').le
  · intro y hy
    have h1 : X.req.dOf (X.req.sec u') ≤ v y :=
      hdu ▸ (hC.2.2 y hy).trans (min_le_left _ _)
    have h2 : X.req.dOf (X.req.sec u') ≤ min (v' y) γ := by
      rw [hcap y]; exact le_min h1 hd'.le
    exact le_min (h2.trans (min_le_left _ _)) (hd'.trans hγc').le

/-! ## Case 3: the template image -/

section Template

variable {u' : Cell DA → ExtOrd} (hu' : RespectsSemantics semA u') (hcls' : InClass X.ZA u')
  {θ : ExtOrd → ExtOrd} (hθ : BoundedMap X.req.N θ) (hθle : ∀ x, θ x ≤ u' X.req.C)
  (hθe : ∀ d, θ (X.e d) = min (X.req.sec u' d) (u' X.req.C))

include hθ in
theorem θ_min (x y : ExtOrd) : θ (min x y) = min (θ x) (θ y) := hθ.mono.map_min

include hθ in
theorem θ_evr (x : ExtOrd) {i : ℕ} (hi : i ≤ X.req.N) :
    θ (extVisibilityReplace x X.req.N i) = extVisibilityReplace (θ x) X.req.N i :=
  hθ.comm x X.req.N i le_rfl hi

include hθe in
theorem θ_cap : θ (X.e X.req.capCell) = u' X.req.C := by
  rw [hθe, Requests.sec_capCell, min_self]

theorem tOf_e_eq (f : Cell DQ) : X.req.tOf X.e f =
    min (extVisibilityReplace (X.e (X.req.ρ f)) X.req.N (X.req.off f)) (X.e X.req.capCell) := rfl

theorem dOf_e_eq : X.req.dOf X.e =
    min (extVisibilityReplace (X.e X.req.a) X.req.N X.req.R) (X.e X.req.capCell) := rfl

include hu' hθ hθe in
/-- The decoder sends `t_f(e)` to `t_f(u')`. -/
theorem θ_tOf {f : Cell DQ} (hf : f ∈ X.req.F) :
    θ (X.req.tOf X.e f) = X.req.tOf (X.req.sec u') f := by
  rw [X.tOf_e_eq, X.tOf_eq, θ_min X hθ, θ_evr X hθ _ (X.off_lt f hf), θ_cap X hθe, hθe,
    Requests.sec_apply, evr_min_of_selfVis (X.cap_selfVis hu') le_rfl (X.off_lt f hf),
    min_assoc, min_self]

include hu' hθ hθe in
/-- The decoder sends `d(e)` to `d(u')`. -/
theorem θ_dOf : θ (X.req.dOf X.e) = X.req.dOf (X.req.sec u') := by
  rw [X.dOf_e_eq, X.dOf_eq, θ_min X hθ, θ_evr X hθ _ X.R_le_N, θ_cap X hθe, hθe,
    Requests.sec_apply, evr_min_of_selfVis (X.cap_selfVis hu') le_rfl X.R_le_N, min_assoc,
    min_self]

include hu' hθ hθe in
/-- The frame inequalities transport to `u'`. -/
theorem frame_transport (hT : X.req.T.Nonempty) {f : Cell DQ} (hf : f ∈ X.req.F) :
    X.req.tOf (X.req.sec u') f ≤ X.req.dOf (X.req.sec u') := by
  rw [← θ_tOf X hu' hθ hθe hf, ← θ_dOf X hu' hθ hθe]
  exact hθ.mono (X.frame hT f hf)

include hu' hθ hθe in
/-- On the exact requests, the template image reads `t_f(u')` under the cap. -/
theorem image_tOf {f : Cell DQ} (hf : f ∈ X.req.F) :
    min (θ (X.V f)) (u' X.req.C) = X.req.tOf (X.req.sec u') f := by
  rw [← θ_cap X hθe, ← θ_min X hθ, X.V_correct.2.1 f hf, θ_tOf X hu' hθ hθe hf]

include hu' hθ hθe in
/-- On the high requests, the template image reads at least `d(u')` under the cap. -/
theorem image_dOf {y : Cell DQ} (hy : y ∈ X.req.T) :
    X.req.dOf (X.req.sec u') ≤ min (θ (X.V y)) (u' X.req.C) := by
  rw [← θ_cap X hθe, ← θ_min X hθ, ← θ_dOf X hu' hθ hθe]
  exact hθ.mono (X.V_correct.2.2 y hy)

/-- The template is bottom on the requested-bottom cells. -/
theorem V_bot {z : Cell DQ} (hz : z ∈ X.req.Z) : X.V z = ⊥ := by
  rcases min_eq_bot.mp (X.V_correct.1 z hz) with h | h
  · exact h
  · exact absurd ((X.e_bot _).mp h) X.C_notin

include hθe in
/-- On the root, the template image is the capped old labelling. -/
theorem image_root (r : DQ.below X.root) :
    θ (X.V r.1) = min (u' (X.κ r).1) (u' X.req.C) := by
  rw [X.V_root r, hθe, Requests.sec_apply]

include hu' hcls' hθ hθe in
/-- **The template image is lawful** on the candidate, by same-bottom-pattern transport: in the
class every reference, the marker, and the cap are nonbottom, so the image has exactly the
template's bottom pattern. -/
theorem template_image_respects : RespectsSemantics semQ (fun d => θ (X.V d)) := by
  have hc'ne := X.cap_ne_bot hcls'
  have hpat : ∀ d : DQ.below X.top, θ (X.V d.1) = ⊥ ↔ X.V d.1 = ⊥ := by
    intro d
    constructor
    · intro h
      rcases X.cover d.1 with hz | hf | hy | ⟨r, hr⟩
      · exact X.V_bot hz
      · exfalso
        have h1 := image_tOf X hu' hθ hθe hf
        rw [h, min_eq_left bot_le, X.tOf_eq] at h1
        rcases min_eq_bot.mp h1.symm with h2 | h2
        · exact X.ρ_notin _ hf ((hcls' _).mp ((evr_eq_bot_iff _ _).mp h2))
        · exact hc'ne h2
      · exfalso
        have h1 := image_dOf X hu' hθ hθe hy
        rw [h, min_eq_left bot_le, le_bot_iff, X.dOf_eq] at h1
        rcases min_eq_bot.mp h1 with h2 | h2
        · exact X.a_notin ((hcls' _).mp ((evr_eq_bot_iff _ _).mp h2))
        · exact hc'ne h2
      · rw [← hr, image_root X hθe r] at h
        rcases min_eq_bot.mp h with h2 | h2
        · rw [← hr, X.V_root r]
          exact (X.e_bot _).mpr ((hcls' _).mp h2)
        · exact absurd h2 hc'ne
    · intro h
      rw [h, hθ.bot]
  exact RespectsSemantics.of_below_top X.below_top
    (map_respects_of_same_bottom_pattern (X.V_respects.toBelow X.top) (X.V_respects.toBelow X.top)
      (fun d => X.grade_le d.1) hθ hpat)

end Template

/-! ## The theorem -/

/-- **The relative lifting theorem** (notes3 §4): every allowed pair has every relative
old-face lift at every `N`-visible comparison cap, bottom included. -/
theorem relative_lift {u v u' : _} (hall : X.Allowed u v) (hu' : RespectsSemantics semA u')
    {γ : ExtOrd} (hγ : SelfVis X.req.N γ) (hag : ∀ d, min (u' d) γ = min (u d) γ) :
    ∃ v' : Cell DQ → ExtOrd, X.Allowed u' v' ∧ ∀ d, min (v' d) γ = min (v d) γ := by
  by_cases hcls' : InClass X.ZA u'
  swap
  · exact X.lift_case0 hall hu' hγ hag hcls'
  obtain ⟨hu, hv, hroot, hcorr⟩ := hall
  obtain ⟨θ, hθ, hθle, hθe⟩ := X.decoder hu' hcls'
  have hc'ne := X.cap_ne_bot hcls'
  have hvisc' := X.cap_selfVis hu'
  -- in the class with a positive cap, `u` is in the class too
  have hclsu : γ ≠ ⊥ → InClass X.ZA u := by
    intro hγne d
    rw [← bottom_pattern_of_cap_agreement hγne hag d.1]
    exact hcls' d
  by_cases hc'γ : u' X.req.C ≤ γ
  · -- Case 1
    have hγne : γ ≠ ⊥ := fun h => hc'ne (le_bot_iff.mp (h ▸ hc'γ))
    obtain ⟨v', hv', hr', hcap⟩ := X.lift_root hu' hv hγ
      (fun r => by rw [hroot r]; exact (hag _).symm)
    exact ⟨v', ⟨hu', hv', hr', fun _ =>
      X.correct_of_cap_le hu' (hcorr (hclsu hγne)) hag hc'γ hcap⟩, hcap⟩
  have hγc' : γ < u' X.req.C := not_le.mp hc'γ
  by_cases hcase2 : X.req.T.Nonempty ∧ X.req.dOf (X.req.sec u') < γ
  · -- Case 2
    obtain ⟨hT, hd'⟩ := hcase2
    have hγne : γ ≠ ⊥ := ne_bot_of_gt hd'
    obtain ⟨v', hv', hr', hcap⟩ := X.lift_root hu' hv hγ
      (fun r => by rw [hroot r]; exact (hag _).symm)
    exact ⟨v', ⟨hu', hv', hr', fun _ =>
      X.correct_of_dOf_lt (hclsu hγne) (hcorr (hclsu hγne)) hγ hag hγc' hd'
        (fun f hf => frame_transport X hu' hθ hθe hT hf) hcap⟩, hcap⟩
  -- Case 3
  have hT : X.req.T.Nonempty → γ ≤ X.req.dOf (X.req.sec u') := fun hT =>
    not_lt.mp fun h => hcase2 ⟨hT, h⟩
  set w : Cell DQ → ExtOrd := fun d => θ (X.V d) with hw
  have hwr : RespectsSemantics semQ w := template_image_respects X hu' hcls' hθ hθe
  have hwle : ∀ d, w d ≤ u' X.req.C := fun d => hθle _
  obtain ⟨v', hv', hr', hcap'⟩ := X.lift_root hu' hwr hvisc'
    (fun r => by
      change min (θ (X.V r.1)) (u' X.req.C) = _
      rw [image_root X hθe r, min_assoc, min_self])
  have hcapw : ∀ d, min (v' d) (u' X.req.C) = w d := fun d =>
    (hcap' d).trans (min_eq_left (hwle d))
  refine ⟨v', ⟨hu', hv', hr', fun _ => (X.correct_sec_iff u' v').mpr ⟨?_, ?_, ?_⟩⟩, ?_⟩
  · intro z hz
    rw [hcapw z]
    change θ (X.V z) = ⊥
    rw [X.V_bot hz, hθ.bot]
  · intro f hf
    rw [hcapw f, ← image_tOf X hu' hθ hθe hf]
    exact (min_eq_left (hwle f)).symm
  · intro y hy
    rw [hcapw y]
    exact (image_dOf X hu' hθ hθe hy).trans (min_le_left _ _)
  · -- the `γ`-reading
    intro d
    rw [← min_min_of_le hγc'.le (x := v' d), hcapw d]
    rcases eq_or_ne γ ⊥ with rfl | hγne
    · simp
    have hcls := hclsu hγne
    have hC := (X.correct_sec_iff u v).mp (hcorr hcls)
    have hcne := X.cap_ne_bot hcls
    have hcγ : γ ≤ u X.req.C := by
      have h := hag X.req.C
      rw [min_eq_right hγc'.le] at h
      exact min_eq_right_iff.mp h.symm
    rcases X.cover d with hz | hf | hy | ⟨r, hr⟩
    · have h1 : w d = ⊥ := by change θ (X.V d) = ⊥; rw [X.V_bot hz, hθ.bot]
      have h2 : v d = ⊥ := by
        rcases min_eq_bot.mp (hC.1 d hz) with h | h
        · exact h
        · exact absurd h hcne
      rw [h1, h2]
    · have h1 : min (w d) γ =
          min (extVisibilityReplace (u (X.req.ρ d).1) X.req.N (X.req.off d)) γ := by
        have hw' : min (w d) (u' X.req.C) = X.req.tOf (X.req.sec u') d :=
          image_tOf X hu' hθ hθe hf
        rw [← min_min_of_le hγc'.le (x := w d), hw', X.tOf_eq, min_min_of_le hγc'.le,
          ← evr_min_of_selfVis hγ le_rfl (X.off_lt d hf), hag,
          evr_min_of_selfVis hγ le_rfl (X.off_lt d hf)]
      have h2 : min (v d) γ =
          min (extVisibilityReplace (u (X.req.ρ d).1) X.req.N (X.req.off d)) γ := by
        rw [← min_min_of_le hcγ (x := v d), hC.2.1 d hf, X.tOf_eq, min_min_of_le hcγ]
      rw [h1, h2]
    · have hγd := hT ⟨d, hy⟩
      have h1 : min (w d) γ = γ := min_eq_right
        (hγd.trans ((image_dOf X hu' hθ hθe hy).trans (min_le_left _ _)))
      have hu'a : γ ≤ u' X.req.a.1 :=
        le_of_le_evr hγ X.req.R_lt_N (hγd.trans (min_le_left _ _))
      have hua : γ ≤ u X.req.a.1 := by
        have h := hag X.req.a.1
        rw [min_eq_right hu'a] at h
        exact min_eq_right_iff.mp h.symm
      have hdu : γ ≤ X.req.dOf (X.req.sec u) := by
        rw [X.dOf_eq]
        exact le_min (le_evr_of_le hγ hua _) hcγ
      have h2 : min (v d) γ = γ :=
        min_eq_right (hdu.trans ((hC.2.2 d hy).trans (min_le_left _ _)))
      rw [h1, h2]
    · rw [← hr]
      change min (θ (X.V r.1)) γ = min (v r.1) γ
      rw [image_root X hθe r, min_min_of_le hγc'.le, hag, hroot r]

end RelativeData

end VaughtConjecture.Knight

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.GrowthCompleteFields
section _Consolidated_014

/-! # Complete growth fields and the active private fibre

The activation cutoff is the existing request grade, not an extra scalar gate.
Future private values remain stored literally. Zero tails are used only inside
the whole-private relative lift; they are not the returned complete vector.
The donor is already wholly present at activation. No physical carrier is built.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd AmalgamationPlan
noncomputable section
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}

structure State (DA : CellScheme A) (DQ : CellScheme Q) where
  privateValues : Cell DA → ExtOrd
  donorValues : Cell DQ → ExtOrd

abbrev Field (DA : CellScheme A) (DQ : CellScheme Q) := Cell DA ⊕ Cell DQ

namespace State
def profile (S : State DA DQ) : Field DA DQ → ExtOrd :=
  Sum.elim S.privateValues S.donorValues

/-- Recover both complete vectors, including fields above the current cutoff. -/
def ofProfile (a : Field DA DQ → ExtOrd) : State DA DQ :=
  ⟨fun d => a (.inl d), fun d => a (.inr d)⟩

@[simp] theorem ofProfile_profile (S : State DA DQ) : ofProfile S.profile = S := rfl

@[simp] theorem profile_ofProfile (a : Field DA DQ → ExtOrd) :
    (ofProfile a).profile = a := by
  funext f
  cases f <;> rfl

theorem profile_injective : Function.Injective (profile (DA := DA) (DQ := DQ)) := by
  intro S T h
  simpa only [ofProfile_profile] using congrArg ofProfile h

def map (σ : ExtOrd → ExtOrd) (S : State DA DQ) : State DA DQ :=
  ⟨σ ∘ S.privateValues, σ ∘ S.donorValues⟩

theorem profile_map (σ : ExtOrd → ExtOrd) (S : State DA DQ) (f : Field DA DQ) :
    (S.map σ).profile f = σ (S.profile f) := by cases f <;> rfl

def CapEq (γ : ExtOrd) (S T : State DA DQ) : Prop :=
  ∀ f, min (T.profile f) γ = min (S.profile f) γ

end State

variable (X : RelativeData DA semA DQ semQ)

/-- Complete root agreement is retained independently of relation activation.
The private and donor vectors include all future occurrences. -/
structure Admitted (j : ℕ) (S : State DA DQ) : Prop where
  private_lawful : RespectsSemanticsBelow semA (A, j) (fun d => S.privateValues d.1)
  donor_lawful : RespectsSemanticsBelow semQ (Q, j) (fun d => S.donorValues d.1)
  visible : ∀ f, SelfVis 1 (S.profile f)
  shared : ∀ d : DQ.below X.root, S.donorValues d.1 = S.privateValues (X.κ d).1
  correct : X.req.N ≤ j → InClass X.ZA S.privateValues →
    X.req.Correct (X.req.sec S.privateValues) S.donorValues

theorem Admitted.down {i j : ℕ} {S : State DA DQ} (hS : Admitted X j S) (hij : i ≤ j) :
    Admitted X i S where
  private_lawful := RespectsSemanticsBelow.mono
    (CI := (A, i)) (BJ := (A, j)) ⟨Finset.Subset.refl _, hij⟩ hS.private_lawful
  donor_lawful := RespectsSemanticsBelow.mono
    (CI := (Q, i)) (BJ := (Q, j)) ⟨Finset.Subset.refl _, hij⟩ hS.donor_lawful
  visible := hS.visible
  shared := hS.shared
  correct hN := hS.correct (hN.trans hij)

def zero : State DA DQ := ⟨fun _ => ⊥, fun _ => ⊥⟩

theorem zero_admitted (j : ℕ) : Admitted X j (zero (DA := DA) (DQ := DQ)) where
  private_lawful := respectsBelow_bot semA (A, j)
  donor_lawful := respectsBelow_bot semQ (Q, j)
  visible f := by cases f <;> exact selfVis_bot _
  shared _ := rfl
  correct _ hc := (X.C_notin ((hc X.req.capCell).mp rfl)).elim

def capAt {j : ℕ} (hj : X.req.N ≤ j) (d : DA.below (DA.cell X.req.C)) :
    DA.below (A, j) :=
  ⟨d.1, DA.isPlan.subset_of_mem (DA.scope_mem_plan d.1),
    d.2.2.trans (X.grade_C.le.trans hj)⟩

theorem zeroAbove_cap {j : ℕ} (hj : X.req.N ≤ j)
    (p : DA.below (A, j) → ExtOrd) (d : DA.below (DA.cell X.req.C)) :
    CellScheme.zeroAbove p d.1 = p (capAt X hj d) :=
  CellScheme.zeroAbove_low p (capAt X hj d)

theorem zeroAbove_capEq {j : ℕ} {p q : DA.below (A, j) → ExtOrd} {γ : ExtOrd}
    (h : ∀ d, min (p d) γ = min (q d) γ) (d : Cell DA) :
    min (CellScheme.zeroAbove p d) γ = min (CellScheme.zeroAbove q d) γ := by
  by_cases hd : DA.grade d ≤ j
  · exact (congrArg (min · γ) (CellScheme.zeroAbove_low p
      ⟨d, DA.isPlan.subset_of_mem (DA.scope_mem_plan d), hd⟩)).trans
      ((h _).trans (congrArg (min · γ) (CellScheme.zeroAbove_low q
        ⟨d, DA.isPlan.subset_of_mem (DA.scope_mem_plan d), hd⟩)).symm)
  · rw [CellScheme.zeroAbove_high p hd, CellScheme.zeroAbove_high q hd]

/-- Restore the future bookkeeping coordinates after the temporary zero tail. -/
def complete {j : ℕ} (u : Cell DA → ExtOrd) (p : DA.below (A, j) → ExtOrd)
    (d : Cell DA) : ExtOrd :=
  if hd : DA.grade d ≤ j then
    p ⟨d, DA.isPlan.subset_of_mem (DA.scope_mem_plan d), hd⟩ else u d

theorem complete_present {j : ℕ} (u : Cell DA → ExtOrd)
    (p : DA.below (A, j) → ExtOrd) (d : DA.below (A, j)) : complete u p d.1 = p d := by
  have hd : DA.grade d.1 ≤ j := d.2.2
  rw [complete, dite_eq_left hd]
  rfl

theorem complete_future {j : ℕ} (u : Cell DA → ExtOrd)
    (p : DA.below (A, j) → ExtOrd) (d : Cell DA) (hd : j < DA.grade d) :
    complete u p d = u d := by rw [complete, dite_eq_right (not_le.mpr hd)]

/-- All-cap active private repair on the actual full-scope grade cutoff.
Neither the replacement donor nor its correctness is an input. Future private
fields, and every complete-field original cap, are retained. -/
theorem private_repair {j : ℕ} (hj : X.req.N ≤ j) {S : State DA DQ}
    (hS : Admitted X j S) {p : DA.below (A, j) → ExtOrd}
    (hp : RespectsSemanticsBelow semA (A, j) p) {γ : ExtOrd} (hγ : SelfVis j γ)
    (hag : ∀ d, min (p d) γ = min (S.privateValues d.1) γ) :
    ∃ T : State DA DQ, Admitted X j T ∧
      (∀ d : DA.below (A, j), T.privateValues d.1 = p d) ∧ S.CapEq γ T ∧
      ∀ d, j < DA.grade d → T.privateValues d = S.privateValues d := by
  let u₀ := CellScheme.zeroAbove (fun d : DA.below (A, j) => S.privateValues d.1)
  have hsec : X.req.sec u₀ = X.req.sec S.privateValues :=
    funext (fun d => zeroAbove_cap X hj
      (fun d : DA.below (A, j) => S.privateValues d.1) d)
  have hcls : InClass X.ZA u₀ ↔ InClass X.ZA S.privateValues := by
    unfold InClass
    simp only [show ∀ d : DA.below (DA.cell X.req.C), u₀ d.1 = S.privateValues d.1
      from fun d => zeroAbove_cap X hj _ d]
  have hv : RespectsSemantics semQ S.donorValues := by
    exact hS.donor_lawful.toRespects (fun d =>
      ⟨DQ.isPlan.subset_of_mem (DQ.scope_mem_plan d), (X.grade_le d).trans hj⟩)
  have hall : X.Allowed u₀ S.donorValues :=
    ⟨hS.private_lawful.zeroAbove, hv,
      fun d => (hS.shared d).trans (zeroAbove_cap X hj
        (fun d : DA.below (A, j) => S.privateValues d.1) (X.κ d)).symm,
      fun hc => hsec.symm ▸ hS.correct hj (hcls.mp hc)⟩
  obtain ⟨v, hv, hvcap⟩ := X.relative_lift hall hp.zeroAbove (hγ.mono hj)
    (zeroAbove_capEq hag)
  let T : State DA DQ := ⟨complete S.privateValues p, v⟩
  have hcapread (d : DA.below (DA.cell X.req.C)) :
      T.privateValues d.1 = CellScheme.zeroAbove p d.1 :=
    (complete_present S.privateValues p (capAt X hj d)).trans (zeroAbove_cap X hj p d).symm
  refine ⟨T, ?_, complete_present S.privateValues p, ?_, complete_future S.privateValues p⟩
  · refine ⟨?_, hv.2.1.toBelow _, ?_, ?_, ?_⟩
    · simpa only [T, complete_present] using hp
    · intro f
      cases f with
      | inl d =>
        by_cases hd : DA.grade d ≤ j
        · have hpv : SelfVis (DA.grade d)
              (p ⟨d, DA.isPlan.subset_of_mem (DA.scope_mem_plan d), hd⟩) :=
            (hp.orderly ⟨d, DA.isPlan.subset_of_mem (DA.scope_mem_plan d), hd⟩).symm
          change SelfVis 1 (complete S.privateValues p d)
          rw [complete_present S.privateValues p
            ⟨d, DA.isPlan.subset_of_mem (DA.scope_mem_plan d), hd⟩]
          exact hpv.mono (DA.grade_pos d)
        · rw [show T.profile (.inl d) = S.profile (.inl d) from
            complete_future S.privateValues p d (not_le.mp hd)]
          exact hS.visible _
      | inr d =>
        have hd : SelfVis (DQ.grade d) (v d) := (hv.2.1.orderly d).symm
        exact hd.mono (DQ.grade_pos d)
    · intro d
      exact (hv.2.2.1 d).trans (hcapread (X.κ d)).symm
    · intro _ hc
      have hc' : InClass X.ZA (CellScheme.zeroAbove p) := by
        intro d
        rw [← hcapread d]
        exact hc d
      exact (funext hcapread : X.req.sec T.privateValues =
        X.req.sec (CellScheme.zeroAbove p)).symm ▸ hv.2.2.2 hc'
  · intro f
    cases f with
    | inl d =>
      by_cases hd : DA.grade d ≤ j
      · change min (complete S.privateValues p d) γ = _
        rw [complete_present S.privateValues p
          ⟨d, DA.isPlan.subset_of_mem (DA.scope_mem_plan d), hd⟩]
        exact hag _
      · rw [show T.profile (.inl d) = S.profile (.inl d) from
          complete_future S.privateValues p d (not_le.mp hd)]
    | inr d => exact hvcap d

/-- Independent scalar supply at bottom, with no positivity or properness
restriction on the prescribed private values. In particular top is allowed. -/
theorem private_bottom_supply {j : ℕ} (hj : X.req.N ≤ j)
    {p : DA.below (A, j) → ExtOrd} (hp : RespectsSemanticsBelow semA (A, j) p) :
    ∃ T : State DA DQ, Admitted X j T ∧
      ∀ d : DA.below (A, j), T.privateValues d.1 = p d := by
  obtain ⟨T, hT, hread, _, _⟩ := private_repair X hj (zero_admitted X j) hp
    (selfVis_bot j) (fun _ => by simp)
  exact ⟨T, hT, hread⟩

end
end VaughtConjecture.Knight.Growth

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.RelativeReset
section _Consolidated_015

/-! # The reset direction: prescribe the candidate, release the old high tail

The reviewer's notes7 (`mixed_proper_top_charts.md` §4.2, 2026-09-19), on the general-cap
relative data.  The private context is identified with the candidate's root along `φ`, is
bountiful, and its cells may have grades above the cap's grade `N`.

**`lift_reset`.**  Given an allowed pair `(u, v)` and any lawful candidate prescription `v'`
agreeing with `v` below `γ`, first install the prescribed root into `u` by the private
context's bountifulness (retaining every private `γ`-reading), then cap every private cell
of grade at least `N` at `γ` (`high_tail_release`).  The result `u'` is lawful, has the
literal root `v'|_B` (root cells have grade below `N`), agrees with `u` below `γ`, and reads
`u'(C) ≤ γ`; so in the class every correctness relation is evaluated below `γ`, where the
retained readings decide it (`correct_of_cap_le`).  At `γ = ⊥` the cap becomes bottom and
the class is inactive.

**Cap visibility at the target grade.**  The comparison cap `γ` must be visible at the
private top grade `topA.2`, which may exceed `N`: the tail clipping installs `γ` at every
grade from `N` up to `topA.2`, and orderliness there needs exactly that.  The grade gap
`q < N` (root cells below `N`) is a separate requirement.  Neither is implied by
`SelfVis N γ`.

Both lifts retain the selector's cap (`selector_cap_agree`), restated here as
`lift_reset_selector` and `relative_lift_selector`.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ] {A : Finset ιA} {Q : Finset ιQ}
  {DA : CellScheme A} {semA : Semantics DA} {DQ : CellScheme Q} {semQ : Semantics DQ}

/-- **The reset data**: the private context's root and top indices, the identification of
the candidate's root with the private root (compatible with `κ`), lawfulness transport of
candidate labellings to private root sections, and the private context's bountifulness.
Root cells have grade below `N`; the private top grade may exceed `N`. -/
structure ResetData (X : RelativeData DA semA DQ semQ) where
  rootA : Finset ιA × ℕ
  topA : Finset ιA × ℕ
  rootA_mem : rootA ∈ Plan.gradedPlan DA.plan
  topA_mem : topA ∈ Plan.gradedPlan DA.plan
  rootA_le : GradedLe rootA topA
  rootA_ne : rootA ≠ topA
  below_topA : ∀ d, GradedLe (DA.cell d) topA
  /-- The grade gap: root cells lie strictly below the cap's grade. -/
  rootA_lt_N : rootA.2 < X.req.N
  /-- The identification of the two roots. -/
  φ : DQ.below X.root ≃ DA.below rootA
  φ_κ : ∀ r, (φ r).1 = (X.κ r).1
  /-- Lawful candidate labellings restrict to lawful private root sections. -/
  respects_φ' : ∀ v : Cell DQ → ExtOrd, RespectsSemantics semQ v →
    RespectsSemanticsBelow semA rootA (fun d => v (φ.symm d).1)
  /-- The private context is bountiful. -/
  bountifulA : semA.IsBountiful

namespace ResetData

variable {X : RelativeData DA semA DQ semQ} (Y : ResetData X)

theorem N_le_topA : X.req.N ≤ Y.topA.2 := by
  have h : DA.grade X.req.C ≤ Y.topA.2 := (Y.below_topA X.req.C).2
  rwa [X.grade_C] at h

/-- **The reset lift**: every lawful candidate prescription agreeing with `v` below a cap
visible at the private top grade lifts to a lawful private labelling with the literal
prescribed root, agreeing with `u` below the cap, allowed against the prescription, and
reading the cap at most `γ`. -/
theorem lift_reset {u : Cell DA → ExtOrd} {v v' : Cell DQ → ExtOrd} (hall : X.Allowed u v)
    (hv' : RespectsSemantics semQ v') {γ : ExtOrd} (hγ : SelfVis Y.topA.2 γ)
    (hag : ∀ d, min (v' d) γ = min (v d) γ) :
    ∃ u' : Cell DA → ExtOrd, X.Allowed u' v' ∧ (∀ d, min (u' d) γ = min (u d) γ) ∧
      u' X.req.C ≤ γ := by
  obtain ⟨hu, hv, hroot, hrc⟩ := hall
  have hp : RespectsSemanticsBelow semA Y.rootA (fun d => v' (Y.φ.symm d).1) :=
    Y.respects_φ' v' hv'
  obtain ⟨t, ht, hcapt, hfacet⟩ := Y.bountifulA Y.rootA Y.topA Y.rootA_mem Y.topA_mem
    Y.rootA_le Y.rootA_ne (fun d => v' (Y.φ.symm d).1) (fun d => u d.1) γ hp (hu.toBelow _) hγ
    (fun d => by
      change min (u d.1) γ = min (v' (Y.φ.symm d).1) γ
      rw [hag, hroot, ← Y.φ_κ, Equiv.apply_symm_apply])
  obtain ⟨hrel, -, -, hrelcap⟩ := high_tail_release ht hγ X.req.N
  set u' : Cell DA → ExtOrd :=
    fun d => min (t ⟨d, Y.below_topA d⟩) (tailCaps X.req.N γ (DA.grade d)) with hu'def
  have hu' : RespectsSemantics semA u' := RespectsSemantics.of_below_top Y.below_topA hrel
  have hagu : ∀ d, min (u' d) γ = min (u d) γ := fun d =>
    (hrelcap ⟨d, Y.below_topA d⟩).trans (hcapt ⟨d, Y.below_topA d⟩)
  have hroot' : ∀ r : DQ.below X.root, v' r.1 = u' (X.κ r).1 := by
    intro r
    have hg : DA.grade (X.κ r).1 < X.req.N := by
      rw [← Y.φ_κ r]
      exact (Y.φ r).2.2.trans_lt Y.rootA_lt_N
    have hmono : (⟨(X.κ r).1, Y.below_topA _⟩ : DA.below Y.topA) =
        CellScheme.below.mono Y.rootA_le (Y.φ r) := Subtype.ext (Y.φ_κ r).symm
    change v' r.1 = min (t ⟨(X.κ r).1, Y.below_topA _⟩) (tailCaps X.req.N γ (DA.grade (X.κ r).1))
    rw [tailCaps_of_lt γ hg, min_eq_left le_top, hmono, hfacet (Y.φ r), Equiv.symm_apply_apply]
  have hc' : u' X.req.C ≤ γ := by
    change min (t ⟨X.req.C, Y.below_topA _⟩) (tailCaps X.req.N γ (DA.grade X.req.C)) ≤ γ
    rw [X.grade_C, tailCaps_of_le γ le_rfl]
    exact min_le_right _ _
  refine ⟨u', ⟨hu', hv', hroot', fun hcls => ?_⟩, hagu, hc'⟩
  have hγne : γ ≠ ⊥ := fun h => X.cap_ne_bot hcls (le_bot_iff.mp (h ▸ hc'))
  have hclsu : InClass X.ZA u := fun d => by
    rw [← bottom_pattern_of_cap_agreement hγne hagu d.1]
    exact hcls d
  exact X.correct_of_cap_le hu' (hrc hclsu) hagu hc' hag

/-- The reset lift retains the selector's cap. -/
theorem lift_reset_selector {u : Cell DA → ExtOrd} {v v' : Cell DQ → ExtOrd}
    (hall : X.Allowed u v) (hv' : RespectsSemantics semQ v') {γ : ExtOrd}
    (hγ : SelfVis Y.topA.2 γ) (hag : ∀ d, min (v' d) γ = min (v d) γ) :
    ∃ u' : Cell DA → ExtOrd, X.Allowed u' v' ∧ (∀ d, min (u' d) γ = min (u d) γ) ∧
      min (X.selector u') γ = min (X.selector u) γ := by
  obtain ⟨u', hall', hagu, -⟩ := Y.lift_reset hall hv' hγ hag
  exact ⟨u', hall', hagu, X.selector_cap_agree hagu⟩

end ResetData

namespace RelativeData

variable (X : RelativeData DA semA DQ semQ)

/-- The relative lift retains the selector's cap: the prescribed old face agrees with the old
one below `γ`, hence so do the selectors. -/
theorem relative_lift_selector {u v u' : _} (hall : X.Allowed u v)
    (hu' : RespectsSemantics semA u') {γ : ExtOrd} (hγ : SelfVis X.req.N γ)
    (hag : ∀ d, min (u' d) γ = min (u d) γ) :
    (∃ v' : Cell DQ → ExtOrd, X.Allowed u' v' ∧ ∀ d, min (v' d) γ = min (v d) γ) ∧
      min (X.selector u') γ = min (X.selector u) γ :=
  ⟨X.relative_lift hall hu' hγ hag, X.selector_cap_agree hag⟩

end RelativeData

end VaughtConjecture.Knight

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.ReceivingTemplate
section _Consolidated_016

/-! # The receiving template: donor cleaning and the encoded candidate

The reviewer's notes7 (`mixed_proper_top_charts.md` §6, 2026-09-19), at the level of the
finite schemes.  Three steps, each a theorem:

* **Donor cleaning** (`cleaned_respects`, `exists_cleanedDonor`): the cap's row with the actual
  labelling's bottom pattern is lawful on the cap's lower domain.  The cleaning map
  `ν x = ⊥` if the reading witness kills `x`, `x` otherwise, is a bounded map, and the
  cleaned row has the bottom pattern of the actual (lawful) labelling; so
  `map_respects_of_same_bottom_pattern` applies.  No semantic row is changed.
* **The template from an encoding** (`template_of_encoding`): a bounded map `enc` through the
  candidate's grades, reflecting bottom on the candidate's values, sending the root labels to
  the donor's root sources, every exact request to its reference strip at its offset, every
  high request to the marker's offset-`R` replacement, and bottom to bottom, makes
  `enc ∘ P` a lawful template with literal donor root, correct against the donor, and
  satisfying the frame inequalities.  A block code (`BlockCode.code`) is such an `enc`.
* **The capped variant** (`template_of_encoding_capped`): root agreement is required only
  below `h = R_{N,R}(e a)`; the candidate's bountifulness at the root–top pair at cap `h`
  restores the literal donor root.  This is what top-labelled root cells need: their sources
  dominate `h` while the encoding sends `⊤` to `h`.
* **The relative data** (`mkRelativeData`): the assembled `RelativeData`, with the donor
  *constructed* from the actual labelling and the cap's row, and the template supplied by
  the two theorems above.  `Knight/ReceivingContext.lean` discharges every encoding
  hypothesis from an actual receiving context.

**The root alignment hypothesis.**  The template's root must be the donor's root
*sources* `E_C(κ r)`, while the encoding acts on the root *labels* `P(κ r) = u₀(κ r)`.  The
note asserts "its root equals `e|B` capped at `h`"; that holds only when every root cell's
source lies on the strip chosen for its label's block at its own offset
(`hroot_enc`).  It is not automatic: the reading witness of the cap's row may merge two
source strips into one label block, so two root cells with labels in one block can have
sources on different strips, and then no scalar encoding of the labels recovers both sources
(`TemplateRegression.no_scalar_root` in `Knight/TemplateRegression.lean`).  The hypothesis is
therefore explicit, and it is the first clause the model-side construction has to discharge.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

/-! ## Donor cleaning -/

section Cleaning

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}

/-- The cleaning map of a reading witness: bottom where the witness reads bottom. -/
noncomputable def cleaner (σ : ExtOrd → ExtOrd) (x : ExtOrd) : ExtOrd :=
  if σ x = ⊥ then ⊥ else x

theorem cleaner_of_eq {σ : ExtOrd → ExtOrd} {x : ExtOrd} (h : σ x = ⊥) : cleaner σ x = ⊥ :=
  ite_eq_left h

theorem cleaner_of_ne {σ : ExtOrd → ExtOrd} {x : ExtOrd} (h : σ x ≠ ⊥) : cleaner σ x = x :=
  ite_eq_right h

theorem cleaner_eq_bot_iff {σ : ExtOrd → ExtOrd} (hσ : σ ⊥ = ⊥) (x : ExtOrd) :
    cleaner σ x = ⊥ ↔ σ x = ⊥ := by
  by_cases h : σ x = ⊥
  · rw [cleaner_of_eq h]; exact ⟨fun _ => h, fun _ => rfl⟩
  · rw [cleaner_of_ne h]
    exact ⟨fun hx => by rw [hx] at h; exact absurd hσ h, fun hx => absurd hx h⟩

/-- The cleaning map of a bounded map is a bounded map. -/
theorem boundedMap_cleaner {K : ℕ} {σ : ExtOrd → ExtOrd} (hσ : BoundedMap K σ) :
    BoundedMap K (cleaner σ) where
  bot := cleaner_of_eq hσ.bot
  mono x y hxy := by
    by_cases hy : σ y = ⊥
    · have hx : σ x = ⊥ := le_bot_iff.mp (hy ▸ hσ.mono hxy)
      rw [cleaner_of_eq hx, cleaner_of_eq hy]
    · rw [cleaner_of_ne hy]
      by_cases hx : σ x = ⊥
      · rw [cleaner_of_eq hx]; exact bot_le
      · rw [cleaner_of_ne hx]; exact hxy
  comm x k i hk hi := by
    have h := hσ.comm x k i hk hi
    by_cases hx : σ x = ⊥
    · have h' : σ (extVisibilityReplace x k i) = ⊥ := by rw [h, hx, extVisibilityReplace_bot]
      rw [cleaner_of_eq hx, cleaner_of_eq h', extVisibilityReplace_bot]
    · have h' : σ (extVisibilityReplace x k i) ≠ ⊥ := by
        rw [h]; exact fun hb => hx ((evr_eq_bot_iff _ _).mp hb)
      rw [cleaner_of_ne hx, cleaner_of_ne h']

/-- Cleaning only needs the reading's bottom pattern, including on long source rows. -/
theorem cleaned_respects_of_bottom_agreement {BJ : Finset ι × ℕ} {r u : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) (hu : RespectsSemanticsBelow sem BJ u) {K : ℕ}
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) {σ : ExtOrd → ExtOrd} (hσ : BoundedMap K σ)
    (hbot : ∀ d, σ (r d) = ⊥ ↔ u d = ⊥) :
    RespectsSemanticsBelow sem BJ (fun d => if u d = ⊥ then ⊥ else r d) := by
  have h := map_respects_of_same_bottom_pattern hr hu hK (boundedMap_cleaner hσ)
    (fun d => (cleaner_eq_bot_iff hσ.bot _).trans (hbot d))
  have e : (fun d => cleaner σ (r d)) = fun d => if u d = ⊥ then ⊥ else r d := by
    funext d
    simp only [cleaner, hbot d]
  rwa [e] at h

/-- **Donor cleaning**: a lawful section read by a bounded map to a lawful section stays lawful
after erasing exactly the positions the reading sends to bottom. -/
theorem cleaned_respects {BJ : Finset ι × ℕ} {r u : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) (hu : RespectsSemanticsBelow sem BJ u) {K : ℕ}
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) {σ : ExtOrd → ExtOrd} (hσ : BoundedMap K σ)
    (hread : ∀ d, σ (r d) = u d) :
    RespectsSemanticsBelow sem BJ (fun d => if u d = ⊥ then ⊥ else r d) := by
  exact cleaned_respects_of_bottom_agreement hr hu hK hσ (fun d => by rw [hread d])

end Cleaning

/-! ## The cleaned donor at a cap -/

section Cap

variable {ιA : Type*} [DecidableEq ιA] {A : Finset ιA} {DA : CellScheme A} {semA : Semantics DA}

/-- **The cleaned donor at a top cap**: for a lawful row at the cap and a lawful labelling
reading the cap at `⊤`, the row with the labelling's bottom pattern is lawful below the cap,
has bottom exactly where the labelling does, and is the row elsewhere. -/
theorem exists_cleanedDonor {C : Cell DA}
    (hrow : RespectsSemanticsBelow semA (DA.cell C) (semA.E C))
    {u₀ : Cell DA → ExtOrd} (hu₀ : RespectsSemantics semA u₀) (hC : u₀ C = ⊤) :
    ∃ e : DA.below (DA.cell C) → ExtOrd, RespectsSemanticsBelow semA (DA.cell C) e ∧
      (∀ d, e d = ⊥ ↔ u₀ d.1 = ⊥) ∧ ∀ d, u₀ d.1 ≠ ⊥ → e d = semA.E C d := by
  have hvis : SelfVis (DA.grade C) (u₀ C) := (hu₀.orderly C).symm
  obtain ⟨τ, hbot, hmono, hread, hcomm, -⟩ := exists_exact_capped_shifter
    (D := DA.below (DA.cell C)) (grade := fun d => DA.grade d.1) (p := fun d => u₀ d.1)
    (c := ⟨C, GradedLe.refl _⟩) (fun d => d.2.2) hvis (hu₀.locality C)
  have hτ : BoundedMap (DA.grade C) τ := ⟨hbot, hmono, fun x k i hk hi => hcomm x k i hk hi⟩
  have hread' : ∀ d : DA.below (DA.cell C), τ (semA.E C d) = u₀ d.1 := by
    intro d
    rw [hread d]
    change min (u₀ d.1) (u₀ C) = u₀ d.1
    rw [hC, min_top_right]
  refine ⟨fun d => if u₀ d.1 = ⊥ then ⊥ else semA.E C d,
    cleaned_respects hrow (hu₀.toBelow _) (fun d => d.2.2) hτ hread', ?_, ?_⟩
  · intro d
    by_cases h : u₀ d.1 = ⊥
    · simp only [h, ite_true]
    · simp only [h, ite_false, iff_false]
      intro hE
      apply h
      rw [← hread' d, hE, hbot]
  · intro d h
    simp only [h, ite_false]

end Cap

/-! ## The template from an encoding -/

section Template

variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ] {A : Finset ιA} {Q : Finset ιQ}
  {DA : CellScheme A} {semA : Semantics DA} {DQ : CellScheme Q} {semQ : Semantics DQ}

/-- **The template from an encoding.**  Given the requests, a donor section `e` below the cap,
a lawful candidate `P` whose cells lie below `top` with `top.2 ≤ R`, and a bounded map `enc`
through grade `R` that reflects bottom on `P`'s values, sends the root labels to the donor's
root values, every exact request to its reference strip at its offset, and every high request
to the marker's offset-`R` replacement, with the frame inequality on the strips: the encoded
candidate is a lawful template with literal donor root, correct against the donor, and
satisfying the frame inequalities. -/
theorem template_of_encoding (req : Requests DA DQ) (e : DA.below (DA.cell req.C) → ExtOrd)
    {P : Cell DQ → ExtOrd} (hP : RespectsSemantics semQ P) {top : Finset ιQ × ℕ}
    (below_top : ∀ d, GradedLe (DQ.cell d) top) (top_le_R : top.2 ≤ req.R)
    {enc : ExtOrd → ExtOrd} (henc : BoundedMap req.R enc)
    (hbotP : ∀ d, enc (P d) = ⊥ → P d = ⊥) {root : Finset ιQ × ℕ}
    (κ : DQ.below root → DA.below (DA.cell req.C)) (hroot_enc : ∀ r, enc (P r.1) = e (κ r))
    (hZ : ∀ z ∈ req.Z, P z = ⊥)
    (hF : ∀ f ∈ req.F, enc (P f) = extVisibilityReplace (e (req.ρ f)) req.N (req.off f))
    (hT : ∀ y ∈ req.T, enc (P y) = extVisibilityReplace (e req.a) req.N req.R)
    (hframe : req.T.Nonempty → ∀ f ∈ req.F,
      extVisibilityReplace (e (req.ρ f)) req.N (req.off f) ≤
        extVisibilityReplace (e req.a) req.N req.R) :
    RespectsSemantics semQ (fun d => enc (P d)) ∧ (∀ r, enc (P r.1) = e (κ r)) ∧
      req.Correct e (fun d => enc (P d)) ∧
      (req.T.Nonempty → ∀ f ∈ req.F, req.tOf e f ≤ req.dOf e) := by
  refine ⟨?_, hroot_enc, ⟨?_, ?_, ?_⟩, ?_⟩
  · refine RespectsSemantics.of_below_top below_top
      (map_respects_of_same_bottom_pattern (hP.toBelow top) (hP.toBelow top)
        (fun d => d.2.2.trans top_le_R) henc ?_)
    intro d
    exact ⟨hbotP d.1, fun h => by rw [h, henc.bot]⟩
  · intro z hz
    change min (enc (P z)) (e req.capCell) = ⊥
    rw [hZ z hz, henc.bot]
    exact min_eq_left bot_le
  · intro f hf
    change min (enc (P f)) (e req.capCell) = req.tOf e f
    rw [hF f hf]
    rfl
  · intro y hy
    change req.dOf e ≤ min (enc (P y)) (e req.capCell)
    rw [hT y hy]
    exact le_rfl
  · intro hT' f hf
    exact min_le_min_right _ (hframe hT' f hf)

/-- **The assembled relative data**: the cleaned donor is *constructed* from the actual
labelling and the cap's row; the template and its four properties are supplied by
`template_of_encoding` or `template_of_encoding_capped`. -/
noncomputable def mkRelativeData (req : Requests DA DQ) (grade_C : DA.grade req.C = req.N)
    (hrow : RespectsSemanticsBelow semA (DA.cell req.C) (semA.E req.C))
    {u₀ : Cell DA → ExtOrd} (hu₀ : RespectsSemantics semA u₀) (hC : u₀ req.C = ⊤)
    (a_ne : u₀ req.a.1 ≠ ⊥) (ρ_ne : ∀ f ∈ req.F, u₀ (req.ρ f).1 ≠ ⊥)
    (off_lt : ∀ f ∈ req.F, req.off f ≤ req.N) {root top : Finset ιQ × ℕ}
    (root_mem : root ∈ Plan.gradedPlan DQ.plan) (top_mem : top ∈ Plan.gradedPlan DQ.plan)
    (root_le : GradedLe root top) (root_ne : root ≠ top)
    (below_top : ∀ d, GradedLe (DQ.cell d) top) (top_le_N : top.2 ≤ req.N)
    (κ : DQ.below root → DA.below (DA.cell req.C))
    (hroot : ∀ s : DA.below (DA.cell req.C) → ExtOrd,
      RespectsSemanticsBelow semA (DA.cell req.C) s →
        RespectsSemanticsBelow semQ root (fun d => s (κ d)))
    (bountiful : semQ.IsBountiful)
    (cover : ∀ d, d ∈ req.Z ∨ d ∈ req.F ∨ d ∈ req.T ∨ ∃ r : DQ.below root, r.1 = d)
    (V : Cell DQ → ExtOrd) (V_respects : RespectsSemantics semQ V)
    (V_root : ∀ r : DQ.below root, V r.1 = if u₀ (κ r).1 = ⊥ then ⊥ else semA.E req.C (κ r))
    (V_correct : req.Correct (fun d => if u₀ d.1 = ⊥ then ⊥ else semA.E req.C d) V)
    (frame : req.T.Nonempty → ∀ f ∈ req.F,
      req.tOf (fun d => if u₀ d.1 = ⊥ then ⊥ else semA.E req.C d) f ≤
        req.dOf (fun d => if u₀ d.1 = ⊥ then ⊥ else semA.E req.C d)) :
    RelativeData DA semA DQ semQ where
  req := req
  grade_C := grade_C
  ZA := {d | u₀ d.1 = ⊥}
  C_notin := by
    change ¬ u₀ req.C = ⊥
    rw [hC]; exact top_ne_bot
  a_notin := a_ne
  ρ_notin := ρ_ne
  off_lt := off_lt
  e := fun d => if u₀ d.1 = ⊥ then ⊥ else semA.E req.C d
  e_bot := fun d => by
    change (if u₀ d.1 = ⊥ then ⊥ else semA.E req.C d) = ⊥ ↔ u₀ d.1 = ⊥
    by_cases h : u₀ d.1 = ⊥
    · simp only [h, ite_true]
    · simp only [h, ite_false, iff_false]
      intro hE
      have _ := hrow
      obtain ⟨g, σ, _, _, hbot, _, _, hread⟩ := hu₀.locality req.C
      have hd := hread d
      change min (u₀ d.1) (u₀ req.C) = min (σ (semA.E req.C d)) (g (DA.grade d.1)) at hd
      rw [hC, min_top_right, hE, hbot, min_eq_left bot_le] at hd
      exact h hd
  e_eq := fun d hd => by
    have hd' : ¬ u₀ d.1 = ⊥ := hd
    change (if u₀ d.1 = ⊥ then ⊥ else semA.E req.C d) = _
    rw [ite_eq_right hd']
  root := root
  top := top
  root_mem := root_mem
  top_mem := top_mem
  root_le := root_le
  root_ne := root_ne
  below_top := below_top
  top_le_N := top_le_N
  κ := κ
  hroot := hroot
  bountiful := bountiful
  cover := cover
  V := V
  V_respects := V_respects
  V_root := V_root
  V_correct := V_correct
  frame := frame

/-- Capped template repair needs encoding commutation only through the donor's top grade. -/
theorem template_of_encoding_at_grade (req : Requests DA DQ)
    (e : DA.below (DA.cell req.C) → ExtOrd)
    (he : RespectsSemanticsBelow semA (DA.cell req.C) e) (ha_ne : e req.a ≠ ⊥)
    {P : Cell DQ → ExtOrd} (hP : RespectsSemantics semQ P) {root top : Finset ιQ × ℕ}
    (root_mem : root ∈ Plan.gradedPlan DQ.plan) (top_mem : top ∈ Plan.gradedPlan DQ.plan)
    (root_le : GradedLe root top) (root_ne : root ≠ top)
    (below_top : ∀ d, GradedLe (DQ.cell d) top)
    (κ : DQ.below root → DA.below (DA.cell req.C))
    (hroot : ∀ s : DA.below (DA.cell req.C) → ExtOrd,
      RespectsSemanticsBelow semA (DA.cell req.C) s →
        RespectsSemanticsBelow semQ root (fun d => s (κ d)))
    (bountiful : semQ.IsBountiful)
    {enc : ExtOrd → ExtOrd} (henc : BoundedMap top.2 enc)
    (hbotP : ∀ d, enc (P d) = ⊥ → P d = ⊥)
    (hvis : SelfVis top.2 (extVisibilityReplace (e req.a) req.N req.R))
    (hroot_cap : ∀ r, min (enc (P r.1)) (extVisibilityReplace (e req.a) req.N req.R) =
      min (e (κ r)) (extVisibilityReplace (e req.a) req.N req.R))
    (hZ : ∀ z ∈ req.Z, P z = ⊥)
    (hF : ∀ f ∈ req.F, enc (P f) = extVisibilityReplace (e (req.ρ f)) req.N (req.off f))
    (hFlt : ∀ f ∈ req.F, extVisibilityReplace (e (req.ρ f)) req.N (req.off f) <
      extVisibilityReplace (e req.a) req.N req.R)
    (hT : ∀ y ∈ req.T, enc (P y) = extVisibilityReplace (e req.a) req.N req.R) :
    ∃ V : Cell DQ → ExtOrd, RespectsSemantics semQ V ∧ (∀ r, V r.1 = e (κ r)) ∧
      req.Correct e V ∧ (req.T.Nonempty → ∀ f ∈ req.F, req.tOf e f ≤ req.dOf e) ∧
      (∀ f ∈ req.F, V f = extVisibilityReplace (e (req.ρ f)) req.N (req.off f)) ∧
      (∀ y ∈ req.T, extVisibilityReplace (e req.a) req.N req.R ≤ V y) ∧
      ∀ z ∈ req.Z, V z = ⊥ := by
  set h := extVisibilityReplace (e req.a) req.N req.R with hh
  have hne : h ≠ ⊥ := fun h0 => ha_ne ((evr_eq_bot_iff _ _).mp h0)
  -- the encoded candidate is lawful
  have hV0 : RespectsSemantics semQ (fun d => enc (P d)) :=
    RespectsSemantics.of_below_top below_top
      (map_respects_of_same_bottom_pattern (hP.toBelow top) (hP.toBelow top)
        (fun d => d.2.2) henc
        (fun d => ⟨hbotP d.1, fun h => by rw [h, henc.bot]⟩))
  -- restore the literal donor root at cap `h`
  obtain ⟨q', hq', hcap, hface⟩ := bountiful root top root_mem top_mem root_le root_ne
    (fun d => e (κ d)) (fun d => enc (P d.1)) h (hroot e he) (hV0.toBelow top)
    hvis (fun d => hroot_cap d)
  set V : Cell DQ → ExtOrd := fun d => q' ⟨d, below_top d⟩ with hVdef
  have hVr : RespectsSemantics semQ V := RespectsSemantics.of_below_top below_top hq'
  have hVcap : ∀ d, min (V d) h = min (enc (P d)) h := fun d => hcap ⟨d, below_top d⟩
  have hVF : ∀ f ∈ req.F, V f = extVisibilityReplace (e (req.ρ f)) req.N (req.off f) := by
    intro f hf
    have h1 := hVcap f
    rw [hF f hf, min_eq_left (hFlt f hf).le] at h1
    -- KVC's RelativeLift exports this scalar helper without GuardActivation.
    exact eq_of_min_eq_of_lt' h1 (hFlt f hf)
  have hVT : ∀ y ∈ req.T, h ≤ V y := by
    intro y hy
    have h1 := hVcap y
    rw [hT y hy, min_self] at h1
    exact min_eq_right_iff.mp h1
  have hVZ : ∀ z ∈ req.Z, V z = ⊥ := by
    intro z hz
    have h1 := hVcap z
    rw [hZ z hz, henc.bot, min_eq_left bot_le] at h1
    rcases min_eq_bot.mp h1 with h2 | h2
    · exact h2
    · exact absurd h2 hne
  refine ⟨V, hVr, fun r => hface r, ⟨?_, ?_, ?_⟩, ?_, hVF, hVT, hVZ⟩
  · intro z hz
    rw [hVZ z hz]
    exact min_eq_left bot_le
  · intro f hf
    rw [hVF f hf]
    rfl
  · intro y hy
    exact min_le_min_right _ (hVT y hy)
  · intro _ f hf
    exact min_le_min_right _ (hFlt f hf).le

/-- **The template from an encoding, with root agreement below the top code only.**  When
the encoded candidate agrees with the donor's root only below `h = R_{N,R}(e a)` (the case of
top-labelled root cells, whose sources dominate `h`), the candidate's bountifulness at the
root–top pair at cap `h` restores the literal donor root while retaining every `h`-reading;
the exact requests must then sit strictly below `h`. -/
theorem template_of_encoding_capped (req : Requests DA DQ)
    (e : DA.below (DA.cell req.C) → ExtOrd)
    (he : RespectsSemanticsBelow semA (DA.cell req.C) e) (ha_ne : e req.a ≠ ⊥)
    {P : Cell DQ → ExtOrd} (hP : RespectsSemantics semQ P) {root top : Finset ιQ × ℕ}
    (root_mem : root ∈ Plan.gradedPlan DQ.plan) (top_mem : top ∈ Plan.gradedPlan DQ.plan)
    (root_le : GradedLe root top) (root_ne : root ≠ top)
    (below_top : ∀ d, GradedLe (DQ.cell d) top) (top_le_R : top.2 ≤ req.R)
    (κ : DQ.below root → DA.below (DA.cell req.C))
    (hroot : ∀ s : DA.below (DA.cell req.C) → ExtOrd,
      RespectsSemanticsBelow semA (DA.cell req.C) s →
        RespectsSemanticsBelow semQ root (fun d => s (κ d)))
    (bountiful : semQ.IsBountiful)
    {enc : ExtOrd → ExtOrd} (henc : BoundedMap req.R enc)
    (hbotP : ∀ d, enc (P d) = ⊥ → P d = ⊥)
    (hvis : SelfVis req.R (extVisibilityReplace (e req.a) req.N req.R))
    (hroot_cap : ∀ r, min (enc (P r.1)) (extVisibilityReplace (e req.a) req.N req.R) =
      min (e (κ r)) (extVisibilityReplace (e req.a) req.N req.R))
    (hZ : ∀ z ∈ req.Z, P z = ⊥)
    (hF : ∀ f ∈ req.F, enc (P f) = extVisibilityReplace (e (req.ρ f)) req.N (req.off f))
    (hFlt : ∀ f ∈ req.F, extVisibilityReplace (e (req.ρ f)) req.N (req.off f) <
      extVisibilityReplace (e req.a) req.N req.R)
    (hT : ∀ y ∈ req.T, enc (P y) = extVisibilityReplace (e req.a) req.N req.R) :
    ∃ V : Cell DQ → ExtOrd, RespectsSemantics semQ V ∧ (∀ r, V r.1 = e (κ r)) ∧
      req.Correct e V ∧ (req.T.Nonempty → ∀ f ∈ req.F, req.tOf e f ≤ req.dOf e) ∧
      (∀ f ∈ req.F, V f = extVisibilityReplace (e (req.ρ f)) req.N (req.off f)) ∧
      (∀ y ∈ req.T, extVisibilityReplace (e req.a) req.N req.R ≤ V y) ∧
      ∀ z ∈ req.Z, V z = ⊥ := by
  exact template_of_encoding_at_grade req e he ha_ne hP root_mem top_mem root_le root_ne
    below_top κ hroot bountiful
    ⟨henc.bot, henc.mono, fun x k i hk hi => henc.comm x k i (hk.trans top_le_R) hi⟩
    hbotP (hvis.mono top_le_R) hroot_cap hZ hF hFlt hT

/-- The assembled data's donor is lawful below the cap (donor cleaning). -/
theorem mkRelativeData_e_respects (req : Requests DA DQ)
    (hrow : RespectsSemanticsBelow semA (DA.cell req.C) (semA.E req.C))
    {u₀ : Cell DA → ExtOrd} (hu₀ : RespectsSemantics semA u₀) (hC : u₀ req.C = ⊤) :
    RespectsSemanticsBelow semA (DA.cell req.C)
      (fun d => if u₀ d.1 = ⊥ then ⊥ else semA.E req.C d) := by
  obtain ⟨e', he', he'bot, he'eq⟩ := exists_cleanedDonor hrow hu₀ hC
  have : e' = fun d => if u₀ d.1 = ⊥ then ⊥ else semA.E req.C d := by
    funext d
    by_cases h : u₀ d.1 = ⊥
    · rw [ite_eq_left h]; exact (he'bot d).mpr h
    · rw [ite_eq_right h]; exact he'eq d h
  rwa [this] at he'

end Template

end VaughtConjecture.Knight

end

end _Consolidated_016
