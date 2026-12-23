/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Submodel
public import TopologyByExample.Forcing.RandomGuess.PureArith
public import TopologyByExample.Forcing.RandomGuess.TablesInModel

/-!
# Choice of sets of natural numbers in a submodel

Let `N` be a countable elementary submodel. If for each natural number `n` some set of natural
numbers satisfies a relation given by a bounded formula with parameters in `N`, then one set of
natural numbers in `N` codes a sequence of such sets. Arithmetical relations with a parameter in
`N` are given by such formulas.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open scoped ENNReal

variable {W : Set ZFSet.{u}} [TransitiveModel W] {θ N X : ZFSet.{u}} {𝒩 : Set (Set ℕ)}

/-- Arithmetical relations with a parameter in the submodel are given by bounded formulas. -/
theorem PAr.bdef (hm : ArithModel W θ N) {R : Set ℕ → Set ℕ → ℕ → Prop} (h : PAr.{u} R) {G : Set ℕ}
    (hG : G ∈ reals N) : ∃ K : ZFSet.{u} → ZFSet.{u} → Prop, BDef N (fun ρ ↦ K (ρ 0) (ρ 1)) ∧
      ∀ (n : ℕ) (U : Set ℕ), K (zfNat n) (natSet U) ↔ R G U n := by
  obtain ⟨P, hP, h⟩ := h
  refine ⟨fun i x ↦ P fun | 0 => i | 1 => natSet G | 2 => x | 3 => primSet | _ => ZFSet.omega,
    ⟨_, fun | 0 => natSet G | 1 => primSet | _ => ZFSet.omega,
      hP.reindex fun n ↦ if n < 4 then n else 5, fun i ↦ ?_, fun ρ ↦ ?_⟩,
    fun n U ↦ ?_⟩
  · rcases i with _ | _ | i
    exacts [hG, hm.prim, hm.omega]
  · refine iff_of_eq (congrArg P (funext fun i ↦ ?_))
    rcases i with _ | _ | _ | _ | i
    exacts [rfl, rfl, rfl, rfl, by
      have h1 : ¬ i + 1 + 1 + 1 + 1 < 4 := by omega
      simp only [Function.comp_apply, h1, ↓reduceIte]
      rw [show 5 = 2 * 2 + 1 from rfl, interleave_odd]
      rfl]
  · refine (h _ rfl rfl G U n rfl rfl rfl).trans ?_
    simp

/-- A set of natural numbers which is arithmetical belongs to the family. -/
theorem mem_of_ar {S : Set ℕ} (h : Ar 𝒩 fun n ↦ n ∈ S) : S ∈ 𝒩 := by
  unfold Ar at h
  simpa using h

/-- Rows of members of an arithmetically closed family. -/
theorem ar_row (h𝒩 : ArithClosed 𝒩) {G : Set ℕ} (hG : G ∈ 𝒩) :
    Ar 𝒩 fun p : ℕ × ℕ ↦ p.2 ∈ row G p.1 := by
  have h : Ar 𝒩 fun n : ℕ ↦ n ∈ G := by simpa [Ar] using hG
  simp only [row, Set.mem_ofPred_eq]
  arith h𝒩 [h, Primrec₂.natPair]

/-- A row belongs to the family. -/
theorem row_mem (h𝒩 : ArithClosed 𝒩) {G : Set ℕ} (hG : G ∈ 𝒩) (n : ℕ) : row G n ∈ 𝒩 :=
  mem_of_ar ((ar_row h𝒩 hG).comp h𝒩 (f := fun m : ℕ ↦ (n, m)) (Primrec.pair (.const n) .id))

/-- An arithmetical sequence of sets of natural numbers is given by the rows of one set. -/
theorem exists_row_eq (h𝒩 : ArithClosed 𝒩) {F : ℕ → Set ℕ}
    (hF : Ar 𝒩 fun p : ℕ × ℕ ↦ p.2 ∈ F p.1) : ∃ G ∈ 𝒩, ∀ n, row G n = F n := by
  refine ⟨{m | m.unpair.2 ∈ F m.unpair.1}, mem_of_ar (hF.comp h𝒩 Primrec.unpair), fun n ↦ ?_⟩
  ext m
  simp [row]

