/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MillerModels.UltraName
public import TopologyByExample.Forcing.ProperPreservation.Covering.Limit
public import TopologyByExample.Forcing.ProperPreservation.Stages
import TopologyByExample.Forcing.MillerModels.SparseIndices
import Mathlib.Tactic.Ring

/-!
# The Laver property modulo a P-point in iterations

Let `U` be a P-point of the ground model which generates an ultrafilter at all stages of a proper
countable support iteration. We show that the Laver property modulo `U` passes from the stages
below a limit to the limit, and hence that it holds in the whole iteration if it holds for the
iterands.

A sequence of names for relations which are narrow modulo `U` is covered by one such name for
unboundedly many indices. For this the ultrafilter must generate a P-point in the extension
containing the sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UltraLaver

open TransitiveModel PPointLimit PartitionForcing ProperPreservation Covering

/-- The Laver property modulo `U` of the extension at stage `k` over the extension at the earlier
stage `d`. -/
@[expose] def BetweenMod {M : CTM.{u}} {κ : ZFSet.{u}} (U : ZFSet.{u}) (S : CSIterSpec M κ)
    {d k : ZFSet.{u}} (hd : d ∈ insert κ κ) (hk : k ∈ insert κ κ) (hdk : d ⊆ k) : Prop :=
  ∀ K (hK : IsGeneric (P S hk) K), LocalizesMod U M.carrier
    (M.extend _ (csIter_generic_restrict S hd hk hdk hK)).carrier (M.extend _ hK).carrier

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {U β d k l s p X D B Z ρ σ ζ : ZFSet.{u}} {hβ : β ∈ insert κ κ}
  {hk : k ∈ insert κ κ} {hd : d ∈ insert κ κ} {G : Set ZFSet.{u}} {c : ℕ → ℕ}

