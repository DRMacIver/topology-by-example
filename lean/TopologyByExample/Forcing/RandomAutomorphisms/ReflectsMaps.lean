/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.BadEvents
public import TopologyByExample.Forcing.RandomAutomorphisms.LinkedCover
import all TopologyByExample.Forcing.ColumnModels.RandomValues
import all TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure

/-!
# Rigidity from reflection before a Cohen step

Reflect the action on clopen names to an earlier model. On this model the Cohen real
and subsequent linked extensions give countably many liftings. The choice of bad blocks
can also be made in the model. Applying the lifting theorem to conditional probability
on a fixed random condition proves that a name for an automorphism fixing the ground
model cannot move even one clopen name.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.RandomColumns IndependentSplitting MeasureTheory Filter Set

variable {U W V : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel W] [TransitiveModel V]
  {κ a F G : ZFSet.{u}} {K : Set (ZFSet.{u} → Bool)}

/-- The smaller model has a Cohen step followed by σ-linked stages, and each countable
sequence of coordinates in the larger model is covered by one in the smaller model. -/
structure LiftingStage (V U W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel U]
    [TransitiveModel W] (κ : ZFSet.{u}) : Prop where
  mem : κ ∈ U
  rows : ∃ P R H, IsGenExt U W P R H ∧ (∃ c ∈ U, IsLinked P R c) ∧
    ∃ x, RealFun W x ∧ Nonempty (Rows U P R H x Set.univ)
  tail : LinkedStages W V
  cover : ∀ a, Coord V κ a → ∃ d, Coord U κ d ∧ range a ⊆ range d

/-- The action on one sequence of coordinates restricts to an internal function
at a lifting stage containing the two sequences of coordinates, a real and a tree. -/
def ReflectsMaps (V : Set ZFSet.{u}) [TransitiveModel V] (κ : ZFSet.{u}) : Prop :=
  ∀ a ∈ V, IsInjection ZFSet.omega κ a → ∀ e ∈ V, IsInjection ZFSet.omega κ e →
    ∀ r ∈ powersetIn V ZFSet.omega, ∀ T ∈ powersetIn V rndBinSeqs,
      ∀ F, GroundMap V κ a F →
        ∃ U W : CTM.{u}, LiftingStage V U.carrier W.carrier κ ∧
          a ∈ U.carrier ∧ e ∈ U.carrier ∧ r ∈ U.carrier ∧ T ∈ U.carrier ∧
          ∃ G, GroundMap U.carrier κ a G ∧
            ∀ s ∈ powersetIn U.carrier ZFSet.omega, apply G s = apply F s

theorem LiftingStage.subset (h : LiftingStage V U W κ) : U ⊆ V := by
  obtain ⟨_, _, _, hX, -⟩ := h.rows
  exact hX.subset_model.trans h.tail.subset

private theorem describes_restrict {Φ : Set ℕ → Set ℕ} {x : ZFSet.{u} → Bool}
    (h : GroundMap V κ a F) (hg : GroundMap U κ a G)
    (hs : U ⊆ V) (he : ∀ r ∈ powersetIn U ZFSet.omega, apply G r = apply F r)
    (hD : Describes V (cyl (place a)) (transform V a F) Φ x) :
    Describes U (cyl (place a)) (transform U a G) Φ x := by
  obtain ⟨N, hN, hsN, hΦ, hf, hd⟩ := hD
  refine ⟨N, hN, hs.trans hsN, hΦ, fun L hL ↦ hf L (realsIn_mono hs hL), fun A hA ↦ ?_⟩
  rw [h.transform_eq hg hs he hA]
  obtain ⟨t, ht, ht'⟩ := hA
  exact hd A ⟨t, hs ht, ht'⟩

private theorem covered_at_stage (h : LiftingStage V U W κ)
    (hf : GroundMap V κ a F) (hg : GroundMap U κ a G)
    (he : ∀ r ∈ powersetIn U ZFSet.omega, apply G r = apply F r)
    (hω : ZFSet.omega ⊆ κ) (hKU : ClosedIn U κ K) (hKV : ClosedIn V κ K)
    (hpos : coinMeasure K ≠ 0)
    (hA : NameAut (clopenEvents (h.subset h.mem) hω hKV hpos) (cyl (place a)) (transform V a F))
    {J : ℕ → Finset ℕ} {l : ℕ → ℕ} {q : ℕ} (hJ : RealFun U J) (hl : RealFun U l)
    (hd : ∀ i j k, k ∈ J i → k ∈ J j → i = j) (hq : 0 < q) :
    Covered (clopenEvents h.mem hω hKU hpos) J
      (fun b ↦ transform U a G (lev (cyl (place a)) J l b)) q := by
  let := ProbabilityTheory.cond_isProbabilityMeasure hpos
  obtain ⟨P, R, H, hX, ⟨c, hc, hL⟩, x, hx, ⟨S⟩⟩ := h.rows
  have hs := h.subset
  have hκ := hs h.mem
  let Z (b : ℕ → Finset ℕ) := transform V a F (lev (cyl (place a)) J l b)
  have heq (b) (hb : RealFun U b) : transform U a G (lev (cyl (place a)) J l b) = Z b :=
    hf.transform_eq hg hs he (lev_mem hJ hl hb)
  obtain ⟨t, ht, hZx⟩ := hf.transform_mem hκ
    (lev_mem (hs hJ) (hs hl) (h.tail.subset hx))
  obtain ⟨d, hdU, htd⟩ := h.cover t ht
  have hdV : Coord V κ d := by
    obtain ⟨e, he, hi, he'⟩ := hdU
    exact ⟨e, hs he, hi, he'⟩
  have hZ (b) (hb : RealFun U b) : Z b ∈ clopenSeqs U κ :=
    heq b hb ▸ hg.transform_mem h.mem (lev_mem hJ hl hb)
  have hcov := covered_of_rows hX hc hL S hx h.tail hJ
    (E := clopenEvents h.mem hω hKU hpos) (e := cyl d) ⟨d, hdU, self_mem_gen⟩
    hZ (gen_trans (ht.cyl_mem_gen hκ hdV htd) hZx)
    (hA.isLocal (hs hJ) (hs hl) hd) hq
  obtain ⟨D, hD, h⟩ := hcov
  exact ⟨D, hD, fun b hb ↦ by simpa only [heq b hb] using h b hb⟩

