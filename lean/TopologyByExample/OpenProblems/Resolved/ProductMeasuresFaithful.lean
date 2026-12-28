/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProductMeasuresControl
public import TopologyByExample.OpenProblems.Resolved.ProductMeasuresReflect
public import TopologyByExample.OpenProblems.Resolved.ProductMeasuresModel
public import TopologyByExample.Forcing.CohenSymmetry.Coding

/-!
# Finite control in the universe

In the universe of all sets the internal principle of finite control is the ordinary one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.FiniteControl

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry

variable {J : Type} {s : ZFSet.{0}} (e : Coding J s)

private theorem small_iff (t : Finset J) (k : ℕ) :
    HasInjectionIn Set.univ (e.image ↑t) (zfNat k) ↔ t.card ≤ k := by
  have h : {x | x ∈ e.image ↑t} = e.enc '' ↑t := by
    ext x
    exact ZFSet.mem_range.trans ⟨fun ⟨y, h⟩ ↦ ⟨y, y.property, h⟩, fun ⟨y, hy, h⟩ ↦ ⟨⟨y, hy⟩, h⟩⟩
  rw [FanReflection.hasInjectionIn_zfNat (Set.mem_univ _), h, Set.ncard_image_of_injective _ e.inj,
    Set.ncard_coe_finset, and_iff_right (t.finite_toSet.image _)]

private theorem exists_finset {t : ZFSet.{0}} (hts : t ⊆ s) (ht : {x | x ∈ t}.Finite) :
    ∃ t' : Finset J, e.image ↑t' = t := by
  have h : (e.pre t).Finite := ht.preimage e.inj.injOn
  exact ⟨h.toFinset, by rw [h.coe_toFinset, e.image_pre hts]⟩

private theorem image_mono {A B : Set J} : e.image A ⊆ e.image B ↔ A ⊆ B := by
  constructor
  · exact fun h x hx ↦ e.mem_image.mp (h (e.mem_image.mpr hx))
  · intro h x hx
    obtain ⟨y, rfl⟩ := ZFSet.mem_range.mp hx
    exact e.mem_image.mpr (h y.property)

include e in
private theorem controlled_of_in (h : ControlledIn Set.univ s) : Controlled J := by
  classical
  intro F
  let T := ZFSet.range fun p : J × Set J ↦
    ZFSet.pair (ZFSet.pair (e.enc p.1) (e.image p.2)) (zfNat (F p.1 p.2))
  have hT {x z v} (hm : ZFSet.pair (ZFSet.pair (e.enc x) (e.image z)) v ∈ T) :
      v = zfNat (F x z) := by
    obtain ⟨⟨x', z'⟩, he⟩ := ZFSet.mem_range.mp hm
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h1
    cases e.inj h2
    cases e.power.inj h3
    rfl
  obtain ⟨R, -, hR, h⟩ := h T (Set.mem_univ _) fun x hx z _ hz ↦ by
    obtain ⟨x, rfl⟩ := e.onto x hx
    refine ⟨_, zfNat_mem_omega (F x (e.pre z)), ZFSet.mem_range.mpr ⟨(x, e.pre z), ?_⟩⟩
    simp only [e.image_pre hz]
  have hR' (x : J) (k : ℕ) : ∃ (E : ZFSet.{0}) (n : ℕ), IsFiniteIn Set.univ E ∧
      ZFSet.pair (ZFSet.pair (e.enc x) (zfNat k)) (ZFSet.pair E (zfNat n)) ∈ R := by
    obtain ⟨E, _, m, hm, hE, h⟩ := hR _ (e.mem x) _ (zfNat_mem_omega k)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨E, n, hE, h⟩
  choose E n hE hER using hR'
  refine ⟨fun x k ↦ e.pre (E x k), n, fun x k ↦ e.pre_finite (hE x k),
    fun x y k l t a h1 h2 h3 h4 ↦ ?_⟩
  obtain ⟨z, -, hzs, hz, ⟨v, -, hv, hvT⟩, ⟨w, -, hw, hwT⟩⟩ :=
    h _ (e.mem x) _ (e.mem y) _ (zfNat_mem_omega k) _ (zfNat_mem_omega l) (E x k) (Set.mem_univ _)
      (E y l) (Set.mem_univ _) _ (zfNat_mem_omega (n x k)) _ (zfNat_mem_omega (n y l)) (hER x k)
      (hER y l) (zfNat_subset_iff.mpr h1) (e.image ↑t) (Set.mem_univ _) (e.image_sub _)
      ((small_iff e t l).mpr h3) (fun c _ hct hcE ↦ by
        obtain ⟨c, rfl⟩ := exists_finset e (hct.trans (e.image_sub _))
          ((t.finite_toSet.image e.enc).subset fun x hx ↦ by
            obtain ⟨y, rfl⟩ := ZFSet.mem_range.mp (hct hx)
            exact ⟨y, y.property, rfl⟩)
        exact (small_iff e c k).mpr (h4 c (Finset.coe_subset.mp ((image_mono e).mp hct))
          fun i hi ↦ hcE (e.mem_image.mpr hi)))
      (e.image ↑a) (Set.mem_univ _) ((image_mono e).mpr (Finset.coe_subset.mpr h2))
  rw [← e.image_pre hzs] at hvT hwT
  rw [hT hvT, zfNat_subset_iff] at hv
  rw [hT hwT, zfNat_subset_iff] at hw
  exact ⟨e.pre z, fun i hi ↦ (hz _ (e.mem_image.mpr hi)).trans e.mem_image, hv, hw⟩

