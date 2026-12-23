/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.ReadingTower
public import TopologyByExample.Forcing.CaptureTheta.FanEmbed
public import TopologyByExample.Forcing.CaptureTheta.FanTower
public import TopologyByExample.Forcing.CaptureRank.Successor

/-!
# Borel-reading and positivity lemmas for Laver-fan (`L`) steps

We prove the concrete Borel-reading ingredients for lifting a `ReadingTower`
across a Laver-fan (`L`) step (`notes/forcing/eight-models/extensions.md`
lines 236–250, 281–300):

1. `fan_nonpos_covered_ground`: if a Borel set `D ∈ borel W[K] X k` is NOT
   positive in a `CaptureFan.System W` generic extension `W[K]`, then there
   is a **ground** countable set `E₀ ∈ W` (`E₀ ⊆ X`) hitting every tuple of `D`
   (immediate from `FanEmbed.fan_outer_countable`).
2. `fan_pos_of_stem_cover`: conversely, if `A ∈ positives W[K] X k` is covered
   in `W[K]` by a ground `ω`-indexed (or `finSeqs ω`-indexed) family `B : s ↦ B s`
   of ground Borel sets in `borel W X k`, then at least one `B s` is positive
   in `W` (since a countable union of non-positive ground Borel sets is hit by
   a single countable ground set `E ∈ W`).
3. `fan_stem_positive`: specializing `fan_pos_of_stem_cover` to `CaptureRank.Value`
   of any Borel name `E_A` over `F : CaptureFan.System W` (using
   `CaptureRank.successor`).
4. `fanProd_reading_laws`: verifies all 7 `ReadingTower` Borel-reading laws on
   `fanProdPoset (T.order n) (U n)` for `(p, s, τ) ↦ T.read n p`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureFan
open CaptureEvents CaptureRank CaptureIteration

variable {M : CTM.{u}} {G H : Set ZFSet.{u}} {X U_name A D E : ZFSet.{u}} {k : ℕ}

/-- Every non-positive set `D ∈ borel W[K] X m` in a `CaptureFan.System W`
generic extension is hit by a **ground** countable set `E₀ ∈ W` (`E₀ ⊆ X`),
via `FanEmbed.fan_outer_countable`. -/
theorem fan_nonpos_covered_ground (F : CaptureFan.System M.carrier)
    (hK : IsGeneric F.poset H) (hX : X ∈ M.carrier) {m : ZFSet.{u}}
    (hm : m ∈ ZFSet.omega.{u})
    (hD : D ∈ borel (M.extend F.poset hK).carrier X m)
    (hnot : ¬ Positive (M.extend F.poset hK).carrier X m D) :
    ∃ E₀ ∈ M.carrier, E₀ ⊆ X ∧ IsCountableIn M.carrier E₀ ∧
      ∀ t ∈ tuples (M.extend F.poset hK).carrier X m,
        Distinct m t → CaptureVertices.Avoids m t E₀ → t ∉ D := by
  let W := (M.extend F.poset hK).carrier
  have hsub : M.carrier ⊆ W := subset_genericExtension F.poset hK.one_mem
  have hDm : D ∈ W := TransitiveModel.trans
    (borel_mem _ (hsub hX) _ (hsub (TransitiveModel.trans omega_mem hm))) hD
  unfold Positive at hnot
  push Not at hnot
  obtain ⟨E, hEm, hEX, hEc, hno⟩ := hnot
  obtain ⟨E₀, hE₀m, hE₀X, hE₀c, hEE₀⟩ := fan_outer_countable F hK hX hEm hEX hEc
  refine ⟨E₀, hE₀m, hE₀X, hE₀c, fun t ht hd ha htD ↦ ?_⟩
  exact hno t ht hd (fun j hj hmem ↦ ha j hj (hEE₀ hmem)) htD

