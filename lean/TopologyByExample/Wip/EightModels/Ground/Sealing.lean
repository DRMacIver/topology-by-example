/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.System
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Predense sets are sealed, and the Sacks property

Consider the family of perfect trees given by a sequence of stages. Every predense set of tuples in
the model has a countable subset which belongs to a stage. This gives the countable chain condition
for the finite powers. Every tree contains points of arbitrarily late stages, the common points of
two incompatible trees belong to an initial part of the stages, and requests for the Sacks property
are answered.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel PartitionForcing PartitionTight Encodable RandomGuess IndependentSplitting
  CreatureQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-! ### Codes of tuples and pairs of sets -/

/-- The tuple of sets of finite sequences coded by a set of natural numbers. -/
def tupleOf (S : Set ℕ) (i : ℕ) : Set Str := {t | encode (i, t) ∈ S}

/-- The code of a tuple. -/
def codeTuple (p : ℕ → Set Str) : Set ℕ := {n | ∃ (i : ℕ) (t : Str), n = encode (i, t) ∧ t ∈ p i}

@[simp] theorem tupleOf_codeTuple (p : ℕ → Set Str) : tupleOf (codeTuple p) = p := by
  funext i
  ext t
  constructor
  · rintro ⟨i', t', he, h⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective he)
    exact h
  · exact fun h ↦ ⟨i, t, rfl, h⟩

omit [TransitiveModel V] in
private theorem ar_mem {S : Set ℕ} (hS : S ∈ reals V) : Ar (reals V) fun n : ℕ ↦ n ∈ S := by
  unfold Ar
  simpa using hS

omit [TransitiveModel V] in
private theorem mem_of_ar {S : Set ℕ} (hS : Ar (reals V) fun n : ℕ ↦ n ∈ S) : S ∈ reals V := by
  unfold Ar at hS
  simpa using hS

theorem codeTuple_mem {p : ℕ → Set Str} (hp : Ar (reals V) fun x : ℕ × Str ↦ x.2 ∈ p x.1) :
    codeTuple p ∈ reals V := by
  obtain ⟨Q, hQ, e⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals V) Q ∧ ∀ r t, t ∈ p r ↔ Q (r, t) :=
    ⟨_, hp, fun _ _ ↦ Iff.rfl⟩
  refine mem_of_ar ?_
  simp only [codeTuple, Set.mem_ofPred_eq, e]
  have h𝒩 := arithClosed_reals (V := V)
  arith h𝒩 [hQ]

theorem ar_tupleOf {S : Set ℕ} (hS : S ∈ reals V) :
    Ar (reals V) fun x : ℕ × Str ↦ x.2 ∈ tupleOf S x.1 := by
  have h := ar_mem hS
  simp only [tupleOf, Set.mem_ofPred_eq]
  have h𝒩 := arithClosed_reals (V := V)
  arith h𝒩 [h]

