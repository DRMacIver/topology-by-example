/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Precaliber.Complex
public import TopologyByExample.Forcing.Precaliber.Core
import TopologyByExample.Forcing.PartitionForcing.Width

/-!
# Two applications of homogeneous sets in a transitive model

Let `M` be a transitive model without ccc complexes.

* `exists_centred`: among uncountably many conditions of a ccc poset, given by a definable
  relation, there are uncountably many of which any finitely many have a
  common lower bound.
* `exists_uniform`: if for uncountably many indices `β` sets `R β ⊆ ω` are given such that at
  each place `i` any finitely many of them have a common value, then uncountably many of them
  have a common value at every place. This is a simplification of the argument for Theorem 1.3 of
  S. Todorčević and B. Veličković, *Martin's axiom and partitions*, Compositio Math. 63 (1987).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.CccPrecaliber

open Forcing Forcing.TransitiveModel Forcing.FilterMiller
open TopologyByExample.Forcing.PartitionForcing (definable_hasInjectionIn)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Among uncountably many conditions of a ccc poset there are uncountably many of which any
finitely many have a common lower bound. -/
theorem exists_centred (hM : ¬ ExistsCccComplexIn M) (poset : ForcingPoset M)
    (hccc : HasCCC M poset) {E : ZFSet.{u}} (hE : E ∈ M) (hEu : ¬ IsCountableIn M E)
    {B : ZFSet.{u} → ZFSet.{u} → Prop}
    (hB : Definable2 M B) (h : ∀ x ∈ E, ∃ p ∈ poset.P, B x p) :
    ∃ X ∈ M, X ⊆ E ∧ ¬ IsCountableIn M X ∧ ∀ F ∈ finSubsetsIn M E, F ⊆ X →
      ∃ u ∈ poset.P, ∀ x ∈ F, ∃ p ∈ poset.P, B x p ∧ poset.Le u p := by
  have hPM := poset.P_mem
  have hleM := poset.le_mem
  obtain ⟨S, hS, hSf, hSB⟩ := exists_selector_of_definable hE hPM hB h
  have hSfn := isFunction_of_isFunc hSf
  have hSp {x : ZFSet.{u}} (hx : x ∈ E) : ZFSet.pair x (apply S x) ∈ S :=
    pair_apply_mem hSfn ((dom_eq_of_isFunc hSf).symm ▸ hx)
  let Bd (F v : ZFSet.{u}) : Prop := ∀ x ∈ F, ∃ p ∈ poset.P, ZFSet.pair x p ∈ S ∧
    ZFSet.pair v p ∈ poset.le
  have hBd : Definable2 M Bd := by tvdef
  let Good (F : ZFSet.{u}) : Prop := ∃ v ∈ poset.P, Bd F v
  have hGood : Definable1 M Good := by tvdef [hBd]
  obtain ⟨X, hX, hXE, hXu, hXg⟩ := exists_homogeneous hM hE hEu hGood
    (fun F _ G _ hFG ⟨v, hv, hvG⟩ ↦ ⟨v, hv, fun x hx ↦ hvG x (hFG hx)⟩)
    (fun x hx ↦ by
      have hp := apply_mem_codomain hSf hx
      refine ⟨_, hp, fun y hy ↦ ⟨_, hp, ?_, poset.le_refl _ hp⟩⟩
      rw [ZFSet.mem_singleton.mp hy]
      exact hSp hx)
    (by
      intro 𝒜 h𝒜 h𝒜E h𝒜g h𝒜u
      by_contra! hno
      obtain ⟨T, hT, hTf, hTB⟩ := exists_selector_of_definable h𝒜 hPM hBd h𝒜g
      have hTfn := isFunction_of_isFunc hTf
      have hTp {F : ZFSet.{u}} (hF : F ∈ 𝒜) : ZFSet.pair F (apply T F) ∈ T :=
        pair_apply_mem hTfn ((dom_eq_of_isFunc hTf).symm ▸ hF)
      have hinc : ∀ F ∈ 𝒜, ∀ G ∈ 𝒜, F ≠ G → poset.Incompat (apply T F) (apply T G) := by
        rintro F hF G hG hne ⟨r, hr, h1, h2⟩
        refine hno F hF G hG hne ⟨r, hr, fun x hx ↦ ?_⟩
        rcases ZFSet.mem_union.mp hx with hx | hx
        · obtain ⟨p, hp, hxp, hl⟩ := hTB F hF x hx
          exact ⟨p, hp, hxp, poset.le_trans h1 hl⟩
        · obtain ⟨p, hp, hxp, hl⟩ := hTB G hG x hx
          exact ⟨p, hp, hxp, poset.le_trans h2 hl⟩
      let W := ZFSet.sep (fun p ↦ ∃ F ∈ 𝒜, ZFSet.pair F p ∈ T) poset.P
      have hW : W ∈ M := sep_mem_of_definable (by tvdef) hPM
      have hWc : IsCountableIn M W := by
        refine hccc W hW ⟨ZFSet.sep_subset, fun p hp q hq hne ↦ ?_⟩
        obtain ⟨-, F, hF, hFp⟩ := ZFSet.mem_sep.mp hp
        obtain ⟨-, G, hG, hGq⟩ := ZFSet.mem_sep.mp hq
        rw [← apply_eq_of_mem hTfn hFp, ← apply_eq_of_mem hTfn hGq] at hne ⊢
        exact hinc F hF G hG fun h ↦ hne (by rw [h])
      refine h𝒜u (isCountableIn_of_injective (R := fun p F ↦ ZFSet.pair F p ∈ T) h𝒜 hW hWc
        (by tvdef) (fun F hF ↦ ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_codomain hTf hF, F, hF, hTp hF⟩,
          hTp hF⟩) fun p hp F hF G hG h1 h2 ↦ ?_)
      by_contra hne
      refine hinc F hF G hG hne ?_
      rw [apply_eq_of_mem hTfn h1, apply_eq_of_mem hTfn h2]
      exact .refl (ZFSet.mem_sep.mp hp).1)
  refine ⟨X, hX, hXE, hXu, fun F hF hFX ↦ ?_⟩
  obtain ⟨v, hv, hvF⟩ := hXg F hF hFX
  refine ⟨v, hv, fun x hx ↦ ?_⟩
  obtain ⟨p, hp, hxp, hl⟩ := hvF x hx
  exact ⟨p, hp, apply_eq_of_mem hSfn hxp ▸ hSB x (hXE (hFX hx)), hl⟩

