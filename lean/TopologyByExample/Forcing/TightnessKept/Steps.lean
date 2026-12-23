/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Traces
public import TopologyByExample.Forcing.TightnessKept.Internal
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinFree.Preserve
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Inseparable sequences at successor stages

Let `Y` be an inseparable sequence of sets of natural numbers in the extension by a stage of a
finite support iteration. It stays inseparable in the extension by the next stage in each of the
following cases.

* The iterand is *locally compatible*: there are countably many sets of conditions such that each
  condition below `η` is compatible with all members of one of the sets which contain `η`. For each
  of these sets consider the numbers which some member of the set forces into the new set `W`.
  If the generic filter forces that `W` almost contains one late member of the sequence and is
  almost disjoint from another, then one of these countably many old sets almost contains the first
  and meets the second in an infinite set. It contradicts that a condition forces the opposite.
* The iterand is ccc and has countable traces. Then countably many old sets which contain `W`
  separate `W` from each old set disjoint from it, and one can replace `W` by one of them.
* The iterand adds no new set of natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The sections of `V` at the members of `I` are sets of conditions of the relation `R` on `W` such
that every condition below `η` is compatible with all members of some section containing `η`. -/
@[expose] def LocallyCompatible (W R I V : ZFSet.{u}) : Prop :=
  ∀ ζ ∈ W, ∀ η ∈ W, ZFSet.pair ζ η ∈ R → ∃ i ∈ I, ZFSet.pair η i ∈ V ∧
    ∀ ξ ∈ W, ZFSet.pair ξ i ∈ V → ∃ ρ ∈ W, ZFSet.pair ρ ζ ∈ R ∧ ZFSet.pair ρ ξ ∈ R

/-- The bounds in the definition of an inseparable sequence can be chosen uniformly for countably
many sets, the sections of `T`. -/
theorem Inseparable.uniform {N : Set ZFSet.{u}} [TransitiveModel N] {Y I T : ZFSet.{u}}
    (h : Inseparable N (aleph1In N) Y) (hY : Y ∈ N) (hI : I ∈ N) (hc : IsCountableIn N I)
    (hT : T ∈ N) : ∃ γ ∈ aleph1In N, ∀ i ∈ I,
      (∀ α ∈ aleph1In N, (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → ZFSet.pair α n ∈ Y →
        ZFSet.pair i n ∈ T) → α ∈ γ) ∨
      ∀ α ∈ aleph1In N, (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → ZFSet.pair α n ∈ Y →
        ZFSet.pair i n ∉ T) → α ∈ γ := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hO : aleph1In N ∈ N := aleph1In_mem
  obtain ⟨γ, hγ, hb⟩ := exists_countable_bound (N := N) hI hc (R := fun i γ ↦
      (∀ α ∈ aleph1In N, (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → ZFSet.pair α n ∈ Y →
        ZFSet.pair i n ∈ T) → α ∈ γ) ∨
      ∀ α ∈ aleph1In N, (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → ZFSet.pair α n ∈ Y →
        ZFSet.pair i n ∉ T) → α ∈ γ) (by zfdef) fun i hi ↦ by
    have hiN := trans hI hi
    let S := ZFSet.sep (fun n ↦ ZFSet.pair i n ∈ T) ZFSet.omega
    have hS : S ∈ N := sep_mem_of_definable (by zfdef) hω
    have hm {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : n ∈ S ↔ ZFSet.pair i n ∈ T :=
      ZFSet.mem_sep.trans (and_iff_right hn)
    rcases h S hS with ⟨β, hβ, h⟩ | ⟨β, hβ, h⟩
    · exact ⟨β, hβ, .inl fun α hα ⟨k, hk, hin⟩ ↦
        h α hα ⟨k, hk, fun n hn hkn hY ↦ (hm hn).mpr (hin n hn hkn hY)⟩⟩
    · exact ⟨β, hβ, .inr fun α hα ⟨k, hk, hout⟩ ↦
        h α hα ⟨k, hk, fun n hn hkn hY hS ↦ hout n hn hkn hY ((hm hn).mp hS)⟩⟩
  have hs {β α : ZFSet.{u}} (hβ : β ∈ γ) (h : α ∈ β) : α ∈ γ :=
    (isOrdinal_aleph1In.mem hγ).isTransitive _ hβ h
  refine ⟨γ, hγ, fun i hi ↦ ?_⟩
  obtain ⟨β, hβ, h⟩ := hb i hi
  exact h.imp (fun h α hα h' ↦ hs hβ (h α hα h')) fun h α hα h' ↦ hs hβ (h α hα h')