/-- In the extension at stage `k` the relations of a sequence of names are covered by a single
relation from stage `d`, where the width is above the index, for unboundedly many indices. -/
private theorem exists_cover (hu : IsPPointIn M.carrier U) (hdk : d ⊆ k) (hX : X ∈ M.carrier)
    (hB : Small (P S hd) X (FinIn M.carrier) B) (hc : Width M.carrier c ρ)
    (hσ : Width M.carrier (fun n ↦ c n * c n * c n) σ) (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n)
    (hL : BetweenMod U S hd hk hdk) (hprop : IsProperIn M.carrier (P S hk))
    (hgen : ∀ K (hK : IsGeneric (P S hk) K), Generates (M.extend _ hK).carrier U)
    (hG : IsGeneric (P S hk) G) {e : ZFSet.{u}}
    (he : e ∈ (M.extend _ hG).carrier) {a : ℕ → ZFSet.{u}}
    (ha : ∀ j, NamedMod U (P S hd) X ρ B (a j))
    (hea : ∀ (j : ℕ) y, ZFSet.pair (zfNat j) y ∈ e ↔ y = a j) :
    ∃ T, SmallMod U (P S hd) X σ T ∧ ∀ i, ∃ j ≥ i, ∀ (n : ℕ) x, Thr ρ (zfNat j) (zfNat n) →
      Reads G (a j) (zfNat n) x → Reads G T (zfNat n) x := by
  let W := (M.extend _ hG).carrier
  let H := {p | p ∈ (P S hd).P ∧ p ∈ G}
  have hU := hu.mem
  have hH : IsGeneric (P S hd) H := csIter_generic_restrict S hd hk hdk hG
  have hVW : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hXW := hVW hX
  have hUW := hVW hU
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hYW := hVW hY
  have hGW : genericSet (P S hk) G ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgs {t} : t ∈ genericSet (P S hk) G ↔ t ∈ G := mem_genericSet hG.subset
  have htW := definable_thr (hVW hc.mem)
  -- choose sets on which the names are narrow
  let N := ZFSet.pairSep (fun Z A ↦ Small (P S hd) X (NarrowOn M.carrier A ρ) Z)
    (names (P S hd) X) U
  have hN : N ∈ W := hVW (pairSep_mem (by
    have h := definable2_smallOn (R := P S hd) hX hc.mem
    zfdef [h]) hY hU)
  have hNi {Z A} (h : ZFSet.pair Z A ∈ N) : Small (P S hd) X (NarrowOn M.carrier A ρ) Z := by
    obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact h
  obtain ⟨q, hq, hqf, hqN⟩ := exists_selector_of_definable (M := W) omega_mem hUW
    (P := fun j A ↦ ∃ Z ∈ names (P S hd) X, ZFSet.pair j Z ∈ e ∧ ZFSet.pair Z A ∈ N) (by zfdef)
    fun j hj ↦ by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨A, hA, h⟩ := (ha j).1
      exact ⟨A, hA, _, h.mem_names hX, (hea j _).mpr rfl,
        ZFSet.mem_pairSep.mpr ⟨_, h.mem_names hX, _, hA, rfl, h⟩⟩
  have hqa (j : ℕ) :
      Small (P S hd) X (NarrowOn M.carrier (apply q (zfNat j)) ρ) (a j) := by
    obtain ⟨Z, -, hZ, h⟩ := hqN _ (zfNat_mem_omega j)
    exact (hea j Z).mp hZ ▸ hNi h
  have hqU (j : ℕ) : apply q (zfNat j) ∈ U := apply_mem_codomain hqf (zfNat_mem_omega j)
  have huW : IsPPointIn W (generatedPPoint W U) := hu.extend hprop hG (hgen G hG)
  have hst (j : ℕ) : FilterMiller.st (FilterMiller.rd ℕ (apply q (zfNat j))) =
      apply q (zfNat j) := by
    ext x
    rw [FilterMiller.mem_st]
    constructor
    · rintro ⟨i, hi, rfl⟩
      exact hi
    · intro hx
      have hxω := hu.subset (hqU j) hx
      refine ⟨FilterMiller.de ℕ x, ?_, (FilterMiller.en_de hxω).symm⟩
      change FilterMiller.en (FilterMiller.de ℕ x) ∈ apply q (zfNat j)
      rwa [FilterMiller.en_de hxω]
  have hde {x : ZFSet.{u}} (hx : x ∈ ZFSet.omega.{u}) : zfNat (FilterMiller.de ℕ x) = x :=
    FilterMiller.en_de (α := ℕ) hx
  have hdd (i j : ℕ) : DefinablePred W
      (fun ρ ↦ FilterMiller.de ℕ (ρ i) = FilterMiller.de ℕ (ρ j)) :=
    (FilterMiller.Term.ofDef (.var i)).eq (.ofDef (.var j))
  obtain ⟨Y, J, hY₁, hJ, hJi, hYJ⟩ := FilterMiller.exists_sparse_indices huW
    (F := fun j ↦ FilterMiller.rd ℕ (apply q (zfNat j)))
    (T := fun j n ↦ Thr ρ (zfNat j) (zfNat n)) (by
      have h1 := hdd 1 3
      have h2 := hdd 0 3
      have h : DefinablePred W (fun ρ ↦ ∃ x ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.omega.{u},
          FilterMiller.de ℕ x = FilterMiller.de ℕ (ρ 0) ∧
          FilterMiller.de ℕ y = FilterMiller.de ℕ (ρ 1) ∧
          ∃ B ∈ U, ZFSet.pair y B ∈ q ∧ x ∈ B) := by
        have h1 : DefinablePred W (fun ρ ↦
            FilterMiller.de ℕ (ρ 1) = FilterMiller.de ℕ (ρ 2)) := hdd 1 2
        have h2 : DefinablePred W (fun ρ ↦
            FilterMiller.de ℕ (ρ 0) = FilterMiller.de ℕ (ρ 3)) := hdd 0 3
        zfdef [h1, h2]
      refine h.of_iff fun ν _ ↦ ⟨?_, fun h ↦ ?_⟩
      · rintro ⟨x, hx, y, hy, h1, h2, B, -, hB, hxB⟩
        change zfNat (FilterMiller.de ℕ (ν 0)) ∈ apply q (zfNat (FilterMiller.de ℕ (ν 1)))
        rw [← h1, ← h2, hde hx, hde hy, apply_eq_of_mem (isFunction_of_isFunc hqf) hB]
        exact hxB
      · exact ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, FilterMiller.de_en (α := ℕ) _,
          FilterMiller.de_en (α := ℕ) _, _, hqU _,
          pair_apply_mem (isFunction_of_isFunc hqf)
            ((dom_eq_of_isFunc hqf).symm ▸ zfNat_mem_omega _), h⟩)
    (fun j ↦ by
      rw [hst]
      exact mem_generatedPPoint.mpr ⟨hVW (hu.mem_model (hqU j)), hu.subset (hqU j), _, hqU j,
        fun _ h ↦ h⟩) (by
      have h : DefinablePred W (fun ν ↦ ∃ x ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.omega.{u},
          FilterMiller.de ℕ x = FilterMiller.de ℕ (ν 0) ∧
          FilterMiller.de ℕ y = FilterMiller.de ℕ (ν 1) ∧ Thr ρ x y) := by
        have h1 : DefinablePred W (fun ρ ↦
            FilterMiller.de ℕ (ρ 1) = FilterMiller.de ℕ (ρ 2)) := hdd 1 2
        have h2 : DefinablePred W (fun ρ ↦
            FilterMiller.de ℕ (ρ 0) = FilterMiller.de ℕ (ρ 3)) := hdd 0 3
        zfdef [h1, h2, htW]
      refine h.of_iff fun ν _ ↦ ⟨?_, fun h ↦ ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _,
        FilterMiller.de_en (α := ℕ) _, FilterMiller.de_en (α := ℕ) _, h⟩⟩
      rintro ⟨x, hx, y, hy, h1, h2, h⟩
      rwa [← h1, ← h2, hde hx, hde hy])
    fun m ↦ ⟨(Finset.range m).sup c, fun j hj n hn h ↦ by
      have h1 := (hc.thr_iff j n).mp h n le_rfl
      have h2 := Finset.le_sup (f := c) (Finset.mem_range.mpr hn)
      omega⟩
  obtain ⟨-, -, A₁, hA₁, hAY⟩ := mem_generatedPPoint.mp hY₁
  have hJ' : FilterMiller.st J ∈ W := hJ
  have hA₁W := hVW (hu.mem_model hA₁)
  -- the union of the relations for the chosen indices
  let T₁ := ZFSet.pairSep (fun n x ↦ n ∈ A₁ ∧ ∃ j ∈ FilterMiller.st J, Thr ρ j n ∧ ∃ Z' ∈
    names (P S hd) X, ZFSet.pair j Z' ∈ e ∧ ∃ v ∈ genericSet (P S hk) G,
      ZFSet.pair n (ZFSet.pair v x) ∈ Z') ZFSet.omega X
  have hT₁ : T₁ ∈ W := pairSep_mem (by zfdef [htW]) omega_mem hXW
  have hTi {n : ℕ} {x} : ZFSet.pair (zfNat n) x ∈ T₁ ↔ zfNat n ∈ A₁ ∧
      ∃ j ∈ J, Thr ρ (zfNat j) (zfNat n) ∧ Reads G (a j) (zfNat n) x := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, hn, j, hj, hthr, Z', -, hjZ, v, hv, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨j, hjJ, rfl⟩ := FilterMiller.mem_st.mp hj
      obtain rfl := (hea j Z').mp hjZ
      exact ⟨hn, j, hjJ, hthr, v, hgs.mp hv, h⟩
    · rintro ⟨hn, j, hj, hthr, v, hv, h⟩
      have hs := (ha j).1.sub h
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _,
        (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hs).2).2, rfl, hn,
        _, FilterMiller.mem_st.mpr ⟨j, hj, rfl⟩, hthr, _, (ha j).1.mem_names hX, (hea j _).mpr rfl,
        v, hgs.mpr hv, h⟩
  have hTs : SlimMod U W X (fun n ↦ c n * c n) T₁ := by
    refine ⟨hT₁, fun z hz ↦ ?_, A₁, hA₁, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
    · classical
      have hnY : n ∈ Y := by
        obtain ⟨m, hm, he⟩ := FilterMiller.mem_st.mp (hAY hn)
        exact zfNat_injective he ▸ hm
      have hsub : slice T₁ n ⊆ ⋃ j ∈ (Finset.range (c n)).filter
          (fun j ↦ zfNat n ∈ apply q (zfNat j)), slice (read H X (a j)) n := fun x hx ↦ by
        obtain ⟨-, j, hjJ, hj, h⟩ := hTi.mp hx
        exact Set.mem_biUnion (x := j)
          (Finset.mem_coe.mpr (Finset.mem_filter.mpr
            ⟨Finset.mem_range.mpr ((hc.thr_iff j n).mp hj n le_rfl), hYJ n hnY j hjJ hj⟩))
          ((mem_read (ha j).1.sub).mpr ((reads_restrict (ha j).1.sub).mpr h))
      refine (Set.encard_le_encard hsub).trans ((encard_biUnion_le _ _ (d := c n)
        fun j hj ↦ ?_).trans ?_)
      · have h := hqa j
        obtain ⟨y, hy, hAy, hr⟩ := h.cover hX
          (definable_narrowOn (hu.mem_model (hqU j)) hc.mem) hH (zfNat_mem_omega n)
        rw [slice_read h.sub]
        exact (Set.encard_le_encard (t := {x | x ∈ y}) fun x hx ↦ hr x hx).trans
          ((narrow_iff hc ((mem_powersetIn hX).mp hy).1 n).mp
            (hAy (Finset.mem_filter.mp hj).2))
      · rw [Nat.cast_mul]
        exact mul_le_mul_left (Nat.cast_le.mpr ((Finset.card_filter_le _ _).trans_eq
          (Finset.card_range _))) _
  have hTB : T₁ ⊆ read H X B := fun z hz ↦ by
    obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hTs.sub hz)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨-, j, -, -, h⟩ := hTi.mp hz
    exact (mem_read hB.sub).mpr
      ((ha j).2.reads (ha j).1.sub hH ((reads_restrict (ha j).1.sub).mpr h))
  have := (M.extend _ hG).model
  have := (M.extend _ hH).model
  obtain ⟨δ, hδ⟩ := hc.mul hc
  have hMH : M.carrier ⊆ (M.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  obtain ⟨T₂, hT₂, hTT⟩ := LocalizesMod.cover (V := (M.extend _ hH).carrier)
    (W := (M.extend _ hG).carrier) (fun _ h _ h' ↦ hu.inter h h') hU hMH
    (restrict_extension_subset hdk hG) (hL G hG) hδ hc hcg h1 hX (read_mem hH hX hB.mem)
    (hB.finite hX hH) hTs hTB
  -- outside the chosen set everything is allowed
  let T₃ := ZFSet.pairSep (fun n x ↦ n ∉ A₁ ∨ ZFSet.pair n x ∈ T₂) ZFSet.omega X
  have hTi₃ {n : ℕ} {x} (hx : x ∈ X) (h : zfNat n ∉ A₁ ∨ ZFSet.pair (zfNat n) x ∈ T₂) :
      ZFSet.pair (zfNat n) x ∈ T₃ :=
    ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, hx, rfl, h⟩
  have hT₃ : SlimMod U (M.extend _ hH).carrier X (fun n ↦ c n * c n * c n) T₃ := by
    obtain ⟨A₂, hA₂, h⟩ := hT₂.bound
    have h1 := hT₂.mem
    have h2 := hMH (hu.mem_model hA₁)
    refine ⟨pairSep_mem (by zfdef) omega_mem (hMH hX), fun z hz ↦ ?_, _, hu.inter hA₁ hA₂,
      fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
    · obtain ⟨hn₁, hn₂⟩ := ZFSet.mem_inter.mp hn
      refine (Set.encard_le_encard fun x hx ↦ ?_).trans (h n hn₂)
      obtain ⟨_, -, _, -, heq, hx⟩ := ZFSet.mem_pairSep.mp hx
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact hx.resolve_left fun h ↦ h hn₁
  obtain ⟨T, hT, hTT₃⟩ := exists_slimMod hU hσ hX hH hT₃
  refine ⟨T, hT, fun i ↦ ?_⟩
  obtain ⟨j, hj, hij⟩ := hJi i
  refine ⟨j, hij, fun n x ht h ↦ (reads_restrict hT.sub).mp ((hTT₃ _ x).mpr ?_)⟩
  obtain ⟨v, -, hv⟩ := id h
  refine hTi₃ (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp ((ha j).1.sub hv)).2).2
    (or_iff_not_imp_left.mpr fun hn ↦ hTT (hTi.mpr ⟨not_not.mp hn, j, hj, ht, h⟩))

