/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces

/-!
# TBE-OP-3110: Greatest splitting topology on `C(Y, Z)` need not be regular

We disprove `CpTheoryAndFunctionSpaces.GreatestSplittingTopologyRegular`
(Open Problems in Topology II, Ch. 3, Problem 2, regular case, p. 16): there exist a topological
space `Y` (the Arens–Fort space) and a regular space `Z` (`Bool` with the discrete topology) such
that `C(Y, Z)` equipped with the greatest splitting topology fails to be regular.

## Counterexample and unified theorem

Let `Y = ArensFort` (`∞` together with `(m, n) ∈ ℕ × ℕ`), where `U ⊆ Y` is open iff `∞ ∈ U` implies
that all but finitely many columns `m` miss only finitely many `(m, n)`. Let `Z = Bool` (discrete).
Consider the Scott-open family `H = {U open | ∞ ∈ U ∧ ∀ m, ∃ n, (m, n) ∈ U}` and the Isbell
subbasic neighborhood `G_H = {f ∈ C(Y, Bool) | f ⁻¹' {true} ∈ H}` of the constant map `f₁ ≡ true`.

We prove the unified theorem `not_regular_of_isSplitting_of_isOpen_openGH`: for *any* splitting
topology `t` on `C(Y, Bool)` in which `G_H` is `t`-open, `(C(Y, Bool), t)` is not regular.
Assuming `f₁ ∈ O ⊆ closure_t O ⊆ G_H` with `O` `t`-open:
- **Step A:** Using `X_A = Option ℕ` (`ω + 1` topology), find a column `m₀` such that removing any
  finite subset `F` of column `m₀` from `f₁` stays in `O`.
- **Step B:** Using `X_B(F) = Option {E : Finset ℕ // Disjoint E F}`, for every finite `F` find a
  disjoint finite `E` such that `1_{V_{m₀} ∪ {(m₀, n) | n ∈ E}} ∈ O`, where `V_{m₀}` omits column
  `m₀`.
- **Step C:** Using `X_C = Option (Finset ℕ)`, these functions accumulate at `f* = 1_{V_{m₀}}`,
  forcing `f* ∈ closure_t O ⊆ G_H`, contradicting `V_{m₀} ∉ H`.

Since the Isbell topology is splitting and coarser than the greatest splitting topology `tSplit`,
`G_H` is open in both `tIsbell` and `tSplit`, disproving `GreatestSplittingTopologyRegular` (and,
in companion modules, `TBE-OP-2721`, `TBE-OP-1418`, `TBE-OP-1859`, `TBE-OP-4561`, `TBE-OP-4560`).

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3110

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
open Set Topology

/-- Underlying type of the Arens–Fort space: a limit point `infty` and grid points `pt m n`. -/
inductive ArensFort : Type
  | infty : ArensFort
  | pt : ℕ → ℕ → ArensFort
  deriving DecidableEq

/-- The Arens–Fort topology on `ArensFort`. -/
instance : TopologicalSpace ArensFort where
  IsOpen U :=
    ArensFort.infty ∈ U → ∃ M : ℕ, ∀ m ≥ M, {n : ℕ | ArensFort.pt m n ∉ U}.Finite
  isOpen_univ := fun _ => ⟨0, fun _ _ => by simp⟩
  isOpen_inter U V hU hV h := by
    obtain ⟨M₁, hM₁⟩ := hU h.1
    obtain ⟨M₂, hM₂⟩ := hV h.2
    refine ⟨max M₁ M₂, fun m hm => ?_⟩
    have hsub : {n : ℕ | ArensFort.pt m n ∉ U ∩ V} ⊆
        {n : ℕ | ArensFort.pt m n ∉ U} ∪ {n : ℕ | ArensFort.pt m n ∉ V} := by
      intro n hn
      simp only [mem_ofPred_eq, mem_inter_iff, not_and_or] at hn ⊢
      exact hn
    exact ((hM₁ m (le_of_max_le_left hm)).union (hM₂ m (le_of_max_le_right hm))).subset hsub
  isOpen_sUnion S hS h := by
    rcases h with ⟨U, hUS, hinf⟩
    obtain ⟨M, hM⟩ := hS U hUS hinf
    refine ⟨M, fun m hm => (hM m hm).subset ?_⟩
    intro n hn hU
    exact hn ⟨U, hUS, hU⟩

/-- Any subset of `ArensFort` omitting `infty` is open. -/
lemma isOpen_of_infty_not_mem {S : Set ArensFort} (h : ArensFort.infty ∉ S) : IsOpen S :=
  fun hinf => (h hinf).elim

/-- Any open subset of `ArensFort` containing `infty` is clopen. -/
lemma isClopen_of_isOpen_of_infty_mem {S : Set ArensFort} (hS : IsOpen S)
    (hinf : ArensFort.infty ∈ S) : IsClopen S :=
  ⟨isOpen_compl_iff.mp (isOpen_of_infty_not_mem (fun hc => hc hinf)), hS⟩

