/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GoodnessModels.Internal
public import TopologyByExample.Wip.GoodnessModels2.MathiasStep
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TreePoset.Params
import TopologyByExample.Forcing.GoodnessModels.Bounded

/-!
# The Mathias–Prikry forcing keeps goodness at a branch

The theorem on good sets of data is applied to labelled finite sets of patterns. If an ultrafilter
treats the proposals in a submodel `K` for a branch, then the extension of `K` by the
Mathias–Prikry forcing is good at the height of `K` for this branch.

* `TreatsAt`: the condition on the ultrafilter;
* `goodAt_extend`: the extension is good.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.PPointLimit IndependentSplitting

/-- The family `U` treats the proposals in `K` at `δ` for the branch with the sets of numbers coded
by `h`. A proposal is a set of pairs of a finite set of natural numbers and an item, such that the
items for each finite set form an extendable labelled set. If for each label in `Z`, each finite
subset `H` of `δ` and each `A ∈ U` some pair in `K` consists of a subset of `A` and an item for the
label whose patterns miss `H`, then for each `A ∈ U` some such pair has an item whose patterns
show that `δ` is hit. -/
def TreatsAt (K U : ZFSet.{u}) (Z : Set ZFSet.{u}) (O e h δ : ZFSet.{u}) : Prop :=
  ∀ f ∈ K, f ⊆ ZFSet.prod (fins ZFSet.omega) (items O) →
    (∀ s σ Y, ZFSet.pair s (ZFSet.pair σ Y) ∈ f → ∀ H ∈ fins O, ∃ Y',
      ZFSet.pair s (ZFSet.pair σ Y') ∈ f ∧ ∀ y' ∈ Y', ∃ y ∈ Y, Grows O H y' y) → ∀ z ∈ Z,
    (∀ H ∈ fins δ, ∀ A ∈ U, ∃ s σ Y, Y ∈ K ∧ ZFSet.pair s (ZFSet.pair σ Y) ∈ f ∧ s ⊆ A ∧
      StemOf z σ ∧ ∀ y ∈ Y, Misses O H y) →
    ∀ A ∈ U, ∃ s σ Y, Y ∈ K ∧ ZFSet.pair s (ZFSet.pair σ Y) ∈ f ∧ s ⊆ A ∧ StemOf z σ ∧
      ∀ y ∈ Y, Shows O e h δ y

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {θ K U b e h O z : ZFSet.{u}} {Z : Set ZFSet.{u}}

/-- The extensions of an item for a finite set. -/
private noncomputable def growing (O : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ i ∈ items O, ∃ H ∈ fins O, ∃ i' ∈ items O,
    x = ZFSet.pair (ZFSet.pair i H) i' ∧ ∃ σ ∈ stemSet, ∃ Y ∈ fins (patterns O),
      ∃ Y' ∈ fins (patterns O), i = ZFSet.pair σ Y ∧ i' = ZFSet.pair σ Y' ∧
        ∀ y' ∈ Y', ∃ y ∈ Y, Grows O H y' y)
    (ZFSet.prod (ZFSet.prod (items O) (fins O)) (items O))

private theorem mem_growing {i H i' : ZFSet.{u}} :
    ZFSet.pair (ZFSet.pair i H) i' ∈ growing O ↔ i ∈ items O ∧ H ∈ fins O ∧ i' ∈ items O ∧
      ∃ σ ∈ stemSet, ∃ Y ∈ fins (patterns O), ∃ Y' ∈ fins (patterns O), i = ZFSet.pair σ Y ∧
        i' = ZFSet.pair σ Y' ∧ ∀ y' ∈ Y', ∃ y ∈ Y, Grows O H y' y := by
  rw [growing, ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨-, i₁, h1, H₁, h2, i₁', h3, h4, h5⟩
    obtain ⟨h6, rfl⟩ := ZFSet.pair_inj.mp h4
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h6
    exact ⟨h1, h2, h3, h5⟩
  · rintro ⟨h1, h2, h3, h4⟩
    exact ⟨⟨⟨h1, h2⟩, h3⟩, i, h1, H, h2, i', h3, rfl, h4⟩

private theorem mem_growing' {σ Y H i' : ZFSet.{u}} (hY : ZFSet.pair σ Y ∈ items O)
    (hH : H ∈ fins O) : ZFSet.pair (ZFSet.pair (ZFSet.pair σ Y) H) i' ∈ growing O ↔
      ∃ Y', i' = ZFSet.pair σ Y' ∧ i' ∈ items O ∧ ∀ y' ∈ Y', ∃ y ∈ Y, Grows O H y' y := by
  rw [mem_growing]
  constructor
  · rintro ⟨-, -, h1, σ', -, Y₁, -, Y', -, h2, rfl, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨Y', rfl, h1, h3⟩
  · rintro ⟨Y', rfl, h1, h3⟩
    have h2 := ZFSet.pair_mem_prod.mp hY
    exact ⟨hY, hH, h1, σ, h2.1, Y, h2.2, Y', (ZFSet.pair_mem_prod.mp h1).2, rfl, rfl, h3⟩

private theorem growing_mem (hm : Model M.carrier θ K) (hR : Rich O K) : growing O ∈ K := by
  have hI := hR.items
  have hF := hR.fins
  exact hm.sep (TreePoset.model_prod_mem hm (TreePoset.model_prod_mem hm hI hF) hI)
    (R := fun ρ ↦ ∃ i ∈ ρ 1, ∃ H ∈ ρ 2, ∃ i' ∈ ρ 1, ρ 0 = ZFSet.pair (ZFSet.pair i H) i' ∧
      ∃ σ ∈ ρ 3, ∃ Y ∈ ρ 4, ∃ Y' ∈ ρ 4, i = ZFSet.pair σ Y ∧ i' = ZFSet.pair σ Y' ∧
        ∀ y' ∈ Y', ∃ y ∈ Y, ∃ k ∈ ρ 2, ∃ t ∈ ρ 2, ∃ k' ∈ ρ 2, ∃ t' ∈ ρ 2, y = ZFSet.pair k t ∧
          y' = ZFSet.pair k' t' ∧ k' = k ∪ H ∧ ∀ x ∈ k, x ∈ t' ↔ x ∈ t) (by bounded)
    [items O, fins O, stemSet, fins (patterns O)] (by simp [hI, hF, hR.stems, hR.sets])
    fun _ _ ↦ Iff.rfl

/-- A pattern has only finitely many extensions for a finite set. -/
private theorem finite_grows {H y : ZFSet.{u}} (hH : H ∈ fins O) :
    {y' | y' ∈ patterns O ∧ Grows O H y' y}.Finite := by
  by_cases hy : ∃ k ∈ fins O, ∃ t, y = ZFSet.pair k t
  · obtain ⟨k, hk, t, rfl⟩ := hy
    have hf : {x | x ∈ k ∪ H}.Finite := (mem_fins.mp (union_mem_fins hk hH)).2
    have hp : {t' : ZFSet.{u} | t' ⊆ k ∪ H}.Finite := by
      refine Set.Finite.of_finite_image (f := fun t' ↦ {x | x ∈ t'}) (hf.finite_subsets.subset ?_)
        fun a _ b _ hab ↦ ZFSet.ext fun x ↦ (Set.ext_iff.mp hab x)
      rintro _ ⟨t', ht', rfl⟩
      exact fun x hx ↦ ht' hx
    refine (hp.image fun t' ↦ ZFSet.pair (k ∪ H) t').subset ?_
    rintro y' ⟨hy', k₁, -, t₁, -, k', -, t', -, h1, rfl, rfl, -⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    exact ⟨t', (mem_patterns.mp hy').2, rfl⟩
  · refine Set.finite_empty.subset fun y' ⟨_, k, hk, t, _, _, _, _, _, h1, _⟩ ↦ ?_
    exact hy ⟨k, hk, t, h1⟩

private theorem finite_growing {i H : ZFSet.{u}} (hi : i ∈ items O) (hH : H ∈ fins O) :
    {i' | ZFSet.pair (ZFSet.pair i H) i' ∈ growing O}.Finite := by
  obtain ⟨σ, -, Y, hY, rfl⟩ := ZFSet.mem_prod.mp hi
  have h1 : {y' | y' ∈ patterns O ∧ ∃ y ∈ Y, Grows O H y' y}.Finite := by
    refine ((mem_fins.mp hY).2.biUnion fun y _ ↦ finite_grows (O := O) (y := y) hH).subset ?_
    rintro y' ⟨h1, y, hy, h2⟩
    exact Set.mem_biUnion (x := y) hy ⟨h1, h2⟩
  have h2 : {Y' : ZFSet.{u} | {x | x ∈ Y'} ⊆
      {y' | y' ∈ patterns O ∧ ∃ y ∈ Y, Grows O H y' y}}.Finite := by
    refine Set.Finite.of_finite_image (f := fun t' ↦ {x | x ∈ t'}) (h1.finite_subsets.subset ?_)
      fun a _ b _ hab ↦ ZFSet.ext fun x ↦ (Set.ext_iff.mp hab x)
    rintro _ ⟨t', ht', rfl⟩
    exact ht'
  refine (h2.image fun Y' ↦ ZFSet.pair σ Y').subset fun i' hi' ↦ ?_
  obtain ⟨Y', rfl, h3, h4⟩ := (mem_growing' hi hH).mp hi'
  exact ⟨Y', fun y' hy' ↦ ⟨(mem_fins.mp (ZFSet.pair_mem_prod.mp h3).2).1 hy', h4 y' hy'⟩, rfl⟩

/-- **The Mathias–Prikry forcing keeps goodness at a branch.** -/
theorem goodAt_extend (H : CccBase P θ K) (hG : IsGeneric P G) (hPe : IsMathias P U b)
    (hU : ∀ A ∈ U, ∀ A' ∈ U, A ∩ A' ∈ U) (hUK : U ∈ K) (hb : b ∈ K)
    (hR : Rich (aleph1In M.carrier) K)
    (hpow : powersetIn M.carrier (ZFSet.prod P.P (items (aleph1In M.carrier))) ∈ K)
    (hZ : Z ⊆ M.carrier) (he : e ∈ M.carrier) (hh : h ∈ M.carrier)
    (ht : TreatsAt K U Z (aleph1In M.carrier) e h (Model.height M.carrier K)) :
    GoodAt (genericSubmodel P K G) Z (aleph1In M.carrier) e h (Model.height M.carrier K) := by
  set O := aleph1In M.carrier with hO
  set δ := Model.height M.carrier K with hδ
  have hm := H.model
  have hOM : O ∈ M.carrier := aleph1In_mem
  have hδM : δ ∈ M.carrier := trans hOM hm.height_mem
  have hKM : K ∈ M.carrier := hm.elem.1
  have hIM := hm.trans hR.items
  have hFM := hm.trans hR.fins
  have hTM := hm.trans hR.sets
  have hSM := hm.trans hR.stems
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hfω : fins ZFSet.omega.{u} ∈ M.carrier := fins_mem hω
  have hδO {F : ZFSet.{u}} : F ∈ fins O ∧ F ∈ K ↔ F ∈ fins δ := by
    constructor
    · rintro ⟨h1, h2⟩
      refine mem_fins.mpr ⟨fun x hx ↦ ZFSet.mem_inter.mpr ⟨?_, (mem_fins.mp h1).1 hx⟩,
        (mem_fins.mp h1).2⟩
      exact hm.countable_subset h2 (CccPrecaliber.isCountableIn_of_finite (hm.trans h2)
        (mem_fins.mp h1).2) hx
    · intro h1
      refine ⟨mem_fins.mpr ⟨fun x hx ↦ ?_, (mem_fins.mp h1).2⟩, fins_height_subset hm hR.base h1⟩
      exact (ZFSet.mem_inter.mp ((mem_fins.mp h1).1 hx)).2
  intro B hB hBe z hz hcl
  have hzM := hZ hz
  -- the sets of data
  let Ms := ZFSet.sep (fun x ↦ ∃ i ∈ items O, ∃ F ∈ fins O, x = ZFSet.pair i F ∧ ∃ σ ∈ stemSet,
    ∃ Y ∈ fins (patterns O), i = ZFSet.pair σ Y ∧ ∀ y ∈ Y, Misses O F y)
    (ZFSet.prod (items O) (fins O))
  have hMs : Ms ∈ M.carrier := by
    refine sep_mem_of_definable ?_ (prod_mem hIM hFM)
    unfold Misses
    tvdef
  let L := ZFSet.sep (fun i ↦ i ∈ K ∧ ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ fins ZFSet.omega,
    ∃ Y ∈ fins (patterns O), i = ZFSet.pair (ZFSet.pair n a) Y ∧ (∀ x ∈ a, x ∈ z ∧ x ∈ n) ∧
      ∀ x ∈ n, x ∈ z → x ∈ a) (items O)
  have hL : L ∈ M.carrier := sep_mem_of_definable (by tvdef) hIM
  let Ht := ZFSet.sep (fun i ↦ ∃ σ ∈ stemSet, ∃ Y ∈ fins (patterns O), i = ZFSet.pair σ Y ∧
    ∀ y ∈ Y, Shows O e h δ y) (items O)
  have hHt : Ht ∈ M.carrier := by
    refine sep_mem_of_definable ?_ hIM
    unfold Shows HitsAt
    tvdef
  have hMsm {σ Y F : ZFSet.{u}} (hi : ZFSet.pair σ Y ∈ items O) (hF : F ∈ fins O) :
      ZFSet.pair (ZFSet.pair σ Y) F ∈ Ms ↔ ∀ y ∈ Y, Misses O F y := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨-, i, -, F', -, h1, σ', -, Y', -, h2, h3⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact h3
    · intro h3
      have h4 := ZFSet.pair_mem_prod.mp hi
      exact ⟨⟨hi, hF⟩, _, hi, F, hF, rfl, σ, h4.1, Y, h4.2, rfl, h3⟩
  have hLm {σ Y : ZFSet.{u}} (hi : ZFSet.pair σ Y ∈ items O) :
      ZFSet.pair σ Y ∈ L ↔ Y ∈ K ∧ StemOf z σ := by
    rw [ZFSet.mem_sep, and_iff_right hi]
    constructor
    · rintro ⟨h1, n, hn, a, -, Y', -, h2, h3, h4⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨(hm.unpair h1).2, n, congrArg _ (ZFSet.ext fun x ↦ ?_)⟩
      rw [ZFSet.mem_inter]
      exact ⟨h3 x, fun h ↦ h4 x h.2 h.1⟩
    · rintro ⟨h1, h2⟩
      refine ⟨hm.pair (h2.mem hm h1) h1, ?_⟩
      obtain ⟨n, rfl⟩ := h2
      refine ⟨_, zfNat_mem_omega n, _, mem_fins.mpr ⟨fun x hx ↦ zfNat_subset_omega n
        (ZFSet.mem_inter.mp hx).2, (finite_zfNat n).subset fun x hx ↦ (ZFSet.mem_inter.mp hx).2⟩,
          Y, (ZFSet.pair_mem_prod.mp hi).2, rfl, fun x hx ↦ ZFSet.mem_inter.mp hx,
            fun x h3 h4 ↦ ZFSet.mem_inter.mpr ⟨h4, h3⟩⟩
  have hHtm {σ Y : ZFSet.{u}} (hi : ZFSet.pair σ Y ∈ items O) :
      ZFSet.pair σ Y ∈ Ht ↔ ∀ y ∈ Y, Shows O e h δ y := by
    rw [ZFSet.mem_sep, and_iff_right hi]
    constructor
    · rintro ⟨σ', -, Y', -, h2, h3⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact h3
    · intro h3
      have h4 := ZFSet.pair_mem_prod.mp hi
      exact ⟨σ, h4.1, Y, h4.2, rfl, h3⟩
  have hgood : GoodData (genericSubmodel P K G) (items O) (fins O) (growing O) Ms L Ht := by
    refine GoodData.extend H hG hPe hU hR.items hR.fins (growing_mem hm hR) hUK hb hpow hMs hL hHt
      ZFSet.sep_subset (fun i hi F hF ↦ finite_growing hi hF) ?_
    rw [← fins_eq hω]
    intro f hf hfs hfe hfc A hA
    have hfi {s i : ZFSet.{u}} (h : ZFSet.pair s i ∈ f) := (ZFSet.pair_mem_prod.mp (hfs h)).2
    suffices h : ∃ s σ Y, Y ∈ K ∧ ZFSet.pair s (ZFSet.pair σ Y) ∈ f ∧ s ⊆ A ∧ StemOf z σ ∧
        ∀ y ∈ Y, Shows O e h δ y by
      obtain ⟨s, σ, Y, hYK, h1, h2, h3, h4⟩ := h
      exact ⟨s, _, h1, h2, (hLm (hfi h1)).mpr ⟨hYK, h3⟩, (hHtm (hfi h1)).mpr h4⟩
    refine ht f hf hfs (fun s σ Y h1 F hF ↦ ?_) z hz (fun F hF A' hA' ↦ ?_) A hA
    · obtain ⟨i', h2, h3⟩ := hfe s _ h1 F hF
      obtain ⟨Y', rfl, -, h4⟩ := (mem_growing' (hfi h1) hF).mp h3
      exact ⟨Y', h2, h4⟩
    · obtain ⟨hF1, hF2⟩ := hδO.mpr hF
      obtain ⟨s, i, h1, h2, h3, h4⟩ := hfc F hF1 hF2 A' hA'
      obtain ⟨σ, -, Y, -, rfl⟩ := ZFSet.mem_prod.mp (hfi h1)
      obtain ⟨h5, h6⟩ := (hLm (hfi h1)).mp h3
      exact ⟨s, σ, Y, h5, h1, h2, h6, (hMsm (hfi h1) hF1).mp h4⟩
  suffices h : ∃ i ∈ B, i ∈ L ∧ i ∈ Ht by
    obtain ⟨i, hi, hiL, hiH⟩ := h
    obtain ⟨σ, -, Y, hY, rfl⟩ := ZFSet.mem_prod.mp (hBe.subset hi)
    obtain ⟨h1, h2⟩ := (hLm (hBe.subset hi)).mp hiL
    exact ⟨Y, H.sub hG h1, mem_zsect.mpr ⟨σ, h2, hi⟩, (mem_fins.mp hY).2,
      (hHtm (hBe.subset hi)).mp hiH⟩
  refine hgood B hB hBe.subset (fun i hi F hF ↦ ?_) fun F hF hFK ↦ ?_
  · obtain ⟨σ, -, Y, -, rfl⟩ := ZFSet.mem_prod.mp (hBe.subset hi)
    obtain ⟨Y', h1, h2⟩ := hBe.grow σ Y hi F hF
    exact ⟨_, h1, (mem_growing' (hBe.subset hi) hF).mpr ⟨Y', rfl, hBe.subset h1, h2⟩⟩
  · obtain ⟨Y, h1, h2, -, h3⟩ := hcl ⟨F, hδO.mp ⟨hF, H.ground hG hFK hR.fins hF⟩⟩
    obtain ⟨σ, hσ, h4⟩ := mem_zsect.mp h2
    have h5 := hBe.subset h4
    exact ⟨_, h4, (hLm h5).mpr ⟨H.ground hG h1 hR.sets (ZFSet.pair_mem_prod.mp h5).2, hσ⟩,
      (hMsm h5 hF).mpr fun y hy ↦ not_not.mp (h3 y hy)⟩

end TopologyByExample.GoodnessModels
