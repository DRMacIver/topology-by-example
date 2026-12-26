/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Axioms.Diamond
import Mathlib.SetTheory.Ordinal.Arithmetic
import Mathlib.SetTheory.Cardinal.Arithmetic
public import TopologyByExample.OpenProblems.Resolved.LongTreeLower
public import TopologyByExample.OpenProblems.Resolved.LongTreeUpper

/-!
# A space whose Rothberger spectrum is `ω₁ + 1`

The type of a space `Y` is the least ordinal `γ` such that TWO has a winning strategy with `γ`
innings in the game in which ONE plays open covers of `Y` and TWO picks a member of each. Under the
diamond principle there is a space whose Rothberger subspaces have exactly the types `γ ≤ ω₁`.
M. Scheepers conjectured that there is such a space (TBE-OP-3019).

The space consists of countably many copies of the tree of height `ν` of a system of coherent
ladders, for every countable ordinal `ν`, and one further point whose neighbourhoods contain almost
all of these trees. The union of `n ≥ 1` copies of the tree of height `ν` has type `ω · ν + n`,
the union of all copies of the trees of height less than `ν` has type `ω · ν`, and the whole space
has type `ω₁`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Order

namespace TopologyByExample.OpenProblems.Resolved.LongSpectrum

open LongLadders LongTrees PointGame SelectionPrinciples

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- The countable ordinals have a least element. -/
noncomputable local instance : OrderBot Ω₁ := WellFoundedLT.toOrderBot Ω₁

/-- The underlying set of the space: all copies of all trees, and one further point. -/
private def Sp (S : Ladders) : Type := Option (Σ q : Ω₁ × ℕ, Pt S q.1)

variable {S : Ladders}

/-- The inclusion of a copy of a tree. -/
private def incl (q : Ω₁ × ℕ) (y : Pt S q.1) : Sp S := some ⟨q, y⟩

