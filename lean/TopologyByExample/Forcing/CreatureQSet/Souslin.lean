/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Proper
public import TopologyByExample.Forcing.PartitionForcing.SouslinIterate
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.ProperIteration.Iterands
import all TopologyByExample.Forcing.CreatureQSet.Decide

/-!
# Souslin trees and the poset of trees

A Souslin tree remains Souslin after forcing with the poset of trees with big sets of labels. For a
named dense upward closed set of nodes of the Souslin tree and a condition, all nodes `x` above some
level can be put into the named set by a step of the fusion: otherwise the condition contains one in
which no late node of the condition gives a smaller condition with a front marking `x`, but this
one contains a condition marking some node above `x`, and `x` is above the level at which the
question is settled. By fusion one condition decides all nodes of some level.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel

/-- Marks which are dense below a condition can be extended to marks which are dense everywhere,
without new marks below the condition. -/
theorem Marks.exists_extend {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {p S E : ZFSet.{u}} (hE : Marks Q p S E) (hS : S ∈ V) : ∃ E', (∀ p', Marks Q p' S E') ∧
      ∀ s x, Q.Le s p → ZFSet.pair s x ∈ E' → ZFSet.pair s x ∈ E := by
  have hP := Q.P_mem
  have hle := definable_le Q
  have hEV := hE.mem
  by_cases hp : p ∈ Q.P
  swap
  · have hsub (s x) (h : ZFSet.pair s x ∈ ZFSet.prod Q.P S) := ZFSet.pair_mem_prod.mp h
    exact ⟨ZFSet.prod Q.P S, fun p' ↦ ⟨prod_mem hP hS, hsub,
      fun s t x h hts ↦ ZFSet.pair_mem_prod.mpr ⟨hts.mem_left, (hsub _ _ h).2⟩,
      fun s x y hy h _ ↦ ZFSet.pair_mem_prod.mpr ⟨(hsub _ _ h).1, hy⟩,
      fun s hs x hx ↦ ⟨s, .refl hs.mem_left, x, hx, fun _ h ↦ h,
        ZFSet.pair_mem_prod.mpr ⟨hs.mem_left, hx⟩⟩⟩, fun s x h _ ↦ (hp h.mem_right).elim⟩
  have hpV := trans hP hp
  let E' := ZFSet.pairSep (fun s x ↦ ZFSet.pair s x ∈ E ∨ ∀ r ∈ Q.P, Q.Le r s → ¬Q.Le r p) Q.P S
  have hE' : E' ∈ V := pairSep_mem (by zfdef [hle]) hP hS
  have hi {s x} : ZFSet.pair s x ∈ E' ↔ s ∈ Q.P ∧ x ∈ S ∧
      (ZFSet.pair s x ∈ E ∨ ∀ r ∈ Q.P, Q.Le r s → ¬Q.Le r p) := by
    constructor
    · intro h
      obtain ⟨_, hs, _, hx, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hs, hx, h⟩
    · rintro ⟨hs, hx, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hs, _, hx, rfl, h⟩
  refine ⟨E', fun p' ↦ ⟨hE', fun s x h ↦ ⟨(hi.mp h).1, (hi.mp h).2.1⟩, fun s t x h hts ↦ ?_,
    fun s x y hy h hxy ↦ ?_, fun s hs x hx ↦ ?_⟩, fun s x hsp h ↦ ?_⟩
  · obtain ⟨-, hx, h⟩ := hi.mp h
    exact hi.mpr ⟨hts.mem_left, hx, h.imp (fun h ↦ hE.down _ _ _ h hts)
      fun h r hr hrt ↦ h r hr (hrt.trans hts)⟩
  · obtain ⟨hs, -, h⟩ := hi.mp h
    exact hi.mpr ⟨hs, hy, h.imp_left fun h ↦ hE.up _ _ _ hy h hxy⟩
  · by_cases h : ∃ r ∈ Q.P, Q.Le r s ∧ Q.Le r p
    · obtain ⟨r, -, hrs, hrp⟩ := h
      obtain ⟨t, htr, y, hy, hxy, h⟩ := hE.dense r hrp x hx
      exact ⟨t, htr.trans hrs, y, hy, hxy, hi.mpr ⟨htr.mem_left, hy, .inl h⟩⟩
    · push Not at h
      exact ⟨s, .refl hs.mem_left, x, hx, fun _ h ↦ h, hi.mpr ⟨hs.mem_left, hx, .inr h⟩⟩
  · exact (hi.mp h).2.2.resolve_right fun h ↦ h s hsp.mem_left (.refl hsp.mem_left) hsp

