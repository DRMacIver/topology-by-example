/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OCAZFC.Books
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Extension.Decisions
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Preservation.Aleph2CC
import TopologyByExample.Forcing.SequentialModels.GroundBound
import TopologyByExample.Forcing.Square.Density

/-!
# Preserving guesses at the second uncountable cardinal

Under GCH, countable forcing preserves guesses at countably bounded closure points
of `ω₂`. Encode each value of a new function by a countable name. A guess for the
initial sequence of these codes decodes, using the generic filter, to the required
initial segment of the function. The bounds defining the required closure points
can be increased to bounds in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OCAZFC

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- Code the successive values of a function in an extension by ordinal indices of
countable sets of conditions paired with possible values. -/
private theorem exists_code (hP : IsCountableIn M.carrier P.P) (hc : HasCCC M.carrier P)
    (hG : IsGeneric P G) {κ e f : ZFSet.{u}} (hκ : κ ∈ M.carrier) (he : e ∈ M.carrier)
    (hei : IsInjection (cntSubsetsIn M.carrier (ZFSet.prod P.P κ)) κ e)
    (hf : f ∈ (M.extend P hG).carrier) (hff : ZFSet.IsFunc κ κ f) :
    ∃ d ∈ M.carrier, ZFSet.IsFunc κ κ d ∧
      ∀ x ∈ κ, ∀ y ∈ κ, ZFSet.pair x y ∈ f ↔
        ∃ D ∈ cntSubsetsIn M.carrier (ZFSet.prod P.P κ), ZFSet.pair D (apply d x) ∈ e ∧
          ∃ p ∈ genericSet P G, ZFSet.pair p y ∈ D := by
  obtain ⟨F, hF, _, _, hFx, hcov⟩ := ccc_countable_approx M P hc hG hκ hκ hf hff
  obtain ⟨E, hE, -, hd⟩ := exists_decisions M P hG hf (prod_mem hκ hκ)
  have hp := P.P_mem
  have hC := cntSubsetsIn_mem (prod_mem hp hκ)
  let S (x D : ZFSet.{u}) := ∀ p ∈ P.P, ∀ y ∈ κ, ZFSet.pair p y ∈ D ↔
    y ∈ apply F x ∧ ZFSet.pair p (ZFSet.pair x y) ∈ E
  have hS : Definable2 M.carrier S := by unfold S; zfdef
  obtain ⟨b, hb, hbf, hbs⟩ := exists_selector_of_definable hκ hC hS fun x hx ↦ by
    have hxM := trans hκ hx
    have hFxM := apply_mem hF hxM
    let D := ZFSet.pairSep (fun p y ↦ ZFSet.pair p (ZFSet.pair x y) ∈ E) P.P (apply F x)
    have hD : D ∈ M.carrier := pairSep_mem (by zfdef) hp hFxM
    have hm {p y : ZFSet.{u}} : ZFSet.pair p y ∈ D ↔
        p ∈ P.P ∧ y ∈ apply F x ∧ ZFSet.pair p (ZFSet.pair x y) ∈ E := by
      refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ ?_,
        fun ⟨h, h', h''⟩ ↦ ⟨p, h, y, h', rfl, h''⟩⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩
    have hs : D ⊆ ZFSet.prod P.P (apply F x) := fun z hz ↦ by
      obtain ⟨p, hp, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hp, hy⟩
    refine ⟨D, (mem_cntSubsetsIn (prod_mem hp hκ)).mpr ⟨hD, fun z hz ↦ ?_,
      isCountableIn_of_subset hD (prod_mem hp hFxM) hs (isCountableIn_prod hp hFxM hP
        (hFx x hx).2)⟩, fun p hp y _ ↦ hm.trans (and_iff_right hp)⟩
    obtain ⟨p, hp, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hp, (hFx x hx).1 hy⟩
  obtain ⟨d, hdM, hdf, hdb⟩ := exists_selector_of_definable hκ hκ
    (P := fun x i ↦ ZFSet.pair (apply b x) i ∈ e) (by zfdef) fun x hx ↦
      ⟨_, apply_mem_codomain hei.1 (apply_mem_codomain hbf hx),
        pair_apply_mem_of_isFunc hei.1 (apply_mem_codomain hbf hx)⟩
  refine ⟨d, hdM, hdf, fun x hx y hy ↦ ?_⟩
  constructor
  · intro h
    obtain ⟨p, hpG, hpE⟩ := (hd _ (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩)).mp h
    exact ⟨_, apply_mem_codomain hbf hx, hdb x hx, p, (mem_genericSet hG.subset).mpr hpG,
      (hbs x hx p (hG.subset hpG) y hy).mpr ⟨(pair_mem_iff_apply_eq hff hx).mp h ▸ hcov x hx,
        hpE⟩⟩
  · rintro ⟨D, hD, hDe, p, hp, hpD⟩
    obtain rfl := hei.2 D hD _ (apply_mem_codomain hbf hx) _ (apply_mem_codomain hdf hx)
      hDe (hdb x hx)
    have hpG := (mem_genericSet hG.subset).mp hp
    exact (hd _ (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩)).mpr
      ⟨p, hpG, ((hbs x hx p (hG.subset hpG) y hy).mp hpD).2⟩

