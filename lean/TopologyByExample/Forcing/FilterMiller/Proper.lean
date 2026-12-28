/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Param
public import TopologyByExample.Forcing.FilterMiller.Submodel

/-!
# The forcing with big families is proper

Given a countable elementary submodel, take a skeleton for the dense sets in the submodel. Every
stronger condition is compatible with a member of the submodel in each of these sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N x : ZFSet.{u}} {p q d : Pre} {o s t : Finset ℕ}

/-- The members of the poset below the code of a condition. -/
theorem le_cd_iff {x : ZFSet.{u}} : (fmPoset V).Le x (cd p) ↔
    ∃ q o o', RealP V q ∧ RealP V p ∧ Cond q o ∧ Cond p o' ∧ x = cd q ∧ Below' q p := by
  constructor
  · intro h
    obtain ⟨q, p', o, o', hq, hp, hqo, hpo, rfl, he, h⟩ := mem_fmLe.mp h
    obtain rfl := cd_injective he
    exact ⟨q, o, o', hq, hp, hqo, hpo, rfl, h⟩
  · rintro ⟨q, o, o', hq, hp, hqo, hpo, rfl, h⟩
    exact mem_fmLe.mpr ⟨q, p, o, o', hq, hp, hqo, hpo, rfl, rfl, h⟩