/-- **Choice in a submodel.** -/
theorem exists_real_choice (hm : ArithModel W θ N) (hX : X ∈ N) (hXω : ∀ x ∈ X, x ⊆ ZFSet.omega)
    {K : ZFSet.{u} → ZFSet.{u} → Prop} (hK : BDef N fun ρ ↦ K (ρ 0) (ρ 1))
    (hex : ∀ n : ℕ, ∃ x ∈ X, K (zfNat n) x) :
    ∃ F ∈ reals N, ∀ n, natSet (row F n) ∈ X ∧ K (zfNat n) (natSet (row F n)) := by
  have hne := hm.nonempty
  have hω := hm.omega
  have hA := hm.arithClosed
  have hB : ZFSet.sep (fun z ↦ ∃ c ∈ z, ∃ n ∈ c, ∃ x ∈ c, z = ZFSet.pair n x ∧ K n x)
      (ZFSet.prod ZFSet.omega X) ∈ N := by
    have e : BDef N fun ρ ↦ K (ρ 1) (ρ 0) := bdef_reindex hK fun | 0 => 1 | _ => 0
    exact sep_mem_model hm.model (prod_in hm.model hω hX) (by bdef hne [e])
  have hBm {n x : ZFSet.{u}} : ZFSet.pair n x ∈ ZFSet.sep (fun z ↦ ∃ c ∈ z, ∃ n ∈ c, ∃ x ∈ c,
      z = ZFSet.pair n x ∧ K n x) (ZFSet.prod ZFSet.omega X) ↔ n ∈ ZFSet.omega ∧ x ∈ X ∧ K n x := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, and_assoc]
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨{n, x}, by
      simp [ZFSet.pair], n, by simp, x, by simp, rfl, h⟩⟩
    rintro ⟨_, -, n', -, x', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  obtain ⟨f, hf, hfB, hft, hfu⟩ := exists_uniformization hm.model hω hX hB
  have hR : BDef N fun ρ ↦ ∃ x ∈ X, ZFSet.pair (ρ 0) x ∈ f ∧ ρ 1 ∈ x := by bdef hne
  have hR' := (ar_of_bdef hm (R := fun n m _ _ _ ↦ ∃ x ∈ X, ZFSet.pair n x ∈ f ∧ m ∈ x) hR).comp hA
    (f := fun p : ℕ × ℕ ↦ (p.1, p.2, 0, 0, 0)) (Primrec.pair .fst (Primrec.pair .snd (.const _)))
  obtain ⟨F, hF, hFn⟩ := exists_row_eq hA (F := fun n ↦ {m | ∃ x ∈ X, ZFSet.pair (zfNat n) x ∈ f ∧
    zfNat m ∈ x}) hR'
  refine ⟨F, hF, fun n ↦ ?_⟩
  obtain ⟨x, hx, hKx⟩ := hex n
  have hn := zfNat_mem_omega.{u} n
  obtain ⟨y, hy, hyf⟩ := hft _ hn x hx (hBm.mpr ⟨hn, hx, hKx⟩)
  suffices natSet (row F n) = y from this ▸ ⟨hy, (hBm.mp (hfB _ hyf)).2.2⟩
  obtain ⟨S, rfl⟩ := exists_natSet (hXω y hy)
  rw [hFn]
  congr 1
  ext m
  constructor
  · rintro ⟨x', hx', h1, h2⟩
    exact zfNat_mem_natSet.mp (hfu _ hn _ hx' _ hy h1 hyf ▸ h2)
  · exact fun h ↦ ⟨_, hy, hyf, zfNat_mem_natSet.mpr h⟩

/-- Choice of numbers. -/
theorem exists_fun (h𝒩 : ArithClosed 𝒩) {α β : Type*} [Primcodable α] [Primcodable β]
    {R : α → β → Prop} (hR : Ar 𝒩 fun p : α × β ↦ R p.1 p.2) (h : ∀ a, ∃ b, R a b) :
    ∃ f : α → β, (Ar 𝒩 fun p : α × β ↦ f p.1 = p.2) ∧ ∀ a, R a (f a) := by
  classical
  have h1 (a : α) : ∃ m, ∃ b, encode b = m ∧ R a b := let ⟨b, hb⟩ := h a; ⟨_, b, rfl, hb⟩
  choose f hf using fun a ↦ Nat.find_spec (h1 a)
  refine ⟨f, ?_, fun a ↦ (hf a).2⟩
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : α × β → Prop, Ar 𝒩 Q ∧ ∀ a b, R a b ↔ Q (a, b) :=
    ⟨_, hR, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun p : α × β ↦ Q p ∧ ∀ c : β, encode c < encode p.2 → ¬ Q (p.1, c) := by
    arith h𝒩 [hQ]
  refine this.of_iff fun ⟨a, b⟩ ↦ ?_
  simp only [← hQ']
  have hm (c : β) (hc : encode c < encode (f a)) : ¬ R a c := fun h ↦
    Nat.find_min (h1 a) ((hf a).1 ▸ hc) ⟨c, rfl, h⟩
  constructor
  · rintro ⟨h2, h3⟩
    rcases lt_trichotomy (encode b) (encode (f a)) with h | h | h
    · exact absurd h2 (hm b h)
    · exact (encode_injective h).symm
    · exact absurd (hf a).2 (h3 _ h)
  · rintro rfl
    exact ⟨(hf a).2, hm⟩

/-- Statements about all members of a finite set of indices. -/
theorem ar_forall_finite (h𝒩 : ArithClosed 𝒩) {α κ : Type*} [Primcodable α] {L : Set κ}
    (hL : L.Finite) {P : κ → α → Prop} (hP : ∀ l ∈ L, Ar 𝒩 (P l)) :
    Ar 𝒩 fun a ↦ ∀ l ∈ L, P l a := by
  induction L, hL using Set.Finite.induction_on with
  | empty =>
    have : Ar 𝒩 fun _ : α ↦ (0 : ℕ) = 0 := by arith h𝒩
    exact this.of_iff fun a ↦ by simp
  | insert _ _ ih =>
    have h1 := hP _ (Set.mem_insert ..)
    have h2 := ih fun l hl ↦ hP l (Set.mem_insert_of_mem _ hl)
    exact (h1.and h𝒩 h2).of_iff fun a ↦ by simp

end TopologyByExample.Forcing.RandomGuess