/-- Common values at every place for uncountably many sets of natural numbers. -/
theorem exists_uniform (hM : ¬ ExistsCccComplexIn M) {E : ZFSet.{u}} (hE : E ∈ M)
    (hEu : ¬ IsCountableIn M E) {R : ZFSet.{u} → Set ℕ}
    (hR : Definable2 M (fun x n ↦ de ℕ n ∈ R x))
    (hfin : ∀ F ∈ finSubsetsIn M E, ∀ i, ∃ v, ∀ β ∈ F, Nat.pair i v ∈ R β) :
    ∃ X ∈ M, X ⊆ E ∧ ¬ IsCountableIn M X ∧ ∀ i, ∃ v, ∀ β ∈ X, Nat.pair i v ∈ R β := by
  classical
  have hRm {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {a : (ℕ → ZFSet.{u}) → ℕ} (ht : DefTerm M t)
      (ha : FilterMiller.Term M a) : DefinablePred M (fun ρ ↦ a ρ ∈ R (t ρ)) :=
    mixed (Q := fun x n ↦ n ∈ R x) hR ht ha
  let Good (F : ZFSet.{u}) : Prop := ∀ k i, (∃ S ∈ M, S ⊆ F ∧
    (∀ n ∈ (ZFSet.omega : ZFSet.{u}), de ℕ n = i + 1 + 1 → HasInjectionIn M n S) ∧
    ∀ x ∈ S, ∀ y ∈ S, ¬ x = y → ∃ m, m < k ∧ ¬ (m ∈ R x ↔ m ∈ R y)) →
      ∃ v, Nat.pair i v < k ∧ ∀ β ∈ F, Nat.pair i v ∈ R β
  have hGood : Definable1 M Good := by tvdef [hRm, definable_hasInjectionIn]
  have good_iff {F : ZFSet.{u}} (hF : F ∈ finSubsetsIn M E) :
      Good F ↔ TraceGood R (fset F) := by
    have hFf := finite_of_mem_finSubsetsIn hE hF
    have hFm := ((mem_finSubsetsIn hE).mp hF).1
    refine forall_congr' fun k ↦ forall_congr' fun i ↦ imp_congr ⟨?_, ?_⟩ ?_
    · rintro ⟨S, hS, hSF, hc, hs⟩
      have hSf : {x | x ∈ S}.Finite := hFf.subset fun x hx ↦ hSF hx
      refine ⟨fset S, fun x hx ↦ (mem_fset hFf).mpr (hSF ((mem_fset hSf).mp hx)), ?_, ?_⟩
      · exact (hasInjectionIn_zfNat_iff hS hSf _).mp (hc _ (zfNat_mem_omega (i + 2))
          (nt_zfNat (i + 2)))
      · intro x hx y hy hne
        exact hs x ((mem_fset hSf).mp hx) y ((mem_fset hSf).mp hy) hne
    · rintro ⟨S, hS, hc, hs⟩
      obtain ⟨S', hS', hm⟩ := exists_finite_mem hFm S fun x hx ↦ (mem_fset hFf).mp (hS hx)
      obtain ⟨h1, h2, -⟩ := (mem_finSubsetsIn hFm).mp hS'
      have hSf : {x | x ∈ S'}.Finite := hFf.subset fun x hx ↦ h2 hx
      have he : fset S' = S := Finset.ext fun x ↦ (mem_fset hSf).trans (hm x)
      refine ⟨S', h1, h2, fun n hn hni ↦ ?_, fun x hx y hy hne ↦
        hs x ((hm x).mp hx) y ((hm y).mp hy) hne⟩
      rw [← zfNat_nt hn, hasInjectionIn_zfNat_iff h1 hSf, he]
      exact (show nt n = i + 1 + 1 from hni) ▸ hc
    · exact exists_congr fun v ↦ and_congr_right fun _ ↦ forall_congr' fun β ↦
        imp_congr (mem_fset hFf).symm Iff.rfl
  let Q (F : ZFSet.{u}) (N : ℕ) : Prop := ∃ n c, N = Nat.pair n c ∧
    (∀ x ∈ (ZFSet.omega : ZFSet.{u}), HasInjectionIn M x F → ∀ i, i ≤ 2 * de ℕ x →
      ∃ v, Nat.pair i v < n ∧ ∀ β ∈ F, Nat.pair i v ∈ R β) ∧
    (∀ β ∈ F, ∃ t, t ∈ fs c ∧ ∀ m, m ∈ fs t ↔ m < n ∧ m ∈ R β) ∧
    ∀ t, t ∈ fs c → ∃ β ∈ F, ∀ m, m ∈ fs t ↔ m < n ∧ m ∈ R β
  have hQ : Definable2 M (fun F N ↦ Q F (de ℕ N)) := by
    tvdef [hRm, definable_hasInjectionIn]
  obtain ⟨X, hX, hXE, hXu, hXg⟩ := exists_homogeneous hM hE hEu hGood
    (fun F hF G hG hFG h ↦ (good_iff hF).mpr (((good_iff hG).mp h).mono fun x hx ↦
      (mem_fset_fin hE hG).mpr (hFG ((mem_fset_fin hE hF).mp hx))))
    (fun x hx ↦ by
      obtain ⟨F, hF, hm⟩ := exists_finite_mem hE {x} (by simpa using hx)
      have he : F = {x} := ZFSet.ext fun y ↦ by simp [hm]
      subst he
      have h := traceGood_singleton (R := R) x
      rw [good_iff hF]
      convert h
      ext y
      rw [mem_fset_fin hE hF, hm])
    (by
      intro 𝒜 h𝒜 h𝒜E h𝒜g h𝒜u
      obtain ⟨N, hNM, hN⟩ := exists_uncountable_piece h𝒜 h𝒜u hQ (by
        intro F hF
        have hFf := finite_of_mem_finSubsetsIn hE (h𝒜E hF)
        have hFm := trans h𝒜 hF
        choose v hv using hfin F (h𝒜E hF)
        let n := (Finset.range (2 * (fset F).card + 1)).sup (fun i ↦ Nat.pair i (v i)) + 1
        let tr (β : ZFSet.{u}) : Finset ℕ := (Finset.range n).filter (· ∈ R β)
        refine ⟨_, n, code ((fset F).image fun β ↦ code (tr β)), rfl, ?_, ?_, ?_⟩
        · intro x hx hxF i hi
          rw [← zfNat_nt hx, hasInjectionIn_zfNat_iff hFm hFf] at hxF
          have hi' : i ≤ 2 * nt x := hi
          refine ⟨v i, Nat.lt_succ_of_le (Finset.le_sup (f := fun i ↦ Nat.pair i (v i))
            (Finset.mem_range.mpr (by omega))), hv i⟩
        · intro β hβ
          refine ⟨code (tr β), ?_, fun m ↦ ?_⟩
          · rw [fs_code]
            exact Finset.mem_image_of_mem _ ((mem_fset hFf).mpr hβ)
          · rw [fs_code, Finset.mem_filter, Finset.mem_range]
        · intro t ht
          rw [fs_code] at ht
          obtain ⟨β, hβ, rfl⟩ := Finset.mem_image.mp ht
          refine ⟨β, (mem_fset hFf).mp hβ, fun m ↦ ?_⟩
          rw [fs_code, Finset.mem_filter, Finset.mem_range])
      obtain ⟨F, hF, G, hG, hne⟩ := exists_ne_of_uncountable hNM hN
      obtain ⟨hF, n, c, hNF, hF1, hF2, hF3⟩ := ZFSet.mem_sep.mp hF
      obtain ⟨hG, n', c', hNG, hG1, hG2, hG3⟩ := ZFSet.mem_sep.mp hG
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp (hNF.symm.trans hNG)
      have mF {x : ZFSet.{u}} := mem_fset_fin (x := x) hE (h𝒜E hF)
      have mG {x : ZFSet.{u}} := mem_fset_fin (x := x) hE (h𝒜E hG)
      have card {F : ZFSet.{u}} (hF : F ∈ 𝒜) (i : ℕ) (hi : i ≤ 2 * (fset F).card)
          (h : ∀ x ∈ (ZFSet.omega : ZFSet.{u}), HasInjectionIn M x F → ∀ i, i ≤ 2 * de ℕ x →
            ∃ v, Nat.pair i v < n ∧ ∀ β ∈ F, Nat.pair i v ∈ R β) :
          ∃ v, Nat.pair i v < n ∧ ∀ β ∈ fset F, Nat.pair i v ∈ R β := by
        obtain ⟨v, hv, hb⟩ := h _ (zfNat_mem_omega (fset F).card)
          ((hasInjectionIn_zfNat_iff (trans h𝒜 hF) (finite_of_mem_finSubsetsIn hE (h𝒜E hF)) _).mpr
          le_rfl)
          i (hi.trans_eq (congrArg (2 * ·) (nt_zfNat _).symm))
        exact ⟨v, hv, fun β hβ ↦ hb β ((mem_fset_fin hE (h𝒜E hF)).mp hβ)⟩
      refine ⟨F, hF, G, hG, hne, (good_iff (union_mem_finSubsetsIn hE (h𝒜E hF) (h𝒜E hG))).mpr ?_⟩
      have h := TraceGood.union (n := n) ((good_iff (h𝒜E hF)).mp (h𝒜g F hF))
        (fun i hi ↦ card hF i hi hF1) (fun i hi ↦ card hG i hi hG1)
        (fun β hβ ↦ by
          obtain ⟨t, ht, h⟩ := hF2 β (mF.mp hβ)
          obtain ⟨γ, hγ, h'⟩ := hG3 t ht
          refine ⟨γ, mG.mpr hγ, fun m hm ↦ ?_⟩
          have h1 := h m
          have h2 := h' m
          simp only [hm, true_and] at h1 h2
          exact h1.symm.trans h2)
        (fun β hβ ↦ by
          obtain ⟨t, ht, h⟩ := hG2 β (mG.mp hβ)
          obtain ⟨γ, hγ, h'⟩ := hF3 t ht
          refine ⟨γ, mF.mpr hγ, fun m hm ↦ ?_⟩
          have h1 := h m
          have h2 := h' m
          simp only [hm, true_and] at h1 h2
          exact h1.symm.trans h2)
      convert h
      ext x
      rw [mem_fset_fin hE (union_mem_finSubsetsIn hE (h𝒜E hF) (h𝒜E hG)), Finset.mem_union, mF, mG,
        ZFSet.mem_union])
  refine ⟨X, hX, hXE, hXu, fun i ↦ ?_⟩
  have hrep (T : Finset ZFSet.{u}) (hT : (T : Set ZFSet.{u}) ⊆ {x | x ∈ X}) :
      ∃ F ∈ finSubsetsIn M E, F ⊆ X ∧ fset F = T := by
    obtain ⟨F, hF, hm⟩ := exists_finite_mem hE T fun x hx ↦ hXE (hT hx)
    exact ⟨F, hF, fun x hx ↦ hT ((hm x).mp hx),
      Finset.ext fun x ↦ (mem_fset_fin hE hF).trans (hm x)⟩
  refine TraceGood.exists_common (R := R) (X := {x | x ∈ X}) (fun T hT ↦ ?_) (fun T hT i ↦ ?_) i
  · obtain ⟨F, hF, hFX, rfl⟩ := hrep T hT
    exact (good_iff hF).mp (hXg F hF hFX)
  · obtain ⟨F, hF, hFX, rfl⟩ := hrep T hT
    obtain ⟨v, hv⟩ := hfin F hF i
    exact ⟨v, fun β hβ ↦ hv β ((mem_fset_fin hE hF).mp hβ)⟩

end TopologyByExample.CccPrecaliber
