/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Width
public import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# Coding a subset of a sparse almost disjoint family

Consider sets `B i` of natural numbers for `i < ω₁`, decreasing modulo finite sets and such that
the gaps of some `B i` eventually exceed any given function, and infinite sets `A i`, almost
contained in `B i` and almost disjoint from the later `B j`. For `Y ⊆ ω₁` consider the finite
modifications of partial functions from `ω` to `2` whose domain is almost disjoint from some `B i`
and which on each `A i` are almost equal to `1` if `i ∈ Y` and to `0` otherwise. Forcing with
these functions makes the family `{A i : i ∈ Y}` relatively `F_σ` in the family of all `A i`.

The partial functions are represented by sets of finite binary sequences. A code `e` attaches a
sequence to each pair `(k, b)`, and a function is represented by the set of all sequences except
those attached to the pairs in its graph.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing

/-- The predicate holds for all but finitely many natural numbers. -/
def Ev (P : ZFSet.{u} → Prop) : Prop :=
  ∃ m ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, m ⊆ k → P k

/-- A predicate holds for almost all natural numbers in terms of the filter `atTop`. -/
theorem ev_iff {P : ZFSet.{u} → Prop} : Ev P ↔ ∀ᶠ k : ℕ in Filter.atTop, P (zfNat k) := by
  rw [Filter.eventually_atTop]
  constructor
  · rintro ⟨m, hm, h⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨m, fun k hk ↦ h _ (zfNat_mem_omega k) (zfNat_subset_iff.mpr hk)⟩
  · rintro ⟨m, h⟩
    refine ⟨_, zfNat_mem_omega m, fun k hk hmk ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact h k (zfNat_subset_iff.mp hmk)

/-- The function represented by `T` has the value `b` at `k`. -/
def Has (e T k b : ZFSet.{u}) : Prop :=
  ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair k (ZFSet.pair b s) ∈ e ∧ s ∉ T

/-- The function represented by `T` is not defined at `k`. -/
def Free (e T k : ZFSet.{u}) : Prop := ∀ b ∈ zfNat.{u} 2, ¬ Has e T k b

/-- The set `e` attaches different finite binary sequences to different pairs. -/
def IsCode (e : ZFSet.{u}) : Prop :=
  (∀ k ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ∃ s ∈ rndBinSeqs.{u},
    ZFSet.pair k (ZFSet.pair b s) ∈ e ∧ ∀ t ∈ rndBinSeqs.{u},
      ZFSet.pair k (ZFSet.pair b t) ∈ e → t = s) ∧
  ∀ k ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ∀ l ∈ ZFSet.omega.{u}, ∀ c ∈ zfNat.{u} 2,
    ∀ s ∈ rndBinSeqs.{u}, ZFSet.pair k (ZFSet.pair b s) ∈ e → ZFSet.pair l (ZFSet.pair c s) ∈ e →
      k = l ∧ b = c

/-- The rows of `B` form a tower with arbitrarily large gaps, and the rows of `A` lie in the
successive differences. -/
def IsTower (V : Set ZFSet.{u}) (I B A : ZFSet.{u}) : Prop :=
  (∀ i ∈ I, ∀ j ∈ i, Ev fun k ↦ ZFSet.pair i k ∈ B → ZFSet.pair j k ∈ B) ∧
  (∀ i ∈ I, Ev fun k ↦ ZFSet.pair i k ∈ A → ZFSet.pair i k ∈ B) ∧
  (∀ i ∈ I, ∀ j ∈ i, Ev fun k ↦ ZFSet.pair j k ∈ A → ZFSet.pair i k ∉ B) ∧
  (∀ i ∈ I, ∀ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, m ⊆ k ∧ ZFSet.pair i k ∈ A) ∧
  ∀ g ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega g → ∃ i ∈ I, Ev fun x ↦ ZFSet.pair i x ∈ B →
    ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair i y ∈ B → x ∈ y → ∀ z ∈ ZFSet.omega.{u},
      ZFSet.pair x z ∈ g → z ∈ y