/-- If a positive set `A ∈ positives W[K] X m` is covered by a ground
`finSeqs ω`-indexed family `B s ∈ borel W X m`, then some `B s` is positive
in `W`. -/
theorem fan_pos_of_stem_cover (F : CaptureFan.System M.carrier)
    (hK : IsGeneric F.poset H) (hX : X ∈ M.carrier) {m : ZFSet.{u}}
    (hm : m ∈ ZFSet.omega.{u})
    (hA : Positive (M.extend F.poset hK).carrier X m A)
    {B : ZFSet.{u} → ZFSet.{u}}
    (hB_def : Definable2 M.carrier fun s C ↦ s ∈ finSeqs ZFSet.omega.{u} ∧ C = B s)
    (hB_borel : ∀ s ∈ finSeqs ZFSet.omega.{u}, B s ∈ borel M.carrier X m)
    (hcov : ∀ t ∈ tuples (M.extend F.poset hK).carrier X m, t ∈ A →
      ∃ s ∈ finSeqs ZFSet.omega.{u}, t ∈ B s) :
    ∃ s ∈ finSeqs ZFSet.omega.{u}, Positive M.carrier X m (B s) := by
  by_contra hall
  push Not at hall
  have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hfc : IsCountableIn M.carrier (finSeqs ZFSet.omega.{u}) := isCountableIn_finSeqs_omega
  have htm := tuples_mem _ hX _ (TransitiveModel.trans omega_mem hm)
  have hmm := TransitiveModel.trans (M := M.carrier) omega_mem hm
  have hBm := borel_mem _ hX _ (TransitiveModel.trans omega_mem hm)
  have hdef_av : Definable2 M.carrier fun t E ↦ CaptureVertices.Avoids m t E := by
    unfold CaptureVertices.Avoids; zfdef [def_app, app_mem]
  have hdef_dist : Definable1 M.carrier fun t ↦ Distinct m t := by
    unfold Distinct; zfdef [def_app, app_mem]
  have hdef_cnt : Definable1 M.carrier fun E ↦ IsCountableIn M.carrier E := by
    have hω := omega_mem (M := M.carrier)
    unfold IsCountableIn
    zfdef [PartitionForcing.definable_hasInjectionIn (V := M.carrier)]
  let Rel (s E : ZFSet.{u}) : Prop :=
    E ⊆ X ∧ IsCountableIn M.carrier E ∧
      ∃ C ∈ borel M.carrier X m, (s ∈ finSeqs ZFSet.omega.{u} ∧ C = B s) ∧
        ∀ t ∈ tuples M.carrier X m,
          Distinct m t → CaptureVertices.Avoids m t E → t ∉ C
  have hRel : Definable2 M.carrier Rel := by
    unfold Rel; zfdef [hdef_cnt, hB_def, hdef_dist, hdef_av]
  obtain ⟨f, hfM, hfF, hfR⟩ := exists_selector_of_definable hfm (powersetIn_mem hX) hRel
    fun s hs ↦ by
      have hns := hall s hs
      unfold Positive at hns
      push Not at hns
      obtain ⟨E, hEm, hEX, hEc, hno⟩ := hns
      exact ⟨E, (mem_powersetIn hX).mpr ⟨hEm, hEX⟩, hEX, hEc, B s, hB_borel s hs, ⟨hs, rfl⟩, hno⟩
  let E₀ := ZFSet.sUnion (ran f)
  have hE₀m : E₀ ∈ M.carrier := sUnion_mem (ran_mem hfM)
  have hE₀X : E₀ ⊆ X := by
    intro y hy
    obtain ⟨E, hE, hyE⟩ := ZFSet.mem_sUnion.mp hy
    obtain ⟨s, hs⟩ := mem_ran.mp hE
    exact ((mem_powersetIn hX).mp (ZFSet.pair_mem_prod.mp (hfF.1 hs)).2).2 hyE
  have hE₀c : IsCountableIn M.carrier E₀ :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hfM)
      (countable_range hfm hfc hfM hfF) fun E hE ↦ by
        obtain ⟨s, hs⟩ := mem_ran.mp hE
        have hsF := (ZFSet.pair_mem_prod.mp (hfF.1 hs)).1
        have hEq : E = apply f s := (apply_eq_of_mem (isFunction_of_isFunc hfF) hs).symm
        exact hEq ▸ (hfR s hsF).2.1
  have hsub : M.carrier ⊆ (M.extend F.poset hK).carrier :=
    subset_genericExtension F.poset hK.one_mem
  have hE₀c' : IsCountableIn (M.extend F.poset hK).carrier E₀ :=
    let ⟨inj, hiM, hi⟩ := hE₀c; ⟨inj, hsub hiM, hi⟩
  obtain ⟨t, ht, hd, ha, htA⟩ := hA E₀ (hsub hE₀m) hE₀X hE₀c'
  obtain ⟨s, hs, htB⟩ := hcov t ht htA
  have htM : t ∈ tuples M.carrier X m := by rwa [← tuples_ext hsub hX hm]
  have hs_sub : apply f s ⊆ E₀ := fun y hy ↦
    ZFSet.mem_sUnion.mpr ⟨apply f s, mem_ran.mpr ⟨s, graph hfF hs⟩, hy⟩
  obtain ⟨_, _, _, _, ⟨_, hCeq⟩, hno⟩ := hfR s hs
  exact hno t htM hd (fun j hj hm' ↦ ha j hj (hs_sub hm')) (hCeq.symm ▸ htB)

