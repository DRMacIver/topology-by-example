/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Approx
public import TopologyByExample.Forcing.PartitionForcing.SlalomStep
import TopologyByExample.Forcing.PPoint.LimitDense
import TopologyByExample.Forcing.PPoint.LimitPairs

/-!
# One step in the construction of a named slalom at a limit stage

Let `Z` be a name for a slalom which approximates a function below a condition `s`, relative to a
stage `k` of an iteration. For each number `j` there are, in the extension at stage `k`, better
approximations relative to a later stage `l`, whose slaloms agree with `Z` as long as the width
is not above `j`. By the Laver property of the extension at stage `k`, the slaloms belonging to
all numbers `j` are covered by a single slalom from stage `d`.

The construction adapts the one for slaloms in the ground model in
`TopologyByExample.Forcing.PartitionForcing.SlalomStep`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing

/-- The names for relations between natural numbers and members of `X`. -/
@[expose] noncomputable def names {V : Set ZFSet.{u}} [TransitiveModel V] (R : ForcingPoset V)
    (X : ZFSet.{u}) : ZFSet.{u} :=
  TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega (ZFSet.prod R.P X))

section Relations

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Below `s`, the slalom named by `Z'` approximates at stage `l`, and where the width is not
above `j` the values lie in the old slalom, whose name there contains `Z'`. -/
@[expose] def NCand (R Q : ForcingPoset V) (D ρ X B l s Z j q Z' : ZFSet.{u}) : Prop :=
  Q.Le q s ∧ Named R X ρ B Z' ∧ AppName Q X D l q Z' ∧ ∀ n ∈ ZFSet.omega.{u}, ¬ Thr ρ j n →
    HitName Q X D q Z n ∧ ∀ v ∈ R.P, ∀ x ∈ X, ZFSet.pair n (ZFSet.pair v x) ∈ Z' →
      ZFSet.pair n (ZFSet.pair v x) ∈ Z

/-- Where the width is above `j`, the slalom named by `T` covers that named by `Z'`
below `t`. -/
@[expose] def NBig (Q : ForcingPoset V) (ρ X T j Z' t : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, Thr ρ j n → Covers Q X t Z' T n

/-- The condition `t` is the projection of a candidate of index `j` covered by `T`. -/
@[expose] def NMeet (R Q : ForcingPoset V) (D ρ X B k l s Z T j t : ZFSet.{u}) : Prop :=
  ∃ q ∈ Q.P, ∃ Z' ∈ names R X, (Q.Le t (restrict q k) ∧ Q.Le q t) ∧
    NCand R Q D ρ X B l s Z j q Z' ∧ NBig Q ρ X T j Z' t

/-- Candidates of all indices are met densely below `t`. -/
@[expose] def NGood (R Q : ForcingPoset V) (D ρ X B k l s Z T t : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega.{u}, ∀ v ∈ Q.P, v = restrict v k → Q.Le v t →
    ∃ u ∈ Q.P, u = restrict u k ∧ Q.Le u v ∧ NMeet R Q D ρ X B k l s Z T j u

/-- Some name for a slalom of width `σ` is good at `t`. -/
@[expose] def NFound (R Q : ForcingPoset V) (D ρ σ X B k l s Z t : ZFSet.{u}) : Prop :=
  ∃ T ∈ names R X, Small R X (Narrow V σ) T ∧ NGood R Q D ρ X B k l s Z T t

/-- The operations for finding conditions and names inside a submodel. -/
structure NClosed (N : ZFSet.{u}) (R Q : ForcingPoset V) (β D ρ σ X B : ZFSet.{u}) : Prop where
  first : ClosedSections N Q.P [β, β, Q.P, names R X] fun ν ↦ ν 0 = restrict (ν 0) (ν 1) ∧
    (NFound R Q D ρ σ X B (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) ∨ ∀ u ∈ Q.P, u = restrict u (ν 1) →
      Q.Le u (ν 0) → ¬ NFound R Q D ρ σ X B (ν 1) (ν 2) (ν 3) (ν 4) u)
  slalom : ClosedSections N (names R X) [β, β, Q.P, names R X, Q.P] fun ν ↦
    Small R X (Narrow V σ) (ν 0) ∧ NGood R Q D ρ X B (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) (ν 5)
  second : ClosedSections N Q.P [β, β, Q.P, names R X, names R X, ZFSet.omega, Q.P] fun ν ↦
    ν 0 = restrict (ν 0) (ν 1) ∧ ((¬ ∃ v ∈ Q.P, Q.Le v (ν 0) ∧ Q.Le v (ν 7)) ∨
      NMeet R Q D ρ X B (ν 1) (ν 2) (ν 3) (ν 4) (ν 5) (ν 6) (ν 0))
  pair : ClosedSections N (ZFSet.prod Q.P (names R X))
    [β, β, Q.P, names R X, names R X, ZFSet.omega, Q.P] fun ν ↦
    ∃ q ∈ Q.P, ∃ Z' ∈ names R X, ν 0 = ZFSet.pair q Z' ∧
      (Q.Le (ν 7) (restrict q (ν 1)) ∧ Q.Le q (ν 7)) ∧
      NCand R Q D ρ X B (ν 2) (ν 3) (ν 4) (ν 6) q Z' ∧ NBig Q ρ X (ν 5) (ν 6) Z' (ν 7)

variable {R Q : ForcingPoset V} {X B Z Z' T ρ σ D β : ZFSet.{u}}

theorem names_mem (hX : X ∈ V) : names R X ∈ V :=
  powersetIn_mem (prod_mem omega_mem (prod_mem R.P_mem hX))

theorem Small.mem_names {A : ZFSet.{u} → ZFSet.{u} → Prop} (hX : X ∈ V) (h : Small R X A Z) :
    Z ∈ names R X :=
  (mem_powersetIn (prod_mem omega_mem (prod_mem R.P_mem hX))).mpr ⟨h.mem, h.sub⟩

/-- A single parameter makes all operations available. -/
theorem exists_nclosed (hβ : β ∈ V) (hX : X ∈ V) (hD : D ∈ V) (hB : B ∈ V) (hρ : ρ ∈ V)
    (hσ : σ ∈ V) :
    ∃ T ∈ V, ∀ θ N, Model V θ N → T ∈ N → NClosed N R Q β D ρ σ X B := by
  have hP := Q.P_mem
  have hRP := R.P_mem
  have hY : names R X ∈ V := names_mem hX
  have hω := omega_mem (M := V)
  have hle := definable_le Q
  have hh := definable_hitName (Q := Q) hX hD
  have ha := definable_appName (Q := Q) hX hD
  have ht := definable_thr hρ
  have hs := definable_named (R := R) hX hρ hB
  have hs' := definable_small (Q := R) hX (definable_narrow hσ)
  have hf : DefinablePred V fun ν ↦ NFound R Q D ρ σ X B (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) := by
    unfold NFound NGood NMeet NCand NBig Covers; zfdef [hle, hh, ha, ht, hs, hs']
  obtain ⟨T₁, h₁, hT₁⟩ := code_sections (V := V)
    (domains := [β, β, Q.P, names R X]) hP
    (by simp [hβ, hP, hY]) (R := fun ν ↦ ν 0 = restrict (ν 0) (ν 1) ∧
    (NFound R Q D ρ σ X B (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) ∨ ∀ u ∈ Q.P, u = restrict u (ν 1) →
      Q.Le u (ν 0) → ¬ NFound R Q D ρ σ X B (ν 1) (ν 2) (ν 3) (ν 4) u))
    ((by zfdef : DefinablePred V fun ν ↦ ν 0 = restrict (ν 0) (ν 1)).and
      (hf.or (DefinablePred.ball_const trans hP ((by zfdef : DefinablePred V fun ν ↦
        ν 0 = restrict (ν 0) (ν 2)).imp ((by zfdef [hle] : DefinablePred V fun ν ↦
          Q.Le (ν 0) (ν 1)).imp (hf.reindex fun | 0 => 0 | n + 1 => n + 2).not)))))
  obtain ⟨T₂, h₂, hT₂⟩ := code_sections (V := V)
    (domains := [β, β, Q.P, names R X, Q.P]) hY
    (by simp [hβ, hP, hY]) (R := fun ν ↦ Small R X (Narrow V σ) (ν 0) ∧
    NGood R Q D ρ X B (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) (ν 5))
    (by unfold NGood NMeet NCand NBig Covers; zfdef [hle, hh, ha, ht, hs, hs'])
  have hdom : ∀ D ∈ [β, β, Q.P, names R X, names R X, ZFSet.omega, Q.P], D ∈ V := by
    simp [hβ, hP, hY, hω]
  obtain ⟨T₃, h₃, hT₃⟩ := code_sections (V := V)
    (domains := [β, β, Q.P, names R X, names R X, ZFSet.omega, Q.P]) hP
    hdom (R := fun ν ↦
    ν 0 = restrict (ν 0) (ν 1) ∧ ((¬ ∃ v ∈ Q.P, Q.Le v (ν 0) ∧ Q.Le v (ν 7)) ∨
      NMeet R Q D ρ X B (ν 1) (ν 2) (ν 3) (ν 4) (ν 5) (ν 6) (ν 0)))
    (by unfold NMeet NCand NBig Covers; zfdef [hle, hh, ha, ht, hs, hs'])
  obtain ⟨T₄, h₄, hT₄⟩ := code_sections (V := V)
    (domains := [β, β, Q.P, names R X, names R X, ZFSet.omega, Q.P]) (prod_mem hP hY)
    hdom (R := fun ν ↦
    ∃ q ∈ Q.P, ∃ Z' ∈ names R X, ν 0 = ZFSet.pair q Z' ∧
      (Q.Le (ν 7) (restrict q (ν 1)) ∧ Q.Le q (ν 7)) ∧
      NCand R Q D ρ X B (ν 2) (ν 3) (ν 4) (ν 6) q Z' ∧ NBig Q ρ X (ν 5) (ν 6) Z' (ν 7))
    (by unfold NCand NBig Covers; zfdef [hle, hh, ha, ht, hs, hs'])
  refine ⟨_, TransitiveModel.pair_mem h₁
    (TransitiveModel.pair_mem h₂ (TransitiveModel.pair_mem h₃ h₄)), fun θ N hm hN ↦ ?_⟩
  obtain ⟨n₁, hN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  obtain ⟨n₂, hN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  obtain ⟨n₃, n₄⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  exact ⟨hT₁ θ N hm n₁, hT₂ θ N hm n₂, hT₃ θ N hm n₃, hT₄ θ N hm n₄⟩

/-- Use one name where the width is above `j` and the other elsewhere. -/
theorem exists_mixture {j Z₁ Z₂ : ZFSet.{u}} (hX : X ∈ V) (hρ : ρ ∈ V) (hj : j ∈ V)
    (h₁ : Named R X ρ B Z₁) (h₂ : Named R X ρ B Z₂) :
    ∃ Z, Named R X ρ B Z ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ a,
      (Thr ρ j n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₁)) ∧
      (¬ Thr ρ j n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₂)) := by
  have hm₁ := h₁.1.mem
  have hm₂ := h₂.1.mem
  have ht := definable_thr hρ
  let E n a := (Thr ρ j n ∧ ZFSet.pair n a ∈ Z₁) ∨ (¬ Thr ρ j n ∧ ZFSet.pair n a ∈ Z₂)
  let Z := ZFSet.pairSep E ZFSet.omega (ZFSet.prod R.P X)
  have hZ : Z ∈ V := pairSep_mem (by unfold E; zfdef [ht]) omega_mem (prod_mem R.P_mem hX)
  have hi {n a} : ZFSet.pair n a ∈ Z ↔ E n a := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact h
    · intro h
      have := ZFSet.pair_mem_prod.mp (h.elim (fun h ↦ h₁.1.sub h.2) fun h ↦ h₂.1.sub h.2)
      exact ZFSet.mem_pairSep.mpr ⟨_, this.1, _, this.2, rfl, h⟩
  have key : ∀ n ∈ ZFSet.omega.{u}, ∀ a,
      (Thr ρ j n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₁)) ∧
      (¬ Thr ρ j n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₂)) := fun n _ x ↦
    ⟨fun h ↦ hi.trans ⟨fun h' ↦ h'.elim (·.2) fun h' ↦ (h'.1 h).elim, fun h' ↦ .inl ⟨h, h'⟩⟩,
      fun h ↦ hi.trans ⟨fun h' ↦ h'.elim (fun h' ↦ (h h'.1).elim) (·.2), fun h' ↦ .inr ⟨h, h'⟩⟩⟩
  refine ⟨Z, ⟨⟨hZ, fun z hz ↦ ?_, fun n hn v hv ↦ ?_⟩, fun n hn w hw x hx h ↦ ?_⟩, key⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · by_cases h : Thr ρ j n
    · obtain ⟨w, hw, hwv, y, hy, hA, hr⟩ := h₁.1.dec n hn v hv
      exact ⟨w, hw, hwv, y, hy, hA, fun r hr' hrw u hu x hx hZ ↦
        hr r hr' hrw u hu x hx (((key n hn _).1 h).mp hZ)⟩
    · obtain ⟨w, hw, hwv, y, hy, hA, hr⟩ := h₂.1.dec n hn v hv
      exact ⟨w, hw, hwv, y, hy, hA, fun r hr' hrw u hu x hx hZ ↦
        hr r hr' hrw u hu x hx (((key n hn _).2 h).mp hZ)⟩
  · exact (hi.mp h).elim (fun h ↦ h₁.2 n hn w hw x hx h.2) fun h ↦ h₂.2 n hn w hw x hx h.2

end Relations

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β d k l s p q t v X D B Z Z' T j ρ σ : ZFSet.{u}} {hβ : β ∈ insert κ κ}
  {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ} {hd : d ∈ insert κ κ} {G : Set ZFSet.{u}}
  {c : ℕ → ℕ}

/-- Refining the projection of a candidate gives a candidate. -/
theorem NCand.refine (hkl : k ⊆ l) (hlb : l ⊆ β)
    (h : NCand (P S hd) (P S hβ) D ρ X B l s Z j q Z') (hv : (P S hk).Le v (restrict q k)) :
    NCand (P S hd) (P S hβ) D ρ X B l s Z j (csIterConcat v k q) Z' := by
  obtain ⟨-, -, hcq, -⟩ := csIterConcat_props S hk hβ (fun _ hx ↦ hlb (hkl hx)) hv.mem_left
    h.1.mem_left hv
  exact ⟨hcq.trans h.1, h.2.1, h.2.2.1.refine hkl hlb h.1.mem_left hv, fun n hn ht ↦
    ⟨(h.2.2.2 n hn ht).1.below hcq, (h.2.2.2 n hn ht).2⟩⟩

/-- Candidates are met below a refinement of the projection. -/
theorem NMeet.below (hkl : k ⊆ l) (hlb : l ⊆ β)
    (h : NMeet (P S hd) (P S hβ) D ρ X B k l s Z T j t) (hv : (P S hk).Le v t) :
    NMeet (P S hd) (P S hβ) D ρ X B k l s Z T j v := by
  have hkb : k ⊆ β := fun _ hx ↦ hlb (hkl hx)
  obtain ⟨q, hq, Z', hZ', ⟨htq, -⟩, hc, hb⟩ := h
  have hvq := hv.trans ((csIter_le_iff_of_mem S hk hβ hkb hv.mem_right (res_mem hk hq)).mp htq)
  obtain ⟨hcm, he, -, hcv⟩ := csIterConcat_props S hk hβ hkb hv.mem_left hq hvq
  have hv' := lift_le hβ hkb hv
  exact ⟨_, hcm, Z', hZ', ⟨he.symm ▸ .refl hv'.mem_left, hcv⟩, hc.refine hkl hlb hvq,
    fun n hn ht ↦ (hb n hn ht).below hv'⟩

/-- Candidates of every index occur in the generic extension. -/
theorem exists_ncand (hdk : d ⊆ k) (hkl : k ⊆ l) (hlb : l ⊆ β) (hD : Table (P S hβ) p X D)
    (hB : Small (P S hd) X (FinIn M.carrier) B) (hDB : Bounded (P S hβ) D B)
    (hc : Width M.carrier c ρ) (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n)
    (hL : LaverBetween S hd hl fun _ hx ↦ hkl (hdk hx))
    (hs : (P S hβ).Le s p) (hZ : Named (P S hd) X ρ B Z) (ha : AppName (P S hβ) X D k s Z)
    (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G) (j : ℕ) :
    ∃ q ∈ (P S hβ).P, restrict q k ∈ G ∧ ∃ Z',
      NCand (P S hd) (P S hβ) D ρ X B l s Z (zfNat j) q Z' := by
  have hkb : k ⊆ β := fun _ hx ↦ hlb (hkl hx)
  have hZm := hZ.1.mem
  have hX := hD.set
  have hP := (P S hβ).P_mem
  have hRP := (P S hd).P_mem
  have hkV := csIter_mem_M S hk
  have hlV := csIter_mem_M S hl
  have hsV : s ∈ M.carrier := trans hP hs.mem_left
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hjV : zfNat.{u} j ∈ M.carrier := trans omega_mem (zfNat_mem_omega j)
  obtain ⟨m, hm⟩ := hcg (j+1)
  have hthr (n) (hn : n ∈ ZFSet.omega.{u}) (h : ¬ Thr ρ (zfNat j) n) : n ∈ zfNat m := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine mem_zfNat_nat_iff.mpr ⟨n, not_le.mp fun hmn ↦ h ?_, rfl⟩
    exact (hc.thr_iff j n).mpr fun i hi ↦ hm i (hmn.trans hi)
  obtain ⟨q₁, hq₁, hqG, hhit⟩ := ha.generic hkb hX hD.mem hZm hs.mem_left hG hg (zfNat_mem_omega m)
  have hle := definable_le (P S hβ)
  have hle' := definable_le (P S hk)
  have hh := definable_hitName (Q := P S hβ) hX hD.mem
  have hap := definable_appName (Q := P S hβ) hX hD.mem
  have ht := definable_thr hc.mem
  have hsd := definable_named (R := P S hd) hX hc.mem hB.mem
  obtain ⟨t, ht, ⟨q, hq, Z', -, htq, h⟩, -⟩ := hG.meets_definable_denseBelow hqG
    (Q := fun t ↦ ∃ q ∈ (P S hβ).P, ∃ Z' ∈ names (P S hd) X, (P S hk).Le t (restrict q k) ∧
      NCand (P S hd) (P S hβ) D ρ X B l s Z (zfNat j) q Z')
    (by unfold NCand; zfdef [hle, hle', hh, hap, ht, hsd]) (fun v hv hvs ↦ by
      obtain ⟨hw, he, hwq, -⟩ := csIterConcat_props S hk hβ hkb hv hq₁.mem_left hvs
      obtain ⟨K, hK, hwK⟩ := exists_generic M (P S hl) (res_mem hl hw)
      obtain ⟨r, hr, -, Z₁, hZ₁, hrZ⟩ := hL.exists_app _ hlb hD hB hDB
        (hwq.trans (hq₁.trans hs)) hK hwK hc hcg h1
      obtain ⟨Z', hZ', hmix⟩ := exists_mixture hX hc.mem hjV hZ₁ hZ
      have hrv := csIter_le_restrict S hk hβ hr
      rw [he] at hrv
      have hold (n) (hn : n ∈ ZFSet.omega.{u}) (h : ¬ Thr ρ (zfNat j) n) :
          HitName (P S hβ) X D r Z n := (hhit n (hthr n hn h)).below (hr.trans hwq)
      refine ⟨_, hrv.mem_left, hrv, r, hr.mem_left, Z', hZ'.1.mem_names hX, .refl hrv.mem_left,
        hr.trans (hwq.trans hq₁), hZ', fun i hi t htP ht ↦ ?_, fun n hn h ↦
          ⟨hold n hn h, fun v _ x _ ↦ ((hmix n hn _).2 h).mp⟩⟩
      obtain ⟨q, hq, hqr, hqt, hh⟩ := hrZ i hi t htP ht
      refine ⟨q, hq, hqr, hqt, fun n hn ↦ ?_⟩
      have hnω : n ∈ ZFSet.omega := by
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain ⟨n, -, rfl⟩ := mem_zfNat_nat_iff.mp hn
        exact zfNat_mem_omega n
      by_cases h : Thr ρ (zfNat j) n
      · exact (hh n hn).enlarge fun x ↦ ((hmix n hnω x).1 h).mpr
      · exact ((hold n hnω h).below hqr).enlarge fun x ↦ ((hmix n hnω x).2 h).mpr)
  exact ⟨q, hq, hG.upward ht htq.mem_right htq, Z', h⟩

end TopologyByExample.Forcing.ProperPreservation