/-- The set `T` represents a partial function which codes the predicate `y`. -/
def IsCoding (I B A e : ZFSet.{u}) (y : ZFSet.{u} → Prop) (T : ZFSet.{u}) : Prop :=
  T ⊆ rndBinSeqs.{u} ∧
  (∀ s ∈ rndBinSeqs.{u}, s ∉ T → ∃ k ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
    ZFSet.pair k (ZFSet.pair b s) ∈ e) ∧
  (∀ k ∈ ZFSet.omega.{u}, ¬(Has e T k ∅ ∧ Has e T k (zfNat 1))) ∧
  (∃ i ∈ I, Ev fun k ↦ ZFSet.pair i k ∈ B → Free e T k) ∧
  ∀ i ∈ I, Ev fun k ↦ ZFSet.pair i k ∈ A →
    (y i → ¬Has e T k ∅) ∧ (¬y i → ¬Has e T k (zfNat 1))

/-- The elements of `2`. -/
theorem mem_two {b : ZFSet.{u}} : b ∈ zfNat.{u} 2 ↔ b = ∅ ∨ b = zfNat 1 := by
  rw [mem_zfNat_nat_iff]
  constructor
  · rintro ⟨m, hm, rfl⟩
    obtain rfl | rfl : m = 0 ∨ m = 1 := by omega
    · exact .inl rfl
    · exact .inr rfl
  · rintro (rfl | rfl)
    · exact ⟨0, by omega, rfl⟩
    · exact ⟨1, by omega, rfl⟩

/-- Zero is an element of `2`. -/
theorem empty_mem_two : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := mem_two.mpr (.inl rfl)

/-- One is an element of `2`. -/
theorem one_mem_two : zfNat.{u} 1 ∈ zfNat.{u} 2 := mem_two.mpr (.inr rfl)

/-- One is not zero. -/
theorem one_ne_empty : zfNat.{u} 1 ≠ ∅ := fun h ↦ absurd (zfNat_injective (a₁ := 1) (a₂ := 0) h)
  (by omega)

/-- The set representing the partial function whose graph is `h`. -/
def tree (e : ZFSet.{u}) (h : ZFSet.{u} → ZFSet.{u} → Prop) : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ¬∃ k ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
    ZFSet.pair k (ZFSet.pair b s) ∈ e ∧ h k b) rndBinSeqs.{u}

section Trees

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I B A e T S k b Y : ZFSet.{u}}
  {h : ZFSet.{u} → ZFSet.{u} → Prop} {y : ZFSet.{u} → Prop}

/-- The values of the function represented by a tree. -/
theorem has_tree (he : IsCode e) (hk : k ∈ ZFSet.omega) (hb : b ∈ zfNat.{u} 2) :
    Has e (tree e h) k b ↔ h k b := by
  constructor
  · rintro ⟨s, hs, hse, hn⟩
    have hn : ¬¬∃ k ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        ZFSet.pair k (ZFSet.pair b s) ∈ e ∧ h k b := fun h' ↦ hn (ZFSet.mem_sep.mpr ⟨hs, h'⟩)
    obtain ⟨l, hl, c, hc, hle, hh⟩ := not_not.mp hn
    obtain ⟨rfl, rfl⟩ := he.2 k hk b hb l hl c hc s hs hse hle
    exact hh
  · intro hh
    obtain ⟨s, hs, hse, -⟩ := he.1 k hk b hb
    exact ⟨s, hs, hse, fun h' ↦ (ZFSet.mem_sep.mp h').2 ⟨k, hk, b, hb, hse, hh⟩⟩

/-- A definable partial function has a tree in the model. -/
theorem tree_mem (he : e ∈ V) (hh : Definable2 V h) : tree e h ∈ V := by
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  exact sep_mem_of_definable (by zfdef [hh]) rndBinSeqs_mem

/-- Smaller trees represent functions with more values. -/
theorem Has.mono (hST : S ⊆ T) (h : Has e T k b) : Has e S k b :=
  let ⟨s, hs, hse, hn⟩ := h
  ⟨s, hs, hse, fun h ↦ hn (hST h)⟩

