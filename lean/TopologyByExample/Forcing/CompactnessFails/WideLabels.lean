/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.WideCaught
public import TopologyByExample.Forcing.HechlerSouslin.Admissible
public import TopologyByExample.Forcing.Layer024
public import TopologyByExample.Forcing.LongMixedTower.WideStages
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.CompactnessFails.WideTables
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.RandomTreeIteration.Labels
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Iterations of large posets that preserve catching with labels

Let the rows of a relation `r` on `ω₁ × I` catch a family `E` with labels. We show that this is
preserved by finite support ccc iterations of posets on a set `W ⊇ ω₁` in which each iterand

* has a clustered colouring, or
* is a padded order on `ω₁` with a linked colouring with labels, or
* is a padded ccc order on `ω₁` with countable traces.

The set `W` may have size larger than `ℵ₁`, and the continuum of the first model may be large.

* `Frame.IsTempered`: the condition on the stages.
* `Frame.catchesLabelled_extend`: the preservation theorem.

The proof is adapted from `TopologyByExample.Forcing.RandomTreeIteration.Labels`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CanjarIteration HechlerSouslin

/-- An admissible order is ccc. -/
theorem HechlerSouslin.Admissible.relCCC {N : Set ZFSet.{u}} [TransitiveModel N] {S R : ZFSet.{u}}
    (hS : S ∈ N) (h0 : ∅ ∈ S) (h : Admissible N S (aleph1In N) R) :
    Frame.RelCCC N (aleph1In N) R := by
  intro A hA hAW hAa
  by_contra hu
  obtain ⟨i, hi, hif, hii⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
  have ho := aleph1In_mem (M := N)
  have h1 : (insert ∅ ∅ : ZFSet.{u}) ∈ N := insert_mem (empty_mem N) (empty_mem N)
  let W := ZFSet.sep (fun z ↦ ∃ ξ ∈ aleph1In N, ∃ η ∈ aleph1In N, z = ZFSet.pair ξ
    (ZFSet.pair η ∅) ∧ ZFSet.pair ξ η ∈ i) (ZFSet.prod (aleph1In N) (ZFSet.prod (aleph1In N) S))
  have hW : W ∈ N := by
    have hN := empty_mem N
    exact sep_mem' (prod_mem ho (prod_mem ho hS)) (by definable_terms)
  have hWm {ξ η s : ZFSet.{u}} (h : ZFSet.pair ξ (ZFSet.pair η s) ∈ W) : ZFSet.pair ξ η ∈ i := by
    obtain ⟨-, ξ', -, η', -, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he'
    exact h
  obtain ⟨ξ, hξ, ξ', hξ', hne, η, hη, η', hη', s, hs, s', hs', h2, h3, h4, -⟩ :=
    h.linked W hW fun γ hγ ↦ by
      have hs := isLimitOrdinal_aleph1In.2.2 γ hγ
      obtain ⟨η, hη, -⟩ := hif.2 _ hs
      have hηW := hAW (ZFSet.pair_mem_prod.mp (hif.1 hη)).2
      exact ⟨_, hs, ZFSet.mem_insert _ _, η, hηW, ∅, h0, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.pair_mem_prod.mpr ⟨hηW, h0⟩⟩, _, hs, η, hηW, rfl, hη⟩⟩
  have hi1 := hWm h2
  have hi2 := hWm h3
  have hA1 := (ZFSet.pair_mem_prod.mp (hif.1 hi1)).2
  have hA2 := (ZFSet.pair_mem_prod.mp (hif.1 hi2)).2
  exact hAa η hA1 η' hA2 (fun he ↦ hne (hii ξ hξ ξ' hξ' _ hA1 hi1 (he ▸ hi2))) h4

namespace Frame

variable {M : CTM.{u}} (I : Frame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

/-- The iterand at each stage has a clustered colouring, or is a padded order on `ω₁` which has a
linked colouring with labels or is ccc with countable traces. -/
@[expose] def IsTempered (d : EscapeData.{u}) : Prop :=
  ∀ (β : ZFSet.{u}) (hβ : β ∈ I.L), I.Good β (I.le book β) (apply book β) ∧
    ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K),
      (∃ c ∈ (M.extend _ hK).carrier, Clustered (M.extend _ hK).carrier I.W
        (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)) c) ∨
      ∃ S ∈ (M.extend _ hK).carrier, S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        I.eval (apply book β) (genericSet (I.before hb hbf hβ) K) =
          pad (aleph1In M.carrier) S I.W ∧
        ((∃ c ∈ (M.extend _ hK).carrier, ∃ e ∈ (M.extend _ hK).carrier, Linked d S c e) ∨
          RelCCC (M.extend _ hK).carrier (aleph1In M.carrier) S ∧
            CountableTraces (aleph1In M.carrier) S)