/-- An extension without new sets of natural numbers keeps inseparable sequences. -/
theorem Inseparable.of_no_new {N N' : Set ZFSet.{u}} [TransitiveModel N'] {O Y : ZFSet.{u}}
    (h : Inseparable N O Y) (hn : ∀ C ∈ N', C ⊆ ZFSet.omega → C ∈ N) : Inseparable N' O Y := by
  intro W hW
  let S := ZFSet.sep (· ∈ W) ZFSet.omega
  have hS : S ∈ N := hn _ (sep_mem_of_definable (by zfdef) omega_mem) ZFSet.sep_subset
  have hm {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : n ∈ S ↔ n ∈ W :=
    ZFSet.mem_sep.trans (and_iff_right hn)
  exact (h S hS).imp
    (fun ⟨β, hβ, h⟩ ↦ ⟨β, hβ, fun α hα ⟨k, hk, hin⟩ ↦
      h α hα ⟨k, hk, fun n hn hkn hY ↦ (hm hn).mpr (hin n hn hkn hY)⟩⟩)
    fun ⟨β, hβ, h⟩ ↦ ⟨β, hβ, fun α hα ⟨k, hk, hout⟩ ↦
      h α hα ⟨k, hk, fun n hn hkn hY hS ↦ hout n hn hkn hY ((hm hn).mp hS)⟩⟩

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Two conditions in the generic filter have a common lower bound there, with last coordinates. -/
private theorem exists_top_lower (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) {p q : ZFSet.{u}} (hp : p ∈ G)
    (hq : q ∈ G) (hpd : β ∈ dom p) (hqd : β ∈ dom q) :
    ∃ r ∈ G, β ∈ dom r ∧ apply r β ∈ aleph1In M.carrier ∧
      ZFSet.pair (apply r β) (apply p β) ∈ B.rel hβ (B.res G β) ∧
      ZFSet.pair (apply r β) (apply q β) ∈ B.rel hβ (B.res G β) := by
  have hi := B.index_succ hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  obtain ⟨u, hu, hup, huq⟩ := hG.directed hp hq
  obtain ⟨r, hr, hrd, hru⟩ := exists_top hβ hG hu
  have hrK := restrict_mem_res hi (B.index_lt hβ) hs hG hr
  exact ⟨r, hr, hrd, (dom_apply hi (hG.subset hr) hrd).1,
    rel_of_le hβ hgood hK ((B.poset hi).le_trans hru hup) hpd hrK,
    rel_of_le hβ hgood hK ((B.poset hi).le_trans hru huq) hqd hrK⟩

/-- **Locally compatible iterands** keep inseparable sequences. -/
theorem inseparable_succ_local (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) {I V Y : ZFSet.{u}}
    (hI : I ∈ (M.extend _ hK).carrier) (hIc : IsCountableIn (M.extend _ hK).carrier I)
    (hV : V ∈ (M.extend _ hK).carrier)
    (hL : LocallyCompatible (aleph1In M.carrier) (B.rel hβ (B.res G β)) I V)
    (hY : Y ∈ (M.extend _ hK).carrier)
    (h : Inseparable (M.extend _ hK).carrier (aleph1In M.carrier) Y) :
    Inseparable (M.extend _ hG).carrier (aleph1In M.carrier) Y := by
  intro C hC
  let N := (M.extend _ hK).carrier
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hO : aleph1In M.carrier ∈ N := hMN aleph1In_mem
  have h1 : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func β hil) hK
  let R := B.rel hβ (B.res G β)
  have hR : R ∈ N :=
    fsEvalRel_mem_ext hMN (name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨hrefl, -, htr⟩ := (fsIter_isPreorder_iff M B.mem B.func hil (name_mem hβ)).mp hgood.1 _ hK
  have htr' {a b c : ZFSet.{u}} (hab : ZFSet.pair a b ∈ R) (hbc : ZFSet.pair b c ∈ R) :
      ZFSet.pair a c ∈ R := htr _ _ _ hab hbc
  obtain ⟨T, hT, hTd, hTC⟩ := exists_succ_table hβ hgood hG hK omega_mem hC
  replace hT : T ∈ N := hT
  replace hI : I ∈ N := hI
  replace hV : V ∈ N := hV
  replace hY : Y ∈ N := hY
  -- the condition `ζ` forces that `n` belongs to `C`
  let F (ζ n : ZFSet.{u}) : Prop := ∀ ρ ∈ aleph1In M.carrier, ZFSet.pair ρ ζ ∈ R →
    ∃ σ ∈ aleph1In M.carrier, ZFSet.pair σ ρ ∈ R ∧ ZFSet.pair σ n ∈ T
  let U := ZFSet.pairSep (fun i n ↦ ∃ ζ ∈ aleph1In M.carrier, ZFSet.pair ζ i ∈ V ∧ F ζ n) I
    ZFSet.omega
  have hU : U ∈ N := pairSep_mem (by unfold F; zfdef) hI hω
  have hUm {i n : ZFSet.{u}} (hi : i ∈ I) (hn : n ∈ ZFSet.omega) : ZFSet.pair i n ∈ U ↔
      ∃ ζ ∈ aleph1In M.carrier, ZFSet.pair ζ i ∈ V ∧ F ζ n := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, _, b, _, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h, fun h ↦ ⟨i, hi, n, hn, rfl, h⟩⟩
  obtain ⟨γ, hγ, hu⟩ := (h1.symm ▸ h : Inseparable N (aleph1In N) Y).uniform hY hI hIc hU
  rw [h1] at hγ hu
  by_contra! hno
  obtain ⟨⟨α, hα, ⟨k, hk, hin⟩, hαγ⟩, α', hα', ⟨k', hk', hout⟩, hαγ'⟩ := And.imp
    (fun h ↦ h γ hγ) (fun h ↦ h γ hγ) hno
  have hαN := trans hO hα
  have hαN' := trans hO hα'
  have hkN := trans hω hk
  have hkN' := trans hω hk'
  -- a condition which puts the first set into `C`
  obtain ⟨p, hpG, hpd, hpD⟩ := exists_top_mem hβ hG hK
    (D := ZFSet.sep (fun θ ↦ (∀ n ∈ ZFSet.omega, k ∈ n → ZFSet.pair α n ∈ Y → F θ n) ∨
      ∃ n ∈ ZFSet.omega, k ∈ n ∧ ZFSet.pair α n ∈ Y ∧ ∀ σ ∈ aleph1In M.carrier,
        ZFSet.pair σ θ ∈ R → ZFSet.pair σ n ∉ T) (aleph1In M.carrier))
    (sep_mem_of_definable (by unfold F; zfdef) hO) fun ζ hζ ↦ by
      by_cases hF : ∀ n ∈ ZFSet.omega, k ∈ n → ZFSet.pair α n ∈ Y → F ζ n
      · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inl hF⟩, hζ, hrefl ζ hζ⟩
      · simp only [F] at hF
        push Not at hF
        obtain ⟨n, hn, hkn, hnY, ρ, hρ, hρζ, hσ⟩ := hF
        exact ⟨ρ, ZFSet.mem_sep.mpr ⟨hρ, .inr ⟨n, hn, hkn, hnY, hσ⟩⟩, hρ, hρζ⟩
  obtain ⟨hp1, hpF⟩ := ZFSet.mem_sep.mp hpD
  replace hpF := hpF.resolve_right fun ⟨n, hn, hkn, hnY, hσ⟩ ↦ by
    obtain ⟨q, hqG, hqd, hqT⟩ := (hTC n hn).mp (hin n hn hkn hnY)
    obtain ⟨r, -, -, hr1, hrp, hrq⟩ := exists_top_lower hβ hgood hG hK hpG hqG hpd hqd
    exact hσ _ hr1 hrp (hTd _ _ _ hrq hqT)
  -- a condition which keeps the second set out of `C`
  obtain ⟨q, hqG, hqd, hqD⟩ := exists_top_mem hβ hG hK
    (D := ZFSet.sep (fun θ ↦ (∃ n ∈ ZFSet.omega, k' ∈ n ∧ ZFSet.pair α' n ∈ Y ∧
        ZFSet.pair θ n ∈ T) ∨ ∀ n ∈ ZFSet.omega, k' ∈ n → ZFSet.pair α' n ∈ Y →
      ∀ σ ∈ aleph1In M.carrier, ZFSet.pair σ θ ∈ R → ZFSet.pair σ n ∉ T) (aleph1In M.carrier))
    (sep_mem_of_definable (by zfdef) hO) fun ζ hζ ↦ by
      by_cases hF : ∀ n ∈ ZFSet.omega, k' ∈ n → ZFSet.pair α' n ∈ Y →
        ∀ σ ∈ aleph1In M.carrier, ZFSet.pair σ ζ ∈ R → ZFSet.pair σ n ∉ T
      · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr hF⟩, hζ, hrefl ζ hζ⟩
      · push Not at hF
        obtain ⟨n, hn, hkn, hnY, σ, hσ, hσζ, hσT⟩ := hF
        exact ⟨σ, ZFSet.mem_sep.mpr ⟨hσ, .inl ⟨n, hn, hkn, hnY, hσT⟩⟩, hσ, hσζ⟩
  obtain ⟨hq1, hqF⟩ := ZFSet.mem_sep.mp hqD
  replace hqF := hqF.resolve_left fun ⟨n, hn, hkn, hnY, hqT⟩ ↦
    hout n hn hkn hnY ((hTC n hn).mpr ⟨q, hqG, hqd, hqT⟩)
  obtain ⟨r, -, -, hr1, hrp, hrq⟩ := exists_top_lower hβ hgood hG hK hpG hqG hpd hqd
  obtain ⟨i, hiI, hpi, hcomp⟩ := hL _ hr1 _ hp1 hrp
  rcases hu i hiI with h | h
  · exact hαγ (h α hα ⟨k, hk, fun n hn hkn hnY ↦ (hUm hiI hn).mpr
      ⟨_, hp1, hpi, hpF n hn hkn hnY⟩⟩)
  · refine hαγ' (h α' hα' ⟨k', hk', fun n hn hkn hnY hnU ↦ ?_⟩)
    obtain ⟨ζ, hζ, hζi, hζF⟩ := (hUm hiI hn).mp hnU
    obtain ⟨ρ, hρ, hρr, hρζ⟩ := hcomp ζ hζ hζi
    obtain ⟨σ, hσ, hσρ, hσT⟩ := hζF ρ hρ hρζ
    exact hqF n hn hkn hnY σ hσ (htr' (htr' hσρ hρr) hrq) hσT

/-- **Iterands with countable traces** keep inseparable sequences. -/
theorem inseparable_succ_traces (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) {Y : ZFSet.{u}}
    (ht : CountableTraces (aleph1In M.carrier) (B.rel hβ (B.res G β)))
    (hY : Y ∈ (M.extend _ hK).carrier)
    (h : Inseparable (M.extend _ hK).carrier (aleph1In M.carrier) Y) :
    Inseparable (M.extend _ hG).carrier (aleph1In M.carrier) Y := by
  intro C hC
  let N := (M.extend _ hK).carrier
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hO : aleph1In M.carrier ∈ N := subset_genericExtension _ hK.one_mem aleph1In_mem
  have h1 : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func β (B.index_lt hβ)) hK
  obtain ⟨E, hE, δ, hδ, hcov⟩ := exists_trace_cover hβ hgood hG hK ht omega_mem
    isCountableIn_omega hC
  replace hY : Y ∈ N := hY
  obtain ⟨γ, hγ, hu⟩ := (h1.symm ▸ h : Inseparable N (aleph1In N) Y).uniform hY (trans hO hδ)
    (hasInjectionIn_of_mem_cardSuccIn hω (show δ ∈ aleph1In N from h1.symm ▸ hδ)) hE
  rw [h1] at hγ hu
  by_contra! hno
  obtain ⟨⟨α, hα, ⟨k, hk, hin⟩, hαγ⟩, α', hα', ⟨k', hk', hout⟩, hαγ'⟩ := And.imp
    (fun h ↦ h γ hγ) (fun h ↦ h γ hγ) hno
  have hαN' := trans hO hα'
  have hkN' := trans hω hk'
  obtain ⟨ζ, hζ, hCE, hEA⟩ := hcov (ZFSet.sep (fun n ↦ k' ∈ n ∧ ZFSet.pair α' n ∈ Y) ZFSet.omega)
    (sep_mem_of_definable (by zfdef) hω) fun n hn ↦
      have hn := ZFSet.mem_sep.mp hn
      ⟨hn.1, hout n hn.1 hn.2.1 hn.2.2⟩
  rcases hu ζ hζ with h | h
  · exact hαγ (h α hα ⟨k, hk, fun n hn hkn hnY ↦ hCE n hn (hin n hn hkn hnY)⟩)
  · exact hαγ' (h α' hα' ⟨k', hk', fun n hn hkn hnY ↦ hEA n (ZFSet.mem_sep.mpr ⟨hn, hkn, hnY⟩)⟩)

end Book

end TopologyByExample.Forcing
