/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.CentredOrder
public import TopologyByExample.Forcing.PnRows.NextStage
public import TopologyByExample.Forcing.TreeCentred.Conflicts
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Boolean.Factorization.Relation
import TopologyByExample.Forcing.FormulaMeta.Forcing
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Centred families after a free set order on a tree

Consider a finite support iteration which has the property of centred families,
for a class of extensions admitting thinning. The property passes to the next
stage when the iterand is either σ-centred or the free set forcing on a thin
subrelation of an Aronszajn order. The choice can depend on the generic filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel TreePoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {Nice : CTM.{u} → Prop} {G : Set ZFSet.{u}} {Q : P.Name} {q v I J : ZFSet.{u}}

local notation "O" => aleph1In M.carrier

private def Joint (M : CTM.{u}) (Nice : CTM.{u} → Prop) {P : ForcingPoset M.carrier}
    (Q : P.Name) (q v I : ZFSet.{u}) : Prop :=
  ∃ N, Nice N ∧ ∃ K ∈ N.carrier, K ⊆ I ∧ IsCofinalAleph1In N.carrier K ∧
    ∀ F : Finset ZFSet.{u}, (∀ i ∈ F, i ∈ K) → ∃ G, ∃ hG : IsGeneric P G,
      ∃ ζ ∈ aleph1In M.carrier, ∀ i ∈ F, apply q i ∈ G ∧ ZFSet.pair ζ (apply v i) ∈ Q.eval hG

private theorem joint_tree (hP : HasCCC M.carrier P) (hc : HasCentred M Nice P)
    (hn : IsThinning M Nice) (hq : q ∈ M.carrier) (hv : v ∈ M.carrier)
    (hvf : ZFSet.IsFunc O O v) (hi : I ∈ M.carrier) (hio : I ⊆ O)
    (hG : IsGeneric P G) (hji : J ⊆ I) (hju : IsCofinalAleph1In M.carrier J)
    (hqG : ∀ j ∈ J, apply q j ∈ G) {S Z : P.Name}
    (ht : IsAronszajnOrder (M.extend P hG).carrier O (S.eval hG))
    (hz : TreeCopy (M.extend P hG).carrier (S.eval hG) (Q.eval hG) (Z.eval hG)) :
    Joint M Nice Q q v I := by
  have ho := aleph1In_mem (M := M.carrier)
  have hu : Uniform.{u} fun V _ ρ ↦ IsAronszajnOrder V (ρ 3) (ρ 0) ∧
      TreeCopy V (ρ 0) (ρ 1) (ρ 2) :=
    (uniform_aronszajn.reindex (fun | 0 => 3 | _ => 0)).and uniform_treeCopy
  have he₀ := P.on_cone (ForcingPoset.Name.env [S, Q, Z, P.checkName ho]) _ hu hG
  simp only [forcing_simps] at he₀
  obtain ⟨p, hp, he⟩ := he₀ ⟨ht, hz⟩
  have hlabels := prod_mem (finSubsetsIn_mem ho) (omega_mem (M := M.carrier))
  obtain ⟨L, hL, hl⟩ := exists_reads_of_uniform ho hlabels Z
    (Φ := fun V _ ↦ Label V) uniform_label
  have val {i} (h : i ∈ I) := apply_mem_codomain hvf (hio h)
  obtain ⟨K, hK, hki, hku, r, hr, hrf, f, hf, hff, hd⟩ :=
    exists_decided_family hi hio hq hv hlabels hL hG hp fun γ hγ ↦ by
      obtain ⟨i, hij, hγi⟩ := hju _ hγ
      have h1 := ccc_aleph1In_eq M P hP hG
      have hx := val (hji hij)
      obtain ⟨d, hD, hx'⟩ := hz.label h1 (h1.symm ▸ hx)
      exact ⟨i, hji hij, hγi, hqG i hij, d, hD, (hl G hG _ hx _ hD).mpr hx'⟩
  choose! s hs n hnum hsn using fun i (hik : i ∈ K) ↦
    ZFSet.mem_prod.mp (apply_mem_codomain hff (hio (hki hik)))
  obtain ⟨A, hA, ha⟩ := exists_reads ho ho S
  obtain ⟨B, hB, hb⟩ := exists_reads_of_uniform ho ho Z
    (Φ := fun V _ ↦ Conflict V) uniform_conflict
  have h : Labelled M P Q S Z A B r v K s n := by
    refine ⟨hki.trans hio, fun _ hi ↦ val (hki hi), hs, hnum,
      fun G hG _ hx _ hy ↦ ⟨ha G hG _ hx _ hy, hb G hG _ hx _ hy⟩, fun G hG i hi hrG ↦ ?_⟩
    obtain ⟨hp, -, hh⟩ := hd i hi G hG hrG
    exact ⟨(he G hG hp).1, (he G hG hp).2, hsn _ hi ▸
      (hl G hG _ (val (hki hi)) _ (apply_mem_codomain hff (hio (hki hi)))).mp hh⟩
  obtain ⟨N, hN, W, hw, hwk, hwu, h'⟩ := h.centred hP hc hn hK hku hr hrf hA hB hv hf hsn
  refine ⟨N, hN, _, hw, hwk.trans hki, hwu, fun F hF ↦ ?_⟩
  obtain ⟨G, hg, ζ, hζ, h⟩ := h' F hF
  exact ⟨G, hg, ζ, hζ, fun i hi ↦
    ⟨(hd i (hwk (hF i hi)) G hg (h i hi).1).2.1, (h i hi).2⟩⟩