end TopologyByExample.Forcing.PartitionForcing

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit PPointLimit.Setup
open ProperIteration

namespace Params

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y S E p q a x x₀ : ZFSet.{u}} {n₀ l n : ℕ}

/-- The conditions marking a node of the Souslin tree. -/
def marking (P E x : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun r ↦ ZFSet.pair r x ∈ E) P

/-- The conditions marking a node are open. -/
private theorem isOpen_marking (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    (hS : S ∈ V) (hE : Marks (D.poset hMV hT hY) p S E) (hx : x ∈ S) :
    D.IsOpen V T Y (marking (D.conds V T Y) E x) := by
  have hEV := hE.mem
  have hxV := trans hS hx
  refine ⟨sep_mem_of_definable (by zfdef) (D.conds_mem hMV hT hY),
    fun q hq ↦ ((mem_conds_of_valid hMV hv).mp (ZFSet.mem_sep.mp hq).1).2,
    fun q hq r hr hrc hrq ↦ ?_⟩
  obtain ⟨hqC, hq⟩ := ZFSet.mem_sep.mp hq
  have hrC := (mem_conds_of_valid hMV hv).mpr ⟨hr, hrc⟩
  exact ZFSet.mem_sep.mpr ⟨hrC, hE.down _ _ _ hq ((poset_le hMV hT hY).mpr ⟨hrC, hqC, hrq⟩)⟩

/-- Good nodes for the conditions marking a node are definable. -/
private theorem definable_good (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    (hpV : p ∈ V) (hEV : E ∈ V) :
    Definable2 V fun t x ↦ D.Good V T Y (marking (D.conds V T Y) E x) p n₀ t := by
  have hCV := D.conds_mem hMV hT hY
  have hPV := powersetIn_mem hCV
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hβ := hMV D.β_mem
  have hn := nat_mem (V := V) n₀
  have h : Definable2 V fun t x ↦ ∃ 𝒟 ∈ powersetIn V (D.conds V T Y),
      (∀ r ∈ D.conds V T Y, r ∈ 𝒟 ↔ ZFSet.pair r x ∈ E) ∧ ∃ r ∈ D.conds V T Y, t ∈ r ∧
        r ⊆ cone p t ∧ FrontedOn D T 𝒟 (zfNat n₀) t r := by
    unfold FrontedOn
    zfdef
    all_goals first
      | exact .lab (.var _) (.var _)
      | exact .cone (.var _) (.var _)
      | exact .cone (.const hpV) (.var _)
  refine h.of_iff fun ρ hρ ↦ ?_
  have hxV : ρ 1 ∈ V := hρ 1
  have hm : marking (D.conds V T Y) E (ρ 1) ∈ powersetIn V (D.conds V T Y) :=
    (mem_powersetIn hCV).mpr ⟨sep_mem_of_definable (by zfdef) hCV, ZFSet.sep_subset⟩
  constructor
  · rintro ⟨𝒟, h𝒟, h, r, hr, htr, hrt, hf⟩
    have : 𝒟 = marking (D.conds V T Y) E (ρ 1) := ZFSet.ext fun r ↦
      ⟨fun hr ↦ ZFSet.mem_sep.mpr ⟨((mem_powersetIn hCV).mp h𝒟).2 hr,
        (h r (((mem_powersetIn hCV).mp h𝒟).2 hr)).mp hr⟩, fun hr ↦
        (h r (ZFSet.mem_sep.mp hr).1).mpr (ZFSet.mem_sep.mp hr).2⟩
    subst this
    obtain ⟨hrV, hr⟩ := (mem_conds_of_valid hMV hv).mp hr
    exact ⟨r, hrV, hr, htr, hrt, (frontedOn_iff hr.tree htr).mp hf⟩
  · rintro ⟨r, hrV, hr, htr, hrt, hf⟩
    exact ⟨_, hm, fun r hr ↦ ZFSet.mem_sep.trans (and_iff_right hr), r,
      (mem_conds_of_valid hMV hv).mpr ⟨hrV, hr⟩, htr, hrt, (frontedOn_iff hr.tree htr).mpr hf⟩

/-- Some step at the level `l` has a level all of whose nodes mark `x`. -/
def StepMarks (D : Params M) (V : Set ZFSet.{u}) [TransitiveModel V] (T Y E p a n l x : ZFSet.{u}) :
    Prop :=
  ∃ q ∈ D.conds V T Y, D.StepOn V T Y p a n l q ∧ ∃ L ∈ ZFSet.omega.{u}, ∀ v ∈ q, dom v = L →
    ZFSet.pair (cone q v) x ∈ E

private theorem definable_stepMarks (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) (hE : E ∈ V) :
    DefinablePred V fun ρ ↦ D.StepMarks V T Y E (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have hC := D.conds_mem hMV hT hY
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hst := definable_stepOn (D := D) hMV hT hY
  refine DefinablePred.bex' (.const hC) (.and ?_ (DefinablePred.bex' (.const hω)
    (DefinablePred.ball' (.var 1) (.imp (by zfdef) (DefinablePred.mem'
      (.pair (.cone (.var 2) (.var 0)) (.var 7)) (.const hE))))))
  exact (hst.reindex fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | _ => 0).of_iff fun _ _ ↦ Iff.rfl

