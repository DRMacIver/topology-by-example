/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MillerModels.UltraStep
public import TopologyByExample.Forcing.PPoint.LimitColour
import TopologyByExample.Forcing.MillerModels.SparseIndices
import TopologyByExample.Forcing.PPoint.LimitDense
import TopologyByExample.Forcing.PPoint.LimitPairs

/-!
# Covering all approximations by a single name

In the extension at stage `k` of an iteration choose, for each number `j`, one of the
approximations constructed in `TopologyByExample.Forcing.MillerModels.UltraStep`. For unboundedly
many
`j` they are covered, where the width is above `j`, by a single relation from the earlier
stage `d`. For this the ultrafilter must generate a P-point in the extension at stage `k`.

The construction adapts that of `TopologyByExample.Forcing.ProperPreservation.Found`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UltraLaver

open TransitiveModel PPointLimit PartitionForcing ProperPreservation

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {U β d k l s p X D B Z ρ σ : ZFSet.{u}} {hβ : β ∈ insert κ κ}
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

/-- Some name covers candidates of all indices. -/
theorem exists_unfound (hu : IsPPointIn M.carrier U) (hdk : d ⊆ k) (hkl : k ⊆ l)
    (hlb : l ⊆ β) (hD : Table (P S hβ) p X D)
    (hB : Small (P S hd) X (FinIn M.carrier) B) (hc : Width M.carrier c ρ)
    (hσ : Width M.carrier (fun n ↦ c n * c n * c n) σ) (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n)
    (hL : BetweenMod U S hd hk hdk)
    (hprop : IsProperIn M.carrier (P S hk))
    (hgen : ∀ K (hK : IsGeneric (P S hk) K), Generates (M.extend _ hK).carrier U)
    (hs : s ∈ (P S hβ).P) (hl : l ∈ M.carrier) (hZ : Z ∈ M.carrier)
    (hG : IsGeneric (P S hk) G)
    (h : ∀ j : ℕ, ∃ q ∈ (P S hβ).P, restrict q k ∈ G ∧ ∃ Z',
      UNCand U (P S hd) (P S hβ) D ρ X B l s Z (zfNat j) q Z') :
    ∃ u ∈ G, UNFound U (P S hd) (P S hβ) D ρ σ X B k l s Z u := by
  have hkb : k ⊆ β := fun _ hx ↦ hlb (hkl hx)
  have hU := hu.mem
  have hX := hD.set
  have hP := (P S hβ).P_mem
  have hRP := (P S hd).P_mem
  have hkV := csIter_mem_M S hk
  have hsV : s ∈ M.carrier := trans hP hs
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hle := definable_le (P S hβ)
  have hh := definable_hitName (Q := P S hβ) hX hD.mem
  have hap := definable_appName (Q := P S hβ) hX hD.mem
  have ht := definable_thr hc.mem
  have hsd := definable_namedMod (R := P S hd) hU hX hc.mem hB.mem
  let C := ZFSet.pairSep (fun j z ↦ ∃ q ∈ (P S hβ).P, ∃ Z' ∈ names (P S hd) X,
    z = ZFSet.pair q Z' ∧ UNCand U (P S hd) (P S hβ) D ρ X B l s Z j q Z')
    ZFSet.omega (ZFSet.prod (P S hβ).P (names (P S hd) X))
  have hC : C ∈ M.carrier := pairSep_mem (by unfold UNCand; zfdef [hle, hh, hap, ht, hsd])
    omega_mem (prod_mem hP hY)
  have hCi {j q Z'} : ZFSet.pair j (ZFSet.pair q Z') ∈ C ↔ j ∈ ZFSet.omega ∧ q ∈ (P S hβ).P ∧
      UNCand U (P S hd) (P S hβ) D ρ X B l s Z j q Z' := by
    constructor
    · intro h
      obtain ⟨_, hj, _, -, heq, q', hq, Z'', -, rfl, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, heq'⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
      exact ⟨hj, hq, h⟩
    · rintro ⟨hj, hq, h⟩
      have hZ' := h.2.1.1.mem_names hX
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, ZFSet.pair_mem_prod.mpr ⟨hq, hZ'⟩, rfl, _, hq, _, hZ',
        rfl, h⟩
  let W := (M.extend _ hG).carrier
  have hVW : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hPW := hVW hP
  have hCW := hVW hC
  have hYW := hVW hY
  have hkW := hVW hkV
  have hGW : genericSet (P S hk) G ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgs {t} : t ∈ genericSet (P S hk) G ↔ t ∈ G := mem_genericSet hG.subset
  let F := ZFSet.pairSep (fun j Z' ↦ ∃ q ∈ (P S hβ).P, restrict q k ∈ genericSet (P S hk) G ∧
    ZFSet.pair j (ZFSet.pair q Z') ∈ C) ZFSet.omega (names (P S hd) X)
  have hF : F ∈ W := pairSep_mem (by zfdef) omega_mem hYW
  obtain ⟨e, he, a, ha, hea⟩ := exists_selection hYW hF fun j ↦ by
    obtain ⟨q, hq, hqG, Z', h⟩ := h j
    exact ⟨Z', h.2.1.1.mem_names hX, ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega j, _,
      h.2.1.1.mem_names hX, rfl, q, hq, hgs.mpr hqG, hCi.mpr ⟨zfNat_mem_omega j, hq, h⟩⟩⟩
  have haF (j : ℕ) : ∃ q ∈ (P S hβ).P, restrict q k ∈ G ∧
      UNCand U (P S hd) (P S hβ) D ρ X B l s Z (zfNat j) q (a j) := by
    obtain ⟨_, -, _, -, heq, q, hq, hqG, h⟩ := ZFSet.mem_pairSep.mp (ha j).2
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp heq
    rw [← h₁, ← h₂] at h
    exact ⟨q, hq, hgs.mp hqG, (hCi.mp h).2.2⟩
  obtain ⟨T, hT, hTr⟩ := exists_cover hu hdk hX hB hc hσ hcg h1 hL hprop hgen hG he (fun j ↦ by
    obtain ⟨_, _, _, h⟩ := haF j
    exact h.2.1) hea
  have hTm := hT.mem
  have hmeet := simultaneous_dense hG hG.one_mem omega_mem
    (R := fun j t ↦ ∃ i ∈ ZFSet.omega.{u}, j ⊆ i ∧
      UNMeet U (P S hd) (P S hβ) D ρ X B k l s Z T i t)
    (by unfold UNMeet UNCand NBig ProperPreservation.Covers; zfdef [hle, hh, hap, ht, hsd])
    (fun j _ t ⟨i, hi, hji, h⟩ v hv ↦ ⟨i, hi, hji, h.below hkl hlb hv⟩) (fun j₀ hj₀ ↦ by
      obtain ⟨j₀, rfl⟩ := mem_omega_iff.mp hj₀
      obtain ⟨j, hj₀, hTr⟩ := hTr j₀
      have hj := zfNat_mem_omega.{u} j
      obtain ⟨q, hq, hqG, h⟩ := haF j
      have hjV : zfNat.{u} j ∈ M.carrier := trans omega_mem hj
      have hZm := h.2.1.1.mem
      obtain ⟨w, hw, hcov⟩ := exists_covers (Q := P S hk) hG hX hZm hTm (A := Thr ρ (zfNat j))
        (by zfdef [ht]) (fun n hn hthr x hx ↦ by
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
          exact hTr n x hthr hx)
      obtain ⟨v, hv, hvq, hvw⟩ := hG.directed hqG hw
      obtain ⟨hcm, hce, -, hcv⟩ := csIterConcat_props S hk hβ hkb hvq.mem_left hq hvq
      have hvv := lift_le hβ hkb (.refl hvq.mem_left)
      exact ⟨v, hv, _, hj, zfNat_subset_iff.mpr hj₀, _, hcm, _, h.2.1.1.mem_names hX,
        ⟨hce.symm ▸ hvv, hcv⟩,
        h.refine hkl hlb hvq, fun n hn hthr ↦
          (hcov n hn hthr).lift hkb hdk h.2.1.1.sub hvw.mem_right (lift_le hβ hkb hvw)⟩)
  obtain ⟨u, hu, -, hd'⟩ := hmeet
  refine ⟨u, hu, T, hT.mem_names hX, hT, fun j hj v hv hvk hvu ↦ ?_⟩
  have hvk' := (prefix_iff (S := S) (hβ := hβ) hk hkb).mpr ⟨hv, hvk⟩
  obtain ⟨t, ht, h⟩ := hd' j hj v
    ((csIter_le_iff_of_mem S hk hβ hkb hvk' (hG.subset hu)).mp hvu)
  have := (prefix_iff (S := S) (hβ := hβ) hk hkb).mp ht.mem_left
  exact ⟨t, this.1, this.2, lift_le hβ hkb ht, h⟩

end TopologyByExample.Forcing.UltraLaver
