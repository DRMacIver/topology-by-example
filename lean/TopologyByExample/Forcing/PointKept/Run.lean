/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Threshold
import TopologyByExample.Forcing.MeasuredModel.Family
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# Runs of the construction

By recursion we choose a sequence of conditions in the submodel. The next condition is a member of a
sequence of good steps from the last one, with an index beyond all thresholds which matter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params
open MeasuredQSet RandomGuess PartitionTight Encodable ProperIteration Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H θ N s : ZFSet.{u}} {l : ℕ → ℕ} {x : ℕ → Bool}

/-- A sequence of conditions `S n` in the submodel, with finite sets `F n` of tables, which arises
by good steps. The stage `n` begins at the place `L n`. -/
structure Run (h : Setting D V T Y H θ N l) (x : ℕ → Bool) (S F b G : ℕ → ZFSet.{u})
    (L lv c : ℕ → ℕ) : Prop where
  mem : ∀ n, S n ∈ N
  readable : ∀ n, ∃ e, Readable l e (D.poset h.sub h.T_mem h.Y_mem) (S n) (F n)
  decides : ∀ n, Decides l (fun t ↦ node t ∈ S n) (codesAt (S n) (F n)) (readWidth (c n) (c n))
  good : ∀ n, Good D T Y (S n) (F n) (b n) (n + 1) (G n) (L (n + 1)) (lv (n + 1)) (S (n + 1))
    (F (n + 1))
  next : ∀ n, L n < L (n + 1)
  next_level : ∀ n, lv n < L (n + 1)
  light : ∀ n, Light l (c n) x (S n) (F n) (L n)
  avoid : ∀ α ∈ aleph1In M, α ∉ N → ∀ᶠ n in atTop, ∀ j ≥ L n,
    D.pt α j ∉ fixSet D T l (c n) (S n) (F n) j
  right : ∀ α ∈ aleph1In M, α ∈ N → ∃ i, ∀ n ≥ i, α ∈ b n
  tables : ∀ G' ∈ N, ∀ e, IsTable l e (D.poset h.sub h.T_mem h.Y_mem) G' → ∃ n, G n = G'