variable {I hb hbf}

/-- A stage keeps the property. -/
private theorem catchesLabelled_succ {d : EscapeData.{u}} (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j)
    (hFb : ∀ O ∈ d.F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ d.Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ d.F) {X r E : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hXc : IsCountableIn M.carrier (ZFSet.prod X d.F))
    (hWI : aleph1In M.carrier ⊆ I.W) (hB : I.IsTempered hb hbf d) (hr : r ∈ M.carrier)
    (hE : E ∈ M.carrier) (hEX : ∀ e ∈ E, e ⊆ X)
    (hs : Spined M.carrier (aleph1In M.carrier) X r E) {β : ZFSet.{u}} (hβ : β ∈ I.L)
    (hα : insert β β ∈ insert I.L I.L) (hccc : HasCCC M.carrier (I.before hb hbf hβ))
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G)
    (hK : IsGeneric (I.before hb hbf hβ) (I.res G β))
    (h : CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hK).carrier) :
    CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hG).carrier := by
  obtain ⟨hgood, hB⟩ := hB β hβ
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hK
  have hW1 := aleph1In_mem (M := M.carrier)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hF := apply_mem_codomain hbf hβ
  obtain ⟨R, hRe⟩ : ∃ R, R = I.eval (apply book β) (genericSet (I.before hb hbf hβ) (I.res G β)) :=
    ⟨_, rfl⟩
  have hR : R ∈ (M.extend _ hK).carrier := hRe ▸
    I.eval_mem_ext hMK hF (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨hrefl, htop, htr⟩ := (I.iter_isPreorder_iff hb hbf (ZFSet.mem_insert_of_mem _ hβ) hF).mp
    hgood _ hK
  have hB := hB _ hK
  change ∀ ξ ∈ I.W, ZFSet.pair ξ ξ ∈ I.eval (apply book β)
    (genericSet (I.before hb hbf hβ) (I.res G β)) at hrefl
  change ∀ ξ ∈ I.W, ZFSet.pair ξ ∅ ∈ I.eval (apply book β)
    (genericSet (I.before hb hbf hβ) (I.res G β)) at htop
  change ∀ ξ η ζ, ZFSet.pair ξ η ∈ I.eval (apply book β) (genericSet (I.before hb hbf hβ)
    (I.res G β)) → ZFSet.pair η ζ ∈ I.eval (apply book β) (genericSet (I.before hb hbf hβ)
    (I.res G β)) → ZFSet.pair ξ ζ ∈ I.eval (apply book β) (genericSet (I.before hb hbf hβ)
    (I.res G β)) at htr
  rw [← hRe] at hrefl htop htr hB
  obtain ⟨H, hHW, hdir, hgen, htab⟩ := I.exists_tables (hβ := hβ) (hα := hα) hgood hG hK hRe hrefl
    (prod_mem hW1 hd.Z)
  refine CatchesLabelled.of_tables (hMK I.W_mem) hR (hMK hW1) (hMK hd.Z) (hMK hd.F) (hMK hr)
    (hMK hE) hHW hrefl htr hdir hgen htab fun T hT hTd η hη ↦ ?_
  rcases hB with ⟨c, hc, hcol⟩ | ⟨S, hS, hSs, hRS, hcase⟩
  · exact hcol.covers_or_bounds (hMK I.W_mem) h1.symm (hMK hd.Z) (hMK hr) hR hT hc hFb hFs hrefl
      htr hTd (hs.mono hMK) h hη
  · have hSm {a b : ZFSet.{u}} (ha : a ∈ aleph1In M.carrier) (hb : b ∈ aleph1In M.carrier) :
        ZFSet.pair a b ∈ R ↔ ZFSet.pair a b ∈ S := by
      rw [hRS, pair_mem_pad h0, ret_of_mem ha, ret_of_mem hb]
      exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨hWI ha, hWI hb, h⟩⟩
    have hrefl' (ζ) (hζ : ζ ∈ aleph1In M.carrier) : ZFSet.pair ζ ζ ∈ S :=
      (hSm hζ hζ).mp (hrefl ζ (hWI hζ))
    rw [hRS] at hTd ⊢
    rcases hcase with ⟨c, hc, e, he, hL⟩ | ⟨hSc, hSt⟩
    · have := hL.covers_or_bounds (hd.mono hMK) (hW.trans h1.symm) (hW.symm ▸ hWI) (hMK hj) hJ hS
        (hW.symm ▸ hSs) hT hc he (hW.symm ▸ hrefl') (hW.symm ▸ hTd) (hW.symm ▸ h) hη
      rwa [hW] at this
    · have := CountableTraces.covers_or_bounds (N := (M.extend _ hK).carrier) (r := r) (E := E)
        (h1.symm ▸ hWI) (hMK hd.Z) (hMK hd.F) (hMK hX) (hXc.in_larger_model hMK) (hMK hr) hEX hS
        (h1.symm ▸ hSs) (h1.symm ▸ hrefl')
        (h1.symm ▸ fun ζ hζ ↦ (hSm hζ h0).mp (htop ζ (hWI hζ)))
        (fun a b c hab hbc ↦ by
          obtain ⟨ha, hb⟩ := ZFSet.pair_mem_prod.mp (hSs hab)
          have hc := (ZFSet.pair_mem_prod.mp (hSs hbc)).2
          exact (hSm ha hc).mp (htr _ _ _ ((hSm ha hb).mpr hab) ((hSm hb hc).mpr hbc)))
        (h1.symm ▸ hSc) (h1.symm ▸ hSt) hT (h1.symm ▸ hTd) (h1.symm ▸ h) hη
      rwa [h1] at this

/-- A limit with a countable cofinal set keeps the property. -/
private theorem catchesLabelled_limit {Z F r E α K : ZFSet.{u}} (hZ : Z ∈ M.carrier)
    (hα : α ∈ insert I.L I.L) (hccc : HasCCC M.carrier (I.poset book hb hbf α hα))
    (h0 : α ≠ ∅) (hlim : ∀ β ∈ α, insert β β ∈ α) (hK : K ∈ M.carrier)
    (hKc : IsCountableIn M.carrier K) (hKα : K ⊆ α) (hcof : ∀ γ ∈ α, ¬ K ⊆ γ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G)
    (h : ∀ β, ∀ hβ : β ∈ α,
      ∀ hK : IsGeneric (I.poset book hb hbf β (I.stage_of_mem hα hβ)) (I.res G β),
        CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hK).carrier) :
    CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hG).carrier := by
  intro Y hY hYs hu
  have hαM := I.stage_mem hα
  have hαo := I.ordinal hα
  have hW := aleph1In_mem (M := M.carrier)
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hG
  obtain ⟨D, hD, -, hYD⟩ := exists_decisions M _ hG hY (prod_mem hW hZ)
  have hWG := hMG hW
  have hZG := hMG hZ
  have hDG := hMG hD
  have hαG := hMG hαM
  have hIG := hMG I.W_mem
  obtain ⟨g, hg⟩ : ∃ g, g = genericSet (I.poset book hb hbf α hα) G := ⟨_, rfl⟩
  have hgG : g ∈ (M.extend _ hG).carrier := hg ▸ genericSet_mem_genericExtension _ hG.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ g ↔ p ∈ G := hg ▸ mem_genericSet hG.subset
  have hR : Definable2 (M.extend _ hG).carrier (fun β ξ ↦ ∃ p ∈ g,
      (∀ x ∈ α, ∀ ζ ∈ I.W, ZFSet.pair x ζ ∈ p → x ∈ β) ∧
        ∃ y ∈ Z, ZFSet.pair p (ZFSet.pair ξ y) ∈ D) := by
    unfold Definable2
    definable_terms
  have hA : ZFSet.sep (fun ξ ↦ ∃ y ∈ Z, ZFSet.pair ξ y ∈ Y) (aleph1In M.carrier) ∈
      (M.extend _ hG).carrier := sep_mem' hWG (by definable_terms)
  obtain ⟨β, hβK, hβu⟩ := exists_unbounded_piece (N := (M.extend _ hG).carrier) (hMG hK)
    (hKc.in_larger_model hMG) hA hR (fun β hβ ↦ by
      obtain ⟨ξ, y, hξy, hβξ⟩ := hu β (h1 ▸ hβ)
      obtain ⟨hξ, hy⟩ := ZFSet.pair_mem_prod.mp (hYs hξy)
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, y, hy, hξy⟩, hβξ⟩) (h1.symm ▸ ZFSet.sep_subset) fun ξ hξ ↦ by
      obtain ⟨hξ, y, hy, hξy⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨p, hp, hpD⟩ := (hYD _ (hYs hξy)).mp hξy
      obtain ⟨-, hps, -, hpf⟩ := (I.mem_conds hαM).mp (hG.subset hp)
      obtain ⟨γ, hγ, hpγ⟩ := exists_bound_finite_subset_limit hαo h0 hlim (fun x hx ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hx
        exact (ZFSet.pair_mem_prod.mp (hps hy)).1) hpf
      obtain ⟨β, hβK, hβγ⟩ : ∃ β ∈ K, β ∉ γ := by
        by_contra! h
        exact hcof γ hγ h
      have hγβ : γ ⊆ β := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hγ) (hαo.mem (hKα hβK)) with h | rfl | h
        exacts [(hαo.mem (hKα hβK)).isTransitive _ h, fun _ h ↦ h, (hβγ h).elim]
      exact ⟨β, hβK, p, hgm.mpr hp, fun x _ ζ _ hx ↦ hγβ (hpγ (mem_dom.mpr ⟨ζ, hx⟩)), y, hy, hpD⟩
  rw [h1] at hβu
  have hβ := hKα hβK
  have hβi := I.stage_of_mem hα hβ
  have hs : β ⊆ α := hαo.isTransitive _ hβ
  have hKβ := I.iter_generic_restrict hb hbf hα hβi hs hG
  have hMK : M.carrier ⊆ (M.extend _ hKβ).carrier := subset_genericExtension _ hKβ.one_mem
  have hWK := hMK hW
  have hZK := hMK hZ
  have hDK := hMK hD
  obtain ⟨k, hk⟩ : ∃ k, k = genericSet (I.poset book hb hbf β hβi) (I.res G β) := ⟨_, rfl⟩
  have hkK : k ∈ (M.extend _ hKβ).carrier := hk ▸ genericSet_mem_genericExtension _ hKβ.toIsFilter
  have hkm {p : ZFSet.{u}} : p ∈ k ↔ p ∈ I.res G β := hk ▸ mem_genericSet hKβ.subset
  let A := ZFSet.pairSep (fun ξ y ↦ ∃ p ∈ k, ZFSet.pair p (ZFSet.pair ξ y) ∈ D)
    (aleph1In M.carrier) Z
  have hA : A ∈ (M.extend _ hKβ).carrier := pairSep_mem (by
    unfold Definable2
    definable_terms) hWK hZK
  have hAY {ξ y : ZFSet.{u}} (h : ZFSet.pair ξ y ∈ A) : ZFSet.pair ξ y ∈ Y := by
    obtain ⟨hξ, hy, p, hp, hpD⟩ := pair_mem_pairSep.mp h
    exact (hYD _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩)).mpr ⟨p, (hkm.mp hp).1, hpD⟩
  obtain ⟨η, y, hηy, e, he, hcov⟩ := h β hβ hKβ A hA (fun z hz ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩) fun b hb ↦ by
      obtain ⟨ξ, hξ, ⟨p, hp, hpd, y, hy, hpD⟩, hbξ⟩ := hβu b hb
      have hpG := hgm.mp hp
      have hpβ : p ∈ I.conds β := (I.mem_conds_iff (I.stage_mem hβi) hαM hs).mpr
        ⟨hG.subset hpG, fun x hx ↦ by
          obtain ⟨ζ, hx⟩ := mem_dom.mp hx
          have h := ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp (hG.subset hpG)).2.1 hx)
          exact hpd x h.1 ζ h.2 hx⟩
      exact ⟨ξ, y, pair_mem_pairSep.mpr ⟨(ZFSet.mem_sep.mp hξ).1, hy, p,
        hkm.mpr ⟨hpG, hpβ⟩, hpD⟩, hbξ⟩
  refine ⟨η, y, hAY hηy, e, he, fun O hO ha i hi ↦ ?_⟩
  obtain ⟨ξ, y', h1, h2⟩ := hcov O hO ha i hi
  exact ⟨ξ, y', hAY h1, h2⟩