/-- Decode the whole sequence of guesses with the same generic filter. -/
private theorem exists_decoding {N : Set ZFSet.{u}} [TransitiveModel N] {κ e C g H : ZFSet.{u}}
    (hκ : κ ∈ N) (he : e ∈ N) (hC : C ∈ N) (hg : g ∈ N) (hH : H ∈ N) :
    ∃ g' ∈ N, ZFSet.IsFunc κ (powersetIn N (ZFSet.prod κ κ)) g' ∧
      ∀ α ∈ κ, α ⊆ κ → ∀ f, ZFSet.IsFunc κ κ f → ∀ d, ZFSet.IsFunc κ κ d →
        (∀ x ∈ κ, ∀ y ∈ κ, ZFSet.pair x y ∈ f ↔
          ∃ D ∈ C, ZFSet.pair D (apply d x) ∈ e ∧ ∃ p ∈ H, ZFSet.pair p y ∈ D) →
        apply g α = restrict d α → apply g' α = restrict f α := by
  let R (α z : ZFSet.{u}) := ∃ x ∈ α, ∃ y ∈ κ, z = ZFSet.pair x y ∧
    ∃ i ∈ κ, ZFSet.pair x i ∈ apply g α ∧ ∃ D ∈ C, ZFSet.pair D i ∈ e ∧
      ∃ p ∈ H, ZFSet.pair p y ∈ D
  have hR : Definable2 N R := by unfold R; zfdef
  have hκκ := prod_mem hκ hκ
  obtain ⟨g', hg', hgf, hgs⟩ := exists_selector_of_definable hκ (powersetIn_mem hκκ)
    (P := fun α A ↦ ∀ z ∈ ZFSet.prod κ κ, z ∈ A ↔ R α z) (by zfdef [hR]) fun α hα ↦ by
      have hαN := trans hκ hα
      exact ⟨ZFSet.sep (R α) _, (mem_powersetIn hκκ).mpr
        ⟨sep_mem_of_definable (by zfdef [hR]) hκκ, ZFSet.sep_subset⟩,
          fun z hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)⟩
  refine ⟨g', hg', hgf, fun α hα hs f hff d hdf hf hguess ↦ ?_⟩
  ext z
  constructor
  · intro hz
    obtain ⟨x, hx, y, hy, rfl, i, -, hi, h⟩ := (hgs α hα z
      (((mem_powersetIn hκκ).mp (apply_mem_codomain hgf hα)).2 hz)).mp hz
    rw [hguess, pair_mem_restrict] at hi
    obtain rfl := (pair_mem_iff_apply_eq hdf (hs hx)).mp hi.1
    exact pair_mem_restrict.mpr ⟨(hf x (hs hx) y hy).mpr h, hx⟩
  · intro hz
    obtain ⟨hm, x, hx, y, rfl⟩ := mem_restrict.mp hz
    have ht := hff.1 hm
    have hy := (ZFSet.pair_mem_prod.mp ht).2
    refine (hgs α hα _ ht).mpr ⟨x, hx, y, hy, rfl, _, apply_mem_codomain hdf (hs hx),
      ?_, (hf x (hs hx) y hy).mp hm⟩
    rw [hguess]
    exact pair_mem_restrict.mpr ⟨pair_apply_mem_of_isFunc hdf (hs hx), hx⟩

