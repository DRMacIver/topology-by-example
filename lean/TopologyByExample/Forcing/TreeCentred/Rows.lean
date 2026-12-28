/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeCentred.Split
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Using a Δ-system of finite sets

Each point of a finite set in a Δ-system outside the root can be obtained
from one of finitely many functions tending to the first uncountable ordinal.
Also, a directed graph with finite out-degree has an unbounded independent
set on every unbounded set of vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I a : ZFSet.{u}} {m : ℕ}
local notation "O" => aleph1In V

/-- Pad an absent coordinate of a block by the index of the block. -/
theorem IsBlocks.rising (h : IsBlocks V I a m) (k : ℕ) :
    ∃ g, Rising V I g ∧ ∀ i ∈ I, ∀ x, Tr a i x (zfNat k) → apply g i = x := by
  have ha := h.num_mem
  have hI := h.mem
  have hk := zfNat_mem (M := V) k
  have ho := aleph1In_mem (M := V)
  have hxo {i x} (hx : Tr a i x (zfNat k)) :=
    (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (h.num_sub hx)).2).1
  obtain ⟨g, hg, hf, he⟩ := exists_selector_of_definable ho ho (P := fun i x ↦
    (Tr a i x (zfNat k) ∧ i ∈ I) ∨ (x = i ∧ ∀ y ∈ O, i ∈ I → ¬ Tr a i y (zfNat k)))
    (by unfold Tr; zfdef) fun i hi ↦ by
      by_cases h : ∃ x ∈ O, Tr a i x (zfNat k) ∧ i ∈ I
      · obtain ⟨x, hx, h⟩ := h
        exact ⟨x, hx, .inl h⟩
      exact ⟨i, hi, .inr ⟨rfl, fun y hy h' hy' ↦ h ⟨y, hy, hy', h'⟩⟩⟩
  refine ⟨g, ⟨hg, hf, fun β hb ↦ ?_⟩, fun i hi x hx ↦ ?_⟩
  · by_contra! hn
    have hb' := (isLimitOrdinal_aleph1In (M := V)).2.2 _ hb
    have := trans ho hb
    let J := ZFSet.sep (fun i ↦ β ∉ apply g i) I
    have hJ : J ∈ V := sep_mem_of_definable (by zfdef) hI
    have hji : J ⊆ I := ZFSet.sep_subset
    have hju : IsCofinalAleph1In V J := fun γ hγ ↦ by
      obtain ⟨i, hi, h1, h2⟩ := hn _ hγ
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hi, h2⟩, h1⟩
    obtain ⟨x, hx, hu⟩ := hju.exists_fibre hJ (hji.trans h.sub) (trans ho hb')
      (isCountableIn_of_mem_aleph1In hb') (K := fun i x ↦ apply g i = x) (by zfdef) fun i hi ↦ by
        refine ⟨apply g i, ?_, rfl⟩
        rcases (isOrdinal_aleph1In.mem (apply_mem_codomain hf (h.sub (hji hi)))).mem_trichotomous
            (isOrdinal_aleph1In.mem hb) with e | e | e
        exacts [ZFSet.mem_insert_of_mem _ e, ZFSet.mem_insert_iff.mpr (.inl e),
          ((ZFSet.mem_sep.mp hi).2 e).elim]
    have hv {i} (hi : i ∈ ZFSet.sep (fun i ↦ apply g i = x) J) (hβi : β ∈ i) :
        i ∈ I ∧ Tr a i x (zfNat k) := by
      obtain ⟨hi, hi'⟩ := ZFSet.mem_sep.mp hi
      refine ⟨hji hi, ?_⟩
      rw [← hi']
      exact (he i (h.sub (hji hi))).elim And.left fun h' ↦
        ((ZFSet.mem_sep.mp hi).2 (h'.1.symm ▸ hβi)).elim
    obtain ⟨i, hi, hβi⟩ := hu _ hb
    have hiv := h.sub (hv hi hβi).1
    obtain ⟨j, hj, hij⟩ := hu _ hiv
    have hjv := h.sub (hji (ZFSet.mem_sep.mp hj).1)
    obtain ⟨h1, h2⟩ := hv hi hβi
    obtain ⟨h3, h4⟩ := hv hj ((isOrdinal_aleph1In.mem hjv).isTransitive.mem_trans hβi hij)
    exact ZFSet.mem_irrefl _ (h.order _ h1 _ h3 hij _ _ _ _ h2 h4)
  · exact (he i (h.sub hi)).elim (fun h' ↦ h.inj _ hi _ _ _ h'.1 hx)
      fun h' ↦ (h'.2 _ (hxo hx) hi hx).elim

/-- Represent every varying point in the finite sets by one of finitely many
rising functions. The second entry of each pair in `f` is auxiliary data. -/
theorem exists_rising_rows (hi : I ∈ V) (hs : I ⊆ O) (hu : IsCofinalAleph1In V I)
    {f : ZFSet.{u}} (hf : f ∈ V) {s n : ZFSet.{u} → ZFSet.{u}}
    (he : ∀ i ∈ I, apply f i = ZFSet.pair (s i) (n i))
    (ha : ∀ i ∈ I, s i ∈ finSubsetsIn V O) :
    ∃ J ∈ V, J ⊆ I ∧ IsCofinalAleph1In V J ∧ ∃ m : ℕ, ∃ g : ℕ → ZFSet.{u},
      (∀ k < m, Rising V J (g k)) ∧ ∀ i ∈ J, ∀ j ∈ J, ∀ x ∈ s i, x ∉ s j →
        ∃ k < m, apply (g k) i = x := by
  have ho := aleph1In_mem (M := V)
  let ρ := ZFSet.pairSep (fun i x ↦ ∃ s ∈ V, ∃ n ∈ V, apply f i = ZFSet.pair s n ∧ x ∈ s) I O
  have hρ : ρ ∈ V := pairSep_mem (by zfdef) hi ho
  have hm {i} (h : i ∈ I) := (mem_finSubsetsIn ho).mp (ha i h)
  have he' {i x} (h : i ∈ I) : ZFSet.pair i x ∈ ρ ↔ x ∈ s i := by
    rw [pair_mem_pairSep]
    constructor
    · rintro ⟨_, _, s', _, n', _, eq, hx⟩
      exact (ZFSet.pair_inj.mp ((he _ h).symm.trans eq)).1.symm ▸ hx
    · intro hx
      have hv : ZFSet.pair (s i) (n i) ∈ V := he _ h ▸ apply_mem hf (trans hi h)
      exact ⟨h, (hm h).2.1 hx, _, (hm h).1, _, (of_pair_mem hv).2, he _ h, hx⟩
  obtain ⟨J, r, a, m, hji, hr, hnum, -, hb⟩ := exists_blocks hρ (by
    intro z hz
    obtain ⟨i, hi, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hs hi, hx⟩) hi hs hu fun i h ↦
      (hm h).2.2.finite.subset fun _ hx ↦ (he' h).mp hx
  choose g hg hv using hb.rising
  refine ⟨J, hb.mem, hji, hb.cofinal, m, g, fun k _ ↦ hg k, fun i hi j hj x hx hnx ↦ ?_⟩
  have hix := (he' (hji hi)).mpr hx
  obtain ⟨n, hn⟩ := hnum i hi x
    (fun h ↦ hnx ((he' (hji hj)).mp (hr i hi j hj x h hix))) hix
  obtain ⟨k, hk, rfl⟩ := hb.bound i hi _ _ hn
  exact ⟨k, hk, hv k i hi x hn⟩

/-- An unbounded independent set for a directed graph of finite out-degree. -/
theorem exists_independent (hi : I ∈ V) (hs : I ⊆ O) (hu : IsCofinalAleph1In V I)
    {D : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V D)
    (hf : ∀ i ∈ I, {j | j ∈ I ∧ D i j}.Finite) :
    ∃ J ∈ V, J ⊆ I ∧ IsCofinalAleph1In V J ∧ ∀ i ∈ J, ∀ j ∈ J, i ≠ j → ¬ D i j := by
  let ρ := ZFSet.pairSep (fun i j ↦ i = j ∨ D i j) I I
  have hρ : ρ ∈ V := pairSep_mem (by zfdef [hd]) hi hi
  have hfin (i) (h : i ∈ I) : {x | ZFSet.pair i x ∈ ρ}.Finite := by
    refine ((hf i h).insert i).subset fun j hj ↦ ?_
    obtain ⟨_, hj, e⟩ := pair_mem_pairSep.mp hj
    exact e.elim (fun e ↦ .inl e.symm) (fun h ↦ .inr ⟨hj, h⟩)
  obtain ⟨J, r, a, m, hji, hr, hn, -, hb⟩ := exists_blocks hρ (by
    intro z hz
    obtain ⟨i, hi, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hs hi, hs hj⟩) hi hs hu hfin
  obtain ⟨i₀, hi₀, -⟩ := hb.cofinal _ (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨β, hβ, hbound⟩ := exists_aleph1In_above_finite (hfin _ (hji hi₀))
    fun _ hx ↦ hs (pair_mem_pairSep.mp hx).2.1
  have := trans aleph1In_mem hβ
  refine ⟨_, sep_mem_of_definable (by zfdef) hb.mem, ZFSet.sep_subset.trans hji,
    hb.cofinal.above hb.sub hβ, fun i hi j hj hij h ↦ ?_⟩
  obtain ⟨hi, -⟩ := ZFSet.mem_sep.mp hi
  obtain ⟨hj, hb'⟩ := ZFSet.mem_sep.mp hj
  have hjj : ZFSet.pair j j ∈ ρ := pair_mem_pairSep.mpr ⟨hji hj, hji hj, .inl rfl⟩
  have hnr : j ∉ r := fun h ↦
    ZFSet.mem_asymm hb' (hbound j (hr _ hj _ hi₀ _ h hjj))
  obtain ⟨k, hk⟩ := hn i hi j hnr (pair_mem_pairSep.mpr ⟨hji hi, hji hj, .inr h⟩)
  obtain ⟨l, hl⟩ := hn j hj j hnr hjj
  rcases (isOrdinal_aleph1In.mem (hb.sub hi)).mem_trichotomous
      (isOrdinal_aleph1In.mem (hb.sub hj)) with he | he | he
  exacts [ZFSet.mem_irrefl j (hb.order i hi j hj he _ _ _ _ hk hl), hij he,
    ZFSet.mem_irrefl j (hb.order j hj i hi he _ _ _ _ hl hk)]

assert_standard_axioms exists_rising_rows
assert_standard_axioms exists_independent

end TopologyByExample.Forcing.PnRows
