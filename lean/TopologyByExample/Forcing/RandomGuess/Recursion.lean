/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Uniform
public import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Naturals

/-!
# Recursion on the countable ordinals for sets of natural numbers

Assume the continuum hypothesis in a transitive model, and let `R` be a definable relation between
sets of natural numbers such that for every `G` there is `U` with `R G U`. We construct a sequence
of length `ω₁` of sets `U α` such that `R G (U α)` holds for some `G` which has all earlier terms,
and all sets whose number in a fixed enumeration is less than `α`, among its rows.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The row `n` of a set of codes of pairs. -/
@[expose] def row (G : Set ℕ) (n : ℕ) : Set ℕ := {m | Nat.pair n m ∈ G}

/-- The set `u` is the row `n` of `g`. The set `π` is the graph of the pairing function. -/
private def IsRowOf (π g n u : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, m ∈ u ↔ ∃ q ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n m) q ∈ π ∧ q ∈ g

/-- The step of the recursion. -/
private def Step (P π ι : ZFSet.{u}) (Φ : ZFSet.{u} → ZFSet.{u} → Prop) (α r v : ZFSet.{u}) :
    Prop :=
  ∃ g ∈ P, Φ g v ∧
    (∀ β ∈ α, ∀ u ∈ P, ZFSet.pair β u ∈ r → ∃ n ∈ ZFSet.omega.{u}, IsRowOf π g n u) ∧
    ∀ T ∈ P, ∀ ξ ∈ α, ZFSet.pair T ξ ∈ ι → ∃ n ∈ ZFSet.omega.{u}, IsRowOf π g n T

omit [TransitiveModel V] in
private theorem isRowOf_iff {π : ZFSet.{u}} (hπ : ∀ a b c : ℕ,
    ZFSet.pair (ZFSet.pair (zfNat a) (zfNat b)) (zfNat c) ∈ π ↔ c = Nat.pair a b) {G S : Set ℕ}
    {n : ℕ} : IsRowOf π (natSet G) (zfNat n) (natSet S) ↔ row G n = S := by
  unfold IsRowOf
  constructor
  · intro h
    ext m
    have := h _ (zfNat_mem_omega m)
    simp only [exists_mem_omega, hπ, zfNat_mem_natSet, exists_eq_left] at this
    exact this.symm
  · rintro rfl m hm
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    simp only [exists_mem_omega, hπ, zfNat_mem_natSet, exists_eq_left]
    exact Iff.rfl

