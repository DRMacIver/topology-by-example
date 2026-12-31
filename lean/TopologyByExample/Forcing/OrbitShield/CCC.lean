/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitShield.Guard
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Preservation.GroundSubset
import TopologyByExample.Forcing.Combinatorics.UncountableFamilies
import TopologyByExample.Forcing.Definability.Choice

/-!
# Compatibility after restriction to a Cohen real

An uncountable family in the extension has an uncountable ground subfamily.
Below a given Cohen condition, thin this subfamily to make all the positive
labels agree on the finitely many decided bits. Two members can now be made
compatible by putting zeros on the finitely many undecided intersections.
We allow the pair to be chosen subject to an additional ground relation.

This is the Cohen argument of the tower construction in
`TopologyByExample.Forcing.NSVTower.ChainCondition` with a finite set of labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitShield

open TransitiveModel

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {I X Y n e t p q : ZFSet.{u}}

local notation "C" => cohenPoset M.carrier (zfNat 1) (trans omega_mem (zfNat_mem_omega 1))

private def Ready (X Y n t p q : ZFSet.{u}) : Prop :=
  ∀ i ∈ n, ∀ k ∈ ZFSet.omega, ZFSet.pair i k ∈ apply X p → ZFSet.pair i k ∈ apply Y q →
    ZFSet.pair i k ∈ apply X q ∨ ZFSet.pair (ZFSet.pair ∅ k) (zfNat 0) ∈ t

private theorem Ready.fits (h : Ready X Y n t p q) (hG : IsGeneric C G) (ht : t ∈ G) :
    Fits X Y n (cohenReal1 M hG) p q := by
  intro i hi m hm h₁ h₂
  rcases h i hi m ((mem_cohenReal1_iff M hG).mp hm).1 h₁ h₂ with h' | h'
  exacts [.inl h', (not_mem_cohenReal1_of_zero M hG ht h' hm).elim]

private def hits (X Y p q : ZFSet.{u}) : Set ZFSet.{u} :=
  {k | ∃ i, ZFSet.pair i k ∈ apply X p ∧ ZFSet.pair i k ∈ apply Y q}

private theorem finite_hits (h : Set.Finite {z | z ∈ apply X p ∧ z ∈ apply Y q}) :
    (hits X Y p q).Finite := by
  let f (r : ZFSet.{u} × ZFSet.{u}) := ZFSet.pair r.1 r.2
  have hi : Function.Injective f := fun _ _ h ↦
    Prod.ext (ZFSet.pair_inj.mp h).1 (ZFSet.pair_inj.mp h).2
  refine ((h.preimage hi.injOn).image Prod.snd).subset ?_
  rintro k ⟨i, hi⟩
  exact ⟨(i, k), hi, rfl⟩

private theorem finite_product {D : ZFSet.{u}} (hn : Set.Finite {i | i ∈ n})
    (hd : Set.Finite {i | i ∈ D}) : Set.Finite {z | z ∈ ZFSet.prod n D} := by
  refine ((hn.prod hd).image fun r ↦ ZFSet.pair r.1 r.2).subset ?_
  intro z hz
  obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ⟨(i, j), ⟨hi, hj⟩, rfl⟩

