/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# TBE-OP-2959: An `H`-Lindelöf Hausdorff space without countable `u`-Lindelöf degree

We disprove `QagtPartQ2.BellaHLindelofULindelof` (Bella, QAGT 36(2), Question 3.3, p. 72):
there exists an `H`-Lindelöf Hausdorff space `X` and an open cover `𝒰` of `X` containing no
countable `u`-cover.

## Counterexample

Let `C := ℕ → Bool` carry the Cantor product topology, `A := C × ℕ` the product topology, `D := C`,
and `B := List Bool` (countable). On `X := A ⊔ D ⊔ B`, declare `O ⊆ X` open iff `inA⁻¹(O)` is
open in `C × ℕ` and every `inD x ∈ O` admits `N : ℕ` with `nbhdD x N ⊆ O`, where
`nbhdD x N` consists of `inD x`, all `inA y m` with `y|_N = x|_N` and `m ≥ N`, and all
`inB (pref x m)` with `m ≥ N`.

1. **`T2Space X`:** Points of `B` are isolated, `A` is open Hausdorff, and distinct `inD x, inD y`
   disagree at some index `k`, so `nbhdD x (k + 1)` and `nbhdD y (k + 1)` are disjoint.
2. **`IsHLindelof X`:** `B` is countable, hence covered by a countable subfamily `𝒱₀ ⊆ 𝒰`.
   Identifying `A ⊔ D` with the compact space `C × OnePoint ℕ`, every `inD x ∈ G ∈ 𝒰` has a
   `C × OnePoint ℕ`-open neighborhood contained in `closure G`, so finitely many closures cover
   `A ∪ D`.
3. **Failure of countable `u`-cover:** For `𝒰 = {A} ∪ { {inB b} } ∪ {nbhdD x 0}`, any countable
   `𝒱 ⊆ 𝒰` omits `nbhdD x₀ 0` for some `x₀ ∈ C`. Extending the tail open filter along
   `inB (pref x₀ m)` by Zorn's lemma gives an open ultrafilter `𝒫` converging to `inD x₀` that
   contains no member of `𝒱`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2959

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2
open Set Topology Filter

/-- Underlying type of the counterexample space: `(C × ℕ) ⊔ C ⊔ List Bool`. -/
inductive Space2959 : Type where
  /-- Point `(y, m)` in the open Cantor-times-`ℕ` part `A`. -/
  | inA : (ℕ → Bool) → ℕ → Space2959
  /-- Point `x` in the uncountable closed discrete part `D`. -/
  | inD : (ℕ → Bool) → Space2959
  /-- Point `b` in the countable isolated part `B`. -/
  | inB : List Bool → Space2959

/-- The length-`m` binary prefix of `x : ℕ → Bool`. -/
def pref (x : ℕ → Bool) (m : ℕ) : List Bool :=
  List.ofFn fun i : Fin m ↦ x i.val

lemma pref_length (x : ℕ → Bool) (m : ℕ) : (pref x m).length = m := by
  simp [pref]

lemma pref_getElem (x : ℕ → Bool) (m k : ℕ) (hk : k < m) :
    (pref x m)[k]'(by rw [pref_length]; exact hk) = x k := by
  simp [pref]

lemma pref_eq_imp {x y : ℕ → Bool} {m₁ m₂ k : ℕ}
    (h : pref x m₁ = pref y m₂) (hk : k < m₂) : x k = y k := by
  have hlen : m₁ = m₂ := by
    have := congrArg List.length h
    simpa [pref_length] using this
  subst hlen
  have hget : (pref x m₁)[k]'(by rw [pref_length]; exact hk) =
      (pref y m₁)[k]'(by rw [pref_length]; exact hk) := by
    simp [h]
  simpa [pref_getElem x m₁ k hk, pref_getElem y m₁ k hk] using hget

/-- Basic open neighborhood `U(x, N)` of `inD x` in `Space2959`. -/
def nbhdD (x : ℕ → Bool) (N : ℕ) : Set Space2959 :=
  {p | p = .inD x ∨
    (∃ y m, p = .inA y m ∧ (∀ k < N, y k = x k) ∧ N ≤ m) ∨
    (∃ m, p = .inB (pref x m) ∧ N ≤ m)}

lemma nbhdD_antitone (x : ℕ → Bool) {N M : ℕ} (h : N ≤ M) :
    nbhdD x M ⊆ nbhdD x N := by
  rintro p (rfl | ⟨y, m, rfl, hy, hm⟩ | ⟨m, rfl, hm⟩)
  · exact Or.inl rfl
  · exact Or.inr (Or.inl ⟨y, m, rfl, fun k hk ↦ hy k (lt_of_lt_of_le hk h), le_trans h hm⟩)
  · exact Or.inr (Or.inr ⟨m, rfl, le_trans h hm⟩)

