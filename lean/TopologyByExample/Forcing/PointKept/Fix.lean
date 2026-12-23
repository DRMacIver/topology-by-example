/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Steps
public import TopologyByExample.Forcing.PointKept.Cuts
public import TopologyByExample.Forcing.PointKept.Limit
public import TopologyByExample.Forcing.PointKept.Names
public import TopologyByExample.Forcing.MeasuredQSet.Params
public import TopologyByExample.Forcing.CreatureQSet.Slaloms
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.CreatureQSet.Primitive
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# Big sets of labels and their fixed points

The big sets of labels at the levels in a set `T`, and the values of the functions of the family
which are fixed by a set of labels, are arithmetical in the reals of a countable elementary
submodel. All functions whose index is not in the submodel avoid the narrow slaloms of the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params
open MeasuredQSet RandomGuess PartitionTight Encodable ProperIteration Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H θ N P : ZFSet.{u}}

/-- The set `O` of labels is big at the level `j`, if this level belongs to `T`. -/
def BigIn (D : Params M) (T : ZFSet.{u}) (j n : ℕ) (O : Finset ℕ) : Prop :=
  zfNat j ∈ T → D.BigAt j n (O : Set ℕ)

/-- The values at the place `i` of the functions which are fixed by the set `O` of labels. -/
def fixedPts (D : Params M) (T : ZFSet.{u}) (i : ℕ) (O : Finset ℕ) : Set ℕ :=
  {p | zfNat i ∈ T ∧ ∃ α ∈ aleph1In M, ZFSet.pair α (ZFSet.pair (zfNat i) (zfNat p)) ∈ D.x ∧
    D.Fixes α i (O : Set ℕ)}

/-- **Big sets of labels can be thinned.** -/
theorem thins_bigIn (h : D.sys.Thins) (T : ZFSet.{u}) : Thins (BigIn D T) := by
  classical
  intro j _ O A hA hne hc
  by_cases hT : zfNat j ∈ T
  · by_cases hO : ∃ n, D.sys.Big j (n + 1) (O : Set ℕ)
    · obtain ⟨m, hm⟩ := D.sys.bounded j
      have hfin : {n | D.sys.Big j (n + 1) (O : Set ℕ)}.Finite :=
        (Set.finite_le_nat m).subset fun n hn ↦ (Nat.le_succ n).trans (hm _ _ hn)
      obtain ⟨n, hn, hmax⟩ := hfin.exists_maximalFor id _ hO
      obtain ⟨O₁, h1, h2⟩ := h hn hA hc
      refine ⟨O₁, h1, Finset.coe_nonempty.mp (D.sys.nonempty h2), fun k hk _ ↦ ?_⟩
      have h4 : k ≤ n := by
        by_contra h5
        exact h5 (hmax (show k ∈ {n | D.sys.Big j (n + 1) (O : Set ℕ)} from hk hT)
          (by simp only [id]; omega))
      exact D.sys.mono h2 h4
    · exact ⟨A, subset_rfl, hne, fun n hn ↦ (hO ⟨n, hn hT⟩).elim⟩
  · exact ⟨A, subset_rfl, hne, fun _ _ h ↦ (hT h).elim⟩