/-- Every grid singleton `{pt m n}` is clopen in `ArensFort`. -/
lemma isClopen_singleton_pt (m n : ℕ) : IsClopen ({ArensFort.pt m n} : Set ArensFort) := by
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_of_infty_not_mem (by simp)⟩
  intro _
  refine ⟨0, fun m' _ => ?_⟩
  have hsub : {k : ℕ | ArensFort.pt m' k ∉ ({ArensFort.pt m n} : Set ArensFort)ᶜ} ⊆ {n} := by
    intro k hk
    simp only [mem_ofPred_eq, mem_compl_iff, not_not, mem_singleton_iff,
      ArensFort.pt.injEq] at hk ⊢
    exact hk.2
  exact (finite_singleton n).subset hsub

/-- Continuous indicator function `ArensFort → Bool` of a clopen subset. -/
def clopenInd (S : Set ArensFort) (hS : IsClopen S) : C(ArensFort, Bool) where
  toFun y := @decide (y ∈ S) (Classical.propDecidable _)
  continuous_toFun := by
    rw [continuous_discrete_rng]
    intro b
    cases b
    · have heq : (fun y => @decide (y ∈ S) (Classical.propDecidable _)) ⁻¹' {false} = Sᶜ := by
        ext y; simp
      rw [heq]
      exact hS.isClosed.isOpen_compl
    · have heq : (fun y => @decide (y ∈ S) (Classical.propDecidable _)) ⁻¹' {true} = S := by
        ext y; simp
      rw [heq]
      exact hS.isOpen

@[simp]
lemma clopenInd_eq_true_iff {S : Set ArensFort} {hS : IsClopen S} {y : ArensFort} :
    clopenInd S hS y = true ↔ y ∈ S := by
  simp [clopenInd]

@[simp]
lemma clopenInd_eq_false_iff {S : Set ArensFort} {hS : IsClopen S} {y : ArensFort} :
    clopenInd S hS y = false ↔ y ∉ S := by
  simp [clopenInd]

/-- The complement of a finite subset of column `m` in `ArensFort`. -/
def complColFinset (m : ℕ) (F : Finset ℕ) : Set ArensFort :=
  {y : ArensFort | ∀ n ∈ F, y ≠ ArensFort.pt m n}

lemma isClopen_complColFinset (m : ℕ) (F : Finset ℕ) : IsClopen (complColFinset m F) := by
  refine isClopen_of_isOpen_of_infty_mem ?_ (fun _ _ => by simp)
  intro _
  refine ⟨0, fun m' _ => ?_⟩
  have hsub : {n : ℕ | ArensFort.pt m' n ∉ complColFinset m F} ⊆ (F : Set ℕ) := by
    intro n hn
    simp only [complColFinset, mem_ofPred_eq, not_forall, not_not] at hn
    rcases hn with ⟨k, hkF, hEq⟩
    cases hEq
    exact hkF
  exact F.finite_toSet.subset hsub

/-- All of `ArensFort` except column `m₀`. -/
def colV (m₀ : ℕ) : Set ArensFort :=
  {y : ArensFort | ∀ n : ℕ, y ≠ ArensFort.pt m₀ n}

/-- `colV m₀` union a finite subset `E` of column `m₀`. -/
def colVUnion (m₀ : ℕ) (E : Finset ℕ) : Set ArensFort :=
  colV m₀ ∪ {y : ArensFort | ∃ n ∈ E, y = ArensFort.pt m₀ n}

lemma isClopen_colV (m₀ : ℕ) : IsClopen (colV m₀) := by
  refine isClopen_of_isOpen_of_infty_mem ?_ (fun _ => by simp)
  intro _
  refine ⟨m₀ + 1, fun m hm => ?_⟩
  have hne : m ≠ m₀ := by omega
  have hemp : {n : ℕ | ArensFort.pt m n ∉ colV m₀} = ∅ := by
    ext n
    simp [colV, hne]
  rw [hemp]
  exact finite_empty

lemma isClopen_colVUnion (m₀ : ℕ) (E : Finset ℕ) : IsClopen (colVUnion m₀ E) := by
  refine isClopen_of_isOpen_of_infty_mem ?_ (Or.inl (fun _ => by simp))
  intro _
  refine ⟨m₀ + 1, fun m hm => ?_⟩
  have hne : m ≠ m₀ := by omega
  have hemp : {n : ℕ | ArensFort.pt m n ∉ colVUnion m₀ E} = ∅ := by
    ext n
    simp [colVUnion, colV, hne]
  rw [hemp]
  exact finite_empty

/-- The Scott-open family `H` of open neighborhoods of `infty` meeting every column. -/
def scottH : Set (Set ArensFort) :=
  {U : Set ArensFort | IsOpen U ∧ ArensFort.infty ∈ U ∧ ∀ m : ℕ, ∃ n : ℕ, ArensFort.pt m n ∈ U}

lemma scottH_isOpen : ∀ U ∈ scottH, IsOpen U := fun _ hU => hU.1

lemma scottH_upward : ∀ U ∈ scottH, ∀ V : Set ArensFort, IsOpen V → U ⊆ V → V ∈ scottH := by
  intro U hU V hV hUV
  exact ⟨hV, hUV hU.2.1, fun m => let ⟨n, hn⟩ := hU.2.2 m; ⟨n, hUV hn⟩⟩

lemma scottH_cover_compact :
    ∀ 𝒰 : Set (Set ArensFort), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 ∈ scottH →
      ∃ ℱ : Finset (Set ArensFort), (↑ℱ : Set (Set ArensFort)) ⊆ 𝒰 ∧
        ⋃₀ (↑ℱ : Set (Set ArensFort)) ∈ scottH := by
  classical
  intro 𝒰 h𝒰 hU
  rcases hU.2.1 with ⟨Ustar, hUstarMem, hinf⟩
  obtain ⟨M, hM⟩ := h𝒰 Ustar hUstarMem hinf
  have hcol : ∀ m : Fin M, ∃ U ∈ 𝒰, ∃ n : ℕ, ArensFort.pt m.val n ∈ U := by
    intro m
    obtain ⟨n, hn⟩ := hU.2.2 m.val
    rcases hn with ⟨U, hUm, hpt⟩
    exact ⟨U, hUm, n, hpt⟩
  choose Um hUmMem nm hnm using hcol
  let ℱ : Finset (Set ArensFort) := insert Ustar (Finset.univ.image Um)
  refine ⟨ℱ, ?_, ?_, ?_, ?_⟩
  · intro U hUmem
    simp only [ℱ, Finset.coe_insert, Finset.coe_image, Finset.coe_univ, image_univ,
      mem_insert_iff, mem_range] at hUmem
    rcases hUmem with rfl | ⟨m, rfl⟩
    · exact hUstarMem
    · exact hUmMem m
  · refine isOpen_sUnion fun U hUmem => h𝒰 U ?_
    simp only [ℱ, Finset.coe_insert, Finset.coe_image, Finset.coe_univ, image_univ,
      mem_insert_iff, mem_range] at hUmem
    rcases hUmem with rfl | ⟨m, rfl⟩
    · exact hUstarMem
    · exact hUmMem m
  · exact ⟨Ustar, Finset.mem_coe.mpr (Finset.mem_insert_self _ _), hinf⟩
  · intro m
    by_cases hm : m < M
    · refine ⟨nm ⟨m, hm⟩, Um ⟨m, hm⟩, ?_, hnm ⟨m, hm⟩⟩
      exact Finset.mem_coe.mpr (Finset.mem_insert_of_mem
        (Finset.mem_image.mpr ⟨⟨m, hm⟩, Finset.mem_univ _, rfl⟩))
    · have hge : M ≤ m := Nat.le_of_not_lt hm
      obtain ⟨n, hn⟩ := (Set.infinite_univ.sdiff (hM m hge)).nonempty
      have hnMem : ArensFort.pt m n ∈ Ustar := by
        by_contra hnot
        exact hn.2 hnot
      exact ⟨n, Ustar, Finset.mem_coe.mpr (Finset.mem_insert_self _ _), hnMem⟩

/-- The Isbell subbasic open neighborhood `G_H` of the constant `true` map. -/
def openGH : Set C(ArensFort, Bool) :=
  {f : C(ArensFort, Bool) | {y : ArensFort | f y ∈ ({true} : Set Bool)} ∈ scottH}

/-- The constant `true` function in `C(ArensFort, Bool)`. -/
def constTrue : C(ArensFort, Bool) := ContinuousMap.const ArensFort true

lemma constTrue_mem_openGH : constTrue ∈ openGH := by
  have heq : {y : ArensFort | constTrue y ∈ ({true} : Set Bool)} = univ := by
    ext y; simp [constTrue]
  rw [openGH, mem_ofPred_eq, heq]
  exact ⟨isOpen_univ, trivial, fun _ => ⟨0, trivial⟩⟩

/-- Splitting predicate for a topology on `C(ArensFort, Bool)`. -/
def IsSplitting (t : TopologicalSpace C(ArensFort, Bool)) : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (g : X × ArensFort → Bool) (hg : Continuous g),
    @Continuous X C(ArensFort, Bool) _ t
      (fun x => ⟨fun y => g (x, y),
        hg.comp ((continuous_const : Continuous fun _ : ArensFort => x).prodMk continuous_id)⟩)

private lemma continuousAt_of_eq_on_open {α β : Type*} [TopologicalSpace α] [TopologicalSpace β]
    {f : α → β} {a : α} {U : Set α} (hU : IsOpen U) (ha : a ∈ U) (b : β)
    (hconst : ∀ x ∈ U, f x = b) : ContinuousAt f a := by
  have hfa : f a = b := hconst a ha
  exact (continuousAt_const (y := b)).congr (Filter.eventuallyEq_iff_exists_mem.mpr
    ⟨U, hU.mem_nhds ha, fun x hx => (hconst x hx).symm⟩)

/-- Helper space `X_A = Option ℕ` with the `ω + 1` topology. -/
private structure SpaceA where
  val : Option ℕ

private instance : TopologicalSpace SpaceA where
  IsOpen W := SpaceA.mk none ∈ W → {m : ℕ | SpaceA.mk (some m) ∉ W}.Finite
  isOpen_univ := fun _ => by simp
  isOpen_inter U V hU hV h := by
    have hsub : {m : ℕ | SpaceA.mk (some m) ∉ U ∩ V} ⊆
        {m : ℕ | SpaceA.mk (some m) ∉ U} ∪ {m : ℕ | SpaceA.mk (some m) ∉ V} := by
      intro m hm
      simp only [mem_ofPred_eq, mem_inter_iff, not_and_or] at hm ⊢
      exact hm
    exact ((hU h.1).union (hV h.2)).subset hsub
  isOpen_sUnion S hS h := by
    rcases h with ⟨U, hUS, hnone⟩
    refine (hS U hUS hnone).subset ?_
    intro m hm hU
    exact hm ⟨U, hUS, hU⟩

private lemma stepA {t : TopologicalSpace C(ArensFort, Bool)} (hsplit : IsSplitting t)
    {O : Set C(ArensFort, Bool)} (hO : @IsOpen C(ArensFort, Bool) t O) (hf1 : constTrue ∈ O) :
    ∃ m₀ : ℕ, ∀ F : Finset ℕ,
      clopenInd (complColFinset m₀ F) (isClopen_complColFinset m₀ F) ∈ O := by
  by_contra hall
  push Not at hall
  choose F hF using hall
  let h : ℕ → C(ArensFort, Bool) :=
    fun m => clopenInd (complColFinset m (F m)) (isClopen_complColFinset m (F m))
  let gA : SpaceA × ArensFort → Bool := fun p =>
    match p.1.val with
    | none => true
    | some m => h m p.2
  have hgA : Continuous gA := by
    rw [continuous_iff_continuousAt]
    rintro ⟨⟨x⟩, y⟩
    cases x with
    | none =>
      cases y with
      | infty =>
        let Ustar : Set ArensFort := {z : ArensFort | ∀ m : ℕ, ∀ n ∈ F m, z ≠ ArensFort.pt m n}
        have hUstar : IsOpen Ustar := by
          intro _
          refine ⟨0, fun m _ => ?_⟩
          have hsub : {n : ℕ | ArensFort.pt m n ∉ Ustar} ⊆ (F m : Set ℕ) := by
            intro n hn
            simp only [Ustar, mem_ofPred_eq, not_forall, not_not] at hn
            rcases hn with ⟨m', k, hkF, hEq⟩
            cases hEq
            exact hkF
          exact (F m).finite_toSet.subset hsub
        refine continuousAt_of_eq_on_open (isOpen_univ.prod hUstar)
          ⟨trivial, fun _ _ _ => by simp⟩ true ?_
        rintro ⟨⟨x'⟩, z⟩ ⟨_, hz⟩
        cases x' with
        | none => rfl
        | some m =>
          change h m z = true
          rw [clopenInd_eq_true_iff]
          exact fun n hn => hz m n hn
      | pt m' n' =>
        let W : Set SpaceA := {s : SpaceA | ∀ m ≤ m', s ≠ ⟨some m⟩}
        have hW : IsOpen W := by
          intro _
          have hsub : {m : ℕ | SpaceA.mk (some m) ∉ W} ⊆ Set.Iic m' := by
            intro m hm
            simp only [W, mem_ofPred_eq, not_forall, not_not] at hm
            rcases hm with ⟨k, hk, hEq⟩
            cases hEq
            exact hk
          exact (Set.finite_Iic m').subset hsub
        refine continuousAt_of_eq_on_open (hW.prod (isClopen_singleton_pt m' n').isOpen)
          ⟨fun _ _ => by simp, rfl⟩ true ?_
        rintro ⟨⟨x'⟩, z⟩ ⟨hx', rfl⟩
        cases x' with
        | none => rfl
        | some m =>
          change h m (ArensFort.pt m' n') = true
          rw [clopenInd_eq_true_iff]
          intro n _ hEq
          cases hEq
          exact hx' m' (le_refl m') rfl
    | some m =>
      have hsing : IsOpen ({SpaceA.mk (some m)} : Set SpaceA) := fun h => by simp at h
      have hpre : IsOpen ((h m) ⁻¹' {h m y}) :=
        (h m).continuous.isOpen_preimage _ (isOpen_discrete _)
      refine continuousAt_of_eq_on_open (hsing.prod hpre) ⟨rfl, rfl⟩ (h m y) ?_
      rintro ⟨⟨x'⟩, z⟩ ⟨hx', hz⟩
      cases hx'
      exact hz
  let curA : SpaceA → C(ArensFort, Bool) := fun x =>
    ⟨fun y => gA (x, y),
      hgA.comp ((continuous_const : Continuous fun _ : ArensFort => x).prodMk continuous_id)⟩
  have hcur : @Continuous SpaceA C(ArensFort, Bool) _ t curA := hsplit SpaceA gA hgA
  have hpreO : IsOpen (curA ⁻¹' O) := hcur.isOpen_preimage O hO
  have htop : SpaceA.mk none ∈ curA ⁻¹' O := by
    have heq : curA ⟨none⟩ = constTrue := by ext y; rfl
    rw [mem_preimage, heq]
    exact hf1
  have hfin := hpreO htop
  obtain ⟨m, hm⟩ := (Set.infinite_univ.sdiff hfin).nonempty
  have hmMem : SpaceA.mk (some m) ∈ curA ⁻¹' O := by
    by_contra hnot
    exact hm.2 hnot
  have heqm : curA ⟨some m⟩ = h m := by ext y; rfl
  rw [mem_preimage, heqm] at hmMem
  exact hF m hmMem

/-- Helper space `X_B(F) = Option {E : Finset ℕ // Disjoint E F}`. -/
private structure SpaceB (F : Finset ℕ) where
  val : Option {E : Finset ℕ // Disjoint E F}

private instance (F : Finset ℕ) : TopologicalSpace (SpaceB F) where
  IsOpen W := SpaceB.mk none ∈ W →
    ∃ E₀ : {E : Finset ℕ // Disjoint E F}, ∀ E : {E : Finset ℕ // Disjoint E F},
      E₀.val ⊆ E.val → SpaceB.mk (some E) ∈ W
  isOpen_univ := fun _ => ⟨⟨∅, Finset.disjoint_empty_left F⟩, fun _ _ => trivial⟩
  isOpen_inter U V hU hV h := by
    classical
    obtain ⟨E₁, hE₁⟩ := hU h.1
    obtain ⟨E₂, hE₂⟩ := hV h.2
    refine ⟨⟨E₁.val ∪ E₂.val, Finset.disjoint_union_left.mpr ⟨E₁.property, E₂.property⟩⟩,
      fun E hsub => ?_⟩
    exact ⟨hE₁ E (Finset.subset_union_left.trans hsub),
      hE₂ E (Finset.subset_union_right.trans hsub)⟩
  isOpen_sUnion S hS h := by
    rcases h with ⟨U, hUS, hnone⟩
    obtain ⟨E₀, hE₀⟩ := hS U hUS hnone
    exact ⟨E₀, fun E hsub => ⟨U, hUS, hE₀ E hsub⟩⟩

private lemma stepB {t : TopologicalSpace C(ArensFort, Bool)} (hsplit : IsSplitting t)
    {O : Set C(ArensFort, Bool)} (hO : @IsOpen C(ArensFort, Bool) t O)
    {m₀ : ℕ} (F : Finset ℕ)
    (hfF : clopenInd (complColFinset m₀ F) (isClopen_complColFinset m₀ F) ∈ O) :
    ∃ E : Finset ℕ, Disjoint E F ∧
      clopenInd (colVUnion m₀ E) (isClopen_colVUnion m₀ E) ∈ O := by
  let fF : C(ArensFort, Bool) := clopenInd (complColFinset m₀ F) (isClopen_complColFinset m₀ F)
  let gB : SpaceB F × ArensFort → Bool := fun p =>
    match p.1.val with
    | none => fF p.2
    | some E => clopenInd (colVUnion m₀ E.val) (isClopen_colVUnion m₀ E.val) p.2
  have hgB : Continuous gB := by
    rw [continuous_iff_continuousAt]
    rintro ⟨⟨x⟩, y⟩
    cases x with
    | none =>
      by_cases hy : y ∈ colV m₀
      · refine continuousAt_of_eq_on_open (isOpen_univ.prod (isClopen_colV m₀).isOpen)
          ⟨trivial, hy⟩ true ?_
        rintro ⟨⟨x'⟩, z⟩ ⟨_, hz⟩
        cases x' with
        | none =>
          change fF z = true
          rw [clopenInd_eq_true_iff]
          exact fun n _ => hz n
        | some E =>
          change clopenInd (colVUnion m₀ E.val) _ z = true
          rw [clopenInd_eq_true_iff]
          exact Or.inl hz
      · simp only [colV, mem_ofPred_eq, not_forall, not_not] at hy
        rcases hy with ⟨n, rfl⟩
        by_cases hnF : n ∈ F
        · refine continuousAt_of_eq_on_open
            (isOpen_univ.prod (isClopen_singleton_pt m₀ n).isOpen) ⟨trivial, rfl⟩ false ?_
          rintro ⟨⟨x'⟩, z⟩ ⟨_, rfl⟩
          cases x' with
          | none =>
            change fF (ArensFort.pt m₀ n) = false
            rw [clopenInd_eq_false_iff]
            intro hmem
            exact hmem n hnF rfl
          | some E =>
            change clopenInd (colVUnion m₀ E.val) _ (ArensFort.pt m₀ n) = false
            rw [clopenInd_eq_false_iff]
            rintro (hV | ⟨k, hkE, hEq⟩)
            · exact hV n rfl
            · cases hEq
              exact Finset.disjoint_left.mp E.property hkE hnF
        · let W : Set (SpaceB F) :=
            {s : SpaceB F | match s.val with | none => True | some E => n ∈ E.val}
          have hW : IsOpen W := fun _ =>
            ⟨⟨{n}, Finset.disjoint_singleton_left.mpr hnF⟩, fun E hsub => hsub (by simp)⟩
          refine continuousAt_of_eq_on_open (hW.prod (isClopen_singleton_pt m₀ n).isOpen)
            ⟨trivial, rfl⟩ true ?_
          rintro ⟨⟨x'⟩, z⟩ ⟨hx', rfl⟩
          cases x' with
          | none =>
            change fF (ArensFort.pt m₀ n) = true
            rw [clopenInd_eq_true_iff]
            intro k hkF hEq
            cases hEq
            exact hnF hkF
          | some E =>
            change clopenInd (colVUnion m₀ E.val) _ (ArensFort.pt m₀ n) = true
            rw [clopenInd_eq_true_iff]
            exact Or.inr ⟨n, hx', rfl⟩
    | some E =>
      let fE := clopenInd (colVUnion m₀ E.val) (isClopen_colVUnion m₀ E.val)
      have hsing : IsOpen ({SpaceB.mk (some E)} : Set (SpaceB F)) := fun h => by simp at h
      have hpre : IsOpen (fE ⁻¹' {fE y}) := fE.continuous.isOpen_preimage _ (isOpen_discrete _)
      refine continuousAt_of_eq_on_open (hsing.prod hpre) ⟨rfl, rfl⟩ (fE y) ?_
      rintro ⟨⟨x'⟩, z⟩ ⟨hx', hz⟩
      cases hx'
      exact hz
  let curB : SpaceB F → C(ArensFort, Bool) := fun x =>
    ⟨fun y => gB (x, y),
      hgB.comp ((continuous_const : Continuous fun _ : ArensFort => x).prodMk continuous_id)⟩
  have hcur : @Continuous (SpaceB F) C(ArensFort, Bool) _ t curB := hsplit (SpaceB F) gB hgB
  have hpreO : IsOpen (curB ⁻¹' O) := hcur.isOpen_preimage O hO
  have htop : SpaceB.mk none ∈ curB ⁻¹' O := by
    have heq : curB ⟨none⟩ = fF := by ext y; rfl
    rw [mem_preimage, heq]
    exact hfF
  obtain ⟨E₀, hE₀⟩ := hpreO htop
  have hmem := hE₀ E₀ (Finset.Subset.refl _)
  have heqE : curB ⟨some E₀⟩ =
      clopenInd (colVUnion m₀ E₀.val) (isClopen_colVUnion m₀ E₀.val) := by
    ext y; rfl
  rw [mem_preimage, heqE] at hmem
  exact ⟨E₀.val, E₀.property, hmem⟩

/-- Helper space `X_C = Option (Finset ℕ)`. -/
private structure SpaceC where
  val : Option (Finset ℕ)

private instance : TopologicalSpace SpaceC where
  IsOpen W := SpaceC.mk none ∈ W →
    ∃ F₀ : Finset ℕ, ∀ F : Finset ℕ, F₀ ⊆ F → SpaceC.mk (some F) ∈ W
  isOpen_univ := fun _ => ⟨∅, fun _ _ => trivial⟩
  isOpen_inter U V hU hV h := by
    classical
    obtain ⟨F₁, hF₁⟩ := hU h.1
    obtain ⟨F₂, hF₂⟩ := hV h.2
    exact ⟨F₁ ∪ F₂, fun F hsub =>
      ⟨hF₁ F (Finset.subset_union_left.trans hsub),
       hF₂ F (Finset.subset_union_right.trans hsub)⟩⟩
  isOpen_sUnion S hS h := by
    rcases h with ⟨U, hUS, hnone⟩
    obtain ⟨F₀, hF₀⟩ := hS U hUS hnone
    exact ⟨F₀, fun F hsub => ⟨U, hUS, hF₀ F hsub⟩⟩

/-- Unified theorem: no splitting topology on `C(ArensFort, Bool)` containing `openGH` is
regular. -/
theorem not_regular_of_isSplitting_of_isOpen_openGH
    (t : TopologicalSpace C(ArensFort, Bool))
    (hsplit : IsSplitting t) (hGH : @IsOpen C(ArensFort, Bool) t openGH) :
    ¬ @RegularSpace C(ArensFort, Bool) t := by
  intro hReg
  let _ : TopologicalSpace C(ArensFort, Bool) := t
  obtain ⟨C, ⟨hCmem, hCclosed⟩, hCsub⟩ :=
    (closed_nhds_basis constTrue).mem_iff.mp (hGH.mem_nhds constTrue_mem_openGH)
  let O : Set C(ArensFort, Bool) := interior C
  have hO_open : IsOpen O := isOpen_interior
  have hf1O : constTrue ∈ O := mem_interior_iff_mem_nhds.mpr hCmem
  have hclO : closure O ⊆ openGH :=
    (closure_minimal interior_subset hCclosed).trans hCsub
  obtain ⟨m₀, hm₀⟩ := stepA hsplit hO_open hf1O
  have hB : ∀ F : Finset ℕ, ∃ E : Finset ℕ, Disjoint E F ∧
      clopenInd (colVUnion m₀ E) (isClopen_colVUnion m₀ E) ∈ O :=
    fun F => stepB hsplit hO_open F (hm₀ F)
  choose E hE_disj hE_mem using hB
  let fStar : C(ArensFort, Bool) := clopenInd (colV m₀) (isClopen_colV m₀)
  let gC : SpaceC × ArensFort → Bool := fun p =>
    match p.1.val with
    | none => fStar p.2
    | some F => clopenInd (colVUnion m₀ (E F)) (isClopen_colVUnion m₀ (E F)) p.2
  have hgC : Continuous gC := by
    rw [continuous_iff_continuousAt]
    rintro ⟨⟨x⟩, y⟩
    cases x with
    | none =>
      by_cases hy : y ∈ colV m₀
      · refine continuousAt_of_eq_on_open (isOpen_univ.prod (isClopen_colV m₀).isOpen)
          ⟨trivial, hy⟩ true ?_
        rintro ⟨⟨x'⟩, z⟩ ⟨_, hz⟩
        cases x' with
        | none =>
          change fStar z = true
          rw [clopenInd_eq_true_iff]
          exact hz
        | some F =>
          change clopenInd (colVUnion m₀ (E F)) _ z = true
          rw [clopenInd_eq_true_iff]
          exact Or.inl hz
      · simp only [colV, mem_ofPred_eq, not_forall, not_not] at hy
        rcases hy with ⟨n, rfl⟩
        let W : Set SpaceC := {s : SpaceC | match s.val with | none => True | some F => n ∈ F}
        have hW : IsOpen W := fun _ => ⟨{n}, fun F hsub => hsub (by simp)⟩
        refine continuousAt_of_eq_on_open (hW.prod (isClopen_singleton_pt m₀ n).isOpen)
          ⟨trivial, rfl⟩ false ?_
        rintro ⟨⟨x'⟩, z⟩ ⟨hx', rfl⟩
        cases x' with
        | none =>
          change fStar (ArensFort.pt m₀ n) = false
          rw [clopenInd_eq_false_iff]
          intro hV
          exact hV n rfl
        | some F =>
          change clopenInd (colVUnion m₀ (E F)) _ (ArensFort.pt m₀ n) = false
          rw [clopenInd_eq_false_iff]
          rintro (hV | ⟨k, hkE, hEq⟩)
          · exact hV n rfl
          · cases hEq
            exact Finset.disjoint_left.mp (hE_disj F) hkE hx'
    | some F =>
      let fEF := clopenInd (colVUnion m₀ (E F)) (isClopen_colVUnion m₀ (E F))
      have hsing : IsOpen ({SpaceC.mk (some F)} : Set SpaceC) := fun h => by simp at h
      have hpre : IsOpen (fEF ⁻¹' {fEF y}) := fEF.continuous.isOpen_preimage _ (isOpen_discrete _)
      refine continuousAt_of_eq_on_open (hsing.prod hpre) ⟨rfl, rfl⟩ (fEF y) ?_
      rintro ⟨⟨x'⟩, z⟩ ⟨hx', hz⟩
      cases hx'
      exact hz
  let curC : SpaceC → C(ArensFort, Bool) := fun x =>
    ⟨fun y => gC (x, y),
      hgC.comp ((continuous_const : Continuous fun _ : ArensFort => x).prodMk continuous_id)⟩
  have hcur : @Continuous SpaceC C(ArensFort, Bool) _ t curC := hsplit SpaceC gC hgC
  have hfStar_cl : fStar ∈ @closure C(ArensFort, Bool) t O := by
    rw [@mem_closure_iff C(ArensFort, Bool) t]
    intro Q hQ hfStarQ
    have hpreQ : IsOpen (curC ⁻¹' Q) := hcur.isOpen_preimage Q hQ
    have htop : SpaceC.mk none ∈ curC ⁻¹' Q := by
      have heq : curC ⟨none⟩ = fStar := by ext y; rfl
      rw [mem_preimage, heq]
      exact hfStarQ
    obtain ⟨F₀, hF₀⟩ := hpreQ htop
    have hmem := hF₀ F₀ (Finset.Subset.refl _)
    have heqF : curC ⟨some F₀⟩ =
        clopenInd (colVUnion m₀ (E F₀)) (isClopen_colVUnion m₀ (E F₀)) := by
      ext y; rfl
    rw [mem_preimage, heqF] at hmem
    exact ⟨_, hmem, hE_mem F₀⟩
  have hfStar_GH : fStar ∈ openGH := hclO hfStar_cl
  obtain ⟨n, hn⟩ := hfStar_GH.2.2 m₀
  simp only [mem_ofPred_eq, mem_singleton_iff, fStar, clopenInd_eq_true_iff] at hn
  exact hn n rfl

/-- The standard Isbell topology on `C(ArensFort, Bool)`. -/
abbrev isbellTop : TopologicalSpace C(ArensFort, Bool) :=
  TopologicalSpace.generateFrom
    {S : Set C(ArensFort, Bool) | ∃ (H : Set (Set ArensFort)) (W : Set Bool),
      (∀ U ∈ H, IsOpen U) ∧
      (∀ U ∈ H, ∀ V : Set ArensFort, IsOpen V → U ⊆ V → V ∈ H) ∧
      (∀ 𝒰 : Set (Set ArensFort), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 ∈ H →
        ∃ ℱ : Finset (Set ArensFort),
          (↑ℱ : Set (Set ArensFort)) ⊆ 𝒰 ∧ ⋃₀ (↑ℱ : Set (Set ArensFort)) ∈ H) ∧
      IsOpen W ∧ S = {f : C(ArensFort, Bool) | {y : ArensFort | f y ∈ W} ∈ H}}

lemma isOpen_openGH_isbellTop : @IsOpen C(ArensFort, Bool) isbellTop openGH :=
  TopologicalSpace.isOpen_generateFrom_of_mem
    ⟨scottH, {true}, scottH_isOpen, scottH_upward, scottH_cover_compact, isOpen_discrete _, rfl⟩

lemma isSplitting_isbellTop : IsSplitting isbellTop := by
  classical
  intro X _ g hg
  rw [continuous_generateFrom_iff]
  rintro S ⟨H, W, hHopen, hHup, hHcomp, hW, rfl⟩
  rw [isOpen_iff_forall_mem_open]
  intro x₀ hx₀
  let U₀ : Set ArensFort := {y : ArensFort | g (x₀, y) ∈ W}
  have hU₀ : U₀ ∈ H := hx₀
  have hnbhd : ∀ y : U₀, ∃ A : Set X, ∃ B : Set ArensFort,
      IsOpen A ∧ x₀ ∈ A ∧ IsOpen B ∧ y.val ∈ B ∧ ∀ a ∈ A, ∀ b ∈ B, g (a, b) ∈ W := by
    intro y
    have hmem : (x₀, y.val) ∈ g ⁻¹' W := y.property
    obtain ⟨A, B, hAo, hBo, hxA, hyB, hAB⟩ :=
      isOpen_prod_iff.mp (hg.isOpen_preimage W hW) x₀ y.val hmem
    exact ⟨A, B, hAo, hxA, hBo, hyB, fun a ha b hb => hAB ⟨ha, hb⟩⟩
  choose A B hAo hxA hBo hyB hAB using hnbhd
  let 𝒰 : Set (Set ArensFort) := range B
  have h𝒰open : ∀ U ∈ 𝒰, IsOpen U := by
    rintro _ ⟨y, rfl⟩; exact hBo y
  have hU₀eq : ⋃₀ 𝒰 = U₀ := by
    ext y
    constructor
    · rintro ⟨_, ⟨y', rfl⟩, hyB'⟩
      exact hAB y' x₀ (hxA y') y hyB'
    · intro hy
      exact ⟨B ⟨y, hy⟩, ⟨⟨y, hy⟩, rfl⟩, hyB ⟨y, hy⟩⟩
  obtain ⟨ℱ, hℱsub, hℱH⟩ := hHcomp 𝒰 h𝒰open (hU₀eq.symm ▸ hU₀)
  have hpick : ∀ U : ℱ, ∃ y : U₀, B y = U.val := fun U => hℱsub U.property
  choose yOf hyOf using hpick
  let Aint : Set X := ⋂ U : ℱ, A (yOf U)
  refine ⟨Aint, ?_, isOpen_iInter_of_finite (fun U => hAo (yOf U)),
    mem_iInter.mpr (fun U => hxA (yOf U))⟩
  intro x hx
  have hsub : ⋃₀ (↑ℱ : Set (Set ArensFort)) ⊆ {y : ArensFort | g (x, y) ∈ W} := by
    rintro y ⟨U, hUmem, hyU⟩
    have hxA' : x ∈ A (yOf ⟨U, hUmem⟩) := mem_iInter.mp hx ⟨U, hUmem⟩
    have hyB' : y ∈ B (yOf ⟨U, hUmem⟩) := by rwa [hyOf ⟨U, hUmem⟩]
    exact hAB (yOf ⟨U, hUmem⟩) x hxA' y hyB'
  have hUxOpen : IsOpen {y : ArensFort | g (x, y) ∈ W} :=
    (hg.comp ((continuous_const : Continuous fun _ : ArensFort => x).prodMk
      continuous_id)).isOpen_preimage W hW
  exact hHup _ hℱH _ hUxOpen hsub

/-- The greatest splitting topology on `C(ArensFort, Bool)`. -/
abbrev greatestSplittingTop : TopologicalSpace C(ArensFort, Bool) :=
  sInf {t : TopologicalSpace C(ArensFort, Bool) | IsSplitting t}

lemma isSplitting_greatestSplittingTop : IsSplitting greatestSplittingTop := by
  intro X _ g hg
  rw [continuous_sInf_rng]
  intro t ht
  exact ht X g hg

lemma isOpen_openGH_greatestSplittingTop :
    @IsOpen C(ArensFort, Bool) greatestSplittingTop openGH := by
  have hle : greatestSplittingTop ≤ isbellTop := sInf_le isSplitting_isbellTop
  exact hle openGH isOpen_openGH_isbellTop

/-- Disproof of `CpTheoryAndFunctionSpaces.GreatestSplittingTopologyRegular` (TBE-OP-3110). -/
theorem disproved : ¬ GreatestSplittingTopologyRegular := by
  intro h
  exact not_regular_of_isSplitting_of_isOpen_openGH greatestSplittingTop
    isSplitting_greatestSplittingTop isOpen_openGH_greatestSplittingTop
    (h ArensFort Bool inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp3110