lemma mem_nbhdD_self (x : ℕ → Bool) (N : ℕ) : Space2959.inD x ∈ nbhdD x N :=
  Or.inl rfl

/-- Openness predicate for `Space2959`. -/
def isOpenSpace (O : Set Space2959) : Prop :=
  IsOpen {p : (ℕ → Bool) × ℕ | Space2959.inA p.1 p.2 ∈ O} ∧
  ∀ x : ℕ → Bool, Space2959.inD x ∈ O → ∃ N : ℕ, nbhdD x N ⊆ O

/-- The topology on `Space2959`. -/
instance instTopologicalSpace2959 : TopologicalSpace Space2959 where
  IsOpen := isOpenSpace
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun x ⟨hxs, hxt⟩ ↦ ?_⟩
    obtain ⟨N₁, hN₁⟩ := hs.2 x hxs
    obtain ⟨N₂, hN₂⟩ := ht.2 x hxt
    refine ⟨max N₁ N₂, fun p hp ↦ ⟨hN₁ (nbhdD_antitone x (le_max_left _ _) hp),
      hN₂ (nbhdD_antitone x (le_max_right _ _) hp)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun x hx ↦ ?_⟩
    · have heq : {p : (ℕ → Bool) × ℕ | Space2959.inA p.1 p.2 ∈ ⋃₀ S} =
          ⋃ s ∈ S, {p : (ℕ → Bool) × ℕ | Space2959.inA p.1 p.2 ∈ s} := by
        ext p; simp
      rw [heq]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · obtain ⟨s, hsS, hxs⟩ := hx
      obtain ⟨N, hN⟩ := (hS s hsS).2 x hxs
      exact ⟨N, subset_trans hN (subset_sUnion_of_mem hsS)⟩

/-- Open cylinder `{y : ℕ → Bool | ∀ k < N, y k = x k}` in Cantor space. -/
def cyl (x : ℕ → Bool) (N : ℕ) : Set (ℕ → Bool) :=
  {y | ∀ k < N, y k = x k}