private theorem joint_centred (hP : HasCCC M.carrier P) (hc : HasCentred M Nice P)
    (hq : q ∈ M.carrier) (hv : v ∈ M.carrier)
    (hvf : ZFSet.IsFunc O O v) (hi : I ∈ M.carrier) (hio : I ⊆ O)
    (hG : IsGeneric P G) (hj : J ∈ (M.extend P hG).carrier)
    (hji : J ⊆ I) (hju : IsCofinalAleph1In M.carrier J)
    (hqG : ∀ j ∈ J, apply q j ∈ G) (ht : IsCentredOrder (M.extend P hG).carrier O (Q.eval hG)) :
    Joint M Nice Q q v I := by
  classical
  have h1 := ccc_aleph1In_eq M P hP hG
  have hm : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have ho := aleph1In_mem (M := M.carrier)
  have hω := omega_mem (M := M.carrier)
  have hju' : IsCofinalAleph1In (M.extend P hG).carrier J := fun γ hγ ↦ hju _ (h1 ▸ hγ)
  have hv' := hm hv
  obtain ⟨E, hE, he⟩ := ht.colours
  obtain ⟨n, hn, hnu⟩ := hju'.exists_fibre hj (h1.symm ▸ hji.trans hio) (hm hω)
    isCountableIn_omega (K := fun i n ↦ ZFSet.pair (apply v i) n ∈ E) (by zfdef) fun i hij ↦
      he.total _ (apply_mem_codomain hvf (hio (hji hij)))
  obtain ⟨t, ht, htn, rfl⟩ := hE
  let Z : P.Name := ⟨t, ht, htn⟩
  have hold : ∀ a ∈ finSubsetsIn M.carrier O, (∀ x ∈ a, ZFSet.pair x n ∈ Z.eval hG) →
      ∃ z ∈ O, ∀ x ∈ a, ZFSet.pair z x ∈ Q.eval hG := by
    intro a ha hh
    obtain ⟨-, hs, hf⟩ := (mem_finSubsetsIn ho).mp ha
    obtain ⟨z, hz, hz'⟩ := he.bound _ hn hf.finite.toFinset fun x hx ↦
      ⟨hs (hf.finite.mem_toFinset.mp hx), hh x (hf.finite.mem_toFinset.mp hx)⟩
    exact ⟨z, hz, fun _ hx ↦ hz' _ (hf.finite.mem_toFinset.mpr hx)⟩
  have hh := (cone% P [w := P.checkName ho, f := P.checkName (finSubsetsIn_mem ho),
    c := P.checkName (trans hω hn), e := Z, r := Q] in _V =>
      ∀ a ∈ f, (∀ x ∈ a, ZFSet.pair x c ∈ e) → ∃ z ∈ w, ∀ x ∈ a, ZFSet.pair z x ∈ r) hG
  simp only [forcing_simps] at hh
  obtain ⟨p, hp, hstable⟩ := hh hold
  obtain ⟨A, hA, ha⟩ := exists_reads ho (singleton_mem (trans hω hn)) Z
  obtain ⟨K, hK, hki, hku, r, hr, hrf, f, -, hff, hd⟩ :=
    exists_decided_family hi hio hq hv (singleton_mem (trans hω hn)) hA hG hp fun γ hγ ↦ by
      obtain ⟨i, hij, hγi⟩ := hnu γ (h1.symm ▸ hγ)
      obtain ⟨hij, h⟩ := ZFSet.mem_sep.mp hij
      have hx := apply_mem_codomain hvf (hio (hji hij))
      have hn' : n ∈ ({n} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
      exact ⟨i, hji hij, hγi, hqG i hij, n, hn', (ha G hG _ hx _ hn').mpr h⟩
  obtain ⟨N, hN, W, hw, hwk, hwu, h⟩ := hc r hr hrf K hK (hki.trans hio) hku
  refine ⟨N, hN, _, hw, hwk.trans hki, hwu, fun F hF ↦ ?_⟩
  obtain ⟨i, hi, -⟩ := hwu _ (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨a, ha', hal⟩ := h (insert i F)
    (fun j hj ↦ (Finset.mem_insert.mp hj).elim (· ▸ hi) (hF j))
  obtain ⟨G, hg, hag⟩ := exists_generic M P ha'
  have hv {j} (hj : j ∈ insert i F) := hd j
    (hwk ((Finset.mem_insert.mp hj).elim (· ▸ hi) (hF j))) G hg
      (hg.upward hag (hal j hj).mem_right (hal j hj))
  have hj {j} (h : j ∈ F) := hio (hki (hwk (hF j h)))
  obtain ⟨D, hD, heD⟩ := CccPrecaliber.exists_finite_mem ho (F.image (apply v)) fun x hx ↦ by
    obtain ⟨j, hj', rfl⟩ := Finset.mem_image.mp hx
    exact apply_mem_codomain hvf (hj hj')
  obtain ⟨ζ, hζ, hlow⟩ := hstable G hg (hv (Finset.mem_insert_self _ _)).1 D hD fun x hx ↦ by
    obtain ⟨j, hj', rfl⟩ := Finset.mem_image.mp ((heD _).mp hx)
    have hfn := apply_mem_codomain hff (hj hj')
    exact ZFSet.mem_singleton.mp hfn ▸ (ha G hg _ (apply_mem_codomain hvf (hj hj')) _ hfn).mp
      (hv (Finset.mem_insert_of_mem hj')).2.2
  exact ⟨G, hg, ζ, hζ, fun j hj ↦ ⟨(hv (Finset.mem_insert_of_mem hj)).2.1,
    hlow _ ((heD _).mpr (Finset.mem_image_of_mem _ hj))⟩⟩

variable {α : ZFSet.{u}}

/-- A name for the iterand as a relation on the first uncountable ordinal. -/
theorem _root_.TopologyByExample.Forcing.Book.exists_rel_name (B : Book M)
    (hα : α ∈ aleph2In M.carrier) :
    ∃ Q : (B.poset (B.index_lt hα)).Name, ∀ G, ∀ hG : IsGeneric (B.poset (B.index_lt hα)) G,
      Q.eval hG = B.rel hα G := by
  let P := B.poset (B.index_lt hα)
  let X := ZFSet.prod O O
  let R := ZFSet.pairSep (fun p x ↦ p ∈ apply (apply B.f α) x) P.P X
  have hx := prod_mem (aleph1In_mem (M := M.carrier)) (aleph1In_mem (M := M.carrier))
  have hf := trans fsNicePreorders_mem (B.name_mem hα)
  have hr : R ∈ M.carrier := pairSep_mem (by zfdef) P.P_mem hx
  refine ⟨⟨_, P.relationName_mem hx hr, P.isName_relationName X R⟩, fun G hG ↦ ?_⟩
  change val G (P.relationName X R) = _
  rw [ForcingPoset.val_relationName hG]
  ext x
  rw [ForcingPoset.mem_readRelation hG.subset, Book.rel_standard, fsEvalRel, ZFSet.mem_sep]
  refine and_congr_right fun h ↦ ?_
  simp only [R, pair_mem_pairSep, mem_genericSet hG.subset]
  exact ⟨fun ⟨p, hp, _, _, ht⟩ ↦ ⟨p, ht, hp⟩, fun ⟨p, ht, hp⟩ ↦
    ⟨p, hp, hG.subset hp, h, ht⟩⟩

/-- Either a σ-centred order or a free set order for a thin subrelation of
an Aronszajn order preserves the property of centred families. -/
theorem HasCentred.next_of_tree (B : Book M) (hα : α ∈ aleph2In M.carrier)
    (hc : HasCentred M Nice (B.poset (B.index_lt hα))) (hn : IsThinning M Nice)
    (hstage : ∀ G, ∀ hG : IsGeneric (B.poset (B.index_lt hα)) G,
      IsCentredOrder (M.extend _ hG).carrier O (B.rel hα G) ∨
      ∃ S ∈ (M.extend _ hG).carrier, IsAronszajnOrder (M.extend _ hG).carrier O S ∧
        ∃ z ∈ (M.extend _ hG).carrier, TreeCopy (M.extend _ hG).carrier S (B.rel hα G) z) :
    HasCentred M Nice (B.poset (B.index_succ hα)) := by
  classical
  intro f hf hff I hi hio hu
  obtain ⟨q, hq, hqf, v, hv, hvf, he⟩ := B.exists_family_coordinates hα hf hff
  have hp := fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)
  obtain ⟨G, hG, J, hJ, hji, hju, hqG⟩ := exists_unbounded_in_filter hp hi hio hu hq hqf
  obtain ⟨Q, hQ⟩ := B.exists_rel_name hα
  have h : Joint M Nice Q q v I := by
    have h := hstage _ hG
    rw [← hQ G hG] at h
    rcases h with h | ⟨_, ⟨s, hs, hsn, rfl⟩, ht, _, ⟨z, hz, hzn, rfl⟩, hc'⟩
    · exact joint_centred hp hc hq hv hvf hi hio hG hJ hji hju hqG h
    · exact joint_tree (S := ⟨s, hs, hsn⟩) (Z := ⟨z, hz, hzn⟩)
        hp hc hn hq hv hvf hi hio hG hji hju hqG ht hc'
  obtain ⟨N, hN, K, hK, hki, hku, hjoint⟩ := h
  refine ⟨N, hN, _, hK, hki, hku, fun F hF ↦ ?_⟩
  obtain ⟨G, hG, ζ, hζ, h⟩ := hjoint F hF
  obtain ⟨p, hp, hlow⟩ := B.exists_lower hα hG hζ (F.image (apply f)) fun c hc ↦ by
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hc
    have hi' := hio (hki (hF i hi))
    obtain ⟨h1, h2, -⟩ := he i hi'
    obtain ⟨h3, h4⟩ := h i hi
    exact ⟨apply_mem_codomain hff hi', h1 ▸ h3, fun hd ↦ by rwa [← h2 hd, ← hQ G hG]⟩
  exact ⟨p, hp, fun i hi ↦ hlow _ (Finset.mem_image_of_mem _ hi)⟩

assert_standard_axioms HasCentred.next_of_tree

end TopologyByExample.Forcing.PnRows
