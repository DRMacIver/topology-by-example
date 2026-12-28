/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.SubOstaszewski.Internal

/-!
# Dense systems of neighbourhoods in generic extensions

A name for an uncountable set of countable ordinals is given by a table of pairs `(s, v)`, where the
condition `s` puts `v` into the set. A dense system of neighbourhoods is dense in the extension if
for each such table there are a condition below a given one and a countable ordinal `β` such that
densely many extensions put an element of a given neighbourhood of a given point after `β` into
the set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel

section Table

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : ZFSet.{u}}

/-- The relation `Nb` is definable. -/
theorem definable_nb (hT : T ∈ V) : Definable3 V (Nb T) :=
  ((delta0_nb 3 0 1 2).toDefinable3 (M := V) [T] (by simp [hT])).of_iff fun _ _ ↦ Iff.rfl

/-- The table `D` consists of pairs of a condition and a countable ordinal, and it is closed under
strengthening the condition. -/
structure IsTable (Q : ForcingPoset V) (D : ZFSet.{u}) : Prop where
  mem : D ∈ V
  sub : D ⊆ ZFSet.prod Q.P (aleph1In V)
  down : ∀ {s t v}, ZFSet.pair s v ∈ D → Q.Le t s → ZFSet.pair t v ∈ D

/-- Every condition below `p` has extensions which put arbitrarily late points into the set. -/
@[expose] def Late (Q : ForcingPoset V) (D p : ZFSet.{u}) : Prop :=
  ∀ r ∈ Q.P, Q.Le r p → ∀ η ∈ aleph1In V, ∃ s ∈ Q.P, Q.Le s r ∧
    ∃ v ∈ aleph1In V, η ∈ v ∧ ZFSet.pair s v ∈ D

theorem Late.mono {Q : ForcingPoset V} {D p q : ZFSet.{u}} (h : Late Q D p) (hq : Q.Le q p) :
    Late Q D q := fun r hr hrq ↦ h r hr (hrq.trans hq)

/-- Below `q` the neighbourhoods of the points after `β` meet the set named by `D`. -/
@[expose] def Settled (T : ZFSet.{u}) (Q : ForcingPoset V) (D q β : ZFSet.{u}) : Prop :=
  ∀ a ∈ aleph1In V, β ∈ a → ∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ Q.P, Q.Le r q →
    ∃ s ∈ Q.P, Q.Le s r ∧ ∃ b ∈ aleph1In V, Nb T a n b ∧ ZFSet.pair s b ∈ D

end Table

