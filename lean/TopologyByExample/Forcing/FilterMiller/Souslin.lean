/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Proper
public import TopologyByExample.Forcing.PartitionForcing.SouslinIterate
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.Definability.Tail

/-!
# The forcing with big families preserves Souslin trees

Suppose that a condition forces a set to be dense and upward closed in a Souslin tree. Take a
countable elementary submodel, and nodes of the tree on the level of its height. For a
condition of the submodel and one of these nodes, an initial part of the node in the submodel
already decides whether some extension with the same stem forces the node into the set. So
a skeleton can put all nodes above that level into the set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel PPointLimit PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T E x : ZFSet.{u}} {p q d : Pre}
  {o s t : Finset ℕ}

/-- Submodels containing a suitable parameter contain solutions of a definable relation. -/
theorem ev_pick_set {A : ZFSet.{u}} (hA : A ∈ V) {R : Pre → Finset ℕ → ZFSet.{u} → Prop}
    (hR : DefinablePred V (fun ρ ↦ R (dp (ρ 1)) (de (Finset ℕ) (ρ 2)) (ρ 0))) :
    Ev V (fun N ↦ ∀ p t, cd p ∈ N → (∃ y ∈ A, R p t y) → ∃ y ∈ N, y ∈ A ∧ R p t y) := by
  have hF := natSeqs_mem (V := V)
  obtain ⟨T, hT, h⟩ := code_sections (V := V) (domains := [powersetIn V (finSeqs ZFSet.omega),
    ZFSet.omega]) hA (by simp [powersetIn_mem hF, omega_mem])
    (R := fun ν ↦ R (dp (ν 1)) (de (Finset ℕ) (ν 2)) (ν 0)) hR
  refine ⟨T, hT, fun θ N hm hN p t hp ⟨y, hy, hyR⟩ ↦ ?_⟩
  have ht : en t ∈ N :=
    elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hN⟩ (en_mem_omega t)
  have := h θ N hm hN [cd p, en t] (.cons ⟨hp, (mem_powersetIn hF).mpr
    ⟨hm.trans hp, cd_subset p⟩⟩ (.cons ⟨ht, en_mem_omega t⟩ .nil))
  obtain ⟨y, hyN, hy⟩ := hm.pick this ⟨y, by
    rw [ZFSet.mem_sep]
    refine ⟨hy, ?_⟩
    change R (dp (cd p)) (de (Finset ℕ) (en t)) y
    rwa [dp_cd, de_en]⟩
  obtain ⟨hyA, hy⟩ := ZFSet.mem_sep.mp hy
  change R (dp (cd p)) (de (Finset ℕ) (en t)) y at hy
  rw [dp_cd, de_en] at hy
  exact ⟨y, hyN, hyA, hy⟩

/-- Some extension of `p` with stem `t` puts the node `x` into the named set. -/
def Puts (V : Set ZFSet.{u}) (E : ZFSet.{u}) (p : Pre) (t : Finset ℕ) (x : ZFSet.{u}) : Prop :=
  ∃ d, RealP V d ∧ ZFSet.pair (cd d) x ∈ E ∧ Cond d t ∧ Below' d p

