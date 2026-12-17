/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Karp.All
public import Mathlib.Logic.Equiv.Fin.Basic
public import VaughtConjecture.Layer006
public import VaughtConjecture.Layer019
public import VaughtConjecture.Layer020
public import VaughtConjecture.Layer021

/-!
# `VaughtConjecture.Layer035`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.ChartKarp
section _Consolidated_001

/-! # The Karp bridge: potential isomorphism of chart structures (#137)

The semantic boundary object between the Knight-specific producer mathematics and standard
model theory is `InfinitaryLogic`'s `PotentialIso` — a family of finite tuple pairs containing
the empty pair, atomically compatible, and closed under one-point forth/back — **of the stage
chart structures** (`stageStructureOf`, `Knight/ChartLanguage.lean`).  This module contains the
consumer direction:

* `nonempty_iso_of_potentialIso` — a `PotentialIso` between `stageStructureOf R` and
  `stageStructureOf R'` yields an actual isomorphism `Realization.Iso R R'` on countable
  carriers.  The standard countable potential-isomorphism theorem
  (`PotentialIso.countable_toEquiv`) constructs the chart-structure isomorphism, and
  `isIsoOfStageStructureEquiv` reflects it back to the `Option`-valued labels;
* `potentialIsoOfCommonCharts` — the producer-facing constructor: a family of tuple pairs each
  witnessed by one common projected chart (`HasCommonChart`), with the empty pair and one-point
  forth/back, *is* a `PotentialIso` of the chart structures, by
  `sameAtomicType_of_commonChart` under exact face consistency on both sides;
* `nonempty_iso_of_commonCharts` — the composite: such a family yields `Realization.Iso R R'`
  on countable carriers.

There is deliberately **no** parallel Knight back-and-forth structure here: producers either
construct `PotentialIso` directly (its compatibility field, `SameAtomicType`, is exactly the
equal-atomic-diagram output of a transfer theorem) or feed common-chart certificates to
`potentialIsoOfCommonCharts`.  All transfinite back-and-forth recursion and formula induction
(`PotentialIso.family_bfEquiv`, `BFEquiv_implies_agreeQR`) live in `InfinitaryLogic` and are
not rebuilt.

