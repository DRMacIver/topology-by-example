/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Logic.Relation
public import VaughtConjecture.Layer051
public import VaughtConjecture.Layer061

/-!
# `VaughtConjecture.Layer068`

DAG-level consolidated bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.GradeOneCutGraph
section _Consolidated_001

/-! # Unary implication graphs for grade-one bottom cuts

In a fixed source order, the guarded block implication
`bottom d → bottom e ∨ bottom c` is unary: it forces bottom at the
source-smaller of c and e. Together with downward source-order edges,
these implications describe exactly the admissible bottom cuts.

Extension is possible exactly when reachability from the required bottom
occurrences does not reach a protected nonbottom occurrence. A retraction
of the new implication graph into the old reachability relation proves
preservation, without assuming sections or choosing ordinal output labels.

These are grade-one structural results. A source/block table must still
be identified with the actual consistent semantics before the semantic
corollary applies. No new geometry or general successor is constructed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd

namespace CutGraph

variable {X Y S : Type*} [LinearOrder S]

/-- Select an occurrence, not a quotient source class. -/
def lower (E : Y → S) (c e : Y) : Y := if E c ≤ E e then c else e

theorem lower_le_left (E : Y → S) (c e : Y) : E (lower E c e) ≤ E c := by
  unfold lower
  split_ifs with h
  · exact le_rfl
  · exact le_of_lt (lt_of_not_ge h)

theorem lower_le_right (E : Y → S) (c e : Y) : E (lower E c e) ≤ E e := by
  unfold lower
  split_ifs with h
  · exact h
  · exact le_rfl

/-- Downward source propagation and one unary edge per actual block triple. -/
def Edge (E : Y → S) (B : Y → Y → Y → Prop) (d e : Y) : Prop :=
  E e ≤ E d ∨ ∃ c f, B c d f ∧ e = lower E c f

/-- Bottom flags are downward closed in the full source order. -/
def Down (E : Y → S) (z : Y → Bool) : Prop :=
  ∀ d e, E e ≤ E d → z d = true → z e = true

/-- Closed under unary bottom implications. -/
def Closed (R : Y → Y → Prop) (z : Y → Bool) : Prop :=
  ∀ d e, R d e → z d = true → z e = true

/-- The guarded block laws become unary exactly, not merely sufficiently. -/
theorem closed_iff (E : Y → S) (B : Y → Y → Y → Prop) (z : Y → Bool) :
    Closed (Edge E B) z ↔ Down E z ∧ BottomCut.Closed B z := by
  constructor
  · intro h
    refine ⟨fun d e hd => h d e (Or.inl hd), ?_⟩
    intro c d e hb hz
    rcases hz with hd | hc
    · have hl := h d (lower E c e) (Or.inr ⟨c, e, hb, rfl⟩) hd
      unfold lower at hl
      split_ifs at hl with he
      · exact Or.inr hl
      · exact Or.inl hl
    · exact Or.inr hc
  · rintro ⟨hd, hb⟩ d e (he | ⟨c, f, hcf, rfl⟩) hz
    · exact hd d e he hz
    · rcases hb c d f hcf (Or.inl hz) with hf | hc
      · exact hd f _ (lower_le_right E c f) hf
      · exact hd c _ (lower_le_left E c f) hc

theorem flag_down (E : Y → S) (a : Option Y) : Down E (BottomCut.flag E a) := by
  intro d e he hd
  cases a with
  | none => contradiction
  | some a =>
    simp only [BottomCut.flag, decide_eq_true_eq] at hd ⊢
    exact he.trans hd

/-- The least implication-closed set containing the mandatory bottom seeds. -/
def Forced (R : Y → Y → Prop) (Z : Y → Prop) (e : Y) : Prop :=
  ∃ d, Z d ∧ Relation.ReflTransGen R d e

theorem forced_self {R : Y → Y → Prop} {Z : Y → Prop} {d : Y} (hd : Z d) :
    Forced R Z d := ⟨d, hd, .refl⟩

theorem forced_step {R : Y → Y → Prop} {Z : Y → Prop} {d e : Y}
    (hd : Forced R Z d) (hde : R d e) : Forced R Z e := by
  obtain ⟨a, ha, had⟩ := hd
  exact ⟨a, ha, had.tail hde⟩

theorem Closed.reachable {R : Y → Y → Prop} {z : Y → Bool}
    (h : Closed R z) {d e : Y} (hde : Relation.ReflTransGen R d e)
    (hd : z d = true) : z e = true := by
  induction hde with
  | refl => exact hd
  | tail _ he ih => exact h _ _ he ih

theorem forced_le {R : Y → Y → Prop} {Z : Y → Prop} {z : Y → Bool}
    (h : Closed R z) (hZ : ∀ d, Z d → z d = true) {e : Y}
    (he : Forced R Z e) : z e = true := by
  obtain ⟨d, hd, hde⟩ := he
  exact h.reachable hde (hZ d hd)

variable [OrderBot S]

/-- Required bottom sources and literal protected bottom occurrences. -/
def Seeds (E : Y → S) (embed : X → Y) (z : X → Bool) (d : Y) : Prop :=
  E d = ⊥ ∨ ∃ x, embed x = d ∧ z x = true

/-- Raw admissibility retains both block laws and bottom-source obligations. -/
def Admissible (E : Y → S) (B : Y → Y → Y → Prop) (a : Option Y) : Prop :=
  BottomCut.Closed B (BottomCut.flag E a) ∧
    ∀ d, E d = ⊥ → BottomCut.flag E a d = true

omit [OrderBot S] in
/-- Every downward Boolean pattern on a finite source inventory is an
actual source cut; no distinct occurrences are identified. -/
theorem exists_cut [Finite Y] {E : Y → S} {z : Y → Bool} (hz : Down E z) :
    ∃ a : Option Y, BottomCut.flag E a = z := by
  have ho : ∀ d e, E d ≤ E e → BottomPattern.seed z d ≤ BottomPattern.seed z e := by
    intro d e hde
    by_cases he : z e = true
    · have hd := hz e d hde he
      simp [BottomPattern.seed, hd, he]
    · simp only [BottomPattern.seed, ite_eq_right he]
      split_ifs <;> simp
  obtain ⟨a, ha⟩ := BottomCut.exists_flag ho
  exact ⟨a, funext fun d => Bool.eq_iff_iff.mpr
    ((ha d).trans (BottomPattern.seed_eq_bot z d))⟩

