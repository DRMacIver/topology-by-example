/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Recursion
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Recursion on the countable ordinals with a diamond sequence

Assume `♢` in a transitive model, and let `R` be a definable relation between sets of natural
numbers such that for every `G` there is `U` with `R G U`. We construct a sequence of length `ω₁` of
sets `U α` such that `R (G α) (U α)` holds, where some rows of `G α` are the earlier terms, and the
other rows guess a set of sets of natural numbers. For every such set in the model the guess is
correct at a stationary set of stages.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel PartitionForcing PartitionTight CreatureQSet RandomGuess

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The set `u` is the row with the number `(i, n)` of `g`. The set `π` is the graph of the pairing
function. -/
private def IsRowOf (π g i n u : ZFSet.{u}) : Prop :=
  ∃ x ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair i n) x ∈ π ∧
    ∀ m ∈ ZFSet.omega.{u}, m ∈ u ↔ ∃ q ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair x m) q ∈ π ∧ q ∈ g

/-- The nonempty rows of `g` with first number `i` are the sets with property `Q`. -/
private def RowsAre (P π g i : ZFSet.{u}) (Q : ZFSet.{u} → Prop) : Prop :=
  (∀ u ∈ P, Q u → ∃ n ∈ ZFSet.omega.{u}, IsRowOf π g i n u) ∧
    ∀ n ∈ ZFSet.omega.{u}, ∃ u ∈ P, IsRowOf π g i n u ∧ (u = ∅ ∨ Q u)

/-- The step of the recursion. -/
private def Step (P π ι D : ZFSet.{u}) (Φ : ZFSet.{u} → ZFSet.{u} → Prop) (α r v : ZFSet.{u}) :
    Prop :=
  ∃ g ∈ P, Φ g v ∧ RowsAre P π g (zfNat 0) (fun u ↦ ∃ β ∈ α, ZFSet.pair β u ∈ r) ∧
    RowsAre P π g (zfNat 1) fun u ↦ ∃ ξ ∈ α, ZFSet.pair α ξ ∈ D ∧ ZFSet.pair u ξ ∈ ι

omit [TransitiveModel V] in
private theorem isRowOf_iff {π : ZFSet.{u}} (hπ : ∀ a b c : ℕ,
    ZFSet.pair (ZFSet.pair (zfNat a) (zfNat b)) (zfNat c) ∈ π ↔ c = Nat.pair a b) {G S : Set ℕ}
    {i n : ℕ} : IsRowOf π (natSet G) (zfNat i) (zfNat n) (natSet S) ↔ row G (Nat.pair i n) = S := by
  unfold IsRowOf
  simp only [exists_nat, hπ, exists_eq_left]
  constructor
  · intro h
    ext m
    have := h _ (zfNat_mem_omega m)
    simp only [hπ, zfNat_mem_natSet, exists_eq_left] at this
    exact this.symm
  · rintro rfl m hm
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    simp only [hπ, zfNat_mem_natSet, exists_eq_left]
    exact Iff.rfl

omit [TransitiveModel V] in
/-- A set of natural numbers is determined by its image in the universe of sets. -/
theorem natSet_inj {S S' : Set ℕ} (h : natSet.{u} S = natSet S') : S = S' :=
  Set.ext fun n ↦ by rw [← zfNat_mem_natSet.{u}, h, zfNat_mem_natSet]

private theorem natSet_empty : natSet.{u} ∅ = ∅ := ZFSet.ext fun z ↦ by simp [natSet]

