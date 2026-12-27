/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Mixed
import TopologyByExample.Forcing.CanjarIteration.Definable
public import TopologyByExample.Forcing.Iteration.Iterand.SmallNames
public import TopologyByExample.Forcing.PartitionTight.Uniform
public import TopologyByExample.Forcing.RandomGuess.Catching
public import TopologyByExample.Forcing.RandomGuess.CodeStep
public import TopologyByExample.Forcing.RandomGuess.PureArith
public import TopologyByExample.Forcing.RandomGuess.Tree

/-!
# The posets which code sets of ordinals

Let `V` be a ground model with a sequence of stages, and let `W` be a larger model. For each set `Y`
of countable ordinals of `V` in `W`, the trees which code `Y` relative to the points of the stages
form a poset in `W`, if `W` has the catching property. Otherwise we use the poset whose only
condition is the full tree. The order is given by one formula with parameters in `V`, so these
posets can be used as iterands.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet BoundedQSet Encodable
open scoped ENNReal

/-! ### Codes of trees -/

/-- The set which codes the set `T` of finite sequences of strings. -/
def codeT (T : Set Seq) : ZFSet.{u} := natSet {n | ∃ s ∈ T, encode s = n}

@[simp] theorem mem_codeT {T : Set Seq} {s : Seq} : zfNat.{u} (encode s) ∈ codeT T ↔ s ∈ T := by
  rw [codeT, zfNat_mem_natSet]
  exact ⟨fun ⟨_, h, he⟩ ↦ encode_injective he ▸ h, fun h ↦ ⟨s, h, rfl⟩⟩

/-- The members of a code are codes of the members of the set. -/
theorem exists_of_mem_codeT {T : Set Seq} {x : ZFSet.{u}} (h : x ∈ codeT T) :
    ∃ s ∈ T, x = zfNat (encode s) := by
  rw [codeT] at h
  obtain ⟨-, n, ⟨s, hs, rfl⟩, rfl⟩ := ZFSet.mem_sep.mp h
  exact ⟨s, hs, rfl⟩