/-- Names for relations which are narrow modulo `U` form a scheme. -/
theorem scheme (hu : IsPPointIn M.carrier U) (hX : X ∈ M.carrier) (hB : B ∈ M.carrier)
    (hc : Width M.carrier c ρ) (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n)
    (hσ : Width M.carrier (fun n ↦ c n * c n * c n) σ)
    (hζ : Width M.carrier (fun n ↦ c n * c n * c n * c n) ζ) :
    Scheme (P S hd) X c ρ (NamedMod U (P S hd) X ρ B) (SmallMod U (P S hd) X σ)
      (SmallMod U (P S hd) X ζ) where
  width := hc
  grows := hcg
  defA := definable_namedMod hu.mem hX hc.mem hB
  defC := definable_smallMod hu.mem hX hσ.mem
  defE := definable_smallMod hu.mem hX hζ.mem
  memA h := h.1.mem_names hX
  memC h := h.mem_names hX
  memE h := h.mem_names hX
  mixture j _ _ h₁ h₂ := h₁.mixture (fun _ h _ h' ↦ hu.inter h h') hX hc.mem
    (trans omega_mem (zfNat_mem_omega j)) h₂
  capture hm hZN hZ := exists_capturesMod hu hX hc hσ hζ hcg h1 hm hZN hZ.1

