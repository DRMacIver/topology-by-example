/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.TraceFamily
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.Elements

/-!
# An internal countable range for the orbit of a name

Ground definability of the sequence of translations gives a name for
the graph of the tail. Its range is countable in the extension, and
so is its union if the individual values are countable.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Symmetries

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (A : Symmetries P)
  {G : Set ZFSet.{u}} {σ : ZFSet.{u}}

/-- A name for the graph of any tail. -/
theorem orbit_name (hσ : σ ∈ M.carrier) (hn : IsName P.P σ) (k : ℕ) :
    ∃ τ ∈ M.carrier, IsName P.P τ ∧ ∀ G, IsGeneric P G → ∀ z, z ∈ val G τ ↔
      ∃ n > k, z = ZFSet.pair (zfNat n) (A.orbit G σ n) := by
  have hw : ZFSet.omega ∈ M.carrier := omega_mem
  have hk := trans hw (zfNat_mem_omega k)
  have ho := P.one_mem
  have hc := A.mem
  let D := ZFSet.sep (fun j ↦ zfNat k ∈ j) ZFSet.omega
  have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef) hw
  let R (j z : ZFSet.{u}) := ∃ b ∈ M.carrier, Translate.Rel P (apply A.code j) σ b ∧
    ∃ a ∈ M.carrier, a = check P.one j ∧ ∃ c ∈ M.carrier, c = opairName P.one a b ∧
      z = ZFSet.pair c P.one
  have hd : Definable2 M.carrier R := by
    unfold R
    zfdef [Translate.def_rel P, definable2_check ho, definable3_opairName ho]
  let c (n : ℕ) := opairName P.one (check P.one (zfNat n)) ((A.move n).autName σ)
  have hR (n : ℕ) (z) : R (zfNat n) z ↔ z = ZFSet.pair (c n) P.one := by
    unfold R
    rw [A.at_nat]
    constructor
    · rintro ⟨b, hb, he, _, _, rfl, _, _, rfl, rfl⟩
      have ht : b = (A.move n).autName σ :=
        Translate.unique (A.move n).toCompleteEmbedding hσ hb he
      rw [ht]
    rintro rfl
    have ha := check_mem ho (trans hw (zfNat_mem_omega n))
    have hb := (A.move n).autName_mem hσ
    exact ⟨_, hb, Translate.exists_rel (A.move n).toCompleteEmbedding hσ,
      _, ha, rfl, _, opairName_mem ho ha hb, rfl, rfl⟩
  have hm (n : ℕ) : ZFSet.pair (c n) P.one ∈ M.carrier :=
    pair_mem (opairName_mem ho (check_mem ho (trans hw (zfNat_mem_omega n)))
      ((A.move n).autName_mem hσ)) ho
  obtain ⟨τ, ht, he⟩ := replacement_of_definable hd hD (by
    intro j hj
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 (ZFSet.sep_subset hj)
    exact ⟨_, ⟨hm n, (hR _ _).2 rfl⟩, fun _ h ↦ (hR _ _).1 h.2⟩)
  have hτ (z) : z ∈ τ ↔ ∃ n > k, z = ZFSet.pair (c n) P.one := by
    rw [he]
    constructor
    · rintro ⟨_, j, hj, h⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.1 (ZFSet.sep_subset hj)
      exact ⟨n, zfNat_mem_iff.1 (ZFSet.mem_sep.1 hj).2, (hR _ _).1 h⟩
    rintro ⟨n, hn, rfl⟩
    exact ⟨hm n, _, ZFSet.mem_sep.2 ⟨zfNat_mem_omega n, zfNat_mem_iff.2 hn⟩, (hR _ _).2 rfl⟩
  refine ⟨τ, ht, isName_iff.2 ?_, fun G hg z ↦ ?_⟩
  · intro z hz
    obtain ⟨n, _, rfl⟩ := (hτ _).1 hz
    exact ⟨_, _, rfl, P.one_mem_P, isName_opairName P.one_mem_P (isName_check P.one_mem_P _)
      ((A.move n).isName_autName hn)⟩
  have hv (n : ℕ) : val G (c n) = ZFSet.pair (zfNat n) (A.orbit G σ n) := by
    unfold c orbit
    rw [val_opairName hg.one_mem, val_check hg.one_mem]
  constructor
  · intro hz
    obtain ⟨ρ, p, hp, _, rfl⟩ := mem_val.1 hz
    obtain ⟨n, hn, h⟩ := (hτ _).1 hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 h
    exact ⟨n, hn, hv n⟩
  rintro ⟨n, hn, rfl⟩
  exact mem_val.2 ⟨_, _, (hτ _).2 ⟨n, hn, rfl⟩, hg.one_mem, hv n⟩