/-- Countable forcing preserves the guessing principle at `ω₂` under GCH. -/
theorem HasGuesses.extend (hg : HasGuesses M.carrier) (hGCH : GCHIn M.carrier)
    (hP : IsCountableIn M.carrier P.P) (hG : IsGeneric P G) :
    HasGuesses (M.extend _ hG).carrier := by
  have hcc : HasCCC M.carrier P := fun _ hA ha ↦ isCountableIn_of_subset hA P.P_mem ha.1 hP
  have hcc2 : HasAleph2CC M.carrier P := fun _ hA ha ↦
    hasInjectionIn_trans hA omega_mem aleph1In_mem (hcc _ hA ha)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hκ := aleph2In_mem (M := M.carrier)
  have hκo := isOrdinal_aleph2In (M := M.carrier)
  have hωκ := omega_subset_alephNatIn (M := M.carrier) 2
  have hPκ := prod_mem P.P_mem hκ
  have hPκi := hasInjectionIn_prod_of_bounds hκ isCardinalIn_aleph2In hωκ P.P_mem hκ
    (hasInjectionIn_trans P.P_mem omega_mem hκ hP (hasInjectionIn_of_subset omega_mem hωκ))
    (hasInjectionIn_refl hκ)
  obtain ⟨e, he, hei⟩ := hasInjectionIn_cntSubsets_aleph2_of_gch hGCH hPκ
    (ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hωκ ZFSet.omega_zero⟩) hPκi
  obtain ⟨g, hg, -, guess⟩ := hg
  obtain ⟨g', hg', hgf', hd⟩ := exists_decoding (hs hκ) (hs he) (hs (cntSubsetsIn_mem hPκ))
    (hs hg) (genericSet_mem_genericExtension _ hG.toIsFilter)
  unfold HasGuesses
  rw [ccc_aleph2In_eq M P hcc hG]
  refine ⟨g', hg', hgf', fun f hf hff R hR hcof hmono ↦ ?_⟩
  obtain ⟨d, hdM, hdf, hdc⟩ := exists_code hP hcc hG hκ he hei hf hff
  obtain ⟨b, hb, hbf, hbx⟩ := exists_ground_bound P hcc2 hG hR fun x hx ↦ by
    obtain ⟨y, hy, -, h⟩ := hcof x hx
    exact ⟨y, hy, h⟩
  have hcof' (x) (hx : x ∈ aleph2In M.carrier) :
      ∃ y ∈ aleph2In M.carrier, x ∈ y ∧ apply b x ∈ y := by
    have hbκ := apply_mem_codomain hbf hx
    have hu := union_mem_of_isOrdinal hκo hx hbκ
    refine ⟨_, isLimitOrdinal_aleph2In.2.2 _ hu, ?_, ?_⟩
    · exact ord_mem_zfSucc_of_subset (hκo.mem hx) (hκo.mem hu) fun _ h ↦
        ZFSet.mem_union.mpr (.inl h)
    · exact ord_mem_zfSucc_of_subset (hκo.mem hbκ) (hκo.mem hu) fun _ h ↦
        ZFSet.mem_union.mpr (.inr h)
  obtain ⟨α, hα, hbound, hcl, hguess⟩ :=
    guess d hdM hdf (fun x y ↦ apply b x ∈ y) (by zfdef) hcof'
      (fun _ _ _ _ _ hz hyz h ↦ (hκo.mem hz).isTransitive _ hyz h)
  refine ⟨α, hα, MillerReflect.CountablyBounded.extend P (isProperIn_of_hasCCC P hcc) hG
    (trans hκ hα) hbound, fun β hβ ↦ ?_, hd α hα (hκo.isTransitive _ hα) f hff d hdf hdc
      hguess⟩
  obtain ⟨γ, hγ, hβγ, hbγ⟩ := hcl β hβ
  have hγκ := hκo.isTransitive _ hα hγ
  obtain ⟨y, hy, hry⟩ := hbx γ hγκ
  exact ⟨γ, hγ, hβγ, hmono γ hγκ y (hκo.isTransitive _ (apply_mem_codomain hbf hγκ) hy)
    α hα ((hκo.mem hα).isTransitive _ hbγ hy) hry⟩

end TopologyByExample.Forcing.OCAZFC
