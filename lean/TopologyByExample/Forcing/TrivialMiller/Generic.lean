/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Strings
public import TopologyByExample.Forcing.TrivialGluing.RandomTrees
public import TopologyByExample.Forcing.TrivialMiller.Counting
import TopologyByExample.Forcing.TestSystems.Tables
import TopologyByExample.Forcing.TrivialGluing.Embedding
import TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import TopologyByExample.Forcing.RandomSouslin.Compare
import TopologyByExample.Forcing.ColumnModels.RandomValues

/-!
# Almost every point is generic

The branches of a condition of random forcing for one real form a set of positive measure. If a
dense set of conditions belongs to the model, then almost every point of the Cantor space is a
branch of a member of this set. The sets of branches of two incompatible conditions have a common
part of measure zero.

* `strs`: the set of strings given by a condition.
* `bits_body_pos`, `ae_exists_mem`, `ae_not_both`: these facts.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialMiller

open MeasureTheory PartitionTight FairBits TrivialGluing TransitiveModel RandomColumns

/-- The strings which correspond to the members of `T`. -/
@[expose] def strs (T : ZFSet.{u}) : Set Str := {s | toSet s ∈ T}

/-- The coin tosses indexed by the natural numbers are independent fair bits. -/
private theorem map_coinMeasure : coinMeasure.{u}.map (fun x i ↦ x (zfNat i)) = bits := by
  classical
  have hm : Measurable fun (x : ZFSet.{u} → Bool) (i : ℕ) ↦ x (zfNat i) :=
    measurable_pi_iff.mpr fun i ↦ measurable_pi_apply _
  refine Measure.eq_infinitePi _ fun s t ht ↦ ?_
  rw [Measure.map_apply hm (.pi s.countable_toSet fun i _ ↦ ht i)]
  have h : (fun (x : ZFSet.{u} → Bool) (i : ℕ) ↦ x (zfNat i)) ⁻¹' Set.pi s t =
      Set.pi (s.image zfNat : Finset ZFSet.{u}) fun z ↦ t (Function.invFun zfNat z) := by
    ext x
    simp [Set.mem_pi, Function.leftInverse_invFun zfNat_injective _]
  rw [h, coinMeasure, Measure.infinitePi_pi _ fun _ _ ↦ (Set.toFinite _).measurableSet,
    Finset.prod_image fun i _ j _ h ↦ zfNat_injective h]
  simp only [Function.leftInverse_invFun zfNat_injective _]
  rfl

private theorem bit_eq (b : Bool) : PartitionTight.bit.{u} b = RandomColumns.bit b := by
  cases b <;> simp [PartitionTight.bit, RandomColumns.bit, zfNat]

