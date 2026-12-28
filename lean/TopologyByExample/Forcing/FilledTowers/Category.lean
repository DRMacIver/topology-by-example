/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Coding
public import TopologyByExample.Forcing.FilledTowers.Order
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.FilledTowers.Martin
import TopologyByExample.Forcing.FilledTowers.Permutations
import TopologyByExample.Forcing.TowerAutomorphisms.Category

/-!
# The uniformity of the meagre ideal after a mixed iteration

If tower forcings are used at all stages which are not successors, then in the last model `non(ℳ)`
is larger than `ℵ₁`. For a family of `ℵ₁` sets of natural numbers belongs to an earlier stage, and
two later consecutive permutations of the tower define a meagre set which contains the family.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel IndependentSplitting PartitionTight Encodable Tower

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {G : Set ZFSet.{u}} {β ζ : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

include hG in
/-- There are infinitely many places at which a permutation takes a value taken earlier by the
preceding permutation. -/
theorem exists_match_lt (ok : D.Ok N.carrier) (ht : IsTower D B) (hζT : ζ ∈ D.T)
    (hβ : D.Prev ζ β) (m : ℕ) :
    ∃ i, m ≤ i ∧ ∃ j, j < i ∧ ∃ y, tow D G ζ i y ∧ tow D G β j y := by
  obtain ⟨f, hf⟩ := exists_perm ok ht hG hβ.1
  have hi := B.index_lt (ok.T_sub hζT)
  have hA := arithClosed_reals (V := St hG hi)
  obtain ⟨Q, hQ, hQf⟩ := exists_ar_pair hA (tow_mem_stage hG ok hi hβ.2.1)
  have h1 : Ar (reals (St hG hi)) fun n : ℕ ↦ Q (n.unpair.2, n.unpair.1) := by
    arith hA [hQ, Primrec.unpair]
  obtain ⟨i, hi, y, hy, hlt⟩ := exists_small hG ok ht hζT hβ (g := f.symm) (by
    refine mem_of_ar (h1.of_iff fun n ↦ ?_)
    rw [hQf, hf]
    exact ⟨fun h ↦ h ▸ f.symm_apply_apply _, fun h ↦ h ▸ f.apply_symm_apply _⟩) m
  exact ⟨i, hi, _, hlt, y, hy, (hf _ _).mpr (f.apply_symm_apply y)⟩

/-- **The uniformity of the meagre ideal.** In the last model each set of `ℵ₁` elements of Cantor
space is meagre. -/
theorem not_meagreUniformity (hT : D.T = limitStages N.carrier) (ok : D.Ok N.carrier)
    (hD : D.Full N.carrier) (ht : IsTower D B) :
    ¬ MeagreUniformityEqAleph1In (N.extend _ hG).carrier := by
  rintro ⟨X, hX, hi, hs, hn⟩
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have h2 : zfNat.{u} 2 ∈ N.carrier := trans hw (zfNat_mem_omega 2)
  have hwc : IsCountableIn N.carrier (ZFSet.prod ZFSet.omega (zfNat.{u} 2)) :=
    hasInjectionIn_trans (prod_mem hw h2) (prod_mem hw hw) hw
      (hasInjectionIn_of_subset (prod_mem hw h2) fun z hz ↦ by
        obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr
          ⟨hi, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩)
      hasInjectionIn_omega_prod_omega
  obtain ⟨β₀, hβ₀, h⟩ := exists_stage_family hG (prod_mem hw h2) hwc hX
    (fun x hx ↦ (mem_cantorRealsIn.mp (hs hx)).2.1) hi
  obtain ⟨ζ, hζT, β, hβ₀β, hβ⟩ := exists_prev_above hT hβ₀
  have hζ := ok.T_sub hζT
  have hβT := hβ.1
  have hβ2 := ok.T_sub hβT
  replace h (x : ZFSet.{u}) (hx : x ∈ X) := st_mono hG (B.index_succ hβ2) (B.index_succ hβ₀)
    (fun z hz ↦ ZFSet.mem_insert_of_mem _ <| (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hβ₀β)
      ((B.index_ordinal (B.index_lt hβ2)).isTransitive _ hβ₀β ·)) (h x hx)
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hβV := hsub (trans aleph2In_mem hβ2)
  have hζV := hsub (trans aleph2In_mem hζ)
  have hωV := hsub hw
  have hBV : rndBinSeqs.{u} ∈ (N.extend _ hG).carrier := rndBinSeqs_mem
  obtain ⟨P, hP, hPt⟩ := exists_definable_tow ok B.index_top hG
  -- the sequences which take equal values at the places where the permutations agree from `k` on
  let Q (k s : ZFSet.{u}) : Prop := ∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
    ∀ y ∈ ZFSet.omega.{u}, k ⊆ i → P ζ i y → P β j y →
      ∀ b ∈ ZFSet.omega.{u}, ∀ c ∈ ZFSet.omega.{u}, ZFSet.pair i b ∈ s → ZFSet.pair j c ∈ s →
        b = c
  have hQd : Definable2 (N.extend _ hG).carrier Q := by
    simp only [Q]
    zfdef [hP]
  have hQ (k : ℕ) (l : List Bool) : Q (zfNat k) (seq l) ↔ ∀ i j y, k ≤ i →
      tow D G ζ i y → tow D G β j y →
        ∀ b c, l[i]? = some b → l[j]? = some c → b = c := by
    constructor
    · intro h i j y hi h1 h2 b c hb hc
      exact toNat_inj (h _ (zfNat_mem_omega i) _ (zfNat_mem_omega j) _ (zfNat_mem_omega y)
        (zfNat_subset_iff.mpr hi) ((hPt _ _ _).mpr h1) ((hPt _ _ _).mpr h2) _ (zfNat_mem_omega _) _
        (zfNat_mem_omega _) (pair_mem_seq.mpr hb) (pair_mem_seq.mpr hc))
    · intro h i hi j hj y hy hki h1 h2 b _ c _ hb hc
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨y, rfl⟩ := mem_omega_iff.mp hy
      obtain ⟨i', b', hb', he⟩ := mem_seq.mp hb
      obtain ⟨j', c', hc', he'⟩ := mem_seq.mp hc
      obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp he'
      obtain rfl := zfNat_injective h3
      obtain rfl := zfNat_injective h4
      rw [h i j y (zfNat_subset_iff.mp hki) ((hPt _ _ _).mp h1) ((hPt _ _ _).mp h2) b' c' hb' hc']
  let R (T k : ZFSet.{u}) : Prop := ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔ Q k s
  have hR : Definable2 (N.extend _ hG).carrier R := by
    simp only [R]
    zfdef [hQd]
  have hℱ := sep_mem_of_definable (P := fun T ↦ ∃ k ∈ ZFSet.omega.{u}, R T k) (by zfdef [hR])
    (powersetIn_mem hBV)
  have hℱs {T : ZFSet.{u}} (hT : T ∈ ZFSet.sep (fun T ↦ ∃ k ∈ ZFSet.omega.{u}, R T k)
      (powersetIn (N.extend _ hG).carrier rndBinSeqs)) : T ⊆ rndBinSeqs :=
    ((mem_powersetIn hBV).mp (ZFSet.mem_sep.mp hT).1).2
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable hℱ hωV hR
    fun T hT ↦ (ZFSet.mem_sep.mp hT).2
  obtain ⟨x, hxX, hxT⟩ : ∃ x ∈ X, ∀ T ∈ ZFSet.sep (fun T ↦ ∃ k ∈ ZFSet.omega.{u}, R T k)
      (powersetIn (N.extend _ hG).carrier rndBinSeqs), ¬ InTreeBody x T := by
    refine hn _ hℱ ⟨F, hF, hFf, fun T hT T' hT' k _ h1 h2 ↦ ?_⟩ fun T hT ↦
      ⟨hℱs hT, fun s hs ↦ ?_⟩
    · have h3 := hFR T hT
      have h4 := hFR T' hT'
      rw [apply_eq_of_mem (isFunction_of_isFunc hFf) h1] at h3
      rw [apply_eq_of_mem (isFunction_of_isFunc hFf) h2] at h4
      exact ZFSet.ext fun s ↦ ⟨fun hs ↦ (h4 s (hℱs hT hs)).mpr ((h3 s (hℱs hT hs)).mp hs),
        fun hs ↦ (h3 s (hℱs hT' hs)).mpr ((h4 s (hℱs hT' hs)).mp hs)⟩
    · obtain ⟨-, k, hk, hTk⟩ := ZFSet.mem_sep.mp hT
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨l, rfl⟩ := exists_seq_eq hs
      obtain ⟨i, hi, j, hj, y, h1, h2⟩ := exists_match_lt hG ok ht hζT hβ (max k l.length)
      let c (m : ℕ) : Bool := (l[m]?).getD false
      let ρ : List Bool := List.ofFn fun m : Fin (i + 1) ↦ if m.val = i then !c j else c m
      have hρ (m : ℕ) (hm : m < i + 1) : ρ[m]? = some (if m = i then !c j else c m) := by
        rw [List.getElem?_eq_getElem (by rwa [List.length_ofFn]), List.getElem_ofFn]
      refine ⟨seq ρ, seq_mem ρ, seq_subset.mpr (List.prefix_iff_getElem?.mpr fun m hm ↦ ?_),
        fun hρT ↦ ?_⟩
      · rw [hρ m (by omega), ite_eq_right (by omega)]
        simp [c, hm]
      · have := (hQ k ρ).mp ((hTk _ (seq_mem ρ)).mp hρT) i j y (by omega) h1 h2 _ _
          (hρ i (by omega)) (hρ j (by omega))
        rw [ite_eq_left rfl, ite_eq_right hj.ne] at this
        cases hc : c j <;> simp [hc] at this
  obtain ⟨hxV, hxf⟩ := mem_cantorRealsIn.mp (hs hxX)
  obtain ⟨S, hS, hxS⟩ := exists_set (mem_cantorRealsIn.mpr ⟨h x hxX, hxf⟩)
  obtain ⟨k, hk⟩ := coherent hG ok hD ht hβT hζT hβ.2.1 hS
  have hkV := trans hωV (zfNat_mem_omega k)
  have hT := sep_mem_of_definable (P := Q (zfNat k)) (by zfdef [hQd]) hBV
  refine hxT _ (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hBV).mpr ⟨hT, ZFSet.sep_subset⟩, _,
    zfNat_mem_omega k, fun s hs ↦ ZFSet.mem_sep.trans (and_iff_right hs)⟩)
    ((inTreeBody_iff hxS).mpr fun l hl ↦ ZFSet.mem_sep.mpr ⟨seq_mem l, (hQ k l).mpr ?_⟩)
  intro i j y hi h1 h2 b c hb hc
  have := (hl i b hb).trans ((hk i hi y j h1 h2).trans (hl j c hc).symm)
  cases b <;> cases c <;> simp_all