/-- Two sets are the rows of one set. -/
private theorem exists_join {S S' : Set ℕ} (hS : S ∈ reals V) (hS' : S' ∈ reals V) :
    ∃ z ∈ reals V, row z 0 = S ∧ row z 1 = S' := by
  have h := ar_mem hS
  have h' := ar_mem hS'
  refine ⟨{n | (n.unpair.1 = 0 ∧ n.unpair.2 ∈ S) ∨ (n.unpair.1 = 1 ∧ n.unpair.2 ∈ S')},
    mem_of_ar ?_, ?_, ?_⟩
  · simp only [Set.mem_ofPred_eq]
    have h𝒩 := arithClosed_reals (V := V)
    arith h𝒩 [h, h', Primrec.unpair]
  · ext n
    simp [row]
  · ext n
    simp [row]

private theorem exists_definable_row (i : ℕ) : ∃ E : ZFSet.{u} → ZFSet.{u} → Prop,
    Definable2 V E ∧ ∀ z S : Set ℕ, z ∈ reals V → S ∈ reals V →
      (E (natSet z) (natSet S) ↔ row z i = S) := by
  obtain ⟨E, hE, h⟩ := UAr.definable (V := V) (R := fun z S ↦ ∀ m, m ∈ row z i ↔ m ∈ S) (by
    simp only [row, Set.mem_ofPred_eq]
    uarith [Primrec₂.natPair])
  exact ⟨E, hE, fun z S hz hS ↦ (h z S hz hS).trans Set.ext_iff.symm⟩

private theorem natSet_mem_powerset {S : Set ℕ} (hS : S ∈ reals V) :
    natSet.{u} S ∈ powersetIn V ZFSet.omega :=
  (mem_powersetIn omega_mem).mpr ⟨hS, natSet_subset S⟩

private theorem exists_real {x : ZFSet.{u}} (hx : x ∈ powersetIn V ZFSet.omega) :
    ∃ S ∈ reals V, natSet S = x := by
  obtain ⟨hxV, hx⟩ := (mem_powersetIn omega_mem).mp hx
  obtain ⟨S, rfl⟩ := exists_natSet hx
  exact ⟨S, hxV, rfl⟩

namespace IsSystem

variable {ι r α β γ : ZFSet.{u}} {G U : ZFSet.{u} → Set ℕ} (H : IsSystem V ι r G U)

include H

theorem real (hα : α ∈ aleph1In V) : U α ∈ reals V := (H.stage α hα).2.1

private theorem mem_func (hα : α ∈ aleph1In V) {S : Set ℕ} :
    ZFSet.pair α (natSet S) ∈ r ↔ S = U α := by
  have hn := isFunction_of_isFunc H.func
  have hp : ZFSet.pair α (apply r α) ∈ r :=
    pair_apply_mem hn ((dom_eq_of_isFunc H.func).symm ▸ hα)
  rw [(H.stage α hα).2.2.1] at hp
  exact ⟨fun h ↦ natSet_inj (hn.2 _ _ _ h hp), fun h ↦ h ▸ hp⟩

/-- The number of a set of natural numbers. -/
theorem exists_index {S : Set ℕ} (hS : S ∈ reals V) :
    ∃ ξ ∈ aleph1In V, ZFSet.pair (natSet S) ξ ∈ ι := by
  obtain ⟨ξ, hξ, -⟩ := H.inj.1.2 _ (natSet_mem_powerset hS)
  exact ⟨ξ, (ZFSet.pair_mem_prod.mp (H.inj.1.1 hξ)).2, hξ⟩

/-- A set of sets of natural numbers defined from the sequence of stages and a parameter. -/
theorem exists_set {Q : Set ℕ → Set ℕ → Prop} (hQ : UAr V fun G z (_ : ℕ) ↦ Q G z) {K : Set ℕ}
    (hK : K ∈ reals V) : ∃ D ∈ V, D ⊆ powersetIn V ZFSet.omega ∧ ∀ S ∈ reals V,
      natSet S ∈ D ↔ ∃ α ∈ aleph1In V, ∃ z ∈ reals V, row z 0 = S ∧ row z 1 = K ∧ Q (U α) z := by
  obtain ⟨Φ, hΦ, hΦ'⟩ := UAr.definable hQ
  obtain ⟨E₀, h₀, h₀'⟩ := exists_definable_row (V := V) 0
  obtain ⟨E₁, h₁, h₁'⟩ := exists_definable_row (V := V) 1
  have hP := powersetIn_mem (omega_mem (M := V))
  have ho := aleph1In_mem (M := V)
  have hr := H.memr
  have hK' : natSet.{u} K ∈ V := hK
  refine ⟨ZFSet.sep (fun s ↦ ∃ α ∈ aleph1In V, ∃ w ∈ powersetIn V ZFSet.omega.{u},
    ∃ z ∈ powersetIn V ZFSet.omega.{u}, ZFSet.pair α w ∈ r ∧ E₀ z s ∧ E₁ z (natSet K) ∧ Φ w z)
    (powersetIn V ZFSet.omega), sep_mem_of_definable (by zfdef [hΦ, h₀, h₁]) hP, ZFSet.sep_subset,
    fun S hS ↦ ?_⟩
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, α, hα, w, hw, z, hz, hαw, h₂, h₃, h₄⟩
    obtain ⟨w, kw, rfl⟩ := exists_real hw
    obtain ⟨z, kz, rfl⟩ := exists_real hz
    obtain rfl := (H.mem_func hα).mp hαw
    exact ⟨α, hα, z, kz, (h₀' z S kz hS).mp h₂, (h₁' z K kz hK).mp h₃, (hΦ' _ _ kw kz).mp h₄⟩
  · rintro ⟨α, hα, z, hz, h₂, h₃, h₄⟩
    exact ⟨natSet_mem_powerset hS, α, hα, _, natSet_mem_powerset (H.real hα), _,
      natSet_mem_powerset hz, (H.mem_func hα).mpr rfl, (h₀' z S hz hS).mpr h₂,
      (h₁' z K hz hK).mpr h₃, (hΦ' _ _ (H.real hα) hz).mpr h₄⟩

/-- **Reflection.** A property which holds for each stage, a later stage and a member of `D` holds
below the members of a closed unbounded set. -/
theorem exists_club {Q : Set ℕ → Set ℕ → ℕ → Prop} (hQ : UAr V Q) {D : ZFSet.{u}} (hD : D ∈ V)
    (h : ∀ γ ∈ aleph1In V, ∀ n : ℕ, ∃ β ∈ aleph1In V, ∃ S ∈ reals V, natSet S ∈ D ∧
      ∀ z ∈ reals V, row z 0 = U β → row z 1 = S → Q (U γ) z n) :
    ∃ C ∈ V, IsClubIn V C ∧ ∀ δ ∈ C, ∅ ∈ δ ∧ ∀ γ ∈ δ, ∀ n : ℕ, ∃ β ∈ δ, ∃ S ∈ reals V,
      natSet S ∈ D ∧ (∃ ξ ∈ δ, ZFSet.pair (natSet S) ξ ∈ ι) ∧
        ∃ z ∈ reals V, row z 0 = U β ∧ row z 1 = S ∧ Q (U γ) z n := by
  obtain ⟨Φ, hΦ, hΦ'⟩ := hQ
  have hΦ' (G z : Set ℕ) (hG : G ∈ reals V) (hz : z ∈ reals V) (n : ℕ) :
      Φ (natSet G) (natSet z) (zfNat n) ↔ Q G z n := (hΦ' G z hG hz n).trans (by simp)
  obtain ⟨E₀, h₀, h₀'⟩ := exists_definable_row (V := V) 0
  obtain ⟨E₁, h₁, h₁'⟩ := exists_definable_row (V := V) 1
  have hω := omega_mem (M := V)
  have hP := powersetIn_mem hω
  have ho := aleph1In_mem (M := V)
  have hr := H.memr
  have hι := H.memι
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := V)
    (I := ZFSet.prod ZFSet.omega (aleph1In V)) (B := aleph1In V)
    (P := fun p η ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ γ ∈ aleph1In V, p = ZFSet.pair n γ ∧
      ∃ β ∈ η, ∃ ξ ∈ η, ∃ g ∈ powersetIn V ZFSet.omega.{u}, ∃ w ∈ powersetIn V ZFSet.omega.{u},
        ∃ s ∈ powersetIn V ZFSet.omega.{u}, ∃ z ∈ powersetIn V ZFSet.omega.{u},
          ZFSet.pair γ g ∈ r ∧ ZFSet.pair β w ∈ r ∧ s ∈ D ∧ ZFSet.pair s ξ ∈ ι ∧ E₀ z w ∧
            E₁ z s ∧ Φ g z n)
    (prod_mem hω ho) ho (by zfdef [hΦ, h₀, h₁]) fun p hp ↦ by
      obtain ⟨n, hn, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨β, hβ, S, hS, hSD, hQ⟩ := h γ hγ n
      obtain ⟨ξ, hξ, hSξ⟩ := H.exists_index hS
      obtain ⟨z, hz, hz₀, hz₁⟩ := exists_join (H.real hβ) hS
      exact ⟨_, union_mem_aleph1In (succ_mem_aleph1 hβ) (succ_mem_aleph1 hξ), _, hn, γ, hγ, rfl,
        β, ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)), ξ,
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)), _, natSet_mem_powerset (H.real hγ), _,
        natSet_mem_powerset (H.real hβ), _, natSet_mem_powerset hS, _, natSet_mem_powerset hz,
        (H.mem_func hγ).mpr rfl, (H.mem_func hβ).mpr rfl, hSD, hSξ,
        (h₀' _ _ hz (H.real hβ)).mpr hz₀, (h₁' _ _ hz hS).mpr hz₁,
        (hΦ' _ _ (H.real hγ) hz n).mpr (hQ z hz hz₀ hz₁)⟩
  obtain ⟨c₁, c₂⟩ := isClubIn_closedUnder_omega_prod hf hff
  obtain ⟨c₃, c₄⟩ := isClubIn_above (M := V) zero_mem_aleph1
  refine ⟨_, inter_mem c₁ c₃, isClubIn_inter c₁ c₃ c₂ c₄, fun δ hδ ↦ ?_⟩
  obtain ⟨hδ, hδ'⟩ := ZFSet.mem_inter.mp hδ
  obtain ⟨hδ1, hδ⟩ := ZFSet.mem_sep.mp hδ
  refine ⟨(ZFSet.mem_sep.mp hδ').2, fun γ hγ n ↦ ?_⟩
  have hγ1 := mem_aleph1_trans hγ hδ1
  have hη := hδ _ (zfNat_mem_omega n) γ hγ
  obtain ⟨n', -, γ', -, he, β, hβ, ξ, hξ, g, hg, w, hw, s, hs, z, hz, k₁, k₂, k₃, k₄, k₅, k₆, k₇⟩ :=
    hfs _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hγ1⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hβδ := mem_trans_aleph1 hδ1 hβ hη
  have hβ1 := mem_aleph1_trans hβδ hδ1
  obtain ⟨g, kg, rfl⟩ := exists_real hg
  obtain ⟨w, kw, rfl⟩ := exists_real hw
  obtain ⟨s, ks, rfl⟩ := exists_real hs
  obtain ⟨z, kz, rfl⟩ := exists_real hz
  obtain rfl := (H.mem_func hγ1).mp k₁
  obtain rfl := (H.mem_func hβ1).mp k₂
  exact ⟨β, hβδ, s, ks, k₃, ⟨ξ, mem_trans_aleph1 hδ1 hξ hη, k₄⟩, z, kz, (h₀' _ _ kz kw).mp k₅,
    (h₁' _ _ kz ks).mp k₆, (hΦ' _ _ kg kz n).mp k₇⟩

/-- Finitely many old trees belong to one earlier stage. -/
theorem exists_common (hα : α ∈ aleph1In V) (h0 : ∅ ∈ α) {p : ℕ → Set Str}
    (hp : ∀ i, p i ∈ Set.range (oldTree (G α))) (hpf : Finitary p) :
    ∃ β ∈ α, ∀ i, p i ∈ Trees U β := by
  obtain ⟨L, hL⟩ := hpf
  obtain ⟨β, hβ, -, h⟩ := exists_bound hα (P := fun j γ ↦ p j ∈ Trees U γ)
    (fun j β hβ γ hγ hβγ h ↦ H.trees_mono (mem_aleph1_trans hγ hα) hβγ h) h0 L fun j _ ↦ by
      obtain ⟨a, ha⟩ := hp j
      exact ha ▸ H.exists_of_old hα h0 a
  refine ⟨β, hβ, fun i ↦ ?_⟩
  rcases Nat.lt_or_ge i L with hi | hi
  · exact h i hi
  · exact hL i hi ▸ (H.admissible (mem_aleph1_trans hβ hα)).full

/-- Common subtrees of two finitary tuples belong to one stage. -/
private theorem exists_common_compat {p d : ℕ → Set Str} (hp : Finitary p) (hd : Finitary d)
    (h : ∀ i, Compat (AllTrees V U) (p i) (d i)) :
    ∃ β ∈ aleph1In V, ∀ i, Compat (Trees U β) (p i) (d i) := by
  classical
  obtain ⟨L, hL⟩ := hp
  obtain ⟨L', hL'⟩ := hd
  choose R hR h₁ h₂ using h
  obtain ⟨β, hβ, -, h⟩ := H.exists_stage (p := fun i ↦ if i < max L L' then R i else Set.univ)
    (fun i ↦ by split_ifs; exacts [hR i, H.admissible_all.full])
    ⟨max L L', fun i hi ↦ ite_eq_right (by omega)⟩ zero_mem_aleph1
  refine ⟨β, hβ, fun i ↦ ⟨_, h i, ?_⟩⟩
  split_ifs with hi
  · exact ⟨h₁ i, h₂ i⟩
  · exact ⟨(hL i (by omega)).superset, (hL' i (by omega)).superset⟩

/-- **Every predense set is sealed.** A predense set of finitary tuples contains the nonempty rows
of a sequence which belongs to a stage. -/
theorem exists_sealed {D : ZFSet.{u}} (hD : D ∈ V)
    (hDf : ∀ S ∈ reals V, natSet S ∈ D → Finitary (tupleOf S))
    (h : ∀ p : ℕ → Set Str, (∀ i, p i ∈ AllTrees V U) → Finitary p →
      ∃ S ∈ reals V, natSet S ∈ D ∧ ∀ i, Compat (AllTrees V U) (p i) (tupleOf S i))
    {C : ZFSet.{u}} (hC : C ∈ V) (hCc : IsClubIn V C) :
    ∃ α ∈ C, α ∈ aleph1In V ∧ SealedAt U α (fun n ↦ tupleOf (guess (G α) n)) ∧
      ∀ n, guess (G α) n = ∅ ∨ natSet (guess (G α) n) ∈ D := by
  obtain ⟨C', hC', hCc', hrefl⟩ := H.exists_club (Q := fun g z n ↦ ∀ q : List ℕ, encode q = n →
      ∀ j, ∃ r, (∀ t, t ∈ treeOf (row z 0) r → ∀ r', q[j]? = some r' → t ∈ treeOf g r') ∧
        ∀ t, t ∈ treeOf (row z 0) r → t ∈ tupleOf (row z 1) j) (by
      simp only [treeOf, tupleOf, row, Set.mem_ofPred_eq]
      uarith [Primrec₂.natPair]) hD fun γ hγ n ↦ by
    by_cases hn : ∃ q : List ℕ, encode q = n
    · obtain ⟨q, rfl⟩ := hn
      obtain ⟨S, hS, hSD, hc⟩ := h _ (fun i ↦ ⟨γ, hγ, entry_mem (H.admissible hγ) q i⟩)
        (finitary_entry _ q)
      obtain ⟨β, hβ, hc⟩ := H.exists_common_compat (finitary_entry _ q) (hDf S hS hSD) hc
      refine ⟨β, hβ, S, hS, hSD, fun z _ h₀ h₁ q' hq j ↦ ?_⟩
      obtain rfl := encode_injective hq
      obtain ⟨_, ⟨a, rfl⟩, k₁, k₂⟩ := hc j
      exact ⟨a, h₀ ▸ k₁, h₀ ▸ h₁ ▸ k₂⟩
    · obtain ⟨S, hS, hSD, -⟩ := h (fun _ ↦ Set.univ) (fun _ ↦ H.admissible_all.full)
        ⟨0, fun _ _ ↦ rfl⟩
      exact ⟨γ, hγ, S, hS, hSD, fun _ _ _ _ q hq ↦ (hn ⟨q, hq⟩).elim⟩
  obtain ⟨α, hα, hα1, hg₁, hg₂⟩ := H.guessed D hD _ (inter_mem hC hC')
    (isClubIn_inter hC hC' hCc hCc')
  obtain ⟨hαC, hα⟩ := ZFSet.mem_inter.mp hα
  obtain ⟨h0, hrefl⟩ := hrefl α hα
  refine ⟨α, hαC, hα1, ?_, hg₂⟩
  have hJ := admI_iff.mp (H.admI_old hα1)
  obtain ⟨m, hm⟩ := (H.isNext hα1).guessed ((preI_iff hJ).mpr fun p hp hpf ↦ by
    obtain ⟨γ, hγ, hpγ⟩ := H.exists_common hα1 h0 hp hpf
    obtain ⟨q, hq⟩ := exists_entry hpγ hpf
    obtain ⟨β, hβ, S, hS, hSD, ⟨ξ, hξ, hSξ⟩, z, -, hz₀, hz₁, hQ⟩ := hrefl γ hγ (encode q)
    obtain ⟨k, hk⟩ := hg₁ S hS hSD ξ hξ hSξ
    refine ⟨k, fun j ↦ ?_⟩
    obtain ⟨a, k₁, k₂⟩ := hQ q rfl j
    rw [hz₀] at k₁ k₂
    rw [hz₁, ← hk] at k₂
    exact ⟨_, H.trees_subset_old hα1 hβ ⟨a, rfl⟩, hq j ▸ k₁, k₂⟩)
  exact ⟨m, funext fun k ↦ funext fun i ↦ Set.ext (hm k i)⟩

/-- **Every tree contains points of arbitrarily late stages.** -/
theorem exists_pt {T : Set Str} (hT : T ∈ AllTrees V U) (hβ : β ∈ aleph1In V) :
    ∃ α ∈ aleph1In V, β ∈ α ∧ InBody T (pt U α) := by
  obtain ⟨γ, hγ, a, rfl⟩ := hT
  have hA := ar_mem (H.real hγ)
  let S : Set ℕ := {n | ∃ t : Str, n = encode ((0 : ℕ), t) ∧ encode ((0 : ℕ), a, t) ∈ U γ}
  have hS : S ∈ reals V := mem_of_ar (by
    simp only [S, Set.mem_ofPred_eq]
    have h𝒩 := arithClosed_reals (V := V)
    arith h𝒩 [hA])
  have hS0 (t : Str) : encode ((0 : ℕ), t) ∈ S ↔ t ∈ treeOf (U γ) a := by
    constructor
    · rintro ⟨t', he, h⟩
      obtain ⟨-, rfl⟩ := Prod.mk.inj (encode_injective he)
      exact h
    · exact fun h ↦ ⟨t, rfl, h⟩
  obtain ⟨ξ, hξ, hSξ⟩ := H.exists_index hS
  have hη := union_mem_aleph1In (succ_mem_aleph1 (union_mem_aleph1In hβ hγ)) (succ_mem_aleph1 hξ)
  obtain ⟨c₁, c₂⟩ := isClubIn_above (M := V) (succ_mem_aleph1 hβ)
  obtain ⟨c₃, c₄⟩ := isClubIn_above (M := V) (succ_mem_aleph1 hγ)
  obtain ⟨c₅, c₆⟩ := isClubIn_above (M := V) hξ
  obtain ⟨α, hα, hα1, hg₁, hg₂⟩ := H.guessed _ (singleton_mem (show natSet.{u} S ∈ V from hS)) _
    (inter_mem c₁ (inter_mem c₃ c₅)) (isClubIn_inter c₁ (inter_mem c₃ c₅) c₂
      (isClubIn_inter c₃ c₅ c₄ c₆))
  simp only [ZFSet.mem_inter, ZFSet.mem_sep] at hα
  have hβα : β ∈ α := mem_trans_aleph1 hα1 (ZFSet.mem_insert _ _) hα.1.2
  have hγα : γ ∈ α := mem_trans_aleph1 hα1 (ZFSet.mem_insert _ _) hα.2.1.2
  obtain ⟨k, hk⟩ := hg₁ S hS (ZFSet.mem_singleton.mpr rfl) ξ hα.2.2.2 hSξ
  obtain ⟨b, hb⟩ := H.trees_subset_old hα1 hγα ⟨a, rfl⟩
  obtain ⟨k', b', h₁, h₂⟩ := (H.isNext hα1).request ⟨k, b, fun t ↦ by
    rw [hb, ← hS0, ← hk]
    rfl⟩
  have hk' : guess (G α) k' = S := by
    refine natSet_inj (ZFSet.mem_singleton.mp ((hg₂ k').resolve_left fun h ↦ ?_))
    have := (h₁ []).mpr ((H.admI_old hα1).1 b')
    simp [guessFam, h] at this
  refine ⟨α, hα1, hβα, fun n ↦ (hS0 _).mp ?_⟩
  rw [← hk']
  exact (h₁ _).mpr (h₂ _ ((H.mem_pointOf hα1).mpr ⟨n, rfl⟩))

/-- **The common points of two incompatible trees belong to an initial part of the stages.** -/
theorem exists_bound_of_not_compat {p q : Set Str} (hp : p ∈ AllTrees V U) (hq : q ∈ AllTrees V U)
    (hpq : ¬ Compat (AllTrees V U) p q) : ∃ α ∈ aleph1In V, ∀ ν ∈ aleph1In V, α ∈ ν →
      ¬ (InBody p (pt U ν) ∧ InBody q (pt U ν)) := by
  have hcl := fun t ht ↦ (H.admissible_all.perfect p hp).closed t ht
  have hcl' := fun t ht ↦ (H.admissible_all.perfect q hq).closed t ht
  let K : Set ℕ := {n | ∃ t : Str, n = encode t ∧ t ∈ p ∧ t ∈ q}
  have hKi (t : Str) : encode t ∈ K ↔ t ∈ p ∧ t ∈ q :=
    ⟨fun ⟨t', he, h⟩ ↦ encode_injective he ▸ h, fun h ↦ ⟨t, rfl, h⟩⟩
  have hK : K ∈ reals V := by
    obtain ⟨γ, hγ, a, rfl⟩ := hp
    obtain ⟨γ', hγ', a', rfl⟩ := hq
    have h₁ := ar_mem (H.real hγ)
    have h₂ := ar_mem (H.real hγ')
    refine mem_of_ar ?_
    simp only [K, treeOf, Set.mem_ofPred_eq]
    have h𝒩 := arithClosed_reals (V := V)
    arith h𝒩 [h₁, h₂]
  obtain ⟨D, hD, -, hDi⟩ := H.exists_set (Q := fun g z ↦ ∃ (a : ℕ) (t : Str), t ∈ treeOf g a ∧
      (∀ t', t' ∈ treeOf g a → Comparable t' t) ∧ encode t ∉ row z 1 ∧
        ∀ i t', t' ∈ tupleOf (row z 0) i ↔ (i = 0 → t' ∈ treeOf g a)) (by
      simp only [treeOf, tupleOf, row, Comparable, Set.mem_ofPred_eq]
      uarith [Primrec₂.natPair]) hK
  have hform {S : Set ℕ} (hS : S ∈ reals V) (h : natSet S ∈ D) : ∃ R ∈ AllTrees V U, ∃ t ∈ R,
      (∀ t' ∈ R, Comparable t' t) ∧ ¬ (t ∈ p ∧ t ∈ q) ∧ tupleOf S 0 = R ∧
        ∀ i, 1 ≤ i → tupleOf S i = Set.univ := by
    obtain ⟨α, hα, z, -, rfl, hz, a, t, h₁, h₂, h₃, h₄⟩ := (hDi S hS).mp h
    refine ⟨_, ⟨α, hα, a, rfl⟩, t, h₁, h₂, fun h ↦ h₃ (hz ▸ (hKi t).mpr h),
      Set.ext fun t' ↦ (h₄ 0 t').trans (by simp), fun i hi ↦ Set.eq_univ_of_forall fun t' ↦
        (h₄ i t').mpr fun h ↦ by omega⟩
  obtain ⟨c₁, c₂⟩ := isClubIn_above (M := V) zero_mem_aleph1
  obtain ⟨α, -, hα, hs, hg⟩ := H.exists_sealed hD (fun S hS h ↦ by
    obtain ⟨R, -, t, -, -, -, -, h⟩ := hform hS h
    exact ⟨1, h⟩) (fun P hP hPf ↦ by
      obtain ⟨α, hα, a, ha⟩ := hP 0
      -- a node of the first tree outside one of the two trees
      obtain ⟨t, ht, htp⟩ : ∃ t ∈ P 0, ¬ (t ∈ p ∧ t ∈ q) := by
        by_contra! hno
        exact hpq ⟨P 0, hP 0, fun t ht ↦ (hno t ht).1, fun t ht ↦ (hno t ht).2⟩
      obtain ⟨b, hb⟩ := (H.admissible hα).below _ ⟨a, rfl⟩ t (ha ▸ ht)
      rw [ha] at hb
      have hA := ar_mem (H.real hα)
      let S := codeTuple fun i ↦ {t' | i = 0 → t' ∈ treeOf (U α) b}
      have hS : S ∈ reals V := codeTuple_mem (by
        simp only [treeOf, Set.mem_ofPred_eq]
        have h𝒩 := arithClosed_reals (V := V)
        arith h𝒩 [hA])
      obtain ⟨z, hz, hz₀, hz₁⟩ := exists_join hS hK
      refine ⟨S, hS, (hDi S hS).mpr ⟨α, hα, z, hz, hz₀, hz₁, b, t, hb ▸ ⟨ht, .inl List.prefix_rfl⟩,
        fun t' ht' ↦ (hb ▸ ht' : t' ∈ below (P 0) t).2, fun h ↦ htp ((hKi t).mp (hz₁ ▸ h)),
        fun i t' ↦ ?_⟩, fun i ↦ ?_⟩
      · rw [hz₀]
        exact Set.ext_iff.mp (congrFun (tupleOf_codeTuple _) i) t'
      · rw [show tupleOf S i = _ from congrFun (tupleOf_codeTuple _) i]
        by_cases hi : i = 0
        · subst hi
          exact ⟨_, ⟨α, hα, b, rfl⟩, hb ▸ below_subset, fun _ h _ ↦ h⟩
        · exact ⟨P i, hP i, subset_rfl, fun _ _ h ↦ (hi h).elim⟩) c₁ c₂
  refine ⟨α, hα, fun ν hν hαν ⟨h₁, h₂⟩ ↦ ?_⟩
  obtain ⟨k, hk, -⟩ := H.exists_row hα hs {0} (ν := fun _ ↦ ν) (by simpa using ⟨hν, hαν⟩) (by simp)
  have hk := hk 0 (by simp)
  have hkS : guess (G α) k ∈ reals V := by
    have hA := ar_mem (H.stage α hα).1
    refine mem_of_ar ?_
    simp only [guess, row, Set.mem_ofPred_eq]
    have h𝒩 := arithClosed_reals (V := V)
    arith h𝒩 [hA, Primrec₂.natPair]
  obtain ⟨R, -, t, -, hc, htp, hR, -⟩ := hform hkS ((hg k).resolve_left fun h ↦ by
    have := hk 0
    simp [h, tupleOf] at this)
  rw [hR] at hk
  have ht := ((hc _ (hk t.length)).prefix_of_length (by simp)).eq_of_length (by simp)
  exact htp (ht ▸ ⟨h₁ _, h₂ _⟩)

/-- **The Sacks property.** Let `X` code a tuple of trees of length `l`, a sequence of predense sets
of finitary tuples, and bounds which tend to infinity. Then there is a smaller tuple of trees which
is covered by finite subsets whose sizes satisfy the bounds. -/
theorem exists_served {X : Set ℕ} (hX : X ∈ reals V) {l : ℕ}
    (hl : ∀ l', encode ((0 : ℕ), l') ∈ X ↔ l' = l)
    (hT : ∀ i < l, reqTree X i ∈ AllTrees V U)
    (hB : ∀ j, Predense (AllTrees V U) (reqFam X j)) (hBf : ∀ j k, Finitary (reqFam X j k))
    (h₁ : ∀ j, ∃ v, Bd X j v ∧ 1 ≤ v) (h₂ : ∀ j v v', Bd X j v → Bd X j v' → v = v')
    (h₃ : ∀ N, ∃ n, ∀ j v, n ≤ j → Bd X j v → N ≤ v) :
    ∃ α ∈ aleph1In V, Served (U α) X l := by
  classical
  obtain ⟨C, hC, hCc, hrefl⟩ := H.exists_club (D := {natSet X})
    (Q := fun g z n ↦ ∀ (j : ℕ) (q : List ℕ), encode (j, q) = n → ∃ k, ∀ i, ∃ a,
      (∀ t, t ∈ treeOf (row z 0) a → ∀ r', q[i]? = some r' → t ∈ treeOf g r') ∧
        ∀ t, t ∈ treeOf (row z 0) a → t ∈ reqFam (row z 1) j k i) (by
      simp only [treeOf, reqFam, row, Set.mem_ofPred_eq]
      uarith [Primrec₂.natPair]) (singleton_mem (show natSet.{u} X ∈ V from hX)) fun γ hγ n ↦ by
    by_cases hn : ∃ x : ℕ × List ℕ, encode x = n
    · obtain ⟨⟨j, q⟩, rfl⟩ := hn
      obtain ⟨k, hc⟩ := hB j _ (fun i ↦ ⟨γ, hγ, entry_mem (H.admissible hγ) q i⟩)
        (finitary_entry _ q)
      obtain ⟨β, hβ, hc⟩ := H.exists_common_compat (finitary_entry _ q) (hBf j k) hc
      refine ⟨β, hβ, X, hX, ZFSet.mem_singleton.mpr rfl, fun z _ hz₀ hz₁ j' q' hq ↦ ⟨k, fun i ↦ ?_⟩⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective hq)
      obtain ⟨_, ⟨a, rfl⟩, k₁, k₂⟩ := hc i
      exact ⟨a, hz₀ ▸ k₁, hz₀ ▸ hz₁ ▸ k₂⟩
    · exact ⟨γ, hγ, X, hX, ZFSet.mem_singleton.mpr rfl,
        fun _ _ _ _ j q hq ↦ (hn ⟨(j, q), hq⟩).elim⟩
  obtain ⟨γ, hγ, -, hTγ⟩ := H.exists_stage (p := fun i ↦ if i < l then reqTree X i else Set.univ)
    (fun i ↦ by split_ifs with hi; exacts [hT i hi, H.admissible_all.full])
    ⟨l, fun i hi ↦ ite_eq_right (by omega)⟩ zero_mem_aleph1
  obtain ⟨ξ, hξ, hXξ⟩ := H.exists_index hX
  obtain ⟨c₁, c₂⟩ := isClubIn_above (M := V) hγ
  obtain ⟨c₃, c₄⟩ := isClubIn_above (M := V) hξ
  obtain ⟨α, hα, hα1, hg₁, hg₂⟩ := H.guessed _ (singleton_mem (show natSet.{u} X ∈ V from hX)) _
    (inter_mem hC (inter_mem c₁ c₃)) (isClubIn_inter hC (inter_mem c₁ c₃) hCc
      (isClubIn_inter c₁ c₃ c₂ c₄))
  simp only [ZFSet.mem_inter, ZFSet.mem_sep] at hα
  obtain ⟨h0, hrefl⟩ := hrefl α hα.1
  obtain ⟨k, hk⟩ := hg₁ X hX (ZFSet.mem_singleton.mpr rfl) ξ hα.2.2.2 hXξ
  have hJ := admI_iff.mp (H.admI_old hα1)
  have hvalid : Valid (oldTree (G α)) X l := by
    refine ⟨(hl l).mpr rfl, fun i hi ↦ ?_, fun j ↦ (preI_iff hJ).mpr fun p hp hpf ↦ ?_, h₁, h₂, h₃⟩
    · have := hTγ i
      rw [ite_eq_left hi] at this
      obtain ⟨a, ha⟩ := H.trees_subset_old hα1 hα.2.1.2 this
      exact ⟨a, fun t ↦ ha ▸ Iff.rfl⟩
    · obtain ⟨γ, hγ, hpγ⟩ := H.exists_common hα1 h0 hp hpf
      obtain ⟨q, hq⟩ := exists_entry hpγ hpf
      obtain ⟨β, hβ, S, hS, hSD, -, z, -, hz₀, hz₁, hQ⟩ := hrefl γ hγ (encode (j, q))
      obtain rfl := natSet_inj (ZFSet.mem_singleton.mp hSD)
      obtain ⟨n, hn⟩ := hQ j q rfl
      refine ⟨n, fun i ↦ ?_⟩
      obtain ⟨a, k₁, k₂⟩ := hn i
      rw [hz₀] at k₁ k₂
      rw [hz₁] at k₂
      exact ⟨_, H.trees_subset_old hα1 hβ ⟨a, rfl⟩, hq i ▸ k₁, k₂⟩
  obtain ⟨k', l', hv, hs⟩ := (H.isNext hα1).sacks ⟨k, l, hk ▸ hvalid⟩
  have hk' : guess (G α) k' = X :=
    natSet_inj (ZFSet.mem_singleton.mp ((hg₂ k').resolve_left fun h ↦ by
      have := hv.1
      simp [h] at this))
  rw [hk'] at hv hs
  obtain rfl := (hl l').mp hv.1
  exact ⟨α, hα1, hs⟩

end IsSystem

end TopologyByExample.Forcing.EightModels