/-- Inclusion of codes is inclusion of the sets. -/
@[simp] theorem codeT_subset {T T' : Set Seq} : codeT.{u} T ⊆ codeT T' ↔ T ⊆ T' := by
  constructor
  · exact fun h s hs ↦ mem_codeT.mp (h (mem_codeT.mpr hs))
  · intro h x hx
    obtain ⟨s, hs, rfl⟩ := exists_of_mem_codeT hx
    exact mem_codeT.mpr (h hs)

/-- Different sets have different codes. -/
theorem codeT_injective : Function.Injective codeT.{u} := fun _ _ h ↦
  (codeT_subset.mp h.subset).antisymm (codeT_subset.mp h.symm.subset)

/-- The tree of all sequences whose terms have the required length. -/
def fullTree : Set Seq := {s | ∀ (i : ℕ) (v : Str), s[i]? = some v → v.length = len i}

/-- Conditions are subtrees of the full tree. -/
theorem IsCond.subset_full {𝒱 : Set (Set ℕ)} {ι : Type*} {x : ι → ℕ → Bool} {Y : Set ι}
    {T : Set Seq} (h : IsCond 𝒱 x Y T) : T ⊆ fullTree := by
  intro s
  induction s using List.reverseRecOn with
  | nil => simp [fullTree]
  | append_singleton s v ih =>
    intro hs i w hw
    obtain ⟨h1, h2⟩ := h.tree s v hs
    rcases lt_trichotomy i s.length with hi | rfl | hi
    · exact ih h1 i w (by rwa [List.getElem?_append_left hi] at hw)
    · have : v = w := by simpa using hw
      exact this ▸ h2
    · rw [List.getElem?_eq_none (by simp; omega)] at hw
      cases hw

/-! ### Arithmetical parts of the definition -/

theorem dec_code (T : Set Seq) : treeOf {n | ∃ s ∈ T, encode s = n} = T := by
  ext s
  exact ⟨fun ⟨_, h, he⟩ ↦ encode_injective he ▸ h, fun h ↦ ⟨s, h, rfl⟩⟩

private theorem par_big : PAr.{u} fun G _ (s : Seq) ↦ Big (treeOf G) s := by
  simp only [Big, treeOf, Set.mem_ofPred_eq]
  parith

private theorem par_pre (k : ℕ) : PAr.{u} fun _ U (c : Str) ↦ Pre (row U k) c := by
  simp only [Pre, row, Set.mem_ofPred_eq]
  parith [Primrec₂.natPair]

/-- The part of the definition which only concerns the tree. -/
private def Core (G : Set ℕ) : Prop := (∀ n : ℕ, n ∈ G → ∃ s : Seq, encode s = n) ∧
  encode ([] : Seq) ∈ G ∧ (∀ (s : Seq) (v : Str), encode (s ++ [v]) ∈ G →
    encode s ∈ G ∧ v.length = len s.length) ∧
  ∀ s : Seq, encode s ∈ G → ∃ t : Seq, encode t ∈ G ∧ s <+: t ∧ Big (treeOf G) t

private theorem par_core : PAr.{u} fun G _ (_ : ℕ) ↦ Core G := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Seq → Prop, PAr.{u} Q ∧
    ∀ G U s, Big (treeOf G) s ↔ Q G U s := ⟨_, par_big, fun _ _ _ ↦ Iff.rfl⟩
  refine PAr.of_iff (R := fun G U (_ : ℕ) ↦ (∀ n : ℕ, n ∈ G → ∃ s : Seq, encode s = n) ∧
    encode ([] : Seq) ∈ G ∧ (∀ (s : Seq) (v : Str), encode (s ++ [v]) ∈ G →
      encode s ∈ G ∧ v.length = len s.length) ∧
    ∀ s : Seq, encode s ∈ G → ∃ t : Seq, encode t ∈ G ∧ s <+: t ∧ Q G U t) ?_
      fun G U _ ↦ by simp only [Core, h G U]
  parith [hQ, primrec_len]

private theorem par_small' : PAr.{u} fun G U (_ : ℕ) ↦ weight (strings U) ≠ ∞ ∧
    ∃ n, Within (treeOf G) (strings U) n := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Seq → Prop, PAr.{u} Q ∧
    ∀ G U s, Big (treeOf G) s ↔ Q G U s := ⟨_, par_big, fun _ _ _ ↦ Iff.rfl⟩
  have h1 : PAr.{u} fun _ U (p : ℕ × Str) ↦ p.2 ∈ strings U := by
    simp only [strings, Set.mem_ofPred_eq]
    parith
  refine (par_small (F := fun _ U _ ↦ strings U) h1).and ?_
  refine PAr.of_iff (R := fun G U (_ : ℕ) ↦ ∃ n : ℕ, ∀ s : Seq, encode s ∈ G → n ≤ s.length →
    ∀ v : Str, (¬ Q G U s → encode (s ++ [v]) ∈ G → encode v ∈ U) ∧
      (Q G U s → v.length = len s.length → ¬ encode (s ++ [v]) ∈ G → encode v ∈ U)) ?_
    fun G U _ ↦ by
      simp only [← h]
      rfl
  parith [hQ, primrec_len]

theorem lab_iff {U : Set ℕ} {v : Str} {j : ℕ} :
    v = lab (ptX U) j ↔ Pre (row U 2) v ∧ v.length = len j := by
  rw [pre_iff]
  constructor
  · rintro rfl
    rw [length_lab]
    exact ⟨rfl, rfl⟩
  · rintro ⟨h, h'⟩
    rw [h, h']
    rfl

private theorem par_off : PAr.{u} fun G U (_ : ℕ) ↦ ∃ n : ℕ, ∀ s ∈ treeOf G, n ≤ s.length →
    ¬ Big (treeOf G) s → s ++ [lab (ptX U) s.length] ∉ treeOf G := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Seq → Prop, PAr.{u} Q ∧
    ∀ G U s, Big (treeOf G) s ↔ Q G U s := ⟨_, par_big, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Q', hQ', h'⟩ : ∃ Q : Set ℕ → Set ℕ → Str → Prop, PAr.{u} Q ∧
    ∀ G U s, Pre (row U 2) s ↔ Q G U s := ⟨_, par_pre 2, fun _ _ _ ↦ Iff.rfl⟩
  refine PAr.of_iff (R := fun G U (_ : ℕ) ↦ ∃ n : ℕ, ∀ s : Seq, encode s ∈ G → n ≤ s.length →
    ¬ Q G U s → ∀ v : Str, Q' G U v ∧ v.length = len s.length → ¬ encode (s ++ [v]) ∈ G) ?_
    fun G U _ ↦ by
      simp only [← h, ← h' G U, ← lab_iff, forall_eq]
      rfl
  parith [hQ, hQ', primrec_len]

private theorem par_on : PAr.{u} fun G U (_ : ℕ) ↦ ∃ n : ℕ, ∀ s ∈ treeOf G, n ≤ s.length →
    Big (treeOf G) s → s ++ [lab (ptX U) s.length] ∈ treeOf G := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Seq → Prop, PAr.{u} Q ∧
    ∀ G U s, Big (treeOf G) s ↔ Q G U s := ⟨_, par_big, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Q', hQ', h'⟩ : ∃ Q : Set ℕ → Set ℕ → Str → Prop, PAr.{u} Q ∧
    ∀ G U s, Pre (row U 2) s ↔ Q G U s := ⟨_, par_pre 2, fun _ _ _ ↦ Iff.rfl⟩
  refine PAr.of_iff (R := fun G U (_ : ℕ) ↦ ∃ n : ℕ, ∀ s : Seq, encode s ∈ G → n ≤ s.length →
    Q G U s → ∀ v : Str, Q' G U v ∧ v.length = len s.length → encode (s ++ [v]) ∈ G) ?_
    fun G U _ ↦ by
      simp only [← h, ← h' G U, ← lab_iff, forall_eq]
      rfl
  parith [hQ, hQ', primrec_len]

private theorem par_row : PAr.{u} fun G S (p : ℕ × ℕ) ↦ S = row (row G p.1) p.2 := by
  refine PAr.of_iff (R := fun G S (p : ℕ × ℕ) ↦ ∀ m : ℕ, m ∈ S ↔
    Nat.pair p.1 (Nat.pair p.2 m) ∈ G) ?_ fun G S p ↦
      (Set.ext_iff (a := S) (b := row (row G p.1) p.2)).symm
  parith [Primrec₂.natPair]

/-- The arithmetical part of the catching property. -/
private def Caught (G U : Set ℕ) (e : ℕ) : Prop :=
  (∀ n c, weight (valueAt (row (row G e) n) c) ≤ 2⁻¹ ^ n) →
    ∀ k : ℕ, ∃ n ≥ k, value (row (row G e) n) (ptY U) ⊆ setS U

private theorem par_caught : PAr.{u} Caught := by
  have h1 : PAr.{u} fun G _ (p : ((ℕ × ℕ) × Str) × Str) ↦
      p.2 ∈ valueAt (row (row G p.1.1.1) p.1.1.2) p.1.2 := by
    simp only [valueAt, row, Set.mem_ofPred_eq]
    parith [Primrec₂.natPair]
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → ((ℕ × ℕ) × Str) × ℕ → Prop, PAr.{u} Q ∧
    ∀ G U e n c m, Le (valueAt (row (row G e) n) c) m ↔ Q G U (((e, n), c), m) :=
      ⟨_, par_le (F := fun G _ (q : (ℕ × ℕ) × Str) ↦ valueAt (row (row G q.1.1) q.1.2) q.2) h1,
        fun _ _ _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Q', hQ', h'⟩ : ∃ Q : Set ℕ → Set ℕ → Str → Prop, PAr.{u} Q ∧
    ∀ G U s, Pre (row U 0) s ↔ Q G U s := ⟨_, par_pre 0, fun _ _ _ ↦ Iff.rfl⟩
  refine PAr.of_iff (R := fun G U (e : ℕ) ↦ (∀ (n : ℕ) (c : Str), Q G U (((e, n), c), n)) →
    ∀ k : ℕ, ∃ n : ℕ, k ≤ n ∧ ∀ s : Str, (∃ c : Str, Q' G U c ∧
      Nat.pair e (Nat.pair n (encode (c, s))) ∈ G) → Nat.pair 1 (encode s) ∈ U) ?_
    fun G U e ↦ by
      simp only [Caught, ← h, ← h' G U, le_iff]
      refine imp_congr_right fun _ ↦ forall_congr' fun k ↦ exists_congr fun n ↦
        and_congr_right fun _ ↦ forall_congr' fun s ↦ imp_congr ?_ Iff.rfl
      rw [ptY, mem_value]
      rfl
  parith [hQ, hQ', Primrec₂.natPair]

/-! ### The conditions -/

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r Y p q : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ}

/-- The points of the stages, indexed by the countable ordinals of the ground model. -/
def points (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ)
    (l : {l // l ∈ aleph1In V}) : ℕ → Bool := ptX (U l.val)

/-- The trees which code the set `Y` of countable ordinals of the ground model. -/
abbrev IsCode (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) (Y : ZFSet.{u})
    (T : Set Seq) : Prop := IsCond (reals V) (points V U) {l | l.val ∈ Y} T

/-- The set of conditions: the full tree and, if `W` has the catching property, the codes in `W` of
the trees which code `Y`. -/
def conds (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W] (U : ZFSet.{u} → Set ℕ)
    (Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ p = codeT fullTree ∨ Catching V W U ∧ ∃ T, p = codeT T ∧ IsCode V U Y T)
    (powersetIn W ZFSet.omega)

private def tup (a b c d e f : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => a
  | 1 => b
  | 2 => c
  | 3 => d
  | 4 => e
  | _ => f

private theorem pure_tup {F : (ℕ → ZFSet.{u}) → Prop} (hF : PureDelta0 F) (a b c d e f : ℕ) :
    PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦ F (tup (ρ a) (ρ b) (ρ c) (ρ d) (ρ e) (ρ f))) := by
  refine (hF.reindex fun | 0 => a | 1 => b | 2 => c | 3 => d | 4 => e | _ => f).toPureFormula.of_iff
    fun _ _ ρ _ ↦ ?_
  refine iff_of_eq (congrArg F (funext fun i ↦ ?_))
  rcases i with _ | _ | _ | _ | _ | i <;> rfl

/-- The trees, given by a formula. The variables are `p`, `Y`, the full tree, `primSet`, `ω`, the
set of indices, the sequence of the stages and the power set of `ω` in the ground model. -/
private def CondOn (F₁ F₂ F₃ F₄ : (ℕ → ZFSet.{u}) → Prop) (W : Set ZFSet.{u})
    (ρ : ℕ → ZFSet.{u}) : Prop :=
  ρ 0 ⊆ ρ 4 ∧ F₁ (tup (ρ 0) (ρ 0) (ρ 0) (ρ 3) (ρ 4) (ρ 0)) ∧
    (∃ s ∈ ρ 7, F₂ (tup (ρ 0) (ρ 0) s (ρ 3) (ρ 4) (ρ 0))) ∧
    ∀ l ∈ ρ 5, ∃ u ∈ W, ZFSet.pair l u ∈ ρ 6 ∧
      (¬ l ∈ ρ 1 → F₃ (tup (ρ 0) (ρ 0) u (ρ 3) (ρ 4) (ρ 0))) ∧
      (l ∈ ρ 1 → F₄ (tup (ρ 0) (ρ 0) u (ρ 3) (ρ 4) (ρ 0)))

/-- The catching property, given by a formula in the same variables. -/
private def CatchOn (A C : (ℕ → ZFSet.{u}) → Prop) (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∀ B ∈ W, (∀ x ∈ W, x ∈ B ↔ x ⊆ ρ 4) → ∀ t ∈ W, ZFSet.IsFunc (ρ 5) B t → ∀ ξ₀ ∈ ρ 5, ∃ δ ∈ ρ 5,
    ξ₀ ∈ δ ∧ ∀ ξ ∈ δ, ∀ g ∈ W, ZFSet.pair ξ g ∈ t → ∀ e ∈ ρ 4,
      (∀ n ∈ ρ 4, ∃ w ∈ ρ 7, A (tup e g w (ρ 3) (ρ 4) n)) →
        ∃ u ∈ W, ZFSet.pair δ u ∈ ρ 6 ∧ C (tup e g u (ρ 3) (ρ 4) e)

open CanjarIteration in
private theorem pure_memOn {F₁ F₂ F₃ F₄ A C : (ℕ → ZFSet.{u}) → Prop} (h₁ : PureDelta0 F₁)
    (h₂ : PureDelta0 F₂) (h₃ : PureDelta0 F₃) (h₄ : PureDelta0 F₄) (hA : PureDelta0 A)
    (hC : PureDelta0 C) :
    PureFormula fun W ρ ↦ ρ 0 = ρ 2 ∨ CatchOn A C W ρ ∧ CondOn F₁ F₂ F₃ F₄ W ρ := by
  unfold CatchOn CondOn
  repeat' first
    | with_reducible exact pure_tup h₁ _ _ _ _ _ _
    | with_reducible exact pure_tup h₂ _ _ _ _ _ _
    | with_reducible exact pure_tup h₃ _ _ _ _ _ _
    | with_reducible exact pure_tup h₄ _ _ _ _ _ _
    | with_reducible exact pure_tup hA _ _ _ _ _ _
    | with_reducible exact pure_tup hC _ _ _ _ _ _
    | with_reducible exact (PureDelta0.isFunc _ _ _).toPureFormula
    | with_reducible refine pure_ex ?_
    | with_reducible refine pure_all ?_
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.or ?_ ?_
    | with_reducible refine PureFormula.not ?_
    | with_reducible refine PureFormula.iff ?_ ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.eq _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula

/-- The variables of the formula have the intended values. -/
structure Vars (V : Set ZFSet.{u}) [TransitiveModel V] (r Y : ZFSet.{u})
    (ρ : ℕ → ZFSet.{u}) : Prop where
  set : ρ 1 = Y
  full : ρ 2 = codeT fullTree
  prim : ρ 3 = primSet
  omega : ρ 4 = ZFSet.omega
  index : ρ 5 = aleph1In V
  stages : ρ 6 = r
  real : ρ 7 = powersetIn V ZFSet.omega

private theorem isCode_iff {G : Set ℕ} : (∃ T, natSet.{u} G = codeT T ∧ IsCode V U Y T) ↔
    Core G ∧ (∃ S ∈ reals V, weight (strings S) ≠ ∞ ∧ ∃ n, Within (treeOf G) (strings S) n) ∧
      ∀ l ∈ aleph1In V, (l ∉ Y → ∃ n : ℕ, ∀ s ∈ treeOf G, n ≤ s.length → ¬ Big (treeOf G) s →
        s ++ [lab (ptX (U l)) s.length] ∉ treeOf G) ∧
      (l ∈ Y → ∃ n : ℕ, ∀ s ∈ treeOf G, n ≤ s.length → Big (treeOf G) s →
        s ++ [lab (ptX (U l)) s.length] ∈ treeOf G) := by
  have hA := arithClosed_reals (V := V)
  constructor
  · rintro ⟨T, hT, h⟩
    obtain rfl := natSet_injective hT
    rw [dec_code]
    refine ⟨⟨fun n ⟨s, _, h⟩ ↦ ⟨s, h⟩, ⟨_, h.root, rfl⟩, fun s v hs ↦ ?_, fun s hs ↦ ?_⟩, ?_,
      fun l hl ↦ ⟨h.off ⟨l, hl⟩, h.on ⟨l, hl⟩⟩⟩
    · have hs' : s ++ [v] ∈ treeOf {n | ∃ s ∈ T, encode s = n} := hs
      rw [dec_code] at hs'
      exact ⟨⟨s, (h.tree s v hs').1, rfl⟩, (h.tree s v hs').2⟩
    · have hs' : s ∈ treeOf {n | ∃ s ∈ T, encode s = n} := hs
      rw [dec_code] at hs' ⊢
      obtain ⟨t, ht, h1, h2⟩ := h.big s hs'
      exact ⟨t, ⟨t, ht, rfl⟩, h1, h2⟩
    · obtain ⟨S, ⟨hS, hw⟩, hn⟩ := h.small
      have he : strings {n | ∃ s : Str, encode s = n ∧ s ∈ S} = S := by
        ext s
        exact ⟨fun ⟨_, he, h⟩ ↦ encode_injective he ▸ h, fun h ↦ ⟨s, rfl, h⟩⟩
      exact ⟨_, image_mem hS, by rwa [he], by rwa [he]⟩
  · rintro ⟨⟨h1, h2, h3, h4⟩, ⟨S, hS, hw, hn⟩, h5⟩
    refine ⟨treeOf G, congrArg natSet (Set.ext fun n ↦ ⟨fun h ↦ ?_, ?_⟩), h2, h3, h4,
      ⟨strings S, ⟨?_, hw⟩, hn⟩, fun l hl ↦ (h5 l.val l.property).1 hl,
      fun l hl ↦ (h5 l.val l.property).2 hl⟩
    · obtain ⟨s, rfl⟩ := h1 n h
      exact ⟨s, h, rfl⟩
    · rintro ⟨s, hs, rfl⟩
      exact hs
    · have h6 := ar_mem hS
      simp only [strings, Set.mem_ofPred_eq]
      arith hA [h6]

/-- **The conditions are given by one formula in all models.** -/
theorem exists_form (h : IsGround V ι r U) : ∃ Q : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop,
    PureFormula Q ∧ ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W → ∀ (Y : ZFSet.{u})
      (ρ : ℕ → ZFSet.{u}), Vars V r Y ρ → ρ 0 ∈ W → (Q W ρ ↔ ρ 0 ∈ conds V W U Y) := by
  obtain ⟨F₁, h₁, e₁⟩ := par_core.{u}.sentence
  obtain ⟨F₂, h₂, e₂⟩ := par_small'.{u}.sentence
  obtain ⟨F₃, h₃, e₃⟩ := par_off.{u}.sentence
  obtain ⟨F₄, h₄, e₄⟩ := par_on.{u}.sentence
  obtain ⟨A, hA, eA⟩ := par_row.{u}.pairs
  obtain ⟨C, hC, eC⟩ := par_caught.{u}
  refine ⟨_, pure_memOn h₁ h₂ h₃ h₄ hA hC, fun W _ hVW Y ρ hρ h0 ↦ ?_⟩
  have hω := omega_mem (M := W)
  have hrf := isFunction_of_isFunc h.func
  have hr {l : ZFSet.{u}} (hl : l ∈ aleph1In V) : ZFSet.pair l (natSet (U l)) ∈ r :=
    (h.real l hl).2 ▸ pair_apply_mem hrf (by rwa [dom_eq_of_isFunc h.func])
  have hU {l : ZFSet.{u}} (hl : l ∈ aleph1In V) : natSet (U l) ∈ W := hVW (h.real l hl).1
  have hP {S : Set ℕ} : natSet.{u} S ∈ powersetIn V ZFSet.omega ↔ S ∈ reals V :=
    (mem_powersetIn omega_mem).trans (and_iff_left (natSet_subset S))
  have hC : CatchOn A C W ρ ↔ Catching V W U := by
    unfold CatchOn Catching
    rw [hρ.prim, hρ.omega, hρ.index, hρ.stages, hρ.real]
    have hB (B : ZFSet.{u}) (hBW : B ∈ W) : (∀ x ∈ W, x ∈ B ↔ x ⊆ ZFSet.omega) ↔
        B = powersetIn W ZFSet.omega := by
      constructor
      · refine fun h ↦ ZFSet.ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
        · have hxW := trans hBW hx
          exact (mem_powersetIn hω).mpr ⟨hxW, (h x hxW).mp hx⟩
        · obtain ⟨hxW, hx⟩ := (mem_powersetIn hω).mp hx
          exact (h x hxW).mpr hx
      · rintro rfl x hx
        exact (mem_powersetIn hω).trans (and_iff_right hx)
    have key {t : ZFSet.{u}} (ht : t ∈ W)
        (hf : ZFSet.IsFunc (aleph1In V) (powersetIn W ZFSet.omega) t) {δ : ZFSet.{u}}
        (hδ : δ ∈ aleph1In V) : (∀ ξ ∈ δ, ∀ g ∈ W, ZFSet.pair ξ g ∈ t → ∀ e ∈ ZFSet.omega.{u},
          (∀ n ∈ ZFSet.omega.{u}, ∃ w ∈ powersetIn V ZFSet.omega,
            A (tup e g w primSet ZFSet.omega n)) → ∃ u ∈ W, ZFSet.pair δ u ∈ r ∧
              C (tup e g u primSet ZFSet.omega e)) ↔
        ∀ ξ ∈ δ, ∀ G : Set ℕ, apply t ξ = natSet G → ∀ e : ℕ, IsRow V (row G e) →
          ∀ k : ℕ, ∃ n ≥ k, value (row (row G e) n) (ptY (U δ)) ⊆ setS (U δ) := by
      have htf := isFunction_of_isFunc hf
      refine forall₂_congr fun ξ hξ ↦ ?_
      have hξ1 : ξ ∈ aleph1In V := isOrdinal_aleph1In.isTransitive.mem_trans hξ hδ
      have hpt := pair_apply_mem htf (a := ξ) (by rwa [dom_eq_of_isFunc hf])
      have h1 (G : Set ℕ) (e : ℕ) : (∀ n ∈ ZFSet.omega.{u}, ∃ w ∈ powersetIn V ZFSet.omega,
          A (tup (zfNat e) (natSet G) w primSet ZFSet.omega n)) ↔
            ∀ n : ℕ, row (row G e) n ∈ reals V := by
        constructor
        · intro h n
          obtain ⟨w, hw, h'⟩ := h _ (zfNat_mem_omega n)
          obtain ⟨S, rfl⟩ := exists_natSet ((mem_powersetIn omega_mem).mp hw).2
          obtain ⟨a, b, ha, hb, h'⟩ := (eA _ rfl rfl G S e n rfl rfl rfl rfl).mp h'
          obtain rfl : e = a := by simpa using ha
          obtain rfl : n = b := by simpa using hb
          exact h' ▸ hP.mp hw
        · intro h n hn
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
          exact ⟨_, hP.mpr (h n), (eA _ rfl rfl G _ e n rfl rfl rfl rfl).mpr
            ⟨e, n, by simp, by simp, rfl⟩⟩
      have h2 (G : Set ℕ) (e : ℕ) : (∃ u ∈ W, ZFSet.pair δ u ∈ r ∧
          C (tup (zfNat e) (natSet G) u primSet ZFSet.omega (zfNat e))) ↔ Caught G (U δ) e := by
        have h3 := eC (tup (zfNat e) (natSet G) (natSet (U δ)) primSet ZFSet.omega (zfNat e))
          rfl rfl G (U δ) e rfl rfl rfl
        have h4 : (∃ a, decode e = some a ∧ Caught G (U δ) a) ↔ Caught G (U δ) e := by simp
        rw [← h4, ← h3]
        constructor
        · rintro ⟨u, -, hu, h⟩
          exact hrf.2 _ _ _ hu (hr hδ) ▸ h
        · exact fun h ↦ ⟨_, hU hδ, hr hδ, h⟩
      constructor
      · intro h3 G hG e he
        exact (h2 G e).mp (h3 _ (hG ▸ ((mem_powersetIn hω).mp
          (ZFSet.pair_mem_prod.mp (hf.1 hpt)).2).1) (hG ▸ hpt)
          _ (zfNat_mem_omega e) ((h1 G e).mpr fun n ↦ (he n).1)) fun n ↦ (he n).2
      · intro h3 g hg hξg e he h4
        obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
        obtain ⟨G, rfl⟩ := exists_natSet ((mem_powersetIn hω).mp
          (ZFSet.pair_mem_prod.mp (hf.1 hξg)).2).2
        exact (h2 G e).mpr fun h5 ↦ h3 G (htf.2 _ _ _ hpt hξg) e fun n ↦
          ⟨(h1 G e).mp h4 n, h5 n⟩
    constructor
    · intro h t ht hf ξ₀ hξ₀
      obtain ⟨δ, hδ, h1, h2⟩ := h _ (powersetIn_mem hω) ((hB _ (powersetIn_mem hω)).mpr rfl) t ht hf
        ξ₀ hξ₀
      exact ⟨δ, hδ, h1, (key ht hf hδ).mp h2⟩
    · intro h B hBW hB' t ht hf ξ₀ hξ₀
      obtain rfl := (hB B hBW).mp hB'
      obtain ⟨δ, hδ, h1, h2⟩ := h t ht hf ξ₀ hξ₀
      exact ⟨δ, hδ, h1, (key ht hf hδ).mpr h2⟩
  have hD : ρ 0 ⊆ ZFSet.omega → (CondOn F₁ F₂ F₃ F₄ W ρ ↔ ∃ T, ρ 0 = codeT T ∧ IsCode V U Y T) := by
    intro hs
    obtain ⟨G, hG⟩ := exists_natSet hs
    unfold CondOn
    rw [hρ.prim, hρ.omega, hρ.index, hρ.stages, hρ.real, hρ.set, ← hG, isCode_iff]
    rw [and_iff_right (natSet_subset G)]
    refine and_congr (e₁ _ rfl rfl G G rfl rfl) (and_congr ?_ (forall₂_congr fun l hl ↦ ?_))
    · constructor
      · rintro ⟨s, hs, h'⟩
        obtain ⟨S, rfl⟩ := exists_natSet ((mem_powersetIn omega_mem).mp hs).2
        exact ⟨S, hP.mp hs, (e₂ _ rfl rfl G S rfl rfl).mp h'⟩
      · rintro ⟨S, hS, h'⟩
        exact ⟨_, hP.mpr hS, (e₂ _ rfl rfl G S rfl rfl).mpr h'⟩
    · have h5 := e₃ (tup (natSet G) (natSet G) (natSet (U l)) primSet ZFSet.omega (natSet G))
        rfl rfl G (U l) rfl rfl
      have h6 := e₄ (tup (natSet G) (natSet G) (natSet (U l)) primSet ZFSet.omega (natSet G))
        rfl rfl G (U l) rfl rfl
      rw [← h5, ← h6]
      constructor
      · rintro ⟨u, -, hu, h'⟩
        exact hrf.2 _ _ _ hu (hr hl) ▸ h'
      · exact fun h ↦ ⟨_, hU hl, hr hl, h⟩
  rw [conds, ZFSet.mem_sep, mem_powersetIn hω, and_iff_right h0, hρ.full, hC]
  constructor
  · rintro (h1 | ⟨h1, h2⟩)
    · exact ⟨h1 ▸ natSet_subset _, .inl h1⟩
    · have hs : ρ 0 ⊆ ZFSet.omega := hρ.omega ▸ h2.1
      exact ⟨hs, .inr ⟨h1, (hD hs).mp h2⟩⟩
  · rintro ⟨hs, h1 | ⟨h1, h2⟩⟩
    · exact .inl h1
    · exact .inr ⟨h1, (hD hs).mpr h2⟩

/-- The code of the full tree belongs to every transitive model. -/
theorem fullTree_mem : codeT.{u} fullTree ∈ V := by
  have hA := arithClosed_reals (V := V)
  have : Ar (reals V) fun n : ℕ ↦ ∃ s : Seq, (∀ (i : ℕ) (v : Str), s[i]? = some v →
      v.length = len i) ∧ encode s = n := by arith hA [primrec_len]
  unfold Ar at this
  have h : {n | ∃ s ∈ fullTree, encode s = n} ∈ reals V := by
    simpa [fullTree] using this
  exact h

/-- The constants of the formula. -/
def consts (V : Set ZFSet.{u}) [TransitiveModel V] (r : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 2 => codeT fullTree
  | 3 => primSet
  | 4 => ZFSet.omega
  | 6 => r
  | 7 => powersetIn V ZFSet.omega
  | _ => aleph1In V

/-- The constants belong to the ground model. -/
theorem consts_mem (hr : r ∈ V) (i : ℕ) : consts V r i ∈ V := by
  unfold consts
  split
  exacts [fullTree_mem, primSet_mem, omega_mem, hr, powersetIn_mem omega_mem, aleph1In_mem]

/-- The members of the set of conditions. -/
theorem mem_conds : p ∈ conds V W U Y ↔ p ∈ W ∧ (p = codeT fullTree ∨
    Catching V W U ∧ ∃ T, p = codeT T ∧ IsCode V U Y T) := by
  rw [conds, ZFSet.mem_sep, mem_powersetIn omega_mem, and_assoc]
  refine and_congr_right fun _ ↦ and_iff_right_of_imp ?_
  rintro (rfl | ⟨-, T, rfl, -⟩)
  exacts [natSet_subset _, natSet_subset _]

/-- The set of conditions belongs to the model. -/
theorem conds_mem (h : IsGround V ι r U) (hVW : V ⊆ W) (hY : Y ∈ W) : conds V W U Y ∈ W := by
  obtain ⟨Q, hQ, e⟩ := exists_form h
  let l : List ZFSet.{u} := [Y, codeT fullTree, primSet, ZFSet.omega, aleph1In V, r,
    powersetIn V ZFSet.omega]
  have hl : ∀ x ∈ l, x ∈ W := by
    intro x hx
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    exacts [hY, fullTree_mem, primSet_mem, omega_mem, hVW aleph1In_mem, hVW h.mem,
      hVW (powersetIn_mem omega_mem)]
  have h1 := sep_mem_of_definable (hQ.toDefinable1 (M := W) l hl)
    (powersetIn_mem (omega_mem (M := W)))
  refine Eq.mp (congrArg (· ∈ W) (ZFSet.ext fun p ↦ ?_)) h1
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨hp, h2⟩
    exact (e W hVW Y _ ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩ ((mem_powersetIn omega_mem).mp hp).1).mp
      h2
  · intro hp
    have hp' := (ZFSet.mem_sep.mp hp).1
    exact ⟨hp', (e W hVW Y _ ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
      ((mem_powersetIn omega_mem).mp hp').1).mpr hp⟩

/-- **The poset which codes the set `Y`.** The order is inclusion. -/
def codePoset (h : IsGround V ι r U) (hVW : V ⊆ W) (hY : Y ∈ W) : ForcingPoset W where
  P := conds V W U Y
  le := ZFSet.pairSep (fun p q ↦ p ⊆ q) (conds V W U Y) (conds V W U Y)
  one := codeT fullTree
  P_mem := conds_mem h hVW hY
  le_mem := pairSep_mem (by zfdef) (conds_mem h hVW hY) (conds_mem h hVW hY)
  one_mem := fullTree_mem
  one_mem_P := mem_conds.mpr ⟨fullTree_mem, .inl rfl⟩
  le_subset := by
    intro z hz
    obtain ⟨_, h₁, _, h₂, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨h₁, h₂⟩
  le_refl := fun p h ↦ ZFSet.mem_pairSep.mpr ⟨p, h, p, h, rfl, fun _ h ↦ h⟩
  le_trans := fun p q r h k ↦ by
    obtain ⟨_, hp, _, -, he, h₁⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨_, -, _, hr, he, h₂⟩ := ZFSet.mem_pairSep.mp k
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ZFSet.mem_pairSep.mpr ⟨_, hp, _, hr, rfl, fun _ h ↦ h₂ (h₁ h)⟩
  le_one := fun p h ↦ ZFSet.mem_pairSep.mpr ⟨p, h, _, mem_conds.mpr ⟨fullTree_mem, .inl rfl⟩, rfl,
    by
      obtain ⟨-, rfl | ⟨-, T, rfl, hT⟩⟩ := mem_conds.mp h
      · exact fun _ h ↦ h
      · exact codeT_subset.mpr hT.subset_full⟩

section Poset

variable (h : IsGround V ι r U) (hVW : V ⊆ W) (hY : Y ∈ W)

/-- The largest condition is the code of the full tree. -/
theorem codePoset_one : (codePoset h hVW hY).one = codeT fullTree := rfl

/-- The conditions, if the model has the catching property. -/
theorem mem_codePoset (hc : Catching V W U) : p ∈ (codePoset h hVW hY).P ↔
    p ∈ W ∧ (p = codeT fullTree ∨ ∃ T, p = codeT T ∧ IsCode V U Y T) :=
  mem_conds.trans (and_congr_right fun _ ↦ or_congr_right (and_iff_right hc))

/-- Codes of trees are conditions, if the model has the catching property. -/
theorem codeT_mem_codePoset (hc : Catching V W U) {T : Set Seq} (hT : IsCode V U Y T)
    (hW : codeT T ∈ W) : codeT T ∈ (codePoset h hVW hY).P :=
  (mem_codePoset h hVW hY hc).mpr ⟨hW, .inr ⟨T, rfl, hT⟩⟩

/-- Without the catching property the full tree is the only condition. -/
theorem mem_codePoset_of_not (hc : ¬ Catching V W U) :
    p ∈ (codePoset h hVW hY).P ↔ p = codeT fullTree := by
  refine mem_conds.trans ⟨?_, fun h ↦ ⟨h ▸ fullTree_mem, .inl h⟩⟩
  rintro ⟨-, h | ⟨h, -⟩⟩
  exacts [h, (hc h).elim]

/-- The order of the poset is inclusion. -/
theorem codePoset_le : (codePoset h hVW hY).Le p q ↔
    p ∈ (codePoset h hVW hY).P ∧ q ∈ (codePoset h hVW hY).P ∧ p ⊆ q := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨hp, hq, h⟩ ↦ ⟨p, hp, q, hq, rfl, h⟩⟩
  rintro ⟨_, hp, _, hq, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hp, hq, h⟩

end Poset

/-! ### The formula for the order -/

/-- The formula for the order. The variable `0` is the set which is coded by the variables `10` and
`11`, the variables `1` and `2` are the conditions. -/
def Body (Q : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (W : Set ZFSet.{u})
    (ρ : ℕ → ZFSet.{u}) : Prop :=
  (ρ 0 ⊆ ρ 6 ∧ ∀ l ∈ ρ 6, l ∈ ρ 0 ↔ ∃ z ∈ W, z = ∅ ∧ ∃ q ∈ W, q = ZFSet.pair l z ∧
    ∃ p ∈ ρ 11, ZFSet.pair p q ∈ ρ 10) ∧ Q W (ρ ∘ fun | 0 => 1 | 1 => 0 | i + 2 => i + 3) ∧
    Q W (ρ ∘ fun | 0 => 2 | 1 => 0 | i + 2 => i + 3) ∧ ρ 1 ⊆ ρ 2

open CanjarIteration in
/-- The order is given by a formula. -/
theorem pure_order {Q : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hQ : PureFormula Q) :
    PureFormula fun W ρ ↦ ∃ Y ∈ W, Body Q W (envCons Y ρ) := by
  refine PureFormula.ex (PureFormula.and ?_ ((hQ.reindex _).and ((hQ.reindex _).and
    (PureDelta0.subset 1 2).toPureFormula)))
  repeat' first
    | with_reducible refine pure_ex ?_
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.iff ?_ ?_
    | with_reducible exact (PureDelta0.isPair _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.isEmpty _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula

/-- **The posets which code sets of ordinals are given by one formula.** -/
def codeDescribed (h : IsGround V ι r U) : Iterand.Described V where
  form := fun W ρ ↦ ∃ Y ∈ W, Body (exists_form h).choose W (envCons Y ρ)
  par := consts V r
  X := codeT fullTree
  one := codeT fullTree
  pure := pure_order (exists_form h).choose_spec.1
  par_mem := consts_mem h.mem
  X_mem := fullTree_mem
  one_mem := fullTree_mem
  one_subset := fun _ h ↦ h
  poset := fun _ _ hN _ _ hc hg ↦ codePoset h hN (target_mem (hN (aleph1In_mem (M := V))) hc hg)
  poset_one := fun _ _ _ _ _ _ _ ↦ rfl
  poset_subset := fun N _ hN c g hc hg p hp ↦
    ((codePoset_le h hN _).mp ((codePoset h hN _).le_one p hp)).2.2
  form_iff := fun N _ hN c g hc hg σ hσ τ hτ ↦ by
    have hI : aleph1In V ∈ N := hN aleph1In_mem
    have e := (exists_form h).choose_spec.2 N hN (target (aleph1In V) c g)
    have h1 := e (envCons (target (aleph1In V) c g) (Iterand.assign (consts V r) c g σ τ) ∘
      fun | 0 => 1 | 1 => 0 | i + 2 => i + 3) ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩ hσ
    have h2 := e (envCons (target (aleph1In V) c g) (Iterand.assign (consts V r) c g σ τ) ∘
      fun | 0 => 2 | 1 => 0 | i + 2 => i + 3) ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩ hτ
    have hi {l : ZFSet.{u}} (hl : l ∈ aleph1In V) : (∃ z ∈ N, z = ∅ ∧ ∃ q ∈ N,
        q = ZFSet.pair l z ∧ ∃ p ∈ g, ZFSet.pair p q ∈ c) ↔ l ∈ target (aleph1In V) c g := by
      rw [target, ZFSet.mem_sep, and_iff_right hl]
      constructor
      · rintro ⟨z, -, rfl, q, -, rfl, h⟩
        exact h
      · exact fun h ↦ ⟨∅, empty_mem N, rfl, _, pair_mem (trans hI hl) (empty_mem N), rfl, h⟩
    refine Iff.trans ⟨?_, ?_⟩ (codePoset_le h hN (target_mem hI hc hg)).symm
    · rintro ⟨Y, -, ⟨hs, hY⟩, h3, h4, h5⟩
      obtain rfl : Y = target (aleph1In V) c g := ZFSet.ext fun l ↦
        ⟨fun hl ↦ (hi (hs hl)).mp ((hY l (hs hl)).mp hl),
          fun hl ↦ (hY l (ZFSet.mem_sep.mp hl).1).mpr ((hi (ZFSet.mem_sep.mp hl).1).mpr hl)⟩
      exact ⟨h1.mp h3, h2.mp h4, h5⟩
    · rintro ⟨h3, h4, h5⟩
      have hs : target (aleph1In V) c g ⊆ aleph1In V := fun _ h ↦ (ZFSet.mem_sep.mp h).1
      exact ⟨_, target_mem hI hc hg, ⟨hs, fun l hl ↦ (hi hl).symm⟩, h1.mpr h3, h2.mpr h4, h5⟩

/-- Different countable ordinals give different points. -/
theorem IsGround.points_injective {V : Set ZFSet.{u}} [TransitiveModel V] {ι r : ZFSet.{u}}
    {U : ZFSet.{u} → Set ℕ} (h : IsGround V ι r U) : Function.Injective (points V U) := by
  rintro ⟨a, ha⟩ ⟨b, hb⟩ he
  have ho := isOrdinal_aleph1In (M := V)
  rcases (ho.mem ha).mem_trichotomous (ho.mem hb) with hlt | rfl | hlt
  · exact (h.ptX_ne hb hlt he.symm).elim
  · rfl
  · exact (h.ptX_ne ha hlt he).elim

end TopologyByExample.Forcing.RandomGuess