/-- The members of a sequence in the submodel belong to the submodel. -/
theorem IsSeq.mem_submodel {C 𝔽 B f : ZFSet.{u}} {ℓ : ℕ → ℕ} {S F : ℕ → ZFSet.{u}}
    (h : IsSeq C 𝔽 B f ℓ S F) (hN : ArithModel V θ N) (hf : f ∈ N) (hC : C ∈ N) (h𝔽 : 𝔽 ∈ N)
    (i : ℕ) : S i ∈ N ∧ F i ∈ N := by
  have hne := hN.nonempty
  have hω := hN.omega
  have hCF := prod_mem_submodel hN.model hC h𝔽
  have hi := hN.nat i
  constructor
  · obtain ⟨S', hS', h1⟩ := hN.model.pick (sep_mem_model hN.model hC
      (R := fun S ↦ ∃ m ∈ ZFSet.omega, ∃ z ∈ ZFSet.prod C 𝔽,
        ZFSet.pair (zfNat i) (ZFSet.pair m z) ∈ f ∧ ∃ T ∈ C, ∃ G ∈ 𝔽, z = ZFSet.pair T G ∧ S = T)
        (by bdef hne))
      ⟨S i, ZFSet.mem_sep.mpr ⟨h.cond i, (h.entry_iff (R := fun _ T _ ↦ S i = T)).mpr rfl⟩⟩
    exact (h.entry_iff (R := fun _ T _ ↦ S' = T)).mp (ZFSet.mem_sep.mp h1).2 ▸ hS'
  · obtain ⟨F', hF', h1⟩ := hN.model.pick (sep_mem_model hN.model h𝔽
      (R := fun F ↦ ∃ m ∈ ZFSet.omega, ∃ z ∈ ZFSet.prod C 𝔽,
        ZFSet.pair (zfNat i) (ZFSet.pair m z) ∈ f ∧ ∃ T ∈ C, ∃ G ∈ 𝔽, z = ZFSet.pair T G ∧ F = G)
        (by bdef hne))
      ⟨F i, ZFSet.mem_sep.mpr ⟨h.fin i, (h.entry_iff (R := fun _ _ G ↦ F i = G)).mpr rfl⟩⟩
    exact (h.entry_iff (R := fun _ _ G ↦ F' = G)).mp (ZFSet.mem_sep.mp h1).2 ▸ hF'

namespace Setting

variable (h : Setting D V T Y H θ N l)

include h

/-- An enumeration of finite subsets of the part of the first uncountable ordinal in the
submodel. -/
theorem exists_finsets : ∃ 𝒜 ∈ V, ∃ β ∈ V, ∃ b : ℕ → ZFSet.{u}, (∀ n, b n ∈ 𝒜) ∧
    (∀ (n : ℕ) y, ZFSet.pair (zfNat n) y ∈ β ↔ y = b n) ∧ (∀ n, b n ∈ N) ∧
      (∀ n, b n ⊆ aleph1In M) ∧ (∀ n, {z | z ∈ b n}.Finite) ∧
        ∀ α ∈ aleph1In M, α ∈ N → ∃ i, ∀ n ≥ i, α ∈ b n := by
  have hNV : N ∈ V := h.model.model.elem.1
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hδ : N ∩ aleph1In M ∈ V := inter_mem hNV h.env_mem.Ω
  obtain ⟨e, he, E, hE1, hE2, hE3⟩ := exists_enum hδ (isCountableIn_of_subset hδ hNV
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) h.model.model.elem.2.1)
    (ZFSet.mem_inter.mpr ⟨h.model.nat 0, omega_subset_aleph1In ZFSet.omega_zero⟩)
  let b (n : ℕ) : ZFSet.{u} := ZFSet.sep (fun α ↦ ∃ i ∈ zfNat.{u} n, ZFSet.pair i α ∈ e)
    (N ∩ aleph1In M)
  have hb {n : ℕ} {α : ZFSet.{u}} : α ∈ b n ↔ ∃ i < n, E i = α := by
    constructor
    · intro hα
      obtain ⟨-, i, hi, hiα⟩ := ZFSet.mem_sep.mp hα
      obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp hi
      exact ⟨i, zfNat_mem_iff.mp hi, ((hE2 i α).mp hiα).symm⟩
    · rintro ⟨i, hi, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨hE1 i, _, zfNat_mem_iff.mpr hi, (hE2 i _).mpr rfl⟩
  have hbf (n : ℕ) : {z | z ∈ b n}.Finite :=
    ((Set.finite_lt_nat n).image E).subset fun α hα ↦ hb.mp hα
  have hbs (n : ℕ) : b n ⊆ N ∩ aleph1In M := ZFSet.sep_subset
  have hbV (n : ℕ) : b n ∈ V := by
    have := trans hω (zfNat_mem_omega.{u} n)
    exact sep_mem_of_definable (by zfdef) hδ
  have hA := powersetIn_mem hδ
  refine ⟨powersetIn V (N ∩ aleph1In M), hA, ZFSet.pairSep (fun n a ↦ ∀ y ∈ N ∩ aleph1In M,
    y ∈ a ↔ ∃ i ∈ n, ZFSet.pair i y ∈ e) ZFSet.omega (powersetIn V (N ∩ aleph1In M)),
    pairSep_mem (by zfdef) hω hA, b, fun n ↦ (mem_powersetIn hδ).mpr ⟨hbV n, hbs n⟩, fun n y ↦ ?_,
    fun n ↦ h.model.model.finite_mem (h.model.nat 0) (hbf n) fun z hz ↦
      (ZFSet.mem_inter.mp (hbs n hz)).1, fun n z hz ↦ (ZFSet.mem_inter.mp (hbs n hz)).2, hbf,
    fun α hα hαN ↦ ?_⟩
  · constructor
    · intro h1
      obtain ⟨_, -, _, hy, he', h2⟩ := ZFSet.mem_pairSep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      have hy := ((mem_powersetIn hδ).mp hy).2
      exact ZFSet.ext fun z ↦ ⟨fun hz ↦ ZFSet.mem_sep.mpr ⟨hy hz, (h2 z (hy hz)).mp hz⟩,
        fun hz ↦ (h2 z (hbs n hz)).mpr (ZFSet.mem_sep.mp hz).2⟩
    · rintro rfl
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, (mem_powersetIn hδ).mpr
        ⟨hbV n, hbs n⟩, rfl, fun y hy ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦
          ZFSet.mem_sep.mpr ⟨hy, h⟩⟩⟩
  · obtain ⟨i, -, hi⟩ := hE3 α (ZFSet.mem_inter.mpr ⟨hαN, hα⟩) 0
    exact ⟨i + 1, fun n hn ↦ hb.mpr ⟨i, hn, hi⟩⟩

/-- An enumeration of the tables in the submodel. -/
theorem exists_table_enum {G₀ : ZFSet.{u}} {e₀ : ℕ} (hG₀ : G₀ ∈ N)
    (hG₀t : IsTable l e₀ (D.poset h.sub h.T_mem h.Y_mem) G₀) : ∃ τ ∈ V, ∃ G : ℕ → ZFSet.{u},
      (∀ (n : ℕ) y, ZFSet.pair (zfNat n) y ∈ τ ↔ y = G n) ∧
        (∀ n, G n ∈ N ∧ ∃ e, IsTable l e (D.poset h.sub h.T_mem h.Y_mem) (G n)) ∧
          ∀ G' ∈ N, ∀ e, IsTable l e (D.poset h.sub h.T_mem h.Y_mem) G' → ∃ n, G n = G' := by
  have hNV : N ∈ V := h.model.model.elem.1
  have hl : Ar (reals V) fun p : ℕ × ℕ ↦ l p.1 = p.2 := h.model.model.trans h.ar
  obtain ⟨𝒯, h𝒯, hi⟩ := exists_tables (Q := D.poset h.sub h.T_mem h.Y_mem) (rates_mem hl) hNV
  obtain ⟨τ, hτ, G, hG1, hG2, hG3⟩ := exists_enum h𝒯 (isCountableIn_of_subset h𝒯 hNV
    (fun G hG ↦ ((hi G).mp hG).1) h.model.model.elem.2.1) ((hi G₀).mpr ⟨hG₀, e₀, hG₀t⟩)
  refine ⟨τ, hτ, G, hG2, fun n ↦ (hi _).mp (hG1 n), fun G' hG' e he ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := hG3 G' ((hi G').mpr ⟨hG', e, he⟩) 0
  exact ⟨n, hn⟩

end Setting

/-- Readable conditions decide sets which are narrow with a single number as parameter. -/
theorem Readable.exists_decides {S F : ZFSet.{u}} {e m : ℕ} {hMV : M ⊆ V} {hT : T ∈ V} {hY : Y ∈ V}
    (hr : Readable l e (D.poset hMV hT hY) S F) (hv : D.Valid V)
    (hN : D.N = MeasuredQSet.labels) (hm : {z | z ∈ F}.encard ≤ m) :
    Decides l (fun t ↦ node t ∈ S) (codesAt S F) (readWidth (max e m) (max e m)) := by
  refine (hr.decides hv hN).mono_width (readWidth_mono (le_max_left _ _) ?_)
  refine le_trans ?_ (le_max_right _ _)
  rw [← hr.finite.coe_toFinset, Set.encard_coe_eq_coe_finsetCard] at hm
  exact_mod_cast hm

end TopologyByExample.Forcing.PointKept