/-- For a Borel event `E` over `F : CaptureFan.System M.carrier`, if its evaluation
in `M[H]` is positive, then its pure truth `Value F (At E) s` is positive in `M`
for some stem `s ∈ finSeqs ZFSet.omega`. -/
theorem fan_stem_positive (F : CaptureFan.System M.carrier)
    (hK : IsGeneric F.poset H) (hX : X ∈ M.carrier) {m : ZFSet.{u}}
    (hm : m ∈ ZFSet.omega.{u}) (hlim : CaptureRank.Limits F X m)
    (hccc : TraceCCC M.carrier X)
    (hE : CaptureEvents.Borel F.poset X m E)
    (hpos : Positive (M.extend F.poset hK).carrier X m
      (ZFSet.sep (fun t ↦ Happens E H t) (tuples (M.extend F.poset hK).carrier X m))) :
    ∃ s ∈ finSeqs ZFSet.omega.{u},
      Positive M.carrier X m
        (ZFSet.sep (fun t ↦ Value F (At E) s t) (tuples M.carrier X m)) := by
  let B (s : ZFSet.{u}) := ZFSet.sep (fun t ↦ Value F (At E) s t) (tuples M.carrier X m)
  have hB_borel : ∀ s ∈ finSeqs ZFSet.omega.{u}, B s ∈ borel M.carrier X m := fun s hs ↦
    CaptureRank.successor hX hm hccc hlim hE hs
  have hB_def : Definable2 M.carrier fun s C ↦ s ∈ finSeqs ZFSet.omega.{u} ∧ C = B s := by
    have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
    have htm := tuples_mem _ hX _ (TransitiveModel.trans omega_mem hm)
    have hEm := hE.mem
    have hPm := F.poset.P_mem
    have hst := F.definable_stem
    have hdef_val : Definable2 M.carrier fun s t ↦ Value F (At E) s t := by
      have h : Definable2 M.carrier fun s t ↦
          ∃ p ∈ F.poset.P, F.Stem p s ∧ CaptureEvents.Forces F.poset E p t := by
        zfdef [hst, def_forces F.poset]
      exact h.of_iff fun _ _ ↦ value_iff.symm
    have h : Definable2 M.carrier fun s C ↦
        s ∈ finSeqs ZFSet.omega.{u} ∧ ∀ t ∈ M.carrier,
          t ∈ C ↔ t ∈ tuples M.carrier X m ∧ Value F (At E) s t := by
      zfdef [hdef_val]
    exact h.of_iff fun ρ hρ ↦ and_congr_right fun hs ↦ by
      have hBm := borel_mem _ hX _ (TransitiveModel.trans omega_mem hm)
      have hBM : B (ρ 0) ∈ M.carrier := TransitiveModel.trans hBm (hB_borel (ρ 0) hs)
      constructor
      · intro hall
        exact ZFSet.ext fun t ↦ by
          by_cases htM : t ∈ M.carrier
          · exact (hall t htM).trans ZFSet.mem_sep.symm
          · exact ⟨fun h' ↦ (htM (TransitiveModel.trans (hρ 1) h')).elim,
              fun h' ↦ (htM (TransitiveModel.trans hBM h')).elim⟩
      · intro he t _; rw [he]; exact ZFSet.mem_sep
  have hcov : ∀ t ∈ tuples (M.extend F.poset hK).carrier X m,
      t ∈ ZFSet.sep (fun t ↦ Happens E H t) (tuples (M.extend F.poset hK).carrier X m) →
      ∃ s ∈ finSeqs ZFSet.omega.{u}, t ∈ B s := by
    intro t ht hmem
    have hsub : M.carrier ⊆ (M.extend F.poset hK).carrier :=
      subset_genericExtension F.poset hK.one_mem
    have htM : t ∈ tuples M.carrier X m := by rwa [← tuples_ext hsub hX hm]
    obtain ⟨p, hpH, hat⟩ := (ZFSet.mem_sep.mp hmem).2
    have hpP := hK.subset hpH
    obtain ⟨-, s, hs⟩ := F.mem_poset.mp hpP
    exact ⟨s, (F.mem_poset.mp hpP).1.2.1 hs.1,
      ZFSet.mem_sep.mpr ⟨htM, value_iff.mpr ⟨p, hpP, hs, hE.toCode.forces hat⟩⟩⟩
  exact fan_pos_of_stem_cover F hK hX hm hpos hB_def hB_borel hcov

