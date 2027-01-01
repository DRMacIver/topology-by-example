/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Hechler.Stage
public import TopologyByExample.Forcing.HechlerSplitting.Matched
import TopologyByExample.Forcing.FormulaMeta.Parameters
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Recovering the second filter

At a given coordinate the matching relation can be read using the part of the second filter
already constructed. This gives equality of the two extensions even at limit stages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.WithHechler

open TransitiveModel Hechler Book Tower

variable {M : CTM.{u}} {B : Book M} {D : MixedTower.Code.{u}} {A J α β i j g g' : ZFSet.{u}}
  {G H : Set ZFSet.{u}} {V : Set ZFSet.{u}}

/-- Every promise has a counterpart with the same value in the other filter. -/
def Covers (V : Set ZFSet.{u}) (E β g g' i j : ZFSet.{u}) :=
  ∀ ζ ∈ V, ∀ ν ∈ V, ZFSet.pair β (ZFSet.pair i (ZFSet.pair ζ ν)) ∈ E →
    ∃ μ ∈ V, ZFSet.pair β (ZFSet.pair j (ZFSet.pair ζ μ)) ∈ E ∧ ∀ n ∈ ZFSet.omega,
      (∃ p ∈ g, ZFSet.pair n p ∈ ν) ↔ ∃ p ∈ g', ZFSet.pair n p ∈ μ

/-- The matching test on codes, evaluated on two sets of conditions. -/
def Test (V : Set ZFSet.{u}) (S E T A O J β g g' i j : ZFSet.{u}) :=
  (β ∈ T → (∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
    ZFSet.pair β (ZFSet.pair i (ZFSet.pair n m)) ∈ S ↔
    ZFSet.pair β (ZFSet.pair j (ZFSet.pair n m)) ∈ S) ∧
    Covers V E β g g' i j ∧ Covers V E β g' g j i) ∧
  (β ∉ T → (β ∈ O → Coin.Match (β ∈ J) i j) ∧ (β ∉ O → Correspond A β g g' i j))

theorem uniform_test : TreePoset.Uniform.{u} fun V _ ρ ↦
    Test V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) := by
  unfold Test Covers Coin.Match Correspond
  uform_auto [term_headAt, term_readBound, term_nameAt]

private theorem read_bound (ha : Listing M.carrier A) (hβ : β ∈ aleph2In M.carrier)
    (hi : i ∈ aleph1In M.carrier) (hr : ∀ p ∈ fsDomain M.carrier β, p ∈ g ↔ p ∈ G) :
    readBound g (nameAt A β i) = readBound (B.gset β (B.res G β)) (nameAt A β i) := by
  have hu := ((mem_cntSubsetsIn (prod_mem (fsDomain_mem (trans aleph2In_mem hβ))
    (prod_mem natSeqs_mem omega_mem))).mp (ha.at_index hβ hi).2).2.1
  have he : graph g (nameAt A β i) = graph (B.gset β (B.res G β)) (nameAt A β i) := by
    refine ZFSet.ext fun x ↦ ZFSet.mem_sep.trans (Iff.trans (and_congr_right fun _ ↦ ?_)
      ZFSet.mem_sep.symm)
    refine exists_congr fun p ↦ and_congr_left fun hx ↦ ?_
    have hp := (ZFSet.pair_mem_prod.mp (hu hx)).1
    exact (hr p hp).trans ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨hp, h, hp⟩,
      fun h ↦ (ZFSet.mem_sep.mp h).2.1⟩
  unfold readBound
  rw [he]

private theorem covers_iff (ok : D.Ok M.carrier) (ht : β ∈ D.T) (hm : M.carrier ⊆ V)
    (hi : i ∈ aleph1In M.carrier) (hj : j ∈ aleph1In M.carrier)
    (hg : ∀ p ∈ fsDomain M.carrier β, p ∈ g ↔ p ∈ G)
    (hh : ∀ p ∈ fsDomain M.carrier β, p ∈ g' ↔ p ∈ H) :
    Covers V D.E β g g' i j ↔ Covered (B.res G β) (B.res H β) (D.pr β i) (D.pr β j) := by
  have pr {i ζ ν} : ZFSet.pair β (ZFSet.pair i (ZFSet.pair ζ ν)) ∈ D.E ↔
      ZFSet.pair ζ ν ∈ D.pr β i := ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨ok.sub _ _ _ h, h⟩,
      fun h ↦ (ZFSet.mem_sep.mp h).2⟩
  have hmem {i ζ ν} (hx : ZFSet.pair ζ ν ∈ D.pr β i) : ζ ∈ V ∧ ν ∈ V :=
    have hL := sUnion_mem (sUnion_mem (sUnion_mem ok.X_mem))
    ⟨hm (trans hL (fst_mem_sUnion_sUnion (ZFSet.mem_sep.mp hx).1)),
      hm (trans hL (snd_mem_sUnion_sUnion (ZFSet.mem_sep.mp hx).1))⟩
  have val {g i ζ ν : ZFSet.{u}} {G : Set ZFSet.{u}}
      (hg : ∀ p ∈ fsDomain M.carrier β, p ∈ g ↔ p ∈ G)
      (hi : i ∈ aleph1In M.carrier) (hx : ZFSet.pair ζ ν ∈ D.pr β i) (n) :
      (∃ p ∈ g, ZFSet.pair (zfNat n) p ∈ ν) ↔ n ∈ ev (B.res G β) ν := by
    obtain ⟨hl, he⟩ := ok.prom β (ok.T_sub ht) i hi
    have hζ := (pair_mem_low.mp (he.symm ▸ hx)).2
    refine exists_congr fun p ↦ and_congr_left fun h ↦ ?_
    have hp := ok.closed β ht _ hl ζ hζ ν hx _ p h
    exact (hg p hp).trans ⟨fun h ↦ ⟨h, hp⟩, And.left⟩
  constructor
  · intro h ζ ν hx
    obtain ⟨μ, -, hμ, he⟩ := h ζ (hmem hx).1 ν (hmem hx).2 (pr.mpr hx)
    exact ⟨μ, pr.mp hμ, Set.ext fun n ↦ (val hg hi hx n).symm.trans
      ((he _ (zfNat_mem_omega n)).trans (val hh hj (pr.mp hμ) n))⟩
  intro h ζ _ ν _ hx
  obtain ⟨μ, hμ, he⟩ := h ζ ν (pr.mp hx)
  refine ⟨μ, (hmem hμ).2, pr.mpr hμ, fun n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  rw [val hg hi (pr.mp hx), val hh hj hμ, he]

/-- Only the restrictions to the earlier stages matter in the matching test. -/
theorem test_iff (ok : D.Ok M.carrier) (ha : Listing M.carrier A)
    (hβ : β ∈ aleph2In M.carrier)
    (hm : M.carrier ⊆ V) (hi : i ∈ aleph1In M.carrier) (hj : j ∈ aleph1In M.carrier)
    (hg : ∀ p ∈ fsDomain M.carrier β, p ∈ g ↔ p ∈ G)
    (hh : ∀ p ∈ fsDomain M.carrier β, p ∈ g' ↔ p ∈ H) :
    Test V D.S D.E D.T A (aleph1In M.carrier) J β g g' i j ↔
      Pair D B A J β (B.res G β) (B.res H β) i j := by
  by_cases ht : β ∈ D.T
  · simp only [Test, Pair, ht, true_implies, not_true_eq_false, false_implies, and_true, ↓reduceIte,
      covers_iff (B := B) ok ht hm hi hj hg hh, covers_iff (B := B) ok ht hm hj hi hh hg]
    constructor
    · exact fun ⟨hs, hf, hb⟩ ↦ ⟨funext fun n ↦ funext fun m ↦ propext
        (hs _ (zfNat_mem_omega n) _ (zfNat_mem_omega m)), hf, hb⟩
    intro ha
    refine ⟨fun n hn m hm ↦ ?_, ha.forth, ha.back⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact iff_of_eq (congrFun (congrFun ha.stem n) m)
  by_cases ho : β ∈ aleph1In M.carrier
  · simp [Test, Pair, ht, ho]
  simp [Test, Pair, ht, ho, Correspond, read_bound (B := B) ha hβ hi hg,
    read_bound (B := B) ha hβ hj hh]

/-- Recover extensions and tower permutations by induction for any symmetric
matching that uses the ordinary tower matches. The induction step need only
recover one inclusion of the current extensions. -/
theorem recover_of_match {R : CoordinateMatch.{u}} (ok : D.Ok M.carrier) (full : D.Full M.carrier)
    (tower : IsTower D B) (hi : B.Index α) (hg : IsGeneric (B.poset hi) G)
    (hh : IsGeneric (B.poset hi) H) (hp : B.Matched R α G H)
    (symm : ∀ {β G H i j}, R β G H i j → R β H G j i)
    (matchTower : ∀ β ∈ D.T, ∀ {G H i j}, Match D β G H i j → R β G H i j)
    (read : ∀ δ, δ ⊆ α → ∀ hj : B.Index δ, ∀ {G H}, IsGeneric (B.poset hj) G →
      IsGeneric (B.poset hj) H → B.Matched R δ G H →
      (∀ β ∈ δ, B.ext β (B.res G β) = B.ext β (B.res H β)) →
      (∀ β ∈ δ, Related D B β (B.res G β) (B.res H β)) → B.ext δ H ⊆ B.ext δ G) :
    B.ext α G = B.ext α H ∧ Related D B α G H := by
  induction α using ZFSet.inductionOn generalizing G H with
  | _ α ih =>
  have step (β) (hβ : β ∈ α) :=
    have hj := B.index_of_mem hi hβ
    have hs := B.subset_of_mem hi hβ
    ih β hβ hj (res_generic hi hj hs hg) (res_generic hi hj hs hh) (hp.res hi hj hs hg hh)
      (fun δ hδ ↦ read δ (hδ.trans hs))
  have hs : B.Matched R α H G :=
    fun β hβ i hi j hj e ↦ (hp β hβ j hj i hi (symm e)).symm
  have he := Set.Subset.antisymm
    (read α (fun _ h ↦ h) hi hh hg hs (fun _ hβ ↦ (step _ hβ).1.symm)
      fun _ hβ ↦ (step _ hβ).2.symm)
    (read α (fun _ h ↦ h) hi hg hh hp (fun _ hβ ↦ (step _ hβ).1) fun _ hβ ↦ (step _ hβ).2)
  refine ⟨he, fun γ ht hs ↦ ?_, fun β ht hβ ↦ (step β hβ).2.tow_eq ok ht tower hi hβ hg hh
    full (fun i hi j hj hm ↦ hp β hβ i hi j hj (matchTower β ht hm))⟩
  rcases ((B.index_ordinal (B.index_lt (ok.T_sub ht))).mem_trichotomous
    (B.index_ordinal hi)) with hm | rfl | hm
  · exact (step γ hm).1
  · rwa [res_self hi hg, res_self hi hh]
  exact (ZFSet.mem_irrefl _ (hs hm)).elim

variable (h : WithHechler D B A) (hJ : J ∈ M.carrier) (hi : B.Index α)
  (hg : IsGeneric (B.poset hi) G) (hh : IsGeneric (B.poset hi) H)
  (hp : Paired D B A J α G H)
include h hJ hg hh hp

private theorem ext_sub (he : ∀ β ∈ α, B.ext β (B.res G β) = B.ext β (B.res H β))
    (hr : ∀ β ∈ α, Related D B β (B.res G β) (B.res H β)) : B.ext α H ⊆ B.ext α G := by
  have := ext_model hi hg
  have hm := subset_ext hi hg
  let R (S β j : ZFSet.{u}) := ∃ i ∈ aleph1In M.carrier,
    (∃ p ∈ B.gset α G, ZFSet.pair β i ∈ p) ∧
    Test (B.ext α G) D.S D.E D.T A (aleph1In M.carrier) J β (B.gset α G) S i j
  have hd : Definable3 (B.ext α G) R := by
    have hS := hm h.ok.S_mem
    have hE := hm h.ok.E_mem
    have hT := hm h.ok.T_mem
    have hA := hm h.list.mem
    have hO := hm (aleph1In_mem (M := M.carrier))
    have hG := gset_mem_ext hi hg
    have hJ := hm hJ
    unfold Definable3 R
    zfparams [hO, hG, hS, hE, hT, hA, hJ] using [uniform_test]
  have hp' : B.Matched (Pair D B A J) α G H := hp
  refine hp'.ext_sub hi hg hh he (fun β hβ j hj ↦ ?_) hd (fun β hβ j hj S hs ↦ ?_)
  · have hβ' := B.index_subset hi hβ
    have hjb := B.index_lt hβ'
    have hsub := B.subset_of_mem hi hβ
    obtain ⟨i, hv, hu⟩ := (h.transport hβ' (res_generic hi hjb hsub hh)
      (res_generic hi hjb hsub hg) (he β hβ).symm (hr β hβ).symm J).total _ hj
    exact ⟨_, hv, hu.symm⟩
  refine exists_congr fun i ↦ and_congr_right fun hv ↦ and_congr ?_
    (test_iff h.ok h.list (B.index_subset hi hβ) hm hv hj (fun _ _ ↦ mem_gset hi hg) hs)
  simp only [mem_coord, hv, true_and, mem_gset hi hg]

/-- Paired filters give the same extensions and the same tower permutations. -/
theorem recover :
    B.ext α G = B.ext α H ∧ Related D B α G H :=
  recover_of_match (R := Pair D B A J) h.ok h.full h.tower hi hg hh hp Pair.symm
    (fun _ ht _ _ _ _ he ↦ by simpa only [Pair, ht, ↓reduceIte]) fun _ _ hj _ _ h₁ h₂ ht ↦
      ext_sub h hJ hj h₁ h₂ ht

end TopologyByExample.Forcing.MixedTower.WithHechler