include e in
private theorem in_of_controlled (h : Controlled J) : ControlledIn Set.univ s := by
  classical
  intro T _ hT
  have hF (x : J) (z : Set J) : ∃ v : ℕ,
      ZFSet.pair (ZFSet.pair (e.enc x) (e.image z)) (zfNat v) ∈ T := by
    obtain ⟨v, hv, h⟩ := hT _ (e.mem x) (e.image z) (Set.mem_univ _) (e.image_sub z)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hv
    exact ⟨n, h⟩
  choose F hF using hF
  obtain ⟨E, n, hE, h⟩ := h F
  let R := ZFSet.range fun p : J × ℕ ↦ ZFSet.pair (ZFSet.pair (e.enc p.1) (zfNat p.2))
    (ZFSet.pair (e.image (E p.1 p.2)) (zfNat (n p.1 p.2)))
  have hR {x k E' m} (hm : ZFSet.pair (ZFSet.pair (e.enc x) (zfNat k)) (ZFSet.pair E' m) ∈ R) :
      E' = e.image (E x k) ∧ m = zfNat (n x k) := by
    obtain ⟨⟨x', k'⟩, he⟩ := ZFSet.mem_range.mp hm
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp h1
    cases e.inj h3
    cases zfNat_injective h4
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨rfl, rfl⟩
  refine ⟨R, Set.mem_univ _, fun x hx k hk ↦ ?_, ?_⟩
  · obtain ⟨x, rfl⟩ := e.onto x hx
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨_, Set.mem_univ _, _, zfNat_mem_omega (n x k), e.image_finite (hE x k),
      ZFSet.mem_range.mpr ⟨(x, k), rfl⟩⟩
  intro x hx y hy k hk l hl E' _ E'' _ m _ m' _ h1 h2 h3 t _ hts htl hc a _ hat
  obtain ⟨x, rfl⟩ := e.onto x hx
  obtain ⟨y, rfl⟩ := e.onto y hy
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  obtain ⟨rfl, rfl⟩ := hR h1
  obtain ⟨rfl, rfl⟩ := hR h2
  have htf := ((FanReflection.hasInjectionIn_zfNat (Set.mem_univ _)).mp htl).1
  obtain ⟨a, rfl⟩ := exists_finset e (hat.trans hts) (htf.subset fun _ hx ↦ hat hx)
  obtain ⟨t, rfl⟩ := exists_finset e hts htf
  obtain ⟨z, hz, hv, hw⟩ := h x y k l t a (zfNat_subset_iff.mp h3)
    (Finset.coe_subset.mp ((image_mono e).mp hat)) ((small_iff e t l).mp htl) fun c hct hcE ↦
      (small_iff e c k).mp (hc _ (Set.mem_univ _) ((image_mono e).mpr (Finset.coe_subset.mpr hct))
        ((image_mono e).mpr hcE))
  refine ⟨e.image z, Set.mem_univ _, e.image_sub z, fun i hi ↦ ?_,
    ⟨_, zfNat_mem_omega _, zfNat_subset_iff.mpr hv, hF x z⟩,
    ⟨_, zfNat_mem_omega _, zfNat_subset_iff.mpr hw, hF y z⟩⟩
  obtain ⟨⟨i, hit⟩, rfl⟩ := ZFSet.mem_range.mp hi
  exact e.mem_image.trans ((hz i (Finset.mem_coe.mp hit)).trans e.mem_image.symm)

/-- The internal principle, read in the universe, is the ordinary one. -/
theorem faithful : PrincipleIn (Set.univ : Set ZFSet.{0}) ↔ Principle := by
  constructor
  · intro h J
    have hinj : Function.Injective fun x : J ↦ (Ordinal.typein WellOrderingRel x).toZFSet :=
      Ordinal.toZFSet_injective.comp (Ordinal.typein_injective _)
    let e := Coding.ofInjection hinj
    obtain ⟨L, -, ⟨f, -, hf⟩, hL⟩ := h (ZFSet.range fun x : J ↦
      (Ordinal.typein WellOrderingRel x).toZFSet) (Set.mem_univ _)
    let d := Coding.small L
    have hm (x : J) : ∃ y, d.enc y = apply f (e.enc x) :=
      d.onto _ (apply_mem_codomain hf.1 (e.mem x))
    choose g hg using hm
    refine (controlled_of_in d hL).of_injective (f := g) fun x y hxy ↦ ?_
    exact e.inj (hf.apply_inj (e.mem x) (e.mem y) (by rw [← hg, ← hg, hxy]))
  · exact fun h A _ ↦ ⟨A, Set.mem_univ _, hasInjectionIn_refl (Set.mem_univ _),
      in_of_controlled (Coding.small A) (h _)⟩

end TopologyByExample.OpenProblems.Resolved.FiniteControl