/-- Exact extension test: no forced bottom may leak into a protected
nonbottom occurrence. Reachability includes bottom-source seeds. -/
theorem extension_iff [Finite Y] (E : Y → S) (B : Y → Y → Y → Prop)
    (embed : X → Y) (z : X → Bool) :
    (∃ a, Admissible E B a ∧ ∀ x, BottomCut.flag E a (embed x) = z x) ↔
      ∀ x, Forced (Edge E B) (Seeds E embed z) (embed x) → z x = true := by
  constructor
  · rintro ⟨a, ha, he⟩ x hx
    rw [← he x]
    apply forced_le ((closed_iff E B _).mpr ⟨flag_down E a, ha.1⟩) ?_ hx
    intro d hd
    rcases hd with hb | ⟨x, rfl, hz⟩
    · exact ha.2 d hb
    · exact (he x).trans hz
  · intro h
    classical
    let w : Y → Bool := fun d => decide (Forced (Edge E B) (Seeds E embed z) d)
    have hw : Closed (Edge E B) w := by
      intro d e hde hd
      exact decide_eq_true (forced_step (of_decide_eq_true hd) hde)
    obtain ⟨a, ha⟩ := exists_cut ((closed_iff E B w).mp hw).1
    refine ⟨a, ⟨?_, ?_⟩, ?_⟩
    · rw [ha]
      exact ((closed_iff E B w).mp hw).2
    · intro d hd
      rw [ha]
      exact decide_eq_true (forced_self (Or.inl hd))
    · intro x
      rw [ha]
      apply Bool.eq_iff_iff.mpr
      change decide (Forced (Edge E B) (Seeds E embed z) (embed x)) = true ↔ z x = true
      rw [decide_eq_true_eq]
      exact ⟨h x, fun hx => forced_self (Or.inr ⟨x, rfl, hx⟩)⟩

variable {T : Type*} [LinearOrder T] [OrderBot T]

/-- A graph retraction preserves every admissible old cut. New edges may
map to multi-step old implications; semantic section existence is not assumed. -/
theorem extension_of_retraction [Finite Y]
    (E : X → T) (F : Y → S) (B : X → X → X → Prop) (C : Y → Y → Y → Prop)
    (embed : X → Y) (π : Y → X) (hπ : ∀ x, π (embed x) = x)
    (hEdge : ∀ d e, Edge F C d e → Relation.ReflTransGen (Edge E B) (π d) (π e))
    (hBot : ∀ d, F d = ⊥ → E (π d) = ⊥)
    (a : Option X) (ha : Admissible E B a) :
    ∃ t, Admissible F C t ∧ ∀ x, BottomCut.flag F t (embed x) = BottomCut.flag E a x := by
  apply (extension_iff F C embed (BottomCut.flag E a)).mpr
  have ho := (closed_iff E B _).mpr ⟨flag_down E a, ha.1⟩
  have hn : Closed (Edge F C) (fun d => BottomCut.flag E a (π d)) :=
    fun d e hd => ho.reachable (hEdge d e hd)
  intro x hx
  have hh := forced_le hn (fun d hd => ?_) hx
  · simpa only [hπ] using hh
  · rcases hd with hb | ⟨x, rfl, hz⟩
    · exact ha.2 _ (hBot d hb)
    · simpa only [hπ] using hz

