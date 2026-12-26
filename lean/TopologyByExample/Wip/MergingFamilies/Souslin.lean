/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.MergingFamilies.Submodel
public import TopologyByExample.Forcing.PartitionForcing.SouslinIterate

/-!
# The forcing with trees relative to a merging family preserves Souslin trees

Suppose that a condition forces a set to be dense and upward closed in a Souslin tree. For
each condition with stem `s` there is a countable level such that, for all nodes `x` of the tree
above it, the steps from `s` to stems of conditions which put `x` into the set form a member
of the family. Fusion over a countable submodel gives a condition which puts all nodes above
a countable level into the set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller PPointLimit PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H E T x y : ZFSet.{u}}
  {d p q r : Set (Finset ℕ)} {o s t : Finset ℕ}

variable (V H E) in
/-- The condition `d` puts the node `x` into the set named by `E`. -/
def Puts (x : ZFSet.{u}) (d : Set (Finset ℕ)) : Prop :=
  ∃ y ∈ conds V H, ZFSet.pair y x ∈ E ∧ d = rd (Finset ℕ) y

variable (V H E) in
/-- The steps from `t` to stems of conditions contained in `r` which put the node `x` into the
set named by `E`. -/
def StepsTo (r : Set (Finset ℕ)) (t : Finset ℕ) (x : ZFSet.{u}) : Set (Finset ℕ) :=
  {u ∈ Steps r t | ∃ d, Real V d ∧ IsCond H d (t ∪ u) ∧ d ⊆ r ∧ Puts V H E x d}

/-- Putting a node into the set in terms of the relation `E`. -/
theorem puts_iff (hd : Real V d) (hdt : IsCond H d t) :
    Puts V H E x d ↔ ZFSet.pair (st d) x ∈ E := by
  constructor
  · rintro ⟨y, hy, h, rfl⟩
    obtain ⟨d, -, -, -, rfl⟩ := mem_conds.mp hy
    rwa [rd_st]
  · exact fun h ↦ ⟨_, mem_conds.mpr ⟨d, t, hd, hdt, rfl⟩, h, (rd_st d).symm⟩

/-- The relation `Puts` is definable. -/
theorem definable_puts (hH : H ∈ V) (hE : E ∈ V) :
    DefinablePred V (fun ρ ↦ Puts V H E (ρ 0) (rd (Finset ℕ) (ρ 1))) := by
  have hC := conds_mem hH
  have h : DefinablePred V (fun ρ ↦ rd (Finset ℕ) (ρ 2) = rd (Finset ℕ) (ρ 0)) := by
    have h1 : STerm V (fun ρ ↦ rd (Finset ℕ) (ρ 2)) := .ofDef (.var 2)
    have h2 : STerm V (fun ρ ↦ rd (Finset ℕ) (ρ 0)) := .ofDef (.var 0)
    exact ((h1.subset h2).and (h2.subset h1)).of_iff fun _ _ ↦ subset_antisymm_iff.symm
  unfold Puts
  zfdef [h]

