/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Hereditary
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Model.Naturals

/-!
# Reflecting a function on hereditarily countable inputs

Encode a hereditarily countable set by a real recording membership on the
transitive closure and marking the immediate members of the set. The code
still represents the same set in any larger transitive model. A function on
such sets with values subsets of a fixed set of reals can therefore be
recorded as a binary relation on reals. Any model with the trace of this
relation contains the function values at all its hereditarily countable
inputs. No assumption about preservation of cardinals is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CountableCodes

open TransitiveModel PartitionForcing

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {x y r m u a b X D f F : ZFSet.{u}}

local notation "ω" => ZFSet.omega

/-- One column records the marked vertices, the others give the edges. -/
def pack (r m : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n ↦ ∃ i ∈ ω, (n = pairNat i ∅ ∧ i ∈ m) ∨
    ∃ j ∈ ω, n = pairNat i (insert j j) ∧ ZFSet.pair i j ∈ r) ω

private theorem definable_pairNat : Definable3 V (fun n i j ↦ n = pairNat i j) :=
  ((definable3_pairNat (M := V)).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff
    fun _ _ ↦ Iff.rfl

theorem pack_mem (hr : r ∈ V) (hm : m ∈ V) : pack r m ∈ realsIn V := by
  have hω := omega_mem (M := V)
  have he := empty_mem V
  refine (mem_powersetIn hω).mpr ⟨sep_mem_of_definable ?_ hω, ZFSet.sep_subset⟩
  zfdef [definable_pairNat]

private theorem mem_mark (ha : a ∈ ω) : pairNat a ∅ ∈ pack r m ↔ a ∈ m := by
  refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨pairNat_mem_omega ha ZFSet.omega_zero, a, ha,
    .inl ⟨rfl, h⟩⟩⟩
  rintro ⟨-, i, hi, (⟨e, h⟩ | ⟨j, hj, e, -⟩)⟩
  · exact (pairNat_inj ha ZFSet.omega_zero hi ZFSet.omega_zero e).1 ▸ h
  · have hn := (pairNat_inj ha ZFSet.omega_zero hi (ZFSet.omega_succ hj) e).2
    exact (ZFSet.notMem_empty j (hn ▸ ZFSet.mem_insert _ _)).elim

private theorem mem_edge (ha : a ∈ ω) (hb : b ∈ ω) :
    pairNat a (insert b b) ∈ pack r m ↔ ZFSet.pair a b ∈ r := by
  have h := ZFSet.omega_succ hb
  refine ZFSet.mem_sep.trans ⟨?_, fun h' ↦ ⟨pairNat_mem_omega ha h, a, ha,
    .inr ⟨b, hb, rfl, h'⟩⟩⟩
  rintro ⟨-, i, hi, (⟨e, -⟩ | ⟨j, hj, e, he⟩)⟩
  · have hn := (pairNat_inj ha h hi ZFSet.omega_zero e).2
    exact (ZFSet.notMem_empty b (hn ▸ ZFSet.mem_insert _ _)).elim
  · obtain ⟨rfl, h'⟩ := pairNat_inj ha h hi (ZFSet.omega_succ hj) e
    exact insert_self_inj h' ▸ he

/-- The real `u` records a code of `x` on natural numbers. -/
def Represents (V : Set ZFSet.{u}) [TransitiveModel V] (x u : ZFSet.{u}) : Prop :=
  ∃ r ∈ powersetIn V natPairs, ∃ m ∈ realsIn V, Code V x (ZFSet.pair r m) ∧ u = pack r m

theorem Represents.unique (hx : Represents V x u) (hy : Represents V y u) : x = y := by
  obtain ⟨r, hr, m, hm, hx, rfl⟩ := hx
  obtain ⟨r', hr', m', hm', hy, he⟩ := hy
  have he₁ : r = r' := by
    have h (z) (hz : z ∈ natPairs) : z ∈ r ↔ z ∈ r' := by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      rw [← mem_edge (m := m) ha hb, he, mem_edge ha hb]
    exact ZFSet.ext fun z ↦ ⟨fun hz ↦ (h z (((mem_powersetIn natPairs_mem).mp hr).2 hz)).mp hz,
      fun hz ↦ (h z (((mem_powersetIn natPairs_mem).mp hr').2 hz)).mpr hz⟩
  have he₂ : m = m' := by
    have h (z) (hz : z ∈ ω) : z ∈ m ↔ z ∈ m' := by
      rw [← mem_mark (r := r) hz, he, mem_mark hz]
    exact ZFSet.ext fun z ↦ ⟨fun hz ↦ (h z (((mem_powersetIn omega_mem).mp hm).2 hz)).mp hz,
      fun hz ↦ (h z (((mem_powersetIn omega_mem).mp hm').2 hz)).mpr hz⟩
  subst r' m'
  exact ZFSet.ext fun _ ↦ ⟨fun h ↦ hx.subset hy h, fun h ↦ hy.subset hx h⟩

private theorem definable_pack : Definable3 V fun u r m ↦ u = pack r m := by
  have hω := omega_mem (M := V)
  have he := empty_mem V
  have h : Definable3 V fun u r m ↦ u ⊆ ω ∧ ∀ n ∈ ω, n ∈ u ↔ ∃ i ∈ ω,
      (n = pairNat i ∅ ∧ i ∈ m) ∨ ∃ j ∈ ω, n = pairNat i (insert j j) ∧ ZFSet.pair i j ∈ r := by
    zfdef [definable_pairNat]
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨hs, h⟩ ↦ ZFSet.ext fun n ↦ ?_, fun h ↦ ?_⟩
  · exact ⟨fun hn ↦ ZFSet.mem_sep.mpr ⟨hs hn, (h n (hs hn)).mp hn⟩,
      fun hn ↦ (h n (ZFSet.mem_sep.mp hn).1).mpr (ZFSet.mem_sep.mp hn).2⟩
  · rw [show ρ 0 = pack (ρ 1) (ρ 2) from h]
    exact ⟨ZFSet.sep_subset, fun n hn ↦ ZFSet.mem_sep.trans (and_iff_right hn)⟩

theorem definable_represents : Definable2 V (Represents V) := by
  have ht := definable_tc (V := V)
  have htm : ∀ x ∈ V, tc x ∈ V := fun _ ↦ tc_mem
  have hi := definable_isInjection (V := V)
  have h1 := aleph1In_mem (M := V)
  have h2 := powersetIn_mem (natPairs_mem (V := V))
  have h3 := realsIn_mem (V := V)
  have hp := definable_pack (V := V)
  unfold Represents Code
  zfdef [ht, htm, hi, hp]

/-- An old real representing the given hereditarily countable set in the larger model. -/
theorem exists_represents (hVW : V ⊆ W) (hx : x ∈ heredCardLtIn V (aleph1In V)) :
    ∃ u ∈ realsIn V, Represents W x u := by
  obtain ⟨hx, κ, hκ, hk⟩ := (mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In).mp hx
  have hw := omega_mem (M := V)
  have ht := tc_mem hx
  obtain ⟨e, he, hi⟩ := hasInjectionIn_trans ht (trans aleph1In_mem hκ) hw hk
    (hasInjectionIn_of_mem_cardSuccIn hw hκ)
  let r := ZFSet.pairSep (fun i j ↦ ∃ y ∈ tc x, ∃ z ∈ y, ZFSet.pair z i ∈ e ∧
    ZFSet.pair y j ∈ e) ω ω
  let m := ZFSet.sep (fun i ↦ ∃ y ∈ x, ZFSet.pair y i ∈ e) ω
  have hr : r ∈ V := pairSep_mem (by zfdef) hw hw
  have hm : m ∈ V := sep_mem_of_definable (by zfdef) hw
  refine ⟨_, pack_mem hr hm, r, (mem_powersetIn natPairs_mem).mpr ⟨hVW hr, ?_⟩, m,
    (mem_powersetIn omega_mem).mpr ⟨hVW hm, ZFSet.sep_subset⟩,
    ⟨e, hVW he, isInjection_of_subset hi omega_subset_aleph1In, r, hVW hr, m, hVW hm,
      rfl, fun i _ j _ ↦ ?_, fun i _ ↦ ?_⟩, rfl⟩
  · intro p hp
    obtain ⟨i, hi, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩
  · refine pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨?_, ?_, h⟩⟩
    · obtain ⟨_, -, _, -, hz, -⟩ := h
      exact (ZFSet.pair_mem_prod.mp (hi.1.1 hz)).2
    · obtain ⟨_, -, _, -, -, hy⟩ := h
      exact (ZFSet.pair_mem_prod.mp (hi.1.1 hy)).2
  · refine ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
    obtain ⟨_, -, hy⟩ := h
    exact (ZFSet.pair_mem_prod.mp (hi.1.1 hy)).2

/-- Record a function on the real codes of its arguments. -/
def graph (W : Set ZFSet.{u}) [TransitiveModel W] (D X f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun u y ↦ ∃ x ∈ D, Represents W x u ∧ y ∈ apply f x) (realsIn W) X

theorem graph_mem (hD : D ∈ W) (hX : X ∈ W) (hf : f ∈ W) : graph W D X f ∈ W := by
  refine pairSep_mem ?_ realsIn_mem hX
  zfdef [definable_represents]

/-- From the trace of the coded graph recover all old values on hereditarily
countable inputs. The values themselves can be uncountable. -/
theorem value_mem (hVW : V ⊆ W) (hX : X ∈ V) (hF : F ∈ V)
    (h : ∀ u ∈ realsIn V, ∀ y ∈ X, ZFSet.pair u y ∈ F ↔ ZFSet.pair u y ∈ graph W D X f)
    (hx : x ∈ D) (hc : x ∈ heredCardLtIn V (aleph1In V)) (hs : apply f x ⊆ X) :
    apply f x ∈ V := by
  obtain ⟨u, hu, hr⟩ := exists_represents hVW hc
  obtain ⟨huV, huω⟩ := (mem_powersetIn omega_mem).mp hu
  have huW := (mem_powersetIn omega_mem).mpr ⟨hVW huV, huω⟩
  have he : apply f x = ZFSet.sep (fun y ↦ ZFSet.pair u y ∈ F) X := by
    refine ZFSet.ext fun y ↦ Iff.trans ?_ ZFSet.mem_sep.symm
    constructor
    · exact fun hy ↦ ⟨hs hy, (h _ hu _ (hs hy)).mpr (pair_mem_pairSep.mpr
        ⟨huW, hs hy, _, hx, hr, hy⟩)⟩
    · rintro ⟨hy, h'⟩
      obtain ⟨-, -, z, -, hz, hy'⟩ := pair_mem_pairSep.mp ((h _ hu _ hy).mp h')
      exact hr.unique hz ▸ hy'
  rw [he]
  exact sep_mem_of_definable (by zfdef) hX

end TopologyByExample.Forcing.CountableCodes