/-- The range of late translates is countable internally. -/
theorem orbit_range (hG : IsGeneric P G) (hσ : σ ∈ M.carrier) (hn : IsName P.P σ) (k : ℕ) :
    ∃ R ∈ (M.extend P hG).carrier, IsCountableIn (M.extend P hG).carrier R ∧
      ∀ z, z ∈ R ↔ ∃ n > k, z = A.orbit G σ n := by
  obtain ⟨τ, ht, hn, hv⟩ := A.orbit_name hσ hn k
  have hm : val G τ ∈ (M.extend P hG).carrier := ⟨τ, ht, hn, rfl⟩
  have hf : IsFunction (val G τ) := by
    constructor
    · intro z hz
      obtain ⟨n, _, h⟩ := (hv G hG _).1 hz
      exact ⟨_, _, h⟩
    intro j x y hx hy
    obtain ⟨n, _, he⟩ := (hv G hG _).1 hx
    obtain ⟨m, _, he'⟩ := (hv G hG _).1 hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
    obtain ⟨hne, rfl⟩ := ZFSet.pair_inj.1 he'
    rw [zfNat_injective hne]
  have hd : dom (val G τ) ⊆ ZFSet.omega := by
    intro j hj
    obtain ⟨x, hx⟩ := mem_dom.1 hj
    obtain ⟨n, _, he⟩ := (hv G hG _).1 hx
    rw [(ZFSet.pair_inj.1 he).1]
    exact zfNat_mem_omega n
  refine ⟨_, ran_mem hm, isCountableIn_ran (dom_mem hm) (hasInjectionIn_of_subset (dom_mem hm) hd)
    hm hf.isFunc_dom_ran, fun z ↦ ?_⟩
  rw [mem_ran]
  constructor
  · rintro ⟨j, hj⟩
    obtain ⟨n, hn, h⟩ := (hv G hG _).1 hj
    exact ⟨n, hn, (ZFSet.pair_inj.1 h).2⟩
  rintro ⟨n, hn, rfl⟩
  exact ⟨_, (hv G hG _).2 ⟨n, hn, rfl⟩⟩

theorem countable_union (hG : IsGeneric P G) (hσ : σ ∈ M.carrier) (hn : IsName P.P σ) (k : ℕ)
    (h : IsCountableIn (M.extend P hG).carrier (val G σ))
    (ht : ∀ n > k, IsCountableIn (M.extend P hG).carrier (A.orbit G σ n)) :
    ∃ U ∈ (M.extend P hG).carrier, IsCountableIn (M.extend P hG).carrier U ∧
      ∀ x, x ∈ U ↔ x ∈ val G σ ∨ ∃ n > k, x ∈ A.orbit G σ n := by
  obtain ⟨R, hr, hc, he⟩ := A.orbit_range hG hσ hn k
  have hm : val G σ ∈ (M.extend P hG).carrier := ⟨σ, hσ, hn, rfl⟩
  have hu := isCountableIn_sUnion_of_isCountableIn hr hc (by
    intro K hk
    obtain ⟨n, hn, rfl⟩ := (he K).1 hk
    exact ht n hn)
  refine ⟨_, union_mem hm (sUnion_mem hr), isCountableIn_union hm (sUnion_mem hr) h hu, fun x ↦ ?_⟩
  rw [ZFSet.mem_union, ZFSet.mem_sUnion]
  refine or_congr Iff.rfl ⟨?_, ?_⟩
  · rintro ⟨K, hk, hx⟩
    obtain ⟨n, hn, rfl⟩ := (he K).1 hk
    exact ⟨n, hn, hx⟩
  rintro ⟨n, hn, hx⟩
  exact ⟨_, (he _).2 ⟨n, hn, rfl⟩, hx⟩

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Symmetries