/-- There is a set which has all given sets among its rows. -/
private theorem exists_rows {P ι α r : ZFSet.{u}} (hP : P = powersetIn V ZFSet.omega)
    (hι : ι ∈ V) (hιf : ∀ T ∈ P, ∀ T' ∈ P, ∀ ξ, ZFSet.pair T ξ ∈ ι → ZFSet.pair T' ξ ∈ ι → T = T')
    (hα : α ∈ aleph1In V) (hr : r ∈ V) (hrf : ZFSet.IsFunc α P r) : ∃ G ∈ reals V,
      (∀ β ∈ α, ∀ S : Set ℕ, ZFSet.pair β (natSet S) ∈ r → ∃ n, row G n = S) ∧
      ∀ S ∈ reals V, ∀ ξ ∈ α, ZFSet.pair (natSet S) ξ ∈ ι → ∃ n, row G n = S := by
  have hω := omega_mem (M := V)
  have hPV : P ∈ V := hP ▸ powersetIn_mem hω
  have hαV := trans aleph1In_mem hα
  rcases (isCountableIn_iff_empty_or_surj hαV).mp (isCountableIn_of_mem_aleph1In hα) with
    rfl | ⟨f, hf, hff, hfs⟩
  · exact ⟨∅, by
      have : natSet.{u} ∅ = ∅ := ZFSet.ext fun z ↦ by simp [natSet]
      change natSet ∅ ∈ V
      exact this ▸ empty_mem V, fun β h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ _ ξ h ↦ (ZFSet.notMem_empty _ h).elim⟩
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
  have hrn := isFunction_of_isFunc hrf
  let E (q : ZFSet.{u}) : Prop := ∃ x ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
    ZFSet.pair q x ∈ φ₁ ∧ ZFSet.pair q m ∈ φ₂ ∧ ∃ β ∈ α, ZFSet.pair x β ∈ f ∧
      ((ZFSet.pair q (zfNat 0) ∈ φ₀ ∧ ∃ u ∈ P, ZFSet.pair β u ∈ r ∧ m ∈ u) ∨
       (ZFSet.pair q (zfNat 1) ∈ φ₀ ∧ ∃ u ∈ P, ZFSet.pair u β ∈ ι ∧ m ∈ u))
  let G : Set ℕ := {n | E (zfNat n)}
  have hG (i n m : ℕ) : m ∈ row G (Nat.pair i n) ↔ ∃ β ∈ α, ZFSet.pair (zfNat n) β ∈ f ∧
      ((i = 0 ∧ ∃ u ∈ P, ZFSet.pair β u ∈ r ∧ zfNat m ∈ u) ∨
       (i = 1 ∧ ∃ u ∈ P, ZFSet.pair u β ∈ ι ∧ zfNat m ∈ u)) := by
    change E (zfNat (Nat.pair (Nat.pair i n) m)) ↔ _
    simp only [E, exists_mem_omega, CreatureQSet.Width.pair_iff h0, CreatureQSet.Width.pair_iff h1,
      CreatureQSet.Width.pair_iff h2, Nat.unpair_pair, exists_eq_left, exists_and_left,
      eq_comm (a := i)]
  refine ⟨G, mem_reals (P := E) (by unfold E; zfdef) fun n ↦ Iff.rfl, fun β hβ S hS ↦ ?_,
    fun S hS ξ hξ h ↦ ?_⟩
  · obtain ⟨x, hx, hxβ⟩ := hfs β hβ
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    refine ⟨Nat.pair 0 n, Set.ext fun m ↦ (hG 0 n m).trans ⟨?_, fun hm ↦ ⟨β, hβ, hxβ, .inl ⟨rfl, _,
      (ZFSet.pair_mem_prod.mp (hrf.1 hS)).2, hS, zfNat_mem_natSet.mpr hm⟩⟩⟩⟩
    rintro ⟨β', -, hβ', ⟨-, u, -, hu, hm⟩ | ⟨h, -⟩⟩
    · obtain rfl := hfn.2 _ _ _ hxβ hβ'
      obtain rfl := hrn.2 _ _ _ hS hu
      exact zfNat_mem_natSet.mp hm
    · omega
  · obtain ⟨x, hx, hxβ⟩ := hfs ξ hξ
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    have hSP : natSet.{u} S ∈ P := hP ▸ (mem_powersetIn hω).mpr ⟨hS, natSet_subset S⟩
    refine ⟨Nat.pair 1 n, Set.ext fun m ↦ (hG 1 n m).trans ⟨?_, fun hm ↦ ⟨ξ, hξ, hxβ, .inr ⟨rfl, _,
      hSP, h, zfNat_mem_natSet.mpr hm⟩⟩⟩⟩
    rintro ⟨β', -, hβ', ⟨h, -⟩ | ⟨-, u, hu, huβ, hm⟩⟩
    · omega
    · obtain rfl := hfn.2 _ _ _ hxβ hβ'
      obtain rfl := hιf _ hSP _ hu _ h huβ
      exact zfNat_mem_natSet.mp hm

/-- **Recursion on the countable ordinals.** -/
theorem exists_recursion (hCH : CHIn V) {Φ : ZFSet.{u} → ZFSet.{u} → Prop} (hΦ : Definable2 V Φ)
    {R : Set ℕ → Set ℕ → Prop}
    (hR : ∀ G U : Set ℕ, G ∈ reals V → U ∈ reals V → (Φ (natSet G) (natSet U) ↔ R G U))
    (hex : ∀ G ∈ reals V, ∃ U ∈ reals V, R G U) :
    ∃ ι ∈ V, IsInjection (powersetIn V ZFSet.omega) (aleph1In V) ι ∧
      ∃ r ∈ V, ZFSet.IsFunc (aleph1In V) (powersetIn V ZFSet.omega) r ∧ ∃ U : ZFSet.{u} → Set ℕ,
        (∀ α ∈ aleph1In V, U α ∈ reals V ∧ apply r α = natSet (U α)) ∧
        ∀ α ∈ aleph1In V, ∃ G ∈ reals V, R G (U α) ∧ (∀ β ∈ α, ∃ n, row G n = U β) ∧
          ∀ S ∈ reals V, ∀ ξ ∈ α, ZFSet.pair (natSet S) ξ ∈ ι → ∃ n, row G n = S := by
  have hω := omega_mem (M := V)
  have hP := powersetIn_mem hω
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have h0P : ∅ ∈ powersetIn V ZFSet.omega.{u} :=
    (mem_powersetIn hω).mpr ⟨empty_mem V, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  have hreal {S : Set ℕ} (hS : S ∈ reals V) : natSet.{u} S ∈ powersetIn V ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨hS, natSet_subset S⟩
  have hreal' {u : ZFSet.{u}} (hu : u ∈ powersetIn V ZFSet.omega) :
      ∃ S ∈ reals V, natSet S = u := by
    obtain ⟨huV, hu⟩ := (mem_powersetIn hω).mp hu
    obtain ⟨S, rfl⟩ := exists_natSet hu
    exact ⟨S, huV, rfl⟩
  obtain ⟨ι, hι, hιi⟩ := hCH
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  obtain ⟨r, hr, hstep⟩ := exists_ord_seq_of_step h1 ho hP h0P
    (Step := Step (powersetIn V ZFSet.omega) π ι Φ) (by unfold Step IsRowOf; zfdef [hΦ])
    fun α hα r hr hrf _ ↦ by
      obtain ⟨G, hG, h₁, h₂⟩ := exists_rows rfl hι
        (fun T hT T' hT' ξ h h' ↦ hιi.2 T hT T' hT' ξ
          (ZFSet.pair_mem_prod.mp (hιi.1.1 h)).2 h h') hα hr hrf
      obtain ⟨U, hU, hGU⟩ := hex G hG
      refine ⟨_, hreal hU, _, hreal hG, (hR G U hG hU).mpr hGU, fun β hβ u hu h ↦ ?_,
        fun T hT ξ hξ h ↦ ?_⟩
      · obtain ⟨S, -, rfl⟩ := hreal' hu
        obtain ⟨n, hn⟩ := h₁ β hβ S h
        exact ⟨_, zfNat_mem_omega n, (isRowOf_iff hpi).mpr hn⟩
      · obtain ⟨S, hS, rfl⟩ := hreal' hT
        obtain ⟨n, hn⟩ := h₂ S hS ξ hξ h
        exact ⟨_, zfNat_mem_omega n, (isRowOf_iff hpi).mpr hn⟩
  obtain ⟨hrV, hrf⟩ := (mem_funsIn h1 hP).mp hr
  have hU (α : ZFSet.{u}) (hα : α ∈ aleph1In V) : ∃ S ∈ reals V, apply r α = natSet S := by
    obtain ⟨S, hS, h⟩ := hreal' (apply_mem_codomain hrf hα)
    exact ⟨S, hS, h.symm⟩
  choose! U hU hrU using hU
  refine ⟨ι, hι, hιi, r, hrV, hrf, U, fun α hα ↦ ⟨hU α hα, hrU α hα⟩, fun α hα ↦ ?_⟩
  obtain ⟨g, hg, hΦg, h₁, h₂⟩ := hstep α hα
  obtain ⟨G, hG, rfl⟩ := hreal' hg
  rw [hrU α hα, hR G _ hG (hU α hα)] at hΦg
  refine ⟨G, hG, hΦg, fun β hβ ↦ ?_, fun S hS ξ hξ h ↦ ?_⟩
  · have hβ1 := ho.isTransitive _ hα hβ
    have hp : ZFSet.pair β (apply r β) ∈ r := pair_apply_mem (isFunction_of_isFunc hrf)
      ((dom_eq_of_isFunc hrf).symm ▸ hβ1)
    rw [hrU β hβ1] at hp
    obtain ⟨n, hn, h⟩ := h₁ β hβ _ (hreal (hU β hβ1)) (pair_mem_restrict.mpr ⟨hp, hβ⟩)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, (isRowOf_iff hpi).mp h⟩
  · obtain ⟨n, hn, h⟩ := h₂ _ (hreal hS) ξ hξ h
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, (isRowOf_iff hpi).mp h⟩

end TopologyByExample.Forcing.RandomGuess