/-- The free stages need not themselves add Cohen reals. -/
theorem not_meagreCovering (hT : D.T = limitStages N.carrier)
    (ok : D.Ok N.carrier) (ht : IsTower D B) :
    ¬ MeagreCoveringEqAleph1In (N.extend _ hG).carrier := by
  apply not_meagreCovering_of_cohen hG
  intro γ hγ
  obtain ⟨ζ, hζT, β, hγβ, hβ⟩ := exists_prev_above hT hγ
  have hζ := ok.T_sub hζT
  have hi := B.index_lt hζ
  obtain ⟨_, hh⟩ := exists_perm ok ht hG hζT
  refine ⟨ζ, hi, (B.index_ordinal hi).isTransitive _ hβ.2.1 hγβ, ?_⟩
  exact hasCohen_of_stems (tow_mem_stage hG ok hi hβ.2.1)
    (tow_mem_reals ok B.index_top hG (trans aleph2In_mem (ok.T_sub hβ.1)))
    (tow_mem_reals ok B.index_top hG (trans aleph2In_mem hζ))
    (fun _ _ _ h₁ h₂ ↦ ((hh _ _).mp h₁).symm.trans ((hh _ _).mp h₂))
    (exists_stem hG ok ht hζT hβ)

end TopologyByExample.Forcing.MixedTower