/-- Under the Laver property modulo `U`, functions are captured by names. -/
theorem BetweenMod.captures {hdk : d ⊆ k} (h : BetweenMod U S hd hk hdk) (hU : U ∈ M.carrier)
    (hX : X ∈ M.carrier) (hB : Small (P S hd) X (FinIn M.carrier) B) (hc : Width M.carrier c ρ)
    (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n) :
    Captures S hk X B (NamedMod U (P S hd) X ρ B) := fun G hG f hf hfun hfB ↦ by
  have hH := csIter_generic_restrict S hd hk hdk hG
  obtain ⟨T, hT, hfT⟩ := h G hG c ρ hc hcg h1 X hX _ (read_mem hH hX hB.mem) read_sub
    (hB.finite hX hH) f hf hfun fun z hz ↦ by
      obtain ⟨n, -, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
      exact (mem_read hB.sub).mpr ((reads_restrict hB.sub).mpr (hfB n x hz))
  obtain ⟨Z, hZ, hZT⟩ := exists_slimMod hU hc hX hH hT
  obtain ⟨Z', hZ', h'⟩ := exists_namedMod hZ hX hB.mem hH
  exact ⟨Z', hZ', fun n x hx ↦ (reads_restrict hZ'.1.sub).mp (h' n x ((hZT n x).mpr (hfT hx))
    ((reads_restrict hB.sub).mpr (hfB n x hx)))⟩

