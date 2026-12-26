/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.OstaszewskiFull.Basic
import TopologyByExample.Forcing.HechlerIteration.Ground
import TopologyByExample.Forcing.Layer008
import TopologyByExample.Forcing.PartitionForcing.Width

/-!
# A criterion for keeping systems with hits

A table lists the finite sets which conditions of a poset put into a family of the extension. All
members belong to a set of the ground model, which is narrow if the family is narrow. If each such
table can be settled below each condition which forces the family to be unbounded, then a system of
neighbourhoods has hits of the same width in the extension. In particular this holds for full
systems.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PartitionForcing

section Table

variable {w : ℕ∞} {V : Set ZFSet.{u}} [TransitiveModel V] {T A : ZFSet.{u}}

/-- The table `D` consists of pairs of a condition and a member of `A`, and it is closed under
strengthening the condition. -/
structure IsFamily (Q : ForcingPoset V) (A D : ZFSet.{u}) : Prop where
  mem : D ∈ V
  sub : D ⊆ ZFSet.prod Q.P A
  down : ∀ {s t F}, ZFSet.pair s F ∈ D → Q.Le t s → ZFSet.pair t F ∈ D

/-- Every condition below `p` has extensions which put a member missing any given finitely many
sets of the system into the family. -/
@[expose] def LateFam (T : ZFSet.{u}) (Q : ForcingPoset V) (A D p : ZFSet.{u}) : Prop :=
  ∀ r ∈ Q.P, Q.Le r p → ∀ c ∈ codes V, ∃ s ∈ Q.P, Q.Le s r ∧
    ∃ F ∈ A, Miss V T c F ∧ ZFSet.pair s F ∈ D

theorem LateFam.mono {Q : ForcingPoset V} {D p q : ZFSet.{u}} (h : LateFam T Q A D p)
    (hq : Q.Le q p) : LateFam T Q A D q := fun r hr hrq ↦ h r hr (hrq.trans hq)

/-- Below `q` the points after `β` are limits of the family named by `D`. -/
@[expose] def SettledFam (T : ZFSet.{u}) (Q : ForcingPoset V) (A D q β : ZFSet.{u}) : Prop :=
  ∀ a ∈ aleph1In V, β ∈ a → ∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ Q.P, Q.Le r q →
    ∃ s ∈ Q.P, Q.Le s r ∧ ∃ F ∈ A, Near T a n F ∧ ZFSet.pair s F ∈ D

/-- A narrow family of the model `N` is contained in a narrow family of the smaller model. -/
theorem exists_narrow_ground {N : Set ZFSet.{u}} [TransitiveModel N]
    (h1 : aleph1In N = aleph1In V) {Y : ZFSet.{u}} (hYs : Y ⊆ finSets N) (hY : Narrow w N Y) :
    ∃ A ∈ V, A ⊆ finSets V ∧ Narrow w V A ∧ Y ⊆ A := by
  rw [finSets_congr h1] at hYs
  rcases (narrow_congr h1).mp hY with ⟨hw, β, hβ, h⟩ | ⟨k, hkw, h⟩
  · have hβV := trans aleph1In_mem hβ
    exact ⟨ZFSet.sep (fun F ↦ F ⊆ β) (finSets V), sep_mem_of_definable (by zfdef) finSets_mem,
      ZFSet.sep_subset, .inl ⟨hw, β, hβ, fun F hF ↦ (ZFSet.mem_sep.mp hF).2⟩,
      fun F hF ↦ ZFSet.mem_sep.mpr ⟨hYs hF, h F hF⟩⟩
  · have hk : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
    have hi {F : ZFSet.{u}} (hF : F ∈ V) :
        HasInjectionIn V F (zfNat k) ↔ {x | x ∈ F}.encard ≤ k := by
      rw [hasInjectionIn_iff_size hF hk (size_zfNat k ▸ ENat.natCast_ne_top k), size_zfNat, size]
    refine ⟨ZFSet.sep (fun F ↦ HasInjectionIn V F (zfNat k)) (finSets V),
      sep_mem_of_definable (by unfold HasInjectionIn IsInjection; zfdef) finSets_mem,
      ZFSet.sep_subset, .inr ⟨k, hkw, fun F hF ↦ ?_⟩, fun F hF ↦ ZFSet.mem_sep.mpr ⟨hYs hF, ?_⟩⟩
    · obtain ⟨hF, h⟩ := ZFSet.mem_sep.mp hF
      exact (hi (trans finSets_mem hF)).mp h
    · exact (hi (trans finSets_mem (hYs hF))).mpr (h F hF)