variable {M : CTM.{u}} {T : ZFSet.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- Every set of countable ordinals in the extension is given by a table. -/
theorem exists_isTable (hG : IsGeneric P G) {Y : ZFSet.{u}} (hY : Y ∈ (M.extend P hG).carrier)
    (hYs : Y ⊆ aleph1In M.carrier) :
    ∃ D, IsTable P D ∧ ∀ v, v ∈ Y ↔ ∃ p ∈ G, ZFSet.pair p v ∈ D := by
  obtain ⟨σ, hσ, hn, rfl⟩ := hY
  have h1 := aleph1In_mem (M := M.carrier)
  have hf : Definable2 M.carrier fun p v ↦ ForcesMem P p (check P.one v) σ := by
    have hf := ((definable3_forcesMem P).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hσ
    refine (DefinablePred.ex (((definable2_check P.one_mem).reindex
      (fun | 0 => 2 | _ => 0)).and (hf.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ ↦ ?_
    change (∃ c ∈ M.carrier, c = check P.one (ρ 1) ∧ ForcesMem P (ρ 0) c σ) ↔ _
    exact ⟨fun ⟨_, _, rfl, hf⟩ ↦ hf, fun h ↦ ⟨_, check_mem P.one_mem (hρ 1), rfl, h⟩⟩
  have hi {p v : ZFSet.{u}} : ZFSet.pair p v ∈
      ZFSet.pairSep (fun p v ↦ ForcesMem P p (check P.one v) σ) P.P (aleph1In M.carrier) ↔
        p ∈ P.P ∧ v ∈ aleph1In M.carrier ∧ ForcesMem P p (check P.one v) σ := by
    constructor
    · intro h
      obtain ⟨_, hp, _, hv, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hp, hv, h⟩
    · exact fun ⟨hp, hv, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hp, _, hv, rfl, h⟩
  refine ⟨_, ⟨pairSep_mem hf P.P_mem h1, fun z hz ↦ ?_, fun {s t v} h hts ↦ ?_⟩, fun v ↦ ?_⟩
  · obtain ⟨p, hp, v, hv, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hv⟩
  · obtain ⟨-, hv, h⟩ := hi.mp h
    exact hi.mpr ⟨hts.mem_left, hv, h.mono hts⟩
  · have ht {v : ZFSet.{u}} (hv : v ∈ aleph1In M.carrier) := truth_mem hG
      (check_mem P.one_mem (trans h1 hv)) hσ (isName_check P.one_mem_P v) hn
    simp only [val_check hG.one_mem] at ht
    constructor
    · intro h
      obtain ⟨p, hp, hf⟩ := (ht (hYs h)).mp h
      exact ⟨p, hp, hi.mpr ⟨hG.subset hp, hYs h, hf⟩⟩
    · rintro ⟨p, hp, h⟩
      obtain ⟨-, hv, h⟩ := hi.mp h
      exact (ht hv).mpr ⟨p, hp, h⟩

/-- If a table gives an unbounded set, then some condition of the generic filter forces this. -/
theorem exists_late {D : ZFSet.{u}} (hD : IsTable P D) (hG : IsGeneric P G)
    (h : ∀ η ∈ aleph1In M.carrier, ∃ p ∈ G, ∃ v ∈ aleph1In M.carrier, η ∈ v ∧
      ZFSet.pair p v ∈ D) : ∃ p ∈ G, Late P D p := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hDm := hD.mem
  have hP := P.P_mem
  have hle := definable_le P
  obtain ⟨p, hp, h' | h', -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun p ↦ (∃ η ∈ aleph1In M.carrier, ∀ s ∈ P.P, P.Le s p → ∀ v ∈ aleph1In M.carrier,
      η ∈ v → ZFSet.pair s v ∉ D) ∨ Late P D p) (by unfold Late; zfdef [hle]) fun q hq _ ↦ by
        by_cases hl : Late P D q
        · exact ⟨q, hq, .refl hq, .inr hl⟩
        · unfold Late at hl
          push Not at hl
          obtain ⟨r, hr, hrq, η, hη, h⟩ := hl
          exact ⟨r, hr, hrq, .inl ⟨η, hη, h⟩⟩
  · obtain ⟨η, hη, h'⟩ := h'
    obtain ⟨r, hr, v, hv, hηv, hrv⟩ := h η hη
    obtain ⟨s, hs, hsp, hsr⟩ := hG.directed hp hr
    exact (h' s (hG.subset hs) hsp v hv hηv (hD.down hrv hsr)).elim
  · exact ⟨p, hp, h'⟩

/-- **Criterion.** If below each condition which forces a set to be uncountable the set can be
settled, then the system is dense in the extension. -/
theorem isDenseIn_extend (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) (hT : T ∈ M.carrier)
    (h : ∀ D, IsTable P D → ∀ p ∈ P.P, Late P D p →
      ∃ q, P.Le q p ∧ ∃ β ∈ aleph1In M.carrier, Settled T P D q β) :
    IsDenseIn (M.extend P hG).carrier T := by
  intro Y hY hYs hYc
  have hu := unbounded_of_uncountable_aleph1 hY hYs hYc
  rw [h1] at hYs hu ⊢
  obtain ⟨D, hD, hDY⟩ := exists_isTable hG hY hYs
  obtain ⟨p, hp, hl⟩ := exists_late hD hG fun η hη ↦ by
    obtain ⟨v, hv, hηv⟩ := hu η hη
    obtain ⟨p, hp, h⟩ := (hDY v).mp hv
    exact ⟨p, hp, v, hYs hv, hηv, h⟩
  have h2 := aleph1In_mem (M := M.carrier)
  have hDm := hD.mem
  have hP := P.P_mem
  have hle := definable_le P
  have hnb := definable_nb hT
  obtain ⟨q, hq, ⟨β, hβ, hs⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ β ∈ aleph1In M.carrier, Settled T P D q β)
    (by unfold Settled; zfdef [hle, hnb]) fun r hr hrp ↦ by
      obtain ⟨q, hq, β, hβ, h⟩ := h D hD r hr (hl.mono hrp)
      exact ⟨q, hq.mem_left, hq, β, hβ, h⟩
  refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
  have haM := trans h2 ha
  have hnM : n ∈ M.carrier := trans omega_mem hn
  obtain ⟨s, hs, ⟨b, -, hab, hsb⟩, -⟩ := hG.meets_definable_denseBelow hq
    (Q := fun s ↦ ∃ b ∈ aleph1In M.carrier, Nb T a n b ∧ ZFSet.pair s b ∈ D)
    (by zfdef [hnb]) fun r hr hrq ↦ hs a ha hβa n hn r hr hrq
  exact ⟨b, (hDY b).mpr ⟨s, hs, hsb⟩, hab⟩

end TopologyByExample.Forcing.SubOstaszewski