private theorem toSet_seg (y : ℕ → Bool) (n : ℕ) :
    toSet.{u} (seg y n) = rndOfFinBool fun i : Fin n ↦ y i := by
  have hw : (rndOfFinBool.{u} fun i : Fin n ↦ y i) = word y n := rfl
  rw [hw]
  have key (i : ℕ) (b : Bool) : ZFSet.pair (zfNat i) (PartitionTight.bit b) ∈ toSet.{u} (seg y n) ↔
      ZFSet.pair (zfNat i) (PartitionTight.bit b) ∈ word.{u} y n := by
    rw [pair_mem_toSet, pair_mem_word]
    constructor
    · intro h
      have hi : i < n := by
        have := (List.getElem?_eq_some_iff.mp h).1
        simpa [seg] using this
      refine ⟨i, hi, rfl, ?_⟩
      have : y i = b := by simpa [seg, hi] using h
      rw [this, bit_eq]
    · rintro ⟨k, hk, h1, h2⟩
      obtain rfl := zfNat_injective h1
      have h2' : PartitionTight.bit b = PartitionTight.bit (y i) := h2.trans (bit_eq _).symm
      have h3 : b = y i := Encodable.encode_injective (zfNat_injective h2')
      simp [seg, hk, h3]
  ext z
  constructor
  · intro hz
    obtain ⟨i, b, -, rfl⟩ := exists_of_mem_toSet hz
    exact (key i b).mp hz
  · intro hz
    obtain ⟨i, hi, c, hc, rfl⟩ := ZFSet.mem_prod.mp ((word_isFunc y n).1 hz)
    obtain ⟨i, -, rfl⟩ := RandomGuess.mem_zfNat.mp hi
    obtain ⟨b, rfl⟩ := exists_bit hc
    exact (key i b).mpr hz

/-- The point given by a sequence of coin tosses. -/
private def pt (x : ZFSet.{u} → Bool) (i : ℕ) : Bool := x (zfNat i)

private theorem measurable_pt : Measurable (pt.{u}) :=
  measurable_pi_iff.mpr fun _ ↦ measurable_pi_apply _

private theorem mem_branches {x : ZFSet.{u} → Bool} {T : ZFSet.{u}} :
    x ∈ branches (fun i ↦ zfNat i) T ↔ pt x ∈ body (strs T) :=
  forall_congr' fun n ↦ by
    change _ ↔ toSet.{u} (seg (pt x) n) ∈ T
    rw [toSet_seg]
    rfl

section

variable {W : CTM.{u}} {T T' D : ZFSet.{u}}

/-- The strings given by a condition are closed under initial segments. -/
theorem closed_strs (hT : T ∈ (randomTrees W.carrier).P) : Closed (strs T) := by
  have h := (mem_randomTreesP.mp hT).2.1.1
  intro s t hst ht
  have ht' : toSet t ∈ T := ht
  obtain ⟨y, hy⟩ : ∃ y : ℕ → Bool, t = seg y t.length := by
    refine ⟨fun i ↦ t.getD i false, List.ext_getElem (by simp [seg]) fun i h1 h2 ↦ ?_⟩
    simp [seg, h1]
  have hl := hst.length_le
  have hs : s = seg y s.length := by
    rw [List.prefix_iff_eq_take] at hst
    rw [hy, take_seg hl] at hst
    exact hst
  rw [hy, toSet_seg] at ht'
  change toSet s ∈ T
  rw [hs, toSet_seg]
  exact h.word_mem hl ht'

/-- **The branches of a condition form a set of positive measure.** -/
theorem bits_body_pos (hT : T ∈ (randomTrees W.carrier).P) : 0 < bits.real (body (strs T)) := by
  have h := mem_randomTreesP.mp hT
  rw [← coinMeasure_branches (a := fun i ↦ zfNat i) zfNat_injective h.2.1.1] at h
  rw [show bits = coinMeasure.{u}.map pt from map_coinMeasure.symm,
    map_measureReal_apply measurable_pt (measurableSet_body _)]
  convert h.2.2 using 2
  ext x
  exact mem_branches.symm

private theorem ae_generic (W : CTM.{u}) : ∀ᵐ x ∂coinMeasure.{u}, ∃ G,
    IsGeneric (randomTrees W.carrier) G ∧ ∀ T, T ∈ G ↔ T ∈ (randomTrees W.carrier).P ∧
      pt x ∈ body (strs T) := by
  have he := denseEmbedding W.carrier
  have hid := idFunc_injection.{u}
  filter_upwards [ae_isGeneric W (W := ZFSet.omega) omega_mem fun _ h ↦ h] with x hx
  refine ⟨_, isGeneric_pull he hx, fun T ↦ ?_⟩
  have ha (i : ℕ) : apply (idFunc ZFSet.omega) (zfNat.{u} i) = zfNat i :=
    apply_eq_of_mem (isFunction_of_isFunc hid.1) (pair_mem_idFunc.mpr ⟨zfNat_mem_omega i, rfl⟩)
  constructor
  · rintro ⟨c, hc, h1⟩
    refine ⟨(he.sub _ _ h1).1, mem_branches.mp fun n ↦ ?_⟩
    obtain ⟨_, -, _, -, h2, rfl⟩ := ZFSet.mem_pairSep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨-, e, T', h3, h4⟩ := hc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
    simpa only [ha] using h4 n
  · rintro ⟨hT, h1⟩
    have h2 : ZFSet.pair (idFunc ZFSet.omega) T ∈ rndPosetP W.carrier ZFSet.omega :=
      (ZFSet.mem_sep.mp (show T ∈ randomTreesP W.carrier from hT)).2
    refine ⟨_, ⟨h2, _, T, rfl, fun n ↦ ?_⟩, ZFSet.mem_pairSep.mpr ⟨T, hT, _, h2, rfl, rfl⟩⟩
    simp only [ha]
    exact mem_branches.mpr h1 n

/-- **Almost every point is a branch of a member of a given dense set.** -/
theorem ae_exists_mem (hD : D ∈ W.carrier)
    (hd : ∀ T ∈ (randomTrees W.carrier).P, ∃ S ∈ D, (randomTrees W.carrier).Le S T) :
    ∀ᵐ x ∂bits, ∃ T ∈ D, x ∈ body (strs T) := by
  have hc : {T | T ∈ D}.Countable := W.countable.mono fun T hT ↦ trans hD hT
  have hm : MeasurableSet {x | ∃ T ∈ D, x ∈ body (strs T)} := by
    have : {x | ∃ T ∈ D, x ∈ body (strs T)} = ⋃ T ∈ {T | T ∈ D}, body (strs T) := by
      ext
      simp
    exact this ▸ .biUnion hc fun T _ ↦ measurableSet_body _
  rw [show bits = coinMeasure.{u}.map pt from map_coinMeasure.symm]
  refine (ae_map_iff measurable_pt.aemeasurable hm).mpr ?_
  filter_upwards [ae_generic W] with x ⟨G, hG, h⟩
  obtain ⟨T, hT, hTD⟩ := hG.meets_dense D hD hd
  exact ⟨T, hTD, ((h T).mp hT).2⟩

/-- **Incompatible conditions have almost no common branches.** -/
theorem ae_not_both (hT : T ∈ (randomTrees W.carrier).P) (hT' : T' ∈ (randomTrees W.carrier).P)
    (h : ¬ (randomTrees W.carrier).Compat T T') :
    ∀ᵐ x ∂bits, ¬ (x ∈ body (strs T) ∧ x ∈ body (strs T')) := by
  rw [show bits = coinMeasure.{u}.map pt from map_coinMeasure.symm]
  refine (ae_map_iff measurable_pt.aemeasurable
    ((measurableSet_body _).inter (measurableSet_body _)).compl).mpr ?_
  filter_upwards [ae_generic W] with x ⟨G, hG, hx⟩ ⟨h1, h2⟩
  exact h (hG.compat ((hx T).mpr ⟨hT, h1⟩) ((hx T').mpr ⟨hT', h2⟩))

end

end TopologyByExample.Forcing.TrivialMiller