/-- **Big sets of labels have few fixed points.** -/
theorem encard_fixedPts_le {i : ℕ} {O : Finset ℕ} (h : BigIn D T i 0 O) :
    (fixedPts D T i O).encard ≤ D.sys.fix i := by
  by_cases hT : zfNat i ∈ T
  · have hb := h hT
    refine le_trans (Set.encard_le_encard
      (t := (fixed (Num.P i) (D.r i) (O : Set ℕ) : Set ℕ)) ?_) ?_
    · rintro p ⟨-, α, hα, hp, hf⟩
      have hp' := zfNat_injective ((pair_mem_x hα).mp hp)
      have hr {d : ℕ} (hd : d ∈ (O : Set ℕ)) :
          ZFSet.pair (ZFSet.pair α (zfNat i)) (zfNat d) ∈ D.E ↔ D.r i d p := by
        rw [D.mem_E]
        constructor
        · rintro ⟨a, ha, -, h⟩
          rwa [hp', ← zfNat_injective ((pair_mem_x hα).mp ha)]
        · exact fun h ↦ ⟨p, hp, D.sys.lt hb d hd, h⟩
      refine Finset.mem_coe.mpr (mem_fixed.mpr ⟨hp' ▸ pt_lt hα i, fun d hd d' hd' ↦ ?_⟩)
      rw [← hr hd, ← hr hd']
      exact hf d hd d' hd'
    · rw [Set.encard_coe_eq_coe_finsetCard]
      exact_mod_cast hb.card_fixed
  · have : fixedPts D T i O = ∅ := Set.eq_empty_of_forall_notMem fun p hp ↦ hT hp.1
    simp [this]

section Model

/-- **Big sets of labels are arithmetical.** -/
theorem ar_bigIn (hN : ArithModel V θ N) (hL : Large V P H) (hK : (env D V T Y H).In {x | x ∈ N}) :
    Ar (reals N) fun p : ℕ × ℕ × List ℕ ↦ BigIn D T p.1 p.2.1 p.2.2.toFinset := by
  have h𝒩 := hN.arithClosed
  have hne := hN.nonempty
  have hω := hN.omega
  have hH : H ∈ N := hK.H
  have hβ : D.β ∈ N := hK.β
  have hT : T ∈ N := hK.T
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model hN (R := fun n j k ↦ ∃ o : List ℕ,
    encode (j, k, o) = n) (by arith h𝒩)
  obtain ⟨χ, hχ, hχi⟩ := exists_rel_model hN (R := fun n d _ ↦ ∃ (j k : ℕ) (o : List ℕ),
    encode (j, k, o) = n ∧ d ∈ o) (by arith h𝒩)
  have h1 := MeasuredQSet.ar_mem (hN.real (R := fun n ↦ ∃ j ∈ ZFSet.omega.{u},
    ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair n (ZFSet.pair j k) ∈ φ ∧ (j ∈ T → ∃ O ∈ H,
      ZFSet.pair j (ZFSet.pair k O) ∈ D.β ∧
        (∀ d ∈ O, d ∈ ZFSet.omega.{u} ∧ ZFSet.pair n (ZFSet.pair d d) ∈ χ) ∧
          ∀ d ∈ ZFSet.omega.{u}, ZFSet.pair n (ZFSet.pair d d) ∈ χ → d ∈ O)) (by bdef hne))
  refine (h1.comp h𝒩 Primrec.encode).of_iff fun ⟨j, k, o⟩ ↦ ?_
  have hd (d : ℕ) : ZFSet.pair (zfNat (encode (j, k, o))) (ZFSet.pair (zfNat d) (zfNat d)) ∈ χ ↔
      d ∈ o := by
    refine (hχi _ _ _).trans ⟨?_, fun h ↦ ⟨j, k, o, rfl, h⟩⟩
    rintro ⟨j', k', o', he, h⟩
    obtain ⟨-, h2⟩ := Prod.mk.inj (encode_injective he)
    exact (Prod.mk.inj h2).2 ▸ h
  constructor
  · rintro ⟨j', hj, k', hk, he, h⟩ hjT
    obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨k', rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨o', he⟩ := (hφi _ _ _).mp he
    obtain ⟨rfl, h2⟩ := Prod.mk.inj (encode_injective he)
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj h2
    obtain ⟨O, -, hO, h3, h4⟩ := h hjT
    have : nums O = (o'.toFinset : Set ℕ) := Set.ext fun d ↦ by
      rw [Finset.mem_coe, List.mem_toFinset, ← hd d]
      exact ⟨fun h ↦ (h3 _ h).2, fun h ↦ h4 _ (zfNat_mem_omega d) h⟩
    exact this ▸ ((D.mem_β _ _ _).mp hO).2
  · intro h
    refine ⟨_, zfNat_mem_omega j, _, zfNat_mem_omega k, (hφi _ _ _).mpr ⟨o, rfl⟩, fun hjT ↦ ?_⟩
    have h5 : natSet.{u} {d | d ∈ o} ∈ V := by
      have h𝒱 := arithClosed_reals (V := V)
      have : Ar (reals V) fun d : ℕ ↦ d ∈ o := by arith h𝒱
      unfold Ar at this
      have : {d : ℕ | d ∈ o} ∈ reals V := by simpa using this
      exact this
    have h6 : nums (natSet.{u} {d | d ∈ o}) = (o.toFinset : Set ℕ) := Set.ext fun d ↦ by
      rw [Finset.mem_coe, List.mem_toFinset]
      exact zfNat_mem_natSet
    refine ⟨natSet {d | d ∈ o}, hL.sub h5 hL.omega (natSet_subset _), (D.mem_β _ _ _).mpr
      ⟨fun z hz ↦ ?_, h6 ▸ h hjT⟩, fun z hz ↦ ?_, fun z hz h7 ↦ ?_⟩
    · obtain ⟨d, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hz)
      exact zfNat_mem_iff.mpr (D.sys.lt (h hjT) d
        (Finset.mem_coe.mpr (List.mem_toFinset.mpr (zfNat_mem_natSet.mp hz))))
    · obtain ⟨d, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hz)
      exact ⟨zfNat_mem_omega d, (hd d).mpr (zfNat_mem_natSet.mp hz)⟩
    · obtain ⟨d, rfl⟩ := mem_omega_iff.mp hz
      exact zfNat_mem_natSet.mpr ((hd d).mp h7)

/-- **Fixed points are arithmetical.** -/
theorem ar_fixedPts (hN : ArithModel V θ N) (hK : (env D V T Y H).In {x | x ∈ N})
    (hx : D.x ∈ N) :
    Ar (reals N) fun p : ℕ × List ℕ × ℕ ↦ p.2.2 ∈ fixedPts D T p.1 p.2.1.toFinset := by
  have h𝒩 := hN.arithClosed
  have hne := hN.nonempty
  have hω := hN.omega
  have hE : D.E ∈ N := hK.E
  have hT : T ∈ N := hK.T
  have hΩ : aleph1In M ∈ N := hK.Ω
  have hI : ZFSet.prod (aleph1In M) ZFSet.omega ∈ N := hK.index
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model hN (R := fun n i p ↦ ∃ o : List ℕ,
    encode (i, o, p) = n) (by arith h𝒩)
  obtain ⟨χ, hχ, hχi⟩ := exists_rel_model hN (R := fun n d _ ↦ ∃ (i p : ℕ) (o : List ℕ),
    encode (i, o, p) = n ∧ d ∈ o) (by arith h𝒩)
  have h1 := MeasuredQSet.ar_mem (hN.real (R := fun n ↦ ∃ i ∈ ZFSet.omega.{u},
    ∃ p ∈ ZFSet.omega.{u}, ZFSet.pair n (ZFSet.pair i p) ∈ φ ∧ i ∈ T ∧ ∃ α ∈ aleph1In M,
      ZFSet.pair α (ZFSet.pair i p) ∈ D.x ∧ ∃ q ∈ ZFSet.prod (aleph1In M) ZFSet.omega,
        q = ZFSet.pair α i ∧ ∀ d ∈ ZFSet.omega.{u}, ∀ d' ∈ ZFSet.omega.{u},
          ZFSet.pair n (ZFSet.pair d d) ∈ χ → ZFSet.pair n (ZFSet.pair d' d') ∈ χ →
            ZFSet.pair q d ∈ D.E → ZFSet.pair q d' ∈ D.E) (by bdef hne))
  refine (h1.comp h𝒩 Primrec.encode).of_iff fun ⟨i, o, p⟩ ↦ ?_
  have hd (d : ℕ) : ZFSet.pair (zfNat (encode (i, o, p))) (ZFSet.pair (zfNat d) (zfNat d)) ∈ χ ↔
      d ∈ o := by
    refine (hχi _ _ _).trans ⟨?_, fun h ↦ ⟨i, p, o, rfl, h⟩⟩
    rintro ⟨j', k', o', he, h⟩
    obtain ⟨-, h2⟩ := Prod.mk.inj (encode_injective he)
    exact (Prod.mk.inj h2).1 ▸ h
  have ho {d : ℕ} : d ∈ (o.toFinset : Set ℕ) ↔ d ∈ o := by
    rw [Finset.mem_coe, List.mem_toFinset]
  constructor
  · rintro ⟨i', hi, p', hp, he, hiT, α, hα, hαx, q, -, rfl, h⟩
    obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨p', rfl⟩ := mem_omega_iff.mp hp
    obtain ⟨o', he⟩ := (hφi _ _ _).mp he
    obtain ⟨rfl, h2⟩ := Prod.mk.inj (encode_injective he)
    obtain ⟨-, rfl⟩ := Prod.mk.inj h2
    have key {d d' : ℕ} (h3 : d ∈ o) (h4 : d' ∈ o) := h _ (zfNat_mem_omega d) _
      (zfNat_mem_omega d') ((hd d).mpr h3) ((hd d').mpr h4)
    exact ⟨hiT, α, hα, hαx, fun d h3 d' h4 ↦ ⟨key (ho.mp h3) (ho.mp h4),
      key (ho.mp h4) (ho.mp h3)⟩⟩
  · rintro ⟨hiT, α, hα, hαx, h⟩
    refine ⟨_, zfNat_mem_omega i, _, zfNat_mem_omega p, (hφi _ _ _).mpr ⟨o, rfl⟩, hiT, α, hα, hαx,
      _, ZFSet.pair_mem_prod.mpr ⟨hα, zfNat_mem_omega i⟩, rfl, fun d h1 d' h2 h3 h4 ↦ ?_⟩
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp h1
    obtain ⟨d', rfl⟩ := mem_omega_iff.mp h2
    exact (h d (ho.mpr ((hd d).mp h3)) d' (ho.mpr ((hd d').mp h4))).mp