/-- The empty stage adds no sets. -/
private theorem no_new_zero (hα : ∅ ∈ insert I.L I.L) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf ∅ hα) G) {X C : ZFSet.{u}} (hX : X ∈ M.carrier)
    (hC : C ∈ (M.extend _ hG).carrier) (hCX : C ⊆ X) : C ∈ M.carrier := by
  obtain ⟨E, hE, -, hCE⟩ := exists_decisions M _ hG hC hX
  have hD : Definable1 M.carrier (fun i ↦ ZFSet.pair ∅ i ∈ E) :=
    ((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := M.carrier) [∅, E]
      (by simp [empty_mem, hE])).of_iff fun _ _ ↦ Iff.rfl
  have h0 {p : ZFSet.{u}} (hp : p ∈ G) : p = ∅ := (ZFSet.eq_empty _).mpr fun z hz ↦ by
    obtain ⟨x, hx, -⟩ := ZFSet.mem_prod.mp
      (((I.mem_conds (empty_mem M.carrier)).mp (hG.subset hp)).2.1 hz)
    exact ZFSet.notMem_empty _ hx
  have he : C = ZFSet.sep (fun i ↦ ZFSet.pair ∅ i ∈ E) X := by
    ext i
    rw [ZFSet.mem_sep]
    constructor
    · intro hi
      obtain ⟨p, hp, h⟩ := (hCE i (hCX hi)).mp hi
      exact ⟨hCX hi, h0 hp ▸ h⟩
    · exact fun ⟨hi, h⟩ ↦ (hCE i hi).mpr ⟨_, hG.one_mem, (h0 hG.one_mem).symm ▸ h⟩
  exact he ▸ sep_mem_of_definable hD hX

