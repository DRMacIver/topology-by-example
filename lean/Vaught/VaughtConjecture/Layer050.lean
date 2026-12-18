/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import VaughtConjecture.Layer011
public import VaughtConjecture.Layer022
public import VaughtConjecture.Layer032

/-!
# `VaughtConjecture.Layer050`

DAG-level consolidated bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CodedWitness
section _Consolidated_001

/-! # Base labellings, their counted recoding, and the decoder

The full-scope families of the one-reference tower are built from **base labellings**: labellings
of the base cells of grade `≤ k` that respect the base semantics (`RespectsBase`: orderly, local at
every base controller, available among the base cells).  Restriction to a lower grade preserves
respect (`RespectsBase.restrict`).

A level-two member owns, at level one, the **counted recoding** of its grade-`≤ 1` part
(`Knight/CountedRecoding.lean`, `Knight/CountedEncoding.lean`): the coded labelling
`encT 1 S ∘ F` respects the base semantics again (`RespectsBase.encode`) — locality by the
capped-locality recoding theorem `coded_locality_S` with the encoding's monotonicity on keyed
values, orderliness by `code_selfVis`, availability by `encT_le_keyed` — and takes coded values
with blocks bounded by the number of base cells (`encT_mem_alph`).  The decoder `shift 1 S γ` is a
`Decoder 1 c` for every cap (`shiftDecoder`): it fixes `⊥`, is monotone, its `⊥` outputs are stable
under visibility replacement, and it commutes with replacement at threshold `≤ 1`
(`shift_evr_of_le`).  Its outputs at self-visible inputs are self-visible at grade one
(`shift_selfVis_one`) and, for a value set coded at grade two, coded at grade two
(`shift_isCoded_two`).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A}

/-! ## Base labellings -/

/-- The base cells of grade at most `k`. -/
abbrev BaseCells (D₀ : CellScheme A) (k : ℕ) : Type := {d : Cell D₀ // D₀.grade d ≤ k}

/-- A labelling of the base cells of grade `≤ k` **respects the base semantics**: orderly, local at
every base controller of grade `≤ k`, available among the base cells. -/
structure RespectsBase (sem₀ : Semantics D₀) (k : ℕ) (F : BaseCells D₀ k → ExtOrd) : Prop where
  /-- Each label is self-visible at its cell's grade. -/
  orderly : ∀ d, SelfVis (D₀.grade d.1) (F d)
  /-- Locality at every base controller. -/
  locality : ∀ y : BaseCells D₀ k,
    TransformsTo (fun d : D₀.below (D₀.cell y.1) => D₀.grade d.1) (sem₀.E y.1)
      (fun d => min (F ⟨d.1, (d.2.2 : D₀.grade d.1 ≤ D₀.grade y.1).trans y.2⟩) (F y))
  /-- Availability among the base cells. -/
  availability : ∀ Sig Xi₀ : BaseCells D₀ k, D₀.scope Sig.1 ⊆ D₀.scope Xi₀.1 →
    D₀.grade Sig.1 = D₀.grade Xi₀.1 →
    ∃ Xi : BaseCells D₀ k, D₀.cell Xi.1 = D₀.cell Xi₀.1 ∧ F Sig ≤ F Xi

variable {sem₀ : Semantics D₀}

/-- Restriction of a base labelling to a lower grade. -/
def BaseCells.restrict {j k : ℕ} (hjk : j ≤ k) (F : BaseCells D₀ k → ExtOrd) :
    BaseCells D₀ j → ExtOrd :=
  fun d => F ⟨d.1, d.2.trans hjk⟩

/-- Restriction preserves respect. -/
theorem RespectsBase.restrict {k : ℕ} {F : BaseCells D₀ k → ExtOrd} (h : RespectsBase sem₀ k F)
    {j : ℕ} (hjk : j ≤ k) : RespectsBase sem₀ j (BaseCells.restrict hjk F) where
  orderly d := h.orderly ⟨d.1, d.2.trans hjk⟩
  locality y := h.locality ⟨y.1, y.2.trans hjk⟩
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hXi, hle⟩ := h.availability ⟨Sig.1, Sig.2.trans hjk⟩ ⟨Xi₀.1, Xi₀.2.trans hjk⟩ hs hg
    refine ⟨⟨Xi.1, ?_⟩, hXi, hle⟩
    unfold CellScheme.grade
    rw [hXi]
    exact Xi₀.2

/-- The constantly-`⊥` labelling respects the base semantics. -/
theorem respectsBase_bot (sem₀ : Semantics D₀) (k : ℕ) :
    RespectsBase sem₀ k (fun _ : BaseCells D₀ k => ⊥) where
  orderly d := (extVisibilityReplace_bot (D₀.grade d.1) (D₀.grade d.1)).symm
  locality y :=
    ⟨fun _ => ⊤, fun _ => ⊥, fun _ _ _ => le_refl ⊤, fun _ => rfl, rfl, monotone_const,
      fun _ _ _ _ _ => (extVisibilityReplace_bot _ _).symm, fun _ => by simp⟩
  availability Sig Xi₀ _ _ := ⟨Xi₀, rfl, le_rfl⟩

/-! ## The counted recoding of a base labelling -/

section Encode

variable {l : ℕ} {F : BaseCells D₀ l → ExtOrd}

/-- The value set of a base labelling: its ordinal values. -/
noncomputable def baseRange (F : BaseCells D₀ l → ExtOrd) : Finset Ordinal.{0} := primRange F

theorem keyed_baseRange (F : BaseCells D₀ l → ExtOrd) (d : BaseCells D₀ l) :
    Keyed l (baseRange F) (F d) :=
  keyed_target l F d

/-- **The counted recoding respects the base semantics.** -/
theorem RespectsBase.encode (h : RespectsBase sem₀ l F) :
    RespectsBase sem₀ l (fun d => encT l (baseRange F) (F d)) where
  orderly d := by
    rcases ExtOrd.cases (F d) with hb | ht | ⟨v, hv⟩
    · rw [hb, encT_bot]; exact selfVis_bot _
    · rw [ht, encT_top]; exact extVisibilityReplace_top _ _
    · rw [hv, encT_ofOrd, encOrdK_eq_code]
      have ho := h.orderly d
      rw [hv, selfVis_ofOrd_iff] at ho
      exact code_selfVis _ _ ho d.2
  locality y := by
    let _ : Fintype (D₀.below (D₀.cell y.1)) := Fintype.ofFinite _
    have key := coded_locality_S (fun d : D₀.below (D₀.cell y.1) => D₀.grade d.1) (sem₀.E y.1)
      (fun d => F ⟨d.1, (d.2.2 : D₀.grade d.1 ≤ D₀.grade y.1).trans y.2⟩)
      ⟨y.1, GradedLe.refl _⟩ (fun d => d.2.2) (fun d => h.orderly _) (h.locality y) y.2
      (baseRange F) (fun d => keyed_min _ _ (keyed_baseRange F _) (keyed_baseRange F _))
    convert key using 1
    funext d
    exact (encT_min_keyed _ _ (keyed_baseRange F _) (keyed_baseRange F _)).symm
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hXi, hle⟩ := h.availability Sig Xi₀ hs hg
    exact ⟨Xi, hXi, encT_le_keyed _ _ (keyed_baseRange F _) (keyed_baseRange F _) hle⟩

/-- The number of keys is at most the number of base cells. -/
theorem card_keys_baseRange_le (F : BaseCells D₀ l → ExtOrd) :
    (keys l (baseRange F)).card ≤ Fintype.card (BaseCells D₀ l) := by
  classical
  calc (keys l (baseRange F)).card ≤ (baseRange F).card := Finset.card_image_le
    _ ≤ (Finset.univ : Finset (BaseCells D₀ l)).card := by
        unfold baseRange primRange
        calc (Finset.univ.biUnion fun d : BaseCells D₀ l =>
              match F d with | some (some v) => ({v} : Finset Ordinal.{0}) | _ => ∅).card
            ≤ ∑ d : BaseCells D₀ l,
                (match F d with | some (some v) => ({v} : Finset Ordinal.{0}) | _ => ∅).card :=
              Finset.card_biUnion_le
          _ ≤ ∑ _d : BaseCells D₀ l, 1 := by
              refine Finset.sum_le_sum fun d _ => ?_
              rcases ExtOrd.cases (F d) with hb | ht | ⟨v, hv⟩
              · rw [hb]; exact zero_le_one
              · rw [ht]; exact zero_le_one
              · rw [hv]; exact le_rfl
          _ = (Finset.univ : Finset (BaseCells D₀ l)).card := by simp only [Finset.sum_const,
              Finset.card_univ, Nat.nsmul_eq_mul, mul_one]
    _ = Fintype.card (BaseCells D₀ l) := Finset.card_univ

/-- The coded values lie in the alphabet at grade `l` once the block bound exceeds the number of
base cells by two. -/
theorem encT_mem_alph {I : ℕ} (hI : Fintype.card (BaseCells D₀ l) + 2 ≤ I)
    (F : BaseCells D₀ l → ExtOrd) (d : BaseCells D₀ l) (hne : F d ≠ ⊤) :
    encT l (baseRange F) (F d) ∈ alph l I := by
  rcases ExtOrd.cases (F d) with hb | ht | ⟨v, hv⟩
  · rw [hb, encT_bot]; exact bot_mem_alph _ _
  · exact absurd ht hne
  · rw [hv, encT_ofOrd, encOrdK_eq_code]
    refine mem_alph_iff.mpr (Or.inr ⟨blockOf l (baseRange F) v, min (finitePart v) l, ?_, ?_, rfl⟩)
    · have h1 := blockOfKey_le l (baseRange F) (keyOrd l v)
      have h2 := card_keys_baseRange_le F
      unfold blockOf
      omega
    · omega

/-- The cap code lies in the alphabet. -/
theorem capCode_mem_alph {I : ℕ} (hI : Fintype.card (BaseCells D₀ l) + 2 ≤ I)
    (F : BaseCells D₀ l → ExtOrd) : ofOrd (capCode l (baseRange F)) ∈ alph l I := by
  refine mem_alph_iff.mpr (Or.inr ⟨(keys l (baseRange F)).card + 1, l, ?_, by omega, rfl⟩)
  have := card_keys_baseRange_le F
  omega

end Encode

/-! ## The decoder -/

section Decode

variable (S : Finset Ordinal.{0}) {γ : ExtOrd}

/-- **The counted decoder is a decoder** at grade one under every cap. -/
noncomputable def shiftDecoder (hγ : SelfVis 1 γ) (hS : ∀ v ∈ S, ofOrd v ≤ γ) (c : ExtOrd) :
    Decoder 1 c where
  toFun := shift 1 S γ
  bot := shift_bot 1 S γ
  mono := shift_mono 1 S γ hγ hS
  bot_evr a k i h := shift_evr_of_bot 1 S γ a k i h
  comm a _ hk _ _ hi := shift_evr_of_le 1 S γ hγ hk a hi

/-- A key with nonzero finite part has finite part above the grade. -/
theorem one_lt_finitePart_of_mem_keys {κ : Ordinal.{0}} (hκ : κ ∈ keys 1 S)
    (h0 : finitePart κ ≠ 0) : 1 < finitePart κ := by
  obtain ⟨v, -, rfl⟩ := Finset.mem_image.mp hκ
  rcases finitePart_keyOrd 1 v with h | h
  · exact absurd h h0
  · exact h

/-- A key with zero finite part is its own limit part. -/
theorem limitPart_eq_of_finitePart_eq_zero {κ : Ordinal.{0}} (h0 : finitePart κ = 0) :
    limitPart κ = κ := by
  have := limitPart_add_finitePart κ
  rw [h0, Nat.cast_zero, add_zero] at this
  exact this

/-- **Decoder outputs are self-visible at grade one** when the input is. -/
theorem shift_selfVis_one (hγ : SelfVis 1 γ) {x : ExtOrd} (hx : SelfVis 1 x) :
    SelfVis 1 (shift 1 S γ x) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [shift_bot]; exact selfVis_bot _
  · rw [shift_top]; exact hγ
  · rw [shift_ofOrd]
    split_ifs with h
    · exact hγ
    · rcases hκ : keyAt 1 S (blockIdx α) with _ | κ
      · exact selfVis_bot _
      · have hmem := keyAt_mem 1 S hκ
        rw [selfVis_ofOrd_iff]
        unfold decodeIn
        split_ifs with h0
        · rw [selfVis_ofOrd_iff] at hx
          have hlp := limitPart_eq_of_finitePart_eq_zero h0
          rw [← hlp, finitePart_limitPart_add_nat]
          omega
        · exact (one_lt_finitePart_of_mem_keys S hmem h0).le

/-- **Decoder outputs are coded at grade two** when the cap is and every value is. -/
theorem shift_isCoded_two (hγ : IsCodedLabel 2 γ) (hS : ∀ v ∈ S, IsCodedLabel 2 (ofOrd v))
    (x : ExtOrd) : IsCodedLabel 2 (shift 1 S γ x) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [shift_bot]; exact Or.inl rfl
  · rw [shift_top]; exact hγ
  · rw [shift_ofOrd]
    split_ifs with h
    · exact hγ
    · rcases hκ : keyAt 1 S (blockIdx α) with _ | κ
      · exact Or.inl rfl
      · have hmem := keyAt_mem 1 S hκ
        obtain ⟨v, hv, hκv⟩ := Finset.mem_image.mp hmem
        rcases hS v hv with hb | ⟨i, j, hj, hij⟩
        · exact absurd hb (ofOrd_ne_bot v)
        · have hvij : v = Ordinal.omega0 * i + j := ofOrd_inj.mp hij
          dsimp only
          unfold decodeIn
          split_ifs with h0
          · refine Or.inr ⟨i, min (finitePart α) 1, by omega, ?_⟩
            have hlp := limitPart_eq_of_finitePart_eq_zero h0
            rw [← hκv, hvij, limitPart_keyOrd, limitPart_mul_add] at hlp
            rw [← hκv, hvij, ← hlp]
          · refine Or.inr ⟨i, j, hj, ?_⟩
            unfold keyOrd at hκv
            split_ifs at hκv with hle
            · exfalso
              apply h0
              rw [← hκv, finitePart_limitPart]
            · rw [← hκv, hvij]

end Decode

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GradeTwoTower
section _Consolidated_002

/-! # The two-level full-scope tower over a parameterized base

The **first constructed one-reference mixed family**: over an arbitrary base scheme `D₀` on `A`
whose cells all have proper scope (the union of a context and a request), with a consistent coded
base semantics `sem₀`, the tower adds

* at `(A, 1)` the **level-one members**: base labellings of the cells of grade `≤ 1` with values in
  the coded alphabet at grade one, respecting the base semantics, under a self-visible cap;
* at `(A, 2)` the **level-two members**: the same at grade two;
* at `(A, k)`, `k ≥ 3`, mute cells.

**The rows are actual functions of the members.**  A level-one row reads a base cell at the
member's own label and a sibling at their **level cap** (`levelCap`, the rounded agreement cap).
A level-two row reads a base cell at its label, a sibling at the level cap of their **full
decoded vectors** (`fullVec`), and a level-one cell through its **owned witness** — the counted
recoding of its grade-`≤ 1` part (`Member.witness`) — decoded by `shift` (`Member.dec`): the
factorization equation (13) of `Knight/RowFactorization.lean` holds by construction
(`factor_base`, `factor_new`).

**Proved from those rows** (no legality or factorization record is assumed), in this module and
its two sequels:
* orderliness of every row (`rowOf_orderly`, here);
* **incoming localities** of every new row at every lower controller — at base controllers from
  the member's respect, at level-one controllers from a level-two row by `Factorization.locality`
  with the same-grade meet agreement (14) supplied by the level-one cap identities, at siblings by
  the capped ultrametric identity `min_levelCap_eq` (`Knight/GradeTwoConsistency.lean`);
* **availability** toward both full-scope indices, by the member itself and by its owned witness,
  hence **consistency** of every new row and of the whole semantics (`towerSem_consistent`),
  **codedness** (`towerSem_isCoded`) and **completeness** (`tower_complete`)
  (`Knight/GradeTwoAvailability.lean`);
* the **intended section** and the **cutoff forcing at the display's controller**
  (`Knight/GradeTwoCutoff.lean`).

The level-two family carries a **thinning parameter** `P` (the field `Member.sel`): every result
holds for every family predicate, and `Knight/GradeTwoForcing.lean` thins to the cutoff-correct
members to force the readback through the availability witness actually used.

**Not proved**: bountifulness of the tower (the designated-display lifting obstruction of
`Knight/GradeTwoForcing.lean` is conditional on activating the display; the literal clause is
tested in `Knight/GradeTwoBountifulTest.lean`).  Coverage: bases mute above grade
two (or with `|A| = 2`), two full-scope levels; the third level needs the coherent iteration of
the counted recoding (16).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A}