/-- **All functions whose index is not in the submodel avoid the narrow slaloms of the
submodel.** -/
theorem eventually_avoids (hN : ArithModel V θ N) (hv : D.Valid V) (hΩ : aleph1In M ∈ N)
    (hx : D.x ∈ N) {W : ℕ → Set ℕ} (hW : Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ W p.1) {w : ℕ → ℕ}
    (hw : Narrow w) (hc : ∀ᶠ j in atTop, (W j).encard ≤ w j) :
    ∀ α ∈ aleph1In M, α ∉ N → ∀ᶠ j in atTop, D.pt α j ∉ W j := by
  have h𝒩 := hN.arithClosed
  have hne := hN.nonempty
  have hω := hN.omega
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model hN (R := fun j p _ ↦ p ∈ W j)
    (hW.comp h𝒩 (f := fun p : ℕ × ℕ × ℕ ↦ (p.1, p.2.1)) (by arith h𝒩))
  let S := ZFSet.pairSep (fun j p ↦ ZFSet.pair j (ZFSet.pair p p) ∈ φ) ZFSet.omega ZFSet.omega
  have hφV := hN.model.trans hφ
  have hS : S ∈ V := pairSep_mem (by zfdef) omega_mem omega_mem
  have hSi (j p : ℕ) : ZFSet.pair (zfNat j) (zfNat p) ∈ S ↔ p ∈ W j := by
    rw [← hφi j p p]
    refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ⟨_, zfNat_mem_omega j, _, zfNat_mem_omega p, rfl,
      h⟩⟩
    rintro ⟨_, -, _, -, he, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    rwa [h1, h2]
  have hSs : S ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun z hz ↦ by
    obtain ⟨j, hj, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hj, hp⟩
  have hb : ∀ᶠ j : ℕ in atTop, (slice S j).encard ≤ Num.s' j := by
    filter_upwards [hc, hw.eventually_pow_le 0] with j h1 h2
    have h3 : slice S j ⊆ zfNat '' W j := fun z hz ↦ by
      obtain ⟨p, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hSs hz)).2
      exact ⟨p, (hSi j p).mp hz, rfl⟩
    refine (Set.encard_le_encard h3).trans ((Set.encard_image_le _ _).trans (h1.trans ?_))
    exact_mod_cast (by simpa using h2)
  obtain ⟨ξ, hξ, h1⟩ := hv.avoiding.of_eventually hS hSs hb
  rw [hv.aleph1] at hξ h1
  let Q (ξ : ZFSet.{u}) : Prop := ∀ l ∈ aleph1In M, (∀ y ∈ ξ, y ∈ l) → ∃ k ∈ ZFSet.omega.{u},
    ∀ j ∈ ZFSet.omega.{u}, (∀ y ∈ k, y ∈ j) → ∀ a ∈ ZFSet.omega.{u},
      ZFSet.pair l (ZFSet.pair j a) ∈ D.x → ¬ ZFSet.pair j (ZFSet.pair a a) ∈ φ
  have hQN := sep_mem_model hN.model hΩ (R := Q) (by unfold Q; bdef hne)
  obtain ⟨ξ, hξN, hξ⟩ := hN.model.pick hQN ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, fun l hl hξl ↦ by
    obtain ⟨k, hk⟩ := eventually_atTop.mp (h1 l hl fun _ h ↦ hξl _ h)
    refine ⟨_, zfNat_mem_omega k, fun j hj hkj a ha h2 h3 ↦ ?_⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    exact hk j (zfNat_subset_iff.mp fun _ h ↦ hkj _ h) _ h2
      ((hSi j a).mpr ((hφi _ _ _).mp h3))⟩⟩
  obtain ⟨hξ, hQ⟩ := ZFSet.mem_sep.mp hξ
  intro α hα hαN
  have ho := isOrdinal_aleph1In (M := M)
  have hξα : ξ ⊆ α := by
    rcases (ho.mem hξ).mem_trichotomous (ho.mem hα) with h | h | h
    · exact (ho.mem hα).isTransitive.subset_of_mem h
    · exact h ▸ fun _ h ↦ h
    · refine (hαN ?_).elim
      have hξ' : ξ ∈ aleph1In V := hv.aleph1.symm ▸ hξ
      exact hN.model.countable_subset hξN (isCountableIn_of_mem_aleph1In hξ') h
  obtain ⟨k, hk, h2⟩ := hQ α hα fun _ h ↦ hξα h
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  filter_upwards [eventually_ge_atTop k] with j hj h3
  exact h2 _ (zfNat_mem_omega j) (fun _ h ↦ zfNat_subset_iff.mpr hj h) _ (zfNat_mem_omega _)
    ((pair_mem_x hα).mpr rfl) ((hφi _ _ _).mpr h3)

end Model

end TopologyByExample.Forcing.PointKept
