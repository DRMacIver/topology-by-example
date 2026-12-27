/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Project

/-!
# Ground sequences and the truth lemma for eventual escape

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0


open CoherentTree

private theorem esc_def (o k t u z : ℕ) :
    PureDelta0 (fun ρ : ℕ → Z ↦ Escapes (ρ o) (ρ k) (ρ t) (ρ u) (ρ z)) := by
  have hh : PureDelta0 (fun ρ : ℕ → Z ↦ Uses (ρ (u+6)) (ρ 1) (ρ 0)) :=
    bex 1 ((mem 0 (u+7)).not.and (bex_pair 0 (bex_pair 1 (eq 5 0))))
  exact ball_pair_mem t ((mem 1 (k+2)).imp
    (bex (o+2) (ball_pair_mem (z+3) ((mem 2 1).imp (ball 3 hh.not)))))

/-- Finite sets of ground elements are in the ground, with internal finiteness. -/
theorem ground_finite {M L : Set Z} [TransitiveModel M] {Y p : Z}
    (hy : Y ∈ M) (hp : p ⊆ Y) (hf : IsFiniteIn L p) : p ∈ b3FinSubsetsIn M Y := by
  obtain ⟨q, hq, hqf, he⟩ := CohenSymmetry.realise_finite (M := M) (CohenSymmetry.finite_out hf)
    (fun _ h ↦ trans hy (hp h))
  obtain rfl : q = p := ZFSet.ext he
  exact (mem_b3FinSubsetsIn hy).mpr ⟨hq, hp, hqf⟩


variable (N : CTM.{0}) {S : Z} (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S)

local notation "κ" => aleph1In N.carrier
local notation "P" => b3SouslinTreePoset S hS hT
local notation "w" => ZFSet.omega

variable {G : Set Z} (hg : IsGeneric (b3SouslinTreePoset S hS hT) G)
local notation "K" => CTM.carrier (N.extend (b3SouslinTreePoset S hS hT) hg)

variable {σ r f R B A u v : Z} {k : ℕ} {g : ℕ → Z}
local notation "X" => Sites S (aleph1In N.carrier) f r

/-- An internal sequence of finite token sets is already in the ground. -/
theorem Packet.sequence_mem (d : System N hS hT σ r f R) (c : Packet K X B A u v k g)
    {z : Z} (hz : z ∈ K) (hzf : ZFSet.IsFunc w A z) : z ∈ N.carrier := by
  have hX := sites_mem hS aleph1In_mem d.levels_mem (trans hS d.root)
  have hY : Tokens X ∈ N.carrier := prod_mem hX omega_mem
  apply souslinTree_sequence_mem N hS hT hg (b3FinSubsetsIn_mem hY) hz
  refine ⟨fun x hx ↦ ?_, hzf.2⟩
  obtain ⟨m, hm, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hzf.1 hx)
  exact ZFSet.pair_mem_prod.mpr ⟨hm, ground_finite hY (c.sub p hp) (c.fin p hp)⟩

include hg in
/-- Once the sequence and root are fixed, some node forces simultaneous
eventual avoidance of all columns. -/
theorem force_escapes {z : Z} (d : System N hS hT σ r f R)
    (hu : u ∈ N.carrier) (hz : z ∈ N.carrier) (he : Escapes w κ (val G σ) u z) :
    ∃ t ∈ G, ∀ H, IsGeneric P H → t ∈ H → Escapes w κ (val H σ) u z := by
  let ρ : ℕ → Z
    | 0 => σ
    | 1 => check (P).one u
    | 2 => check (P).one z
    | 3 => check (P).one κ
    | _ => check (P).one w
  obtain ⟨t, ht, h⟩ := (esc_def 4 3 0 1 2).toPureFormula.exists_forcing N P hg (ρ := ρ)
    (fun i ↦ by
      rcases i with _ | _ | _ | _ | i
      exacts [d.name_mem, check_mem (P).one_mem hu, check_mem (P).one_mem hz,
        check_mem (P).one_mem aleph1In_mem, check_mem (P).one_mem omega_mem])
    (fun i ↦ by
      rcases i with _ | _ | _ | _ | i
      exacts [d.name, isName_check (P).one_mem_P _, isName_check (P).one_mem_P _,
        isName_check (P).one_mem_P _, isName_check (P).one_mem_P _])
    (by simpa only [ρ, Function.comp_apply, val_check hg.one_mem] using he)
  exact ⟨t, ht, fun H hh hth ↦ by
    simpa only [ρ, Function.comp_apply, val_check hh.one_mem] using h H hh hth⟩

end TopologyByExample.Forcing.Incidence