/-- Graph retractions compose at the implication level. This transports
paths, not faithful transformations. -/
theorem map_reachable {U V : Type*} {R : U → U → Prop} {R' : V → V → Prop}
    (π : U → V) (hπ : ∀ d e, R d e → Relation.ReflTransGen R' (π d) (π e))
    {d e : U} (h : Relation.ReflTransGen R d e) :
    Relation.ReflTransGen R' (π d) (π e) := by
  induction h with
  | refl => exact .refl
  | tail _ he ih => exact ih.trans (hπ _ _ he)

end CutGraph

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GradeOneGraphConservativity
section _Consolidated_002

/-! # Exact preservation by no new inherited bottom consequences

Every admissible inherited cut extends if and only if the target graph
has no new bottom consequences on inherited occurrences. Consequences
are computed from bottom sources and optionally one assumed bottom
occurrence. The no-assumption case is essential.

Unlike the sufficient graph-retraction rule, this is an exact criterion
and requires no choice of a donor for each new occurrence. It composes
under literal occurrence maps. These are finite source/block statements,
not a construction of consistent rows or a uniform successor theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting.CutGraph

variable {X Y S T : Type*} [LinearOrder S] [OrderBot S] [LinearOrder T] [OrderBot T]

/-- Bottom consequences with zero or one assumed bottom occurrence, always
including consequences of actual bottom sources. -/
def Rooted (E : X → S) (B : X → X → X → Prop) (a : Option X) (d : X) : Prop :=
  Forced (Edge E B) (fun e => E e = ⊥ ∨ a = some e) d

theorem rooted_self (E : X → S) (B : X → X → X → Prop) (d : X) :
    Rooted E B (some d) d := forced_self (Or.inr rfl)

/-- Every admissible bottom pattern obeys these rooted consequences. -/
theorem rooted_le {E : X → S} {B : X → X → X → Prop} {z : X → Bool}
    (hz : Closed (Edge E B) z) (hbot : ∀ d, E d = ⊥ → z d = true)
    {a : Option X} (ha : ∀ d, a = some d → z d = true)
    {d : X} (hd : Rooted E B a d) : z d = true := by
  apply forced_le hz ?_ hd
  intro e he
  exact he.elim (hbot e) (ha e)

/-- The complete set of rooted consequences is itself an admissible cut.
This gives the separating test pattern used in the necessity proof. -/
theorem rooted_cut [Finite X] (E : X → S) (B : X → X → X → Prop) (a : Option X) :
    ∃ b, Admissible E B b ∧ ∀ d, BottomCut.flag E b d = true ↔ Rooted E B a d := by
  classical
  let z : X → Bool := fun d => decide (Rooted E B a d)
  have hz : Closed (Edge E B) z := by
    intro d e he hd
    exact decide_eq_true (forced_step (of_decide_eq_true hd) he)
  obtain ⟨b, hb⟩ := exists_cut ((closed_iff E B z).mp hz).1
  refine ⟨b, ⟨?_, ?_⟩, ?_⟩
  · rw [hb]
    exact ((closed_iff E B z).mp hz).2
  · intro d hd
    rw [hb]
    exact decide_eq_true (forced_self (Or.inl hd))
  · intro d
    rw [hb]
    change decide (Rooted E B a d) = true ↔ Rooted E B a d
    exact ⟨of_decide_eq_true, decide_eq_true⟩

/-- Reflection of all inherited bottom consequences. The root `none`
tests mandatory bottom-source consequences, not an assumed bottom label. -/
def Conservative (E : X → S) (F : Y → T)
    (B : X → X → X → Prop) (C : Y → Y → Y → Prop) (embed : X → Y) : Prop :=
  ∀ (a : Option X) (d : X), Rooted F C (a.map embed) (embed d) → Rooted E B a d

/-- No new inherited consequence is exactly extension of every admissible
old cut. There is no graph-retraction or semantic-section hypothesis. -/
theorem allCuts_iff_conservative [Finite X] [Finite Y]
    (E : X → S) (F : Y → T) (B : X → X → X → Prop) (C : Y → Y → Y → Prop)
    (embed : X → Y) :
    (∀ a, Admissible E B a →
      ∃ b, Admissible F C b ∧ ∀ d, BottomCut.flag F b (embed d) = BottomCut.flag E a d) ↔
      Conservative E F B C embed := by
  constructor
  · intro hext a d hd
    obtain ⟨b, hb, hpat⟩ := rooted_cut E B a
    obtain ⟨t, ht, he⟩ := hext b hb
    have hclosed := (closed_iff F C _).mpr ⟨flag_down F t, ht.1⟩
    have hflag : BottomCut.flag F t (embed d) = true := by
      apply rooted_le hclosed ht.2 ?_ hd
      intro e heq
      cases a with
      | none => cases heq
      | some a =>
        have he' : embed a = e := Option.some.inj heq
        subst e
        rw [he a]
        exact (hpat a).mpr (rooted_self E B a)
    exact (hpat d).mp ((he d).symm.trans hflag)
  · intro h a ha
    apply (extension_iff F C embed (BottomCut.flag E a)).mpr
    have hclosed := (closed_iff E B _).mpr ⟨flag_down E a, ha.1⟩
    intro d hd
    obtain ⟨e, he, hed⟩ := hd
    rcases he with he | ⟨x, rfl, hx⟩
    · have hr : Rooted F C none (embed d) := ⟨e, Or.inl he, hed⟩
      apply rooted_le (a := none) hclosed ha.2 ?_ (h none d hr)
      intro e he
      cases he
    · have hr : Rooted F C (some (embed x)) (embed d) :=
        ⟨embed x, Or.inr rfl, hed⟩
      apply rooted_le hclosed ha.2 ?_ (h (some x) d hr)
      intro e he
      have he' : x = e := Option.some.inj he
      exact he' ▸ hx

/-- The earlier graph-retraction rule implies the exact condition, with
no finiteness needed for this implication. -/
theorem conservative_of_retraction
    (E : X → S) (F : Y → T) (B : X → X → X → Prop) (C : Y → Y → Y → Prop)
    (embed : X → Y) (π : Y → X) (hπ : ∀ d, π (embed d) = d)
    (hEdge : ∀ d e, Edge F C d e → Relation.ReflTransGen (Edge E B) (π d) (π e))
    (hBot : ∀ d, F d = ⊥ → E (π d) = ⊥) : Conservative E F B C embed := by
  intro a d hd
  obtain ⟨e, he, hed⟩ := hd
  have hp := map_reachable π hEdge hed
  rw [hπ] at hp
  refine ⟨π e, ?_, hp⟩
  rcases he with he | he
  · exact Or.inl (hBot e he)
  · cases a with
    | none => cases he
    | some a =>
      have he' : embed a = e := Option.some.inj he
      rw [← he', hπ]
      exact Or.inr rfl

/-- Consequence reflection composes, independently of any chosen retraction. -/
theorem Conservative.comp {Z U : Type*} [LinearOrder U] [OrderBot U]
    {E : X → S} {F : Y → T} {G : Z → U}
    {B : X → X → X → Prop} {C : Y → Y → Y → Prop} {H : Z → Z → Z → Prop}
    {i : X → Y} {j : Y → Z} (hi : Conservative E F B C i)
    (hj : Conservative F G C H j) : Conservative E G B H (j ∘ i) := by
  intro a d hd
  apply hi a d
  apply hj (a.map i) (i d)
  simpa only [Option.map_map, Function.comp_apply] using hd

end VaughtConjecture.Knight.FullRowLifting.CutGraph

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GradeOneGraphPreservation
section _Consolidated_003

/-! # Semantic grade-one preservation from implication graphs

The block relation is extracted from every actual nested row and its lower
domain. A retraction fixing the protected occurrences, preserving bottom
sources, and sending target edges to face paths supplies the cut trace.
With source-order trace and unique full controllers this gives every
original-cap lift of every lawful face, not just an installed display.

The graph retraction is a sufficient structural test, not a necessary
condition or a proof that a particular proposed graft satisfies it.
Consistency and the literal source equations are still required. No
grade-two, request-service, or uniform successor claim is made.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ CI : Finset ι × ℕ}

namespace CutGraph

/-- All block triples on the actual target lower domain. Nested occurrences
are included by their own cell maps, not identified by source equality. -/
def blocks (sem : Semantics D) (c d e : D.below BJ) : Prop :=
  ∃ (d' e' : D.below (D.cell c.1)),
    CellScheme.below.incl c d' = d ∧ CellScheme.below.incl c e' = e ∧
      blockFloor (sem.E c.1 d') = blockFloor (sem.E c.1 e')

theorem compatible_iff_closed (z : D.below BJ → Bool) :
    BottomPattern.Compatible sem z ↔ BottomCut.Closed (blocks sem) z := by
  constructor
  · intro h c d e hb hz
    obtain ⟨d', e', rfl, rfl, he⟩ := hb
    exact h c d' e' he hz
  · intro h c d e he hz
    exact h c _ _ ⟨d, e, rfl, rfl, he⟩ hz

/-- The raw graph's admissibility is the previously proved semantic
cut criterion with exactly the same flags and bottom-source obligations. -/
theorem admissible_iff (c : Controller D BJ) (a : Option (D.below BJ)) :
    BottomCut.Admissible (sem := sem) c a ↔ Admissible (c.row sem) (blocks sem) a := by
  exact and_congr (compatible_iff_closed _) Iff.rfl

/-- No ordinal-label or table-witness search occurs in this exact cut test. -/
theorem cutTrace_iff_reachability (h : GradedLe CI BJ)
    (b : Controller D CI) (c : Controller D BJ) :
    CutTrace (sem := sem) h b c ↔
      ∀ a, BottomCut.Admissible (sem := sem) b a → ∀ x,
        Forced (Edge (c.row sem) (blocks sem))
          (Seeds (c.row sem) (CellScheme.below.mono h) (BottomCut.flag (b.row sem) a))
          (CellScheme.below.mono h x) → BottomCut.flag (b.row sem) a x = true := by
  unfold CutTrace
  simp only [admissible_iff c]
  exact forall_congr' fun a => imp_congr_right fun _ =>
    extension_iff (c.row sem) (blocks sem) _ _

/-- A purely source/graph retraction constructs the cut trace for every
admissible protected face pattern. -/
theorem cutTrace_of_retraction (h : GradedLe CI BJ)
    (b : Controller D CI) (c : Controller D BJ)
    (π : D.below BJ → D.below CI) (hπ : ∀ d, π (CellScheme.below.mono h d) = d)
    (hEdge : ∀ d e, Edge (c.row sem) (blocks sem) d e →
      Relation.ReflTransGen (Edge (b.row sem) (blocks sem)) (π d) (π e))
    (hBot : ∀ d, c.row sem d = ⊥ → b.row sem (π d) = ⊥) :
    CutTrace (sem := sem) h b c := by
  intro a ha
  obtain ⟨t, ht, he⟩ := extension_of_retraction (b.row sem) (c.row sem)
    (blocks sem) (blocks sem) (CellScheme.below.mono h) π hπ hEdge hBot a
      ((admissible_iff b a).mp ha)
  exact ⟨t, (admissible_iff c t).mpr ht, he⟩

/-- Every lawful face lifts against every compatible target-local ambient
at the original permitted cap. The inputs contain no section hypothesis. -/
theorem liftsAt_of_retraction (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    (b : Controller D CI) (c : Controller D BJ)
    (hb : ∀ b' : Controller D CI, b' = b) (hc' : ∀ c' : Controller D BJ, c' = c)
    (hTrace : RowTrace (sem := sem) h b c)
    (π : D.below BJ → D.below CI) (hπ : ∀ d, π (CellScheme.below.mono h d) = d)
    (hEdge : ∀ d e, Edge (c.row sem) (blocks sem) d e →
      Relation.ReflTransGen (Edge (b.row sem) (blocks sem)) (π d) (π e))
    (hBot : ∀ d, c.row sem d = ⊥ → b.row sem (π d) = ⊥) :
    LiftsAt sem h :=
  (liftsAt_iff_traces_of_unique hc h hface htarget b c hb hc').mpr
    ⟨hTrace, cutTrace_of_retraction h b c π hπ hEdge hBot⟩

end CutGraph

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.GradeOneConservativeLifting
section _Consolidated_004

/-! # Exact grade-one lifting from conservative bottom implications

Under consistency and unique grade-one full controllers, unrestricted
lifting is equivalent to source-order trace and reflection of inherited
rooted bottom consequences. The latter includes the no-assumption case
for mandatory bottom sources. There is no cut-extension, section, ambient
completion, or graph-retraction existence hypothesis in the criterion.

All block triples come from the actual semantic rows. The theorem does
not identify KVC's rows, construct geometry, or prove a successor theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting.CutGraph

open AmalgamationPlan Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ CI : Finset ι × ℕ}

/-- The exact source-graph condition, with every actual row block retained. -/
theorem cutTrace_iff_conservative (h : GradedLe CI BJ)
    (b : Controller D CI) (c : Controller D BJ) :
    CutTrace (sem := sem) h b c ↔
      Conservative (b.row sem) (c.row sem) (blocks sem) (blocks sem)
        (CellScheme.below.mono h) := by
  unfold CutTrace
  simp only [admissible_iff]
  exact allCuts_iff_conservative (b.row sem) (c.row sem) _ _ _

/-- All lawful face inputs and target-local ambients, at all permitted
original caps, are governed exactly by these two source-data predicates. -/
theorem liftsAt_iff_conservative (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    (b : Controller D CI) (c : Controller D BJ)
    (hb : ∀ b' : Controller D CI, b' = b) (hc' : ∀ c' : Controller D BJ, c' = c) :
    LiftsAt sem h ↔ RowTrace (sem := sem) h b c ∧
      Conservative (b.row sem) (c.row sem) (blocks sem) (blocks sem)
        (CellScheme.below.mono h) := by
  rw [liftsAt_iff_traces_of_unique hc h hface htarget b c hb hc',
    cutTrace_iff_conservative]

/-- A new rooted consequence supplies a lawful binary face with no section.
This is semantic impossibility, not failure of a chosen replay certificate. -/
theorem no_section_of_new_consequence (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    (b : Controller D CI) (c : Controller D BJ) (Hc : CommonOrder (sem := sem) c)
    (hnew : ¬ Conservative (b.row sem) (c.row sem) (blocks sem) (blocks sem)
      (CellScheme.below.mono h)) :
    ∃ a : Option (D.below CI),
      RespectsSemanticsBelow sem CI (BottomPattern.seed (BottomCut.flag (b.row sem) a)) ∧
      ¬ ∃ s, RespectsSemanticsBelow sem BJ s ∧
        ∀ d, s (CellScheme.below.mono h d) =
          BottomPattern.seed (BottomCut.flag (b.row sem) a) d := by
  classical
  have hz : ¬ CutTrace (sem := sem) h b c :=
    fun hz => hnew ((cutTrace_iff_conservative h b c).mp hz)
  unfold CutTrace at hz
  push Not at hz
  obtain ⟨a, ha, hmiss⟩ := hz
  refine ⟨a, no_section_of_missing_cut hc h hface htarget b Hc a ha ?_⟩
  rintro ⟨t, ht, he⟩
  obtain ⟨d, hd⟩ := hmiss t ht
  exact hd (he d)

end VaughtConjecture.Knight.FullRowLifting.CutGraph

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.SeparatedGradeOne
section _Consolidated_005

/-! # Actual rows from a separated grade-one source profile

Grade-one rows are literal restrictions of one profile. Other rows are mute.
The profile is visible at grade one, monotone along same-grade availability
requests, and has at most one value in each source block. These are source
conditions, not assumptions of consistency, sections, or bountifulness.

Consistency and all inhabited grade-one lifts follow. The construction is
deliberately restricted: it does not preserve arbitrary pre-existing rows,
and it has no non-mute higher-grade controller.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SeparatedGradeOne

open AmalgamationPlan Transform Value ExtOrd FullRowLifting

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-- The source data of the construction; cells are never quotiented by value. -/
structure Profile (D : CellScheme A) where
  source : Cell D → ExtOrd
  visible : ∀ d, SelfVis 1 (source d)
  separated : ∀ d e, blockFloor (source d) = blockFloor (source e) → source d = source e
  available : ∀ d e, D.scope d ⊆ D.scope e → D.grade d = 1 → D.grade e = 1 →
    source d ≤ source e

namespace Profile

variable (F : Profile D)

/-- All rows are actual functions: shared-profile restrictions at grade one,
and constant bottom at the other grades. -/
def rows : Semantics D where
  E c d := if D.grade c = 1 then F.source d.1 else ⊥
  orderly c d := by
    split_ifs with hc
    · have hd : D.grade d.1 = 1 := le_antisymm (hc ▸ d.2.2) (D.grade_pos d.1)
      simpa only [hd] using (F.visible d.1).symm
    · exact (selfVis_bot _).symm

@[simp] theorem row_one {c : Cell D} (hc : D.grade c = 1)
    (d : D.below (D.cell c)) : F.rows.E c d = F.source d.1 := by
  simp only [rows, hc, ↓reduceIte]

@[simp] theorem row_mute {c : Cell D} (hc : D.grade c ≠ 1)
    (d : D.below (D.cell c)) : F.rows.E c d = ⊥ := by
  simp only [rows, hc, ↓reduceIte]

/-- Joint consistency, including actual availability inside every owner's
lower domain, follows directly from the source profile. -/
theorem consistent : F.rows.IsConsistent := by
  intro c
  refine ⟨F.rows.orderly c, ?_, ?_⟩
  · intro d
    by_cases hc : D.grade c = 1
    · have hd : D.grade d.1 = 1 := le_antisymm (hc ▸ d.2.2) (D.grade_pos d.1)
      have ht := (TransformsTo.refl
        (grade := fun e : D.below (D.cell d.1) => D.grade e.1) (F.rows.E d.1)).cap
        (fun e => e.2.2.trans hd.le) (F.visible d.1)
      simpa only [rows, hc, hd, ↓reduceIte, CellScheme.below.incl] using ht
    · have ht := (TransformsTo.refl
        (grade := fun e : D.below (D.cell d.1) => D.grade e.1) (F.rows.E d.1)).cap
        (fun e => e.2.2) (selfVis_bot (D.grade d.1))
      simpa only [F.row_mute hc, min_bot_right] using ht
  · intro d e hs _
    refine ⟨e, rfl, ?_⟩
    by_cases hc : D.grade c = 1
    · rw [F.row_one hc, F.row_one hc]
      exact F.available d.1 e.1 hs
        (le_antisymm (hc ▸ d.2.2) (D.grade_pos d.1))
        (le_antisymm (hc ▸ e.2.2) (D.grade_pos e.1))
    · simp only [F.row_mute hc, le_refl]

variable {CI BJ : Finset ι × ℕ}

theorem controller_row (c : Controller D BJ) (hgrade : BJ.2 = 1) (d : D.below BJ) :
    c.row F.rows d = F.source d.1 :=
  F.row_one ((congrArg Prod.snd c.2).trans hgrade) _

/-- Every block implication is already downward in the common source order.
This is the property the failed agreement-cap tower does not supply. -/
theorem edge_le (hgrade : BJ.2 = 1) (c : Controller D BJ) (d e : D.below BJ)
    (h : CutGraph.Edge (c.row F.rows) (CutGraph.blocks F.rows) d e) :
    F.source e.1 ≤ F.source d.1 := by
  rcases h with h | ⟨b, f, hb, rfl⟩
  · simpa only [F.controller_row c hgrade] using h
  · obtain ⟨d', f', rfl, rfl, he⟩ := hb
    have hb : D.grade b.1 = 1 := le_antisymm (hgrade ▸ b.2.2) (D.grade_pos b.1)
    rw [F.row_one hb, F.row_one hb] at he
    have heq := F.separated d'.1 f'.1 he
    have hlow := CutGraph.lower_le_right (c.row F.rows) b (CellScheme.below.incl b f')
    rw [F.controller_row c hgrade, F.controller_row c hgrade] at hlow
    exact hlow.trans_eq heq.symm

/-- No target path creates a new bottom consequence at a protected occurrence. -/
theorem conservative (h : GradedLe CI BJ) (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    (b : Controller D CI) (c : Controller D BJ) :
    CutGraph.Conservative (b.row F.rows) (c.row F.rows)
      (CutGraph.blocks F.rows) (CutGraph.blocks F.rows) (CellScheme.below.mono h) := by
  intro a d hd
  obtain ⟨e, he, hed⟩ := hd
  have path_le : ∀ {u v : D.below BJ},
      Relation.ReflTransGen (CutGraph.Edge (c.row F.rows) (CutGraph.blocks F.rows)) u v →
      F.source v.1 ≤ F.source u.1 := by
    intro u v huv
    induction huv with
    | refl => exact le_rfl
    | tail _ hf ih => exact (F.edge_le htarget c _ _ hf).trans ih
  have hle : F.source d.1 ≤ F.source e.1 := path_le hed
  rcases he with he | he
  · have hed : b.row F.rows d = ⊥ := by
      rw [F.controller_row b hface]
      rw [F.controller_row c htarget] at he
      exact le_antisymm (he ▸ hle) bot_le
    exact CutGraph.forced_self (Or.inl hed)
  · cases a with
    | none => cases he
    | some a =>
      have hea : CellScheme.below.mono h a = e := Option.some.inj he
      subst e
      refine ⟨a, Or.inr rfl, .single (Or.inl ?_)⟩
      simpa only [F.controller_row b hface, CellScheme.below.mono_val] using hle

/-- All lawful grade-one face inputs lift against arbitrary target-local
ambients at every original cap, bottom and literal top included. -/
theorem liftsAt (hinj : Function.Injective D.cell) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    (b : Controller D CI) (c : Controller D BJ) : LiftsAt F.rows h := by
  apply (CutGraph.liftsAt_iff_conservative F.consistent h hface htarget b c
    (fun b' => Subtype.ext (hinj (b'.2.trans b.2.symm)))
    (fun c' => Subtype.ext (hinj (c'.2.trans c.2.symm)))).mpr
  refine ⟨rowTrace_of_restriction h b c ?_, F.conservative h hface htarget b c⟩
  intro d
  rw [F.controller_row c htarget, F.controller_row b hface]
  rfl

end Profile

end VaughtConjecture.Knight.SeparatedGradeOne

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.SeparatedGradeOneMute
section _Consolidated_006

/-! # Whole bountifulness of separated grade-one rows with mute higher rows

Mute labels are derived from locality, not imposed on the input. Restriction
to grade one and extension by bottom preserve respect in both directions.
Thus the constructed family is bountiful at every literal graded pair when
the carrier is complete and index-injective. The cap is never raised.

No higher-grade nonbottom request is served by this construction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SeparatedGradeOne.Profile

open AmalgamationPlan Transform Value ExtOrd FullRowLifting

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  (F : Profile D) {BJ : Finset ι × ℕ}

private theorem below_eta (d : D.below BJ) (h : GradedLe (D.cell d.1) BJ) :
    (⟨d.1, h⟩ : D.below BJ) = d := Subtype.ext rfl

/-- A mute owner's label is bottom in every lawful local input. -/
theorem mute_label {p : D.below BJ → ExtOrd} (hp : RespectsSemanticsBelow F.rows BJ p)
    (c : D.below BJ) (hc : D.grade c.1 ≠ 1) : p c = ⊥ := by
  rcases c with ⟨c, hcBJ⟩
  obtain ⟨g, σ, _, _, hbot, _, _, he⟩ := hp.locality ⟨c, hcBJ⟩
  have hh := he ⟨c, GradedLe.refl _⟩
  change min (p ⟨c, hcBJ⟩) (p ⟨c, hcBJ⟩) =
    min (σ (if D.grade c = 1 then F.source c else ⊥)) (g (D.grade c)) at hh
  simpa only [hc, ↓reduceIte, hbot, min_bot_left, min_self] using hh

/-- Extend a grade-one labelling by bottom at every higher-grade occurrence. -/
def extend (r : D.below (BJ.1, 1) → ExtOrd) (d : D.below BJ) : ExtOrd :=
  if hd : D.grade d.1 = 1 then r ⟨d.1, d.2.1, hd.le⟩ else ⊥

theorem extend_respects {r : D.below (BJ.1, 1) → ExtOrd}
    (hr : RespectsSemanticsBelow F.rows (BJ.1, 1) r) :
    RespectsSemanticsBelow F.rows BJ (extend r) where
  orderly d := by
    by_cases hd : D.grade d.1 = 1
    · simpa only [extend, hd, ↓reduceDIte] using hr.orderly ⟨d.1, d.2.1, hd.le⟩
    · simp only [extend, hd, ↓reduceDIte, extVisibilityReplace_bot]
  locality c := by
    by_cases hc : D.grade c.1 = 1
    · have ht := hr.locality ⟨c.1, c.2.1, hc.le⟩
      convert ht using 1
      funext d
      have hd : D.grade d.1 = 1 := le_antisymm (hc ▸ d.2.2) (D.grade_pos d.1)
      simp only [extend, CellScheme.below.incl, hd, hc, ↓reduceDIte]
    · have ht := (TransformsTo.refl
        (grade := fun d : D.below (D.cell c.1) => D.grade d.1) (F.rows.E c.1)).cap
        (fun d => d.2.2) (selfVis_bot (D.grade c.1))
      simpa only [extend, hc, ↓reduceDIte, min_bot_right] using ht
  availability d e hs hg := by
    by_cases hd : D.grade d.1 = 1
    · have he : D.grade e.1 = 1 := hg.symm.trans hd
      obtain ⟨⟨f, hf₀⟩, hf, hle⟩ :=
        hr.availability ⟨d.1, d.2.1, hd.le⟩ ⟨e.1, e.2.1, he.le⟩ hs hg
      have hfgrade : D.grade f = 1 := (congrArg Prod.snd hf).trans he
      have hfbelow : GradedLe (D.cell f) BJ := by rw [hf]; exact e.2
      refine ⟨⟨f, hfbelow⟩, hf, ?_⟩
      simpa only [extend, hd, hfgrade, ↓reduceDIte] using hle
    · exact ⟨e, rfl, by simp only [extend, hd, ↓reduceDIte, bot_le]⟩

/-- Every lawful input is recovered from its grade-one restriction; no
ambient extension is needed for this normal form. -/
theorem extend_restrict {p : D.below BJ → ExtOrd} (hJ : 1 ≤ BJ.2)
    (hp : RespectsSemanticsBelow F.rows BJ p) :
    extend (fun d => p (CellScheme.below.mono (show GradedLe (BJ.1, 1) BJ from
      ⟨Finset.Subset.refl _, hJ⟩) d)) = p := by
  funext d
  by_cases hd : D.grade d.1 = 1
  · simp only [extend, hd, ↓reduceDIte, CellScheme.below.mono, below_eta]
  · simp only [extend, hd, ↓reduceDIte, F.mute_label hp d hd]

/-- Grade one belongs to the plan at every scope appearing in a graded index. -/
theorem one_mem {J : Finset ι × ℕ} (hJ : J ∈ Plan.gradedPlan D.plan) :
    (J.1, 1) ∈ Plan.gradedPlan D.plan := by
  obtain ⟨hs, hg, hcard⟩ := Plan.mem_gradedPlan.mp hJ
  exact Plan.mem_gradedPlan.mpr ⟨hs, Nat.zero_lt_one, (Nat.succ_le_of_lt hg).trans hcard⟩

/-- Whole-scheme unrestricted bountifulness for the constructed rows.
Completeness and index injectivity are geometric, not extension hypotheses. -/
theorem bountiful (hinj : Function.Injective D.cell) (hcomplete : D.IsComplete) :
    F.rows.IsBountiful := by
  intro CI BJ hCI hBJ h _ p q γ hp hq hγ hag
  have hI : 1 ≤ CI.2 := (Plan.mem_gradedPlan.mp hCI).2.1
  have hJ : 1 ≤ BJ.2 := (Plan.mem_gradedPlan.mp hBJ).2.1
  let i : GradedLe (CI.1, 1) CI := ⟨Finset.Subset.refl _, hI⟩
  let j : GradedLe (BJ.1, 1) BJ := ⟨Finset.Subset.refl _, hJ⟩
  let ij : GradedLe (CI.1, 1) (BJ.1, 1) := ⟨h.1, le_rfl⟩
  obtain ⟨b, hb⟩ := hcomplete _ (one_mem hCI)
  obtain ⟨c, hc⟩ := hcomplete _ (one_mem hBJ)
  have hp1 := hp.mono i
  have hq1 := hq.mono j
  have hγJ : SelfVis BJ.2 γ := hγ
  have hγ1 : SelfVis 1 γ := hγJ.mono hJ
  obtain ⟨r, hr, hcap, hpres⟩ := F.liftsAt hinj ij rfl rfl ⟨b, hb⟩ ⟨c, hc⟩
    _ _ γ hp1 hq1 hγ1 (fun d => hag (CellScheme.below.mono i d))
  refine ⟨extend r, F.extend_respects hr, ?_, ?_⟩
  · intro d
    by_cases hd : D.grade d.1 = 1
    · have hh := hcap ⟨d.1, d.2.1, hd.le⟩
      simpa only [extend, hd, ↓reduceDIte, CellScheme.below.mono, below_eta] using hh
    · simp only [extend, hd, ↓reduceDIte, F.mute_label hq d hd]
  · intro d
    by_cases hd : D.grade d.1 = 1
    · have hh := hpres ⟨d.1, d.2.1, hd.le⟩
      simpa only [extend, CellScheme.below.mono, hd, ↓reduceDIte, below_eta] using hh
    · simp only [extend, CellScheme.below.mono, hd, ↓reduceDIte, F.mute_label hp d hd]

end VaughtConjecture.Knight.SeparatedGradeOne.Profile

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.SeparatedGradeOneCoding
section _Consolidated_007

/-! # Producing separated source profiles by one common codebook

Grade-one coding of visible labels has exactly offset one at every nonbottom
value. Thus equality of block floors is equality of codes. This supplies the
separation hypothesis of the actual bountiful row construction, including
inputs with literal top. The selected uncoded labels themselves respect the
new rows by direct outgoing witnesses, not by faithful composition.

This is not a replacement for arbitrary inherited rows. The source profile
is shared by all grade-one rows, and every higher-grade row remains mute.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SeparatedGradeOne

open AmalgamationPlan Transform Value ExtOrd FullRowLifting

/-- The fixed offset-one source form. -/
noncomputable def band (n : ℕ) : ExtOrd := ofOrd (Ordinal.omega0 * n + (1 : ℕ))

theorem band_visible (n : ℕ) : SelfVis 1 (band n) := by
  rw [band, selfVis_ofOrd_iff]
  exact (finitePart_mul_add n 1).ge

theorem band_coded (n k : ℕ) : IsCodedLabel k (band n) :=
  Or.inr ⟨n, 1, by omega, rfl⟩

theorem band_mono {m n : ℕ} (h : m ≤ n) : band m ≤ band n := by
  apply ofOrd_le_ofOrd.mpr
  gcongr

theorem band_floor (n : ℕ) : blockFloor (band n) = ofOrd (Ordinal.omega0 * n) := by
  rw [band, blockFloor_ofOrd, limitPart_mul_add n 1]

theorem band_separated {m n : ℕ} (h : blockFloor (band m) = blockFloor (band n)) :
    band m = band n := by
  rw [band_floor, band_floor] at h
  have he : Ordinal.omega0 * m = Ordinal.omega0 * n := ofOrd_inj.mp h
  exact congrArg (fun a => ofOrd (a + (1 : ℕ))) he

/-- Shared grade-one coding puts every nonbottom source at offset exactly one. -/
theorem encode_shape (S : Finset Ordinal.{0}) {x : ExtOrd} (hx : SelfVis 1 x) :
    SourceCode.encode 1 S x = ⊥ ∨ ∃ n, SourceCode.encode 1 S x = band n := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨(keys 1 S).card + 1, rfl⟩
  · refine Or.inr ⟨blockOf 1 S v, ?_⟩
    change ofOrd (Ordinal.omega0 * blockOf 1 S v + (min (finitePart v) 1 : ℕ)) = _
    rw [min_eq_right (selfVis_ofOrd_iff.mp hx)]
    rfl

theorem encode_separated (S : Finset Ordinal.{0}) {x y : ExtOrd}
    (hx : SelfVis 1 x) (hy : SelfVis 1 y)
    (h : blockFloor (SourceCode.encode 1 S x) = blockFloor (SourceCode.encode 1 S y)) :
    SourceCode.encode 1 S x = SourceCode.encode 1 S y := by
  rcases encode_shape S hx with hx | ⟨m, hx⟩
  · rcases encode_shape S hy with hy | ⟨n, hy⟩
    · exact hx.trans hy.symm
    · rw [hx, hy, blockFloor_bot, band_floor] at h
      exact False.elim ((ofOrd_ne_bot _) h.symm)
  · rcases encode_shape S hy with hy | ⟨n, hy⟩
    · rw [hx, hy, band_floor, blockFloor_bot] at h
      exact False.elim ((ofOrd_ne_bot _) h)
    · rw [hx, hy] at h ⊢
      exact band_separated h

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-- A numerical rank monotone along the grade-one scope inclusions produces
actual separated source data, independently of output labels. -/
noncomputable def ofRanks (rank : Cell D → ℕ)
    (hm : ∀ d e, D.scope d ⊆ D.scope e → D.grade d = 1 → D.grade e = 1 → rank d ≤ rank e) :
    Profile D where
  source d := band (rank d)
  visible _ := band_visible _
  separated _ _ h := band_separated h
  available d e hs hd he := band_mono (hm d e hs hd he)

/-- A common finite codebook constructs a profile from scope-monotone labels.
Supported values may include bottom and literal top. -/
noncomputable def ofLabels (S : Finset Ordinal.{0}) (p : Cell D → ExtOrd)
    (hv : ∀ d, SelfVis 1 (p d)) (hS : ∀ d, SourceCode.Supported S (p d))
    (hm : ∀ d e, D.scope d ⊆ D.scope e → D.grade d = 1 → D.grade e = 1 → p d ≤ p e) :
    Profile D where
  source d := SourceCode.encode 1 S (p d)
  visible d := SourceCode.encode_selfVis 1 S le_rfl (hv d)
  separated d e := encode_separated S (hv d) (hv e)
  available d e hs hd he := SourceCode.encode_le 1 S (hS d) (hS e) (hm d e hs hd he)

theorem ofLabels_coded (S : Finset Ordinal.{0}) (p : Cell D → ExtOrd)
    (hv : ∀ d, SelfVis 1 (p d)) (hS : ∀ d, SourceCode.Supported S (p d))
    (hm : ∀ d e, D.scope d ⊆ D.scope e → D.grade d = 1 → D.grade e = 1 → p d ≤ p e) :
    (ofLabels S p hv hS hm).rows.IsCoded := by
  intro c d
  by_cases hc : D.grade c = 1
  · rw [Profile.row_one _ hc, hc]
    exact SourceCode.encode_coded 1 S _
  · exact Or.inl (Profile.row_mute _ hc d)

/-- The original selected labels respect the newly constructed rows. The
outgoing witness is direct at each actual owner cap; top is recovered literally. -/
theorem ofLabels_respects (S : Finset Ordinal.{0}) (p : Cell D → ExtOrd)
    (hv : ∀ d, SelfVis 1 (p d)) (hS : ∀ d, SourceCode.Supported S (p d))
    (hm : ∀ d e, D.scope d ⊆ D.scope e → D.grade d = 1 → D.grade e = 1 → p d ≤ p e)
    (hMute : ∀ d, D.grade d ≠ 1 → p d = ⊥) :
    RespectsSemantics (ofLabels S p hv hS hm).rows p where
  orderly d := by
    by_cases hd : D.grade d = 1
    · simpa only [hd] using (hv d).symm
    · simp only [hMute d hd, extVisibilityReplace_bot]
  locality c := by
    by_cases hc : D.grade c = 1
    · have ht := SourceCode.outgoing (fun d : D.below (D.cell c) => D.grade d.1)
        (fun d => p d.1) 1 S (fun d => d.2.2.trans hc.le) (fun d => hS d.1) (hv c)
      simpa only [Profile.rows, hc, ↓reduceIte, ofLabels] using ht
    · simpa only [hMute c hc, min_bot_right] using
        (TransformsTo.to_bot (grade := fun d : D.below (D.cell c) => D.grade d.1)
          ((ofLabels S p hv hS hm).rows.E c))
  availability d e hs hg := by
    refine ⟨e, rfl, ?_⟩
    by_cases hd : D.grade d = 1
    · exact hm d e hs hd (hg.symm.trans hd)
    · rw [hMute d hd]
      exact bot_le

/-- The structural construction supplies a genuine legal domain when the
given carrier is complete and index-injective. -/
noncomputable def domain {n : ℕ} {D : CellScheme (ι := Fin n) Finset.univ}
    (hinj : Function.Injective D.cell) (hcomplete : D.IsComplete)
    (p : Cell D → ExtOrd) (hv : ∀ d, SelfVis 1 (p d))
    (hm : ∀ d e, D.scope d ⊆ D.scope e → D.grade d = 1 → D.grade e = 1 → p d ≤ p e) :
    SemScheme n where
  scheme := D
  rows := (ofLabels (primRange p) p hv (SourceCode.supported_primRange p) hm).rows
  rows_coded := ofLabels_coded _ _ _ _ _
  consistent := Profile.consistent _
  bountiful := Profile.bountiful _ hinj hcomplete
  complete := hcomplete

end VaughtConjecture.Knight.SeparatedGradeOne

end

end _Consolidated_007