lemma isOpen_cyl (x : ℕ → Bool) (N : ℕ) : IsOpen (cyl x N) := by
  have heq : cyl x N = ⋂ k : Fin N, (fun y : ℕ → Bool ↦ y k.val) ⁻¹' {x k.val} := by
    ext y
    simp only [cyl, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
    exact ⟨fun h k ↦ h k.val k.isLt, fun h k hk ↦ h ⟨k, hk⟩⟩
  rw [heq]
  exact isOpen_iInter_of_finite fun k ↦
    (isOpen_discrete {x k.val}).preimage (continuous_apply k.val)

lemma isOpen_nbhdD (x : ℕ → Bool) (N : ℕ) : IsOpen (nbhdD x N) := by
  refine ⟨?_, fun y hy ↦ ?_⟩
  · have heq : {p : (ℕ → Bool) × ℕ | Space2959.inA p.1 p.2 ∈ nbhdD x N} =
        cyl x N ×ˢ {m : ℕ | N ≤ m} := by
      ext ⟨y, m⟩
      simp [nbhdD, cyl]
    rw [heq]
    exact (isOpen_cyl x N).prod (isOpen_discrete _)
  · rcases hy with h | ⟨_, _, h, _⟩ | ⟨_, h, _⟩
    · cases h
      exact ⟨N, subset_rfl⟩
    · cases h
    · cases h

lemma isOpen_setOf_inB (S : Set (List Bool)) : IsOpen (Space2959.inB '' S) := by
  refine ⟨?_, fun x hx ↦ ?_⟩
  · have heq : {p : (ℕ → Bool) × ℕ | Space2959.inA p.1 p.2 ∈ Space2959.inB '' S} = ∅ := by
      ext p; simp
    rw [heq]; exact isOpen_empty
  · rcases hx with ⟨b, _, hb⟩; cases hb

lemma isOpen_singleton_inB (b : List Bool) : IsOpen ({Space2959.inB b} : Set Space2959) := by
  simpa using isOpen_setOf_inB {b}

/-- The open part `A = range inA` inside `Space2959`. -/
def setA : Set Space2959 := {p | ∃ y m, p = .inA y m}

/-- The open part `B = range inB` inside `Space2959`. -/
def setB : Set Space2959 := Space2959.inB '' univ

lemma isOpen_setB : IsOpen setB := isOpen_setOf_inB univ

lemma isOpen_inA_image {U : Set ((ℕ → Bool) × ℕ)} (hU : IsOpen U) :
    IsOpen ((fun p : (ℕ → Bool) × ℕ ↦ Space2959.inA p.1 p.2) '' U) := by
  refine ⟨?_, fun x hx ↦ ?_⟩
  · have heq : {p : (ℕ → Bool) × ℕ | Space2959.inA p.1 p.2 ∈
        (fun q : (ℕ → Bool) × ℕ ↦ Space2959.inA q.1 q.2) '' U} = U := by
      ext ⟨y, m⟩
      simp
    rw [heq]; exact hU
  · rcases hx with ⟨q, _, hq⟩; cases hq

lemma isOpen_setA : IsOpen setA := by
  have heq : setA = (fun p : (ℕ → Bool) × ℕ ↦ Space2959.inA p.1 p.2) '' univ := by
    ext p; cases p <;> simp [setA]
  rw [heq]
  exact isOpen_inA_image isOpen_univ

/-- `Space2959` is Hausdorff (`T2Space`). -/
instance instT2Space2959 : T2Space Space2959 := by
  rw [t2Space_iff_disjoint_nhds]
  intro p q hpq
  cases p with
  | inB b₁ =>
    cases q with
    | inB b₂ =>
      refine disjoint_of_disjoint_of_mem (s := {Space2959.inB b₁}) (t := {Space2959.inB b₂})
        ?_ ((isOpen_singleton_inB b₁).mem_nhds rfl) ((isOpen_singleton_inB b₂).mem_nhds rfl)
      simp [hpq]
    | inA y m =>
      refine disjoint_of_disjoint_of_mem (s := {Space2959.inB b₁}) (t := setA)
        ?_ ((isOpen_singleton_inB b₁).mem_nhds rfl) (isOpen_setA.mem_nhds ⟨y, m, rfl⟩)
      rw [Set.disjoint_left]
      rintro _ rfl ⟨y', m', h⟩; cases h
    | inD x =>
      refine disjoint_of_disjoint_of_mem (s := {Space2959.inB b₁}) (t := nbhdD x (b₁.length + 1))
        ?_ ((isOpen_singleton_inB b₁).mem_nhds rfl)
        ((isOpen_nbhdD x _).mem_nhds (mem_nbhdD_self x _))
      rw [Set.disjoint_left]
      rintro _ rfl (h | ⟨_, _, h, _⟩ | ⟨m, h, hm⟩)
      · cases h
      · cases h
      · injection h with hb
        have hlen := congrArg List.length hb
        rw [pref_length] at hlen
        omega
  | inA y₁ m₁ =>
    cases q with
    | inB b₂ =>
      refine disjoint_of_disjoint_of_mem (s := setA) (t := {Space2959.inB b₂})
        ?_ (isOpen_setA.mem_nhds ⟨y₁, m₁, rfl⟩) ((isOpen_singleton_inB b₂).mem_nhds rfl)
      rw [Set.disjoint_left]
      rintro _ ⟨y', m', rfl⟩ h; cases h
    | inA y₂ m₂ =>
      have hne : (y₁, m₁) ≠ (y₂, m₂) := fun h ↦ hpq (by cases h; rfl)
      obtain ⟨U, V, hUo, hVo, hUmem, hVmem, hdisj⟩ := t2_separation hne
      let f : (ℕ → Bool) × ℕ → Space2959 := fun r ↦ .inA r.1 r.2
      refine disjoint_of_disjoint_of_mem (s := f '' U) (t := f '' V) ?_
        ((isOpen_inA_image hUo).mem_nhds ⟨(y₁, m₁), hUmem, rfl⟩)
        ((isOpen_inA_image hVo).mem_nhds ⟨(y₂, m₂), hVmem, rfl⟩)
      rw [Set.disjoint_left]
      rintro _ ⟨r₁, hr₁, rfl⟩ ⟨r₂, hr₂, heq⟩
      have hreq : r₂ = r₁ := by
        cases r₁; cases r₂; injection heq with h1 h2; subst h1; subst h2; rfl
      exact Set.disjoint_left.mp hdisj hr₁ (hreq ▸ hr₂)
    | inD x =>
      let slice : Set Space2959 :=
        (fun r : (ℕ → Bool) × ℕ ↦ Space2959.inA r.1 r.2) '' (univ ×ˢ {m₁})
      refine disjoint_of_disjoint_of_mem (s := slice) (t := nbhdD x (m₁ + 1)) ?_
        ((isOpen_inA_image (isOpen_univ.prod (isOpen_discrete _))).mem_nhds
          ⟨(y₁, m₁), ⟨trivial, rfl⟩, rfl⟩)
        ((isOpen_nbhdD x _).mem_nhds (mem_nbhdD_self x _))
      rw [Set.disjoint_left]
      rintro _ ⟨⟨y', m'⟩, ⟨_, hm'⟩, rfl⟩ (h | ⟨y'', m'', h, _, hm''⟩ | ⟨_, h, _⟩)
      · cases h
      · dsimp only [mem_singleton_iff] at hm'
        subst hm'
        injection h with _ hm_eq
        omega
      · cases h
  | inD x₁ =>
    cases q with
    | inB b₂ =>
      refine disjoint_of_disjoint_of_mem (s := nbhdD x₁ (b₂.length + 1)) (t := {Space2959.inB b₂})
        ?_ ((isOpen_nbhdD x₁ _).mem_nhds (mem_nbhdD_self x₁ _))
        ((isOpen_singleton_inB b₂).mem_nhds rfl)
      rw [Set.disjoint_left]
      rintro _ (h | ⟨_, _, h, _⟩ | ⟨m, h, hm⟩) h₂
      · rw [mem_singleton_iff] at h₂; rw [h₂] at h; cases h
      · rw [mem_singleton_iff] at h₂; rw [h₂] at h; cases h
      · rw [mem_singleton_iff] at h₂; rw [h₂] at h
        injection h with hb
        have hlen := congrArg List.length hb
        rw [pref_length] at hlen
        omega
    | inA y₂ m₂ =>
      let slice : Set Space2959 :=
        (fun r : (ℕ → Bool) × ℕ ↦ Space2959.inA r.1 r.2) '' (univ ×ˢ {m₂})
      refine disjoint_of_disjoint_of_mem (s := nbhdD x₁ (m₂ + 1)) (t := slice) ?_
        ((isOpen_nbhdD x₁ _).mem_nhds (mem_nbhdD_self x₁ _))
        ((isOpen_inA_image (isOpen_univ.prod (isOpen_discrete _))).mem_nhds
          ⟨(y₂, m₂), ⟨trivial, rfl⟩, rfl⟩)
      rw [Set.disjoint_left]
      rintro _ (h | ⟨y'', m'', h, _, hm''⟩ | ⟨_, h, _⟩) ⟨⟨y', m'⟩, ⟨_, hm'⟩, heq⟩
      · rw [← heq] at h; cases h
      · dsimp only [mem_singleton_iff] at hm'
        subst hm'
        rw [← heq] at h
        injection h with _ hm_eq
        omega
      · rw [← heq] at h; cases h
    | inD x₂ =>
      have hne : x₁ ≠ x₂ := fun h ↦ hpq (congrArg Space2959.inD h)
      have hex : ∃ k : ℕ, x₁ k ≠ x₂ k := by
        by_contra hall
        push Not at hall
        exact hne (funext hall)
      obtain ⟨k, hk⟩ := hex
      refine disjoint_of_disjoint_of_mem (s := nbhdD x₁ (k + 1)) (t := nbhdD x₂ (k + 1)) ?_
        ((isOpen_nbhdD x₁ _).mem_nhds (mem_nbhdD_self x₁ _))
        ((isOpen_nbhdD x₂ _).mem_nhds (mem_nbhdD_self x₂ _))
      rw [Set.disjoint_left]
      rintro _ (rfl | ⟨y, m, rfl, hy₁, _⟩ | ⟨m, rfl, hm₁⟩)
        (h | ⟨y', m', h, hy₂, _⟩ | ⟨m', h, hm₂⟩)
      · exact hpq h
      · cases h
      · cases h
      · cases h
      · injection h with hy_eq _
        subst hy_eq
        exact hk ((hy₁ k (Nat.lt_succ_self k)).symm.trans (hy₂ k (Nat.lt_succ_self k)))
      · cases h
      · cases h
      · cases h
      · injection h with hpref
        exact hk (pref_eq_imp hpref (Nat.lt_of_lt_of_le (Nat.lt_succ_self k) hm₂))

/-- Auxiliary compact space `K = (ℕ → Bool) × OnePoint ℕ` mapping onto `A ∪ D`. -/
abbrev CompAD := (ℕ → Bool) × OnePoint ℕ

/-- Map from `CompAD` onto `A ∪ D ⊆ Space2959`. -/
def toSpace (q : CompAD) : Space2959 :=
  q.2.elim (.inD q.1) (fun m ↦ .inA q.1 m)

lemma toSpace_infty (x : ℕ → Bool) : toSpace (x, OnePoint.infty) = .inD x := rfl

lemma toSpace_coe (y : ℕ → Bool) (m : ℕ) : toSpace (y, (m : OnePoint ℕ)) = .inA y m := rfl

/-- Tail neighborhood of `OnePoint.infty` in `OnePoint ℕ`. -/
def tailOnePoint (N : ℕ) : Set (OnePoint ℕ) :=
  (((↑) : ℕ → OnePoint ℕ) '' {m : ℕ | m < N})ᶜ

lemma isOpen_tailOnePoint (N : ℕ) : IsOpen (tailOnePoint N) := by
  have hinf : (OnePoint.infty : OnePoint ℕ) ∈ tailOnePoint N := by
    rintro ⟨m, _, hm⟩
    exact OnePoint.coe_ne_infty m hm
  rw [OnePoint.isOpen_iff_of_mem hinf]
  have hpre : (((↑) : ℕ → OnePoint ℕ) ⁻¹' tailOnePoint N)ᶜ = {m : ℕ | m < N} := by
    ext m
    simp [tailOnePoint, OnePoint.coe_injective.mem_set_image]
  rw [hpre]
  exact ⟨isClosed_discrete _, (Set.finite_lt_nat N).isCompact⟩

/-- `Space2959` is `H`-Lindelöf (`IsHLindelof Space2959`). -/
lemma isHLindelof_space2959 : IsHLindelof Space2959 := by
  refine ⟨inferInstance, fun 𝒰 h𝒰o h𝒰cov ↦ ?_⟩
  have hcover_pt : ∀ p : Space2959, ∃ G ∈ 𝒰, p ∈ G := fun p ↦ by
    have : p ∈ ⋃₀ 𝒰 := by rw [h𝒰cov]; trivial
    exact mem_sUnion.mp this
  choose G_of hG_mem hG_in using hcover_pt
  let 𝒱₀ : Set (Set Space2959) := Set.range fun b : List Bool ↦ G_of (.inB b)
  have h𝒱₀_sub : 𝒱₀ ⊆ 𝒰 := by
    rintro _ ⟨b, rfl⟩
    exact hG_mem (.inB b)
  have h𝒱₀_cnt : 𝒱₀.Countable := Set.countable_range _
  have hK_nbhd : ∀ q : CompAD, ∃ W : Set CompAD,
      IsOpen W ∧ q ∈ W ∧ toSpace '' W ⊆ closure (G_of (toSpace q)) := by
    intro ⟨x, o⟩
    induction o using OnePoint.rec with
    | infty =>
      obtain ⟨N, hN⟩ := (h𝒰o _ (hG_mem (.inD x))).2 x (hG_in (.inD x))
      refine ⟨cyl x N ×ˢ tailOnePoint N, (isOpen_cyl x N).prod (isOpen_tailOnePoint N),
        ⟨fun _ _ ↦ rfl, by rintro ⟨m, _, hm⟩; exact OnePoint.coe_ne_infty m hm⟩, ?_⟩
      rintro _ ⟨⟨y, o'⟩, ⟨hy, ho'⟩, rfl⟩
      induction o' using OnePoint.rec with
      | coe m =>
        have hm : N ≤ m := by
          by_contra hlt
          push Not at hlt
          exact ho' ⟨m, hlt, rfl⟩
        rw [toSpace_coe, toSpace_infty]
        exact subset_closure (hN (Or.inr (Or.inl ⟨y, m, rfl, hy, hm⟩)))
      | infty =>
        rw [toSpace_infty, toSpace_infty, mem_closure_iff]
        intro O hOo hyO
        obtain ⟨M, hM⟩ := hOo.2 y hyO
        refine ⟨.inA y (max N M), hM (Or.inr (Or.inl ⟨y, max N M, rfl, fun _ _ ↦ rfl,
          le_max_right _ _⟩)), hN (Or.inr (Or.inl ⟨y, max N M, rfl, hy, le_max_left _ _⟩))⟩
    | coe m =>
      let U_A : Set ((ℕ → Bool) × ℕ) := {r | Space2959.inA r.1 r.2 ∈ G_of (.inA x m)}
      have hU_Ao : IsOpen U_A := (h𝒰o _ (hG_mem (.inA x m))).1
      let U_slice : Set (ℕ → Bool) := {y | (y, m) ∈ U_A}
      have hU_sliceo : IsOpen U_slice :=
        hU_Ao.preimage (continuous_id.prodMk continuous_const)
      have hm_open : IsOpen ({(m : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
        simpa using (OnePoint.isOpen_image_coe (s := ({m} : Set ℕ))).mpr (isOpen_discrete _)
      refine ⟨U_slice ×ˢ {(m : OnePoint ℕ)}, hU_sliceo.prod hm_open,
        ⟨hG_in (.inA x m), rfl⟩, ?_⟩
      rintro _ ⟨⟨y, o'⟩, ⟨hy, ho'⟩, rfl⟩
      dsimp only [mem_singleton_iff] at ho'
      subst ho'
      rw [toSpace_coe, toSpace_coe]
      exact subset_closure hy
  choose W hWo hWmem hWcl using hK_nbhd
  have hcovK : (univ : Set CompAD) ⊆ ⋃ q : CompAD, W q :=
    fun q _ ↦ mem_iUnion.mpr ⟨q, hWmem q⟩
  obtain ⟨F, hFcov⟩ := isCompact_univ.elim_finite_subcover W hWo hcovK
  classical
  let 𝒲 : Finset (Set Space2959) := F.image fun q ↦ G_of (toSpace q)
  refine ⟨𝒱₀, 𝒲, h𝒱₀_sub, h𝒱₀_cnt, ?_, ?_⟩
  · intro U hU
    obtain ⟨q, _, rfl⟩ := Finset.mem_image.mp hU
    exact hG_mem (toSpace q)
  · ext p
    simp only [mem_union, mem_sUnion, mem_iUnion, mem_univ, iff_true]
    cases p with
    | inB b =>
      exact Or.inl ⟨G_of (.inB b), ⟨b, rfl⟩, hG_in (.inB b)⟩
    | inA y m =>
      obtain ⟨q, hqF, hqW⟩ := mem_iUnion₂.mp (hFcov (mem_univ (y, (m : OnePoint ℕ))))
      exact Or.inr ⟨G_of (toSpace q), Finset.mem_image_of_mem _ hqF,
        hWcl q ⟨(y, (m : OnePoint ℕ)), hqW, toSpace_coe y m⟩⟩
    | inD x =>
      obtain ⟨q, hqF, hqW⟩ := mem_iUnion₂.mp (hFcov (mem_univ (x, OnePoint.infty)))
      exact Or.inr ⟨G_of (toSpace q), Finset.mem_image_of_mem _ hqF,
        hWcl q ⟨(x, OnePoint.infty), hqW, toSpace_infty x⟩⟩

/-- Proper open filter predicate used for the Zorn extension. -/
def IsProperOpenFilter (ℱ : Set (Set Space2959)) : Prop :=
  (∀ U ∈ ℱ, IsOpen U ∧ U.Nonempty) ∧ univ ∈ ℱ ∧
  (∀ U ∈ ℱ, ∀ V ∈ ℱ, U ∩ V ∈ ℱ) ∧
  (∀ U ∈ ℱ, ∀ V : Set Space2959, IsOpen V → U ⊆ V → V ∈ ℱ)

/-- Tail open filter along `inB (pref x₀ m)` converging to `inD x₀`. -/
def tailFilter (x₀ : ℕ → Bool) : Set (Set Space2959) :=
  {W | IsOpen W ∧ ∃ N : ℕ, ∀ m ≥ N, Space2959.inB (pref x₀ m) ∈ W}

lemma isProperOpenFilter_tailFilter (x₀ : ℕ → Bool) :
    IsProperOpenFilter (tailFilter x₀) := by
  refine ⟨fun W ⟨hWo, N, hN⟩ ↦ ⟨hWo, ⟨_, hN N le_rfl⟩⟩,
    ⟨isOpen_univ, 0, fun _ _ ↦ trivial⟩, ?_, ?_⟩
  · rintro U ⟨hUo, N₁, hN₁⟩ V ⟨hVo, N₂, hN₂⟩
    exact ⟨hUo.inter hVo, max N₁ N₂, fun m hm ↦
      ⟨hN₁ m (le_trans (le_max_left _ _) hm), hN₂ m (le_trans (le_max_right _ _) hm)⟩⟩
  · rintro U ⟨_, N, hN⟩ V hVo hUV
    exact ⟨hVo, N, fun m hm ↦ hUV (hN m hm)⟩

/-- Zorn extension of `tailFilter x₀` to an open ultrafilter on `Space2959`. -/
lemma exists_openUltrafilter_of_tailFilter (x₀ : ℕ → Bool) :
    ∃ P : Set (Set Space2959), tailFilter x₀ ⊆ P ∧ IsOpenUltrafilter P := by
  let S : Set (Set (Set Space2959)) :=
    {ℱ | IsProperOpenFilter ℱ ∧ tailFilter x₀ ⊆ ℱ}
  have hchain : ∀ c ⊆ S, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ ub ∈ S, ∀ ℱ ∈ c, ℱ ⊆ ub := by
    intro c hcS hch ⟨ℱ₀, hℱ₀c⟩
    refine ⟨⋃₀ c, ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩, fun ℱ hℱc ↦ subset_sUnion_of_mem hℱc⟩
    · rintro U ⟨ℱ, hℱc, hUℱ⟩
      exact (hcS hℱc).1.1 U hUℱ
    · exact ⟨ℱ₀, hℱ₀c, (hcS hℱ₀c).1.2.1⟩
    · rintro U ⟨ℱ₁, hℱ₁c, hU⟩ V ⟨ℱ₂, hℱ₂c, hV⟩
      rcases hch.total hℱ₁c hℱ₂c with h12 | h21
      · exact ⟨ℱ₂, hℱ₂c, (hcS hℱ₂c).1.2.2.1 U (h12 hU) V hV⟩
      · exact ⟨ℱ₁, hℱ₁c, (hcS hℱ₁c).1.2.2.1 U hU V (h21 hV)⟩
    · rintro U ⟨ℱ, hℱc, hU⟩ V hVo hUV
      exact ⟨ℱ, hℱc, (hcS hℱc).1.2.2.2 U hU V hVo hUV⟩
    · exact subset_trans (hcS hℱ₀c).2 (subset_sUnion_of_mem hℱ₀c)
  obtain ⟨P, hsub, hmax⟩ := zorn_subset_nonempty S hchain (tailFilter x₀)
    ⟨isProperOpenFilter_tailFilter x₀, subset_rfl⟩
  have hPS : P ∈ S := hmax.prop
  refine ⟨P, hsub, hPS.1.1, hPS.1.2.1, hPS.1.2.2.1, hPS.1.2.2.2, ?_⟩
  intro U hUo hmeet
  let P' : Set (Set Space2959) :=
    {W | IsOpen W ∧ ∃ V ∈ P, U ∩ V ⊆ W}
  have hP_sub : P ⊆ P' := fun V hV ↦ ⟨(hPS.1.1 V hV).1, V, hV, inter_subset_right⟩
  have hP'S : P' ∈ S := by
    refine ⟨⟨?_, ?_, ?_, ?_⟩, subset_trans hsub hP_sub⟩
    · rintro W ⟨hWo, V, hV, hsubW⟩
      exact ⟨hWo, (hmeet V hV).mono hsubW⟩
    · exact ⟨isOpen_univ, univ, hPS.1.2.1, subset_univ _⟩
    · rintro W₁ ⟨hW₁o, V₁, hV₁, h1⟩ W₂ ⟨hW₂o, V₂, hV₂, h2⟩
      refine ⟨hW₁o.inter hW₂o, V₁ ∩ V₂, hPS.1.2.2.1 V₁ hV₁ V₂ hV₂, fun p ⟨hpU, hp₁, hp₂⟩ ↦
        ⟨h1 ⟨hpU, hp₁⟩, h2 ⟨hpU, hp₂⟩⟩⟩
    · rintro W₁ ⟨_, V, hV, h1⟩ W₂ hW₂o h12
      exact ⟨hW₂o, V, hV, subset_trans h1 h12⟩
  have heq : P = P' := hmax.eq_of_subset hP'S hP_sub
  rw [heq]
  exact ⟨hUo, univ, hPS.1.2.1, inter_subset_left⟩

/-- `ℕ → Bool` is uncountable. -/
lemma not_countable_cantor : ¬ Countable (ℕ → Bool) := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hf fun k ↦ !(f k k)
  have hfn : f n n = !(f n n) := congrFun hn n
  cases hval : f n n <;> simp [hval] at hfn

/-- **TBE-OP-2959** is false: `Space2959` is `H`-Lindelöf Hausdorff, yet its open cover
`{setA} ∪ { {inB b} } ∪ {nbhdD x 0}` contains no countable `u`-cover. -/
theorem disproved : ¬ QagtPartQ2.BellaHLindelofULindelof := by
  intro h
  let 𝒰 : Set (Set Space2959) :=
    {setA} ∪ Set.range (fun b : List Bool ↦ ({Space2959.inB b} : Set Space2959)) ∪
      Set.range (fun x : ℕ → Bool ↦ nbhdD x 0)
  have h𝒰o : ∀ U ∈ 𝒰, IsOpen U := by
    rintro U ((rfl | ⟨b, rfl⟩) | ⟨x, rfl⟩)
    · exact isOpen_setA
    · exact isOpen_singleton_inB b
    · exact isOpen_nbhdD x 0
  have h𝒰cov : ⋃₀ 𝒰 = univ := by
    ext p
    simp only [mem_sUnion, mem_univ, iff_true]
    cases p with
    | inA y m => exact ⟨setA, Or.inl (Or.inl rfl), ⟨y, m, rfl⟩⟩
    | inB b => exact ⟨{Space2959.inB b}, Or.inl (Or.inr ⟨b, rfl⟩), rfl⟩
    | inD x => exact ⟨nbhdD x 0, Or.inr ⟨x, rfl⟩, mem_nbhdD_self x 0⟩
  obtain ⟨𝒱, h𝒱sub, h𝒱cnt, _, h𝒱ucov⟩ := h Space2959 isHLindelof_space2959 𝒰 h𝒰o h𝒰cov
  have hinj : Function.Injective (fun x : ℕ → Bool ↦ nbhdD x 0) := by
    intro x₁ x₂ heq
    have hmem : Space2959.inD x₁ ∈ nbhdD x₂ 0 := by
      have h1 : Space2959.inD x₁ ∈ nbhdD x₁ 0 := mem_nbhdD_self x₁ 0
      simpa [heq] using h1
    rcases hmem with h1 | ⟨_, _, h1, _⟩ | ⟨_, h1, _⟩
    · injection h1
    · cases h1
    · cases h1
  have hEcnt : {x : ℕ → Bool | nbhdD x 0 ∈ 𝒱}.Countable :=
    h𝒱cnt.preimage hinj
  have hex : ∃ x₀ : ℕ → Bool, nbhdD x₀ 0 ∉ 𝒱 := by
    by_contra hall
    push Not at hall
    have huniv : (univ : Set (ℕ → Bool)).Countable := by
      have : (univ : Set (ℕ → Bool)) = {x | nbhdD x 0 ∈ 𝒱} := by ext x; simp [hall x]
      rw [this]; exact hEcnt
    exact not_countable_cantor (countable_univ_iff.mp huniv)
  obtain ⟨x₀, hx₀⟩ := hex
  obtain ⟨P, htail, hPultra⟩ := exists_openUltrafilter_of_tailFilter x₀
  have hconv : OpenUltrafilterConvergesTo P (.inD x₀) := by
    intro W hWo hx₀W
    obtain ⟨N, hN⟩ := hWo.2 x₀ hx₀W
    exact htail ⟨hWo, N, fun m hm ↦ hN (Or.inr (Or.inr ⟨m, rfl, hm⟩))⟩
  obtain ⟨V, hV𝒱, hVP⟩ := h𝒱ucov P (.inD x₀) hPultra hconv
  rcases h𝒱sub hV𝒱 with (rfl | ⟨b, rfl⟩) | ⟨x, rfl⟩
  · have hBP : setB ∈ P := htail ⟨isOpen_setB, 0, fun m _ ↦ ⟨pref x₀ m, trivial, rfl⟩⟩
    obtain ⟨p, hpA, hpB⟩ := (hPultra.1 _ (hPultra.2.2.1 _ hVP _ hBP)).2
    rcases hpA with ⟨y, m, rfl⟩
    rcases hpB with ⟨b, _, hb⟩
    cases hb
  · let T : Set Space2959 := Space2959.inB '' {s : List Bool | s ≠ b}
    have hTP : T ∈ P := htail ⟨isOpen_setOf_inB _, b.length + 1, fun m hm ↦ by
      refine ⟨pref x₀ m, ?_, rfl⟩
      intro heq
      have hlen := congrArg List.length heq
      rw [pref_length] at hlen
      omega⟩
    obtain ⟨p, hpb, hpT⟩ := (hPultra.1 _ (hPultra.2.2.1 _ hVP _ hTP)).2
    rw [mem_singleton_iff] at hpb
    subst hpb
    rcases hpT with ⟨s, hsne, hs⟩
    injection hs with hsb
    exact hsne hsb
  · have hne : x ≠ x₀ := fun heq ↦ hx₀ (heq ▸ hV𝒱)
    have hexk : ∃ k : ℕ, x k ≠ x₀ k := by
      by_contra hall; push Not at hall; exact hne (funext hall)
    obtain ⟨k, hk⟩ := hexk
    let T : Set Space2959 := Space2959.inB '' {s : List Bool | ∃ m ≥ k + 1, s = pref x₀ m}
    have hTP : T ∈ P := htail ⟨isOpen_setOf_inB _, k + 1, fun m hm ↦
      ⟨pref x₀ m, ⟨m, hm, rfl⟩, rfl⟩⟩
    obtain ⟨p, hpU, hpT⟩ := (hPultra.1 _ (hPultra.2.2.1 _ hVP _ hTP)).2
    rcases hpT with ⟨_, ⟨m, hm, rfl⟩, rfl⟩
    rcases hpU with h1 | ⟨_, _, h1, _⟩ | ⟨m', h1, _⟩
    · cases h1
    · cases h1
    · injection h1 with hpref
      exact hk (pref_eq_imp hpref.symm (Nat.lt_of_lt_of_le (Nat.lt_succ_self k) hm))

end TopologyByExample.OpenProblems.Solutions.TbeOp2959