/-- Above each node of the Souslin tree there is one which is marked by a step. -/
private theorem IsCond.exists_stepMarks (hp : D.IsCond T Y p) (hv : D.Valid V) (hMV : M ⊆ V)
    (hT : T ∈ V) (hY : Y ∈ V) (hpV : p ∈ V) (hS : S ∈ V) (hST : IsBinarySouslinTreeIn V S)
    (hE : ∀ p', Marks (D.poset hMV hT hY) p' S E) (haV : a ∈ V) (ha : a ⊆ aleph1In M)
    (haf : {z | z ∈ a}.Finite) (n : ℕ) : ∃ l₀, ∀ l ≥ l₀, ∀ x₀ ∈ S, ∃ x ∈ S, x₀ ⊆ x ∧
      D.StepMarks V T Y E p a (zfNat n) (zfNat l) x := by
  obtain ⟨l₀, h⟩ := hp.exists_step hv hMV hT hY hpV haV ha haf (n + 1)
  refine ⟨l₀, fun l hl x₀ hx₀ ↦ ?_⟩
  obtain ⟨r, hrV, hr⟩ := h l hl
  have hrc := hr.cond
  have hop {x : ZFSet.{u}} (hx : x ∈ S) := isOpen_marking hv hMV hT hY hS (hE p) hx
  have hgd := definable_good (D := D) (n₀ := n) hv hMV hT hY hrV (hE p).mem
  obtain ⟨x, hx, hxx, hset⟩ := hST.exists_settling hS hrV
    (isCountableIn_of_subset hrV (finSeqs_mem_of_mem omega_mem) (fun _ h ↦ hrc.tree.seq h)
      isCountableIn_finSeqs_omega) hgd (fun t _ y _ z hz hyz ⟨w, hwV, hw, htw, hwt, hf⟩ ↦ by
        obtain ⟨L, hL, hf'⟩ := hf.front
        refine ⟨w, hwV, hw, htw, hwt, hf.big, L, hL, fun v hv hvl ↦ ?_⟩
        obtain ⟨hC, h⟩ := ZFSet.mem_sep.mp (hf' v hv hvl)
        exact ZFSet.mem_sep.mpr ⟨hC, (hE p).up _ _ _ hz h hyz⟩) hx₀
  refine ⟨x, hx, hxx, ?_⟩
  obtain ⟨q, hqV, hq, hqr, hql, hqb, L, -, hL⟩ := hrc.exists_decide_of_good (n₀ := n) (l := l)
    hv hMV hT hY hrV (hop hx) fun s hs hsl ↦ by
      by_contra hbad
      obtain ⟨q, hqV, hq, hqs, hall⟩ := hrc.exists_bad hv hMV hT hY hrV (hop hx) hr.big hs hsl.ge
        hbad
      have hqC := (mem_conds_of_valid hMV hv).mpr ⟨hqV, hq⟩
      obtain ⟨t, htq, y, hy, hxy, hty⟩ := (hE q).dense q (.refl hqC) x hx
      obtain ⟨htC, -, htq⟩ := (poset_le hMV hT hY).mp htq
      obtain ⟨v, hvt, hvl, hg⟩ := (hop hy).exists_good (ZFSet.mem_sep.mpr ⟨htC, hty⟩)
        (fun _ h ↦ cone_sub (hqs (htq h))) n (lh s)
      have hvr := cone_sub (hqs (htq hvt))
      exact (hset v hvr).elim (hall v (htq hvt) hvl) fun h ↦ h y hy hxy hg
  have hst := hr.trans hq hqr hql hqb
  refine ⟨q, (mem_conds_of_valid hMV hv).mpr ⟨hqV, hq⟩, (stepOn_iff hv hMV hp.tree).mpr ⟨hqV, hst⟩,
    _, zfNat_mem_omega L, fun v hv' hvL ↦ (ZFSet.mem_sep.mp (hL v hv' ?_)).2⟩
  exact zfNat_injective ((dom_eq (hq.tree.seq hv')).symm.trans hvL)

/-- All nodes of the Souslin tree above the level `γ` are marked by steps at all late levels. -/
private def Level (D : Params M) (V : Set ZFSet.{u}) [TransitiveModel V]
    (T Y S E γ p a n : ZFSet.{u}) : Prop :=
  ∃ l₀ ∈ ZFSet.omega.{u}, ∀ l ∈ ZFSet.omega.{u}, l₀ ⊆ l → ∀ x ∈ S, γ ⊆ dom x →
    D.StepMarks V T Y E p a n l x

/-- There is a level above which all nodes are marked by steps at all late levels. -/
private theorem IsCond.exists_level (hp : D.IsCond T Y p) (hv : D.Valid V) (hMV : M ⊆ V)
    (hT : T ∈ V) (hY : Y ∈ V) (hpV : p ∈ V) (hS : S ∈ V) (hST : IsBinarySouslinTreeIn V S)
    (hE : ∀ p', Marks (D.poset hMV hT hY) p' S E) (haV : a ∈ V) (ha : a ⊆ aleph1In M)
    (haf : {z | z ∈ a}.Finite) (n : ℕ) :
    ∃ γ ∈ aleph1In V, Level D V T Y S E γ p a (zfNat n) := by
  obtain ⟨l₀, h⟩ := hp.exists_stepMarks hv hMV hT hY hpV hS hST hE haV ha haf n
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hl₀ := nat_mem (V := V) l₀
  have hnV := nat_mem (V := V) n
  have hd0 := definable_stepMarks (D := D) hMV hT hY (hE p).mem
  let hsm (l x : ZFSet.{u}) : Prop := D.StepMarks V T Y E p a (zfNat n) l x
  have hd1 : Definable2 V hsm := by
    have h : DefinablePred V fun ρ ↦ ∃ p' ∈ ({p} : ZFSet.{u}), ∃ a' ∈ ({a} : ZFSet.{u}),
        ∃ n' ∈ ({zfNat n} : ZFSet.{u}), D.StepMarks V T Y E p' a' n' (ρ 0) (ρ 1) :=
      .bex' (.const (singleton_mem hpV)) (.bex' (.const (singleton_mem haV))
        (.bex' (.const (singleton_mem hnV))
          ((hd0.reindex fun | 0 => 2 | 1 => 1 | 2 => 0 | 3 => 3 | _ => 4).of_iff
            fun _ _ ↦ Iff.rfl)))
    refine DefinablePred.of_iff h fun ρ _ ↦ ⟨?_, fun h ↦ ⟨p, ZFSet.mem_singleton.mpr rfl, a,
      ZFSet.mem_singleton.mpr rfl, _, ZFSet.mem_singleton.mpr rfl, h⟩⟩
    rintro ⟨p', hp', a', ha', n', hn', h⟩
    obtain rfl := ZFSet.mem_singleton.mp hp'
    obtain rfl := ZFSet.mem_singleton.mp ha'
    obtain rfl := ZFSet.mem_singleton.mp hn'
    exact h
  have hd : Definable2 V fun l x ↦ zfNat l₀ ⊆ l → hsm l x := by zfdef [hd1]
  have hup : ∀ l ∈ ZFSet.omega.{u}, ∀ y ∈ S, ∀ z ∈ S, y ⊆ z →
      (zfNat l₀ ⊆ l → hsm l y) → zfNat l₀ ⊆ l → hsm l z := fun l _ y _ z hz hyz h hl ↦ by
    obtain ⟨q, hq, hst, L, hL, h⟩ := h hl
    exact ⟨q, hq, hst, L, hL, fun v hv hvL ↦ (hE p).up _ _ _ hz (h v hv hvL) hyz⟩
  obtain ⟨γ, hγ, hall⟩ := hST.exists_level hS
    (P := fun x ↦ ∀ l ∈ ZFSet.omega.{u}, zfNat l₀ ⊆ l → hsm l x)
    (by zfdef [hd1]) (fun y hy z hz hyz h l hl ↦ hup l hl y hy z hz hyz (h l hl)) fun x hx ↦
      hST.exists_common hS hω (hasInjectionIn_refl hω) hd hup (fun l hl x hx ↦ by
        obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
        by_cases hll : l₀ ≤ l
        · obtain ⟨y, hy, hxy, h⟩ := h l hll x hx
          exact ⟨y, hy, hxy, fun _ ↦ h⟩
        · exact ⟨x, hx, fun _ h ↦ h, fun h ↦ (hll (zfNat_subset_iff.mp h)).elim⟩) hx
  exact ⟨γ, hγ, _, zfNat_mem_omega l₀, fun l hl hll x hx hγx ↦ hall x hx hγx l hl hll⟩

/-- A named dense upward closed set can be decided on a whole level. -/
private theorem exists_bounded (N : CTM.{u}) (hMV : M ⊆ N.carrier) (hT : T ∈ N.carrier)
    (hY : Y ∈ N.carrier) (hS : S ∈ N.carrier) (hST : IsBinarySouslinTreeIn N.carrier S)
    (hE₀ : Marks (D.poset hMV hT hY) p S E) (hpC : p ∈ D.conds N.carrier T Y) :
    ∃ q, (D.poset hMV hT hY).Le q p ∧ ∃ γ ∈ aleph1In N.carrier,
      Bounded (D.poset hMV hT hY) S E q γ := by
  have hCV := D.conds_mem hMV hT hY
  have hpV := trans hCV hpC
  by_cases hv : D.Valid N.carrier
  swap
  · -- The poset is trivial.
    have hEV := hE₀.mem
    have hu {q : ZFSet.{u}} (hq : q ∈ D.conds N.carrier T Y) : q = p :=
      (eq_full_of_not_valid hMV hv hq).trans (eq_full_of_not_valid hMV hv hpC).symm
    obtain ⟨γ, hγ, h⟩ := hST.exists_level hS (P := fun x ↦ ZFSet.pair p x ∈ E) (by zfdef)
      (fun y _ z hz hyz h ↦ hE₀.up _ _ _ hz h hyz) fun x hx ↦ by
        obtain ⟨t, ht, y, hy, hxy, h⟩ := hE₀.dense p (.refl hpC) x hx
        exact ⟨y, hy, hxy, hu ht.mem_left ▸ h⟩
    exact ⟨p, .refl hpC, γ, hγ, fun x hx hγx s hs ↦
      ⟨s, .refl hs.mem_left, (hu hs.mem_left).symm ▸ h x hx hγx⟩⟩
  obtain ⟨E', hE, hEE⟩ := hE₀.exists_extend hS
  have hEV := (hE p).mem
  have hp := ((mem_conds_of_valid hMV hv).mp hpC).2
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have h1V := aleph1In_mem (M := N.carrier)
  have hI := hMV (aleph1In_mem (M := M))
  have hA := powersetIn_mem hI
  let Γ := ZFSet.pairSep (fun c y ↦ ∃ l ∈ ZFSet.omega.{u}, ∃ q ∈ D.conds N.carrier T Y,
    y = ZFSet.pair l q ∧ ∃ L ∈ ZFSet.omega.{u}, ∀ v ∈ q, dom v = L →
      ZFSet.pair (cone q v) c ∈ E') S (ZFSet.prod ZFSet.omega (D.conds N.carrier T Y))
  have hΓ : Γ ∈ N.carrier := by
    refine pairSep_mem ?_ hS (prod_mem hω hCV)
    zfdef
    exact .cone (.var _) (.var _)
  obtain ⟨π, hπV, hπ⟩ := exists_fusion_param (D := D) hv hMV hT hY hS hΓ
  obtain ⟨C, hC, hnodes⟩ := exists_nodeList N hS hST
  have hsm := definable_stepMarks (D := D) hMV hT hY hEV
  obtain ⟨B, hB, hcB⟩ := code_sections (V := N.carrier)
    (domains := [D.conds N.carrier T Y, powersetIn N.carrier (aleph1In M), ZFSet.omega]) h1V
    (by simp [hCV, hA, hω]) (R := fun ν ↦ Level D N.carrier T Y S E' (ν 0) (ν 1) (ν 2) (ν 3)) (by
      refine DefinablePred.bex' (.const hω) (DefinablePred.ball' (.const hω) (.imp (by zfdef)
        (DefinablePred.ball' (.const hS) (.imp (by zfdef) ?_))))
      exact (hsm.reindex fun | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 1 | _ => 0).of_iff
        fun _ _ ↦ Iff.rfl)
  obtain ⟨θ, K, hm, hK⟩ := exists_model (V := N.carrier) (xs := [π, C, B, p])
    (by simp [hπV, hC, hB, hpV])
  have hpK := hK p (by simp)
  obtain ⟨δ, e, hL⟩ := hnodes θ K hm (hK C (by simp))
  have he := hL.mem
  have hef := isFunction_of_isFunc hL.func
  have hee (n : ℕ) : ZFSet.pair (zfNat n) (apply e (zfNat n)) ∈ e :=
    pair_apply_mem hef ((dom_eq_of_isFunc hL.func).symm ▸ zfNat_mem_omega n)
  let 𝒞 := ZFSet.pairSep (fun i c ↦ ∃ x ∈ S, ZFSet.pair i x ∈ e ∧ c ⊆ x) ZFSet.omega S
  have h𝒞 : 𝒞 ∈ N.carrier := pairSep_mem (by zfdef) hω hS
  obtain ⟨q, hqV, hq, 𝒯, ℓ, h⟩ := hπ θ K hm (hK π (by simp)) 𝒞 h𝒞 p hpK hp
    fun n r hrK hr a haK ha haf ↦ by
      have hrV := hm.trans hrK
      have haV := hm.trans haK
      have hnK : zfNat.{u} n ∈ K := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
        hm.elem.2.2 ⟨_, hpK⟩ (zfNat_mem_omega n)
      obtain ⟨γ, hγK, hγ⟩ := hm.pick (hcB θ K hm (hK B (by simp)) [r, a, zfNat n]
        (.cons ⟨hrK, (mem_conds_of_valid hMV hv).mpr ⟨hrV, hr⟩⟩
          (.cons ⟨haK, (mem_powersetIn hI).mpr ⟨haV, ha⟩⟩
            (.cons ⟨hnK, zfNat_mem_omega n⟩ .nil)))) (by
          obtain ⟨γ, hγ, h⟩ := hr.exists_level hv hMV hT hY hrV hS hST hE haV ha haf n
          exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, h⟩⟩)
      obtain ⟨hγ1, l₀, hl₀, h⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨l₀, rfl⟩ := mem_omega_iff.mp hl₀
      obtain ⟨c, hcK, hcS, hce, hγc⟩ := hL.low γ hγK hγ1 n
      refine ⟨c, hcK, hcS, ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, c, hcS, rfl, _,
        apply_mem_codomain hL.func (zfNat_mem_omega n), hee n, hce⟩, l₀, fun l hl ↦ ?_⟩
      obtain ⟨q, hqC, hst, hfr⟩ := h _ (zfNat_mem_omega l) (zfNat_subset_iff.mpr hl) c hcS hγc
      obtain ⟨hqV, hst⟩ := (stepOn_iff hv hMV hr.tree).mp hst
      exact ⟨q, hqV, hst, ZFSet.mem_pairSep.mpr ⟨c, hcS, _,
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega l, hqC⟩, rfl, _, zfNat_mem_omega l, q, hqC, rfl,
        hfr⟩⟩
  have hqC := (mem_conds_of_valid hMV hv).mpr ⟨hqV, hq⟩
  have hqp : (D.poset hMV hT hY).Le q p :=
    (poset_le hMV hT hY).mpr ⟨hqC, hpC, h.zero ▸ h.sub 0⟩
  refine ⟨q, hqp, δ, hL.level, hL.bounded hE₀ fun n s hs ↦ ?_⟩
  obtain ⟨c, hnc, hcΓ⟩ := h.req n
  obtain ⟨_, -, _, hcS, he1, x, hx, hnx, hcx⟩ := ZFSet.mem_pairSep.mp hnc
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
  obtain ⟨_, -, _, -, he2, l, -, r, hr, he3, L, hL', hfr⟩ := ZFSet.mem_pairSep.mp hcΓ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
  obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he3
  obtain ⟨L, rfl⟩ := mem_omega_iff.mp hL'
  obtain ⟨hsC, -, hsq⟩ := (poset_le hMV hT hY).mp hs
  obtain ⟨hsV, hsc⟩ := (mem_conds_of_valid hMV hv).mp hsC
  obtain ⟨v, hvs, -, hvl⟩ := hsc.tree.exists_above hsc.ne (n := L) (by rw [lh_empty]; omega)
  have hvr := h.sub (n + 1) (hsq hvs)
  have hmark := hfr v hvr (by rw [dom_eq (hsc.tree.seq hvs), hvl])
  have hcC := (mem_conds_of_valid hMV hv).mpr ⟨cone_mem hsV (trans hsV hvs), hsc.isCond_cone hvs⟩
  have hcs : (D.poset hMV hT hY).Le (cone s v) s :=
    (poset_le hMV hT hY).mpr ⟨hcC, hsC, cone_sub⟩
  refine ⟨cone s v, hcs, hEE _ _ ((hcs.trans hs).trans hqp) ?_⟩
  rw [apply_eq_of_mem hef hnx]
  refine (hE p).up _ _ _ hx ((hE p).down _ _ _ hmark ((poset_le hMV hT hY).mpr
    ⟨hcC, ((hE p).sub _ _ hmark).1, fun y hy ↦ ?_⟩)) hcx
  obtain ⟨hy, hyv⟩ := mem_cone.mp hy
  exact mem_cone.mpr ⟨h.sub _ (hsq hy), hyv⟩

/-- **Souslin trees remain Souslin after forcing with the poset of trees.** -/
theorem poset_souslin (N : CTM.{u}) (hMN : M ⊆ N.carrier) (hT : T ∈ N.carrier)
    (hY : Y ∈ N.carrier) : PreservesSouslin N (D.poset hMN hT hY) := fun _ hG _ hS hST ↦
  souslin_of_bounded N hG hS hST (proper_preserves_aleph1 N _ (poset_isProper hMN hT hY) hG)
    fun _ _ hE hp ↦ exists_bounded N hMN hT hY hS hST hE hp

end Params

end TopologyByExample.Forcing.CreatureQSet
