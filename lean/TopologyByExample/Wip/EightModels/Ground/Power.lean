/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.Sealing
public import TopologyByExample.Forcing.Layer015
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# The finite powers of the family of perfect trees

The family of perfect trees given by a sequence of stages is a partial order in the ground model. We
define its finite powers and show that they satisfy the countable chain condition, and that every
predense set in a finite power contains, up to a countable set of points, all tuples of different
points.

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

variable {V : Set ZFSet.{u}} [TransitiveModel V] {ι r : ZFSet.{u}} {G U : ZFSet.{u} → Set ℕ}
  {n : ℕ} {S S' : Set ℕ}

/-- The set `S` codes a tuple of trees whose entries with index at least `n` are the full tree. -/
structure IsCond (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) (n : ℕ)
    (S : Set ℕ) : Prop where
  real : S ∈ reals V
  tree : ∀ i, tupleOf S i ∈ AllTrees V U
  full : ∀ i, n ≤ i → tupleOf S i = Set.univ
  code : S = codeTuple (tupleOf S)

theorem IsCond.finitary (h : IsCond V U n S) : Finitary (tupleOf S) := ⟨n, h.full⟩

/-- Inclusion of codes is inclusion of all entries. -/
theorem IsCond.subset_iff (h : IsCond V U n S) :
    S ⊆ S' ↔ ∀ i, tupleOf S i ⊆ tupleOf S' i := by
  refine ⟨fun hs i t ht ↦ hs ht, fun hs m hm ↦ ?_⟩
  rw [h.code] at hm
  obtain ⟨i, t, rfl, ht⟩ := hm
  exact hs i ht

omit [TransitiveModel V] in
private theorem natSet_subset_iff : natSet.{u} S ⊆ natSet S' ↔ S ⊆ S' := by
  refine ⟨fun h m hm ↦ zfNat_mem_natSet.mp (h (zfNat_mem_natSet.mpr hm)), fun h z hz ↦ ?_⟩
  obtain ⟨-, m, hm, rfl⟩ := ZFSet.mem_sep.mp hz
  exact zfNat_mem_natSet.mpr (h hm)

private theorem real_mem (hS : S ∈ reals V) : natSet.{u} S ∈ powersetIn V ZFSet.omega :=
  (mem_powersetIn omega_mem).mpr ⟨hS, natSet_subset S⟩

namespace IsSystem

variable (H : IsSystem V ι r G U)

include H

/-- A tuple of trees is coded by a condition. -/
theorem isCond_codeTuple {p : ℕ → Set Str} (hp : ∀ i, p i ∈ AllTrees V U)
    (hn : ∀ i, n ≤ i → p i = Set.univ) : IsCond V U n (codeTuple p) := by
  refine ⟨?_, by simpa using hp, by simpa using hn, by simp⟩
  obtain ⟨γ, hγ, -, h⟩ := H.exists_stage hp ⟨n, hn⟩ zero_mem_aleph1
  obtain ⟨q, hq⟩ := exists_entry h ⟨n, hn⟩
  obtain rfl : (entry (treeOf (U γ)) q) = p := funext hq
  refine codeTuple_mem ?_
  have hA : Ar (reals V) fun n : ℕ ↦ n ∈ U γ := by
    unfold Ar
    simpa using H.real hγ
  have h𝒩 := arithClosed_reals (V := V)
  simp only [entry, treeOf, Set.mem_ofPred_eq]
  arith h𝒩 [hA]

/-- The conditions form a set of the model. -/
theorem exists_conditions (n : ℕ) : ∃ P ∈ V, P ⊆ powersetIn V ZFSet.omega ∧
    ∀ S, natSet S ∈ P ↔ IsCond V U n S := by
  obtain ⟨P, hP, hPs, hPi⟩ := H.exists_set (K := ∅) (Q := fun g z ↦ ∃ q : List ℕ,
      q.length ≤ n ∧ (∀ m, m ∈ row z 0 → ∃ (i : ℕ) (t : Str), m = encode (i, t)) ∧
        ∀ i t, t ∈ tupleOf (row z 0) i ↔ ∀ r', q[i]? = some r' → t ∈ treeOf g r') (by
      simp only [tupleOf, treeOf, row, Set.mem_ofPred_eq]
      uarith [Primrec₂.natPair]) (by
        have h𝒩 := arithClosed_reals (V := V)
        have := h𝒩.inter h𝒩.zero (h𝒩.compl h𝒩.zero)
        simpa using this)
  refine ⟨P, hP, hPs, fun S ↦ ⟨fun h ↦ ?_, fun h ↦ (hPi S h.real).mpr ?_⟩⟩
  · have hS : S ∈ reals V := ((mem_powersetIn omega_mem).mp (hPs h)).1
    obtain ⟨α, hα, z, -, rfl, -, q, hqn, hc, hq⟩ := (hPi S hS).mp h
    have he (i : ℕ) : tupleOf (row z 0) i = entry (treeOf (U α)) q i := Set.ext (hq i)
    refine ⟨hS, fun i ↦ ⟨α, hα, he i ▸ entry_mem (H.admissible hα) q i⟩, fun i hi ↦ ?_,
      Set.ext fun m ↦ ⟨fun hm ↦ ?_, ?_⟩⟩
    · rw [he, entry_of_none (List.getElem?_eq_none (by omega))]
    · obtain ⟨i, t, rfl⟩ := hc m hm
      exact ⟨i, t, rfl, hm⟩
    · rintro ⟨i, t, rfl, ht⟩
      exact ht
  · obtain ⟨γ, hγ, -, hT⟩ := H.exists_stage h.tree h.finitary zero_mem_aleph1
    choose a ha using hT
    have h𝒩 := arithClosed_reals (V := V)
    have hA : Ar (reals V) fun n : ℕ ↦ n ∈ S := by
      unfold Ar
      simpa using h.real
    let z : Set ℕ := {m | m.unpair.1 = 0 ∧ m.unpair.2 ∈ S}
    have hz : Ar (reals V) fun n : ℕ ↦ n ∈ z := by
      simp only [z, Set.mem_ofPred_eq]
      arith h𝒩 [hA, Primrec.unpair]
    have hz₀ : row z 0 = S := by ext m; simp [z, row]
    refine ⟨γ, hγ, z, by simpa [Ar] using hz, hz₀, by ext m; simp [z, row],
      (List.range n).map a, by simp, fun m hm ↦ ?_, fun i t ↦ ?_⟩
    · rw [hz₀, h.code] at hm
      obtain ⟨i, t, rfl, -⟩ := hm
      exact ⟨i, t, rfl⟩
    · rw [hz₀]
      rcases Nat.lt_or_ge i n with hi | hi
      · simp [List.getElem?_range hi, ha]
      · simp [h.full i hi, hi]

/-- The set of conditions of the power with exponent `n`. -/
noncomputable def conditions (n : ℕ) : ZFSet.{u} := (H.exists_conditions n).choose

theorem conditions_mem (n : ℕ) : H.conditions n ∈ V := (H.exists_conditions n).choose_spec.1

theorem mem_conditions : natSet S ∈ H.conditions n ↔ IsCond V U n S :=
  (H.exists_conditions n).choose_spec.2.2 S

theorem exists_isCond {x : ZFSet.{u}} (hx : x ∈ H.conditions n) :
    ∃ S, IsCond V U n S ∧ natSet S = x := by
  have h := (mem_powersetIn omega_mem).mp ((H.exists_conditions n).choose_spec.2.1 hx)
  obtain ⟨S, rfl⟩ := exists_natSet h.2
  exact ⟨S, H.mem_conditions.mp hx, rfl⟩

/-- **The power with exponent `n` of the family of perfect trees.** The conditions are the codes of
tuples, ordered by inclusion. -/
noncomputable def power (n : ℕ) : ForcingPoset V where
  P := H.conditions n
  le := ZFSet.pairSep (fun x y ↦ x ⊆ y) (H.conditions n) (H.conditions n)
  one := natSet (codeTuple fun _ ↦ Set.univ)
  P_mem := H.conditions_mem n
  le_mem := by
    have h := H.conditions_mem n
    exact pairSep_mem (by zfdef) h h
  one_mem := trans (H.conditions_mem n) (H.mem_conditions.mpr
    (H.isCond_codeTuple (fun _ ↦ H.admissible_all.full) fun _ _ ↦ rfl))
  one_mem_P := H.mem_conditions.mpr
    (H.isCond_codeTuple (fun _ ↦ H.admissible_all.full) fun _ _ ↦ rfl)
  le_subset := fun z hz ↦ by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  le_refl := fun p hp ↦ ZFSet.mem_pairSep.mpr ⟨p, hp, p, hp, rfl, fun _ h ↦ h⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨x, hx, y, hy, he, hxy⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨y', hy', z, hz, he', hyz⟩ := ZFSet.mem_pairSep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ZFSet.mem_pairSep.mpr ⟨_, hx, _, hz, rfl, fun _ h ↦ hyz (hxy h)⟩
  le_one := fun p hp ↦ by
    obtain ⟨S, hS, rfl⟩ := H.exists_isCond hp
    exact ZFSet.mem_pairSep.mpr ⟨_, hp, _, H.mem_conditions.mpr
      (H.isCond_codeTuple (fun _ ↦ H.admissible_all.full) fun _ _ ↦ rfl), rfl,
      natSet_subset_iff.mpr (hS.subset_iff.mpr fun i ↦ by simp)⟩

theorem mem_power : natSet S ∈ (H.power n).P ↔ IsCond V U n S := H.mem_conditions

/-- The order of the power is inclusion of all entries. -/
theorem power_le_iff (hS : IsCond V U n S) (hS' : IsCond V U n S') :
    (H.power n).Le (natSet S) (natSet S') ↔ ∀ i, tupleOf S i ⊆ tupleOf S' i := by
  rw [← hS.subset_iff, ← natSet_subset_iff.{u}]
  constructor
  · intro h
    obtain ⟨x, -, y, -, he, hxy⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hxy
  · exact fun h ↦ ZFSet.mem_pairSep.mpr
      ⟨_, H.mem_conditions.mpr hS, _, H.mem_conditions.mpr hS', rfl, h⟩

/-- Compatibility in the power is compatibility of all entries. -/
theorem power_compat_iff (hS : IsCond V U n S) (hS' : IsCond V U n S') :
    (H.power n).Compat (natSet S) (natSet S') ↔
      ∀ i, Compat (AllTrees V U) (tupleOf S i) (tupleOf S' i) := by
  constructor
  · rintro ⟨x, hx, h₁, h₂⟩ i
    obtain ⟨R, hR, rfl⟩ := H.exists_isCond hx
    exact ⟨_, hR.tree i, (H.power_le_iff hR hS).mp h₁ i, (H.power_le_iff hR hS').mp h₂ i⟩
  · intro h
    choose R hR h₁ h₂ using h
    have hc := H.isCond_codeTuple (n := n) (p := fun i ↦ if i < n then R i else Set.univ)
      (fun i ↦ by split_ifs; exacts [hR i, H.admissible_all.full])
      fun i hi ↦ ite_eq_right (by omega)
    refine ⟨_, H.mem_power.mpr hc, (H.power_le_iff hc hS).mpr fun i ↦ ?_,
      (H.power_le_iff hc hS').mpr fun i ↦ ?_⟩
    · rw [tupleOf_codeTuple]
      split_ifs with hi
      · exact h₁ i
      · exact (hS.full i (by omega)).superset
    · rw [tupleOf_codeTuple]
      split_ifs with hi
      · exact h₂ i
      · exact (hS'.full i (by omega)).superset

/-- **Every predense set of a power is sealed.** It has a countable subset `D'` in the model which
is predense, and after some stage every tuple of different points is contained in a member of
`D'`. -/
theorem exists_sealed_power {D : ZFSet.{u}} (hD : D ∈ V) (hDP : D ⊆ (H.power n).P)
    (h : ∀ p ∈ (H.power n).P, ∃ d ∈ D, (H.power n).Compat p d) :
    ∃ D' ∈ V, D' ⊆ D ∧ IsCountableIn V D' ∧
      (∀ p ∈ (H.power n).P, ∃ d ∈ D', (H.power n).Compat p d) ∧
      ∃ α ∈ aleph1In V, ∀ ν : ℕ → ZFSet.{u}, (∀ i < n, ν i ∈ aleph1In V ∧ α ∈ ν i) →
        (∀ i < n, ∀ j < n, ν i = ν j → i = j) →
          ∃ S, natSet S ∈ D' ∧ ∀ i < n, InBody (tupleOf S i) (pt U (ν i)) := by
  classical
  have hω := omega_mem (M := V)
  have hcond {S : Set ℕ} (hS : natSet S ∈ D) : IsCond V U n S := H.mem_power.mp (hDP hS)
  obtain ⟨c₁, c₂⟩ := isClubIn_above (M := V) zero_mem_aleph1
  obtain ⟨α, -, hα, hs, hg⟩ := H.exists_sealed hD (fun S _ hS ↦ (hcond hS).finitary)
    (fun p hp hpf ↦ by
      have hc := H.isCond_codeTuple (n := n) (p := fun i ↦ if i < n then p i else Set.univ)
        (fun i ↦ by split_ifs; exacts [hp i, H.admissible_all.full])
        fun i hi ↦ ite_eq_right (by omega)
      obtain ⟨d, hd, hcd⟩ := h _ (H.mem_power.mpr hc)
      obtain ⟨S, hS, rfl⟩ := H.exists_isCond (hDP hd)
      refine ⟨S, hS.real, hd, fun i ↦ ?_⟩
      have := (H.power_compat_iff hc hS).mp hcd i
      rw [tupleOf_codeTuple] at this
      split_ifs at this with hi
      · exact this
      · exact ⟨p i, hp i, subset_rfl, hS.full i (by omega) ▸ Set.subset_univ _⟩) c₁ c₂
  -- the rows of the guess
  obtain ⟨E, hE, hEi⟩ : ∃ E ∈ V, ∀ m (S : Set ℕ), S ∈ reals V →
      (ZFSet.pair (zfNat m) (natSet S) ∈ E ↔ guess (G α) m = S) := by
    obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := V)
      (f := fun m k ↦ Nat.pair (Nat.pair 1 m) k)
      (Primrec₂.natPair.comp (Primrec₂.natPair.comp (.const 1) .fst) .snd)
    have hG : natSet.{u} (G α) ∈ V := (H.stage α hα).1
    refine ⟨ZFSet.pairSep (fun x s ↦ ∀ k ∈ ZFSet.omega.{u}, k ∈ s ↔ ∃ q ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair x k) q ∈ π ∧ q ∈ natSet (G α)) ZFSet.omega
      (powersetIn V ZFSet.omega), pairSep_mem (by zfdef) hω (powersetIn_mem hω), fun m S hS ↦ ?_⟩
    have key : (∀ k ∈ ZFSet.omega.{u}, k ∈ natSet S ↔ ∃ q ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair (zfNat m) k) q ∈ π ∧ q ∈ natSet (G α)) ↔ guess (G α) m = S := by
      constructor
      · intro h
        ext k
        have := h _ (zfNat_mem_omega k)
        simp only [exists_nat, hpi, zfNat_mem_natSet, exists_eq_left] at this
        exact this.symm
      · rintro rfl k hk
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        simp only [exists_nat, hpi, zfNat_mem_natSet, exists_eq_left]
        exact Iff.rfl
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact key.mp h
    · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega m, _, real_mem hS, rfl, key.mpr h⟩
  let D' := ZFSet.sep (fun d ↦ ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair m d ∈ E) D
  have hD' : D' ∈ V := sep_mem_of_definable (by zfdef) hD
  have hrow {k : ℕ} (hk : ∃ i, [] ∈ tupleOf (guess (G α) k) i) :
      natSet (guess (G α) k) ∈ D' := by
    have hd := (hg k).resolve_left fun he ↦ by
      simp [he, tupleOf] at hk
    exact ZFSet.mem_sep.mpr ⟨hd, _, zfNat_mem_omega k, (hEi k _ (hcond hd).real).mpr rfl⟩
  refine ⟨D', hD', ZFSet.sep_subset, ?_, fun p hp ↦ ?_, α, hα, fun ν hν hinj ↦ ?_⟩
  · refine CccPrecaliber.isCountableIn_of_injective hD' hω isCountableIn_omega
      (R := fun m d ↦ ZFSet.pair m d ∈ E) (by zfdef) (fun d hd ↦ (ZFSet.mem_sep.mp hd).2)
      fun m hm d hd d' hd' h₁ h₂ ↦ ?_
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨S, hS, rfl⟩ := H.exists_isCond (hDP (ZFSet.mem_sep.mp hd).1)
    obtain ⟨S', hS', rfl⟩ := H.exists_isCond (hDP (ZFSet.mem_sep.mp hd').1)
    rw [← (hEi m _ hS.real).mp h₁, ← (hEi m _ hS'.real).mp h₂]
  · obtain ⟨S, hS, rfl⟩ := H.exists_isCond hp
    obtain ⟨k, hk⟩ := H.predense hα hs _ hS.tree hS.finitary
    have hkD : natSet (guess (G α) k) ∈ D' := hrow ⟨0, by
      obtain ⟨R, hR, -, h⟩ := hk 0
      exact h (H.admissible_all.perfect R hR).nil⟩
    exact ⟨_, hkD, (H.power_compat_iff hS (hcond (ZFSet.mem_sep.mp hkD).1)).mpr hk⟩
  · obtain ⟨k, hk, hk'⟩ := H.exists_row hα hs (Finset.range n) (ν := ν)
      (fun i hi ↦ hν i (Finset.mem_range.mp hi)) fun i hi j hj ↦
        hinj i (Finset.mem_range.mp hi) j (Finset.mem_range.mp hj)
    exact ⟨_, hrow ⟨n, hk' n (by simp)⟩, fun i hi ↦ hk i (Finset.mem_range.mpr hi)⟩

/-- **The finite powers satisfy the countable chain condition.** -/
theorem hasCCC_power (n : ℕ) : HasCCC V (H.power n) := by
  intro A hA hAa
  have hP := (H.power n).P_mem
  have hle := (H.power n).le_mem
  let D := ZFSet.sep (fun s ↦ s ∈ A ∨ ∀ a ∈ A, ¬ ∃ c ∈ (H.power n).P,
    ZFSet.pair c s ∈ (H.power n).le ∧ ZFSet.pair c a ∈ (H.power n).le) (H.power n).P
  have hD : D ∈ V := sep_mem_of_definable (by zfdef) hP
  obtain ⟨D', hD', hsub, hc, hpre, -⟩ := H.exists_sealed_power hD ZFSet.sep_subset fun p hp ↦ by
    by_cases h : ∃ a ∈ A, (H.power n).Compat p a
    · obtain ⟨a, ha, h⟩ := h
      exact ⟨a, ZFSet.mem_sep.mpr ⟨hAa.1 ha, .inl ha⟩, h⟩
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun a ha h' ↦ h ⟨a, ha, h'⟩⟩, .refl hp⟩
  refine isCountableIn_of_subset hA hD' (fun a ha ↦ ?_) hc
  obtain ⟨d, hd, had⟩ := hpre a (hAa.1 ha)
  rcases (ZFSet.mem_sep.mp (hsub hd)).2 with hdA | hdA
  · by_contra hne
    exact hAa.2 a ha d hdA (fun he ↦ hne (he ▸ hd)) had
  · exact (hdA a ha had.symm).elim

/-- **The Sacks property of the finite powers.** Let `p i`, for `i < l`, be trees, let `B j` be
predense sequences of finitary tuples, and let the bounds `h j` tend to infinity, where all data
belong to the model. Then there are trees `T i ⊆ p i` and sets `F j` of at most `h j` rows such that
each tuple of nodes of the trees `T i` belongs to a row in `F j` of `B j`. -/
theorem exists_sacks {l : ℕ} {p : ℕ → Set Str} (hp : ∀ i < l, p i ∈ AllTrees V U)
    {B : ℕ → Family} (hB : ∀ j, Predense (AllTrees V U) (B j)) (hBf : ∀ j k, Finitary (B j k))
    (hBA : Ar (reals V) fun x : (ℕ × ℕ × ℕ) × Str ↦ x.2 ∈ B x.1.1 x.1.2.1 x.1.2.2) {h : ℕ → ℕ}
    (hh : Ar (reals V) fun x : ℕ × ℕ ↦ h x.1 = x.2) (hpos : ∀ j, 1 ≤ h j)
    (htop : ∀ N, ∃ m, ∀ j, m ≤ j → N ≤ h j) :
    ∃ T : ℕ → Set Str, (∀ i < l, T i ∈ AllTrees V U ∧ T i ⊆ p i) ∧ ∃ F : ℕ → List ℕ,
      ∀ j, (F j).length ≤ h j ∧ ∀ c : ℕ → Str, (∀ i < l, c i ∈ T i) →
        ∃ k ∈ F j, ∀ i < l, c i ∈ B j k i := by
  classical
  have h𝒩 := arithClosed_reals (V := V)
  have hpc := H.isCond_codeTuple (n := l) (p := fun i ↦ if i < l then p i else Set.univ)
    (fun i ↦ by split_ifs with hi; exacts [hp i hi, H.admissible_all.full])
    fun i hi ↦ ite_eq_right (by omega)
  obtain ⟨Q₁, k₁, e₁⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals V) Q ∧
      ∀ i t, t ∈ (if i < l then p i else Set.univ) ↔ Q (i, t) :=
    ⟨_, ar_tupleOf hpc.real, fun i t ↦ by rw [tupleOf_codeTuple]⟩
  obtain ⟨Q₂, k₂, e₂⟩ : ∃ Q : (ℕ × ℕ × ℕ) × Str → Prop, Ar (reals V) Q ∧
      ∀ j k i t, t ∈ B j k i ↔ Q ((j, k, i), t) := ⟨_, hBA, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Q₃, k₃, e₃⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals V) Q ∧ ∀ j v, h j = v ↔ Q (j, v) :=
    ⟨_, hh, fun _ _ ↦ Iff.rfl⟩
  let X : Set ℕ := {m | m = encode ((0 : ℕ), l) ∨
    (∃ (i : ℕ) (t : Str), m = encode ((1 : ℕ), i, t) ∧ Q₁ (i, t)) ∨
    (∃ (j k i : ℕ) (t : Str), m = encode ((2 : ℕ), (j, k, i), t) ∧ Q₂ ((j, k, i), t)) ∨
    ∃ j v : ℕ, m = encode ((3 : ℕ), j, v) ∧ Q₃ (j, v)}
  have hXA : Ar (reals V) fun m : ℕ ↦ m ∈ X := by
    simp only [X, Set.mem_ofPred_eq]
    arith h𝒩 [k₁, k₂, k₃]
  have hX : X ∈ reals V := by simpa [Ar] using hXA
  have x₀ (l' : ℕ) : encode ((0 : ℕ), l') ∈ X ↔ l' = l := by
    simp [X, encode_prod_val, Nat.pair_eq_pair]
  have x₁ (i : ℕ) (hi : i < l) : reqTree X i = p i := by
    ext t
    have := e₁ i t
    rw [ite_eq_left hi] at this
    rw [this]
    simp [reqTree, X, encode_prod_val, Nat.pair_eq_pair]
  have x₂ : reqFam X = B := by
    funext j k i
    ext t
    rw [e₂]
    simp [reqFam, X, encode_prod_val, Nat.pair_eq_pair]
  have x₃ (j v : ℕ) : Bd X j v ↔ h j = v := by
    rw [e₃]
    simp [Bd, X, encode_prod_val, Nat.pair_eq_pair]
  obtain ⟨α, hα, h₁, h₂⟩ := H.exists_served hX x₀ (fun i hi ↦ x₁ i hi ▸ hp i hi)
    (fun j ↦ x₂ ▸ hB j) (fun j k ↦ x₂ ▸ hBf j k) (fun j ↦ ⟨_, (x₃ j _).mpr rfl, hpos j⟩)
    (fun j v v' hv hv' ↦ ((x₃ _ _).mp hv).symm.trans ((x₃ _ _).mp hv')) fun N ↦ by
      obtain ⟨m, hm⟩ := htop N
      exact ⟨m, fun j v hj hv ↦ (x₃ _ _).mp hv ▸ hm j hj⟩
  choose F hF hFl hFc using h₂
  refine ⟨newOf (U α), fun i hi ↦ ?_, F, fun j ↦ ⟨hFl j _ ((x₃ _ _).mpr rfl), fun c hc ↦ ?_⟩⟩
  · obtain ⟨h₃, h₄, h₅⟩ := h₁ i hi
    obtain ⟨a, ha⟩ := h₅ [] h₄
    refine ⟨⟨α, hα, a, Set.ext fun t ↦ (ha t).trans ⟨And.left, fun ht ↦ ⟨ht, .inr ?_⟩⟩⟩,
      fun t ht ↦ x₁ i hi ▸ h₃ t ht⟩
    exact List.nil_prefix
  · obtain ⟨k, hk, h⟩ := hFc j ((List.range l).map c) (by simp) fun i w hw ↦ by
      obtain ⟨i', hi', rfl⟩ : ∃ i', i' < l ∧ i = i' :=
        ⟨i, by simpa using (List.getElem?_eq_some_iff.mp hw).1, rfl⟩
      simp only [List.getElem?_map, List.getElem?_range hi', Option.map_some,
        Option.some.injEq] at hw
      exact hw ▸ hc i hi'
    refine ⟨k, hk, fun i hi ↦ ?_⟩
    have := h i (c i) (by simp [List.getElem?_range hi])
    rwa [x₂] at this

end IsSystem

end TopologyByExample.Forcing.EightModels