**Never identify** (#137): a `PotentialIso` proves the *given* realizations isomorphic — it
does not construct selected descendant contexts, and equality of complete types does not
replace its forth/back fields.  No claim about atomic models or complete types is made.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open FirstOrder Language TypeTower

universe w w'

variable {α : LimitStage}

section Constructor

variable {M : Type w} {N : Type w'}
variable {R : KnightRealization α M} {R' : KnightRealization α N}

/-- A family of finite tuple pairs, each witnessed by one common projected Knight chart,
containing the empty pair and closed under one-point forth/back, is a standard potential
isomorphism of the stage chart structures: exact face consistency turns the common-chart
certificates into atomic compatibility.  This is the producer-facing constructor — the
Knight-specific side supplies exactly these four pieces of data, and every later
back-and-forth consequence is delegated to `InfinitaryLogic`. -/
noncomputable def potentialIsoOfCommonCharts
    (hR : R.IsExactParentConsistent) (hR' : R'.IsExactParentConsistent)
    (family : Set (Σ n : ℕ, (Fin n → M) × (Fin n → N)))
    (empty_mem : (⟨0, Fin.elim0, Fin.elim0⟩ : Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family)
    (commonChart : ∀ x ∈ family, HasCommonChart R R' x.2.1 x.2.2)
    (forth : ∀ x ∈ family, ∀ m : M,
      ∃ n' : N, (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family)
    (back : ∀ x ∈ family, ∀ n' : N,
      ∃ m : M, (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family) :
    @PotentialIso (stageLang α) (stageLang.isRelational α) M N
      (stageStructureOf R) (stageStructureOf R') := by
  letI instM : (stageLang α).Structure M := stageStructureOf R
  letI instN : (stageLang α).Structure N := stageStructureOf R'
  exact PotentialIso.ofExtensionFamily
    (fun n a b => (⟨n, a, b⟩ : Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family)
    empty_mem
    (fun h => sameAtomicType_of_commonChart hR hR' (commonChart _ h))
    (fun h => forth _ h)
    (fun h => back _ h)

end Constructor

section Countable

variable {M N : Type w}
variable {R : KnightRealization α M} {R' : KnightRealization α N}

/-- **The Karp bridge** (#137): on countable carriers, a standard potential isomorphism of the
stage chart structures yields an actual isomorphism of the underlying Knight realizations.
The standard countable potential-isomorphism theorem constructs the chart-structure
isomorphism, and `isIsoOfStageStructureEquiv` reflects it back to labels — no modelhood
hypothesis is needed. -/
theorem nonempty_iso_of_potentialIso [Countable M] [Countable N]
    (P : @PotentialIso (stageLang α) (stageLang.isRelational α) M N
      (stageStructureOf R) (stageStructureOf R')) :
    Nonempty (R.Iso R') := by
  let instM : (stageLang α).Structure M := stageStructureOf R
  let instN : (stageLang α).Structure N := stageStructureOf R'
  obtain ⟨e⟩ := P.countable_toEquiv
  exact ⟨e.toEquiv, isIsoOfStageStructureEquiv e⟩

/-- On countable carriers, a common-chart family with empty pair and one-point forth/back
yields an actual isomorphism of the underlying Knight realizations. -/
theorem nonempty_iso_of_commonCharts [Countable M] [Countable N]
    (hR : R.IsExactParentConsistent) (hR' : R'.IsExactParentConsistent)
    (family : Set (Σ n : ℕ, (Fin n → M) × (Fin n → N)))
    (empty_mem : (⟨0, Fin.elim0, Fin.elim0⟩ : Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family)
    (commonChart : ∀ x ∈ family, HasCommonChart R R' x.2.1 x.2.2)
    (forth : ∀ x ∈ family, ∀ m : M,
      ∃ n' : N, (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family)
    (back : ∀ x ∈ family, ∀ n' : N,
      ∃ m : M, (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family) :
    Nonempty (R.Iso R') :=
  nonempty_iso_of_potentialIso
    (potentialIsoOfCommonCharts hR hR' family empty_mem commonChart forth back)

end Countable

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.ExtendOneWith
section _Consolidated_002

/-! # One-point extension of a cell scheme with an explicit plan and explicit new cells

`CellScheme.extendOne` (`Knight/Domain.lean`) chooses the extended plan (`Plan.extendOnePlan`) and
takes one new cell per new graded pair.  A comparison context needs both to be **explicit**: the
plan is prescribed (the two-copy plan on `Fin 4` in `Knight/FourPointDuplication.lean`), and the new
cells are prescribed data (the copies of the old cells).  `CellScheme.extendOneWith` is the same
construction with the plan `Q` and the finite type of new cells `N` as parameters; the face equation
(`restrictFace_extendOneWith`) and completeness (`IsComplete.extendOneWith`) are the repository
proofs with the two chosen facts replaced by the hypotheses `hface` (the plan's face equation) and
`hnew` (every new graded pair has a new cell).  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

namespace CellScheme

variable {n : ℕ} (C : CellScheme (ι := Fin n) Finset.univ)
  (Q : Finset (Finset (Fin (n + 1)))) (hQ : Plan.IsPlan Finset.univ Q)
  (hface : ∀ B : Finset (Fin n), B.image Fin.castSuccEmb ∈ Q ↔ B ∈ C.plan)
  {N : Type*} [Fintype N] (newCell : N → Finset (Fin (n + 1)) × ℕ)
  (hnew_mem : ∀ x, newCell x ∈ Plan.gradedPlan Q)
  (hnew_last : ∀ x, Fin.last n ∈ (newCell x).1)

/-- **One-point extension with an explicit plan and explicit new cells**: the old cells with
their scopes pushed along `castSucc` (indices `Fin.castAdd`), then the new cells (indices
`Fin.natAdd`, enumerated by `Fintype.equivFin`). -/
noncomputable def extendOneWith : CellScheme (ι := Fin (n + 1)) Finset.univ where
  plan := Q
  isPlan := hQ
  card := C.card + Fintype.card N
  cell := Fin.append (fun i => pushGraded Fin.castSuccEmb (C.cell i))
    (fun j => newCell ((Fintype.equivFin N).symm j))
  cell_mem i := by
    induction i using Fin.addCases with
    | left i =>
      rw [Fin.append_left]
      have h := Plan.mem_gradedPlan.mp (C.cell_mem i)
      refine Plan.mem_gradedPlan.mpr ⟨?_, h.2.1, ?_⟩
      · exact (hface _).mpr h.1
      · change (C.cell i).2 ≤ ((C.cell i).1.image Fin.castSuccEmb).card
        rw [Finset.card_image_of_injective _ Fin.castSuccEmb.injective]
        exact h.2.2
    | right j =>
      rw [Fin.append_right]
      exact hnew_mem _

variable {C Q hQ hface newCell hnew_mem}

section Lemmas

theorem extendOneWith_plan : (extendOneWith C Q hQ hface newCell hnew_mem).plan = Q := rfl

theorem extendOneWith_card :
    (extendOneWith C Q hQ hface newCell hnew_mem).card = C.card + Fintype.card N := rfl

/-- The initial segment is a visible face. -/
theorem extendOneWith_visible :
    Finset.univ.image Fin.castSuccEmb ∈ (extendOneWith C Q hQ hface newCell hnew_mem).plan :=
  (hface _).mpr C.isPlan.domain_mem

@[simp] theorem extendOneWith_cell_castAdd (i : Cell C) :
    (extendOneWith C Q hQ hface newCell hnew_mem).cell (Fin.castAdd (Fintype.card N) i) =
      pushGraded Fin.castSuccEmb (C.cell i) :=
  Fin.append_left (fun i => pushGraded Fin.castSuccEmb (C.cell i))
    (fun j => newCell ((Fintype.equivFin N).symm j)) i

@[simp] theorem extendOneWith_scope_castAdd (i : Cell C) :
    (extendOneWith C Q hQ hface newCell hnew_mem).scope (Fin.castAdd (Fintype.card N) i) =
      (C.scope i).image Fin.castSuccEmb :=
  congrArg Prod.fst (extendOneWith_cell_castAdd i)

@[simp] theorem extendOneWith_grade_castAdd (i : Cell C) :
    (extendOneWith C Q hQ hface newCell hnew_mem).grade (Fin.castAdd (Fintype.card N) i) =
      C.grade i :=
  congrArg Prod.snd (extendOneWith_cell_castAdd i)

@[simp] theorem extendOneWith_cell_natAdd (j : Fin (Fintype.card N)) :
    (extendOneWith C Q hQ hface newCell hnew_mem).cell (Fin.natAdd C.card j) =
      newCell ((Fintype.equivFin N).symm j) :=
  Fin.append_right (fun i => pushGraded Fin.castSuccEmb (C.cell i))
    (fun j => newCell ((Fintype.equivFin N).symm j)) j

/-- Every new cell sees the new point. -/
theorem last_mem_extendOneWith_scope_natAdd (hnew_last : ∀ x, Fin.last n ∈ (newCell x).1)
    (j : Fin (Fintype.card N)) :
    Fin.last n ∈ (extendOneWith C Q hQ hface newCell hnew_mem).scope (Fin.natAdd C.card j) := by
  change Fin.last n ∈ ((extendOneWith C Q hQ hface newCell hnew_mem).cell (Fin.natAdd C.card j)).1
  rw [extendOneWith_cell_natAdd]
  exact hnew_last _

/-- The cells visible through the initial face are exactly the old cells. -/
theorem extendOneWith_scope_subset_iff (hnew_last : ∀ x, Fin.last n ∈ (newCell x).1)
    (d : Cell (extendOneWith C Q hQ hface newCell hnew_mem)) :
    (extendOneWith C Q hQ hface newCell hnew_mem).scope d ⊆ Finset.univ.image Fin.castSuccEmb ↔
      ∃ i, Fin.castAdd (Fintype.card N) i = d := by
  induction d using Fin.addCases with
  | left i =>
    refine ⟨fun _ => ⟨i, rfl⟩, fun _ => ?_⟩
    rw [extendOneWith_scope_castAdd]
    exact Finset.image_subset_image (Finset.subset_univ _)
  | right j =>
    refine ⟨fun h => ?_, fun ⟨i, hi⟩ => ?_⟩
    · have := h (last_mem_extendOneWith_scope_natAdd hnew_last j)
      simp only [Finset.mem_image, Finset.mem_univ, true_and, Fin.coe_castSuccEmb] at this
      obtain ⟨i, hi⟩ := this
      exact absurd hi (Fin.castSucc_ne_last i)
    · exact absurd hi (Fin.ne_of_val_ne (by simp [Fin.castAdd, Fin.natAdd]; omega))

/-- Pulling an old cell back along the initial face recovers its graded index. -/
theorem pullCell_extendOneWith_castAdd (i : Cell C) :
    (extendOneWith C Q hQ hface newCell hnew_mem).pullCell Fin.castSuccEmb
      (Fin.castAdd (Fintype.card N) i) = C.cell i := by
  unfold pullCell
  refine Prod.ext ?_ (extendOneWith_grade_castAdd i)
  ext x
  simp [extendOneWith_scope_castAdd]

/-- **The face equation**: the face restriction along the initial segment is `C`. -/
theorem restrictFace_extendOneWith (hnew_last : ∀ x, Fin.last n ∈ (newCell x).1) :
    (extendOneWith C Q hQ hface newCell hnew_mem).restrictFace Fin.castSuccEmb
      extendOneWith_visible = C := by
  set E := extendOneWith C Q hQ hface newCell hnew_mem with hE
  have hvis : ∀ c, E.scope (Fin.castAdd (Fintype.card N) c) ⊆ Finset.univ.image Fin.castSuccEmb :=
    fun c => (extendOneWith_scope_subset_iff hnew_last _).mpr ⟨c, rfl⟩
  have hsurj : ∀ d, E.scope d ⊆ Finset.univ.image Fin.castSuccEmb →
      ∃ c, Fin.castAdd (Fintype.card N) c = d :=
    fun d hd => (extendOneWith_scope_subset_iff hnew_last d).mp hd
  have hcard : (E.restrictFace Fin.castSuccEmb extendOneWith_visible).card = C.card :=
    restrictFace.card_restrictFace_of_emb _ _ _ (Fin.strictMono_castAdd _) hvis hsurj
  refine ext_of_components ?_ hcard fun i => ?_
  · ext B
    simp only [restrictFace_plan, Finset.mem_filter, Finset.mem_powerset, Finset.subset_univ,
      true_and, extendOneWith_plan, hface]
  · rw [restrictFace.cell_eq, restrictFace.toCell_cast_eq_of_emb E Fin.castSuccEmb
      extendOneWith_visible (e := Fin.castAdd (Fintype.card N)) (Fin.strictMono_castAdd _) hvis
      hcard, pullCell_extendOneWith_castAdd]

/-- **Completeness** of the extension, given a new cell at every new graded pair. -/
theorem IsComplete.extendOneWith (hC : C.IsComplete)
    (hnew : ∀ BJ ∈ Plan.gradedPlan Q, Fin.last n ∈ BJ.1 → ∃ x, newCell x = BJ) :
    (extendOneWith C Q hQ hface newCell hnew_mem).IsComplete := by
  intro BJ hBJ
  by_cases hlast : Fin.last n ∈ BJ.1
  · obtain ⟨x, hx⟩ := hnew BJ hBJ hlast
    refine ⟨Fin.natAdd C.card (Fintype.equivFin N x), ?_⟩
    rw [extendOneWith_cell_natAdd, Equiv.symm_apply_apply, hx]
  · set C₀ : Finset (Fin n) := Finset.univ.filter (fun x => Fin.castSucc x ∈ BJ.1) with hC₀
    have himg : C₀.image Fin.castSuccEmb = BJ.1 := by
      ext y
      simp only [Finset.mem_image, hC₀, Finset.mem_filter, Finset.mem_univ, true_and,
        Fin.coe_castSuccEmb]
      refine ⟨fun ⟨x, hx, hxy⟩ => hxy ▸ hx, fun hy => ?_⟩
      rcases Fin.eq_castSucc_or_eq_last y with ⟨x, rfl⟩ | rfl
      · exact ⟨x, hy, rfl⟩
      · exact absurd hy hlast
    have h := Plan.mem_gradedPlan.mp hBJ
    have hmem : (C₀, BJ.2) ∈ Plan.gradedPlan C.plan := by
      refine Plan.mem_gradedPlan.mpr ⟨?_, h.2.1, ?_⟩
      · exact (hface C₀).mp (by rw [himg]; exact h.1)
      · change BJ.2 ≤ C₀.card
        rw [← Finset.card_image_of_injective C₀ Fin.castSuccEmb.injective, himg]
        exact h.2.2
    obtain ⟨d, hd⟩ := hC _ hmem
    refine ⟨Fin.castAdd (Fintype.card N) d, ?_⟩
    rw [extendOneWith_cell_castAdd, hd]
    exact Prod.ext himg rfl

end Lemmas

end CellScheme

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.FiniteCofaceSupply
section _Consolidated_003

/-! # Prescribed finite coface supply

These contracts prescribe an entire coface. Family-serving supply is kept separately in
`FiniteFamilySupply`; no strengthening is made during extraction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight
open TypeTower Value ExtOrd
universe w
namespace FixedHeight
open KnightRealization
variable {M : Type w} {β : LimitStage}

/-- **The pinned master-coface supply** (the completion gate's missing input): a coface of
the current master whose face over `g⌢last` is a PRESCRIBED coface of the base's face.
This is the exact old-pin/visibility collision: the new domain must keep the initial face
`dom P` literally (the old pin), make the face `g⌢last` VISIBLE in its plan, and restrict
there to `dom q` with the labels of `q` — a span gluing of two prescribed faces over their
common face `dom p`, where the compiled engine (`exists_respects_extends_capped`) pins ONE
face only.  The clean theorem to return to Knight-VC. -/
def PinnedCofaceSupply (β : LimitStage) : Prop :=
  ∀ {N n : ℕ} (P : S β.1 N) (g : Fin n ↪ Fin N) (p : S β.1 n),
    typeMap g P = some p → ∀ q : S β.1 (n + 1), IsCoface p q →
      ∃ Q : S β.1 (N + 1), IsCoface P Q ∧ typeMap (extendFace g) Q = some q

/-- Exact-pair amalgamation for two cofaces of one explicitly supplied base — the coatom
instance of Cor. 4.3.22. -/
def ExactPairAmalgamation (β : LimitStage) : Prop :=
  ∀ {n : ℕ} (p : S β.1 n) (P q : S β.1 (n + 1)),
    IsCoface p P → IsCoface p q →
      ∃ Q : S β.1 (n + 2),
        IsCoface P Q ∧
          typeMap (extendFace (Fin.castSuccEmb : Fin n ↪ Fin (n + 1))) Q = some q

/-- The pinned coface supply contains exact-pair amalgamation (the `N = n + 1`,
`g = castSuccEmb` instance). -/
theorem PinnedCofaceSupply.exactPairAmalgamation (h : PinnedCofaceSupply β) :
    ExactPairAmalgamation β := by
  intro n p P q hP hq
  exact h P Fin.castSuccEmb p hP q hq

end FixedHeight
end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.RootedPotentialIso
section _Consolidated_004

/-! # Root-preserving isomorphisms from potential isomorphisms

For a member pair `(a, b)` of a potential isomorphism `P`, the tails `(c, d)` such that
`(a ⧺ c, b ⧺ d) ∈ P` form a potential isomorphism in the original language. The pinned
library's `PotentialIso.countable_toEquiv_graph` returns an isomorphism whose every graph pair
occurs in one of these tails. For a root coordinate `a i`, its occurrence in a tail is equal
to the corresponding root coordinate in the concatenated tuple; atomic equality forces its
image to be `b i`. No named predicates or expanded structures are needed.

Roots are arbitrary tuples, so repeated coordinates and the empty root require no separate
construction. The root must belong to the given family; this does not assert extension of
an arbitrary finite partial isomorphism.

This module carries no chart-chain vocabulary: the fair-chain adapters stay in
`Knight/RootedKarp.lean`, and the direct selected-chart consumer
(`Knight/SelectedCommonCharts.lean`) imports this module without the chain module.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open FirstOrder Language Structure TypeTower

universe u v w w'

/-! ## Rooted tail families in the original language -/

section Generic

variable {L : Language.{u, v}} [L.IsRelational]
variable {M : Type w} {N : Type w'} [L.Structure M] [L.Structure N]

/-- The potential isomorphism rooted at a member pair `(a, b)`, in the original language:
the tails whose concatenation with the root belongs to the family. No closure of the original
family under restrictions or reindexing is assumed. -/
noncomputable def rootedPotentialIso (P : PotentialIso L M N) {k : ℕ} {a : Fin k → M}
    {b : Fin k → N} (hab : (⟨k, a, b⟩ : Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ P.family) :
    PotentialIso L M N :=
  PotentialIso.ofExtensionFamily
    (fun n c d => (⟨k + n, Fin.append a c, Fin.append b d⟩ :
      Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ P.family)
    (by rw [Fin.append_elim0, Fin.append_elim0]; exact hab)
    (fun h => by
      simpa only [Function.comp_def, Fin.append_right] using
        (P.compatible _ h).relabel (Fin.natAdd k))
    (fun h m => by
      obtain ⟨n', hn'⟩ := P.forth _ h m
      exact ⟨n', by rw [Fin.append_snoc, Fin.append_snoc]; exact hn'⟩)
    (fun h n' => by
      obtain ⟨m, hm⟩ := P.back _ h n'
      exact ⟨m, by rw [Fin.append_snoc, Fin.append_snoc]; exact hm⟩)

/-- **Root-preserving countable back-and-forth.** On countable carriers, a potential
isomorphism yields an isomorphism extending any member pair literally. The graph specification
is applied to the rooted tail family, not directly to the original unrooted family. -/
theorem exists_equiv_of_mem {M N : Type w} [L.Structure M] [L.Structure N]
    [Countable M] [Countable N] (P : PotentialIso L M N) {k : ℕ} {a : Fin k → M}
    {b : Fin k → N} (hab : (⟨k, a, b⟩ : Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ P.family) :
    ∃ e : M ≃[L] N, ∀ i, e (a i) = b i := by
  obtain ⟨e, he⟩ := (rootedPotentialIso P hab).countable_toEquiv_graph
  refine ⟨e, fun i => ?_⟩
  obtain ⟨p, hp, j, hj, hj'⟩ := he (a i)
  have hmem : (⟨k + p.1, Fin.append a p.2.1, Fin.append b p.2.2⟩ :
      Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ P.family := hp
  have heq := P.compatible _ hmem (.eq (Fin.natAdd k j) (Fin.castAdd p.1 i))
  simp only [AtomicIdx.holds, Fin.append_right, Fin.append_left] at heq
  exact hj'.symm.trans (heq.mp hj)

end Generic

/-! ## The Knight-level consumers -/

section Knight

variable {α : LimitStage} {M N : Type w}
variable {R : KnightRealization α M} {R' : KnightRealization α N}

/-- The Karp bridge, root-preserving: on countable carriers a potential isomorphism of the stage
chart structures yields a realization isomorphism extending any member pair. -/
theorem exists_iso_of_potentialIso_mem [Countable M] [Countable N]
    (P : @PotentialIso (stageLang α) (stageLang.isRelational α) M N
      (stageStructureOf R) (stageStructureOf R'))
    {k : ℕ} {a : Fin k → M} {b : Fin k → N}
    (hab : (⟨k, a, b⟩ : Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈
      @PotentialIso.family (stageLang α) _ M N (stageStructureOf R) (stageStructureOf R') P) :
    ∃ e : R.Iso R', ∀ i, e.1 (a i) = b i := by
  let instM : (stageLang α).Structure M := stageStructureOf R
  let instN : (stageLang α).Structure N := stageStructureOf R'
  obtain ⟨e, he⟩ := exists_equiv_of_mem P hab
  exact ⟨⟨e.toEquiv, isIsoOfStageStructureEquiv e⟩, he⟩

/-- On countable carriers, a common-chart family with empty pair and one-point forth/back yields
a realization isomorphism extending any member pair. -/
theorem exists_iso_of_commonCharts_mem [Countable M] [Countable N]
    (hR : R.IsExactParentConsistent) (hR' : R'.IsExactParentConsistent)
    (family : Set (Σ n : ℕ, (Fin n → M) × (Fin n → N)))
    (empty_mem : (⟨0, Fin.elim0, Fin.elim0⟩ : Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family)
    (commonChart : ∀ x ∈ family, HasCommonChart R R' x.2.1 x.2.2)
    (forth : ∀ x ∈ family, ∀ m : M,
      ∃ n' : N, (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family)
    (back : ∀ x ∈ family, ∀ n' : N,
      ∃ m : M, (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family)
    {k : ℕ} {a : Fin k → M} {b : Fin k → N}
    (hab : (⟨k, a, b⟩ : Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family) :
    ∃ e : R.Iso R', ∀ i, e.1 (a i) = b i :=
  exists_iso_of_potentialIso_mem
    (potentialIsoOfCommonCharts hR hR' family empty_mem commonChart forth back) hab

end Knight

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.RoundedMeetCarrier
section _Consolidated_005

/-! # The finite carrier for a rounded-meet one-point extension

Use the duplicated plan, copy every old cell at every fresh visible scope
with the same folded scope, and add the grade-`K` term and a mute apex.
The old cells occur first and their face restriction is literally unchanged.
Multiplicity at old indices is retained. Completeness is proved from old
completeness, not assumed of the new carrier.

This file constructs geometry and occurrences only. The intended rows are
described by `RoundedMeetRow`; their installation and whole-scheme legality
remain separate obligations.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.RoundedMeetCarrier

open AmalgamationPlan

variable {n : ℕ}

def pointMap : Option (Fin n) ↪ Fin (n + 1) := finSuccEquivLast.symm.toEmbedding

@[simp] theorem pointMap_some (a : Fin n) : pointMap (some a) = Fin.castSuccEmb a :=
  finSuccEquivLast_symm_some a

@[simp] theorem pointMap_none : pointMap (none : Option (Fin n)) = Fin.last n :=
  finSuccEquivLast_symm_none

def fold (v : Fin n) (a : Fin (n + 1)) : Fin n :=
  DuplicationPlan.fold v (finSuccEquivLast a)

@[simp] theorem fold_pointMap (v : Fin n) (a : Option (Fin n)) :
    fold v (pointMap a) = DuplicationPlan.fold v a := by
  simp [fold, pointMap]

@[simp] theorem fold_castSucc (v a : Fin n) : fold v (Fin.castSuccEmb a) = a := by
  change DuplicationPlan.fold v (finSuccEquivLast (Fin.castSucc a)) = a
  simp [DuplicationPlan.fold]

def plan (v : Fin n) (P : Finset (Finset (Fin n))) : Finset (Finset (Fin (n + 1))) :=
  (DuplicationPlan.plan v Finset.univ P).image (Finset.image pointMap)

theorem domain_eq_univ : DuplicationPlan.domain (Finset.univ : Finset (Fin n)) = Finset.univ := by
  ext a
  cases a <;> simp [DuplicationPlan.domain, DuplicationPlan.old]

theorem pointMap_domain :
    (DuplicationPlan.domain (Finset.univ : Finset (Fin n))).image pointMap = Finset.univ := by
  rw [domain_eq_univ]
  exact Finset.image_univ_of_surjective finSuccEquivLast.symm.surjective

theorem isPlan {P : Finset (Finset (Fin n))} (hP : Plan.IsPlan Finset.univ P)
    (v : Fin n) (hv : Finset.univ.erase v ∈ P) : Plan.IsPlan Finset.univ (plan v P) := by
  have h := Plan.isPlan_image pointMap (DuplicationPlan.isPlan hP (Finset.mem_univ v) hv)
  rw [pointMap_domain] at h
  exact h

theorem image_old (B : Finset (Fin n)) :
    (B.image DuplicationPlan.old).image pointMap = B.image Fin.castSuccEmb := by
  simp [Finset.image_image, Function.comp_def]

theorem old_face_iff (v : Fin n) (P : Finset (Finset (Fin n))) (B : Finset (Fin n)) :
    B.image Fin.castSuccEmb ∈ plan v P ↔ B ∈ P := by
  rw [← image_old]
  constructor
  · intro h
    obtain ⟨S, hS, he⟩ := Finset.mem_image.mp h
    have he' := Finset.image_injective pointMap.injective he
    exact (DuplicationPlan.old_face_iff v Finset.univ P B).mp (he' ▸ hS)
  · intro h
    exact Finset.mem_image.mpr ⟨B.image DuplicationPlan.old,
      (DuplicationPlan.old_face_iff v Finset.univ P B).mpr h, rfl⟩

@[simp] theorem image_fold_pointMap (v : Fin n) (S : Finset (Option (Fin n))) :
    (S.image pointMap).image (fold v) = S.image (DuplicationPlan.fold v) := by
  simp [Finset.image_image, Function.comp_def]

theorem fold_univ (v : Fin n) : (Finset.univ : Finset (Fin (n + 1))).image (fold v) =
    Finset.univ := by
  rw [← pointMap_domain, image_fold_pointMap]
  exact DuplicationPlan.fold_domain (Finset.mem_univ v)

theorem fold_mem {P : Finset (Finset (Fin n))} (hP : Plan.IsPlan Finset.univ P)
    {v : Fin n} {B : Finset (Fin (n + 1))} (hB : B ∈ plan v P) : B.image (fold v) ∈ P := by
  by_cases hfull : B = Finset.univ
  · rw [hfull, fold_univ]
    exact hP.domain_mem
  · obtain ⟨S, hS, rfl⟩ := Finset.mem_image.mp hB
    rw [image_fold_pointMap]
    apply DuplicationPlan.fold_mem hS
    intro he
    exact hfull (he ▸ pointMap_domain)

theorem card_fold {P : Finset (Finset (Fin n))} {v : Fin n}
    {B : Finset (Fin (n + 1))} (hB : B ∈ plan v P) (hne : B ≠ Finset.univ) :
    (B.image (fold v)).card = B.card := by
  obtain ⟨S, hS, rfl⟩ := Finset.mem_image.mp hB
  have hS' : S ≠ DuplicationPlan.domain Finset.univ := fun he => hne (he ▸ pointMap_domain)
  rw [image_fold_pointMap, DuplicationPlan.card_fold hS hS',
    Finset.card_image_of_injective _ pointMap.injective]

variable (C : CellScheme (ι := Fin n) Finset.univ) (v : Fin n)
  (hv : Finset.univ.erase v ∈ C.plan) (K : ℕ) (hK0 : 0 < K) (hKn : K ≤ n)

def newFaces : Finset (Finset (Fin (n + 1))) := (plan v C.plan).filter (Fin.last n ∈ ·)

/-- One copy for each old cell, not just one representative per graded index. -/
abbrev Copy := {p : ↥(newFaces C v) × Cell C // C.scope p.2 = p.1.1.image (fold v)}

/-- `false` names the rounded-meet owner, `true` the mute highest-grade apex. -/
abbrev New := Copy C v ⊕ Bool

noncomputable def newCell : New C v → Finset (Fin (n + 1)) × ℕ
  | .inl p => (p.1.1.1, C.grade p.1.2)
  | .inr false => (Finset.univ, K)
  | .inr true => (Finset.univ, n + 1)

include hv hK0 hKn in
theorem newCell_mem (x : New C v) : newCell C v K x ∈ Plan.gradedPlan (plan v C.plan) := by
  rcases x with p | (_ | _)
  · apply Plan.mem_gradedPlan.mpr
    refine ⟨(Finset.mem_filter.mp p.1.1.2).1, C.grade_pos _, ?_⟩
    have h := C.grade_le_card_scope p.1.2
    rw [p.2] at h
    exact h.trans Finset.card_image_le
  · exact Plan.mem_gradedPlan.mpr ⟨(isPlan C.isPlan v hv).domain_mem, hK0,
      by simpa [newCell] using hKn.trans (Nat.le_succ n)⟩
  · exact Plan.mem_gradedPlan.mpr ⟨(isPlan C.isPlan v hv).domain_mem,
      Nat.zero_lt_succ _, by simp [newCell]⟩

theorem newCell_last (x : New C v) : Fin.last n ∈ (newCell C v K x).1 := by
  rcases x with p | (_ | _)
  · exact (Finset.mem_filter.mp p.1.1.2).2
  · exact Finset.mem_univ _
  · exact Finset.mem_univ _

noncomputable def scheme : CellScheme (ι := Fin (n + 1)) Finset.univ :=
  CellScheme.extendOneWith C (plan v C.plan) (isPlan C.isPlan v hv)
    (old_face_iff v C.plan) (newCell C v K) (newCell_mem C v hv K hK0 hKn)

theorem complete (hC : C.IsComplete) : (scheme C v hv K hK0 hKn).IsComplete := by
  apply CellScheme.IsComplete.extendOneWith hC
  rintro ⟨B, j⟩ hBJ hlast
  obtain ⟨hB, hj0, hjB⟩ := Plan.mem_gradedPlan.mp hBJ
  have hnew : B ∈ newFaces C v := Finset.mem_filter.mpr ⟨hB, hlast⟩
  by_cases hapex : B = Finset.univ ∧ j = n + 1
  · exact ⟨.inr true, by rw [hapex.1, hapex.2]; rfl⟩
  · have hjfold : j ≤ (B.image (fold v)).card := by
      by_cases hfull : B = Finset.univ
      · rw [hfull, fold_univ, Finset.card_univ, Fintype.card_fin]
        have hjne : j ≠ n + 1 := fun he => hapex ⟨hfull, he⟩
        rw [hfull, Finset.card_univ, Fintype.card_fin] at hjB
        omega
      · rw [card_fold hB hfull]
        exact hjB
    obtain ⟨c, hc⟩ := hC (B.image (fold v), j)
      (Plan.mem_gradedPlan.mpr ⟨fold_mem C.isPlan hB, hj0, hjfold⟩)
    refine ⟨.inl ⟨(⟨B, hnew⟩, c), congrArg Prod.fst hc⟩, ?_⟩
    change (B, C.grade c) = (B, j)
    have hg : C.grade c = j := congrArg Prod.snd hc
    rw [hg]

theorem old_visible : Finset.univ.image Fin.castSuccEmb ∈ (scheme C v hv K hK0 hKn).plan :=
  CellScheme.extendOneWith_visible

/-- The old cell scheme survives as a literal initial face, with its original ordering. -/
theorem restrict_old : (scheme C v hv K hK0 hKn).restrictFace Fin.castSuccEmb
    (old_visible C v hv K hK0 hKn) = C :=
  CellScheme.restrictFace_extendOneWith (newCell_last C v K)

def oldCell (c : Cell C) : Cell (scheme C v hv K hK0 hKn) :=
  Fin.castAdd (Fintype.card (New C v)) c

noncomputable def addedCell (x : New C v) : Cell (scheme C v hv K hK0 hKn) :=
  Fin.natAdd C.card ((Fintype.equivFin (New C v)) x)

@[simp] theorem oldCell_index (c : Cell C) :
    (scheme C v hv K hK0 hKn).cell (oldCell C v hv K hK0 hKn c) =
      ((C.scope c).image Fin.castSuccEmb, C.grade c) :=
  CellScheme.extendOneWith_cell_castAdd c

@[simp] theorem addedCell_index (x : New C v) :
    (scheme C v hv K hK0 hKn).cell (addedCell C v hv K hK0 hKn x) = newCell C v K x := by
  unfold addedCell scheme
  rw [CellScheme.extendOneWith_cell_natAdd, Equiv.symm_apply_apply]

theorem oldCell_injective : Function.Injective (oldCell C v hv K hK0 hKn) := by
  intro a b h
  have hval := congrArg Fin.val h
  exact Fin.ext hval

theorem addedCell_injective : Function.Injective (addedCell C v hv K hK0 hKn) := by
  intro a b h
  apply (Fintype.equivFin (New C v)).injective
  apply Fin.ext
  exact Nat.add_left_cancel (congrArg Fin.val h)

theorem oldCell_ne_added (c : Cell C) (x : New C v) :
    oldCell C v hv K hK0 hKn c ≠ addedCell C v hv K hK0 hKn x := by
  apply Fin.ne_of_val_ne
  simp only [oldCell, addedCell, Fin.val_castAdd, Fin.val_natAdd]
  have := c.isLt
  omega

/-- The new full-scope term cell. Its semantic value will be forced, not freely chosen. -/
noncomputable def term : Cell (scheme C v hv K hK0 hKn) :=
  addedCell C v hv K hK0 hKn (.inr false)

noncomputable def apex : Cell (scheme C v hv K hK0 hKn) :=
  addedCell C v hv K hK0 hKn (.inr true)

@[simp] theorem term_index : (scheme C v hv K hK0 hKn).cell (term C v hv K hK0 hKn) =
    (Finset.univ, K) := addedCell_index C v hv K hK0 hKn (.inr false)

@[simp] theorem apex_index : (scheme C v hv K hK0 hKn).cell (apex C v hv K hK0 hKn) =
    (Finset.univ, n + 1) := addedCell_index C v hv K hK0 hKn (.inr true)

include hK0 hKn in
/-- No nonempty old plan needs a supplied pivot for the complete carrier construction. -/
theorem exists_complete_carrier (hC : C.IsComplete) :
    ∃ (E : CellScheme (ι := Fin (n + 1)) Finset.univ)
      (hface : Finset.univ.image Fin.castSuccEmb ∈ E.plan),
      E.IsComplete ∧ E.restrictFace Fin.castSuccEmb hface = C ∧
      ∃ ρ z : Cell E, E.cell ρ = (Finset.univ, K) ∧ E.cell z = (Finset.univ, n + 1) := by
  have hn : 0 < n := hK0.trans_le hKn
  obtain ⟨w, _, hw⟩ := DuplicationPlan.exists_pivot C.isPlan
    (show (Finset.univ : Finset (Fin n)).Nonempty from ⟨⟨0, hn⟩, Finset.mem_univ _⟩)
  exact ⟨scheme C w hw K hK0 hKn, old_visible C w hw K hK0 hKn,
    complete C w hw K hK0 hKn hC, restrict_old C w hw K hK0 hKn,
    term C w hw K hK0 hKn, apex C w hw K hK0 hKn,
    term_index C w hw K hK0 hKn, apex_index C w hw K hK0 hKn⟩

end VaughtConjecture.Knight.RoundedMeetCarrier

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.SelectedCommonCharts
section _Consolidated_006

/-! # Root-preserving classification from selected good charts

Given a predicate `Good` on common source charts, one good seed, and the restricted one-step
supply (`RestrictedCommonChartStepSupply Good`), a tuple pair is *selected* when it is read from
one good containing chart along an arbitrary coordinate selection:

  `(a, b)` is selected iff `a = c.tuple₁ ∘ σ` and `b = c.tuple₂ ∘ σ` for a good chart `c`.

* `selectedChartFamily` — the selected pairs; a selection may repeat or omit coordinates, and
  its image need not be a visible face;
* `selectedChartFamily_empty_mem` / `selectedChartFamily_commonChart` — the empty selection from
  any good chart, and the containing chart as the common-chart certificate of every member;
* `selectedChartFamily_forth` / `selectedChartFamily_back` — one restricted supply step at the
  good containing chart `c` gives a good chart `c'`, an embedding `e`, and a coordinate `j` of
  the requested point; the enlarged pair is selected by `snoc (e ∘ σ) j`;
* `exists_iso_of_selectedCommonCharts` — the family is a potential isomorphism containing the
  seed (identity selection), so the rooted consumer (`exists_iso_of_commonCharts_mem`) gives an
  isomorphism carrying the seed's first tuple onto its second coordinatewise.
* `restrictedCommonChartStepSupply_true` — unrestricted supply is the case where every chart is
  good.

`Good` need not be closed under subtuples or faces: the good *containing* chart is kept as the
witness. No fair chain of charts is scheduled before the countable back-and-forth, so countability
is used only once, at the standard isomorphism extraction, and no `Nonempty` carrier hypothesis
is needed. This module imports neither `Knight/CommonChartChain.lean` nor
`Knight/RootedKarp.lean`; the latter keeps the historical chain adapters and the compatibility
signatures.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w

namespace KnightRealization

variable {M₁ M₂ : Type w}
variable {α : LimitStage}
variable {A₁ : KnightRealization α M₁} {A₂ : KnightRealization α M₂}

/-- The tuple pairs read from one good containing chart along a coordinate selection. The
selection may repeat or omit coordinates, and its image need not be a visible face. -/
def selectedChartFamily (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop) :
    Set (Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) :=
  {x | ∃ nd, Good nd ∧ ∃ σ : Fin x.1 → Fin nd.arity,
    nd.tuple₁ ∘ σ = x.2.1 ∧ nd.tuple₂ ∘ σ = x.2.2}

/-- A good chart's own tuple pair is selected, by the identity selection. -/
theorem node_mem_selectedChartFamily {Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop}
    {nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)} (hnd : Good nd) :
    (⟨nd.arity, ⇑nd.tuple₁, ⇑nd.tuple₂⟩ : Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈
      selectedChartFamily Good :=
  ⟨nd, hnd, id, rfl, rfl⟩

/-- The empty pair is selected from any good chart, by the empty selection. -/
theorem selectedChartFamily_empty_mem
    {Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop}
    {nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)} (hnd : Good nd) :
    (⟨0, Fin.elim0, Fin.elim0⟩ : Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈
      selectedChartFamily Good :=
  ⟨nd, hnd, Fin.elim0, funext fun i => i.elim0, funext fun i => i.elim0⟩

/-- Every selected pair is certified by the common chart containing it. -/
theorem selectedChartFamily_commonChart
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop) :
    ∀ x ∈ selectedChartFamily Good, HasCommonChart A₁ A₂ x.2.1 x.2.2 := by
  rintro x ⟨nd, -, σ, hσ₁, hσ₂⟩
  exact ⟨nd.arity, nd.tuple₁, nd.tuple₂, σ, nd.type, nd.eval₁, nd.eval₂, hσ₁, hσ₂⟩

/-- One good extension of a containing chart selects the pair enlarged by any coordinate of the
next chart: the old selection is pushed forward along the extension embedding. -/
theorem snoc_mem_selectedChartFamily {Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop}
    {x : Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)} {nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)}
    {z : M₁ ⊕ M₂} (d : GoodCommonChartExtension Good nd z) {σ : Fin x.1 → Fin nd.arity}
    (hσ₁ : nd.tuple₁ ∘ σ = x.2.1) (hσ₂ : nd.tuple₂ ∘ σ = x.2.2)
    (j : Fin d.extension.next.arity) :
    (⟨x.1 + 1, Fin.snoc x.2.1 (d.extension.next.tuple₁ j),
      Fin.snoc x.2.2 (d.extension.next.tuple₂ j)⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ selectedChartFamily Good := by
  refine ⟨d.extension.next, d.good_next, Fin.snoc (d.extension.emb ∘ σ) j, ?_, ?_⟩
  · rw [Fin.comp_snoc, ← hσ₁, ← d.extension.trans₁]
    rfl
  · rw [Fin.comp_snoc, ← hσ₂, ← d.extension.trans₂]
    rfl

/-- Forth: the restricted supply at the good containing chart absorbs the requested point. -/
theorem selectedChartFamily_forth {Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop}
    (supply : RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) Good) :
    ∀ x ∈ selectedChartFamily Good, ∀ m : M₁, ∃ n' : M₂,
      (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ selectedChartFamily Good := by
  rintro x ⟨nd, hnd, σ, hσ₁, hσ₂⟩ m
  obtain ⟨d⟩ := supply nd hnd (Sum.inl m)
  obtain ⟨j, hj⟩ := d.extension.serves_left m rfl
  rw [← hj]
  exact ⟨_, snoc_mem_selectedChartFamily d hσ₁ hσ₂ j⟩

/-- Back: the restricted supply at the good containing chart absorbs the requested point. -/
theorem selectedChartFamily_back {Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop}
    (supply : RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) Good) :
    ∀ x ∈ selectedChartFamily Good, ∀ n' : M₂, ∃ m : M₁,
      (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ selectedChartFamily Good := by
  rintro x ⟨nd, hnd, σ, hσ₁, hσ₂⟩ n'
  obtain ⟨d⟩ := supply nd hnd (Sum.inr n')
  obtain ⟨j, hj⟩ := d.extension.serves_right n' rfl
  rw [← hj]
  exact ⟨_, snoc_mem_selectedChartFamily d hσ₁ hσ₂ j⟩

/-- Unrestricted one-step supply is restricted supply for the predicate selecting every chart. -/
theorem restrictedCommonChartStepSupply_true
    (supply : CommonChartStepSupply (A₁ := A₁) (A₂ := A₂)) :
    RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) fun _ => True :=
  fun nd _ z => (supply nd z).map fun d => ⟨d, trivial⟩

/-- **The direct root-preserving consumer.** On countable carriers, one good seed and the
restricted one-step supply give an isomorphism extending the seed's tuple correspondence
literally. The selected family is already a potential isomorphism, so no fair chain of charts
is built; `Good` need not be closed under restrictions, and the carriers may be empty. -/
theorem exists_iso_of_selectedCommonCharts [Countable M₁] [Countable M₂]
    (hA₁ : A₁.IsExactParentConsistent) (hA₂ : A₂.IsExactParentConsistent)
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop)
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (seed_good : Good seed)
    (supply : RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) Good) :
    ∃ e : A₁.Iso A₂, ∀ i, e.1 (seed.tuple₁ i) = seed.tuple₂ i :=
  exists_iso_of_commonCharts_mem hA₁ hA₂ (selectedChartFamily Good)
    (selectedChartFamily_empty_mem seed_good) (selectedChartFamily_commonChart Good)
    (selectedChartFamily_forth supply) (selectedChartFamily_back supply)
    (node_mem_selectedChartFamily seed_good)

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_006