/-- There is a set whose rows are given by two countable families. -/
private theorem exists_rows {P α r s : ZFSet.{u}} (hP : P = powersetIn V ZFSet.omega)
    (hα : α ∈ aleph1In V) (hr : r ∈ V) (hs : s ∈ V)
    (hrf : ∀ β S S', ZFSet.pair β S ∈ r → ZFSet.pair β S' ∈ r → S = S')
    (hsf : ∀ β S S', ZFSet.pair S β ∈ s → ZFSet.pair S' β ∈ s → S = S') : ∃ G ∈ reals V,
      (∀ β ∈ α, ∀ S ∈ reals V, ZFSet.pair β (natSet S) ∈ r → ∃ n, row G (Nat.pair 0 n) = S) ∧
      (∀ n, row G (Nat.pair 0 n) = ∅ ∨ ∃ β ∈ α, ∃ S ∈ reals V, ZFSet.pair β (natSet S) ∈ r ∧
        row G (Nat.pair 0 n) = S) ∧
      (∀ β ∈ α, ∀ S ∈ reals V, ZFSet.pair (natSet S) β ∈ s → ∃ n, row G (Nat.pair 1 n) = S) ∧
      ∀ n, row G (Nat.pair 1 n) = ∅ ∨ ∃ β ∈ α, ∃ S ∈ reals V, ZFSet.pair (natSet S) β ∈ s ∧
        row G (Nat.pair 1 n) = S := by
  have hω := omega_mem (M := V)
  have hPV : P ∈ V := hP ▸ powersetIn_mem hω
  have hαV := trans aleph1In_mem hα
  rcases (isCountableIn_iff_empty_or_surj hαV).mp (isCountableIn_of_mem_aleph1In hα) with
    rfl | ⟨f, hf, hff, hfs⟩
  · exact ⟨∅, by change natSet ∅ ∈ V; exact natSet_empty.{u} ▸ empty_mem V,
      fun β h ↦ (ZFSet.notMem_empty _ h).elim, fun _ ↦ .inl rfl,
      fun β h ↦ (ZFSet.notMem_empty _ h).elim, fun _ ↦ .inl rfl⟩
  have h₁ : Primrec fun n : ℕ ↦ n.unpair.1 := Primrec.fst.comp .unpair
  have h₂ : Primrec fun n : ℕ ↦ n.unpair.2 := Primrec.snd.comp .unpair
  obtain ⟨φ₀, h0⟩ := exists_width_of_primrec (V := V) (Primrec.nat_iff.mp (h₁.comp h₁))
  obtain ⟨φ₁, h1⟩ := exists_width_of_primrec (V := V) (Primrec.nat_iff.mp (h₂.comp h₁))
  obtain ⟨φ₂, h2⟩ := exists_width_of_primrec (V := V) (Primrec.nat_iff.mp h₂)
  have h0V := h0.mem
  have h1V := h1.mem
  have h2V := h2.mem
  have hn0 := nat_mem (V := V) 0
  have hn1 := nat_mem (V := V) 1
  have hfn := isFunction_of_isFunc hff
  let E (q : ZFSet.{u}) : Prop := ∃ x ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
    ZFSet.pair q x ∈ φ₁ ∧ ZFSet.pair q m ∈ φ₂ ∧ ∃ β ∈ α, ZFSet.pair x β ∈ f ∧
      ((ZFSet.pair q (zfNat 0) ∈ φ₀ ∧ ∃ u ∈ P, ZFSet.pair β u ∈ r ∧ m ∈ u) ∨
       (ZFSet.pair q (zfNat 1) ∈ φ₀ ∧ ∃ u ∈ P, ZFSet.pair u β ∈ s ∧ m ∈ u))
  let G : Set ℕ := {n | E (zfNat n)}
  have hG (i n m : ℕ) : m ∈ row G (Nat.pair i n) ↔ ∃ β ∈ α, ZFSet.pair (zfNat n) β ∈ f ∧
      ((i = 0 ∧ ∃ u ∈ P, ZFSet.pair β u ∈ r ∧ zfNat m ∈ u) ∨
       (i = 1 ∧ ∃ u ∈ P, ZFSet.pair u β ∈ s ∧ zfNat m ∈ u)) := by
    change E (zfNat (Nat.pair (Nat.pair i n) m)) ↔ _
    simp only [E, exists_nat, CreatureQSet.Width.pair_iff h0, CreatureQSet.Width.pair_iff h1,
      CreatureQSet.Width.pair_iff h2, Nat.unpair_pair, exists_eq_left, exists_and_left,
      eq_comm (a := i)]
  have hSP {S : Set ℕ} (hS : S ∈ reals V) : natSet.{u} S ∈ P :=
    hP ▸ (mem_powersetIn hω).mpr ⟨hS, natSet_subset S⟩
  have key₀ {β S} {n : ℕ} (hβ : β ∈ α) (hn : ZFSet.pair (zfNat n) β ∈ f) (hS : S ∈ reals V)
      (h : ZFSet.pair β (natSet S) ∈ r) : row G (Nat.pair 0 n) = S := by
    refine Set.ext fun m ↦ (hG 0 n m).trans ⟨?_, fun hm ↦ ⟨β, hβ, hn, .inl ⟨rfl, _, hSP hS, h,
      zfNat_mem_natSet.mpr hm⟩⟩⟩
    rintro ⟨β', -, hβ', ⟨-, u, -, hu, hm⟩ | ⟨h, -⟩⟩
    · obtain rfl := hfn.2 _ _ _ hn hβ'
      obtain rfl := hrf _ _ _ h hu
      exact zfNat_mem_natSet.mp hm
    · omega
  have key₁ {β S} {n : ℕ} (hβ : β ∈ α) (hn : ZFSet.pair (zfNat n) β ∈ f) (hS : S ∈ reals V)
      (h : ZFSet.pair (natSet S) β ∈ s) : row G (Nat.pair 1 n) = S := by
    refine Set.ext fun m ↦ (hG 1 n m).trans ⟨?_, fun hm ↦ ⟨β, hβ, hn, .inr ⟨rfl, _, hSP hS, h,
      zfNat_mem_natSet.mpr hm⟩⟩⟩
    rintro ⟨β', -, hβ', ⟨h, -⟩ | ⟨-, u, -, hu, hm⟩⟩
    · omega
    · obtain rfl := hfn.2 _ _ _ hn hβ'
      obtain rfl := hsf _ _ _ h hu
      exact zfNat_mem_natSet.mp hm
  have hPr {u : ZFSet.{u}} (hu : u ∈ P) : ∃ S ∈ reals V, natSet S = u := by
    obtain ⟨huV, hu⟩ := (mem_powersetIn hω).mp (hP ▸ hu)
    obtain ⟨S, rfl⟩ := exists_natSet hu
    exact ⟨S, huV, rfl⟩
  refine ⟨G, mem_reals (P := E) (by unfold E; zfdef) fun n ↦ Iff.rfl, fun β hβ S hS h ↦ ?_,
    fun n ↦ ?_, fun β hβ S hS h ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨x, hx, hxβ⟩ := hfs β hβ
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    exact ⟨n, key₀ hβ hxβ hS h⟩
  · by_cases hn : row G (Nat.pair 0 n) = ∅
    · exact .inl hn
    · obtain ⟨m, hm⟩ := Set.ne_empty_iff_nonempty.mp hn
      obtain ⟨β, hβ, hnβ, ⟨-, u, hu, hβu, -⟩ | ⟨h, -⟩⟩ := (hG _ _ _).mp hm
      · obtain ⟨S, hS, rfl⟩ := hPr hu
        exact .inr ⟨β, hβ, S, hS, hβu, key₀ hβ hnβ hS hβu⟩
      · omega
  · obtain ⟨x, hx, hxβ⟩ := hfs β hβ
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    exact ⟨n, key₁ hβ hxβ hS h⟩
  · by_cases hn : row G (Nat.pair 1 n) = ∅
    · exact .inl hn
    · obtain ⟨m, hm⟩ := Set.ne_empty_iff_nonempty.mp hn
      obtain ⟨β, hβ, hnβ, ⟨h, -⟩ | ⟨-, u, hu, hβu, -⟩⟩ := (hG _ _ _).mp hm
      · omega
      · obtain ⟨S, hS, rfl⟩ := hPr hu
        exact .inr ⟨β, hβ, S, hS, hβu, key₁ hβ hnβ hS hβu⟩

/-- **Recursion on the countable ordinals with a diamond sequence.** -/
theorem exists_diamond_recursion (hD : DiamondIn V) {Φ : ZFSet.{u} → ZFSet.{u} → Prop}
    (hΦ : Definable2 V Φ) {R : Set ℕ → Set ℕ → Prop}
    (hR : ∀ G U : Set ℕ, G ∈ reals V → U ∈ reals V → (Φ (natSet G) (natSet U) ↔ R G U))
    (hex : ∀ G ∈ reals V, ∃ U ∈ reals V, R G U) :
    ∃ ι ∈ V, IsInjection (powersetIn V ZFSet.omega) (aleph1In V) ι ∧
      ∃ r ∈ V, ZFSet.IsFunc (aleph1In V) (powersetIn V ZFSet.omega) r ∧
      ∃ G U : ZFSet.{u} → Set ℕ,
        (∀ α ∈ aleph1In V, G α ∈ reals V ∧ U α ∈ reals V ∧ apply r α = natSet (U α) ∧
          R (G α) (U α)) ∧
        (∀ α ∈ aleph1In V, ∀ β ∈ α, ∃ n, row (G α) (Nat.pair 0 n) = U β) ∧
        (∀ α ∈ aleph1In V, ∀ n, row (G α) (Nat.pair 0 n) = ∅ ∨
          ∃ β ∈ α, row (G α) (Nat.pair 0 n) = U β) ∧
        ∀ D ∈ V, ∀ C ∈ V, IsClubIn V C → ∃ α ∈ C, α ∈ aleph1In V ∧
          (∀ S ∈ reals V, natSet S ∈ D → ∀ ξ ∈ α, ZFSet.pair (natSet S) ξ ∈ ι →
            ∃ n, row (G α) (Nat.pair 1 n) = S) ∧
          ∀ n, row (G α) (Nat.pair 1 n) = ∅ ∨ natSet (row (G α) (Nat.pair 1 n)) ∈ D := by
  have hω := omega_mem (M := V)
  have hP := powersetIn_mem hω
  have h1 := aleph1In_mem (M := V)
  have hP1 := powersetIn_mem h1
  have ho := isOrdinal_aleph1In (M := V)
  have hn0 := nat_mem (V := V) 0
  have hn1 := nat_mem (V := V) 1
  have h0P : ∅ ∈ powersetIn V ZFSet.omega.{u} :=
    (mem_powersetIn hω).mpr ⟨empty_mem V, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  have hreal {S : Set ℕ} (hS : S ∈ reals V) : natSet.{u} S ∈ powersetIn V ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨hS, natSet_subset S⟩
  have hreal' {u : ZFSet.{u}} (hu : u ∈ powersetIn V ZFSet.omega) :
      ∃ S ∈ reals V, natSet S = u := by
    obtain ⟨huV, hu⟩ := (mem_powersetIn hω).mp hu
    obtain ⟨S, rfl⟩ := exists_natSet hu
    exact ⟨S, huV, rfl⟩
  have hrow {G : Set ℕ} (hG : G ∈ reals V) (n : ℕ) : row G n ∈ reals V := by
    have hA := arithClosed_reals (V := V)
    have hGA : Ar (reals V) (fun n : ℕ ↦ n ∈ G) := by unfold Ar; simpa using hG
    have : Ar (reals V) (fun m : ℕ ↦ Nat.pair n m ∈ G) := by arith hA [hGA, Primrec₂.natPair]
    unfold Ar at this
    simpa [row] using this
  obtain ⟨ι, hι, hιi⟩ := diamondIn_implies_chIn hD
  have hιf : ∀ ξ T T', ZFSet.pair T ξ ∈ ι → ZFSet.pair T' ξ ∈ ι → T = T' := fun ξ T T' h h' ↦
    hιi.2 T (ZFSet.pair_mem_prod.mp (hιi.1.1 h)).1 T' (ZFSet.pair_mem_prod.mp (hιi.1.1 h')).1 ξ
      (ZFSet.pair_mem_prod.mp (hιi.1.1 h)).2 h h'
  obtain ⟨d, hd, hdf, hdα, hdg⟩ := hD
  have hdn := isFunction_of_isFunc hdf
  let D' := ZFSet.pairSep (fun α ξ ↦ ∃ a ∈ powersetIn V (aleph1In V), ZFSet.pair α a ∈ d ∧ ξ ∈ a)
    (aleph1In V) (aleph1In V)
  have hD' : D' ∈ V := pairSep_mem (by zfdef) h1 h1
  have hDi {α ξ} (hα : α ∈ aleph1In V) : ZFSet.pair α ξ ∈ D' ↔ ξ ∈ apply d α := by
    have hp : ZFSet.pair α (apply d α) ∈ d :=
      pair_apply_mem hdn ((dom_eq_of_isFunc hdf).symm ▸ hα)
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, a, -, ha, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (apply_eq_of_mem hdn ha).symm ▸ h
    · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, hα, _, ho.isTransitive _ hα (hdα α hα h), rfl, _,
        apply_mem_codomain hdf hα, hp, h⟩
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  obtain ⟨r, hr, hstep⟩ := exists_ord_seq_of_step h1 ho hP h0P
    (Step := Step (powersetIn V ZFSet.omega) π ι D' Φ)
    (by unfold Step RowsAre IsRowOf; zfdef [hΦ])
    fun α hα r hr hrf _ ↦ by
      let s := ZFSet.pairSep (fun S ξ ↦ ZFSet.pair α ξ ∈ D' ∧ ZFSet.pair S ξ ∈ ι)
        (powersetIn V ZFSet.omega) (aleph1In V)
      have hαV := trans h1 hα
      have hs : s ∈ V := pairSep_mem (by zfdef) hP h1
      have hsi {S ξ} : ZFSet.pair S ξ ∈ s ↔ ZFSet.pair α ξ ∈ D' ∧ ZFSet.pair S ξ ∈ ι := by
        constructor
        · intro h
          obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact h
        · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, (ZFSet.pair_mem_prod.mp (hιi.1.1 h.2)).1, _,
            (ZFSet.pair_mem_prod.mp (hιi.1.1 h.2)).2, rfl, h⟩
      obtain ⟨G, hG, h₁, h₂, h₃, h₄⟩ := exists_rows rfl hα hr hs
        ((isFunction_of_isFunc hrf).2) fun β S S' h h' ↦
          hιf β S S' (hsi.mp h).2 (hsi.mp h').2
      obtain ⟨U, hU, hGU⟩ := hex G hG
      refine ⟨_, hreal hU, _, hreal hG, (hR G U hG hU).mpr hGU,
        ⟨fun u hu ⟨β, hβ, h⟩ ↦ ?_, fun n hn ↦ ?_⟩, fun u hu ⟨ξ, hξ, h, h'⟩ ↦ ?_, fun n hn ↦ ?_⟩
      · obtain ⟨S, hS, rfl⟩ := hreal' hu
        obtain ⟨n, hn⟩ := h₁ β hβ S hS h
        exact ⟨_, zfNat_mem_omega n, (isRowOf_iff hpi).mpr hn⟩
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        refine ⟨_, hreal (hrow hG (Nat.pair 0 n)), (isRowOf_iff hpi).mpr rfl, ?_⟩
        rcases h₂ n with h | ⟨β, hβ, S, hS, h, h'⟩
        · exact .inl (h ▸ natSet_empty)
        · exact .inr ⟨β, hβ, h' ▸ h⟩
      · obtain ⟨S, hS, rfl⟩ := hreal' hu
        obtain ⟨n, hn⟩ := h₃ ξ hξ S hS (hsi.mpr ⟨h, h'⟩)
        exact ⟨_, zfNat_mem_omega n, (isRowOf_iff hpi).mpr hn⟩
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        refine ⟨_, hreal (hrow hG (Nat.pair 1 n)), (isRowOf_iff hpi).mpr rfl, ?_⟩
        rcases h₄ n with h | ⟨β, hβ, S, hS, h, h'⟩
        · exact .inl (h ▸ natSet_empty)
        · exact .inr ⟨β, hβ, (hsi.mp (h' ▸ h)).1, (hsi.mp (h' ▸ h)).2⟩
  obtain ⟨hrV, hrf⟩ := (mem_funsIn h1 hP).mp hr
  have hU (α : ZFSet.{u}) (hα : α ∈ aleph1In V) : ∃ S ∈ reals V, apply r α = natSet S := by
    obtain ⟨S, hS, h⟩ := hreal' (apply_mem_codomain hrf hα)
    exact ⟨S, hS, h.symm⟩
  choose! U hU hrU using hU
  have hGs (α : ZFSet.{u}) (hα : α ∈ aleph1In V) : ∃ G ∈ reals V, R G (U α) ∧
      (∀ β ∈ α, ∃ n, row G (Nat.pair 0 n) = U β) ∧
      (∀ n, row G (Nat.pair 0 n) = ∅ ∨ ∃ β ∈ α, row G (Nat.pair 0 n) = U β) ∧
      (∀ S ∈ reals V, ∀ ξ ∈ apply d α, ZFSet.pair (natSet S) ξ ∈ ι →
        ∃ n, row G (Nat.pair 1 n) = S) ∧
      ∀ n, row G (Nat.pair 1 n) = ∅ ∨
        ∃ ξ ∈ apply d α, ZFSet.pair (natSet (row G (Nat.pair 1 n))) ξ ∈ ι := by
    obtain ⟨g, hg, hΦg, ⟨h₁, h₂⟩, h₃, h₄⟩ := hstep α hα
    obtain ⟨G, hG, rfl⟩ := hreal' hg
    rw [hrU α hα, hR G _ hG (hU α hα)] at hΦg
    have hrβ {β u} (hβ : β ∈ α) : ZFSet.pair β u ∈ restrict r α ↔ u = natSet (U β) := by
      have hβ1 := ho.isTransitive _ hα hβ
      have hp : ZFSet.pair β (apply r β) ∈ r := pair_apply_mem (isFunction_of_isFunc hrf)
        ((dom_eq_of_isFunc hrf).symm ▸ hβ1)
      rw [hrU β hβ1] at hp
      constructor
      · exact fun h ↦ (isFunction_of_isFunc hrf).2 _ _ _ (pair_mem_restrict.mp h).1 hp
      · rintro rfl
        exact pair_mem_restrict.mpr ⟨hp, hβ⟩
    have hrows {i n : ℕ} {u : ZFSet.{u}} (h : IsRowOf π (natSet G) (zfNat i) (zfNat n) u)
        (hu : u ∈ powersetIn V ZFSet.omega) : u = natSet (row G (Nat.pair i n)) := by
      obtain ⟨S, -, rfl⟩ := hreal' hu
      rw [(isRowOf_iff hpi).mp h]
    refine ⟨G, hG, hΦg, fun β hβ ↦ ?_, fun n ↦ ?_, fun S hS ξ hξ h ↦ ?_, fun n ↦ ?_⟩
    · obtain ⟨n, hn, h⟩ := h₁ _ (hreal (hU β (ho.isTransitive _ hα hβ))) ⟨β, hβ, (hrβ hβ).mpr rfl⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨n, (isRowOf_iff hpi).mp h⟩
    · obtain ⟨u, hu, h, h'⟩ := h₂ _ (zfNat_mem_omega n)
      obtain rfl := hrows h hu
      rcases h' with h' | ⟨β, hβ, h'⟩
      · exact .inl (natSet_inj (h'.trans natSet_empty.symm))
      · exact .inr ⟨β, hβ, natSet_inj ((hrβ hβ).mp h')⟩
    · obtain ⟨n, hn, h⟩ := h₃ _ (hreal hS) ⟨ξ, hdα α hα hξ, (hDi hα).mpr hξ, h⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨n, (isRowOf_iff hpi).mp h⟩
    · obtain ⟨u, hu, h, h'⟩ := h₄ _ (zfNat_mem_omega n)
      obtain rfl := hrows h hu
      rcases h' with h' | ⟨ξ, hξ, h₅, h₆⟩
      · exact .inl (natSet_inj (h'.trans natSet_empty.symm))
      · exact .inr ⟨ξ, (hDi hα).mp h₅, h₆⟩
  choose! G hG hGR hG₁ hG₂ hG₃ hG₄ using hGs
  refine ⟨ι, hι, hιi, r, hrV, hrf, G, U, fun α hα ↦ ⟨hG α hα, hU α hα, hrU α hα, hGR α hα⟩,
    hG₁, hG₂, fun D hD C hC hCc ↦ ?_⟩
  let X := ZFSet.sep (fun ξ ↦ ∃ S ∈ powersetIn V ZFSet.omega.{u}, S ∈ D ∧ ZFSet.pair S ξ ∈ ι)
    (aleph1In V)
  have hX : X ∈ powersetIn V (aleph1In V) :=
    (mem_powersetIn h1).mpr ⟨sep_mem_of_definable (by zfdef) h1, ZFSet.sep_subset⟩
  obtain ⟨α, hα, hαC⟩ := (hdg X hX).2 C hC hCc
  obtain ⟨hα, hαX⟩ := ZFSet.mem_sep.mp hα
  refine ⟨α, hαC, hα, fun S hS hSD ξ hξ h ↦ hG₃ α hα S hS ξ ?_ h, fun n ↦ ?_⟩
  · rw [hαX]
    exact ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨ho.isTransitive _ hα hξ, _, hreal hS, hSD, h⟩, hξ⟩
  · refine (hG₄ α hα n).imp id fun ⟨ξ, hξ, h⟩ ↦ ?_
    rw [hαX] at hξ
    obtain ⟨-, S, -, hS, h'⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hξ).1
    exact hιf ξ _ _ h h' ▸ hS

end TopologyByExample.Forcing.EightModels