private instance : TopologicalSpace (Sp S) where
  IsOpen U := (∀ q : Ω₁ × ℕ, IsOpen (incl q ⁻¹' U)) ∧
    (none ∈ U → ∃ μ, ∀ q : Ω₁ × ℕ, μ ≤ q.1 → ∀ y, incl q y ∈ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨⊥, fun _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := ⟨fun q ↦ (hU.1 q).inter (hV.1 q), fun h ↦ by
    obtain ⟨μ, hμ⟩ := hU.2 h.1
    obtain ⟨μ', hμ'⟩ := hV.2 h.2
    exact ⟨max μ μ', fun q hq y ↦ ⟨hμ q ((le_max_left _ _).trans hq) y,
      hμ' q ((le_max_right _ _).trans hq) y⟩⟩⟩
  isOpen_sUnion 𝒰 h := ⟨fun q ↦ by
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1 q,
    fun ⟨U, hU, hx⟩ ↦ by
      obtain ⟨μ, hμ⟩ := (h U hU).2 hx
      exact ⟨μ, fun q hq y ↦ ⟨U, hU, hμ q hq y⟩⟩⟩

private theorem isOpen_iff {U : Set (Sp S)} : IsOpen U ↔ (∀ q : Ω₁ × ℕ, IsOpen (incl q ⁻¹' U)) ∧
    (none ∈ U → ∃ μ, ∀ q : Ω₁ × ℕ, μ ≤ q.1 → ∀ y, incl q y ∈ U) := Iff.rfl

private theorem incl_inj {q q' : Ω₁ × ℕ} {y : Pt S q.1} {y' : Pt S q'.1}
    (h : incl q y = incl q' y') : q = q' ∧ HEq y y' := by
  have h1 := Option.some.inj h
  exact ⟨congrArg Sigma.fst h1, (Sigma.mk.inj h1).2⟩

private theorem continuous_incl (q : Ω₁ × ℕ) : Continuous (incl (S := S) q) :=
  ⟨fun _ hU ↦ (isOpen_iff.1 hU).1 q⟩

private theorem isOpenMap_incl (q : Ω₁ × ℕ) : IsOpenMap (incl (S := S) q) := by
  refine fun U hU ↦ isOpen_iff.2 ⟨fun q' ↦ ?_, ?_⟩
  · by_cases h : q' = q
    · subst h
      have h1 : incl q' ⁻¹' (incl q' '' U) = U :=
        preimage_image_eq _ fun y y' h ↦ eq_of_heq (incl_inj h).2
      rwa [h1]
    · have h1 : incl q' ⁻¹' (incl q '' U) = ∅ := by
        ext y
        refine ⟨?_, fun h ↦ h.elim⟩
        rintro ⟨y', -, h2⟩
        exact h (incl_inj h2).1.symm
      rw [h1]
      exact isOpen_empty
  · rintro ⟨y, -, h⟩
    cases h

/-- The union of some of the copies. -/
private def cop (S : Ladders) (I : Set (Ω₁ × ℕ)) : Set (Sp S) := ⋃ q ∈ I, range (incl q)

private theorem incl_mem_cop {I : Set (Ω₁ × ℕ)} {q : Ω₁ × ℕ} {y : Pt S q.1} :
    incl q y ∈ cop S I ↔ q ∈ I := by
  constructor
  · intro h
    obtain ⟨q', hq', y', h1⟩ := mem_iUnion₂.1 h
    exact (incl_inj h1).1 ▸ hq'
  · exact fun h ↦ mem_biUnion h (mem_range_self y)

private theorem none_notMem_cop {I : Set (Ω₁ × ℕ)} : (none : Sp S) ∉ cop S I := by
  intro h
  obtain ⟨q', hq', y', h1⟩ := mem_iUnion₂.1 h
  cases h1

private theorem isClosed_cop {I : Set (Ω₁ × ℕ)} {μ : Ω₁} (hI : ∀ q ∈ I, q.1 < μ) :
    IsClosed (cop S I) := by
  refine isOpen_compl_iff.1 (isOpen_iff.2 ⟨fun q ↦ ?_, fun _ ↦ ⟨μ, fun q hq y h ↦ ?_⟩⟩)
  · by_cases h : q ∈ I
    · have h1 : incl (S := S) q ⁻¹' (cop S I)ᶜ = ∅ := by
        ext y
        exact ⟨fun h2 ↦ (h2 (incl_mem_cop.2 h)).elim, fun h2 ↦ h2.elim⟩
      rw [h1]
      exact isOpen_empty
    · have h1 : incl (S := S) q ⁻¹' (cop S I)ᶜ = univ :=
        eq_univ_of_forall fun y h2 ↦ h (incl_mem_cop.1 h2)
      rw [h1]
      exact isOpen_univ
  · exact (hI q (incl_mem_cop.1 h)).not_ge hq

section Upper

private theorem points_copy (q : Ω₁ × ℕ) :
    Points (WithTop (Iio q.1 ×ₗ ℕ)) (range (incl (S := S) q)) := by
  have h := (LongTreeUpper.points_tree S q.1).map (continuous_incl q)
  rwa [image_univ] at h

/-- Finitely many copies of the tree of height `ν` are covered in `ω · ν + n` innings. -/
private theorem points_finite (ν : Ω₁) (n : ℕ) :
    Points ((Iio ν ×ₗ ℕ) ⊕ₗ Fin n) (cop S {q | q.1 = ν ∧ q.2 < n}) := by
  let g (s : Σ _ : Fin n, WithTop (Iio ν ×ₗ ℕ)) : (Iio ν ×ₗ ℕ) ⊕ₗ Fin n :=
    match s with
    | ⟨i, some t⟩ => toLex (Sum.inl (toLex ((ofLex t).1, Nat.pair i (ofLex t).2)))
    | ⟨i, none⟩ => toLex (Sum.inr i)
  have hg : Function.Injective g := by
    rintro ⟨i, _ | t⟩ ⟨i', _ | t'⟩ h
    · rw [Sum.inr.inj (toLex.injective h)]
    · cases toLex.injective h
    · cases toLex.injective h
    · have h1 := toLex.injective (Sum.inl.inj (toLex.injective h))
      have h2 := Nat.pair_eq_pair.1 (congrArg Prod.snd h1)
      have h3 : i = i' := Fin.ext h2.1
      have h4 : t = t' := ofLex.injective (Prod.ext (Prod.mk.inj h1).1 h2.2)
      rw [h3, h4]
  have hm (i : Fin n) : StrictMono fun t ↦ g ⟨i, t⟩ := by
    rintro (_ | t) (_ | t') h
    · exact (lt_irrefl _ h).elim
    · exact (not_top_lt h).elim
    · exact Sum.Lex.inl_lt_inr _ _
    · refine Sum.Lex.inl_lt_inl_iff.2 ?_
      rcases Prod.Lex.lt_iff.1 (WithTop.coe_lt_coe.1 h) with h | h
      · exact Prod.Lex.lt_iff.2 (Or.inl h)
      · exact Prod.Lex.lt_iff.2 (Or.inr ⟨h.1, Nat.pair_lt_pair_right _ h.2⟩)
  have h := Points.iUnion (K := fun _ : Fin n ↦ WithTop (Iio ν ×ₗ ℕ))
    (B := fun i : Fin n ↦ range (incl (S := S) (ν, i))) (fun i ↦ points_copy (ν, i)) g hg hm
  refine (congrArg (Points _) (Set.ext fun x ↦ ?_)).mp h
  constructor
  · intro h
    obtain ⟨i, y, rfl⟩ := mem_iUnion.1 h
    exact incl_mem_cop.2 ⟨rfl, i.isLt⟩
  · intro h
    obtain ⟨⟨ν', m⟩, ⟨rfl, h2⟩, y, rfl⟩ := mem_iUnion₂.1 h
    exact mem_iUnion.2 ⟨⟨m, h2⟩, y, rfl⟩

/-- All copies of the trees of height less than `μ` are covered in `ω · μ` innings. -/
private theorem points_limit (μ : Ω₁) : Points (Iio μ ×ₗ ℕ) (cop S {q | q.1 < μ}) := by
  obtain ⟨e, he⟩ := exists_injective_nat (Iio μ × ℕ)
  let g (s : Σ q : Iio μ × ℕ, WithTop (Iio q.1.val ×ₗ ℕ)) : Iio μ ×ₗ ℕ :=
    match s with
    | ⟨q, some t⟩ => toLex (⟨(ofLex t).1.val, (mem_Iio.1 (ofLex t).1.property).trans q.1.property⟩,
        Nat.pair (e q) (ofLex t).2)
    | ⟨q, none⟩ => toLex (q.1, Nat.pair (e q) 0)
  have hg : Function.Injective g := by
    rintro ⟨q, t⟩ ⟨q', t'⟩ h
    have hq : q = q' := by
      refine he ?_
      have h1 : (ofLex (g ⟨q, t⟩)).2.unpair.1 = (ofLex (g ⟨q', t'⟩)).2.unpair.1 := by rw [h]
      cases t <;> cases t' <;> simpa [g] using h1
    subst hq
    rcases t with _ | t <;> rcases t' with _ | t'
    · rfl
    · have h1 : q.1.val = (ofLex t').1.val :=
        congrArg (fun x : Iio μ ×ₗ ℕ ↦ (ofLex x).1.val) h
      exact ((ofLex t').1.property.ne h1.symm).elim
    · have h1 : (ofLex t).1.val = q.1.val :=
        congrArg (fun x : Iio μ ×ₗ ℕ ↦ (ofLex x).1.val) h
      exact ((ofLex t).1.property.ne h1).elim
    · have h1 : (ofLex t).1.val = (ofLex t').1.val :=
        congrArg (fun x : Iio μ ×ₗ ℕ ↦ (ofLex x).1.val) h
      have h2 : Nat.pair (e q) (ofLex t).2 = Nat.pair (e q) (ofLex t').2 :=
        congrArg (fun x : Iio μ ×ₗ ℕ ↦ (ofLex x).2) h
      have h4 : t = t' := ofLex.injective (Prod.ext (Subtype.ext h1) (Nat.pair_eq_pair.1 h2).2)
      rw [h4]
  have hm (q : Iio μ × ℕ) : StrictMono fun t ↦ g ⟨q, t⟩ := by
    rintro (_ | t) (_ | t') h
    · exact (lt_irrefl _ h).elim
    · exact (not_top_lt h).elim
    · exact Prod.Lex.lt_iff.2 (Or.inl (ofLex t).1.property)
    · rcases Prod.Lex.lt_iff.1 (WithTop.coe_lt_coe.1 h) with h | h
      · exact Prod.Lex.lt_iff.2 (Or.inl h)
      · exact Prod.Lex.lt_iff.2 (Or.inr ⟨Subtype.ext (congrArg (fun p : Iio q.1.val ↦ p.val) h.1),
          Nat.pair_lt_pair_right _ h.2⟩)
  have h := Points.iUnion (K := fun q : Iio μ × ℕ ↦ WithTop (Iio q.1.val ×ₗ ℕ))
    (B := fun q : Iio μ × ℕ ↦ range (incl (S := S) (q.1.val, q.2)))
    (fun q ↦ points_copy (q.1.val, q.2)) g hg hm
  refine (congrArg (Points _) (Set.ext fun x ↦ ?_)).mp h
  constructor
  · intro h
    obtain ⟨q, y, rfl⟩ := mem_iUnion.1 h
    exact incl_mem_cop.2 q.1.property
  · intro h
    obtain ⟨⟨ν', m⟩, hν', y, rfl⟩ := mem_iUnion₂.1 h
    exact mem_iUnion.2 ⟨(⟨ν', hν'⟩, m), y, rfl⟩

end Upper

/-- A set which contains `k + 1` copies of the tree of height `ν` is not covered in `ω · ν + k`
innings. -/
private theorem not_points_of_subset {ν : Ω₁} {k : ℕ} {Y : Set (Sp S)}
    (hY : cop S {q | q.1 = ν ∧ q.2 < k + 1} ⊆ Y) : ¬ Points ((Iio ν ×ₗ ℕ) ⊕ₗ Fin k) Y := by
  intro h
  obtain ⟨μ, hμ⟩ := exists_gt ν
  have h1 := h.inter_closed (isClosed_cop (S := S) (I := {q | q.1 = ν ∧ q.2 < k + 1}) (μ := μ)
    fun q hq ↦ hq.1.trans_lt hμ)
  rw [inter_eq_right.2 hY] at h1
  refine LongTreeLower.not_points S ν k (fun i ↦ incl (S := S) (ν, i))
    (fun i ↦ isOpenMap_incl _) (fun i j x y h ↦ ?_) ?_
  · obtain ⟨h2, h3⟩ := incl_inj h
    exact ⟨Fin.ext (congrArg Prod.snd h2), eq_of_heq h3⟩
  · refine (congrArg (Points _) (Set.ext fun x ↦ ?_)).mp h1
    constructor
    · intro h
      obtain ⟨⟨ν', m⟩, ⟨rfl, hm⟩, y, rfl⟩ := mem_iUnion₂.1 h
      exact mem_iUnion.2 ⟨⟨m, hm⟩, y, rfl⟩
    · intro h
      obtain ⟨i, y, rfl⟩ := mem_iUnion.1 h
      exact incl_mem_cop.2 ⟨rfl, i.isLt⟩

section Types

/-- The order type of the innings before the block `ν`. -/
private theorem type_block (ν : Ω₁) : Ordinal.type (α := Iio ν ×ₗ ℕ) (· < ·) =
    Ordinal.omega0 * Ordinal.typein (α := Ω₁) (· < ·) ν := by
  rw [Ordinal.type_lt_prod_lex, Ordinal.type_nat_lt, Ordinal.type_Iio_lt]

private theorem type_block_add (ν : Ω₁) (k : ℕ) :
    Ordinal.type (α := (Iio ν ×ₗ ℕ) ⊕ₗ Fin k) (· < ·) =
      Ordinal.omega0 * Ordinal.typein (α := Ω₁) (· < ·) ν + k := by
  rw [Ordinal.type_lt_sum_lex, type_block, Ordinal.type_fin]

private theorem points_of_le {L K X : Type} [LinearOrder L] [WellFoundedLT L] [LinearOrder K]
    [WellFoundedLT K] [TopologicalSpace X] {A : Set X} (h : Points L A)
    (hLK : Ordinal.type (α := L) (· < ·) ≤ Ordinal.type (α := K) (· < ·)) : Points K A := by
  obtain ⟨f⟩ := Ordinal.type_le_iff'.1 hLK
  exact h.mono (f := f) fun a b h ↦ f.map_rel_iff.2 h

private theorem twoWins {L X : Type} [LinearOrder L] [WellFoundedLT L] [TopologicalSpace X]
    {Y : Set X} (hY : Y.Nonempty) (h : Points L Y) {γ : Ordinal.{0}}
    (hγ : Ordinal.type (α := L) (· < ·) ≤ γ) : TwoWins γ.ToType Y := by
  have := hY.to_subtype
  exact (points_of_le h (by rwa [Ordinal.type_toType])).subtype.twoWins

private theorem points_of_twoWins {L X : Type} [LinearOrder L] [WellFoundedLT L]
    [TopologicalSpace X] {Y : Set X} {γ : Ordinal.{0}} (h : TwoWins γ.ToType Y)
    (hγ : γ ≤ Ordinal.type (α := L) (· < ·)) : Points L Y :=
  points_of_le h.points.of_subtype (by rwa [Ordinal.type_toType])

/-- From a strategy with countably many innings, one member is selected from each of countably many
covers. -/
private theorem exists_select {L X : Type} [LinearOrder L] [WellFoundedLT L] [Countable L]
    [TopologicalSpace X] {A : Set X} (h : Points L A) {𝒰 : ℕ → Set (Set X)}
    (h𝒰 : ∀ n, 𝒰 n ∈ openCovers X) : ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰 n) ∧ A ⊆ ⋃ n, U n := by
  classical
  obtain ⟨p, hp, -, hcov⟩ := h
  obtain ⟨e, he⟩ := exists_injective_nat L
  have hpick (n : ℕ) (o : Option X) : ∃ V ∈ 𝒰 n, ∀ x ∈ o, x ∈ V := by
    rcases o with - | x
    · obtain ⟨V, hV⟩ := (h𝒰 n).nonempty
      exact ⟨V, hV, fun x hx ↦ by cases hx⟩
    · obtain ⟨V, hV, hx⟩ := (h𝒰 n).covers x
      exact ⟨V, hV, fun y hy ↦ Option.some.inj hy ▸ hx⟩
  choose pick hpick hpick' using hpick
  let W := play p fun β o ↦ pick (e β) o
  have hW (β) : W β = pick (e β) (p β W) := play_eq hp _ β
  have h1 := hcov W fun β ↦ by
    rw [hW]
    exact ⟨(h𝒰 _).isOpen _ (hpick _ _), hpick' _ _⟩
  refine ⟨fun n ↦ if h : ∃ β, e β = n then W h.choose else pick n none, fun n ↦ ?_,
    fun x hx ↦ ?_⟩
  · dsimp only
    split_ifs with h
    · have h2 := hpick (e h.choose) (p h.choose W)
      rwa [← hW, h.choose_spec] at h2
    · exact hpick _ _
  · obtain ⟨β, hβ⟩ := mem_iUnion.1 (h1 hx)
    refine mem_iUnion.2 ⟨e β, ?_⟩
    have h : ∃ β', e β' = e β := ⟨β, rfl⟩
    rw [dite_eq_left h, he h.choose_spec]
    exact hβ

private theorem range_mem {X : Type} [TopologicalSpace X] {𝒰 : ℕ → Set (Set X)}
    (h𝒰 : ∀ n, 𝒰 n ∈ openCovers X) {U : ℕ → Set X} (hU : ∀ n, U n ∈ 𝒰 n)
    (hcov : univ ⊆ ⋃ n, U n) : range U ∈ openCovers X := by
  refine ⟨⟨range_nonempty _, fun x ↦ ?_, ?_⟩, ?_⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.1 (hcov (mem_univ x))
    exact ⟨_, mem_range_self n, hn⟩
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).not_univ (hn ▸ hU n)
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).isOpen _ (hU n)

private theorem rothberger_of_points {L X : Type} [LinearOrder L] [WellFoundedLT L] [Countable L]
    [TopologicalSpace X] {Y : Set X} (h : Points L Y) : IsRothbergerSpace Y := by
  intro 𝒰 h𝒰
  obtain ⟨U, hU, hcov⟩ := exists_select h.subtype h𝒰
  exact ⟨U, hU, range_mem h𝒰 hU hcov⟩

/-- The whole space is a Rothberger space. -/
private theorem rothberger_univ (S : Ladders) : IsRothbergerSpace (univ : Set (Sp S)) := by
  intro 𝒰 h𝒰
  obtain ⟨U₀, hU₀, h0⟩ := (h𝒰 0).covers ⟨none, mem_univ _⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 ((h𝒰 0).isOpen _ hU₀)
  obtain ⟨μ, hμ⟩ := (isOpen_iff.1 hV).2 h0
  have h1 : Points (Iio μ ×ₗ ℕ)
      (Subtype.val ⁻¹' cop S {q | q.1 < μ} : Set (univ : Set (Sp S))) := by
    have h2 := (points_limit (S := S) μ).map
      (continuous_id.subtype_mk (p := (· ∈ (univ : Set (Sp S)))) fun x ↦ mem_univ x)
    refine (congrArg (Points _) (Set.ext fun x ↦ ?_)).mp h2
    exact ⟨by rintro ⟨y, hy, rfl⟩; exact hy, fun h ↦ ⟨x.val, h, rfl⟩⟩
  have : Countable (Iio μ ×ₗ ℕ) := inferInstanceAs (Countable (Iio μ × ℕ))
  obtain ⟨U, hU, hcov⟩ := exists_select h1 fun n ↦ h𝒰 (n + 1)
  let U' (n : ℕ) : Set (univ : Set (Sp S)) := n.casesOn (Subtype.val ⁻¹' V) U
  have hU' (n) : U' n ∈ 𝒰 n := by
    cases n with
    | zero => exact hU₀
    | succ n => exact hU n
  refine ⟨U', hU', range_mem h𝒰 hU' ?_⟩
  rintro ⟨_ | ⟨q, y⟩, -⟩ -
  · exact mem_iUnion.2 ⟨0, h0⟩
  · rcases lt_or_ge q.1 μ with h | h
    · obtain ⟨n, hn⟩ := mem_iUnion.1 (hcov (show (⟨incl q y, mem_univ _⟩ : (univ : Set (Sp S))) ∈
        Subtype.val ⁻¹' cop S {q | q.1 < μ} from incl_mem_cop.2 h))
      exact mem_iUnion.2 ⟨n + 1, hn⟩
    · exact mem_iUnion.2 ⟨0, hμ q h y⟩

private theorem type_omega : Ordinal.type (α := Ω₁) (· < ·) = Ordinal.omega 1 := by
  rw [Ordinal.type_toType]
  simp

private theorem mk_omega : Cardinal.mk Ω₁ = Cardinal.aleph 1 := by
  change Cardinal.mk (RudinDowker.Index 0) = _
  rw [RudinDowker.cardinal_index, Nat.cast_zero, zero_add]

private theorem mk_space (S : Ladders) : Cardinal.mk (Sp S) ≤ Cardinal.aleph 1 := by
  classical
  have h1 (ν t : Ω₁) : ∃ c : Set Ω₁ → ℕ,
      InjOn c ({s | Low S ν s ∧ s ⊆ Iic t} ∪ {s | Top S ν t s}) := by
    refine countable_iff_exists_injOn.1 ((countable_low ν t).union ?_)
    exact Set.Subsingleton.countable fun s hs s' hs' ↦ hs.2.trans hs'.2.symm
  choose c hc using h1
  have h2 (ν : Ω₁) (x : Pt S ν) : ∃ t, x.val ∈ {s | Low S ν s ∧ s ⊆ Iic t} ∪ {s | Top S ν t s} := by
    rcases x.property with h | ⟨t, h⟩
    · obtain ⟨t, ht⟩ := OrdinalCombinatorics.exists_bound_of_countable x.countable
      exact ⟨t, Or.inl ⟨h, ht.trans Iio_subset_Iic_self⟩⟩
    · exact ⟨t, Or.inr h⟩
  choose t ht using h2
  let j (s : Σ q : Ω₁ × ℕ, Pt S q.1) : (Ω₁ × ℕ) × (Ω₁ × ℕ) :=
    (s.1, (t s.1.1 s.2, c s.1.1 (t s.1.1 s.2) s.2.val))
  have hj : Function.Injective j := by
    rintro ⟨q, x⟩ ⟨q', x'⟩ h
    obtain rfl : q = q' := congrArg Prod.fst h
    have h3 : t q.1 x = t q.1 x' := congrArg (fun p : (Ω₁ × ℕ) × (Ω₁ × ℕ) ↦ p.2.1) h
    have h4 : c q.1 (t q.1 x) x.val = c q.1 (t q.1 x') x'.val :=
      congrArg (fun p : (Ω₁ × ℕ) × (Ω₁ × ℕ) ↦ p.2.2) h
    rw [← h3] at h4
    rw [Subtype.ext (hc q.1 _ (ht q.1 x) (h3 ▸ ht q.1 x') h4)]
  have h5 : Cardinal.mk (Σ q : Ω₁ × ℕ, Pt S q.1) ≤ Cardinal.aleph 1 := by
    refine (Cardinal.mk_le_of_injective hj).trans ?_
    have h6 : Cardinal.mk (Ω₁ × ℕ) = Cardinal.aleph 1 := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_omega, Cardinal.mk_nat]
      exact Cardinal.mul_aleph0_eq (Cardinal.aleph0_le_aleph 1)
    rw [Cardinal.mk_prod, Cardinal.lift_id, h6]
    exact (Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)).le
  have h7 : Cardinal.mk (Sp S) = Cardinal.mk (Σ q : Ω₁ × ℕ, Pt S q.1) + 1 := Cardinal.mk_option
  rw [h7]
  exact (add_le_add_left h5 1).trans
    (Cardinal.add_one_eq (Cardinal.aleph0_le_aleph 1)).le

/-- Every nonempty subspace has type at most `ω₁`. -/
private theorem twoWins_omega {Y : Set (Sp S)} (hY : Y.Nonempty) :
    TwoWins (Ordinal.omega 1).ToType Y := by
  have h1 : Cardinal.mk Y ≤ Cardinal.mk Ω₁ :=
    (Cardinal.mk_set_le Y).trans ((mk_space S).trans mk_omega.ge)
  have := hY.to_subtype
  obtain ⟨⟨e, he⟩⟩ := h1
  have h2 : Points Ω₁ Y := by
    refine ⟨fun β _ ↦ some (Function.invFun e β).val, fun _ _ _ _ ↦ rfl, fun β _ x hx ↦ ?_,
      fun W hW x hx ↦ ?_⟩
    · obtain rfl := Option.some.inj hx
      exact (Function.invFun e β).property
    · refine mem_iUnion.2 ⟨e ⟨x, hx⟩, (hW _).2 x ?_⟩
      exact Option.mem_def.2 (congrArg some (congrArg Subtype.val
        (Function.leftInverse_invFun he ⟨x, hx⟩)))
  exact twoWins hY h2 type_omega.le

/-- Every countable ordinal is the type of the innings before a block and finitely many more. -/
private theorem exists_index {γ : Ordinal.{0}} (hγ : γ < Ordinal.omega 1) : ∃ (ν : Ω₁) (n : ℕ),
    γ = Ordinal.omega0 * Ordinal.typein (α := Ω₁) (· < ·) ν + n := by
  have h1 : γ / Ordinal.omega0 < Ordinal.type (α := Ω₁) (· < ·) := by
    rw [type_omega]
    exact (Ordinal.div_le_of_le_mul (Ordinal.le_mul_right γ Ordinal.omega0_pos)).trans_lt hγ
  obtain ⟨ν, hν⟩ := Ordinal.typein_surj _ h1
  obtain ⟨n, hn⟩ := Ordinal.lt_omega0.1 (Ordinal.mod_lt γ Ordinal.omega0_ne_zero)
  exact ⟨ν, n, by rw [hν, ← hn, Ordinal.div_add_mod]⟩

private theorem not_twoWins {β : Ordinal.{0}} {ν : Ω₁} {k : ℕ}
    (hβ : β ≤ Ordinal.omega0 * Ordinal.typein (α := Ω₁) (· < ·) ν + k) {Y : Set (Sp S)}
    (hY : cop S {q | q.1 = ν ∧ q.2 < k + 1} ⊆ Y) : ¬ TwoWins β.ToType Y := fun h ↦
  not_points_of_subset hY (points_of_twoWins h (by rwa [type_block_add]))

/-- Every point of the tree of height `ν` with a guessing ladder; the trees are not empty. -/
private theorem nonempty_tree (S : Ladders) (ν : Ω₁) : Nonempty (Pt S ν) := by
  obtain ⟨δ, hδ, -⟩ := S.guess univ IsClub.univ ν
  exact ⟨⟨_, Or.inr ⟨δ, hδ, rfl⟩⟩⟩

private theorem cop_nonempty {I : Set (Ω₁ × ℕ)} {q : Ω₁ × ℕ} (hq : q ∈ I) :
    (cop S I).Nonempty := by
  obtain ⟨y⟩ := nonempty_tree S q.1
  exact ⟨incl q y, incl_mem_cop.2 hq⟩

end Types

/-- Under the diamond principle there is a space whose Rothberger subspaces have exactly the types
`γ ≤ ω₁`. -/
theorem op3019_of_diamond (h : OrdinalCombinatorics.Diamond) :
    Opit2Ch01To17.ScheepersRothbergerSpectrumOmegaOnePlusOne := by
  classical
  obtain ⟨S⟩ := nonempty_ladders h
  refine ⟨Sp S, inferInstance, fun γ ↦ ⟨?_, fun hγ ↦ ?_⟩⟩
  · rintro ⟨Y, -, -, hmin⟩
    rcases Y.eq_empty_or_nonempty with rfl | hY
    · refine le_trans (not_lt.1 fun h0 ↦ hmin 0 h0 ?_) zero_le
      exact ⟨fun i ↦ isEmptyElim i, fun A _ ↦ ⟨fun i ↦ isEmptyElim i,
        fun U hU ↦ by obtain ⟨i, -⟩ := hU; exact isEmptyElim i, eq_univ_of_forall fun x ↦
          x.property.elim⟩⟩
    · exact not_lt.1 fun h1 ↦ hmin _ h1 (twoWins_omega hY)
  rcases hγ.lt_or_eq with hγ | rfl
  swap
  · refine ⟨univ, rothberger_univ S, twoWins_omega ⟨none, mem_univ _⟩, fun β hβ ↦ ?_⟩
    obtain ⟨ν, k, hk⟩ := exists_index hβ
    exact not_twoWins hk.le (subset_univ _)
  obtain ⟨ν, n, hn⟩ := exists_index hγ
  rcases n with - | k
  · replace hn : γ = Ordinal.omega0 * Ordinal.typein (α := Ω₁) (· < ·) ν :=
      hn.trans ((congrArg (_ + ·) Nat.cast_zero).trans (add_zero _))
    rcases eq_or_ne ν ⊥ with rfl | hν
    · have h0 : γ = 0 := by
        have h1 : Ordinal.typein (α := Ω₁) (· < ·) ⊥ = 0 := by
          rw [← Ordinal.type_Iio_lt, Iio_bot]
          exact Ordinal.type_of_isEmpty _
        rw [hn, h1]
        simp
      subst h0
      refine ⟨∅, fun 𝒰 h𝒰 ↦ ?_, ?_, fun β hβ ↦ (not_lt_zero hβ).elim⟩
      · obtain ⟨U, hU⟩ := (h𝒰 0).nonempty
        exact ((h𝒰 0).not_univ ((eq_univ_of_forall fun x ↦ x.property.elim : U = univ) ▸ hU)).elim
      · exact ⟨fun i ↦ isEmptyElim i, fun A _ ↦ ⟨fun i ↦ isEmptyElim i,
          fun U hU ↦ by obtain ⟨i, -⟩ := hU; exact isEmptyElim i, eq_univ_of_forall fun x ↦
            x.property.elim⟩⟩
    · have : Countable (Iio ν ×ₗ ℕ) := inferInstanceAs (Countable (Iio ν × ℕ))
      refine ⟨cop S {q | q.1 < ν}, rothberger_of_points (points_limit ν),
        twoWins (cop_nonempty (q := (⊥, 0)) (bot_lt_iff_ne_bot.2 hν))
          (points_limit ν) ?_, fun β hβ ↦ ?_⟩
      · rw [type_block, hn]
      · obtain ⟨ν', k, hk⟩ := exists_index (hβ.trans hγ)
        refine not_twoWins hk.le (biUnion_subset_biUnion_left fun q hq ↦ ?_)
        have h1 : Ordinal.typein (α := Ω₁) (· < ·) ν' < Ordinal.typein (α := Ω₁) (· < ·) ν := by
          by_contra h
          refine hβ.not_ge ?_
          rw [hn, hk]
          exact (mul_le_mul_right (not_lt.1 h) _).trans le_self_add
        exact hq.1.trans_lt ((Ordinal.typein_lt_typein _).1 h1)
  · have : Countable ((Iio ν ×ₗ ℕ) ⊕ₗ Fin (k + 1)) :=
      inferInstanceAs (Countable ((Iio ν × ℕ) ⊕ Fin (k + 1)))
    refine ⟨cop S {q | q.1 = ν ∧ q.2 < k + 1}, rothberger_of_points (points_finite ν (k + 1)),
      twoWins (cop_nonempty (I := {q | q.1 = ν ∧ q.2 < k + 1}) (q := (ν, 0)) ⟨rfl, k.succ_pos⟩)
        (points_finite ν (k + 1)) ?_, fun β hβ ↦ not_twoWins (ν := ν) (k := k) ?_ Subset.rfl⟩
    · rw [type_block_add, hn]
    · rw [hn, Nat.cast_succ, ← add_assoc] at hβ
      exact Order.lt_add_one_iff.1 hβ

end TopologyByExample.OpenProblems.Resolved.LongSpectrum