/-- **The Laver property modulo a P-point at limits.** If all stages between `d` and a limit stage
of a proper countable support iteration have the Laver property modulo a P-point `U` over stage
`d`, and `U` generates an ultrafilter at these stages, then so has the limit stage. -/
theorem ultraLaver_limit (hu : IsPPointIn M.carrier U) (hprop : CSIterAllProper M S)
    (hdβ : d ∈ β) (hdb : d ⊆ β) (hlim : ∀ k ∈ β, insert k k ∈ β)
    (hgen : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K),
      Generates (M.extend _ hK).carrier U)
    (h : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) (hdk : d ⊆ k), BetweenMod U S hd hk hdk) :
    BetweenMod U S hd hβ hdb := by
  intro G hG e γ he heg he1 X hX F hF hFX hFin f hf hfun hfF
  have hH := csIter_generic_restrict S hd hβ hdb hG
  obtain ⟨c, ρ, hc, hcg, h1, hce⟩ := he.exists_root heg he1
  obtain ⟨δ, hδ⟩ := hc.mul hc
  obtain ⟨σ, hσ⟩ := hδ.mul hc
  obtain ⟨ζ, hζ⟩ := hσ.mul hc
  obtain ⟨B, hB, hBF⟩ := exists_fin hX hH hF hFX hFin
  obtain ⟨Z, hZ, hfZ⟩ := captures_limit (scheme hu hX hB.mem hc hcg h1 hσ hζ) hprop hdβ hlim hX
    hB.mem hB.sub (fun k hkβ hk hdk ↦ ⟨(h k hkβ hk hdk).captures hu.mem hX hB hc hcg h1,
      fun G hG e he a ha hea ↦ exists_cover hu hdk hX hB hc hσ hcg h1 (h k hkβ hk hdk)
        (csIter_isProper_of_shelahIH S _ (csIter_shelah_extension S hprop _)) (hgen k hkβ hk) hG he
        ha hea⟩) G hG f hf hfun fun n x hx ↦ (reads_restrict hB.sub).mp ((hBF n x).mpr (hfF hx))
  refine ⟨_, (hZ.slim hu.mem hζ hX hH).mono fun n ↦ (le_of_eq (by ring)).trans (hce n),
    fun z hz ↦ ?_⟩
  obtain ⟨n, -, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
  exact (mem_read hZ.sub).mpr ((reads_restrict hZ.sub).mpr (hfZ n x hz))