/-! ## Members -/

/-- A **level-`k` member**: a base labelling of the cells of grade `≤ k` with values in the coded
alphabet at grade `k`, respecting the base semantics, dominated by a self-visible alphabet cap. -/
structure Member (sem₀ : Semantics D₀) (I k : ℕ) (P : (BaseCells D₀ k → ExtOrd) → Prop) where
  /-- The base labelling. -/
  F : BaseCells D₀ k → ExtOrd
  /-- The cap. -/
  γ : ExtOrd
  /-- The labels lie in the alphabet. -/
  F_mem : ∀ d, F d ∈ alph k I
  /-- The cap lies in the alphabet. -/
  γ_mem : γ ∈ alph k I
  /-- The cap is self-visible at `k`. -/
  γ_vis : SelfVis k γ
  /-- The labels are under the cap. -/
  le_cap : ∀ d, F d ≤ γ
  /-- The labelling respects the base semantics. -/
  respects : RespectsBase sem₀ k F
  /-- The labelling is selected by the family predicate `P` (the thinning parameter). -/
  sel : P F

namespace Member

variable {sem₀ : Semantics D₀} {I k : ℕ} {P : (BaseCells D₀ k → ExtOrd) → Prop}

theorem ext {m m' : Member sem₀ I k P} (hF : m.F = m'.F) (hγ : m.γ = m'.γ) : m = m' := by
  obtain ⟨F, γ, _, _, _, _, _, _⟩ := m
  obtain ⟨F', γ', _, _, _, _, _, _⟩ := m'
  dsimp only at hF hγ
  subst hF hγ
  rfl

/-- The member as a pair of alphabet-valued data. -/
def toData (m : Member sem₀ I k P) : (BaseCells D₀ k → {x // x ∈ alph k I}) × {x // x ∈ alph k I} :=
  (fun d => ⟨m.F d, m.F_mem d⟩, ⟨m.γ, m.γ_mem⟩)

theorem toData_injective :
    Function.Injective (toData (sem₀ := sem₀) (I := I) (k := k) (P := P)) := by
  intro m m' h
  refine Member.ext (funext fun d => ?_) ?_
  · exact congrArg Subtype.val (congrFun (congrArg Prod.fst h) d)
  · exact congrArg Subtype.val (congrArg Prod.snd h)

noncomputable instance : Fintype (Member sem₀ I k P) :=
  Fintype.ofInjective _ toData_injective

end Member

/-- The **level-one members**: unthinned (`P` trivial). -/
abbrev Member₁ (sem₀ : Semantics D₀) (I : ℕ) : Type 1 := Member sem₀ I 1 (fun _ => True)

namespace Member

variable {sem₀ : Semantics D₀} {I k : ℕ} {P : (BaseCells D₀ k → ExtOrd) → Prop}

/-- The **bottom member**. -/
def bot (sem₀ : Semantics D₀) (I k : ℕ) : Member sem₀ I k (fun _ => True) where
  F _ := ⊥
  γ := ⊥
  F_mem _ := bot_mem_alph _ _
  γ_mem := bot_mem_alph _ _
  γ_vis := selfVis_bot _
  le_cap _ := le_rfl
  respects := respectsBase_bot sem₀ k
  sel := trivial

theorem F_ne_top (m : Member sem₀ I k P) (d : BaseCells D₀ k) : m.F d ≠ ⊤ :=
  ne_top_of_mem_alph (m.F_mem d)

theorem F_isCoded (m : Member sem₀ I k P) (d : BaseCells D₀ k) : IsCodedLabel k (m.F d) :=
  isCodedLabel_of_mem_alph (m.F_mem d)

end Member

namespace Member

variable {sem₀ : Semantics D₀} {I : ℕ} {P : (BaseCells D₀ 2 → ExtOrd) → Prop}

/-! ### The owned witness and the decoder of a level-two member -/

/-- The grade-`≤ 1` part of a level-two member. -/
def low (m : Member sem₀ I 2 P) : BaseCells D₀ 1 → ExtOrd := BaseCells.restrict (by omega) m.F

theorem low_apply (m : Member sem₀ I 2 P) (d : BaseCells D₀ 1) :
    m.low d = m.F ⟨d.1, d.2.trans (by omega)⟩ := rfl

theorem low_le_cap (m : Member sem₀ I 2 P) (d : BaseCells D₀ 1) : m.low d ≤ m.γ := by
  rw [low_apply]; exact m.le_cap _

theorem low_ne_top (m : Member sem₀ I 2 P) (d : BaseCells D₀ 1) : m.low d ≠ ⊤ := by
  rw [low_apply]; exact m.F_ne_top _

theorem low_isCoded (m : Member sem₀ I 2 P) (d : BaseCells D₀ 1) : IsCodedLabel 2 (m.low d) := by
  rw [low_apply]; exact m.F_isCoded _

theorem card_baseCells_le (k : ℕ) : Fintype.card (BaseCells D₀ k) ≤ Fintype.card (Cell D₀) :=
  Fintype.card_subtype_le _

/-- **The owned witness** at level one: the counted recoding of the grade-`≤ 1` part, capped at the
cap code. -/
noncomputable def witness (hI : Fintype.card (Cell D₀) + 2 ≤ I) (m : Member sem₀ I 2 P) :
    Member₁ sem₀ I where
  F d := encT 1 (baseRange m.low) (m.low d)
  γ := ofOrd (capCode 1 (baseRange m.low))
  F_mem d := encT_mem_alph ((Nat.add_le_add_right (card_baseCells_le 1) 2).trans hI) m.low d
    (m.low_ne_top _)
  γ_mem := capCode_mem_alph ((Nat.add_le_add_right (card_baseCells_le 1) 2).trans hI) m.low
  γ_vis := capCode_selfVis _ _
  le_cap d := by
    rcases ExtOrd.cases (m.low d) with hb | ht | ⟨v, hv⟩
    · rw [hb, encT_bot]; exact bot_le
    · exact absurd ht (m.low_ne_top _)
    · rw [hv, encT_ofOrd, encOrdK_eq_code]
      exact ofOrd_le_ofOrd.mpr (code_le_capCode _ _ _)
  respects := (m.respects.restrict (by omega)).encode
  sel := trivial

variable (hI : Fintype.card (Cell D₀) + 2 ≤ I)

theorem witness_F (m : Member sem₀ I 2 P) (d : BaseCells D₀ 1) :
    (m.witness hI).F d = encT 1 (baseRange m.low) (m.low d) := rfl

theorem witness_γ (m : Member sem₀ I 2 P) :
    (m.witness hI).γ = ofOrd (capCode 1 (baseRange m.low)) := rfl

theorem exists_of_mem_baseRange {l : ℕ} {F : BaseCells D₀ l → ExtOrd} {v : Ordinal.{0}}
    (hv : v ∈ baseRange F) : ∃ d, F d = ofOrd v := by
  unfold baseRange primRange at hv
  obtain ⟨d, -, hd⟩ := Finset.mem_biUnion.mp hv
  refine ⟨d, ?_⟩
  rcases ExtOrd.cases (F d) with hb | ht | ⟨w, hw⟩
  · rw [hb] at hd; exact absurd hd (Finset.notMem_empty _)
  · rw [ht] at hd; exact absurd hd (Finset.notMem_empty _)
  · rw [hw] at hd
    rw [hw, Finset.mem_singleton.mp hd]

theorem γ_vis_one (m : Member sem₀ I 2 P) : SelfVis 1 m.γ := selfVis_mono m.γ_vis (by omega)

theorem baseRange_le_cap (m : Member sem₀ I 2 P) : ∀ v ∈ baseRange m.low, ofOrd v ≤ m.γ := by
  intro v hv
  obtain ⟨d, hd⟩ := exists_of_mem_baseRange hv
  rw [← hd]
  exact m.low_le_cap d

/-- **The decoder** of a level-two member. -/
noncomputable def dec (m : Member sem₀ I 2 P) : ExtOrd → ExtOrd :=
  shift 1 (baseRange m.low) m.γ

/-- The decoder decodes the witness's labels to the member's labels. -/
theorem dec_witness (m : Member sem₀ I 2 P) (d : BaseCells D₀ 1) :
    m.dec ((m.witness hI).F d) = m.low d := by
  rw [witness_F]
  unfold dec
  rcases ExtOrd.cases (m.low d) with hb | ht | ⟨v, hv⟩
  · rw [hb, encT_bot, shift_bot]
  · exact absurd ht (m.low_ne_top _)
  · rw [hv, encT_ofOrd, encOrdK_eq_code]
    exact shift_code _ _ _ (mem_primRange_of_eq hv)

/-- The decoder sends the witness's cap to the member's cap. -/
theorem dec_witness_cap (m : Member sem₀ I 2 P) : m.dec (m.witness hI).γ = m.γ := by
  rw [witness_γ]
  exact shift_capCode _ _ _

theorem dec_le_cap (m : Member sem₀ I 2 P) {x : ExtOrd} (hx : x ≠ ⊤) : m.dec x ≤ m.γ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · unfold dec; rw [shift_bot]; exact bot_le
  · exact absurd rfl hx
  · exact shift_ofOrd_le_γ _ _ _ m.γ_vis_one m.baseRange_le_cap α

theorem dec_selfVis (m : Member sem₀ I 2 P) {x : ExtOrd} (hx : SelfVis 1 x) : SelfVis 1 (m.dec x) :=
  shift_selfVis_one _ m.γ_vis_one hx

theorem dec_isCoded (m : Member sem₀ I 2 P) (x : ExtOrd) : IsCodedLabel 2 (m.dec x) :=
  shift_isCoded_two _ (isCodedLabel_of_mem_alph m.γ_mem) (fun v hv => by
    obtain ⟨d, hd⟩ := exists_of_mem_baseRange hv
    rw [← hd]
    exact m.low_isCoded _) x

/-- The decoder as a `Decoder` under any cap. -/
noncomputable def decoder (m : Member sem₀ I 2 P) (c : ExtOrd) : Decoder 1 c :=
  shiftDecoder (baseRange m.low) m.γ_vis_one m.baseRange_le_cap c

theorem decoder_toFun (m : Member sem₀ I 2 P) (c : ExtOrd) : (m.decoder c).toFun = m.dec := rfl

end Member

/-! ## The family and the scheme -/

section Tower

variable (sem₀ : Semantics D₀) (I M : ℕ) (P : (BaseCells D₀ 2 → ExtOrd) → Prop)

/-- The **family**: the level-one members, the level-two members, and `M` mute cells at levels
`3, …, M + 2`. -/
abbrev Fam : Type 1 := Member₁ sem₀ I ⊕ (Member sem₀ I 2 P ⊕ Fin M)

/-- The level of a family member. -/
def lv : Fam sem₀ I M P → ℕ := Sum.elim (fun _ => 1) (Sum.elim (fun _ => 2) fun i => i.1 + 3)

/-- The number of new cells. -/
noncomputable def famCard : ℕ := Fintype.card (Fam sem₀ I M P)

/-- The member indexed by a new cell. -/
noncomputable def memOf (j : Fin (famCard sem₀ I M P)) : Fam sem₀ I M P :=
  (Fintype.equivFin (Fam sem₀ I M P)).symm j

/-- The index of a member. -/
noncomputable def idx (t : Fam sem₀ I M P) : Fin (famCard sem₀ I M P) :=
  Fintype.equivFin (Fam sem₀ I M P) t

@[simp] theorem memOf_idx (t : Fam sem₀ I M P) : memOf sem₀ I M P (idx sem₀ I M P t) = t :=
  Equiv.symm_apply_apply _ _

@[simp] theorem idx_memOf (j : Fin (famCard sem₀ I M P)) :
    idx sem₀ I M P (memOf sem₀ I M P j) = j :=
  Equiv.apply_symm_apply _ _

/-- The level of a new cell. -/
noncomputable def level (j : Fin (famCard sem₀ I M P)) : ℕ := lv sem₀ I M P (memOf sem₀ I M P j)

theorem level_idx (t : Fam sem₀ I M P) : level sem₀ I M P (idx sem₀ I M P t) = lv sem₀ I M P t := by
  unfold level; rw [memOf_idx]

theorem one_le_lv (t : Fam sem₀ I M P) : 1 ≤ lv sem₀ I M P t := by
  rcases t with _ | _ | _ <;> simp [lv]

theorem lv_le (t : Fam sem₀ I M P) : lv sem₀ I M P t ≤ M + 2 := by
  rcases t with _ | _ | i
  · simp only [lv, Sum.elim_inl, le_add_iff_nonneg_left, zero_le]
  · simp only [lv, Sum.elim_inr, Sum.elim_inl, le_add_iff_nonneg_left, zero_le]
  · simp only [lv, Sum.elim_inr]; omega

variable (hAk : ∀ k, 1 ≤ k → k ≤ M + 2 → (A, k) ∈ Plan.gradedPlan D₀.plan)

include hAk in
theorem hlevel (j : Fin (famCard sem₀ I M P)) : (A, level sem₀ I M P j) ∈ Plan.gradedPlan D₀.plan :=
  hAk _ (one_le_lv _ _ _ _ _) (lv_le _ _ _ _ _)

/-- **The tower scheme.** -/
noncomputable abbrev tower : CellScheme A := addFull D₀ (level sem₀ I M P) (hlevel sem₀ I M P hAk)

/-! ## The rows -/

variable (hI : Fintype.card (Cell D₀) + 2 ≤ I)

/-- The **full decoded vector** of a level-two member: its labels on the base cells of grade `≤ 2`
and its decoded readings of the level-one members. -/
noncomputable def fullVec (m : Member sem₀ I 2 P) : BaseCells D₀ 2 ⊕ Member₁ sem₀ I → ExtOrd :=
  Sum.elim m.F fun m' =>
    m.dec (levelCap 1 I (m.witness hI).F (m.witness hI).γ m'.F m'.γ)

/-- The reading of a level-two member at a level-one member: its decoded level cap with the owned
witness. -/
noncomputable def readOne (m : Member sem₀ I 2 P) (m' : Member₁ sem₀ I) : ExtOrd :=
  m.dec (levelCap 1 I (m.witness hI).F (m.witness hI).γ m'.F m'.γ)

theorem fullVec_inl (m : Member sem₀ I 2 P) (b : BaseCells D₀ 2) :
    fullVec sem₀ I P hI m (Sum.inl b) = m.F b := rfl

theorem fullVec_inr (m : Member sem₀ I 2 P) (m' : Member₁ sem₀ I) :
    fullVec sem₀ I P hI m (Sum.inr m') = readOne sem₀ I P hI m m' := rfl

/-- **The rows of the family**, on the lower set of each new cell, with the level as an explicit
parameter (so that a row can be computed once the member of a cell is identified). -/
noncomputable def rowOf : (t : Fam sem₀ I M P) → (k : ℕ) → lv sem₀ I M P t = k →
    addFull.LowerOf (D₀ := D₀) (level sem₀ I M P) k → ExtOrd
  | Sum.inl m, _, hk, Sum.inl b => m.F ⟨b.1, b.2.trans_eq hk.symm⟩
  | Sum.inl m, _, _, Sum.inr j' =>
      match memOf sem₀ I M P j'.1 with
      | Sum.inl m' => levelCap 1 I m.F m.γ m'.F m'.γ
      | Sum.inr _ => ⊥
  | Sum.inr (Sum.inl m), _, hk, Sum.inl b => m.F ⟨b.1, b.2.trans_eq hk.symm⟩
  | Sum.inr (Sum.inl m), _, _, Sum.inr j' =>
      match memOf sem₀ I M P j'.1 with
      | Sum.inl m' => readOne sem₀ I P hI m m'
      | Sum.inr (Sum.inl m') =>
          levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ
      | Sum.inr (Sum.inr _) => ⊥
  | Sum.inr (Sum.inr _), _, _, _ => ⊥

/-- The row of a new cell. -/
noncomputable def newRow (j : Fin (famCard sem₀ I M P)) :
    addFull.LowerOf (D₀ := D₀) (level sem₀ I M P) (level sem₀ I M P j) → ExtOrd :=
  rowOf sem₀ I M P hI (memOf sem₀ I M P j) (level sem₀ I M P j) rfl

/-- The row of a new cell, once its member is identified. -/
theorem newRow_eq {j : Fin (famCard sem₀ I M P)} {t : Fam sem₀ I M P}
    (hm : memOf sem₀ I M P j = t) :
    newRow sem₀ I M P hI j = rowOf sem₀ I M P hI t (level sem₀ I M P j) (by rw [← hm]; rfl) := by
  subst hm; rfl

theorem level_eq_of_memOf_inl {j : Fin (famCard sem₀ I M P)} {m : Member₁ sem₀ I}
    (h : memOf sem₀ I M P j = Sum.inl m) : level sem₀ I M P j = 1 := by
  unfold level; rw [h]; rfl

theorem level_eq_of_memOf_inr_inl {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (h : memOf sem₀ I M P j = Sum.inr (Sum.inl m)) : level sem₀ I M P j = 2 := by
  unfold level; rw [h]; rfl

theorem level_eq_of_memOf_inr_inr {j : Fin (famCard sem₀ I M P)} {i : Fin M}
    (h : memOf sem₀ I M P j = Sum.inr (Sum.inr i)) : level sem₀ I M P j = i.1 + 3 := by
  unfold level; rw [h]; rfl

/-- Every row is orderly. -/
theorem rowOf_orderly (t : Fam sem₀ I M P) (k : ℕ) (hk : lv sem₀ I M P t = k) :
    IsOrderly (addFull.lowerGrade (D₀ := D₀) (level sem₀ I M P) k)
      (rowOf sem₀ I M P hI t k hk) := by
  rintro (b | j')
  · rcases t with m | m | i
    · exact (m.respects.orderly _).symm
    · exact (m.respects.orderly _).symm
    · exact (extVisibilityReplace_bot _ _).symm
  · rcases t with m | m | i
    · change rowOf sem₀ I M P hI (Sum.inl m) k hk (Sum.inr j') =
        extVisibilityReplace (rowOf sem₀ I M P hI (Sum.inl m) k hk (Sum.inr j'))
          (level sem₀ I M P j'.1) (level sem₀ I M P j'.1)
      rcases hm : memOf sem₀ I M P j'.1 with m' | m'
      · rw [level_eq_of_memOf_inl sem₀ I M P hm]
        simp only [rowOf, hm]
        exact (levelCap_selfVis _ _ _ _ _ _).symm
      · simp only [rowOf, hm]
        exact (extVisibilityReplace_bot _ _).symm
    · change rowOf sem₀ I M P hI (Sum.inr (Sum.inl m)) k hk (Sum.inr j') =
        extVisibilityReplace (rowOf sem₀ I M P hI (Sum.inr (Sum.inl m)) k hk (Sum.inr j'))
          (level sem₀ I M P j'.1) (level sem₀ I M P j'.1)
      rcases hm : memOf sem₀ I M P j'.1 with m' | m' | i'
      · rw [level_eq_of_memOf_inl sem₀ I M P hm]
        simp only [rowOf, hm]
        exact (m.dec_selfVis (levelCap_selfVis _ _ _ _ _ _)).symm
      · rw [level_eq_of_memOf_inr_inl sem₀ I M P hm]
        simp only [rowOf, hm]
        exact (levelCap_selfVis _ _ _ _ _ _).symm
      · simp only [rowOf, hm]
        exact (extVisibilityReplace_bot _ _).symm
    · exact (extVisibilityReplace_bot _ _).symm

theorem newRow_orderly (j : Fin (famCard sem₀ I M P)) :
    IsOrderly (addFull.lowerGrade (D₀ := D₀) (level sem₀ I M P) (level sem₀ I M P j))
      (newRow sem₀ I M P hI j) :=
  rowOf_orderly sem₀ I M P hI (memOf sem₀ I M P j) _ rfl

variable (hproper : ∀ i : Cell D₀, D₀.scope i ≠ A)

/-- **The tower semantics.** -/
noncomputable abbrev towerSem : Semantics (tower sem₀ I M P hAk) :=
  addFull.addFullSem (hlevel sem₀ I M P hAk) hproper sem₀ (newRow sem₀ I M P hI)
    (newRow_orderly sem₀ I M P hI)

end Tower

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GradeTwoConsistency
section _Consolidated_003

/-! # Consistency of the two-level tower: the localities

Every new row of the tower (`Knight/GradeTwoTower.lean`) is local at every lower controller,
derived from the actual rows:

* **at an old controller**: the member's base locality, reindexed along the old lower set
  (`locality_at_old`);
* **at a level-one controller from a level-one row**: the identity shifter with the step
  suppressor at the level cap — base cells agree below the cap (`min_eq_of_levelCap`), siblings
  by the capped ultrametric identity (`min_levelCap_eq`) (`locality_one_one`);
* **at a level-one controller from a level-two row**: `Factorization.locality` with the owned
  witness and the decoder — (13) holds by construction (`factor_old`, `factor_new`), (14) is the
  level-one cap identity between the witness and the controller (`locality_two_one`);
* **at a level-two controller from a level-two row**: the identity shifter with the step
  suppressor at the level cap of the full decoded vectors (`locality_two_two`);
* **from a mute row**: the bottom transformation (`locality_mute`).

The availability clauses and the assembly into `towerSem_consistent` follow in
`Knight/GradeTwoAvailability.lean`.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A}
  (sem₀ : Semantics D₀) (I M : ℕ) (P : (BaseCells D₀ 2 → ExtOrd) → Prop)
  (hAk : ∀ k, 1 ≤ k → k ≤ M + 2 → (A, k) ∈ Plan.gradedPlan D₀.plan)
  (hI : Fintype.card (Cell D₀) + 2 ≤ I) (hproper : ∀ i : Cell D₀, D₀.scope i ≠ A)

include sem₀ I M P hAk hI hproper

/-- The tower semantics' rows. -/
local notation "SE" => Semantics.E (towerSem sem₀ I M P hAk hI hproper)
/-- The tower's lower sets. -/
local notation "Tbelow" => CellScheme.below (tower sem₀ I M P hAk)
/-- The tower's graded indices. -/
local notation "Tcell" => CellScheme.cell (tower sem₀ I M P hAk)
/-- The tower's grades. -/
local notation "Tgrade" => CellScheme.grade (tower sem₀ I M P hAk)
/-- A new cell. -/
local notation "NEW" => addFull.new (hlevel sem₀ I M P hAk)
/-- An old cell. -/
local notation "OLD" => addFull.old (hlevel sem₀ I M P hAk)
/-- The lower-set equivalence of a new cell. -/
local notation "BN" => addFull.belowNew (hlevel sem₀ I M P hAk)
/-- The lower-set equivalence of an old cell. -/
local notation "BO" => addFull.belowOld (hlevel sem₀ I M P hAk) hproper
/-- The level of a new cell. -/
local notation "LV" => level sem₀ I M P
/-- The member of a new cell. -/
local notation "MEM" => memOf sem₀ I M P
/-- The row of a new cell. -/
local notation "ROW" => newRow sem₀ I M P hI

/-! ## Evaluating the rows -/

theorem E_new_apply (j : Fin (famCard sem₀ I M P)) (x) : SE (NEW j) (BN j x) = ROW j x :=
  addFull.addFullSem_E_new_apply (hlevel sem₀ I M P hAk) hproper sem₀ _ _ j x

theorem E_new_old (j : Fin (famCard sem₀ I M P)) (b : Cell D₀) (hb : D₀.grade b ≤ LV j) (h) :
    SE (NEW j) ⟨OLD b, h⟩ = ROW j (Sum.inl ⟨b, hb⟩) := by
  have := addFull.addFullSem_E_new (hlevel sem₀ I M P hAk) hproper sem₀ (newRow sem₀ I M P hI)
    (newRow_orderly sem₀ I M P hI) j ⟨OLD b, h⟩
  rw [addFull.belowNew_symm_old (hlevel sem₀ I M P hAk) j b hb h] at this
  exact this

theorem E_new_new (j j' : Fin (famCard sem₀ I M P)) (hj' : LV j' ≤ LV j) (h) :
    SE (NEW j) ⟨NEW j', h⟩ = ROW j (Sum.inr ⟨j', hj'⟩) := by
  have := addFull.addFullSem_E_new (hlevel sem₀ I M P hAk) hproper sem₀ (newRow sem₀ I M P hI)
    (newRow_orderly sem₀ I M P hI) j ⟨NEW j', h⟩
  rw [addFull.belowNew_symm_new (hlevel sem₀ I M P hAk) j j' hj' h] at this
  exact this

theorem E_old (i : Cell D₀) (d) : SE (OLD i) d = sem₀.E i ((BO i).symm d) :=
  addFull.addFullSem_E_old (hlevel sem₀ I M P hAk) hproper sem₀ _ _ i d

omit hI in
theorem grade_old_cell (i : Cell D₀) (d : Tbelow (Tcell (OLD i))) :
    Tgrade d.1 = D₀.grade ((BO i).symm d).1 := by
  conv_lhs => rw [← Equiv.apply_symm_apply (BO i) d]
  rw [addFull.belowOld_val]
  exact addFull.grade_old (hlevel sem₀ I M P hAk) _

omit hI in
theorem val_old_cell (i : Cell D₀) (d : Tbelow (Tcell (OLD i))) :
    d.1 = OLD ((BO i).symm d).1 := by
  conv_lhs => rw [← Equiv.apply_symm_apply (BO i) d]
  rw [addFull.belowOld_val]

/-- The row of a new cell at the inclusion of an old cell below a new controller. -/
theorem E_new_incl_old (j j' : Fin (famCard sem₀ I M P)) (hj' : LV j' ≤ LV j) (b : Cell D₀)
    (hb : D₀.grade b ≤ LV j') :
    SE (NEW j) (CellScheme.below.incl (BN j (Sum.inr ⟨j', hj'⟩)) (BN j' (Sum.inl ⟨b, hb⟩))) =
      ROW j (Sum.inl ⟨b, hb.trans hj'⟩) :=
  E_new_old sem₀ I M P hAk hI hproper j b (hb.trans hj') _

/-- The row of a new cell at the inclusion of a new cell below a new controller. -/
theorem E_new_incl_new (j j' j'' : Fin (famCard sem₀ I M P)) (hj' : LV j' ≤ LV j)
    (hj'' : LV j'' ≤ LV j') :
    SE (NEW j) (CellScheme.below.incl (BN j (Sum.inr ⟨j', hj'⟩)) (BN j' (Sum.inr ⟨j'', hj''⟩))) =
      ROW j (Sum.inr ⟨j'', hj''.trans hj'⟩) :=
  E_new_new sem₀ I M P hAk hI hproper j j'' (hj''.trans hj') _

omit hI hproper in
theorem grade_belowNew_old (j : Fin (famCard sem₀ I M P)) (b : Cell D₀) (hb : D₀.grade b ≤ LV j) :
    Tgrade (BN j (Sum.inl ⟨b, hb⟩)).1 = D₀.grade b := by
  rw [addFull.belowNew_inl]; exact addFull.grade_old _ b

omit hI hproper in
theorem grade_belowNew_new (j j' : Fin (famCard sem₀ I M P)) (hj' : LV j' ≤ LV j) :
    Tgrade (BN j (Sum.inr ⟨j', hj'⟩)).1 = LV j' := by
  rw [addFull.belowNew_inr]; exact addFull.grade_new _ j'

omit hI hproper in
/-- A cell of the lower set of a new cell is an old cell or a new cell of no larger level. -/
theorem below_new_cases (j : Fin (famCard sem₀ I M P)) (Sig : Tbelow (Tcell (NEW j))) :
    (∃ (b : Cell D₀) (hb : D₀.grade b ≤ LV j), Sig = BN j (Sum.inl ⟨b, hb⟩)) ∨
    ∃ (j' : Fin (famCard sem₀ I M P)) (hj' : LV j' ≤ LV j), Sig = BN j (Sum.inr ⟨j', hj'⟩) := by
  obtain ⟨x, rfl⟩ := (BN j).surjective Sig
  rcases x with ⟨b, hb⟩ | ⟨j', hj'⟩
  · exact Or.inl ⟨b, hb, rfl⟩
  · exact Or.inr ⟨j', hj', rfl⟩

/-! ## Rows evaluated on identified members -/

omit hAk hproper in
theorem newRow_one_old {j : Fin (famCard sem₀ I M P)} {m : Member₁ sem₀ I} (hm : MEM j = Sum.inl m)
    (b : Cell D₀) (hb : D₀.grade b ≤ LV j) :
    ROW j (Sum.inl ⟨b, hb⟩) = m.F ⟨b, hb.trans_eq (level_eq_of_memOf_inl sem₀ I M P hm)⟩ := by
  rw [newRow_eq sem₀ I M P hI hm]; rfl

omit hAk hproper in
theorem newRow_two_old {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) (b : Cell D₀) (hb : D₀.grade b ≤ LV j) :
    ROW j (Sum.inl ⟨b, hb⟩) = m.F ⟨b, hb.trans_eq (level_eq_of_memOf_inr_inl sem₀ I M P hm)⟩ := by
  rw [newRow_eq sem₀ I M P hI hm]; rfl

omit hAk hproper in
theorem newRow_one_new {j : Fin (famCard sem₀ I M P)} {m : Member₁ sem₀ I} (hm : MEM j = Sum.inl m)
    (j' : Fin (famCard sem₀ I M P)) (hj' : LV j' ≤ LV j) :
    ROW j (Sum.inr ⟨j', hj'⟩) =
      match MEM j' with
      | Sum.inl m' => levelCap 1 I m.F m.γ m'.F m'.γ
      | Sum.inr _ => ⊥ := by
  rw [newRow_eq sem₀ I M P hI hm]; rfl

omit hAk hproper in
theorem newRow_two_new {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) (j' : Fin (famCard sem₀ I M P)) (hj' : LV j' ≤ LV j) :
    ROW j (Sum.inr ⟨j', hj'⟩) =
      match MEM j' with
      | Sum.inl m' => readOne sem₀ I P hI m m'
      | Sum.inr (Sum.inl m') =>
          levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ
      | Sum.inr (Sum.inr _) => ⊥ := by
  rw [newRow_eq sem₀ I M P hI hm]; rfl

omit hAk hproper in
theorem newRow_mute {j : Fin (famCard sem₀ I M P)} {i : Fin M} (hm : MEM j = Sum.inr (Sum.inr i))
    (x) : ROW j x = ⊥ := by
  rw [newRow_eq sem₀ I M P hI hm]
  rcases x with _ | _ <;> rfl

/-! ## Locality at an old controller -/

/-- **Locality of a new row at an old controller**, from the member's base locality. -/
theorem locality_at_old {j : Fin (famCard sem₀ I M P)} {k : ℕ} (F : BaseCells D₀ k → ExtOrd)
    (hF : RespectsBase sem₀ k F) (hk : LV j = k)
    (hrow : ∀ (b' : Cell D₀) (hb' : D₀.grade b' ≤ LV j),
      ROW j (Sum.inl ⟨b', hb'⟩) = F ⟨b', hb'.trans_eq hk⟩)
    (b : Cell D₀) (hb : D₀.grade b ≤ LV j) :
    TransformsTo (fun d : Tbelow (Tcell (OLD b)) => Tgrade d.1) (SE (OLD b))
      (fun d => min (SE (NEW j) (CellScheme.below.incl (BN j (Sum.inl ⟨b, hb⟩)) d))
        (SE (NEW j) (BN j (Sum.inl ⟨b, hb⟩)))) := by
  set e := BO b with he
  have loc := (hF.locality ⟨b, hb.trans_eq hk⟩).reindex e.symm
  convert loc using 1
  · funext d
    exact grade_old_cell sem₀ I M P hAk hproper b d
  · funext d
    exact E_old sem₀ I M P hAk hI hproper b d
  · funext d
    simp only [Function.comp]
    have h1 : SE (NEW j) (BN j (Sum.inl ⟨b, hb⟩)) = F ⟨b, hb.trans_eq hk⟩ := by
      rw [E_new_apply]
      exact hrow b hb
    have hgr : D₀.grade (e.symm d).1 ≤ LV j :=
      ((e.symm d).2.2 : D₀.grade (e.symm d).1 ≤ D₀.grade b).trans hb
    have hd : SE (NEW j) (CellScheme.below.incl (BN j (Sum.inl ⟨b, hb⟩)) d) =
        F ⟨(e.symm d).1, hgr.trans_eq hk⟩ := by
      have hval : CellScheme.below.incl (BN j (Sum.inl ⟨b, hb⟩)) d =
          ⟨OLD (e.symm d).1, by
            rw [← val_old_cell sem₀ I M P hAk hproper b d]
            exact (CellScheme.below.incl (BN j (Sum.inl ⟨b, hb⟩)) d).2⟩ :=
        Subtype.ext (val_old_cell sem₀ I M P hAk hproper b d)
      rw [hval, E_new_old sem₀ I M P hAk hI hproper j _ hgr, hrow _ hgr]
    rw [h1, hd]

/-! ## Locality at a level-one controller, from a level-one row -/

/-- **Sibling locality at level one**: the identity shifter with the step suppressor at the level
cap. -/
theorem locality_one_one {j : Fin (famCard sem₀ I M P)} {m : Member₁ sem₀ I}
    (hm : MEM j = Sum.inl m) {j' : Fin (famCard sem₀ I M P)} {m' : Member₁ sem₀ I}
    (hm' : MEM j' = Sum.inl m')
    (hj' : LV j' ≤ LV j) :
    TransformsTo (fun d : Tbelow (Tcell (NEW j')) => Tgrade d.1) (SE (NEW j'))
      (fun d => min (SE (NEW j) (CellScheme.below.incl (BN j (Sum.inr ⟨j', hj'⟩)) d))
        (SE (NEW j) (BN j (Sum.inr ⟨j', hj'⟩)))) := by
  have hl1' := level_eq_of_memOf_inl sem₀ I M P hm'
  set e := levelCap 1 I m.F m.γ m'.F m'.γ with he
  have hSig : SE (NEW j) (BN j (Sum.inr ⟨j', hj'⟩)) = e := by
    rw [E_new_apply, newRow_one_new sem₀ I M P hI hm, hm']
  refine ⟨stepSuppressor 1 e, id, fun n m hnm => stepSuppressor_anti _ _ hnm,
    fun n => (stepSuppressor_selfVis (levelCap_selfVis _ _ _ _ _ _) n).symm, rfl, monotone_id,
    fun _ _ _ _ _ => rfl, fun d => ?_⟩
  dsimp only
  rw [hSig]
  rcases below_new_cases sem₀ I M P hAk j' d with ⟨b, hb, rfl⟩ | ⟨j'', hj'', rfl⟩
  · have h1 := E_new_incl_old sem₀ I M P hAk hI hproper j j' hj' b hb
    rw [newRow_one_old sem₀ I M P hI hm] at h1
    have h2 := E_new_apply sem₀ I M P hAk hI hproper j' (Sum.inl ⟨b, hb⟩)
    rw [newRow_one_old sem₀ I M P hI hm'] at h2
    rw [h1, h2, grade_belowNew_old sem₀ I M P hAk, stepSuppressor_of_le (hb.trans hl1'.le)]
    exact min_eq_of_levelCap 1 I m.F m.γ m'.F m'.γ _
  · have h1 := E_new_incl_new sem₀ I M P hAk hI hproper j j' j'' hj' hj''
    rw [newRow_one_new sem₀ I M P hI hm] at h1
    have h2 := E_new_apply sem₀ I M P hAk hI hproper j' (Sum.inr ⟨j'', hj''⟩)
    rw [newRow_one_new sem₀ I M P hI hm'] at h2
    rw [h1, h2, grade_belowNew_new sem₀ I M P hAk, stepSuppressor_of_le (hj''.trans hl1'.le)]
    rcases hm'' : MEM j'' with m'' | m''
    · exact min_levelCap_eq 1 I m.F m.γ m'.F m'.γ m''.F m''.γ
    · simp only [bot_le, inf_of_le_left, id_eq]

/-! ## Locality at a level-one controller, from a level-two row -/

omit hproper in
/-- The owned witness of a level-two member as a cell of the lower set of that member's cell. -/
noncomputable def witnessCell {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) : Tbelow (Tcell (NEW j)) :=
  BN j (Sum.inr ⟨idx sem₀ I M P (Sum.inl (m.witness hI)), by
    rw [level_idx, level_eq_of_memOf_inr_inl sem₀ I M P hm]; exact one_le_two⟩)

omit hAk hproper in
theorem memOf_witness (m : Member sem₀ I 2 P) :
    MEM (idx sem₀ I M P (Sum.inl (m.witness hI))) = Sum.inl (m.witness hI) :=
  memOf_idx _ _ _ _ _

omit hAk hproper in
theorem level_witness (m : Member sem₀ I 2 P) : LV (idx sem₀ I M P (Sum.inl (m.witness hI))) = 1 :=
  level_idx _ _ _ _ _

omit hproper in
theorem cell_witnessCell {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) :
    Tcell (witnessCell sem₀ I M P hAk hI hm).1 = ((Tcell (NEW j)).1, 1) := by
  unfold witnessCell
  rw [addFull.belowNew_inr, addFull.cell_new, addFull.cell_new, level_witness sem₀ I M P hI m]

/-- The witness row at an old cell below the controller. -/
theorem witness_at_old (m : Member sem₀ I 2 P) (b : Cell D₀) (hb1 : D₀.grade b ≤ 1) (h) :
    SE (NEW (idx sem₀ I M P (Sum.inl (m.witness hI)))) ⟨OLD b, h⟩ = (m.witness hI).F ⟨b, hb1⟩ := by
  have := E_new_old sem₀ I M P hAk hI hproper (idx sem₀ I M P (Sum.inl (m.witness hI))) b
    (by rw [level_witness sem₀ I M P hI m]; exact hb1) h
  rw [newRow_one_old sem₀ I M P hI (memOf_witness sem₀ I M P hI m)] at this
  exact this

/-- The witness row at a level-one cell below the controller. -/
theorem witness_at_new (m : Member sem₀ I 2 P) (j'' : Fin (famCard sem₀ I M P)) (hj1 : LV j'' ≤ 1)
    (h) :
    SE (NEW (idx sem₀ I M P (Sum.inl (m.witness hI)))) ⟨NEW j'', h⟩ =
      match MEM j'' with
      | Sum.inl m'' => levelCap 1 I (m.witness hI).F (m.witness hI).γ m''.F m''.γ
      | Sum.inr _ => ⊥ := by
  have := E_new_new sem₀ I M P hAk hI hproper (idx sem₀ I M P (Sum.inl (m.witness hI))) j''
    (by rw [level_witness sem₀ I M P hI m]; exact hj1) h
  rw [newRow_one_new sem₀ I M P hI (memOf_witness sem₀ I M P hI m)] at this
  exact this

/-- The witness row at the controller: the level-one cap of the witness and the controller. -/
theorem witness_at_controller (m : Member sem₀ I 2 P) {j' : Fin (famCard sem₀ I M P)}
    {m' : Member₁ sem₀ I} (hm' : MEM j' = Sum.inl m') (h) :
    SE (NEW (idx sem₀ I M P (Sum.inl (m.witness hI)))) ⟨NEW j', h⟩ =
      levelCap 1 I (m.witness hI).F (m.witness hI).γ m'.F m'.γ := by
  rw [witness_at_new sem₀ I M P hAk hI hproper m j' (level_eq_of_memOf_inl sem₀ I M P hm').le h,
    hm']

/-- **(13) at an old cell**: the level-two row is the decoded witness row. -/
theorem factor_old {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) (b : Cell D₀) (hb : D₀.grade b ≤ LV j)
    (hb1 : D₀.grade b ≤ 1) (h) :
    SE (NEW j) (BN j (Sum.inl ⟨b, hb⟩)) =
      m.dec (SE (NEW (idx sem₀ I M P (Sum.inl (m.witness hI)))) ⟨OLD b, h⟩) := by
  rw [witness_at_old sem₀ I M P hAk hI hproper m b hb1, E_new_apply,
    newRow_two_old sem₀ I M P hI hm, Member.dec_witness]
  rfl

/-- **(13) at a level-one cell**: the level-two row is the decoded witness row. -/
theorem factor_new {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) (j'' : Fin (famCard sem₀ I M P)) (hj'' : LV j'' ≤ LV j)
    (hj1 : LV j'' ≤ 1) (h) :
    SE (NEW j) (BN j (Sum.inr ⟨j'', hj''⟩)) =
      m.dec (SE (NEW (idx sem₀ I M P (Sum.inl (m.witness hI)))) ⟨NEW j'', h⟩) := by
  rw [witness_at_new sem₀ I M P hAk hI hproper m j'' hj1, E_new_apply,
    newRow_two_new sem₀ I M P hI hm]
  rcases hm'' : MEM j'' with m'' | m'' | i''
  · rfl
  · exfalso
    have := level_eq_of_memOf_inr_inl sem₀ I M P hm''
    omega
  · simp only
    unfold Member.dec
    rw [shift_bot]

/-- **The factorization of a level-two row at a level-one controller.** -/
noncomputable def factorization {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) {j' : Fin (famCard sem₀ I M P)} {m' : Member₁ sem₀ I}
    (hm' : MEM j' = Sum.inl m') (hj' : LV j' ≤ LV j) :
    Factorization (towerSem sem₀ I M P hAk hI hproper) (NEW j) (BN j (Sum.inr ⟨j', hj'⟩)) where
  j := 1
  grade_y := by rw [grade_belowNew_new sem₀ I M P hAk]; exact level_eq_of_memOf_inl sem₀ I M P hm'
  w := witnessCell sem₀ I M P hAk hI hm
  cell_w := cell_witnessCell sem₀ I M P hAk hI hm
  Dec := m.decoder _
  factor z hz := by
    rw [Member.decoder_toFun]
    rcases below_new_cases sem₀ I M P hAk j z with ⟨b, hb, rfl⟩ | ⟨j'', hj'', rfl⟩
    · exact factor_old sem₀ I M P hAk hI hproper hm b hb
        (by rw [grade_belowNew_old sem₀ I M P hAk] at hz; exact hz) _
    · exact factor_new sem₀ I M P hAk hI hproper hm j'' hj''
        (by rw [grade_belowNew_new sem₀ I M P hAk] at hz; exact hz) _
  meet z := by
    have hl1' := level_eq_of_memOf_inl sem₀ I M P hm'
    have ha := witness_at_controller sem₀ I M P hAk hI hproper m hm'
      (toWitness (cell_witnessCell sem₀ I M P hAk hI hm) (BN j (Sum.inr ⟨j', hj'⟩))
        (by rw [grade_belowNew_new sem₀ I M P hAk]; exact hl1'.le)).2
    rcases below_new_cases sem₀ I M P hAk j' z with ⟨b, hb, rfl⟩ | ⟨j'', hj'', rfl⟩
    · have hX := witness_at_old sem₀ I M P hAk hI hproper m b (hb.trans hl1'.le)
        (toWitness (cell_witnessCell sem₀ I M P hAk hI hm)
          (CellScheme.below.incl (BN j (Sum.inr ⟨j', hj'⟩)) (BN j' (Sum.inl ⟨b, hb⟩)))
          ((grade_belowNew_old sem₀ I M P hAk j' b hb).trans_le (hb.trans hl1'.le))).2
      have hY := E_new_apply sem₀ I M P hAk hI hproper j' (Sum.inl ⟨b, hb⟩)
      rw [newRow_one_old sem₀ I M P hI hm'] at hY
      exact (congrArg₂ min hX ha).trans
        ((min_eq_of_levelCap 1 I (m.witness hI).F (m.witness hI).γ m'.F m'.γ
          ⟨b, hb.trans hl1'.le⟩).trans (congrArg₂ min hY ha).symm)
    · have hX := witness_at_new sem₀ I M P hAk hI hproper m j'' (hj''.trans hl1'.le)
        (toWitness (cell_witnessCell sem₀ I M P hAk hI hm)
          (CellScheme.below.incl (BN j (Sum.inr ⟨j', hj'⟩)) (BN j' (Sum.inr ⟨j'', hj''⟩)))
          ((grade_belowNew_new sem₀ I M P hAk j' j'' hj'').trans_le (hj''.trans hl1'.le))).2
      have hY := E_new_apply sem₀ I M P hAk hI hproper j' (Sum.inr ⟨j'', hj''⟩)
      rw [newRow_one_new sem₀ I M P hI hm'] at hY
      rcases hm'' : MEM j'' with m'' | m''
      · rw [hm''] at hX hY
        dsimp only at hX hY
        exact (congrArg₂ min hX ha).trans
          ((min_levelCap_eq 1 I (m.witness hI).F (m.witness hI).γ m'.F m'.γ m''.F m''.γ).trans
            (congrArg₂ min hY ha).symm)
      · rw [hm''] at hX hY
        dsimp only at hX hY
        exact (congrArg₂ min hX ha).trans (congrArg₂ min hY ha).symm

/-- **Locality of a level-two row at a level-one controller**, by factorization. -/
theorem locality_two_one {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) {j' : Fin (famCard sem₀ I M P)} {m' : Member₁ sem₀ I}
    (hm' : MEM j' = Sum.inl m') (hj' : LV j' ≤ LV j) :
    TransformsTo (fun d : Tbelow (Tcell (NEW j')) => Tgrade d.1) (SE (NEW j'))
      (fun d => min (SE (NEW j) (CellScheme.below.incl (BN j (Sum.inr ⟨j', hj'⟩)) d))
        (SE (NEW j) (BN j (Sum.inr ⟨j', hj'⟩)))) :=
  (factorization sem₀ I M P hAk hI hproper hm hm' hj').locality

/-! ## Locality at a level-two controller, from a level-two row -/

/-- **Sibling locality at level two**: the identity shifter with the step suppressor at the level
cap of the full decoded vectors. -/
theorem locality_two_two {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) {j' : Fin (famCard sem₀ I M P)} {m' : Member sem₀ I 2 P}
    (hm' : MEM j' = Sum.inr (Sum.inl m')) (hj' : LV j' ≤ LV j) :
    TransformsTo (fun d : Tbelow (Tcell (NEW j')) => Tgrade d.1) (SE (NEW j'))
      (fun d => min (SE (NEW j) (CellScheme.below.incl (BN j (Sum.inr ⟨j', hj'⟩)) d))
        (SE (NEW j) (BN j (Sum.inr ⟨j', hj'⟩)))) := by
  have hl2' := level_eq_of_memOf_inr_inl sem₀ I M P hm'
  set e := levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ with he
  have hSig : SE (NEW j) (BN j (Sum.inr ⟨j', hj'⟩)) = e := by
    rw [E_new_apply, newRow_two_new sem₀ I M P hI hm, hm']
  refine ⟨stepSuppressor 2 e, id, fun n m hnm => stepSuppressor_anti _ _ hnm,
    fun n => (stepSuppressor_selfVis (levelCap_selfVis _ _ _ _ _ _) n).symm, rfl, monotone_id,
    fun _ _ _ _ _ => rfl, fun d => ?_⟩
  dsimp only
  rw [hSig]
  rcases below_new_cases sem₀ I M P hAk j' d with ⟨b, hb, rfl⟩ | ⟨j'', hj'', rfl⟩
  · have h1 := E_new_incl_old sem₀ I M P hAk hI hproper j j' hj' b hb
    rw [newRow_two_old sem₀ I M P hI hm] at h1
    have h2 := E_new_apply sem₀ I M P hAk hI hproper j' (Sum.inl ⟨b, hb⟩)
    rw [newRow_two_old sem₀ I M P hI hm'] at h2
    rw [h1, h2, grade_belowNew_old sem₀ I M P hAk, stepSuppressor_of_le (hb.trans hl2'.le)]
    exact min_eq_of_levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ
      (Sum.inl ⟨b, hb.trans hl2'.le⟩)
  · have h1 := E_new_incl_new sem₀ I M P hAk hI hproper j j' j'' hj' hj''
    rw [newRow_two_new sem₀ I M P hI hm] at h1
    have h2 := E_new_apply sem₀ I M P hAk hI hproper j' (Sum.inr ⟨j'', hj''⟩)
    rw [newRow_two_new sem₀ I M P hI hm'] at h2
    rw [h1, h2, grade_belowNew_new sem₀ I M P hAk, stepSuppressor_of_le (hj''.trans hl2'.le)]
    rcases hm'' : MEM j'' with m'' | m'' | i''
    · exact min_eq_of_levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ
        (Sum.inr m'')
    · exact min_levelCap_eq 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ
        (fullVec sem₀ I P hI m'') m''.γ
    · simp only [bot_le, inf_of_le_left, id_eq]

/-! ## Locality from a mute row -/

theorem locality_mute {j : Fin (famCard sem₀ I M P)} {i : Fin M} (hm : MEM j = Sum.inr (Sum.inr i))
    (Sig : Tbelow (Tcell (NEW j))) :
    TransformsTo (fun d : Tbelow (Tcell Sig.1) => Tgrade d.1) (SE Sig.1)
      (fun d => min (SE (NEW j) (CellScheme.below.incl Sig d)) (SE (NEW j) Sig)) := by
  have hrow : ∀ d, SE (NEW j) d = ⊥ := by
    intro d
    rw [addFull.addFullSem_E_new, newRow_mute sem₀ I M P hI hm]
  refine ⟨fun _ => ⊤, fun _ => ⊥, fun _ _ _ => le_refl ⊤, fun _ => rfl, rfl, monotone_const,
    fun _ _ _ _ _ => (extVisibilityReplace_bot _ _).symm, fun d => ?_⟩
  simp only [cell_eq, hrow, bot_le, inf_of_le_right, le_top, inf_of_le_left]

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.GradeTwoAvailability
section _Consolidated_004

/-! # The two-level tower: availability, consistency, coding, completeness

* **Availability** of every new row toward every index of its lower set (`availability_new`):
  toward a proper index by the member's base availability; toward `(A, 1)` by a level-one member
  itself (its self-reading is its cap, `levelCap_self`) or by the owned witness of a level-two
  member (whose decoded reading of the witness is the member's cap, `dec_witness_cap`); toward
  `(A, 2)` by the level-two member itself.  Every reading of a member's row is under its cap
  (`row_le_cap_one`, `row_le_cap_two`).
* **Consistency** of every new row (`respects_new`, from the localities of
  `Knight/GradeTwoConsistency.lean`) and of the whole semantics (`towerSem_consistent`, with
  the base rows).
* **Coding** (`towerSem_isCoded`) and **completeness** (`tower_complete`).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A}
  (sem₀ : Semantics D₀) (I M : ℕ) (P : (BaseCells D₀ 2 → ExtOrd) → Prop)
  (hAk : ∀ k, 1 ≤ k → k ≤ M + 2 → (A, k) ∈ Plan.gradedPlan D₀.plan)
  (hI : Fintype.card (Cell D₀) + 2 ≤ I) (hproper : ∀ i : Cell D₀, D₀.scope i ≠ A)

include sem₀ I M P hAk hI hproper

/-- The tower semantics' rows. -/
local notation "SE" => Semantics.E (towerSem sem₀ I M P hAk hI hproper)
/-- The tower's lower sets. -/
local notation "Tbelow" => CellScheme.below (tower sem₀ I M P hAk)
/-- The tower's graded indices. -/
local notation "Tcell" => CellScheme.cell (tower sem₀ I M P hAk)
/-- The tower's grades. -/
local notation "Tgrade" => CellScheme.grade (tower sem₀ I M P hAk)
/-- The tower's scopes. -/
local notation "Tscope" => CellScheme.scope (tower sem₀ I M P hAk)
/-- A new cell. -/
local notation "NEW" => addFull.new (hlevel sem₀ I M P hAk)
/-- An old cell. -/
local notation "OLD" => addFull.old (hlevel sem₀ I M P hAk)
/-- The lower-set equivalence of a new cell. -/
local notation "BN" => addFull.belowNew (hlevel sem₀ I M P hAk)
/-- The level of a new cell. -/
local notation "LV" => level sem₀ I M P
/-- The member of a new cell. -/
local notation "MEM" => memOf sem₀ I M P
/-- The row of a new cell. -/
local notation "ROW" => newRow sem₀ I M P hI

/-! ## Every reading is under the cap -/

omit M hAk hproper in
theorem readOne_le_cap (m : Member sem₀ I 2 P) (m' : Member₁ sem₀ I) :
    readOne sem₀ I P hI m m' ≤ m.γ :=
  m.dec_le_cap (ne_top_of_mem_alph (levelCap_mem _ _ _ _ _ _))

omit hAk hproper in
theorem row_le_cap_one (m : Member₁ sem₀ I) (k : ℕ) (hk : lv sem₀ I M P (Sum.inl m) = k) (x) :
    rowOf sem₀ I M P hI (Sum.inl m) k hk x ≤ m.γ := by
  rcases x with b | j'
  · exact m.le_cap _
  · change (match MEM j'.1 with
      | Sum.inl m' => levelCap 1 I m.F m.γ m'.F m'.γ
      | Sum.inr _ => ⊥) ≤ m.γ
    rcases MEM j'.1 with m' | m'
    · exact levelCap_le_left _ _ _ _ _ _
    · exact bot_le

omit hAk hproper in
theorem row_le_cap_two (m : Member sem₀ I 2 P) (k : ℕ)
    (hk : lv sem₀ I M P (Sum.inr (Sum.inl m)) = k)
    (x) : rowOf sem₀ I M P hI (Sum.inr (Sum.inl m)) k hk x ≤ m.γ := by
  rcases x with b | j'
  · exact m.le_cap _
  · change (match MEM j'.1 with
      | Sum.inl m' => readOne sem₀ I P hI m m'
      | Sum.inr (Sum.inl m') =>
          levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ
      | Sum.inr (Sum.inr _) => ⊥) ≤ m.γ
    rcases MEM j'.1 with m' | m' | i'
    · exact readOne_le_cap sem₀ I P hI m m'
    · exact levelCap_le_left _ _ _ _ _ _
    · exact bot_le

/-- Every reading of a level-one row is under the member's cap. -/
theorem E_le_cap_one {j : Fin (famCard sem₀ I M P)} {m : Member₁ sem₀ I} (hm : MEM j = Sum.inl m)
    (d : Tbelow (Tcell (NEW j))) : SE (NEW j) d ≤ m.γ := by
  obtain ⟨x, rfl⟩ := (BN j).surjective d
  rw [E_new_apply, newRow_eq sem₀ I M P hI hm]
  exact row_le_cap_one sem₀ I M P hI m _ _ x

/-- Every reading of a level-two row is under the member's cap. -/
theorem E_le_cap_two {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) (d : Tbelow (Tcell (NEW j))) : SE (NEW j) d ≤ m.γ := by
  obtain ⟨x, rfl⟩ := (BN j).surjective d
  rw [E_new_apply, newRow_eq sem₀ I M P hI hm]
  exact row_le_cap_two sem₀ I M P hI m _ _ x

/-! ## The self-readings -/

/-- A level-one member reads itself at its cap. -/
theorem E_self_one {j : Fin (famCard sem₀ I M P)} {m : Member₁ sem₀ I} (hm : MEM j = Sum.inl m) :
    SE (NEW j) (BN j (Sum.inr ⟨j, le_rfl⟩)) = m.γ := by
  rw [E_new_apply, newRow_one_new sem₀ I M P hI hm, hm]
  exact levelCap_self _ _ _ _ m.γ_mem m.γ_vis

/-- A level-two member reads itself at its cap. -/
theorem E_self_two {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) : SE (NEW j) (BN j (Sum.inr ⟨j, le_rfl⟩)) = m.γ := by
  rw [E_new_apply, newRow_two_new sem₀ I M P hI hm, hm]
  exact levelCap_self _ _ _ _ m.γ_mem m.γ_vis

/-- A level-two member reads its owned witness at its cap. -/
theorem E_witness_two {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) :
    SE (NEW j) (witnessCell sem₀ I M P hAk hI hm) = m.γ := by
  unfold witnessCell
  rw [E_new_apply, newRow_two_new sem₀ I M P hI hm, memOf_witness sem₀ I M P hI m]
  change m.dec (levelCap 1 I (m.witness hI).F (m.witness hI).γ (m.witness hI).F (m.witness hI).γ) =
    m.γ
  rw [levelCap_self _ _ _ _ (m.witness hI).γ_mem (m.witness hI).γ_vis, Member.dec_witness_cap]

/-! ## Availability -/

omit hI in
/-- Below a new cell, a cell whose scope is contained in an old cell's scope is old. -/
theorem old_of_scope_subset {j : Fin (famCard sem₀ I M P)} (Sig : Tbelow (Tcell (NEW j)))
    (b₀ : Cell D₀) (hs : Tscope Sig.1 ⊆ Tscope (OLD b₀)) :
    ∃ (b : Cell D₀) (hb : D₀.grade b ≤ LV j), Sig = BN j (Sum.inl ⟨b, hb⟩) := by
  rcases below_new_cases sem₀ I M P hAk j Sig with ⟨b, hb, rfl⟩ | ⟨j', hj', rfl⟩
  · exact ⟨b, hb, rfl⟩
  · exfalso
    apply hproper b₀
    rw [addFull.belowNew_inr, addFull.scope_new, addFull.scope_old] at hs
    exact le_antisymm (D₀.isPlan.subset_of_mem (D₀.scope_mem_plan b₀)) hs

/-- **Availability toward a proper index**, from a member's base availability. -/
theorem availability_old {j : Fin (famCard sem₀ I M P)} {k : ℕ} (F : BaseCells D₀ k → ExtOrd)
    (hF : RespectsBase sem₀ k F) (hk : LV j = k)
    (hrow : ∀ (b' : Cell D₀) (hb' : D₀.grade b' ≤ LV j),
      ROW j (Sum.inl ⟨b', hb'⟩) = F ⟨b', hb'.trans_eq hk⟩)
    (Sig : Tbelow (Tcell (NEW j))) (b₀ : Cell D₀) (hb₀ : D₀.grade b₀ ≤ LV j)
    (hs : Tscope Sig.1 ⊆ Tscope (BN j (Sum.inl ⟨b₀, hb₀⟩)).1)
    (hg : Tgrade Sig.1 = Tgrade (BN j (Sum.inl ⟨b₀, hb₀⟩)).1) :
    ∃ Xi : Tbelow (Tcell (NEW j)), Tcell Xi.1 = Tcell (BN j (Sum.inl ⟨b₀, hb₀⟩)).1 ∧
      SE (NEW j) Sig ≤ SE (NEW j) Xi := by
  obtain ⟨b, hb, rfl⟩ := old_of_scope_subset sem₀ I M P hAk hproper Sig b₀ hs
  rw [addFull.belowNew_inl, addFull.belowNew_inl, addFull.scope_old, addFull.scope_old] at hs
  rw [addFull.belowNew_inl, addFull.belowNew_inl, addFull.grade_old, addFull.grade_old] at hg
  obtain ⟨Xi, hXi, hle⟩ := hF.availability ⟨b, hb.trans_eq hk⟩ ⟨b₀, hb₀.trans_eq hk⟩ hs hg
  have hgX : D₀.grade Xi.1 ≤ LV j := by
    unfold CellScheme.grade; rw [hXi]; exact hb₀
  refine ⟨BN j (Sum.inl ⟨Xi.1, hgX⟩), ?_, ?_⟩
  · rw [addFull.belowNew_inl, addFull.belowNew_inl, addFull.cell_old, addFull.cell_old, hXi]
  · rw [E_new_apply, E_new_apply, hrow, hrow]
    exact hle

/-- **Availability of every new row** toward every index of its lower set. -/
theorem availability_new (j : Fin (famCard sem₀ I M P)) (Sig Xi₀ : Tbelow (Tcell (NEW j)))
    (hs : Tscope Sig.1 ⊆ Tscope Xi₀.1) (hg : Tgrade Sig.1 = Tgrade Xi₀.1) :
    ∃ Xi : Tbelow (Tcell (NEW j)), Tcell Xi.1 = Tcell Xi₀.1 ∧ SE (NEW j) Sig ≤ SE (NEW j) Xi := by
  obtain ⟨t, hm⟩ : ∃ t, MEM j = t := ⟨_, rfl⟩
  rcases below_new_cases sem₀ I M P hAk j Xi₀ with ⟨b₀, hb₀, rfl⟩ | ⟨j₀, hj₀, rfl⟩
  · -- toward a proper index
    rcases t with m | m | i
    · exact availability_old sem₀ I M P hAk hI hproper m.F m.respects
        (level_eq_of_memOf_inl sem₀ I M P hm) (fun b' hb' => newRow_one_old sem₀ I M P hI hm b' hb')
        Sig b₀ hb₀ hs hg
    · exact availability_old sem₀ I M P hAk hI hproper m.F m.respects
        (level_eq_of_memOf_inr_inl sem₀ I M P hm)
        (fun b' hb' => newRow_two_old sem₀ I M P hI hm b' hb') Sig b₀ hb₀ hs hg
    · refine ⟨BN j (Sum.inl ⟨b₀, hb₀⟩), rfl, ?_⟩
      rw [addFull.addFullSem_E_new, addFull.addFullSem_E_new, newRow_mute sem₀ I M P hI hm,
        newRow_mute sem₀ I M P hI hm]
  · -- toward a full-scope index
    have hg' : Tgrade Sig.1 = LV j₀ := by rw [hg, grade_belowNew_new sem₀ I M P hAk]
    rcases t with m | m | i
    · -- a level-one member: itself
      have hl := level_eq_of_memOf_inl sem₀ I M P hm
      have hj₀' : LV j₀ = 1 := le_antisymm (hj₀.trans hl.le) (one_le_lv _ _ _ _ _)
      refine ⟨BN j (Sum.inr ⟨j, le_rfl⟩), ?_, ?_⟩
      · change Tcell (NEW j) = Tcell (NEW j₀)
        rw [addFull.cell_new, addFull.cell_new, hl, hj₀']
      · rw [E_self_one sem₀ I M P hAk hI hproper hm]
        exact E_le_cap_one sem₀ I M P hAk hI hproper hm Sig
    · -- a level-two member: its witness at level one, itself at level two
      have hl := level_eq_of_memOf_inr_inl sem₀ I M P hm
      have hj₀' : LV j₀ = 1 ∨ LV j₀ = 2 := by
        have h2 : LV j₀ ≤ 2 := hj₀.trans hl.le
        have h1 : 1 ≤ LV j₀ := one_le_lv sem₀ I M P (MEM j₀)
        omega
      rcases hj₀' with hj₀' | hj₀'
      · refine ⟨witnessCell sem₀ I M P hAk hI hm, ?_, ?_⟩
        · rw [cell_witnessCell sem₀ I M P hAk hI hm]
          change ((Tcell (NEW j)).1, 1) = Tcell (NEW j₀)
          rw [addFull.cell_new, addFull.cell_new, hj₀']
        · rw [E_witness_two sem₀ I M P hAk hI hproper hm]
          exact E_le_cap_two sem₀ I M P hAk hI hproper hm Sig
      · refine ⟨BN j (Sum.inr ⟨j, le_rfl⟩), ?_, ?_⟩
        · change Tcell (NEW j) = Tcell (NEW j₀)
          rw [addFull.cell_new, addFull.cell_new, hl, hj₀']
        · rw [E_self_two sem₀ I M P hAk hI hproper hm]
          exact E_le_cap_two sem₀ I M P hAk hI hproper hm Sig
    · refine ⟨BN j (Sum.inr ⟨j₀, hj₀⟩), rfl, ?_⟩
      rw [addFull.addFullSem_E_new, addFull.addFullSem_E_new, newRow_mute sem₀ I M P hI hm,
        newRow_mute sem₀ I M P hI hm]

/-! ## Consistency -/

/-- **Every new row respects the tower semantics** on its lower set. -/
theorem respects_new (j : Fin (famCard sem₀ I M P)) :
    RespectsSemanticsBelow (towerSem sem₀ I M P hAk hI hproper) (Tcell (NEW j)) (SE (NEW j)) where
  orderly := (towerSem sem₀ I M P hAk hI hproper).orderly (NEW j)
  locality Sig := by
    obtain ⟨t, hm⟩ : ∃ t, MEM j = t := ⟨_, rfl⟩
    rcases t with m | m | i
    · rcases below_new_cases sem₀ I M P hAk j Sig with ⟨b, hb, rfl⟩ | ⟨j', hj', rfl⟩
      · exact locality_at_old sem₀ I M P hAk hI hproper m.F m.respects
          (level_eq_of_memOf_inl sem₀ I M P hm)
          (fun b' hb' => newRow_one_old sem₀ I M P hI hm b' hb') b hb
      · obtain ⟨t', hm'⟩ : ∃ t', MEM j' = t' := ⟨_, rfl⟩
        rcases t' with m' | m' | i'
        · exact locality_one_one sem₀ I M P hAk hI hproper hm hm' hj'
        · exfalso
          have h1 := level_eq_of_memOf_inl sem₀ I M P hm
          have h2 := level_eq_of_memOf_inr_inl sem₀ I M P hm'
          omega
        · exfalso
          have h1 := level_eq_of_memOf_inl sem₀ I M P hm
          have h2 := level_eq_of_memOf_inr_inr sem₀ I M P hm'
          omega
    · rcases below_new_cases sem₀ I M P hAk j Sig with ⟨b, hb, rfl⟩ | ⟨j', hj', rfl⟩
      · exact locality_at_old sem₀ I M P hAk hI hproper m.F m.respects
          (level_eq_of_memOf_inr_inl sem₀ I M P hm)
          (fun b' hb' => newRow_two_old sem₀ I M P hI hm b' hb') b hb
      · obtain ⟨t', hm'⟩ : ∃ t', MEM j' = t' := ⟨_, rfl⟩
        rcases t' with m' | m' | i'
        · exact locality_two_one sem₀ I M P hAk hI hproper hm hm' hj'
        · exact locality_two_two sem₀ I M P hAk hI hproper hm hm' hj'
        · exfalso
          have h1 := level_eq_of_memOf_inr_inl sem₀ I M P hm
          have h2 := level_eq_of_memOf_inr_inr sem₀ I M P hm'
          omega
    · exact locality_mute sem₀ I M P hAk hI hproper hm Sig
  availability := availability_new sem₀ I M P hAk hI hproper j

/-- **The tower semantics is consistent**, given a consistent base. -/
theorem towerSem_consistent (hcons₀ : sem₀.IsConsistent) :
    (towerSem sem₀ I M P hAk hI hproper).IsConsistent := by
  intro Sig
  rcases addFull.cases (hlevel sem₀ I M P hAk) Sig with ⟨i, rfl⟩ | ⟨j, rfl⟩
  · exact addFull.respects_old (hlevel sem₀ I M P hAk) hproper sem₀ _ _ hcons₀ i
  · exact respects_new sem₀ I M P hAk hI hproper j

/-! ## Coding -/

omit hAk hproper in
theorem rowOf_isCoded (t : Fam sem₀ I M P) (k : ℕ) (hk : lv sem₀ I M P t = k) (x) :
    IsCodedLabel k (rowOf sem₀ I M P hI t k hk x) := by
  rcases t with m | m | i
  · have hk1 : k = 1 := hk.symm
    subst hk1
    rcases x with b | j'
    · exact m.F_isCoded _
    · change IsCodedLabel 1 (match MEM j'.1 with
        | Sum.inl m' => levelCap 1 I m.F m.γ m'.F m'.γ
        | Sum.inr _ => ⊥)
      rcases MEM j'.1 with m' | m'
      · exact isCodedLabel_of_mem_alph (levelCap_mem _ _ _ _ _ _)
      · exact Or.inl rfl
  · have hk2 : k = 2 := hk.symm
    subst hk2
    rcases x with b | j'
    · exact m.F_isCoded _
    · change IsCodedLabel 2 (match MEM j'.1 with
        | Sum.inl m' => readOne sem₀ I P hI m m'
        | Sum.inr (Sum.inl m') =>
            levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ
        | Sum.inr (Sum.inr _) => ⊥)
      rcases MEM j'.1 with m' | m' | i'
      · exact m.dec_isCoded _
      · exact isCodedLabel_of_mem_alph (levelCap_mem _ _ _ _ _ _)
      · exact Or.inl rfl
  · exact Or.inl rfl

/-- **The tower semantics is coded**, given a coded base. -/
theorem towerSem_isCoded (hcoded₀ : sem₀.IsCoded) :
    (towerSem sem₀ I M P hAk hI hproper).IsCoded := by
  intro Sig d
  rcases addFull.cases (hlevel sem₀ I M P hAk) Sig with ⟨i, rfl⟩ | ⟨j, rfl⟩
  · rw [addFull.grade_old, E_old sem₀ I M P hAk hI hproper]
    exact hcoded₀ i _
  · rw [addFull.grade_new, addFull.addFullSem_E_new]
    exact rowOf_isCoded sem₀ I M P hI (MEM j) (LV j) rfl _

/-! ## Completeness -/

omit hI hproper in
/-- **The tower is complete**, given a base complete at every proper index and enough mute
levels. -/
theorem tower_complete (m₀ : Member sem₀ I 2 P)
    (hcomp₀ : ∀ BJ ∈ Plan.gradedPlan D₀.plan, BJ.1 ≠ A → ∃ d, D₀.cell d = BJ)
    (hM : ∀ k, 3 ≤ k → k ≤ A.card → k - 3 < M) : (tower sem₀ I M P hAk).IsComplete := by
  intro BJ hBJ
  by_cases hB : BJ.1 = A
  · have h := Plan.mem_gradedPlan.mp hBJ
    have hcard : BJ.2 ≤ A.card := by rw [← hB]; exact h.2.2
    have hpos : 0 < BJ.2 := h.2.1
    rcases Nat.lt_or_ge BJ.2 3 with hk3 | hk3
    · rcases Nat.lt_or_ge BJ.2 2 with hk2 | hk2
      · have hk : BJ.2 = 1 := by omega
        refine ⟨NEW (idx sem₀ I M P (Sum.inl (Member.bot sem₀ I 1))), ?_⟩
        rw [addFull.cell_new, level_idx]
        exact Prod.ext hB.symm hk.symm
      · have hk : BJ.2 = 2 := by omega
        refine ⟨NEW (idx sem₀ I M P (Sum.inr (Sum.inl m₀))), ?_⟩
        rw [addFull.cell_new, level_idx]
        exact Prod.ext hB.symm hk.symm
    · refine ⟨NEW (idx sem₀ I M P (Sum.inr (Sum.inr ⟨BJ.2 - 3, hM BJ.2 hk3 hcard⟩))), ?_⟩
      rw [addFull.cell_new, level_idx]
      refine Prod.ext hB.symm ?_
      change BJ.2 - 3 + 3 = BJ.2
      omega
  · obtain ⟨d, hd⟩ := hcomp₀ BJ hBJ hB
    exact ⟨OLD d, by rw [addFull.cell_old, hd]⟩

end VaughtConjecture.Knight

end

end _Consolidated_004