/-- Smaller trees represent functions with larger domain. -/
theorem Free.mono (hST : S ⊆ T) (h : Free e S k) : Free e T k :=
  fun b hb hh ↦ h b hb (hh.mono hST)

/-- Inclusion of trees is extension of functions. -/
theorem subset_of_has (hS : S ⊆ rndBinSeqs) (hT : ∀ s ∈ rndBinSeqs.{u}, s ∉ T →
      ∃ k ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair k (ZFSet.pair b s) ∈ e)
    (he : IsCode e) (h : ∀ k ∈ ZFSet.omega, ∀ b ∈ zfNat.{u} 2, Has e T k b → Has e S k b) :
    S ⊆ T := by
  intro s hs
  by_contra hsT
  obtain ⟨k, hk, b, hb, hse⟩ := hT s (hS hs) hsT
  obtain ⟨t, ht, hte, htS⟩ := h k hk b hb ⟨s, hS hs, hse, hsT⟩
  obtain ⟨r, -, -, hr⟩ := he.1 k hk b hb
  exact htS ((hr t ht hte).trans (hr s (hS hs) hse).symm ▸ hs)

/-- A tree is a coding condition if its function is one. -/
theorem isCoding_tree (he : IsCode e) (h1 : ∀ k ∈ ZFSet.omega, ¬(h k ∅ ∧ h k (zfNat 1)))
    (h2 : ∃ i ∈ I, ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair i (zfNat k) ∈ B →
      ∀ b ∈ zfNat.{u} 2, ¬h (zfNat k) b)
    (h3 : ∀ i ∈ I, ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair i (zfNat k) ∈ A →
      (y i → ¬h (zfNat k) ∅) ∧ (¬y i → ¬h (zfNat k) (zfNat 1))) :
    IsCoding I B A e y (tree e h) := by
  refine ⟨ZFSet.sep_subset, fun s hs hn ↦ ?_, fun k hk ⟨h₀, h₁⟩ ↦ ?_, ?_, fun i hi ↦ ?_⟩
  · by_contra h'
    exact hn (ZFSet.mem_sep.mpr ⟨hs, fun ⟨k, hk, b, hb, hse, _⟩ ↦ h' ⟨k, hk, b, hb, hse⟩⟩)
  · exact h1 k hk ⟨(has_tree he hk empty_mem_two).mp h₀, (has_tree he hk one_mem_two).mp h₁⟩
  · obtain ⟨i, hi, h⟩ := h2
    refine ⟨i, hi, ev_iff.mpr (h.mono fun k hk hkB b hb hh ↦ hk hkB b hb ?_)⟩
    exact (has_tree he (zfNat_mem_omega k) hb).mp hh
  · refine ev_iff.mpr ((h3 i hi).mono fun k hk hkA ↦ ?_)
    rw [has_tree he (zfNat_mem_omega k) empty_mem_two, has_tree he (zfNat_mem_omega k) one_mem_two]
    exact hk hkA

/-- The values of the function represented by a tree are definable. -/
theorem definable_has (he : e ∈ V) : Definable3 V (Has e) := by
  have hB := rndBinSeqs_mem (M := V)
  unfold Has
  zfdef

/-- The domain of the function represented by a tree is definable. -/
theorem definable_free (he : e ∈ V) : Definable2 V (Free e) := by
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have h := definable_has he
  unfold Free
  zfdef [h]

/-- Coding conditions are definable. -/
theorem definable_isCoding (hI : I ∈ V) (hB : B ∈ V) (hA : A ∈ V) (he : e ∈ V)
    (hy : Definable1 V y) : Definable1 V (IsCoding I B A e y) := by
  have hr := rndBinSeqs_mem (M := V)
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have h := definable_has he
  have h' := definable_free he
  unfold IsCoding Ev
  zfdef [h, h', hy]

end Trees

/-- The conditions: the set of all sequences, and the coding conditions if the rows form a tower. -/
def IsCond (V : Set ZFSet.{u}) (I B A e : ZFSet.{u}) (y : ZFSet.{u} → Prop) (T : ZFSet.{u}) :
    Prop :=
  T = rndBinSeqs.{u} ∨ (IsCode e ∧ IsTower V I B A) ∧ IsCoding I B A e y T

/-- The set of conditions. -/
def codeP (V : Set ZFSet.{u}) [TransitiveModel V] (I B A e Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsCond V I B A e (· ∈ Y)) (powersetIn V rndBinSeqs.{u})

/-- The order of the forcing is inclusion. -/
def codeLe (V : Set ZFSet.{u}) [TransitiveModel V] (I B A e Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun S T ↦ S ⊆ T) (codeP V I B A e Y) (codeP V I B A e Y)

section Poset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I B A e Y S T : ZFSet.{u}}

/-- The members of the set of conditions. -/
theorem mem_codeP : T ∈ codeP V I B A e Y ↔ T ∈ V ∧ IsCond V I B A e (· ∈ Y) T := by
  refine ZFSet.mem_sep.trans ⟨fun h ↦ ⟨((mem_powersetIn rndBinSeqs_mem).mp h.1).1, h.2⟩,
    fun h ↦ ⟨(mem_powersetIn rndBinSeqs_mem).mpr ⟨h.1, ?_⟩, h.2⟩⟩
  rcases h.2 with rfl | h
  · exact fun _ h ↦ h
  · exact h.2.1

/-- The set of conditions belongs to the model. -/
theorem codeP_mem (hI : I ∈ V) (hB : B ∈ V) (hA : A ∈ V) (he : e ∈ V) (hY : Y ∈ V) :
    codeP V I B A e Y ∈ V := by
  have hr := rndBinSeqs_mem (M := V)
  have h := definable_isCoding (y := (· ∈ Y)) hI hB hA he (by zfdef)
  refine sep_mem_of_definable ?_ (powersetIn_mem hr)
  unfold IsCond
  zfdef [h]

/-- The members of the order relation. -/
theorem pair_mem_codeLe : ZFSet.pair S T ∈ codeLe V I B A e Y ↔
    S ∈ codeP V I B A e Y ∧ T ∈ codeP V I B A e Y ∧ S ⊆ T := by
  constructor
  · intro h
    obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h₁, h₂, h⟩
  · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩

/-- Conditions consist of finite binary sequences. -/
theorem codeP_subset (h : T ∈ codeP V I B A e Y) : T ⊆ rndBinSeqs.{u} :=
  ((mem_powersetIn rndBinSeqs_mem).mp (ZFSet.mem_sep.mp h).1).2

/-- The forcing which codes the set `Y`. -/
def codePoset (V : Set ZFSet.{u}) [TransitiveModel V] (hI : I ∈ V) (hB : B ∈ V) (hA : A ∈ V)
    (he : e ∈ V) (hY : Y ∈ V) : ForcingPoset V where
  P := codeP V I B A e Y
  le := codeLe V I B A e Y
  one := rndBinSeqs.{u}
  P_mem := codeP_mem hI hB hA he hY
  le_mem := pairSep_mem (by zfdef) (codeP_mem hI hB hA he hY) (codeP_mem hI hB hA he hY)
  one_mem := rndBinSeqs_mem
  one_mem_P := mem_codeP.mpr ⟨rndBinSeqs_mem, .inl rfl⟩
  le_subset := by
    intro z hz
    obtain ⟨_, h₁, _, h₂, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨h₁, h₂⟩
  le_refl := fun _ h ↦ pair_mem_codeLe.mpr ⟨h, h, fun _ h ↦ h⟩
  le_trans := fun _ _ _ h k ↦ by
    obtain ⟨hp, -, h₁⟩ := pair_mem_codeLe.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_codeLe.mp k
    exact pair_mem_codeLe.mpr ⟨hp, hr, fun _ h ↦ h₂ (h₁ h)⟩
  le_one := fun _ h ↦ pair_mem_codeLe.mpr ⟨h, mem_codeP.mpr ⟨rndBinSeqs_mem, .inl rfl⟩,
    codeP_subset h⟩

end Poset

end TopologyByExample.Forcing.BoundedQSet