/-- The set of steps is definable from the condition, the stem and the node. -/
theorem definable_stepsTo (hH : H ∈ V) (hE : E ∈ V) :
    DefinablePred V (fun ρ ↦ de (Finset ℕ) (ρ 0) ∈
      StepsTo V H E (rd (Finset ℕ) (ρ 1)) (de (Finset ℕ) (ρ 2)) (ρ 3)) := by
  have h1 : STerm V (fun ρ ↦ rd (Finset ℕ) (ρ 1)) := .ofDef (.var 1)
  have h2 : Term V (fun ρ ↦ de (Finset ℕ) (ρ 2)) := .ofDef (.var 2)
  refine .and (Term.mem (.ofDef (.var 0)) (.steps h1 h2)) (ex_real (.and
    (STerm.isCond hH (.ofDef (.var 0)) (.union h2.shift (.ofDef (.var 1)))) (.and
      (STerm.subset (.ofDef (.var 0)) h1.shift) ?_)))
  exact ((definable_puts hH hE).reindex (fun | 0 => 4 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

/-- **Deciding a level.** If `E` names a dense upward closed subset of a Souslin tree, then for all
nodes above some countable level the steps to stems of conditions putting the node into the set form
a member of the family. -/
theorem exists_level_steps (hH : Merging V H) (hT : T ∈ V) (hTS : IsBinarySouslinTreeIn V T)
    (hp : Real V p) (hpo : IsCond H p o) (hE : Marks (poset hH) (st p) T E) (hr : Real V r)
    (hrt : IsCond H r t) (hrp : r ⊆ p) :
    ∃ γ ∈ aleph1In V, ∀ x ∈ T, γ ⊆ dom x → st (StepsTo V H E r t x) ∈ H := by
  have hdef := definable_stepsTo hH.mem hE.mem
  have hs {a : (ℕ → ZFSet.{u}) → Finset ℕ} (ha : Term V a) {x : ZFSet.{u}} (hx : x ∈ V) :
      DefinablePred V (fun ρ ↦ a ρ ∈ StepsTo V H E r t x) := by
    refine rel1 (R := fun u ↦ u ∈ StepsTo V H E r t x) ?_ ha
    have h := hdef.fix (ρ := fun | 0 => st r | 1 => en t | _ => x) (by
      rintro (_ | _ | _)
      exacts [hr, trans omega_mem (en_mem_omega t), hx]) 1
    refine h.of_iff fun ρ _ ↦ ?_
    change _ ∈ StepsTo V H E (rd _ (st r)) (de (Finset ℕ) (en t)) x ↔ _
    rw [rd_st, de_en]
    rfl
  -- the relation between nodes and codes of steps
  have hx : DefinablePred V (fun ρ ↦ de (Finset ℕ) (ρ 1) ∈ StepsTo V H E r t (ρ 0)) := by
    have h2 : DefinablePred V (fun ρ ↦ ∃ a ∈ V, a = st r ∧ ∃ b ∈ V, b = en t ∧
        de (Finset ℕ) (ρ 1) ∈ StepsTo V H E (rd (Finset ℕ) a) (de (Finset ℕ) b) (ρ 0)) := by
      have htV : en.{u} t ∈ V := trans omega_mem (en_mem_omega t)
      have h3 : DefinablePred V (fun ρ ↦ de (Finset ℕ) (ρ 3) ∈
          StepsTo V H E (rd (Finset ℕ) (ρ 1)) (de (Finset ℕ) (ρ 0)) (ρ 2)) :=
        (hdef.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl
      have hr : st r ∈ V := hr
      zfdef [h3]
    refine h2.of_iff fun ρ _ ↦ ⟨?_, fun h ↦
      ⟨_, hr, rfl, _, trans omega_mem (en_mem_omega t), rfl, ?_⟩⟩
    · rintro ⟨_, -, rfl, _, -, rfl, h⟩
      rwa [rd_st, de_en] at h
    · rwa [rd_st, de_en]
  have hup {x y : ZFSet.{u}} (hy : y ∈ T) (hxy : x ⊆ y) :
      StepsTo V H E r t x ⊆ StepsTo V H E r t y := by
    rintro u ⟨hu, d, hd, hdt, hdr, h⟩
    exact ⟨hu, d, hd, hdt, hdr, (puts_iff hd hdt).mpr (hE.up _ _ _ hy ((puts_iff hd hdt).mp h) hxy)⟩
  -- for each step there is a level above which it is decided
  let Dec (n x : ZFSet.{u}) : Prop := de (Finset ℕ) n ∈ StepsTo V H E r t x ∨
    ∀ y ∈ T, x ⊆ y → de (Finset ℕ) n ∉ StepsTo V H E r t y
  have hDec : DefinablePred V (fun ρ ↦ Dec (ρ 1) (ρ 0)) := by
    have h1 : DefinablePred V (fun ρ ↦ de (Finset ℕ) (ρ 2) ∈ StepsTo V H E r t (ρ 0)) :=
      (hx.reindex (fun | 0 => 0 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl
    zfdef [hx, h1]
  obtain ⟨γ, hγ, hb⟩ := exists_countable_bound (N := V) (I := ZFSet.omega) omega_mem
    isCountableIn_omega (R := fun n α ↦ ∀ x ∈ T, α ⊆ dom x → Dec n x)
    (by
      have h : DefinablePred V (fun ρ ↦ Dec (ρ 1) (ρ 0)) := hDec
      change DefinablePred V (fun ρ ↦ ∀ x ∈ T, ρ 1 ⊆ dom x → Dec (ρ 0) x)
      zfdef [h]) fun n hn ↦ by
      have hnV : n ∈ V := trans omega_mem hn
      have h1 := (hx.fix (ρ := fun _ ↦ n) (fun _ ↦ hnV) 1).of_iff
        (Q := fun ρ ↦ de (Finset ℕ) n ∈ StepsTo V H E r t (ρ 0)) fun _ _ ↦ Iff.rfl
      refine hTS.exists_level hT (P := Dec n) (by zfdef [h1]) (fun y _ z hz hyz h ↦
        h.imp (fun h ↦ hup hz hyz h) fun h w hw hzw ↦ h w hw fun _ h ↦ hzw (hyz h)) fun x hx ↦ ?_
      by_cases h : ∃ y ∈ T, x ⊆ y ∧ de (Finset ℕ) n ∈ StepsTo V H E r t y
      · obtain ⟨y, hy, hxy, h⟩ := h
        exact ⟨y, hy, hxy, .inl h⟩
      · push Not at h
        exact ⟨x, hx, fun _ h ↦ h, .inr h⟩
  refine ⟨γ, hγ, fun x hxT hγx ↦ ?_⟩
  have hxV : x ∈ V := trans hT hxT
  have hγt := (isOrdinal_aleph1In.mem hγ).isTransitive
  -- the conditions which put some node above `x` into the set
  let D (d : Set (Finset ℕ)) : Prop := ∃ y ∈ T, x ⊆ y ∧ Puts V H E y d
  have hputs := definable_puts hH.mem hE.mem
  have hopen : IsOpenSet V H D := by
    refine ⟨by zfdef [hputs], fun q r u ⟨y, hy, hxy, hq⟩ hrq hr hru ↦ ⟨y, hy, hxy, ?_⟩⟩
    obtain ⟨a, ha, hay, rfl⟩ := hq
    obtain ⟨b, v, hb, hbv, rfl⟩ := mem_conds.mp ha
    rw [rd_st] at hrq
    exact (puts_iff hr hru).mpr (hE.down _ _ _ hay (st_le hr hb hru hbv hrq))
  have hdense : DenseBelow V H D r := fun q u hq hqu hqr ↦ by
    obtain ⟨a, haq, y, hy, hxy, ha⟩ := hE.dense _ (st_le hq hp hqu hpo (hqr.trans hrp)) x hxT
    obtain ⟨ha', -, haq⟩ := le_iff.mp haq
    obtain ⟨d, v, hd, hdv, rfl⟩ := mem_poset.mp ha'
    exact ⟨d, v, hd, hdv, st_subset_st.mp haq, y, hy, hxy, (puts_iff hd hdv).mpr ha⟩
  refine hH.up (hH.near hr hrt hopen hdense hrt.stem)
    (STerm.real (T := StepsTo V H E r t x) (hs (.ofDef (.var 0)) hxV)) ?_
  rintro u ⟨hu, d, hd, hdt, hdr, y, hy, hxy, h⟩
  have huy : u ∈ StepsTo V H E r t y := ⟨hu, d, hd, hdt, hdr, h⟩
  obtain ⟨α, hα, hdec⟩ := hb (en u) (en_mem_omega u)
  have := hdec x hxT fun _ hz ↦ hγx (hγt α hα hz)
  simp only [Dec, de_en] at this
  exact this.resolve_right fun h ↦ h y hy hxy huy

/-- A named dense upward closed set contains all nodes above some level, for some condition. -/
theorem exists_bounded (M : CTM.{u}) {H T E : ZFSet.{u}} (hH : Merging M.carrier H)
    (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T) {x : ZFSet.{u}}
    (hx : x ∈ (poset hH).P) (hE : Marks (poset hH) x T E) :
    ∃ y, (poset hH).Le y x ∧ ∃ γ ∈ aleph1In M.carrier, Bounded (poset hH) T E y γ := by
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_poset.mp hx
  have h1M := aleph1In_mem (M := M.carrier)
  have hputs := definable_puts hH.mem hE.mem
  -- a submodel which reflects the conditions and the levels
  obtain ⟨C₁, hC₁, hpick⟩ := ev_pick_cond hH.mem hT (R := Puts M.carrier H E) hputs
  obtain ⟨C₂, hC₂, hnodes⟩ := exists_nodeList M hT hTS
  have hlevel : DefinablePred M.carrier (fun ρ ↦ ∀ x ∈ T, ρ 0 ⊆ dom x →
      st (StepsTo M.carrier H E (rd (Finset ℕ) (ρ 1)) (de (Finset ℕ) (ρ 2)) x) ∈ H) := by
    have h := STerm.memFam (S := fun ρ ↦ StepsTo M.carrier H E (rd (Finset ℕ) (ρ 2))
      (de (Finset ℕ) (ρ 3)) (ρ 0)) (((definable_stepsTo hH.mem hE.mem).reindex
        (fun | 0 => 0 | 1 => 3 | 2 => 4 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl) hH.mem
    zfdef [h]
  obtain ⟨C₃, hC₃, hsec⟩ := code_sections (V := M.carrier)
    (domains := [powersetIn M.carrier ZFSet.omega, ZFSet.omega]) h1M
    (by simp [powersetIn_mem, omega_mem]) hlevel
  obtain ⟨θ, N, hm, hN⟩ := PartitionForcing.exists_model (V := M.carrier)
    (xs := [C₁, C₂, C₃, st p]) (by
      have hp : st p ∈ M.carrier := hp
      simp [hC₁, hC₂, hC₃, hp])
  specialize hpick θ N hm (hN _ (by simp))
  have hpN : st p ∈ N := hN _ (by simp)
  obtain ⟨δ, e, hL⟩ := hnodes θ N hm (hN _ (by simp))
  have heV := hL.mem
  have hef := isFunction_of_isFunc hL.func
  have heT (i : ℕ) : apply e (zfNat i) ∈ T := apply_mem_codomain hL.func (zfNat_mem_omega i)
  let D (j : ℕ) (d : Set (Finset ℕ)) : Prop := ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ∃ a ∈ T,
    de ℕ n = j ∧ ZFSet.pair n a ∈ e ∧ Puts M.carrier H E a d
  have hD : DefinablePred M.carrier (fun ρ ↦ D (de ℕ (ρ 0)) (rd (Finset ℕ) (ρ 1))) := by
    have h1 : DefinablePred M.carrier (fun ρ ↦ Puts M.carrier H E (ρ 0) (rd (Finset ℕ) (ρ 3))) :=
      (hputs.reindex (fun | 0 => 0 | _ => 3)).of_iff fun _ _ ↦ Iff.rfl
    have h2 : DefinablePred M.carrier (fun ρ ↦ de ℕ (ρ 1) = de ℕ (ρ 2)) :=
      (Term.ofDef (.var 1)).eq (.ofDef (.var 2))
    zfdef [h1, h2]
  have hDi (i : ℕ) (d : Set (Finset ℕ)) : D i d ↔ Puts M.carrier H E (apply e (zfNat i)) d := by
    constructor
    · rintro ⟨n, hn, a, -, hni, hna, h⟩
      have : n = zfNat i := by rw [← en_de (α := ℕ) hn, hni]; rfl
      subst this
      rwa [apply_eq_of_mem hef hna]
    · exact fun h ↦ ⟨_, zfNat_mem_omega i, _, heT i, nt_zfNat i, pair_apply_mem hef
        ((dom_eq_of_isFunc hL.func).symm ▸ zfNat_mem_omega i), h⟩
  obtain ⟨q, hq, hqo, hqp, h⟩ := exists_fusion_model hH hm hpN hpo hD fun r t i hr hrt hrp ↦ by
    have hrV : Real M.carrier r := hm.trans hr
    have htN : en t ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2
      ⟨_, hpN⟩ (en_mem_omega t)
    have hin := hsec θ N hm (hN _ (by simp)) [st r, en t] (.cons ⟨hr, (mem_powersetIn
      omega_mem).mpr ⟨hrV, st_subset r⟩⟩ (.cons ⟨htN, en_mem_omega t⟩ .nil))
    obtain ⟨γ, hγ, hlev⟩ := exists_level_steps hH hT hTS hp hpo hE hrV hrt hrp
    obtain ⟨γ, hγN, hγ⟩ := hm.pick hin ⟨γ, by
      rw [ZFSet.mem_sep]
      refine ⟨hγ, ?_⟩
      change ∀ x ∈ T, γ ⊆ dom x → st (StepsTo M.carrier H E (rd _ (st r))
        (de (Finset ℕ) (en t)) x) ∈ H
      rwa [rd_st, de_en]⟩
    obtain ⟨hγ1, hγ⟩ := ZFSet.mem_sep.mp hγ
    change ∀ x ∈ T, γ ⊆ dom x → st (StepsTo M.carrier H E (rd _ (st r))
      (de (Finset ℕ) (en t)) x) ∈ H at hγ
    rw [rd_st, de_en] at hγ
    obtain ⟨a, haN, haT, hae, hγa⟩ := hL.low γ hγN hγ1 i
    refine hH.up (hγ a haT hγa) (real_stepsInto hH.mem hm.elem.1 hrV ?_) ?_
    · have heV : apply e (zfNat i) ∈ M.carrier := trans hT (heT i)
      have h : DefinablePred M.carrier (fun ρ ↦ ∃ a ∈ M.carrier, a = apply e (zfNat i) ∧
          Puts M.carrier H E a (rd (Finset ℕ) (ρ 0))) := by zfdef [hputs]
      exact h.of_iff fun ρ _ ↦ ⟨fun ⟨_, _, h, h'⟩ ↦ (hDi i _).mpr (h ▸ h'),
        fun h ↦ ⟨_, heV, rfl, (hDi i _).mp h⟩⟩
    · rintro u ⟨hu, d, hd, h1, h2, h3⟩
      obtain ⟨d', hd', h1, h2, h3⟩ := hpick a haN haT r _ hr ⟨d, hd, h1, h2, h3⟩
      exact ⟨hu, d', hd', h1, h2, (hDi i d').mpr ((puts_iff (hm.trans hd') h1).mpr
        (hE.up _ _ _ (heT i) ((puts_iff (hm.trans hd') h1).mp h3) hae))⟩
  refine ⟨st q, st_le hq hp hqo hpo hqp, δ, hL.level, hL.bounded hE fun i s hs ↦ ?_⟩
  obtain ⟨hs, -, hsq⟩ := le_iff.mp hs
  obtain ⟨c, u, hc, hcu, rfl⟩ := mem_poset.mp hs
  obtain ⟨t, ht, d, s, hd, hds, hst, hDd, hle⟩ := h c u hcu (st_subset_st.mp hsq) i
  have hcV : Real M.carrier (above t c) :=
    STerm.real (T := above t c) (.above (.const _) (.const hc))
  exact ⟨_, st_le hcV hc (hcu.above ht) hcu above_subset, hE.down _ _ _
    ((puts_iff (hm.trans hd) hds).mp ((hDi i d).mp hDd))
    (st_le hcV (hm.trans hd) (hcu.above ht) hds hle)⟩

/-- The forcing with trees of finite sets relative to a merging family preserves Souslin
trees. -/
theorem poset_souslin (M : CTM.{u}) {H T : ZFSet.{u}} (hH : Merging M.carrier H)
    (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}}
    (hG : IsGeneric (poset hH) G) : IsBinarySouslinTreeIn (M.extend _ hG).carrier T :=
  souslin_of_bounded M hG hT hTS (proper_preserves_aleph1 M _ (poset_isProper hH) hG)
    fun _ _ hE hp ↦ exists_bounded M hH hT hTS hp hE

end TopologyByExample.Forcing.MergeTree