/-- **Preservation of catching with labels.** If the rows of `r` catch a family `E` with spines in
the first model, with labels, then they do so in the extension by each stage of a ccc iteration with
tempered iterands. -/
theorem catchesLabelled_extend {d : EscapeData.{u}} (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j)
    (hFb : ∀ O ∈ d.F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ d.Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ d.F) {X r E : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hXc : IsCountableIn M.carrier (ZFSet.prod X d.F))
    (hWI : aleph1In M.carrier ⊆ I.W) (hB : I.IsTempered hb hbf d)
    (hccc : ∀ (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L),
      HasCCC M.carrier (I.poset book hb hbf α hα))
    (hr : r ∈ M.carrier) (hE : E ∈ M.carrier) (hEX : ∀ e ∈ E, e ⊆ X)
    (hs : Spined M.carrier (aleph1In M.carrier) X r E)
    (h : CatchesLabelled (aleph1In M.carrier) d.Z d.F r E M.carrier) (α : ZFSet.{u}) :
    ∀ (hα : α ∈ insert I.L I.L) (G : Set ZFSet.{u})
      (hG : IsGeneric (I.poset book hb hbf α hα) G),
      CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hG).carrier := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα G hG
  have hW1 := aleph1In_mem (M := M.carrier)
  have hXF := prod_mem hX hd.F
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  by_cases h0 : α = ∅
  · subst h0
    exact h.of_no_new hMG hW1 hd.Z hd.F hX hr hE hEX fun C hC hCX ↦ no_new_zero hα hG hXF hC hCX
  by_cases hlim : ∀ β ∈ α, insert β β ∈ α
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro Y hY hYs hu
      obtain ⟨β, hβ, hK, hC⟩ := I.no_new_limit hα (hccc α hα) h0 hlim omega_mem (fun _ h ↦ h) hno
        hG hXF hXc (code_mem (hMG hW1) (hMG hd.Z) (hMG hd.F) (hMG hX) (hMG hr) hY) fun z hz ↦ by
          obtain ⟨i, hi, O, hO, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact (ih β hβ _ _ hK).of_code (hMK hW1) (hMK hd.Z) (hMK hd.F) (hMK hX) (hMK hr) (hMK hE) hEX
        hC hYs hu
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact catchesLabelled_limit hd.Z hα (hccc α hα) h0 hlim hK hKc hKα hcof hG
        fun β hβ hK ↦ ih β hβ _ _ hK
  · push Not at hlim
    obtain ⟨β, hβ, hno⟩ := hlim
    obtain rfl : insert β β = α := by
      rcases ZFSet.mem_insert_iff.mp (FSCond.succ_mem_insert (I.ordinal hα) hβ) with h | h
      exacts [h, (hno h).elim]
    have hβL := I.stage_subset hα hβ
    have hK := I.iter_generic_restrict hb hbf hα (ZFSet.mem_insert_of_mem _ hβL)
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    exact catchesLabelled_succ hd hW hj hJ hFb hFs hX hXc hWI hB hr hE hEX hs hβL hα
      (hccc β _) hG hK (ih β hβ _ _ hK)

end Frame

end TopologyByExample.Forcing