/-- A named dense upward closed set contains all nodes above some level, for some condition. -/
theorem exists_bounded (M : CTM.{u}) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) (hx : x ∈ (fmPoset M.carrier).P)
    (hE : Marks (fmPoset M.carrier) x T E) :
    ∃ y, (fmPoset M.carrier).Le y x ∧
      ∃ γ ∈ aleph1In M.carrier, Bounded (fmPoset M.carrier) T E y γ := by
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hx
  have hEm := hE.mem
  have h1M := aleph1In_mem (M := M.carrier)
  have hcond : DefinablePred M.carrier (fun ρ ↦ Cond (dp (ρ 0)) (de (Finset ℕ) (ρ 3)) ∧
    Below' (dp (ρ 0)) (dp (ρ 2))) := by pdef
  have hputs : DefinablePred M.carrier (fun ρ ↦
      Puts M.carrier E (dp (ρ 1)) (de (Finset ℕ) (ρ 2)) (ρ 0)) := by
    have hc : DefTerm M.carrier (fun ρ ↦ cd (dp (ρ 0))) := .cd (.dp (.var 0))
    unfold Puts
    exact ex_pre (.and (by zfdef [hc]) hcond)
  have hlevel : DefinablePred M.carrier (fun ρ ↦ ∀ x ∈ T, ρ 0 ⊆ dom x →
      Puts M.carrier E (dp (ρ 1)) (de (Finset ℕ) (ρ 2)) x ∨
        ∀ y ∈ T, x ⊆ y → ¬ Puts M.carrier E (dp (ρ 1)) (de (Finset ℕ) (ρ 2)) y) := by
    have h1 : DefinablePred M.carrier (fun ρ ↦
      Puts M.carrier E (dp (ρ 2)) (de (Finset ℕ) (ρ 3)) (ρ 0)) :=
      (hputs.reindex (fun | 0 => 0 | n + 1 => n + 2)).of_iff fun _ _ ↦ Iff.rfl
    have h2 : DefinablePred M.carrier (fun ρ ↦
      Puts M.carrier E (dp (ρ 3)) (de (Finset ℕ) (ρ 4)) (ρ 0)) :=
      (hputs.reindex (fun | 0 => 0 | n + 1 => n + 3)).of_iff fun _ _ ↦ Iff.rfl
    zfdef [h1, h2]
  have hpick := ev_pick (V := M.carrier) (W := T) hT (R := fun a p t d ↦
    ZFSet.pair (cd d) a ∈ E ∧ Cond d t ∧ Below' d p) (by
      have hc : DefTerm M.carrier (fun ρ ↦ cd (dp (ρ 3))) := .cd (.dp (.var 3))
      have h2 : DefinablePred M.carrier (fun ρ ↦ Cond (dp (ρ 3)) (de (Finset ℕ) (ρ 2)) ∧
        Below' (dp (ρ 3)) (dp (ρ 1))) := by pdef
      exact .and (by zfdef [hc]) h2)
  obtain ⟨C, hC, hnodes⟩ := exists_nodeList M hT hTS
  obtain ⟨θ, N, hm, hcl, hlv, hpick, hCN, hpN⟩ := ((ev_closed (V := M.carrier)).and
    ((ev_pick_set h1M (R := fun p t γ ↦ ∀ x ∈ T, γ ⊆ dom x →
      Puts M.carrier E p t x ∨ ∀ y ∈ T, x ⊆ y → ¬ Puts M.carrier E p t y) hlevel).and
      (hpick.and ((Ev.mem hC).and (Ev.mem hp.cd))))).exists_model
  obtain ⟨δ, e, hL⟩ := hnodes θ N hm hCN
  have he := hL.mem
  have heT (i : ℕ) : apply e (zfNat i) ∈ T := apply_mem_codomain hL.func (zfNat_mem_omega i)
  have hef := isFunction_of_isFunc hL.func
  let R (j : ℕ) (d : Pre) : Prop := ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ a ∈ T,
    (j = de ℕ n + 1 ∨ j = 0 ∧ de ℕ n = 0) → ZFSet.pair n a ∈ e → ZFSet.pair (cd d) a ∈ E
  have hR : DefNP M.carrier R := by
    have h1 : DefTerm M.carrier (fun ρ ↦ cd (dp (ρ 3))) := .cd (.dp (.var 3))
    have h2 : DefinablePred M.carrier (fun ρ ↦ de ℕ (ρ 2) = de ℕ (ρ 1) + 1 ∨
      de ℕ (ρ 2) = 0 ∧ de ℕ (ρ 1) = 0) := by rdef
    unfold DefNP
    zfdef [h1, h2]
  let D (j : ℕ) (d : Pre) : Prop := ∃ y ∈ T, ZFSet.pair (cd d) y ∈ E ∧
    ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ a ∈ T,
      (j = de ℕ n + 1 ∨ j = 0 ∧ de ℕ n = 0) → ZFSet.pair n a ∈ e → a ⊆ y
  have hD : DefNP M.carrier D := by
    have h1 : DefTerm M.carrier (fun ρ ↦ cd (dp (ρ 2))) := .cd (.dp (.var 2))
    have h2 : DefinablePred M.carrier (fun ρ ↦ de ℕ (ρ 3) = de ℕ (ρ 1) + 1 ∨
      de ℕ (ρ 3) = 0 ∧ de ℕ (ρ 1) = 0) := by rdef
    unfold DefNP
    zfdef [h1, h2]
  have hdn (n : ℕ) : de ℕ (zfNat.{u} n) = n := nt_zfNat n
  have hent (i : ℕ) : ZFSet.pair (zfNat i) (apply e (zfNat i)) ∈ e := pair_apply_mem hef
    ((dom_eq_of_isFunc hL.func).symm ▸ zfNat_mem_omega i)
  have hRi (j i : ℕ) (hji : j = i + 1 ∨ j = 0 ∧ i = 0) (d : Pre) :
      R j d ↔ ZFSet.pair (cd d) (apply e (zfNat i)) ∈ E := by
    constructor
    · exact fun h ↦ h _ (zfNat_mem_omega i) _ (heT i) (by rwa [hdn]) (hent i)
    · intro h n hn a ha hni hna
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      rw [hdn] at hni
      obtain rfl : m = i := by omega
      rwa [← apply_eq_of_mem hef hna]
  have hDi (j i : ℕ) (hji : j = i + 1 ∨ j = 0 ∧ i = 0) (d : Pre) :
      D j d ↔ ∃ y ∈ T, ZFSet.pair (cd d) y ∈ E ∧ apply e (zfNat i) ⊆ y := by
    constructor
    · rintro ⟨y, hy, h, h'⟩
      exact ⟨y, hy, h, h' _ (zfNat_mem_omega i) _ (heT i) (by rwa [hdn]) (hent i)⟩
    · rintro ⟨y, hy, h, h'⟩
      refine ⟨y, hy, h, fun n hn a ha hni hna ↦ ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      rw [hdn] at hni
      obtain rfl : m = i := by omega
      rwa [← apply_eq_of_mem hef hna]
  have hex (j : ℕ) : ∃ i, j = i + 1 ∨ j = 0 ∧ i = 0 := by
    rcases j with _ | j
    exacts [⟨0, .inr ⟨rfl, rfl⟩⟩, ⟨j, .inl rfl⟩]
  have href : Reflects M.carrier N D R := by
    intro j t p' hp' ⟨d, hd, hDd, hdt, hle⟩
    obtain ⟨i, hi⟩ := hex j
    obtain ⟨y, hy, hdy, hiy⟩ := (hDi j i hi d).mp hDd
    have hup {x y : ZFSet.{u}} (h : Puts M.carrier E p' t x) (hy : y ∈ T) (hxy : x ⊆ y) :
        Puts M.carrier E p' t y := by
      obtain ⟨d, hd, h, h'⟩ := h
      exact ⟨d, hd, hE.up _ _ _ hy h hxy, h'⟩
    have hputs' : DefinablePred M.carrier (fun ρ ↦ Puts M.carrier E p' t (ρ 0)) := by
      have h := DefinablePred.spec_tail hputs 1 (ν := fun | 0 => cd p' | _ => en t) (by
        rintro (_ | _)
        · exact hcl.trans hp'
        · exact trans omega_mem (en_mem_omega t))
      refine h.of_iff fun ρ _ ↦ ?_
      change Puts M.carrier E (dp (cd p')) (de (Finset ℕ) (en t)) (ρ 0) ↔ _
      rw [dp_cd, de_en]
    obtain ⟨γ, hγN, hγ, hγT⟩ := hlv p' t hp' (hTS.exists_level hT
      (P := fun x ↦ Puts M.carrier E p' t x ∨ ∀ y ∈ T, x ⊆ y → ¬ Puts M.carrier E p' t y)
      (by zfdef [hputs']) (fun y _ z hz hyz h ↦ h.imp (fun h ↦ hup h hz hyz) fun h w hw hzw ↦
        h w hw fun _ h ↦ hzw (hyz h)) fun x hx ↦ by
        by_cases h : ∃ y ∈ T, x ⊆ y ∧ Puts M.carrier E p' t y
        · obtain ⟨y, hy, hxy, h⟩ := h
          exact ⟨y, hy, hxy, .inl h⟩
        · push Not at h
          exact ⟨x, hx, fun _ h ↦ h, .inr h⟩)
    obtain ⟨a, haN, haT, hae, hγa⟩ := hL.low γ hγN hγ i
    have ha : Puts M.carrier E p' t a := (hγT a haT hγa).resolve_right fun h ↦
      h y hy (fun _ h ↦ hiy (hae h)) ⟨d, hd, hdy, hdt, hle⟩
    obtain ⟨d', hd', h1, h2⟩ := hpick a haN haT p' t hp' ha
    exact ⟨d', hd', (hRi j i hi d').mpr (hE.up _ _ _ (heT i) h1 hae), h2⟩
  obtain ⟨q, hq, hqo, hqp, hqs⟩ := hcl.skeleton hD hR href (fun j d t hd hDd hdt ↦ by
      obtain ⟨i, hi⟩ := hex j
      obtain ⟨y, hy, hdy, hiy⟩ := (hDi j i hi d).mp hDd
      exact (hDi j i hi _).mpr ⟨y, hy, hE.down _ _ _ hdy
        (cd_le (hd.above t) hd (hdt.above hdt.stem) hdt (above_le t d)), hiy⟩) hpN hpo
    fun q s j hq hqs hqp ↦ by
      obtain ⟨i, hi⟩ := hex j
      obtain ⟨y, hyq, a, ha, hia, hya⟩ := hE.dense _ (cd_le hq hp hqs hpo hqp) _ (heT i)
      obtain ⟨d, t, -, hd, -, hdt, -, rfl, hdq⟩ := le_cd_iff.mp hyq
      exact ⟨d, t, hd, (hDi j i hi d).mpr ⟨a, ha, hya, hia⟩, hdt, hdq⟩
  refine ⟨cd q, cd_le hq hp hqo hpo hqp, δ, hL.level, hL.bounded hE fun i s hs ↦ ?_⟩
  obtain ⟨r, u, -, hr, -, hru, -, rfl, hrq⟩ := le_cd_iff.mp hs
  obtain ⟨t, ht, s, hs, hso, hst, d, hd, hRd, hds, -, hle⟩ :=
    exists_compat hqs hqo hru hrq (Nat.succ_pos i)
  exact ⟨_, cd_le (hr.above t) hr (hru.above ht) hru (above_le t r), hE.down _ _ _
    ((hRi _ i (.inl rfl) d).mp hRd) (cd_le (hr.above t) (hcl.real hd) (hru.above ht) hds hle)⟩

/-- The forcing with big families preserves Souslin trees. -/
theorem fmPoset_souslin (M : CTM.{u}) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fmPoset M.carrier) G) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier T :=
  souslin_of_bounded M hG hT hTS (proper_preserves_aleph1 M _ fmPoset_isProper hG)
    fun _ _ hE hp ↦ exists_bounded M hT hTS hp hE

end TopologyByExample.Forcing.FilterMiller