/-- Simultaneous compatibility with an additional ground relation. This version
allows a ground family of conditions with repetitions. -/
theorem Guard.exists_compatible (hG : IsGeneric C G) {P : ForcingPoset (M.extend _ hG).carrier}
    (h : Guard M.carrier X Y n (cohenReal1 M hG) P)
    (hI : I ∈ M.carrier) (hu : ¬ IsCountableIn M.carrier I) (he : e ∈ M.carrier)
    (hf : ZFSet.IsFunc I P.P e) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Definable2 M.carrier R) (hd : ∀ J ∈ M.carrier, J ⊆ I →
      ¬ IsCountableIn M.carrier J → ∃ a ∈ J, ∃ b ∈ J, a ≠ b ∧ R a b) :
    ∃ a ∈ I, ∃ b ∈ I, a ≠ b ∧ R a b ∧ P.Compat (apply e a) (apply e b) := by
  have hx := h.x_mem
  have hy := h.y_mem
  have hn := h.index
  have h0 := empty_mem M.carrier
  have h1 := trans (M := M.carrier) omega_mem (zfNat_mem_omega 1)
  have hω := omega_mem (M := M.carrier)
  let A (t : ZFSet.{u}) := ∃ a ∈ I, ∃ b ∈ I, a ≠ b ∧ R a b ∧
    Ready X Y n t (apply e a) (apply e b) ∧ Ready X Y n t (apply e b) (apply e a)
  have hA : Definable1 M.carrier A := by
    unfold A Ready
    have hz := trans (M := M.carrier) omega_mem (zfNat_mem_omega 0)
    zfdef [hr]
  obtain ⟨t, ht, ht'⟩ := hG.meets_dense (ZFSet.sep A (C).P)
    (sep_mem_of_definable hA (C).P_mem) fun t ht ↦ by
      obtain ⟨htM, -, -, htfin⟩ := (mem_cohenPoset_P h1).mp ht
      have hm := dom_mem htM
      let D := ZFSet.sep (fun k ↦ ZFSet.pair ∅ k ∈ dom t) ZFSet.omega
      have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef) hω
      have hDf : Set.Finite {k | k ∈ D} := Set.Finite.of_finite_image
        (htfin.finite.subset (by
          rintro _ ⟨k, hk, rfl⟩
          exact (ZFSet.mem_sep.mp hk).2)) fun _ _ _ _ he ↦ (ZFSet.pair_inj.mp he).2
      have hE := prod_mem hn hD
      have hEf := finite_product h.finite hDf
      obtain ⟨J, hJ, hs, hJu, hc⟩ :=
        exists_uncountable_constant hI hE
          (isCountableIn_of_isFiniteIn hE (isFiniteIn_of_finite hE hEf)) hu
          (Φ := fun a z ↦ z ∈ apply X (apply e a)) (by zfdef)
          (fun _ _ ↦ hEf.subset fun _ hz ↦ hz.1)
      obtain ⟨a, ha, b, hb, hab, hr⟩ := hd J hJ hs hJu
      have hl := apply_mem_codomain hf (hs ha)
      have hr' := apply_mem_codomain hf (hs hb)
      let F := hits X Y (apply e a) (apply e b) ∪ hits X Y (apply e b) (apply e a)
      have hF : F.Finite := (finite_hits (h.cross _ hl _ hr')).union
        (finite_hits (h.cross _ hr' _ hl))
      obtain ⟨r, hrc, hrt, hz⟩ := exists_cohenPoset_one_extension h1 ht
        (zfNat_mem_iff.mpr two_pos : zfNat 0 ∈ zfNat 2)
        (F := {k | k ∈ F ∧ k ∈ ZFSet.omega ∧ ZFSet.pair ∅ k ∉ dom t})
        (hF.subset fun _ hk ↦ hk.1) (fun _ hk ↦ hk.2)
      have ready (a b : ZFSet.{u}) (ha : a ∈ J) (hb : b ∈ J)
          (hs : hits X Y (apply e a) (apply e b) ⊆ F) :
          Ready X Y n r (apply e a) (apply e b) := by
        intro i hi k hk hx hy
        by_cases ht : ZFSet.pair ∅ k ∈ dom t
        · exact .inl (hc a ha b hb _ (ZFSet.pair_mem_prod.mpr
            ⟨hi, ZFSet.mem_sep.mpr ⟨hk, ht⟩⟩) hx)
        · exact .inr (hz k ⟨hs ⟨i, hx, hy⟩, hk, ht⟩)
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrc, a, hs ha, b, hs hb, hab, hr,
        ready a b ha hb Set.subset_union_left, ready b a hb ha Set.subset_union_right⟩, hrt⟩
  obtain ⟨a, ha, b, hb, hab, hr, h₁, h₂⟩ := (ZFSet.mem_sep.mp ht').2
  exact ⟨a, ha, b, hb, hab, hr, h.compat _ (apply_mem_codomain hf ha)
    _ (apply_mem_codomain hf hb) (h₁.fits hG ht) (h₂.fits hG ht)⟩

/-- Restricting the ground labels to a Cohen real ensures the countable chain condition. -/
theorem Shield.ccc (hG : IsGeneric C G) {P : ForcingPoset (M.extend _ hG).carrier}
    (h : Shield M.carrier (cohenReal1 M hG) P) : HasCCC (M.extend _ hG).carrier P := by
  obtain ⟨X, Y, n, h⟩ := h
  intro A hA ha
  by_contra hu
  obtain ⟨I, hI, hs, hi⟩ := exists_ground_subset_of_countable M cohenPoset_one_isCountableIn
    hG hA h.domain ha.1 hu
  obtain ⟨e, he, hf, hid⟩ := exists_selector_of_definable hI h.domain
    (P := fun i p ↦ p = i) (by zfdef) fun i hi ↦ ⟨i, ha.1 (hs hi), rfl⟩
  obtain ⟨a, h₁, b, h₂, hne, -, hc⟩ :=
    h.exists_compatible hG hI hi he hf (R := fun _ _ ↦ True) (by zfdef) fun J hJ _ hj ↦ by
      obtain ⟨a, h₁, b, h₂, hne⟩ := (show Set.Infinite {a | a ∈ J} from
        fun h ↦ hj (isCountableIn_of_isFiniteIn hJ (isFiniteIn_of_finite hJ h))).nontrivial
      exact ⟨a, h₁, b, h₂, hne, trivial⟩
  rw [hid a h₁, hid b h₂] at hc
  exact ha.2 a (hs h₁) b (hs h₂) hne hc

end TopologyByExample.Forcing.OrbitShield