end Table

variable {w : ℕ∞} {M : CTM.{u}} {T A : ZFSet.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- Every subset of a set of the ground model in the extension is given by a table. -/
theorem exists_isFamily (hA : A ∈ M.carrier) (hG : IsGeneric P G) {Y : ZFSet.{u}}
    (hY : Y ∈ (M.extend P hG).carrier) (hYs : Y ⊆ A) :
    ∃ D, IsFamily P A D ∧ ∀ v, v ∈ Y ↔ ∃ p ∈ G, ZFSet.pair p v ∈ D := by
  obtain ⟨σ, hσ, hn, rfl⟩ := hY
  have hf : Definable2 M.carrier fun p v ↦ ForcesMem P p (check P.one v) σ := by
    have hf := ((definable3_forcesMem P).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hσ
    refine (DefinablePred.ex (((definable2_check P.one_mem).reindex
      (fun | 0 => 2 | _ => 0)).and (hf.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ ↦ ?_
    change (∃ c ∈ M.carrier, c = check P.one (ρ 1) ∧ ForcesMem P (ρ 0) c σ) ↔ _
    exact ⟨fun ⟨_, _, rfl, hf⟩ ↦ hf, fun h ↦ ⟨_, check_mem P.one_mem (hρ 1), rfl, h⟩⟩
  have hi {p v : ZFSet.{u}} : ZFSet.pair p v ∈
      ZFSet.pairSep (fun p v ↦ ForcesMem P p (check P.one v) σ) P.P (A) ↔
        p ∈ P.P ∧ v ∈ A ∧ ForcesMem P p (check P.one v) σ := by
    constructor
    · intro h
      obtain ⟨_, hp, _, hv, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hp, hv, h⟩
    · exact fun ⟨hp, hv, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hp, _, hv, rfl, h⟩
  refine ⟨_, ⟨pairSep_mem hf P.P_mem hA, fun z hz ↦ ?_, fun {s t v} h hts ↦ ?_⟩, fun v ↦ ?_⟩
  · obtain ⟨p, hp, v, hv, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hv⟩
  · obtain ⟨-, hv, h⟩ := hi.mp h
    exact hi.mpr ⟨hts.mem_left, hv, h.mono hts⟩
  · have ht {v : ZFSet.{u}} (hv : v ∈ A) := truth_mem hG
      (check_mem P.one_mem (trans hA hv)) hσ (isName_check P.one_mem_P v) hn
    simp only [val_check hG.one_mem] at ht
    constructor
    · intro h
      obtain ⟨p, hp, hf⟩ := (ht (hYs h)).mp h
      exact ⟨p, hp, hi.mpr ⟨hG.subset hp, hYs h, hf⟩⟩
    · rintro ⟨p, hp, h⟩
      obtain ⟨-, hv, h⟩ := hi.mp h
      exact (ht hv).mpr ⟨p, hp, h⟩

/-- If a table gives an unbounded family, then some condition of the generic filter forces this. -/
theorem exists_lateFam {D : ZFSet.{u}} (hT : T ∈ M.carrier) (hA : A ∈ M.carrier)
    (hD : IsFamily P A D) (hG : IsGeneric P G)
    (h : ∀ c ∈ codes M.carrier, ∃ p ∈ G, ∃ F ∈ A, Miss M.carrier T c F ∧ ZFSet.pair p F ∈ D) :
    ∃ p ∈ G, LateFam T P A D p := by
  have hC := codes_mem (N := M.carrier)
  have hDm := hD.mem
  have hP := P.P_mem
  have hle := definable_le P
  have hm := definable_miss hT
  obtain ⟨p, hp, h' | h', -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun p ↦ (∃ c ∈ codes M.carrier, ∀ s ∈ P.P, P.Le s p → ∀ F ∈ A, Miss M.carrier T c F →
      ZFSet.pair s F ∉ D) ∨ LateFam T P A D p) (by unfold LateFam; zfdef [hle, hm]) fun q hq _ ↦ by
        by_cases hl : LateFam T P A D q
        · exact ⟨q, hq, .refl hq, .inr hl⟩
        · unfold LateFam at hl
          push Not at hl
          obtain ⟨r, hr, hrq, c, hc, h⟩ := hl
          exact ⟨r, hr, hrq, .inl ⟨c, hc, h⟩⟩
  · obtain ⟨c, hc, h'⟩ := h'
    obtain ⟨r, hr, F, hF, hcF, hrF⟩ := h c hc
    obtain ⟨s, hs, hsp, hsr⟩ := hG.directed hp hr
    exact (h' s (hG.subset hs) hsp F hF hcF (hD.down hrF hsr)).elim
  · exact ⟨p, hp, h'⟩

/-- If below each condition which forces a family of members of `A` to be unbounded the family can
be settled, then each unbounded family of members of `A` in the extension has limits. -/
theorem hasLimits_extend (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) (hT : T ∈ M.carrier)
    (hA : A ∈ M.carrier) (h : ∀ D, IsFamily P A D → ∀ p ∈ P.P, LateFam T P A D p →
      ∃ q, P.Le q p ∧ ∃ β ∈ aleph1In M.carrier, SettledFam T P A D q β) {Y : ZFSet.{u}}
    (hY : Y ∈ (M.extend P hG).carrier) (hYA : Y ⊆ A) (hYu : Unbdd (M.extend P hG).carrier T Y) :
    HasLimits (M.extend P hG).carrier T Y := by
  rw [unbdd_congr h1] at hYu
  rw [hasLimits_congr h1]
  obtain ⟨D, hD, hDY⟩ := exists_isFamily hA hG hY hYA
  obtain ⟨p, hp, hl⟩ := exists_lateFam hT hA hD hG fun c hc ↦ by
    obtain ⟨F, hF, hcF⟩ := hYu c hc
    obtain ⟨p, hp, h⟩ := (hDY F).mp hF
    exact ⟨p, hp, F, hYA hF, hcF, h⟩
  have h2 := aleph1In_mem (M := M.carrier)
  have hDm := hD.mem
  have hP := P.P_mem
  have hle := definable_le P
  have hnb := definable_near hT
  obtain ⟨q, hq, ⟨β, hβ, hs⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ β ∈ aleph1In M.carrier, SettledFam T P A D q β)
    (by unfold SettledFam; zfdef [hle, hnb]) fun r hr hrp ↦ by
      obtain ⟨q, hq, β, hβ, h⟩ := h D hD r hr (hl.mono hrp)
      exact ⟨q, hq.mem_left, hq, β, hβ, h⟩
  refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
  have haM := trans h2 ha
  have hnM : n ∈ M.carrier := trans omega_mem hn
  obtain ⟨s, hs, ⟨F, -, hF, hsF⟩, -⟩ := hG.meets_definable_denseBelow hq
    (Q := fun s ↦ ∃ F ∈ A, Near T a n F ∧ ZFSet.pair s F ∈ D)
    (by zfdef [hnb]) fun r hr hrq ↦ hs a ha hβa n hn r hr hrq
  exact ⟨F, (hDY F).mpr ⟨s, hs, hsF⟩, hF⟩

/-- **Criterion.** If below each condition which forces a family of members of a narrow set to be
unbounded the family can be settled, then the system has hits of the same width in the
extension. -/
theorem isHitIn_extend (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) (hT : T ∈ M.carrier)
    (h : ∀ A ∈ M.carrier, A ⊆ finSets M.carrier → Narrow w M.carrier A → ∀ D, IsFamily P A D →
      ∀ p ∈ P.P, LateFam T P A D p →
        ∃ q, P.Le q p ∧ ∃ β ∈ aleph1In M.carrier, SettledFam T P A D q β) :
    IsHitIn w (M.extend P hG).carrier T := by
  intro Y hY hYs hYm hYu
  obtain ⟨A, hA, hAs, hAm, hYA⟩ := exists_narrow_ground h1 hYs hYm
  exact hasLimits_extend hG h1 hT hA (h A hA hAs hAm) hY hYA hYu

/-- The criterion for full systems. -/
theorem isFullIn_extend (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) (hT : T ∈ M.carrier)
    (h : ∀ A ∈ M.carrier, A ⊆ finSets M.carrier → Small M.carrier A → ∀ D, IsFamily P A D →
      ∀ p ∈ P.P, LateFam T P A D p →
        ∃ q, P.Le q p ∧ ∃ β ∈ aleph1In M.carrier, SettledFam T P A D q β) :
    IsFullIn (M.extend P hG).carrier T :=
  isHitIn_top.mp (isHitIn_extend hG h1 hT fun A hA hAs hAm ↦ h A hA hAs (narrow_top.mp hAm))

end TopologyByExample.Forcing.SubOstaszewski