/-- Once the ground maps reflect, every automorphism in a random extension fixing the
ground model is the identity. -/
theorem ReflectsMaps.rigid {M : CTM.{u}} (h : ReflectsMaps M.carrier κ)
    (hκ : κ ∈ M.carrier) (hκc : IsCardinalIn M.carrier κ) (hw : ZFSet.omega ∈ κ)
    (hω : ZFSet.omega ⊆ κ) : RandomRigid hκ hω := by
  by_contra hn
  obtain ⟨p, τ, hfix, a, ha, hi, r, hr, hm⟩ := exists_moves hκ hω hn
  obtain ⟨F, hf, hD⟩ := hfix.exists_groundMap ha hi
  have hp := hfix.cond
  have hpos : coinMeasure (randomSet p) ≠ 0 := fun hz ↦
    ((randomMeasureRep hκ hω).pos p hp).ne' ((measureReal_eq_zero_iff (measure_ne_top _ _)).mpr hz)
  obtain ⟨e, he, T, hT, rfl, hei, -⟩ := (mem_randomPoset_P hκ hω).mp hp
  have he' := trans (funsIn_mem omega_mem hκ) he
  obtain ⟨U, W, hS, haU, heU, hrU, hTU, G, hg, heq⟩ := h a ha hi e he' hei r hr T hT F hf
  obtain ⟨hTM, hTs⟩ := (mem_powersetIn rndBinSeqs_mem).mp hT
  have hKU := closedIn_randomSet heU hei hTU hTs
  have hKV := closedIn_randomSet he' hei hTM hTs
  let K := randomSet (ZFSet.pair e T)
  let μ := ProbabilityTheory.cond coinMeasure K
  let := ProbabilityTheory.cond_isProbabilityMeasure hpos
  let Φ (x : ZFSet.{u} → Bool) := mapOf (val (pointFilter M hκ hω x) τ)
  have hgen : ∀ᵐ x ∂μ, Gen hκ hω x ∧ x ∈ K :=
    Eventually.and (ProbabilityTheory.cond_absolutelyContinuous.ae_le (ae_isGeneric M hκ hω))
      (ProbabilityTheory.ae_cond_mem hKV.measurableSet)
  have hd : ∀ᵐ x ∂μ, Describes M.carrier (cyl (place a)) (transform M.carrier a F) (Φ x) x :=
    hgen.mono fun x hx ↦ hD x hx.1 hx.2
  have hdU : ∀ᵐ x ∂μ, Describes U.carrier (cyl (place a)) (transform U.carrier a G) (Φ x) x :=
    hd.mono fun _ ↦ describes_restrict hf hg hS.subset heq
  have hA := NameAut.of_describes (E := clopenEvents hκ hω hKV hpos)
    ⟨place a, ⟨a, ha, hi, fun _ ↦ rfl⟩, self_mem_gen⟩ (fun _ ↦ hf.transform_mem hκ) hd
  have hc : {ξ | ξ ∈ κ}.Countable := M.countable.mono fun _ hξ ↦ trans hκ hξ
  have hcU : IsCardinalIn U.carrier κ :=
    ⟨hκc.1, fun α hα ⟨f, hf, hi⟩ ↦ hκc.2 α hα ⟨f, hS.subset hf, hi⟩⟩
  have hfixU := ae_fixes (E := clopenEvents hS.mem hω hKU hpos)
    ⟨place a, ⟨a, haU, hi, fun _ ↦ rfl⟩, self_mem_gen⟩ (fun _ ↦ hg.transform_mem hS.mem) hdU
    (fun J l q hJ hl hd hq ↦
      ⟨covered_at_stage hS hf hg heq hω hKU hKV hpos hA hJ hl hd hq,
        hg.selects hc hS.mem hcU hw hω hKU hpos hJ hl q⟩)
    (events_mem_gen hrU (place a))
  obtain ⟨x, ⟨hx, hxK⟩, hx'⟩ := (hgen.and hfixU).exists
  exact hm x hx hxK hx'

end TopologyByExample.RandomAutomorphisms