/-- The order between codes follows from the order between conditions. -/
theorem cd_le (hq : RealP V q) (hp : RealP V p) (hqo : Cond q o) (hpt : Cond p t)
    (h : Below' q p) : (fmPoset V).Le (cd q) (cd p) :=
  le_cd_iff.mpr ⟨q, o, t, hq, hp, hqo, hpt, rfl, h⟩

/-- The relation of being below a member of `E`, with stem `t`, and below `p`. -/
def Into (V : Set ZFSet.{u}) [TransitiveModel V] (E : ZFSet.{u}) (p : Pre) (t : Finset ℕ)
    (d : Pre) : Prop :=
  (∃ x ∈ E, (fmPoset V).Le (cd d) x) ∧ Cond d t ∧ Below' d p

/-- Submodels containing a suitable parameter reflect the extensions of a condition with a given
stem into a set belonging to the submodel. -/
theorem ev_into : Ev V (fun N ↦ ∀ E ∈ N, E ∈ powersetIn V (fmPoset V).P → ∀ p t, cd p ∈ N →
    (∃ d, RealP V d ∧ Into V E p t d) → ∃ d, cd d ∈ N ∧ Into V E p t d) := by
  refine ev_pick (powersetIn_mem (fmPoset V).P_mem) ?_
  have hle := definable_le (fmPoset V)
  have h1 : DefTerm V (fun ρ ↦ cd (dp (ρ 4))) := .cd (.dp (.var 4))
  have h2 : DefinablePred V (fun ρ ↦ Cond (dp (ρ 3)) (de (Finset ℕ) (ρ 2)) ∧
    Below' (dp (ρ 3)) (dp (ρ 1))) := by pdef
  unfold Into
  exact .and (by zfdef [hle, h1]) h2

/-- The forcing with big families is proper. -/
theorem fmPoset_isProper : IsProperIn V (fmPoset V) := by
  obtain ⟨c, hc, h⟩ := (ev_closed (V := V)).and ev_into
  refine isProperIn_of_param hc fun θ N hm hPN hlN hcN x hx hxN ↦ ?_
  obtain ⟨hcl, hinto⟩ := h θ N hm hcN
  have hNV := hm.elem.1
  have hP := (fmPoset V).P_mem
  have hle := definable_le (fmPoset V)
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hx
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hNV omega_mem hxN hm.elem.2.1
  -- the dense sets of the submodel, and all conditions in place of the other members
  let Dense (E : ZFSet.{u}) : Prop := E ⊆ (fmPoset V).P ∧ ∀ x ∈ (fmPoset V).P, ∃ y ∈ E,
    (fmPoset V).Le y x
  let D (j : ℕ) (d : Pre) : Prop := ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ E ∈ N,
    de ℕ n + 1 = j → ZFSet.pair n E ∈ e → Dense E → ∃ x ∈ E, (fmPoset V).Le (cd d) x
  have hD : DefNP V D := by
    have h1 : DefTerm V (fun ρ ↦ cd (dp (ρ 4))) := .cd (.dp (.var 4))
    have h2 : DefinablePred V (fun ρ ↦ de ℕ (ρ 1) + 1 = de ℕ (ρ 2)) := by rdef
    unfold DefNP
    zfdef [hle, h1, h2]
  -- each set is given by one member of the submodel
  have huniq (j : ℕ) : ∃ E ∈ N, Dense E ∧ ∀ d o, RealP V d → Cond d o → (D j d ↔ ∃ x ∈ E,
      (fmPoset V).Le (cd d) x) := by
    by_cases h : ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ∃ E ∈ N, de ℕ n + 1 = j ∧
        ZFSet.pair n E ∈ e ∧ Dense E
    · obtain ⟨n, hn, E, hE, hnj, hnE, hEd⟩ := h
      refine ⟨E, hE, hEd, fun d o _ _ ↦ ⟨fun h ↦ h n hn E hE hnj hnE hEd, ?_⟩⟩
      intro h n' hn' E' hE' hj' hnE' _
      have hnn : n' = n := by
        rw [← en_de (α := ℕ) hn, ← en_de (α := ℕ) hn', show de ℕ n' = de ℕ n by omega]
      subst hnn
      rwa [(isFunction_of_isFunc hen.1).2 _ _ _ hnE' hnE]
    · push Not at h
      refine ⟨_, hPN, ⟨fun _ h ↦ h, fun x hx ↦ ⟨x, hx, .refl hx⟩⟩, fun d o hd ho ↦
        ⟨fun _ ↦ ⟨_, cd_mem_P hd ho, .refl (cd_mem_P hd ho)⟩, fun _ n hn E hE h1 h2 h3 ↦
          (h n hn E hE h1 h2 h3).elim⟩⟩
  have href : Reflects V N D D := fun j t p' hp' ⟨d, hd, hDd, hdt, hle'⟩ ↦ by
    obtain ⟨E, hE, hEd, hi⟩ := huniq j
    obtain ⟨d', hd', h1, h2, h3⟩ := hinto E hE ((mem_powersetIn hP).mpr ⟨hm.trans hE, hEd.1⟩) p' t
      hp' ⟨d, hd, (hi d t hd hdt).mp hDd, hdt, hle'⟩
    exact ⟨d', hd', (hi d' t (hcl.real hd') h2).mpr h1, h2, h3⟩
  obtain ⟨q, hq, hqo, hqp, hqs⟩ := hcl.skeleton hD hD href (fun j d t hd hDd hdt ↦ by
      obtain ⟨E, hE, hEd, hi⟩ := huniq j
      obtain ⟨x, hx, hle'⟩ := (hi d t hd hdt).mp hDd
      exact (hi _ t (hd.above t) (hdt.above hdt.stem)).mpr ⟨x, hx,
        (cd_le (hd.above t) hd (hdt.above hdt.stem) hdt (above_le t d)).trans hle'⟩) hxN hpo
    fun q s j hq hqs _ ↦ by
      obtain ⟨E, hE, hEd, hi⟩ := huniq j
      obtain ⟨y, hy, hyq⟩ := hEd.2 _ (cd_mem_P hq hqs)
      obtain ⟨d, t, -, hd, -, hdt, -, rfl, hdq⟩ := le_cd_iff.mp hyq
      exact ⟨d, t, hd, (hi d t hd hdt).mpr ⟨_, hy, .refl hyq.mem_left⟩, hdt, hdq⟩
  refine ⟨_, cd_mem_P hq hqo, cd_le hq hp hqo hpo hqp, cd_mem_P hq hqo, fun E hE hEP hEd x hx ↦ ?_⟩
  obtain ⟨r, u, -, hr, -, hru, -, rfl, hrq⟩ := le_cd_iff.mp hx
  obtain ⟨n, hn, hnE⟩ := hen.2 E hE
  obtain ⟨t, ht, s, hs, hso, hst, d, hd, hDd, hds, -, hle'⟩ :=
    exists_compat hqs hqo hru hrq (Nat.succ_pos (de ℕ n))
  obtain ⟨y, hy, hdy⟩ := hDd n hn E hE rfl hnE ⟨hEP, fun x hx ↦ hEd x hx⟩
  obtain ⟨y, hyN, hy'⟩ := hm.pick (hm.section_mem hE hlN hd) ⟨y, ZFSet.mem_sep.mpr ⟨hy, hdy⟩⟩
  obtain ⟨hy, hdy⟩ := ZFSet.mem_sep.mp hy'
  refine ⟨y, ZFSet.mem_inter.mpr ⟨hy, hyN⟩, _, cd_mem_P (hr.above t) (hru.above ht),
    cd_le (hr.above t) hr (hru.above ht) hru (above_le t r), ?_⟩
  exact (cd_le (hr.above t) (hcl.real hd) (hru.above ht) hds hle').trans hdy

end TopologyByExample.Forcing.FilterMiller