/-- **The Laver property modulo a P-point in iterations.** Let `U` be a P-point which generates an
ultrafilter at all stages of a proper countable support iteration. If all iterands have the Laver
property modulo `U`, then the extension at any stage has it over the extension at any earlier
stage. -/
theorem ultraLaver_iteration (hu : IsPPointIn M.carrier U) (hprop : CSIterAllProper M S)
    (hgen : ∀ k (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K),
      Generates (M.extend _ hK).carrier U)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        LocalizesMod U M.carrier (M.extend _ hK).carrier ((M.extend _ hK).extend _ hH).carrier) :
    ∀ β (hβ : β ∈ insert κ κ) d (hd : d ∈ insert κ κ) (hdb : d ⊆ β),
      BetweenMod U S hd hβ hdb := fun β hβ _ hd ↦
  holdsBetween_of_steps (R := fun _ ↦ LocalizesMod U M.carrier) hd
    (fun _ _ ↦ .refl ⟨_, hu.omega_mem⟩)
    (fun hMV hVW h₁ h₂ ↦ h₁.trans (fun _ h _ h' ↦ hu.inter h h') hu.mem hMV hVW h₂)
    (fun γ hγ _ ↦ hS γ hγ) (fun _ _ hdβ hl hdb h ↦
      ultraLaver_limit hu hprop hdβ hdb hl (fun k _ ↦ hgen k) h) β hβ

end TopologyByExample.Forcing.UltraLaver