/-- All seven `ReadingTower` Borel-reading laws hold on
`fanProdPoset (T.order n) (U n)` for `(p, s, τ) ↦ T.read n p`. -/
theorem fanProd_reading_laws (T : ReadingTower M X)
    (U : ℕ → ZFSet.{u})
    (hUn : ∀ n, Name (T.order n) (U n))
    (hfam : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      IsFamily (M.extend (T.order n) hG).carrier (val G (U n)))
    (hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (T.order (n + k)) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn (M.extend (T.order n)
          ((strongCompleteEmbed T.toStrongThetaTower n k).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((strongCompleteEmbed T.toStrongThetaTower n k).preimage G) (U n)) t ↔
        A ∈ fanAt (val G (U (n + k))) t) :
    let FP := fun n ↦ fanProdPoset (T.order n) (U n) (hUn n) (hfam n)
    let fstOf (c : ZFSet.{u}) : ZFSet.{u} :=
      let _ := Classical.propDecidable (∃ p r : ZFSet.{u}, c = ZFSet.pair p r)
      if h : ∃ p r : ZFSet.{u}, c = ZFSet.pair p r then Classical.choose h else ∅
    let rd := fun n c ↦ T.read n (fstOf c)
    (∀ n c, c ∈ (FP n).P → rd n c ∈ borel M.carrier X (zfNat (T.shift + n))) ∧
    (∀ n c, c ∈ (FP n).P → Positive M.carrier X (zfNat (T.shift + n)) (rd n c)) ∧
    (∀ n c₁ c₂, (FP n).Le c₁ c₂ → rd n c₁ ⊆ rd n c₂) ∧
    (∀ n c₁ c₂, c₁ ∈ (FP n).P → c₂ ∈ (FP n).P → (FP n).Compat c₁ c₂ →
      Positive M.carrier X (zfNat (T.shift + n)) (rd n c₁ ∩ rd n c₂)) ∧
    (∀ n, Definable2 M.carrier fun c B ↦ c ∈ (FP n).P ∧ B = rd n c) := by
  intro FP fstOf rd
  have hfst_pair (p r : ZFSet.{u}) : fstOf (ZFSet.pair p r) = p := by
    have hex : ∃ a b : ZFSet.{u}, ZFSet.pair p r = ZFSet.pair a b := ⟨p, r, rfl⟩
    unfold fstOf; dsimp only; rw [dite_eq_left hex]
    obtain ⟨a, ha⟩ := Classical.choose_spec hex
    exact (ZFSet.pair_inj.mp ha).1.symm
  have _ := hext
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro n c hc
    obtain ⟨p, hp, s, -, τ, -, rfl, -⟩ := mem_fanCarrier.mp hc
    change T.read n (fstOf (ZFSet.pair p (ZFSet.pair s τ))) ∈ _
    rw [hfst_pair]; exact T.read_borel n p hp
  · intro n c hc
    obtain ⟨p, hp, s, -, τ, -, rfl, -⟩ := mem_fanCarrier.mp hc
    change Positive M.carrier X (zfNat (T.shift + n))
      (T.read n (fstOf (ZFSet.pair p (ZFSet.pair s τ))))
    rw [hfst_pair]; exact T.read_pos n p hp
  · intro n c₁ c₂ hle
    obtain ⟨-, -, q, _, t, _, σ, _, p, _, s, _, τ, _, rfl, rfl, hqp, -, -⟩ := fanProd_le_iff.mp hle
    change T.read n (fstOf (ZFSet.pair q (ZFSet.pair t σ))) ⊆
      T.read n (fstOf (ZFSet.pair p (ZFSet.pair s τ)))
    rw [hfst_pair, hfst_pair]; exact T.read_mono n q p hqp
  · intro n c₁ c₂ hc₁ hc₂ ⟨u, _, hu₁, hu₂⟩
    obtain ⟨p₁, hp₁, s₁, -, τ₁, -, rfl, -⟩ := mem_fanCarrier.mp hc₁
    obtain ⟨p₂, hp₂, s₂, -, τ₂, -, rfl, -⟩ := mem_fanCarrier.mp hc₂
    obtain ⟨-, -, q, hq, _, _, _, _, _, _, _, _, _, _, rfl, he₁, hq₁, -, -⟩ := fanProd_le_iff.mp hu₁
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨-, -, _, _, _, _, _, _, _, _, _, _, _, _, he₂', he₂, hq₂, -, -⟩ := fanProd_le_iff.mp hu₂
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he₂'
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he₂
    change Positive M.carrier X (zfNat (T.shift + n))
      (T.read n (fstOf (ZFSet.pair p₁ (ZFSet.pair s₁ τ₁))) ∩
        T.read n (fstOf (ZFSet.pair p₂ (ZFSet.pair s₂ τ₂))))
    rw [hfst_pair, hfst_pair]
    exact T.read_compat_pos n p₁ p₂ hp₁ hp₂ ⟨q, hq, hq₁, hq₂⟩
  · intro n
    have hFPm := (FP n).P_mem
    have hPm := (T.order n).P_mem
    have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
    have hnp := nicePool_mem (T.order n)
    have hd := T.read_def n
    have h : Definable2 M.carrier fun c B ↦
        c ∈ (FP n).P ∧ ∃ p ∈ (T.order n).P, ∃ s ∈ finSeqs ZFSet.omega.{u},
          ∃ τ ∈ nicePool (T.order n),
            c = ZFSet.pair p (ZFSet.pair s τ) ∧ (p ∈ (T.order n).P ∧ B = T.read n p) := by
      zfdef [hd]
    exact h.of_iff fun _ _ ↦ by
      constructor
      · rintro ⟨hc, p, _, s, _, τ, _, he, -, hB⟩
        exact ⟨hc, by dsimp only [rd]; rw [hB, he, hfst_pair]⟩
      · rintro ⟨hc, hB⟩
        obtain ⟨p, hp, s, hs, τ, hτ, he, -⟩ := mem_fanCarrier.mp hc
        exact ⟨hc, p, hp, s, hs, τ, hτ, he, hp, by dsimp only [rd] at hB; rw [hB, he, hfst_pair]⟩

end TopologyByExample.Forcing.CaptureTheta
